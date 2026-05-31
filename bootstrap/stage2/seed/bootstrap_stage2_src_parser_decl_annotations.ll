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
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"always_inline\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"noinline\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"naked\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.10 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"link_section\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trust\00" }>
@.vstr.12 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.13 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"registers\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"sandbox\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"isolated\00" }>
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"capabilities\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"packed\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"big\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"native\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"align\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"size\00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"json\00" }>
@.vstr.25 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"platform\00" }>
@.vstr.26 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unknown annotation\00" }>
@.vstr.27 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"link_section\00" }>
@.vstr.28 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"link_section:\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"sandbox\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"isolated\00" }>
@.vstr.31 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"capabilities\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"align\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"align:\00" }>
@.vstr.34 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"expected integer argument for @align\00" }>
@.vstr.35 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"@align requires (N) argument\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"size\00" }>
@.vstr.37 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"size:\00" }>
@.vstr.38 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"expected integer argument for @size\00" }>
@.vstr.39 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"@size requires (N) argument\00" }>
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"platform\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"os\00" }>
@.vstr.44 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arch\00" }>
@.vstr.45 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"@platform requires at least os: or arch: argument\00" }>
@.vstr.46 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"platform:\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"os=\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.49 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arch=\00" }>
@.vstr.50 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"@platform requires (...) arguments\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected feature name string\00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected keyword argument\00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.56 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected true or false for default\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"desc\00" }>
@.vstr.58 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected string for desc\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"requires\00" }>
@.vstr.60 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected string in requires list\00" }>
@.vstr.61 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"unknown @feature argument: \00" }>

