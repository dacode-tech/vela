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

declare i64 @str_eq(i64, i64)

declare i64 @strlen(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @Parser.parse_capabilities_annotation_args(i64 %0, i64 %1) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %at_pos = alloca i64, align 8
  store i64 %1, ptr %at_pos, align 8
  %self1 = load i64, ptr %self, align 8, !tbaa !18
  %call = call i64 @Parser.check(i64 %self1, i64 53)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !tbaa !18
  %at_pos3 = load i64, ptr %at_pos, align 8, !tbaa !18
  %call4 = call i64 @Parser.error(i64 %self2, i64 %at_pos3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !22, !tbaa !18
  %call6 = call i64 @Parser.advance(i64 %self5), !dbg !22
  %self7 = load i64, ptr %self, align 8, !dbg !22, !tbaa !18
  %call8 = call i64 @Parser.skip_newlines(i64 %self7), !dbg !22
  %profile = alloca i64, align 8, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %profile, align 8, !dbg !23, !tbaa !18
    #dbg_declare(ptr %profile, !6, !DIExpression(), !24)
  %on_violation = alloca i64, align 8, !dbg !25
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %on_violation, align 8, !dbg !25, !tbaa !18
    #dbg_declare(ptr %on_violation, !8, !DIExpression(), !26)
  %seen_profile = alloca i64, align 8, !dbg !27
  store i64 0, ptr %seen_profile, align 8, !dbg !27, !tbaa !18
    #dbg_declare(ptr %seen_profile, !9, !DIExpression(), !28)
  %seen_on_violation = alloca i64, align 8, !dbg !29
  store i64 0, ptr %seen_on_violation, align 8, !dbg !29, !tbaa !18
    #dbg_declare(ptr %seen_on_violation, !10, !DIExpression(), !30)
  %had_error = alloca i64, align 8, !dbg !31
  store i64 0, ptr %had_error, align 8, !dbg !31, !tbaa !18
    #dbg_declare(ptr %had_error, !11, !DIExpression(), !32)
  %first = alloca i64, align 8, !dbg !33
  store i64 1, ptr %first, align 8, !dbg !33, !tbaa !18
    #dbg_declare(ptr %first, !12, !DIExpression(), !34)
  %iters = alloca i64, align 8, !dbg !35
  store i64 0, ptr %iters, align 8, !dbg !35, !tbaa !18
    #dbg_declare(ptr %iters, !13, !DIExpression(), !36)
  br label %while.cond, !dbg !37

while.cond:                                       ; preds = %merge118, %merge
  %self9 = load i64, ptr %self, align 8, !dbg !37, !tbaa !18
  %call10 = call i64 @Parser.check(i64 %self9, i64 54), !dbg !37
  %eq11 = icmp eq i64 %call10, 0, !dbg !37
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !37
  %and.l = trunc i64 %eq.i6412 to i1, !dbg !37
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !37

while.body:                                       ; preds = %and.merge
  %iters18 = load i64, ptr %iters, align 8, !dbg !37, !tbaa !18
  %ge = icmp sge i64 %iters18, 16, !dbg !37
  %ge.i64 = zext i1 %ge to i64, !dbg !37
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !37
  br i1 %cond19, label %then20, label %else21, !dbg !37

while.end:                                        ; preds = %else161, %then202, %then177, %then165, %then149, %then133, %then121, %else101, %then76, %then65, %then49, %then32, %then20, %and.merge
  %had_error215 = load i64, ptr %had_error, align 8, !dbg !38, !tbaa !18
  %cond216 = trunc i64 %had_error215 to i1, !dbg !38
  br i1 %cond216, label %then217, label %else218, !dbg !38

and.rhs:                                          ; preds = %while.cond
  %self13 = load i64, ptr %self, align 8, !dbg !37, !tbaa !18
  %call14 = call i64 @Parser.at_end(i64 %self13), !dbg !37
  %eq15 = icmp eq i64 %call14, 0, !dbg !37
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !37
  %and.r = trunc i64 %eq.i6416 to i1, !dbg !37
  br label %and.merge, !dbg !37

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i6416, %and.rhs ], !dbg !37
  %cond17 = trunc i64 %and to i1, !dbg !37
  br i1 %cond17, label %while.body, label %while.end, !dbg !37

then20:                                           ; preds = %while.body
  %self23 = load i64, ptr %self, align 8, !dbg !37, !tbaa !18
  %at_pos24 = load i64, ptr %at_pos, align 8, !dbg !37, !tbaa !18
  %call25 = call i64 @Parser.error(i64 %self23, i64 %at_pos24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !37
  store i64 1, ptr %had_error, align 8, !dbg !39, !tbaa !18
  br label %while.end, !dbg !40

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !40

merge22:                                          ; preds = %else21, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else21 ], !dbg !40
  %iters26 = load i64, ptr %iters, align 8, !dbg !41, !tbaa !18
  %add = add i64 %iters26, 1, !dbg !41
  store i64 %add, ptr %iters, align 8, !dbg !41, !tbaa !18
  %self27 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call28 = call i64 @Parser.skip_newlines(i64 %self27), !dbg !41
  %self29 = load i64, ptr %self, align 8, !dbg !41, !tbaa !18
  %call30 = call i64 @Parser.check(i64 %self29, i64 54), !dbg !41
  %cond31 = trunc i64 %call30 to i1, !dbg !41
  br i1 %cond31, label %then32, label %else33, !dbg !41

post.break:                                       ; No predecessors!
  br label %merge22, !dbg !40

then32:                                           ; preds = %merge22
  br label %while.end, !dbg !42

else33:                                           ; preds = %merge22
  br label %merge34, !dbg !42

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !42
  %first37 = load i64, ptr %first, align 8, !dbg !42, !tbaa !18
  %eq38 = icmp eq i64 %first37, 0, !dbg !42
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !42
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !42
  br i1 %cond40, label %then41, label %else42, !dbg !42

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !42

then41:                                           ; preds = %merge34
  %self44 = load i64, ptr %self, align 8, !dbg !42, !tbaa !18
  %call45 = call i64 @Parser.check(i64 %self44, i64 59), !dbg !42
  %eq46 = icmp eq i64 %call45, 0, !dbg !42
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !42
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !42
  br i1 %cond48, label %then49, label %else50, !dbg !42

else42:                                           ; preds = %merge34
  br label %merge43, !dbg !43

merge43:                                          ; preds = %else42, %merge67
  %ifval70 = phi i64 [ %ifval69, %merge67 ], [ 0, %else42 ], !dbg !43
  store i64 0, ptr %first, align 8, !dbg !44, !tbaa !18
  %self71 = load i64, ptr %self, align 8, !dbg !44, !tbaa !18
  %call72 = call i64 @Parser.check(i64 %self71, i64 3), !dbg !44
  %eq73 = icmp eq i64 %call72, 0, !dbg !44
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !44
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !44
  br i1 %cond75, label %then76, label %else77, !dbg !44

then49:                                           ; preds = %then41
  %self52 = load i64, ptr %self, align 8, !dbg !42, !tbaa !18
  %self53 = load i64, ptr %self, align 8, !dbg !42, !tbaa !18
  %call54 = call i64 @Parser.cur_pos(i64 %self53), !dbg !42
  %call55 = call i64 @Parser.error(i64 %self52, i64 %call54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !42
  store i64 1, ptr %had_error, align 8, !dbg !45, !tbaa !18
  br label %while.end, !dbg !46

else50:                                           ; preds = %then41
  br label %merge51, !dbg !46

merge51:                                          ; preds = %else50, %post.break56
  %ifval57 = phi i64 [ 0, %post.break56 ], [ 0, %else50 ], !dbg !46
  %self58 = load i64, ptr %self, align 8, !dbg !46, !tbaa !18
  %call59 = call i64 @Parser.advance(i64 %self58), !dbg !46
  %self60 = load i64, ptr %self, align 8, !dbg !46, !tbaa !18
  %call61 = call i64 @Parser.skip_newlines(i64 %self60), !dbg !46
  %self62 = load i64, ptr %self, align 8, !dbg !46, !tbaa !18
  %call63 = call i64 @Parser.check(i64 %self62, i64 54), !dbg !46
  %cond64 = trunc i64 %call63 to i1, !dbg !46
  br i1 %cond64, label %then65, label %else66, !dbg !46

post.break56:                                     ; No predecessors!
  br label %merge51, !dbg !46

then65:                                           ; preds = %merge51
  br label %while.end, !dbg !43

else66:                                           ; preds = %merge51
  br label %merge67, !dbg !43

merge67:                                          ; preds = %else66, %post.break68
  %ifval69 = phi i64 [ 0, %post.break68 ], [ 0, %else66 ], !dbg !43
  br label %merge43, !dbg !43

post.break68:                                     ; No predecessors!
  br label %merge67, !dbg !43

then76:                                           ; preds = %merge43
  %self79 = load i64, ptr %self, align 8, !dbg !44, !tbaa !18
  %self80 = load i64, ptr %self, align 8, !dbg !44, !tbaa !18
  %call81 = call i64 @Parser.cur_pos(i64 %self80), !dbg !44
  %call82 = call i64 @Parser.error(i64 %self79, i64 %call81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !44
  store i64 1, ptr %had_error, align 8, !dbg !47, !tbaa !18
  br label %while.end, !dbg !48

else77:                                           ; preds = %merge43
  br label %merge78, !dbg !48

merge78:                                          ; preds = %else77, %post.break83
  %ifval84 = phi i64 [ 0, %post.break83 ], [ 0, %else77 ], !dbg !48
  %self85 = load i64, ptr %self, align 8, !dbg !49, !tbaa !18
  %call86 = call i64 @Parser.cur_pos(i64 %self85), !dbg !49
  %key_pos = alloca i64, align 8, !dbg !49
  store i64 %call86, ptr %key_pos, align 8, !dbg !49
    #dbg_declare(ptr %key_pos, !14, !DIExpression(), !50)
  %self87 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %call88 = call i64 @Parser.advance_lexeme(i64 %self87), !dbg !51
  %key = alloca i64, align 8, !dbg !51
  store i64 %call88, ptr %key, align 8, !dbg !51
    #dbg_declare(ptr %key, !15, !DIExpression(), !52)
  %self89 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %call90 = call i64 @Parser.check(i64 %self89, i64 61), !dbg !51
  %cond91 = trunc i64 %call90 to i1, !dbg !51
  br i1 %cond91, label %then92, label %else93, !dbg !51

post.break83:                                     ; No predecessors!
  br label %merge78, !dbg !48

then92:                                           ; preds = %merge78
  %self95 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %call96 = call i64 @Parser.advance(i64 %self95), !dbg !51
  br label %merge94, !dbg !51

else93:                                           ; preds = %merge78
  %self97 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %call98 = call i64 @Parser.check(i64 %self97, i64 66), !dbg !51
  %cond99 = trunc i64 %call98 to i1, !dbg !51
  br i1 %cond99, label %then100, label %else101, !dbg !51

merge94:                                          ; preds = %merge102, %then92
  %ifval111 = phi i64 [ %call96, %then92 ], [ %ifval110, %merge102 ], !dbg !53
  %call112 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !53
  %eq113 = icmp eq i64 %call112, 1, !dbg !53
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !53
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !53
  br i1 %cond115, label %then116, label %else117, !dbg !53

then100:                                          ; preds = %else93
  %self103 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %call104 = call i64 @Parser.advance(i64 %self103), !dbg !51
  br label %merge102, !dbg !51

else101:                                          ; preds = %else93
  %self105 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %self106 = load i64, ptr %self, align 8, !dbg !51, !tbaa !18
  %call107 = call i64 @Parser.cur_pos(i64 %self106), !dbg !51
  %call108 = call i64 @Parser.error(i64 %self105, i64 %call107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !51
  store i64 1, ptr %had_error, align 8, !dbg !54, !tbaa !18
  br label %while.end, !dbg !53

merge102:                                         ; preds = %post.break109, %then100
  %ifval110 = phi i64 [ %call104, %then100 ], [ 0, %post.break109 ], !dbg !53
  br label %merge94, !dbg !53

post.break109:                                    ; No predecessors!
  br label %merge102, !dbg !53

then116:                                          ; preds = %merge94
  %seen_profile119 = load i64, ptr %seen_profile, align 8, !dbg !53, !tbaa !18
  %cond120 = trunc i64 %seen_profile119 to i1, !dbg !53
  br i1 %cond120, label %then121, label %else122, !dbg !53

else117:                                          ; preds = %merge94
  %call156 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !55
  %eq157 = icmp eq i64 %call156, 1, !dbg !55
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !55
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !55
  br i1 %cond159, label %then160, label %else161, !dbg !55

merge118:                                         ; preds = %merge162, %merge151
  %ifval214 = phi i64 [ %ifval155, %merge151 ], [ %ifval213, %merge162 ], !dbg !38
  br label %while.cond, !dbg !38

then121:                                          ; preds = %then116
  %self124 = load i64, ptr %self, align 8, !dbg !53, !tbaa !18
  %call125 = call i64 @Parser.error(i64 %self124, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !53
  store i64 1, ptr %had_error, align 8, !dbg !56, !tbaa !18
  br label %while.end, !dbg !57

else122:                                          ; preds = %then116
  br label %merge123, !dbg !57

merge123:                                         ; preds = %else122, %post.break126
  %ifval127 = phi i64 [ 0, %post.break126 ], [ 0, %else122 ], !dbg !57
  store i64 1, ptr %seen_profile, align 8, !dbg !58, !tbaa !18
  %self128 = load i64, ptr %self, align 8, !dbg !58, !tbaa !18
  %call129 = call i64 @Parser.check(i64 %self128, i64 6), !dbg !58
  %eq130 = icmp eq i64 %call129, 0, !dbg !58
  %eq.i64131 = zext i1 %eq130 to i64, !dbg !58
  %cond132 = trunc i64 %eq.i64131 to i1, !dbg !58
  br i1 %cond132, label %then133, label %else134, !dbg !58

post.break126:                                    ; No predecessors!
  br label %merge123, !dbg !57

then133:                                          ; preds = %merge123
  %self136 = load i64, ptr %self, align 8, !dbg !58, !tbaa !18
  %self137 = load i64, ptr %self, align 8, !dbg !58, !tbaa !18
  %call138 = call i64 @Parser.cur_pos(i64 %self137), !dbg !58
  %call139 = call i64 @Parser.error(i64 %self136, i64 %call138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !58
  store i64 1, ptr %had_error, align 8, !dbg !59, !tbaa !18
  br label %while.end, !dbg !60

else134:                                          ; preds = %merge123
  br label %merge135, !dbg !60

merge135:                                         ; preds = %else134, %post.break140
  %ifval141 = phi i64 [ 0, %post.break140 ], [ 0, %else134 ], !dbg !60
  %self142 = load i64, ptr %self, align 8, !dbg !61, !tbaa !18
  %call143 = call i64 @Parser.parse_string_content(i64 %self142), !dbg !61
  store i64 %call143, ptr %profile, align 8, !dbg !61, !tbaa !18
  %profile144 = load i64, ptr %profile, align 8, !dbg !61, !tbaa !18
  %call145 = call i64 @strlen(i64 %profile144), !dbg !61
  %eq146 = icmp eq i64 %call145, 0, !dbg !61
  %eq.i64147 = zext i1 %eq146 to i64, !dbg !61
  %cond148 = trunc i64 %eq.i64147 to i1, !dbg !61
  br i1 %cond148, label %then149, label %else150, !dbg !61

post.break140:                                    ; No predecessors!
  br label %merge135, !dbg !60

then149:                                          ; preds = %merge135
  %self152 = load i64, ptr %self, align 8, !dbg !61, !tbaa !18
  %call153 = call i64 @Parser.error(i64 %self152, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !61
  store i64 1, ptr %had_error, align 8, !dbg !62, !tbaa !18
  br label %while.end, !dbg !55

else150:                                          ; preds = %merge135
  br label %merge151, !dbg !55

merge151:                                         ; preds = %else150, %post.break154
  %ifval155 = phi i64 [ 0, %post.break154 ], [ 0, %else150 ], !dbg !55
  br label %merge118, !dbg !55

post.break154:                                    ; No predecessors!
  br label %merge151, !dbg !55

then160:                                          ; preds = %else117
  %seen_on_violation163 = load i64, ptr %seen_on_violation, align 8, !dbg !55, !tbaa !18
  %cond164 = trunc i64 %seen_on_violation163 to i1, !dbg !55
  br i1 %cond164, label %then165, label %else166, !dbg !55

else161:                                          ; preds = %else117
  %self209 = load i64, ptr %self, align 8, !dbg !63, !tbaa !18
  %call210 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call88), !dbg !63
  %call211 = call i64 @Parser.error(i64 %self209, i64 %call86, i64 %call210), !dbg !63
  store i64 1, ptr %had_error, align 8, !dbg !64, !tbaa !18
  br label %while.end, !dbg !38

merge162:                                         ; preds = %post.break212, %merge204
  %ifval213 = phi i64 [ %ifval208, %merge204 ], [ 0, %post.break212 ], !dbg !38
  br label %merge118, !dbg !38

then165:                                          ; preds = %then160
  %self168 = load i64, ptr %self, align 8, !dbg !55, !tbaa !18
  %call169 = call i64 @Parser.error(i64 %self168, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !55
  store i64 1, ptr %had_error, align 8, !dbg !65, !tbaa !18
  br label %while.end, !dbg !66

else166:                                          ; preds = %then160
  br label %merge167, !dbg !66

merge167:                                         ; preds = %else166, %post.break170
  %ifval171 = phi i64 [ 0, %post.break170 ], [ 0, %else166 ], !dbg !66
  store i64 1, ptr %seen_on_violation, align 8, !dbg !67, !tbaa !18
  %self172 = load i64, ptr %self, align 8, !dbg !67, !tbaa !18
  %call173 = call i64 @Parser.check(i64 %self172, i64 6), !dbg !67
  %eq174 = icmp eq i64 %call173, 0, !dbg !67
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !67
  %cond176 = trunc i64 %eq.i64175 to i1, !dbg !67
  br i1 %cond176, label %then177, label %else178, !dbg !67

post.break170:                                    ; No predecessors!
  br label %merge167, !dbg !66

then177:                                          ; preds = %merge167
  %self180 = load i64, ptr %self, align 8, !dbg !67, !tbaa !18
  %self181 = load i64, ptr %self, align 8, !dbg !67, !tbaa !18
  %call182 = call i64 @Parser.cur_pos(i64 %self181), !dbg !67
  %call183 = call i64 @Parser.error(i64 %self180, i64 %call182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !67
  store i64 1, ptr %had_error, align 8, !dbg !68, !tbaa !18
  br label %while.end, !dbg !69

else178:                                          ; preds = %merge167
  br label %merge179, !dbg !69

merge179:                                         ; preds = %else178, %post.break184
  %ifval185 = phi i64 [ 0, %post.break184 ], [ 0, %else178 ], !dbg !69
  %self186 = load i64, ptr %self, align 8, !dbg !70, !tbaa !18
  %call187 = call i64 @Parser.parse_string_content(i64 %self186), !dbg !70
  store i64 %call187, ptr %on_violation, align 8, !dbg !70, !tbaa !18
  %on_violation188 = load i64, ptr %on_violation, align 8, !dbg !70, !tbaa !18
  %call189 = call i64 @str_eq(i64 %on_violation188, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !70
  %eq190 = icmp eq i64 %call189, 0, !dbg !70
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !70
  %and.l192 = trunc i64 %eq.i64191 to i1, !dbg !70
  br i1 %and.l192, label %and.rhs193, label %and.merge194, !dbg !70

post.break184:                                    ; No predecessors!
  br label %merge179, !dbg !69

and.rhs193:                                       ; preds = %merge179
  %on_violation195 = load i64, ptr %on_violation, align 8, !dbg !70, !tbaa !18
  %call196 = call i64 @str_eq(i64 %on_violation195, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !70
  %eq197 = icmp eq i64 %call196, 0, !dbg !70
  %eq.i64198 = zext i1 %eq197 to i64, !dbg !70
  %and.r199 = trunc i64 %eq.i64198 to i1, !dbg !70
  br label %and.merge194, !dbg !70

and.merge194:                                     ; preds = %and.rhs193, %merge179
  %and200 = phi i64 [ 0, %merge179 ], [ %eq.i64198, %and.rhs193 ], !dbg !70
  %cond201 = trunc i64 %and200 to i1, !dbg !70
  br i1 %cond201, label %then202, label %else203, !dbg !70

then202:                                          ; preds = %and.merge194
  %self205 = load i64, ptr %self, align 8, !dbg !70, !tbaa !18
  %call206 = call i64 @Parser.error(i64 %self205, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !70
  store i64 1, ptr %had_error, align 8, !dbg !71, !tbaa !18
  br label %while.end, !dbg !63

else203:                                          ; preds = %and.merge194
  br label %merge204, !dbg !63

merge204:                                         ; preds = %else203, %post.break207
  %ifval208 = phi i64 [ 0, %post.break207 ], [ 0, %else203 ], !dbg !63
  br label %merge162, !dbg !63

post.break207:                                    ; No predecessors!
  br label %merge204, !dbg !63

post.break212:                                    ; No predecessors!
  br label %merge162, !dbg !38

then217:                                          ; preds = %while.end
  %skip = alloca i64, align 8, !dbg !72
  store i64 0, ptr %skip, align 8, !dbg !72, !tbaa !18
    #dbg_declare(ptr %skip, !16, !DIExpression(), !73)
  br label %while.cond220, !dbg !74

else218:                                          ; preds = %while.end
  br label %merge219, !dbg !75

merge219:                                         ; preds = %else218
  %self256 = load i64, ptr %self, align 8, !dbg !75, !tbaa !18
  %call257 = call i64 @Parser.check(i64 %self256, i64 54), !dbg !75
  %eq258 = icmp eq i64 %call257, 0, !dbg !75
  %eq.i64259 = zext i1 %eq258 to i64, !dbg !75
  %cond260 = trunc i64 %eq.i64259 to i1, !dbg !75
  br i1 %cond260, label %then261, label %else262, !dbg !75

while.cond220:                                    ; preds = %while.body221, %then217
  %self223 = load i64, ptr %self, align 8, !dbg !74, !tbaa !18
  %call224 = call i64 @Parser.check(i64 %self223, i64 54), !dbg !74
  %eq225 = icmp eq i64 %call224, 0, !dbg !74
  %eq.i64226 = zext i1 %eq225 to i64, !dbg !74
  %and.l227 = trunc i64 %eq.i64226 to i1, !dbg !74
  br i1 %and.l227, label %and.rhs228, label %and.merge229, !dbg !74

while.body221:                                    ; preds = %and.merge238
  %self243 = load i64, ptr %self, align 8, !dbg !74, !tbaa !18
  %call244 = call i64 @Parser.advance(i64 %self243), !dbg !74
  %skip245 = load i64, ptr %skip, align 8, !dbg !76, !tbaa !18
  %add246 = add i64 %skip245, 1, !dbg !76
  store i64 %add246, ptr %skip, align 8, !dbg !76, !tbaa !18
  br label %while.cond220, !dbg !76

while.end222:                                     ; preds = %and.merge238
  %self247 = load i64, ptr %self, align 8, !dbg !76, !tbaa !18
  %call248 = call i64 @Parser.check(i64 %self247, i64 54), !dbg !76
  %cond249 = trunc i64 %call248 to i1, !dbg !76
  br i1 %cond249, label %then250, label %else251, !dbg !76

and.rhs228:                                       ; preds = %while.cond220
  %self230 = load i64, ptr %self, align 8, !dbg !74, !tbaa !18
  %call231 = call i64 @Parser.at_end(i64 %self230), !dbg !74
  %eq232 = icmp eq i64 %call231, 0, !dbg !74
  %eq.i64233 = zext i1 %eq232 to i64, !dbg !74
  %and.r234 = trunc i64 %eq.i64233 to i1, !dbg !74
  br label %and.merge229, !dbg !74

and.merge229:                                     ; preds = %and.rhs228, %while.cond220
  %and235 = phi i64 [ 0, %while.cond220 ], [ %eq.i64233, %and.rhs228 ], !dbg !74
  %and.l236 = trunc i64 %and235 to i1, !dbg !74
  br i1 %and.l236, label %and.rhs237, label %and.merge238, !dbg !74

and.rhs237:                                       ; preds = %and.merge229
  %skip239 = load i64, ptr %skip, align 8, !dbg !74, !tbaa !18
  %lt = icmp slt i64 %skip239, 256, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %and.r240 = trunc i64 %lt.i64 to i1, !dbg !74
  br label %and.merge238, !dbg !74

and.merge238:                                     ; preds = %and.rhs237, %and.merge229
  %and241 = phi i64 [ 0, %and.merge229 ], [ %lt.i64, %and.rhs237 ], !dbg !74
  %cond242 = trunc i64 %and241 to i1, !dbg !74
  br i1 %cond242, label %while.body221, label %while.end222, !dbg !74

then250:                                          ; preds = %while.end222
  %self253 = load i64, ptr %self, align 8, !dbg !76, !tbaa !18
  %call254 = call i64 @Parser.advance(i64 %self253), !dbg !76
  br label %merge252, !dbg !76

else251:                                          ; preds = %while.end222
  br label %merge252, !dbg !76

merge252:                                         ; preds = %else251, %then250
  %ifval255 = phi i64 [ %call254, %then250 ], [ 0, %else251 ], !dbg !76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !75

then261:                                          ; preds = %merge219
  %self264 = load i64, ptr %self, align 8, !dbg !75, !tbaa !18
  %at_pos265 = load i64, ptr %at_pos, align 8, !dbg !75, !tbaa !18
  %call266 = call i64 @Parser.error(i64 %self264, i64 %at_pos265, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !75
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !77

else262:                                          ; preds = %merge219
  br label %merge263, !dbg !77

merge263:                                         ; preds = %else262
  %self267 = load i64, ptr %self, align 8, !dbg !77, !tbaa !18
  %call268 = call i64 @Parser.advance(i64 %self267), !dbg !77
  %seen_profile269 = load i64, ptr %seen_profile, align 8, !dbg !77, !tbaa !18
  %eq270 = icmp eq i64 %seen_profile269, 0, !dbg !77
  %eq.i64271 = zext i1 %eq270 to i64, !dbg !77
  %cond272 = trunc i64 %eq.i64271 to i1, !dbg !77
  br i1 %cond272, label %then273, label %else274, !dbg !77

then273:                                          ; preds = %merge263
  %self276 = load i64, ptr %self, align 8, !dbg !77, !tbaa !18
  %at_pos277 = load i64, ptr %at_pos, align 8, !dbg !77, !tbaa !18
  %call278 = call i64 @Parser.error(i64 %self276, i64 %at_pos277, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !77
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !78

else274:                                          ; preds = %merge263
  br label %merge275, !dbg !78

merge275:                                         ; preds = %else274
  %s = alloca i64, align 8, !dbg !79
  %profile279 = load i64, ptr %profile, align 8, !dbg !79, !tbaa !18
  %call280 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %profile279), !dbg !79
  store i64 %call280, ptr %s, align 8, !dbg !79, !tbaa !18
    #dbg_declare(ptr %s, !17, !DIExpression(), !80)
  %s281 = load i64, ptr %s, align 8, !dbg !81, !tbaa !18
  %call282 = call i64 @__vela_string_concat(i64 %s281, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !81
  store i64 %call282, ptr %s, align 8, !dbg !81, !tbaa !18
  %s283 = load i64, ptr %s, align 8, !dbg !82, !tbaa !18
  %on_violation284 = load i64, ptr %on_violation, align 8, !dbg !82, !tbaa !18
  %call285 = call i64 @__vela_string_concat(i64 %s283, i64 %on_violation284), !dbg !82
  store i64 %call285, ptr %s, align 8, !dbg !82, !tbaa !18
  %s286 = load i64, ptr %s, align 8, !dbg !83, !tbaa !18
  ret i64 %s286, !dbg !83
}

declare i64 @Parser.check(i64, i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.at_end(i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @Parser.advance_lexeme(i64)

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
!18 = !{!19, !19, i64 0}
!19 = !{!"vela_i64", !20, i64 0}
!20 = !{!"omnipotent_char", !21, i64 0}
!21 = !{!"Vela TBAA"}
!22 = !DILocation(line: 25, column: 13, scope: !2)
!23 = !DILocation(line: 30, column: 9, scope: !2)
!24 = !DILocation(line: 30, scope: !2)
!25 = !DILocation(line: 31, column: 9, scope: !2)
!26 = !DILocation(line: 31, scope: !2)
!27 = !DILocation(line: 33, column: 9, scope: !2)
!28 = !DILocation(line: 33, scope: !2)
!29 = !DILocation(line: 34, column: 9, scope: !2)
!30 = !DILocation(line: 34, scope: !2)
!31 = !DILocation(line: 36, column: 9, scope: !2)
!32 = !DILocation(line: 36, scope: !2)
!33 = !DILocation(line: 37, column: 9, scope: !2)
!34 = !DILocation(line: 37, scope: !2)
!35 = !DILocation(line: 38, column: 9, scope: !2)
!36 = !DILocation(line: 38, scope: !2)
!37 = !DILocation(line: 40, column: 9, scope: !2)
!38 = !DILocation(line: 119, column: 17, scope: !2)
!39 = !DILocation(line: 43, column: 27, scope: !2)
!40 = !DILocation(line: 44, column: 17, scope: !2)
!41 = !DILocation(line: 46, column: 19, scope: !2)
!42 = !DILocation(line: 48, column: 47, scope: !2)
!43 = !DILocation(line: 58, column: 51, scope: !2)
!44 = !DILocation(line: 60, column: 19, scope: !2)
!45 = !DILocation(line: 53, column: 31, scope: !2)
!46 = !DILocation(line: 54, column: 21, scope: !2)
!47 = !DILocation(line: 64, column: 27, scope: !2)
!48 = !DILocation(line: 65, column: 17, scope: !2)
!49 = !DILocation(line: 67, column: 13, scope: !2)
!50 = !DILocation(line: 67, scope: !2)
!51 = !DILocation(line: 68, column: 13, scope: !2)
!52 = !DILocation(line: 68, scope: !2)
!53 = !DILocation(line: 77, column: 17, scope: !2)
!54 = !DILocation(line: 76, column: 27, scope: !2)
!55 = !DILocation(line: 96, column: 21, scope: !2)
!56 = !DILocation(line: 83, column: 31, scope: !2)
!57 = !DILocation(line: 84, column: 21, scope: !2)
!58 = !DILocation(line: 86, column: 30, scope: !2)
!59 = !DILocation(line: 89, column: 31, scope: !2)
!60 = !DILocation(line: 90, column: 21, scope: !2)
!61 = !DILocation(line: 92, column: 25, scope: !2)
!62 = !DILocation(line: 95, column: 31, scope: !2)
!63 = !DILocation(line: 114, column: 21, scope: !2)
!64 = !DILocation(line: 118, column: 27, scope: !2)
!65 = !DILocation(line: 101, column: 31, scope: !2)
!66 = !DILocation(line: 102, column: 21, scope: !2)
!67 = !DILocation(line: 104, column: 35, scope: !2)
!68 = !DILocation(line: 107, column: 31, scope: !2)
!69 = !DILocation(line: 108, column: 21, scope: !2)
!70 = !DILocation(line: 110, column: 30, scope: !2)
!71 = !DILocation(line: 113, column: 31, scope: !2)
!72 = !DILocation(line: 124, column: 13, scope: !2)
!73 = !DILocation(line: 124, scope: !2)
!74 = !DILocation(line: 125, column: 13, scope: !2)
!75 = !DILocation(line: 130, column: 13, scope: !2)
!76 = !DILocation(line: 127, column: 22, scope: !2)
!77 = !DILocation(line: 135, column: 13, scope: !2)
!78 = !DILocation(line: 141, column: 13, scope: !2)
!79 = !DILocation(line: 144, column: 9, scope: !2)
!80 = !DILocation(line: 144, scope: !2)
!81 = !DILocation(line: 145, column: 11, scope: !2)
!82 = !DILocation(line: 146, column: 11, scope: !2)
!83 = !DILocation(line: 147, column: 9, scope: !2)
