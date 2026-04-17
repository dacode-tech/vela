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

declare void @println(ptr)

declare void @print(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @net_scat(ptr %0, ptr %1) !dbg !2 {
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
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define ptr @net_i64_to_str(i64 %0) !dbg !6 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5
  %eq = icmp eq i64 %val1, 0, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !16
  %val2 = load i64, ptr %val, align 8, !dbg !16
  store i64 %val2, ptr %n, align 8, !dbg !16
    #dbg_declare(ptr %n, !8, !DIExpression(), !17)
  %n3 = load i64, ptr %n, align 8, !dbg !16
  %lt = icmp slt i64 %n3, 0, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond4, label %then5, label %else6, !dbg !16

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !18
  %sub = sub i64 0, %n8, !dbg !18
  store i64 %sub, ptr %n, align 8, !dbg !18
  br label %merge7, !dbg !18

else6:                                            ; preds = %merge
  br label %merge7, !dbg !18

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !18
  %digits = alloca i64, align 8, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !19
    #dbg_declare(ptr %digits, !10, !DIExpression(), !20)
  %buf = alloca ptr, align 8, !dbg !21
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !21
    #dbg_declare(ptr %buf, !11, !DIExpression(), !22)
  %i = alloca i64, align 8, !dbg !23
  store i64 0, ptr %i, align 8, !dbg !23
    #dbg_declare(ptr %i, !12, !DIExpression(), !24)
  br label %while.cond, !dbg !25

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !25
  %gt = icmp sgt i64 %n9, 0, !dbg !25
  %gt.i64 = zext i1 %gt to i64, !dbg !25
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !25
  br i1 %cond10, label %while.body, label %while.end, !dbg !25

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !26
  %rem = srem i64 %n11, 10, !dbg !26
  %d = alloca i64, align 8, !dbg !26
  store i64 %rem, ptr %d, align 8, !dbg !26
    #dbg_declare(ptr %d, !13, !DIExpression(), !27)
  %add = add i64 %rem, 1, !dbg !28
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !28
  %r.nat = ptrtoint ptr %call to i64, !dbg !28
  %ch = alloca i64, align 8, !dbg !28
  store i64 %r.nat, ptr %ch, align 8, !dbg !28
    #dbg_declare(ptr %ch, !14, !DIExpression(), !29)
  %buf12 = load ptr, ptr %buf, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %buf12 to i64, !dbg !30
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !30
  %a.ptr13 = inttoptr i64 %v.i64 to ptr, !dbg !30
  %call14 = call ptr @net_scat(ptr %a.ptr, ptr %a.ptr13), !dbg !30
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !30
  store i64 %r.nat15, ptr %buf, align 8, !dbg !30
  %n16 = load i64, ptr %n, align 8, !dbg !31
  %div = sdiv i64 %n16, 10, !dbg !31
  store i64 %div, ptr %n, align 8, !dbg !31
  %i17 = load i64, ptr %i, align 8, !dbg !32
  %add18 = add i64 %i17, 1, !dbg !32
  store i64 %add18, ptr %i, align 8, !dbg !32
  br label %while.cond, !dbg !32

while.end:                                        ; preds = %while.cond
  %val19 = load i64, ptr %val, align 8, !dbg !32
  %lt20 = icmp slt i64 %val19, 0, !dbg !32
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !32
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !32
  br i1 %cond22, label %then23, label %else24, !dbg !32

then23:                                           ; preds = %while.end
  %buf26 = load ptr, ptr %buf, align 8, !dbg !33
  %v.i6427 = ptrtoint ptr %buf26 to i64, !dbg !33
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !33
  %call29 = call ptr @net_scat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr28), !dbg !33
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !33
  store i64 %r.nat30, ptr %buf, align 8, !dbg !33
  br label %merge25, !dbg !33

else24:                                           ; preds = %while.end
  br label %merge25, !dbg !33

merge25:                                          ; preds = %else24, %then23
  %ifval31 = phi i64 [ %r.nat30, %then23 ], [ 0, %else24 ], !dbg !33
  %buf32 = load ptr, ptr %buf, align 8, !dbg !34
  %v.i6433 = ptrtoint ptr %buf32 to i64, !dbg !34
  %ret.ptr = inttoptr i64 %v.i6433 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

declare ptr @slice(ptr, i64, i64)

define internal i1 @net_is_digit(i64 %0) !dbg !35 {
entry:
  %c = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %c, align 8, !dbg !34
  %c1 = load i64, ptr %c, align 8, !dbg !34
  %ge = icmp sge i64 %c1, 48, !dbg !34
  %ge.i64 = zext i1 %ge to i64, !dbg !34
  %cond = trunc i64 %ge.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !34
  %le = icmp sle i64 %c2, 57, !dbg !34
  %le.i64 = zext i1 %le to i64, !dbg !34
  %cond3 = trunc i64 %le.i64 to i1, !dbg !34
  br i1 %cond3, label %then4, label %else5, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !36
  ret i1 false, !dbg !37

then4:                                            ; preds = %then
  ret i1 true, !dbg !36

else5:                                            ; preds = %then
  br label %merge6, !dbg !36

merge6:                                           ; preds = %else5
  br label %merge, !dbg !36
}

define internal i64 @net_parse_int(ptr %0) !dbg !38 {
entry:
  %s = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %s, align 8, !dbg !37
  %s1 = load ptr, ptr %s, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !37
  %call = call i64 @len(i64 %v.i64), !dbg !37
  %eq = icmp eq i64 %call, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret i64 -1, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !44
  store i64 0, ptr %result, align 8, !dbg !44
    #dbg_declare(ptr %result, !40, !DIExpression(), !45)
  %i = alloca i64, align 8, !dbg !46
  store i64 0, ptr %i, align 8, !dbg !46
    #dbg_declare(ptr %i, !41, !DIExpression(), !47)
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %merge16, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !48
  %s3 = load ptr, ptr %s, align 8, !dbg !48
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !48
  %call5 = call i64 @len(i64 %v.i644), !dbg !48
  %lt = icmp slt i64 %i2, %call5, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond6, label %while.body, label %while.end, !dbg !48

while.body:                                       ; preds = %while.cond
  %s7 = load ptr, ptr %s, align 8, !dbg !49
  %v.i648 = ptrtoint ptr %s7 to i64, !dbg !49
  %i9 = load i64, ptr %i, align 8, !dbg !49
  %chr = call i64 @byte_at(i64 %v.i648, i64 %i9), !dbg !49
  %c = alloca i64, align 8, !dbg !49
  store i64 %chr, ptr %c, align 8, !dbg !49
    #dbg_declare(ptr %c, !42, !DIExpression(), !50)
  %call10 = call i1 @net_is_digit(i64 %chr), !dbg !49
  %p.nat = zext i1 %call10 to i64, !dbg !49
  %eq11 = icmp eq i64 %p.nat, 0, !dbg !49
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !49
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !49
  br i1 %cond13, label %then14, label %else15, !dbg !49

while.end:                                        ; preds = %while.cond
  %result20 = load i64, ptr %result, align 8, !dbg !51
  ret i64 %result20, !dbg !51

then14:                                           ; preds = %while.body
  ret i64 -1, !dbg !52

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !52

merge16:                                          ; preds = %else15
  %result17 = load i64, ptr %result, align 8, !dbg !53
  %mul = mul i64 %result17, 10, !dbg !53
  %sub = sub i64 %chr, 48, !dbg !53
  %add = add i64 %mul, %sub, !dbg !53
  store i64 %add, ptr %result, align 8, !dbg !53
  %i18 = load i64, ptr %i, align 8, !dbg !54
  %add19 = add i64 %i18, 1, !dbg !54
  store i64 %add19, ptr %i, align 8, !dbg !54
  br label %while.cond, !dbg !54
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i64 @net_find_byte(ptr %0, i64 %1) !dbg !55 {
entry:
  %s = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %s, align 8, !dbg !51
  %b = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %b, align 8, !dbg !51
  %i = alloca i64, align 8, !dbg !58
  store i64 0, ptr %i, align 8, !dbg !58
    #dbg_declare(ptr %i, !57, !DIExpression(), !59)
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !60
  %s2 = load ptr, ptr %s, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !60
  %call = call i64 @len(i64 %v.i64), !dbg !60
  %lt = icmp slt i64 %i1, %call, !dbg !60
  %lt.i64 = zext i1 %lt to i64, !dbg !60
  %cond = trunc i64 %lt.i64 to i1, !dbg !60
  br i1 %cond, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !60
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !60
  %i5 = load i64, ptr %i, align 8, !dbg !60
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !60
  %b6 = load i64, ptr %b, align 8, !dbg !60
  %eq = icmp eq i64 %chr, %b6, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond7, label %then, label %else, !dbg !60

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !61

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !62
  ret i64 %i8, !dbg !62

else:                                             ; preds = %while.body
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !63
  %add = add i64 %i9, 1, !dbg !63
  store i64 %add, ptr %i, align 8, !dbg !63
  br label %while.cond, !dbg !63
}

define internal i64 @net_find_byte_from(ptr %0, i64 %1, i64 %2) !dbg !64 {
entry:
  %s = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %s, align 8, !dbg !61
  %b = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %b, align 8, !dbg !61
  %start = alloca i64, align 8, !dbg !61
  store i64 %2, ptr %start, align 8, !dbg !61
  %i = alloca i64, align 8, !dbg !67
  %start1 = load i64, ptr %start, align 8, !dbg !67
  store i64 %start1, ptr %i, align 8, !dbg !67
    #dbg_declare(ptr %i, !66, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !69
  %s3 = load ptr, ptr %s, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %s3 to i64, !dbg !69
  %call = call i64 @len(i64 %v.i64), !dbg !69
  %lt = icmp slt i64 %i2, %call, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !69
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !69
  %i6 = load i64, ptr %i, align 8, !dbg !69
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !69
  %b7 = load i64, ptr %b, align 8, !dbg !69
  %eq = icmp eq i64 %chr, %b7, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond8, label %then, label %else, !dbg !69

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !70

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !71
  ret i64 %i9, !dbg !71

else:                                             ; preds = %while.body
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !72
  %add = add i64 %i10, 1, !dbg !72
  store i64 %add, ptr %i, align 8, !dbg !72
  br label %while.cond, !dbg !72
}

define internal i64 @net_parse_octet(ptr %0, i64 %1, i64 %2) !dbg !73 {
entry:
  %addr = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %addr, align 8, !dbg !70
  %start = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %start, align 8, !dbg !70
  %end_pos = alloca i64, align 8, !dbg !70
  store i64 %2, ptr %end_pos, align 8, !dbg !70
  %start1 = load i64, ptr %start, align 8, !dbg !70
  %end_pos2 = load i64, ptr %end_pos, align 8, !dbg !70
  %ge = icmp sge i64 %start1, %end_pos2, !dbg !70
  %ge.i64 = zext i1 %ge to i64, !dbg !70
  %cond = trunc i64 %ge.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  ret i64 -1, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %end_pos3 = load i64, ptr %end_pos, align 8, !dbg !77
  %start4 = load i64, ptr %start, align 8, !dbg !77
  %sub = sub i64 %end_pos3, %start4, !dbg !77
  %gt = icmp sgt i64 %sub, 3, !dbg !77
  %gt.i64 = zext i1 %gt to i64, !dbg !77
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !77
  br i1 %cond5, label %then6, label %else7, !dbg !77

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !78

else7:                                            ; preds = %merge
  br label %merge8, !dbg !78

merge8:                                           ; preds = %else7
  %addr9 = load ptr, ptr %addr, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %addr9 to i64, !dbg !79
  %start10 = load i64, ptr %start, align 8, !dbg !79
  %end_pos11 = load i64, ptr %end_pos, align 8, !dbg !79
  %call = call ptr @slice(i64 %v.i64, i64 %start10, i64 %end_pos11), !dbg !79
  %r.nat = ptrtoint ptr %call to i64, !dbg !79
  %part = alloca i64, align 8, !dbg !79
  store i64 %r.nat, ptr %part, align 8, !dbg !79
    #dbg_declare(ptr %part, !75, !DIExpression(), !80)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !81
  %call12 = call i64 @net_parse_int(ptr %a.ptr), !dbg !81
  %val = alloca i64, align 8, !dbg !81
  store i64 %call12, ptr %val, align 8, !dbg !81
    #dbg_declare(ptr %val, !76, !DIExpression(), !82)
  %lt = icmp slt i64 %call12, 0, !dbg !81
  %lt.i64 = zext i1 %lt to i64, !dbg !81
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !81
  br i1 %cond13, label %then14, label %else15, !dbg !81

then14:                                           ; preds = %merge8
  ret i64 -1, !dbg !83

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !83

merge16:                                          ; preds = %else15
  %gt17 = icmp sgt i64 %call12, 255, !dbg !83
  %gt.i6418 = zext i1 %gt17 to i64, !dbg !83
  %cond19 = trunc i64 %gt.i6418 to i1, !dbg !83
  br i1 %cond19, label %then20, label %else21, !dbg !83

then20:                                           ; preds = %merge16
  ret i64 -1, !dbg !84

else21:                                           ; preds = %merge16
  br label %merge22, !dbg !84

merge22:                                          ; preds = %else21
  %end_pos23 = load i64, ptr %end_pos, align 8, !dbg !84
  %start24 = load i64, ptr %start, align 8, !dbg !84
  %sub25 = sub i64 %end_pos23, %start24, !dbg !84
  %gt26 = icmp sgt i64 %sub25, 1, !dbg !84
  %gt.i6427 = zext i1 %gt26 to i64, !dbg !84
  %cond28 = trunc i64 %gt.i6427 to i1, !dbg !84
  br i1 %cond28, label %then29, label %else30, !dbg !84

then29:                                           ; preds = %merge22
  %addr32 = load ptr, ptr %addr, align 8, !dbg !84
  %v.i6433 = ptrtoint ptr %addr32 to i64, !dbg !84
  %start34 = load i64, ptr %start, align 8, !dbg !84
  %chr = call i64 @byte_at(i64 %v.i6433, i64 %start34), !dbg !84
  %eq = icmp eq i64 %chr, 48, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond35 = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond35, label %then36, label %else37, !dbg !84

else30:                                           ; preds = %merge22
  br label %merge31, !dbg !85

merge31:                                          ; preds = %else30, %merge38
  %ifval = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !85
  ret i64 %call12, !dbg !86

then36:                                           ; preds = %then29
  ret i64 -1, !dbg !85

else37:                                           ; preds = %then29
  br label %merge38, !dbg !85

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !85
}

define i1 @net_validate_ipv4(ptr %0) !dbg !87 {
entry:
  %addr = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %addr, align 8, !dbg !86
  %addr1 = load ptr, ptr %addr, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %addr1 to i64, !dbg !86
  %call = call i64 @len(i64 %v.i64), !dbg !86
  %lt = icmp slt i64 %call, 7, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  ret i1 false, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %addr2 = load ptr, ptr %addr, align 8, !dbg !95
  %v.i643 = ptrtoint ptr %addr2 to i64, !dbg !95
  %call4 = call i64 @len(i64 %v.i643), !dbg !95
  %gt = icmp sgt i64 %call4, 15, !dbg !95
  %gt.i64 = zext i1 %gt to i64, !dbg !95
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !95
  br i1 %cond5, label %then6, label %else7, !dbg !95

then6:                                            ; preds = %merge
  ret i1 false, !dbg !96

else7:                                            ; preds = %merge
  br label %merge8, !dbg !96

merge8:                                           ; preds = %else7
  %start = alloca i64, align 8, !dbg !97
  store i64 0, ptr %start, align 8, !dbg !97
    #dbg_declare(ptr %start, !89, !DIExpression(), !98)
  %octet_count = alloca i64, align 8, !dbg !99
  store i64 0, ptr %octet_count, align 8, !dbg !99
    #dbg_declare(ptr %octet_count, !90, !DIExpression(), !100)
  %i = alloca i64, align 8, !dbg !101
  store i64 0, ptr %i, align 8, !dbg !101
    #dbg_declare(ptr %i, !91, !DIExpression(), !102)
  br label %while.cond, !dbg !103

while.cond:                                       ; preds = %merge63, %merge8
  %i9 = load i64, ptr %i, align 8, !dbg !103
  %addr10 = load ptr, ptr %addr, align 8, !dbg !103
  %v.i6411 = ptrtoint ptr %addr10 to i64, !dbg !103
  %call12 = call i64 @len(i64 %v.i6411), !dbg !103
  %le = icmp sle i64 %i9, %call12, !dbg !103
  %le.i64 = zext i1 %le to i64, !dbg !103
  %cond13 = trunc i64 %le.i64 to i1, !dbg !103
  br i1 %cond13, label %while.body, label %while.end, !dbg !103

while.body:                                       ; preds = %while.cond
  %is_dot = alloca i64, align 8, !dbg !104
  store i64 0, ptr %is_dot, align 8, !dbg !104
    #dbg_declare(ptr %is_dot, !92, !DIExpression(), !105)
  %i14 = load i64, ptr %i, align 8, !dbg !104
  %addr15 = load ptr, ptr %addr, align 8, !dbg !104
  %v.i6416 = ptrtoint ptr %addr15 to i64, !dbg !104
  %call17 = call i64 @len(i64 %v.i6416), !dbg !104
  %lt18 = icmp slt i64 %i14, %call17, !dbg !104
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !104
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !104
  br i1 %cond20, label %then21, label %else22, !dbg !104

while.end:                                        ; preds = %while.cond
  %octet_count82 = load i64, ptr %octet_count, align 8, !dbg !106
  %eq83 = icmp eq i64 %octet_count82, 4, !dbg !106
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !106
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !106
  br i1 %cond85, label %then86, label %else87, !dbg !106

then21:                                           ; preds = %while.body
  %addr24 = load ptr, ptr %addr, align 8, !dbg !104
  %v.i6425 = ptrtoint ptr %addr24 to i64, !dbg !104
  %i26 = load i64, ptr %i, align 8, !dbg !104
  %chr = call i64 @byte_at(i64 %v.i6425, i64 %i26), !dbg !104
  %eq = icmp eq i64 %chr, 46, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond27, label %then28, label %else29, !dbg !104

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !107

merge23:                                          ; preds = %else22, %merge30
  %ifval31 = phi i64 [ %ifval, %merge30 ], [ 0, %else22 ], !dbg !107
  %is_dot32 = load i64, ptr %is_dot, align 8, !dbg !107
  %eq33 = icmp eq i64 %is_dot32, 1, !dbg !107
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !107
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !107
  br i1 %cond35, label %then36, label %else37, !dbg !107

then28:                                           ; preds = %then21
  store i64 1, ptr %is_dot, align 8, !dbg !107
  br label %merge30, !dbg !107

else29:                                           ; preds = %then21
  br label %merge30, !dbg !107

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ 1, %then28 ], [ 0, %else29 ], !dbg !107
  br label %merge23, !dbg !107

then36:                                           ; preds = %merge23
  %addr39 = load ptr, ptr %addr, align 8, !dbg !108
  %v.i6440 = ptrtoint ptr %addr39 to i64, !dbg !108
  %start41 = load i64, ptr %start, align 8, !dbg !108
  %i42 = load i64, ptr %i, align 8, !dbg !108
  %a.ptr = inttoptr i64 %v.i6440 to ptr, !dbg !108
  %call43 = call i64 @net_parse_octet(ptr %a.ptr, i64 %start41, i64 %i42), !dbg !108
  %val = alloca i64, align 8, !dbg !108
  store i64 %call43, ptr %val, align 8, !dbg !108
    #dbg_declare(ptr %val, !93, !DIExpression(), !109)
  %lt44 = icmp slt i64 %call43, 0, !dbg !108
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !108
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !108
  br i1 %cond46, label %then47, label %else48, !dbg !108

else37:                                           ; preds = %merge23
  br label %merge38, !dbg !110

merge38:                                          ; preds = %else37, %merge49
  %ifval53 = phi i64 [ %add52, %merge49 ], [ 0, %else37 ], !dbg !110
  %i54 = load i64, ptr %i, align 8, !dbg !110
  %addr55 = load ptr, ptr %addr, align 8, !dbg !110
  %v.i6456 = ptrtoint ptr %addr55 to i64, !dbg !110
  %call57 = call i64 @len(i64 %v.i6456), !dbg !110
  %eq58 = icmp eq i64 %i54, %call57, !dbg !110
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !110
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !110
  br i1 %cond60, label %then61, label %else62, !dbg !110

then47:                                           ; preds = %then36
  ret i1 false, !dbg !111

else48:                                           ; preds = %then36
  br label %merge49, !dbg !111

merge49:                                          ; preds = %else48
  %octet_count50 = load i64, ptr %octet_count, align 8, !dbg !112
  %add = add i64 %octet_count50, 1, !dbg !112
  store i64 %add, ptr %octet_count, align 8, !dbg !112
  %i51 = load i64, ptr %i, align 8, !dbg !110
  %add52 = add i64 %i51, 1, !dbg !110
  store i64 %add52, ptr %start, align 8, !dbg !110
  br label %merge38, !dbg !110

then61:                                           ; preds = %merge38
  %addr64 = load ptr, ptr %addr, align 8, !dbg !113
  %v.i6465 = ptrtoint ptr %addr64 to i64, !dbg !113
  %start66 = load i64, ptr %start, align 8, !dbg !113
  %i67 = load i64, ptr %i, align 8, !dbg !113
  %a.ptr68 = inttoptr i64 %v.i6465 to ptr, !dbg !113
  %call69 = call i64 @net_parse_octet(ptr %a.ptr68, i64 %start66, i64 %i67), !dbg !113
  %val70 = alloca i64, align 8, !dbg !113
  store i64 %call69, ptr %val70, align 8, !dbg !113
    #dbg_declare(ptr %val70, !94, !DIExpression(), !114)
  %lt71 = icmp slt i64 %call69, 0, !dbg !113
  %lt.i6472 = zext i1 %lt71 to i64, !dbg !113
  %cond73 = trunc i64 %lt.i6472 to i1, !dbg !113
  br i1 %cond73, label %then74, label %else75, !dbg !113

else62:                                           ; preds = %merge38
  br label %merge63, !dbg !115

merge63:                                          ; preds = %else62, %merge76
  %ifval79 = phi i64 [ %add78, %merge76 ], [ 0, %else62 ], !dbg !115
  %i80 = load i64, ptr %i, align 8, !dbg !106
  %add81 = add i64 %i80, 1, !dbg !106
  store i64 %add81, ptr %i, align 8, !dbg !106
  br label %while.cond, !dbg !106

then74:                                           ; preds = %then61
  ret i1 false, !dbg !116

else75:                                           ; preds = %then61
  br label %merge76, !dbg !116

merge76:                                          ; preds = %else75
  %octet_count77 = load i64, ptr %octet_count, align 8, !dbg !115
  %add78 = add i64 %octet_count77, 1, !dbg !115
  store i64 %add78, ptr %octet_count, align 8, !dbg !115
  br label %merge63, !dbg !115

then86:                                           ; preds = %while.end
  ret i1 true, !dbg !117

else87:                                           ; preds = %while.end
  br label %merge88, !dbg !117

merge88:                                          ; preds = %else87
  ret i1 false, !dbg !118
}

define i64 @net_ipv4_to_u32(ptr %0) !dbg !119 {
entry:
  %addr = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %addr, align 8, !dbg !118
  %addr1 = load ptr, ptr %addr, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %addr1 to i64, !dbg !118
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %call = call i1 @net_validate_ipv4(ptr %a.ptr), !dbg !118
  %p.nat = zext i1 %call to i64, !dbg !118
  %eq = icmp eq i64 %p.nat, 0, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  ret i64 -1, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !127
  store i64 0, ptr %result, align 8, !dbg !127
    #dbg_declare(ptr %result, !121, !DIExpression(), !128)
  %start = alloca i64, align 8, !dbg !129
  store i64 0, ptr %start, align 8, !dbg !129
    #dbg_declare(ptr %start, !122, !DIExpression(), !130)
  %i = alloca i64, align 8, !dbg !131
  store i64 0, ptr %i, align 8, !dbg !131
    #dbg_declare(ptr %i, !123, !DIExpression(), !132)
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %merge42, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !133
  %addr3 = load ptr, ptr %addr, align 8, !dbg !133
  %v.i644 = ptrtoint ptr %addr3 to i64, !dbg !133
  %call5 = call i64 @len(i64 %v.i644), !dbg !133
  %le = icmp sle i64 %i2, %call5, !dbg !133
  %le.i64 = zext i1 %le to i64, !dbg !133
  %cond6 = trunc i64 %le.i64 to i1, !dbg !133
  br i1 %cond6, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  %is_sep = alloca i64, align 8, !dbg !134
  store i64 0, ptr %is_sep, align 8, !dbg !134
    #dbg_declare(ptr %is_sep, !124, !DIExpression(), !135)
  %i7 = load i64, ptr %i, align 8, !dbg !134
  %addr8 = load ptr, ptr %addr, align 8, !dbg !134
  %v.i649 = ptrtoint ptr %addr8 to i64, !dbg !134
  %call10 = call i64 @len(i64 %v.i649), !dbg !134
  %lt = icmp slt i64 %i7, %call10, !dbg !134
  %lt.i64 = zext i1 %lt to i64, !dbg !134
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !134
  br i1 %cond11, label %then12, label %else13, !dbg !134

while.end:                                        ; preds = %while.cond
  %result55 = load i64, ptr %result, align 8, !dbg !136
  ret i64 %result55, !dbg !136

then12:                                           ; preds = %while.body
  %addr15 = load ptr, ptr %addr, align 8, !dbg !134
  %v.i6416 = ptrtoint ptr %addr15 to i64, !dbg !134
  %i17 = load i64, ptr %i, align 8, !dbg !134
  %chr = call i64 @byte_at(i64 %v.i6416, i64 %i17), !dbg !134
  %eq18 = icmp eq i64 %chr, 46, !dbg !134
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !134
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !134
  br i1 %cond20, label %then21, label %else22, !dbg !134

else13:                                           ; preds = %while.body
  br label %merge14, !dbg !137

merge14:                                          ; preds = %else13, %merge23
  %ifval24 = phi i64 [ %ifval, %merge23 ], [ 0, %else13 ], !dbg !137
  %i25 = load i64, ptr %i, align 8, !dbg !137
  %addr26 = load ptr, ptr %addr, align 8, !dbg !137
  %v.i6427 = ptrtoint ptr %addr26 to i64, !dbg !137
  %call28 = call i64 @len(i64 %v.i6427), !dbg !137
  %eq29 = icmp eq i64 %i25, %call28, !dbg !137
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !137
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !137
  br i1 %cond31, label %then32, label %else33, !dbg !137

then21:                                           ; preds = %then12
  store i64 1, ptr %is_sep, align 8, !dbg !137
  br label %merge23, !dbg !137

else22:                                           ; preds = %then12
  br label %merge23, !dbg !137

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ 1, %then21 ], [ 0, %else22 ], !dbg !137
  br label %merge14, !dbg !137

then32:                                           ; preds = %merge14
  store i64 1, ptr %is_sep, align 8, !dbg !138
  br label %merge34, !dbg !138

else33:                                           ; preds = %merge14
  br label %merge34, !dbg !138

merge34:                                          ; preds = %else33, %then32
  %ifval35 = phi i64 [ 1, %then32 ], [ 0, %else33 ], !dbg !138
  %is_sep36 = load i64, ptr %is_sep, align 8, !dbg !138
  %eq37 = icmp eq i64 %is_sep36, 1, !dbg !138
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !138
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !138
  br i1 %cond39, label %then40, label %else41, !dbg !138

then40:                                           ; preds = %merge34
  %addr43 = load ptr, ptr %addr, align 8, !dbg !139
  %v.i6444 = ptrtoint ptr %addr43 to i64, !dbg !139
  %start45 = load i64, ptr %start, align 8, !dbg !139
  %i46 = load i64, ptr %i, align 8, !dbg !139
  %a.ptr47 = inttoptr i64 %v.i6444 to ptr, !dbg !139
  %call48 = call i64 @net_parse_octet(ptr %a.ptr47, i64 %start45, i64 %i46), !dbg !139
  %octet = alloca i64, align 8, !dbg !139
  store i64 %call48, ptr %octet, align 8, !dbg !139
    #dbg_declare(ptr %octet, !125, !DIExpression(), !140)
  %result49 = load i64, ptr %result, align 8, !dbg !141
  %mul = mul i64 %result49, 256, !dbg !141
  %add = add i64 %mul, %call48, !dbg !141
  store i64 %add, ptr %result, align 8, !dbg !141
  %i50 = load i64, ptr %i, align 8, !dbg !142
  %add51 = add i64 %i50, 1, !dbg !142
  store i64 %add51, ptr %start, align 8, !dbg !142
  br label %merge42, !dbg !142

else41:                                           ; preds = %merge34
  br label %merge42, !dbg !142

merge42:                                          ; preds = %else41, %then40
  %ifval52 = phi i64 [ %add51, %then40 ], [ 0, %else41 ], !dbg !142
  %i53 = load i64, ptr %i, align 8, !dbg !143
  %add54 = add i64 %i53, 1, !dbg !143
  store i64 %add54, ptr %i, align 8, !dbg !143
  br label %while.cond, !dbg !143
}

