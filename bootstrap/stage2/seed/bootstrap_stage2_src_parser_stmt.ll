; ModuleID = 'bootstrap/stage2/src/parser/stmt.vl'
source_filename = "bootstrap/stage2/src/parser/stmt.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.1 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"expected variable name after 'var', got \00" }>
@.vstr.2 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.3 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"expected type after ':' in variable declaration, got \00" }>
@.vstr.4 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.6 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"expected constant name after 'const', got \00" }>
@.vstr.7 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.8 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"expected type after ':' in constant declaration, got \00" }>
@.vstr.9 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.10 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"expected '=' after constant declaration, got \00" }>
@.vstr.11 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"for\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"for\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"while\00" }>
@.vstr.15 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected block after '\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"', got \00" }>
@.vstr.17 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>

define ptr @Parser.parse_stmt(ptr %0) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8
  %etag = call i64 @TokenKind.KwReturn()
  %call = call i64 @Parser.check(i64 %self1, i64 %etag)
  %cond = trunc i64 %call to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !8
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !8
  %call3 = call i64 @Parser.parse_return_stmt(ptr %a.ptr), !dbg !8
  %ret.ptr = inttoptr i64 %call3 to ptr, !dbg !8
  ret ptr %ret.ptr, !dbg !8

else:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !8
  %etag5 = call i64 @TokenKind.KwVar(), !dbg !8
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !8
  %cond7 = trunc i64 %call6 to i1, !dbg !8
  br i1 %cond7, label %then8, label %else9, !dbg !8

merge:                                            ; preds = %merge10
  %self106 = load i64, ptr %self, align 8, !dbg !9
  %a.ptr107 = inttoptr i64 %self106 to ptr, !dbg !9
  %call108 = call i64 @Parser.parse_expr_or_assign_stmt(ptr %a.ptr107), !dbg !9
  %ret.ptr109 = inttoptr i64 %call108 to ptr, !dbg !9
  ret ptr %ret.ptr109, !dbg !9

then8:                                            ; preds = %else
  %self11 = load i64, ptr %self, align 8, !dbg !10
  %a.ptr12 = inttoptr i64 %self11 to ptr, !dbg !10
  %call13 = call i64 @Parser.parse_var_decl(ptr %a.ptr12), !dbg !10
  %ret.ptr14 = inttoptr i64 %call13 to ptr, !dbg !10
  ret ptr %ret.ptr14, !dbg !10

else9:                                            ; preds = %else
  %self15 = load i64, ptr %self, align 8, !dbg !10
  %etag16 = call i64 @TokenKind.KwConst(), !dbg !10
  %call17 = call i64 @Parser.check(i64 %self15, i64 %etag16), !dbg !10
  %cond18 = trunc i64 %call17 to i1, !dbg !10
  br i1 %cond18, label %then19, label %else20, !dbg !10

merge10:                                          ; preds = %merge21
  br label %merge, !dbg !11

then19:                                           ; preds = %else9
  %self22 = load i64, ptr %self, align 8, !dbg !12
  %a.ptr23 = inttoptr i64 %self22 to ptr, !dbg !12
  %call24 = call i64 @Parser.parse_const_decl(ptr %a.ptr23), !dbg !12
  %ret.ptr25 = inttoptr i64 %call24 to ptr, !dbg !12
  ret ptr %ret.ptr25, !dbg !12

else20:                                           ; preds = %else9
  %self26 = load i64, ptr %self, align 8, !dbg !12
  %etag27 = call i64 @TokenKind.KwFor(), !dbg !12
  %call28 = call i64 @Parser.check(i64 %self26, i64 %etag27), !dbg !12
  %cond29 = trunc i64 %call28 to i1, !dbg !12
  br i1 %cond29, label %then30, label %else31, !dbg !12

merge21:                                          ; preds = %merge32
  br label %merge10, !dbg !11

then30:                                           ; preds = %else20
  %self33 = load i64, ptr %self, align 8, !dbg !13
  %a.ptr34 = inttoptr i64 %self33 to ptr, !dbg !13
  %call35 = call i64 @Parser.parse_for_stmt(ptr %a.ptr34), !dbg !13
  %ret.ptr36 = inttoptr i64 %call35 to ptr, !dbg !13
  ret ptr %ret.ptr36, !dbg !13

else31:                                           ; preds = %else20
  %self37 = load i64, ptr %self, align 8, !dbg !13
  %etag38 = call i64 @TokenKind.KwWhile(), !dbg !13
  %call39 = call i64 @Parser.check(i64 %self37, i64 %etag38), !dbg !13
  %cond40 = trunc i64 %call39 to i1, !dbg !13
  br i1 %cond40, label %then41, label %else42, !dbg !13

merge32:                                          ; preds = %merge43
  br label %merge21, !dbg !11

then41:                                           ; preds = %else31
  %self44 = load i64, ptr %self, align 8, !dbg !14
  %a.ptr45 = inttoptr i64 %self44 to ptr, !dbg !14
  %call46 = call i64 @Parser.parse_while_stmt(ptr %a.ptr45), !dbg !14
  %ret.ptr47 = inttoptr i64 %call46 to ptr, !dbg !14
  ret ptr %ret.ptr47, !dbg !14

else42:                                           ; preds = %else31
  %self48 = load i64, ptr %self, align 8, !dbg !14
  %etag49 = call i64 @TokenKind.KwBreak(), !dbg !14
  %call50 = call i64 @Parser.check(i64 %self48, i64 %etag49), !dbg !14
  %cond51 = trunc i64 %call50 to i1, !dbg !14
  br i1 %cond51, label %then52, label %else53, !dbg !14

merge43:                                          ; preds = %merge54
  br label %merge32, !dbg !11

then52:                                           ; preds = %else42
  %self55 = load i64, ptr %self, align 8, !dbg !15
  %a.ptr56 = inttoptr i64 %self55 to ptr, !dbg !15
  %call57 = call i64 @Parser.parse_break_stmt(ptr %a.ptr56), !dbg !15
  %ret.ptr58 = inttoptr i64 %call57 to ptr, !dbg !15
  ret ptr %ret.ptr58, !dbg !15

else53:                                           ; preds = %else42
  %self59 = load i64, ptr %self, align 8, !dbg !15
  %etag60 = call i64 @TokenKind.KwContinue(), !dbg !15
  %call61 = call i64 @Parser.check(i64 %self59, i64 %etag60), !dbg !15
  %cond62 = trunc i64 %call61 to i1, !dbg !15
  br i1 %cond62, label %then63, label %else64, !dbg !15

merge54:                                          ; preds = %merge65
  br label %merge43, !dbg !11

then63:                                           ; preds = %else53
  %self66 = load i64, ptr %self, align 8, !dbg !16
  %a.ptr67 = inttoptr i64 %self66 to ptr, !dbg !16
  %call68 = call i64 @Parser.parse_continue_stmt(ptr %a.ptr67), !dbg !16
  %ret.ptr69 = inttoptr i64 %call68 to ptr, !dbg !16
  ret ptr %ret.ptr69, !dbg !16

else64:                                           ; preds = %else53
  %self70 = load i64, ptr %self, align 8, !dbg !16
  %etag71 = call i64 @TokenKind.KwDefer(), !dbg !16
  %call72 = call i64 @Parser.check(i64 %self70, i64 %etag71), !dbg !16
  %cond73 = trunc i64 %call72 to i1, !dbg !16
  br i1 %cond73, label %then74, label %else75, !dbg !16

merge65:                                          ; preds = %merge76
  br label %merge54, !dbg !11

then74:                                           ; preds = %else64
  %self77 = load i64, ptr %self, align 8, !dbg !17
  %a.ptr78 = inttoptr i64 %self77 to ptr, !dbg !17
  %call79 = call i64 @Parser.parse_defer_stmt(ptr %a.ptr78), !dbg !17
  %ret.ptr80 = inttoptr i64 %call79 to ptr, !dbg !17
  ret ptr %ret.ptr80, !dbg !17

else75:                                           ; preds = %else64
  %self81 = load i64, ptr %self, align 8, !dbg !17
  %etag82 = call i64 @TokenKind.KwErrdefer(), !dbg !17
  %call83 = call i64 @Parser.check(i64 %self81, i64 %etag82), !dbg !17
  %cond84 = trunc i64 %call83 to i1, !dbg !17
  br i1 %cond84, label %then85, label %else86, !dbg !17

merge76:                                          ; preds = %merge87
  br label %merge65, !dbg !11

then85:                                           ; preds = %else75
  %self88 = load i64, ptr %self, align 8, !dbg !18
  %a.ptr89 = inttoptr i64 %self88 to ptr, !dbg !18
  %call90 = call i64 @Parser.parse_errdefer_stmt(ptr %a.ptr89), !dbg !18
  %ret.ptr91 = inttoptr i64 %call90 to ptr, !dbg !18
  ret ptr %ret.ptr91, !dbg !18

else86:                                           ; preds = %else75
  %self92 = load i64, ptr %self, align 8, !dbg !18
  %etag93 = call i64 @TokenKind.KwMatch(), !dbg !18
  %call94 = call i64 @Parser.check(i64 %self92, i64 %etag93), !dbg !18
  %cond95 = trunc i64 %call94 to i1, !dbg !18
  br i1 %cond95, label %then96, label %else97, !dbg !18

merge87:                                          ; preds = %merge98
  br label %merge76, !dbg !11

