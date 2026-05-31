; ModuleID = 'bootstrap/stage2/src/tools/lint/engine.vl'
source_filename = "bootstrap/stage2/src/tools/lint/engine.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"hint\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"info\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"warning\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"]: \00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"rule\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"severity\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"col\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.31 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.47 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"return \00" }>
@.vstr.48 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"return\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*/\00" }>
@.vstr.51 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"TODO\00" }>
@.vstr.52 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"FIXME\00" }>
@.vstr.53 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.54 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"TODO/FIXME comment found\00" }>
@.vstr.55 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"TODO\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"FIXME\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I001\00" }>
@.vstr.58 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"TODO/FIXME comment found\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"//\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"/*\00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*/\00" }>
@.vstr.62 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W003\00" }>
@.vstr.63 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"unreachable code after return\00" }>
@.vstr.64 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"//\00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"/*\00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*/\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"W006\00" }>
@.vstr.68 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"trailing whitespace\00" }>
@.vstr.69 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"file has \00" }>
@.vstr.70 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c" lines (recommended max 500)\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"I003\00" }>
@.vstr.72 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c" diagnostic(s) found\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @print(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @fmt_newline_str()

declare i64 @fmt_dquote_str()

declare i64 @fmt_lbrace_str()

declare i64 @fmt_rbrace_str()

define internal i64 @eng_scat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @severity_name(i64 %0) !dbg !10 {
entry:
  %sev = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %sev, align 8, !dbg !5
  %sev1 = load i64, ptr %sev, align 8, !dbg !5, !tbaa !6
  %eq = icmp eq i64 %sev1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %sev2 = load i64, ptr %sev, align 8, !dbg !11, !tbaa !6
  %eq3 = icmp eq i64 %sev2, 1, !dbg !11
  %eq.i644 = zext i1 %eq3 to i64, !dbg !11
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !11
  br i1 %cond5, label %then6, label %else7, !dbg !11

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !12

else7:                                            ; preds = %merge
  br label %merge8, !dbg !12

merge8:                                           ; preds = %else7
  %sev9 = load i64, ptr %sev, align 8, !dbg !12, !tbaa !6
  %eq10 = icmp eq i64 %sev9, 2, !dbg !12
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !12
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !12
  br i1 %cond12, label %then13, label %else14, !dbg !12

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !13

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !13

merge15:                                          ; preds = %else14
  %sev16 = load i64, ptr %sev, align 8, !dbg !13, !tbaa !6
  %eq17 = icmp eq i64 %sev16, 3, !dbg !13
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !13
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !13
  br i1 %cond19, label %then20, label %else21, !dbg !13

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !14

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !14

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !15
}