define i64 @net_is_valid_ipv4(ptr %0) !dbg !144 {
entry:
  %addr = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %addr, align 8, !dbg !136
  %addr1 = load ptr, ptr %addr, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %addr1 to i64, !dbg !136
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %call = call i1 @net_validate_ipv4(ptr %a.ptr), !dbg !136
  %p.nat = zext i1 %call to i64, !dbg !136
  %cond = trunc i64 %p.nat to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  ret i64 1, !dbg !145

else:                                             ; preds = %entry
  br label %merge, !dbg !145

merge:                                            ; preds = %else
  ret i64 0, !dbg !146
}

define ptr @net_u32_to_ipv4(i64 %0) !dbg !147 {
entry:
  %ip = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %ip, align 8, !dbg !146
  %ip1 = load i64, ptr %ip, align 8, !dbg !154
  %div = sdiv i64 %ip1, 16777216, !dbg !154
  %rem = srem i64 %div, 256, !dbg !154
  %b0 = alloca i64, align 8, !dbg !154
  store i64 %rem, ptr %b0, align 8, !dbg !154
    #dbg_declare(ptr %b0, !149, !DIExpression(), !155)
  %ip2 = load i64, ptr %ip, align 8, !dbg !156
  %div3 = sdiv i64 %ip2, 65536, !dbg !156
  %rem4 = srem i64 %div3, 256, !dbg !156
  %b1 = alloca i64, align 8, !dbg !156
  store i64 %rem4, ptr %b1, align 8, !dbg !156
    #dbg_declare(ptr %b1, !150, !DIExpression(), !157)
  %ip5 = load i64, ptr %ip, align 8, !dbg !158
  %div6 = sdiv i64 %ip5, 256, !dbg !158
  %rem7 = srem i64 %div6, 256, !dbg !158
  %b2 = alloca i64, align 8, !dbg !158
  store i64 %rem7, ptr %b2, align 8, !dbg !158
    #dbg_declare(ptr %b2, !151, !DIExpression(), !159)
  %ip8 = load i64, ptr %ip, align 8, !dbg !160
  %rem9 = srem i64 %ip8, 256, !dbg !160
  %b3 = alloca i64, align 8, !dbg !160
  store i64 %rem9, ptr %b3, align 8, !dbg !160
    #dbg_declare(ptr %b3, !152, !DIExpression(), !161)
  %s = alloca ptr, align 8, !dbg !162
  %call = call ptr @net_i64_to_str(i64 %rem), !dbg !162
  %r.nat = ptrtoint ptr %call to i64, !dbg !162
  store i64 %r.nat, ptr %s, align 8, !dbg !162
    #dbg_declare(ptr %s, !153, !DIExpression(), !163)
  %s10 = load ptr, ptr %s, align 8, !dbg !164
  %v.i64 = ptrtoint ptr %s10 to i64, !dbg !164
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !164
  %call11 = call ptr @net_scat(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !164
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !164
  store i64 %r.nat12, ptr %s, align 8, !dbg !164
  %s13 = load ptr, ptr %s, align 8, !dbg !165
  %v.i6414 = ptrtoint ptr %s13 to i64, !dbg !165
  %call15 = call ptr @net_i64_to_str(i64 %rem4), !dbg !165
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !165
  %a.ptr17 = inttoptr i64 %v.i6414 to ptr, !dbg !165
  %a.ptr18 = inttoptr i64 %r.nat16 to ptr, !dbg !165
  %call19 = call ptr @net_scat(ptr %a.ptr17, ptr %a.ptr18), !dbg !165
  %r.nat20 = ptrtoint ptr %call19 to i64, !dbg !165
  store i64 %r.nat20, ptr %s, align 8, !dbg !165
  %s21 = load ptr, ptr %s, align 8, !dbg !166
  %v.i6422 = ptrtoint ptr %s21 to i64, !dbg !166
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !166
  %call24 = call ptr @net_scat(ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !166
  %r.nat25 = ptrtoint ptr %call24 to i64, !dbg !166
  store i64 %r.nat25, ptr %s, align 8, !dbg !166
  %s26 = load ptr, ptr %s, align 8, !dbg !167
  %v.i6427 = ptrtoint ptr %s26 to i64, !dbg !167
  %call28 = call ptr @net_i64_to_str(i64 %rem7), !dbg !167
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !167
  %a.ptr30 = inttoptr i64 %v.i6427 to ptr, !dbg !167
  %a.ptr31 = inttoptr i64 %r.nat29 to ptr, !dbg !167
  %call32 = call ptr @net_scat(ptr %a.ptr30, ptr %a.ptr31), !dbg !167
  %r.nat33 = ptrtoint ptr %call32 to i64, !dbg !167
  store i64 %r.nat33, ptr %s, align 8, !dbg !167
  %s34 = load ptr, ptr %s, align 8, !dbg !168
  %v.i6435 = ptrtoint ptr %s34 to i64, !dbg !168
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !168
  %call37 = call ptr @net_scat(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !168
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !168
  store i64 %r.nat38, ptr %s, align 8, !dbg !168
  %s39 = load ptr, ptr %s, align 8, !dbg !169
  %v.i6440 = ptrtoint ptr %s39 to i64, !dbg !169
  %call41 = call ptr @net_i64_to_str(i64 %rem9), !dbg !169
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !169
  %a.ptr43 = inttoptr i64 %v.i6440 to ptr, !dbg !169
  %a.ptr44 = inttoptr i64 %r.nat42 to ptr, !dbg !169
  %call45 = call ptr @net_scat(ptr %a.ptr43, ptr %a.ptr44), !dbg !169
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !169
  store i64 %r.nat46, ptr %s, align 8, !dbg !169
  %s47 = load ptr, ptr %s, align 8, !dbg !170
  %v.i6448 = ptrtoint ptr %s47 to i64, !dbg !170
  %ret.ptr = inttoptr i64 %v.i6448 to ptr, !dbg !170
  ret ptr %ret.ptr, !dbg !170
}

define i64 @net_inaddr_any() !dbg !171 {
entry:
  ret i64 0, !dbg !172
}

define i64 @net_inaddr_loopback() !dbg !173 {
entry:
  ret i64 2130706433, !dbg !174
}

define internal i64 @net_find_scheme_end(ptr %0) !dbg !175 {
entry:
  %url = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %url, align 8, !dbg !174
  %url1 = load ptr, ptr %url, align 8, !dbg !174
  %v.i64 = ptrtoint ptr %url1 to i64, !dbg !174
  %call = call i64 @len(i64 %v.i64), !dbg !174
  %lt = icmp slt i64 %call, 3, !dbg !174
  %lt.i64 = zext i1 %lt to i64, !dbg !174
  %cond = trunc i64 %lt.i64 to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

then:                                             ; preds = %entry
  ret i64 -1, !dbg !179

else:                                             ; preds = %entry
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !180
  store i64 0, ptr %i, align 8, !dbg !180
    #dbg_declare(ptr %i, !177, !DIExpression(), !181)
  %limit = alloca i64, align 8, !dbg !182
  %url2 = load ptr, ptr %url, align 8, !dbg !182
  %v.i643 = ptrtoint ptr %url2 to i64, !dbg !182
  %call4 = call i64 @len(i64 %v.i643), !dbg !182
  %sub = sub i64 %call4, 2, !dbg !182
  store i64 %sub, ptr %limit, align 8, !dbg !182
    #dbg_declare(ptr %limit, !178, !DIExpression(), !183)
  br label %while.cond, !dbg !184

while.cond:                                       ; preds = %merge16, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !184
  %limit6 = load i64, ptr %limit, align 8, !dbg !184
  %lt7 = icmp slt i64 %i5, %limit6, !dbg !184
  %lt.i648 = zext i1 %lt7 to i64, !dbg !184
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !184
  br i1 %cond9, label %while.body, label %while.end, !dbg !184

while.body:                                       ; preds = %while.cond
  %url10 = load ptr, ptr %url, align 8, !dbg !184
  %v.i6411 = ptrtoint ptr %url10 to i64, !dbg !184
  %i12 = load i64, ptr %i, align 8, !dbg !184
  %chr = call i64 @byte_at(i64 %v.i6411, i64 %i12), !dbg !184
  %eq = icmp eq i64 %chr, 58, !dbg !184
  %eq.i64 = zext i1 %eq to i64, !dbg !184
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !184
  br i1 %cond13, label %then14, label %else15, !dbg !184

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !185

then14:                                           ; preds = %while.body
  %url17 = load ptr, ptr %url, align 8, !dbg !184
  %v.i6418 = ptrtoint ptr %url17 to i64, !dbg !184
  %i19 = load i64, ptr %i, align 8, !dbg !184
  %add = add i64 %i19, 1, !dbg !184
  %chr20 = call i64 @byte_at(i64 %v.i6418, i64 %add), !dbg !184
  %eq21 = icmp eq i64 %chr20, 47, !dbg !184
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !184
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !184
  br i1 %cond23, label %then24, label %else25, !dbg !184

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !186

merge16:                                          ; preds = %else15, %merge26
  %ifval39 = phi i64 [ %ifval, %merge26 ], [ 0, %else15 ], !dbg !186
  %i40 = load i64, ptr %i, align 8, !dbg !187
  %add41 = add i64 %i40, 1, !dbg !187
  store i64 %add41, ptr %i, align 8, !dbg !187
  br label %while.cond, !dbg !187

then24:                                           ; preds = %then14
  %url27 = load ptr, ptr %url, align 8, !dbg !184
  %v.i6428 = ptrtoint ptr %url27 to i64, !dbg !184
  %i29 = load i64, ptr %i, align 8, !dbg !184
  %add30 = add i64 %i29, 2, !dbg !184
  %chr31 = call i64 @byte_at(i64 %v.i6428, i64 %add30), !dbg !184
  %eq32 = icmp eq i64 %chr31, 47, !dbg !184
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !184
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !184
  br i1 %cond34, label %then35, label %else36, !dbg !184

else25:                                           ; preds = %then14
  br label %merge26, !dbg !186

merge26:                                          ; preds = %else25, %merge37
  %ifval = phi i64 [ 0, %merge37 ], [ 0, %else25 ], !dbg !186
  br label %merge16, !dbg !186

then35:                                           ; preds = %then24
  %i38 = load i64, ptr %i, align 8, !dbg !186
  ret i64 %i38, !dbg !186

else36:                                           ; preds = %then24
  br label %merge37, !dbg !186

merge37:                                          ; preds = %else36
  br label %merge26, !dbg !186
}

define ptr @net_url_scheme(ptr %0) !dbg !188 {
entry:
  %url = alloca ptr, align 8, !dbg !185
  store ptr %0, ptr %url, align 8, !dbg !185
  %url1 = load ptr, ptr %url, align 8, !dbg !191
  %v.i64 = ptrtoint ptr %url1 to i64, !dbg !191
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !191
  %call = call i64 @net_find_scheme_end(ptr %a.ptr), !dbg !191
  %pos = alloca i64, align 8, !dbg !191
  store i64 %call, ptr %pos, align 8, !dbg !191
    #dbg_declare(ptr %pos, !190, !DIExpression(), !192)
  %lt = icmp slt i64 %call, 0, !dbg !191
  %lt.i64 = zext i1 %lt to i64, !dbg !191
  %cond = trunc i64 %lt.i64 to i1, !dbg !191
  br i1 %cond, label %then, label %else, !dbg !191

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %url2 = load ptr, ptr %url, align 8, !dbg !194
  %v.i643 = ptrtoint ptr %url2 to i64, !dbg !194
  %call4 = call ptr @slice(i64 %v.i643, i64 0, i64 %call), !dbg !194
  %r.nat = ptrtoint ptr %call4 to i64, !dbg !194
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !194
  ret ptr %ret.ptr, !dbg !194
}

define ptr @net_url_host(ptr %0) !dbg !195 {
entry:
  %url = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %url, align 8, !dbg !194
  %start = alloca i64, align 8, !dbg !202
  store i64 0, ptr %start, align 8, !dbg !202
    #dbg_declare(ptr %start, !197, !DIExpression(), !203)
  %url1 = load ptr, ptr %url, align 8, !dbg !204
  %v.i64 = ptrtoint ptr %url1 to i64, !dbg !204
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !204
  %call = call i64 @net_find_scheme_end(ptr %a.ptr), !dbg !204
  %scheme_end = alloca i64, align 8, !dbg !204
  store i64 %call, ptr %scheme_end, align 8, !dbg !204
    #dbg_declare(ptr %scheme_end, !198, !DIExpression(), !205)
  %ge = icmp sge i64 %call, 0, !dbg !204
  %ge.i64 = zext i1 %ge to i64, !dbg !204
  %cond = trunc i64 %ge.i64 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  %add = add i64 %call, 3, !dbg !206
  store i64 %add, ptr %start, align 8, !dbg !206
  br label %merge, !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !206
  %end_pos = alloca i64, align 8, !dbg !207
  %url2 = load ptr, ptr %url, align 8, !dbg !207
  %v.i643 = ptrtoint ptr %url2 to i64, !dbg !207
  %call4 = call i64 @len(i64 %v.i643), !dbg !207
  store i64 %call4, ptr %end_pos, align 8, !dbg !207
    #dbg_declare(ptr %end_pos, !199, !DIExpression(), !208)
  %i = alloca i64, align 8, !dbg !209
  %start5 = load i64, ptr %start, align 8, !dbg !209
  store i64 %start5, ptr %i, align 8, !dbg !209
    #dbg_declare(ptr %i, !200, !DIExpression(), !210)
  %found = alloca i64, align 8, !dbg !211
  store i64 0, ptr %found, align 8, !dbg !211
    #dbg_declare(ptr %found, !201, !DIExpression(), !212)
  br label %while.cond, !dbg !213

while.cond:                                       ; preds = %merge15, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !213
  %url7 = load ptr, ptr %url, align 8, !dbg !213
  %v.i648 = ptrtoint ptr %url7 to i64, !dbg !213
  %call9 = call i64 @len(i64 %v.i648), !dbg !213
  %lt = icmp slt i64 %i6, %call9, !dbg !213
  %lt.i64 = zext i1 %lt to i64, !dbg !213
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !213
  br i1 %cond10, label %while.body, label %while.end, !dbg !213

while.body:                                       ; preds = %while.cond
  %found11 = load i64, ptr %found, align 8, !dbg !213
  %eq = icmp eq i64 %found11, 0, !dbg !213
  %eq.i64 = zext i1 %eq to i64, !dbg !213
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !213
  br i1 %cond12, label %then13, label %else14, !dbg !213

while.end:                                        ; preds = %while.cond
  %url61 = load ptr, ptr %url, align 8, !dbg !214
  %v.i6462 = ptrtoint ptr %url61 to i64, !dbg !214
  %start63 = load i64, ptr %start, align 8, !dbg !214
  %end_pos64 = load i64, ptr %end_pos, align 8, !dbg !214
  %call65 = call ptr @slice(i64 %v.i6462, i64 %start63, i64 %end_pos64), !dbg !214
  %r.nat = ptrtoint ptr %call65 to i64, !dbg !214
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !214
  ret ptr %ret.ptr, !dbg !214

then13:                                           ; preds = %while.body
  %url16 = load ptr, ptr %url, align 8, !dbg !213
  %v.i6417 = ptrtoint ptr %url16 to i64, !dbg !213
  %i18 = load i64, ptr %i, align 8, !dbg !213
  %chr = call i64 @byte_at(i64 %v.i6417, i64 %i18), !dbg !213
  %eq19 = icmp eq i64 %chr, 58, !dbg !213
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !213
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !213
  br i1 %cond21, label %then22, label %else23, !dbg !213

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !215

merge15:                                          ; preds = %else14, %merge55
  %ifval58 = phi i64 [ %ifval57, %merge55 ], [ 0, %else14 ], !dbg !215
  %i59 = load i64, ptr %i, align 8, !dbg !216
  %add60 = add i64 %i59, 1, !dbg !216
  store i64 %add60, ptr %i, align 8, !dbg !216
  br label %while.cond, !dbg !216

then22:                                           ; preds = %then13
  %i25 = load i64, ptr %i, align 8, !dbg !217
  store i64 %i25, ptr %end_pos, align 8, !dbg !217
  store i64 1, ptr %found, align 8, !dbg !218
  br label %merge24, !dbg !218

else23:                                           ; preds = %then13
  br label %merge24, !dbg !218

merge24:                                          ; preds = %else23, %then22
  %ifval26 = phi i64 [ 1, %then22 ], [ 0, %else23 ], !dbg !218
  %url27 = load ptr, ptr %url, align 8, !dbg !218
  %v.i6428 = ptrtoint ptr %url27 to i64, !dbg !218
  %i29 = load i64, ptr %i, align 8, !dbg !218
  %chr30 = call i64 @byte_at(i64 %v.i6428, i64 %i29), !dbg !218
  %eq31 = icmp eq i64 %chr30, 47, !dbg !218
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !218
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !218
  br i1 %cond33, label %then34, label %else35, !dbg !218

then34:                                           ; preds = %merge24
  %i37 = load i64, ptr %i, align 8, !dbg !218
  %start38 = load i64, ptr %start, align 8, !dbg !218
  %gt = icmp sgt i64 %i37, %start38, !dbg !218
  %gt.i64 = zext i1 %gt to i64, !dbg !218
  %cond39 = trunc i64 %gt.i64 to i1, !dbg !218
  br i1 %cond39, label %then40, label %else41, !dbg !218

else35:                                           ; preds = %merge24
  br label %merge36, !dbg !219

merge36:                                          ; preds = %else35, %merge42
  %ifval45 = phi i64 [ %ifval44, %merge42 ], [ 0, %else35 ], !dbg !219
  %url46 = load ptr, ptr %url, align 8, !dbg !219
  %v.i6447 = ptrtoint ptr %url46 to i64, !dbg !219
  %i48 = load i64, ptr %i, align 8, !dbg !219
  %chr49 = call i64 @byte_at(i64 %v.i6447, i64 %i48), !dbg !219
  %eq50 = icmp eq i64 %chr49, 63, !dbg !219
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !219
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !219
  br i1 %cond52, label %then53, label %else54, !dbg !219

then40:                                           ; preds = %then34
  %i43 = load i64, ptr %i, align 8, !dbg !220
  store i64 %i43, ptr %end_pos, align 8, !dbg !220
  store i64 1, ptr %found, align 8, !dbg !219
  br label %merge42, !dbg !219

else41:                                           ; preds = %then34
  br label %merge42, !dbg !219

merge42:                                          ; preds = %else41, %then40
  %ifval44 = phi i64 [ 1, %then40 ], [ 0, %else41 ], !dbg !219
  br label %merge36, !dbg !219

then53:                                           ; preds = %merge36
  %i56 = load i64, ptr %i, align 8, !dbg !221
  store i64 %i56, ptr %end_pos, align 8, !dbg !221
  store i64 1, ptr %found, align 8, !dbg !215
  br label %merge55, !dbg !215

else54:                                           ; preds = %merge36
  br label %merge55, !dbg !215

merge55:                                          ; preds = %else54, %then53
  %ifval57 = phi i64 [ 1, %then53 ], [ 0, %else54 ], !dbg !215
  br label %merge15, !dbg !215
}

define i64 @net_url_port(ptr %0) !dbg !222 {
entry:
  %url = alloca ptr, align 8, !dbg !214
  store ptr %0, ptr %url, align 8, !dbg !214
  %start = alloca i64, align 8, !dbg !236
  store i64 0, ptr %start, align 8, !dbg !236
    #dbg_declare(ptr %start, !224, !DIExpression(), !237)
  %url1 = load ptr, ptr %url, align 8, !dbg !238
  %v.i64 = ptrtoint ptr %url1 to i64, !dbg !238
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !238
  %call = call i64 @net_find_scheme_end(ptr %a.ptr), !dbg !238
  %scheme_end = alloca i64, align 8, !dbg !238
  store i64 %call, ptr %scheme_end, align 8, !dbg !238
    #dbg_declare(ptr %scheme_end, !225, !DIExpression(), !239)
  %ge = icmp sge i64 %call, 0, !dbg !238
  %ge.i64 = zext i1 %ge to i64, !dbg !238
  %cond = trunc i64 %ge.i64 to i1, !dbg !238
  br i1 %cond, label %then, label %else, !dbg !238

then:                                             ; preds = %entry
  %add = add i64 %call, 3, !dbg !240
  store i64 %add, ptr %start, align 8, !dbg !240
  br label %merge, !dbg !240

else:                                             ; preds = %entry
  br label %merge, !dbg !240

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !240
  %colon_pos = alloca i64, align 8, !dbg !241
  store i64 -1, ptr %colon_pos, align 8, !dbg !241
    #dbg_declare(ptr %colon_pos, !226, !DIExpression(), !242)
  %host_end = alloca i64, align 8, !dbg !243
  %url2 = load ptr, ptr %url, align 8, !dbg !243
  %v.i643 = ptrtoint ptr %url2 to i64, !dbg !243
  %call4 = call i64 @len(i64 %v.i643), !dbg !243
  store i64 %call4, ptr %host_end, align 8, !dbg !243
    #dbg_declare(ptr %host_end, !227, !DIExpression(), !244)
  %i = alloca i64, align 8, !dbg !245
  %start5 = load i64, ptr %start, align 8, !dbg !245
  store i64 %start5, ptr %i, align 8, !dbg !245
    #dbg_declare(ptr %i, !228, !DIExpression(), !246)
  br label %while.cond, !dbg !247

while.cond:                                       ; preds = %merge37, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !247
  %url7 = load ptr, ptr %url, align 8, !dbg !247
  %v.i648 = ptrtoint ptr %url7 to i64, !dbg !247
  %call9 = call i64 @len(i64 %v.i648), !dbg !247
  %lt = icmp slt i64 %i6, %call9, !dbg !247
  %lt.i64 = zext i1 %lt to i64, !dbg !247
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !247
  br i1 %cond10, label %while.body, label %while.end, !dbg !247

while.body:                                       ; preds = %while.cond
  %url11 = load ptr, ptr %url, align 8, !dbg !247
  %v.i6412 = ptrtoint ptr %url11 to i64, !dbg !247
  %i13 = load i64, ptr %i, align 8, !dbg !247
  %chr = call i64 @byte_at(i64 %v.i6412, i64 %i13), !dbg !247
  %eq = icmp eq i64 %chr, 58, !dbg !247
  %eq.i64 = zext i1 %eq to i64, !dbg !247
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !247
  br i1 %cond14, label %then15, label %else16, !dbg !247

while.end:                                        ; preds = %while.cond
  %colon_pos45 = load i64, ptr %colon_pos, align 8, !dbg !248
  %lt46 = icmp slt i64 %colon_pos45, 0, !dbg !248
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !248
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !248
  br i1 %cond48, label %then49, label %else50, !dbg !248

then15:                                           ; preds = %while.body
  %colon_pos18 = load i64, ptr %colon_pos, align 8, !dbg !247
  %lt19 = icmp slt i64 %colon_pos18, 0, !dbg !247
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !247
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !247
  br i1 %cond21, label %then22, label %else23, !dbg !247

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !249

merge17:                                          ; preds = %else16, %merge24
  %ifval27 = phi i64 [ %ifval26, %merge24 ], [ 0, %else16 ], !dbg !249
  %url28 = load ptr, ptr %url, align 8, !dbg !249
  %v.i6429 = ptrtoint ptr %url28 to i64, !dbg !249
  %i30 = load i64, ptr %i, align 8, !dbg !249
  %chr31 = call i64 @byte_at(i64 %v.i6429, i64 %i30), !dbg !249
  %eq32 = icmp eq i64 %chr31, 47, !dbg !249
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !249
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !249
  br i1 %cond34, label %then35, label %else36, !dbg !249

then22:                                           ; preds = %then15
  %i25 = load i64, ptr %i, align 8, !dbg !249
  store i64 %i25, ptr %colon_pos, align 8, !dbg !249
  br label %merge24, !dbg !249

else23:                                           ; preds = %then15
  br label %merge24, !dbg !249

merge24:                                          ; preds = %else23, %then22
  %ifval26 = phi i64 [ %i25, %then22 ], [ 0, %else23 ], !dbg !249
  br label %merge17, !dbg !249

then35:                                           ; preds = %merge17
  %i38 = load i64, ptr %i, align 8, !dbg !250
  store i64 %i38, ptr %host_end, align 8, !dbg !250
  %url39 = load ptr, ptr %url, align 8, !dbg !251
  %v.i6440 = ptrtoint ptr %url39 to i64, !dbg !251
  %call41 = call i64 @len(i64 %v.i6440), !dbg !251
  store i64 %call41, ptr %i, align 8, !dbg !251
  br label %merge37, !dbg !251

else36:                                           ; preds = %merge17
  br label %merge37, !dbg !251

merge37:                                          ; preds = %else36, %then35
  %ifval42 = phi i64 [ %call41, %then35 ], [ 0, %else36 ], !dbg !251
  %i43 = load i64, ptr %i, align 8, !dbg !248
  %add44 = add i64 %i43, 1, !dbg !248
  store i64 %add44, ptr %i, align 8, !dbg !248
  br label %while.cond, !dbg !248

then49:                                           ; preds = %while.end
  %url52 = load ptr, ptr %url, align 8, !dbg !252
  %v.i6453 = ptrtoint ptr %url52 to i64, !dbg !252
  %a.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !252
  %call55 = call ptr @net_url_scheme(ptr %a.ptr54), !dbg !252
  %r.nat = ptrtoint ptr %call55 to i64, !dbg !252
  %scheme = alloca i64, align 8, !dbg !252
  store i64 %r.nat, ptr %scheme, align 8, !dbg !252
    #dbg_declare(ptr %scheme, !229, !DIExpression(), !253)
  %a.ptr56 = inttoptr i64 %r.nat to ptr, !dbg !254
  %call57 = call i64 @net_default_port(ptr %a.ptr56), !dbg !254
  ret i64 %call57, !dbg !254

else50:                                           ; preds = %while.end
  br label %merge51, !dbg !254

merge51:                                          ; preds = %else50
  %colon_pos58 = load i64, ptr %colon_pos, align 8, !dbg !254
  %host_end59 = load i64, ptr %host_end, align 8, !dbg !254
  %ge60 = icmp sge i64 %colon_pos58, %host_end59, !dbg !254
  %ge.i6461 = zext i1 %ge60 to i64, !dbg !254
  %cond62 = trunc i64 %ge.i6461 to i1, !dbg !254
  br i1 %cond62, label %then63, label %else64, !dbg !254

then63:                                           ; preds = %merge51
  %url66 = load ptr, ptr %url, align 8, !dbg !255
  %v.i6467 = ptrtoint ptr %url66 to i64, !dbg !255
  %a.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !255
  %call69 = call ptr @net_url_scheme(ptr %a.ptr68), !dbg !255
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !255
  %scheme71 = alloca i64, align 8, !dbg !255
  store i64 %r.nat70, ptr %scheme71, align 8, !dbg !255
    #dbg_declare(ptr %scheme71, !230, !DIExpression(), !256)
  %a.ptr72 = inttoptr i64 %r.nat70 to ptr, !dbg !257
  %call73 = call i64 @net_default_port(ptr %a.ptr72), !dbg !257
  ret i64 %call73, !dbg !257

else64:                                           ; preds = %merge51
  br label %merge65, !dbg !257

merge65:                                          ; preds = %else64
  %port = alloca i64, align 8, !dbg !258
  store i64 0, ptr %port, align 8, !dbg !258
    #dbg_declare(ptr %port, !231, !DIExpression(), !259)
  %digit_count = alloca i64, align 8, !dbg !260
  store i64 0, ptr %digit_count, align 8, !dbg !260
    #dbg_declare(ptr %digit_count, !232, !DIExpression(), !261)
  %j = alloca i64, align 8, !dbg !262
  %colon_pos74 = load i64, ptr %colon_pos, align 8, !dbg !262
  %add75 = add i64 %colon_pos74, 1, !dbg !262
  store i64 %add75, ptr %j, align 8, !dbg !262
    #dbg_declare(ptr %j, !233, !DIExpression(), !263)
  br label %while.cond76, !dbg !264

while.cond76:                                     ; preds = %merge93, %merge65
  %j79 = load i64, ptr %j, align 8, !dbg !264
  %host_end80 = load i64, ptr %host_end, align 8, !dbg !264
  %lt81 = icmp slt i64 %j79, %host_end80, !dbg !264
  %lt.i6482 = zext i1 %lt81 to i64, !dbg !264
  %cond83 = trunc i64 %lt.i6482 to i1, !dbg !264
  br i1 %cond83, label %while.body77, label %while.end78, !dbg !264

while.body77:                                     ; preds = %while.cond76
  %url84 = load ptr, ptr %url, align 8, !dbg !265
  %v.i6485 = ptrtoint ptr %url84 to i64, !dbg !265
  %j86 = load i64, ptr %j, align 8, !dbg !265
  %chr87 = call i64 @byte_at(i64 %v.i6485, i64 %j86), !dbg !265
  %ch = alloca i64, align 8, !dbg !265
  store i64 %chr87, ptr %ch, align 8, !dbg !265
    #dbg_declare(ptr %ch, !234, !DIExpression(), !266)
  %ge88 = icmp sge i64 %chr87, 48, !dbg !265
  %ge.i6489 = zext i1 %ge88 to i64, !dbg !265
  %cond90 = trunc i64 %ge.i6489 to i1, !dbg !265
  br i1 %cond90, label %then91, label %else92, !dbg !265

while.end78:                                      ; preds = %while.cond76
  %digit_count106 = load i64, ptr %digit_count, align 8, !dbg !267
  %eq107 = icmp eq i64 %digit_count106, 0, !dbg !267
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !267
  %cond109 = trunc i64 %eq.i64108 to i1, !dbg !267
  br i1 %cond109, label %then110, label %else111, !dbg !267

then91:                                           ; preds = %while.body77
  %le = icmp sle i64 %chr87, 57, !dbg !265
  %le.i64 = zext i1 %le to i64, !dbg !265
  %cond94 = trunc i64 %le.i64 to i1, !dbg !265
  br i1 %cond94, label %then95, label %else96, !dbg !265

else92:                                           ; preds = %while.body77
  br label %merge93, !dbg !268

merge93:                                          ; preds = %else92, %merge97
  %ifval103 = phi i64 [ %ifval102, %merge97 ], [ 0, %else92 ], !dbg !268
  %j104 = load i64, ptr %j, align 8, !dbg !267
  %add105 = add i64 %j104, 1, !dbg !267
  store i64 %add105, ptr %j, align 8, !dbg !267
  br label %while.cond76, !dbg !267

then95:                                           ; preds = %then91
  %port98 = load i64, ptr %port, align 8, !dbg !269
  %mul = mul i64 %port98, 10, !dbg !269
  %sub = sub i64 %chr87, 48, !dbg !269
  %add99 = add i64 %mul, %sub, !dbg !269
  store i64 %add99, ptr %port, align 8, !dbg !269
  %digit_count100 = load i64, ptr %digit_count, align 8, !dbg !268
  %add101 = add i64 %digit_count100, 1, !dbg !268
  store i64 %add101, ptr %digit_count, align 8, !dbg !268
  br label %merge97, !dbg !268

else96:                                           ; preds = %then91
  br label %merge97, !dbg !268

merge97:                                          ; preds = %else96, %then95
  %ifval102 = phi i64 [ %add101, %then95 ], [ 0, %else96 ], !dbg !268
  br label %merge93, !dbg !268

then110:                                          ; preds = %while.end78
  %url113 = load ptr, ptr %url, align 8, !dbg !270
  %v.i64114 = ptrtoint ptr %url113 to i64, !dbg !270
  %a.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !270
  %call116 = call ptr @net_url_scheme(ptr %a.ptr115), !dbg !270
  %r.nat117 = ptrtoint ptr %call116 to i64, !dbg !270
  %scheme118 = alloca i64, align 8, !dbg !270
  store i64 %r.nat117, ptr %scheme118, align 8, !dbg !270
    #dbg_declare(ptr %scheme118, !235, !DIExpression(), !271)
  %a.ptr119 = inttoptr i64 %r.nat117 to ptr, !dbg !272
  %call120 = call i64 @net_default_port(ptr %a.ptr119), !dbg !272
  ret i64 %call120, !dbg !272

else111:                                          ; preds = %while.end78
  br label %merge112, !dbg !272

merge112:                                         ; preds = %else111
  %port121 = load i64, ptr %port, align 8, !dbg !273
  ret i64 %port121, !dbg !273
}

define i64 @net_default_port(ptr %0) !dbg !274 {
entry:
  %scheme = alloca ptr, align 8, !dbg !275
  store ptr %0, ptr %scheme, align 8, !dbg !275
  %scheme1 = load ptr, ptr %scheme, align 8, !dbg !275
  %v.i64 = ptrtoint ptr %scheme1 to i64, !dbg !275
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !275
  %cond = trunc i64 %streq to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

then:                                             ; preds = %entry
  ret i64 80, !dbg !280

else:                                             ; preds = %entry
  br label %merge, !dbg !280

merge:                                            ; preds = %else
  %scheme2 = load ptr, ptr %scheme, align 8, !dbg !280
  %v.i643 = ptrtoint ptr %scheme2 to i64, !dbg !280
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !280
  %cond5 = trunc i64 %streq4 to i1, !dbg !280
  br i1 %cond5, label %then6, label %else7, !dbg !280

then6:                                            ; preds = %merge
  ret i64 443, !dbg !281

else7:                                            ; preds = %merge
  br label %merge8, !dbg !281

merge8:                                           ; preds = %else7
  %scheme9 = load ptr, ptr %scheme, align 8, !dbg !281
  %v.i6410 = ptrtoint ptr %scheme9 to i64, !dbg !281
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !281
  %cond12 = trunc i64 %streq11 to i1, !dbg !281
  br i1 %cond12, label %then13, label %else14, !dbg !281

then13:                                           ; preds = %merge8
  ret i64 21, !dbg !282

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !282

merge15:                                          ; preds = %else14
  %scheme16 = load ptr, ptr %scheme, align 8, !dbg !282
  %v.i6417 = ptrtoint ptr %scheme16 to i64, !dbg !282
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !282
  %cond19 = trunc i64 %streq18 to i1, !dbg !282
  br i1 %cond19, label %then20, label %else21, !dbg !282

then20:                                           ; preds = %merge15
  ret i64 22, !dbg !283

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !283

merge22:                                          ; preds = %else21
  %scheme23 = load ptr, ptr %scheme, align 8, !dbg !283
  %v.i6424 = ptrtoint ptr %scheme23 to i64, !dbg !283
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !283
  %cond26 = trunc i64 %streq25 to i1, !dbg !283
  br i1 %cond26, label %then27, label %else28, !dbg !283

then27:                                           ; preds = %merge22
  ret i64 80, !dbg !284

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !284

merge29:                                          ; preds = %else28
  %scheme30 = load ptr, ptr %scheme, align 8, !dbg !284
  %v.i6431 = ptrtoint ptr %scheme30 to i64, !dbg !284
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !284
  %cond33 = trunc i64 %streq32 to i1, !dbg !284
  br i1 %cond33, label %then34, label %else35, !dbg !284

then34:                                           ; preds = %merge29
  ret i64 443, !dbg !285

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !285

merge36:                                          ; preds = %else35
  ret i64 -1, !dbg !286
}

define ptr @net_url_path(ptr %0) !dbg !287 {
entry:
  %url = alloca ptr, align 8, !dbg !273
  store ptr %0, ptr %url, align 8, !dbg !273
  %start = alloca i64, align 8, !dbg !294
  store i64 0, ptr %start, align 8, !dbg !294
    #dbg_declare(ptr %start, !289, !DIExpression(), !295)
  %url1 = load ptr, ptr %url, align 8, !dbg !296
  %v.i64 = ptrtoint ptr %url1 to i64, !dbg !296
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !296
  %call = call i64 @net_find_scheme_end(ptr %a.ptr), !dbg !296
  %scheme_end = alloca i64, align 8, !dbg !296
  store i64 %call, ptr %scheme_end, align 8, !dbg !296
    #dbg_declare(ptr %scheme_end, !290, !DIExpression(), !297)
  %ge = icmp sge i64 %call, 0, !dbg !296
  %ge.i64 = zext i1 %ge to i64, !dbg !296
  %cond = trunc i64 %ge.i64 to i1, !dbg !296
  br i1 %cond, label %then, label %else, !dbg !296

then:                                             ; preds = %entry
  %add = add i64 %call, 3, !dbg !298
  store i64 %add, ptr %start, align 8, !dbg !298
  br label %merge, !dbg !298

else:                                             ; preds = %entry
  br label %merge, !dbg !298

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !298
  %url2 = load ptr, ptr %url, align 8, !dbg !299
  %v.i643 = ptrtoint ptr %url2 to i64, !dbg !299
  %start4 = load i64, ptr %start, align 8, !dbg !299
  %a.ptr5 = inttoptr i64 %v.i643 to ptr, !dbg !299
  %call6 = call i64 @net_find_byte_from(ptr %a.ptr5, i64 47, i64 %start4), !dbg !299
  %slash = alloca i64, align 8, !dbg !299
  store i64 %call6, ptr %slash, align 8, !dbg !299
    #dbg_declare(ptr %slash, !291, !DIExpression(), !300)
  %lt = icmp slt i64 %call6, 0, !dbg !299
  %lt.i64 = zext i1 %lt to i64, !dbg !299
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !299
  br i1 %cond7, label %then8, label %else9, !dbg !299

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !301

else9:                                            ; preds = %merge
  br label %merge10, !dbg !301

merge10:                                          ; preds = %else9
  %end_pos = alloca i64, align 8, !dbg !302
  %url11 = load ptr, ptr %url, align 8, !dbg !302
  %v.i6412 = ptrtoint ptr %url11 to i64, !dbg !302
  %call13 = call i64 @len(i64 %v.i6412), !dbg !302
  store i64 %call13, ptr %end_pos, align 8, !dbg !302
    #dbg_declare(ptr %end_pos, !292, !DIExpression(), !303)
  %url14 = load ptr, ptr %url, align 8, !dbg !304
  %v.i6415 = ptrtoint ptr %url14 to i64, !dbg !304
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !304
  %call17 = call i64 @net_find_byte_from(ptr %a.ptr16, i64 63, i64 %call6), !dbg !304
  %qmark = alloca i64, align 8, !dbg !304
  store i64 %call17, ptr %qmark, align 8, !dbg !304
    #dbg_declare(ptr %qmark, !293, !DIExpression(), !305)
  %ge18 = icmp sge i64 %call17, 0, !dbg !304
  %ge.i6419 = zext i1 %ge18 to i64, !dbg !304
  %cond20 = trunc i64 %ge.i6419 to i1, !dbg !304
  br i1 %cond20, label %then21, label %else22, !dbg !304

then21:                                           ; preds = %merge10
  store i64 %call17, ptr %end_pos, align 8, !dbg !306
  br label %merge23, !dbg !306

else22:                                           ; preds = %merge10
  br label %merge23, !dbg !306

merge23:                                          ; preds = %else22, %then21
  %ifval24 = phi i64 [ %call17, %then21 ], [ 0, %else22 ], !dbg !306
  %url25 = load ptr, ptr %url, align 8, !dbg !307
  %v.i6426 = ptrtoint ptr %url25 to i64, !dbg !307
  %end_pos27 = load i64, ptr %end_pos, align 8, !dbg !307
  %call28 = call ptr @slice(i64 %v.i6426, i64 %call6, i64 %end_pos27), !dbg !307
  %r.nat = ptrtoint ptr %call28 to i64, !dbg !307
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !307
  ret ptr %ret.ptr, !dbg !307
}

define ptr @net_parse_host_port_host(ptr %0) !dbg !308 {
entry:
  %hostport = alloca ptr, align 8, !dbg !307
  store ptr %0, ptr %hostport, align 8, !dbg !307
  %hostport1 = load ptr, ptr %hostport, align 8, !dbg !311
  %v.i64 = ptrtoint ptr %hostport1 to i64, !dbg !311
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !311
  %call = call i64 @net_find_byte(ptr %a.ptr, i64 58), !dbg !311
  %colon = alloca i64, align 8, !dbg !311
  store i64 %call, ptr %colon, align 8, !dbg !311
    #dbg_declare(ptr %colon, !310, !DIExpression(), !312)
  %lt = icmp slt i64 %call, 0, !dbg !311
  %lt.i64 = zext i1 %lt to i64, !dbg !311
  %cond = trunc i64 %lt.i64 to i1, !dbg !311
  br i1 %cond, label %then, label %else, !dbg !311

then:                                             ; preds = %entry
  %hostport2 = load ptr, ptr %hostport, align 8, !dbg !313
  %v.i643 = ptrtoint ptr %hostport2 to i64, !dbg !313
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !313
  ret ptr %ret.ptr, !dbg !313

else:                                             ; preds = %entry
  br label %merge, !dbg !313

merge:                                            ; preds = %else
  %hostport4 = load ptr, ptr %hostport, align 8, !dbg !314
  %v.i645 = ptrtoint ptr %hostport4 to i64, !dbg !314
  %call6 = call ptr @slice(i64 %v.i645, i64 0, i64 %call), !dbg !314
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !314
  %ret.ptr7 = inttoptr i64 %r.nat to ptr, !dbg !314
  ret ptr %ret.ptr7, !dbg !314
}

define i64 @net_parse_host_port(ptr %0) !dbg !276 {
entry:
  %hostport = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %hostport, align 8, !dbg !314
  %hostport1 = load ptr, ptr %hostport, align 8, !dbg !315
  %v.i64 = ptrtoint ptr %hostport1 to i64, !dbg !315
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !315
  %call = call i64 @net_find_byte(ptr %a.ptr, i64 58), !dbg !315
  %colon = alloca i64, align 8, !dbg !315
  store i64 %call, ptr %colon, align 8, !dbg !315
    #dbg_declare(ptr %colon, !278, !DIExpression(), !316)
  %lt = icmp slt i64 %call, 0, !dbg !315
  %lt.i64 = zext i1 %lt to i64, !dbg !315
  %cond = trunc i64 %lt.i64 to i1, !dbg !315
  br i1 %cond, label %then, label %else, !dbg !315

then:                                             ; preds = %entry
  ret i64 -1, !dbg !317

else:                                             ; preds = %entry
  br label %merge, !dbg !317

merge:                                            ; preds = %else
  %hostport2 = load ptr, ptr %hostport, align 8, !dbg !318
  %v.i643 = ptrtoint ptr %hostport2 to i64, !dbg !318
  %add = add i64 %call, 1, !dbg !318
  %hostport4 = load ptr, ptr %hostport, align 8, !dbg !318
  %v.i645 = ptrtoint ptr %hostport4 to i64, !dbg !318
  %call6 = call i64 @len(i64 %v.i645), !dbg !318
  %call7 = call ptr @slice(i64 %v.i643, i64 %add, i64 %call6), !dbg !318
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !318
  %port_str = alloca i64, align 8, !dbg !318
  store i64 %r.nat, ptr %port_str, align 8, !dbg !318
    #dbg_declare(ptr %port_str, !279, !DIExpression(), !319)
  %a.ptr8 = inttoptr i64 %r.nat to ptr, !dbg !275
  %call9 = call i64 @net_parse_int(ptr %a.ptr8), !dbg !275
  ret i64 %call9, !dbg !275
}

declare i64 @str_eq(ptr, ptr)

define i1 @net_is_loopback(ptr %0) !dbg !320 {
entry:
  %addr = alloca ptr, align 8, !dbg !286
  store ptr %0, ptr %addr, align 8, !dbg !286
  %addr1 = load ptr, ptr %addr, align 8, !dbg !286
  %v.i64 = ptrtoint ptr %addr1 to i64, !dbg !286
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !286
  %call = call i1 @net_validate_ipv4(ptr %a.ptr), !dbg !286
  %p.nat = zext i1 %call to i64, !dbg !286
  %eq = icmp eq i64 %p.nat, 0, !dbg !286
  %eq.i64 = zext i1 %eq to i64, !dbg !286
  %cond = trunc i64 %eq.i64 to i1, !dbg !286
  br i1 %cond, label %then, label %else, !dbg !286

then:                                             ; preds = %entry
  ret i1 false, !dbg !324

else:                                             ; preds = %entry
  br label %merge, !dbg !324

merge:                                            ; preds = %else
  %addr2 = load ptr, ptr %addr, align 8, !dbg !325
  %v.i643 = ptrtoint ptr %addr2 to i64, !dbg !325
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !325
  %call5 = call i64 @net_find_byte(ptr %a.ptr4, i64 46), !dbg !325
  %dot = alloca i64, align 8, !dbg !325
  store i64 %call5, ptr %dot, align 8, !dbg !325
    #dbg_declare(ptr %dot, !322, !DIExpression(), !326)
  %lt = icmp slt i64 %call5, 0, !dbg !325
  %lt.i64 = zext i1 %lt to i64, !dbg !325
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !325
  br i1 %cond6, label %then7, label %else8, !dbg !325

then7:                                            ; preds = %merge
  ret i1 false, !dbg !327

else8:                                            ; preds = %merge
  br label %merge9, !dbg !327

merge9:                                           ; preds = %else8
  %addr10 = load ptr, ptr %addr, align 8, !dbg !328
  %v.i6411 = ptrtoint ptr %addr10 to i64, !dbg !328
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !328
  %call13 = call i64 @net_parse_octet(ptr %a.ptr12, i64 0, i64 %call5), !dbg !328
  %first = alloca i64, align 8, !dbg !328
  store i64 %call13, ptr %first, align 8, !dbg !328
    #dbg_declare(ptr %first, !323, !DIExpression(), !329)
  %eq14 = icmp eq i64 %call13, 127, !dbg !328
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !328
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !328
  br i1 %cond16, label %then17, label %else18, !dbg !328

then17:                                           ; preds = %merge9
  ret i1 true, !dbg !330

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !330

merge19:                                          ; preds = %else18
  ret i1 false, !dbg !331
}

define i1 @net_is_private(ptr %0) !dbg !332 {
entry:
  %addr = alloca ptr, align 8, !dbg !331
  store ptr %0, ptr %addr, align 8, !dbg !331
  %addr1 = load ptr, ptr %addr, align 8, !dbg !331
  %v.i64 = ptrtoint ptr %addr1 to i64, !dbg !331
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !331
  %call = call i1 @net_validate_ipv4(ptr %a.ptr), !dbg !331
  %p.nat = zext i1 %call to i64, !dbg !331
  %eq = icmp eq i64 %p.nat, 0, !dbg !331
  %eq.i64 = zext i1 %eq to i64, !dbg !331
  %cond = trunc i64 %eq.i64 to i1, !dbg !331
  br i1 %cond, label %then, label %else, !dbg !331

then:                                             ; preds = %entry
  ret i1 false, !dbg !335

else:                                             ; preds = %entry
  br label %merge, !dbg !335

merge:                                            ; preds = %else
  %addr2 = load ptr, ptr %addr, align 8, !dbg !336
  %v.i643 = ptrtoint ptr %addr2 to i64, !dbg !336
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !336
  %call5 = call i64 @net_ipv4_to_u32(ptr %a.ptr4), !dbg !336
  %ip = alloca i64, align 8, !dbg !336
  store i64 %call5, ptr %ip, align 8, !dbg !336
    #dbg_declare(ptr %ip, !334, !DIExpression(), !337)
  %ge = icmp sge i64 %call5, 167772160, !dbg !336
  %ge.i64 = zext i1 %ge to i64, !dbg !336
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !336
  br i1 %cond6, label %then7, label %else8, !dbg !336

then7:                                            ; preds = %merge
  %le = icmp sle i64 %call5, 184549375, !dbg !336
  %le.i64 = zext i1 %le to i64, !dbg !336
  %cond10 = trunc i64 %le.i64 to i1, !dbg !336
  br i1 %cond10, label %then11, label %else12, !dbg !336

else8:                                            ; preds = %merge
  br label %merge9, !dbg !338

merge9:                                           ; preds = %else8, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else8 ], !dbg !338
  %ge14 = icmp sge i64 %call5, 2886729728, !dbg !338
  %ge.i6415 = zext i1 %ge14 to i64, !dbg !338
  %cond16 = trunc i64 %ge.i6415 to i1, !dbg !338
  br i1 %cond16, label %then17, label %else18, !dbg !338

then11:                                           ; preds = %then7
  ret i1 true, !dbg !338

else12:                                           ; preds = %then7
  br label %merge13, !dbg !338

merge13:                                          ; preds = %else12
  br label %merge9, !dbg !338

then17:                                           ; preds = %merge9
  %le20 = icmp sle i64 %call5, 2887778303, !dbg !338
  %le.i6421 = zext i1 %le20 to i64, !dbg !338
  %cond22 = trunc i64 %le.i6421 to i1, !dbg !338
  br i1 %cond22, label %then23, label %else24, !dbg !338

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !339

merge19:                                          ; preds = %else18, %merge25
  %ifval26 = phi i64 [ 0, %merge25 ], [ 0, %else18 ], !dbg !339
  %ge27 = icmp sge i64 %call5, 3232235520, !dbg !339
  %ge.i6428 = zext i1 %ge27 to i64, !dbg !339
  %cond29 = trunc i64 %ge.i6428 to i1, !dbg !339
  br i1 %cond29, label %then30, label %else31, !dbg !339

then23:                                           ; preds = %then17
  ret i1 true, !dbg !339

else24:                                           ; preds = %then17
  br label %merge25, !dbg !339

merge25:                                          ; preds = %else24
  br label %merge19, !dbg !339

then30:                                           ; preds = %merge19
  %le33 = icmp sle i64 %call5, 3232301055, !dbg !339
  %le.i6434 = zext i1 %le33 to i64, !dbg !339
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !339
  br i1 %cond35, label %then36, label %else37, !dbg !339

else31:                                           ; preds = %merge19
  br label %merge32, !dbg !340

merge32:                                          ; preds = %else31, %merge38
  %ifval39 = phi i64 [ 0, %merge38 ], [ 0, %else31 ], !dbg !340
  ret i1 false, !dbg !341

then36:                                           ; preds = %then30
  ret i1 true, !dbg !340

else37:                                           ; preds = %then30
  br label %merge38, !dbg !340

merge38:                                          ; preds = %else37
  br label %merge32, !dbg !340
}

define i1 @net_is_valid_port(i64 %0) !dbg !342 {
entry:
  %port = alloca i64, align 8, !dbg !341
  store i64 %0, ptr %port, align 8, !dbg !341
  %port1 = load i64, ptr %port, align 8, !dbg !341
  %lt = icmp slt i64 %port1, 1, !dbg !341
  %lt.i64 = zext i1 %lt to i64, !dbg !341
  %cond = trunc i64 %lt.i64 to i1, !dbg !341
  br i1 %cond, label %then, label %else, !dbg !341

then:                                             ; preds = %entry
  ret i1 false, !dbg !343

else:                                             ; preds = %entry
  br label %merge, !dbg !343

merge:                                            ; preds = %else
  %port2 = load i64, ptr %port, align 8, !dbg !343
  %gt = icmp sgt i64 %port2, 65535, !dbg !343
  %gt.i64 = zext i1 %gt to i64, !dbg !343
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !343
  br i1 %cond3, label %then4, label %else5, !dbg !343

then4:                                            ; preds = %merge
  ret i1 false, !dbg !344

else5:                                            ; preds = %merge
  br label %merge6, !dbg !344

merge6:                                           ; preds = %else5
  ret i1 true, !dbg !345
}

define internal i1 @net_is_unreserved(i64 %0) !dbg !346 {
entry:
  %c = alloca i64, align 8, !dbg !345
  store i64 %0, ptr %c, align 8, !dbg !345
  %c1 = load i64, ptr %c, align 8, !dbg !345
  %ge = icmp sge i64 %c1, 65, !dbg !345
  %ge.i64 = zext i1 %ge to i64, !dbg !345
  %cond = trunc i64 %ge.i64 to i1, !dbg !345
  br i1 %cond, label %then, label %else, !dbg !345

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !345
  %le = icmp sle i64 %c2, 90, !dbg !345
  %le.i64 = zext i1 %le to i64, !dbg !345
  %cond3 = trunc i64 %le.i64 to i1, !dbg !345
  br i1 %cond3, label %then4, label %else5, !dbg !345

else:                                             ; preds = %entry
  br label %merge, !dbg !347

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !347
  %c7 = load i64, ptr %c, align 8, !dbg !347
  %ge8 = icmp sge i64 %c7, 97, !dbg !347
  %ge.i649 = zext i1 %ge8 to i64, !dbg !347
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !347
  br i1 %cond10, label %then11, label %else12, !dbg !347

then4:                                            ; preds = %then
  ret i1 true, !dbg !347

else5:                                            ; preds = %then
  br label %merge6, !dbg !347

merge6:                                           ; preds = %else5
  br label %merge, !dbg !347

then11:                                           ; preds = %merge
  %c14 = load i64, ptr %c, align 8, !dbg !347
  %le15 = icmp sle i64 %c14, 122, !dbg !347
  %le.i6416 = zext i1 %le15 to i64, !dbg !347
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !347
  br i1 %cond17, label %then18, label %else19, !dbg !347

else12:                                           ; preds = %merge
  br label %merge13, !dbg !348

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !348
  %c22 = load i64, ptr %c, align 8, !dbg !348
  %ge23 = icmp sge i64 %c22, 48, !dbg !348
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !348
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !348
  br i1 %cond25, label %then26, label %else27, !dbg !348

then18:                                           ; preds = %then11
  ret i1 true, !dbg !348

else19:                                           ; preds = %then11
  br label %merge20, !dbg !348

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !348

then26:                                           ; preds = %merge13
  %c29 = load i64, ptr %c, align 8, !dbg !348
  %le30 = icmp sle i64 %c29, 57, !dbg !348
  %le.i6431 = zext i1 %le30 to i64, !dbg !348
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !348
  br i1 %cond32, label %then33, label %else34, !dbg !348

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !349

merge28:                                          ; preds = %else27, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else27 ], !dbg !349
  %c37 = load i64, ptr %c, align 8, !dbg !349
  %eq = icmp eq i64 %c37, 45, !dbg !349
  %eq.i64 = zext i1 %eq to i64, !dbg !349
  %cond38 = trunc i64 %eq.i64 to i1, !dbg !349
  br i1 %cond38, label %then39, label %else40, !dbg !349

then33:                                           ; preds = %then26
  ret i1 true, !dbg !349

else34:                                           ; preds = %then26
  br label %merge35, !dbg !349

merge35:                                          ; preds = %else34
  br label %merge28, !dbg !349

then39:                                           ; preds = %merge28
  ret i1 true, !dbg !350

else40:                                           ; preds = %merge28
  br label %merge41, !dbg !350

merge41:                                          ; preds = %else40
  %c42 = load i64, ptr %c, align 8, !dbg !350
  %eq43 = icmp eq i64 %c42, 95, !dbg !350
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !350
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !350
  br i1 %cond45, label %then46, label %else47, !dbg !350

then46:                                           ; preds = %merge41
  ret i1 true, !dbg !351

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !351

merge48:                                          ; preds = %else47
  %c49 = load i64, ptr %c, align 8, !dbg !351
  %eq50 = icmp eq i64 %c49, 46, !dbg !351
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !351
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !351
  br i1 %cond52, label %then53, label %else54, !dbg !351

then53:                                           ; preds = %merge48
  ret i1 true, !dbg !352

else54:                                           ; preds = %merge48
  br label %merge55, !dbg !352

merge55:                                          ; preds = %else54
  %c56 = load i64, ptr %c, align 8, !dbg !352
  %eq57 = icmp eq i64 %c56, 126, !dbg !352
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !352
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !352
  br i1 %cond59, label %then60, label %else61, !dbg !352

then60:                                           ; preds = %merge55
  ret i1 true, !dbg !353

else61:                                           ; preds = %merge55
  br label %merge62, !dbg !353

merge62:                                          ; preds = %else61
  ret i1 false, !dbg !354
}

define internal ptr @net_byte_to_hex(i64 %0) !dbg !355 {
entry:
  %c = alloca i64, align 8, !dbg !354
  store i64 %0, ptr %c, align 8, !dbg !354
  %hex = alloca i64, align 8, !dbg !361
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %hex, align 8, !dbg !361
    #dbg_declare(ptr %hex, !357, !DIExpression(), !362)
  %c1 = load i64, ptr %c, align 8, !dbg !363
  %div = sdiv i64 %c1, 16, !dbg !363
  %c2 = load i64, ptr %c, align 8, !dbg !363
  %div3 = sdiv i64 %c2, 16, !dbg !363
  %add = add i64 %div3, 1, !dbg !363
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %div, i64 %add), !dbg !363
  %r.nat = ptrtoint ptr %call to i64, !dbg !363
  %hi = alloca i64, align 8, !dbg !363
  store i64 %r.nat, ptr %hi, align 8, !dbg !363
    #dbg_declare(ptr %hi, !358, !DIExpression(), !364)
  %c4 = load i64, ptr %c, align 8, !dbg !365
  %rem = srem i64 %c4, 16, !dbg !365
  %c5 = load i64, ptr %c, align 8, !dbg !365
  %rem6 = srem i64 %c5, 16, !dbg !365
  %add7 = add i64 %rem6, 1, !dbg !365
  %call8 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %rem, i64 %add7), !dbg !365
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !365
  %lo = alloca i64, align 8, !dbg !365
  store i64 %r.nat9, ptr %lo, align 8, !dbg !365
    #dbg_declare(ptr %lo, !359, !DIExpression(), !366)
  %r = alloca ptr, align 8, !dbg !367
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %r, align 8, !dbg !367
    #dbg_declare(ptr %r, !360, !DIExpression(), !368)
  %r10 = load ptr, ptr %r, align 8, !dbg !369
  %v.i64 = ptrtoint ptr %r10 to i64, !dbg !369
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !369
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !369
  %call12 = call ptr @net_scat(ptr %a.ptr, ptr %a.ptr11), !dbg !369
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !369
  store i64 %r.nat13, ptr %r, align 8, !dbg !369
  %r14 = load ptr, ptr %r, align 8, !dbg !370
  %v.i6415 = ptrtoint ptr %r14 to i64, !dbg !370
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !370
  %a.ptr17 = inttoptr i64 %r.nat9 to ptr, !dbg !370
  %call18 = call ptr @net_scat(ptr %a.ptr16, ptr %a.ptr17), !dbg !370
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !370
  store i64 %r.nat19, ptr %r, align 8, !dbg !370
  %r20 = load ptr, ptr %r, align 8, !dbg !371
  %v.i6421 = ptrtoint ptr %r20 to i64, !dbg !371
  %ret.ptr = inttoptr i64 %v.i6421 to ptr, !dbg !371
  ret ptr %ret.ptr, !dbg !371
}

