; ModuleID = 'bootstrap/stage2/src/stdlib/net.vl'
source_filename = "bootstrap/stage2/src/stdlib/net.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"http\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"https\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ftp\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ssh\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ws\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"wss\00" }>
@.vstr.15 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789ABCDEF\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.17 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"abcdefghijklmnopqrstuvwxyz\00" }>
@.vstr.18 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZ\00" }>
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"!\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"#\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"$\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c";\00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"`\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\09\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0D\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>

declare i64 @println(i64)

declare i64 @print(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @net_scat(i64 %0, i64 %1) !dbg !2 {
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

define i64 @net_i64_to_str(i64 %0) !dbg !10 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !20
  %val2 = load i64, ptr %val, align 8, !dbg !20, !tbaa !6
  store i64 %val2, ptr %n, align 8, !dbg !20, !tbaa !6
    #dbg_declare(ptr %n, !12, !DIExpression(), !21)
  %n3 = load i64, ptr %n, align 8, !dbg !20, !tbaa !6
  %lt = icmp slt i64 %n3, 0, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond4, label %then5, label %else6, !dbg !20

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !22, !tbaa !6
  %sub = sub i64 0, %n8, !dbg !22
  store i64 %sub, ptr %n, align 8, !dbg !22, !tbaa !6
  br label %merge7, !dbg !22

else6:                                            ; preds = %merge
  br label %merge7, !dbg !22

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !22
  %digits = alloca i64, align 8, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !23
    #dbg_declare(ptr %digits, !14, !DIExpression(), !24)
  %buf = alloca i64, align 8, !dbg !25
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !25, !tbaa !6
    #dbg_declare(ptr %buf, !15, !DIExpression(), !26)
  %i = alloca i64, align 8, !dbg !27
  store i64 0, ptr %i, align 8, !dbg !27, !tbaa !6
    #dbg_declare(ptr %i, !16, !DIExpression(), !28)
  br label %while.cond, !dbg !29

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !29, !tbaa !6
  %gt = icmp sgt i64 %n9, 0, !dbg !29
  %gt.i64 = zext i1 %gt to i64, !dbg !29
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !29
  br i1 %cond10, label %while.body, label %while.end, !dbg !29

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !30, !tbaa !6
  %rem = srem i64 %n11, 10, !dbg !30
  %d = alloca i64, align 8, !dbg !30
  store i64 %rem, ptr %d, align 8, !dbg !30
    #dbg_declare(ptr %d, !17, !DIExpression(), !31)
  %add = add i64 %rem, 1, !dbg !32
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !32
  %ch = alloca i64, align 8, !dbg !32
  store i64 %call, ptr %ch, align 8, !dbg !32
    #dbg_declare(ptr %ch, !18, !DIExpression(), !33)
  %buf12 = load i64, ptr %buf, align 8, !dbg !34, !tbaa !6
  %call13 = call i64 @net_scat(i64 %call, i64 %buf12), !dbg !34
  store i64 %call13, ptr %buf, align 8, !dbg !34, !tbaa !6
  %n14 = load i64, ptr %n, align 8, !dbg !35, !tbaa !6
  %div = sdiv i64 %n14, 10, !dbg !35
  store i64 %div, ptr %n, align 8, !dbg !35, !tbaa !6
  %i15 = load i64, ptr %i, align 8, !dbg !36, !tbaa !6
  %add16 = add i64 %i15, 1, !dbg !36
  store i64 %add16, ptr %i, align 8, !dbg !36, !tbaa !6
  br label %while.cond, !dbg !36

while.end:                                        ; preds = %while.cond
  %val17 = load i64, ptr %val, align 8, !dbg !36, !tbaa !6
  %lt18 = icmp slt i64 %val17, 0, !dbg !36
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !36
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !36
  br i1 %cond20, label %then21, label %else22, !dbg !36

then21:                                           ; preds = %while.end
  %buf24 = load i64, ptr %buf, align 8, !dbg !37, !tbaa !6
  %call25 = call i64 @net_scat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %buf24), !dbg !37
  store i64 %call25, ptr %buf, align 8, !dbg !37, !tbaa !6
  br label %merge23, !dbg !37

else22:                                           ; preds = %while.end
  br label %merge23, !dbg !37

merge23:                                          ; preds = %else22, %then21
  %ifval26 = phi i64 [ %call25, %then21 ], [ 0, %else22 ], !dbg !37
  %buf27 = load i64, ptr %buf, align 8, !dbg !38, !tbaa !6
  ret i64 %buf27, !dbg !38
}

declare i64 @slice(i64, i64, i64)

define internal i64 @net_is_digit(i64 %0) !dbg !39 {
entry:
  %c = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %c, align 8, !dbg !38
  %c1 = load i64, ptr %c, align 8, !dbg !38, !tbaa !6
  %ge = icmp sge i64 %c1, 48, !dbg !38
  %ge.i64 = zext i1 %ge to i64, !dbg !38
  %cond = trunc i64 %ge.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !38, !tbaa !6
  %le = icmp sle i64 %c2, 57, !dbg !38
  %le.i64 = zext i1 %le to i64, !dbg !38
  %cond3 = trunc i64 %le.i64 to i1, !dbg !38
  br i1 %cond3, label %then4, label %else5, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !40
  ret i64 0, !dbg !41

then4:                                            ; preds = %then
  ret i64 1, !dbg !40

else5:                                            ; preds = %then
  br label %merge6, !dbg !40

merge6:                                           ; preds = %else5
  br label %merge, !dbg !40
}

define internal i64 @net_parse_int(i64 %0) !dbg !42 {
entry:
  %s = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %s, align 8, !dbg !41
  %s1 = load i64, ptr %s, align 8, !dbg !41, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !41
  %eq = icmp eq i64 %call, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 -1, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !48
  store i64 0, ptr %result, align 8, !dbg !48, !tbaa !6
    #dbg_declare(ptr %result, !44, !DIExpression(), !49)
  %i = alloca i64, align 8, !dbg !50
  store i64 0, ptr %i, align 8, !dbg !50, !tbaa !6
    #dbg_declare(ptr %i, !45, !DIExpression(), !51)
  br label %while.cond, !dbg !52

while.cond:                                       ; preds = %merge14, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !52, !tbaa !6
  %s3 = load i64, ptr %s, align 8, !dbg !52, !tbaa !6
  %call4 = call i64 @len(i64 %s3), !dbg !52
  %lt = icmp slt i64 %i2, %call4, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %cond5, label %while.body, label %while.end, !dbg !52

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !53, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !53, !tbaa !6
  %chr = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !53
  %c = alloca i64, align 8, !dbg !53
  store i64 %chr, ptr %c, align 8, !dbg !53
    #dbg_declare(ptr %c, !46, !DIExpression(), !54)
  %call8 = call i64 @net_is_digit(i64 %chr), !dbg !53
  %eq9 = icmp eq i64 %call8, 0, !dbg !53
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !53
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !53
  br i1 %cond11, label %then12, label %else13, !dbg !53

while.end:                                        ; preds = %while.cond
  %result18 = load i64, ptr %result, align 8, !dbg !55, !tbaa !6
  ret i64 %result18, !dbg !55

then12:                                           ; preds = %while.body
  ret i64 -1, !dbg !56

else13:                                           ; preds = %while.body
  br label %merge14, !dbg !56

merge14:                                          ; preds = %else13
  %result15 = load i64, ptr %result, align 8, !dbg !57, !tbaa !6
  %mul = mul i64 %result15, 10, !dbg !57
  %sub = sub i64 %chr, 48, !dbg !57
  %add = add i64 %mul, %sub, !dbg !57
  store i64 %add, ptr %result, align 8, !dbg !57, !tbaa !6
  %i16 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %add17 = add i64 %i16, 1, !dbg !58
  store i64 %add17, ptr %i, align 8, !dbg !58, !tbaa !6
  br label %while.cond, !dbg !58
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @net_find_byte(i64 %0, i64 %1) !dbg !59 {
entry:
  %s = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %s, align 8, !dbg !55
  %b = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %b, align 8, !dbg !55
  %i = alloca i64, align 8, !dbg !62
  store i64 0, ptr %i, align 8, !dbg !62, !tbaa !6
    #dbg_declare(ptr %i, !61, !DIExpression(), !63)
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !64, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !64
  %lt = icmp slt i64 %i1, %call, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !64, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !64
  %b5 = load i64, ptr %b, align 8, !dbg !64, !tbaa !6
  %eq = icmp eq i64 %chr, %b5, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond6, label %then, label %else, !dbg !64

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !65

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !66, !tbaa !6
  ret i64 %i7, !dbg !66

else:                                             ; preds = %while.body
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %add = add i64 %i8, 1, !dbg !67
  store i64 %add, ptr %i, align 8, !dbg !67, !tbaa !6
  br label %while.cond, !dbg !67
}

define internal i64 @net_find_byte_from(i64 %0, i64 %1, i64 %2) !dbg !68 {
entry:
  %s = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %s, align 8, !dbg !65
  %b = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %b, align 8, !dbg !65
  %start = alloca i64, align 8, !dbg !65
  store i64 %2, ptr %start, align 8, !dbg !65
  %i = alloca i64, align 8, !dbg !71
  %start1 = load i64, ptr %start, align 8, !dbg !71, !tbaa !6
  store i64 %start1, ptr %i, align 8, !dbg !71, !tbaa !6
    #dbg_declare(ptr %i, !70, !DIExpression(), !72)
  br label %while.cond, !dbg !73

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %s3 = load i64, ptr %s, align 8, !dbg !73, !tbaa !6
  %call = call i64 @len(i64 %s3), !dbg !73
  %lt = icmp slt i64 %i2, %call, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond, label %while.body, label %while.end, !dbg !73

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !73, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !73
  %b6 = load i64, ptr %b, align 8, !dbg !73, !tbaa !6
  %eq = icmp eq i64 %chr, %b6, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond7, label %then, label %else, !dbg !73

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !74

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !75, !tbaa !6
  ret i64 %i8, !dbg !75

else:                                             ; preds = %while.body
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !76, !tbaa !6
  %add = add i64 %i9, 1, !dbg !76
  store i64 %add, ptr %i, align 8, !dbg !76, !tbaa !6
  br label %while.cond, !dbg !76
}

define internal i64 @net_parse_octet(i64 %0, i64 %1, i64 %2) !dbg !77 {
entry:
  %addr = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %addr, align 8, !dbg !74
  %start = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %start, align 8, !dbg !74
  %end_pos = alloca i64, align 8, !dbg !74
  store i64 %2, ptr %end_pos, align 8, !dbg !74
  %start1 = load i64, ptr %start, align 8, !dbg !74, !tbaa !6
  %end_pos2 = load i64, ptr %end_pos, align 8, !dbg !74, !tbaa !6
  %ge = icmp sge i64 %start1, %end_pos2, !dbg !74
  %ge.i64 = zext i1 %ge to i64, !dbg !74
  %cond = trunc i64 %ge.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  ret i64 -1, !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %end_pos3 = load i64, ptr %end_pos, align 8, !dbg !81, !tbaa !6
  %start4 = load i64, ptr %start, align 8, !dbg !81, !tbaa !6
  %sub = sub i64 %end_pos3, %start4, !dbg !81
  %gt = icmp sgt i64 %sub, 3, !dbg !81
  %gt.i64 = zext i1 %gt to i64, !dbg !81
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !81
  br i1 %cond5, label %then6, label %else7, !dbg !81

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !82

else7:                                            ; preds = %merge
  br label %merge8, !dbg !82

merge8:                                           ; preds = %else7
  %addr9 = load i64, ptr %addr, align 8, !dbg !83, !tbaa !6
  %start10 = load i64, ptr %start, align 8, !dbg !83, !tbaa !6
  %end_pos11 = load i64, ptr %end_pos, align 8, !dbg !83, !tbaa !6
  %call = call i64 @slice(i64 %addr9, i64 %start10, i64 %end_pos11), !dbg !83
  %part = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %part, align 8, !dbg !83
    #dbg_declare(ptr %part, !79, !DIExpression(), !84)
  %call12 = call i64 @net_parse_int(i64 %call), !dbg !85
  %val = alloca i64, align 8, !dbg !85
  store i64 %call12, ptr %val, align 8, !dbg !85
    #dbg_declare(ptr %val, !80, !DIExpression(), !86)
  %lt = icmp slt i64 %call12, 0, !dbg !85
  %lt.i64 = zext i1 %lt to i64, !dbg !85
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !85
  br i1 %cond13, label %then14, label %else15, !dbg !85

then14:                                           ; preds = %merge8
  ret i64 -1, !dbg !87

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !87

merge16:                                          ; preds = %else15
  %gt17 = icmp sgt i64 %call12, 255, !dbg !87
  %gt.i6418 = zext i1 %gt17 to i64, !dbg !87
  %cond19 = trunc i64 %gt.i6418 to i1, !dbg !87
  br i1 %cond19, label %then20, label %else21, !dbg !87

then20:                                           ; preds = %merge16
  ret i64 -1, !dbg !88

else21:                                           ; preds = %merge16
  br label %merge22, !dbg !88

merge22:                                          ; preds = %else21
  %end_pos23 = load i64, ptr %end_pos, align 8, !dbg !88, !tbaa !6
  %start24 = load i64, ptr %start, align 8, !dbg !88, !tbaa !6
  %sub25 = sub i64 %end_pos23, %start24, !dbg !88
  %gt26 = icmp sgt i64 %sub25, 1, !dbg !88
  %gt.i6427 = zext i1 %gt26 to i64, !dbg !88
  %cond28 = trunc i64 %gt.i6427 to i1, !dbg !88
  br i1 %cond28, label %then29, label %else30, !dbg !88

then29:                                           ; preds = %merge22
  %addr32 = load i64, ptr %addr, align 8, !dbg !88, !tbaa !6
  %start33 = load i64, ptr %start, align 8, !dbg !88, !tbaa !6
  %chr = call i64 @byte_at(i64 %addr32, i64 %start33), !dbg !88
  %eq = icmp eq i64 %chr, 48, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond34 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond34, label %then35, label %else36, !dbg !88

else30:                                           ; preds = %merge22
  br label %merge31, !dbg !89

merge31:                                          ; preds = %else30, %merge37
  %ifval = phi i64 [ 0, %merge37 ], [ 0, %else30 ], !dbg !89
  ret i64 %call12, !dbg !90

then35:                                           ; preds = %then29
  ret i64 -1, !dbg !89

else36:                                           ; preds = %then29
  br label %merge37, !dbg !89

merge37:                                          ; preds = %else36
  br label %merge31, !dbg !89
}

define i64 @net_validate_ipv4(i64 %0) !dbg !91 {
entry:
  %addr = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %addr, align 8, !dbg !90
  %addr1 = load i64, ptr %addr, align 8, !dbg !90, !tbaa !6
  %call = call i64 @len(i64 %addr1), !dbg !90
  %lt = icmp slt i64 %call, 7, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  ret i64 0, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %addr2 = load i64, ptr %addr, align 8, !dbg !99, !tbaa !6
  %call3 = call i64 @len(i64 %addr2), !dbg !99
  %gt = icmp sgt i64 %call3, 15, !dbg !99
  %gt.i64 = zext i1 %gt to i64, !dbg !99
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !99
  br i1 %cond4, label %then5, label %else6, !dbg !99

then5:                                            ; preds = %merge
  ret i64 0, !dbg !100

else6:                                            ; preds = %merge
  br label %merge7, !dbg !100

merge7:                                           ; preds = %else6
  %start = alloca i64, align 8, !dbg !101
  store i64 0, ptr %start, align 8, !dbg !101, !tbaa !6
    #dbg_declare(ptr %start, !93, !DIExpression(), !102)
  %octet_count = alloca i64, align 8, !dbg !103
  store i64 0, ptr %octet_count, align 8, !dbg !103, !tbaa !6
    #dbg_declare(ptr %octet_count, !94, !DIExpression(), !104)
  %i = alloca i64, align 8, !dbg !105
  store i64 0, ptr %i, align 8, !dbg !105, !tbaa !6
    #dbg_declare(ptr %i, !95, !DIExpression(), !106)
  br label %while.cond, !dbg !107

while.cond:                                       ; preds = %merge57, %merge7
  %i8 = load i64, ptr %i, align 8, !dbg !107, !tbaa !6
  %addr9 = load i64, ptr %addr, align 8, !dbg !107, !tbaa !6
  %call10 = call i64 @len(i64 %addr9), !dbg !107
  %le = icmp sle i64 %i8, %call10, !dbg !107
  %le.i64 = zext i1 %le to i64, !dbg !107
  %cond11 = trunc i64 %le.i64 to i1, !dbg !107
  br i1 %cond11, label %while.body, label %while.end, !dbg !107

while.body:                                       ; preds = %while.cond
  %is_dot = alloca i64, align 8, !dbg !108
  store i64 0, ptr %is_dot, align 8, !dbg !108, !tbaa !6
    #dbg_declare(ptr %is_dot, !96, !DIExpression(), !109)
  %i12 = load i64, ptr %i, align 8, !dbg !108, !tbaa !6
  %addr13 = load i64, ptr %addr, align 8, !dbg !108, !tbaa !6
  %call14 = call i64 @len(i64 %addr13), !dbg !108
  %lt15 = icmp slt i64 %i12, %call14, !dbg !108
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !108
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !108
  br i1 %cond17, label %then18, label %else19, !dbg !108

while.end:                                        ; preds = %while.cond
  %octet_count74 = load i64, ptr %octet_count, align 8, !dbg !110, !tbaa !6
  %eq75 = icmp eq i64 %octet_count74, 4, !dbg !110
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !110
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !110
  br i1 %cond77, label %then78, label %else79, !dbg !110

then18:                                           ; preds = %while.body
  %addr21 = load i64, ptr %addr, align 8, !dbg !108, !tbaa !6
  %i22 = load i64, ptr %i, align 8, !dbg !108, !tbaa !6
  %chr = call i64 @byte_at(i64 %addr21, i64 %i22), !dbg !108
  %eq = icmp eq i64 %chr, 46, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond23, label %then24, label %else25, !dbg !108

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !111

merge20:                                          ; preds = %else19, %merge26
  %ifval27 = phi i64 [ %ifval, %merge26 ], [ 0, %else19 ], !dbg !111
  %is_dot28 = load i64, ptr %is_dot, align 8, !dbg !111, !tbaa !6
  %eq29 = icmp eq i64 %is_dot28, 1, !dbg !111
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !111
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !111
  br i1 %cond31, label %then32, label %else33, !dbg !111

then24:                                           ; preds = %then18
  store i64 1, ptr %is_dot, align 8, !dbg !111, !tbaa !6
  br label %merge26, !dbg !111

else25:                                           ; preds = %then18
  br label %merge26, !dbg !111

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ 1, %then24 ], [ 0, %else25 ], !dbg !111
  br label %merge20, !dbg !111

then32:                                           ; preds = %merge20
  %addr35 = load i64, ptr %addr, align 8, !dbg !112, !tbaa !6
  %start36 = load i64, ptr %start, align 8, !dbg !112, !tbaa !6
  %i37 = load i64, ptr %i, align 8, !dbg !112, !tbaa !6
  %call38 = call i64 @net_parse_octet(i64 %addr35, i64 %start36, i64 %i37), !dbg !112
  %val = alloca i64, align 8, !dbg !112
  store i64 %call38, ptr %val, align 8, !dbg !112
    #dbg_declare(ptr %val, !97, !DIExpression(), !113)
  %lt39 = icmp slt i64 %call38, 0, !dbg !112
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !112
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !112
  br i1 %cond41, label %then42, label %else43, !dbg !112

else33:                                           ; preds = %merge20
  br label %merge34, !dbg !114

merge34:                                          ; preds = %else33, %merge44
  %ifval48 = phi i64 [ %add47, %merge44 ], [ 0, %else33 ], !dbg !114
  %i49 = load i64, ptr %i, align 8, !dbg !114, !tbaa !6
  %addr50 = load i64, ptr %addr, align 8, !dbg !114, !tbaa !6
  %call51 = call i64 @len(i64 %addr50), !dbg !114
  %eq52 = icmp eq i64 %i49, %call51, !dbg !114
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !114
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !114
  br i1 %cond54, label %then55, label %else56, !dbg !114

then42:                                           ; preds = %then32
  ret i64 0, !dbg !115

else43:                                           ; preds = %then32
  br label %merge44, !dbg !115

merge44:                                          ; preds = %else43
  %octet_count45 = load i64, ptr %octet_count, align 8, !dbg !116, !tbaa !6
  %add = add i64 %octet_count45, 1, !dbg !116
  store i64 %add, ptr %octet_count, align 8, !dbg !116, !tbaa !6
  %i46 = load i64, ptr %i, align 8, !dbg !114, !tbaa !6
  %add47 = add i64 %i46, 1, !dbg !114
  store i64 %add47, ptr %start, align 8, !dbg !114, !tbaa !6
  br label %merge34, !dbg !114

then55:                                           ; preds = %merge34
  %addr58 = load i64, ptr %addr, align 8, !dbg !117, !tbaa !6
  %start59 = load i64, ptr %start, align 8, !dbg !117, !tbaa !6
  %i60 = load i64, ptr %i, align 8, !dbg !117, !tbaa !6
  %call61 = call i64 @net_parse_octet(i64 %addr58, i64 %start59, i64 %i60), !dbg !117
  %val62 = alloca i64, align 8, !dbg !117
  store i64 %call61, ptr %val62, align 8, !dbg !117
    #dbg_declare(ptr %val62, !98, !DIExpression(), !118)
  %lt63 = icmp slt i64 %call61, 0, !dbg !117
  %lt.i6464 = zext i1 %lt63 to i64, !dbg !117
  %cond65 = trunc i64 %lt.i6464 to i1, !dbg !117
  br i1 %cond65, label %then66, label %else67, !dbg !117

else56:                                           ; preds = %merge34
  br label %merge57, !dbg !119

merge57:                                          ; preds = %else56, %merge68
  %ifval71 = phi i64 [ %add70, %merge68 ], [ 0, %else56 ], !dbg !119
  %i72 = load i64, ptr %i, align 8, !dbg !110, !tbaa !6
  %add73 = add i64 %i72, 1, !dbg !110
  store i64 %add73, ptr %i, align 8, !dbg !110, !tbaa !6
  br label %while.cond, !dbg !110

then66:                                           ; preds = %then55
  ret i64 0, !dbg !120

else67:                                           ; preds = %then55
  br label %merge68, !dbg !120

merge68:                                          ; preds = %else67
  %octet_count69 = load i64, ptr %octet_count, align 8, !dbg !119, !tbaa !6
  %add70 = add i64 %octet_count69, 1, !dbg !119
  store i64 %add70, ptr %octet_count, align 8, !dbg !119, !tbaa !6
  br label %merge57, !dbg !119

then78:                                           ; preds = %while.end
  ret i64 1, !dbg !121

else79:                                           ; preds = %while.end
  br label %merge80, !dbg !121

merge80:                                          ; preds = %else79
  ret i64 0, !dbg !122
}

