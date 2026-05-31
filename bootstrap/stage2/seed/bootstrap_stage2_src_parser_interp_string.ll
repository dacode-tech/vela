; ModuleID = 'bootstrap/stage2/src/parser/interp_string.vl'
source_filename = "bootstrap/stage2/src/parser/interp_string.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unterminated interpolation\00" }>
@.vstr.2 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"empty interpolation slot\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"<interp>\00" }>
@.vstr.5 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"unexpected tokens in interpolation\00" }>
@.vstr.6 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"unexpected tokens in interpolation\00" }>

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @Parser.parse_interpolation_expr(i64 %0) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !tbaa !5
  %call = call i64 @Parser.skip_newlines(i64 %self1)
  %self2 = load i64, ptr %self, align 8, !dbg !9, !tbaa !5
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !9
  ret i64 %call3, !dbg !9
}

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.parse_expr(i64)

define i64 @Parser.parse_interp_string(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !10 {
entry:
  %self = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %self, align 8, !dbg !9
  %value = alloca i64, align 8, !dbg !9
  store i64 %1, ptr %value, align 8, !dbg !9
  %pos = alloca i64, align 8, !dbg !9
  store i64 %2, ptr %pos, align 8, !dbg !9
  %multiline = alloca i64, align 8, !dbg !9
  store i64 %3, ptr %multiline, align 8, !dbg !9
  %value1 = load i64, ptr %value, align 8, !dbg !25, !tbaa !5
  %call = call i64 @strlen(i64 %value1), !dbg !25
  %len = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %len, align 8, !dbg !25
    #dbg_declare(ptr %len, !12, !DIExpression(), !26)
  %value2 = load i64, ptr %value, align 8, !dbg !25, !tbaa !5
  %call3 = call i64 @interpstr_has_brace(i64 %value2, i64 %call), !dbg !25
  %not.cmp = icmp eq i64 %call3, 0, !dbg !25
  %not = zext i1 %not.cmp to i64, !dbg !25
  %cond = trunc i64 %not to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %value4 = load i64, ptr %value, align 8, !dbg !27, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %value4, ptr %field, align 8, !dbg !27
  %pos5 = load i64, ptr %pos, align 8, !dbg !27, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %pos5, ptr %field6, align 8, !dbg !27
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 0, ptr %field7, align 8, !dbg !27
  %multiline8 = load i64, ptr %multiline, align 8, !dbg !27, !tbaa !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 %multiline8, ptr %field9, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %shl = shl i64 %struct.i64, 8, !dbg !27
  %enum = or i64 %shl, 3, !dbg !27
  ret i64 %enum, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %parts = alloca i64, align 8, !dbg !28
  %call10 = call i64 @List.new(), !dbg !28
  store i64 %call10, ptr %parts, align 8, !dbg !28, !tbaa !5
    #dbg_declare(ptr %parts, !14, !DIExpression(), !29)
  %exprs = alloca i64, align 8, !dbg !30
  %call11 = call i64 @List.new(), !dbg !30
  store i64 %call11, ptr %exprs, align 8, !dbg !30, !tbaa !5
    #dbg_declare(ptr %exprs, !15, !DIExpression(), !31)
  %current = alloca i64, align 8, !dbg !32
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %current, align 8, !dbg !32, !tbaa !5
    #dbg_declare(ptr %current, !16, !DIExpression(), !33)
  %part_start = alloca i64, align 8, !dbg !34
  store i64 0, ptr %part_start, align 8, !dbg !34, !tbaa !5
    #dbg_declare(ptr %part_start, !17, !DIExpression(), !35)
  %i = alloca i64, align 8, !dbg !36
  store i64 0, ptr %i, align 8, !dbg !36, !tbaa !5
    #dbg_declare(ptr %i, !18, !DIExpression(), !37)
  br label %while.cond, !dbg !38

while.cond:                                       ; preds = %merge31, %merge120, %merge78, %then21, %merge
  %i12 = load i64, ptr %i, align 8, !dbg !38, !tbaa !5
  %lt = icmp slt i64 %i12, %call, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond13, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.cond
  %value14 = load i64, ptr %value, align 8, !dbg !39, !tbaa !5
  %i15 = load i64, ptr %i, align 8, !dbg !39, !tbaa !5
  %call16 = call i64 @byte_at(i64 %value14, i64 %i15), !dbg !39
  %ch = alloca i64, align 8, !dbg !39
  store i64 %call16, ptr %ch, align 8, !dbg !39
    #dbg_declare(ptr %ch, !19, !DIExpression(), !40)
  %eq = icmp eq i64 %call16, 92, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %and.l = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !39

while.end:                                        ; preds = %merge51, %while.cond
  %part_start143 = load i64, ptr %part_start, align 8, !dbg !41, !tbaa !5
  %lt144 = icmp slt i64 %part_start143, %call, !dbg !41
  %lt.i64145 = zext i1 %lt144 to i64, !dbg !41
  %cond146 = trunc i64 %lt.i64145 to i1, !dbg !41
  br i1 %cond146, label %then147, label %else148, !dbg !41

and.rhs:                                          ; preds = %while.body
  %i17 = load i64, ptr %i, align 8, !dbg !39, !tbaa !5
  %add = add i64 %i17, 1, !dbg !39
  %lt18 = icmp slt i64 %add, %call, !dbg !39
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !39
  %and.r = trunc i64 %lt.i6419 to i1, !dbg !39
  br label %and.merge, !dbg !39

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i6419, %and.rhs ], !dbg !39
  %cond20 = trunc i64 %and to i1, !dbg !39
  br i1 %cond20, label %then21, label %else22, !dbg !39

then21:                                           ; preds = %and.merge
  %i24 = load i64, ptr %i, align 8, !dbg !42, !tbaa !5
  %add25 = add i64 %i24, 2, !dbg !42
  store i64 %add25, ptr %i, align 8, !dbg !42, !tbaa !5
  br label %while.cond, !dbg !43

else22:                                           ; preds = %and.merge
  br label %merge23, !dbg !43

merge23:                                          ; preds = %else22, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else22 ], !dbg !43
  %eq26 = icmp eq i64 %call16, 123, !dbg !43
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !43
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !43
  br i1 %cond28, label %then29, label %else30, !dbg !43

post.cont:                                        ; No predecessors!
  br label %merge23, !dbg !43

then29:                                           ; preds = %merge23
  %value32 = load i64, ptr %value, align 8, !dbg !44, !tbaa !5
  %i33 = load i64, ptr %i, align 8, !dbg !44, !tbaa !5
  %add34 = add i64 %i33, 1, !dbg !44
  %call35 = call i64 @interpstr_find_close(i64 %value32, i64 %add34, i64 %call), !dbg !44
  %brace_end = alloca i64, align 8, !dbg !44
  store i64 %call35, ptr %brace_end, align 8, !dbg !44
    #dbg_declare(ptr %brace_end, !20, !DIExpression(), !45)
  %eq36 = icmp eq i64 %call35, 0, !dbg !44
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !44
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !44
  br i1 %cond38, label %then39, label %else40, !dbg !44