define internal i64 @net_hex_value(i64 %0) !dbg !372 {
entry:
  %c = alloca i64, align 8, !dbg !371
  store i64 %0, ptr %c, align 8, !dbg !371
  %c1 = load i64, ptr %c, align 8, !dbg !371
  %ge = icmp sge i64 %c1, 48, !dbg !371
  %ge.i64 = zext i1 %ge to i64, !dbg !371
  %cond = trunc i64 %ge.i64 to i1, !dbg !371
  br i1 %cond, label %then, label %else, !dbg !371

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !371
  %le = icmp sle i64 %c2, 57, !dbg !371
  %le.i64 = zext i1 %le to i64, !dbg !371
  %cond3 = trunc i64 %le.i64 to i1, !dbg !371
  br i1 %cond3, label %then4, label %else5, !dbg !371

else:                                             ; preds = %entry
  br label %merge, !dbg !373

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !373
  %c8 = load i64, ptr %c, align 8, !dbg !373
  %ge9 = icmp sge i64 %c8, 65, !dbg !373
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !373
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !373
  br i1 %cond11, label %then12, label %else13, !dbg !373

then4:                                            ; preds = %then
  %c7 = load i64, ptr %c, align 8, !dbg !373
  %sub = sub i64 %c7, 48, !dbg !373
  ret i64 %sub, !dbg !373

else5:                                            ; preds = %then
  br label %merge6, !dbg !373

merge6:                                           ; preds = %else5
  br label %merge, !dbg !373

then12:                                           ; preds = %merge
  %c15 = load i64, ptr %c, align 8, !dbg !373
  %le16 = icmp sle i64 %c15, 70, !dbg !373
  %le.i6417 = zext i1 %le16 to i64, !dbg !373
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !373
  br i1 %cond18, label %then19, label %else20, !dbg !373

else13:                                           ; preds = %merge
  br label %merge14, !dbg !374

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !374
  %c25 = load i64, ptr %c, align 8, !dbg !374
  %ge26 = icmp sge i64 %c25, 97, !dbg !374
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !374
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !374
  br i1 %cond28, label %then29, label %else30, !dbg !374

then19:                                           ; preds = %then12
  %c22 = load i64, ptr %c, align 8, !dbg !374
  %sub23 = sub i64 %c22, 55, !dbg !374
  ret i64 %sub23, !dbg !374

else20:                                           ; preds = %then12
  br label %merge21, !dbg !374

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !374

then29:                                           ; preds = %merge14
  %c32 = load i64, ptr %c, align 8, !dbg !374
  %le33 = icmp sle i64 %c32, 102, !dbg !374
  %le.i6434 = zext i1 %le33 to i64, !dbg !374
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !374
  br i1 %cond35, label %then36, label %else37, !dbg !374

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !375

merge31:                                          ; preds = %else30, %merge38
  %ifval41 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !375
  ret i64 -1, !dbg !376

then36:                                           ; preds = %then29
  %c39 = load i64, ptr %c, align 8, !dbg !375
  %sub40 = sub i64 %c39, 87, !dbg !375
  ret i64 %sub40, !dbg !375

else37:                                           ; preds = %then29
  br label %merge38, !dbg !375

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !375
}

