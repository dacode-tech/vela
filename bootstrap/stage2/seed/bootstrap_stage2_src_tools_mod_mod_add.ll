; ModuleID = 'bootstrap/stage2/src/tools/mod/mod_add.vl'
source_filename = "bootstrap/stage2/src/tools/mod/mod_add.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"[deps]\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"[deps]\00" }>

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @fmt_newline_str()

declare i64 @__libc_strlen(ptr)

declare ptr @fmt_dquote_str()

define internal ptr @scat_add(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.i64 = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal i64 @find_section_end(ptr %0, ptr %1) !dbg !6 {
entry:
  %content = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %content, align 8, !dbg !5
  %section = alloca ptr, align 8, !dbg !5
  store ptr %1, ptr %section, align 8, !dbg !5
  %content1 = load ptr, ptr %content, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !15
  %call = call i64 @len(i64 %v.i64), !dbg !15
  %clen = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %clen, align 8, !dbg !15
    #dbg_declare(ptr %clen, !8, !DIExpression(), !16)
  %section2 = load ptr, ptr %section, align 8, !dbg !17
  %v.i643 = ptrtoint ptr %section2 to i64, !dbg !17
  %call4 = call i64 @len(i64 %v.i643), !dbg !17
  %slen = alloca i64, align 8, !dbg !17
  store i64 %call4, ptr %slen, align 8, !dbg !17
    #dbg_declare(ptr %slen, !10, !DIExpression(), !18)
  %eq = icmp eq i64 %call4, 0, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %or.l = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !17

or.rhs:                                           ; preds = %entry
  %eq5 = icmp eq i64 %call, 0, !dbg !17
  %eq.i646 = zext i1 %eq5 to i64, !dbg !17
  br label %or.merge, !dbg !17

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i646, %or.rhs ], !dbg !17
  %cond = trunc i64 %or to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %or.merge
  ret i64 -1, !dbg !19

else:                                             ; preds = %or.merge
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call4, %call, !dbg !19
  %gt.i64 = zext i1 %gt to i64, !dbg !19
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !19
  br i1 %cond7, label %then8, label %else9, !dbg !19

then8:                                            ; preds = %merge
  ret i64 -1, !dbg !20

else9:                                            ; preds = %merge
  br label %merge10, !dbg !20

merge10:                                          ; preds = %else9
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21
    #dbg_declare(ptr %i, !11, !DIExpression(), !22)
  br label %while.cond, !dbg !23

while.cond:                                       ; preds = %merge36, %merge10
  %i11 = load i64, ptr %i, align 8, !dbg !23
  %sub = sub i64 %call, %call4, !dbg !23
  %le = icmp sle i64 %i11, %sub, !dbg !23
  %le.i64 = zext i1 %le to i64, !dbg !23
  %cond12 = trunc i64 %le.i64 to i1, !dbg !23
  br i1 %cond12, label %while.body, label %while.end, !dbg !23

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !24
  store i64 1, ptr %matched, align 8, !dbg !24
    #dbg_declare(ptr %matched, !12, !DIExpression(), !25)
  %j = alloca i64, align 8, !dbg !26
  store i64 0, ptr %j, align 8, !dbg !26
    #dbg_declare(ptr %j, !13, !DIExpression(), !27)
  br label %while.cond13, !dbg !28

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !29

while.cond13:                                     ; preds = %merge29, %while.body
  %j16 = load i64, ptr %j, align 8, !dbg !28
  %lt = icmp slt i64 %j16, %call4, !dbg !28
  %lt.i64 = zext i1 %lt to i64, !dbg !28
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !28
  br i1 %cond17, label %while.body14, label %while.end15, !dbg !28

while.body14:                                     ; preds = %while.cond13
  %content18 = load ptr, ptr %content, align 8, !dbg !28
  %v.i6419 = ptrtoint ptr %content18 to i64, !dbg !28
  %i20 = load i64, ptr %i, align 8, !dbg !28
  %j21 = load i64, ptr %j, align 8, !dbg !28
  %add = add i64 %i20, %j21, !dbg !28
  %chr = call i64 @byte_at(i64 %v.i6419, i64 %add), !dbg !28
  %section22 = load ptr, ptr %section, align 8, !dbg !28
  %v.i6423 = ptrtoint ptr %section22 to i64, !dbg !28
  %j24 = load i64, ptr %j, align 8, !dbg !28
  %chr25 = call i64 @byte_at(i64 %v.i6423, i64 %j24), !dbg !28
  %ne = icmp ne i64 %chr, %chr25, !dbg !28
  %ne.i64 = zext i1 %ne to i64, !dbg !28
  %cond26 = trunc i64 %ne.i64 to i1, !dbg !28
  br i1 %cond26, label %then27, label %else28, !dbg !28

while.end15:                                      ; preds = %while.cond13
  %matched32 = load i64, ptr %matched, align 8, !dbg !30
  %cond33 = trunc i64 %matched32 to i1, !dbg !30
  br i1 %cond33, label %then34, label %else35, !dbg !30

then27:                                           ; preds = %while.body14
  store i64 0, ptr %matched, align 8, !dbg !31
  store i64 %call4, ptr %j, align 8, !dbg !32
  br label %merge29, !dbg !32

else28:                                           ; preds = %while.body14
  %j30 = load i64, ptr %j, align 8, !dbg !30
  %add31 = add i64 %j30, 1, !dbg !30
  store i64 %add31, ptr %j, align 8, !dbg !30
  br label %merge29, !dbg !30

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %call4, %then27 ], [ %add31, %else28 ], !dbg !30
  br label %while.cond13, !dbg !30

