; ModuleID = 'bootstrap/stage2/src/stdlib/ipc.vl'
source_filename = "bootstrap/stage2/src/stdlib/ipc.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"0000\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"000\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"00\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"_worker_\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".pipe\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"9999:\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"idle\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"busy\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"done\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"/0 (0%)\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"%)\00" }>
@.vstr.27 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"vela-ipc-1.0\00" }>
@.vstr.28 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"heartbeat:\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.30 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"heartbeat\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"task:\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"task\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fail\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ok\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"result:\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>

declare i64 @println(i64)

define internal i64 @_ipc_i64_to_string(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %val1 = load i64, ptr %val, align 8, !tbaa !13
  %eq = icmp eq i64 %val1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !18
  %val2 = load i64, ptr %val, align 8, !dbg !18, !tbaa !13
  store i64 %val2, ptr %n, align 8, !dbg !18, !tbaa !13
    #dbg_declare(ptr %n, !6, !DIExpression(), !19)
  %negative = alloca i64, align 8, !dbg !20
  store i64 0, ptr %negative, align 8, !dbg !20, !tbaa !13
    #dbg_declare(ptr %negative, !8, !DIExpression(), !21)
  %n3 = load i64, ptr %n, align 8, !dbg !20, !tbaa !13
  %lt = icmp slt i64 %n3, 0, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond4, label %then5, label %else6, !dbg !20

then5:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !22, !tbaa !13
  %n8 = load i64, ptr %n, align 8, !dbg !23, !tbaa !13
  %sub = sub i64 0, %n8, !dbg !23
  store i64 %sub, ptr %n, align 8, !dbg !23, !tbaa !13
  br label %merge7, !dbg !23

else6:                                            ; preds = %merge
  br label %merge7, !dbg !23

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !23
  %result = alloca i64, align 8, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !24, !tbaa !13
    #dbg_declare(ptr %result, !9, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !26, !tbaa !13
  %gt = icmp sgt i64 %n9, 0, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %cond10, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !27, !tbaa !13
  %rem = srem i64 %n11, 10, !dbg !27
  %digit = alloca i64, align 8, !dbg !27
  store i64 %rem, ptr %digit, align 8, !dbg !27
    #dbg_declare(ptr %digit, !10, !DIExpression(), !28)
  %ch = alloca i64, align 8, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %ch, align 8, !dbg !29
    #dbg_declare(ptr %ch, !11, !DIExpression(), !30)
  %add = add i64 %rem, 1, !dbg !31
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !31
  %d_str = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %d_str, align 8, !dbg !31
    #dbg_declare(ptr %d_str, !12, !DIExpression(), !32)
  %result12 = load i64, ptr %result, align 8, !dbg !33, !tbaa !13
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %result12), !dbg !33
  store i64 %concat, ptr %result, align 8, !dbg !33, !tbaa !13
  %n13 = load i64, ptr %n, align 8, !dbg !34, !tbaa !13
  %div = sdiv i64 %n13, 10, !dbg !34
  store i64 %div, ptr %n, align 8, !dbg !34, !tbaa !13
  br label %while.cond, !dbg !34

while.end:                                        ; preds = %while.cond
  %negative14 = load i64, ptr %negative, align 8, !dbg !34, !tbaa !13
  %cond15 = trunc i64 %negative14 to i1, !dbg !34
  br i1 %cond15, label %then16, label %else17, !dbg !34

then16:                                           ; preds = %while.end
  %result19 = load i64, ptr %result, align 8, !dbg !35, !tbaa !13
  %concat20 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %result19), !dbg !35
  store i64 %concat20, ptr %result, align 8, !dbg !35, !tbaa !13
  br label %merge18, !dbg !35

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !35

merge18:                                          ; preds = %else17, %then16
  %ifval21 = phi i64 [ %concat20, %then16 ], [ 0, %else17 ], !dbg !35
  %result22 = load i64, ptr %result, align 8, !dbg !36, !tbaa !13
  ret i64 %result22, !dbg !36
}

declare i64 @slice(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @_ipc_is_digit_byte(i64 %0) !dbg !37 {
entry:
  %b = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %b, align 8, !dbg !36
  %b1 = load i64, ptr %b, align 8, !dbg !36, !tbaa !13
  %ge = icmp sge i64 %b1, 48, !dbg !36
  %ge.i64 = zext i1 %ge to i64, !dbg !36
  %and.l = trunc i64 %ge.i64 to i1, !dbg !36
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !36

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !36, !tbaa !13
  %le = icmp sle i64 %b2, 57, !dbg !36
  %le.i64 = zext i1 %le to i64, !dbg !36
  %and.r = trunc i64 %le.i64 to i1, !dbg !36
  br label %and.merge, !dbg !36

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !36
  %cond = trunc i64 %and to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !38

else:                                             ; preds = %and.merge
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  ret i64 0, !dbg !39
}

define internal i64 @_ipc_find_byte(i64 %0, i64 %1) !dbg !40 {
entry:
  %s = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %s, align 8, !dbg !39
  %target = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %target, align 8, !dbg !39
  %s1 = load i64, ptr %s, align 8, !dbg !41, !tbaa !13
  %call = call i64 @len(i64 %s1), !dbg !41
  %i = alloca i64, align 8, !dbg !41
  store i64 0, ptr %i, align 8, !dbg !41
  br label %for.cond, !dbg !41

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !41
  %cmp = icmp slt i64 %i2, %call, !dbg !41
  br i1 %cmp, label %for.body, label %for.end, !dbg !41

for.body:                                         ; preds = %for.cond
  %s3 = load i64, ptr %s, align 8, !dbg !41, !tbaa !13
  %i4 = load i64, ptr %i, align 8, !dbg !41, !tbaa !13
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !41
  %target5 = load i64, ptr %target, align 8, !dbg !41, !tbaa !13
  %eq = icmp eq i64 %chr, %target5, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !42
  %i.next = add i64 %i.cur, 1, !dbg !42
  store i64 %i.next, ptr %i, align 8, !dbg !42
  br label %for.cond, !dbg !42

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !43

then:                                             ; preds = %for.body
  %i6 = load i64, ptr %i, align 8, !dbg !42, !tbaa !13
  ret i64 %i6, !dbg !42

else:                                             ; preds = %for.body
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  br label %for.inc, !dbg !42
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @_ipc_pad4(i64 %0) !dbg !44 {
entry:
  %val = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %val, align 8, !dbg !43
  %val1 = load i64, ptr %val, align 8, !dbg !43, !tbaa !13
  %lt = icmp slt i64 %val1, 0, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !45, !tbaa !13
  %lt3 = icmp slt i64 %val2, 10, !dbg !45
  %lt.i644 = zext i1 %lt3 to i64, !dbg !45
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !45
  br i1 %cond5, label %then6, label %else7, !dbg !45

then6:                                            ; preds = %merge
  %val9 = load i64, ptr %val, align 8, !dbg !46, !tbaa !13
  %istr = call i64 @__vela_i64_to_string(i64 %val9), !dbg !46
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr), !dbg !46
  ret i64 %concat, !dbg !46

else7:                                            ; preds = %merge
  br label %merge8, !dbg !46

merge8:                                           ; preds = %else7
  %val10 = load i64, ptr %val, align 8, !dbg !46, !tbaa !13
  %lt11 = icmp slt i64 %val10, 100, !dbg !46
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !46
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !46
  br i1 %cond13, label %then14, label %else15, !dbg !46

then14:                                           ; preds = %merge8
  %val17 = load i64, ptr %val, align 8, !dbg !47, !tbaa !13
  %istr18 = call i64 @__vela_i64_to_string(i64 %val17), !dbg !47
  %concat19 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr18), !dbg !47
  ret i64 %concat19, !dbg !47

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !47

merge16:                                          ; preds = %else15
  %val20 = load i64, ptr %val, align 8, !dbg !47, !tbaa !13
  %lt21 = icmp slt i64 %val20, 1000, !dbg !47
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !47
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !47
  br i1 %cond23, label %then24, label %else25, !dbg !47

then24:                                           ; preds = %merge16
  %val27 = load i64, ptr %val, align 8, !dbg !48, !tbaa !13
  %istr28 = call i64 @__vela_i64_to_string(i64 %val27), !dbg !48
  %concat29 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %istr28), !dbg !48
  ret i64 %concat29, !dbg !48

