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

declare void @println(ptr)

define internal ptr @_ipc_i64_to_string(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %val1 = load i64, ptr %val, align 8
  %eq = icmp eq i64 %val1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !14
  %val2 = load i64, ptr %val, align 8, !dbg !14
  store i64 %val2, ptr %n, align 8, !dbg !14
    #dbg_declare(ptr %n, !6, !DIExpression(), !15)
  %negative = alloca i64, align 8, !dbg !16
  store i64 0, ptr %negative, align 8, !dbg !16
    #dbg_declare(ptr %negative, !8, !DIExpression(), !17)
  %n3 = load i64, ptr %n, align 8, !dbg !16
  %lt = icmp slt i64 %n3, 0, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond4, label %then5, label %else6, !dbg !16

then5:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !18
  %n8 = load i64, ptr %n, align 8, !dbg !19
  %sub = sub i64 0, %n8, !dbg !19
  store i64 %sub, ptr %n, align 8, !dbg !19
  br label %merge7, !dbg !19

else6:                                            ; preds = %merge
  br label %merge7, !dbg !19

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !19
  %result = alloca ptr, align 8, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !20
    #dbg_declare(ptr %result, !9, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !22
  %gt = icmp sgt i64 %n9, 0, !dbg !22
  %gt.i64 = zext i1 %gt to i64, !dbg !22
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !22
  br i1 %cond10, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !23
  %rem = srem i64 %n11, 10, !dbg !23
  %digit = alloca i64, align 8, !dbg !23
  store i64 %rem, ptr %digit, align 8, !dbg !23
    #dbg_declare(ptr %digit, !10, !DIExpression(), !24)
  %ch = alloca i64, align 8, !dbg !25
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %ch, align 8, !dbg !25
    #dbg_declare(ptr %ch, !11, !DIExpression(), !26)
  %add = add i64 %rem, 1, !dbg !27
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !27
  %r.nat = ptrtoint ptr %call to i64, !dbg !27
  %d_str = alloca i64, align 8, !dbg !27
  store i64 %r.nat, ptr %d_str, align 8, !dbg !27
    #dbg_declare(ptr %d_str, !12, !DIExpression(), !28)
  %result12 = load ptr, ptr %result, align 8, !dbg !29
  %concat = call ptr @__vela_string_concat(i64 %r.nat, ptr %result12), !dbg !29
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !29
  store i64 %concat.i64, ptr %result, align 8, !dbg !29
  %n13 = load i64, ptr %n, align 8, !dbg !30
  %div = sdiv i64 %n13, 10, !dbg !30
  store i64 %div, ptr %n, align 8, !dbg !30
  br label %while.cond, !dbg !30

while.end:                                        ; preds = %while.cond
  %negative14 = load i64, ptr %negative, align 8, !dbg !30
  %cond15 = trunc i64 %negative14 to i1, !dbg !30
  br i1 %cond15, label %then16, label %else17, !dbg !30

then16:                                           ; preds = %while.end
  %result19 = load ptr, ptr %result, align 8, !dbg !31
  %concat20 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %result19), !dbg !31
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !31
  store i64 %concat.i6421, ptr %result, align 8, !dbg !31
  br label %merge18, !dbg !31

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !31

merge18:                                          ; preds = %else17, %then16
  %ifval22 = phi i64 [ %concat.i6421, %then16 ], [ 0, %else17 ], !dbg !31
  %result23 = load ptr, ptr %result, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %result23 to i64, !dbg !32
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

declare ptr @slice(ptr, i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define internal i1 @_ipc_is_digit_byte(i64 %0) !dbg !33 {
entry:
  %b = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %b, align 8, !dbg !32
  %b1 = load i64, ptr %b, align 8, !dbg !32
  %ge = icmp sge i64 %b1, 48, !dbg !32
  %ge.i64 = zext i1 %ge to i64, !dbg !32
  %and.l = trunc i64 %ge.i64 to i1, !dbg !32
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !32

and.rhs:                                          ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !32
  %le = icmp sle i64 %b2, 57, !dbg !32
  %le.i64 = zext i1 %le to i64, !dbg !32
  %and.r = trunc i64 %le.i64 to i1, !dbg !32
  br label %and.merge, !dbg !32

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %le.i64, %and.rhs ], !dbg !32
  %cond = trunc i64 %and to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !34

else:                                             ; preds = %and.merge
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  ret i1 false, !dbg !35
}

define internal i64 @_ipc_find_byte(ptr %0, i64 %1) !dbg !36 {
entry:
  %s = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %s, align 8, !dbg !35
  %target = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %target, align 8, !dbg !35
  %s1 = load ptr, ptr %s, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !37
  %call = call i64 @len(i64 %v.i64), !dbg !37
  %i = alloca i64, align 8, !dbg !37
  store i64 0, ptr %i, align 8, !dbg !37
  br label %for.cond, !dbg !37

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !37
  %cmp = icmp slt i64 %i2, %call, !dbg !37
  br i1 %cmp, label %for.body, label %for.end, !dbg !37

for.body:                                         ; preds = %for.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !37
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !37
  %i5 = load i64, ptr %i, align 8, !dbg !37
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !37
  %target6 = load i64, ptr %target, align 8, !dbg !37
  %eq = icmp eq i64 %chr, %target6, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !38
  %i.next = add i64 %i.cur, 1, !dbg !38
  store i64 %i.next, ptr %i, align 8, !dbg !38
  br label %for.cond, !dbg !38

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !39

then:                                             ; preds = %for.body
  %i7 = load i64, ptr %i, align 8, !dbg !38
  ret i64 %i7, !dbg !38

else:                                             ; preds = %for.body
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  br label %for.inc, !dbg !38
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal ptr @_ipc_pad4(i64 %0) !dbg !40 {
entry:
  %val = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %val, align 8, !dbg !39
  %val1 = load i64, ptr %val, align 8, !dbg !39
  %lt = icmp slt i64 %val1, 0, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !41
  %lt3 = icmp slt i64 %val2, 10, !dbg !41
  %lt.i644 = zext i1 %lt3 to i64, !dbg !41
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !41
  br i1 %cond5, label %then6, label %else7, !dbg !41

then6:                                            ; preds = %merge
  %val9 = load i64, ptr %val, align 8, !dbg !42
  %istr = call ptr @__vela_i64_to_string(i64 %val9), !dbg !42
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !42
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !42
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !42
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !42
  ret ptr %ret.ptr, !dbg !42

else7:                                            ; preds = %merge
  br label %merge8, !dbg !42

merge8:                                           ; preds = %else7
  %val10 = load i64, ptr %val, align 8, !dbg !42
  %lt11 = icmp slt i64 %val10, 100, !dbg !42
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !42
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !42
  br i1 %cond13, label %then14, label %else15, !dbg !42

then14:                                           ; preds = %merge8
  %val17 = load i64, ptr %val, align 8, !dbg !43
  %istr18 = call ptr @__vela_i64_to_string(i64 %val17), !dbg !43
  %istr.i6419 = ptrtoint ptr %istr18 to i64, !dbg !43
  %concat20 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr.i6419), !dbg !43
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !43
  %ret.ptr22 = inttoptr i64 %concat.i6421 to ptr, !dbg !43
  ret ptr %ret.ptr22, !dbg !43

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !43

merge16:                                          ; preds = %else15
  %val23 = load i64, ptr %val, align 8, !dbg !43
  %lt24 = icmp slt i64 %val23, 1000, !dbg !43
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !43
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !43
  br i1 %cond26, label %then27, label %else28, !dbg !43

then27:                                           ; preds = %merge16
  %val30 = load i64, ptr %val, align 8, !dbg !44
  %istr31 = call ptr @__vela_i64_to_string(i64 %val30), !dbg !44
  %istr.i6432 = ptrtoint ptr %istr31 to i64, !dbg !44
  %concat33 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %istr.i6432), !dbg !44
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !44
  %ret.ptr35 = inttoptr i64 %concat.i6434 to ptr, !dbg !44
  ret ptr %ret.ptr35, !dbg !44