else30:                                           ; preds = %merge23
  br label %merge31, !dbg !46

merge31:                                          ; preds = %else30, %post.cont139
  %ifval140 = phi i64 [ 0, %post.cont139 ], [ 0, %else30 ], !dbg !46
  %i141 = load i64, ptr %i, align 8, !dbg !41, !tbaa !5
  %add142 = add i64 %i141, 1, !dbg !41
  store i64 %add142, ptr %i, align 8, !dbg !41, !tbaa !5
  br label %while.cond, !dbg !41

then39:                                           ; preds = %then29
  %self42 = load i64, ptr %self, align 8, !dbg !44, !tbaa !5
  %pos43 = load i64, ptr %pos, align 8, !dbg !44, !tbaa !5
  %call44 = call i64 @Parser.error(i64 %self42, i64 %pos43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !44
  %part_start45 = load i64, ptr %part_start, align 8, !dbg !44, !tbaa !5
  %lt46 = icmp slt i64 %part_start45, %call, !dbg !44
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !44
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !44
  br i1 %cond48, label %then49, label %else50, !dbg !44

else40:                                           ; preds = %then29
  br label %merge41, !dbg !47

merge41:                                          ; preds = %else40, %post.break
  %ifval58 = phi i64 [ 0, %post.break ], [ 0, %else40 ], !dbg !47
  %i59 = load i64, ptr %i, align 8, !dbg !48, !tbaa !5
  %add60 = add i64 %i59, 1, !dbg !48
  %brace_start = alloca i64, align 8, !dbg !48
  store i64 %add60, ptr %brace_start, align 8, !dbg !48
    #dbg_declare(ptr %brace_start, !21, !DIExpression(), !49)
  %value61 = load i64, ptr %value, align 8, !dbg !50, !tbaa !5
  %call62 = call i64 @slice(i64 %value61, i64 %add60, i64 %call35), !dbg !50
  %brace_text = alloca i64, align 8, !dbg !50
  store i64 %call62, ptr %brace_text, align 8, !dbg !50
    #dbg_declare(ptr %brace_text, !22, !DIExpression(), !51)
  %call63 = call i64 @strlen(i64 %call62), !dbg !50
  %eq64 = icmp eq i64 %call63, 0, !dbg !50
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !50
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !50
  br i1 %cond66, label %then67, label %else68, !dbg !50

then49:                                           ; preds = %then39
  %current52 = load i64, ptr %current, align 8, !dbg !52, !tbaa !5
  %value53 = load i64, ptr %value, align 8, !dbg !52, !tbaa !5
  %part_start54 = load i64, ptr %part_start, align 8, !dbg !52, !tbaa !5
  %call55 = call i64 @slice(i64 %value53, i64 %part_start54, i64 %call), !dbg !52
  %call56 = call i64 @__vela_string_concat(i64 %current52, i64 %call55), !dbg !52
  store i64 %call56, ptr %current, align 8, !dbg !52, !tbaa !5
  br label %merge51, !dbg !52

else50:                                           ; preds = %then39
  br label %merge51, !dbg !52

merge51:                                          ; preds = %else50, %then49
  %ifval57 = phi i64 [ %call56, %then49 ], [ 0, %else50 ], !dbg !52
  store i64 %call, ptr %part_start, align 8, !dbg !53, !tbaa !5
  store i64 %call, ptr %i, align 8, !dbg !54, !tbaa !5
  br label %while.end, !dbg !47

post.break:                                       ; No predecessors!
  br label %merge41, !dbg !47

then67:                                           ; preds = %merge41
  %self70 = load i64, ptr %self, align 8, !dbg !50, !tbaa !5
  %pos71 = load i64, ptr %pos, align 8, !dbg !50, !tbaa !5
  %call72 = call i64 @Parser.error(i64 %self70, i64 %pos71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !50
  %i73 = load i64, ptr %i, align 8, !dbg !50, !tbaa !5
  %part_start74 = load i64, ptr %part_start, align 8, !dbg !50, !tbaa !5
  %gt = icmp sgt i64 %i73, %part_start74, !dbg !50
  %gt.i64 = zext i1 %gt to i64, !dbg !50
  %cond75 = trunc i64 %gt.i64 to i1, !dbg !50
  br i1 %cond75, label %then76, label %else77, !dbg !50

else68:                                           ; preds = %merge41
  br label %merge69, !dbg !55

merge69:                                          ; preds = %else68, %post.cont88
  %ifval89 = phi i64 [ 0, %post.cont88 ], [ 0, %else68 ], !dbg !55
  %i90 = load i64, ptr %i, align 8, !dbg !55, !tbaa !5
  %part_start91 = load i64, ptr %part_start, align 8, !dbg !55, !tbaa !5
  %gt92 = icmp sgt i64 %i90, %part_start91, !dbg !55
  %gt.i6493 = zext i1 %gt92 to i64, !dbg !55
  %cond94 = trunc i64 %gt.i6493 to i1, !dbg !55
  br i1 %cond94, label %then95, label %else96, !dbg !55

then76:                                           ; preds = %then67
  %current79 = load i64, ptr %current, align 8, !dbg !56, !tbaa !5
  %value80 = load i64, ptr %value, align 8, !dbg !56, !tbaa !5
  %part_start81 = load i64, ptr %part_start, align 8, !dbg !56, !tbaa !5
  %i82 = load i64, ptr %i, align 8, !dbg !56, !tbaa !5
  %call83 = call i64 @slice(i64 %value80, i64 %part_start81, i64 %i82), !dbg !56
  %call84 = call i64 @__vela_string_concat(i64 %current79, i64 %call83), !dbg !56
  store i64 %call84, ptr %current, align 8, !dbg !56, !tbaa !5
  br label %merge78, !dbg !56

else77:                                           ; preds = %then67
  br label %merge78, !dbg !56

merge78:                                          ; preds = %else77, %then76
  %ifval85 = phi i64 [ %call84, %then76 ], [ 0, %else77 ], !dbg !56
  %add86 = add i64 %call35, 1, !dbg !57
  store i64 %add86, ptr %i, align 8, !dbg !57, !tbaa !5
  %i87 = load i64, ptr %i, align 8, !dbg !58, !tbaa !5
  store i64 %i87, ptr %part_start, align 8, !dbg !58, !tbaa !5
  br label %while.cond, !dbg !55

post.cont88:                                      ; No predecessors!
  br label %merge69, !dbg !55

then95:                                           ; preds = %merge69
  %current98 = load i64, ptr %current, align 8, !dbg !59, !tbaa !5
  %value99 = load i64, ptr %value, align 8, !dbg !59, !tbaa !5
  %part_start100 = load i64, ptr %part_start, align 8, !dbg !59, !tbaa !5
  %i101 = load i64, ptr %i, align 8, !dbg !59, !tbaa !5
  %call102 = call i64 @slice(i64 %value99, i64 %part_start100, i64 %i101), !dbg !59
  %call103 = call i64 @__vela_string_concat(i64 %current98, i64 %call102), !dbg !59
  store i64 %call103, ptr %current, align 8, !dbg !59, !tbaa !5
  br label %merge97, !dbg !59

else96:                                           ; preds = %merge69
  br label %merge97, !dbg !59

merge97:                                          ; preds = %else96, %then95
  %ifval104 = phi i64 [ %call103, %then95 ], [ 0, %else96 ], !dbg !59
  %parts105 = load i64, ptr %parts, align 8, !dbg !59, !tbaa !5
  %current106 = load i64, ptr %current, align 8, !dbg !59, !tbaa !5
  %call107 = call i64 @List.push(i64 %parts105, i64 %current106), !dbg !59
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %current, align 8, !dbg !60, !tbaa !5
  %add108 = add i64 %call35, 1, !dbg !61
  store i64 %add108, ptr %i, align 8, !dbg !61, !tbaa !5
  %i109 = load i64, ptr %i, align 8, !dbg !62, !tbaa !5
  store i64 %i109, ptr %part_start, align 8, !dbg !62, !tbaa !5
  %sub = alloca i64, align 8, !dbg !63
  %call110 = call i64 @Parser.new(i64 %call62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !63
  store i64 %call110, ptr %sub, align 8, !dbg !63, !tbaa !5
    #dbg_declare(ptr %sub, !23, !DIExpression(), !64)
  %sub111 = load i64, ptr %sub, align 8, !dbg !65, !tbaa !5
  %call112 = call i64 @Parser.parse_interpolation_expr(i64 %sub111), !dbg !65
  %e = alloca i64, align 8, !dbg !65
  store i64 %call112, ptr %e, align 8, !dbg !65
    #dbg_declare(ptr %e, !24, !DIExpression(), !66)
  %sub113 = load i64, ptr %sub, align 8, !dbg !65, !tbaa !5
  %call114 = call i64 @Parser.skip_newlines(i64 %sub113), !dbg !65
  %sub115 = load i64, ptr %sub, align 8, !dbg !65, !tbaa !5
  %call116 = call i64 @Parser.error_count(i64 %sub115), !dbg !65
  %ne = icmp ne i64 %call116, 0, !dbg !65
  %ne.i64 = zext i1 %ne to i64, !dbg !65
  %cond117 = trunc i64 %ne.i64 to i1, !dbg !65
  br i1 %cond117, label %then118, label %else119, !dbg !65

then118:                                          ; preds = %merge97
  %self121 = load i64, ptr %self, align 8, !dbg !65, !tbaa !5
  %pos122 = load i64, ptr %pos, align 8, !dbg !65, !tbaa !5
  %call123 = call i64 @Parser.error(i64 %self121, i64 %pos122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !65
  br label %merge120, !dbg !65

else119:                                          ; preds = %merge97
  %sub124 = load i64, ptr %sub, align 8, !dbg !65, !tbaa !5
  %call125 = call i64 @Parser.cur_kind(i64 %sub124), !dbg !65
  %ne126 = icmp ne i64 %call125, 1, !dbg !65
  %ne.i64127 = zext i1 %ne126 to i64, !dbg !65
  %cond128 = trunc i64 %ne.i64127 to i1, !dbg !65
  br i1 %cond128, label %then129, label %else130, !dbg !65

merge120:                                         ; preds = %merge131, %then118
  %ifval136 = phi i64 [ %call123, %then118 ], [ %ifval135, %merge131 ], !dbg !65
  %exprs137 = load i64, ptr %exprs, align 8, !dbg !65, !tbaa !5
  %call138 = call i64 @List.push(i64 %exprs137, i64 %call112), !dbg !65
  br label %while.cond, !dbg !46

then129:                                          ; preds = %else119
  %self132 = load i64, ptr %self, align 8, !dbg !65, !tbaa !5
  %pos133 = load i64, ptr %pos, align 8, !dbg !65, !tbaa !5
  %call134 = call i64 @Parser.error(i64 %self132, i64 %pos133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !65
  br label %merge131, !dbg !65

else130:                                          ; preds = %else119
  br label %merge131, !dbg !65

merge131:                                         ; preds = %else130, %then129
  %ifval135 = phi i64 [ %call134, %then129 ], [ 0, %else130 ], !dbg !65
  br label %merge120, !dbg !65

post.cont139:                                     ; No predecessors!
  br label %merge31, !dbg !46

then147:                                          ; preds = %while.end
  %current150 = load i64, ptr %current, align 8, !dbg !67, !tbaa !5
  %value151 = load i64, ptr %value, align 8, !dbg !67, !tbaa !5
  %part_start152 = load i64, ptr %part_start, align 8, !dbg !67, !tbaa !5
  %call153 = call i64 @slice(i64 %value151, i64 %part_start152, i64 %call), !dbg !67
  %call154 = call i64 @__vela_string_concat(i64 %current150, i64 %call153), !dbg !67
  store i64 %call154, ptr %current, align 8, !dbg !67, !tbaa !5
  br label %merge149, !dbg !67

else148:                                          ; preds = %while.end
  br label %merge149, !dbg !67

merge149:                                         ; preds = %else148, %then147
  %ifval155 = phi i64 [ %call154, %then147 ], [ 0, %else148 ], !dbg !67
  %parts156 = load i64, ptr %parts, align 8, !dbg !67, !tbaa !5
  %current157 = load i64, ptr %current, align 8, !dbg !67, !tbaa !5
  %call158 = call i64 @List.push(i64 %parts156, i64 %current157), !dbg !67
  %exprs159 = load i64, ptr %exprs, align 8, !dbg !67, !tbaa !5
  %call160 = call i64 @List.len(i64 %exprs159), !dbg !67
  %eq161 = icmp eq i64 %call160, 0, !dbg !67
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !67
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !67
  br i1 %cond163, label %then164, label %else165, !dbg !67

then164:                                          ; preds = %merge149
  %struct167 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %value168 = load i64, ptr %value, align 8, !dbg !68, !tbaa !5
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct167, i32 0, i32 0, !dbg !68
  store i64 %value168, ptr %field169, align 8, !dbg !68
  %pos170 = load i64, ptr %pos, align 8, !dbg !68, !tbaa !5
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct167, i32 0, i32 1, !dbg !68
  store i64 %pos170, ptr %field171, align 8, !dbg !68
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct167, i32 0, i32 2, !dbg !68
  store i64 0, ptr %field172, align 8, !dbg !68
  %multiline173 = load i64, ptr %multiline, align 8, !dbg !68, !tbaa !5
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct167, i32 0, i32 3, !dbg !68
  store i64 %multiline173, ptr %field174, align 8, !dbg !68
  %struct.i64175 = ptrtoint ptr %struct167 to i64, !dbg !68
  %shl176 = shl i64 %struct.i64175, 8, !dbg !68
  %enum177 = or i64 %shl176, 3, !dbg !68
  ret i64 %enum177, !dbg !68

else165:                                          ; preds = %merge149
  br label %merge166, !dbg !68

merge166:                                         ; preds = %else165
  %struct178 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %parts179 = load i64, ptr %parts, align 8, !dbg !69, !tbaa !5
  %field180 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct178, i32 0, i32 0, !dbg !69
  store i64 %parts179, ptr %field180, align 8, !dbg !69
  %exprs181 = load i64, ptr %exprs, align 8, !dbg !69, !tbaa !5
  %field182 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct178, i32 0, i32 1, !dbg !69
  store i64 %exprs181, ptr %field182, align 8, !dbg !69
  %pos183 = load i64, ptr %pos, align 8, !dbg !69, !tbaa !5
  %field184 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct178, i32 0, i32 2, !dbg !69
  store i64 %pos183, ptr %field184, align 8, !dbg !69
  %struct.i64185 = ptrtoint ptr %struct178 to i64, !dbg !69
  %shl186 = shl i64 %struct.i64185, 8, !dbg !69
  %enum187 = or i64 %shl186, 24, !dbg !69
  ret i64 %enum187, !dbg !69
}

define internal i64 @interpstr_has_brace(i64 %0, i64 %1) !dbg !70 {
entry:
  %s = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %s, align 8, !dbg !69
  %len = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %len, align 8, !dbg !69
  %i = alloca i64, align 8, !dbg !74
  store i64 0, ptr %i, align 8, !dbg !74, !tbaa !5
    #dbg_declare(ptr %i, !72, !DIExpression(), !75)
  br label %while.cond, !dbg !76

while.cond:                                       ; preds = %merge17, %then, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !76, !tbaa !5
  %len2 = load i64, ptr %len, align 8, !dbg !76, !tbaa !5
  %lt = icmp slt i64 %i1, %len2, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond, label %while.body, label %while.end, !dbg !76

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !77, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !77, !tbaa !5
  %call = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !77
  %ch = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %ch, align 8, !dbg !77
    #dbg_declare(ptr %ch, !73, !DIExpression(), !78)
  %eq = icmp eq i64 %call, 92, !dbg !77
  %eq.i64 = zext i1 %eq to i64, !dbg !77
  %and.l = trunc i64 %eq.i64 to i1, !dbg !77
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !77

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !79

and.rhs:                                          ; preds = %while.body
  %i5 = load i64, ptr %i, align 8, !dbg !77, !tbaa !5
  %add = add i64 %i5, 1, !dbg !77
  %len6 = load i64, ptr %len, align 8, !dbg !77, !tbaa !5
  %lt7 = icmp slt i64 %add, %len6, !dbg !77
  %lt.i648 = zext i1 %lt7 to i64, !dbg !77
  %and.r = trunc i64 %lt.i648 to i1, !dbg !77
  br label %and.merge, !dbg !77

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i648, %and.rhs ], !dbg !77
  %cond9 = trunc i64 %and to i1, !dbg !77
  br i1 %cond9, label %then, label %else, !dbg !77

then:                                             ; preds = %and.merge
  %i10 = load i64, ptr %i, align 8, !dbg !80, !tbaa !5
  %add11 = add i64 %i10, 2, !dbg !80
  store i64 %add11, ptr %i, align 8, !dbg !80, !tbaa !5
  br label %while.cond, !dbg !81

else:                                             ; preds = %and.merge
  br label %merge, !dbg !81

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !81
  %eq12 = icmp eq i64 %call, 123, !dbg !81
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !81
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !81
  br i1 %cond14, label %then15, label %else16, !dbg !81

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !81

then15:                                           ; preds = %merge
  ret i64 1, !dbg !82

else16:                                           ; preds = %merge
  br label %merge17, !dbg !82

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !83, !tbaa !5
  %add19 = add i64 %i18, 1, !dbg !83
  store i64 %add19, ptr %i, align 8, !dbg !83, !tbaa !5
  br label %while.cond, !dbg !83
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal i64 @interpstr_find_close(i64 %0, i64 %1, i64 %2) !dbg !84 {
entry:
  %s = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %s, align 8, !dbg !79
  %start = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %start, align 8, !dbg !79
  %len = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %len, align 8, !dbg !79
  %i = alloca i64, align 8, !dbg !93
  %start1 = load i64, ptr %start, align 8, !dbg !93, !tbaa !5
  store i64 %start1, ptr %i, align 8, !dbg !93, !tbaa !5
    #dbg_declare(ptr %i, !86, !DIExpression(), !94)
  %depth = alloca i64, align 8, !dbg !95
  store i64 1, ptr %depth, align 8, !dbg !95, !tbaa !5
    #dbg_declare(ptr %depth, !87, !DIExpression(), !96)
  br label %while.cond, !dbg !97

while.cond:                                       ; preds = %merge196, %while.end158, %while.end83, %merge20, %while.end25, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !97, !tbaa !5
  %len3 = load i64, ptr %len, align 8, !dbg !97, !tbaa !5
  %lt = icmp slt i64 %i2, %len3, !dbg !97
  %lt.i64 = zext i1 %lt to i64, !dbg !97
  %cond = trunc i64 %lt.i64 to i1, !dbg !97
  br i1 %cond, label %while.body, label %while.end, !dbg !97

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !98, !tbaa !5
  %i5 = load i64, ptr %i, align 8, !dbg !98, !tbaa !5
  %call = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !98
  %cb = alloca i64, align 8, !dbg !98
  store i64 %call, ptr %cb, align 8, !dbg !98
    #dbg_declare(ptr %cb, !88, !DIExpression(), !99)
  %eq = icmp eq i64 %call, 92, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %and.l = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !98

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !100

and.rhs:                                          ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !98, !tbaa !5
  %add = add i64 %i6, 1, !dbg !98
  %len7 = load i64, ptr %len, align 8, !dbg !98, !tbaa !5
  %lt8 = icmp slt i64 %add, %len7, !dbg !98
  %lt.i649 = zext i1 %lt8 to i64, !dbg !98
  %and.r = trunc i64 %lt.i649 to i1, !dbg !98
  br label %and.merge, !dbg !98

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i649, %and.rhs ], !dbg !98
  %cond10 = trunc i64 %and to i1, !dbg !98
  br i1 %cond10, label %then, label %else, !dbg !98

then:                                             ; preds = %and.merge
  %s11 = load i64, ptr %s, align 8, !dbg !101, !tbaa !5
  %i12 = load i64, ptr %i, align 8, !dbg !101, !tbaa !5
  %add13 = add i64 %i12, 1, !dbg !101
  %call14 = call i64 @byte_at(i64 %s11, i64 %add13), !dbg !101
  %nx = alloca i64, align 8, !dbg !101
  store i64 %call14, ptr %nx, align 8, !dbg !101
    #dbg_declare(ptr %nx, !89, !DIExpression(), !102)
  %eq15 = icmp eq i64 %call14, 34, !dbg !101
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !101
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !101
  br i1 %cond17, label %then18, label %else19, !dbg !101

else:                                             ; preds = %and.merge
  br label %merge, !dbg !103

merge:                                            ; preds = %else, %post.cont71
  %ifval72 = phi i64 [ 0, %post.cont71 ], [ 0, %else ], !dbg !103
  %eq73 = icmp eq i64 %call, 34, !dbg !103
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !103
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !103
  br i1 %cond75, label %then76, label %else77, !dbg !103

then18:                                           ; preds = %then
  %i21 = load i64, ptr %i, align 8, !dbg !104, !tbaa !5
  %add22 = add i64 %i21, 2, !dbg !104
  store i64 %add22, ptr %i, align 8, !dbg !104, !tbaa !5
  br label %while.cond23, !dbg !105

else19:                                           ; preds = %then
  br label %merge20, !dbg !106

merge20:                                          ; preds = %else19, %post.cont67
  %ifval68 = phi i64 [ 0, %post.cont67 ], [ 0, %else19 ], !dbg !106
  %i69 = load i64, ptr %i, align 8, !dbg !107, !tbaa !5
  %add70 = add i64 %i69, 2, !dbg !107
  store i64 %add70, ptr %i, align 8, !dbg !107, !tbaa !5
  br label %while.cond, !dbg !103

while.cond23:                                     ; preds = %merge49, %merge59, %then18
  %i26 = load i64, ptr %i, align 8, !dbg !105, !tbaa !5
  %len27 = load i64, ptr %len, align 8, !dbg !105, !tbaa !5
  %lt28 = icmp slt i64 %i26, %len27, !dbg !105
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !105
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !105
  br i1 %cond30, label %while.body24, label %while.end25, !dbg !105

while.body24:                                     ; preds = %while.cond23
  %s31 = load i64, ptr %s, align 8, !dbg !108, !tbaa !5
  %i32 = load i64, ptr %i, align 8, !dbg !108, !tbaa !5
  %call33 = call i64 @byte_at(i64 %s31, i64 %i32), !dbg !108
  %sb = alloca i64, align 8, !dbg !108
  store i64 %call33, ptr %sb, align 8, !dbg !108
    #dbg_declare(ptr %sb, !90, !DIExpression(), !109)
  %eq34 = icmp eq i64 %call33, 92, !dbg !108
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !108
  %and.l36 = trunc i64 %eq.i6435 to i1, !dbg !108
  br i1 %and.l36, label %and.rhs37, label %and.merge38, !dbg !108

while.end25:                                      ; preds = %then57, %while.cond23
  br label %while.cond, !dbg !106

and.rhs37:                                        ; preds = %while.body24
  %i39 = load i64, ptr %i, align 8, !dbg !108, !tbaa !5
  %add40 = add i64 %i39, 1, !dbg !108
  %len41 = load i64, ptr %len, align 8, !dbg !108, !tbaa !5
  %lt42 = icmp slt i64 %add40, %len41, !dbg !108
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !108
  %and.r44 = trunc i64 %lt.i6443 to i1, !dbg !108
  br label %and.merge38, !dbg !108

and.merge38:                                      ; preds = %and.rhs37, %while.body24
  %and45 = phi i64 [ 0, %while.body24 ], [ %lt.i6443, %and.rhs37 ], !dbg !108
  %cond46 = trunc i64 %and45 to i1, !dbg !108
  br i1 %cond46, label %then47, label %else48, !dbg !108

then47:                                           ; preds = %and.merge38
  %s50 = load i64, ptr %s, align 8, !dbg !108, !tbaa !5
  %i51 = load i64, ptr %i, align 8, !dbg !108, !tbaa !5
  %add52 = add i64 %i51, 1, !dbg !108
  %call53 = call i64 @byte_at(i64 %s50, i64 %add52), !dbg !108
  %eq54 = icmp eq i64 %call53, 34, !dbg !108
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !108
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !108
  br i1 %cond56, label %then57, label %else58, !dbg !108

else48:                                           ; preds = %and.merge38
  br label %merge49, !dbg !110

merge49:                                          ; preds = %else48, %post.cont
  %ifval64 = phi i64 [ 0, %post.cont ], [ 0, %else48 ], !dbg !110
  %i65 = load i64, ptr %i, align 8, !dbg !111, !tbaa !5
  %add66 = add i64 %i65, 1, !dbg !111
  store i64 %add66, ptr %i, align 8, !dbg !111, !tbaa !5
  br label %while.cond23, !dbg !111

then57:                                           ; preds = %then47
  %i60 = load i64, ptr %i, align 8, !dbg !112, !tbaa !5
  %add61 = add i64 %i60, 2, !dbg !112
  store i64 %add61, ptr %i, align 8, !dbg !112, !tbaa !5
  br label %while.end25, !dbg !113

else58:                                           ; preds = %then47
  br label %merge59, !dbg !113

merge59:                                          ; preds = %else58, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else58 ], !dbg !113
  %i62 = load i64, ptr %i, align 8, !dbg !114, !tbaa !5
  %add63 = add i64 %i62, 2, !dbg !114
  store i64 %add63, ptr %i, align 8, !dbg !114, !tbaa !5
  br label %while.cond23, !dbg !110

post.break:                                       ; No predecessors!
  br label %merge59, !dbg !113

post.cont:                                        ; No predecessors!
  br label %merge49, !dbg !110

post.cont67:                                      ; No predecessors!
  br label %merge20, !dbg !106

post.cont71:                                      ; No predecessors!
  br label %merge, !dbg !103

then76:                                           ; preds = %merge
  %i79 = load i64, ptr %i, align 8, !dbg !115, !tbaa !5
  %add80 = add i64 %i79, 1, !dbg !115
  store i64 %add80, ptr %i, align 8, !dbg !115, !tbaa !5
  br label %while.cond81, !dbg !116

else77:                                           ; preds = %merge
  br label %merge78, !dbg !117

merge78:                                          ; preds = %else77, %post.cont125
  %ifval126 = phi i64 [ 0, %post.cont125 ], [ 0, %else77 ], !dbg !117
  %eq127 = icmp eq i64 %call, 114, !dbg !117
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !117
  %and.l129 = trunc i64 %eq.i64128 to i1, !dbg !117
  br i1 %and.l129, label %and.rhs130, label %and.merge131, !dbg !117

while.cond81:                                     ; preds = %merge118, %then106, %then76
  %i84 = load i64, ptr %i, align 8, !dbg !116, !tbaa !5
  %len85 = load i64, ptr %len, align 8, !dbg !116, !tbaa !5
  %lt86 = icmp slt i64 %i84, %len85, !dbg !116
  %lt.i6487 = zext i1 %lt86 to i64, !dbg !116
  %cond88 = trunc i64 %lt.i6487 to i1, !dbg !116
  br i1 %cond88, label %while.body82, label %while.end83, !dbg !116

while.body82:                                     ; preds = %while.cond81
  %s89 = load i64, ptr %s, align 8, !dbg !118, !tbaa !5
  %i90 = load i64, ptr %i, align 8, !dbg !118, !tbaa !5
  %call91 = call i64 @byte_at(i64 %s89, i64 %i90), !dbg !118
  %sb92 = alloca i64, align 8, !dbg !118
  store i64 %call91, ptr %sb92, align 8, !dbg !118
    #dbg_declare(ptr %sb92, !91, !DIExpression(), !119)
  %eq93 = icmp eq i64 %call91, 92, !dbg !118
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !118
  %and.l95 = trunc i64 %eq.i6494 to i1, !dbg !118
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !118

while.end83:                                      ; preds = %then116, %while.cond81
  br label %while.cond, !dbg !117

and.rhs96:                                        ; preds = %while.body82
  %i98 = load i64, ptr %i, align 8, !dbg !118, !tbaa !5
  %add99 = add i64 %i98, 1, !dbg !118
  %len100 = load i64, ptr %len, align 8, !dbg !118, !tbaa !5
  %lt101 = icmp slt i64 %add99, %len100, !dbg !118
  %lt.i64102 = zext i1 %lt101 to i64, !dbg !118
  %and.r103 = trunc i64 %lt.i64102 to i1, !dbg !118
  br label %and.merge97, !dbg !118

and.merge97:                                      ; preds = %and.rhs96, %while.body82
  %and104 = phi i64 [ 0, %while.body82 ], [ %lt.i64102, %and.rhs96 ], !dbg !118
  %cond105 = trunc i64 %and104 to i1, !dbg !118
  br i1 %cond105, label %then106, label %else107, !dbg !118

then106:                                          ; preds = %and.merge97
  %i109 = load i64, ptr %i, align 8, !dbg !120, !tbaa !5
  %add110 = add i64 %i109, 2, !dbg !120
  store i64 %add110, ptr %i, align 8, !dbg !120, !tbaa !5
  br label %while.cond81, !dbg !121

else107:                                          ; preds = %and.merge97
  br label %merge108, !dbg !121

merge108:                                         ; preds = %else107, %post.cont111
  %ifval112 = phi i64 [ 0, %post.cont111 ], [ 0, %else107 ], !dbg !121
  %eq113 = icmp eq i64 %call91, 34, !dbg !121
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !121
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !121
  br i1 %cond115, label %then116, label %else117, !dbg !121

post.cont111:                                     ; No predecessors!
  br label %merge108, !dbg !121

then116:                                          ; preds = %merge108
  %i119 = load i64, ptr %i, align 8, !dbg !122, !tbaa !5
  %add120 = add i64 %i119, 1, !dbg !122
  store i64 %add120, ptr %i, align 8, !dbg !122, !tbaa !5
  br label %while.end83, !dbg !123

else117:                                          ; preds = %merge108
  br label %merge118, !dbg !123

merge118:                                         ; preds = %else117, %post.break121
  %ifval122 = phi i64 [ 0, %post.break121 ], [ 0, %else117 ], !dbg !123
  %i123 = load i64, ptr %i, align 8, !dbg !124, !tbaa !5
  %add124 = add i64 %i123, 1, !dbg !124
  store i64 %add124, ptr %i, align 8, !dbg !124, !tbaa !5
  br label %while.cond81, !dbg !124

post.break121:                                    ; No predecessors!
  br label %merge118, !dbg !123

post.cont125:                                     ; No predecessors!
  br label %merge78, !dbg !117

and.rhs130:                                       ; preds = %merge78
  %i132 = load i64, ptr %i, align 8, !dbg !117, !tbaa !5
  %add133 = add i64 %i132, 1, !dbg !117
  %len134 = load i64, ptr %len, align 8, !dbg !117, !tbaa !5
  %lt135 = icmp slt i64 %add133, %len134, !dbg !117
  %lt.i64136 = zext i1 %lt135 to i64, !dbg !117
  %and.r137 = trunc i64 %lt.i64136 to i1, !dbg !117
  br label %and.merge131, !dbg !117

and.merge131:                                     ; preds = %and.rhs130, %merge78
  %and138 = phi i64 [ 0, %merge78 ], [ %lt.i64136, %and.rhs130 ], !dbg !117
  %and.l139 = trunc i64 %and138 to i1, !dbg !117
  br i1 %and.l139, label %and.rhs140, label %and.merge141, !dbg !117

and.rhs140:                                       ; preds = %and.merge131
  %s142 = load i64, ptr %s, align 8, !dbg !117, !tbaa !5
  %i143 = load i64, ptr %i, align 8, !dbg !117, !tbaa !5
  %add144 = add i64 %i143, 1, !dbg !117
  %call145 = call i64 @byte_at(i64 %s142, i64 %add144), !dbg !117
  %eq146 = icmp eq i64 %call145, 34, !dbg !117
  %eq.i64147 = zext i1 %eq146 to i64, !dbg !117
  %and.r148 = trunc i64 %eq.i64147 to i1, !dbg !117
  br label %and.merge141, !dbg !117

and.merge141:                                     ; preds = %and.rhs140, %and.merge131
  %and149 = phi i64 [ 0, %and.merge131 ], [ %eq.i64147, %and.rhs140 ], !dbg !117
  %cond150 = trunc i64 %and149 to i1, !dbg !117
  br i1 %cond150, label %then151, label %else152, !dbg !117

then151:                                          ; preds = %and.merge141
  %i154 = load i64, ptr %i, align 8, !dbg !125, !tbaa !5
  %add155 = add i64 %i154, 2, !dbg !125
  store i64 %add155, ptr %i, align 8, !dbg !125, !tbaa !5
  br label %while.cond156, !dbg !126

else152:                                          ; preds = %and.merge141
  br label %merge153, !dbg !127

merge153:                                         ; preds = %else152, %post.cont180
  %ifval181 = phi i64 [ 0, %post.cont180 ], [ 0, %else152 ], !dbg !127
  %eq182 = icmp eq i64 %call, 123, !dbg !127
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !127
  %cond184 = trunc i64 %eq.i64183 to i1, !dbg !127
  br i1 %cond184, label %then185, label %else186, !dbg !127

while.cond156:                                    ; preds = %merge173, %then151
  %i159 = load i64, ptr %i, align 8, !dbg !126, !tbaa !5
  %len160 = load i64, ptr %len, align 8, !dbg !126, !tbaa !5
  %lt161 = icmp slt i64 %i159, %len160, !dbg !126
  %lt.i64162 = zext i1 %lt161 to i64, !dbg !126
  %cond163 = trunc i64 %lt.i64162 to i1, !dbg !126
  br i1 %cond163, label %while.body157, label %while.end158, !dbg !126

while.body157:                                    ; preds = %while.cond156
  %s164 = load i64, ptr %s, align 8, !dbg !128, !tbaa !5
  %i165 = load i64, ptr %i, align 8, !dbg !128, !tbaa !5
  %call166 = call i64 @byte_at(i64 %s164, i64 %i165), !dbg !128
  %sb167 = alloca i64, align 8, !dbg !128
  store i64 %call166, ptr %sb167, align 8, !dbg !128
    #dbg_declare(ptr %sb167, !92, !DIExpression(), !129)
  %eq168 = icmp eq i64 %call166, 34, !dbg !128
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !128
  %cond170 = trunc i64 %eq.i64169 to i1, !dbg !128
  br i1 %cond170, label %then171, label %else172, !dbg !128

while.end158:                                     ; preds = %then171, %while.cond156
  br label %while.cond, !dbg !127

then171:                                          ; preds = %while.body157
  %i174 = load i64, ptr %i, align 8, !dbg !130, !tbaa !5
  %add175 = add i64 %i174, 1, !dbg !130
  store i64 %add175, ptr %i, align 8, !dbg !130, !tbaa !5
  br label %while.end158, !dbg !131

else172:                                          ; preds = %while.body157
  br label %merge173, !dbg !131

merge173:                                         ; preds = %else172, %post.break176
  %ifval177 = phi i64 [ 0, %post.break176 ], [ 0, %else172 ], !dbg !131
  %i178 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %add179 = add i64 %i178, 1, !dbg !132
  store i64 %add179, ptr %i, align 8, !dbg !132, !tbaa !5
  br label %while.cond156, !dbg !132

post.break176:                                    ; No predecessors!
  br label %merge173, !dbg !131

post.cont180:                                     ; No predecessors!
  br label %merge153, !dbg !127

then185:                                          ; preds = %merge153
  %depth188 = load i64, ptr %depth, align 8, !dbg !133, !tbaa !5
  %add189 = add i64 %depth188, 1, !dbg !133
  store i64 %add189, ptr %depth, align 8, !dbg !133, !tbaa !5
  br label %merge187, !dbg !133

else186:                                          ; preds = %merge153
  br label %merge187, !dbg !133

merge187:                                         ; preds = %else186, %then185
  %ifval190 = phi i64 [ %add189, %then185 ], [ 0, %else186 ], !dbg !133
  %eq191 = icmp eq i64 %call, 125, !dbg !133
  %eq.i64192 = zext i1 %eq191 to i64, !dbg !133
  %cond193 = trunc i64 %eq.i64192 to i1, !dbg !133
  br i1 %cond193, label %then194, label %else195, !dbg !133

then194:                                          ; preds = %merge187
  %depth197 = load i64, ptr %depth, align 8, !dbg !134, !tbaa !5
  %sub = sub i64 %depth197, 1, !dbg !134
  store i64 %sub, ptr %depth, align 8, !dbg !134, !tbaa !5
  %depth198 = load i64, ptr %depth, align 8, !dbg !134, !tbaa !5
  %eq199 = icmp eq i64 %depth198, 0, !dbg !134
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !134
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !134
  br i1 %cond201, label %then202, label %else203, !dbg !134

else195:                                          ; preds = %merge187
  br label %merge196, !dbg !135

merge196:                                         ; preds = %else195, %merge204
  %ifval206 = phi i64 [ 0, %merge204 ], [ 0, %else195 ], !dbg !135
  %i207 = load i64, ptr %i, align 8, !dbg !136, !tbaa !5
  %add208 = add i64 %i207, 1, !dbg !136
  store i64 %add208, ptr %i, align 8, !dbg !136, !tbaa !5
  br label %while.cond, !dbg !136

then202:                                          ; preds = %then194
  %i205 = load i64, ptr %i, align 8, !dbg !135, !tbaa !5
  ret i64 %i205, !dbg !135

else203:                                          ; preds = %then194
  br label %merge204, !dbg !135

merge204:                                         ; preds = %else203
  br label %merge196, !dbg !135
}

declare i64 @Parser.error(i64, i64, i64)

declare i64 @slice(i64, i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @Parser.new(i64, i64)

declare i64 @Parser.error_count(i64)

declare i64 @Parser.cur_kind(i64)

declare i64 @List.len(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/interp_string.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_interpolation_expr", linkageName: "Parser.parse_interpolation_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 20, column: 9, scope: !2)
!10 = distinct !DISubprogram(name: "Parser.parse_interp_string", linkageName: "Parser.parse_interp_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24}
!12 = !DILocalVariable(name: "len", scope: !10, file: !1, line: 35, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "parts", scope: !10, file: !1, line: 39, type: !13)
!15 = !DILocalVariable(name: "exprs", scope: !10, file: !1, line: 40, type: !13)
!16 = !DILocalVariable(name: "current", scope: !10, file: !1, line: 41, type: !13)
!17 = !DILocalVariable(name: "part_start", scope: !10, file: !1, line: 42, type: !13)
!18 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 43, type: !13)
!19 = !DILocalVariable(name: "ch", scope: !10, file: !1, line: 45, type: !13)
!20 = !DILocalVariable(name: "brace_end", scope: !10, file: !1, line: 53, type: !13)
!21 = !DILocalVariable(name: "brace_start", scope: !10, file: !1, line: 63, type: !13)
!22 = !DILocalVariable(name: "brace_text", scope: !10, file: !1, line: 64, type: !13)
!23 = !DILocalVariable(name: "sub", scope: !10, file: !1, line: 83, type: !13)
!24 = !DILocalVariable(name: "e", scope: !10, file: !1, line: 84, type: !13)
!25 = !DILocation(line: 35, column: 9, scope: !10)
!26 = !DILocation(line: 35, scope: !10)
!27 = !DILocation(line: 37, column: 13, scope: !10)
!28 = !DILocation(line: 39, column: 9, scope: !10)
!29 = !DILocation(line: 39, scope: !10)
!30 = !DILocation(line: 40, column: 9, scope: !10)
!31 = !DILocation(line: 40, scope: !10)
!32 = !DILocation(line: 41, column: 9, scope: !10)
!33 = !DILocation(line: 41, scope: !10)
!34 = !DILocation(line: 42, column: 9, scope: !10)
!35 = !DILocation(line: 42, scope: !10)
!36 = !DILocation(line: 43, column: 9, scope: !10)
!37 = !DILocation(line: 43, scope: !10)
!38 = !DILocation(line: 44, column: 9, scope: !10)
!39 = !DILocation(line: 45, column: 13, scope: !10)
!40 = !DILocation(line: 45, scope: !10)
!41 = !DILocation(line: 94, column: 15, scope: !10)
!42 = !DILocation(line: 48, column: 19, scope: !10)
!43 = !DILocation(line: 49, column: 17, scope: !10)
!44 = !DILocation(line: 53, column: 17, scope: !10)
!45 = !DILocation(line: 53, scope: !10)
!46 = !DILocation(line: 92, column: 17, scope: !10)
!47 = !DILocation(line: 61, column: 21, scope: !10)
!48 = !DILocation(line: 63, column: 17, scope: !10)
!49 = !DILocation(line: 63, scope: !10)
!50 = !DILocation(line: 64, column: 17, scope: !10)
!51 = !DILocation(line: 64, scope: !10)
!52 = !DILocation(line: 57, column: 33, scope: !10)
!53 = !DILocation(line: 59, column: 32, scope: !10)
!54 = !DILocation(line: 60, column: 23, scope: !10)
!55 = !DILocation(line: 72, column: 21, scope: !10)
!56 = !DILocation(line: 68, column: 33, scope: !10)
!57 = !DILocation(line: 70, column: 23, scope: !10)
!58 = !DILocation(line: 71, column: 32, scope: !10)
!59 = !DILocation(line: 76, column: 29, scope: !10)
!60 = !DILocation(line: 79, column: 25, scope: !10)
!61 = !DILocation(line: 80, column: 19, scope: !10)
!62 = !DILocation(line: 81, column: 28, scope: !10)
!63 = !DILocation(line: 83, column: 17, scope: !10)
!64 = !DILocation(line: 83, scope: !10)
!65 = !DILocation(line: 84, column: 17, scope: !10)
!66 = !DILocation(line: 84, scope: !10)
!67 = !DILocation(line: 97, column: 21, scope: !10)
!68 = !DILocation(line: 101, column: 13, scope: !10)
!69 = !DILocation(line: 103, column: 9, scope: !10)
!70 = distinct !DISubprogram(name: "interpstr_has_brace", linkageName: "interpstr_has_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73}
!72 = !DILocalVariable(name: "i", scope: !70, file: !1, line: 108, type: !13)
!73 = !DILocalVariable(name: "ch", scope: !70, file: !1, line: 110, type: !13)
!74 = !DILocation(line: 108, column: 5, scope: !70)
!75 = !DILocation(line: 108, scope: !70)
!76 = !DILocation(line: 109, column: 5, scope: !70)
!77 = !DILocation(line: 110, column: 9, scope: !70)
!78 = !DILocation(line: 110, scope: !70)
!79 = !DILocation(line: 118, column: 5, scope: !70)
!80 = !DILocation(line: 112, column: 15, scope: !70)
!81 = !DILocation(line: 113, column: 13, scope: !70)
!82 = !DILocation(line: 115, column: 24, scope: !70)
!83 = !DILocation(line: 116, column: 11, scope: !70)
!84 = distinct !DISubprogram(name: "interpstr_find_close", linkageName: "interpstr_find_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88, !89, !90, !91, !92}
!86 = !DILocalVariable(name: "i", scope: !84, file: !1, line: 132, type: !13)
!87 = !DILocalVariable(name: "depth", scope: !84, file: !1, line: 133, type: !13)
!88 = !DILocalVariable(name: "cb", scope: !84, file: !1, line: 135, type: !13)
!89 = !DILocalVariable(name: "nx", scope: !84, file: !1, line: 137, type: !13)
!90 = !DILocalVariable(name: "sb", scope: !84, file: !1, line: 144, type: !13)
!91 = !DILocalVariable(name: "sb", scope: !84, file: !1, line: 166, type: !13)
!92 = !DILocalVariable(name: "sb", scope: !84, file: !1, line: 183, type: !13)
!93 = !DILocation(line: 132, column: 5, scope: !84)
!94 = !DILocation(line: 132, scope: !84)
!95 = !DILocation(line: 133, column: 5, scope: !84)
!96 = !DILocation(line: 133, scope: !84)
!97 = !DILocation(line: 134, column: 5, scope: !84)
!98 = !DILocation(line: 135, column: 9, scope: !84)
!99 = !DILocation(line: 135, scope: !84)
!100 = !DILocation(line: 199, column: 5, scope: !84)
!101 = !DILocation(line: 137, column: 13, scope: !84)
!102 = !DILocation(line: 137, scope: !84)
!103 = !DILocation(line: 158, column: 13, scope: !84)
!104 = !DILocation(line: 142, column: 19, scope: !84)
!105 = !DILocation(line: 143, column: 17, scope: !84)
!106 = !DILocation(line: 155, column: 17, scope: !84)
!107 = !DILocation(line: 157, column: 15, scope: !84)
!108 = !DILocation(line: 144, column: 21, scope: !84)
!109 = !DILocation(line: 144, scope: !84)
!110 = !DILocation(line: 151, column: 25, scope: !84)
!111 = !DILocation(line: 153, column: 23, scope: !84)
!112 = !DILocation(line: 147, column: 31, scope: !84)
!113 = !DILocation(line: 148, column: 29, scope: !84)
!114 = !DILocation(line: 150, column: 27, scope: !84)
!115 = !DILocation(line: 164, column: 15, scope: !84)
!116 = !DILocation(line: 165, column: 13, scope: !84)
!117 = !DILocation(line: 177, column: 13, scope: !84)
!118 = !DILocation(line: 166, column: 17, scope: !84)
!119 = !DILocation(line: 166, scope: !84)
!120 = !DILocation(line: 168, column: 23, scope: !84)
!121 = !DILocation(line: 169, column: 21, scope: !84)
!122 = !DILocation(line: 172, column: 23, scope: !84)
!123 = !DILocation(line: 173, column: 21, scope: !84)
!124 = !DILocation(line: 175, column: 19, scope: !84)
!125 = !DILocation(line: 181, column: 15, scope: !84)
!126 = !DILocation(line: 182, column: 13, scope: !84)
!127 = !DILocation(line: 190, column: 13, scope: !84)
!128 = !DILocation(line: 183, column: 17, scope: !84)
!129 = !DILocation(line: 183, scope: !84)
!130 = !DILocation(line: 185, column: 23, scope: !84)
!131 = !DILocation(line: 186, column: 21, scope: !84)
!132 = !DILocation(line: 188, column: 19, scope: !84)
!133 = !DILocation(line: 192, column: 30, scope: !84)
!134 = !DILocation(line: 194, column: 19, scope: !84)
!135 = !DILocation(line: 195, column: 29, scope: !84)
!136 = !DILocation(line: 197, column: 11, scope: !84)