then96:                                           ; preds = %else86
  %self99 = load i64, ptr %self, align 8, !dbg !19
  %call100 = call i64 @Parser.parse_match_expr(i64 %self99), !dbg !19
  %expr = alloca i64, align 8, !dbg !19
  store i64 %call100, ptr %expr, align 8, !dbg !19
    #dbg_declare(ptr %expr, !6, !DIExpression(), !20)
  %self101 = load i64, ptr %self, align 8, !dbg !11
  %a.ptr102 = inttoptr i64 %self101 to ptr, !dbg !11
  %a.ptr103 = inttoptr i64 %call100 to ptr, !dbg !11
  %call104 = call i64 @Parser.finish_expr_stmt(ptr %a.ptr102, ptr %a.ptr103), !dbg !11
  %ret.ptr105 = inttoptr i64 %call104 to ptr, !dbg !11
  ret ptr %ret.ptr105, !dbg !11

else97:                                           ; preds = %else86
  br label %merge98, !dbg !11

merge98:                                          ; preds = %else97
  br label %merge87, !dbg !11
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.KwReturn()

define i64 @Parser.parse_return_stmt(ptr %0) !dbg !21 {
entry:
  %self = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %self, align 8, !dbg !9
  %self1 = load i64, ptr %self, align 8, !dbg !25
  %etag = call i64 @TokenKind.KwReturn(), !dbg !25
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !25
  %pos = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %pos, align 8, !dbg !25
    #dbg_declare(ptr %pos, !23, !DIExpression(), !26)
  %value = alloca i64, align 8, !dbg !27
  %etag2 = call i64 @Option.None(), !dbg !27
  store i64 %etag2, ptr %value, align 8, !dbg !27
    #dbg_declare(ptr %value, !24, !DIExpression(), !28)
  %self3 = load i64, ptr %self, align 8, !dbg !27
  %etag4 = call i64 @TokenKind.Newline(), !dbg !27
  %call5 = call i64 @Parser.check(i64 %self3, i64 %etag4), !dbg !27
  %not.cmp = icmp eq i64 %call5, 0, !dbg !27
  %not = zext i1 %not.cmp to i64, !dbg !27
  %and.l = trunc i64 %not to i1, !dbg !27
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !27

and.rhs:                                          ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !27
  %etag7 = call i64 @TokenKind.RBrace(), !dbg !27
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !27
  %not.cmp9 = icmp eq i64 %call8, 0, !dbg !27
  %not10 = zext i1 %not.cmp9 to i64, !dbg !27
  %and.r = trunc i64 %not10 to i1, !dbg !27
  br label %and.merge, !dbg !27

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %not10, %and.rhs ], !dbg !27
  %and.l11 = trunc i64 %and to i1, !dbg !27
  br i1 %and.l11, label %and.rhs12, label %and.merge13, !dbg !27

and.rhs12:                                        ; preds = %and.merge
  %self14 = load i64, ptr %self, align 8, !dbg !27
  %etag15 = call i64 @TokenKind.EOF(), !dbg !27
  %call16 = call i64 @Parser.check(i64 %self14, i64 %etag15), !dbg !27
  %not.cmp17 = icmp eq i64 %call16, 0, !dbg !27
  %not18 = zext i1 %not.cmp17 to i64, !dbg !27
  %and.r19 = trunc i64 %not18 to i1, !dbg !27
  br label %and.merge13, !dbg !27

and.merge13:                                      ; preds = %and.rhs12, %and.merge
  %and20 = phi i64 [ 0, %and.merge ], [ %not18, %and.rhs12 ], !dbg !27
  %cond = trunc i64 %and20 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %and.merge13
  %tag = call i64 @Option.Some(), !dbg !29
  %self21 = load i64, ptr %self, align 8, !dbg !29
  %call22 = call i64 @Parser.parse_expr(i64 %self21), !dbg !29
  %shl = shl i64 %call22, 8, !dbg !29
  %enum = or i64 %shl, %tag, !dbg !29
  store i64 %enum, ptr %value, align 8, !dbg !29
  br label %merge, !dbg !29

else:                                             ; preds = %and.merge13
  br label %merge, !dbg !29

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %enum, %then ], [ 0, %else ], !dbg !29
  %self23 = load i64, ptr %self, align 8, !dbg !29
  %call24 = call i64 @Parser.expect_newline(i64 %self23), !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %call, ptr %field, align 8, !dbg !30
  %value25 = load i64, ptr %value, align 8, !dbg !30
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 %value25, ptr %field26, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  %enum.ptr = call ptr @Stmt.Return(i64 %struct.i64), !dbg !30
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !30
  ret i64 %enum.i64, !dbg !30
}

declare i64 @TokenKind.KwVar()

define i64 @Parser.parse_var_decl(ptr %0) !dbg !31 {
entry:
  %self = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %self, align 8, !dbg !30
  %self1 = load i64, ptr %self, align 8, !dbg !37
  %etag = call i64 @TokenKind.KwVar(), !dbg !37
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !37
  %pos = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %pos, align 8, !dbg !37
    #dbg_declare(ptr %pos, !33, !DIExpression(), !38)
  %name = alloca ptr, align 8, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !39
    #dbg_declare(ptr %name, !34, !DIExpression(), !40)
  %self2 = load i64, ptr %self, align 8, !dbg !39
  %etag3 = call i64 @TokenKind.Ident(), !dbg !39
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !39
  %cond = trunc i64 %call4 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !41
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !41
  store i64 %call6, ptr %name, align 8, !dbg !41
  br label %merge, !dbg !41

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !41
  %self8 = load i64, ptr %self, align 8, !dbg !41
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !41
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !41
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !41
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 %concat.i64), !dbg !41
  br label %merge, !dbg !41

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !41
  %type_expr = alloca i64, align 8, !dbg !42
  %etag11 = call i64 @Option.None(), !dbg !42
  store i64 %etag11, ptr %type_expr, align 8, !dbg !42
    #dbg_declare(ptr %type_expr, !35, !DIExpression(), !43)
  %self12 = load i64, ptr %self, align 8, !dbg !42
  %etag13 = call i64 @TokenKind.Colon(), !dbg !42
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !42
  %cond15 = trunc i64 %call14 to i1, !dbg !42
  br i1 %cond15, label %then16, label %else17, !dbg !42

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !42
  %call20 = call i64 @Parser.advance(i64 %self19), !dbg !42
  %self21 = load i64, ptr %self, align 8, !dbg !42
  %call22 = call i64 @Parser.is_type_start_token(i64 %self21), !dbg !42
  %cond23 = trunc i64 %call22 to i1, !dbg !42
  br i1 %cond23, label %then24, label %else25, !dbg !42

else17:                                           ; preds = %merge
  br label %merge18, !dbg !44

merge18:                                          ; preds = %else17, %merge26
  %ifval36 = phi i64 [ %ifval35, %merge26 ], [ 0, %else17 ], !dbg !44
  %value = alloca i64, align 8, !dbg !45
  %etag37 = call i64 @Option.None(), !dbg !45
  store i64 %etag37, ptr %value, align 8, !dbg !45
    #dbg_declare(ptr %value, !36, !DIExpression(), !46)
  %self38 = load i64, ptr %self, align 8, !dbg !45
  %etag39 = call i64 @TokenKind.Assign(), !dbg !45
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !45
  %cond41 = trunc i64 %call40 to i1, !dbg !45
  br i1 %cond41, label %then42, label %else43, !dbg !45

then24:                                           ; preds = %then16
  %tag = call i64 @Option.Some(), !dbg !44
  %self27 = load i64, ptr %self, align 8, !dbg !44
  %call28 = call i64 @Parser.parse_type(i64 %self27), !dbg !44
  %shl = shl i64 %call28, 8, !dbg !44
  %enum = or i64 %shl, %tag, !dbg !44
  store i64 %enum, ptr %type_expr, align 8, !dbg !44
  br label %merge26, !dbg !44

else25:                                           ; preds = %then16
  %self29 = load i64, ptr %self, align 8, !dbg !44
  %self30 = load i64, ptr %self, align 8, !dbg !44
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !44
  %concat32 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !44
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !44
  %call34 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 %concat.i6433), !dbg !44
  br label %merge26, !dbg !44

merge26:                                          ; preds = %else25, %then24
  %ifval35 = phi i64 [ %enum, %then24 ], [ %call34, %else25 ], !dbg !44
  br label %merge18, !dbg !44

then42:                                           ; preds = %merge18
  %self45 = load i64, ptr %self, align 8, !dbg !45
  %call46 = call i64 @Parser.advance(i64 %self45), !dbg !45
  %tag47 = call i64 @Option.Some(), !dbg !47
  %self48 = load i64, ptr %self, align 8, !dbg !47
  %call49 = call i64 @Parser.parse_expr(i64 %self48), !dbg !47
  %shl50 = shl i64 %call49, 8, !dbg !47
  %enum51 = or i64 %shl50, %tag47, !dbg !47
  store i64 %enum51, ptr %value, align 8, !dbg !47
  br label %merge44, !dbg !47

else43:                                           ; preds = %merge18
  br label %merge44, !dbg !47

