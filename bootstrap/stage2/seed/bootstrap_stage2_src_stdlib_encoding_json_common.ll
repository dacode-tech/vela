; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/common.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/common.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.1 = internal constant <{ i64, [93 x i8] }> <{ i64 92, [93 x i8] c"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"n\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"t\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"[]\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>

declare i64 @println(i64)

define i64 @json_dq_char() !dbg !2 {
entry:
  %qr = alloca i64, align 8, !dbg !8
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %qr, align 8, !dbg !8
    #dbg_declare(ptr %qr, !6, !DIExpression(), !9)
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !10
  ret i64 %call, !dbg !10
}

declare i64 @slice(i64, i64, i64)

define i64 @json_bs_char() !dbg !11 {
entry:
  %tbl = alloca i64, align 8, !dbg !14
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %tbl, align 8, !dbg !14
    #dbg_declare(ptr %tbl, !13, !DIExpression(), !15)
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 57, i64 58), !dbg !16
  ret i64 %call, !dbg !16
}

define i64 @json_is_valid_escape(i64 %0) !dbg !17 {
entry:
  %b = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %b, align 8, !dbg !16
  %b1 = load i64, ptr %b, align 8, !dbg !16, !tbaa !18
  %eq = icmp eq i64 %b1, 34, !dbg !16
  %eq.i64 = zext i1 %eq to i64, !dbg !16
  %cond = trunc i64 %eq.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i64 1, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !22, !tbaa !18
  %eq3 = icmp eq i64 %b2, 92, !dbg !22
  %eq.i644 = zext i1 %eq3 to i64, !dbg !22
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !22
  br i1 %cond5, label %then6, label %else7, !dbg !22

then6:                                            ; preds = %merge
  ret i64 1, !dbg !23

else7:                                            ; preds = %merge
  br label %merge8, !dbg !23

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !23, !tbaa !18
  %eq10 = icmp eq i64 %b9, 47, !dbg !23
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !23
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !23
  br i1 %cond12, label %then13, label %else14, !dbg !23

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !24

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !24

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !24, !tbaa !18
  %eq17 = icmp eq i64 %b16, 98, !dbg !24
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !24
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !24
  br i1 %cond19, label %then20, label %else21, !dbg !24

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !25

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !25

merge22:                                          ; preds = %else21
  %b23 = load i64, ptr %b, align 8, !dbg !25, !tbaa !18
  %eq24 = icmp eq i64 %b23, 102, !dbg !25
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !25
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !25
  br i1 %cond26, label %then27, label %else28, !dbg !25

then27:                                           ; preds = %merge22
  ret i64 1, !dbg !26

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !26

merge29:                                          ; preds = %else28
  %b30 = load i64, ptr %b, align 8, !dbg !26, !tbaa !18
  %eq31 = icmp eq i64 %b30, 110, !dbg !26
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !26
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !26
  br i1 %cond33, label %then34, label %else35, !dbg !26

then34:                                           ; preds = %merge29
  ret i64 1, !dbg !27

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !27

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !27, !tbaa !18
  %eq38 = icmp eq i64 %b37, 114, !dbg !27
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !27
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !27
  br i1 %cond40, label %then41, label %else42, !dbg !27

then41:                                           ; preds = %merge36
  ret i64 1, !dbg !28

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !28

merge43:                                          ; preds = %else42
  %b44 = load i64, ptr %b, align 8, !dbg !28, !tbaa !18
  %eq45 = icmp eq i64 %b44, 116, !dbg !28
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !28
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !28
  br i1 %cond47, label %then48, label %else49, !dbg !28

then48:                                           ; preds = %merge43
  ret i64 1, !dbg !29

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !29

merge50:                                          ; preds = %else49
  %b51 = load i64, ptr %b, align 8, !dbg !29, !tbaa !18
  %eq52 = icmp eq i64 %b51, 117, !dbg !29
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !29
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !29
  br i1 %cond54, label %then55, label %else56, !dbg !29

then55:                                           ; preds = %merge50
  ret i64 1, !dbg !30

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !30

merge57:                                          ; preds = %else56
  ret i64 0, !dbg !31
}

define i64 @json_is_whitespace(i64 %0) !dbg !32 {
entry:
  %ch = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %ch, align 8, !dbg !31
  %ch1 = load i64, ptr %ch, align 8, !dbg !31, !tbaa !18
  %eq = icmp eq i64 %ch1, 32, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  ret i64 1, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !33, !tbaa !18
  %eq3 = icmp eq i64 %ch2, 9, !dbg !33
  %eq.i644 = zext i1 %eq3 to i64, !dbg !33
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !33
  br i1 %cond5, label %then6, label %else7, !dbg !33

then6:                                            ; preds = %merge
  ret i64 1, !dbg !34

else7:                                            ; preds = %merge
  br label %merge8, !dbg !34

merge8:                                           ; preds = %else7
  %ch9 = load i64, ptr %ch, align 8, !dbg !34, !tbaa !18
  %eq10 = icmp eq i64 %ch9, 10, !dbg !34
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !34
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !34
  br i1 %cond12, label %then13, label %else14, !dbg !34

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !35

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !35

merge15:                                          ; preds = %else14
  %ch16 = load i64, ptr %ch, align 8, !dbg !35, !tbaa !18
  %eq17 = icmp eq i64 %ch16, 13, !dbg !35
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !35
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !35
  br i1 %cond19, label %then20, label %else21, !dbg !35

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !36

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !36

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !37
}

