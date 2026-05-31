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

define i64 @Parser.parse_register_decl(i64 %0, i64 %1) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %is_pub = alloca i64, align 8
  store i64 %1, ptr %is_pub, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !12, !tbaa !13
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 16), !dbg !12
  %reg_pos = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %reg_pos, align 8, !dbg !12
    #dbg_declare(ptr %reg_pos, !6, !DIExpression(), !17)
  %name = alloca i64, align 8, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !18, !tbaa !13
    #dbg_declare(ptr %name, !8, !DIExpression(), !19)
  %self2 = load i64, ptr %self, align 8, !dbg !18, !tbaa !13
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !18
  %cond = trunc i64 %call3 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !20, !tbaa !13
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !20
  store i64 %call5, ptr %name, align 8, !dbg !20, !tbaa !13
  br label %merge, !dbg !20

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !20, !tbaa !13
  %self7 = load i64, ptr %self, align 8, !dbg !20, !tbaa !13
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !20
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !20
  br label %merge, !dbg !20

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !20
  %bf_type = alloca i64, align 8, !dbg !21
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %bf_type, align 8, !dbg !21, !tbaa !13
    #dbg_declare(ptr %bf_type, !9, !DIExpression(), !22)
  %self10 = load i64, ptr %self, align 8, !dbg !21, !tbaa !13
  %call11 = call i64 @Parser.check(i64 %self10, i64 61), !dbg !21
  %cond12 = trunc i64 %call11 to i1, !dbg !21
  br i1 %cond12, label %then13, label %else14, !dbg !21

then13:                                           ; preds = %merge
  %self16 = load i64, ptr %self, align 8, !dbg !21, !tbaa !13
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !21
  %self18 = load i64, ptr %self, align 8, !dbg !21, !tbaa !13
  %call19 = call i64 @Parser.check(i64 %self18, i64 3), !dbg !21
  %cond20 = trunc i64 %call19 to i1, !dbg !21
  br i1 %cond20, label %then21, label %else22, !dbg !21

