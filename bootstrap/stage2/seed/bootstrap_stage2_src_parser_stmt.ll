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
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"' after asm\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"expected variable or literal after '<-' in asm input\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.30 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"expected '<-' after in(class) in asm block\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.32 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"volatile\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"out\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"inout\00" }>
@.vstr.35 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"clobber\00" }>
@.vstr.36 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"clobbers\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.38 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"unexpected asm directive\00" }>
@.vstr.39 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"expected instruction string or directive in asm block\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.44 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"__vela_asm\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"reg\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"reg\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"gpr\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.50 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"reg\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"=r\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"gpr\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"=r\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @vela_asm_join(ptr, ptr)

declare ptr @vela_asm_wrap_brace(ptr, ptr)

declare ptr @vela_asm_comma_join(ptr, ptr)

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
  %etag107 = call i64 @TokenKind.Ident(), !dbg !9
  %call108 = call i64 @Parser.check(i64 %self106, i64 %etag107), !dbg !9
  %cond109 = trunc i64 %call108 to i1, !dbg !9
  br i1 %cond109, label %then110, label %else111, !dbg !9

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
  br label %merge, !dbg !9

then19:                                           ; preds = %else9
  %self22 = load i64, ptr %self, align 8, !dbg !11
  %a.ptr23 = inttoptr i64 %self22 to ptr, !dbg !11
  %call24 = call i64 @Parser.parse_const_decl(ptr %a.ptr23), !dbg !11
  %ret.ptr25 = inttoptr i64 %call24 to ptr, !dbg !11
  ret ptr %ret.ptr25, !dbg !11

else20:                                           ; preds = %else9
  %self26 = load i64, ptr %self, align 8, !dbg !11
  %etag27 = call i64 @TokenKind.KwFor(), !dbg !11
  %call28 = call i64 @Parser.check(i64 %self26, i64 %etag27), !dbg !11
  %cond29 = trunc i64 %call28 to i1, !dbg !11
  br i1 %cond29, label %then30, label %else31, !dbg !11

merge21:                                          ; preds = %merge32
  br label %merge10, !dbg !9

then30:                                           ; preds = %else20
  %self33 = load i64, ptr %self, align 8, !dbg !12
  %a.ptr34 = inttoptr i64 %self33 to ptr, !dbg !12
  %call35 = call i64 @Parser.parse_for_stmt(ptr %a.ptr34), !dbg !12
  %ret.ptr36 = inttoptr i64 %call35 to ptr, !dbg !12
  ret ptr %ret.ptr36, !dbg !12

else31:                                           ; preds = %else20
  %self37 = load i64, ptr %self, align 8, !dbg !12
  %etag38 = call i64 @TokenKind.KwWhile(), !dbg !12
  %call39 = call i64 @Parser.check(i64 %self37, i64 %etag38), !dbg !12
  %cond40 = trunc i64 %call39 to i1, !dbg !12
  br i1 %cond40, label %then41, label %else42, !dbg !12

merge32:                                          ; preds = %merge43
  br label %merge21, !dbg !9

then41:                                           ; preds = %else31
  %self44 = load i64, ptr %self, align 8, !dbg !13
  %a.ptr45 = inttoptr i64 %self44 to ptr, !dbg !13
  %call46 = call i64 @Parser.parse_while_stmt(ptr %a.ptr45), !dbg !13
  %ret.ptr47 = inttoptr i64 %call46 to ptr, !dbg !13
  ret ptr %ret.ptr47, !dbg !13

else42:                                           ; preds = %else31
  %self48 = load i64, ptr %self, align 8, !dbg !13
  %etag49 = call i64 @TokenKind.KwBreak(), !dbg !13
  %call50 = call i64 @Parser.check(i64 %self48, i64 %etag49), !dbg !13
  %cond51 = trunc i64 %call50 to i1, !dbg !13
  br i1 %cond51, label %then52, label %else53, !dbg !13

merge43:                                          ; preds = %merge54
  br label %merge32, !dbg !9

then52:                                           ; preds = %else42
  %self55 = load i64, ptr %self, align 8, !dbg !14
  %a.ptr56 = inttoptr i64 %self55 to ptr, !dbg !14
  %call57 = call i64 @Parser.parse_break_stmt(ptr %a.ptr56), !dbg !14
  %ret.ptr58 = inttoptr i64 %call57 to ptr, !dbg !14
  ret ptr %ret.ptr58, !dbg !14

else53:                                           ; preds = %else42
  %self59 = load i64, ptr %self, align 8, !dbg !14
  %etag60 = call i64 @TokenKind.KwContinue(), !dbg !14
  %call61 = call i64 @Parser.check(i64 %self59, i64 %etag60), !dbg !14
  %cond62 = trunc i64 %call61 to i1, !dbg !14
  br i1 %cond62, label %then63, label %else64, !dbg !14

merge54:                                          ; preds = %merge65
  br label %merge43, !dbg !9

then63:                                           ; preds = %else53
  %self66 = load i64, ptr %self, align 8, !dbg !15
  %a.ptr67 = inttoptr i64 %self66 to ptr, !dbg !15
  %call68 = call i64 @Parser.parse_continue_stmt(ptr %a.ptr67), !dbg !15
  %ret.ptr69 = inttoptr i64 %call68 to ptr, !dbg !15
  ret ptr %ret.ptr69, !dbg !15

else64:                                           ; preds = %else53
  %self70 = load i64, ptr %self, align 8, !dbg !15
  %etag71 = call i64 @TokenKind.KwDefer(), !dbg !15
  %call72 = call i64 @Parser.check(i64 %self70, i64 %etag71), !dbg !15
  %cond73 = trunc i64 %call72 to i1, !dbg !15
  br i1 %cond73, label %then74, label %else75, !dbg !15

merge65:                                          ; preds = %merge76
  br label %merge54, !dbg !9

then74:                                           ; preds = %else64
  %self77 = load i64, ptr %self, align 8, !dbg !16
  %a.ptr78 = inttoptr i64 %self77 to ptr, !dbg !16
  %call79 = call i64 @Parser.parse_defer_stmt(ptr %a.ptr78), !dbg !16
  %ret.ptr80 = inttoptr i64 %call79 to ptr, !dbg !16
  ret ptr %ret.ptr80, !dbg !16

else75:                                           ; preds = %else64
  %self81 = load i64, ptr %self, align 8, !dbg !16
  %etag82 = call i64 @TokenKind.KwErrdefer(), !dbg !16
  %call83 = call i64 @Parser.check(i64 %self81, i64 %etag82), !dbg !16
  %cond84 = trunc i64 %call83 to i1, !dbg !16
  br i1 %cond84, label %then85, label %else86, !dbg !16

merge76:                                          ; preds = %merge87
  br label %merge65, !dbg !9

then85:                                           ; preds = %else75
  %self88 = load i64, ptr %self, align 8, !dbg !17
  %a.ptr89 = inttoptr i64 %self88 to ptr, !dbg !17
  %call90 = call i64 @Parser.parse_errdefer_stmt(ptr %a.ptr89), !dbg !17
  %ret.ptr91 = inttoptr i64 %call90 to ptr, !dbg !17
  ret ptr %ret.ptr91, !dbg !17

else86:                                           ; preds = %else75
  %self92 = load i64, ptr %self, align 8, !dbg !17
  %etag93 = call i64 @TokenKind.KwMatch(), !dbg !17
  %call94 = call i64 @Parser.check(i64 %self92, i64 %etag93), !dbg !17
  %cond95 = trunc i64 %call94 to i1, !dbg !17
  br i1 %cond95, label %then96, label %else97, !dbg !17

merge87:                                          ; preds = %merge98
  br label %merge76, !dbg !9

then96:                                           ; preds = %else86
  %self99 = load i64, ptr %self, align 8, !dbg !18
  %call100 = call i64 @Parser.parse_match_expr(i64 %self99), !dbg !18
  %expr = alloca i64, align 8, !dbg !18
  store i64 %call100, ptr %expr, align 8, !dbg !18
    #dbg_declare(ptr %expr, !6, !DIExpression(), !19)
  %self101 = load i64, ptr %self, align 8, !dbg !9
  %a.ptr102 = inttoptr i64 %self101 to ptr, !dbg !9
  %a.ptr103 = inttoptr i64 %call100 to ptr, !dbg !9
  %call104 = call i64 @Parser.finish_expr_stmt(ptr %a.ptr102, ptr %a.ptr103), !dbg !9
  %ret.ptr105 = inttoptr i64 %call104 to ptr, !dbg !9
  ret ptr %ret.ptr105, !dbg !9

else97:                                           ; preds = %else86
  br label %merge98, !dbg !9

merge98:                                          ; preds = %else97
  br label %merge87, !dbg !9

then110:                                          ; preds = %merge
  %self113 = load i64, ptr %self, align 8, !dbg !9
  %a.ptr114 = inttoptr i64 %self113 to ptr, !dbg !9
  %call115 = call i1 @Parser.is_asm_start(ptr %a.ptr114), !dbg !9
  %p.nat = zext i1 %call115 to i64, !dbg !9
  %cond116 = trunc i64 %p.nat to i1, !dbg !9
  br i1 %cond116, label %then117, label %else118, !dbg !9

else111:                                          ; preds = %merge
  br label %merge112, !dbg !20

merge112:                                         ; preds = %else111, %merge119
  %ifval = phi i64 [ 0, %merge119 ], [ 0, %else111 ], !dbg !20
  %self124 = load i64, ptr %self, align 8, !dbg !21
  %a.ptr125 = inttoptr i64 %self124 to ptr, !dbg !21
  %call126 = call i64 @Parser.parse_expr_or_assign_stmt(ptr %a.ptr125), !dbg !21
  %ret.ptr127 = inttoptr i64 %call126 to ptr, !dbg !21
  ret ptr %ret.ptr127, !dbg !21

then117:                                          ; preds = %then110
  %self120 = load i64, ptr %self, align 8, !dbg !20
  %a.ptr121 = inttoptr i64 %self120 to ptr, !dbg !20
  %call122 = call i64 @Parser.parse_asm_stmt(ptr %a.ptr121), !dbg !20
  %ret.ptr123 = inttoptr i64 %call122 to ptr, !dbg !20
  ret ptr %ret.ptr123, !dbg !20

else118:                                          ; preds = %then110
  br label %merge119, !dbg !20

merge119:                                         ; preds = %else118
  br label %merge112, !dbg !20
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.KwReturn()

define i64 @Parser.parse_return_stmt(ptr %0) !dbg !22 {
entry:
  %self = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %self, align 8, !dbg !21
  %self1 = load i64, ptr %self, align 8, !dbg !26
  %etag = call i64 @TokenKind.KwReturn(), !dbg !26
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !26
  %pos = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %pos, align 8, !dbg !26
    #dbg_declare(ptr %pos, !24, !DIExpression(), !27)
  %value = alloca i64, align 8, !dbg !28
  %etag2 = call i64 @Option.None(), !dbg !28
  store i64 %etag2, ptr %value, align 8, !dbg !28
    #dbg_declare(ptr %value, !25, !DIExpression(), !29)
  %self3 = load i64, ptr %self, align 8, !dbg !28
  %etag4 = call i64 @TokenKind.Newline(), !dbg !28
  %call5 = call i64 @Parser.check(i64 %self3, i64 %etag4), !dbg !28
  %not.cmp = icmp eq i64 %call5, 0, !dbg !28
  %not = zext i1 %not.cmp to i64, !dbg !28
  %and.l = trunc i64 %not to i1, !dbg !28
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !28

and.rhs:                                          ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !28
  %etag7 = call i64 @TokenKind.RBrace(), !dbg !28
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !28
  %not.cmp9 = icmp eq i64 %call8, 0, !dbg !28
  %not10 = zext i1 %not.cmp9 to i64, !dbg !28
  %and.r = trunc i64 %not10 to i1, !dbg !28
  br label %and.merge, !dbg !28

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %not10, %and.rhs ], !dbg !28
  %and.l11 = trunc i64 %and to i1, !dbg !28
  br i1 %and.l11, label %and.rhs12, label %and.merge13, !dbg !28

and.rhs12:                                        ; preds = %and.merge
  %self14 = load i64, ptr %self, align 8, !dbg !28
  %etag15 = call i64 @TokenKind.EOF(), !dbg !28
  %call16 = call i64 @Parser.check(i64 %self14, i64 %etag15), !dbg !28
  %not.cmp17 = icmp eq i64 %call16, 0, !dbg !28
  %not18 = zext i1 %not.cmp17 to i64, !dbg !28
  %and.r19 = trunc i64 %not18 to i1, !dbg !28
  br label %and.merge13, !dbg !28

and.merge13:                                      ; preds = %and.rhs12, %and.merge
  %and20 = phi i64 [ 0, %and.merge ], [ %not18, %and.rhs12 ], !dbg !28
  %cond = trunc i64 %and20 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %and.merge13
  %tag = call i64 @Option.Some(), !dbg !30
  %self21 = load i64, ptr %self, align 8, !dbg !30
  %call22 = call i64 @Parser.parse_expr(i64 %self21), !dbg !30
  %shl = shl i64 %call22, 8, !dbg !30
  %enum = or i64 %shl, %tag, !dbg !30
  store i64 %enum, ptr %value, align 8, !dbg !30
  br label %merge, !dbg !30

else:                                             ; preds = %and.merge13
  br label %merge, !dbg !30

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %enum, %then ], [ 0, %else ], !dbg !30
  %self23 = load i64, ptr %self, align 8, !dbg !30
  %call24 = call i64 @Parser.expect_newline(i64 %self23), !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 %call, ptr %field, align 8, !dbg !31
  %value25 = load i64, ptr %value, align 8, !dbg !31
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !31
  store i64 %value25, ptr %field26, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  %enum.ptr = call ptr @Stmt.Return(i64 %struct.i64), !dbg !31
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !31
  ret i64 %enum.i64, !dbg !31
}

declare i64 @TokenKind.KwVar()

define i64 @Parser.parse_var_decl(ptr %0) !dbg !32 {
entry:
  %self = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %self, align 8, !dbg !31
  %self1 = load i64, ptr %self, align 8, !dbg !38
  %etag = call i64 @TokenKind.KwVar(), !dbg !38
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !38
  %pos = alloca i64, align 8, !dbg !38
  store i64 %call, ptr %pos, align 8, !dbg !38
    #dbg_declare(ptr %pos, !34, !DIExpression(), !39)
  %name = alloca ptr, align 8, !dbg !40
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !40
    #dbg_declare(ptr %name, !35, !DIExpression(), !41)
  %self2 = load i64, ptr %self, align 8, !dbg !40
  %etag3 = call i64 @TokenKind.Ident(), !dbg !40
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !40
  %cond = trunc i64 %call4 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !42
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !42
  store i64 %call6, ptr %name, align 8, !dbg !42
  br label %merge, !dbg !42

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !42
  %self8 = load i64, ptr %self, align 8, !dbg !42
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !42
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !42
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !42
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 %concat.i64), !dbg !42
  br label %merge, !dbg !42

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !42
  %type_expr = alloca i64, align 8, !dbg !43
  %etag11 = call i64 @Option.None(), !dbg !43
  store i64 %etag11, ptr %type_expr, align 8, !dbg !43
    #dbg_declare(ptr %type_expr, !36, !DIExpression(), !44)
  %self12 = load i64, ptr %self, align 8, !dbg !43
  %etag13 = call i64 @TokenKind.Colon(), !dbg !43
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !43
  %cond15 = trunc i64 %call14 to i1, !dbg !43
  br i1 %cond15, label %then16, label %else17, !dbg !43

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !43
  %call20 = call i64 @Parser.advance(i64 %self19), !dbg !43
  %self21 = load i64, ptr %self, align 8, !dbg !43
  %call22 = call i64 @Parser.is_type_start_token(i64 %self21), !dbg !43
  %cond23 = trunc i64 %call22 to i1, !dbg !43
  br i1 %cond23, label %then24, label %else25, !dbg !43

else17:                                           ; preds = %merge
  br label %merge18, !dbg !45

merge18:                                          ; preds = %else17, %merge26
  %ifval36 = phi i64 [ %ifval35, %merge26 ], [ 0, %else17 ], !dbg !45
  %value = alloca i64, align 8, !dbg !46
  %etag37 = call i64 @Option.None(), !dbg !46
  store i64 %etag37, ptr %value, align 8, !dbg !46
    #dbg_declare(ptr %value, !37, !DIExpression(), !47)
  %self38 = load i64, ptr %self, align 8, !dbg !46
  %etag39 = call i64 @TokenKind.Assign(), !dbg !46
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !46
  %cond41 = trunc i64 %call40 to i1, !dbg !46
  br i1 %cond41, label %then42, label %else43, !dbg !46

then24:                                           ; preds = %then16
  %tag = call i64 @Option.Some(), !dbg !45
  %self27 = load i64, ptr %self, align 8, !dbg !45
  %call28 = call i64 @Parser.parse_type(i64 %self27), !dbg !45
  %shl = shl i64 %call28, 8, !dbg !45
  %enum = or i64 %shl, %tag, !dbg !45
  store i64 %enum, ptr %type_expr, align 8, !dbg !45
  br label %merge26, !dbg !45

else25:                                           ; preds = %then16
  %self29 = load i64, ptr %self, align 8, !dbg !45
  %self30 = load i64, ptr %self, align 8, !dbg !45
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !45
  %concat32 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !45
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !45
  %call34 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 %concat.i6433), !dbg !45
  br label %merge26, !dbg !45

merge26:                                          ; preds = %else25, %then24
  %ifval35 = phi i64 [ %enum, %then24 ], [ %call34, %else25 ], !dbg !45
  br label %merge18, !dbg !45

then42:                                           ; preds = %merge18
  %self45 = load i64, ptr %self, align 8, !dbg !46
  %call46 = call i64 @Parser.advance(i64 %self45), !dbg !46
  %tag47 = call i64 @Option.Some(), !dbg !48
  %self48 = load i64, ptr %self, align 8, !dbg !48
  %call49 = call i64 @Parser.parse_expr(i64 %self48), !dbg !48
  %shl50 = shl i64 %call49, 8, !dbg !48
  %enum51 = or i64 %shl50, %tag47, !dbg !48
  store i64 %enum51, ptr %value, align 8, !dbg !48
  br label %merge44, !dbg !48

else43:                                           ; preds = %merge18
  br label %merge44, !dbg !48

merge44:                                          ; preds = %else43, %then42
  %ifval52 = phi i64 [ %enum51, %then42 ], [ 0, %else43 ], !dbg !48
  %self53 = load i64, ptr %self, align 8, !dbg !48
  %call54 = call i64 @Parser.expect_newline(i64 %self53), !dbg !48
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %call, ptr %field, align 8, !dbg !49
  %name55 = load ptr, ptr %name, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %name55 to i64, !dbg !49
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %v.i64, ptr %field56, align 8, !dbg !49
  %type_expr57 = load i64, ptr %type_expr, align 8, !dbg !49
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 %type_expr57, ptr %field58, align 8, !dbg !49
  %value59 = load i64, ptr %value, align 8, !dbg !49
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 %value59, ptr %field60, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %enum.ptr = call ptr @Stmt.VarDecl(i64 %struct.i64), !dbg !49
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !49
  ret i64 %enum.i64, !dbg !49
}

declare i64 @TokenKind.KwConst()

define i64 @Parser.parse_const_decl(ptr %0) !dbg !50 {
entry:
  %self = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %self, align 8, !dbg !49
  %self1 = load i64, ptr %self, align 8, !dbg !56
  %etag = call i64 @TokenKind.KwConst(), !dbg !56
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !56
  %pos = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %pos, align 8, !dbg !56
    #dbg_declare(ptr %pos, !52, !DIExpression(), !57)
  %name = alloca ptr, align 8, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !58
    #dbg_declare(ptr %name, !53, !DIExpression(), !59)
  %self2 = load i64, ptr %self, align 8, !dbg !58
  %etag3 = call i64 @TokenKind.Ident(), !dbg !58
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !58
  %cond = trunc i64 %call4 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !60
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !60
  store i64 %call6, ptr %name, align 8, !dbg !60
  br label %merge, !dbg !60

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !60
  %self8 = load i64, ptr %self, align 8, !dbg !60
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !60
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !60
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !60
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 %concat.i64), !dbg !60
  br label %merge, !dbg !60

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !60
  %type_expr = alloca i64, align 8, !dbg !61
  %etag11 = call i64 @Option.None(), !dbg !61
  store i64 %etag11, ptr %type_expr, align 8, !dbg !61
    #dbg_declare(ptr %type_expr, !54, !DIExpression(), !62)
  %self12 = load i64, ptr %self, align 8, !dbg !61
  %etag13 = call i64 @TokenKind.Colon(), !dbg !61
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !61
  %cond15 = trunc i64 %call14 to i1, !dbg !61
  br i1 %cond15, label %then16, label %else17, !dbg !61

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !61
  %call20 = call i64 @Parser.advance(i64 %self19), !dbg !61
  %self21 = load i64, ptr %self, align 8, !dbg !61
  %call22 = call i64 @Parser.is_type_start_token(i64 %self21), !dbg !61
  %cond23 = trunc i64 %call22 to i1, !dbg !61
  br i1 %cond23, label %then24, label %else25, !dbg !61