then34:                                           ; preds = %while.end15
  %pos = alloca i64, align 8, !dbg !33
  %i37 = load i64, ptr %i, align 8, !dbg !33
  %add38 = add i64 %i37, %call4, !dbg !33
  store i64 %add38, ptr %pos, align 8, !dbg !33
    #dbg_declare(ptr %pos, !14, !DIExpression(), !34)
  br label %while.cond39, !dbg !35

else35:                                           ; preds = %while.end15
  br label %merge36, !dbg !36

merge36:                                          ; preds = %else35
  %i60 = load i64, ptr %i, align 8, !dbg !37
  %add61 = add i64 %i60, 1, !dbg !37
  store i64 %add61, ptr %i, align 8, !dbg !37
  br label %while.cond, !dbg !37

while.cond39:                                     ; preds = %merge55, %then34
  %pos42 = load i64, ptr %pos, align 8, !dbg !35
  %lt43 = icmp slt i64 %pos42, %call, !dbg !35
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !35
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !35
  br i1 %cond45, label %while.body40, label %while.end41, !dbg !35

while.body40:                                     ; preds = %while.cond39
  %content46 = load ptr, ptr %content, align 8, !dbg !35
  %v.i6447 = ptrtoint ptr %content46 to i64, !dbg !35
  %pos48 = load i64, ptr %pos, align 8, !dbg !35
  %chr49 = call i64 @byte_at(i64 %v.i6447, i64 %pos48), !dbg !35
  %eq50 = icmp eq i64 %chr49, 10, !dbg !35
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !35
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !35
  br i1 %cond52, label %then53, label %else54, !dbg !35

while.end41:                                      ; preds = %while.cond39
  ret i64 %call, !dbg !36

then53:                                           ; preds = %while.body40
  %pos56 = load i64, ptr %pos, align 8, !dbg !38
  %add57 = add i64 %pos56, 1, !dbg !38
  ret i64 %add57, !dbg !38

else54:                                           ; preds = %while.body40
  br label %merge55, !dbg !38

merge55:                                          ; preds = %else54
  %pos58 = load i64, ptr %pos, align 8, !dbg !39
  %add59 = add i64 %pos58, 1, !dbg !39
  store i64 %add59, ptr %pos, align 8, !dbg !39
  br label %while.cond39, !dbg !39
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i64 @find_next_section(ptr %0, i64 %1) !dbg !40 {
entry:
  %content = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %content, align 8, !dbg !29
  %start = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %start, align 8, !dbg !29
  %content1 = load ptr, ptr %content, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !44
  %call = call i64 @len(i64 %v.i64), !dbg !44
  %clen = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %clen, align 8, !dbg !44
    #dbg_declare(ptr %clen, !42, !DIExpression(), !45)
  %i = alloca i64, align 8, !dbg !46
  %start2 = load i64, ptr %start, align 8, !dbg !46
  store i64 %start2, ptr %i, align 8, !dbg !46
    #dbg_declare(ptr %i, !43, !DIExpression(), !47)
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %while.end11, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !48
  %lt = icmp slt i64 %i3, %call, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond, label %while.body, label %while.end, !dbg !48

while.body:                                       ; preds = %while.cond
  %content4 = load ptr, ptr %content, align 8, !dbg !48
  %v.i645 = ptrtoint ptr %content4 to i64, !dbg !48
  %i6 = load i64, ptr %i, align 8, !dbg !48
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !48
  %eq = icmp eq i64 %chr, 91, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond7, label %then, label %else, !dbg !48

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !49

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !50
  ret i64 %i8, !dbg !50

else:                                             ; preds = %while.body
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  br label %while.cond9, !dbg !51

while.cond9:                                      ; preds = %merge25, %merge
  %i12 = load i64, ptr %i, align 8, !dbg !51
  %lt13 = icmp slt i64 %i12, %call, !dbg !51
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !51
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !51
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !51

while.body10:                                     ; preds = %while.cond9
  %content16 = load ptr, ptr %content, align 8, !dbg !51
  %v.i6417 = ptrtoint ptr %content16 to i64, !dbg !51
  %i18 = load i64, ptr %i, align 8, !dbg !51
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %i18), !dbg !51
  %eq20 = icmp eq i64 %chr19, 10, !dbg !51
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !51
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !51
  br i1 %cond22, label %then23, label %else24, !dbg !51

while.end11:                                      ; preds = %while.cond9
  br label %while.cond, !dbg !52

then23:                                           ; preds = %while.body10
  %i26 = load i64, ptr %i, align 8, !dbg !53
  %add = add i64 %i26, 1, !dbg !53
  store i64 %add, ptr %i, align 8, !dbg !53
  %i27 = load i64, ptr %i, align 8, !dbg !53
  %lt28 = icmp slt i64 %i27, %call, !dbg !53
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !53
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !53
  br i1 %cond30, label %then31, label %else32, !dbg !53

else24:                                           ; preds = %while.body10
  %i86 = load i64, ptr %i, align 8, !dbg !52
  %add87 = add i64 %i86, 1, !dbg !52
  store i64 %add87, ptr %i, align 8, !dbg !52
  br label %merge25, !dbg !52