declare i64 @str_eq(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

define i64 @Parser.parse_simple_annotation(i64 %0) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !17, !tbaa !18
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 97), !dbg !17
  %at_pos = alloca i64, align 8, !dbg !17
  store i64 %call, ptr %at_pos, align 8, !dbg !17
    #dbg_declare(ptr %at_pos, !6, !DIExpression(), !22)
  %self2 = load i64, ptr %self, align 8, !dbg !17, !tbaa !18
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !17
  %not.cmp = icmp eq i64 %call3, 0, !dbg !17
  %not = zext i1 %not.cmp to i64, !dbg !17
  %cond = trunc i64 %not to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !17, !tbaa !18
  %call5 = call i64 @Parser.error(i64 %self4, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %self6 = load i64, ptr %self, align 8, !dbg !24, !tbaa !18
  %call7 = call i64 @Parser.advance_lexeme(i64 %self6), !dbg !24
  %name = alloca i64, align 8, !dbg !24
  store i64 %call7, ptr %name, align 8, !dbg !24
    #dbg_declare(ptr %name, !8, !DIExpression(), !25)
  %call8 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !24
  %eq = icmp eq i64 %call8, 1, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond9, label %then10, label %else11, !dbg !24

then10:                                           ; preds = %merge
  ret i64 %call7, !dbg !26

else11:                                           ; preds = %merge
  br label %merge12, !dbg !26

merge12:                                          ; preds = %else11
  %call13 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !26
  %eq14 = icmp eq i64 %call13, 0, !dbg !26
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !26
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !26
  br i1 %cond16, label %then17, label %else18, !dbg !26

then17:                                           ; preds = %merge12
  %call20 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !26
  %eq21 = icmp eq i64 %call20, 0, !dbg !26
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !26
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !26
  br i1 %cond23, label %then24, label %else25, !dbg !26

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !26

merge19:                                          ; preds = %else18, %merge26
  %ifval197 = phi i64 [ %ifval196, %merge26 ], [ 0, %else18 ], !dbg !26
  %call198 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !26
  %eq199 = icmp eq i64 %call198, 1, !dbg !26
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !26
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !26
  br i1 %cond201, label %then202, label %else203, !dbg !26

then24:                                           ; preds = %then17
  %call27 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !26
  %eq28 = icmp eq i64 %call27, 0, !dbg !26
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !26
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !26
  br i1 %cond30, label %then31, label %else32, !dbg !26

else25:                                           ; preds = %then17
  br label %merge26, !dbg !26

merge26:                                          ; preds = %else25, %merge33
  %ifval196 = phi i64 [ %ifval195, %merge33 ], [ 0, %else25 ], !dbg !26
  br label %merge19, !dbg !26

then31:                                           ; preds = %then24
  %call34 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !26
  %eq35 = icmp eq i64 %call34, 0, !dbg !26
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !26
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !26
  br i1 %cond37, label %then38, label %else39, !dbg !26

else32:                                           ; preds = %then24
  br label %merge33, !dbg !26

merge33:                                          ; preds = %else32, %merge40
  %ifval195 = phi i64 [ %ifval194, %merge40 ], [ 0, %else32 ], !dbg !26
  br label %merge26, !dbg !26

then38:                                           ; preds = %then31
  %call41 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !26
  %eq42 = icmp eq i64 %call41, 0, !dbg !26
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !26
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !26
  br i1 %cond44, label %then45, label %else46, !dbg !26

else39:                                           ; preds = %then31
  br label %merge40, !dbg !26

merge40:                                          ; preds = %else39, %merge47
  %ifval194 = phi i64 [ %ifval193, %merge47 ], [ 0, %else39 ], !dbg !26
  br label %merge33, !dbg !26

then45:                                           ; preds = %then38
  %call48 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !26
  %eq49 = icmp eq i64 %call48, 0, !dbg !26
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !26
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !26
  br i1 %cond51, label %then52, label %else53, !dbg !26

else46:                                           ; preds = %then38
  br label %merge47, !dbg !26

merge47:                                          ; preds = %else46, %merge54
  %ifval193 = phi i64 [ %ifval192, %merge54 ], [ 0, %else46 ], !dbg !26
  br label %merge40, !dbg !26

then52:                                           ; preds = %then45
  %call55 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !26
  %eq56 = icmp eq i64 %call55, 0, !dbg !26
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !26
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !26
  br i1 %cond58, label %then59, label %else60, !dbg !26

else53:                                           ; preds = %then45
  br label %merge54, !dbg !26

merge54:                                          ; preds = %else53, %merge61
  %ifval192 = phi i64 [ %ifval191, %merge61 ], [ 0, %else53 ], !dbg !26
  br label %merge47, !dbg !26

then59:                                           ; preds = %then52
  %call62 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !26
  %eq63 = icmp eq i64 %call62, 0, !dbg !26
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !26
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !26
  br i1 %cond65, label %then66, label %else67, !dbg !26

else60:                                           ; preds = %then52
  br label %merge61, !dbg !26

merge61:                                          ; preds = %else60, %merge68
  %ifval191 = phi i64 [ %ifval190, %merge68 ], [ 0, %else60 ], !dbg !26
  br label %merge54, !dbg !26

then66:                                           ; preds = %then59
  %call69 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !26
  %eq70 = icmp eq i64 %call69, 0, !dbg !26
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !26
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !26
  br i1 %cond72, label %then73, label %else74, !dbg !26

else67:                                           ; preds = %then59
  br label %merge68, !dbg !26

merge68:                                          ; preds = %else67, %merge75
  %ifval190 = phi i64 [ %ifval189, %merge75 ], [ 0, %else67 ], !dbg !26
  br label %merge61, !dbg !26

then73:                                           ; preds = %then66
  %call76 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !26
  %eq77 = icmp eq i64 %call76, 0, !dbg !26
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !26
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !26
  br i1 %cond79, label %then80, label %else81, !dbg !26

else74:                                           ; preds = %then66
  br label %merge75, !dbg !26

merge75:                                          ; preds = %else74, %merge82
  %ifval189 = phi i64 [ %ifval188, %merge82 ], [ 0, %else74 ], !dbg !26
  br label %merge68, !dbg !26

then80:                                           ; preds = %then73
  %call83 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !26
  %eq84 = icmp eq i64 %call83, 0, !dbg !26
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !26
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !26
  br i1 %cond86, label %then87, label %else88, !dbg !26

else81:                                           ; preds = %then73
  br label %merge82, !dbg !26

merge82:                                          ; preds = %else81, %merge89
  %ifval188 = phi i64 [ %ifval187, %merge89 ], [ 0, %else81 ], !dbg !26
  br label %merge75, !dbg !26

then87:                                           ; preds = %then80
  %call90 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !26
  %eq91 = icmp eq i64 %call90, 0, !dbg !26
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !26
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !26
  br i1 %cond93, label %then94, label %else95, !dbg !26

else88:                                           ; preds = %then80
  br label %merge89, !dbg !26

merge89:                                          ; preds = %else88, %merge96
  %ifval187 = phi i64 [ %ifval186, %merge96 ], [ 0, %else88 ], !dbg !26
  br label %merge82, !dbg !26

then94:                                           ; preds = %then87
  %call97 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !26
  %eq98 = icmp eq i64 %call97, 0, !dbg !26
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !26
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !26
  br i1 %cond100, label %then101, label %else102, !dbg !26

else95:                                           ; preds = %then87
  br label %merge96, !dbg !26

merge96:                                          ; preds = %else95, %merge103
  %ifval186 = phi i64 [ %ifval185, %merge103 ], [ 0, %else95 ], !dbg !26
  br label %merge89, !dbg !26

then101:                                          ; preds = %then94
  %call104 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !26
  %eq105 = icmp eq i64 %call104, 0, !dbg !26
  %eq.i64106 = zext i1 %eq105 to i64, !dbg !26
  %cond107 = trunc i64 %eq.i64106 to i1, !dbg !26
  br i1 %cond107, label %then108, label %else109, !dbg !26

else102:                                          ; preds = %then94
  br label %merge103, !dbg !26

merge103:                                         ; preds = %else102, %merge110
  %ifval185 = phi i64 [ %ifval184, %merge110 ], [ 0, %else102 ], !dbg !26
  br label %merge96, !dbg !26

then108:                                          ; preds = %then101
  %call111 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !26
  %eq112 = icmp eq i64 %call111, 0, !dbg !26
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !26
  %cond114 = trunc i64 %eq.i64113 to i1, !dbg !26
  br i1 %cond114, label %then115, label %else116, !dbg !26

else109:                                          ; preds = %then101
  br label %merge110, !dbg !26

merge110:                                         ; preds = %else109, %merge117
  %ifval184 = phi i64 [ %ifval183, %merge117 ], [ 0, %else109 ], !dbg !26
  br label %merge103, !dbg !26

then115:                                          ; preds = %then108
  %call118 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !26
  %eq119 = icmp eq i64 %call118, 0, !dbg !26
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !26
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !26
  br i1 %cond121, label %then122, label %else123, !dbg !26

else116:                                          ; preds = %then108
  br label %merge117, !dbg !26

merge117:                                         ; preds = %else116, %merge124
  %ifval183 = phi i64 [ %ifval182, %merge124 ], [ 0, %else116 ], !dbg !26
  br label %merge110, !dbg !26

then122:                                          ; preds = %then115
  %call125 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !26
  %eq126 = icmp eq i64 %call125, 0, !dbg !26
  %eq.i64127 = zext i1 %eq126 to i64, !dbg !26
  %cond128 = trunc i64 %eq.i64127 to i1, !dbg !26
  br i1 %cond128, label %then129, label %else130, !dbg !26

else123:                                          ; preds = %then115
  br label %merge124, !dbg !26

merge124:                                         ; preds = %else123, %merge131
  %ifval182 = phi i64 [ %ifval181, %merge131 ], [ 0, %else123 ], !dbg !26
  br label %merge117, !dbg !26

then129:                                          ; preds = %then122
  %call132 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !26
  %eq133 = icmp eq i64 %call132, 0, !dbg !26
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !26
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !26
  br i1 %cond135, label %then136, label %else137, !dbg !26

else130:                                          ; preds = %then122
  br label %merge131, !dbg !26

merge131:                                         ; preds = %else130, %merge138
  %ifval181 = phi i64 [ %ifval180, %merge138 ], [ 0, %else130 ], !dbg !26
  br label %merge124, !dbg !26

then136:                                          ; preds = %then129
  %call139 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !26
  %eq140 = icmp eq i64 %call139, 0, !dbg !26
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !26
  %cond142 = trunc i64 %eq.i64141 to i1, !dbg !26
  br i1 %cond142, label %then143, label %else144, !dbg !26

else137:                                          ; preds = %then129
  br label %merge138, !dbg !26

merge138:                                         ; preds = %else137, %merge145
  %ifval180 = phi i64 [ %ifval179, %merge145 ], [ 0, %else137 ], !dbg !26
  br label %merge131, !dbg !26

then143:                                          ; preds = %then136
  %call146 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !26
  %eq147 = icmp eq i64 %call146, 0, !dbg !26
  %eq.i64148 = zext i1 %eq147 to i64, !dbg !26
  %cond149 = trunc i64 %eq.i64148 to i1, !dbg !26
  br i1 %cond149, label %then150, label %else151, !dbg !26

else144:                                          ; preds = %then136
  br label %merge145, !dbg !26

merge145:                                         ; preds = %else144, %merge152
  %ifval179 = phi i64 [ %ifval178, %merge152 ], [ 0, %else144 ], !dbg !26
  br label %merge138, !dbg !26

then150:                                          ; preds = %then143
  %call153 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !26
  %eq154 = icmp eq i64 %call153, 0, !dbg !26
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !26
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !26
  br i1 %cond156, label %then157, label %else158, !dbg !26

else151:                                          ; preds = %then143
  br label %merge152, !dbg !26

merge152:                                         ; preds = %else151, %merge159
  %ifval178 = phi i64 [ %ifval177, %merge159 ], [ 0, %else151 ], !dbg !26
  br label %merge145, !dbg !26

then157:                                          ; preds = %then150
  %call160 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !26
  %eq161 = icmp eq i64 %call160, 0, !dbg !26
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !26
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !26
  br i1 %cond163, label %then164, label %else165, !dbg !26

else158:                                          ; preds = %then150
  br label %merge159, !dbg !26

merge159:                                         ; preds = %else158, %merge166
  %ifval177 = phi i64 [ %ifval176, %merge166 ], [ 0, %else158 ], !dbg !26
  br label %merge152, !dbg !26

then164:                                          ; preds = %then157
  %call167 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !26
  %eq168 = icmp eq i64 %call167, 0, !dbg !26
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !26
  %cond170 = trunc i64 %eq.i64169 to i1, !dbg !26
  br i1 %cond170, label %then171, label %else172, !dbg !26

else165:                                          ; preds = %then157
  br label %merge166, !dbg !26

merge166:                                         ; preds = %else165, %merge173
  %ifval176 = phi i64 [ %ifval, %merge173 ], [ 0, %else165 ], !dbg !26
  br label %merge159, !dbg !26

then171:                                          ; preds = %then164
  %self174 = load i64, ptr %self, align 8, !dbg !26, !tbaa !18
  %call175 = call i64 @Parser.error(i64 %self174, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !26
  br label %merge173, !dbg !26

else172:                                          ; preds = %then164
  br label %merge173, !dbg !26

merge173:                                         ; preds = %else172, %then171
  %ifval = phi i64 [ %call175, %then171 ], [ 0, %else172 ], !dbg !26
  br label %merge166, !dbg !26

then202:                                          ; preds = %merge19
  %self205 = load i64, ptr %self, align 8, !dbg !26, !tbaa !18
  %call206 = call i64 @Parser.check(i64 %self205, i64 53), !dbg !26
  %cond207 = trunc i64 %call206 to i1, !dbg !26
  br i1 %cond207, label %then208, label %else209, !dbg !26

else203:                                          ; preds = %merge19
  br label %merge204, !dbg !27

merge204:                                         ; preds = %else203
  %call252 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !27
  %eq253 = icmp eq i64 %call252, 1, !dbg !27
  %eq.i64254 = zext i1 %eq253 to i64, !dbg !27
  %cond255 = trunc i64 %eq.i64254 to i1, !dbg !27
  br i1 %cond255, label %then256, label %else257, !dbg !27

then208:                                          ; preds = %then202
  %self211 = load i64, ptr %self, align 8, !dbg !26, !tbaa !18
  %call212 = call i64 @Parser.advance(i64 %self211), !dbg !26
  %self213 = load i64, ptr %self, align 8, !dbg !26, !tbaa !18
  %call214 = call i64 @Parser.check(i64 %self213, i64 6), !dbg !26
  %cond215 = trunc i64 %call214 to i1, !dbg !26
  br i1 %cond215, label %then216, label %else217, !dbg !26

else209:                                          ; preds = %then202
  br label %merge210, !dbg !28

merge210:                                         ; preds = %else209, %merge247
  %ifval251 = phi i64 [ %ifval250, %merge247 ], [ 0, %else209 ], !dbg !28
  ret i64 %call7, !dbg !27

then216:                                          ; preds = %then208
  %self219 = load i64, ptr %self, align 8, !dbg !29, !tbaa !18
  %call220 = call i64 @Parser.parse_string_content(i64 %self219), !dbg !29
  %section = alloca i64, align 8, !dbg !29
  store i64 %call220, ptr %section, align 8, !dbg !29
    #dbg_declare(ptr %section, !9, !DIExpression(), !30)
  %self221 = load i64, ptr %self, align 8, !dbg !29, !tbaa !18
  %call222 = call i64 @Parser.check(i64 %self221, i64 54), !dbg !29
  %cond223 = trunc i64 %call222 to i1, !dbg !29
  br i1 %cond223, label %then224, label %else225, !dbg !29

else217:                                          ; preds = %then208
  br label %merge218, !dbg !31

merge218:                                         ; preds = %else217
  br label %while.cond, !dbg !28

then224:                                          ; preds = %then216
  %self227 = load i64, ptr %self, align 8, !dbg !29, !tbaa !18
  %call228 = call i64 @Parser.advance(i64 %self227), !dbg !29
  br label %merge226, !dbg !29

else225:                                          ; preds = %then216
  br label %merge226, !dbg !29

merge226:                                         ; preds = %else225, %then224
  %ifval229 = phi i64 [ %call228, %then224 ], [ 0, %else225 ], !dbg !29
  %call230 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call220), !dbg !31
  ret i64 %call230, !dbg !31

while.cond:                                       ; preds = %while.body, %merge218
  %self231 = load i64, ptr %self, align 8, !dbg !28, !tbaa !18
  %call232 = call i64 @Parser.check(i64 %self231, i64 54), !dbg !28
  %not.cmp233 = icmp eq i64 %call232, 0, !dbg !28
  %not234 = zext i1 %not.cmp233 to i64, !dbg !28
  %and.l = trunc i64 %not234 to i1, !dbg !28
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !28

while.body:                                       ; preds = %and.merge
  %self240 = load i64, ptr %self, align 8, !dbg !28, !tbaa !18
  %call241 = call i64 @Parser.advance(i64 %self240), !dbg !28
  br label %while.cond, !dbg !28

while.end:                                        ; preds = %and.merge
  %self242 = load i64, ptr %self, align 8, !dbg !28, !tbaa !18
  %call243 = call i64 @Parser.check(i64 %self242, i64 54), !dbg !28
  %cond244 = trunc i64 %call243 to i1, !dbg !28
  br i1 %cond244, label %then245, label %else246, !dbg !28

and.rhs:                                          ; preds = %while.cond
  %self235 = load i64, ptr %self, align 8, !dbg !28, !tbaa !18
  %call236 = call i64 @Parser.at_end(i64 %self235), !dbg !28
  %not.cmp237 = icmp eq i64 %call236, 0, !dbg !28
  %not238 = zext i1 %not.cmp237 to i64, !dbg !28
  %and.r = trunc i64 %not238 to i1, !dbg !28
  br label %and.merge, !dbg !28

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not238, %and.rhs ], !dbg !28
  %cond239 = trunc i64 %and to i1, !dbg !28
  br i1 %cond239, label %while.body, label %while.end, !dbg !28

then245:                                          ; preds = %while.end
  %self248 = load i64, ptr %self, align 8, !dbg !28, !tbaa !18
  %call249 = call i64 @Parser.advance(i64 %self248), !dbg !28
  br label %merge247, !dbg !28

else246:                                          ; preds = %while.end
  br label %merge247, !dbg !28

merge247:                                         ; preds = %else246, %then245
  %ifval250 = phi i64 [ %call249, %then245 ], [ 0, %else246 ], !dbg !28
  br label %merge210, !dbg !28

then256:                                          ; preds = %merge204
  %self259 = load i64, ptr %self, align 8, !dbg !32, !tbaa !18
  %call260 = call i64 @Parser.parse_sandbox_annotation_args(i64 %self259, i64 %call), !dbg !32
  ret i64 %call260, !dbg !32

else257:                                          ; preds = %merge204
  br label %merge258, !dbg !32