define i64 @net_ipv4_to_u32(i64 %0) !dbg !123 {
entry:
  %addr = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %addr, align 8, !dbg !122
  %addr1 = load i64, ptr %addr, align 8, !dbg !122, !tbaa !6
  %call = call i64 @net_validate_ipv4(i64 %addr1), !dbg !122
  %eq = icmp eq i64 %call, 0, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  %cond = trunc i64 %eq.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  ret i64 -1, !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !131
  store i64 0, ptr %result, align 8, !dbg !131, !tbaa !6
    #dbg_declare(ptr %result, !125, !DIExpression(), !132)
  %start = alloca i64, align 8, !dbg !133
  store i64 0, ptr %start, align 8, !dbg !133, !tbaa !6
    #dbg_declare(ptr %start, !126, !DIExpression(), !134)
  %i = alloca i64, align 8, !dbg !135
  store i64 0, ptr %i, align 8, !dbg !135, !tbaa !6
    #dbg_declare(ptr %i, !127, !DIExpression(), !136)
  br label %while.cond, !dbg !137

while.cond:                                       ; preds = %merge38, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !137, !tbaa !6
  %addr3 = load i64, ptr %addr, align 8, !dbg !137, !tbaa !6
  %call4 = call i64 @len(i64 %addr3), !dbg !137
  %le = icmp sle i64 %i2, %call4, !dbg !137
  %le.i64 = zext i1 %le to i64, !dbg !137
  %cond5 = trunc i64 %le.i64 to i1, !dbg !137
  br i1 %cond5, label %while.body, label %while.end, !dbg !137

while.body:                                       ; preds = %while.cond
  %is_sep = alloca i64, align 8, !dbg !138
  store i64 0, ptr %is_sep, align 8, !dbg !138, !tbaa !6
    #dbg_declare(ptr %is_sep, !128, !DIExpression(), !139)
  %i6 = load i64, ptr %i, align 8, !dbg !138, !tbaa !6
  %addr7 = load i64, ptr %addr, align 8, !dbg !138, !tbaa !6
  %call8 = call i64 @len(i64 %addr7), !dbg !138
  %lt = icmp slt i64 %i6, %call8, !dbg !138
  %lt.i64 = zext i1 %lt to i64, !dbg !138
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !138
  br i1 %cond9, label %then10, label %else11, !dbg !138

while.end:                                        ; preds = %while.cond
  %result49 = load i64, ptr %result, align 8, !dbg !140, !tbaa !6
  ret i64 %result49, !dbg !140

then10:                                           ; preds = %while.body
  %addr13 = load i64, ptr %addr, align 8, !dbg !138, !tbaa !6
  %i14 = load i64, ptr %i, align 8, !dbg !138, !tbaa !6
  %chr = call i64 @byte_at(i64 %addr13, i64 %i14), !dbg !138
  %eq15 = icmp eq i64 %chr, 46, !dbg !138
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !138
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !138
  br i1 %cond17, label %then18, label %else19, !dbg !138

else11:                                           ; preds = %while.body
  br label %merge12, !dbg !141

merge12:                                          ; preds = %else11, %merge20
  %ifval21 = phi i64 [ %ifval, %merge20 ], [ 0, %else11 ], !dbg !141
  %i22 = load i64, ptr %i, align 8, !dbg !141, !tbaa !6
  %addr23 = load i64, ptr %addr, align 8, !dbg !141, !tbaa !6
  %call24 = call i64 @len(i64 %addr23), !dbg !141
  %eq25 = icmp eq i64 %i22, %call24, !dbg !141
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !141
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !141
  br i1 %cond27, label %then28, label %else29, !dbg !141

then18:                                           ; preds = %then10
  store i64 1, ptr %is_sep, align 8, !dbg !141, !tbaa !6
  br label %merge20, !dbg !141

else19:                                           ; preds = %then10
  br label %merge20, !dbg !141

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ 1, %then18 ], [ 0, %else19 ], !dbg !141
  br label %merge12, !dbg !141

then28:                                           ; preds = %merge12
  store i64 1, ptr %is_sep, align 8, !dbg !142, !tbaa !6
  br label %merge30, !dbg !142

else29:                                           ; preds = %merge12
  br label %merge30, !dbg !142

merge30:                                          ; preds = %else29, %then28
  %ifval31 = phi i64 [ 1, %then28 ], [ 0, %else29 ], !dbg !142
  %is_sep32 = load i64, ptr %is_sep, align 8, !dbg !142, !tbaa !6
  %eq33 = icmp eq i64 %is_sep32, 1, !dbg !142
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !142
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !142
  br i1 %cond35, label %then36, label %else37, !dbg !142

then36:                                           ; preds = %merge30
  %addr39 = load i64, ptr %addr, align 8, !dbg !143, !tbaa !6
  %start40 = load i64, ptr %start, align 8, !dbg !143, !tbaa !6
  %i41 = load i64, ptr %i, align 8, !dbg !143, !tbaa !6
  %call42 = call i64 @net_parse_octet(i64 %addr39, i64 %start40, i64 %i41), !dbg !143
  %octet = alloca i64, align 8, !dbg !143
  store i64 %call42, ptr %octet, align 8, !dbg !143
    #dbg_declare(ptr %octet, !129, !DIExpression(), !144)
  %result43 = load i64, ptr %result, align 8, !dbg !145, !tbaa !6
  %mul = mul i64 %result43, 256, !dbg !145
  %add = add i64 %mul, %call42, !dbg !145
  store i64 %add, ptr %result, align 8, !dbg !145, !tbaa !6
  %i44 = load i64, ptr %i, align 8, !dbg !146, !tbaa !6
  %add45 = add i64 %i44, 1, !dbg !146
  store i64 %add45, ptr %start, align 8, !dbg !146, !tbaa !6
  br label %merge38, !dbg !146

else37:                                           ; preds = %merge30
  br label %merge38, !dbg !146

merge38:                                          ; preds = %else37, %then36
  %ifval46 = phi i64 [ %add45, %then36 ], [ 0, %else37 ], !dbg !146
  %i47 = load i64, ptr %i, align 8, !dbg !147, !tbaa !6
  %add48 = add i64 %i47, 1, !dbg !147
  store i64 %add48, ptr %i, align 8, !dbg !147, !tbaa !6
  br label %while.cond, !dbg !147
}

define i64 @net_is_valid_ipv4(i64 %0) !dbg !148 {
entry:
  %addr = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %addr, align 8, !dbg !140
  %addr1 = load i64, ptr %addr, align 8, !dbg !140, !tbaa !6
  %call = call i64 @net_validate_ipv4(i64 %addr1), !dbg !140
  %cond = trunc i64 %call to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  ret i64 1, !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else
  ret i64 0, !dbg !150
}