else28:                                           ; preds = %merge16
  br label %merge29, !dbg !44

merge29:                                          ; preds = %else28
  %val36 = load i64, ptr %val, align 8, !dbg !45
  %call = call ptr @_ipc_i64_to_string(i64 %val36), !dbg !45
  %r.nat = ptrtoint ptr %call to i64, !dbg !45
  %ret.ptr37 = inttoptr i64 %r.nat to ptr, !dbg !45
  ret ptr %ret.ptr37, !dbg !45
}

declare ptr @__vela_i64_to_string(i64)

define ptr @ipc_message_new(ptr %0, ptr %1) !dbg !46 {
entry:
  %tag = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %tag, align 8, !dbg !45
  %payload = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %payload, align 8, !dbg !45
  %tag1 = load ptr, ptr %tag, align 8, !dbg !47
  %concat = call ptr @__vela_string_concat(ptr %tag1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !47
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !47
  %payload2 = load ptr, ptr %payload, align 8, !dbg !47
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %payload2), !dbg !47
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !47
  %ret.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47
}

define ptr @ipc_message_tag(ptr %0) !dbg !48 {
entry:
  %msg = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %msg, align 8, !dbg !47
  %msg1 = load ptr, ptr %msg, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %msg1 to i64, !dbg !49
  %call = call i64 @len(i64 %v.i64), !dbg !49
  %i = alloca i64, align 8, !dbg !49
  store i64 0, ptr %i, align 8, !dbg !49
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !49
  %cmp = icmp slt i64 %i2, %call, !dbg !49
  br i1 %cmp, label %for.body, label %for.end, !dbg !49

for.body:                                         ; preds = %for.cond
  %msg3 = load ptr, ptr %msg, align 8, !dbg !49
  %v.i644 = ptrtoint ptr %msg3 to i64, !dbg !49
  %i5 = load i64, ptr %i, align 8, !dbg !49
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !49
  %eq = icmp eq i64 %chr, 58, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !50
  %i.next = add i64 %i.cur, 1, !dbg !50
  store i64 %i.next, ptr %i, align 8, !dbg !50
  br label %for.cond, !dbg !50

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !51

then:                                             ; preds = %for.body
  %msg6 = load ptr, ptr %msg, align 8, !dbg !50
  %v.i647 = ptrtoint ptr %msg6 to i64, !dbg !50
  %i8 = load i64, ptr %i, align 8, !dbg !50
  %call9 = call ptr @slice(i64 %v.i647, i64 0, i64 %i8), !dbg !50
  %r.nat = ptrtoint ptr %call9 to i64, !dbg !50
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50

else:                                             ; preds = %for.body
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  br label %for.inc, !dbg !50
}

define ptr @ipc_message_payload(ptr %0) !dbg !52 {
entry:
  %msg = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %msg, align 8, !dbg !51
  %msg1 = load ptr, ptr %msg, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %msg1 to i64, !dbg !53
  %call = call i64 @len(i64 %v.i64), !dbg !53
  %i = alloca i64, align 8, !dbg !53
  store i64 0, ptr %i, align 8, !dbg !53
  br label %for.cond, !dbg !53

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !53
  %cmp = icmp slt i64 %i2, %call, !dbg !53
  br i1 %cmp, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %for.cond
  %msg3 = load ptr, ptr %msg, align 8, !dbg !53
  %v.i644 = ptrtoint ptr %msg3 to i64, !dbg !53
  %i5 = load i64, ptr %i, align 8, !dbg !53
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !53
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
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !55

then:                                             ; preds = %for.body
  %msg6 = load ptr, ptr %msg, align 8, !dbg !54
  %v.i647 = ptrtoint ptr %msg6 to i64, !dbg !54
  %i8 = load i64, ptr %i, align 8, !dbg !54
  %add = add i64 %i8, 1, !dbg !54
  %msg9 = load ptr, ptr %msg, align 8, !dbg !54
  %v.i6410 = ptrtoint ptr %msg9 to i64, !dbg !54
  %call11 = call i64 @len(i64 %v.i6410), !dbg !54
  %call12 = call ptr @slice(i64 %v.i647, i64 %add, i64 %call11), !dbg !54
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !54
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !54
  ret ptr %ret.ptr, !dbg !54

else:                                             ; preds = %for.body
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  br label %for.inc, !dbg !54
}

define i64 @ipc_message_is_valid(ptr %0) !dbg !56 {
entry:
  %msg = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %msg, align 8, !dbg !55
  %msg1 = load ptr, ptr %msg, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %msg1 to i64, !dbg !55
  %call = call i64 @len(i64 %v.i64), !dbg !55
  %eq = icmp eq i64 %call, 0, !dbg !55
  %eq.i64 = zext i1 %eq to i64, !dbg !55
  %cond = trunc i64 %eq.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret i64 0, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %msg2 = load ptr, ptr %msg, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %msg2 to i64, !dbg !58
  %call4 = call i64 @len(i64 %v.i643), !dbg !58
  %i = alloca i64, align 8, !dbg !58
  store i64 0, ptr %i, align 8, !dbg !58
  br label %for.cond, !dbg !58

for.cond:                                         ; preds = %for.inc, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !58
  %cmp = icmp slt i64 %i5, %call4, !dbg !58
  br i1 %cmp, label %for.body, label %for.end, !dbg !58

for.body:                                         ; preds = %for.cond
  %msg6 = load ptr, ptr %msg, align 8, !dbg !58
  %v.i647 = ptrtoint ptr %msg6 to i64, !dbg !58
  %i8 = load i64, ptr %i, align 8, !dbg !58
  %chr = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !58
  %eq9 = icmp eq i64 %chr, 58, !dbg !58
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !58
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !58
  br i1 %cond11, label %then12, label %else13, !dbg !58

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %i, align 8, !dbg !59
  %i.next = add i64 %i.cur, 1, !dbg !59
  store i64 %i.next, ptr %i, align 8, !dbg !59
  br label %for.cond, !dbg !59

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !60

then12:                                           ; preds = %for.body
  %i15 = load i64, ptr %i, align 8, !dbg !58
  %gt = icmp sgt i64 %i15, 0, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond16, label %then17, label %else18, !dbg !58

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !59

merge14:                                          ; preds = %else13
  br label %for.inc, !dbg !59

then17:                                           ; preds = %then12
  ret i64 1, !dbg !61

else18:                                           ; preds = %then12
  br label %merge19, !dbg !61

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !59
}

define ptr @ipc_pipe_name(ptr %0, i64 %1) !dbg !62 {
entry:
  %prefix = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %prefix, align 8, !dbg !60
  %id = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %id, align 8, !dbg !60
  %id1 = load i64, ptr %id, align 8, !dbg !65
  %call = call ptr @_ipc_i64_to_string(i64 %id1), !dbg !65
  %r.nat = ptrtoint ptr %call to i64, !dbg !65
  %id_str = alloca i64, align 8, !dbg !65
  store i64 %r.nat, ptr %id_str, align 8, !dbg !65
    #dbg_declare(ptr %id_str, !64, !DIExpression(), !66)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !67
  %concat = call ptr @__vela_string_concat(ptr %prefix2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !67
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !67
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat), !dbg !67
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !67
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !67
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !67
  %ret.ptr = inttoptr i64 %concat.i646 to ptr, !dbg !67
  ret ptr %ret.ptr, !dbg !67
}