else25:                                           ; preds = %merge16
  br label %merge26, !dbg !48

merge26:                                          ; preds = %else25
  %val30 = load i64, ptr %val, align 8, !dbg !49, !tbaa !13
  %call = call i64 @_ipc_i64_to_string(i64 %val30), !dbg !49
  ret i64 %call, !dbg !49
}

declare i64 @__vela_i64_to_string(i64)

define i64 @ipc_message_new(i64 %0, i64 %1) !dbg !50 {
entry:
  %tag = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %tag, align 8, !dbg !49
  %payload = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %payload, align 8, !dbg !49
  %tag1 = load i64, ptr %tag, align 8, !dbg !51, !tbaa !13
  %concat = call i64 @__vela_string_concat(i64 %tag1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !51
  %payload2 = load i64, ptr %payload, align 8, !dbg !51, !tbaa !13
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %payload2), !dbg !51
  ret i64 %concat3, !dbg !51
}

define i64 @ipc_message_tag(i64 %0) !dbg !52 {
entry:
  %msg = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %msg, align 8, !dbg !51
  %msg1 = load i64, ptr %msg, align 8, !dbg !53, !tbaa !13
  %call = call i64 @len(i64 %msg1), !dbg !53
  %i = alloca i64, align 8, !dbg !53
  store i64 0, ptr %i, align 8, !dbg !53
  br label %for.cond, !dbg !53

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !53
  %cmp = icmp slt i64 %i2, %call, !dbg !53
  br i1 %cmp, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %for.cond
  %msg3 = load i64, ptr %msg, align 8, !dbg !53, !tbaa !13
  %i4 = load i64, ptr %i, align 8, !dbg !53, !tbaa !13
  %chr = call i64 @byte_at(i64 %msg3, i64 %i4), !dbg !53
  %eq = icmp eq i64 %chr, 58, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !54
  %i.next = add i64 %i.cur, 1, !dbg !54
  store i64 %i.next, ptr %i, align 8, !dbg !54
  br label %for.cond, !dbg !54

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !55

then:                                             ; preds = %for.body
  %msg5 = load i64, ptr %msg, align 8, !dbg !54, !tbaa !13
  %i6 = load i64, ptr %i, align 8, !dbg !54, !tbaa !13
  %call7 = call i64 @slice(i64 %msg5, i64 0, i64 %i6), !dbg !54
  ret i64 %call7, !dbg !54

else:                                             ; preds = %for.body
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  br label %for.inc, !dbg !54
}

define i64 @ipc_message_payload(i64 %0) !dbg !56 {
entry:
  %msg = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %msg, align 8, !dbg !55
  %msg1 = load i64, ptr %msg, align 8, !dbg !57, !tbaa !13
  %call = call i64 @len(i64 %msg1), !dbg !57
  %i = alloca i64, align 8, !dbg !57
  store i64 0, ptr %i, align 8, !dbg !57
  br label %for.cond, !dbg !57

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !57
  %cmp = icmp slt i64 %i2, %call, !dbg !57
  br i1 %cmp, label %for.body, label %for.end, !dbg !57

for.body:                                         ; preds = %for.cond
  %msg3 = load i64, ptr %msg, align 8, !dbg !57, !tbaa !13
  %i4 = load i64, ptr %i, align 8, !dbg !57, !tbaa !13
  %chr = call i64 @byte_at(i64 %msg3, i64 %i4), !dbg !57
  %eq = icmp eq i64 %chr, 58, !dbg !57
  %eq.i64 = zext i1 %eq to i64, !dbg !57
  %cond = trunc i64 %eq.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !58
  %i.next = add i64 %i.cur, 1, !dbg !58
  store i64 %i.next, ptr %i, align 8, !dbg !58
  br label %for.cond, !dbg !58

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !59

then:                                             ; preds = %for.body
  %msg5 = load i64, ptr %msg, align 8, !dbg !58, !tbaa !13
  %i6 = load i64, ptr %i, align 8, !dbg !58, !tbaa !13
  %add = add i64 %i6, 1, !dbg !58
  %msg7 = load i64, ptr %msg, align 8, !dbg !58, !tbaa !13
  %call8 = call i64 @len(i64 %msg7), !dbg !58
  %call9 = call i64 @slice(i64 %msg5, i64 %add, i64 %call8), !dbg !58
  ret i64 %call9, !dbg !58

else:                                             ; preds = %for.body
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  br label %for.inc, !dbg !58
}

define i64 @ipc_message_is_valid(i64 %0) !dbg !60 {
entry:
  %msg = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %msg, align 8, !dbg !59
  %msg1 = load i64, ptr %msg, align 8, !dbg !59, !tbaa !13
  %call = call i64 @len(i64 %msg1), !dbg !59
  %eq = icmp eq i64 %call, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 0, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %msg2 = load i64, ptr %msg, align 8, !dbg !62, !tbaa !13
  %call3 = call i64 @len(i64 %msg2), !dbg !62
  %i = alloca i64, align 8, !dbg !62
  store i64 0, ptr %i, align 8, !dbg !62
  br label %for.cond, !dbg !62

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !62
  %cmp = icmp slt i64 %i4, %call3, !dbg !62
  br i1 %cmp, label %for.body, label %for.end, !dbg !62

for.body:                                         ; preds = %for.cond
  %msg5 = load i64, ptr %msg, align 8, !dbg !62, !tbaa !13
  %i6 = load i64, ptr %i, align 8, !dbg !62, !tbaa !13
  %chr = call i64 @byte_at(i64 %msg5, i64 %i6), !dbg !62
  %eq7 = icmp eq i64 %chr, 58, !dbg !62
  %eq.i648 = zext i1 %eq7 to i64, !dbg !62
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !62
  br i1 %cond9, label %then10, label %else11, !dbg !62

for.inc:                                          ; preds = %merge12
  %i.cur = load i64, ptr %i, align 8, !dbg !63
  %i.next = add i64 %i.cur, 1, !dbg !63
  store i64 %i.next, ptr %i, align 8, !dbg !63
  br label %for.cond, !dbg !63

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !64

then10:                                           ; preds = %for.body
  %i13 = load i64, ptr %i, align 8, !dbg !62, !tbaa !13
  %gt = icmp sgt i64 %i13, 0, !dbg !62
  %gt.i64 = zext i1 %gt to i64, !dbg !62
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !62
  br i1 %cond14, label %then15, label %else16, !dbg !62

else11:                                           ; preds = %for.body
  br label %merge12, !dbg !63

merge12:                                          ; preds = %else11
  br label %for.inc, !dbg !63

then15:                                           ; preds = %then10
  ret i64 1, !dbg !65

else16:                                           ; preds = %then10
  br label %merge17, !dbg !65

merge17:                                          ; preds = %else16
  ret i64 0, !dbg !63
}

define i64 @ipc_pipe_name(i64 %0, i64 %1) !dbg !66 {
entry:
  %prefix = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %prefix, align 8, !dbg !64
  %id = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %id, align 8, !dbg !64
  %id1 = load i64, ptr %id, align 8, !dbg !69, !tbaa !13
  %call = call i64 @_ipc_i64_to_string(i64 %id1), !dbg !69
  %id_str = alloca i64, align 8, !dbg !69
  store i64 %call, ptr %id_str, align 8, !dbg !69
    #dbg_declare(ptr %id_str, !68, !DIExpression(), !70)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !71, !tbaa !13
  %concat = call i64 @__vela_string_concat(i64 %prefix2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !71
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %call), !dbg !71
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !71
  ret i64 %concat4, !dbg !71
}