define i64 @json_skip_whitespace(i64 %0, i64 %1) !dbg !38 {
entry:
  %input = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %input, align 8, !dbg !37
  %pos = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %pos, align 8, !dbg !37
  %input1 = load i64, ptr %input, align 8, !dbg !42, !tbaa !18
  %call = call i64 @len(i64 %input1), !dbg !42
  %len = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %len, align 8, !dbg !42
    #dbg_declare(ptr %len, !40, !DIExpression(), !43)
  %p = alloca i64, align 8, !dbg !44
  %pos2 = load i64, ptr %pos, align 8, !dbg !44, !tbaa !18
  store i64 %pos2, ptr %p, align 8, !dbg !44, !tbaa !18
    #dbg_declare(ptr %p, !41, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %merge, %entry
  %p3 = load i64, ptr %p, align 8, !dbg !46, !tbaa !18
  %lt = icmp slt i64 %p3, %call, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %input4 = load i64, ptr %input, align 8, !dbg !46, !tbaa !18
  %p5 = load i64, ptr %p, align 8, !dbg !46, !tbaa !18
  %chr = call i64 @byte_at(i64 %input4, i64 %p5), !dbg !46
  %call6 = call i64 @json_is_whitespace(i64 %chr), !dbg !46
  %not.cmp = icmp eq i64 %call6, 0, !dbg !46
  %not = zext i1 %not.cmp to i64, !dbg !46
  %cond7 = trunc i64 %not to i1, !dbg !46
  br i1 %cond7, label %then, label %else, !dbg !46

while.end:                                        ; preds = %while.cond
  %p10 = load i64, ptr %p, align 8, !dbg !47, !tbaa !18
  ret i64 %p10, !dbg !47

then:                                             ; preds = %while.body
  %p8 = load i64, ptr %p, align 8, !dbg !48, !tbaa !18
  ret i64 %p8, !dbg !48

else:                                             ; preds = %while.body
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %p9 = load i64, ptr %p, align 8, !dbg !49, !tbaa !18
  %add = add i64 %p9, 1, !dbg !49
  store i64 %add, ptr %p, align 8, !dbg !49, !tbaa !18
  br label %while.cond, !dbg !49
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @json_escape_string(i64 %0) !dbg !50 {
entry:
  %input = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %input, align 8, !dbg !47
  %call = call i64 @json_bs_char(), !dbg !57
  %bs = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %bs, align 8, !dbg !57
    #dbg_declare(ptr %bs, !52, !DIExpression(), !58)
  %call1 = call i64 @json_dq_char(), !dbg !59
  %dq = alloca i64, align 8, !dbg !59
  store i64 %call1, ptr %dq, align 8, !dbg !59
    #dbg_declare(ptr %dq, !53, !DIExpression(), !60)
  %result = alloca i64, align 8, !dbg !61
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !61, !tbaa !18
    #dbg_declare(ptr %result, !54, !DIExpression(), !62)
  %input2 = load i64, ptr %input, align 8, !dbg !63, !tbaa !18
  %call3 = call i64 @len(i64 %input2), !dbg !63
  %i = alloca i64, align 8, !dbg !63
  store i64 0, ptr %i, align 8, !dbg !63
  br label %for.cond, !dbg !63

for.cond:                                         ; preds = %for.inc, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !63
  %cmp = icmp slt i64 %i4, %call3, !dbg !63
  br i1 %cmp, label %for.body, label %for.end, !dbg !63

for.body:                                         ; preds = %for.cond
  %input5 = load i64, ptr %input, align 8, !dbg !64, !tbaa !18
  %i6 = load i64, ptr %i, align 8, !dbg !64, !tbaa !18
  %chr = call i64 @byte_at(i64 %input5, i64 %i6), !dbg !64
  %b = alloca i64, align 8, !dbg !64
  store i64 %chr, ptr %b, align 8, !dbg !64
    #dbg_declare(ptr %b, !55, !DIExpression(), !65)
  %eq = icmp eq i64 %chr, 34, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !66
  %i.next = add i64 %i.cur, 1, !dbg !66
  store i64 %i.next, ptr %i, align 8, !dbg !66
  br label %for.cond, !dbg !66

for.end:                                          ; preds = %for.cond
  %result85 = load i64, ptr %result, align 8, !dbg !67, !tbaa !18
  ret i64 %result85, !dbg !67

then:                                             ; preds = %for.body
  %result7 = load i64, ptr %result, align 8, !dbg !68, !tbaa !18
  %concat = call i64 @__vela_string_concat(i64 %result7, i64 %call), !dbg !68
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 %call1), !dbg !68
  store i64 %concat8, ptr %result, align 8, !dbg !68, !tbaa !18
  br label %merge, !dbg !68

else:                                             ; preds = %for.body
  %eq9 = icmp eq i64 %chr, 92, !dbg !68
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !68
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !68
  br i1 %cond11, label %then12, label %else13, !dbg !68

merge:                                            ; preds = %merge14, %then
  %ifval84 = phi i64 [ %concat8, %then ], [ %ifval83, %merge14 ], !dbg !66
  br label %for.inc, !dbg !66

then12:                                           ; preds = %else
  %result15 = load i64, ptr %result, align 8, !dbg !69, !tbaa !18
  %concat16 = call i64 @__vela_string_concat(i64 %result15, i64 %call), !dbg !69
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 %call), !dbg !69
  store i64 %concat17, ptr %result, align 8, !dbg !69, !tbaa !18
  br label %merge14, !dbg !69

else13:                                           ; preds = %else
  %eq18 = icmp eq i64 %chr, 10, !dbg !69
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !69
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !69
  br i1 %cond20, label %then21, label %else22, !dbg !69

merge14:                                          ; preds = %merge23, %then12
  %ifval83 = phi i64 [ %concat17, %then12 ], [ %ifval82, %merge23 ], !dbg !66
  br label %merge, !dbg !66

then21:                                           ; preds = %else13
  %result24 = load i64, ptr %result, align 8, !dbg !70, !tbaa !18
  %concat25 = call i64 @__vela_string_concat(i64 %result24, i64 %call), !dbg !70
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !70
  store i64 %concat26, ptr %result, align 8, !dbg !70, !tbaa !18
  br label %merge23, !dbg !70

else22:                                           ; preds = %else13
  %eq27 = icmp eq i64 %chr, 13, !dbg !70
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !70
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !70
  br i1 %cond29, label %then30, label %else31, !dbg !70

merge23:                                          ; preds = %merge32, %then21
  %ifval82 = phi i64 [ %concat26, %then21 ], [ %ifval81, %merge32 ], !dbg !66
  br label %merge14, !dbg !66