define ptr @ipc_serialize_i64(i64 %0) !dbg !68 {
entry:
  %value = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %value, align 8, !dbg !67
  %value1 = load i64, ptr %value, align 8, !dbg !69
  %call = call ptr @_ipc_i64_to_string(i64 %value1), !dbg !69
  %r.nat = ptrtoint ptr %call to i64, !dbg !69
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !69
  ret ptr %ret.ptr, !dbg !69
}

define i64 @ipc_deserialize_i64(ptr %0) !dbg !70 {
entry:
  %s = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %s, align 8, !dbg !69
  %s1 = load ptr, ptr %s, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !69
  %call = call i64 @len(i64 %v.i64), !dbg !69
  %eq = icmp eq i64 %call, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i64 0, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !77
  store i64 0, ptr %start, align 8, !dbg !77
    #dbg_declare(ptr %start, !72, !DIExpression(), !78)
  %negative = alloca i64, align 8, !dbg !79
  store i64 0, ptr %negative, align 8, !dbg !79
    #dbg_declare(ptr %negative, !73, !DIExpression(), !80)
  %s2 = load ptr, ptr %s, align 8, !dbg !79
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !79
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !79
  %eq4 = icmp eq i64 %chr, 45, !dbg !79
  %eq.i645 = zext i1 %eq4 to i64, !dbg !79
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !79
  br i1 %cond6, label %then7, label %else8, !dbg !79

then7:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !81
  store i64 1, ptr %start, align 8, !dbg !82
  br label %merge9, !dbg !82

else8:                                            ; preds = %merge
  br label %merge9, !dbg !82

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 1, %then7 ], [ 0, %else8 ], !dbg !82
  %start10 = load i64, ptr %start, align 8, !dbg !82
  %s11 = load ptr, ptr %s, align 8, !dbg !82
  %v.i6412 = ptrtoint ptr %s11 to i64, !dbg !82
  %call13 = call i64 @len(i64 %v.i6412), !dbg !82
  %ge = icmp sge i64 %start10, %call13, !dbg !82
  %ge.i64 = zext i1 %ge to i64, !dbg !82
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !82
  br i1 %cond14, label %then15, label %else16, !dbg !82

then15:                                           ; preds = %merge9
  ret i64 0, !dbg !83

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !83

merge17:                                          ; preds = %else16
  %result = alloca i64, align 8, !dbg !84
  store i64 0, ptr %result, align 8, !dbg !84
    #dbg_declare(ptr %result, !74, !DIExpression(), !85)
  %start18 = load i64, ptr %start, align 8, !dbg !86
  %s19 = load ptr, ptr %s, align 8, !dbg !86
  %v.i6420 = ptrtoint ptr %s19 to i64, !dbg !86
  %call21 = call i64 @len(i64 %v.i6420), !dbg !86
  %i = alloca i64, align 8, !dbg !86
  store i64 %start18, ptr %i, align 8, !dbg !86
  br label %for.cond, !dbg !86

for.cond:                                         ; preds = %for.inc, %merge17
  %i22 = load i64, ptr %i, align 8, !dbg !86
  %cmp = icmp slt i64 %i22, %call21, !dbg !86
  br i1 %cmp, label %for.body, label %for.end, !dbg !86

for.body:                                         ; preds = %for.cond
  %s23 = load ptr, ptr %s, align 8, !dbg !87
  %v.i6424 = ptrtoint ptr %s23 to i64, !dbg !87
  %i25 = load i64, ptr %i, align 8, !dbg !87
  %chr26 = call i64 @byte_at(i64 %v.i6424, i64 %i25), !dbg !87
  %b = alloca i64, align 8, !dbg !87
  store i64 %chr26, ptr %b, align 8, !dbg !87
    #dbg_declare(ptr %b, !75, !DIExpression(), !88)
  %call27 = call i1 @_ipc_is_digit_byte(i64 %chr26), !dbg !87
  %p.nat = zext i1 %call27 to i64, !dbg !87
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !87
  %not = zext i1 %not.cmp to i64, !dbg !87
  %cond28 = trunc i64 %not to i1, !dbg !87
  br i1 %cond28, label %then29, label %else30, !dbg !87

for.inc:                                          ; preds = %merge31
  %i.cur = load i64, ptr %i, align 8, !dbg !89
  %i.next = add i64 %i.cur, 1, !dbg !89
  store i64 %i.next, ptr %i, align 8, !dbg !89
  br label %for.cond, !dbg !89

for.end:                                          ; preds = %for.cond
  %negative33 = load i64, ptr %negative, align 8, !dbg !89
  %cond34 = trunc i64 %negative33 to i1, !dbg !89
  br i1 %cond34, label %then35, label %else36, !dbg !89

then29:                                           ; preds = %for.body
  ret i64 0, !dbg !90

else30:                                           ; preds = %for.body
  br label %merge31, !dbg !90

merge31:                                          ; preds = %else30
  %result32 = load i64, ptr %result, align 8, !dbg !89
  %mul = mul i64 %result32, 10, !dbg !89
  %sub = sub i64 %chr26, 48, !dbg !89
  %add = add i64 %mul, %sub, !dbg !89
  store i64 %add, ptr %result, align 8, !dbg !89
  br label %for.inc, !dbg !89

then35:                                           ; preds = %for.end
  %result38 = load i64, ptr %result, align 8, !dbg !91
  %sub39 = sub i64 0, %result38, !dbg !91
  store i64 %sub39, ptr %result, align 8, !dbg !91
  br label %merge37, !dbg !91

else36:                                           ; preds = %for.end
  br label %merge37, !dbg !91

merge37:                                          ; preds = %else36, %then35
  %ifval40 = phi i64 [ %sub39, %then35 ], [ 0, %else36 ], !dbg !91
  %result41 = load i64, ptr %result, align 8, !dbg !92
  ret i64 %result41, !dbg !92
}

define ptr @ipc_frame_encode(ptr %0) !dbg !93 {
entry:
  %data = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %data, align 8, !dbg !92
  %data1 = load ptr, ptr %data, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %data1 to i64, !dbg !92
  %call = call i64 @len(i64 %v.i64), !dbg !92
  %gt = icmp sgt i64 %call, 9999, !dbg !92
  %gt.i64 = zext i1 %gt to i64, !dbg !92
  %cond = trunc i64 %gt.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %data2 = load ptr, ptr %data, align 8, !dbg !97
  %v.i643 = ptrtoint ptr %data2 to i64, !dbg !97
  %call4 = call i64 @len(i64 %v.i643), !dbg !97
  %call5 = call ptr @_ipc_pad4(i64 %call4), !dbg !97
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !97
  %len_str = alloca i64, align 8, !dbg !97
  store i64 %r.nat, ptr %len_str, align 8, !dbg !97
    #dbg_declare(ptr %len_str, !95, !DIExpression(), !98)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !99
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !99
  %data6 = load ptr, ptr %data, align 8, !dbg !99
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %data6), !dbg !99
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !99
  %ret.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !99
  ret ptr %ret.ptr, !dbg !99
}

