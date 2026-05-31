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

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

define i64 @Parser.parse_impl_decl(i64 %0) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !19, !tbaa !20
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 37), !dbg !19
  %impl_pos = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %impl_pos, align 8, !dbg !19
    #dbg_declare(ptr %impl_pos, !6, !DIExpression(), !24)
  %self2 = load i64, ptr %self, align 8, !dbg !25, !tbaa !20
  %call3 = call i64 @Parser.parse_type_params(i64 %self2), !dbg !25
  %type_params = alloca i64, align 8, !dbg !25
  store i64 %call3, ptr %type_params, align 8, !dbg !25
    #dbg_declare(ptr %type_params, !8, !DIExpression(), !26)
  %first_name = alloca i64, align 8, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %first_name, align 8, !dbg !27, !tbaa !20
    #dbg_declare(ptr %first_name, !9, !DIExpression(), !28)
  %self4 = load i64, ptr %self, align 8, !dbg !27, !tbaa !20
  %call5 = call i64 @Parser.check(i64 %self4, i64 3), !dbg !27
  %cond = trunc i64 %call5 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !29, !tbaa !20
  %call7 = call i64 @Parser.advance_lexeme(i64 %self6), !dbg !29
  store i64 %call7, ptr %first_name, align 8, !dbg !29, !tbaa !20
  br label %merge, !dbg !29

else:                                             ; preds = %entry
  %self8 = load i64, ptr %self, align 8, !dbg !29, !tbaa !20
  %self9 = load i64, ptr %self, align 8, !dbg !29, !tbaa !20
  %call10 = call i64 @Parser.cur_pos(i64 %self9), !dbg !29
  %call11 = call i64 @Parser.error(i64 %self8, i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !29
  br label %merge, !dbg !29

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call11, %else ], !dbg !29
  %trait_name = alloca i64, align 8, !dbg !30
  %etag = call i64 @Option.None(), !dbg !30
  store i64 %etag, ptr %trait_name, align 8, !dbg !30, !tbaa !20
    #dbg_declare(ptr %trait_name, !10, !DIExpression(), !31)
  %type_name = alloca i64, align 8, !dbg !32
  %first_name12 = load i64, ptr %first_name, align 8, !dbg !32, !tbaa !20
  store i64 %first_name12, ptr %type_name, align 8, !dbg !32, !tbaa !20
    #dbg_declare(ptr %type_name, !11, !DIExpression(), !33)
  %self13 = load i64, ptr %self, align 8, !dbg !32, !tbaa !20
  %call14 = call i64 @Parser.skip_type_args(i64 %self13), !dbg !32
  %self15 = load i64, ptr %self, align 8, !dbg !32, !tbaa !20
  %call16 = call i64 @Parser.check(i64 %self15, i64 23), !dbg !32
  %cond17 = trunc i64 %call16 to i1, !dbg !32
  br i1 %cond17, label %then18, label %else19, !dbg !32

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !32, !tbaa !20
  %call22 = call i64 @Parser.advance(i64 %self21), !dbg !32
  %tag = call i64 @Option.Some(), !dbg !34
  %first_name23 = load i64, ptr %first_name, align 8, !dbg !34, !tbaa !20
  %shl = shl i64 %first_name23, 8, !dbg !34
  %enum = or i64 %shl, %tag, !dbg !34
  store i64 %enum, ptr %trait_name, align 8, !dbg !34, !tbaa !20
  %self24 = load i64, ptr %self, align 8, !dbg !34, !tbaa !20
  %call25 = call i64 @Parser.check(i64 %self24, i64 3), !dbg !34
  %cond26 = trunc i64 %call25 to i1, !dbg !34
  br i1 %cond26, label %then27, label %else28, !dbg !34

else19:                                           ; preds = %merge
  br label %merge20, !dbg !35

merge20:                                          ; preds = %else19, %merge29
  %ifval39 = phi i64 [ %call38, %merge29 ], [ 0, %else19 ], !dbg !35
  %where_clauses = alloca i64, align 8, !dbg !36
  %call40 = call i64 @List.new(), !dbg !36
  store i64 %call40, ptr %where_clauses, align 8, !dbg !36, !tbaa !20
    #dbg_declare(ptr %where_clauses, !12, !DIExpression(), !37)
  %self41 = load i64, ptr %self, align 8, !dbg !36, !tbaa !20
  %call42 = call i64 @Parser.check(i64 %self41, i64 46), !dbg !36
  %cond43 = trunc i64 %call42 to i1, !dbg !36
  br i1 %cond43, label %then44, label %else45, !dbg !36

then27:                                           ; preds = %then18
  %self30 = load i64, ptr %self, align 8, !dbg !38, !tbaa !20
  %call31 = call i64 @Parser.advance_lexeme(i64 %self30), !dbg !38
  store i64 %call31, ptr %type_name, align 8, !dbg !38, !tbaa !20
  br label %merge29, !dbg !38

else28:                                           ; preds = %then18
  %self32 = load i64, ptr %self, align 8, !dbg !38, !tbaa !20
  %self33 = load i64, ptr %self, align 8, !dbg !38, !tbaa !20
  %call34 = call i64 @Parser.cur_pos(i64 %self33), !dbg !38
  %call35 = call i64 @Parser.error(i64 %self32, i64 %call34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !35, !tbaa !20
  br label %merge29, !dbg !35

merge29:                                          ; preds = %else28, %then27
  %ifval36 = phi i64 [ %call31, %then27 ], [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), %else28 ], !dbg !35
  %self37 = load i64, ptr %self, align 8, !dbg !35, !tbaa !20
  %call38 = call i64 @Parser.skip_type_args(i64 %self37), !dbg !35
  br label %merge20, !dbg !35

then44:                                           ; preds = %merge20
  %self47 = load i64, ptr %self, align 8, !dbg !39, !tbaa !20
  %call48 = call i64 @Parser.parse_where_clauses(i64 %self47), !dbg !39
  store i64 %call48, ptr %where_clauses, align 8, !dbg !39, !tbaa !20
  br label %merge46, !dbg !39

else45:                                           ; preds = %merge20
  br label %merge46, !dbg !39

merge46:                                          ; preds = %else45, %then44
  %ifval49 = phi i64 [ %call48, %then44 ], [ 0, %else45 ], !dbg !39
  %self50 = load i64, ptr %self, align 8, !dbg !39, !tbaa !20
  %call51 = call i64 @Parser.skip_newlines(i64 %self50), !dbg !39
  %self52 = load i64, ptr %self, align 8, !dbg !39, !tbaa !20
  %call53 = call i64 @Parser.expect(i64 %self52, i64 55), !dbg !39
  %self54 = load i64, ptr %self, align 8, !dbg !39, !tbaa !20
  %call55 = call i64 @Parser.skip_newlines(i64 %self54), !dbg !39
  %methods = alloca i64, align 8, !dbg !40
  %call56 = call i64 @List.new(), !dbg !40
  store i64 %call56, ptr %methods, align 8, !dbg !40, !tbaa !20
    #dbg_declare(ptr %methods, !13, !DIExpression(), !41)
  %rb = alloca i64, align 8, !dbg !42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !42
    #dbg_declare(ptr %rb, !14, !DIExpression(), !43)
  %steps = alloca i64, align 8, !dbg !44
  store i64 0, ptr %steps, align 8, !dbg !44, !tbaa !20
    #dbg_declare(ptr %steps, !15, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %merge221, %merge46
  %self57 = load i64, ptr %self, align 8, !dbg !46, !tbaa !20
  %call58 = call i64 @Parser.at_end(i64 %self57), !dbg !46
  %not.cmp = icmp eq i64 %call58, 0, !dbg !46
  %not = zext i1 %not.cmp to i64, !dbg !46
  %cond59 = trunc i64 %not to i1, !dbg !46
  br i1 %cond59, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %steps60 = load i64, ptr %steps, align 8, !dbg !46, !tbaa !20
  %ge = icmp sge i64 %steps60, 4096, !dbg !46
  %ge.i64 = zext i1 %ge to i64, !dbg !46
  %cond61 = trunc i64 %ge.i64 to i1, !dbg !46
  br i1 %cond61, label %then62, label %else63, !dbg !46

while.end:                                        ; preds = %then103, %then75, %then62, %while.cond
  %self238 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call239 = call i64 @Parser.check(i64 %self238, i64 56), !dbg !47
  %cond240 = trunc i64 %call239 to i1, !dbg !47
  br i1 %cond240, label %then241, label %else242, !dbg !47

