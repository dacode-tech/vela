; ModuleID = 'bootstrap/stage2/src/tools/mod/mod_add.vl'
source_filename = "bootstrap/stage2/src/tools/mod/mod_add.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"[deps]\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"[deps]\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @fmt_newline_str()

declare i64 @__libc_strlen(i64)

declare i64 @fmt_dquote_str()

define internal i64 @scat_add(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @find_section_end(i64 %0, i64 %1) !dbg !10 {
entry:
  %content = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %content, align 8, !dbg !5
  %section = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %section, align 8, !dbg !5
  %content1 = load i64, ptr %content, align 8, !dbg !19, !tbaa !6
  %call = call i64 @len(i64 %content1), !dbg !19
  %clen = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %clen, align 8, !dbg !19
    #dbg_declare(ptr %clen, !12, !DIExpression(), !20)
  %section2 = load i64, ptr %section, align 8, !dbg !21, !tbaa !6
  %call3 = call i64 @len(i64 %section2), !dbg !21
  %slen = alloca i64, align 8, !dbg !21
  store i64 %call3, ptr %slen, align 8, !dbg !21
    #dbg_declare(ptr %slen, !14, !DIExpression(), !22)
  %eq = icmp eq i64 %call3, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %or.l = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !21

or.rhs:                                           ; preds = %entry
  %eq4 = icmp eq i64 %call, 0, !dbg !21
  %eq.i645 = zext i1 %eq4 to i64, !dbg !21
  br label %or.merge, !dbg !21

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i645, %or.rhs ], !dbg !21
  %cond = trunc i64 %or to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %or.merge
  ret i64 -1, !dbg !23

else:                                             ; preds = %or.merge
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call3, %call, !dbg !23
  %gt.i64 = zext i1 %gt to i64, !dbg !23
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !23
  br i1 %cond6, label %then7, label %else8, !dbg !23

then7:                                            ; preds = %merge
  ret i64 -1, !dbg !24

else8:                                            ; preds = %merge
  br label %merge9, !dbg !24

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !25
  store i64 0, ptr %i, align 8, !dbg !25, !tbaa !6
    #dbg_declare(ptr %i, !15, !DIExpression(), !26)
  br label %while.cond, !dbg !27

while.cond:                                       ; preds = %merge33, %merge9
  %i10 = load i64, ptr %i, align 8, !dbg !27, !tbaa !6
  %sub = sub i64 %call, %call3, !dbg !27
  %le = icmp sle i64 %i10, %sub, !dbg !27
  %le.i64 = zext i1 %le to i64, !dbg !27
  %cond11 = trunc i64 %le.i64 to i1, !dbg !27
  br i1 %cond11, label %while.body, label %while.end, !dbg !27

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !28
  store i64 1, ptr %matched, align 8, !dbg !28, !tbaa !6
    #dbg_declare(ptr %matched, !16, !DIExpression(), !29)
  %j = alloca i64, align 8, !dbg !30
  store i64 0, ptr %j, align 8, !dbg !30, !tbaa !6
    #dbg_declare(ptr %j, !17, !DIExpression(), !31)
  br label %while.cond12, !dbg !32

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !33

while.cond12:                                     ; preds = %merge26, %while.body
  %j15 = load i64, ptr %j, align 8, !dbg !32, !tbaa !6
  %lt = icmp slt i64 %j15, %call3, !dbg !32
  %lt.i64 = zext i1 %lt to i64, !dbg !32
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !32
  br i1 %cond16, label %while.body13, label %while.end14, !dbg !32

while.body13:                                     ; preds = %while.cond12
  %content17 = load i64, ptr %content, align 8, !dbg !32, !tbaa !6
  %i18 = load i64, ptr %i, align 8, !dbg !32, !tbaa !6
  %j19 = load i64, ptr %j, align 8, !dbg !32, !tbaa !6
  %add = add i64 %i18, %j19, !dbg !32
  %chr = call i64 @byte_at(i64 %content17, i64 %add), !dbg !32
  %section20 = load i64, ptr %section, align 8, !dbg !32, !tbaa !6
  %j21 = load i64, ptr %j, align 8, !dbg !32, !tbaa !6
  %chr22 = call i64 @byte_at(i64 %section20, i64 %j21), !dbg !32
  %ne = icmp ne i64 %chr, %chr22, !dbg !32
  %ne.i64 = zext i1 %ne to i64, !dbg !32
  %cond23 = trunc i64 %ne.i64 to i1, !dbg !32
  br i1 %cond23, label %then24, label %else25, !dbg !32

while.end14:                                      ; preds = %while.cond12
  %matched29 = load i64, ptr %matched, align 8, !dbg !34, !tbaa !6
  %cond30 = trunc i64 %matched29 to i1, !dbg !34
  br i1 %cond30, label %then31, label %else32, !dbg !34

then24:                                           ; preds = %while.body13
  store i64 0, ptr %matched, align 8, !dbg !35, !tbaa !6
  store i64 %call3, ptr %j, align 8, !dbg !36, !tbaa !6
  br label %merge26, !dbg !36

else25:                                           ; preds = %while.body13
  %j27 = load i64, ptr %j, align 8, !dbg !34, !tbaa !6
  %add28 = add i64 %j27, 1, !dbg !34
  store i64 %add28, ptr %j, align 8, !dbg !34, !tbaa !6
  br label %merge26, !dbg !34

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ %call3, %then24 ], [ %add28, %else25 ], !dbg !34
  br label %while.cond12, !dbg !34

then31:                                           ; preds = %while.end14
  %pos = alloca i64, align 8, !dbg !37
  %i34 = load i64, ptr %i, align 8, !dbg !37, !tbaa !6
  %add35 = add i64 %i34, %call3, !dbg !37
  store i64 %add35, ptr %pos, align 8, !dbg !37, !tbaa !6
    #dbg_declare(ptr %pos, !18, !DIExpression(), !38)
  br label %while.cond36, !dbg !39

else32:                                           ; preds = %while.end14
  br label %merge33, !dbg !40