define i64 @ipc_serialize_i64(i64 %0) !dbg !72 {
entry:
  %value = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %value, align 8, !dbg !71
  %value1 = load i64, ptr %value, align 8, !dbg !73, !tbaa !13
  %call = call i64 @_ipc_i64_to_string(i64 %value1), !dbg !73
  ret i64 %call, !dbg !73
}

define i64 @ipc_deserialize_i64(i64 %0) !dbg !74 {
entry:
  %s = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %s, align 8, !dbg !73
  %s1 = load i64, ptr %s, align 8, !dbg !73, !tbaa !13
  %call = call i64 @len(i64 %s1), !dbg !73
  %eq = icmp eq i64 %call, 0, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i64 0, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !81
  store i64 0, ptr %start, align 8, !dbg !81, !tbaa !13
    #dbg_declare(ptr %start, !76, !DIExpression(), !82)
  %negative = alloca i64, align 8, !dbg !83
  store i64 0, ptr %negative, align 8, !dbg !83, !tbaa !13
    #dbg_declare(ptr %negative, !77, !DIExpression(), !84)
  %s2 = load i64, ptr %s, align 8, !dbg !83, !tbaa !13
  %chr = call i64 @byte_at(i64 %s2, i64 0), !dbg !83
  %eq3 = icmp eq i64 %chr, 45, !dbg !83
  %eq.i644 = zext i1 %eq3 to i64, !dbg !83
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !83
  br i1 %cond5, label %then6, label %else7, !dbg !83

then6:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !85, !tbaa !13
  store i64 1, ptr %start, align 8, !dbg !86, !tbaa !13
  br label %merge8, !dbg !86

else7:                                            ; preds = %merge
  br label %merge8, !dbg !86

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !86
  %start9 = load i64, ptr %start, align 8, !dbg !86, !tbaa !13
  %s10 = load i64, ptr %s, align 8, !dbg !86, !tbaa !13
  %call11 = call i64 @len(i64 %s10), !dbg !86
  %ge = icmp sge i64 %start9, %call11, !dbg !86
  %ge.i64 = zext i1 %ge to i64, !dbg !86
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !86
  br i1 %cond12, label %then13, label %else14, !dbg !86

then13:                                           ; preds = %merge8
  ret i64 0, !dbg !87

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !87

merge15:                                          ; preds = %else14
  %result = alloca i64, align 8, !dbg !88
  store i64 0, ptr %result, align 8, !dbg !88, !tbaa !13
    #dbg_declare(ptr %result, !78, !DIExpression(), !89)
  %start16 = load i64, ptr %start, align 8, !dbg !90, !tbaa !13
  %s17 = load i64, ptr %s, align 8, !dbg !90, !tbaa !13
  %call18 = call i64 @len(i64 %s17), !dbg !90
  %i = alloca i64, align 8, !dbg !90
  store i64 %start16, ptr %i, align 8, !dbg !90
  br label %for.cond, !dbg !90

for.cond:                                         ; preds = %for.inc, %merge15
  %i19 = load i64, ptr %i, align 8, !dbg !90
  %cmp = icmp slt i64 %i19, %call18, !dbg !90
  br i1 %cmp, label %for.body, label %for.end, !dbg !90

for.body:                                         ; preds = %for.cond
  %s20 = load i64, ptr %s, align 8, !dbg !91, !tbaa !13
  %i21 = load i64, ptr %i, align 8, !dbg !91, !tbaa !13
  %chr22 = call i64 @byte_at(i64 %s20, i64 %i21), !dbg !91
  %b = alloca i64, align 8, !dbg !91
  store i64 %chr22, ptr %b, align 8, !dbg !91
    #dbg_declare(ptr %b, !79, !DIExpression(), !92)
  %call23 = call i64 @_ipc_is_digit_byte(i64 %chr22), !dbg !91
  %not.cmp = icmp eq i64 %call23, 0, !dbg !91
  %not = zext i1 %not.cmp to i64, !dbg !91
  %cond24 = trunc i64 %not to i1, !dbg !91
  br i1 %cond24, label %then25, label %else26, !dbg !91

for.inc:                                          ; preds = %merge27
  %i.cur = load i64, ptr %i, align 8, !dbg !93
  %i.next = add i64 %i.cur, 1, !dbg !93
  store i64 %i.next, ptr %i, align 8, !dbg !93
  br label %for.cond, !dbg !93

for.end:                                          ; preds = %for.cond
  %negative29 = load i64, ptr %negative, align 8, !dbg !93, !tbaa !13
  %cond30 = trunc i64 %negative29 to i1, !dbg !93
  br i1 %cond30, label %then31, label %else32, !dbg !93

then25:                                           ; preds = %for.body
  ret i64 0, !dbg !94

else26:                                           ; preds = %for.body
  br label %merge27, !dbg !94

merge27:                                          ; preds = %else26
  %result28 = load i64, ptr %result, align 8, !dbg !93, !tbaa !13
  %mul = mul i64 %result28, 10, !dbg !93
  %sub = sub i64 %chr22, 48, !dbg !93
  %add = add i64 %mul, %sub, !dbg !93
  store i64 %add, ptr %result, align 8, !dbg !93, !tbaa !13
  br label %for.inc, !dbg !93

then31:                                           ; preds = %for.end
  %result34 = load i64, ptr %result, align 8, !dbg !95, !tbaa !13
  %sub35 = sub i64 0, %result34, !dbg !95
  store i64 %sub35, ptr %result, align 8, !dbg !95, !tbaa !13
  br label %merge33, !dbg !95

else32:                                           ; preds = %for.end
  br label %merge33, !dbg !95

merge33:                                          ; preds = %else32, %then31
  %ifval36 = phi i64 [ %sub35, %then31 ], [ 0, %else32 ], !dbg !95
  %result37 = load i64, ptr %result, align 8, !dbg !96, !tbaa !13
  ret i64 %result37, !dbg !96
}

define i64 @ipc_frame_encode(i64 %0) !dbg !97 {
entry:
  %data = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %data, align 8, !dbg !96
  %data1 = load i64, ptr %data, align 8, !dbg !96, !tbaa !13
  %call = call i64 @len(i64 %data1), !dbg !96
  %gt = icmp sgt i64 %call, 9999, !dbg !96
  %gt.i64 = zext i1 %gt to i64, !dbg !96
  %cond = trunc i64 %gt.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %data2 = load i64, ptr %data, align 8, !dbg !101, !tbaa !13
  %call3 = call i64 @len(i64 %data2), !dbg !101
  %call4 = call i64 @_ipc_pad4(i64 %call3), !dbg !101
  %len_str = alloca i64, align 8, !dbg !101
  store i64 %call4, ptr %len_str, align 8, !dbg !101
    #dbg_declare(ptr %len_str, !99, !DIExpression(), !102)
  %concat = call i64 @__vela_string_concat(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !103
  %data5 = load i64, ptr %data, align 8, !dbg !103, !tbaa !13
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 %data5), !dbg !103
  ret i64 %concat6, !dbg !103
}