then30:                                           ; preds = %else22
  %result33 = load i64, ptr %result, align 8, !dbg !71, !tbaa !18
  %concat34 = call i64 @__vela_string_concat(i64 %result33, i64 %call), !dbg !71
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !71
  store i64 %concat35, ptr %result, align 8, !dbg !71, !tbaa !18
  br label %merge32, !dbg !71

else31:                                           ; preds = %else22
  %eq36 = icmp eq i64 %chr, 9, !dbg !71
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !71
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !71
  br i1 %cond38, label %then39, label %else40, !dbg !71

merge32:                                          ; preds = %merge41, %then30
  %ifval81 = phi i64 [ %concat35, %then30 ], [ %ifval80, %merge41 ], !dbg !66
  br label %merge23, !dbg !66

then39:                                           ; preds = %else31
  %result42 = load i64, ptr %result, align 8, !dbg !72, !tbaa !18
  %concat43 = call i64 @__vela_string_concat(i64 %result42, i64 %call), !dbg !72
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !72
  store i64 %concat44, ptr %result, align 8, !dbg !72, !tbaa !18
  br label %merge41, !dbg !72

else40:                                           ; preds = %else31
  %eq45 = icmp eq i64 %chr, 8, !dbg !72
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !72
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !72
  br i1 %cond47, label %then48, label %else49, !dbg !72

merge41:                                          ; preds = %merge50, %then39
  %ifval80 = phi i64 [ %concat44, %then39 ], [ %ifval79, %merge50 ], !dbg !66
  br label %merge32, !dbg !66

then48:                                           ; preds = %else40
  %result51 = load i64, ptr %result, align 8, !dbg !73, !tbaa !18
  %concat52 = call i64 @__vela_string_concat(i64 %result51, i64 %call), !dbg !73
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !73
  store i64 %concat53, ptr %result, align 8, !dbg !73, !tbaa !18
  br label %merge50, !dbg !73

else49:                                           ; preds = %else40
  %eq54 = icmp eq i64 %chr, 12, !dbg !73
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !73
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !73
  br i1 %cond56, label %then57, label %else58, !dbg !73

merge50:                                          ; preds = %merge59, %then48
  %ifval79 = phi i64 [ %concat53, %then48 ], [ %ifval78, %merge59 ], !dbg !66
  br label %merge41, !dbg !66

then57:                                           ; preds = %else49
  %result60 = load i64, ptr %result, align 8, !dbg !74, !tbaa !18
  %concat61 = call i64 @__vela_string_concat(i64 %result60, i64 %call), !dbg !74
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !74
  store i64 %concat62, ptr %result, align 8, !dbg !74, !tbaa !18
  br label %merge59, !dbg !74

else58:                                           ; preds = %else49
  %eq63 = icmp eq i64 %chr, 47, !dbg !74
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !74
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !74
  br i1 %cond65, label %then66, label %else67, !dbg !74

merge59:                                          ; preds = %merge68, %then57
  %ifval78 = phi i64 [ %concat62, %then57 ], [ %ifval, %merge68 ], !dbg !66
  br label %merge50, !dbg !66

then66:                                           ; preds = %else58
  %result69 = load i64, ptr %result, align 8, !dbg !75, !tbaa !18
  %concat70 = call i64 @__vela_string_concat(i64 %result69, i64 %call), !dbg !75
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !75
  store i64 %concat71, ptr %result, align 8, !dbg !75, !tbaa !18
  br label %merge68, !dbg !75

else67:                                           ; preds = %else58
  %input72 = load i64, ptr %input, align 8, !dbg !76, !tbaa !18
  %i73 = load i64, ptr %i, align 8, !dbg !76, !tbaa !18
  %i74 = load i64, ptr %i, align 8, !dbg !76, !tbaa !18
  %add = add i64 %i74, 1, !dbg !76
  %call75 = call i64 @slice(i64 %input72, i64 %i73, i64 %add), !dbg !76
  %ch = alloca i64, align 8, !dbg !76
  store i64 %call75, ptr %ch, align 8, !dbg !76
    #dbg_declare(ptr %ch, !56, !DIExpression(), !77)
  %result76 = load i64, ptr %result, align 8, !dbg !66, !tbaa !18
  %concat77 = call i64 @__vela_string_concat(i64 %result76, i64 %call75), !dbg !66
  store i64 %concat77, ptr %result, align 8, !dbg !66, !tbaa !18
  br label %merge68, !dbg !66

merge68:                                          ; preds = %else67, %then66
  %ifval = phi i64 [ %concat71, %then66 ], [ %concat77, %else67 ], !dbg !66
  br label %merge59, !dbg !66
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @json_format_string(i64 %0) !dbg !78 {
entry:
  %val = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %val, align 8, !dbg !67
  %call = call i64 @json_dq_char(), !dbg !82
  %dq = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %dq, align 8, !dbg !82
    #dbg_declare(ptr %dq, !80, !DIExpression(), !83)
  %val1 = load i64, ptr %val, align 8, !dbg !84, !tbaa !18
  %call2 = call i64 @json_escape_string(i64 %val1), !dbg !84
  %escaped = alloca i64, align 8, !dbg !84
  store i64 %call2, ptr %escaped, align 8, !dbg !84
    #dbg_declare(ptr %escaped, !81, !DIExpression(), !85)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %call2), !dbg !86
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %call), !dbg !86
  ret i64 %concat3, !dbg !86
}