else17:                                           ; preds = %merge
  br label %merge18, !dbg !63

merge18:                                          ; preds = %else17, %merge26
  %ifval36 = phi i64 [ %ifval35, %merge26 ], [ 0, %else17 ], !dbg !63
  %self37 = load i64, ptr %self, align 8, !dbg !63
  %etag38 = call i64 @TokenKind.Assign(), !dbg !63
  %call39 = call i64 @Parser.check(i64 %self37, i64 %etag38), !dbg !63
  %cond40 = trunc i64 %call39 to i1, !dbg !63
  br i1 %cond40, label %then41, label %else42, !dbg !63

then24:                                           ; preds = %then16
  %tag = call i64 @Option.Some(), !dbg !63
  %self27 = load i64, ptr %self, align 8, !dbg !63
  %call28 = call i64 @Parser.parse_type(i64 %self27), !dbg !63
  %shl = shl i64 %call28, 8, !dbg !63
  %enum = or i64 %shl, %tag, !dbg !63
  store i64 %enum, ptr %type_expr, align 8, !dbg !63
  br label %merge26, !dbg !63

else25:                                           ; preds = %then16
  %self29 = load i64, ptr %self, align 8, !dbg !63
  %self30 = load i64, ptr %self, align 8, !dbg !63
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !63
  %concat32 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !63
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !63
  %call34 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 %concat.i6433), !dbg !63
  br label %merge26, !dbg !63

merge26:                                          ; preds = %else25, %then24
  %ifval35 = phi i64 [ %enum, %then24 ], [ %call34, %else25 ], !dbg !63
  br label %merge18, !dbg !63

then41:                                           ; preds = %merge18
  %self44 = load i64, ptr %self, align 8, !dbg !63
  %call45 = call i64 @Parser.advance(i64 %self44), !dbg !63
  br label %merge43, !dbg !63

else42:                                           ; preds = %merge18
  %self46 = load i64, ptr %self, align 8, !dbg !63
  %self47 = load i64, ptr %self, align 8, !dbg !63
  %call48 = call i64 @Parser.cur_pos(i64 %self47), !dbg !63
  %concat49 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !63
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !63
  %call51 = call i64 @Parser.error(i64 %self46, i64 %call48, i64 %concat.i6450), !dbg !63
  br label %merge43, !dbg !63

merge43:                                          ; preds = %else42, %then41
  %ifval52 = phi i64 [ %call45, %then41 ], [ %call51, %else42 ], !dbg !63
  %self53 = load i64, ptr %self, align 8, !dbg !64
  %call54 = call i64 @Parser.parse_expr(i64 %self53), !dbg !64
  %value = alloca i64, align 8, !dbg !64
  store i64 %call54, ptr %value, align 8, !dbg !64
    #dbg_declare(ptr %value, !55, !DIExpression(), !65)
  %self55 = load i64, ptr %self, align 8, !dbg !64
  %call56 = call i64 @Parser.expect_newline(i64 %self55), !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %call, ptr %field, align 8, !dbg !66
  %name57 = load ptr, ptr %name, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %name57 to i64, !dbg !66
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 %v.i64, ptr %field58, align 8, !dbg !66
  %type_expr59 = load i64, ptr %type_expr, align 8, !dbg !66
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 %type_expr59, ptr %field60, align 8, !dbg !66
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !66
  store i64 %call54, ptr %field61, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %enum.ptr = call ptr @Stmt.ConstDecl(i64 %struct.i64), !dbg !66
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !66
  ret i64 %enum.i64, !dbg !66
}

declare i64 @TokenKind.KwFor()

define i64 @Parser.parse_for_stmt(ptr %0) !dbg !67 {
entry:
  %self = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %self, align 8, !dbg !66
  %self1 = load i64, ptr %self, align 8, !dbg !76
  %etag = call i64 @TokenKind.KwFor(), !dbg !76
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !76
  %for_pos = alloca i64, align 8, !dbg !76
  store i64 %call, ptr %for_pos, align 8, !dbg !76
    #dbg_declare(ptr %for_pos, !69, !DIExpression(), !77)
  %self2 = load i64, ptr %self, align 8, !dbg !76
  %etag3 = call i64 @TokenKind.Ident(), !dbg !76
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !76
  %and.l = trunc i64 %call4 to i1, !dbg !76
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !76

and.rhs:                                          ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !76
  %call6 = call i64 @Parser.peek_kind(i64 %self5), !dbg !76
  %etag7 = call i64 @TokenKind.KwIn(), !dbg !76
  %eq = icmp eq i64 %call6, %etag7, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %and.r = trunc i64 %eq.i64 to i1, !dbg !76
  br label %and.merge, !dbg !76

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !76
  %cond = trunc i64 %and to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %and.merge
  %self8 = load i64, ptr %self, align 8, !dbg !78
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !78
  %name_pos = alloca i64, align 8, !dbg !78
  store i64 %call9, ptr %name_pos, align 8, !dbg !78
    #dbg_declare(ptr %name_pos, !70, !DIExpression(), !79)
  %self10 = load i64, ptr %self, align 8, !dbg !80
  %call11 = call i64 @Parser.advance_lexeme(i64 %self10), !dbg !80
  %name = alloca i64, align 8, !dbg !80
  store i64 %call11, ptr %name, align 8, !dbg !80
    #dbg_declare(ptr %name, !71, !DIExpression(), !81)
  %self12 = load i64, ptr %self, align 8, !dbg !80
  %etag13 = call i64 @TokenKind.KwIn(), !dbg !80
  %call14 = call i64 @Parser.expect(i64 %self12, i64 %etag13), !dbg !80
  %self15 = load i64, ptr %self, align 8, !dbg !82
  %call16 = call i64 @Parser.parse_expr(i64 %self15), !dbg !82
  %iter_expr = alloca i64, align 8, !dbg !82
  store i64 %call16, ptr %iter_expr, align 8, !dbg !82
    #dbg_declare(ptr %iter_expr, !72, !DIExpression(), !83)
  %self17 = load i64, ptr %self, align 8, !dbg !84
  %a.ptr = inttoptr i64 %self17 to ptr, !dbg !84
  %call18 = call i64 @Parser.parse_loop_body(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !84
  %body = alloca i64, align 8, !dbg !84
  store i64 %call18, ptr %body, align 8, !dbg !84
    #dbg_declare(ptr %body, !73, !DIExpression(), !85)
  %match.res = alloca i64, align 8, !dbg !84
  store i64 0, ptr %match.res, align 8, !dbg !84
  %is.null = icmp eq i64 %call16, 0, !dbg !84
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !84

else:                                             ; preds = %and.merge
  br label %merge, !dbg !86

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !86
  %self57 = load i64, ptr %self, align 8, !dbg !87
  %call58 = call i64 @Parser.parse_expr(i64 %self57), !dbg !87
  %cond59 = alloca i64, align 8, !dbg !87
  store i64 %call58, ptr %cond59, align 8, !dbg !87
    #dbg_declare(ptr %cond59, !74, !DIExpression(), !88)
  %self60 = load i64, ptr %self, align 8, !dbg !89
  %a.ptr61 = inttoptr i64 %self60 to ptr, !dbg !89
  %call62 = call i64 @Parser.parse_loop_body(ptr %a.ptr61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !89
  %body63 = alloca i64, align 8, !dbg !89
  store i64 %call62, ptr %body63, align 8, !dbg !89
    #dbg_declare(ptr %body63, !75, !DIExpression(), !90)
  %struct64 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 0, !dbg !91
  store i64 %call, ptr %field65, align 8, !dbg !91
  %etag66 = call i64 @Option.None(), !dbg !91
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 1, !dbg !91
  store i64 %etag66, ptr %field67, align 8, !dbg !91
  %etag68 = call i64 @Option.None(), !dbg !91
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 2, !dbg !91
  store i64 %etag68, ptr %field69, align 8, !dbg !91
  %tag70 = call i64 @Option.Some(), !dbg !91
  %shl71 = shl i64 %call58, 8, !dbg !91
  %enum72 = or i64 %shl71, %tag70, !dbg !91
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 3, !dbg !91
  store i64 %enum72, ptr %field73, align 8, !dbg !91
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 4, !dbg !91
  store i64 %call62, ptr %field74, align 8, !dbg !91
  %struct.i6475 = ptrtoint ptr %struct64 to i64, !dbg !91
  %enum.ptr76 = call ptr @Stmt.For(i64 %struct.i6475), !dbg !91
  %enum.i6477 = ptrtoint ptr %enum.ptr76 to i64, !dbg !91
  ret i64 %enum.i6477, !dbg !91

tag.gep:                                          ; preds = %then
  %subj.ptr = inttoptr i64 %call16 to ptr, !dbg !84
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !84
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !84
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !84
  br label %tag.done, !dbg !84

tag.null:                                         ; preds = %then
  %tag.mask = and i64 %call16, 255, !dbg !84
  br label %tag.done, !dbg !84

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !84
  %ctor.ptr = call ptr @Expr.Range(), !dbg !84
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !84
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !84
  %ctag = zext i8 %ctag.i8 to i64, !dbg !84
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !84
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !84

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !86
  br label %merge, !dbg !86

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call16 to ptr, !dbg !84
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !84
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !84
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !92
  store i64 %call, ptr %field, align 8, !dbg !92
  %etag19 = call i64 @Option.None(), !dbg !92
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !92
  store i64 %etag19, ptr %field20, align 8, !dbg !92
  %tag21 = call i64 @Option.Some(), !dbg !92
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !92
  store i64 %call11, ptr %field23, align 8, !dbg !92
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !92
  store i64 %call9, ptr %field24, align 8, !dbg !92
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !92
  %fget = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr), !dbg !92
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 2, !dbg !92
  store i64 %fget, ptr %field25, align 8, !dbg !92
  %xm.ptr26 = inttoptr i64 %payload to ptr, !dbg !92
  %fget27 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr26), !dbg !92
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 3, !dbg !92
  store i64 %fget27, ptr %field28, align 8, !dbg !92
  %xm.ptr29 = inttoptr i64 %payload to ptr, !dbg !92
  %fget30 = call i64 @RangeExpr.__field_get_inclusive(ptr %xm.ptr29), !dbg !92
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 4, !dbg !92
  store i64 %fget30, ptr %field31, align 8, !dbg !92
  %struct.i64 = ptrtoint ptr %struct22 to i64, !dbg !92
  %shl = shl i64 %struct.i64, 8, !dbg !92
  %enum = or i64 %shl, %tag21, !dbg !92
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !92
  store i64 %enum, ptr %field32, align 8, !dbg !92
  %etag33 = call i64 @Option.None(), !dbg !92
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !92
  store i64 %etag33, ptr %field34, align 8, !dbg !92
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !92
  store i64 %call18, ptr %field35, align 8, !dbg !92
  %struct.i6436 = ptrtoint ptr %struct to i64, !dbg !92
  %enum.ptr = call ptr @Stmt.For(i64 %struct.i6436), !dbg !92
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !92
  ret i64 %enum.i64, !dbg !92

match.next:                                       ; preds = %tag.done
  br label %match.arm37, !dbg !92

match.arm37:                                      ; preds = %match.next
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !86
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !86
  store i64 %call, ptr %field39, align 8, !dbg !86
  %tag40 = call i64 @Option.Some(), !dbg !86
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !86
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 0, !dbg !86
  store i64 %call11, ptr %field42, align 8, !dbg !86
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 1, !dbg !86
  store i64 %call9, ptr %field43, align 8, !dbg !86
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 2, !dbg !86
  store i64 %call16, ptr %field44, align 8, !dbg !86
  %struct.i6445 = ptrtoint ptr %struct41 to i64, !dbg !86
  %shl46 = shl i64 %struct.i6445, 8, !dbg !86
  %enum47 = or i64 %shl46, %tag40, !dbg !86
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !86
  store i64 %enum47, ptr %field48, align 8, !dbg !86
  %etag49 = call i64 @Option.None(), !dbg !86
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 2, !dbg !86
  store i64 %etag49, ptr %field50, align 8, !dbg !86
  %etag51 = call i64 @Option.None(), !dbg !86
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 3, !dbg !86
  store i64 %etag51, ptr %field52, align 8, !dbg !86
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 4, !dbg !86
  store i64 %call18, ptr %field53, align 8, !dbg !86
  %struct.i6454 = ptrtoint ptr %struct38 to i64, !dbg !86
  %enum.ptr55 = call ptr @Stmt.For(i64 %struct.i6454), !dbg !86
  %enum.i6456 = ptrtoint ptr %enum.ptr55 to i64, !dbg !86
  ret i64 %enum.i6456, !dbg !86
}

declare i64 @TokenKind.KwWhile()

define i64 @Parser.parse_while_stmt(ptr %0) !dbg !93 {
entry:
  %self = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %self, align 8, !dbg !91
  %self1 = load i64, ptr %self, align 8, !dbg !98
  %etag = call i64 @TokenKind.KwWhile(), !dbg !98
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !98
  %while_pos = alloca i64, align 8, !dbg !98
  store i64 %call, ptr %while_pos, align 8, !dbg !98
    #dbg_declare(ptr %while_pos, !95, !DIExpression(), !99)
  %self2 = load i64, ptr %self, align 8, !dbg !100
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !100
  %cond = alloca i64, align 8, !dbg !100
  store i64 %call3, ptr %cond, align 8, !dbg !100
    #dbg_declare(ptr %cond, !96, !DIExpression(), !101)
  %self4 = load i64, ptr %self, align 8, !dbg !102
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !102
  %call5 = call i64 @Parser.parse_loop_body(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %body = alloca i64, align 8, !dbg !102
  store i64 %call5, ptr %body, align 8, !dbg !102
    #dbg_declare(ptr %body, !97, !DIExpression(), !103)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !104
  store i64 %call, ptr %field, align 8, !dbg !104
  %etag6 = call i64 @Option.None(), !dbg !104
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !104
  store i64 %etag6, ptr %field7, align 8, !dbg !104
  %etag8 = call i64 @Option.None(), !dbg !104
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !104
  store i64 %etag8, ptr %field9, align 8, !dbg !104
  %tag = call i64 @Option.Some(), !dbg !104
  %shl = shl i64 %call3, 8, !dbg !104
  %enum = or i64 %shl, %tag, !dbg !104
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !104
  store i64 %enum, ptr %field10, align 8, !dbg !104
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !104
  store i64 %call5, ptr %field11, align 8, !dbg !104
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !104
  %enum.ptr = call ptr @Stmt.For(i64 %struct.i64), !dbg !104
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !104
  ret i64 %enum.i64, !dbg !104
}

declare i64 @TokenKind.KwBreak()

define i64 @Parser.parse_break_stmt(ptr %0) !dbg !105 {
entry:
  %self = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %self, align 8, !dbg !104
  %self1 = load i64, ptr %self, align 8, !dbg !108
  %etag = call i64 @TokenKind.KwBreak(), !dbg !108
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !108
  %pos = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %pos, align 8, !dbg !108
    #dbg_declare(ptr %pos, !107, !DIExpression(), !109)
  %self2 = load i64, ptr %self, align 8, !dbg !108
  %call3 = call i64 @Parser.expect_newline(i64 %self2), !dbg !108
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !110
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !110
  store i64 %call, ptr %field, align 8, !dbg !110
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !110
  %enum.ptr = call ptr @Stmt.Break(i64 %struct.i64), !dbg !110
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !110
  ret i64 %enum.i64, !dbg !110
}

declare i64 @TokenKind.KwContinue()

define i64 @Parser.parse_continue_stmt(ptr %0) !dbg !111 {
entry:
  %self = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %self, align 8, !dbg !110
  %self1 = load i64, ptr %self, align 8, !dbg !114
  %etag = call i64 @TokenKind.KwContinue(), !dbg !114
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !114
  %pos = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %pos, align 8, !dbg !114
    #dbg_declare(ptr %pos, !113, !DIExpression(), !115)
  %self2 = load i64, ptr %self, align 8, !dbg !114
  %call3 = call i64 @Parser.expect_newline(i64 %self2), !dbg !114
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !116
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !116
  store i64 %call, ptr %field, align 8, !dbg !116
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !116
  %enum.ptr = call ptr @Stmt.Continue(i64 %struct.i64), !dbg !116
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !116
  ret i64 %enum.i64, !dbg !116
}

declare i64 @TokenKind.KwDefer()

define i64 @Parser.parse_defer_stmt(ptr %0) !dbg !117 {
entry:
  %self = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %self, align 8, !dbg !116
  %self1 = load i64, ptr %self, align 8, !dbg !121
  %etag = call i64 @TokenKind.KwDefer(), !dbg !121
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !121
  %pos = alloca i64, align 8, !dbg !121
  store i64 %call, ptr %pos, align 8, !dbg !121
    #dbg_declare(ptr %pos, !119, !DIExpression(), !122)
  %self2 = load i64, ptr %self, align 8, !dbg !123
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !123
  %call4 = alloca i64, align 8, !dbg !123
  store i64 %call3, ptr %call4, align 8, !dbg !123
    #dbg_declare(ptr %call4, !120, !DIExpression(), !124)
  %self5 = load i64, ptr %self, align 8, !dbg !123
  %call6 = call i64 @Parser.expect_newline(i64 %self5), !dbg !123
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 %call, ptr %field, align 8, !dbg !125
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !125
  store i64 %call3, ptr %field7, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  %enum.ptr = call ptr @Stmt.Defer(i64 %struct.i64), !dbg !125
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !125
  ret i64 %enum.i64, !dbg !125
}

declare i64 @TokenKind.KwErrdefer()

define i64 @Parser.parse_errdefer_stmt(ptr %0) !dbg !126 {
entry:
  %self = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %self, align 8, !dbg !125
  %self1 = load i64, ptr %self, align 8, !dbg !130
  %etag = call i64 @TokenKind.KwErrdefer(), !dbg !130
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !130
  %pos = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %pos, align 8, !dbg !130
    #dbg_declare(ptr %pos, !128, !DIExpression(), !131)
  %self2 = load i64, ptr %self, align 8, !dbg !132
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !132
  %call4 = alloca i64, align 8, !dbg !132
  store i64 %call3, ptr %call4, align 8, !dbg !132
    #dbg_declare(ptr %call4, !129, !DIExpression(), !133)
  %self5 = load i64, ptr %self, align 8, !dbg !132
  %call6 = call i64 @Parser.expect_newline(i64 %self5), !dbg !132
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !134
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !134
  store i64 %call, ptr %field, align 8, !dbg !134
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !134
  store i64 %call3, ptr %field7, align 8, !dbg !134
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !134
  %enum.ptr = call ptr @Stmt.Errdefer(i64 %struct.i64), !dbg !134
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !134
  ret i64 %enum.i64, !dbg !134
}

declare i64 @TokenKind.KwMatch()

declare i64 @Parser.parse_match_expr(i64)

define i64 @Parser.finish_expr_stmt(ptr %0, i64 %1) !dbg !135 {
entry:
  %self = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %self, align 8, !dbg !136
  %expr = alloca ptr, align 8, !dbg !136
  store i64 %1, ptr %expr, align 8, !dbg !136
  %expr1 = load ptr, ptr %expr, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %expr1 to i64, !dbg !136
  %match.res = alloca i64, align 8, !dbg !136
  store i64 0, ptr %match.res, align 8, !dbg !136
  %is.null = icmp eq i64 %v.i64, 0, !dbg !136
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !136

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !136
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !136
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !136
  br label %tag.done, !dbg !136

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !136
  br label %tag.done, !dbg !136

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !136
  %ctor.ptr = call ptr @Expr.If(), !dbg !136
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !136
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !136
  %ctag = zext i8 %ctag.i8 to i64, !dbg !136
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !136
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !136

match.end:                                        ; preds = %match.arm45, %merge41, %merge21, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !136
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !141
  %expr48 = load ptr, ptr %expr, align 8, !dbg !141
  %v.i6449 = ptrtoint ptr %expr48 to i64, !dbg !141
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !141
  store i64 %v.i6449, ptr %field, align 8, !dbg !141
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !141
  %enum.ptr = call ptr @Stmt.Expr(i64 %struct.i64), !dbg !141
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !141
  ret i64 %enum.i64, !dbg !141

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !136
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !136
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !136
  %self2 = load i64, ptr %self, align 8, !dbg !136
  %etag = call i64 @TokenKind.Newline(), !dbg !136
  %call = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !136
  %cond = trunc i64 %call to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @Expr.Match(), !dbg !136
  %ctag.ptr7 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !136
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !136
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !136
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !136
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !136

then:                                             ; preds = %match.arm
  %self3 = load i64, ptr %self, align 8, !dbg !136
  %call4 = call i64 @Parser.advance(i64 %self3), !dbg !136
  br label %merge, !dbg !136

else:                                             ; preds = %match.arm
  br label %merge, !dbg !136

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !136
  store i64 %ifval, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !136
  %pay.ptr13 = getelementptr inbounds nuw %Expr, ptr %subj.ptr212, i32 0, i32 1, !dbg !136
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !136
  %self15 = load i64, ptr %self, align 8, !dbg !136
  %etag16 = call i64 @TokenKind.Newline(), !dbg !136
  %call17 = call i64 @Parser.check(i64 %self15, i64 %etag16), !dbg !136
  %cond18 = trunc i64 %call17 to i1, !dbg !136
  br i1 %cond18, label %then19, label %else20, !dbg !136

match.next11:                                     ; preds = %match.next
  %ctor.ptr26 = call ptr @Expr.Block(), !dbg !136
  %ctag.ptr27 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr26, i32 0, i32 0, !dbg !136
  %ctag.i828 = load i8, ptr %ctag.ptr27, align 1, !dbg !136
  %ctag29 = zext i8 %ctag.i828 to i64, !dbg !136
  %match.cmp30 = icmp eq i64 %tag, %ctag29, !dbg !136
  br i1 %match.cmp30, label %match.arm25, label %match.next31, !dbg !136

then19:                                           ; preds = %match.arm5
  %self22 = load i64, ptr %self, align 8, !dbg !136
  %call23 = call i64 @Parser.advance(i64 %self22), !dbg !136
  br label %merge21, !dbg !136

else20:                                           ; preds = %match.arm5
  br label %merge21, !dbg !136

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %call23, %then19 ], [ 0, %else20 ], !dbg !136
  store i64 %ifval24, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.arm25:                                      ; preds = %match.next11
  %subj.ptr232 = inttoptr i64 %v.i64 to ptr, !dbg !136
  %pay.ptr33 = getelementptr inbounds nuw %Expr, ptr %subj.ptr232, i32 0, i32 1, !dbg !136
  %payload34 = load i64, ptr %pay.ptr33, align 8, !dbg !136
  %self35 = load i64, ptr %self, align 8, !dbg !136
  %etag36 = call i64 @TokenKind.Newline(), !dbg !136
  %call37 = call i64 @Parser.check(i64 %self35, i64 %etag36), !dbg !136
  %cond38 = trunc i64 %call37 to i1, !dbg !136
  br i1 %cond38, label %then39, label %else40, !dbg !136

match.next31:                                     ; preds = %match.next11
  br label %match.arm45, !dbg !136

then39:                                           ; preds = %match.arm25
  %self42 = load i64, ptr %self, align 8, !dbg !136
  %call43 = call i64 @Parser.advance(i64 %self42), !dbg !136
  br label %merge41, !dbg !136

else40:                                           ; preds = %match.arm25
  br label %merge41, !dbg !136

merge41:                                          ; preds = %else40, %then39
  %ifval44 = phi i64 [ %call43, %then39 ], [ 0, %else40 ], !dbg !136
  store i64 %ifval44, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136

match.arm45:                                      ; preds = %match.next31
  %self46 = load i64, ptr %self, align 8, !dbg !136
  %call47 = call i64 @Parser.expect_newline(i64 %self46), !dbg !136
  store i64 %call47, ptr %match.res, align 8, !dbg !136
  br label %match.end, !dbg !136
}