define i64 @ipc_frame_decode_len(i64 %0) !dbg !104 {
entry:
  %frame = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %frame, align 8, !dbg !103
  %frame1 = load i64, ptr %frame, align 8, !dbg !103, !tbaa !13
  %call = call i64 @len(i64 %frame1), !dbg !103
  %lt = icmp slt i64 %call, 5, !dbg !103
  %lt.i64 = zext i1 %lt to i64, !dbg !103
  %cond = trunc i64 %lt.i64 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

then:                                             ; preds = %entry
  ret i64 0, !dbg !108

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  %frame2 = load i64, ptr %frame, align 8, !dbg !108, !tbaa !13
  %chr = call i64 @byte_at(i64 %frame2, i64 4), !dbg !108
  %ne = icmp ne i64 %chr, 58, !dbg !108
  %ne.i64 = zext i1 %ne to i64, !dbg !108
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !108
  br i1 %cond3, label %then4, label %else5, !dbg !108

then4:                                            ; preds = %merge
  ret i64 0, !dbg !109

else5:                                            ; preds = %merge
  br label %merge6, !dbg !109

merge6:                                           ; preds = %else5
  %result = alloca i64, align 8, !dbg !110
  store i64 0, ptr %result, align 8, !dbg !110, !tbaa !13
    #dbg_declare(ptr %result, !106, !DIExpression(), !111)
  %i = alloca i64, align 8, !dbg !112
  store i64 0, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.cond:                                         ; preds = %for.inc, %merge6
  %i7 = load i64, ptr %i, align 8, !dbg !112
  %cmp = icmp slt i64 %i7, 4, !dbg !112
  br i1 %cmp, label %for.body, label %for.end, !dbg !112

for.body:                                         ; preds = %for.cond
  %frame8 = load i64, ptr %frame, align 8, !dbg !113, !tbaa !13
  %i9 = load i64, ptr %i, align 8, !dbg !113, !tbaa !13
  %chr10 = call i64 @byte_at(i64 %frame8, i64 %i9), !dbg !113
  %b = alloca i64, align 8, !dbg !113
  store i64 %chr10, ptr %b, align 8, !dbg !113
    #dbg_declare(ptr %b, !107, !DIExpression(), !114)
  %call11 = call i64 @_ipc_is_digit_byte(i64 %chr10), !dbg !113
  %not.cmp = icmp eq i64 %call11, 0, !dbg !113
  %not = zext i1 %not.cmp to i64, !dbg !113
  %cond12 = trunc i64 %not to i1, !dbg !113
  br i1 %cond12, label %then13, label %else14, !dbg !113

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %i, align 8, !dbg !115
  %i.next = add i64 %i.cur, 1, !dbg !115
  store i64 %i.next, ptr %i, align 8, !dbg !115
  br label %for.cond, !dbg !115

for.end:                                          ; preds = %for.cond
  %result17 = load i64, ptr %result, align 8, !dbg !116, !tbaa !13
  ret i64 %result17, !dbg !116

then13:                                           ; preds = %for.body
  ret i64 0, !dbg !117

else14:                                           ; preds = %for.body
  br label %merge15, !dbg !117

merge15:                                          ; preds = %else14
  %result16 = load i64, ptr %result, align 8, !dbg !115, !tbaa !13
  %mul = mul i64 %result16, 10, !dbg !115
  %sub = sub i64 %chr10, 48, !dbg !115
  %add = add i64 %mul, %sub, !dbg !115
  store i64 %add, ptr %result, align 8, !dbg !115, !tbaa !13
  br label %for.inc, !dbg !115
}

define i64 @ipc_frame_decode_data(i64 %0) !dbg !118 {
entry:
  %frame = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %frame, align 8, !dbg !116
  %frame1 = load i64, ptr %frame, align 8, !dbg !116, !tbaa !13
  %call = call i64 @len(i64 %frame1), !dbg !116
  %lt = icmp slt i64 %call, 5, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %frame2 = load i64, ptr %frame, align 8, !dbg !119, !tbaa !13
  %chr = call i64 @byte_at(i64 %frame2, i64 4), !dbg !119
  %ne = icmp ne i64 %chr, 58, !dbg !119
  %ne.i64 = zext i1 %ne to i64, !dbg !119
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !119
  br i1 %cond3, label %then4, label %else5, !dbg !119

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !120

else5:                                            ; preds = %merge
  br label %merge6, !dbg !120

merge6:                                           ; preds = %else5
  %i = alloca i64, align 8, !dbg !121
  store i64 0, ptr %i, align 8, !dbg !121
  br label %for.cond, !dbg !121

for.cond:                                         ; preds = %for.inc, %merge6
  %i7 = load i64, ptr %i, align 8, !dbg !121
  %cmp = icmp slt i64 %i7, 4, !dbg !121
  br i1 %cmp, label %for.body, label %for.end, !dbg !121

for.body:                                         ; preds = %for.cond
  %frame8 = load i64, ptr %frame, align 8, !dbg !121, !tbaa !13
  %i9 = load i64, ptr %i, align 8, !dbg !121, !tbaa !13
  %chr10 = call i64 @byte_at(i64 %frame8, i64 %i9), !dbg !121
  %call11 = call i64 @_ipc_is_digit_byte(i64 %chr10), !dbg !121
  %not.cmp = icmp eq i64 %call11, 0, !dbg !121
  %not = zext i1 %not.cmp to i64, !dbg !121
  %cond12 = trunc i64 %not to i1, !dbg !121
  br i1 %cond12, label %then13, label %else14, !dbg !121

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %i, align 8, !dbg !122
  %i.next = add i64 %i.cur, 1, !dbg !122
  store i64 %i.next, ptr %i, align 8, !dbg !122
  br label %for.cond, !dbg !122

for.end:                                          ; preds = %for.cond
  %frame16 = load i64, ptr %frame, align 8, !dbg !123, !tbaa !13
  %frame17 = load i64, ptr %frame, align 8, !dbg !123, !tbaa !13
  %call18 = call i64 @len(i64 %frame17), !dbg !123
  %call19 = call i64 @slice(i64 %frame16, i64 5, i64 %call18), !dbg !123
  ret i64 %call19, !dbg !123

then13:                                           ; preds = %for.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !122

else14:                                           ; preds = %for.body
  br label %merge15, !dbg !122

merge15:                                          ; preds = %else14
  br label %for.inc, !dbg !122
}

define i64 @ipc_channel_id(i64 %0, i64 %1) !dbg !124 {
entry:
  %worker = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %worker, align 8, !dbg !123
  %seq = alloca i64, align 8, !dbg !123
  store i64 %1, ptr %seq, align 8, !dbg !123
  %w = alloca i64, align 8, !dbg !128
  %worker1 = load i64, ptr %worker, align 8, !dbg !128, !tbaa !13
  store i64 %worker1, ptr %w, align 8, !dbg !128, !tbaa !13
    #dbg_declare(ptr %w, !126, !DIExpression(), !129)
  %w2 = load i64, ptr %w, align 8, !dbg !128, !tbaa !13
  %lt = icmp slt i64 %w2, 0, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  store i64 0, ptr %w, align 8, !dbg !130, !tbaa !13
  br label %merge, !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !130
  %w3 = load i64, ptr %w, align 8, !dbg !130, !tbaa !13
  %gt = icmp sgt i64 %w3, 65535, !dbg !130
  %gt.i64 = zext i1 %gt to i64, !dbg !130
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !130
  br i1 %cond4, label %then5, label %else6, !dbg !130

then5:                                            ; preds = %merge
  store i64 65535, ptr %w, align 8, !dbg !131, !tbaa !13
  br label %merge7, !dbg !131

else6:                                            ; preds = %merge
  br label %merge7, !dbg !131

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ 65535, %then5 ], [ 0, %else6 ], !dbg !131
  %s = alloca i64, align 8, !dbg !132
  %seq9 = load i64, ptr %seq, align 8, !dbg !132, !tbaa !13
  store i64 %seq9, ptr %s, align 8, !dbg !132, !tbaa !13
    #dbg_declare(ptr %s, !127, !DIExpression(), !133)
  %s10 = load i64, ptr %s, align 8, !dbg !132, !tbaa !13
  %lt11 = icmp slt i64 %s10, 0, !dbg !132
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !132
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !132
  br i1 %cond13, label %then14, label %else15, !dbg !132