merge25:                                          ; preds = %else24, %merge51
  %ifval88 = phi i64 [ %i85, %merge51 ], [ %add87, %else24 ], !dbg !52
  br label %while.cond9, !dbg !52

then31:                                           ; preds = %then23
  %content34 = load ptr, ptr %content, align 8, !dbg !53
  %v.i6435 = ptrtoint ptr %content34 to i64, !dbg !53
  %i36 = load i64, ptr %i, align 8, !dbg !53
  %chr37 = call i64 @byte_at(i64 %v.i6435, i64 %i36), !dbg !53
  %eq38 = icmp eq i64 %chr37, 91, !dbg !53
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !53
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !53
  br i1 %cond40, label %then41, label %else42, !dbg !53

else32:                                           ; preds = %then23
  br label %merge33, !dbg !54

merge33:                                          ; preds = %else32, %merge43
  %ifval = phi i64 [ 0, %merge43 ], [ 0, %else32 ], !dbg !54
  %i45 = load i64, ptr %i, align 8, !dbg !54
  %lt46 = icmp slt i64 %i45, %call, !dbg !54
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !54
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !54
  br i1 %cond48, label %then49, label %else50, !dbg !54

then41:                                           ; preds = %then31
  %i44 = load i64, ptr %i, align 8, !dbg !54
  ret i64 %i44, !dbg !54

else42:                                           ; preds = %then31
  br label %merge43, !dbg !54

merge43:                                          ; preds = %else42
  br label %merge33, !dbg !54

then49:                                           ; preds = %merge33
  %content52 = load ptr, ptr %content, align 8, !dbg !54
  %v.i6453 = ptrtoint ptr %content52 to i64, !dbg !54
  %i54 = load i64, ptr %i, align 8, !dbg !54
  %chr55 = call i64 @byte_at(i64 %v.i6453, i64 %i54), !dbg !54
  %eq56 = icmp eq i64 %chr55, 10, !dbg !54
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !54
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !54
  br i1 %cond58, label %then59, label %else60, !dbg !54

else50:                                           ; preds = %merge33
  br label %merge51, !dbg !55

merge51:                                          ; preds = %else50, %merge61
  %ifval84 = phi i64 [ %ifval83, %merge61 ], [ 0, %else50 ], !dbg !55
  %i85 = load i64, ptr %i, align 8, !dbg !56
  store i64 %i85, ptr %i, align 8, !dbg !56
  br label %merge25, !dbg !56

then59:                                           ; preds = %then49
  %i62 = load i64, ptr %i, align 8, !dbg !57
  %add63 = add i64 %i62, 1, !dbg !57
  store i64 %add63, ptr %i, align 8, !dbg !57
  %i64 = load i64, ptr %i, align 8, !dbg !57
  %lt65 = icmp slt i64 %i64, %call, !dbg !57
  %lt.i6466 = zext i1 %lt65 to i64, !dbg !57
  %cond67 = trunc i64 %lt.i6466 to i1, !dbg !57
  br i1 %cond67, label %then68, label %else69, !dbg !57

else60:                                           ; preds = %then49
  br label %merge61, !dbg !55

merge61:                                          ; preds = %else60, %merge70
  %ifval83 = phi i64 [ %ifval82, %merge70 ], [ 0, %else60 ], !dbg !55
  br label %merge51, !dbg !55

then68:                                           ; preds = %then59
  %content71 = load ptr, ptr %content, align 8, !dbg !57
  %v.i6472 = ptrtoint ptr %content71 to i64, !dbg !57
  %i73 = load i64, ptr %i, align 8, !dbg !57
  %chr74 = call i64 @byte_at(i64 %v.i6472, i64 %i73), !dbg !57
  %eq75 = icmp eq i64 %chr74, 91, !dbg !57
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !57
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !57
  br i1 %cond77, label %then78, label %else79, !dbg !57

else69:                                           ; preds = %then59
  br label %merge70, !dbg !55

merge70:                                          ; preds = %else69, %merge80
  %ifval82 = phi i64 [ 0, %merge80 ], [ 0, %else69 ], !dbg !55
  br label %merge61, !dbg !55

then78:                                           ; preds = %then68
  %i81 = load i64, ptr %i, align 8, !dbg !55
  ret i64 %i81, !dbg !55

else79:                                           ; preds = %then68
  br label %merge80, !dbg !55

merge80:                                          ; preds = %else79
  br label %merge70, !dbg !55
}