declare i64 @TokenKind.Ident()

define i1 @Parser.is_asm_start(ptr %0) !dbg !142 {
entry:
  %self = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %self, align 8, !dbg !146
  %self1 = load i64, ptr %self, align 8, !dbg !150
  %call = call i64 @Parser.cur(i64 %self1), !dbg !150
  %call2 = call i64 @Token.__field_get_lexeme(i64 %call), !dbg !150
  %lex = alloca i64, align 8, !dbg !150
  store i64 %call2, ptr %lex, align 8, !dbg !150
    #dbg_declare(ptr %lex, !144, !DIExpression(), !151)
  %a.ptr = inttoptr i64 %call2 to ptr, !dbg !150
  %call3 = call i64 @strlen(ptr %a.ptr), !dbg !150
  %ne = icmp ne i64 %call3, 3, !dbg !150
  %ne.i64 = zext i1 %ne to i64, !dbg !150
  %cond = trunc i64 %ne.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  ret i1 false, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %call2 to ptr, !dbg !152
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !152
  %ne6 = icmp ne i64 %call5, 97, !dbg !152
  %ne.i647 = zext i1 %ne6 to i64, !dbg !152
  %cond8 = trunc i64 %ne.i647 to i1, !dbg !152
  br i1 %cond8, label %then9, label %else10, !dbg !152

then9:                                            ; preds = %merge
  ret i1 false, !dbg !153

else10:                                           ; preds = %merge
  br label %merge11, !dbg !153

merge11:                                          ; preds = %else10
  %a.ptr12 = inttoptr i64 %call2 to ptr, !dbg !153
  %call13 = call i64 @byte_at(ptr %a.ptr12, i64 1), !dbg !153
  %ne14 = icmp ne i64 %call13, 115, !dbg !153
  %ne.i6415 = zext i1 %ne14 to i64, !dbg !153
  %cond16 = trunc i64 %ne.i6415 to i1, !dbg !153
  br i1 %cond16, label %then17, label %else18, !dbg !153

then17:                                           ; preds = %merge11
  ret i1 false, !dbg !154

else18:                                           ; preds = %merge11
  br label %merge19, !dbg !154

merge19:                                          ; preds = %else18
  %a.ptr20 = inttoptr i64 %call2 to ptr, !dbg !154
  %call21 = call i64 @byte_at(ptr %a.ptr20, i64 2), !dbg !154
  %ne22 = icmp ne i64 %call21, 109, !dbg !154
  %ne.i6423 = zext i1 %ne22 to i64, !dbg !154
  %cond24 = trunc i64 %ne.i6423 to i1, !dbg !154
  br i1 %cond24, label %then25, label %else26, !dbg !154

then25:                                           ; preds = %merge19
  ret i1 false, !dbg !155

else26:                                           ; preds = %merge19
  br label %merge27, !dbg !155

merge27:                                          ; preds = %else26
  %self28 = load i64, ptr %self, align 8, !dbg !156
  %call29 = call i64 @Parser.peek_kind(i64 %self28), !dbg !156
  %pk = alloca i64, align 8, !dbg !156
  store i64 %call29, ptr %pk, align 8, !dbg !156
    #dbg_declare(ptr %pk, !145, !DIExpression(), !157)
  %etag = call i64 @TokenKind.LBrace(), !dbg !156
  %eq = icmp eq i64 %call29, %etag, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond30 = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond30, label %then31, label %else32, !dbg !156

then31:                                           ; preds = %merge27
  ret i1 true, !dbg !158

else32:                                           ; preds = %merge27
  br label %merge33, !dbg !158

merge33:                                          ; preds = %else32
  %etag34 = call i64 @TokenKind.Ident(), !dbg !158
  %eq35 = icmp eq i64 %call29, %etag34, !dbg !158
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !158
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !158
  br i1 %cond37, label %then38, label %else39, !dbg !158

then38:                                           ; preds = %merge33
  ret i1 true, !dbg !159

else39:                                           ; preds = %merge33
  br label %merge40, !dbg !159

merge40:                                          ; preds = %else39
  ret i1 false, !dbg !160
}

define i64 @Parser.parse_asm_stmt(ptr %0) !dbg !161 {
entry:
  %self = alloca ptr, align 8, !dbg !160
  store ptr %0, ptr %self, align 8, !dbg !160
  %self1 = load i64, ptr %self, align 8, !dbg !189
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !189
  %asm_pos = alloca i64, align 8, !dbg !189
  store i64 %call, ptr %asm_pos, align 8, !dbg !189
    #dbg_declare(ptr %asm_pos, !163, !DIExpression(), !190)
  %arch = alloca ptr, align 8, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !191
    #dbg_declare(ptr %arch, !164, !DIExpression(), !192)
  %self2 = load i64, ptr %self, align 8, !dbg !191
  %etag = call i64 @TokenKind.Ident(), !dbg !191
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !191
  %and.l = trunc i64 %call3 to i1, !dbg !191
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !191

and.rhs:                                          ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !191
  %call5 = call i64 @Parser.peek_kind(i64 %self4), !dbg !191
  %etag6 = call i64 @TokenKind.LBrace(), !dbg !191
  %eq = icmp eq i64 %call5, %etag6, !dbg !191
  %eq.i64 = zext i1 %eq to i64, !dbg !191
  %and.r = trunc i64 %eq.i64 to i1, !dbg !191
  br label %and.merge, !dbg !191

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !191
  %cond = trunc i64 %and to i1, !dbg !191
  br i1 %cond, label %then, label %else, !dbg !191

then:                                             ; preds = %and.merge
  %self7 = load i64, ptr %self, align 8, !dbg !193
  %call8 = call i64 @Parser.advance_lexeme(i64 %self7), !dbg !193
  store i64 %call8, ptr %arch, align 8, !dbg !193
  br label %merge, !dbg !193

else:                                             ; preds = %and.merge
  br label %merge, !dbg !193

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ 0, %else ], !dbg !193
  %self9 = load i64, ptr %self, align 8, !dbg !193
  %call10 = call i64 @Parser.skip_newlines(i64 %self9), !dbg !193
  %self11 = load i64, ptr %self, align 8, !dbg !193
  %etag12 = call i64 @TokenKind.LBrace(), !dbg !193
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !193
  %not.cmp = icmp eq i64 %call13, 0, !dbg !193
  %not = zext i1 %not.cmp to i64, !dbg !193
  %cond14 = trunc i64 %not to i1, !dbg !193
  br i1 %cond14, label %then15, label %else16, !dbg !193

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !193
  %self19 = load i64, ptr %self, align 8, !dbg !193
  %call20 = call i64 @Parser.cur_pos(i64 %self19), !dbg !193
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !193
  %call21 = call i64 @Parser.error(i64 %self18, i64 %call20, i64 %concat.i64), !dbg !193
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !194
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !194
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !194
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !194
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !194
  store i64 %call, ptr %field23, align 8, !dbg !194
  %struct.i64 = ptrtoint ptr %struct22 to i64, !dbg !194
  %enum.ptr = call ptr @Expr.IntLit(i64 %struct.i64), !dbg !194
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !194
  %field24 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !194
  store i64 %enum.i64, ptr %field24, align 8, !dbg !194
  %struct.i6425 = ptrtoint ptr %struct to i64, !dbg !194
  %enum.ptr26 = call ptr @Stmt.Expr(i64 %struct.i6425), !dbg !194
  %enum.i6427 = ptrtoint ptr %enum.ptr26 to i64, !dbg !194
  ret i64 %enum.i6427, !dbg !194

else16:                                           ; preds = %merge
  br label %merge17, !dbg !194

merge17:                                          ; preds = %else16
  %self28 = load i64, ptr %self, align 8, !dbg !194
  %call29 = call i64 @Parser.advance(i64 %self28), !dbg !194
  %self30 = load i64, ptr %self, align 8, !dbg !194
  %call31 = call i64 @Parser.skip_newlines(i64 %self30), !dbg !194
  %template = alloca ptr, align 8, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %template, align 8, !dbg !195
    #dbg_declare(ptr %template, !165, !DIExpression(), !196)
  %is_volatile = alloca i64, align 8, !dbg !197
  store i64 0, ptr %is_volatile, align 8, !dbg !197
    #dbg_declare(ptr %is_volatile, !166, !DIExpression(), !198)
  %out_constraint = alloca ptr, align 8, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %out_constraint, align 8, !dbg !199
    #dbg_declare(ptr %out_constraint, !167, !DIExpression(), !200)
  %out_var_name = alloca ptr, align 8, !dbg !201
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %out_var_name, align 8, !dbg !201
    #dbg_declare(ptr %out_var_name, !168, !DIExpression(), !202)
  %n_outputs = alloca i64, align 8, !dbg !203
  store i64 0, ptr %n_outputs, align 8, !dbg !203
    #dbg_declare(ptr %n_outputs, !169, !DIExpression(), !204)
  %in_constraint = alloca ptr, align 8, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %in_constraint, align 8, !dbg !205
    #dbg_declare(ptr %in_constraint, !170, !DIExpression(), !206)
  %input_exprs = alloca i64, align 8, !dbg !207
  %call32 = call i64 @List.new(), !dbg !207
  store i64 %call32, ptr %input_exprs, align 8, !dbg !207
    #dbg_declare(ptr %input_exprs, !171, !DIExpression(), !208)
  %clobber_constraint = alloca ptr, align 8, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %clobber_constraint, align 8, !dbg !209
    #dbg_declare(ptr %clobber_constraint, !172, !DIExpression(), !210)
  br label %while.cond, !dbg !211

while.cond:                                       ; preds = %merge54, %merge17
  %self33 = load i64, ptr %self, align 8, !dbg !211
  %etag34 = call i64 @TokenKind.RBrace(), !dbg !211
  %call35 = call i64 @Parser.check(i64 %self33, i64 %etag34), !dbg !211
  %not.cmp36 = icmp eq i64 %call35, 0, !dbg !211
  %not37 = zext i1 %not.cmp36 to i64, !dbg !211
  %and.l38 = trunc i64 %not37 to i1, !dbg !211
  br i1 %and.l38, label %and.rhs39, label %and.merge40, !dbg !211

while.body:                                       ; preds = %and.merge40
  %self48 = load i64, ptr %self, align 8, !dbg !211
  %etag49 = call i64 @TokenKind.StringLit(), !dbg !211
  %call50 = call i64 @Parser.check(i64 %self48, i64 %etag49), !dbg !211
  %cond51 = trunc i64 %call50 to i1, !dbg !211
  br i1 %cond51, label %then52, label %else53, !dbg !211

while.end:                                        ; preds = %and.merge40
  %constraints = alloca ptr, align 8, !dbg !212
  %out_constraint373 = load ptr, ptr %out_constraint, align 8, !dbg !212
  %v.i64374 = ptrtoint ptr %out_constraint373 to i64, !dbg !212
  store i64 %v.i64374, ptr %constraints, align 8, !dbg !212
    #dbg_declare(ptr %constraints, !182, !DIExpression(), !213)
  %in_constraint375 = load ptr, ptr %in_constraint, align 8, !dbg !212
  %v.i64376 = ptrtoint ptr %in_constraint375 to i64, !dbg !212
  %a.ptr377 = inttoptr i64 %v.i64376 to ptr, !dbg !212
  %call378 = call i64 @strlen(ptr %a.ptr377), !dbg !212
  %gt379 = icmp sgt i64 %call378, 0, !dbg !212
  %gt.i64380 = zext i1 %gt379 to i64, !dbg !212
  %cond381 = trunc i64 %gt.i64380 to i1, !dbg !212
  br i1 %cond381, label %then382, label %else383, !dbg !212

and.rhs39:                                        ; preds = %while.cond
  %self41 = load i64, ptr %self, align 8, !dbg !211
  %call42 = call i64 @Parser.at_end(i64 %self41), !dbg !211
  %not.cmp43 = icmp eq i64 %call42, 0, !dbg !211
  %not44 = zext i1 %not.cmp43 to i64, !dbg !211
  %and.r45 = trunc i64 %not44 to i1, !dbg !211
  br label %and.merge40, !dbg !211

and.merge40:                                      ; preds = %and.rhs39, %while.cond
  %and46 = phi i64 [ 0, %while.cond ], [ %not44, %and.rhs39 ], !dbg !211
  %cond47 = trunc i64 %and46 to i1, !dbg !211
  br i1 %cond47, label %while.body, label %while.end, !dbg !211

then52:                                           ; preds = %while.body
  %self55 = load i64, ptr %self, align 8, !dbg !214
  %call56 = call i64 @Parser.parse_string_content(i64 %self55), !dbg !214
  %instr = alloca i64, align 8, !dbg !214
  store i64 %call56, ptr %instr, align 8, !dbg !214
    #dbg_declare(ptr %instr, !173, !DIExpression(), !215)
  %template57 = load ptr, ptr %template, align 8, !dbg !214
  %v.i64 = ptrtoint ptr %template57 to i64, !dbg !214
  %call58 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !214
  %eq59 = icmp eq i64 %call58, 1, !dbg !214
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !214
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !214
  br i1 %cond61, label %then62, label %else63, !dbg !214

else53:                                           ; preds = %while.body
  %self72 = load i64, ptr %self, align 8, !dbg !216
  %etag73 = call i64 @TokenKind.KwIn(), !dbg !216
  %call74 = call i64 @Parser.check(i64 %self72, i64 %etag73), !dbg !216
  %cond75 = trunc i64 %call74 to i1, !dbg !216
  br i1 %cond75, label %then76, label %else77, !dbg !216

merge54:                                          ; preds = %merge78, %merge64
  %ifval372 = phi i64 [ %call71, %merge64 ], [ %ifval371, %merge78 ], !dbg !217
  br label %while.cond, !dbg !217

then62:                                           ; preds = %then52
  store i64 %call56, ptr %template, align 8, !dbg !218
  br label %merge64, !dbg !218

else63:                                           ; preds = %then52
  %template65 = load ptr, ptr %template, align 8, !dbg !216
  %v.i6466 = ptrtoint ptr %template65 to i64, !dbg !216
  %a.ptr = inttoptr i64 %v.i6466 to ptr, !dbg !216
  %a.ptr67 = inttoptr i64 %call56 to ptr, !dbg !216
  %call68 = call ptr @vela_asm_join(ptr %a.ptr, ptr %a.ptr67), !dbg !216
  %r.nat = ptrtoint ptr %call68 to i64, !dbg !216
  store i64 %r.nat, ptr %template, align 8, !dbg !216
  br label %merge64, !dbg !216

merge64:                                          ; preds = %else63, %then62
  %ifval69 = phi i64 [ %call56, %then62 ], [ %r.nat, %else63 ], !dbg !216
  %self70 = load i64, ptr %self, align 8, !dbg !216
  %call71 = call i64 @Parser.skip_newlines(i64 %self70), !dbg !216
  br label %merge54, !dbg !216

then76:                                           ; preds = %else53
  %self79 = load i64, ptr %self, align 8, !dbg !216
  %call80 = call i64 @Parser.advance(i64 %self79), !dbg !216
  %self81 = load i64, ptr %self, align 8, !dbg !219
  %a.ptr82 = inttoptr i64 %self81 to ptr, !dbg !219
  %call83 = call ptr @Parser.parse_asm_register_class(ptr %a.ptr82), !dbg !219
  %r.nat84 = ptrtoint ptr %call83 to i64, !dbg !219
  %in_class = alloca i64, align 8, !dbg !219
  store i64 %r.nat84, ptr %in_class, align 8, !dbg !219
    #dbg_declare(ptr %in_class, !174, !DIExpression(), !220)
  %a.ptr85 = inttoptr i64 %r.nat84 to ptr, !dbg !221
  %call86 = call ptr @asm_build_input_constraint(ptr %a.ptr85), !dbg !221
  %r.nat87 = ptrtoint ptr %call86 to i64, !dbg !221
  %in_cs = alloca i64, align 8, !dbg !221
  store i64 %r.nat87, ptr %in_cs, align 8, !dbg !221
    #dbg_declare(ptr %in_cs, !175, !DIExpression(), !222)
  %in_constraint88 = load ptr, ptr %in_constraint, align 8, !dbg !221
  %v.i6489 = ptrtoint ptr %in_constraint88 to i64, !dbg !221
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !221
  %call91 = call i64 @strlen(ptr %a.ptr90), !dbg !221
  %gt = icmp sgt i64 %call91, 0, !dbg !221
  %gt.i64 = zext i1 %gt to i64, !dbg !221
  %cond92 = trunc i64 %gt.i64 to i1, !dbg !221
  br i1 %cond92, label %then93, label %else94, !dbg !221