then14:                                           ; preds = %merge7
  store i64 0, ptr %s, align 8, !dbg !134, !tbaa !13
  br label %merge16, !dbg !134

else15:                                           ; preds = %merge7
  br label %merge16, !dbg !134

merge16:                                          ; preds = %else15, %then14
  %ifval17 = phi i64 [ 0, %then14 ], [ 0, %else15 ], !dbg !134
  %s18 = load i64, ptr %s, align 8, !dbg !134, !tbaa !13
  %gt19 = icmp sgt i64 %s18, 281474976710655, !dbg !134
  %gt.i6420 = zext i1 %gt19 to i64, !dbg !134
  %cond21 = trunc i64 %gt.i6420 to i1, !dbg !134
  br i1 %cond21, label %then22, label %else23, !dbg !134

then22:                                           ; preds = %merge16
  store i64 281474976710655, ptr %s, align 8, !dbg !135, !tbaa !13
  br label %merge24, !dbg !135

else23:                                           ; preds = %merge16
  br label %merge24, !dbg !135

merge24:                                          ; preds = %else23, %then22
  %ifval25 = phi i64 [ 281474976710655, %then22 ], [ 0, %else23 ], !dbg !135
  %w26 = load i64, ptr %w, align 8, !dbg !136, !tbaa !13
  %mul = mul i64 %w26, 281474976710656, !dbg !136
  %s27 = load i64, ptr %s, align 8, !dbg !136, !tbaa !13
  %add = add i64 %mul, %s27, !dbg !136
  ret i64 %add, !dbg !136
}

define i64 @ipc_worker_status(i64 %0) !dbg !137 {
entry:
  %code = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %code, align 8, !dbg !136
  %code1 = load i64, ptr %code, align 8, !dbg !136, !tbaa !13
  %eq = icmp eq i64 %code1, 0, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !138, !tbaa !13
  %eq3 = icmp eq i64 %code2, 1, !dbg !138
  %eq.i644 = zext i1 %eq3 to i64, !dbg !138
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !138
  br i1 %cond5, label %then6, label %else7, !dbg !138

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !139

else7:                                            ; preds = %merge
  br label %merge8, !dbg !139

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !139, !tbaa !13
  %eq10 = icmp eq i64 %code9, 2, !dbg !139
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !139
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !139
  br i1 %cond12, label %then13, label %else14, !dbg !139

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !140

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !140

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !140, !tbaa !13
  %eq17 = icmp eq i64 %code16, 3, !dbg !140
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !140
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !140
  br i1 %cond19, label %then20, label %else21, !dbg !140

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !141

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !141

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !142
}

define i64 @ipc_validate_worker_id(i64 %0) !dbg !143 {
entry:
  %id = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %id, align 8, !dbg !142
  %id1 = load i64, ptr %id, align 8, !dbg !142, !tbaa !13
  %lt = icmp slt i64 %id1, 0, !dbg !142
  %lt.i64 = zext i1 %lt to i64, !dbg !142
  %cond = trunc i64 %lt.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i64 0, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !144, !tbaa !13
  %gt = icmp sgt i64 %id2, 255, !dbg !144
  %gt.i64 = zext i1 %gt to i64, !dbg !144
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !144
  br i1 %cond3, label %then4, label %else5, !dbg !144

then4:                                            ; preds = %merge
  ret i64 0, !dbg !145

else5:                                            ; preds = %merge
  br label %merge6, !dbg !145

merge6:                                           ; preds = %else5
  ret i64 1, !dbg !146
}

define i64 @ipc_batch_progress(i64 %0, i64 %1) !dbg !147 {
entry:
  %done = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %done, align 8, !dbg !146
  %total = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %total, align 8, !dbg !146
  %total1 = load i64, ptr %total, align 8, !dbg !146, !tbaa !13
  %le = icmp sle i64 %total1, 0, !dbg !146
  %le.i64 = zext i1 %le to i64, !dbg !146
  %cond = trunc i64 %le.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %done2 = load i64, ptr %done, align 8, !dbg !154, !tbaa !13
  %call = call i64 @_ipc_i64_to_string(i64 %done2), !dbg !154
  %d_str = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %d_str, align 8, !dbg !154
    #dbg_declare(ptr %d_str, !149, !DIExpression(), !155)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !156
  ret i64 %concat, !dbg !156

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %pct = alloca i64, align 8, !dbg !157
  %done3 = load i64, ptr %done, align 8, !dbg !157, !tbaa !13
  %mul = mul i64 %done3, 100, !dbg !157
  %total4 = load i64, ptr %total, align 8, !dbg !157, !tbaa !13
  %div = sdiv i64 %mul, %total4, !dbg !157
  store i64 %div, ptr %pct, align 8, !dbg !157, !tbaa !13
    #dbg_declare(ptr %pct, !150, !DIExpression(), !158)
  %pct5 = load i64, ptr %pct, align 8, !dbg !157, !tbaa !13
  %lt = icmp slt i64 %pct5, 0, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond6, label %then7, label %else8, !dbg !157

then7:                                            ; preds = %merge
  store i64 0, ptr %pct, align 8, !dbg !159, !tbaa !13
  br label %merge9, !dbg !159

else8:                                            ; preds = %merge
  br label %merge9, !dbg !159

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 0, %then7 ], [ 0, %else8 ], !dbg !159
  %pct10 = load i64, ptr %pct, align 8, !dbg !159, !tbaa !13
  %gt = icmp sgt i64 %pct10, 100, !dbg !159
  %gt.i64 = zext i1 %gt to i64, !dbg !159
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !159
  br i1 %cond11, label %then12, label %else13, !dbg !159

then12:                                           ; preds = %merge9
  store i64 100, ptr %pct, align 8, !dbg !160, !tbaa !13
  br label %merge14, !dbg !160

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !160

merge14:                                          ; preds = %else13, %then12
  %ifval15 = phi i64 [ 100, %then12 ], [ 0, %else13 ], !dbg !160
  %done16 = load i64, ptr %done, align 8, !dbg !161, !tbaa !13
  %call17 = call i64 @_ipc_i64_to_string(i64 %done16), !dbg !161
  %d_str18 = alloca i64, align 8, !dbg !161
  store i64 %call17, ptr %d_str18, align 8, !dbg !161
    #dbg_declare(ptr %d_str18, !151, !DIExpression(), !162)
  %total19 = load i64, ptr %total, align 8, !dbg !163, !tbaa !13
  %call20 = call i64 @_ipc_i64_to_string(i64 %total19), !dbg !163
  %t_str = alloca i64, align 8, !dbg !163
  store i64 %call20, ptr %t_str, align 8, !dbg !163
    #dbg_declare(ptr %t_str, !152, !DIExpression(), !164)
  %pct21 = load i64, ptr %pct, align 8, !dbg !165, !tbaa !13
  %call22 = call i64 @_ipc_i64_to_string(i64 %pct21), !dbg !165
  %p_str = alloca i64, align 8, !dbg !165
  store i64 %call22, ptr %p_str, align 8, !dbg !165
    #dbg_declare(ptr %p_str, !153, !DIExpression(), !166)
  %concat23 = call i64 @__vela_string_concat(i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !167
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 %call20), !dbg !167
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !167
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 %call22), !dbg !167
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !167
  ret i64 %concat27, !dbg !167
}

define i64 @ipc_protocol_version() !dbg !168 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !169
}