merge33:                                          ; preds = %else32
  %i56 = load i64, ptr %i, align 8, !dbg !41, !tbaa !6
  %add57 = add i64 %i56, 1, !dbg !41
  store i64 %add57, ptr %i, align 8, !dbg !41, !tbaa !6
  br label %while.cond, !dbg !41

while.cond36:                                     ; preds = %merge51, %then31
  %pos39 = load i64, ptr %pos, align 8, !dbg !39, !tbaa !6
  %lt40 = icmp slt i64 %pos39, %call, !dbg !39
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !39
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !39
  br i1 %cond42, label %while.body37, label %while.end38, !dbg !39

while.body37:                                     ; preds = %while.cond36
  %content43 = load i64, ptr %content, align 8, !dbg !39, !tbaa !6
  %pos44 = load i64, ptr %pos, align 8, !dbg !39, !tbaa !6
  %chr45 = call i64 @byte_at(i64 %content43, i64 %pos44), !dbg !39
  %eq46 = icmp eq i64 %chr45, 10, !dbg !39
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !39
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !39
  br i1 %cond48, label %then49, label %else50, !dbg !39

while.end38:                                      ; preds = %while.cond36
  ret i64 %call, !dbg !40

then49:                                           ; preds = %while.body37
  %pos52 = load i64, ptr %pos, align 8, !dbg !42, !tbaa !6
  %add53 = add i64 %pos52, 1, !dbg !42
  ret i64 %add53, !dbg !42

else50:                                           ; preds = %while.body37
  br label %merge51, !dbg !42

merge51:                                          ; preds = %else50
  %pos54 = load i64, ptr %pos, align 8, !dbg !43, !tbaa !6
  %add55 = add i64 %pos54, 1, !dbg !43
  store i64 %add55, ptr %pos, align 8, !dbg !43, !tbaa !6
  br label %while.cond36, !dbg !43
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @find_next_section(i64 %0, i64 %1) !dbg !44 {
entry:
  %content = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %content, align 8, !dbg !33
  %start = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %start, align 8, !dbg !33
  %content1 = load i64, ptr %content, align 8, !dbg !48, !tbaa !6
  %call = call i64 @len(i64 %content1), !dbg !48
  %clen = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %clen, align 8, !dbg !48
    #dbg_declare(ptr %clen, !46, !DIExpression(), !49)
  %i = alloca i64, align 8, !dbg !50
  %start2 = load i64, ptr %start, align 8, !dbg !50, !tbaa !6
  store i64 %start2, ptr %i, align 8, !dbg !50, !tbaa !6
    #dbg_declare(ptr %i, !47, !DIExpression(), !51)
  br label %while.cond, !dbg !52

while.cond:                                       ; preds = %while.end10, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !52, !tbaa !6
  %lt = icmp slt i64 %i3, %call, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %cond = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %cond, label %while.body, label %while.end, !dbg !52

while.body:                                       ; preds = %while.cond
  %content4 = load i64, ptr %content, align 8, !dbg !52, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !52, !tbaa !6
  %chr = call i64 @byte_at(i64 %content4, i64 %i5), !dbg !52
  %eq = icmp eq i64 %chr, 91, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond6, label %then, label %else, !dbg !52

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !53

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !54, !tbaa !6
  ret i64 %i7, !dbg !54

else:                                             ; preds = %while.body
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  br label %while.cond8, !dbg !55

while.cond8:                                      ; preds = %merge23, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !55, !tbaa !6
  %lt12 = icmp slt i64 %i11, %call, !dbg !55
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !55
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !55
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !55

while.body9:                                      ; preds = %while.cond8
  %content15 = load i64, ptr %content, align 8, !dbg !55, !tbaa !6
  %i16 = load i64, ptr %i, align 8, !dbg !55, !tbaa !6
  %chr17 = call i64 @byte_at(i64 %content15, i64 %i16), !dbg !55
  %eq18 = icmp eq i64 %chr17, 10, !dbg !55
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !55
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !55
  br i1 %cond20, label %then21, label %else22, !dbg !55

while.end10:                                      ; preds = %while.cond8
  br label %while.cond, !dbg !56

then21:                                           ; preds = %while.body9
  %i24 = load i64, ptr %i, align 8, !dbg !57, !tbaa !6
  %add = add i64 %i24, 1, !dbg !57
  store i64 %add, ptr %i, align 8, !dbg !57, !tbaa !6
  %i25 = load i64, ptr %i, align 8, !dbg !57, !tbaa !6
  %lt26 = icmp slt i64 %i25, %call, !dbg !57
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !57
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !57
  br i1 %cond28, label %then29, label %else30, !dbg !57

else22:                                           ; preds = %while.body9
  %i81 = load i64, ptr %i, align 8, !dbg !56, !tbaa !6
  %add82 = add i64 %i81, 1, !dbg !56
  store i64 %add82, ptr %i, align 8, !dbg !56, !tbaa !6
  br label %merge23, !dbg !56

merge23:                                          ; preds = %else22, %merge48
  %ifval83 = phi i64 [ %i80, %merge48 ], [ %add82, %else22 ], !dbg !56
  br label %while.cond8, !dbg !56

then29:                                           ; preds = %then21
  %content32 = load i64, ptr %content, align 8, !dbg !57, !tbaa !6
  %i33 = load i64, ptr %i, align 8, !dbg !57, !tbaa !6
  %chr34 = call i64 @byte_at(i64 %content32, i64 %i33), !dbg !57
  %eq35 = icmp eq i64 %chr34, 91, !dbg !57
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !57
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !57
  br i1 %cond37, label %then38, label %else39, !dbg !57

else30:                                           ; preds = %then21
  br label %merge31, !dbg !58

merge31:                                          ; preds = %else30, %merge40
  %ifval = phi i64 [ 0, %merge40 ], [ 0, %else30 ], !dbg !58
  %i42 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %lt43 = icmp slt i64 %i42, %call, !dbg !58
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !58
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !58
  br i1 %cond45, label %then46, label %else47, !dbg !58

then38:                                           ; preds = %then29
  %i41 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  ret i64 %i41, !dbg !58

else39:                                           ; preds = %then29
  br label %merge40, !dbg !58

merge40:                                          ; preds = %else39
  br label %merge31, !dbg !58

then46:                                           ; preds = %merge31
  %content49 = load i64, ptr %content, align 8, !dbg !58, !tbaa !6
  %i50 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %chr51 = call i64 @byte_at(i64 %content49, i64 %i50), !dbg !58
  %eq52 = icmp eq i64 %chr51, 10, !dbg !58
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !58
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !58
  br i1 %cond54, label %then55, label %else56, !dbg !58

else47:                                           ; preds = %merge31
  br label %merge48, !dbg !59

merge48:                                          ; preds = %else47, %merge57
  %ifval79 = phi i64 [ %ifval78, %merge57 ], [ 0, %else47 ], !dbg !59
  %i80 = load i64, ptr %i, align 8, !dbg !60, !tbaa !6
  store i64 %i80, ptr %i, align 8, !dbg !60, !tbaa !6
  br label %merge23, !dbg !60

then55:                                           ; preds = %then46
  %i58 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %add59 = add i64 %i58, 1, !dbg !61
  store i64 %add59, ptr %i, align 8, !dbg !61, !tbaa !6
  %i60 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %lt61 = icmp slt i64 %i60, %call, !dbg !61
  %lt.i6462 = zext i1 %lt61 to i64, !dbg !61
  %cond63 = trunc i64 %lt.i6462 to i1, !dbg !61
  br i1 %cond63, label %then64, label %else65, !dbg !61

else56:                                           ; preds = %then46
  br label %merge57, !dbg !59

merge57:                                          ; preds = %else56, %merge66
  %ifval78 = phi i64 [ %ifval77, %merge66 ], [ 0, %else56 ], !dbg !59
  br label %merge48, !dbg !59

then64:                                           ; preds = %then55
  %content67 = load i64, ptr %content, align 8, !dbg !61, !tbaa !6
  %i68 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %chr69 = call i64 @byte_at(i64 %content67, i64 %i68), !dbg !61
  %eq70 = icmp eq i64 %chr69, 91, !dbg !61
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !61
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !61
  br i1 %cond72, label %then73, label %else74, !dbg !61

else65:                                           ; preds = %then55
  br label %merge66, !dbg !59

merge66:                                          ; preds = %else65, %merge75
  %ifval77 = phi i64 [ 0, %merge75 ], [ 0, %else65 ], !dbg !59
  br label %merge57, !dbg !59

then73:                                           ; preds = %then64
  %i76 = load i64, ptr %i, align 8, !dbg !59, !tbaa !6
  ret i64 %i76, !dbg !59

else74:                                           ; preds = %then64
  br label %merge75, !dbg !59

merge75:                                          ; preds = %else74
  br label %merge66, !dbg !59
}

