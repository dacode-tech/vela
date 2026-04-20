; ModuleID = 'bootstrap/stage2/src/parser/decl_capabilities.vl'
source_filename = "bootstrap/stage2/src/parser/decl_capabilities.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@CAP_MAX_KWARGS = constant i64 16
@.vstr = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected '(' after capabilities\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"kill\00" }>
@.vstr.4 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"capabilities argument list too long\00" }>
@.vstr.5 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"expected ',' between capabilities arguments\00" }>
@.vstr.6 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"expected capabilities argument name\00" }>
@.vstr.7 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"expected ':' or '=' after capabilities argument name\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"profile\00" }>
@.vstr.9 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"duplicate capabilities argument: profile\00" }>
@.vstr.10 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"capabilities profile must be a string literal\00" }>
@.vstr.11 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"capabilities profile must not be empty\00" }>
@.vstr.12 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"on_violation\00" }>
@.vstr.13 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"duplicate capabilities argument: on_violation\00" }>
@.vstr.14 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"capabilities on_violation must be a string literal\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trap\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"kill\00" }>
@.vstr.17 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"capabilities on_violation must be 'trap' or 'kill'\00" }>
@.vstr.18 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"unknown capabilities argument: \00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"expected ')' to close capabilities arguments\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"capabilities annotation requires profile\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"capabilities:profile=\00" }>
@.vstr.25 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c";onv=\00" }>

declare i64 @str_eq(ptr, ptr)

