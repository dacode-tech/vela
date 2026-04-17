; ModuleID = 'bootstrap/stage2/src/stdlib/time.vl'
source_filename = "bootstrap/stage2/src/stdlib/time.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"00\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"000\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"00\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"0ns\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".00\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c".0\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".00\00" }>
@.vstr.27 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c".0\00" }>
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.32 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"us\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".00\00" }>
@.vstr.34 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"us\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c".0\00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"us\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"us\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ns\00" }>
@.vstr.40 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"1970-01-01 00:00:00\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.46 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-12-31 \00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.49 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-01-01 \00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>

declare void @println(ptr)

define i64 @Duration.__field_get_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %ns = load i64, ptr %f.ptr, align 8
  ret i64 %ns
}

define i64 @Duration.__field_set_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @time_duration_from_ns(i64 %0) !dbg !2 {
entry:
  %ns = alloca i64, align 8
  store i64 %0, ptr %ns, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %ns1 = load i64, ptr %ns, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %ns1, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @time_duration_from_us(i64 %0) !dbg !6 {
entry:
  %us = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %us, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !7
  %us1 = load i64, ptr %us, align 8, !dbg !7
  %mul = mul i64 %us1, 1000, !dbg !7
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %mul, ptr %field, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @time_duration_from_ms(i64 %0) !dbg !8 {
entry:
  %ms = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %ms, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !9
  %ms1 = load i64, ptr %ms, align 8, !dbg !9
  %mul = mul i64 %ms1, 1000000, !dbg !9
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 %mul, ptr %field, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define ptr @time_duration_from_secs(i64 %0) !dbg !10 {
entry:
  %s = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %s, align 8, !dbg !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !11
  %s1 = load i64, ptr %s, align 8, !dbg !11
  %mul = mul i64 %s1, 1000000000, !dbg !11
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %mul, ptr %field, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

define i64 @time_duration_to_ns(ptr %0) !dbg !12 {
entry:
  %d = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %d, align 8, !dbg !11
  %d1 = load ptr, ptr %d, align 8, !dbg !13
  %v.i64 = ptrtoint ptr %d1 to i64, !dbg !13
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %ns = load i64, ptr %field, align 8, !dbg !13
  ret i64 %ns, !dbg !13
}

define i64 @time_duration_to_ms(ptr %0) !dbg !14 {
entry:
  %d = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %d, align 8, !dbg !13
  %d1 = load ptr, ptr %d, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %d1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %ns = load i64, ptr %field, align 8, !dbg !15
  %div = sdiv i64 %ns, 1000000, !dbg !15
  ret i64 %div, !dbg !15
}

define i64 @time_duration_to_secs(ptr %0) !dbg !16 {
entry:
  %d = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %d, align 8, !dbg !15
  %d1 = load ptr, ptr %d, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %d1 to i64, !dbg !17
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %ns = load i64, ptr %field, align 8, !dbg !17
  %div = sdiv i64 %ns, 1000000000, !dbg !17
  ret i64 %div, !dbg !17
}

define ptr @time_duration_add(ptr %0, ptr %1) !dbg !18 {
entry:
  %a = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %a, align 8, !dbg !17
  %b = alloca ptr, align 8, !dbg !17
  store ptr %1, ptr %b, align 8, !dbg !17
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !19
  %a1 = load ptr, ptr %a, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !19
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %ns = load i64, ptr %field, align 8, !dbg !19
  %b2 = load ptr, ptr %b, align 8, !dbg !19
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !19
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !19
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !19
  %ns6 = load i64, ptr %field5, align 8, !dbg !19
  %add = add i64 %ns, %ns6, !dbg !19
  %field7 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 %add, ptr %field7, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19
}

define i1 @time_duration_is_zero(ptr %0) !dbg !20 {
entry:
  %d = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %d, align 8, !dbg !19
  %d1 = load ptr, ptr %d, align 8, !dbg !21
  %v.i64 = ptrtoint ptr %d1 to i64, !dbg !21
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %ns = load i64, ptr %field, align 8, !dbg !21
  %eq = icmp eq i64 %ns, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !21
  ret i1 %r.i1, !dbg !21
}

define internal ptr @time_i64_to_string(i64 %0) !dbg !22 {
entry:
  %val = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %val, align 8, !dbg !21
  %val1 = load i64, ptr %val, align 8, !dbg !21
  %eq = icmp eq i64 %val1, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !32
  %val2 = load i64, ptr %val, align 8, !dbg !32
  store i64 %val2, ptr %n, align 8, !dbg !32
    #dbg_declare(ptr %n, !24, !DIExpression(), !33)
  %negative = alloca i64, align 8, !dbg !34
  store i64 0, ptr %negative, align 8, !dbg !34
    #dbg_declare(ptr %negative, !26, !DIExpression(), !35)
  %n3 = load i64, ptr %n, align 8, !dbg !34
  %lt = icmp slt i64 %n3, 0, !dbg !34
  %lt.i64 = zext i1 %lt to i64, !dbg !34
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !34
  br i1 %cond4, label %then5, label %else6, !dbg !34

then5:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !36
  %n8 = load i64, ptr %n, align 8, !dbg !37
  %sub = sub i64 0, %n8, !dbg !37
  store i64 %sub, ptr %n, align 8, !dbg !37
  br label %merge7, !dbg !37

else6:                                            ; preds = %merge
  br label %merge7, !dbg !37

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !37
  %result = alloca ptr, align 8, !dbg !38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !38
    #dbg_declare(ptr %result, !27, !DIExpression(), !39)
  br label %while.cond, !dbg !40

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !40
  %gt = icmp sgt i64 %n9, 0, !dbg !40
  %gt.i64 = zext i1 %gt to i64, !dbg !40
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !40
  br i1 %cond10, label %while.body, label %while.end, !dbg !40

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !41
  %rem = srem i64 %n11, 10, !dbg !41
  %digit = alloca i64, align 8, !dbg !41
  store i64 %rem, ptr %digit, align 8, !dbg !41
    #dbg_declare(ptr %digit, !28, !DIExpression(), !42)
  %ch = alloca i64, align 8, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %ch, align 8, !dbg !43
    #dbg_declare(ptr %ch, !29, !DIExpression(), !44)
  %add = add i64 %rem, 1, !dbg !45
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !45
  %r.nat = ptrtoint ptr %call to i64, !dbg !45
  %d_str = alloca i64, align 8, !dbg !45
  store i64 %r.nat, ptr %d_str, align 8, !dbg !45
    #dbg_declare(ptr %d_str, !30, !DIExpression(), !46)
  %result12 = load ptr, ptr %result, align 8, !dbg !47
  %concat = call ptr @__vela_string_concat(i64 %r.nat, ptr %result12), !dbg !47
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !47
  store i64 %concat.i64, ptr %result, align 8, !dbg !47
  %n13 = load i64, ptr %n, align 8, !dbg !48
  %div = sdiv i64 %n13, 10, !dbg !48
  store i64 %div, ptr %n, align 8, !dbg !48
  br label %while.cond, !dbg !48

while.end:                                        ; preds = %while.cond
  %negative14 = load i64, ptr %negative, align 8, !dbg !48
  %cond15 = trunc i64 %negative14 to i1, !dbg !48
  br i1 %cond15, label %then16, label %else17, !dbg !48

then16:                                           ; preds = %while.end
  %result19 = load ptr, ptr %result, align 8, !dbg !49
  %concat20 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %result19), !dbg !49
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !49
  store i64 %concat.i6421, ptr %result, align 8, !dbg !49
  br label %merge18, !dbg !49

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !49

merge18:                                          ; preds = %else17, %then16
  %ifval22 = phi i64 [ %concat.i6421, %then16 ], [ 0, %else17 ], !dbg !49
  %result23 = load ptr, ptr %result, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %result23 to i64, !dbg !50
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50
}

declare ptr @slice(ptr, i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @time_pad2(i64 %0) !dbg !51 {
entry:
  %val = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %val, align 8, !dbg !50
  %val1 = load i64, ptr %val, align 8, !dbg !50
  %lt = icmp slt i64 %val1, 0, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !52
  %lt3 = icmp slt i64 %val2, 10, !dbg !52
  %lt.i644 = zext i1 %lt3 to i64, !dbg !52
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !52
  br i1 %cond5, label %then6, label %else7, !dbg !52

then6:                                            ; preds = %merge
  %val9 = load i64, ptr %val, align 8, !dbg !53
  %istr = call ptr @__vela_i64_to_string(i64 %val9), !dbg !53
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !53
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !53
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !53
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !53
  ret ptr %ret.ptr, !dbg !53

else7:                                            ; preds = %merge
  br label %merge8, !dbg !53

merge8:                                           ; preds = %else7
  %val10 = load i64, ptr %val, align 8, !dbg !54
  %call = call ptr @time_i64_to_string(i64 %val10), !dbg !54
  %r.nat = ptrtoint ptr %call to i64, !dbg !54
  %ret.ptr11 = inttoptr i64 %r.nat to ptr, !dbg !54
  ret ptr %ret.ptr11, !dbg !54
}

declare ptr @__vela_i64_to_string(i64)

define internal ptr @time_pad4(i64 %0) !dbg !55 {
entry:
  %val = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %val, align 8, !dbg !54
  %val1 = load i64, ptr %val, align 8, !dbg !54
  %lt = icmp slt i64 %val1, 10, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !56
  %istr = call ptr @__vela_i64_to_string(i64 %val2), !dbg !56
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !56
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !56
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !56
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !56
  ret ptr %ret.ptr, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %val3 = load i64, ptr %val, align 8, !dbg !56
  %lt4 = icmp slt i64 %val3, 100, !dbg !56
  %lt.i645 = zext i1 %lt4 to i64, !dbg !56
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !56
  br i1 %cond6, label %then7, label %else8, !dbg !56

then7:                                            ; preds = %merge
  %val10 = load i64, ptr %val, align 8, !dbg !57
  %istr11 = call ptr @__vela_i64_to_string(i64 %val10), !dbg !57
  %istr.i6412 = ptrtoint ptr %istr11 to i64, !dbg !57
  %concat13 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %istr.i6412), !dbg !57
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !57
  %ret.ptr15 = inttoptr i64 %concat.i6414 to ptr, !dbg !57
  ret ptr %ret.ptr15, !dbg !57

else8:                                            ; preds = %merge
  br label %merge9, !dbg !57

merge9:                                           ; preds = %else8
  %val16 = load i64, ptr %val, align 8, !dbg !57
  %lt17 = icmp slt i64 %val16, 1000, !dbg !57
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !57
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !57
  br i1 %cond19, label %then20, label %else21, !dbg !57

then20:                                           ; preds = %merge9
  %val23 = load i64, ptr %val, align 8, !dbg !58
  %istr24 = call ptr @__vela_i64_to_string(i64 %val23), !dbg !58
  %istr.i6425 = ptrtoint ptr %istr24 to i64, !dbg !58
  %concat26 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %istr.i6425), !dbg !58
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !58
  %ret.ptr28 = inttoptr i64 %concat.i6427 to ptr, !dbg !58
  ret ptr %ret.ptr28, !dbg !58

else21:                                           ; preds = %merge9
  br label %merge22, !dbg !58

merge22:                                          ; preds = %else21
  %val29 = load i64, ptr %val, align 8, !dbg !59
  %call = call ptr @time_i64_to_string(i64 %val29), !dbg !59
  %r.nat = ptrtoint ptr %call to i64, !dbg !59
  %ret.ptr30 = inttoptr i64 %r.nat to ptr, !dbg !59
  ret ptr %ret.ptr30, !dbg !59
}

define ptr @time_duration_format(ptr %0) !dbg !60 {
entry:
  %d = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %d, align 8, !dbg !59
  %d1 = load ptr, ptr %d, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %d1 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %ns = load i64, ptr %field, align 8, !dbg !59
  %eq = icmp eq i64 %ns, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %ns_val = alloca i64, align 8, !dbg !93
  %d2 = load ptr, ptr %d, align 8, !dbg !93
  %v.i643 = ptrtoint ptr %d2 to i64, !dbg !93
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !93
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !93
  %ns6 = load i64, ptr %field5, align 8, !dbg !93
  store i64 %ns6, ptr %ns_val, align 8, !dbg !93
    #dbg_declare(ptr %ns_val, !62, !DIExpression(), !94)
  %ns_val7 = load i64, ptr %ns_val, align 8, !dbg !93
  %lt = icmp slt i64 %ns_val7, 0, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond8, label %then9, label %else10, !dbg !93

then9:                                            ; preds = %merge
  %ns_val12 = load i64, ptr %ns_val, align 8, !dbg !95
  %sub = sub i64 0, %ns_val12, !dbg !95
  store i64 %sub, ptr %ns_val, align 8, !dbg !95
  br label %merge11, !dbg !95

else10:                                           ; preds = %merge
  br label %merge11, !dbg !95

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %sub, %then9 ], [ 0, %else10 ], !dbg !95
  %prefix = alloca ptr, align 8, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !96
    #dbg_declare(ptr %prefix, !63, !DIExpression(), !97)
  %d13 = load ptr, ptr %d, align 8, !dbg !96
  %v.i6414 = ptrtoint ptr %d13 to i64, !dbg !96
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !96
  %field16 = getelementptr inbounds nuw { i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !96
  %ns17 = load i64, ptr %field16, align 8, !dbg !96
  %lt18 = icmp slt i64 %ns17, 0, !dbg !96
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !96
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !96
  br i1 %cond20, label %then21, label %else22, !dbg !96

then21:                                           ; preds = %merge11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !98
  br label %merge23, !dbg !98

else22:                                           ; preds = %merge11
  br label %merge23, !dbg !98

merge23:                                          ; preds = %else22, %then21
  %ifval24 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), %then21 ], [ 0, %else22 ], !dbg !98
  %ns_val25 = load i64, ptr %ns_val, align 8, !dbg !98
  %ge = icmp sge i64 %ns_val25, 1000000000, !dbg !98
  %ge.i64 = zext i1 %ge to i64, !dbg !98
  %cond26 = trunc i64 %ge.i64 to i1, !dbg !98
  br i1 %cond26, label %then27, label %else28, !dbg !98

then27:                                           ; preds = %merge23
  %ns_val30 = load i64, ptr %ns_val, align 8, !dbg !99
  %div = sdiv i64 %ns_val30, 1000000000, !dbg !99
  %whole = alloca i64, align 8, !dbg !99
  store i64 %div, ptr %whole, align 8, !dbg !99
    #dbg_declare(ptr %whole, !64, !DIExpression(), !100)
  %ns_val31 = load i64, ptr %ns_val, align 8, !dbg !101
  %rem = srem i64 %ns_val31, 1000000000, !dbg !101
  %frac_ns = alloca i64, align 8, !dbg !101
  store i64 %rem, ptr %frac_ns, align 8, !dbg !101
    #dbg_declare(ptr %frac_ns, !65, !DIExpression(), !102)
  %div32 = sdiv i64 %rem, 1000000, !dbg !103
  %frac_ms = alloca i64, align 8, !dbg !103
  store i64 %div32, ptr %frac_ms, align 8, !dbg !103
    #dbg_declare(ptr %frac_ms, !66, !DIExpression(), !104)
  %eq33 = icmp eq i64 %div32, 0, !dbg !103
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !103
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !103
  br i1 %cond35, label %then36, label %else37, !dbg !103

else28:                                           ; preds = %merge23
  br label %merge29, !dbg !105

merge29:                                          ; preds = %else28
  %ns_val135 = load i64, ptr %ns_val, align 8, !dbg !105
  %ge136 = icmp sge i64 %ns_val135, 1000000, !dbg !105
  %ge.i64137 = zext i1 %ge136 to i64, !dbg !105
  %cond138 = trunc i64 %ge.i64137 to i1, !dbg !105
  br i1 %cond138, label %then139, label %else140, !dbg !105

then36:                                           ; preds = %then27
  %call = call ptr @time_i64_to_string(i64 %div), !dbg !106
  %r.nat = ptrtoint ptr %call to i64, !dbg !106
  %ws = alloca i64, align 8, !dbg !106
  store i64 %r.nat, ptr %ws, align 8, !dbg !106
    #dbg_declare(ptr %ws, !67, !DIExpression(), !107)
  %prefix39 = load ptr, ptr %prefix, align 8, !dbg !108
  %concat = call ptr @__vela_string_concat(ptr %prefix39, i64 %r.nat), !dbg !108
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !108
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !108
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !108
  %ret.ptr = inttoptr i64 %concat.i6441 to ptr, !dbg !108
  ret ptr %ret.ptr, !dbg !108

else37:                                           ; preds = %then27
  br label %merge38, !dbg !108

merge38:                                          ; preds = %else37
  %div42 = sdiv i64 %div32, 100, !dbg !109
  %tenths = alloca i64, align 8, !dbg !109
  store i64 %div42, ptr %tenths, align 8, !dbg !109
    #dbg_declare(ptr %tenths, !68, !DIExpression(), !110)
  %rem43 = srem i64 %div32, 100, !dbg !111
  %tenths_rem = alloca i64, align 8, !dbg !111
  store i64 %rem43, ptr %tenths_rem, align 8, !dbg !111
    #dbg_declare(ptr %tenths_rem, !69, !DIExpression(), !112)
  %eq44 = icmp eq i64 %rem43, 0, !dbg !111
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !111
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !111
  br i1 %cond46, label %then47, label %else48, !dbg !111

then47:                                           ; preds = %merge38
  %call50 = call ptr @time_i64_to_string(i64 %div), !dbg !113
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !113
  %ws52 = alloca i64, align 8, !dbg !113
  store i64 %r.nat51, ptr %ws52, align 8, !dbg !113
    #dbg_declare(ptr %ws52, !70, !DIExpression(), !114)
  %call53 = call ptr @time_i64_to_string(i64 %div42), !dbg !115
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !115
  %ts = alloca i64, align 8, !dbg !115
  store i64 %r.nat54, ptr %ts, align 8, !dbg !115
    #dbg_declare(ptr %ts, !71, !DIExpression(), !116)
  %prefix55 = load ptr, ptr %prefix, align 8, !dbg !117
  %concat56 = call ptr @__vela_string_concat(ptr %prefix55, i64 %r.nat51), !dbg !117
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !117
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !117
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !117
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 %r.nat54), !dbg !117
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !117
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !117
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !117
  %ret.ptr64 = inttoptr i64 %concat.i6463 to ptr, !dbg !117
  ret ptr %ret.ptr64, !dbg !117

