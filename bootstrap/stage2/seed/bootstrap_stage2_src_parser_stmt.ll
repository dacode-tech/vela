; ModuleID = 'bootstrap/stage2/src/parser/stmt.vl'
source_filename = "bootstrap/stage2/src/parser/stmt.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.1 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"expected variable name after 'var', got \00" }>
@.vstr.2 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"expected type after ':' in variable declaration, got \00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.4 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"expected constant name after 'const', got \00" }>
@.vstr.5 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"expected type after ':' in constant declaration, got \00" }>
@.vstr.6 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"expected '=' after constant declaration, got \00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"for\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"for\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"while\00" }>
@.vstr.10 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected block after '\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"', got \00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected '{' after asm\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"expected variable or literal after '<-' in asm input\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.23 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"expected '<-' after in(class) in asm block\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.25 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"volatile\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"out\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"inout\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"clobber\00" }>
@.vstr.29 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"clobbers\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.31 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"unexpected asm directive\00" }>
@.vstr.32 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"expected instruction string or directive in asm block\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"__vela_asm\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"reg\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"reg\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"gpr\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"reg\00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"=r\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"gpr\00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"=r\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @vela_asm_join(i64, i64)

declare i64 @vela_asm_wrap_brace(i64, i64)

declare i64 @vela_asm_comma_join(i64, i64)

define i64 @Parser.parse_stmt(i64 %0) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !tbaa !8
  %call = call i64 @Parser.check(i64 %self1, i64 19)
  %cond = trunc i64 %call to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !12, !tbaa !8
  %call3 = call i64 @Parser.parse_return_stmt(i64 %self2), !dbg !12
  ret i64 %call3, !dbg !12

else:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !12, !tbaa !8
  %call5 = call i64 @Parser.check(i64 %self4, i64 12), !dbg !12
  %cond6 = trunc i64 %call5 to i1, !dbg !12
  br i1 %cond6, label %then7, label %else8, !dbg !12

merge:                                            ; preds = %merge9
  %self78 = load i64, ptr %self, align 8, !dbg !13, !tbaa !8
  %call79 = call i64 @Parser.check(i64 %self78, i64 3), !dbg !13
  %cond80 = trunc i64 %call79 to i1, !dbg !13
  br i1 %cond80, label %then81, label %else82, !dbg !13

then7:                                            ; preds = %else
  %self10 = load i64, ptr %self, align 8, !dbg !14, !tbaa !8
  %call11 = call i64 @Parser.parse_var_decl(i64 %self10), !dbg !14
  ret i64 %call11, !dbg !14

else8:                                            ; preds = %else
  %self12 = load i64, ptr %self, align 8, !dbg !14, !tbaa !8
  %call13 = call i64 @Parser.check(i64 %self12, i64 11), !dbg !14
  %cond14 = trunc i64 %call13 to i1, !dbg !14
  br i1 %cond14, label %then15, label %else16, !dbg !14

merge9:                                           ; preds = %merge17
  br label %merge, !dbg !13

then15:                                           ; preds = %else8
  %self18 = load i64, ptr %self, align 8, !dbg !15, !tbaa !8
  %call19 = call i64 @Parser.parse_const_decl(i64 %self18), !dbg !15
  ret i64 %call19, !dbg !15

else16:                                           ; preds = %else8
  %self20 = load i64, ptr %self, align 8, !dbg !15, !tbaa !8
  %call21 = call i64 @Parser.check(i64 %self20, i64 23), !dbg !15
  %cond22 = trunc i64 %call21 to i1, !dbg !15
  br i1 %cond22, label %then23, label %else24, !dbg !15

merge17:                                          ; preds = %merge25
  br label %merge9, !dbg !13

then23:                                           ; preds = %else16
  %self26 = load i64, ptr %self, align 8, !dbg !16, !tbaa !8
  %call27 = call i64 @Parser.parse_for_stmt(i64 %self26), !dbg !16
  ret i64 %call27, !dbg !16

else24:                                           ; preds = %else16
  %self28 = load i64, ptr %self, align 8, !dbg !16, !tbaa !8
  %call29 = call i64 @Parser.check(i64 %self28, i64 24), !dbg !16
  %cond30 = trunc i64 %call29 to i1, !dbg !16
  br i1 %cond30, label %then31, label %else32, !dbg !16

merge25:                                          ; preds = %merge33
  br label %merge17, !dbg !13

then31:                                           ; preds = %else24
  %self34 = load i64, ptr %self, align 8, !dbg !17, !tbaa !8
  %call35 = call i64 @Parser.parse_while_stmt(i64 %self34), !dbg !17
  ret i64 %call35, !dbg !17

else32:                                           ; preds = %else24
  %self36 = load i64, ptr %self, align 8, !dbg !17, !tbaa !8
  %call37 = call i64 @Parser.check(i64 %self36, i64 26), !dbg !17
  %cond38 = trunc i64 %call37 to i1, !dbg !17
  br i1 %cond38, label %then39, label %else40, !dbg !17

merge33:                                          ; preds = %merge41
  br label %merge25, !dbg !13

then39:                                           ; preds = %else32
  %self42 = load i64, ptr %self, align 8, !dbg !18, !tbaa !8
  %call43 = call i64 @Parser.parse_break_stmt(i64 %self42), !dbg !18
  ret i64 %call43, !dbg !18

else40:                                           ; preds = %else32
  %self44 = load i64, ptr %self, align 8, !dbg !18, !tbaa !8
  %call45 = call i64 @Parser.check(i64 %self44, i64 27), !dbg !18
  %cond46 = trunc i64 %call45 to i1, !dbg !18
  br i1 %cond46, label %then47, label %else48, !dbg !18

merge41:                                          ; preds = %merge49
  br label %merge33, !dbg !13

then47:                                           ; preds = %else40
  %self50 = load i64, ptr %self, align 8, !dbg !19, !tbaa !8
  %call51 = call i64 @Parser.parse_continue_stmt(i64 %self50), !dbg !19
  ret i64 %call51, !dbg !19

else48:                                           ; preds = %else40
  %self52 = load i64, ptr %self, align 8, !dbg !19, !tbaa !8
  %call53 = call i64 @Parser.check(i64 %self52, i64 28), !dbg !19
  %cond54 = trunc i64 %call53 to i1, !dbg !19
  br i1 %cond54, label %then55, label %else56, !dbg !19

merge49:                                          ; preds = %merge57
  br label %merge41, !dbg !13

then55:                                           ; preds = %else48
  %self58 = load i64, ptr %self, align 8, !dbg !20, !tbaa !8
  %call59 = call i64 @Parser.parse_defer_stmt(i64 %self58), !dbg !20
  ret i64 %call59, !dbg !20

else56:                                           ; preds = %else48
  %self60 = load i64, ptr %self, align 8, !dbg !20, !tbaa !8
  %call61 = call i64 @Parser.check(i64 %self60, i64 38), !dbg !20
  %cond62 = trunc i64 %call61 to i1, !dbg !20
  br i1 %cond62, label %then63, label %else64, !dbg !20

merge57:                                          ; preds = %merge65
  br label %merge49, !dbg !13

then63:                                           ; preds = %else56
  %self66 = load i64, ptr %self, align 8, !dbg !21, !tbaa !8
  %call67 = call i64 @Parser.parse_errdefer_stmt(i64 %self66), !dbg !21
  ret i64 %call67, !dbg !21

else64:                                           ; preds = %else56
  %self68 = load i64, ptr %self, align 8, !dbg !21, !tbaa !8
  %call69 = call i64 @Parser.check(i64 %self68, i64 22), !dbg !21
  %cond70 = trunc i64 %call69 to i1, !dbg !21
  br i1 %cond70, label %then71, label %else72, !dbg !21

merge65:                                          ; preds = %merge73
  br label %merge57, !dbg !13

then71:                                           ; preds = %else64
  %self74 = load i64, ptr %self, align 8, !dbg !22, !tbaa !8
  %call75 = call i64 @Parser.parse_match_expr(i64 %self74), !dbg !22
  %expr = alloca i64, align 8, !dbg !22
  store i64 %call75, ptr %expr, align 8, !dbg !22
    #dbg_declare(ptr %expr, !6, !DIExpression(), !23)
  %self76 = load i64, ptr %self, align 8, !dbg !13, !tbaa !8
  %call77 = call i64 @Parser.finish_expr_stmt(i64 %self76, i64 %call75), !dbg !13
  ret i64 %call77, !dbg !13

else72:                                           ; preds = %else64
  br label %merge73, !dbg !13

merge73:                                          ; preds = %else72
  br label %merge65, !dbg !13

then81:                                           ; preds = %merge
  %self84 = load i64, ptr %self, align 8, !dbg !13, !tbaa !8
  %call85 = call i64 @Parser.is_asm_start(i64 %self84), !dbg !13
  %cond86 = trunc i64 %call85 to i1, !dbg !13
  br i1 %cond86, label %then87, label %else88, !dbg !13

else82:                                           ; preds = %merge
  br label %merge83, !dbg !24

merge83:                                          ; preds = %else82, %merge89
  %ifval = phi i64 [ 0, %merge89 ], [ 0, %else82 ], !dbg !24
  %self92 = load i64, ptr %self, align 8, !dbg !25, !tbaa !8
  %call93 = call i64 @Parser.parse_expr_or_assign_stmt(i64 %self92), !dbg !25
  ret i64 %call93, !dbg !25

then87:                                           ; preds = %then81
  %self90 = load i64, ptr %self, align 8, !dbg !24, !tbaa !8
  %call91 = call i64 @Parser.parse_asm_stmt(i64 %self90), !dbg !24
  ret i64 %call91, !dbg !24

else88:                                           ; preds = %then81
  br label %merge89, !dbg !24

merge89:                                          ; preds = %else88
  br label %merge83, !dbg !24
}

declare i64 @Parser.check(i64, i64)

define i64 @Parser.parse_return_stmt(i64 %0) !dbg !26 {
entry:
  %self = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %self, align 8, !dbg !25
  %self1 = load i64, ptr %self, align 8, !dbg !30, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 19), !dbg !30
  %pos = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %pos, align 8, !dbg !30
    #dbg_declare(ptr %pos, !28, !DIExpression(), !31)
  %value = alloca i64, align 8, !dbg !32
  %etag = call i64 @Option.None(), !dbg !32
  store i64 %etag, ptr %value, align 8, !dbg !32, !tbaa !8
    #dbg_declare(ptr %value, !29, !DIExpression(), !33)
  %self2 = load i64, ptr %self, align 8, !dbg !32, !tbaa !8
  %call3 = call i64 @Parser.check(i64 %self2, i64 2), !dbg !32
  %not.cmp = icmp eq i64 %call3, 0, !dbg !32
  %not = zext i1 %not.cmp to i64, !dbg !32
  %and.l = trunc i64 %not to i1, !dbg !32
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !32

and.rhs:                                          ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !32, !tbaa !8
  %call5 = call i64 @Parser.check(i64 %self4, i64 56), !dbg !32
  %not.cmp6 = icmp eq i64 %call5, 0, !dbg !32
  %not7 = zext i1 %not.cmp6 to i64, !dbg !32
  %and.r = trunc i64 %not7 to i1, !dbg !32
  br label %and.merge, !dbg !32

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %not7, %and.rhs ], !dbg !32
  %and.l8 = trunc i64 %and to i1, !dbg !32
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !32

and.rhs9:                                         ; preds = %and.merge
  %self11 = load i64, ptr %self, align 8, !dbg !32, !tbaa !8
  %call12 = call i64 @Parser.check(i64 %self11, i64 1), !dbg !32
  %not.cmp13 = icmp eq i64 %call12, 0, !dbg !32
  %not14 = zext i1 %not.cmp13 to i64, !dbg !32
  %and.r15 = trunc i64 %not14 to i1, !dbg !32
  br label %and.merge10, !dbg !32

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and16 = phi i64 [ 0, %and.merge ], [ %not14, %and.rhs9 ], !dbg !32
  %cond = trunc i64 %and16 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %and.merge10
  %tag = call i64 @Option.Some(), !dbg !34
  %self17 = load i64, ptr %self, align 8, !dbg !34, !tbaa !8
  %call18 = call i64 @Parser.parse_expr(i64 %self17), !dbg !34
  %shl = shl i64 %call18, 8, !dbg !34
  %enum = or i64 %shl, %tag, !dbg !34
  store i64 %enum, ptr %value, align 8, !dbg !34, !tbaa !8
  br label %merge, !dbg !34

else:                                             ; preds = %and.merge10
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %enum, %then ], [ 0, %else ], !dbg !34
  %self19 = load i64, ptr %self, align 8, !dbg !34, !tbaa !8
  %call20 = call i64 @Parser.expect_newline(i64 %self19), !dbg !34
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !35
  store i64 %call, ptr %field, align 8, !dbg !35
  %value21 = load i64, ptr %value, align 8, !dbg !35, !tbaa !8
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !35
  store i64 %value21, ptr %field22, align 8, !dbg !35
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !35
  %shl23 = shl i64 %struct.i64, 8, !dbg !35
  %enum24 = or i64 %shl23, 1, !dbg !35
  ret i64 %enum24, !dbg !35
}

define i64 @Parser.parse_var_decl(i64 %0) !dbg !36 {
entry:
  %self = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %self, align 8, !dbg !35
  %self1 = load i64, ptr %self, align 8, !dbg !42, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 12), !dbg !42
  %pos = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %pos, align 8, !dbg !42
    #dbg_declare(ptr %pos, !38, !DIExpression(), !43)
  %name = alloca i64, align 8, !dbg !44
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !44, !tbaa !8
    #dbg_declare(ptr %name, !39, !DIExpression(), !45)
  %self2 = load i64, ptr %self, align 8, !dbg !44, !tbaa !8
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !44
  %cond = trunc i64 %call3 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !46, !tbaa !8
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !46
  store i64 %call5, ptr %name, align 8, !dbg !46, !tbaa !8
  br label %merge, !dbg !46

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !46, !tbaa !8
  %self7 = load i64, ptr %self, align 8, !dbg !46, !tbaa !8
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !46
  %self9 = load i64, ptr %self, align 8, !dbg !46, !tbaa !8
  %call10 = call i64 @Parser.cur_kind(i64 %self9), !dbg !46
  %call11 = call i64 @token_name(i64 %call10), !dbg !46
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call11), !dbg !46
  %call12 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 %concat), !dbg !46
  br label %merge, !dbg !46

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call12, %else ], !dbg !46
  %type_expr = alloca i64, align 8, !dbg !47
  %etag = call i64 @Option.None(), !dbg !47
  store i64 %etag, ptr %type_expr, align 8, !dbg !47, !tbaa !8
    #dbg_declare(ptr %type_expr, !40, !DIExpression(), !48)
  %self13 = load i64, ptr %self, align 8, !dbg !47, !tbaa !8
  %call14 = call i64 @Parser.check(i64 %self13, i64 61), !dbg !47
  %cond15 = trunc i64 %call14 to i1, !dbg !47
  br i1 %cond15, label %then16, label %else17, !dbg !47

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !47, !tbaa !8
  %call20 = call i64 @Parser.advance(i64 %self19), !dbg !47
  %self21 = load i64, ptr %self, align 8, !dbg !47, !tbaa !8
  %call22 = call i64 @Parser.is_type_start_token(i64 %self21), !dbg !47
  %cond23 = trunc i64 %call22 to i1, !dbg !47
  br i1 %cond23, label %then24, label %else25, !dbg !47

else17:                                           ; preds = %merge
  br label %merge18, !dbg !49

merge18:                                          ; preds = %else17, %merge26
  %ifval38 = phi i64 [ %ifval37, %merge26 ], [ 0, %else17 ], !dbg !49
  %value = alloca i64, align 8, !dbg !50
  %etag39 = call i64 @Option.None(), !dbg !50
  store i64 %etag39, ptr %value, align 8, !dbg !50, !tbaa !8
    #dbg_declare(ptr %value, !41, !DIExpression(), !51)
  %self40 = load i64, ptr %self, align 8, !dbg !50, !tbaa !8
  %call41 = call i64 @Parser.check(i64 %self40, i64 66), !dbg !50
  %cond42 = trunc i64 %call41 to i1, !dbg !50
  br i1 %cond42, label %then43, label %else44, !dbg !50

then24:                                           ; preds = %then16
  %tag = call i64 @Option.Some(), !dbg !49
  %self27 = load i64, ptr %self, align 8, !dbg !49, !tbaa !8
  %call28 = call i64 @Parser.parse_type(i64 %self27), !dbg !49
  %shl = shl i64 %call28, 8, !dbg !49
  %enum = or i64 %shl, %tag, !dbg !49
  store i64 %enum, ptr %type_expr, align 8, !dbg !49, !tbaa !8
  br label %merge26, !dbg !49

else25:                                           ; preds = %then16
  %self29 = load i64, ptr %self, align 8, !dbg !49, !tbaa !8
  %self30 = load i64, ptr %self, align 8, !dbg !49, !tbaa !8
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !49
  %self32 = load i64, ptr %self, align 8, !dbg !49, !tbaa !8
  %call33 = call i64 @Parser.cur_kind(i64 %self32), !dbg !49
  %call34 = call i64 @token_name(i64 %call33), !dbg !49
  %concat35 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call34), !dbg !49
  %call36 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 %concat35), !dbg !49
  br label %merge26, !dbg !49

merge26:                                          ; preds = %else25, %then24
  %ifval37 = phi i64 [ %enum, %then24 ], [ %call36, %else25 ], !dbg !49
  br label %merge18, !dbg !49

then43:                                           ; preds = %merge18
  %self46 = load i64, ptr %self, align 8, !dbg !50, !tbaa !8
  %call47 = call i64 @Parser.advance(i64 %self46), !dbg !50
  %tag48 = call i64 @Option.Some(), !dbg !52
  %self49 = load i64, ptr %self, align 8, !dbg !52, !tbaa !8
  %call50 = call i64 @Parser.parse_expr(i64 %self49), !dbg !52
  %shl51 = shl i64 %call50, 8, !dbg !52
  %enum52 = or i64 %shl51, %tag48, !dbg !52
  store i64 %enum52, ptr %value, align 8, !dbg !52, !tbaa !8
  br label %merge45, !dbg !52

else44:                                           ; preds = %merge18
  br label %merge45, !dbg !52