define i64 @json_format_number(i64 %0) !dbg !87 {
entry:
  %val = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %val, align 8, !dbg !86
  %digits = alloca i64, align 8, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !95
    #dbg_declare(ptr %digits, !89, !DIExpression(), !96)
  %val1 = load i64, ptr %val, align 8, !dbg !95, !tbaa !18
  %eq = icmp eq i64 %val1, 0, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %v = alloca i64, align 8, !dbg !98
  %val2 = load i64, ptr %val, align 8, !dbg !98, !tbaa !18
  store i64 %val2, ptr %v, align 8, !dbg !98, !tbaa !18
    #dbg_declare(ptr %v, !90, !DIExpression(), !99)
  %neg = alloca i64, align 8, !dbg !100
  store i64 0, ptr %neg, align 8, !dbg !100, !tbaa !18
    #dbg_declare(ptr %neg, !91, !DIExpression(), !101)
  %v3 = load i64, ptr %v, align 8, !dbg !100, !tbaa !18
  %lt = icmp slt i64 %v3, 0, !dbg !100
  %lt.i64 = zext i1 %lt to i64, !dbg !100
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !100
  br i1 %cond4, label %then5, label %else6, !dbg !100

then5:                                            ; preds = %merge
  store i64 1, ptr %neg, align 8, !dbg !102, !tbaa !18
  %v8 = load i64, ptr %v, align 8, !dbg !103, !tbaa !18
  %sub = sub i64 0, %v8, !dbg !103
  store i64 %sub, ptr %v, align 8, !dbg !103, !tbaa !18
  br label %merge7, !dbg !103

else6:                                            ; preds = %merge
  br label %merge7, !dbg !103

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !103
  %result = alloca i64, align 8, !dbg !104
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !104, !tbaa !18
    #dbg_declare(ptr %result, !92, !DIExpression(), !105)
  br label %while.cond, !dbg !106

while.cond:                                       ; preds = %while.body, %merge7
  %v9 = load i64, ptr %v, align 8, !dbg !106, !tbaa !18
  %gt = icmp sgt i64 %v9, 0, !dbg !106
  %gt.i64 = zext i1 %gt to i64, !dbg !106
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !106
  br i1 %cond10, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %v11 = load i64, ptr %v, align 8, !dbg !107, !tbaa !18
  %rem = srem i64 %v11, 10, !dbg !107
  %d = alloca i64, align 8, !dbg !107
  store i64 %rem, ptr %d, align 8, !dbg !107
    #dbg_declare(ptr %d, !93, !DIExpression(), !108)
  %add = add i64 %rem, 1, !dbg !109
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !109
  %ch = alloca i64, align 8, !dbg !109
  store i64 %call, ptr %ch, align 8, !dbg !109
    #dbg_declare(ptr %ch, !94, !DIExpression(), !110)
  %result12 = load i64, ptr %result, align 8, !dbg !111, !tbaa !18
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %result12), !dbg !111
  store i64 %concat, ptr %result, align 8, !dbg !111, !tbaa !18
  %v13 = load i64, ptr %v, align 8, !dbg !112, !tbaa !18
  %div = sdiv i64 %v13, 10, !dbg !112
  store i64 %div, ptr %v, align 8, !dbg !112, !tbaa !18
  br label %while.cond, !dbg !112

while.end:                                        ; preds = %while.cond
  %neg14 = load i64, ptr %neg, align 8, !dbg !112, !tbaa !18
  %cond15 = trunc i64 %neg14 to i1, !dbg !112
  br i1 %cond15, label %then16, label %else17, !dbg !112

then16:                                           ; preds = %while.end
  %result19 = load i64, ptr %result, align 8, !dbg !113, !tbaa !18
  %concat20 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %result19), !dbg !113
  ret i64 %concat20, !dbg !113

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !113

merge18:                                          ; preds = %else17
  %result21 = load i64, ptr %result, align 8, !dbg !114, !tbaa !18
  ret i64 %result21, !dbg !114
}

define i64 @json_format_bool(i64 %0) !dbg !115 {
entry:
  %val = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %val, align 8, !dbg !114
  %val1 = load i64, ptr %val, align 8, !dbg !114, !tbaa !18
  %cond = trunc i64 %val1 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !116

else:                                             ; preds = %entry
  br label %merge, !dbg !116

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !117
}

define i64 @json_format_null() !dbg !118 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !119
}

define i64 @json_format_kv(i64 %0, i64 %1) !dbg !120 {
entry:
  %key = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %key, align 8, !dbg !119
  %val = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %val, align 8, !dbg !119
  %key1 = load i64, ptr %key, align 8, !dbg !123, !tbaa !18
  %call = call i64 @json_format_string(i64 %key1), !dbg !123
  %fkey = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %fkey, align 8, !dbg !123
    #dbg_declare(ptr %fkey, !122, !DIExpression(), !124)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !125
  %val2 = load i64, ptr %val, align 8, !dbg !125, !tbaa !18
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %val2), !dbg !125
  ret i64 %concat3, !dbg !125
}

define i64 @json_cat(i64 %0, i64 %1) !dbg !126 {
entry:
  %a = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %a, align 8, !dbg !125
  %b = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %b, align 8, !dbg !125
  %a1 = load i64, ptr %a, align 8, !dbg !127, !tbaa !18
  %b2 = load i64, ptr %b, align 8, !dbg !127, !tbaa !18
  %concat = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !127
  ret i64 %concat, !dbg !127
}

define i64 @json_format_object(i64 %0) !dbg !128 {
entry:
  %pairs = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %pairs, align 8, !dbg !127
  %lb = alloca i64, align 8, !dbg !132
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !132
    #dbg_declare(ptr %lb, !130, !DIExpression(), !133)
  %rb = alloca i64, align 8, !dbg !134
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !134
    #dbg_declare(ptr %rb, !131, !DIExpression(), !135)
  %pairs1 = load i64, ptr %pairs, align 8, !dbg !134, !tbaa !18
  %streq = call i64 @str_eq(i64 %pairs1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !134
  %cond = trunc i64 %streq to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !136
  ret i64 %concat, !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  %pairs2 = load i64, ptr %pairs, align 8, !dbg !137, !tbaa !18
  %concat3 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %pairs2), !dbg !137
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !137
  ret i64 %concat4, !dbg !137
}

declare i64 @str_eq(i64, i64)

define i64 @json_format_array(i64 %0) !dbg !138 {
entry:
  %items = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %items, align 8, !dbg !137
  %items1 = load i64, ptr %items, align 8, !dbg !137, !tbaa !18
  %streq = call i64 @str_eq(i64 %items1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !137
  %cond = trunc i64 %streq to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !139

else:                                             ; preds = %entry
  br label %merge, !dbg !139

merge:                                            ; preds = %else
  %items2 = load i64, ptr %items, align 8, !dbg !140, !tbaa !18
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %items2), !dbg !140
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !140
  ret i64 %concat3, !dbg !140
}