define i64 @ipc_frame_decode_len(ptr %0) !dbg !100 {
entry:
  %frame = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %frame, align 8, !dbg !99
  %frame1 = load ptr, ptr %frame, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %frame1 to i64, !dbg !99
  %call = call i64 @len(i64 %v.i64), !dbg !99
  %lt = icmp slt i64 %call, 5, !dbg !99
  %lt.i64 = zext i1 %lt to i64, !dbg !99
  %cond = trunc i64 %lt.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  ret i64 0, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %frame2 = load ptr, ptr %frame, align 8, !dbg !104
  %v.i643 = ptrtoint ptr %frame2 to i64, !dbg !104
  %chr = call i64 @byte_at(i64 %v.i643, i64 4), !dbg !104
  %ne = icmp ne i64 %chr, 58, !dbg !104
  %ne.i64 = zext i1 %ne to i64, !dbg !104
  %cond4 = trunc i64 %ne.i64 to i1, !dbg !104
  br i1 %cond4, label %then5, label %else6, !dbg !104

then5:                                            ; preds = %merge
  ret i64 0, !dbg !105

else6:                                            ; preds = %merge
  br label %merge7, !dbg !105

merge7:                                           ; preds = %else6
  %result = alloca i64, align 8, !dbg !106
  store i64 0, ptr %result, align 8, !dbg !106
    #dbg_declare(ptr %result, !102, !DIExpression(), !107)
  %i = alloca i64, align 8, !dbg !108
  store i64 0, ptr %i, align 8, !dbg !108
  br label %for.cond, !dbg !108

for.cond:                                         ; preds = %for.inc, %merge7
  %i8 = load i64, ptr %i, align 8, !dbg !108
  %cmp = icmp slt i64 %i8, 4, !dbg !108
  br i1 %cmp, label %for.body, label %for.end, !dbg !108

for.body:                                         ; preds = %for.cond
  %frame9 = load ptr, ptr %frame, align 8, !dbg !109
  %v.i6410 = ptrtoint ptr %frame9 to i64, !dbg !109
  %i11 = load i64, ptr %i, align 8, !dbg !109
  %chr12 = call i64 @byte_at(i64 %v.i6410, i64 %i11), !dbg !109
  %b = alloca i64, align 8, !dbg !109
  store i64 %chr12, ptr %b, align 8, !dbg !109
    #dbg_declare(ptr %b, !103, !DIExpression(), !110)
  %call13 = call i1 @_ipc_is_digit_byte(i64 %chr12), !dbg !109
  %p.nat = zext i1 %call13 to i64, !dbg !109
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !109
  %not = zext i1 %not.cmp to i64, !dbg !109
  %cond14 = trunc i64 %not to i1, !dbg !109
  br i1 %cond14, label %then15, label %else16, !dbg !109

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !111
  %i.next = add i64 %i.cur, 1, !dbg !111
  store i64 %i.next, ptr %i, align 8, !dbg !111
  br label %for.cond, !dbg !111

for.end:                                          ; preds = %for.cond
  %result19 = load i64, ptr %result, align 8, !dbg !112
  ret i64 %result19, !dbg !112

then15:                                           ; preds = %for.body
  ret i64 0, !dbg !113

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !113

merge17:                                          ; preds = %else16
  %result18 = load i64, ptr %result, align 8, !dbg !111
  %mul = mul i64 %result18, 10, !dbg !111
  %sub = sub i64 %chr12, 48, !dbg !111
  %add = add i64 %mul, %sub, !dbg !111
  store i64 %add, ptr %result, align 8, !dbg !111
  br label %for.inc, !dbg !111
}

define ptr @ipc_frame_decode_data(ptr %0) !dbg !114 {
entry:
  %frame = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %frame, align 8, !dbg !112
  %frame1 = load ptr, ptr %frame, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %frame1 to i64, !dbg !112
  %call = call i64 @len(i64 %v.i64), !dbg !112
  %lt = icmp slt i64 %call, 5, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %frame2 = load ptr, ptr %frame, align 8, !dbg !115
  %v.i643 = ptrtoint ptr %frame2 to i64, !dbg !115
  %chr = call i64 @byte_at(i64 %v.i643, i64 4), !dbg !115
  %ne = icmp ne i64 %chr, 58, !dbg !115
  %ne.i64 = zext i1 %ne to i64, !dbg !115
  %cond4 = trunc i64 %ne.i64 to i1, !dbg !115
  br i1 %cond4, label %then5, label %else6, !dbg !115

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !116

else6:                                            ; preds = %merge
  br label %merge7, !dbg !116

merge7:                                           ; preds = %else6
  %i = alloca i64, align 8, !dbg !117
  store i64 0, ptr %i, align 8, !dbg !117
  br label %for.cond, !dbg !117

for.cond:                                         ; preds = %for.inc, %merge7
  %i8 = load i64, ptr %i, align 8, !dbg !117
  %cmp = icmp slt i64 %i8, 4, !dbg !117
  br i1 %cmp, label %for.body, label %for.end, !dbg !117

for.body:                                         ; preds = %for.cond
  %frame9 = load ptr, ptr %frame, align 8, !dbg !117
  %v.i6410 = ptrtoint ptr %frame9 to i64, !dbg !117
  %i11 = load i64, ptr %i, align 8, !dbg !117
  %chr12 = call i64 @byte_at(i64 %v.i6410, i64 %i11), !dbg !117
  %call13 = call i1 @_ipc_is_digit_byte(i64 %chr12), !dbg !117
  %p.nat = zext i1 %call13 to i64, !dbg !117
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !117
  %not = zext i1 %not.cmp to i64, !dbg !117
  %cond14 = trunc i64 %not to i1, !dbg !117
  br i1 %cond14, label %then15, label %else16, !dbg !117

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !118
  %i.next = add i64 %i.cur, 1, !dbg !118
  store i64 %i.next, ptr %i, align 8, !dbg !118
  br label %for.cond, !dbg !118

for.end:                                          ; preds = %for.cond
  %frame18 = load ptr, ptr %frame, align 8, !dbg !119
  %v.i6419 = ptrtoint ptr %frame18 to i64, !dbg !119
  %frame20 = load ptr, ptr %frame, align 8, !dbg !119
  %v.i6421 = ptrtoint ptr %frame20 to i64, !dbg !119
  %call22 = call i64 @len(i64 %v.i6421), !dbg !119
  %call23 = call ptr @slice(i64 %v.i6419, i64 5, i64 %call22), !dbg !119
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !119
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !119
  ret ptr %ret.ptr, !dbg !119

then15:                                           ; preds = %for.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !118

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !118

merge17:                                          ; preds = %else16
  br label %for.inc, !dbg !118
}

define i64 @ipc_channel_id(i64 %0, i64 %1) !dbg !120 {
entry:
  %worker = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %worker, align 8, !dbg !119
  %seq = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %seq, align 8, !dbg !119
  %w = alloca i64, align 8, !dbg !124
  %worker1 = load i64, ptr %worker, align 8, !dbg !124
  store i64 %worker1, ptr %w, align 8, !dbg !124
    #dbg_declare(ptr %w, !122, !DIExpression(), !125)
  %w2 = load i64, ptr %w, align 8, !dbg !124
  %lt = icmp slt i64 %w2, 0, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  store i64 0, ptr %w, align 8, !dbg !126
  br label %merge, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !126
  %w3 = load i64, ptr %w, align 8, !dbg !126
  %gt = icmp sgt i64 %w3, 65535, !dbg !126
  %gt.i64 = zext i1 %gt to i64, !dbg !126
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !126
  br i1 %cond4, label %then5, label %else6, !dbg !126

then5:                                            ; preds = %merge
  store i64 65535, ptr %w, align 8, !dbg !127
  br label %merge7, !dbg !127

else6:                                            ; preds = %merge
  br label %merge7, !dbg !127

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ 65535, %then5 ], [ 0, %else6 ], !dbg !127
  %s = alloca i64, align 8, !dbg !128
  %seq9 = load i64, ptr %seq, align 8, !dbg !128
  store i64 %seq9, ptr %s, align 8, !dbg !128
    #dbg_declare(ptr %s, !123, !DIExpression(), !129)
  %s10 = load i64, ptr %s, align 8, !dbg !128
  %lt11 = icmp slt i64 %s10, 0, !dbg !128
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !128
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !128
  br i1 %cond13, label %then14, label %else15, !dbg !128

then14:                                           ; preds = %merge7
  store i64 0, ptr %s, align 8, !dbg !130
  br label %merge16, !dbg !130

else15:                                           ; preds = %merge7
  br label %merge16, !dbg !130