merge45:                                          ; preds = %else44, %then43
  %ifval53 = phi i64 [ %enum52, %then43 ], [ 0, %else44 ], !dbg !52
  %self54 = load i64, ptr %self, align 8, !dbg !52, !tbaa !8
  %call55 = call i64 @Parser.expect_newline(i64 %self54), !dbg !52
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 %call, ptr %field, align 8, !dbg !53
  %name56 = load i64, ptr %name, align 8, !dbg !53, !tbaa !8
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 %name56, ptr %field57, align 8, !dbg !53
  %type_expr58 = load i64, ptr %type_expr, align 8, !dbg !53, !tbaa !8
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 %type_expr58, ptr %field59, align 8, !dbg !53
  %value60 = load i64, ptr %value, align 8, !dbg !53, !tbaa !8
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 %value60, ptr %field61, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  %shl62 = shl i64 %struct.i64, 8, !dbg !53
  %enum63 = or i64 %shl62, 3, !dbg !53
  ret i64 %enum63, !dbg !53
}

define i64 @Parser.parse_const_decl(i64 %0) !dbg !54 {
entry:
  %self = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %self, align 8, !dbg !53
  %self1 = load i64, ptr %self, align 8, !dbg !60, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 11), !dbg !60
  %pos = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %pos, align 8, !dbg !60
    #dbg_declare(ptr %pos, !56, !DIExpression(), !61)
  %name = alloca i64, align 8, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !62, !tbaa !8
    #dbg_declare(ptr %name, !57, !DIExpression(), !63)
  %self2 = load i64, ptr %self, align 8, !dbg !62, !tbaa !8
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !62
  %cond = trunc i64 %call3 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !64, !tbaa !8
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !64
  store i64 %call5, ptr %name, align 8, !dbg !64, !tbaa !8
  br label %merge, !dbg !64

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !64, !tbaa !8
  %self7 = load i64, ptr %self, align 8, !dbg !64, !tbaa !8
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !64
  %self9 = load i64, ptr %self, align 8, !dbg !64, !tbaa !8
  %call10 = call i64 @Parser.cur_kind(i64 %self9), !dbg !64
  %call11 = call i64 @token_name(i64 %call10), !dbg !64
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call11), !dbg !64
  %call12 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 %concat), !dbg !64
  br label %merge, !dbg !64

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call12, %else ], !dbg !64
  %type_expr = alloca i64, align 8, !dbg !65
  %etag = call i64 @Option.None(), !dbg !65
  store i64 %etag, ptr %type_expr, align 8, !dbg !65, !tbaa !8
    #dbg_declare(ptr %type_expr, !58, !DIExpression(), !66)
  %self13 = load i64, ptr %self, align 8, !dbg !65, !tbaa !8
  %call14 = call i64 @Parser.check(i64 %self13, i64 61), !dbg !65
  %cond15 = trunc i64 %call14 to i1, !dbg !65
  br i1 %cond15, label %then16, label %else17, !dbg !65

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !65, !tbaa !8
  %call20 = call i64 @Parser.advance(i64 %self19), !dbg !65
  %self21 = load i64, ptr %self, align 8, !dbg !65, !tbaa !8
  %call22 = call i64 @Parser.is_type_start_token(i64 %self21), !dbg !65
  %cond23 = trunc i64 %call22 to i1, !dbg !65
  br i1 %cond23, label %then24, label %else25, !dbg !65

else17:                                           ; preds = %merge
  br label %merge18, !dbg !67

merge18:                                          ; preds = %else17, %merge26
  %ifval38 = phi i64 [ %ifval37, %merge26 ], [ 0, %else17 ], !dbg !67
  %self39 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %call40 = call i64 @Parser.check(i64 %self39, i64 66), !dbg !67
  %cond41 = trunc i64 %call40 to i1, !dbg !67
  br i1 %cond41, label %then42, label %else43, !dbg !67

then24:                                           ; preds = %then16
  %tag = call i64 @Option.Some(), !dbg !67
  %self27 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %call28 = call i64 @Parser.parse_type(i64 %self27), !dbg !67
  %shl = shl i64 %call28, 8, !dbg !67
  %enum = or i64 %shl, %tag, !dbg !67
  store i64 %enum, ptr %type_expr, align 8, !dbg !67, !tbaa !8
  br label %merge26, !dbg !67

else25:                                           ; preds = %then16
  %self29 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %self30 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !67
  %self32 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %call33 = call i64 @Parser.cur_kind(i64 %self32), !dbg !67
  %call34 = call i64 @token_name(i64 %call33), !dbg !67
  %concat35 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call34), !dbg !67
  %call36 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 %concat35), !dbg !67
  br label %merge26, !dbg !67

merge26:                                          ; preds = %else25, %then24
  %ifval37 = phi i64 [ %enum, %then24 ], [ %call36, %else25 ], !dbg !67
  br label %merge18, !dbg !67

then42:                                           ; preds = %merge18
  %self45 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %call46 = call i64 @Parser.advance(i64 %self45), !dbg !67
  br label %merge44, !dbg !67

else43:                                           ; preds = %merge18
  %self47 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %self48 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %call49 = call i64 @Parser.cur_pos(i64 %self48), !dbg !67
  %self50 = load i64, ptr %self, align 8, !dbg !67, !tbaa !8
  %call51 = call i64 @Parser.cur_kind(i64 %self50), !dbg !67
  %call52 = call i64 @token_name(i64 %call51), !dbg !67
  %concat53 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call52), !dbg !67
  %call54 = call i64 @Parser.error(i64 %self47, i64 %call49, i64 %concat53), !dbg !67
  br label %merge44, !dbg !67

merge44:                                          ; preds = %else43, %then42
  %ifval55 = phi i64 [ %call46, %then42 ], [ %call54, %else43 ], !dbg !67
  %self56 = load i64, ptr %self, align 8, !dbg !68, !tbaa !8
  %call57 = call i64 @Parser.parse_expr(i64 %self56), !dbg !68
  %value = alloca i64, align 8, !dbg !68
  store i64 %call57, ptr %value, align 8, !dbg !68
    #dbg_declare(ptr %value, !59, !DIExpression(), !69)
  %self58 = load i64, ptr %self, align 8, !dbg !68, !tbaa !8
  %call59 = call i64 @Parser.expect_newline(i64 %self58), !dbg !68
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %call, ptr %field, align 8, !dbg !70
  %name60 = load i64, ptr %name, align 8, !dbg !70, !tbaa !8
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 %name60, ptr %field61, align 8, !dbg !70
  %type_expr62 = load i64, ptr %type_expr, align 8, !dbg !70, !tbaa !8
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !70
  store i64 %type_expr62, ptr %field63, align 8, !dbg !70
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !70
  store i64 %call57, ptr %field64, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  %shl65 = shl i64 %struct.i64, 8, !dbg !70
  %enum66 = or i64 %shl65, 4, !dbg !70
  ret i64 %enum66, !dbg !70
}

define i64 @Parser.parse_for_stmt(i64 %0) !dbg !71 {
entry:
  %self = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %self, align 8, !dbg !70
  %self1 = load i64, ptr %self, align 8, !dbg !80, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 23), !dbg !80
  %for_pos = alloca i64, align 8, !dbg !80
  store i64 %call, ptr %for_pos, align 8, !dbg !80
    #dbg_declare(ptr %for_pos, !73, !DIExpression(), !81)
  %self2 = load i64, ptr %self, align 8, !dbg !80, !tbaa !8
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !80
  %and.l = trunc i64 %call3 to i1, !dbg !80
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !80

and.rhs:                                          ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !80, !tbaa !8
  %call5 = call i64 @Parser.peek_kind(i64 %self4), !dbg !80
  %eq = icmp eq i64 %call5, 25, !dbg !80
  %eq.i64 = zext i1 %eq to i64, !dbg !80
  %and.r = trunc i64 %eq.i64 to i1, !dbg !80
  br label %and.merge, !dbg !80

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !80
  %cond = trunc i64 %and to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %and.merge
  %self6 = load i64, ptr %self, align 8, !dbg !82, !tbaa !8
  %call7 = call i64 @Parser.cur_pos(i64 %self6), !dbg !82
  %name_pos = alloca i64, align 8, !dbg !82
  store i64 %call7, ptr %name_pos, align 8, !dbg !82
    #dbg_declare(ptr %name_pos, !74, !DIExpression(), !83)
  %self8 = load i64, ptr %self, align 8, !dbg !84, !tbaa !8
  %call9 = call i64 @Parser.advance_lexeme(i64 %self8), !dbg !84
  %name = alloca i64, align 8, !dbg !84
  store i64 %call9, ptr %name, align 8, !dbg !84
    #dbg_declare(ptr %name, !75, !DIExpression(), !85)
  %self10 = load i64, ptr %self, align 8, !dbg !84, !tbaa !8
  %call11 = call i64 @Parser.expect(i64 %self10, i64 25), !dbg !84
  %self12 = load i64, ptr %self, align 8, !dbg !86, !tbaa !8
  %call13 = call i64 @Parser.parse_expr(i64 %self12), !dbg !86
  %iter_expr = alloca i64, align 8, !dbg !86
  store i64 %call13, ptr %iter_expr, align 8, !dbg !86
    #dbg_declare(ptr %iter_expr, !76, !DIExpression(), !87)
  %self14 = load i64, ptr %self, align 8, !dbg !88, !tbaa !8
  %call15 = call i64 @Parser.parse_loop_body(i64 %self14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !88
  %body = alloca i64, align 8, !dbg !88
  store i64 %call15, ptr %body, align 8, !dbg !88
    #dbg_declare(ptr %body, !77, !DIExpression(), !89)
  %match.res = alloca i64, align 8, !dbg !88
  store i64 0, ptr %match.res, align 8, !dbg !88
  %tag = and i64 %call13, 255, !dbg !88
  %match.cmp = icmp eq i64 %tag, 19, !dbg !88
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !88

else:                                             ; preds = %and.merge
  br label %merge, !dbg !90

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !90
  %self56 = load i64, ptr %self, align 8, !dbg !91, !tbaa !8
  %call57 = call i64 @Parser.parse_expr(i64 %self56), !dbg !91
  %cond58 = alloca i64, align 8, !dbg !91
  store i64 %call57, ptr %cond58, align 8, !dbg !91
    #dbg_declare(ptr %cond58, !78, !DIExpression(), !92)
  %self59 = load i64, ptr %self, align 8, !dbg !93, !tbaa !8
  %call60 = call i64 @Parser.parse_loop_body(i64 %self59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !93
  %body61 = alloca i64, align 8, !dbg !93
  store i64 %call60, ptr %body61, align 8, !dbg !93
    #dbg_declare(ptr %body61, !79, !DIExpression(), !94)
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !95
  store i64 %call, ptr %field63, align 8, !dbg !95
  %etag64 = call i64 @Option.None(), !dbg !95
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !95
  store i64 %etag64, ptr %field65, align 8, !dbg !95
  %etag66 = call i64 @Option.None(), !dbg !95
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 2, !dbg !95
  store i64 %etag66, ptr %field67, align 8, !dbg !95
  %tag68 = call i64 @Option.Some(), !dbg !95
  %shl69 = shl i64 %call57, 8, !dbg !95
  %enum70 = or i64 %shl69, %tag68, !dbg !95
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 3, !dbg !95
  store i64 %enum70, ptr %field71, align 8, !dbg !95
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 4, !dbg !95
  store i64 %call60, ptr %field72, align 8, !dbg !95
  %struct.i6473 = ptrtoint ptr %struct62 to i64, !dbg !95
  %shl74 = shl i64 %struct.i6473, 8, !dbg !95
  %enum75 = or i64 %shl74, 5, !dbg !95
  ret i64 %enum75, !dbg !95

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !90
  br label %merge, !dbg !90

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call13, 8, !dbg !88
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !96
  store i64 %call, ptr %field, align 8, !dbg !96
  %etag = call i64 @Option.None(), !dbg !96
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !96
  store i64 %etag, ptr %field16, align 8, !dbg !96
  %tag17 = call i64 @Option.Some(), !dbg !96
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !96
  store i64 %call9, ptr %field19, align 8, !dbg !96
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !96
  store i64 %call7, ptr %field20, align 8, !dbg !96
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !96
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !96
  %start = load i64, ptr %field21, align 8, !dbg !96
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 2, !dbg !96
  store i64 %start, ptr %field22, align 8, !dbg !96
  %s.ptr23 = inttoptr i64 %payload to ptr, !dbg !96
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !96
  %end = load i64, ptr %field24, align 8, !dbg !96
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 3, !dbg !96
  store i64 %end, ptr %field25, align 8, !dbg !96
  %s.ptr26 = inttoptr i64 %payload to ptr, !dbg !96
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !96
  %inclusive = load i64, ptr %field27, align 8, !dbg !96
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 4, !dbg !96
  store i64 %inclusive, ptr %field28, align 8, !dbg !96
  %struct.i64 = ptrtoint ptr %struct18 to i64, !dbg !96
  %shl = shl i64 %struct.i64, 8, !dbg !96
  %enum = or i64 %shl, %tag17, !dbg !96
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !96
  store i64 %enum, ptr %field29, align 8, !dbg !96
  %etag30 = call i64 @Option.None(), !dbg !96
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !96
  store i64 %etag30, ptr %field31, align 8, !dbg !96
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !96
  store i64 %call15, ptr %field32, align 8, !dbg !96
  %struct.i6433 = ptrtoint ptr %struct to i64, !dbg !96
  %shl34 = shl i64 %struct.i6433, 8, !dbg !96
  %enum35 = or i64 %shl34, 5, !dbg !96
  ret i64 %enum35, !dbg !96

match.next:                                       ; preds = %then
  br label %match.arm36, !dbg !96

match.arm36:                                      ; preds = %match.next
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !90
  store i64 %call, ptr %field38, align 8, !dbg !90
  %tag39 = call i64 @Option.Some(), !dbg !90
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !90
  store i64 %call9, ptr %field41, align 8, !dbg !90
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !90
  store i64 %call7, ptr %field42, align 8, !dbg !90
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !90
  store i64 %call13, ptr %field43, align 8, !dbg !90
  %struct.i6444 = ptrtoint ptr %struct40 to i64, !dbg !90
  %shl45 = shl i64 %struct.i6444, 8, !dbg !90
  %enum46 = or i64 %shl45, %tag39, !dbg !90
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !90
  store i64 %enum46, ptr %field47, align 8, !dbg !90
  %etag48 = call i64 @Option.None(), !dbg !90
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !90
  store i64 %etag48, ptr %field49, align 8, !dbg !90
  %etag50 = call i64 @Option.None(), !dbg !90
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 3, !dbg !90
  store i64 %etag50, ptr %field51, align 8, !dbg !90
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 4, !dbg !90
  store i64 %call15, ptr %field52, align 8, !dbg !90
  %struct.i6453 = ptrtoint ptr %struct37 to i64, !dbg !90
  %shl54 = shl i64 %struct.i6453, 8, !dbg !90
  %enum55 = or i64 %shl54, 5, !dbg !90
  ret i64 %enum55, !dbg !90
}

define i64 @Parser.parse_while_stmt(i64 %0) !dbg !97 {
entry:
  %self = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %self, align 8, !dbg !95
  %self1 = load i64, ptr %self, align 8, !dbg !102, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 24), !dbg !102
  %while_pos = alloca i64, align 8, !dbg !102
  store i64 %call, ptr %while_pos, align 8, !dbg !102
    #dbg_declare(ptr %while_pos, !99, !DIExpression(), !103)
  %self2 = load i64, ptr %self, align 8, !dbg !104, !tbaa !8
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !104
  %cond = alloca i64, align 8, !dbg !104
  store i64 %call3, ptr %cond, align 8, !dbg !104
    #dbg_declare(ptr %cond, !100, !DIExpression(), !105)
  %self4 = load i64, ptr %self, align 8, !dbg !106, !tbaa !8
  %call5 = call i64 @Parser.parse_loop_body(i64 %self4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !106
  %body = alloca i64, align 8, !dbg !106
  store i64 %call5, ptr %body, align 8, !dbg !106
    #dbg_declare(ptr %body, !101, !DIExpression(), !107)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !108
  store i64 %call, ptr %field, align 8, !dbg !108
  %etag = call i64 @Option.None(), !dbg !108
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !108
  store i64 %etag, ptr %field6, align 8, !dbg !108
  %etag7 = call i64 @Option.None(), !dbg !108
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !108
  store i64 %etag7, ptr %field8, align 8, !dbg !108
  %tag = call i64 @Option.Some(), !dbg !108
  %shl = shl i64 %call3, 8, !dbg !108
  %enum = or i64 %shl, %tag, !dbg !108
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !108
  store i64 %enum, ptr %field9, align 8, !dbg !108
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !108
  store i64 %call5, ptr %field10, align 8, !dbg !108
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !108
  %shl11 = shl i64 %struct.i64, 8, !dbg !108
  %enum12 = or i64 %shl11, 5, !dbg !108
  ret i64 %enum12, !dbg !108
}

define i64 @Parser.parse_break_stmt(i64 %0) !dbg !109 {
entry:
  %self = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %self, align 8, !dbg !108
  %self1 = load i64, ptr %self, align 8, !dbg !112, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 26), !dbg !112
  %pos = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %pos, align 8, !dbg !112
    #dbg_declare(ptr %pos, !111, !DIExpression(), !113)
  %self2 = load i64, ptr %self, align 8, !dbg !112, !tbaa !8
  %call3 = call i64 @Parser.expect_newline(i64 %self2), !dbg !112
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !114
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !114
  store i64 %call, ptr %field, align 8, !dbg !114
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !114
  %shl = shl i64 %struct.i64, 8, !dbg !114
  %enum = or i64 %shl, 6, !dbg !114
  ret i64 %enum, !dbg !114
}

define i64 @Parser.parse_continue_stmt(i64 %0) !dbg !115 {
entry:
  %self = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %self, align 8, !dbg !114
  %self1 = load i64, ptr %self, align 8, !dbg !118, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 27), !dbg !118
  %pos = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %pos, align 8, !dbg !118
    #dbg_declare(ptr %pos, !117, !DIExpression(), !119)
  %self2 = load i64, ptr %self, align 8, !dbg !118, !tbaa !8
  %call3 = call i64 @Parser.expect_newline(i64 %self2), !dbg !118
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !120
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !120
  store i64 %call, ptr %field, align 8, !dbg !120
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !120
  %shl = shl i64 %struct.i64, 8, !dbg !120
  %enum = or i64 %shl, 7, !dbg !120
  ret i64 %enum, !dbg !120
}

