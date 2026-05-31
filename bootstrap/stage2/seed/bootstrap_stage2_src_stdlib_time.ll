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

declare i64 @println(i64)

define i64 @Duration.__field_get_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %ns = load i64, ptr %f.ptr, align 8
  ret i64 %ns
}

define i64 @Duration.__field_set_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @time_duration_from_ns(i64 %0) !dbg !2 {
entry:
  %ns = alloca i64, align 8
  store i64 %0, ptr %ns, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %ns1 = load i64, ptr %ns, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %ns1, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @time_duration_from_us(i64 %0) !dbg !10 {
entry:
  %us = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %us, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !11
  %us1 = load i64, ptr %us, align 8, !dbg !11, !tbaa !6
  %mul = mul i64 %us1, 1000, !dbg !11
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %mul, ptr %field, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @time_duration_from_ms(i64 %0) !dbg !12 {
entry:
  %ms = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %ms, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !13
  %ms1 = load i64, ptr %ms, align 8, !dbg !13, !tbaa !6
  %mul = mul i64 %ms1, 1000000, !dbg !13
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 %mul, ptr %field, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

define i64 @time_duration_from_secs(i64 %0) !dbg !14 {
entry:
  %s = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %s, align 8, !dbg !13
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !15
  %s1 = load i64, ptr %s, align 8, !dbg !15, !tbaa !6
  %mul = mul i64 %s1, 1000000000, !dbg !15
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 %mul, ptr %field, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

define i64 @time_duration_to_ns(i64 %0) !dbg !16 {
entry:
  %d = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %d, align 8, !dbg !15
  %d1 = load i64, ptr %d, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %ns = load i64, ptr %field, align 8, !dbg !17
  ret i64 %ns, !dbg !17
}

define i64 @time_duration_to_ms(i64 %0) !dbg !18 {
entry:
  %d = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %d, align 8, !dbg !17
  %d1 = load i64, ptr %d, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %ns = load i64, ptr %field, align 8, !dbg !19
  %div = sdiv i64 %ns, 1000000, !dbg !19
  ret i64 %div, !dbg !19
}

define i64 @time_duration_to_secs(i64 %0) !dbg !20 {
entry:
  %d = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %d, align 8, !dbg !19
  %d1 = load i64, ptr %d, align 8, !dbg !21, !tbaa !6
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %ns = load i64, ptr %field, align 8, !dbg !21
  %div = sdiv i64 %ns, 1000000000, !dbg !21
  ret i64 %div, !dbg !21
}

define i64 @time_duration_add(i64 %0, i64 %1) !dbg !22 {
entry:
  %a = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %a, align 8, !dbg !21
  %b = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %b, align 8, !dbg !21
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !23
  %a1 = load i64, ptr %a, align 8, !dbg !23, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !23
  %ns = load i64, ptr %field, align 8, !dbg !23
  %b2 = load i64, ptr %b, align 8, !dbg !23, !tbaa !6
  %s.ptr3 = inttoptr i64 %b2 to ptr, !dbg !23
  %field4 = getelementptr inbounds nuw { i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !23
  %ns5 = load i64, ptr %field4, align 8, !dbg !23
  %add = add i64 %ns, %ns5, !dbg !23
  %field6 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %add, ptr %field6, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  ret i64 %struct.i64, !dbg !23
}

define i64 @time_duration_is_zero(i64 %0) !dbg !24 {
entry:
  %d = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %d, align 8, !dbg !23
  %d1 = load i64, ptr %d, align 8, !dbg !25, !tbaa !6
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %ns = load i64, ptr %field, align 8, !dbg !25
  %eq = icmp eq i64 %ns, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  ret i64 %eq.i64, !dbg !25
}

define internal i64 @time_i64_to_string(i64 %0) !dbg !26 {
entry:
  %val = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %val, align 8, !dbg !25
  %val1 = load i64, ptr %val, align 8, !dbg !25, !tbaa !6
  %eq = icmp eq i64 %val1, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !36
  %val2 = load i64, ptr %val, align 8, !dbg !36, !tbaa !6
  store i64 %val2, ptr %n, align 8, !dbg !36, !tbaa !6
    #dbg_declare(ptr %n, !28, !DIExpression(), !37)
  %negative = alloca i64, align 8, !dbg !38
  store i64 0, ptr %negative, align 8, !dbg !38, !tbaa !6
    #dbg_declare(ptr %negative, !30, !DIExpression(), !39)
  %n3 = load i64, ptr %n, align 8, !dbg !38, !tbaa !6
  %lt = icmp slt i64 %n3, 0, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond4, label %then5, label %else6, !dbg !38

then5:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !40, !tbaa !6
  %n8 = load i64, ptr %n, align 8, !dbg !41, !tbaa !6
  %sub = sub i64 0, %n8, !dbg !41
  store i64 %sub, ptr %n, align 8, !dbg !41, !tbaa !6
  br label %merge7, !dbg !41

else6:                                            ; preds = %merge
  br label %merge7, !dbg !41

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !41
  %result = alloca i64, align 8, !dbg !42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !42, !tbaa !6
    #dbg_declare(ptr %result, !31, !DIExpression(), !43)
  br label %while.cond, !dbg !44

while.cond:                                       ; preds = %while.body, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !44, !tbaa !6
  %gt = icmp sgt i64 %n9, 0, !dbg !44
  %gt.i64 = zext i1 %gt to i64, !dbg !44
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !44
  br i1 %cond10, label %while.body, label %while.end, !dbg !44

while.body:                                       ; preds = %while.cond
  %n11 = load i64, ptr %n, align 8, !dbg !45, !tbaa !6
  %rem = srem i64 %n11, 10, !dbg !45
  %digit = alloca i64, align 8, !dbg !45
  store i64 %rem, ptr %digit, align 8, !dbg !45
    #dbg_declare(ptr %digit, !32, !DIExpression(), !46)
  %ch = alloca i64, align 8, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %ch, align 8, !dbg !47
    #dbg_declare(ptr %ch, !33, !DIExpression(), !48)
  %add = add i64 %rem, 1, !dbg !49
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !49
  %d_str = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %d_str, align 8, !dbg !49
    #dbg_declare(ptr %d_str, !34, !DIExpression(), !50)
  %result12 = load i64, ptr %result, align 8, !dbg !51, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %result12), !dbg !51
  store i64 %concat, ptr %result, align 8, !dbg !51, !tbaa !6
  %n13 = load i64, ptr %n, align 8, !dbg !52, !tbaa !6
  %div = sdiv i64 %n13, 10, !dbg !52
  store i64 %div, ptr %n, align 8, !dbg !52, !tbaa !6
  br label %while.cond, !dbg !52

while.end:                                        ; preds = %while.cond
  %negative14 = load i64, ptr %negative, align 8, !dbg !52, !tbaa !6
  %cond15 = trunc i64 %negative14 to i1, !dbg !52
  br i1 %cond15, label %then16, label %else17, !dbg !52

then16:                                           ; preds = %while.end
  %result19 = load i64, ptr %result, align 8, !dbg !53, !tbaa !6
  %concat20 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %result19), !dbg !53
  store i64 %concat20, ptr %result, align 8, !dbg !53, !tbaa !6
  br label %merge18, !dbg !53

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !53

merge18:                                          ; preds = %else17, %then16
  %ifval21 = phi i64 [ %concat20, %then16 ], [ 0, %else17 ], !dbg !53
  %result22 = load i64, ptr %result, align 8, !dbg !54, !tbaa !6
  ret i64 %result22, !dbg !54
}

declare i64 @slice(i64, i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @time_pad2(i64 %0) !dbg !55 {
entry:
  %val = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %val, align 8, !dbg !54
  %val1 = load i64, ptr %val, align 8, !dbg !54, !tbaa !6
  %lt = icmp slt i64 %val1, 0, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !56, !tbaa !6
  %lt3 = icmp slt i64 %val2, 10, !dbg !56
  %lt.i644 = zext i1 %lt3 to i64, !dbg !56
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !56
  br i1 %cond5, label %then6, label %else7, !dbg !56

then6:                                            ; preds = %merge
  %val9 = load i64, ptr %val, align 8, !dbg !57, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %val9), !dbg !57
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr), !dbg !57
  ret i64 %concat, !dbg !57

else7:                                            ; preds = %merge
  br label %merge8, !dbg !57

merge8:                                           ; preds = %else7
  %val10 = load i64, ptr %val, align 8, !dbg !58, !tbaa !6
  %call = call i64 @time_i64_to_string(i64 %val10), !dbg !58
  ret i64 %call, !dbg !58
}

declare i64 @__vela_i64_to_string(i64)

define internal i64 @time_pad4(i64 %0) !dbg !59 {
entry:
  %val = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %val, align 8, !dbg !58
  %val1 = load i64, ptr %val, align 8, !dbg !58, !tbaa !6
  %lt = icmp slt i64 %val1, 10, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !60, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %val2), !dbg !60
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr), !dbg !60
  ret i64 %concat, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %val3 = load i64, ptr %val, align 8, !dbg !60, !tbaa !6
  %lt4 = icmp slt i64 %val3, 100, !dbg !60
  %lt.i645 = zext i1 %lt4 to i64, !dbg !60
  %cond6 = trunc i64 %lt.i645 to i1, !dbg !60
  br i1 %cond6, label %then7, label %else8, !dbg !60

then7:                                            ; preds = %merge
  %val10 = load i64, ptr %val, align 8, !dbg !61, !tbaa !6
  %istr11 = call i64 @__vela_i64_to_string(i64 %val10), !dbg !61
  %concat12 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %istr11), !dbg !61
  ret i64 %concat12, !dbg !61

else8:                                            ; preds = %merge
  br label %merge9, !dbg !61

merge9:                                           ; preds = %else8
  %val13 = load i64, ptr %val, align 8, !dbg !61, !tbaa !6
  %lt14 = icmp slt i64 %val13, 1000, !dbg !61
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !61
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !61
  br i1 %cond16, label %then17, label %else18, !dbg !61