define i64 @net_u32_to_ipv4(i64 %0) !dbg !151 {
entry:
  %ip = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %ip, align 8, !dbg !150
  %ip1 = load i64, ptr %ip, align 8, !dbg !158, !tbaa !6
  %div = sdiv i64 %ip1, 16777216, !dbg !158
  %rem = srem i64 %div, 256, !dbg !158
  %b0 = alloca i64, align 8, !dbg !158
  store i64 %rem, ptr %b0, align 8, !dbg !158
    #dbg_declare(ptr %b0, !153, !DIExpression(), !159)
  %ip2 = load i64, ptr %ip, align 8, !dbg !160, !tbaa !6
  %div3 = sdiv i64 %ip2, 65536, !dbg !160
  %rem4 = srem i64 %div3, 256, !dbg !160
  %b1 = alloca i64, align 8, !dbg !160
  store i64 %rem4, ptr %b1, align 8, !dbg !160
    #dbg_declare(ptr %b1, !154, !DIExpression(), !161)
  %ip5 = load i64, ptr %ip, align 8, !dbg !162, !tbaa !6
  %div6 = sdiv i64 %ip5, 256, !dbg !162
  %rem7 = srem i64 %div6, 256, !dbg !162
  %b2 = alloca i64, align 8, !dbg !162
  store i64 %rem7, ptr %b2, align 8, !dbg !162
    #dbg_declare(ptr %b2, !155, !DIExpression(), !163)
  %ip8 = load i64, ptr %ip, align 8, !dbg !164, !tbaa !6
  %rem9 = srem i64 %ip8, 256, !dbg !164
  %b3 = alloca i64, align 8, !dbg !164
  store i64 %rem9, ptr %b3, align 8, !dbg !164
    #dbg_declare(ptr %b3, !156, !DIExpression(), !165)
  %s = alloca i64, align 8, !dbg !166
  %call = call i64 @net_i64_to_str(i64 %rem), !dbg !166
  store i64 %call, ptr %s, align 8, !dbg !166, !tbaa !6
    #dbg_declare(ptr %s, !157, !DIExpression(), !167)
  %s10 = load i64, ptr %s, align 8, !dbg !168, !tbaa !6
  %call11 = call i64 @net_scat(i64 %s10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !168
  store i64 %call11, ptr %s, align 8, !dbg !168, !tbaa !6
  %s12 = load i64, ptr %s, align 8, !dbg !169, !tbaa !6
  %call13 = call i64 @net_i64_to_str(i64 %rem4), !dbg !169
  %call14 = call i64 @net_scat(i64 %s12, i64 %call13), !dbg !169
  store i64 %call14, ptr %s, align 8, !dbg !169, !tbaa !6
  %s15 = load i64, ptr %s, align 8, !dbg !170, !tbaa !6
  %call16 = call i64 @net_scat(i64 %s15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !170
  store i64 %call16, ptr %s, align 8, !dbg !170, !tbaa !6
  %s17 = load i64, ptr %s, align 8, !dbg !171, !tbaa !6
  %call18 = call i64 @net_i64_to_str(i64 %rem7), !dbg !171
  %call19 = call i64 @net_scat(i64 %s17, i64 %call18), !dbg !171
  store i64 %call19, ptr %s, align 8, !dbg !171, !tbaa !6
  %s20 = load i64, ptr %s, align 8, !dbg !172, !tbaa !6
  %call21 = call i64 @net_scat(i64 %s20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !172
  store i64 %call21, ptr %s, align 8, !dbg !172, !tbaa !6
  %s22 = load i64, ptr %s, align 8, !dbg !173, !tbaa !6
  %call23 = call i64 @net_i64_to_str(i64 %rem9), !dbg !173
  %call24 = call i64 @net_scat(i64 %s22, i64 %call23), !dbg !173
  store i64 %call24, ptr %s, align 8, !dbg !173, !tbaa !6
  %s25 = load i64, ptr %s, align 8, !dbg !174, !tbaa !6
  ret i64 %s25, !dbg !174
}

define i64 @net_inaddr_any() !dbg !175 {
entry:
  ret i64 0, !dbg !176
}

define i64 @net_inaddr_loopback() !dbg !177 {
entry:
  ret i64 2130706433, !dbg !178
}

define internal i64 @net_find_scheme_end(i64 %0) !dbg !179 {
entry:
  %url = alloca i64, align 8, !dbg !178
  store i64 %0, ptr %url, align 8, !dbg !178
  %url1 = load i64, ptr %url, align 8, !dbg !178, !tbaa !6
  %call = call i64 @len(i64 %url1), !dbg !178
  %lt = icmp slt i64 %call, 3, !dbg !178
  %lt.i64 = zext i1 %lt to i64, !dbg !178
  %cond = trunc i64 %lt.i64 to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

then:                                             ; preds = %entry
  ret i64 -1, !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184, !tbaa !6
    #dbg_declare(ptr %i, !181, !DIExpression(), !185)
  %limit = alloca i64, align 8, !dbg !186
  %url2 = load i64, ptr %url, align 8, !dbg !186, !tbaa !6
  %call3 = call i64 @len(i64 %url2), !dbg !186
  %sub = sub i64 %call3, 2, !dbg !186
  store i64 %sub, ptr %limit, align 8, !dbg !186, !tbaa !6
    #dbg_declare(ptr %limit, !182, !DIExpression(), !187)
  br label %while.cond, !dbg !188

while.cond:                                       ; preds = %merge14, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !188, !tbaa !6
  %limit5 = load i64, ptr %limit, align 8, !dbg !188, !tbaa !6
  %lt6 = icmp slt i64 %i4, %limit5, !dbg !188
  %lt.i647 = zext i1 %lt6 to i64, !dbg !188
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !188
  br i1 %cond8, label %while.body, label %while.end, !dbg !188

while.body:                                       ; preds = %while.cond
  %url9 = load i64, ptr %url, align 8, !dbg !188, !tbaa !6
  %i10 = load i64, ptr %i, align 8, !dbg !188, !tbaa !6
  %chr = call i64 @byte_at(i64 %url9, i64 %i10), !dbg !188
  %eq = icmp eq i64 %chr, 58, !dbg !188
  %eq.i64 = zext i1 %eq to i64, !dbg !188
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !188
  br i1 %cond11, label %then12, label %else13, !dbg !188

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !189

then12:                                           ; preds = %while.body
  %url15 = load i64, ptr %url, align 8, !dbg !188, !tbaa !6
  %i16 = load i64, ptr %i, align 8, !dbg !188, !tbaa !6
  %add = add i64 %i16, 1, !dbg !188
  %chr17 = call i64 @byte_at(i64 %url15, i64 %add), !dbg !188
  %eq18 = icmp eq i64 %chr17, 47, !dbg !188
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !188
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !188
  br i1 %cond20, label %then21, label %else22, !dbg !188

else13:                                           ; preds = %while.body
  br label %merge14, !dbg !190

merge14:                                          ; preds = %else13, %merge23
  %ifval35 = phi i64 [ %ifval, %merge23 ], [ 0, %else13 ], !dbg !190
  %i36 = load i64, ptr %i, align 8, !dbg !191, !tbaa !6
  %add37 = add i64 %i36, 1, !dbg !191
  store i64 %add37, ptr %i, align 8, !dbg !191, !tbaa !6
  br label %while.cond, !dbg !191

then21:                                           ; preds = %then12
  %url24 = load i64, ptr %url, align 8, !dbg !188, !tbaa !6
  %i25 = load i64, ptr %i, align 8, !dbg !188, !tbaa !6
  %add26 = add i64 %i25, 2, !dbg !188
  %chr27 = call i64 @byte_at(i64 %url24, i64 %add26), !dbg !188
  %eq28 = icmp eq i64 %chr27, 47, !dbg !188
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !188
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !188
  br i1 %cond30, label %then31, label %else32, !dbg !188

else22:                                           ; preds = %then12
  br label %merge23, !dbg !190

merge23:                                          ; preds = %else22, %merge33
  %ifval = phi i64 [ 0, %merge33 ], [ 0, %else22 ], !dbg !190
  br label %merge14, !dbg !190

then31:                                           ; preds = %then21
  %i34 = load i64, ptr %i, align 8, !dbg !190, !tbaa !6
  ret i64 %i34, !dbg !190

else32:                                           ; preds = %then21
  br label %merge33, !dbg !190

merge33:                                          ; preds = %else32
  br label %merge23, !dbg !190
}

define i64 @net_url_scheme(i64 %0) !dbg !192 {
entry:
  %url = alloca i64, align 8, !dbg !189
  store i64 %0, ptr %url, align 8, !dbg !189
  %url1 = load i64, ptr %url, align 8, !dbg !195, !tbaa !6
  %call = call i64 @net_find_scheme_end(i64 %url1), !dbg !195
  %pos = alloca i64, align 8, !dbg !195
  store i64 %call, ptr %pos, align 8, !dbg !195
    #dbg_declare(ptr %pos, !194, !DIExpression(), !196)
  %lt = icmp slt i64 %call, 0, !dbg !195
  %lt.i64 = zext i1 %lt to i64, !dbg !195
  %cond = trunc i64 %lt.i64 to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %url2 = load i64, ptr %url, align 8, !dbg !198, !tbaa !6
  %call3 = call i64 @slice(i64 %url2, i64 0, i64 %call), !dbg !198
  ret i64 %call3, !dbg !198
}

define i64 @net_url_host(i64 %0) !dbg !199 {
entry:
  %url = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %url, align 8, !dbg !198
  %start = alloca i64, align 8, !dbg !206
  store i64 0, ptr %start, align 8, !dbg !206, !tbaa !6
    #dbg_declare(ptr %start, !201, !DIExpression(), !207)
  %url1 = load i64, ptr %url, align 8, !dbg !208, !tbaa !6
  %call = call i64 @net_find_scheme_end(i64 %url1), !dbg !208
  %scheme_end = alloca i64, align 8, !dbg !208
  store i64 %call, ptr %scheme_end, align 8, !dbg !208
    #dbg_declare(ptr %scheme_end, !202, !DIExpression(), !209)
  %ge = icmp sge i64 %call, 0, !dbg !208
  %ge.i64 = zext i1 %ge to i64, !dbg !208
  %cond = trunc i64 %ge.i64 to i1, !dbg !208
  br i1 %cond, label %then, label %else, !dbg !208

then:                                             ; preds = %entry
  %add = add i64 %call, 3, !dbg !210
  store i64 %add, ptr %start, align 8, !dbg !210, !tbaa !6
  br label %merge, !dbg !210

else:                                             ; preds = %entry
  br label %merge, !dbg !210

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !210
  %end_pos = alloca i64, align 8, !dbg !211
  %url2 = load i64, ptr %url, align 8, !dbg !211, !tbaa !6
  %call3 = call i64 @len(i64 %url2), !dbg !211
  store i64 %call3, ptr %end_pos, align 8, !dbg !211, !tbaa !6
    #dbg_declare(ptr %end_pos, !203, !DIExpression(), !212)
  %i = alloca i64, align 8, !dbg !213
  %start4 = load i64, ptr %start, align 8, !dbg !213, !tbaa !6
  store i64 %start4, ptr %i, align 8, !dbg !213, !tbaa !6
    #dbg_declare(ptr %i, !204, !DIExpression(), !214)
  %found = alloca i64, align 8, !dbg !215
  store i64 0, ptr %found, align 8, !dbg !215, !tbaa !6
    #dbg_declare(ptr %found, !205, !DIExpression(), !216)
  br label %while.cond, !dbg !217

while.cond:                                       ; preds = %merge13, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !217, !tbaa !6
  %url6 = load i64, ptr %url, align 8, !dbg !217, !tbaa !6
  %call7 = call i64 @len(i64 %url6), !dbg !217
  %lt = icmp slt i64 %i5, %call7, !dbg !217
  %lt.i64 = zext i1 %lt to i64, !dbg !217
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !217
  br i1 %cond8, label %while.body, label %while.end, !dbg !217

while.body:                                       ; preds = %while.cond
  %found9 = load i64, ptr %found, align 8, !dbg !217, !tbaa !6
  %eq = icmp eq i64 %found9, 0, !dbg !217
  %eq.i64 = zext i1 %eq to i64, !dbg !217
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !217
  br i1 %cond10, label %then11, label %else12, !dbg !217

while.end:                                        ; preds = %while.cond
  %url56 = load i64, ptr %url, align 8, !dbg !218, !tbaa !6
  %start57 = load i64, ptr %start, align 8, !dbg !218, !tbaa !6
  %end_pos58 = load i64, ptr %end_pos, align 8, !dbg !218, !tbaa !6
  %call59 = call i64 @slice(i64 %url56, i64 %start57, i64 %end_pos58), !dbg !218
  ret i64 %call59, !dbg !218

then11:                                           ; preds = %while.body
  %url14 = load i64, ptr %url, align 8, !dbg !217, !tbaa !6
  %i15 = load i64, ptr %i, align 8, !dbg !217, !tbaa !6
  %chr = call i64 @byte_at(i64 %url14, i64 %i15), !dbg !217
  %eq16 = icmp eq i64 %chr, 58, !dbg !217
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !217
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !217
  br i1 %cond18, label %then19, label %else20, !dbg !217

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !219

merge13:                                          ; preds = %else12, %merge50
  %ifval53 = phi i64 [ %ifval52, %merge50 ], [ 0, %else12 ], !dbg !219
  %i54 = load i64, ptr %i, align 8, !dbg !220, !tbaa !6
  %add55 = add i64 %i54, 1, !dbg !220
  store i64 %add55, ptr %i, align 8, !dbg !220, !tbaa !6
  br label %while.cond, !dbg !220

then19:                                           ; preds = %then11
  %i22 = load i64, ptr %i, align 8, !dbg !221, !tbaa !6
  store i64 %i22, ptr %end_pos, align 8, !dbg !221, !tbaa !6
  store i64 1, ptr %found, align 8, !dbg !222, !tbaa !6
  br label %merge21, !dbg !222

else20:                                           ; preds = %then11
  br label %merge21, !dbg !222

merge21:                                          ; preds = %else20, %then19
  %ifval23 = phi i64 [ 1, %then19 ], [ 0, %else20 ], !dbg !222
  %url24 = load i64, ptr %url, align 8, !dbg !222, !tbaa !6
  %i25 = load i64, ptr %i, align 8, !dbg !222, !tbaa !6
  %chr26 = call i64 @byte_at(i64 %url24, i64 %i25), !dbg !222
  %eq27 = icmp eq i64 %chr26, 47, !dbg !222
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !222
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !222
  br i1 %cond29, label %then30, label %else31, !dbg !222

then30:                                           ; preds = %merge21
  %i33 = load i64, ptr %i, align 8, !dbg !222, !tbaa !6
  %start34 = load i64, ptr %start, align 8, !dbg !222, !tbaa !6
  %gt = icmp sgt i64 %i33, %start34, !dbg !222
  %gt.i64 = zext i1 %gt to i64, !dbg !222
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !222
  br i1 %cond35, label %then36, label %else37, !dbg !222

else31:                                           ; preds = %merge21
  br label %merge32, !dbg !223

merge32:                                          ; preds = %else31, %merge38
  %ifval41 = phi i64 [ %ifval40, %merge38 ], [ 0, %else31 ], !dbg !223
  %url42 = load i64, ptr %url, align 8, !dbg !223, !tbaa !6
  %i43 = load i64, ptr %i, align 8, !dbg !223, !tbaa !6
  %chr44 = call i64 @byte_at(i64 %url42, i64 %i43), !dbg !223
  %eq45 = icmp eq i64 %chr44, 63, !dbg !223
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !223
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !223
  br i1 %cond47, label %then48, label %else49, !dbg !223

then36:                                           ; preds = %then30
  %i39 = load i64, ptr %i, align 8, !dbg !224, !tbaa !6
  store i64 %i39, ptr %end_pos, align 8, !dbg !224, !tbaa !6
  store i64 1, ptr %found, align 8, !dbg !223, !tbaa !6
  br label %merge38, !dbg !223

else37:                                           ; preds = %then30
  br label %merge38, !dbg !223

merge38:                                          ; preds = %else37, %then36
  %ifval40 = phi i64 [ 1, %then36 ], [ 0, %else37 ], !dbg !223
  br label %merge32, !dbg !223

then48:                                           ; preds = %merge32
  %i51 = load i64, ptr %i, align 8, !dbg !225, !tbaa !6
  store i64 %i51, ptr %end_pos, align 8, !dbg !225, !tbaa !6
  store i64 1, ptr %found, align 8, !dbg !219, !tbaa !6
  br label %merge50, !dbg !219

else49:                                           ; preds = %merge32
  br label %merge50, !dbg !219

merge50:                                          ; preds = %else49, %then48
  %ifval52 = phi i64 [ 1, %then48 ], [ 0, %else49 ], !dbg !219
  br label %merge13, !dbg !219
}

define i64 @net_url_port(i64 %0) !dbg !226 {
entry:
  %url = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %url, align 8, !dbg !218
  %start = alloca i64, align 8, !dbg !240
  store i64 0, ptr %start, align 8, !dbg !240, !tbaa !6
    #dbg_declare(ptr %start, !228, !DIExpression(), !241)
  %url1 = load i64, ptr %url, align 8, !dbg !242, !tbaa !6
  %call = call i64 @net_find_scheme_end(i64 %url1), !dbg !242
  %scheme_end = alloca i64, align 8, !dbg !242
  store i64 %call, ptr %scheme_end, align 8, !dbg !242
    #dbg_declare(ptr %scheme_end, !229, !DIExpression(), !243)
  %ge = icmp sge i64 %call, 0, !dbg !242
  %ge.i64 = zext i1 %ge to i64, !dbg !242
  %cond = trunc i64 %ge.i64 to i1, !dbg !242
  br i1 %cond, label %then, label %else, !dbg !242

then:                                             ; preds = %entry
  %add = add i64 %call, 3, !dbg !244
  store i64 %add, ptr %start, align 8, !dbg !244, !tbaa !6
  br label %merge, !dbg !244

else:                                             ; preds = %entry
  br label %merge, !dbg !244

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !244
  %colon_pos = alloca i64, align 8, !dbg !245
  store i64 -1, ptr %colon_pos, align 8, !dbg !245, !tbaa !6
    #dbg_declare(ptr %colon_pos, !230, !DIExpression(), !246)
  %host_end = alloca i64, align 8, !dbg !247
  %url2 = load i64, ptr %url, align 8, !dbg !247, !tbaa !6
  %call3 = call i64 @len(i64 %url2), !dbg !247
  store i64 %call3, ptr %host_end, align 8, !dbg !247, !tbaa !6
    #dbg_declare(ptr %host_end, !231, !DIExpression(), !248)
  %i = alloca i64, align 8, !dbg !249
  %start4 = load i64, ptr %start, align 8, !dbg !249, !tbaa !6
  store i64 %start4, ptr %i, align 8, !dbg !249, !tbaa !6
    #dbg_declare(ptr %i, !232, !DIExpression(), !250)
  br label %while.cond, !dbg !251

while.cond:                                       ; preds = %merge33, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !251, !tbaa !6
  %url6 = load i64, ptr %url, align 8, !dbg !251, !tbaa !6
  %call7 = call i64 @len(i64 %url6), !dbg !251
  %lt = icmp slt i64 %i5, %call7, !dbg !251
  %lt.i64 = zext i1 %lt to i64, !dbg !251
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !251
  br i1 %cond8, label %while.body, label %while.end, !dbg !251

while.body:                                       ; preds = %while.cond
  %url9 = load i64, ptr %url, align 8, !dbg !251, !tbaa !6
  %i10 = load i64, ptr %i, align 8, !dbg !251, !tbaa !6
  %chr = call i64 @byte_at(i64 %url9, i64 %i10), !dbg !251
  %eq = icmp eq i64 %chr, 58, !dbg !251
  %eq.i64 = zext i1 %eq to i64, !dbg !251
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !251
  br i1 %cond11, label %then12, label %else13, !dbg !251

while.end:                                        ; preds = %while.cond
  %colon_pos40 = load i64, ptr %colon_pos, align 8, !dbg !252, !tbaa !6
  %lt41 = icmp slt i64 %colon_pos40, 0, !dbg !252
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !252
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !252
  br i1 %cond43, label %then44, label %else45, !dbg !252

then12:                                           ; preds = %while.body
  %colon_pos15 = load i64, ptr %colon_pos, align 8, !dbg !251, !tbaa !6
  %lt16 = icmp slt i64 %colon_pos15, 0, !dbg !251
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !251
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !251
  br i1 %cond18, label %then19, label %else20, !dbg !251

else13:                                           ; preds = %while.body
  br label %merge14, !dbg !253

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ %ifval23, %merge21 ], [ 0, %else13 ], !dbg !253
  %url25 = load i64, ptr %url, align 8, !dbg !253, !tbaa !6
  %i26 = load i64, ptr %i, align 8, !dbg !253, !tbaa !6
  %chr27 = call i64 @byte_at(i64 %url25, i64 %i26), !dbg !253
  %eq28 = icmp eq i64 %chr27, 47, !dbg !253
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !253
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !253
  br i1 %cond30, label %then31, label %else32, !dbg !253

then19:                                           ; preds = %then12
  %i22 = load i64, ptr %i, align 8, !dbg !253, !tbaa !6
  store i64 %i22, ptr %colon_pos, align 8, !dbg !253, !tbaa !6
  br label %merge21, !dbg !253

else20:                                           ; preds = %then12
  br label %merge21, !dbg !253

merge21:                                          ; preds = %else20, %then19
  %ifval23 = phi i64 [ %i22, %then19 ], [ 0, %else20 ], !dbg !253
  br label %merge14, !dbg !253

then31:                                           ; preds = %merge14
  %i34 = load i64, ptr %i, align 8, !dbg !254, !tbaa !6
  store i64 %i34, ptr %host_end, align 8, !dbg !254, !tbaa !6
  %url35 = load i64, ptr %url, align 8, !dbg !255, !tbaa !6
  %call36 = call i64 @len(i64 %url35), !dbg !255
  store i64 %call36, ptr %i, align 8, !dbg !255, !tbaa !6
  br label %merge33, !dbg !255

else32:                                           ; preds = %merge14
  br label %merge33, !dbg !255

merge33:                                          ; preds = %else32, %then31
  %ifval37 = phi i64 [ %call36, %then31 ], [ 0, %else32 ], !dbg !255
  %i38 = load i64, ptr %i, align 8, !dbg !252, !tbaa !6
  %add39 = add i64 %i38, 1, !dbg !252
  store i64 %add39, ptr %i, align 8, !dbg !252, !tbaa !6
  br label %while.cond, !dbg !252

then44:                                           ; preds = %while.end
  %url47 = load i64, ptr %url, align 8, !dbg !256, !tbaa !6
  %call48 = call i64 @net_url_scheme(i64 %url47), !dbg !256
  %scheme = alloca i64, align 8, !dbg !256
  store i64 %call48, ptr %scheme, align 8, !dbg !256
    #dbg_declare(ptr %scheme, !233, !DIExpression(), !257)
  %call49 = call i64 @net_default_port(i64 %call48), !dbg !258
  ret i64 %call49, !dbg !258

else45:                                           ; preds = %while.end
  br label %merge46, !dbg !258

merge46:                                          ; preds = %else45
  %colon_pos50 = load i64, ptr %colon_pos, align 8, !dbg !258, !tbaa !6
  %host_end51 = load i64, ptr %host_end, align 8, !dbg !258, !tbaa !6
  %ge52 = icmp sge i64 %colon_pos50, %host_end51, !dbg !258
  %ge.i6453 = zext i1 %ge52 to i64, !dbg !258
  %cond54 = trunc i64 %ge.i6453 to i1, !dbg !258
  br i1 %cond54, label %then55, label %else56, !dbg !258

then55:                                           ; preds = %merge46
  %url58 = load i64, ptr %url, align 8, !dbg !259, !tbaa !6
  %call59 = call i64 @net_url_scheme(i64 %url58), !dbg !259
  %scheme60 = alloca i64, align 8, !dbg !259
  store i64 %call59, ptr %scheme60, align 8, !dbg !259
    #dbg_declare(ptr %scheme60, !234, !DIExpression(), !260)
  %call61 = call i64 @net_default_port(i64 %call59), !dbg !261
  ret i64 %call61, !dbg !261

else56:                                           ; preds = %merge46
  br label %merge57, !dbg !261

merge57:                                          ; preds = %else56
  %port = alloca i64, align 8, !dbg !262
  store i64 0, ptr %port, align 8, !dbg !262, !tbaa !6
    #dbg_declare(ptr %port, !235, !DIExpression(), !263)
  %digit_count = alloca i64, align 8, !dbg !264
  store i64 0, ptr %digit_count, align 8, !dbg !264, !tbaa !6
    #dbg_declare(ptr %digit_count, !236, !DIExpression(), !265)
  %j = alloca i64, align 8, !dbg !266
  %colon_pos62 = load i64, ptr %colon_pos, align 8, !dbg !266, !tbaa !6
  %add63 = add i64 %colon_pos62, 1, !dbg !266
  store i64 %add63, ptr %j, align 8, !dbg !266, !tbaa !6
    #dbg_declare(ptr %j, !237, !DIExpression(), !267)
  br label %while.cond64, !dbg !268

while.cond64:                                     ; preds = %merge80, %merge57
  %j67 = load i64, ptr %j, align 8, !dbg !268, !tbaa !6
  %host_end68 = load i64, ptr %host_end, align 8, !dbg !268, !tbaa !6
  %lt69 = icmp slt i64 %j67, %host_end68, !dbg !268
  %lt.i6470 = zext i1 %lt69 to i64, !dbg !268
  %cond71 = trunc i64 %lt.i6470 to i1, !dbg !268
  br i1 %cond71, label %while.body65, label %while.end66, !dbg !268

while.body65:                                     ; preds = %while.cond64
  %url72 = load i64, ptr %url, align 8, !dbg !269, !tbaa !6
  %j73 = load i64, ptr %j, align 8, !dbg !269, !tbaa !6
  %chr74 = call i64 @byte_at(i64 %url72, i64 %j73), !dbg !269
  %ch = alloca i64, align 8, !dbg !269
  store i64 %chr74, ptr %ch, align 8, !dbg !269
    #dbg_declare(ptr %ch, !238, !DIExpression(), !270)
  %ge75 = icmp sge i64 %chr74, 48, !dbg !269
  %ge.i6476 = zext i1 %ge75 to i64, !dbg !269
  %cond77 = trunc i64 %ge.i6476 to i1, !dbg !269
  br i1 %cond77, label %then78, label %else79, !dbg !269

while.end66:                                      ; preds = %while.cond64
  %digit_count93 = load i64, ptr %digit_count, align 8, !dbg !271, !tbaa !6
  %eq94 = icmp eq i64 %digit_count93, 0, !dbg !271
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !271
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !271
  br i1 %cond96, label %then97, label %else98, !dbg !271

then78:                                           ; preds = %while.body65
  %le = icmp sle i64 %chr74, 57, !dbg !269
  %le.i64 = zext i1 %le to i64, !dbg !269
  %cond81 = trunc i64 %le.i64 to i1, !dbg !269
  br i1 %cond81, label %then82, label %else83, !dbg !269

else79:                                           ; preds = %while.body65
  br label %merge80, !dbg !272

merge80:                                          ; preds = %else79, %merge84
  %ifval90 = phi i64 [ %ifval89, %merge84 ], [ 0, %else79 ], !dbg !272
  %j91 = load i64, ptr %j, align 8, !dbg !271, !tbaa !6
  %add92 = add i64 %j91, 1, !dbg !271
  store i64 %add92, ptr %j, align 8, !dbg !271, !tbaa !6
  br label %while.cond64, !dbg !271

then82:                                           ; preds = %then78
  %port85 = load i64, ptr %port, align 8, !dbg !273, !tbaa !6
  %mul = mul i64 %port85, 10, !dbg !273
  %sub = sub i64 %chr74, 48, !dbg !273
  %add86 = add i64 %mul, %sub, !dbg !273
  store i64 %add86, ptr %port, align 8, !dbg !273, !tbaa !6
  %digit_count87 = load i64, ptr %digit_count, align 8, !dbg !272, !tbaa !6
  %add88 = add i64 %digit_count87, 1, !dbg !272
  store i64 %add88, ptr %digit_count, align 8, !dbg !272, !tbaa !6
  br label %merge84, !dbg !272

else83:                                           ; preds = %then78
  br label %merge84, !dbg !272

merge84:                                          ; preds = %else83, %then82
  %ifval89 = phi i64 [ %add88, %then82 ], [ 0, %else83 ], !dbg !272
  br label %merge80, !dbg !272

then97:                                           ; preds = %while.end66
  %url100 = load i64, ptr %url, align 8, !dbg !274, !tbaa !6
  %call101 = call i64 @net_url_scheme(i64 %url100), !dbg !274
  %scheme102 = alloca i64, align 8, !dbg !274
  store i64 %call101, ptr %scheme102, align 8, !dbg !274
    #dbg_declare(ptr %scheme102, !239, !DIExpression(), !275)
  %call103 = call i64 @net_default_port(i64 %call101), !dbg !276
  ret i64 %call103, !dbg !276

else98:                                           ; preds = %while.end66
  br label %merge99, !dbg !276

merge99:                                          ; preds = %else98
  %port104 = load i64, ptr %port, align 8, !dbg !277, !tbaa !6
  ret i64 %port104, !dbg !277
}

define i64 @net_default_port(i64 %0) !dbg !278 {
entry:
  %scheme = alloca i64, align 8, !dbg !279
  store i64 %0, ptr %scheme, align 8, !dbg !279
  %scheme1 = load i64, ptr %scheme, align 8, !dbg !279, !tbaa !6
  %streq = call i64 @str_eq(i64 %scheme1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !279
  %cond = trunc i64 %streq to i1, !dbg !279
  br i1 %cond, label %then, label %else, !dbg !279

then:                                             ; preds = %entry
  ret i64 80, !dbg !284

else:                                             ; preds = %entry
  br label %merge, !dbg !284

merge:                                            ; preds = %else
  %scheme2 = load i64, ptr %scheme, align 8, !dbg !284, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %scheme2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !284
  %cond4 = trunc i64 %streq3 to i1, !dbg !284
  br i1 %cond4, label %then5, label %else6, !dbg !284

then5:                                            ; preds = %merge
  ret i64 443, !dbg !285

else6:                                            ; preds = %merge
  br label %merge7, !dbg !285

merge7:                                           ; preds = %else6
  %scheme8 = load i64, ptr %scheme, align 8, !dbg !285, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %scheme8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !285
  %cond10 = trunc i64 %streq9 to i1, !dbg !285
  br i1 %cond10, label %then11, label %else12, !dbg !285

then11:                                           ; preds = %merge7
  ret i64 21, !dbg !286

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !286

merge13:                                          ; preds = %else12
  %scheme14 = load i64, ptr %scheme, align 8, !dbg !286, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %scheme14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !286
  %cond16 = trunc i64 %streq15 to i1, !dbg !286
  br i1 %cond16, label %then17, label %else18, !dbg !286

then17:                                           ; preds = %merge13
  ret i64 22, !dbg !287

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !287

merge19:                                          ; preds = %else18
  %scheme20 = load i64, ptr %scheme, align 8, !dbg !287, !tbaa !6
  %streq21 = call i64 @str_eq(i64 %scheme20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !287
  %cond22 = trunc i64 %streq21 to i1, !dbg !287
  br i1 %cond22, label %then23, label %else24, !dbg !287

then23:                                           ; preds = %merge19
  ret i64 80, !dbg !288

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !288

merge25:                                          ; preds = %else24
  %scheme26 = load i64, ptr %scheme, align 8, !dbg !288, !tbaa !6
  %streq27 = call i64 @str_eq(i64 %scheme26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !288
  %cond28 = trunc i64 %streq27 to i1, !dbg !288
  br i1 %cond28, label %then29, label %else30, !dbg !288

then29:                                           ; preds = %merge25
  ret i64 443, !dbg !289

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !289

merge31:                                          ; preds = %else30
  ret i64 -1, !dbg !290
}

define i64 @net_url_path(i64 %0) !dbg !291 {
entry:
  %url = alloca i64, align 8, !dbg !277
  store i64 %0, ptr %url, align 8, !dbg !277
  %start = alloca i64, align 8, !dbg !298
  store i64 0, ptr %start, align 8, !dbg !298, !tbaa !6
    #dbg_declare(ptr %start, !293, !DIExpression(), !299)
  %url1 = load i64, ptr %url, align 8, !dbg !300, !tbaa !6
  %call = call i64 @net_find_scheme_end(i64 %url1), !dbg !300
  %scheme_end = alloca i64, align 8, !dbg !300
  store i64 %call, ptr %scheme_end, align 8, !dbg !300
    #dbg_declare(ptr %scheme_end, !294, !DIExpression(), !301)
  %ge = icmp sge i64 %call, 0, !dbg !300
  %ge.i64 = zext i1 %ge to i64, !dbg !300
  %cond = trunc i64 %ge.i64 to i1, !dbg !300
  br i1 %cond, label %then, label %else, !dbg !300

then:                                             ; preds = %entry
  %add = add i64 %call, 3, !dbg !302
  store i64 %add, ptr %start, align 8, !dbg !302, !tbaa !6
  br label %merge, !dbg !302

else:                                             ; preds = %entry
  br label %merge, !dbg !302

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !302
  %url2 = load i64, ptr %url, align 8, !dbg !303, !tbaa !6
  %start3 = load i64, ptr %start, align 8, !dbg !303, !tbaa !6
  %call4 = call i64 @net_find_byte_from(i64 %url2, i64 47, i64 %start3), !dbg !303
  %slash = alloca i64, align 8, !dbg !303
  store i64 %call4, ptr %slash, align 8, !dbg !303
    #dbg_declare(ptr %slash, !295, !DIExpression(), !304)
  %lt = icmp slt i64 %call4, 0, !dbg !303
  %lt.i64 = zext i1 %lt to i64, !dbg !303
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !303
  br i1 %cond5, label %then6, label %else7, !dbg !303

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !305

else7:                                            ; preds = %merge
  br label %merge8, !dbg !305

merge8:                                           ; preds = %else7
  %end_pos = alloca i64, align 8, !dbg !306
  %url9 = load i64, ptr %url, align 8, !dbg !306, !tbaa !6
  %call10 = call i64 @len(i64 %url9), !dbg !306
  store i64 %call10, ptr %end_pos, align 8, !dbg !306, !tbaa !6
    #dbg_declare(ptr %end_pos, !296, !DIExpression(), !307)
  %url11 = load i64, ptr %url, align 8, !dbg !308, !tbaa !6
  %call12 = call i64 @net_find_byte_from(i64 %url11, i64 63, i64 %call4), !dbg !308
  %qmark = alloca i64, align 8, !dbg !308
  store i64 %call12, ptr %qmark, align 8, !dbg !308
    #dbg_declare(ptr %qmark, !297, !DIExpression(), !309)
  %ge13 = icmp sge i64 %call12, 0, !dbg !308
  %ge.i6414 = zext i1 %ge13 to i64, !dbg !308
  %cond15 = trunc i64 %ge.i6414 to i1, !dbg !308
  br i1 %cond15, label %then16, label %else17, !dbg !308

then16:                                           ; preds = %merge8
  store i64 %call12, ptr %end_pos, align 8, !dbg !310, !tbaa !6
  br label %merge18, !dbg !310

else17:                                           ; preds = %merge8
  br label %merge18, !dbg !310

merge18:                                          ; preds = %else17, %then16
  %ifval19 = phi i64 [ %call12, %then16 ], [ 0, %else17 ], !dbg !310
  %url20 = load i64, ptr %url, align 8, !dbg !311, !tbaa !6
  %end_pos21 = load i64, ptr %end_pos, align 8, !dbg !311, !tbaa !6
  %call22 = call i64 @slice(i64 %url20, i64 %call4, i64 %end_pos21), !dbg !311
  ret i64 %call22, !dbg !311
}

define i64 @net_parse_host_port_host(i64 %0) !dbg !312 {
entry:
  %hostport = alloca i64, align 8, !dbg !311
  store i64 %0, ptr %hostport, align 8, !dbg !311
  %hostport1 = load i64, ptr %hostport, align 8, !dbg !315, !tbaa !6
  %call = call i64 @net_find_byte(i64 %hostport1, i64 58), !dbg !315
  %colon = alloca i64, align 8, !dbg !315
  store i64 %call, ptr %colon, align 8, !dbg !315
    #dbg_declare(ptr %colon, !314, !DIExpression(), !316)
  %lt = icmp slt i64 %call, 0, !dbg !315
  %lt.i64 = zext i1 %lt to i64, !dbg !315
  %cond = trunc i64 %lt.i64 to i1, !dbg !315
  br i1 %cond, label %then, label %else, !dbg !315

then:                                             ; preds = %entry
  %hostport2 = load i64, ptr %hostport, align 8, !dbg !317, !tbaa !6
  ret i64 %hostport2, !dbg !317

else:                                             ; preds = %entry
  br label %merge, !dbg !317

merge:                                            ; preds = %else
  %hostport3 = load i64, ptr %hostport, align 8, !dbg !318, !tbaa !6
  %call4 = call i64 @slice(i64 %hostport3, i64 0, i64 %call), !dbg !318
  ret i64 %call4, !dbg !318
}

define i64 @net_parse_host_port(i64 %0) !dbg !280 {
entry:
  %hostport = alloca i64, align 8, !dbg !318
  store i64 %0, ptr %hostport, align 8, !dbg !318
  %hostport1 = load i64, ptr %hostport, align 8, !dbg !319, !tbaa !6
  %call = call i64 @net_find_byte(i64 %hostport1, i64 58), !dbg !319
  %colon = alloca i64, align 8, !dbg !319
  store i64 %call, ptr %colon, align 8, !dbg !319
    #dbg_declare(ptr %colon, !282, !DIExpression(), !320)
  %lt = icmp slt i64 %call, 0, !dbg !319
  %lt.i64 = zext i1 %lt to i64, !dbg !319
  %cond = trunc i64 %lt.i64 to i1, !dbg !319
  br i1 %cond, label %then, label %else, !dbg !319

then:                                             ; preds = %entry
  ret i64 -1, !dbg !321

else:                                             ; preds = %entry
  br label %merge, !dbg !321

merge:                                            ; preds = %else
  %hostport2 = load i64, ptr %hostport, align 8, !dbg !322, !tbaa !6
  %add = add i64 %call, 1, !dbg !322
  %hostport3 = load i64, ptr %hostport, align 8, !dbg !322, !tbaa !6
  %call4 = call i64 @len(i64 %hostport3), !dbg !322
  %call5 = call i64 @slice(i64 %hostport2, i64 %add, i64 %call4), !dbg !322
  %port_str = alloca i64, align 8, !dbg !322
  store i64 %call5, ptr %port_str, align 8, !dbg !322
    #dbg_declare(ptr %port_str, !283, !DIExpression(), !323)
  %call6 = call i64 @net_parse_int(i64 %call5), !dbg !279
  ret i64 %call6, !dbg !279
}

declare i64 @str_eq(i64, i64)

define i64 @net_is_loopback(i64 %0) !dbg !324 {
entry:
  %addr = alloca i64, align 8, !dbg !290
  store i64 %0, ptr %addr, align 8, !dbg !290
  %addr1 = load i64, ptr %addr, align 8, !dbg !290, !tbaa !6
  %call = call i64 @net_validate_ipv4(i64 %addr1), !dbg !290
  %eq = icmp eq i64 %call, 0, !dbg !290
  %eq.i64 = zext i1 %eq to i64, !dbg !290
  %cond = trunc i64 %eq.i64 to i1, !dbg !290
  br i1 %cond, label %then, label %else, !dbg !290

then:                                             ; preds = %entry
  ret i64 0, !dbg !328

else:                                             ; preds = %entry
  br label %merge, !dbg !328

merge:                                            ; preds = %else
  %addr2 = load i64, ptr %addr, align 8, !dbg !329, !tbaa !6
  %call3 = call i64 @net_find_byte(i64 %addr2, i64 46), !dbg !329
  %dot = alloca i64, align 8, !dbg !329
  store i64 %call3, ptr %dot, align 8, !dbg !329
    #dbg_declare(ptr %dot, !326, !DIExpression(), !330)
  %lt = icmp slt i64 %call3, 0, !dbg !329
  %lt.i64 = zext i1 %lt to i64, !dbg !329
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !329
  br i1 %cond4, label %then5, label %else6, !dbg !329

then5:                                            ; preds = %merge
  ret i64 0, !dbg !331

else6:                                            ; preds = %merge
  br label %merge7, !dbg !331

merge7:                                           ; preds = %else6
  %addr8 = load i64, ptr %addr, align 8, !dbg !332, !tbaa !6
  %call9 = call i64 @net_parse_octet(i64 %addr8, i64 0, i64 %call3), !dbg !332
  %first = alloca i64, align 8, !dbg !332
  store i64 %call9, ptr %first, align 8, !dbg !332
    #dbg_declare(ptr %first, !327, !DIExpression(), !333)
  %eq10 = icmp eq i64 %call9, 127, !dbg !332
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !332
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !332
  br i1 %cond12, label %then13, label %else14, !dbg !332

then13:                                           ; preds = %merge7
  ret i64 1, !dbg !334

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !334

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !335
}

define i64 @net_is_private(i64 %0) !dbg !336 {
entry:
  %addr = alloca i64, align 8, !dbg !335
  store i64 %0, ptr %addr, align 8, !dbg !335
  %addr1 = load i64, ptr %addr, align 8, !dbg !335, !tbaa !6
  %call = call i64 @net_validate_ipv4(i64 %addr1), !dbg !335
  %eq = icmp eq i64 %call, 0, !dbg !335
  %eq.i64 = zext i1 %eq to i64, !dbg !335
  %cond = trunc i64 %eq.i64 to i1, !dbg !335
  br i1 %cond, label %then, label %else, !dbg !335

then:                                             ; preds = %entry
  ret i64 0, !dbg !339

else:                                             ; preds = %entry
  br label %merge, !dbg !339

merge:                                            ; preds = %else
  %addr2 = load i64, ptr %addr, align 8, !dbg !340, !tbaa !6
  %call3 = call i64 @net_ipv4_to_u32(i64 %addr2), !dbg !340
  %ip = alloca i64, align 8, !dbg !340
  store i64 %call3, ptr %ip, align 8, !dbg !340
    #dbg_declare(ptr %ip, !338, !DIExpression(), !341)
  %ge = icmp sge i64 %call3, 167772160, !dbg !340
  %ge.i64 = zext i1 %ge to i64, !dbg !340
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !340
  br i1 %cond4, label %then5, label %else6, !dbg !340

then5:                                            ; preds = %merge
  %le = icmp sle i64 %call3, 184549375, !dbg !340
  %le.i64 = zext i1 %le to i64, !dbg !340
  %cond8 = trunc i64 %le.i64 to i1, !dbg !340
  br i1 %cond8, label %then9, label %else10, !dbg !340

else6:                                            ; preds = %merge
  br label %merge7, !dbg !342

merge7:                                           ; preds = %else6, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else6 ], !dbg !342
  %ge12 = icmp sge i64 %call3, 2886729728, !dbg !342
  %ge.i6413 = zext i1 %ge12 to i64, !dbg !342
  %cond14 = trunc i64 %ge.i6413 to i1, !dbg !342
  br i1 %cond14, label %then15, label %else16, !dbg !342

then9:                                            ; preds = %then5
  ret i64 1, !dbg !342

else10:                                           ; preds = %then5
  br label %merge11, !dbg !342

merge11:                                          ; preds = %else10
  br label %merge7, !dbg !342

then15:                                           ; preds = %merge7
  %le18 = icmp sle i64 %call3, 2887778303, !dbg !342
  %le.i6419 = zext i1 %le18 to i64, !dbg !342
  %cond20 = trunc i64 %le.i6419 to i1, !dbg !342
  br i1 %cond20, label %then21, label %else22, !dbg !342

else16:                                           ; preds = %merge7
  br label %merge17, !dbg !343

merge17:                                          ; preds = %else16, %merge23
  %ifval24 = phi i64 [ 0, %merge23 ], [ 0, %else16 ], !dbg !343
  %ge25 = icmp sge i64 %call3, 3232235520, !dbg !343
  %ge.i6426 = zext i1 %ge25 to i64, !dbg !343
  %cond27 = trunc i64 %ge.i6426 to i1, !dbg !343
  br i1 %cond27, label %then28, label %else29, !dbg !343

then21:                                           ; preds = %then15
  ret i64 1, !dbg !343

else22:                                           ; preds = %then15
  br label %merge23, !dbg !343

merge23:                                          ; preds = %else22
  br label %merge17, !dbg !343

then28:                                           ; preds = %merge17
  %le31 = icmp sle i64 %call3, 3232301055, !dbg !343
  %le.i6432 = zext i1 %le31 to i64, !dbg !343
  %cond33 = trunc i64 %le.i6432 to i1, !dbg !343
  br i1 %cond33, label %then34, label %else35, !dbg !343

else29:                                           ; preds = %merge17
  br label %merge30, !dbg !344

merge30:                                          ; preds = %else29, %merge36
  %ifval37 = phi i64 [ 0, %merge36 ], [ 0, %else29 ], !dbg !344
  ret i64 0, !dbg !345

then34:                                           ; preds = %then28
  ret i64 1, !dbg !344

else35:                                           ; preds = %then28
  br label %merge36, !dbg !344

merge36:                                          ; preds = %else35
  br label %merge30, !dbg !344
}

define i64 @net_is_valid_port(i64 %0) !dbg !346 {
entry:
  %port = alloca i64, align 8, !dbg !345
  store i64 %0, ptr %port, align 8, !dbg !345
  %port1 = load i64, ptr %port, align 8, !dbg !345, !tbaa !6
  %lt = icmp slt i64 %port1, 1, !dbg !345
  %lt.i64 = zext i1 %lt to i64, !dbg !345
  %cond = trunc i64 %lt.i64 to i1, !dbg !345
  br i1 %cond, label %then, label %else, !dbg !345

then:                                             ; preds = %entry
  ret i64 0, !dbg !347

else:                                             ; preds = %entry
  br label %merge, !dbg !347

merge:                                            ; preds = %else
  %port2 = load i64, ptr %port, align 8, !dbg !347, !tbaa !6
  %gt = icmp sgt i64 %port2, 65535, !dbg !347
  %gt.i64 = zext i1 %gt to i64, !dbg !347
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !347
  br i1 %cond3, label %then4, label %else5, !dbg !347

then4:                                            ; preds = %merge
  ret i64 0, !dbg !348

else5:                                            ; preds = %merge
  br label %merge6, !dbg !348

merge6:                                           ; preds = %else5
  ret i64 1, !dbg !349
}

define internal i64 @net_is_unreserved(i64 %0) !dbg !350 {
entry:
  %c = alloca i64, align 8, !dbg !349
  store i64 %0, ptr %c, align 8, !dbg !349
  %c1 = load i64, ptr %c, align 8, !dbg !349, !tbaa !6
  %ge = icmp sge i64 %c1, 65, !dbg !349
  %ge.i64 = zext i1 %ge to i64, !dbg !349
  %cond = trunc i64 %ge.i64 to i1, !dbg !349
  br i1 %cond, label %then, label %else, !dbg !349

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !349, !tbaa !6
  %le = icmp sle i64 %c2, 90, !dbg !349
  %le.i64 = zext i1 %le to i64, !dbg !349
  %cond3 = trunc i64 %le.i64 to i1, !dbg !349
  br i1 %cond3, label %then4, label %else5, !dbg !349

else:                                             ; preds = %entry
  br label %merge, !dbg !351

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !351
  %c7 = load i64, ptr %c, align 8, !dbg !351, !tbaa !6
  %ge8 = icmp sge i64 %c7, 97, !dbg !351
  %ge.i649 = zext i1 %ge8 to i64, !dbg !351
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !351
  br i1 %cond10, label %then11, label %else12, !dbg !351

then4:                                            ; preds = %then
  ret i64 1, !dbg !351

else5:                                            ; preds = %then
  br label %merge6, !dbg !351

merge6:                                           ; preds = %else5
  br label %merge, !dbg !351

then11:                                           ; preds = %merge
  %c14 = load i64, ptr %c, align 8, !dbg !351, !tbaa !6
  %le15 = icmp sle i64 %c14, 122, !dbg !351
  %le.i6416 = zext i1 %le15 to i64, !dbg !351
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !351
  br i1 %cond17, label %then18, label %else19, !dbg !351

else12:                                           ; preds = %merge
  br label %merge13, !dbg !352

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !352
  %c22 = load i64, ptr %c, align 8, !dbg !352, !tbaa !6
  %ge23 = icmp sge i64 %c22, 48, !dbg !352
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !352
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !352
  br i1 %cond25, label %then26, label %else27, !dbg !352

then18:                                           ; preds = %then11
  ret i64 1, !dbg !352

else19:                                           ; preds = %then11
  br label %merge20, !dbg !352

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !352

then26:                                           ; preds = %merge13
  %c29 = load i64, ptr %c, align 8, !dbg !352, !tbaa !6
  %le30 = icmp sle i64 %c29, 57, !dbg !352
  %le.i6431 = zext i1 %le30 to i64, !dbg !352
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !352
  br i1 %cond32, label %then33, label %else34, !dbg !352

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !353

merge28:                                          ; preds = %else27, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else27 ], !dbg !353
  %c37 = load i64, ptr %c, align 8, !dbg !353, !tbaa !6
  %eq = icmp eq i64 %c37, 45, !dbg !353
  %eq.i64 = zext i1 %eq to i64, !dbg !353
  %cond38 = trunc i64 %eq.i64 to i1, !dbg !353
  br i1 %cond38, label %then39, label %else40, !dbg !353

then33:                                           ; preds = %then26
  ret i64 1, !dbg !353

else34:                                           ; preds = %then26
  br label %merge35, !dbg !353

merge35:                                          ; preds = %else34
  br label %merge28, !dbg !353

then39:                                           ; preds = %merge28
  ret i64 1, !dbg !354

else40:                                           ; preds = %merge28
  br label %merge41, !dbg !354

merge41:                                          ; preds = %else40
  %c42 = load i64, ptr %c, align 8, !dbg !354, !tbaa !6
  %eq43 = icmp eq i64 %c42, 95, !dbg !354
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !354
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !354
  br i1 %cond45, label %then46, label %else47, !dbg !354

then46:                                           ; preds = %merge41
  ret i64 1, !dbg !355

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !355

merge48:                                          ; preds = %else47
  %c49 = load i64, ptr %c, align 8, !dbg !355, !tbaa !6
  %eq50 = icmp eq i64 %c49, 46, !dbg !355
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !355
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !355
  br i1 %cond52, label %then53, label %else54, !dbg !355

then53:                                           ; preds = %merge48
  ret i64 1, !dbg !356

else54:                                           ; preds = %merge48
  br label %merge55, !dbg !356

merge55:                                          ; preds = %else54
  %c56 = load i64, ptr %c, align 8, !dbg !356, !tbaa !6
  %eq57 = icmp eq i64 %c56, 126, !dbg !356
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !356
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !356
  br i1 %cond59, label %then60, label %else61, !dbg !356

then60:                                           ; preds = %merge55
  ret i64 1, !dbg !357

else61:                                           ; preds = %merge55
  br label %merge62, !dbg !357

merge62:                                          ; preds = %else61
  ret i64 0, !dbg !358
}

define internal i64 @net_byte_to_hex(i64 %0) !dbg !359 {
entry:
  %c = alloca i64, align 8, !dbg !358
  store i64 %0, ptr %c, align 8, !dbg !358
  %hex = alloca i64, align 8, !dbg !365
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %hex, align 8, !dbg !365
    #dbg_declare(ptr %hex, !361, !DIExpression(), !366)
  %c1 = load i64, ptr %c, align 8, !dbg !367, !tbaa !6
  %div = sdiv i64 %c1, 16, !dbg !367
  %c2 = load i64, ptr %c, align 8, !dbg !367, !tbaa !6
  %div3 = sdiv i64 %c2, 16, !dbg !367
  %add = add i64 %div3, 1, !dbg !367
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %div, i64 %add), !dbg !367
  %hi = alloca i64, align 8, !dbg !367
  store i64 %call, ptr %hi, align 8, !dbg !367
    #dbg_declare(ptr %hi, !362, !DIExpression(), !368)
  %c4 = load i64, ptr %c, align 8, !dbg !369, !tbaa !6
  %rem = srem i64 %c4, 16, !dbg !369
  %c5 = load i64, ptr %c, align 8, !dbg !369, !tbaa !6
  %rem6 = srem i64 %c5, 16, !dbg !369
  %add7 = add i64 %rem6, 1, !dbg !369
  %call8 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %rem, i64 %add7), !dbg !369
  %lo = alloca i64, align 8, !dbg !369
  store i64 %call8, ptr %lo, align 8, !dbg !369
    #dbg_declare(ptr %lo, !363, !DIExpression(), !370)
  %r = alloca i64, align 8, !dbg !371
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %r, align 8, !dbg !371, !tbaa !6
    #dbg_declare(ptr %r, !364, !DIExpression(), !372)
  %r9 = load i64, ptr %r, align 8, !dbg !373, !tbaa !6
  %call10 = call i64 @net_scat(i64 %r9, i64 %call), !dbg !373
  store i64 %call10, ptr %r, align 8, !dbg !373, !tbaa !6
  %r11 = load i64, ptr %r, align 8, !dbg !374, !tbaa !6
  %call12 = call i64 @net_scat(i64 %r11, i64 %call8), !dbg !374
  store i64 %call12, ptr %r, align 8, !dbg !374, !tbaa !6
  %r13 = load i64, ptr %r, align 8, !dbg !375, !tbaa !6
  ret i64 %r13, !dbg !375
}

define internal i64 @net_hex_value(i64 %0) !dbg !376 {
entry:
  %c = alloca i64, align 8, !dbg !375
  store i64 %0, ptr %c, align 8, !dbg !375
  %c1 = load i64, ptr %c, align 8, !dbg !375, !tbaa !6
  %ge = icmp sge i64 %c1, 48, !dbg !375
  %ge.i64 = zext i1 %ge to i64, !dbg !375
  %cond = trunc i64 %ge.i64 to i1, !dbg !375
  br i1 %cond, label %then, label %else, !dbg !375

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !375, !tbaa !6
  %le = icmp sle i64 %c2, 57, !dbg !375
  %le.i64 = zext i1 %le to i64, !dbg !375
  %cond3 = trunc i64 %le.i64 to i1, !dbg !375
  br i1 %cond3, label %then4, label %else5, !dbg !375

else:                                             ; preds = %entry
  br label %merge, !dbg !377

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !377
  %c8 = load i64, ptr %c, align 8, !dbg !377, !tbaa !6
  %ge9 = icmp sge i64 %c8, 65, !dbg !377
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !377
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !377
  br i1 %cond11, label %then12, label %else13, !dbg !377

then4:                                            ; preds = %then
  %c7 = load i64, ptr %c, align 8, !dbg !377, !tbaa !6
  %sub = sub i64 %c7, 48, !dbg !377
  ret i64 %sub, !dbg !377

else5:                                            ; preds = %then
  br label %merge6, !dbg !377

merge6:                                           ; preds = %else5
  br label %merge, !dbg !377

then12:                                           ; preds = %merge
  %c15 = load i64, ptr %c, align 8, !dbg !377, !tbaa !6
  %le16 = icmp sle i64 %c15, 70, !dbg !377
  %le.i6417 = zext i1 %le16 to i64, !dbg !377
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !377
  br i1 %cond18, label %then19, label %else20, !dbg !377

else13:                                           ; preds = %merge
  br label %merge14, !dbg !378

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !378
  %c25 = load i64, ptr %c, align 8, !dbg !378, !tbaa !6
  %ge26 = icmp sge i64 %c25, 97, !dbg !378
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !378
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !378
  br i1 %cond28, label %then29, label %else30, !dbg !378

then19:                                           ; preds = %then12
  %c22 = load i64, ptr %c, align 8, !dbg !378, !tbaa !6
  %sub23 = sub i64 %c22, 55, !dbg !378
  ret i64 %sub23, !dbg !378

else20:                                           ; preds = %then12
  br label %merge21, !dbg !378

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !378

then29:                                           ; preds = %merge14
  %c32 = load i64, ptr %c, align 8, !dbg !378, !tbaa !6
  %le33 = icmp sle i64 %c32, 102, !dbg !378
  %le.i6434 = zext i1 %le33 to i64, !dbg !378
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !378
  br i1 %cond35, label %then36, label %else37, !dbg !378

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !379

merge31:                                          ; preds = %else30, %merge38
  %ifval41 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !379
  ret i64 -1, !dbg !380

then36:                                           ; preds = %then29
  %c39 = load i64, ptr %c, align 8, !dbg !379, !tbaa !6
  %sub40 = sub i64 %c39, 87, !dbg !379
  ret i64 %sub40, !dbg !379

else37:                                           ; preds = %then29
  br label %merge38, !dbg !379

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !379
}

define internal i64 @net_byte_to_char(i64 %0) !dbg !381 {
entry:
  %b = alloca i64, align 8, !dbg !380
  store i64 %0, ptr %b, align 8, !dbg !380
  %lower = alloca i64, align 8, !dbg !386
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %lower, align 8, !dbg !386
    #dbg_declare(ptr %lower, !383, !DIExpression(), !387)
  %b1 = load i64, ptr %b, align 8, !dbg !386, !tbaa !6
  %ge = icmp sge i64 %b1, 97, !dbg !386
  %ge.i64 = zext i1 %ge to i64, !dbg !386
  %cond = trunc i64 %ge.i64 to i1, !dbg !386
  br i1 %cond, label %then, label %else, !dbg !386

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !386, !tbaa !6
  %le = icmp sle i64 %b2, 122, !dbg !386
  %le.i64 = zext i1 %le to i64, !dbg !386
  %cond3 = trunc i64 %le.i64 to i1, !dbg !386
  br i1 %cond3, label %then4, label %else5, !dbg !386

else:                                             ; preds = %entry
  br label %merge, !dbg !388

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !388
  %upper = alloca i64, align 8, !dbg !389
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %upper, align 8, !dbg !389
    #dbg_declare(ptr %upper, !384, !DIExpression(), !390)
  %b10 = load i64, ptr %b, align 8, !dbg !389, !tbaa !6
  %ge11 = icmp sge i64 %b10, 65, !dbg !389
  %ge.i6412 = zext i1 %ge11 to i64, !dbg !389
  %cond13 = trunc i64 %ge.i6412 to i1, !dbg !389
  br i1 %cond13, label %then14, label %else15, !dbg !389

then4:                                            ; preds = %then
  %b7 = load i64, ptr %b, align 8, !dbg !388, !tbaa !6
  %sub = sub i64 %b7, 97, !dbg !388
  %b8 = load i64, ptr %b, align 8, !dbg !388, !tbaa !6
  %sub9 = sub i64 %b8, 97, !dbg !388
  %add = add i64 %sub9, 1, !dbg !388
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %sub, i64 %add), !dbg !388
  ret i64 %call, !dbg !388

else5:                                            ; preds = %then
  br label %merge6, !dbg !388

merge6:                                           ; preds = %else5
  br label %merge, !dbg !388

then14:                                           ; preds = %merge
  %b17 = load i64, ptr %b, align 8, !dbg !389, !tbaa !6
  %le18 = icmp sle i64 %b17, 90, !dbg !389
  %le.i6419 = zext i1 %le18 to i64, !dbg !389
  %cond20 = trunc i64 %le.i6419 to i1, !dbg !389
  br i1 %cond20, label %then21, label %else22, !dbg !389

else15:                                           ; preds = %merge
  br label %merge16, !dbg !391

merge16:                                          ; preds = %else15, %merge23
  %ifval30 = phi i64 [ 0, %merge23 ], [ 0, %else15 ], !dbg !391
  %digs = alloca i64, align 8, !dbg !392
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %digs, align 8, !dbg !392
    #dbg_declare(ptr %digs, !385, !DIExpression(), !393)
  %b31 = load i64, ptr %b, align 8, !dbg !392, !tbaa !6
  %ge32 = icmp sge i64 %b31, 48, !dbg !392
  %ge.i6433 = zext i1 %ge32 to i64, !dbg !392
  %cond34 = trunc i64 %ge.i6433 to i1, !dbg !392
  br i1 %cond34, label %then35, label %else36, !dbg !392

then21:                                           ; preds = %then14
  %b24 = load i64, ptr %b, align 8, !dbg !391, !tbaa !6
  %sub25 = sub i64 %b24, 65, !dbg !391
  %b26 = load i64, ptr %b, align 8, !dbg !391, !tbaa !6
  %sub27 = sub i64 %b26, 65, !dbg !391
  %add28 = add i64 %sub27, 1, !dbg !391
  %call29 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %sub25, i64 %add28), !dbg !391
  ret i64 %call29, !dbg !391

