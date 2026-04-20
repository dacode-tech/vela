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

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_substr_after(ptr, i64)

define internal i1 @__sandbox_str_starts_with(ptr %0, ptr %1) !dbg !2 {
entry:
  %s = alloca ptr, align 8
  store ptr %0, ptr %s, align 8
  %prefix = alloca ptr, align 8
  store ptr %1, ptr %prefix, align 8
  %s1 = load ptr, ptr %s, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !10
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %call = call i64 @strlen(ptr %a.ptr), !dbg !10
  %slen = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %slen, align 8, !dbg !10
    #dbg_declare(ptr %slen, !6, !DIExpression(), !11)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !12
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !12
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !12
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !12
  %plen = alloca i64, align 8, !dbg !12
  store i64 %call5, ptr %plen, align 8, !dbg !12
    #dbg_declare(ptr %plen, !8, !DIExpression(), !13)
  %lt = icmp slt i64 %call, %call5, !dbg !12
  %lt.i64 = zext i1 %lt to i64, !dbg !12
  %cond = trunc i64 %lt.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i1 false, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15
    #dbg_declare(ptr %i, !9, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge23, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !17
  %lt7 = icmp slt i64 %i6, %call5, !dbg !17
  %lt.i648 = zext i1 %lt7 to i64, !dbg !17
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !17
  br i1 %cond9, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %s10 = load ptr, ptr %s, align 8, !dbg !17
  %v.i6411 = ptrtoint ptr %s10 to i64, !dbg !17
  %i12 = load i64, ptr %i, align 8, !dbg !17
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !17
  %call14 = call i64 @byte_at(ptr %a.ptr13, i64 %i12), !dbg !17
  %prefix15 = load ptr, ptr %prefix, align 8, !dbg !17
  %v.i6416 = ptrtoint ptr %prefix15 to i64, !dbg !17
  %i17 = load i64, ptr %i, align 8, !dbg !17
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !17
  %call19 = call i64 @byte_at(ptr %a.ptr18, i64 %i17), !dbg !17
  %ne = icmp ne i64 %call14, %call19, !dbg !17
  %ne.i64 = zext i1 %ne to i64, !dbg !17
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !17
  br i1 %cond20, label %then21, label %else22, !dbg !17

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !18

then21:                                           ; preds = %while.body
  ret i1 false, !dbg !19

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !19

merge23:                                          ; preds = %else22
  %i24 = load i64, ptr %i, align 8, !dbg !20
  %add = add i64 %i24, 1, !dbg !20
  store i64 %add, ptr %i, align 8, !dbg !20
  br label %while.cond, !dbg !20
}

define internal ptr @__sandbox_str_after_colon(ptr %0) !dbg !21 {
entry:
  %s = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %s, align 8, !dbg !18
  %s1 = load ptr, ptr %s, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !25
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %call = call i64 @strlen(ptr %a.ptr), !dbg !25
  %slen = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %slen, align 8, !dbg !25
    #dbg_declare(ptr %slen, !23, !DIExpression(), !26)
  %i = alloca i64, align 8, !dbg !27
  store i64 0, ptr %i, align 8, !dbg !27
    #dbg_declare(ptr %i, !24, !DIExpression(), !28)
  br label %while.cond, !dbg !29

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !29
  %lt = icmp slt i64 %i2, %call, !dbg !29
  %lt.i64 = zext i1 %lt to i64, !dbg !29
  %cond = trunc i64 %lt.i64 to i1, !dbg !29
  br i1 %cond, label %while.body, label %while.end, !dbg !29

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !29
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !29
  %i5 = load i64, ptr %i, align 8, !dbg !29
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !29
  %call7 = call i64 @byte_at(ptr %a.ptr6, i64 %i5), !dbg !29
  %eq = icmp eq i64 %call7, 58, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !29
  br i1 %cond8, label %then, label %else, !dbg !29

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !30

then:                                             ; preds = %while.body
  %s9 = load ptr, ptr %s, align 8, !dbg !31
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !31
  %i11 = load i64, ptr %i, align 8, !dbg !31
  %add = add i64 %i11, 1, !dbg !31
  %a.ptr12 = inttoptr i64 %v.i6410 to ptr, !dbg !31
  %call13 = call ptr @__vela_substr_after(ptr %a.ptr12, i64 %add), !dbg !31
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !31
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31

else:                                             ; preds = %while.body
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !32
  %add15 = add i64 %i14, 1, !dbg !32
  store i64 %add15, ptr %i, align 8, !dbg !32
  br label %while.cond, !dbg !32
}