define i64 @json_skip_string(i64 %0, i64 %1) !dbg !141 {
entry:
  %input = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %input, align 8, !dbg !140
  %pos = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %pos, align 8, !dbg !140
  %input1 = load i64, ptr %input, align 8, !dbg !146, !tbaa !18
  %call = call i64 @len(i64 %input1), !dbg !146
  %len = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %len, align 8, !dbg !146
    #dbg_declare(ptr %len, !143, !DIExpression(), !147)
  %p = alloca i64, align 8, !dbg !148
  %pos2 = load i64, ptr %pos, align 8, !dbg !148, !tbaa !18
  %add = add i64 %pos2, 1, !dbg !148
  store i64 %add, ptr %p, align 8, !dbg !148, !tbaa !18
    #dbg_declare(ptr %p, !144, !DIExpression(), !149)
  br label %while.cond, !dbg !150

while.cond:                                       ; preds = %merge14, %entry
  %p3 = load i64, ptr %p, align 8, !dbg !150, !tbaa !18
  %lt = icmp slt i64 %p3, %call, !dbg !150
  %lt.i64 = zext i1 %lt to i64, !dbg !150
  %cond = trunc i64 %lt.i64 to i1, !dbg !150
  br i1 %cond, label %while.body, label %while.end, !dbg !150

while.body:                                       ; preds = %while.cond
  %input4 = load i64, ptr %input, align 8, !dbg !151, !tbaa !18
  %p5 = load i64, ptr %p, align 8, !dbg !151, !tbaa !18
  %chr = call i64 @byte_at(i64 %input4, i64 %p5), !dbg !151
  %b = alloca i64, align 8, !dbg !151
  store i64 %chr, ptr %b, align 8, !dbg !151
    #dbg_declare(ptr %b, !145, !DIExpression(), !152)
  %eq = icmp eq i64 %chr, 34, !dbg !151
  %eq.i64 = zext i1 %eq to i64, !dbg !151
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !151
  br i1 %cond6, label %then, label %else, !dbg !151

while.end:                                        ; preds = %while.cond
  %p34 = load i64, ptr %p, align 8, !dbg !153, !tbaa !18
  ret i64 %p34, !dbg !153

then:                                             ; preds = %while.body
  %p7 = load i64, ptr %p, align 8, !dbg !154, !tbaa !18
  %add8 = add i64 %p7, 1, !dbg !154
  ret i64 %add8, !dbg !154

else:                                             ; preds = %while.body
  br label %merge, !dbg !154

merge:                                            ; preds = %else
  %eq9 = icmp eq i64 %chr, 92, !dbg !154
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !154
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !154
  br i1 %cond11, label %then12, label %else13, !dbg !154

then12:                                           ; preds = %merge
  %p15 = load i64, ptr %p, align 8, !dbg !155, !tbaa !18
  %add16 = add i64 %p15, 1, !dbg !155
  store i64 %add16, ptr %p, align 8, !dbg !155, !tbaa !18
  %p17 = load i64, ptr %p, align 8, !dbg !155, !tbaa !18
  %lt18 = icmp slt i64 %p17, %call, !dbg !155
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !155
  %and.l = trunc i64 %lt.i6419 to i1, !dbg !155
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !155

else13:                                           ; preds = %merge
  br label %merge14, !dbg !156

merge14:                                          ; preds = %else13, %merge28
  %ifval31 = phi i64 [ %ifval, %merge28 ], [ 0, %else13 ], !dbg !156
  %p32 = load i64, ptr %p, align 8, !dbg !157, !tbaa !18
  %add33 = add i64 %p32, 1, !dbg !157
  store i64 %add33, ptr %p, align 8, !dbg !157, !tbaa !18
  br label %while.cond, !dbg !157

and.rhs:                                          ; preds = %then12
  %input20 = load i64, ptr %input, align 8, !dbg !155, !tbaa !18
  %p21 = load i64, ptr %p, align 8, !dbg !155, !tbaa !18
  %chr22 = call i64 @byte_at(i64 %input20, i64 %p21), !dbg !155
  %eq23 = icmp eq i64 %chr22, 117, !dbg !155
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !155
  %and.r = trunc i64 %eq.i6424 to i1, !dbg !155
  br label %and.merge, !dbg !155

and.merge:                                        ; preds = %and.rhs, %then12
  %and = phi i64 [ 0, %then12 ], [ %eq.i6424, %and.rhs ], !dbg !155
  %cond25 = trunc i64 %and to i1, !dbg !155
  br i1 %cond25, label %then26, label %else27, !dbg !155

then26:                                           ; preds = %and.merge
  %p29 = load i64, ptr %p, align 8, !dbg !156, !tbaa !18
  %add30 = add i64 %p29, 4, !dbg !156
  store i64 %add30, ptr %p, align 8, !dbg !156, !tbaa !18
  br label %merge28, !dbg !156

else27:                                           ; preds = %and.merge
  br label %merge28, !dbg !156

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %add30, %then26 ], [ 0, %else27 ], !dbg !156
  br label %merge14, !dbg !156
}