then62:                                           ; preds = %while.body
  %self65 = load i64, ptr %self, align 8, !dbg !46, !tbaa !20
  %self66 = load i64, ptr %self, align 8, !dbg !46, !tbaa !20
  %call67 = call i64 @Parser.cur_pos(i64 %self66), !dbg !46
  %call68 = call i64 @Parser.error(i64 %self65, i64 %call67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !46
  br label %while.end, !dbg !48

else63:                                           ; preds = %while.body
  br label %merge64, !dbg !48

merge64:                                          ; preds = %else63, %post.break
  %ifval69 = phi i64 [ 0, %post.break ], [ 0, %else63 ], !dbg !48
  %cur = load i64, ptr %steps, align 8, !dbg !49
  %addaug = add i64 %cur, 1, !dbg !49
  store i64 %addaug, ptr %steps, align 8, !dbg !49, !tbaa !20
  %self70 = load i64, ptr %self, align 8, !dbg !49, !tbaa !20
  %call71 = call i64 @Parser.skip_newlines(i64 %self70), !dbg !49
  %self72 = load i64, ptr %self, align 8, !dbg !49, !tbaa !20
  %call73 = call i64 @Parser.check(i64 %self72, i64 56), !dbg !49
  %cond74 = trunc i64 %call73 to i1, !dbg !49
  br i1 %cond74, label %then75, label %else76, !dbg !49

post.break:                                       ; No predecessors!
  br label %merge64, !dbg !48

then75:                                           ; preds = %merge64
  br label %while.end, !dbg !50

else76:                                           ; preds = %merge64
  br label %merge77, !dbg !50

merge77:                                          ; preds = %else76, %post.break78
  %ifval79 = phi i64 [ 0, %post.break78 ], [ 0, %else76 ], !dbg !50
  %self80 = load i64, ptr %self, align 8, !dbg !50, !tbaa !20
  %call81 = call i64 @Parser.is_decl_start(i64 %self80), !dbg !50
  %and.l = trunc i64 %call81 to i1, !dbg !50
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !50

post.break78:                                     ; No predecessors!
  br label %merge77, !dbg !50

and.rhs:                                          ; preds = %merge77
  %self82 = load i64, ptr %self, align 8, !dbg !50, !tbaa !20
  %call83 = call i64 @Parser.check(i64 %self82, i64 10), !dbg !50
  %not.cmp84 = icmp eq i64 %call83, 0, !dbg !50
  %not85 = zext i1 %not.cmp84 to i64, !dbg !50
  %and.r = trunc i64 %not85 to i1, !dbg !50
  br label %and.merge, !dbg !50

and.merge:                                        ; preds = %and.rhs, %merge77
  %and = phi i64 [ 0, %merge77 ], [ %not85, %and.rhs ], !dbg !50
  %and.l86 = trunc i64 %and to i1, !dbg !50
  br i1 %and.l86, label %and.rhs87, label %and.merge88, !dbg !50

and.rhs87:                                        ; preds = %and.merge
  %self89 = load i64, ptr %self, align 8, !dbg !50, !tbaa !20
  %call90 = call i64 @Parser.check(i64 %self89, i64 18), !dbg !50
  %and.l91 = trunc i64 %call90 to i1, !dbg !50
  br i1 %and.l91, label %and.rhs92, label %and.merge93, !dbg !50

and.merge88:                                      ; preds = %and.merge93, %and.merge
  %and101 = phi i64 [ 0, %and.merge ], [ %not99, %and.merge93 ], !dbg !50
  %cond102 = trunc i64 %and101 to i1, !dbg !50
  br i1 %cond102, label %then103, label %else104, !dbg !50

and.rhs92:                                        ; preds = %and.rhs87
  %self94 = load i64, ptr %self, align 8, !dbg !50, !tbaa !20
  %call95 = call i64 @Parser.peek_kind(i64 %self94), !dbg !50
  %eq = icmp eq i64 %call95, 10, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %and.r96 = trunc i64 %eq.i64 to i1, !dbg !50
  br label %and.merge93, !dbg !50

and.merge93:                                      ; preds = %and.rhs92, %and.rhs87
  %and97 = phi i64 [ 0, %and.rhs87 ], [ %eq.i64, %and.rhs92 ], !dbg !50
  %not.cmp98 = icmp eq i64 %and97, 0, !dbg !50
  %not99 = zext i1 %not.cmp98 to i64, !dbg !50
  %and.r100 = trunc i64 %not99 to i1, !dbg !50
  br label %and.merge88, !dbg !50

then103:                                          ; preds = %and.merge88
  %self106 = load i64, ptr %self, align 8, !dbg !50, !tbaa !20
  %self107 = load i64, ptr %self, align 8, !dbg !50, !tbaa !20
  %call108 = call i64 @Parser.cur_pos(i64 %self107), !dbg !50
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !50
  %concat109 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !50
  %call110 = call i64 @Parser.error(i64 %self106, i64 %call108, i64 %concat109), !dbg !50
  br label %while.end, !dbg !51

else104:                                          ; preds = %and.merge88
  br label %merge105, !dbg !51

merge105:                                         ; preds = %else104, %post.break111
  %ifval112 = phi i64 [ 0, %post.break111 ], [ 0, %else104 ], !dbg !51
  %self113 = load i64, ptr %self, align 8, !dbg !52, !tbaa !20
  %s.ptr = inttoptr i64 %self113 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !52
  %pos = load i64, ptr %field, align 8, !dbg !52
  %before = alloca i64, align 8, !dbg !52
  store i64 %pos, ptr %before, align 8, !dbg !52
    #dbg_declare(ptr %before, !16, !DIExpression(), !53)
  %is_pub = alloca i64, align 8, !dbg !54
  store i64 0, ptr %is_pub, align 8, !dbg !54, !tbaa !20
    #dbg_declare(ptr %is_pub, !17, !DIExpression(), !55)
  %self114 = load i64, ptr %self, align 8, !dbg !54, !tbaa !20
  %call115 = call i64 @Parser.check(i64 %self114, i64 18), !dbg !54
  %cond116 = trunc i64 %call115 to i1, !dbg !54
  br i1 %cond116, label %then117, label %else118, !dbg !54

post.break111:                                    ; No predecessors!
  br label %merge105, !dbg !51

then117:                                          ; preds = %merge105
  store i64 1, ptr %is_pub, align 8, !dbg !56, !tbaa !20
  %self120 = load i64, ptr %self, align 8, !dbg !56, !tbaa !20
  %call121 = call i64 @Parser.advance(i64 %self120), !dbg !56
  br label %merge119, !dbg !56

else118:                                          ; preds = %merge105
  br label %merge119, !dbg !56

merge119:                                         ; preds = %else118, %then117
  %ifval122 = phi i64 [ %call121, %then117 ], [ 0, %else118 ], !dbg !56
  %self123 = load i64, ptr %self, align 8, !dbg !56, !tbaa !20
  %call124 = call i64 @Parser.check(i64 %self123, i64 10), !dbg !56
  %cond125 = trunc i64 %call124 to i1, !dbg !56
  br i1 %cond125, label %then126, label %else127, !dbg !56

then126:                                          ; preds = %merge119
  %methods129 = load i64, ptr %methods, align 8, !dbg !56, !tbaa !20
  %self130 = load i64, ptr %self, align 8, !dbg !56, !tbaa !20
  %is_pub131 = load i64, ptr %is_pub, align 8, !dbg !56, !tbaa !20
  %etag132 = call i64 @Option.None(), !dbg !56
  %call133 = call i64 @Parser.parse_fn_decl(i64 %self130, i64 %is_pub131, i64 %etag132), !dbg !56
  %call134 = call i64 @List.push(i64 %methods129, i64 %call133), !dbg !56
  br label %merge128, !dbg !56

else127:                                          ; preds = %merge119
  %self135 = load i64, ptr %self, align 8, !dbg !56, !tbaa !20
  %call136 = call i64 @Parser.is_effect_ident(i64 %self135), !dbg !56
  %and.l137 = trunc i64 %call136 to i1, !dbg !56
  br i1 %and.l137, label %and.rhs138, label %and.merge139, !dbg !56

merge128:                                         ; preds = %merge149, %then126
  %ifval211 = phi i64 [ %call134, %then126 ], [ %ifval210, %merge149 ], !dbg !47
  %self212 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %s.ptr213 = inttoptr i64 %self212 to ptr, !dbg !47
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr213, i32 0, i32 1, !dbg !47
  %pos215 = load i64, ptr %field214, align 8, !dbg !47
  %eq216 = icmp eq i64 %pos215, %pos, !dbg !47
  %eq.i64217 = zext i1 %eq216 to i64, !dbg !47
  %cond218 = trunc i64 %eq.i64217 to i1, !dbg !47
  br i1 %cond218, label %then219, label %else220, !dbg !47

and.rhs138:                                       ; preds = %else127
  %self140 = load i64, ptr %self, align 8, !dbg !56, !tbaa !20
  %call141 = call i64 @Parser.peek_kind(i64 %self140), !dbg !56
  %eq142 = icmp eq i64 %call141, 10, !dbg !56
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !56
  %and.r144 = trunc i64 %eq.i64143 to i1, !dbg !56
  br label %and.merge139, !dbg !56

and.merge139:                                     ; preds = %and.rhs138, %else127
  %and145 = phi i64 [ 0, %else127 ], [ %eq.i64143, %and.rhs138 ], !dbg !56
  %cond146 = trunc i64 %and145 to i1, !dbg !56
  br i1 %cond146, label %then147, label %else148, !dbg !56

then147:                                          ; preds = %and.merge139
  %self150 = load i64, ptr %self, align 8, !dbg !57, !tbaa !20
  %call151 = call i64 @Parser.advance_lexeme(i64 %self150), !dbg !57
  %eff_name = alloca i64, align 8, !dbg !57
  store i64 %call151, ptr %eff_name, align 8, !dbg !57
    #dbg_declare(ptr %eff_name, !18, !DIExpression(), !58)
  %methods152 = load i64, ptr %methods, align 8, !dbg !57, !tbaa !20
  %self153 = load i64, ptr %self, align 8, !dbg !57, !tbaa !20
  %is_pub154 = load i64, ptr %is_pub, align 8, !dbg !57, !tbaa !20
  %tag155 = call i64 @Option.Some(), !dbg !57
  %shl156 = shl i64 %call151, 8, !dbg !57
  %enum157 = or i64 %shl156, %tag155, !dbg !57
  %call158 = call i64 @Parser.parse_fn_decl(i64 %self153, i64 %is_pub154, i64 %enum157), !dbg !57
  %call159 = call i64 @List.push(i64 %methods152, i64 %call158), !dbg !57
  br label %merge149, !dbg !57

else148:                                          ; preds = %and.merge139
  %self160 = load i64, ptr %self, align 8, !dbg !57, !tbaa !20
  %self161 = load i64, ptr %self, align 8, !dbg !57, !tbaa !20
  %call162 = call i64 @Parser.cur_pos(i64 %self161), !dbg !57
  %call163 = call i64 @Parser.error(i64 %self160, i64 %call162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !57
  br label %while.cond164, !dbg !47

merge149:                                         ; preds = %merge206, %then147
  %ifval210 = phi i64 [ %call159, %then147 ], [ %ifval209, %merge206 ], !dbg !47
  br label %merge128, !dbg !47

while.cond164:                                    ; preds = %while.body165, %else148
  %self167 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call168 = call i64 @Parser.at_end(i64 %self167), !dbg !47
  %not.cmp169 = icmp eq i64 %call168, 0, !dbg !47
  %not170 = zext i1 %not.cmp169 to i64, !dbg !47
  %and.l171 = trunc i64 %not170 to i1, !dbg !47
  br i1 %and.l171, label %and.rhs172, label %and.merge173, !dbg !47

while.body165:                                    ; preds = %and.merge191
  %self199 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call200 = call i64 @Parser.advance(i64 %self199), !dbg !47
  br label %while.cond164, !dbg !47

while.end166:                                     ; preds = %and.merge191
  %self201 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call202 = call i64 @Parser.check(i64 %self201, i64 2), !dbg !47
  %cond203 = trunc i64 %call202 to i1, !dbg !47
  br i1 %cond203, label %then204, label %else205, !dbg !47

and.rhs172:                                       ; preds = %while.cond164
  %self174 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call175 = call i64 @Parser.check(i64 %self174, i64 2), !dbg !47
  %not.cmp176 = icmp eq i64 %call175, 0, !dbg !47
  %not177 = zext i1 %not.cmp176 to i64, !dbg !47
  %and.r178 = trunc i64 %not177 to i1, !dbg !47
  br label %and.merge173, !dbg !47

and.merge173:                                     ; preds = %and.rhs172, %while.cond164
  %and179 = phi i64 [ 0, %while.cond164 ], [ %not177, %and.rhs172 ], !dbg !47
  %and.l180 = trunc i64 %and179 to i1, !dbg !47
  br i1 %and.l180, label %and.rhs181, label %and.merge182, !dbg !47

and.rhs181:                                       ; preds = %and.merge173
  %self183 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call184 = call i64 @Parser.check(i64 %self183, i64 56), !dbg !47
  %not.cmp185 = icmp eq i64 %call184, 0, !dbg !47
  %not186 = zext i1 %not.cmp185 to i64, !dbg !47
  %and.r187 = trunc i64 %not186 to i1, !dbg !47
  br label %and.merge182, !dbg !47

and.merge182:                                     ; preds = %and.rhs181, %and.merge173
  %and188 = phi i64 [ 0, %and.merge173 ], [ %not186, %and.rhs181 ], !dbg !47
  %and.l189 = trunc i64 %and188 to i1, !dbg !47
  br i1 %and.l189, label %and.rhs190, label %and.merge191, !dbg !47

and.rhs190:                                       ; preds = %and.merge182
  %self192 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call193 = call i64 @Parser.is_decl_start(i64 %self192), !dbg !47
  %not.cmp194 = icmp eq i64 %call193, 0, !dbg !47
  %not195 = zext i1 %not.cmp194 to i64, !dbg !47
  %and.r196 = trunc i64 %not195 to i1, !dbg !47
  br label %and.merge191, !dbg !47

and.merge191:                                     ; preds = %and.rhs190, %and.merge182
  %and197 = phi i64 [ 0, %and.merge182 ], [ %not195, %and.rhs190 ], !dbg !47
  %cond198 = trunc i64 %and197 to i1, !dbg !47
  br i1 %cond198, label %while.body165, label %while.end166, !dbg !47

then204:                                          ; preds = %while.end166
  %self207 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call208 = call i64 @Parser.advance(i64 %self207), !dbg !47
  br label %merge206, !dbg !47

else205:                                          ; preds = %while.end166
  br label %merge206, !dbg !47

merge206:                                         ; preds = %else205, %then204
  %ifval209 = phi i64 [ %call208, %then204 ], [ 0, %else205 ], !dbg !47
  br label %merge149, !dbg !47

then219:                                          ; preds = %merge128
  %self222 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %self223 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call224 = call i64 @Parser.cur_pos(i64 %self223), !dbg !47
  %call225 = call i64 @Parser.error(i64 %self222, i64 %call224, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !47
  %self226 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call227 = call i64 @Parser.at_end(i64 %self226), !dbg !47
  %not.cmp228 = icmp eq i64 %call227, 0, !dbg !47
  %not229 = zext i1 %not.cmp228 to i64, !dbg !47
  %cond230 = trunc i64 %not229 to i1, !dbg !47
  br i1 %cond230, label %then231, label %else232, !dbg !47

else220:                                          ; preds = %merge128
  br label %merge221, !dbg !47

merge221:                                         ; preds = %else220, %merge233
  %ifval237 = phi i64 [ %ifval236, %merge233 ], [ 0, %else220 ], !dbg !47
  br label %while.cond, !dbg !47

then231:                                          ; preds = %then219
  %self234 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call235 = call i64 @Parser.advance(i64 %self234), !dbg !47
  br label %merge233, !dbg !47

else232:                                          ; preds = %then219
  br label %merge233, !dbg !47

merge233:                                         ; preds = %else232, %then231
  %ifval236 = phi i64 [ %call235, %then231 ], [ 0, %else232 ], !dbg !47
  br label %merge221, !dbg !47

then241:                                          ; preds = %while.end
  %self244 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call245 = call i64 @Parser.advance(i64 %self244), !dbg !47
  br label %merge243, !dbg !47

else242:                                          ; preds = %while.end
  %self246 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %call247 = call i64 @Parser.at_end(i64 %self246), !dbg !47
  %cond248 = trunc i64 %call247 to i1, !dbg !47
  br i1 %cond248, label %then249, label %else250, !dbg !47

merge243:                                         ; preds = %merge251, %then241
  %ifval257 = phi i64 [ %call245, %then241 ], [ %ifval256, %merge251 ], !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %field258 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %call, ptr %field258, align 8, !dbg !59
  %trait_name259 = load i64, ptr %trait_name, align 8, !dbg !59, !tbaa !20
  %field260 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %trait_name259, ptr %field260, align 8, !dbg !59
  %type_name261 = load i64, ptr %type_name, align 8, !dbg !59, !tbaa !20
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %type_name261, ptr %field262, align 8, !dbg !59
  %field263 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 %call3, ptr %field263, align 8, !dbg !59
  %where_clauses264 = load i64, ptr %where_clauses, align 8, !dbg !59, !tbaa !20
  %field265 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 %where_clauses264, ptr %field265, align 8, !dbg !59
  %methods266 = load i64, ptr %methods, align 8, !dbg !59, !tbaa !20
  %field267 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !59
  store i64 %methods266, ptr %field267, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  ret i64 %struct.i64, !dbg !59

then249:                                          ; preds = %else242
  %self252 = load i64, ptr %self, align 8, !dbg !47, !tbaa !20
  %concat253 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !47
  %concat254 = call i64 @__vela_string_concat(i64 %concat253, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !47
  %call255 = call i64 @Parser.error(i64 %self252, i64 %call, i64 %concat254), !dbg !47
  br label %merge251, !dbg !47

else250:                                          ; preds = %else242
  br label %merge251, !dbg !47

merge251:                                         ; preds = %else250, %then249
  %ifval256 = phi i64 [ %call255, %then249 ], [ 0, %else250 ], !dbg !47
  br label %merge243, !dbg !47
}

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Parser.parse_type_params(i64)

declare i64 @Parser.check(i64, i64)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @Option.None()

declare i64 @Parser.skip_type_args(i64)

declare i64 @Parser.advance(i64)

declare i64 @Option.Some()

declare i64 @List.new()

declare i64 @Parser.parse_where_clauses(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @Parser.at_end(i64)

declare i64 @Parser.is_decl_start(i64)

declare i64 @Parser.peek_kind(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @Parser.parse_fn_decl(i64, i64, i64)

declare i64 @Parser.is_effect_ident(i64)

declare noalias ptr @malloc(i32)

define i64 @Parser.parse_trait_decl(i64 %0, i64 %1) !dbg !60 {
entry:
  %self = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %self, align 8, !dbg !59
  %is_pub = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %is_pub, align 8, !dbg !59
  %self1 = load i64, ptr %self, align 8, !dbg !72, !tbaa !20
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 43), !dbg !72
  %trait_pos = alloca i64, align 8, !dbg !72
  store i64 %call, ptr %trait_pos, align 8, !dbg !72
    #dbg_declare(ptr %trait_pos, !62, !DIExpression(), !73)
  %name = alloca i64, align 8, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !74, !tbaa !20
    #dbg_declare(ptr %name, !63, !DIExpression(), !75)
  %self2 = load i64, ptr %self, align 8, !dbg !74, !tbaa !20
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !74
  %cond = trunc i64 %call3 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !76, !tbaa !20
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !76
  store i64 %call5, ptr %name, align 8, !dbg !76, !tbaa !20
  br label %merge, !dbg !76

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !76, !tbaa !20
  %self7 = load i64, ptr %self, align 8, !dbg !76, !tbaa !20
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !76
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !76
  br label %merge, !dbg !76

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !76
  %self10 = load i64, ptr %self, align 8, !dbg !77, !tbaa !20
  %call11 = call i64 @Parser.parse_type_params(i64 %self10), !dbg !77
  %type_params = alloca i64, align 8, !dbg !77
  store i64 %call11, ptr %type_params, align 8, !dbg !77
    #dbg_declare(ptr %type_params, !64, !DIExpression(), !78)
  %where_clauses = alloca i64, align 8, !dbg !79
  %call12 = call i64 @List.new(), !dbg !79
  store i64 %call12, ptr %where_clauses, align 8, !dbg !79, !tbaa !20
    #dbg_declare(ptr %where_clauses, !65, !DIExpression(), !80)
  %self13 = load i64, ptr %self, align 8, !dbg !79, !tbaa !20
  %call14 = call i64 @Parser.check(i64 %self13, i64 46), !dbg !79
  %cond15 = trunc i64 %call14 to i1, !dbg !79
  br i1 %cond15, label %then16, label %else17, !dbg !79

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !81, !tbaa !20
  %call20 = call i64 @Parser.parse_where_clauses(i64 %self19), !dbg !81
  store i64 %call20, ptr %where_clauses, align 8, !dbg !81, !tbaa !20
  br label %merge18, !dbg !81

else17:                                           ; preds = %merge
  br label %merge18, !dbg !81

merge18:                                          ; preds = %else17, %then16
  %ifval21 = phi i64 [ %call20, %then16 ], [ 0, %else17 ], !dbg !81
  %self22 = load i64, ptr %self, align 8, !dbg !81, !tbaa !20
  %call23 = call i64 @Parser.skip_newlines(i64 %self22), !dbg !81
  %self24 = load i64, ptr %self, align 8, !dbg !81, !tbaa !20
  %call25 = call i64 @Parser.expect(i64 %self24, i64 55), !dbg !81
  %self26 = load i64, ptr %self, align 8, !dbg !81, !tbaa !20
  %call27 = call i64 @Parser.skip_newlines(i64 %self26), !dbg !81
  %methods = alloca i64, align 8, !dbg !82
  %call28 = call i64 @List.new(), !dbg !82
  store i64 %call28, ptr %methods, align 8, !dbg !82, !tbaa !20
    #dbg_declare(ptr %methods, !66, !DIExpression(), !83)
  %rb = alloca i64, align 8, !dbg !84
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !84
    #dbg_declare(ptr %rb, !67, !DIExpression(), !85)
  %steps = alloca i64, align 8, !dbg !86
  store i64 0, ptr %steps, align 8, !dbg !86, !tbaa !20
    #dbg_declare(ptr %steps, !68, !DIExpression(), !87)
  br label %while.cond, !dbg !88

while.cond:                                       ; preds = %merge189, %merge18
  %self29 = load i64, ptr %self, align 8, !dbg !88, !tbaa !20
  %call30 = call i64 @Parser.at_end(i64 %self29), !dbg !88
  %not.cmp = icmp eq i64 %call30, 0, !dbg !88
  %not = zext i1 %not.cmp to i64, !dbg !88
  %cond31 = trunc i64 %not to i1, !dbg !88
  br i1 %cond31, label %while.body, label %while.end, !dbg !88

while.body:                                       ; preds = %while.cond
  %steps32 = load i64, ptr %steps, align 8, !dbg !88, !tbaa !20
  %ge = icmp sge i64 %steps32, 4096, !dbg !88
  %ge.i64 = zext i1 %ge to i64, !dbg !88
  %cond33 = trunc i64 %ge.i64 to i1, !dbg !88
  br i1 %cond33, label %then34, label %else35, !dbg !88

while.end:                                        ; preds = %then75, %then47, %then34, %while.cond
  %self206 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call207 = call i64 @Parser.check(i64 %self206, i64 56), !dbg !89
  %cond208 = trunc i64 %call207 to i1, !dbg !89
  br i1 %cond208, label %then209, label %else210, !dbg !89

then34:                                           ; preds = %while.body
  %self37 = load i64, ptr %self, align 8, !dbg !88, !tbaa !20
  %self38 = load i64, ptr %self, align 8, !dbg !88, !tbaa !20
  %call39 = call i64 @Parser.cur_pos(i64 %self38), !dbg !88
  %call40 = call i64 @Parser.error(i64 %self37, i64 %call39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !88
  br label %while.end, !dbg !90

else35:                                           ; preds = %while.body
  br label %merge36, !dbg !90

merge36:                                          ; preds = %else35, %post.break
  %ifval41 = phi i64 [ 0, %post.break ], [ 0, %else35 ], !dbg !90
  %cur = load i64, ptr %steps, align 8, !dbg !91
  %addaug = add i64 %cur, 1, !dbg !91
  store i64 %addaug, ptr %steps, align 8, !dbg !91, !tbaa !20
  %self42 = load i64, ptr %self, align 8, !dbg !91, !tbaa !20
  %call43 = call i64 @Parser.skip_newlines(i64 %self42), !dbg !91
  %self44 = load i64, ptr %self, align 8, !dbg !91, !tbaa !20
  %call45 = call i64 @Parser.check(i64 %self44, i64 56), !dbg !91
  %cond46 = trunc i64 %call45 to i1, !dbg !91
  br i1 %cond46, label %then47, label %else48, !dbg !91

post.break:                                       ; No predecessors!
  br label %merge36, !dbg !90

then47:                                           ; preds = %merge36
  br label %while.end, !dbg !92

else48:                                           ; preds = %merge36
  br label %merge49, !dbg !92

merge49:                                          ; preds = %else48, %post.break50
  %ifval51 = phi i64 [ 0, %post.break50 ], [ 0, %else48 ], !dbg !92
  %self52 = load i64, ptr %self, align 8, !dbg !92, !tbaa !20
  %call53 = call i64 @Parser.is_decl_start(i64 %self52), !dbg !92
  %and.l = trunc i64 %call53 to i1, !dbg !92
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !92

post.break50:                                     ; No predecessors!
  br label %merge49, !dbg !92

and.rhs:                                          ; preds = %merge49
  %self54 = load i64, ptr %self, align 8, !dbg !92, !tbaa !20
  %call55 = call i64 @Parser.check(i64 %self54, i64 10), !dbg !92
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !92
  %not57 = zext i1 %not.cmp56 to i64, !dbg !92
  %and.r = trunc i64 %not57 to i1, !dbg !92
  br label %and.merge, !dbg !92

and.merge:                                        ; preds = %and.rhs, %merge49
  %and = phi i64 [ 0, %merge49 ], [ %not57, %and.rhs ], !dbg !92
  %and.l58 = trunc i64 %and to i1, !dbg !92
  br i1 %and.l58, label %and.rhs59, label %and.merge60, !dbg !92

and.rhs59:                                        ; preds = %and.merge
  %self61 = load i64, ptr %self, align 8, !dbg !92, !tbaa !20
  %call62 = call i64 @Parser.check(i64 %self61, i64 18), !dbg !92
  %and.l63 = trunc i64 %call62 to i1, !dbg !92
  br i1 %and.l63, label %and.rhs64, label %and.merge65, !dbg !92

and.merge60:                                      ; preds = %and.merge65, %and.merge
  %and73 = phi i64 [ 0, %and.merge ], [ %not71, %and.merge65 ], !dbg !92
  %cond74 = trunc i64 %and73 to i1, !dbg !92
  br i1 %cond74, label %then75, label %else76, !dbg !92

and.rhs64:                                        ; preds = %and.rhs59
  %self66 = load i64, ptr %self, align 8, !dbg !92, !tbaa !20
  %call67 = call i64 @Parser.peek_kind(i64 %self66), !dbg !92
  %eq = icmp eq i64 %call67, 10, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %and.r68 = trunc i64 %eq.i64 to i1, !dbg !92
  br label %and.merge65, !dbg !92

and.merge65:                                      ; preds = %and.rhs64, %and.rhs59
  %and69 = phi i64 [ 0, %and.rhs59 ], [ %eq.i64, %and.rhs64 ], !dbg !92
  %not.cmp70 = icmp eq i64 %and69, 0, !dbg !92
  %not71 = zext i1 %not.cmp70 to i64, !dbg !92
  %and.r72 = trunc i64 %not71 to i1, !dbg !92
  br label %and.merge60, !dbg !92

then75:                                           ; preds = %and.merge60
  %self78 = load i64, ptr %self, align 8, !dbg !92, !tbaa !20
  %self79 = load i64, ptr %self, align 8, !dbg !92, !tbaa !20
  %call80 = call i64 @Parser.cur_pos(i64 %self79), !dbg !92
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !92
  %concat81 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !92
  %call82 = call i64 @Parser.error(i64 %self78, i64 %call80, i64 %concat81), !dbg !92
  br label %while.end, !dbg !93

else76:                                           ; preds = %and.merge60
  br label %merge77, !dbg !93

merge77:                                          ; preds = %else76, %post.break83
  %ifval84 = phi i64 [ 0, %post.break83 ], [ 0, %else76 ], !dbg !93
  %self85 = load i64, ptr %self, align 8, !dbg !94, !tbaa !20
  %s.ptr = inttoptr i64 %self85 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !94
  %pos = load i64, ptr %field, align 8, !dbg !94
  %before = alloca i64, align 8, !dbg !94
  store i64 %pos, ptr %before, align 8, !dbg !94
    #dbg_declare(ptr %before, !69, !DIExpression(), !95)
  %method_pub = alloca i64, align 8, !dbg !96
  store i64 0, ptr %method_pub, align 8, !dbg !96, !tbaa !20
    #dbg_declare(ptr %method_pub, !70, !DIExpression(), !97)
  %self86 = load i64, ptr %self, align 8, !dbg !96, !tbaa !20
  %call87 = call i64 @Parser.check(i64 %self86, i64 18), !dbg !96
  %cond88 = trunc i64 %call87 to i1, !dbg !96
  br i1 %cond88, label %then89, label %else90, !dbg !96

post.break83:                                     ; No predecessors!
  br label %merge77, !dbg !93

then89:                                           ; preds = %merge77
  store i64 1, ptr %method_pub, align 8, !dbg !98, !tbaa !20
  %self92 = load i64, ptr %self, align 8, !dbg !98, !tbaa !20
  %call93 = call i64 @Parser.advance(i64 %self92), !dbg !98
  br label %merge91, !dbg !98

else90:                                           ; preds = %merge77
  br label %merge91, !dbg !98

merge91:                                          ; preds = %else90, %then89
  %ifval94 = phi i64 [ %call93, %then89 ], [ 0, %else90 ], !dbg !98
  %self95 = load i64, ptr %self, align 8, !dbg !98, !tbaa !20
  %call96 = call i64 @Parser.check(i64 %self95, i64 10), !dbg !98
  %cond97 = trunc i64 %call96 to i1, !dbg !98
  br i1 %cond97, label %then98, label %else99, !dbg !98

then98:                                           ; preds = %merge91
  %methods101 = load i64, ptr %methods, align 8, !dbg !98, !tbaa !20
  %self102 = load i64, ptr %self, align 8, !dbg !98, !tbaa !20
  %method_pub103 = load i64, ptr %method_pub, align 8, !dbg !98, !tbaa !20
  %etag = call i64 @Option.None(), !dbg !98
  %call104 = call i64 @Parser.parse_fn_decl(i64 %self102, i64 %method_pub103, i64 %etag), !dbg !98
  %call105 = call i64 @List.push(i64 %methods101, i64 %call104), !dbg !98
  br label %merge100, !dbg !98

else99:                                           ; preds = %merge91
  %self106 = load i64, ptr %self, align 8, !dbg !98, !tbaa !20
  %call107 = call i64 @Parser.is_effect_ident(i64 %self106), !dbg !98
  %and.l108 = trunc i64 %call107 to i1, !dbg !98
  br i1 %and.l108, label %and.rhs109, label %and.merge110, !dbg !98

merge100:                                         ; preds = %merge120, %then98
  %ifval179 = phi i64 [ %call105, %then98 ], [ %ifval178, %merge120 ], !dbg !89
  %self180 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %s.ptr181 = inttoptr i64 %self180 to ptr, !dbg !89
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr181, i32 0, i32 1, !dbg !89
  %pos183 = load i64, ptr %field182, align 8, !dbg !89
  %eq184 = icmp eq i64 %pos183, %pos, !dbg !89
  %eq.i64185 = zext i1 %eq184 to i64, !dbg !89
  %cond186 = trunc i64 %eq.i64185 to i1, !dbg !89
  br i1 %cond186, label %then187, label %else188, !dbg !89

and.rhs109:                                       ; preds = %else99
  %self111 = load i64, ptr %self, align 8, !dbg !98, !tbaa !20
  %call112 = call i64 @Parser.peek_kind(i64 %self111), !dbg !98
  %eq113 = icmp eq i64 %call112, 10, !dbg !98
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !98
  %and.r115 = trunc i64 %eq.i64114 to i1, !dbg !98
  br label %and.merge110, !dbg !98

and.merge110:                                     ; preds = %and.rhs109, %else99
  %and116 = phi i64 [ 0, %else99 ], [ %eq.i64114, %and.rhs109 ], !dbg !98
  %cond117 = trunc i64 %and116 to i1, !dbg !98
  br i1 %cond117, label %then118, label %else119, !dbg !98

then118:                                          ; preds = %and.merge110
  %self121 = load i64, ptr %self, align 8, !dbg !99, !tbaa !20
  %call122 = call i64 @Parser.advance_lexeme(i64 %self121), !dbg !99
  %eff_name = alloca i64, align 8, !dbg !99
  store i64 %call122, ptr %eff_name, align 8, !dbg !99
    #dbg_declare(ptr %eff_name, !71, !DIExpression(), !100)
  %methods123 = load i64, ptr %methods, align 8, !dbg !99, !tbaa !20
  %self124 = load i64, ptr %self, align 8, !dbg !99, !tbaa !20
  %method_pub125 = load i64, ptr %method_pub, align 8, !dbg !99, !tbaa !20
  %tag = call i64 @Option.Some(), !dbg !99
  %shl = shl i64 %call122, 8, !dbg !99
  %enum = or i64 %shl, %tag, !dbg !99
  %call126 = call i64 @Parser.parse_fn_decl(i64 %self124, i64 %method_pub125, i64 %enum), !dbg !99
  %call127 = call i64 @List.push(i64 %methods123, i64 %call126), !dbg !99
  br label %merge120, !dbg !99

else119:                                          ; preds = %and.merge110
  %self128 = load i64, ptr %self, align 8, !dbg !99, !tbaa !20
  %self129 = load i64, ptr %self, align 8, !dbg !99, !tbaa !20
  %call130 = call i64 @Parser.cur_pos(i64 %self129), !dbg !99
  %call131 = call i64 @Parser.error(i64 %self128, i64 %call130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !99
  br label %while.cond132, !dbg !89

merge120:                                         ; preds = %merge174, %then118
  %ifval178 = phi i64 [ %call127, %then118 ], [ %ifval177, %merge174 ], !dbg !89
  br label %merge100, !dbg !89

while.cond132:                                    ; preds = %while.body133, %else119
  %self135 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call136 = call i64 @Parser.at_end(i64 %self135), !dbg !89
  %not.cmp137 = icmp eq i64 %call136, 0, !dbg !89
  %not138 = zext i1 %not.cmp137 to i64, !dbg !89
  %and.l139 = trunc i64 %not138 to i1, !dbg !89
  br i1 %and.l139, label %and.rhs140, label %and.merge141, !dbg !89

while.body133:                                    ; preds = %and.merge159
  %self167 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call168 = call i64 @Parser.advance(i64 %self167), !dbg !89
  br label %while.cond132, !dbg !89

while.end134:                                     ; preds = %and.merge159
  %self169 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call170 = call i64 @Parser.check(i64 %self169, i64 2), !dbg !89
  %cond171 = trunc i64 %call170 to i1, !dbg !89
  br i1 %cond171, label %then172, label %else173, !dbg !89

and.rhs140:                                       ; preds = %while.cond132
  %self142 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call143 = call i64 @Parser.check(i64 %self142, i64 2), !dbg !89
  %not.cmp144 = icmp eq i64 %call143, 0, !dbg !89
  %not145 = zext i1 %not.cmp144 to i64, !dbg !89
  %and.r146 = trunc i64 %not145 to i1, !dbg !89
  br label %and.merge141, !dbg !89

and.merge141:                                     ; preds = %and.rhs140, %while.cond132
  %and147 = phi i64 [ 0, %while.cond132 ], [ %not145, %and.rhs140 ], !dbg !89
  %and.l148 = trunc i64 %and147 to i1, !dbg !89
  br i1 %and.l148, label %and.rhs149, label %and.merge150, !dbg !89

and.rhs149:                                       ; preds = %and.merge141
  %self151 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call152 = call i64 @Parser.check(i64 %self151, i64 56), !dbg !89
  %not.cmp153 = icmp eq i64 %call152, 0, !dbg !89
  %not154 = zext i1 %not.cmp153 to i64, !dbg !89
  %and.r155 = trunc i64 %not154 to i1, !dbg !89
  br label %and.merge150, !dbg !89

and.merge150:                                     ; preds = %and.rhs149, %and.merge141
  %and156 = phi i64 [ 0, %and.merge141 ], [ %not154, %and.rhs149 ], !dbg !89
  %and.l157 = trunc i64 %and156 to i1, !dbg !89
  br i1 %and.l157, label %and.rhs158, label %and.merge159, !dbg !89

and.rhs158:                                       ; preds = %and.merge150
  %self160 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call161 = call i64 @Parser.is_decl_start(i64 %self160), !dbg !89
  %not.cmp162 = icmp eq i64 %call161, 0, !dbg !89
  %not163 = zext i1 %not.cmp162 to i64, !dbg !89
  %and.r164 = trunc i64 %not163 to i1, !dbg !89
  br label %and.merge159, !dbg !89

and.merge159:                                     ; preds = %and.rhs158, %and.merge150
  %and165 = phi i64 [ 0, %and.merge150 ], [ %not163, %and.rhs158 ], !dbg !89
  %cond166 = trunc i64 %and165 to i1, !dbg !89
  br i1 %cond166, label %while.body133, label %while.end134, !dbg !89

then172:                                          ; preds = %while.end134
  %self175 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call176 = call i64 @Parser.advance(i64 %self175), !dbg !89
  br label %merge174, !dbg !89

else173:                                          ; preds = %while.end134
  br label %merge174, !dbg !89

merge174:                                         ; preds = %else173, %then172
  %ifval177 = phi i64 [ %call176, %then172 ], [ 0, %else173 ], !dbg !89
  br label %merge120, !dbg !89

then187:                                          ; preds = %merge100
  %self190 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %self191 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call192 = call i64 @Parser.cur_pos(i64 %self191), !dbg !89
  %call193 = call i64 @Parser.error(i64 %self190, i64 %call192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !89
  %self194 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call195 = call i64 @Parser.at_end(i64 %self194), !dbg !89
  %not.cmp196 = icmp eq i64 %call195, 0, !dbg !89
  %not197 = zext i1 %not.cmp196 to i64, !dbg !89
  %cond198 = trunc i64 %not197 to i1, !dbg !89
  br i1 %cond198, label %then199, label %else200, !dbg !89

else188:                                          ; preds = %merge100
  br label %merge189, !dbg !89

merge189:                                         ; preds = %else188, %merge201
  %ifval205 = phi i64 [ %ifval204, %merge201 ], [ 0, %else188 ], !dbg !89
  br label %while.cond, !dbg !89

then199:                                          ; preds = %then187
  %self202 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call203 = call i64 @Parser.advance(i64 %self202), !dbg !89
  br label %merge201, !dbg !89

else200:                                          ; preds = %then187
  br label %merge201, !dbg !89

merge201:                                         ; preds = %else200, %then199
  %ifval204 = phi i64 [ %call203, %then199 ], [ 0, %else200 ], !dbg !89
  br label %merge189, !dbg !89

then209:                                          ; preds = %while.end
  %self212 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call213 = call i64 @Parser.advance(i64 %self212), !dbg !89
  br label %merge211, !dbg !89

else210:                                          ; preds = %while.end
  %self214 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %call215 = call i64 @Parser.at_end(i64 %self214), !dbg !89
  %cond216 = trunc i64 %call215 to i1, !dbg !89
  br i1 %cond216, label %then217, label %else218, !dbg !89

merge211:                                         ; preds = %merge219, %then209
  %ifval225 = phi i64 [ %call213, %then209 ], [ %ifval224, %merge219 ], !dbg !89
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %is_pub226 = load i64, ptr %is_pub, align 8, !dbg !101, !tbaa !20
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !101
  store i64 %is_pub226, ptr %field227, align 8, !dbg !101
  %field228 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !101
  store i64 %call, ptr %field228, align 8, !dbg !101
  %name229 = load i64, ptr %name, align 8, !dbg !101, !tbaa !20
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !101
  store i64 %name229, ptr %field230, align 8, !dbg !101
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !101
  store i64 %call11, ptr %field231, align 8, !dbg !101
  %methods232 = load i64, ptr %methods, align 8, !dbg !101, !tbaa !20
  %field233 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !101
  store i64 %methods232, ptr %field233, align 8, !dbg !101
  %where_clauses234 = load i64, ptr %where_clauses, align 8, !dbg !101, !tbaa !20
  %field235 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !101
  store i64 %where_clauses234, ptr %field235, align 8, !dbg !101
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !101
  ret i64 %struct.i64, !dbg !101

then217:                                          ; preds = %else210
  %self220 = load i64, ptr %self, align 8, !dbg !89, !tbaa !20
  %concat221 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !89
  %concat222 = call i64 @__vela_string_concat(i64 %concat221, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !89
  %call223 = call i64 @Parser.error(i64 %self220, i64 %call, i64 %concat222), !dbg !89
  br label %merge219, !dbg !89

else218:                                          ; preds = %else210
  br label %merge219, !dbg !89

merge219:                                         ; preds = %else218, %then217
  %ifval224 = phi i64 [ %call223, %then217 ], [ 0, %else218 ], !dbg !89
  br label %merge211, !dbg !89
}

define i64 @Parser.parse_use_decl(i64 %0) !dbg !102 {
entry:
  %self = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %self, align 8, !dbg !101
  %self1 = load i64, ptr %self, align 8, !dbg !109, !tbaa !20
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 29), !dbg !109
  %use_pos = alloca i64, align 8, !dbg !109
  store i64 %call, ptr %use_pos, align 8, !dbg !109
    #dbg_declare(ptr %use_pos, !104, !DIExpression(), !110)
  %path = alloca i64, align 8, !dbg !111
  %call2 = call i64 @List.new(), !dbg !111
  store i64 %call2, ptr %path, align 8, !dbg !111, !tbaa !20
    #dbg_declare(ptr %path, !105, !DIExpression(), !112)
  %names = alloca i64, align 8, !dbg !113
  %call3 = call i64 @List.new(), !dbg !113
  store i64 %call3, ptr %names, align 8, !dbg !113, !tbaa !20
    #dbg_declare(ptr %names, !106, !DIExpression(), !114)
  %self4 = load i64, ptr %self, align 8, !dbg !113, !tbaa !20
  %call5 = call i64 @Parser.check(i64 %self4, i64 3), !dbg !113
  %cond = trunc i64 %call5 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  %path6 = load i64, ptr %path, align 8, !dbg !113, !tbaa !20
  %self7 = load i64, ptr %self, align 8, !dbg !113, !tbaa !20
  %call8 = call i64 @Parser.advance_lexeme(i64 %self7), !dbg !113
  %call9 = call i64 @List.push(i64 %path6, i64 %call8), !dbg !113
  %path_steps = alloca i64, align 8, !dbg !115
  store i64 0, ptr %path_steps, align 8, !dbg !115, !tbaa !20
    #dbg_declare(ptr %path_steps, !107, !DIExpression(), !116)
  br label %while.cond, !dbg !117

else:                                             ; preds = %entry
  %self30 = load i64, ptr %self, align 8, !dbg !118, !tbaa !20
  %self31 = load i64, ptr %self, align 8, !dbg !118, !tbaa !20
  %call32 = call i64 @Parser.cur_pos(i64 %self31), !dbg !118
  %call33 = call i64 @Parser.error(i64 %self30, i64 %call32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !118
  br label %merge, !dbg !118

merge:                                            ; preds = %else, %while.end
  %ifval34 = phi i64 [ 0, %while.end ], [ %call33, %else ], !dbg !118
  %self35 = load i64, ptr %self, align 8, !dbg !118, !tbaa !20
  %call36 = call i64 @Parser.check(i64 %self35, i64 55), !dbg !118
  %cond37 = trunc i64 %call36 to i1, !dbg !118
  br i1 %cond37, label %then38, label %else39, !dbg !118

while.cond:                                       ; preds = %merge21, %then
  %self10 = load i64, ptr %self, align 8, !dbg !117, !tbaa !20
  %call11 = call i64 @Parser.check(i64 %self10, i64 60), !dbg !117
  %and.l = trunc i64 %call11 to i1, !dbg !117
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !117

while.body:                                       ; preds = %and.merge
  %self14 = load i64, ptr %self, align 8, !dbg !117, !tbaa !20
  %call15 = call i64 @Parser.advance(i64 %self14), !dbg !117
  %self16 = load i64, ptr %self, align 8, !dbg !117, !tbaa !20
  %call17 = call i64 @Parser.check(i64 %self16, i64 3), !dbg !117
  %cond18 = trunc i64 %call17 to i1, !dbg !117
  br i1 %cond18, label %then19, label %else20, !dbg !117

while.end:                                        ; preds = %else20, %and.merge
  br label %merge, !dbg !118

and.rhs:                                          ; preds = %while.cond
  %path_steps12 = load i64, ptr %path_steps, align 8, !dbg !117, !tbaa !20
  %lt = icmp slt i64 %path_steps12, 256, !dbg !117
  %lt.i64 = zext i1 %lt to i64, !dbg !117
  %and.r = trunc i64 %lt.i64 to i1, !dbg !117
  br label %and.merge, !dbg !117

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %lt.i64, %and.rhs ], !dbg !117
  %cond13 = trunc i64 %and to i1, !dbg !117
  br i1 %cond13, label %while.body, label %while.end, !dbg !117

then19:                                           ; preds = %while.body
  %path22 = load i64, ptr %path, align 8, !dbg !117, !tbaa !20
  %self23 = load i64, ptr %self, align 8, !dbg !117, !tbaa !20
  %call24 = call i64 @Parser.advance_lexeme(i64 %self23), !dbg !117
  %call25 = call i64 @List.push(i64 %path22, i64 %call24), !dbg !117
  br label %merge21, !dbg !117

else20:                                           ; preds = %while.body
  %self26 = load i64, ptr %self, align 8, !dbg !117, !tbaa !20
  %self27 = load i64, ptr %self, align 8, !dbg !117, !tbaa !20
  %call28 = call i64 @Parser.cur_pos(i64 %self27), !dbg !117
  %call29 = call i64 @Parser.error(i64 %self26, i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !117
  br label %while.end, !dbg !119

merge21:                                          ; preds = %post.break, %then19
  %ifval = phi i64 [ %call25, %then19 ], [ 0, %post.break ], !dbg !119
  %cur = load i64, ptr %path_steps, align 8, !dbg !118
  %addaug = add i64 %cur, 1, !dbg !118
  store i64 %addaug, ptr %path_steps, align 8, !dbg !118, !tbaa !20
  br label %while.cond, !dbg !118

post.break:                                       ; No predecessors!
  br label %merge21, !dbg !119

then38:                                           ; preds = %merge
  %self41 = load i64, ptr %self, align 8, !dbg !118, !tbaa !20
  %call42 = call i64 @Parser.advance(i64 %self41), !dbg !118
  %self43 = load i64, ptr %self, align 8, !dbg !118, !tbaa !20
  %call44 = call i64 @Parser.skip_newlines(i64 %self43), !dbg !118
  %steps = alloca i64, align 8, !dbg !120
  store i64 0, ptr %steps, align 8, !dbg !120, !tbaa !20
    #dbg_declare(ptr %steps, !108, !DIExpression(), !121)
  br label %while.cond45, !dbg !122

else39:                                           ; preds = %merge
  br label %merge40, !dbg !123

merge40:                                          ; preds = %else39, %while.end47
  %ifval157 = phi i64 [ %call156, %while.end47 ], [ 0, %else39 ], !dbg !123
  %self158 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call159 = call i64 @Parser.expect_newline(i64 %self158), !dbg !123
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !124
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !124
  store i64 %call, ptr %field, align 8, !dbg !124
  %path160 = load i64, ptr %path, align 8, !dbg !124, !tbaa !20
  %field161 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !124
  store i64 %path160, ptr %field161, align 8, !dbg !124
  %names162 = load i64, ptr %names, align 8, !dbg !124, !tbaa !20
  %field163 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !124
  store i64 %names162, ptr %field163, align 8, !dbg !124
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !124
  ret i64 %struct.i64, !dbg !124

while.cond45:                                     ; preds = %merge97, %then38
  %self48 = load i64, ptr %self, align 8, !dbg !122, !tbaa !20
  %call49 = call i64 @Parser.check(i64 %self48, i64 56), !dbg !122
  %not.cmp = icmp eq i64 %call49, 0, !dbg !122
  %not = zext i1 %not.cmp to i64, !dbg !122
  %and.l50 = trunc i64 %not to i1, !dbg !122
  br i1 %and.l50, label %and.rhs51, label %and.merge52, !dbg !122

while.body46:                                     ; preds = %and.merge52
  %steps60 = load i64, ptr %steps, align 8, !dbg !122, !tbaa !20
  %ge = icmp sge i64 %steps60, 512, !dbg !122
  %ge.i64 = zext i1 %ge to i64, !dbg !122
  %cond61 = trunc i64 %ge.i64 to i1, !dbg !122
  br i1 %cond61, label %then62, label %else63, !dbg !122

while.end47:                                      ; preds = %then86, %then62, %and.merge52
  %self155 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call156 = call i64 @Parser.expect(i64 %self155, i64 56), !dbg !123
  br label %merge40, !dbg !123

and.rhs51:                                        ; preds = %while.cond45
  %self53 = load i64, ptr %self, align 8, !dbg !122, !tbaa !20
  %call54 = call i64 @Parser.at_end(i64 %self53), !dbg !122
  %not.cmp55 = icmp eq i64 %call54, 0, !dbg !122
  %not56 = zext i1 %not.cmp55 to i64, !dbg !122
  %and.r57 = trunc i64 %not56 to i1, !dbg !122
  br label %and.merge52, !dbg !122

and.merge52:                                      ; preds = %and.rhs51, %while.cond45
  %and58 = phi i64 [ 0, %while.cond45 ], [ %not56, %and.rhs51 ], !dbg !122
  %cond59 = trunc i64 %and58 to i1, !dbg !122
  br i1 %cond59, label %while.body46, label %while.end47, !dbg !122

then62:                                           ; preds = %while.body46
  %self65 = load i64, ptr %self, align 8, !dbg !122, !tbaa !20
  %self66 = load i64, ptr %self, align 8, !dbg !122, !tbaa !20
  %call67 = call i64 @Parser.cur_pos(i64 %self66), !dbg !122
  %call68 = call i64 @Parser.error(i64 %self65, i64 %call67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !122
  br label %while.end47, !dbg !125

else63:                                           ; preds = %while.body46
  br label %merge64, !dbg !125

merge64:                                          ; preds = %else63, %post.break69
  %ifval70 = phi i64 [ 0, %post.break69 ], [ 0, %else63 ], !dbg !125
  %cur71 = load i64, ptr %steps, align 8, !dbg !126
  %addaug72 = add i64 %cur71, 1, !dbg !126
  store i64 %addaug72, ptr %steps, align 8, !dbg !126, !tbaa !20
  %names73 = load i64, ptr %names, align 8, !dbg !126, !tbaa !20
  %call74 = call i64 @List.len(i64 %names73), !dbg !126
  %gt = icmp sgt i64 %call74, 0, !dbg !126
  %gt.i64 = zext i1 %gt to i64, !dbg !126
  %cond75 = trunc i64 %gt.i64 to i1, !dbg !126
  br i1 %cond75, label %then76, label %else77, !dbg !126

post.break69:                                     ; No predecessors!
  br label %merge64, !dbg !125

then76:                                           ; preds = %merge64
  %self79 = load i64, ptr %self, align 8, !dbg !126, !tbaa !20
  %call80 = call i64 @Parser.expect(i64 %self79, i64 59), !dbg !126
  %self81 = load i64, ptr %self, align 8, !dbg !126, !tbaa !20
  %call82 = call i64 @Parser.skip_newlines(i64 %self81), !dbg !126
  %self83 = load i64, ptr %self, align 8, !dbg !126, !tbaa !20
  %call84 = call i64 @Parser.check(i64 %self83, i64 56), !dbg !126
  %cond85 = trunc i64 %call84 to i1, !dbg !126
  br i1 %cond85, label %then86, label %else87, !dbg !126

else77:                                           ; preds = %merge64
  br label %merge78, !dbg !127

merge78:                                          ; preds = %else77, %merge88
  %ifval91 = phi i64 [ %ifval90, %merge88 ], [ 0, %else77 ], !dbg !127
  %self92 = load i64, ptr %self, align 8, !dbg !127, !tbaa !20
  %call93 = call i64 @Parser.check(i64 %self92, i64 3), !dbg !127
  %cond94 = trunc i64 %call93 to i1, !dbg !127
  br i1 %cond94, label %then95, label %else96, !dbg !127

then86:                                           ; preds = %then76
  br label %while.end47, !dbg !127

else87:                                           ; preds = %then76
  br label %merge88, !dbg !127

merge88:                                          ; preds = %else87, %post.break89
  %ifval90 = phi i64 [ 0, %post.break89 ], [ 0, %else87 ], !dbg !127
  br label %merge78, !dbg !127

post.break89:                                     ; No predecessors!
  br label %merge88, !dbg !127

then95:                                           ; preds = %merge78
  %names98 = load i64, ptr %names, align 8, !dbg !127, !tbaa !20
  %self99 = load i64, ptr %self, align 8, !dbg !127, !tbaa !20
  %call100 = call i64 @Parser.advance_lexeme(i64 %self99), !dbg !127
  %call101 = call i64 @List.push(i64 %names98, i64 %call100), !dbg !127
  br label %merge97, !dbg !127

else96:                                           ; preds = %merge78
  %self102 = load i64, ptr %self, align 8, !dbg !127, !tbaa !20
  %self103 = load i64, ptr %self, align 8, !dbg !127, !tbaa !20
  %call104 = call i64 @Parser.cur_pos(i64 %self103), !dbg !127
  %call105 = call i64 @Parser.error(i64 %self102, i64 %call104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !127
  br label %while.cond106, !dbg !123

merge97:                                          ; preds = %merge148, %then95
  %ifval152 = phi i64 [ %call101, %then95 ], [ %ifval151, %merge148 ], !dbg !123
  %self153 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call154 = call i64 @Parser.skip_newlines(i64 %self153), !dbg !123
  br label %while.cond45, !dbg !123

while.cond106:                                    ; preds = %while.body107, %else96
  %self109 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call110 = call i64 @Parser.at_end(i64 %self109), !dbg !123
  %not.cmp111 = icmp eq i64 %call110, 0, !dbg !123
  %not112 = zext i1 %not.cmp111 to i64, !dbg !123
  %and.l113 = trunc i64 %not112 to i1, !dbg !123
  br i1 %and.l113, label %and.rhs114, label %and.merge115, !dbg !123

while.body107:                                    ; preds = %and.merge133
  %self141 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call142 = call i64 @Parser.advance(i64 %self141), !dbg !123
  br label %while.cond106, !dbg !123

while.end108:                                     ; preds = %and.merge133
  %self143 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call144 = call i64 @Parser.check(i64 %self143, i64 2), !dbg !123
  %cond145 = trunc i64 %call144 to i1, !dbg !123
  br i1 %cond145, label %then146, label %else147, !dbg !123

and.rhs114:                                       ; preds = %while.cond106
  %self116 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call117 = call i64 @Parser.check(i64 %self116, i64 59), !dbg !123
  %not.cmp118 = icmp eq i64 %call117, 0, !dbg !123
  %not119 = zext i1 %not.cmp118 to i64, !dbg !123
  %and.r120 = trunc i64 %not119 to i1, !dbg !123
  br label %and.merge115, !dbg !123

and.merge115:                                     ; preds = %and.rhs114, %while.cond106
  %and121 = phi i64 [ 0, %while.cond106 ], [ %not119, %and.rhs114 ], !dbg !123
  %and.l122 = trunc i64 %and121 to i1, !dbg !123
  br i1 %and.l122, label %and.rhs123, label %and.merge124, !dbg !123

and.rhs123:                                       ; preds = %and.merge115
  %self125 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call126 = call i64 @Parser.check(i64 %self125, i64 56), !dbg !123
  %not.cmp127 = icmp eq i64 %call126, 0, !dbg !123
  %not128 = zext i1 %not.cmp127 to i64, !dbg !123
  %and.r129 = trunc i64 %not128 to i1, !dbg !123
  br label %and.merge124, !dbg !123

and.merge124:                                     ; preds = %and.rhs123, %and.merge115
  %and130 = phi i64 [ 0, %and.merge115 ], [ %not128, %and.rhs123 ], !dbg !123
  %and.l131 = trunc i64 %and130 to i1, !dbg !123
  br i1 %and.l131, label %and.rhs132, label %and.merge133, !dbg !123

and.rhs132:                                       ; preds = %and.merge124
  %self134 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call135 = call i64 @Parser.check(i64 %self134, i64 2), !dbg !123
  %not.cmp136 = icmp eq i64 %call135, 0, !dbg !123
  %not137 = zext i1 %not.cmp136 to i64, !dbg !123
  %and.r138 = trunc i64 %not137 to i1, !dbg !123
  br label %and.merge133, !dbg !123

and.merge133:                                     ; preds = %and.rhs132, %and.merge124
  %and139 = phi i64 [ 0, %and.merge124 ], [ %not137, %and.rhs132 ], !dbg !123
  %cond140 = trunc i64 %and139 to i1, !dbg !123
  br i1 %cond140, label %while.body107, label %while.end108, !dbg !123

then146:                                          ; preds = %while.end108
  %self149 = load i64, ptr %self, align 8, !dbg !123, !tbaa !20
  %call150 = call i64 @Parser.advance(i64 %self149), !dbg !123
  br label %merge148, !dbg !123

else147:                                          ; preds = %while.end108
  br label %merge148, !dbg !123

merge148:                                         ; preds = %else147, %then146
  %ifval151 = phi i64 [ %call150, %then146 ], [ 0, %else147 ], !dbg !123
  br label %merge97, !dbg !123
}

declare i64 @List.len(i64)

declare i64 @Parser.expect_newline(i64)

define i64 @Parser.parse_test_decl(i64 %0) !dbg !128 {
entry:
  %self = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %self, align 8, !dbg !124
  %self1 = load i64, ptr %self, align 8, !dbg !133, !tbaa !20
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 42), !dbg !133
  %test_pos = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %test_pos, align 8, !dbg !133
    #dbg_declare(ptr %test_pos, !130, !DIExpression(), !134)
  %description = alloca i64, align 8, !dbg !135
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !135, !tbaa !20
    #dbg_declare(ptr %description, !131, !DIExpression(), !136)
  %self2 = load i64, ptr %self, align 8, !dbg !135, !tbaa !20
  %call3 = call i64 @Parser.check(i64 %self2, i64 6), !dbg !135
  %or.l = trunc i64 %call3 to i1, !dbg !135
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !135

or.rhs:                                           ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !135, !tbaa !20
  %call5 = call i64 @Parser.check(i64 %self4, i64 7), !dbg !135
  br label %or.merge, !dbg !135

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call5, %or.rhs ], !dbg !135
  %or.l6 = trunc i64 %or to i1, !dbg !135
  br i1 %or.l6, label %or.merge8, label %or.rhs7, !dbg !135

or.rhs7:                                          ; preds = %or.merge
  %self9 = load i64, ptr %self, align 8, !dbg !135, !tbaa !20
  %call10 = call i64 @Parser.check(i64 %self9, i64 8), !dbg !135
  br label %or.merge8, !dbg !135

or.merge8:                                        ; preds = %or.rhs7, %or.merge
  %or11 = phi i64 [ 1, %or.merge ], [ %call10, %or.rhs7 ], !dbg !135
  %or.l12 = trunc i64 %or11 to i1, !dbg !135
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !135

or.rhs13:                                         ; preds = %or.merge8
  %self15 = load i64, ptr %self, align 8, !dbg !135, !tbaa !20
  %call16 = call i64 @Parser.check(i64 %self15, i64 9), !dbg !135
  br label %or.merge14, !dbg !135

or.merge14:                                       ; preds = %or.rhs13, %or.merge8
  %or17 = phi i64 [ 1, %or.merge8 ], [ %call16, %or.rhs13 ], !dbg !135
  %cond = trunc i64 %or17 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

then:                                             ; preds = %or.merge14
  %self18 = load i64, ptr %self, align 8, !dbg !137, !tbaa !20
  %call19 = call i64 @Parser.advance_lexeme(i64 %self18), !dbg !137
  store i64 %call19, ptr %description, align 8, !dbg !137, !tbaa !20
  br label %merge, !dbg !137

else:                                             ; preds = %or.merge14
  %self20 = load i64, ptr %self, align 8, !dbg !137, !tbaa !20
  %self21 = load i64, ptr %self, align 8, !dbg !137, !tbaa !20
  %call22 = call i64 @Parser.cur_pos(i64 %self21), !dbg !137
  %call23 = call i64 @Parser.error(i64 %self20, i64 %call22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !137
  br label %merge, !dbg !137

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call19, %then ], [ %call23, %else ], !dbg !137
  %self24 = load i64, ptr %self, align 8, !dbg !137, !tbaa !20
  %call25 = call i64 @Parser.skip_newlines(i64 %self24), !dbg !137
  %body = alloca i64, align 8, !dbg !138
  %self26 = load i64, ptr %self, align 8, !dbg !138, !tbaa !20
  %call27 = call i64 @Parser.empty_block(i64 %self26, i64 %call), !dbg !138
  store i64 %call27, ptr %body, align 8, !dbg !138, !tbaa !20
    #dbg_declare(ptr %body, !132, !DIExpression(), !139)
  %self28 = load i64, ptr %self, align 8, !dbg !138, !tbaa !20
  %call29 = call i64 @Parser.check(i64 %self28, i64 55), !dbg !138
  %cond30 = trunc i64 %call29 to i1, !dbg !138
  br i1 %cond30, label %then31, label %else32, !dbg !138

then31:                                           ; preds = %merge
  %self34 = load i64, ptr %self, align 8, !dbg !140, !tbaa !20
  %call35 = call i64 @Parser.parse_block(i64 %self34), !dbg !140
  store i64 %call35, ptr %body, align 8, !dbg !140, !tbaa !20
  br label %merge33, !dbg !140

else32:                                           ; preds = %merge
  %self36 = load i64, ptr %self, align 8, !dbg !140, !tbaa !20
  %self37 = load i64, ptr %self, align 8, !dbg !140, !tbaa !20
  %call38 = call i64 @Parser.cur_pos(i64 %self37), !dbg !140
  %call39 = call i64 @Parser.error(i64 %self36, i64 %call38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !140
  br label %merge33, !dbg !140

merge33:                                          ; preds = %else32, %then31
  %ifval40 = phi i64 [ %call35, %then31 ], [ %call39, %else32 ], !dbg !140
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !141
  store i64 %call, ptr %field, align 8, !dbg !141
  %description41 = load i64, ptr %description, align 8, !dbg !141, !tbaa !20
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !141
  store i64 %description41, ptr %field42, align 8, !dbg !141
  %body43 = load i64, ptr %body, align 8, !dbg !141, !tbaa !20
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !141
  store i64 %body43, ptr %field44, align 8, !dbg !141
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !141
  ret i64 %struct.i64, !dbg !141
}

declare i64 @Parser.empty_block(i64, i64)

declare i64 @Parser.parse_block(i64)

define i64 @Parser.parse_type_alias(i64 %0, i64 %1) !dbg !142 {
entry:
  %self = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %self, align 8, !dbg !141
  %is_pub = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %is_pub, align 8, !dbg !141
  %self1 = load i64, ptr %self, align 8, !dbg !148, !tbaa !20
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 44), !dbg !148
  %type_pos = alloca i64, align 8, !dbg !148
  store i64 %call, ptr %type_pos, align 8, !dbg !148
    #dbg_declare(ptr %type_pos, !144, !DIExpression(), !149)
  %name = alloca i64, align 8, !dbg !150
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !150, !tbaa !20
    #dbg_declare(ptr %name, !145, !DIExpression(), !151)
  %self2 = load i64, ptr %self, align 8, !dbg !150, !tbaa !20
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !150
  %cond = trunc i64 %call3 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !152, !tbaa !20
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !152
  store i64 %call5, ptr %name, align 8, !dbg !152, !tbaa !20
  br label %merge, !dbg !152

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !152, !tbaa !20
  %self7 = load i64, ptr %self, align 8, !dbg !152, !tbaa !20
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !152
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !152
  br label %merge, !dbg !152

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !152
  %self10 = load i64, ptr %self, align 8, !dbg !153, !tbaa !20
  %call11 = call i64 @Parser.parse_type_params(i64 %self10), !dbg !153
  %type_params = alloca i64, align 8, !dbg !153
  store i64 %call11, ptr %type_params, align 8, !dbg !153
    #dbg_declare(ptr %type_params, !146, !DIExpression(), !154)
  %self12 = load i64, ptr %self, align 8, !dbg !153, !tbaa !20
  %call13 = call i64 @Parser.expect(i64 %self12, i64 66), !dbg !153
  %self14 = load i64, ptr %self, align 8, !dbg !155, !tbaa !20
  %call15 = call i64 @Parser.parse_type(i64 %self14), !dbg !155
  %type_expr = alloca i64, align 8, !dbg !155
  store i64 %call15, ptr %type_expr, align 8, !dbg !155
    #dbg_declare(ptr %type_expr, !147, !DIExpression(), !156)
  %self16 = load i64, ptr %self, align 8, !dbg !155, !tbaa !20
  %call17 = call i64 @Parser.expect_newline(i64 %self16), !dbg !155
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !157
  %is_pub18 = load i64, ptr %is_pub, align 8, !dbg !157, !tbaa !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !157
  store i64 %is_pub18, ptr %field, align 8, !dbg !157
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !157
  store i64 %call, ptr %field19, align 8, !dbg !157
  %name20 = load i64, ptr %name, align 8, !dbg !157, !tbaa !20
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !157
  store i64 %name20, ptr %field21, align 8, !dbg !157
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !157
  store i64 %call11, ptr %field22, align 8, !dbg !157
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !157
  store i64 %call15, ptr %field23, align 8, !dbg !157
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !157
  ret i64 %struct.i64, !dbg !157
}

declare i64 @Parser.parse_type(i64)

define i64 @Parser.parse_module_const(i64 %0, i64 %1) !dbg !158 {
entry:
  %self = alloca i64, align 8, !dbg !157
  store i64 %0, ptr %self, align 8, !dbg !157
  %is_pub = alloca i64, align 8, !dbg !157
  store i64 %1, ptr %is_pub, align 8, !dbg !157
  %self1 = load i64, ptr %self, align 8, !dbg !166, !tbaa !20
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 11), !dbg !166
  %pos = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %pos, align 8, !dbg !166
    #dbg_declare(ptr %pos, !160, !DIExpression(), !167)
  %name = alloca i64, align 8, !dbg !168
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !168, !tbaa !20
    #dbg_declare(ptr %name, !161, !DIExpression(), !169)
  %self2 = load i64, ptr %self, align 8, !dbg !168, !tbaa !20
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !168
  %cond = trunc i64 %call3 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !170, !tbaa !20
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !170
  store i64 %call5, ptr %name, align 8, !dbg !170, !tbaa !20
  br label %merge, !dbg !170

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !170, !tbaa !20
  %self7 = load i64, ptr %self, align 8, !dbg !170, !tbaa !20
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !170
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !170
  br label %merge, !dbg !170

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !170
  %type_name = alloca i64, align 8, !dbg !171
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !171, !tbaa !20
    #dbg_declare(ptr %type_name, !162, !DIExpression(), !172)
  %self10 = load i64, ptr %self, align 8, !dbg !171, !tbaa !20
  %call11 = call i64 @Parser.check(i64 %self10, i64 61), !dbg !171
  %cond12 = trunc i64 %call11 to i1, !dbg !171
  br i1 %cond12, label %then13, label %else14, !dbg !171

then13:                                           ; preds = %merge
  %self16 = load i64, ptr %self, align 8, !dbg !171, !tbaa !20
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !171
  %self18 = load i64, ptr %self, align 8, !dbg !171, !tbaa !20
  %call19 = call i64 @Parser.check(i64 %self18, i64 3), !dbg !171
  %cond20 = trunc i64 %call19 to i1, !dbg !171
  br i1 %cond20, label %then21, label %else22, !dbg !171

else14:                                           ; preds = %merge
  br label %merge15, !dbg !173

merge15:                                          ; preds = %else14, %merge23
  %ifval31 = phi i64 [ %ifval30, %merge23 ], [ 0, %else14 ], !dbg !173
  %int_value = alloca i64, align 8, !dbg !174
  store i64 0, ptr %int_value, align 8, !dbg !174, !tbaa !20
    #dbg_declare(ptr %int_value, !163, !DIExpression(), !175)
  %self32 = load i64, ptr %self, align 8, !dbg !174, !tbaa !20
  %call33 = call i64 @Parser.check(i64 %self32, i64 66), !dbg !174
  %cond34 = trunc i64 %call33 to i1, !dbg !174
  br i1 %cond34, label %then35, label %else36, !dbg !174

then21:                                           ; preds = %then13
  %self24 = load i64, ptr %self, align 8, !dbg !173, !tbaa !20
  %call25 = call i64 @Parser.advance_lexeme(i64 %self24), !dbg !173
  store i64 %call25, ptr %type_name, align 8, !dbg !173, !tbaa !20
  br label %merge23, !dbg !173

else22:                                           ; preds = %then13
  %self26 = load i64, ptr %self, align 8, !dbg !173, !tbaa !20
  %self27 = load i64, ptr %self, align 8, !dbg !173, !tbaa !20
  %call28 = call i64 @Parser.cur_pos(i64 %self27), !dbg !173
  %call29 = call i64 @Parser.error(i64 %self26, i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !173
  br label %merge23, !dbg !173

merge23:                                          ; preds = %else22, %then21
  %ifval30 = phi i64 [ %call25, %then21 ], [ %call29, %else22 ], !dbg !173
  br label %merge15, !dbg !173

then35:                                           ; preds = %merge15
  %self38 = load i64, ptr %self, align 8, !dbg !174, !tbaa !20
  %call39 = call i64 @Parser.advance(i64 %self38), !dbg !174
  %self40 = load i64, ptr %self, align 8, !dbg !174, !tbaa !20
  %call41 = call i64 @Parser.check(i64 %self40, i64 4), !dbg !174
  %cond42 = trunc i64 %call41 to i1, !dbg !174
  br i1 %cond42, label %then43, label %else44, !dbg !174

else36:                                           ; preds = %merge15
  %self82 = load i64, ptr %self, align 8, !dbg !176, !tbaa !20
  %self83 = load i64, ptr %self, align 8, !dbg !176, !tbaa !20
  %call84 = call i64 @Parser.cur_pos(i64 %self83), !dbg !176
  %call85 = call i64 @Parser.error(i64 %self82, i64 %call84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !176
  br label %merge37, !dbg !176

merge37:                                          ; preds = %else36, %merge45
  %ifval86 = phi i64 [ %ifval81, %merge45 ], [ %call85, %else36 ], !dbg !176
  %self87 = load i64, ptr %self, align 8, !dbg !176, !tbaa !20
  %call88 = call i64 @Parser.expect_newline(i64 %self87), !dbg !176
  %struct89 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !177
  %is_pub90 = load i64, ptr %is_pub, align 8, !dbg !177, !tbaa !20
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 0, !dbg !177
  store i64 %is_pub90, ptr %field91, align 8, !dbg !177
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 1, !dbg !177
  store i64 %call, ptr %field92, align 8, !dbg !177
  %name93 = load i64, ptr %name, align 8, !dbg !177, !tbaa !20
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 2, !dbg !177
  store i64 %name93, ptr %field94, align 8, !dbg !177
  %type_name95 = load i64, ptr %type_name, align 8, !dbg !177, !tbaa !20
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 3, !dbg !177
  store i64 %type_name95, ptr %field96, align 8, !dbg !177
  %int_value97 = load i64, ptr %int_value, align 8, !dbg !177, !tbaa !20
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 4, !dbg !177
  store i64 %int_value97, ptr %field98, align 8, !dbg !177
  %struct.i6499 = ptrtoint ptr %struct89 to i64, !dbg !177
  ret i64 %struct.i6499, !dbg !177

then43:                                           ; preds = %then35
  %self46 = load i64, ptr %self, align 8, !dbg !178, !tbaa !20
  %call47 = call i64 @Parser.advance_lexeme(i64 %self46), !dbg !178
  %lit = alloca i64, align 8, !dbg !178
  store i64 %call47, ptr %lit, align 8, !dbg !178
    #dbg_declare(ptr %lit, !164, !DIExpression(), !179)
  %self48 = load i64, ptr %self, align 8, !dbg !180, !tbaa !20
  %call49 = call i64 @Parser.parse_int_literal(i64 %self48, i64 %call47), !dbg !180
  store i64 %call49, ptr %int_value, align 8, !dbg !180, !tbaa !20
  br label %merge45, !dbg !180

else44:                                           ; preds = %then35
  %self50 = load i64, ptr %self, align 8, !dbg !180, !tbaa !20
  %call51 = call i64 @Parser.check(i64 %self50, i64 74), !dbg !180
  %cond52 = trunc i64 %call51 to i1, !dbg !180
  br i1 %cond52, label %then53, label %else54, !dbg !180

merge45:                                          ; preds = %merge55, %then43
  %ifval81 = phi i64 [ %call49, %then43 ], [ %ifval71, %merge55 ], !dbg !176
  br label %merge37, !dbg !176

then53:                                           ; preds = %else44
  %self56 = load i64, ptr %self, align 8, !dbg !180, !tbaa !20
  %call57 = call i64 @Parser.advance(i64 %self56), !dbg !180
  %self58 = load i64, ptr %self, align 8, !dbg !180, !tbaa !20
  %call59 = call i64 @Parser.check(i64 %self58, i64 4), !dbg !180
  %cond60 = trunc i64 %call59 to i1, !dbg !180
  br i1 %cond60, label %then61, label %else62, !dbg !180

else54:                                           ; preds = %else44
  %self72 = load i64, ptr %self, align 8, !dbg !181, !tbaa !20
  %call73 = call i64 @Parser.skip_to_newline(i64 %self72), !dbg !181
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !176
  %is_pub74 = load i64, ptr %is_pub, align 8, !dbg !176, !tbaa !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !176
  store i64 %is_pub74, ptr %field, align 8, !dbg !176
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !176
  store i64 %call, ptr %field75, align 8, !dbg !176
  %name76 = load i64, ptr %name, align 8, !dbg !176, !tbaa !20
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !176
  store i64 %name76, ptr %field77, align 8, !dbg !176
  %type_name78 = load i64, ptr %type_name, align 8, !dbg !176, !tbaa !20
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !176
  store i64 %type_name78, ptr %field79, align 8, !dbg !176
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !176
  store i64 0, ptr %field80, align 8, !dbg !176
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !176
  ret i64 %struct.i64, !dbg !176

merge55:                                          ; preds = %merge63
  br label %merge45, !dbg !176

then61:                                           ; preds = %then53
  %self64 = load i64, ptr %self, align 8, !dbg !182, !tbaa !20
  %call65 = call i64 @Parser.advance_lexeme(i64 %self64), !dbg !182
  %lit66 = alloca i64, align 8, !dbg !182
  store i64 %call65, ptr %lit66, align 8, !dbg !182
    #dbg_declare(ptr %lit66, !165, !DIExpression(), !183)
  %self67 = load i64, ptr %self, align 8, !dbg !181, !tbaa !20
  %call68 = call i64 @Parser.parse_int_literal(i64 %self67, i64 %call65), !dbg !181
  %sub = sub i64 0, %call68, !dbg !181
  store i64 %sub, ptr %int_value, align 8, !dbg !181, !tbaa !20
  br label %merge63, !dbg !181

else62:                                           ; preds = %then53
  %self69 = load i64, ptr %self, align 8, !dbg !181, !tbaa !20
  %call70 = call i64 @Parser.skip_to_newline(i64 %self69), !dbg !181
  br label %merge63, !dbg !181

merge63:                                          ; preds = %else62, %then61
  %ifval71 = phi i64 [ %sub, %then61 ], [ %call70, %else62 ], !dbg !181
  br label %merge55, !dbg !181
}

define i64 @Parser.parse_int_literal(i64 %0, i64 %1) !dbg !184 {
entry:
  %self = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %self, align 8, !dbg !192
  %lit = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %lit, align 8, !dbg !192
  %val = alloca i64, align 8, !dbg !201
  store i64 0, ptr %val, align 8, !dbg !201, !tbaa !20
    #dbg_declare(ptr %val, !186, !DIExpression(), !202)
  %idx = alloca i64, align 8, !dbg !203
  store i64 0, ptr %idx, align 8, !dbg !203, !tbaa !20
    #dbg_declare(ptr %idx, !187, !DIExpression(), !204)
  %lit1 = load i64, ptr %lit, align 8, !dbg !203, !tbaa !20
  %call = call i64 @strlen(i64 %lit1), !dbg !203
  %ge = icmp sge i64 %call, 2, !dbg !203
  %ge.i64 = zext i1 %ge to i64, !dbg !203
  %and.l = trunc i64 %ge.i64 to i1, !dbg !203
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !203

and.rhs:                                          ; preds = %entry
  %lit2 = load i64, ptr %lit, align 8, !dbg !203, !tbaa !20
  %call3 = call i64 @byte_at(i64 %lit2, i64 0), !dbg !203
  %eq = icmp eq i64 %call3, 48, !dbg !203
  %eq.i64 = zext i1 %eq to i64, !dbg !203
  %and.r = trunc i64 %eq.i64 to i1, !dbg !203
  br label %and.merge, !dbg !203

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !203
  %cond = trunc i64 %and to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %and.merge
  %lit4 = load i64, ptr %lit, align 8, !dbg !205, !tbaa !20
  %call5 = call i64 @byte_at(i64 %lit4, i64 1), !dbg !205
  %prefix = alloca i64, align 8, !dbg !205
  store i64 %call5, ptr %prefix, align 8, !dbg !205
    #dbg_declare(ptr %prefix, !188, !DIExpression(), !206)
  %eq6 = icmp eq i64 %call5, 120, !dbg !205
  %eq.i647 = zext i1 %eq6 to i64, !dbg !205
  %or.l = trunc i64 %eq.i647 to i1, !dbg !205
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !205

else:                                             ; preds = %and.merge
  br label %merge, !dbg !207

merge:                                            ; preds = %else, %merge83
  %ifval117 = phi i64 [ 0, %merge83 ], [ 0, %else ], !dbg !207
  br label %while.cond118, !dbg !208

or.rhs:                                           ; preds = %then
  %eq8 = icmp eq i64 %call5, 88, !dbg !205
  %eq.i649 = zext i1 %eq8 to i64, !dbg !205
  br label %or.merge, !dbg !205

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %eq.i649, %or.rhs ], !dbg !205
  %cond10 = trunc i64 %or to i1, !dbg !205
  br i1 %cond10, label %then11, label %else12, !dbg !205

then11:                                           ; preds = %or.merge
  store i64 2, ptr %idx, align 8, !dbg !209, !tbaa !20
  br label %while.cond, !dbg !210

else12:                                           ; preds = %or.merge
  br label %merge13, !dbg !211

merge13:                                          ; preds = %else12
  %eq72 = icmp eq i64 %call5, 98, !dbg !211
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !211
  %or.l74 = trunc i64 %eq.i6473 to i1, !dbg !211
  br i1 %or.l74, label %or.merge76, label %or.rhs75, !dbg !211

while.cond:                                       ; preds = %merge31, %then11
  %idx14 = load i64, ptr %idx, align 8, !dbg !210, !tbaa !20
  %lit15 = load i64, ptr %lit, align 8, !dbg !210, !tbaa !20
  %call16 = call i64 @strlen(i64 %lit15), !dbg !210
  %lt = icmp slt i64 %idx14, %call16, !dbg !210
  %lt.i64 = zext i1 %lt to i64, !dbg !210
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !210
  br i1 %cond17, label %while.body, label %while.end, !dbg !210

while.body:                                       ; preds = %while.cond
  %lit18 = load i64, ptr %lit, align 8, !dbg !212, !tbaa !20
  %idx19 = load i64, ptr %idx, align 8, !dbg !212, !tbaa !20
  %call20 = call i64 @byte_at(i64 %lit18, i64 %idx19), !dbg !212
  %ch = alloca i64, align 8, !dbg !212
  store i64 %call20, ptr %ch, align 8, !dbg !212
    #dbg_declare(ptr %ch, !189, !DIExpression(), !213)
  %ge21 = icmp sge i64 %call20, 48, !dbg !212
  %ge.i6422 = zext i1 %ge21 to i64, !dbg !212
  %and.l23 = trunc i64 %ge.i6422 to i1, !dbg !212
  br i1 %and.l23, label %and.rhs24, label %and.merge25, !dbg !212

while.end:                                        ; preds = %while.cond
  %val71 = load i64, ptr %val, align 8, !dbg !211, !tbaa !20
  ret i64 %val71, !dbg !211

and.rhs24:                                        ; preds = %while.body
  %le = icmp sle i64 %call20, 57, !dbg !212
  %le.i64 = zext i1 %le to i64, !dbg !212
  %and.r26 = trunc i64 %le.i64 to i1, !dbg !212
  br label %and.merge25, !dbg !212

and.merge25:                                      ; preds = %and.rhs24, %while.body
  %and27 = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs24 ], !dbg !212
  %cond28 = trunc i64 %and27 to i1, !dbg !212
  br i1 %cond28, label %then29, label %else30, !dbg !212

then29:                                           ; preds = %and.merge25
  %val32 = load i64, ptr %val, align 8, !dbg !214, !tbaa !20
  %mul = mul i64 %val32, 16, !dbg !214
  %sub = sub i64 %call20, 48, !dbg !214
  %add = add i64 %mul, %sub, !dbg !214
  store i64 %add, ptr %val, align 8, !dbg !214, !tbaa !20
  br label %merge31, !dbg !214

else30:                                           ; preds = %and.merge25
  %ge33 = icmp sge i64 %call20, 97, !dbg !214
  %ge.i6434 = zext i1 %ge33 to i64, !dbg !214
  %and.l35 = trunc i64 %ge.i6434 to i1, !dbg !214
  br i1 %and.l35, label %and.rhs36, label %and.merge37, !dbg !214

merge31:                                          ; preds = %merge45, %then29
  %ifval68 = phi i64 [ %add, %then29 ], [ %ifval67, %merge45 ], !dbg !215
  %idx69 = load i64, ptr %idx, align 8, !dbg !216, !tbaa !20
  %add70 = add i64 %idx69, 1, !dbg !216
  store i64 %add70, ptr %idx, align 8, !dbg !216, !tbaa !20
  br label %while.cond, !dbg !216

and.rhs36:                                        ; preds = %else30
  %le38 = icmp sle i64 %call20, 102, !dbg !214
  %le.i6439 = zext i1 %le38 to i64, !dbg !214
  %and.r40 = trunc i64 %le.i6439 to i1, !dbg !214
  br label %and.merge37, !dbg !214

and.merge37:                                      ; preds = %and.rhs36, %else30
  %and41 = phi i64 [ 0, %else30 ], [ %le.i6439, %and.rhs36 ], !dbg !214
  %cond42 = trunc i64 %and41 to i1, !dbg !214
  br i1 %cond42, label %then43, label %else44, !dbg !214

then43:                                           ; preds = %and.merge37
  %val46 = load i64, ptr %val, align 8, !dbg !217, !tbaa !20
  %mul47 = mul i64 %val46, 16, !dbg !217
  %sub48 = sub i64 %call20, 87, !dbg !217
  %add49 = add i64 %mul47, %sub48, !dbg !217
  store i64 %add49, ptr %val, align 8, !dbg !217, !tbaa !20
  br label %merge45, !dbg !217

else44:                                           ; preds = %and.merge37
  %ge50 = icmp sge i64 %call20, 65, !dbg !217
  %ge.i6451 = zext i1 %ge50 to i64, !dbg !217
  %and.l52 = trunc i64 %ge.i6451 to i1, !dbg !217
  br i1 %and.l52, label %and.rhs53, label %and.merge54, !dbg !217

merge45:                                          ; preds = %merge62, %then43
  %ifval67 = phi i64 [ %add49, %then43 ], [ %ifval, %merge62 ], !dbg !215
  br label %merge31, !dbg !215

and.rhs53:                                        ; preds = %else44
  %le55 = icmp sle i64 %call20, 70, !dbg !217
  %le.i6456 = zext i1 %le55 to i64, !dbg !217
  %and.r57 = trunc i64 %le.i6456 to i1, !dbg !217
  br label %and.merge54, !dbg !217

and.merge54:                                      ; preds = %and.rhs53, %else44
  %and58 = phi i64 [ 0, %else44 ], [ %le.i6456, %and.rhs53 ], !dbg !217
  %cond59 = trunc i64 %and58 to i1, !dbg !217
  br i1 %cond59, label %then60, label %else61, !dbg !217

then60:                                           ; preds = %and.merge54
  %val63 = load i64, ptr %val, align 8, !dbg !215, !tbaa !20
  %mul64 = mul i64 %val63, 16, !dbg !215
  %sub65 = sub i64 %call20, 55, !dbg !215
  %add66 = add i64 %mul64, %sub65, !dbg !215
  store i64 %add66, ptr %val, align 8, !dbg !215, !tbaa !20
  br label %merge62, !dbg !215

else61:                                           ; preds = %and.merge54
  br label %merge62, !dbg !215

merge62:                                          ; preds = %else61, %then60
  %ifval = phi i64 [ %add66, %then60 ], [ 0, %else61 ], !dbg !215
  br label %merge45, !dbg !215

or.rhs75:                                         ; preds = %merge13
  %eq77 = icmp eq i64 %call5, 66, !dbg !211
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !211
  br label %or.merge76, !dbg !211

or.merge76:                                       ; preds = %or.rhs75, %merge13
  %or79 = phi i64 [ 1, %merge13 ], [ %eq.i6478, %or.rhs75 ], !dbg !211
  %cond80 = trunc i64 %or79 to i1, !dbg !211
  br i1 %cond80, label %then81, label %else82, !dbg !211

then81:                                           ; preds = %or.merge76
  store i64 2, ptr %idx, align 8, !dbg !218, !tbaa !20
  br label %while.cond84, !dbg !219

else82:                                           ; preds = %or.merge76
  br label %merge83, !dbg !207

merge83:                                          ; preds = %else82
  br label %merge, !dbg !207

while.cond84:                                     ; preds = %merge108, %then81
  %idx87 = load i64, ptr %idx, align 8, !dbg !219, !tbaa !20
  %lit88 = load i64, ptr %lit, align 8, !dbg !219, !tbaa !20
  %call89 = call i64 @strlen(i64 %lit88), !dbg !219
  %lt90 = icmp slt i64 %idx87, %call89, !dbg !219
  %lt.i6491 = zext i1 %lt90 to i64, !dbg !219
  %cond92 = trunc i64 %lt.i6491 to i1, !dbg !219
  br i1 %cond92, label %while.body85, label %while.end86, !dbg !219

while.body85:                                     ; preds = %while.cond84
  %lit93 = load i64, ptr %lit, align 8, !dbg !220, !tbaa !20
  %idx94 = load i64, ptr %idx, align 8, !dbg !220, !tbaa !20
  %call95 = call i64 @byte_at(i64 %lit93, i64 %idx94), !dbg !220
  %ch96 = alloca i64, align 8, !dbg !220
  store i64 %call95, ptr %ch96, align 8, !dbg !220
    #dbg_declare(ptr %ch96, !190, !DIExpression(), !221)
  %eq97 = icmp eq i64 %call95, 48, !dbg !220
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !220
  %or.l99 = trunc i64 %eq.i6498 to i1, !dbg !220
  br i1 %or.l99, label %or.merge101, label %or.rhs100, !dbg !220

while.end86:                                      ; preds = %while.cond84
  %val116 = load i64, ptr %val, align 8, !dbg !207, !tbaa !20
  ret i64 %val116, !dbg !207

or.rhs100:                                        ; preds = %while.body85
  %eq102 = icmp eq i64 %call95, 49, !dbg !220
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !220
  br label %or.merge101, !dbg !220

or.merge101:                                      ; preds = %or.rhs100, %while.body85
  %or104 = phi i64 [ 1, %while.body85 ], [ %eq.i64103, %or.rhs100 ], !dbg !220
  %cond105 = trunc i64 %or104 to i1, !dbg !220
  br i1 %cond105, label %then106, label %else107, !dbg !220

then106:                                          ; preds = %or.merge101
  %val109 = load i64, ptr %val, align 8, !dbg !222, !tbaa !20
  %mul110 = mul i64 %val109, 2, !dbg !222
  %sub111 = sub i64 %call95, 48, !dbg !222
  %add112 = add i64 %mul110, %sub111, !dbg !222
  store i64 %add112, ptr %val, align 8, !dbg !222, !tbaa !20
  br label %merge108, !dbg !222

else107:                                          ; preds = %or.merge101
  br label %merge108, !dbg !222

merge108:                                         ; preds = %else107, %then106
  %ifval113 = phi i64 [ %add112, %then106 ], [ 0, %else107 ], !dbg !222
  %idx114 = load i64, ptr %idx, align 8, !dbg !223, !tbaa !20
  %add115 = add i64 %idx114, 1, !dbg !223
  store i64 %add115, ptr %idx, align 8, !dbg !223, !tbaa !20
  br label %while.cond84, !dbg !223

while.cond118:                                    ; preds = %merge143, %merge
  %idx121 = load i64, ptr %idx, align 8, !dbg !208, !tbaa !20
  %lit122 = load i64, ptr %lit, align 8, !dbg !208, !tbaa !20
  %call123 = call i64 @strlen(i64 %lit122), !dbg !208
  %lt124 = icmp slt i64 %idx121, %call123, !dbg !208
  %lt.i64125 = zext i1 %lt124 to i64, !dbg !208
  %cond126 = trunc i64 %lt.i64125 to i1, !dbg !208
  br i1 %cond126, label %while.body119, label %while.end120, !dbg !208

while.body119:                                    ; preds = %while.cond118
  %lit127 = load i64, ptr %lit, align 8, !dbg !224, !tbaa !20
  %idx128 = load i64, ptr %idx, align 8, !dbg !224, !tbaa !20
  %call129 = call i64 @byte_at(i64 %lit127, i64 %idx128), !dbg !224
  %ch130 = alloca i64, align 8, !dbg !224
  store i64 %call129, ptr %ch130, align 8, !dbg !224
    #dbg_declare(ptr %ch130, !191, !DIExpression(), !225)
  %ge131 = icmp sge i64 %call129, 48, !dbg !224
  %ge.i64132 = zext i1 %ge131 to i64, !dbg !224
  %and.l133 = trunc i64 %ge.i64132 to i1, !dbg !224
  br i1 %and.l133, label %and.rhs134, label %and.merge135, !dbg !224

while.end120:                                     ; preds = %while.cond118
  %val151 = load i64, ptr %val, align 8, !dbg !226, !tbaa !20
  ret i64 %val151, !dbg !226

and.rhs134:                                       ; preds = %while.body119
  %le136 = icmp sle i64 %call129, 57, !dbg !224
  %le.i64137 = zext i1 %le136 to i64, !dbg !224
  %and.r138 = trunc i64 %le.i64137 to i1, !dbg !224
  br label %and.merge135, !dbg !224

and.merge135:                                     ; preds = %and.rhs134, %while.body119
  %and139 = phi i64 [ 0, %while.body119 ], [ %le.i64137, %and.rhs134 ], !dbg !224
  %cond140 = trunc i64 %and139 to i1, !dbg !224
  br i1 %cond140, label %then141, label %else142, !dbg !224

then141:                                          ; preds = %and.merge135
  %val144 = load i64, ptr %val, align 8, !dbg !227, !tbaa !20
  %mul145 = mul i64 %val144, 10, !dbg !227
  %sub146 = sub i64 %call129, 48, !dbg !227
  %add147 = add i64 %mul145, %sub146, !dbg !227
  store i64 %add147, ptr %val, align 8, !dbg !227, !tbaa !20
  br label %merge143, !dbg !227

else142:                                          ; preds = %and.merge135
  br label %merge143, !dbg !227

merge143:                                         ; preds = %else142, %then141
  %ifval148 = phi i64 [ %add147, %then141 ], [ 0, %else142 ], !dbg !227
  %idx149 = load i64, ptr %idx, align 8, !dbg !228, !tbaa !20
  %add150 = add i64 %idx149, 1, !dbg !228
  store i64 %add150, ptr %idx, align 8, !dbg !228, !tbaa !20
  br label %while.cond118, !dbg !228
}

define i64 @Parser.skip_to_newline(i64 %0) !dbg !229 {
entry:
  %self = alloca i64, align 8, !dbg !226
  store i64 %0, ptr %self, align 8, !dbg !226
  br label %while.cond, !dbg !230

while.cond:                                       ; preds = %while.body, %entry
  %self1 = load i64, ptr %self, align 8, !dbg !230, !tbaa !20
  %call = call i64 @Parser.at_end(i64 %self1), !dbg !230
  %not.cmp = icmp eq i64 %call, 0, !dbg !230
  %not = zext i1 %not.cmp to i64, !dbg !230
  %and.l = trunc i64 %not to i1, !dbg !230
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !230

while.body:                                       ; preds = %and.merge
  %self6 = load i64, ptr %self, align 8, !dbg !230, !tbaa !20
  %call7 = call i64 @Parser.advance(i64 %self6), !dbg !230
  br label %while.cond, !dbg !230

while.end:                                        ; preds = %and.merge
  ret i64 0, !dbg !230

and.rhs:                                          ; preds = %while.cond
  %self2 = load i64, ptr %self, align 8, !dbg !230, !tbaa !20
  %call3 = call i64 @Parser.check(i64 %self2, i64 2), !dbg !230
  %not.cmp4 = icmp eq i64 %call3, 0, !dbg !230
  %not5 = zext i1 %not.cmp4 to i64, !dbg !230
  %and.r = trunc i64 %not5 to i1, !dbg !230
  br label %and.merge, !dbg !230

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not5, %and.rhs ], !dbg !230
  %cond = trunc i64 %and to i1, !dbg !230
  br i1 %cond, label %while.body, label %while.end, !dbg !230
}

define i64 @Parser.parse_module_var(i64 %0, i64 %1) !dbg !193 {
entry:
  %self = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %self, align 8, !dbg !177
  %is_pub = alloca i64, align 8, !dbg !177
  store i64 %1, ptr %is_pub, align 8, !dbg !177
  %self1 = load i64, ptr %self, align 8, !dbg !231, !tbaa !20
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 12), !dbg !231
  %pos = alloca i64, align 8, !dbg !231
  store i64 %call, ptr %pos, align 8, !dbg !231
    #dbg_declare(ptr %pos, !195, !DIExpression(), !232)
  %name = alloca i64, align 8, !dbg !233
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !233, !tbaa !20
    #dbg_declare(ptr %name, !196, !DIExpression(), !234)
  %self2 = load i64, ptr %self, align 8, !dbg !233, !tbaa !20
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !233
  %cond = trunc i64 %call3 to i1, !dbg !233
  br i1 %cond, label %then, label %else, !dbg !233

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !235, !tbaa !20
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !235
  store i64 %call5, ptr %name, align 8, !dbg !235, !tbaa !20
  br label %merge, !dbg !235

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !235, !tbaa !20
  %self7 = load i64, ptr %self, align 8, !dbg !235, !tbaa !20
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !235
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !235
  br label %merge, !dbg !235

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !235
  %type_name = alloca i64, align 8, !dbg !236
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !236, !tbaa !20
    #dbg_declare(ptr %type_name, !197, !DIExpression(), !237)
  %self10 = load i64, ptr %self, align 8, !dbg !236, !tbaa !20
  %call11 = call i64 @Parser.check(i64 %self10, i64 61), !dbg !236
  %cond12 = trunc i64 %call11 to i1, !dbg !236
  br i1 %cond12, label %then13, label %else14, !dbg !236

then13:                                           ; preds = %merge
  %self16 = load i64, ptr %self, align 8, !dbg !236, !tbaa !20
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !236
  %self18 = load i64, ptr %self, align 8, !dbg !236, !tbaa !20
  %call19 = call i64 @Parser.check(i64 %self18, i64 3), !dbg !236
  %cond20 = trunc i64 %call19 to i1, !dbg !236
  br i1 %cond20, label %then21, label %else22, !dbg !236

else14:                                           ; preds = %merge
  br label %merge15, !dbg !238

merge15:                                          ; preds = %else14, %merge23
  %ifval31 = phi i64 [ %ifval30, %merge23 ], [ 0, %else14 ], !dbg !238
  %int_value = alloca i64, align 8, !dbg !239
  store i64 0, ptr %int_value, align 8, !dbg !239, !tbaa !20
    #dbg_declare(ptr %int_value, !198, !DIExpression(), !240)
  %self32 = load i64, ptr %self, align 8, !dbg !239, !tbaa !20
  %call33 = call i64 @Parser.check(i64 %self32, i64 66), !dbg !239
  %cond34 = trunc i64 %call33 to i1, !dbg !239
  br i1 %cond34, label %then35, label %else36, !dbg !239

then21:                                           ; preds = %then13
  %self24 = load i64, ptr %self, align 8, !dbg !238, !tbaa !20
  %call25 = call i64 @Parser.advance_lexeme(i64 %self24), !dbg !238
  store i64 %call25, ptr %type_name, align 8, !dbg !238, !tbaa !20
  br label %merge23, !dbg !238

else22:                                           ; preds = %then13
  %self26 = load i64, ptr %self, align 8, !dbg !238, !tbaa !20
  %self27 = load i64, ptr %self, align 8, !dbg !238, !tbaa !20
  %call28 = call i64 @Parser.cur_pos(i64 %self27), !dbg !238
  %call29 = call i64 @Parser.error(i64 %self26, i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !238
  br label %merge23, !dbg !238

merge23:                                          ; preds = %else22, %then21
  %ifval30 = phi i64 [ %call25, %then21 ], [ %call29, %else22 ], !dbg !238
  br label %merge15, !dbg !238

then35:                                           ; preds = %merge15
  %self38 = load i64, ptr %self, align 8, !dbg !239, !tbaa !20
  %call39 = call i64 @Parser.advance(i64 %self38), !dbg !239
  %self40 = load i64, ptr %self, align 8, !dbg !239, !tbaa !20
  %call41 = call i64 @Parser.check(i64 %self40, i64 4), !dbg !239
  %cond42 = trunc i64 %call41 to i1, !dbg !239
  br i1 %cond42, label %then43, label %else44, !dbg !239

else36:                                           ; preds = %merge15
  br label %merge37, !dbg !241

merge37:                                          ; preds = %else36, %merge45
  %ifval82 = phi i64 [ %ifval81, %merge45 ], [ 0, %else36 ], !dbg !241
  %self83 = load i64, ptr %self, align 8, !dbg !241, !tbaa !20
  %call84 = call i64 @Parser.expect_newline(i64 %self83), !dbg !241
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !192
  %is_pub86 = load i64, ptr %is_pub, align 8, !dbg !192, !tbaa !20
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !192
  store i64 %is_pub86, ptr %field87, align 8, !dbg !192
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !192
  store i64 %call, ptr %field88, align 8, !dbg !192
  %name89 = load i64, ptr %name, align 8, !dbg !192, !tbaa !20
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 2, !dbg !192
  store i64 %name89, ptr %field90, align 8, !dbg !192
  %type_name91 = load i64, ptr %type_name, align 8, !dbg !192, !tbaa !20
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 3, !dbg !192
  store i64 %type_name91, ptr %field92, align 8, !dbg !192
  %int_value93 = load i64, ptr %int_value, align 8, !dbg !192, !tbaa !20
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 4, !dbg !192
  store i64 %int_value93, ptr %field94, align 8, !dbg !192
  %struct.i6495 = ptrtoint ptr %struct85 to i64, !dbg !192
  ret i64 %struct.i6495, !dbg !192

then43:                                           ; preds = %then35
  %self46 = load i64, ptr %self, align 8, !dbg !242, !tbaa !20
  %call47 = call i64 @Parser.advance_lexeme(i64 %self46), !dbg !242
  %lit = alloca i64, align 8, !dbg !242
  store i64 %call47, ptr %lit, align 8, !dbg !242
    #dbg_declare(ptr %lit, !199, !DIExpression(), !243)
  %self48 = load i64, ptr %self, align 8, !dbg !244, !tbaa !20
  %call49 = call i64 @Parser.parse_int_literal(i64 %self48, i64 %call47), !dbg !244
  store i64 %call49, ptr %int_value, align 8, !dbg !244, !tbaa !20
  br label %merge45, !dbg !244

else44:                                           ; preds = %then35
  %self50 = load i64, ptr %self, align 8, !dbg !244, !tbaa !20
  %call51 = call i64 @Parser.check(i64 %self50, i64 74), !dbg !244
  %cond52 = trunc i64 %call51 to i1, !dbg !244
  br i1 %cond52, label %then53, label %else54, !dbg !244

merge45:                                          ; preds = %merge55, %then43
  %ifval81 = phi i64 [ %call49, %then43 ], [ %ifval71, %merge55 ], !dbg !241
  br label %merge37, !dbg !241

then53:                                           ; preds = %else44
  %self56 = load i64, ptr %self, align 8, !dbg !244, !tbaa !20
  %call57 = call i64 @Parser.advance(i64 %self56), !dbg !244
  %self58 = load i64, ptr %self, align 8, !dbg !244, !tbaa !20
  %call59 = call i64 @Parser.check(i64 %self58, i64 4), !dbg !244
  %cond60 = trunc i64 %call59 to i1, !dbg !244
  br i1 %cond60, label %then61, label %else62, !dbg !244

else54:                                           ; preds = %else44
  %self72 = load i64, ptr %self, align 8, !dbg !245, !tbaa !20
  %call73 = call i64 @Parser.skip_to_newline(i64 %self72), !dbg !245
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !241
  %is_pub74 = load i64, ptr %is_pub, align 8, !dbg !241, !tbaa !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !241
  store i64 %is_pub74, ptr %field, align 8, !dbg !241
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !241
  store i64 %call, ptr %field75, align 8, !dbg !241
  %name76 = load i64, ptr %name, align 8, !dbg !241, !tbaa !20
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !241
  store i64 %name76, ptr %field77, align 8, !dbg !241
  %type_name78 = load i64, ptr %type_name, align 8, !dbg !241, !tbaa !20
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !241
  store i64 %type_name78, ptr %field79, align 8, !dbg !241
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !241
  store i64 0, ptr %field80, align 8, !dbg !241
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !241
  ret i64 %struct.i64, !dbg !241

merge55:                                          ; preds = %merge63
  br label %merge45, !dbg !241

then61:                                           ; preds = %then53
  %self64 = load i64, ptr %self, align 8, !dbg !246, !tbaa !20
  %call65 = call i64 @Parser.advance_lexeme(i64 %self64), !dbg !246
  %lit66 = alloca i64, align 8, !dbg !246
  store i64 %call65, ptr %lit66, align 8, !dbg !246
    #dbg_declare(ptr %lit66, !200, !DIExpression(), !247)
  %self67 = load i64, ptr %self, align 8, !dbg !245, !tbaa !20
  %call68 = call i64 @Parser.parse_int_literal(i64 %self67, i64 %call65), !dbg !245
  %sub = sub i64 0, %call68, !dbg !245
  store i64 %sub, ptr %int_value, align 8, !dbg !245, !tbaa !20
  br label %merge63, !dbg !245

else62:                                           ; preds = %then53
  %self69 = load i64, ptr %self, align 8, !dbg !245, !tbaa !20
  %call70 = call i64 @Parser.skip_to_newline(i64 %self69), !dbg !245
  br label %merge63, !dbg !245

merge63:                                          ; preds = %else62, %then61
  %ifval71 = phi i64 [ %sub, %then61 ], [ %call70, %else62 ], !dbg !245
  br label %merge55, !dbg !245
}

define i64 @Parser.skip_top_level_binding(i64 %0) !dbg !248 {
entry:
  %self = alloca i64, align 8, !dbg !230
  store i64 %0, ptr %self, align 8, !dbg !230
  %depth = alloca i64, align 8, !dbg !252
  store i64 0, ptr %depth, align 8, !dbg !252, !tbaa !20
    #dbg_declare(ptr %depth, !250, !DIExpression(), !253)
  %steps = alloca i64, align 8, !dbg !254
  store i64 0, ptr %steps, align 8, !dbg !254, !tbaa !20
    #dbg_declare(ptr %steps, !251, !DIExpression(), !255)
  br label %while.cond, !dbg !256

while.cond:                                       ; preds = %merge61, %then46, %then19, %entry
  %self1 = load i64, ptr %self, align 8, !dbg !256, !tbaa !20
  %call = call i64 @Parser.at_end(i64 %self1), !dbg !256
  %not.cmp = icmp eq i64 %call, 0, !dbg !256
  %not = zext i1 %not.cmp to i64, !dbg !256
  %cond = trunc i64 %not to i1, !dbg !256
  br i1 %cond, label %while.body, label %while.end, !dbg !256

while.body:                                       ; preds = %while.cond
  %steps2 = load i64, ptr %steps, align 8, !dbg !256, !tbaa !20
  %ge = icmp sge i64 %steps2, 8192, !dbg !256
  %ge.i64 = zext i1 %ge to i64, !dbg !256
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !256
  br i1 %cond3, label %then, label %else, !dbg !256

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !257

then:                                             ; preds = %while.body
  %self4 = load i64, ptr %self, align 8, !dbg !256, !tbaa !20
  %self5 = load i64, ptr %self, align 8, !dbg !256, !tbaa !20
  %call6 = call i64 @Parser.cur_pos(i64 %self5), !dbg !256
  %call7 = call i64 @Parser.error(i64 %self4, i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !256
  ret i64 0, !dbg !258

else:                                             ; preds = %while.body
  br label %merge, !dbg !258

merge:                                            ; preds = %else
  %cur = load i64, ptr %steps, align 8, !dbg !259
  %addaug = add i64 %cur, 1, !dbg !259
  store i64 %addaug, ptr %steps, align 8, !dbg !259, !tbaa !20
  %self8 = load i64, ptr %self, align 8, !dbg !259, !tbaa !20
  %call9 = call i64 @Parser.check(i64 %self8, i64 55), !dbg !259
  %or.l = trunc i64 %call9 to i1, !dbg !259
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !259

or.rhs:                                           ; preds = %merge
  %self10 = load i64, ptr %self, align 8, !dbg !259, !tbaa !20
  %call11 = call i64 @Parser.check(i64 %self10, i64 53), !dbg !259
  br label %or.merge, !dbg !259

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %call11, %or.rhs ], !dbg !259
  %or.l12 = trunc i64 %or to i1, !dbg !259
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !259

or.rhs13:                                         ; preds = %or.merge
  %self15 = load i64, ptr %self, align 8, !dbg !259, !tbaa !20
  %call16 = call i64 @Parser.check(i64 %self15, i64 57), !dbg !259
  br label %or.merge14, !dbg !259

or.merge14:                                       ; preds = %or.rhs13, %or.merge
  %or17 = phi i64 [ 1, %or.merge ], [ %call16, %or.rhs13 ], !dbg !259
  %cond18 = trunc i64 %or17 to i1, !dbg !259
  br i1 %cond18, label %then19, label %else20, !dbg !259

then19:                                           ; preds = %or.merge14
  %cur22 = load i64, ptr %depth, align 8, !dbg !260
  %addaug23 = add i64 %cur22, 1, !dbg !260
  store i64 %addaug23, ptr %depth, align 8, !dbg !260, !tbaa !20
  %self24 = load i64, ptr %self, align 8, !dbg !260, !tbaa !20
  %call25 = call i64 @Parser.advance(i64 %self24), !dbg !260
  br label %while.cond, !dbg !261

else20:                                           ; preds = %or.merge14
  br label %merge21, !dbg !261

merge21:                                          ; preds = %else20, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else20 ], !dbg !261
  %self26 = load i64, ptr %self, align 8, !dbg !261, !tbaa !20
  %call27 = call i64 @Parser.check(i64 %self26, i64 56), !dbg !261
  %or.l28 = trunc i64 %call27 to i1, !dbg !261
  br i1 %or.l28, label %or.merge30, label %or.rhs29, !dbg !261

post.cont:                                        ; No predecessors!
  br label %merge21, !dbg !261

or.rhs29:                                         ; preds = %merge21
  %self31 = load i64, ptr %self, align 8, !dbg !261, !tbaa !20
  %call32 = call i64 @Parser.check(i64 %self31, i64 54), !dbg !261
  br label %or.merge30, !dbg !261

or.merge30:                                       ; preds = %or.rhs29, %merge21
  %or33 = phi i64 [ 1, %merge21 ], [ %call32, %or.rhs29 ], !dbg !261
  %or.l34 = trunc i64 %or33 to i1, !dbg !261
  br i1 %or.l34, label %or.merge36, label %or.rhs35, !dbg !261

or.rhs35:                                         ; preds = %or.merge30
  %self37 = load i64, ptr %self, align 8, !dbg !261, !tbaa !20
  %call38 = call i64 @Parser.check(i64 %self37, i64 58), !dbg !261
  br label %or.merge36, !dbg !261

or.merge36:                                       ; preds = %or.rhs35, %or.merge30
  %or39 = phi i64 [ 1, %or.merge30 ], [ %call38, %or.rhs35 ], !dbg !261
  %cond40 = trunc i64 %or39 to i1, !dbg !261
  br i1 %cond40, label %then41, label %else42, !dbg !261

then41:                                           ; preds = %or.merge36
  %depth44 = load i64, ptr %depth, align 8, !dbg !261, !tbaa !20
  %gt = icmp sgt i64 %depth44, 0, !dbg !261
  %gt.i64 = zext i1 %gt to i64, !dbg !261
  %cond45 = trunc i64 %gt.i64 to i1, !dbg !261
  br i1 %cond45, label %then46, label %else47, !dbg !261

else42:                                           ; preds = %or.merge36
  br label %merge43, !dbg !262

merge43:                                          ; preds = %else42, %merge48
  %ifval54 = phi i64 [ %ifval53, %merge48 ], [ 0, %else42 ], !dbg !262
  %depth55 = load i64, ptr %depth, align 8, !dbg !262, !tbaa !20
  %eq = icmp eq i64 %depth55, 0, !dbg !262
  %eq.i64 = zext i1 %eq to i64, !dbg !262
  %and.l = trunc i64 %eq.i64 to i1, !dbg !262
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !262

then46:                                           ; preds = %then41
  %cur49 = load i64, ptr %depth, align 8, !dbg !263
  %subaug = sub i64 %cur49, 1, !dbg !263
  store i64 %subaug, ptr %depth, align 8, !dbg !263, !tbaa !20
  %self50 = load i64, ptr %self, align 8, !dbg !263, !tbaa !20
  %call51 = call i64 @Parser.advance(i64 %self50), !dbg !263
  br label %while.cond, !dbg !262

else47:                                           ; preds = %then41
  br label %merge48, !dbg !262

merge48:                                          ; preds = %else47, %post.cont52
  %ifval53 = phi i64 [ 0, %post.cont52 ], [ 0, %else47 ], !dbg !262
  br label %merge43, !dbg !262

post.cont52:                                      ; No predecessors!
  br label %merge48, !dbg !262

and.rhs:                                          ; preds = %merge43
  %self56 = load i64, ptr %self, align 8, !dbg !262, !tbaa !20
  %call57 = call i64 @Parser.check(i64 %self56, i64 2), !dbg !262
  %and.r = trunc i64 %call57 to i1, !dbg !262
  br label %and.merge, !dbg !262

and.merge:                                        ; preds = %and.rhs, %merge43
  %and = phi i64 [ 0, %merge43 ], [ %call57, %and.rhs ], !dbg !262
  %cond58 = trunc i64 %and to i1, !dbg !262
  br i1 %cond58, label %then59, label %else60, !dbg !262

then59:                                           ; preds = %and.merge
  %self62 = load i64, ptr %self, align 8, !dbg !262, !tbaa !20
  %call63 = call i64 @Parser.advance(i64 %self62), !dbg !262
  ret i64 0, !dbg !257

else60:                                           ; preds = %and.merge
  br label %merge61, !dbg !257

merge61:                                          ; preds = %else60
  %self64 = load i64, ptr %self, align 8, !dbg !257, !tbaa !20
  %call65 = call i64 @Parser.advance(i64 %self64), !dbg !257
  br label %while.cond, !dbg !257
}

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
!20 = !{!21, !21, i64 0}
!21 = !{!"vela_i64", !22, i64 0}
!22 = !{!"omnipotent_char", !23, i64 0}
!23 = !{!"Vela TBAA"}
!24 = !DILocation(line: 23, scope: !2)
!25 = !DILocation(line: 24, column: 9, scope: !2)
!26 = !DILocation(line: 24, scope: !2)
!27 = !DILocation(line: 25, column: 9, scope: !2)
!28 = !DILocation(line: 25, scope: !2)
!29 = !DILocation(line: 27, column: 24, scope: !2)
!30 = !DILocation(line: 32, column: 9, scope: !2)
!31 = !DILocation(line: 32, scope: !2)
!32 = !DILocation(line: 33, column: 9, scope: !2)
!33 = !DILocation(line: 33, scope: !2)
!34 = !DILocation(line: 37, column: 24, scope: !2)
!35 = !DILocation(line: 42, column: 27, scope: !2)
!36 = !DILocation(line: 47, column: 9, scope: !2)
!37 = !DILocation(line: 47, scope: !2)
!38 = !DILocation(line: 39, column: 27, scope: !2)
!39 = !DILocation(line: 49, column: 27, scope: !2)
!40 = !DILocation(line: 56, column: 9, scope: !2)
!41 = !DILocation(line: 56, scope: !2)
!42 = !DILocation(line: 57, column: 9, scope: !2)
!43 = !DILocation(line: 57, scope: !2)
!44 = !DILocation(line: 58, column: 9, scope: !2)
!45 = !DILocation(line: 58, scope: !2)
!46 = !DILocation(line: 59, column: 9, scope: !2)
!47 = !DILocation(line: 87, column: 17, scope: !2)
!48 = !DILocation(line: 62, column: 17, scope: !2)
!49 = !DILocation(line: 64, column: 19, scope: !2)
!50 = !DILocation(line: 67, column: 17, scope: !2)
!51 = !DILocation(line: 71, column: 17, scope: !2)
!52 = !DILocation(line: 74, column: 13, scope: !2)
!53 = !DILocation(line: 74, scope: !2)
!54 = !DILocation(line: 75, column: 13, scope: !2)
!55 = !DILocation(line: 75, scope: !2)
!56 = !DILocation(line: 77, column: 24, scope: !2)
!57 = !DILocation(line: 83, column: 17, scope: !2)
!58 = !DILocation(line: 83, scope: !2)
!59 = !DILocation(line: 108, column: 9, scope: !2)
!60 = distinct !DISubprogram(name: "Parser.parse_trait_decl", linkageName: "Parser.parse_trait_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69, !70, !71}
!62 = !DILocalVariable(name: "trait_pos", scope: !60, file: !1, line: 119, type: !7)
!63 = !DILocalVariable(name: "name", scope: !60, file: !1, line: 120, type: !7)
!64 = !DILocalVariable(name: "type_params", scope: !60, file: !1, line: 126, type: !7)
!65 = !DILocalVariable(name: "where_clauses", scope: !60, file: !1, line: 127, type: !7)
!66 = !DILocalVariable(name: "methods", scope: !60, file: !1, line: 136, type: !7)
!67 = !DILocalVariable(name: "rb", scope: !60, file: !1, line: 137, type: !7)
!68 = !DILocalVariable(name: "steps", scope: !60, file: !1, line: 138, type: !7)
!69 = !DILocalVariable(name: "before", scope: !60, file: !1, line: 154, type: !7)
!70 = !DILocalVariable(name: "method_pub", scope: !60, file: !1, line: 155, type: !7)
!71 = !DILocalVariable(name: "eff_name", scope: !60, file: !1, line: 163, type: !7)
!72 = !DILocation(line: 119, column: 9, scope: !60)
!73 = !DILocation(line: 119, scope: !60)
!74 = !DILocation(line: 120, column: 9, scope: !60)
!75 = !DILocation(line: 120, scope: !60)
!76 = !DILocation(line: 122, column: 18, scope: !60)
!77 = !DILocation(line: 126, column: 9, scope: !60)
!78 = !DILocation(line: 126, scope: !60)
!79 = !DILocation(line: 127, column: 9, scope: !60)
!80 = !DILocation(line: 127, scope: !60)
!81 = !DILocation(line: 129, column: 27, scope: !60)
!82 = !DILocation(line: 136, column: 9, scope: !60)
!83 = !DILocation(line: 136, scope: !60)
!84 = !DILocation(line: 137, column: 9, scope: !60)
!85 = !DILocation(line: 137, scope: !60)
!86 = !DILocation(line: 138, column: 9, scope: !60)
!87 = !DILocation(line: 138, scope: !60)
!88 = !DILocation(line: 139, column: 9, scope: !60)
!89 = !DILocation(line: 167, column: 17, scope: !60)
!90 = !DILocation(line: 142, column: 17, scope: !60)
!91 = !DILocation(line: 144, column: 19, scope: !60)
!92 = !DILocation(line: 147, column: 17, scope: !60)
!93 = !DILocation(line: 151, column: 17, scope: !60)
!94 = !DILocation(line: 154, column: 13, scope: !60)
!95 = !DILocation(line: 154, scope: !60)
!96 = !DILocation(line: 155, column: 13, scope: !60)
!97 = !DILocation(line: 155, scope: !60)
!98 = !DILocation(line: 157, column: 28, scope: !60)
!99 = !DILocation(line: 163, column: 17, scope: !60)
!100 = !DILocation(line: 163, scope: !60)
!101 = !DILocation(line: 188, column: 9, scope: !60)
!102 = distinct !DISubprogram(name: "Parser.parse_use_decl", linkageName: "Parser.parse_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106, !107, !108}
!104 = !DILocalVariable(name: "use_pos", scope: !102, file: !1, line: 199, type: !7)
!105 = !DILocalVariable(name: "path", scope: !102, file: !1, line: 200, type: !7)
!106 = !DILocalVariable(name: "names", scope: !102, file: !1, line: 201, type: !7)
!107 = !DILocalVariable(name: "path_steps", scope: !102, file: !1, line: 204, type: !7)
!108 = !DILocalVariable(name: "steps", scope: !102, file: !1, line: 222, type: !7)
!109 = !DILocation(line: 199, column: 9, scope: !102)
!110 = !DILocation(line: 199, scope: !102)
!111 = !DILocation(line: 200, column: 9, scope: !102)
!112 = !DILocation(line: 200, scope: !102)
!113 = !DILocation(line: 201, column: 9, scope: !102)
!114 = !DILocation(line: 201, scope: !102)
!115 = !DILocation(line: 204, column: 13, scope: !102)
!116 = !DILocation(line: 204, scope: !102)
!117 = !DILocation(line: 205, column: 13, scope: !102)
!118 = !DILocation(line: 213, column: 28, scope: !102)
!119 = !DILocation(line: 211, column: 21, scope: !102)
!120 = !DILocation(line: 222, column: 13, scope: !102)
!121 = !DILocation(line: 222, scope: !102)
!122 = !DILocation(line: 223, column: 13, scope: !102)
!123 = !DILocation(line: 240, column: 21, scope: !102)
!124 = !DILocation(line: 253, column: 9, scope: !102)
!125 = !DILocation(line: 226, column: 21, scope: !102)
!126 = !DILocation(line: 228, column: 23, scope: !102)
!127 = !DILocation(line: 233, column: 25, scope: !102)
!128 = distinct !DISubprogram(name: "Parser.parse_test_decl", linkageName: "Parser.parse_test_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132}
!130 = !DILocalVariable(name: "test_pos", scope: !128, file: !1, line: 257, type: !7)
!131 = !DILocalVariable(name: "description", scope: !128, file: !1, line: 258, type: !7)
!132 = !DILocalVariable(name: "body", scope: !128, file: !1, line: 265, type: !7)
!133 = !DILocation(line: 257, column: 9, scope: !128)
!134 = !DILocation(line: 257, scope: !128)
!135 = !DILocation(line: 258, column: 9, scope: !128)
!136 = !DILocation(line: 258, scope: !128)
!137 = !DILocation(line: 260, column: 25, scope: !128)
!138 = !DILocation(line: 265, column: 9, scope: !128)
!139 = !DILocation(line: 265, scope: !128)
!140 = !DILocation(line: 267, column: 18, scope: !128)
!141 = !DILocation(line: 271, column: 9, scope: !128)
!142 = distinct !DISubprogram(name: "Parser.parse_type_alias", linkageName: "Parser.parse_type_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145, !146, !147}
!144 = !DILocalVariable(name: "type_pos", scope: !142, file: !1, line: 275, type: !7)
!145 = !DILocalVariable(name: "name", scope: !142, file: !1, line: 276, type: !7)
!146 = !DILocalVariable(name: "type_params", scope: !142, file: !1, line: 282, type: !7)
!147 = !DILocalVariable(name: "type_expr", scope: !142, file: !1, line: 284, type: !7)
!148 = !DILocation(line: 275, column: 9, scope: !142)
!149 = !DILocation(line: 275, scope: !142)
!150 = !DILocation(line: 276, column: 9, scope: !142)
!151 = !DILocation(line: 276, scope: !142)
!152 = !DILocation(line: 278, column: 18, scope: !142)
!153 = !DILocation(line: 282, column: 9, scope: !142)
!154 = !DILocation(line: 282, scope: !142)
!155 = !DILocation(line: 284, column: 9, scope: !142)
!156 = !DILocation(line: 284, scope: !142)
!157 = !DILocation(line: 286, column: 9, scope: !142)
!158 = distinct !DISubprogram(name: "Parser.parse_module_const", linkageName: "Parser.parse_module_const", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162, !163, !164, !165}
!160 = !DILocalVariable(name: "pos", scope: !158, file: !1, line: 296, type: !7)
!161 = !DILocalVariable(name: "name", scope: !158, file: !1, line: 297, type: !7)
!162 = !DILocalVariable(name: "type_name", scope: !158, file: !1, line: 304, type: !7)
!163 = !DILocalVariable(name: "int_value", scope: !158, file: !1, line: 314, type: !7)
!164 = !DILocalVariable(name: "lit", scope: !158, file: !1, line: 318, type: !7)
!165 = !DILocalVariable(name: "lit", scope: !158, file: !1, line: 323, type: !7)
!166 = !DILocation(line: 296, column: 9, scope: !158)
!167 = !DILocation(line: 296, scope: !158)
!168 = !DILocation(line: 297, column: 9, scope: !158)
!169 = !DILocation(line: 297, scope: !158)
!170 = !DILocation(line: 299, column: 18, scope: !158)
!171 = !DILocation(line: 304, column: 9, scope: !158)
!172 = !DILocation(line: 304, scope: !158)
!173 = !DILocation(line: 308, column: 27, scope: !158)
!174 = !DILocation(line: 314, column: 9, scope: !158)
!175 = !DILocation(line: 314, scope: !158)
!176 = !DILocation(line: 330, column: 17, scope: !158)
!177 = !DILocation(line: 336, column: 9, scope: !158)
!178 = !DILocation(line: 318, column: 17, scope: !158)
!179 = !DILocation(line: 318, scope: !158)
!180 = !DILocation(line: 319, column: 27, scope: !158)
!181 = !DILocation(line: 324, column: 31, scope: !158)
!182 = !DILocation(line: 323, column: 21, scope: !158)
!183 = !DILocation(line: 323, scope: !158)
!184 = distinct !DISubprogram(name: "Parser.parse_int_literal", linkageName: "Parser.parse_int_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186, !187, !188, !189, !190, !191}
!186 = !DILocalVariable(name: "val", scope: !184, file: !1, line: 382, type: !7)
!187 = !DILocalVariable(name: "idx", scope: !184, file: !1, line: 383, type: !7)
!188 = !DILocalVariable(name: "prefix", scope: !184, file: !1, line: 386, type: !7)
!189 = !DILocalVariable(name: "ch", scope: !184, file: !1, line: 390, type: !7)
!190 = !DILocalVariable(name: "ch", scope: !184, file: !1, line: 406, type: !7)
!191 = !DILocalVariable(name: "ch", scope: !184, file: !1, line: 416, type: !7)
!192 = !DILocation(line: 378, column: 9, scope: !193)
!193 = distinct !DISubprogram(name: "Parser.parse_module_var", linkageName: "Parser.parse_module_var", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197, !198, !199, !200}
!195 = !DILocalVariable(name: "pos", scope: !193, file: !1, line: 340, type: !7)
!196 = !DILocalVariable(name: "name", scope: !193, file: !1, line: 341, type: !7)
!197 = !DILocalVariable(name: "type_name", scope: !193, file: !1, line: 348, type: !7)
!198 = !DILocalVariable(name: "int_value", scope: !193, file: !1, line: 358, type: !7)
!199 = !DILocalVariable(name: "lit", scope: !193, file: !1, line: 362, type: !7)
!200 = !DILocalVariable(name: "lit", scope: !193, file: !1, line: 367, type: !7)
!201 = !DILocation(line: 382, column: 9, scope: !184)
!202 = !DILocation(line: 382, scope: !184)
!203 = !DILocation(line: 383, column: 9, scope: !184)
!204 = !DILocation(line: 383, scope: !184)
!205 = !DILocation(line: 386, column: 13, scope: !184)
!206 = !DILocation(line: 386, scope: !184)
!207 = !DILocation(line: 412, column: 17, scope: !184)
!208 = !DILocation(line: 415, column: 9, scope: !184)
!209 = !DILocation(line: 388, column: 21, scope: !184)
!210 = !DILocation(line: 389, column: 17, scope: !184)
!211 = !DILocation(line: 400, column: 17, scope: !184)
!212 = !DILocation(line: 390, column: 21, scope: !184)
!213 = !DILocation(line: 390, scope: !184)
!214 = !DILocation(line: 392, column: 29, scope: !184)
!215 = !DILocation(line: 396, column: 29, scope: !184)
!216 = !DILocation(line: 398, column: 25, scope: !184)
!217 = !DILocation(line: 394, column: 29, scope: !184)
!218 = !DILocation(line: 404, column: 21, scope: !184)
!219 = !DILocation(line: 405, column: 17, scope: !184)
!220 = !DILocation(line: 406, column: 21, scope: !184)
!221 = !DILocation(line: 406, scope: !184)
!222 = !DILocation(line: 408, column: 29, scope: !184)
!223 = !DILocation(line: 410, column: 25, scope: !184)
!224 = !DILocation(line: 416, column: 13, scope: !184)
!225 = !DILocation(line: 416, scope: !184)
!226 = !DILocation(line: 422, column: 9, scope: !184)
!227 = !DILocation(line: 418, column: 21, scope: !184)
!228 = !DILocation(line: 420, column: 17, scope: !184)
!229 = distinct !DISubprogram(name: "Parser.skip_to_newline", linkageName: "Parser.skip_to_newline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!230 = !DILocation(line: 426, column: 9, scope: !229)
!231 = !DILocation(line: 340, column: 9, scope: !193)
!232 = !DILocation(line: 340, scope: !193)
!233 = !DILocation(line: 341, column: 9, scope: !193)
!234 = !DILocation(line: 341, scope: !193)
!235 = !DILocation(line: 343, column: 18, scope: !193)
!236 = !DILocation(line: 348, column: 9, scope: !193)
!237 = !DILocation(line: 348, scope: !193)
!238 = !DILocation(line: 352, column: 27, scope: !193)
!239 = !DILocation(line: 358, column: 9, scope: !193)
!240 = !DILocation(line: 358, scope: !193)
!241 = !DILocation(line: 374, column: 17, scope: !193)
!242 = !DILocation(line: 362, column: 17, scope: !193)
!243 = !DILocation(line: 362, scope: !193)
!244 = !DILocation(line: 363, column: 27, scope: !193)
!245 = !DILocation(line: 368, column: 31, scope: !193)
!246 = !DILocation(line: 367, column: 21, scope: !193)
!247 = !DILocation(line: 367, scope: !193)
!248 = distinct !DISubprogram(name: "Parser.skip_top_level_binding", linkageName: "Parser.skip_top_level_binding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !249)
!249 = !{!250, !251}
!250 = !DILocalVariable(name: "depth", scope: !248, file: !1, line: 432, type: !7)
!251 = !DILocalVariable(name: "steps", scope: !248, file: !1, line: 433, type: !7)
!252 = !DILocation(line: 432, column: 9, scope: !248)
!253 = !DILocation(line: 432, scope: !248)
!254 = !DILocation(line: 433, column: 9, scope: !248)
!255 = !DILocation(line: 433, scope: !248)
!256 = !DILocation(line: 434, column: 9, scope: !248)
!257 = !DILocation(line: 454, column: 17, scope: !248)
!258 = !DILocation(line: 437, column: 17, scope: !248)
!259 = !DILocation(line: 439, column: 19, scope: !248)
!260 = !DILocation(line: 441, column: 23, scope: !248)
!261 = !DILocation(line: 443, column: 17, scope: !248)
!262 = !DILocation(line: 449, column: 21, scope: !248)
!263 = !DILocation(line: 447, column: 27, scope: !248)