merge16:                                          ; preds = %else15, %then14
  %ifval17 = phi i64 [ 0, %then14 ], [ 0, %else15 ], !dbg !130
  %s18 = load i64, ptr %s, align 8, !dbg !130
  %gt19 = icmp sgt i64 %s18, 281474976710655, !dbg !130
  %gt.i6420 = zext i1 %gt19 to i64, !dbg !130
  %cond21 = trunc i64 %gt.i6420 to i1, !dbg !130
  br i1 %cond21, label %then22, label %else23, !dbg !130

then22:                                           ; preds = %merge16
  store i64 281474976710655, ptr %s, align 8, !dbg !131
  br label %merge24, !dbg !131

else23:                                           ; preds = %merge16
  br label %merge24, !dbg !131

merge24:                                          ; preds = %else23, %then22
  %ifval25 = phi i64 [ 281474976710655, %then22 ], [ 0, %else23 ], !dbg !131
  %w26 = load i64, ptr %w, align 8, !dbg !132
  %mul = mul i64 %w26, 281474976710656, !dbg !132
  %s27 = load i64, ptr %s, align 8, !dbg !132
  %add = add i64 %mul, %s27, !dbg !132
  ret i64 %add, !dbg !132
}

define ptr @ipc_worker_status(i64 %0) !dbg !133 {
entry:
  %code = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %code, align 8, !dbg !132
  %code1 = load i64, ptr %code, align 8, !dbg !132
  %eq = icmp eq i64 %code1, 0, !dbg !132
  %eq.i64 = zext i1 %eq to i64, !dbg !132
  %cond = trunc i64 %eq.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !134
  %eq3 = icmp eq i64 %code2, 1, !dbg !134
  %eq.i644 = zext i1 %eq3 to i64, !dbg !134
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !134
  br i1 %cond5, label %then6, label %else7, !dbg !134

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !135

else7:                                            ; preds = %merge
  br label %merge8, !dbg !135

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !135
  %eq10 = icmp eq i64 %code9, 2, !dbg !135
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !135
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !135
  br i1 %cond12, label %then13, label %else14, !dbg !135

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !136

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !136

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !136
  %eq17 = icmp eq i64 %code16, 3, !dbg !136
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !136
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !136
  br i1 %cond19, label %then20, label %else21, !dbg !136

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !137

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !137

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !138
}

define i64 @ipc_validate_worker_id(i64 %0) !dbg !139 {
entry:
  %id = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %id, align 8, !dbg !138
  %id1 = load i64, ptr %id, align 8, !dbg !138
  %lt = icmp slt i64 %id1, 0, !dbg !138
  %lt.i64 = zext i1 %lt to i64, !dbg !138
  %cond = trunc i64 %lt.i64 to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  ret i64 0, !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %id2 = load i64, ptr %id, align 8, !dbg !140
  %gt = icmp sgt i64 %id2, 255, !dbg !140
  %gt.i64 = zext i1 %gt to i64, !dbg !140
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !140
  br i1 %cond3, label %then4, label %else5, !dbg !140

then4:                                            ; preds = %merge
  ret i64 0, !dbg !141

else5:                                            ; preds = %merge
  br label %merge6, !dbg !141

merge6:                                           ; preds = %else5
  ret i64 1, !dbg !142
}

define ptr @ipc_batch_progress(i64 %0, i64 %1) !dbg !143 {
entry:
  %done = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %done, align 8, !dbg !142
  %total = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %total, align 8, !dbg !142
  %total1 = load i64, ptr %total, align 8, !dbg !142
  %le = icmp sle i64 %total1, 0, !dbg !142
  %le.i64 = zext i1 %le to i64, !dbg !142
  %cond = trunc i64 %le.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  %done2 = load i64, ptr %done, align 8, !dbg !150
  %call = call ptr @_ipc_i64_to_string(i64 %done2), !dbg !150
  %r.nat = ptrtoint ptr %call to i64, !dbg !150
  %d_str = alloca i64, align 8, !dbg !150
  store i64 %r.nat, ptr %d_str, align 8, !dbg !150
    #dbg_declare(ptr %d_str, !145, !DIExpression(), !151)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !152
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !152
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !152
  ret ptr %ret.ptr, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %pct = alloca i64, align 8, !dbg !153
  %done3 = load i64, ptr %done, align 8, !dbg !153
  %mul = mul i64 %done3, 100, !dbg !153
  %total4 = load i64, ptr %total, align 8, !dbg !153
  %div = sdiv i64 %mul, %total4, !dbg !153
  store i64 %div, ptr %pct, align 8, !dbg !153
    #dbg_declare(ptr %pct, !146, !DIExpression(), !154)
  %pct5 = load i64, ptr %pct, align 8, !dbg !153
  %lt = icmp slt i64 %pct5, 0, !dbg !153
  %lt.i64 = zext i1 %lt to i64, !dbg !153
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !153
  br i1 %cond6, label %then7, label %else8, !dbg !153

then7:                                            ; preds = %merge
  store i64 0, ptr %pct, align 8, !dbg !155
  br label %merge9, !dbg !155

else8:                                            ; preds = %merge
  br label %merge9, !dbg !155

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 0, %then7 ], [ 0, %else8 ], !dbg !155
  %pct10 = load i64, ptr %pct, align 8, !dbg !155
  %gt = icmp sgt i64 %pct10, 100, !dbg !155
  %gt.i64 = zext i1 %gt to i64, !dbg !155
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !155
  br i1 %cond11, label %then12, label %else13, !dbg !155

then12:                                           ; preds = %merge9
  store i64 100, ptr %pct, align 8, !dbg !156
  br label %merge14, !dbg !156

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !156

merge14:                                          ; preds = %else13, %then12
  %ifval15 = phi i64 [ 100, %then12 ], [ 0, %else13 ], !dbg !156
  %done16 = load i64, ptr %done, align 8, !dbg !157
  %call17 = call ptr @_ipc_i64_to_string(i64 %done16), !dbg !157
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !157
  %d_str19 = alloca i64, align 8, !dbg !157
  store i64 %r.nat18, ptr %d_str19, align 8, !dbg !157
    #dbg_declare(ptr %d_str19, !147, !DIExpression(), !158)
  %total20 = load i64, ptr %total, align 8, !dbg !159
  %call21 = call ptr @_ipc_i64_to_string(i64 %total20), !dbg !159
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !159
  %t_str = alloca i64, align 8, !dbg !159
  store i64 %r.nat22, ptr %t_str, align 8, !dbg !159
    #dbg_declare(ptr %t_str, !148, !DIExpression(), !160)
  %pct23 = load i64, ptr %pct, align 8, !dbg !161
  %call24 = call ptr @_ipc_i64_to_string(i64 %pct23), !dbg !161
  %r.nat25 = ptrtoint ptr %call24 to i64, !dbg !161
  %p_str = alloca i64, align 8, !dbg !161
  store i64 %r.nat25, ptr %p_str, align 8, !dbg !161
    #dbg_declare(ptr %p_str, !149, !DIExpression(), !162)
  %concat26 = call ptr @__vela_string_concat(i64 %r.nat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !163
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !163
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %r.nat22), !dbg !163
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !163
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !163
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !163
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 %r.nat25), !dbg !163
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !163
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !163
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !163
  %ret.ptr36 = inttoptr i64 %concat.i6435 to ptr, !dbg !163
  ret ptr %ret.ptr36, !dbg !163
}

define ptr @ipc_protocol_version() !dbg !164 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !165
}