merge44:                                          ; preds = %else43, %then42
  %ifval52 = phi i64 [ %enum51, %then42 ], [ 0, %else43 ], !dbg !47
  %self53 = load i64, ptr %self, align 8, !dbg !47
  %call54 = call i64 @Parser.expect_newline(i64 %self53), !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 %call, ptr %field, align 8, !dbg !48
  %name55 = load ptr, ptr %name, align 8, !dbg !48
  %v.i64 = ptrtoint ptr %name55 to i64, !dbg !48
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 %v.i64, ptr %field56, align 8, !dbg !48
  %type_expr57 = load i64, ptr %type_expr, align 8, !dbg !48
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !48
  store i64 %type_expr57, ptr %field58, align 8, !dbg !48
  %value59 = load i64, ptr %value, align 8, !dbg !48
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !48
  store i64 %value59, ptr %field60, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  %enum.ptr = call ptr @Stmt.VarDecl(i64 %struct.i64), !dbg !48
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !48
  ret i64 %enum.i64, !dbg !48
}

declare i64 @TokenKind.KwConst()

define i64 @Parser.parse_const_decl(ptr %0) !dbg !49 {
entry:
  %self = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %self, align 8, !dbg !48
  %self1 = load i64, ptr %self, align 8, !dbg !55
  %etag = call i64 @TokenKind.KwConst(), !dbg !55
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !55
  %pos = alloca i64, align 8, !dbg !55
  store i64 %call, ptr %pos, align 8, !dbg !55
    #dbg_declare(ptr %pos, !51, !DIExpression(), !56)
  %name = alloca ptr, align 8, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !57
    #dbg_declare(ptr %name, !52, !DIExpression(), !58)
  %self2 = load i64, ptr %self, align 8, !dbg !57
  %etag3 = call i64 @TokenKind.Ident(), !dbg !57
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !57
  %cond = trunc i64 %call4 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !59
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !59
  store i64 %call6, ptr %name, align 8, !dbg !59
  br label %merge, !dbg !59

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !59
  %self8 = load i64, ptr %self, align 8, !dbg !59
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !59
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !59
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !59
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 %concat.i64), !dbg !59
  br label %merge, !dbg !59

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !59
  %type_expr = alloca i64, align 8, !dbg !60
  %etag11 = call i64 @Option.None(), !dbg !60
  store i64 %etag11, ptr %type_expr, align 8, !dbg !60
    #dbg_declare(ptr %type_expr, !53, !DIExpression(), !61)
  %self12 = load i64, ptr %self, align 8, !dbg !60
  %etag13 = call i64 @TokenKind.Colon(), !dbg !60
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !60
  %cond15 = trunc i64 %call14 to i1, !dbg !60
  br i1 %cond15, label %then16, label %else17, !dbg !60

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !60
  %call20 = call i64 @Parser.advance(i64 %self19), !dbg !60
  %self21 = load i64, ptr %self, align 8, !dbg !60
  %call22 = call i64 @Parser.is_type_start_token(i64 %self21), !dbg !60
  %cond23 = trunc i64 %call22 to i1, !dbg !60
  br i1 %cond23, label %then24, label %else25, !dbg !60

else17:                                           ; preds = %merge
  br label %merge18, !dbg !62

merge18:                                          ; preds = %else17, %merge26
  %ifval36 = phi i64 [ %ifval35, %merge26 ], [ 0, %else17 ], !dbg !62
  %self37 = load i64, ptr %self, align 8, !dbg !62
  %etag38 = call i64 @TokenKind.Assign(), !dbg !62
  %call39 = call i64 @Parser.check(i64 %self37, i64 %etag38), !dbg !62
  %cond40 = trunc i64 %call39 to i1, !dbg !62
  br i1 %cond40, label %then41, label %else42, !dbg !62

then24:                                           ; preds = %then16
  %tag = call i64 @Option.Some(), !dbg !62
  %self27 = load i64, ptr %self, align 8, !dbg !62
  %call28 = call i64 @Parser.parse_type(i64 %self27), !dbg !62
  %shl = shl i64 %call28, 8, !dbg !62
  %enum = or i64 %shl, %tag, !dbg !62
  store i64 %enum, ptr %type_expr, align 8, !dbg !62
  br label %merge26, !dbg !62

else25:                                           ; preds = %then16
  %self29 = load i64, ptr %self, align 8, !dbg !62
  %self30 = load i64, ptr %self, align 8, !dbg !62
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !62
  %concat32 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !62
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !62
  %call34 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 %concat.i6433), !dbg !62
  br label %merge26, !dbg !62

merge26:                                          ; preds = %else25, %then24
  %ifval35 = phi i64 [ %enum, %then24 ], [ %call34, %else25 ], !dbg !62
  br label %merge18, !dbg !62

then41:                                           ; preds = %merge18
  %self44 = load i64, ptr %self, align 8, !dbg !62
  %call45 = call i64 @Parser.advance(i64 %self44), !dbg !62
  br label %merge43, !dbg !62

else42:                                           ; preds = %merge18
  %self46 = load i64, ptr %self, align 8, !dbg !62
  %self47 = load i64, ptr %self, align 8, !dbg !62
  %call48 = call i64 @Parser.cur_pos(i64 %self47), !dbg !62
  %concat49 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !62
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !62
  %call51 = call i64 @Parser.error(i64 %self46, i64 %call48, i64 %concat.i6450), !dbg !62
  br label %merge43, !dbg !62

merge43:                                          ; preds = %else42, %then41
  %ifval52 = phi i64 [ %call45, %then41 ], [ %call51, %else42 ], !dbg !62
  %self53 = load i64, ptr %self, align 8, !dbg !63
  %call54 = call i64 @Parser.parse_expr(i64 %self53), !dbg !63
  %value = alloca i64, align 8, !dbg !63
  store i64 %call54, ptr %value, align 8, !dbg !63
    #dbg_declare(ptr %value, !54, !DIExpression(), !64)
  %self55 = load i64, ptr %self, align 8, !dbg !63
  %call56 = call i64 @Parser.expect_newline(i64 %self55), !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %call, ptr %field, align 8, !dbg !65
  %name57 = load ptr, ptr %name, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %name57 to i64, !dbg !65
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !65
  store i64 %v.i64, ptr %field58, align 8, !dbg !65
  %type_expr59 = load i64, ptr %type_expr, align 8, !dbg !65
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !65
  store i64 %type_expr59, ptr %field60, align 8, !dbg !65
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !65
  store i64 %call54, ptr %field61, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  %enum.ptr = call ptr @Stmt.ConstDecl(i64 %struct.i64), !dbg !65
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !65
  ret i64 %enum.i64, !dbg !65
}

declare i64 @TokenKind.KwFor()