define internal ptr @net_byte_to_char(i64 %0) !dbg !377 {
entry:
  %b = alloca i64, align 8, !dbg !376
  store i64 %0, ptr %b, align 8, !dbg !376
  %lower = alloca i64, align 8, !dbg !382
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %lower, align 8, !dbg !382
    #dbg_declare(ptr %lower, !379, !DIExpression(), !383)
  %b1 = load i64, ptr %b, align 8, !dbg !382
  %ge = icmp sge i64 %b1, 97, !dbg !382
  %ge.i64 = zext i1 %ge to i64, !dbg !382
  %cond = trunc i64 %ge.i64 to i1, !dbg !382
  br i1 %cond, label %then, label %else, !dbg !382

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !382
  %le = icmp sle i64 %b2, 122, !dbg !382
  %le.i64 = zext i1 %le to i64, !dbg !382
  %cond3 = trunc i64 %le.i64 to i1, !dbg !382
  br i1 %cond3, label %then4, label %else5, !dbg !382

else:                                             ; preds = %entry
  br label %merge, !dbg !384

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !384
  %upper = alloca i64, align 8, !dbg !385
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %upper, align 8, !dbg !385
    #dbg_declare(ptr %upper, !380, !DIExpression(), !386)
  %b10 = load i64, ptr %b, align 8, !dbg !385
  %ge11 = icmp sge i64 %b10, 65, !dbg !385
  %ge.i6412 = zext i1 %ge11 to i64, !dbg !385
  %cond13 = trunc i64 %ge.i6412 to i1, !dbg !385
  br i1 %cond13, label %then14, label %else15, !dbg !385

then4:                                            ; preds = %then
  %b7 = load i64, ptr %b, align 8, !dbg !384
  %sub = sub i64 %b7, 97, !dbg !384
  %b8 = load i64, ptr %b, align 8, !dbg !384
  %sub9 = sub i64 %b8, 97, !dbg !384
  %add = add i64 %sub9, 1, !dbg !384
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %sub, i64 %add), !dbg !384
  %r.nat = ptrtoint ptr %call to i64, !dbg !384
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !384
  ret ptr %ret.ptr, !dbg !384