define ptr @ipc_heartbeat_message(i64 %0, i64 %1) !dbg !166 {
entry:
  %worker_id = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %worker_id, align 8, !dbg !165
  %status = alloca i64, align 8, !dbg !165
  store i64 %1, ptr %status, align 8, !dbg !165
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !170
  %call = call ptr @_ipc_i64_to_string(i64 %worker_id1), !dbg !170
  %r.nat = ptrtoint ptr %call to i64, !dbg !170
  %id_str = alloca i64, align 8, !dbg !170
  store i64 %r.nat, ptr %id_str, align 8, !dbg !170
    #dbg_declare(ptr %id_str, !168, !DIExpression(), !171)
  %status2 = load i64, ptr %status, align 8, !dbg !172
  %call3 = call ptr @ipc_worker_status(i64 %status2), !dbg !172
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !172
  %st_str = alloca i64, align 8, !dbg !172
  store i64 %r.nat4, ptr %st_str, align 8, !dbg !172
    #dbg_declare(ptr %st_str, !169, !DIExpression(), !173)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %r.nat), !dbg !174
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !174
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !174
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !174
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 %r.nat4), !dbg !174
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !174
  %ret.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !174
  ret ptr %ret.ptr, !dbg !174
}

define i64 @ipc_heartbeat_worker(ptr %0) !dbg !175 {
entry:
  %msg = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %msg, align 8, !dbg !174
  %msg1 = load ptr, ptr %msg, align 8, !dbg !181
  %v.i64 = ptrtoint ptr %msg1 to i64, !dbg !181
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !181
  %call = call ptr @ipc_message_tag(ptr %a.ptr), !dbg !181
  %r.nat = ptrtoint ptr %call to i64, !dbg !181
  %tag = alloca i64, align 8, !dbg !181
  store i64 %r.nat, ptr %tag, align 8, !dbg !181
    #dbg_declare(ptr %tag, !177, !DIExpression(), !182)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !181
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !181
  %strne = zext i1 %strne.cmp to i64, !dbg !181
  %cond = trunc i64 %strne to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

then:                                             ; preds = %entry
  ret i64 -1, !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %msg2 = load ptr, ptr %msg, align 8, !dbg !184
  %v.i643 = ptrtoint ptr %msg2 to i64, !dbg !184
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !184
  %call5 = call ptr @ipc_message_payload(ptr %a.ptr4), !dbg !184
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !184
  %rest = alloca i64, align 8, !dbg !184
  store i64 %r.nat6, ptr %rest, align 8, !dbg !184
    #dbg_declare(ptr %rest, !178, !DIExpression(), !185)
  %a.ptr7 = inttoptr i64 %r.nat6 to ptr, !dbg !186
  %call8 = call i64 @_ipc_find_byte(ptr %a.ptr7, i64 58), !dbg !186
  %sep = alloca i64, align 8, !dbg !186
  store i64 %call8, ptr %sep, align 8, !dbg !186
    #dbg_declare(ptr %sep, !179, !DIExpression(), !187)
  %lt = icmp slt i64 %call8, 1, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond9, label %then10, label %else11, !dbg !186

then10:                                           ; preds = %merge
  ret i64 -1, !dbg !188

else11:                                           ; preds = %merge
  br label %merge12, !dbg !188

merge12:                                          ; preds = %else11
  %call13 = call ptr @slice(i64 %r.nat6, i64 0, i64 %call8), !dbg !189
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !189
  %id_str = alloca i64, align 8, !dbg !189
  store i64 %r.nat14, ptr %id_str, align 8, !dbg !189
    #dbg_declare(ptr %id_str, !180, !DIExpression(), !190)
  %a.ptr15 = inttoptr i64 %r.nat14 to ptr, !dbg !191
  %call16 = call i64 @ipc_deserialize_i64(ptr %a.ptr15), !dbg !191
  ret i64 %call16, !dbg !191
}

declare i64 @str_eq(ptr, ptr)

define ptr @ipc_task_message(i64 %0, ptr %1) !dbg !192 {
entry:
  %worker_id = alloca i64, align 8, !dbg !191
  store i64 %0, ptr %worker_id, align 8, !dbg !191
  %file_path = alloca ptr, align 8, !dbg !191
  store ptr %1, ptr %file_path, align 8, !dbg !191
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !195
  %call = call ptr @_ipc_i64_to_string(i64 %worker_id1), !dbg !195
  %r.nat = ptrtoint ptr %call to i64, !dbg !195
  %id_str = alloca i64, align 8, !dbg !195
  store i64 %r.nat, ptr %id_str, align 8, !dbg !195
    #dbg_declare(ptr %id_str, !194, !DIExpression(), !196)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %r.nat), !dbg !197
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !197
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !197
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !197
  %file_path4 = load ptr, ptr %file_path, align 8, !dbg !197
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i643, ptr %file_path4), !dbg !197
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !197
  %ret.ptr = inttoptr i64 %concat.i646 to ptr, !dbg !197
  ret ptr %ret.ptr, !dbg !197
}

define ptr @ipc_task_file(ptr %0) !dbg !198 {
entry:
  %msg = alloca ptr, align 8, !dbg !197
  store ptr %0, ptr %msg, align 8, !dbg !197
  %msg1 = load ptr, ptr %msg, align 8, !dbg !203
  %v.i64 = ptrtoint ptr %msg1 to i64, !dbg !203
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !203
  %call = call ptr @ipc_message_tag(ptr %a.ptr), !dbg !203
  %r.nat = ptrtoint ptr %call to i64, !dbg !203
  %tag = alloca i64, align 8, !dbg !203
  store i64 %r.nat, ptr %tag, align 8, !dbg !203
    #dbg_declare(ptr %tag, !200, !DIExpression(), !204)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !203
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !203
  %strne = zext i1 %strne.cmp to i64, !dbg !203
  %cond = trunc i64 %strne to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !205

else:                                             ; preds = %entry
  br label %merge, !dbg !205

merge:                                            ; preds = %else
  %msg2 = load ptr, ptr %msg, align 8, !dbg !206
  %v.i643 = ptrtoint ptr %msg2 to i64, !dbg !206
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !206
  %call5 = call ptr @ipc_message_payload(ptr %a.ptr4), !dbg !206
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !206
  %rest = alloca i64, align 8, !dbg !206
  store i64 %r.nat6, ptr %rest, align 8, !dbg !206
    #dbg_declare(ptr %rest, !201, !DIExpression(), !207)
  %a.ptr7 = inttoptr i64 %r.nat6 to ptr, !dbg !208
  %call8 = call i64 @_ipc_find_byte(ptr %a.ptr7, i64 58), !dbg !208
  %sep = alloca i64, align 8, !dbg !208
  store i64 %call8, ptr %sep, align 8, !dbg !208
    #dbg_declare(ptr %sep, !202, !DIExpression(), !209)
  %lt = icmp slt i64 %call8, 0, !dbg !208
  %lt.i64 = zext i1 %lt to i64, !dbg !208
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !208
  br i1 %cond9, label %then10, label %else11, !dbg !208

then10:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !210

else11:                                           ; preds = %merge
  br label %merge12, !dbg !210

merge12:                                          ; preds = %else11
  %add = add i64 %call8, 1, !dbg !211
  %call13 = call i64 @len(i64 %r.nat6), !dbg !211
  %call14 = call ptr @slice(i64 %r.nat6, i64 %add, i64 %call13), !dbg !211
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !211
  %ret.ptr = inttoptr i64 %r.nat15 to ptr, !dbg !211
  ret ptr %ret.ptr, !dbg !211
}