define internal i64 @find_next_section_from(i64 %0, i64 %1) !dbg !62 {
entry:
  %content = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %content, align 8, !dbg !53
  %start = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %start, align 8, !dbg !53
  %content1 = load i64, ptr %content, align 8, !dbg !67, !tbaa !6
  %call = call i64 @len(i64 %content1), !dbg !67
  %clen = alloca i64, align 8, !dbg !67
  store i64 %call, ptr %clen, align 8, !dbg !67
    #dbg_declare(ptr %clen, !64, !DIExpression(), !68)
  %line_start = alloca i64, align 8, !dbg !69
  %start2 = load i64, ptr %start, align 8, !dbg !69, !tbaa !6
  store i64 %start2, ptr %line_start, align 8, !dbg !69, !tbaa !6
    #dbg_declare(ptr %line_start, !65, !DIExpression(), !70)
  %i = alloca i64, align 8, !dbg !71
  %start3 = load i64, ptr %start, align 8, !dbg !71, !tbaa !6
  store i64 %start3, ptr %i, align 8, !dbg !71, !tbaa !6
    #dbg_declare(ptr %i, !66, !DIExpression(), !72)
  br label %while.cond, !dbg !73

while.cond:                                       ; preds = %merge, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %lt = icmp slt i64 %i4, %call, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond, label %while.body, label %while.end, !dbg !73

while.body:                                       ; preds = %while.cond
  %content5 = load i64, ptr %content, align 8, !dbg !73, !tbaa !6
  %i6 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %chr = call i64 @byte_at(i64 %content5, i64 %i6), !dbg !73
  %eq = icmp eq i64 %chr, 10, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond7, label %then, label %else, !dbg !73

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !74

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !75, !tbaa !6
  %add = add i64 %i8, 1, !dbg !75
  store i64 %add, ptr %line_start, align 8, !dbg !75, !tbaa !6
  %line_start9 = load i64, ptr %line_start, align 8, !dbg !75, !tbaa !6
  %lt10 = icmp slt i64 %line_start9, %call, !dbg !75
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !75
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !75
  br i1 %cond12, label %then13, label %else14, !dbg !75

else:                                             ; preds = %while.body
  %i28 = load i64, ptr %i, align 8, !dbg !76, !tbaa !6
  %add29 = add i64 %i28, 1, !dbg !76
  store i64 %add29, ptr %i, align 8, !dbg !76, !tbaa !6
  br label %merge, !dbg !76

merge:                                            ; preds = %else, %merge15
  %ifval30 = phi i64 [ %add27, %merge15 ], [ %add29, %else ], !dbg !76
  br label %while.cond, !dbg !76

then13:                                           ; preds = %then
  %content16 = load i64, ptr %content, align 8, !dbg !75, !tbaa !6
  %line_start17 = load i64, ptr %line_start, align 8, !dbg !75, !tbaa !6
  %chr18 = call i64 @byte_at(i64 %content16, i64 %line_start17), !dbg !75
  %eq19 = icmp eq i64 %chr18, 91, !dbg !75
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !75
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !75
  br i1 %cond21, label %then22, label %else23, !dbg !75

else14:                                           ; preds = %then
  br label %merge15, !dbg !77

merge15:                                          ; preds = %else14, %merge24
  %ifval = phi i64 [ 0, %merge24 ], [ 0, %else14 ], !dbg !77
  %i26 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %add27 = add i64 %i26, 1, !dbg !78
  store i64 %add27, ptr %i, align 8, !dbg !78, !tbaa !6
  br label %merge, !dbg !78

then22:                                           ; preds = %then13
  %line_start25 = load i64, ptr %line_start, align 8, !dbg !77, !tbaa !6
  ret i64 %line_start25, !dbg !77

else23:                                           ; preds = %then13
  br label %merge24, !dbg !77

merge24:                                          ; preds = %else23
  br label %merge15, !dbg !77
}