define ptr @Parser.parse_sandbox_annotation_args(ptr %0, i64 %1) !dbg !33 {
entry:
  %self = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %self, align 8, !dbg !30
  %at_pos = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %at_pos, align 8, !dbg !30
  %self1 = load i64, ptr %self, align 8, !dbg !30
  %etag = call i64 @TokenKind.LParen(), !dbg !30
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !30
  %not.cmp = icmp eq i64 %call, 0, !dbg !30
  %not = zext i1 %not.cmp to i64, !dbg !30
  %cond = trunc i64 %not to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !30
  %at_pos3 = load i64, ptr %at_pos, align 8, !dbg !30
  %call4 = call i64 @Parser.error(i64 %self2, i64 %at_pos3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !36
  %call6 = call i64 @Parser.advance(i64 %self5), !dbg !36
  %self7 = load i64, ptr %self, align 8, !dbg !36
  %etag8 = call i64 @TokenKind.StringLit(), !dbg !36
  %call9 = call i64 @Parser.check(i64 %self7, i64 %etag8), !dbg !36
  %not.cmp10 = icmp eq i64 %call9, 0, !dbg !36
  %not11 = zext i1 %not.cmp10 to i64, !dbg !36
  %cond12 = trunc i64 %not11 to i1, !dbg !36
  br i1 %cond12, label %then13, label %else14, !dbg !36

then13:                                           ; preds = %merge
  %self16 = load i64, ptr %self, align 8, !dbg !36
  %at_pos17 = load i64, ptr %at_pos, align 8, !dbg !36
  %call18 = call i64 @Parser.error(i64 %self16, i64 %at_pos17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !36
  br label %while.cond, !dbg !37

else14:                                           ; preds = %merge
  br label %merge15, !dbg !38

merge15:                                          ; preds = %else14
  %self40 = load i64, ptr %self, align 8, !dbg !39
  %call41 = call i64 @Parser.parse_string_content(i64 %self40), !dbg !39
  %profile = alloca i64, align 8, !dbg !39
  store i64 %call41, ptr %profile, align 8, !dbg !39
    #dbg_declare(ptr %profile, !35, !DIExpression(), !40)
  %self42 = load i64, ptr %self, align 8, !dbg !39
  %etag43 = call i64 @TokenKind.RParen(), !dbg !39
  %call44 = call i64 @Parser.check(i64 %self42, i64 %etag43), !dbg !39
  %not.cmp45 = icmp eq i64 %call44, 0, !dbg !39
  %not46 = zext i1 %not.cmp45 to i64, !dbg !39
  %cond47 = trunc i64 %not46 to i1, !dbg !39
  br i1 %cond47, label %then48, label %else49, !dbg !39

while.cond:                                       ; preds = %while.body, %then13
  %self19 = load i64, ptr %self, align 8, !dbg !37
  %etag20 = call i64 @TokenKind.RParen(), !dbg !37
  %call21 = call i64 @Parser.check(i64 %self19, i64 %etag20), !dbg !37
  %not.cmp22 = icmp eq i64 %call21, 0, !dbg !37
  %not23 = zext i1 %not.cmp22 to i64, !dbg !37
  %and.l = trunc i64 %not23 to i1, !dbg !37
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !37

while.body:                                       ; preds = %and.merge
  %self29 = load i64, ptr %self, align 8, !dbg !37
  %call30 = call i64 @Parser.advance(i64 %self29), !dbg !37
  br label %while.cond, !dbg !37

while.end:                                        ; preds = %and.merge
  %self31 = load i64, ptr %self, align 8, !dbg !37
  %etag32 = call i64 @TokenKind.RParen(), !dbg !37
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !37
  %cond34 = trunc i64 %call33 to i1, !dbg !37
  br i1 %cond34, label %then35, label %else36, !dbg !37

and.rhs:                                          ; preds = %while.cond
  %self24 = load i64, ptr %self, align 8, !dbg !37
  %call25 = call i64 @Parser.at_end(i64 %self24), !dbg !37
  %not.cmp26 = icmp eq i64 %call25, 0, !dbg !37
  %not27 = zext i1 %not.cmp26 to i64, !dbg !37
  %and.r = trunc i64 %not27 to i1, !dbg !37
  br label %and.merge, !dbg !37

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not27, %and.rhs ], !dbg !37
  %cond28 = trunc i64 %and to i1, !dbg !37
  br i1 %cond28, label %while.body, label %while.end, !dbg !37

then35:                                           ; preds = %while.end
  %self38 = load i64, ptr %self, align 8, !dbg !37
  %call39 = call i64 @Parser.advance(i64 %self38), !dbg !37
  br label %merge37, !dbg !37

else36:                                           ; preds = %while.end
  br label %merge37, !dbg !37

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !38

then48:                                           ; preds = %merge15
  %self51 = load i64, ptr %self, align 8, !dbg !39
  %at_pos52 = load i64, ptr %at_pos, align 8, !dbg !39
  %call53 = call i64 @Parser.error(i64 %self51, i64 %at_pos52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !39
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !41

else49:                                           ; preds = %merge15
  br label %merge50, !dbg !41

merge50:                                          ; preds = %else49
  %self54 = load i64, ptr %self, align 8, !dbg !41
  %call55 = call i64 @Parser.advance(i64 %self54), !dbg !41
  %a.ptr = inttoptr i64 %call41 to ptr, !dbg !41
  %call56 = call i64 @strlen(ptr %a.ptr), !dbg !41
  %eq = icmp eq i64 %call56, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond57 = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond57, label %then58, label %else59, !dbg !41

then58:                                           ; preds = %merge50
  %self61 = load i64, ptr %self, align 8, !dbg !41
  %at_pos62 = load i64, ptr %at_pos, align 8, !dbg !41
  %call63 = call i64 @Parser.error(i64 %self61, i64 %at_pos62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !41
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !42

else59:                                           ; preds = %merge50
  br label %merge60, !dbg !42

merge60:                                          ; preds = %else59
  %a.ptr64 = inttoptr i64 %call41 to ptr, !dbg !43
  %call65 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), ptr %a.ptr64), !dbg !43
  %r.nat = ptrtoint ptr %call65 to i64, !dbg !43
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.LParen()

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.advance(i64)

declare i64 @TokenKind.StringLit()

declare i64 @TokenKind.RParen()

declare i64 @Parser.at_end(i64)

declare i64 @Parser.parse_string_content(i64)

define i64 @Parser.inject_sandbox_installs(ptr %0, i64 %1, i64 %2) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %self, align 8, !dbg !43
  %body = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %body, align 8, !dbg !43
  %fn_pos = alloca i64, align 8, !dbg !43
  store i64 %2, ptr %fn_pos, align 8, !dbg !43
  %self1 = load i64, ptr %self, align 8, !dbg !58
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !58
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !58
  %anns = alloca i64, align 8, !dbg !58
  store i64 %fget, ptr %anns, align 8, !dbg !58
    #dbg_declare(ptr %anns, !46, !DIExpression(), !59)
  %call = call i64 @List.len(i64 %fget), !dbg !60
  %ann_count = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %ann_count, align 8, !dbg !60
    #dbg_declare(ptr %ann_count, !47, !DIExpression(), !61)
  %eq = icmp eq i64 %call, 0, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  %body2 = load i64, ptr %body, align 8, !dbg !62
  ret i64 %body2, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %installs = alloca i64, align 8, !dbg !63
  %call3 = call i64 @List.new(), !dbg !63
  store i64 %call3, ptr %installs, align 8, !dbg !63
    #dbg_declare(ptr %installs, !48, !DIExpression(), !64)
  %ai = alloca i64, align 8, !dbg !65
  store i64 0, ptr %ai, align 8, !dbg !65
    #dbg_declare(ptr %ai, !49, !DIExpression(), !66)
  br label %while.cond, !dbg !67

while.cond:                                       ; preds = %merge11, %merge
  %ai4 = load i64, ptr %ai, align 8, !dbg !67
  %lt = icmp slt i64 %ai4, %call, !dbg !67
  %lt.i64 = zext i1 %lt to i64, !dbg !67
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !67
  br i1 %cond5, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %ai6 = load i64, ptr %ai, align 8, !dbg !68
  %idx = call i64 @List.__index(i64 %fget, i64 %ai6), !dbg !68
  %ann = alloca i64, align 8, !dbg !68
  store i64 %idx, ptr %ann, align 8, !dbg !68
    #dbg_declare(ptr %ann, !50, !DIExpression(), !69)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !68
  %call7 = call i1 @__sandbox_str_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %p.nat = zext i1 %call7 to i64, !dbg !68
  %cond8 = trunc i64 %p.nat to i1, !dbg !68
  br i1 %cond8, label %then9, label %else10, !dbg !68

while.end:                                        ; preds = %while.cond
  %installs30 = load i64, ptr %installs, align 8, !dbg !70
  %call31 = call i64 @List.len(i64 %installs30), !dbg !70
  %inject_count = alloca i64, align 8, !dbg !70
  store i64 %call31, ptr %inject_count, align 8, !dbg !70
    #dbg_declare(ptr %inject_count, !52, !DIExpression(), !71)
  %eq32 = icmp eq i64 %call31, 0, !dbg !70
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !70
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !70
  br i1 %cond34, label %then35, label %else36, !dbg !70

then9:                                            ; preds = %while.body
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !72
  %call13 = call ptr @__sandbox_str_after_colon(ptr %a.ptr12), !dbg !72
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !72
  %profile_name = alloca i64, align 8, !dbg !72
  store i64 %r.nat, ptr %profile_name, align 8, !dbg !72
    #dbg_declare(ptr %profile_name, !51, !DIExpression(), !73)
  %a.ptr14 = inttoptr i64 %r.nat to ptr, !dbg !72
  %call15 = call i64 @strlen(ptr %a.ptr14), !dbg !72
  %gt = icmp sgt i64 %call15, 0, !dbg !72
  %gt.i64 = zext i1 %gt to i64, !dbg !72
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !72
  br i1 %cond16, label %then17, label %else18, !dbg !72

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !72

merge11:                                          ; preds = %else10, %merge19
  %ifval28 = phi i64 [ %ifval, %merge19 ], [ 0, %else10 ], !dbg !72
  %ai29 = load i64, ptr %ai, align 8, !dbg !74
  %add = add i64 %ai29, 1, !dbg !74
  store i64 %add, ptr %ai, align 8, !dbg !74
  br label %while.cond, !dbg !74

then17:                                           ; preds = %then9
  %installs20 = load i64, ptr %installs, align 8, !dbg !72
  %self21 = load i64, ptr %self, align 8, !dbg !72
  %fn_pos22 = load i64, ptr %fn_pos, align 8, !dbg !72
  %a.ptr23 = inttoptr i64 %self21 to ptr, !dbg !72
  %a.ptr24 = inttoptr i64 %r.nat to ptr, !dbg !72
  %a.ptr25 = inttoptr i64 %fn_pos22 to ptr, !dbg !72
  %call26 = call i64 @Parser.make_sandbox_install_stmt(ptr %a.ptr23, ptr %a.ptr24, ptr %a.ptr25), !dbg !72
  %call27 = call i64 @List.push(i64 %installs20, i64 %call26), !dbg !72
  br label %merge19, !dbg !72

else18:                                           ; preds = %then9
  br label %merge19, !dbg !72

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %call27, %then17 ], [ 0, %else18 ], !dbg !72
  br label %merge11, !dbg !72

then35:                                           ; preds = %while.end
  %body38 = load i64, ptr %body, align 8, !dbg !75
  ret i64 %body38, !dbg !75

else36:                                           ; preds = %while.end
  br label %merge37, !dbg !75

merge37:                                          ; preds = %else36
  %new_stmts = alloca i64, align 8, !dbg !76
  %call39 = call i64 @List.new(), !dbg !76
  store i64 %call39, ptr %new_stmts, align 8, !dbg !76
    #dbg_declare(ptr %new_stmts, !53, !DIExpression(), !77)
  %ii = alloca i64, align 8, !dbg !78
  store i64 0, ptr %ii, align 8, !dbg !78
    #dbg_declare(ptr %ii, !54, !DIExpression(), !79)
  br label %while.cond40, !dbg !80

while.cond40:                                     ; preds = %while.body41, %merge37
  %ii43 = load i64, ptr %ii, align 8, !dbg !80
  %lt44 = icmp slt i64 %ii43, %call31, !dbg !80
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !80
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !80
  br i1 %cond46, label %while.body41, label %while.end42, !dbg !80

while.body41:                                     ; preds = %while.cond40
  %new_stmts47 = load i64, ptr %new_stmts, align 8, !dbg !80
  %installs48 = load i64, ptr %installs, align 8, !dbg !80
  %ii49 = load i64, ptr %ii, align 8, !dbg !80
  %idx50 = call i64 @List.__index(i64 %installs48, i64 %ii49), !dbg !80
  %call51 = call i64 @List.push(i64 %new_stmts47, i64 %idx50), !dbg !80
  %ii52 = load i64, ptr %ii, align 8, !dbg !81
  %add53 = add i64 %ii52, 1, !dbg !81
  store i64 %add53, ptr %ii, align 8, !dbg !81
  br label %while.cond40, !dbg !81

while.end42:                                      ; preds = %while.cond40
  %body54 = load i64, ptr %body, align 8, !dbg !82
  %xm.ptr55 = inttoptr i64 %body54 to ptr, !dbg !82
  %fget56 = call i64 @Block.__field_get_stmts(ptr %xm.ptr55), !dbg !82
  %orig = alloca i64, align 8, !dbg !82
  store i64 %fget56, ptr %orig, align 8, !dbg !82
    #dbg_declare(ptr %orig, !55, !DIExpression(), !83)
  %call57 = call i64 @List.len(i64 %fget56), !dbg !84
  %orig_count = alloca i64, align 8, !dbg !84
  store i64 %call57, ptr %orig_count, align 8, !dbg !84
    #dbg_declare(ptr %orig_count, !56, !DIExpression(), !85)
  %oi = alloca i64, align 8, !dbg !86
  store i64 0, ptr %oi, align 8, !dbg !86
    #dbg_declare(ptr %oi, !57, !DIExpression(), !87)
  br label %while.cond58, !dbg !88

while.cond58:                                     ; preds = %while.body59, %while.end42
  %oi61 = load i64, ptr %oi, align 8, !dbg !88
  %lt62 = icmp slt i64 %oi61, %call57, !dbg !88
  %lt.i6463 = zext i1 %lt62 to i64, !dbg !88
  %cond64 = trunc i64 %lt.i6463 to i1, !dbg !88
  br i1 %cond64, label %while.body59, label %while.end60, !dbg !88

while.body59:                                     ; preds = %while.cond58
  %new_stmts65 = load i64, ptr %new_stmts, align 8, !dbg !88
  %oi66 = load i64, ptr %oi, align 8, !dbg !88
  %idx67 = call i64 @List.__index(i64 %fget56, i64 %oi66), !dbg !88
  %call68 = call i64 @List.push(i64 %new_stmts65, i64 %idx67), !dbg !88
  %oi69 = load i64, ptr %oi, align 8, !dbg !89
  %add70 = add i64 %oi69, 1, !dbg !89
  store i64 %add70, ptr %oi, align 8, !dbg !89
  br label %while.cond58, !dbg !89

while.end60:                                      ; preds = %while.cond58
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %new_stmts71 = load i64, ptr %new_stmts, align 8, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !90
  store i64 %new_stmts71, ptr %field, align 8, !dbg !90
  %body72 = load i64, ptr %body, align 8, !dbg !90
  %s.ptr = inttoptr i64 %body72 to ptr, !dbg !90
  %field73 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !90
  %lb_pos = load i64, ptr %field73, align 8, !dbg !90
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !90
  store i64 %lb_pos, ptr %field74, align 8, !dbg !90
  %body75 = load i64, ptr %body, align 8, !dbg !90
  %s.ptr76 = inttoptr i64 %body75 to ptr, !dbg !90
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !90
  %rb_pos = load i64, ptr %field77, align 8, !dbg !90
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !90
  store i64 %rb_pos, ptr %field78, align 8, !dbg !90
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !90
  ret i64 %struct.i64, !dbg !90
}