else22:                                           ; preds = %then14
  br label %merge23, !dbg !391

merge23:                                          ; preds = %else22
  br label %merge16, !dbg !391

then35:                                           ; preds = %merge16
  %b38 = load i64, ptr %b, align 8, !dbg !392, !tbaa !6
  %le39 = icmp sle i64 %b38, 57, !dbg !392
  %le.i6440 = zext i1 %le39 to i64, !dbg !392
  %cond41 = trunc i64 %le.i6440 to i1, !dbg !392
  br i1 %cond41, label %then42, label %else43, !dbg !392

else36:                                           ; preds = %merge16
  br label %merge37, !dbg !394

merge37:                                          ; preds = %else36, %merge44
  %ifval51 = phi i64 [ 0, %merge44 ], [ 0, %else36 ], !dbg !394
  %b52 = load i64, ptr %b, align 8, !dbg !394, !tbaa !6
  %eq = icmp eq i64 %b52, 32, !dbg !394
  %eq.i64 = zext i1 %eq to i64, !dbg !394
  %cond53 = trunc i64 %eq.i64 to i1, !dbg !394
  br i1 %cond53, label %then54, label %else55, !dbg !394

then42:                                           ; preds = %then35
  %b45 = load i64, ptr %b, align 8, !dbg !394, !tbaa !6
  %sub46 = sub i64 %b45, 48, !dbg !394
  %b47 = load i64, ptr %b, align 8, !dbg !394, !tbaa !6
  %sub48 = sub i64 %b47, 48, !dbg !394
  %add49 = add i64 %sub48, 1, !dbg !394
  %call50 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %sub46, i64 %add49), !dbg !394
  ret i64 %call50, !dbg !394