define i64 @Parser.parse_for_stmt(ptr %0) !dbg !66 {
entry:
  %self = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %self, align 8, !dbg !65
  %self1 = load i64, ptr %self, align 8, !dbg !75
  %etag = call i64 @TokenKind.KwFor(), !dbg !75
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !75
  %for_pos = alloca i64, align 8, !dbg !75
  store i64 %call, ptr %for_pos, align 8, !dbg !75
    #dbg_declare(ptr %for_pos, !68, !DIExpression(), !76)
  %self2 = load i64, ptr %self, align 8, !dbg !75
  %etag3 = call i64 @TokenKind.Ident(), !dbg !75
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !75
  %and.l = trunc i64 %call4 to i1, !dbg !75
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !75

and.rhs:                                          ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !75
  %call6 = call i64 @Parser.peek_kind(i64 %self5), !dbg !75
  %etag7 = call i64 @TokenKind.KwIn(), !dbg !75
  %eq = icmp eq i64 %call6, %etag7, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %and.r = trunc i64 %eq.i64 to i1, !dbg !75
  br label %and.merge, !dbg !75

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !75
  %cond = trunc i64 %and to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %and.merge
  %self8 = load i64, ptr %self, align 8, !dbg !77
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !77
  %name_pos = alloca i64, align 8, !dbg !77
  store i64 %call9, ptr %name_pos, align 8, !dbg !77
    #dbg_declare(ptr %name_pos, !69, !DIExpression(), !78)
  %self10 = load i64, ptr %self, align 8, !dbg !79
  %call11 = call i64 @Parser.advance_lexeme(i64 %self10), !dbg !79
  %name = alloca i64, align 8, !dbg !79
  store i64 %call11, ptr %name, align 8, !dbg !79
    #dbg_declare(ptr %name, !70, !DIExpression(), !80)
  %self12 = load i64, ptr %self, align 8, !dbg !79
  %etag13 = call i64 @TokenKind.KwIn(), !dbg !79
  %call14 = call i64 @Parser.expect(i64 %self12, i64 %etag13), !dbg !79
  %self15 = load i64, ptr %self, align 8, !dbg !81
  %call16 = call i64 @Parser.parse_expr(i64 %self15), !dbg !81
  %iter_expr = alloca i64, align 8, !dbg !81
  store i64 %call16, ptr %iter_expr, align 8, !dbg !81
    #dbg_declare(ptr %iter_expr, !71, !DIExpression(), !82)
  %self17 = load i64, ptr %self, align 8, !dbg !83
  %a.ptr = inttoptr i64 %self17 to ptr, !dbg !83
  %call18 = call i64 @Parser.parse_loop_body(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !83
  %body = alloca i64, align 8, !dbg !83
  store i64 %call18, ptr %body, align 8, !dbg !83
    #dbg_declare(ptr %body, !72, !DIExpression(), !84)
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %is.null = icmp eq i64 %call16, 0, !dbg !83
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !83

else:                                             ; preds = %and.merge
  br label %merge, !dbg !85

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !85
  %self57 = load i64, ptr %self, align 8, !dbg !86
  %call58 = call i64 @Parser.parse_expr(i64 %self57), !dbg !86
  %cond59 = alloca i64, align 8, !dbg !86
  store i64 %call58, ptr %cond59, align 8, !dbg !86
    #dbg_declare(ptr %cond59, !73, !DIExpression(), !87)
  %self60 = load i64, ptr %self, align 8, !dbg !88
  %a.ptr61 = inttoptr i64 %self60 to ptr, !dbg !88
  %call62 = call i64 @Parser.parse_loop_body(ptr %a.ptr61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %body63 = alloca i64, align 8, !dbg !88
  store i64 %call62, ptr %body63, align 8, !dbg !88
    #dbg_declare(ptr %body63, !74, !DIExpression(), !89)
  %struct64 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 0, !dbg !90
  store i64 %call, ptr %field65, align 8, !dbg !90
  %etag66 = call i64 @Option.None(), !dbg !90
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 1, !dbg !90
  store i64 %etag66, ptr %field67, align 8, !dbg !90
  %etag68 = call i64 @Option.None(), !dbg !90
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 2, !dbg !90
  store i64 %etag68, ptr %field69, align 8, !dbg !90
  %tag70 = call i64 @Option.Some(), !dbg !90
  %shl71 = shl i64 %call58, 8, !dbg !90
  %enum72 = or i64 %shl71, %tag70, !dbg !90
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 3, !dbg !90
  store i64 %enum72, ptr %field73, align 8, !dbg !90
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 4, !dbg !90
  store i64 %call62, ptr %field74, align 8, !dbg !90
  %struct.i6475 = ptrtoint ptr %struct64 to i64, !dbg !90
  %enum.ptr76 = call ptr @Stmt.For(i64 %struct.i6475), !dbg !90
  %enum.i6477 = ptrtoint ptr %enum.ptr76 to i64, !dbg !90
  ret i64 %enum.i6477, !dbg !90

tag.gep:                                          ; preds = %then
  %subj.ptr = inttoptr i64 %call16 to ptr, !dbg !83
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !83
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !83
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !83
  br label %tag.done, !dbg !83

tag.null:                                         ; preds = %then
  %tag.mask = and i64 %call16, 255, !dbg !83
  br label %tag.done, !dbg !83

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !83
  %ctor.ptr = call ptr @Expr.Range(), !dbg !83
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !83
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !83
  %ctag = zext i8 %ctag.i8 to i64, !dbg !83
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !85
  br label %merge, !dbg !85

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call16 to ptr, !dbg !83
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !83
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !83
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !91
  store i64 %call, ptr %field, align 8, !dbg !91
  %etag19 = call i64 @Option.None(), !dbg !91
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !91
  store i64 %etag19, ptr %field20, align 8, !dbg !91
  %tag21 = call i64 @Option.Some(), !dbg !91
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !91
  store i64 %call11, ptr %field23, align 8, !dbg !91
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !91
  store i64 %call9, ptr %field24, align 8, !dbg !91
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !91
  %fget = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr), !dbg !91
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 2, !dbg !91
  store i64 %fget, ptr %field25, align 8, !dbg !91
  %xm.ptr26 = inttoptr i64 %payload to ptr, !dbg !91
  %fget27 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr26), !dbg !91
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 3, !dbg !91
  store i64 %fget27, ptr %field28, align 8, !dbg !91
  %xm.ptr29 = inttoptr i64 %payload to ptr, !dbg !91
  %fget30 = call i64 @RangeExpr.__field_get_inclusive(ptr %xm.ptr29), !dbg !91
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 4, !dbg !91
  store i64 %fget30, ptr %field31, align 8, !dbg !91
  %struct.i64 = ptrtoint ptr %struct22 to i64, !dbg !91
  %shl = shl i64 %struct.i64, 8, !dbg !91
  %enum = or i64 %shl, %tag21, !dbg !91
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !91
  store i64 %enum, ptr %field32, align 8, !dbg !91
  %etag33 = call i64 @Option.None(), !dbg !91
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !91
  store i64 %etag33, ptr %field34, align 8, !dbg !91
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !91
  store i64 %call18, ptr %field35, align 8, !dbg !91
  %struct.i6436 = ptrtoint ptr %struct to i64, !dbg !91
  %enum.ptr = call ptr @Stmt.For(i64 %struct.i6436), !dbg !91
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !91
  ret i64 %enum.i64, !dbg !91

match.next:                                       ; preds = %tag.done
  br label %match.arm37, !dbg !91

match.arm37:                                      ; preds = %match.next
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !85
  store i64 %call, ptr %field39, align 8, !dbg !85
  %tag40 = call i64 @Option.Some(), !dbg !85
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 0, !dbg !85
  store i64 %call11, ptr %field42, align 8, !dbg !85
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 1, !dbg !85
  store i64 %call9, ptr %field43, align 8, !dbg !85
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 2, !dbg !85
  store i64 %call16, ptr %field44, align 8, !dbg !85
  %struct.i6445 = ptrtoint ptr %struct41 to i64, !dbg !85
  %shl46 = shl i64 %struct.i6445, 8, !dbg !85
  %enum47 = or i64 %shl46, %tag40, !dbg !85
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !85
  store i64 %enum47, ptr %field48, align 8, !dbg !85
  %etag49 = call i64 @Option.None(), !dbg !85
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 2, !dbg !85
  store i64 %etag49, ptr %field50, align 8, !dbg !85
  %etag51 = call i64 @Option.None(), !dbg !85
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 3, !dbg !85
  store i64 %etag51, ptr %field52, align 8, !dbg !85
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 4, !dbg !85
  store i64 %call18, ptr %field53, align 8, !dbg !85
  %struct.i6454 = ptrtoint ptr %struct38 to i64, !dbg !85
  %enum.ptr55 = call ptr @Stmt.For(i64 %struct.i6454), !dbg !85
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !85
  ret i64 %enum.i6456, !dbg !85
}

declare i64 @TokenKind.KwWhile()