declare i64 @Parser.__field_get_pending_annotations(i64)

declare i64 @List.len(i64)

declare i64 @List.new()

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @Parser.make_sandbox_install_stmt(ptr %0, ptr %1, i64 %2) !dbg !91 {
entry:
  %self = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %self, align 8, !dbg !90
  %profile_name = alloca ptr, align 8, !dbg !90
  store ptr %1, ptr %profile_name, align 8, !dbg !90
  %pos = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %pos, align 8, !dbg !90
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %profile_name1 = load ptr, ptr %profile_name, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %profile_name1 to i64, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !101
  store i64 %v.i64, ptr %field, align 8, !dbg !101
  %pos2 = load i64, ptr %pos, align 8, !dbg !101
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !101
  store i64 %pos2, ptr %field3, align 8, !dbg !101
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !101
  %enum.ptr = call ptr @Expr.Ident(i64 %struct.i64), !dbg !101
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !101
  %builder_ident = alloca i64, align 8, !dbg !101
  store i64 %enum.i64, ptr %builder_ident, align 8, !dbg !101
    #dbg_declare(ptr %builder_ident, !93, !DIExpression(), !102)
  %builder_args = alloca i64, align 8, !dbg !103
  %call = call i64 @List.new(), !dbg !103
  store i64 %call, ptr %builder_args, align 8, !dbg !103
    #dbg_declare(ptr %builder_args, !94, !DIExpression(), !104)
  %builder_targs = alloca i64, align 8, !dbg !105
  %call4 = call i64 @List.new(), !dbg !105
  store i64 %call4, ptr %builder_targs, align 8, !dbg !105
    #dbg_declare(ptr %builder_targs, !95, !DIExpression(), !106)
  %struct5 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 0, !dbg !107
  store i64 %enum.i64, ptr %field6, align 8, !dbg !107
  %pos7 = load i64, ptr %pos, align 8, !dbg !107
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 1, !dbg !107
  store i64 %pos7, ptr %field8, align 8, !dbg !107
  %builder_args9 = load i64, ptr %builder_args, align 8, !dbg !107
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 2, !dbg !107
  store i64 %builder_args9, ptr %field10, align 8, !dbg !107
  %pos11 = load i64, ptr %pos, align 8, !dbg !107
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 3, !dbg !107
  store i64 %pos11, ptr %field12, align 8, !dbg !107
  %builder_targs13 = load i64, ptr %builder_targs, align 8, !dbg !107
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 4, !dbg !107
  store i64 %builder_targs13, ptr %field14, align 8, !dbg !107
  %struct.i6415 = ptrtoint ptr %struct5 to i64, !dbg !107
  %enum.ptr16 = call ptr @Expr.Call(i64 %struct.i6415), !dbg !107
  %enum.i6417 = ptrtoint ptr %enum.ptr16 to i64, !dbg !107
  %builder_call = alloca i64, align 8, !dbg !107
  store i64 %enum.i6417, ptr %builder_call, align 8, !dbg !107
    #dbg_declare(ptr %builder_call, !96, !DIExpression(), !108)
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !109
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !109
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field19, align 8, !dbg !109
  %pos20 = load i64, ptr %pos, align 8, !dbg !109
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !109
  store i64 %pos20, ptr %field21, align 8, !dbg !109
  %struct.i6422 = ptrtoint ptr %struct18 to i64, !dbg !109
  %enum.ptr23 = call ptr @Expr.Ident(i64 %struct.i6422), !dbg !109
  %enum.i6424 = ptrtoint ptr %enum.ptr23 to i64, !dbg !109
  %install_ident = alloca i64, align 8, !dbg !109
  store i64 %enum.i6424, ptr %install_ident, align 8, !dbg !109
    #dbg_declare(ptr %install_ident, !97, !DIExpression(), !110)
  %install_args = alloca i64, align 8, !dbg !111
  %call25 = call i64 @List.new(), !dbg !111
  store i64 %call25, ptr %install_args, align 8, !dbg !111
    #dbg_declare(ptr %install_args, !98, !DIExpression(), !112)
  %install_args26 = load i64, ptr %install_args, align 8, !dbg !111
  %call27 = call i64 @List.push(i64 %install_args26, i64 %enum.i6417), !dbg !111
  %install_targs = alloca i64, align 8, !dbg !113
  %call28 = call i64 @List.new(), !dbg !113
  store i64 %call28, ptr %install_targs, align 8, !dbg !113
    #dbg_declare(ptr %install_targs, !99, !DIExpression(), !114)
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !115
  store i64 %enum.i6424, ptr %field30, align 8, !dbg !115
  %pos31 = load i64, ptr %pos, align 8, !dbg !115
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !115
  store i64 %pos31, ptr %field32, align 8, !dbg !115
  %install_args33 = load i64, ptr %install_args, align 8, !dbg !115
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !115
  store i64 %install_args33, ptr %field34, align 8, !dbg !115
  %pos35 = load i64, ptr %pos, align 8, !dbg !115
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 3, !dbg !115
  store i64 %pos35, ptr %field36, align 8, !dbg !115
  %install_targs37 = load i64, ptr %install_targs, align 8, !dbg !115
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 4, !dbg !115
  store i64 %install_targs37, ptr %field38, align 8, !dbg !115
  %struct.i6439 = ptrtoint ptr %struct29 to i64, !dbg !115
  %enum.ptr40 = call ptr @Expr.Call(i64 %struct.i6439), !dbg !115
  %enum.i6441 = ptrtoint ptr %enum.ptr40 to i64, !dbg !115
  %install_call = alloca i64, align 8, !dbg !115
  store i64 %enum.i6441, ptr %install_call, align 8, !dbg !115
    #dbg_declare(ptr %install_call, !100, !DIExpression(), !116)
  %struct42 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !117
  %field43 = getelementptr inbounds nuw { i64 }, ptr %struct42, i32 0, i32 0, !dbg !117
  store i64 %enum.i6441, ptr %field43, align 8, !dbg !117
  %struct.i6444 = ptrtoint ptr %struct42 to i64, !dbg !117
  %enum.ptr45 = call ptr @Stmt.Expr(i64 %struct.i6444), !dbg !117
  %enum.i6446 = ptrtoint ptr %enum.ptr45 to i64, !dbg !117
  ret i64 %enum.i6446, !dbg !117
}