define internal i64 @build_dep_line(i64 %0, i64 %1) !dbg !79 {
entry:
  %dep_name = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %dep_name, align 8, !dbg !74
  %dep_version = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %dep_version, align 8, !dbg !74
  %call = call i64 @fmt_newline_str(), !dbg !84
  %nl = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %nl, align 8, !dbg !84
    #dbg_declare(ptr %nl, !81, !DIExpression(), !85)
  %call1 = call i64 @fmt_dquote_str(), !dbg !86
  %dq = alloca i64, align 8, !dbg !86
  store i64 %call1, ptr %dq, align 8, !dbg !86
    #dbg_declare(ptr %dq, !82, !DIExpression(), !87)
  %line = alloca i64, align 8, !dbg !88
  %dep_name2 = load i64, ptr %dep_name, align 8, !dbg !88, !tbaa !6
  store i64 %dep_name2, ptr %line, align 8, !dbg !88, !tbaa !6
    #dbg_declare(ptr %line, !83, !DIExpression(), !89)
  %line3 = load i64, ptr %line, align 8, !dbg !90, !tbaa !6
  %call4 = call i64 @scat_add(i64 %line3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !90
  store i64 %call4, ptr %line, align 8, !dbg !90, !tbaa !6
  %line5 = load i64, ptr %line, align 8, !dbg !91, !tbaa !6
  %call6 = call i64 @scat_add(i64 %line5, i64 %call1), !dbg !91
  store i64 %call6, ptr %line, align 8, !dbg !91, !tbaa !6
  %dep_version7 = load i64, ptr %dep_version, align 8, !dbg !91, !tbaa !6
  %streq = call i64 @str_eq(i64 %dep_version7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !91
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !91
  %strne = zext i1 %strne.cmp to i64, !dbg !91
  %cond = trunc i64 %strne to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  %line8 = load i64, ptr %line, align 8, !dbg !92, !tbaa !6
  %dep_version9 = load i64, ptr %dep_version, align 8, !dbg !92, !tbaa !6
  %call10 = call i64 @scat_add(i64 %line8, i64 %dep_version9), !dbg !92
  store i64 %call10, ptr %line, align 8, !dbg !92, !tbaa !6
  br label %merge, !dbg !92

else:                                             ; preds = %entry
  %line11 = load i64, ptr %line, align 8, !dbg !93, !tbaa !6
  %call12 = call i64 @scat_add(i64 %line11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !93
  store i64 %call12, ptr %line, align 8, !dbg !93, !tbaa !6
  br label %merge, !dbg !93

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ %call12, %else ], !dbg !93
  %line13 = load i64, ptr %line, align 8, !dbg !94, !tbaa !6
  %call14 = call i64 @scat_add(i64 %line13, i64 %call1), !dbg !94
  store i64 %call14, ptr %line, align 8, !dbg !94, !tbaa !6
  %line15 = load i64, ptr %line, align 8, !dbg !95, !tbaa !6
  %call16 = call i64 @scat_add(i64 %line15, i64 %call), !dbg !95
  store i64 %call16, ptr %line, align 8, !dbg !95, !tbaa !6
  %line17 = load i64, ptr %line, align 8, !dbg !96, !tbaa !6
  ret i64 %line17, !dbg !96
}

declare i64 @str_eq(i64, i64)

define i64 @mod_add(i64 %0, i64 %1, i64 %2) !dbg !97 {
entry:
  %existing = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %existing, align 8, !dbg !96
  %dep_name = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %dep_name, align 8, !dbg !96
  %dep_version = alloca i64, align 8, !dbg !96
  store i64 %2, ptr %dep_version, align 8, !dbg !96
  %call = call i64 @fmt_newline_str(), !dbg !108
  %nl = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %nl, align 8, !dbg !108
    #dbg_declare(ptr %nl, !99, !DIExpression(), !109)
  %dep_name1 = load i64, ptr %dep_name, align 8, !dbg !110, !tbaa !6
  %dep_version2 = load i64, ptr %dep_version, align 8, !dbg !110, !tbaa !6
  %call3 = call i64 @build_dep_line(i64 %dep_name1, i64 %dep_version2), !dbg !110
  %dep_line = alloca i64, align 8, !dbg !110
  store i64 %call3, ptr %dep_line, align 8, !dbg !110
    #dbg_declare(ptr %dep_line, !100, !DIExpression(), !111)
  %deps_header = alloca i64, align 8, !dbg !112
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %deps_header, align 8, !dbg !112
    #dbg_declare(ptr %deps_header, !101, !DIExpression(), !113)
  %existing4 = load i64, ptr %existing, align 8, !dbg !114, !tbaa !6
  %call5 = call i64 @find_section_end(i64 %existing4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !114
  %deps_pos = alloca i64, align 8, !dbg !114
  store i64 %call5, ptr %deps_pos, align 8, !dbg !114
    #dbg_declare(ptr %deps_pos, !102, !DIExpression(), !115)
  %lt = icmp slt i64 %call5, 0, !dbg !114
  %lt.i64 = zext i1 %lt to i64, !dbg !114
  %cond = trunc i64 %lt.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  %result = alloca i64, align 8, !dbg !116
  %existing6 = load i64, ptr %existing, align 8, !dbg !116, !tbaa !6
  store i64 %existing6, ptr %result, align 8, !dbg !116, !tbaa !6
    #dbg_declare(ptr %result, !103, !DIExpression(), !117)
  %result7 = load i64, ptr %result, align 8, !dbg !118, !tbaa !6
  %call8 = call i64 @scat_add(i64 %result7, i64 %call), !dbg !118
  store i64 %call8, ptr %result, align 8, !dbg !118, !tbaa !6
  %result9 = load i64, ptr %result, align 8, !dbg !119, !tbaa !6
  %call10 = call i64 @scat_add(i64 %result9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !119
  store i64 %call10, ptr %result, align 8, !dbg !119, !tbaa !6
  %result11 = load i64, ptr %result, align 8, !dbg !120, !tbaa !6
  %call12 = call i64 @scat_add(i64 %result11, i64 %call), !dbg !120
  store i64 %call12, ptr %result, align 8, !dbg !120, !tbaa !6
  %result13 = load i64, ptr %result, align 8, !dbg !121, !tbaa !6
  %call14 = call i64 @scat_add(i64 %result13, i64 %call3), !dbg !121
  store i64 %call14, ptr %result, align 8, !dbg !121, !tbaa !6
  %result15 = load i64, ptr %result, align 8, !dbg !122, !tbaa !6
  ret i64 %result15, !dbg !122

else:                                             ; preds = %entry
  br label %merge, !dbg !122

merge:                                            ; preds = %else
  %existing16 = load i64, ptr %existing, align 8, !dbg !123, !tbaa !6
  %call17 = call i64 @find_next_section_from(i64 %existing16, i64 %call5), !dbg !123
  %next_sec = alloca i64, align 8, !dbg !123
  store i64 %call17, ptr %next_sec, align 8, !dbg !123
    #dbg_declare(ptr %next_sec, !104, !DIExpression(), !124)
  %existing18 = load i64, ptr %existing, align 8, !dbg !125, !tbaa !6
  %call19 = call i64 @slice(i64 %existing18, i64 0, i64 %call17), !dbg !125
  %before = alloca i64, align 8, !dbg !125
  store i64 %call19, ptr %before, align 8, !dbg !125
    #dbg_declare(ptr %before, !105, !DIExpression(), !126)
  %existing20 = load i64, ptr %existing, align 8, !dbg !127, !tbaa !6
  %existing21 = load i64, ptr %existing, align 8, !dbg !127, !tbaa !6
  %call22 = call i64 @len(i64 %existing21), !dbg !127
  %call23 = call i64 @slice(i64 %existing20, i64 %call17, i64 %call22), !dbg !127
  %after = alloca i64, align 8, !dbg !127
  store i64 %call23, ptr %after, align 8, !dbg !127
    #dbg_declare(ptr %after, !106, !DIExpression(), !128)
  %result24 = alloca i64, align 8, !dbg !129
  store i64 %call19, ptr %result24, align 8, !dbg !129, !tbaa !6
    #dbg_declare(ptr %result24, !107, !DIExpression(), !130)
  %gt = icmp sgt i64 %call17, 0, !dbg !129
  %gt.i64 = zext i1 %gt to i64, !dbg !129
  %cond25 = trunc i64 %gt.i64 to i1, !dbg !129
  br i1 %cond25, label %then26, label %else27, !dbg !129

then26:                                           ; preds = %merge
  %existing29 = load i64, ptr %existing, align 8, !dbg !129, !tbaa !6
  %sub = sub i64 %call17, 1, !dbg !129
  %chr = call i64 @byte_at(i64 %existing29, i64 %sub), !dbg !129
  %ne = icmp ne i64 %chr, 10, !dbg !129
  %ne.i64 = zext i1 %ne to i64, !dbg !129
  %cond30 = trunc i64 %ne.i64 to i1, !dbg !129
  br i1 %cond30, label %then31, label %else32, !dbg !129

else27:                                           ; preds = %merge
  br label %merge28, !dbg !131

merge28:                                          ; preds = %else27, %merge33
  %ifval36 = phi i64 [ %ifval, %merge33 ], [ 0, %else27 ], !dbg !131
  %result37 = load i64, ptr %result24, align 8, !dbg !132, !tbaa !6
  %call38 = call i64 @scat_add(i64 %result37, i64 %call3), !dbg !132
  store i64 %call38, ptr %result24, align 8, !dbg !132, !tbaa !6
  %result39 = load i64, ptr %result24, align 8, !dbg !133, !tbaa !6
  %call40 = call i64 @scat_add(i64 %result39, i64 %call23), !dbg !133
  store i64 %call40, ptr %result24, align 8, !dbg !133, !tbaa !6
  %result41 = load i64, ptr %result24, align 8, !dbg !134, !tbaa !6
  ret i64 %result41, !dbg !134

then31:                                           ; preds = %then26
  %result34 = load i64, ptr %result24, align 8, !dbg !131, !tbaa !6
  %call35 = call i64 @scat_add(i64 %result34, i64 %call), !dbg !131
  store i64 %call35, ptr %result24, align 8, !dbg !131, !tbaa !6
  br label %merge33, !dbg !131

else32:                                           ; preds = %then26
  br label %merge33, !dbg !131

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ %call35, %then31 ], [ 0, %else32 ], !dbg !131
  br label %merge28, !dbg !131
}

declare i64 @slice(i64, i64, i64)

define i64 @mod_has_dep(i64 %0, i64 %1) !dbg !135 {
entry:
  %content = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %content, align 8, !dbg !134
  %dep_name = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %dep_name, align 8, !dbg !134
  %dep_name1 = load i64, ptr %dep_name, align 8, !dbg !144, !tbaa !6
  %call = call i64 @len(i64 %dep_name1), !dbg !144
  %nlen = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %nlen, align 8, !dbg !144
    #dbg_declare(ptr %nlen, !137, !DIExpression(), !145)
  %content2 = load i64, ptr %content, align 8, !dbg !146, !tbaa !6
  %call3 = call i64 @len(i64 %content2), !dbg !146
  %clen = alloca i64, align 8, !dbg !146
  store i64 %call3, ptr %clen, align 8, !dbg !146
    #dbg_declare(ptr %clen, !138, !DIExpression(), !147)
  %eq = icmp eq i64 %call, 0, !dbg !146
  %eq.i64 = zext i1 %eq to i64, !dbg !146
  %or.l = trunc i64 %eq.i64 to i1, !dbg !146
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !146

or.rhs:                                           ; preds = %entry
  %eq4 = icmp eq i64 %call3, 0, !dbg !146
  %eq.i645 = zext i1 %eq4 to i64, !dbg !146
  br label %or.merge, !dbg !146

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i645, %or.rhs ], !dbg !146
  %cond = trunc i64 %or to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !148

else:                                             ; preds = %or.merge
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call, %call3, !dbg !148
  %gt.i64 = zext i1 %gt to i64, !dbg !148
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !148
  br i1 %cond6, label %then7, label %else8, !dbg !148

then7:                                            ; preds = %merge
  ret i64 0, !dbg !149

else8:                                            ; preds = %merge
  br label %merge9, !dbg !149

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !150
  store i64 0, ptr %i, align 8, !dbg !150, !tbaa !6
    #dbg_declare(ptr %i, !139, !DIExpression(), !151)
  br label %while.cond, !dbg !152

while.cond:                                       ; preds = %merge33, %merge9
  %i10 = load i64, ptr %i, align 8, !dbg !152, !tbaa !6
  %sub = sub i64 %call3, %call, !dbg !152
  %le = icmp sle i64 %i10, %sub, !dbg !152
  %le.i64 = zext i1 %le to i64, !dbg !152
  %cond11 = trunc i64 %le.i64 to i1, !dbg !152
  br i1 %cond11, label %while.body, label %while.end, !dbg !152

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !153
  store i64 1, ptr %matched, align 8, !dbg !153, !tbaa !6
    #dbg_declare(ptr %matched, !140, !DIExpression(), !154)
  %j = alloca i64, align 8, !dbg !155
  store i64 0, ptr %j, align 8, !dbg !155, !tbaa !6
    #dbg_declare(ptr %j, !141, !DIExpression(), !156)
  br label %while.cond12, !dbg !157

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !158

while.cond12:                                     ; preds = %merge26, %while.body
  %j15 = load i64, ptr %j, align 8, !dbg !157, !tbaa !6
  %lt = icmp slt i64 %j15, %call, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond16, label %while.body13, label %while.end14, !dbg !157

while.body13:                                     ; preds = %while.cond12
  %content17 = load i64, ptr %content, align 8, !dbg !157, !tbaa !6
  %i18 = load i64, ptr %i, align 8, !dbg !157, !tbaa !6
  %j19 = load i64, ptr %j, align 8, !dbg !157, !tbaa !6
  %add = add i64 %i18, %j19, !dbg !157
  %chr = call i64 @byte_at(i64 %content17, i64 %add), !dbg !157
  %dep_name20 = load i64, ptr %dep_name, align 8, !dbg !157, !tbaa !6
  %j21 = load i64, ptr %j, align 8, !dbg !157, !tbaa !6
  %chr22 = call i64 @byte_at(i64 %dep_name20, i64 %j21), !dbg !157
  %ne = icmp ne i64 %chr, %chr22, !dbg !157
  %ne.i64 = zext i1 %ne to i64, !dbg !157
  %cond23 = trunc i64 %ne.i64 to i1, !dbg !157
  br i1 %cond23, label %then24, label %else25, !dbg !157

while.end14:                                      ; preds = %while.cond12
  %matched29 = load i64, ptr %matched, align 8, !dbg !159, !tbaa !6
  %cond30 = trunc i64 %matched29 to i1, !dbg !159
  br i1 %cond30, label %then31, label %else32, !dbg !159

then24:                                           ; preds = %while.body13
  store i64 0, ptr %matched, align 8, !dbg !160, !tbaa !6
  store i64 %call, ptr %j, align 8, !dbg !161, !tbaa !6
  br label %merge26, !dbg !161

else25:                                           ; preds = %while.body13
  %j27 = load i64, ptr %j, align 8, !dbg !159, !tbaa !6
  %add28 = add i64 %j27, 1, !dbg !159
  store i64 %add28, ptr %j, align 8, !dbg !159, !tbaa !6
  br label %merge26, !dbg !159

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ %call, %then24 ], [ %add28, %else25 ], !dbg !159
  br label %while.cond12, !dbg !159

then31:                                           ; preds = %while.end14
  %i34 = load i64, ptr %i, align 8, !dbg !162, !tbaa !6
  %add35 = add i64 %i34, %call, !dbg !162
  %end_pos = alloca i64, align 8, !dbg !162
  store i64 %add35, ptr %end_pos, align 8, !dbg !162
    #dbg_declare(ptr %end_pos, !142, !DIExpression(), !163)
  %eq36 = icmp eq i64 %add35, %call3, !dbg !162
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !162
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !162
  br i1 %cond38, label %then39, label %else40, !dbg !162

else32:                                           ; preds = %while.end14
  br label %merge33, !dbg !164

merge33:                                          ; preds = %else32, %merge61
  %ifval62 = phi i64 [ 0, %merge61 ], [ 0, %else32 ], !dbg !164
  %i63 = load i64, ptr %i, align 8, !dbg !165, !tbaa !6
  %add64 = add i64 %i63, 1, !dbg !165
  store i64 %add64, ptr %i, align 8, !dbg !165, !tbaa !6
  br label %while.cond, !dbg !165

then39:                                           ; preds = %then31
  ret i64 1, !dbg !166

else40:                                           ; preds = %then31
  br label %merge41, !dbg !166

merge41:                                          ; preds = %else40
  %content42 = load i64, ptr %content, align 8, !dbg !167, !tbaa !6
  %chr43 = call i64 @byte_at(i64 %content42, i64 %add35), !dbg !167
  %next_ch = alloca i64, align 8, !dbg !167
  store i64 %chr43, ptr %next_ch, align 8, !dbg !167
    #dbg_declare(ptr %next_ch, !143, !DIExpression(), !168)
  %eq44 = icmp eq i64 %chr43, 32, !dbg !167
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !167
  %or.l46 = trunc i64 %eq.i6445 to i1, !dbg !167
  br i1 %or.l46, label %or.merge48, label %or.rhs47, !dbg !167

or.rhs47:                                         ; preds = %merge41
  %eq49 = icmp eq i64 %chr43, 61, !dbg !167
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !167
  br label %or.merge48, !dbg !167

or.merge48:                                       ; preds = %or.rhs47, %merge41
  %or51 = phi i64 [ 1, %merge41 ], [ %eq.i6450, %or.rhs47 ], !dbg !167
  %or.l52 = trunc i64 %or51 to i1, !dbg !167
  br i1 %or.l52, label %or.merge54, label %or.rhs53, !dbg !167

or.rhs53:                                         ; preds = %or.merge48
  %eq55 = icmp eq i64 %chr43, 10, !dbg !167
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !167
  br label %or.merge54, !dbg !167

or.merge54:                                       ; preds = %or.rhs53, %or.merge48
  %or57 = phi i64 [ 1, %or.merge48 ], [ %eq.i6456, %or.rhs53 ], !dbg !167
  %cond58 = trunc i64 %or57 to i1, !dbg !167
  br i1 %cond58, label %then59, label %else60, !dbg !167

then59:                                           ; preds = %or.merge54
  ret i64 1, !dbg !164

else60:                                           ; preds = %or.merge54
  br label %merge61, !dbg !164

merge61:                                          ; preds = %else60
  br label %merge33, !dbg !164
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_add.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat_add", linkageName: "scat_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 12, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "find_section_end", linkageName: "find_section_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17, !18}
!12 = !DILocalVariable(name: "clen", scope: !10, file: !1, line: 19, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "slen", scope: !10, file: !1, line: 20, type: !13)
!15 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 24, type: !13)
!16 = !DILocalVariable(name: "matched", scope: !10, file: !1, line: 27, type: !13)
!17 = !DILocalVariable(name: "j", scope: !10, file: !1, line: 28, type: !13)
!18 = !DILocalVariable(name: "pos", scope: !10, file: !1, line: 39, type: !13)
!19 = !DILocation(line: 19, column: 5, scope: !10)
!20 = !DILocation(line: 19, scope: !10)
!21 = !DILocation(line: 20, column: 5, scope: !10)
!22 = !DILocation(line: 20, scope: !10)
!23 = !DILocation(line: 21, column: 33, scope: !10)
!24 = !DILocation(line: 22, column: 22, scope: !10)
!25 = !DILocation(line: 24, column: 5, scope: !10)
!26 = !DILocation(line: 24, scope: !10)
!27 = !DILocation(line: 25, column: 5, scope: !10)
!28 = !DILocation(line: 27, column: 9, scope: !10)
!29 = !DILocation(line: 27, scope: !10)
!30 = !DILocation(line: 28, column: 9, scope: !10)
!31 = !DILocation(line: 28, scope: !10)
!32 = !DILocation(line: 29, column: 9, scope: !10)
!33 = !DILocation(line: 51, column: 5, scope: !10)
!34 = !DILocation(line: 34, column: 19, scope: !10)
!35 = !DILocation(line: 31, column: 25, scope: !10)
!36 = !DILocation(line: 32, column: 19, scope: !10)
!37 = !DILocation(line: 39, column: 13, scope: !10)
!38 = !DILocation(line: 39, scope: !10)
!39 = !DILocation(line: 40, column: 13, scope: !10)
!40 = !DILocation(line: 47, column: 13, scope: !10)
!41 = !DILocation(line: 49, column: 11, scope: !10)
!42 = !DILocation(line: 42, column: 21, scope: !10)
!43 = !DILocation(line: 44, column: 21, scope: !10)
!44 = distinct !DISubprogram(name: "find_next_section", linkageName: "find_next_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47}
!46 = !DILocalVariable(name: "clen", scope: !44, file: !1, line: 57, type: !13)
!47 = !DILocalVariable(name: "i", scope: !44, file: !1, line: 58, type: !13)
!48 = !DILocation(line: 57, column: 5, scope: !44)
!49 = !DILocation(line: 57, scope: !44)
!50 = !DILocation(line: 58, column: 5, scope: !44)
!51 = !DILocation(line: 58, scope: !44)
!52 = !DILocation(line: 60, column: 5, scope: !44)
!53 = !DILocation(line: 88, column: 5, scope: !44)
!54 = !DILocation(line: 61, column: 31, scope: !44)
!55 = !DILocation(line: 63, column: 9, scope: !44)
!56 = !DILocation(line: 84, column: 19, scope: !44)
!57 = !DILocation(line: 65, column: 19, scope: !44)
!58 = !DILocation(line: 68, column: 43, scope: !44)
!59 = !DILocation(line: 75, column: 51, scope: !44)
!60 = !DILocation(line: 82, column: 19, scope: !44)
!61 = !DILocation(line: 73, column: 27, scope: !44)
!62 = distinct !DISubprogram(name: "find_next_section_from", linkageName: "find_next_section_from", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66}
!64 = !DILocalVariable(name: "clen", scope: !62, file: !1, line: 93, type: !13)
!65 = !DILocalVariable(name: "line_start", scope: !62, file: !1, line: 94, type: !13)
!66 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 95, type: !13)
!67 = !DILocation(line: 93, column: 5, scope: !62)
!68 = !DILocation(line: 93, scope: !62)
!69 = !DILocation(line: 94, column: 5, scope: !62)
!70 = !DILocation(line: 94, scope: !62)
!71 = !DILocation(line: 95, column: 5, scope: !62)
!72 = !DILocation(line: 95, scope: !62)
!73 = !DILocation(line: 96, column: 5, scope: !62)
!74 = !DILocation(line: 107, column: 5, scope: !62)
!75 = !DILocation(line: 98, column: 24, scope: !62)
!76 = !DILocation(line: 104, column: 15, scope: !62)
!77 = !DILocation(line: 100, column: 48, scope: !62)
!78 = !DILocation(line: 102, column: 15, scope: !62)
!79 = distinct !DISubprogram(name: "build_dep_line", linkageName: "build_dep_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83}
!81 = !DILocalVariable(name: "nl", scope: !79, file: !1, line: 112, type: !13)
!82 = !DILocalVariable(name: "dq", scope: !79, file: !1, line: 113, type: !13)
!83 = !DILocalVariable(name: "line", scope: !79, file: !1, line: 114, type: !13)
!84 = !DILocation(line: 112, column: 5, scope: !79)
!85 = !DILocation(line: 112, scope: !79)
!86 = !DILocation(line: 113, column: 5, scope: !79)
!87 = !DILocation(line: 113, scope: !79)
!88 = !DILocation(line: 114, column: 5, scope: !79)
!89 = !DILocation(line: 114, scope: !79)
!90 = !DILocation(line: 115, column: 10, scope: !79)
!91 = !DILocation(line: 116, column: 10, scope: !79)
!92 = !DILocation(line: 118, column: 14, scope: !79)
!93 = !DILocation(line: 120, column: 14, scope: !79)
!94 = !DILocation(line: 122, column: 10, scope: !79)
!95 = !DILocation(line: 123, column: 10, scope: !79)
!96 = !DILocation(line: 124, column: 5, scope: !79)
!97 = distinct !DISubprogram(name: "mod_add", linkageName: "mod_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103, !104, !105, !106, !107}
!99 = !DILocalVariable(name: "nl", scope: !97, file: !1, line: 131, type: !13)
!100 = !DILocalVariable(name: "dep_line", scope: !97, file: !1, line: 132, type: !13)
!101 = !DILocalVariable(name: "deps_header", scope: !97, file: !1, line: 135, type: !13)
!102 = !DILocalVariable(name: "deps_pos", scope: !97, file: !1, line: 136, type: !13)
!103 = !DILocalVariable(name: "result", scope: !97, file: !1, line: 140, type: !13)
!104 = !DILocalVariable(name: "next_sec", scope: !97, file: !1, line: 149, type: !13)
!105 = !DILocalVariable(name: "before", scope: !97, file: !1, line: 152, type: !13)
!106 = !DILocalVariable(name: "after", scope: !97, file: !1, line: 153, type: !13)
!107 = !DILocalVariable(name: "result", scope: !97, file: !1, line: 155, type: !13)
!108 = !DILocation(line: 131, column: 5, scope: !97)
!109 = !DILocation(line: 131, scope: !97)
!110 = !DILocation(line: 132, column: 5, scope: !97)
!111 = !DILocation(line: 132, scope: !97)
!112 = !DILocation(line: 135, column: 5, scope: !97)
!113 = !DILocation(line: 135, scope: !97)
!114 = !DILocation(line: 136, column: 5, scope: !97)
!115 = !DILocation(line: 136, scope: !97)
!116 = !DILocation(line: 140, column: 9, scope: !97)
!117 = !DILocation(line: 140, scope: !97)
!118 = !DILocation(line: 141, column: 16, scope: !97)
!119 = !DILocation(line: 142, column: 16, scope: !97)
!120 = !DILocation(line: 143, column: 16, scope: !97)
!121 = !DILocation(line: 144, column: 16, scope: !97)
!122 = !DILocation(line: 145, column: 9, scope: !97)
!123 = !DILocation(line: 149, column: 5, scope: !97)
!124 = !DILocation(line: 149, scope: !97)
!125 = !DILocation(line: 152, column: 5, scope: !97)
!126 = !DILocation(line: 152, scope: !97)
!127 = !DILocation(line: 153, column: 5, scope: !97)
!128 = !DILocation(line: 153, scope: !97)
!129 = !DILocation(line: 155, column: 5, scope: !97)
!130 = !DILocation(line: 155, scope: !97)
!131 = !DILocation(line: 159, column: 20, scope: !97)
!132 = !DILocation(line: 162, column: 12, scope: !97)
!133 = !DILocation(line: 163, column: 12, scope: !97)
!134 = !DILocation(line: 164, column: 5, scope: !97)
!135 = distinct !DISubprogram(name: "mod_has_dep", linkageName: "mod_has_dep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139, !140, !141, !142, !143}
!137 = !DILocalVariable(name: "nlen", scope: !135, file: !1, line: 173, type: !13)
!138 = !DILocalVariable(name: "clen", scope: !135, file: !1, line: 174, type: !13)
!139 = !DILocalVariable(name: "i", scope: !135, file: !1, line: 177, type: !13)
!140 = !DILocalVariable(name: "matched", scope: !135, file: !1, line: 179, type: !13)
!141 = !DILocalVariable(name: "j", scope: !135, file: !1, line: 180, type: !13)
!142 = !DILocalVariable(name: "end_pos", scope: !135, file: !1, line: 190, type: !13)
!143 = !DILocalVariable(name: "next_ch", scope: !135, file: !1, line: 192, type: !13)
!144 = !DILocation(line: 173, column: 5, scope: !135)
!145 = !DILocation(line: 173, scope: !135)
!146 = !DILocation(line: 174, column: 5, scope: !135)
!147 = !DILocation(line: 174, scope: !135)
!148 = !DILocation(line: 175, column: 33, scope: !135)
!149 = !DILocation(line: 176, column: 22, scope: !135)
!150 = !DILocation(line: 177, column: 5, scope: !135)
!151 = !DILocation(line: 177, scope: !135)
!152 = !DILocation(line: 178, column: 5, scope: !135)
!153 = !DILocation(line: 179, column: 9, scope: !135)
!154 = !DILocation(line: 179, scope: !135)
!155 = !DILocation(line: 180, column: 9, scope: !135)
!156 = !DILocation(line: 180, scope: !135)
!157 = !DILocation(line: 181, column: 9, scope: !135)
!158 = !DILocation(line: 199, column: 5, scope: !135)
!159 = !DILocation(line: 186, column: 19, scope: !135)
!160 = !DILocation(line: 183, column: 25, scope: !135)
!161 = !DILocation(line: 184, column: 19, scope: !135)
!162 = !DILocation(line: 190, column: 13, scope: !135)
!163 = !DILocation(line: 190, scope: !135)
!164 = !DILocation(line: 194, column: 17, scope: !135)
!165 = !DILocation(line: 197, column: 11, scope: !135)
!166 = !DILocation(line: 191, column: 34, scope: !135)
!167 = !DILocation(line: 192, column: 13, scope: !135)
!168 = !DILocation(line: 192, scope: !135)