merge258:                                         ; preds = %else257
  %call261 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !32
  %eq262 = icmp eq i64 %call261, 1, !dbg !32
  %eq.i64263 = zext i1 %eq262 to i64, !dbg !32
  %cond264 = trunc i64 %eq.i64263 to i1, !dbg !32
  br i1 %cond264, label %then265, label %else266, !dbg !32

then265:                                          ; preds = %merge258
  %self268 = load i64, ptr %self, align 8, !dbg !33, !tbaa !18
  %call269 = call i64 @Parser.parse_isolated_annotation_args(i64 %self268, i64 %call), !dbg !33
  ret i64 %call269, !dbg !33

else266:                                          ; preds = %merge258
  br label %merge267, !dbg !33

merge267:                                         ; preds = %else266
  %call270 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !33
  %eq271 = icmp eq i64 %call270, 1, !dbg !33
  %eq.i64272 = zext i1 %eq271 to i64, !dbg !33
  %cond273 = trunc i64 %eq.i64272 to i1, !dbg !33
  br i1 %cond273, label %then274, label %else275, !dbg !33

then274:                                          ; preds = %merge267
  %self277 = load i64, ptr %self, align 8, !dbg !34, !tbaa !18
  %call278 = call i64 @Parser.parse_capabilities_annotation_args(i64 %self277, i64 %call), !dbg !34
  ret i64 %call278, !dbg !34

else275:                                          ; preds = %merge267
  br label %merge276, !dbg !34

merge276:                                         ; preds = %else275
  %call279 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !34
  %eq280 = icmp eq i64 %call279, 1, !dbg !34
  %eq.i64281 = zext i1 %eq280 to i64, !dbg !34
  %cond282 = trunc i64 %eq.i64281 to i1, !dbg !34
  br i1 %cond282, label %then283, label %else284, !dbg !34

then283:                                          ; preds = %merge276
  %self286 = load i64, ptr %self, align 8, !dbg !34, !tbaa !18
  %call287 = call i64 @Parser.check(i64 %self286, i64 53), !dbg !34
  %cond288 = trunc i64 %call287 to i1, !dbg !34
  br i1 %cond288, label %then289, label %else290, !dbg !34

else284:                                          ; preds = %merge276
  br label %merge285, !dbg !35

merge285:                                         ; preds = %else284
  %call347 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !35
  %eq348 = icmp eq i64 %call347, 1, !dbg !35
  %eq.i64349 = zext i1 %eq348 to i64, !dbg !35
  %cond350 = trunc i64 %eq.i64349 to i1, !dbg !35
  br i1 %cond350, label %then351, label %else352, !dbg !35

then289:                                          ; preds = %then283
  %self292 = load i64, ptr %self, align 8, !dbg !34, !tbaa !18
  %call293 = call i64 @Parser.advance(i64 %self292), !dbg !34
  %self294 = load i64, ptr %self, align 8, !dbg !34, !tbaa !18
  %call295 = call i64 @Parser.check(i64 %self294, i64 4), !dbg !34
  %cond296 = trunc i64 %call295 to i1, !dbg !34
  br i1 %cond296, label %then297, label %else298, !dbg !34