declare i64 @Block.__field_get_stmts(i64)

declare noalias ptr @malloc(i32)

declare i64 @Expr.Ident(i64)

declare i64 @Expr.Call(i64)

declare i64 @Stmt.Expr(i64)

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
!11 = !DILocation(line: 33, scope: !2)
!12 = !DILocation(line: 34, column: 5, scope: !2)
!13 = !DILocation(line: 34, scope: !2)
!14 = !DILocation(line: 35, column: 22, scope: !2)
!15 = !DILocation(line: 36, column: 5, scope: !2)
!16 = !DILocation(line: 36, scope: !2)
!17 = !DILocation(line: 37, column: 5, scope: !2)
!18 = !DILocation(line: 41, column: 5, scope: !2)
!19 = !DILocation(line: 38, column: 50, scope: !2)
!20 = !DILocation(line: 39, column: 11, scope: !2)
!21 = distinct !DISubprogram(name: "__sandbox_str_after_colon", linkageName: "__sandbox_str_after_colon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "slen", scope: !21, file: !1, line: 45, type: !7)
!24 = !DILocalVariable(name: "i", scope: !21, file: !1, line: 46, type: !7)
!25 = !DILocation(line: 45, column: 5, scope: !21)
!26 = !DILocation(line: 45, scope: !21)
!27 = !DILocation(line: 46, column: 5, scope: !21)
!28 = !DILocation(line: 46, scope: !21)
!29 = !DILocation(line: 47, column: 5, scope: !21)
!30 = !DILocation(line: 53, column: 5, scope: !21)
!31 = !DILocation(line: 49, column: 13, scope: !21)
!32 = !DILocation(line: 51, column: 11, scope: !21)
!33 = distinct !DISubprogram(name: "Parser.parse_sandbox_annotation_args", linkageName: "Parser.parse_sandbox_annotation_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "profile", scope: !33, file: !1, line: 82, type: !7)
!36 = !DILocation(line: 71, column: 13, scope: !33)
!37 = !DILocation(line: 76, column: 13, scope: !33)
!38 = !DILocation(line: 80, column: 13, scope: !33)
!39 = !DILocation(line: 82, column: 9, scope: !33)
!40 = !DILocation(line: 82, scope: !33)
!41 = !DILocation(line: 85, column: 13, scope: !33)
!42 = !DILocation(line: 90, column: 13, scope: !33)
!43 = !DILocation(line: 92, column: 9, scope: !33)
!44 = distinct !DISubprogram(name: "Parser.inject_sandbox_installs", linkageName: "Parser.inject_sandbox_installs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57}
!46 = !DILocalVariable(name: "anns", scope: !44, file: !1, line: 107, type: !7)
!47 = !DILocalVariable(name: "ann_count", scope: !44, file: !1, line: 108, type: !7)
!48 = !DILocalVariable(name: "installs", scope: !44, file: !1, line: 110, type: !7)
!49 = !DILocalVariable(name: "ai", scope: !44, file: !1, line: 111, type: !7)
!50 = !DILocalVariable(name: "ann", scope: !44, file: !1, line: 113, type: !7)
!51 = !DILocalVariable(name: "profile_name", scope: !44, file: !1, line: 115, type: !7)
!52 = !DILocalVariable(name: "inject_count", scope: !44, file: !1, line: 122, type: !7)
!53 = !DILocalVariable(name: "new_stmts", scope: !44, file: !1, line: 124, type: !7)
!54 = !DILocalVariable(name: "ii", scope: !44, file: !1, line: 125, type: !7)
!55 = !DILocalVariable(name: "orig", scope: !44, file: !1, line: 130, type: !7)
!56 = !DILocalVariable(name: "orig_count", scope: !44, file: !1, line: 131, type: !7)
!57 = !DILocalVariable(name: "oi", scope: !44, file: !1, line: 132, type: !7)
!58 = !DILocation(line: 107, column: 9, scope: !44)
!59 = !DILocation(line: 107, scope: !44)
!60 = !DILocation(line: 108, column: 9, scope: !44)
!61 = !DILocation(line: 108, scope: !44)
!62 = !DILocation(line: 109, column: 29, scope: !44)
!63 = !DILocation(line: 110, column: 9, scope: !44)
!64 = !DILocation(line: 110, scope: !44)
!65 = !DILocation(line: 111, column: 9, scope: !44)
!66 = !DILocation(line: 111, scope: !44)
!67 = !DILocation(line: 112, column: 9, scope: !44)
!68 = !DILocation(line: 113, column: 13, scope: !44)
!69 = !DILocation(line: 113, scope: !44)
!70 = !DILocation(line: 122, column: 9, scope: !44)
!71 = !DILocation(line: 122, scope: !44)
!72 = !DILocation(line: 115, column: 17, scope: !44)
!73 = !DILocation(line: 115, scope: !44)
!74 = !DILocation(line: 120, column: 16, scope: !44)
!75 = !DILocation(line: 123, column: 32, scope: !44)
!76 = !DILocation(line: 124, column: 9, scope: !44)
!77 = !DILocation(line: 124, scope: !44)
!78 = !DILocation(line: 125, column: 9, scope: !44)
!79 = !DILocation(line: 125, scope: !44)
!80 = !DILocation(line: 126, column: 9, scope: !44)
!81 = !DILocation(line: 128, column: 16, scope: !44)
!82 = !DILocation(line: 130, column: 9, scope: !44)
!83 = !DILocation(line: 130, scope: !44)
!84 = !DILocation(line: 131, column: 9, scope: !44)
!85 = !DILocation(line: 131, scope: !44)
!86 = !DILocation(line: 132, column: 9, scope: !44)
!87 = !DILocation(line: 132, scope: !44)
!88 = !DILocation(line: 133, column: 9, scope: !44)
!89 = !DILocation(line: 135, column: 16, scope: !44)
!90 = !DILocation(line: 137, column: 9, scope: !44)
!91 = distinct !DISubprogram(name: "Parser.make_sandbox_install_stmt", linkageName: "Parser.make_sandbox_install_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96, !97, !98, !99, !100}
!93 = !DILocalVariable(name: "builder_ident", scope: !91, file: !1, line: 141, type: !7)
!94 = !DILocalVariable(name: "builder_args", scope: !91, file: !1, line: 142, type: !7)
!95 = !DILocalVariable(name: "builder_targs", scope: !91, file: !1, line: 143, type: !7)
!96 = !DILocalVariable(name: "builder_call", scope: !91, file: !1, line: 144, type: !7)
!97 = !DILocalVariable(name: "install_ident", scope: !91, file: !1, line: 151, type: !7)
!98 = !DILocalVariable(name: "install_args", scope: !91, file: !1, line: 152, type: !7)
!99 = !DILocalVariable(name: "install_targs", scope: !91, file: !1, line: 154, type: !7)
!100 = !DILocalVariable(name: "install_call", scope: !91, file: !1, line: 155, type: !7)
!101 = !DILocation(line: 141, column: 9, scope: !91)
!102 = !DILocation(line: 141, scope: !91)
!103 = !DILocation(line: 142, column: 9, scope: !91)
!104 = !DILocation(line: 142, scope: !91)
!105 = !DILocation(line: 143, column: 9, scope: !91)
!106 = !DILocation(line: 143, scope: !91)
!107 = !DILocation(line: 144, column: 9, scope: !91)
!108 = !DILocation(line: 144, scope: !91)
!109 = !DILocation(line: 151, column: 9, scope: !91)
!110 = !DILocation(line: 151, scope: !91)
!111 = !DILocation(line: 152, column: 9, scope: !91)
!112 = !DILocation(line: 152, scope: !91)
!113 = !DILocation(line: 154, column: 9, scope: !91)
!114 = !DILocation(line: 154, scope: !91)
!115 = !DILocation(line: 155, column: 9, scope: !91)
!116 = !DILocation(line: 155, scope: !91)
!117 = !DILocation(line: 162, column: 9, scope: !91)