define i64 @Parser.parse_while_stmt(ptr %0) !dbg !92 {
entry:
  %self = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %self, align 8, !dbg !90
  %self1 = load i64, ptr %self, align 8, !dbg !97
  %etag = call i64 @TokenKind.KwWhile(), !dbg !97
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !97
  %while_pos = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %while_pos, align 8, !dbg !97
    #dbg_declare(ptr %while_pos, !94, !DIExpression(), !98)
  %self2 = load i64, ptr %self, align 8, !dbg !99
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !99
  %cond = alloca i64, align 8, !dbg !99
  store i64 %call3, ptr %cond, align 8, !dbg !99
    #dbg_declare(ptr %cond, !95, !DIExpression(), !100)
  %self4 = load i64, ptr %self, align 8, !dbg !101
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !101
  %call5 = call i64 @Parser.parse_loop_body(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !101
  %body = alloca i64, align 8, !dbg !101
  store i64 %call5, ptr %body, align 8, !dbg !101
    #dbg_declare(ptr %body, !96, !DIExpression(), !102)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !103
  store i64 %call, ptr %field, align 8, !dbg !103
  %etag6 = call i64 @Option.None(), !dbg !103
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !103
  store i64 %etag6, ptr %field7, align 8, !dbg !103
  %etag8 = call i64 @Option.None(), !dbg !103
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !103
  store i64 %etag8, ptr %field9, align 8, !dbg !103
  %tag = call i64 @Option.Some(), !dbg !103
  %shl = shl i64 %call3, 8, !dbg !103
  %enum = or i64 %shl, %tag, !dbg !103
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !103
  store i64 %enum, ptr %field10, align 8, !dbg !103
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !103
  store i64 %call5, ptr %field11, align 8, !dbg !103
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !103
  %enum.ptr = call ptr @Stmt.For(i64 %struct.i64), !dbg !103
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !103
  ret i64 %enum.i64, !dbg !103
}

declare i64 @TokenKind.KwBreak()

define i64 @Parser.parse_break_stmt(ptr %0) !dbg !104 {
entry:
  %self = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %self, align 8, !dbg !103
  %self1 = load i64, ptr %self, align 8, !dbg !107
  %etag = call i64 @TokenKind.KwBreak(), !dbg !107
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !107
  %pos = alloca i64, align 8, !dbg !107
  store i64 %call, ptr %pos, align 8, !dbg !107
    #dbg_declare(ptr %pos, !106, !DIExpression(), !108)
  %self2 = load i64, ptr %self, align 8, !dbg !107
  %call3 = call i64 @Parser.expect_newline(i64 %self2), !dbg !107
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !109
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !109
  store i64 %call, ptr %field, align 8, !dbg !109
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !109
  %enum.ptr = call ptr @Stmt.Break(i64 %struct.i64), !dbg !109
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !109
  ret i64 %enum.i64, !dbg !109
}

declare i64 @TokenKind.KwContinue()

define i64 @Parser.parse_continue_stmt(ptr %0) !dbg !110 {
entry:
  %self = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %self, align 8, !dbg !109
  %self1 = load i64, ptr %self, align 8, !dbg !113
  %etag = call i64 @TokenKind.KwContinue(), !dbg !113
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !113
  %pos = alloca i64, align 8, !dbg !113
  store i64 %call, ptr %pos, align 8, !dbg !113
    #dbg_declare(ptr %pos, !112, !DIExpression(), !114)
  %self2 = load i64, ptr %self, align 8, !dbg !113
  %call3 = call i64 @Parser.expect_newline(i64 %self2), !dbg !113
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !115
  store i64 %call, ptr %field, align 8, !dbg !115
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !115
  %enum.ptr = call ptr @Stmt.Continue(i64 %struct.i64), !dbg !115
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !115
  ret i64 %enum.i64, !dbg !115
}

declare i64 @TokenKind.KwDefer()

define i64 @Parser.parse_defer_stmt(ptr %0) !dbg !116 {
entry:
  %self = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %self, align 8, !dbg !115
  %self1 = load i64, ptr %self, align 8, !dbg !120
  %etag = call i64 @TokenKind.KwDefer(), !dbg !120
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !120
  %pos = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %pos, align 8, !dbg !120
    #dbg_declare(ptr %pos, !118, !DIExpression(), !121)
  %self2 = load i64, ptr %self, align 8, !dbg !122
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !122
  %call4 = alloca i64, align 8, !dbg !122
  store i64 %call3, ptr %call4, align 8, !dbg !122
    #dbg_declare(ptr %call4, !119, !DIExpression(), !123)
  %self5 = load i64, ptr %self, align 8, !dbg !122
  %call6 = call i64 @Parser.expect_newline(i64 %self5), !dbg !122
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !124
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !124
  store i64 %call, ptr %field, align 8, !dbg !124
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !124
  store i64 %call3, ptr %field7, align 8, !dbg !124
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !124
  %enum.ptr = call ptr @Stmt.Defer(i64 %struct.i64), !dbg !124
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !124
  ret i64 %enum.i64, !dbg !124
}

declare i64 @TokenKind.KwErrdefer()

define i64 @Parser.parse_errdefer_stmt(ptr %0) !dbg !125 {
entry:
  %self = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %self, align 8, !dbg !124
  %self1 = load i64, ptr %self, align 8, !dbg !129
  %etag = call i64 @TokenKind.KwErrdefer(), !dbg !129
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !129
  %pos = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %pos, align 8, !dbg !129
    #dbg_declare(ptr %pos, !127, !DIExpression(), !130)
  %self2 = load i64, ptr %self, align 8, !dbg !131
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !131
  %call4 = alloca i64, align 8, !dbg !131
  store i64 %call3, ptr %call4, align 8, !dbg !131
    #dbg_declare(ptr %call4, !128, !DIExpression(), !132)
  %self5 = load i64, ptr %self, align 8, !dbg !131
  %call6 = call i64 @Parser.expect_newline(i64 %self5), !dbg !131
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !133
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !133
  store i64 %call, ptr %field, align 8, !dbg !133
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !133
  store i64 %call3, ptr %field7, align 8, !dbg !133
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !133
  %enum.ptr = call ptr @Stmt.Errdefer(i64 %struct.i64), !dbg !133
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !133
  ret i64 %enum.i64, !dbg !133
}

declare i64 @TokenKind.KwMatch()

declare i64 @Parser.parse_match_expr(i64)

define i64 @Parser.finish_expr_stmt(ptr %0, i64 %1) !dbg !134 {
entry:
  %self = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %self, align 8, !dbg !135
  %expr = alloca ptr, align 8, !dbg !135
  store i64 %1, ptr %expr, align 8, !dbg !135
  %expr1 = load ptr, ptr %expr, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !135
  %match.res = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  %is.null = icmp eq i64 %v.i64, 0, !dbg !135
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !135

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !135
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !135
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !135
  br label %tag.done, !dbg !135

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !135
  br label %tag.done, !dbg !135

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !135
  %ctor.ptr = call ptr @Expr.If(), !dbg !135
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !135
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !135
  %ctag = zext i8 %ctag.i8 to i64, !dbg !135
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !135
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !135

match.end:                                        ; preds = %match.arm45, %merge41, %merge21, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !135
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !140
  %expr48 = load ptr, ptr %expr, align 8, !dbg !140
  %v.i6449 = ptrtoint ptr %expr48 to i64, !dbg !140
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !140
  store i64 %v.i6449, ptr %field, align 8, !dbg !140
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !140
  %enum.ptr = call ptr @Stmt.Expr(i64 %struct.i64), !dbg !140
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !140
  ret i64 %enum.i64, !dbg !140

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !135
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !135
  %self2 = load i64, ptr %self, align 8, !dbg !135
  %etag = call i64 @TokenKind.Newline(), !dbg !135
  %call = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !135
  %cond = trunc i64 %call to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @Expr.Match(), !dbg !135
  %ctag.ptr7 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !135
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !135
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !135
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !135
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !135

then:                                             ; preds = %match.arm
  %self3 = load i64, ptr %self, align 8, !dbg !135
  %call4 = call i64 @Parser.advance(i64 %self3), !dbg !135
  br label %merge, !dbg !135

else:                                             ; preds = %match.arm
  br label %merge, !dbg !135

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !135
  store i64 %ifval, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr13 = getelementptr inbounds nuw %Expr, ptr %subj.ptr212, i32 0, i32 1, !dbg !135
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !135
  %self15 = load i64, ptr %self, align 8, !dbg !135
  %etag16 = call i64 @TokenKind.Newline(), !dbg !135
  %call17 = call i64 @Parser.check(i64 %self15, i64 %etag16), !dbg !135
  %cond18 = trunc i64 %call17 to i1, !dbg !135
  br i1 %cond18, label %then19, label %else20, !dbg !135

match.next11:                                     ; preds = %match.next
  %ctor.ptr26 = call ptr @Expr.Block(), !dbg !135
  %ctag.ptr27 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr26, i32 0, i32 0, !dbg !135
  %ctag.i828 = load i8, ptr %ctag.ptr27, align 1, !dbg !135
  %ctag29 = zext i8 %ctag.i828 to i64, !dbg !135
  %match.cmp30 = icmp eq i64 %tag, %ctag29, !dbg !135
  br i1 %match.cmp30, label %match.arm25, label %match.next31, !dbg !135

then19:                                           ; preds = %match.arm5
  %self22 = load i64, ptr %self, align 8, !dbg !135
  %call23 = call i64 @Parser.advance(i64 %self22), !dbg !135
  br label %merge21, !dbg !135

else20:                                           ; preds = %match.arm5
  br label %merge21, !dbg !135

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %call23, %then19 ], [ 0, %else20 ], !dbg !135
  store i64 %ifval24, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.arm25:                                      ; preds = %match.next11
  %subj.ptr232 = inttoptr i64 %v.i64 to ptr, !dbg !135
  %pay.ptr33 = getelementptr inbounds nuw %Expr, ptr %subj.ptr232, i32 0, i32 1, !dbg !135
  %payload34 = load i64, ptr %pay.ptr33, align 8, !dbg !135
  %self35 = load i64, ptr %self, align 8, !dbg !135
  %etag36 = call i64 @TokenKind.Newline(), !dbg !135
  %call37 = call i64 @Parser.check(i64 %self35, i64 %etag36), !dbg !135
  %cond38 = trunc i64 %call37 to i1, !dbg !135
  br i1 %cond38, label %then39, label %else40, !dbg !135

match.next31:                                     ; preds = %match.next11
  br label %match.arm45, !dbg !135

then39:                                           ; preds = %match.arm25
  %self42 = load i64, ptr %self, align 8, !dbg !135
  %call43 = call i64 @Parser.advance(i64 %self42), !dbg !135
  br label %merge41, !dbg !135

else40:                                           ; preds = %match.arm25
  br label %merge41, !dbg !135

merge41:                                          ; preds = %else40, %then39
  %ifval44 = phi i64 [ %call43, %then39 ], [ 0, %else40 ], !dbg !135
  store i64 %ifval44, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.arm45:                                      ; preds = %match.next31
  %self46 = load i64, ptr %self, align 8, !dbg !135
  %call47 = call i64 @Parser.expect_newline(i64 %self46), !dbg !135
  store i64 %call47, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135
}

