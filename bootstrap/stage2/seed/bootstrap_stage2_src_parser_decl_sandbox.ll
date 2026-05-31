; ModuleID = 'bootstrap/stage2/src/parser/decl_sandbox.vl'
source_filename = "bootstrap/stage2/src/parser/decl_sandbox.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"expected '(' after @sandbox\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"expected sandbox profile-builder name string\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"expected ')' after @sandbox profile name\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"@sandbox profile name must not be empty\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"sandbox:\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"sandbox:\00" }>
@.vstr.11 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"__vela_install_sandbox\00" }>

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_substr_after(i64, i64)

define internal i64 @__sandbox_str_starts_with(i64 %0, i64 %1) !dbg !2 {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 8
  %prefix = alloca i64, align 8
  store i64 %1, ptr %prefix, align 8
  %s1 = load i64, ptr %s, align 8, !dbg !10, !tbaa !11
  %call = call i64 @strlen(i64 %s1), !dbg !10
  %slen = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %slen, align 8, !dbg !10
    #dbg_declare(ptr %slen, !6, !DIExpression(), !15)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !16, !tbaa !11
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !16
  %plen = alloca i64, align 8, !dbg !16
  store i64 %call3, ptr %plen, align 8, !dbg !16
    #dbg_declare(ptr %plen, !8, !DIExpression(), !17)
  %lt = icmp slt i64 %call, %call3, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i64 0, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !19
  store i64 0, ptr %i, align 8, !dbg !19, !tbaa !11
    #dbg_declare(ptr %i, !9, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge17, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %lt5 = icmp slt i64 %i4, %call3, !dbg !21
  %lt.i646 = zext i1 %lt5 to i64, !dbg !21
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !21
  br i1 %cond7, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %s8 = load i64, ptr %s, align 8, !dbg !21, !tbaa !11
  %i9 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %call10 = call i64 @byte_at(i64 %s8, i64 %i9), !dbg !21
  %prefix11 = load i64, ptr %prefix, align 8, !dbg !21, !tbaa !11
  %i12 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %call13 = call i64 @byte_at(i64 %prefix11, i64 %i12), !dbg !21
  %ne = icmp ne i64 %call10, %call13, !dbg !21
  %ne.i64 = zext i1 %ne to i64, !dbg !21
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !21
  br i1 %cond14, label %then15, label %else16, !dbg !21

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !22

then15:                                           ; preds = %while.body
  ret i64 0, !dbg !23

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !23

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !24, !tbaa !11
  %add = add i64 %i18, 1, !dbg !24
  store i64 %add, ptr %i, align 8, !dbg !24, !tbaa !11
  br label %while.cond, !dbg !24
}

define internal i64 @__sandbox_str_after_colon(i64 %0) !dbg !25 {
entry:
  %s = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %s, align 8, !dbg !22
  %s1 = load i64, ptr %s, align 8, !dbg !29, !tbaa !11
  %call = call i64 @strlen(i64 %s1), !dbg !29
  %slen = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %slen, align 8, !dbg !29
    #dbg_declare(ptr %slen, !27, !DIExpression(), !30)
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31, !tbaa !11
    #dbg_declare(ptr %i, !28, !DIExpression(), !32)
  br label %while.cond, !dbg !33

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !33, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !33
  %lt.i64 = zext i1 %lt to i64, !dbg !33
  %cond = trunc i64 %lt.i64 to i1, !dbg !33
  br i1 %cond, label %while.body, label %while.end, !dbg !33

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !33, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !33, !tbaa !11
  %call5 = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !33
  %eq = icmp eq i64 %call5, 58, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !33
  br i1 %cond6, label %then, label %else, !dbg !33

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !34

then:                                             ; preds = %while.body
  %s7 = load i64, ptr %s, align 8, !dbg !35, !tbaa !11
  %i8 = load i64, ptr %i, align 8, !dbg !35, !tbaa !11
  %add = add i64 %i8, 1, !dbg !35
  %call9 = call i64 @__vela_substr_after(i64 %s7, i64 %add), !dbg !35
  ret i64 %call9, !dbg !35

else:                                             ; preds = %while.body
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !36, !tbaa !11
  %add11 = add i64 %i10, 1, !dbg !36
  store i64 %add11, ptr %i, align 8, !dbg !36, !tbaa !11
  br label %while.cond, !dbg !36
}