define i64 @json_skip_number(i64 %0, i64 %1) !dbg !158 {
entry:
  %input = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %input, align 8, !dbg !153
  %pos = alloca i64, align 8, !dbg !153
  store i64 %1, ptr %pos, align 8, !dbg !153
  %input1 = load i64, ptr %input, align 8, !dbg !163, !tbaa !18
  %call = call i64 @len(i64 %input1), !dbg !163
  %len = alloca i64, align 8, !dbg !163
  store i64 %call, ptr %len, align 8, !dbg !163
    #dbg_declare(ptr %len, !160, !DIExpression(), !164)
  %p = alloca i64, align 8, !dbg !165
  %pos2 = load i64, ptr %pos, align 8, !dbg !165, !tbaa !18
  store i64 %pos2, ptr %p, align 8, !dbg !165, !tbaa !18
    #dbg_declare(ptr %p, !161, !DIExpression(), !166)
  %p3 = load i64, ptr %p, align 8, !dbg !165, !tbaa !18
  %lt = icmp slt i64 %p3, %call, !dbg !165
  %lt.i64 = zext i1 %lt to i64, !dbg !165
  %and.l = trunc i64 %lt.i64 to i1, !dbg !165
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !165

and.rhs:                                          ; preds = %entry
  %input4 = load i64, ptr %input, align 8, !dbg !165, !tbaa !18
  %p5 = load i64, ptr %p, align 8, !dbg !165, !tbaa !18
  %chr = call i64 @byte_at(i64 %input4, i64 %p5), !dbg !165
  %eq = icmp eq i64 %chr, 45, !dbg !165
  %eq.i64 = zext i1 %eq to i64, !dbg !165
  %and.r = trunc i64 %eq.i64 to i1, !dbg !165
  br label %and.merge, !dbg !165

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !165
  %cond = trunc i64 %and to i1, !dbg !165
  br i1 %cond, label %then, label %else, !dbg !165

then:                                             ; preds = %and.merge
  %p6 = load i64, ptr %p, align 8, !dbg !167, !tbaa !18
  %add = add i64 %p6, 1, !dbg !167
  store i64 %add, ptr %p, align 8, !dbg !167, !tbaa !18
  br label %merge, !dbg !167

else:                                             ; preds = %and.merge
  br label %merge, !dbg !167

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !167
  br label %while.cond, !dbg !168

while.cond:                                       ; preds = %merge22, %merge
  %p7 = load i64, ptr %p, align 8, !dbg !168, !tbaa !18
  %lt8 = icmp slt i64 %p7, %call, !dbg !168
  %lt.i649 = zext i1 %lt8 to i64, !dbg !168
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !168
  br i1 %cond10, label %while.body, label %while.end, !dbg !168

while.body:                                       ; preds = %while.cond
  %input11 = load i64, ptr %input, align 8, !dbg !169, !tbaa !18
  %p12 = load i64, ptr %p, align 8, !dbg !169, !tbaa !18
  %chr13 = call i64 @byte_at(i64 %input11, i64 %p12), !dbg !169
  %b = alloca i64, align 8, !dbg !169
  store i64 %chr13, ptr %b, align 8, !dbg !169
    #dbg_declare(ptr %b, !162, !DIExpression(), !170)
  %ge = icmp sge i64 %chr13, 48, !dbg !169
  %ge.i64 = zext i1 %ge to i64, !dbg !169
  %and.l14 = trunc i64 %ge.i64 to i1, !dbg !169
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !169

while.end:                                        ; preds = %while.cond
  %p55 = load i64, ptr %p, align 8, !dbg !171, !tbaa !18
  ret i64 %p55, !dbg !171

and.rhs15:                                        ; preds = %while.body
  %le = icmp sle i64 %chr13, 57, !dbg !169
  %le.i64 = zext i1 %le to i64, !dbg !169
  %and.r17 = trunc i64 %le.i64 to i1, !dbg !169
  br label %and.merge16, !dbg !169

and.merge16:                                      ; preds = %and.rhs15, %while.body
  %and18 = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs15 ], !dbg !169
  %cond19 = trunc i64 %and18 to i1, !dbg !169
  br i1 %cond19, label %then20, label %else21, !dbg !169

then20:                                           ; preds = %and.merge16
  %p23 = load i64, ptr %p, align 8, !dbg !172, !tbaa !18
  %add24 = add i64 %p23, 1, !dbg !172
  store i64 %add24, ptr %p, align 8, !dbg !172, !tbaa !18
  br label %merge22, !dbg !172

else21:                                           ; preds = %and.merge16
  %eq25 = icmp eq i64 %chr13, 46, !dbg !172
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !172
  %or.l = trunc i64 %eq.i6426 to i1, !dbg !172
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !172

merge22:                                          ; preds = %merge50, %then20
  %ifval54 = phi i64 [ %add24, %then20 ], [ %add52, %merge50 ], !dbg !173
  br label %while.cond, !dbg !173

or.rhs:                                           ; preds = %else21
  %eq27 = icmp eq i64 %chr13, 101, !dbg !172
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !172
  br label %or.merge, !dbg !172

or.merge:                                         ; preds = %or.rhs, %else21
  %or = phi i64 [ 1, %else21 ], [ %eq.i6428, %or.rhs ], !dbg !172
  %or.l29 = trunc i64 %or to i1, !dbg !172
  br i1 %or.l29, label %or.merge31, label %or.rhs30, !dbg !172

or.rhs30:                                         ; preds = %or.merge
  %eq32 = icmp eq i64 %chr13, 69, !dbg !172
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !172
  br label %or.merge31, !dbg !172

or.merge31:                                       ; preds = %or.rhs30, %or.merge
  %or34 = phi i64 [ 1, %or.merge ], [ %eq.i6433, %or.rhs30 ], !dbg !172
  %or.l35 = trunc i64 %or34 to i1, !dbg !172
  br i1 %or.l35, label %or.merge37, label %or.rhs36, !dbg !172

or.rhs36:                                         ; preds = %or.merge31
  %eq38 = icmp eq i64 %chr13, 43, !dbg !172
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !172
  br label %or.merge37, !dbg !172

or.merge37:                                       ; preds = %or.rhs36, %or.merge31
  %or40 = phi i64 [ 1, %or.merge31 ], [ %eq.i6439, %or.rhs36 ], !dbg !172
  %or.l41 = trunc i64 %or40 to i1, !dbg !172
  br i1 %or.l41, label %or.merge43, label %or.rhs42, !dbg !172

or.rhs42:                                         ; preds = %or.merge37
  %eq44 = icmp eq i64 %chr13, 45, !dbg !172
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !172
  br label %or.merge43, !dbg !172

or.merge43:                                       ; preds = %or.rhs42, %or.merge37
  %or46 = phi i64 [ 1, %or.merge37 ], [ %eq.i6445, %or.rhs42 ], !dbg !172
  %cond47 = trunc i64 %or46 to i1, !dbg !172
  br i1 %cond47, label %then48, label %else49, !dbg !172

