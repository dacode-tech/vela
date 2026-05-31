; ModuleID = 'bootstrap/stage2/src/checker/ffi_capabilities.vl'
source_filename = "bootstrap/stage2/src/checker/ffi_capabilities.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"kill\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"c\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"d\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"e\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"g\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"h\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"j\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"k\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"l\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"m\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"n\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"o\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"p\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"q\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"t\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"u\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"v\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"w\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"y\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"z\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.41 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"capabilities:\00" }>
@.vstr.42 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"profile=\00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"onv=\00" }>
@.vstr.44 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trap\00" }>
@.vstr.45 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"kill\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trap\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.48 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"SandboxViolation\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__ffi_str_starts_with(i64, i64)

define i64 @CapabilitiesConfigDecoded.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @CapabilitiesConfigDecoded.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilitiesConfigDecoded.__field_get_profile(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %profile = load i64, ptr %f.ptr, align 8
  ret i64 %profile
}

define i64 @CapabilitiesConfigDecoded.__field_set_profile(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilitiesConfigDecoded.__field_get_on_violation(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %on_violation = load i64, ptr %f.ptr, align 8
  ret i64 %on_violation
}

define i64 @CapabilitiesConfigDecoded.__field_set_on_violation(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @__ffi_caps_default_decoded() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define internal i64 @__ffi_caps_match_lit(i64 %0, i64 %1, i64 %2) !dbg !6 {
entry:
  %s = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %s, align 8, !dbg !5
  %start = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %start, align 8, !dbg !5
  %lit = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %lit, align 8, !dbg !5
  %s1 = load i64, ptr %s, align 8, !dbg !12, !tbaa !13
  %call = call i64 @strlen(i64 %s1), !dbg !12
  %sn = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %sn, align 8, !dbg !12
    #dbg_declare(ptr %sn, !8, !DIExpression(), !17)
  %lit2 = load i64, ptr %lit, align 8, !dbg !18, !tbaa !13
  %call3 = call i64 @strlen(i64 %lit2), !dbg !18
  %ln = alloca i64, align 8, !dbg !18
  store i64 %call3, ptr %ln, align 8, !dbg !18
    #dbg_declare(ptr %ln, !10, !DIExpression(), !19)
  %start4 = load i64, ptr %start, align 8, !dbg !18, !tbaa !13
  %add = add i64 %start4, %call3, !dbg !18
  %gt = icmp sgt i64 %add, %call, !dbg !18
  %gt.i64 = zext i1 %gt to i64, !dbg !18
  %cond = trunc i64 %gt.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 0, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21, !tbaa !13
    #dbg_declare(ptr %i, !11, !DIExpression(), !22)
  br label %while.cond, !dbg !23

while.cond:                                       ; preds = %merge18, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !23, !tbaa !13
  %lt = icmp slt i64 %i5, %call3, !dbg !23
  %lt.i64 = zext i1 %lt to i64, !dbg !23
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !23
  br i1 %cond6, label %while.body, label %while.end, !dbg !23

while.body:                                       ; preds = %while.cond
  %s7 = load i64, ptr %s, align 8, !dbg !23, !tbaa !13
  %start8 = load i64, ptr %start, align 8, !dbg !23, !tbaa !13
  %i9 = load i64, ptr %i, align 8, !dbg !23, !tbaa !13
  %add10 = add i64 %start8, %i9, !dbg !23
  %call11 = call i64 @byte_at(i64 %s7, i64 %add10), !dbg !23
  %lit12 = load i64, ptr %lit, align 8, !dbg !23, !tbaa !13
  %i13 = load i64, ptr %i, align 8, !dbg !23, !tbaa !13
  %call14 = call i64 @byte_at(i64 %lit12, i64 %i13), !dbg !23
  %ne = icmp ne i64 %call11, %call14, !dbg !23
  %ne.i64 = zext i1 %ne to i64, !dbg !23
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !23
  br i1 %cond15, label %then16, label %else17, !dbg !23

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !24

then16:                                           ; preds = %while.body
  ret i64 0, !dbg !25

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !25

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !26, !tbaa !13
  %add20 = add i64 %i19, 1, !dbg !26
  store i64 %add20, ptr %i, align 8, !dbg !26, !tbaa !13
  br label %while.cond, !dbg !26
}

define internal i64 @__ffi_caps_find_semi(i64 %0, i64 %1) !dbg !27 {
entry:
  %s = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %s, align 8, !dbg !24
  %start = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %start, align 8, !dbg !24
  %s1 = load i64, ptr %s, align 8, !dbg !31, !tbaa !13
  %call = call i64 @strlen(i64 %s1), !dbg !31
  %sn = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %sn, align 8, !dbg !31
    #dbg_declare(ptr %sn, !29, !DIExpression(), !32)
  %i = alloca i64, align 8, !dbg !33
  %start2 = load i64, ptr %start, align 8, !dbg !33, !tbaa !13
  store i64 %start2, ptr %i, align 8, !dbg !33, !tbaa !13
    #dbg_declare(ptr %i, !30, !DIExpression(), !34)
  br label %while.cond, !dbg !35

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !35, !tbaa !13
  %lt = icmp slt i64 %i3, %call, !dbg !35
  %lt.i64 = zext i1 %lt to i64, !dbg !35
  %cond = trunc i64 %lt.i64 to i1, !dbg !35
  br i1 %cond, label %while.body, label %while.end, !dbg !35

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !35, !tbaa !13
  %i5 = load i64, ptr %i, align 8, !dbg !35, !tbaa !13
  %call6 = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !35
  %eq = icmp eq i64 %call6, 59, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond7, label %then, label %else, !dbg !35

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !36

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !37, !tbaa !13
  ret i64 %i8, !dbg !37

else:                                             ; preds = %while.body
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !38, !tbaa !13
  %add = add i64 %i9, 1, !dbg !38
  store i64 %add, ptr %i, align 8, !dbg !38, !tbaa !13
  br label %while.cond, !dbg !38
}

define internal i64 @__ffi_caps_substr(i64 %0, i64 %1, i64 %2) !dbg !39 {
entry:
  %s = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %s, align 8, !dbg !36
  %start = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %start, align 8, !dbg !36
  %end = alloca i64, align 8, !dbg !36
  store i64 %2, ptr %end, align 8, !dbg !36
  %out = alloca i64, align 8, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !43, !tbaa !13
    #dbg_declare(ptr %out, !41, !DIExpression(), !44)
  %i = alloca i64, align 8, !dbg !45
  %start1 = load i64, ptr %start, align 8, !dbg !45, !tbaa !13
  store i64 %start1, ptr %i, align 8, !dbg !45, !tbaa !13
    #dbg_declare(ptr %i, !42, !DIExpression(), !46)
  br label %while.cond, !dbg !47

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !47, !tbaa !13
  %end3 = load i64, ptr %end, align 8, !dbg !47, !tbaa !13
  %lt = icmp slt i64 %i2, %end3, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond, label %while.body, label %while.end, !dbg !47

while.body:                                       ; preds = %while.cond
  %out4 = load i64, ptr %out, align 8, !dbg !48, !tbaa !13
  %s5 = load i64, ptr %s, align 8, !dbg !48, !tbaa !13
  %i6 = load i64, ptr %i, align 8, !dbg !48, !tbaa !13
  %call = call i64 @byte_at(i64 %s5, i64 %i6), !dbg !48
  %call7 = call i64 @__ffi_caps_byte_to_str(i64 %call), !dbg !48
  %call8 = call i64 @__vela_string_concat(i64 %out4, i64 %call7), !dbg !48
  store i64 %call8, ptr %out, align 8, !dbg !48, !tbaa !13
  %i9 = load i64, ptr %i, align 8, !dbg !49, !tbaa !13
  %add = add i64 %i9, 1, !dbg !49
  store i64 %add, ptr %i, align 8, !dbg !49, !tbaa !13
  br label %while.cond, !dbg !49

while.end:                                        ; preds = %while.cond
  %out10 = load i64, ptr %out, align 8, !dbg !50, !tbaa !13
  ret i64 %out10, !dbg !50
}

define internal i64 @__ffi_caps_byte_to_str(i64 %0) !dbg !51 {
entry:
  %b = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %b, align 8, !dbg !50
  %b1 = load i64, ptr %b, align 8, !dbg !50, !tbaa !13
  %eq = icmp eq i64 %b1, 95, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !52, !tbaa !13
  %eq3 = icmp eq i64 %b2, 97, !dbg !52
  %eq.i644 = zext i1 %eq3 to i64, !dbg !52
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !52
  br i1 %cond5, label %then6, label %else7, !dbg !52

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !53

else7:                                            ; preds = %merge
  br label %merge8, !dbg !53

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !53, !tbaa !13
  %eq10 = icmp eq i64 %b9, 98, !dbg !53
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !53
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !53
  br i1 %cond12, label %then13, label %else14, !dbg !53

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !54

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !54

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !54, !tbaa !13
  %eq17 = icmp eq i64 %b16, 99, !dbg !54
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !54
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !54
  br i1 %cond19, label %then20, label %else21, !dbg !54

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !55

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !55

merge22:                                          ; preds = %else21
  %b23 = load i64, ptr %b, align 8, !dbg !55, !tbaa !13
  %eq24 = icmp eq i64 %b23, 100, !dbg !55
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !55
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !55
  br i1 %cond26, label %then27, label %else28, !dbg !55

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !56

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !56

merge29:                                          ; preds = %else28
  %b30 = load i64, ptr %b, align 8, !dbg !56, !tbaa !13
  %eq31 = icmp eq i64 %b30, 101, !dbg !56
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !56
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !56
  br i1 %cond33, label %then34, label %else35, !dbg !56

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !57

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !57

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !57, !tbaa !13
  %eq38 = icmp eq i64 %b37, 102, !dbg !57
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !57
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !57
  br i1 %cond40, label %then41, label %else42, !dbg !57

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !58

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !58

merge43:                                          ; preds = %else42
  %b44 = load i64, ptr %b, align 8, !dbg !58, !tbaa !13
  %eq45 = icmp eq i64 %b44, 103, !dbg !58
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !58
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !58
  br i1 %cond47, label %then48, label %else49, !dbg !58

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !59

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !59

merge50:                                          ; preds = %else49
  %b51 = load i64, ptr %b, align 8, !dbg !59, !tbaa !13
  %eq52 = icmp eq i64 %b51, 104, !dbg !59
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !59
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !59
  br i1 %cond54, label %then55, label %else56, !dbg !59

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !60

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !60

merge57:                                          ; preds = %else56
  %b58 = load i64, ptr %b, align 8, !dbg !60, !tbaa !13
  %eq59 = icmp eq i64 %b58, 105, !dbg !60
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !60
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !60
  br i1 %cond61, label %then62, label %else63, !dbg !60

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !61

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !61

merge64:                                          ; preds = %else63
  %b65 = load i64, ptr %b, align 8, !dbg !61, !tbaa !13
  %eq66 = icmp eq i64 %b65, 106, !dbg !61
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !61
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !61
  br i1 %cond68, label %then69, label %else70, !dbg !61

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !62

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !62

merge71:                                          ; preds = %else70
  %b72 = load i64, ptr %b, align 8, !dbg !62, !tbaa !13
  %eq73 = icmp eq i64 %b72, 107, !dbg !62
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !62
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !62
  br i1 %cond75, label %then76, label %else77, !dbg !62

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !63

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !63

merge78:                                          ; preds = %else77
  %b79 = load i64, ptr %b, align 8, !dbg !63, !tbaa !13
  %eq80 = icmp eq i64 %b79, 108, !dbg !63
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !63
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !63
  br i1 %cond82, label %then83, label %else84, !dbg !63

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !64

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !64

merge85:                                          ; preds = %else84
  %b86 = load i64, ptr %b, align 8, !dbg !64, !tbaa !13
  %eq87 = icmp eq i64 %b86, 109, !dbg !64
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !64
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !64
  br i1 %cond89, label %then90, label %else91, !dbg !64

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !65

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !65

merge92:                                          ; preds = %else91
  %b93 = load i64, ptr %b, align 8, !dbg !65, !tbaa !13
  %eq94 = icmp eq i64 %b93, 110, !dbg !65
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !65
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !65
  br i1 %cond96, label %then97, label %else98, !dbg !65

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !66

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !66

merge99:                                          ; preds = %else98
  %b100 = load i64, ptr %b, align 8, !dbg !66, !tbaa !13
  %eq101 = icmp eq i64 %b100, 111, !dbg !66
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !66
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !66
  br i1 %cond103, label %then104, label %else105, !dbg !66

then104:                                          ; preds = %merge99
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !67

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !67

merge106:                                         ; preds = %else105
  %b107 = load i64, ptr %b, align 8, !dbg !67, !tbaa !13
  %eq108 = icmp eq i64 %b107, 112, !dbg !67
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !67
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !67
  br i1 %cond110, label %then111, label %else112, !dbg !67

then111:                                          ; preds = %merge106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !68

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !68

merge113:                                         ; preds = %else112
  %b114 = load i64, ptr %b, align 8, !dbg !68, !tbaa !13
  %eq115 = icmp eq i64 %b114, 113, !dbg !68
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !68
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !68
  br i1 %cond117, label %then118, label %else119, !dbg !68

then118:                                          ; preds = %merge113
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !69

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !69

merge120:                                         ; preds = %else119
  %b121 = load i64, ptr %b, align 8, !dbg !69, !tbaa !13
  %eq122 = icmp eq i64 %b121, 114, !dbg !69
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !69
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !69
  br i1 %cond124, label %then125, label %else126, !dbg !69

then125:                                          ; preds = %merge120
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !70

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !70

merge127:                                         ; preds = %else126
  %b128 = load i64, ptr %b, align 8, !dbg !70, !tbaa !13
  %eq129 = icmp eq i64 %b128, 115, !dbg !70
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !70
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !70
  br i1 %cond131, label %then132, label %else133, !dbg !70

then132:                                          ; preds = %merge127
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !71

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !71

merge134:                                         ; preds = %else133
  %b135 = load i64, ptr %b, align 8, !dbg !71, !tbaa !13
  %eq136 = icmp eq i64 %b135, 116, !dbg !71
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !71
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !71
  br i1 %cond138, label %then139, label %else140, !dbg !71

then139:                                          ; preds = %merge134
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !72

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !72

merge141:                                         ; preds = %else140
  %b142 = load i64, ptr %b, align 8, !dbg !72, !tbaa !13
  %eq143 = icmp eq i64 %b142, 117, !dbg !72
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !72
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !72
  br i1 %cond145, label %then146, label %else147, !dbg !72

then146:                                          ; preds = %merge141
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !73

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !73

merge148:                                         ; preds = %else147
  %b149 = load i64, ptr %b, align 8, !dbg !73, !tbaa !13
  %eq150 = icmp eq i64 %b149, 118, !dbg !73
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !73
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !73
  br i1 %cond152, label %then153, label %else154, !dbg !73

then153:                                          ; preds = %merge148
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !74

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !74

merge155:                                         ; preds = %else154
  %b156 = load i64, ptr %b, align 8, !dbg !74, !tbaa !13
  %eq157 = icmp eq i64 %b156, 119, !dbg !74
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !74
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !74
  br i1 %cond159, label %then160, label %else161, !dbg !74

then160:                                          ; preds = %merge155
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !75

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !75

merge162:                                         ; preds = %else161
  %b163 = load i64, ptr %b, align 8, !dbg !75, !tbaa !13
  %eq164 = icmp eq i64 %b163, 120, !dbg !75
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !75
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !75
  br i1 %cond166, label %then167, label %else168, !dbg !75

then167:                                          ; preds = %merge162
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !76

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !76

merge169:                                         ; preds = %else168
  %b170 = load i64, ptr %b, align 8, !dbg !76, !tbaa !13
  %eq171 = icmp eq i64 %b170, 121, !dbg !76
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !76
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !76
  br i1 %cond173, label %then174, label %else175, !dbg !76

then174:                                          ; preds = %merge169
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !77

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !77

merge176:                                         ; preds = %else175
  %b177 = load i64, ptr %b, align 8, !dbg !77, !tbaa !13
  %eq178 = icmp eq i64 %b177, 122, !dbg !77
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !77
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !77
  br i1 %cond180, label %then181, label %else182, !dbg !77

then181:                                          ; preds = %merge176
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !78

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !78

merge183:                                         ; preds = %else182
  %b184 = load i64, ptr %b, align 8, !dbg !78, !tbaa !13
  %eq185 = icmp eq i64 %b184, 48, !dbg !78
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !78
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !78
  br i1 %cond187, label %then188, label %else189, !dbg !78

then188:                                          ; preds = %merge183
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !79

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !79

merge190:                                         ; preds = %else189
  %b191 = load i64, ptr %b, align 8, !dbg !79, !tbaa !13
  %eq192 = icmp eq i64 %b191, 49, !dbg !79
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !79
  %cond194 = trunc i64 %eq.i64193 to i1, !dbg !79
  br i1 %cond194, label %then195, label %else196, !dbg !79

then195:                                          ; preds = %merge190
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !80

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !80

merge197:                                         ; preds = %else196
  %b198 = load i64, ptr %b, align 8, !dbg !80, !tbaa !13
  %eq199 = icmp eq i64 %b198, 50, !dbg !80
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !80
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !80
  br i1 %cond201, label %then202, label %else203, !dbg !80

then202:                                          ; preds = %merge197
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !81

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !81

merge204:                                         ; preds = %else203
  %b205 = load i64, ptr %b, align 8, !dbg !81, !tbaa !13
  %eq206 = icmp eq i64 %b205, 51, !dbg !81
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !81
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !81
  br i1 %cond208, label %then209, label %else210, !dbg !81

then209:                                          ; preds = %merge204
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !82

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !82

merge211:                                         ; preds = %else210
  %b212 = load i64, ptr %b, align 8, !dbg !82, !tbaa !13
  %eq213 = icmp eq i64 %b212, 52, !dbg !82
  %eq.i64214 = zext i1 %eq213 to i64, !dbg !82
  %cond215 = trunc i64 %eq.i64214 to i1, !dbg !82
  br i1 %cond215, label %then216, label %else217, !dbg !82

then216:                                          ; preds = %merge211
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !83

else217:                                          ; preds = %merge211
  br label %merge218, !dbg !83

merge218:                                         ; preds = %else217
  %b219 = load i64, ptr %b, align 8, !dbg !83, !tbaa !13
  %eq220 = icmp eq i64 %b219, 53, !dbg !83
  %eq.i64221 = zext i1 %eq220 to i64, !dbg !83
  %cond222 = trunc i64 %eq.i64221 to i1, !dbg !83
  br i1 %cond222, label %then223, label %else224, !dbg !83

then223:                                          ; preds = %merge218
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !84

else224:                                          ; preds = %merge218
  br label %merge225, !dbg !84

merge225:                                         ; preds = %else224
  %b226 = load i64, ptr %b, align 8, !dbg !84, !tbaa !13
  %eq227 = icmp eq i64 %b226, 54, !dbg !84
  %eq.i64228 = zext i1 %eq227 to i64, !dbg !84
  %cond229 = trunc i64 %eq.i64228 to i1, !dbg !84
  br i1 %cond229, label %then230, label %else231, !dbg !84

then230:                                          ; preds = %merge225
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !85

else231:                                          ; preds = %merge225
  br label %merge232, !dbg !85

merge232:                                         ; preds = %else231
  %b233 = load i64, ptr %b, align 8, !dbg !85, !tbaa !13
  %eq234 = icmp eq i64 %b233, 55, !dbg !85
  %eq.i64235 = zext i1 %eq234 to i64, !dbg !85
  %cond236 = trunc i64 %eq.i64235 to i1, !dbg !85
  br i1 %cond236, label %then237, label %else238, !dbg !85

then237:                                          ; preds = %merge232
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !86

else238:                                          ; preds = %merge232
  br label %merge239, !dbg !86

merge239:                                         ; preds = %else238
  %b240 = load i64, ptr %b, align 8, !dbg !86, !tbaa !13
  %eq241 = icmp eq i64 %b240, 56, !dbg !86
  %eq.i64242 = zext i1 %eq241 to i64, !dbg !86
  %cond243 = trunc i64 %eq.i64242 to i1, !dbg !86
  br i1 %cond243, label %then244, label %else245, !dbg !86

then244:                                          ; preds = %merge239
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !87

else245:                                          ; preds = %merge239
  br label %merge246, !dbg !87

merge246:                                         ; preds = %else245
  %b247 = load i64, ptr %b, align 8, !dbg !87, !tbaa !13
  %eq248 = icmp eq i64 %b247, 57, !dbg !87
  %eq.i64249 = zext i1 %eq248 to i64, !dbg !87
  %cond250 = trunc i64 %eq.i64249 to i1, !dbg !87
  br i1 %cond250, label %then251, label %else252, !dbg !87

then251:                                          ; preds = %merge246
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !88

else252:                                          ; preds = %merge246
  br label %merge253, !dbg !88

merge253:                                         ; preds = %else252
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !89
}

define i64 @decode_capabilities_encoded(i64 %0) !dbg !90 {
entry:
  %encoded = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %encoded, align 8, !dbg !89
  %out = alloca i64, align 8, !dbg !97
  %call = call i64 @__ffi_caps_default_decoded(), !dbg !97
  store i64 %call, ptr %out, align 8, !dbg !97, !tbaa !13
    #dbg_declare(ptr %out, !92, !DIExpression(), !98)
  %encoded1 = load i64, ptr %encoded, align 8, !dbg !97, !tbaa !13
  %call2 = call i64 @__ffi_str_starts_with(i64 %encoded1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !97
  %eq = icmp eq i64 %call2, 0, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  %out3 = load i64, ptr %out, align 8, !dbg !99, !tbaa !13
  ret i64 %out3, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %pos = alloca i64, align 8, !dbg !100
  store i64 13, ptr %pos, align 8, !dbg !100, !tbaa !13
    #dbg_declare(ptr %pos, !93, !DIExpression(), !101)
  %encoded4 = load i64, ptr %encoded, align 8, !dbg !100, !tbaa !13
  %pos5 = load i64, ptr %pos, align 8, !dbg !100, !tbaa !13
  %call6 = call i64 @__ffi_caps_match_lit(i64 %encoded4, i64 %pos5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !100
  %eq7 = icmp eq i64 %call6, 0, !dbg !100
  %eq.i648 = zext i1 %eq7 to i64, !dbg !100
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !100
  br i1 %cond9, label %then10, label %else11, !dbg !100

then10:                                           ; preds = %merge
  %out13 = load i64, ptr %out, align 8, !dbg !102, !tbaa !13
  ret i64 %out13, !dbg !102

else11:                                           ; preds = %merge
  br label %merge12, !dbg !102

merge12:                                          ; preds = %else11
  %pos14 = load i64, ptr %pos, align 8, !dbg !103, !tbaa !13
  %add = add i64 %pos14, 8, !dbg !103
  store i64 %add, ptr %pos, align 8, !dbg !103, !tbaa !13
  %seg_end = alloca i64, align 8, !dbg !104
  %encoded15 = load i64, ptr %encoded, align 8, !dbg !104, !tbaa !13
  %pos16 = load i64, ptr %pos, align 8, !dbg !104, !tbaa !13
  %call17 = call i64 @__ffi_caps_find_semi(i64 %encoded15, i64 %pos16), !dbg !104
  store i64 %call17, ptr %seg_end, align 8, !dbg !104, !tbaa !13
    #dbg_declare(ptr %seg_end, !94, !DIExpression(), !105)
  %encoded18 = load i64, ptr %encoded, align 8, !dbg !106, !tbaa !13
  %pos19 = load i64, ptr %pos, align 8, !dbg !106, !tbaa !13
  %seg_end20 = load i64, ptr %seg_end, align 8, !dbg !106, !tbaa !13
  %call21 = call i64 @__ffi_caps_substr(i64 %encoded18, i64 %pos19, i64 %seg_end20), !dbg !106
  %profile = alloca i64, align 8, !dbg !106
  store i64 %call21, ptr %profile, align 8, !dbg !106
    #dbg_declare(ptr %profile, !95, !DIExpression(), !107)
  %call22 = call i64 @strlen(i64 %call21), !dbg !106
  %eq23 = icmp eq i64 %call22, 0, !dbg !106
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !106
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !106
  br i1 %cond25, label %then26, label %else27, !dbg !106

then26:                                           ; preds = %merge12
  %out29 = load i64, ptr %out, align 8, !dbg !108, !tbaa !13
  ret i64 %out29, !dbg !108

else27:                                           ; preds = %merge12
  br label %merge28, !dbg !108

merge28:                                          ; preds = %else27
  %seg_end30 = load i64, ptr %seg_end, align 8, !dbg !109, !tbaa !13
  %add31 = add i64 %seg_end30, 1, !dbg !109
  store i64 %add31, ptr %pos, align 8, !dbg !109, !tbaa !13
  %encoded32 = load i64, ptr %encoded, align 8, !dbg !109, !tbaa !13
  %pos33 = load i64, ptr %pos, align 8, !dbg !109, !tbaa !13
  %call34 = call i64 @__ffi_caps_match_lit(i64 %encoded32, i64 %pos33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !109
  %eq35 = icmp eq i64 %call34, 0, !dbg !109
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !109
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !109
  br i1 %cond37, label %then38, label %else39, !dbg !109

then38:                                           ; preds = %merge28
  %out41 = load i64, ptr %out, align 8, !dbg !110, !tbaa !13
  ret i64 %out41, !dbg !110

else39:                                           ; preds = %merge28
  br label %merge40, !dbg !110

merge40:                                          ; preds = %else39
  %pos42 = load i64, ptr %pos, align 8, !dbg !111, !tbaa !13
  %add43 = add i64 %pos42, 4, !dbg !111
  store i64 %add43, ptr %pos, align 8, !dbg !111, !tbaa !13
  %encoded44 = load i64, ptr %encoded, align 8, !dbg !112, !tbaa !13
  %pos45 = load i64, ptr %pos, align 8, !dbg !112, !tbaa !13
  %call46 = call i64 @__ffi_caps_find_semi(i64 %encoded44, i64 %pos45), !dbg !112
  store i64 %call46, ptr %seg_end, align 8, !dbg !112, !tbaa !13
  %seg_end47 = load i64, ptr %seg_end, align 8, !dbg !112, !tbaa !13
  %encoded48 = load i64, ptr %encoded, align 8, !dbg !112, !tbaa !13
  %call49 = call i64 @strlen(i64 %encoded48), !dbg !112
  %ne = icmp ne i64 %seg_end47, %call49, !dbg !112
  %ne.i64 = zext i1 %ne to i64, !dbg !112
  %cond50 = trunc i64 %ne.i64 to i1, !dbg !112
  br i1 %cond50, label %then51, label %else52, !dbg !112

then51:                                           ; preds = %merge40
  %out54 = load i64, ptr %out, align 8, !dbg !113, !tbaa !13
  ret i64 %out54, !dbg !113

else52:                                           ; preds = %merge40
  br label %merge53, !dbg !113

merge53:                                          ; preds = %else52
  %encoded55 = load i64, ptr %encoded, align 8, !dbg !114, !tbaa !13
  %pos56 = load i64, ptr %pos, align 8, !dbg !114, !tbaa !13
  %seg_end57 = load i64, ptr %seg_end, align 8, !dbg !114, !tbaa !13
  %call58 = call i64 @__ffi_caps_substr(i64 %encoded55, i64 %pos56, i64 %seg_end57), !dbg !114
  %onv = alloca i64, align 8, !dbg !114
  store i64 %call58, ptr %onv, align 8, !dbg !114
    #dbg_declare(ptr %onv, !96, !DIExpression(), !115)
  %call59 = call i64 @str_eq(i64 %call58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !114
  %eq60 = icmp eq i64 %call59, 0, !dbg !114
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !114
  %and.l = trunc i64 %eq.i6461 to i1, !dbg !114
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !114

and.rhs:                                          ; preds = %merge53
  %call62 = call i64 @str_eq(i64 %call58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !114
  %eq63 = icmp eq i64 %call62, 0, !dbg !114
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !114
  %and.r = trunc i64 %eq.i6464 to i1, !dbg !114
  br label %and.merge, !dbg !114

and.merge:                                        ; preds = %and.rhs, %merge53
  %and = phi i64 [ 0, %merge53 ], [ %eq.i6464, %and.rhs ], !dbg !114
  %cond65 = trunc i64 %and to i1, !dbg !114
  br i1 %cond65, label %then66, label %else67, !dbg !114

then66:                                           ; preds = %and.merge
  %out69 = load i64, ptr %out, align 8, !dbg !116, !tbaa !13
  ret i64 %out69, !dbg !116

else67:                                           ; preds = %and.merge
  br label %merge68, !dbg !116

merge68:                                          ; preds = %else67
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !117
  store i64 1, ptr %field, align 8, !dbg !117
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !117
  store i64 %call21, ptr %field70, align 8, !dbg !117
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !117
  store i64 %call58, ptr %field71, align 8, !dbg !117
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !117
  ret i64 %struct.i64, !dbg !117
}

declare i64 @str_eq(i64, i64)

define i64 @__ffi_validate_capabilities_encoded(i64 %0) !dbg !118 {
entry:
  %encoded = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %encoded, align 8, !dbg !117
  %encoded1 = load i64, ptr %encoded, align 8, !dbg !121, !tbaa !13
  %call = call i64 @decode_capabilities_encoded(i64 %encoded1), !dbg !121
  %d = alloca i64, align 8, !dbg !121
  store i64 %call, ptr %d, align 8, !dbg !121
    #dbg_declare(ptr %d, !120, !DIExpression(), !122)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %ok = load i64, ptr %field, align 8, !dbg !123
  ret i64 %ok, !dbg !123
}

define i64 @__ffi_caps_is_trap_mode(i64 %0) !dbg !124 {
entry:
  %encoded = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %encoded, align 8, !dbg !123
  %encoded1 = load i64, ptr %encoded, align 8, !dbg !127, !tbaa !13
  %call = call i64 @decode_capabilities_encoded(i64 %encoded1), !dbg !127
  %d = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %d, align 8, !dbg !127
    #dbg_declare(ptr %d, !126, !DIExpression(), !128)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !127
  %ok = load i64, ptr %field, align 8, !dbg !127
  %eq = icmp eq i64 %ok, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 0, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %call to ptr, !dbg !130
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 2, !dbg !130
  %on_violation = load i64, ptr %field3, align 8, !dbg !130
  %call4 = call i64 @str_eq(i64 %on_violation, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !130
  ret i64 %call4, !dbg !130
}

define i64 @type_is_result_with_sandbox_violation(i64 %0) !dbg !131 {
entry:
  %t = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %t, align 8, !dbg !130
  %t1 = load i64, ptr %t, align 8, !dbg !130, !tbaa !13
  %match.res = alloca i64, align 8, !dbg !130
  store i64 0, ptr %match.res, align 8, !dbg !130
  %tag = and i64 %t1, 255, !dbg !130
  %match.cmp = icmp eq i64 %tag, 1, !dbg !130
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !130

match.end:                                        ; preds = %match.end11
  %match.val20 = load i64, ptr %match.res, align 8, !dbg !138
  ret i64 %match.val20, !dbg !138

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !130
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !139
  %gname = alloca i64, align 8, !dbg !139
  store i64 %call, ptr %gname, align 8, !dbg !139
    #dbg_declare(ptr %gname, !133, !DIExpression(), !140)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !139
  %eq = icmp eq i64 %call2, 0, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  %cond = trunc i64 %eq.i64 to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

match.next:                                       ; preds = %entry
  br label %match.arm19, !dbg !141

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !142

else:                                             ; preds = %match.arm
  br label %merge, !dbg !142

merge:                                            ; preds = %else
  %call3 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !143
  %targs = alloca i64, align 8, !dbg !143
  store i64 %call3, ptr %targs, align 8, !dbg !143
    #dbg_declare(ptr %targs, !134, !DIExpression(), !144)
  %call4 = call i64 @List.len(i64 %call3), !dbg !145
  %tcount = alloca i64, align 8, !dbg !145
  store i64 %call4, ptr %tcount, align 8, !dbg !145
    #dbg_declare(ptr %tcount, !135, !DIExpression(), !146)
  %ne = icmp ne i64 %call4, 2, !dbg !145
  %ne.i64 = zext i1 %ne to i64, !dbg !145
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !145
  br i1 %cond5, label %then6, label %else7, !dbg !145

then6:                                            ; preds = %merge
  ret i64 0, !dbg !147

else7:                                            ; preds = %merge
  br label %merge8, !dbg !147

merge8:                                           ; preds = %else7
  %idx = call i64 @List.__index(i64 %call3, i64 1), !dbg !148
  %second = alloca i64, align 8, !dbg !148
  store i64 %idx, ptr %second, align 8, !dbg !148
    #dbg_declare(ptr %second, !136, !DIExpression(), !149)
  %match.res9 = alloca i64, align 8, !dbg !148
  store i64 0, ptr %match.res9, align 8, !dbg !148
  %tag10 = and i64 %idx, 255, !dbg !148
  %match.cmp13 = icmp eq i64 %tag10, 0, !dbg !148
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !148

match.end11:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res9, align 8, !dbg !141
  store i64 %match.val, ptr %match.res, align 8, !dbg !141
  br label %match.end, !dbg !141

match.arm12:                                      ; preds = %merge8
  %payload15 = ashr i64 %idx, 8, !dbg !148
  %call16 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload15), !dbg !150
  %nname = alloca i64, align 8, !dbg !150
  store i64 %call16, ptr %nname, align 8, !dbg !150
    #dbg_declare(ptr %nname, !137, !DIExpression(), !151)
  %call17 = call i64 @str_eq(i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !152
  ret i64 %call17, !dbg !152

match.next14:                                     ; preds = %merge8
  br label %match.arm18, !dbg !152

match.arm18:                                      ; preds = %match.next14
  ret i64 0, !dbg !141

match.arm19:                                      ; preds = %match.next
  ret i64 0, !dbg !138
}

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

define i64 @Checker.checker_capabilities_encoded_for_fn(i64 %0, i64 %1) !dbg !153 {
entry:
  %self = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %self, align 8, !dbg !138
  %fname = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %fname, align 8, !dbg !138
  %self1 = load i64, ptr %self, align 8, !dbg !156, !tbaa !13
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !156
  %capabilities_foreign_fns = load i64, ptr %field, align 8, !dbg !156
  %fname2 = load i64, ptr %fname, align 8, !dbg !156, !tbaa !13
  %call = call i64 @Map.get(i64 %capabilities_foreign_fns, i64 %fname2), !dbg !156
  %r = alloca i64, align 8, !dbg !156
  store i64 %call, ptr %r, align 8, !dbg !156
    #dbg_declare(ptr %r, !155, !DIExpression(), !157)
  %match.res = alloca i64, align 8, !dbg !156
  store i64 0, ptr %match.res, align 8, !dbg !156
  %tag = and i64 %call, 255, !dbg !156
  %tag.val = call i64 @Option.Some(), !dbg !156
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !156
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !156

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !158
  ret i64 %match.val, !dbg !158

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !156
  ret i64 %payload, !dbg !159

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !159
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !159
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !159

match.arm3:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !158
}

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/ffi_capabilities.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__ffi_caps_default_decoded", linkageName: "__ffi_caps_default_decoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 41, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "__ffi_caps_match_lit", linkageName: "__ffi_caps_match_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "sn", scope: !6, file: !1, line: 54, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "ln", scope: !6, file: !1, line: 55, type: !9)
!11 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 57, type: !9)
!12 = !DILocation(line: 54, column: 5, scope: !6)
!13 = !{!14, !14, i64 0}
!14 = !{!"vela_i64", !15, i64 0}
!15 = !{!"omnipotent_char", !16, i64 0}
!16 = !{!"Vela TBAA"}
!17 = !DILocation(line: 54, scope: !6)
!18 = !DILocation(line: 55, column: 5, scope: !6)
!19 = !DILocation(line: 55, scope: !6)
!20 = !DILocation(line: 56, column: 26, scope: !6)
!21 = !DILocation(line: 57, column: 5, scope: !6)
!22 = !DILocation(line: 57, scope: !6)
!23 = !DILocation(line: 58, column: 5, scope: !6)
!24 = !DILocation(line: 62, column: 5, scope: !6)
!25 = !DILocation(line: 59, column: 55, scope: !6)
!26 = !DILocation(line: 60, column: 11, scope: !6)
!27 = distinct !DISubprogram(name: "__ffi_caps_find_semi", linkageName: "__ffi_caps_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30}
!29 = !DILocalVariable(name: "sn", scope: !27, file: !1, line: 67, type: !9)
!30 = !DILocalVariable(name: "i", scope: !27, file: !1, line: 68, type: !9)
!31 = !DILocation(line: 67, column: 5, scope: !27)
!32 = !DILocation(line: 67, scope: !27)
!33 = !DILocation(line: 68, column: 5, scope: !27)
!34 = !DILocation(line: 68, scope: !27)
!35 = !DILocation(line: 69, column: 5, scope: !27)
!36 = !DILocation(line: 73, column: 5, scope: !27)
!37 = !DILocation(line: 70, column: 34, scope: !27)
!38 = !DILocation(line: 71, column: 11, scope: !27)
!39 = distinct !DISubprogram(name: "__ffi_caps_substr", linkageName: "__ffi_caps_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42}
!41 = !DILocalVariable(name: "out", scope: !39, file: !1, line: 78, type: !9)
!42 = !DILocalVariable(name: "i", scope: !39, file: !1, line: 79, type: !9)
!43 = !DILocation(line: 78, column: 5, scope: !39)
!44 = !DILocation(line: 78, scope: !39)
!45 = !DILocation(line: 79, column: 5, scope: !39)
!46 = !DILocation(line: 79, scope: !39)
!47 = !DILocation(line: 80, column: 5, scope: !39)
!48 = !DILocation(line: 81, column: 13, scope: !39)
!49 = !DILocation(line: 82, column: 11, scope: !39)
!50 = !DILocation(line: 84, column: 5, scope: !39)
!51 = distinct !DISubprogram(name: "__ffi_caps_byte_to_str", linkageName: "__ffi_caps_byte_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 90, column: 18, scope: !51)
!53 = !DILocation(line: 91, column: 18, scope: !51)
!54 = !DILocation(line: 92, column: 18, scope: !51)
!55 = !DILocation(line: 93, column: 18, scope: !51)
!56 = !DILocation(line: 94, column: 19, scope: !51)
!57 = !DILocation(line: 95, column: 19, scope: !51)
!58 = !DILocation(line: 96, column: 19, scope: !51)
!59 = !DILocation(line: 97, column: 19, scope: !51)
!60 = !DILocation(line: 98, column: 19, scope: !51)
!61 = !DILocation(line: 99, column: 19, scope: !51)
!62 = !DILocation(line: 100, column: 19, scope: !51)
!63 = !DILocation(line: 101, column: 19, scope: !51)
!64 = !DILocation(line: 102, column: 19, scope: !51)
!65 = !DILocation(line: 103, column: 19, scope: !51)
!66 = !DILocation(line: 104, column: 19, scope: !51)
!67 = !DILocation(line: 105, column: 19, scope: !51)
!68 = !DILocation(line: 106, column: 19, scope: !51)
!69 = !DILocation(line: 107, column: 19, scope: !51)
!70 = !DILocation(line: 108, column: 19, scope: !51)
!71 = !DILocation(line: 109, column: 19, scope: !51)
!72 = !DILocation(line: 110, column: 19, scope: !51)
!73 = !DILocation(line: 111, column: 19, scope: !51)
!74 = !DILocation(line: 112, column: 19, scope: !51)
!75 = !DILocation(line: 113, column: 19, scope: !51)
!76 = !DILocation(line: 114, column: 19, scope: !51)
!77 = !DILocation(line: 115, column: 19, scope: !51)
!78 = !DILocation(line: 116, column: 19, scope: !51)
!79 = !DILocation(line: 117, column: 18, scope: !51)
!80 = !DILocation(line: 118, column: 18, scope: !51)
!81 = !DILocation(line: 119, column: 18, scope: !51)
!82 = !DILocation(line: 120, column: 18, scope: !51)
!83 = !DILocation(line: 121, column: 18, scope: !51)
!84 = !DILocation(line: 122, column: 18, scope: !51)
!85 = !DILocation(line: 123, column: 18, scope: !51)
!86 = !DILocation(line: 124, column: 18, scope: !51)
!87 = !DILocation(line: 125, column: 18, scope: !51)
!88 = !DILocation(line: 126, column: 18, scope: !51)
!89 = !DILocation(line: 127, column: 5, scope: !51)
!90 = distinct !DISubprogram(name: "decode_capabilities_encoded", linkageName: "decode_capabilities_encoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96}
!92 = !DILocalVariable(name: "out", scope: !90, file: !1, line: 137, type: !9)
!93 = !DILocalVariable(name: "pos", scope: !90, file: !1, line: 142, type: !9)
!94 = !DILocalVariable(name: "seg_end", scope: !90, file: !1, line: 147, type: !9)
!95 = !DILocalVariable(name: "profile", scope: !90, file: !1, line: 148, type: !9)
!96 = !DILocalVariable(name: "onv", scope: !90, file: !1, line: 157, type: !9)
!97 = !DILocation(line: 137, column: 5, scope: !90)
!98 = !DILocation(line: 137, scope: !90)
!99 = !DILocation(line: 139, column: 9, scope: !90)
!100 = !DILocation(line: 142, column: 5, scope: !90)
!101 = !DILocation(line: 142, scope: !90)
!102 = !DILocation(line: 145, column: 66, scope: !90)
!103 = !DILocation(line: 146, column: 9, scope: !90)
!104 = !DILocation(line: 147, column: 5, scope: !90)
!105 = !DILocation(line: 147, scope: !90)
!106 = !DILocation(line: 148, column: 5, scope: !90)
!107 = !DILocation(line: 148, scope: !90)
!108 = !DILocation(line: 149, column: 31, scope: !90)
!109 = !DILocation(line: 150, column: 9, scope: !90)
!110 = !DILocation(line: 153, column: 62, scope: !90)
!111 = !DILocation(line: 154, column: 9, scope: !90)
!112 = !DILocation(line: 155, column: 13, scope: !90)
!113 = !DILocation(line: 156, column: 37, scope: !90)
!114 = !DILocation(line: 157, column: 5, scope: !90)
!115 = !DILocation(line: 157, scope: !90)
!116 = !DILocation(line: 159, column: 9, scope: !90)
!117 = !DILocation(line: 162, column: 5, scope: !90)
!118 = distinct !DISubprogram(name: "__ffi_validate_capabilities_encoded", linkageName: "__ffi_validate_capabilities_encoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120}
!120 = !DILocalVariable(name: "d", scope: !118, file: !1, line: 172, type: !9)
!121 = !DILocation(line: 172, column: 5, scope: !118)
!122 = !DILocation(line: 172, scope: !118)
!123 = !DILocation(line: 173, column: 5, scope: !118)
!124 = distinct !DISubprogram(name: "__ffi_caps_is_trap_mode", linkageName: "__ffi_caps_is_trap_mode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126}
!126 = !DILocalVariable(name: "d", scope: !124, file: !1, line: 180, type: !9)
!127 = !DILocation(line: 180, column: 5, scope: !124)
!128 = !DILocation(line: 180, scope: !124)
!129 = !DILocation(line: 181, column: 24, scope: !124)
!130 = !DILocation(line: 182, column: 5, scope: !124)
!131 = distinct !DISubprogram(name: "type_is_result_with_sandbox_violation", linkageName: "type_is_result_with_sandbox_violation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134, !135, !136, !137}
!133 = !DILocalVariable(name: "gname", scope: !131, file: !1, line: 195, type: !9)
!134 = !DILocalVariable(name: "targs", scope: !131, file: !1, line: 197, type: !9)
!135 = !DILocalVariable(name: "tcount", scope: !131, file: !1, line: 198, type: !9)
!136 = !DILocalVariable(name: "second", scope: !131, file: !1, line: 200, type: !9)
!137 = !DILocalVariable(name: "nname", scope: !131, file: !1, line: 203, type: !9)
!138 = !DILocation(line: 209, column: 16, scope: !131)
!139 = !DILocation(line: 195, column: 13, scope: !131)
!140 = !DILocation(line: 195, scope: !131)
!141 = !DILocation(line: 206, column: 24, scope: !131)
!142 = !DILocation(line: 196, column: 51, scope: !131)
!143 = !DILocation(line: 197, column: 13, scope: !131)
!144 = !DILocation(line: 197, scope: !131)
!145 = !DILocation(line: 198, column: 13, scope: !131)
!146 = !DILocation(line: 198, scope: !131)
!147 = !DILocation(line: 199, column: 30, scope: !131)
!148 = !DILocation(line: 200, column: 13, scope: !131)
!149 = !DILocation(line: 200, scope: !131)
!150 = !DILocation(line: 203, column: 21, scope: !131)
!151 = !DILocation(line: 203, scope: !131)
!152 = !DILocation(line: 204, column: 21, scope: !131)
!153 = distinct !DISubprogram(name: "Checker.checker_capabilities_encoded_for_fn", linkageName: "Checker.checker_capabilities_encoded_for_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155}
!155 = !DILocalVariable(name: "r", scope: !153, file: !1, line: 223, type: !9)
!156 = !DILocation(line: 223, column: 9, scope: !153)
!157 = !DILocation(line: 223, scope: !153)
!158 = !DILocation(line: 226, column: 30, scope: !153)
!159 = !DILocation(line: 225, column: 33, scope: !153)