else48:                                           ; preds = %merge38
  br label %merge49, !dbg !117

merge49:                                          ; preds = %else48
  %div65 = sdiv i64 %div32, 10, !dbg !118
  %hundredths = alloca i64, align 8, !dbg !118
  store i64 %div65, ptr %hundredths, align 8, !dbg !118
    #dbg_declare(ptr %hundredths, !72, !DIExpression(), !119)
  %rem66 = srem i64 %div32, 10, !dbg !120
  %hundredths_rem = alloca i64, align 8, !dbg !120
  store i64 %rem66, ptr %hundredths_rem, align 8, !dbg !120
    #dbg_declare(ptr %hundredths_rem, !73, !DIExpression(), !121)
  %eq67 = icmp eq i64 %rem66, 0, !dbg !120
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !120
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !120
  br i1 %cond69, label %then70, label %else71, !dbg !120

then70:                                           ; preds = %merge49
  %call73 = call ptr @time_i64_to_string(i64 %div), !dbg !122
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !122
  %ws75 = alloca i64, align 8, !dbg !122
  store i64 %r.nat74, ptr %ws75, align 8, !dbg !122
    #dbg_declare(ptr %ws75, !74, !DIExpression(), !123)
  %call76 = call ptr @time_pad2(i64 %div65), !dbg !124
  %r.nat77 = ptrtoint ptr %call76 to i64, !dbg !124
  %hs = alloca i64, align 8, !dbg !124
  store i64 %r.nat77, ptr %hs, align 8, !dbg !124
    #dbg_declare(ptr %hs, !75, !DIExpression(), !125)
  %prefix78 = load ptr, ptr %prefix, align 8, !dbg !126
  %concat79 = call ptr @__vela_string_concat(ptr %prefix78, i64 %r.nat74), !dbg !126
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !126
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !126
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 %r.nat77), !dbg !126
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !126
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !126
  %ret.ptr87 = inttoptr i64 %concat.i6486 to ptr, !dbg !126
  ret ptr %ret.ptr87, !dbg !126

else71:                                           ; preds = %merge49
  br label %merge72, !dbg !126

merge72:                                          ; preds = %else71
  %call88 = call ptr @time_i64_to_string(i64 %div), !dbg !127
  %r.nat89 = ptrtoint ptr %call88 to i64, !dbg !127
  %ws90 = alloca i64, align 8, !dbg !127
  store i64 %r.nat89, ptr %ws90, align 8, !dbg !127
    #dbg_declare(ptr %ws90, !76, !DIExpression(), !128)
  %call91 = call ptr @time_i64_to_string(i64 %div32), !dbg !129
  %r.nat92 = ptrtoint ptr %call91 to i64, !dbg !129
  %fs = alloca i64, align 8, !dbg !129
  store i64 %r.nat92, ptr %fs, align 8, !dbg !129
    #dbg_declare(ptr %fs, !77, !DIExpression(), !130)
  %lt93 = icmp slt i64 %div32, 10, !dbg !129
  %lt.i6494 = zext i1 %lt93 to i64, !dbg !129
  %cond95 = trunc i64 %lt.i6494 to i1, !dbg !129
  br i1 %cond95, label %then96, label %else97, !dbg !129