then48:                                           ; preds = %or.merge43
  %p51 = load i64, ptr %p, align 8, !dbg !174, !tbaa !18
  %add52 = add i64 %p51, 1, !dbg !174
  store i64 %add52, ptr %p, align 8, !dbg !174, !tbaa !18
  br label %merge50, !dbg !174

else49:                                           ; preds = %or.merge43
  %p53 = load i64, ptr %p, align 8, !dbg !173, !tbaa !18
  ret i64 %p53, !dbg !173

merge50:                                          ; preds = %then48
  br label %merge22, !dbg !173
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/json/common.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_dq_char", linkageName: "json_dq_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "qr", scope: !2, file: !1, line: 8, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 8, column: 5, scope: !2)
!9 = !DILocation(line: 8, scope: !2)
!10 = !DILocation(line: 11, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "json_bs_char", linkageName: "json_bs_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13}
!13 = !DILocalVariable(name: "tbl", scope: !11, file: !1, line: 15, type: !7)
!14 = !DILocation(line: 15, column: 5, scope: !11)
!15 = !DILocation(line: 15, scope: !11)
!16 = !DILocation(line: 16, column: 5, scope: !11)
!17 = distinct !DISubprogram(name: "json_is_valid_escape", linkageName: "json_is_valid_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !{!19, !19, i64 0}
!19 = !{!"vela_i64", !20, i64 0}
!20 = !{!"omnipotent_char", !21, i64 0}
!21 = !{!"Vela TBAA"}
!22 = !DILocation(line: 20, column: 18, scope: !17)
!23 = !DILocation(line: 21, column: 18, scope: !17)
!24 = !DILocation(line: 22, column: 18, scope: !17)
!25 = !DILocation(line: 23, column: 18, scope: !17)
!26 = !DILocation(line: 24, column: 19, scope: !17)
!27 = !DILocation(line: 25, column: 19, scope: !17)
!28 = !DILocation(line: 26, column: 19, scope: !17)
!29 = !DILocation(line: 27, column: 19, scope: !17)
!30 = !DILocation(line: 28, column: 19, scope: !17)
!31 = !DILocation(line: 29, column: 5, scope: !17)
!32 = distinct !DISubprogram(name: "json_is_whitespace", linkageName: "json_is_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 33, column: 19, scope: !32)
!34 = !DILocation(line: 34, column: 18, scope: !32)
!35 = !DILocation(line: 35, column: 19, scope: !32)
!36 = !DILocation(line: 36, column: 19, scope: !32)
!37 = !DILocation(line: 37, column: 5, scope: !32)
!38 = distinct !DISubprogram(name: "json_skip_whitespace", linkageName: "json_skip_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41}
!40 = !DILocalVariable(name: "len", scope: !38, file: !1, line: 41, type: !7)
!41 = !DILocalVariable(name: "p", scope: !38, file: !1, line: 42, type: !7)
!42 = !DILocation(line: 41, column: 5, scope: !38)
!43 = !DILocation(line: 41, scope: !38)
!44 = !DILocation(line: 42, column: 5, scope: !38)
!45 = !DILocation(line: 42, scope: !38)
!46 = !DILocation(line: 43, column: 5, scope: !38)
!47 = !DILocation(line: 49, column: 5, scope: !38)
!48 = !DILocation(line: 45, column: 13, scope: !38)
!49 = !DILocation(line: 47, column: 11, scope: !38)
!50 = distinct !DISubprogram(name: "json_escape_string", linkageName: "json_escape_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55, !56}
!52 = !DILocalVariable(name: "bs", scope: !50, file: !1, line: 53, type: !7)
!53 = !DILocalVariable(name: "dq", scope: !50, file: !1, line: 54, type: !7)
!54 = !DILocalVariable(name: "result", scope: !50, file: !1, line: 55, type: !7)
!55 = !DILocalVariable(name: "b", scope: !50, file: !1, line: 57, type: !7)
!56 = !DILocalVariable(name: "ch", scope: !50, file: !1, line: 75, type: !7)
!57 = !DILocation(line: 53, column: 5, scope: !50)
!58 = !DILocation(line: 53, scope: !50)
!59 = !DILocation(line: 54, column: 5, scope: !50)
!60 = !DILocation(line: 54, scope: !50)
!61 = !DILocation(line: 55, column: 5, scope: !50)
!62 = !DILocation(line: 55, scope: !50)
!63 = !DILocation(line: 56, column: 5, scope: !50)
!64 = !DILocation(line: 57, column: 9, scope: !50)
!65 = !DILocation(line: 57, scope: !50)
!66 = !DILocation(line: 76, column: 20, scope: !50)
!67 = !DILocation(line: 79, column: 5, scope: !50)
!68 = !DILocation(line: 59, column: 20, scope: !50)
!69 = !DILocation(line: 61, column: 20, scope: !50)
!70 = !DILocation(line: 63, column: 20, scope: !50)
!71 = !DILocation(line: 65, column: 20, scope: !50)
!72 = !DILocation(line: 67, column: 20, scope: !50)
!73 = !DILocation(line: 69, column: 20, scope: !50)
!74 = !DILocation(line: 71, column: 20, scope: !50)
!75 = !DILocation(line: 73, column: 20, scope: !50)
!76 = !DILocation(line: 75, column: 13, scope: !50)
!77 = !DILocation(line: 75, scope: !50)
!78 = distinct !DISubprogram(name: "json_format_string", linkageName: "json_format_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81}
!80 = !DILocalVariable(name: "dq", scope: !78, file: !1, line: 83, type: !7)
!81 = !DILocalVariable(name: "escaped", scope: !78, file: !1, line: 84, type: !7)
!82 = !DILocation(line: 83, column: 5, scope: !78)
!83 = !DILocation(line: 83, scope: !78)
!84 = !DILocation(line: 84, column: 5, scope: !78)
!85 = !DILocation(line: 84, scope: !78)
!86 = !DILocation(line: 85, column: 5, scope: !78)
!87 = distinct !DISubprogram(name: "json_format_number", linkageName: "json_format_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92, !93, !94}
!89 = !DILocalVariable(name: "digits", scope: !87, file: !1, line: 89, type: !7)
!90 = !DILocalVariable(name: "v", scope: !87, file: !1, line: 91, type: !7)
!91 = !DILocalVariable(name: "neg", scope: !87, file: !1, line: 92, type: !7)
!92 = !DILocalVariable(name: "result", scope: !87, file: !1, line: 97, type: !7)
!93 = !DILocalVariable(name: "d", scope: !87, file: !1, line: 99, type: !7)
!94 = !DILocalVariable(name: "ch", scope: !87, file: !1, line: 100, type: !7)
!95 = !DILocation(line: 89, column: 5, scope: !87)
!96 = !DILocation(line: 89, scope: !87)
!97 = !DILocation(line: 90, column: 19, scope: !87)
!98 = !DILocation(line: 91, column: 5, scope: !87)
!99 = !DILocation(line: 91, scope: !87)
!100 = !DILocation(line: 92, column: 5, scope: !87)
!101 = !DILocation(line: 92, scope: !87)
!102 = !DILocation(line: 94, column: 13, scope: !87)
!103 = !DILocation(line: 95, column: 11, scope: !87)
!104 = !DILocation(line: 97, column: 5, scope: !87)
!105 = !DILocation(line: 97, scope: !87)
!106 = !DILocation(line: 98, column: 5, scope: !87)
!107 = !DILocation(line: 99, column: 9, scope: !87)
!108 = !DILocation(line: 99, scope: !87)
!109 = !DILocation(line: 100, column: 9, scope: !87)
!110 = !DILocation(line: 100, scope: !87)
!111 = !DILocation(line: 101, column: 16, scope: !87)
!112 = !DILocation(line: 102, column: 11, scope: !87)
!113 = !DILocation(line: 104, column: 14, scope: !87)
!114 = !DILocation(line: 105, column: 5, scope: !87)
!115 = distinct !DISubprogram(name: "json_format_bool", linkageName: "json_format_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = !DILocation(line: 109, column: 14, scope: !115)
!117 = !DILocation(line: 110, column: 5, scope: !115)
!118 = distinct !DISubprogram(name: "json_format_null", linkageName: "json_format_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 114, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "json_format_kv", linkageName: "json_format_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122}
!122 = !DILocalVariable(name: "fkey", scope: !120, file: !1, line: 118, type: !7)
!123 = !DILocation(line: 118, column: 5, scope: !120)
!124 = !DILocation(line: 118, scope: !120)
!125 = !DILocation(line: 119, column: 5, scope: !120)
!126 = distinct !DISubprogram(name: "json_cat", linkageName: "json_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 125, column: 5, scope: !126)
!128 = distinct !DISubprogram(name: "json_format_object", linkageName: "json_format_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131}
!130 = !DILocalVariable(name: "lb", scope: !128, file: !1, line: 129, type: !7)
!131 = !DILocalVariable(name: "rb", scope: !128, file: !1, line: 130, type: !7)
!132 = !DILocation(line: 129, column: 5, scope: !128)
!133 = !DILocation(line: 129, scope: !128)
!134 = !DILocation(line: 130, column: 5, scope: !128)
!135 = !DILocation(line: 130, scope: !128)
!136 = !DILocation(line: 132, column: 9, scope: !128)
!137 = !DILocation(line: 134, column: 5, scope: !128)
!138 = distinct !DISubprogram(name: "json_format_array", linkageName: "json_format_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 138, column: 22, scope: !138)
!140 = !DILocation(line: 139, column: 5, scope: !138)
!141 = distinct !DISubprogram(name: "json_skip_string", linkageName: "json_skip_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143, !144, !145}
!143 = !DILocalVariable(name: "len", scope: !141, file: !1, line: 147, type: !7)
!144 = !DILocalVariable(name: "p", scope: !141, file: !1, line: 148, type: !7)
!145 = !DILocalVariable(name: "b", scope: !141, file: !1, line: 150, type: !7)
!146 = !DILocation(line: 147, column: 5, scope: !141)
!147 = !DILocation(line: 147, scope: !141)
!148 = !DILocation(line: 148, column: 5, scope: !141)
!149 = !DILocation(line: 148, scope: !141)
!150 = !DILocation(line: 149, column: 5, scope: !141)
!151 = !DILocation(line: 150, column: 9, scope: !141)
!152 = !DILocation(line: 150, scope: !141)
!153 = !DILocation(line: 160, column: 5, scope: !141)
!154 = !DILocation(line: 151, column: 22, scope: !141)
!155 = !DILocation(line: 153, column: 15, scope: !141)
!156 = !DILocation(line: 155, column: 19, scope: !141)
!157 = !DILocation(line: 158, column: 11, scope: !141)
!158 = distinct !DISubprogram(name: "json_skip_number", linkageName: "json_skip_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162}
!160 = !DILocalVariable(name: "len", scope: !158, file: !1, line: 166, type: !7)
!161 = !DILocalVariable(name: "p", scope: !158, file: !1, line: 167, type: !7)
!162 = !DILocalVariable(name: "b", scope: !158, file: !1, line: 170, type: !7)
!163 = !DILocation(line: 166, column: 5, scope: !158)
!164 = !DILocation(line: 166, scope: !158)
!165 = !DILocation(line: 167, column: 5, scope: !158)
!166 = !DILocation(line: 167, scope: !158)
!167 = !DILocation(line: 168, column: 39, scope: !158)
!168 = !DILocation(line: 169, column: 5, scope: !158)
!169 = !DILocation(line: 170, column: 9, scope: !158)
!170 = !DILocation(line: 170, scope: !158)
!171 = !DILocation(line: 179, column: 5, scope: !158)
!172 = !DILocation(line: 172, column: 15, scope: !158)
!173 = !DILocation(line: 176, column: 13, scope: !158)
!174 = !DILocation(line: 174, column: 15, scope: !158)