else5:                                            ; preds = %then
  br label %merge6, !dbg !384

merge6:                                           ; preds = %else5
  br label %merge, !dbg !384

then14:                                           ; preds = %merge
  %b17 = load i64, ptr %b, align 8, !dbg !385
  %le18 = icmp sle i64 %b17, 90, !dbg !385
  %le.i6419 = zext i1 %le18 to i64, !dbg !385
  %cond20 = trunc i64 %le.i6419 to i1, !dbg !385
  br i1 %cond20, label %then21, label %else22, !dbg !385

else15:                                           ; preds = %merge
  br label %merge16, !dbg !387

merge16:                                          ; preds = %else15, %merge23
  %ifval32 = phi i64 [ 0, %merge23 ], [ 0, %else15 ], !dbg !387
  %digs = alloca i64, align 8, !dbg !388
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %digs, align 8, !dbg !388
    #dbg_declare(ptr %digs, !381, !DIExpression(), !389)
  %b33 = load i64, ptr %b, align 8, !dbg !388
  %ge34 = icmp sge i64 %b33, 48, !dbg !388
  %ge.i6435 = zext i1 %ge34 to i64, !dbg !388
  %cond36 = trunc i64 %ge.i6435 to i1, !dbg !388
  br i1 %cond36, label %then37, label %else38, !dbg !388

then21:                                           ; preds = %then14
  %b24 = load i64, ptr %b, align 8, !dbg !387
  %sub25 = sub i64 %b24, 65, !dbg !387
  %b26 = load i64, ptr %b, align 8, !dbg !387
  %sub27 = sub i64 %b26, 65, !dbg !387
  %add28 = add i64 %sub27, 1, !dbg !387
  %call29 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %sub25, i64 %add28), !dbg !387
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !387
  %ret.ptr31 = inttoptr i64 %r.nat30 to ptr, !dbg !387
  ret ptr %ret.ptr31, !dbg !387

else22:                                           ; preds = %then14
  br label %merge23, !dbg !387

merge23:                                          ; preds = %else22
  br label %merge16, !dbg !387

then37:                                           ; preds = %merge16
  %b40 = load i64, ptr %b, align 8, !dbg !388
  %le41 = icmp sle i64 %b40, 57, !dbg !388
  %le.i6442 = zext i1 %le41 to i64, !dbg !388
  %cond43 = trunc i64 %le.i6442 to i1, !dbg !388
  br i1 %cond43, label %then44, label %else45, !dbg !388

else38:                                           ; preds = %merge16
  br label %merge39, !dbg !390

merge39:                                          ; preds = %else38, %merge46
  %ifval55 = phi i64 [ 0, %merge46 ], [ 0, %else38 ], !dbg !390
  %b56 = load i64, ptr %b, align 8, !dbg !390
  %eq = icmp eq i64 %b56, 32, !dbg !390
  %eq.i64 = zext i1 %eq to i64, !dbg !390
  %cond57 = trunc i64 %eq.i64 to i1, !dbg !390
  br i1 %cond57, label %then58, label %else59, !dbg !390

then44:                                           ; preds = %then37
  %b47 = load i64, ptr %b, align 8, !dbg !390
  %sub48 = sub i64 %b47, 48, !dbg !390
  %b49 = load i64, ptr %b, align 8, !dbg !390
  %sub50 = sub i64 %b49, 48, !dbg !390
  %add51 = add i64 %sub50, 1, !dbg !390
  %call52 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %sub48, i64 %add51), !dbg !390
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !390
  %ret.ptr54 = inttoptr i64 %r.nat53 to ptr, !dbg !390
  ret ptr %ret.ptr54, !dbg !390

else45:                                           ; preds = %then37
  br label %merge46, !dbg !390

merge46:                                          ; preds = %else45
  br label %merge39, !dbg !390

then58:                                           ; preds = %merge39
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !391

else59:                                           ; preds = %merge39
  br label %merge60, !dbg !391

merge60:                                          ; preds = %else59
  %b61 = load i64, ptr %b, align 8, !dbg !391
  %eq62 = icmp eq i64 %b61, 33, !dbg !391
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !391
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !391
  br i1 %cond64, label %then65, label %else66, !dbg !391

then65:                                           ; preds = %merge60
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !392

else66:                                           ; preds = %merge60
  br label %merge67, !dbg !392

merge67:                                          ; preds = %else66
  %b68 = load i64, ptr %b, align 8, !dbg !392
  %eq69 = icmp eq i64 %b68, 34, !dbg !392
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !392
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !392
  br i1 %cond71, label %then72, label %else73, !dbg !392

then72:                                           ; preds = %merge67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !393

else73:                                           ; preds = %merge67
  br label %merge74, !dbg !393

merge74:                                          ; preds = %else73
  %b75 = load i64, ptr %b, align 8, !dbg !393
  %eq76 = icmp eq i64 %b75, 35, !dbg !393
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !393
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !393
  br i1 %cond78, label %then79, label %else80, !dbg !393

then79:                                           ; preds = %merge74
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !394

else80:                                           ; preds = %merge74
  br label %merge81, !dbg !394

merge81:                                          ; preds = %else80
  %b82 = load i64, ptr %b, align 8, !dbg !394
  %eq83 = icmp eq i64 %b82, 36, !dbg !394
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !394
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !394
  br i1 %cond85, label %then86, label %else87, !dbg !394

then86:                                           ; preds = %merge81
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !395

else87:                                           ; preds = %merge81
  br label %merge88, !dbg !395

merge88:                                          ; preds = %else87
  %b89 = load i64, ptr %b, align 8, !dbg !395
  %eq90 = icmp eq i64 %b89, 37, !dbg !395
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !395
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !395
  br i1 %cond92, label %then93, label %else94, !dbg !395

then93:                                           ; preds = %merge88
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !396

else94:                                           ; preds = %merge88
  br label %merge95, !dbg !396

merge95:                                          ; preds = %else94
  %b96 = load i64, ptr %b, align 8, !dbg !396
  %eq97 = icmp eq i64 %b96, 38, !dbg !396
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !396
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !396
  br i1 %cond99, label %then100, label %else101, !dbg !396

then100:                                          ; preds = %merge95
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !397

else101:                                          ; preds = %merge95
  br label %merge102, !dbg !397

merge102:                                         ; preds = %else101
  %b103 = load i64, ptr %b, align 8, !dbg !397
  %eq104 = icmp eq i64 %b103, 39, !dbg !397
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !397
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !397
  br i1 %cond106, label %then107, label %else108, !dbg !397

then107:                                          ; preds = %merge102
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !398

else108:                                          ; preds = %merge102
  br label %merge109, !dbg !398

merge109:                                         ; preds = %else108
  %b110 = load i64, ptr %b, align 8, !dbg !398
  %eq111 = icmp eq i64 %b110, 40, !dbg !398
  %eq.i64112 = zext i1 %eq111 to i64, !dbg !398
  %cond113 = trunc i64 %eq.i64112 to i1, !dbg !398
  br i1 %cond113, label %then114, label %else115, !dbg !398

then114:                                          ; preds = %merge109
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !399

else115:                                          ; preds = %merge109
  br label %merge116, !dbg !399

merge116:                                         ; preds = %else115
  %b117 = load i64, ptr %b, align 8, !dbg !399
  %eq118 = icmp eq i64 %b117, 41, !dbg !399
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !399
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !399
  br i1 %cond120, label %then121, label %else122, !dbg !399

then121:                                          ; preds = %merge116
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !400

else122:                                          ; preds = %merge116
  br label %merge123, !dbg !400

merge123:                                         ; preds = %else122
  %b124 = load i64, ptr %b, align 8, !dbg !400
  %eq125 = icmp eq i64 %b124, 42, !dbg !400
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !400
  %cond127 = trunc i64 %eq.i64126 to i1, !dbg !400
  br i1 %cond127, label %then128, label %else129, !dbg !400

then128:                                          ; preds = %merge123
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !401

else129:                                          ; preds = %merge123
  br label %merge130, !dbg !401

merge130:                                         ; preds = %else129
  %b131 = load i64, ptr %b, align 8, !dbg !401
  %eq132 = icmp eq i64 %b131, 43, !dbg !401
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !401
  %cond134 = trunc i64 %eq.i64133 to i1, !dbg !401
  br i1 %cond134, label %then135, label %else136, !dbg !401