define i64 @Parser.parse_expr_or_assign_stmt(ptr %0) !dbg !141 {
entry:
  %self = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %self, align 8, !dbg !133
  %self1 = load i64, ptr %self, align 8, !dbg !144
  %call = call i64 @Parser.parse_expr(i64 %self1), !dbg !144
  %expr = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %expr, align 8, !dbg !144
    #dbg_declare(ptr %expr, !143, !DIExpression(), !145)
  %self2 = load i64, ptr %self, align 8, !dbg !144
  %etag = call i64 @TokenKind.Assign(), !dbg !144
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !144
  %cond = trunc i64 %call3 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !146
  %etag5 = call i64 @TokenKind.Assign(), !dbg !146
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !146
  %a.ptr6 = inttoptr i64 %call to ptr, !dbg !146
  %a.ptr7 = inttoptr i64 %etag5 to ptr, !dbg !146
  %call8 = call i64 @Parser.finish_assign(ptr %a.ptr, ptr %a.ptr6, ptr %a.ptr7), !dbg !146
  ret i64 %call8, !dbg !146

else:                                             ; preds = %entry
  %self9 = load i64, ptr %self, align 8, !dbg !146
  %etag10 = call i64 @TokenKind.PlusEq(), !dbg !146
  %call11 = call i64 @Parser.check(i64 %self9, i64 %etag10), !dbg !146
  %cond12 = trunc i64 %call11 to i1, !dbg !146
  br i1 %cond12, label %then13, label %else14, !dbg !146

merge:                                            ; preds = %merge15
  %self139 = load i64, ptr %self, align 8, !dbg !147
  %a.ptr140 = inttoptr i64 %self139 to ptr, !dbg !147
  %a.ptr141 = inttoptr i64 %call to ptr, !dbg !147
  %call142 = call i64 @Parser.finish_expr_stmt(ptr %a.ptr140, ptr %a.ptr141), !dbg !147
  ret i64 %call142, !dbg !147

then13:                                           ; preds = %else
  %self16 = load i64, ptr %self, align 8, !dbg !148
  %etag17 = call i64 @TokenKind.PlusEq(), !dbg !148
  %a.ptr18 = inttoptr i64 %self16 to ptr, !dbg !148
  %a.ptr19 = inttoptr i64 %call to ptr, !dbg !148
  %a.ptr20 = inttoptr i64 %etag17 to ptr, !dbg !148
  %call21 = call i64 @Parser.finish_assign(ptr %a.ptr18, ptr %a.ptr19, ptr %a.ptr20), !dbg !148
  ret i64 %call21, !dbg !148

else14:                                           ; preds = %else
  %self22 = load i64, ptr %self, align 8, !dbg !148
  %etag23 = call i64 @TokenKind.MinusEq(), !dbg !148
  %call24 = call i64 @Parser.check(i64 %self22, i64 %etag23), !dbg !148
  %cond25 = trunc i64 %call24 to i1, !dbg !148
  br i1 %cond25, label %then26, label %else27, !dbg !148

merge15:                                          ; preds = %merge28
  br label %merge, !dbg !149

then26:                                           ; preds = %else14
  %self29 = load i64, ptr %self, align 8, !dbg !150
  %etag30 = call i64 @TokenKind.MinusEq(), !dbg !150
  %a.ptr31 = inttoptr i64 %self29 to ptr, !dbg !150
  %a.ptr32 = inttoptr i64 %call to ptr, !dbg !150
  %a.ptr33 = inttoptr i64 %etag30 to ptr, !dbg !150
  %call34 = call i64 @Parser.finish_assign(ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33), !dbg !150
  ret i64 %call34, !dbg !150

else27:                                           ; preds = %else14
  %self35 = load i64, ptr %self, align 8, !dbg !150
  %etag36 = call i64 @TokenKind.StarEq(), !dbg !150
  %call37 = call i64 @Parser.check(i64 %self35, i64 %etag36), !dbg !150
  %cond38 = trunc i64 %call37 to i1, !dbg !150
  br i1 %cond38, label %then39, label %else40, !dbg !150

merge28:                                          ; preds = %merge41
  br label %merge15, !dbg !149

then39:                                           ; preds = %else27
  %self42 = load i64, ptr %self, align 8, !dbg !151
  %etag43 = call i64 @TokenKind.StarEq(), !dbg !151
  %a.ptr44 = inttoptr i64 %self42 to ptr, !dbg !151
  %a.ptr45 = inttoptr i64 %call to ptr, !dbg !151
  %a.ptr46 = inttoptr i64 %etag43 to ptr, !dbg !151
  %call47 = call i64 @Parser.finish_assign(ptr %a.ptr44, ptr %a.ptr45, ptr %a.ptr46), !dbg !151
  ret i64 %call47, !dbg !151

else40:                                           ; preds = %else27
  %self48 = load i64, ptr %self, align 8, !dbg !151
  %etag49 = call i64 @TokenKind.SlashEq(), !dbg !151
  %call50 = call i64 @Parser.check(i64 %self48, i64 %etag49), !dbg !151
  %cond51 = trunc i64 %call50 to i1, !dbg !151
  br i1 %cond51, label %then52, label %else53, !dbg !151

merge41:                                          ; preds = %merge54
  br label %merge28, !dbg !149

then52:                                           ; preds = %else40
  %self55 = load i64, ptr %self, align 8, !dbg !152
  %etag56 = call i64 @TokenKind.SlashEq(), !dbg !152
  %a.ptr57 = inttoptr i64 %self55 to ptr, !dbg !152
  %a.ptr58 = inttoptr i64 %call to ptr, !dbg !152
  %a.ptr59 = inttoptr i64 %etag56 to ptr, !dbg !152
  %call60 = call i64 @Parser.finish_assign(ptr %a.ptr57, ptr %a.ptr58, ptr %a.ptr59), !dbg !152
  ret i64 %call60, !dbg !152

else53:                                           ; preds = %else40
  %self61 = load i64, ptr %self, align 8, !dbg !152
  %etag62 = call i64 @TokenKind.PercentEq(), !dbg !152
  %call63 = call i64 @Parser.check(i64 %self61, i64 %etag62), !dbg !152
  %cond64 = trunc i64 %call63 to i1, !dbg !152
  br i1 %cond64, label %then65, label %else66, !dbg !152

merge54:                                          ; preds = %merge67
  br label %merge41, !dbg !149

then65:                                           ; preds = %else53
  %self68 = load i64, ptr %self, align 8, !dbg !153
  %etag69 = call i64 @TokenKind.PercentEq(), !dbg !153
  %a.ptr70 = inttoptr i64 %self68 to ptr, !dbg !153
  %a.ptr71 = inttoptr i64 %call to ptr, !dbg !153
  %a.ptr72 = inttoptr i64 %etag69 to ptr, !dbg !153
  %call73 = call i64 @Parser.finish_assign(ptr %a.ptr70, ptr %a.ptr71, ptr %a.ptr72), !dbg !153
  ret i64 %call73, !dbg !153

else66:                                           ; preds = %else53
  %self74 = load i64, ptr %self, align 8, !dbg !153
  %etag75 = call i64 @TokenKind.AmpEq(), !dbg !153
  %call76 = call i64 @Parser.check(i64 %self74, i64 %etag75), !dbg !153
  %cond77 = trunc i64 %call76 to i1, !dbg !153
  br i1 %cond77, label %then78, label %else79, !dbg !153

merge67:                                          ; preds = %merge80
  br label %merge54, !dbg !149

then78:                                           ; preds = %else66
  %self81 = load i64, ptr %self, align 8, !dbg !154
  %etag82 = call i64 @TokenKind.AmpEq(), !dbg !154
  %a.ptr83 = inttoptr i64 %self81 to ptr, !dbg !154
  %a.ptr84 = inttoptr i64 %call to ptr, !dbg !154
  %a.ptr85 = inttoptr i64 %etag82 to ptr, !dbg !154
  %call86 = call i64 @Parser.finish_assign(ptr %a.ptr83, ptr %a.ptr84, ptr %a.ptr85), !dbg !154
  ret i64 %call86, !dbg !154

else79:                                           ; preds = %else66
  %self87 = load i64, ptr %self, align 8, !dbg !154
  %etag88 = call i64 @TokenKind.PipeEq(), !dbg !154
  %call89 = call i64 @Parser.check(i64 %self87, i64 %etag88), !dbg !154
  %cond90 = trunc i64 %call89 to i1, !dbg !154
  br i1 %cond90, label %then91, label %else92, !dbg !154

merge80:                                          ; preds = %merge93
  br label %merge67, !dbg !149

then91:                                           ; preds = %else79
  %self94 = load i64, ptr %self, align 8, !dbg !155
  %etag95 = call i64 @TokenKind.PipeEq(), !dbg !155
  %a.ptr96 = inttoptr i64 %self94 to ptr, !dbg !155
  %a.ptr97 = inttoptr i64 %call to ptr, !dbg !155
  %a.ptr98 = inttoptr i64 %etag95 to ptr, !dbg !155
  %call99 = call i64 @Parser.finish_assign(ptr %a.ptr96, ptr %a.ptr97, ptr %a.ptr98), !dbg !155
  ret i64 %call99, !dbg !155

else92:                                           ; preds = %else79
  %self100 = load i64, ptr %self, align 8, !dbg !155
  %etag101 = call i64 @TokenKind.CaretEq(), !dbg !155
  %call102 = call i64 @Parser.check(i64 %self100, i64 %etag101), !dbg !155
  %cond103 = trunc i64 %call102 to i1, !dbg !155
  br i1 %cond103, label %then104, label %else105, !dbg !155

merge93:                                          ; preds = %merge106
  br label %merge80, !dbg !149

then104:                                          ; preds = %else92
  %self107 = load i64, ptr %self, align 8, !dbg !156
  %etag108 = call i64 @TokenKind.CaretEq(), !dbg !156
  %a.ptr109 = inttoptr i64 %self107 to ptr, !dbg !156
  %a.ptr110 = inttoptr i64 %call to ptr, !dbg !156
  %a.ptr111 = inttoptr i64 %etag108 to ptr, !dbg !156
  %call112 = call i64 @Parser.finish_assign(ptr %a.ptr109, ptr %a.ptr110, ptr %a.ptr111), !dbg !156
  ret i64 %call112, !dbg !156

else105:                                          ; preds = %else92
  %self113 = load i64, ptr %self, align 8, !dbg !156
  %etag114 = call i64 @TokenKind.ShlEq(), !dbg !156
  %call115 = call i64 @Parser.check(i64 %self113, i64 %etag114), !dbg !156
  %cond116 = trunc i64 %call115 to i1, !dbg !156
  br i1 %cond116, label %then117, label %else118, !dbg !156

merge106:                                         ; preds = %merge119
  br label %merge93, !dbg !149

then117:                                          ; preds = %else105
  %self120 = load i64, ptr %self, align 8, !dbg !157
  %etag121 = call i64 @TokenKind.ShlEq(), !dbg !157
  %a.ptr122 = inttoptr i64 %self120 to ptr, !dbg !157
  %a.ptr123 = inttoptr i64 %call to ptr, !dbg !157
  %a.ptr124 = inttoptr i64 %etag121 to ptr, !dbg !157
  %call125 = call i64 @Parser.finish_assign(ptr %a.ptr122, ptr %a.ptr123, ptr %a.ptr124), !dbg !157
  ret i64 %call125, !dbg !157

else118:                                          ; preds = %else105
  %self126 = load i64, ptr %self, align 8, !dbg !157
  %etag127 = call i64 @TokenKind.ShrEq(), !dbg !157
  %call128 = call i64 @Parser.check(i64 %self126, i64 %etag127), !dbg !157
  %cond129 = trunc i64 %call128 to i1, !dbg !157
  br i1 %cond129, label %then130, label %else131, !dbg !157

merge119:                                         ; preds = %merge132
  br label %merge106, !dbg !149

then130:                                          ; preds = %else118
  %self133 = load i64, ptr %self, align 8, !dbg !149
  %etag134 = call i64 @TokenKind.ShrEq(), !dbg !149
  %a.ptr135 = inttoptr i64 %self133 to ptr, !dbg !149
  %a.ptr136 = inttoptr i64 %call to ptr, !dbg !149
  %a.ptr137 = inttoptr i64 %etag134 to ptr, !dbg !149
  %call138 = call i64 @Parser.finish_assign(ptr %a.ptr135, ptr %a.ptr136, ptr %a.ptr137), !dbg !149
  ret i64 %call138, !dbg !149

else131:                                          ; preds = %else118
  br label %merge132, !dbg !149

merge132:                                         ; preds = %else131
  br label %merge119, !dbg !149
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Option.None()

declare i64 @TokenKind.Newline()

declare i64 @TokenKind.RBrace()

declare i64 @TokenKind.EOF()

declare i64 @Option.Some()

declare i64 @Parser.parse_expr(i64)

declare i64 @Parser.expect_newline(i64)

declare i64 @Stmt.Return(i64)

declare noalias ptr @malloc(i32)

declare i64 @TokenKind.Ident()

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @TokenKind.Colon()

declare i64 @Parser.advance(i64)

declare i64 @Parser.is_type_start_token(i64)

declare i64 @Parser.parse_type(i64)

declare i64 @TokenKind.Assign()

declare i64 @Stmt.VarDecl(i64)

declare i64 @Stmt.ConstDecl(i64)

declare i64 @Parser.peek_kind(i64)

declare i64 @TokenKind.KwIn()

declare i64 @Parser.expect(i64, i64)

define i64 @Parser.parse_loop_body(ptr %0, ptr %1) !dbg !158 {
entry:
  %self = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %self, align 8, !dbg !140
  %loop_name = alloca ptr, align 8, !dbg !140
  store ptr %1, ptr %loop_name, align 8, !dbg !140
  %self1 = load i64, ptr %self, align 8, !dbg !140
  %call = call i64 @Parser.skip_newlines(i64 %self1), !dbg !140
  %self2 = load i64, ptr %self, align 8, !dbg !140
  %etag = call i64 @TokenKind.LBrace(), !dbg !140
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !140
  %cond = trunc i64 %call3 to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !161
  %call5 = call i64 @Parser.parse_block(i64 %self4), !dbg !161
  ret i64 %call5, !dbg !161

else:                                             ; preds = %entry
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %self6 = load i64, ptr %self, align 8, !dbg !162
  %call7 = call i64 @Parser.cur_pos(i64 %self6), !dbg !162
  %pos = alloca i64, align 8, !dbg !162
  store i64 %call7, ptr %pos, align 8, !dbg !162
    #dbg_declare(ptr %pos, !160, !DIExpression(), !163)
  %self8 = load i64, ptr %self, align 8, !dbg !162
  %loop_name9 = load ptr, ptr %loop_name, align 8, !dbg !162
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %loop_name9), !dbg !162
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !162
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !162
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !162
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !162
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !162
  %call14 = call i64 @Parser.error(i64 %self8, i64 %call7, i64 %concat.i6413), !dbg !162
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !164
  %call15 = call i64 @List.new(), !dbg !164
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !164
  store i64 %call15, ptr %field, align 8, !dbg !164
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !164
  store i64 %call7, ptr %field16, align 8, !dbg !164
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !164
  store i64 %call7, ptr %field17, align 8, !dbg !164
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !164
  ret i64 %struct.i64, !dbg !164
}