then96:                                           ; preds = %merge72
  %prefix99 = load ptr, ptr %prefix, align 8, !dbg !131
  %concat100 = call ptr @__vela_string_concat(ptr %prefix99, i64 %r.nat89), !dbg !131
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !131
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !131
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !131
  %concat104 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 %r.nat92), !dbg !131
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !131
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !131
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !131
  %ret.ptr108 = inttoptr i64 %concat.i64107 to ptr, !dbg !131
  ret ptr %ret.ptr108, !dbg !131

else97:                                           ; preds = %merge72
  br label %merge98, !dbg !131

merge98:                                          ; preds = %else97
  %lt109 = icmp slt i64 %div32, 100, !dbg !131
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !131
  %cond111 = trunc i64 %lt.i64110 to i1, !dbg !131
  br i1 %cond111, label %then112, label %else113, !dbg !131

then112:                                          ; preds = %merge98
  %prefix115 = load ptr, ptr %prefix, align 8, !dbg !132
  %concat116 = call ptr @__vela_string_concat(ptr %prefix115, i64 %r.nat89), !dbg !132
  %concat.i64117 = ptrtoint ptr %concat116 to i64, !dbg !132
  %concat118 = call ptr @__vela_string_concat(i64 %concat.i64117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !132
  %concat120 = call ptr @__vela_string_concat(i64 %concat.i64119, i64 %r.nat92), !dbg !132
  %concat.i64121 = ptrtoint ptr %concat120 to i64, !dbg !132
  %concat122 = call ptr @__vela_string_concat(i64 %concat.i64121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64123 = ptrtoint ptr %concat122 to i64, !dbg !132
  %ret.ptr124 = inttoptr i64 %concat.i64123 to ptr, !dbg !132
  ret ptr %ret.ptr124, !dbg !132

else113:                                          ; preds = %merge98
  br label %merge114, !dbg !132

merge114:                                         ; preds = %else113
  %prefix125 = load ptr, ptr %prefix, align 8, !dbg !105
  %concat126 = call ptr @__vela_string_concat(ptr %prefix125, i64 %r.nat89), !dbg !105
  %concat.i64127 = ptrtoint ptr %concat126 to i64, !dbg !105
  %concat128 = call ptr @__vela_string_concat(i64 %concat.i64127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !105
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !105
  %concat130 = call ptr @__vela_string_concat(i64 %concat.i64129, i64 %r.nat92), !dbg !105
  %concat.i64131 = ptrtoint ptr %concat130 to i64, !dbg !105
  %concat132 = call ptr @__vela_string_concat(i64 %concat.i64131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !105
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !105
  %ret.ptr134 = inttoptr i64 %concat.i64133 to ptr, !dbg !105
  ret ptr %ret.ptr134, !dbg !105

then139:                                          ; preds = %merge29
  %ns_val142 = load i64, ptr %ns_val, align 8, !dbg !133
  %div143 = sdiv i64 %ns_val142, 1000000, !dbg !133
  %whole144 = alloca i64, align 8, !dbg !133
  store i64 %div143, ptr %whole144, align 8, !dbg !133
    #dbg_declare(ptr %whole144, !78, !DIExpression(), !134)
  %ns_val145 = load i64, ptr %ns_val, align 8, !dbg !135
  %rem146 = srem i64 %ns_val145, 1000000, !dbg !135
  %div147 = sdiv i64 %rem146, 1000, !dbg !135
  %frac_us = alloca i64, align 8, !dbg !135
  store i64 %div147, ptr %frac_us, align 8, !dbg !135
    #dbg_declare(ptr %frac_us, !79, !DIExpression(), !136)
  %eq148 = icmp eq i64 %div147, 0, !dbg !135
  %eq.i64149 = zext i1 %eq148 to i64, !dbg !135
  %cond150 = trunc i64 %eq.i64149 to i1, !dbg !135
  br i1 %cond150, label %then151, label %else152, !dbg !135

else140:                                          ; preds = %merge29
  br label %merge141, !dbg !137

merge141:                                         ; preds = %else140
  %ns_val234 = load i64, ptr %ns_val, align 8, !dbg !137
  %ge235 = icmp sge i64 %ns_val234, 1000, !dbg !137
  %ge.i64236 = zext i1 %ge235 to i64, !dbg !137
  %cond237 = trunc i64 %ge.i64236 to i1, !dbg !137
  br i1 %cond237, label %then238, label %else239, !dbg !137

then151:                                          ; preds = %then139
  %call154 = call ptr @time_i64_to_string(i64 %div143), !dbg !138
  %r.nat155 = ptrtoint ptr %call154 to i64, !dbg !138
  %ws156 = alloca i64, align 8, !dbg !138
  store i64 %r.nat155, ptr %ws156, align 8, !dbg !138
    #dbg_declare(ptr %ws156, !80, !DIExpression(), !139)
  %prefix157 = load ptr, ptr %prefix, align 8, !dbg !140
  %concat158 = call ptr @__vela_string_concat(ptr %prefix157, i64 %r.nat155), !dbg !140
  %concat.i64159 = ptrtoint ptr %concat158 to i64, !dbg !140
  %concat160 = call ptr @__vela_string_concat(i64 %concat.i64159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !140
  %concat.i64161 = ptrtoint ptr %concat160 to i64, !dbg !140
  %ret.ptr162 = inttoptr i64 %concat.i64161 to ptr, !dbg !140
  ret ptr %ret.ptr162, !dbg !140

else152:                                          ; preds = %then139
  br label %merge153, !dbg !140

merge153:                                         ; preds = %else152
  %call163 = call ptr @time_i64_to_string(i64 %div143), !dbg !141
  %r.nat164 = ptrtoint ptr %call163 to i64, !dbg !141
  %ws165 = alloca i64, align 8, !dbg !141
  store i64 %r.nat164, ptr %ws165, align 8, !dbg !141
    #dbg_declare(ptr %ws165, !81, !DIExpression(), !142)
  %div166 = sdiv i64 %div147, 100, !dbg !143
  %tenths167 = alloca i64, align 8, !dbg !143
  store i64 %div166, ptr %tenths167, align 8, !dbg !143
    #dbg_declare(ptr %tenths167, !82, !DIExpression(), !144)
  %rem168 = srem i64 %div147, 100, !dbg !145
  %tenths_rem169 = alloca i64, align 8, !dbg !145
  store i64 %rem168, ptr %tenths_rem169, align 8, !dbg !145
    #dbg_declare(ptr %tenths_rem169, !83, !DIExpression(), !146)
  %eq170 = icmp eq i64 %rem168, 0, !dbg !145
  %eq.i64171 = zext i1 %eq170 to i64, !dbg !145
  %cond172 = trunc i64 %eq.i64171 to i1, !dbg !145
  br i1 %cond172, label %then173, label %else174, !dbg !145

then173:                                          ; preds = %merge153
  %call176 = call ptr @time_i64_to_string(i64 %div166), !dbg !147
  %r.nat177 = ptrtoint ptr %call176 to i64, !dbg !147
  %ts178 = alloca i64, align 8, !dbg !147
  store i64 %r.nat177, ptr %ts178, align 8, !dbg !147
    #dbg_declare(ptr %ts178, !84, !DIExpression(), !148)
  %prefix179 = load ptr, ptr %prefix, align 8, !dbg !149
  %concat180 = call ptr @__vela_string_concat(ptr %prefix179, i64 %r.nat164), !dbg !149
  %concat.i64181 = ptrtoint ptr %concat180 to i64, !dbg !149
  %concat182 = call ptr @__vela_string_concat(i64 %concat.i64181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !149
  %concat.i64183 = ptrtoint ptr %concat182 to i64, !dbg !149
  %concat184 = call ptr @__vela_string_concat(i64 %concat.i64183, i64 %r.nat177), !dbg !149
  %concat.i64185 = ptrtoint ptr %concat184 to i64, !dbg !149
  %concat186 = call ptr @__vela_string_concat(i64 %concat.i64185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !149
  %concat.i64187 = ptrtoint ptr %concat186 to i64, !dbg !149
  %ret.ptr188 = inttoptr i64 %concat.i64187 to ptr, !dbg !149
  ret ptr %ret.ptr188, !dbg !149

else174:                                          ; preds = %merge153
  br label %merge175, !dbg !149

merge175:                                         ; preds = %else174
  %call189 = call ptr @time_i64_to_string(i64 %div147), !dbg !150
  %r.nat190 = ptrtoint ptr %call189 to i64, !dbg !150
  %fs191 = alloca i64, align 8, !dbg !150
  store i64 %r.nat190, ptr %fs191, align 8, !dbg !150
    #dbg_declare(ptr %fs191, !85, !DIExpression(), !151)
  %lt192 = icmp slt i64 %div147, 10, !dbg !150
  %lt.i64193 = zext i1 %lt192 to i64, !dbg !150
  %cond194 = trunc i64 %lt.i64193 to i1, !dbg !150
  br i1 %cond194, label %then195, label %else196, !dbg !150

then195:                                          ; preds = %merge175
  %prefix198 = load ptr, ptr %prefix, align 8, !dbg !152
  %concat199 = call ptr @__vela_string_concat(ptr %prefix198, i64 %r.nat164), !dbg !152
  %concat.i64200 = ptrtoint ptr %concat199 to i64, !dbg !152
  %concat201 = call ptr @__vela_string_concat(i64 %concat.i64200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !152
  %concat.i64202 = ptrtoint ptr %concat201 to i64, !dbg !152
  %concat203 = call ptr @__vela_string_concat(i64 %concat.i64202, i64 %r.nat190), !dbg !152
  %concat.i64204 = ptrtoint ptr %concat203 to i64, !dbg !152
  %concat205 = call ptr @__vela_string_concat(i64 %concat.i64204, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !152
  %concat.i64206 = ptrtoint ptr %concat205 to i64, !dbg !152
  %ret.ptr207 = inttoptr i64 %concat.i64206 to ptr, !dbg !152
  ret ptr %ret.ptr207, !dbg !152

else196:                                          ; preds = %merge175
  br label %merge197, !dbg !152

merge197:                                         ; preds = %else196
  %lt208 = icmp slt i64 %div147, 100, !dbg !152
  %lt.i64209 = zext i1 %lt208 to i64, !dbg !152
  %cond210 = trunc i64 %lt.i64209 to i1, !dbg !152
  br i1 %cond210, label %then211, label %else212, !dbg !152

then211:                                          ; preds = %merge197
  %prefix214 = load ptr, ptr %prefix, align 8, !dbg !153
  %concat215 = call ptr @__vela_string_concat(ptr %prefix214, i64 %r.nat164), !dbg !153
  %concat.i64216 = ptrtoint ptr %concat215 to i64, !dbg !153
  %concat217 = call ptr @__vela_string_concat(i64 %concat.i64216, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !153
  %concat.i64218 = ptrtoint ptr %concat217 to i64, !dbg !153
  %concat219 = call ptr @__vela_string_concat(i64 %concat.i64218, i64 %r.nat190), !dbg !153
  %concat.i64220 = ptrtoint ptr %concat219 to i64, !dbg !153
  %concat221 = call ptr @__vela_string_concat(i64 %concat.i64220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !153
  %concat.i64222 = ptrtoint ptr %concat221 to i64, !dbg !153
  %ret.ptr223 = inttoptr i64 %concat.i64222 to ptr, !dbg !153
  ret ptr %ret.ptr223, !dbg !153

else212:                                          ; preds = %merge197
  br label %merge213, !dbg !153

merge213:                                         ; preds = %else212
  %prefix224 = load ptr, ptr %prefix, align 8, !dbg !137
  %concat225 = call ptr @__vela_string_concat(ptr %prefix224, i64 %r.nat164), !dbg !137
  %concat.i64226 = ptrtoint ptr %concat225 to i64, !dbg !137
  %concat227 = call ptr @__vela_string_concat(i64 %concat.i64226, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !137
  %concat.i64228 = ptrtoint ptr %concat227 to i64, !dbg !137
  %concat229 = call ptr @__vela_string_concat(i64 %concat.i64228, i64 %r.nat190), !dbg !137
  %concat.i64230 = ptrtoint ptr %concat229 to i64, !dbg !137
  %concat231 = call ptr @__vela_string_concat(i64 %concat.i64230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !137
  %concat.i64232 = ptrtoint ptr %concat231 to i64, !dbg !137
  %ret.ptr233 = inttoptr i64 %concat.i64232 to ptr, !dbg !137
  ret ptr %ret.ptr233, !dbg !137

then238:                                          ; preds = %merge141
  %ns_val241 = load i64, ptr %ns_val, align 8, !dbg !154
  %div242 = sdiv i64 %ns_val241, 1000, !dbg !154
  %whole243 = alloca i64, align 8, !dbg !154
  store i64 %div242, ptr %whole243, align 8, !dbg !154
    #dbg_declare(ptr %whole243, !86, !DIExpression(), !155)
  %ns_val244 = load i64, ptr %ns_val, align 8, !dbg !156
  %rem245 = srem i64 %ns_val244, 1000, !dbg !156
  %frac = alloca i64, align 8, !dbg !156
  store i64 %rem245, ptr %frac, align 8, !dbg !156
    #dbg_declare(ptr %frac, !87, !DIExpression(), !157)
  %eq246 = icmp eq i64 %rem245, 0, !dbg !156
  %eq.i64247 = zext i1 %eq246 to i64, !dbg !156
  %cond248 = trunc i64 %eq.i64247 to i1, !dbg !156
  br i1 %cond248, label %then249, label %else250, !dbg !156

else239:                                          ; preds = %merge141
  br label %merge240, !dbg !158

merge240:                                         ; preds = %else239
  %ns_val309 = load i64, ptr %ns_val, align 8, !dbg !159
  %call310 = call ptr @time_i64_to_string(i64 %ns_val309), !dbg !159
  %r.nat311 = ptrtoint ptr %call310 to i64, !dbg !159
  %ns_str = alloca i64, align 8, !dbg !159
  store i64 %r.nat311, ptr %ns_str, align 8, !dbg !159
    #dbg_declare(ptr %ns_str, !91, !DIExpression(), !160)
  %prefix312 = load ptr, ptr %prefix, align 8, !dbg !161
  %concat313 = call ptr @__vela_string_concat(ptr %prefix312, i64 %r.nat311), !dbg !161
  %concat.i64314 = ptrtoint ptr %concat313 to i64, !dbg !161
  %concat315 = call ptr @__vela_string_concat(i64 %concat.i64314, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !161
  %concat.i64316 = ptrtoint ptr %concat315 to i64, !dbg !161
  %ret.ptr317 = inttoptr i64 %concat.i64316 to ptr, !dbg !161
  ret ptr %ret.ptr317, !dbg !161

then249:                                          ; preds = %then238
  %call252 = call ptr @time_i64_to_string(i64 %div242), !dbg !162
  %r.nat253 = ptrtoint ptr %call252 to i64, !dbg !162
  %ws254 = alloca i64, align 8, !dbg !162
  store i64 %r.nat253, ptr %ws254, align 8, !dbg !162
    #dbg_declare(ptr %ws254, !88, !DIExpression(), !163)
  %prefix255 = load ptr, ptr %prefix, align 8, !dbg !164
  %concat256 = call ptr @__vela_string_concat(ptr %prefix255, i64 %r.nat253), !dbg !164
  %concat.i64257 = ptrtoint ptr %concat256 to i64, !dbg !164
  %concat258 = call ptr @__vela_string_concat(i64 %concat.i64257, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !164
  %concat.i64259 = ptrtoint ptr %concat258 to i64, !dbg !164
  %ret.ptr260 = inttoptr i64 %concat.i64259 to ptr, !dbg !164
  ret ptr %ret.ptr260, !dbg !164

else250:                                          ; preds = %then238
  br label %merge251, !dbg !164

merge251:                                         ; preds = %else250
  %call261 = call ptr @time_i64_to_string(i64 %div242), !dbg !165
  %r.nat262 = ptrtoint ptr %call261 to i64, !dbg !165
  %ws263 = alloca i64, align 8, !dbg !165
  store i64 %r.nat262, ptr %ws263, align 8, !dbg !165
    #dbg_declare(ptr %ws263, !89, !DIExpression(), !166)
  %call264 = call ptr @time_i64_to_string(i64 %rem245), !dbg !167
  %r.nat265 = ptrtoint ptr %call264 to i64, !dbg !167
  %fs266 = alloca i64, align 8, !dbg !167
  store i64 %r.nat265, ptr %fs266, align 8, !dbg !167
    #dbg_declare(ptr %fs266, !90, !DIExpression(), !168)
  %lt267 = icmp slt i64 %rem245, 10, !dbg !167
  %lt.i64268 = zext i1 %lt267 to i64, !dbg !167
  %cond269 = trunc i64 %lt.i64268 to i1, !dbg !167
  br i1 %cond269, label %then270, label %else271, !dbg !167

then270:                                          ; preds = %merge251
  %prefix273 = load ptr, ptr %prefix, align 8, !dbg !169
  %concat274 = call ptr @__vela_string_concat(ptr %prefix273, i64 %r.nat262), !dbg !169
  %concat.i64275 = ptrtoint ptr %concat274 to i64, !dbg !169
  %concat276 = call ptr @__vela_string_concat(i64 %concat.i64275, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !169
  %concat.i64277 = ptrtoint ptr %concat276 to i64, !dbg !169
  %concat278 = call ptr @__vela_string_concat(i64 %concat.i64277, i64 %r.nat265), !dbg !169
  %concat.i64279 = ptrtoint ptr %concat278 to i64, !dbg !169
  %concat280 = call ptr @__vela_string_concat(i64 %concat.i64279, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !169
  %concat.i64281 = ptrtoint ptr %concat280 to i64, !dbg !169
  %ret.ptr282 = inttoptr i64 %concat.i64281 to ptr, !dbg !169
  ret ptr %ret.ptr282, !dbg !169

else271:                                          ; preds = %merge251
  br label %merge272, !dbg !169

merge272:                                         ; preds = %else271
  %lt283 = icmp slt i64 %rem245, 100, !dbg !169
  %lt.i64284 = zext i1 %lt283 to i64, !dbg !169
  %cond285 = trunc i64 %lt.i64284 to i1, !dbg !169
  br i1 %cond285, label %then286, label %else287, !dbg !169

then286:                                          ; preds = %merge272
  %prefix289 = load ptr, ptr %prefix, align 8, !dbg !170
  %concat290 = call ptr @__vela_string_concat(ptr %prefix289, i64 %r.nat262), !dbg !170
  %concat.i64291 = ptrtoint ptr %concat290 to i64, !dbg !170
  %concat292 = call ptr @__vela_string_concat(i64 %concat.i64291, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !170
  %concat.i64293 = ptrtoint ptr %concat292 to i64, !dbg !170
  %concat294 = call ptr @__vela_string_concat(i64 %concat.i64293, i64 %r.nat265), !dbg !170
  %concat.i64295 = ptrtoint ptr %concat294 to i64, !dbg !170
  %concat296 = call ptr @__vela_string_concat(i64 %concat.i64295, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !170
  %concat.i64297 = ptrtoint ptr %concat296 to i64, !dbg !170
  %ret.ptr298 = inttoptr i64 %concat.i64297 to ptr, !dbg !170
  ret ptr %ret.ptr298, !dbg !170

else287:                                          ; preds = %merge272
  br label %merge288, !dbg !170

merge288:                                         ; preds = %else287
  %prefix299 = load ptr, ptr %prefix, align 8, !dbg !158
  %concat300 = call ptr @__vela_string_concat(ptr %prefix299, i64 %r.nat262), !dbg !158
  %concat.i64301 = ptrtoint ptr %concat300 to i64, !dbg !158
  %concat302 = call ptr @__vela_string_concat(i64 %concat.i64301, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !158
  %concat.i64303 = ptrtoint ptr %concat302 to i64, !dbg !158
  %concat304 = call ptr @__vela_string_concat(i64 %concat.i64303, i64 %r.nat265), !dbg !158
  %concat.i64305 = ptrtoint ptr %concat304 to i64, !dbg !158
  %concat306 = call ptr @__vela_string_concat(i64 %concat.i64305, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !158
  %concat.i64307 = ptrtoint ptr %concat306 to i64, !dbg !158
  %ret.ptr308 = inttoptr i64 %concat.i64307 to ptr, !dbg !158
  ret ptr %ret.ptr308, !dbg !158
}

define i1 @time_is_leap_year(i64 %0) !dbg !171 {
entry:
  %year = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %year, align 8, !dbg !161
  %year1 = load i64, ptr %year, align 8, !dbg !161
  %rem = srem i64 %year1, 4, !dbg !161
  %ne = icmp ne i64 %rem, 0, !dbg !161
  %ne.i64 = zext i1 %ne to i64, !dbg !161
  %cond = trunc i64 %ne.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  ret i1 false, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %year2 = load i64, ptr %year, align 8, !dbg !172
  %rem3 = srem i64 %year2, 100, !dbg !172
  %ne4 = icmp ne i64 %rem3, 0, !dbg !172
  %ne.i645 = zext i1 %ne4 to i64, !dbg !172
  %cond6 = trunc i64 %ne.i645 to i1, !dbg !172
  br i1 %cond6, label %then7, label %else8, !dbg !172

then7:                                            ; preds = %merge
  ret i1 true, !dbg !173

else8:                                            ; preds = %merge
  br label %merge9, !dbg !173

merge9:                                           ; preds = %else8
  %year10 = load i64, ptr %year, align 8, !dbg !173
  %rem11 = srem i64 %year10, 400, !dbg !173
  %eq = icmp eq i64 %rem11, 0, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %cond12, label %then13, label %else14, !dbg !173

then13:                                           ; preds = %merge9
  ret i1 true, !dbg !174

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !174

merge15:                                          ; preds = %else14
  ret i1 false, !dbg !175
}

define i64 @time_days_in_month(i64 %0, i64 %1) !dbg !176 {
entry:
  %month = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %month, align 8, !dbg !175
  %year = alloca i64, align 8, !dbg !175
  store i64 %1, ptr %year, align 8, !dbg !175
  %month1 = load i64, ptr %month, align 8, !dbg !175
  %eq = icmp eq i64 %month1, 1, !dbg !175
  %eq.i64 = zext i1 %eq to i64, !dbg !175
  %cond = trunc i64 %eq.i64 to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  ret i64 31, !dbg !177

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %month2 = load i64, ptr %month, align 8, !dbg !177
  %eq3 = icmp eq i64 %month2, 2, !dbg !177
  %eq.i644 = zext i1 %eq3 to i64, !dbg !177
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !177
  br i1 %cond5, label %then6, label %else7, !dbg !177

then6:                                            ; preds = %merge
  %year9 = load i64, ptr %year, align 8, !dbg !177
  %call = call i1 @time_is_leap_year(i64 %year9), !dbg !177
  %p.nat = zext i1 %call to i64, !dbg !177
  %cond10 = trunc i64 %p.nat to i1, !dbg !177
  br i1 %cond10, label %then11, label %else12, !dbg !177

else7:                                            ; preds = %merge
  br label %merge8, !dbg !178

merge8:                                           ; preds = %else7
  %month14 = load i64, ptr %month, align 8, !dbg !178
  %eq15 = icmp eq i64 %month14, 3, !dbg !178
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !178
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !178
  br i1 %cond17, label %then18, label %else19, !dbg !178

then11:                                           ; preds = %then6
  ret i64 29, !dbg !179

else12:                                           ; preds = %then6
  br label %merge13, !dbg !179

merge13:                                          ; preds = %else12
  ret i64 28, !dbg !178

then18:                                           ; preds = %merge8
  ret i64 31, !dbg !180

else19:                                           ; preds = %merge8
  br label %merge20, !dbg !180

merge20:                                          ; preds = %else19
  %month21 = load i64, ptr %month, align 8, !dbg !180
  %eq22 = icmp eq i64 %month21, 4, !dbg !180
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !180
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !180
  br i1 %cond24, label %then25, label %else26, !dbg !180

then25:                                           ; preds = %merge20
  ret i64 30, !dbg !181

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !181

merge27:                                          ; preds = %else26
  %month28 = load i64, ptr %month, align 8, !dbg !181
  %eq29 = icmp eq i64 %month28, 5, !dbg !181
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !181
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !181
  br i1 %cond31, label %then32, label %else33, !dbg !181

then32:                                           ; preds = %merge27
  ret i64 31, !dbg !182

else33:                                           ; preds = %merge27
  br label %merge34, !dbg !182

merge34:                                          ; preds = %else33
  %month35 = load i64, ptr %month, align 8, !dbg !182
  %eq36 = icmp eq i64 %month35, 6, !dbg !182
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !182
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !182
  br i1 %cond38, label %then39, label %else40, !dbg !182

then39:                                           ; preds = %merge34
  ret i64 30, !dbg !183

else40:                                           ; preds = %merge34
  br label %merge41, !dbg !183

merge41:                                          ; preds = %else40
  %month42 = load i64, ptr %month, align 8, !dbg !183
  %eq43 = icmp eq i64 %month42, 7, !dbg !183
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !183
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !183
  br i1 %cond45, label %then46, label %else47, !dbg !183

then46:                                           ; preds = %merge41
  ret i64 31, !dbg !184

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !184

merge48:                                          ; preds = %else47
  %month49 = load i64, ptr %month, align 8, !dbg !184
  %eq50 = icmp eq i64 %month49, 8, !dbg !184
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !184
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !184
  br i1 %cond52, label %then53, label %else54, !dbg !184

then53:                                           ; preds = %merge48
  ret i64 31, !dbg !185

else54:                                           ; preds = %merge48
  br label %merge55, !dbg !185

merge55:                                          ; preds = %else54
  %month56 = load i64, ptr %month, align 8, !dbg !185
  %eq57 = icmp eq i64 %month56, 9, !dbg !185
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !185
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !185
  br i1 %cond59, label %then60, label %else61, !dbg !185

then60:                                           ; preds = %merge55
  ret i64 30, !dbg !186

else61:                                           ; preds = %merge55
  br label %merge62, !dbg !186

merge62:                                          ; preds = %else61
  %month63 = load i64, ptr %month, align 8, !dbg !186
  %eq64 = icmp eq i64 %month63, 10, !dbg !186
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !186
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !186
  br i1 %cond66, label %then67, label %else68, !dbg !186

then67:                                           ; preds = %merge62
  ret i64 31, !dbg !187

else68:                                           ; preds = %merge62
  br label %merge69, !dbg !187

merge69:                                          ; preds = %else68
  %month70 = load i64, ptr %month, align 8, !dbg !187
  %eq71 = icmp eq i64 %month70, 11, !dbg !187
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !187
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !187
  br i1 %cond73, label %then74, label %else75, !dbg !187

then74:                                           ; preds = %merge69
  ret i64 30, !dbg !188

else75:                                           ; preds = %merge69
  br label %merge76, !dbg !188

merge76:                                          ; preds = %else75
  %month77 = load i64, ptr %month, align 8, !dbg !188
  %eq78 = icmp eq i64 %month77, 12, !dbg !188
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !188
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !188
  br i1 %cond80, label %then81, label %else82, !dbg !188

then81:                                           ; preds = %merge76
  ret i64 31, !dbg !189

else82:                                           ; preds = %merge76
  br label %merge83, !dbg !189

merge83:                                          ; preds = %else82
  ret i64 0, !dbg !190
}

define ptr @time_format_timestamp(i64 %0) !dbg !191 {
entry:
  %secs = alloca i64, align 8, !dbg !190
  store i64 %0, ptr %secs, align 8, !dbg !190
  %secs1 = load i64, ptr %secs, align 8, !dbg !190
  %lt = icmp slt i64 %secs1, 0, !dbg !190
  %lt.i64 = zext i1 %lt to i64, !dbg !190
  %cond = trunc i64 %lt.i64 to i1, !dbg !190
  br i1 %cond, label %then, label %else, !dbg !190

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !223

else:                                             ; preds = %entry
  br label %merge, !dbg !223

merge:                                            ; preds = %else
  %secs_per_day = alloca i64, align 8, !dbg !224
  store i64 86400, ptr %secs_per_day, align 8, !dbg !224
    #dbg_declare(ptr %secs_per_day, !193, !DIExpression(), !225)
  %secs_per_hour = alloca i64, align 8, !dbg !226
  store i64 3600, ptr %secs_per_hour, align 8, !dbg !226
    #dbg_declare(ptr %secs_per_hour, !194, !DIExpression(), !227)
  %secs_per_min = alloca i64, align 8, !dbg !228
  store i64 60, ptr %secs_per_min, align 8, !dbg !228
    #dbg_declare(ptr %secs_per_min, !195, !DIExpression(), !229)
  %remaining = alloca i64, align 8, !dbg !230
  %secs2 = load i64, ptr %secs, align 8, !dbg !230
  store i64 %secs2, ptr %remaining, align 8, !dbg !230
    #dbg_declare(ptr %remaining, !196, !DIExpression(), !231)
  %remaining3 = load i64, ptr %remaining, align 8, !dbg !232
  %div = sdiv i64 %remaining3, 86400, !dbg !232
  %total_days = alloca i64, align 8, !dbg !232
  store i64 %div, ptr %total_days, align 8, !dbg !232
    #dbg_declare(ptr %total_days, !197, !DIExpression(), !233)
  %remaining4 = load i64, ptr %remaining, align 8, !dbg !234
  %rem = srem i64 %remaining4, 86400, !dbg !234
  store i64 %rem, ptr %remaining, align 8, !dbg !234
  %remaining5 = load i64, ptr %remaining, align 8, !dbg !235
  %div6 = sdiv i64 %remaining5, 3600, !dbg !235
  %hour = alloca i64, align 8, !dbg !235
  store i64 %div6, ptr %hour, align 8, !dbg !235
    #dbg_declare(ptr %hour, !198, !DIExpression(), !236)
  %remaining7 = load i64, ptr %remaining, align 8, !dbg !237
  %rem8 = srem i64 %remaining7, 3600, !dbg !237
  store i64 %rem8, ptr %remaining, align 8, !dbg !237
  %remaining9 = load i64, ptr %remaining, align 8, !dbg !238
  %div10 = sdiv i64 %remaining9, 60, !dbg !238
  %minute = alloca i64, align 8, !dbg !238
  store i64 %div10, ptr %minute, align 8, !dbg !238
    #dbg_declare(ptr %minute, !199, !DIExpression(), !239)
  %remaining11 = load i64, ptr %remaining, align 8, !dbg !240
  %rem12 = srem i64 %remaining11, 60, !dbg !240
  %second = alloca i64, align 8, !dbg !240
  store i64 %rem12, ptr %second, align 8, !dbg !240
    #dbg_declare(ptr %second, !200, !DIExpression(), !241)
  %year = alloca i64, align 8, !dbg !242
  store i64 1970, ptr %year, align 8, !dbg !242
    #dbg_declare(ptr %year, !201, !DIExpression(), !243)
  %days_left = alloca i64, align 8, !dbg !244
  store i64 %div, ptr %days_left, align 8, !dbg !244
    #dbg_declare(ptr %days_left, !202, !DIExpression(), !245)
  br label %while.cond, !dbg !246

while.cond:                                       ; preds = %merge27, %merge
  %days_left13 = load i64, ptr %days_left, align 8, !dbg !246
  %gt = icmp sgt i64 %days_left13, 0, !dbg !246
  %gt.i64 = zext i1 %gt to i64, !dbg !246
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !246
  br i1 %cond14, label %while.body, label %while.end, !dbg !246

while.body:                                       ; preds = %while.cond
  %days_in_year = alloca i64, align 8, !dbg !247
  store i64 365, ptr %days_in_year, align 8, !dbg !247
    #dbg_declare(ptr %days_in_year, !203, !DIExpression(), !248)
  %year15 = load i64, ptr %year, align 8, !dbg !247
  %call = call i1 @time_is_leap_year(i64 %year15), !dbg !247
  %p.nat = zext i1 %call to i64, !dbg !247
  %cond16 = trunc i64 %p.nat to i1, !dbg !247
  br i1 %cond16, label %then17, label %else18, !dbg !247

while.end:                                        ; preds = %while.cond
  %year116 = load i64, ptr %year, align 8, !dbg !249
  %call117 = call ptr @time_pad4(i64 %year116), !dbg !249
  %r.nat118 = ptrtoint ptr %call117 to i64, !dbg !249
  %ys119 = alloca i64, align 8, !dbg !249
  store i64 %r.nat118, ptr %ys119, align 8, !dbg !249
    #dbg_declare(ptr %ys119, !219, !DIExpression(), !250)
  %call120 = call ptr @time_pad2(i64 %div6), !dbg !251
  %r.nat121 = ptrtoint ptr %call120 to i64, !dbg !251
  %hs122 = alloca i64, align 8, !dbg !251
  store i64 %r.nat121, ptr %hs122, align 8, !dbg !251
    #dbg_declare(ptr %hs122, !220, !DIExpression(), !252)
  %call123 = call ptr @time_pad2(i64 %div10), !dbg !253
  %r.nat124 = ptrtoint ptr %call123 to i64, !dbg !253
  %mins125 = alloca i64, align 8, !dbg !253
  store i64 %r.nat124, ptr %mins125, align 8, !dbg !253
    #dbg_declare(ptr %mins125, !221, !DIExpression(), !254)
  %call126 = call ptr @time_pad2(i64 %rem12), !dbg !255
  %r.nat127 = ptrtoint ptr %call126 to i64, !dbg !255
  %ss128 = alloca i64, align 8, !dbg !255
  store i64 %r.nat127, ptr %ss128, align 8, !dbg !255
    #dbg_declare(ptr %ss128, !222, !DIExpression(), !256)
  %concat129 = call ptr @__vela_string_concat(i64 %r.nat118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !257
  %concat.i64130 = ptrtoint ptr %concat129 to i64, !dbg !257
  %concat131 = call ptr @__vela_string_concat(i64 %concat.i64130, i64 %r.nat121), !dbg !257
  %concat.i64132 = ptrtoint ptr %concat131 to i64, !dbg !257
  %concat133 = call ptr @__vela_string_concat(i64 %concat.i64132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !257
  %concat.i64134 = ptrtoint ptr %concat133 to i64, !dbg !257
  %concat135 = call ptr @__vela_string_concat(i64 %concat.i64134, i64 %r.nat124), !dbg !257
  %concat.i64136 = ptrtoint ptr %concat135 to i64, !dbg !257
  %concat137 = call ptr @__vela_string_concat(i64 %concat.i64136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !257
  %concat.i64138 = ptrtoint ptr %concat137 to i64, !dbg !257
  %concat139 = call ptr @__vela_string_concat(i64 %concat.i64138, i64 %r.nat127), !dbg !257
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !257
  %ret.ptr141 = inttoptr i64 %concat.i64140 to ptr, !dbg !257
  ret ptr %ret.ptr141, !dbg !257

then17:                                           ; preds = %while.body
  store i64 366, ptr %days_in_year, align 8, !dbg !258
  br label %merge19, !dbg !258

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !258

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 366, %then17 ], [ 0, %else18 ], !dbg !258
  %days_left20 = load i64, ptr %days_left, align 8, !dbg !258
  %days_in_year21 = load i64, ptr %days_in_year, align 8, !dbg !258
  %lt22 = icmp slt i64 %days_left20, %days_in_year21, !dbg !258
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !258
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !258
  br i1 %cond24, label %then25, label %else26, !dbg !258

then25:                                           ; preds = %merge19
  %done = alloca i64, align 8, !dbg !259
  store i64 1, ptr %done, align 8, !dbg !259
    #dbg_declare(ptr %done, !204, !DIExpression(), !260)
  %done28 = load i64, ptr %done, align 8, !dbg !259
  %cond29 = trunc i64 %done28 to i1, !dbg !259
  br i1 %cond29, label %then30, label %else31, !dbg !259

else26:                                           ; preds = %merge19
  br label %merge27, !dbg !261

merge27:                                          ; preds = %else26, %merge32
  %ifval110 = phi i64 [ 0, %merge32 ], [ 0, %else26 ], !dbg !261
  %days_left111 = load i64, ptr %days_left, align 8, !dbg !262
  %days_in_year112 = load i64, ptr %days_in_year, align 8, !dbg !262
  %sub113 = sub i64 %days_left111, %days_in_year112, !dbg !262
  store i64 %sub113, ptr %days_left, align 8, !dbg !262
  %year114 = load i64, ptr %year, align 8, !dbg !263
  %add115 = add i64 %year114, 1, !dbg !263
  store i64 %add115, ptr %year, align 8, !dbg !263
  br label %while.cond, !dbg !263

then30:                                           ; preds = %then25
  %month = alloca i64, align 8, !dbg !264
  store i64 1, ptr %month, align 8, !dbg !264
    #dbg_declare(ptr %month, !205, !DIExpression(), !265)
  %day_rem = alloca i64, align 8, !dbg !266
  %days_left33 = load i64, ptr %days_left, align 8, !dbg !266
  store i64 %days_left33, ptr %day_rem, align 8, !dbg !266
    #dbg_declare(ptr %day_rem, !206, !DIExpression(), !267)
  br label %while.cond34, !dbg !268

else31:                                           ; preds = %then25
  br label %merge32, !dbg !261

merge32:                                          ; preds = %else31
  br label %merge27, !dbg !261

while.cond34:                                     ; preds = %merge48, %then30
  %month37 = load i64, ptr %month, align 8, !dbg !268
  %le = icmp sle i64 %month37, 12, !dbg !268
  %le.i64 = zext i1 %le to i64, !dbg !268
  %cond38 = trunc i64 %le.i64 to i1, !dbg !268
  br i1 %cond38, label %while.body35, label %while.end36, !dbg !268

while.body35:                                     ; preds = %while.cond34
  %month39 = load i64, ptr %month, align 8, !dbg !269
  %year40 = load i64, ptr %year, align 8, !dbg !269
  %call41 = call i64 @time_days_in_month(i64 %month39, i64 %year40), !dbg !269
  %dim = alloca i64, align 8, !dbg !269
  store i64 %call41, ptr %dim, align 8, !dbg !269
    #dbg_declare(ptr %dim, !207, !DIExpression(), !270)
  %day_rem42 = load i64, ptr %day_rem, align 8, !dbg !269
  %lt43 = icmp slt i64 %day_rem42, %call41, !dbg !269
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !269
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !269
  br i1 %cond45, label %then46, label %else47, !dbg !269

while.end36:                                      ; preds = %while.cond34
  %year84 = load i64, ptr %year, align 8, !dbg !271
  %call85 = call ptr @time_pad4(i64 %year84), !dbg !271
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !271
  %ys87 = alloca i64, align 8, !dbg !271
  store i64 %r.nat86, ptr %ys87, align 8, !dbg !271
    #dbg_declare(ptr %ys87, !215, !DIExpression(), !272)
  %call88 = call ptr @time_pad2(i64 %div6), !dbg !273
  %r.nat89 = ptrtoint ptr %call88 to i64, !dbg !273
  %hs90 = alloca i64, align 8, !dbg !273
  store i64 %r.nat89, ptr %hs90, align 8, !dbg !273
    #dbg_declare(ptr %hs90, !216, !DIExpression(), !274)
  %call91 = call ptr @time_pad2(i64 %div10), !dbg !275
  %r.nat92 = ptrtoint ptr %call91 to i64, !dbg !275
  %mins93 = alloca i64, align 8, !dbg !275
  store i64 %r.nat92, ptr %mins93, align 8, !dbg !275
    #dbg_declare(ptr %mins93, !217, !DIExpression(), !276)
  %call94 = call ptr @time_pad2(i64 %rem12), !dbg !277
  %r.nat95 = ptrtoint ptr %call94 to i64, !dbg !277
  %ss96 = alloca i64, align 8, !dbg !277
  store i64 %r.nat95, ptr %ss96, align 8, !dbg !277
    #dbg_declare(ptr %ss96, !218, !DIExpression(), !278)
  %concat97 = call ptr @__vela_string_concat(i64 %r.nat86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !261
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !261
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 %r.nat89), !dbg !261
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !261
  %concat101 = call ptr @__vela_string_concat(i64 %concat.i64100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !261
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !261
  %concat103 = call ptr @__vela_string_concat(i64 %concat.i64102, i64 %r.nat92), !dbg !261
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !261
  %concat105 = call ptr @__vela_string_concat(i64 %concat.i64104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !261
  %concat.i64106 = ptrtoint ptr %concat105 to i64, !dbg !261
  %concat107 = call ptr @__vela_string_concat(i64 %concat.i64106, i64 %r.nat95), !dbg !261
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !261
  %ret.ptr109 = inttoptr i64 %concat.i64108 to ptr, !dbg !261
  ret ptr %ret.ptr109, !dbg !261

then46:                                           ; preds = %while.body35
  %day_rem49 = load i64, ptr %day_rem, align 8, !dbg !279
  %add = add i64 %day_rem49, 1, !dbg !279
  %day = alloca i64, align 8, !dbg !279
  store i64 %add, ptr %day, align 8, !dbg !279
    #dbg_declare(ptr %day, !208, !DIExpression(), !280)
  %year50 = load i64, ptr %year, align 8, !dbg !281
  %call51 = call ptr @time_pad4(i64 %year50), !dbg !281
  %r.nat = ptrtoint ptr %call51 to i64, !dbg !281
  %ys = alloca i64, align 8, !dbg !281
  store i64 %r.nat, ptr %ys, align 8, !dbg !281
    #dbg_declare(ptr %ys, !209, !DIExpression(), !282)
  %month52 = load i64, ptr %month, align 8, !dbg !283
  %call53 = call ptr @time_pad2(i64 %month52), !dbg !283
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !283
  %ms = alloca i64, align 8, !dbg !283
  store i64 %r.nat54, ptr %ms, align 8, !dbg !283
    #dbg_declare(ptr %ms, !210, !DIExpression(), !284)
  %call55 = call ptr @time_pad2(i64 %add), !dbg !285
  %r.nat56 = ptrtoint ptr %call55 to i64, !dbg !285
  %ds = alloca i64, align 8, !dbg !285
  store i64 %r.nat56, ptr %ds, align 8, !dbg !285
    #dbg_declare(ptr %ds, !211, !DIExpression(), !286)
  %call57 = call ptr @time_pad2(i64 %div6), !dbg !287
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !287
  %hs = alloca i64, align 8, !dbg !287
  store i64 %r.nat58, ptr %hs, align 8, !dbg !287
    #dbg_declare(ptr %hs, !212, !DIExpression(), !288)
  %call59 = call ptr @time_pad2(i64 %div10), !dbg !289
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !289
  %mins = alloca i64, align 8, !dbg !289
  store i64 %r.nat60, ptr %mins, align 8, !dbg !289
    #dbg_declare(ptr %mins, !213, !DIExpression(), !290)
  %call61 = call ptr @time_pad2(i64 %rem12), !dbg !291
  %r.nat62 = ptrtoint ptr %call61 to i64, !dbg !291
  %ss = alloca i64, align 8, !dbg !291
  store i64 %r.nat62, ptr %ss, align 8, !dbg !291
    #dbg_declare(ptr %ss, !214, !DIExpression(), !292)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !293
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !293
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat54), !dbg !293
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !293
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !293
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !293
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 %r.nat56), !dbg !293
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !293
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !293
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !293
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6470, i64 %r.nat58), !dbg !293
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !293
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !293
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !293
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 %r.nat60), !dbg !293
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !293
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !293
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !293
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i6478, i64 %r.nat62), !dbg !293
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !293
  %ret.ptr = inttoptr i64 %concat.i6480 to ptr, !dbg !293
  ret ptr %ret.ptr, !dbg !293

else47:                                           ; preds = %while.body35
  br label %merge48, !dbg !293

merge48:                                          ; preds = %else47
  %day_rem81 = load i64, ptr %day_rem, align 8, !dbg !294
  %sub = sub i64 %day_rem81, %call41, !dbg !294
  store i64 %sub, ptr %day_rem, align 8, !dbg !294
  %month82 = load i64, ptr %month, align 8, !dbg !295
  %add83 = add i64 %month82, 1, !dbg !295
  store i64 %add83, ptr %month, align 8, !dbg !295
  br label %while.cond34, !dbg !295
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/time.vl", directory: ".")
!2 = distinct !DISubprogram(name: "time_duration_from_ns", linkageName: "time_duration_from_ns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 21, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "time_duration_from_us", linkageName: "time_duration_from_us", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 25, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "time_duration_from_ms", linkageName: "time_duration_from_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 29, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "time_duration_from_secs", linkageName: "time_duration_from_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 33, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "time_duration_to_ns", linkageName: "time_duration_to_ns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 41, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "time_duration_to_ms", linkageName: "time_duration_to_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 45, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "time_duration_to_secs", linkageName: "time_duration_to_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 49, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "time_duration_add", linkageName: "time_duration_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 57, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "time_duration_is_zero", linkageName: "time_duration_is_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 61, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "time_i64_to_string", linkageName: "time_i64_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !26, !27, !28, !29, !30}
!24 = !DILocalVariable(name: "n", scope: !22, file: !1, line: 70, type: !25)
!25 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!26 = !DILocalVariable(name: "negative", scope: !22, file: !1, line: 71, type: !25)
!27 = !DILocalVariable(name: "result", scope: !22, file: !1, line: 76, type: !25)
!28 = !DILocalVariable(name: "digit", scope: !22, file: !1, line: 78, type: !25)
!29 = !DILocalVariable(name: "ch", scope: !22, file: !1, line: 79, type: !25)
!30 = !DILocalVariable(name: "d_str", scope: !22, file: !1, line: 80, type: !25)
!31 = !DILocation(line: 69, column: 19, scope: !22)
!32 = !DILocation(line: 70, column: 5, scope: !22)
!33 = !DILocation(line: 70, scope: !22)
!34 = !DILocation(line: 71, column: 5, scope: !22)
!35 = !DILocation(line: 71, scope: !22)
!36 = !DILocation(line: 73, column: 18, scope: !22)
!37 = !DILocation(line: 74, column: 11, scope: !22)
!38 = !DILocation(line: 76, column: 5, scope: !22)
!39 = !DILocation(line: 76, scope: !22)
!40 = !DILocation(line: 77, column: 5, scope: !22)
!41 = !DILocation(line: 78, column: 9, scope: !22)
!42 = !DILocation(line: 78, scope: !22)
!43 = !DILocation(line: 79, column: 9, scope: !22)
!44 = !DILocation(line: 79, scope: !22)
!45 = !DILocation(line: 80, column: 9, scope: !22)
!46 = !DILocation(line: 80, scope: !22)
!47 = !DILocation(line: 81, column: 16, scope: !22)
!48 = !DILocation(line: 82, column: 11, scope: !22)
!49 = !DILocation(line: 85, column: 16, scope: !22)
!50 = !DILocation(line: 87, column: 5, scope: !22)
!51 = distinct !DISubprogram(name: "time_pad2", linkageName: "time_pad2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 91, column: 18, scope: !51)
!53 = !DILocation(line: 93, column: 9, scope: !51)
!54 = !DILocation(line: 95, column: 5, scope: !51)
!55 = distinct !DISubprogram(name: "time_pad4", linkageName: "time_pad4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 100, column: 9, scope: !55)
!57 = !DILocation(line: 103, column: 9, scope: !55)
!58 = !DILocation(line: 106, column: 9, scope: !55)
!59 = !DILocation(line: 108, column: 5, scope: !55)
!60 = distinct !DISubprogram(name: "time_duration_format", linkageName: "time_duration_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91}
!62 = !DILocalVariable(name: "ns_val", scope: !60, file: !1, line: 119, type: !25)
!63 = !DILocalVariable(name: "prefix", scope: !60, file: !1, line: 123, type: !25)
!64 = !DILocalVariable(name: "whole", scope: !60, file: !1, line: 129, type: !25)
!65 = !DILocalVariable(name: "frac_ns", scope: !60, file: !1, line: 130, type: !25)
!66 = !DILocalVariable(name: "frac_ms", scope: !60, file: !1, line: 131, type: !25)
!67 = !DILocalVariable(name: "ws", scope: !60, file: !1, line: 133, type: !25)
!68 = !DILocalVariable(name: "tenths", scope: !60, file: !1, line: 137, type: !25)
!69 = !DILocalVariable(name: "tenths_rem", scope: !60, file: !1, line: 138, type: !25)
!70 = !DILocalVariable(name: "ws", scope: !60, file: !1, line: 140, type: !25)
!71 = !DILocalVariable(name: "ts", scope: !60, file: !1, line: 141, type: !25)
!72 = !DILocalVariable(name: "hundredths", scope: !60, file: !1, line: 145, type: !25)
!73 = !DILocalVariable(name: "hundredths_rem", scope: !60, file: !1, line: 146, type: !25)
!74 = !DILocalVariable(name: "ws", scope: !60, file: !1, line: 148, type: !25)
!75 = !DILocalVariable(name: "hs", scope: !60, file: !1, line: 149, type: !25)
!76 = !DILocalVariable(name: "ws", scope: !60, file: !1, line: 153, type: !25)
!77 = !DILocalVariable(name: "fs", scope: !60, file: !1, line: 154, type: !25)
!78 = !DILocalVariable(name: "whole", scope: !60, file: !1, line: 166, type: !25)
!79 = !DILocalVariable(name: "frac_us", scope: !60, file: !1, line: 167, type: !25)
!80 = !DILocalVariable(name: "ws", scope: !60, file: !1, line: 169, type: !25)
!81 = !DILocalVariable(name: "ws", scope: !60, file: !1, line: 172, type: !25)
!82 = !DILocalVariable(name: "tenths", scope: !60, file: !1, line: 173, type: !25)
!83 = !DILocalVariable(name: "tenths_rem", scope: !60, file: !1, line: 174, type: !25)
!84 = !DILocalVariable(name: "ts", scope: !60, file: !1, line: 176, type: !25)
!85 = !DILocalVariable(name: "fs", scope: !60, file: !1, line: 179, type: !25)
!86 = !DILocalVariable(name: "whole", scope: !60, file: !1, line: 190, type: !25)
!87 = !DILocalVariable(name: "frac", scope: !60, file: !1, line: 191, type: !25)
!88 = !DILocalVariable(name: "ws", scope: !60, file: !1, line: 193, type: !25)
!89 = !DILocalVariable(name: "ws", scope: !60, file: !1, line: 196, type: !25)
!90 = !DILocalVariable(name: "fs", scope: !60, file: !1, line: 197, type: !25)
!91 = !DILocalVariable(name: "ns_str", scope: !60, file: !1, line: 207, type: !25)
!92 = !DILocation(line: 117, column: 9, scope: !60)
!93 = !DILocation(line: 119, column: 5, scope: !60)
!94 = !DILocation(line: 119, scope: !60)
!95 = !DILocation(line: 121, column: 16, scope: !60)
!96 = !DILocation(line: 123, column: 5, scope: !60)
!97 = !DILocation(line: 123, scope: !60)
!98 = !DILocation(line: 125, column: 16, scope: !60)
!99 = !DILocation(line: 129, column: 9, scope: !60)
!100 = !DILocation(line: 129, scope: !60)
!101 = !DILocation(line: 130, column: 9, scope: !60)
!102 = !DILocation(line: 130, scope: !60)
!103 = !DILocation(line: 131, column: 9, scope: !60)
!104 = !DILocation(line: 131, scope: !60)
!105 = !DILocation(line: 162, column: 9, scope: !60)
!106 = !DILocation(line: 133, column: 13, scope: !60)
!107 = !DILocation(line: 133, scope: !60)
!108 = !DILocation(line: 134, column: 13, scope: !60)
!109 = !DILocation(line: 137, column: 9, scope: !60)
!110 = !DILocation(line: 137, scope: !60)
!111 = !DILocation(line: 138, column: 9, scope: !60)
!112 = !DILocation(line: 138, scope: !60)
!113 = !DILocation(line: 140, column: 13, scope: !60)
!114 = !DILocation(line: 140, scope: !60)
!115 = !DILocation(line: 141, column: 13, scope: !60)
!116 = !DILocation(line: 141, scope: !60)
!117 = !DILocation(line: 142, column: 13, scope: !60)
!118 = !DILocation(line: 145, column: 9, scope: !60)
!119 = !DILocation(line: 145, scope: !60)
!120 = !DILocation(line: 146, column: 9, scope: !60)
!121 = !DILocation(line: 146, scope: !60)
!122 = !DILocation(line: 148, column: 13, scope: !60)
!123 = !DILocation(line: 148, scope: !60)
!124 = !DILocation(line: 149, column: 13, scope: !60)
!125 = !DILocation(line: 149, scope: !60)
!126 = !DILocation(line: 150, column: 13, scope: !60)
!127 = !DILocation(line: 153, column: 9, scope: !60)
!128 = !DILocation(line: 153, scope: !60)
!129 = !DILocation(line: 154, column: 9, scope: !60)
!130 = !DILocation(line: 154, scope: !60)
!131 = !DILocation(line: 157, column: 13, scope: !60)
!132 = !DILocation(line: 160, column: 13, scope: !60)
!133 = !DILocation(line: 166, column: 9, scope: !60)
!134 = !DILocation(line: 166, scope: !60)
!135 = !DILocation(line: 167, column: 9, scope: !60)
!136 = !DILocation(line: 167, scope: !60)
!137 = !DILocation(line: 186, column: 9, scope: !60)
!138 = !DILocation(line: 169, column: 13, scope: !60)
!139 = !DILocation(line: 169, scope: !60)
!140 = !DILocation(line: 170, column: 13, scope: !60)
!141 = !DILocation(line: 172, column: 9, scope: !60)
!142 = !DILocation(line: 172, scope: !60)
!143 = !DILocation(line: 173, column: 9, scope: !60)
!144 = !DILocation(line: 173, scope: !60)
!145 = !DILocation(line: 174, column: 9, scope: !60)
!146 = !DILocation(line: 174, scope: !60)
!147 = !DILocation(line: 176, column: 13, scope: !60)
!148 = !DILocation(line: 176, scope: !60)
!149 = !DILocation(line: 177, column: 13, scope: !60)
!150 = !DILocation(line: 179, column: 9, scope: !60)
!151 = !DILocation(line: 179, scope: !60)
!152 = !DILocation(line: 181, column: 13, scope: !60)
!153 = !DILocation(line: 184, column: 13, scope: !60)
!154 = !DILocation(line: 190, column: 9, scope: !60)
!155 = !DILocation(line: 190, scope: !60)
!156 = !DILocation(line: 191, column: 9, scope: !60)
!157 = !DILocation(line: 191, scope: !60)
!158 = !DILocation(line: 204, column: 9, scope: !60)
!159 = !DILocation(line: 207, column: 5, scope: !60)
!160 = !DILocation(line: 207, scope: !60)
!161 = !DILocation(line: 208, column: 5, scope: !60)
!162 = !DILocation(line: 193, column: 13, scope: !60)
!163 = !DILocation(line: 193, scope: !60)
!164 = !DILocation(line: 194, column: 13, scope: !60)
!165 = !DILocation(line: 196, column: 9, scope: !60)
!166 = !DILocation(line: 196, scope: !60)
!167 = !DILocation(line: 197, column: 9, scope: !60)
!168 = !DILocation(line: 197, scope: !60)
!169 = !DILocation(line: 199, column: 13, scope: !60)
!170 = !DILocation(line: 202, column: 13, scope: !60)
!171 = distinct !DISubprogram(name: "time_is_leap_year", linkageName: "time_is_leap_year", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!172 = !DILocation(line: 217, column: 9, scope: !171)
!173 = !DILocation(line: 220, column: 9, scope: !171)
!174 = !DILocation(line: 223, column: 9, scope: !171)
!175 = !DILocation(line: 225, column: 5, scope: !171)
!176 = distinct !DISubprogram(name: "time_days_in_month", linkageName: "time_days_in_month", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!177 = !DILocation(line: 229, column: 21, scope: !176)
!178 = !DILocation(line: 234, column: 9, scope: !176)
!179 = !DILocation(line: 232, column: 13, scope: !176)
!180 = !DILocation(line: 236, column: 21, scope: !176)
!181 = !DILocation(line: 237, column: 21, scope: !176)
!182 = !DILocation(line: 238, column: 21, scope: !176)
!183 = !DILocation(line: 239, column: 21, scope: !176)
!184 = !DILocation(line: 240, column: 21, scope: !176)
!185 = !DILocation(line: 241, column: 21, scope: !176)
!186 = !DILocation(line: 242, column: 21, scope: !176)
!187 = !DILocation(line: 243, column: 22, scope: !176)
!188 = !DILocation(line: 244, column: 22, scope: !176)
!189 = !DILocation(line: 245, column: 22, scope: !176)
!190 = !DILocation(line: 246, column: 5, scope: !176)
!191 = distinct !DISubprogram(name: "time_format_timestamp", linkageName: "time_format_timestamp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !192)
!192 = !{!193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222}
!193 = !DILocalVariable(name: "secs_per_day", scope: !191, file: !1, line: 259, type: !25)
!194 = !DILocalVariable(name: "secs_per_hour", scope: !191, file: !1, line: 260, type: !25)
!195 = !DILocalVariable(name: "secs_per_min", scope: !191, file: !1, line: 261, type: !25)
!196 = !DILocalVariable(name: "remaining", scope: !191, file: !1, line: 263, type: !25)
!197 = !DILocalVariable(name: "total_days", scope: !191, file: !1, line: 264, type: !25)
!198 = !DILocalVariable(name: "hour", scope: !191, file: !1, line: 267, type: !25)
!199 = !DILocalVariable(name: "minute", scope: !191, file: !1, line: 269, type: !25)
!200 = !DILocalVariable(name: "second", scope: !191, file: !1, line: 270, type: !25)
!201 = !DILocalVariable(name: "year", scope: !191, file: !1, line: 273, type: !25)
!202 = !DILocalVariable(name: "days_left", scope: !191, file: !1, line: 274, type: !25)
!203 = !DILocalVariable(name: "days_in_year", scope: !191, file: !1, line: 276, type: !25)
!204 = !DILocalVariable(name: "done", scope: !191, file: !1, line: 284, type: !25)
!205 = !DILocalVariable(name: "month", scope: !191, file: !1, line: 287, type: !25)
!206 = !DILocalVariable(name: "day_rem", scope: !191, file: !1, line: 288, type: !25)
!207 = !DILocalVariable(name: "dim", scope: !191, file: !1, line: 290, type: !25)
!208 = !DILocalVariable(name: "day", scope: !191, file: !1, line: 292, type: !25)
!209 = !DILocalVariable(name: "ys", scope: !191, file: !1, line: 293, type: !25)
!210 = !DILocalVariable(name: "ms", scope: !191, file: !1, line: 294, type: !25)
!211 = !DILocalVariable(name: "ds", scope: !191, file: !1, line: 295, type: !25)
!212 = !DILocalVariable(name: "hs", scope: !191, file: !1, line: 296, type: !25)
!213 = !DILocalVariable(name: "mins", scope: !191, file: !1, line: 297, type: !25)
!214 = !DILocalVariable(name: "ss", scope: !191, file: !1, line: 298, type: !25)
!215 = !DILocalVariable(name: "ys", scope: !191, file: !1, line: 305, type: !25)
!216 = !DILocalVariable(name: "hs", scope: !191, file: !1, line: 306, type: !25)
!217 = !DILocalVariable(name: "mins", scope: !191, file: !1, line: 307, type: !25)
!218 = !DILocalVariable(name: "ss", scope: !191, file: !1, line: 308, type: !25)
!219 = !DILocalVariable(name: "ys", scope: !191, file: !1, line: 317, type: !25)
!220 = !DILocalVariable(name: "hs", scope: !191, file: !1, line: 318, type: !25)
!221 = !DILocalVariable(name: "mins", scope: !191, file: !1, line: 319, type: !25)
!222 = !DILocalVariable(name: "ss", scope: !191, file: !1, line: 320, type: !25)
!223 = !DILocation(line: 257, column: 9, scope: !191)
!224 = !DILocation(line: 259, column: 5, scope: !191)
!225 = !DILocation(line: 259, scope: !191)
!226 = !DILocation(line: 260, column: 5, scope: !191)
!227 = !DILocation(line: 260, scope: !191)
!228 = !DILocation(line: 261, column: 5, scope: !191)
!229 = !DILocation(line: 261, scope: !191)
!230 = !DILocation(line: 263, column: 5, scope: !191)
!231 = !DILocation(line: 263, scope: !191)
!232 = !DILocation(line: 264, column: 5, scope: !191)
!233 = !DILocation(line: 264, scope: !191)
!234 = !DILocation(line: 265, column: 15, scope: !191)
!235 = !DILocation(line: 267, column: 5, scope: !191)
!236 = !DILocation(line: 267, scope: !191)
!237 = !DILocation(line: 268, column: 15, scope: !191)
!238 = !DILocation(line: 269, column: 5, scope: !191)
!239 = !DILocation(line: 269, scope: !191)
!240 = !DILocation(line: 270, column: 5, scope: !191)
!241 = !DILocation(line: 270, scope: !191)
!242 = !DILocation(line: 273, column: 5, scope: !191)
!243 = !DILocation(line: 273, scope: !191)
!244 = !DILocation(line: 274, column: 5, scope: !191)
!245 = !DILocation(line: 274, scope: !191)
!246 = !DILocation(line: 275, column: 5, scope: !191)
!247 = !DILocation(line: 276, column: 9, scope: !191)
!248 = !DILocation(line: 276, scope: !191)
!249 = !DILocation(line: 317, column: 5, scope: !191)
!250 = !DILocation(line: 317, scope: !191)
!251 = !DILocation(line: 318, column: 5, scope: !191)
!252 = !DILocation(line: 318, scope: !191)
!253 = !DILocation(line: 319, column: 5, scope: !191)
!254 = !DILocation(line: 319, scope: !191)
!255 = !DILocation(line: 320, column: 5, scope: !191)
!256 = !DILocation(line: 320, scope: !191)
!257 = !DILocation(line: 321, column: 5, scope: !191)
!258 = !DILocation(line: 278, column: 26, scope: !191)
!259 = !DILocation(line: 284, column: 13, scope: !191)
!260 = !DILocation(line: 284, scope: !191)
!261 = !DILocation(line: 309, column: 17, scope: !191)
!262 = !DILocation(line: 312, column: 19, scope: !191)
!263 = !DILocation(line: 313, column: 14, scope: !191)
!264 = !DILocation(line: 287, column: 17, scope: !191)
!265 = !DILocation(line: 287, scope: !191)
!266 = !DILocation(line: 288, column: 17, scope: !191)
!267 = !DILocation(line: 288, scope: !191)
!268 = !DILocation(line: 289, column: 17, scope: !191)
!269 = !DILocation(line: 290, column: 21, scope: !191)
!270 = !DILocation(line: 290, scope: !191)
!271 = !DILocation(line: 305, column: 17, scope: !191)
!272 = !DILocation(line: 305, scope: !191)
!273 = !DILocation(line: 306, column: 17, scope: !191)
!274 = !DILocation(line: 306, scope: !191)
!275 = !DILocation(line: 307, column: 17, scope: !191)
!276 = !DILocation(line: 307, scope: !191)
!277 = !DILocation(line: 308, column: 17, scope: !191)
!278 = !DILocation(line: 308, scope: !191)
!279 = !DILocation(line: 292, column: 25, scope: !191)
!280 = !DILocation(line: 292, scope: !191)
!281 = !DILocation(line: 293, column: 25, scope: !191)
!282 = !DILocation(line: 293, scope: !191)
!283 = !DILocation(line: 294, column: 25, scope: !191)
!284 = !DILocation(line: 294, scope: !191)
!285 = !DILocation(line: 295, column: 25, scope: !191)
!286 = !DILocation(line: 295, scope: !191)
!287 = !DILocation(line: 296, column: 25, scope: !191)
!288 = !DILocation(line: 296, scope: !191)
!289 = !DILocation(line: 297, column: 25, scope: !191)
!290 = !DILocation(line: 297, scope: !191)
!291 = !DILocation(line: 298, column: 25, scope: !191)
!292 = !DILocation(line: 298, scope: !191)
!293 = !DILocation(line: 299, column: 25, scope: !191)
!294 = !DILocation(line: 301, column: 29, scope: !191)
!295 = !DILocation(line: 302, column: 27, scope: !191)