define i64 @Parser.parse_sandbox_annotation_args(i64 %0, i64 %1) !dbg !37 {
entry:
  %self = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %self, align 8, !dbg !34
  %at_pos = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %at_pos, align 8, !dbg !34
  %self1 = load i64, ptr %self, align 8, !dbg !34, !tbaa !11
  %call = call i64 @Parser.check(i64 %self1, i64 53), !dbg !34
  %not.cmp = icmp eq i64 %call, 0, !dbg !34
  %not = zext i1 %not.cmp to i64, !dbg !34
  %cond = trunc i64 %not to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !34, !tbaa !11
  %at_pos3 = load i64, ptr %at_pos, align 8, !dbg !34, !tbaa !11
  %call4 = call i64 @Parser.error(i64 %self2, i64 %at_pos3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %call6 = call i64 @Parser.advance(i64 %self5), !dbg !40
  %self7 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %call8 = call i64 @Parser.check(i64 %self7, i64 6), !dbg !40
  %not.cmp9 = icmp eq i64 %call8, 0, !dbg !40
  %not10 = zext i1 %not.cmp9 to i64, !dbg !40
  %cond11 = trunc i64 %not10 to i1, !dbg !40
  br i1 %cond11, label %then12, label %else13, !dbg !40

then12:                                           ; preds = %merge
  %self15 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %at_pos16 = load i64, ptr %at_pos, align 8, !dbg !40, !tbaa !11
  %call17 = call i64 @Parser.error(i64 %self15, i64 %at_pos16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !40
  br label %while.cond, !dbg !41

else13:                                           ; preds = %merge
  br label %merge14, !dbg !42

merge14:                                          ; preds = %else13
  %self37 = load i64, ptr %self, align 8, !dbg !43, !tbaa !11
  %call38 = call i64 @Parser.parse_string_content(i64 %self37), !dbg !43
  %profile = alloca i64, align 8, !dbg !43
  store i64 %call38, ptr %profile, align 8, !dbg !43
    #dbg_declare(ptr %profile, !39, !DIExpression(), !44)
  %self39 = load i64, ptr %self, align 8, !dbg !43, !tbaa !11
  %call40 = call i64 @Parser.check(i64 %self39, i64 54), !dbg !43
  %not.cmp41 = icmp eq i64 %call40, 0, !dbg !43
  %not42 = zext i1 %not.cmp41 to i64, !dbg !43
  %cond43 = trunc i64 %not42 to i1, !dbg !43
  br i1 %cond43, label %then44, label %else45, !dbg !43

while.cond:                                       ; preds = %while.body, %then12
  %self18 = load i64, ptr %self, align 8, !dbg !41, !tbaa !11
  %call19 = call i64 @Parser.check(i64 %self18, i64 54), !dbg !41
  %not.cmp20 = icmp eq i64 %call19, 0, !dbg !41
  %not21 = zext i1 %not.cmp20 to i64, !dbg !41
  %and.l = trunc i64 %not21 to i1, !dbg !41
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !41

while.body:                                       ; preds = %and.merge
  %self27 = load i64, ptr %self, align 8, !dbg !41, !tbaa !11
  %call28 = call i64 @Parser.advance(i64 %self27), !dbg !41
  br label %while.cond, !dbg !41

while.end:                                        ; preds = %and.merge
  %self29 = load i64, ptr %self, align 8, !dbg !41, !tbaa !11
  %call30 = call i64 @Parser.check(i64 %self29, i64 54), !dbg !41
  %cond31 = trunc i64 %call30 to i1, !dbg !41
  br i1 %cond31, label %then32, label %else33, !dbg !41

and.rhs:                                          ; preds = %while.cond
  %self22 = load i64, ptr %self, align 8, !dbg !41, !tbaa !11
  %call23 = call i64 @Parser.at_end(i64 %self22), !dbg !41
  %not.cmp24 = icmp eq i64 %call23, 0, !dbg !41
  %not25 = zext i1 %not.cmp24 to i64, !dbg !41
  %and.r = trunc i64 %not25 to i1, !dbg !41
  br label %and.merge, !dbg !41

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not25, %and.rhs ], !dbg !41
  %cond26 = trunc i64 %and to i1, !dbg !41
  br i1 %cond26, label %while.body, label %while.end, !dbg !41

then32:                                           ; preds = %while.end
  %self35 = load i64, ptr %self, align 8, !dbg !41, !tbaa !11
  %call36 = call i64 @Parser.advance(i64 %self35), !dbg !41
  br label %merge34, !dbg !41

else33:                                           ; preds = %while.end
  br label %merge34, !dbg !41

merge34:                                          ; preds = %else33, %then32
  %ifval = phi i64 [ %call36, %then32 ], [ 0, %else33 ], !dbg !41
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !42

then44:                                           ; preds = %merge14
  %self47 = load i64, ptr %self, align 8, !dbg !43, !tbaa !11
  %at_pos48 = load i64, ptr %at_pos, align 8, !dbg !43, !tbaa !11
  %call49 = call i64 @Parser.error(i64 %self47, i64 %at_pos48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !45

else45:                                           ; preds = %merge14
  br label %merge46, !dbg !45

merge46:                                          ; preds = %else45
  %self50 = load i64, ptr %self, align 8, !dbg !45, !tbaa !11
  %call51 = call i64 @Parser.advance(i64 %self50), !dbg !45
  %call52 = call i64 @strlen(i64 %call38), !dbg !45
  %eq = icmp eq i64 %call52, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond53 = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond53, label %then54, label %else55, !dbg !45

then54:                                           ; preds = %merge46
  %self57 = load i64, ptr %self, align 8, !dbg !45, !tbaa !11
  %at_pos58 = load i64, ptr %at_pos, align 8, !dbg !45, !tbaa !11
  %call59 = call i64 @Parser.error(i64 %self57, i64 %at_pos58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !45
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !46

else55:                                           ; preds = %merge46
  br label %merge56, !dbg !46

merge56:                                          ; preds = %else55
  %call60 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call38), !dbg !47
  ret i64 %call60, !dbg !47
}

declare i64 @Parser.check(i64, i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.at_end(i64)

declare i64 @Parser.parse_string_content(i64)

define i64 @Parser.inject_sandbox_installs(i64 %0, i64 %1, i64 %2) !dbg !48 {
entry:
  %self = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %self, align 8, !dbg !47
  %body = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %body, align 8, !dbg !47
  %fn_pos = alloca i64, align 8, !dbg !47
  store i64 %2, ptr %fn_pos, align 8, !dbg !47
  %self1 = load i64, ptr %self, align 8, !dbg !62, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !62
  %pending_annotations = load i64, ptr %field, align 8, !dbg !62
  %anns = alloca i64, align 8, !dbg !62
  store i64 %pending_annotations, ptr %anns, align 8, !dbg !62
    #dbg_declare(ptr %anns, !50, !DIExpression(), !63)
  %call = call i64 @List.len(i64 %pending_annotations), !dbg !64
  %ann_count = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %ann_count, align 8, !dbg !64
    #dbg_declare(ptr %ann_count, !51, !DIExpression(), !65)
  %eq = icmp eq i64 %call, 0, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  %body2 = load i64, ptr %body, align 8, !dbg !66, !tbaa !11
  ret i64 %body2, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %installs = alloca i64, align 8, !dbg !67
  %call3 = call i64 @List.new(), !dbg !67
  store i64 %call3, ptr %installs, align 8, !dbg !67, !tbaa !11
    #dbg_declare(ptr %installs, !52, !DIExpression(), !68)
  %ai = alloca i64, align 8, !dbg !69
  store i64 0, ptr %ai, align 8, !dbg !69, !tbaa !11
    #dbg_declare(ptr %ai, !53, !DIExpression(), !70)
  br label %while.cond, !dbg !71

while.cond:                                       ; preds = %merge11, %merge
  %ai4 = load i64, ptr %ai, align 8, !dbg !71, !tbaa !11
  %lt = icmp slt i64 %ai4, %call, !dbg !71
  %lt.i64 = zext i1 %lt to i64, !dbg !71
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !71
  br i1 %cond5, label %while.body, label %while.end, !dbg !71

while.body:                                       ; preds = %while.cond
  %ai6 = load i64, ptr %ai, align 8, !dbg !72, !tbaa !11
  %idx = call i64 @List.__index(i64 %pending_annotations, i64 %ai6), !dbg !72
  %ann = alloca i64, align 8, !dbg !72
  store i64 %idx, ptr %ann, align 8, !dbg !72
    #dbg_declare(ptr %ann, !54, !DIExpression(), !73)
  %call7 = call i64 @__sandbox_str_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !72
  %cond8 = trunc i64 %call7 to i1, !dbg !72
  br i1 %cond8, label %then9, label %else10, !dbg !72

while.end:                                        ; preds = %while.cond
  %installs25 = load i64, ptr %installs, align 8, !dbg !74, !tbaa !11
  %call26 = call i64 @List.len(i64 %installs25), !dbg !74
  %inject_count = alloca i64, align 8, !dbg !74
  store i64 %call26, ptr %inject_count, align 8, !dbg !74
    #dbg_declare(ptr %inject_count, !56, !DIExpression(), !75)
  %eq27 = icmp eq i64 %call26, 0, !dbg !74
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !74
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !74
  br i1 %cond29, label %then30, label %else31, !dbg !74

then9:                                            ; preds = %while.body
  %call12 = call i64 @__sandbox_str_after_colon(i64 %idx), !dbg !76
  %profile_name = alloca i64, align 8, !dbg !76
  store i64 %call12, ptr %profile_name, align 8, !dbg !76
    #dbg_declare(ptr %profile_name, !55, !DIExpression(), !77)
  %call13 = call i64 @strlen(i64 %call12), !dbg !76
  %gt = icmp sgt i64 %call13, 0, !dbg !76
  %gt.i64 = zext i1 %gt to i64, !dbg !76
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !76
  br i1 %cond14, label %then15, label %else16, !dbg !76

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !76

merge11:                                          ; preds = %else10, %merge17
  %ifval23 = phi i64 [ %ifval, %merge17 ], [ 0, %else10 ], !dbg !76
  %ai24 = load i64, ptr %ai, align 8, !dbg !78, !tbaa !11
  %add = add i64 %ai24, 1, !dbg !78
  store i64 %add, ptr %ai, align 8, !dbg !78, !tbaa !11
  br label %while.cond, !dbg !78

then15:                                           ; preds = %then9
  %installs18 = load i64, ptr %installs, align 8, !dbg !76, !tbaa !11
  %self19 = load i64, ptr %self, align 8, !dbg !76, !tbaa !11
  %fn_pos20 = load i64, ptr %fn_pos, align 8, !dbg !76, !tbaa !11
  %call21 = call i64 @Parser.make_sandbox_install_stmt(i64 %self19, i64 %call12, i64 %fn_pos20), !dbg !76
  %call22 = call i64 @List.push(i64 %installs18, i64 %call21), !dbg !76
  br label %merge17, !dbg !76

else16:                                           ; preds = %then9
  br label %merge17, !dbg !76

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call22, %then15 ], [ 0, %else16 ], !dbg !76
  br label %merge11, !dbg !76

then30:                                           ; preds = %while.end
  %body33 = load i64, ptr %body, align 8, !dbg !79, !tbaa !11
  ret i64 %body33, !dbg !79

else31:                                           ; preds = %while.end
  br label %merge32, !dbg !79

merge32:                                          ; preds = %else31
  %new_stmts = alloca i64, align 8, !dbg !80
  %call34 = call i64 @List.new(), !dbg !80
  store i64 %call34, ptr %new_stmts, align 8, !dbg !80, !tbaa !11
    #dbg_declare(ptr %new_stmts, !57, !DIExpression(), !81)
  %ii = alloca i64, align 8, !dbg !82
  store i64 0, ptr %ii, align 8, !dbg !82, !tbaa !11
    #dbg_declare(ptr %ii, !58, !DIExpression(), !83)
  br label %while.cond35, !dbg !84

while.cond35:                                     ; preds = %while.body36, %merge32
  %ii38 = load i64, ptr %ii, align 8, !dbg !84, !tbaa !11
  %lt39 = icmp slt i64 %ii38, %call26, !dbg !84
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !84
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !84
  br i1 %cond41, label %while.body36, label %while.end37, !dbg !84

while.body36:                                     ; preds = %while.cond35
  %new_stmts42 = load i64, ptr %new_stmts, align 8, !dbg !84, !tbaa !11
  %installs43 = load i64, ptr %installs, align 8, !dbg !84, !tbaa !11
  %ii44 = load i64, ptr %ii, align 8, !dbg !84, !tbaa !11
  %idx45 = call i64 @List.__index(i64 %installs43, i64 %ii44), !dbg !84
  %call46 = call i64 @List.push(i64 %new_stmts42, i64 %idx45), !dbg !84
  %ii47 = load i64, ptr %ii, align 8, !dbg !85, !tbaa !11
  %add48 = add i64 %ii47, 1, !dbg !85
  store i64 %add48, ptr %ii, align 8, !dbg !85, !tbaa !11
  br label %while.cond35, !dbg !85

while.end37:                                      ; preds = %while.cond35
  %body49 = load i64, ptr %body, align 8, !dbg !86, !tbaa !11
  %s.ptr50 = inttoptr i64 %body49 to ptr, !dbg !86
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !86
  %stmts = load i64, ptr %field51, align 8, !dbg !86
  %orig = alloca i64, align 8, !dbg !86
  store i64 %stmts, ptr %orig, align 8, !dbg !86
    #dbg_declare(ptr %orig, !59, !DIExpression(), !87)
  %call52 = call i64 @List.len(i64 %stmts), !dbg !88
  %orig_count = alloca i64, align 8, !dbg !88
  store i64 %call52, ptr %orig_count, align 8, !dbg !88
    #dbg_declare(ptr %orig_count, !60, !DIExpression(), !89)
  %oi = alloca i64, align 8, !dbg !90
  store i64 0, ptr %oi, align 8, !dbg !90, !tbaa !11
    #dbg_declare(ptr %oi, !61, !DIExpression(), !91)
  br label %while.cond53, !dbg !92

while.cond53:                                     ; preds = %while.body54, %while.end37
  %oi56 = load i64, ptr %oi, align 8, !dbg !92, !tbaa !11
  %lt57 = icmp slt i64 %oi56, %call52, !dbg !92
  %lt.i6458 = zext i1 %lt57 to i64, !dbg !92
  %cond59 = trunc i64 %lt.i6458 to i1, !dbg !92
  br i1 %cond59, label %while.body54, label %while.end55, !dbg !92

while.body54:                                     ; preds = %while.cond53
  %new_stmts60 = load i64, ptr %new_stmts, align 8, !dbg !92, !tbaa !11
  %oi61 = load i64, ptr %oi, align 8, !dbg !92, !tbaa !11
  %idx62 = call i64 @List.__index(i64 %stmts, i64 %oi61), !dbg !92
  %call63 = call i64 @List.push(i64 %new_stmts60, i64 %idx62), !dbg !92
  %oi64 = load i64, ptr %oi, align 8, !dbg !93, !tbaa !11
  %add65 = add i64 %oi64, 1, !dbg !93
  store i64 %add65, ptr %oi, align 8, !dbg !93, !tbaa !11
  br label %while.cond53, !dbg !93

while.end55:                                      ; preds = %while.cond53
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !94
  %new_stmts66 = load i64, ptr %new_stmts, align 8, !dbg !94, !tbaa !11
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !94
  store i64 %new_stmts66, ptr %field67, align 8, !dbg !94
  %body68 = load i64, ptr %body, align 8, !dbg !94, !tbaa !11
  %s.ptr69 = inttoptr i64 %body68 to ptr, !dbg !94
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 1, !dbg !94
  %lb_pos = load i64, ptr %field70, align 8, !dbg !94
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !94
  store i64 %lb_pos, ptr %field71, align 8, !dbg !94
  %body72 = load i64, ptr %body, align 8, !dbg !94, !tbaa !11
  %s.ptr73 = inttoptr i64 %body72 to ptr, !dbg !94
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 2, !dbg !94
  %rb_pos = load i64, ptr %field74, align 8, !dbg !94
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !94
  store i64 %rb_pos, ptr %field75, align 8, !dbg !94
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !94
  ret i64 %struct.i64, !dbg !94
}

declare i64 @List.len(i64)

declare i64 @List.new()

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @Parser.make_sandbox_install_stmt(i64 %0, i64 %1, i64 %2) !dbg !95 {
entry:
  %self = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %self, align 8, !dbg !94
  %profile_name = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %profile_name, align 8, !dbg !94
  %pos = alloca i64, align 8, !dbg !94
  store i64 %2, ptr %pos, align 8, !dbg !94
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %profile_name1 = load i64, ptr %profile_name, align 8, !dbg !105, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !105
  store i64 %profile_name1, ptr %field, align 8, !dbg !105
  %pos2 = load i64, ptr %pos, align 8, !dbg !105, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !105
  store i64 %pos2, ptr %field3, align 8, !dbg !105
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !105
  %shl = shl i64 %struct.i64, 8, !dbg !105
  %enum = or i64 %shl, 0, !dbg !105
  %builder_ident = alloca i64, align 8, !dbg !105
  store i64 %enum, ptr %builder_ident, align 8, !dbg !105
    #dbg_declare(ptr %builder_ident, !97, !DIExpression(), !106)
  %builder_args = alloca i64, align 8, !dbg !107
  %call = call i64 @List.new(), !dbg !107
  store i64 %call, ptr %builder_args, align 8, !dbg !107, !tbaa !11
    #dbg_declare(ptr %builder_args, !98, !DIExpression(), !108)
  %builder_targs = alloca i64, align 8, !dbg !109
  %call4 = call i64 @List.new(), !dbg !109
  store i64 %call4, ptr %builder_targs, align 8, !dbg !109, !tbaa !11
    #dbg_declare(ptr %builder_targs, !99, !DIExpression(), !110)
  %struct5 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 0, !dbg !111
  store i64 %enum, ptr %field6, align 8, !dbg !111
  %pos7 = load i64, ptr %pos, align 8, !dbg !111, !tbaa !11
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 1, !dbg !111
  store i64 %pos7, ptr %field8, align 8, !dbg !111
  %builder_args9 = load i64, ptr %builder_args, align 8, !dbg !111, !tbaa !11
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 2, !dbg !111
  store i64 %builder_args9, ptr %field10, align 8, !dbg !111
  %pos11 = load i64, ptr %pos, align 8, !dbg !111, !tbaa !11
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 3, !dbg !111
  store i64 %pos11, ptr %field12, align 8, !dbg !111
  %builder_targs13 = load i64, ptr %builder_targs, align 8, !dbg !111, !tbaa !11
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 4, !dbg !111
  store i64 %builder_targs13, ptr %field14, align 8, !dbg !111
  %struct.i6415 = ptrtoint ptr %struct5 to i64, !dbg !111
  %shl16 = shl i64 %struct.i6415, 8, !dbg !111
  %enum17 = or i64 %shl16, 7, !dbg !111
  %builder_call = alloca i64, align 8, !dbg !111
  store i64 %enum17, ptr %builder_call, align 8, !dbg !111
    #dbg_declare(ptr %builder_call, !100, !DIExpression(), !112)
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field19, align 8, !dbg !113
  %pos20 = load i64, ptr %pos, align 8, !dbg !113, !tbaa !11
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !113
  store i64 %pos20, ptr %field21, align 8, !dbg !113
  %struct.i6422 = ptrtoint ptr %struct18 to i64, !dbg !113
  %shl23 = shl i64 %struct.i6422, 8, !dbg !113
  %enum24 = or i64 %shl23, 0, !dbg !113
  %install_ident = alloca i64, align 8, !dbg !113
  store i64 %enum24, ptr %install_ident, align 8, !dbg !113
    #dbg_declare(ptr %install_ident, !101, !DIExpression(), !114)
  %install_args = alloca i64, align 8, !dbg !115
  %call25 = call i64 @List.new(), !dbg !115
  store i64 %call25, ptr %install_args, align 8, !dbg !115, !tbaa !11
    #dbg_declare(ptr %install_args, !102, !DIExpression(), !116)
  %install_args26 = load i64, ptr %install_args, align 8, !dbg !115, !tbaa !11
  %call27 = call i64 @List.push(i64 %install_args26, i64 %enum17), !dbg !115
  %install_targs = alloca i64, align 8, !dbg !117
  %call28 = call i64 @List.new(), !dbg !117
  store i64 %call28, ptr %install_targs, align 8, !dbg !117, !tbaa !11
    #dbg_declare(ptr %install_targs, !103, !DIExpression(), !118)
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !119
  store i64 %enum24, ptr %field30, align 8, !dbg !119
  %pos31 = load i64, ptr %pos, align 8, !dbg !119, !tbaa !11
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !119
  store i64 %pos31, ptr %field32, align 8, !dbg !119
  %install_args33 = load i64, ptr %install_args, align 8, !dbg !119, !tbaa !11
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !119
  store i64 %install_args33, ptr %field34, align 8, !dbg !119
  %pos35 = load i64, ptr %pos, align 8, !dbg !119, !tbaa !11
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 3, !dbg !119
  store i64 %pos35, ptr %field36, align 8, !dbg !119
  %install_targs37 = load i64, ptr %install_targs, align 8, !dbg !119, !tbaa !11
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 4, !dbg !119
  store i64 %install_targs37, ptr %field38, align 8, !dbg !119
  %struct.i6439 = ptrtoint ptr %struct29 to i64, !dbg !119
  %shl40 = shl i64 %struct.i6439, 8, !dbg !119
  %enum41 = or i64 %shl40, 7, !dbg !119
  %install_call = alloca i64, align 8, !dbg !119
  store i64 %enum41, ptr %install_call, align 8, !dbg !119
    #dbg_declare(ptr %install_call, !104, !DIExpression(), !120)
  %struct42 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !121
  %field43 = getelementptr inbounds nuw { i64 }, ptr %struct42, i32 0, i32 0, !dbg !121
  store i64 %enum41, ptr %field43, align 8, !dbg !121
  %struct.i6444 = ptrtoint ptr %struct42 to i64, !dbg !121
  %shl45 = shl i64 %struct.i6444, 8, !dbg !121
  %enum46 = or i64 %shl45, 0, !dbg !121
  ret i64 %enum46, !dbg !121
}

declare noalias ptr @malloc(i32)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl_sandbox.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__sandbox_str_starts_with", linkageName: "__sandbox_str_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "slen", scope: !2, file: !1, line: 33, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "plen", scope: !2, file: !1, line: 34, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 36, type: !7)
!10 = !DILocation(line: 33, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 33, scope: !2)
!16 = !DILocation(line: 34, column: 5, scope: !2)
!17 = !DILocation(line: 34, scope: !2)
!18 = !DILocation(line: 35, column: 22, scope: !2)
!19 = !DILocation(line: 36, column: 5, scope: !2)
!20 = !DILocation(line: 36, scope: !2)
!21 = !DILocation(line: 37, column: 5, scope: !2)
!22 = !DILocation(line: 41, column: 5, scope: !2)
!23 = !DILocation(line: 38, column: 50, scope: !2)
!24 = !DILocation(line: 39, column: 11, scope: !2)
!25 = distinct !DISubprogram(name: "__sandbox_str_after_colon", linkageName: "__sandbox_str_after_colon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28}
!27 = !DILocalVariable(name: "slen", scope: !25, file: !1, line: 45, type: !7)
!28 = !DILocalVariable(name: "i", scope: !25, file: !1, line: 46, type: !7)
!29 = !DILocation(line: 45, column: 5, scope: !25)
!30 = !DILocation(line: 45, scope: !25)
!31 = !DILocation(line: 46, column: 5, scope: !25)
!32 = !DILocation(line: 46, scope: !25)
!33 = !DILocation(line: 47, column: 5, scope: !25)
!34 = !DILocation(line: 53, column: 5, scope: !25)
!35 = !DILocation(line: 49, column: 13, scope: !25)
!36 = !DILocation(line: 51, column: 11, scope: !25)
!37 = distinct !DISubprogram(name: "Parser.parse_sandbox_annotation_args", linkageName: "Parser.parse_sandbox_annotation_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "profile", scope: !37, file: !1, line: 82, type: !7)
!40 = !DILocation(line: 71, column: 13, scope: !37)
!41 = !DILocation(line: 76, column: 13, scope: !37)
!42 = !DILocation(line: 80, column: 13, scope: !37)
!43 = !DILocation(line: 82, column: 9, scope: !37)
!44 = !DILocation(line: 82, scope: !37)
!45 = !DILocation(line: 85, column: 13, scope: !37)
!46 = !DILocation(line: 90, column: 13, scope: !37)
!47 = !DILocation(line: 92, column: 9, scope: !37)
!48 = distinct !DISubprogram(name: "Parser.inject_sandbox_installs", linkageName: "Parser.inject_sandbox_installs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!50 = !DILocalVariable(name: "anns", scope: !48, file: !1, line: 107, type: !7)
!51 = !DILocalVariable(name: "ann_count", scope: !48, file: !1, line: 108, type: !7)
!52 = !DILocalVariable(name: "installs", scope: !48, file: !1, line: 110, type: !7)
!53 = !DILocalVariable(name: "ai", scope: !48, file: !1, line: 111, type: !7)
!54 = !DILocalVariable(name: "ann", scope: !48, file: !1, line: 113, type: !7)
!55 = !DILocalVariable(name: "profile_name", scope: !48, file: !1, line: 115, type: !7)
!56 = !DILocalVariable(name: "inject_count", scope: !48, file: !1, line: 122, type: !7)
!57 = !DILocalVariable(name: "new_stmts", scope: !48, file: !1, line: 124, type: !7)
!58 = !DILocalVariable(name: "ii", scope: !48, file: !1, line: 125, type: !7)
!59 = !DILocalVariable(name: "orig", scope: !48, file: !1, line: 130, type: !7)
!60 = !DILocalVariable(name: "orig_count", scope: !48, file: !1, line: 131, type: !7)
!61 = !DILocalVariable(name: "oi", scope: !48, file: !1, line: 132, type: !7)
!62 = !DILocation(line: 107, column: 9, scope: !48)
!63 = !DILocation(line: 107, scope: !48)
!64 = !DILocation(line: 108, column: 9, scope: !48)
!65 = !DILocation(line: 108, scope: !48)
!66 = !DILocation(line: 109, column: 29, scope: !48)
!67 = !DILocation(line: 110, column: 9, scope: !48)
!68 = !DILocation(line: 110, scope: !48)
!69 = !DILocation(line: 111, column: 9, scope: !48)
!70 = !DILocation(line: 111, scope: !48)
!71 = !DILocation(line: 112, column: 9, scope: !48)
!72 = !DILocation(line: 113, column: 13, scope: !48)
!73 = !DILocation(line: 113, scope: !48)
!74 = !DILocation(line: 122, column: 9, scope: !48)
!75 = !DILocation(line: 122, scope: !48)
!76 = !DILocation(line: 115, column: 17, scope: !48)
!77 = !DILocation(line: 115, scope: !48)
!78 = !DILocation(line: 120, column: 16, scope: !48)
!79 = !DILocation(line: 123, column: 32, scope: !48)
!80 = !DILocation(line: 124, column: 9, scope: !48)
!81 = !DILocation(line: 124, scope: !48)
!82 = !DILocation(line: 125, column: 9, scope: !48)
!83 = !DILocation(line: 125, scope: !48)
!84 = !DILocation(line: 126, column: 9, scope: !48)
!85 = !DILocation(line: 128, column: 16, scope: !48)
!86 = !DILocation(line: 130, column: 9, scope: !48)
!87 = !DILocation(line: 130, scope: !48)
!88 = !DILocation(line: 131, column: 9, scope: !48)
!89 = !DILocation(line: 131, scope: !48)
!90 = !DILocation(line: 132, column: 9, scope: !48)
!91 = !DILocation(line: 132, scope: !48)
!92 = !DILocation(line: 133, column: 9, scope: !48)
!93 = !DILocation(line: 135, column: 16, scope: !48)
!94 = !DILocation(line: 137, column: 9, scope: !48)
!95 = distinct !DISubprogram(name: "Parser.make_sandbox_install_stmt", linkageName: "Parser.make_sandbox_install_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98, !99, !100, !101, !102, !103, !104}
!97 = !DILocalVariable(name: "builder_ident", scope: !95, file: !1, line: 141, type: !7)
!98 = !DILocalVariable(name: "builder_args", scope: !95, file: !1, line: 142, type: !7)
!99 = !DILocalVariable(name: "builder_targs", scope: !95, file: !1, line: 143, type: !7)
!100 = !DILocalVariable(name: "builder_call", scope: !95, file: !1, line: 144, type: !7)
!101 = !DILocalVariable(name: "install_ident", scope: !95, file: !1, line: 151, type: !7)
!102 = !DILocalVariable(name: "install_args", scope: !95, file: !1, line: 152, type: !7)
!103 = !DILocalVariable(name: "install_targs", scope: !95, file: !1, line: 154, type: !7)
!104 = !DILocalVariable(name: "install_call", scope: !95, file: !1, line: 155, type: !7)
!105 = !DILocation(line: 141, column: 9, scope: !95)
!106 = !DILocation(line: 141, scope: !95)
!107 = !DILocation(line: 142, column: 9, scope: !95)
!108 = !DILocation(line: 142, scope: !95)
!109 = !DILocation(line: 143, column: 9, scope: !95)
!110 = !DILocation(line: 143, scope: !95)
!111 = !DILocation(line: 144, column: 9, scope: !95)
!112 = !DILocation(line: 144, scope: !95)
!113 = !DILocation(line: 151, column: 9, scope: !95)
!114 = !DILocation(line: 151, scope: !95)
!115 = !DILocation(line: 152, column: 9, scope: !95)
!116 = !DILocation(line: 152, scope: !95)
!117 = !DILocation(line: 154, column: 9, scope: !95)
!118 = !DILocation(line: 154, scope: !95)
!119 = !DILocation(line: 155, column: 9, scope: !95)
!120 = !DILocation(line: 155, scope: !95)
!121 = !DILocation(line: 162, column: 9, scope: !95)