else14:                                           ; preds = %merge
  %self31 = load i64, ptr %self, align 8, !dbg !23, !tbaa !13
  %self32 = load i64, ptr %self, align 8, !dbg !23, !tbaa !13
  %call33 = call i64 @Parser.cur_pos(i64 %self32), !dbg !23
  %call34 = call i64 @Parser.error(i64 %self31, i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !23
  br label %merge15, !dbg !23

merge15:                                          ; preds = %else14, %merge23
  %ifval35 = phi i64 [ %ifval30, %merge23 ], [ %call34, %else14 ], !dbg !23
  %addr = alloca i64, align 8, !dbg !24
  store i64 0, ptr %addr, align 8, !dbg !24, !tbaa !13
    #dbg_declare(ptr %addr, !10, !DIExpression(), !25)
  %self36 = load i64, ptr %self, align 8, !dbg !24, !tbaa !13
  %call37 = call i64 @Parser.check(i64 %self36, i64 97), !dbg !24
  %cond38 = trunc i64 %call37 to i1, !dbg !24
  br i1 %cond38, label %then39, label %else40, !dbg !24

then21:                                           ; preds = %then13
  %self24 = load i64, ptr %self, align 8, !dbg !23, !tbaa !13
  %call25 = call i64 @Parser.advance_lexeme(i64 %self24), !dbg !23
  store i64 %call25, ptr %bf_type, align 8, !dbg !23, !tbaa !13
  br label %merge23, !dbg !23

else22:                                           ; preds = %then13
  %self26 = load i64, ptr %self, align 8, !dbg !23, !tbaa !13
  %self27 = load i64, ptr %self, align 8, !dbg !23, !tbaa !13
  %call28 = call i64 @Parser.cur_pos(i64 %self27), !dbg !23
  %call29 = call i64 @Parser.error(i64 %self26, i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !23
  br label %merge23, !dbg !23

merge23:                                          ; preds = %else22, %then21
  %ifval30 = phi i64 [ %call25, %then21 ], [ %call29, %else22 ], !dbg !23
  br label %merge15, !dbg !23

then39:                                           ; preds = %merge15
  %self42 = load i64, ptr %self, align 8, !dbg !24, !tbaa !13
  %call43 = call i64 @Parser.advance(i64 %self42), !dbg !24
  %self44 = load i64, ptr %self, align 8, !dbg !24, !tbaa !13
  %call45 = call i64 @Parser.check(i64 %self44, i64 4), !dbg !24
  %cond46 = trunc i64 %call45 to i1, !dbg !24
  br i1 %cond46, label %then47, label %else48, !dbg !24

else40:                                           ; preds = %merge15
  %self59 = load i64, ptr %self, align 8, !dbg !26, !tbaa !13
  %self60 = load i64, ptr %self, align 8, !dbg !26, !tbaa !13
  %call61 = call i64 @Parser.cur_pos(i64 %self60), !dbg !26
  %call62 = call i64 @Parser.error(i64 %self59, i64 %call61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !26
  br label %merge41, !dbg !26

merge41:                                          ; preds = %else40, %merge49
  %ifval63 = phi i64 [ %ifval58, %merge49 ], [ %call62, %else40 ], !dbg !26
  %self64 = load i64, ptr %self, align 8, !dbg !26, !tbaa !13
  %call65 = call i64 @Parser.expect_newline(i64 %self64), !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %is_pub66 = load i64, ptr %is_pub, align 8, !dbg !27, !tbaa !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %is_pub66, ptr %field, align 8, !dbg !27
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %call, ptr %field67, align 8, !dbg !27
  %name68 = load i64, ptr %name, align 8, !dbg !27, !tbaa !13
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 %name68, ptr %field69, align 8, !dbg !27
  %bf_type70 = load i64, ptr %bf_type, align 8, !dbg !27, !tbaa !13
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 %bf_type70, ptr %field71, align 8, !dbg !27
  %addr72 = load i64, ptr %addr, align 8, !dbg !27, !tbaa !13
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !27
  store i64 %addr72, ptr %field73, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  ret i64 %struct.i64, !dbg !27

then47:                                           ; preds = %then39
  %self50 = load i64, ptr %self, align 8, !dbg !28, !tbaa !13
  %call51 = call i64 @Parser.advance_lexeme(i64 %self50), !dbg !28
  %lit = alloca i64, align 8, !dbg !28
  store i64 %call51, ptr %lit, align 8, !dbg !28
    #dbg_declare(ptr %lit, !11, !DIExpression(), !29)
  %self52 = load i64, ptr %self, align 8, !dbg !26, !tbaa !13
  %call53 = call i64 @Parser.parse_int_literal(i64 %self52, i64 %call51), !dbg !26
  store i64 %call53, ptr %addr, align 8, !dbg !26, !tbaa !13
  br label %merge49, !dbg !26

else48:                                           ; preds = %then39
  %self54 = load i64, ptr %self, align 8, !dbg !26, !tbaa !13
  %self55 = load i64, ptr %self, align 8, !dbg !26, !tbaa !13
  %call56 = call i64 @Parser.cur_pos(i64 %self55), !dbg !26
  %call57 = call i64 @Parser.error(i64 %self54, i64 %call56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !26
  br label %merge49, !dbg !26

merge49:                                          ; preds = %else48, %then47
  %ifval58 = phi i64 [ %call53, %then47 ], [ %call57, %else48 ], !dbg !26
  br label %merge41, !dbg !26
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Parser.check(i64, i64)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.parse_int_literal(i64, i64)

declare i64 @Parser.expect_newline(i64)

declare noalias ptr @malloc(i32)

define i64 @Parser.parse_periph_decl(i64 %0, i64 %1) !dbg !30 {
entry:
  %self = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %self, align 8, !dbg !27
  %is_pub = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %is_pub, align 8, !dbg !27
  %self1 = load i64, ptr %self, align 8, !dbg !47, !tbaa !13
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 17), !dbg !47
  %periph_pos = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %periph_pos, align 8, !dbg !47
    #dbg_declare(ptr %periph_pos, !32, !DIExpression(), !48)
  %name = alloca i64, align 8, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !49, !tbaa !13
    #dbg_declare(ptr %name, !33, !DIExpression(), !50)
  %self2 = load i64, ptr %self, align 8, !dbg !49, !tbaa !13
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !49
  %cond = trunc i64 %call3 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !51, !tbaa !13
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !51
  store i64 %call5, ptr %name, align 8, !dbg !51, !tbaa !13
  br label %merge, !dbg !51

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !51, !tbaa !13
  %self7 = load i64, ptr %self, align 8, !dbg !51, !tbaa !13
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !51
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !51
  br label %merge, !dbg !51

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !51
  %base = alloca i64, align 8, !dbg !52
  store i64 0, ptr %base, align 8, !dbg !52, !tbaa !13
    #dbg_declare(ptr %base, !34, !DIExpression(), !53)
  %self10 = load i64, ptr %self, align 8, !dbg !52, !tbaa !13
  %call11 = call i64 @Parser.check(i64 %self10, i64 97), !dbg !52
  %cond12 = trunc i64 %call11 to i1, !dbg !52
  br i1 %cond12, label %then13, label %else14, !dbg !52

then13:                                           ; preds = %merge
  %self16 = load i64, ptr %self, align 8, !dbg !52, !tbaa !13
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !52
  %self18 = load i64, ptr %self, align 8, !dbg !52, !tbaa !13
  %call19 = call i64 @Parser.check(i64 %self18, i64 4), !dbg !52
  %cond20 = trunc i64 %call19 to i1, !dbg !52
  br i1 %cond20, label %then21, label %else22, !dbg !52

else14:                                           ; preds = %merge
  %self33 = load i64, ptr %self, align 8, !dbg !54, !tbaa !13
  %self34 = load i64, ptr %self, align 8, !dbg !54, !tbaa !13
  %call35 = call i64 @Parser.cur_pos(i64 %self34), !dbg !54
  %call36 = call i64 @Parser.error(i64 %self33, i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !54
  br label %merge15, !dbg !54

merge15:                                          ; preds = %else14, %merge23
  %ifval37 = phi i64 [ %ifval32, %merge23 ], [ %call36, %else14 ], !dbg !54
  %stride = alloca i64, align 8, !dbg !55
  store i64 0, ptr %stride, align 8, !dbg !55, !tbaa !13
    #dbg_declare(ptr %stride, !36, !DIExpression(), !56)
  %self38 = load i64, ptr %self, align 8, !dbg !55, !tbaa !13
  %call39 = call i64 @Parser.check(i64 %self38, i64 59), !dbg !55
  %cond40 = trunc i64 %call39 to i1, !dbg !55
  br i1 %cond40, label %then41, label %else42, !dbg !55

then21:                                           ; preds = %then13
  %self24 = load i64, ptr %self, align 8, !dbg !57, !tbaa !13
  %call25 = call i64 @Parser.advance_lexeme(i64 %self24), !dbg !57
  %lit = alloca i64, align 8, !dbg !57
  store i64 %call25, ptr %lit, align 8, !dbg !57
    #dbg_declare(ptr %lit, !35, !DIExpression(), !58)
  %self26 = load i64, ptr %self, align 8, !dbg !54, !tbaa !13
  %call27 = call i64 @Parser.parse_int_literal(i64 %self26, i64 %call25), !dbg !54
  store i64 %call27, ptr %base, align 8, !dbg !54, !tbaa !13
  br label %merge23, !dbg !54

else22:                                           ; preds = %then13
  %self28 = load i64, ptr %self, align 8, !dbg !54, !tbaa !13
  %self29 = load i64, ptr %self, align 8, !dbg !54, !tbaa !13
  %call30 = call i64 @Parser.cur_pos(i64 %self29), !dbg !54
  %call31 = call i64 @Parser.error(i64 %self28, i64 %call30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !54
  br label %merge23, !dbg !54

merge23:                                          ; preds = %else22, %then21
  %ifval32 = phi i64 [ %call27, %then21 ], [ %call31, %else22 ], !dbg !54
  br label %merge15, !dbg !54

then41:                                           ; preds = %merge15
  %self44 = load i64, ptr %self, align 8, !dbg !55, !tbaa !13
  %call45 = call i64 @Parser.advance(i64 %self44), !dbg !55
  %self46 = load i64, ptr %self, align 8, !dbg !55, !tbaa !13
  %call47 = call i64 @Parser.check(i64 %self46, i64 3), !dbg !55
  %cond48 = trunc i64 %call47 to i1, !dbg !55
  br i1 %cond48, label %then49, label %else50, !dbg !55

else42:                                           ; preds = %merge15
  br label %merge43, !dbg !59

merge43:                                          ; preds = %else42, %merge51
  %ifval84 = phi i64 [ %ifval83, %merge51 ], [ 0, %else42 ], !dbg !59
  %self85 = load i64, ptr %self, align 8, !dbg !59, !tbaa !13
  %call86 = call i64 @Parser.skip_newlines(i64 %self85), !dbg !59
  %self87 = load i64, ptr %self, align 8, !dbg !59, !tbaa !13
  %call88 = call i64 @Parser.expect(i64 %self87, i64 55), !dbg !59
  %self89 = load i64, ptr %self, align 8, !dbg !59, !tbaa !13
  %call90 = call i64 @Parser.skip_newlines(i64 %self89), !dbg !59
  %entries = alloca i64, align 8, !dbg !60
  %call91 = call i64 @List.new(), !dbg !60
  store i64 %call91, ptr %entries, align 8, !dbg !60, !tbaa !13
    #dbg_declare(ptr %entries, !39, !DIExpression(), !61)
  %rb = alloca i64, align 8, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !62
    #dbg_declare(ptr %rb, !40, !DIExpression(), !63)
  %steps = alloca i64, align 8, !dbg !64
  store i64 0, ptr %steps, align 8, !dbg !64, !tbaa !13
    #dbg_declare(ptr %steps, !41, !DIExpression(), !65)
  br label %while.cond, !dbg !66

then49:                                           ; preds = %then41
  %self52 = load i64, ptr %self, align 8, !dbg !67, !tbaa !13
  %call53 = call i64 @Parser.advance_lexeme(i64 %self52), !dbg !67
  %kw = alloca i64, align 8, !dbg !67
  store i64 %call53, ptr %kw, align 8, !dbg !67
    #dbg_declare(ptr %kw, !37, !DIExpression(), !68)
  %streq = call i64 @str_eq(i64 %call53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !67
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !67
  %strne = zext i1 %strne.cmp to i64, !dbg !67
  %cond54 = trunc i64 %strne to i1, !dbg !67
  br i1 %cond54, label %then55, label %else56, !dbg !67

else50:                                           ; preds = %then41
  %self79 = load i64, ptr %self, align 8, !dbg !59, !tbaa !13
  %self80 = load i64, ptr %self, align 8, !dbg !59, !tbaa !13
  %call81 = call i64 @Parser.cur_pos(i64 %self80), !dbg !59
  %call82 = call i64 @Parser.error(i64 %self79, i64 %call81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !59
  br label %merge51, !dbg !59

merge51:                                          ; preds = %else50, %merge68
  %ifval83 = phi i64 [ %ifval78, %merge68 ], [ %call82, %else50 ], !dbg !59
  br label %merge43, !dbg !59

then55:                                           ; preds = %then49
  %self58 = load i64, ptr %self, align 8, !dbg !67, !tbaa !13
  %self59 = load i64, ptr %self, align 8, !dbg !67, !tbaa !13
  %call60 = call i64 @Parser.cur_pos(i64 %self59), !dbg !67
  %call61 = call i64 @Parser.error(i64 %self58, i64 %call60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !67
  br label %merge57, !dbg !67

else56:                                           ; preds = %then49
  br label %merge57, !dbg !67

merge57:                                          ; preds = %else56, %then55
  %ifval62 = phi i64 [ %call61, %then55 ], [ 0, %else56 ], !dbg !67
  %self63 = load i64, ptr %self, align 8, !dbg !67, !tbaa !13
  %call64 = call i64 @Parser.check(i64 %self63, i64 4), !dbg !67
  %cond65 = trunc i64 %call64 to i1, !dbg !67
  br i1 %cond65, label %then66, label %else67, !dbg !67

then66:                                           ; preds = %merge57
  %self69 = load i64, ptr %self, align 8, !dbg !69, !tbaa !13
  %call70 = call i64 @Parser.advance_lexeme(i64 %self69), !dbg !69
  %lit71 = alloca i64, align 8, !dbg !69
  store i64 %call70, ptr %lit71, align 8, !dbg !69
    #dbg_declare(ptr %lit71, !38, !DIExpression(), !70)
  %self72 = load i64, ptr %self, align 8, !dbg !59, !tbaa !13
  %call73 = call i64 @Parser.parse_int_literal(i64 %self72, i64 %call70), !dbg !59
  store i64 %call73, ptr %stride, align 8, !dbg !59, !tbaa !13
  br label %merge68, !dbg !59

else67:                                           ; preds = %merge57
  %self74 = load i64, ptr %self, align 8, !dbg !59, !tbaa !13
  %self75 = load i64, ptr %self, align 8, !dbg !59, !tbaa !13
  %call76 = call i64 @Parser.cur_pos(i64 %self75), !dbg !59
  %call77 = call i64 @Parser.error(i64 %self74, i64 %call76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !59
  br label %merge68, !dbg !59

merge68:                                          ; preds = %else67, %then66
  %ifval78 = phi i64 [ %call73, %then66 ], [ %call77, %else67 ], !dbg !59
  br label %merge51, !dbg !59

while.cond:                                       ; preds = %merge195, %merge170, %merge43
  %self92 = load i64, ptr %self, align 8, !dbg !66, !tbaa !13
  %call93 = call i64 @Parser.at_end(i64 %self92), !dbg !66
  %not.cmp = icmp eq i64 %call93, 0, !dbg !66
  %not = zext i1 %not.cmp to i64, !dbg !66
  %cond94 = trunc i64 %not to i1, !dbg !66
  br i1 %cond94, label %while.body, label %while.end, !dbg !66

while.body:                                       ; preds = %while.cond
  %steps95 = load i64, ptr %steps, align 8, !dbg !66, !tbaa !13
  %ge = icmp sge i64 %steps95, 10000, !dbg !66
  %ge.i64 = zext i1 %ge to i64, !dbg !66
  %cond96 = trunc i64 %ge.i64 to i1, !dbg !66
  br i1 %cond96, label %then97, label %else98, !dbg !66

while.end:                                        ; preds = %then118, %then110, %then97, %while.cond
  %self229 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %call230 = call i64 @Parser.check(i64 %self229, i64 56), !dbg !71
  %cond231 = trunc i64 %call230 to i1, !dbg !71
  br i1 %cond231, label %then232, label %else233, !dbg !71

then97:                                           ; preds = %while.body
  %self100 = load i64, ptr %self, align 8, !dbg !66, !tbaa !13
  %self101 = load i64, ptr %self, align 8, !dbg !66, !tbaa !13
  %call102 = call i64 @Parser.cur_pos(i64 %self101), !dbg !66
  %call103 = call i64 @Parser.error(i64 %self100, i64 %call102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !66
  br label %while.end, !dbg !72

else98:                                           ; preds = %while.body
  br label %merge99, !dbg !72

merge99:                                          ; preds = %else98, %post.break
  %ifval104 = phi i64 [ 0, %post.break ], [ 0, %else98 ], !dbg !72
  %cur = load i64, ptr %steps, align 8, !dbg !73
  %addaug = add i64 %cur, 1, !dbg !73
  store i64 %addaug, ptr %steps, align 8, !dbg !73, !tbaa !13
  %self105 = load i64, ptr %self, align 8, !dbg !73, !tbaa !13
  %call106 = call i64 @Parser.skip_newlines(i64 %self105), !dbg !73
  %self107 = load i64, ptr %self, align 8, !dbg !73, !tbaa !13
  %call108 = call i64 @Parser.check(i64 %self107, i64 56), !dbg !73
  %cond109 = trunc i64 %call108 to i1, !dbg !73
  br i1 %cond109, label %then110, label %else111, !dbg !73

post.break:                                       ; No predecessors!
  br label %merge99, !dbg !72

then110:                                          ; preds = %merge99
  br label %while.end, !dbg !74

else111:                                          ; preds = %merge99
  br label %merge112, !dbg !74

merge112:                                         ; preds = %else111, %post.break113
  %ifval114 = phi i64 [ 0, %post.break113 ], [ 0, %else111 ], !dbg !74
  %self115 = load i64, ptr %self, align 8, !dbg !74, !tbaa !13
  %call116 = call i64 @Parser.is_decl_start(i64 %self115), !dbg !74
  %cond117 = trunc i64 %call116 to i1, !dbg !74
  br i1 %cond117, label %then118, label %else119, !dbg !74

post.break113:                                    ; No predecessors!
  br label %merge112, !dbg !74

then118:                                          ; preds = %merge112
  %self121 = load i64, ptr %self, align 8, !dbg !74, !tbaa !13
  %self122 = load i64, ptr %self, align 8, !dbg !74, !tbaa !13
  %call123 = call i64 @Parser.cur_pos(i64 %self122), !dbg !74
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !74
  %concat124 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !74
  %call125 = call i64 @Parser.error(i64 %self121, i64 %call123, i64 %concat124), !dbg !74
  br label %while.end, !dbg !75

else119:                                          ; preds = %merge112
  br label %merge120, !dbg !75

merge120:                                         ; preds = %else119, %post.break126
  %ifval127 = phi i64 [ 0, %post.break126 ], [ 0, %else119 ], !dbg !75
  %self128 = load i64, ptr %self, align 8, !dbg !76, !tbaa !13
  %call129 = call i64 @Parser.cur_pos(i64 %self128), !dbg !76
  %entry_pos = alloca i64, align 8, !dbg !76
  store i64 %call129, ptr %entry_pos, align 8, !dbg !76
    #dbg_declare(ptr %entry_pos, !42, !DIExpression(), !77)
  %entry_name = alloca i64, align 8, !dbg !78
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %entry_name, align 8, !dbg !78, !tbaa !13
    #dbg_declare(ptr %entry_name, !43, !DIExpression(), !79)
  %self130 = load i64, ptr %self, align 8, !dbg !78, !tbaa !13
  %call131 = call i64 @Parser.check(i64 %self130, i64 3), !dbg !78
  %cond132 = trunc i64 %call131 to i1, !dbg !78
  br i1 %cond132, label %then133, label %else134, !dbg !78

post.break126:                                    ; No predecessors!
  br label %merge120, !dbg !75

then133:                                          ; preds = %merge120
  %self136 = load i64, ptr %self, align 8, !dbg !80, !tbaa !13
  %call137 = call i64 @Parser.advance_lexeme(i64 %self136), !dbg !80
  store i64 %call137, ptr %entry_name, align 8, !dbg !80, !tbaa !13
  br label %merge135, !dbg !80

else134:                                          ; preds = %merge120
  %self138 = load i64, ptr %self, align 8, !dbg !80, !tbaa !13
  %self139 = load i64, ptr %self, align 8, !dbg !80, !tbaa !13
  %call140 = call i64 @Parser.cur_pos(i64 %self139), !dbg !80
  %call141 = call i64 @Parser.error(i64 %self138, i64 %call140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !80
  br label %while.cond142, !dbg !81

merge135:                                         ; preds = %post.cont, %then133
  %ifval174 = phi i64 [ %call137, %then133 ], [ 0, %post.cont ], !dbg !82
  %entry_type = alloca i64, align 8, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %entry_type, align 8, !dbg !83, !tbaa !13
    #dbg_declare(ptr %entry_type, !44, !DIExpression(), !84)
  %self175 = load i64, ptr %self, align 8, !dbg !83, !tbaa !13
  %call176 = call i64 @Parser.expect(i64 %self175, i64 61), !dbg !83
  %self177 = load i64, ptr %self, align 8, !dbg !83, !tbaa !13
  %call178 = call i64 @Parser.check(i64 %self177, i64 3), !dbg !83
  %cond179 = trunc i64 %call178 to i1, !dbg !83
  br i1 %cond179, label %then180, label %else181, !dbg !83

while.cond142:                                    ; preds = %while.body143, %else134
  %self145 = load i64, ptr %self, align 8, !dbg !81, !tbaa !13
  %call146 = call i64 @Parser.at_end(i64 %self145), !dbg !81
  %not.cmp147 = icmp eq i64 %call146, 0, !dbg !81
  %not148 = zext i1 %not.cmp147 to i64, !dbg !81
  %and.l = trunc i64 %not148 to i1, !dbg !81
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !81

while.body143:                                    ; preds = %and.merge155
  %self163 = load i64, ptr %self, align 8, !dbg !81, !tbaa !13
  %call164 = call i64 @Parser.advance(i64 %self163), !dbg !81
  br label %while.cond142, !dbg !81

while.end144:                                     ; preds = %and.merge155
  %self165 = load i64, ptr %self, align 8, !dbg !81, !tbaa !13
  %call166 = call i64 @Parser.check(i64 %self165, i64 2), !dbg !81
  %cond167 = trunc i64 %call166 to i1, !dbg !81
  br i1 %cond167, label %then168, label %else169, !dbg !81

and.rhs:                                          ; preds = %while.cond142
  %self149 = load i64, ptr %self, align 8, !dbg !81, !tbaa !13
  %call150 = call i64 @Parser.check(i64 %self149, i64 2), !dbg !81
  %not.cmp151 = icmp eq i64 %call150, 0, !dbg !81
  %not152 = zext i1 %not.cmp151 to i64, !dbg !81
  %and.r = trunc i64 %not152 to i1, !dbg !81
  br label %and.merge, !dbg !81

and.merge:                                        ; preds = %and.rhs, %while.cond142
  %and = phi i64 [ 0, %while.cond142 ], [ %not152, %and.rhs ], !dbg !81
  %and.l153 = trunc i64 %and to i1, !dbg !81
  br i1 %and.l153, label %and.rhs154, label %and.merge155, !dbg !81

and.rhs154:                                       ; preds = %and.merge
  %self156 = load i64, ptr %self, align 8, !dbg !81, !tbaa !13
  %call157 = call i64 @Parser.check(i64 %self156, i64 56), !dbg !81
  %not.cmp158 = icmp eq i64 %call157, 0, !dbg !81
  %not159 = zext i1 %not.cmp158 to i64, !dbg !81
  %and.r160 = trunc i64 %not159 to i1, !dbg !81
  br label %and.merge155, !dbg !81

and.merge155:                                     ; preds = %and.rhs154, %and.merge
  %and161 = phi i64 [ 0, %and.merge ], [ %not159, %and.rhs154 ], !dbg !81
  %cond162 = trunc i64 %and161 to i1, !dbg !81
  br i1 %cond162, label %while.body143, label %while.end144, !dbg !81

then168:                                          ; preds = %while.end144
  %self171 = load i64, ptr %self, align 8, !dbg !81, !tbaa !13
  %call172 = call i64 @Parser.advance(i64 %self171), !dbg !81
  br label %merge170, !dbg !81

else169:                                          ; preds = %while.end144
  br label %merge170, !dbg !81

merge170:                                         ; preds = %else169, %then168
  %ifval173 = phi i64 [ %call172, %then168 ], [ 0, %else169 ], !dbg !81
  br label %while.cond, !dbg !82

post.cont:                                        ; No predecessors!
  br label %merge135, !dbg !82

then180:                                          ; preds = %merge135
  %self183 = load i64, ptr %self, align 8, !dbg !85, !tbaa !13
  %call184 = call i64 @Parser.advance_lexeme(i64 %self183), !dbg !85
  store i64 %call184, ptr %entry_type, align 8, !dbg !85, !tbaa !13
  br label %merge182, !dbg !85

else181:                                          ; preds = %merge135
  %self185 = load i64, ptr %self, align 8, !dbg !85, !tbaa !13
  %self186 = load i64, ptr %self, align 8, !dbg !85, !tbaa !13
  %call187 = call i64 @Parser.cur_pos(i64 %self186), !dbg !85
  %call188 = call i64 @Parser.error(i64 %self185, i64 %call187, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !85
  br label %merge182, !dbg !85

merge182:                                         ; preds = %else181, %then180
  %ifval189 = phi i64 [ %call184, %then180 ], [ %call188, %else181 ], !dbg !85
  %offset = alloca i64, align 8, !dbg !86
  store i64 0, ptr %offset, align 8, !dbg !86, !tbaa !13
    #dbg_declare(ptr %offset, !45, !DIExpression(), !87)
  %self190 = load i64, ptr %self, align 8, !dbg !86, !tbaa !13
  %call191 = call i64 @Parser.check(i64 %self190, i64 97), !dbg !86
  %cond192 = trunc i64 %call191 to i1, !dbg !86
  br i1 %cond192, label %then193, label %else194, !dbg !86

then193:                                          ; preds = %merge182
  %self196 = load i64, ptr %self, align 8, !dbg !86, !tbaa !13
  %call197 = call i64 @Parser.advance(i64 %self196), !dbg !86
  %self198 = load i64, ptr %self, align 8, !dbg !86, !tbaa !13
  %call199 = call i64 @Parser.check(i64 %self198, i64 4), !dbg !86
  %cond200 = trunc i64 %call199 to i1, !dbg !86
  br i1 %cond200, label %then201, label %else202, !dbg !86

else194:                                          ; preds = %merge182
  %self214 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %self215 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %call216 = call i64 @Parser.cur_pos(i64 %self215), !dbg !71
  %call217 = call i64 @Parser.error(i64 %self214, i64 %call216, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !71
  br label %merge195, !dbg !71

merge195:                                         ; preds = %else194, %merge203
  %ifval218 = phi i64 [ %ifval213, %merge203 ], [ %call217, %else194 ], !dbg !71
  %entries219 = load i64, ptr %entries, align 8, !dbg !71, !tbaa !13
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %entry_name220 = load i64, ptr %entry_name, align 8, !dbg !71, !tbaa !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !71
  store i64 %entry_name220, ptr %field, align 8, !dbg !71
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !71
  store i64 %call129, ptr %field221, align 8, !dbg !71
  %entry_type222 = load i64, ptr %entry_type, align 8, !dbg !71, !tbaa !13
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !71
  store i64 %entry_type222, ptr %field223, align 8, !dbg !71
  %offset224 = load i64, ptr %offset, align 8, !dbg !71, !tbaa !13
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !71
  store i64 %offset224, ptr %field225, align 8, !dbg !71
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !71
  %call226 = call i64 @List.push(i64 %entries219, i64 %struct.i64), !dbg !71
  %self227 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %call228 = call i64 @Parser.expect_newline(i64 %self227), !dbg !71
  br label %while.cond, !dbg !71

then201:                                          ; preds = %then193
  %self204 = load i64, ptr %self, align 8, !dbg !88, !tbaa !13
  %call205 = call i64 @Parser.advance_lexeme(i64 %self204), !dbg !88
  %lit206 = alloca i64, align 8, !dbg !88
  store i64 %call205, ptr %lit206, align 8, !dbg !88
    #dbg_declare(ptr %lit206, !46, !DIExpression(), !89)
  %self207 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %call208 = call i64 @Parser.parse_int_literal(i64 %self207, i64 %call205), !dbg !71
  store i64 %call208, ptr %offset, align 8, !dbg !71, !tbaa !13
  br label %merge203, !dbg !71

else202:                                          ; preds = %then193
  %self209 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %self210 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %call211 = call i64 @Parser.cur_pos(i64 %self210), !dbg !71
  %call212 = call i64 @Parser.error(i64 %self209, i64 %call211, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !71
  br label %merge203, !dbg !71

merge203:                                         ; preds = %else202, %then201
  %ifval213 = phi i64 [ %call208, %then201 ], [ %call212, %else202 ], !dbg !71
  br label %merge195, !dbg !71

then232:                                          ; preds = %while.end
  %self235 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %call236 = call i64 @Parser.advance(i64 %self235), !dbg !71
  br label %merge234, !dbg !71

else233:                                          ; preds = %while.end
  %self237 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %call238 = call i64 @Parser.at_end(i64 %self237), !dbg !71
  %cond239 = trunc i64 %call238 to i1, !dbg !71
  br i1 %cond239, label %then240, label %else241, !dbg !71

merge234:                                         ; preds = %merge242, %then232
  %ifval248 = phi i64 [ %call236, %then232 ], [ %ifval247, %merge242 ], !dbg !71
  %struct249 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %is_pub250 = load i64, ptr %is_pub, align 8, !dbg !90, !tbaa !13
  %field251 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct249, i32 0, i32 0, !dbg !90
  store i64 %is_pub250, ptr %field251, align 8, !dbg !90
  %field252 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct249, i32 0, i32 1, !dbg !90
  store i64 %call, ptr %field252, align 8, !dbg !90
  %name253 = load i64, ptr %name, align 8, !dbg !90, !tbaa !13
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct249, i32 0, i32 2, !dbg !90
  store i64 %name253, ptr %field254, align 8, !dbg !90
  %base255 = load i64, ptr %base, align 8, !dbg !90, !tbaa !13
  %field256 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct249, i32 0, i32 3, !dbg !90
  store i64 %base255, ptr %field256, align 8, !dbg !90
  %stride257 = load i64, ptr %stride, align 8, !dbg !90, !tbaa !13
  %field258 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct249, i32 0, i32 4, !dbg !90
  store i64 %stride257, ptr %field258, align 8, !dbg !90
  %entries259 = load i64, ptr %entries, align 8, !dbg !90, !tbaa !13
  %field260 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct249, i32 0, i32 5, !dbg !90
  store i64 %entries259, ptr %field260, align 8, !dbg !90
  %struct.i64261 = ptrtoint ptr %struct249 to i64, !dbg !90
  ret i64 %struct.i64261, !dbg !90

then240:                                          ; preds = %else233
  %self243 = load i64, ptr %self, align 8, !dbg !71, !tbaa !13
  %concat244 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !71
  %concat245 = call i64 @__vela_string_concat(i64 %concat244, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !71
  %call246 = call i64 @Parser.error(i64 %self243, i64 %call, i64 %concat245), !dbg !71
  br label %merge242, !dbg !71

else241:                                          ; preds = %else233
  br label %merge242, !dbg !71

merge242:                                         ; preds = %else241, %then240
  %ifval247 = phi i64 [ %call246, %then240 ], [ 0, %else241 ], !dbg !71
  br label %merge234, !dbg !71
}

declare i64 @str_eq(i64, i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @List.new()

declare i64 @Parser.at_end(i64)

declare i64 @Parser.is_decl_start(i64)

declare i64 @__vela_string_concat(i64, i64)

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
!13 = !{!14, !14, i64 0}
!14 = !{!"vela_i64", !15, i64 0}
!15 = !{!"omnipotent_char", !16, i64 0}
!16 = !{!"Vela TBAA"}
!17 = !DILocation(line: 10, scope: !2)
!18 = !DILocation(line: 11, column: 9, scope: !2)
!19 = !DILocation(line: 11, scope: !2)
!20 = !DILocation(line: 13, column: 18, scope: !2)
!21 = !DILocation(line: 19, column: 9, scope: !2)
!22 = !DILocation(line: 19, scope: !2)
!23 = !DILocation(line: 23, column: 25, scope: !2)
!24 = !DILocation(line: 32, column: 9, scope: !2)
!25 = !DILocation(line: 32, scope: !2)
!26 = !DILocation(line: 37, column: 22, scope: !2)
!27 = !DILocation(line: 47, column: 9, scope: !2)
!28 = !DILocation(line: 36, column: 17, scope: !2)
!29 = !DILocation(line: 36, scope: !2)
!30 = distinct !DISubprogram(name: "Parser.parse_periph_decl", linkageName: "Parser.parse_periph_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46}
!32 = !DILocalVariable(name: "periph_pos", scope: !30, file: !1, line: 58, type: !7)
!33 = !DILocalVariable(name: "name", scope: !30, file: !1, line: 59, type: !7)
!34 = !DILocalVariable(name: "base", scope: !30, file: !1, line: 67, type: !7)
!35 = !DILocalVariable(name: "lit", scope: !30, file: !1, line: 71, type: !7)
!36 = !DILocalVariable(name: "stride", scope: !30, file: !1, line: 81, type: !7)
!37 = !DILocalVariable(name: "kw", scope: !30, file: !1, line: 86, type: !7)
!38 = !DILocalVariable(name: "lit", scope: !30, file: !1, line: 91, type: !7)
!39 = !DILocalVariable(name: "entries", scope: !30, file: !1, line: 106, type: !7)
!40 = !DILocalVariable(name: "rb", scope: !30, file: !1, line: 107, type: !7)
!41 = !DILocalVariable(name: "steps", scope: !30, file: !1, line: 108, type: !7)
!42 = !DILocalVariable(name: "entry_pos", scope: !30, file: !1, line: 124, type: !7)
!43 = !DILocalVariable(name: "entry_name", scope: !30, file: !1, line: 125, type: !7)
!44 = !DILocalVariable(name: "entry_type", scope: !30, file: !1, line: 138, type: !7)
!45 = !DILocalVariable(name: "offset", scope: !30, file: !1, line: 147, type: !7)
!46 = !DILocalVariable(name: "lit", scope: !30, file: !1, line: 151, type: !7)
!47 = !DILocation(line: 58, column: 9, scope: !30)
!48 = !DILocation(line: 58, scope: !30)
!49 = !DILocation(line: 59, column: 9, scope: !30)
!50 = !DILocation(line: 59, scope: !30)
!51 = !DILocation(line: 61, column: 18, scope: !30)
!52 = !DILocation(line: 67, column: 9, scope: !30)
!53 = !DILocation(line: 67, scope: !30)
!54 = !DILocation(line: 72, column: 22, scope: !30)
!55 = !DILocation(line: 81, column: 9, scope: !30)
!56 = !DILocation(line: 81, scope: !30)
!57 = !DILocation(line: 71, column: 17, scope: !30)
!58 = !DILocation(line: 71, scope: !30)
!59 = !DILocation(line: 92, column: 28, scope: !30)
!60 = !DILocation(line: 106, column: 9, scope: !30)
!61 = !DILocation(line: 106, scope: !30)
!62 = !DILocation(line: 107, column: 9, scope: !30)
!63 = !DILocation(line: 107, scope: !30)
!64 = !DILocation(line: 108, column: 9, scope: !30)
!65 = !DILocation(line: 108, scope: !30)
!66 = !DILocation(line: 109, column: 9, scope: !30)
!67 = !DILocation(line: 86, column: 17, scope: !30)
!68 = !DILocation(line: 86, scope: !30)
!69 = !DILocation(line: 91, column: 21, scope: !30)
!70 = !DILocation(line: 91, scope: !30)
!71 = !DILocation(line: 152, column: 28, scope: !30)
!72 = !DILocation(line: 112, column: 17, scope: !30)
!73 = !DILocation(line: 114, column: 19, scope: !30)
!74 = !DILocation(line: 117, column: 17, scope: !30)
!75 = !DILocation(line: 121, column: 17, scope: !30)
!76 = !DILocation(line: 124, column: 13, scope: !30)
!77 = !DILocation(line: 124, scope: !30)
!78 = !DILocation(line: 125, column: 13, scope: !30)
!79 = !DILocation(line: 125, scope: !30)
!80 = !DILocation(line: 127, column: 28, scope: !30)
!81 = !DILocation(line: 130, column: 17, scope: !30)
!82 = !DILocation(line: 134, column: 17, scope: !30)
!83 = !DILocation(line: 138, column: 13, scope: !30)
!84 = !DILocation(line: 138, scope: !30)
!85 = !DILocation(line: 141, column: 28, scope: !30)
!86 = !DILocation(line: 147, column: 13, scope: !30)
!87 = !DILocation(line: 147, scope: !30)
!88 = !DILocation(line: 151, column: 21, scope: !30)
!89 = !DILocation(line: 151, scope: !30)
!90 = !DILocation(line: 170, column: 9, scope: !30)