else43:                                           ; preds = %then35
  br label %merge44, !dbg !394

merge44:                                          ; preds = %else43
  br label %merge37, !dbg !394

then54:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !395

else55:                                           ; preds = %merge37
  br label %merge56, !dbg !395

merge56:                                          ; preds = %else55
  %b57 = load i64, ptr %b, align 8, !dbg !395, !tbaa !6
  %eq58 = icmp eq i64 %b57, 33, !dbg !395
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !395
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !395
  br i1 %cond60, label %then61, label %else62, !dbg !395

then61:                                           ; preds = %merge56
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !396

else62:                                           ; preds = %merge56
  br label %merge63, !dbg !396

merge63:                                          ; preds = %else62
  %b64 = load i64, ptr %b, align 8, !dbg !396, !tbaa !6
  %eq65 = icmp eq i64 %b64, 34, !dbg !396
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !396
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !396
  br i1 %cond67, label %then68, label %else69, !dbg !396

then68:                                           ; preds = %merge63
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !397

else69:                                           ; preds = %merge63
  br label %merge70, !dbg !397

merge70:                                          ; preds = %else69
  %b71 = load i64, ptr %b, align 8, !dbg !397, !tbaa !6
  %eq72 = icmp eq i64 %b71, 35, !dbg !397
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !397
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !397
  br i1 %cond74, label %then75, label %else76, !dbg !397

then75:                                           ; preds = %merge70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !398

else76:                                           ; preds = %merge70
  br label %merge77, !dbg !398

merge77:                                          ; preds = %else76
  %b78 = load i64, ptr %b, align 8, !dbg !398, !tbaa !6
  %eq79 = icmp eq i64 %b78, 36, !dbg !398
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !398
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !398
  br i1 %cond81, label %then82, label %else83, !dbg !398

then82:                                           ; preds = %merge77
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !399

else83:                                           ; preds = %merge77
  br label %merge84, !dbg !399

merge84:                                          ; preds = %else83
  %b85 = load i64, ptr %b, align 8, !dbg !399, !tbaa !6
  %eq86 = icmp eq i64 %b85, 37, !dbg !399
  %eq.i6487 = zext i1 %eq86 to i64, !dbg !399
  %cond88 = trunc i64 %eq.i6487 to i1, !dbg !399
  br i1 %cond88, label %then89, label %else90, !dbg !399

then89:                                           ; preds = %merge84
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !400

else90:                                           ; preds = %merge84
  br label %merge91, !dbg !400

merge91:                                          ; preds = %else90
  %b92 = load i64, ptr %b, align 8, !dbg !400, !tbaa !6
  %eq93 = icmp eq i64 %b92, 38, !dbg !400
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !400
  %cond95 = trunc i64 %eq.i6494 to i1, !dbg !400
  br i1 %cond95, label %then96, label %else97, !dbg !400

then96:                                           ; preds = %merge91
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !401

else97:                                           ; preds = %merge91
  br label %merge98, !dbg !401

merge98:                                          ; preds = %else97
  %b99 = load i64, ptr %b, align 8, !dbg !401, !tbaa !6
  %eq100 = icmp eq i64 %b99, 39, !dbg !401
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !401
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !401
  br i1 %cond102, label %then103, label %else104, !dbg !401

then103:                                          ; preds = %merge98
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !402

else104:                                          ; preds = %merge98
  br label %merge105, !dbg !402

merge105:                                         ; preds = %else104
  %b106 = load i64, ptr %b, align 8, !dbg !402, !tbaa !6
  %eq107 = icmp eq i64 %b106, 40, !dbg !402
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !402
  %cond109 = trunc i64 %eq.i64108 to i1, !dbg !402
  br i1 %cond109, label %then110, label %else111, !dbg !402

then110:                                          ; preds = %merge105
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !403

else111:                                          ; preds = %merge105
  br label %merge112, !dbg !403

merge112:                                         ; preds = %else111
  %b113 = load i64, ptr %b, align 8, !dbg !403, !tbaa !6
  %eq114 = icmp eq i64 %b113, 41, !dbg !403
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !403
  %cond116 = trunc i64 %eq.i64115 to i1, !dbg !403
  br i1 %cond116, label %then117, label %else118, !dbg !403

then117:                                          ; preds = %merge112
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !404

else118:                                          ; preds = %merge112
  br label %merge119, !dbg !404

merge119:                                         ; preds = %else118
  %b120 = load i64, ptr %b, align 8, !dbg !404, !tbaa !6
  %eq121 = icmp eq i64 %b120, 42, !dbg !404
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !404
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !404
  br i1 %cond123, label %then124, label %else125, !dbg !404

then124:                                          ; preds = %merge119
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !405

else125:                                          ; preds = %merge119
  br label %merge126, !dbg !405

merge126:                                         ; preds = %else125
  %b127 = load i64, ptr %b, align 8, !dbg !405, !tbaa !6
  %eq128 = icmp eq i64 %b127, 43, !dbg !405
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !405
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !405
  br i1 %cond130, label %then131, label %else132, !dbg !405

then131:                                          ; preds = %merge126
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !406

else132:                                          ; preds = %merge126
  br label %merge133, !dbg !406