define i64 @ipc_heartbeat_message(i64 %0, i64 %1) !dbg !170 {
entry:
  %worker_id = alloca i64, align 8, !dbg !169
  store i64 %0, ptr %worker_id, align 8, !dbg !169
  %status = alloca i64, align 8, !dbg !169
  store i64 %1, ptr %status, align 8, !dbg !169
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !174, !tbaa !13
  %call = call i64 @_ipc_i64_to_string(i64 %worker_id1), !dbg !174
  %id_str = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %id_str, align 8, !dbg !174
    #dbg_declare(ptr %id_str, !172, !DIExpression(), !175)
  %status2 = load i64, ptr %status, align 8, !dbg !176, !tbaa !13
  %call3 = call i64 @ipc_worker_status(i64 %status2), !dbg !176
  %st_str = alloca i64, align 8, !dbg !176
  store i64 %call3, ptr %st_str, align 8, !dbg !176
    #dbg_declare(ptr %st_str, !173, !DIExpression(), !177)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call), !dbg !178
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !178
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 %call3), !dbg !178
  ret i64 %concat5, !dbg !178
}

define i64 @ipc_heartbeat_worker(i64 %0) !dbg !179 {
entry:
  %msg = alloca i64, align 8, !dbg !178
  store i64 %0, ptr %msg, align 8, !dbg !178
  %msg1 = load i64, ptr %msg, align 8, !dbg !185, !tbaa !13
  %call = call i64 @ipc_message_tag(i64 %msg1), !dbg !185
  %tag = alloca i64, align 8, !dbg !185
  store i64 %call, ptr %tag, align 8, !dbg !185
    #dbg_declare(ptr %tag, !181, !DIExpression(), !186)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !185
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !185
  %strne = zext i1 %strne.cmp to i64, !dbg !185
  %cond = trunc i64 %strne to i1, !dbg !185
  br i1 %cond, label %then, label %else, !dbg !185

then:                                             ; preds = %entry
  ret i64 -1, !dbg !187

else:                                             ; preds = %entry
  br label %merge, !dbg !187

merge:                                            ; preds = %else
  %msg2 = load i64, ptr %msg, align 8, !dbg !188, !tbaa !13
  %call3 = call i64 @ipc_message_payload(i64 %msg2), !dbg !188
  %rest = alloca i64, align 8, !dbg !188
  store i64 %call3, ptr %rest, align 8, !dbg !188
    #dbg_declare(ptr %rest, !182, !DIExpression(), !189)
  %call4 = call i64 @_ipc_find_byte(i64 %call3, i64 58), !dbg !190
  %sep = alloca i64, align 8, !dbg !190
  store i64 %call4, ptr %sep, align 8, !dbg !190
    #dbg_declare(ptr %sep, !183, !DIExpression(), !191)
  %lt = icmp slt i64 %call4, 1, !dbg !190
  %lt.i64 = zext i1 %lt to i64, !dbg !190
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !190
  br i1 %cond5, label %then6, label %else7, !dbg !190

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !192

else7:                                            ; preds = %merge
  br label %merge8, !dbg !192

merge8:                                           ; preds = %else7
  %call9 = call i64 @slice(i64 %call3, i64 0, i64 %call4), !dbg !193
  %id_str = alloca i64, align 8, !dbg !193
  store i64 %call9, ptr %id_str, align 8, !dbg !193
    #dbg_declare(ptr %id_str, !184, !DIExpression(), !194)
  %call10 = call i64 @ipc_deserialize_i64(i64 %call9), !dbg !195
  ret i64 %call10, !dbg !195
}

declare i64 @str_eq(i64, i64)

define i64 @ipc_task_message(i64 %0, i64 %1) !dbg !196 {
entry:
  %worker_id = alloca i64, align 8, !dbg !195
  store i64 %0, ptr %worker_id, align 8, !dbg !195
  %file_path = alloca i64, align 8, !dbg !195
  store i64 %1, ptr %file_path, align 8, !dbg !195
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !199, !tbaa !13
  %call = call i64 @_ipc_i64_to_string(i64 %worker_id1), !dbg !199
  %id_str = alloca i64, align 8, !dbg !199
  store i64 %call, ptr %id_str, align 8, !dbg !199
    #dbg_declare(ptr %id_str, !198, !DIExpression(), !200)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call), !dbg !201
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !201
  %file_path3 = load i64, ptr %file_path, align 8, !dbg !201, !tbaa !13
  %concat4 = call i64 @__vela_string_concat(i64 %concat2, i64 %file_path3), !dbg !201
  ret i64 %concat4, !dbg !201
}

define i64 @ipc_task_file(i64 %0) !dbg !202 {
entry:
  %msg = alloca i64, align 8, !dbg !201
  store i64 %0, ptr %msg, align 8, !dbg !201
  %msg1 = load i64, ptr %msg, align 8, !dbg !207, !tbaa !13
  %call = call i64 @ipc_message_tag(i64 %msg1), !dbg !207
  %tag = alloca i64, align 8, !dbg !207
  store i64 %call, ptr %tag, align 8, !dbg !207
    #dbg_declare(ptr %tag, !204, !DIExpression(), !208)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !207
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !207
  %strne = zext i1 %strne.cmp to i64, !dbg !207
  %cond = trunc i64 %strne to i1, !dbg !207
  br i1 %cond, label %then, label %else, !dbg !207

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !209

else:                                             ; preds = %entry
  br label %merge, !dbg !209

merge:                                            ; preds = %else
  %msg2 = load i64, ptr %msg, align 8, !dbg !210, !tbaa !13
  %call3 = call i64 @ipc_message_payload(i64 %msg2), !dbg !210
  %rest = alloca i64, align 8, !dbg !210
  store i64 %call3, ptr %rest, align 8, !dbg !210
    #dbg_declare(ptr %rest, !205, !DIExpression(), !211)
  %call4 = call i64 @_ipc_find_byte(i64 %call3, i64 58), !dbg !212
  %sep = alloca i64, align 8, !dbg !212
  store i64 %call4, ptr %sep, align 8, !dbg !212
    #dbg_declare(ptr %sep, !206, !DIExpression(), !213)
  %lt = icmp slt i64 %call4, 0, !dbg !212
  %lt.i64 = zext i1 %lt to i64, !dbg !212
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !212
  br i1 %cond5, label %then6, label %else7, !dbg !212

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !214

else7:                                            ; preds = %merge
  br label %merge8, !dbg !214

merge8:                                           ; preds = %else7
  %add = add i64 %call4, 1, !dbg !215
  %call9 = call i64 @len(i64 %call3), !dbg !215
  %call10 = call i64 @slice(i64 %call3, i64 %add, i64 %call9), !dbg !215
  ret i64 %call10, !dbg !215
}