else290:                                          ; preds = %then283
  %self344 = load i64, ptr %self, align 8, !dbg !36, !tbaa !18
  %call345 = call i64 @Parser.error(i64 %self344, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !36
  br label %merge291, !dbg !36

merge291:                                         ; preds = %else290, %merge340
  %ifval346 = phi i64 [ %ifval343, %merge340 ], [ %call345, %else290 ], !dbg !36
  ret i64 %call7, !dbg !35

then297:                                          ; preds = %then289
  %self300 = load i64, ptr %self, align 8, !dbg !37, !tbaa !18
  %call301 = call i64 @Parser.advance_lexeme(i64 %self300), !dbg !37
  %val = alloca i64, align 8, !dbg !37
  store i64 %call301, ptr %val, align 8, !dbg !37
    #dbg_declare(ptr %val, !10, !DIExpression(), !38)
  %self302 = load i64, ptr %self, align 8, !dbg !37, !tbaa !18
  %call303 = call i64 @Parser.check(i64 %self302, i64 54), !dbg !37
  %cond304 = trunc i64 %call303 to i1, !dbg !37
  br i1 %cond304, label %then305, label %else306, !dbg !37

else298:                                          ; preds = %then289
  br label %merge299, !dbg !39

merge299:                                         ; preds = %else298
  %self312 = load i64, ptr %self, align 8, !dbg !39, !tbaa !18
  %self313 = load i64, ptr %self, align 8, !dbg !39, !tbaa !18
  %call314 = call i64 @Parser.cur_pos(i64 %self313), !dbg !39
  %call315 = call i64 @Parser.error(i64 %self312, i64 %call314, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !39
  br label %while.cond316, !dbg !36

then305:                                          ; preds = %then297
  %self308 = load i64, ptr %self, align 8, !dbg !37, !tbaa !18
  %call309 = call i64 @Parser.advance(i64 %self308), !dbg !37
  br label %merge307, !dbg !37

else306:                                          ; preds = %then297
  br label %merge307, !dbg !37

merge307:                                         ; preds = %else306, %then305
  %ifval310 = phi i64 [ %call309, %then305 ], [ 0, %else306 ], !dbg !37
  %call311 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call301), !dbg !39
  ret i64 %call311, !dbg !39

while.cond316:                                    ; preds = %while.body317, %merge299
  %self319 = load i64, ptr %self, align 8, !dbg !36, !tbaa !18
  %call320 = call i64 @Parser.check(i64 %self319, i64 54), !dbg !36
  %not.cmp321 = icmp eq i64 %call320, 0, !dbg !36
  %not322 = zext i1 %not.cmp321 to i64, !dbg !36
  %and.l323 = trunc i64 %not322 to i1, !dbg !36
  br i1 %and.l323, label %and.rhs324, label %and.merge325, !dbg !36

while.body317:                                    ; preds = %and.merge325
  %self333 = load i64, ptr %self, align 8, !dbg !36, !tbaa !18
  %call334 = call i64 @Parser.advance(i64 %self333), !dbg !36
  br label %while.cond316, !dbg !36

while.end318:                                     ; preds = %and.merge325
  %self335 = load i64, ptr %self, align 8, !dbg !36, !tbaa !18
  %call336 = call i64 @Parser.check(i64 %self335, i64 54), !dbg !36
  %cond337 = trunc i64 %call336 to i1, !dbg !36
  br i1 %cond337, label %then338, label %else339, !dbg !36

and.rhs324:                                       ; preds = %while.cond316
  %self326 = load i64, ptr %self, align 8, !dbg !36, !tbaa !18
  %call327 = call i64 @Parser.at_end(i64 %self326), !dbg !36
  %not.cmp328 = icmp eq i64 %call327, 0, !dbg !36
  %not329 = zext i1 %not.cmp328 to i64, !dbg !36
  %and.r330 = trunc i64 %not329 to i1, !dbg !36
  br label %and.merge325, !dbg !36

and.merge325:                                     ; preds = %and.rhs324, %while.cond316
  %and331 = phi i64 [ 0, %while.cond316 ], [ %not329, %and.rhs324 ], !dbg !36
  %cond332 = trunc i64 %and331 to i1, !dbg !36
  br i1 %cond332, label %while.body317, label %while.end318, !dbg !36

then338:                                          ; preds = %while.end318
  %self341 = load i64, ptr %self, align 8, !dbg !36, !tbaa !18
  %call342 = call i64 @Parser.advance(i64 %self341), !dbg !36
  br label %merge340, !dbg !36

else339:                                          ; preds = %while.end318
  br label %merge340, !dbg !36

merge340:                                         ; preds = %else339, %then338
  %ifval343 = phi i64 [ %call342, %then338 ], [ 0, %else339 ], !dbg !36
  br label %merge291, !dbg !36

then351:                                          ; preds = %merge285
  %self354 = load i64, ptr %self, align 8, !dbg !35, !tbaa !18
  %call355 = call i64 @Parser.check(i64 %self354, i64 53), !dbg !35
  %cond356 = trunc i64 %call355 to i1, !dbg !35
  br i1 %cond356, label %then357, label %else358, !dbg !35

else352:                                          ; preds = %merge285
  br label %merge353, !dbg !40

merge353:                                         ; preds = %else352
  %call416 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !40
  %eq417 = icmp eq i64 %call416, 1, !dbg !40
  %eq.i64418 = zext i1 %eq417 to i64, !dbg !40
  %cond419 = trunc i64 %eq.i64418 to i1, !dbg !40
  br i1 %cond419, label %then420, label %else421, !dbg !40

then357:                                          ; preds = %then351
  %self360 = load i64, ptr %self, align 8, !dbg !35, !tbaa !18
  %call361 = call i64 @Parser.advance(i64 %self360), !dbg !35
  %self362 = load i64, ptr %self, align 8, !dbg !35, !tbaa !18
  %call363 = call i64 @Parser.check(i64 %self362, i64 4), !dbg !35
  %cond364 = trunc i64 %call363 to i1, !dbg !35
  br i1 %cond364, label %then365, label %else366, !dbg !35

else358:                                          ; preds = %then351
  %self413 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call414 = call i64 @Parser.error(i64 %self413, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !41
  br label %merge359, !dbg !41

merge359:                                         ; preds = %else358, %merge409
  %ifval415 = phi i64 [ %ifval412, %merge409 ], [ %call414, %else358 ], !dbg !41
  ret i64 %call7, !dbg !40

then365:                                          ; preds = %then357
  %self368 = load i64, ptr %self, align 8, !dbg !42, !tbaa !18
  %call369 = call i64 @Parser.advance_lexeme(i64 %self368), !dbg !42
  %val370 = alloca i64, align 8, !dbg !42
  store i64 %call369, ptr %val370, align 8, !dbg !42
    #dbg_declare(ptr %val370, !11, !DIExpression(), !43)
  %self371 = load i64, ptr %self, align 8, !dbg !42, !tbaa !18
  %call372 = call i64 @Parser.check(i64 %self371, i64 54), !dbg !42
  %cond373 = trunc i64 %call372 to i1, !dbg !42
  br i1 %cond373, label %then374, label %else375, !dbg !42

else366:                                          ; preds = %then357
  br label %merge367, !dbg !44

merge367:                                         ; preds = %else366
  %self381 = load i64, ptr %self, align 8, !dbg !44, !tbaa !18
  %self382 = load i64, ptr %self, align 8, !dbg !44, !tbaa !18
  %call383 = call i64 @Parser.cur_pos(i64 %self382), !dbg !44
  %call384 = call i64 @Parser.error(i64 %self381, i64 %call383, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !44
  br label %while.cond385, !dbg !41

then374:                                          ; preds = %then365
  %self377 = load i64, ptr %self, align 8, !dbg !42, !tbaa !18
  %call378 = call i64 @Parser.advance(i64 %self377), !dbg !42
  br label %merge376, !dbg !42

else375:                                          ; preds = %then365
  br label %merge376, !dbg !42

merge376:                                         ; preds = %else375, %then374
  %ifval379 = phi i64 [ %call378, %then374 ], [ 0, %else375 ], !dbg !42
  %call380 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %call369), !dbg !44
  ret i64 %call380, !dbg !44

while.cond385:                                    ; preds = %while.body386, %merge367
  %self388 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call389 = call i64 @Parser.check(i64 %self388, i64 54), !dbg !41
  %not.cmp390 = icmp eq i64 %call389, 0, !dbg !41
  %not391 = zext i1 %not.cmp390 to i64, !dbg !41
  %and.l392 = trunc i64 %not391 to i1, !dbg !41
  br i1 %and.l392, label %and.rhs393, label %and.merge394, !dbg !41

while.body386:                                    ; preds = %and.merge394
  %self402 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call403 = call i64 @Parser.advance(i64 %self402), !dbg !41
  br label %while.cond385, !dbg !41

while.end387:                                     ; preds = %and.merge394
  %self404 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call405 = call i64 @Parser.check(i64 %self404, i64 54), !dbg !41
  %cond406 = trunc i64 %call405 to i1, !dbg !41
  br i1 %cond406, label %then407, label %else408, !dbg !41

and.rhs393:                                       ; preds = %while.cond385
  %self395 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call396 = call i64 @Parser.at_end(i64 %self395), !dbg !41
  %not.cmp397 = icmp eq i64 %call396, 0, !dbg !41
  %not398 = zext i1 %not.cmp397 to i64, !dbg !41
  %and.r399 = trunc i64 %not398 to i1, !dbg !41
  br label %and.merge394, !dbg !41

and.merge394:                                     ; preds = %and.rhs393, %while.cond385
  %and400 = phi i64 [ 0, %while.cond385 ], [ %not398, %and.rhs393 ], !dbg !41
  %cond401 = trunc i64 %and400 to i1, !dbg !41
  br i1 %cond401, label %while.body386, label %while.end387, !dbg !41

then407:                                          ; preds = %while.end387
  %self410 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call411 = call i64 @Parser.advance(i64 %self410), !dbg !41
  br label %merge409, !dbg !41

else408:                                          ; preds = %while.end387
  br label %merge409, !dbg !41

merge409:                                         ; preds = %else408, %then407
  %ifval412 = phi i64 [ %call411, %then407 ], [ 0, %else408 ], !dbg !41
  br label %merge359, !dbg !41

then420:                                          ; preds = %merge353
  %self423 = load i64, ptr %self, align 8, !dbg !40, !tbaa !18
  %call424 = call i64 @Parser.check(i64 %self423, i64 53), !dbg !40
  %cond425 = trunc i64 %call424 to i1, !dbg !40
  br i1 %cond425, label %then426, label %else427, !dbg !40

else421:                                          ; preds = %merge353
  br label %merge422, !dbg !45

merge422:                                         ; preds = %else421
  %self567 = load i64, ptr %self, align 8, !dbg !45, !tbaa !18
  %call568 = call i64 @Parser.check(i64 %self567, i64 53), !dbg !45
  %cond569 = trunc i64 %call568 to i1, !dbg !45
  br i1 %cond569, label %then570, label %else571, !dbg !45

then426:                                          ; preds = %then420
  %self429 = load i64, ptr %self, align 8, !dbg !40, !tbaa !18
  %call430 = call i64 @Parser.advance(i64 %self429), !dbg !40
  %plat_os = alloca i64, align 8, !dbg !46
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %plat_os, align 8, !dbg !46, !tbaa !18
    #dbg_declare(ptr %plat_os, !12, !DIExpression(), !47)
  %plat_arch = alloca i64, align 8, !dbg !48
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %plat_arch, align 8, !dbg !48, !tbaa !18
    #dbg_declare(ptr %plat_arch, !13, !DIExpression(), !49)
  br label %while.cond431, !dbg !50

else427:                                          ; preds = %then420
  %self565 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %call566 = call i64 @Parser.error(i64 %self565, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !51
  br label %merge428, !dbg !51

merge428:                                         ; preds = %else427
  ret i64 %call7, !dbg !45

while.cond431:                                    ; preds = %merge497, %then426
  %self434 = load i64, ptr %self, align 8, !dbg !50, !tbaa !18
  %call435 = call i64 @Parser.check(i64 %self434, i64 54), !dbg !50
  %not.cmp436 = icmp eq i64 %call435, 0, !dbg !50
  %not437 = zext i1 %not.cmp436 to i64, !dbg !50
  %and.l438 = trunc i64 %not437 to i1, !dbg !50
  br i1 %and.l438, label %and.rhs439, label %and.merge440, !dbg !50

while.body432:                                    ; preds = %and.merge440
  %self448 = load i64, ptr %self, align 8, !dbg !50, !tbaa !18
  %call449 = call i64 @Parser.check(i64 %self448, i64 3), !dbg !50
  %cond450 = trunc i64 %call449 to i1, !dbg !50
  br i1 %cond450, label %then451, label %else452, !dbg !50

while.end433:                                     ; preds = %and.merge440
  %self501 = load i64, ptr %self, align 8, !dbg !52, !tbaa !18
  %call502 = call i64 @Parser.check(i64 %self501, i64 54), !dbg !52
  %cond503 = trunc i64 %call502 to i1, !dbg !52
  br i1 %cond503, label %then504, label %else505, !dbg !52

and.rhs439:                                       ; preds = %while.cond431
  %self441 = load i64, ptr %self, align 8, !dbg !50, !tbaa !18
  %call442 = call i64 @Parser.at_end(i64 %self441), !dbg !50
  %not.cmp443 = icmp eq i64 %call442, 0, !dbg !50
  %not444 = zext i1 %not.cmp443 to i64, !dbg !50
  %and.r445 = trunc i64 %not444 to i1, !dbg !50
  br label %and.merge440, !dbg !50

and.merge440:                                     ; preds = %and.rhs439, %while.cond431
  %and446 = phi i64 [ 0, %while.cond431 ], [ %not444, %and.rhs439 ], !dbg !50
  %cond447 = trunc i64 %and446 to i1, !dbg !50
  br i1 %cond447, label %while.body432, label %while.end433, !dbg !50

then451:                                          ; preds = %while.body432
  %self454 = load i64, ptr %self, align 8, !dbg !53, !tbaa !18
  %call455 = call i64 @Parser.advance_lexeme(i64 %self454), !dbg !53
  %key = alloca i64, align 8, !dbg !53
  store i64 %call455, ptr %key, align 8, !dbg !53
    #dbg_declare(ptr %key, !14, !DIExpression(), !54)
  %self456 = load i64, ptr %self, align 8, !dbg !53, !tbaa !18
  %call457 = call i64 @Parser.check(i64 %self456, i64 61), !dbg !53
  %cond458 = trunc i64 %call457 to i1, !dbg !53
  br i1 %cond458, label %then459, label %else460, !dbg !53

else452:                                          ; preds = %while.body432
  br label %merge453, !dbg !52

merge453:                                         ; preds = %else452, %merge470
  %ifval491 = phi i64 [ %ifval490, %merge470 ], [ 0, %else452 ], !dbg !52
  %self492 = load i64, ptr %self, align 8, !dbg !52, !tbaa !18
  %call493 = call i64 @Parser.check(i64 %self492, i64 59), !dbg !52
  %cond494 = trunc i64 %call493 to i1, !dbg !52
  br i1 %cond494, label %then495, label %else496, !dbg !52

then459:                                          ; preds = %then451
  %self462 = load i64, ptr %self, align 8, !dbg !53, !tbaa !18
  %call463 = call i64 @Parser.advance(i64 %self462), !dbg !53
  br label %merge461, !dbg !53

else460:                                          ; preds = %then451
  br label %merge461, !dbg !53

merge461:                                         ; preds = %else460, %then459
  %ifval464 = phi i64 [ %call463, %then459 ], [ 0, %else460 ], !dbg !53
  %self465 = load i64, ptr %self, align 8, !dbg !53, !tbaa !18
  %call466 = call i64 @Parser.check(i64 %self465, i64 6), !dbg !53
  %cond467 = trunc i64 %call466 to i1, !dbg !53
  br i1 %cond467, label %then468, label %else469, !dbg !53

then468:                                          ; preds = %merge461
  %self471 = load i64, ptr %self, align 8, !dbg !55, !tbaa !18
  %call472 = call i64 @Parser.parse_string_content(i64 %self471), !dbg !55
  %val473 = alloca i64, align 8, !dbg !55
  store i64 %call472, ptr %val473, align 8, !dbg !55
    #dbg_declare(ptr %val473, !15, !DIExpression(), !56)
  %call474 = call i64 @str_eq(i64 %call455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !55
  %eq475 = icmp eq i64 %call474, 1, !dbg !55
  %eq.i64476 = zext i1 %eq475 to i64, !dbg !55
  %cond477 = trunc i64 %eq.i64476 to i1, !dbg !55
  br i1 %cond477, label %then478, label %else479, !dbg !55

else469:                                          ; preds = %merge461
  br label %merge470, !dbg !52

merge470:                                         ; preds = %else469, %merge480
  %ifval490 = phi i64 [ %ifval489, %merge480 ], [ 0, %else469 ], !dbg !52
  br label %merge453, !dbg !52

then478:                                          ; preds = %then468
  store i64 %call472, ptr %plat_os, align 8, !dbg !57, !tbaa !18
  br label %merge480, !dbg !57

else479:                                          ; preds = %then468
  %call481 = call i64 @str_eq(i64 %call455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !57
  %eq482 = icmp eq i64 %call481, 1, !dbg !57
  %eq.i64483 = zext i1 %eq482 to i64, !dbg !57
  %cond484 = trunc i64 %eq.i64483 to i1, !dbg !57
  br i1 %cond484, label %then485, label %else486, !dbg !57

merge480:                                         ; preds = %merge487, %then478
  %ifval489 = phi i64 [ %call472, %then478 ], [ %ifval488, %merge487 ], !dbg !52
  br label %merge470, !dbg !52

then485:                                          ; preds = %else479
  store i64 %call472, ptr %plat_arch, align 8, !dbg !52, !tbaa !18
  br label %merge487, !dbg !52

else486:                                          ; preds = %else479
  br label %merge487, !dbg !52

merge487:                                         ; preds = %else486, %then485
  %ifval488 = phi i64 [ %call472, %then485 ], [ 0, %else486 ], !dbg !52
  br label %merge480, !dbg !52

then495:                                          ; preds = %merge453
  %self498 = load i64, ptr %self, align 8, !dbg !52, !tbaa !18
  %call499 = call i64 @Parser.advance(i64 %self498), !dbg !52
  br label %merge497, !dbg !52

else496:                                          ; preds = %merge453
  br label %merge497, !dbg !52

merge497:                                         ; preds = %else496, %then495
  %ifval500 = phi i64 [ %call499, %then495 ], [ 0, %else496 ], !dbg !52
  br label %while.cond431, !dbg !52

then504:                                          ; preds = %while.end433
  %self507 = load i64, ptr %self, align 8, !dbg !52, !tbaa !18
  %call508 = call i64 @Parser.advance(i64 %self507), !dbg !52
  br label %merge506, !dbg !52

else505:                                          ; preds = %while.end433
  br label %merge506, !dbg !52

merge506:                                         ; preds = %else505, %then504
  %ifval509 = phi i64 [ %call508, %then504 ], [ 0, %else505 ], !dbg !52
  %plat_os510 = load i64, ptr %plat_os, align 8, !dbg !52, !tbaa !18
  %call511 = call i64 @strlen(i64 %plat_os510), !dbg !52
  %eq512 = icmp eq i64 %call511, 0, !dbg !52
  %eq.i64513 = zext i1 %eq512 to i64, !dbg !52
  %cond514 = trunc i64 %eq.i64513 to i1, !dbg !52
  br i1 %cond514, label %then515, label %else516, !dbg !52

then515:                                          ; preds = %merge506
  %plat_arch518 = load i64, ptr %plat_arch, align 8, !dbg !52, !tbaa !18
  %call519 = call i64 @strlen(i64 %plat_arch518), !dbg !52
  %eq520 = icmp eq i64 %call519, 0, !dbg !52
  %eq.i64521 = zext i1 %eq520 to i64, !dbg !52
  %cond522 = trunc i64 %eq.i64521 to i1, !dbg !52
  br i1 %cond522, label %then523, label %else524, !dbg !52

else516:                                          ; preds = %merge506
  br label %merge517, !dbg !58

merge517:                                         ; preds = %else516, %merge525
  %ifval528 = phi i64 [ 0, %merge525 ], [ 0, %else516 ], !dbg !58
  %encoded = alloca i64, align 8, !dbg !59
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %encoded, align 8, !dbg !59, !tbaa !18
    #dbg_declare(ptr %encoded, !16, !DIExpression(), !60)
  %plat_os529 = load i64, ptr %plat_os, align 8, !dbg !59, !tbaa !18
  %call530 = call i64 @strlen(i64 %plat_os529), !dbg !59
  %gt = icmp sgt i64 %call530, 0, !dbg !59
  %gt.i64 = zext i1 %gt to i64, !dbg !59
  %cond531 = trunc i64 %gt.i64 to i1, !dbg !59
  br i1 %cond531, label %then532, label %else533, !dbg !59

then523:                                          ; preds = %then515
  %self526 = load i64, ptr %self, align 8, !dbg !52, !tbaa !18
  %call527 = call i64 @Parser.error(i64 %self526, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !52
  ret i64 %call7, !dbg !58

else524:                                          ; preds = %then515
  br label %merge525, !dbg !58

merge525:                                         ; preds = %else524
  br label %merge517, !dbg !58

then532:                                          ; preds = %merge517
  %encoded535 = load i64, ptr %encoded, align 8, !dbg !61, !tbaa !18
  %plat_os536 = load i64, ptr %plat_os, align 8, !dbg !61, !tbaa !18
  %call537 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %plat_os536), !dbg !61
  %call538 = call i64 @__vela_string_concat(i64 %encoded535, i64 %call537), !dbg !61
  store i64 %call538, ptr %encoded, align 8, !dbg !61, !tbaa !18
  br label %merge534, !dbg !61

else533:                                          ; preds = %merge517
  br label %merge534, !dbg !61

merge534:                                         ; preds = %else533, %then532
  %ifval539 = phi i64 [ %call538, %then532 ], [ 0, %else533 ], !dbg !61
  %plat_arch540 = load i64, ptr %plat_arch, align 8, !dbg !61, !tbaa !18
  %call541 = call i64 @strlen(i64 %plat_arch540), !dbg !61
  %gt542 = icmp sgt i64 %call541, 0, !dbg !61
  %gt.i64543 = zext i1 %gt542 to i64, !dbg !61
  %cond544 = trunc i64 %gt.i64543 to i1, !dbg !61
  br i1 %cond544, label %then545, label %else546, !dbg !61

then545:                                          ; preds = %merge534
  %plat_os548 = load i64, ptr %plat_os, align 8, !dbg !61, !tbaa !18
  %call549 = call i64 @strlen(i64 %plat_os548), !dbg !61
  %gt550 = icmp sgt i64 %call549, 0, !dbg !61
  %gt.i64551 = zext i1 %gt550 to i64, !dbg !61
  %cond552 = trunc i64 %gt.i64551 to i1, !dbg !61
  br i1 %cond552, label %then553, label %else554, !dbg !61

else546:                                          ; preds = %merge534
  br label %merge547, !dbg !62

merge547:                                         ; preds = %else546, %merge555
  %ifval563 = phi i64 [ %call562, %merge555 ], [ 0, %else546 ], !dbg !62
  %encoded564 = load i64, ptr %encoded, align 8, !dbg !51, !tbaa !18
  ret i64 %encoded564, !dbg !51

then553:                                          ; preds = %then545
  %encoded556 = load i64, ptr %encoded, align 8, !dbg !63, !tbaa !18
  %call557 = call i64 @__vela_string_concat(i64 %encoded556, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !63
  store i64 %call557, ptr %encoded, align 8, !dbg !63, !tbaa !18
  br label %merge555, !dbg !63

else554:                                          ; preds = %then545
  br label %merge555, !dbg !63

merge555:                                         ; preds = %else554, %then553
  %ifval558 = phi i64 [ %call557, %then553 ], [ 0, %else554 ], !dbg !63
  %encoded559 = load i64, ptr %encoded, align 8, !dbg !62, !tbaa !18
  %plat_arch560 = load i64, ptr %plat_arch, align 8, !dbg !62, !tbaa !18
  %call561 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %plat_arch560), !dbg !62
  %call562 = call i64 @__vela_string_concat(i64 %encoded559, i64 %call561), !dbg !62
  store i64 %call562, ptr %encoded, align 8, !dbg !62, !tbaa !18
  br label %merge547, !dbg !62

then570:                                          ; preds = %merge422
  %self573 = load i64, ptr %self, align 8, !dbg !45, !tbaa !18
  %call574 = call i64 @Parser.advance(i64 %self573), !dbg !45
  br label %while.cond575, !dbg !64

else571:                                          ; preds = %merge422
  br label %merge572, !dbg !64

merge572:                                         ; preds = %else571, %merge599
  %ifval603 = phi i64 [ %ifval602, %merge599 ], [ 0, %else571 ], !dbg !64
  ret i64 %call7, !dbg !65

while.cond575:                                    ; preds = %while.body576, %then570
  %self578 = load i64, ptr %self, align 8, !dbg !64, !tbaa !18
  %call579 = call i64 @Parser.check(i64 %self578, i64 54), !dbg !64
  %not.cmp580 = icmp eq i64 %call579, 0, !dbg !64
  %not581 = zext i1 %not.cmp580 to i64, !dbg !64
  %and.l582 = trunc i64 %not581 to i1, !dbg !64
  br i1 %and.l582, label %and.rhs583, label %and.merge584, !dbg !64

while.body576:                                    ; preds = %and.merge584
  %self592 = load i64, ptr %self, align 8, !dbg !64, !tbaa !18
  %call593 = call i64 @Parser.advance(i64 %self592), !dbg !64
  br label %while.cond575, !dbg !64

while.end577:                                     ; preds = %and.merge584
  %self594 = load i64, ptr %self, align 8, !dbg !64, !tbaa !18
  %call595 = call i64 @Parser.check(i64 %self594, i64 54), !dbg !64
  %cond596 = trunc i64 %call595 to i1, !dbg !64
  br i1 %cond596, label %then597, label %else598, !dbg !64

and.rhs583:                                       ; preds = %while.cond575
  %self585 = load i64, ptr %self, align 8, !dbg !64, !tbaa !18
  %call586 = call i64 @Parser.at_end(i64 %self585), !dbg !64
  %not.cmp587 = icmp eq i64 %call586, 0, !dbg !64
  %not588 = zext i1 %not.cmp587 to i64, !dbg !64
  %and.r589 = trunc i64 %not588 to i1, !dbg !64
  br label %and.merge584, !dbg !64

and.merge584:                                     ; preds = %and.rhs583, %while.cond575
  %and590 = phi i64 [ 0, %while.cond575 ], [ %not588, %and.rhs583 ], !dbg !64
  %cond591 = trunc i64 %and590 to i1, !dbg !64
  br i1 %cond591, label %while.body576, label %while.end577, !dbg !64

then597:                                          ; preds = %while.end577
  %self600 = load i64, ptr %self, align 8, !dbg !64, !tbaa !18
  %call601 = call i64 @Parser.advance(i64 %self600), !dbg !64
  br label %merge599, !dbg !64

else598:                                          ; preds = %while.end577
  br label %merge599, !dbg !64

merge599:                                         ; preds = %else598, %then597
  %ifval602 = phi i64 [ %call601, %then597 ], [ 0, %else598 ], !dbg !64
  br label %merge572, !dbg !64
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Parser.check(i64, i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.parse_string_content(i64)

declare i64 @Parser.at_end(i64)

declare i64 @Parser.parse_sandbox_annotation_args(i64, i64)

declare i64 @Parser.parse_isolated_annotation_args(i64, i64)

declare i64 @Parser.parse_capabilities_annotation_args(i64, i64)

declare i64 @Parser.cur_pos(i64)

define i64 @Parser.parse_feature_decl(i64 %0, i64 %1) !dbg !66 {
entry:
  %self = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %self, align 8, !dbg !65
  %pos = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %pos, align 8, !dbg !65
  %self1 = load i64, ptr %self, align 8, !dbg !65, !tbaa !18
  %call = call i64 @Parser.expect(i64 %self1, i64 53), !dbg !65
  %feat_name = alloca i64, align 8, !dbg !73
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %feat_name, align 8, !dbg !73, !tbaa !18
    #dbg_declare(ptr %feat_name, !68, !DIExpression(), !74)
  %self2 = load i64, ptr %self, align 8, !dbg !73, !tbaa !18
  %call3 = call i64 @Parser.check(i64 %self2, i64 6), !dbg !73
  %cond = trunc i64 %call3 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !75, !tbaa !18
  %call5 = call i64 @Parser.parse_string_content(i64 %self4), !dbg !75
  store i64 %call5, ptr %feat_name, align 8, !dbg !75, !tbaa !18
  br label %merge, !dbg !75

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !75, !tbaa !18
  %self7 = load i64, ptr %self, align 8, !dbg !75, !tbaa !18
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !75
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !75
  br label %merge, !dbg !75

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !75
  %default_val = alloca i64, align 8, !dbg !76
  store i64 0, ptr %default_val, align 8, !dbg !76, !tbaa !18
    #dbg_declare(ptr %default_val, !69, !DIExpression(), !77)
  %description = alloca i64, align 8, !dbg !78
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !78, !tbaa !18
    #dbg_declare(ptr %description, !70, !DIExpression(), !79)
  %requires = alloca i64, align 8, !dbg !80
  %call10 = call i64 @List.new(), !dbg !80
  store i64 %call10, ptr %requires, align 8, !dbg !80, !tbaa !18
    #dbg_declare(ptr %requires, !71, !DIExpression(), !81)
  br label %while.cond, !dbg !82

while.cond:                                       ; preds = %merge47, %merge
  %self11 = load i64, ptr %self, align 8, !dbg !82, !tbaa !18
  %call12 = call i64 @Parser.check(i64 %self11, i64 59), !dbg !82
  %and.l = trunc i64 %call12 to i1, !dbg !82
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !82

while.body:                                       ; preds = %and.merge
  %self16 = load i64, ptr %self, align 8, !dbg !82, !tbaa !18
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !82
  %self18 = load i64, ptr %self, align 8, !dbg !82, !tbaa !18
  %call19 = call i64 @Parser.check(i64 %self18, i64 54), !dbg !82
  %cond20 = trunc i64 %call19 to i1, !dbg !82
  br i1 %cond20, label %then21, label %else22, !dbg !82

while.end:                                        ; preds = %then30, %then21, %and.merge
  %self150 = load i64, ptr %self, align 8, !dbg !83, !tbaa !18
  %call151 = call i64 @Parser.expect(i64 %self150, i64 54), !dbg !83
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %pos152 = load i64, ptr %pos, align 8, !dbg !84, !tbaa !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 %pos152, ptr %field, align 8, !dbg !84
  %feat_name153 = load i64, ptr %feat_name, align 8, !dbg !84, !tbaa !18
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 %feat_name153, ptr %field154, align 8, !dbg !84
  %default_val155 = load i64, ptr %default_val, align 8, !dbg !84, !tbaa !18
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 %default_val155, ptr %field156, align 8, !dbg !84
  %description157 = load i64, ptr %description, align 8, !dbg !84, !tbaa !18
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 %description157, ptr %field158, align 8, !dbg !84
  %requires159 = load i64, ptr %requires, align 8, !dbg !84, !tbaa !18
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !84
  store i64 %requires159, ptr %field160, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  ret i64 %struct.i64, !dbg !84

and.rhs:                                          ; preds = %while.cond
  %self13 = load i64, ptr %self, align 8, !dbg !82, !tbaa !18
  %call14 = call i64 @Parser.at_end(i64 %self13), !dbg !82
  %not.cmp = icmp eq i64 %call14, 0, !dbg !82
  %not = zext i1 %not.cmp to i64, !dbg !82
  %and.r = trunc i64 %not to i1, !dbg !82
  br label %and.merge, !dbg !82

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not, %and.rhs ], !dbg !82
  %cond15 = trunc i64 %and to i1, !dbg !82
  br i1 %cond15, label %while.body, label %while.end, !dbg !82

then21:                                           ; preds = %while.body
  br label %while.end, !dbg !85

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !85

merge23:                                          ; preds = %else22, %post.break
  %ifval24 = phi i64 [ 0, %post.break ], [ 0, %else22 ], !dbg !85
  %self25 = load i64, ptr %self, align 8, !dbg !85, !tbaa !18
  %call26 = call i64 @Parser.check(i64 %self25, i64 3), !dbg !85
  %not.cmp27 = icmp eq i64 %call26, 0, !dbg !85
  %not28 = zext i1 %not.cmp27 to i64, !dbg !85
  %cond29 = trunc i64 %not28 to i1, !dbg !85
  br i1 %cond29, label %then30, label %else31, !dbg !85

post.break:                                       ; No predecessors!
  br label %merge23, !dbg !85

then30:                                           ; preds = %merge23
  %self33 = load i64, ptr %self, align 8, !dbg !85, !tbaa !18
  %self34 = load i64, ptr %self, align 8, !dbg !85, !tbaa !18
  %call35 = call i64 @Parser.cur_pos(i64 %self34), !dbg !85
  %call36 = call i64 @Parser.error(i64 %self33, i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !85
  br label %while.end, !dbg !86

else31:                                           ; preds = %merge23
  br label %merge32, !dbg !86

merge32:                                          ; preds = %else31, %post.break37
  %ifval38 = phi i64 [ 0, %post.break37 ], [ 0, %else31 ], !dbg !86
  %self39 = load i64, ptr %self, align 8, !dbg !87, !tbaa !18
  %call40 = call i64 @Parser.advance_lexeme(i64 %self39), !dbg !87
  %key = alloca i64, align 8, !dbg !87
  store i64 %call40, ptr %key, align 8, !dbg !87
    #dbg_declare(ptr %key, !72, !DIExpression(), !88)
  %self41 = load i64, ptr %self, align 8, !dbg !87, !tbaa !18
  %call42 = call i64 @Parser.expect(i64 %self41, i64 66), !dbg !87
  %call43 = call i64 @str_eq(i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !87
  %eq = icmp eq i64 %call43, 1, !dbg !87
  %eq.i64 = zext i1 %eq to i64, !dbg !87
  %cond44 = trunc i64 %eq.i64 to i1, !dbg !87
  br i1 %cond44, label %then45, label %else46, !dbg !87

post.break37:                                     ; No predecessors!
  br label %merge32, !dbg !86

then45:                                           ; preds = %merge32
  %self48 = load i64, ptr %self, align 8, !dbg !87, !tbaa !18
  %call49 = call i64 @Parser.check(i64 %self48, i64 33), !dbg !87
  %cond50 = trunc i64 %call49 to i1, !dbg !87
  br i1 %cond50, label %then51, label %else52, !dbg !87

else46:                                           ; preds = %merge32
  %call70 = call i64 @str_eq(i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !89
  %eq71 = icmp eq i64 %call70, 1, !dbg !89
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !89
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !89
  br i1 %cond73, label %then74, label %else75, !dbg !89

merge47:                                          ; preds = %merge76, %merge53
  %ifval149 = phi i64 [ %ifval69, %merge53 ], [ %ifval148, %merge76 ], !dbg !83
  br label %while.cond, !dbg !83

then51:                                           ; preds = %then45
  store i64 1, ptr %default_val, align 8, !dbg !90, !tbaa !18
  %self54 = load i64, ptr %self, align 8, !dbg !90, !tbaa !18
  %call55 = call i64 @Parser.advance(i64 %self54), !dbg !90
  br label %merge53, !dbg !90

else52:                                           ; preds = %then45
  %self56 = load i64, ptr %self, align 8, !dbg !90, !tbaa !18
  %call57 = call i64 @Parser.check(i64 %self56, i64 34), !dbg !90
  %cond58 = trunc i64 %call57 to i1, !dbg !90
  br i1 %cond58, label %then59, label %else60, !dbg !90

merge53:                                          ; preds = %merge61, %then51
  %ifval69 = phi i64 [ %call55, %then51 ], [ %ifval68, %merge61 ], !dbg !89
  br label %merge47, !dbg !89

then59:                                           ; preds = %else52
  store i64 0, ptr %default_val, align 8, !dbg !89, !tbaa !18
  %self62 = load i64, ptr %self, align 8, !dbg !89, !tbaa !18
  %call63 = call i64 @Parser.advance(i64 %self62), !dbg !89
  br label %merge61, !dbg !89

else60:                                           ; preds = %else52
  %self64 = load i64, ptr %self, align 8, !dbg !89, !tbaa !18
  %self65 = load i64, ptr %self, align 8, !dbg !89, !tbaa !18
  %call66 = call i64 @Parser.cur_pos(i64 %self65), !dbg !89
  %call67 = call i64 @Parser.error(i64 %self64, i64 %call66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !89
  br label %merge61, !dbg !89

merge61:                                          ; preds = %else60, %then59
  %ifval68 = phi i64 [ %call63, %then59 ], [ %call67, %else60 ], !dbg !89
  br label %merge53, !dbg !89

then74:                                           ; preds = %else46
  %self77 = load i64, ptr %self, align 8, !dbg !89, !tbaa !18
  %call78 = call i64 @Parser.check(i64 %self77, i64 6), !dbg !89
  %cond79 = trunc i64 %call78 to i1, !dbg !89
  br i1 %cond79, label %then80, label %else81, !dbg !89

else75:                                           ; preds = %else46
  %call90 = call i64 @str_eq(i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !91
  %eq91 = icmp eq i64 %call90, 1, !dbg !91
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !91
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !91
  br i1 %cond93, label %then94, label %else95, !dbg !91

merge76:                                          ; preds = %merge96, %merge82
  %ifval148 = phi i64 [ %ifval89, %merge82 ], [ %ifval147, %merge96 ], !dbg !83
  br label %merge47, !dbg !83

then80:                                           ; preds = %then74
  %self83 = load i64, ptr %self, align 8, !dbg !91, !tbaa !18
  %call84 = call i64 @Parser.parse_string_content(i64 %self83), !dbg !91
  store i64 %call84, ptr %description, align 8, !dbg !91, !tbaa !18
  br label %merge82, !dbg !91

else81:                                           ; preds = %then74
  %self85 = load i64, ptr %self, align 8, !dbg !91, !tbaa !18
  %self86 = load i64, ptr %self, align 8, !dbg !91, !tbaa !18
  %call87 = call i64 @Parser.cur_pos(i64 %self86), !dbg !91
  %call88 = call i64 @Parser.error(i64 %self85, i64 %call87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !91
  br label %merge82, !dbg !91

merge82:                                          ; preds = %else81, %then80
  %ifval89 = phi i64 [ %call84, %then80 ], [ %call88, %else81 ], !dbg !91
  br label %merge76, !dbg !91

then94:                                           ; preds = %else75
  %self97 = load i64, ptr %self, align 8, !dbg !91, !tbaa !18
  %call98 = call i64 @Parser.expect(i64 %self97, i64 57), !dbg !91
  br label %while.cond99, !dbg !92

else95:                                           ; preds = %else75
  %self143 = load i64, ptr %self, align 8, !dbg !83, !tbaa !18
  %self144 = load i64, ptr %self, align 8, !dbg !83, !tbaa !18
  %call145 = call i64 @Parser.cur_pos(i64 %self144), !dbg !83
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %call40), !dbg !83
  %call146 = call i64 @Parser.error(i64 %self143, i64 %call145, i64 %concat), !dbg !83
  br label %merge96, !dbg !83

merge96:                                          ; preds = %else95, %while.end101
  %ifval147 = phi i64 [ %call142, %while.end101 ], [ %call146, %else95 ], !dbg !83
  br label %merge76, !dbg !83

while.cond99:                                     ; preds = %merge137, %then94
  %self102 = load i64, ptr %self, align 8, !dbg !92, !tbaa !18
  %call103 = call i64 @Parser.check(i64 %self102, i64 58), !dbg !92
  %not.cmp104 = icmp eq i64 %call103, 0, !dbg !92
  %not105 = zext i1 %not.cmp104 to i64, !dbg !92
  %and.l106 = trunc i64 %not105 to i1, !dbg !92
  br i1 %and.l106, label %and.rhs107, label %and.merge108, !dbg !92

while.body100:                                    ; preds = %and.merge108
  %self116 = load i64, ptr %self, align 8, !dbg !92, !tbaa !18
  %call117 = call i64 @Parser.check(i64 %self116, i64 6), !dbg !92
  %cond118 = trunc i64 %call117 to i1, !dbg !92
  br i1 %cond118, label %then119, label %else120, !dbg !92

while.end101:                                     ; preds = %else120, %and.merge108
  %self141 = load i64, ptr %self, align 8, !dbg !83, !tbaa !18
  %call142 = call i64 @Parser.expect(i64 %self141, i64 58), !dbg !83
  br label %merge96, !dbg !83

and.rhs107:                                       ; preds = %while.cond99
  %self109 = load i64, ptr %self, align 8, !dbg !92, !tbaa !18
  %call110 = call i64 @Parser.at_end(i64 %self109), !dbg !92
  %not.cmp111 = icmp eq i64 %call110, 0, !dbg !92
  %not112 = zext i1 %not.cmp111 to i64, !dbg !92
  %and.r113 = trunc i64 %not112 to i1, !dbg !92
  br label %and.merge108, !dbg !92

and.merge108:                                     ; preds = %and.rhs107, %while.cond99
  %and114 = phi i64 [ 0, %while.cond99 ], [ %not112, %and.rhs107 ], !dbg !92
  %cond115 = trunc i64 %and114 to i1, !dbg !92
  br i1 %cond115, label %while.body100, label %while.end101, !dbg !92

then119:                                          ; preds = %while.body100
  %requires122 = load i64, ptr %requires, align 8, !dbg !92, !tbaa !18
  %self123 = load i64, ptr %self, align 8, !dbg !92, !tbaa !18
  %call124 = call i64 @Parser.parse_string_content(i64 %self123), !dbg !92
  %call125 = call i64 @List.push(i64 %requires122, i64 %call124), !dbg !92
  br label %merge121, !dbg !92

else120:                                          ; preds = %while.body100
  %self126 = load i64, ptr %self, align 8, !dbg !92, !tbaa !18
  %self127 = load i64, ptr %self, align 8, !dbg !92, !tbaa !18
  %call128 = call i64 @Parser.cur_pos(i64 %self127), !dbg !92
  %call129 = call i64 @Parser.error(i64 %self126, i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !92
  br label %while.end101, !dbg !83

merge121:                                         ; preds = %post.break130, %then119
  %ifval131 = phi i64 [ %call125, %then119 ], [ 0, %post.break130 ], !dbg !83
  %self132 = load i64, ptr %self, align 8, !dbg !83, !tbaa !18
  %call133 = call i64 @Parser.check(i64 %self132, i64 59), !dbg !83
  %cond134 = trunc i64 %call133 to i1, !dbg !83
  br i1 %cond134, label %then135, label %else136, !dbg !83

post.break130:                                    ; No predecessors!
  br label %merge121, !dbg !83

then135:                                          ; preds = %merge121
  %self138 = load i64, ptr %self, align 8, !dbg !83, !tbaa !18
  %call139 = call i64 @Parser.advance(i64 %self138), !dbg !83
  br label %merge137, !dbg !83

else136:                                          ; preds = %merge121
  br label %merge137, !dbg !83

merge137:                                         ; preds = %else136, %then135
  %ifval140 = phi i64 [ %call139, %then135 ], [ 0, %else136 ], !dbg !83
  br label %while.cond99, !dbg !83
}

declare i64 @Parser.expect(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare noalias ptr @malloc(i32)

define i64 @Parser.annotation_starts_with(i64 %0, i64 %1, i64 %2) !dbg !93 {
entry:
  %self = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %self, align 8, !dbg !84
  %ann = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %ann, align 8, !dbg !84
  %prefix = alloca i64, align 8, !dbg !84
  store i64 %2, ptr %prefix, align 8, !dbg !84
  %ann1 = load i64, ptr %ann, align 8, !dbg !98, !tbaa !18
  %call = call i64 @strlen(i64 %ann1), !dbg !98
  %ann_len = alloca i64, align 8, !dbg !98
  store i64 %call, ptr %ann_len, align 8, !dbg !98
    #dbg_declare(ptr %ann_len, !95, !DIExpression(), !99)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !100, !tbaa !18
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !100
  %prefix_len = alloca i64, align 8, !dbg !100
  store i64 %call3, ptr %prefix_len, align 8, !dbg !100
    #dbg_declare(ptr %prefix_len, !96, !DIExpression(), !101)
  %lt = icmp slt i64 %call, %call3, !dbg !100
  %lt.i64 = zext i1 %lt to i64, !dbg !100
  %cond = trunc i64 %lt.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  ret i64 0, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103, !tbaa !18
    #dbg_declare(ptr %i, !97, !DIExpression(), !104)
  br label %while.cond, !dbg !105

while.cond:                                       ; preds = %merge17, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !105, !tbaa !18
  %lt5 = icmp slt i64 %i4, %call3, !dbg !105
  %lt.i646 = zext i1 %lt5 to i64, !dbg !105
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !105
  br i1 %cond7, label %while.body, label %while.end, !dbg !105

while.body:                                       ; preds = %while.cond
  %ann8 = load i64, ptr %ann, align 8, !dbg !105, !tbaa !18
  %i9 = load i64, ptr %i, align 8, !dbg !105, !tbaa !18
  %call10 = call i64 @byte_at(i64 %ann8, i64 %i9), !dbg !105
  %prefix11 = load i64, ptr %prefix, align 8, !dbg !105, !tbaa !18
  %i12 = load i64, ptr %i, align 8, !dbg !105, !tbaa !18
  %call13 = call i64 @byte_at(i64 %prefix11, i64 %i12), !dbg !105
  %ne = icmp ne i64 %call10, %call13, !dbg !105
  %ne.i64 = zext i1 %ne to i64, !dbg !105
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !105
  br i1 %cond14, label %then15, label %else16, !dbg !105

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !106

then15:                                           ; preds = %while.body
  ret i64 0, !dbg !107

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !107

merge17:                                          ; preds = %else16
  %cur = load i64, ptr %i, align 8, !dbg !108
  %addaug = add i64 %cur, 1, !dbg !108
  store i64 %addaug, ptr %i, align 8, !dbg !108, !tbaa !18
  br label %while.cond, !dbg !108
}

define i64 @Parser.extract_annotation_int(i64 %0, i64 %1, i64 %2) !dbg !109 {
entry:
  %self = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %self, align 8, !dbg !106
  %ann = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %ann, align 8, !dbg !106
  %offset = alloca i64, align 8, !dbg !106
  store i64 %2, ptr %offset, align 8, !dbg !106
  %ann1 = load i64, ptr %ann, align 8, !dbg !115, !tbaa !18
  %call = call i64 @strlen(i64 %ann1), !dbg !115
  %ann_len = alloca i64, align 8, !dbg !115
  store i64 %call, ptr %ann_len, align 8, !dbg !115
    #dbg_declare(ptr %ann_len, !111, !DIExpression(), !116)
  %result = alloca i64, align 8, !dbg !117
  store i64 0, ptr %result, align 8, !dbg !117, !tbaa !18
    #dbg_declare(ptr %result, !112, !DIExpression(), !118)
  %i = alloca i64, align 8, !dbg !119
  %offset2 = load i64, ptr %offset, align 8, !dbg !119, !tbaa !18
  store i64 %offset2, ptr %i, align 8, !dbg !119, !tbaa !18
    #dbg_declare(ptr %i, !113, !DIExpression(), !120)
  br label %while.cond, !dbg !121

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !121, !tbaa !18
  %lt = icmp slt i64 %i3, %call, !dbg !121
  %lt.i64 = zext i1 %lt to i64, !dbg !121
  %cond = trunc i64 %lt.i64 to i1, !dbg !121
  br i1 %cond, label %while.body, label %while.end, !dbg !121

while.body:                                       ; preds = %while.cond
  %ann4 = load i64, ptr %ann, align 8, !dbg !122, !tbaa !18
  %i5 = load i64, ptr %i, align 8, !dbg !122, !tbaa !18
  %call6 = call i64 @byte_at(i64 %ann4, i64 %i5), !dbg !122
  %ch = alloca i64, align 8, !dbg !122
  store i64 %call6, ptr %ch, align 8, !dbg !122
    #dbg_declare(ptr %ch, !114, !DIExpression(), !123)
  %ge = icmp sge i64 %call6, 48, !dbg !122
  %ge.i64 = zext i1 %ge to i64, !dbg !122
  %cond7 = trunc i64 %ge.i64 to i1, !dbg !122
  br i1 %cond7, label %then, label %else, !dbg !122

while.end:                                        ; preds = %while.cond
  %result14 = load i64, ptr %result, align 8, !dbg !124, !tbaa !18
  ret i64 %result14, !dbg !124

then:                                             ; preds = %while.body
  %le = icmp sle i64 %call6, 57, !dbg !122
  %le.i64 = zext i1 %le to i64, !dbg !122
  %cond8 = trunc i64 %le.i64 to i1, !dbg !122
  br i1 %cond8, label %then9, label %else10, !dbg !122

else:                                             ; preds = %while.body
  br label %merge, !dbg !125

merge:                                            ; preds = %else, %merge11
  %ifval13 = phi i64 [ %ifval, %merge11 ], [ 0, %else ], !dbg !125
  %cur = load i64, ptr %i, align 8, !dbg !126
  %addaug = add i64 %cur, 1, !dbg !126
  store i64 %addaug, ptr %i, align 8, !dbg !126, !tbaa !18
  br label %while.cond, !dbg !126

then9:                                            ; preds = %then
  %result12 = load i64, ptr %result, align 8, !dbg !125, !tbaa !18
  %mul = mul i64 %result12, 10, !dbg !125
  %sub = sub i64 %call6, 48, !dbg !125
  %add = add i64 %mul, %sub, !dbg !125
  store i64 %add, ptr %result, align 8, !dbg !125, !tbaa !18
  br label %merge11, !dbg !125

else10:                                           ; preds = %then
  br label %merge11, !dbg !125

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %add, %then9 ], [ 0, %else10 ], !dbg !125
  br label %merge, !dbg !125
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl_annotations.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_simple_annotation", linkageName: "Parser.parse_simple_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16}
!6 = !DILocalVariable(name: "at_pos", scope: !2, file: !1, line: 30, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "name", scope: !2, file: !1, line: 35, type: !7)
!9 = !DILocalVariable(name: "section", scope: !2, file: !1, line: 93, type: !7)
!10 = !DILocalVariable(name: "val", scope: !2, file: !1, line: 126, type: !7)
!11 = !DILocalVariable(name: "val", scope: !2, file: !1, line: 145, type: !7)
!12 = !DILocalVariable(name: "plat_os", scope: !2, file: !1, line: 164, type: !7)
!13 = !DILocalVariable(name: "plat_arch", scope: !2, file: !1, line: 165, type: !7)
!14 = !DILocalVariable(name: "key", scope: !2, file: !1, line: 169, type: !7)
!15 = !DILocalVariable(name: "val", scope: !2, file: !1, line: 176, type: !7)
!16 = !DILocalVariable(name: "encoded", scope: !2, file: !1, line: 196, type: !7)
!17 = !DILocation(line: 30, column: 9, scope: !2)
!18 = !{!19, !19, i64 0}
!19 = !{!"vela_i64", !20, i64 0}
!20 = !{!"omnipotent_char", !21, i64 0}
!21 = !{!"Vela TBAA"}
!22 = !DILocation(line: 30, scope: !2)
!23 = !DILocation(line: 33, column: 13, scope: !2)
!24 = !DILocation(line: 35, column: 9, scope: !2)
!25 = !DILocation(line: 35, scope: !2)
!26 = !DILocation(line: 38, column: 13, scope: !2)
!27 = !DILocation(line: 103, column: 13, scope: !2)
!28 = !DILocation(line: 98, column: 17, scope: !2)
!29 = !DILocation(line: 93, column: 21, scope: !2)
!30 = !DILocation(line: 93, scope: !2)
!31 = !DILocation(line: 95, column: 21, scope: !2)
!32 = !DILocation(line: 110, column: 13, scope: !2)
!33 = !DILocation(line: 116, column: 13, scope: !2)
!34 = !DILocation(line: 119, column: 13, scope: !2)
!35 = !DILocation(line: 138, column: 13, scope: !2)
!36 = !DILocation(line: 131, column: 17, scope: !2)
!37 = !DILocation(line: 126, column: 21, scope: !2)
!38 = !DILocation(line: 126, scope: !2)
!39 = !DILocation(line: 128, column: 21, scope: !2)
!40 = !DILocation(line: 157, column: 13, scope: !2)
!41 = !DILocation(line: 150, column: 17, scope: !2)
!42 = !DILocation(line: 145, column: 21, scope: !2)
!43 = !DILocation(line: 145, scope: !2)
!44 = !DILocation(line: 147, column: 21, scope: !2)
!45 = !DILocation(line: 210, column: 13, scope: !2)
!46 = !DILocation(line: 164, column: 17, scope: !2)
!47 = !DILocation(line: 164, scope: !2)
!48 = !DILocation(line: 165, column: 17, scope: !2)
!49 = !DILocation(line: 165, scope: !2)
!50 = !DILocation(line: 167, column: 17, scope: !2)
!51 = !DILocation(line: 206, column: 17, scope: !2)
!52 = !DILocation(line: 180, column: 43, scope: !2)
!53 = !DILocation(line: 169, column: 25, scope: !2)
!54 = !DILocation(line: 169, scope: !2)
!55 = !DILocation(line: 176, column: 29, scope: !2)
!56 = !DILocation(line: 176, scope: !2)
!57 = !DILocation(line: 178, column: 41, scope: !2)
!58 = !DILocation(line: 192, column: 25, scope: !2)
!59 = !DILocation(line: 196, column: 17, scope: !2)
!60 = !DILocation(line: 196, scope: !2)
!61 = !DILocation(line: 198, column: 29, scope: !2)
!62 = !DILocation(line: 204, column: 29, scope: !2)
!63 = !DILocation(line: 202, column: 33, scope: !2)
!64 = !DILocation(line: 215, column: 13, scope: !2)
!65 = !DILocation(line: 220, column: 9, scope: !2)
!66 = distinct !DISubprogram(name: "Parser.parse_feature_decl", linkageName: "Parser.parse_feature_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70, !71, !72}
!68 = !DILocalVariable(name: "feat_name", scope: !66, file: !1, line: 226, type: !7)
!69 = !DILocalVariable(name: "default_val", scope: !66, file: !1, line: 232, type: !7)
!70 = !DILocalVariable(name: "description", scope: !66, file: !1, line: 233, type: !7)
!71 = !DILocalVariable(name: "requires", scope: !66, file: !1, line: 234, type: !7)
!72 = !DILocalVariable(name: "key", scope: !66, file: !1, line: 243, type: !7)
!73 = !DILocation(line: 226, column: 9, scope: !66)
!74 = !DILocation(line: 226, scope: !66)
!75 = !DILocation(line: 228, column: 23, scope: !66)
!76 = !DILocation(line: 232, column: 9, scope: !66)
!77 = !DILocation(line: 232, scope: !66)
!78 = !DILocation(line: 233, column: 9, scope: !66)
!79 = !DILocation(line: 233, scope: !66)
!80 = !DILocation(line: 234, column: 9, scope: !66)
!81 = !DILocation(line: 234, scope: !66)
!82 = !DILocation(line: 236, column: 9, scope: !66)
!83 = !DILocation(line: 268, column: 25, scope: !66)
!84 = !DILocation(line: 280, column: 9, scope: !66)
!85 = !DILocation(line: 238, column: 47, scope: !66)
!86 = !DILocation(line: 241, column: 17, scope: !66)
!87 = !DILocation(line: 243, column: 13, scope: !66)
!88 = !DILocation(line: 243, scope: !66)
!89 = !DILocation(line: 250, column: 33, scope: !66)
!90 = !DILocation(line: 247, column: 33, scope: !66)
!91 = !DILocation(line: 257, column: 33, scope: !66)
!92 = !DILocation(line: 263, column: 17, scope: !66)
!93 = distinct !DISubprogram(name: "Parser.annotation_starts_with", linkageName: "Parser.annotation_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97}
!95 = !DILocalVariable(name: "ann_len", scope: !93, file: !1, line: 285, type: !7)
!96 = !DILocalVariable(name: "prefix_len", scope: !93, file: !1, line: 286, type: !7)
!97 = !DILocalVariable(name: "i", scope: !93, file: !1, line: 290, type: !7)
!98 = !DILocation(line: 285, column: 9, scope: !93)
!99 = !DILocation(line: 285, scope: !93)
!100 = !DILocation(line: 286, column: 9, scope: !93)
!101 = !DILocation(line: 286, scope: !93)
!102 = !DILocation(line: 288, column: 13, scope: !93)
!103 = !DILocation(line: 290, column: 9, scope: !93)
!104 = !DILocation(line: 290, scope: !93)
!105 = !DILocation(line: 291, column: 9, scope: !93)
!106 = !DILocation(line: 297, column: 9, scope: !93)
!107 = !DILocation(line: 293, column: 17, scope: !93)
!108 = !DILocation(line: 295, column: 15, scope: !93)
!109 = distinct !DISubprogram(name: "Parser.extract_annotation_int", linkageName: "Parser.extract_annotation_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113, !114}
!111 = !DILocalVariable(name: "ann_len", scope: !109, file: !1, line: 303, type: !7)
!112 = !DILocalVariable(name: "result", scope: !109, file: !1, line: 304, type: !7)
!113 = !DILocalVariable(name: "i", scope: !109, file: !1, line: 305, type: !7)
!114 = !DILocalVariable(name: "ch", scope: !109, file: !1, line: 307, type: !7)
!115 = !DILocation(line: 303, column: 9, scope: !109)
!116 = !DILocation(line: 303, scope: !109)
!117 = !DILocation(line: 304, column: 9, scope: !109)
!118 = !DILocation(line: 304, scope: !109)
!119 = !DILocation(line: 305, column: 9, scope: !109)
!120 = !DILocation(line: 305, scope: !109)
!121 = !DILocation(line: 306, column: 9, scope: !109)
!122 = !DILocation(line: 307, column: 13, scope: !109)
!123 = !DILocation(line: 307, scope: !109)
!124 = !DILocation(line: 315, column: 9, scope: !109)
!125 = !DILocation(line: 310, column: 28, scope: !109)
!126 = !DILocation(line: 313, column: 15, scope: !109)
