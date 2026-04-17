; ModuleID = 'bootstrap/stage2/src/parser/decl_mmio.vl'
source_filename = "bootstrap/stage2/src/parser/decl_mmio.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.1 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected register name\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.3 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected bitfield type after ':'\00" }>
@.vstr.4 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected ':' after register name\00" }>
@.vstr.5 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected address after '@'\00" }>
@.vstr.6 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"expected '@' for register address\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.8 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected peripheral name\00" }>
@.vstr.9 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected base address after '@'\00" }>
@.vstr.10 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"expected '@' for peripheral base address\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"stride\00" }>
@.vstr.12 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected 'stride' keyword\00" }>
@.vstr.13 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"expected stride value\00" }>
@.vstr.14 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"expected 'stride' after ','\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.16 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"periph parser exceeded step budget\00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.18 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.20 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected register entry name\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.22 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected bitfield type\00" }>
@.vstr.23 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected offset after '@'\00" }>
@.vstr.24 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected '@' for register offset\00" }>
@.vstr.25 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.26 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' to close peripheral\00" }>

define i64 @Parser.parse_register_decl(ptr %0, i1 %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %is_pub = alloca i64, align 8
  %p.nat = zext i1 %1 to i64
  store i64 %p.nat, ptr %is_pub, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !12
  %etag = call i64 @TokenKind.KwRegister(), !dbg !12
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !12
  %reg_pos = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %reg_pos, align 8, !dbg !12
    #dbg_declare(ptr %reg_pos, !6, !DIExpression(), !13)
  %name = alloca ptr, align 8, !dbg !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !14
    #dbg_declare(ptr %name, !8, !DIExpression(), !15)
  %self2 = load i64, ptr %self, align 8, !dbg !14
  %etag3 = call i64 @TokenKind.Ident(), !dbg !14
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !14
  %cond = trunc i64 %call4 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !16
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !16
  store i64 %call6, ptr %name, align 8, !dbg !16
  br label %merge, !dbg !16

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !16
  %self8 = load i64, ptr %self, align 8, !dbg !16
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !16
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !16
  br label %merge, !dbg !16

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !16
  %bf_type = alloca ptr, align 8, !dbg !17
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %bf_type, align 8, !dbg !17
    #dbg_declare(ptr %bf_type, !9, !DIExpression(), !18)
  %self11 = load i64, ptr %self, align 8, !dbg !17
  %etag12 = call i64 @TokenKind.Colon(), !dbg !17
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !17
  %cond14 = trunc i64 %call13 to i1, !dbg !17
  br i1 %cond14, label %then15, label %else16, !dbg !17

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !17
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !17
  %self20 = load i64, ptr %self, align 8, !dbg !17
  %etag21 = call i64 @TokenKind.Ident(), !dbg !17
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !17
  %cond23 = trunc i64 %call22 to i1, !dbg !17
  br i1 %cond23, label %then24, label %else25, !dbg !17

else16:                                           ; preds = %merge
  %self34 = load i64, ptr %self, align 8, !dbg !19
  %self35 = load i64, ptr %self, align 8, !dbg !19
  %call36 = call i64 @Parser.cur_pos(i64 %self35), !dbg !19
  %call37 = call i64 @Parser.error(i64 %self34, i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !19
  br label %merge17, !dbg !19

merge17:                                          ; preds = %else16, %merge26
  %ifval38 = phi i64 [ %ifval33, %merge26 ], [ %call37, %else16 ], !dbg !19
  %addr = alloca i64, align 8, !dbg !20
  store i64 0, ptr %addr, align 8, !dbg !20
    #dbg_declare(ptr %addr, !10, !DIExpression(), !21)
  %self39 = load i64, ptr %self, align 8, !dbg !20
  %etag40 = call i64 @TokenKind.At(), !dbg !20
  %call41 = call i64 @Parser.check(i64 %self39, i64 %etag40), !dbg !20
  %cond42 = trunc i64 %call41 to i1, !dbg !20
  br i1 %cond42, label %then43, label %else44, !dbg !20

then24:                                           ; preds = %then15
  %self27 = load i64, ptr %self, align 8, !dbg !19
  %call28 = call i64 @Parser.advance_lexeme(i64 %self27), !dbg !19
  store i64 %call28, ptr %bf_type, align 8, !dbg !19
  br label %merge26, !dbg !19

else25:                                           ; preds = %then15
  %self29 = load i64, ptr %self, align 8, !dbg !19
  %self30 = load i64, ptr %self, align 8, !dbg !19
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !19
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !19
  br label %merge26, !dbg !19

merge26:                                          ; preds = %else25, %then24
  %ifval33 = phi i64 [ %call28, %then24 ], [ %call32, %else25 ], !dbg !19
  br label %merge17, !dbg !19

then43:                                           ; preds = %merge17
  %self46 = load i64, ptr %self, align 8, !dbg !20
  %call47 = call i64 @Parser.advance(i64 %self46), !dbg !20
  %self48 = load i64, ptr %self, align 8, !dbg !20
  %etag49 = call i64 @TokenKind.IntLit(), !dbg !20
  %call50 = call i64 @Parser.check(i64 %self48, i64 %etag49), !dbg !20
  %cond51 = trunc i64 %call50 to i1, !dbg !20
  br i1 %cond51, label %then52, label %else53, !dbg !20

else44:                                           ; preds = %merge17
  %self64 = load i64, ptr %self, align 8, !dbg !22
  %self65 = load i64, ptr %self, align 8, !dbg !22
  %call66 = call i64 @Parser.cur_pos(i64 %self65), !dbg !22
  %call67 = call i64 @Parser.error(i64 %self64, i64 %call66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !22
  br label %merge45, !dbg !22

merge45:                                          ; preds = %else44, %merge54
  %ifval68 = phi i64 [ %ifval63, %merge54 ], [ %call67, %else44 ], !dbg !22
  %self69 = load i64, ptr %self, align 8, !dbg !22
  %call70 = call i64 @Parser.expect_newline(i64 %self69), !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %is_pub71 = load i64, ptr %is_pub, align 8, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %is_pub71, ptr %field, align 8, !dbg !23
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %call, ptr %field72, align 8, !dbg !23
  %name73 = load ptr, ptr %name, align 8, !dbg !23
  %v.i64 = ptrtoint ptr %name73 to i64, !dbg !23
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %v.i64, ptr %field74, align 8, !dbg !23
  %bf_type75 = load ptr, ptr %bf_type, align 8, !dbg !23
  %v.i6476 = ptrtoint ptr %bf_type75 to i64, !dbg !23
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 %v.i6476, ptr %field77, align 8, !dbg !23
  %addr78 = load i64, ptr %addr, align 8, !dbg !23
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !23
  store i64 %addr78, ptr %field79, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  ret i64 %struct.i64, !dbg !23

then52:                                           ; preds = %then43
  %self55 = load i64, ptr %self, align 8, !dbg !24
  %call56 = call i64 @Parser.advance_lexeme(i64 %self55), !dbg !24
  %lit = alloca i64, align 8, !dbg !24
  store i64 %call56, ptr %lit, align 8, !dbg !24
    #dbg_declare(ptr %lit, !11, !DIExpression(), !25)
  %self57 = load i64, ptr %self, align 8, !dbg !22
  %call58 = call i64 @Parser.parse_int_literal(i64 %self57, i64 %call56), !dbg !22
  store i64 %call58, ptr %addr, align 8, !dbg !22
  br label %merge54, !dbg !22

else53:                                           ; preds = %then43
  %self59 = load i64, ptr %self, align 8, !dbg !22
  %self60 = load i64, ptr %self, align 8, !dbg !22
  %call61 = call i64 @Parser.cur_pos(i64 %self60), !dbg !22
  %call62 = call i64 @Parser.error(i64 %self59, i64 %call61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !22
  br label %merge54, !dbg !22

merge54:                                          ; preds = %else53, %then52
  %ifval63 = phi i64 [ %call58, %then52 ], [ %call62, %else53 ], !dbg !22
  br label %merge45, !dbg !22
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @TokenKind.KwRegister()

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.Ident()

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @TokenKind.Colon()

declare i64 @Parser.advance(i64)

declare i64 @TokenKind.At()

declare i64 @TokenKind.IntLit()

declare i64 @Parser.parse_int_literal(i64, i64)

declare i64 @Parser.expect_newline(i64)

declare noalias ptr @malloc(i32)

define i64 @Parser.parse_periph_decl(ptr %0, i1 %1) !dbg !26 {
entry:
  %self = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %self, align 8, !dbg !23
  %is_pub = alloca i64, align 8, !dbg !23
  %p.nat = zext i1 %1 to i64, !dbg !23
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !23
  %self1 = load i64, ptr %self, align 8, !dbg !43
  %etag = call i64 @TokenKind.KwPeriph(), !dbg !43
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !43
  %periph_pos = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %periph_pos, align 8, !dbg !43
    #dbg_declare(ptr %periph_pos, !28, !DIExpression(), !44)
  %name = alloca ptr, align 8, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !45
    #dbg_declare(ptr %name, !29, !DIExpression(), !46)
  %self2 = load i64, ptr %self, align 8, !dbg !45
  %etag3 = call i64 @TokenKind.Ident(), !dbg !45
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !45
  %cond = trunc i64 %call4 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !47
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !47
  store i64 %call6, ptr %name, align 8, !dbg !47
  br label %merge, !dbg !47

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !47
  %self8 = load i64, ptr %self, align 8, !dbg !47
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !47
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !47
  br label %merge, !dbg !47

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !47
  %base = alloca i64, align 8, !dbg !48
  store i64 0, ptr %base, align 8, !dbg !48
    #dbg_declare(ptr %base, !30, !DIExpression(), !49)
  %self11 = load i64, ptr %self, align 8, !dbg !48
  %etag12 = call i64 @TokenKind.At(), !dbg !48
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !48
  %cond14 = trunc i64 %call13 to i1, !dbg !48
  br i1 %cond14, label %then15, label %else16, !dbg !48

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !48
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !48
  %self20 = load i64, ptr %self, align 8, !dbg !48
  %etag21 = call i64 @TokenKind.IntLit(), !dbg !48
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !48
  %cond23 = trunc i64 %call22 to i1, !dbg !48
  br i1 %cond23, label %then24, label %else25, !dbg !48

else16:                                           ; preds = %merge
  %self36 = load i64, ptr %self, align 8, !dbg !50
  %self37 = load i64, ptr %self, align 8, !dbg !50
  %call38 = call i64 @Parser.cur_pos(i64 %self37), !dbg !50
  %call39 = call i64 @Parser.error(i64 %self36, i64 %call38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !50
  br label %merge17, !dbg !50

merge17:                                          ; preds = %else16, %merge26
  %ifval40 = phi i64 [ %ifval35, %merge26 ], [ %call39, %else16 ], !dbg !50
  %stride = alloca i64, align 8, !dbg !51
  store i64 0, ptr %stride, align 8, !dbg !51
    #dbg_declare(ptr %stride, !32, !DIExpression(), !52)
  %self41 = load i64, ptr %self, align 8, !dbg !51
  %etag42 = call i64 @TokenKind.Comma(), !dbg !51
  %call43 = call i64 @Parser.check(i64 %self41, i64 %etag42), !dbg !51
  %cond44 = trunc i64 %call43 to i1, !dbg !51
  br i1 %cond44, label %then45, label %else46, !dbg !51

then24:                                           ; preds = %then15
  %self27 = load i64, ptr %self, align 8, !dbg !53
  %call28 = call i64 @Parser.advance_lexeme(i64 %self27), !dbg !53
  %lit = alloca i64, align 8, !dbg !53
  store i64 %call28, ptr %lit, align 8, !dbg !53
    #dbg_declare(ptr %lit, !31, !DIExpression(), !54)
  %self29 = load i64, ptr %self, align 8, !dbg !50
  %call30 = call i64 @Parser.parse_int_literal(i64 %self29, i64 %call28), !dbg !50
  store i64 %call30, ptr %base, align 8, !dbg !50
  br label %merge26, !dbg !50

else25:                                           ; preds = %then15
  %self31 = load i64, ptr %self, align 8, !dbg !50
  %self32 = load i64, ptr %self, align 8, !dbg !50
  %call33 = call i64 @Parser.cur_pos(i64 %self32), !dbg !50
  %call34 = call i64 @Parser.error(i64 %self31, i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !50
  br label %merge26, !dbg !50

merge26:                                          ; preds = %else25, %then24
  %ifval35 = phi i64 [ %call30, %then24 ], [ %call34, %else25 ], !dbg !50
  br label %merge17, !dbg !50

then45:                                           ; preds = %merge17
  %self48 = load i64, ptr %self, align 8, !dbg !51
  %call49 = call i64 @Parser.advance(i64 %self48), !dbg !51
  %self50 = load i64, ptr %self, align 8, !dbg !51
  %etag51 = call i64 @TokenKind.Ident(), !dbg !51
  %call52 = call i64 @Parser.check(i64 %self50, i64 %etag51), !dbg !51
  %cond53 = trunc i64 %call52 to i1, !dbg !51
  br i1 %cond53, label %then54, label %else55, !dbg !51

else46:                                           ; preds = %merge17
  br label %merge47, !dbg !55

merge47:                                          ; preds = %else46, %merge56
  %ifval90 = phi i64 [ %ifval89, %merge56 ], [ 0, %else46 ], !dbg !55
  %self91 = load i64, ptr %self, align 8, !dbg !55
  %call92 = call i64 @Parser.skip_newlines(i64 %self91), !dbg !55
  %self93 = load i64, ptr %self, align 8, !dbg !55
  %etag94 = call i64 @TokenKind.LBrace(), !dbg !55
  %call95 = call i64 @Parser.expect(i64 %self93, i64 %etag94), !dbg !55
  %self96 = load i64, ptr %self, align 8, !dbg !55
  %call97 = call i64 @Parser.skip_newlines(i64 %self96), !dbg !55
  %entries = alloca i64, align 8, !dbg !56
  %call98 = call i64 @List.new(), !dbg !56
  store i64 %call98, ptr %entries, align 8, !dbg !56
    #dbg_declare(ptr %entries, !35, !DIExpression(), !57)
  %rb = alloca i64, align 8, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !58
    #dbg_declare(ptr %rb, !36, !DIExpression(), !59)
  %steps = alloca i64, align 8, !dbg !60
  store i64 0, ptr %steps, align 8, !dbg !60
    #dbg_declare(ptr %steps, !37, !DIExpression(), !61)
  br label %while.cond, !dbg !62

then54:                                           ; preds = %then45
  %self57 = load i64, ptr %self, align 8, !dbg !63
  %call58 = call i64 @Parser.advance_lexeme(i64 %self57), !dbg !63
  %kw = alloca i64, align 8, !dbg !63
  store i64 %call58, ptr %kw, align 8, !dbg !63
    #dbg_declare(ptr %kw, !33, !DIExpression(), !64)
  %streq = call i64 @str_eq(i64 %call58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !63
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !63
  %strne = zext i1 %strne.cmp to i64, !dbg !63
  %cond59 = trunc i64 %strne to i1, !dbg !63
  br i1 %cond59, label %then60, label %else61, !dbg !63

else55:                                           ; preds = %then45
  %self85 = load i64, ptr %self, align 8, !dbg !55
  %self86 = load i64, ptr %self, align 8, !dbg !55
  %call87 = call i64 @Parser.cur_pos(i64 %self86), !dbg !55
  %call88 = call i64 @Parser.error(i64 %self85, i64 %call87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !55
  br label %merge56, !dbg !55

merge56:                                          ; preds = %else55, %merge74
  %ifval89 = phi i64 [ %ifval84, %merge74 ], [ %call88, %else55 ], !dbg !55
  br label %merge47, !dbg !55

then60:                                           ; preds = %then54
  %self63 = load i64, ptr %self, align 8, !dbg !63
  %self64 = load i64, ptr %self, align 8, !dbg !63
  %call65 = call i64 @Parser.cur_pos(i64 %self64), !dbg !63
  %call66 = call i64 @Parser.error(i64 %self63, i64 %call65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !63
  br label %merge62, !dbg !63

else61:                                           ; preds = %then54
  br label %merge62, !dbg !63

merge62:                                          ; preds = %else61, %then60
  %ifval67 = phi i64 [ %call66, %then60 ], [ 0, %else61 ], !dbg !63
  %self68 = load i64, ptr %self, align 8, !dbg !63
  %etag69 = call i64 @TokenKind.IntLit(), !dbg !63
  %call70 = call i64 @Parser.check(i64 %self68, i64 %etag69), !dbg !63
  %cond71 = trunc i64 %call70 to i1, !dbg !63
  br i1 %cond71, label %then72, label %else73, !dbg !63

then72:                                           ; preds = %merge62
  %self75 = load i64, ptr %self, align 8, !dbg !65
  %call76 = call i64 @Parser.advance_lexeme(i64 %self75), !dbg !65
  %lit77 = alloca i64, align 8, !dbg !65
  store i64 %call76, ptr %lit77, align 8, !dbg !65
    #dbg_declare(ptr %lit77, !34, !DIExpression(), !66)
  %self78 = load i64, ptr %self, align 8, !dbg !55
  %call79 = call i64 @Parser.parse_int_literal(i64 %self78, i64 %call76), !dbg !55
  store i64 %call79, ptr %stride, align 8, !dbg !55
  br label %merge74, !dbg !55

else73:                                           ; preds = %merge62
  %self80 = load i64, ptr %self, align 8, !dbg !55
  %self81 = load i64, ptr %self, align 8, !dbg !55
  %call82 = call i64 @Parser.cur_pos(i64 %self81), !dbg !55
  %call83 = call i64 @Parser.error(i64 %self80, i64 %call82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !55
  br label %merge74, !dbg !55

merge74:                                          ; preds = %else73, %then72
  %ifval84 = phi i64 [ %call79, %then72 ], [ %call83, %else73 ], !dbg !55
  br label %merge56, !dbg !55

while.cond:                                       ; preds = %merge211, %merge183, %merge47
  %self99 = load i64, ptr %self, align 8, !dbg !62
  %call100 = call i64 @Parser.at_end(i64 %self99), !dbg !62
  %not.cmp = icmp eq i64 %call100, 0, !dbg !62
  %not = zext i1 %not.cmp to i64, !dbg !62
  %cond101 = trunc i64 %not to i1, !dbg !62
  br i1 %cond101, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  %steps102 = load i64, ptr %steps, align 8, !dbg !62
  %ge = icmp sge i64 %steps102, 10000, !dbg !62
  %ge.i64 = zext i1 %ge to i64, !dbg !62
  %cond103 = trunc i64 %ge.i64 to i1, !dbg !62
  br i1 %cond103, label %then104, label %else105, !dbg !62

while.end:                                        ; preds = %then126, %then118, %then104, %while.cond
  %self247 = load i64, ptr %self, align 8, !dbg !67
  %etag248 = call i64 @TokenKind.RBrace(), !dbg !67
  %call249 = call i64 @Parser.check(i64 %self247, i64 %etag248), !dbg !67
  %cond250 = trunc i64 %call249 to i1, !dbg !67
  br i1 %cond250, label %then251, label %else252, !dbg !67

then104:                                          ; preds = %while.body
  %self107 = load i64, ptr %self, align 8, !dbg !62
  %self108 = load i64, ptr %self, align 8, !dbg !62
  %call109 = call i64 @Parser.cur_pos(i64 %self108), !dbg !62
  %call110 = call i64 @Parser.error(i64 %self107, i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !62
  br label %while.end, !dbg !68

else105:                                          ; preds = %while.body
  br label %merge106, !dbg !68

merge106:                                         ; preds = %else105, %post.break
  %ifval111 = phi i64 [ 0, %post.break ], [ 0, %else105 ], !dbg !68
  %cur = load i64, ptr %steps, align 8, !dbg !69
  %addaug = add i64 %cur, 1, !dbg !69
  store i64 %addaug, ptr %steps, align 8, !dbg !69
  %self112 = load i64, ptr %self, align 8, !dbg !69
  %call113 = call i64 @Parser.skip_newlines(i64 %self112), !dbg !69
  %self114 = load i64, ptr %self, align 8, !dbg !69
  %etag115 = call i64 @TokenKind.RBrace(), !dbg !69
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !69
  %cond117 = trunc i64 %call116 to i1, !dbg !69
  br i1 %cond117, label %then118, label %else119, !dbg !69

post.break:                                       ; No predecessors!
  br label %merge106, !dbg !68

then118:                                          ; preds = %merge106
  br label %while.end, !dbg !70

else119:                                          ; preds = %merge106
  br label %merge120, !dbg !70

merge120:                                         ; preds = %else119, %post.break121
  %ifval122 = phi i64 [ 0, %post.break121 ], [ 0, %else119 ], !dbg !70
  %self123 = load i64, ptr %self, align 8, !dbg !70
  %call124 = call i64 @Parser.is_decl_start(i64 %self123), !dbg !70
  %cond125 = trunc i64 %call124 to i1, !dbg !70
  br i1 %cond125, label %then126, label %else127, !dbg !70

post.break121:                                    ; No predecessors!
  br label %merge120, !dbg !70

then126:                                          ; preds = %merge120
  %self129 = load i64, ptr %self, align 8, !dbg !70
  %self130 = load i64, ptr %self, align 8, !dbg !70
  %call131 = call i64 @Parser.cur_pos(i64 %self130), !dbg !70
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !70
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !70
  %concat132 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !70
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !70
  %call134 = call i64 @Parser.error(i64 %self129, i64 %call131, i64 %concat.i64133), !dbg !70
  br label %while.end, !dbg !71

else127:                                          ; preds = %merge120
  br label %merge128, !dbg !71

merge128:                                         ; preds = %else127, %post.break135
  %ifval136 = phi i64 [ 0, %post.break135 ], [ 0, %else127 ], !dbg !71
  %self137 = load i64, ptr %self, align 8, !dbg !72
  %call138 = call i64 @Parser.cur_pos(i64 %self137), !dbg !72
  %entry_pos = alloca i64, align 8, !dbg !72
  store i64 %call138, ptr %entry_pos, align 8, !dbg !72
    #dbg_declare(ptr %entry_pos, !38, !DIExpression(), !73)
  %entry_name = alloca ptr, align 8, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %entry_name, align 8, !dbg !74
    #dbg_declare(ptr %entry_name, !39, !DIExpression(), !75)
  %self139 = load i64, ptr %self, align 8, !dbg !74
  %etag140 = call i64 @TokenKind.Ident(), !dbg !74
  %call141 = call i64 @Parser.check(i64 %self139, i64 %etag140), !dbg !74
  %cond142 = trunc i64 %call141 to i1, !dbg !74
  br i1 %cond142, label %then143, label %else144, !dbg !74

post.break135:                                    ; No predecessors!
  br label %merge128, !dbg !71

then143:                                          ; preds = %merge128
  %self146 = load i64, ptr %self, align 8, !dbg !76
  %call147 = call i64 @Parser.advance_lexeme(i64 %self146), !dbg !76
  store i64 %call147, ptr %entry_name, align 8, !dbg !76
  br label %merge145, !dbg !76

else144:                                          ; preds = %merge128
  %self148 = load i64, ptr %self, align 8, !dbg !76
  %self149 = load i64, ptr %self, align 8, !dbg !76
  %call150 = call i64 @Parser.cur_pos(i64 %self149), !dbg !76
  %call151 = call i64 @Parser.error(i64 %self148, i64 %call150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !76
  br label %while.cond152, !dbg !77

merge145:                                         ; preds = %post.cont, %then143
  %ifval187 = phi i64 [ %call147, %then143 ], [ 0, %post.cont ], !dbg !78
  %entry_type = alloca ptr, align 8, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %entry_type, align 8, !dbg !79
    #dbg_declare(ptr %entry_type, !40, !DIExpression(), !80)
  %self188 = load i64, ptr %self, align 8, !dbg !79
  %etag189 = call i64 @TokenKind.Colon(), !dbg !79
  %call190 = call i64 @Parser.expect(i64 %self188, i64 %etag189), !dbg !79
  %self191 = load i64, ptr %self, align 8, !dbg !79
  %etag192 = call i64 @TokenKind.Ident(), !dbg !79
  %call193 = call i64 @Parser.check(i64 %self191, i64 %etag192), !dbg !79
  %cond194 = trunc i64 %call193 to i1, !dbg !79
  br i1 %cond194, label %then195, label %else196, !dbg !79

while.cond152:                                    ; preds = %while.body153, %else144
  %self155 = load i64, ptr %self, align 8, !dbg !77
  %call156 = call i64 @Parser.at_end(i64 %self155), !dbg !77
  %not.cmp157 = icmp eq i64 %call156, 0, !dbg !77
  %not158 = zext i1 %not.cmp157 to i64, !dbg !77
  %and.l = trunc i64 %not158 to i1, !dbg !77
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !77

while.body153:                                    ; preds = %and.merge166
  %self175 = load i64, ptr %self, align 8, !dbg !77
  %call176 = call i64 @Parser.advance(i64 %self175), !dbg !77
  br label %while.cond152, !dbg !77

while.end154:                                     ; preds = %and.merge166
  %self177 = load i64, ptr %self, align 8, !dbg !77
  %etag178 = call i64 @TokenKind.Newline(), !dbg !77
  %call179 = call i64 @Parser.check(i64 %self177, i64 %etag178), !dbg !77
  %cond180 = trunc i64 %call179 to i1, !dbg !77
  br i1 %cond180, label %then181, label %else182, !dbg !77

and.rhs:                                          ; preds = %while.cond152
  %self159 = load i64, ptr %self, align 8, !dbg !77
  %etag160 = call i64 @TokenKind.Newline(), !dbg !77
  %call161 = call i64 @Parser.check(i64 %self159, i64 %etag160), !dbg !77
  %not.cmp162 = icmp eq i64 %call161, 0, !dbg !77
  %not163 = zext i1 %not.cmp162 to i64, !dbg !77
  %and.r = trunc i64 %not163 to i1, !dbg !77
  br label %and.merge, !dbg !77

and.merge:                                        ; preds = %and.rhs, %while.cond152
  %and = phi i64 [ 0, %while.cond152 ], [ %not163, %and.rhs ], !dbg !77
  %and.l164 = trunc i64 %and to i1, !dbg !77
  br i1 %and.l164, label %and.rhs165, label %and.merge166, !dbg !77

and.rhs165:                                       ; preds = %and.merge
  %self167 = load i64, ptr %self, align 8, !dbg !77
  %etag168 = call i64 @TokenKind.RBrace(), !dbg !77
  %call169 = call i64 @Parser.check(i64 %self167, i64 %etag168), !dbg !77
  %not.cmp170 = icmp eq i64 %call169, 0, !dbg !77
  %not171 = zext i1 %not.cmp170 to i64, !dbg !77
  %and.r172 = trunc i64 %not171 to i1, !dbg !77
  br label %and.merge166, !dbg !77

and.merge166:                                     ; preds = %and.rhs165, %and.merge
  %and173 = phi i64 [ 0, %and.merge ], [ %not171, %and.rhs165 ], !dbg !77
  %cond174 = trunc i64 %and173 to i1, !dbg !77
  br i1 %cond174, label %while.body153, label %while.end154, !dbg !77

then181:                                          ; preds = %while.end154
  %self184 = load i64, ptr %self, align 8, !dbg !77
  %call185 = call i64 @Parser.advance(i64 %self184), !dbg !77
  br label %merge183, !dbg !77

else182:                                          ; preds = %while.end154
  br label %merge183, !dbg !77

merge183:                                         ; preds = %else182, %then181
  %ifval186 = phi i64 [ %call185, %then181 ], [ 0, %else182 ], !dbg !77
  br label %while.cond, !dbg !78

post.cont:                                        ; No predecessors!
  br label %merge145, !dbg !78

then195:                                          ; preds = %merge145
  %self198 = load i64, ptr %self, align 8, !dbg !81
  %call199 = call i64 @Parser.advance_lexeme(i64 %self198), !dbg !81
  store i64 %call199, ptr %entry_type, align 8, !dbg !81
  br label %merge197, !dbg !81

else196:                                          ; preds = %merge145
  %self200 = load i64, ptr %self, align 8, !dbg !81
  %self201 = load i64, ptr %self, align 8, !dbg !81
  %call202 = call i64 @Parser.cur_pos(i64 %self201), !dbg !81
  %call203 = call i64 @Parser.error(i64 %self200, i64 %call202, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !81
  br label %merge197, !dbg !81

merge197:                                         ; preds = %else196, %then195
  %ifval204 = phi i64 [ %call199, %then195 ], [ %call203, %else196 ], !dbg !81
  %offset = alloca i64, align 8, !dbg !82
  store i64 0, ptr %offset, align 8, !dbg !82
    #dbg_declare(ptr %offset, !41, !DIExpression(), !83)
  %self205 = load i64, ptr %self, align 8, !dbg !82
  %etag206 = call i64 @TokenKind.At(), !dbg !82
  %call207 = call i64 @Parser.check(i64 %self205, i64 %etag206), !dbg !82
  %cond208 = trunc i64 %call207 to i1, !dbg !82
  br i1 %cond208, label %then209, label %else210, !dbg !82

then209:                                          ; preds = %merge197
  %self212 = load i64, ptr %self, align 8, !dbg !82
  %call213 = call i64 @Parser.advance(i64 %self212), !dbg !82
  %self214 = load i64, ptr %self, align 8, !dbg !82
  %etag215 = call i64 @TokenKind.IntLit(), !dbg !82
  %call216 = call i64 @Parser.check(i64 %self214, i64 %etag215), !dbg !82
  %cond217 = trunc i64 %call216 to i1, !dbg !82
  br i1 %cond217, label %then218, label %else219, !dbg !82

else210:                                          ; preds = %merge197
  %self231 = load i64, ptr %self, align 8, !dbg !67
  %self232 = load i64, ptr %self, align 8, !dbg !67
  %call233 = call i64 @Parser.cur_pos(i64 %self232), !dbg !67
  %call234 = call i64 @Parser.error(i64 %self231, i64 %call233, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !67
  br label %merge211, !dbg !67

merge211:                                         ; preds = %else210, %merge220
  %ifval235 = phi i64 [ %ifval230, %merge220 ], [ %call234, %else210 ], !dbg !67
  %entries236 = load i64, ptr %entries, align 8, !dbg !67
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !67
  %entry_name237 = load ptr, ptr %entry_name, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %entry_name237 to i64, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !67
  store i64 %v.i64, ptr %field, align 8, !dbg !67
  %field238 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !67
  store i64 %call138, ptr %field238, align 8, !dbg !67
  %entry_type239 = load ptr, ptr %entry_type, align 8, !dbg !67
  %v.i64240 = ptrtoint ptr %entry_type239 to i64, !dbg !67
  %field241 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !67
  store i64 %v.i64240, ptr %field241, align 8, !dbg !67
  %offset242 = load i64, ptr %offset, align 8, !dbg !67
  %field243 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !67
  store i64 %offset242, ptr %field243, align 8, !dbg !67
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !67
  %call244 = call i64 @List.push(i64 %entries236, i64 %struct.i64), !dbg !67
  %self245 = load i64, ptr %self, align 8, !dbg !67
  %call246 = call i64 @Parser.expect_newline(i64 %self245), !dbg !67
  br label %while.cond, !dbg !67

then218:                                          ; preds = %then209
  %self221 = load i64, ptr %self, align 8, !dbg !84
  %call222 = call i64 @Parser.advance_lexeme(i64 %self221), !dbg !84
  %lit223 = alloca i64, align 8, !dbg !84
  store i64 %call222, ptr %lit223, align 8, !dbg !84
    #dbg_declare(ptr %lit223, !42, !DIExpression(), !85)
  %self224 = load i64, ptr %self, align 8, !dbg !67
  %call225 = call i64 @Parser.parse_int_literal(i64 %self224, i64 %call222), !dbg !67
  store i64 %call225, ptr %offset, align 8, !dbg !67
  br label %merge220, !dbg !67

else219:                                          ; preds = %then209
  %self226 = load i64, ptr %self, align 8, !dbg !67
  %self227 = load i64, ptr %self, align 8, !dbg !67
  %call228 = call i64 @Parser.cur_pos(i64 %self227), !dbg !67
  %call229 = call i64 @Parser.error(i64 %self226, i64 %call228, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !67
  br label %merge220, !dbg !67

merge220:                                         ; preds = %else219, %then218
  %ifval230 = phi i64 [ %call225, %then218 ], [ %call229, %else219 ], !dbg !67
  br label %merge211, !dbg !67

then251:                                          ; preds = %while.end
  %self254 = load i64, ptr %self, align 8, !dbg !67
  %call255 = call i64 @Parser.advance(i64 %self254), !dbg !67
  br label %merge253, !dbg !67

else252:                                          ; preds = %while.end
  %self256 = load i64, ptr %self, align 8, !dbg !67
  %call257 = call i64 @Parser.at_end(i64 %self256), !dbg !67
  %cond258 = trunc i64 %call257 to i1, !dbg !67
  br i1 %cond258, label %then259, label %else260, !dbg !67

merge253:                                         ; preds = %merge261, %then251
  %ifval269 = phi i64 [ %call255, %then251 ], [ %ifval268, %merge261 ], !dbg !67
  %struct270 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !86
  %is_pub271 = load i64, ptr %is_pub, align 8, !dbg !86
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct270, i32 0, i32 0, !dbg !86
  store i64 %is_pub271, ptr %field272, align 8, !dbg !86
  %field273 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct270, i32 0, i32 1, !dbg !86
  store i64 %call, ptr %field273, align 8, !dbg !86
  %name274 = load ptr, ptr %name, align 8, !dbg !86
  %v.i64275 = ptrtoint ptr %name274 to i64, !dbg !86
  %field276 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct270, i32 0, i32 2, !dbg !86
  store i64 %v.i64275, ptr %field276, align 8, !dbg !86
  %base277 = load i64, ptr %base, align 8, !dbg !86
  %field278 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct270, i32 0, i32 3, !dbg !86
  store i64 %base277, ptr %field278, align 8, !dbg !86
  %stride279 = load i64, ptr %stride, align 8, !dbg !86
  %field280 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct270, i32 0, i32 4, !dbg !86
  store i64 %stride279, ptr %field280, align 8, !dbg !86
  %entries281 = load i64, ptr %entries, align 8, !dbg !86
  %field282 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct270, i32 0, i32 5, !dbg !86
  store i64 %entries281, ptr %field282, align 8, !dbg !86
  %struct.i64283 = ptrtoint ptr %struct270 to i64, !dbg !86
  ret i64 %struct.i64283, !dbg !86

then259:                                          ; preds = %else252
  %self262 = load i64, ptr %self, align 8, !dbg !67
  %concat263 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !67
  %concat.i64264 = ptrtoint ptr %concat263 to i64, !dbg !67
  %concat265 = call ptr @__vela_string_concat(i64 %concat.i64264, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !67
  %concat.i64266 = ptrtoint ptr %concat265 to i64, !dbg !67
  %call267 = call i64 @Parser.error(i64 %self262, i64 %call, i64 %concat.i64266), !dbg !67
  br label %merge261, !dbg !67

else260:                                          ; preds = %else252
  br label %merge261, !dbg !67

merge261:                                         ; preds = %else260, %then259
  %ifval268 = phi i64 [ %call267, %then259 ], [ 0, %else260 ], !dbg !67
  br label %merge253, !dbg !67
}

declare i64 @TokenKind.KwPeriph()

declare i64 @TokenKind.Comma()

declare i64 @str_eq(ptr, ptr)

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @TokenKind.LBrace()

declare i64 @List.new()

declare i64 @Parser.at_end(i64)

declare i64 @TokenKind.RBrace()

declare i64 @Parser.is_decl_start(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @TokenKind.Newline()

declare i64 @List.push(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl_mmio.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_register_decl", linkageName: "Parser.parse_register_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11}
!6 = !DILocalVariable(name: "reg_pos", scope: !2, file: !1, line: 10, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "name", scope: !2, file: !1, line: 11, type: !7)
!9 = !DILocalVariable(name: "bf_type", scope: !2, file: !1, line: 19, type: !7)
!10 = !DILocalVariable(name: "addr", scope: !2, file: !1, line: 32, type: !7)
!11 = !DILocalVariable(name: "lit", scope: !2, file: !1, line: 36, type: !7)
!12 = !DILocation(line: 10, column: 9, scope: !2)
!13 = !DILocation(line: 10, scope: !2)
!14 = !DILocation(line: 11, column: 9, scope: !2)
!15 = !DILocation(line: 11, scope: !2)
!16 = !DILocation(line: 13, column: 18, scope: !2)
!17 = !DILocation(line: 19, column: 9, scope: !2)
!18 = !DILocation(line: 19, scope: !2)
!19 = !DILocation(line: 23, column: 25, scope: !2)
!20 = !DILocation(line: 32, column: 9, scope: !2)
!21 = !DILocation(line: 32, scope: !2)
!22 = !DILocation(line: 37, column: 22, scope: !2)
!23 = !DILocation(line: 47, column: 9, scope: !2)
!24 = !DILocation(line: 36, column: 17, scope: !2)
!25 = !DILocation(line: 36, scope: !2)
!26 = distinct !DISubprogram(name: "Parser.parse_periph_decl", linkageName: "Parser.parse_periph_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42}
!28 = !DILocalVariable(name: "periph_pos", scope: !26, file: !1, line: 58, type: !7)
!29 = !DILocalVariable(name: "name", scope: !26, file: !1, line: 59, type: !7)
!30 = !DILocalVariable(name: "base", scope: !26, file: !1, line: 67, type: !7)
!31 = !DILocalVariable(name: "lit", scope: !26, file: !1, line: 71, type: !7)
!32 = !DILocalVariable(name: "stride", scope: !26, file: !1, line: 81, type: !7)
!33 = !DILocalVariable(name: "kw", scope: !26, file: !1, line: 86, type: !7)
!34 = !DILocalVariable(name: "lit", scope: !26, file: !1, line: 91, type: !7)
!35 = !DILocalVariable(name: "entries", scope: !26, file: !1, line: 106, type: !7)
!36 = !DILocalVariable(name: "rb", scope: !26, file: !1, line: 107, type: !7)
!37 = !DILocalVariable(name: "steps", scope: !26, file: !1, line: 108, type: !7)
!38 = !DILocalVariable(name: "entry_pos", scope: !26, file: !1, line: 124, type: !7)
!39 = !DILocalVariable(name: "entry_name", scope: !26, file: !1, line: 125, type: !7)
!40 = !DILocalVariable(name: "entry_type", scope: !26, file: !1, line: 138, type: !7)
!41 = !DILocalVariable(name: "offset", scope: !26, file: !1, line: 147, type: !7)
!42 = !DILocalVariable(name: "lit", scope: !26, file: !1, line: 151, type: !7)
!43 = !DILocation(line: 58, column: 9, scope: !26)
!44 = !DILocation(line: 58, scope: !26)
!45 = !DILocation(line: 59, column: 9, scope: !26)
!46 = !DILocation(line: 59, scope: !26)
!47 = !DILocation(line: 61, column: 18, scope: !26)
!48 = !DILocation(line: 67, column: 9, scope: !26)
!49 = !DILocation(line: 67, scope: !26)
!50 = !DILocation(line: 72, column: 22, scope: !26)
!51 = !DILocation(line: 81, column: 9, scope: !26)
!52 = !DILocation(line: 81, scope: !26)
!53 = !DILocation(line: 71, column: 17, scope: !26)
!54 = !DILocation(line: 71, scope: !26)
!55 = !DILocation(line: 92, column: 28, scope: !26)
!56 = !DILocation(line: 106, column: 9, scope: !26)
!57 = !DILocation(line: 106, scope: !26)
!58 = !DILocation(line: 107, column: 9, scope: !26)
!59 = !DILocation(line: 107, scope: !26)
!60 = !DILocation(line: 108, column: 9, scope: !26)
!61 = !DILocation(line: 108, scope: !26)
!62 = !DILocation(line: 109, column: 9, scope: !26)
!63 = !DILocation(line: 86, column: 17, scope: !26)
!64 = !DILocation(line: 86, scope: !26)
!65 = !DILocation(line: 91, column: 21, scope: !26)
!66 = !DILocation(line: 91, scope: !26)
!67 = !DILocation(line: 152, column: 28, scope: !26)
!68 = !DILocation(line: 112, column: 17, scope: !26)
!69 = !DILocation(line: 114, column: 19, scope: !26)
!70 = !DILocation(line: 117, column: 17, scope: !26)
!71 = !DILocation(line: 121, column: 17, scope: !26)
!72 = !DILocation(line: 124, column: 13, scope: !26)
!73 = !DILocation(line: 124, scope: !26)
!74 = !DILocation(line: 125, column: 13, scope: !26)
!75 = !DILocation(line: 125, scope: !26)
!76 = !DILocation(line: 127, column: 28, scope: !26)
!77 = !DILocation(line: 130, column: 17, scope: !26)
!78 = !DILocation(line: 134, column: 17, scope: !26)
!79 = !DILocation(line: 138, column: 13, scope: !26)
!80 = !DILocation(line: 138, scope: !26)
!81 = !DILocation(line: 141, column: 28, scope: !26)
!82 = !DILocation(line: 147, column: 13, scope: !26)
!83 = !DILocation(line: 147, scope: !26)
!84 = !DILocation(line: 151, column: 21, scope: !26)
!85 = !DILocation(line: 151, scope: !26)
!86 = !DILocation(line: 170, column: 9, scope: !26)