define i64 @ipc_result_message(i64 %0, i64 %1) !dbg !216 {
entry:
  %worker_id = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %worker_id, align 8, !dbg !215
  %success = alloca i64, align 8, !dbg !215
  store i64 %1, ptr %success, align 8, !dbg !215
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !220, !tbaa !13
  %call = call i64 @_ipc_i64_to_string(i64 %worker_id1), !dbg !220
  %id_str = alloca i64, align 8, !dbg !220
  store i64 %call, ptr %id_str, align 8, !dbg !220
    #dbg_declare(ptr %id_str, !218, !DIExpression(), !221)
  %status_str = alloca i64, align 8, !dbg !222
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %status_str, align 8, !dbg !222, !tbaa !13
    #dbg_declare(ptr %status_str, !219, !DIExpression(), !223)
  %success2 = load i64, ptr %success, align 8, !dbg !222, !tbaa !13
  %eq = icmp eq i64 %success2, 1, !dbg !222
  %eq.i64 = zext i1 %eq to i64, !dbg !222
  %cond = trunc i64 %eq.i64 to i1, !dbg !222
  br i1 %cond, label %then, label %else, !dbg !222

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %status_str, align 8, !dbg !224, !tbaa !13
  br label %merge, !dbg !224

else:                                             ; preds = %entry
  br label %merge, !dbg !224

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !224
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %call), !dbg !225
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !225
  %status_str4 = load i64, ptr %status_str, align 8, !dbg !225, !tbaa !13
  %concat5 = call i64 @__vela_string_concat(i64 %concat3, i64 %status_str4), !dbg !225
  ret i64 %concat5, !dbg !225
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/ipc.vl", directory: ".")
!2 = distinct !DISubprogram(name: "_ipc_i64_to_string", linkageName: "_ipc_i64_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12}
!6 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 14, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "negative", scope: !2, file: !1, line: 15, type: !7)
!9 = !DILocalVariable(name: "result", scope: !2, file: !1, line: 20, type: !7)
!10 = !DILocalVariable(name: "digit", scope: !2, file: !1, line: 22, type: !7)
!11 = !DILocalVariable(name: "ch", scope: !2, file: !1, line: 23, type: !7)
!12 = !DILocalVariable(name: "d_str", scope: !2, file: !1, line: 24, type: !7)
!13 = !{!14, !14, i64 0}
!14 = !{!"vela_i64", !15, i64 0}
!15 = !{!"omnipotent_char", !16, i64 0}
!16 = !{!"Vela TBAA"}
!17 = !DILocation(line: 13, column: 19, scope: !2)
!18 = !DILocation(line: 14, column: 5, scope: !2)
!19 = !DILocation(line: 14, scope: !2)
!20 = !DILocation(line: 15, column: 5, scope: !2)
!21 = !DILocation(line: 15, scope: !2)
!22 = !DILocation(line: 17, column: 18, scope: !2)
!23 = !DILocation(line: 18, column: 11, scope: !2)
!24 = !DILocation(line: 20, column: 5, scope: !2)
!25 = !DILocation(line: 20, scope: !2)
!26 = !DILocation(line: 21, column: 5, scope: !2)
!27 = !DILocation(line: 22, column: 9, scope: !2)
!28 = !DILocation(line: 22, scope: !2)
!29 = !DILocation(line: 23, column: 9, scope: !2)
!30 = !DILocation(line: 23, scope: !2)
!31 = !DILocation(line: 24, column: 9, scope: !2)
!32 = !DILocation(line: 24, scope: !2)
!33 = !DILocation(line: 25, column: 16, scope: !2)
!34 = !DILocation(line: 26, column: 11, scope: !2)
!35 = !DILocation(line: 29, column: 16, scope: !2)
!36 = !DILocation(line: 31, column: 5, scope: !2)
!37 = distinct !DISubprogram(name: "_ipc_is_digit_byte", linkageName: "_ipc_is_digit_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 36, column: 30, scope: !37)
!39 = !DILocation(line: 37, column: 5, scope: !37)
!40 = distinct !DISubprogram(name: "_ipc_find_byte", linkageName: "_ipc_find_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 42, column: 5, scope: !40)
!42 = !DILocation(line: 43, column: 29, scope: !40)
!43 = !DILocation(line: 45, column: 5, scope: !40)
!44 = distinct !DISubprogram(name: "_ipc_pad4", linkageName: "_ipc_pad4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 50, column: 18, scope: !44)
!46 = !DILocation(line: 52, column: 9, scope: !44)
!47 = !DILocation(line: 55, column: 9, scope: !44)
!48 = !DILocation(line: 58, column: 9, scope: !44)
!49 = !DILocation(line: 60, column: 5, scope: !44)
!50 = distinct !DISubprogram(name: "ipc_message_new", linkageName: "ipc_message_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 69, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "ipc_message_tag", linkageName: "ipc_message_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 74, column: 5, scope: !52)
!54 = !DILocation(line: 77, column: 13, scope: !52)
!55 = !DILocation(line: 80, column: 5, scope: !52)
!56 = distinct !DISubprogram(name: "ipc_message_payload", linkageName: "ipc_message_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 85, column: 5, scope: !56)
!58 = !DILocation(line: 88, column: 13, scope: !56)
!59 = !DILocation(line: 91, column: 5, scope: !56)
!60 = distinct !DISubprogram(name: "ipc_message_is_valid", linkageName: "ipc_message_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 97, column: 25, scope: !60)
!62 = !DILocation(line: 98, column: 5, scope: !60)
!63 = !DILocation(line: 104, column: 13, scope: !60)
!64 = !DILocation(line: 107, column: 5, scope: !60)
!65 = !DILocation(line: 102, column: 17, scope: !60)
!66 = distinct !DISubprogram(name: "ipc_pipe_name", linkageName: "ipc_pipe_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68}
!68 = !DILocalVariable(name: "id_str", scope: !66, file: !1, line: 144, type: !7)
!69 = !DILocation(line: 144, column: 5, scope: !66)
!70 = !DILocation(line: 144, scope: !66)
!71 = !DILocation(line: 145, column: 5, scope: !66)
!72 = distinct !DISubprogram(name: "ipc_serialize_i64", linkageName: "ipc_serialize_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 159, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "ipc_deserialize_i64", linkageName: "ipc_deserialize_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79}
!76 = !DILocalVariable(name: "start", scope: !74, file: !1, line: 165, type: !7)
!77 = !DILocalVariable(name: "negative", scope: !74, file: !1, line: 166, type: !7)
!78 = !DILocalVariable(name: "result", scope: !74, file: !1, line: 173, type: !7)
!79 = !DILocalVariable(name: "b", scope: !74, file: !1, line: 175, type: !7)
!80 = !DILocation(line: 164, column: 23, scope: !74)
!81 = !DILocation(line: 165, column: 5, scope: !74)
!82 = !DILocation(line: 165, scope: !74)
!83 = !DILocation(line: 166, column: 5, scope: !74)
!84 = !DILocation(line: 166, scope: !74)
!85 = !DILocation(line: 169, column: 18, scope: !74)
!86 = !DILocation(line: 170, column: 15, scope: !74)
!87 = !DILocation(line: 172, column: 27, scope: !74)
!88 = !DILocation(line: 173, column: 5, scope: !74)
!89 = !DILocation(line: 173, scope: !74)
!90 = !DILocation(line: 174, column: 5, scope: !74)
!91 = !DILocation(line: 175, column: 9, scope: !74)
!92 = !DILocation(line: 175, scope: !74)
!93 = !DILocation(line: 177, column: 16, scope: !74)
!94 = !DILocation(line: 176, column: 40, scope: !74)
!95 = !DILocation(line: 180, column: 16, scope: !74)
!96 = !DILocation(line: 182, column: 5, scope: !74)
!97 = distinct !DISubprogram(name: "ipc_frame_encode", linkageName: "ipc_frame_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "len_str", scope: !97, file: !1, line: 211, type: !7)
!100 = !DILocation(line: 210, column: 28, scope: !97)
!101 = !DILocation(line: 211, column: 5, scope: !97)
!102 = !DILocation(line: 211, scope: !97)
!103 = !DILocation(line: 212, column: 5, scope: !97)
!104 = distinct !DISubprogram(name: "ipc_frame_decode_len", linkageName: "ipc_frame_decode_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107}
!106 = !DILocalVariable(name: "result", scope: !104, file: !1, line: 222, type: !7)
!107 = !DILocalVariable(name: "b", scope: !104, file: !1, line: 224, type: !7)
!108 = !DILocation(line: 219, column: 26, scope: !104)
!109 = !DILocation(line: 221, column: 25, scope: !104)
!110 = !DILocation(line: 222, column: 5, scope: !104)
!111 = !DILocation(line: 222, scope: !104)
!112 = !DILocation(line: 223, column: 5, scope: !104)
!113 = !DILocation(line: 224, column: 9, scope: !104)
!114 = !DILocation(line: 224, scope: !104)
!115 = !DILocation(line: 226, column: 16, scope: !104)
!116 = !DILocation(line: 228, column: 5, scope: !104)
!117 = !DILocation(line: 225, column: 40, scope: !104)
!118 = distinct !DISubprogram(name: "ipc_frame_decode_data", linkageName: "ipc_frame_decode_data", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 234, column: 26, scope: !118)
!120 = !DILocation(line: 236, column: 25, scope: !118)
!121 = !DILocation(line: 238, column: 5, scope: !118)
!122 = !DILocation(line: 239, column: 47, scope: !118)
!123 = !DILocation(line: 241, column: 5, scope: !118)
!124 = distinct !DISubprogram(name: "ipc_channel_id", linkageName: "ipc_channel_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127}
!126 = !DILocalVariable(name: "w", scope: !124, file: !1, line: 272, type: !7)
!127 = !DILocalVariable(name: "s", scope: !124, file: !1, line: 276, type: !7)
!128 = !DILocation(line: 272, column: 5, scope: !124)
!129 = !DILocation(line: 272, scope: !124)
!130 = !DILocation(line: 273, column: 18, scope: !124)
!131 = !DILocation(line: 275, column: 22, scope: !124)
!132 = !DILocation(line: 276, column: 5, scope: !124)
!133 = !DILocation(line: 276, scope: !124)
!134 = !DILocation(line: 277, column: 18, scope: !124)
!135 = !DILocation(line: 279, column: 32, scope: !124)
!136 = !DILocation(line: 280, column: 5, scope: !124)
!137 = distinct !DISubprogram(name: "ipc_worker_status", linkageName: "ipc_worker_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 286, column: 20, scope: !137)
!139 = !DILocation(line: 287, column: 20, scope: !137)
!140 = !DILocation(line: 288, column: 20, scope: !137)
!141 = !DILocation(line: 289, column: 20, scope: !137)
!142 = !DILocation(line: 290, column: 5, scope: !137)
!143 = distinct !DISubprogram(name: "ipc_validate_worker_id", linkageName: "ipc_validate_worker_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = !DILocation(line: 296, column: 17, scope: !143)
!145 = !DILocation(line: 297, column: 19, scope: !143)
!146 = !DILocation(line: 298, column: 5, scope: !143)
!147 = distinct !DISubprogram(name: "ipc_batch_progress", linkageName: "ipc_batch_progress", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152, !153}
!149 = !DILocalVariable(name: "d_str", scope: !147, file: !1, line: 334, type: !7)
!150 = !DILocalVariable(name: "pct", scope: !147, file: !1, line: 337, type: !7)
!151 = !DILocalVariable(name: "d_str", scope: !147, file: !1, line: 340, type: !7)
!152 = !DILocalVariable(name: "t_str", scope: !147, file: !1, line: 341, type: !7)
!153 = !DILocalVariable(name: "p_str", scope: !147, file: !1, line: 342, type: !7)
!154 = !DILocation(line: 334, column: 9, scope: !147)
!155 = !DILocation(line: 334, scope: !147)
!156 = !DILocation(line: 335, column: 9, scope: !147)
!157 = !DILocation(line: 337, column: 5, scope: !147)
!158 = !DILocation(line: 337, scope: !147)
!159 = !DILocation(line: 338, column: 22, scope: !147)
!160 = !DILocation(line: 339, column: 24, scope: !147)
!161 = !DILocation(line: 340, column: 5, scope: !147)
!162 = !DILocation(line: 340, scope: !147)
!163 = !DILocation(line: 341, column: 5, scope: !147)
!164 = !DILocation(line: 341, scope: !147)
!165 = !DILocation(line: 342, column: 5, scope: !147)
!166 = !DILocation(line: 342, scope: !147)
!167 = !DILocation(line: 343, column: 5, scope: !147)
!168 = distinct !DISubprogram(name: "ipc_protocol_version", linkageName: "ipc_protocol_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!169 = !DILocation(line: 348, column: 5, scope: !168)
!170 = distinct !DISubprogram(name: "ipc_heartbeat_message", linkageName: "ipc_heartbeat_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173}
!172 = !DILocalVariable(name: "id_str", scope: !170, file: !1, line: 368, type: !7)
!173 = !DILocalVariable(name: "st_str", scope: !170, file: !1, line: 369, type: !7)
!174 = !DILocation(line: 368, column: 5, scope: !170)
!175 = !DILocation(line: 368, scope: !170)
!176 = !DILocation(line: 369, column: 5, scope: !170)
!177 = !DILocation(line: 369, scope: !170)
!178 = !DILocation(line: 370, column: 5, scope: !170)
!179 = distinct !DISubprogram(name: "ipc_heartbeat_worker", linkageName: "ipc_heartbeat_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181, !182, !183, !184}
!181 = !DILocalVariable(name: "tag", scope: !179, file: !1, line: 377, type: !7)
!182 = !DILocalVariable(name: "rest", scope: !179, file: !1, line: 379, type: !7)
!183 = !DILocalVariable(name: "sep", scope: !179, file: !1, line: 381, type: !7)
!184 = !DILocalVariable(name: "id_str", scope: !179, file: !1, line: 383, type: !7)
!185 = !DILocation(line: 377, column: 5, scope: !179)
!186 = !DILocation(line: 377, scope: !179)
!187 = !DILocation(line: 378, column: 29, scope: !179)
!188 = !DILocation(line: 379, column: 5, scope: !179)
!189 = !DILocation(line: 379, scope: !179)
!190 = !DILocation(line: 381, column: 5, scope: !179)
!191 = !DILocation(line: 381, scope: !179)
!192 = !DILocation(line: 382, column: 18, scope: !179)
!193 = !DILocation(line: 383, column: 5, scope: !179)
!194 = !DILocation(line: 383, scope: !179)
!195 = !DILocation(line: 384, column: 5, scope: !179)
!196 = distinct !DISubprogram(name: "ipc_task_message", linkageName: "ipc_task_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198}
!198 = !DILocalVariable(name: "id_str", scope: !196, file: !1, line: 389, type: !7)
!199 = !DILocation(line: 389, column: 5, scope: !196)
!200 = !DILocation(line: 389, scope: !196)
!201 = !DILocation(line: 390, column: 5, scope: !196)
!202 = distinct !DISubprogram(name: "ipc_task_file", linkageName: "ipc_task_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205, !206}
!204 = !DILocalVariable(name: "tag", scope: !202, file: !1, line: 397, type: !7)
!205 = !DILocalVariable(name: "rest", scope: !202, file: !1, line: 399, type: !7)
!206 = !DILocalVariable(name: "sep", scope: !202, file: !1, line: 400, type: !7)
!207 = !DILocation(line: 397, column: 5, scope: !202)
!208 = !DILocation(line: 397, scope: !202)
!209 = !DILocation(line: 398, column: 24, scope: !202)
!210 = !DILocation(line: 399, column: 5, scope: !202)
!211 = !DILocation(line: 399, scope: !202)
!212 = !DILocation(line: 400, column: 5, scope: !202)
!213 = !DILocation(line: 400, scope: !202)
!214 = !DILocation(line: 401, column: 18, scope: !202)
!215 = !DILocation(line: 402, column: 5, scope: !202)
!216 = distinct !DISubprogram(name: "ipc_result_message", linkageName: "ipc_result_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219}
!218 = !DILocalVariable(name: "id_str", scope: !216, file: !1, line: 407, type: !7)
!219 = !DILocalVariable(name: "status_str", scope: !216, file: !1, line: 408, type: !7)
!220 = !DILocation(line: 407, column: 5, scope: !216)
!221 = !DILocation(line: 407, scope: !216)
!222 = !DILocation(line: 408, column: 5, scope: !216)
!223 = !DILocation(line: 408, scope: !216)
!224 = !DILocation(line: 410, column: 20, scope: !216)
!225 = !DILocation(line: 412, column: 5, scope: !216)