then135:                                          ; preds = %merge130
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !402

else136:                                          ; preds = %merge130
  br label %merge137, !dbg !402

merge137:                                         ; preds = %else136
  %b138 = load i64, ptr %b, align 8, !dbg !402
  %eq139 = icmp eq i64 %b138, 44, !dbg !402
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !402
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !402
  br i1 %cond141, label %then142, label %else143, !dbg !402

then142:                                          ; preds = %merge137
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !403

else143:                                          ; preds = %merge137
  br label %merge144, !dbg !403

merge144:                                         ; preds = %else143
  %b145 = load i64, ptr %b, align 8, !dbg !403
  %eq146 = icmp eq i64 %b145, 45, !dbg !403
  %eq.i64147 = zext i1 %eq146 to i64, !dbg !403
  %cond148 = trunc i64 %eq.i64147 to i1, !dbg !403
  br i1 %cond148, label %then149, label %else150, !dbg !403

then149:                                          ; preds = %merge144
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !404

else150:                                          ; preds = %merge144
  br label %merge151, !dbg !404

merge151:                                         ; preds = %else150
  %b152 = load i64, ptr %b, align 8, !dbg !404
  %eq153 = icmp eq i64 %b152, 46, !dbg !404
  %eq.i64154 = zext i1 %eq153 to i64, !dbg !404
  %cond155 = trunc i64 %eq.i64154 to i1, !dbg !404
  br i1 %cond155, label %then156, label %else157, !dbg !404

then156:                                          ; preds = %merge151
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !405

else157:                                          ; preds = %merge151
  br label %merge158, !dbg !405

merge158:                                         ; preds = %else157
  %b159 = load i64, ptr %b, align 8, !dbg !405
  %eq160 = icmp eq i64 %b159, 47, !dbg !405
  %eq.i64161 = zext i1 %eq160 to i64, !dbg !405
  %cond162 = trunc i64 %eq.i64161 to i1, !dbg !405
  br i1 %cond162, label %then163, label %else164, !dbg !405

then163:                                          ; preds = %merge158
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !406

else164:                                          ; preds = %merge158
  br label %merge165, !dbg !406

merge165:                                         ; preds = %else164
  %b166 = load i64, ptr %b, align 8, !dbg !406
  %eq167 = icmp eq i64 %b166, 58, !dbg !406
  %eq.i64168 = zext i1 %eq167 to i64, !dbg !406
  %cond169 = trunc i64 %eq.i64168 to i1, !dbg !406
  br i1 %cond169, label %then170, label %else171, !dbg !406

then170:                                          ; preds = %merge165
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !407

else171:                                          ; preds = %merge165
  br label %merge172, !dbg !407

merge172:                                         ; preds = %else171
  %b173 = load i64, ptr %b, align 8, !dbg !407
  %eq174 = icmp eq i64 %b173, 59, !dbg !407
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !407
  %cond176 = trunc i64 %eq.i64175 to i1, !dbg !407
  br i1 %cond176, label %then177, label %else178, !dbg !407

then177:                                          ; preds = %merge172
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !408

else178:                                          ; preds = %merge172
  br label %merge179, !dbg !408

merge179:                                         ; preds = %else178
  %b180 = load i64, ptr %b, align 8, !dbg !408
  %eq181 = icmp eq i64 %b180, 60, !dbg !408
  %eq.i64182 = zext i1 %eq181 to i64, !dbg !408
  %cond183 = trunc i64 %eq.i64182 to i1, !dbg !408
  br i1 %cond183, label %then184, label %else185, !dbg !408

then184:                                          ; preds = %merge179
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !409

else185:                                          ; preds = %merge179
  br label %merge186, !dbg !409

merge186:                                         ; preds = %else185
  %b187 = load i64, ptr %b, align 8, !dbg !409
  %eq188 = icmp eq i64 %b187, 61, !dbg !409
  %eq.i64189 = zext i1 %eq188 to i64, !dbg !409
  %cond190 = trunc i64 %eq.i64189 to i1, !dbg !409
  br i1 %cond190, label %then191, label %else192, !dbg !409

then191:                                          ; preds = %merge186
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !410

else192:                                          ; preds = %merge186
  br label %merge193, !dbg !410

merge193:                                         ; preds = %else192
  %b194 = load i64, ptr %b, align 8, !dbg !410
  %eq195 = icmp eq i64 %b194, 62, !dbg !410
  %eq.i64196 = zext i1 %eq195 to i64, !dbg !410
  %cond197 = trunc i64 %eq.i64196 to i1, !dbg !410
  br i1 %cond197, label %then198, label %else199, !dbg !410

then198:                                          ; preds = %merge193
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !411

else199:                                          ; preds = %merge193
  br label %merge200, !dbg !411

merge200:                                         ; preds = %else199
  %b201 = load i64, ptr %b, align 8, !dbg !411
  %eq202 = icmp eq i64 %b201, 63, !dbg !411
  %eq.i64203 = zext i1 %eq202 to i64, !dbg !411
  %cond204 = trunc i64 %eq.i64203 to i1, !dbg !411
  br i1 %cond204, label %then205, label %else206, !dbg !411

then205:                                          ; preds = %merge200
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !412

else206:                                          ; preds = %merge200
  br label %merge207, !dbg !412

merge207:                                         ; preds = %else206
  %b208 = load i64, ptr %b, align 8, !dbg !412
  %eq209 = icmp eq i64 %b208, 64, !dbg !412
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !412
  %cond211 = trunc i64 %eq.i64210 to i1, !dbg !412
  br i1 %cond211, label %then212, label %else213, !dbg !412

then212:                                          ; preds = %merge207
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !413

else213:                                          ; preds = %merge207
  br label %merge214, !dbg !413

merge214:                                         ; preds = %else213
  %b215 = load i64, ptr %b, align 8, !dbg !413
  %eq216 = icmp eq i64 %b215, 91, !dbg !413
  %eq.i64217 = zext i1 %eq216 to i64, !dbg !413
  %cond218 = trunc i64 %eq.i64217 to i1, !dbg !413
  br i1 %cond218, label %then219, label %else220, !dbg !413

then219:                                          ; preds = %merge214
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !414

else220:                                          ; preds = %merge214
  br label %merge221, !dbg !414

merge221:                                         ; preds = %else220
  %b222 = load i64, ptr %b, align 8, !dbg !414
  %eq223 = icmp eq i64 %b222, 92, !dbg !414
  %eq.i64224 = zext i1 %eq223 to i64, !dbg !414
  %cond225 = trunc i64 %eq.i64224 to i1, !dbg !414
  br i1 %cond225, label %then226, label %else227, !dbg !414

then226:                                          ; preds = %merge221
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !415

else227:                                          ; preds = %merge221
  br label %merge228, !dbg !415

merge228:                                         ; preds = %else227
  %b229 = load i64, ptr %b, align 8, !dbg !415
  %eq230 = icmp eq i64 %b229, 93, !dbg !415
  %eq.i64231 = zext i1 %eq230 to i64, !dbg !415
  %cond232 = trunc i64 %eq.i64231 to i1, !dbg !415
  br i1 %cond232, label %then233, label %else234, !dbg !415

then233:                                          ; preds = %merge228
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !416

else234:                                          ; preds = %merge228
  br label %merge235, !dbg !416

merge235:                                         ; preds = %else234
  %b236 = load i64, ptr %b, align 8, !dbg !416
  %eq237 = icmp eq i64 %b236, 94, !dbg !416
  %eq.i64238 = zext i1 %eq237 to i64, !dbg !416
  %cond239 = trunc i64 %eq.i64238 to i1, !dbg !416
  br i1 %cond239, label %then240, label %else241, !dbg !416

then240:                                          ; preds = %merge235
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !417

else241:                                          ; preds = %merge235
  br label %merge242, !dbg !417

merge242:                                         ; preds = %else241
  %b243 = load i64, ptr %b, align 8, !dbg !417
  %eq244 = icmp eq i64 %b243, 95, !dbg !417
  %eq.i64245 = zext i1 %eq244 to i64, !dbg !417
  %cond246 = trunc i64 %eq.i64245 to i1, !dbg !417
  br i1 %cond246, label %then247, label %else248, !dbg !417

then247:                                          ; preds = %merge242
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !418

else248:                                          ; preds = %merge242
  br label %merge249, !dbg !418

merge249:                                         ; preds = %else248
  %b250 = load i64, ptr %b, align 8, !dbg !418
  %eq251 = icmp eq i64 %b250, 96, !dbg !418
  %eq.i64252 = zext i1 %eq251 to i64, !dbg !418
  %cond253 = trunc i64 %eq.i64252 to i1, !dbg !418
  br i1 %cond253, label %then254, label %else255, !dbg !418

then254:                                          ; preds = %merge249
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !419

else255:                                          ; preds = %merge249
  br label %merge256, !dbg !419

merge256:                                         ; preds = %else255
  %b257 = load i64, ptr %b, align 8, !dbg !419
  %eq258 = icmp eq i64 %b257, 123, !dbg !419
  %eq.i64259 = zext i1 %eq258 to i64, !dbg !419
  %cond260 = trunc i64 %eq.i64259 to i1, !dbg !419
  br i1 %cond260, label %then261, label %else262, !dbg !419

then261:                                          ; preds = %merge256
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !420

else262:                                          ; preds = %merge256
  br label %merge263, !dbg !420

merge263:                                         ; preds = %else262
  %b264 = load i64, ptr %b, align 8, !dbg !420
  %eq265 = icmp eq i64 %b264, 124, !dbg !420
  %eq.i64266 = zext i1 %eq265 to i64, !dbg !420
  %cond267 = trunc i64 %eq.i64266 to i1, !dbg !420
  br i1 %cond267, label %then268, label %else269, !dbg !420

then268:                                          ; preds = %merge263
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !421

else269:                                          ; preds = %merge263
  br label %merge270, !dbg !421

merge270:                                         ; preds = %else269
  %b271 = load i64, ptr %b, align 8, !dbg !421
  %eq272 = icmp eq i64 %b271, 125, !dbg !421
  %eq.i64273 = zext i1 %eq272 to i64, !dbg !421
  %cond274 = trunc i64 %eq.i64273 to i1, !dbg !421
  br i1 %cond274, label %then275, label %else276, !dbg !421

then275:                                          ; preds = %merge270
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !422

else276:                                          ; preds = %merge270
  br label %merge277, !dbg !422

merge277:                                         ; preds = %else276
  %b278 = load i64, ptr %b, align 8, !dbg !422
  %eq279 = icmp eq i64 %b278, 126, !dbg !422
  %eq.i64280 = zext i1 %eq279 to i64, !dbg !422
  %cond281 = trunc i64 %eq.i64280 to i1, !dbg !422
  br i1 %cond281, label %then282, label %else283, !dbg !422

then282:                                          ; preds = %merge277
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !423

else283:                                          ; preds = %merge277
  br label %merge284, !dbg !423

merge284:                                         ; preds = %else283
  %b285 = load i64, ptr %b, align 8, !dbg !423
  %eq286 = icmp eq i64 %b285, 9, !dbg !423
  %eq.i64287 = zext i1 %eq286 to i64, !dbg !423
  %cond288 = trunc i64 %eq.i64287 to i1, !dbg !423
  br i1 %cond288, label %then289, label %else290, !dbg !423

then289:                                          ; preds = %merge284
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !424

else290:                                          ; preds = %merge284
  br label %merge291, !dbg !424

merge291:                                         ; preds = %else290
  %b292 = load i64, ptr %b, align 8, !dbg !424
  %eq293 = icmp eq i64 %b292, 10, !dbg !424
  %eq.i64294 = zext i1 %eq293 to i64, !dbg !424
  %cond295 = trunc i64 %eq.i64294 to i1, !dbg !424
  br i1 %cond295, label %then296, label %else297, !dbg !424

then296:                                          ; preds = %merge291
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !425

else297:                                          ; preds = %merge291
  br label %merge298, !dbg !425

merge298:                                         ; preds = %else297
  %b299 = load i64, ptr %b, align 8, !dbg !425
  %eq300 = icmp eq i64 %b299, 13, !dbg !425
  %eq.i64301 = zext i1 %eq300 to i64, !dbg !425
  %cond302 = trunc i64 %eq.i64301 to i1, !dbg !425
  br i1 %cond302, label %then303, label %else304, !dbg !425

then303:                                          ; preds = %merge298
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !426

else304:                                          ; preds = %merge298
  br label %merge305, !dbg !426

merge305:                                         ; preds = %else304
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !427
}

define ptr @net_url_encode(ptr %0) !dbg !428 {
entry:
  %s = alloca ptr, align 8, !dbg !427
  store ptr %0, ptr %s, align 8, !dbg !427
  %result = alloca ptr, align 8, !dbg !433
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !433
    #dbg_declare(ptr %result, !430, !DIExpression(), !434)
  %i = alloca i64, align 8, !dbg !435
  store i64 0, ptr %i, align 8, !dbg !435
    #dbg_declare(ptr %i, !431, !DIExpression(), !436)
  br label %while.cond, !dbg !437

while.cond:                                       ; preds = %merge19, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !437
  %s2 = load ptr, ptr %s, align 8, !dbg !437
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !437
  %call = call i64 @len(i64 %v.i64), !dbg !437
  %lt = icmp slt i64 %i1, %call, !dbg !437
  %lt.i64 = zext i1 %lt to i64, !dbg !437
  %cond = trunc i64 %lt.i64 to i1, !dbg !437
  br i1 %cond, label %while.body, label %while.end, !dbg !437

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !438
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !438
  %i5 = load i64, ptr %i, align 8, !dbg !438
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !438
  %c = alloca i64, align 8, !dbg !438
  store i64 %chr, ptr %c, align 8, !dbg !438
    #dbg_declare(ptr %c, !432, !DIExpression(), !439)
  %call6 = call i1 @net_is_unreserved(i64 %chr), !dbg !438
  %p.nat = zext i1 %call6 to i64, !dbg !438
  %cond7 = trunc i64 %p.nat to i1, !dbg !438
  br i1 %cond7, label %then, label %else, !dbg !438

while.end:                                        ; preds = %while.cond
  %result30 = load ptr, ptr %result, align 8, !dbg !440
  %v.i6431 = ptrtoint ptr %result30 to i64, !dbg !440
  %ret.ptr = inttoptr i64 %v.i6431 to ptr, !dbg !440
  ret ptr %ret.ptr, !dbg !440

then:                                             ; preds = %while.body
  %result8 = load ptr, ptr %result, align 8, !dbg !441
  %v.i649 = ptrtoint ptr %result8 to i64, !dbg !441
  %call10 = call ptr @net_byte_to_char(i64 %chr), !dbg !441
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !441
  %a.ptr = inttoptr i64 %v.i649 to ptr, !dbg !441
  %a.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !441
  %call12 = call ptr @net_scat(ptr %a.ptr, ptr %a.ptr11), !dbg !441
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !441
  store i64 %r.nat13, ptr %result, align 8, !dbg !441
  br label %merge, !dbg !441

else:                                             ; preds = %while.body
  br label %merge, !dbg !441

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat13, %then ], [ 0, %else ], !dbg !441
  %call14 = call i1 @net_is_unreserved(i64 %chr), !dbg !441
  %p.nat15 = zext i1 %call14 to i64, !dbg !441
  %eq = icmp eq i64 %p.nat15, 0, !dbg !441
  %eq.i64 = zext i1 %eq to i64, !dbg !441
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !441
  br i1 %cond16, label %then17, label %else18, !dbg !441

then17:                                           ; preds = %merge
  %result20 = load ptr, ptr %result, align 8, !dbg !442
  %v.i6421 = ptrtoint ptr %result20 to i64, !dbg !442
  %call22 = call ptr @net_byte_to_hex(i64 %chr), !dbg !442
  %r.nat23 = ptrtoint ptr %call22 to i64, !dbg !442
  %a.ptr24 = inttoptr i64 %v.i6421 to ptr, !dbg !442
  %a.ptr25 = inttoptr i64 %r.nat23 to ptr, !dbg !442
  %call26 = call ptr @net_scat(ptr %a.ptr24, ptr %a.ptr25), !dbg !442
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !442
  store i64 %r.nat27, ptr %result, align 8, !dbg !442
  br label %merge19, !dbg !442

else18:                                           ; preds = %merge
  br label %merge19, !dbg !442

merge19:                                          ; preds = %else18, %then17
  %ifval28 = phi i64 [ %r.nat27, %then17 ], [ 0, %else18 ], !dbg !442
  %i29 = load i64, ptr %i, align 8, !dbg !443
  %add = add i64 %i29, 1, !dbg !443
  store i64 %add, ptr %i, align 8, !dbg !443
  br label %while.cond, !dbg !443
}