declare i64 @strlen(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @Parser.parse_capabilities_annotation_args(ptr %0, i64 %1) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %at_pos = alloca i64, align 8
  store i64 %1, ptr %at_pos, align 8
  %self1 = load i64, ptr %self, align 8
  %etag = call i64 @TokenKind.LParen()
  %call = call i64 @Parser.check(i64 %self1, i64 %etag)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8
  %at_pos3 = load i64, ptr %at_pos, align 8
  %call4 = call i64 @Parser.error(i64 %self2, i64 %at_pos3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !18
  %call6 = call i64 @Parser.advance(i64 %self5), !dbg !18
  %self7 = load i64, ptr %self, align 8, !dbg !18
  %call8 = call i64 @Parser.skip_newlines(i64 %self7), !dbg !18
  %profile = alloca ptr, align 8, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %profile, align 8, !dbg !19
    #dbg_declare(ptr %profile, !6, !DIExpression(), !20)
  %on_violation = alloca ptr, align 8, !dbg !21
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %on_violation, align 8, !dbg !21
    #dbg_declare(ptr %on_violation, !8, !DIExpression(), !22)
  %seen_profile = alloca i64, align 8, !dbg !23
  store i64 0, ptr %seen_profile, align 8, !dbg !23
    #dbg_declare(ptr %seen_profile, !9, !DIExpression(), !24)
  %seen_on_violation = alloca i64, align 8, !dbg !25
  store i64 0, ptr %seen_on_violation, align 8, !dbg !25
    #dbg_declare(ptr %seen_on_violation, !10, !DIExpression(), !26)
  %had_error = alloca i64, align 8, !dbg !27
  store i64 0, ptr %had_error, align 8, !dbg !27
    #dbg_declare(ptr %had_error, !11, !DIExpression(), !28)
  %first = alloca i64, align 8, !dbg !29
  store i64 1, ptr %first, align 8, !dbg !29
    #dbg_declare(ptr %first, !12, !DIExpression(), !30)
  %iters = alloca i64, align 8, !dbg !31
  store i64 0, ptr %iters, align 8, !dbg !31
    #dbg_declare(ptr %iters, !13, !DIExpression(), !32)
  br label %while.cond, !dbg !33

while.cond:                                       ; preds = %merge125, %merge
  %self9 = load i64, ptr %self, align 8, !dbg !33
  %etag10 = call i64 @TokenKind.RParen(), !dbg !33
  %call11 = call i64 @Parser.check(i64 %self9, i64 %etag10), !dbg !33
  %eq12 = icmp eq i64 %call11, 0, !dbg !33
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !33
  %and.l = trunc i64 %eq.i6413 to i1, !dbg !33
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !33

while.body:                                       ; preds = %and.merge
  %iters19 = load i64, ptr %iters, align 8, !dbg !33
  %ge = icmp sge i64 %iters19, 16, !dbg !33
  %ge.i64 = zext i1 %ge to i64, !dbg !33
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !33
  br i1 %cond20, label %then21, label %else22, !dbg !33

while.end:                                        ; preds = %else171, %then217, %then188, %then175, %then158, %then141, %then128, %else108, %then81, %then69, %then52, %then34, %then21, %and.merge
  %had_error231 = load i64, ptr %had_error, align 8, !dbg !34
  %cond232 = trunc i64 %had_error231 to i1, !dbg !34
  br i1 %cond232, label %then233, label %else234, !dbg !34

and.rhs:                                          ; preds = %while.cond
  %self14 = load i64, ptr %self, align 8, !dbg !33
  %call15 = call i64 @Parser.at_end(i64 %self14), !dbg !33
  %eq16 = icmp eq i64 %call15, 0, !dbg !33
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !33
  %and.r = trunc i64 %eq.i6417 to i1, !dbg !33
  br label %and.merge, !dbg !33

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i6417, %and.rhs ], !dbg !33
  %cond18 = trunc i64 %and to i1, !dbg !33
  br i1 %cond18, label %while.body, label %while.end, !dbg !33

then21:                                           ; preds = %while.body
  %self24 = load i64, ptr %self, align 8, !dbg !33
  %at_pos25 = load i64, ptr %at_pos, align 8, !dbg !33
  %call26 = call i64 @Parser.error(i64 %self24, i64 %at_pos25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !33
  store i64 1, ptr %had_error, align 8, !dbg !35
  br label %while.end, !dbg !36

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !36

merge23:                                          ; preds = %else22, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else22 ], !dbg !36
  %iters27 = load i64, ptr %iters, align 8, !dbg !37
  %add = add i64 %iters27, 1, !dbg !37
  store i64 %add, ptr %iters, align 8, !dbg !37
  %self28 = load i64, ptr %self, align 8, !dbg !37
  %call29 = call i64 @Parser.skip_newlines(i64 %self28), !dbg !37
  %self30 = load i64, ptr %self, align 8, !dbg !37
  %etag31 = call i64 @TokenKind.RParen(), !dbg !37
  %call32 = call i64 @Parser.check(i64 %self30, i64 %etag31), !dbg !37
  %cond33 = trunc i64 %call32 to i1, !dbg !37
  br i1 %cond33, label %then34, label %else35, !dbg !37

post.break:                                       ; No predecessors!
  br label %merge23, !dbg !36

then34:                                           ; preds = %merge23
  br label %while.end, !dbg !38

else35:                                           ; preds = %merge23
  br label %merge36, !dbg !38

merge36:                                          ; preds = %else35, %post.break37
  %ifval38 = phi i64 [ 0, %post.break37 ], [ 0, %else35 ], !dbg !38
  %first39 = load i64, ptr %first, align 8, !dbg !38
  %eq40 = icmp eq i64 %first39, 0, !dbg !38
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !38
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !38
  br i1 %cond42, label %then43, label %else44, !dbg !38

post.break37:                                     ; No predecessors!
  br label %merge36, !dbg !38

then43:                                           ; preds = %merge36
  %self46 = load i64, ptr %self, align 8, !dbg !38
  %etag47 = call i64 @TokenKind.Comma(), !dbg !38
  %call48 = call i64 @Parser.check(i64 %self46, i64 %etag47), !dbg !38
  %eq49 = icmp eq i64 %call48, 0, !dbg !38
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !38
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !38
  br i1 %cond51, label %then52, label %else53, !dbg !38

else44:                                           ; preds = %merge36
  br label %merge45, !dbg !39

merge45:                                          ; preds = %else44, %merge71
  %ifval74 = phi i64 [ %ifval73, %merge71 ], [ 0, %else44 ], !dbg !39
  store i64 0, ptr %first, align 8, !dbg !40
  %self75 = load i64, ptr %self, align 8, !dbg !40
  %etag76 = call i64 @TokenKind.Ident(), !dbg !40
  %call77 = call i64 @Parser.check(i64 %self75, i64 %etag76), !dbg !40
  %eq78 = icmp eq i64 %call77, 0, !dbg !40
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !40
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !40
  br i1 %cond80, label %then81, label %else82, !dbg !40

then52:                                           ; preds = %then43
  %self55 = load i64, ptr %self, align 8, !dbg !38
  %self56 = load i64, ptr %self, align 8, !dbg !38
  %call57 = call i64 @Parser.cur_pos(i64 %self56), !dbg !38
  %call58 = call i64 @Parser.error(i64 %self55, i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !38
  store i64 1, ptr %had_error, align 8, !dbg !41
  br label %while.end, !dbg !42

else53:                                           ; preds = %then43
  br label %merge54, !dbg !42

merge54:                                          ; preds = %else53, %post.break59
  %ifval60 = phi i64 [ 0, %post.break59 ], [ 0, %else53 ], !dbg !42
  %self61 = load i64, ptr %self, align 8, !dbg !42
  %call62 = call i64 @Parser.advance(i64 %self61), !dbg !42
  %self63 = load i64, ptr %self, align 8, !dbg !42
  %call64 = call i64 @Parser.skip_newlines(i64 %self63), !dbg !42
  %self65 = load i64, ptr %self, align 8, !dbg !42
  %etag66 = call i64 @TokenKind.RParen(), !dbg !42
  %call67 = call i64 @Parser.check(i64 %self65, i64 %etag66), !dbg !42
  %cond68 = trunc i64 %call67 to i1, !dbg !42
  br i1 %cond68, label %then69, label %else70, !dbg !42

post.break59:                                     ; No predecessors!
  br label %merge54, !dbg !42

then69:                                           ; preds = %merge54
  br label %while.end, !dbg !39

else70:                                           ; preds = %merge54
  br label %merge71, !dbg !39

merge71:                                          ; preds = %else70, %post.break72
  %ifval73 = phi i64 [ 0, %post.break72 ], [ 0, %else70 ], !dbg !39
  br label %merge45, !dbg !39

post.break72:                                     ; No predecessors!
  br label %merge71, !dbg !39

then81:                                           ; preds = %merge45
  %self84 = load i64, ptr %self, align 8, !dbg !40
  %self85 = load i64, ptr %self, align 8, !dbg !40
  %call86 = call i64 @Parser.cur_pos(i64 %self85), !dbg !40
  %call87 = call i64 @Parser.error(i64 %self84, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !40
  store i64 1, ptr %had_error, align 8, !dbg !43
  br label %while.end, !dbg !44

else82:                                           ; preds = %merge45
  br label %merge83, !dbg !44

merge83:                                          ; preds = %else82, %post.break88
  %ifval89 = phi i64 [ 0, %post.break88 ], [ 0, %else82 ], !dbg !44
  %self90 = load i64, ptr %self, align 8, !dbg !45
  %call91 = call i64 @Parser.cur_pos(i64 %self90), !dbg !45
  %key_pos = alloca i64, align 8, !dbg !45
  store i64 %call91, ptr %key_pos, align 8, !dbg !45
    #dbg_declare(ptr %key_pos, !14, !DIExpression(), !46)
  %self92 = load i64, ptr %self, align 8, !dbg !47
  %call93 = call i64 @Parser.advance_lexeme(i64 %self92), !dbg !47
  %key = alloca i64, align 8, !dbg !47
  store i64 %call93, ptr %key, align 8, !dbg !47
    #dbg_declare(ptr %key, !15, !DIExpression(), !48)
  %self94 = load i64, ptr %self, align 8, !dbg !47
  %etag95 = call i64 @TokenKind.Colon(), !dbg !47
  %call96 = call i64 @Parser.check(i64 %self94, i64 %etag95), !dbg !47
  %cond97 = trunc i64 %call96 to i1, !dbg !47
  br i1 %cond97, label %then98, label %else99, !dbg !47

post.break88:                                     ; No predecessors!
  br label %merge83, !dbg !44

then98:                                           ; preds = %merge83
  %self101 = load i64, ptr %self, align 8, !dbg !47
  %call102 = call i64 @Parser.advance(i64 %self101), !dbg !47
  br label %merge100, !dbg !47

else99:                                           ; preds = %merge83
  %self103 = load i64, ptr %self, align 8, !dbg !47
  %etag104 = call i64 @TokenKind.Assign(), !dbg !47
  %call105 = call i64 @Parser.check(i64 %self103, i64 %etag104), !dbg !47
  %cond106 = trunc i64 %call105 to i1, !dbg !47
  br i1 %cond106, label %then107, label %else108, !dbg !47

merge100:                                         ; preds = %merge109, %then98
  %ifval118 = phi i64 [ %call102, %then98 ], [ %ifval117, %merge109 ], !dbg !49
  %a.ptr = inttoptr i64 %call93 to ptr, !dbg !49
  %call119 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !49
  %eq120 = icmp eq i64 %call119, 1, !dbg !49
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !49
  %cond122 = trunc i64 %eq.i64121 to i1, !dbg !49
  br i1 %cond122, label %then123, label %else124, !dbg !49

then107:                                          ; preds = %else99
  %self110 = load i64, ptr %self, align 8, !dbg !47
  %call111 = call i64 @Parser.advance(i64 %self110), !dbg !47
  br label %merge109, !dbg !47

else108:                                          ; preds = %else99
  %self112 = load i64, ptr %self, align 8, !dbg !47
  %self113 = load i64, ptr %self, align 8, !dbg !47
  %call114 = call i64 @Parser.cur_pos(i64 %self113), !dbg !47
  %call115 = call i64 @Parser.error(i64 %self112, i64 %call114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !47
  store i64 1, ptr %had_error, align 8, !dbg !50
  br label %while.end, !dbg !49

merge109:                                         ; preds = %post.break116, %then107
  %ifval117 = phi i64 [ %call111, %then107 ], [ 0, %post.break116 ], !dbg !49
  br label %merge100, !dbg !49

post.break116:                                    ; No predecessors!
  br label %merge109, !dbg !49

then123:                                          ; preds = %merge100
  %seen_profile126 = load i64, ptr %seen_profile, align 8, !dbg !49
  %cond127 = trunc i64 %seen_profile126 to i1, !dbg !49
  br i1 %cond127, label %then128, label %else129, !dbg !49

else124:                                          ; preds = %merge100
  %a.ptr165 = inttoptr i64 %call93 to ptr, !dbg !51
  %call166 = call i64 @str_eq(ptr %a.ptr165, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !51
  %eq167 = icmp eq i64 %call166, 1, !dbg !51
  %eq.i64168 = zext i1 %eq167 to i64, !dbg !51
  %cond169 = trunc i64 %eq.i64168 to i1, !dbg !51
  br i1 %cond169, label %then170, label %else171, !dbg !51

merge125:                                         ; preds = %merge172, %merge160
  %ifval230 = phi i64 [ %ifval164, %merge160 ], [ %ifval229, %merge172 ], !dbg !34
  br label %while.cond, !dbg !34

then128:                                          ; preds = %then123
  %self131 = load i64, ptr %self, align 8, !dbg !49
  %call132 = call i64 @Parser.error(i64 %self131, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !49
  store i64 1, ptr %had_error, align 8, !dbg !52
  br label %while.end, !dbg !53

else129:                                          ; preds = %then123
  br label %merge130, !dbg !53

merge130:                                         ; preds = %else129, %post.break133
  %ifval134 = phi i64 [ 0, %post.break133 ], [ 0, %else129 ], !dbg !53
  store i64 1, ptr %seen_profile, align 8, !dbg !54
  %self135 = load i64, ptr %self, align 8, !dbg !54
  %etag136 = call i64 @TokenKind.StringLit(), !dbg !54
  %call137 = call i64 @Parser.check(i64 %self135, i64 %etag136), !dbg !54
  %eq138 = icmp eq i64 %call137, 0, !dbg !54
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !54
  %cond140 = trunc i64 %eq.i64139 to i1, !dbg !54
  br i1 %cond140, label %then141, label %else142, !dbg !54

post.break133:                                    ; No predecessors!
  br label %merge130, !dbg !53

then141:                                          ; preds = %merge130
  %self144 = load i64, ptr %self, align 8, !dbg !54
  %self145 = load i64, ptr %self, align 8, !dbg !54
  %call146 = call i64 @Parser.cur_pos(i64 %self145), !dbg !54
  %call147 = call i64 @Parser.error(i64 %self144, i64 %call146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !54
  store i64 1, ptr %had_error, align 8, !dbg !55
  br label %while.end, !dbg !56

else142:                                          ; preds = %merge130
  br label %merge143, !dbg !56

merge143:                                         ; preds = %else142, %post.break148
  %ifval149 = phi i64 [ 0, %post.break148 ], [ 0, %else142 ], !dbg !56
  %self150 = load i64, ptr %self, align 8, !dbg !57
  %call151 = call i64 @Parser.parse_string_content(i64 %self150), !dbg !57
  store i64 %call151, ptr %profile, align 8, !dbg !57
  %profile152 = load ptr, ptr %profile, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %profile152 to i64, !dbg !57
  %a.ptr153 = inttoptr i64 %v.i64 to ptr, !dbg !57
  %call154 = call i64 @strlen(ptr %a.ptr153), !dbg !57
  %eq155 = icmp eq i64 %call154, 0, !dbg !57
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !57
  %cond157 = trunc i64 %eq.i64156 to i1, !dbg !57
  br i1 %cond157, label %then158, label %else159, !dbg !57

post.break148:                                    ; No predecessors!
  br label %merge143, !dbg !56

then158:                                          ; preds = %merge143
  %self161 = load i64, ptr %self, align 8, !dbg !57
  %call162 = call i64 @Parser.error(i64 %self161, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !57
  store i64 1, ptr %had_error, align 8, !dbg !58
  br label %while.end, !dbg !51

else159:                                          ; preds = %merge143
  br label %merge160, !dbg !51

merge160:                                         ; preds = %else159, %post.break163
  %ifval164 = phi i64 [ 0, %post.break163 ], [ 0, %else159 ], !dbg !51
  br label %merge125, !dbg !51

post.break163:                                    ; No predecessors!
  br label %merge160, !dbg !51

then170:                                          ; preds = %else124
  %seen_on_violation173 = load i64, ptr %seen_on_violation, align 8, !dbg !51
  %cond174 = trunc i64 %seen_on_violation173 to i1, !dbg !51
  br i1 %cond174, label %then175, label %else176, !dbg !51

else171:                                          ; preds = %else124
  %self224 = load i64, ptr %self, align 8, !dbg !59
  %a.ptr225 = inttoptr i64 %call93 to ptr, !dbg !59
  %call226 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), ptr %a.ptr225), !dbg !59
  %r.nat = ptrtoint ptr %call226 to i64, !dbg !59
  %call227 = call i64 @Parser.error(i64 %self224, i64 %call91, i64 %r.nat), !dbg !59
  store i64 1, ptr %had_error, align 8, !dbg !60
  br label %while.end, !dbg !34

merge172:                                         ; preds = %post.break228, %merge219
  %ifval229 = phi i64 [ %ifval223, %merge219 ], [ 0, %post.break228 ], !dbg !34
  br label %merge125, !dbg !34

then175:                                          ; preds = %then170
  %self178 = load i64, ptr %self, align 8, !dbg !51
  %call179 = call i64 @Parser.error(i64 %self178, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !51
  store i64 1, ptr %had_error, align 8, !dbg !61
  br label %while.end, !dbg !62

else176:                                          ; preds = %then170
  br label %merge177, !dbg !62

merge177:                                         ; preds = %else176, %post.break180
  %ifval181 = phi i64 [ 0, %post.break180 ], [ 0, %else176 ], !dbg !62
  store i64 1, ptr %seen_on_violation, align 8, !dbg !63
  %self182 = load i64, ptr %self, align 8, !dbg !63
  %etag183 = call i64 @TokenKind.StringLit(), !dbg !63
  %call184 = call i64 @Parser.check(i64 %self182, i64 %etag183), !dbg !63
  %eq185 = icmp eq i64 %call184, 0, !dbg !63
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !63
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !63
  br i1 %cond187, label %then188, label %else189, !dbg !63

post.break180:                                    ; No predecessors!
  br label %merge177, !dbg !62

then188:                                          ; preds = %merge177
  %self191 = load i64, ptr %self, align 8, !dbg !63
  %self192 = load i64, ptr %self, align 8, !dbg !63
  %call193 = call i64 @Parser.cur_pos(i64 %self192), !dbg !63
  %call194 = call i64 @Parser.error(i64 %self191, i64 %call193, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !63
  store i64 1, ptr %had_error, align 8, !dbg !64
  br label %while.end, !dbg !65

else189:                                          ; preds = %merge177
  br label %merge190, !dbg !65

merge190:                                         ; preds = %else189, %post.break195
  %ifval196 = phi i64 [ 0, %post.break195 ], [ 0, %else189 ], !dbg !65
  %self197 = load i64, ptr %self, align 8, !dbg !66
  %call198 = call i64 @Parser.parse_string_content(i64 %self197), !dbg !66
  store i64 %call198, ptr %on_violation, align 8, !dbg !66
  %on_violation199 = load ptr, ptr %on_violation, align 8, !dbg !66
  %v.i64200 = ptrtoint ptr %on_violation199 to i64, !dbg !66
  %a.ptr201 = inttoptr i64 %v.i64200 to ptr, !dbg !66
  %call202 = call i64 @str_eq(ptr %a.ptr201, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !66
  %eq203 = icmp eq i64 %call202, 0, !dbg !66
  %eq.i64204 = zext i1 %eq203 to i64, !dbg !66
  %and.l205 = trunc i64 %eq.i64204 to i1, !dbg !66
  br i1 %and.l205, label %and.rhs206, label %and.merge207, !dbg !66

post.break195:                                    ; No predecessors!
  br label %merge190, !dbg !65

and.rhs206:                                       ; preds = %merge190
  %on_violation208 = load ptr, ptr %on_violation, align 8, !dbg !66
  %v.i64209 = ptrtoint ptr %on_violation208 to i64, !dbg !66
  %a.ptr210 = inttoptr i64 %v.i64209 to ptr, !dbg !66
  %call211 = call i64 @str_eq(ptr %a.ptr210, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !66
  %eq212 = icmp eq i64 %call211, 0, !dbg !66
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !66
  %and.r214 = trunc i64 %eq.i64213 to i1, !dbg !66
  br label %and.merge207, !dbg !66

and.merge207:                                     ; preds = %and.rhs206, %merge190
  %and215 = phi i64 [ 0, %merge190 ], [ %eq.i64213, %and.rhs206 ], !dbg !66
  %cond216 = trunc i64 %and215 to i1, !dbg !66
  br i1 %cond216, label %then217, label %else218, !dbg !66

then217:                                          ; preds = %and.merge207
  %self220 = load i64, ptr %self, align 8, !dbg !66
  %call221 = call i64 @Parser.error(i64 %self220, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !66
  store i64 1, ptr %had_error, align 8, !dbg !67
  br label %while.end, !dbg !59

else218:                                          ; preds = %and.merge207
  br label %merge219, !dbg !59

merge219:                                         ; preds = %else218, %post.break222
  %ifval223 = phi i64 [ 0, %post.break222 ], [ 0, %else218 ], !dbg !59
  br label %merge172, !dbg !59

post.break222:                                    ; No predecessors!
  br label %merge219, !dbg !59

post.break228:                                    ; No predecessors!
  br label %merge172, !dbg !34

then233:                                          ; preds = %while.end
  %skip = alloca i64, align 8, !dbg !68
  store i64 0, ptr %skip, align 8, !dbg !68
    #dbg_declare(ptr %skip, !16, !DIExpression(), !69)
  br label %while.cond236, !dbg !70

else234:                                          ; preds = %while.end
  br label %merge235, !dbg !71

merge235:                                         ; preds = %else234
  %self274 = load i64, ptr %self, align 8, !dbg !71
  %etag275 = call i64 @TokenKind.RParen(), !dbg !71
  %call276 = call i64 @Parser.check(i64 %self274, i64 %etag275), !dbg !71
  %eq277 = icmp eq i64 %call276, 0, !dbg !71
  %eq.i64278 = zext i1 %eq277 to i64, !dbg !71
  %cond279 = trunc i64 %eq.i64278 to i1, !dbg !71
  br i1 %cond279, label %then280, label %else281, !dbg !71

while.cond236:                                    ; preds = %while.body237, %then233
  %self239 = load i64, ptr %self, align 8, !dbg !70
  %etag240 = call i64 @TokenKind.RParen(), !dbg !70
  %call241 = call i64 @Parser.check(i64 %self239, i64 %etag240), !dbg !70
  %eq242 = icmp eq i64 %call241, 0, !dbg !70
  %eq.i64243 = zext i1 %eq242 to i64, !dbg !70
  %and.l244 = trunc i64 %eq.i64243 to i1, !dbg !70
  br i1 %and.l244, label %and.rhs245, label %and.merge246, !dbg !70

while.body237:                                    ; preds = %and.merge255
  %self260 = load i64, ptr %self, align 8, !dbg !70
  %call261 = call i64 @Parser.advance(i64 %self260), !dbg !70
  %skip262 = load i64, ptr %skip, align 8, !dbg !72
  %add263 = add i64 %skip262, 1, !dbg !72
  store i64 %add263, ptr %skip, align 8, !dbg !72
  br label %while.cond236, !dbg !72

while.end238:                                     ; preds = %and.merge255
  %self264 = load i64, ptr %self, align 8, !dbg !72
  %etag265 = call i64 @TokenKind.RParen(), !dbg !72
  %call266 = call i64 @Parser.check(i64 %self264, i64 %etag265), !dbg !72
  %cond267 = trunc i64 %call266 to i1, !dbg !72
  br i1 %cond267, label %then268, label %else269, !dbg !72

and.rhs245:                                       ; preds = %while.cond236
  %self247 = load i64, ptr %self, align 8, !dbg !70
  %call248 = call i64 @Parser.at_end(i64 %self247), !dbg !70
  %eq249 = icmp eq i64 %call248, 0, !dbg !70
  %eq.i64250 = zext i1 %eq249 to i64, !dbg !70
  %and.r251 = trunc i64 %eq.i64250 to i1, !dbg !70
  br label %and.merge246, !dbg !70

and.merge246:                                     ; preds = %and.rhs245, %while.cond236
  %and252 = phi i64 [ 0, %while.cond236 ], [ %eq.i64250, %and.rhs245 ], !dbg !70
  %and.l253 = trunc i64 %and252 to i1, !dbg !70
  br i1 %and.l253, label %and.rhs254, label %and.merge255, !dbg !70

and.rhs254:                                       ; preds = %and.merge246
  %skip256 = load i64, ptr %skip, align 8, !dbg !70
  %lt = icmp slt i64 %skip256, 256, !dbg !70
  %lt.i64 = zext i1 %lt to i64, !dbg !70
  %and.r257 = trunc i64 %lt.i64 to i1, !dbg !70
  br label %and.merge255, !dbg !70

and.merge255:                                     ; preds = %and.rhs254, %and.merge246
  %and258 = phi i64 [ 0, %and.merge246 ], [ %lt.i64, %and.rhs254 ], !dbg !70
  %cond259 = trunc i64 %and258 to i1, !dbg !70
  br i1 %cond259, label %while.body237, label %while.end238, !dbg !70

then268:                                          ; preds = %while.end238
  %self271 = load i64, ptr %self, align 8, !dbg !72
  %call272 = call i64 @Parser.advance(i64 %self271), !dbg !72
  br label %merge270, !dbg !72

else269:                                          ; preds = %while.end238
  br label %merge270, !dbg !72

merge270:                                         ; preds = %else269, %then268
  %ifval273 = phi i64 [ %call272, %then268 ], [ 0, %else269 ], !dbg !72
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !71

then280:                                          ; preds = %merge235
  %self283 = load i64, ptr %self, align 8, !dbg !71
  %at_pos284 = load i64, ptr %at_pos, align 8, !dbg !71
  %call285 = call i64 @Parser.error(i64 %self283, i64 %at_pos284, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !73

else281:                                          ; preds = %merge235
  br label %merge282, !dbg !73

merge282:                                         ; preds = %else281
  %self286 = load i64, ptr %self, align 8, !dbg !73
  %call287 = call i64 @Parser.advance(i64 %self286), !dbg !73
  %seen_profile288 = load i64, ptr %seen_profile, align 8, !dbg !73
  %eq289 = icmp eq i64 %seen_profile288, 0, !dbg !73
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !73
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !73
  br i1 %cond291, label %then292, label %else293, !dbg !73

then292:                                          ; preds = %merge282
  %self295 = load i64, ptr %self, align 8, !dbg !73
  %at_pos296 = load i64, ptr %at_pos, align 8, !dbg !73
  %call297 = call i64 @Parser.error(i64 %self295, i64 %at_pos296, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !74

else293:                                          ; preds = %merge282
  br label %merge294, !dbg !74

merge294:                                         ; preds = %else293
  %s = alloca ptr, align 8, !dbg !75
  %profile298 = load ptr, ptr %profile, align 8, !dbg !75
  %v.i64299 = ptrtoint ptr %profile298 to i64, !dbg !75
  %a.ptr300 = inttoptr i64 %v.i64299 to ptr, !dbg !75
  %call301 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr300), !dbg !75
  %r.nat302 = ptrtoint ptr %call301 to i64, !dbg !75
  store i64 %r.nat302, ptr %s, align 8, !dbg !75
    #dbg_declare(ptr %s, !17, !DIExpression(), !76)
  %s303 = load ptr, ptr %s, align 8, !dbg !77
  %v.i64304 = ptrtoint ptr %s303 to i64, !dbg !77
  %a.ptr305 = inttoptr i64 %v.i64304 to ptr, !dbg !77
  %call306 = call ptr @__vela_string_concat(ptr %a.ptr305, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !77
  %r.nat307 = ptrtoint ptr %call306 to i64, !dbg !77
  store i64 %r.nat307, ptr %s, align 8, !dbg !77
  %s308 = load ptr, ptr %s, align 8, !dbg !78
  %v.i64309 = ptrtoint ptr %s308 to i64, !dbg !78
  %on_violation310 = load ptr, ptr %on_violation, align 8, !dbg !78
  %v.i64311 = ptrtoint ptr %on_violation310 to i64, !dbg !78
  %a.ptr312 = inttoptr i64 %v.i64309 to ptr, !dbg !78
  %a.ptr313 = inttoptr i64 %v.i64311 to ptr, !dbg !78
  %call314 = call ptr @__vela_string_concat(ptr %a.ptr312, ptr %a.ptr313), !dbg !78
  %r.nat315 = ptrtoint ptr %call314 to i64, !dbg !78
  store i64 %r.nat315, ptr %s, align 8, !dbg !78
  %s316 = load ptr, ptr %s, align 8, !dbg !79
  %v.i64317 = ptrtoint ptr %s316 to i64, !dbg !79
  %ret.ptr = inttoptr i64 %v.i64317 to ptr, !dbg !79
  ret ptr %ret.ptr, !dbg !79
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.LParen()

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @TokenKind.RParen()

declare i64 @Parser.at_end(i64)

declare i64 @TokenKind.Comma()

declare i64 @Parser.cur_pos(i64)

declare i64 @TokenKind.Ident()

declare i64 @Parser.advance_lexeme(i64)

declare i64 @TokenKind.Colon()

declare i64 @TokenKind.Assign()

declare i64 @TokenKind.StringLit()

declare i64 @Parser.parse_string_content(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl_capabilities.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_capabilities_annotation_args", linkageName: "Parser.parse_capabilities_annotation_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17}
!6 = !DILocalVariable(name: "profile", scope: !2, file: !1, line: 30, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "on_violation", scope: !2, file: !1, line: 31, type: !7)
!9 = !DILocalVariable(name: "seen_profile", scope: !2, file: !1, line: 33, type: !7)
!10 = !DILocalVariable(name: "seen_on_violation", scope: !2, file: !1, line: 34, type: !7)
!11 = !DILocalVariable(name: "had_error", scope: !2, file: !1, line: 36, type: !7)
!12 = !DILocalVariable(name: "first", scope: !2, file: !1, line: 37, type: !7)
!13 = !DILocalVariable(name: "iters", scope: !2, file: !1, line: 38, type: !7)
!14 = !DILocalVariable(name: "key_pos", scope: !2, file: !1, line: 67, type: !7)
!15 = !DILocalVariable(name: "key", scope: !2, file: !1, line: 68, type: !7)
!16 = !DILocalVariable(name: "skip", scope: !2, file: !1, line: 124, type: !7)
!17 = !DILocalVariable(name: "s", scope: !2, file: !1, line: 144, type: !7)
!18 = !DILocation(line: 25, column: 13, scope: !2)
!19 = !DILocation(line: 30, column: 9, scope: !2)
!20 = !DILocation(line: 30, scope: !2)
!21 = !DILocation(line: 31, column: 9, scope: !2)
!22 = !DILocation(line: 31, scope: !2)
!23 = !DILocation(line: 33, column: 9, scope: !2)
!24 = !DILocation(line: 33, scope: !2)
!25 = !DILocation(line: 34, column: 9, scope: !2)
!26 = !DILocation(line: 34, scope: !2)
!27 = !DILocation(line: 36, column: 9, scope: !2)
!28 = !DILocation(line: 36, scope: !2)
!29 = !DILocation(line: 37, column: 9, scope: !2)
!30 = !DILocation(line: 37, scope: !2)
!31 = !DILocation(line: 38, column: 9, scope: !2)
!32 = !DILocation(line: 38, scope: !2)
!33 = !DILocation(line: 40, column: 9, scope: !2)
!34 = !DILocation(line: 119, column: 17, scope: !2)
!35 = !DILocation(line: 43, column: 27, scope: !2)
!36 = !DILocation(line: 44, column: 17, scope: !2)
!37 = !DILocation(line: 46, column: 19, scope: !2)
!38 = !DILocation(line: 48, column: 47, scope: !2)
!39 = !DILocation(line: 58, column: 51, scope: !2)
!40 = !DILocation(line: 60, column: 19, scope: !2)
!41 = !DILocation(line: 53, column: 31, scope: !2)
!42 = !DILocation(line: 54, column: 21, scope: !2)
!43 = !DILocation(line: 64, column: 27, scope: !2)
!44 = !DILocation(line: 65, column: 17, scope: !2)
!45 = !DILocation(line: 67, column: 13, scope: !2)
!46 = !DILocation(line: 67, scope: !2)
!47 = !DILocation(line: 68, column: 13, scope: !2)
!48 = !DILocation(line: 68, scope: !2)
!49 = !DILocation(line: 77, column: 17, scope: !2)
!50 = !DILocation(line: 76, column: 27, scope: !2)
!51 = !DILocation(line: 96, column: 21, scope: !2)
!52 = !DILocation(line: 83, column: 31, scope: !2)
!53 = !DILocation(line: 84, column: 21, scope: !2)
!54 = !DILocation(line: 86, column: 30, scope: !2)
!55 = !DILocation(line: 89, column: 31, scope: !2)
!56 = !DILocation(line: 90, column: 21, scope: !2)
!57 = !DILocation(line: 92, column: 25, scope: !2)
!58 = !DILocation(line: 95, column: 31, scope: !2)
!59 = !DILocation(line: 114, column: 21, scope: !2)
!60 = !DILocation(line: 118, column: 27, scope: !2)
!61 = !DILocation(line: 101, column: 31, scope: !2)
!62 = !DILocation(line: 102, column: 21, scope: !2)
!63 = !DILocation(line: 104, column: 35, scope: !2)
!64 = !DILocation(line: 107, column: 31, scope: !2)
!65 = !DILocation(line: 108, column: 21, scope: !2)
!66 = !DILocation(line: 110, column: 30, scope: !2)
!67 = !DILocation(line: 113, column: 31, scope: !2)
!68 = !DILocation(line: 124, column: 13, scope: !2)
!69 = !DILocation(line: 124, scope: !2)
!70 = !DILocation(line: 125, column: 13, scope: !2)
!71 = !DILocation(line: 130, column: 13, scope: !2)
!72 = !DILocation(line: 127, column: 22, scope: !2)
!73 = !DILocation(line: 135, column: 13, scope: !2)
!74 = !DILocation(line: 141, column: 13, scope: !2)
!75 = !DILocation(line: 144, column: 9, scope: !2)
!76 = !DILocation(line: 144, scope: !2)
!77 = !DILocation(line: 145, column: 11, scope: !2)
!78 = !DILocation(line: 146, column: 11, scope: !2)
!79 = !DILocation(line: 147, column: 9, scope: !2)
