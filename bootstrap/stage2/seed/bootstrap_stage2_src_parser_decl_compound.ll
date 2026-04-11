; ModuleID = 'bootstrap/stage2/src/parser/decl_compound.vl'
source_filename = "bootstrap/stage2/src/parser/decl_compound.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.1 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected impl target name\00" }>
@.vstr.2 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"expected type name after 'for'\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.5 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"impl parser exceeded step budget\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.7 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.8 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected impl method\00" }>
@.vstr.9 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"impl parser made no progress\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.11 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' to close impl\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.13 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected trait name\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.15 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"trait parser exceeded step budget\00" }>
@.vstr.16 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.17 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.18 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"expected trait method\00" }>
@.vstr.19 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"trait parser made no progress\00" }>
@.vstr.20 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.21 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"' to close trait\00" }>
@.vstr.22 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"expected name after '.' in use path\00" }>
@.vstr.23 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"expected use path\00" }>
@.vstr.24 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"use list parser exceeded step budget\00" }>
@.vstr.25 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected imported name\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.27 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected test description string\00" }>
@.vstr.28 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected test body\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.30 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected type alias name\00" }>
@.vstr.31 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.32 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"expected constant name after 'const'\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"expected type after ':'\00" }>
@.vstr.35 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"expected '=' in constant declaration\00" }>
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.37 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected variable name after 'var'\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"expected type after ':'\00" }>
@.vstr.40 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"top-level binding recovery exceeded step budget\00" }>

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @Parser.parse_impl_decl(ptr %0) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !19
  %etag = call i64 @TokenKind.KwImpl(), !dbg !19
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !19
  %impl_pos = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %impl_pos, align 8, !dbg !19
    #dbg_declare(ptr %impl_pos, !6, !DIExpression(), !20)
  %self2 = load i64, ptr %self, align 8, !dbg !21
  %call3 = call i64 @Parser.parse_type_params(i64 %self2), !dbg !21
  %type_params = alloca i64, align 8, !dbg !21
  store i64 %call3, ptr %type_params, align 8, !dbg !21
    #dbg_declare(ptr %type_params, !8, !DIExpression(), !22)
  %first_name = alloca ptr, align 8, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %first_name, align 8, !dbg !23
    #dbg_declare(ptr %first_name, !9, !DIExpression(), !24)
  %self4 = load i64, ptr %self, align 8, !dbg !23
  %etag5 = call i64 @TokenKind.Ident(), !dbg !23
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !23
  %cond = trunc i64 %call6 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !25
  %call8 = call i64 @Parser.advance_lexeme(i64 %self7), !dbg !25
  store i64 %call8, ptr %first_name, align 8, !dbg !25
  br label %merge, !dbg !25

else:                                             ; preds = %entry
  %self9 = load i64, ptr %self, align 8, !dbg !25
  %self10 = load i64, ptr %self, align 8, !dbg !25
  %call11 = call i64 @Parser.cur_pos(i64 %self10), !dbg !25
  %call12 = call i64 @Parser.error(i64 %self9, i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !25
  br label %merge, !dbg !25

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call12, %else ], !dbg !25
  %trait_name = alloca i64, align 8, !dbg !26
  %etag13 = call i64 @Option.None(), !dbg !26
  store i64 %etag13, ptr %trait_name, align 8, !dbg !26
    #dbg_declare(ptr %trait_name, !10, !DIExpression(), !27)
  %type_name = alloca ptr, align 8, !dbg !28
  %first_name14 = load ptr, ptr %first_name, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %first_name14 to i64, !dbg !28
  store i64 %v.i64, ptr %type_name, align 8, !dbg !28
    #dbg_declare(ptr %type_name, !11, !DIExpression(), !29)
  %self15 = load i64, ptr %self, align 8, !dbg !28
  %call16 = call i64 @Parser.skip_type_args(i64 %self15), !dbg !28
  %self17 = load i64, ptr %self, align 8, !dbg !28
  %etag18 = call i64 @TokenKind.KwFor(), !dbg !28
  %call19 = call i64 @Parser.check(i64 %self17, i64 %etag18), !dbg !28
  %cond20 = trunc i64 %call19 to i1, !dbg !28
  br i1 %cond20, label %then21, label %else22, !dbg !28

then21:                                           ; preds = %merge
  %self24 = load i64, ptr %self, align 8, !dbg !28
  %call25 = call i64 @Parser.advance(i64 %self24), !dbg !28
  %tag = call i64 @Option.Some(), !dbg !30
  %first_name26 = load ptr, ptr %first_name, align 8, !dbg !30
  %v.i6427 = ptrtoint ptr %first_name26 to i64, !dbg !30
  %shl = shl i64 %v.i6427, 8, !dbg !30
  %enum = or i64 %shl, %tag, !dbg !30
  store i64 %enum, ptr %trait_name, align 8, !dbg !30
  %self28 = load i64, ptr %self, align 8, !dbg !30
  %etag29 = call i64 @TokenKind.Ident(), !dbg !30
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !30
  %cond31 = trunc i64 %call30 to i1, !dbg !30
  br i1 %cond31, label %then32, label %else33, !dbg !30

else22:                                           ; preds = %merge
  br label %merge23, !dbg !31

merge23:                                          ; preds = %else22, %merge34
  %ifval44 = phi i64 [ %call43, %merge34 ], [ 0, %else22 ], !dbg !31
  %where_clauses = alloca i64, align 8, !dbg !32
  %call45 = call i64 @List.new(), !dbg !32
  store i64 %call45, ptr %where_clauses, align 8, !dbg !32
    #dbg_declare(ptr %where_clauses, !12, !DIExpression(), !33)
  %self46 = load i64, ptr %self, align 8, !dbg !32
  %etag47 = call i64 @TokenKind.KwWhere(), !dbg !32
  %call48 = call i64 @Parser.check(i64 %self46, i64 %etag47), !dbg !32
  %cond49 = trunc i64 %call48 to i1, !dbg !32
  br i1 %cond49, label %then50, label %else51, !dbg !32

then32:                                           ; preds = %then21
  %self35 = load i64, ptr %self, align 8, !dbg !34
  %call36 = call i64 @Parser.advance_lexeme(i64 %self35), !dbg !34
  store i64 %call36, ptr %type_name, align 8, !dbg !34
  br label %merge34, !dbg !34

else33:                                           ; preds = %then21
  %self37 = load i64, ptr %self, align 8, !dbg !34
  %self38 = load i64, ptr %self, align 8, !dbg !34
  %call39 = call i64 @Parser.cur_pos(i64 %self38), !dbg !34
  %call40 = call i64 @Parser.error(i64 %self37, i64 %call39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !34
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !31
  br label %merge34, !dbg !31

merge34:                                          ; preds = %else33, %then32
  %ifval41 = phi i64 [ %call36, %then32 ], [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), %else33 ], !dbg !31
  %self42 = load i64, ptr %self, align 8, !dbg !31
  %call43 = call i64 @Parser.skip_type_args(i64 %self42), !dbg !31
  br label %merge23, !dbg !31

then50:                                           ; preds = %merge23
  %self53 = load i64, ptr %self, align 8, !dbg !35
  %call54 = call i64 @Parser.parse_where_clauses(i64 %self53), !dbg !35
  store i64 %call54, ptr %where_clauses, align 8, !dbg !35
  br label %merge52, !dbg !35

else51:                                           ; preds = %merge23
  br label %merge52, !dbg !35

merge52:                                          ; preds = %else51, %then50
  %ifval55 = phi i64 [ %call54, %then50 ], [ 0, %else51 ], !dbg !35
  %self56 = load i64, ptr %self, align 8, !dbg !35
  %call57 = call i64 @Parser.skip_newlines(i64 %self56), !dbg !35
  %self58 = load i64, ptr %self, align 8, !dbg !35
  %etag59 = call i64 @TokenKind.LBrace(), !dbg !35
  %call60 = call i64 @Parser.expect(i64 %self58, i64 %etag59), !dbg !35
  %self61 = load i64, ptr %self, align 8, !dbg !35
  %call62 = call i64 @Parser.skip_newlines(i64 %self61), !dbg !35
  %methods = alloca i64, align 8, !dbg !36
  %call63 = call i64 @List.new(), !dbg !36
  store i64 %call63, ptr %methods, align 8, !dbg !36
    #dbg_declare(ptr %methods, !13, !DIExpression(), !37)
  %rb = alloca i64, align 8, !dbg !38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !38
    #dbg_declare(ptr %rb, !14, !DIExpression(), !39)
  %steps = alloca i64, align 8, !dbg !40
  store i64 0, ptr %steps, align 8, !dbg !40
    #dbg_declare(ptr %steps, !15, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge238, %merge52
  %self64 = load i64, ptr %self, align 8, !dbg !42
  %call65 = call i64 @Parser.at_end(i64 %self64), !dbg !42
  %not.cmp = icmp eq i64 %call65, 0, !dbg !42
  %not = zext i1 %not.cmp to i64, !dbg !42
  %cond66 = trunc i64 %not to i1, !dbg !42
  br i1 %cond66, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %steps67 = load i64, ptr %steps, align 8, !dbg !42
  %ge = icmp sge i64 %steps67, 4096, !dbg !42
  %ge.i64 = zext i1 %ge to i64, !dbg !42
  %cond68 = trunc i64 %ge.i64 to i1, !dbg !42
  br i1 %cond68, label %then69, label %else70, !dbg !42

while.end:                                        ; preds = %then114, %then83, %then69, %while.cond
  %self255 = load i64, ptr %self, align 8, !dbg !43
  %etag256 = call i64 @TokenKind.RBrace(), !dbg !43
  %call257 = call i64 @Parser.check(i64 %self255, i64 %etag256), !dbg !43
  %cond258 = trunc i64 %call257 to i1, !dbg !43
  br i1 %cond258, label %then259, label %else260, !dbg !43