define i64 @Parser.parse_defer_stmt(i64 %0) !dbg !121 {
entry:
  %self = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %self, align 8, !dbg !120
  %self1 = load i64, ptr %self, align 8, !dbg !125, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 28), !dbg !125
  %pos = alloca i64, align 8, !dbg !125
  store i64 %call, ptr %pos, align 8, !dbg !125
    #dbg_declare(ptr %pos, !123, !DIExpression(), !126)
  %self2 = load i64, ptr %self, align 8, !dbg !127, !tbaa !8
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !127
  %call4 = alloca i64, align 8, !dbg !127
  store i64 %call3, ptr %call4, align 8, !dbg !127
    #dbg_declare(ptr %call4, !124, !DIExpression(), !128)
  %self5 = load i64, ptr %self, align 8, !dbg !127, !tbaa !8
  %call6 = call i64 @Parser.expect_newline(i64 %self5), !dbg !127
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !129
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !129
  store i64 %call, ptr %field, align 8, !dbg !129
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !129
  store i64 %call3, ptr %field7, align 8, !dbg !129
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !129
  %shl = shl i64 %struct.i64, 8, !dbg !129
  %enum = or i64 %shl, 8, !dbg !129
  ret i64 %enum, !dbg !129
}

define i64 @Parser.parse_errdefer_stmt(i64 %0) !dbg !130 {
entry:
  %self = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %self, align 8, !dbg !129
  %self1 = load i64, ptr %self, align 8, !dbg !134, !tbaa !8
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 38), !dbg !134
  %pos = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %pos, align 8, !dbg !134
    #dbg_declare(ptr %pos, !132, !DIExpression(), !135)
  %self2 = load i64, ptr %self, align 8, !dbg !136, !tbaa !8
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !136
  %call4 = alloca i64, align 8, !dbg !136
  store i64 %call3, ptr %call4, align 8, !dbg !136
    #dbg_declare(ptr %call4, !133, !DIExpression(), !137)
  %self5 = load i64, ptr %self, align 8, !dbg !136, !tbaa !8
  %call6 = call i64 @Parser.expect_newline(i64 %self5), !dbg !136
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !138
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !138
  store i64 %call, ptr %field, align 8, !dbg !138
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !138
  store i64 %call3, ptr %field7, align 8, !dbg !138
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !138
  %shl = shl i64 %struct.i64, 8, !dbg !138
  %enum = or i64 %shl, 9, !dbg !138
  ret i64 %enum, !dbg !138
}

declare i64 @Parser.parse_match_expr(i64)

define i64 @Parser.finish_expr_stmt(i64 %0, i64 %1) !dbg !139 {
entry:
  %self = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %self, align 8, !dbg !140
  %expr = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %expr, align 8, !dbg !140
  %expr1 = load i64, ptr %expr, align 8, !dbg !140, !tbaa !8
  %match.res = alloca i64, align 8, !dbg !140
  store i64 0, ptr %match.res, align 8, !dbg !140
  %tag = and i64 %expr1, 255, !dbg !140
  %match.cmp = icmp eq i64 %tag, 16, !dbg !140
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !140

match.end:                                        ; preds = %match.arm31, %merge27, %merge14, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !140
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !145
  %expr34 = load i64, ptr %expr, align 8, !dbg !145, !tbaa !8
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !145
  store i64 %expr34, ptr %field, align 8, !dbg !145
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !145
  %shl = shl i64 %struct.i64, 8, !dbg !145
  %enum = or i64 %shl, 0, !dbg !145
  ret i64 %enum, !dbg !145

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8, !dbg !140
  %self2 = load i64, ptr %self, align 8, !dbg !140, !tbaa !8
  %call = call i64 @Parser.check(i64 %self2, i64 2), !dbg !140
  %cond = trunc i64 %call to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 17, !dbg !140
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !140

then:                                             ; preds = %match.arm
  %self3 = load i64, ptr %self, align 8, !dbg !140, !tbaa !8
  %call4 = call i64 @Parser.advance(i64 %self3), !dbg !140
  br label %merge, !dbg !140

else:                                             ; preds = %match.arm
  br label %merge, !dbg !140

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !140
  store i64 %ifval, ptr %match.res, align 8, !dbg !140
  br label %match.end, !dbg !140

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %expr1, 8, !dbg !140
  %self9 = load i64, ptr %self, align 8, !dbg !140, !tbaa !8
  %call10 = call i64 @Parser.check(i64 %self9, i64 2), !dbg !140
  %cond11 = trunc i64 %call10 to i1, !dbg !140
  br i1 %cond11, label %then12, label %else13, !dbg !140

match.next7:                                      ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 18, !dbg !140
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !140

then12:                                           ; preds = %match.arm5
  %self15 = load i64, ptr %self, align 8, !dbg !140, !tbaa !8
  %call16 = call i64 @Parser.advance(i64 %self15), !dbg !140
  br label %merge14, !dbg !140

else13:                                           ; preds = %match.arm5
  br label %merge14, !dbg !140

merge14:                                          ; preds = %else13, %then12
  %ifval17 = phi i64 [ %call16, %then12 ], [ 0, %else13 ], !dbg !140
  store i64 %ifval17, ptr %match.res, align 8, !dbg !140
  br label %match.end, !dbg !140

match.arm18:                                      ; preds = %match.next7
  %payload21 = ashr i64 %expr1, 8, !dbg !140
  %self22 = load i64, ptr %self, align 8, !dbg !140, !tbaa !8
  %call23 = call i64 @Parser.check(i64 %self22, i64 2), !dbg !140
  %cond24 = trunc i64 %call23 to i1, !dbg !140
  br i1 %cond24, label %then25, label %else26, !dbg !140

match.next20:                                     ; preds = %match.next7
  br label %match.arm31, !dbg !140

then25:                                           ; preds = %match.arm18
  %self28 = load i64, ptr %self, align 8, !dbg !140, !tbaa !8
  %call29 = call i64 @Parser.advance(i64 %self28), !dbg !140
  br label %merge27, !dbg !140

else26:                                           ; preds = %match.arm18
  br label %merge27, !dbg !140

merge27:                                          ; preds = %else26, %then25
  %ifval30 = phi i64 [ %call29, %then25 ], [ 0, %else26 ], !dbg !140
  store i64 %ifval30, ptr %match.res, align 8, !dbg !140
  br label %match.end, !dbg !140

match.arm31:                                      ; preds = %match.next20
  %self32 = load i64, ptr %self, align 8, !dbg !140, !tbaa !8
  %call33 = call i64 @Parser.expect_newline(i64 %self32), !dbg !140
  store i64 %call33, ptr %match.res, align 8, !dbg !140
  br label %match.end, !dbg !140
}

define i64 @Parser.is_asm_start(i64 %0) !dbg !146 {
entry:
  %self = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %self, align 8, !dbg !150
  %self1 = load i64, ptr %self, align 8, !dbg !154, !tbaa !8
  %call = call i64 @Parser.cur(i64 %self1), !dbg !154
  %call2 = call i64 @Token.__field_get_lexeme(i64 %call), !dbg !154
  %lex = alloca i64, align 8, !dbg !154
  store i64 %call2, ptr %lex, align 8, !dbg !154
    #dbg_declare(ptr %lex, !148, !DIExpression(), !155)
  %call3 = call i64 @strlen(i64 %call2), !dbg !154
  %ne = icmp ne i64 %call3, 3, !dbg !154
  %ne.i64 = zext i1 %ne to i64, !dbg !154
  %cond = trunc i64 %ne.i64 to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

then:                                             ; preds = %entry
  ret i64 0, !dbg !156

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %call4 = call i64 @byte_at(i64 %call2, i64 0), !dbg !156
  %ne5 = icmp ne i64 %call4, 97, !dbg !156
  %ne.i646 = zext i1 %ne5 to i64, !dbg !156
  %cond7 = trunc i64 %ne.i646 to i1, !dbg !156
  br i1 %cond7, label %then8, label %else9, !dbg !156

then8:                                            ; preds = %merge
  ret i64 0, !dbg !157

else9:                                            ; preds = %merge
  br label %merge10, !dbg !157

merge10:                                          ; preds = %else9
  %call11 = call i64 @byte_at(i64 %call2, i64 1), !dbg !157
  %ne12 = icmp ne i64 %call11, 115, !dbg !157
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !157
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !157
  br i1 %cond14, label %then15, label %else16, !dbg !157

then15:                                           ; preds = %merge10
  ret i64 0, !dbg !158

else16:                                           ; preds = %merge10
  br label %merge17, !dbg !158

merge17:                                          ; preds = %else16
  %call18 = call i64 @byte_at(i64 %call2, i64 2), !dbg !158
  %ne19 = icmp ne i64 %call18, 109, !dbg !158
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !158
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !158
  br i1 %cond21, label %then22, label %else23, !dbg !158

then22:                                           ; preds = %merge17
  ret i64 0, !dbg !159

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !159

merge24:                                          ; preds = %else23
  %self25 = load i64, ptr %self, align 8, !dbg !160, !tbaa !8
  %call26 = call i64 @Parser.peek_kind(i64 %self25), !dbg !160
  %pk = alloca i64, align 8, !dbg !160
  store i64 %call26, ptr %pk, align 8, !dbg !160
    #dbg_declare(ptr %pk, !149, !DIExpression(), !161)
  %eq = icmp eq i64 %call26, 55, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond27, label %then28, label %else29, !dbg !160

then28:                                           ; preds = %merge24
  ret i64 1, !dbg !162

else29:                                           ; preds = %merge24
  br label %merge30, !dbg !162

merge30:                                          ; preds = %else29
  %eq31 = icmp eq i64 %call26, 3, !dbg !162
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !162
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !162
  br i1 %cond33, label %then34, label %else35, !dbg !162

then34:                                           ; preds = %merge30
  ret i64 1, !dbg !163

else35:                                           ; preds = %merge30
  br label %merge36, !dbg !163

merge36:                                          ; preds = %else35
  ret i64 0, !dbg !164
}