define ptr @ipc_result_message(i64 %0, i64 %1) !dbg !212 {
entry:
  %worker_id = alloca i64, align 8, !dbg !211
  store i64 %0, ptr %worker_id, align 8, !dbg !211
  %success = alloca i64, align 8, !dbg !211
  store i64 %1, ptr %success, align 8, !dbg !211
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !216
  %call = call ptr @_ipc_i64_to_string(i64 %worker_id1), !dbg !216
  %r.nat = ptrtoint ptr %call to i64, !dbg !216
  %id_str = alloca i64, align 8, !dbg !216
  store i64 %r.nat, ptr %id_str, align 8, !dbg !216
    #dbg_declare(ptr %id_str, !214, !DIExpression(), !217)
  %status_str = alloca ptr, align 8, !dbg !218
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %status_str, align 8, !dbg !218
    #dbg_declare(ptr %status_str, !215, !DIExpression(), !219)
  %success2 = load i64, ptr %success, align 8, !dbg !218
  %eq = icmp eq i64 %success2, 1, !dbg !218
  %eq.i64 = zext i1 %eq to i64, !dbg !218
  %cond = trunc i64 %eq.i64 to i1, !dbg !218
  br i1 %cond, label %then, label %else, !dbg !218

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %status_str, align 8, !dbg !220
  br label %merge, !dbg !220

else:                                             ; preds = %entry
  br label %merge, !dbg !220

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !220
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %r.nat), !dbg !221
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !221
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !221
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !221
  %status_str5 = load ptr, ptr %status_str, align 8, !dbg !221
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i644, ptr %status_str5), !dbg !221
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !221
  %ret.ptr = inttoptr i64 %concat.i647 to ptr, !dbg !221
  ret ptr %ret.ptr, !dbg !221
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
!13 = !DILocation(line: 13, column: 19, scope: !2)
!14 = !DILocation(line: 14, column: 5, scope: !2)
!15 = !DILocation(line: 14, scope: !2)
!16 = !DILocation(line: 15, column: 5, scope: !2)
!17 = !DILocation(line: 15, scope: !2)
!18 = !DILocation(line: 17, column: 18, scope: !2)
!19 = !DILocation(line: 18, column: 11, scope: !2)
!20 = !DILocation(line: 20, column: 5, scope: !2)
!21 = !DILocation(line: 20, scope: !2)
!22 = !DILocation(line: 21, column: 5, scope: !2)
!23 = !DILocation(line: 22, column: 9, scope: !2)
!24 = !DILocation(line: 22, scope: !2)
!25 = !DILocation(line: 23, column: 9, scope: !2)
!26 = !DILocation(line: 23, scope: !2)
!27 = !DILocation(line: 24, column: 9, scope: !2)
!28 = !DILocation(line: 24, scope: !2)
!29 = !DILocation(line: 25, column: 16, scope: !2)
!30 = !DILocation(line: 26, column: 11, scope: !2)
!31 = !DILocation(line: 29, column: 16, scope: !2)
!32 = !DILocation(line: 31, column: 5, scope: !2)
!33 = distinct !DISubprogram(name: "_ipc_is_digit_byte", linkageName: "_ipc_is_digit_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 36, column: 30, scope: !33)
!35 = !DILocation(line: 37, column: 5, scope: !33)
!36 = distinct !DISubprogram(name: "_ipc_find_byte", linkageName: "_ipc_find_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 42, column: 5, scope: !36)
!38 = !DILocation(line: 43, column: 29, scope: !36)
!39 = !DILocation(line: 45, column: 5, scope: !36)
!40 = distinct !DISubprogram(name: "_ipc_pad4", linkageName: "_ipc_pad4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 50, column: 18, scope: !40)
!42 = !DILocation(line: 52, column: 9, scope: !40)
!43 = !DILocation(line: 55, column: 9, scope: !40)
!44 = !DILocation(line: 58, column: 9, scope: !40)
!45 = !DILocation(line: 60, column: 5, scope: !40)
!46 = distinct !DISubprogram(name: "ipc_message_new", linkageName: "ipc_message_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 69, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "ipc_message_tag", linkageName: "ipc_message_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 74, column: 5, scope: !48)
!50 = !DILocation(line: 77, column: 13, scope: !48)
!51 = !DILocation(line: 80, column: 5, scope: !48)
!52 = distinct !DISubprogram(name: "ipc_message_payload", linkageName: "ipc_message_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 85, column: 5, scope: !52)
!54 = !DILocation(line: 88, column: 13, scope: !52)
!55 = !DILocation(line: 91, column: 5, scope: !52)
!56 = distinct !DISubprogram(name: "ipc_message_is_valid", linkageName: "ipc_message_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 97, column: 25, scope: !56)
!58 = !DILocation(line: 98, column: 5, scope: !56)
!59 = !DILocation(line: 104, column: 13, scope: !56)
!60 = !DILocation(line: 107, column: 5, scope: !56)
!61 = !DILocation(line: 102, column: 17, scope: !56)
!62 = distinct !DISubprogram(name: "ipc_pipe_name", linkageName: "ipc_pipe_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64}
!64 = !DILocalVariable(name: "id_str", scope: !62, file: !1, line: 144, type: !7)
!65 = !DILocation(line: 144, column: 5, scope: !62)
!66 = !DILocation(line: 144, scope: !62)
!67 = !DILocation(line: 145, column: 5, scope: !62)
!68 = distinct !DISubprogram(name: "ipc_serialize_i64", linkageName: "ipc_serialize_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 159, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "ipc_deserialize_i64", linkageName: "ipc_deserialize_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74, !75}
!72 = !DILocalVariable(name: "start", scope: !70, file: !1, line: 165, type: !7)
!73 = !DILocalVariable(name: "negative", scope: !70, file: !1, line: 166, type: !7)
!74 = !DILocalVariable(name: "result", scope: !70, file: !1, line: 173, type: !7)
!75 = !DILocalVariable(name: "b", scope: !70, file: !1, line: 175, type: !7)
!76 = !DILocation(line: 164, column: 23, scope: !70)
!77 = !DILocation(line: 165, column: 5, scope: !70)
!78 = !DILocation(line: 165, scope: !70)
!79 = !DILocation(line: 166, column: 5, scope: !70)
!80 = !DILocation(line: 166, scope: !70)
!81 = !DILocation(line: 169, column: 18, scope: !70)
!82 = !DILocation(line: 170, column: 15, scope: !70)
!83 = !DILocation(line: 172, column: 27, scope: !70)
!84 = !DILocation(line: 173, column: 5, scope: !70)
!85 = !DILocation(line: 173, scope: !70)
!86 = !DILocation(line: 174, column: 5, scope: !70)
!87 = !DILocation(line: 175, column: 9, scope: !70)
!88 = !DILocation(line: 175, scope: !70)
!89 = !DILocation(line: 177, column: 16, scope: !70)
!90 = !DILocation(line: 176, column: 40, scope: !70)
!91 = !DILocation(line: 180, column: 16, scope: !70)
!92 = !DILocation(line: 182, column: 5, scope: !70)
!93 = distinct !DISubprogram(name: "ipc_frame_encode", linkageName: "ipc_frame_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95}
!95 = !DILocalVariable(name: "len_str", scope: !93, file: !1, line: 211, type: !7)
!96 = !DILocation(line: 210, column: 28, scope: !93)
!97 = !DILocation(line: 211, column: 5, scope: !93)
!98 = !DILocation(line: 211, scope: !93)
!99 = !DILocation(line: 212, column: 5, scope: !93)
!100 = distinct !DISubprogram(name: "ipc_frame_decode_len", linkageName: "ipc_frame_decode_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103}
!102 = !DILocalVariable(name: "result", scope: !100, file: !1, line: 222, type: !7)
!103 = !DILocalVariable(name: "b", scope: !100, file: !1, line: 224, type: !7)
!104 = !DILocation(line: 219, column: 26, scope: !100)
!105 = !DILocation(line: 221, column: 25, scope: !100)
!106 = !DILocation(line: 222, column: 5, scope: !100)
!107 = !DILocation(line: 222, scope: !100)
!108 = !DILocation(line: 223, column: 5, scope: !100)
!109 = !DILocation(line: 224, column: 9, scope: !100)
!110 = !DILocation(line: 224, scope: !100)
!111 = !DILocation(line: 226, column: 16, scope: !100)
!112 = !DILocation(line: 228, column: 5, scope: !100)
!113 = !DILocation(line: 225, column: 40, scope: !100)
!114 = distinct !DISubprogram(name: "ipc_frame_decode_data", linkageName: "ipc_frame_decode_data", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 234, column: 26, scope: !114)
!116 = !DILocation(line: 236, column: 25, scope: !114)
!117 = !DILocation(line: 238, column: 5, scope: !114)
!118 = !DILocation(line: 239, column: 47, scope: !114)
!119 = !DILocation(line: 241, column: 5, scope: !114)
!120 = distinct !DISubprogram(name: "ipc_channel_id", linkageName: "ipc_channel_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123}
!122 = !DILocalVariable(name: "w", scope: !120, file: !1, line: 272, type: !7)
!123 = !DILocalVariable(name: "s", scope: !120, file: !1, line: 276, type: !7)
!124 = !DILocation(line: 272, column: 5, scope: !120)
!125 = !DILocation(line: 272, scope: !120)
!126 = !DILocation(line: 273, column: 18, scope: !120)
!127 = !DILocation(line: 275, column: 22, scope: !120)
!128 = !DILocation(line: 276, column: 5, scope: !120)
!129 = !DILocation(line: 276, scope: !120)
!130 = !DILocation(line: 277, column: 18, scope: !120)
!131 = !DILocation(line: 279, column: 32, scope: !120)
!132 = !DILocation(line: 280, column: 5, scope: !120)
!133 = distinct !DISubprogram(name: "ipc_worker_status", linkageName: "ipc_worker_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 286, column: 20, scope: !133)
!135 = !DILocation(line: 287, column: 20, scope: !133)
!136 = !DILocation(line: 288, column: 20, scope: !133)
!137 = !DILocation(line: 289, column: 20, scope: !133)
!138 = !DILocation(line: 290, column: 5, scope: !133)
!139 = distinct !DISubprogram(name: "ipc_validate_worker_id", linkageName: "ipc_validate_worker_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = !DILocation(line: 296, column: 17, scope: !139)
!141 = !DILocation(line: 297, column: 19, scope: !139)
!142 = !DILocation(line: 298, column: 5, scope: !139)
!143 = distinct !DISubprogram(name: "ipc_batch_progress", linkageName: "ipc_batch_progress", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147, !148, !149}
!145 = !DILocalVariable(name: "d_str", scope: !143, file: !1, line: 334, type: !7)
!146 = !DILocalVariable(name: "pct", scope: !143, file: !1, line: 337, type: !7)
!147 = !DILocalVariable(name: "d_str", scope: !143, file: !1, line: 340, type: !7)
!148 = !DILocalVariable(name: "t_str", scope: !143, file: !1, line: 341, type: !7)
!149 = !DILocalVariable(name: "p_str", scope: !143, file: !1, line: 342, type: !7)
!150 = !DILocation(line: 334, column: 9, scope: !143)
!151 = !DILocation(line: 334, scope: !143)
!152 = !DILocation(line: 335, column: 9, scope: !143)
!153 = !DILocation(line: 337, column: 5, scope: !143)
!154 = !DILocation(line: 337, scope: !143)
!155 = !DILocation(line: 338, column: 22, scope: !143)
!156 = !DILocation(line: 339, column: 24, scope: !143)
!157 = !DILocation(line: 340, column: 5, scope: !143)
!158 = !DILocation(line: 340, scope: !143)
!159 = !DILocation(line: 341, column: 5, scope: !143)
!160 = !DILocation(line: 341, scope: !143)
!161 = !DILocation(line: 342, column: 5, scope: !143)
!162 = !DILocation(line: 342, scope: !143)
!163 = !DILocation(line: 343, column: 5, scope: !143)
!164 = distinct !DISubprogram(name: "ipc_protocol_version", linkageName: "ipc_protocol_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!165 = !DILocation(line: 348, column: 5, scope: !164)
!166 = distinct !DISubprogram(name: "ipc_heartbeat_message", linkageName: "ipc_heartbeat_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169}
!168 = !DILocalVariable(name: "id_str", scope: !166, file: !1, line: 368, type: !7)
!169 = !DILocalVariable(name: "st_str", scope: !166, file: !1, line: 369, type: !7)
!170 = !DILocation(line: 368, column: 5, scope: !166)
!171 = !DILocation(line: 368, scope: !166)
!172 = !DILocation(line: 369, column: 5, scope: !166)
!173 = !DILocation(line: 369, scope: !166)
!174 = !DILocation(line: 370, column: 5, scope: !166)
!175 = distinct !DISubprogram(name: "ipc_heartbeat_worker", linkageName: "ipc_heartbeat_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178, !179, !180}
!177 = !DILocalVariable(name: "tag", scope: !175, file: !1, line: 377, type: !7)
!178 = !DILocalVariable(name: "rest", scope: !175, file: !1, line: 379, type: !7)
!179 = !DILocalVariable(name: "sep", scope: !175, file: !1, line: 381, type: !7)
!180 = !DILocalVariable(name: "id_str", scope: !175, file: !1, line: 383, type: !7)
!181 = !DILocation(line: 377, column: 5, scope: !175)
!182 = !DILocation(line: 377, scope: !175)
!183 = !DILocation(line: 378, column: 29, scope: !175)
!184 = !DILocation(line: 379, column: 5, scope: !175)
!185 = !DILocation(line: 379, scope: !175)
!186 = !DILocation(line: 381, column: 5, scope: !175)
!187 = !DILocation(line: 381, scope: !175)
!188 = !DILocation(line: 382, column: 18, scope: !175)
!189 = !DILocation(line: 383, column: 5, scope: !175)
!190 = !DILocation(line: 383, scope: !175)
!191 = !DILocation(line: 384, column: 5, scope: !175)
!192 = distinct !DISubprogram(name: "ipc_task_message", linkageName: "ipc_task_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194}
!194 = !DILocalVariable(name: "id_str", scope: !192, file: !1, line: 389, type: !7)
!195 = !DILocation(line: 389, column: 5, scope: !192)
!196 = !DILocation(line: 389, scope: !192)
!197 = !DILocation(line: 390, column: 5, scope: !192)
!198 = distinct !DISubprogram(name: "ipc_task_file", linkageName: "ipc_task_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202}
!200 = !DILocalVariable(name: "tag", scope: !198, file: !1, line: 397, type: !7)
!201 = !DILocalVariable(name: "rest", scope: !198, file: !1, line: 399, type: !7)
!202 = !DILocalVariable(name: "sep", scope: !198, file: !1, line: 400, type: !7)
!203 = !DILocation(line: 397, column: 5, scope: !198)
!204 = !DILocation(line: 397, scope: !198)
!205 = !DILocation(line: 398, column: 24, scope: !198)
!206 = !DILocation(line: 399, column: 5, scope: !198)
!207 = !DILocation(line: 399, scope: !198)
!208 = !DILocation(line: 400, column: 5, scope: !198)
!209 = !DILocation(line: 400, scope: !198)
!210 = !DILocation(line: 401, column: 18, scope: !198)
!211 = !DILocation(line: 402, column: 5, scope: !198)
!212 = distinct !DISubprogram(name: "ipc_result_message", linkageName: "ipc_result_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214, !215}
!214 = !DILocalVariable(name: "id_str", scope: !212, file: !1, line: 407, type: !7)
!215 = !DILocalVariable(name: "status_str", scope: !212, file: !1, line: 408, type: !7)
!216 = !DILocation(line: 407, column: 5, scope: !212)
!217 = !DILocation(line: 407, scope: !212)
!218 = !DILocation(line: 408, column: 5, scope: !212)
!219 = !DILocation(line: 408, scope: !212)
!220 = !DILocation(line: 410, column: 20, scope: !212)
!221 = !DILocation(line: 412, column: 5, scope: !212)