then69:                                           ; preds = %while.body
  %self72 = load i64, ptr %self, align 8, !dbg !42
  %self73 = load i64, ptr %self, align 8, !dbg !42
  %call74 = call i64 @Parser.cur_pos(i64 %self73), !dbg !42
  %call75 = call i64 @Parser.error(i64 %self72, i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !42
  br label %while.end, !dbg !44

else70:                                           ; preds = %while.body
  br label %merge71, !dbg !44

merge71:                                          ; preds = %else70, %post.break
  %ifval76 = phi i64 [ 0, %post.break ], [ 0, %else70 ], !dbg !44
  %cur = load i64, ptr %steps, align 8, !dbg !45
  %addaug = add i64 %cur, 1, !dbg !45
  store i64 %addaug, ptr %steps, align 8, !dbg !45
  %self77 = load i64, ptr %self, align 8, !dbg !45
  %call78 = call i64 @Parser.skip_newlines(i64 %self77), !dbg !45
  %self79 = load i64, ptr %self, align 8, !dbg !45
  %etag80 = call i64 @TokenKind.RBrace(), !dbg !45
  %call81 = call i64 @Parser.check(i64 %self79, i64 %etag80), !dbg !45
  %cond82 = trunc i64 %call81 to i1, !dbg !45
  br i1 %cond82, label %then83, label %else84, !dbg !45

post.break:                                       ; No predecessors!
  br label %merge71, !dbg !44

then83:                                           ; preds = %merge71
  br label %while.end, !dbg !46

else84:                                           ; preds = %merge71
  br label %merge85, !dbg !46

merge85:                                          ; preds = %else84, %post.break86
  %ifval87 = phi i64 [ 0, %post.break86 ], [ 0, %else84 ], !dbg !46
  %self88 = load i64, ptr %self, align 8, !dbg !46
  %call89 = call i64 @Parser.is_decl_start(i64 %self88), !dbg !46
  %and.l = trunc i64 %call89 to i1, !dbg !46
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !46

post.break86:                                     ; No predecessors!
  br label %merge85, !dbg !46

and.rhs:                                          ; preds = %merge85
  %self90 = load i64, ptr %self, align 8, !dbg !46
  %etag91 = call i64 @TokenKind.KwFn(), !dbg !46
  %call92 = call i64 @Parser.check(i64 %self90, i64 %etag91), !dbg !46
  %not.cmp93 = icmp eq i64 %call92, 0, !dbg !46
  %not94 = zext i1 %not.cmp93 to i64, !dbg !46
  %and.r = trunc i64 %not94 to i1, !dbg !46
  br label %and.merge, !dbg !46

and.merge:                                        ; preds = %and.rhs, %merge85
  %and = phi i64 [ 0, %merge85 ], [ %not94, %and.rhs ], !dbg !46
  %and.l95 = trunc i64 %and to i1, !dbg !46
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !46

and.rhs96:                                        ; preds = %and.merge
  %self98 = load i64, ptr %self, align 8, !dbg !46
  %etag99 = call i64 @TokenKind.KwPub(), !dbg !46
  %call100 = call i64 @Parser.check(i64 %self98, i64 %etag99), !dbg !46
  %and.l101 = trunc i64 %call100 to i1, !dbg !46
  br i1 %and.l101, label %and.rhs102, label %and.merge103, !dbg !46

and.merge97:                                      ; preds = %and.merge103, %and.merge
  %and112 = phi i64 [ 0, %and.merge ], [ %not110, %and.merge103 ], !dbg !46
  %cond113 = trunc i64 %and112 to i1, !dbg !46
  br i1 %cond113, label %then114, label %else115, !dbg !46

and.rhs102:                                       ; preds = %and.rhs96
  %self104 = load i64, ptr %self, align 8, !dbg !46
  %call105 = call i64 @Parser.peek_kind(i64 %self104), !dbg !46
  %etag106 = call i64 @TokenKind.KwFn(), !dbg !46
  %eq = icmp eq i64 %call105, %etag106, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %and.r107 = trunc i64 %eq.i64 to i1, !dbg !46
  br label %and.merge103, !dbg !46

and.merge103:                                     ; preds = %and.rhs102, %and.rhs96
  %and108 = phi i64 [ 0, %and.rhs96 ], [ %eq.i64, %and.rhs102 ], !dbg !46
  %not.cmp109 = icmp eq i64 %and108, 0, !dbg !46
  %not110 = zext i1 %not.cmp109 to i64, !dbg !46
  %and.r111 = trunc i64 %not110 to i1, !dbg !46
  br label %and.merge97, !dbg !46

then114:                                          ; preds = %and.merge97
  %self117 = load i64, ptr %self, align 8, !dbg !46
  %self118 = load i64, ptr %self, align 8, !dbg !46
  %call119 = call i64 @Parser.cur_pos(i64 %self118), !dbg !46
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !46
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !46
  %concat120 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !46
  %concat.i64121 = ptrtoint ptr %concat120 to i64, !dbg !46
  %call122 = call i64 @Parser.error(i64 %self117, i64 %call119, i64 %concat.i64121), !dbg !46
  br label %while.end, !dbg !47

else115:                                          ; preds = %and.merge97
  br label %merge116, !dbg !47

merge116:                                         ; preds = %else115, %post.break123
  %ifval124 = phi i64 [ 0, %post.break123 ], [ 0, %else115 ], !dbg !47
  %self125 = load i64, ptr %self, align 8, !dbg !48
  %xm.ptr = inttoptr i64 %self125 to ptr, !dbg !48
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !48
  %before = alloca i64, align 8, !dbg !48
  store i64 %fget, ptr %before, align 8, !dbg !48
    #dbg_declare(ptr %before, !16, !DIExpression(), !49)
  %is_pub = alloca i64, align 8, !dbg !50
  store i64 0, ptr %is_pub, align 8, !dbg !50
    #dbg_declare(ptr %is_pub, !17, !DIExpression(), !51)
  %self126 = load i64, ptr %self, align 8, !dbg !50
  %etag127 = call i64 @TokenKind.KwPub(), !dbg !50
  %call128 = call i64 @Parser.check(i64 %self126, i64 %etag127), !dbg !50
  %cond129 = trunc i64 %call128 to i1, !dbg !50
  br i1 %cond129, label %then130, label %else131, !dbg !50

post.break123:                                    ; No predecessors!
  br label %merge116, !dbg !47

then130:                                          ; preds = %merge116
  store i64 1, ptr %is_pub, align 8, !dbg !52
  %self133 = load i64, ptr %self, align 8, !dbg !52
  %call134 = call i64 @Parser.advance(i64 %self133), !dbg !52
  br label %merge132, !dbg !52

else131:                                          ; preds = %merge116
  br label %merge132, !dbg !52

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !52
  %self136 = load i64, ptr %self, align 8, !dbg !52
  %etag137 = call i64 @TokenKind.KwFn(), !dbg !52
  %call138 = call i64 @Parser.check(i64 %self136, i64 %etag137), !dbg !52
  %cond139 = trunc i64 %call138 to i1, !dbg !52
  br i1 %cond139, label %then140, label %else141, !dbg !52

then140:                                          ; preds = %merge132
  %methods143 = load i64, ptr %methods, align 8, !dbg !52
  %self144 = load i64, ptr %self, align 8, !dbg !52
  %is_pub145 = load i64, ptr %is_pub, align 8, !dbg !52
  %etag146 = call i64 @Option.None(), !dbg !52
  %call147 = call i64 @Parser.parse_fn_decl(i64 %self144, i64 %is_pub145, i64 %etag146), !dbg !52
  %call148 = call i64 @List.push(i64 %methods143, i64 %call147), !dbg !52
  br label %merge142, !dbg !52

else141:                                          ; preds = %merge132
  %self149 = load i64, ptr %self, align 8, !dbg !52
  %call150 = call i64 @Parser.is_effect_ident(i64 %self149), !dbg !52
  %and.l151 = trunc i64 %call150 to i1, !dbg !52
  br i1 %and.l151, label %and.rhs152, label %and.merge153, !dbg !52

merge142:                                         ; preds = %merge164, %then140
  %ifval229 = phi i64 [ %call148, %then140 ], [ %ifval228, %merge164 ], !dbg !43
  %self230 = load i64, ptr %self, align 8, !dbg !43
  %xm.ptr231 = inttoptr i64 %self230 to ptr, !dbg !43
  %fget232 = call i64 @Parser.__field_get_pos(ptr %xm.ptr231), !dbg !43
  %eq233 = icmp eq i64 %fget232, %fget, !dbg !43
  %eq.i64234 = zext i1 %eq233 to i64, !dbg !43
  %cond235 = trunc i64 %eq.i64234 to i1, !dbg !43
  br i1 %cond235, label %then236, label %else237, !dbg !43

and.rhs152:                                       ; preds = %else141
  %self154 = load i64, ptr %self, align 8, !dbg !52
  %call155 = call i64 @Parser.peek_kind(i64 %self154), !dbg !52
  %etag156 = call i64 @TokenKind.KwFn(), !dbg !52
  %eq157 = icmp eq i64 %call155, %etag156, !dbg !52
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !52
  %and.r159 = trunc i64 %eq.i64158 to i1, !dbg !52
  br label %and.merge153, !dbg !52

and.merge153:                                     ; preds = %and.rhs152, %else141
  %and160 = phi i64 [ 0, %else141 ], [ %eq.i64158, %and.rhs152 ], !dbg !52
  %cond161 = trunc i64 %and160 to i1, !dbg !52
  br i1 %cond161, label %then162, label %else163, !dbg !52

then162:                                          ; preds = %and.merge153
  %self165 = load i64, ptr %self, align 8, !dbg !53
  %call166 = call i64 @Parser.advance_lexeme(i64 %self165), !dbg !53
  %eff_name = alloca i64, align 8, !dbg !53
  store i64 %call166, ptr %eff_name, align 8, !dbg !53
    #dbg_declare(ptr %eff_name, !18, !DIExpression(), !54)
  %methods167 = load i64, ptr %methods, align 8, !dbg !53
  %self168 = load i64, ptr %self, align 8, !dbg !53
  %is_pub169 = load i64, ptr %is_pub, align 8, !dbg !53
  %tag170 = call i64 @Option.Some(), !dbg !53
  %shl171 = shl i64 %call166, 8, !dbg !53
  %enum172 = or i64 %shl171, %tag170, !dbg !53
  %call173 = call i64 @Parser.parse_fn_decl(i64 %self168, i64 %is_pub169, i64 %enum172), !dbg !53
  %call174 = call i64 @List.push(i64 %methods167, i64 %call173), !dbg !53
  br label %merge164, !dbg !53

else163:                                          ; preds = %and.merge153
  %self175 = load i64, ptr %self, align 8, !dbg !53
  %self176 = load i64, ptr %self, align 8, !dbg !53
  %call177 = call i64 @Parser.cur_pos(i64 %self176), !dbg !53
  %call178 = call i64 @Parser.error(i64 %self175, i64 %call177, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !53
  br label %while.cond179, !dbg !43

merge164:                                         ; preds = %merge224, %then162
  %ifval228 = phi i64 [ %call174, %then162 ], [ %ifval227, %merge224 ], !dbg !43
  br label %merge142, !dbg !43

while.cond179:                                    ; preds = %while.body180, %else163
  %self182 = load i64, ptr %self, align 8, !dbg !43
  %call183 = call i64 @Parser.at_end(i64 %self182), !dbg !43
  %not.cmp184 = icmp eq i64 %call183, 0, !dbg !43
  %not185 = zext i1 %not.cmp184 to i64, !dbg !43
  %and.l186 = trunc i64 %not185 to i1, !dbg !43
  br i1 %and.l186, label %and.rhs187, label %and.merge188, !dbg !43

while.body180:                                    ; preds = %and.merge208
  %self216 = load i64, ptr %self, align 8, !dbg !43
  %call217 = call i64 @Parser.advance(i64 %self216), !dbg !43
  br label %while.cond179, !dbg !43

while.end181:                                     ; preds = %and.merge208
  %self218 = load i64, ptr %self, align 8, !dbg !43
  %etag219 = call i64 @TokenKind.Newline(), !dbg !43
  %call220 = call i64 @Parser.check(i64 %self218, i64 %etag219), !dbg !43
  %cond221 = trunc i64 %call220 to i1, !dbg !43
  br i1 %cond221, label %then222, label %else223, !dbg !43

and.rhs187:                                       ; preds = %while.cond179
  %self189 = load i64, ptr %self, align 8, !dbg !43
  %etag190 = call i64 @TokenKind.Newline(), !dbg !43
  %call191 = call i64 @Parser.check(i64 %self189, i64 %etag190), !dbg !43
  %not.cmp192 = icmp eq i64 %call191, 0, !dbg !43
  %not193 = zext i1 %not.cmp192 to i64, !dbg !43
  %and.r194 = trunc i64 %not193 to i1, !dbg !43
  br label %and.merge188, !dbg !43

and.merge188:                                     ; preds = %and.rhs187, %while.cond179
  %and195 = phi i64 [ 0, %while.cond179 ], [ %not193, %and.rhs187 ], !dbg !43
  %and.l196 = trunc i64 %and195 to i1, !dbg !43
  br i1 %and.l196, label %and.rhs197, label %and.merge198, !dbg !43

and.rhs197:                                       ; preds = %and.merge188
  %self199 = load i64, ptr %self, align 8, !dbg !43
  %etag200 = call i64 @TokenKind.RBrace(), !dbg !43
  %call201 = call i64 @Parser.check(i64 %self199, i64 %etag200), !dbg !43
  %not.cmp202 = icmp eq i64 %call201, 0, !dbg !43
  %not203 = zext i1 %not.cmp202 to i64, !dbg !43
  %and.r204 = trunc i64 %not203 to i1, !dbg !43
  br label %and.merge198, !dbg !43

and.merge198:                                     ; preds = %and.rhs197, %and.merge188
  %and205 = phi i64 [ 0, %and.merge188 ], [ %not203, %and.rhs197 ], !dbg !43
  %and.l206 = trunc i64 %and205 to i1, !dbg !43
  br i1 %and.l206, label %and.rhs207, label %and.merge208, !dbg !43

and.rhs207:                                       ; preds = %and.merge198
  %self209 = load i64, ptr %self, align 8, !dbg !43
  %call210 = call i64 @Parser.is_decl_start(i64 %self209), !dbg !43
  %not.cmp211 = icmp eq i64 %call210, 0, !dbg !43
  %not212 = zext i1 %not.cmp211 to i64, !dbg !43
  %and.r213 = trunc i64 %not212 to i1, !dbg !43
  br label %and.merge208, !dbg !43

and.merge208:                                     ; preds = %and.rhs207, %and.merge198
  %and214 = phi i64 [ 0, %and.merge198 ], [ %not212, %and.rhs207 ], !dbg !43
  %cond215 = trunc i64 %and214 to i1, !dbg !43
  br i1 %cond215, label %while.body180, label %while.end181, !dbg !43

then222:                                          ; preds = %while.end181
  %self225 = load i64, ptr %self, align 8, !dbg !43
  %call226 = call i64 @Parser.advance(i64 %self225), !dbg !43
  br label %merge224, !dbg !43

else223:                                          ; preds = %while.end181
  br label %merge224, !dbg !43

merge224:                                         ; preds = %else223, %then222
  %ifval227 = phi i64 [ %call226, %then222 ], [ 0, %else223 ], !dbg !43
  br label %merge164, !dbg !43

then236:                                          ; preds = %merge142
  %self239 = load i64, ptr %self, align 8, !dbg !43
  %self240 = load i64, ptr %self, align 8, !dbg !43
  %call241 = call i64 @Parser.cur_pos(i64 %self240), !dbg !43
  %call242 = call i64 @Parser.error(i64 %self239, i64 %call241, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !43
  %self243 = load i64, ptr %self, align 8, !dbg !43
  %call244 = call i64 @Parser.at_end(i64 %self243), !dbg !43
  %not.cmp245 = icmp eq i64 %call244, 0, !dbg !43
  %not246 = zext i1 %not.cmp245 to i64, !dbg !43
  %cond247 = trunc i64 %not246 to i1, !dbg !43
  br i1 %cond247, label %then248, label %else249, !dbg !43

else237:                                          ; preds = %merge142
  br label %merge238, !dbg !43

merge238:                                         ; preds = %else237, %merge250
  %ifval254 = phi i64 [ %ifval253, %merge250 ], [ 0, %else237 ], !dbg !43
  br label %while.cond, !dbg !43

then248:                                          ; preds = %then236
  %self251 = load i64, ptr %self, align 8, !dbg !43
  %call252 = call i64 @Parser.advance(i64 %self251), !dbg !43
  br label %merge250, !dbg !43

else249:                                          ; preds = %then236
  br label %merge250, !dbg !43

merge250:                                         ; preds = %else249, %then248
  %ifval253 = phi i64 [ %call252, %then248 ], [ 0, %else249 ], !dbg !43
  br label %merge238, !dbg !43

then259:                                          ; preds = %while.end
  %self262 = load i64, ptr %self, align 8, !dbg !43
  %call263 = call i64 @Parser.advance(i64 %self262), !dbg !43
  br label %merge261, !dbg !43

else260:                                          ; preds = %while.end
  %self264 = load i64, ptr %self, align 8, !dbg !43
  %call265 = call i64 @Parser.at_end(i64 %self264), !dbg !43
  %cond266 = trunc i64 %call265 to i1, !dbg !43
  br i1 %cond266, label %then267, label %else268, !dbg !43

merge261:                                         ; preds = %merge269, %then259
  %ifval277 = phi i64 [ %call263, %then259 ], [ %ifval276, %merge269 ], !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %call, ptr %field, align 8, !dbg !55
  %trait_name278 = load i64, ptr %trait_name, align 8, !dbg !55
  %field279 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %trait_name278, ptr %field279, align 8, !dbg !55
  %type_name280 = load ptr, ptr %type_name, align 8, !dbg !55
  %v.i64281 = ptrtoint ptr %type_name280 to i64, !dbg !55
  %field282 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %v.i64281, ptr %field282, align 8, !dbg !55
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %call3, ptr %field283, align 8, !dbg !55
  %where_clauses284 = load i64, ptr %where_clauses, align 8, !dbg !55
  %field285 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 %where_clauses284, ptr %field285, align 8, !dbg !55
  %methods286 = load i64, ptr %methods, align 8, !dbg !55
  %field287 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !55
  store i64 %methods286, ptr %field287, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  ret i64 %struct.i64, !dbg !55

then267:                                          ; preds = %else260
  %self270 = load i64, ptr %self, align 8, !dbg !43
  %concat271 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !43
  %concat.i64272 = ptrtoint ptr %concat271 to i64, !dbg !43
  %concat273 = call ptr @__vela_string_concat(i64 %concat.i64272, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !43
  %concat.i64274 = ptrtoint ptr %concat273 to i64, !dbg !43
  %call275 = call i64 @Parser.error(i64 %self270, i64 %call, i64 %concat.i64274), !dbg !43
  br label %merge269, !dbg !43

else268:                                          ; preds = %else260
  br label %merge269, !dbg !43

merge269:                                         ; preds = %else268, %then267
  %ifval276 = phi i64 [ %call275, %then267 ], [ 0, %else268 ], !dbg !43
  br label %merge261, !dbg !43
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @TokenKind.KwImpl()

declare i64 @Parser.parse_type_params(i64)

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.Ident()

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @Option.None()

declare i64 @Parser.skip_type_args(i64)

declare i64 @TokenKind.KwFor()

declare i64 @Parser.advance(i64)

declare i64 @Option.Some()

declare i64 @List.new()

declare i64 @TokenKind.KwWhere()

declare i64 @Parser.parse_where_clauses(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @TokenKind.LBrace()

declare i64 @Parser.at_end(i64)

declare i64 @TokenKind.RBrace()

declare i64 @Parser.is_decl_start(i64)

declare i64 @TokenKind.KwFn()

declare i64 @TokenKind.KwPub()

declare i64 @Parser.peek_kind(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @Parser.__field_get_pos(i64)

declare i64 @List.push(i64, i64)

declare i64 @Parser.parse_fn_decl(i64, i64, i64)

declare i64 @Parser.is_effect_ident(i64)

declare i64 @TokenKind.Newline()

declare noalias ptr @malloc(i32)

define i64 @Parser.parse_trait_decl(ptr %0, i1 %1) !dbg !56 {
entry:
  %self = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %self, align 8, !dbg !55
  %is_pub = alloca i64, align 8, !dbg !55
  %p.i64 = zext i1 %1 to i64, !dbg !55
  store i64 %p.i64, ptr %is_pub, align 8, !dbg !55
  %self1 = load i64, ptr %self, align 8, !dbg !68
  %etag = call i64 @TokenKind.KwTrait(), !dbg !68
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !68
  %trait_pos = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %trait_pos, align 8, !dbg !68
    #dbg_declare(ptr %trait_pos, !58, !DIExpression(), !69)
  %name = alloca ptr, align 8, !dbg !70
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !70
    #dbg_declare(ptr %name, !59, !DIExpression(), !71)
  %self2 = load i64, ptr %self, align 8, !dbg !70
  %etag3 = call i64 @TokenKind.Ident(), !dbg !70
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !70
  %cond = trunc i64 %call4 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !72
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !72
  store i64 %call6, ptr %name, align 8, !dbg !72
  br label %merge, !dbg !72

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !72
  %self8 = load i64, ptr %self, align 8, !dbg !72
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !72
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !72
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !72
  %self11 = load i64, ptr %self, align 8, !dbg !73
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !73
  %type_params = alloca i64, align 8, !dbg !73
  store i64 %call12, ptr %type_params, align 8, !dbg !73
    #dbg_declare(ptr %type_params, !60, !DIExpression(), !74)
  %where_clauses = alloca i64, align 8, !dbg !75
  %call13 = call i64 @List.new(), !dbg !75
  store i64 %call13, ptr %where_clauses, align 8, !dbg !75
    #dbg_declare(ptr %where_clauses, !61, !DIExpression(), !76)
  %self14 = load i64, ptr %self, align 8, !dbg !75
  %etag15 = call i64 @TokenKind.KwWhere(), !dbg !75
  %call16 = call i64 @Parser.check(i64 %self14, i64 %etag15), !dbg !75
  %cond17 = trunc i64 %call16 to i1, !dbg !75
  br i1 %cond17, label %then18, label %else19, !dbg !75

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !77
  %call22 = call i64 @Parser.parse_where_clauses(i64 %self21), !dbg !77
  store i64 %call22, ptr %where_clauses, align 8, !dbg !77
  br label %merge20, !dbg !77

else19:                                           ; preds = %merge
  br label %merge20, !dbg !77

merge20:                                          ; preds = %else19, %then18
  %ifval23 = phi i64 [ %call22, %then18 ], [ 0, %else19 ], !dbg !77
  %self24 = load i64, ptr %self, align 8, !dbg !77
  %call25 = call i64 @Parser.skip_newlines(i64 %self24), !dbg !77
  %self26 = load i64, ptr %self, align 8, !dbg !77
  %etag27 = call i64 @TokenKind.LBrace(), !dbg !77
  %call28 = call i64 @Parser.expect(i64 %self26, i64 %etag27), !dbg !77
  %self29 = load i64, ptr %self, align 8, !dbg !77
  %call30 = call i64 @Parser.skip_newlines(i64 %self29), !dbg !77
  %methods = alloca i64, align 8, !dbg !78
  %call31 = call i64 @List.new(), !dbg !78
  store i64 %call31, ptr %methods, align 8, !dbg !78
    #dbg_declare(ptr %methods, !62, !DIExpression(), !79)
  %rb = alloca i64, align 8, !dbg !80
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !80
    #dbg_declare(ptr %rb, !63, !DIExpression(), !81)
  %steps = alloca i64, align 8, !dbg !82
  store i64 0, ptr %steps, align 8, !dbg !82
    #dbg_declare(ptr %steps, !64, !DIExpression(), !83)
  br label %while.cond, !dbg !84

while.cond:                                       ; preds = %merge203, %merge20
  %self32 = load i64, ptr %self, align 8, !dbg !84
  %call33 = call i64 @Parser.at_end(i64 %self32), !dbg !84
  %not.cmp = icmp eq i64 %call33, 0, !dbg !84
  %not = zext i1 %not.cmp to i64, !dbg !84
  %cond34 = trunc i64 %not to i1, !dbg !84
  br i1 %cond34, label %while.body, label %while.end, !dbg !84

while.body:                                       ; preds = %while.cond
  %steps35 = load i64, ptr %steps, align 8, !dbg !84
  %ge = icmp sge i64 %steps35, 4096, !dbg !84
  %ge.i64 = zext i1 %ge to i64, !dbg !84
  %cond36 = trunc i64 %ge.i64 to i1, !dbg !84
  br i1 %cond36, label %then37, label %else38, !dbg !84

while.end:                                        ; preds = %then82, %then51, %then37, %while.cond
  %self220 = load i64, ptr %self, align 8, !dbg !85
  %etag221 = call i64 @TokenKind.RBrace(), !dbg !85
  %call222 = call i64 @Parser.check(i64 %self220, i64 %etag221), !dbg !85
  %cond223 = trunc i64 %call222 to i1, !dbg !85
  br i1 %cond223, label %then224, label %else225, !dbg !85

then37:                                           ; preds = %while.body
  %self40 = load i64, ptr %self, align 8, !dbg !84
  %self41 = load i64, ptr %self, align 8, !dbg !84
  %call42 = call i64 @Parser.cur_pos(i64 %self41), !dbg !84
  %call43 = call i64 @Parser.error(i64 %self40, i64 %call42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !84
  br label %while.end, !dbg !86

else38:                                           ; preds = %while.body
  br label %merge39, !dbg !86

merge39:                                          ; preds = %else38, %post.break
  %ifval44 = phi i64 [ 0, %post.break ], [ 0, %else38 ], !dbg !86
  %cur = load i64, ptr %steps, align 8, !dbg !87
  %addaug = add i64 %cur, 1, !dbg !87
  store i64 %addaug, ptr %steps, align 8, !dbg !87
  %self45 = load i64, ptr %self, align 8, !dbg !87
  %call46 = call i64 @Parser.skip_newlines(i64 %self45), !dbg !87
  %self47 = load i64, ptr %self, align 8, !dbg !87
  %etag48 = call i64 @TokenKind.RBrace(), !dbg !87
  %call49 = call i64 @Parser.check(i64 %self47, i64 %etag48), !dbg !87
  %cond50 = trunc i64 %call49 to i1, !dbg !87
  br i1 %cond50, label %then51, label %else52, !dbg !87

post.break:                                       ; No predecessors!
  br label %merge39, !dbg !86

then51:                                           ; preds = %merge39
  br label %while.end, !dbg !88

else52:                                           ; preds = %merge39
  br label %merge53, !dbg !88

merge53:                                          ; preds = %else52, %post.break54
  %ifval55 = phi i64 [ 0, %post.break54 ], [ 0, %else52 ], !dbg !88
  %self56 = load i64, ptr %self, align 8, !dbg !88
  %call57 = call i64 @Parser.is_decl_start(i64 %self56), !dbg !88
  %and.l = trunc i64 %call57 to i1, !dbg !88
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !88

post.break54:                                     ; No predecessors!
  br label %merge53, !dbg !88

and.rhs:                                          ; preds = %merge53
  %self58 = load i64, ptr %self, align 8, !dbg !88
  %etag59 = call i64 @TokenKind.KwFn(), !dbg !88
  %call60 = call i64 @Parser.check(i64 %self58, i64 %etag59), !dbg !88
  %not.cmp61 = icmp eq i64 %call60, 0, !dbg !88
  %not62 = zext i1 %not.cmp61 to i64, !dbg !88
  %and.r = trunc i64 %not62 to i1, !dbg !88
  br label %and.merge, !dbg !88

and.merge:                                        ; preds = %and.rhs, %merge53
  %and = phi i64 [ 0, %merge53 ], [ %not62, %and.rhs ], !dbg !88
  %and.l63 = trunc i64 %and to i1, !dbg !88
  br i1 %and.l63, label %and.rhs64, label %and.merge65, !dbg !88

and.rhs64:                                        ; preds = %and.merge
  %self66 = load i64, ptr %self, align 8, !dbg !88
  %etag67 = call i64 @TokenKind.KwPub(), !dbg !88
  %call68 = call i64 @Parser.check(i64 %self66, i64 %etag67), !dbg !88
  %and.l69 = trunc i64 %call68 to i1, !dbg !88
  br i1 %and.l69, label %and.rhs70, label %and.merge71, !dbg !88

and.merge65:                                      ; preds = %and.merge71, %and.merge
  %and80 = phi i64 [ 0, %and.merge ], [ %not78, %and.merge71 ], !dbg !88
  %cond81 = trunc i64 %and80 to i1, !dbg !88
  br i1 %cond81, label %then82, label %else83, !dbg !88

and.rhs70:                                        ; preds = %and.rhs64
  %self72 = load i64, ptr %self, align 8, !dbg !88
  %call73 = call i64 @Parser.peek_kind(i64 %self72), !dbg !88
  %etag74 = call i64 @TokenKind.KwFn(), !dbg !88
  %eq = icmp eq i64 %call73, %etag74, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %and.r75 = trunc i64 %eq.i64 to i1, !dbg !88
  br label %and.merge71, !dbg !88

and.merge71:                                      ; preds = %and.rhs70, %and.rhs64
  %and76 = phi i64 [ 0, %and.rhs64 ], [ %eq.i64, %and.rhs70 ], !dbg !88
  %not.cmp77 = icmp eq i64 %and76, 0, !dbg !88
  %not78 = zext i1 %not.cmp77 to i64, !dbg !88
  %and.r79 = trunc i64 %not78 to i1, !dbg !88
  br label %and.merge65, !dbg !88

then82:                                           ; preds = %and.merge65
  %self85 = load i64, ptr %self, align 8, !dbg !88
  %self86 = load i64, ptr %self, align 8, !dbg !88
  %call87 = call i64 @Parser.cur_pos(i64 %self86), !dbg !88
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !88
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !88
  %concat88 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !88
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !88
  %call90 = call i64 @Parser.error(i64 %self85, i64 %call87, i64 %concat.i6489), !dbg !88
  br label %while.end, !dbg !89

else83:                                           ; preds = %and.merge65
  br label %merge84, !dbg !89

merge84:                                          ; preds = %else83, %post.break91
  %ifval92 = phi i64 [ 0, %post.break91 ], [ 0, %else83 ], !dbg !89
  %self93 = load i64, ptr %self, align 8, !dbg !90
  %xm.ptr = inttoptr i64 %self93 to ptr, !dbg !90
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !90
  %before = alloca i64, align 8, !dbg !90
  store i64 %fget, ptr %before, align 8, !dbg !90
    #dbg_declare(ptr %before, !65, !DIExpression(), !91)
  %method_pub = alloca i64, align 8, !dbg !92
  store i64 0, ptr %method_pub, align 8, !dbg !92
    #dbg_declare(ptr %method_pub, !66, !DIExpression(), !93)
  %self94 = load i64, ptr %self, align 8, !dbg !92
  %etag95 = call i64 @TokenKind.KwPub(), !dbg !92
  %call96 = call i64 @Parser.check(i64 %self94, i64 %etag95), !dbg !92
  %cond97 = trunc i64 %call96 to i1, !dbg !92
  br i1 %cond97, label %then98, label %else99, !dbg !92

post.break91:                                     ; No predecessors!
  br label %merge84, !dbg !89

then98:                                           ; preds = %merge84
  store i64 1, ptr %method_pub, align 8, !dbg !94
  %self101 = load i64, ptr %self, align 8, !dbg !94
  %call102 = call i64 @Parser.advance(i64 %self101), !dbg !94
  br label %merge100, !dbg !94

else99:                                           ; preds = %merge84
  br label %merge100, !dbg !94

merge100:                                         ; preds = %else99, %then98
  %ifval103 = phi i64 [ %call102, %then98 ], [ 0, %else99 ], !dbg !94
  %self104 = load i64, ptr %self, align 8, !dbg !94
  %etag105 = call i64 @TokenKind.KwFn(), !dbg !94
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !94
  %cond107 = trunc i64 %call106 to i1, !dbg !94
  br i1 %cond107, label %then108, label %else109, !dbg !94

then108:                                          ; preds = %merge100
  %methods111 = load i64, ptr %methods, align 8, !dbg !94
  %self112 = load i64, ptr %self, align 8, !dbg !94
  %method_pub113 = load i64, ptr %method_pub, align 8, !dbg !94
  %etag114 = call i64 @Option.None(), !dbg !94
  %call115 = call i64 @Parser.parse_fn_decl(i64 %self112, i64 %method_pub113, i64 %etag114), !dbg !94
  %call116 = call i64 @List.push(i64 %methods111, i64 %call115), !dbg !94
  br label %merge110, !dbg !94

else109:                                          ; preds = %merge100
  %self117 = load i64, ptr %self, align 8, !dbg !94
  %call118 = call i64 @Parser.is_effect_ident(i64 %self117), !dbg !94
  %and.l119 = trunc i64 %call118 to i1, !dbg !94
  br i1 %and.l119, label %and.rhs120, label %and.merge121, !dbg !94

merge110:                                         ; preds = %merge132, %then108
  %ifval194 = phi i64 [ %call116, %then108 ], [ %ifval193, %merge132 ], !dbg !85
  %self195 = load i64, ptr %self, align 8, !dbg !85
  %xm.ptr196 = inttoptr i64 %self195 to ptr, !dbg !85
  %fget197 = call i64 @Parser.__field_get_pos(ptr %xm.ptr196), !dbg !85
  %eq198 = icmp eq i64 %fget197, %fget, !dbg !85
  %eq.i64199 = zext i1 %eq198 to i64, !dbg !85
  %cond200 = trunc i64 %eq.i64199 to i1, !dbg !85
  br i1 %cond200, label %then201, label %else202, !dbg !85

and.rhs120:                                       ; preds = %else109
  %self122 = load i64, ptr %self, align 8, !dbg !94
  %call123 = call i64 @Parser.peek_kind(i64 %self122), !dbg !94
  %etag124 = call i64 @TokenKind.KwFn(), !dbg !94
  %eq125 = icmp eq i64 %call123, %etag124, !dbg !94
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !94
  %and.r127 = trunc i64 %eq.i64126 to i1, !dbg !94
  br label %and.merge121, !dbg !94

and.merge121:                                     ; preds = %and.rhs120, %else109
  %and128 = phi i64 [ 0, %else109 ], [ %eq.i64126, %and.rhs120 ], !dbg !94
  %cond129 = trunc i64 %and128 to i1, !dbg !94
  br i1 %cond129, label %then130, label %else131, !dbg !94

then130:                                          ; preds = %and.merge121
  %self133 = load i64, ptr %self, align 8, !dbg !95
  %call134 = call i64 @Parser.advance_lexeme(i64 %self133), !dbg !95
  %eff_name = alloca i64, align 8, !dbg !95
  store i64 %call134, ptr %eff_name, align 8, !dbg !95
    #dbg_declare(ptr %eff_name, !67, !DIExpression(), !96)
  %methods135 = load i64, ptr %methods, align 8, !dbg !95
  %self136 = load i64, ptr %self, align 8, !dbg !95
  %method_pub137 = load i64, ptr %method_pub, align 8, !dbg !95
  %tag = call i64 @Option.Some(), !dbg !95
  %shl = shl i64 %call134, 8, !dbg !95
  %enum = or i64 %shl, %tag, !dbg !95
  %call138 = call i64 @Parser.parse_fn_decl(i64 %self136, i64 %method_pub137, i64 %enum), !dbg !95
  %call139 = call i64 @List.push(i64 %methods135, i64 %call138), !dbg !95
  br label %merge132, !dbg !95

else131:                                          ; preds = %and.merge121
  %self140 = load i64, ptr %self, align 8, !dbg !95
  %self141 = load i64, ptr %self, align 8, !dbg !95
  %call142 = call i64 @Parser.cur_pos(i64 %self141), !dbg !95
  %call143 = call i64 @Parser.error(i64 %self140, i64 %call142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !95
  br label %while.cond144, !dbg !85

merge132:                                         ; preds = %merge189, %then130
  %ifval193 = phi i64 [ %call139, %then130 ], [ %ifval192, %merge189 ], !dbg !85
  br label %merge110, !dbg !85

while.cond144:                                    ; preds = %while.body145, %else131
  %self147 = load i64, ptr %self, align 8, !dbg !85
  %call148 = call i64 @Parser.at_end(i64 %self147), !dbg !85
  %not.cmp149 = icmp eq i64 %call148, 0, !dbg !85
  %not150 = zext i1 %not.cmp149 to i64, !dbg !85
  %and.l151 = trunc i64 %not150 to i1, !dbg !85
  br i1 %and.l151, label %and.rhs152, label %and.merge153, !dbg !85

while.body145:                                    ; preds = %and.merge173
  %self181 = load i64, ptr %self, align 8, !dbg !85
  %call182 = call i64 @Parser.advance(i64 %self181), !dbg !85
  br label %while.cond144, !dbg !85

while.end146:                                     ; preds = %and.merge173
  %self183 = load i64, ptr %self, align 8, !dbg !85
  %etag184 = call i64 @TokenKind.Newline(), !dbg !85
  %call185 = call i64 @Parser.check(i64 %self183, i64 %etag184), !dbg !85
  %cond186 = trunc i64 %call185 to i1, !dbg !85
  br i1 %cond186, label %then187, label %else188, !dbg !85

and.rhs152:                                       ; preds = %while.cond144
  %self154 = load i64, ptr %self, align 8, !dbg !85
  %etag155 = call i64 @TokenKind.Newline(), !dbg !85
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !85
  %not.cmp157 = icmp eq i64 %call156, 0, !dbg !85
  %not158 = zext i1 %not.cmp157 to i64, !dbg !85
  %and.r159 = trunc i64 %not158 to i1, !dbg !85
  br label %and.merge153, !dbg !85

and.merge153:                                     ; preds = %and.rhs152, %while.cond144
  %and160 = phi i64 [ 0, %while.cond144 ], [ %not158, %and.rhs152 ], !dbg !85
  %and.l161 = trunc i64 %and160 to i1, !dbg !85
  br i1 %and.l161, label %and.rhs162, label %and.merge163, !dbg !85

and.rhs162:                                       ; preds = %and.merge153
  %self164 = load i64, ptr %self, align 8, !dbg !85
  %etag165 = call i64 @TokenKind.RBrace(), !dbg !85
  %call166 = call i64 @Parser.check(i64 %self164, i64 %etag165), !dbg !85
  %not.cmp167 = icmp eq i64 %call166, 0, !dbg !85
  %not168 = zext i1 %not.cmp167 to i64, !dbg !85
  %and.r169 = trunc i64 %not168 to i1, !dbg !85
  br label %and.merge163, !dbg !85

and.merge163:                                     ; preds = %and.rhs162, %and.merge153
  %and170 = phi i64 [ 0, %and.merge153 ], [ %not168, %and.rhs162 ], !dbg !85
  %and.l171 = trunc i64 %and170 to i1, !dbg !85
  br i1 %and.l171, label %and.rhs172, label %and.merge173, !dbg !85

and.rhs172:                                       ; preds = %and.merge163
  %self174 = load i64, ptr %self, align 8, !dbg !85
  %call175 = call i64 @Parser.is_decl_start(i64 %self174), !dbg !85
  %not.cmp176 = icmp eq i64 %call175, 0, !dbg !85
  %not177 = zext i1 %not.cmp176 to i64, !dbg !85
  %and.r178 = trunc i64 %not177 to i1, !dbg !85
  br label %and.merge173, !dbg !85

and.merge173:                                     ; preds = %and.rhs172, %and.merge163
  %and179 = phi i64 [ 0, %and.merge163 ], [ %not177, %and.rhs172 ], !dbg !85
  %cond180 = trunc i64 %and179 to i1, !dbg !85
  br i1 %cond180, label %while.body145, label %while.end146, !dbg !85

then187:                                          ; preds = %while.end146
  %self190 = load i64, ptr %self, align 8, !dbg !85
  %call191 = call i64 @Parser.advance(i64 %self190), !dbg !85
  br label %merge189, !dbg !85

else188:                                          ; preds = %while.end146
  br label %merge189, !dbg !85

merge189:                                         ; preds = %else188, %then187
  %ifval192 = phi i64 [ %call191, %then187 ], [ 0, %else188 ], !dbg !85
  br label %merge132, !dbg !85

then201:                                          ; preds = %merge110
  %self204 = load i64, ptr %self, align 8, !dbg !85
  %self205 = load i64, ptr %self, align 8, !dbg !85
  %call206 = call i64 @Parser.cur_pos(i64 %self205), !dbg !85
  %call207 = call i64 @Parser.error(i64 %self204, i64 %call206, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !85
  %self208 = load i64, ptr %self, align 8, !dbg !85
  %call209 = call i64 @Parser.at_end(i64 %self208), !dbg !85
  %not.cmp210 = icmp eq i64 %call209, 0, !dbg !85
  %not211 = zext i1 %not.cmp210 to i64, !dbg !85
  %cond212 = trunc i64 %not211 to i1, !dbg !85
  br i1 %cond212, label %then213, label %else214, !dbg !85

else202:                                          ; preds = %merge110
  br label %merge203, !dbg !85

merge203:                                         ; preds = %else202, %merge215
  %ifval219 = phi i64 [ %ifval218, %merge215 ], [ 0, %else202 ], !dbg !85
  br label %while.cond, !dbg !85

then213:                                          ; preds = %then201
  %self216 = load i64, ptr %self, align 8, !dbg !85
  %call217 = call i64 @Parser.advance(i64 %self216), !dbg !85
  br label %merge215, !dbg !85

else214:                                          ; preds = %then201
  br label %merge215, !dbg !85

merge215:                                         ; preds = %else214, %then213
  %ifval218 = phi i64 [ %call217, %then213 ], [ 0, %else214 ], !dbg !85
  br label %merge203, !dbg !85

then224:                                          ; preds = %while.end
  %self227 = load i64, ptr %self, align 8, !dbg !85
  %call228 = call i64 @Parser.advance(i64 %self227), !dbg !85
  br label %merge226, !dbg !85

else225:                                          ; preds = %while.end
  %self229 = load i64, ptr %self, align 8, !dbg !85
  %call230 = call i64 @Parser.at_end(i64 %self229), !dbg !85
  %cond231 = trunc i64 %call230 to i1, !dbg !85
  br i1 %cond231, label %then232, label %else233, !dbg !85

merge226:                                         ; preds = %merge234, %then224
  %ifval242 = phi i64 [ %call228, %then224 ], [ %ifval241, %merge234 ], !dbg !85
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %is_pub243 = load i64, ptr %is_pub, align 8, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !97
  store i64 %is_pub243, ptr %field, align 8, !dbg !97
  %field244 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !97
  store i64 %call, ptr %field244, align 8, !dbg !97
  %name245 = load ptr, ptr %name, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %name245 to i64, !dbg !97
  %field246 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !97
  store i64 %v.i64, ptr %field246, align 8, !dbg !97
  %field247 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !97
  store i64 %call12, ptr %field247, align 8, !dbg !97
  %methods248 = load i64, ptr %methods, align 8, !dbg !97
  %field249 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !97
  store i64 %methods248, ptr %field249, align 8, !dbg !97
  %where_clauses250 = load i64, ptr %where_clauses, align 8, !dbg !97
  %field251 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !97
  store i64 %where_clauses250, ptr %field251, align 8, !dbg !97
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !97
  ret i64 %struct.i64, !dbg !97

then232:                                          ; preds = %else225
  %self235 = load i64, ptr %self, align 8, !dbg !85
  %concat236 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !85
  %concat.i64237 = ptrtoint ptr %concat236 to i64, !dbg !85
  %concat238 = call ptr @__vela_string_concat(i64 %concat.i64237, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !85
  %concat.i64239 = ptrtoint ptr %concat238 to i64, !dbg !85
  %call240 = call i64 @Parser.error(i64 %self235, i64 %call, i64 %concat.i64239), !dbg !85
  br label %merge234, !dbg !85

else233:                                          ; preds = %else225
  br label %merge234, !dbg !85

merge234:                                         ; preds = %else233, %then232
  %ifval241 = phi i64 [ %call240, %then232 ], [ 0, %else233 ], !dbg !85
  br label %merge226, !dbg !85
}

declare i64 @TokenKind.KwTrait()

define i64 @Parser.parse_use_decl(ptr %0) !dbg !98 {
entry:
  %self = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %self, align 8, !dbg !97
  %self1 = load i64, ptr %self, align 8, !dbg !105
  %etag = call i64 @TokenKind.KwUse(), !dbg !105
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !105
  %use_pos = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %use_pos, align 8, !dbg !105
    #dbg_declare(ptr %use_pos, !100, !DIExpression(), !106)
  %path = alloca i64, align 8, !dbg !107
  %call2 = call i64 @List.new(), !dbg !107
  store i64 %call2, ptr %path, align 8, !dbg !107
    #dbg_declare(ptr %path, !101, !DIExpression(), !108)
  %names = alloca i64, align 8, !dbg !109
  %call3 = call i64 @List.new(), !dbg !109
  store i64 %call3, ptr %names, align 8, !dbg !109
    #dbg_declare(ptr %names, !102, !DIExpression(), !110)
  %self4 = load i64, ptr %self, align 8, !dbg !109
  %etag5 = call i64 @TokenKind.Ident(), !dbg !109
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !109
  %cond = trunc i64 %call6 to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  %path7 = load i64, ptr %path, align 8, !dbg !109
  %self8 = load i64, ptr %self, align 8, !dbg !109
  %call9 = call i64 @Parser.advance_lexeme(i64 %self8), !dbg !109
  %call10 = call i64 @List.push(i64 %path7, i64 %call9), !dbg !109
  %path_steps = alloca i64, align 8, !dbg !111
  store i64 0, ptr %path_steps, align 8, !dbg !111
    #dbg_declare(ptr %path_steps, !103, !DIExpression(), !112)
  br label %while.cond, !dbg !113

else:                                             ; preds = %entry
  %self33 = load i64, ptr %self, align 8, !dbg !114
  %self34 = load i64, ptr %self, align 8, !dbg !114
  %call35 = call i64 @Parser.cur_pos(i64 %self34), !dbg !114
  %call36 = call i64 @Parser.error(i64 %self33, i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !114
  br label %merge, !dbg !114

merge:                                            ; preds = %else, %while.end
  %ifval37 = phi i64 [ 0, %while.end ], [ %call36, %else ], !dbg !114
  %self38 = load i64, ptr %self, align 8, !dbg !114
  %etag39 = call i64 @TokenKind.LBrace(), !dbg !114
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !114
  %cond41 = trunc i64 %call40 to i1, !dbg !114
  br i1 %cond41, label %then42, label %else43, !dbg !114

while.cond:                                       ; preds = %merge24, %then
  %self11 = load i64, ptr %self, align 8, !dbg !113
  %etag12 = call i64 @TokenKind.Dot(), !dbg !113
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !113
  %and.l = trunc i64 %call13 to i1, !dbg !113
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !113

while.body:                                       ; preds = %and.merge
  %self16 = load i64, ptr %self, align 8, !dbg !113
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !113
  %self18 = load i64, ptr %self, align 8, !dbg !113
  %etag19 = call i64 @TokenKind.Ident(), !dbg !113
  %call20 = call i64 @Parser.check(i64 %self18, i64 %etag19), !dbg !113
  %cond21 = trunc i64 %call20 to i1, !dbg !113
  br i1 %cond21, label %then22, label %else23, !dbg !113

while.end:                                        ; preds = %else23, %and.merge
  br label %merge, !dbg !114

and.rhs:                                          ; preds = %while.cond
  %path_steps14 = load i64, ptr %path_steps, align 8, !dbg !113
  %lt = icmp slt i64 %path_steps14, 256, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %and.r = trunc i64 %lt.i64 to i1, !dbg !113
  br label %and.merge, !dbg !113

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %lt.i64, %and.rhs ], !dbg !113
  %cond15 = trunc i64 %and to i1, !dbg !113
  br i1 %cond15, label %while.body, label %while.end, !dbg !113

then22:                                           ; preds = %while.body
  %path25 = load i64, ptr %path, align 8, !dbg !113
  %self26 = load i64, ptr %self, align 8, !dbg !113
  %call27 = call i64 @Parser.advance_lexeme(i64 %self26), !dbg !113
  %call28 = call i64 @List.push(i64 %path25, i64 %call27), !dbg !113
  br label %merge24, !dbg !113

else23:                                           ; preds = %while.body
  %self29 = load i64, ptr %self, align 8, !dbg !113
  %self30 = load i64, ptr %self, align 8, !dbg !113
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !113
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !113
  br label %while.end, !dbg !115

merge24:                                          ; preds = %post.break, %then22
  %ifval = phi i64 [ %call28, %then22 ], [ 0, %post.break ], !dbg !115
  %cur = load i64, ptr %path_steps, align 8, !dbg !114
  %addaug = add i64 %cur, 1, !dbg !114
  store i64 %addaug, ptr %path_steps, align 8, !dbg !114
  br label %while.cond, !dbg !114

post.break:                                       ; No predecessors!
  br label %merge24, !dbg !115

then42:                                           ; preds = %merge
  %self45 = load i64, ptr %self, align 8, !dbg !114
  %call46 = call i64 @Parser.advance(i64 %self45), !dbg !114
  %self47 = load i64, ptr %self, align 8, !dbg !114
  %call48 = call i64 @Parser.skip_newlines(i64 %self47), !dbg !114
  %steps = alloca i64, align 8, !dbg !116
  store i64 0, ptr %steps, align 8, !dbg !116
    #dbg_declare(ptr %steps, !104, !DIExpression(), !117)
  br label %while.cond49, !dbg !118

else43:                                           ; preds = %merge
  br label %merge44, !dbg !119

merge44:                                          ; preds = %else43, %while.end51
  %ifval170 = phi i64 [ %call169, %while.end51 ], [ 0, %else43 ], !dbg !119
  %self171 = load i64, ptr %self, align 8, !dbg !119
  %call172 = call i64 @Parser.expect_newline(i64 %self171), !dbg !119
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !120
  store i64 %call, ptr %field, align 8, !dbg !120
  %path173 = load i64, ptr %path, align 8, !dbg !120
  %field174 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !120
  store i64 %path173, ptr %field174, align 8, !dbg !120
  %names175 = load i64, ptr %names, align 8, !dbg !120
  %field176 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !120
  store i64 %names175, ptr %field176, align 8, !dbg !120
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !120
  ret i64 %struct.i64, !dbg !120

while.cond49:                                     ; preds = %merge105, %then42
  %self52 = load i64, ptr %self, align 8, !dbg !118
  %etag53 = call i64 @TokenKind.RBrace(), !dbg !118
  %call54 = call i64 @Parser.check(i64 %self52, i64 %etag53), !dbg !118
  %not.cmp = icmp eq i64 %call54, 0, !dbg !118
  %not = zext i1 %not.cmp to i64, !dbg !118
  %and.l55 = trunc i64 %not to i1, !dbg !118
  br i1 %and.l55, label %and.rhs56, label %and.merge57, !dbg !118

while.body50:                                     ; preds = %and.merge57
  %steps65 = load i64, ptr %steps, align 8, !dbg !118
  %ge = icmp sge i64 %steps65, 512, !dbg !118
  %ge.i64 = zext i1 %ge to i64, !dbg !118
  %cond66 = trunc i64 %ge.i64 to i1, !dbg !118
  br i1 %cond66, label %then67, label %else68, !dbg !118

while.end51:                                      ; preds = %then93, %then67, %and.merge57
  %self167 = load i64, ptr %self, align 8, !dbg !119
  %etag168 = call i64 @TokenKind.RBrace(), !dbg !119
  %call169 = call i64 @Parser.expect(i64 %self167, i64 %etag168), !dbg !119
  br label %merge44, !dbg !119

and.rhs56:                                        ; preds = %while.cond49
  %self58 = load i64, ptr %self, align 8, !dbg !118
  %call59 = call i64 @Parser.at_end(i64 %self58), !dbg !118
  %not.cmp60 = icmp eq i64 %call59, 0, !dbg !118
  %not61 = zext i1 %not.cmp60 to i64, !dbg !118
  %and.r62 = trunc i64 %not61 to i1, !dbg !118
  br label %and.merge57, !dbg !118

and.merge57:                                      ; preds = %and.rhs56, %while.cond49
  %and63 = phi i64 [ 0, %while.cond49 ], [ %not61, %and.rhs56 ], !dbg !118
  %cond64 = trunc i64 %and63 to i1, !dbg !118
  br i1 %cond64, label %while.body50, label %while.end51, !dbg !118

then67:                                           ; preds = %while.body50
  %self70 = load i64, ptr %self, align 8, !dbg !118
  %self71 = load i64, ptr %self, align 8, !dbg !118
  %call72 = call i64 @Parser.cur_pos(i64 %self71), !dbg !118
  %call73 = call i64 @Parser.error(i64 %self70, i64 %call72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !118
  br label %while.end51, !dbg !121

else68:                                           ; preds = %while.body50
  br label %merge69, !dbg !121

merge69:                                          ; preds = %else68, %post.break74
  %ifval75 = phi i64 [ 0, %post.break74 ], [ 0, %else68 ], !dbg !121
  %cur76 = load i64, ptr %steps, align 8, !dbg !122
  %addaug77 = add i64 %cur76, 1, !dbg !122
  store i64 %addaug77, ptr %steps, align 8, !dbg !122
  %names78 = load i64, ptr %names, align 8, !dbg !122
  %call79 = call i64 @List.len(i64 %names78), !dbg !122
  %gt = icmp sgt i64 %call79, 0, !dbg !122
  %gt.i64 = zext i1 %gt to i64, !dbg !122
  %cond80 = trunc i64 %gt.i64 to i1, !dbg !122
  br i1 %cond80, label %then81, label %else82, !dbg !122

post.break74:                                     ; No predecessors!
  br label %merge69, !dbg !121

then81:                                           ; preds = %merge69
  %self84 = load i64, ptr %self, align 8, !dbg !122
  %etag85 = call i64 @TokenKind.Comma(), !dbg !122
  %call86 = call i64 @Parser.expect(i64 %self84, i64 %etag85), !dbg !122
  %self87 = load i64, ptr %self, align 8, !dbg !122
  %call88 = call i64 @Parser.skip_newlines(i64 %self87), !dbg !122
  %self89 = load i64, ptr %self, align 8, !dbg !122
  %etag90 = call i64 @TokenKind.RBrace(), !dbg !122
  %call91 = call i64 @Parser.check(i64 %self89, i64 %etag90), !dbg !122
  %cond92 = trunc i64 %call91 to i1, !dbg !122
  br i1 %cond92, label %then93, label %else94, !dbg !122

else82:                                           ; preds = %merge69
  br label %merge83, !dbg !123

merge83:                                          ; preds = %else82, %merge95
  %ifval98 = phi i64 [ %ifval97, %merge95 ], [ 0, %else82 ], !dbg !123
  %self99 = load i64, ptr %self, align 8, !dbg !123
  %etag100 = call i64 @TokenKind.Ident(), !dbg !123
  %call101 = call i64 @Parser.check(i64 %self99, i64 %etag100), !dbg !123
  %cond102 = trunc i64 %call101 to i1, !dbg !123
  br i1 %cond102, label %then103, label %else104, !dbg !123

then93:                                           ; preds = %then81
  br label %while.end51, !dbg !123

else94:                                           ; preds = %then81
  br label %merge95, !dbg !123

merge95:                                          ; preds = %else94, %post.break96
  %ifval97 = phi i64 [ 0, %post.break96 ], [ 0, %else94 ], !dbg !123
  br label %merge83, !dbg !123

post.break96:                                     ; No predecessors!
  br label %merge95, !dbg !123

then103:                                          ; preds = %merge83
  %names106 = load i64, ptr %names, align 8, !dbg !123
  %self107 = load i64, ptr %self, align 8, !dbg !123
  %call108 = call i64 @Parser.advance_lexeme(i64 %self107), !dbg !123
  %call109 = call i64 @List.push(i64 %names106, i64 %call108), !dbg !123
  br label %merge105, !dbg !123

else104:                                          ; preds = %merge83
  %self110 = load i64, ptr %self, align 8, !dbg !123
  %self111 = load i64, ptr %self, align 8, !dbg !123
  %call112 = call i64 @Parser.cur_pos(i64 %self111), !dbg !123
  %call113 = call i64 @Parser.error(i64 %self110, i64 %call112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !123
  br label %while.cond114, !dbg !119

merge105:                                         ; preds = %merge160, %then103
  %ifval164 = phi i64 [ %call109, %then103 ], [ %ifval163, %merge160 ], !dbg !119
  %self165 = load i64, ptr %self, align 8, !dbg !119
  %call166 = call i64 @Parser.skip_newlines(i64 %self165), !dbg !119
  br label %while.cond49, !dbg !119

while.cond114:                                    ; preds = %while.body115, %else104
  %self117 = load i64, ptr %self, align 8, !dbg !119
  %call118 = call i64 @Parser.at_end(i64 %self117), !dbg !119
  %not.cmp119 = icmp eq i64 %call118, 0, !dbg !119
  %not120 = zext i1 %not.cmp119 to i64, !dbg !119
  %and.l121 = trunc i64 %not120 to i1, !dbg !119
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !119

while.body115:                                    ; preds = %and.merge143
  %self152 = load i64, ptr %self, align 8, !dbg !119
  %call153 = call i64 @Parser.advance(i64 %self152), !dbg !119
  br label %while.cond114, !dbg !119

while.end116:                                     ; preds = %and.merge143
  %self154 = load i64, ptr %self, align 8, !dbg !119
  %etag155 = call i64 @TokenKind.Newline(), !dbg !119
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !119
  %cond157 = trunc i64 %call156 to i1, !dbg !119
  br i1 %cond157, label %then158, label %else159, !dbg !119

and.rhs122:                                       ; preds = %while.cond114
  %self124 = load i64, ptr %self, align 8, !dbg !119
  %etag125 = call i64 @TokenKind.Comma(), !dbg !119
  %call126 = call i64 @Parser.check(i64 %self124, i64 %etag125), !dbg !119
  %not.cmp127 = icmp eq i64 %call126, 0, !dbg !119
  %not128 = zext i1 %not.cmp127 to i64, !dbg !119
  %and.r129 = trunc i64 %not128 to i1, !dbg !119
  br label %and.merge123, !dbg !119

and.merge123:                                     ; preds = %and.rhs122, %while.cond114
  %and130 = phi i64 [ 0, %while.cond114 ], [ %not128, %and.rhs122 ], !dbg !119
  %and.l131 = trunc i64 %and130 to i1, !dbg !119
  br i1 %and.l131, label %and.rhs132, label %and.merge133, !dbg !119

and.rhs132:                                       ; preds = %and.merge123
  %self134 = load i64, ptr %self, align 8, !dbg !119
  %etag135 = call i64 @TokenKind.RBrace(), !dbg !119
  %call136 = call i64 @Parser.check(i64 %self134, i64 %etag135), !dbg !119
  %not.cmp137 = icmp eq i64 %call136, 0, !dbg !119
  %not138 = zext i1 %not.cmp137 to i64, !dbg !119
  %and.r139 = trunc i64 %not138 to i1, !dbg !119
  br label %and.merge133, !dbg !119

and.merge133:                                     ; preds = %and.rhs132, %and.merge123
  %and140 = phi i64 [ 0, %and.merge123 ], [ %not138, %and.rhs132 ], !dbg !119
  %and.l141 = trunc i64 %and140 to i1, !dbg !119
  br i1 %and.l141, label %and.rhs142, label %and.merge143, !dbg !119

and.rhs142:                                       ; preds = %and.merge133
  %self144 = load i64, ptr %self, align 8, !dbg !119
  %etag145 = call i64 @TokenKind.Newline(), !dbg !119
  %call146 = call i64 @Parser.check(i64 %self144, i64 %etag145), !dbg !119
  %not.cmp147 = icmp eq i64 %call146, 0, !dbg !119
  %not148 = zext i1 %not.cmp147 to i64, !dbg !119
  %and.r149 = trunc i64 %not148 to i1, !dbg !119
  br label %and.merge143, !dbg !119

and.merge143:                                     ; preds = %and.rhs142, %and.merge133
  %and150 = phi i64 [ 0, %and.merge133 ], [ %not148, %and.rhs142 ], !dbg !119
  %cond151 = trunc i64 %and150 to i1, !dbg !119
  br i1 %cond151, label %while.body115, label %while.end116, !dbg !119

then158:                                          ; preds = %while.end116
  %self161 = load i64, ptr %self, align 8, !dbg !119
  %call162 = call i64 @Parser.advance(i64 %self161), !dbg !119
  br label %merge160, !dbg !119

else159:                                          ; preds = %while.end116
  br label %merge160, !dbg !119

merge160:                                         ; preds = %else159, %then158
  %ifval163 = phi i64 [ %call162, %then158 ], [ 0, %else159 ], !dbg !119
  br label %merge105, !dbg !119
}

declare i64 @TokenKind.KwUse()

declare i64 @TokenKind.Dot()

declare i64 @List.len(i64)

declare i64 @TokenKind.Comma()

declare i64 @Parser.expect_newline(i64)

define i64 @Parser.parse_test_decl(ptr %0) !dbg !124 {
entry:
  %self = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %self, align 8, !dbg !120
  %self1 = load i64, ptr %self, align 8, !dbg !129
  %etag = call i64 @TokenKind.KwTest(), !dbg !129
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !129
  %test_pos = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %test_pos, align 8, !dbg !129
    #dbg_declare(ptr %test_pos, !126, !DIExpression(), !130)
  %description = alloca ptr, align 8, !dbg !131
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !131
    #dbg_declare(ptr %description, !127, !DIExpression(), !132)
  %self2 = load i64, ptr %self, align 8, !dbg !131
  %etag3 = call i64 @TokenKind.StringLit(), !dbg !131
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !131
  %or.l = trunc i64 %call4 to i1, !dbg !131
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !131

or.rhs:                                           ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !131
  %etag6 = call i64 @TokenKind.RawStringLit(), !dbg !131
  %call7 = call i64 @Parser.check(i64 %self5, i64 %etag6), !dbg !131
  br label %or.merge, !dbg !131

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call7, %or.rhs ], !dbg !131
  %or.l8 = trunc i64 %or to i1, !dbg !131
  br i1 %or.l8, label %or.merge10, label %or.rhs9, !dbg !131

or.rhs9:                                          ; preds = %or.merge
  %self11 = load i64, ptr %self, align 8, !dbg !131
  %etag12 = call i64 @TokenKind.MultiLineStringLit(), !dbg !131
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !131
  br label %or.merge10, !dbg !131

or.merge10:                                       ; preds = %or.rhs9, %or.merge
  %or14 = phi i64 [ 1, %or.merge ], [ %call13, %or.rhs9 ], !dbg !131
  %or.l15 = trunc i64 %or14 to i1, !dbg !131
  br i1 %or.l15, label %or.merge17, label %or.rhs16, !dbg !131

or.rhs16:                                         ; preds = %or.merge10
  %self18 = load i64, ptr %self, align 8, !dbg !131
  %etag19 = call i64 @TokenKind.MultiLineRawStringLit(), !dbg !131
  %call20 = call i64 @Parser.check(i64 %self18, i64 %etag19), !dbg !131
  br label %or.merge17, !dbg !131

or.merge17:                                       ; preds = %or.rhs16, %or.merge10
  %or21 = phi i64 [ 1, %or.merge10 ], [ %call20, %or.rhs16 ], !dbg !131
  %cond = trunc i64 %or21 to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

then:                                             ; preds = %or.merge17
  %self22 = load i64, ptr %self, align 8, !dbg !133
  %call23 = call i64 @Parser.advance_lexeme(i64 %self22), !dbg !133
  store i64 %call23, ptr %description, align 8, !dbg !133
  br label %merge, !dbg !133

else:                                             ; preds = %or.merge17
  %self24 = load i64, ptr %self, align 8, !dbg !133
  %self25 = load i64, ptr %self, align 8, !dbg !133
  %call26 = call i64 @Parser.cur_pos(i64 %self25), !dbg !133
  %call27 = call i64 @Parser.error(i64 %self24, i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !133
  br label %merge, !dbg !133

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ %call27, %else ], !dbg !133
  %self28 = load i64, ptr %self, align 8, !dbg !133
  %call29 = call i64 @Parser.skip_newlines(i64 %self28), !dbg !133
  %body = alloca i64, align 8, !dbg !134
  %self30 = load i64, ptr %self, align 8, !dbg !134
  %call31 = call i64 @Parser.empty_block(i64 %self30, i64 %call), !dbg !134
  store i64 %call31, ptr %body, align 8, !dbg !134
    #dbg_declare(ptr %body, !128, !DIExpression(), !135)
  %self32 = load i64, ptr %self, align 8, !dbg !134
  %etag33 = call i64 @TokenKind.LBrace(), !dbg !134
  %call34 = call i64 @Parser.check(i64 %self32, i64 %etag33), !dbg !134
  %cond35 = trunc i64 %call34 to i1, !dbg !134
  br i1 %cond35, label %then36, label %else37, !dbg !134

then36:                                           ; preds = %merge
  %self39 = load i64, ptr %self, align 8, !dbg !136
  %call40 = call i64 @Parser.parse_block(i64 %self39), !dbg !136
  store i64 %call40, ptr %body, align 8, !dbg !136
  br label %merge38, !dbg !136

else37:                                           ; preds = %merge
  %self41 = load i64, ptr %self, align 8, !dbg !136
  %self42 = load i64, ptr %self, align 8, !dbg !136
  %call43 = call i64 @Parser.cur_pos(i64 %self42), !dbg !136
  %call44 = call i64 @Parser.error(i64 %self41, i64 %call43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !136
  br label %merge38, !dbg !136

merge38:                                          ; preds = %else37, %then36
  %ifval45 = phi i64 [ %call40, %then36 ], [ %call44, %else37 ], !dbg !136
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !137
  store i64 %call, ptr %field, align 8, !dbg !137
  %description46 = load ptr, ptr %description, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %description46 to i64, !dbg !137
  %field47 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !137
  store i64 %v.i64, ptr %field47, align 8, !dbg !137
  %body48 = load i64, ptr %body, align 8, !dbg !137
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !137
  store i64 %body48, ptr %field49, align 8, !dbg !137
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !137
  ret i64 %struct.i64, !dbg !137
}

declare i64 @TokenKind.KwTest()

declare i64 @TokenKind.StringLit()

declare i64 @TokenKind.RawStringLit()

declare i64 @TokenKind.MultiLineStringLit()

declare i64 @TokenKind.MultiLineRawStringLit()

declare i64 @Parser.empty_block(i64, i64)

declare i64 @Parser.parse_block(i64)

define i64 @Parser.parse_type_alias(ptr %0, i1 %1) !dbg !138 {
entry:
  %self = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %self, align 8, !dbg !137
  %is_pub = alloca i64, align 8, !dbg !137
  %p.i64 = zext i1 %1 to i64, !dbg !137
  store i64 %p.i64, ptr %is_pub, align 8, !dbg !137
  %self1 = load i64, ptr %self, align 8, !dbg !144
  %etag = call i64 @TokenKind.KwType(), !dbg !144
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !144
  %type_pos = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %type_pos, align 8, !dbg !144
    #dbg_declare(ptr %type_pos, !140, !DIExpression(), !145)
  %name = alloca ptr, align 8, !dbg !146
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !146
    #dbg_declare(ptr %name, !141, !DIExpression(), !147)
  %self2 = load i64, ptr %self, align 8, !dbg !146
  %etag3 = call i64 @TokenKind.Ident(), !dbg !146
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !146
  %cond = trunc i64 %call4 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !148
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !148
  store i64 %call6, ptr %name, align 8, !dbg !148
  br label %merge, !dbg !148

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !148
  %self8 = load i64, ptr %self, align 8, !dbg !148
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !148
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !148
  br label %merge, !dbg !148

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !148
  %self11 = load i64, ptr %self, align 8, !dbg !149
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !149
  %type_params = alloca i64, align 8, !dbg !149
  store i64 %call12, ptr %type_params, align 8, !dbg !149
    #dbg_declare(ptr %type_params, !142, !DIExpression(), !150)
  %self13 = load i64, ptr %self, align 8, !dbg !149
  %etag14 = call i64 @TokenKind.Assign(), !dbg !149
  %call15 = call i64 @Parser.expect(i64 %self13, i64 %etag14), !dbg !149
  %self16 = load i64, ptr %self, align 8, !dbg !151
  %call17 = call i64 @Parser.parse_type(i64 %self16), !dbg !151
  %type_expr = alloca i64, align 8, !dbg !151
  store i64 %call17, ptr %type_expr, align 8, !dbg !151
    #dbg_declare(ptr %type_expr, !143, !DIExpression(), !152)
  %self18 = load i64, ptr %self, align 8, !dbg !151
  %call19 = call i64 @Parser.expect_newline(i64 %self18), !dbg !151
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %is_pub20 = load i64, ptr %is_pub, align 8, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !153
  store i64 %is_pub20, ptr %field, align 8, !dbg !153
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !153
  store i64 %call, ptr %field21, align 8, !dbg !153
  %name22 = load ptr, ptr %name, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %name22 to i64, !dbg !153
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !153
  store i64 %v.i64, ptr %field23, align 8, !dbg !153
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !153
  store i64 %call12, ptr %field24, align 8, !dbg !153
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !153
  store i64 %call17, ptr %field25, align 8, !dbg !153
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !153
  ret i64 %struct.i64, !dbg !153
}

declare i64 @TokenKind.KwType()

declare i64 @TokenKind.Assign()

declare i64 @Parser.parse_type(i64)

define i64 @Parser.parse_module_const(ptr %0, i1 %1) !dbg !154 {
entry:
  %self = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %self, align 8, !dbg !153
  %is_pub = alloca i64, align 8, !dbg !153
  %p.i64 = zext i1 %1 to i64, !dbg !153
  store i64 %p.i64, ptr %is_pub, align 8, !dbg !153
  %self1 = load i64, ptr %self, align 8, !dbg !162
  %etag = call i64 @TokenKind.KwConst(), !dbg !162
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !162
  %pos = alloca i64, align 8, !dbg !162
  store i64 %call, ptr %pos, align 8, !dbg !162
    #dbg_declare(ptr %pos, !156, !DIExpression(), !163)
  %name = alloca ptr, align 8, !dbg !164
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !164
    #dbg_declare(ptr %name, !157, !DIExpression(), !165)
  %self2 = load i64, ptr %self, align 8, !dbg !164
  %etag3 = call i64 @TokenKind.Ident(), !dbg !164
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !164
  %cond = trunc i64 %call4 to i1, !dbg !164
  br i1 %cond, label %then, label %else, !dbg !164

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !166
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !166
  store i64 %call6, ptr %name, align 8, !dbg !166
  br label %merge, !dbg !166

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !166
  %self8 = load i64, ptr %self, align 8, !dbg !166
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !166
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !166
  br label %merge, !dbg !166

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !166
  %type_name = alloca ptr, align 8, !dbg !167
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !167
    #dbg_declare(ptr %type_name, !158, !DIExpression(), !168)
  %self11 = load i64, ptr %self, align 8, !dbg !167
  %etag12 = call i64 @TokenKind.Colon(), !dbg !167
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !167
  %cond14 = trunc i64 %call13 to i1, !dbg !167
  br i1 %cond14, label %then15, label %else16, !dbg !167

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !167
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !167
  %self20 = load i64, ptr %self, align 8, !dbg !167
  %etag21 = call i64 @TokenKind.Ident(), !dbg !167
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !167
  %cond23 = trunc i64 %call22 to i1, !dbg !167
  br i1 %cond23, label %then24, label %else25, !dbg !167

else16:                                           ; preds = %merge
  br label %merge17, !dbg !169

merge17:                                          ; preds = %else16, %merge26
  %ifval34 = phi i64 [ %ifval33, %merge26 ], [ 0, %else16 ], !dbg !169
  %int_value = alloca i64, align 8, !dbg !170
  store i64 0, ptr %int_value, align 8, !dbg !170
    #dbg_declare(ptr %int_value, !159, !DIExpression(), !171)
  %self35 = load i64, ptr %self, align 8, !dbg !170
  %etag36 = call i64 @TokenKind.Assign(), !dbg !170
  %call37 = call i64 @Parser.check(i64 %self35, i64 %etag36), !dbg !170
  %cond38 = trunc i64 %call37 to i1, !dbg !170
  br i1 %cond38, label %then39, label %else40, !dbg !170

then24:                                           ; preds = %then15
  %self27 = load i64, ptr %self, align 8, !dbg !169
  %call28 = call i64 @Parser.advance_lexeme(i64 %self27), !dbg !169
  store i64 %call28, ptr %type_name, align 8, !dbg !169
  br label %merge26, !dbg !169

else25:                                           ; preds = %then15
  %self29 = load i64, ptr %self, align 8, !dbg !169
  %self30 = load i64, ptr %self, align 8, !dbg !169
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !169
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !169
  br label %merge26, !dbg !169

merge26:                                          ; preds = %else25, %then24
  %ifval33 = phi i64 [ %call28, %then24 ], [ %call32, %else25 ], !dbg !169
  br label %merge17, !dbg !169

then39:                                           ; preds = %merge17
  %self42 = load i64, ptr %self, align 8, !dbg !170
  %call43 = call i64 @Parser.advance(i64 %self42), !dbg !170
  %self44 = load i64, ptr %self, align 8, !dbg !170
  %etag45 = call i64 @TokenKind.IntLit(), !dbg !170
  %call46 = call i64 @Parser.check(i64 %self44, i64 %etag45), !dbg !170
  %cond47 = trunc i64 %call46 to i1, !dbg !170
  br i1 %cond47, label %then48, label %else49, !dbg !170

else40:                                           ; preds = %merge17
  %self93 = load i64, ptr %self, align 8, !dbg !172
  %self94 = load i64, ptr %self, align 8, !dbg !172
  %call95 = call i64 @Parser.cur_pos(i64 %self94), !dbg !172
  %call96 = call i64 @Parser.error(i64 %self93, i64 %call95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !172
  br label %merge41, !dbg !172

merge41:                                          ; preds = %else40, %merge50
  %ifval97 = phi i64 [ %ifval92, %merge50 ], [ %call96, %else40 ], !dbg !172
  %self98 = load i64, ptr %self, align 8, !dbg !172
  %call99 = call i64 @Parser.expect_newline(i64 %self98), !dbg !172
  %struct100 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !173
  %is_pub101 = load i64, ptr %is_pub, align 8, !dbg !173
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 0, !dbg !173
  store i64 %is_pub101, ptr %field102, align 8, !dbg !173
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 1, !dbg !173
  store i64 %call, ptr %field103, align 8, !dbg !173
  %name104 = load ptr, ptr %name, align 8, !dbg !173
  %v.i64105 = ptrtoint ptr %name104 to i64, !dbg !173
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 2, !dbg !173
  store i64 %v.i64105, ptr %field106, align 8, !dbg !173
  %type_name107 = load ptr, ptr %type_name, align 8, !dbg !173
  %v.i64108 = ptrtoint ptr %type_name107 to i64, !dbg !173
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 3, !dbg !173
  store i64 %v.i64108, ptr %field109, align 8, !dbg !173
  %int_value110 = load i64, ptr %int_value, align 8, !dbg !173
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 4, !dbg !173
  store i64 %int_value110, ptr %field111, align 8, !dbg !173
  %struct.i64112 = ptrtoint ptr %struct100 to i64, !dbg !173
  ret i64 %struct.i64112, !dbg !173

then48:                                           ; preds = %then39
  %self51 = load i64, ptr %self, align 8, !dbg !174
  %call52 = call i64 @Parser.advance_lexeme(i64 %self51), !dbg !174
  %lit = alloca i64, align 8, !dbg !174
  store i64 %call52, ptr %lit, align 8, !dbg !174
    #dbg_declare(ptr %lit, !160, !DIExpression(), !175)
  %self53 = load i64, ptr %self, align 8, !dbg !176
  %a.ptr = inttoptr i64 %self53 to ptr, !dbg !176
  %a.ptr54 = inttoptr i64 %call52 to ptr, !dbg !176
  %call55 = call i64 @Parser.parse_int_literal(ptr %a.ptr, ptr %a.ptr54), !dbg !176
  store i64 %call55, ptr %int_value, align 8, !dbg !176
  br label %merge50, !dbg !176

else49:                                           ; preds = %then39
  %self56 = load i64, ptr %self, align 8, !dbg !176
  %etag57 = call i64 @TokenKind.Minus(), !dbg !176
  %call58 = call i64 @Parser.check(i64 %self56, i64 %etag57), !dbg !176
  %cond59 = trunc i64 %call58 to i1, !dbg !176
  br i1 %cond59, label %then60, label %else61, !dbg !176

merge50:                                          ; preds = %merge62, %then48
  %ifval92 = phi i64 [ %call55, %then48 ], [ %ifval81, %merge62 ], !dbg !172
  br label %merge41, !dbg !172

then60:                                           ; preds = %else49
  %self63 = load i64, ptr %self, align 8, !dbg !176
  %call64 = call i64 @Parser.advance(i64 %self63), !dbg !176
  %self65 = load i64, ptr %self, align 8, !dbg !176
  %etag66 = call i64 @TokenKind.IntLit(), !dbg !176
  %call67 = call i64 @Parser.check(i64 %self65, i64 %etag66), !dbg !176
  %cond68 = trunc i64 %call67 to i1, !dbg !176
  br i1 %cond68, label %then69, label %else70, !dbg !176

else61:                                           ; preds = %else49
  %self82 = load i64, ptr %self, align 8, !dbg !177
  %a.ptr83 = inttoptr i64 %self82 to ptr, !dbg !177
  call void @Parser.skip_to_newline(ptr %a.ptr83), !dbg !177
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !172
  %is_pub84 = load i64, ptr %is_pub, align 8, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !172
  store i64 %is_pub84, ptr %field, align 8, !dbg !172
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !172
  store i64 %call, ptr %field85, align 8, !dbg !172
  %name86 = load ptr, ptr %name, align 8, !dbg !172
  %v.i64 = ptrtoint ptr %name86 to i64, !dbg !172
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !172
  store i64 %v.i64, ptr %field87, align 8, !dbg !172
  %type_name88 = load ptr, ptr %type_name, align 8, !dbg !172
  %v.i6489 = ptrtoint ptr %type_name88 to i64, !dbg !172
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !172
  store i64 %v.i6489, ptr %field90, align 8, !dbg !172
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !172
  store i64 0, ptr %field91, align 8, !dbg !172
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !172
  ret i64 %struct.i64, !dbg !172

merge62:                                          ; preds = %merge71
  br label %merge50, !dbg !172

then69:                                           ; preds = %then60
  %self72 = load i64, ptr %self, align 8, !dbg !178
  %call73 = call i64 @Parser.advance_lexeme(i64 %self72), !dbg !178
  %lit74 = alloca i64, align 8, !dbg !178
  store i64 %call73, ptr %lit74, align 8, !dbg !178
    #dbg_declare(ptr %lit74, !161, !DIExpression(), !179)
  %self75 = load i64, ptr %self, align 8, !dbg !177
  %a.ptr76 = inttoptr i64 %self75 to ptr, !dbg !177
  %a.ptr77 = inttoptr i64 %call73 to ptr, !dbg !177
  %call78 = call i64 @Parser.parse_int_literal(ptr %a.ptr76, ptr %a.ptr77), !dbg !177
  %sub = sub i64 0, %call78, !dbg !177
  store i64 %sub, ptr %int_value, align 8, !dbg !177
  br label %merge71, !dbg !177

else70:                                           ; preds = %then60
  %self79 = load i64, ptr %self, align 8, !dbg !177
  %a.ptr80 = inttoptr i64 %self79 to ptr, !dbg !177
  call void @Parser.skip_to_newline(ptr %a.ptr80), !dbg !177
  br label %merge71, !dbg !177

merge71:                                          ; preds = %else70, %then69
  %ifval81 = phi i64 [ %sub, %then69 ], [ 0, %else70 ], !dbg !177
  br label %merge62, !dbg !177
}

declare i64 @TokenKind.KwConst()

declare i64 @TokenKind.Colon()

declare i64 @TokenKind.IntLit()

define i64 @Parser.parse_int_literal(ptr %0, ptr %1) !dbg !180 {
entry:
  %self = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %self, align 8, !dbg !188
  %lit = alloca ptr, align 8, !dbg !188
  store ptr %1, ptr %lit, align 8, !dbg !188
  %val = alloca i64, align 8, !dbg !197
  store i64 0, ptr %val, align 8, !dbg !197
    #dbg_declare(ptr %val, !182, !DIExpression(), !198)
  %idx = alloca i64, align 8, !dbg !199
  store i64 0, ptr %idx, align 8, !dbg !199
    #dbg_declare(ptr %idx, !183, !DIExpression(), !200)
  %lit1 = load ptr, ptr %lit, align 8, !dbg !199
  %v.i64 = ptrtoint ptr %lit1 to i64, !dbg !199
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !199
  %call = call i64 @strlen(ptr %a.ptr), !dbg !199
  %ge = icmp sge i64 %call, 2, !dbg !199
  %ge.i64 = zext i1 %ge to i64, !dbg !199
  %and.l = trunc i64 %ge.i64 to i1, !dbg !199
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !199

and.rhs:                                          ; preds = %entry
  %lit2 = load ptr, ptr %lit, align 8, !dbg !199
  %v.i643 = ptrtoint ptr %lit2 to i64, !dbg !199
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !199
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !199
  %eq = icmp eq i64 %call5, 48, !dbg !199
  %eq.i64 = zext i1 %eq to i64, !dbg !199
  %and.r = trunc i64 %eq.i64 to i1, !dbg !199
  br label %and.merge, !dbg !199

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !199
  %cond = trunc i64 %and to i1, !dbg !199
  br i1 %cond, label %then, label %else, !dbg !199

then:                                             ; preds = %and.merge
  %lit6 = load ptr, ptr %lit, align 8, !dbg !201
  %v.i647 = ptrtoint ptr %lit6 to i64, !dbg !201
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !201
  %call9 = call i64 @byte_at(ptr %a.ptr8, i64 1), !dbg !201
  %prefix = alloca i64, align 8, !dbg !201
  store i64 %call9, ptr %prefix, align 8, !dbg !201
    #dbg_declare(ptr %prefix, !184, !DIExpression(), !202)
  %eq10 = icmp eq i64 %call9, 120, !dbg !201
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !201
  %or.l = trunc i64 %eq.i6411 to i1, !dbg !201
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !201

else:                                             ; preds = %and.merge
  br label %merge, !dbg !203

merge:                                            ; preds = %else, %merge91
  %ifval129 = phi i64 [ 0, %merge91 ], [ 0, %else ], !dbg !203
  br label %while.cond130, !dbg !204

or.rhs:                                           ; preds = %then
  %eq12 = icmp eq i64 %call9, 88, !dbg !201
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !201
  br label %or.merge, !dbg !201

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %eq.i6413, %or.rhs ], !dbg !201
  %cond14 = trunc i64 %or to i1, !dbg !201
  br i1 %cond14, label %then15, label %else16, !dbg !201

then15:                                           ; preds = %or.merge
  store i64 2, ptr %idx, align 8, !dbg !205
  br label %while.cond, !dbg !206

else16:                                           ; preds = %or.merge
  br label %merge17, !dbg !207

merge17:                                          ; preds = %else16
  %eq80 = icmp eq i64 %call9, 98, !dbg !207
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !207
  %or.l82 = trunc i64 %eq.i6481 to i1, !dbg !207
  br i1 %or.l82, label %or.merge84, label %or.rhs83, !dbg !207

while.cond:                                       ; preds = %merge39, %then15
  %idx18 = load i64, ptr %idx, align 8, !dbg !206
  %lit19 = load ptr, ptr %lit, align 8, !dbg !206
  %v.i6420 = ptrtoint ptr %lit19 to i64, !dbg !206
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !206
  %call22 = call i64 @strlen(ptr %a.ptr21), !dbg !206
  %lt = icmp slt i64 %idx18, %call22, !dbg !206
  %lt.i64 = zext i1 %lt to i64, !dbg !206
  %cond23 = trunc i64 %lt.i64 to i1, !dbg !206
  br i1 %cond23, label %while.body, label %while.end, !dbg !206

while.body:                                       ; preds = %while.cond
  %lit24 = load ptr, ptr %lit, align 8, !dbg !208
  %v.i6425 = ptrtoint ptr %lit24 to i64, !dbg !208
  %idx26 = load i64, ptr %idx, align 8, !dbg !208
  %a.ptr27 = inttoptr i64 %v.i6425 to ptr, !dbg !208
  %call28 = call i64 @byte_at(ptr %a.ptr27, i64 %idx26), !dbg !208
  %ch = alloca i64, align 8, !dbg !208
  store i64 %call28, ptr %ch, align 8, !dbg !208
    #dbg_declare(ptr %ch, !185, !DIExpression(), !209)
  %ge29 = icmp sge i64 %call28, 48, !dbg !208
  %ge.i6430 = zext i1 %ge29 to i64, !dbg !208
  %and.l31 = trunc i64 %ge.i6430 to i1, !dbg !208
  br i1 %and.l31, label %and.rhs32, label %and.merge33, !dbg !208

while.end:                                        ; preds = %while.cond
  %val79 = load i64, ptr %val, align 8, !dbg !207
  ret i64 %val79, !dbg !207

and.rhs32:                                        ; preds = %while.body
  %le = icmp sle i64 %call28, 57, !dbg !208
  %le.i64 = zext i1 %le to i64, !dbg !208
  %and.r34 = trunc i64 %le.i64 to i1, !dbg !208
  br label %and.merge33, !dbg !208

and.merge33:                                      ; preds = %and.rhs32, %while.body
  %and35 = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs32 ], !dbg !208
  %cond36 = trunc i64 %and35 to i1, !dbg !208
  br i1 %cond36, label %then37, label %else38, !dbg !208

then37:                                           ; preds = %and.merge33
  %val40 = load i64, ptr %val, align 8, !dbg !210
  %mul = mul i64 %val40, 16, !dbg !210
  %sub = sub i64 %call28, 48, !dbg !210
  %add = add i64 %mul, %sub, !dbg !210
  store i64 %add, ptr %val, align 8, !dbg !210
  br label %merge39, !dbg !210

else38:                                           ; preds = %and.merge33
  %ge41 = icmp sge i64 %call28, 97, !dbg !210
  %ge.i6442 = zext i1 %ge41 to i64, !dbg !210
  %and.l43 = trunc i64 %ge.i6442 to i1, !dbg !210
  br i1 %and.l43, label %and.rhs44, label %and.merge45, !dbg !210

merge39:                                          ; preds = %merge53, %then37
  %ifval76 = phi i64 [ %add, %then37 ], [ %ifval75, %merge53 ], !dbg !211
  %idx77 = load i64, ptr %idx, align 8, !dbg !212
  %add78 = add i64 %idx77, 1, !dbg !212
  store i64 %add78, ptr %idx, align 8, !dbg !212
  br label %while.cond, !dbg !212

and.rhs44:                                        ; preds = %else38
  %le46 = icmp sle i64 %call28, 102, !dbg !210
  %le.i6447 = zext i1 %le46 to i64, !dbg !210
  %and.r48 = trunc i64 %le.i6447 to i1, !dbg !210
  br label %and.merge45, !dbg !210

and.merge45:                                      ; preds = %and.rhs44, %else38
  %and49 = phi i64 [ 0, %else38 ], [ %le.i6447, %and.rhs44 ], !dbg !210
  %cond50 = trunc i64 %and49 to i1, !dbg !210
  br i1 %cond50, label %then51, label %else52, !dbg !210

then51:                                           ; preds = %and.merge45
  %val54 = load i64, ptr %val, align 8, !dbg !213
  %mul55 = mul i64 %val54, 16, !dbg !213
  %sub56 = sub i64 %call28, 87, !dbg !213
  %add57 = add i64 %mul55, %sub56, !dbg !213
  store i64 %add57, ptr %val, align 8, !dbg !213
  br label %merge53, !dbg !213

else52:                                           ; preds = %and.merge45
  %ge58 = icmp sge i64 %call28, 65, !dbg !213
  %ge.i6459 = zext i1 %ge58 to i64, !dbg !213
  %and.l60 = trunc i64 %ge.i6459 to i1, !dbg !213
  br i1 %and.l60, label %and.rhs61, label %and.merge62, !dbg !213

merge53:                                          ; preds = %merge70, %then51
  %ifval75 = phi i64 [ %add57, %then51 ], [ %ifval, %merge70 ], !dbg !211
  br label %merge39, !dbg !211

and.rhs61:                                        ; preds = %else52
  %le63 = icmp sle i64 %call28, 70, !dbg !213
  %le.i6464 = zext i1 %le63 to i64, !dbg !213
  %and.r65 = trunc i64 %le.i6464 to i1, !dbg !213
  br label %and.merge62, !dbg !213

and.merge62:                                      ; preds = %and.rhs61, %else52
  %and66 = phi i64 [ 0, %else52 ], [ %le.i6464, %and.rhs61 ], !dbg !213
  %cond67 = trunc i64 %and66 to i1, !dbg !213
  br i1 %cond67, label %then68, label %else69, !dbg !213

then68:                                           ; preds = %and.merge62
  %val71 = load i64, ptr %val, align 8, !dbg !211
  %mul72 = mul i64 %val71, 16, !dbg !211
  %sub73 = sub i64 %call28, 55, !dbg !211
  %add74 = add i64 %mul72, %sub73, !dbg !211
  store i64 %add74, ptr %val, align 8, !dbg !211
  br label %merge70, !dbg !211

else69:                                           ; preds = %and.merge62
  br label %merge70, !dbg !211

merge70:                                          ; preds = %else69, %then68
  %ifval = phi i64 [ %add74, %then68 ], [ 0, %else69 ], !dbg !211
  br label %merge53, !dbg !211

or.rhs83:                                         ; preds = %merge17
  %eq85 = icmp eq i64 %call9, 66, !dbg !207
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !207
  br label %or.merge84, !dbg !207

or.merge84:                                       ; preds = %or.rhs83, %merge17
  %or87 = phi i64 [ 1, %merge17 ], [ %eq.i6486, %or.rhs83 ], !dbg !207
  %cond88 = trunc i64 %or87 to i1, !dbg !207
  br i1 %cond88, label %then89, label %else90, !dbg !207

then89:                                           ; preds = %or.merge84
  store i64 2, ptr %idx, align 8, !dbg !214
  br label %while.cond92, !dbg !215

else90:                                           ; preds = %or.merge84
  br label %merge91, !dbg !203

merge91:                                          ; preds = %else90
  br label %merge, !dbg !203

while.cond92:                                     ; preds = %merge120, %then89
  %idx95 = load i64, ptr %idx, align 8, !dbg !215
  %lit96 = load ptr, ptr %lit, align 8, !dbg !215
  %v.i6497 = ptrtoint ptr %lit96 to i64, !dbg !215
  %a.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !215
  %call99 = call i64 @strlen(ptr %a.ptr98), !dbg !215
  %lt100 = icmp slt i64 %idx95, %call99, !dbg !215
  %lt.i64101 = zext i1 %lt100 to i64, !dbg !215
  %cond102 = trunc i64 %lt.i64101 to i1, !dbg !215
  br i1 %cond102, label %while.body93, label %while.end94, !dbg !215

while.body93:                                     ; preds = %while.cond92
  %lit103 = load ptr, ptr %lit, align 8, !dbg !216
  %v.i64104 = ptrtoint ptr %lit103 to i64, !dbg !216
  %idx105 = load i64, ptr %idx, align 8, !dbg !216
  %a.ptr106 = inttoptr i64 %v.i64104 to ptr, !dbg !216
  %call107 = call i64 @byte_at(ptr %a.ptr106, i64 %idx105), !dbg !216
  %ch108 = alloca i64, align 8, !dbg !216
  store i64 %call107, ptr %ch108, align 8, !dbg !216
    #dbg_declare(ptr %ch108, !186, !DIExpression(), !217)
  %eq109 = icmp eq i64 %call107, 48, !dbg !216
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !216
  %or.l111 = trunc i64 %eq.i64110 to i1, !dbg !216
  br i1 %or.l111, label %or.merge113, label %or.rhs112, !dbg !216

while.end94:                                      ; preds = %while.cond92
  %val128 = load i64, ptr %val, align 8, !dbg !203
  ret i64 %val128, !dbg !203

or.rhs112:                                        ; preds = %while.body93
  %eq114 = icmp eq i64 %call107, 49, !dbg !216
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !216
  br label %or.merge113, !dbg !216

or.merge113:                                      ; preds = %or.rhs112, %while.body93
  %or116 = phi i64 [ 1, %while.body93 ], [ %eq.i64115, %or.rhs112 ], !dbg !216
  %cond117 = trunc i64 %or116 to i1, !dbg !216
  br i1 %cond117, label %then118, label %else119, !dbg !216

then118:                                          ; preds = %or.merge113
  %val121 = load i64, ptr %val, align 8, !dbg !218
  %mul122 = mul i64 %val121, 2, !dbg !218
  %sub123 = sub i64 %call107, 48, !dbg !218
  %add124 = add i64 %mul122, %sub123, !dbg !218
  store i64 %add124, ptr %val, align 8, !dbg !218
  br label %merge120, !dbg !218

else119:                                          ; preds = %or.merge113
  br label %merge120, !dbg !218

merge120:                                         ; preds = %else119, %then118
  %ifval125 = phi i64 [ %add124, %then118 ], [ 0, %else119 ], !dbg !218
  %idx126 = load i64, ptr %idx, align 8, !dbg !219
  %add127 = add i64 %idx126, 1, !dbg !219
  store i64 %add127, ptr %idx, align 8, !dbg !219
  br label %while.cond92, !dbg !219

while.cond130:                                    ; preds = %merge159, %merge
  %idx133 = load i64, ptr %idx, align 8, !dbg !204
  %lit134 = load ptr, ptr %lit, align 8, !dbg !204
  %v.i64135 = ptrtoint ptr %lit134 to i64, !dbg !204
  %a.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !204
  %call137 = call i64 @strlen(ptr %a.ptr136), !dbg !204
  %lt138 = icmp slt i64 %idx133, %call137, !dbg !204
  %lt.i64139 = zext i1 %lt138 to i64, !dbg !204
  %cond140 = trunc i64 %lt.i64139 to i1, !dbg !204
  br i1 %cond140, label %while.body131, label %while.end132, !dbg !204

while.body131:                                    ; preds = %while.cond130
  %lit141 = load ptr, ptr %lit, align 8, !dbg !220
  %v.i64142 = ptrtoint ptr %lit141 to i64, !dbg !220
  %idx143 = load i64, ptr %idx, align 8, !dbg !220
  %a.ptr144 = inttoptr i64 %v.i64142 to ptr, !dbg !220
  %call145 = call i64 @byte_at(ptr %a.ptr144, i64 %idx143), !dbg !220
  %ch146 = alloca i64, align 8, !dbg !220
  store i64 %call145, ptr %ch146, align 8, !dbg !220
    #dbg_declare(ptr %ch146, !187, !DIExpression(), !221)
  %ge147 = icmp sge i64 %call145, 48, !dbg !220
  %ge.i64148 = zext i1 %ge147 to i64, !dbg !220
  %and.l149 = trunc i64 %ge.i64148 to i1, !dbg !220
  br i1 %and.l149, label %and.rhs150, label %and.merge151, !dbg !220

while.end132:                                     ; preds = %while.cond130
  %val167 = load i64, ptr %val, align 8, !dbg !222
  ret i64 %val167, !dbg !222

and.rhs150:                                       ; preds = %while.body131
  %le152 = icmp sle i64 %call145, 57, !dbg !220
  %le.i64153 = zext i1 %le152 to i64, !dbg !220
  %and.r154 = trunc i64 %le.i64153 to i1, !dbg !220
  br label %and.merge151, !dbg !220

and.merge151:                                     ; preds = %and.rhs150, %while.body131
  %and155 = phi i64 [ 0, %while.body131 ], [ %le.i64153, %and.rhs150 ], !dbg !220
  %cond156 = trunc i64 %and155 to i1, !dbg !220
  br i1 %cond156, label %then157, label %else158, !dbg !220

then157:                                          ; preds = %and.merge151
  %val160 = load i64, ptr %val, align 8, !dbg !223
  %mul161 = mul i64 %val160, 10, !dbg !223
  %sub162 = sub i64 %call145, 48, !dbg !223
  %add163 = add i64 %mul161, %sub162, !dbg !223
  store i64 %add163, ptr %val, align 8, !dbg !223
  br label %merge159, !dbg !223

else158:                                          ; preds = %and.merge151
  br label %merge159, !dbg !223

merge159:                                         ; preds = %else158, %then157
  %ifval164 = phi i64 [ %add163, %then157 ], [ 0, %else158 ], !dbg !223
  %idx165 = load i64, ptr %idx, align 8, !dbg !224
  %add166 = add i64 %idx165, 1, !dbg !224
  store i64 %add166, ptr %idx, align 8, !dbg !224
  br label %while.cond130, !dbg !224
}

declare i64 @TokenKind.Minus()

define void @Parser.skip_to_newline(ptr %0) !dbg !225 {
entry:
  %self = alloca ptr, align 8, !dbg !222
  store ptr %0, ptr %self, align 8, !dbg !222
  br label %while.cond, !dbg !226

while.cond:                                       ; preds = %while.body, %entry
  %self1 = load i64, ptr %self, align 8, !dbg !226
  %call = call i64 @Parser.at_end(i64 %self1), !dbg !226
  %not.cmp = icmp eq i64 %call, 0, !dbg !226
  %not = zext i1 %not.cmp to i64, !dbg !226
  %and.l = trunc i64 %not to i1, !dbg !226
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !226

while.body:                                       ; preds = %and.merge
  %self6 = load i64, ptr %self, align 8, !dbg !226
  %call7 = call i64 @Parser.advance(i64 %self6), !dbg !226
  br label %while.cond, !dbg !226

while.end:                                        ; preds = %and.merge
  ret void, !dbg !226

and.rhs:                                          ; preds = %while.cond
  %self2 = load i64, ptr %self, align 8, !dbg !226
  %etag = call i64 @TokenKind.Newline(), !dbg !226
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !226
  %not.cmp4 = icmp eq i64 %call3, 0, !dbg !226
  %not5 = zext i1 %not.cmp4 to i64, !dbg !226
  %and.r = trunc i64 %not5 to i1, !dbg !226
  br label %and.merge, !dbg !226

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not5, %and.rhs ], !dbg !226
  %cond = trunc i64 %and to i1, !dbg !226
  br i1 %cond, label %while.body, label %while.end, !dbg !226
}

define i64 @Parser.parse_module_var(ptr %0, i1 %1) !dbg !189 {
entry:
  %self = alloca ptr, align 8, !dbg !173
  store ptr %0, ptr %self, align 8, !dbg !173
  %is_pub = alloca i64, align 8, !dbg !173
  %p.i64 = zext i1 %1 to i64, !dbg !173
  store i64 %p.i64, ptr %is_pub, align 8, !dbg !173
  %self1 = load i64, ptr %self, align 8, !dbg !227
  %etag = call i64 @TokenKind.KwVar(), !dbg !227
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !227
  %pos = alloca i64, align 8, !dbg !227
  store i64 %call, ptr %pos, align 8, !dbg !227
    #dbg_declare(ptr %pos, !191, !DIExpression(), !228)
  %name = alloca ptr, align 8, !dbg !229
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !229
    #dbg_declare(ptr %name, !192, !DIExpression(), !230)
  %self2 = load i64, ptr %self, align 8, !dbg !229
  %etag3 = call i64 @TokenKind.Ident(), !dbg !229
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !229
  %cond = trunc i64 %call4 to i1, !dbg !229
  br i1 %cond, label %then, label %else, !dbg !229

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !231
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !231
  store i64 %call6, ptr %name, align 8, !dbg !231
  br label %merge, !dbg !231

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !231
  %self8 = load i64, ptr %self, align 8, !dbg !231
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !231
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !231
  br label %merge, !dbg !231

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !231
  %type_name = alloca ptr, align 8, !dbg !232
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !232
    #dbg_declare(ptr %type_name, !193, !DIExpression(), !233)
  %self11 = load i64, ptr %self, align 8, !dbg !232
  %etag12 = call i64 @TokenKind.Colon(), !dbg !232
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !232
  %cond14 = trunc i64 %call13 to i1, !dbg !232
  br i1 %cond14, label %then15, label %else16, !dbg !232

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !232
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !232
  %self20 = load i64, ptr %self, align 8, !dbg !232
  %etag21 = call i64 @TokenKind.Ident(), !dbg !232
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !232
  %cond23 = trunc i64 %call22 to i1, !dbg !232
  br i1 %cond23, label %then24, label %else25, !dbg !232

else16:                                           ; preds = %merge
  br label %merge17, !dbg !234

merge17:                                          ; preds = %else16, %merge26
  %ifval34 = phi i64 [ %ifval33, %merge26 ], [ 0, %else16 ], !dbg !234
  %int_value = alloca i64, align 8, !dbg !235
  store i64 0, ptr %int_value, align 8, !dbg !235
    #dbg_declare(ptr %int_value, !194, !DIExpression(), !236)
  %self35 = load i64, ptr %self, align 8, !dbg !235
  %etag36 = call i64 @TokenKind.Assign(), !dbg !235
  %call37 = call i64 @Parser.check(i64 %self35, i64 %etag36), !dbg !235
  %cond38 = trunc i64 %call37 to i1, !dbg !235
  br i1 %cond38, label %then39, label %else40, !dbg !235

then24:                                           ; preds = %then15
  %self27 = load i64, ptr %self, align 8, !dbg !234
  %call28 = call i64 @Parser.advance_lexeme(i64 %self27), !dbg !234
  store i64 %call28, ptr %type_name, align 8, !dbg !234
  br label %merge26, !dbg !234

else25:                                           ; preds = %then15
  %self29 = load i64, ptr %self, align 8, !dbg !234
  %self30 = load i64, ptr %self, align 8, !dbg !234
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !234
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !234
  br label %merge26, !dbg !234

merge26:                                          ; preds = %else25, %then24
  %ifval33 = phi i64 [ %call28, %then24 ], [ %call32, %else25 ], !dbg !234
  br label %merge17, !dbg !234

then39:                                           ; preds = %merge17
  %self42 = load i64, ptr %self, align 8, !dbg !235
  %call43 = call i64 @Parser.advance(i64 %self42), !dbg !235
  %self44 = load i64, ptr %self, align 8, !dbg !235
  %etag45 = call i64 @TokenKind.IntLit(), !dbg !235
  %call46 = call i64 @Parser.check(i64 %self44, i64 %etag45), !dbg !235
  %cond47 = trunc i64 %call46 to i1, !dbg !235
  br i1 %cond47, label %then48, label %else49, !dbg !235

else40:                                           ; preds = %merge17
  br label %merge41, !dbg !237

merge41:                                          ; preds = %else40, %merge50
  %ifval93 = phi i64 [ %ifval92, %merge50 ], [ 0, %else40 ], !dbg !237
  %self94 = load i64, ptr %self, align 8, !dbg !237
  %call95 = call i64 @Parser.expect_newline(i64 %self94), !dbg !237
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !188
  %is_pub97 = load i64, ptr %is_pub, align 8, !dbg !188
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !188
  store i64 %is_pub97, ptr %field98, align 8, !dbg !188
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !188
  store i64 %call, ptr %field99, align 8, !dbg !188
  %name100 = load ptr, ptr %name, align 8, !dbg !188
  %v.i64101 = ptrtoint ptr %name100 to i64, !dbg !188
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 2, !dbg !188
  store i64 %v.i64101, ptr %field102, align 8, !dbg !188
  %type_name103 = load ptr, ptr %type_name, align 8, !dbg !188
  %v.i64104 = ptrtoint ptr %type_name103 to i64, !dbg !188
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 3, !dbg !188
  store i64 %v.i64104, ptr %field105, align 8, !dbg !188
  %int_value106 = load i64, ptr %int_value, align 8, !dbg !188
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct96, i32 0, i32 4, !dbg !188
  store i64 %int_value106, ptr %field107, align 8, !dbg !188
  %struct.i64108 = ptrtoint ptr %struct96 to i64, !dbg !188
  ret i64 %struct.i64108, !dbg !188

then48:                                           ; preds = %then39
  %self51 = load i64, ptr %self, align 8, !dbg !238
  %call52 = call i64 @Parser.advance_lexeme(i64 %self51), !dbg !238
  %lit = alloca i64, align 8, !dbg !238
  store i64 %call52, ptr %lit, align 8, !dbg !238
    #dbg_declare(ptr %lit, !195, !DIExpression(), !239)
  %self53 = load i64, ptr %self, align 8, !dbg !240
  %a.ptr = inttoptr i64 %self53 to ptr, !dbg !240
  %a.ptr54 = inttoptr i64 %call52 to ptr, !dbg !240
  %call55 = call i64 @Parser.parse_int_literal(ptr %a.ptr, ptr %a.ptr54), !dbg !240
  store i64 %call55, ptr %int_value, align 8, !dbg !240
  br label %merge50, !dbg !240

else49:                                           ; preds = %then39
  %self56 = load i64, ptr %self, align 8, !dbg !240
  %etag57 = call i64 @TokenKind.Minus(), !dbg !240
  %call58 = call i64 @Parser.check(i64 %self56, i64 %etag57), !dbg !240
  %cond59 = trunc i64 %call58 to i1, !dbg !240
  br i1 %cond59, label %then60, label %else61, !dbg !240

merge50:                                          ; preds = %merge62, %then48
  %ifval92 = phi i64 [ %call55, %then48 ], [ %ifval81, %merge62 ], !dbg !237
  br label %merge41, !dbg !237

then60:                                           ; preds = %else49
  %self63 = load i64, ptr %self, align 8, !dbg !240
  %call64 = call i64 @Parser.advance(i64 %self63), !dbg !240
  %self65 = load i64, ptr %self, align 8, !dbg !240
  %etag66 = call i64 @TokenKind.IntLit(), !dbg !240
  %call67 = call i64 @Parser.check(i64 %self65, i64 %etag66), !dbg !240
  %cond68 = trunc i64 %call67 to i1, !dbg !240
  br i1 %cond68, label %then69, label %else70, !dbg !240

else61:                                           ; preds = %else49
  %self82 = load i64, ptr %self, align 8, !dbg !241
  %a.ptr83 = inttoptr i64 %self82 to ptr, !dbg !241
  call void @Parser.skip_to_newline(ptr %a.ptr83), !dbg !241
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %is_pub84 = load i64, ptr %is_pub, align 8, !dbg !237
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !237
  store i64 %is_pub84, ptr %field, align 8, !dbg !237
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !237
  store i64 %call, ptr %field85, align 8, !dbg !237
  %name86 = load ptr, ptr %name, align 8, !dbg !237
  %v.i64 = ptrtoint ptr %name86 to i64, !dbg !237
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !237
  store i64 %v.i64, ptr %field87, align 8, !dbg !237
  %type_name88 = load ptr, ptr %type_name, align 8, !dbg !237
  %v.i6489 = ptrtoint ptr %type_name88 to i64, !dbg !237
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !237
  store i64 %v.i6489, ptr %field90, align 8, !dbg !237
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !237
  store i64 0, ptr %field91, align 8, !dbg !237
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !237
  ret i64 %struct.i64, !dbg !237

merge62:                                          ; preds = %merge71
  br label %merge50, !dbg !237

then69:                                           ; preds = %then60
  %self72 = load i64, ptr %self, align 8, !dbg !242
  %call73 = call i64 @Parser.advance_lexeme(i64 %self72), !dbg !242
  %lit74 = alloca i64, align 8, !dbg !242
  store i64 %call73, ptr %lit74, align 8, !dbg !242
    #dbg_declare(ptr %lit74, !196, !DIExpression(), !243)
  %self75 = load i64, ptr %self, align 8, !dbg !241
  %a.ptr76 = inttoptr i64 %self75 to ptr, !dbg !241
  %a.ptr77 = inttoptr i64 %call73 to ptr, !dbg !241
  %call78 = call i64 @Parser.parse_int_literal(ptr %a.ptr76, ptr %a.ptr77), !dbg !241
  %sub = sub i64 0, %call78, !dbg !241
  store i64 %sub, ptr %int_value, align 8, !dbg !241
  br label %merge71, !dbg !241

else70:                                           ; preds = %then60
  %self79 = load i64, ptr %self, align 8, !dbg !241
  %a.ptr80 = inttoptr i64 %self79 to ptr, !dbg !241
  call void @Parser.skip_to_newline(ptr %a.ptr80), !dbg !241
  br label %merge71, !dbg !241

merge71:                                          ; preds = %else70, %then69
  %ifval81 = phi i64 [ %sub, %then69 ], [ 0, %else70 ], !dbg !241
  br label %merge62, !dbg !241
}

declare i64 @TokenKind.KwVar()

define void @Parser.skip_top_level_binding(ptr %0) !dbg !244 {
entry:
  %self = alloca ptr, align 8, !dbg !226
  store ptr %0, ptr %self, align 8, !dbg !226
  %depth = alloca i64, align 8, !dbg !248
  store i64 0, ptr %depth, align 8, !dbg !248
    #dbg_declare(ptr %depth, !246, !DIExpression(), !249)
  %steps = alloca i64, align 8, !dbg !250
  store i64 0, ptr %steps, align 8, !dbg !250
    #dbg_declare(ptr %steps, !247, !DIExpression(), !251)
  br label %while.cond, !dbg !252

while.cond:                                       ; preds = %merge67, %then51, %then21, %entry
  %self1 = load i64, ptr %self, align 8, !dbg !252
  %call = call i64 @Parser.at_end(i64 %self1), !dbg !252
  %not.cmp = icmp eq i64 %call, 0, !dbg !252
  %not = zext i1 %not.cmp to i64, !dbg !252
  %cond = trunc i64 %not to i1, !dbg !252
  br i1 %cond, label %while.body, label %while.end, !dbg !252

while.body:                                       ; preds = %while.cond
  %steps2 = load i64, ptr %steps, align 8, !dbg !252
  %ge = icmp sge i64 %steps2, 8192, !dbg !252
  %ge.i64 = zext i1 %ge to i64, !dbg !252
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !252
  br i1 %cond3, label %then, label %else, !dbg !252

while.end:                                        ; preds = %while.cond
  ret void, !dbg !253

then:                                             ; preds = %while.body
  %self4 = load i64, ptr %self, align 8, !dbg !252
  %self5 = load i64, ptr %self, align 8, !dbg !252
  %call6 = call i64 @Parser.cur_pos(i64 %self5), !dbg !252
  %call7 = call i64 @Parser.error(i64 %self4, i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !252
  ret void, !dbg !254

else:                                             ; preds = %while.body
  br label %merge, !dbg !254

merge:                                            ; preds = %else
  %cur = load i64, ptr %steps, align 8, !dbg !255
  %addaug = add i64 %cur, 1, !dbg !255
  store i64 %addaug, ptr %steps, align 8, !dbg !255
  %self8 = load i64, ptr %self, align 8, !dbg !255
  %etag = call i64 @TokenKind.LBrace(), !dbg !255
  %call9 = call i64 @Parser.check(i64 %self8, i64 %etag), !dbg !255
  %or.l = trunc i64 %call9 to i1, !dbg !255
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !255

or.rhs:                                           ; preds = %merge
  %self10 = load i64, ptr %self, align 8, !dbg !255
  %etag11 = call i64 @TokenKind.LParen(), !dbg !255
  %call12 = call i64 @Parser.check(i64 %self10, i64 %etag11), !dbg !255
  br label %or.merge, !dbg !255

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %call12, %or.rhs ], !dbg !255
  %or.l13 = trunc i64 %or to i1, !dbg !255
  br i1 %or.l13, label %or.merge15, label %or.rhs14, !dbg !255

or.rhs14:                                         ; preds = %or.merge
  %self16 = load i64, ptr %self, align 8, !dbg !255
  %etag17 = call i64 @TokenKind.LBracket(), !dbg !255
  %call18 = call i64 @Parser.check(i64 %self16, i64 %etag17), !dbg !255
  br label %or.merge15, !dbg !255

or.merge15:                                       ; preds = %or.rhs14, %or.merge
  %or19 = phi i64 [ 1, %or.merge ], [ %call18, %or.rhs14 ], !dbg !255
  %cond20 = trunc i64 %or19 to i1, !dbg !255
  br i1 %cond20, label %then21, label %else22, !dbg !255

then21:                                           ; preds = %or.merge15
  %cur24 = load i64, ptr %depth, align 8, !dbg !256
  %addaug25 = add i64 %cur24, 1, !dbg !256
  store i64 %addaug25, ptr %depth, align 8, !dbg !256
  %self26 = load i64, ptr %self, align 8, !dbg !256
  %call27 = call i64 @Parser.advance(i64 %self26), !dbg !256
  br label %while.cond, !dbg !257

else22:                                           ; preds = %or.merge15
  br label %merge23, !dbg !257

merge23:                                          ; preds = %else22, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else22 ], !dbg !257
  %self28 = load i64, ptr %self, align 8, !dbg !257
  %etag29 = call i64 @TokenKind.RBrace(), !dbg !257
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !257
  %or.l31 = trunc i64 %call30 to i1, !dbg !257
  br i1 %or.l31, label %or.merge33, label %or.rhs32, !dbg !257

post.cont:                                        ; No predecessors!
  br label %merge23, !dbg !257

or.rhs32:                                         ; preds = %merge23
  %self34 = load i64, ptr %self, align 8, !dbg !257
  %etag35 = call i64 @TokenKind.RParen(), !dbg !257
  %call36 = call i64 @Parser.check(i64 %self34, i64 %etag35), !dbg !257
  br label %or.merge33, !dbg !257

or.merge33:                                       ; preds = %or.rhs32, %merge23
  %or37 = phi i64 [ 1, %merge23 ], [ %call36, %or.rhs32 ], !dbg !257
  %or.l38 = trunc i64 %or37 to i1, !dbg !257
  br i1 %or.l38, label %or.merge40, label %or.rhs39, !dbg !257

or.rhs39:                                         ; preds = %or.merge33
  %self41 = load i64, ptr %self, align 8, !dbg !257
  %etag42 = call i64 @TokenKind.RBracket(), !dbg !257
  %call43 = call i64 @Parser.check(i64 %self41, i64 %etag42), !dbg !257
  br label %or.merge40, !dbg !257

or.merge40:                                       ; preds = %or.rhs39, %or.merge33
  %or44 = phi i64 [ 1, %or.merge33 ], [ %call43, %or.rhs39 ], !dbg !257
  %cond45 = trunc i64 %or44 to i1, !dbg !257
  br i1 %cond45, label %then46, label %else47, !dbg !257

then46:                                           ; preds = %or.merge40
  %depth49 = load i64, ptr %depth, align 8, !dbg !257
  %gt = icmp sgt i64 %depth49, 0, !dbg !257
  %gt.i64 = zext i1 %gt to i64, !dbg !257
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !257
  br i1 %cond50, label %then51, label %else52, !dbg !257

else47:                                           ; preds = %or.merge40
  br label %merge48, !dbg !258

merge48:                                          ; preds = %else47, %merge53
  %ifval59 = phi i64 [ %ifval58, %merge53 ], [ 0, %else47 ], !dbg !258
  %depth60 = load i64, ptr %depth, align 8, !dbg !258
  %eq = icmp eq i64 %depth60, 0, !dbg !258
  %eq.i64 = zext i1 %eq to i64, !dbg !258
  %and.l = trunc i64 %eq.i64 to i1, !dbg !258
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !258

then51:                                           ; preds = %then46
  %cur54 = load i64, ptr %depth, align 8, !dbg !259
  %subaug = sub i64 %cur54, 1, !dbg !259
  store i64 %subaug, ptr %depth, align 8, !dbg !259
  %self55 = load i64, ptr %self, align 8, !dbg !259
  %call56 = call i64 @Parser.advance(i64 %self55), !dbg !259
  br label %while.cond, !dbg !258

else52:                                           ; preds = %then46
  br label %merge53, !dbg !258

merge53:                                          ; preds = %else52, %post.cont57
  %ifval58 = phi i64 [ 0, %post.cont57 ], [ 0, %else52 ], !dbg !258
  br label %merge48, !dbg !258

post.cont57:                                      ; No predecessors!
  br label %merge53, !dbg !258

and.rhs:                                          ; preds = %merge48
  %self61 = load i64, ptr %self, align 8, !dbg !258
  %etag62 = call i64 @TokenKind.Newline(), !dbg !258
  %call63 = call i64 @Parser.check(i64 %self61, i64 %etag62), !dbg !258
  %and.r = trunc i64 %call63 to i1, !dbg !258
  br label %and.merge, !dbg !258

and.merge:                                        ; preds = %and.rhs, %merge48
  %and = phi i64 [ 0, %merge48 ], [ %call63, %and.rhs ], !dbg !258
  %cond64 = trunc i64 %and to i1, !dbg !258
  br i1 %cond64, label %then65, label %else66, !dbg !258

then65:                                           ; preds = %and.merge
  %self68 = load i64, ptr %self, align 8, !dbg !258
  %call69 = call i64 @Parser.advance(i64 %self68), !dbg !258
  ret void, !dbg !253

else66:                                           ; preds = %and.merge
  br label %merge67, !dbg !253

merge67:                                          ; preds = %else66
  %self70 = load i64, ptr %self, align 8, !dbg !253
  %call71 = call i64 @Parser.advance(i64 %self70), !dbg !253
  br label %while.cond, !dbg !253
}

declare i64 @TokenKind.LParen()

declare i64 @TokenKind.LBracket()

declare i64 @TokenKind.RParen()

declare i64 @TokenKind.RBracket()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl_compound.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_impl_decl", linkageName: "Parser.parse_impl_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18}
!6 = !DILocalVariable(name: "impl_pos", scope: !2, file: !1, line: 23, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "type_params", scope: !2, file: !1, line: 24, type: !7)
!9 = !DILocalVariable(name: "first_name", scope: !2, file: !1, line: 25, type: !7)
!10 = !DILocalVariable(name: "trait_name", scope: !2, file: !1, line: 32, type: !7)
!11 = !DILocalVariable(name: "type_name", scope: !2, file: !1, line: 33, type: !7)
!12 = !DILocalVariable(name: "where_clauses", scope: !2, file: !1, line: 47, type: !7)
!13 = !DILocalVariable(name: "methods", scope: !2, file: !1, line: 56, type: !7)
!14 = !DILocalVariable(name: "rb", scope: !2, file: !1, line: 57, type: !7)
!15 = !DILocalVariable(name: "steps", scope: !2, file: !1, line: 58, type: !7)
!16 = !DILocalVariable(name: "before", scope: !2, file: !1, line: 74, type: !7)
!17 = !DILocalVariable(name: "is_pub", scope: !2, file: !1, line: 75, type: !7)
!18 = !DILocalVariable(name: "eff_name", scope: !2, file: !1, line: 83, type: !7)
!19 = !DILocation(line: 23, column: 9, scope: !2)
!20 = !DILocation(line: 23, scope: !2)
!21 = !DILocation(line: 24, column: 9, scope: !2)
!22 = !DILocation(line: 24, scope: !2)
!23 = !DILocation(line: 25, column: 9, scope: !2)
!24 = !DILocation(line: 25, scope: !2)
!25 = !DILocation(line: 27, column: 24, scope: !2)
!26 = !DILocation(line: 32, column: 9, scope: !2)
!27 = !DILocation(line: 32, scope: !2)
!28 = !DILocation(line: 33, column: 9, scope: !2)
!29 = !DILocation(line: 33, scope: !2)
!30 = !DILocation(line: 37, column: 24, scope: !2)
!31 = !DILocation(line: 42, column: 27, scope: !2)
!32 = !DILocation(line: 47, column: 9, scope: !2)
!33 = !DILocation(line: 47, scope: !2)
!34 = !DILocation(line: 39, column: 27, scope: !2)
!35 = !DILocation(line: 49, column: 27, scope: !2)
!36 = !DILocation(line: 56, column: 9, scope: !2)
!37 = !DILocation(line: 56, scope: !2)
!38 = !DILocation(line: 57, column: 9, scope: !2)
!39 = !DILocation(line: 57, scope: !2)
!40 = !DILocation(line: 58, column: 9, scope: !2)
!41 = !DILocation(line: 58, scope: !2)
!42 = !DILocation(line: 59, column: 9, scope: !2)
!43 = !DILocation(line: 87, column: 17, scope: !2)
!44 = !DILocation(line: 62, column: 17, scope: !2)
!45 = !DILocation(line: 64, column: 19, scope: !2)
!46 = !DILocation(line: 67, column: 17, scope: !2)
!47 = !DILocation(line: 71, column: 17, scope: !2)
!48 = !DILocation(line: 74, column: 13, scope: !2)
!49 = !DILocation(line: 74, scope: !2)
!50 = !DILocation(line: 75, column: 13, scope: !2)
!51 = !DILocation(line: 75, scope: !2)
!52 = !DILocation(line: 77, column: 24, scope: !2)
!53 = !DILocation(line: 83, column: 17, scope: !2)
!54 = !DILocation(line: 83, scope: !2)
!55 = !DILocation(line: 108, column: 9, scope: !2)
!56 = distinct !DISubprogram(name: "Parser.parse_trait_decl", linkageName: "Parser.parse_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59, !60, !61, !62, !63, !64, !65, !66, !67}
!58 = !DILocalVariable(name: "trait_pos", scope: !56, file: !1, line: 119, type: !7)
!59 = !DILocalVariable(name: "name", scope: !56, file: !1, line: 120, type: !7)
!60 = !DILocalVariable(name: "type_params", scope: !56, file: !1, line: 126, type: !7)
!61 = !DILocalVariable(name: "where_clauses", scope: !56, file: !1, line: 127, type: !7)
!62 = !DILocalVariable(name: "methods", scope: !56, file: !1, line: 136, type: !7)
!63 = !DILocalVariable(name: "rb", scope: !56, file: !1, line: 137, type: !7)
!64 = !DILocalVariable(name: "steps", scope: !56, file: !1, line: 138, type: !7)
!65 = !DILocalVariable(name: "before", scope: !56, file: !1, line: 154, type: !7)
!66 = !DILocalVariable(name: "method_pub", scope: !56, file: !1, line: 155, type: !7)
!67 = !DILocalVariable(name: "eff_name", scope: !56, file: !1, line: 163, type: !7)
!68 = !DILocation(line: 119, column: 9, scope: !56)
!69 = !DILocation(line: 119, scope: !56)
!70 = !DILocation(line: 120, column: 9, scope: !56)
!71 = !DILocation(line: 120, scope: !56)
!72 = !DILocation(line: 122, column: 18, scope: !56)
!73 = !DILocation(line: 126, column: 9, scope: !56)
!74 = !DILocation(line: 126, scope: !56)
!75 = !DILocation(line: 127, column: 9, scope: !56)
!76 = !DILocation(line: 127, scope: !56)
!77 = !DILocation(line: 129, column: 27, scope: !56)
!78 = !DILocation(line: 136, column: 9, scope: !56)
!79 = !DILocation(line: 136, scope: !56)
!80 = !DILocation(line: 137, column: 9, scope: !56)
!81 = !DILocation(line: 137, scope: !56)
!82 = !DILocation(line: 138, column: 9, scope: !56)
!83 = !DILocation(line: 138, scope: !56)
!84 = !DILocation(line: 139, column: 9, scope: !56)
!85 = !DILocation(line: 167, column: 17, scope: !56)
!86 = !DILocation(line: 142, column: 17, scope: !56)
!87 = !DILocation(line: 144, column: 19, scope: !56)
!88 = !DILocation(line: 147, column: 17, scope: !56)
!89 = !DILocation(line: 151, column: 17, scope: !56)
!90 = !DILocation(line: 154, column: 13, scope: !56)
!91 = !DILocation(line: 154, scope: !56)
!92 = !DILocation(line: 155, column: 13, scope: !56)
!93 = !DILocation(line: 155, scope: !56)
!94 = !DILocation(line: 157, column: 28, scope: !56)
!95 = !DILocation(line: 163, column: 17, scope: !56)
!96 = !DILocation(line: 163, scope: !56)
!97 = !DILocation(line: 188, column: 9, scope: !56)
!98 = distinct !DISubprogram(name: "Parser.parse_use_decl", linkageName: "Parser.parse_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100, !101, !102, !103, !104}
!100 = !DILocalVariable(name: "use_pos", scope: !98, file: !1, line: 199, type: !7)
!101 = !DILocalVariable(name: "path", scope: !98, file: !1, line: 200, type: !7)
!102 = !DILocalVariable(name: "names", scope: !98, file: !1, line: 201, type: !7)
!103 = !DILocalVariable(name: "path_steps", scope: !98, file: !1, line: 204, type: !7)
!104 = !DILocalVariable(name: "steps", scope: !98, file: !1, line: 222, type: !7)
!105 = !DILocation(line: 199, column: 9, scope: !98)
!106 = !DILocation(line: 199, scope: !98)
!107 = !DILocation(line: 200, column: 9, scope: !98)
!108 = !DILocation(line: 200, scope: !98)
!109 = !DILocation(line: 201, column: 9, scope: !98)
!110 = !DILocation(line: 201, scope: !98)
!111 = !DILocation(line: 204, column: 13, scope: !98)
!112 = !DILocation(line: 204, scope: !98)
!113 = !DILocation(line: 205, column: 13, scope: !98)
!114 = !DILocation(line: 213, column: 28, scope: !98)
!115 = !DILocation(line: 211, column: 21, scope: !98)
!116 = !DILocation(line: 222, column: 13, scope: !98)
!117 = !DILocation(line: 222, scope: !98)
!118 = !DILocation(line: 223, column: 13, scope: !98)
!119 = !DILocation(line: 240, column: 21, scope: !98)
!120 = !DILocation(line: 253, column: 9, scope: !98)
!121 = !DILocation(line: 226, column: 21, scope: !98)
!122 = !DILocation(line: 228, column: 23, scope: !98)
!123 = !DILocation(line: 233, column: 25, scope: !98)
!124 = distinct !DISubprogram(name: "Parser.parse_test_decl", linkageName: "Parser.parse_test_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127, !128}
!126 = !DILocalVariable(name: "test_pos", scope: !124, file: !1, line: 257, type: !7)
!127 = !DILocalVariable(name: "description", scope: !124, file: !1, line: 258, type: !7)
!128 = !DILocalVariable(name: "body", scope: !124, file: !1, line: 265, type: !7)
!129 = !DILocation(line: 257, column: 9, scope: !124)
!130 = !DILocation(line: 257, scope: !124)
!131 = !DILocation(line: 258, column: 9, scope: !124)
!132 = !DILocation(line: 258, scope: !124)
!133 = !DILocation(line: 260, column: 25, scope: !124)
!134 = !DILocation(line: 265, column: 9, scope: !124)
!135 = !DILocation(line: 265, scope: !124)
!136 = !DILocation(line: 267, column: 18, scope: !124)
!137 = !DILocation(line: 271, column: 9, scope: !124)
!138 = distinct !DISubprogram(name: "Parser.parse_type_alias", linkageName: "Parser.parse_type_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141, !142, !143}
!140 = !DILocalVariable(name: "type_pos", scope: !138, file: !1, line: 275, type: !7)
!141 = !DILocalVariable(name: "name", scope: !138, file: !1, line: 276, type: !7)
!142 = !DILocalVariable(name: "type_params", scope: !138, file: !1, line: 282, type: !7)
!143 = !DILocalVariable(name: "type_expr", scope: !138, file: !1, line: 284, type: !7)
!144 = !DILocation(line: 275, column: 9, scope: !138)
!145 = !DILocation(line: 275, scope: !138)
!146 = !DILocation(line: 276, column: 9, scope: !138)
!147 = !DILocation(line: 276, scope: !138)
!148 = !DILocation(line: 278, column: 18, scope: !138)
!149 = !DILocation(line: 282, column: 9, scope: !138)
!150 = !DILocation(line: 282, scope: !138)
!151 = !DILocation(line: 284, column: 9, scope: !138)
!152 = !DILocation(line: 284, scope: !138)
!153 = !DILocation(line: 286, column: 9, scope: !138)
!154 = distinct !DISubprogram(name: "Parser.parse_module_const", linkageName: "Parser.parse_module_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156, !157, !158, !159, !160, !161}
!156 = !DILocalVariable(name: "pos", scope: !154, file: !1, line: 296, type: !7)
!157 = !DILocalVariable(name: "name", scope: !154, file: !1, line: 297, type: !7)
!158 = !DILocalVariable(name: "type_name", scope: !154, file: !1, line: 304, type: !7)
!159 = !DILocalVariable(name: "int_value", scope: !154, file: !1, line: 314, type: !7)
!160 = !DILocalVariable(name: "lit", scope: !154, file: !1, line: 318, type: !7)
!161 = !DILocalVariable(name: "lit", scope: !154, file: !1, line: 323, type: !7)
!162 = !DILocation(line: 296, column: 9, scope: !154)
!163 = !DILocation(line: 296, scope: !154)
!164 = !DILocation(line: 297, column: 9, scope: !154)
!165 = !DILocation(line: 297, scope: !154)
!166 = !DILocation(line: 299, column: 18, scope: !154)
!167 = !DILocation(line: 304, column: 9, scope: !154)
!168 = !DILocation(line: 304, scope: !154)
!169 = !DILocation(line: 308, column: 27, scope: !154)
!170 = !DILocation(line: 314, column: 9, scope: !154)
!171 = !DILocation(line: 314, scope: !154)
!172 = !DILocation(line: 330, column: 17, scope: !154)
!173 = !DILocation(line: 336, column: 9, scope: !154)
!174 = !DILocation(line: 318, column: 17, scope: !154)
!175 = !DILocation(line: 318, scope: !154)
!176 = !DILocation(line: 319, column: 27, scope: !154)
!177 = !DILocation(line: 324, column: 31, scope: !154)
!178 = !DILocation(line: 323, column: 21, scope: !154)
!179 = !DILocation(line: 323, scope: !154)
!180 = distinct !DISubprogram(name: "Parser.parse_int_literal", linkageName: "Parser.parse_int_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182, !183, !184, !185, !186, !187}
!182 = !DILocalVariable(name: "val", scope: !180, file: !1, line: 382, type: !7)
!183 = !DILocalVariable(name: "idx", scope: !180, file: !1, line: 383, type: !7)
!184 = !DILocalVariable(name: "prefix", scope: !180, file: !1, line: 386, type: !7)
!185 = !DILocalVariable(name: "ch", scope: !180, file: !1, line: 390, type: !7)
!186 = !DILocalVariable(name: "ch", scope: !180, file: !1, line: 406, type: !7)
!187 = !DILocalVariable(name: "ch", scope: !180, file: !1, line: 416, type: !7)
!188 = !DILocation(line: 378, column: 9, scope: !189)
!189 = distinct !DISubprogram(name: "Parser.parse_module_var", linkageName: "Parser.parse_module_var", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194, !195, !196}
!191 = !DILocalVariable(name: "pos", scope: !189, file: !1, line: 340, type: !7)
!192 = !DILocalVariable(name: "name", scope: !189, file: !1, line: 341, type: !7)
!193 = !DILocalVariable(name: "type_name", scope: !189, file: !1, line: 348, type: !7)
!194 = !DILocalVariable(name: "int_value", scope: !189, file: !1, line: 358, type: !7)
!195 = !DILocalVariable(name: "lit", scope: !189, file: !1, line: 362, type: !7)
!196 = !DILocalVariable(name: "lit", scope: !189, file: !1, line: 367, type: !7)
!197 = !DILocation(line: 382, column: 9, scope: !180)
!198 = !DILocation(line: 382, scope: !180)
!199 = !DILocation(line: 383, column: 9, scope: !180)
!200 = !DILocation(line: 383, scope: !180)
!201 = !DILocation(line: 386, column: 13, scope: !180)
!202 = !DILocation(line: 386, scope: !180)
!203 = !DILocation(line: 412, column: 17, scope: !180)
!204 = !DILocation(line: 415, column: 9, scope: !180)
!205 = !DILocation(line: 388, column: 21, scope: !180)
!206 = !DILocation(line: 389, column: 17, scope: !180)
!207 = !DILocation(line: 400, column: 17, scope: !180)
!208 = !DILocation(line: 390, column: 21, scope: !180)
!209 = !DILocation(line: 390, scope: !180)
!210 = !DILocation(line: 392, column: 29, scope: !180)
!211 = !DILocation(line: 396, column: 29, scope: !180)
!212 = !DILocation(line: 398, column: 25, scope: !180)
!213 = !DILocation(line: 394, column: 29, scope: !180)
!214 = !DILocation(line: 404, column: 21, scope: !180)
!215 = !DILocation(line: 405, column: 17, scope: !180)
!216 = !DILocation(line: 406, column: 21, scope: !180)
!217 = !DILocation(line: 406, scope: !180)
!218 = !DILocation(line: 408, column: 29, scope: !180)
!219 = !DILocation(line: 410, column: 25, scope: !180)
!220 = !DILocation(line: 416, column: 13, scope: !180)
!221 = !DILocation(line: 416, scope: !180)
!222 = !DILocation(line: 422, column: 9, scope: !180)
!223 = !DILocation(line: 418, column: 21, scope: !180)
!224 = !DILocation(line: 420, column: 17, scope: !180)
!225 = distinct !DISubprogram(name: "Parser.skip_to_newline", linkageName: "Parser.skip_to_newline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!226 = !DILocation(line: 426, column: 9, scope: !225)
!227 = !DILocation(line: 340, column: 9, scope: !189)
!228 = !DILocation(line: 340, scope: !189)
!229 = !DILocation(line: 341, column: 9, scope: !189)
!230 = !DILocation(line: 341, scope: !189)
!231 = !DILocation(line: 343, column: 18, scope: !189)
!232 = !DILocation(line: 348, column: 9, scope: !189)
!233 = !DILocation(line: 348, scope: !189)
!234 = !DILocation(line: 352, column: 27, scope: !189)
!235 = !DILocation(line: 358, column: 9, scope: !189)
!236 = !DILocation(line: 358, scope: !189)
!237 = !DILocation(line: 374, column: 17, scope: !189)
!238 = !DILocation(line: 362, column: 17, scope: !189)
!239 = !DILocation(line: 362, scope: !189)
!240 = !DILocation(line: 363, column: 27, scope: !189)
!241 = !DILocation(line: 368, column: 31, scope: !189)
!242 = !DILocation(line: 367, column: 21, scope: !189)
!243 = !DILocation(line: 367, scope: !189)
!244 = distinct !DISubprogram(name: "Parser.skip_top_level_binding", linkageName: "Parser.skip_top_level_binding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !245)
!245 = !{!246, !247}
!246 = !DILocalVariable(name: "depth", scope: !244, file: !1, line: 432, type: !7)
!247 = !DILocalVariable(name: "steps", scope: !244, file: !1, line: 433, type: !7)
!248 = !DILocation(line: 432, column: 9, scope: !244)
!249 = !DILocation(line: 432, scope: !244)
!250 = !DILocation(line: 433, column: 9, scope: !244)
!251 = !DILocation(line: 433, scope: !244)
!252 = !DILocation(line: 434, column: 9, scope: !244)
!253 = !DILocation(line: 454, column: 17, scope: !244)
!254 = !DILocation(line: 437, column: 17, scope: !244)
!255 = !DILocation(line: 439, column: 19, scope: !244)
!256 = !DILocation(line: 441, column: 23, scope: !244)
!257 = !DILocation(line: 443, column: 17, scope: !244)
!258 = !DILocation(line: 449, column: 21, scope: !244)
!259 = !DILocation(line: 447, column: 27, scope: !244)