else77:                                           ; preds = %else53
  %self185 = load i64, ptr %self, align 8, !dbg !223
  %etag186 = call i64 @TokenKind.Ident(), !dbg !223
  %call187 = call i64 @Parser.check(i64 %self185, i64 %etag186), !dbg !223
  %cond188 = trunc i64 %call187 to i1, !dbg !223
  br i1 %cond188, label %then189, label %else190, !dbg !223

merge78:                                          ; preds = %merge191, %merge109
  %ifval371 = phi i64 [ %call184, %merge109 ], [ %ifval370, %merge191 ], !dbg !217
  br label %merge54, !dbg !217

then93:                                           ; preds = %then76
  %in_constraint96 = load ptr, ptr %in_constraint, align 8, !dbg !224
  %v.i6497 = ptrtoint ptr %in_constraint96 to i64, !dbg !224
  %a.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !224
  %a.ptr99 = inttoptr i64 %r.nat87 to ptr, !dbg !224
  %call100 = call ptr @vela_asm_comma_join(ptr %a.ptr98, ptr %a.ptr99), !dbg !224
  %r.nat101 = ptrtoint ptr %call100 to i64, !dbg !224
  store i64 %r.nat101, ptr %in_constraint, align 8, !dbg !224
  br label %merge95, !dbg !224

else94:                                           ; preds = %then76
  store i64 %r.nat87, ptr %in_constraint, align 8, !dbg !225
  br label %merge95, !dbg !225

merge95:                                          ; preds = %else94, %then93
  %ifval102 = phi i64 [ %r.nat101, %then93 ], [ %r.nat87, %else94 ], !dbg !225
  %self103 = load i64, ptr %self, align 8, !dbg !225
  %etag104 = call i64 @TokenKind.Lt(), !dbg !225
  %call105 = call i64 @Parser.check(i64 %self103, i64 %etag104), !dbg !225
  %cond106 = trunc i64 %call105 to i1, !dbg !225
  br i1 %cond106, label %then107, label %else108, !dbg !225

then107:                                          ; preds = %merge95
  %self110 = load i64, ptr %self, align 8, !dbg !225
  %call111 = call i64 @Parser.advance(i64 %self110), !dbg !225
  %self112 = load i64, ptr %self, align 8, !dbg !225
  %etag113 = call i64 @TokenKind.Minus(), !dbg !225
  %call114 = call i64 @Parser.check(i64 %self112, i64 %etag113), !dbg !225
  %cond115 = trunc i64 %call114 to i1, !dbg !225
  br i1 %cond115, label %then116, label %else117, !dbg !225