define internal i64 @find_next_section_from(ptr %0, i64 %1) !dbg !58 {
entry:
  %content = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %content, align 8, !dbg !49
  %start = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %start, align 8, !dbg !49
  %content1 = load ptr, ptr %content, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !63
  %call = call i64 @len(i64 %v.i64), !dbg !63
  %clen = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %clen, align 8, !dbg !63
    #dbg_declare(ptr %clen, !60, !DIExpression(), !64)
  %line_start = alloca i64, align 8, !dbg !65
  %start2 = load i64, ptr %start, align 8, !dbg !65
  store i64 %start2, ptr %line_start, align 8, !dbg !65
    #dbg_declare(ptr %line_start, !61, !DIExpression(), !66)
  %i = alloca i64, align 8, !dbg !67
  %start3 = load i64, ptr %start, align 8, !dbg !67
  store i64 %start3, ptr %i, align 8, !dbg !67
    #dbg_declare(ptr %i, !62, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !69
  %lt = icmp slt i64 %i4, %call, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %content5 = load ptr, ptr %content, align 8, !dbg !69
  %v.i646 = ptrtoint ptr %content5 to i64, !dbg !69
  %i7 = load i64, ptr %i, align 8, !dbg !69
  %chr = call i64 @byte_at(i64 %v.i646, i64 %i7), !dbg !69
  %eq = icmp eq i64 %chr, 10, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond8, label %then, label %else, !dbg !69

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !70

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !71
  %add = add i64 %i9, 1, !dbg !71
  store i64 %add, ptr %line_start, align 8, !dbg !71
  %line_start10 = load i64, ptr %line_start, align 8, !dbg !71
  %lt11 = icmp slt i64 %line_start10, %call, !dbg !71
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !71
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !71
  br i1 %cond13, label %then14, label %else15, !dbg !71

else:                                             ; preds = %while.body
  %i30 = load i64, ptr %i, align 8, !dbg !72
  %add31 = add i64 %i30, 1, !dbg !72
  store i64 %add31, ptr %i, align 8, !dbg !72
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %merge16
  %ifval32 = phi i64 [ %add29, %merge16 ], [ %add31, %else ], !dbg !72
  br label %while.cond, !dbg !72

then14:                                           ; preds = %then
  %content17 = load ptr, ptr %content, align 8, !dbg !71
  %v.i6418 = ptrtoint ptr %content17 to i64, !dbg !71
  %line_start19 = load i64, ptr %line_start, align 8, !dbg !71
  %chr20 = call i64 @byte_at(i64 %v.i6418, i64 %line_start19), !dbg !71
  %eq21 = icmp eq i64 %chr20, 91, !dbg !71
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !71
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !71
  br i1 %cond23, label %then24, label %else25, !dbg !71

else15:                                           ; preds = %then
  br label %merge16, !dbg !73

merge16:                                          ; preds = %else15, %merge26
  %ifval = phi i64 [ 0, %merge26 ], [ 0, %else15 ], !dbg !73
  %i28 = load i64, ptr %i, align 8, !dbg !74
  %add29 = add i64 %i28, 1, !dbg !74
  store i64 %add29, ptr %i, align 8, !dbg !74
  br label %merge, !dbg !74

then24:                                           ; preds = %then14
  %line_start27 = load i64, ptr %line_start, align 8, !dbg !73
  ret i64 %line_start27, !dbg !73

else25:                                           ; preds = %then14
  br label %merge26, !dbg !73

merge26:                                          ; preds = %else25
  br label %merge16, !dbg !73
}