define i64 @Parser.parse_asm_stmt(i64 %0) !dbg !165 {
entry:
  %self = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %self, align 8, !dbg !164
  %self1 = load i64, ptr %self, align 8, !dbg !193, !tbaa !8
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !193
  %asm_pos = alloca i64, align 8, !dbg !193
  store i64 %call, ptr %asm_pos, align 8, !dbg !193
    #dbg_declare(ptr %asm_pos, !167, !DIExpression(), !194)
  %arch = alloca i64, align 8, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !195, !tbaa !8
    #dbg_declare(ptr %arch, !168, !DIExpression(), !196)
  %self2 = load i64, ptr %self, align 8, !dbg !195, !tbaa !8
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !195
  %and.l = trunc i64 %call3 to i1, !dbg !195
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !195

and.rhs:                                          ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !195, !tbaa !8
  %call5 = call i64 @Parser.peek_kind(i64 %self4), !dbg !195
  %eq = icmp eq i64 %call5, 55, !dbg !195
  %eq.i64 = zext i1 %eq to i64, !dbg !195
  %and.r = trunc i64 %eq.i64 to i1, !dbg !195
  br label %and.merge, !dbg !195

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !195
  %cond = trunc i64 %and to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %and.merge
  %self6 = load i64, ptr %self, align 8, !dbg !197, !tbaa !8
  %call7 = call i64 @Parser.advance_lexeme(i64 %self6), !dbg !197
  store i64 %call7, ptr %arch, align 8, !dbg !197, !tbaa !8
  br label %merge, !dbg !197

else:                                             ; preds = %and.merge
  br label %merge, !dbg !197

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !197
  %self8 = load i64, ptr %self, align 8, !dbg !197, !tbaa !8
  %call9 = call i64 @Parser.skip_newlines(i64 %self8), !dbg !197
  %self10 = load i64, ptr %self, align 8, !dbg !197, !tbaa !8
  %call11 = call i64 @Parser.check(i64 %self10, i64 55), !dbg !197
  %not.cmp = icmp eq i64 %call11, 0, !dbg !197
  %not = zext i1 %not.cmp to i64, !dbg !197
  %cond12 = trunc i64 %not to i1, !dbg !197
  br i1 %cond12, label %then13, label %else14, !dbg !197

then13:                                           ; preds = %merge
  %self16 = load i64, ptr %self, align 8, !dbg !197, !tbaa !8
  %self17 = load i64, ptr %self, align 8, !dbg !197, !tbaa !8
  %call18 = call i64 @Parser.cur_pos(i64 %self17), !dbg !197
  %call19 = call i64 @Parser.error(i64 %self16, i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !197
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !198
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !198
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !198
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !198
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !198
  store i64 %call, ptr %field21, align 8, !dbg !198
  %struct.i64 = ptrtoint ptr %struct20 to i64, !dbg !198
  %shl = shl i64 %struct.i64, 8, !dbg !198
  %enum = or i64 %shl, 1, !dbg !198
  %field22 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !198
  store i64 %enum, ptr %field22, align 8, !dbg !198
  %struct.i6423 = ptrtoint ptr %struct to i64, !dbg !198
  %shl24 = shl i64 %struct.i6423, 8, !dbg !198
  %enum25 = or i64 %shl24, 0, !dbg !198
  ret i64 %enum25, !dbg !198

else14:                                           ; preds = %merge
  br label %merge15, !dbg !198

merge15:                                          ; preds = %else14
  %self26 = load i64, ptr %self, align 8, !dbg !198, !tbaa !8
  %call27 = call i64 @Parser.advance(i64 %self26), !dbg !198
  %self28 = load i64, ptr %self, align 8, !dbg !198, !tbaa !8
  %call29 = call i64 @Parser.skip_newlines(i64 %self28), !dbg !198
  %template = alloca i64, align 8, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %template, align 8, !dbg !199, !tbaa !8
    #dbg_declare(ptr %template, !169, !DIExpression(), !200)
  %is_volatile = alloca i64, align 8, !dbg !201
  store i64 0, ptr %is_volatile, align 8, !dbg !201, !tbaa !8
    #dbg_declare(ptr %is_volatile, !170, !DIExpression(), !202)
  %out_constraint = alloca i64, align 8, !dbg !203
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %out_constraint, align 8, !dbg !203, !tbaa !8
    #dbg_declare(ptr %out_constraint, !171, !DIExpression(), !204)
  %out_var_name = alloca i64, align 8, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %out_var_name, align 8, !dbg !205, !tbaa !8
    #dbg_declare(ptr %out_var_name, !172, !DIExpression(), !206)
  %n_outputs = alloca i64, align 8, !dbg !207
  store i64 0, ptr %n_outputs, align 8, !dbg !207, !tbaa !8
    #dbg_declare(ptr %n_outputs, !173, !DIExpression(), !208)
  %in_constraint = alloca i64, align 8, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %in_constraint, align 8, !dbg !209, !tbaa !8
    #dbg_declare(ptr %in_constraint, !174, !DIExpression(), !210)
  %input_exprs = alloca i64, align 8, !dbg !211
  %call30 = call i64 @List.new(), !dbg !211
  store i64 %call30, ptr %input_exprs, align 8, !dbg !211, !tbaa !8
    #dbg_declare(ptr %input_exprs, !175, !DIExpression(), !212)
  %clobber_constraint = alloca i64, align 8, !dbg !213
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %clobber_constraint, align 8, !dbg !213, !tbaa !8
    #dbg_declare(ptr %clobber_constraint, !176, !DIExpression(), !214)
  br label %while.cond, !dbg !215

while.cond:                                       ; preds = %merge50, %merge15
  %self31 = load i64, ptr %self, align 8, !dbg !215, !tbaa !8
  %call32 = call i64 @Parser.check(i64 %self31, i64 56), !dbg !215
  %not.cmp33 = icmp eq i64 %call32, 0, !dbg !215
  %not34 = zext i1 %not.cmp33 to i64, !dbg !215
  %and.l35 = trunc i64 %not34 to i1, !dbg !215
  br i1 %and.l35, label %and.rhs36, label %and.merge37, !dbg !215

while.body:                                       ; preds = %and.merge37
  %self45 = load i64, ptr %self, align 8, !dbg !215, !tbaa !8
  %call46 = call i64 @Parser.check(i64 %self45, i64 6), !dbg !215
  %cond47 = trunc i64 %call46 to i1, !dbg !215
  br i1 %cond47, label %then48, label %else49, !dbg !215

while.end:                                        ; preds = %and.merge37
  %constraints = alloca i64, align 8, !dbg !216
  %out_constraint332 = load i64, ptr %out_constraint, align 8, !dbg !216, !tbaa !8
  store i64 %out_constraint332, ptr %constraints, align 8, !dbg !216, !tbaa !8
    #dbg_declare(ptr %constraints, !186, !DIExpression(), !217)
  %in_constraint333 = load i64, ptr %in_constraint, align 8, !dbg !216, !tbaa !8
  %call334 = call i64 @strlen(i64 %in_constraint333), !dbg !216
  %gt335 = icmp sgt i64 %call334, 0, !dbg !216
  %gt.i64336 = zext i1 %gt335 to i64, !dbg !216
  %cond337 = trunc i64 %gt.i64336 to i1, !dbg !216
  br i1 %cond337, label %then338, label %else339, !dbg !216

and.rhs36:                                        ; preds = %while.cond
  %self38 = load i64, ptr %self, align 8, !dbg !215, !tbaa !8
  %call39 = call i64 @Parser.at_end(i64 %self38), !dbg !215
  %not.cmp40 = icmp eq i64 %call39, 0, !dbg !215
  %not41 = zext i1 %not.cmp40 to i64, !dbg !215
  %and.r42 = trunc i64 %not41 to i1, !dbg !215
  br label %and.merge37, !dbg !215

and.merge37:                                      ; preds = %and.rhs36, %while.cond
  %and43 = phi i64 [ 0, %while.cond ], [ %not41, %and.rhs36 ], !dbg !215
  %cond44 = trunc i64 %and43 to i1, !dbg !215
  br i1 %cond44, label %while.body, label %while.end, !dbg !215

then48:                                           ; preds = %while.body
  %self51 = load i64, ptr %self, align 8, !dbg !218, !tbaa !8
  %call52 = call i64 @Parser.parse_string_content(i64 %self51), !dbg !218
  %instr = alloca i64, align 8, !dbg !218
  store i64 %call52, ptr %instr, align 8, !dbg !218
    #dbg_declare(ptr %instr, !177, !DIExpression(), !219)
  %template53 = load i64, ptr %template, align 8, !dbg !218, !tbaa !8
  %call54 = call i64 @str_eq(i64 %template53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !218
  %eq55 = icmp eq i64 %call54, 1, !dbg !218
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !218
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !218
  br i1 %cond57, label %then58, label %else59, !dbg !218

else49:                                           ; preds = %while.body
  %self66 = load i64, ptr %self, align 8, !dbg !220, !tbaa !8
  %call67 = call i64 @Parser.check(i64 %self66, i64 25), !dbg !220
  %cond68 = trunc i64 %call67 to i1, !dbg !220
  br i1 %cond68, label %then69, label %else70, !dbg !220

merge50:                                          ; preds = %merge71, %merge60
  %ifval331 = phi i64 [ %call65, %merge60 ], [ %ifval330, %merge71 ], !dbg !221
  br label %while.cond, !dbg !221

then58:                                           ; preds = %then48
  store i64 %call52, ptr %template, align 8, !dbg !222, !tbaa !8
  br label %merge60, !dbg !222

else59:                                           ; preds = %then48
  %template61 = load i64, ptr %template, align 8, !dbg !220, !tbaa !8
  %call62 = call i64 @vela_asm_join(i64 %template61, i64 %call52), !dbg !220
  store i64 %call62, ptr %template, align 8, !dbg !220, !tbaa !8
  br label %merge60, !dbg !220

merge60:                                          ; preds = %else59, %then58
  %ifval63 = phi i64 [ %call52, %then58 ], [ %call62, %else59 ], !dbg !220
  %self64 = load i64, ptr %self, align 8, !dbg !220, !tbaa !8
  %call65 = call i64 @Parser.skip_newlines(i64 %self64), !dbg !220
  br label %merge50, !dbg !220

then69:                                           ; preds = %else49
  %self72 = load i64, ptr %self, align 8, !dbg !220, !tbaa !8
  %call73 = call i64 @Parser.advance(i64 %self72), !dbg !220
  %self74 = load i64, ptr %self, align 8, !dbg !223, !tbaa !8
  %call75 = call i64 @Parser.parse_asm_register_class(i64 %self74), !dbg !223
  %in_class = alloca i64, align 8, !dbg !223
  store i64 %call75, ptr %in_class, align 8, !dbg !223
    #dbg_declare(ptr %in_class, !178, !DIExpression(), !224)
  %call76 = call i64 @asm_build_input_constraint(i64 %call75), !dbg !225
  %in_cs = alloca i64, align 8, !dbg !225
  store i64 %call76, ptr %in_cs, align 8, !dbg !225
    #dbg_declare(ptr %in_cs, !179, !DIExpression(), !226)
  %in_constraint77 = load i64, ptr %in_constraint, align 8, !dbg !225, !tbaa !8
  %call78 = call i64 @strlen(i64 %in_constraint77), !dbg !225
  %gt = icmp sgt i64 %call78, 0, !dbg !225
  %gt.i64 = zext i1 %gt to i64, !dbg !225
  %cond79 = trunc i64 %gt.i64 to i1, !dbg !225
  br i1 %cond79, label %then80, label %else81, !dbg !225

else70:                                           ; preds = %else49
  %self164 = load i64, ptr %self, align 8, !dbg !227, !tbaa !8
  %call165 = call i64 @Parser.check(i64 %self164, i64 3), !dbg !227
  %cond166 = trunc i64 %call165 to i1, !dbg !227
  br i1 %cond166, label %then167, label %else168, !dbg !227

merge71:                                          ; preds = %merge169, %merge91
  %ifval330 = phi i64 [ %call163, %merge91 ], [ %ifval329, %merge169 ], !dbg !221
  br label %merge50, !dbg !221

then80:                                           ; preds = %then69
  %in_constraint83 = load i64, ptr %in_constraint, align 8, !dbg !228, !tbaa !8
  %call84 = call i64 @vela_asm_comma_join(i64 %in_constraint83, i64 %call76), !dbg !228
  store i64 %call84, ptr %in_constraint, align 8, !dbg !228, !tbaa !8
  br label %merge82, !dbg !228

else81:                                           ; preds = %then69
  store i64 %call76, ptr %in_constraint, align 8, !dbg !229, !tbaa !8
  br label %merge82, !dbg !229

merge82:                                          ; preds = %else81, %then80
  %ifval85 = phi i64 [ %call84, %then80 ], [ %call76, %else81 ], !dbg !229
  %self86 = load i64, ptr %self, align 8, !dbg !229, !tbaa !8
  %call87 = call i64 @Parser.check(i64 %self86, i64 69), !dbg !229
  %cond88 = trunc i64 %call87 to i1, !dbg !229
  br i1 %cond88, label %then89, label %else90, !dbg !229

then89:                                           ; preds = %merge82
  %self92 = load i64, ptr %self, align 8, !dbg !229, !tbaa !8
  %call93 = call i64 @Parser.advance(i64 %self92), !dbg !229
  %self94 = load i64, ptr %self, align 8, !dbg !229, !tbaa !8
  %call95 = call i64 @Parser.check(i64 %self94, i64 74), !dbg !229
  %cond96 = trunc i64 %call95 to i1, !dbg !229
  br i1 %cond96, label %then97, label %else98, !dbg !229

else90:                                           ; preds = %merge82
  %self149 = load i64, ptr %self, align 8, !dbg !227, !tbaa !8
  %self150 = load i64, ptr %self, align 8, !dbg !227, !tbaa !8
  %call151 = call i64 @Parser.cur_pos(i64 %self150), !dbg !227
  %call152 = call i64 @Parser.error(i64 %self149, i64 %call151, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !227
  %input_exprs153 = load i64, ptr %input_exprs, align 8, !dbg !227, !tbaa !8
  %struct154 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !227
  %field155 = getelementptr inbounds nuw { i64, i64 }, ptr %struct154, i32 0, i32 0, !dbg !227
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field155, align 8, !dbg !227
  %field156 = getelementptr inbounds nuw { i64, i64 }, ptr %struct154, i32 0, i32 1, !dbg !227
  store i64 %call, ptr %field156, align 8, !dbg !227
  %struct.i64157 = ptrtoint ptr %struct154 to i64, !dbg !227
  %shl158 = shl i64 %struct.i64157, 8, !dbg !227
  %enum159 = or i64 %shl158, 1, !dbg !227
  %call160 = call i64 @List.push(i64 %input_exprs153, i64 %enum159), !dbg !227
  br label %merge91, !dbg !227

merge91:                                          ; preds = %else90, %merge108
  %ifval161 = phi i64 [ %ifval148, %merge108 ], [ %call160, %else90 ], !dbg !227
  %self162 = load i64, ptr %self, align 8, !dbg !227, !tbaa !8
  %call163 = call i64 @Parser.skip_newlines(i64 %self162), !dbg !227
  br label %merge71, !dbg !227

then97:                                           ; preds = %then89
  %self100 = load i64, ptr %self, align 8, !dbg !229, !tbaa !8
  %call101 = call i64 @Parser.advance(i64 %self100), !dbg !229
  br label %merge99, !dbg !229

else98:                                           ; preds = %then89
  br label %merge99, !dbg !229

merge99:                                          ; preds = %else98, %then97
  %ifval102 = phi i64 [ %call101, %then97 ], [ 0, %else98 ], !dbg !229
  %self103 = load i64, ptr %self, align 8, !dbg !229, !tbaa !8
  %call104 = call i64 @Parser.check(i64 %self103, i64 3), !dbg !229
  %cond105 = trunc i64 %call104 to i1, !dbg !229
  br i1 %cond105, label %then106, label %else107, !dbg !229

then106:                                          ; preds = %merge99
  %self109 = load i64, ptr %self, align 8, !dbg !230, !tbaa !8
  %call110 = call i64 @Parser.advance_lexeme(i64 %self109), !dbg !230
  %vname = alloca i64, align 8, !dbg !230
  store i64 %call110, ptr %vname, align 8, !dbg !230
    #dbg_declare(ptr %vname, !180, !DIExpression(), !231)
  %input_exprs111 = load i64, ptr %input_exprs, align 8, !dbg !230, !tbaa !8
  %struct112 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !230
  %field113 = getelementptr inbounds nuw { i64, i64 }, ptr %struct112, i32 0, i32 0, !dbg !230
  store i64 %call110, ptr %field113, align 8, !dbg !230
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %struct112, i32 0, i32 1, !dbg !230
  store i64 %call, ptr %field114, align 8, !dbg !230
  %struct.i64115 = ptrtoint ptr %struct112 to i64, !dbg !230
  %shl116 = shl i64 %struct.i64115, 8, !dbg !230
  %enum117 = or i64 %shl116, 0, !dbg !230
  %call118 = call i64 @List.push(i64 %input_exprs111, i64 %enum117), !dbg !230
  br label %merge108, !dbg !230

else107:                                          ; preds = %merge99
  %self119 = load i64, ptr %self, align 8, !dbg !230, !tbaa !8
  %call120 = call i64 @Parser.check(i64 %self119, i64 4), !dbg !230
  %cond121 = trunc i64 %call120 to i1, !dbg !230
  br i1 %cond121, label %then122, label %else123, !dbg !230

merge108:                                         ; preds = %merge124, %then106
  %ifval148 = phi i64 [ %call118, %then106 ], [ %ifval147, %merge124 ], !dbg !227
  br label %merge91, !dbg !227

then122:                                          ; preds = %else107
  %self125 = load i64, ptr %self, align 8, !dbg !227, !tbaa !8
  %call126 = call i64 @Parser.advance_lexeme(i64 %self125), !dbg !227
  %ival = alloca i64, align 8, !dbg !227
  store i64 %call126, ptr %ival, align 8, !dbg !227
    #dbg_declare(ptr %ival, !181, !DIExpression(), !232)
  %input_exprs127 = load i64, ptr %input_exprs, align 8, !dbg !227, !tbaa !8
  %struct128 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !227
  %field129 = getelementptr inbounds nuw { i64, i64 }, ptr %struct128, i32 0, i32 0, !dbg !227
  store i64 %call126, ptr %field129, align 8, !dbg !227
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %struct128, i32 0, i32 1, !dbg !227
  store i64 %call, ptr %field130, align 8, !dbg !227
  %struct.i64131 = ptrtoint ptr %struct128 to i64, !dbg !227
  %shl132 = shl i64 %struct.i64131, 8, !dbg !227
  %enum133 = or i64 %shl132, 1, !dbg !227
  %call134 = call i64 @List.push(i64 %input_exprs127, i64 %enum133), !dbg !227
  br label %merge124, !dbg !227

else123:                                          ; preds = %else107
  %self135 = load i64, ptr %self, align 8, !dbg !227, !tbaa !8
  %self136 = load i64, ptr %self, align 8, !dbg !227, !tbaa !8
  %call137 = call i64 @Parser.cur_pos(i64 %self136), !dbg !227
  %call138 = call i64 @Parser.error(i64 %self135, i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !227
  %input_exprs139 = load i64, ptr %input_exprs, align 8, !dbg !227, !tbaa !8
  %struct140 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !227
  %field141 = getelementptr inbounds nuw { i64, i64 }, ptr %struct140, i32 0, i32 0, !dbg !227
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field141, align 8, !dbg !227
  %field142 = getelementptr inbounds nuw { i64, i64 }, ptr %struct140, i32 0, i32 1, !dbg !227
  store i64 %call, ptr %field142, align 8, !dbg !227
  %struct.i64143 = ptrtoint ptr %struct140 to i64, !dbg !227
  %shl144 = shl i64 %struct.i64143, 8, !dbg !227
  %enum145 = or i64 %shl144, 1, !dbg !227
  %call146 = call i64 @List.push(i64 %input_exprs139, i64 %enum145), !dbg !227
  br label %merge124, !dbg !227

merge124:                                         ; preds = %else123, %then122
  %ifval147 = phi i64 [ %call134, %then122 ], [ %call146, %else123 ], !dbg !227
  br label %merge108, !dbg !227

then167:                                          ; preds = %else70
  %self170 = load i64, ptr %self, align 8, !dbg !233, !tbaa !8
  %call171 = call i64 @Parser.advance_lexeme(i64 %self170), !dbg !233
  %directive = alloca i64, align 8, !dbg !233
  store i64 %call171, ptr %directive, align 8, !dbg !233
    #dbg_declare(ptr %directive, !182, !DIExpression(), !234)
  %call172 = call i64 @str_eq(i64 %call171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !233
  %eq173 = icmp eq i64 %call172, 1, !dbg !233
  %eq.i64174 = zext i1 %eq173 to i64, !dbg !233
  %cond175 = trunc i64 %eq.i64174 to i1, !dbg !233
  br i1 %cond175, label %then176, label %else177, !dbg !233

else168:                                          ; preds = %else70
  %self321 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %self322 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call323 = call i64 @Parser.cur_pos(i64 %self322), !dbg !221
  %call324 = call i64 @Parser.error(i64 %self321, i64 %call323, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !221
  %self325 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call326 = call i64 @Parser.advance(i64 %self325), !dbg !221
  %self327 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call328 = call i64 @Parser.skip_newlines(i64 %self327), !dbg !221
  br label %merge169, !dbg !221

merge169:                                         ; preds = %else168, %merge178
  %ifval329 = phi i64 [ %ifval320, %merge178 ], [ %call328, %else168 ], !dbg !221
  br label %merge71, !dbg !221

then176:                                          ; preds = %then167
  store i64 1, ptr %is_volatile, align 8, !dbg !235, !tbaa !8
  %self179 = load i64, ptr %self, align 8, !dbg !235, !tbaa !8
  %call180 = call i64 @Parser.skip_newlines(i64 %self179), !dbg !235
  br label %merge178, !dbg !235

else177:                                          ; preds = %then167
  %call181 = call i64 @str_eq(i64 %call171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !235
  %eq182 = icmp eq i64 %call181, 1, !dbg !235
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !235
  %cond184 = trunc i64 %eq.i64183 to i1, !dbg !235
  br i1 %cond184, label %then185, label %else186, !dbg !235

merge178:                                         ; preds = %merge187, %then176
  %ifval320 = phi i64 [ %call180, %then176 ], [ %ifval319, %merge187 ], !dbg !221
  br label %merge169, !dbg !221

then185:                                          ; preds = %else177
  %self188 = load i64, ptr %self, align 8, !dbg !236, !tbaa !8
  %call189 = call i64 @Parser.parse_asm_register_class(i64 %self188), !dbg !236
  %out_class = alloca i64, align 8, !dbg !236
  store i64 %call189, ptr %out_class, align 8, !dbg !236
    #dbg_declare(ptr %out_class, !183, !DIExpression(), !237)
  %n_outputs190 = load i64, ptr %n_outputs, align 8, !dbg !236, !tbaa !8
  %eq191 = icmp eq i64 %n_outputs190, 0, !dbg !236
  %eq.i64192 = zext i1 %eq191 to i64, !dbg !236
  %cond193 = trunc i64 %eq.i64192 to i1, !dbg !236
  br i1 %cond193, label %then194, label %else195, !dbg !236

else186:                                          ; preds = %else177
  %call219 = call i64 @str_eq(i64 %call171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !238
  %eq220 = icmp eq i64 %call219, 1, !dbg !238
  %eq.i64221 = zext i1 %eq220 to i64, !dbg !238
  %cond222 = trunc i64 %eq.i64221 to i1, !dbg !238
  br i1 %cond222, label %then223, label %else224, !dbg !238

merge187:                                         ; preds = %merge225, %merge204
  %ifval319 = phi i64 [ %call218, %merge204 ], [ %ifval318, %merge225 ], !dbg !221
  br label %merge178, !dbg !221

then194:                                          ; preds = %then185
  %call197 = call i64 @asm_build_output_constraint(i64 %call189), !dbg !239
  store i64 %call197, ptr %out_constraint, align 8, !dbg !239, !tbaa !8
  store i64 1, ptr %n_outputs, align 8, !dbg !240, !tbaa !8
  br label %merge196, !dbg !240

else195:                                          ; preds = %then185
  br label %merge196, !dbg !240

merge196:                                         ; preds = %else195, %then194
  %ifval198 = phi i64 [ 1, %then194 ], [ 0, %else195 ], !dbg !240
  %self199 = load i64, ptr %self, align 8, !dbg !240, !tbaa !8
  %call200 = call i64 @Parser.check(i64 %self199, i64 63), !dbg !240
  %cond201 = trunc i64 %call200 to i1, !dbg !240
  br i1 %cond201, label %then202, label %else203, !dbg !240

then202:                                          ; preds = %merge196
  %self205 = load i64, ptr %self, align 8, !dbg !240, !tbaa !8
  %call206 = call i64 @Parser.advance(i64 %self205), !dbg !240
  %self207 = load i64, ptr %self, align 8, !dbg !240, !tbaa !8
  %call208 = call i64 @Parser.check(i64 %self207, i64 3), !dbg !240
  %cond209 = trunc i64 %call208 to i1, !dbg !240
  br i1 %cond209, label %then210, label %else211, !dbg !240

else203:                                          ; preds = %merge196
  br label %merge204, !dbg !238

merge204:                                         ; preds = %else203, %merge212
  %ifval216 = phi i64 [ %ifval215, %merge212 ], [ 0, %else203 ], !dbg !238
  %self217 = load i64, ptr %self, align 8, !dbg !238, !tbaa !8
  %call218 = call i64 @Parser.skip_newlines(i64 %self217), !dbg !238
  br label %merge187, !dbg !238

then210:                                          ; preds = %then202
  %self213 = load i64, ptr %self, align 8, !dbg !238, !tbaa !8
  %call214 = call i64 @Parser.advance_lexeme(i64 %self213), !dbg !238
  store i64 %call214, ptr %out_var_name, align 8, !dbg !238, !tbaa !8
  br label %merge212, !dbg !238

else211:                                          ; preds = %then202
  br label %merge212, !dbg !238

merge212:                                         ; preds = %else211, %then210
  %ifval215 = phi i64 [ %call214, %then210 ], [ 0, %else211 ], !dbg !238
  br label %merge204, !dbg !238

then223:                                          ; preds = %else186
  %self226 = load i64, ptr %self, align 8, !dbg !238, !tbaa !8
  %call227 = call i64 @Parser.skip_asm_operand_tokens(i64 %self226), !dbg !238
  %self228 = load i64, ptr %self, align 8, !dbg !238, !tbaa !8
  %call229 = call i64 @Parser.skip_newlines(i64 %self228), !dbg !238
  br label %merge225, !dbg !238

else224:                                          ; preds = %else186
  %call230 = call i64 @str_eq(i64 %call171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !238
  %eq231 = icmp eq i64 %call230, 1, !dbg !238
  %eq.i64232 = zext i1 %eq231 to i64, !dbg !238
  %or.l = trunc i64 %eq.i64232 to i1, !dbg !238
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !238

merge225:                                         ; preds = %merge239, %then223
  %ifval318 = phi i64 [ %call229, %then223 ], [ %ifval317, %merge239 ], !dbg !221
  br label %merge187, !dbg !221

or.rhs:                                           ; preds = %else224
  %call233 = call i64 @str_eq(i64 %call171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !238
  %eq234 = icmp eq i64 %call233, 1, !dbg !238
  %eq.i64235 = zext i1 %eq234 to i64, !dbg !238
  br label %or.merge, !dbg !238

or.merge:                                         ; preds = %or.rhs, %else224
  %or = phi i64 [ 1, %else224 ], [ %eq.i64235, %or.rhs ], !dbg !238
  %cond236 = trunc i64 %or to i1, !dbg !238
  br i1 %cond236, label %then237, label %else238, !dbg !238

then237:                                          ; preds = %or.merge
  %self240 = load i64, ptr %self, align 8, !dbg !238, !tbaa !8
  %call241 = call i64 @Parser.check(i64 %self240, i64 53), !dbg !238
  %cond242 = trunc i64 %call241 to i1, !dbg !238
  br i1 %cond242, label %then243, label %else244, !dbg !238

else238:                                          ; preds = %or.merge
  %self309 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %self310 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call311 = call i64 @Parser.cur_pos(i64 %self310), !dbg !221
  %call312 = call i64 @Parser.error(i64 %self309, i64 %call311, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !221
  %self313 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call314 = call i64 @Parser.advance(i64 %self313), !dbg !221
  %self315 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call316 = call i64 @Parser.skip_newlines(i64 %self315), !dbg !221
  br label %merge239, !dbg !221

merge239:                                         ; preds = %else238, %merge245
  %ifval317 = phi i64 [ %call308, %merge245 ], [ %call316, %else238 ], !dbg !221
  br label %merge225, !dbg !221

then243:                                          ; preds = %then237
  %self246 = load i64, ptr %self, align 8, !dbg !238, !tbaa !8
  %call247 = call i64 @Parser.advance(i64 %self246), !dbg !238
  br label %while.cond248, !dbg !241

else244:                                          ; preds = %then237
  br label %merge245, !dbg !221

merge245:                                         ; preds = %else244, %merge302
  %ifval306 = phi i64 [ %ifval305, %merge302 ], [ 0, %else244 ], !dbg !221
  %self307 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call308 = call i64 @Parser.skip_newlines(i64 %self307), !dbg !221
  br label %merge239, !dbg !221

while.cond248:                                    ; preds = %merge270, %then243
  %self251 = load i64, ptr %self, align 8, !dbg !241, !tbaa !8
  %call252 = call i64 @Parser.check(i64 %self251, i64 54), !dbg !241
  %not.cmp253 = icmp eq i64 %call252, 0, !dbg !241
  %not254 = zext i1 %not.cmp253 to i64, !dbg !241
  %and.l255 = trunc i64 %not254 to i1, !dbg !241
  br i1 %and.l255, label %and.rhs256, label %and.merge257, !dbg !241

while.body249:                                    ; preds = %and.merge257
  %self265 = load i64, ptr %self, align 8, !dbg !241, !tbaa !8
  %call266 = call i64 @Parser.check(i64 %self265, i64 59), !dbg !241
  %cond267 = trunc i64 %call266 to i1, !dbg !241
  br i1 %cond267, label %then268, label %else269, !dbg !241

while.end250:                                     ; preds = %and.merge257
  %self297 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call298 = call i64 @Parser.check(i64 %self297, i64 54), !dbg !221
  %cond299 = trunc i64 %call298 to i1, !dbg !221
  br i1 %cond299, label %then300, label %else301, !dbg !221

and.rhs256:                                       ; preds = %while.cond248
  %self258 = load i64, ptr %self, align 8, !dbg !241, !tbaa !8
  %call259 = call i64 @Parser.at_end(i64 %self258), !dbg !241
  %not.cmp260 = icmp eq i64 %call259, 0, !dbg !241
  %not261 = zext i1 %not.cmp260 to i64, !dbg !241
  %and.r262 = trunc i64 %not261 to i1, !dbg !241
  br label %and.merge257, !dbg !241

and.merge257:                                     ; preds = %and.rhs256, %while.cond248
  %and263 = phi i64 [ 0, %while.cond248 ], [ %not261, %and.rhs256 ], !dbg !241
  %cond264 = trunc i64 %and263 to i1, !dbg !241
  br i1 %cond264, label %while.body249, label %while.end250, !dbg !241

then268:                                          ; preds = %while.body249
  %self271 = load i64, ptr %self, align 8, !dbg !241, !tbaa !8
  %call272 = call i64 @Parser.advance(i64 %self271), !dbg !241
  br label %merge270, !dbg !241

else269:                                          ; preds = %while.body249
  %self273 = load i64, ptr %self, align 8, !dbg !241, !tbaa !8
  %call274 = call i64 @Parser.check(i64 %self273, i64 3), !dbg !241
  %cond275 = trunc i64 %call274 to i1, !dbg !241
  br i1 %cond275, label %then276, label %else277, !dbg !241

merge270:                                         ; preds = %merge278, %then268
  %ifval296 = phi i64 [ %call272, %then268 ], [ %ifval295, %merge278 ], !dbg !221
  br label %while.cond248, !dbg !221

then276:                                          ; preds = %else269
  %self279 = load i64, ptr %self, align 8, !dbg !242, !tbaa !8
  %call280 = call i64 @Parser.advance_lexeme(i64 %self279), !dbg !242
  %cname = alloca i64, align 8, !dbg !242
  store i64 %call280, ptr %cname, align 8, !dbg !242
    #dbg_declare(ptr %cname, !184, !DIExpression(), !243)
  %call281 = call i64 @vela_asm_wrap_brace(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call280), !dbg !244
  %cc = alloca i64, align 8, !dbg !244
  store i64 %call281, ptr %cc, align 8, !dbg !244
    #dbg_declare(ptr %cc, !185, !DIExpression(), !245)
  %clobber_constraint282 = load i64, ptr %clobber_constraint, align 8, !dbg !244, !tbaa !8
  %call283 = call i64 @strlen(i64 %clobber_constraint282), !dbg !244
  %gt284 = icmp sgt i64 %call283, 0, !dbg !244
  %gt.i64285 = zext i1 %gt284 to i64, !dbg !244
  %cond286 = trunc i64 %gt.i64285 to i1, !dbg !244
  br i1 %cond286, label %then287, label %else288, !dbg !244

else277:                                          ; preds = %else269
  %self293 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call294 = call i64 @Parser.advance(i64 %self293), !dbg !221
  br label %merge278, !dbg !221

merge278:                                         ; preds = %else277, %merge289
  %ifval295 = phi i64 [ %ifval292, %merge289 ], [ %call294, %else277 ], !dbg !221
  br label %merge270, !dbg !221

then287:                                          ; preds = %then276
  %clobber_constraint290 = load i64, ptr %clobber_constraint, align 8, !dbg !246, !tbaa !8
  %call291 = call i64 @vela_asm_comma_join(i64 %clobber_constraint290, i64 %call281), !dbg !246
  store i64 %call291, ptr %clobber_constraint, align 8, !dbg !246, !tbaa !8
  br label %merge289, !dbg !246

else288:                                          ; preds = %then276
  store i64 %call281, ptr %clobber_constraint, align 8, !dbg !221, !tbaa !8
  br label %merge289, !dbg !221

merge289:                                         ; preds = %else288, %then287
  %ifval292 = phi i64 [ %call291, %then287 ], [ %call281, %else288 ], !dbg !221
  br label %merge278, !dbg !221

then300:                                          ; preds = %while.end250
  %self303 = load i64, ptr %self, align 8, !dbg !221, !tbaa !8
  %call304 = call i64 @Parser.advance(i64 %self303), !dbg !221
  br label %merge302, !dbg !221

else301:                                          ; preds = %while.end250
  br label %merge302, !dbg !221

merge302:                                         ; preds = %else301, %then300
  %ifval305 = phi i64 [ %call304, %then300 ], [ 0, %else301 ], !dbg !221
  br label %merge245, !dbg !221

then338:                                          ; preds = %while.end
  %constraints341 = load i64, ptr %constraints, align 8, !dbg !216, !tbaa !8
  %call342 = call i64 @strlen(i64 %constraints341), !dbg !216
  %gt343 = icmp sgt i64 %call342, 0, !dbg !216
  %gt.i64344 = zext i1 %gt343 to i64, !dbg !216
  %cond345 = trunc i64 %gt.i64344 to i1, !dbg !216
  br i1 %cond345, label %then346, label %else347, !dbg !216

else339:                                          ; preds = %while.end
  br label %merge340, !dbg !247

merge340:                                         ; preds = %else339, %merge348
  %ifval354 = phi i64 [ %ifval353, %merge348 ], [ 0, %else339 ], !dbg !247
  %clobber_constraint355 = load i64, ptr %clobber_constraint, align 8, !dbg !247, !tbaa !8
  %call356 = call i64 @strlen(i64 %clobber_constraint355), !dbg !247
  %gt357 = icmp sgt i64 %call356, 0, !dbg !247
  %gt.i64358 = zext i1 %gt357 to i64, !dbg !247
  %cond359 = trunc i64 %gt.i64358 to i1, !dbg !247
  br i1 %cond359, label %then360, label %else361, !dbg !247

then346:                                          ; preds = %then338
  %constraints349 = load i64, ptr %constraints, align 8, !dbg !248, !tbaa !8
  %in_constraint350 = load i64, ptr %in_constraint, align 8, !dbg !248, !tbaa !8
  %call351 = call i64 @vela_asm_comma_join(i64 %constraints349, i64 %in_constraint350), !dbg !248
  store i64 %call351, ptr %constraints, align 8, !dbg !248, !tbaa !8
  br label %merge348, !dbg !248

else347:                                          ; preds = %then338
  %in_constraint352 = load i64, ptr %in_constraint, align 8, !dbg !247, !tbaa !8
  store i64 %in_constraint352, ptr %constraints, align 8, !dbg !247, !tbaa !8
  br label %merge348, !dbg !247

merge348:                                         ; preds = %else347, %then346
  %ifval353 = phi i64 [ %call351, %then346 ], [ %in_constraint352, %else347 ], !dbg !247
  br label %merge340, !dbg !247

then360:                                          ; preds = %merge340
  %constraints363 = load i64, ptr %constraints, align 8, !dbg !247, !tbaa !8
  %call364 = call i64 @strlen(i64 %constraints363), !dbg !247
  %gt365 = icmp sgt i64 %call364, 0, !dbg !247
  %gt.i64366 = zext i1 %gt365 to i64, !dbg !247
  %cond367 = trunc i64 %gt.i64366 to i1, !dbg !247
  br i1 %cond367, label %then368, label %else369, !dbg !247

else361:                                          ; preds = %merge340
  br label %merge362, !dbg !249

merge362:                                         ; preds = %else361, %merge370
  %ifval376 = phi i64 [ %ifval375, %merge370 ], [ 0, %else361 ], !dbg !249
  %self377 = load i64, ptr %self, align 8, !dbg !249, !tbaa !8
  %call378 = call i64 @Parser.check(i64 %self377, i64 56), !dbg !249
  %cond379 = trunc i64 %call378 to i1, !dbg !249
  br i1 %cond379, label %then380, label %else381, !dbg !249

then368:                                          ; preds = %then360
  %constraints371 = load i64, ptr %constraints, align 8, !dbg !250, !tbaa !8
  %clobber_constraint372 = load i64, ptr %clobber_constraint, align 8, !dbg !250, !tbaa !8
  %call373 = call i64 @vela_asm_comma_join(i64 %constraints371, i64 %clobber_constraint372), !dbg !250
  store i64 %call373, ptr %constraints, align 8, !dbg !250, !tbaa !8
  br label %merge370, !dbg !250

else369:                                          ; preds = %then360
  %clobber_constraint374 = load i64, ptr %clobber_constraint, align 8, !dbg !249, !tbaa !8
  store i64 %clobber_constraint374, ptr %constraints, align 8, !dbg !249, !tbaa !8
  br label %merge370, !dbg !249

merge370:                                         ; preds = %else369, %then368
  %ifval375 = phi i64 [ %call373, %then368 ], [ %clobber_constraint374, %else369 ], !dbg !249
  br label %merge362, !dbg !249

then380:                                          ; preds = %merge362
  %self383 = load i64, ptr %self, align 8, !dbg !249, !tbaa !8
  %call384 = call i64 @Parser.advance(i64 %self383), !dbg !249
  br label %merge382, !dbg !249

else381:                                          ; preds = %merge362
  br label %merge382, !dbg !249

merge382:                                         ; preds = %else381, %then380
  %ifval385 = phi i64 [ %call384, %then380 ], [ 0, %else381 ], !dbg !249
  %self386 = load i64, ptr %self, align 8, !dbg !249, !tbaa !8
  %call387 = call i64 @Parser.check(i64 %self386, i64 2), !dbg !249
  %cond388 = trunc i64 %call387 to i1, !dbg !249
  br i1 %cond388, label %then389, label %else390, !dbg !249

then389:                                          ; preds = %merge382
  %self392 = load i64, ptr %self, align 8, !dbg !249, !tbaa !8
  %call393 = call i64 @Parser.advance(i64 %self392), !dbg !249
  br label %merge391, !dbg !249

else390:                                          ; preds = %merge382
  br label %merge391, !dbg !249

merge391:                                         ; preds = %else390, %then389
  %ifval394 = phi i64 [ %call393, %then389 ], [ 0, %else390 ], !dbg !249
  %vol_str = alloca i64, align 8, !dbg !251
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %vol_str, align 8, !dbg !251, !tbaa !8
    #dbg_declare(ptr %vol_str, !187, !DIExpression(), !252)
  %is_volatile395 = load i64, ptr %is_volatile, align 8, !dbg !251, !tbaa !8
  %eq396 = icmp eq i64 %is_volatile395, 1, !dbg !251
  %eq.i64397 = zext i1 %eq396 to i64, !dbg !251
  %cond398 = trunc i64 %eq.i64397 to i1, !dbg !251
  br i1 %cond398, label %then399, label %else400, !dbg !251

then399:                                          ; preds = %merge391
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %vol_str, align 8, !dbg !253, !tbaa !8
  br label %merge401, !dbg !253

else400:                                          ; preds = %merge391
  br label %merge401, !dbg !253

merge401:                                         ; preds = %else400, %then399
  %ifval402 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), %then399 ], [ 0, %else400 ], !dbg !253
  %n_out_str = alloca i64, align 8, !dbg !254
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %n_out_str, align 8, !dbg !254, !tbaa !8
    #dbg_declare(ptr %n_out_str, !188, !DIExpression(), !255)
  %n_outputs403 = load i64, ptr %n_outputs, align 8, !dbg !254, !tbaa !8
  %gt404 = icmp sgt i64 %n_outputs403, 0, !dbg !254
  %gt.i64405 = zext i1 %gt404 to i64, !dbg !254
  %cond406 = trunc i64 %gt.i64405 to i1, !dbg !254
  br i1 %cond406, label %then407, label %else408, !dbg !254

then407:                                          ; preds = %merge401
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %n_out_str, align 8, !dbg !256, !tbaa !8
  br label %merge409, !dbg !256

else408:                                          ; preds = %merge401
  br label %merge409, !dbg !256

merge409:                                         ; preds = %else408, %then407
  %ifval410 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), %then407 ], [ 0, %else408 ], !dbg !256
  %args = alloca i64, align 8, !dbg !257
  %call411 = call i64 @List.new(), !dbg !257
  store i64 %call411, ptr %args, align 8, !dbg !257, !tbaa !8
    #dbg_declare(ptr %args, !189, !DIExpression(), !258)
  %args412 = load i64, ptr %args, align 8, !dbg !257, !tbaa !8
  %struct413 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %arch414 = load i64, ptr %arch, align 8, !dbg !257, !tbaa !8
  %field415 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct413, i32 0, i32 0, !dbg !257
  store i64 %arch414, ptr %field415, align 8, !dbg !257
  %field416 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct413, i32 0, i32 1, !dbg !257
  store i64 %call, ptr %field416, align 8, !dbg !257
  %field417 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct413, i32 0, i32 2, !dbg !257
  store i64 1, ptr %field417, align 8, !dbg !257
  %field418 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct413, i32 0, i32 3, !dbg !257
  store i64 0, ptr %field418, align 8, !dbg !257
  %struct.i64419 = ptrtoint ptr %struct413 to i64, !dbg !257
  %shl420 = shl i64 %struct.i64419, 8, !dbg !257
  %enum421 = or i64 %shl420, 3, !dbg !257
  %call422 = call i64 @List.push(i64 %args412, i64 %enum421), !dbg !257
  %args423 = load i64, ptr %args, align 8, !dbg !257, !tbaa !8
  %struct424 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %template425 = load i64, ptr %template, align 8, !dbg !257, !tbaa !8
  %field426 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct424, i32 0, i32 0, !dbg !257
  store i64 %template425, ptr %field426, align 8, !dbg !257
  %field427 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct424, i32 0, i32 1, !dbg !257
  store i64 %call, ptr %field427, align 8, !dbg !257
  %field428 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct424, i32 0, i32 2, !dbg !257
  store i64 1, ptr %field428, align 8, !dbg !257
  %field429 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct424, i32 0, i32 3, !dbg !257
  store i64 0, ptr %field429, align 8, !dbg !257
  %struct.i64430 = ptrtoint ptr %struct424 to i64, !dbg !257
  %shl431 = shl i64 %struct.i64430, 8, !dbg !257
  %enum432 = or i64 %shl431, 3, !dbg !257
  %call433 = call i64 @List.push(i64 %args423, i64 %enum432), !dbg !257
  %args434 = load i64, ptr %args, align 8, !dbg !257, !tbaa !8
  %struct435 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %constraints436 = load i64, ptr %constraints, align 8, !dbg !257, !tbaa !8
  %field437 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct435, i32 0, i32 0, !dbg !257
  store i64 %constraints436, ptr %field437, align 8, !dbg !257
  %field438 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct435, i32 0, i32 1, !dbg !257
  store i64 %call, ptr %field438, align 8, !dbg !257
  %field439 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct435, i32 0, i32 2, !dbg !257
  store i64 1, ptr %field439, align 8, !dbg !257
  %field440 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct435, i32 0, i32 3, !dbg !257
  store i64 0, ptr %field440, align 8, !dbg !257
  %struct.i64441 = ptrtoint ptr %struct435 to i64, !dbg !257
  %shl442 = shl i64 %struct.i64441, 8, !dbg !257
  %enum443 = or i64 %shl442, 3, !dbg !257
  %call444 = call i64 @List.push(i64 %args434, i64 %enum443), !dbg !257
  %args445 = load i64, ptr %args, align 8, !dbg !257, !tbaa !8
  %struct446 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %n_out_str447 = load i64, ptr %n_out_str, align 8, !dbg !257, !tbaa !8
  %field448 = getelementptr inbounds nuw { i64, i64 }, ptr %struct446, i32 0, i32 0, !dbg !257
  store i64 %n_out_str447, ptr %field448, align 8, !dbg !257
  %field449 = getelementptr inbounds nuw { i64, i64 }, ptr %struct446, i32 0, i32 1, !dbg !257
  store i64 %call, ptr %field449, align 8, !dbg !257
  %struct.i64450 = ptrtoint ptr %struct446 to i64, !dbg !257
  %shl451 = shl i64 %struct.i64450, 8, !dbg !257
  %enum452 = or i64 %shl451, 1, !dbg !257
  %call453 = call i64 @List.push(i64 %args445, i64 %enum452), !dbg !257
  %args454 = load i64, ptr %args, align 8, !dbg !257, !tbaa !8
  %struct455 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %vol_str456 = load i64, ptr %vol_str, align 8, !dbg !257, !tbaa !8
  %field457 = getelementptr inbounds nuw { i64, i64 }, ptr %struct455, i32 0, i32 0, !dbg !257
  store i64 %vol_str456, ptr %field457, align 8, !dbg !257
  %field458 = getelementptr inbounds nuw { i64, i64 }, ptr %struct455, i32 0, i32 1, !dbg !257
  store i64 %call, ptr %field458, align 8, !dbg !257
  %struct.i64459 = ptrtoint ptr %struct455 to i64, !dbg !257
  %shl460 = shl i64 %struct.i64459, 8, !dbg !257
  %enum461 = or i64 %shl460, 1, !dbg !257
  %call462 = call i64 @List.push(i64 %args454, i64 %enum461), !dbg !257
  %args463 = load i64, ptr %args, align 8, !dbg !257, !tbaa !8
  %struct464 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %out_var_name465 = load i64, ptr %out_var_name, align 8, !dbg !257, !tbaa !8
  %field466 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct464, i32 0, i32 0, !dbg !257
  store i64 %out_var_name465, ptr %field466, align 8, !dbg !257
  %field467 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct464, i32 0, i32 1, !dbg !257
  store i64 %call, ptr %field467, align 8, !dbg !257
  %field468 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct464, i32 0, i32 2, !dbg !257
  store i64 1, ptr %field468, align 8, !dbg !257
  %field469 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct464, i32 0, i32 3, !dbg !257
  store i64 0, ptr %field469, align 8, !dbg !257
  %struct.i64470 = ptrtoint ptr %struct464 to i64, !dbg !257
  %shl471 = shl i64 %struct.i64470, 8, !dbg !257
  %enum472 = or i64 %shl471, 3, !dbg !257
  %call473 = call i64 @List.push(i64 %args463, i64 %enum472), !dbg !257
  %ii = alloca i64, align 8, !dbg !259
  store i64 0, ptr %ii, align 8, !dbg !259, !tbaa !8
    #dbg_declare(ptr %ii, !190, !DIExpression(), !260)
  %input_exprs474 = load i64, ptr %input_exprs, align 8, !dbg !261, !tbaa !8
  %call475 = call i64 @List.len(i64 %input_exprs474), !dbg !261
  %in_count = alloca i64, align 8, !dbg !261
  store i64 %call475, ptr %in_count, align 8, !dbg !261
    #dbg_declare(ptr %in_count, !191, !DIExpression(), !262)
  br label %while.cond476, !dbg !263

while.cond476:                                    ; preds = %while.body477, %merge409
  %ii479 = load i64, ptr %ii, align 8, !dbg !263, !tbaa !8
  %lt = icmp slt i64 %ii479, %call475, !dbg !263
  %lt.i64 = zext i1 %lt to i64, !dbg !263
  %cond480 = trunc i64 %lt.i64 to i1, !dbg !263
  br i1 %cond480, label %while.body477, label %while.end478, !dbg !263

while.body477:                                    ; preds = %while.cond476
  %args481 = load i64, ptr %args, align 8, !dbg !263, !tbaa !8
  %input_exprs482 = load i64, ptr %input_exprs, align 8, !dbg !263, !tbaa !8
  %ii483 = load i64, ptr %ii, align 8, !dbg !263, !tbaa !8
  %idx = call i64 @List.__index(i64 %input_exprs482, i64 %ii483), !dbg !263
  %call484 = call i64 @List.push(i64 %args481, i64 %idx), !dbg !263
  %ii485 = load i64, ptr %ii, align 8, !dbg !264, !tbaa !8
  %add = add i64 %ii485, 1, !dbg !264
  store i64 %add, ptr %ii, align 8, !dbg !264, !tbaa !8
  br label %while.cond476, !dbg !264

while.end478:                                     ; preds = %while.cond476
  %struct486 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !265
  %struct487 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !265
  %field488 = getelementptr inbounds nuw { i64, i64 }, ptr %struct487, i32 0, i32 0, !dbg !265
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %field488, align 8, !dbg !265
  %field489 = getelementptr inbounds nuw { i64, i64 }, ptr %struct487, i32 0, i32 1, !dbg !265
  store i64 %call, ptr %field489, align 8, !dbg !265
  %struct.i64490 = ptrtoint ptr %struct487 to i64, !dbg !265
  %shl491 = shl i64 %struct.i64490, 8, !dbg !265
  %enum492 = or i64 %shl491, 0, !dbg !265
  %field493 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct486, i32 0, i32 0, !dbg !265
  store i64 %enum492, ptr %field493, align 8, !dbg !265
  %field494 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct486, i32 0, i32 1, !dbg !265
  store i64 %call, ptr %field494, align 8, !dbg !265
  %args495 = load i64, ptr %args, align 8, !dbg !265, !tbaa !8
  %field496 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct486, i32 0, i32 2, !dbg !265
  store i64 %args495, ptr %field496, align 8, !dbg !265
  %field497 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct486, i32 0, i32 3, !dbg !265
  store i64 %call, ptr %field497, align 8, !dbg !265
  %call498 = call i64 @List.new(), !dbg !265
  %field499 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct486, i32 0, i32 4, !dbg !265
  store i64 %call498, ptr %field499, align 8, !dbg !265
  %struct.i64500 = ptrtoint ptr %struct486 to i64, !dbg !265
  %shl501 = shl i64 %struct.i64500, 8, !dbg !265
  %enum502 = or i64 %shl501, 7, !dbg !265
  %call503 = alloca i64, align 8, !dbg !265
  store i64 %enum502, ptr %call503, align 8, !dbg !265
    #dbg_declare(ptr %call503, !192, !DIExpression(), !266)
  %struct504 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !267
  %field505 = getelementptr inbounds nuw { i64 }, ptr %struct504, i32 0, i32 0, !dbg !267
  store i64 %enum502, ptr %field505, align 8, !dbg !267
  %struct.i64506 = ptrtoint ptr %struct504 to i64, !dbg !267
  %shl507 = shl i64 %struct.i64506, 8, !dbg !267
  %enum508 = or i64 %shl507, 0, !dbg !267
  ret i64 %enum508, !dbg !267
}

define i64 @Parser.parse_expr_or_assign_stmt(i64 %0) !dbg !268 {
entry:
  %self = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %self, align 8, !dbg !138
  %self1 = load i64, ptr %self, align 8, !dbg !271, !tbaa !8
  %call = call i64 @Parser.parse_expr(i64 %self1), !dbg !271
  %expr = alloca i64, align 8, !dbg !271
  store i64 %call, ptr %expr, align 8, !dbg !271
    #dbg_declare(ptr %expr, !270, !DIExpression(), !272)
  %self2 = load i64, ptr %self, align 8, !dbg !271, !tbaa !8
  %call3 = call i64 @Parser.check(i64 %self2, i64 66), !dbg !271
  %cond = trunc i64 %call3 to i1, !dbg !271
  br i1 %cond, label %then, label %else, !dbg !271

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !273, !tbaa !8
  %call5 = call i64 @Parser.finish_assign(i64 %self4, i64 %call, i64 66), !dbg !273
  ret i64 %call5, !dbg !273

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !273, !tbaa !8
  %call7 = call i64 @Parser.check(i64 %self6, i64 84), !dbg !273
  %cond8 = trunc i64 %call7 to i1, !dbg !273
  br i1 %cond8, label %then9, label %else10, !dbg !273

merge:                                            ; preds = %merge11
  %self86 = load i64, ptr %self, align 8, !dbg !274, !tbaa !8
  %call87 = call i64 @Parser.finish_expr_stmt(i64 %self86, i64 %call), !dbg !274
  ret i64 %call87, !dbg !274

then9:                                            ; preds = %else
  %self12 = load i64, ptr %self, align 8, !dbg !275, !tbaa !8
  %call13 = call i64 @Parser.finish_assign(i64 %self12, i64 %call, i64 84), !dbg !275
  ret i64 %call13, !dbg !275

else10:                                           ; preds = %else
  %self14 = load i64, ptr %self, align 8, !dbg !275, !tbaa !8
  %call15 = call i64 @Parser.check(i64 %self14, i64 85), !dbg !275
  %cond16 = trunc i64 %call15 to i1, !dbg !275
  br i1 %cond16, label %then17, label %else18, !dbg !275

merge11:                                          ; preds = %merge19
  br label %merge, !dbg !276

then17:                                           ; preds = %else10
  %self20 = load i64, ptr %self, align 8, !dbg !277, !tbaa !8
  %call21 = call i64 @Parser.finish_assign(i64 %self20, i64 %call, i64 85), !dbg !277
  ret i64 %call21, !dbg !277

else18:                                           ; preds = %else10
  %self22 = load i64, ptr %self, align 8, !dbg !277, !tbaa !8
  %call23 = call i64 @Parser.check(i64 %self22, i64 86), !dbg !277
  %cond24 = trunc i64 %call23 to i1, !dbg !277
  br i1 %cond24, label %then25, label %else26, !dbg !277

merge19:                                          ; preds = %merge27
  br label %merge11, !dbg !276

then25:                                           ; preds = %else18
  %self28 = load i64, ptr %self, align 8, !dbg !278, !tbaa !8
  %call29 = call i64 @Parser.finish_assign(i64 %self28, i64 %call, i64 86), !dbg !278
  ret i64 %call29, !dbg !278

else26:                                           ; preds = %else18
  %self30 = load i64, ptr %self, align 8, !dbg !278, !tbaa !8
  %call31 = call i64 @Parser.check(i64 %self30, i64 87), !dbg !278
  %cond32 = trunc i64 %call31 to i1, !dbg !278
  br i1 %cond32, label %then33, label %else34, !dbg !278

merge27:                                          ; preds = %merge35
  br label %merge19, !dbg !276

then33:                                           ; preds = %else26
  %self36 = load i64, ptr %self, align 8, !dbg !279, !tbaa !8
  %call37 = call i64 @Parser.finish_assign(i64 %self36, i64 %call, i64 87), !dbg !279
  ret i64 %call37, !dbg !279

else34:                                           ; preds = %else26
  %self38 = load i64, ptr %self, align 8, !dbg !279, !tbaa !8
  %call39 = call i64 @Parser.check(i64 %self38, i64 88), !dbg !279
  %cond40 = trunc i64 %call39 to i1, !dbg !279
  br i1 %cond40, label %then41, label %else42, !dbg !279

merge35:                                          ; preds = %merge43
  br label %merge27, !dbg !276

then41:                                           ; preds = %else34
  %self44 = load i64, ptr %self, align 8, !dbg !280, !tbaa !8
  %call45 = call i64 @Parser.finish_assign(i64 %self44, i64 %call, i64 88), !dbg !280
  ret i64 %call45, !dbg !280

else42:                                           ; preds = %else34
  %self46 = load i64, ptr %self, align 8, !dbg !280, !tbaa !8
  %call47 = call i64 @Parser.check(i64 %self46, i64 89), !dbg !280
  %cond48 = trunc i64 %call47 to i1, !dbg !280
  br i1 %cond48, label %then49, label %else50, !dbg !280

merge43:                                          ; preds = %merge51
  br label %merge35, !dbg !276

then49:                                           ; preds = %else42
  %self52 = load i64, ptr %self, align 8, !dbg !281, !tbaa !8
  %call53 = call i64 @Parser.finish_assign(i64 %self52, i64 %call, i64 89), !dbg !281
  ret i64 %call53, !dbg !281

else50:                                           ; preds = %else42
  %self54 = load i64, ptr %self, align 8, !dbg !281, !tbaa !8
  %call55 = call i64 @Parser.check(i64 %self54, i64 90), !dbg !281
  %cond56 = trunc i64 %call55 to i1, !dbg !281
  br i1 %cond56, label %then57, label %else58, !dbg !281

merge51:                                          ; preds = %merge59
  br label %merge43, !dbg !276

then57:                                           ; preds = %else50
  %self60 = load i64, ptr %self, align 8, !dbg !282, !tbaa !8
  %call61 = call i64 @Parser.finish_assign(i64 %self60, i64 %call, i64 90), !dbg !282
  ret i64 %call61, !dbg !282

else58:                                           ; preds = %else50
  %self62 = load i64, ptr %self, align 8, !dbg !282, !tbaa !8
  %call63 = call i64 @Parser.check(i64 %self62, i64 91), !dbg !282
  %cond64 = trunc i64 %call63 to i1, !dbg !282
  br i1 %cond64, label %then65, label %else66, !dbg !282

merge59:                                          ; preds = %merge67
  br label %merge51, !dbg !276

then65:                                           ; preds = %else58
  %self68 = load i64, ptr %self, align 8, !dbg !283, !tbaa !8
  %call69 = call i64 @Parser.finish_assign(i64 %self68, i64 %call, i64 91), !dbg !283
  ret i64 %call69, !dbg !283

else66:                                           ; preds = %else58
  %self70 = load i64, ptr %self, align 8, !dbg !283, !tbaa !8
  %call71 = call i64 @Parser.check(i64 %self70, i64 92), !dbg !283
  %cond72 = trunc i64 %call71 to i1, !dbg !283
  br i1 %cond72, label %then73, label %else74, !dbg !283

merge67:                                          ; preds = %merge75
  br label %merge59, !dbg !276

then73:                                           ; preds = %else66
  %self76 = load i64, ptr %self, align 8, !dbg !284, !tbaa !8
  %call77 = call i64 @Parser.finish_assign(i64 %self76, i64 %call, i64 92), !dbg !284
  ret i64 %call77, !dbg !284

else74:                                           ; preds = %else66
  %self78 = load i64, ptr %self, align 8, !dbg !284, !tbaa !8
  %call79 = call i64 @Parser.check(i64 %self78, i64 93), !dbg !284
  %cond80 = trunc i64 %call79 to i1, !dbg !284
  br i1 %cond80, label %then81, label %else82, !dbg !284

merge75:                                          ; preds = %merge83
  br label %merge67, !dbg !276

then81:                                           ; preds = %else74
  %self84 = load i64, ptr %self, align 8, !dbg !276, !tbaa !8
  %call85 = call i64 @Parser.finish_assign(i64 %self84, i64 %call, i64 93), !dbg !276
  ret i64 %call85, !dbg !276

else82:                                           ; preds = %else74
  br label %merge83, !dbg !276

merge83:                                          ; preds = %else82
  br label %merge75, !dbg !276
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Option.None()

declare i64 @Option.Some()

declare i64 @Parser.parse_expr(i64)

declare i64 @Parser.expect_newline(i64)

declare noalias ptr @malloc(i32)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @token_name(i64)

declare i64 @Parser.cur_kind(i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.is_type_start_token(i64)

declare i64 @Parser.parse_type(i64)

declare i64 @Parser.peek_kind(i64)

declare i64 @Parser.expect(i64, i64)

define i64 @Parser.parse_loop_body(i64 %0, i64 %1) !dbg !151 {
entry:
  %self = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %self, align 8, !dbg !145
  %loop_name = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %loop_name, align 8, !dbg !145
  %self1 = load i64, ptr %self, align 8, !dbg !145, !tbaa !8
  %call = call i64 @Parser.skip_newlines(i64 %self1), !dbg !145
  %self2 = load i64, ptr %self, align 8, !dbg !145, !tbaa !8
  %call3 = call i64 @Parser.check(i64 %self2, i64 55), !dbg !145
  %cond = trunc i64 %call3 to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !285, !tbaa !8
  %call5 = call i64 @Parser.parse_block(i64 %self4), !dbg !285
  ret i64 %call5, !dbg !285

else:                                             ; preds = %entry
  br label %merge, !dbg !285

merge:                                            ; preds = %else
  %self6 = load i64, ptr %self, align 8, !dbg !286, !tbaa !8
  %call7 = call i64 @Parser.cur_pos(i64 %self6), !dbg !286
  %pos = alloca i64, align 8, !dbg !286
  store i64 %call7, ptr %pos, align 8, !dbg !286
    #dbg_declare(ptr %pos, !153, !DIExpression(), !287)
  %self8 = load i64, ptr %self, align 8, !dbg !286, !tbaa !8
  %loop_name9 = load i64, ptr %loop_name, align 8, !dbg !286, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %loop_name9), !dbg !286
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !286
  %self11 = load i64, ptr %self, align 8, !dbg !286, !tbaa !8
  %call12 = call i64 @Parser.cur_kind(i64 %self11), !dbg !286
  %call13 = call i64 @token_name(i64 %call12), !dbg !286
  %concat14 = call i64 @__vela_string_concat(i64 %concat10, i64 %call13), !dbg !286
  %call15 = call i64 @Parser.error(i64 %self8, i64 %call7, i64 %concat14), !dbg !286
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !150
  %call16 = call i64 @List.new(), !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !150
  store i64 %call16, ptr %field, align 8, !dbg !150
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !150
  store i64 %call7, ptr %field17, align 8, !dbg !150
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !150
  store i64 %call7, ptr %field18, align 8, !dbg !150
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !150
  ret i64 %struct.i64, !dbg !150
}

define i64 @Parser.finish_assign(i64 %0, i64 %1, i64 %2) !dbg !141 {
entry:
  %self = alloca i64, align 8, !dbg !274
  store i64 %0, ptr %self, align 8, !dbg !274
  %target = alloca i64, align 8, !dbg !274
  store i64 %1, ptr %target, align 8, !dbg !274
  %op = alloca i64, align 8, !dbg !274
  store i64 %2, ptr %op, align 8, !dbg !274
  %self1 = load i64, ptr %self, align 8, !dbg !288, !tbaa !8
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !288
  %op_pos = alloca i64, align 8, !dbg !288
  store i64 %call, ptr %op_pos, align 8, !dbg !288
    #dbg_declare(ptr %op_pos, !143, !DIExpression(), !289)
  %self2 = load i64, ptr %self, align 8, !dbg !290, !tbaa !8
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !290
  %value = alloca i64, align 8, !dbg !290
  store i64 %call3, ptr %value, align 8, !dbg !290
    #dbg_declare(ptr %value, !144, !DIExpression(), !291)
  %self4 = load i64, ptr %self, align 8, !dbg !290, !tbaa !8
  %call5 = call i64 @Parser.expect_newline(i64 %self4), !dbg !290
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !140
  %target6 = load i64, ptr %target, align 8, !dbg !140, !tbaa !8
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !140
  store i64 %target6, ptr %field, align 8, !dbg !140
  %op7 = load i64, ptr %op, align 8, !dbg !140, !tbaa !8
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !140
  store i64 %op7, ptr %field8, align 8, !dbg !140
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !140
  store i64 %call, ptr %field9, align 8, !dbg !140
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !140
  store i64 %call3, ptr %field10, align 8, !dbg !140
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !140
  %shl = shl i64 %struct.i64, 8, !dbg !140
  %enum = or i64 %shl, 2, !dbg !140
  ret i64 %enum, !dbg !140
}

declare i64 @Parser.advance_pos(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.parse_block(i64)

declare i64 @List.new()

declare i64 @Token.__field_get_lexeme(i64)

declare i64 @Parser.cur(i64)

declare i64 @Parser.at_end(i64)

declare i64 @Parser.parse_string_content(i64)

declare i64 @str_eq(i64, i64)

define i64 @Parser.parse_asm_register_class(i64 %0) !dbg !292 {
entry:
  %self = alloca i64, align 8, !dbg !267
  store i64 %0, ptr %self, align 8, !dbg !267
  %class = alloca i64, align 8, !dbg !295
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %class, align 8, !dbg !295, !tbaa !8
    #dbg_declare(ptr %class, !294, !DIExpression(), !296)
  %self1 = load i64, ptr %self, align 8, !dbg !295, !tbaa !8
  %call = call i64 @Parser.check(i64 %self1, i64 53), !dbg !295
  %cond = trunc i64 %call to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !295, !tbaa !8
  %call3 = call i64 @Parser.advance(i64 %self2), !dbg !295
  %self4 = load i64, ptr %self, align 8, !dbg !295, !tbaa !8
  %call5 = call i64 @Parser.check(i64 %self4, i64 3), !dbg !295
  %cond6 = trunc i64 %call5 to i1, !dbg !295
  br i1 %cond6, label %then7, label %else8, !dbg !295

else:                                             ; preds = %entry
  br label %merge, !dbg !297

merge:                                            ; preds = %else, %merge26
  %ifval30 = phi i64 [ %ifval29, %merge26 ], [ 0, %else ], !dbg !297
  %class31 = load i64, ptr %class, align 8, !dbg !298, !tbaa !8
  ret i64 %class31, !dbg !298

then7:                                            ; preds = %then
  %self10 = load i64, ptr %self, align 8, !dbg !299, !tbaa !8
  %call11 = call i64 @Parser.advance_lexeme(i64 %self10), !dbg !299
  store i64 %call11, ptr %class, align 8, !dbg !299, !tbaa !8
  br label %merge9, !dbg !299

else8:                                            ; preds = %then
  %self12 = load i64, ptr %self, align 8, !dbg !299, !tbaa !8
  %call13 = call i64 @Parser.check(i64 %self12, i64 6), !dbg !299
  %cond14 = trunc i64 %call13 to i1, !dbg !299
  br i1 %cond14, label %then15, label %else16, !dbg !299

merge9:                                           ; preds = %merge17, %then7
  %ifval20 = phi i64 [ %call11, %then7 ], [ %ifval, %merge17 ], !dbg !297
  %self21 = load i64, ptr %self, align 8, !dbg !297, !tbaa !8
  %call22 = call i64 @Parser.check(i64 %self21, i64 54), !dbg !297
  %cond23 = trunc i64 %call22 to i1, !dbg !297
  br i1 %cond23, label %then24, label %else25, !dbg !297

then15:                                           ; preds = %else8
  %self18 = load i64, ptr %self, align 8, !dbg !297, !tbaa !8
  %call19 = call i64 @Parser.advance_lexeme(i64 %self18), !dbg !297
  store i64 %call19, ptr %class, align 8, !dbg !297, !tbaa !8
  br label %merge17, !dbg !297

else16:                                           ; preds = %else8
  br label %merge17, !dbg !297

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call19, %then15 ], [ 0, %else16 ], !dbg !297
  br label %merge9, !dbg !297

then24:                                           ; preds = %merge9
  %self27 = load i64, ptr %self, align 8, !dbg !297, !tbaa !8
  %call28 = call i64 @Parser.advance(i64 %self27), !dbg !297
  br label %merge26, !dbg !297

else25:                                           ; preds = %merge9
  br label %merge26, !dbg !297

merge26:                                          ; preds = %else25, %then24
  %ifval29 = phi i64 [ %call28, %then24 ], [ 0, %else25 ], !dbg !297
  br label %merge, !dbg !297
}

define internal i64 @asm_build_input_constraint(i64 %0) !dbg !300 {
entry:
  %class = alloca i64, align 8, !dbg !298
  store i64 %0, ptr %class, align 8, !dbg !298
  %class1 = load i64, ptr %class, align 8, !dbg !298, !tbaa !8
  %call = call i64 @str_eq(i64 %class1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !298
  %eq = icmp eq i64 %call, 1, !dbg !298
  %eq.i64 = zext i1 %eq to i64, !dbg !298
  %cond = trunc i64 %eq.i64 to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !301

else:                                             ; preds = %entry
  br label %merge, !dbg !301

merge:                                            ; preds = %else
  %class2 = load i64, ptr %class, align 8, !dbg !301, !tbaa !8
  %call3 = call i64 @str_eq(i64 %class2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !301
  %eq4 = icmp eq i64 %call3, 1, !dbg !301
  %eq.i645 = zext i1 %eq4 to i64, !dbg !301
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !301
  br i1 %cond6, label %then7, label %else8, !dbg !301

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !302

else8:                                            ; preds = %merge
  br label %merge9, !dbg !302

merge9:                                           ; preds = %else8
  %class10 = load i64, ptr %class, align 8, !dbg !303, !tbaa !8
  %call11 = call i64 @vela_asm_wrap_brace(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %class10), !dbg !303
  ret i64 %call11, !dbg !303
}

declare i64 @List.push(i64, i64)

define internal i64 @asm_build_output_constraint(i64 %0) !dbg !304 {
entry:
  %class = alloca i64, align 8, !dbg !303
  store i64 %0, ptr %class, align 8, !dbg !303
  %class1 = load i64, ptr %class, align 8, !dbg !303, !tbaa !8
  %call = call i64 @str_eq(i64 %class1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !303
  %eq = icmp eq i64 %call, 1, !dbg !303
  %eq.i64 = zext i1 %eq to i64, !dbg !303
  %cond = trunc i64 %eq.i64 to i1, !dbg !303
  br i1 %cond, label %then, label %else, !dbg !303

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !305

else:                                             ; preds = %entry
  br label %merge, !dbg !305

merge:                                            ; preds = %else
  %class2 = load i64, ptr %class, align 8, !dbg !305, !tbaa !8
  %call3 = call i64 @str_eq(i64 %class2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !305
  %eq4 = icmp eq i64 %call3, 1, !dbg !305
  %eq.i645 = zext i1 %eq4 to i64, !dbg !305
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !305
  br i1 %cond6, label %then7, label %else8, !dbg !305

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !306

else8:                                            ; preds = %merge
  br label %merge9, !dbg !306

merge9:                                           ; preds = %else8
  %class10 = load i64, ptr %class, align 8, !dbg !307, !tbaa !8
  %call11 = call i64 @vela_asm_wrap_brace(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %class10), !dbg !307
  ret i64 %call11, !dbg !307
}

define i64 @Parser.skip_asm_operand_tokens(i64 %0) !dbg !308 {
entry:
  %self = alloca i64, align 8, !dbg !298
  store i64 %0, ptr %self, align 8, !dbg !298
  %self1 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call = call i64 @Parser.check(i64 %self1, i64 53), !dbg !298
  %cond = trunc i64 %call to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call3 = call i64 @Parser.advance(i64 %self2), !dbg !298
  %self4 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call5 = call i64 @Parser.check(i64 %self4, i64 6), !dbg !298
  %cond6 = trunc i64 %call5 to i1, !dbg !298
  br i1 %cond6, label %then7, label %else8, !dbg !298

else:                                             ; preds = %entry
  br label %merge, !dbg !298

merge:                                            ; preds = %else, %merge26
  %ifval30 = phi i64 [ %ifval29, %merge26 ], [ 0, %else ], !dbg !298
  %self31 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call32 = call i64 @Parser.check(i64 %self31, i64 69), !dbg !298
  %cond33 = trunc i64 %call32 to i1, !dbg !298
  br i1 %cond33, label %then34, label %else35, !dbg !298

then7:                                            ; preds = %then
  %self10 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call11 = call i64 @Parser.advance(i64 %self10), !dbg !298
  br label %merge9, !dbg !298

else8:                                            ; preds = %then
  %self12 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call13 = call i64 @Parser.check(i64 %self12, i64 3), !dbg !298
  %cond14 = trunc i64 %call13 to i1, !dbg !298
  br i1 %cond14, label %then15, label %else16, !dbg !298

merge9:                                           ; preds = %merge17, %then7
  %ifval20 = phi i64 [ %call11, %then7 ], [ %ifval, %merge17 ], !dbg !298
  %self21 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call22 = call i64 @Parser.check(i64 %self21, i64 54), !dbg !298
  %cond23 = trunc i64 %call22 to i1, !dbg !298
  br i1 %cond23, label %then24, label %else25, !dbg !298

then15:                                           ; preds = %else8
  %self18 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !298
  br label %merge17, !dbg !298

else16:                                           ; preds = %else8
  br label %merge17, !dbg !298

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call19, %then15 ], [ 0, %else16 ], !dbg !298
  br label %merge9, !dbg !298

then24:                                           ; preds = %merge9
  %self27 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call28 = call i64 @Parser.advance(i64 %self27), !dbg !298
  br label %merge26, !dbg !298

else25:                                           ; preds = %merge9
  br label %merge26, !dbg !298

merge26:                                          ; preds = %else25, %then24
  %ifval29 = phi i64 [ %call28, %then24 ], [ 0, %else25 ], !dbg !298
  br label %merge, !dbg !298

then34:                                           ; preds = %merge
  %self37 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call38 = call i64 @Parser.advance(i64 %self37), !dbg !298
  %self39 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call40 = call i64 @Parser.check(i64 %self39, i64 74), !dbg !298
  %cond41 = trunc i64 %call40 to i1, !dbg !298
  br i1 %cond41, label %then42, label %else43, !dbg !298

else35:                                           ; preds = %merge
  br label %merge36, !dbg !298

merge36:                                          ; preds = %else35, %merge53
  %ifval57 = phi i64 [ %ifval56, %merge53 ], [ 0, %else35 ], !dbg !298
  %self58 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call59 = call i64 @Parser.check(i64 %self58, i64 63), !dbg !298
  %cond60 = trunc i64 %call59 to i1, !dbg !298
  br i1 %cond60, label %then61, label %else62, !dbg !298

then42:                                           ; preds = %then34
  %self45 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call46 = call i64 @Parser.advance(i64 %self45), !dbg !298
  br label %merge44, !dbg !298

else43:                                           ; preds = %then34
  br label %merge44, !dbg !298

merge44:                                          ; preds = %else43, %then42
  %ifval47 = phi i64 [ %call46, %then42 ], [ 0, %else43 ], !dbg !298
  %self48 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call49 = call i64 @Parser.check(i64 %self48, i64 3), !dbg !298
  %cond50 = trunc i64 %call49 to i1, !dbg !298
  br i1 %cond50, label %then51, label %else52, !dbg !298

then51:                                           ; preds = %merge44
  %self54 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call55 = call i64 @Parser.advance(i64 %self54), !dbg !298
  br label %merge53, !dbg !298

else52:                                           ; preds = %merge44
  br label %merge53, !dbg !298

merge53:                                          ; preds = %else52, %then51
  %ifval56 = phi i64 [ %call55, %then51 ], [ 0, %else52 ], !dbg !298
  br label %merge36, !dbg !298

then61:                                           ; preds = %merge36
  %self64 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call65 = call i64 @Parser.advance(i64 %self64), !dbg !298
  %self66 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call67 = call i64 @Parser.check(i64 %self66, i64 3), !dbg !298
  %cond68 = trunc i64 %call67 to i1, !dbg !298
  br i1 %cond68, label %then69, label %else70, !dbg !298

else62:                                           ; preds = %merge36
  br label %merge63, !dbg !298

merge63:                                          ; preds = %else62, %merge71
  %ifval75 = phi i64 [ %ifval74, %merge71 ], [ 0, %else62 ], !dbg !298
  %self76 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call77 = call i64 @Parser.check(i64 %self76, i64 3), !dbg !298
  %cond78 = trunc i64 %call77 to i1, !dbg !298
  br i1 %cond78, label %then79, label %else80, !dbg !298

then69:                                           ; preds = %then61
  %self72 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call73 = call i64 @Parser.advance(i64 %self72), !dbg !298
  br label %merge71, !dbg !298

else70:                                           ; preds = %then61
  br label %merge71, !dbg !298

merge71:                                          ; preds = %else70, %then69
  %ifval74 = phi i64 [ %call73, %then69 ], [ 0, %else70 ], !dbg !298
  br label %merge63, !dbg !298

then79:                                           ; preds = %merge63
  %self82 = load i64, ptr %self, align 8, !dbg !298, !tbaa !8
  %call83 = call i64 @Parser.advance(i64 %self82), !dbg !298
  br label %merge81, !dbg !298

else80:                                           ; preds = %merge63
  br label %merge81, !dbg !298

merge81:                                          ; preds = %else80, %then79
  %ifval84 = phi i64 [ %call83, %then79 ], [ 0, %else80 ], !dbg !298
  ret i64 %ifval84, !dbg !298
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/stmt.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_stmt", linkageName: "Parser.parse_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "expr", scope: !2, file: !1, line: 43, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 25, column: 13, scope: !2)
!13 = !DILocation(line: 44, column: 13, scope: !2)
!14 = !DILocation(line: 27, column: 13, scope: !2)
!15 = !DILocation(line: 29, column: 13, scope: !2)
!16 = !DILocation(line: 31, column: 13, scope: !2)
!17 = !DILocation(line: 33, column: 13, scope: !2)
!18 = !DILocation(line: 35, column: 13, scope: !2)
!19 = !DILocation(line: 37, column: 13, scope: !2)
!20 = !DILocation(line: 39, column: 13, scope: !2)
!21 = !DILocation(line: 41, column: 13, scope: !2)
!22 = !DILocation(line: 43, column: 13, scope: !2)
!23 = !DILocation(line: 43, scope: !2)
!24 = !DILocation(line: 49, column: 17, scope: !2)
!25 = !DILocation(line: 52, column: 9, scope: !2)
!26 = distinct !DISubprogram(name: "Parser.parse_return_stmt", linkageName: "Parser.parse_return_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !29}
!28 = !DILocalVariable(name: "pos", scope: !26, file: !1, line: 56, type: !7)
!29 = !DILocalVariable(name: "value", scope: !26, file: !1, line: 57, type: !7)
!30 = !DILocation(line: 56, column: 9, scope: !26)
!31 = !DILocation(line: 56, scope: !26)
!32 = !DILocation(line: 57, column: 9, scope: !26)
!33 = !DILocation(line: 57, scope: !26)
!34 = !DILocation(line: 59, column: 19, scope: !26)
!35 = !DILocation(line: 62, column: 9, scope: !26)
!36 = distinct !DISubprogram(name: "Parser.parse_var_decl", linkageName: "Parser.parse_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41}
!38 = !DILocalVariable(name: "pos", scope: !36, file: !1, line: 66, type: !7)
!39 = !DILocalVariable(name: "name", scope: !36, file: !1, line: 67, type: !7)
!40 = !DILocalVariable(name: "type_expr", scope: !36, file: !1, line: 74, type: !7)
!41 = !DILocalVariable(name: "value", scope: !36, file: !1, line: 84, type: !7)
!42 = !DILocation(line: 66, column: 9, scope: !36)
!43 = !DILocation(line: 66, scope: !36)
!44 = !DILocation(line: 67, column: 9, scope: !36)
!45 = !DILocation(line: 67, scope: !36)
!46 = !DILocation(line: 69, column: 18, scope: !36)
!47 = !DILocation(line: 74, column: 9, scope: !36)
!48 = !DILocation(line: 74, scope: !36)
!49 = !DILocation(line: 78, column: 27, scope: !36)
!50 = !DILocation(line: 84, column: 9, scope: !36)
!51 = !DILocation(line: 84, scope: !36)
!52 = !DILocation(line: 87, column: 19, scope: !36)
!53 = !DILocation(line: 91, column: 9, scope: !36)
!54 = distinct !DISubprogram(name: "Parser.parse_const_decl", linkageName: "Parser.parse_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57, !58, !59}
!56 = !DILocalVariable(name: "pos", scope: !54, file: !1, line: 100, type: !7)
!57 = !DILocalVariable(name: "name", scope: !54, file: !1, line: 101, type: !7)
!58 = !DILocalVariable(name: "type_expr", scope: !54, file: !1, line: 108, type: !7)
!59 = !DILocalVariable(name: "value", scope: !54, file: !1, line: 123, type: !7)
!60 = !DILocation(line: 100, column: 9, scope: !54)
!61 = !DILocation(line: 100, scope: !54)
!62 = !DILocation(line: 101, column: 9, scope: !54)
!63 = !DILocation(line: 101, scope: !54)
!64 = !DILocation(line: 103, column: 18, scope: !54)
!65 = !DILocation(line: 108, column: 9, scope: !54)
!66 = !DILocation(line: 108, scope: !54)
!67 = !DILocation(line: 112, column: 27, scope: !54)
!68 = !DILocation(line: 123, column: 9, scope: !54)
!69 = !DILocation(line: 123, scope: !54)
!70 = !DILocation(line: 125, column: 9, scope: !54)
!71 = distinct !DISubprogram(name: "Parser.parse_for_stmt", linkageName: "Parser.parse_for_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74, !75, !76, !77, !78, !79}
!73 = !DILocalVariable(name: "for_pos", scope: !71, file: !1, line: 134, type: !7)
!74 = !DILocalVariable(name: "name_pos", scope: !71, file: !1, line: 137, type: !7)
!75 = !DILocalVariable(name: "name", scope: !71, file: !1, line: 138, type: !7)
!76 = !DILocalVariable(name: "iter_expr", scope: !71, file: !1, line: 140, type: !7)
!77 = !DILocalVariable(name: "body", scope: !71, file: !1, line: 141, type: !7)
!78 = !DILocalVariable(name: "cond", scope: !71, file: !1, line: 175, type: !7)
!79 = !DILocalVariable(name: "body", scope: !71, file: !1, line: 176, type: !7)
!80 = !DILocation(line: 134, column: 9, scope: !71)
!81 = !DILocation(line: 134, scope: !71)
!82 = !DILocation(line: 137, column: 13, scope: !71)
!83 = !DILocation(line: 137, scope: !71)
!84 = !DILocation(line: 138, column: 13, scope: !71)
!85 = !DILocation(line: 138, scope: !71)
!86 = !DILocation(line: 140, column: 13, scope: !71)
!87 = !DILocation(line: 140, scope: !71)
!88 = !DILocation(line: 141, column: 13, scope: !71)
!89 = !DILocation(line: 141, scope: !71)
!90 = !DILocation(line: 160, column: 21, scope: !71)
!91 = !DILocation(line: 175, column: 9, scope: !71)
!92 = !DILocation(line: 175, scope: !71)
!93 = !DILocation(line: 176, column: 9, scope: !71)
!94 = !DILocation(line: 176, scope: !71)
!95 = !DILocation(line: 177, column: 9, scope: !71)
!96 = !DILocation(line: 145, column: 21, scope: !71)
!97 = distinct !DISubprogram(name: "Parser.parse_while_stmt", linkageName: "Parser.parse_while_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101}
!99 = !DILocalVariable(name: "while_pos", scope: !97, file: !1, line: 187, type: !7)
!100 = !DILocalVariable(name: "cond", scope: !97, file: !1, line: 188, type: !7)
!101 = !DILocalVariable(name: "body", scope: !97, file: !1, line: 189, type: !7)
!102 = !DILocation(line: 187, column: 9, scope: !97)
!103 = !DILocation(line: 187, scope: !97)
!104 = !DILocation(line: 188, column: 9, scope: !97)
!105 = !DILocation(line: 188, scope: !97)
!106 = !DILocation(line: 189, column: 9, scope: !97)
!107 = !DILocation(line: 189, scope: !97)
!108 = !DILocation(line: 190, column: 9, scope: !97)
!109 = distinct !DISubprogram(name: "Parser.parse_break_stmt", linkageName: "Parser.parse_break_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111}
!111 = !DILocalVariable(name: "pos", scope: !109, file: !1, line: 200, type: !7)
!112 = !DILocation(line: 200, column: 9, scope: !109)
!113 = !DILocation(line: 200, scope: !109)
!114 = !DILocation(line: 202, column: 9, scope: !109)
!115 = distinct !DISubprogram(name: "Parser.parse_continue_stmt", linkageName: "Parser.parse_continue_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117}
!117 = !DILocalVariable(name: "pos", scope: !115, file: !1, line: 206, type: !7)
!118 = !DILocation(line: 206, column: 9, scope: !115)
!119 = !DILocation(line: 206, scope: !115)
!120 = !DILocation(line: 208, column: 9, scope: !115)
!121 = distinct !DISubprogram(name: "Parser.parse_defer_stmt", linkageName: "Parser.parse_defer_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124}
!123 = !DILocalVariable(name: "pos", scope: !121, file: !1, line: 212, type: !7)
!124 = !DILocalVariable(name: "call", scope: !121, file: !1, line: 213, type: !7)
!125 = !DILocation(line: 212, column: 9, scope: !121)
!126 = !DILocation(line: 212, scope: !121)
!127 = !DILocation(line: 213, column: 9, scope: !121)
!128 = !DILocation(line: 213, scope: !121)
!129 = !DILocation(line: 215, column: 9, scope: !121)
!130 = distinct !DISubprogram(name: "Parser.parse_errdefer_stmt", linkageName: "Parser.parse_errdefer_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133}
!132 = !DILocalVariable(name: "pos", scope: !130, file: !1, line: 219, type: !7)
!133 = !DILocalVariable(name: "call", scope: !130, file: !1, line: 220, type: !7)
!134 = !DILocation(line: 219, column: 9, scope: !130)
!135 = !DILocation(line: 219, scope: !130)
!136 = !DILocation(line: 220, column: 9, scope: !130)
!137 = !DILocation(line: 220, scope: !130)
!138 = !DILocation(line: 222, column: 9, scope: !130)
!139 = distinct !DISubprogram(name: "Parser.finish_expr_stmt", linkageName: "Parser.finish_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = !DILocation(line: 257, column: 9, scope: !141)
!141 = distinct !DISubprogram(name: "Parser.finish_assign", linkageName: "Parser.finish_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143, !144}
!143 = !DILocalVariable(name: "op_pos", scope: !141, file: !1, line: 254, type: !7)
!144 = !DILocalVariable(name: "value", scope: !141, file: !1, line: 255, type: !7)
!145 = !DILocation(line: 286, column: 9, scope: !139)
!146 = distinct !DISubprogram(name: "Parser.is_asm_start", linkageName: "Parser.is_asm_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149}
!148 = !DILocalVariable(name: "lex", scope: !146, file: !1, line: 302, type: !7)
!149 = !DILocalVariable(name: "pk", scope: !146, file: !1, line: 308, type: !7)
!150 = !DILocation(line: 296, column: 9, scope: !151)
!151 = distinct !DISubprogram(name: "Parser.parse_loop_body", linkageName: "Parser.parse_loop_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153}
!153 = !DILocalVariable(name: "pos", scope: !151, file: !1, line: 294, type: !7)
!154 = !DILocation(line: 302, column: 9, scope: !146)
!155 = !DILocation(line: 302, scope: !146)
!156 = !DILocation(line: 303, column: 31, scope: !146)
!157 = !DILocation(line: 304, column: 36, scope: !146)
!158 = !DILocation(line: 305, column: 37, scope: !146)
!159 = !DILocation(line: 306, column: 37, scope: !146)
!160 = !DILocation(line: 308, column: 9, scope: !146)
!161 = !DILocation(line: 308, scope: !146)
!162 = !DILocation(line: 309, column: 37, scope: !146)
!163 = !DILocation(line: 310, column: 36, scope: !146)
!164 = !DILocation(line: 311, column: 9, scope: !146)
!165 = distinct !DISubprogram(name: "Parser.parse_asm_stmt", linkageName: "Parser.parse_asm_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !166)
!166 = !{!167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192}
!167 = !DILocalVariable(name: "asm_pos", scope: !165, file: !1, line: 317, type: !7)
!168 = !DILocalVariable(name: "arch", scope: !165, file: !1, line: 320, type: !7)
!169 = !DILocalVariable(name: "template", scope: !165, file: !1, line: 333, type: !7)
!170 = !DILocalVariable(name: "is_volatile", scope: !165, file: !1, line: 334, type: !7)
!171 = !DILocalVariable(name: "out_constraint", scope: !165, file: !1, line: 336, type: !7)
!172 = !DILocalVariable(name: "out_var_name", scope: !165, file: !1, line: 337, type: !7)
!173 = !DILocalVariable(name: "n_outputs", scope: !165, file: !1, line: 338, type: !7)
!174 = !DILocalVariable(name: "in_constraint", scope: !165, file: !1, line: 339, type: !7)
!175 = !DILocalVariable(name: "input_exprs", scope: !165, file: !1, line: 340, type: !7)
!176 = !DILocalVariable(name: "clobber_constraint", scope: !165, file: !1, line: 341, type: !7)
!177 = !DILocalVariable(name: "instr", scope: !165, file: !1, line: 348, type: !7)
!178 = !DILocalVariable(name: "in_class", scope: !165, file: !1, line: 358, type: !7)
!179 = !DILocalVariable(name: "in_cs", scope: !165, file: !1, line: 359, type: !7)
!180 = !DILocalVariable(name: "vname", scope: !165, file: !1, line: 370, type: !7)
!181 = !DILocalVariable(name: "ival", scope: !165, file: !1, line: 373, type: !7)
!182 = !DILocalVariable(name: "directive", scope: !165, file: !1, line: 385, type: !7)
!183 = !DILocalVariable(name: "out_class", scope: !165, file: !1, line: 391, type: !7)
!184 = !DILocalVariable(name: "cname", scope: !165, file: !1, line: 416, type: !7)
!185 = !DILocalVariable(name: "cc", scope: !165, file: !1, line: 417, type: !7)
!186 = !DILocalVariable(name: "constraints", scope: !165, file: !1, line: 443, type: !7)
!187 = !DILocalVariable(name: "vol_str", scope: !165, file: !1, line: 463, type: !7)
!188 = !DILocalVariable(name: "n_out_str", scope: !165, file: !1, line: 467, type: !7)
!189 = !DILocalVariable(name: "args", scope: !165, file: !1, line: 471, type: !7)
!190 = !DILocalVariable(name: "ii", scope: !165, file: !1, line: 479, type: !7)
!191 = !DILocalVariable(name: "in_count", scope: !165, file: !1, line: 480, type: !7)
!192 = !DILocalVariable(name: "call", scope: !165, file: !1, line: 486, type: !7)
!193 = !DILocation(line: 317, column: 9, scope: !165)
!194 = !DILocation(line: 317, scope: !165)
!195 = !DILocation(line: 320, column: 9, scope: !165)
!196 = !DILocation(line: 320, scope: !165)
!197 = !DILocation(line: 322, column: 18, scope: !165)
!198 = !DILocation(line: 328, column: 13, scope: !165)
!199 = !DILocation(line: 333, column: 9, scope: !165)
!200 = !DILocation(line: 333, scope: !165)
!201 = !DILocation(line: 334, column: 9, scope: !165)
!202 = !DILocation(line: 334, scope: !165)
!203 = !DILocation(line: 336, column: 9, scope: !165)
!204 = !DILocation(line: 336, scope: !165)
!205 = !DILocation(line: 337, column: 9, scope: !165)
!206 = !DILocation(line: 337, scope: !165)
!207 = !DILocation(line: 338, column: 9, scope: !165)
!208 = !DILocation(line: 338, scope: !165)
!209 = !DILocation(line: 339, column: 9, scope: !165)
!210 = !DILocation(line: 339, scope: !165)
!211 = !DILocation(line: 340, column: 9, scope: !165)
!212 = !DILocation(line: 340, scope: !165)
!213 = !DILocation(line: 341, column: 9, scope: !165)
!214 = !DILocation(line: 341, scope: !165)
!215 = !DILocation(line: 346, column: 9, scope: !165)
!216 = !DILocation(line: 443, column: 9, scope: !165)
!217 = !DILocation(line: 443, scope: !165)
!218 = !DILocation(line: 348, column: 17, scope: !165)
!219 = !DILocation(line: 348, scope: !165)
!220 = !DILocation(line: 352, column: 30, scope: !165)
!221 = !DILocation(line: 421, column: 56, scope: !165)
!222 = !DILocation(line: 350, column: 30, scope: !165)
!223 = !DILocation(line: 358, column: 17, scope: !165)
!224 = !DILocation(line: 358, scope: !165)
!225 = !DILocation(line: 359, column: 17, scope: !165)
!226 = !DILocation(line: 359, scope: !165)
!227 = !DILocation(line: 373, column: 25, scope: !165)
!228 = !DILocation(line: 361, column: 35, scope: !165)
!229 = !DILocation(line: 363, column: 35, scope: !165)
!230 = !DILocation(line: 370, column: 25, scope: !165)
!231 = !DILocation(line: 370, scope: !165)
!232 = !DILocation(line: 373, scope: !165)
!233 = !DILocation(line: 385, column: 17, scope: !165)
!234 = !DILocation(line: 385, scope: !165)
!235 = !DILocation(line: 387, column: 33, scope: !165)
!236 = !DILocation(line: 391, column: 21, scope: !165)
!237 = !DILocation(line: 391, scope: !165)
!238 = !DILocation(line: 400, column: 42, scope: !165)
!239 = !DILocation(line: 393, column: 40, scope: !165)
!240 = !DILocation(line: 394, column: 35, scope: !165)
!241 = !DILocation(line: 412, column: 25, scope: !165)
!242 = !DILocation(line: 416, column: 33, scope: !165)
!243 = !DILocation(line: 416, scope: !165)
!244 = !DILocation(line: 417, column: 33, scope: !165)
!245 = !DILocation(line: 417, scope: !165)
!246 = !DILocation(line: 419, column: 56, scope: !165)
!247 = !DILocation(line: 448, column: 29, scope: !165)
!248 = !DILocation(line: 446, column: 29, scope: !165)
!249 = !DILocation(line: 455, column: 29, scope: !165)
!250 = !DILocation(line: 453, column: 29, scope: !165)
!251 = !DILocation(line: 463, column: 9, scope: !165)
!252 = !DILocation(line: 463, scope: !165)
!253 = !DILocation(line: 465, column: 21, scope: !165)
!254 = !DILocation(line: 467, column: 9, scope: !165)
!255 = !DILocation(line: 467, scope: !165)
!256 = !DILocation(line: 469, column: 23, scope: !165)
!257 = !DILocation(line: 471, column: 9, scope: !165)
!258 = !DILocation(line: 471, scope: !165)
!259 = !DILocation(line: 479, column: 9, scope: !165)
!260 = !DILocation(line: 479, scope: !165)
!261 = !DILocation(line: 480, column: 9, scope: !165)
!262 = !DILocation(line: 480, scope: !165)
!263 = !DILocation(line: 481, column: 9, scope: !165)
!264 = !DILocation(line: 483, column: 16, scope: !165)
!265 = !DILocation(line: 486, column: 9, scope: !165)
!266 = !DILocation(line: 486, scope: !165)
!267 = !DILocation(line: 493, column: 9, scope: !165)
!268 = distinct !DISubprogram(name: "Parser.parse_expr_or_assign_stmt", linkageName: "Parser.parse_expr_or_assign_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270}
!270 = !DILocalVariable(name: "expr", scope: !268, file: !1, line: 226, type: !7)
!271 = !DILocation(line: 226, column: 9, scope: !268)
!272 = !DILocation(line: 226, scope: !268)
!273 = !DILocation(line: 228, column: 13, scope: !268)
!274 = !DILocation(line: 250, column: 9, scope: !268)
!275 = !DILocation(line: 230, column: 13, scope: !268)
!276 = !DILocation(line: 248, column: 13, scope: !268)
!277 = !DILocation(line: 232, column: 13, scope: !268)
!278 = !DILocation(line: 234, column: 13, scope: !268)
!279 = !DILocation(line: 236, column: 13, scope: !268)
!280 = !DILocation(line: 238, column: 13, scope: !268)
!281 = !DILocation(line: 240, column: 13, scope: !268)
!282 = !DILocation(line: 242, column: 13, scope: !268)
!283 = !DILocation(line: 244, column: 13, scope: !268)
!284 = !DILocation(line: 246, column: 13, scope: !268)
!285 = !DILocation(line: 292, column: 13, scope: !151)
!286 = !DILocation(line: 294, column: 9, scope: !151)
!287 = !DILocation(line: 294, scope: !151)
!288 = !DILocation(line: 254, column: 9, scope: !141)
!289 = !DILocation(line: 254, scope: !141)
!290 = !DILocation(line: 255, column: 9, scope: !141)
!291 = !DILocation(line: 255, scope: !141)
!292 = distinct !DISubprogram(name: "Parser.parse_asm_register_class", linkageName: "Parser.parse_asm_register_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !293)
!293 = !{!294}
!294 = !DILocalVariable(name: "class", scope: !292, file: !1, line: 498, type: !7)
!295 = !DILocation(line: 498, column: 9, scope: !292)
!296 = !DILocation(line: 498, scope: !292)
!297 = !DILocation(line: 504, column: 23, scope: !292)
!298 = !DILocation(line: 508, column: 9, scope: !292)
!299 = !DILocation(line: 502, column: 23, scope: !292)
!300 = distinct !DISubprogram(name: "asm_build_input_constraint", linkageName: "asm_build_input_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!301 = !DILocation(line: 544, column: 36, scope: !300)
!302 = !DILocation(line: 545, column: 36, scope: !300)
!303 = !DILocation(line: 546, column: 5, scope: !300)
!304 = distinct !DISubprogram(name: "asm_build_output_constraint", linkageName: "asm_build_output_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!305 = !DILocation(line: 553, column: 36, scope: !304)
!306 = !DILocation(line: 554, column: 36, scope: !304)
!307 = !DILocation(line: 555, column: 5, scope: !304)
!308 = distinct !DISubprogram(name: "Parser.skip_asm_operand_tokens", linkageName: "Parser.skip_asm_operand_tokens", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