then17:                                           ; preds = %merge9
  %val20 = load i64, ptr %val, align 8, !dbg !62, !tbaa !6
  %istr21 = call i64 @__vela_i64_to_string(i64 %val20), !dbg !62
  %concat22 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %istr21), !dbg !62
  ret i64 %concat22, !dbg !62

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !62

merge19:                                          ; preds = %else18
  %val23 = load i64, ptr %val, align 8, !dbg !63, !tbaa !6
  %call = call i64 @time_i64_to_string(i64 %val23), !dbg !63
  ret i64 %call, !dbg !63
}

define i64 @time_duration_format(i64 %0) !dbg !64 {
entry:
  %d = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %d, align 8, !dbg !63
  %d1 = load i64, ptr %d, align 8, !dbg !63, !tbaa !6
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %ns = load i64, ptr %field, align 8, !dbg !63
  %eq = icmp eq i64 %ns, 0, !dbg !63
  %eq.i64 = zext i1 %eq to i64, !dbg !63
  %cond = trunc i64 %eq.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %ns_val = alloca i64, align 8, !dbg !97
  %d2 = load i64, ptr %d, align 8, !dbg !97, !tbaa !6
  %s.ptr3 = inttoptr i64 %d2 to ptr, !dbg !97
  %field4 = getelementptr inbounds nuw { i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !97
  %ns5 = load i64, ptr %field4, align 8, !dbg !97
  store i64 %ns5, ptr %ns_val, align 8, !dbg !97, !tbaa !6
    #dbg_declare(ptr %ns_val, !66, !DIExpression(), !98)
  %ns_val6 = load i64, ptr %ns_val, align 8, !dbg !97, !tbaa !6
  %lt = icmp slt i64 %ns_val6, 0, !dbg !97
  %lt.i64 = zext i1 %lt to i64, !dbg !97
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !97
  br i1 %cond7, label %then8, label %else9, !dbg !97

then8:                                            ; preds = %merge
  %ns_val11 = load i64, ptr %ns_val, align 8, !dbg !99, !tbaa !6
  %sub = sub i64 0, %ns_val11, !dbg !99
  store i64 %sub, ptr %ns_val, align 8, !dbg !99, !tbaa !6
  br label %merge10, !dbg !99

else9:                                            ; preds = %merge
  br label %merge10, !dbg !99

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %sub, %then8 ], [ 0, %else9 ], !dbg !99
  %prefix = alloca i64, align 8, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !100, !tbaa !6
    #dbg_declare(ptr %prefix, !67, !DIExpression(), !101)
  %d12 = load i64, ptr %d, align 8, !dbg !100, !tbaa !6
  %s.ptr13 = inttoptr i64 %d12 to ptr, !dbg !100
  %field14 = getelementptr inbounds nuw { i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !100
  %ns15 = load i64, ptr %field14, align 8, !dbg !100
  %lt16 = icmp slt i64 %ns15, 0, !dbg !100
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !100
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !100
  br i1 %cond18, label %then19, label %else20, !dbg !100

then19:                                           ; preds = %merge10
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !102, !tbaa !6
  br label %merge21, !dbg !102

else20:                                           ; preds = %merge10
  br label %merge21, !dbg !102

merge21:                                          ; preds = %else20, %then19
  %ifval22 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), %then19 ], [ 0, %else20 ], !dbg !102
  %ns_val23 = load i64, ptr %ns_val, align 8, !dbg !102, !tbaa !6
  %ge = icmp sge i64 %ns_val23, 1000000000, !dbg !102
  %ge.i64 = zext i1 %ge to i64, !dbg !102
  %cond24 = trunc i64 %ge.i64 to i1, !dbg !102
  br i1 %cond24, label %then25, label %else26, !dbg !102

then25:                                           ; preds = %merge21
  %ns_val28 = load i64, ptr %ns_val, align 8, !dbg !103, !tbaa !6
  %div = sdiv i64 %ns_val28, 1000000000, !dbg !103
  %whole = alloca i64, align 8, !dbg !103
  store i64 %div, ptr %whole, align 8, !dbg !103
    #dbg_declare(ptr %whole, !68, !DIExpression(), !104)
  %ns_val29 = load i64, ptr %ns_val, align 8, !dbg !105, !tbaa !6
  %rem = srem i64 %ns_val29, 1000000000, !dbg !105
  %frac_ns = alloca i64, align 8, !dbg !105
  store i64 %rem, ptr %frac_ns, align 8, !dbg !105
    #dbg_declare(ptr %frac_ns, !69, !DIExpression(), !106)
  %div30 = sdiv i64 %rem, 1000000, !dbg !107
  %frac_ms = alloca i64, align 8, !dbg !107
  store i64 %div30, ptr %frac_ms, align 8, !dbg !107
    #dbg_declare(ptr %frac_ms, !70, !DIExpression(), !108)
  %eq31 = icmp eq i64 %div30, 0, !dbg !107
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !107
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !107
  br i1 %cond33, label %then34, label %else35, !dbg !107

else26:                                           ; preds = %merge21
  br label %merge27, !dbg !109

merge27:                                          ; preds = %else26
  %ns_val101 = load i64, ptr %ns_val, align 8, !dbg !109, !tbaa !6
  %ge102 = icmp sge i64 %ns_val101, 1000000, !dbg !109
  %ge.i64103 = zext i1 %ge102 to i64, !dbg !109
  %cond104 = trunc i64 %ge.i64103 to i1, !dbg !109
  br i1 %cond104, label %then105, label %else106, !dbg !109

then34:                                           ; preds = %then25
  %call = call i64 @time_i64_to_string(i64 %div), !dbg !110
  %ws = alloca i64, align 8, !dbg !110
  store i64 %call, ptr %ws, align 8, !dbg !110
    #dbg_declare(ptr %ws, !71, !DIExpression(), !111)
  %prefix37 = load i64, ptr %prefix, align 8, !dbg !112, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %prefix37, i64 %call), !dbg !112
  %concat38 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !112
  ret i64 %concat38, !dbg !112

else35:                                           ; preds = %then25
  br label %merge36, !dbg !112

merge36:                                          ; preds = %else35
  %div39 = sdiv i64 %div30, 100, !dbg !113
  %tenths = alloca i64, align 8, !dbg !113
  store i64 %div39, ptr %tenths, align 8, !dbg !113
    #dbg_declare(ptr %tenths, !72, !DIExpression(), !114)
  %rem40 = srem i64 %div30, 100, !dbg !115
  %tenths_rem = alloca i64, align 8, !dbg !115
  store i64 %rem40, ptr %tenths_rem, align 8, !dbg !115
    #dbg_declare(ptr %tenths_rem, !73, !DIExpression(), !116)
  %eq41 = icmp eq i64 %rem40, 0, !dbg !115
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !115
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !115
  br i1 %cond43, label %then44, label %else45, !dbg !115