define internal i64 @emit_text(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !16 {
entry:
  %file = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %file, align 8, !dbg !15
  %line = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %line, align 8, !dbg !15
  %col = alloca i64, align 8, !dbg !15
  store i64 %2, ptr %col, align 8, !dbg !15
  %sev = alloca i64, align 8, !dbg !15
  store i64 %3, ptr %sev, align 8, !dbg !15
  %rule = alloca i64, align 8, !dbg !15
  store i64 %4, ptr %rule, align 8, !dbg !15
  %msg = alloca i64, align 8, !dbg !15
  store i64 %5, ptr %msg, align 8, !dbg !15
  %out = alloca i64, align 8, !dbg !20
  %file1 = load i64, ptr %file, align 8, !dbg !20, !tbaa !6
  store i64 %file1, ptr %out, align 8, !dbg !20, !tbaa !6
    #dbg_declare(ptr %out, !18, !DIExpression(), !21)
  %out2 = load i64, ptr %out, align 8, !dbg !22, !tbaa !6
  %call = call i64 @eng_scat(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !22
  store i64 %call, ptr %out, align 8, !dbg !22, !tbaa !6
  %out3 = load i64, ptr %out, align 8, !dbg !23, !tbaa !6
  %line4 = load i64, ptr %line, align 8, !dbg !23, !tbaa !6
  %call5 = call i64 @int_to_str(i64 %line4), !dbg !23
  %call6 = call i64 @eng_scat(i64 %out3, i64 %call5), !dbg !23
  store i64 %call6, ptr %out, align 8, !dbg !23, !tbaa !6
  %out7 = load i64, ptr %out, align 8, !dbg !24, !tbaa !6
  %call8 = call i64 @eng_scat(i64 %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !24
  store i64 %call8, ptr %out, align 8, !dbg !24, !tbaa !6
  %out9 = load i64, ptr %out, align 8, !dbg !25, !tbaa !6
  %col10 = load i64, ptr %col, align 8, !dbg !25, !tbaa !6
  %call11 = call i64 @int_to_str(i64 %col10), !dbg !25
  %call12 = call i64 @eng_scat(i64 %out9, i64 %call11), !dbg !25
  store i64 %call12, ptr %out, align 8, !dbg !25, !tbaa !6
  %out13 = load i64, ptr %out, align 8, !dbg !26, !tbaa !6
  %call14 = call i64 @eng_scat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !26
  store i64 %call14, ptr %out, align 8, !dbg !26, !tbaa !6
  %out15 = load i64, ptr %out, align 8, !dbg !27, !tbaa !6
  %sev16 = load i64, ptr %sev, align 8, !dbg !27, !tbaa !6
  %call17 = call i64 @severity_name(i64 %sev16), !dbg !27
  %call18 = call i64 @eng_scat(i64 %out15, i64 %call17), !dbg !27
  store i64 %call18, ptr %out, align 8, !dbg !27, !tbaa !6
  %out19 = load i64, ptr %out, align 8, !dbg !28, !tbaa !6
  %call20 = call i64 @eng_scat(i64 %out19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !28
  store i64 %call20, ptr %out, align 8, !dbg !28, !tbaa !6
  %out21 = load i64, ptr %out, align 8, !dbg !29, !tbaa !6
  %rule22 = load i64, ptr %rule, align 8, !dbg !29, !tbaa !6
  %call23 = call i64 @eng_scat(i64 %out21, i64 %rule22), !dbg !29
  store i64 %call23, ptr %out, align 8, !dbg !29, !tbaa !6
  %out24 = load i64, ptr %out, align 8, !dbg !30, !tbaa !6
  %call25 = call i64 @eng_scat(i64 %out24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !30
  store i64 %call25, ptr %out, align 8, !dbg !30, !tbaa !6
  %out26 = load i64, ptr %out, align 8, !dbg !31, !tbaa !6
  %msg27 = load i64, ptr %msg, align 8, !dbg !31, !tbaa !6
  %call28 = call i64 @eng_scat(i64 %out26, i64 %msg27), !dbg !31
  store i64 %call28, ptr %out, align 8, !dbg !31, !tbaa !6
  %out29 = load i64, ptr %out, align 8, !dbg !31, !tbaa !6
  %call30 = call i64 @eprintln(i64 %out29), !dbg !31
  ret i64 %call30, !dbg !31
}

define internal i64 @int_to_str(i64 %0) !dbg !32 {
entry:
  %val = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %val, align 8, !dbg !39
  %val1 = load i64, ptr %val, align 8, !dbg !39, !tbaa !6
  %eq = icmp eq i64 %val1, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !49
  %val2 = load i64, ptr %val, align 8, !dbg !49, !tbaa !6
  store i64 %val2, ptr %n, align 8, !dbg !49, !tbaa !6
    #dbg_declare(ptr %n, !34, !DIExpression(), !50)
  %neg = alloca i64, align 8, !dbg !51
  store i64 0, ptr %neg, align 8, !dbg !51, !tbaa !6
    #dbg_declare(ptr %neg, !35, !DIExpression(), !52)
  %n3 = load i64, ptr %n, align 8, !dbg !51, !tbaa !6
  %lt = icmp slt i64 %n3, 0, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond4, label %then5, label %else6, !dbg !51

then5:                                            ; preds = %merge
  store i64 1, ptr %neg, align 8, !dbg !53, !tbaa !6
  %n8 = load i64, ptr %n, align 8, !dbg !54, !tbaa !6
  %sub = sub i64 0, %n8, !dbg !54
  store i64 %sub, ptr %n, align 8, !dbg !54, !tbaa !6
  br label %merge7, !dbg !54

else6:                                            ; preds = %merge
  br label %merge7, !dbg !54

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !54
  %result = alloca i64, align 8, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !55, !tbaa !6
    #dbg_declare(ptr %result, !36, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !57, !tbaa !6
  %gt = icmp sgt i64 %n9, 0, !dbg !57
  %gt.i64 = zext i1 %gt to i64, !dbg !57
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !57
  br i1 %cond10, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !58, !tbaa !6
  %n12 = load i64, ptr %n, align 8, !dbg !58, !tbaa !6
  %div = sdiv i64 %n12, 10, !dbg !58
  %mul = mul i64 %div, 10, !dbg !58
  %sub13 = sub i64 %n11, %mul, !dbg !58
  %digit = alloca i64, align 8, !dbg !58
  store i64 %sub13, ptr %digit, align 8, !dbg !58
    #dbg_declare(ptr %digit, !37, !DIExpression(), !59)
  %call = call i64 @digit_char(i64 %sub13), !dbg !60
  %ch = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %ch, align 8, !dbg !60
    #dbg_declare(ptr %ch, !38, !DIExpression(), !61)
  %result14 = load i64, ptr %result, align 8, !dbg !62, !tbaa !6
  %call15 = call i64 @eng_scat(i64 %call, i64 %result14), !dbg !62
  store i64 %call15, ptr %result, align 8, !dbg !62, !tbaa !6
  %n16 = load i64, ptr %n, align 8, !dbg !63, !tbaa !6
  %div17 = sdiv i64 %n16, 10, !dbg !63
  store i64 %div17, ptr %n, align 8, !dbg !63, !tbaa !6
  br label %while.cond, !dbg !63

while.end:                                        ; preds = %while.cond
  %neg18 = load i64, ptr %neg, align 8, !dbg !63, !tbaa !6
  %cond19 = trunc i64 %neg18 to i1, !dbg !63
  br i1 %cond19, label %then20, label %else21, !dbg !63

then20:                                           ; preds = %while.end
  %result23 = load i64, ptr %result, align 8, !dbg !64, !tbaa !6
  %call24 = call i64 @eng_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %result23), !dbg !64
  store i64 %call24, ptr %result, align 8, !dbg !64, !tbaa !6
  br label %merge22, !dbg !64

else21:                                           ; preds = %while.end
  br label %merge22, !dbg !64

merge22:                                          ; preds = %else21, %then20
  %ifval25 = phi i64 [ %call24, %then20 ], [ 0, %else21 ], !dbg !64
  %result26 = load i64, ptr %result, align 8, !dbg !65, !tbaa !6
  ret i64 %result26, !dbg !65
}

define internal i64 @json_escape(i64 %0) !dbg !66 {
entry:
  %s = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %s, align 8, !dbg !31
  %s1 = load i64, ptr %s, align 8, !dbg !73, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !73
  %slen = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %slen, align 8, !dbg !73
    #dbg_declare(ptr %slen, !68, !DIExpression(), !74)
  %has_special = alloca i64, align 8, !dbg !75
  store i64 0, ptr %has_special, align 8, !dbg !75, !tbaa !6
    #dbg_declare(ptr %has_special, !69, !DIExpression(), !76)
  %k = alloca i64, align 8, !dbg !77
  store i64 0, ptr %k, align 8, !dbg !77, !tbaa !6
    #dbg_declare(ptr %k, !70, !DIExpression(), !78)
  br label %while.cond, !dbg !79

while.cond:                                       ; preds = %merge, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !79, !tbaa !6
  %lt = icmp slt i64 %k2, %call, !dbg !79
  %lt.i64 = zext i1 %lt to i64, !dbg !79
  %cond = trunc i64 %lt.i64 to i1, !dbg !79
  br i1 %cond, label %while.body, label %while.end, !dbg !79

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !79, !tbaa !6
  %k4 = load i64, ptr %k, align 8, !dbg !79, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %k4), !dbg !79
  %eq = icmp eq i64 %chr, 92, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %or.l = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !79

while.end:                                        ; preds = %while.cond
  %has_special39 = load i64, ptr %has_special, align 8, !dbg !80, !tbaa !6
  %not.cmp = icmp eq i64 %has_special39, 0, !dbg !80
  %not = zext i1 %not.cmp to i64, !dbg !80
  %cond40 = trunc i64 %not to i1, !dbg !80
  br i1 %cond40, label %then41, label %else42, !dbg !80

or.rhs:                                           ; preds = %while.body
  %s5 = load i64, ptr %s, align 8, !dbg !79, !tbaa !6
  %k6 = load i64, ptr %k, align 8, !dbg !79, !tbaa !6
  %chr7 = call i64 @byte_at(i64 %s5, i64 %k6), !dbg !79
  %eq8 = icmp eq i64 %chr7, 34, !dbg !79
  %eq.i649 = zext i1 %eq8 to i64, !dbg !79
  br label %or.merge, !dbg !79

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i649, %or.rhs ], !dbg !79
  %or.l10 = trunc i64 %or to i1, !dbg !79
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !79

or.rhs11:                                         ; preds = %or.merge
  %s13 = load i64, ptr %s, align 8, !dbg !79, !tbaa !6
  %k14 = load i64, ptr %k, align 8, !dbg !79, !tbaa !6
  %chr15 = call i64 @byte_at(i64 %s13, i64 %k14), !dbg !79
  %eq16 = icmp eq i64 %chr15, 10, !dbg !79
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !79
  br label %or.merge12, !dbg !79

or.merge12:                                       ; preds = %or.rhs11, %or.merge
  %or18 = phi i64 [ 1, %or.merge ], [ %eq.i6417, %or.rhs11 ], !dbg !79
  %or.l19 = trunc i64 %or18 to i1, !dbg !79
  br i1 %or.l19, label %or.merge21, label %or.rhs20, !dbg !79

or.rhs20:                                         ; preds = %or.merge12
  %s22 = load i64, ptr %s, align 8, !dbg !79, !tbaa !6
  %k23 = load i64, ptr %k, align 8, !dbg !79, !tbaa !6
  %chr24 = call i64 @byte_at(i64 %s22, i64 %k23), !dbg !79
  %eq25 = icmp eq i64 %chr24, 9, !dbg !79
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !79
  br label %or.merge21, !dbg !79

or.merge21:                                       ; preds = %or.rhs20, %or.merge12
  %or27 = phi i64 [ 1, %or.merge12 ], [ %eq.i6426, %or.rhs20 ], !dbg !79
  %or.l28 = trunc i64 %or27 to i1, !dbg !79
  br i1 %or.l28, label %or.merge30, label %or.rhs29, !dbg !79

or.rhs29:                                         ; preds = %or.merge21
  %s31 = load i64, ptr %s, align 8, !dbg !79, !tbaa !6
  %k32 = load i64, ptr %k, align 8, !dbg !79, !tbaa !6
  %chr33 = call i64 @byte_at(i64 %s31, i64 %k32), !dbg !79
  %eq34 = icmp eq i64 %chr33, 13, !dbg !79
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !79
  br label %or.merge30, !dbg !79

or.merge30:                                       ; preds = %or.rhs29, %or.merge21
  %or36 = phi i64 [ 1, %or.merge21 ], [ %eq.i6435, %or.rhs29 ], !dbg !79
  %cond37 = trunc i64 %or36 to i1, !dbg !79
  br i1 %cond37, label %then, label %else, !dbg !79

then:                                             ; preds = %or.merge30
  store i64 1, ptr %has_special, align 8, !dbg !81, !tbaa !6
  br label %merge, !dbg !81

else:                                             ; preds = %or.merge30
  br label %merge, !dbg !81

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !81
  %k38 = load i64, ptr %k, align 8, !dbg !80, !tbaa !6
  %add = add i64 %k38, 1, !dbg !80
  store i64 %add, ptr %k, align 8, !dbg !80, !tbaa !6
  br label %while.cond, !dbg !80

then41:                                           ; preds = %while.end
  %s44 = load i64, ptr %s, align 8, !dbg !82, !tbaa !6
  ret i64 %s44, !dbg !82

else42:                                           ; preds = %while.end
  br label %merge43, !dbg !82

merge43:                                          ; preds = %else42
  %out = alloca i64, align 8, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !83, !tbaa !6
    #dbg_declare(ptr %out, !71, !DIExpression(), !84)
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85, !tbaa !6
    #dbg_declare(ptr %i, !72, !DIExpression(), !86)
  br label %while.cond45, !dbg !87

while.cond45:                                     ; preds = %merge60, %merge43
  %i48 = load i64, ptr %i, align 8, !dbg !87, !tbaa !6
  %lt49 = icmp slt i64 %i48, %call, !dbg !87
  %lt.i6450 = zext i1 %lt49 to i64, !dbg !87
  %cond51 = trunc i64 %lt.i6450 to i1, !dbg !87
  br i1 %cond51, label %while.body46, label %while.end47, !dbg !87

while.body46:                                     ; preds = %while.cond45
  %s52 = load i64, ptr %s, align 8, !dbg !87, !tbaa !6
  %i53 = load i64, ptr %i, align 8, !dbg !87, !tbaa !6
  %chr54 = call i64 @byte_at(i64 %s52, i64 %i53), !dbg !87
  %eq55 = icmp eq i64 %chr54, 92, !dbg !87
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !87
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !87
  br i1 %cond57, label %then58, label %else59, !dbg !87

while.end47:                                      ; preds = %while.cond45
  %out124 = load i64, ptr %out, align 8, !dbg !88, !tbaa !6
  ret i64 %out124, !dbg !88

then58:                                           ; preds = %while.body46
  %out61 = load i64, ptr %out, align 8, !dbg !89, !tbaa !6
  %call62 = call i64 @eng_scat(i64 %out61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !89
  store i64 %call62, ptr %out, align 8, !dbg !89, !tbaa !6
  br label %merge60, !dbg !89

else59:                                           ; preds = %while.body46
  %s63 = load i64, ptr %s, align 8, !dbg !89, !tbaa !6
  %i64 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %chr65 = call i64 @byte_at(i64 %s63, i64 %i64), !dbg !89
  %eq66 = icmp eq i64 %chr65, 34, !dbg !89
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !89
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !89
  br i1 %cond68, label %then69, label %else70, !dbg !89

merge60:                                          ; preds = %merge71, %then58
  %ifval121 = phi i64 [ %call62, %then58 ], [ %ifval120, %merge71 ], !dbg !90
  %i122 = load i64, ptr %i, align 8, !dbg !91, !tbaa !6
  %add123 = add i64 %i122, 1, !dbg !91
  store i64 %add123, ptr %i, align 8, !dbg !91, !tbaa !6
  br label %while.cond45, !dbg !91

then69:                                           ; preds = %else59
  %out72 = load i64, ptr %out, align 8, !dbg !92, !tbaa !6
  %call73 = call i64 @eng_scat(i64 %out72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !92
  store i64 %call73, ptr %out, align 8, !dbg !92, !tbaa !6
  %out74 = load i64, ptr %out, align 8, !dbg !93, !tbaa !6
  %call75 = call i64 @fmt_dquote_str(), !dbg !93
  %call76 = call i64 @eng_scat(i64 %out74, i64 %call75), !dbg !93
  store i64 %call76, ptr %out, align 8, !dbg !93, !tbaa !6
  br label %merge71, !dbg !93

else70:                                           ; preds = %else59
  %s77 = load i64, ptr %s, align 8, !dbg !93, !tbaa !6
  %i78 = load i64, ptr %i, align 8, !dbg !93, !tbaa !6
  %chr79 = call i64 @byte_at(i64 %s77, i64 %i78), !dbg !93
  %eq80 = icmp eq i64 %chr79, 10, !dbg !93
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !93
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !93
  br i1 %cond82, label %then83, label %else84, !dbg !93

merge71:                                          ; preds = %merge85, %then69
  %ifval120 = phi i64 [ %call76, %then69 ], [ %ifval119, %merge85 ], !dbg !90
  br label %merge60, !dbg !90

then83:                                           ; preds = %else70
  %out86 = load i64, ptr %out, align 8, !dbg !94, !tbaa !6
  %call87 = call i64 @eng_scat(i64 %out86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !94
  store i64 %call87, ptr %out, align 8, !dbg !94, !tbaa !6
  br label %merge85, !dbg !94

else84:                                           ; preds = %else70
  %s88 = load i64, ptr %s, align 8, !dbg !94, !tbaa !6
  %i89 = load i64, ptr %i, align 8, !dbg !94, !tbaa !6
  %chr90 = call i64 @byte_at(i64 %s88, i64 %i89), !dbg !94
  %eq91 = icmp eq i64 %chr90, 9, !dbg !94
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !94
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !94
  br i1 %cond93, label %then94, label %else95, !dbg !94

merge85:                                          ; preds = %merge96, %then83
  %ifval119 = phi i64 [ %call87, %then83 ], [ %ifval118, %merge96 ], !dbg !90
  br label %merge71, !dbg !90

then94:                                           ; preds = %else84
  %out97 = load i64, ptr %out, align 8, !dbg !95, !tbaa !6
  %call98 = call i64 @eng_scat(i64 %out97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !95
  store i64 %call98, ptr %out, align 8, !dbg !95, !tbaa !6
  br label %merge96, !dbg !95

else95:                                           ; preds = %else84
  %s99 = load i64, ptr %s, align 8, !dbg !95, !tbaa !6
  %i100 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %chr101 = call i64 @byte_at(i64 %s99, i64 %i100), !dbg !95
  %eq102 = icmp eq i64 %chr101, 13, !dbg !95
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !95
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !95
  br i1 %cond104, label %then105, label %else106, !dbg !95

merge96:                                          ; preds = %merge107, %then94
  %ifval118 = phi i64 [ %call98, %then94 ], [ %ifval117, %merge107 ], !dbg !90
  br label %merge85, !dbg !90

then105:                                          ; preds = %else95
  %out108 = load i64, ptr %out, align 8, !dbg !96, !tbaa !6
  %call109 = call i64 @eng_scat(i64 %out108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !96
  store i64 %call109, ptr %out, align 8, !dbg !96, !tbaa !6
  br label %merge107, !dbg !96

else106:                                          ; preds = %else95
  %out110 = load i64, ptr %out, align 8, !dbg !90, !tbaa !6
  %s111 = load i64, ptr %s, align 8, !dbg !90, !tbaa !6
  %i112 = load i64, ptr %i, align 8, !dbg !90, !tbaa !6
  %i113 = load i64, ptr %i, align 8, !dbg !90, !tbaa !6
  %add114 = add i64 %i113, 1, !dbg !90
  %call115 = call i64 @slice(i64 %s111, i64 %i112, i64 %add114), !dbg !90
  %call116 = call i64 @eng_scat(i64 %out110, i64 %call115), !dbg !90
  store i64 %call116, ptr %out, align 8, !dbg !90, !tbaa !6
  br label %merge107, !dbg !90

merge107:                                         ; preds = %else106, %then105
  %ifval117 = phi i64 [ %call109, %then105 ], [ %call116, %else106 ], !dbg !90
  br label %merge96, !dbg !90
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @emit_json(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !40 {
entry:
  %file = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %file, align 8, !dbg !88
  %line = alloca i64, align 8, !dbg !88
  store i64 %1, ptr %line, align 8, !dbg !88
  %col = alloca i64, align 8, !dbg !88
  store i64 %2, ptr %col, align 8, !dbg !88
  %sev = alloca i64, align 8, !dbg !88
  store i64 %3, ptr %sev, align 8, !dbg !88
  %rule = alloca i64, align 8, !dbg !88
  store i64 %4, ptr %rule, align 8, !dbg !88
  %msg = alloca i64, align 8, !dbg !88
  store i64 %5, ptr %msg, align 8, !dbg !88
  %call = call i64 @fmt_dquote_str(), !dbg !97
  %dq = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %dq, align 8, !dbg !97
    #dbg_declare(ptr %dq, !42, !DIExpression(), !98)
  %call1 = call i64 @fmt_lbrace_str(), !dbg !99
  %lb = alloca i64, align 8, !dbg !99
  store i64 %call1, ptr %lb, align 8, !dbg !99
    #dbg_declare(ptr %lb, !43, !DIExpression(), !100)
  %call2 = call i64 @fmt_rbrace_str(), !dbg !101
  %rb = alloca i64, align 8, !dbg !101
  store i64 %call2, ptr %rb, align 8, !dbg !101
    #dbg_declare(ptr %rb, !44, !DIExpression(), !102)
  %file3 = load i64, ptr %file, align 8, !dbg !103, !tbaa !6
  %call4 = call i64 @json_escape(i64 %file3), !dbg !103
  %esc_file = alloca i64, align 8, !dbg !103
  store i64 %call4, ptr %esc_file, align 8, !dbg !103
    #dbg_declare(ptr %esc_file, !45, !DIExpression(), !104)
  %msg5 = load i64, ptr %msg, align 8, !dbg !105, !tbaa !6
  %call6 = call i64 @json_escape(i64 %msg5), !dbg !105
  %esc_msg = alloca i64, align 8, !dbg !105
  store i64 %call6, ptr %esc_msg, align 8, !dbg !105
    #dbg_declare(ptr %esc_msg, !46, !DIExpression(), !106)
  %out = alloca i64, align 8, !dbg !107
  store i64 %call1, ptr %out, align 8, !dbg !107, !tbaa !6
    #dbg_declare(ptr %out, !47, !DIExpression(), !108)
  %out7 = load i64, ptr %out, align 8, !dbg !109, !tbaa !6
  %call8 = call i64 @eng_scat(i64 %out7, i64 %call), !dbg !109
  store i64 %call8, ptr %out, align 8, !dbg !109, !tbaa !6
  %out9 = load i64, ptr %out, align 8, !dbg !110, !tbaa !6
  %call10 = call i64 @eng_scat(i64 %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !110
  store i64 %call10, ptr %out, align 8, !dbg !110, !tbaa !6
  %out11 = load i64, ptr %out, align 8, !dbg !111, !tbaa !6
  %call12 = call i64 @eng_scat(i64 %out11, i64 %call), !dbg !111
  store i64 %call12, ptr %out, align 8, !dbg !111, !tbaa !6
  %out13 = load i64, ptr %out, align 8, !dbg !112, !tbaa !6
  %call14 = call i64 @eng_scat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !112
  store i64 %call14, ptr %out, align 8, !dbg !112, !tbaa !6
  %out15 = load i64, ptr %out, align 8, !dbg !113, !tbaa !6
  %call16 = call i64 @eng_scat(i64 %out15, i64 %call), !dbg !113
  store i64 %call16, ptr %out, align 8, !dbg !113, !tbaa !6
  %out17 = load i64, ptr %out, align 8, !dbg !114, !tbaa !6
  %rule18 = load i64, ptr %rule, align 8, !dbg !114, !tbaa !6
  %call19 = call i64 @eng_scat(i64 %out17, i64 %rule18), !dbg !114
  store i64 %call19, ptr %out, align 8, !dbg !114, !tbaa !6
  %out20 = load i64, ptr %out, align 8, !dbg !115, !tbaa !6
  %call21 = call i64 @eng_scat(i64 %out20, i64 %call), !dbg !115
  store i64 %call21, ptr %out, align 8, !dbg !115, !tbaa !6
  %out22 = load i64, ptr %out, align 8, !dbg !116, !tbaa !6
  %call23 = call i64 @eng_scat(i64 %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !116
  store i64 %call23, ptr %out, align 8, !dbg !116, !tbaa !6
  %out24 = load i64, ptr %out, align 8, !dbg !117, !tbaa !6
  %call25 = call i64 @eng_scat(i64 %out24, i64 %call), !dbg !117
  store i64 %call25, ptr %out, align 8, !dbg !117, !tbaa !6
  %out26 = load i64, ptr %out, align 8, !dbg !118, !tbaa !6
  %call27 = call i64 @eng_scat(i64 %out26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !118
  store i64 %call27, ptr %out, align 8, !dbg !118, !tbaa !6
  %out28 = load i64, ptr %out, align 8, !dbg !119, !tbaa !6
  %call29 = call i64 @eng_scat(i64 %out28, i64 %call), !dbg !119
  store i64 %call29, ptr %out, align 8, !dbg !119, !tbaa !6
  %out30 = load i64, ptr %out, align 8, !dbg !120, !tbaa !6
  %call31 = call i64 @eng_scat(i64 %out30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !120
  store i64 %call31, ptr %out, align 8, !dbg !120, !tbaa !6
  %out32 = load i64, ptr %out, align 8, !dbg !121, !tbaa !6
  %call33 = call i64 @eng_scat(i64 %out32, i64 %call), !dbg !121
  store i64 %call33, ptr %out, align 8, !dbg !121, !tbaa !6
  %out34 = load i64, ptr %out, align 8, !dbg !122, !tbaa !6
  %sev35 = load i64, ptr %sev, align 8, !dbg !122, !tbaa !6
  %call36 = call i64 @severity_name(i64 %sev35), !dbg !122
  %call37 = call i64 @eng_scat(i64 %out34, i64 %call36), !dbg !122
  store i64 %call37, ptr %out, align 8, !dbg !122, !tbaa !6
  %out38 = load i64, ptr %out, align 8, !dbg !123, !tbaa !6
  %call39 = call i64 @eng_scat(i64 %out38, i64 %call), !dbg !123
  store i64 %call39, ptr %out, align 8, !dbg !123, !tbaa !6
  %out40 = load i64, ptr %out, align 8, !dbg !124, !tbaa !6
  %call41 = call i64 @eng_scat(i64 %out40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !124
  store i64 %call41, ptr %out, align 8, !dbg !124, !tbaa !6
  %out42 = load i64, ptr %out, align 8, !dbg !125, !tbaa !6
  %call43 = call i64 @eng_scat(i64 %out42, i64 %call), !dbg !125
  store i64 %call43, ptr %out, align 8, !dbg !125, !tbaa !6
  %out44 = load i64, ptr %out, align 8, !dbg !126, !tbaa !6
  %call45 = call i64 @eng_scat(i64 %out44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !126
  store i64 %call45, ptr %out, align 8, !dbg !126, !tbaa !6
  %out46 = load i64, ptr %out, align 8, !dbg !127, !tbaa !6
  %call47 = call i64 @eng_scat(i64 %out46, i64 %call), !dbg !127
  store i64 %call47, ptr %out, align 8, !dbg !127, !tbaa !6
  %out48 = load i64, ptr %out, align 8, !dbg !128, !tbaa !6
  %call49 = call i64 @eng_scat(i64 %out48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !128
  store i64 %call49, ptr %out, align 8, !dbg !128, !tbaa !6
  %out50 = load i64, ptr %out, align 8, !dbg !129, !tbaa !6
  %call51 = call i64 @eng_scat(i64 %out50, i64 %call), !dbg !129
  store i64 %call51, ptr %out, align 8, !dbg !129, !tbaa !6
  %out52 = load i64, ptr %out, align 8, !dbg !130, !tbaa !6
  %call53 = call i64 @eng_scat(i64 %out52, i64 %call4), !dbg !130
  store i64 %call53, ptr %out, align 8, !dbg !130, !tbaa !6
  %out54 = load i64, ptr %out, align 8, !dbg !131, !tbaa !6
  %call55 = call i64 @eng_scat(i64 %out54, i64 %call), !dbg !131
  store i64 %call55, ptr %out, align 8, !dbg !131, !tbaa !6
  %out56 = load i64, ptr %out, align 8, !dbg !132, !tbaa !6
  %call57 = call i64 @eng_scat(i64 %out56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !132
  store i64 %call57, ptr %out, align 8, !dbg !132, !tbaa !6
  %out58 = load i64, ptr %out, align 8, !dbg !133, !tbaa !6
  %call59 = call i64 @eng_scat(i64 %out58, i64 %call), !dbg !133
  store i64 %call59, ptr %out, align 8, !dbg !133, !tbaa !6
  %out60 = load i64, ptr %out, align 8, !dbg !134, !tbaa !6
  %call61 = call i64 @eng_scat(i64 %out60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !134
  store i64 %call61, ptr %out, align 8, !dbg !134, !tbaa !6
  %out62 = load i64, ptr %out, align 8, !dbg !135, !tbaa !6
  %call63 = call i64 @eng_scat(i64 %out62, i64 %call), !dbg !135
  store i64 %call63, ptr %out, align 8, !dbg !135, !tbaa !6
  %out64 = load i64, ptr %out, align 8, !dbg !136, !tbaa !6
  %call65 = call i64 @eng_scat(i64 %out64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !136
  store i64 %call65, ptr %out, align 8, !dbg !136, !tbaa !6
  %out66 = load i64, ptr %out, align 8, !dbg !137, !tbaa !6
  %line67 = load i64, ptr %line, align 8, !dbg !137, !tbaa !6
  %call68 = call i64 @int_to_str(i64 %line67), !dbg !137
  %call69 = call i64 @eng_scat(i64 %out66, i64 %call68), !dbg !137
  store i64 %call69, ptr %out, align 8, !dbg !137, !tbaa !6
  %out70 = load i64, ptr %out, align 8, !dbg !138, !tbaa !6
  %call71 = call i64 @eng_scat(i64 %out70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !138
  store i64 %call71, ptr %out, align 8, !dbg !138, !tbaa !6
  %out72 = load i64, ptr %out, align 8, !dbg !139, !tbaa !6
  %call73 = call i64 @eng_scat(i64 %out72, i64 %call), !dbg !139
  store i64 %call73, ptr %out, align 8, !dbg !139, !tbaa !6
  %out74 = load i64, ptr %out, align 8, !dbg !140, !tbaa !6
  %call75 = call i64 @eng_scat(i64 %out74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !140
  store i64 %call75, ptr %out, align 8, !dbg !140, !tbaa !6
  %out76 = load i64, ptr %out, align 8, !dbg !141, !tbaa !6
  %call77 = call i64 @eng_scat(i64 %out76, i64 %call), !dbg !141
  store i64 %call77, ptr %out, align 8, !dbg !141, !tbaa !6
  %out78 = load i64, ptr %out, align 8, !dbg !142, !tbaa !6
  %call79 = call i64 @eng_scat(i64 %out78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !142
  store i64 %call79, ptr %out, align 8, !dbg !142, !tbaa !6
  %out80 = load i64, ptr %out, align 8, !dbg !143, !tbaa !6
  %col81 = load i64, ptr %col, align 8, !dbg !143, !tbaa !6
  %call82 = call i64 @int_to_str(i64 %col81), !dbg !143
  %call83 = call i64 @eng_scat(i64 %out80, i64 %call82), !dbg !143
  store i64 %call83, ptr %out, align 8, !dbg !143, !tbaa !6
  %out84 = load i64, ptr %out, align 8, !dbg !144, !tbaa !6
  %call85 = call i64 @eng_scat(i64 %out84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !144
  store i64 %call85, ptr %out, align 8, !dbg !144, !tbaa !6
  %out86 = load i64, ptr %out, align 8, !dbg !145, !tbaa !6
  %call87 = call i64 @eng_scat(i64 %out86, i64 %call), !dbg !145
  store i64 %call87, ptr %out, align 8, !dbg !145, !tbaa !6
  %out88 = load i64, ptr %out, align 8, !dbg !146, !tbaa !6
  %call89 = call i64 @eng_scat(i64 %out88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !146
  store i64 %call89, ptr %out, align 8, !dbg !146, !tbaa !6
  %out90 = load i64, ptr %out, align 8, !dbg !147, !tbaa !6
  %call91 = call i64 @eng_scat(i64 %out90, i64 %call), !dbg !147
  store i64 %call91, ptr %out, align 8, !dbg !147, !tbaa !6
  %out92 = load i64, ptr %out, align 8, !dbg !148, !tbaa !6
  %call93 = call i64 @eng_scat(i64 %out92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !148
  store i64 %call93, ptr %out, align 8, !dbg !148, !tbaa !6
  %out94 = load i64, ptr %out, align 8, !dbg !149, !tbaa !6
  %call95 = call i64 @eng_scat(i64 %out94, i64 %call), !dbg !149
  store i64 %call95, ptr %out, align 8, !dbg !149, !tbaa !6
  %out96 = load i64, ptr %out, align 8, !dbg !150, !tbaa !6
  %call97 = call i64 @eng_scat(i64 %out96, i64 %call6), !dbg !150
  store i64 %call97, ptr %out, align 8, !dbg !150, !tbaa !6
  %out98 = load i64, ptr %out, align 8, !dbg !151, !tbaa !6
  %call99 = call i64 @eng_scat(i64 %out98, i64 %call), !dbg !151
  store i64 %call99, ptr %out, align 8, !dbg !151, !tbaa !6
  %out100 = load i64, ptr %out, align 8, !dbg !39, !tbaa !6
  %call101 = call i64 @eng_scat(i64 %out100, i64 %call2), !dbg !39
  store i64 %call101, ptr %out, align 8, !dbg !39, !tbaa !6
  %out102 = load i64, ptr %out, align 8, !dbg !39, !tbaa !6
  %call103 = call i64 @eprintln(i64 %out102), !dbg !39
  ret i64 %call103, !dbg !39
}

define internal i64 @emit_diag(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !152 {
entry:
  %file = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %file, align 8, !dbg !39
  %line = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %line, align 8, !dbg !39
  %col = alloca i64, align 8, !dbg !39
  store i64 %2, ptr %col, align 8, !dbg !39
  %sev = alloca i64, align 8, !dbg !39
  store i64 %3, ptr %sev, align 8, !dbg !39
  %rule = alloca i64, align 8, !dbg !39
  store i64 %4, ptr %rule, align 8, !dbg !39
  %msg = alloca i64, align 8, !dbg !39
  store i64 %5, ptr %msg, align 8, !dbg !39
  %format = alloca i64, align 8, !dbg !39
  store i64 %6, ptr %format, align 8, !dbg !39
  %format1 = load i64, ptr %format, align 8, !dbg !39, !tbaa !6
  %eq = icmp eq i64 %format1, 1, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %file2 = load i64, ptr %file, align 8, !dbg !39, !tbaa !6
  %line3 = load i64, ptr %line, align 8, !dbg !39, !tbaa !6
  %col4 = load i64, ptr %col, align 8, !dbg !39, !tbaa !6
  %sev5 = load i64, ptr %sev, align 8, !dbg !39, !tbaa !6
  %rule6 = load i64, ptr %rule, align 8, !dbg !39, !tbaa !6
  %msg7 = load i64, ptr %msg, align 8, !dbg !39, !tbaa !6
  %call = call i64 @emit_json(i64 %file2, i64 %line3, i64 %col4, i64 %sev5, i64 %rule6, i64 %msg7), !dbg !39
  br label %merge, !dbg !39

else:                                             ; preds = %entry
  %file8 = load i64, ptr %file, align 8, !dbg !39, !tbaa !6
  %line9 = load i64, ptr %line, align 8, !dbg !39, !tbaa !6
  %col10 = load i64, ptr %col, align 8, !dbg !39, !tbaa !6
  %sev11 = load i64, ptr %sev, align 8, !dbg !39, !tbaa !6
  %rule12 = load i64, ptr %rule, align 8, !dbg !39, !tbaa !6
  %msg13 = load i64, ptr %msg, align 8, !dbg !39, !tbaa !6
  %call14 = call i64 @emit_text(i64 %file8, i64 %line9, i64 %col10, i64 %sev11, i64 %rule12, i64 %msg13), !dbg !39
  br label %merge, !dbg !39

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ %call14, %else ], !dbg !39
  ret i64 %ifval, !dbg !39
}

define internal i64 @digit_char(i64 %0) !dbg !153 {
entry:
  %d = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %d, align 8, !dbg !65
  %d1 = load i64, ptr %d, align 8, !dbg !65, !tbaa !6
  %eq = icmp eq i64 %d1, 0, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !154

else:                                             ; preds = %entry
  br label %merge, !dbg !154

merge:                                            ; preds = %else
  %d2 = load i64, ptr %d, align 8, !dbg !154, !tbaa !6
  %eq3 = icmp eq i64 %d2, 1, !dbg !154
  %eq.i644 = zext i1 %eq3 to i64, !dbg !154
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !154
  br i1 %cond5, label %then6, label %else7, !dbg !154

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !155

else7:                                            ; preds = %merge
  br label %merge8, !dbg !155

merge8:                                           ; preds = %else7
  %d9 = load i64, ptr %d, align 8, !dbg !155, !tbaa !6
  %eq10 = icmp eq i64 %d9, 2, !dbg !155
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !155
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !155
  br i1 %cond12, label %then13, label %else14, !dbg !155

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !156

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !156

merge15:                                          ; preds = %else14
  %d16 = load i64, ptr %d, align 8, !dbg !156, !tbaa !6
  %eq17 = icmp eq i64 %d16, 3, !dbg !156
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !156
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !156
  br i1 %cond19, label %then20, label %else21, !dbg !156

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !157

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !157

merge22:                                          ; preds = %else21
  %d23 = load i64, ptr %d, align 8, !dbg !157, !tbaa !6
  %eq24 = icmp eq i64 %d23, 4, !dbg !157
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !157
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !157
  br i1 %cond26, label %then27, label %else28, !dbg !157

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !158

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !158

merge29:                                          ; preds = %else28
  %d30 = load i64, ptr %d, align 8, !dbg !158, !tbaa !6
  %eq31 = icmp eq i64 %d30, 5, !dbg !158
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !158
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !158
  br i1 %cond33, label %then34, label %else35, !dbg !158

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !159

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !159

merge36:                                          ; preds = %else35
  %d37 = load i64, ptr %d, align 8, !dbg !159, !tbaa !6
  %eq38 = icmp eq i64 %d37, 6, !dbg !159
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !159
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !159
  br i1 %cond40, label %then41, label %else42, !dbg !159

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !160

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !160

merge43:                                          ; preds = %else42
  %d44 = load i64, ptr %d, align 8, !dbg !160, !tbaa !6
  %eq45 = icmp eq i64 %d44, 7, !dbg !160
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !160
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !160
  br i1 %cond47, label %then48, label %else49, !dbg !160

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !161

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !161

merge50:                                          ; preds = %else49
  %d51 = load i64, ptr %d, align 8, !dbg !161, !tbaa !6
  %eq52 = icmp eq i64 %d51, 8, !dbg !161
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !161
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !161
  br i1 %cond54, label %then55, label %else56, !dbg !161

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !162

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !162

merge57:                                          ; preds = %else56
  %d58 = load i64, ptr %d, align 8, !dbg !162, !tbaa !6
  %eq59 = icmp eq i64 %d58, 9, !dbg !162
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !162
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !162
  br i1 %cond61, label %then62, label %else63, !dbg !162

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !163

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !163

merge64:                                          ; preds = %else63
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !164
}

define internal i64 @rule_enabled(i64 %0, i64 %1, i64 %2) !dbg !165 {
entry:
  %rule_sev = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %rule_sev, align 8, !dbg !164
  %rule_cat = alloca i64, align 8, !dbg !164
  store i64 %1, ptr %rule_cat, align 8, !dbg !164
  %profile = alloca i64, align 8, !dbg !164
  store i64 %2, ptr %profile, align 8, !dbg !164
  %profile1 = load i64, ptr %profile, align 8, !dbg !164, !tbaa !6
  %eq = icmp eq i64 %profile1, 1, !dbg !164
  %eq.i64 = zext i1 %eq to i64, !dbg !164
  %cond = trunc i64 %eq.i64 to i1, !dbg !164
  br i1 %cond, label %then, label %else, !dbg !164

then:                                             ; preds = %entry
  ret i64 1, !dbg !166

else:                                             ; preds = %entry
  br label %merge, !dbg !166

merge:                                            ; preds = %else
  %profile2 = load i64, ptr %profile, align 8, !dbg !166, !tbaa !6
  %eq3 = icmp eq i64 %profile2, 3, !dbg !166
  %eq.i644 = zext i1 %eq3 to i64, !dbg !166
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !166
  br i1 %cond5, label %then6, label %else7, !dbg !166

then6:                                            ; preds = %merge
  %rule_sev9 = load i64, ptr %rule_sev, align 8, !dbg !166, !tbaa !6
  %eq10 = icmp eq i64 %rule_sev9, 3, !dbg !166
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !166
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !166
  br i1 %cond12, label %then13, label %else14, !dbg !166

else7:                                            ; preds = %merge
  br label %merge8, !dbg !167

merge8:                                           ; preds = %else7
  %profile16 = load i64, ptr %profile, align 8, !dbg !167, !tbaa !6
  %eq17 = icmp eq i64 %profile16, 2, !dbg !167
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !167
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !167
  br i1 %cond19, label %then20, label %else21, !dbg !167

then13:                                           ; preds = %then6
  ret i64 1, !dbg !168

else14:                                           ; preds = %then6
  br label %merge15, !dbg !168

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !167

then20:                                           ; preds = %merge8
  %rule_cat23 = load i64, ptr %rule_cat, align 8, !dbg !167, !tbaa !6
  %eq24 = icmp eq i64 %rule_cat23, 0, !dbg !167
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !167
  %or.l = trunc i64 %eq.i6425 to i1, !dbg !167
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !167

else21:                                           ; preds = %merge8
  br label %merge22, !dbg !169

merge22:                                          ; preds = %else21
  %rule_sev40 = load i64, ptr %rule_sev, align 8, !dbg !169, !tbaa !6
  %ge = icmp sge i64 %rule_sev40, 2, !dbg !169
  %ge.i64 = zext i1 %ge to i64, !dbg !169
  %cond41 = trunc i64 %ge.i64 to i1, !dbg !169
  br i1 %cond41, label %then42, label %else43, !dbg !169

or.rhs:                                           ; preds = %then20
  %rule_cat26 = load i64, ptr %rule_cat, align 8, !dbg !167, !tbaa !6
  %eq27 = icmp eq i64 %rule_cat26, 1, !dbg !167
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !167
  br label %or.merge, !dbg !167

or.merge:                                         ; preds = %or.rhs, %then20
  %or = phi i64 [ 1, %then20 ], [ %eq.i6428, %or.rhs ], !dbg !167
  %or.l29 = trunc i64 %or to i1, !dbg !167
  br i1 %or.l29, label %or.merge31, label %or.rhs30, !dbg !167

or.rhs30:                                         ; preds = %or.merge
  %rule_cat32 = load i64, ptr %rule_cat, align 8, !dbg !167, !tbaa !6
  %eq33 = icmp eq i64 %rule_cat32, 5, !dbg !167
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !167
  br label %or.merge31, !dbg !167

or.merge31:                                       ; preds = %or.rhs30, %or.merge
  %or35 = phi i64 [ 1, %or.merge ], [ %eq.i6434, %or.rhs30 ], !dbg !167
  %cond36 = trunc i64 %or35 to i1, !dbg !167
  br i1 %cond36, label %then37, label %else38, !dbg !167

then37:                                           ; preds = %or.merge31
  ret i64 1, !dbg !170

else38:                                           ; preds = %or.merge31
  br label %merge39, !dbg !170

merge39:                                          ; preds = %else38
  ret i64 0, !dbg !169

then42:                                           ; preds = %merge22
  ret i64 1, !dbg !171

else43:                                           ; preds = %merge22
  br label %merge44, !dbg !171

merge44:                                          ; preds = %else43
  ret i64 0, !dbg !172
}

define internal i64 @get_line(i64 %0, i64 %1) !dbg !173 {
entry:
  %source = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %source, align 8, !dbg !172
  %start = alloca i64, align 8, !dbg !172
  store i64 %1, ptr %start, align 8, !dbg !172
  %source1 = load i64, ptr %source, align 8, !dbg !177, !tbaa !6
  %call = call i64 @len(i64 %source1), !dbg !177
  %slen = alloca i64, align 8, !dbg !177
  store i64 %call, ptr %slen, align 8, !dbg !177
    #dbg_declare(ptr %slen, !175, !DIExpression(), !178)
  %end = alloca i64, align 8, !dbg !179
  %start2 = load i64, ptr %start, align 8, !dbg !179, !tbaa !6
  store i64 %start2, ptr %end, align 8, !dbg !179, !tbaa !6
    #dbg_declare(ptr %end, !176, !DIExpression(), !180)
  br label %while.cond, !dbg !181

while.cond:                                       ; preds = %merge, %entry
  %end3 = load i64, ptr %end, align 8, !dbg !181, !tbaa !6
  %lt = icmp slt i64 %end3, %call, !dbg !181
  %lt.i64 = zext i1 %lt to i64, !dbg !181
  %cond = trunc i64 %lt.i64 to i1, !dbg !181
  br i1 %cond, label %while.body, label %while.end, !dbg !181

while.body:                                       ; preds = %while.cond
  %source4 = load i64, ptr %source, align 8, !dbg !181, !tbaa !6
  %end5 = load i64, ptr %end, align 8, !dbg !181, !tbaa !6
  %chr = call i64 @byte_at(i64 %source4, i64 %end5), !dbg !181
  %eq = icmp eq i64 %chr, 10, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond6, label %then, label %else, !dbg !181

while.end:                                        ; preds = %while.cond
  %source12 = load i64, ptr %source, align 8, !dbg !182, !tbaa !6
  %start13 = load i64, ptr %start, align 8, !dbg !182, !tbaa !6
  %call14 = call i64 @slice(i64 %source12, i64 %start13, i64 %call), !dbg !182
  ret i64 %call14, !dbg !182

then:                                             ; preds = %while.body
  %source7 = load i64, ptr %source, align 8, !dbg !183, !tbaa !6
  %start8 = load i64, ptr %start, align 8, !dbg !183, !tbaa !6
  %end9 = load i64, ptr %end, align 8, !dbg !183, !tbaa !6
  %call10 = call i64 @slice(i64 %source7, i64 %start8, i64 %end9), !dbg !183
  ret i64 %call10, !dbg !183

else:                                             ; preds = %while.body
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %end11 = load i64, ptr %end, align 8, !dbg !184, !tbaa !6
  %add = add i64 %end11, 1, !dbg !184
  store i64 %add, ptr %end, align 8, !dbg !184, !tbaa !6
  br label %while.cond, !dbg !184
}

define internal i64 @leading_ws(i64 %0) !dbg !185 {
entry:
  %line = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %line, align 8, !dbg !182
  %i = alloca i64, align 8, !dbg !188
  store i64 0, ptr %i, align 8, !dbg !188, !tbaa !6
    #dbg_declare(ptr %i, !187, !DIExpression(), !189)
  br label %while.cond, !dbg !190

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !190, !tbaa !6
  %line2 = load i64, ptr %line, align 8, !dbg !190, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !190
  %lt = icmp slt i64 %i1, %call, !dbg !190
  %lt.i64 = zext i1 %lt to i64, !dbg !190
  %cond = trunc i64 %lt.i64 to i1, !dbg !190
  br i1 %cond, label %while.body, label %while.end, !dbg !190

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !190, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !190, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !190
  %ne = icmp ne i64 %chr, 32, !dbg !190
  %ne.i64 = zext i1 %ne to i64, !dbg !190
  %and.l = trunc i64 %ne.i64 to i1, !dbg !190
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !190

while.end:                                        ; preds = %while.cond
  %i13 = load i64, ptr %i, align 8, !dbg !191, !tbaa !6
  ret i64 %i13, !dbg !191

and.rhs:                                          ; preds = %while.body
  %line5 = load i64, ptr %line, align 8, !dbg !190, !tbaa !6
  %i6 = load i64, ptr %i, align 8, !dbg !190, !tbaa !6
  %chr7 = call i64 @byte_at(i64 %line5, i64 %i6), !dbg !190
  %ne8 = icmp ne i64 %chr7, 9, !dbg !190
  %ne.i649 = zext i1 %ne8 to i64, !dbg !190
  %and.r = trunc i64 %ne.i649 to i1, !dbg !190
  br label %and.merge, !dbg !190

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i649, %and.rhs ], !dbg !190
  %cond10 = trunc i64 %and to i1, !dbg !190
  br i1 %cond10, label %then, label %else, !dbg !190

then:                                             ; preds = %and.merge
  %i11 = load i64, ptr %i, align 8, !dbg !192, !tbaa !6
  ret i64 %i11, !dbg !192

else:                                             ; preds = %and.merge
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !193, !tbaa !6
  %add = add i64 %i12, 1, !dbg !193
  store i64 %add, ptr %i, align 8, !dbg !193, !tbaa !6
  br label %while.cond, !dbg !193
}

define internal i64 @is_blank(i64 %0) !dbg !194 {
entry:
  %line = alloca i64, align 8, !dbg !191
  store i64 %0, ptr %line, align 8, !dbg !191
  %line1 = load i64, ptr %line, align 8, !dbg !195, !tbaa !6
  %call = call i64 @leading_ws(i64 %line1), !dbg !195
  %line2 = load i64, ptr %line, align 8, !dbg !195, !tbaa !6
  %call3 = call i64 @len(i64 %line2), !dbg !195
  %eq = icmp eq i64 %call, %call3, !dbg !195
  %eq.i64 = zext i1 %eq to i64, !dbg !195
  ret i64 %eq.i64, !dbg !195
}

define internal i64 @has_trailing_ws(i64 %0) !dbg !196 {
entry:
  %line = alloca i64, align 8, !dbg !195
  store i64 %0, ptr %line, align 8, !dbg !195
  %line1 = load i64, ptr %line, align 8, !dbg !200, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !200
  %llen = alloca i64, align 8, !dbg !200
  store i64 %call, ptr %llen, align 8, !dbg !200
    #dbg_declare(ptr %llen, !198, !DIExpression(), !201)
  %eq = icmp eq i64 %call, 0, !dbg !200
  %eq.i64 = zext i1 %eq to i64, !dbg !200
  %cond = trunc i64 %eq.i64 to i1, !dbg !200
  br i1 %cond, label %then, label %else, !dbg !200

then:                                             ; preds = %entry
  ret i64 0, !dbg !202

else:                                             ; preds = %entry
  br label %merge, !dbg !202

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !203, !tbaa !6
  %sub = sub i64 %call, 1, !dbg !203
  %chr = call i64 @byte_at(i64 %line2, i64 %sub), !dbg !203
  %last = alloca i64, align 8, !dbg !203
  store i64 %chr, ptr %last, align 8, !dbg !203
    #dbg_declare(ptr %last, !199, !DIExpression(), !204)
  %eq3 = icmp eq i64 %chr, 32, !dbg !203
  %eq.i644 = zext i1 %eq3 to i64, !dbg !203
  %or.l = trunc i64 %eq.i644 to i1, !dbg !203
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !203

or.rhs:                                           ; preds = %merge
  %eq5 = icmp eq i64 %chr, 9, !dbg !203
  %eq.i646 = zext i1 %eq5 to i64, !dbg !203
  br label %or.merge, !dbg !203

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i646, %or.rhs ], !dbg !203
  %or.l7 = trunc i64 %or to i1, !dbg !203
  br i1 %or.l7, label %or.merge9, label %or.rhs8, !dbg !203

or.rhs8:                                          ; preds = %or.merge
  %eq10 = icmp eq i64 %chr, 13, !dbg !203
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !203
  br label %or.merge9, !dbg !203

or.merge9:                                        ; preds = %or.rhs8, %or.merge
  %or12 = phi i64 [ 1, %or.merge ], [ %eq.i6411, %or.rhs8 ], !dbg !203
  %cond13 = trunc i64 %or12 to i1, !dbg !203
  br i1 %cond13, label %then14, label %else15, !dbg !203

then14:                                           ; preds = %or.merge9
  ret i64 1, !dbg !205

else15:                                           ; preds = %or.merge9
  br label %merge16, !dbg !205

merge16:                                          ; preds = %else15
  ret i64 0, !dbg !206
}

define internal i64 @trimmed_starts_with(i64 %0, i64 %1) !dbg !207 {
entry:
  %line = alloca i64, align 8, !dbg !206
  store i64 %0, ptr %line, align 8, !dbg !206
  %prefix = alloca i64, align 8, !dbg !206
  store i64 %1, ptr %prefix, align 8, !dbg !206
  %line1 = load i64, ptr %line, align 8, !dbg !213, !tbaa !6
  %call = call i64 @leading_ws(i64 %line1), !dbg !213
  %ws = alloca i64, align 8, !dbg !213
  store i64 %call, ptr %ws, align 8, !dbg !213
    #dbg_declare(ptr %ws, !209, !DIExpression(), !214)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !215, !tbaa !6
  %call3 = call i64 @len(i64 %prefix2), !dbg !215
  %plen = alloca i64, align 8, !dbg !215
  store i64 %call3, ptr %plen, align 8, !dbg !215
    #dbg_declare(ptr %plen, !210, !DIExpression(), !216)
  %line4 = load i64, ptr %line, align 8, !dbg !217, !tbaa !6
  %call5 = call i64 @len(i64 %line4), !dbg !217
  %llen = alloca i64, align 8, !dbg !217
  store i64 %call5, ptr %llen, align 8, !dbg !217
    #dbg_declare(ptr %llen, !211, !DIExpression(), !218)
  %add = add i64 %call, %call3, !dbg !217
  %gt = icmp sgt i64 %add, %call5, !dbg !217
  %gt.i64 = zext i1 %gt to i64, !dbg !217
  %cond = trunc i64 %gt.i64 to i1, !dbg !217
  br i1 %cond, label %then, label %else, !dbg !217

then:                                             ; preds = %entry
  ret i64 0, !dbg !219

else:                                             ; preds = %entry
  br label %merge, !dbg !219

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !220
  store i64 0, ptr %i, align 8, !dbg !220, !tbaa !6
    #dbg_declare(ptr %i, !212, !DIExpression(), !221)
  br label %while.cond, !dbg !222

while.cond:                                       ; preds = %merge17, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !222, !tbaa !6
  %lt = icmp slt i64 %i6, %call3, !dbg !222
  %lt.i64 = zext i1 %lt to i64, !dbg !222
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !222
  br i1 %cond7, label %while.body, label %while.end, !dbg !222

while.body:                                       ; preds = %while.cond
  %line8 = load i64, ptr %line, align 8, !dbg !222, !tbaa !6
  %i9 = load i64, ptr %i, align 8, !dbg !222, !tbaa !6
  %add10 = add i64 %call, %i9, !dbg !222
  %chr = call i64 @byte_at(i64 %line8, i64 %add10), !dbg !222
  %prefix11 = load i64, ptr %prefix, align 8, !dbg !222, !tbaa !6
  %i12 = load i64, ptr %i, align 8, !dbg !222, !tbaa !6
  %chr13 = call i64 @byte_at(i64 %prefix11, i64 %i12), !dbg !222
  %ne = icmp ne i64 %chr, %chr13, !dbg !222
  %ne.i64 = zext i1 %ne to i64, !dbg !222
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !222
  br i1 %cond14, label %then15, label %else16, !dbg !222

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !223

then15:                                           ; preds = %while.body
  ret i64 0, !dbg !224

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !224

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !225, !tbaa !6
  %add19 = add i64 %i18, 1, !dbg !225
  store i64 %add19, ptr %i, align 8, !dbg !225, !tbaa !6
  br label %while.cond, !dbg !225
}

define internal i64 @contains_from(i64 %0, i64 %1, i64 %2) !dbg !226 {
entry:
  %line = alloca i64, align 8, !dbg !223
  store i64 %0, ptr %line, align 8, !dbg !223
  %substr = alloca i64, align 8, !dbg !223
  store i64 %1, ptr %substr, align 8, !dbg !223
  %from = alloca i64, align 8, !dbg !223
  store i64 %2, ptr %from, align 8, !dbg !223
  %line1 = load i64, ptr %line, align 8, !dbg !233, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !233
  %llen = alloca i64, align 8, !dbg !233
  store i64 %call, ptr %llen, align 8, !dbg !233
    #dbg_declare(ptr %llen, !228, !DIExpression(), !234)
  %substr2 = load i64, ptr %substr, align 8, !dbg !235, !tbaa !6
  %call3 = call i64 @len(i64 %substr2), !dbg !235
  %slen = alloca i64, align 8, !dbg !235
  store i64 %call3, ptr %slen, align 8, !dbg !235
    #dbg_declare(ptr %slen, !229, !DIExpression(), !236)
  %eq = icmp eq i64 %call3, 0, !dbg !235
  %eq.i64 = zext i1 %eq to i64, !dbg !235
  %cond = trunc i64 %eq.i64 to i1, !dbg !235
  br i1 %cond, label %then, label %else, !dbg !235

then:                                             ; preds = %entry
  ret i64 1, !dbg !237

else:                                             ; preds = %entry
  br label %merge, !dbg !237

merge:                                            ; preds = %else
  %from4 = load i64, ptr %from, align 8, !dbg !237, !tbaa !6
  %add = add i64 %from4, %call3, !dbg !237
  %gt = icmp sgt i64 %add, %call, !dbg !237
  %gt.i64 = zext i1 %gt to i64, !dbg !237
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !237
  br i1 %cond5, label %then6, label %else7, !dbg !237

then6:                                            ; preds = %merge
  ret i64 0, !dbg !238

else7:                                            ; preds = %merge
  br label %merge8, !dbg !238

merge8:                                           ; preds = %else7
  %i = alloca i64, align 8, !dbg !239
  %from9 = load i64, ptr %from, align 8, !dbg !239, !tbaa !6
  store i64 %from9, ptr %i, align 8, !dbg !239, !tbaa !6
    #dbg_declare(ptr %i, !230, !DIExpression(), !240)
  br label %while.cond, !dbg !241

while.cond:                                       ; preds = %merge34, %merge8
  %i10 = load i64, ptr %i, align 8, !dbg !241, !tbaa !6
  %sub = sub i64 %call, %call3, !dbg !241
  %le = icmp sle i64 %i10, %sub, !dbg !241
  %le.i64 = zext i1 %le to i64, !dbg !241
  %cond11 = trunc i64 %le.i64 to i1, !dbg !241
  br i1 %cond11, label %while.body, label %while.end, !dbg !241

while.body:                                       ; preds = %while.cond
  %matched = alloca i64, align 8, !dbg !242
  store i64 1, ptr %matched, align 8, !dbg !242, !tbaa !6
    #dbg_declare(ptr %matched, !231, !DIExpression(), !243)
  %j = alloca i64, align 8, !dbg !244
  store i64 0, ptr %j, align 8, !dbg !244, !tbaa !6
    #dbg_declare(ptr %j, !232, !DIExpression(), !245)
  br label %while.cond12, !dbg !246

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !247

while.cond12:                                     ; preds = %merge27, %while.body
  %j15 = load i64, ptr %j, align 8, !dbg !246, !tbaa !6
  %lt = icmp slt i64 %j15, %call3, !dbg !246
  %lt.i64 = zext i1 %lt to i64, !dbg !246
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !246
  br i1 %cond16, label %while.body13, label %while.end14, !dbg !246

while.body13:                                     ; preds = %while.cond12
  %line17 = load i64, ptr %line, align 8, !dbg !246, !tbaa !6
  %i18 = load i64, ptr %i, align 8, !dbg !246, !tbaa !6
  %j19 = load i64, ptr %j, align 8, !dbg !246, !tbaa !6
  %add20 = add i64 %i18, %j19, !dbg !246
  %chr = call i64 @byte_at(i64 %line17, i64 %add20), !dbg !246
  %substr21 = load i64, ptr %substr, align 8, !dbg !246, !tbaa !6
  %j22 = load i64, ptr %j, align 8, !dbg !246, !tbaa !6
  %chr23 = call i64 @byte_at(i64 %substr21, i64 %j22), !dbg !246
  %ne = icmp ne i64 %chr, %chr23, !dbg !246
  %ne.i64 = zext i1 %ne to i64, !dbg !246
  %cond24 = trunc i64 %ne.i64 to i1, !dbg !246
  br i1 %cond24, label %then25, label %else26, !dbg !246

while.end14:                                      ; preds = %while.cond12
  %matched30 = load i64, ptr %matched, align 8, !dbg !248, !tbaa !6
  %cond31 = trunc i64 %matched30 to i1, !dbg !248
  br i1 %cond31, label %then32, label %else33, !dbg !248

then25:                                           ; preds = %while.body13
  store i64 0, ptr %matched, align 8, !dbg !249, !tbaa !6
  store i64 %call3, ptr %j, align 8, !dbg !250, !tbaa !6
  br label %merge27, !dbg !250

else26:                                           ; preds = %while.body13
  %j28 = load i64, ptr %j, align 8, !dbg !248, !tbaa !6
  %add29 = add i64 %j28, 1, !dbg !248
  store i64 %add29, ptr %j, align 8, !dbg !248, !tbaa !6
  br label %merge27, !dbg !248

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %call3, %then25 ], [ %add29, %else26 ], !dbg !248
  br label %while.cond12, !dbg !248

then32:                                           ; preds = %while.end14
  ret i64 1, !dbg !251

else33:                                           ; preds = %while.end14
  br label %merge34, !dbg !251

merge34:                                          ; preds = %else33
  %i35 = load i64, ptr %i, align 8, !dbg !252, !tbaa !6
  %add36 = add i64 %i35, 1, !dbg !252
  store i64 %add36, ptr %i, align 8, !dbg !252, !tbaa !6
  br label %while.cond, !dbg !252
}

define internal i64 @line_contains(i64 %0, i64 %1) !dbg !253 {
entry:
  %line = alloca i64, align 8, !dbg !247
  store i64 %0, ptr %line, align 8, !dbg !247
  %substr = alloca i64, align 8, !dbg !247
  store i64 %1, ptr %substr, align 8, !dbg !247
  %line1 = load i64, ptr %line, align 8, !dbg !254, !tbaa !6
  %substr2 = load i64, ptr %substr, align 8, !dbg !254, !tbaa !6
  %call = call i64 @contains_from(i64 %line1, i64 %substr2, i64 0), !dbg !254
  ret i64 %call, !dbg !254
}

define internal i64 @trimmed_eq(i64 %0, i64 %1) !dbg !255 {
entry:
  %line = alloca i64, align 8, !dbg !254
  store i64 %0, ptr %line, align 8, !dbg !254
  %target = alloca i64, align 8, !dbg !254
  store i64 %1, ptr %target, align 8, !dbg !254
  %line1 = load i64, ptr %line, align 8, !dbg !259, !tbaa !6
  %call = call i64 @leading_ws(i64 %line1), !dbg !259
  %ws = alloca i64, align 8, !dbg !259
  store i64 %call, ptr %ws, align 8, !dbg !259
    #dbg_declare(ptr %ws, !257, !DIExpression(), !260)
  %line2 = load i64, ptr %line, align 8, !dbg !261, !tbaa !6
  %line3 = load i64, ptr %line, align 8, !dbg !261, !tbaa !6
  %call4 = call i64 @len(i64 %line3), !dbg !261
  %call5 = call i64 @slice(i64 %line2, i64 %call, i64 %call4), !dbg !261
  %content = alloca i64, align 8, !dbg !261
  store i64 %call5, ptr %content, align 8, !dbg !261
    #dbg_declare(ptr %content, !258, !DIExpression(), !262)
  %target6 = load i64, ptr %target, align 8, !dbg !263, !tbaa !6
  %streq = call i64 @str_eq(i64 %call5, i64 %target6), !dbg !263
  ret i64 %streq, !dbg !263
}

declare i64 @str_eq(i64, i64)

define internal i64 @is_return_line(i64 %0) !dbg !264 {
entry:
  %line = alloca i64, align 8, !dbg !263
  store i64 %0, ptr %line, align 8, !dbg !263
  %line1 = load i64, ptr %line, align 8, !dbg !263, !tbaa !6
  %call = call i64 @trimmed_starts_with(i64 %line1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !263
  %cond = trunc i64 %call to i1, !dbg !263
  br i1 %cond, label %then, label %else, !dbg !263

then:                                             ; preds = %entry
  ret i64 1, !dbg !265

else:                                             ; preds = %entry
  br label %merge, !dbg !265

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !265, !tbaa !6
  %call3 = call i64 @trimmed_eq(i64 %line2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !265
  %cond4 = trunc i64 %call3 to i1, !dbg !265
  br i1 %cond4, label %then5, label %else6, !dbg !265

then5:                                            ; preds = %merge
  ret i64 1, !dbg !266

else6:                                            ; preds = %merge
  br label %merge7, !dbg !266

merge7:                                           ; preds = %else6
  ret i64 0, !dbg !267
}

define internal i64 @is_close_brace(i64 %0) !dbg !268 {
entry:
  %line = alloca i64, align 8, !dbg !267
  store i64 %0, ptr %line, align 8, !dbg !267
  %line1 = load i64, ptr %line, align 8, !dbg !269, !tbaa !6
  %call = call i64 @trimmed_eq(i64 %line1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !269
  ret i64 %call, !dbg !269
}

define internal i64 @count_lines(i64 %0) !dbg !270 {
entry:
  %source = alloca i64, align 8, !dbg !269
  store i64 %0, ptr %source, align 8, !dbg !269
  %source1 = load i64, ptr %source, align 8, !dbg !275, !tbaa !6
  %call = call i64 @len(i64 %source1), !dbg !275
  %slen = alloca i64, align 8, !dbg !275
  store i64 %call, ptr %slen, align 8, !dbg !275
    #dbg_declare(ptr %slen, !272, !DIExpression(), !276)
  %eq = icmp eq i64 %call, 0, !dbg !275
  %eq.i64 = zext i1 %eq to i64, !dbg !275
  %cond = trunc i64 %eq.i64 to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

then:                                             ; preds = %entry
  ret i64 0, !dbg !277

else:                                             ; preds = %entry
  br label %merge, !dbg !277

merge:                                            ; preds = %else
  %count = alloca i64, align 8, !dbg !278
  store i64 0, ptr %count, align 8, !dbg !278, !tbaa !6
    #dbg_declare(ptr %count, !273, !DIExpression(), !279)
  %i = alloca i64, align 8, !dbg !280
  store i64 0, ptr %i, align 8, !dbg !280, !tbaa !6
    #dbg_declare(ptr %i, !274, !DIExpression(), !281)
  br label %while.cond, !dbg !282

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !282, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !282
  %lt.i64 = zext i1 %lt to i64, !dbg !282
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !282
  br i1 %cond3, label %while.body, label %while.end, !dbg !282

while.body:                                       ; preds = %while.cond
  %source4 = load i64, ptr %source, align 8, !dbg !282, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !282, !tbaa !6
  %chr = call i64 @byte_at(i64 %source4, i64 %i5), !dbg !282
  %eq6 = icmp eq i64 %chr, 10, !dbg !282
  %eq.i647 = zext i1 %eq6 to i64, !dbg !282
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !282
  br i1 %cond8, label %then9, label %else10, !dbg !282

while.end:                                        ; preds = %while.cond
  %source15 = load i64, ptr %source, align 8, !dbg !283, !tbaa !6
  %sub = sub i64 %call, 1, !dbg !283
  %chr16 = call i64 @byte_at(i64 %source15, i64 %sub), !dbg !283
  %ne = icmp ne i64 %chr16, 10, !dbg !283
  %ne.i64 = zext i1 %ne to i64, !dbg !283
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !283
  br i1 %cond17, label %then18, label %else19, !dbg !283

then9:                                            ; preds = %while.body
  %count12 = load i64, ptr %count, align 8, !dbg !284, !tbaa !6
  %add = add i64 %count12, 1, !dbg !284
  store i64 %add, ptr %count, align 8, !dbg !284, !tbaa !6
  br label %merge11, !dbg !284

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !284

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %add, %then9 ], [ 0, %else10 ], !dbg !284
  %i13 = load i64, ptr %i, align 8, !dbg !283, !tbaa !6
  %add14 = add i64 %i13, 1, !dbg !283
  store i64 %add14, ptr %i, align 8, !dbg !283, !tbaa !6
  br label %while.cond, !dbg !283

then18:                                           ; preds = %while.end
  %count21 = load i64, ptr %count, align 8, !dbg !285, !tbaa !6
  %add22 = add i64 %count21, 1, !dbg !285
  store i64 %add22, ptr %count, align 8, !dbg !285, !tbaa !6
  br label %merge20, !dbg !285

else19:                                           ; preds = %while.end
  br label %merge20, !dbg !285

merge20:                                          ; preds = %else19, %then18
  %ifval23 = phi i64 [ %add22, %then18 ], [ 0, %else19 ], !dbg !285
  %count24 = load i64, ptr %count, align 8, !dbg !286, !tbaa !6
  ret i64 %count24, !dbg !286
}

define internal i64 @find_line_comment(i64 %0) !dbg !287 {
entry:
  %line = alloca i64, align 8, !dbg !286
  store i64 %0, ptr %line, align 8, !dbg !286
  %line1 = load i64, ptr %line, align 8, !dbg !292, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !292
  %llen = alloca i64, align 8, !dbg !292
  store i64 %call, ptr %llen, align 8, !dbg !292
    #dbg_declare(ptr %llen, !289, !DIExpression(), !293)
  %in_string = alloca i64, align 8, !dbg !294
  store i64 0, ptr %in_string, align 8, !dbg !294, !tbaa !6
    #dbg_declare(ptr %in_string, !290, !DIExpression(), !295)
  %i = alloca i64, align 8, !dbg !296
  store i64 0, ptr %i, align 8, !dbg !296, !tbaa !6
    #dbg_declare(ptr %i, !291, !DIExpression(), !297)
  br label %while.cond, !dbg !298

while.cond:                                       ; preds = %merge25, %then, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !298, !tbaa !6
  %sub = sub i64 %call, 1, !dbg !298
  %lt = icmp slt i64 %i2, %sub, !dbg !298
  %lt.i64 = zext i1 %lt to i64, !dbg !298
  %cond = trunc i64 %lt.i64 to i1, !dbg !298
  br i1 %cond, label %while.body, label %while.end, !dbg !298

while.body:                                       ; preds = %while.cond
  %in_string3 = load i64, ptr %in_string, align 8, !dbg !298, !tbaa !6
  %and.l = trunc i64 %in_string3 to i1, !dbg !298
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !298

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !299

and.rhs:                                          ; preds = %while.body
  %line4 = load i64, ptr %line, align 8, !dbg !298, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !298, !tbaa !6
  %chr = call i64 @byte_at(i64 %line4, i64 %i5), !dbg !298
  %eq = icmp eq i64 %chr, 92, !dbg !298
  %eq.i64 = zext i1 %eq to i64, !dbg !298
  %and.r = trunc i64 %eq.i64 to i1, !dbg !298
  br label %and.merge, !dbg !298

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !298
  %cond6 = trunc i64 %and to i1, !dbg !298
  br i1 %cond6, label %then, label %else, !dbg !298

then:                                             ; preds = %and.merge
  %i7 = load i64, ptr %i, align 8, !dbg !300, !tbaa !6
  %add = add i64 %i7, 2, !dbg !300
  store i64 %add, ptr %i, align 8, !dbg !300, !tbaa !6
  br label %while.cond, !dbg !301

else:                                             ; preds = %and.merge
  br label %merge, !dbg !301

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !301
  %line8 = load i64, ptr %line, align 8, !dbg !301, !tbaa !6
  %i9 = load i64, ptr %i, align 8, !dbg !301, !tbaa !6
  %chr10 = call i64 @byte_at(i64 %line8, i64 %i9), !dbg !301
  %eq11 = icmp eq i64 %chr10, 34, !dbg !301
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !301
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !301
  br i1 %cond13, label %then14, label %else15, !dbg !301

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !301

then14:                                           ; preds = %merge
  %in_string17 = load i64, ptr %in_string, align 8, !dbg !302, !tbaa !6
  %not.cmp = icmp eq i64 %in_string17, 0, !dbg !302
  %not = zext i1 %not.cmp to i64, !dbg !302
  store i64 %not, ptr %in_string, align 8, !dbg !302, !tbaa !6
  br label %merge16, !dbg !302

else15:                                           ; preds = %merge
  br label %merge16, !dbg !302

merge16:                                          ; preds = %else15, %then14
  %ifval18 = phi i64 [ %not, %then14 ], [ 0, %else15 ], !dbg !302
  %in_string19 = load i64, ptr %in_string, align 8, !dbg !302, !tbaa !6
  %not.cmp20 = icmp eq i64 %in_string19, 0, !dbg !302
  %not21 = zext i1 %not.cmp20 to i64, !dbg !302
  %cond22 = trunc i64 %not21 to i1, !dbg !302
  br i1 %cond22, label %then23, label %else24, !dbg !302

then23:                                           ; preds = %merge16
  %line26 = load i64, ptr %line, align 8, !dbg !302, !tbaa !6
  %i27 = load i64, ptr %i, align 8, !dbg !302, !tbaa !6
  %chr28 = call i64 @byte_at(i64 %line26, i64 %i27), !dbg !302
  %eq29 = icmp eq i64 %chr28, 47, !dbg !302
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !302
  %and.l31 = trunc i64 %eq.i6430 to i1, !dbg !302
  br i1 %and.l31, label %and.rhs32, label %and.merge33, !dbg !302

else24:                                           ; preds = %merge16
  br label %merge25, !dbg !303

merge25:                                          ; preds = %else24, %merge45
  %ifval47 = phi i64 [ 0, %merge45 ], [ 0, %else24 ], !dbg !303
  %i48 = load i64, ptr %i, align 8, !dbg !304, !tbaa !6
  %add49 = add i64 %i48, 1, !dbg !304
  store i64 %add49, ptr %i, align 8, !dbg !304, !tbaa !6
  br label %while.cond, !dbg !304

and.rhs32:                                        ; preds = %then23
  %line34 = load i64, ptr %line, align 8, !dbg !302, !tbaa !6
  %i35 = load i64, ptr %i, align 8, !dbg !302, !tbaa !6
  %add36 = add i64 %i35, 1, !dbg !302
  %chr37 = call i64 @byte_at(i64 %line34, i64 %add36), !dbg !302
  %eq38 = icmp eq i64 %chr37, 47, !dbg !302
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !302
  %and.r40 = trunc i64 %eq.i6439 to i1, !dbg !302
  br label %and.merge33, !dbg !302

and.merge33:                                      ; preds = %and.rhs32, %then23
  %and41 = phi i64 [ 0, %then23 ], [ %eq.i6439, %and.rhs32 ], !dbg !302
  %cond42 = trunc i64 %and41 to i1, !dbg !302
  br i1 %cond42, label %then43, label %else44, !dbg !302

then43:                                           ; preds = %and.merge33
  %i46 = load i64, ptr %i, align 8, !dbg !303, !tbaa !6
  ret i64 %i46, !dbg !303

else44:                                           ; preds = %and.merge33
  br label %merge45, !dbg !303

merge45:                                          ; preds = %else44
  br label %merge25, !dbg !303
}

define internal i64 @has_block_comment_start(i64 %0) !dbg !305 {
entry:
  %line = alloca i64, align 8, !dbg !299
  store i64 %0, ptr %line, align 8, !dbg !299
  %line1 = load i64, ptr %line, align 8, !dbg !310, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !310
  %llen = alloca i64, align 8, !dbg !310
  store i64 %call, ptr %llen, align 8, !dbg !310
    #dbg_declare(ptr %llen, !307, !DIExpression(), !311)
  %in_str = alloca i64, align 8, !dbg !312
  store i64 0, ptr %in_str, align 8, !dbg !312, !tbaa !6
    #dbg_declare(ptr %in_str, !308, !DIExpression(), !313)
  %i = alloca i64, align 8, !dbg !314
  store i64 0, ptr %i, align 8, !dbg !314, !tbaa !6
    #dbg_declare(ptr %i, !309, !DIExpression(), !315)
  br label %while.cond, !dbg !316

while.cond:                                       ; preds = %merge25, %then, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !316, !tbaa !6
  %sub = sub i64 %call, 1, !dbg !316
  %lt = icmp slt i64 %i2, %sub, !dbg !316
  %lt.i64 = zext i1 %lt to i64, !dbg !316
  %cond = trunc i64 %lt.i64 to i1, !dbg !316
  br i1 %cond, label %while.body, label %while.end, !dbg !316

while.body:                                       ; preds = %while.cond
  %in_str3 = load i64, ptr %in_str, align 8, !dbg !316, !tbaa !6
  %and.l = trunc i64 %in_str3 to i1, !dbg !316
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !316

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !317

and.rhs:                                          ; preds = %while.body
  %line4 = load i64, ptr %line, align 8, !dbg !316, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !316, !tbaa !6
  %chr = call i64 @byte_at(i64 %line4, i64 %i5), !dbg !316
  %eq = icmp eq i64 %chr, 92, !dbg !316
  %eq.i64 = zext i1 %eq to i64, !dbg !316
  %and.r = trunc i64 %eq.i64 to i1, !dbg !316
  br label %and.merge, !dbg !316

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !316
  %cond6 = trunc i64 %and to i1, !dbg !316
  br i1 %cond6, label %then, label %else, !dbg !316

then:                                             ; preds = %and.merge
  %i7 = load i64, ptr %i, align 8, !dbg !318, !tbaa !6
  %add = add i64 %i7, 2, !dbg !318
  store i64 %add, ptr %i, align 8, !dbg !318, !tbaa !6
  br label %while.cond, !dbg !319

else:                                             ; preds = %and.merge
  br label %merge, !dbg !319

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !319
  %line8 = load i64, ptr %line, align 8, !dbg !319, !tbaa !6
  %i9 = load i64, ptr %i, align 8, !dbg !319, !tbaa !6
  %chr10 = call i64 @byte_at(i64 %line8, i64 %i9), !dbg !319
  %eq11 = icmp eq i64 %chr10, 34, !dbg !319
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !319
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !319
  br i1 %cond13, label %then14, label %else15, !dbg !319

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !319

then14:                                           ; preds = %merge
  %in_str17 = load i64, ptr %in_str, align 8, !dbg !320, !tbaa !6
  %not.cmp = icmp eq i64 %in_str17, 0, !dbg !320
  %not = zext i1 %not.cmp to i64, !dbg !320
  store i64 %not, ptr %in_str, align 8, !dbg !320, !tbaa !6
  br label %merge16, !dbg !320

else15:                                           ; preds = %merge
  br label %merge16, !dbg !320

merge16:                                          ; preds = %else15, %then14
  %ifval18 = phi i64 [ %not, %then14 ], [ 0, %else15 ], !dbg !320
  %in_str19 = load i64, ptr %in_str, align 8, !dbg !320, !tbaa !6
  %not.cmp20 = icmp eq i64 %in_str19, 0, !dbg !320
  %not21 = zext i1 %not.cmp20 to i64, !dbg !320
  %cond22 = trunc i64 %not21 to i1, !dbg !320
  br i1 %cond22, label %then23, label %else24, !dbg !320

then23:                                           ; preds = %merge16
  %line26 = load i64, ptr %line, align 8, !dbg !320, !tbaa !6
  %i27 = load i64, ptr %i, align 8, !dbg !320, !tbaa !6
  %chr28 = call i64 @byte_at(i64 %line26, i64 %i27), !dbg !320
  %eq29 = icmp eq i64 %chr28, 47, !dbg !320
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !320
  %and.l31 = trunc i64 %eq.i6430 to i1, !dbg !320
  br i1 %and.l31, label %and.rhs32, label %and.merge33, !dbg !320

else24:                                           ; preds = %merge16
  br label %merge25, !dbg !321

merge25:                                          ; preds = %else24, %merge45
  %ifval46 = phi i64 [ 0, %merge45 ], [ 0, %else24 ], !dbg !321
  %i47 = load i64, ptr %i, align 8, !dbg !322, !tbaa !6
  %add48 = add i64 %i47, 1, !dbg !322
  store i64 %add48, ptr %i, align 8, !dbg !322, !tbaa !6
  br label %while.cond, !dbg !322

and.rhs32:                                        ; preds = %then23
  %line34 = load i64, ptr %line, align 8, !dbg !320, !tbaa !6
  %i35 = load i64, ptr %i, align 8, !dbg !320, !tbaa !6
  %add36 = add i64 %i35, 1, !dbg !320
  %chr37 = call i64 @byte_at(i64 %line34, i64 %add36), !dbg !320
  %eq38 = icmp eq i64 %chr37, 42, !dbg !320
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !320
  %and.r40 = trunc i64 %eq.i6439 to i1, !dbg !320
  br label %and.merge33, !dbg !320

and.merge33:                                      ; preds = %and.rhs32, %then23
  %and41 = phi i64 [ 0, %then23 ], [ %eq.i6439, %and.rhs32 ], !dbg !320
  %cond42 = trunc i64 %and41 to i1, !dbg !320
  br i1 %cond42, label %then43, label %else44, !dbg !320

then43:                                           ; preds = %and.merge33
  ret i64 1, !dbg !321

else44:                                           ; preds = %and.merge33
  br label %merge45, !dbg !321

merge45:                                          ; preds = %else44
  br label %merge25, !dbg !321
}

define i64 @lint_run_checks(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !323 {
entry:
  %source = alloca i64, align 8, !dbg !317
  store i64 %0, ptr %source, align 8, !dbg !317
  %file_path = alloca i64, align 8, !dbg !317
  store i64 %1, ptr %file_path, align 8, !dbg !317
  %profile = alloca i64, align 8, !dbg !317
  store i64 %2, ptr %profile, align 8, !dbg !317
  %format = alloca i64, align 8, !dbg !317
  store i64 %3, ptr %format, align 8, !dbg !317
  %source1 = load i64, ptr %source, align 8, !dbg !341, !tbaa !6
  %call = call i64 @len(i64 %source1), !dbg !341
  %slen = alloca i64, align 8, !dbg !341
  store i64 %call, ptr %slen, align 8, !dbg !341
    #dbg_declare(ptr %slen, !325, !DIExpression(), !342)
  %diag_count = alloca i64, align 8, !dbg !343
  store i64 0, ptr %diag_count, align 8, !dbg !343, !tbaa !6
    #dbg_declare(ptr %diag_count, !326, !DIExpression(), !344)
  %line_num = alloca i64, align 8, !dbg !345
  store i64 1, ptr %line_num, align 8, !dbg !345, !tbaa !6
    #dbg_declare(ptr %line_num, !327, !DIExpression(), !346)
  %pos = alloca i64, align 8, !dbg !347
  store i64 0, ptr %pos, align 8, !dbg !347, !tbaa !6
    #dbg_declare(ptr %pos, !328, !DIExpression(), !348)
  %prev_was_return = alloca i64, align 8, !dbg !349
  store i64 0, ptr %prev_was_return, align 8, !dbg !349, !tbaa !6
    #dbg_declare(ptr %prev_was_return, !329, !DIExpression(), !350)
  %in_block_comment = alloca i64, align 8, !dbg !351
  store i64 0, ptr %in_block_comment, align 8, !dbg !351, !tbaa !6
    #dbg_declare(ptr %in_block_comment, !330, !DIExpression(), !352)
  br label %while.cond, !dbg !353

while.cond:                                       ; preds = %merge234, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !353, !tbaa !6
  %le = icmp sle i64 %pos2, %call, !dbg !353
  %le.i64 = zext i1 %le to i64, !dbg !353
  %cond = trunc i64 %le.i64 to i1, !dbg !353
  br i1 %cond, label %while.body, label %while.end, !dbg !353

while.body:                                       ; preds = %while.cond
  %source3 = load i64, ptr %source, align 8, !dbg !354, !tbaa !6
  %pos4 = load i64, ptr %pos, align 8, !dbg !354, !tbaa !6
  %call5 = call i64 @get_line(i64 %source3, i64 %pos4), !dbg !354
  %line = alloca i64, align 8, !dbg !354
  store i64 %call5, ptr %line, align 8, !dbg !354
    #dbg_declare(ptr %line, !331, !DIExpression(), !355)
  %call6 = call i64 @len(i64 %call5), !dbg !356
  %llen = alloca i64, align 8, !dbg !356
  store i64 %call6, ptr %llen, align 8, !dbg !356
    #dbg_declare(ptr %llen, !332, !DIExpression(), !357)
  %line_in_block = alloca i64, align 8, !dbg !358
  %in_block_comment7 = load i64, ptr %in_block_comment, align 8, !dbg !358, !tbaa !6
  store i64 %in_block_comment7, ptr %line_in_block, align 8, !dbg !358, !tbaa !6
    #dbg_declare(ptr %line_in_block, !333, !DIExpression(), !359)
  %in_block_comment8 = load i64, ptr %in_block_comment, align 8, !dbg !358, !tbaa !6
  %not.cmp = icmp eq i64 %in_block_comment8, 0, !dbg !358
  %not = zext i1 %not.cmp to i64, !dbg !358
  %cond9 = trunc i64 %not to i1, !dbg !358
  br i1 %cond9, label %then, label %else, !dbg !358

while.end:                                        ; preds = %while.cond
  %source237 = load i64, ptr %source, align 8, !dbg !360, !tbaa !6
  %call238 = call i64 @count_lines(i64 %source237), !dbg !360
  %total_lines = alloca i64, align 8, !dbg !360
  store i64 %call238, ptr %total_lines, align 8, !dbg !360
    #dbg_declare(ptr %total_lines, !338, !DIExpression(), !361)
  %profile239 = load i64, ptr %profile, align 8, !dbg !360, !tbaa !6
  %call240 = call i64 @rule_enabled(i64 1, i64 4, i64 %profile239), !dbg !360
  %cond241 = trunc i64 %call240 to i1, !dbg !360
  br i1 %cond241, label %then242, label %else243, !dbg !360

then:                                             ; preds = %while.body
  %call10 = call i64 @has_block_comment_start(i64 %call5), !dbg !358
  %cond11 = trunc i64 %call10 to i1, !dbg !358
  br i1 %cond11, label %then12, label %else13, !dbg !358

else:                                             ; preds = %while.body
  br label %merge, !dbg !362

merge:                                            ; preds = %else, %merge14
  %ifval15 = phi i64 [ %ifval, %merge14 ], [ 0, %else ], !dbg !362
  %in_block_comment16 = load i64, ptr %in_block_comment, align 8, !dbg !362, !tbaa !6
  %cond17 = trunc i64 %in_block_comment16 to i1, !dbg !362
  br i1 %cond17, label %then18, label %else19, !dbg !362

then12:                                           ; preds = %then
  store i64 1, ptr %in_block_comment, align 8, !dbg !363, !tbaa !6
  store i64 1, ptr %line_in_block, align 8, !dbg !362, !tbaa !6
  br label %merge14, !dbg !362

else13:                                           ; preds = %then
  br label %merge14, !dbg !362

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ 1, %then12 ], [ 0, %else13 ], !dbg !362
  br label %merge, !dbg !362

then18:                                           ; preds = %merge
  %call21 = call i64 @line_contains(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !362
  %cond22 = trunc i64 %call21 to i1, !dbg !362
  br i1 %cond22, label %then23, label %else24, !dbg !362

else19:                                           ; preds = %merge
  br label %merge20, !dbg !364

merge20:                                          ; preds = %else19, %merge25
  %ifval27 = phi i64 [ %ifval26, %merge25 ], [ 0, %else19 ], !dbg !364
  %profile28 = load i64, ptr %profile, align 8, !dbg !364, !tbaa !6
  %call29 = call i64 @rule_enabled(i64 1, i64 3, i64 %profile28), !dbg !364
  %cond30 = trunc i64 %call29 to i1, !dbg !364
  br i1 %cond30, label %then31, label %else32, !dbg !364

then23:                                           ; preds = %then18
  store i64 0, ptr %in_block_comment, align 8, !dbg !364, !tbaa !6
  br label %merge25, !dbg !364

else24:                                           ; preds = %then18
  br label %merge25, !dbg !364

merge25:                                          ; preds = %else24, %then23
  %ifval26 = phi i64 [ 0, %then23 ], [ 0, %else24 ], !dbg !364
  br label %merge20, !dbg !364

then31:                                           ; preds = %merge20
  %line_in_block34 = load i64, ptr %line_in_block, align 8, !dbg !364, !tbaa !6
  %not.cmp35 = icmp eq i64 %line_in_block34, 0, !dbg !364
  %not36 = zext i1 %not.cmp35 to i64, !dbg !364
  %cond37 = trunc i64 %not36 to i1, !dbg !364
  br i1 %cond37, label %then38, label %else39, !dbg !364

else32:                                           ; preds = %merge20
  br label %merge33, !dbg !365

merge33:                                          ; preds = %else32, %merge66
  %ifval85 = phi i64 [ %ifval84, %merge66 ], [ 0, %else32 ], !dbg !365
  %profile86 = load i64, ptr %profile, align 8, !dbg !365, !tbaa !6
  %call87 = call i64 @rule_enabled(i64 2, i64 0, i64 %profile86), !dbg !365
  %cond88 = trunc i64 %call87 to i1, !dbg !365
  br i1 %cond88, label %then89, label %else90, !dbg !365

then38:                                           ; preds = %then31
  %call41 = call i64 @find_line_comment(i64 %call5), !dbg !366
  %cpos = alloca i64, align 8, !dbg !366
  store i64 %call41, ptr %cpos, align 8, !dbg !366
    #dbg_declare(ptr %cpos, !334, !DIExpression(), !367)
  %ge = icmp sge i64 %call41, 0, !dbg !366
  %ge.i64 = zext i1 %ge to i64, !dbg !366
  %cond42 = trunc i64 %ge.i64 to i1, !dbg !366
  br i1 %cond42, label %then43, label %else44, !dbg !366

else39:                                           ; preds = %then31
  br label %merge40, !dbg !368

merge40:                                          ; preds = %else39, %merge45
  %ifval61 = phi i64 [ %ifval60, %merge45 ], [ 0, %else39 ], !dbg !368
  %line_in_block62 = load i64, ptr %line_in_block, align 8, !dbg !368, !tbaa !6
  %cond63 = trunc i64 %line_in_block62 to i1, !dbg !368
  br i1 %cond63, label %then64, label %else65, !dbg !368

then43:                                           ; preds = %then38
  %call46 = call i64 @slice(i64 %call5, i64 %call41, i64 %call6), !dbg !369
  %comment = alloca i64, align 8, !dbg !369
  store i64 %call46, ptr %comment, align 8, !dbg !369
    #dbg_declare(ptr %comment, !335, !DIExpression(), !370)
  %call47 = call i64 @line_contains(i64 %call46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !369
  %or.l = trunc i64 %call47 to i1, !dbg !369
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !369

else44:                                           ; preds = %then38
  br label %merge45, !dbg !368

merge45:                                          ; preds = %else44, %merge52
  %ifval60 = phi i64 [ %ifval59, %merge52 ], [ 0, %else44 ], !dbg !368
  br label %merge40, !dbg !368

or.rhs:                                           ; preds = %then43
  %call48 = call i64 @line_contains(i64 %call46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !369
  br label %or.merge, !dbg !369

or.merge:                                         ; preds = %or.rhs, %then43
  %or = phi i64 [ 1, %then43 ], [ %call48, %or.rhs ], !dbg !369
  %cond49 = trunc i64 %or to i1, !dbg !369
  br i1 %cond49, label %then50, label %else51, !dbg !369

then50:                                           ; preds = %or.merge
  %file_path53 = load i64, ptr %file_path, align 8, !dbg !369, !tbaa !6
  %line_num54 = load i64, ptr %line_num, align 8, !dbg !369, !tbaa !6
  %add = add i64 %call41, 1, !dbg !369
  %format55 = load i64, ptr %format, align 8, !dbg !369, !tbaa !6
  %call56 = call i64 @emit_diag(i64 %file_path53, i64 %line_num54, i64 %add, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %format55), !dbg !369
  %diag_count57 = load i64, ptr %diag_count, align 8, !dbg !368, !tbaa !6
  %add58 = add i64 %diag_count57, 1, !dbg !368
  store i64 %add58, ptr %diag_count, align 8, !dbg !368, !tbaa !6
  br label %merge52, !dbg !368

else51:                                           ; preds = %or.merge
  br label %merge52, !dbg !368

merge52:                                          ; preds = %else51, %then50
  %ifval59 = phi i64 [ %add58, %then50 ], [ 0, %else51 ], !dbg !368
  br label %merge45, !dbg !368

then64:                                           ; preds = %merge40
  %call67 = call i64 @line_contains(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !368
  %or.l68 = trunc i64 %call67 to i1, !dbg !368
  br i1 %or.l68, label %or.merge70, label %or.rhs69, !dbg !368

else65:                                           ; preds = %merge40
  br label %merge66, !dbg !365

merge66:                                          ; preds = %else65, %merge76
  %ifval84 = phi i64 [ %ifval83, %merge76 ], [ 0, %else65 ], !dbg !365
  br label %merge33, !dbg !365

or.rhs69:                                         ; preds = %then64
  %call71 = call i64 @line_contains(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !368
  br label %or.merge70, !dbg !368

or.merge70:                                       ; preds = %or.rhs69, %then64
  %or72 = phi i64 [ 1, %then64 ], [ %call71, %or.rhs69 ], !dbg !368
  %cond73 = trunc i64 %or72 to i1, !dbg !368
  br i1 %cond73, label %then74, label %else75, !dbg !368

then74:                                           ; preds = %or.merge70
  %file_path77 = load i64, ptr %file_path, align 8, !dbg !368, !tbaa !6
  %line_num78 = load i64, ptr %line_num, align 8, !dbg !368, !tbaa !6
  %format79 = load i64, ptr %format, align 8, !dbg !368, !tbaa !6
  %call80 = call i64 @emit_diag(i64 %file_path77, i64 %line_num78, i64 1, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 %format79), !dbg !368
  %diag_count81 = load i64, ptr %diag_count, align 8, !dbg !365, !tbaa !6
  %add82 = add i64 %diag_count81, 1, !dbg !365
  store i64 %add82, ptr %diag_count, align 8, !dbg !365, !tbaa !6
  br label %merge76, !dbg !365

else75:                                           ; preds = %or.merge70
  br label %merge76, !dbg !365

merge76:                                          ; preds = %else75, %then74
  %ifval83 = phi i64 [ %add82, %then74 ], [ 0, %else75 ], !dbg !365
  br label %merge66, !dbg !365

then89:                                           ; preds = %merge33
  %prev_was_return92 = load i64, ptr %prev_was_return, align 8, !dbg !365, !tbaa !6
  %cond93 = trunc i64 %prev_was_return92 to i1, !dbg !365
  br i1 %cond93, label %then94, label %else95, !dbg !365

else90:                                           ; preds = %merge33
  br label %merge91, !dbg !371

merge91:                                          ; preds = %else90, %merge96
  %ifval147 = phi i64 [ %ifval146, %merge96 ], [ 0, %else90 ], !dbg !371
  %call148 = call i64 @trimmed_starts_with(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !372
  %or.l149 = trunc i64 %call148 to i1, !dbg !372
  br i1 %or.l149, label %or.merge151, label %or.rhs150, !dbg !372

then94:                                           ; preds = %then89
  %call97 = call i64 @is_blank(i64 %call5), !dbg !365
  %not.cmp98 = icmp eq i64 %call97, 0, !dbg !365
  %not99 = zext i1 %not.cmp98 to i64, !dbg !365
  %and.l = trunc i64 %not99 to i1, !dbg !365
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !365

else95:                                           ; preds = %then89
  br label %merge96, !dbg !371

merge96:                                          ; preds = %else95, %merge106
  %ifval146 = phi i64 [ %ifval145, %merge106 ], [ 0, %else95 ], !dbg !371
  br label %merge91, !dbg !371

and.rhs:                                          ; preds = %then94
  %call100 = call i64 @is_close_brace(i64 %call5), !dbg !365
  %not.cmp101 = icmp eq i64 %call100, 0, !dbg !365
  %not102 = zext i1 %not.cmp101 to i64, !dbg !365
  %and.r = trunc i64 %not102 to i1, !dbg !365
  br label %and.merge, !dbg !365

and.merge:                                        ; preds = %and.rhs, %then94
  %and = phi i64 [ 0, %then94 ], [ %not102, %and.rhs ], !dbg !365
  %cond103 = trunc i64 %and to i1, !dbg !365
  br i1 %cond103, label %then104, label %else105, !dbg !365

then104:                                          ; preds = %and.merge
  %call107 = call i64 @trimmed_starts_with(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !365
  %not.cmp108 = icmp eq i64 %call107, 0, !dbg !365
  %not109 = zext i1 %not.cmp108 to i64, !dbg !365
  %and.l110 = trunc i64 %not109 to i1, !dbg !365
  br i1 %and.l110, label %and.rhs111, label %and.merge112, !dbg !365

else105:                                          ; preds = %and.merge
  br label %merge106, !dbg !371

merge106:                                         ; preds = %else105, %merge137
  %ifval145 = phi i64 [ %ifval144, %merge137 ], [ 0, %else105 ], !dbg !371
  br label %merge96, !dbg !371

and.rhs111:                                       ; preds = %then104
  %call113 = call i64 @trimmed_starts_with(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !365
  %not.cmp114 = icmp eq i64 %call113, 0, !dbg !365
  %not115 = zext i1 %not.cmp114 to i64, !dbg !365
  %and.r116 = trunc i64 %not115 to i1, !dbg !365
  br label %and.merge112, !dbg !365

and.merge112:                                     ; preds = %and.rhs111, %then104
  %and117 = phi i64 [ 0, %then104 ], [ %not115, %and.rhs111 ], !dbg !365
  %and.l118 = trunc i64 %and117 to i1, !dbg !365
  br i1 %and.l118, label %and.rhs119, label %and.merge120, !dbg !365

and.rhs119:                                       ; preds = %and.merge112
  %call121 = call i64 @trimmed_starts_with(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !365
  %not.cmp122 = icmp eq i64 %call121, 0, !dbg !365
  %not123 = zext i1 %not.cmp122 to i64, !dbg !365
  %and.r124 = trunc i64 %not123 to i1, !dbg !365
  br label %and.merge120, !dbg !365

and.merge120:                                     ; preds = %and.rhs119, %and.merge112
  %and125 = phi i64 [ 0, %and.merge112 ], [ %not123, %and.rhs119 ], !dbg !365
  %and.l126 = trunc i64 %and125 to i1, !dbg !365
  br i1 %and.l126, label %and.rhs127, label %and.merge128, !dbg !365

and.rhs127:                                       ; preds = %and.merge120
  %line_in_block129 = load i64, ptr %line_in_block, align 8, !dbg !365, !tbaa !6
  %not.cmp130 = icmp eq i64 %line_in_block129, 0, !dbg !365
  %not131 = zext i1 %not.cmp130 to i64, !dbg !365
  %and.r132 = trunc i64 %not131 to i1, !dbg !365
  br label %and.merge128, !dbg !365

and.merge128:                                     ; preds = %and.rhs127, %and.merge120
  %and133 = phi i64 [ 0, %and.merge120 ], [ %not131, %and.rhs127 ], !dbg !365
  %cond134 = trunc i64 %and133 to i1, !dbg !365
  br i1 %cond134, label %then135, label %else136, !dbg !365

then135:                                          ; preds = %and.merge128
  %file_path138 = load i64, ptr %file_path, align 8, !dbg !365, !tbaa !6
  %line_num139 = load i64, ptr %line_num, align 8, !dbg !365, !tbaa !6
  %format140 = load i64, ptr %format, align 8, !dbg !365, !tbaa !6
  %call141 = call i64 @emit_diag(i64 %file_path138, i64 %line_num139, i64 1, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 %format140), !dbg !365
  %diag_count142 = load i64, ptr %diag_count, align 8, !dbg !371, !tbaa !6
  %add143 = add i64 %diag_count142, 1, !dbg !371
  store i64 %add143, ptr %diag_count, align 8, !dbg !371, !tbaa !6
  br label %merge137, !dbg !371

else136:                                          ; preds = %and.merge128
  br label %merge137, !dbg !371

merge137:                                         ; preds = %else136, %then135
  %ifval144 = phi i64 [ %add143, %then135 ], [ 0, %else136 ], !dbg !371
  br label %merge106, !dbg !371

or.rhs150:                                        ; preds = %merge91
  %call152 = call i64 @trimmed_starts_with(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !372
  br label %or.merge151, !dbg !372

or.merge151:                                      ; preds = %or.rhs150, %merge91
  %or153 = phi i64 [ 1, %merge91 ], [ %call152, %or.rhs150 ], !dbg !372
  %or.l154 = trunc i64 %or153 to i1, !dbg !372
  br i1 %or.l154, label %or.merge156, label %or.rhs155, !dbg !372

or.rhs155:                                        ; preds = %or.merge151
  %call157 = call i64 @trimmed_starts_with(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !372
  br label %or.merge156, !dbg !372

or.merge156:                                      ; preds = %or.rhs155, %or.merge151
  %or158 = phi i64 [ 1, %or.merge151 ], [ %call157, %or.rhs155 ], !dbg !372
  %or.l159 = trunc i64 %or158 to i1, !dbg !372
  br i1 %or.l159, label %or.merge161, label %or.rhs160, !dbg !372

or.rhs160:                                        ; preds = %or.merge156
  %line_in_block162 = load i64, ptr %line_in_block, align 8, !dbg !372, !tbaa !6
  br label %or.merge161, !dbg !372

or.merge161:                                      ; preds = %or.rhs160, %or.merge156
  %or163 = phi i64 [ 1, %or.merge156 ], [ %line_in_block162, %or.rhs160 ], !dbg !372
  %is_comment_line = alloca i64, align 8, !dbg !372
  store i64 %or163, ptr %is_comment_line, align 8, !dbg !372
    #dbg_declare(ptr %is_comment_line, !336, !DIExpression(), !373)
  %call164 = call i64 @is_blank(i64 %call5), !dbg !372
  %not.cmp165 = icmp eq i64 %call164, 0, !dbg !372
  %not166 = zext i1 %not.cmp165 to i64, !dbg !372
  %and.l167 = trunc i64 %not166 to i1, !dbg !372
  br i1 %and.l167, label %and.rhs168, label %and.merge169, !dbg !372

and.rhs168:                                       ; preds = %or.merge161
  %not.cmp170 = icmp eq i64 %or163, 0, !dbg !372
  %not171 = zext i1 %not.cmp170 to i64, !dbg !372
  %and.r172 = trunc i64 %not171 to i1, !dbg !372
  br label %and.merge169, !dbg !372

and.merge169:                                     ; preds = %and.rhs168, %or.merge161
  %and173 = phi i64 [ 0, %or.merge161 ], [ %not171, %and.rhs168 ], !dbg !372
  %cond174 = trunc i64 %and173 to i1, !dbg !372
  br i1 %cond174, label %then175, label %else176, !dbg !372

then175:                                          ; preds = %and.merge169
  %call178 = call i64 @is_return_line(i64 %call5), !dbg !374
  store i64 %call178, ptr %prev_was_return, align 8, !dbg !374, !tbaa !6
  br label %merge177, !dbg !374

else176:                                          ; preds = %and.merge169
  br label %merge177, !dbg !374

merge177:                                         ; preds = %else176, %then175
  %ifval179 = phi i64 [ %call178, %then175 ], [ 0, %else176 ], !dbg !374
  %profile180 = load i64, ptr %profile, align 8, !dbg !374, !tbaa !6
  %call181 = call i64 @rule_enabled(i64 2, i64 3, i64 %profile180), !dbg !374
  %cond182 = trunc i64 %call181 to i1, !dbg !374
  br i1 %cond182, label %then183, label %else184, !dbg !374

then183:                                          ; preds = %merge177
  %call186 = call i64 @is_blank(i64 %call5), !dbg !374
  %not.cmp187 = icmp eq i64 %call186, 0, !dbg !374
  %not188 = zext i1 %not.cmp187 to i64, !dbg !374
  %and.l189 = trunc i64 %not188 to i1, !dbg !374
  br i1 %and.l189, label %and.rhs190, label %and.merge191, !dbg !374

else184:                                          ; preds = %merge177
  br label %merge185, !dbg !375

merge185:                                         ; preds = %else184, %merge198
  %ifval206 = phi i64 [ %ifval205, %merge198 ], [ 0, %else184 ], !dbg !375
  %next = alloca i64, align 8, !dbg !376
  %pos207 = load i64, ptr %pos, align 8, !dbg !376, !tbaa !6
  store i64 %pos207, ptr %next, align 8, !dbg !376, !tbaa !6
    #dbg_declare(ptr %next, !337, !DIExpression(), !377)
  br label %while.cond208, !dbg !378

and.rhs190:                                       ; preds = %then183
  %call192 = call i64 @has_trailing_ws(i64 %call5), !dbg !374
  %and.r193 = trunc i64 %call192 to i1, !dbg !374
  br label %and.merge191, !dbg !374

and.merge191:                                     ; preds = %and.rhs190, %then183
  %and194 = phi i64 [ 0, %then183 ], [ %call192, %and.rhs190 ], !dbg !374
  %cond195 = trunc i64 %and194 to i1, !dbg !374
  br i1 %cond195, label %then196, label %else197, !dbg !374

then196:                                          ; preds = %and.merge191
  %file_path199 = load i64, ptr %file_path, align 8, !dbg !374, !tbaa !6
  %line_num200 = load i64, ptr %line_num, align 8, !dbg !374, !tbaa !6
  %format201 = load i64, ptr %format, align 8, !dbg !374, !tbaa !6
  %call202 = call i64 @emit_diag(i64 %file_path199, i64 %line_num200, i64 %call6, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 %format201), !dbg !374
  %diag_count203 = load i64, ptr %diag_count, align 8, !dbg !375, !tbaa !6
  %add204 = add i64 %diag_count203, 1, !dbg !375
  store i64 %add204, ptr %diag_count, align 8, !dbg !375, !tbaa !6
  br label %merge198, !dbg !375

else197:                                          ; preds = %and.merge191
  br label %merge198, !dbg !375

merge198:                                         ; preds = %else197, %then196
  %ifval205 = phi i64 [ %add204, %then196 ], [ 0, %else197 ], !dbg !375
  br label %merge185, !dbg !375

while.cond208:                                    ; preds = %merge218, %merge185
  %next211 = load i64, ptr %next, align 8, !dbg !378, !tbaa !6
  %lt = icmp slt i64 %next211, %call, !dbg !378
  %lt.i64 = zext i1 %lt to i64, !dbg !378
  %cond212 = trunc i64 %lt.i64 to i1, !dbg !378
  br i1 %cond212, label %while.body209, label %while.end210, !dbg !378

while.body209:                                    ; preds = %while.cond208
  %source213 = load i64, ptr %source, align 8, !dbg !378, !tbaa !6
  %next214 = load i64, ptr %next, align 8, !dbg !378, !tbaa !6
  %chr = call i64 @byte_at(i64 %source213, i64 %next214), !dbg !378
  %eq = icmp eq i64 %chr, 10, !dbg !378
  %eq.i64 = zext i1 %eq to i64, !dbg !378
  %cond215 = trunc i64 %eq.i64 to i1, !dbg !378
  br i1 %cond215, label %then216, label %else217, !dbg !378

while.end210:                                     ; preds = %while.cond208
  %next228 = load i64, ptr %next, align 8, !dbg !379, !tbaa !6
  %eq229 = icmp eq i64 %next228, %call, !dbg !379
  %eq.i64230 = zext i1 %eq229 to i64, !dbg !379
  %cond231 = trunc i64 %eq.i64230 to i1, !dbg !379
  br i1 %cond231, label %then232, label %else233, !dbg !379

then216:                                          ; preds = %while.body209
  %next219 = load i64, ptr %next, align 8, !dbg !380, !tbaa !6
  %add220 = add i64 %next219, 1, !dbg !380
  store i64 %add220, ptr %next, align 8, !dbg !380, !tbaa !6
  %line_num221 = load i64, ptr %line_num, align 8, !dbg !381, !tbaa !6
  %add222 = add i64 %line_num221, 1, !dbg !381
  store i64 %add222, ptr %line_num, align 8, !dbg !381, !tbaa !6
  %next223 = load i64, ptr %next, align 8, !dbg !382, !tbaa !6
  store i64 %next223, ptr %pos, align 8, !dbg !382, !tbaa !6
  %add224 = add i64 %call, 1, !dbg !383
  store i64 %add224, ptr %next, align 8, !dbg !383, !tbaa !6
  br label %merge218, !dbg !383

else217:                                          ; preds = %while.body209
  %next225 = load i64, ptr %next, align 8, !dbg !379, !tbaa !6
  %add226 = add i64 %next225, 1, !dbg !379
  store i64 %add226, ptr %next, align 8, !dbg !379, !tbaa !6
  br label %merge218, !dbg !379

merge218:                                         ; preds = %else217, %then216
  %ifval227 = phi i64 [ %add224, %then216 ], [ %add226, %else217 ], !dbg !379
  br label %while.cond208, !dbg !379

then232:                                          ; preds = %while.end210
  %add235 = add i64 %call, 1, !dbg !384
  store i64 %add235, ptr %pos, align 8, !dbg !384, !tbaa !6
  br label %merge234, !dbg !384

else233:                                          ; preds = %while.end210
  br label %merge234, !dbg !384

merge234:                                         ; preds = %else233, %then232
  %ifval236 = phi i64 [ %add235, %then232 ], [ 0, %else233 ], !dbg !384
  br label %while.cond, !dbg !384

then242:                                          ; preds = %while.end
  %gt = icmp sgt i64 %call238, 500, !dbg !360
  %gt.i64 = zext i1 %gt to i64, !dbg !360
  %cond245 = trunc i64 %gt.i64 to i1, !dbg !360
  br i1 %cond245, label %then246, label %else247, !dbg !360

else243:                                          ; preds = %while.end
  br label %merge244, !dbg !385

merge244:                                         ; preds = %else243, %merge248
  %ifval261 = phi i64 [ %ifval260, %merge248 ], [ 0, %else243 ], !dbg !385
  %format262 = load i64, ptr %format, align 8, !dbg !385, !tbaa !6
  %eq263 = icmp eq i64 %format262, 0, !dbg !385
  %eq.i64264 = zext i1 %eq263 to i64, !dbg !385
  %cond265 = trunc i64 %eq.i64264 to i1, !dbg !385
  br i1 %cond265, label %then266, label %else267, !dbg !385

then246:                                          ; preds = %then242
  %msg = alloca i64, align 8, !dbg !386
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), ptr %msg, align 8, !dbg !386, !tbaa !6
    #dbg_declare(ptr %msg, !339, !DIExpression(), !387)
  %msg249 = load i64, ptr %msg, align 8, !dbg !388, !tbaa !6
  %call250 = call i64 @int_to_str(i64 %call238), !dbg !388
  %call251 = call i64 @eng_scat(i64 %msg249, i64 %call250), !dbg !388
  store i64 %call251, ptr %msg, align 8, !dbg !388, !tbaa !6
  %msg252 = load i64, ptr %msg, align 8, !dbg !389, !tbaa !6
  %call253 = call i64 @eng_scat(i64 %msg252, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !389
  store i64 %call253, ptr %msg, align 8, !dbg !389, !tbaa !6
  %file_path254 = load i64, ptr %file_path, align 8, !dbg !389, !tbaa !6
  %msg255 = load i64, ptr %msg, align 8, !dbg !389, !tbaa !6
  %format256 = load i64, ptr %format, align 8, !dbg !389, !tbaa !6
  %call257 = call i64 @emit_diag(i64 %file_path254, i64 %call238, i64 1, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 %msg255, i64 %format256), !dbg !389
  %diag_count258 = load i64, ptr %diag_count, align 8, !dbg !385, !tbaa !6
  %add259 = add i64 %diag_count258, 1, !dbg !385
  store i64 %add259, ptr %diag_count, align 8, !dbg !385, !tbaa !6
  br label %merge248, !dbg !385

else247:                                          ; preds = %then242
  br label %merge248, !dbg !385

merge248:                                         ; preds = %else247, %then246
  %ifval260 = phi i64 [ %add259, %then246 ], [ 0, %else247 ], !dbg !385
  br label %merge244, !dbg !385

then266:                                          ; preds = %merge244
  %diag_count269 = load i64, ptr %diag_count, align 8, !dbg !385, !tbaa !6
  %gt270 = icmp sgt i64 %diag_count269, 0, !dbg !385
  %gt.i64271 = zext i1 %gt270 to i64, !dbg !385
  %cond272 = trunc i64 %gt.i64271 to i1, !dbg !385
  br i1 %cond272, label %then273, label %else274, !dbg !385

else267:                                          ; preds = %merge244
  br label %merge268, !dbg !390

merge268:                                         ; preds = %else267, %merge275
  %ifval283 = phi i64 [ %ifval282, %merge275 ], [ 0, %else267 ], !dbg !390
  %diag_count284 = load i64, ptr %diag_count, align 8, !dbg !391, !tbaa !6
  ret i64 %diag_count284, !dbg !391

then273:                                          ; preds = %then266
  %summary = alloca i64, align 8, !dbg !392
  %diag_count276 = load i64, ptr %diag_count, align 8, !dbg !392, !tbaa !6
  %call277 = call i64 @int_to_str(i64 %diag_count276), !dbg !392
  store i64 %call277, ptr %summary, align 8, !dbg !392, !tbaa !6
    #dbg_declare(ptr %summary, !340, !DIExpression(), !393)
  %summary278 = load i64, ptr %summary, align 8, !dbg !390, !tbaa !6
  %call279 = call i64 @eng_scat(i64 %summary278, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !390
  store i64 %call279, ptr %summary, align 8, !dbg !390, !tbaa !6
  %summary280 = load i64, ptr %summary, align 8, !dbg !390, !tbaa !6
  %call281 = call i64 @eprintln(i64 %summary280), !dbg !390
  br label %merge275, !dbg !390

else274:                                          ; preds = %then266
  br label %merge275, !dbg !390

merge275:                                         ; preds = %else274, %then273
  %ifval282 = phi i64 [ %call281, %then273 ], [ 0, %else274 ], !dbg !390
  br label %merge268, !dbg !390
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/lint/engine.vl", directory: ".")
!2 = distinct !DISubprogram(name: "eng_scat", linkageName: "eng_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 16, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "severity_name", linkageName: "severity_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 21, column: 19, scope: !10)
!12 = !DILocation(line: 22, column: 19, scope: !10)
!13 = !DILocation(line: 23, column: 19, scope: !10)
!14 = !DILocation(line: 24, column: 19, scope: !10)
!15 = !DILocation(line: 25, column: 5, scope: !10)
!16 = distinct !DISubprogram(name: "emit_text", linkageName: "emit_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "out", scope: !16, file: !1, line: 30, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocation(line: 30, column: 5, scope: !16)
!21 = !DILocation(line: 30, scope: !16)
!22 = !DILocation(line: 31, column: 9, scope: !16)
!23 = !DILocation(line: 32, column: 9, scope: !16)
!24 = !DILocation(line: 33, column: 9, scope: !16)
!25 = !DILocation(line: 34, column: 9, scope: !16)
!26 = !DILocation(line: 35, column: 9, scope: !16)
!27 = !DILocation(line: 36, column: 9, scope: !16)
!28 = !DILocation(line: 37, column: 9, scope: !16)
!29 = !DILocation(line: 38, column: 9, scope: !16)
!30 = !DILocation(line: 39, column: 9, scope: !16)
!31 = !DILocation(line: 40, column: 9, scope: !16)
!32 = distinct !DISubprogram(name: "int_to_str", linkageName: "int_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36, !37, !38}
!34 = !DILocalVariable(name: "n", scope: !32, file: !1, line: 144, type: !19)
!35 = !DILocalVariable(name: "neg", scope: !32, file: !1, line: 145, type: !19)
!36 = !DILocalVariable(name: "result", scope: !32, file: !1, line: 151, type: !19)
!37 = !DILocalVariable(name: "digit", scope: !32, file: !1, line: 153, type: !19)
!38 = !DILocalVariable(name: "ch", scope: !32, file: !1, line: 154, type: !19)
!39 = !DILocation(line: 129, column: 9, scope: !40)
!40 = distinct !DISubprogram(name: "emit_json", linkageName: "emit_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43, !44, !45, !46, !47}
!42 = !DILocalVariable(name: "dq", scope: !40, file: !1, line: 80, type: !19)
!43 = !DILocalVariable(name: "lb", scope: !40, file: !1, line: 81, type: !19)
!44 = !DILocalVariable(name: "rb", scope: !40, file: !1, line: 82, type: !19)
!45 = !DILocalVariable(name: "esc_file", scope: !40, file: !1, line: 83, type: !19)
!46 = !DILocalVariable(name: "esc_msg", scope: !40, file: !1, line: 84, type: !19)
!47 = !DILocalVariable(name: "out", scope: !40, file: !1, line: 85, type: !19)
!48 = !DILocation(line: 143, column: 19, scope: !32)
!49 = !DILocation(line: 144, column: 5, scope: !32)
!50 = !DILocation(line: 144, scope: !32)
!51 = !DILocation(line: 145, column: 5, scope: !32)
!52 = !DILocation(line: 145, scope: !32)
!53 = !DILocation(line: 147, column: 13, scope: !32)
!54 = !DILocation(line: 148, column: 11, scope: !32)
!55 = !DILocation(line: 151, column: 5, scope: !32)
!56 = !DILocation(line: 151, scope: !32)
!57 = !DILocation(line: 152, column: 5, scope: !32)
!58 = !DILocation(line: 153, column: 9, scope: !32)
!59 = !DILocation(line: 153, scope: !32)
!60 = !DILocation(line: 154, column: 9, scope: !32)
!61 = !DILocation(line: 154, scope: !32)
!62 = !DILocation(line: 155, column: 16, scope: !32)
!63 = !DILocation(line: 156, column: 11, scope: !32)
!64 = !DILocation(line: 159, column: 16, scope: !32)
!65 = !DILocation(line: 161, column: 5, scope: !32)
!66 = distinct !DISubprogram(name: "json_escape", linkageName: "json_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70, !71, !72}
!68 = !DILocalVariable(name: "slen", scope: !66, file: !1, line: 46, type: !19)
!69 = !DILocalVariable(name: "has_special", scope: !66, file: !1, line: 48, type: !19)
!70 = !DILocalVariable(name: "k", scope: !66, file: !1, line: 49, type: !19)
!71 = !DILocalVariable(name: "out", scope: !66, file: !1, line: 56, type: !19)
!72 = !DILocalVariable(name: "i", scope: !66, file: !1, line: 57, type: !19)
!73 = !DILocation(line: 46, column: 5, scope: !66)
!74 = !DILocation(line: 46, scope: !66)
!75 = !DILocation(line: 48, column: 5, scope: !66)
!76 = !DILocation(line: 48, scope: !66)
!77 = !DILocation(line: 49, column: 5, scope: !66)
!78 = !DILocation(line: 49, scope: !66)
!79 = !DILocation(line: 50, column: 5, scope: !66)
!80 = !DILocation(line: 52, column: 11, scope: !66)
!81 = !DILocation(line: 51, column: 92, scope: !66)
!82 = !DILocation(line: 54, column: 26, scope: !66)
!83 = !DILocation(line: 56, column: 5, scope: !66)
!84 = !DILocation(line: 56, scope: !66)
!85 = !DILocation(line: 57, column: 5, scope: !66)
!86 = !DILocation(line: 57, scope: !66)
!87 = !DILocation(line: 58, column: 5, scope: !66)
!88 = !DILocation(line: 75, column: 5, scope: !66)
!89 = !DILocation(line: 60, column: 17, scope: !66)
!90 = !DILocation(line: 71, column: 17, scope: !66)
!91 = !DILocation(line: 73, column: 11, scope: !66)
!92 = !DILocation(line: 62, column: 17, scope: !66)
!93 = !DILocation(line: 63, column: 17, scope: !66)
!94 = !DILocation(line: 65, column: 17, scope: !66)
!95 = !DILocation(line: 67, column: 17, scope: !66)
!96 = !DILocation(line: 69, column: 17, scope: !66)
!97 = !DILocation(line: 80, column: 5, scope: !40)
!98 = !DILocation(line: 80, scope: !40)
!99 = !DILocation(line: 81, column: 5, scope: !40)
!100 = !DILocation(line: 81, scope: !40)
!101 = !DILocation(line: 82, column: 5, scope: !40)
!102 = !DILocation(line: 82, scope: !40)
!103 = !DILocation(line: 83, column: 5, scope: !40)
!104 = !DILocation(line: 83, scope: !40)
!105 = !DILocation(line: 84, column: 5, scope: !40)
!106 = !DILocation(line: 84, scope: !40)
!107 = !DILocation(line: 85, column: 5, scope: !40)
!108 = !DILocation(line: 85, scope: !40)
!109 = !DILocation(line: 86, column: 9, scope: !40)
!110 = !DILocation(line: 87, column: 9, scope: !40)
!111 = !DILocation(line: 88, column: 9, scope: !40)
!112 = !DILocation(line: 89, column: 9, scope: !40)
!113 = !DILocation(line: 90, column: 9, scope: !40)
!114 = !DILocation(line: 91, column: 9, scope: !40)
!115 = !DILocation(line: 92, column: 9, scope: !40)
!116 = !DILocation(line: 93, column: 9, scope: !40)
!117 = !DILocation(line: 94, column: 9, scope: !40)
!118 = !DILocation(line: 95, column: 9, scope: !40)
!119 = !DILocation(line: 96, column: 9, scope: !40)
!120 = !DILocation(line: 97, column: 9, scope: !40)
!121 = !DILocation(line: 98, column: 9, scope: !40)
!122 = !DILocation(line: 99, column: 9, scope: !40)
!123 = !DILocation(line: 100, column: 9, scope: !40)
!124 = !DILocation(line: 101, column: 9, scope: !40)
!125 = !DILocation(line: 102, column: 9, scope: !40)
!126 = !DILocation(line: 103, column: 9, scope: !40)
!127 = !DILocation(line: 104, column: 9, scope: !40)
!128 = !DILocation(line: 105, column: 9, scope: !40)
!129 = !DILocation(line: 106, column: 9, scope: !40)
!130 = !DILocation(line: 107, column: 9, scope: !40)
!131 = !DILocation(line: 108, column: 9, scope: !40)
!132 = !DILocation(line: 109, column: 9, scope: !40)
!133 = !DILocation(line: 110, column: 9, scope: !40)
!134 = !DILocation(line: 111, column: 9, scope: !40)
!135 = !DILocation(line: 112, column: 9, scope: !40)
!136 = !DILocation(line: 113, column: 9, scope: !40)
!137 = !DILocation(line: 114, column: 9, scope: !40)
!138 = !DILocation(line: 115, column: 9, scope: !40)
!139 = !DILocation(line: 116, column: 9, scope: !40)
!140 = !DILocation(line: 117, column: 9, scope: !40)
!141 = !DILocation(line: 118, column: 9, scope: !40)
!142 = !DILocation(line: 119, column: 9, scope: !40)
!143 = !DILocation(line: 120, column: 9, scope: !40)
!144 = !DILocation(line: 121, column: 9, scope: !40)
!145 = !DILocation(line: 122, column: 9, scope: !40)
!146 = !DILocation(line: 123, column: 9, scope: !40)
!147 = !DILocation(line: 124, column: 9, scope: !40)
!148 = !DILocation(line: 125, column: 9, scope: !40)
!149 = !DILocation(line: 126, column: 9, scope: !40)
!150 = !DILocation(line: 127, column: 9, scope: !40)
!151 = !DILocation(line: 128, column: 9, scope: !40)
!152 = distinct !DISubprogram(name: "emit_diag", linkageName: "emit_diag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = distinct !DISubprogram(name: "digit_char", linkageName: "digit_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 165, column: 17, scope: !153)
!155 = !DILocation(line: 166, column: 17, scope: !153)
!156 = !DILocation(line: 167, column: 17, scope: !153)
!157 = !DILocation(line: 168, column: 17, scope: !153)
!158 = !DILocation(line: 169, column: 17, scope: !153)
!159 = !DILocation(line: 170, column: 17, scope: !153)
!160 = !DILocation(line: 171, column: 17, scope: !153)
!161 = !DILocation(line: 172, column: 17, scope: !153)
!162 = !DILocation(line: 173, column: 17, scope: !153)
!163 = !DILocation(line: 174, column: 17, scope: !153)
!164 = !DILocation(line: 175, column: 5, scope: !153)
!165 = distinct !DISubprogram(name: "rule_enabled", linkageName: "rule_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 186, column: 23, scope: !165)
!167 = !DILocation(line: 189, column: 9, scope: !165)
!168 = !DILocation(line: 188, column: 28, scope: !165)
!169 = !DILocation(line: 193, column: 9, scope: !165)
!170 = !DILocation(line: 192, column: 62, scope: !165)
!171 = !DILocation(line: 196, column: 24, scope: !165)
!172 = !DILocation(line: 197, column: 5, scope: !165)
!173 = distinct !DISubprogram(name: "get_line", linkageName: "get_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !174)
!174 = !{!175, !176}
!175 = !DILocalVariable(name: "slen", scope: !173, file: !1, line: 203, type: !19)
!176 = !DILocalVariable(name: "end", scope: !173, file: !1, line: 204, type: !19)
!177 = !DILocation(line: 203, column: 5, scope: !173)
!178 = !DILocation(line: 203, scope: !173)
!179 = !DILocation(line: 204, column: 5, scope: !173)
!180 = !DILocation(line: 204, scope: !173)
!181 = !DILocation(line: 205, column: 5, scope: !173)
!182 = !DILocation(line: 209, column: 5, scope: !173)
!183 = !DILocation(line: 206, column: 32, scope: !173)
!184 = !DILocation(line: 207, column: 13, scope: !173)
!185 = distinct !DISubprogram(name: "leading_ws", linkageName: "leading_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187}
!187 = !DILocalVariable(name: "i", scope: !185, file: !1, line: 214, type: !19)
!188 = !DILocation(line: 214, column: 5, scope: !185)
!189 = !DILocation(line: 214, scope: !185)
!190 = !DILocation(line: 215, column: 5, scope: !185)
!191 = !DILocation(line: 219, column: 5, scope: !185)
!192 = !DILocation(line: 216, column: 45, scope: !185)
!193 = !DILocation(line: 217, column: 11, scope: !185)
!194 = distinct !DISubprogram(name: "is_blank", linkageName: "is_blank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!195 = !DILocation(line: 224, column: 5, scope: !194)
!196 = distinct !DISubprogram(name: "has_trailing_ws", linkageName: "has_trailing_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198, !199}
!198 = !DILocalVariable(name: "llen", scope: !196, file: !1, line: 229, type: !19)
!199 = !DILocalVariable(name: "last", scope: !196, file: !1, line: 231, type: !19)
!200 = !DILocation(line: 229, column: 5, scope: !196)
!201 = !DILocation(line: 229, scope: !196)
!202 = !DILocation(line: 230, column: 20, scope: !196)
!203 = !DILocation(line: 231, column: 5, scope: !196)
!204 = !DILocation(line: 231, scope: !196)
!205 = !DILocation(line: 232, column: 48, scope: !196)
!206 = !DILocation(line: 233, column: 5, scope: !196)
!207 = distinct !DISubprogram(name: "trimmed_starts_with", linkageName: "trimmed_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !208)
!208 = !{!209, !210, !211, !212}
!209 = !DILocalVariable(name: "ws", scope: !207, file: !1, line: 238, type: !19)
!210 = !DILocalVariable(name: "plen", scope: !207, file: !1, line: 239, type: !19)
!211 = !DILocalVariable(name: "llen", scope: !207, file: !1, line: 240, type: !19)
!212 = !DILocalVariable(name: "i", scope: !207, file: !1, line: 242, type: !19)
!213 = !DILocation(line: 238, column: 5, scope: !207)
!214 = !DILocation(line: 238, scope: !207)
!215 = !DILocation(line: 239, column: 5, scope: !207)
!216 = !DILocation(line: 239, scope: !207)
!217 = !DILocation(line: 240, column: 5, scope: !207)
!218 = !DILocation(line: 240, scope: !207)
!219 = !DILocation(line: 241, column: 27, scope: !207)
!220 = !DILocation(line: 242, column: 5, scope: !207)
!221 = !DILocation(line: 242, scope: !207)
!222 = !DILocation(line: 243, column: 5, scope: !207)
!223 = !DILocation(line: 247, column: 5, scope: !207)
!224 = !DILocation(line: 244, column: 40, scope: !207)
!225 = !DILocation(line: 245, column: 11, scope: !207)
!226 = distinct !DISubprogram(name: "contains_from", linkageName: "contains_from", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228, !229, !230, !231, !232}
!228 = !DILocalVariable(name: "llen", scope: !226, file: !1, line: 252, type: !19)
!229 = !DILocalVariable(name: "slen", scope: !226, file: !1, line: 253, type: !19)
!230 = !DILocalVariable(name: "i", scope: !226, file: !1, line: 256, type: !19)
!231 = !DILocalVariable(name: "matched", scope: !226, file: !1, line: 258, type: !19)
!232 = !DILocalVariable(name: "j", scope: !226, file: !1, line: 259, type: !19)
!233 = !DILocation(line: 252, column: 5, scope: !226)
!234 = !DILocation(line: 252, scope: !226)
!235 = !DILocation(line: 253, column: 5, scope: !226)
!236 = !DILocation(line: 253, scope: !226)
!237 = !DILocation(line: 254, column: 20, scope: !226)
!238 = !DILocation(line: 255, column: 29, scope: !226)
!239 = !DILocation(line: 256, column: 5, scope: !226)
!240 = !DILocation(line: 256, scope: !226)
!241 = !DILocation(line: 257, column: 5, scope: !226)
!242 = !DILocation(line: 258, column: 9, scope: !226)
!243 = !DILocation(line: 258, scope: !226)
!244 = !DILocation(line: 259, column: 9, scope: !226)
!245 = !DILocation(line: 259, scope: !226)
!246 = !DILocation(line: 260, column: 9, scope: !226)
!247 = !DILocation(line: 271, column: 5, scope: !226)
!248 = !DILocation(line: 265, column: 19, scope: !226)
!249 = !DILocation(line: 262, column: 25, scope: !226)
!250 = !DILocation(line: 263, column: 19, scope: !226)
!251 = !DILocation(line: 268, column: 22, scope: !226)
!252 = !DILocation(line: 269, column: 11, scope: !226)
!253 = distinct !DISubprogram(name: "line_contains", linkageName: "line_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!254 = !DILocation(line: 276, column: 5, scope: !253)
!255 = distinct !DISubprogram(name: "trimmed_eq", linkageName: "trimmed_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257, !258}
!257 = !DILocalVariable(name: "ws", scope: !255, file: !1, line: 281, type: !19)
!258 = !DILocalVariable(name: "content", scope: !255, file: !1, line: 282, type: !19)
!259 = !DILocation(line: 281, column: 5, scope: !255)
!260 = !DILocation(line: 281, scope: !255)
!261 = !DILocation(line: 282, column: 5, scope: !255)
!262 = !DILocation(line: 282, scope: !255)
!263 = !DILocation(line: 283, column: 5, scope: !255)
!264 = distinct !DISubprogram(name: "is_return_line", linkageName: "is_return_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = !DILocation(line: 288, column: 47, scope: !264)
!266 = !DILocation(line: 289, column: 37, scope: !264)
!267 = !DILocation(line: 290, column: 5, scope: !264)
!268 = distinct !DISubprogram(name: "is_close_brace", linkageName: "is_close_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = !DILocation(line: 295, column: 5, scope: !268)
!270 = distinct !DISubprogram(name: "count_lines", linkageName: "count_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !271)
!271 = !{!272, !273, !274}
!272 = !DILocalVariable(name: "slen", scope: !270, file: !1, line: 300, type: !19)
!273 = !DILocalVariable(name: "count", scope: !270, file: !1, line: 302, type: !19)
!274 = !DILocalVariable(name: "i", scope: !270, file: !1, line: 303, type: !19)
!275 = !DILocation(line: 300, column: 5, scope: !270)
!276 = !DILocation(line: 300, scope: !270)
!277 = !DILocation(line: 301, column: 20, scope: !270)
!278 = !DILocation(line: 302, column: 5, scope: !270)
!279 = !DILocation(line: 302, scope: !270)
!280 = !DILocation(line: 303, column: 5, scope: !270)
!281 = !DILocation(line: 303, scope: !270)
!282 = !DILocation(line: 304, column: 5, scope: !270)
!283 = !DILocation(line: 306, column: 11, scope: !270)
!284 = !DILocation(line: 305, column: 36, scope: !270)
!285 = !DILocation(line: 309, column: 39, scope: !270)
!286 = !DILocation(line: 310, column: 5, scope: !270)
!287 = distinct !DISubprogram(name: "find_line_comment", linkageName: "find_line_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289, !290, !291}
!289 = !DILocalVariable(name: "llen", scope: !287, file: !1, line: 315, type: !19)
!290 = !DILocalVariable(name: "in_string", scope: !287, file: !1, line: 316, type: !19)
!291 = !DILocalVariable(name: "i", scope: !287, file: !1, line: 317, type: !19)
!292 = !DILocation(line: 315, column: 5, scope: !287)
!293 = !DILocation(line: 315, scope: !287)
!294 = !DILocation(line: 316, column: 5, scope: !287)
!295 = !DILocation(line: 316, scope: !287)
!296 = !DILocation(line: 317, column: 5, scope: !287)
!297 = !DILocation(line: 317, scope: !287)
!298 = !DILocation(line: 318, column: 5, scope: !287)
!299 = !DILocation(line: 330, column: 5, scope: !287)
!300 = !DILocation(line: 321, column: 15, scope: !287)
!301 = !DILocation(line: 322, column: 13, scope: !287)
!302 = !DILocation(line: 324, column: 38, scope: !287)
!303 = !DILocation(line: 326, column: 54, scope: !287)
!304 = !DILocation(line: 328, column: 11, scope: !287)
!305 = distinct !DISubprogram(name: "has_block_comment_start", linkageName: "has_block_comment_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !306)
!306 = !{!307, !308, !309}
!307 = !DILocalVariable(name: "llen", scope: !305, file: !1, line: 335, type: !19)
!308 = !DILocalVariable(name: "in_str", scope: !305, file: !1, line: 336, type: !19)
!309 = !DILocalVariable(name: "i", scope: !305, file: !1, line: 337, type: !19)
!310 = !DILocation(line: 335, column: 5, scope: !305)
!311 = !DILocation(line: 335, scope: !305)
!312 = !DILocation(line: 336, column: 5, scope: !305)
!313 = !DILocation(line: 336, scope: !305)
!314 = !DILocation(line: 337, column: 5, scope: !305)
!315 = !DILocation(line: 337, scope: !305)
!316 = !DILocation(line: 338, column: 5, scope: !305)
!317 = !DILocation(line: 349, column: 5, scope: !305)
!318 = !DILocation(line: 340, column: 15, scope: !305)
!319 = !DILocation(line: 341, column: 13, scope: !305)
!320 = !DILocation(line: 343, column: 35, scope: !305)
!321 = !DILocation(line: 345, column: 54, scope: !305)
!322 = !DILocation(line: 347, column: 11, scope: !305)
!323 = distinct !DISubprogram(name: "lint_run_checks", linkageName: "lint_run_checks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !324)
!324 = !{!325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340}
!325 = !DILocalVariable(name: "slen", scope: !323, file: !1, line: 356, type: !19)
!326 = !DILocalVariable(name: "diag_count", scope: !323, file: !1, line: 357, type: !19)
!327 = !DILocalVariable(name: "line_num", scope: !323, file: !1, line: 358, type: !19)
!328 = !DILocalVariable(name: "pos", scope: !323, file: !1, line: 359, type: !19)
!329 = !DILocalVariable(name: "prev_was_return", scope: !323, file: !1, line: 360, type: !19)
!330 = !DILocalVariable(name: "in_block_comment", scope: !323, file: !1, line: 361, type: !19)
!331 = !DILocalVariable(name: "line", scope: !323, file: !1, line: 365, type: !19)
!332 = !DILocalVariable(name: "llen", scope: !323, file: !1, line: 366, type: !19)
!333 = !DILocalVariable(name: "line_in_block", scope: !323, file: !1, line: 370, type: !19)
!334 = !DILocalVariable(name: "cpos", scope: !323, file: !1, line: 384, type: !19)
!335 = !DILocalVariable(name: "comment", scope: !323, file: !1, line: 386, type: !19)
!336 = !DILocalVariable(name: "is_comment_line", scope: !323, file: !1, line: 414, type: !19)
!337 = !DILocalVariable(name: "next", scope: !323, file: !1, line: 428, type: !19)
!338 = !DILocalVariable(name: "total_lines", scope: !323, file: !1, line: 446, type: !19)
!339 = !DILocalVariable(name: "msg", scope: !323, file: !1, line: 451, type: !19)
!340 = !DILocalVariable(name: "summary", scope: !323, file: !1, line: 462, type: !19)
!341 = !DILocation(line: 356, column: 5, scope: !323)
!342 = !DILocation(line: 356, scope: !323)
!343 = !DILocation(line: 357, column: 5, scope: !323)
!344 = !DILocation(line: 357, scope: !323)
!345 = !DILocation(line: 358, column: 5, scope: !323)
!346 = !DILocation(line: 358, scope: !323)
!347 = !DILocation(line: 359, column: 5, scope: !323)
!348 = !DILocation(line: 359, scope: !323)
!349 = !DILocation(line: 360, column: 5, scope: !323)
!350 = !DILocation(line: 360, scope: !323)
!351 = !DILocation(line: 361, column: 5, scope: !323)
!352 = !DILocation(line: 361, scope: !323)
!353 = !DILocation(line: 364, column: 5, scope: !323)
!354 = !DILocation(line: 365, column: 9, scope: !323)
!355 = !DILocation(line: 365, scope: !323)
!356 = !DILocation(line: 366, column: 9, scope: !323)
!357 = !DILocation(line: 366, scope: !323)
!358 = !DILocation(line: 370, column: 9, scope: !323)
!359 = !DILocation(line: 370, scope: !323)
!360 = !DILocation(line: 446, column: 5, scope: !323)
!361 = !DILocation(line: 446, scope: !323)
!362 = !DILocation(line: 374, column: 31, scope: !323)
!363 = !DILocation(line: 373, column: 34, scope: !323)
!364 = !DILocation(line: 378, column: 61, scope: !323)
!365 = !DILocation(line: 396, column: 32, scope: !323)
!366 = !DILocation(line: 384, column: 17, scope: !323)
!367 = !DILocation(line: 384, scope: !323)
!368 = !DILocation(line: 389, column: 36, scope: !323)
!369 = !DILocation(line: 386, column: 21, scope: !323)
!370 = !DILocation(line: 386, scope: !323)
!371 = !DILocation(line: 408, column: 36, scope: !323)
!372 = !DILocation(line: 414, column: 9, scope: !323)
!373 = !DILocation(line: 414, scope: !323)
!374 = !DILocation(line: 416, column: 29, scope: !323)
!375 = !DILocation(line: 423, column: 28, scope: !323)
!376 = !DILocation(line: 428, column: 9, scope: !323)
!377 = !DILocation(line: 428, scope: !323)
!378 = !DILocation(line: 429, column: 9, scope: !323)
!379 = !DILocation(line: 436, column: 22, scope: !323)
!380 = !DILocation(line: 431, column: 22, scope: !323)
!381 = !DILocation(line: 432, column: 26, scope: !323)
!382 = !DILocation(line: 433, column: 21, scope: !323)
!383 = !DILocation(line: 434, column: 22, scope: !323)
!384 = !DILocation(line: 441, column: 17, scope: !323)
!385 = !DILocation(line: 455, column: 24, scope: !323)
!386 = !DILocation(line: 451, column: 13, scope: !323)
!387 = !DILocation(line: 451, scope: !323)
!388 = !DILocation(line: 452, column: 17, scope: !323)
!389 = !DILocation(line: 453, column: 17, scope: !323)
!390 = !DILocation(line: 463, column: 21, scope: !323)
!391 = !DILocation(line: 468, column: 5, scope: !323)
!392 = !DILocation(line: 462, column: 13, scope: !323)
!393 = !DILocation(line: 462, scope: !323)