else108:                                          ; preds = %merge95
  %self170 = load i64, ptr %self, align 8, !dbg !223
  %self171 = load i64, ptr %self, align 8, !dbg !223
  %call172 = call i64 @Parser.cur_pos(i64 %self171), !dbg !223
  %call173 = call i64 @Parser.error(i64 %self170, i64 %call172, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !223
  %input_exprs174 = load i64, ptr %input_exprs, align 8, !dbg !223
  %struct175 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %field176 = getelementptr inbounds nuw { i64, i64 }, ptr %struct175, i32 0, i32 0, !dbg !223
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field176, align 8, !dbg !223
  %field177 = getelementptr inbounds nuw { i64, i64 }, ptr %struct175, i32 0, i32 1, !dbg !223
  store i64 %call, ptr %field177, align 8, !dbg !223
  %struct.i64178 = ptrtoint ptr %struct175 to i64, !dbg !223
  %enum.ptr179 = call ptr @Expr.IntLit(i64 %struct.i64178), !dbg !223
  %enum.i64180 = ptrtoint ptr %enum.ptr179 to i64, !dbg !223
  %call181 = call i64 @List.push(i64 %input_exprs174, i64 %enum.i64180), !dbg !223
  br label %merge109, !dbg !223

merge109:                                         ; preds = %else108, %merge128
  %ifval182 = phi i64 [ %ifval169, %merge128 ], [ %call181, %else108 ], !dbg !223
  %self183 = load i64, ptr %self, align 8, !dbg !223
  %call184 = call i64 @Parser.skip_newlines(i64 %self183), !dbg !223
  br label %merge78, !dbg !223

then116:                                          ; preds = %then107
  %self119 = load i64, ptr %self, align 8, !dbg !225
  %call120 = call i64 @Parser.advance(i64 %self119), !dbg !225
  br label %merge118, !dbg !225

else117:                                          ; preds = %then107
  br label %merge118, !dbg !225

merge118:                                         ; preds = %else117, %then116
  %ifval121 = phi i64 [ %call120, %then116 ], [ 0, %else117 ], !dbg !225
  %self122 = load i64, ptr %self, align 8, !dbg !225
  %etag123 = call i64 @TokenKind.Ident(), !dbg !225
  %call124 = call i64 @Parser.check(i64 %self122, i64 %etag123), !dbg !225
  %cond125 = trunc i64 %call124 to i1, !dbg !225
  br i1 %cond125, label %then126, label %else127, !dbg !225

then126:                                          ; preds = %merge118
  %self129 = load i64, ptr %self, align 8, !dbg !226
  %call130 = call i64 @Parser.advance_lexeme(i64 %self129), !dbg !226
  %vname = alloca i64, align 8, !dbg !226
  store i64 %call130, ptr %vname, align 8, !dbg !226
    #dbg_declare(ptr %vname, !176, !DIExpression(), !227)
  %input_exprs131 = load i64, ptr %input_exprs, align 8, !dbg !226
  %struct132 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !226
  %field133 = getelementptr inbounds nuw { i64, i64 }, ptr %struct132, i32 0, i32 0, !dbg !226
  store i64 %call130, ptr %field133, align 8, !dbg !226
  %field134 = getelementptr inbounds nuw { i64, i64 }, ptr %struct132, i32 0, i32 1, !dbg !226
  store i64 %call, ptr %field134, align 8, !dbg !226
  %struct.i64135 = ptrtoint ptr %struct132 to i64, !dbg !226
  %enum.ptr136 = call ptr @Expr.Ident(i64 %struct.i64135), !dbg !226
  %enum.i64137 = ptrtoint ptr %enum.ptr136 to i64, !dbg !226
  %call138 = call i64 @List.push(i64 %input_exprs131, i64 %enum.i64137), !dbg !226
  br label %merge128, !dbg !226

else127:                                          ; preds = %merge118
  %self139 = load i64, ptr %self, align 8, !dbg !226
  %etag140 = call i64 @TokenKind.IntLit(), !dbg !226
  %call141 = call i64 @Parser.check(i64 %self139, i64 %etag140), !dbg !226
  %cond142 = trunc i64 %call141 to i1, !dbg !226
  br i1 %cond142, label %then143, label %else144, !dbg !226

merge128:                                         ; preds = %merge145, %then126
  %ifval169 = phi i64 [ %call138, %then126 ], [ %ifval168, %merge145 ], !dbg !223
  br label %merge109, !dbg !223

then143:                                          ; preds = %else127
  %self146 = load i64, ptr %self, align 8, !dbg !223
  %call147 = call i64 @Parser.advance_lexeme(i64 %self146), !dbg !223
  %ival = alloca i64, align 8, !dbg !223
  store i64 %call147, ptr %ival, align 8, !dbg !223
    #dbg_declare(ptr %ival, !177, !DIExpression(), !228)
  %input_exprs148 = load i64, ptr %input_exprs, align 8, !dbg !223
  %struct149 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %field150 = getelementptr inbounds nuw { i64, i64 }, ptr %struct149, i32 0, i32 0, !dbg !223
  store i64 %call147, ptr %field150, align 8, !dbg !223
  %field151 = getelementptr inbounds nuw { i64, i64 }, ptr %struct149, i32 0, i32 1, !dbg !223
  store i64 %call, ptr %field151, align 8, !dbg !223
  %struct.i64152 = ptrtoint ptr %struct149 to i64, !dbg !223
  %enum.ptr153 = call ptr @Expr.IntLit(i64 %struct.i64152), !dbg !223
  %enum.i64154 = ptrtoint ptr %enum.ptr153 to i64, !dbg !223
  %call155 = call i64 @List.push(i64 %input_exprs148, i64 %enum.i64154), !dbg !223
  br label %merge145, !dbg !223

else144:                                          ; preds = %else127
  %self156 = load i64, ptr %self, align 8, !dbg !223
  %self157 = load i64, ptr %self, align 8, !dbg !223
  %call158 = call i64 @Parser.cur_pos(i64 %self157), !dbg !223
  %call159 = call i64 @Parser.error(i64 %self156, i64 %call158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !223
  %input_exprs160 = load i64, ptr %input_exprs, align 8, !dbg !223
  %struct161 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %field162 = getelementptr inbounds nuw { i64, i64 }, ptr %struct161, i32 0, i32 0, !dbg !223
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field162, align 8, !dbg !223
  %field163 = getelementptr inbounds nuw { i64, i64 }, ptr %struct161, i32 0, i32 1, !dbg !223
  store i64 %call, ptr %field163, align 8, !dbg !223
  %struct.i64164 = ptrtoint ptr %struct161 to i64, !dbg !223
  %enum.ptr165 = call ptr @Expr.IntLit(i64 %struct.i64164), !dbg !223
  %enum.i64166 = ptrtoint ptr %enum.ptr165 to i64, !dbg !223
  %call167 = call i64 @List.push(i64 %input_exprs160, i64 %enum.i64166), !dbg !223
  br label %merge145, !dbg !223

merge145:                                         ; preds = %else144, %then143
  %ifval168 = phi i64 [ %call155, %then143 ], [ %call167, %else144 ], !dbg !223
  br label %merge128, !dbg !223

then189:                                          ; preds = %else77
  %self192 = load i64, ptr %self, align 8, !dbg !229
  %call193 = call i64 @Parser.advance_lexeme(i64 %self192), !dbg !229
  %directive = alloca i64, align 8, !dbg !229
  store i64 %call193, ptr %directive, align 8, !dbg !229
    #dbg_declare(ptr %directive, !178, !DIExpression(), !230)
  %call194 = call i64 @str_eq(i64 %call193, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !229
  %eq195 = icmp eq i64 %call194, 1, !dbg !229
  %eq.i64196 = zext i1 %eq195 to i64, !dbg !229
  %cond197 = trunc i64 %eq.i64196 to i1, !dbg !229
  br i1 %cond197, label %then198, label %else199, !dbg !229

else190:                                          ; preds = %else77
  %self362 = load i64, ptr %self, align 8, !dbg !217
  %self363 = load i64, ptr %self, align 8, !dbg !217
  %call364 = call i64 @Parser.cur_pos(i64 %self363), !dbg !217
  %call365 = call i64 @Parser.error(i64 %self362, i64 %call364, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !217
  %self366 = load i64, ptr %self, align 8, !dbg !217
  %call367 = call i64 @Parser.advance(i64 %self366), !dbg !217
  %self368 = load i64, ptr %self, align 8, !dbg !217
  %call369 = call i64 @Parser.skip_newlines(i64 %self368), !dbg !217
  br label %merge191, !dbg !217

merge191:                                         ; preds = %else190, %merge200
  %ifval370 = phi i64 [ %ifval361, %merge200 ], [ %call369, %else190 ], !dbg !217
  br label %merge78, !dbg !217

then198:                                          ; preds = %then189
  store i64 1, ptr %is_volatile, align 8, !dbg !231
  %self201 = load i64, ptr %self, align 8, !dbg !231
  %call202 = call i64 @Parser.skip_newlines(i64 %self201), !dbg !231
  br label %merge200, !dbg !231

else199:                                          ; preds = %then189
  %call203 = call i64 @str_eq(i64 %call193, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !231
  %eq204 = icmp eq i64 %call203, 1, !dbg !231
  %eq.i64205 = zext i1 %eq204 to i64, !dbg !231
  %cond206 = trunc i64 %eq.i64205 to i1, !dbg !231
  br i1 %cond206, label %then207, label %else208, !dbg !231

merge200:                                         ; preds = %merge209, %then198
  %ifval361 = phi i64 [ %call202, %then198 ], [ %ifval360, %merge209 ], !dbg !217
  br label %merge191, !dbg !217

then207:                                          ; preds = %else199
  %self210 = load i64, ptr %self, align 8, !dbg !232
  %a.ptr211 = inttoptr i64 %self210 to ptr, !dbg !232
  %call212 = call ptr @Parser.parse_asm_register_class(ptr %a.ptr211), !dbg !232
  %r.nat213 = ptrtoint ptr %call212 to i64, !dbg !232
  %out_class = alloca i64, align 8, !dbg !232
  store i64 %r.nat213, ptr %out_class, align 8, !dbg !232
    #dbg_declare(ptr %out_class, !179, !DIExpression(), !233)
  %n_outputs214 = load i64, ptr %n_outputs, align 8, !dbg !232
  %eq215 = icmp eq i64 %n_outputs214, 0, !dbg !232
  %eq.i64216 = zext i1 %eq215 to i64, !dbg !232
  %cond217 = trunc i64 %eq.i64216 to i1, !dbg !232
  br i1 %cond217, label %then218, label %else219, !dbg !232

else208:                                          ; preds = %else199
  %call247 = call i64 @str_eq(i64 %call193, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !234
  %eq248 = icmp eq i64 %call247, 1, !dbg !234
  %eq.i64249 = zext i1 %eq248 to i64, !dbg !234
  %cond250 = trunc i64 %eq.i64249 to i1, !dbg !234
  br i1 %cond250, label %then251, label %else252, !dbg !234

merge209:                                         ; preds = %merge253, %merge231
  %ifval360 = phi i64 [ %call246, %merge231 ], [ %ifval359, %merge253 ], !dbg !217
  br label %merge200, !dbg !217

then218:                                          ; preds = %then207
  %a.ptr221 = inttoptr i64 %r.nat213 to ptr, !dbg !235
  %call222 = call ptr @asm_build_output_constraint(ptr %a.ptr221), !dbg !235
  %r.nat223 = ptrtoint ptr %call222 to i64, !dbg !235
  store i64 %r.nat223, ptr %out_constraint, align 8, !dbg !235
  store i64 1, ptr %n_outputs, align 8, !dbg !236
  br label %merge220, !dbg !236

else219:                                          ; preds = %then207
  br label %merge220, !dbg !236

merge220:                                         ; preds = %else219, %then218
  %ifval224 = phi i64 [ 1, %then218 ], [ 0, %else219 ], !dbg !236
  %self225 = load i64, ptr %self, align 8, !dbg !236
  %etag226 = call i64 @TokenKind.Arrow(), !dbg !236
  %call227 = call i64 @Parser.check(i64 %self225, i64 %etag226), !dbg !236
  %cond228 = trunc i64 %call227 to i1, !dbg !236
  br i1 %cond228, label %then229, label %else230, !dbg !236

then229:                                          ; preds = %merge220
  %self232 = load i64, ptr %self, align 8, !dbg !236
  %call233 = call i64 @Parser.advance(i64 %self232), !dbg !236
  %self234 = load i64, ptr %self, align 8, !dbg !236
  %etag235 = call i64 @TokenKind.Ident(), !dbg !236
  %call236 = call i64 @Parser.check(i64 %self234, i64 %etag235), !dbg !236
  %cond237 = trunc i64 %call236 to i1, !dbg !236
  br i1 %cond237, label %then238, label %else239, !dbg !236

else230:                                          ; preds = %merge220
  br label %merge231, !dbg !234

merge231:                                         ; preds = %else230, %merge240
  %ifval244 = phi i64 [ %ifval243, %merge240 ], [ 0, %else230 ], !dbg !234
  %self245 = load i64, ptr %self, align 8, !dbg !234
  %call246 = call i64 @Parser.skip_newlines(i64 %self245), !dbg !234
  br label %merge209, !dbg !234

then238:                                          ; preds = %then229
  %self241 = load i64, ptr %self, align 8, !dbg !234
  %call242 = call i64 @Parser.advance_lexeme(i64 %self241), !dbg !234
  store i64 %call242, ptr %out_var_name, align 8, !dbg !234
  br label %merge240, !dbg !234

else239:                                          ; preds = %then229
  br label %merge240, !dbg !234

merge240:                                         ; preds = %else239, %then238
  %ifval243 = phi i64 [ %call242, %then238 ], [ 0, %else239 ], !dbg !234
  br label %merge231, !dbg !234

then251:                                          ; preds = %else208
  %self254 = load i64, ptr %self, align 8, !dbg !234
  %a.ptr255 = inttoptr i64 %self254 to ptr, !dbg !234
  call void @Parser.skip_asm_operand_tokens(ptr %a.ptr255), !dbg !234
  %self256 = load i64, ptr %self, align 8, !dbg !234
  %call257 = call i64 @Parser.skip_newlines(i64 %self256), !dbg !234
  br label %merge253, !dbg !234

else252:                                          ; preds = %else208
  %call258 = call i64 @str_eq(i64 %call193, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !234
  %eq259 = icmp eq i64 %call258, 1, !dbg !234
  %eq.i64260 = zext i1 %eq259 to i64, !dbg !234
  %or.l = trunc i64 %eq.i64260 to i1, !dbg !234
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !234

merge253:                                         ; preds = %merge267, %then251
  %ifval359 = phi i64 [ %call257, %then251 ], [ %ifval358, %merge267 ], !dbg !217
  br label %merge209, !dbg !217

or.rhs:                                           ; preds = %else252
  %call261 = call i64 @str_eq(i64 %call193, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !234
  %eq262 = icmp eq i64 %call261, 1, !dbg !234
  %eq.i64263 = zext i1 %eq262 to i64, !dbg !234
  br label %or.merge, !dbg !234

or.merge:                                         ; preds = %or.rhs, %else252
  %or = phi i64 [ 1, %else252 ], [ %eq.i64263, %or.rhs ], !dbg !234
  %cond264 = trunc i64 %or to i1, !dbg !234
  br i1 %cond264, label %then265, label %else266, !dbg !234

then265:                                          ; preds = %or.merge
  %self268 = load i64, ptr %self, align 8, !dbg !234
  %etag269 = call i64 @TokenKind.LParen(), !dbg !234
  %call270 = call i64 @Parser.check(i64 %self268, i64 %etag269), !dbg !234
  %cond271 = trunc i64 %call270 to i1, !dbg !234
  br i1 %cond271, label %then272, label %else273, !dbg !234

else266:                                          ; preds = %or.merge
  %self350 = load i64, ptr %self, align 8, !dbg !217
  %self351 = load i64, ptr %self, align 8, !dbg !217
  %call352 = call i64 @Parser.cur_pos(i64 %self351), !dbg !217
  %call353 = call i64 @Parser.error(i64 %self350, i64 %call352, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !217
  %self354 = load i64, ptr %self, align 8, !dbg !217
  %call355 = call i64 @Parser.advance(i64 %self354), !dbg !217
  %self356 = load i64, ptr %self, align 8, !dbg !217
  %call357 = call i64 @Parser.skip_newlines(i64 %self356), !dbg !217
  br label %merge267, !dbg !217

merge267:                                         ; preds = %else266, %merge274
  %ifval358 = phi i64 [ %call349, %merge274 ], [ %call357, %else266 ], !dbg !217
  br label %merge253, !dbg !217

then272:                                          ; preds = %then265
  %self275 = load i64, ptr %self, align 8, !dbg !234
  %call276 = call i64 @Parser.advance(i64 %self275), !dbg !234
  br label %while.cond277, !dbg !237

else273:                                          ; preds = %then265
  br label %merge274, !dbg !217

merge274:                                         ; preds = %else273, %merge343
  %ifval347 = phi i64 [ %ifval346, %merge343 ], [ 0, %else273 ], !dbg !217
  %self348 = load i64, ptr %self, align 8, !dbg !217
  %call349 = call i64 @Parser.skip_newlines(i64 %self348), !dbg !217
  br label %merge267, !dbg !217

while.cond277:                                    ; preds = %merge301, %then272
  %self280 = load i64, ptr %self, align 8, !dbg !237
  %etag281 = call i64 @TokenKind.RParen(), !dbg !237
  %call282 = call i64 @Parser.check(i64 %self280, i64 %etag281), !dbg !237
  %not.cmp283 = icmp eq i64 %call282, 0, !dbg !237
  %not284 = zext i1 %not.cmp283 to i64, !dbg !237
  %and.l285 = trunc i64 %not284 to i1, !dbg !237
  br i1 %and.l285, label %and.rhs286, label %and.merge287, !dbg !237

while.body278:                                    ; preds = %and.merge287
  %self295 = load i64, ptr %self, align 8, !dbg !237
  %etag296 = call i64 @TokenKind.Comma(), !dbg !237
  %call297 = call i64 @Parser.check(i64 %self295, i64 %etag296), !dbg !237
  %cond298 = trunc i64 %call297 to i1, !dbg !237
  br i1 %cond298, label %then299, label %else300, !dbg !237

while.end279:                                     ; preds = %and.merge287
  %self337 = load i64, ptr %self, align 8, !dbg !217
  %etag338 = call i64 @TokenKind.RParen(), !dbg !217
  %call339 = call i64 @Parser.check(i64 %self337, i64 %etag338), !dbg !217
  %cond340 = trunc i64 %call339 to i1, !dbg !217
  br i1 %cond340, label %then341, label %else342, !dbg !217

and.rhs286:                                       ; preds = %while.cond277
  %self288 = load i64, ptr %self, align 8, !dbg !237
  %call289 = call i64 @Parser.at_end(i64 %self288), !dbg !237
  %not.cmp290 = icmp eq i64 %call289, 0, !dbg !237
  %not291 = zext i1 %not.cmp290 to i64, !dbg !237
  %and.r292 = trunc i64 %not291 to i1, !dbg !237
  br label %and.merge287, !dbg !237

and.merge287:                                     ; preds = %and.rhs286, %while.cond277
  %and293 = phi i64 [ 0, %while.cond277 ], [ %not291, %and.rhs286 ], !dbg !237
  %cond294 = trunc i64 %and293 to i1, !dbg !237
  br i1 %cond294, label %while.body278, label %while.end279, !dbg !237

then299:                                          ; preds = %while.body278
  %self302 = load i64, ptr %self, align 8, !dbg !237
  %call303 = call i64 @Parser.advance(i64 %self302), !dbg !237
  br label %merge301, !dbg !237

else300:                                          ; preds = %while.body278
  %self304 = load i64, ptr %self, align 8, !dbg !237
  %etag305 = call i64 @TokenKind.Ident(), !dbg !237
  %call306 = call i64 @Parser.check(i64 %self304, i64 %etag305), !dbg !237
  %cond307 = trunc i64 %call306 to i1, !dbg !237
  br i1 %cond307, label %then308, label %else309, !dbg !237

merge301:                                         ; preds = %merge310, %then299
  %ifval336 = phi i64 [ %call303, %then299 ], [ %ifval335, %merge310 ], !dbg !217
  br label %while.cond277, !dbg !217

then308:                                          ; preds = %else300
  %self311 = load i64, ptr %self, align 8, !dbg !238
  %call312 = call i64 @Parser.advance_lexeme(i64 %self311), !dbg !238
  %cname = alloca i64, align 8, !dbg !238
  store i64 %call312, ptr %cname, align 8, !dbg !238
    #dbg_declare(ptr %cname, !180, !DIExpression(), !239)
  %a.ptr313 = inttoptr i64 %call312 to ptr, !dbg !240
  %call314 = call ptr @vela_asm_wrap_brace(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), ptr %a.ptr313), !dbg !240
  %r.nat315 = ptrtoint ptr %call314 to i64, !dbg !240
  %cc = alloca i64, align 8, !dbg !240
  store i64 %r.nat315, ptr %cc, align 8, !dbg !240
    #dbg_declare(ptr %cc, !181, !DIExpression(), !241)
  %clobber_constraint316 = load ptr, ptr %clobber_constraint, align 8, !dbg !240
  %v.i64317 = ptrtoint ptr %clobber_constraint316 to i64, !dbg !240
  %a.ptr318 = inttoptr i64 %v.i64317 to ptr, !dbg !240
  %call319 = call i64 @strlen(ptr %a.ptr318), !dbg !240
  %gt320 = icmp sgt i64 %call319, 0, !dbg !240
  %gt.i64321 = zext i1 %gt320 to i64, !dbg !240
  %cond322 = trunc i64 %gt.i64321 to i1, !dbg !240
  br i1 %cond322, label %then323, label %else324, !dbg !240

else309:                                          ; preds = %else300
  %self333 = load i64, ptr %self, align 8, !dbg !217
  %call334 = call i64 @Parser.advance(i64 %self333), !dbg !217
  br label %merge310, !dbg !217

merge310:                                         ; preds = %else309, %merge325
  %ifval335 = phi i64 [ %ifval332, %merge325 ], [ %call334, %else309 ], !dbg !217
  br label %merge301, !dbg !217

then323:                                          ; preds = %then308
  %clobber_constraint326 = load ptr, ptr %clobber_constraint, align 8, !dbg !242
  %v.i64327 = ptrtoint ptr %clobber_constraint326 to i64, !dbg !242
  %a.ptr328 = inttoptr i64 %v.i64327 to ptr, !dbg !242
  %a.ptr329 = inttoptr i64 %r.nat315 to ptr, !dbg !242
  %call330 = call ptr @vela_asm_comma_join(ptr %a.ptr328, ptr %a.ptr329), !dbg !242
  %r.nat331 = ptrtoint ptr %call330 to i64, !dbg !242
  store i64 %r.nat331, ptr %clobber_constraint, align 8, !dbg !242
  br label %merge325, !dbg !242

else324:                                          ; preds = %then308
  store i64 %r.nat315, ptr %clobber_constraint, align 8, !dbg !217
  br label %merge325, !dbg !217

merge325:                                         ; preds = %else324, %then323
  %ifval332 = phi i64 [ %r.nat331, %then323 ], [ %r.nat315, %else324 ], !dbg !217
  br label %merge310, !dbg !217

then341:                                          ; preds = %while.end279
  %self344 = load i64, ptr %self, align 8, !dbg !217
  %call345 = call i64 @Parser.advance(i64 %self344), !dbg !217
  br label %merge343, !dbg !217

else342:                                          ; preds = %while.end279
  br label %merge343, !dbg !217

merge343:                                         ; preds = %else342, %then341
  %ifval346 = phi i64 [ %call345, %then341 ], [ 0, %else342 ], !dbg !217
  br label %merge274, !dbg !217

then382:                                          ; preds = %while.end
  %constraints385 = load ptr, ptr %constraints, align 8, !dbg !212
  %v.i64386 = ptrtoint ptr %constraints385 to i64, !dbg !212
  %a.ptr387 = inttoptr i64 %v.i64386 to ptr, !dbg !212
  %call388 = call i64 @strlen(ptr %a.ptr387), !dbg !212
  %gt389 = icmp sgt i64 %call388, 0, !dbg !212
  %gt.i64390 = zext i1 %gt389 to i64, !dbg !212
  %cond391 = trunc i64 %gt.i64390 to i1, !dbg !212
  br i1 %cond391, label %then392, label %else393, !dbg !212

else383:                                          ; preds = %while.end
  br label %merge384, !dbg !243

merge384:                                         ; preds = %else383, %merge394
  %ifval406 = phi i64 [ %ifval405, %merge394 ], [ 0, %else383 ], !dbg !243
  %clobber_constraint407 = load ptr, ptr %clobber_constraint, align 8, !dbg !243
  %v.i64408 = ptrtoint ptr %clobber_constraint407 to i64, !dbg !243
  %a.ptr409 = inttoptr i64 %v.i64408 to ptr, !dbg !243
  %call410 = call i64 @strlen(ptr %a.ptr409), !dbg !243
  %gt411 = icmp sgt i64 %call410, 0, !dbg !243
  %gt.i64412 = zext i1 %gt411 to i64, !dbg !243
  %cond413 = trunc i64 %gt.i64412 to i1, !dbg !243
  br i1 %cond413, label %then414, label %else415, !dbg !243

then392:                                          ; preds = %then382
  %constraints395 = load ptr, ptr %constraints, align 8, !dbg !244
  %v.i64396 = ptrtoint ptr %constraints395 to i64, !dbg !244
  %in_constraint397 = load ptr, ptr %in_constraint, align 8, !dbg !244
  %v.i64398 = ptrtoint ptr %in_constraint397 to i64, !dbg !244
  %a.ptr399 = inttoptr i64 %v.i64396 to ptr, !dbg !244
  %a.ptr400 = inttoptr i64 %v.i64398 to ptr, !dbg !244
  %call401 = call ptr @vela_asm_comma_join(ptr %a.ptr399, ptr %a.ptr400), !dbg !244
  %r.nat402 = ptrtoint ptr %call401 to i64, !dbg !244
  store i64 %r.nat402, ptr %constraints, align 8, !dbg !244
  br label %merge394, !dbg !244

else393:                                          ; preds = %then382
  %in_constraint403 = load ptr, ptr %in_constraint, align 8, !dbg !243
  %v.i64404 = ptrtoint ptr %in_constraint403 to i64, !dbg !243
  store i64 %v.i64404, ptr %constraints, align 8, !dbg !243
  br label %merge394, !dbg !243

merge394:                                         ; preds = %else393, %then392
  %ifval405 = phi i64 [ %r.nat402, %then392 ], [ %v.i64404, %else393 ], !dbg !243
  br label %merge384, !dbg !243

then414:                                          ; preds = %merge384
  %constraints417 = load ptr, ptr %constraints, align 8, !dbg !243
  %v.i64418 = ptrtoint ptr %constraints417 to i64, !dbg !243
  %a.ptr419 = inttoptr i64 %v.i64418 to ptr, !dbg !243
  %call420 = call i64 @strlen(ptr %a.ptr419), !dbg !243
  %gt421 = icmp sgt i64 %call420, 0, !dbg !243
  %gt.i64422 = zext i1 %gt421 to i64, !dbg !243
  %cond423 = trunc i64 %gt.i64422 to i1, !dbg !243
  br i1 %cond423, label %then424, label %else425, !dbg !243

else415:                                          ; preds = %merge384
  br label %merge416, !dbg !245

merge416:                                         ; preds = %else415, %merge426
  %ifval438 = phi i64 [ %ifval437, %merge426 ], [ 0, %else415 ], !dbg !245
  %self439 = load i64, ptr %self, align 8, !dbg !245
  %etag440 = call i64 @TokenKind.RBrace(), !dbg !245
  %call441 = call i64 @Parser.check(i64 %self439, i64 %etag440), !dbg !245
  %cond442 = trunc i64 %call441 to i1, !dbg !245
  br i1 %cond442, label %then443, label %else444, !dbg !245

then424:                                          ; preds = %then414
  %constraints427 = load ptr, ptr %constraints, align 8, !dbg !246
  %v.i64428 = ptrtoint ptr %constraints427 to i64, !dbg !246
  %clobber_constraint429 = load ptr, ptr %clobber_constraint, align 8, !dbg !246
  %v.i64430 = ptrtoint ptr %clobber_constraint429 to i64, !dbg !246
  %a.ptr431 = inttoptr i64 %v.i64428 to ptr, !dbg !246
  %a.ptr432 = inttoptr i64 %v.i64430 to ptr, !dbg !246
  %call433 = call ptr @vela_asm_comma_join(ptr %a.ptr431, ptr %a.ptr432), !dbg !246
  %r.nat434 = ptrtoint ptr %call433 to i64, !dbg !246
  store i64 %r.nat434, ptr %constraints, align 8, !dbg !246
  br label %merge426, !dbg !246

else425:                                          ; preds = %then414
  %clobber_constraint435 = load ptr, ptr %clobber_constraint, align 8, !dbg !245
  %v.i64436 = ptrtoint ptr %clobber_constraint435 to i64, !dbg !245
  store i64 %v.i64436, ptr %constraints, align 8, !dbg !245
  br label %merge426, !dbg !245

merge426:                                         ; preds = %else425, %then424
  %ifval437 = phi i64 [ %r.nat434, %then424 ], [ %v.i64436, %else425 ], !dbg !245
  br label %merge416, !dbg !245

then443:                                          ; preds = %merge416
  %self446 = load i64, ptr %self, align 8, !dbg !245
  %call447 = call i64 @Parser.advance(i64 %self446), !dbg !245
  br label %merge445, !dbg !245

else444:                                          ; preds = %merge416
  br label %merge445, !dbg !245

merge445:                                         ; preds = %else444, %then443
  %ifval448 = phi i64 [ %call447, %then443 ], [ 0, %else444 ], !dbg !245
  %self449 = load i64, ptr %self, align 8, !dbg !245
  %etag450 = call i64 @TokenKind.Newline(), !dbg !245
  %call451 = call i64 @Parser.check(i64 %self449, i64 %etag450), !dbg !245
  %cond452 = trunc i64 %call451 to i1, !dbg !245
  br i1 %cond452, label %then453, label %else454, !dbg !245

then453:                                          ; preds = %merge445
  %self456 = load i64, ptr %self, align 8, !dbg !245
  %call457 = call i64 @Parser.advance(i64 %self456), !dbg !245
  br label %merge455, !dbg !245

else454:                                          ; preds = %merge445
  br label %merge455, !dbg !245

merge455:                                         ; preds = %else454, %then453
  %ifval458 = phi i64 [ %call457, %then453 ], [ 0, %else454 ], !dbg !245
  %vol_str = alloca ptr, align 8, !dbg !247
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %vol_str, align 8, !dbg !247
    #dbg_declare(ptr %vol_str, !183, !DIExpression(), !248)
  %is_volatile459 = load i64, ptr %is_volatile, align 8, !dbg !247
  %eq460 = icmp eq i64 %is_volatile459, 1, !dbg !247
  %eq.i64461 = zext i1 %eq460 to i64, !dbg !247
  %cond462 = trunc i64 %eq.i64461 to i1, !dbg !247
  br i1 %cond462, label %then463, label %else464, !dbg !247

then463:                                          ; preds = %merge455
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %vol_str, align 8, !dbg !249
  br label %merge465, !dbg !249

else464:                                          ; preds = %merge455
  br label %merge465, !dbg !249

merge465:                                         ; preds = %else464, %then463
  %ifval466 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), %then463 ], [ 0, %else464 ], !dbg !249
  %n_out_str = alloca ptr, align 8, !dbg !250
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %n_out_str, align 8, !dbg !250
    #dbg_declare(ptr %n_out_str, !184, !DIExpression(), !251)
  %n_outputs467 = load i64, ptr %n_outputs, align 8, !dbg !250
  %gt468 = icmp sgt i64 %n_outputs467, 0, !dbg !250
  %gt.i64469 = zext i1 %gt468 to i64, !dbg !250
  %cond470 = trunc i64 %gt.i64469 to i1, !dbg !250
  br i1 %cond470, label %then471, label %else472, !dbg !250

then471:                                          ; preds = %merge465
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %n_out_str, align 8, !dbg !252
  br label %merge473, !dbg !252

else472:                                          ; preds = %merge465
  br label %merge473, !dbg !252

merge473:                                         ; preds = %else472, %then471
  %ifval474 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), %then471 ], [ 0, %else472 ], !dbg !252
  %args = alloca i64, align 8, !dbg !253
  %call475 = call i64 @List.new(), !dbg !253
  store i64 %call475, ptr %args, align 8, !dbg !253
    #dbg_declare(ptr %args, !185, !DIExpression(), !254)
  %args476 = load i64, ptr %args, align 8, !dbg !253
  %struct477 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %arch478 = load ptr, ptr %arch, align 8, !dbg !253
  %v.i64479 = ptrtoint ptr %arch478 to i64, !dbg !253
  %field480 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct477, i32 0, i32 0, !dbg !253
  store i64 %v.i64479, ptr %field480, align 8, !dbg !253
  %field481 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct477, i32 0, i32 1, !dbg !253
  store i64 %call, ptr %field481, align 8, !dbg !253
  %field482 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct477, i32 0, i32 2, !dbg !253
  store i64 1, ptr %field482, align 8, !dbg !253
  %field483 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct477, i32 0, i32 3, !dbg !253
  store i64 0, ptr %field483, align 8, !dbg !253
  %struct.i64484 = ptrtoint ptr %struct477 to i64, !dbg !253
  %enum.ptr485 = call ptr @Expr.StringLit(i64 %struct.i64484), !dbg !253
  %enum.i64486 = ptrtoint ptr %enum.ptr485 to i64, !dbg !253
  %call487 = call i64 @List.push(i64 %args476, i64 %enum.i64486), !dbg !253
  %args488 = load i64, ptr %args, align 8, !dbg !253
  %struct489 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %template490 = load ptr, ptr %template, align 8, !dbg !253
  %v.i64491 = ptrtoint ptr %template490 to i64, !dbg !253
  %field492 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct489, i32 0, i32 0, !dbg !253
  store i64 %v.i64491, ptr %field492, align 8, !dbg !253
  %field493 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct489, i32 0, i32 1, !dbg !253
  store i64 %call, ptr %field493, align 8, !dbg !253
  %field494 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct489, i32 0, i32 2, !dbg !253
  store i64 1, ptr %field494, align 8, !dbg !253
  %field495 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct489, i32 0, i32 3, !dbg !253
  store i64 0, ptr %field495, align 8, !dbg !253
  %struct.i64496 = ptrtoint ptr %struct489 to i64, !dbg !253
  %enum.ptr497 = call ptr @Expr.StringLit(i64 %struct.i64496), !dbg !253
  %enum.i64498 = ptrtoint ptr %enum.ptr497 to i64, !dbg !253
  %call499 = call i64 @List.push(i64 %args488, i64 %enum.i64498), !dbg !253
  %args500 = load i64, ptr %args, align 8, !dbg !253
  %struct501 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %constraints502 = load ptr, ptr %constraints, align 8, !dbg !253
  %v.i64503 = ptrtoint ptr %constraints502 to i64, !dbg !253
  %field504 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct501, i32 0, i32 0, !dbg !253
  store i64 %v.i64503, ptr %field504, align 8, !dbg !253
  %field505 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct501, i32 0, i32 1, !dbg !253
  store i64 %call, ptr %field505, align 8, !dbg !253
  %field506 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct501, i32 0, i32 2, !dbg !253
  store i64 1, ptr %field506, align 8, !dbg !253
  %field507 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct501, i32 0, i32 3, !dbg !253
  store i64 0, ptr %field507, align 8, !dbg !253
  %struct.i64508 = ptrtoint ptr %struct501 to i64, !dbg !253
  %enum.ptr509 = call ptr @Expr.StringLit(i64 %struct.i64508), !dbg !253
  %enum.i64510 = ptrtoint ptr %enum.ptr509 to i64, !dbg !253
  %call511 = call i64 @List.push(i64 %args500, i64 %enum.i64510), !dbg !253
  %args512 = load i64, ptr %args, align 8, !dbg !253
  %struct513 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %n_out_str514 = load ptr, ptr %n_out_str, align 8, !dbg !253
  %v.i64515 = ptrtoint ptr %n_out_str514 to i64, !dbg !253
  %field516 = getelementptr inbounds nuw { i64, i64 }, ptr %struct513, i32 0, i32 0, !dbg !253
  store i64 %v.i64515, ptr %field516, align 8, !dbg !253
  %field517 = getelementptr inbounds nuw { i64, i64 }, ptr %struct513, i32 0, i32 1, !dbg !253
  store i64 %call, ptr %field517, align 8, !dbg !253
  %struct.i64518 = ptrtoint ptr %struct513 to i64, !dbg !253
  %enum.ptr519 = call ptr @Expr.IntLit(i64 %struct.i64518), !dbg !253
  %enum.i64520 = ptrtoint ptr %enum.ptr519 to i64, !dbg !253
  %call521 = call i64 @List.push(i64 %args512, i64 %enum.i64520), !dbg !253
  %args522 = load i64, ptr %args, align 8, !dbg !253
  %struct523 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %vol_str524 = load ptr, ptr %vol_str, align 8, !dbg !253
  %v.i64525 = ptrtoint ptr %vol_str524 to i64, !dbg !253
  %field526 = getelementptr inbounds nuw { i64, i64 }, ptr %struct523, i32 0, i32 0, !dbg !253
  store i64 %v.i64525, ptr %field526, align 8, !dbg !253
  %field527 = getelementptr inbounds nuw { i64, i64 }, ptr %struct523, i32 0, i32 1, !dbg !253
  store i64 %call, ptr %field527, align 8, !dbg !253
  %struct.i64528 = ptrtoint ptr %struct523 to i64, !dbg !253
  %enum.ptr529 = call ptr @Expr.IntLit(i64 %struct.i64528), !dbg !253
  %enum.i64530 = ptrtoint ptr %enum.ptr529 to i64, !dbg !253
  %call531 = call i64 @List.push(i64 %args522, i64 %enum.i64530), !dbg !253
  %args532 = load i64, ptr %args, align 8, !dbg !253
  %struct533 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %out_var_name534 = load ptr, ptr %out_var_name, align 8, !dbg !253
  %v.i64535 = ptrtoint ptr %out_var_name534 to i64, !dbg !253
  %field536 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct533, i32 0, i32 0, !dbg !253
  store i64 %v.i64535, ptr %field536, align 8, !dbg !253
  %field537 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct533, i32 0, i32 1, !dbg !253
  store i64 %call, ptr %field537, align 8, !dbg !253
  %field538 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct533, i32 0, i32 2, !dbg !253
  store i64 1, ptr %field538, align 8, !dbg !253
  %field539 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct533, i32 0, i32 3, !dbg !253
  store i64 0, ptr %field539, align 8, !dbg !253
  %struct.i64540 = ptrtoint ptr %struct533 to i64, !dbg !253
  %enum.ptr541 = call ptr @Expr.StringLit(i64 %struct.i64540), !dbg !253
  %enum.i64542 = ptrtoint ptr %enum.ptr541 to i64, !dbg !253
  %call543 = call i64 @List.push(i64 %args532, i64 %enum.i64542), !dbg !253
  %ii = alloca i64, align 8, !dbg !255
  store i64 0, ptr %ii, align 8, !dbg !255
    #dbg_declare(ptr %ii, !186, !DIExpression(), !256)
  %input_exprs544 = load i64, ptr %input_exprs, align 8, !dbg !257
  %call545 = call i64 @List.len(i64 %input_exprs544), !dbg !257
  %in_count = alloca i64, align 8, !dbg !257
  store i64 %call545, ptr %in_count, align 8, !dbg !257
    #dbg_declare(ptr %in_count, !187, !DIExpression(), !258)
  br label %while.cond546, !dbg !259

while.cond546:                                    ; preds = %while.body547, %merge473
  %ii549 = load i64, ptr %ii, align 8, !dbg !259
  %lt = icmp slt i64 %ii549, %call545, !dbg !259
  %lt.i64 = zext i1 %lt to i64, !dbg !259
  %cond550 = trunc i64 %lt.i64 to i1, !dbg !259
  br i1 %cond550, label %while.body547, label %while.end548, !dbg !259

while.body547:                                    ; preds = %while.cond546
  %args551 = load i64, ptr %args, align 8, !dbg !259
  %input_exprs552 = load i64, ptr %input_exprs, align 8, !dbg !259
  %ii553 = load i64, ptr %ii, align 8, !dbg !259
  %idx = call i64 @List.__index(i64 %input_exprs552, i64 %ii553), !dbg !259
  %call554 = call i64 @List.push(i64 %args551, i64 %idx), !dbg !259
  %ii555 = load i64, ptr %ii, align 8, !dbg !260
  %add = add i64 %ii555, 1, !dbg !260
  store i64 %add, ptr %ii, align 8, !dbg !260
  br label %while.cond546, !dbg !260

while.end548:                                     ; preds = %while.cond546
  %struct556 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %struct557 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %field558 = getelementptr inbounds nuw { i64, i64 }, ptr %struct557, i32 0, i32 0, !dbg !261
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %field558, align 8, !dbg !261
  %field559 = getelementptr inbounds nuw { i64, i64 }, ptr %struct557, i32 0, i32 1, !dbg !261
  store i64 %call, ptr %field559, align 8, !dbg !261
  %struct.i64560 = ptrtoint ptr %struct557 to i64, !dbg !261
  %enum.ptr561 = call ptr @Expr.Ident(i64 %struct.i64560), !dbg !261
  %enum.i64562 = ptrtoint ptr %enum.ptr561 to i64, !dbg !261
  %field563 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct556, i32 0, i32 0, !dbg !261
  store i64 %enum.i64562, ptr %field563, align 8, !dbg !261
  %field564 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct556, i32 0, i32 1, !dbg !261
  store i64 %call, ptr %field564, align 8, !dbg !261
  %args565 = load i64, ptr %args, align 8, !dbg !261
  %field566 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct556, i32 0, i32 2, !dbg !261
  store i64 %args565, ptr %field566, align 8, !dbg !261
  %field567 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct556, i32 0, i32 3, !dbg !261
  store i64 %call, ptr %field567, align 8, !dbg !261
  %call568 = call i64 @List.new(), !dbg !261
  %field569 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct556, i32 0, i32 4, !dbg !261
  store i64 %call568, ptr %field569, align 8, !dbg !261
  %struct.i64570 = ptrtoint ptr %struct556 to i64, !dbg !261
  %enum.ptr571 = call ptr @Expr.Call(i64 %struct.i64570), !dbg !261
  %enum.i64572 = ptrtoint ptr %enum.ptr571 to i64, !dbg !261
  %call573 = alloca i64, align 8, !dbg !261
  store i64 %enum.i64572, ptr %call573, align 8, !dbg !261
    #dbg_declare(ptr %call573, !188, !DIExpression(), !262)
  %struct574 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !263
  %field575 = getelementptr inbounds nuw { i64 }, ptr %struct574, i32 0, i32 0, !dbg !263
  store i64 %enum.i64572, ptr %field575, align 8, !dbg !263
  %struct.i64576 = ptrtoint ptr %struct574 to i64, !dbg !263
  %enum.ptr577 = call ptr @Stmt.Expr(i64 %struct.i64576), !dbg !263
  %enum.i64578 = ptrtoint ptr %enum.ptr577 to i64, !dbg !263
  ret i64 %enum.i64578, !dbg !263
}

define i64 @Parser.parse_expr_or_assign_stmt(ptr %0) !dbg !264 {
entry:
  %self = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %self, align 8, !dbg !134
  %self1 = load i64, ptr %self, align 8, !dbg !267
  %call = call i64 @Parser.parse_expr(i64 %self1), !dbg !267
  %expr = alloca i64, align 8, !dbg !267
  store i64 %call, ptr %expr, align 8, !dbg !267
    #dbg_declare(ptr %expr, !266, !DIExpression(), !268)
  %self2 = load i64, ptr %self, align 8, !dbg !267
  %etag = call i64 @TokenKind.Assign(), !dbg !267
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !267
  %cond = trunc i64 %call3 to i1, !dbg !267
  br i1 %cond, label %then, label %else, !dbg !267

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !269
  %etag5 = call i64 @TokenKind.Assign(), !dbg !269
  %a.ptr = inttoptr i64 %self4 to ptr, !dbg !269
  %a.ptr6 = inttoptr i64 %call to ptr, !dbg !269
  %a.ptr7 = inttoptr i64 %etag5 to ptr, !dbg !269
  %call8 = call i64 @Parser.finish_assign(ptr %a.ptr, ptr %a.ptr6, ptr %a.ptr7), !dbg !269
  ret i64 %call8, !dbg !269

else:                                             ; preds = %entry
  %self9 = load i64, ptr %self, align 8, !dbg !269
  %etag10 = call i64 @TokenKind.PlusEq(), !dbg !269
  %call11 = call i64 @Parser.check(i64 %self9, i64 %etag10), !dbg !269
  %cond12 = trunc i64 %call11 to i1, !dbg !269
  br i1 %cond12, label %then13, label %else14, !dbg !269

merge:                                            ; preds = %merge15
  %self139 = load i64, ptr %self, align 8, !dbg !270
  %a.ptr140 = inttoptr i64 %self139 to ptr, !dbg !270
  %a.ptr141 = inttoptr i64 %call to ptr, !dbg !270
  %call142 = call i64 @Parser.finish_expr_stmt(ptr %a.ptr140, ptr %a.ptr141), !dbg !270
  ret i64 %call142, !dbg !270

then13:                                           ; preds = %else
  %self16 = load i64, ptr %self, align 8, !dbg !271
  %etag17 = call i64 @TokenKind.PlusEq(), !dbg !271
  %a.ptr18 = inttoptr i64 %self16 to ptr, !dbg !271
  %a.ptr19 = inttoptr i64 %call to ptr, !dbg !271
  %a.ptr20 = inttoptr i64 %etag17 to ptr, !dbg !271
  %call21 = call i64 @Parser.finish_assign(ptr %a.ptr18, ptr %a.ptr19, ptr %a.ptr20), !dbg !271
  ret i64 %call21, !dbg !271

else14:                                           ; preds = %else
  %self22 = load i64, ptr %self, align 8, !dbg !271
  %etag23 = call i64 @TokenKind.MinusEq(), !dbg !271
  %call24 = call i64 @Parser.check(i64 %self22, i64 %etag23), !dbg !271
  %cond25 = trunc i64 %call24 to i1, !dbg !271
  br i1 %cond25, label %then26, label %else27, !dbg !271

merge15:                                          ; preds = %merge28
  br label %merge, !dbg !272

then26:                                           ; preds = %else14
  %self29 = load i64, ptr %self, align 8, !dbg !273
  %etag30 = call i64 @TokenKind.MinusEq(), !dbg !273
  %a.ptr31 = inttoptr i64 %self29 to ptr, !dbg !273
  %a.ptr32 = inttoptr i64 %call to ptr, !dbg !273
  %a.ptr33 = inttoptr i64 %etag30 to ptr, !dbg !273
  %call34 = call i64 @Parser.finish_assign(ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33), !dbg !273
  ret i64 %call34, !dbg !273

else27:                                           ; preds = %else14
  %self35 = load i64, ptr %self, align 8, !dbg !273
  %etag36 = call i64 @TokenKind.StarEq(), !dbg !273
  %call37 = call i64 @Parser.check(i64 %self35, i64 %etag36), !dbg !273
  %cond38 = trunc i64 %call37 to i1, !dbg !273
  br i1 %cond38, label %then39, label %else40, !dbg !273

merge28:                                          ; preds = %merge41
  br label %merge15, !dbg !272

then39:                                           ; preds = %else27
  %self42 = load i64, ptr %self, align 8, !dbg !274
  %etag43 = call i64 @TokenKind.StarEq(), !dbg !274
  %a.ptr44 = inttoptr i64 %self42 to ptr, !dbg !274
  %a.ptr45 = inttoptr i64 %call to ptr, !dbg !274
  %a.ptr46 = inttoptr i64 %etag43 to ptr, !dbg !274
  %call47 = call i64 @Parser.finish_assign(ptr %a.ptr44, ptr %a.ptr45, ptr %a.ptr46), !dbg !274
  ret i64 %call47, !dbg !274

else40:                                           ; preds = %else27
  %self48 = load i64, ptr %self, align 8, !dbg !274
  %etag49 = call i64 @TokenKind.SlashEq(), !dbg !274
  %call50 = call i64 @Parser.check(i64 %self48, i64 %etag49), !dbg !274
  %cond51 = trunc i64 %call50 to i1, !dbg !274
  br i1 %cond51, label %then52, label %else53, !dbg !274

merge41:                                          ; preds = %merge54
  br label %merge28, !dbg !272

then52:                                           ; preds = %else40
  %self55 = load i64, ptr %self, align 8, !dbg !275
  %etag56 = call i64 @TokenKind.SlashEq(), !dbg !275
  %a.ptr57 = inttoptr i64 %self55 to ptr, !dbg !275
  %a.ptr58 = inttoptr i64 %call to ptr, !dbg !275
  %a.ptr59 = inttoptr i64 %etag56 to ptr, !dbg !275
  %call60 = call i64 @Parser.finish_assign(ptr %a.ptr57, ptr %a.ptr58, ptr %a.ptr59), !dbg !275
  ret i64 %call60, !dbg !275

else53:                                           ; preds = %else40
  %self61 = load i64, ptr %self, align 8, !dbg !275
  %etag62 = call i64 @TokenKind.PercentEq(), !dbg !275
  %call63 = call i64 @Parser.check(i64 %self61, i64 %etag62), !dbg !275
  %cond64 = trunc i64 %call63 to i1, !dbg !275
  br i1 %cond64, label %then65, label %else66, !dbg !275

merge54:                                          ; preds = %merge67
  br label %merge41, !dbg !272

then65:                                           ; preds = %else53
  %self68 = load i64, ptr %self, align 8, !dbg !276
  %etag69 = call i64 @TokenKind.PercentEq(), !dbg !276
  %a.ptr70 = inttoptr i64 %self68 to ptr, !dbg !276
  %a.ptr71 = inttoptr i64 %call to ptr, !dbg !276
  %a.ptr72 = inttoptr i64 %etag69 to ptr, !dbg !276
  %call73 = call i64 @Parser.finish_assign(ptr %a.ptr70, ptr %a.ptr71, ptr %a.ptr72), !dbg !276
  ret i64 %call73, !dbg !276

else66:                                           ; preds = %else53
  %self74 = load i64, ptr %self, align 8, !dbg !276
  %etag75 = call i64 @TokenKind.AmpEq(), !dbg !276
  %call76 = call i64 @Parser.check(i64 %self74, i64 %etag75), !dbg !276
  %cond77 = trunc i64 %call76 to i1, !dbg !276
  br i1 %cond77, label %then78, label %else79, !dbg !276

merge67:                                          ; preds = %merge80
  br label %merge54, !dbg !272

then78:                                           ; preds = %else66
  %self81 = load i64, ptr %self, align 8, !dbg !277
  %etag82 = call i64 @TokenKind.AmpEq(), !dbg !277
  %a.ptr83 = inttoptr i64 %self81 to ptr, !dbg !277
  %a.ptr84 = inttoptr i64 %call to ptr, !dbg !277
  %a.ptr85 = inttoptr i64 %etag82 to ptr, !dbg !277
  %call86 = call i64 @Parser.finish_assign(ptr %a.ptr83, ptr %a.ptr84, ptr %a.ptr85), !dbg !277
  ret i64 %call86, !dbg !277

else79:                                           ; preds = %else66
  %self87 = load i64, ptr %self, align 8, !dbg !277
  %etag88 = call i64 @TokenKind.PipeEq(), !dbg !277
  %call89 = call i64 @Parser.check(i64 %self87, i64 %etag88), !dbg !277
  %cond90 = trunc i64 %call89 to i1, !dbg !277
  br i1 %cond90, label %then91, label %else92, !dbg !277

merge80:                                          ; preds = %merge93
  br label %merge67, !dbg !272

then91:                                           ; preds = %else79
  %self94 = load i64, ptr %self, align 8, !dbg !278
  %etag95 = call i64 @TokenKind.PipeEq(), !dbg !278
  %a.ptr96 = inttoptr i64 %self94 to ptr, !dbg !278
  %a.ptr97 = inttoptr i64 %call to ptr, !dbg !278
  %a.ptr98 = inttoptr i64 %etag95 to ptr, !dbg !278
  %call99 = call i64 @Parser.finish_assign(ptr %a.ptr96, ptr %a.ptr97, ptr %a.ptr98), !dbg !278
  ret i64 %call99, !dbg !278

else92:                                           ; preds = %else79
  %self100 = load i64, ptr %self, align 8, !dbg !278
  %etag101 = call i64 @TokenKind.CaretEq(), !dbg !278
  %call102 = call i64 @Parser.check(i64 %self100, i64 %etag101), !dbg !278
  %cond103 = trunc i64 %call102 to i1, !dbg !278
  br i1 %cond103, label %then104, label %else105, !dbg !278

merge93:                                          ; preds = %merge106
  br label %merge80, !dbg !272

then104:                                          ; preds = %else92
  %self107 = load i64, ptr %self, align 8, !dbg !279
  %etag108 = call i64 @TokenKind.CaretEq(), !dbg !279
  %a.ptr109 = inttoptr i64 %self107 to ptr, !dbg !279
  %a.ptr110 = inttoptr i64 %call to ptr, !dbg !279
  %a.ptr111 = inttoptr i64 %etag108 to ptr, !dbg !279
  %call112 = call i64 @Parser.finish_assign(ptr %a.ptr109, ptr %a.ptr110, ptr %a.ptr111), !dbg !279
  ret i64 %call112, !dbg !279

else105:                                          ; preds = %else92
  %self113 = load i64, ptr %self, align 8, !dbg !279
  %etag114 = call i64 @TokenKind.ShlEq(), !dbg !279
  %call115 = call i64 @Parser.check(i64 %self113, i64 %etag114), !dbg !279
  %cond116 = trunc i64 %call115 to i1, !dbg !279
  br i1 %cond116, label %then117, label %else118, !dbg !279

merge106:                                         ; preds = %merge119
  br label %merge93, !dbg !272

then117:                                          ; preds = %else105
  %self120 = load i64, ptr %self, align 8, !dbg !280
  %etag121 = call i64 @TokenKind.ShlEq(), !dbg !280
  %a.ptr122 = inttoptr i64 %self120 to ptr, !dbg !280
  %a.ptr123 = inttoptr i64 %call to ptr, !dbg !280
  %a.ptr124 = inttoptr i64 %etag121 to ptr, !dbg !280
  %call125 = call i64 @Parser.finish_assign(ptr %a.ptr122, ptr %a.ptr123, ptr %a.ptr124), !dbg !280
  ret i64 %call125, !dbg !280

else118:                                          ; preds = %else105
  %self126 = load i64, ptr %self, align 8, !dbg !280
  %etag127 = call i64 @TokenKind.ShrEq(), !dbg !280
  %call128 = call i64 @Parser.check(i64 %self126, i64 %etag127), !dbg !280
  %cond129 = trunc i64 %call128 to i1, !dbg !280
  br i1 %cond129, label %then130, label %else131, !dbg !280

merge119:                                         ; preds = %merge132
  br label %merge106, !dbg !272

then130:                                          ; preds = %else118
  %self133 = load i64, ptr %self, align 8, !dbg !272
  %etag134 = call i64 @TokenKind.ShrEq(), !dbg !272
  %a.ptr135 = inttoptr i64 %self133 to ptr, !dbg !272
  %a.ptr136 = inttoptr i64 %call to ptr, !dbg !272
  %a.ptr137 = inttoptr i64 %etag134 to ptr, !dbg !272
  %call138 = call i64 @Parser.finish_assign(ptr %a.ptr135, ptr %a.ptr136, ptr %a.ptr137), !dbg !272
  ret i64 %call138, !dbg !272

else131:                                          ; preds = %else118
  br label %merge132, !dbg !272

merge132:                                         ; preds = %else131
  br label %merge119, !dbg !272
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Option.None()

declare i64 @TokenKind.Newline()

declare i64 @TokenKind.RBrace()

declare i64 @TokenKind.EOF()

declare i64 @Option.Some()

declare i64 @Parser.parse_expr(i64)

declare i64 @Parser.expect_newline(i64)

declare ptr @Stmt.Return(i64)

declare noalias ptr @malloc(i32)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @TokenKind.Colon()

declare i64 @Parser.advance(i64)

declare i64 @Parser.is_type_start_token(i64)

declare i64 @Parser.parse_type(i64)

declare i64 @TokenKind.Assign()

declare ptr @Stmt.VarDecl(i64)

declare ptr @Stmt.ConstDecl(i64)

declare i64 @Parser.peek_kind(i64)

declare i64 @TokenKind.KwIn()

declare i64 @Parser.expect(i64, i64)

define i64 @Parser.parse_loop_body(ptr %0, ptr %1) !dbg !147 {
entry:
  %self = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %self, align 8, !dbg !141
  %loop_name = alloca ptr, align 8, !dbg !141
  store ptr %1, ptr %loop_name, align 8, !dbg !141
  %self1 = load i64, ptr %self, align 8, !dbg !141
  %call = call i64 @Parser.skip_newlines(i64 %self1), !dbg !141
  %self2 = load i64, ptr %self, align 8, !dbg !141
  %etag = call i64 @TokenKind.LBrace(), !dbg !141
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !141
  %cond = trunc i64 %call3 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !281
  %call5 = call i64 @Parser.parse_block(i64 %self4), !dbg !281
  ret i64 %call5, !dbg !281

else:                                             ; preds = %entry
  br label %merge, !dbg !281

merge:                                            ; preds = %else
  %self6 = load i64, ptr %self, align 8, !dbg !282
  %call7 = call i64 @Parser.cur_pos(i64 %self6), !dbg !282
  %pos = alloca i64, align 8, !dbg !282
  store i64 %call7, ptr %pos, align 8, !dbg !282
    #dbg_declare(ptr %pos, !149, !DIExpression(), !283)
  %self8 = load i64, ptr %self, align 8, !dbg !282
  %loop_name9 = load ptr, ptr %loop_name, align 8, !dbg !282
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %loop_name9), !dbg !282
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !282
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !282
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !282
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !282
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !282
  %call14 = call i64 @Parser.error(i64 %self8, i64 %call7, i64 %concat.i6413), !dbg !282
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %call15 = call i64 @List.new(), !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !146
  store i64 %call15, ptr %field, align 8, !dbg !146
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !146
  store i64 %call7, ptr %field16, align 8, !dbg !146
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !146
  store i64 %call7, ptr %field17, align 8, !dbg !146
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !146
  ret i64 %struct.i64, !dbg !146
}

declare ptr @Expr.Range(i64)

declare ptr @Stmt.For(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @RangeExpr.__field_get_inclusive(i64)

declare ptr @Stmt.Break(i64)

declare ptr @Stmt.Continue(i64)

declare ptr @Stmt.Defer(i64)

declare ptr @Stmt.Errdefer(i64)

define i64 @Parser.finish_assign(ptr %0, i64 %1, i64 %2) !dbg !137 {
entry:
  %self = alloca ptr, align 8, !dbg !270
  store ptr %0, ptr %self, align 8, !dbg !270
  %target = alloca ptr, align 8, !dbg !270
  store i64 %1, ptr %target, align 8, !dbg !270
  %op = alloca i64, align 8, !dbg !270
  store i64 %2, ptr %op, align 8, !dbg !270
  %self1 = load i64, ptr %self, align 8, !dbg !284
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !284
  %op_pos = alloca i64, align 8, !dbg !284
  store i64 %call, ptr %op_pos, align 8, !dbg !284
    #dbg_declare(ptr %op_pos, !139, !DIExpression(), !285)
  %self2 = load i64, ptr %self, align 8, !dbg !286
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !286
  %value = alloca i64, align 8, !dbg !286
  store i64 %call3, ptr %value, align 8, !dbg !286
    #dbg_declare(ptr %value, !140, !DIExpression(), !287)
  %self4 = load i64, ptr %self, align 8, !dbg !286
  %call5 = call i64 @Parser.expect_newline(i64 %self4), !dbg !286
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !136
  %target6 = load ptr, ptr %target, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %target6 to i64, !dbg !136
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !136
  store i64 %v.i64, ptr %field, align 8, !dbg !136
  %op7 = load i64, ptr %op, align 8, !dbg !136
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !136
  store i64 %op7, ptr %field8, align 8, !dbg !136
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !136
  store i64 %call, ptr %field9, align 8, !dbg !136
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !136
  store i64 %call3, ptr %field10, align 8, !dbg !136
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !136
  %enum.ptr = call ptr @Stmt.Assign(i64 %struct.i64), !dbg !136
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !136
  ret i64 %enum.i64, !dbg !136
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

declare ptr @Stmt.Assign(i64)

declare ptr @Expr.If(i64)

declare ptr @Expr.Match(i64)

declare ptr @Expr.Block(i64)

declare ptr @Stmt.Expr(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @TokenKind.LBrace()

declare i64 @Parser.parse_block(i64)

declare i64 @List.new()

declare i64 @Token.__field_get_lexeme(i64)

declare i64 @Parser.cur(i64)

declare ptr @Expr.IntLit(i64)

declare i64 @Parser.at_end(i64)

declare i64 @TokenKind.StringLit()

declare i64 @Parser.parse_string_content(i64)

declare i64 @str_eq(ptr, ptr)

define ptr @Parser.parse_asm_register_class(ptr %0) !dbg !288 {
entry:
  %self = alloca ptr, align 8, !dbg !263
  store ptr %0, ptr %self, align 8, !dbg !263
  %class = alloca ptr, align 8, !dbg !291
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %class, align 8, !dbg !291
    #dbg_declare(ptr %class, !290, !DIExpression(), !292)
  %self1 = load i64, ptr %self, align 8, !dbg !291
  %etag = call i64 @TokenKind.LParen(), !dbg !291
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !291
  %cond = trunc i64 %call to i1, !dbg !291
  br i1 %cond, label %then, label %else, !dbg !291

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !291
  %call3 = call i64 @Parser.advance(i64 %self2), !dbg !291
  %self4 = load i64, ptr %self, align 8, !dbg !291
  %etag5 = call i64 @TokenKind.Ident(), !dbg !291
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !291
  %cond7 = trunc i64 %call6 to i1, !dbg !291
  br i1 %cond7, label %then8, label %else9, !dbg !291

else:                                             ; preds = %entry
  br label %merge, !dbg !293

merge:                                            ; preds = %else, %merge29
  %ifval33 = phi i64 [ %ifval32, %merge29 ], [ 0, %else ], !dbg !293
  %class34 = load ptr, ptr %class, align 8, !dbg !294
  %v.i64 = ptrtoint ptr %class34 to i64, !dbg !294
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !294
  ret ptr %ret.ptr, !dbg !294

then8:                                            ; preds = %then
  %self11 = load i64, ptr %self, align 8, !dbg !295
  %call12 = call i64 @Parser.advance_lexeme(i64 %self11), !dbg !295
  store i64 %call12, ptr %class, align 8, !dbg !295
  br label %merge10, !dbg !295

else9:                                            ; preds = %then
  %self13 = load i64, ptr %self, align 8, !dbg !295
  %etag14 = call i64 @TokenKind.StringLit(), !dbg !295
  %call15 = call i64 @Parser.check(i64 %self13, i64 %etag14), !dbg !295
  %cond16 = trunc i64 %call15 to i1, !dbg !295
  br i1 %cond16, label %then17, label %else18, !dbg !295

merge10:                                          ; preds = %merge19, %then8
  %ifval22 = phi i64 [ %call12, %then8 ], [ %ifval, %merge19 ], !dbg !293
  %self23 = load i64, ptr %self, align 8, !dbg !293
  %etag24 = call i64 @TokenKind.RParen(), !dbg !293
  %call25 = call i64 @Parser.check(i64 %self23, i64 %etag24), !dbg !293
  %cond26 = trunc i64 %call25 to i1, !dbg !293
  br i1 %cond26, label %then27, label %else28, !dbg !293

then17:                                           ; preds = %else9
  %self20 = load i64, ptr %self, align 8, !dbg !293
  %call21 = call i64 @Parser.advance_lexeme(i64 %self20), !dbg !293
  store i64 %call21, ptr %class, align 8, !dbg !293
  br label %merge19, !dbg !293

else18:                                           ; preds = %else9
  br label %merge19, !dbg !293

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !293
  br label %merge10, !dbg !293

then27:                                           ; preds = %merge10
  %self30 = load i64, ptr %self, align 8, !dbg !293
  %call31 = call i64 @Parser.advance(i64 %self30), !dbg !293
  br label %merge29, !dbg !293

else28:                                           ; preds = %merge10
  br label %merge29, !dbg !293

merge29:                                          ; preds = %else28, %then27
  %ifval32 = phi i64 [ %call31, %then27 ], [ 0, %else28 ], !dbg !293
  br label %merge, !dbg !293
}

define internal ptr @asm_build_input_constraint(ptr %0) !dbg !296 {
entry:
  %class = alloca ptr, align 8, !dbg !294
  store ptr %0, ptr %class, align 8, !dbg !294
  %class1 = load ptr, ptr %class, align 8, !dbg !294
  %v.i64 = ptrtoint ptr %class1 to i64, !dbg !294
  %call = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !294
  %eq = icmp eq i64 %call, 1, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %cond = trunc i64 %eq.i64 to i1, !dbg !294
  br i1 %cond, label %then, label %else, !dbg !294

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !297

else:                                             ; preds = %entry
  br label %merge, !dbg !297

merge:                                            ; preds = %else
  %class2 = load ptr, ptr %class, align 8, !dbg !297
  %v.i643 = ptrtoint ptr %class2 to i64, !dbg !297
  %call4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !297
  %eq5 = icmp eq i64 %call4, 1, !dbg !297
  %eq.i646 = zext i1 %eq5 to i64, !dbg !297
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !297
  br i1 %cond7, label %then8, label %else9, !dbg !297

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !298

else9:                                            ; preds = %merge
  br label %merge10, !dbg !298

merge10:                                          ; preds = %else9
  %class11 = load ptr, ptr %class, align 8, !dbg !299
  %v.i6412 = ptrtoint ptr %class11 to i64, !dbg !299
  %a.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !299
  %call13 = call ptr @vela_asm_wrap_brace(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !299
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !299
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !299
  ret ptr %ret.ptr, !dbg !299
}

declare i64 @TokenKind.Lt()

declare i64 @TokenKind.Minus()

declare i64 @List.push(i64, i64)

declare ptr @Expr.Ident(i64)

declare i64 @TokenKind.IntLit()

define internal ptr @asm_build_output_constraint(ptr %0) !dbg !300 {
entry:
  %class = alloca ptr, align 8, !dbg !299
  store ptr %0, ptr %class, align 8, !dbg !299
  %class1 = load ptr, ptr %class, align 8, !dbg !299
  %v.i64 = ptrtoint ptr %class1 to i64, !dbg !299
  %call = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !299
  %eq = icmp eq i64 %call, 1, !dbg !299
  %eq.i64 = zext i1 %eq to i64, !dbg !299
  %cond = trunc i64 %eq.i64 to i1, !dbg !299
  br i1 %cond, label %then, label %else, !dbg !299

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !301

else:                                             ; preds = %entry
  br label %merge, !dbg !301

merge:                                            ; preds = %else
  %class2 = load ptr, ptr %class, align 8, !dbg !301
  %v.i643 = ptrtoint ptr %class2 to i64, !dbg !301
  %call4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !301
  %eq5 = icmp eq i64 %call4, 1, !dbg !301
  %eq.i646 = zext i1 %eq5 to i64, !dbg !301
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !301
  br i1 %cond7, label %then8, label %else9, !dbg !301

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !302

else9:                                            ; preds = %merge
  br label %merge10, !dbg !302

merge10:                                          ; preds = %else9
  %class11 = load ptr, ptr %class, align 8, !dbg !303
  %v.i6412 = ptrtoint ptr %class11 to i64, !dbg !303
  %a.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !303
  %call13 = call ptr @vela_asm_wrap_brace(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !303
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !303
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !303
  ret ptr %ret.ptr, !dbg !303
}

declare i64 @TokenKind.Arrow()

define void @Parser.skip_asm_operand_tokens(ptr %0) !dbg !304 {
entry:
  %self = alloca ptr, align 8, !dbg !294
  store ptr %0, ptr %self, align 8, !dbg !294
  %self1 = load i64, ptr %self, align 8, !dbg !294
  %etag = call i64 @TokenKind.LParen(), !dbg !294
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !294
  %cond = trunc i64 %call to i1, !dbg !294
  br i1 %cond, label %then, label %else, !dbg !294

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !294
  %call3 = call i64 @Parser.advance(i64 %self2), !dbg !294
  %self4 = load i64, ptr %self, align 8, !dbg !294
  %etag5 = call i64 @TokenKind.StringLit(), !dbg !294
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !294
  %cond7 = trunc i64 %call6 to i1, !dbg !294
  br i1 %cond7, label %then8, label %else9, !dbg !294

else:                                             ; preds = %entry
  br label %merge, !dbg !294

merge:                                            ; preds = %else, %merge29
  %ifval33 = phi i64 [ %ifval32, %merge29 ], [ 0, %else ], !dbg !294
  %self34 = load i64, ptr %self, align 8, !dbg !294
  %etag35 = call i64 @TokenKind.Lt(), !dbg !294
  %call36 = call i64 @Parser.check(i64 %self34, i64 %etag35), !dbg !294
  %cond37 = trunc i64 %call36 to i1, !dbg !294
  br i1 %cond37, label %then38, label %else39, !dbg !294

then8:                                            ; preds = %then
  %self11 = load i64, ptr %self, align 8, !dbg !294
  %call12 = call i64 @Parser.advance(i64 %self11), !dbg !294
  br label %merge10, !dbg !294

else9:                                            ; preds = %then
  %self13 = load i64, ptr %self, align 8, !dbg !294
  %etag14 = call i64 @TokenKind.Ident(), !dbg !294
  %call15 = call i64 @Parser.check(i64 %self13, i64 %etag14), !dbg !294
  %cond16 = trunc i64 %call15 to i1, !dbg !294
  br i1 %cond16, label %then17, label %else18, !dbg !294

merge10:                                          ; preds = %merge19, %then8
  %ifval22 = phi i64 [ %call12, %then8 ], [ %ifval, %merge19 ], !dbg !294
  %self23 = load i64, ptr %self, align 8, !dbg !294
  %etag24 = call i64 @TokenKind.RParen(), !dbg !294
  %call25 = call i64 @Parser.check(i64 %self23, i64 %etag24), !dbg !294
  %cond26 = trunc i64 %call25 to i1, !dbg !294
  br i1 %cond26, label %then27, label %else28, !dbg !294

then17:                                           ; preds = %else9
  %self20 = load i64, ptr %self, align 8, !dbg !294
  %call21 = call i64 @Parser.advance(i64 %self20), !dbg !294
  br label %merge19, !dbg !294

else18:                                           ; preds = %else9
  br label %merge19, !dbg !294

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !294
  br label %merge10, !dbg !294

then27:                                           ; preds = %merge10
  %self30 = load i64, ptr %self, align 8, !dbg !294
  %call31 = call i64 @Parser.advance(i64 %self30), !dbg !294
  br label %merge29, !dbg !294

else28:                                           ; preds = %merge10
  br label %merge29, !dbg !294

merge29:                                          ; preds = %else28, %then27
  %ifval32 = phi i64 [ %call31, %then27 ], [ 0, %else28 ], !dbg !294
  br label %merge, !dbg !294

then38:                                           ; preds = %merge
  %self41 = load i64, ptr %self, align 8, !dbg !294
  %call42 = call i64 @Parser.advance(i64 %self41), !dbg !294
  %self43 = load i64, ptr %self, align 8, !dbg !294
  %etag44 = call i64 @TokenKind.Minus(), !dbg !294
  %call45 = call i64 @Parser.check(i64 %self43, i64 %etag44), !dbg !294
  %cond46 = trunc i64 %call45 to i1, !dbg !294
  br i1 %cond46, label %then47, label %else48, !dbg !294

else39:                                           ; preds = %merge
  br label %merge40, !dbg !294

merge40:                                          ; preds = %else39, %merge59
  %ifval63 = phi i64 [ %ifval62, %merge59 ], [ 0, %else39 ], !dbg !294
  %self64 = load i64, ptr %self, align 8, !dbg !294
  %etag65 = call i64 @TokenKind.Arrow(), !dbg !294
  %call66 = call i64 @Parser.check(i64 %self64, i64 %etag65), !dbg !294
  %cond67 = trunc i64 %call66 to i1, !dbg !294
  br i1 %cond67, label %then68, label %else69, !dbg !294

then47:                                           ; preds = %then38
  %self50 = load i64, ptr %self, align 8, !dbg !294
  %call51 = call i64 @Parser.advance(i64 %self50), !dbg !294
  br label %merge49, !dbg !294

else48:                                           ; preds = %then38
  br label %merge49, !dbg !294

merge49:                                          ; preds = %else48, %then47
  %ifval52 = phi i64 [ %call51, %then47 ], [ 0, %else48 ], !dbg !294
  %self53 = load i64, ptr %self, align 8, !dbg !294
  %etag54 = call i64 @TokenKind.Ident(), !dbg !294
  %call55 = call i64 @Parser.check(i64 %self53, i64 %etag54), !dbg !294
  %cond56 = trunc i64 %call55 to i1, !dbg !294
  br i1 %cond56, label %then57, label %else58, !dbg !294

then57:                                           ; preds = %merge49
  %self60 = load i64, ptr %self, align 8, !dbg !294
  %call61 = call i64 @Parser.advance(i64 %self60), !dbg !294
  br label %merge59, !dbg !294

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !294

merge59:                                          ; preds = %else58, %then57
  %ifval62 = phi i64 [ %call61, %then57 ], [ 0, %else58 ], !dbg !294
  br label %merge40, !dbg !294

then68:                                           ; preds = %merge40
  %self71 = load i64, ptr %self, align 8, !dbg !294
  %call72 = call i64 @Parser.advance(i64 %self71), !dbg !294
  %self73 = load i64, ptr %self, align 8, !dbg !294
  %etag74 = call i64 @TokenKind.Ident(), !dbg !294
  %call75 = call i64 @Parser.check(i64 %self73, i64 %etag74), !dbg !294
  %cond76 = trunc i64 %call75 to i1, !dbg !294
  br i1 %cond76, label %then77, label %else78, !dbg !294

else69:                                           ; preds = %merge40
  br label %merge70, !dbg !294

merge70:                                          ; preds = %else69, %merge79
  %ifval83 = phi i64 [ %ifval82, %merge79 ], [ 0, %else69 ], !dbg !294
  %self84 = load i64, ptr %self, align 8, !dbg !294
  %etag85 = call i64 @TokenKind.Ident(), !dbg !294
  %call86 = call i64 @Parser.check(i64 %self84, i64 %etag85), !dbg !294
  %cond87 = trunc i64 %call86 to i1, !dbg !294
  br i1 %cond87, label %then88, label %else89, !dbg !294

then77:                                           ; preds = %then68
  %self80 = load i64, ptr %self, align 8, !dbg !294
  %call81 = call i64 @Parser.advance(i64 %self80), !dbg !294
  br label %merge79, !dbg !294

else78:                                           ; preds = %then68
  br label %merge79, !dbg !294

merge79:                                          ; preds = %else78, %then77
  %ifval82 = phi i64 [ %call81, %then77 ], [ 0, %else78 ], !dbg !294
  br label %merge70, !dbg !294

then88:                                           ; preds = %merge70
  %self91 = load i64, ptr %self, align 8, !dbg !294
  %call92 = call i64 @Parser.advance(i64 %self91), !dbg !294
  br label %merge90, !dbg !294

else89:                                           ; preds = %merge70
  br label %merge90, !dbg !294

merge90:                                          ; preds = %else89, %then88
  %ifval93 = phi i64 [ %call92, %then88 ], [ 0, %else89 ], !dbg !294
  ret void, !dbg !294
}

declare i64 @TokenKind.LParen()

declare i64 @TokenKind.RParen()

declare i64 @TokenKind.Comma()

declare ptr @Expr.StringLit(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @Expr.Call(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/stmt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_stmt", linkageName: "Parser.parse_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "expr", scope: !2, file: !1, line: 43, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 25, column: 13, scope: !2)
!9 = !DILocation(line: 44, column: 13, scope: !2)
!10 = !DILocation(line: 27, column: 13, scope: !2)
!11 = !DILocation(line: 29, column: 13, scope: !2)
!12 = !DILocation(line: 31, column: 13, scope: !2)
!13 = !DILocation(line: 33, column: 13, scope: !2)
!14 = !DILocation(line: 35, column: 13, scope: !2)
!15 = !DILocation(line: 37, column: 13, scope: !2)
!16 = !DILocation(line: 39, column: 13, scope: !2)
!17 = !DILocation(line: 41, column: 13, scope: !2)
!18 = !DILocation(line: 43, column: 13, scope: !2)
!19 = !DILocation(line: 43, scope: !2)
!20 = !DILocation(line: 49, column: 17, scope: !2)
!21 = !DILocation(line: 52, column: 9, scope: !2)
!22 = distinct !DISubprogram(name: "Parser.parse_return_stmt", linkageName: "Parser.parse_return_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "pos", scope: !22, file: !1, line: 56, type: !7)
!25 = !DILocalVariable(name: "value", scope: !22, file: !1, line: 57, type: !7)
!26 = !DILocation(line: 56, column: 9, scope: !22)
!27 = !DILocation(line: 56, scope: !22)
!28 = !DILocation(line: 57, column: 9, scope: !22)
!29 = !DILocation(line: 57, scope: !22)
!30 = !DILocation(line: 59, column: 19, scope: !22)
!31 = !DILocation(line: 62, column: 9, scope: !22)
!32 = distinct !DISubprogram(name: "Parser.parse_var_decl", linkageName: "Parser.parse_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36, !37}
!34 = !DILocalVariable(name: "pos", scope: !32, file: !1, line: 66, type: !7)
!35 = !DILocalVariable(name: "name", scope: !32, file: !1, line: 67, type: !7)
!36 = !DILocalVariable(name: "type_expr", scope: !32, file: !1, line: 74, type: !7)
!37 = !DILocalVariable(name: "value", scope: !32, file: !1, line: 84, type: !7)
!38 = !DILocation(line: 66, column: 9, scope: !32)
!39 = !DILocation(line: 66, scope: !32)
!40 = !DILocation(line: 67, column: 9, scope: !32)
!41 = !DILocation(line: 67, scope: !32)
!42 = !DILocation(line: 69, column: 18, scope: !32)
!43 = !DILocation(line: 74, column: 9, scope: !32)
!44 = !DILocation(line: 74, scope: !32)
!45 = !DILocation(line: 78, column: 27, scope: !32)
!46 = !DILocation(line: 84, column: 9, scope: !32)
!47 = !DILocation(line: 84, scope: !32)
!48 = !DILocation(line: 87, column: 19, scope: !32)
!49 = !DILocation(line: 91, column: 9, scope: !32)
!50 = distinct !DISubprogram(name: "Parser.parse_const_decl", linkageName: "Parser.parse_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55}
!52 = !DILocalVariable(name: "pos", scope: !50, file: !1, line: 100, type: !7)
!53 = !DILocalVariable(name: "name", scope: !50, file: !1, line: 101, type: !7)
!54 = !DILocalVariable(name: "type_expr", scope: !50, file: !1, line: 108, type: !7)
!55 = !DILocalVariable(name: "value", scope: !50, file: !1, line: 123, type: !7)
!56 = !DILocation(line: 100, column: 9, scope: !50)
!57 = !DILocation(line: 100, scope: !50)
!58 = !DILocation(line: 101, column: 9, scope: !50)
!59 = !DILocation(line: 101, scope: !50)
!60 = !DILocation(line: 103, column: 18, scope: !50)
!61 = !DILocation(line: 108, column: 9, scope: !50)
!62 = !DILocation(line: 108, scope: !50)
!63 = !DILocation(line: 112, column: 27, scope: !50)
!64 = !DILocation(line: 123, column: 9, scope: !50)
!65 = !DILocation(line: 123, scope: !50)
!66 = !DILocation(line: 125, column: 9, scope: !50)
!67 = distinct !DISubprogram(name: "Parser.parse_for_stmt", linkageName: "Parser.parse_for_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72, !73, !74, !75}
!69 = !DILocalVariable(name: "for_pos", scope: !67, file: !1, line: 134, type: !7)
!70 = !DILocalVariable(name: "name_pos", scope: !67, file: !1, line: 137, type: !7)
!71 = !DILocalVariable(name: "name", scope: !67, file: !1, line: 138, type: !7)
!72 = !DILocalVariable(name: "iter_expr", scope: !67, file: !1, line: 140, type: !7)
!73 = !DILocalVariable(name: "body", scope: !67, file: !1, line: 141, type: !7)
!74 = !DILocalVariable(name: "cond", scope: !67, file: !1, line: 175, type: !7)
!75 = !DILocalVariable(name: "body", scope: !67, file: !1, line: 176, type: !7)
!76 = !DILocation(line: 134, column: 9, scope: !67)
!77 = !DILocation(line: 134, scope: !67)
!78 = !DILocation(line: 137, column: 13, scope: !67)
!79 = !DILocation(line: 137, scope: !67)
!80 = !DILocation(line: 138, column: 13, scope: !67)
!81 = !DILocation(line: 138, scope: !67)
!82 = !DILocation(line: 140, column: 13, scope: !67)
!83 = !DILocation(line: 140, scope: !67)
!84 = !DILocation(line: 141, column: 13, scope: !67)
!85 = !DILocation(line: 141, scope: !67)
!86 = !DILocation(line: 160, column: 21, scope: !67)
!87 = !DILocation(line: 175, column: 9, scope: !67)
!88 = !DILocation(line: 175, scope: !67)
!89 = !DILocation(line: 176, column: 9, scope: !67)
!90 = !DILocation(line: 176, scope: !67)
!91 = !DILocation(line: 177, column: 9, scope: !67)
!92 = !DILocation(line: 145, column: 21, scope: !67)
!93 = distinct !DISubprogram(name: "Parser.parse_while_stmt", linkageName: "Parser.parse_while_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97}
!95 = !DILocalVariable(name: "while_pos", scope: !93, file: !1, line: 187, type: !7)
!96 = !DILocalVariable(name: "cond", scope: !93, file: !1, line: 188, type: !7)
!97 = !DILocalVariable(name: "body", scope: !93, file: !1, line: 189, type: !7)
!98 = !DILocation(line: 187, column: 9, scope: !93)
!99 = !DILocation(line: 187, scope: !93)
!100 = !DILocation(line: 188, column: 9, scope: !93)
!101 = !DILocation(line: 188, scope: !93)
!102 = !DILocation(line: 189, column: 9, scope: !93)
!103 = !DILocation(line: 189, scope: !93)
!104 = !DILocation(line: 190, column: 9, scope: !93)
!105 = distinct !DISubprogram(name: "Parser.parse_break_stmt", linkageName: "Parser.parse_break_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107}
!107 = !DILocalVariable(name: "pos", scope: !105, file: !1, line: 200, type: !7)
!108 = !DILocation(line: 200, column: 9, scope: !105)
!109 = !DILocation(line: 200, scope: !105)
!110 = !DILocation(line: 202, column: 9, scope: !105)
!111 = distinct !DISubprogram(name: "Parser.parse_continue_stmt", linkageName: "Parser.parse_continue_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113}
!113 = !DILocalVariable(name: "pos", scope: !111, file: !1, line: 206, type: !7)
!114 = !DILocation(line: 206, column: 9, scope: !111)
!115 = !DILocation(line: 206, scope: !111)
!116 = !DILocation(line: 208, column: 9, scope: !111)
!117 = distinct !DISubprogram(name: "Parser.parse_defer_stmt", linkageName: "Parser.parse_defer_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120}
!119 = !DILocalVariable(name: "pos", scope: !117, file: !1, line: 212, type: !7)
!120 = !DILocalVariable(name: "call", scope: !117, file: !1, line: 213, type: !7)
!121 = !DILocation(line: 212, column: 9, scope: !117)
!122 = !DILocation(line: 212, scope: !117)
!123 = !DILocation(line: 213, column: 9, scope: !117)
!124 = !DILocation(line: 213, scope: !117)
!125 = !DILocation(line: 215, column: 9, scope: !117)
!126 = distinct !DISubprogram(name: "Parser.parse_errdefer_stmt", linkageName: "Parser.parse_errdefer_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129}
!128 = !DILocalVariable(name: "pos", scope: !126, file: !1, line: 219, type: !7)
!129 = !DILocalVariable(name: "call", scope: !126, file: !1, line: 220, type: !7)
!130 = !DILocation(line: 219, column: 9, scope: !126)
!131 = !DILocation(line: 219, scope: !126)
!132 = !DILocation(line: 220, column: 9, scope: !126)
!133 = !DILocation(line: 220, scope: !126)
!134 = !DILocation(line: 222, column: 9, scope: !126)
!135 = distinct !DISubprogram(name: "Parser.finish_expr_stmt", linkageName: "Parser.finish_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!136 = !DILocation(line: 257, column: 9, scope: !137)
!137 = distinct !DISubprogram(name: "Parser.finish_assign", linkageName: "Parser.finish_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140}
!139 = !DILocalVariable(name: "op_pos", scope: !137, file: !1, line: 254, type: !7)
!140 = !DILocalVariable(name: "value", scope: !137, file: !1, line: 255, type: !7)
!141 = !DILocation(line: 286, column: 9, scope: !135)
!142 = distinct !DISubprogram(name: "Parser.is_asm_start", linkageName: "Parser.is_asm_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145}
!144 = !DILocalVariable(name: "lex", scope: !142, file: !1, line: 302, type: !7)
!145 = !DILocalVariable(name: "pk", scope: !142, file: !1, line: 308, type: !7)
!146 = !DILocation(line: 296, column: 9, scope: !147)
!147 = distinct !DISubprogram(name: "Parser.parse_loop_body", linkageName: "Parser.parse_loop_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "pos", scope: !147, file: !1, line: 294, type: !7)
!150 = !DILocation(line: 302, column: 9, scope: !142)
!151 = !DILocation(line: 302, scope: !142)
!152 = !DILocation(line: 303, column: 31, scope: !142)
!153 = !DILocation(line: 304, column: 36, scope: !142)
!154 = !DILocation(line: 305, column: 37, scope: !142)
!155 = !DILocation(line: 306, column: 37, scope: !142)
!156 = !DILocation(line: 308, column: 9, scope: !142)
!157 = !DILocation(line: 308, scope: !142)
!158 = !DILocation(line: 309, column: 37, scope: !142)
!159 = !DILocation(line: 310, column: 36, scope: !142)
!160 = !DILocation(line: 311, column: 9, scope: !142)
!161 = distinct !DISubprogram(name: "Parser.parse_asm_stmt", linkageName: "Parser.parse_asm_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188}
!163 = !DILocalVariable(name: "asm_pos", scope: !161, file: !1, line: 317, type: !7)
!164 = !DILocalVariable(name: "arch", scope: !161, file: !1, line: 320, type: !7)
!165 = !DILocalVariable(name: "template", scope: !161, file: !1, line: 333, type: !7)
!166 = !DILocalVariable(name: "is_volatile", scope: !161, file: !1, line: 334, type: !7)
!167 = !DILocalVariable(name: "out_constraint", scope: !161, file: !1, line: 336, type: !7)
!168 = !DILocalVariable(name: "out_var_name", scope: !161, file: !1, line: 337, type: !7)
!169 = !DILocalVariable(name: "n_outputs", scope: !161, file: !1, line: 338, type: !7)
!170 = !DILocalVariable(name: "in_constraint", scope: !161, file: !1, line: 339, type: !7)
!171 = !DILocalVariable(name: "input_exprs", scope: !161, file: !1, line: 340, type: !7)
!172 = !DILocalVariable(name: "clobber_constraint", scope: !161, file: !1, line: 341, type: !7)
!173 = !DILocalVariable(name: "instr", scope: !161, file: !1, line: 348, type: !7)
!174 = !DILocalVariable(name: "in_class", scope: !161, file: !1, line: 358, type: !7)
!175 = !DILocalVariable(name: "in_cs", scope: !161, file: !1, line: 359, type: !7)
!176 = !DILocalVariable(name: "vname", scope: !161, file: !1, line: 370, type: !7)
!177 = !DILocalVariable(name: "ival", scope: !161, file: !1, line: 373, type: !7)
!178 = !DILocalVariable(name: "directive", scope: !161, file: !1, line: 385, type: !7)
!179 = !DILocalVariable(name: "out_class", scope: !161, file: !1, line: 391, type: !7)
!180 = !DILocalVariable(name: "cname", scope: !161, file: !1, line: 416, type: !7)
!181 = !DILocalVariable(name: "cc", scope: !161, file: !1, line: 417, type: !7)
!182 = !DILocalVariable(name: "constraints", scope: !161, file: !1, line: 443, type: !7)
!183 = !DILocalVariable(name: "vol_str", scope: !161, file: !1, line: 463, type: !7)
!184 = !DILocalVariable(name: "n_out_str", scope: !161, file: !1, line: 467, type: !7)
!185 = !DILocalVariable(name: "args", scope: !161, file: !1, line: 471, type: !7)
!186 = !DILocalVariable(name: "ii", scope: !161, file: !1, line: 479, type: !7)
!187 = !DILocalVariable(name: "in_count", scope: !161, file: !1, line: 480, type: !7)
!188 = !DILocalVariable(name: "call", scope: !161, file: !1, line: 486, type: !7)
!189 = !DILocation(line: 317, column: 9, scope: !161)
!190 = !DILocation(line: 317, scope: !161)
!191 = !DILocation(line: 320, column: 9, scope: !161)
!192 = !DILocation(line: 320, scope: !161)
!193 = !DILocation(line: 322, column: 18, scope: !161)
!194 = !DILocation(line: 328, column: 13, scope: !161)
!195 = !DILocation(line: 333, column: 9, scope: !161)
!196 = !DILocation(line: 333, scope: !161)
!197 = !DILocation(line: 334, column: 9, scope: !161)
!198 = !DILocation(line: 334, scope: !161)
!199 = !DILocation(line: 336, column: 9, scope: !161)
!200 = !DILocation(line: 336, scope: !161)
!201 = !DILocation(line: 337, column: 9, scope: !161)
!202 = !DILocation(line: 337, scope: !161)
!203 = !DILocation(line: 338, column: 9, scope: !161)
!204 = !DILocation(line: 338, scope: !161)
!205 = !DILocation(line: 339, column: 9, scope: !161)
!206 = !DILocation(line: 339, scope: !161)
!207 = !DILocation(line: 340, column: 9, scope: !161)
!208 = !DILocation(line: 340, scope: !161)
!209 = !DILocation(line: 341, column: 9, scope: !161)
!210 = !DILocation(line: 341, scope: !161)
!211 = !DILocation(line: 346, column: 9, scope: !161)
!212 = !DILocation(line: 443, column: 9, scope: !161)
!213 = !DILocation(line: 443, scope: !161)
!214 = !DILocation(line: 348, column: 17, scope: !161)
!215 = !DILocation(line: 348, scope: !161)
!216 = !DILocation(line: 352, column: 30, scope: !161)
!217 = !DILocation(line: 421, column: 56, scope: !161)
!218 = !DILocation(line: 350, column: 30, scope: !161)
!219 = !DILocation(line: 358, column: 17, scope: !161)
!220 = !DILocation(line: 358, scope: !161)
!221 = !DILocation(line: 359, column: 17, scope: !161)
!222 = !DILocation(line: 359, scope: !161)
!223 = !DILocation(line: 373, column: 25, scope: !161)
!224 = !DILocation(line: 361, column: 35, scope: !161)
!225 = !DILocation(line: 363, column: 35, scope: !161)
!226 = !DILocation(line: 370, column: 25, scope: !161)
!227 = !DILocation(line: 370, scope: !161)
!228 = !DILocation(line: 373, scope: !161)
!229 = !DILocation(line: 385, column: 17, scope: !161)
!230 = !DILocation(line: 385, scope: !161)
!231 = !DILocation(line: 387, column: 33, scope: !161)
!232 = !DILocation(line: 391, column: 21, scope: !161)
!233 = !DILocation(line: 391, scope: !161)
!234 = !DILocation(line: 400, column: 42, scope: !161)
!235 = !DILocation(line: 393, column: 40, scope: !161)
!236 = !DILocation(line: 394, column: 35, scope: !161)
!237 = !DILocation(line: 412, column: 25, scope: !161)
!238 = !DILocation(line: 416, column: 33, scope: !161)
!239 = !DILocation(line: 416, scope: !161)
!240 = !DILocation(line: 417, column: 33, scope: !161)
!241 = !DILocation(line: 417, scope: !161)
!242 = !DILocation(line: 419, column: 56, scope: !161)
!243 = !DILocation(line: 448, column: 29, scope: !161)
!244 = !DILocation(line: 446, column: 29, scope: !161)
!245 = !DILocation(line: 455, column: 29, scope: !161)
!246 = !DILocation(line: 453, column: 29, scope: !161)
!247 = !DILocation(line: 463, column: 9, scope: !161)
!248 = !DILocation(line: 463, scope: !161)
!249 = !DILocation(line: 465, column: 21, scope: !161)
!250 = !DILocation(line: 467, column: 9, scope: !161)
!251 = !DILocation(line: 467, scope: !161)
!252 = !DILocation(line: 469, column: 23, scope: !161)
!253 = !DILocation(line: 471, column: 9, scope: !161)
!254 = !DILocation(line: 471, scope: !161)
!255 = !DILocation(line: 479, column: 9, scope: !161)
!256 = !DILocation(line: 479, scope: !161)
!257 = !DILocation(line: 480, column: 9, scope: !161)
!258 = !DILocation(line: 480, scope: !161)
!259 = !DILocation(line: 481, column: 9, scope: !161)
!260 = !DILocation(line: 483, column: 16, scope: !161)
!261 = !DILocation(line: 486, column: 9, scope: !161)
!262 = !DILocation(line: 486, scope: !161)
!263 = !DILocation(line: 493, column: 9, scope: !161)
!264 = distinct !DISubprogram(name: "Parser.parse_expr_or_assign_stmt", linkageName: "Parser.parse_expr_or_assign_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !265)
!265 = !{!266}
!266 = !DILocalVariable(name: "expr", scope: !264, file: !1, line: 226, type: !7)
!267 = !DILocation(line: 226, column: 9, scope: !264)
!268 = !DILocation(line: 226, scope: !264)
!269 = !DILocation(line: 228, column: 13, scope: !264)
!270 = !DILocation(line: 250, column: 9, scope: !264)
!271 = !DILocation(line: 230, column: 13, scope: !264)
!272 = !DILocation(line: 248, column: 13, scope: !264)
!273 = !DILocation(line: 232, column: 13, scope: !264)
!274 = !DILocation(line: 234, column: 13, scope: !264)
!275 = !DILocation(line: 236, column: 13, scope: !264)
!276 = !DILocation(line: 238, column: 13, scope: !264)
!277 = !DILocation(line: 240, column: 13, scope: !264)
!278 = !DILocation(line: 242, column: 13, scope: !264)
!279 = !DILocation(line: 244, column: 13, scope: !264)
!280 = !DILocation(line: 246, column: 13, scope: !264)
!281 = !DILocation(line: 292, column: 13, scope: !147)
!282 = !DILocation(line: 294, column: 9, scope: !147)
!283 = !DILocation(line: 294, scope: !147)
!284 = !DILocation(line: 254, column: 9, scope: !137)
!285 = !DILocation(line: 254, scope: !137)
!286 = !DILocation(line: 255, column: 9, scope: !137)
!287 = !DILocation(line: 255, scope: !137)
!288 = distinct !DISubprogram(name: "Parser.parse_asm_register_class", linkageName: "Parser.parse_asm_register_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !289)
!289 = !{!290}
!290 = !DILocalVariable(name: "class", scope: !288, file: !1, line: 498, type: !7)
!291 = !DILocation(line: 498, column: 9, scope: !288)
!292 = !DILocation(line: 498, scope: !288)
!293 = !DILocation(line: 504, column: 23, scope: !288)
!294 = !DILocation(line: 508, column: 9, scope: !288)
!295 = !DILocation(line: 502, column: 23, scope: !288)
!296 = distinct !DISubprogram(name: "asm_build_input_constraint", linkageName: "asm_build_input_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!297 = !DILocation(line: 544, column: 36, scope: !296)
!298 = !DILocation(line: 545, column: 36, scope: !296)
!299 = !DILocation(line: 546, column: 5, scope: !296)
!300 = distinct !DISubprogram(name: "asm_build_output_constraint", linkageName: "asm_build_output_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!301 = !DILocation(line: 553, column: 36, scope: !300)
!302 = !DILocation(line: 554, column: 36, scope: !300)
!303 = !DILocation(line: 555, column: 5, scope: !300)
!304 = distinct !DISubprogram(name: "Parser.skip_asm_operand_tokens", linkageName: "Parser.skip_asm_operand_tokens", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