then44:                                           ; preds = %merge36
  %call47 = call i64 @time_i64_to_string(i64 %div), !dbg !117
  %ws48 = alloca i64, align 8, !dbg !117
  store i64 %call47, ptr %ws48, align 8, !dbg !117
    #dbg_declare(ptr %ws48, !74, !DIExpression(), !118)
  %call49 = call i64 @time_i64_to_string(i64 %div39), !dbg !119
  %ts = alloca i64, align 8, !dbg !119
  store i64 %call49, ptr %ts, align 8, !dbg !119
    #dbg_declare(ptr %ts, !75, !DIExpression(), !120)
  %prefix50 = load i64, ptr %prefix, align 8, !dbg !121, !tbaa !6
  %concat51 = call i64 @__vela_string_concat(i64 %prefix50, i64 %call47), !dbg !121
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !121
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 %call49), !dbg !121
  %concat54 = call i64 @__vela_string_concat(i64 %concat53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !121
  ret i64 %concat54, !dbg !121

else45:                                           ; preds = %merge36
  br label %merge46, !dbg !121

merge46:                                          ; preds = %else45
  %div55 = sdiv i64 %div30, 10, !dbg !122
  %hundredths = alloca i64, align 8, !dbg !122
  store i64 %div55, ptr %hundredths, align 8, !dbg !122
    #dbg_declare(ptr %hundredths, !76, !DIExpression(), !123)
  %rem56 = srem i64 %div30, 10, !dbg !124
  %hundredths_rem = alloca i64, align 8, !dbg !124
  store i64 %rem56, ptr %hundredths_rem, align 8, !dbg !124
    #dbg_declare(ptr %hundredths_rem, !77, !DIExpression(), !125)
  %eq57 = icmp eq i64 %rem56, 0, !dbg !124
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !124
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !124
  br i1 %cond59, label %then60, label %else61, !dbg !124

then60:                                           ; preds = %merge46
  %call63 = call i64 @time_i64_to_string(i64 %div), !dbg !126
  %ws64 = alloca i64, align 8, !dbg !126
  store i64 %call63, ptr %ws64, align 8, !dbg !126
    #dbg_declare(ptr %ws64, !78, !DIExpression(), !127)
  %call65 = call i64 @time_pad2(i64 %div55), !dbg !128
  %hs = alloca i64, align 8, !dbg !128
  store i64 %call65, ptr %hs, align 8, !dbg !128
    #dbg_declare(ptr %hs, !79, !DIExpression(), !129)
  %prefix66 = load i64, ptr %prefix, align 8, !dbg !130, !tbaa !6
  %concat67 = call i64 @__vela_string_concat(i64 %prefix66, i64 %call63), !dbg !130
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !130
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 %call65), !dbg !130
  %concat70 = call i64 @__vela_string_concat(i64 %concat69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !130
  ret i64 %concat70, !dbg !130

else61:                                           ; preds = %merge46
  br label %merge62, !dbg !130

merge62:                                          ; preds = %else61
  %call71 = call i64 @time_i64_to_string(i64 %div), !dbg !131
  %ws72 = alloca i64, align 8, !dbg !131
  store i64 %call71, ptr %ws72, align 8, !dbg !131
    #dbg_declare(ptr %ws72, !80, !DIExpression(), !132)
  %call73 = call i64 @time_i64_to_string(i64 %div30), !dbg !133
  %fs = alloca i64, align 8, !dbg !133
  store i64 %call73, ptr %fs, align 8, !dbg !133
    #dbg_declare(ptr %fs, !81, !DIExpression(), !134)
  %lt74 = icmp slt i64 %div30, 10, !dbg !133
  %lt.i6475 = zext i1 %lt74 to i64, !dbg !133
  %cond76 = trunc i64 %lt.i6475 to i1, !dbg !133
  br i1 %cond76, label %then77, label %else78, !dbg !133

then77:                                           ; preds = %merge62
  %prefix80 = load i64, ptr %prefix, align 8, !dbg !135, !tbaa !6
  %concat81 = call i64 @__vela_string_concat(i64 %prefix80, i64 %call71), !dbg !135
  %concat82 = call i64 @__vela_string_concat(i64 %concat81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !135
  %concat83 = call i64 @__vela_string_concat(i64 %concat82, i64 %call73), !dbg !135
  %concat84 = call i64 @__vela_string_concat(i64 %concat83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !135
  ret i64 %concat84, !dbg !135

else78:                                           ; preds = %merge62
  br label %merge79, !dbg !135

merge79:                                          ; preds = %else78
  %lt85 = icmp slt i64 %div30, 100, !dbg !135
  %lt.i6486 = zext i1 %lt85 to i64, !dbg !135
  %cond87 = trunc i64 %lt.i6486 to i1, !dbg !135
  br i1 %cond87, label %then88, label %else89, !dbg !135

then88:                                           ; preds = %merge79
  %prefix91 = load i64, ptr %prefix, align 8, !dbg !136, !tbaa !6
  %concat92 = call i64 @__vela_string_concat(i64 %prefix91, i64 %call71), !dbg !136
  %concat93 = call i64 @__vela_string_concat(i64 %concat92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !136
  %concat94 = call i64 @__vela_string_concat(i64 %concat93, i64 %call73), !dbg !136
  %concat95 = call i64 @__vela_string_concat(i64 %concat94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !136
  ret i64 %concat95, !dbg !136

else89:                                           ; preds = %merge79
  br label %merge90, !dbg !136

merge90:                                          ; preds = %else89
  %prefix96 = load i64, ptr %prefix, align 8, !dbg !109, !tbaa !6
  %concat97 = call i64 @__vela_string_concat(i64 %prefix96, i64 %call71), !dbg !109
  %concat98 = call i64 @__vela_string_concat(i64 %concat97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !109
  %concat99 = call i64 @__vela_string_concat(i64 %concat98, i64 %call73), !dbg !109
  %concat100 = call i64 @__vela_string_concat(i64 %concat99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !109
  ret i64 %concat100, !dbg !109

then105:                                          ; preds = %merge27
  %ns_val108 = load i64, ptr %ns_val, align 8, !dbg !137, !tbaa !6
  %div109 = sdiv i64 %ns_val108, 1000000, !dbg !137
  %whole110 = alloca i64, align 8, !dbg !137
  store i64 %div109, ptr %whole110, align 8, !dbg !137
    #dbg_declare(ptr %whole110, !82, !DIExpression(), !138)
  %ns_val111 = load i64, ptr %ns_val, align 8, !dbg !139, !tbaa !6
  %rem112 = srem i64 %ns_val111, 1000000, !dbg !139
  %div113 = sdiv i64 %rem112, 1000, !dbg !139
  %frac_us = alloca i64, align 8, !dbg !139
  store i64 %div113, ptr %frac_us, align 8, !dbg !139
    #dbg_declare(ptr %frac_us, !83, !DIExpression(), !140)
  %eq114 = icmp eq i64 %div113, 0, !dbg !139
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !139
  %cond116 = trunc i64 %eq.i64115 to i1, !dbg !139
  br i1 %cond116, label %then117, label %else118, !dbg !139

else106:                                          ; preds = %merge27
  br label %merge107, !dbg !141

merge107:                                         ; preds = %else106
  %ns_val173 = load i64, ptr %ns_val, align 8, !dbg !141, !tbaa !6
  %ge174 = icmp sge i64 %ns_val173, 1000, !dbg !141
  %ge.i64175 = zext i1 %ge174 to i64, !dbg !141
  %cond176 = trunc i64 %ge.i64175 to i1, !dbg !141
  br i1 %cond176, label %then177, label %else178, !dbg !141

then117:                                          ; preds = %then105
  %call120 = call i64 @time_i64_to_string(i64 %div109), !dbg !142
  %ws121 = alloca i64, align 8, !dbg !142
  store i64 %call120, ptr %ws121, align 8, !dbg !142
    #dbg_declare(ptr %ws121, !84, !DIExpression(), !143)
  %prefix122 = load i64, ptr %prefix, align 8, !dbg !144, !tbaa !6
  %concat123 = call i64 @__vela_string_concat(i64 %prefix122, i64 %call120), !dbg !144
  %concat124 = call i64 @__vela_string_concat(i64 %concat123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !144
  ret i64 %concat124, !dbg !144

else118:                                          ; preds = %then105
  br label %merge119, !dbg !144

merge119:                                         ; preds = %else118
  %call125 = call i64 @time_i64_to_string(i64 %div109), !dbg !145
  %ws126 = alloca i64, align 8, !dbg !145
  store i64 %call125, ptr %ws126, align 8, !dbg !145
    #dbg_declare(ptr %ws126, !85, !DIExpression(), !146)
  %div127 = sdiv i64 %div113, 100, !dbg !147
  %tenths128 = alloca i64, align 8, !dbg !147
  store i64 %div127, ptr %tenths128, align 8, !dbg !147
    #dbg_declare(ptr %tenths128, !86, !DIExpression(), !148)
  %rem129 = srem i64 %div113, 100, !dbg !149
  %tenths_rem130 = alloca i64, align 8, !dbg !149
  store i64 %rem129, ptr %tenths_rem130, align 8, !dbg !149
    #dbg_declare(ptr %tenths_rem130, !87, !DIExpression(), !150)
  %eq131 = icmp eq i64 %rem129, 0, !dbg !149
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !149
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !149
  br i1 %cond133, label %then134, label %else135, !dbg !149

then134:                                          ; preds = %merge119
  %call137 = call i64 @time_i64_to_string(i64 %div127), !dbg !151
  %ts138 = alloca i64, align 8, !dbg !151
  store i64 %call137, ptr %ts138, align 8, !dbg !151
    #dbg_declare(ptr %ts138, !88, !DIExpression(), !152)
  %prefix139 = load i64, ptr %prefix, align 8, !dbg !153, !tbaa !6
  %concat140 = call i64 @__vela_string_concat(i64 %prefix139, i64 %call125), !dbg !153
  %concat141 = call i64 @__vela_string_concat(i64 %concat140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !153
  %concat142 = call i64 @__vela_string_concat(i64 %concat141, i64 %call137), !dbg !153
  %concat143 = call i64 @__vela_string_concat(i64 %concat142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !153
  ret i64 %concat143, !dbg !153

else135:                                          ; preds = %merge119
  br label %merge136, !dbg !153

merge136:                                         ; preds = %else135
  %call144 = call i64 @time_i64_to_string(i64 %div113), !dbg !154
  %fs145 = alloca i64, align 8, !dbg !154
  store i64 %call144, ptr %fs145, align 8, !dbg !154
    #dbg_declare(ptr %fs145, !89, !DIExpression(), !155)
  %lt146 = icmp slt i64 %div113, 10, !dbg !154
  %lt.i64147 = zext i1 %lt146 to i64, !dbg !154
  %cond148 = trunc i64 %lt.i64147 to i1, !dbg !154
  br i1 %cond148, label %then149, label %else150, !dbg !154

then149:                                          ; preds = %merge136
  %prefix152 = load i64, ptr %prefix, align 8, !dbg !156, !tbaa !6
  %concat153 = call i64 @__vela_string_concat(i64 %prefix152, i64 %call125), !dbg !156
  %concat154 = call i64 @__vela_string_concat(i64 %concat153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !156
  %concat155 = call i64 @__vela_string_concat(i64 %concat154, i64 %call144), !dbg !156
  %concat156 = call i64 @__vela_string_concat(i64 %concat155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !156
  ret i64 %concat156, !dbg !156

else150:                                          ; preds = %merge136
  br label %merge151, !dbg !156

merge151:                                         ; preds = %else150
  %lt157 = icmp slt i64 %div113, 100, !dbg !156
  %lt.i64158 = zext i1 %lt157 to i64, !dbg !156
  %cond159 = trunc i64 %lt.i64158 to i1, !dbg !156
  br i1 %cond159, label %then160, label %else161, !dbg !156

then160:                                          ; preds = %merge151
  %prefix163 = load i64, ptr %prefix, align 8, !dbg !157, !tbaa !6
  %concat164 = call i64 @__vela_string_concat(i64 %prefix163, i64 %call125), !dbg !157
  %concat165 = call i64 @__vela_string_concat(i64 %concat164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !157
  %concat166 = call i64 @__vela_string_concat(i64 %concat165, i64 %call144), !dbg !157
  %concat167 = call i64 @__vela_string_concat(i64 %concat166, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !157
  ret i64 %concat167, !dbg !157

else161:                                          ; preds = %merge151
  br label %merge162, !dbg !157

merge162:                                         ; preds = %else161
  %prefix168 = load i64, ptr %prefix, align 8, !dbg !141, !tbaa !6
  %concat169 = call i64 @__vela_string_concat(i64 %prefix168, i64 %call125), !dbg !141
  %concat170 = call i64 @__vela_string_concat(i64 %concat169, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !141
  %concat171 = call i64 @__vela_string_concat(i64 %concat170, i64 %call144), !dbg !141
  %concat172 = call i64 @__vela_string_concat(i64 %concat171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !141
  ret i64 %concat172, !dbg !141

then177:                                          ; preds = %merge107
  %ns_val180 = load i64, ptr %ns_val, align 8, !dbg !158, !tbaa !6
  %div181 = sdiv i64 %ns_val180, 1000, !dbg !158
  %whole182 = alloca i64, align 8, !dbg !158
  store i64 %div181, ptr %whole182, align 8, !dbg !158
    #dbg_declare(ptr %whole182, !90, !DIExpression(), !159)
  %ns_val183 = load i64, ptr %ns_val, align 8, !dbg !160, !tbaa !6
  %rem184 = srem i64 %ns_val183, 1000, !dbg !160
  %frac = alloca i64, align 8, !dbg !160
  store i64 %rem184, ptr %frac, align 8, !dbg !160
    #dbg_declare(ptr %frac, !91, !DIExpression(), !161)
  %eq185 = icmp eq i64 %rem184, 0, !dbg !160
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !160
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !160
  br i1 %cond187, label %then188, label %else189, !dbg !160

else178:                                          ; preds = %merge107
  br label %merge179, !dbg !162

merge179:                                         ; preds = %else178
  %ns_val227 = load i64, ptr %ns_val, align 8, !dbg !163, !tbaa !6
  %call228 = call i64 @time_i64_to_string(i64 %ns_val227), !dbg !163
  %ns_str = alloca i64, align 8, !dbg !163
  store i64 %call228, ptr %ns_str, align 8, !dbg !163
    #dbg_declare(ptr %ns_str, !95, !DIExpression(), !164)
  %prefix229 = load i64, ptr %prefix, align 8, !dbg !165, !tbaa !6
  %concat230 = call i64 @__vela_string_concat(i64 %prefix229, i64 %call228), !dbg !165
  %concat231 = call i64 @__vela_string_concat(i64 %concat230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !165
  ret i64 %concat231, !dbg !165

then188:                                          ; preds = %then177
  %call191 = call i64 @time_i64_to_string(i64 %div181), !dbg !166
  %ws192 = alloca i64, align 8, !dbg !166
  store i64 %call191, ptr %ws192, align 8, !dbg !166
    #dbg_declare(ptr %ws192, !92, !DIExpression(), !167)
  %prefix193 = load i64, ptr %prefix, align 8, !dbg !168, !tbaa !6
  %concat194 = call i64 @__vela_string_concat(i64 %prefix193, i64 %call191), !dbg !168
  %concat195 = call i64 @__vela_string_concat(i64 %concat194, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !168
  ret i64 %concat195, !dbg !168

else189:                                          ; preds = %then177
  br label %merge190, !dbg !168

merge190:                                         ; preds = %else189
  %call196 = call i64 @time_i64_to_string(i64 %div181), !dbg !169
  %ws197 = alloca i64, align 8, !dbg !169
  store i64 %call196, ptr %ws197, align 8, !dbg !169
    #dbg_declare(ptr %ws197, !93, !DIExpression(), !170)
  %call198 = call i64 @time_i64_to_string(i64 %rem184), !dbg !171
  %fs199 = alloca i64, align 8, !dbg !171
  store i64 %call198, ptr %fs199, align 8, !dbg !171
    #dbg_declare(ptr %fs199, !94, !DIExpression(), !172)
  %lt200 = icmp slt i64 %rem184, 10, !dbg !171
  %lt.i64201 = zext i1 %lt200 to i64, !dbg !171
  %cond202 = trunc i64 %lt.i64201 to i1, !dbg !171
  br i1 %cond202, label %then203, label %else204, !dbg !171

then203:                                          ; preds = %merge190
  %prefix206 = load i64, ptr %prefix, align 8, !dbg !173, !tbaa !6
  %concat207 = call i64 @__vela_string_concat(i64 %prefix206, i64 %call196), !dbg !173
  %concat208 = call i64 @__vela_string_concat(i64 %concat207, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !173
  %concat209 = call i64 @__vela_string_concat(i64 %concat208, i64 %call198), !dbg !173
  %concat210 = call i64 @__vela_string_concat(i64 %concat209, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !173
  ret i64 %concat210, !dbg !173

else204:                                          ; preds = %merge190
  br label %merge205, !dbg !173

merge205:                                         ; preds = %else204
  %lt211 = icmp slt i64 %rem184, 100, !dbg !173
  %lt.i64212 = zext i1 %lt211 to i64, !dbg !173
  %cond213 = trunc i64 %lt.i64212 to i1, !dbg !173
  br i1 %cond213, label %then214, label %else215, !dbg !173

then214:                                          ; preds = %merge205
  %prefix217 = load i64, ptr %prefix, align 8, !dbg !174, !tbaa !6
  %concat218 = call i64 @__vela_string_concat(i64 %prefix217, i64 %call196), !dbg !174
  %concat219 = call i64 @__vela_string_concat(i64 %concat218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !174
  %concat220 = call i64 @__vela_string_concat(i64 %concat219, i64 %call198), !dbg !174
  %concat221 = call i64 @__vela_string_concat(i64 %concat220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !174
  ret i64 %concat221, !dbg !174

else215:                                          ; preds = %merge205
  br label %merge216, !dbg !174

merge216:                                         ; preds = %else215
  %prefix222 = load i64, ptr %prefix, align 8, !dbg !162, !tbaa !6
  %concat223 = call i64 @__vela_string_concat(i64 %prefix222, i64 %call196), !dbg !162
  %concat224 = call i64 @__vela_string_concat(i64 %concat223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !162
  %concat225 = call i64 @__vela_string_concat(i64 %concat224, i64 %call198), !dbg !162
  %concat226 = call i64 @__vela_string_concat(i64 %concat225, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !162
  ret i64 %concat226, !dbg !162
}

define i64 @time_is_leap_year(i64 %0) !dbg !175 {
entry:
  %year = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %year, align 8, !dbg !165
  %year1 = load i64, ptr %year, align 8, !dbg !165, !tbaa !6
  %rem = srem i64 %year1, 4, !dbg !165
  %ne = icmp ne i64 %rem, 0, !dbg !165
  %ne.i64 = zext i1 %ne to i64, !dbg !165
  %cond = trunc i64 %ne.i64 to i1, !dbg !165
  br i1 %cond, label %then, label %else, !dbg !165

then:                                             ; preds = %entry
  ret i64 0, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !176

merge:                                            ; preds = %else
  %year2 = load i64, ptr %year, align 8, !dbg !176, !tbaa !6
  %rem3 = srem i64 %year2, 100, !dbg !176
  %ne4 = icmp ne i64 %rem3, 0, !dbg !176
  %ne.i645 = zext i1 %ne4 to i64, !dbg !176
  %cond6 = trunc i64 %ne.i645 to i1, !dbg !176
  br i1 %cond6, label %then7, label %else8, !dbg !176

then7:                                            ; preds = %merge
  ret i64 1, !dbg !177

else8:                                            ; preds = %merge
  br label %merge9, !dbg !177

merge9:                                           ; preds = %else8
  %year10 = load i64, ptr %year, align 8, !dbg !177, !tbaa !6
  %rem11 = srem i64 %year10, 400, !dbg !177
  %eq = icmp eq i64 %rem11, 0, !dbg !177
  %eq.i64 = zext i1 %eq to i64, !dbg !177
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !177
  br i1 %cond12, label %then13, label %else14, !dbg !177

then13:                                           ; preds = %merge9
  ret i64 1, !dbg !178

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !178

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !179
}

define i64 @time_days_in_month(i64 %0, i64 %1) !dbg !180 {
entry:
  %month = alloca i64, align 8, !dbg !179
  store i64 %0, ptr %month, align 8, !dbg !179
  %year = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %year, align 8, !dbg !179
  %month1 = load i64, ptr %month, align 8, !dbg !179, !tbaa !6
  %eq = icmp eq i64 %month1, 1, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %entry
  ret i64 31, !dbg !181

else:                                             ; preds = %entry
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %month2 = load i64, ptr %month, align 8, !dbg !181, !tbaa !6
  %eq3 = icmp eq i64 %month2, 2, !dbg !181
  %eq.i644 = zext i1 %eq3 to i64, !dbg !181
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !181
  br i1 %cond5, label %then6, label %else7, !dbg !181

then6:                                            ; preds = %merge
  %year9 = load i64, ptr %year, align 8, !dbg !181, !tbaa !6
  %call = call i64 @time_is_leap_year(i64 %year9), !dbg !181
  %cond10 = trunc i64 %call to i1, !dbg !181
  br i1 %cond10, label %then11, label %else12, !dbg !181

else7:                                            ; preds = %merge
  br label %merge8, !dbg !182

merge8:                                           ; preds = %else7
  %month14 = load i64, ptr %month, align 8, !dbg !182, !tbaa !6
  %eq15 = icmp eq i64 %month14, 3, !dbg !182
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !182
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !182
  br i1 %cond17, label %then18, label %else19, !dbg !182

then11:                                           ; preds = %then6
  ret i64 29, !dbg !183

else12:                                           ; preds = %then6
  br label %merge13, !dbg !183

merge13:                                          ; preds = %else12
  ret i64 28, !dbg !182

then18:                                           ; preds = %merge8
  ret i64 31, !dbg !184

else19:                                           ; preds = %merge8
  br label %merge20, !dbg !184

merge20:                                          ; preds = %else19
  %month21 = load i64, ptr %month, align 8, !dbg !184, !tbaa !6
  %eq22 = icmp eq i64 %month21, 4, !dbg !184
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !184
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !184
  br i1 %cond24, label %then25, label %else26, !dbg !184

then25:                                           ; preds = %merge20
  ret i64 30, !dbg !185

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !185

merge27:                                          ; preds = %else26
  %month28 = load i64, ptr %month, align 8, !dbg !185, !tbaa !6
  %eq29 = icmp eq i64 %month28, 5, !dbg !185
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !185
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !185
  br i1 %cond31, label %then32, label %else33, !dbg !185

then32:                                           ; preds = %merge27
  ret i64 31, !dbg !186

else33:                                           ; preds = %merge27
  br label %merge34, !dbg !186

merge34:                                          ; preds = %else33
  %month35 = load i64, ptr %month, align 8, !dbg !186, !tbaa !6
  %eq36 = icmp eq i64 %month35, 6, !dbg !186
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !186
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !186
  br i1 %cond38, label %then39, label %else40, !dbg !186

then39:                                           ; preds = %merge34
  ret i64 30, !dbg !187

else40:                                           ; preds = %merge34
  br label %merge41, !dbg !187

merge41:                                          ; preds = %else40
  %month42 = load i64, ptr %month, align 8, !dbg !187, !tbaa !6
  %eq43 = icmp eq i64 %month42, 7, !dbg !187
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !187
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !187
  br i1 %cond45, label %then46, label %else47, !dbg !187

then46:                                           ; preds = %merge41
  ret i64 31, !dbg !188

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !188

merge48:                                          ; preds = %else47
  %month49 = load i64, ptr %month, align 8, !dbg !188, !tbaa !6
  %eq50 = icmp eq i64 %month49, 8, !dbg !188
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !188
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !188
  br i1 %cond52, label %then53, label %else54, !dbg !188

then53:                                           ; preds = %merge48
  ret i64 31, !dbg !189

else54:                                           ; preds = %merge48
  br label %merge55, !dbg !189

merge55:                                          ; preds = %else54
  %month56 = load i64, ptr %month, align 8, !dbg !189, !tbaa !6
  %eq57 = icmp eq i64 %month56, 9, !dbg !189
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !189
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !189
  br i1 %cond59, label %then60, label %else61, !dbg !189

then60:                                           ; preds = %merge55
  ret i64 30, !dbg !190

else61:                                           ; preds = %merge55
  br label %merge62, !dbg !190

merge62:                                          ; preds = %else61
  %month63 = load i64, ptr %month, align 8, !dbg !190, !tbaa !6
  %eq64 = icmp eq i64 %month63, 10, !dbg !190
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !190
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !190
  br i1 %cond66, label %then67, label %else68, !dbg !190

then67:                                           ; preds = %merge62
  ret i64 31, !dbg !191

else68:                                           ; preds = %merge62
  br label %merge69, !dbg !191

merge69:                                          ; preds = %else68
  %month70 = load i64, ptr %month, align 8, !dbg !191, !tbaa !6
  %eq71 = icmp eq i64 %month70, 11, !dbg !191
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !191
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !191
  br i1 %cond73, label %then74, label %else75, !dbg !191

then74:                                           ; preds = %merge69
  ret i64 30, !dbg !192

else75:                                           ; preds = %merge69
  br label %merge76, !dbg !192

merge76:                                          ; preds = %else75
  %month77 = load i64, ptr %month, align 8, !dbg !192, !tbaa !6
  %eq78 = icmp eq i64 %month77, 12, !dbg !192
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !192
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !192
  br i1 %cond80, label %then81, label %else82, !dbg !192

then81:                                           ; preds = %merge76
  ret i64 31, !dbg !193

else82:                                           ; preds = %merge76
  br label %merge83, !dbg !193

merge83:                                          ; preds = %else82
  ret i64 0, !dbg !194
}

define i64 @time_format_timestamp(i64 %0) !dbg !195 {
entry:
  %secs = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %secs, align 8, !dbg !194
  %secs1 = load i64, ptr %secs, align 8, !dbg !194, !tbaa !6
  %lt = icmp slt i64 %secs1, 0, !dbg !194
  %lt.i64 = zext i1 %lt to i64, !dbg !194
  %cond = trunc i64 %lt.i64 to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !227

else:                                             ; preds = %entry
  br label %merge, !dbg !227

merge:                                            ; preds = %else
  %secs_per_day = alloca i64, align 8, !dbg !228
  store i64 86400, ptr %secs_per_day, align 8, !dbg !228
    #dbg_declare(ptr %secs_per_day, !197, !DIExpression(), !229)
  %secs_per_hour = alloca i64, align 8, !dbg !230
  store i64 3600, ptr %secs_per_hour, align 8, !dbg !230
    #dbg_declare(ptr %secs_per_hour, !198, !DIExpression(), !231)
  %secs_per_min = alloca i64, align 8, !dbg !232
  store i64 60, ptr %secs_per_min, align 8, !dbg !232
    #dbg_declare(ptr %secs_per_min, !199, !DIExpression(), !233)
  %remaining = alloca i64, align 8, !dbg !234
  %secs2 = load i64, ptr %secs, align 8, !dbg !234, !tbaa !6
  store i64 %secs2, ptr %remaining, align 8, !dbg !234, !tbaa !6
    #dbg_declare(ptr %remaining, !200, !DIExpression(), !235)
  %remaining3 = load i64, ptr %remaining, align 8, !dbg !236, !tbaa !6
  %div = sdiv i64 %remaining3, 86400, !dbg !236
  %total_days = alloca i64, align 8, !dbg !236
  store i64 %div, ptr %total_days, align 8, !dbg !236
    #dbg_declare(ptr %total_days, !201, !DIExpression(), !237)
  %remaining4 = load i64, ptr %remaining, align 8, !dbg !238, !tbaa !6
  %rem = srem i64 %remaining4, 86400, !dbg !238
  store i64 %rem, ptr %remaining, align 8, !dbg !238, !tbaa !6
  %remaining5 = load i64, ptr %remaining, align 8, !dbg !239, !tbaa !6
  %div6 = sdiv i64 %remaining5, 3600, !dbg !239
  %hour = alloca i64, align 8, !dbg !239
  store i64 %div6, ptr %hour, align 8, !dbg !239
    #dbg_declare(ptr %hour, !202, !DIExpression(), !240)
  %remaining7 = load i64, ptr %remaining, align 8, !dbg !241, !tbaa !6
  %rem8 = srem i64 %remaining7, 3600, !dbg !241
  store i64 %rem8, ptr %remaining, align 8, !dbg !241, !tbaa !6
  %remaining9 = load i64, ptr %remaining, align 8, !dbg !242, !tbaa !6
  %div10 = sdiv i64 %remaining9, 60, !dbg !242
  %minute = alloca i64, align 8, !dbg !242
  store i64 %div10, ptr %minute, align 8, !dbg !242
    #dbg_declare(ptr %minute, !203, !DIExpression(), !243)
  %remaining11 = load i64, ptr %remaining, align 8, !dbg !244, !tbaa !6
  %rem12 = srem i64 %remaining11, 60, !dbg !244
  %second = alloca i64, align 8, !dbg !244
  store i64 %rem12, ptr %second, align 8, !dbg !244
    #dbg_declare(ptr %second, !204, !DIExpression(), !245)
  %year = alloca i64, align 8, !dbg !246
  store i64 1970, ptr %year, align 8, !dbg !246, !tbaa !6
    #dbg_declare(ptr %year, !205, !DIExpression(), !247)
  %days_left = alloca i64, align 8, !dbg !248
  store i64 %div, ptr %days_left, align 8, !dbg !248, !tbaa !6
    #dbg_declare(ptr %days_left, !206, !DIExpression(), !249)
  br label %while.cond, !dbg !250

while.cond:                                       ; preds = %merge27, %merge
  %days_left13 = load i64, ptr %days_left, align 8, !dbg !250, !tbaa !6
  %gt = icmp sgt i64 %days_left13, 0, !dbg !250
  %gt.i64 = zext i1 %gt to i64, !dbg !250
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !250
  br i1 %cond14, label %while.body, label %while.end, !dbg !250

while.body:                                       ; preds = %while.cond
  %days_in_year = alloca i64, align 8, !dbg !251
  store i64 365, ptr %days_in_year, align 8, !dbg !251, !tbaa !6
    #dbg_declare(ptr %days_in_year, !207, !DIExpression(), !252)
  %year15 = load i64, ptr %year, align 8, !dbg !251, !tbaa !6
  %call = call i64 @time_is_leap_year(i64 %year15), !dbg !251
  %cond16 = trunc i64 %call to i1, !dbg !251
  br i1 %cond16, label %then17, label %else18, !dbg !251

while.end:                                        ; preds = %while.cond
  %year91 = load i64, ptr %year, align 8, !dbg !253, !tbaa !6
  %call92 = call i64 @time_pad4(i64 %year91), !dbg !253
  %ys93 = alloca i64, align 8, !dbg !253
  store i64 %call92, ptr %ys93, align 8, !dbg !253
    #dbg_declare(ptr %ys93, !223, !DIExpression(), !254)
  %call94 = call i64 @time_pad2(i64 %div6), !dbg !255
  %hs95 = alloca i64, align 8, !dbg !255
  store i64 %call94, ptr %hs95, align 8, !dbg !255
    #dbg_declare(ptr %hs95, !224, !DIExpression(), !256)
  %call96 = call i64 @time_pad2(i64 %div10), !dbg !257
  %mins97 = alloca i64, align 8, !dbg !257
  store i64 %call96, ptr %mins97, align 8, !dbg !257
    #dbg_declare(ptr %mins97, !225, !DIExpression(), !258)
  %call98 = call i64 @time_pad2(i64 %rem12), !dbg !259
  %ss99 = alloca i64, align 8, !dbg !259
  store i64 %call98, ptr %ss99, align 8, !dbg !259
    #dbg_declare(ptr %ss99, !226, !DIExpression(), !260)
  %concat100 = call i64 @__vela_string_concat(i64 %call92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !261
  %concat101 = call i64 @__vela_string_concat(i64 %concat100, i64 %call94), !dbg !261
  %concat102 = call i64 @__vela_string_concat(i64 %concat101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !261
  %concat103 = call i64 @__vela_string_concat(i64 %concat102, i64 %call96), !dbg !261
  %concat104 = call i64 @__vela_string_concat(i64 %concat103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !261
  %concat105 = call i64 @__vela_string_concat(i64 %concat104, i64 %call98), !dbg !261
  ret i64 %concat105, !dbg !261

then17:                                           ; preds = %while.body
  store i64 366, ptr %days_in_year, align 8, !dbg !262, !tbaa !6
  br label %merge19, !dbg !262

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !262

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ 366, %then17 ], [ 0, %else18 ], !dbg !262
  %days_left20 = load i64, ptr %days_left, align 8, !dbg !262, !tbaa !6
  %days_in_year21 = load i64, ptr %days_in_year, align 8, !dbg !262, !tbaa !6
  %lt22 = icmp slt i64 %days_left20, %days_in_year21, !dbg !262
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !262
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !262
  br i1 %cond24, label %then25, label %else26, !dbg !262

then25:                                           ; preds = %merge19
  %done = alloca i64, align 8, !dbg !263
  store i64 1, ptr %done, align 8, !dbg !263, !tbaa !6
    #dbg_declare(ptr %done, !208, !DIExpression(), !264)
  %done28 = load i64, ptr %done, align 8, !dbg !263, !tbaa !6
  %cond29 = trunc i64 %done28 to i1, !dbg !263
  br i1 %cond29, label %then30, label %else31, !dbg !263

else26:                                           ; preds = %merge19
  br label %merge27, !dbg !265

merge27:                                          ; preds = %else26, %merge32
  %ifval85 = phi i64 [ 0, %merge32 ], [ 0, %else26 ], !dbg !265
  %days_left86 = load i64, ptr %days_left, align 8, !dbg !266, !tbaa !6
  %days_in_year87 = load i64, ptr %days_in_year, align 8, !dbg !266, !tbaa !6
  %sub88 = sub i64 %days_left86, %days_in_year87, !dbg !266
  store i64 %sub88, ptr %days_left, align 8, !dbg !266, !tbaa !6
  %year89 = load i64, ptr %year, align 8, !dbg !267, !tbaa !6
  %add90 = add i64 %year89, 1, !dbg !267
  store i64 %add90, ptr %year, align 8, !dbg !267, !tbaa !6
  br label %while.cond, !dbg !267

then30:                                           ; preds = %then25
  %month = alloca i64, align 8, !dbg !268
  store i64 1, ptr %month, align 8, !dbg !268, !tbaa !6
    #dbg_declare(ptr %month, !209, !DIExpression(), !269)
  %day_rem = alloca i64, align 8, !dbg !270
  %days_left33 = load i64, ptr %days_left, align 8, !dbg !270, !tbaa !6
  store i64 %days_left33, ptr %day_rem, align 8, !dbg !270, !tbaa !6
    #dbg_declare(ptr %day_rem, !210, !DIExpression(), !271)
  br label %while.cond34, !dbg !272

else31:                                           ; preds = %then25
  br label %merge32, !dbg !265

merge32:                                          ; preds = %else31
  br label %merge27, !dbg !265

while.cond34:                                     ; preds = %merge48, %then30
  %month37 = load i64, ptr %month, align 8, !dbg !272, !tbaa !6
  %le = icmp sle i64 %month37, 12, !dbg !272
  %le.i64 = zext i1 %le to i64, !dbg !272
  %cond38 = trunc i64 %le.i64 to i1, !dbg !272
  br i1 %cond38, label %while.body35, label %while.end36, !dbg !272

while.body35:                                     ; preds = %while.cond34
  %month39 = load i64, ptr %month, align 8, !dbg !273, !tbaa !6
  %year40 = load i64, ptr %year, align 8, !dbg !273, !tbaa !6
  %call41 = call i64 @time_days_in_month(i64 %month39, i64 %year40), !dbg !273
  %dim = alloca i64, align 8, !dbg !273
  store i64 %call41, ptr %dim, align 8, !dbg !273
    #dbg_declare(ptr %dim, !211, !DIExpression(), !274)
  %day_rem42 = load i64, ptr %day_rem, align 8, !dbg !273, !tbaa !6
  %lt43 = icmp slt i64 %day_rem42, %call41, !dbg !273
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !273
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !273
  br i1 %cond45, label %then46, label %else47, !dbg !273

while.end36:                                      ; preds = %while.cond34
  %year70 = load i64, ptr %year, align 8, !dbg !275, !tbaa !6
  %call71 = call i64 @time_pad4(i64 %year70), !dbg !275
  %ys72 = alloca i64, align 8, !dbg !275
  store i64 %call71, ptr %ys72, align 8, !dbg !275
    #dbg_declare(ptr %ys72, !219, !DIExpression(), !276)
  %call73 = call i64 @time_pad2(i64 %div6), !dbg !277
  %hs74 = alloca i64, align 8, !dbg !277
  store i64 %call73, ptr %hs74, align 8, !dbg !277
    #dbg_declare(ptr %hs74, !220, !DIExpression(), !278)
  %call75 = call i64 @time_pad2(i64 %div10), !dbg !279
  %mins76 = alloca i64, align 8, !dbg !279
  store i64 %call75, ptr %mins76, align 8, !dbg !279
    #dbg_declare(ptr %mins76, !221, !DIExpression(), !280)
  %call77 = call i64 @time_pad2(i64 %rem12), !dbg !281
  %ss78 = alloca i64, align 8, !dbg !281
  store i64 %call77, ptr %ss78, align 8, !dbg !281
    #dbg_declare(ptr %ss78, !222, !DIExpression(), !282)
  %concat79 = call i64 @__vela_string_concat(i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !265
  %concat80 = call i64 @__vela_string_concat(i64 %concat79, i64 %call73), !dbg !265
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !265
  %concat82 = call i64 @__vela_string_concat(i64 %concat81, i64 %call75), !dbg !265
  %concat83 = call i64 @__vela_string_concat(i64 %concat82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !265
  %concat84 = call i64 @__vela_string_concat(i64 %concat83, i64 %call77), !dbg !265
  ret i64 %concat84, !dbg !265

then46:                                           ; preds = %while.body35
  %day_rem49 = load i64, ptr %day_rem, align 8, !dbg !283, !tbaa !6
  %add = add i64 %day_rem49, 1, !dbg !283
  %day = alloca i64, align 8, !dbg !283
  store i64 %add, ptr %day, align 8, !dbg !283
    #dbg_declare(ptr %day, !212, !DIExpression(), !284)
  %year50 = load i64, ptr %year, align 8, !dbg !285, !tbaa !6
  %call51 = call i64 @time_pad4(i64 %year50), !dbg !285
  %ys = alloca i64, align 8, !dbg !285
  store i64 %call51, ptr %ys, align 8, !dbg !285
    #dbg_declare(ptr %ys, !213, !DIExpression(), !286)
  %month52 = load i64, ptr %month, align 8, !dbg !287, !tbaa !6
  %call53 = call i64 @time_pad2(i64 %month52), !dbg !287
  %ms = alloca i64, align 8, !dbg !287
  store i64 %call53, ptr %ms, align 8, !dbg !287
    #dbg_declare(ptr %ms, !214, !DIExpression(), !288)
  %call54 = call i64 @time_pad2(i64 %add), !dbg !289
  %ds = alloca i64, align 8, !dbg !289
  store i64 %call54, ptr %ds, align 8, !dbg !289
    #dbg_declare(ptr %ds, !215, !DIExpression(), !290)
  %call55 = call i64 @time_pad2(i64 %div6), !dbg !291
  %hs = alloca i64, align 8, !dbg !291
  store i64 %call55, ptr %hs, align 8, !dbg !291
    #dbg_declare(ptr %hs, !216, !DIExpression(), !292)
  %call56 = call i64 @time_pad2(i64 %div10), !dbg !293
  %mins = alloca i64, align 8, !dbg !293
  store i64 %call56, ptr %mins, align 8, !dbg !293
    #dbg_declare(ptr %mins, !217, !DIExpression(), !294)
  %call57 = call i64 @time_pad2(i64 %rem12), !dbg !295
  %ss = alloca i64, align 8, !dbg !295
  store i64 %call57, ptr %ss, align 8, !dbg !295
    #dbg_declare(ptr %ss, !218, !DIExpression(), !296)
  %concat = call i64 @__vela_string_concat(i64 %call51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !297
  %concat58 = call i64 @__vela_string_concat(i64 %concat, i64 %call53), !dbg !297
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !297
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 %call54), !dbg !297
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !297
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 %call55), !dbg !297
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !297
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 %call56), !dbg !297
  %concat65 = call i64 @__vela_string_concat(i64 %concat64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !297
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 %call57), !dbg !297
  ret i64 %concat66, !dbg !297

else47:                                           ; preds = %while.body35
  br label %merge48, !dbg !297

merge48:                                          ; preds = %else47
  %day_rem67 = load i64, ptr %day_rem, align 8, !dbg !298, !tbaa !6
  %sub = sub i64 %day_rem67, %call41, !dbg !298
  store i64 %sub, ptr %day_rem, align 8, !dbg !298, !tbaa !6
  %month68 = load i64, ptr %month, align 8, !dbg !299, !tbaa !6
  %add69 = add i64 %month68, 1, !dbg !299
  store i64 %add69, ptr %month, align 8, !dbg !299, !tbaa !6
  br label %while.cond34, !dbg !299
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/time.vl", directory: ".")
!2 = distinct !DISubprogram(name: "time_duration_from_ns", linkageName: "time_duration_from_ns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 21, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "time_duration_from_us", linkageName: "time_duration_from_us", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 25, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "time_duration_from_ms", linkageName: "time_duration_from_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 29, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "time_duration_from_secs", linkageName: "time_duration_from_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 33, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "time_duration_to_ns", linkageName: "time_duration_to_ns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 41, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "time_duration_to_ms", linkageName: "time_duration_to_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 45, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "time_duration_to_secs", linkageName: "time_duration_to_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 49, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "time_duration_add", linkageName: "time_duration_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 57, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "time_duration_is_zero", linkageName: "time_duration_is_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 61, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "time_i64_to_string", linkageName: "time_i64_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !30, !31, !32, !33, !34}
!28 = !DILocalVariable(name: "n", scope: !26, file: !1, line: 70, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocalVariable(name: "negative", scope: !26, file: !1, line: 71, type: !29)
!31 = !DILocalVariable(name: "result", scope: !26, file: !1, line: 76, type: !29)
!32 = !DILocalVariable(name: "digit", scope: !26, file: !1, line: 78, type: !29)
!33 = !DILocalVariable(name: "ch", scope: !26, file: !1, line: 79, type: !29)
!34 = !DILocalVariable(name: "d_str", scope: !26, file: !1, line: 80, type: !29)
!35 = !DILocation(line: 69, column: 19, scope: !26)
!36 = !DILocation(line: 70, column: 5, scope: !26)
!37 = !DILocation(line: 70, scope: !26)
!38 = !DILocation(line: 71, column: 5, scope: !26)
!39 = !DILocation(line: 71, scope: !26)
!40 = !DILocation(line: 73, column: 18, scope: !26)
!41 = !DILocation(line: 74, column: 11, scope: !26)
!42 = !DILocation(line: 76, column: 5, scope: !26)
!43 = !DILocation(line: 76, scope: !26)
!44 = !DILocation(line: 77, column: 5, scope: !26)
!45 = !DILocation(line: 78, column: 9, scope: !26)
!46 = !DILocation(line: 78, scope: !26)
!47 = !DILocation(line: 79, column: 9, scope: !26)
!48 = !DILocation(line: 79, scope: !26)
!49 = !DILocation(line: 80, column: 9, scope: !26)
!50 = !DILocation(line: 80, scope: !26)
!51 = !DILocation(line: 81, column: 16, scope: !26)
!52 = !DILocation(line: 82, column: 11, scope: !26)
!53 = !DILocation(line: 85, column: 16, scope: !26)
!54 = !DILocation(line: 87, column: 5, scope: !26)
!55 = distinct !DISubprogram(name: "time_pad2", linkageName: "time_pad2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 91, column: 18, scope: !55)
!57 = !DILocation(line: 93, column: 9, scope: !55)
!58 = !DILocation(line: 95, column: 5, scope: !55)
!59 = distinct !DISubprogram(name: "time_pad4", linkageName: "time_pad4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 100, column: 9, scope: !59)
!61 = !DILocation(line: 103, column: 9, scope: !59)
!62 = !DILocation(line: 106, column: 9, scope: !59)
!63 = !DILocation(line: 108, column: 5, scope: !59)
!64 = distinct !DISubprogram(name: "time_duration_format", linkageName: "time_duration_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95}
!66 = !DILocalVariable(name: "ns_val", scope: !64, file: !1, line: 119, type: !29)
!67 = !DILocalVariable(name: "prefix", scope: !64, file: !1, line: 123, type: !29)
!68 = !DILocalVariable(name: "whole", scope: !64, file: !1, line: 129, type: !29)
!69 = !DILocalVariable(name: "frac_ns", scope: !64, file: !1, line: 130, type: !29)
!70 = !DILocalVariable(name: "frac_ms", scope: !64, file: !1, line: 131, type: !29)
!71 = !DILocalVariable(name: "ws", scope: !64, file: !1, line: 133, type: !29)
!72 = !DILocalVariable(name: "tenths", scope: !64, file: !1, line: 137, type: !29)
!73 = !DILocalVariable(name: "tenths_rem", scope: !64, file: !1, line: 138, type: !29)
!74 = !DILocalVariable(name: "ws", scope: !64, file: !1, line: 140, type: !29)
!75 = !DILocalVariable(name: "ts", scope: !64, file: !1, line: 141, type: !29)
!76 = !DILocalVariable(name: "hundredths", scope: !64, file: !1, line: 145, type: !29)
!77 = !DILocalVariable(name: "hundredths_rem", scope: !64, file: !1, line: 146, type: !29)
!78 = !DILocalVariable(name: "ws", scope: !64, file: !1, line: 148, type: !29)
!79 = !DILocalVariable(name: "hs", scope: !64, file: !1, line: 149, type: !29)
!80 = !DILocalVariable(name: "ws", scope: !64, file: !1, line: 153, type: !29)
!81 = !DILocalVariable(name: "fs", scope: !64, file: !1, line: 154, type: !29)
!82 = !DILocalVariable(name: "whole", scope: !64, file: !1, line: 166, type: !29)
!83 = !DILocalVariable(name: "frac_us", scope: !64, file: !1, line: 167, type: !29)
!84 = !DILocalVariable(name: "ws", scope: !64, file: !1, line: 169, type: !29)
!85 = !DILocalVariable(name: "ws", scope: !64, file: !1, line: 172, type: !29)
!86 = !DILocalVariable(name: "tenths", scope: !64, file: !1, line: 173, type: !29)
!87 = !DILocalVariable(name: "tenths_rem", scope: !64, file: !1, line: 174, type: !29)
!88 = !DILocalVariable(name: "ts", scope: !64, file: !1, line: 176, type: !29)
!89 = !DILocalVariable(name: "fs", scope: !64, file: !1, line: 179, type: !29)
!90 = !DILocalVariable(name: "whole", scope: !64, file: !1, line: 190, type: !29)
!91 = !DILocalVariable(name: "frac", scope: !64, file: !1, line: 191, type: !29)
!92 = !DILocalVariable(name: "ws", scope: !64, file: !1, line: 193, type: !29)
!93 = !DILocalVariable(name: "ws", scope: !64, file: !1, line: 196, type: !29)
!94 = !DILocalVariable(name: "fs", scope: !64, file: !1, line: 197, type: !29)
!95 = !DILocalVariable(name: "ns_str", scope: !64, file: !1, line: 207, type: !29)
!96 = !DILocation(line: 117, column: 9, scope: !64)
!97 = !DILocation(line: 119, column: 5, scope: !64)
!98 = !DILocation(line: 119, scope: !64)
!99 = !DILocation(line: 121, column: 16, scope: !64)
!100 = !DILocation(line: 123, column: 5, scope: !64)
!101 = !DILocation(line: 123, scope: !64)
!102 = !DILocation(line: 125, column: 16, scope: !64)
!103 = !DILocation(line: 129, column: 9, scope: !64)
!104 = !DILocation(line: 129, scope: !64)
!105 = !DILocation(line: 130, column: 9, scope: !64)
!106 = !DILocation(line: 130, scope: !64)
!107 = !DILocation(line: 131, column: 9, scope: !64)
!108 = !DILocation(line: 131, scope: !64)
!109 = !DILocation(line: 162, column: 9, scope: !64)
!110 = !DILocation(line: 133, column: 13, scope: !64)
!111 = !DILocation(line: 133, scope: !64)
!112 = !DILocation(line: 134, column: 13, scope: !64)
!113 = !DILocation(line: 137, column: 9, scope: !64)
!114 = !DILocation(line: 137, scope: !64)
!115 = !DILocation(line: 138, column: 9, scope: !64)
!116 = !DILocation(line: 138, scope: !64)
!117 = !DILocation(line: 140, column: 13, scope: !64)
!118 = !DILocation(line: 140, scope: !64)
!119 = !DILocation(line: 141, column: 13, scope: !64)
!120 = !DILocation(line: 141, scope: !64)
!121 = !DILocation(line: 142, column: 13, scope: !64)
!122 = !DILocation(line: 145, column: 9, scope: !64)
!123 = !DILocation(line: 145, scope: !64)
!124 = !DILocation(line: 146, column: 9, scope: !64)
!125 = !DILocation(line: 146, scope: !64)
!126 = !DILocation(line: 148, column: 13, scope: !64)
!127 = !DILocation(line: 148, scope: !64)
!128 = !DILocation(line: 149, column: 13, scope: !64)
!129 = !DILocation(line: 149, scope: !64)
!130 = !DILocation(line: 150, column: 13, scope: !64)
!131 = !DILocation(line: 153, column: 9, scope: !64)
!132 = !DILocation(line: 153, scope: !64)
!133 = !DILocation(line: 154, column: 9, scope: !64)
!134 = !DILocation(line: 154, scope: !64)
!135 = !DILocation(line: 157, column: 13, scope: !64)
!136 = !DILocation(line: 160, column: 13, scope: !64)
!137 = !DILocation(line: 166, column: 9, scope: !64)
!138 = !DILocation(line: 166, scope: !64)
!139 = !DILocation(line: 167, column: 9, scope: !64)
!140 = !DILocation(line: 167, scope: !64)
!141 = !DILocation(line: 186, column: 9, scope: !64)
!142 = !DILocation(line: 169, column: 13, scope: !64)
!143 = !DILocation(line: 169, scope: !64)
!144 = !DILocation(line: 170, column: 13, scope: !64)
!145 = !DILocation(line: 172, column: 9, scope: !64)
!146 = !DILocation(line: 172, scope: !64)
!147 = !DILocation(line: 173, column: 9, scope: !64)
!148 = !DILocation(line: 173, scope: !64)
!149 = !DILocation(line: 174, column: 9, scope: !64)
!150 = !DILocation(line: 174, scope: !64)
!151 = !DILocation(line: 176, column: 13, scope: !64)
!152 = !DILocation(line: 176, scope: !64)
!153 = !DILocation(line: 177, column: 13, scope: !64)
!154 = !DILocation(line: 179, column: 9, scope: !64)
!155 = !DILocation(line: 179, scope: !64)
!156 = !DILocation(line: 181, column: 13, scope: !64)
!157 = !DILocation(line: 184, column: 13, scope: !64)
!158 = !DILocation(line: 190, column: 9, scope: !64)
!159 = !DILocation(line: 190, scope: !64)
!160 = !DILocation(line: 191, column: 9, scope: !64)
!161 = !DILocation(line: 191, scope: !64)
!162 = !DILocation(line: 204, column: 9, scope: !64)
!163 = !DILocation(line: 207, column: 5, scope: !64)
!164 = !DILocation(line: 207, scope: !64)
!165 = !DILocation(line: 208, column: 5, scope: !64)
!166 = !DILocation(line: 193, column: 13, scope: !64)
!167 = !DILocation(line: 193, scope: !64)
!168 = !DILocation(line: 194, column: 13, scope: !64)
!169 = !DILocation(line: 196, column: 9, scope: !64)
!170 = !DILocation(line: 196, scope: !64)
!171 = !DILocation(line: 197, column: 9, scope: !64)
!172 = !DILocation(line: 197, scope: !64)
!173 = !DILocation(line: 199, column: 13, scope: !64)
!174 = !DILocation(line: 202, column: 13, scope: !64)
!175 = distinct !DISubprogram(name: "time_is_leap_year", linkageName: "time_is_leap_year", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = !DILocation(line: 217, column: 9, scope: !175)
!177 = !DILocation(line: 220, column: 9, scope: !175)
!178 = !DILocation(line: 223, column: 9, scope: !175)
!179 = !DILocation(line: 225, column: 5, scope: !175)
!180 = distinct !DISubprogram(name: "time_days_in_month", linkageName: "time_days_in_month", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!181 = !DILocation(line: 229, column: 21, scope: !180)
!182 = !DILocation(line: 234, column: 9, scope: !180)
!183 = !DILocation(line: 232, column: 13, scope: !180)
!184 = !DILocation(line: 236, column: 21, scope: !180)
!185 = !DILocation(line: 237, column: 21, scope: !180)
!186 = !DILocation(line: 238, column: 21, scope: !180)
!187 = !DILocation(line: 239, column: 21, scope: !180)
!188 = !DILocation(line: 240, column: 21, scope: !180)
!189 = !DILocation(line: 241, column: 21, scope: !180)
!190 = !DILocation(line: 242, column: 21, scope: !180)
!191 = !DILocation(line: 243, column: 22, scope: !180)
!192 = !DILocation(line: 244, column: 22, scope: !180)
!193 = !DILocation(line: 245, column: 22, scope: !180)
!194 = !DILocation(line: 246, column: 5, scope: !180)
!195 = distinct !DISubprogram(name: "time_format_timestamp", linkageName: "time_format_timestamp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225, !226}
!197 = !DILocalVariable(name: "secs_per_day", scope: !195, file: !1, line: 259, type: !29)
!198 = !DILocalVariable(name: "secs_per_hour", scope: !195, file: !1, line: 260, type: !29)
!199 = !DILocalVariable(name: "secs_per_min", scope: !195, file: !1, line: 261, type: !29)
!200 = !DILocalVariable(name: "remaining", scope: !195, file: !1, line: 263, type: !29)
!201 = !DILocalVariable(name: "total_days", scope: !195, file: !1, line: 264, type: !29)
!202 = !DILocalVariable(name: "hour", scope: !195, file: !1, line: 267, type: !29)
!203 = !DILocalVariable(name: "minute", scope: !195, file: !1, line: 269, type: !29)
!204 = !DILocalVariable(name: "second", scope: !195, file: !1, line: 270, type: !29)
!205 = !DILocalVariable(name: "year", scope: !195, file: !1, line: 273, type: !29)
!206 = !DILocalVariable(name: "days_left", scope: !195, file: !1, line: 274, type: !29)
!207 = !DILocalVariable(name: "days_in_year", scope: !195, file: !1, line: 276, type: !29)
!208 = !DILocalVariable(name: "done", scope: !195, file: !1, line: 284, type: !29)
!209 = !DILocalVariable(name: "month", scope: !195, file: !1, line: 287, type: !29)
!210 = !DILocalVariable(name: "day_rem", scope: !195, file: !1, line: 288, type: !29)
!211 = !DILocalVariable(name: "dim", scope: !195, file: !1, line: 290, type: !29)
!212 = !DILocalVariable(name: "day", scope: !195, file: !1, line: 292, type: !29)
!213 = !DILocalVariable(name: "ys", scope: !195, file: !1, line: 293, type: !29)
!214 = !DILocalVariable(name: "ms", scope: !195, file: !1, line: 294, type: !29)
!215 = !DILocalVariable(name: "ds", scope: !195, file: !1, line: 295, type: !29)
!216 = !DILocalVariable(name: "hs", scope: !195, file: !1, line: 296, type: !29)
!217 = !DILocalVariable(name: "mins", scope: !195, file: !1, line: 297, type: !29)
!218 = !DILocalVariable(name: "ss", scope: !195, file: !1, line: 298, type: !29)
!219 = !DILocalVariable(name: "ys", scope: !195, file: !1, line: 305, type: !29)
!220 = !DILocalVariable(name: "hs", scope: !195, file: !1, line: 306, type: !29)
!221 = !DILocalVariable(name: "mins", scope: !195, file: !1, line: 307, type: !29)
!222 = !DILocalVariable(name: "ss", scope: !195, file: !1, line: 308, type: !29)
!223 = !DILocalVariable(name: "ys", scope: !195, file: !1, line: 317, type: !29)
!224 = !DILocalVariable(name: "hs", scope: !195, file: !1, line: 318, type: !29)
!225 = !DILocalVariable(name: "mins", scope: !195, file: !1, line: 319, type: !29)
!226 = !DILocalVariable(name: "ss", scope: !195, file: !1, line: 320, type: !29)
!227 = !DILocation(line: 257, column: 9, scope: !195)
!228 = !DILocation(line: 259, column: 5, scope: !195)
!229 = !DILocation(line: 259, scope: !195)
!230 = !DILocation(line: 260, column: 5, scope: !195)
!231 = !DILocation(line: 260, scope: !195)
!232 = !DILocation(line: 261, column: 5, scope: !195)
!233 = !DILocation(line: 261, scope: !195)
!234 = !DILocation(line: 263, column: 5, scope: !195)
!235 = !DILocation(line: 263, scope: !195)
!236 = !DILocation(line: 264, column: 5, scope: !195)
!237 = !DILocation(line: 264, scope: !195)
!238 = !DILocation(line: 265, column: 15, scope: !195)
!239 = !DILocation(line: 267, column: 5, scope: !195)
!240 = !DILocation(line: 267, scope: !195)
!241 = !DILocation(line: 268, column: 15, scope: !195)
!242 = !DILocation(line: 269, column: 5, scope: !195)
!243 = !DILocation(line: 269, scope: !195)
!244 = !DILocation(line: 270, column: 5, scope: !195)
!245 = !DILocation(line: 270, scope: !195)
!246 = !DILocation(line: 273, column: 5, scope: !195)
!247 = !DILocation(line: 273, scope: !195)
!248 = !DILocation(line: 274, column: 5, scope: !195)
!249 = !DILocation(line: 274, scope: !195)
!250 = !DILocation(line: 275, column: 5, scope: !195)
!251 = !DILocation(line: 276, column: 9, scope: !195)
!252 = !DILocation(line: 276, scope: !195)
!253 = !DILocation(line: 317, column: 5, scope: !195)
!254 = !DILocation(line: 317, scope: !195)
!255 = !DILocation(line: 318, column: 5, scope: !195)
!256 = !DILocation(line: 318, scope: !195)
!257 = !DILocation(line: 319, column: 5, scope: !195)
!258 = !DILocation(line: 319, scope: !195)
!259 = !DILocation(line: 320, column: 5, scope: !195)
!260 = !DILocation(line: 320, scope: !195)
!261 = !DILocation(line: 321, column: 5, scope: !195)
!262 = !DILocation(line: 278, column: 26, scope: !195)
!263 = !DILocation(line: 284, column: 13, scope: !195)
!264 = !DILocation(line: 284, scope: !195)
!265 = !DILocation(line: 309, column: 17, scope: !195)
!266 = !DILocation(line: 312, column: 19, scope: !195)
!267 = !DILocation(line: 313, column: 14, scope: !195)
!268 = !DILocation(line: 287, column: 17, scope: !195)
!269 = !DILocation(line: 287, scope: !195)
!270 = !DILocation(line: 288, column: 17, scope: !195)
!271 = !DILocation(line: 288, scope: !195)
!272 = !DILocation(line: 289, column: 17, scope: !195)
!273 = !DILocation(line: 290, column: 21, scope: !195)
!274 = !DILocation(line: 290, scope: !195)
!275 = !DILocation(line: 305, column: 17, scope: !195)
!276 = !DILocation(line: 305, scope: !195)
!277 = !DILocation(line: 306, column: 17, scope: !195)
!278 = !DILocation(line: 306, scope: !195)
!279 = !DILocation(line: 307, column: 17, scope: !195)
!280 = !DILocation(line: 307, scope: !195)
!281 = !DILocation(line: 308, column: 17, scope: !195)
!282 = !DILocation(line: 308, scope: !195)
!283 = !DILocation(line: 292, column: 25, scope: !195)
!284 = !DILocation(line: 292, scope: !195)
!285 = !DILocation(line: 293, column: 25, scope: !195)
!286 = !DILocation(line: 293, scope: !195)
!287 = !DILocation(line: 294, column: 25, scope: !195)
!288 = !DILocation(line: 294, scope: !195)
!289 = !DILocation(line: 295, column: 25, scope: !195)
!290 = !DILocation(line: 295, scope: !195)
!291 = !DILocation(line: 296, column: 25, scope: !195)
!292 = !DILocation(line: 296, scope: !195)
!293 = !DILocation(line: 297, column: 25, scope: !195)
!294 = !DILocation(line: 297, scope: !195)
!295 = !DILocation(line: 298, column: 25, scope: !195)
!296 = !DILocation(line: 298, scope: !195)
!297 = !DILocation(line: 299, column: 25, scope: !195)
!298 = !DILocation(line: 301, column: 29, scope: !195)
!299 = !DILocation(line: 302, column: 27, scope: !195)