define internal ptr @build_dep_line(ptr %0, ptr %1) !dbg !75 {
entry:
  %dep_name = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %dep_name, align 8, !dbg !70
  %dep_version = alloca ptr, align 8, !dbg !70
  store ptr %1, ptr %dep_version, align 8, !dbg !70
  %call = call ptr @fmt_newline_str(), !dbg !80
  %r.i64 = ptrtoint ptr %call to i64, !dbg !80
  %nl = alloca i64, align 8, !dbg !80
  store i64 %r.i64, ptr %nl, align 8, !dbg !80
    #dbg_declare(ptr %nl, !77, !DIExpression(), !81)
  %call1 = call ptr @fmt_dquote_str(), !dbg !82
  %r.i642 = ptrtoint ptr %call1 to i64, !dbg !82
  %dq = alloca i64, align 8, !dbg !82
  store i64 %r.i642, ptr %dq, align 8, !dbg !82
    #dbg_declare(ptr %dq, !78, !DIExpression(), !83)
  %line = alloca ptr, align 8, !dbg !84
  %dep_name3 = load ptr, ptr %dep_name, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %dep_name3 to i64, !dbg !84
  store i64 %v.i64, ptr %line, align 8, !dbg !84
    #dbg_declare(ptr %line, !79, !DIExpression(), !85)
  %line4 = load ptr, ptr %line, align 8, !dbg !86
  %v.i645 = ptrtoint ptr %line4 to i64, !dbg !86
  %a.ptr = inttoptr i64 %v.i645 to ptr, !dbg !86
  %call6 = call ptr @scat_add(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !86
  %r.i647 = ptrtoint ptr %call6 to i64, !dbg !86
  store i64 %r.i647, ptr %line, align 8, !dbg !86
  %line8 = load ptr, ptr %line, align 8, !dbg !87
  %v.i649 = ptrtoint ptr %line8 to i64, !dbg !87
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !87
  %a.ptr11 = inttoptr i64 %r.i642 to ptr, !dbg !87
  %call12 = call ptr @scat_add(ptr %a.ptr10, ptr %a.ptr11), !dbg !87
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !87
  store i64 %r.i6413, ptr %line, align 8, !dbg !87
  %dep_version14 = load ptr, ptr %dep_version, align 8, !dbg !87
  %v.i6415 = ptrtoint ptr %dep_version14 to i64, !dbg !87
  %streq = call i64 @str_eq(i64 %v.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !87
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !87
  %strne = zext i1 %strne.cmp to i64, !dbg !87
  %cond = trunc i64 %strne to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  %line16 = load ptr, ptr %line, align 8, !dbg !88
  %v.i6417 = ptrtoint ptr %line16 to i64, !dbg !88
  %dep_version18 = load ptr, ptr %dep_version, align 8, !dbg !88
  %v.i6419 = ptrtoint ptr %dep_version18 to i64, !dbg !88
  %a.ptr20 = inttoptr i64 %v.i6417 to ptr, !dbg !88
  %a.ptr21 = inttoptr i64 %v.i6419 to ptr, !dbg !88
  %call22 = call ptr @scat_add(ptr %a.ptr20, ptr %a.ptr21), !dbg !88
  %r.i6423 = ptrtoint ptr %call22 to i64, !dbg !88
  store i64 %r.i6423, ptr %line, align 8, !dbg !88
  br label %merge, !dbg !88

else:                                             ; preds = %entry
  %line24 = load ptr, ptr %line, align 8, !dbg !89
  %v.i6425 = ptrtoint ptr %line24 to i64, !dbg !89
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !89
  %call27 = call ptr @scat_add(ptr %a.ptr26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !89
  %r.i6428 = ptrtoint ptr %call27 to i64, !dbg !89
  store i64 %r.i6428, ptr %line, align 8, !dbg !89
  br label %merge, !dbg !89

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i6423, %then ], [ %r.i6428, %else ], !dbg !89
  %line29 = load ptr, ptr %line, align 8, !dbg !90
  %v.i6430 = ptrtoint ptr %line29 to i64, !dbg !90
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !90
  %a.ptr32 = inttoptr i64 %r.i642 to ptr, !dbg !90
  %call33 = call ptr @scat_add(ptr %a.ptr31, ptr %a.ptr32), !dbg !90
  %r.i6434 = ptrtoint ptr %call33 to i64, !dbg !90
  store i64 %r.i6434, ptr %line, align 8, !dbg !90
  %line35 = load ptr, ptr %line, align 8, !dbg !91
  %v.i6436 = ptrtoint ptr %line35 to i64, !dbg !91
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !91
  %a.ptr38 = inttoptr i64 %r.i64 to ptr, !dbg !91
  %call39 = call ptr @scat_add(ptr %a.ptr37, ptr %a.ptr38), !dbg !91
  %r.i6440 = ptrtoint ptr %call39 to i64, !dbg !91
  store i64 %r.i6440, ptr %line, align 8, !dbg !91
  %line41 = load ptr, ptr %line, align 8, !dbg !92
  %v.i6442 = ptrtoint ptr %line41 to i64, !dbg !92
  %ret.ptr = inttoptr i64 %v.i6442 to ptr, !dbg !92
  ret ptr %ret.ptr, !dbg !92
}

declare i64 @str_eq(ptr, ptr)

define ptr @mod_add(ptr %0, ptr %1, ptr %2) !dbg !93 {
entry:
  %existing = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %existing, align 8, !dbg !92
  %dep_name = alloca ptr, align 8, !dbg !92
  store ptr %1, ptr %dep_name, align 8, !dbg !92
  %dep_version = alloca ptr, align 8, !dbg !92
  store ptr %2, ptr %dep_version, align 8, !dbg !92
  %call = call ptr @fmt_newline_str(), !dbg !104
  %r.i64 = ptrtoint ptr %call to i64, !dbg !104
  %nl = alloca i64, align 8, !dbg !104
  store i64 %r.i64, ptr %nl, align 8, !dbg !104
    #dbg_declare(ptr %nl, !95, !DIExpression(), !105)
  %dep_name1 = load ptr, ptr %dep_name, align 8, !dbg !106
  %v.i64 = ptrtoint ptr %dep_name1 to i64, !dbg !106
  %dep_version2 = load ptr, ptr %dep_version, align 8, !dbg !106
  %v.i643 = ptrtoint ptr %dep_version2 to i64, !dbg !106
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !106
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !106
  %call5 = call ptr @build_dep_line(ptr %a.ptr, ptr %a.ptr4), !dbg !106
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !106
  %dep_line = alloca i64, align 8, !dbg !106
  store i64 %r.i646, ptr %dep_line, align 8, !dbg !106
    #dbg_declare(ptr %dep_line, !96, !DIExpression(), !107)
  %deps_header = alloca i64, align 8, !dbg !108
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %deps_header, align 8, !dbg !108
    #dbg_declare(ptr %deps_header, !97, !DIExpression(), !109)
  %existing7 = load ptr, ptr %existing, align 8, !dbg !110
  %v.i648 = ptrtoint ptr %existing7 to i64, !dbg !110
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !110
  %call10 = call i64 @find_section_end(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !110
  %deps_pos = alloca i64, align 8, !dbg !110
  store i64 %call10, ptr %deps_pos, align 8, !dbg !110
    #dbg_declare(ptr %deps_pos, !98, !DIExpression(), !111)
  %lt = icmp slt i64 %call10, 0, !dbg !110
  %lt.i64 = zext i1 %lt to i64, !dbg !110
  %cond = trunc i64 %lt.i64 to i1, !dbg !110
  br i1 %cond, label %then, label %else, !dbg !110

then:                                             ; preds = %entry
  %result = alloca ptr, align 8, !dbg !112
  %existing11 = load ptr, ptr %existing, align 8, !dbg !112
  %v.i6412 = ptrtoint ptr %existing11 to i64, !dbg !112
  store i64 %v.i6412, ptr %result, align 8, !dbg !112
    #dbg_declare(ptr %result, !99, !DIExpression(), !113)
  %result13 = load ptr, ptr %result, align 8, !dbg !114
  %v.i6414 = ptrtoint ptr %result13 to i64, !dbg !114
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !114
  %a.ptr16 = inttoptr i64 %r.i64 to ptr, !dbg !114
  %call17 = call ptr @scat_add(ptr %a.ptr15, ptr %a.ptr16), !dbg !114
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !114
  store i64 %r.i6418, ptr %result, align 8, !dbg !114
  %result19 = load ptr, ptr %result, align 8, !dbg !115
  %v.i6420 = ptrtoint ptr %result19 to i64, !dbg !115
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !115
  %call22 = call ptr @scat_add(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !115
  %r.i6423 = ptrtoint ptr %call22 to i64, !dbg !115
  store i64 %r.i6423, ptr %result, align 8, !dbg !115
  %result24 = load ptr, ptr %result, align 8, !dbg !116
  %v.i6425 = ptrtoint ptr %result24 to i64, !dbg !116
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !116
  %a.ptr27 = inttoptr i64 %r.i64 to ptr, !dbg !116
  %call28 = call ptr @scat_add(ptr %a.ptr26, ptr %a.ptr27), !dbg !116
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !116
  store i64 %r.i6429, ptr %result, align 8, !dbg !116
  %result30 = load ptr, ptr %result, align 8, !dbg !117
  %v.i6431 = ptrtoint ptr %result30 to i64, !dbg !117
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !117
  %a.ptr33 = inttoptr i64 %r.i646 to ptr, !dbg !117
  %call34 = call ptr @scat_add(ptr %a.ptr32, ptr %a.ptr33), !dbg !117
  %r.i6435 = ptrtoint ptr %call34 to i64, !dbg !117
  store i64 %r.i6435, ptr %result, align 8, !dbg !117
  %result36 = load ptr, ptr %result, align 8, !dbg !118
  %v.i6437 = ptrtoint ptr %result36 to i64, !dbg !118
  %ret.ptr = inttoptr i64 %v.i6437 to ptr, !dbg !118
  ret ptr %ret.ptr, !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !118

merge:                                            ; preds = %else
  %existing38 = load ptr, ptr %existing, align 8, !dbg !119
  %v.i6439 = ptrtoint ptr %existing38 to i64, !dbg !119
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !119
  %call41 = call i64 @find_next_section_from(ptr %a.ptr40, i64 %call10), !dbg !119
  %next_sec = alloca i64, align 8, !dbg !119
  store i64 %call41, ptr %next_sec, align 8, !dbg !119
    #dbg_declare(ptr %next_sec, !100, !DIExpression(), !120)
  %existing42 = load ptr, ptr %existing, align 8, !dbg !121
  %v.i6443 = ptrtoint ptr %existing42 to i64, !dbg !121
  %call44 = call ptr @slice(i64 %v.i6443, i64 0, i64 %call41), !dbg !121
  %r.i6445 = ptrtoint ptr %call44 to i64, !dbg !121
  %before = alloca i64, align 8, !dbg !121
  store i64 %r.i6445, ptr %before, align 8, !dbg !121
    #dbg_declare(ptr %before, !101, !DIExpression(), !122)
  %existing46 = load ptr, ptr %existing, align 8, !dbg !123
  %v.i6447 = ptrtoint ptr %existing46 to i64, !dbg !123
  %existing48 = load ptr, ptr %existing, align 8, !dbg !123
  %v.i6449 = ptrtoint ptr %existing48 to i64, !dbg !123
  %call50 = call i64 @len(i64 %v.i6449), !dbg !123
  %call51 = call ptr @slice(i64 %v.i6447, i64 %call41, i64 %call50), !dbg !123
  %r.i6452 = ptrtoint ptr %call51 to i64, !dbg !123
  %after = alloca i64, align 8, !dbg !123
  store i64 %r.i6452, ptr %after, align 8, !dbg !123
    #dbg_declare(ptr %after, !102, !DIExpression(), !124)
  %result53 = alloca ptr, align 8, !dbg !125
  store i64 %r.i6445, ptr %result53, align 8, !dbg !125
    #dbg_declare(ptr %result53, !103, !DIExpression(), !126)
  %gt = icmp sgt i64 %call41, 0, !dbg !125
  %gt.i64 = zext i1 %gt to i64, !dbg !125
  %cond54 = trunc i64 %gt.i64 to i1, !dbg !125
  br i1 %cond54, label %then55, label %else56, !dbg !125

then55:                                           ; preds = %merge
  %existing58 = load ptr, ptr %existing, align 8, !dbg !125
  %v.i6459 = ptrtoint ptr %existing58 to i64, !dbg !125
  %sub = sub i64 %call41, 1, !dbg !125
  %chr = call i64 @byte_at(i64 %v.i6459, i64 %sub), !dbg !125
  %ne = icmp ne i64 %chr, 10, !dbg !125
  %ne.i64 = zext i1 %ne to i64, !dbg !125
  %cond60 = trunc i64 %ne.i64 to i1, !dbg !125
  br i1 %cond60, label %then61, label %else62, !dbg !125

else56:                                           ; preds = %merge
  br label %merge57, !dbg !127

merge57:                                          ; preds = %else56, %merge63
  %ifval70 = phi i64 [ %ifval, %merge63 ], [ 0, %else56 ], !dbg !127
  %result71 = load ptr, ptr %result53, align 8, !dbg !128
  %v.i6472 = ptrtoint ptr %result71 to i64, !dbg !128
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !128
  %a.ptr74 = inttoptr i64 %r.i646 to ptr, !dbg !128
  %call75 = call ptr @scat_add(ptr %a.ptr73, ptr %a.ptr74), !dbg !128
  %r.i6476 = ptrtoint ptr %call75 to i64, !dbg !128
  store i64 %r.i6476, ptr %result53, align 8, !dbg !128
  %result77 = load ptr, ptr %result53, align 8, !dbg !129
  %v.i6478 = ptrtoint ptr %result77 to i64, !dbg !129
  %a.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !129
  %a.ptr80 = inttoptr i64 %r.i6452 to ptr, !dbg !129
  %call81 = call ptr @scat_add(ptr %a.ptr79, ptr %a.ptr80), !dbg !129
  %r.i6482 = ptrtoint ptr %call81 to i64, !dbg !129
  store i64 %r.i6482, ptr %result53, align 8, !dbg !129
  %result83 = load ptr, ptr %result53, align 8, !dbg !130
  %v.i6484 = ptrtoint ptr %result83 to i64, !dbg !130
  %ret.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !130
  ret ptr %ret.ptr85, !dbg !130

then61:                                           ; preds = %then55
  %result64 = load ptr, ptr %result53, align 8, !dbg !127
  %v.i6465 = ptrtoint ptr %result64 to i64, !dbg !127
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !127
  %a.ptr67 = inttoptr i64 %r.i64 to ptr, !dbg !127
  %call68 = call ptr @scat_add(ptr %a.ptr66, ptr %a.ptr67), !dbg !127
  %r.i6469 = ptrtoint ptr %call68 to i64, !dbg !127
  store i64 %r.i6469, ptr %result53, align 8, !dbg !127
  br label %merge63, !dbg !127

else62:                                           ; preds = %then55
  br label %merge63, !dbg !127

merge63:                                          ; preds = %else62, %then61
  %ifval = phi i64 [ %r.i6469, %then61 ], [ 0, %else62 ], !dbg !127
  br label %merge57, !dbg !127
}

declare ptr @slice(ptr, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_add.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat_add", linkageName: "scat_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 12, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "find_section_end", linkageName: "find_section_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13, !14}
!8 = !DILocalVariable(name: "clen", scope: !6, file: !1, line: 19, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "slen", scope: !6, file: !1, line: 20, type: !9)
!11 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 24, type: !9)
!12 = !DILocalVariable(name: "matched", scope: !6, file: !1, line: 27, type: !9)
!13 = !DILocalVariable(name: "j", scope: !6, file: !1, line: 28, type: !9)
!14 = !DILocalVariable(name: "pos", scope: !6, file: !1, line: 39, type: !9)
!15 = !DILocation(line: 19, column: 5, scope: !6)
!16 = !DILocation(line: 19, scope: !6)
!17 = !DILocation(line: 20, column: 5, scope: !6)
!18 = !DILocation(line: 20, scope: !6)
!19 = !DILocation(line: 21, column: 33, scope: !6)
!20 = !DILocation(line: 22, column: 22, scope: !6)
!21 = !DILocation(line: 24, column: 5, scope: !6)
!22 = !DILocation(line: 24, scope: !6)
!23 = !DILocation(line: 25, column: 5, scope: !6)
!24 = !DILocation(line: 27, column: 9, scope: !6)
!25 = !DILocation(line: 27, scope: !6)
!26 = !DILocation(line: 28, column: 9, scope: !6)
!27 = !DILocation(line: 28, scope: !6)
!28 = !DILocation(line: 29, column: 9, scope: !6)
!29 = !DILocation(line: 51, column: 5, scope: !6)
!30 = !DILocation(line: 34, column: 19, scope: !6)
!31 = !DILocation(line: 31, column: 25, scope: !6)
!32 = !DILocation(line: 32, column: 19, scope: !6)
!33 = !DILocation(line: 39, column: 13, scope: !6)
!34 = !DILocation(line: 39, scope: !6)
!35 = !DILocation(line: 40, column: 13, scope: !6)
!36 = !DILocation(line: 47, column: 13, scope: !6)
!37 = !DILocation(line: 49, column: 11, scope: !6)
!38 = !DILocation(line: 42, column: 21, scope: !6)
!39 = !DILocation(line: 44, column: 21, scope: !6)
!40 = distinct !DISubprogram(name: "find_next_section", linkageName: "find_next_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43}
!42 = !DILocalVariable(name: "clen", scope: !40, file: !1, line: 57, type: !9)
!43 = !DILocalVariable(name: "i", scope: !40, file: !1, line: 58, type: !9)
!44 = !DILocation(line: 57, column: 5, scope: !40)
!45 = !DILocation(line: 57, scope: !40)
!46 = !DILocation(line: 58, column: 5, scope: !40)
!47 = !DILocation(line: 58, scope: !40)
!48 = !DILocation(line: 60, column: 5, scope: !40)
!49 = !DILocation(line: 88, column: 5, scope: !40)
!50 = !DILocation(line: 61, column: 31, scope: !40)
!51 = !DILocation(line: 63, column: 9, scope: !40)
!52 = !DILocation(line: 84, column: 19, scope: !40)
!53 = !DILocation(line: 65, column: 19, scope: !40)
!54 = !DILocation(line: 68, column: 43, scope: !40)
!55 = !DILocation(line: 75, column: 51, scope: !40)
!56 = !DILocation(line: 82, column: 19, scope: !40)
!57 = !DILocation(line: 73, column: 27, scope: !40)
!58 = distinct !DISubprogram(name: "find_next_section_from", linkageName: "find_next_section_from", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60, !61, !62}
!60 = !DILocalVariable(name: "clen", scope: !58, file: !1, line: 93, type: !9)
!61 = !DILocalVariable(name: "line_start", scope: !58, file: !1, line: 94, type: !9)
!62 = !DILocalVariable(name: "i", scope: !58, file: !1, line: 95, type: !9)
!63 = !DILocation(line: 93, column: 5, scope: !58)
!64 = !DILocation(line: 93, scope: !58)
!65 = !DILocation(line: 94, column: 5, scope: !58)
!66 = !DILocation(line: 94, scope: !58)
!67 = !DILocation(line: 95, column: 5, scope: !58)
!68 = !DILocation(line: 95, scope: !58)
!69 = !DILocation(line: 96, column: 5, scope: !58)
!70 = !DILocation(line: 107, column: 5, scope: !58)
!71 = !DILocation(line: 98, column: 24, scope: !58)
!72 = !DILocation(line: 104, column: 15, scope: !58)
!73 = !DILocation(line: 100, column: 48, scope: !58)
!74 = !DILocation(line: 102, column: 15, scope: !58)
!75 = distinct !DISubprogram(name: "build_dep_line", linkageName: "build_dep_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78, !79}
!77 = !DILocalVariable(name: "nl", scope: !75, file: !1, line: 112, type: !9)
!78 = !DILocalVariable(name: "dq", scope: !75, file: !1, line: 113, type: !9)
!79 = !DILocalVariable(name: "line", scope: !75, file: !1, line: 114, type: !9)
!80 = !DILocation(line: 112, column: 5, scope: !75)
!81 = !DILocation(line: 112, scope: !75)
!82 = !DILocation(line: 113, column: 5, scope: !75)
!83 = !DILocation(line: 113, scope: !75)
!84 = !DILocation(line: 114, column: 5, scope: !75)
!85 = !DILocation(line: 114, scope: !75)
!86 = !DILocation(line: 115, column: 10, scope: !75)
!87 = !DILocation(line: 116, column: 10, scope: !75)
!88 = !DILocation(line: 118, column: 14, scope: !75)
!89 = !DILocation(line: 120, column: 14, scope: !75)
!90 = !DILocation(line: 122, column: 10, scope: !75)
!91 = !DILocation(line: 123, column: 10, scope: !75)
!92 = !DILocation(line: 124, column: 5, scope: !75)
!93 = distinct !DISubprogram(name: "mod_add", linkageName: "mod_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97, !98, !99, !100, !101, !102, !103}
!95 = !DILocalVariable(name: "nl", scope: !93, file: !1, line: 131, type: !9)
!96 = !DILocalVariable(name: "dep_line", scope: !93, file: !1, line: 132, type: !9)
!97 = !DILocalVariable(name: "deps_header", scope: !93, file: !1, line: 135, type: !9)
!98 = !DILocalVariable(name: "deps_pos", scope: !93, file: !1, line: 136, type: !9)
!99 = !DILocalVariable(name: "result", scope: !93, file: !1, line: 140, type: !9)
!100 = !DILocalVariable(name: "next_sec", scope: !93, file: !1, line: 149, type: !9)
!101 = !DILocalVariable(name: "before", scope: !93, file: !1, line: 152, type: !9)
!102 = !DILocalVariable(name: "after", scope: !93, file: !1, line: 153, type: !9)
!103 = !DILocalVariable(name: "result", scope: !93, file: !1, line: 155, type: !9)
!104 = !DILocation(line: 131, column: 5, scope: !93)
!105 = !DILocation(line: 131, scope: !93)
!106 = !DILocation(line: 132, column: 5, scope: !93)
!107 = !DILocation(line: 132, scope: !93)
!108 = !DILocation(line: 135, column: 5, scope: !93)
!109 = !DILocation(line: 135, scope: !93)
!110 = !DILocation(line: 136, column: 5, scope: !93)
!111 = !DILocation(line: 136, scope: !93)
!112 = !DILocation(line: 140, column: 9, scope: !93)
!113 = !DILocation(line: 140, scope: !93)
!114 = !DILocation(line: 141, column: 16, scope: !93)
!115 = !DILocation(line: 142, column: 16, scope: !93)
!116 = !DILocation(line: 143, column: 16, scope: !93)
!117 = !DILocation(line: 144, column: 16, scope: !93)
!118 = !DILocation(line: 145, column: 9, scope: !93)
!119 = !DILocation(line: 149, column: 5, scope: !93)
!120 = !DILocation(line: 149, scope: !93)
!121 = !DILocation(line: 152, column: 5, scope: !93)
!122 = !DILocation(line: 152, scope: !93)
!123 = !DILocation(line: 153, column: 5, scope: !93)
!124 = !DILocation(line: 153, scope: !93)
!125 = !DILocation(line: 155, column: 5, scope: !93)
!126 = !DILocation(line: 155, scope: !93)
!127 = !DILocation(line: 159, column: 20, scope: !93)
!128 = !DILocation(line: 162, column: 12, scope: !93)
!129 = !DILocation(line: 163, column: 12, scope: !93)
!130 = !DILocation(line: 164, column: 5, scope: !93)