define ptr @net_url_decode(ptr %0) !dbg !444 {
entry:
  %s = alloca ptr, align 8, !dbg !440
  store ptr %0, ptr %s, align 8, !dbg !440
  %result = alloca ptr, align 8, !dbg !452
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !452
    #dbg_declare(ptr %result, !446, !DIExpression(), !453)
  %i = alloca i64, align 8, !dbg !454
  store i64 0, ptr %i, align 8, !dbg !454
    #dbg_declare(ptr %i, !447, !DIExpression(), !455)
  br label %while.cond, !dbg !456

while.cond:                                       ; preds = %merge98, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !456
  %s2 = load ptr, ptr %s, align 8, !dbg !456
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !456
  %call = call i64 @len(i64 %v.i64), !dbg !456
  %lt = icmp slt i64 %i1, %call, !dbg !456
  %lt.i64 = zext i1 %lt to i64, !dbg !456
  %cond = trunc i64 %lt.i64 to i1, !dbg !456
  br i1 %cond, label %while.body, label %while.end, !dbg !456

while.body:                                       ; preds = %while.cond
  %handled = alloca i64, align 8, !dbg !457
  store i64 0, ptr %handled, align 8, !dbg !457
    #dbg_declare(ptr %handled, !448, !DIExpression(), !458)
  %s3 = load ptr, ptr %s, align 8, !dbg !457
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !457
  %i5 = load i64, ptr %i, align 8, !dbg !457
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !457
  %eq = icmp eq i64 %chr, 37, !dbg !457
  %eq.i64 = zext i1 %eq to i64, !dbg !457
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !457
  br i1 %cond6, label %then, label %else, !dbg !457

while.end:                                        ; preds = %while.cond
  %result114 = load ptr, ptr %result, align 8, !dbg !459
  %v.i64115 = ptrtoint ptr %result114 to i64, !dbg !459
  %ret.ptr = inttoptr i64 %v.i64115 to ptr, !dbg !459
  ret ptr %ret.ptr, !dbg !459

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !457
  %add = add i64 %i7, 2, !dbg !457
  %s8 = load ptr, ptr %s, align 8, !dbg !457
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !457
  %call10 = call i64 @len(i64 %v.i649), !dbg !457
  %lt11 = icmp slt i64 %add, %call10, !dbg !457
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !457
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !457
  br i1 %cond13, label %then14, label %else15, !dbg !457

else:                                             ; preds = %while.body
  br label %merge, !dbg !460

merge:                                            ; preds = %else, %merge56
  %ifval65 = phi i64 [ %ifval64, %merge56 ], [ 0, %else ], !dbg !460
  %handled66 = load i64, ptr %handled, align 8, !dbg !460
  %eq67 = icmp eq i64 %handled66, 0, !dbg !460
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !460
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !460
  br i1 %cond69, label %then70, label %else71, !dbg !460

then14:                                           ; preds = %then
  %s17 = load ptr, ptr %s, align 8, !dbg !461
  %v.i6418 = ptrtoint ptr %s17 to i64, !dbg !461
  %i19 = load i64, ptr %i, align 8, !dbg !461
  %add20 = add i64 %i19, 1, !dbg !461
  %chr21 = call i64 @byte_at(i64 %v.i6418, i64 %add20), !dbg !461
  %call22 = call i64 @net_hex_value(i64 %chr21), !dbg !461
  %hi = alloca i64, align 8, !dbg !461
  store i64 %call22, ptr %hi, align 8, !dbg !461
    #dbg_declare(ptr %hi, !449, !DIExpression(), !462)
  %s23 = load ptr, ptr %s, align 8, !dbg !463
  %v.i6424 = ptrtoint ptr %s23 to i64, !dbg !463
  %i25 = load i64, ptr %i, align 8, !dbg !463
  %add26 = add i64 %i25, 2, !dbg !463
  %chr27 = call i64 @byte_at(i64 %v.i6424, i64 %add26), !dbg !463
  %call28 = call i64 @net_hex_value(i64 %chr27), !dbg !463
  %lo = alloca i64, align 8, !dbg !463
  store i64 %call28, ptr %lo, align 8, !dbg !463
    #dbg_declare(ptr %lo, !450, !DIExpression(), !464)
  %ge = icmp sge i64 %call22, 0, !dbg !463
  %ge.i64 = zext i1 %ge to i64, !dbg !463
  %cond29 = trunc i64 %ge.i64 to i1, !dbg !463
  br i1 %cond29, label %then30, label %else31, !dbg !463

else15:                                           ; preds = %then
  br label %merge16, !dbg !465

merge16:                                          ; preds = %else15, %merge32
  %ifval49 = phi i64 [ %ifval48, %merge32 ], [ 0, %else15 ], !dbg !465
  %handled50 = load i64, ptr %handled, align 8, !dbg !465
  %eq51 = icmp eq i64 %handled50, 0, !dbg !465
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !465
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !465
  br i1 %cond53, label %then54, label %else55, !dbg !465

then30:                                           ; preds = %then14
  %ge33 = icmp sge i64 %call28, 0, !dbg !463
  %ge.i6434 = zext i1 %ge33 to i64, !dbg !463
  %cond35 = trunc i64 %ge.i6434 to i1, !dbg !463
  br i1 %cond35, label %then36, label %else37, !dbg !463

else31:                                           ; preds = %then14
  br label %merge32, !dbg !465

merge32:                                          ; preds = %else31, %merge38
  %ifval48 = phi i64 [ %ifval, %merge38 ], [ 0, %else31 ], !dbg !465
  br label %merge16, !dbg !465

then36:                                           ; preds = %then30
  %mul = mul i64 %call22, 16, !dbg !466
  %add39 = add i64 %mul, %call28, !dbg !466
  %val = alloca i64, align 8, !dbg !466
  store i64 %add39, ptr %val, align 8, !dbg !466
    #dbg_declare(ptr %val, !451, !DIExpression(), !467)
  %result40 = load ptr, ptr %result, align 8, !dbg !468
  %v.i6441 = ptrtoint ptr %result40 to i64, !dbg !468
  %call42 = call ptr @net_byte_to_char(i64 %add39), !dbg !468
  %r.nat = ptrtoint ptr %call42 to i64, !dbg !468
  %a.ptr = inttoptr i64 %v.i6441 to ptr, !dbg !468
  %a.ptr43 = inttoptr i64 %r.nat to ptr, !dbg !468
  %call44 = call ptr @net_scat(ptr %a.ptr, ptr %a.ptr43), !dbg !468
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !468
  store i64 %r.nat45, ptr %result, align 8, !dbg !468
  %i46 = load i64, ptr %i, align 8, !dbg !469
  %add47 = add i64 %i46, 3, !dbg !469
  store i64 %add47, ptr %i, align 8, !dbg !469
  store i64 1, ptr %handled, align 8, !dbg !465
  br label %merge38, !dbg !465

else37:                                           ; preds = %then30
  br label %merge38, !dbg !465

merge38:                                          ; preds = %else37, %then36
  %ifval = phi i64 [ 1, %then36 ], [ 0, %else37 ], !dbg !465
  br label %merge32, !dbg !465

then54:                                           ; preds = %merge16
  %result57 = load ptr, ptr %result, align 8, !dbg !470
  %v.i6458 = ptrtoint ptr %result57 to i64, !dbg !470
  %a.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !470
  %call60 = call ptr @net_scat(ptr %a.ptr59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !470
  %r.nat61 = ptrtoint ptr %call60 to i64, !dbg !470
  store i64 %r.nat61, ptr %result, align 8, !dbg !470
  %i62 = load i64, ptr %i, align 8, !dbg !471
  %add63 = add i64 %i62, 1, !dbg !471
  store i64 %add63, ptr %i, align 8, !dbg !471
  store i64 1, ptr %handled, align 8, !dbg !460
  br label %merge56, !dbg !460

else55:                                           ; preds = %merge16
  br label %merge56, !dbg !460

merge56:                                          ; preds = %else55, %then54
  %ifval64 = phi i64 [ 1, %then54 ], [ 0, %else55 ], !dbg !460
  br label %merge, !dbg !460

then70:                                           ; preds = %merge
  %s73 = load ptr, ptr %s, align 8, !dbg !460
  %v.i6474 = ptrtoint ptr %s73 to i64, !dbg !460
  %i75 = load i64, ptr %i, align 8, !dbg !460
  %chr76 = call i64 @byte_at(i64 %v.i6474, i64 %i75), !dbg !460
  %eq77 = icmp eq i64 %chr76, 43, !dbg !460
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !460
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !460
  br i1 %cond79, label %then80, label %else81, !dbg !460

else71:                                           ; preds = %merge
  br label %merge72, !dbg !472

merge72:                                          ; preds = %else71, %merge82
  %ifval91 = phi i64 [ %ifval90, %merge82 ], [ 0, %else71 ], !dbg !472
  %handled92 = load i64, ptr %handled, align 8, !dbg !472
  %eq93 = icmp eq i64 %handled92, 0, !dbg !472
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !472
  %cond95 = trunc i64 %eq.i6494 to i1, !dbg !472
  br i1 %cond95, label %then96, label %else97, !dbg !472

then80:                                           ; preds = %then70
  %result83 = load ptr, ptr %result, align 8, !dbg !473
  %v.i6484 = ptrtoint ptr %result83 to i64, !dbg !473
  %a.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !473
  %call86 = call ptr @net_scat(ptr %a.ptr85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !473
  %r.nat87 = ptrtoint ptr %call86 to i64, !dbg !473
  store i64 %r.nat87, ptr %result, align 8, !dbg !473
  %i88 = load i64, ptr %i, align 8, !dbg !474
  %add89 = add i64 %i88, 1, !dbg !474
  store i64 %add89, ptr %i, align 8, !dbg !474
  store i64 1, ptr %handled, align 8, !dbg !472
  br label %merge82, !dbg !472

else81:                                           ; preds = %then70
  br label %merge82, !dbg !472

merge82:                                          ; preds = %else81, %then80
  %ifval90 = phi i64 [ 1, %then80 ], [ 0, %else81 ], !dbg !472
  br label %merge72, !dbg !472

then96:                                           ; preds = %merge72
  %result99 = load ptr, ptr %result, align 8, !dbg !475
  %v.i64100 = ptrtoint ptr %result99 to i64, !dbg !475
  %s101 = load ptr, ptr %s, align 8, !dbg !475
  %v.i64102 = ptrtoint ptr %s101 to i64, !dbg !475
  %i103 = load i64, ptr %i, align 8, !dbg !475
  %chr104 = call i64 @byte_at(i64 %v.i64102, i64 %i103), !dbg !475
  %call105 = call ptr @net_byte_to_char(i64 %chr104), !dbg !475
  %r.nat106 = ptrtoint ptr %call105 to i64, !dbg !475
  %a.ptr107 = inttoptr i64 %v.i64100 to ptr, !dbg !475
  %a.ptr108 = inttoptr i64 %r.nat106 to ptr, !dbg !475
  %call109 = call ptr @net_scat(ptr %a.ptr107, ptr %a.ptr108), !dbg !475
  %r.nat110 = ptrtoint ptr %call109 to i64, !dbg !475
  store i64 %r.nat110, ptr %result, align 8, !dbg !475
  %i111 = load i64, ptr %i, align 8, !dbg !476
  %add112 = add i64 %i111, 1, !dbg !476
  store i64 %add112, ptr %i, align 8, !dbg !476
  br label %merge98, !dbg !476

else97:                                           ; preds = %merge72
  br label %merge98, !dbg !476

merge98:                                          ; preds = %else97, %then96
  %ifval113 = phi i64 [ %add112, %then96 ], [ 0, %else97 ], !dbg !476
  br label %while.cond, !dbg !476
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/net.vl", directory: ".")
!2 = distinct !DISubprogram(name: "net_scat", linkageName: "net_scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 9, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "net_i64_to_str", linkageName: "net_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13, !14}
!8 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 16, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "digits", scope: !6, file: !1, line: 18, type: !9)
!11 = !DILocalVariable(name: "buf", scope: !6, file: !1, line: 19, type: !9)
!12 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 20, type: !9)
!13 = !DILocalVariable(name: "d", scope: !6, file: !1, line: 22, type: !9)
!14 = !DILocalVariable(name: "ch", scope: !6, file: !1, line: 23, type: !9)
!15 = !DILocation(line: 15, column: 19, scope: !6)
!16 = !DILocation(line: 16, column: 5, scope: !6)
!17 = !DILocation(line: 16, scope: !6)
!18 = !DILocation(line: 17, column: 18, scope: !6)
!19 = !DILocation(line: 18, column: 5, scope: !6)
!20 = !DILocation(line: 18, scope: !6)
!21 = !DILocation(line: 19, column: 5, scope: !6)
!22 = !DILocation(line: 19, scope: !6)
!23 = !DILocation(line: 20, column: 5, scope: !6)
!24 = !DILocation(line: 20, scope: !6)
!25 = !DILocation(line: 21, column: 5, scope: !6)
!26 = !DILocation(line: 22, column: 9, scope: !6)
!27 = !DILocation(line: 22, scope: !6)
!28 = !DILocation(line: 23, column: 9, scope: !6)
!29 = !DILocation(line: 23, scope: !6)
!30 = !DILocation(line: 24, column: 13, scope: !6)
!31 = !DILocation(line: 25, column: 11, scope: !6)
!32 = !DILocation(line: 26, column: 11, scope: !6)
!33 = !DILocation(line: 28, column: 22, scope: !6)
!34 = !DILocation(line: 29, column: 5, scope: !6)
!35 = distinct !DISubprogram(name: "net_is_digit", linkageName: "net_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 34, column: 22, scope: !35)
!37 = !DILocation(line: 36, column: 5, scope: !35)
!38 = distinct !DISubprogram(name: "net_parse_int", linkageName: "net_parse_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41, !42}
!40 = !DILocalVariable(name: "result", scope: !38, file: !1, line: 41, type: !9)
!41 = !DILocalVariable(name: "i", scope: !38, file: !1, line: 42, type: !9)
!42 = !DILocalVariable(name: "c", scope: !38, file: !1, line: 44, type: !9)
!43 = !DILocation(line: 40, column: 23, scope: !38)
!44 = !DILocation(line: 41, column: 5, scope: !38)
!45 = !DILocation(line: 41, scope: !38)
!46 = !DILocation(line: 42, column: 5, scope: !38)
!47 = !DILocation(line: 42, scope: !38)
!48 = !DILocation(line: 43, column: 5, scope: !38)
!49 = !DILocation(line: 44, column: 9, scope: !38)
!50 = !DILocation(line: 44, scope: !38)
!51 = !DILocation(line: 49, column: 5, scope: !38)
!52 = !DILocation(line: 45, column: 39, scope: !38)
!53 = !DILocation(line: 46, column: 16, scope: !38)
!54 = !DILocation(line: 47, column: 11, scope: !38)
!55 = distinct !DISubprogram(name: "net_find_byte", linkageName: "net_find_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "i", scope: !55, file: !1, line: 53, type: !9)
!58 = !DILocation(line: 53, column: 5, scope: !55)
!59 = !DILocation(line: 53, scope: !55)
!60 = !DILocation(line: 54, column: 5, scope: !55)
!61 = !DILocation(line: 58, column: 5, scope: !55)
!62 = !DILocation(line: 55, column: 24, scope: !55)
!63 = !DILocation(line: 56, column: 11, scope: !55)
!64 = distinct !DISubprogram(name: "net_find_byte_from", linkageName: "net_find_byte_from", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66}
!66 = !DILocalVariable(name: "i", scope: !64, file: !1, line: 62, type: !9)
!67 = !DILocation(line: 62, column: 5, scope: !64)
!68 = !DILocation(line: 62, scope: !64)
!69 = !DILocation(line: 63, column: 5, scope: !64)
!70 = !DILocation(line: 67, column: 5, scope: !64)
!71 = !DILocation(line: 64, column: 24, scope: !64)
!72 = !DILocation(line: 65, column: 11, scope: !64)
!73 = distinct !DISubprogram(name: "net_parse_octet", linkageName: "net_parse_octet", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76}
!75 = !DILocalVariable(name: "part", scope: !73, file: !1, line: 76, type: !9)
!76 = !DILocalVariable(name: "val", scope: !73, file: !1, line: 77, type: !9)
!77 = !DILocation(line: 74, column: 27, scope: !73)
!78 = !DILocation(line: 75, column: 30, scope: !73)
!79 = !DILocation(line: 76, column: 5, scope: !73)
!80 = !DILocation(line: 76, scope: !73)
!81 = !DILocation(line: 77, column: 5, scope: !73)
!82 = !DILocation(line: 77, scope: !73)
!83 = !DILocation(line: 78, column: 18, scope: !73)
!84 = !DILocation(line: 79, column: 20, scope: !73)
!85 = !DILocation(line: 82, column: 32, scope: !73)
!86 = !DILocation(line: 84, column: 5, scope: !73)
!87 = distinct !DISubprogram(name: "net_validate_ipv4", linkageName: "net_validate_ipv4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92, !93, !94}
!89 = !DILocalVariable(name: "start", scope: !87, file: !1, line: 91, type: !9)
!90 = !DILocalVariable(name: "octet_count", scope: !87, file: !1, line: 92, type: !9)
!91 = !DILocalVariable(name: "i", scope: !87, file: !1, line: 93, type: !9)
!92 = !DILocalVariable(name: "is_dot", scope: !87, file: !1, line: 95, type: !9)
!93 = !DILocalVariable(name: "val", scope: !87, file: !1, line: 100, type: !9)
!94 = !DILocalVariable(name: "val", scope: !87, file: !1, line: 106, type: !9)
!95 = !DILocation(line: 89, column: 25, scope: !87)
!96 = !DILocation(line: 90, column: 26, scope: !87)
!97 = !DILocation(line: 91, column: 5, scope: !87)
!98 = !DILocation(line: 91, scope: !87)
!99 = !DILocation(line: 92, column: 5, scope: !87)
!100 = !DILocation(line: 92, scope: !87)
!101 = !DILocation(line: 93, column: 5, scope: !87)
!102 = !DILocation(line: 93, scope: !87)
!103 = !DILocation(line: 94, column: 5, scope: !87)
!104 = !DILocation(line: 95, column: 9, scope: !87)
!105 = !DILocation(line: 95, scope: !87)
!106 = !DILocation(line: 110, column: 11, scope: !87)
!107 = !DILocation(line: 97, column: 39, scope: !87)
!108 = !DILocation(line: 100, column: 13, scope: !87)
!109 = !DILocation(line: 100, scope: !87)
!110 = !DILocation(line: 103, column: 19, scope: !87)
!111 = !DILocation(line: 101, column: 26, scope: !87)
!112 = !DILocation(line: 102, column: 25, scope: !87)
!113 = !DILocation(line: 106, column: 13, scope: !87)
!114 = !DILocation(line: 106, scope: !87)
!115 = !DILocation(line: 108, column: 25, scope: !87)
!116 = !DILocation(line: 107, column: 26, scope: !87)
!117 = !DILocation(line: 112, column: 27, scope: !87)
!118 = !DILocation(line: 113, column: 5, scope: !87)
!119 = distinct !DISubprogram(name: "net_ipv4_to_u32", linkageName: "net_ipv4_to_u32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !122, !123, !124, !125}
!121 = !DILocalVariable(name: "result", scope: !119, file: !1, line: 120, type: !9)
!122 = !DILocalVariable(name: "start", scope: !119, file: !1, line: 121, type: !9)
!123 = !DILocalVariable(name: "i", scope: !119, file: !1, line: 122, type: !9)
!124 = !DILocalVariable(name: "is_sep", scope: !119, file: !1, line: 124, type: !9)
!125 = !DILocalVariable(name: "octet", scope: !119, file: !1, line: 130, type: !9)
!126 = !DILocation(line: 119, column: 43, scope: !119)
!127 = !DILocation(line: 120, column: 5, scope: !119)
!128 = !DILocation(line: 120, scope: !119)
!129 = !DILocation(line: 121, column: 5, scope: !119)
!130 = !DILocation(line: 121, scope: !119)
!131 = !DILocation(line: 122, column: 5, scope: !119)
!132 = !DILocation(line: 122, scope: !119)
!133 = !DILocation(line: 123, column: 5, scope: !119)
!134 = !DILocation(line: 124, column: 9, scope: !119)
!135 = !DILocation(line: 124, scope: !119)
!136 = !DILocation(line: 136, column: 5, scope: !119)
!137 = !DILocation(line: 126, column: 39, scope: !119)
!138 = !DILocation(line: 128, column: 37, scope: !119)
!139 = !DILocation(line: 130, column: 13, scope: !119)
!140 = !DILocation(line: 130, scope: !119)
!141 = !DILocation(line: 131, column: 20, scope: !119)
!142 = !DILocation(line: 132, column: 19, scope: !119)
!143 = !DILocation(line: 134, column: 11, scope: !119)
!144 = distinct !DISubprogram(name: "net_is_valid_ipv4", linkageName: "net_is_valid_ipv4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 141, column: 34, scope: !144)
!146 = !DILocation(line: 142, column: 5, scope: !144)
!147 = distinct !DISubprogram(name: "net_u32_to_ipv4", linkageName: "net_u32_to_ipv4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152, !153}
!149 = !DILocalVariable(name: "b0", scope: !147, file: !1, line: 146, type: !9)
!150 = !DILocalVariable(name: "b1", scope: !147, file: !1, line: 147, type: !9)
!151 = !DILocalVariable(name: "b2", scope: !147, file: !1, line: 148, type: !9)
!152 = !DILocalVariable(name: "b3", scope: !147, file: !1, line: 149, type: !9)
!153 = !DILocalVariable(name: "s", scope: !147, file: !1, line: 150, type: !9)
!154 = !DILocation(line: 146, column: 5, scope: !147)
!155 = !DILocation(line: 146, scope: !147)
!156 = !DILocation(line: 147, column: 5, scope: !147)
!157 = !DILocation(line: 147, scope: !147)
!158 = !DILocation(line: 148, column: 5, scope: !147)
!159 = !DILocation(line: 148, scope: !147)
!160 = !DILocation(line: 149, column: 5, scope: !147)
!161 = !DILocation(line: 149, scope: !147)
!162 = !DILocation(line: 150, column: 5, scope: !147)
!163 = !DILocation(line: 150, scope: !147)
!164 = !DILocation(line: 151, column: 7, scope: !147)
!165 = !DILocation(line: 152, column: 7, scope: !147)
!166 = !DILocation(line: 153, column: 7, scope: !147)
!167 = !DILocation(line: 154, column: 7, scope: !147)
!168 = !DILocation(line: 155, column: 7, scope: !147)
!169 = !DILocation(line: 156, column: 7, scope: !147)
!170 = !DILocation(line: 157, column: 5, scope: !147)
!171 = distinct !DISubprogram(name: "net_inaddr_any", linkageName: "net_inaddr_any", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!172 = !DILocation(line: 161, column: 31, scope: !171)
!173 = distinct !DISubprogram(name: "net_inaddr_loopback", linkageName: "net_inaddr_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!174 = !DILocation(line: 164, column: 36, scope: !173)
!175 = distinct !DISubprogram(name: "net_find_scheme_end", linkageName: "net_find_scheme_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178}
!177 = !DILocalVariable(name: "i", scope: !175, file: !1, line: 170, type: !9)
!178 = !DILocalVariable(name: "limit", scope: !175, file: !1, line: 171, type: !9)
!179 = !DILocation(line: 169, column: 24, scope: !175)
!180 = !DILocation(line: 170, column: 5, scope: !175)
!181 = !DILocation(line: 170, scope: !175)
!182 = !DILocation(line: 171, column: 5, scope: !175)
!183 = !DILocation(line: 171, scope: !175)
!184 = !DILocation(line: 172, column: 5, scope: !175)
!185 = !DILocation(line: 182, column: 5, scope: !175)
!186 = !DILocation(line: 176, column: 21, scope: !175)
!187 = !DILocation(line: 180, column: 11, scope: !175)
!188 = distinct !DISubprogram(name: "net_url_scheme", linkageName: "net_url_scheme", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190}
!190 = !DILocalVariable(name: "pos", scope: !188, file: !1, line: 186, type: !9)
!191 = !DILocation(line: 186, column: 5, scope: !188)
!192 = !DILocation(line: 186, scope: !188)
!193 = !DILocation(line: 187, column: 18, scope: !188)
!194 = !DILocation(line: 188, column: 5, scope: !188)
!195 = distinct !DISubprogram(name: "net_url_host", linkageName: "net_url_host", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200, !201}
!197 = !DILocalVariable(name: "start", scope: !195, file: !1, line: 192, type: !9)
!198 = !DILocalVariable(name: "scheme_end", scope: !195, file: !1, line: 193, type: !9)
!199 = !DILocalVariable(name: "end_pos", scope: !195, file: !1, line: 195, type: !9)
!200 = !DILocalVariable(name: "i", scope: !195, file: !1, line: 196, type: !9)
!201 = !DILocalVariable(name: "found", scope: !195, file: !1, line: 197, type: !9)
!202 = !DILocation(line: 192, column: 5, scope: !195)
!203 = !DILocation(line: 192, scope: !195)
!204 = !DILocation(line: 193, column: 5, scope: !195)
!205 = !DILocation(line: 193, scope: !195)
!206 = !DILocation(line: 194, column: 32, scope: !195)
!207 = !DILocation(line: 195, column: 5, scope: !195)
!208 = !DILocation(line: 195, scope: !195)
!209 = !DILocation(line: 196, column: 5, scope: !195)
!210 = !DILocation(line: 196, scope: !195)
!211 = !DILocation(line: 197, column: 5, scope: !195)
!212 = !DILocation(line: 197, scope: !195)
!213 = !DILocation(line: 198, column: 5, scope: !195)
!214 = !DILocation(line: 217, column: 5, scope: !195)
!215 = !DILocation(line: 212, column: 23, scope: !195)
!216 = !DILocation(line: 215, column: 11, scope: !195)
!217 = !DILocation(line: 201, column: 25, scope: !195)
!218 = !DILocation(line: 202, column: 23, scope: !195)
!219 = !DILocation(line: 207, column: 27, scope: !195)
!220 = !DILocation(line: 206, column: 29, scope: !195)
!221 = !DILocation(line: 211, column: 25, scope: !195)
!222 = distinct !DISubprogram(name: "net_url_port", linkageName: "net_url_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224, !225, !226, !227, !228, !229, !230, !231, !232, !233, !234, !235}
!224 = !DILocalVariable(name: "start", scope: !222, file: !1, line: 221, type: !9)
!225 = !DILocalVariable(name: "scheme_end", scope: !222, file: !1, line: 222, type: !9)
!226 = !DILocalVariable(name: "colon_pos", scope: !222, file: !1, line: 225, type: !9)
!227 = !DILocalVariable(name: "host_end", scope: !222, file: !1, line: 226, type: !9)
!228 = !DILocalVariable(name: "i", scope: !222, file: !1, line: 227, type: !9)
!229 = !DILocalVariable(name: "scheme", scope: !222, file: !1, line: 239, type: !9)
!230 = !DILocalVariable(name: "scheme", scope: !222, file: !1, line: 243, type: !9)
!231 = !DILocalVariable(name: "port", scope: !222, file: !1, line: 247, type: !9)
!232 = !DILocalVariable(name: "digit_count", scope: !222, file: !1, line: 248, type: !9)
!233 = !DILocalVariable(name: "j", scope: !222, file: !1, line: 249, type: !9)
!234 = !DILocalVariable(name: "ch", scope: !222, file: !1, line: 251, type: !9)
!235 = !DILocalVariable(name: "scheme", scope: !222, file: !1, line: 261, type: !9)
!236 = !DILocation(line: 221, column: 5, scope: !222)
!237 = !DILocation(line: 221, scope: !222)
!238 = !DILocation(line: 222, column: 5, scope: !222)
!239 = !DILocation(line: 222, scope: !222)
!240 = !DILocation(line: 223, column: 32, scope: !222)
!241 = !DILocation(line: 225, column: 5, scope: !222)
!242 = !DILocation(line: 225, scope: !222)
!243 = !DILocation(line: 226, column: 5, scope: !222)
!244 = !DILocation(line: 226, scope: !222)
!245 = !DILocation(line: 227, column: 5, scope: !222)
!246 = !DILocation(line: 227, scope: !222)
!247 = !DILocation(line: 228, column: 5, scope: !222)
!248 = !DILocation(line: 236, column: 11, scope: !222)
!249 = !DILocation(line: 230, column: 42, scope: !222)
!250 = !DILocation(line: 233, column: 22, scope: !222)
!251 = !DILocation(line: 234, column: 15, scope: !222)
!252 = !DILocation(line: 239, column: 9, scope: !222)
!253 = !DILocation(line: 239, scope: !222)
!254 = !DILocation(line: 240, column: 9, scope: !222)
!255 = !DILocation(line: 243, column: 9, scope: !222)
!256 = !DILocation(line: 243, scope: !222)
!257 = !DILocation(line: 244, column: 9, scope: !222)
!258 = !DILocation(line: 247, column: 5, scope: !222)
!259 = !DILocation(line: 247, scope: !222)
!260 = !DILocation(line: 248, column: 5, scope: !222)
!261 = !DILocation(line: 248, scope: !222)
!262 = !DILocation(line: 249, column: 5, scope: !222)
!263 = !DILocation(line: 249, scope: !222)
!264 = !DILocation(line: 250, column: 5, scope: !222)
!265 = !DILocation(line: 251, column: 9, scope: !222)
!266 = !DILocation(line: 251, scope: !222)
!267 = !DILocation(line: 258, column: 11, scope: !222)
!268 = !DILocation(line: 255, column: 29, scope: !222)
!269 = !DILocation(line: 254, column: 22, scope: !222)
!270 = !DILocation(line: 261, column: 9, scope: !222)
!271 = !DILocation(line: 261, scope: !222)
!272 = !DILocation(line: 262, column: 9, scope: !222)
!273 = !DILocation(line: 264, column: 5, scope: !222)
!274 = distinct !DISubprogram(name: "net_default_port", linkageName: "net_default_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!275 = !DILocation(line: 289, column: 5, scope: !276)
!276 = distinct !DISubprogram(name: "net_parse_host_port", linkageName: "net_parse_host_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278, !279}
!278 = !DILocalVariable(name: "colon", scope: !276, file: !1, line: 286, type: !9)
!279 = !DILocalVariable(name: "port_str", scope: !276, file: !1, line: 288, type: !9)
!280 = !DILocation(line: 293, column: 27, scope: !274)
!281 = !DILocation(line: 294, column: 28, scope: !274)
!282 = !DILocation(line: 295, column: 26, scope: !274)
!283 = !DILocation(line: 296, column: 26, scope: !274)
!284 = !DILocation(line: 297, column: 25, scope: !274)
!285 = !DILocation(line: 298, column: 26, scope: !274)
!286 = !DILocation(line: 299, column: 5, scope: !274)
!287 = distinct !DISubprogram(name: "net_url_path", linkageName: "net_url_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289, !290, !291, !292, !293}
!289 = !DILocalVariable(name: "start", scope: !287, file: !1, line: 268, type: !9)
!290 = !DILocalVariable(name: "scheme_end", scope: !287, file: !1, line: 269, type: !9)
!291 = !DILocalVariable(name: "slash", scope: !287, file: !1, line: 271, type: !9)
!292 = !DILocalVariable(name: "end_pos", scope: !287, file: !1, line: 273, type: !9)
!293 = !DILocalVariable(name: "qmark", scope: !287, file: !1, line: 274, type: !9)
!294 = !DILocation(line: 268, column: 5, scope: !287)
!295 = !DILocation(line: 268, scope: !287)
!296 = !DILocation(line: 269, column: 5, scope: !287)
!297 = !DILocation(line: 269, scope: !287)
!298 = !DILocation(line: 270, column: 32, scope: !287)
!299 = !DILocation(line: 271, column: 5, scope: !287)
!300 = !DILocation(line: 271, scope: !287)
!301 = !DILocation(line: 272, column: 20, scope: !287)
!302 = !DILocation(line: 273, column: 5, scope: !287)
!303 = !DILocation(line: 273, scope: !287)
!304 = !DILocation(line: 274, column: 5, scope: !287)
!305 = !DILocation(line: 274, scope: !287)
!306 = !DILocation(line: 275, column: 29, scope: !287)
!307 = !DILocation(line: 276, column: 5, scope: !287)
!308 = distinct !DISubprogram(name: "net_parse_host_port_host", linkageName: "net_parse_host_port_host", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !309)
!309 = !{!310}
!310 = !DILocalVariable(name: "colon", scope: !308, file: !1, line: 280, type: !9)
!311 = !DILocation(line: 280, column: 5, scope: !308)
!312 = !DILocation(line: 280, scope: !308)
!313 = !DILocation(line: 281, column: 20, scope: !308)
!314 = !DILocation(line: 282, column: 5, scope: !308)
!315 = !DILocation(line: 286, column: 5, scope: !276)
!316 = !DILocation(line: 286, scope: !276)
!317 = !DILocation(line: 287, column: 20, scope: !276)
!318 = !DILocation(line: 288, column: 5, scope: !276)
!319 = !DILocation(line: 288, scope: !276)
!320 = distinct !DISubprogram(name: "net_is_loopback", linkageName: "net_is_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !321)
!321 = !{!322, !323}
!322 = !DILocalVariable(name: "dot", scope: !320, file: !1, line: 306, type: !9)
!323 = !DILocalVariable(name: "first", scope: !320, file: !1, line: 308, type: !9)
!324 = !DILocation(line: 305, column: 43, scope: !320)
!325 = !DILocation(line: 306, column: 5, scope: !320)
!326 = !DILocation(line: 306, scope: !320)
!327 = !DILocation(line: 307, column: 18, scope: !320)
!328 = !DILocation(line: 308, column: 5, scope: !320)
!329 = !DILocation(line: 308, scope: !320)
!330 = !DILocation(line: 309, column: 23, scope: !320)
!331 = !DILocation(line: 310, column: 5, scope: !320)
!332 = distinct !DISubprogram(name: "net_is_private", linkageName: "net_is_private", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !333)
!333 = !{!334}
!334 = !DILocalVariable(name: "ip", scope: !332, file: !1, line: 315, type: !9)
!335 = !DILocation(line: 314, column: 43, scope: !332)
!336 = !DILocation(line: 315, column: 5, scope: !332)
!337 = !DILocation(line: 315, scope: !332)
!338 = !DILocation(line: 318, column: 30, scope: !332)
!339 = !DILocation(line: 322, column: 31, scope: !332)
!340 = !DILocation(line: 326, column: 31, scope: !332)
!341 = !DILocation(line: 328, column: 5, scope: !332)
!342 = distinct !DISubprogram(name: "net_is_valid_port", linkageName: "net_is_valid_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!343 = !DILocation(line: 332, column: 19, scope: !342)
!344 = !DILocation(line: 333, column: 23, scope: !342)
!345 = !DILocation(line: 334, column: 5, scope: !342)
!346 = distinct !DISubprogram(name: "net_is_unreserved", linkageName: "net_is_unreserved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!347 = !DILocation(line: 341, column: 22, scope: !346)
!348 = !DILocation(line: 344, column: 23, scope: !346)
!349 = !DILocation(line: 347, column: 22, scope: !346)
!350 = !DILocation(line: 349, column: 18, scope: !346)
!351 = !DILocation(line: 350, column: 18, scope: !346)
!352 = !DILocation(line: 351, column: 18, scope: !346)
!353 = !DILocation(line: 352, column: 19, scope: !346)
!354 = !DILocation(line: 353, column: 5, scope: !346)
!355 = distinct !DISubprogram(name: "net_byte_to_hex", linkageName: "net_byte_to_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !356)
!356 = !{!357, !358, !359, !360}
!357 = !DILocalVariable(name: "hex", scope: !355, file: !1, line: 357, type: !9)
!358 = !DILocalVariable(name: "hi", scope: !355, file: !1, line: 358, type: !9)
!359 = !DILocalVariable(name: "lo", scope: !355, file: !1, line: 359, type: !9)
!360 = !DILocalVariable(name: "r", scope: !355, file: !1, line: 360, type: !9)
!361 = !DILocation(line: 357, column: 5, scope: !355)
!362 = !DILocation(line: 357, scope: !355)
!363 = !DILocation(line: 358, column: 5, scope: !355)
!364 = !DILocation(line: 358, scope: !355)
!365 = !DILocation(line: 359, column: 5, scope: !355)
!366 = !DILocation(line: 359, scope: !355)
!367 = !DILocation(line: 360, column: 5, scope: !355)
!368 = !DILocation(line: 360, scope: !355)
!369 = !DILocation(line: 361, column: 7, scope: !355)
!370 = !DILocation(line: 362, column: 7, scope: !355)
!371 = !DILocation(line: 363, column: 5, scope: !355)
!372 = distinct !DISubprogram(name: "net_hex_value", linkageName: "net_hex_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!373 = !DILocation(line: 368, column: 22, scope: !372)
!374 = !DILocation(line: 371, column: 22, scope: !372)
!375 = !DILocation(line: 374, column: 23, scope: !372)
!376 = !DILocation(line: 376, column: 5, scope: !372)
!377 = distinct !DISubprogram(name: "net_byte_to_char", linkageName: "net_byte_to_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !378)
!378 = !{!379, !380, !381}
!379 = !DILocalVariable(name: "lower", scope: !377, file: !1, line: 380, type: !9)
!380 = !DILocalVariable(name: "upper", scope: !377, file: !1, line: 384, type: !9)
!381 = !DILocalVariable(name: "digs", scope: !377, file: !1, line: 388, type: !9)
!382 = !DILocation(line: 380, column: 5, scope: !377)
!383 = !DILocation(line: 380, scope: !377)
!384 = !DILocation(line: 382, column: 23, scope: !377)
!385 = !DILocation(line: 384, column: 5, scope: !377)
!386 = !DILocation(line: 384, scope: !377)
!387 = !DILocation(line: 386, column: 22, scope: !377)
!388 = !DILocation(line: 388, column: 5, scope: !377)
!389 = !DILocation(line: 388, scope: !377)
!390 = !DILocation(line: 390, column: 22, scope: !377)
!391 = !DILocation(line: 392, column: 18, scope: !377)
!392 = !DILocation(line: 393, column: 18, scope: !377)
!393 = !DILocation(line: 394, column: 18, scope: !377)
!394 = !DILocation(line: 395, column: 18, scope: !377)
!395 = !DILocation(line: 396, column: 18, scope: !377)
!396 = !DILocation(line: 397, column: 18, scope: !377)
!397 = !DILocation(line: 398, column: 18, scope: !377)
!398 = !DILocation(line: 399, column: 18, scope: !377)
!399 = !DILocation(line: 400, column: 18, scope: !377)
!400 = !DILocation(line: 401, column: 18, scope: !377)
!401 = !DILocation(line: 402, column: 18, scope: !377)
!402 = !DILocation(line: 403, column: 18, scope: !377)
!403 = !DILocation(line: 404, column: 18, scope: !377)
!404 = !DILocation(line: 405, column: 18, scope: !377)
!405 = !DILocation(line: 406, column: 18, scope: !377)
!406 = !DILocation(line: 407, column: 18, scope: !377)
!407 = !DILocation(line: 408, column: 18, scope: !377)
!408 = !DILocation(line: 409, column: 18, scope: !377)
!409 = !DILocation(line: 410, column: 18, scope: !377)
!410 = !DILocation(line: 411, column: 18, scope: !377)
!411 = !DILocation(line: 412, column: 18, scope: !377)
!412 = !DILocation(line: 413, column: 18, scope: !377)
!413 = !DILocation(line: 414, column: 18, scope: !377)
!414 = !DILocation(line: 415, column: 18, scope: !377)
!415 = !DILocation(line: 416, column: 18, scope: !377)
!416 = !DILocation(line: 417, column: 18, scope: !377)
!417 = !DILocation(line: 418, column: 18, scope: !377)
!418 = !DILocation(line: 419, column: 18, scope: !377)
!419 = !DILocation(line: 420, column: 18, scope: !377)
!420 = !DILocation(line: 421, column: 19, scope: !377)
!421 = !DILocation(line: 422, column: 19, scope: !377)
!422 = !DILocation(line: 423, column: 19, scope: !377)
!423 = !DILocation(line: 424, column: 19, scope: !377)
!424 = !DILocation(line: 425, column: 17, scope: !377)
!425 = !DILocation(line: 426, column: 18, scope: !377)
!426 = !DILocation(line: 427, column: 18, scope: !377)
!427 = !DILocation(line: 428, column: 5, scope: !377)
!428 = distinct !DISubprogram(name: "net_url_encode", linkageName: "net_url_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !429)
!429 = !{!430, !431, !432}
!430 = !DILocalVariable(name: "result", scope: !428, file: !1, line: 432, type: !9)
!431 = !DILocalVariable(name: "i", scope: !428, file: !1, line: 433, type: !9)
!432 = !DILocalVariable(name: "c", scope: !428, file: !1, line: 435, type: !9)
!433 = !DILocation(line: 432, column: 5, scope: !428)
!434 = !DILocation(line: 432, scope: !428)
!435 = !DILocation(line: 433, column: 5, scope: !428)
!436 = !DILocation(line: 433, scope: !428)
!437 = !DILocation(line: 434, column: 5, scope: !428)
!438 = !DILocation(line: 435, column: 9, scope: !428)
!439 = !DILocation(line: 435, scope: !428)
!440 = !DILocation(line: 444, column: 5, scope: !428)
!441 = !DILocation(line: 437, column: 20, scope: !428)
!442 = !DILocation(line: 440, column: 20, scope: !428)
!443 = !DILocation(line: 442, column: 11, scope: !428)
!444 = distinct !DISubprogram(name: "net_url_decode", linkageName: "net_url_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !445)
!445 = !{!446, !447, !448, !449, !450, !451}
!446 = !DILocalVariable(name: "result", scope: !444, file: !1, line: 448, type: !9)
!447 = !DILocalVariable(name: "i", scope: !444, file: !1, line: 449, type: !9)
!448 = !DILocalVariable(name: "handled", scope: !444, file: !1, line: 451, type: !9)
!449 = !DILocalVariable(name: "hi", scope: !444, file: !1, line: 454, type: !9)
!450 = !DILocalVariable(name: "lo", scope: !444, file: !1, line: 455, type: !9)
!451 = !DILocalVariable(name: "val", scope: !444, file: !1, line: 458, type: !9)
!452 = !DILocation(line: 448, column: 5, scope: !444)
!453 = !DILocation(line: 448, scope: !444)
!454 = !DILocation(line: 449, column: 5, scope: !444)
!455 = !DILocation(line: 449, scope: !444)
!456 = !DILocation(line: 450, column: 5, scope: !444)
!457 = !DILocation(line: 451, column: 9, scope: !444)
!458 = !DILocation(line: 451, scope: !444)
!459 = !DILocation(line: 483, column: 5, scope: !444)
!460 = !DILocation(line: 468, column: 25, scope: !444)
!461 = !DILocation(line: 454, column: 17, scope: !444)
!462 = !DILocation(line: 454, scope: !444)
!463 = !DILocation(line: 455, column: 17, scope: !444)
!464 = !DILocation(line: 455, scope: !444)
!465 = !DILocation(line: 461, column: 33, scope: !444)
!466 = !DILocation(line: 458, column: 25, scope: !444)
!467 = !DILocation(line: 458, scope: !444)
!468 = !DILocation(line: 459, column: 32, scope: !444)
!469 = !DILocation(line: 460, column: 27, scope: !444)
!470 = !DILocation(line: 466, column: 24, scope: !444)
!471 = !DILocation(line: 467, column: 19, scope: !444)
!472 = !DILocation(line: 475, column: 25, scope: !444)
!473 = !DILocation(line: 473, column: 24, scope: !444)
!474 = !DILocation(line: 474, column: 19, scope: !444)
!475 = !DILocation(line: 479, column: 20, scope: !444)
!476 = !DILocation(line: 480, column: 15, scope: !444)