merge133:                                         ; preds = %else132
  %b134 = load i64, ptr %b, align 8, !dbg !406, !tbaa !6
  %eq135 = icmp eq i64 %b134, 44, !dbg !406
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !406
  %cond137 = trunc i64 %eq.i64136 to i1, !dbg !406
  br i1 %cond137, label %then138, label %else139, !dbg !406

then138:                                          ; preds = %merge133
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !407

else139:                                          ; preds = %merge133
  br label %merge140, !dbg !407

merge140:                                         ; preds = %else139
  %b141 = load i64, ptr %b, align 8, !dbg !407, !tbaa !6
  %eq142 = icmp eq i64 %b141, 45, !dbg !407
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !407
  %cond144 = trunc i64 %eq.i64143 to i1, !dbg !407
  br i1 %cond144, label %then145, label %else146, !dbg !407

then145:                                          ; preds = %merge140
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !408

else146:                                          ; preds = %merge140
  br label %merge147, !dbg !408

merge147:                                         ; preds = %else146
  %b148 = load i64, ptr %b, align 8, !dbg !408, !tbaa !6
  %eq149 = icmp eq i64 %b148, 46, !dbg !408
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !408
  %cond151 = trunc i64 %eq.i64150 to i1, !dbg !408
  br i1 %cond151, label %then152, label %else153, !dbg !408

then152:                                          ; preds = %merge147
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !409

else153:                                          ; preds = %merge147
  br label %merge154, !dbg !409

merge154:                                         ; preds = %else153
  %b155 = load i64, ptr %b, align 8, !dbg !409, !tbaa !6
  %eq156 = icmp eq i64 %b155, 47, !dbg !409
  %eq.i64157 = zext i1 %eq156 to i64, !dbg !409
  %cond158 = trunc i64 %eq.i64157 to i1, !dbg !409
  br i1 %cond158, label %then159, label %else160, !dbg !409

then159:                                          ; preds = %merge154
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !410

else160:                                          ; preds = %merge154
  br label %merge161, !dbg !410

merge161:                                         ; preds = %else160
  %b162 = load i64, ptr %b, align 8, !dbg !410, !tbaa !6
  %eq163 = icmp eq i64 %b162, 58, !dbg !410
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !410
  %cond165 = trunc i64 %eq.i64164 to i1, !dbg !410
  br i1 %cond165, label %then166, label %else167, !dbg !410

then166:                                          ; preds = %merge161
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !411

else167:                                          ; preds = %merge161
  br label %merge168, !dbg !411

merge168:                                         ; preds = %else167
  %b169 = load i64, ptr %b, align 8, !dbg !411, !tbaa !6
  %eq170 = icmp eq i64 %b169, 59, !dbg !411
  %eq.i64171 = zext i1 %eq170 to i64, !dbg !411
  %cond172 = trunc i64 %eq.i64171 to i1, !dbg !411
  br i1 %cond172, label %then173, label %else174, !dbg !411

then173:                                          ; preds = %merge168
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !412

else174:                                          ; preds = %merge168
  br label %merge175, !dbg !412

merge175:                                         ; preds = %else174
  %b176 = load i64, ptr %b, align 8, !dbg !412, !tbaa !6
  %eq177 = icmp eq i64 %b176, 60, !dbg !412
  %eq.i64178 = zext i1 %eq177 to i64, !dbg !412
  %cond179 = trunc i64 %eq.i64178 to i1, !dbg !412
  br i1 %cond179, label %then180, label %else181, !dbg !412

then180:                                          ; preds = %merge175
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !413

else181:                                          ; preds = %merge175
  br label %merge182, !dbg !413

merge182:                                         ; preds = %else181
  %b183 = load i64, ptr %b, align 8, !dbg !413, !tbaa !6
  %eq184 = icmp eq i64 %b183, 61, !dbg !413
  %eq.i64185 = zext i1 %eq184 to i64, !dbg !413
  %cond186 = trunc i64 %eq.i64185 to i1, !dbg !413
  br i1 %cond186, label %then187, label %else188, !dbg !413

then187:                                          ; preds = %merge182
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !414

else188:                                          ; preds = %merge182
  br label %merge189, !dbg !414

merge189:                                         ; preds = %else188
  %b190 = load i64, ptr %b, align 8, !dbg !414, !tbaa !6
  %eq191 = icmp eq i64 %b190, 62, !dbg !414
  %eq.i64192 = zext i1 %eq191 to i64, !dbg !414
  %cond193 = trunc i64 %eq.i64192 to i1, !dbg !414
  br i1 %cond193, label %then194, label %else195, !dbg !414

then194:                                          ; preds = %merge189
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !415

else195:                                          ; preds = %merge189
  br label %merge196, !dbg !415

merge196:                                         ; preds = %else195
  %b197 = load i64, ptr %b, align 8, !dbg !415, !tbaa !6
  %eq198 = icmp eq i64 %b197, 63, !dbg !415
  %eq.i64199 = zext i1 %eq198 to i64, !dbg !415
  %cond200 = trunc i64 %eq.i64199 to i1, !dbg !415
  br i1 %cond200, label %then201, label %else202, !dbg !415

then201:                                          ; preds = %merge196
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !416

else202:                                          ; preds = %merge196
  br label %merge203, !dbg !416

merge203:                                         ; preds = %else202
  %b204 = load i64, ptr %b, align 8, !dbg !416, !tbaa !6
  %eq205 = icmp eq i64 %b204, 64, !dbg !416
  %eq.i64206 = zext i1 %eq205 to i64, !dbg !416
  %cond207 = trunc i64 %eq.i64206 to i1, !dbg !416
  br i1 %cond207, label %then208, label %else209, !dbg !416

then208:                                          ; preds = %merge203
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !417

else209:                                          ; preds = %merge203
  br label %merge210, !dbg !417

merge210:                                         ; preds = %else209
  %b211 = load i64, ptr %b, align 8, !dbg !417, !tbaa !6
  %eq212 = icmp eq i64 %b211, 91, !dbg !417
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !417
  %cond214 = trunc i64 %eq.i64213 to i1, !dbg !417
  br i1 %cond214, label %then215, label %else216, !dbg !417

then215:                                          ; preds = %merge210
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !418

else216:                                          ; preds = %merge210
  br label %merge217, !dbg !418

merge217:                                         ; preds = %else216
  %b218 = load i64, ptr %b, align 8, !dbg !418, !tbaa !6
  %eq219 = icmp eq i64 %b218, 92, !dbg !418
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !418
  %cond221 = trunc i64 %eq.i64220 to i1, !dbg !418
  br i1 %cond221, label %then222, label %else223, !dbg !418

then222:                                          ; preds = %merge217
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !419

else223:                                          ; preds = %merge217
  br label %merge224, !dbg !419

merge224:                                         ; preds = %else223
  %b225 = load i64, ptr %b, align 8, !dbg !419, !tbaa !6
  %eq226 = icmp eq i64 %b225, 93, !dbg !419
  %eq.i64227 = zext i1 %eq226 to i64, !dbg !419
  %cond228 = trunc i64 %eq.i64227 to i1, !dbg !419
  br i1 %cond228, label %then229, label %else230, !dbg !419

then229:                                          ; preds = %merge224
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !420

else230:                                          ; preds = %merge224
  br label %merge231, !dbg !420

merge231:                                         ; preds = %else230
  %b232 = load i64, ptr %b, align 8, !dbg !420, !tbaa !6
  %eq233 = icmp eq i64 %b232, 94, !dbg !420
  %eq.i64234 = zext i1 %eq233 to i64, !dbg !420
  %cond235 = trunc i64 %eq.i64234 to i1, !dbg !420
  br i1 %cond235, label %then236, label %else237, !dbg !420

then236:                                          ; preds = %merge231
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !421

else237:                                          ; preds = %merge231
  br label %merge238, !dbg !421

merge238:                                         ; preds = %else237
  %b239 = load i64, ptr %b, align 8, !dbg !421, !tbaa !6
  %eq240 = icmp eq i64 %b239, 95, !dbg !421
  %eq.i64241 = zext i1 %eq240 to i64, !dbg !421
  %cond242 = trunc i64 %eq.i64241 to i1, !dbg !421
  br i1 %cond242, label %then243, label %else244, !dbg !421

then243:                                          ; preds = %merge238
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !422

else244:                                          ; preds = %merge238
  br label %merge245, !dbg !422

merge245:                                         ; preds = %else244
  %b246 = load i64, ptr %b, align 8, !dbg !422, !tbaa !6
  %eq247 = icmp eq i64 %b246, 96, !dbg !422
  %eq.i64248 = zext i1 %eq247 to i64, !dbg !422
  %cond249 = trunc i64 %eq.i64248 to i1, !dbg !422
  br i1 %cond249, label %then250, label %else251, !dbg !422

then250:                                          ; preds = %merge245
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !423

else251:                                          ; preds = %merge245
  br label %merge252, !dbg !423

merge252:                                         ; preds = %else251
  %b253 = load i64, ptr %b, align 8, !dbg !423, !tbaa !6
  %eq254 = icmp eq i64 %b253, 123, !dbg !423
  %eq.i64255 = zext i1 %eq254 to i64, !dbg !423
  %cond256 = trunc i64 %eq.i64255 to i1, !dbg !423
  br i1 %cond256, label %then257, label %else258, !dbg !423

then257:                                          ; preds = %merge252
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !424

else258:                                          ; preds = %merge252
  br label %merge259, !dbg !424

merge259:                                         ; preds = %else258
  %b260 = load i64, ptr %b, align 8, !dbg !424, !tbaa !6
  %eq261 = icmp eq i64 %b260, 124, !dbg !424
  %eq.i64262 = zext i1 %eq261 to i64, !dbg !424
  %cond263 = trunc i64 %eq.i64262 to i1, !dbg !424
  br i1 %cond263, label %then264, label %else265, !dbg !424

then264:                                          ; preds = %merge259
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !425

else265:                                          ; preds = %merge259
  br label %merge266, !dbg !425

merge266:                                         ; preds = %else265
  %b267 = load i64, ptr %b, align 8, !dbg !425, !tbaa !6
  %eq268 = icmp eq i64 %b267, 125, !dbg !425
  %eq.i64269 = zext i1 %eq268 to i64, !dbg !425
  %cond270 = trunc i64 %eq.i64269 to i1, !dbg !425
  br i1 %cond270, label %then271, label %else272, !dbg !425

then271:                                          ; preds = %merge266
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !426

else272:                                          ; preds = %merge266
  br label %merge273, !dbg !426

merge273:                                         ; preds = %else272
  %b274 = load i64, ptr %b, align 8, !dbg !426, !tbaa !6
  %eq275 = icmp eq i64 %b274, 126, !dbg !426
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !426
  %cond277 = trunc i64 %eq.i64276 to i1, !dbg !426
  br i1 %cond277, label %then278, label %else279, !dbg !426

then278:                                          ; preds = %merge273
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !427

else279:                                          ; preds = %merge273
  br label %merge280, !dbg !427

merge280:                                         ; preds = %else279
  %b281 = load i64, ptr %b, align 8, !dbg !427, !tbaa !6
  %eq282 = icmp eq i64 %b281, 9, !dbg !427
  %eq.i64283 = zext i1 %eq282 to i64, !dbg !427
  %cond284 = trunc i64 %eq.i64283 to i1, !dbg !427
  br i1 %cond284, label %then285, label %else286, !dbg !427

then285:                                          ; preds = %merge280
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !428

else286:                                          ; preds = %merge280
  br label %merge287, !dbg !428

merge287:                                         ; preds = %else286
  %b288 = load i64, ptr %b, align 8, !dbg !428, !tbaa !6
  %eq289 = icmp eq i64 %b288, 10, !dbg !428
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !428
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !428
  br i1 %cond291, label %then292, label %else293, !dbg !428

then292:                                          ; preds = %merge287
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !429

else293:                                          ; preds = %merge287
  br label %merge294, !dbg !429

merge294:                                         ; preds = %else293
  %b295 = load i64, ptr %b, align 8, !dbg !429, !tbaa !6
  %eq296 = icmp eq i64 %b295, 13, !dbg !429
  %eq.i64297 = zext i1 %eq296 to i64, !dbg !429
  %cond298 = trunc i64 %eq.i64297 to i1, !dbg !429
  br i1 %cond298, label %then299, label %else300, !dbg !429

then299:                                          ; preds = %merge294
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !430

else300:                                          ; preds = %merge294
  br label %merge301, !dbg !430

merge301:                                         ; preds = %else300
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !431
}

define i64 @net_url_encode(i64 %0) !dbg !432 {
entry:
  %s = alloca i64, align 8, !dbg !431
  store i64 %0, ptr %s, align 8, !dbg !431
  %result = alloca i64, align 8, !dbg !437
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !437, !tbaa !6
    #dbg_declare(ptr %result, !434, !DIExpression(), !438)
  %i = alloca i64, align 8, !dbg !439
  store i64 0, ptr %i, align 8, !dbg !439, !tbaa !6
    #dbg_declare(ptr %i, !435, !DIExpression(), !440)
  br label %while.cond, !dbg !441

while.cond:                                       ; preds = %merge14, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !441, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !441, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !441
  %lt = icmp slt i64 %i1, %call, !dbg !441
  %lt.i64 = zext i1 %lt to i64, !dbg !441
  %cond = trunc i64 %lt.i64 to i1, !dbg !441
  br i1 %cond, label %while.body, label %while.end, !dbg !441

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !442, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !442, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !442
  %c = alloca i64, align 8, !dbg !442
  store i64 %chr, ptr %c, align 8, !dbg !442
    #dbg_declare(ptr %c, !436, !DIExpression(), !443)
  %call5 = call i64 @net_is_unreserved(i64 %chr), !dbg !442
  %cond6 = trunc i64 %call5 to i1, !dbg !442
  br i1 %cond6, label %then, label %else, !dbg !442

while.end:                                        ; preds = %while.cond
  %result20 = load i64, ptr %result, align 8, !dbg !444, !tbaa !6
  ret i64 %result20, !dbg !444

then:                                             ; preds = %while.body
  %result7 = load i64, ptr %result, align 8, !dbg !445, !tbaa !6
  %call8 = call i64 @net_byte_to_char(i64 %chr), !dbg !445
  %call9 = call i64 @net_scat(i64 %result7, i64 %call8), !dbg !445
  store i64 %call9, ptr %result, align 8, !dbg !445, !tbaa !6
  br label %merge, !dbg !445

else:                                             ; preds = %while.body
  br label %merge, !dbg !445

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !445
  %call10 = call i64 @net_is_unreserved(i64 %chr), !dbg !445
  %eq = icmp eq i64 %call10, 0, !dbg !445
  %eq.i64 = zext i1 %eq to i64, !dbg !445
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !445
  br i1 %cond11, label %then12, label %else13, !dbg !445

then12:                                           ; preds = %merge
  %result15 = load i64, ptr %result, align 8, !dbg !446, !tbaa !6
  %call16 = call i64 @net_byte_to_hex(i64 %chr), !dbg !446
  %call17 = call i64 @net_scat(i64 %result15, i64 %call16), !dbg !446
  store i64 %call17, ptr %result, align 8, !dbg !446, !tbaa !6
  br label %merge14, !dbg !446

else13:                                           ; preds = %merge
  br label %merge14, !dbg !446

merge14:                                          ; preds = %else13, %then12
  %ifval18 = phi i64 [ %call17, %then12 ], [ 0, %else13 ], !dbg !446
  %i19 = load i64, ptr %i, align 8, !dbg !447, !tbaa !6
  %add = add i64 %i19, 1, !dbg !447
  store i64 %add, ptr %i, align 8, !dbg !447, !tbaa !6
  br label %while.cond, !dbg !447
}

