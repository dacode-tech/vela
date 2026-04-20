; ModuleID = 'bootstrap/stage2/src/parser/decl_annotations.vl'
source_filename = "bootstrap/stage2/src/parser/decl_annotations.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected annotation name after @\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.4 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"inline\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"naked\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.8 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"link_section\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trust\00" }>
@.vstr.10 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.12 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"registers\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"sandbox\00" }>
@.vstr.14 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"isolated\00" }>
@.vstr.15 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"capabilities\00" }>
@.vstr.16 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unknown annotation\00" }>
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"link_section\00" }>
@.vstr.18 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"link_section:\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"sandbox\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"isolated\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"capabilities\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected feature name string\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected keyword argument\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.27 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected true or false for default\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"desc\00" }>
@.vstr.29 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected string for desc\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"requires\00" }>
@.vstr.31 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected string in requires list\00" }>
@.vstr.32 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"unknown @feature argument: \00" }>

declare i64 @str_eq(ptr, ptr)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @Parser.parse_simple_annotation(ptr %0) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !10
  %etag = call i64 @TokenKind.At(), !dbg !10
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !10
  %at_pos = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %at_pos, align 8, !dbg !10
    #dbg_declare(ptr %at_pos, !6, !DIExpression(), !11)
  %self2 = load i64, ptr %self, align 8, !dbg !10
  %etag3 = call i64 @TokenKind.Ident(), !dbg !10
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !10
  %not.cmp = icmp eq i64 %call4, 0, !dbg !10
  %not = zext i1 %not.cmp to i64, !dbg !10
  %cond = trunc i64 %not to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !10
  %call6 = call i64 @Parser.error(i64 %self5, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !13
  %call8 = call i64 @Parser.advance_lexeme(i64 %self7), !dbg !13
  %name = alloca i64, align 8, !dbg !13
  store i64 %call8, ptr %name, align 8, !dbg !13
    #dbg_declare(ptr %name, !8, !DIExpression(), !14)
  %a.ptr = inttoptr i64 %call8 to ptr, !dbg !13
  %call9 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !13
  %eq = icmp eq i64 %call9, 1, !dbg !13
  %eq.i64 = zext i1 %eq to i64, !dbg !13
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !13
  br i1 %cond10, label %then11, label %else12, !dbg !13

then11:                                           ; preds = %merge
  %ret.ptr = inttoptr i64 %call8 to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15

else12:                                           ; preds = %merge
  br label %merge13, !dbg !15

merge13:                                          ; preds = %else12
  %a.ptr14 = inttoptr i64 %call8 to ptr, !dbg !15
  %call15 = call i64 @str_eq(ptr %a.ptr14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq16 = icmp eq i64 %call15, 0, !dbg !15
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !15
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !15
  br i1 %cond18, label %then19, label %else20, !dbg !15

then19:                                           ; preds = %merge13
  %a.ptr22 = inttoptr i64 %call8 to ptr, !dbg !15
  %call23 = call i64 @str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq24 = icmp eq i64 %call23, 0, !dbg !15
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !15
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !15
  br i1 %cond26, label %then27, label %else28, !dbg !15

else20:                                           ; preds = %merge13
  br label %merge21, !dbg !15

merge21:                                          ; preds = %else20, %merge29
  %ifval131 = phi i64 [ %ifval130, %merge29 ], [ 0, %else20 ], !dbg !15
  %a.ptr132 = inttoptr i64 %call8 to ptr, !dbg !15
  %call133 = call i64 @str_eq(ptr %a.ptr132, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq134 = icmp eq i64 %call133, 1, !dbg !15
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !15
  %cond136 = trunc i64 %eq.i64135 to i1, !dbg !15
  br i1 %cond136, label %then137, label %else138, !dbg !15

then27:                                           ; preds = %then19
  %a.ptr30 = inttoptr i64 %call8 to ptr, !dbg !15
  %call31 = call i64 @str_eq(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq32 = icmp eq i64 %call31, 0, !dbg !15
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !15
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !15
  br i1 %cond34, label %then35, label %else36, !dbg !15

else28:                                           ; preds = %then19
  br label %merge29, !dbg !15

merge29:                                          ; preds = %else28, %merge37
  %ifval130 = phi i64 [ %ifval129, %merge37 ], [ 0, %else28 ], !dbg !15
  br label %merge21, !dbg !15

then35:                                           ; preds = %then27
  %a.ptr38 = inttoptr i64 %call8 to ptr, !dbg !15
  %call39 = call i64 @str_eq(ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq40 = icmp eq i64 %call39, 0, !dbg !15
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !15
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !15
  br i1 %cond42, label %then43, label %else44, !dbg !15

else36:                                           ; preds = %then27
  br label %merge37, !dbg !15

merge37:                                          ; preds = %else36, %merge45
  %ifval129 = phi i64 [ %ifval128, %merge45 ], [ 0, %else36 ], !dbg !15
  br label %merge29, !dbg !15

then43:                                           ; preds = %then35
  %a.ptr46 = inttoptr i64 %call8 to ptr, !dbg !15
  %call47 = call i64 @str_eq(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq48 = icmp eq i64 %call47, 0, !dbg !15
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !15
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !15
  br i1 %cond50, label %then51, label %else52, !dbg !15

else44:                                           ; preds = %then35
  br label %merge45, !dbg !15

merge45:                                          ; preds = %else44, %merge53
  %ifval128 = phi i64 [ %ifval127, %merge53 ], [ 0, %else44 ], !dbg !15
  br label %merge37, !dbg !15

then51:                                           ; preds = %then43
  %a.ptr54 = inttoptr i64 %call8 to ptr, !dbg !15
  %call55 = call i64 @str_eq(ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq56 = icmp eq i64 %call55, 0, !dbg !15
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !15
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !15
  br i1 %cond58, label %then59, label %else60, !dbg !15

else52:                                           ; preds = %then43
  br label %merge53, !dbg !15

merge53:                                          ; preds = %else52, %merge61
  %ifval127 = phi i64 [ %ifval126, %merge61 ], [ 0, %else52 ], !dbg !15
  br label %merge45, !dbg !15

then59:                                           ; preds = %then51
  %a.ptr62 = inttoptr i64 %call8 to ptr, !dbg !15
  %call63 = call i64 @str_eq(ptr %a.ptr62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq64 = icmp eq i64 %call63, 0, !dbg !15
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !15
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !15
  br i1 %cond66, label %then67, label %else68, !dbg !15

else60:                                           ; preds = %then51
  br label %merge61, !dbg !15

merge61:                                          ; preds = %else60, %merge69
  %ifval126 = phi i64 [ %ifval125, %merge69 ], [ 0, %else60 ], !dbg !15
  br label %merge53, !dbg !15

then67:                                           ; preds = %then59
  %a.ptr70 = inttoptr i64 %call8 to ptr, !dbg !15
  %call71 = call i64 @str_eq(ptr %a.ptr70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq72 = icmp eq i64 %call71, 0, !dbg !15
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !15
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !15
  br i1 %cond74, label %then75, label %else76, !dbg !15

else68:                                           ; preds = %then59
  br label %merge69, !dbg !15

merge69:                                          ; preds = %else68, %merge77
  %ifval125 = phi i64 [ %ifval124, %merge77 ], [ 0, %else68 ], !dbg !15
  br label %merge61, !dbg !15

then75:                                           ; preds = %then67
  %a.ptr78 = inttoptr i64 %call8 to ptr, !dbg !15
  %call79 = call i64 @str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq80 = icmp eq i64 %call79, 0, !dbg !15
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !15
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !15
  br i1 %cond82, label %then83, label %else84, !dbg !15

else76:                                           ; preds = %then67
  br label %merge77, !dbg !15

merge77:                                          ; preds = %else76, %merge85
  %ifval124 = phi i64 [ %ifval123, %merge85 ], [ 0, %else76 ], !dbg !15
  br label %merge69, !dbg !15

then83:                                           ; preds = %then75
  %a.ptr86 = inttoptr i64 %call8 to ptr, !dbg !15
  %call87 = call i64 @str_eq(ptr %a.ptr86, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq88 = icmp eq i64 %call87, 0, !dbg !15
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !15
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !15
  br i1 %cond90, label %then91, label %else92, !dbg !15

else84:                                           ; preds = %then75
  br label %merge85, !dbg !15

merge85:                                          ; preds = %else84, %merge93
  %ifval123 = phi i64 [ %ifval122, %merge93 ], [ 0, %else84 ], !dbg !15
  br label %merge77, !dbg !15

then91:                                           ; preds = %then83
  %a.ptr94 = inttoptr i64 %call8 to ptr, !dbg !15
  %call95 = call i64 @str_eq(ptr %a.ptr94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq96 = icmp eq i64 %call95, 0, !dbg !15
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !15
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !15
  br i1 %cond98, label %then99, label %else100, !dbg !15

else92:                                           ; preds = %then83
  br label %merge93, !dbg !15

merge93:                                          ; preds = %else92, %merge101
  %ifval122 = phi i64 [ %ifval121, %merge101 ], [ 0, %else92 ], !dbg !15
  br label %merge85, !dbg !15

then99:                                           ; preds = %then91
  %a.ptr102 = inttoptr i64 %call8 to ptr, !dbg !15
  %call103 = call i64 @str_eq(ptr %a.ptr102, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq104 = icmp eq i64 %call103, 0, !dbg !15
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !15
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !15
  br i1 %cond106, label %then107, label %else108, !dbg !15

else100:                                          ; preds = %then91
  br label %merge101, !dbg !15

merge101:                                         ; preds = %else100, %merge109
  %ifval121 = phi i64 [ %ifval120, %merge109 ], [ 0, %else100 ], !dbg !15
  br label %merge93, !dbg !15

then107:                                          ; preds = %then99
  %a.ptr110 = inttoptr i64 %call8 to ptr, !dbg !15
  %call111 = call i64 @str_eq(ptr %a.ptr110, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !15
  %eq112 = icmp eq i64 %call111, 0, !dbg !15
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !15
  %cond114 = trunc i64 %eq.i64113 to i1, !dbg !15
  br i1 %cond114, label %then115, label %else116, !dbg !15

else108:                                          ; preds = %then99
  br label %merge109, !dbg !15

merge109:                                         ; preds = %else108, %merge117
  %ifval120 = phi i64 [ %ifval, %merge117 ], [ 0, %else108 ], !dbg !15
  br label %merge101, !dbg !15

then115:                                          ; preds = %then107
  %self118 = load i64, ptr %self, align 8, !dbg !15
  %call119 = call i64 @Parser.error(i64 %self118, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !15
  br label %merge117, !dbg !15

else116:                                          ; preds = %then107
  br label %merge117, !dbg !15

merge117:                                         ; preds = %else116, %then115
  %ifval = phi i64 [ %call119, %then115 ], [ 0, %else116 ], !dbg !15
  br label %merge109, !dbg !15

then137:                                          ; preds = %merge21
  %self140 = load i64, ptr %self, align 8, !dbg !15
  %etag141 = call i64 @TokenKind.LParen(), !dbg !15
  %call142 = call i64 @Parser.check(i64 %self140, i64 %etag141), !dbg !15
  %cond143 = trunc i64 %call142 to i1, !dbg !15
  br i1 %cond143, label %then144, label %else145, !dbg !15

else138:                                          ; preds = %merge21
  br label %merge139, !dbg !16

merge139:                                         ; preds = %else138
  %a.ptr195 = inttoptr i64 %call8 to ptr, !dbg !16
  %call196 = call i64 @str_eq(ptr %a.ptr195, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !16
  %eq197 = icmp eq i64 %call196, 1, !dbg !16
  %eq.i64198 = zext i1 %eq197 to i64, !dbg !16
  %cond199 = trunc i64 %eq.i64198 to i1, !dbg !16
  br i1 %cond199, label %then200, label %else201, !dbg !16

then144:                                          ; preds = %then137
  %self147 = load i64, ptr %self, align 8, !dbg !15
  %call148 = call i64 @Parser.advance(i64 %self147), !dbg !15
  %self149 = load i64, ptr %self, align 8, !dbg !15
  %etag150 = call i64 @TokenKind.StringLit(), !dbg !15
  %call151 = call i64 @Parser.check(i64 %self149, i64 %etag150), !dbg !15
  %cond152 = trunc i64 %call151 to i1, !dbg !15
  br i1 %cond152, label %then153, label %else154, !dbg !15

else145:                                          ; preds = %then137
  br label %merge146, !dbg !17

merge146:                                         ; preds = %else145, %merge189
  %ifval193 = phi i64 [ %ifval192, %merge189 ], [ 0, %else145 ], !dbg !17
  %ret.ptr194 = inttoptr i64 %call8 to ptr, !dbg !16
  ret ptr %ret.ptr194, !dbg !16

then153:                                          ; preds = %then144
  %self156 = load i64, ptr %self, align 8, !dbg !18
  %call157 = call i64 @Parser.parse_string_content(i64 %self156), !dbg !18
  %section = alloca i64, align 8, !dbg !18
  store i64 %call157, ptr %section, align 8, !dbg !18
    #dbg_declare(ptr %section, !9, !DIExpression(), !19)
  %self158 = load i64, ptr %self, align 8, !dbg !18
  %etag159 = call i64 @TokenKind.RParen(), !dbg !18
  %call160 = call i64 @Parser.check(i64 %self158, i64 %etag159), !dbg !18
  %cond161 = trunc i64 %call160 to i1, !dbg !18
  br i1 %cond161, label %then162, label %else163, !dbg !18

else154:                                          ; preds = %then144
  br label %merge155, !dbg !20

merge155:                                         ; preds = %else154
  br label %while.cond, !dbg !17

then162:                                          ; preds = %then153
  %self165 = load i64, ptr %self, align 8, !dbg !18
  %call166 = call i64 @Parser.advance(i64 %self165), !dbg !18
  br label %merge164, !dbg !18

else163:                                          ; preds = %then153
  br label %merge164, !dbg !18

merge164:                                         ; preds = %else163, %then162
  %ifval167 = phi i64 [ %call166, %then162 ], [ 0, %else163 ], !dbg !18
  %a.ptr168 = inttoptr i64 %call157 to ptr, !dbg !20
  %call169 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), ptr %a.ptr168), !dbg !20
  %r.nat = ptrtoint ptr %call169 to i64, !dbg !20
  %ret.ptr170 = inttoptr i64 %r.nat to ptr, !dbg !20
  ret ptr %ret.ptr170, !dbg !20

while.cond:                                       ; preds = %while.body, %merge155
  %self171 = load i64, ptr %self, align 8, !dbg !17
  %etag172 = call i64 @TokenKind.RParen(), !dbg !17
  %call173 = call i64 @Parser.check(i64 %self171, i64 %etag172), !dbg !17
  %not.cmp174 = icmp eq i64 %call173, 0, !dbg !17
  %not175 = zext i1 %not.cmp174 to i64, !dbg !17
  %and.l = trunc i64 %not175 to i1, !dbg !17
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !17

while.body:                                       ; preds = %and.merge
  %self181 = load i64, ptr %self, align 8, !dbg !17
  %call182 = call i64 @Parser.advance(i64 %self181), !dbg !17
  br label %while.cond, !dbg !17

while.end:                                        ; preds = %and.merge
  %self183 = load i64, ptr %self, align 8, !dbg !17
  %etag184 = call i64 @TokenKind.RParen(), !dbg !17
  %call185 = call i64 @Parser.check(i64 %self183, i64 %etag184), !dbg !17
  %cond186 = trunc i64 %call185 to i1, !dbg !17
  br i1 %cond186, label %then187, label %else188, !dbg !17

and.rhs:                                          ; preds = %while.cond
  %self176 = load i64, ptr %self, align 8, !dbg !17
  %call177 = call i64 @Parser.at_end(i64 %self176), !dbg !17
  %not.cmp178 = icmp eq i64 %call177, 0, !dbg !17
  %not179 = zext i1 %not.cmp178 to i64, !dbg !17
  %and.r = trunc i64 %not179 to i1, !dbg !17
  br label %and.merge, !dbg !17

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not179, %and.rhs ], !dbg !17
  %cond180 = trunc i64 %and to i1, !dbg !17
  br i1 %cond180, label %while.body, label %while.end, !dbg !17

then187:                                          ; preds = %while.end
  %self190 = load i64, ptr %self, align 8, !dbg !17
  %call191 = call i64 @Parser.advance(i64 %self190), !dbg !17
  br label %merge189, !dbg !17

else188:                                          ; preds = %while.end
  br label %merge189, !dbg !17

merge189:                                         ; preds = %else188, %then187
  %ifval192 = phi i64 [ %call191, %then187 ], [ 0, %else188 ], !dbg !17
  br label %merge146, !dbg !17

then200:                                          ; preds = %merge139
  %self203 = load i64, ptr %self, align 8, !dbg !21
  %call204 = call i64 @Parser.parse_sandbox_annotation_args(i64 %self203, i64 %call), !dbg !21
  %ret.ptr205 = inttoptr i64 %call204 to ptr, !dbg !21
  ret ptr %ret.ptr205, !dbg !21

else201:                                          ; preds = %merge139
  br label %merge202, !dbg !21

merge202:                                         ; preds = %else201
  %a.ptr206 = inttoptr i64 %call8 to ptr, !dbg !21
  %call207 = call i64 @str_eq(ptr %a.ptr206, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !21
  %eq208 = icmp eq i64 %call207, 1, !dbg !21
  %eq.i64209 = zext i1 %eq208 to i64, !dbg !21
  %cond210 = trunc i64 %eq.i64209 to i1, !dbg !21
  br i1 %cond210, label %then211, label %else212, !dbg !21

then211:                                          ; preds = %merge202
  %self214 = load i64, ptr %self, align 8, !dbg !22
  %call215 = call i64 @Parser.parse_isolated_annotation_args(i64 %self214, i64 %call), !dbg !22
  %ret.ptr216 = inttoptr i64 %call215 to ptr, !dbg !22
  ret ptr %ret.ptr216, !dbg !22

else212:                                          ; preds = %merge202
  br label %merge213, !dbg !22

merge213:                                         ; preds = %else212
  %a.ptr217 = inttoptr i64 %call8 to ptr, !dbg !22
  %call218 = call i64 @str_eq(ptr %a.ptr217, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !22
  %eq219 = icmp eq i64 %call218, 1, !dbg !22
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !22
  %cond221 = trunc i64 %eq.i64220 to i1, !dbg !22
  br i1 %cond221, label %then222, label %else223, !dbg !22

then222:                                          ; preds = %merge213
  %self225 = load i64, ptr %self, align 8, !dbg !23
  %call226 = call i64 @Parser.parse_capabilities_annotation_args(i64 %self225, i64 %call), !dbg !23
  %ret.ptr227 = inttoptr i64 %call226 to ptr, !dbg !23
  ret ptr %ret.ptr227, !dbg !23

else223:                                          ; preds = %merge213
  br label %merge224, !dbg !23

merge224:                                         ; preds = %else223
  %self228 = load i64, ptr %self, align 8, !dbg !23
  %etag229 = call i64 @TokenKind.LParen(), !dbg !23
  %call230 = call i64 @Parser.check(i64 %self228, i64 %etag229), !dbg !23
  %cond231 = trunc i64 %call230 to i1, !dbg !23
  br i1 %cond231, label %then232, label %else233, !dbg !23

then232:                                          ; preds = %merge224
  %self235 = load i64, ptr %self, align 8, !dbg !23
  %call236 = call i64 @Parser.advance(i64 %self235), !dbg !23
  br label %while.cond237, !dbg !24

else233:                                          ; preds = %merge224
  br label %merge234, !dbg !24

merge234:                                         ; preds = %else233, %merge263
  %ifval267 = phi i64 [ %ifval266, %merge263 ], [ 0, %else233 ], !dbg !24
  %ret.ptr268 = inttoptr i64 %call8 to ptr, !dbg !25
  ret ptr %ret.ptr268, !dbg !25

while.cond237:                                    ; preds = %while.body238, %then232
  %self240 = load i64, ptr %self, align 8, !dbg !24
  %etag241 = call i64 @TokenKind.RParen(), !dbg !24
  %call242 = call i64 @Parser.check(i64 %self240, i64 %etag241), !dbg !24
  %not.cmp243 = icmp eq i64 %call242, 0, !dbg !24
  %not244 = zext i1 %not.cmp243 to i64, !dbg !24
  %and.l245 = trunc i64 %not244 to i1, !dbg !24
  br i1 %and.l245, label %and.rhs246, label %and.merge247, !dbg !24

while.body238:                                    ; preds = %and.merge247
  %self255 = load i64, ptr %self, align 8, !dbg !24
  %call256 = call i64 @Parser.advance(i64 %self255), !dbg !24
  br label %while.cond237, !dbg !24

while.end239:                                     ; preds = %and.merge247
  %self257 = load i64, ptr %self, align 8, !dbg !24
  %etag258 = call i64 @TokenKind.RParen(), !dbg !24
  %call259 = call i64 @Parser.check(i64 %self257, i64 %etag258), !dbg !24
  %cond260 = trunc i64 %call259 to i1, !dbg !24
  br i1 %cond260, label %then261, label %else262, !dbg !24

and.rhs246:                                       ; preds = %while.cond237
  %self248 = load i64, ptr %self, align 8, !dbg !24
  %call249 = call i64 @Parser.at_end(i64 %self248), !dbg !24
  %not.cmp250 = icmp eq i64 %call249, 0, !dbg !24
  %not251 = zext i1 %not.cmp250 to i64, !dbg !24
  %and.r252 = trunc i64 %not251 to i1, !dbg !24
  br label %and.merge247, !dbg !24

and.merge247:                                     ; preds = %and.rhs246, %while.cond237
  %and253 = phi i64 [ 0, %while.cond237 ], [ %not251, %and.rhs246 ], !dbg !24
  %cond254 = trunc i64 %and253 to i1, !dbg !24
  br i1 %cond254, label %while.body238, label %while.end239, !dbg !24

then261:                                          ; preds = %while.end239
  %self264 = load i64, ptr %self, align 8, !dbg !24
  %call265 = call i64 @Parser.advance(i64 %self264), !dbg !24
  br label %merge263, !dbg !24

else262:                                          ; preds = %while.end239
  br label %merge263, !dbg !24

merge263:                                         ; preds = %else262, %then261
  %ifval266 = phi i64 [ %call265, %then261 ], [ 0, %else262 ], !dbg !24
  br label %merge234, !dbg !24
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @TokenKind.At()

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.Ident()

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @TokenKind.LParen()

declare i64 @Parser.advance(i64)

declare i64 @TokenKind.StringLit()

declare i64 @Parser.parse_string_content(i64)

declare i64 @TokenKind.RParen()

declare i64 @Parser.at_end(i64)

declare i64 @Parser.parse_sandbox_annotation_args(i64, i64)

declare i64 @Parser.parse_isolated_annotation_args(i64, i64)

declare i64 @Parser.parse_capabilities_annotation_args(i64, i64)

define i64 @Parser.parse_feature_decl(ptr %0, i64 %1) !dbg !26 {
entry:
  %self = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %self, align 8, !dbg !25
  %pos = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %pos, align 8, !dbg !25
  %self1 = load i64, ptr %self, align 8, !dbg !25
  %etag = call i64 @TokenKind.LParen(), !dbg !25
  %call = call i64 @Parser.expect(i64 %self1, i64 %etag), !dbg !25
  %feat_name = alloca ptr, align 8, !dbg !33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %feat_name, align 8, !dbg !33
    #dbg_declare(ptr %feat_name, !28, !DIExpression(), !34)
  %self2 = load i64, ptr %self, align 8, !dbg !33
  %etag3 = call i64 @TokenKind.StringLit(), !dbg !33
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !33
  %cond = trunc i64 %call4 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !35
  %call6 = call i64 @Parser.parse_string_content(i64 %self5), !dbg !35
  store i64 %call6, ptr %feat_name, align 8, !dbg !35
  br label %merge, !dbg !35

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !35
  %self8 = load i64, ptr %self, align 8, !dbg !35
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !35
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !35
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !35
  %default_val = alloca i64, align 8, !dbg !36
  store i64 0, ptr %default_val, align 8, !dbg !36
    #dbg_declare(ptr %default_val, !29, !DIExpression(), !37)
  %description = alloca ptr, align 8, !dbg !38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !38
    #dbg_declare(ptr %description, !30, !DIExpression(), !39)
  %requires = alloca i64, align 8, !dbg !40
  %call11 = call i64 @List.new(), !dbg !40
  store i64 %call11, ptr %requires, align 8, !dbg !40
    #dbg_declare(ptr %requires, !31, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge52, %merge
  %self12 = load i64, ptr %self, align 8, !dbg !42
  %etag13 = call i64 @TokenKind.Comma(), !dbg !42
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !42
  %and.l = trunc i64 %call14 to i1, !dbg !42
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !42

while.body:                                       ; preds = %and.merge
  %self18 = load i64, ptr %self, align 8, !dbg !42
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !42
  %self20 = load i64, ptr %self, align 8, !dbg !42
  %etag21 = call i64 @TokenKind.RParen(), !dbg !42
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !42
  %cond23 = trunc i64 %call22 to i1, !dbg !42
  br i1 %cond23, label %then24, label %else25, !dbg !42

while.end:                                        ; preds = %then34, %then24, %and.merge
  %self165 = load i64, ptr %self, align 8, !dbg !43
  %etag166 = call i64 @TokenKind.RParen(), !dbg !43
  %call167 = call i64 @Parser.expect(i64 %self165, i64 %etag166), !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %pos168 = load i64, ptr %pos, align 8, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 %pos168, ptr %field, align 8, !dbg !44
  %feat_name169 = load ptr, ptr %feat_name, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %feat_name169 to i64, !dbg !44
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 %v.i64, ptr %field170, align 8, !dbg !44
  %default_val171 = load i64, ptr %default_val, align 8, !dbg !44
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !44
  store i64 %default_val171, ptr %field172, align 8, !dbg !44
  %description173 = load ptr, ptr %description, align 8, !dbg !44
  %v.i64174 = ptrtoint ptr %description173 to i64, !dbg !44
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !44
  store i64 %v.i64174, ptr %field175, align 8, !dbg !44
  %requires176 = load i64, ptr %requires, align 8, !dbg !44
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !44
  store i64 %requires176, ptr %field177, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  ret i64 %struct.i64, !dbg !44

and.rhs:                                          ; preds = %while.cond
  %self15 = load i64, ptr %self, align 8, !dbg !42
  %call16 = call i64 @Parser.at_end(i64 %self15), !dbg !42
  %not.cmp = icmp eq i64 %call16, 0, !dbg !42
  %not = zext i1 %not.cmp to i64, !dbg !42
  %and.r = trunc i64 %not to i1, !dbg !42
  br label %and.merge, !dbg !42

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not, %and.rhs ], !dbg !42
  %cond17 = trunc i64 %and to i1, !dbg !42
  br i1 %cond17, label %while.body, label %while.end, !dbg !42

then24:                                           ; preds = %while.body
  br label %while.end, !dbg !45

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !45

merge26:                                          ; preds = %else25, %post.break
  %ifval27 = phi i64 [ 0, %post.break ], [ 0, %else25 ], !dbg !45
  %self28 = load i64, ptr %self, align 8, !dbg !45
  %etag29 = call i64 @TokenKind.Ident(), !dbg !45
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !45
  %not.cmp31 = icmp eq i64 %call30, 0, !dbg !45
  %not32 = zext i1 %not.cmp31 to i64, !dbg !45
  %cond33 = trunc i64 %not32 to i1, !dbg !45
  br i1 %cond33, label %then34, label %else35, !dbg !45

post.break:                                       ; No predecessors!
  br label %merge26, !dbg !45

then34:                                           ; preds = %merge26
  %self37 = load i64, ptr %self, align 8, !dbg !45
  %self38 = load i64, ptr %self, align 8, !dbg !45
  %call39 = call i64 @Parser.cur_pos(i64 %self38), !dbg !45
  %call40 = call i64 @Parser.error(i64 %self37, i64 %call39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !45
  br label %while.end, !dbg !46

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !46

merge36:                                          ; preds = %else35, %post.break41
  %ifval42 = phi i64 [ 0, %post.break41 ], [ 0, %else35 ], !dbg !46
  %self43 = load i64, ptr %self, align 8, !dbg !47
  %call44 = call i64 @Parser.advance_lexeme(i64 %self43), !dbg !47
  %key = alloca i64, align 8, !dbg !47
  store i64 %call44, ptr %key, align 8, !dbg !47
    #dbg_declare(ptr %key, !32, !DIExpression(), !48)
  %self45 = load i64, ptr %self, align 8, !dbg !47
  %etag46 = call i64 @TokenKind.Assign(), !dbg !47
  %call47 = call i64 @Parser.expect(i64 %self45, i64 %etag46), !dbg !47
  %a.ptr = inttoptr i64 %call44 to ptr, !dbg !47
  %call48 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !47
  %eq = icmp eq i64 %call48, 1, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond49 = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond49, label %then50, label %else51, !dbg !47

post.break41:                                     ; No predecessors!
  br label %merge36, !dbg !46

then50:                                           ; preds = %merge36
  %self53 = load i64, ptr %self, align 8, !dbg !47
  %etag54 = call i64 @TokenKind.KwTrue(), !dbg !47
  %call55 = call i64 @Parser.check(i64 %self53, i64 %etag54), !dbg !47
  %cond56 = trunc i64 %call55 to i1, !dbg !47
  br i1 %cond56, label %then57, label %else58, !dbg !47

else51:                                           ; preds = %merge36
  %a.ptr77 = inttoptr i64 %call44 to ptr, !dbg !49
  %call78 = call i64 @str_eq(ptr %a.ptr77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %eq79 = icmp eq i64 %call78, 1, !dbg !49
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !49
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !49
  br i1 %cond81, label %then82, label %else83, !dbg !49

merge52:                                          ; preds = %merge84, %merge59
  %ifval164 = phi i64 [ %ifval76, %merge59 ], [ %ifval163, %merge84 ], !dbg !43
  br label %while.cond, !dbg !43

then57:                                           ; preds = %then50
  store i64 1, ptr %default_val, align 8, !dbg !50
  %self60 = load i64, ptr %self, align 8, !dbg !50
  %call61 = call i64 @Parser.advance(i64 %self60), !dbg !50
  br label %merge59, !dbg !50

else58:                                           ; preds = %then50
  %self62 = load i64, ptr %self, align 8, !dbg !50
  %etag63 = call i64 @TokenKind.KwFalse(), !dbg !50
  %call64 = call i64 @Parser.check(i64 %self62, i64 %etag63), !dbg !50
  %cond65 = trunc i64 %call64 to i1, !dbg !50
  br i1 %cond65, label %then66, label %else67, !dbg !50

merge59:                                          ; preds = %merge68, %then57
  %ifval76 = phi i64 [ %call61, %then57 ], [ %ifval75, %merge68 ], !dbg !49
  br label %merge52, !dbg !49

then66:                                           ; preds = %else58
  store i64 0, ptr %default_val, align 8, !dbg !49
  %self69 = load i64, ptr %self, align 8, !dbg !49
  %call70 = call i64 @Parser.advance(i64 %self69), !dbg !49
  br label %merge68, !dbg !49

else67:                                           ; preds = %else58
  %self71 = load i64, ptr %self, align 8, !dbg !49
  %self72 = load i64, ptr %self, align 8, !dbg !49
  %call73 = call i64 @Parser.cur_pos(i64 %self72), !dbg !49
  %call74 = call i64 @Parser.error(i64 %self71, i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !49
  br label %merge68, !dbg !49

merge68:                                          ; preds = %else67, %then66
  %ifval75 = phi i64 [ %call70, %then66 ], [ %call74, %else67 ], !dbg !49
  br label %merge59, !dbg !49

then82:                                           ; preds = %else51
  %self85 = load i64, ptr %self, align 8, !dbg !49
  %etag86 = call i64 @TokenKind.StringLit(), !dbg !49
  %call87 = call i64 @Parser.check(i64 %self85, i64 %etag86), !dbg !49
  %cond88 = trunc i64 %call87 to i1, !dbg !49
  br i1 %cond88, label %then89, label %else90, !dbg !49

else83:                                           ; preds = %else51
  %a.ptr99 = inttoptr i64 %call44 to ptr, !dbg !51
  %call100 = call i64 @str_eq(ptr %a.ptr99, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !51
  %eq101 = icmp eq i64 %call100, 1, !dbg !51
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !51
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !51
  br i1 %cond103, label %then104, label %else105, !dbg !51

merge84:                                          ; preds = %merge106, %merge91
  %ifval163 = phi i64 [ %ifval98, %merge91 ], [ %ifval162, %merge106 ], !dbg !43
  br label %merge52, !dbg !43

then89:                                           ; preds = %then82
  %self92 = load i64, ptr %self, align 8, !dbg !51
  %call93 = call i64 @Parser.parse_string_content(i64 %self92), !dbg !51
  store i64 %call93, ptr %description, align 8, !dbg !51
  br label %merge91, !dbg !51

else90:                                           ; preds = %then82
  %self94 = load i64, ptr %self, align 8, !dbg !51
  %self95 = load i64, ptr %self, align 8, !dbg !51
  %call96 = call i64 @Parser.cur_pos(i64 %self95), !dbg !51
  %call97 = call i64 @Parser.error(i64 %self94, i64 %call96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !51
  br label %merge91, !dbg !51

merge91:                                          ; preds = %else90, %then89
  %ifval98 = phi i64 [ %call93, %then89 ], [ %call97, %else90 ], !dbg !51
  br label %merge84, !dbg !51

then104:                                          ; preds = %else83
  %self107 = load i64, ptr %self, align 8, !dbg !51
  %etag108 = call i64 @TokenKind.LBracket(), !dbg !51
  %call109 = call i64 @Parser.expect(i64 %self107, i64 %etag108), !dbg !51
  br label %while.cond110, !dbg !52

else105:                                          ; preds = %else83
  %self158 = load i64, ptr %self, align 8, !dbg !43
  %self159 = load i64, ptr %self, align 8, !dbg !43
  %call160 = call i64 @Parser.cur_pos(i64 %self159), !dbg !43
  %istr = call ptr @__vela_i64_to_string(i64 %call44), !dbg !43
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !43
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !43
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !43
  %call161 = call i64 @Parser.error(i64 %self158, i64 %call160, i64 %concat.i64), !dbg !43
  br label %merge106, !dbg !43

merge106:                                         ; preds = %else105, %while.end112
  %ifval162 = phi i64 [ %call157, %while.end112 ], [ %call161, %else105 ], !dbg !43
  br label %merge84, !dbg !43

while.cond110:                                    ; preds = %merge151, %then104
  %self113 = load i64, ptr %self, align 8, !dbg !52
  %etag114 = call i64 @TokenKind.RBracket(), !dbg !52
  %call115 = call i64 @Parser.check(i64 %self113, i64 %etag114), !dbg !52
  %not.cmp116 = icmp eq i64 %call115, 0, !dbg !52
  %not117 = zext i1 %not.cmp116 to i64, !dbg !52
  %and.l118 = trunc i64 %not117 to i1, !dbg !52
  br i1 %and.l118, label %and.rhs119, label %and.merge120, !dbg !52

while.body111:                                    ; preds = %and.merge120
  %self128 = load i64, ptr %self, align 8, !dbg !52
  %etag129 = call i64 @TokenKind.StringLit(), !dbg !52
  %call130 = call i64 @Parser.check(i64 %self128, i64 %etag129), !dbg !52
  %cond131 = trunc i64 %call130 to i1, !dbg !52
  br i1 %cond131, label %then132, label %else133, !dbg !52

while.end112:                                     ; preds = %else133, %and.merge120
  %self155 = load i64, ptr %self, align 8, !dbg !43
  %etag156 = call i64 @TokenKind.RBracket(), !dbg !43
  %call157 = call i64 @Parser.expect(i64 %self155, i64 %etag156), !dbg !43
  br label %merge106, !dbg !43

and.rhs119:                                       ; preds = %while.cond110
  %self121 = load i64, ptr %self, align 8, !dbg !52
  %call122 = call i64 @Parser.at_end(i64 %self121), !dbg !52
  %not.cmp123 = icmp eq i64 %call122, 0, !dbg !52
  %not124 = zext i1 %not.cmp123 to i64, !dbg !52
  %and.r125 = trunc i64 %not124 to i1, !dbg !52
  br label %and.merge120, !dbg !52

and.merge120:                                     ; preds = %and.rhs119, %while.cond110
  %and126 = phi i64 [ 0, %while.cond110 ], [ %not124, %and.rhs119 ], !dbg !52
  %cond127 = trunc i64 %and126 to i1, !dbg !52
  br i1 %cond127, label %while.body111, label %while.end112, !dbg !52

then132:                                          ; preds = %while.body111
  %requires135 = load i64, ptr %requires, align 8, !dbg !52
  %self136 = load i64, ptr %self, align 8, !dbg !52
  %call137 = call i64 @Parser.parse_string_content(i64 %self136), !dbg !52
  %call138 = call i64 @List.push(i64 %requires135, i64 %call137), !dbg !52
  br label %merge134, !dbg !52

else133:                                          ; preds = %while.body111
  %self139 = load i64, ptr %self, align 8, !dbg !52
  %self140 = load i64, ptr %self, align 8, !dbg !52
  %call141 = call i64 @Parser.cur_pos(i64 %self140), !dbg !52
  %call142 = call i64 @Parser.error(i64 %self139, i64 %call141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !52
  br label %while.end112, !dbg !43

merge134:                                         ; preds = %post.break143, %then132
  %ifval144 = phi i64 [ %call138, %then132 ], [ 0, %post.break143 ], !dbg !43
  %self145 = load i64, ptr %self, align 8, !dbg !43
  %etag146 = call i64 @TokenKind.Comma(), !dbg !43
  %call147 = call i64 @Parser.check(i64 %self145, i64 %etag146), !dbg !43
  %cond148 = trunc i64 %call147 to i1, !dbg !43
  br i1 %cond148, label %then149, label %else150, !dbg !43

post.break143:                                    ; No predecessors!
  br label %merge134, !dbg !43

then149:                                          ; preds = %merge134
  %self152 = load i64, ptr %self, align 8, !dbg !43
  %call153 = call i64 @Parser.advance(i64 %self152), !dbg !43
  br label %merge151, !dbg !43

else150:                                          ; preds = %merge134
  br label %merge151, !dbg !43

merge151:                                         ; preds = %else150, %then149
  %ifval154 = phi i64 [ %call153, %then149 ], [ 0, %else150 ], !dbg !43
  br label %while.cond110, !dbg !43
}

declare i64 @Parser.expect(i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @List.new()

declare i64 @TokenKind.Comma()

declare i64 @TokenKind.Assign()

declare i64 @TokenKind.KwTrue()

declare i64 @TokenKind.KwFalse()

declare i64 @TokenKind.LBracket()

declare i64 @TokenKind.RBracket()

declare i64 @List.push(i64, i64)

declare ptr @__vela_i64_to_string(i64)

declare noalias ptr @malloc(i32)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl_annotations.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_simple_annotation", linkageName: "Parser.parse_simple_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "at_pos", scope: !2, file: !1, line: 28, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "name", scope: !2, file: !1, line: 33, type: !7)
!9 = !DILocalVariable(name: "section", scope: !2, file: !1, line: 71, type: !7)
!10 = !DILocation(line: 28, column: 9, scope: !2)
!11 = !DILocation(line: 28, scope: !2)
!12 = !DILocation(line: 31, column: 13, scope: !2)
!13 = !DILocation(line: 33, column: 9, scope: !2)
!14 = !DILocation(line: 33, scope: !2)
!15 = !DILocation(line: 36, column: 13, scope: !2)
!16 = !DILocation(line: 81, column: 13, scope: !2)
!17 = !DILocation(line: 76, column: 17, scope: !2)
!18 = !DILocation(line: 71, column: 21, scope: !2)
!19 = !DILocation(line: 71, scope: !2)
!20 = !DILocation(line: 73, column: 21, scope: !2)
!21 = !DILocation(line: 88, column: 13, scope: !2)
!22 = !DILocation(line: 94, column: 13, scope: !2)
!23 = !DILocation(line: 97, column: 13, scope: !2)
!24 = !DILocation(line: 102, column: 13, scope: !2)
!25 = !DILocation(line: 107, column: 9, scope: !2)
!26 = distinct !DISubprogram(name: "Parser.parse_feature_decl", linkageName: "Parser.parse_feature_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !29, !30, !31, !32}
!28 = !DILocalVariable(name: "feat_name", scope: !26, file: !1, line: 113, type: !7)
!29 = !DILocalVariable(name: "default_val", scope: !26, file: !1, line: 119, type: !7)
!30 = !DILocalVariable(name: "description", scope: !26, file: !1, line: 120, type: !7)
!31 = !DILocalVariable(name: "requires", scope: !26, file: !1, line: 121, type: !7)
!32 = !DILocalVariable(name: "key", scope: !26, file: !1, line: 130, type: !7)
!33 = !DILocation(line: 113, column: 9, scope: !26)
!34 = !DILocation(line: 113, scope: !26)
!35 = !DILocation(line: 115, column: 23, scope: !26)
!36 = !DILocation(line: 119, column: 9, scope: !26)
!37 = !DILocation(line: 119, scope: !26)
!38 = !DILocation(line: 120, column: 9, scope: !26)
!39 = !DILocation(line: 120, scope: !26)
!40 = !DILocation(line: 121, column: 9, scope: !26)
!41 = !DILocation(line: 121, scope: !26)
!42 = !DILocation(line: 123, column: 9, scope: !26)
!43 = !DILocation(line: 155, column: 25, scope: !26)
!44 = !DILocation(line: 167, column: 9, scope: !26)
!45 = !DILocation(line: 125, column: 47, scope: !26)
!46 = !DILocation(line: 128, column: 17, scope: !26)
!47 = !DILocation(line: 130, column: 13, scope: !26)
!48 = !DILocation(line: 130, scope: !26)
!49 = !DILocation(line: 137, column: 33, scope: !26)
!50 = !DILocation(line: 134, column: 33, scope: !26)
!51 = !DILocation(line: 144, column: 33, scope: !26)
!52 = !DILocation(line: 150, column: 17, scope: !26)