declare i64 @Expr.Range()

declare i64 @Stmt.For(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @RangeExpr.__field_get_inclusive(i64)

declare i64 @Stmt.Break(i64)

declare i64 @Stmt.Continue(i64)

declare i64 @Stmt.Defer(i64)

declare i64 @Stmt.Errdefer(i64)

define i64 @Parser.finish_assign(ptr %0, i64 %1, i64 %2) !dbg !136 {
entry:
  %self = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %self, align 8, !dbg !147
  %target = alloca ptr, align 8, !dbg !147
  store i64 %1, ptr %target, align 8, !dbg !147
  %op = alloca i64, align 8, !dbg !147
  store i64 %2, ptr %op, align 8, !dbg !147
  %self1 = load i64, ptr %self, align 8, !dbg !165
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !165
  %op_pos = alloca i64, align 8, !dbg !165
  store i64 %call, ptr %op_pos, align 8, !dbg !165
    #dbg_declare(ptr %op_pos, !138, !DIExpression(), !166)
  %self2 = load i64, ptr %self, align 8, !dbg !167
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !167
  %value = alloca i64, align 8, !dbg !167
  store i64 %call3, ptr %value, align 8, !dbg !167
    #dbg_declare(ptr %value, !139, !DIExpression(), !168)
  %self4 = load i64, ptr %self, align 8, !dbg !167
  %call5 = call i64 @Parser.expect_newline(i64 %self4), !dbg !167
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !135
  %target6 = load ptr, ptr %target, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %target6 to i64, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !135
  store i64 %v.i64, ptr %field, align 8, !dbg !135
  %op7 = load i64, ptr %op, align 8, !dbg !135
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !135
  store i64 %op7, ptr %field8, align 8, !dbg !135
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !135
  store i64 %call, ptr %field9, align 8, !dbg !135
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !135
  store i64 %call3, ptr %field10, align 8, !dbg !135
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !135
  %enum.ptr = call ptr @Stmt.Assign(i64 %struct.i64), !dbg !135
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !135
  ret i64 %enum.i64, !dbg !135
}

declare i64 @TokenKind.PlusEq()

declare i64 @TokenKind.MinusEq()

declare i64 @TokenKind.StarEq()

declare i64 @TokenKind.SlashEq()

declare i64 @TokenKind.PercentEq()

declare i64 @TokenKind.AmpEq()

declare i64 @TokenKind.PipeEq()

declare i64 @TokenKind.CaretEq()

declare i64 @TokenKind.ShlEq()

declare i64 @TokenKind.ShrEq()

declare i64 @Parser.advance_pos(i64)

declare i64 @Stmt.Assign(i64)

declare i64 @Expr.If()

declare i64 @Expr.Match()

declare i64 @Expr.Block()

declare i64 @Stmt.Expr(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @TokenKind.LBrace()

declare i64 @Parser.parse_block(i64)

declare i64 @List.new()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/stmt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_stmt", linkageName: "Parser.parse_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "expr", scope: !2, file: !1, line: 34, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 16, column: 13, scope: !2)
!9 = !DILocation(line: 37, column: 9, scope: !2)
!10 = !DILocation(line: 18, column: 13, scope: !2)
!11 = !DILocation(line: 35, column: 13, scope: !2)
!12 = !DILocation(line: 20, column: 13, scope: !2)
!13 = !DILocation(line: 22, column: 13, scope: !2)
!14 = !DILocation(line: 24, column: 13, scope: !2)
!15 = !DILocation(line: 26, column: 13, scope: !2)
!16 = !DILocation(line: 28, column: 13, scope: !2)
!17 = !DILocation(line: 30, column: 13, scope: !2)
!18 = !DILocation(line: 32, column: 13, scope: !2)
!19 = !DILocation(line: 34, column: 13, scope: !2)
!20 = !DILocation(line: 34, scope: !2)
!21 = distinct !DISubprogram(name: "Parser.parse_return_stmt", linkageName: "Parser.parse_return_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "pos", scope: !21, file: !1, line: 41, type: !7)
!24 = !DILocalVariable(name: "value", scope: !21, file: !1, line: 42, type: !7)
!25 = !DILocation(line: 41, column: 9, scope: !21)
!26 = !DILocation(line: 41, scope: !21)
!27 = !DILocation(line: 42, column: 9, scope: !21)
!28 = !DILocation(line: 42, scope: !21)
!29 = !DILocation(line: 44, column: 19, scope: !21)
!30 = !DILocation(line: 47, column: 9, scope: !21)
!31 = distinct !DISubprogram(name: "Parser.parse_var_decl", linkageName: "Parser.parse_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34, !35, !36}
!33 = !DILocalVariable(name: "pos", scope: !31, file: !1, line: 51, type: !7)
!34 = !DILocalVariable(name: "name", scope: !31, file: !1, line: 52, type: !7)
!35 = !DILocalVariable(name: "type_expr", scope: !31, file: !1, line: 59, type: !7)
!36 = !DILocalVariable(name: "value", scope: !31, file: !1, line: 69, type: !7)
!37 = !DILocation(line: 51, column: 9, scope: !31)
!38 = !DILocation(line: 51, scope: !31)
!39 = !DILocation(line: 52, column: 9, scope: !31)
!40 = !DILocation(line: 52, scope: !31)
!41 = !DILocation(line: 54, column: 18, scope: !31)
!42 = !DILocation(line: 59, column: 9, scope: !31)
!43 = !DILocation(line: 59, scope: !31)
!44 = !DILocation(line: 63, column: 27, scope: !31)
!45 = !DILocation(line: 69, column: 9, scope: !31)
!46 = !DILocation(line: 69, scope: !31)
!47 = !DILocation(line: 72, column: 19, scope: !31)
!48 = !DILocation(line: 76, column: 9, scope: !31)
!49 = distinct !DISubprogram(name: "Parser.parse_const_decl", linkageName: "Parser.parse_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54}
!51 = !DILocalVariable(name: "pos", scope: !49, file: !1, line: 85, type: !7)
!52 = !DILocalVariable(name: "name", scope: !49, file: !1, line: 86, type: !7)
!53 = !DILocalVariable(name: "type_expr", scope: !49, file: !1, line: 93, type: !7)
!54 = !DILocalVariable(name: "value", scope: !49, file: !1, line: 108, type: !7)
!55 = !DILocation(line: 85, column: 9, scope: !49)
!56 = !DILocation(line: 85, scope: !49)
!57 = !DILocation(line: 86, column: 9, scope: !49)
!58 = !DILocation(line: 86, scope: !49)
!59 = !DILocation(line: 88, column: 18, scope: !49)
!60 = !DILocation(line: 93, column: 9, scope: !49)
!61 = !DILocation(line: 93, scope: !49)
!62 = !DILocation(line: 97, column: 27, scope: !49)
!63 = !DILocation(line: 108, column: 9, scope: !49)
!64 = !DILocation(line: 108, scope: !49)
!65 = !DILocation(line: 110, column: 9, scope: !49)
!66 = distinct !DISubprogram(name: "Parser.parse_for_stmt", linkageName: "Parser.parse_for_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70, !71, !72, !73, !74}
!68 = !DILocalVariable(name: "for_pos", scope: !66, file: !1, line: 119, type: !7)
!69 = !DILocalVariable(name: "name_pos", scope: !66, file: !1, line: 122, type: !7)
!70 = !DILocalVariable(name: "name", scope: !66, file: !1, line: 123, type: !7)
!71 = !DILocalVariable(name: "iter_expr", scope: !66, file: !1, line: 125, type: !7)
!72 = !DILocalVariable(name: "body", scope: !66, file: !1, line: 126, type: !7)
!73 = !DILocalVariable(name: "cond", scope: !66, file: !1, line: 160, type: !7)
!74 = !DILocalVariable(name: "body", scope: !66, file: !1, line: 161, type: !7)
!75 = !DILocation(line: 119, column: 9, scope: !66)
!76 = !DILocation(line: 119, scope: !66)
!77 = !DILocation(line: 122, column: 13, scope: !66)
!78 = !DILocation(line: 122, scope: !66)
!79 = !DILocation(line: 123, column: 13, scope: !66)
!80 = !DILocation(line: 123, scope: !66)
!81 = !DILocation(line: 125, column: 13, scope: !66)
!82 = !DILocation(line: 125, scope: !66)
!83 = !DILocation(line: 126, column: 13, scope: !66)
!84 = !DILocation(line: 126, scope: !66)
!85 = !DILocation(line: 145, column: 21, scope: !66)
!86 = !DILocation(line: 160, column: 9, scope: !66)
!87 = !DILocation(line: 160, scope: !66)
!88 = !DILocation(line: 161, column: 9, scope: !66)
!89 = !DILocation(line: 161, scope: !66)
!90 = !DILocation(line: 162, column: 9, scope: !66)
!91 = !DILocation(line: 130, column: 21, scope: !66)
!92 = distinct !DISubprogram(name: "Parser.parse_while_stmt", linkageName: "Parser.parse_while_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96}
!94 = !DILocalVariable(name: "while_pos", scope: !92, file: !1, line: 172, type: !7)
!95 = !DILocalVariable(name: "cond", scope: !92, file: !1, line: 173, type: !7)
!96 = !DILocalVariable(name: "body", scope: !92, file: !1, line: 174, type: !7)
!97 = !DILocation(line: 172, column: 9, scope: !92)
!98 = !DILocation(line: 172, scope: !92)
!99 = !DILocation(line: 173, column: 9, scope: !92)
!100 = !DILocation(line: 173, scope: !92)
!101 = !DILocation(line: 174, column: 9, scope: !92)
!102 = !DILocation(line: 174, scope: !92)
!103 = !DILocation(line: 175, column: 9, scope: !92)
!104 = distinct !DISubprogram(name: "Parser.parse_break_stmt", linkageName: "Parser.parse_break_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106}
!106 = !DILocalVariable(name: "pos", scope: !104, file: !1, line: 185, type: !7)
!107 = !DILocation(line: 185, column: 9, scope: !104)
!108 = !DILocation(line: 185, scope: !104)
!109 = !DILocation(line: 187, column: 9, scope: !104)
!110 = distinct !DISubprogram(name: "Parser.parse_continue_stmt", linkageName: "Parser.parse_continue_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112}
!112 = !DILocalVariable(name: "pos", scope: !110, file: !1, line: 191, type: !7)
!113 = !DILocation(line: 191, column: 9, scope: !110)
!114 = !DILocation(line: 191, scope: !110)
!115 = !DILocation(line: 193, column: 9, scope: !110)
!116 = distinct !DISubprogram(name: "Parser.parse_defer_stmt", linkageName: "Parser.parse_defer_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119}
!118 = !DILocalVariable(name: "pos", scope: !116, file: !1, line: 197, type: !7)
!119 = !DILocalVariable(name: "call", scope: !116, file: !1, line: 198, type: !7)
!120 = !DILocation(line: 197, column: 9, scope: !116)
!121 = !DILocation(line: 197, scope: !116)
!122 = !DILocation(line: 198, column: 9, scope: !116)
!123 = !DILocation(line: 198, scope: !116)
!124 = !DILocation(line: 200, column: 9, scope: !116)
!125 = distinct !DISubprogram(name: "Parser.parse_errdefer_stmt", linkageName: "Parser.parse_errdefer_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128}
!127 = !DILocalVariable(name: "pos", scope: !125, file: !1, line: 204, type: !7)
!128 = !DILocalVariable(name: "call", scope: !125, file: !1, line: 205, type: !7)
!129 = !DILocation(line: 204, column: 9, scope: !125)
!130 = !DILocation(line: 204, scope: !125)
!131 = !DILocation(line: 205, column: 9, scope: !125)
!132 = !DILocation(line: 205, scope: !125)
!133 = !DILocation(line: 207, column: 9, scope: !125)
!134 = distinct !DISubprogram(name: "Parser.finish_expr_stmt", linkageName: "Parser.finish_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 242, column: 9, scope: !136)
!136 = distinct !DISubprogram(name: "Parser.finish_assign", linkageName: "Parser.finish_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !137)
!137 = !{!138, !139}
!138 = !DILocalVariable(name: "op_pos", scope: !136, file: !1, line: 239, type: !7)
!139 = !DILocalVariable(name: "value", scope: !136, file: !1, line: 240, type: !7)
!140 = !DILocation(line: 271, column: 9, scope: !134)
!141 = distinct !DISubprogram(name: "Parser.parse_expr_or_assign_stmt", linkageName: "Parser.parse_expr_or_assign_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143}
!143 = !DILocalVariable(name: "expr", scope: !141, file: !1, line: 211, type: !7)
!144 = !DILocation(line: 211, column: 9, scope: !141)
!145 = !DILocation(line: 211, scope: !141)
!146 = !DILocation(line: 213, column: 13, scope: !141)
!147 = !DILocation(line: 235, column: 9, scope: !141)
!148 = !DILocation(line: 215, column: 13, scope: !141)
!149 = !DILocation(line: 233, column: 13, scope: !141)
!150 = !DILocation(line: 217, column: 13, scope: !141)
!151 = !DILocation(line: 219, column: 13, scope: !141)
!152 = !DILocation(line: 221, column: 13, scope: !141)
!153 = !DILocation(line: 223, column: 13, scope: !141)
!154 = !DILocation(line: 225, column: 13, scope: !141)
!155 = !DILocation(line: 227, column: 13, scope: !141)
!156 = !DILocation(line: 229, column: 13, scope: !141)
!157 = !DILocation(line: 231, column: 13, scope: !141)
!158 = distinct !DISubprogram(name: "Parser.parse_loop_body", linkageName: "Parser.parse_loop_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160}
!160 = !DILocalVariable(name: "pos", scope: !158, file: !1, line: 279, type: !7)
!161 = !DILocation(line: 277, column: 13, scope: !158)
!162 = !DILocation(line: 279, column: 9, scope: !158)
!163 = !DILocation(line: 279, scope: !158)
!164 = !DILocation(line: 281, column: 9, scope: !158)
!165 = !DILocation(line: 239, column: 9, scope: !136)
!166 = !DILocation(line: 239, scope: !136)
!167 = !DILocation(line: 240, column: 9, scope: !136)
!168 = !DILocation(line: 240, scope: !136)