define i64 @net_url_decode(i64 %0) !dbg !448 {
entry:
  %s = alloca i64, align 8, !dbg !444
  store i64 %0, ptr %s, align 8, !dbg !444
  %result = alloca i64, align 8, !dbg !456
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !456, !tbaa !6
    #dbg_declare(ptr %result, !450, !DIExpression(), !457)
  %i = alloca i64, align 8, !dbg !458
  store i64 0, ptr %i, align 8, !dbg !458, !tbaa !6
    #dbg_declare(ptr %i, !451, !DIExpression(), !459)
  br label %while.cond, !dbg !460

while.cond:                                       ; preds = %merge84, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !460, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !460, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !460
  %lt = icmp slt i64 %i1, %call, !dbg !460
  %lt.i64 = zext i1 %lt to i64, !dbg !460
  %cond = trunc i64 %lt.i64 to i1, !dbg !460
  br i1 %cond, label %while.body, label %while.end, !dbg !460

while.body:                                       ; preds = %while.cond
  %handled = alloca i64, align 8, !dbg !461
  store i64 0, ptr %handled, align 8, !dbg !461, !tbaa !6
    #dbg_declare(ptr %handled, !452, !DIExpression(), !462)
  %s3 = load i64, ptr %s, align 8, !dbg !461, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !461, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !461
  %eq = icmp eq i64 %chr, 37, !dbg !461
  %eq.i64 = zext i1 %eq to i64, !dbg !461
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !461
  br i1 %cond5, label %then, label %else, !dbg !461

while.end:                                        ; preds = %while.cond
  %result94 = load i64, ptr %result, align 8, !dbg !463, !tbaa !6
  ret i64 %result94, !dbg !463

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !461, !tbaa !6
  %add = add i64 %i6, 2, !dbg !461
  %s7 = load i64, ptr %s, align 8, !dbg !461, !tbaa !6
  %call8 = call i64 @len(i64 %s7), !dbg !461
  %lt9 = icmp slt i64 %add, %call8, !dbg !461
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !461
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !461
  br i1 %cond11, label %then12, label %else13, !dbg !461

else:                                             ; preds = %while.body
  br label %merge, !dbg !464

merge:                                            ; preds = %else, %merge49
  %ifval55 = phi i64 [ %ifval54, %merge49 ], [ 0, %else ], !dbg !464
  %handled56 = load i64, ptr %handled, align 8, !dbg !464, !tbaa !6
  %eq57 = icmp eq i64 %handled56, 0, !dbg !464
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !464
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !464
  br i1 %cond59, label %then60, label %else61, !dbg !464

then12:                                           ; preds = %then
  %s15 = load i64, ptr %s, align 8, !dbg !465, !tbaa !6
  %i16 = load i64, ptr %i, align 8, !dbg !465, !tbaa !6
  %add17 = add i64 %i16, 1, !dbg !465
  %chr18 = call i64 @byte_at(i64 %s15, i64 %add17), !dbg !465
  %call19 = call i64 @net_hex_value(i64 %chr18), !dbg !465
  %hi = alloca i64, align 8, !dbg !465
  store i64 %call19, ptr %hi, align 8, !dbg !465
    #dbg_declare(ptr %hi, !453, !DIExpression(), !466)
  %s20 = load i64, ptr %s, align 8, !dbg !467, !tbaa !6
  %i21 = load i64, ptr %i, align 8, !dbg !467, !tbaa !6
  %add22 = add i64 %i21, 2, !dbg !467
  %chr23 = call i64 @byte_at(i64 %s20, i64 %add22), !dbg !467
  %call24 = call i64 @net_hex_value(i64 %chr23), !dbg !467
  %lo = alloca i64, align 8, !dbg !467
  store i64 %call24, ptr %lo, align 8, !dbg !467
    #dbg_declare(ptr %lo, !454, !DIExpression(), !468)
  %ge = icmp sge i64 %call19, 0, !dbg !467
  %ge.i64 = zext i1 %ge to i64, !dbg !467
  %cond25 = trunc i64 %ge.i64 to i1, !dbg !467
  br i1 %cond25, label %then26, label %else27, !dbg !467

else13:                                           ; preds = %then
  br label %merge14, !dbg !469

merge14:                                          ; preds = %else13, %merge28
  %ifval42 = phi i64 [ %ifval41, %merge28 ], [ 0, %else13 ], !dbg !469
  %handled43 = load i64, ptr %handled, align 8, !dbg !469, !tbaa !6
  %eq44 = icmp eq i64 %handled43, 0, !dbg !469
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !469
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !469
  br i1 %cond46, label %then47, label %else48, !dbg !469

then26:                                           ; preds = %then12
  %ge29 = icmp sge i64 %call24, 0, !dbg !467
  %ge.i6430 = zext i1 %ge29 to i64, !dbg !467
  %cond31 = trunc i64 %ge.i6430 to i1, !dbg !467
  br i1 %cond31, label %then32, label %else33, !dbg !467

else27:                                           ; preds = %then12
  br label %merge28, !dbg !469

merge28:                                          ; preds = %else27, %merge34
  %ifval41 = phi i64 [ %ifval, %merge34 ], [ 0, %else27 ], !dbg !469
  br label %merge14, !dbg !469

then32:                                           ; preds = %then26
  %mul = mul i64 %call19, 16, !dbg !470
  %add35 = add i64 %mul, %call24, !dbg !470
  %val = alloca i64, align 8, !dbg !470
  store i64 %add35, ptr %val, align 8, !dbg !470
    #dbg_declare(ptr %val, !455, !DIExpression(), !471)
  %result36 = load i64, ptr %result, align 8, !dbg !472, !tbaa !6
  %call37 = call i64 @net_byte_to_char(i64 %add35), !dbg !472
  %call38 = call i64 @net_scat(i64 %result36, i64 %call37), !dbg !472
  store i64 %call38, ptr %result, align 8, !dbg !472, !tbaa !6
  %i39 = load i64, ptr %i, align 8, !dbg !473, !tbaa !6
  %add40 = add i64 %i39, 3, !dbg !473
  store i64 %add40, ptr %i, align 8, !dbg !473, !tbaa !6
  store i64 1, ptr %handled, align 8, !dbg !469, !tbaa !6
  br label %merge34, !dbg !469

else33:                                           ; preds = %then26
  br label %merge34, !dbg !469

merge34:                                          ; preds = %else33, %then32
  %ifval = phi i64 [ 1, %then32 ], [ 0, %else33 ], !dbg !469
  br label %merge28, !dbg !469

then47:                                           ; preds = %merge14
  %result50 = load i64, ptr %result, align 8, !dbg !474, !tbaa !6
  %call51 = call i64 @net_scat(i64 %result50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !474
  store i64 %call51, ptr %result, align 8, !dbg !474, !tbaa !6
  %i52 = load i64, ptr %i, align 8, !dbg !475, !tbaa !6
  %add53 = add i64 %i52, 1, !dbg !475
  store i64 %add53, ptr %i, align 8, !dbg !475, !tbaa !6
  store i64 1, ptr %handled, align 8, !dbg !464, !tbaa !6
  br label %merge49, !dbg !464

else48:                                           ; preds = %merge14
  br label %merge49, !dbg !464

merge49:                                          ; preds = %else48, %then47
  %ifval54 = phi i64 [ 1, %then47 ], [ 0, %else48 ], !dbg !464
  br label %merge, !dbg !464

then60:                                           ; preds = %merge
  %s63 = load i64, ptr %s, align 8, !dbg !464, !tbaa !6
  %i64 = load i64, ptr %i, align 8, !dbg !464, !tbaa !6
  %chr65 = call i64 @byte_at(i64 %s63, i64 %i64), !dbg !464
  %eq66 = icmp eq i64 %chr65, 43, !dbg !464
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !464
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !464
  br i1 %cond68, label %then69, label %else70, !dbg !464

else61:                                           ; preds = %merge
  br label %merge62, !dbg !476

merge62:                                          ; preds = %else61, %merge71
  %ifval77 = phi i64 [ %ifval76, %merge71 ], [ 0, %else61 ], !dbg !476
  %handled78 = load i64, ptr %handled, align 8, !dbg !476, !tbaa !6
  %eq79 = icmp eq i64 %handled78, 0, !dbg !476
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !476
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !476
  br i1 %cond81, label %then82, label %else83, !dbg !476

then69:                                           ; preds = %then60
  %result72 = load i64, ptr %result, align 8, !dbg !477, !tbaa !6
  %call73 = call i64 @net_scat(i64 %result72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !477
  store i64 %call73, ptr %result, align 8, !dbg !477, !tbaa !6
  %i74 = load i64, ptr %i, align 8, !dbg !478, !tbaa !6
  %add75 = add i64 %i74, 1, !dbg !478
  store i64 %add75, ptr %i, align 8, !dbg !478, !tbaa !6
  store i64 1, ptr %handled, align 8, !dbg !476, !tbaa !6
  br label %merge71, !dbg !476

else70:                                           ; preds = %then60
  br label %merge71, !dbg !476

merge71:                                          ; preds = %else70, %then69
  %ifval76 = phi i64 [ 1, %then69 ], [ 0, %else70 ], !dbg !476
  br label %merge62, !dbg !476

then82:                                           ; preds = %merge62
  %result85 = load i64, ptr %result, align 8, !dbg !479, !tbaa !6
  %s86 = load i64, ptr %s, align 8, !dbg !479, !tbaa !6
  %i87 = load i64, ptr %i, align 8, !dbg !479, !tbaa !6
  %chr88 = call i64 @byte_at(i64 %s86, i64 %i87), !dbg !479
  %call89 = call i64 @net_byte_to_char(i64 %chr88), !dbg !479
  %call90 = call i64 @net_scat(i64 %result85, i64 %call89), !dbg !479
  store i64 %call90, ptr %result, align 8, !dbg !479, !tbaa !6
  %i91 = load i64, ptr %i, align 8, !dbg !480, !tbaa !6
  %add92 = add i64 %i91, 1, !dbg !480
  store i64 %add92, ptr %i, align 8, !dbg !480, !tbaa !6
  br label %merge84, !dbg !480

else83:                                           ; preds = %merge62
  br label %merge84, !dbg !480

merge84:                                          ; preds = %else83, %then82
  %ifval93 = phi i64 [ %add92, %then82 ], [ 0, %else83 ], !dbg !480
  br label %while.cond, !dbg !480
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/net.vl", directory: ".")
!2 = distinct !DISubprogram(name: "net_scat", linkageName: "net_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 9, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "net_i64_to_str", linkageName: "net_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16, !17, !18}
!12 = !DILocalVariable(name: "n", scope: !10, file: !1, line: 16, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "digits", scope: !10, file: !1, line: 18, type: !13)
!15 = !DILocalVariable(name: "buf", scope: !10, file: !1, line: 19, type: !13)
!16 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 20, type: !13)
!17 = !DILocalVariable(name: "d", scope: !10, file: !1, line: 22, type: !13)
!18 = !DILocalVariable(name: "ch", scope: !10, file: !1, line: 23, type: !13)
!19 = !DILocation(line: 15, column: 19, scope: !10)
!20 = !DILocation(line: 16, column: 5, scope: !10)
!21 = !DILocation(line: 16, scope: !10)
!22 = !DILocation(line: 17, column: 18, scope: !10)
!23 = !DILocation(line: 18, column: 5, scope: !10)
!24 = !DILocation(line: 18, scope: !10)
!25 = !DILocation(line: 19, column: 5, scope: !10)
!26 = !DILocation(line: 19, scope: !10)
!27 = !DILocation(line: 20, column: 5, scope: !10)
!28 = !DILocation(line: 20, scope: !10)
!29 = !DILocation(line: 21, column: 5, scope: !10)
!30 = !DILocation(line: 22, column: 9, scope: !10)
!31 = !DILocation(line: 22, scope: !10)
!32 = !DILocation(line: 23, column: 9, scope: !10)
!33 = !DILocation(line: 23, scope: !10)
!34 = !DILocation(line: 24, column: 13, scope: !10)
!35 = !DILocation(line: 25, column: 11, scope: !10)
!36 = !DILocation(line: 26, column: 11, scope: !10)
!37 = !DILocation(line: 28, column: 22, scope: !10)
!38 = !DILocation(line: 29, column: 5, scope: !10)
!39 = distinct !DISubprogram(name: "net_is_digit", linkageName: "net_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 34, column: 22, scope: !39)
!41 = !DILocation(line: 36, column: 5, scope: !39)
!42 = distinct !DISubprogram(name: "net_parse_int", linkageName: "net_parse_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46}
!44 = !DILocalVariable(name: "result", scope: !42, file: !1, line: 41, type: !13)
!45 = !DILocalVariable(name: "i", scope: !42, file: !1, line: 42, type: !13)
!46 = !DILocalVariable(name: "c", scope: !42, file: !1, line: 44, type: !13)
!47 = !DILocation(line: 40, column: 23, scope: !42)
!48 = !DILocation(line: 41, column: 5, scope: !42)
!49 = !DILocation(line: 41, scope: !42)
!50 = !DILocation(line: 42, column: 5, scope: !42)
!51 = !DILocation(line: 42, scope: !42)
!52 = !DILocation(line: 43, column: 5, scope: !42)
!53 = !DILocation(line: 44, column: 9, scope: !42)
!54 = !DILocation(line: 44, scope: !42)
!55 = !DILocation(line: 49, column: 5, scope: !42)
!56 = !DILocation(line: 45, column: 39, scope: !42)
!57 = !DILocation(line: 46, column: 16, scope: !42)
!58 = !DILocation(line: 47, column: 11, scope: !42)
!59 = distinct !DISubprogram(name: "net_find_byte", linkageName: "net_find_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "i", scope: !59, file: !1, line: 53, type: !13)
!62 = !DILocation(line: 53, column: 5, scope: !59)
!63 = !DILocation(line: 53, scope: !59)
!64 = !DILocation(line: 54, column: 5, scope: !59)
!65 = !DILocation(line: 58, column: 5, scope: !59)
!66 = !DILocation(line: 55, column: 24, scope: !59)
!67 = !DILocation(line: 56, column: 11, scope: !59)
!68 = distinct !DISubprogram(name: "net_find_byte_from", linkageName: "net_find_byte_from", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70}
!70 = !DILocalVariable(name: "i", scope: !68, file: !1, line: 62, type: !13)
!71 = !DILocation(line: 62, column: 5, scope: !68)
!72 = !DILocation(line: 62, scope: !68)
!73 = !DILocation(line: 63, column: 5, scope: !68)
!74 = !DILocation(line: 67, column: 5, scope: !68)
!75 = !DILocation(line: 64, column: 24, scope: !68)
!76 = !DILocation(line: 65, column: 11, scope: !68)
!77 = distinct !DISubprogram(name: "net_parse_octet", linkageName: "net_parse_octet", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80}
!79 = !DILocalVariable(name: "part", scope: !77, file: !1, line: 76, type: !13)
!80 = !DILocalVariable(name: "val", scope: !77, file: !1, line: 77, type: !13)
!81 = !DILocation(line: 74, column: 27, scope: !77)
!82 = !DILocation(line: 75, column: 30, scope: !77)
!83 = !DILocation(line: 76, column: 5, scope: !77)
!84 = !DILocation(line: 76, scope: !77)
!85 = !DILocation(line: 77, column: 5, scope: !77)
!86 = !DILocation(line: 77, scope: !77)
!87 = !DILocation(line: 78, column: 18, scope: !77)
!88 = !DILocation(line: 79, column: 20, scope: !77)
!89 = !DILocation(line: 82, column: 32, scope: !77)
!90 = !DILocation(line: 84, column: 5, scope: !77)
!91 = distinct !DISubprogram(name: "net_validate_ipv4", linkageName: "net_validate_ipv4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96, !97, !98}
!93 = !DILocalVariable(name: "start", scope: !91, file: !1, line: 91, type: !13)
!94 = !DILocalVariable(name: "octet_count", scope: !91, file: !1, line: 92, type: !13)
!95 = !DILocalVariable(name: "i", scope: !91, file: !1, line: 93, type: !13)
!96 = !DILocalVariable(name: "is_dot", scope: !91, file: !1, line: 95, type: !13)
!97 = !DILocalVariable(name: "val", scope: !91, file: !1, line: 100, type: !13)
!98 = !DILocalVariable(name: "val", scope: !91, file: !1, line: 106, type: !13)
!99 = !DILocation(line: 89, column: 25, scope: !91)
!100 = !DILocation(line: 90, column: 26, scope: !91)
!101 = !DILocation(line: 91, column: 5, scope: !91)
!102 = !DILocation(line: 91, scope: !91)
!103 = !DILocation(line: 92, column: 5, scope: !91)
!104 = !DILocation(line: 92, scope: !91)
!105 = !DILocation(line: 93, column: 5, scope: !91)
!106 = !DILocation(line: 93, scope: !91)
!107 = !DILocation(line: 94, column: 5, scope: !91)
!108 = !DILocation(line: 95, column: 9, scope: !91)
!109 = !DILocation(line: 95, scope: !91)
!110 = !DILocation(line: 110, column: 11, scope: !91)
!111 = !DILocation(line: 97, column: 39, scope: !91)
!112 = !DILocation(line: 100, column: 13, scope: !91)
!113 = !DILocation(line: 100, scope: !91)
!114 = !DILocation(line: 103, column: 19, scope: !91)
!115 = !DILocation(line: 101, column: 26, scope: !91)
!116 = !DILocation(line: 102, column: 25, scope: !91)
!117 = !DILocation(line: 106, column: 13, scope: !91)
!118 = !DILocation(line: 106, scope: !91)
!119 = !DILocation(line: 108, column: 25, scope: !91)
!120 = !DILocation(line: 107, column: 26, scope: !91)
!121 = !DILocation(line: 112, column: 27, scope: !91)
!122 = !DILocation(line: 113, column: 5, scope: !91)
!123 = distinct !DISubprogram(name: "net_ipv4_to_u32", linkageName: "net_ipv4_to_u32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127, !128, !129}
!125 = !DILocalVariable(name: "result", scope: !123, file: !1, line: 120, type: !13)
!126 = !DILocalVariable(name: "start", scope: !123, file: !1, line: 121, type: !13)
!127 = !DILocalVariable(name: "i", scope: !123, file: !1, line: 122, type: !13)
!128 = !DILocalVariable(name: "is_sep", scope: !123, file: !1, line: 124, type: !13)
!129 = !DILocalVariable(name: "octet", scope: !123, file: !1, line: 130, type: !13)
!130 = !DILocation(line: 119, column: 43, scope: !123)
!131 = !DILocation(line: 120, column: 5, scope: !123)
!132 = !DILocation(line: 120, scope: !123)
!133 = !DILocation(line: 121, column: 5, scope: !123)
!134 = !DILocation(line: 121, scope: !123)
!135 = !DILocation(line: 122, column: 5, scope: !123)
!136 = !DILocation(line: 122, scope: !123)
!137 = !DILocation(line: 123, column: 5, scope: !123)
!138 = !DILocation(line: 124, column: 9, scope: !123)
!139 = !DILocation(line: 124, scope: !123)
!140 = !DILocation(line: 136, column: 5, scope: !123)
!141 = !DILocation(line: 126, column: 39, scope: !123)
!142 = !DILocation(line: 128, column: 37, scope: !123)
!143 = !DILocation(line: 130, column: 13, scope: !123)
!144 = !DILocation(line: 130, scope: !123)
!145 = !DILocation(line: 131, column: 20, scope: !123)
!146 = !DILocation(line: 132, column: 19, scope: !123)
!147 = !DILocation(line: 134, column: 11, scope: !123)
!148 = distinct !DISubprogram(name: "net_is_valid_ipv4", linkageName: "net_is_valid_ipv4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 141, column: 34, scope: !148)
!150 = !DILocation(line: 142, column: 5, scope: !148)
!151 = distinct !DISubprogram(name: "net_u32_to_ipv4", linkageName: "net_u32_to_ipv4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154, !155, !156, !157}
!153 = !DILocalVariable(name: "b0", scope: !151, file: !1, line: 146, type: !13)
!154 = !DILocalVariable(name: "b1", scope: !151, file: !1, line: 147, type: !13)
!155 = !DILocalVariable(name: "b2", scope: !151, file: !1, line: 148, type: !13)
!156 = !DILocalVariable(name: "b3", scope: !151, file: !1, line: 149, type: !13)
!157 = !DILocalVariable(name: "s", scope: !151, file: !1, line: 150, type: !13)
!158 = !DILocation(line: 146, column: 5, scope: !151)
!159 = !DILocation(line: 146, scope: !151)
!160 = !DILocation(line: 147, column: 5, scope: !151)
!161 = !DILocation(line: 147, scope: !151)
!162 = !DILocation(line: 148, column: 5, scope: !151)
!163 = !DILocation(line: 148, scope: !151)
!164 = !DILocation(line: 149, column: 5, scope: !151)
!165 = !DILocation(line: 149, scope: !151)
!166 = !DILocation(line: 150, column: 5, scope: !151)
!167 = !DILocation(line: 150, scope: !151)
!168 = !DILocation(line: 151, column: 7, scope: !151)
!169 = !DILocation(line: 152, column: 7, scope: !151)
!170 = !DILocation(line: 153, column: 7, scope: !151)
!171 = !DILocation(line: 154, column: 7, scope: !151)
!172 = !DILocation(line: 155, column: 7, scope: !151)
!173 = !DILocation(line: 156, column: 7, scope: !151)
!174 = !DILocation(line: 157, column: 5, scope: !151)
!175 = distinct !DISubprogram(name: "net_inaddr_any", linkageName: "net_inaddr_any", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = !DILocation(line: 161, column: 31, scope: !175)
!177 = distinct !DISubprogram(name: "net_inaddr_loopback", linkageName: "net_inaddr_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!178 = !DILocation(line: 164, column: 36, scope: !177)
!179 = distinct !DISubprogram(name: "net_find_scheme_end", linkageName: "net_find_scheme_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181, !182}
!181 = !DILocalVariable(name: "i", scope: !179, file: !1, line: 170, type: !13)
!182 = !DILocalVariable(name: "limit", scope: !179, file: !1, line: 171, type: !13)
!183 = !DILocation(line: 169, column: 24, scope: !179)
!184 = !DILocation(line: 170, column: 5, scope: !179)
!185 = !DILocation(line: 170, scope: !179)
!186 = !DILocation(line: 171, column: 5, scope: !179)
!187 = !DILocation(line: 171, scope: !179)
!188 = !DILocation(line: 172, column: 5, scope: !179)
!189 = !DILocation(line: 182, column: 5, scope: !179)
!190 = !DILocation(line: 176, column: 21, scope: !179)
!191 = !DILocation(line: 180, column: 11, scope: !179)
!192 = distinct !DISubprogram(name: "net_url_scheme", linkageName: "net_url_scheme", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194}
!194 = !DILocalVariable(name: "pos", scope: !192, file: !1, line: 186, type: !13)
!195 = !DILocation(line: 186, column: 5, scope: !192)
!196 = !DILocation(line: 186, scope: !192)
!197 = !DILocation(line: 187, column: 18, scope: !192)
!198 = !DILocation(line: 188, column: 5, scope: !192)
!199 = distinct !DISubprogram(name: "net_url_host", linkageName: "net_url_host", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201, !202, !203, !204, !205}
!201 = !DILocalVariable(name: "start", scope: !199, file: !1, line: 192, type: !13)
!202 = !DILocalVariable(name: "scheme_end", scope: !199, file: !1, line: 193, type: !13)
!203 = !DILocalVariable(name: "end_pos", scope: !199, file: !1, line: 195, type: !13)
!204 = !DILocalVariable(name: "i", scope: !199, file: !1, line: 196, type: !13)
!205 = !DILocalVariable(name: "found", scope: !199, file: !1, line: 197, type: !13)
!206 = !DILocation(line: 192, column: 5, scope: !199)
!207 = !DILocation(line: 192, scope: !199)
!208 = !DILocation(line: 193, column: 5, scope: !199)
!209 = !DILocation(line: 193, scope: !199)
!210 = !DILocation(line: 194, column: 32, scope: !199)
!211 = !DILocation(line: 195, column: 5, scope: !199)
!212 = !DILocation(line: 195, scope: !199)
!213 = !DILocation(line: 196, column: 5, scope: !199)
!214 = !DILocation(line: 196, scope: !199)
!215 = !DILocation(line: 197, column: 5, scope: !199)
!216 = !DILocation(line: 197, scope: !199)
!217 = !DILocation(line: 198, column: 5, scope: !199)
!218 = !DILocation(line: 217, column: 5, scope: !199)
!219 = !DILocation(line: 212, column: 23, scope: !199)
!220 = !DILocation(line: 215, column: 11, scope: !199)
!221 = !DILocation(line: 201, column: 25, scope: !199)
!222 = !DILocation(line: 202, column: 23, scope: !199)
!223 = !DILocation(line: 207, column: 27, scope: !199)
!224 = !DILocation(line: 206, column: 29, scope: !199)
!225 = !DILocation(line: 211, column: 25, scope: !199)
!226 = distinct !DISubprogram(name: "net_url_port", linkageName: "net_url_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228, !229, !230, !231, !232, !233, !234, !235, !236, !237, !238, !239}
!228 = !DILocalVariable(name: "start", scope: !226, file: !1, line: 221, type: !13)
!229 = !DILocalVariable(name: "scheme_end", scope: !226, file: !1, line: 222, type: !13)
!230 = !DILocalVariable(name: "colon_pos", scope: !226, file: !1, line: 225, type: !13)
!231 = !DILocalVariable(name: "host_end", scope: !226, file: !1, line: 226, type: !13)
!232 = !DILocalVariable(name: "i", scope: !226, file: !1, line: 227, type: !13)
!233 = !DILocalVariable(name: "scheme", scope: !226, file: !1, line: 239, type: !13)
!234 = !DILocalVariable(name: "scheme", scope: !226, file: !1, line: 243, type: !13)
!235 = !DILocalVariable(name: "port", scope: !226, file: !1, line: 247, type: !13)
!236 = !DILocalVariable(name: "digit_count", scope: !226, file: !1, line: 248, type: !13)
!237 = !DILocalVariable(name: "j", scope: !226, file: !1, line: 249, type: !13)
!238 = !DILocalVariable(name: "ch", scope: !226, file: !1, line: 251, type: !13)
!239 = !DILocalVariable(name: "scheme", scope: !226, file: !1, line: 261, type: !13)
!240 = !DILocation(line: 221, column: 5, scope: !226)
!241 = !DILocation(line: 221, scope: !226)
!242 = !DILocation(line: 222, column: 5, scope: !226)
!243 = !DILocation(line: 222, scope: !226)
!244 = !DILocation(line: 223, column: 32, scope: !226)
!245 = !DILocation(line: 225, column: 5, scope: !226)
!246 = !DILocation(line: 225, scope: !226)
!247 = !DILocation(line: 226, column: 5, scope: !226)
!248 = !DILocation(line: 226, scope: !226)
!249 = !DILocation(line: 227, column: 5, scope: !226)
!250 = !DILocation(line: 227, scope: !226)
!251 = !DILocation(line: 228, column: 5, scope: !226)
!252 = !DILocation(line: 236, column: 11, scope: !226)
!253 = !DILocation(line: 230, column: 42, scope: !226)
!254 = !DILocation(line: 233, column: 22, scope: !226)
!255 = !DILocation(line: 234, column: 15, scope: !226)
!256 = !DILocation(line: 239, column: 9, scope: !226)
!257 = !DILocation(line: 239, scope: !226)
!258 = !DILocation(line: 240, column: 9, scope: !226)
!259 = !DILocation(line: 243, column: 9, scope: !226)
!260 = !DILocation(line: 243, scope: !226)
!261 = !DILocation(line: 244, column: 9, scope: !226)
!262 = !DILocation(line: 247, column: 5, scope: !226)
!263 = !DILocation(line: 247, scope: !226)
!264 = !DILocation(line: 248, column: 5, scope: !226)
!265 = !DILocation(line: 248, scope: !226)
!266 = !DILocation(line: 249, column: 5, scope: !226)
!267 = !DILocation(line: 249, scope: !226)
!268 = !DILocation(line: 250, column: 5, scope: !226)
!269 = !DILocation(line: 251, column: 9, scope: !226)
!270 = !DILocation(line: 251, scope: !226)
!271 = !DILocation(line: 258, column: 11, scope: !226)
!272 = !DILocation(line: 255, column: 29, scope: !226)
!273 = !DILocation(line: 254, column: 22, scope: !226)
!274 = !DILocation(line: 261, column: 9, scope: !226)
!275 = !DILocation(line: 261, scope: !226)
!276 = !DILocation(line: 262, column: 9, scope: !226)
!277 = !DILocation(line: 264, column: 5, scope: !226)
!278 = distinct !DISubprogram(name: "net_default_port", linkageName: "net_default_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!279 = !DILocation(line: 289, column: 5, scope: !280)
!280 = distinct !DISubprogram(name: "net_parse_host_port", linkageName: "net_parse_host_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !281)
!281 = !{!282, !283}
!282 = !DILocalVariable(name: "colon", scope: !280, file: !1, line: 286, type: !13)
!283 = !DILocalVariable(name: "port_str", scope: !280, file: !1, line: 288, type: !13)
!284 = !DILocation(line: 293, column: 27, scope: !278)
!285 = !DILocation(line: 294, column: 28, scope: !278)
!286 = !DILocation(line: 295, column: 26, scope: !278)
!287 = !DILocation(line: 296, column: 26, scope: !278)
!288 = !DILocation(line: 297, column: 25, scope: !278)
!289 = !DILocation(line: 298, column: 26, scope: !278)
!290 = !DILocation(line: 299, column: 5, scope: !278)
!291 = distinct !DISubprogram(name: "net_url_path", linkageName: "net_url_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !292)
!292 = !{!293, !294, !295, !296, !297}
!293 = !DILocalVariable(name: "start", scope: !291, file: !1, line: 268, type: !13)
!294 = !DILocalVariable(name: "scheme_end", scope: !291, file: !1, line: 269, type: !13)
!295 = !DILocalVariable(name: "slash", scope: !291, file: !1, line: 271, type: !13)
!296 = !DILocalVariable(name: "end_pos", scope: !291, file: !1, line: 273, type: !13)
!297 = !DILocalVariable(name: "qmark", scope: !291, file: !1, line: 274, type: !13)
!298 = !DILocation(line: 268, column: 5, scope: !291)
!299 = !DILocation(line: 268, scope: !291)
!300 = !DILocation(line: 269, column: 5, scope: !291)
!301 = !DILocation(line: 269, scope: !291)
!302 = !DILocation(line: 270, column: 32, scope: !291)
!303 = !DILocation(line: 271, column: 5, scope: !291)
!304 = !DILocation(line: 271, scope: !291)
!305 = !DILocation(line: 272, column: 20, scope: !291)
!306 = !DILocation(line: 273, column: 5, scope: !291)
!307 = !DILocation(line: 273, scope: !291)
!308 = !DILocation(line: 274, column: 5, scope: !291)
!309 = !DILocation(line: 274, scope: !291)
!310 = !DILocation(line: 275, column: 29, scope: !291)
!311 = !DILocation(line: 276, column: 5, scope: !291)
!312 = distinct !DISubprogram(name: "net_parse_host_port_host", linkageName: "net_parse_host_port_host", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !313)
!313 = !{!314}
!314 = !DILocalVariable(name: "colon", scope: !312, file: !1, line: 280, type: !13)
!315 = !DILocation(line: 280, column: 5, scope: !312)
!316 = !DILocation(line: 280, scope: !312)
!317 = !DILocation(line: 281, column: 20, scope: !312)
!318 = !DILocation(line: 282, column: 5, scope: !312)
!319 = !DILocation(line: 286, column: 5, scope: !280)
!320 = !DILocation(line: 286, scope: !280)
!321 = !DILocation(line: 287, column: 20, scope: !280)
!322 = !DILocation(line: 288, column: 5, scope: !280)
!323 = !DILocation(line: 288, scope: !280)
!324 = distinct !DISubprogram(name: "net_is_loopback", linkageName: "net_is_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !325)
!325 = !{!326, !327}
!326 = !DILocalVariable(name: "dot", scope: !324, file: !1, line: 306, type: !13)
!327 = !DILocalVariable(name: "first", scope: !324, file: !1, line: 308, type: !13)
!328 = !DILocation(line: 305, column: 43, scope: !324)
!329 = !DILocation(line: 306, column: 5, scope: !324)
!330 = !DILocation(line: 306, scope: !324)
!331 = !DILocation(line: 307, column: 18, scope: !324)
!332 = !DILocation(line: 308, column: 5, scope: !324)
!333 = !DILocation(line: 308, scope: !324)
!334 = !DILocation(line: 309, column: 23, scope: !324)
!335 = !DILocation(line: 310, column: 5, scope: !324)
!336 = distinct !DISubprogram(name: "net_is_private", linkageName: "net_is_private", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !337)
!337 = !{!338}
!338 = !DILocalVariable(name: "ip", scope: !336, file: !1, line: 315, type: !13)
!339 = !DILocation(line: 314, column: 43, scope: !336)
!340 = !DILocation(line: 315, column: 5, scope: !336)
!341 = !DILocation(line: 315, scope: !336)
!342 = !DILocation(line: 318, column: 30, scope: !336)
!343 = !DILocation(line: 322, column: 31, scope: !336)
!344 = !DILocation(line: 326, column: 31, scope: !336)
!345 = !DILocation(line: 328, column: 5, scope: !336)
!346 = distinct !DISubprogram(name: "net_is_valid_port", linkageName: "net_is_valid_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!347 = !DILocation(line: 332, column: 19, scope: !346)
!348 = !DILocation(line: 333, column: 23, scope: !346)
!349 = !DILocation(line: 334, column: 5, scope: !346)
!350 = distinct !DISubprogram(name: "net_is_unreserved", linkageName: "net_is_unreserved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!351 = !DILocation(line: 341, column: 22, scope: !350)
!352 = !DILocation(line: 344, column: 23, scope: !350)
!353 = !DILocation(line: 347, column: 22, scope: !350)
!354 = !DILocation(line: 349, column: 18, scope: !350)
!355 = !DILocation(line: 350, column: 18, scope: !350)
!356 = !DILocation(line: 351, column: 18, scope: !350)
!357 = !DILocation(line: 352, column: 19, scope: !350)
!358 = !DILocation(line: 353, column: 5, scope: !350)
!359 = distinct !DISubprogram(name: "net_byte_to_hex", linkageName: "net_byte_to_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !360)
!360 = !{!361, !362, !363, !364}
!361 = !DILocalVariable(name: "hex", scope: !359, file: !1, line: 357, type: !13)
!362 = !DILocalVariable(name: "hi", scope: !359, file: !1, line: 358, type: !13)
!363 = !DILocalVariable(name: "lo", scope: !359, file: !1, line: 359, type: !13)
!364 = !DILocalVariable(name: "r", scope: !359, file: !1, line: 360, type: !13)
!365 = !DILocation(line: 357, column: 5, scope: !359)
!366 = !DILocation(line: 357, scope: !359)
!367 = !DILocation(line: 358, column: 5, scope: !359)
!368 = !DILocation(line: 358, scope: !359)
!369 = !DILocation(line: 359, column: 5, scope: !359)
!370 = !DILocation(line: 359, scope: !359)
!371 = !DILocation(line: 360, column: 5, scope: !359)
!372 = !DILocation(line: 360, scope: !359)
!373 = !DILocation(line: 361, column: 7, scope: !359)
!374 = !DILocation(line: 362, column: 7, scope: !359)
!375 = !DILocation(line: 363, column: 5, scope: !359)
!376 = distinct !DISubprogram(name: "net_hex_value", linkageName: "net_hex_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!377 = !DILocation(line: 368, column: 22, scope: !376)
!378 = !DILocation(line: 371, column: 22, scope: !376)
!379 = !DILocation(line: 374, column: 23, scope: !376)
!380 = !DILocation(line: 376, column: 5, scope: !376)
!381 = distinct !DISubprogram(name: "net_byte_to_char", linkageName: "net_byte_to_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !382)
!382 = !{!383, !384, !385}
!383 = !DILocalVariable(name: "lower", scope: !381, file: !1, line: 380, type: !13)
!384 = !DILocalVariable(name: "upper", scope: !381, file: !1, line: 384, type: !13)
!385 = !DILocalVariable(name: "digs", scope: !381, file: !1, line: 388, type: !13)
!386 = !DILocation(line: 380, column: 5, scope: !381)
!387 = !DILocation(line: 380, scope: !381)
!388 = !DILocation(line: 382, column: 23, scope: !381)
!389 = !DILocation(line: 384, column: 5, scope: !381)
!390 = !DILocation(line: 384, scope: !381)
!391 = !DILocation(line: 386, column: 22, scope: !381)
!392 = !DILocation(line: 388, column: 5, scope: !381)
!393 = !DILocation(line: 388, scope: !381)
!394 = !DILocation(line: 390, column: 22, scope: !381)
!395 = !DILocation(line: 392, column: 18, scope: !381)
!396 = !DILocation(line: 393, column: 18, scope: !381)
!397 = !DILocation(line: 394, column: 18, scope: !381)
!398 = !DILocation(line: 395, column: 18, scope: !381)
!399 = !DILocation(line: 396, column: 18, scope: !381)
!400 = !DILocation(line: 397, column: 18, scope: !381)
!401 = !DILocation(line: 398, column: 18, scope: !381)
!402 = !DILocation(line: 399, column: 18, scope: !381)
!403 = !DILocation(line: 400, column: 18, scope: !381)
!404 = !DILocation(line: 401, column: 18, scope: !381)
!405 = !DILocation(line: 402, column: 18, scope: !381)
!406 = !DILocation(line: 403, column: 18, scope: !381)
!407 = !DILocation(line: 404, column: 18, scope: !381)
!408 = !DILocation(line: 405, column: 18, scope: !381)
!409 = !DILocation(line: 406, column: 18, scope: !381)
!410 = !DILocation(line: 407, column: 18, scope: !381)
!411 = !DILocation(line: 408, column: 18, scope: !381)
!412 = !DILocation(line: 409, column: 18, scope: !381)
!413 = !DILocation(line: 410, column: 18, scope: !381)
!414 = !DILocation(line: 411, column: 18, scope: !381)
!415 = !DILocation(line: 412, column: 18, scope: !381)
!416 = !DILocation(line: 413, column: 18, scope: !381)
!417 = !DILocation(line: 414, column: 18, scope: !381)
!418 = !DILocation(line: 415, column: 18, scope: !381)
!419 = !DILocation(line: 416, column: 18, scope: !381)
!420 = !DILocation(line: 417, column: 18, scope: !381)
!421 = !DILocation(line: 418, column: 18, scope: !381)
!422 = !DILocation(line: 419, column: 18, scope: !381)
!423 = !DILocation(line: 420, column: 18, scope: !381)
!424 = !DILocation(line: 421, column: 19, scope: !381)
!425 = !DILocation(line: 422, column: 19, scope: !381)
!426 = !DILocation(line: 423, column: 19, scope: !381)
!427 = !DILocation(line: 424, column: 19, scope: !381)
!428 = !DILocation(line: 425, column: 17, scope: !381)
!429 = !DILocation(line: 426, column: 18, scope: !381)
!430 = !DILocation(line: 427, column: 18, scope: !381)
!431 = !DILocation(line: 428, column: 5, scope: !381)
!432 = distinct !DISubprogram(name: "net_url_encode", linkageName: "net_url_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !433)
!433 = !{!434, !435, !436}
!434 = !DILocalVariable(name: "result", scope: !432, file: !1, line: 432, type: !13)
!435 = !DILocalVariable(name: "i", scope: !432, file: !1, line: 433, type: !13)
!436 = !DILocalVariable(name: "c", scope: !432, file: !1, line: 435, type: !13)
!437 = !DILocation(line: 432, column: 5, scope: !432)
!438 = !DILocation(line: 432, scope: !432)
!439 = !DILocation(line: 433, column: 5, scope: !432)
!440 = !DILocation(line: 433, scope: !432)
!441 = !DILocation(line: 434, column: 5, scope: !432)
!442 = !DILocation(line: 435, column: 9, scope: !432)
!443 = !DILocation(line: 435, scope: !432)
!444 = !DILocation(line: 444, column: 5, scope: !432)
!445 = !DILocation(line: 437, column: 20, scope: !432)
!446 = !DILocation(line: 440, column: 20, scope: !432)
!447 = !DILocation(line: 442, column: 11, scope: !432)
!448 = distinct !DISubprogram(name: "net_url_decode", linkageName: "net_url_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !449)
!449 = !{!450, !451, !452, !453, !454, !455}
!450 = !DILocalVariable(name: "result", scope: !448, file: !1, line: 448, type: !13)
!451 = !DILocalVariable(name: "i", scope: !448, file: !1, line: 449, type: !13)
!452 = !DILocalVariable(name: "handled", scope: !448, file: !1, line: 451, type: !13)
!453 = !DILocalVariable(name: "hi", scope: !448, file: !1, line: 454, type: !13)
!454 = !DILocalVariable(name: "lo", scope: !448, file: !1, line: 455, type: !13)
!455 = !DILocalVariable(name: "val", scope: !448, file: !1, line: 458, type: !13)
!456 = !DILocation(line: 448, column: 5, scope: !448)
!457 = !DILocation(line: 448, scope: !448)
!458 = !DILocation(line: 449, column: 5, scope: !448)
!459 = !DILocation(line: 449, scope: !448)
!460 = !DILocation(line: 450, column: 5, scope: !448)
!461 = !DILocation(line: 451, column: 9, scope: !448)
!462 = !DILocation(line: 451, scope: !448)
!463 = !DILocation(line: 483, column: 5, scope: !448)
!464 = !DILocation(line: 468, column: 25, scope: !448)
!465 = !DILocation(line: 454, column: 17, scope: !448)
!466 = !DILocation(line: 454, scope: !448)
!467 = !DILocation(line: 455, column: 17, scope: !448)
!468 = !DILocation(line: 455, scope: !448)
!469 = !DILocation(line: 461, column: 33, scope: !448)
!470 = !DILocation(line: 458, column: 25, scope: !448)
!471 = !DILocation(line: 458, scope: !448)
!472 = !DILocation(line: 459, column: 32, scope: !448)
!473 = !DILocation(line: 460, column: 27, scope: !448)
!474 = !DILocation(line: 466, column: 24, scope: !448)
!475 = !DILocation(line: 467, column: 19, scope: !448)
!476 = !DILocation(line: 475, column: 25, scope: !448)
!477 = !DILocation(line: 473, column: 24, scope: !448)
!478 = !DILocation(line: 474, column: 19, scope: !448)
!479 = !DILocation(line: 479, column: 20, scope: !448)
!480 = !DILocation(line: 480, column: 15, scope: !448)
