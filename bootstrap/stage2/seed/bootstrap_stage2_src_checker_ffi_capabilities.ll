; ModuleID = 'bootstrap/stage2/src/checker/ffi_capabilities.vl'
source_filename = "bootstrap/stage2/src/checker/ffi_capabilities.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }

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

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i1 @__ffi_str_starts_with(ptr, ptr)

define i64 @CapabilitiesConfigDecoded.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @CapabilitiesConfigDecoded.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilitiesConfigDecoded.__field_get_profile(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %profile = load i64, ptr %f.ptr, align 8
  ret i64 %profile
}

define i64 @CapabilitiesConfigDecoded.__field_set_profile(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilitiesConfigDecoded.__field_get_on_violation(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %on_violation = load i64, ptr %f.ptr, align 8
  ret i64 %on_violation
}

define i64 @CapabilitiesConfigDecoded.__field_set_on_violation(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal ptr @__ffi_caps_default_decoded() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define internal i1 @__ffi_caps_match_lit(ptr %0, i64 %1, ptr %2) !dbg !6 {
entry:
  %s = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %s, align 8, !dbg !5
  %start = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %start, align 8, !dbg !5
  %lit = alloca ptr, align 8, !dbg !5
  store ptr %2, ptr %lit, align 8, !dbg !5
  %s1 = load ptr, ptr %s, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !12
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !12
  %call = call i64 @strlen(ptr %a.ptr), !dbg !12
  %sn = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %sn, align 8, !dbg !12
    #dbg_declare(ptr %sn, !8, !DIExpression(), !13)
  %lit2 = load ptr, ptr %lit, align 8, !dbg !14
  %v.i643 = ptrtoint ptr %lit2 to i64, !dbg !14
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !14
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !14
  %ln = alloca i64, align 8, !dbg !14
  store i64 %call5, ptr %ln, align 8, !dbg !14
    #dbg_declare(ptr %ln, !10, !DIExpression(), !15)
  %start6 = load i64, ptr %start, align 8, !dbg !14
  %add = add i64 %start6, %call5, !dbg !14
  %gt = icmp sgt i64 %add, %call, !dbg !14
  %gt.i64 = zext i1 %gt to i64, !dbg !14
  %cond = trunc i64 %gt.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i1 false, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17
    #dbg_declare(ptr %i, !11, !DIExpression(), !18)
  br label %while.cond, !dbg !19

while.cond:                                       ; preds = %merge24, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !19
  %lt = icmp slt i64 %i7, %call5, !dbg !19
  %lt.i64 = zext i1 %lt to i64, !dbg !19
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !19
  br i1 %cond8, label %while.body, label %while.end, !dbg !19

while.body:                                       ; preds = %while.cond
  %s9 = load ptr, ptr %s, align 8, !dbg !19
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !19
  %start11 = load i64, ptr %start, align 8, !dbg !19
  %i12 = load i64, ptr %i, align 8, !dbg !19
  %add13 = add i64 %start11, %i12, !dbg !19
  %a.ptr14 = inttoptr i64 %v.i6410 to ptr, !dbg !19
  %call15 = call i64 @byte_at(ptr %a.ptr14, i64 %add13), !dbg !19
  %lit16 = load ptr, ptr %lit, align 8, !dbg !19
  %v.i6417 = ptrtoint ptr %lit16 to i64, !dbg !19
  %i18 = load i64, ptr %i, align 8, !dbg !19
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !19
  %call20 = call i64 @byte_at(ptr %a.ptr19, i64 %i18), !dbg !19
  %ne = icmp ne i64 %call15, %call20, !dbg !19
  %ne.i64 = zext i1 %ne to i64, !dbg !19
  %cond21 = trunc i64 %ne.i64 to i1, !dbg !19
  br i1 %cond21, label %then22, label %else23, !dbg !19

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !20

then22:                                           ; preds = %while.body
  ret i1 false, !dbg !21

else23:                                           ; preds = %while.body
  br label %merge24, !dbg !21

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !22
  %add26 = add i64 %i25, 1, !dbg !22
  store i64 %add26, ptr %i, align 8, !dbg !22
  br label %while.cond, !dbg !22
}

define internal i64 @__ffi_caps_find_semi(ptr %0, i64 %1) !dbg !23 {
entry:
  %s = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %s, align 8, !dbg !20
  %start = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %start, align 8, !dbg !20
  %s1 = load ptr, ptr %s, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !27
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !27
  %call = call i64 @strlen(ptr %a.ptr), !dbg !27
  %sn = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %sn, align 8, !dbg !27
    #dbg_declare(ptr %sn, !25, !DIExpression(), !28)
  %i = alloca i64, align 8, !dbg !29
  %start2 = load i64, ptr %start, align 8, !dbg !29
  store i64 %start2, ptr %i, align 8, !dbg !29
    #dbg_declare(ptr %i, !26, !DIExpression(), !30)
  br label %while.cond, !dbg !31

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !31
  %lt = icmp slt i64 %i3, %call, !dbg !31
  %lt.i64 = zext i1 %lt to i64, !dbg !31
  %cond = trunc i64 %lt.i64 to i1, !dbg !31
  br i1 %cond, label %while.body, label %while.end, !dbg !31

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !31
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !31
  %i6 = load i64, ptr %i, align 8, !dbg !31
  %a.ptr7 = inttoptr i64 %v.i645 to ptr, !dbg !31
  %call8 = call i64 @byte_at(ptr %a.ptr7, i64 %i6), !dbg !31
  %eq = icmp eq i64 %call8, 59, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond9, label %then, label %else, !dbg !31

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !32

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !33
  ret i64 %i10, !dbg !33

else:                                             ; preds = %while.body
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !34
  %add = add i64 %i11, 1, !dbg !34
  store i64 %add, ptr %i, align 8, !dbg !34
  br label %while.cond, !dbg !34
}

define internal ptr @__ffi_caps_substr(ptr %0, i64 %1, i64 %2) !dbg !35 {
entry:
  %s = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %s, align 8, !dbg !32
  %start = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %start, align 8, !dbg !32
  %end = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %end, align 8, !dbg !32
  %out = alloca ptr, align 8, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !39
    #dbg_declare(ptr %out, !37, !DIExpression(), !40)
  %i = alloca i64, align 8, !dbg !41
  %start1 = load i64, ptr %start, align 8, !dbg !41
  store i64 %start1, ptr %i, align 8, !dbg !41
    #dbg_declare(ptr %i, !38, !DIExpression(), !42)
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !43
  %end3 = load i64, ptr %end, align 8, !dbg !43
  %lt = icmp slt i64 %i2, %end3, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %out4 = load ptr, ptr %out, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %out4 to i64, !dbg !44
  %s5 = load ptr, ptr %s, align 8, !dbg !44
  %v.i646 = ptrtoint ptr %s5 to i64, !dbg !44
  %i7 = load i64, ptr %i, align 8, !dbg !44
  %a.ptr = inttoptr i64 %v.i646 to ptr, !dbg !44
  %call = call i64 @byte_at(ptr %a.ptr, i64 %i7), !dbg !44
  %call8 = call ptr @__ffi_caps_byte_to_str(i64 %call), !dbg !44
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !44
  %a.ptr9 = inttoptr i64 %v.i64 to ptr, !dbg !44
  %a.ptr10 = inttoptr i64 %r.nat to ptr, !dbg !44
  %call11 = call ptr @__vela_string_concat(ptr %a.ptr9, ptr %a.ptr10), !dbg !44
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !44
  store i64 %r.nat12, ptr %out, align 8, !dbg !44
  %i13 = load i64, ptr %i, align 8, !dbg !45
  %add = add i64 %i13, 1, !dbg !45
  store i64 %add, ptr %i, align 8, !dbg !45
  br label %while.cond, !dbg !45

while.end:                                        ; preds = %while.cond
  %out14 = load ptr, ptr %out, align 8, !dbg !46
  %v.i6415 = ptrtoint ptr %out14 to i64, !dbg !46
  %ret.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46
}

define internal ptr @__ffi_caps_byte_to_str(i64 %0) !dbg !47 {
entry:
  %b = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %b, align 8, !dbg !46
  %b1 = load i64, ptr %b, align 8, !dbg !46
  %eq = icmp eq i64 %b1, 95, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !48
  %eq3 = icmp eq i64 %b2, 97, !dbg !48
  %eq.i644 = zext i1 %eq3 to i64, !dbg !48
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !48
  br i1 %cond5, label %then6, label %else7, !dbg !48

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !49

else7:                                            ; preds = %merge
  br label %merge8, !dbg !49

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !49
  %eq10 = icmp eq i64 %b9, 98, !dbg !49
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !49
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !49
  br i1 %cond12, label %then13, label %else14, !dbg !49

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !50

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !50

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !50
  %eq17 = icmp eq i64 %b16, 99, !dbg !50
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !50
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !50
  br i1 %cond19, label %then20, label %else21, !dbg !50

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !51

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !51

merge22:                                          ; preds = %else21
  %b23 = load i64, ptr %b, align 8, !dbg !51
  %eq24 = icmp eq i64 %b23, 100, !dbg !51
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !51
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !51
  br i1 %cond26, label %then27, label %else28, !dbg !51

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !52

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !52

merge29:                                          ; preds = %else28
  %b30 = load i64, ptr %b, align 8, !dbg !52
  %eq31 = icmp eq i64 %b30, 101, !dbg !52
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !52
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !52
  br i1 %cond33, label %then34, label %else35, !dbg !52

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !53

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !53

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !53
  %eq38 = icmp eq i64 %b37, 102, !dbg !53
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !53
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !53
  br i1 %cond40, label %then41, label %else42, !dbg !53

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !54

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !54

merge43:                                          ; preds = %else42
  %b44 = load i64, ptr %b, align 8, !dbg !54
  %eq45 = icmp eq i64 %b44, 103, !dbg !54
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !54
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !54
  br i1 %cond47, label %then48, label %else49, !dbg !54

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !55

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !55

merge50:                                          ; preds = %else49
  %b51 = load i64, ptr %b, align 8, !dbg !55
  %eq52 = icmp eq i64 %b51, 104, !dbg !55
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !55
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !55
  br i1 %cond54, label %then55, label %else56, !dbg !55

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !56

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !56

merge57:                                          ; preds = %else56
  %b58 = load i64, ptr %b, align 8, !dbg !56
  %eq59 = icmp eq i64 %b58, 105, !dbg !56
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !56
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !56
  br i1 %cond61, label %then62, label %else63, !dbg !56

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !57

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !57

merge64:                                          ; preds = %else63
  %b65 = load i64, ptr %b, align 8, !dbg !57
  %eq66 = icmp eq i64 %b65, 106, !dbg !57
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !57
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !57
  br i1 %cond68, label %then69, label %else70, !dbg !57

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !58

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !58

merge71:                                          ; preds = %else70
  %b72 = load i64, ptr %b, align 8, !dbg !58
  %eq73 = icmp eq i64 %b72, 107, !dbg !58
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !58
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !58
  br i1 %cond75, label %then76, label %else77, !dbg !58

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !59

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !59

merge78:                                          ; preds = %else77
  %b79 = load i64, ptr %b, align 8, !dbg !59
  %eq80 = icmp eq i64 %b79, 108, !dbg !59
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !59
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !59
  br i1 %cond82, label %then83, label %else84, !dbg !59

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !60

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !60

merge85:                                          ; preds = %else84
  %b86 = load i64, ptr %b, align 8, !dbg !60
  %eq87 = icmp eq i64 %b86, 109, !dbg !60
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !60
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !60
  br i1 %cond89, label %then90, label %else91, !dbg !60

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !61

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !61

merge92:                                          ; preds = %else91
  %b93 = load i64, ptr %b, align 8, !dbg !61
  %eq94 = icmp eq i64 %b93, 110, !dbg !61
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !61
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !61
  br i1 %cond96, label %then97, label %else98, !dbg !61

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !62

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !62

merge99:                                          ; preds = %else98
  %b100 = load i64, ptr %b, align 8, !dbg !62
  %eq101 = icmp eq i64 %b100, 111, !dbg !62
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !62
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !62
  br i1 %cond103, label %then104, label %else105, !dbg !62

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !63

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !63

merge106:                                         ; preds = %else105
  %b107 = load i64, ptr %b, align 8, !dbg !63
  %eq108 = icmp eq i64 %b107, 112, !dbg !63
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !63
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !63
  br i1 %cond110, label %then111, label %else112, !dbg !63

then111:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !64

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !64

merge113:                                         ; preds = %else112
  %b114 = load i64, ptr %b, align 8, !dbg !64
  %eq115 = icmp eq i64 %b114, 113, !dbg !64
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !64
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !64
  br i1 %cond117, label %then118, label %else119, !dbg !64

then118:                                          ; preds = %merge113
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !65

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !65

merge120:                                         ; preds = %else119
  %b121 = load i64, ptr %b, align 8, !dbg !65
  %eq122 = icmp eq i64 %b121, 114, !dbg !65
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !65
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !65
  br i1 %cond124, label %then125, label %else126, !dbg !65

then125:                                          ; preds = %merge120
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !66

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !66

merge127:                                         ; preds = %else126
  %b128 = load i64, ptr %b, align 8, !dbg !66
  %eq129 = icmp eq i64 %b128, 115, !dbg !66
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !66
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !66
  br i1 %cond131, label %then132, label %else133, !dbg !66

then132:                                          ; preds = %merge127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !67

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !67

merge134:                                         ; preds = %else133
  %b135 = load i64, ptr %b, align 8, !dbg !67
  %eq136 = icmp eq i64 %b135, 116, !dbg !67
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !67
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !67
  br i1 %cond138, label %then139, label %else140, !dbg !67

then139:                                          ; preds = %merge134
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !68

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !68

merge141:                                         ; preds = %else140
  %b142 = load i64, ptr %b, align 8, !dbg !68
  %eq143 = icmp eq i64 %b142, 117, !dbg !68
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !68
  %cond145 = trunc i64 %eq.i64144 to i1, !dbg !68
  br i1 %cond145, label %then146, label %else147, !dbg !68

then146:                                          ; preds = %merge141
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !69

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !69

merge148:                                         ; preds = %else147
  %b149 = load i64, ptr %b, align 8, !dbg !69
  %eq150 = icmp eq i64 %b149, 118, !dbg !69
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !69
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !69
  br i1 %cond152, label %then153, label %else154, !dbg !69

then153:                                          ; preds = %merge148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !70

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !70

merge155:                                         ; preds = %else154
  %b156 = load i64, ptr %b, align 8, !dbg !70
  %eq157 = icmp eq i64 %b156, 119, !dbg !70
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !70
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !70
  br i1 %cond159, label %then160, label %else161, !dbg !70

then160:                                          ; preds = %merge155
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !71

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !71

merge162:                                         ; preds = %else161
  %b163 = load i64, ptr %b, align 8, !dbg !71
  %eq164 = icmp eq i64 %b163, 120, !dbg !71
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !71
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !71
  br i1 %cond166, label %then167, label %else168, !dbg !71

then167:                                          ; preds = %merge162
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !72

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !72

merge169:                                         ; preds = %else168
  %b170 = load i64, ptr %b, align 8, !dbg !72
  %eq171 = icmp eq i64 %b170, 121, !dbg !72
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !72
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !72
  br i1 %cond173, label %then174, label %else175, !dbg !72

then174:                                          ; preds = %merge169
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !73

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !73

merge176:                                         ; preds = %else175
  %b177 = load i64, ptr %b, align 8, !dbg !73
  %eq178 = icmp eq i64 %b177, 122, !dbg !73
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !73
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !73
  br i1 %cond180, label %then181, label %else182, !dbg !73

then181:                                          ; preds = %merge176
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !74

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !74

merge183:                                         ; preds = %else182
  %b184 = load i64, ptr %b, align 8, !dbg !74
  %eq185 = icmp eq i64 %b184, 48, !dbg !74
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !74
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !74
  br i1 %cond187, label %then188, label %else189, !dbg !74

then188:                                          ; preds = %merge183
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !75

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !75

merge190:                                         ; preds = %else189
  %b191 = load i64, ptr %b, align 8, !dbg !75
  %eq192 = icmp eq i64 %b191, 49, !dbg !75
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !75
  %cond194 = trunc i64 %eq.i64193 to i1, !dbg !75
  br i1 %cond194, label %then195, label %else196, !dbg !75

then195:                                          ; preds = %merge190
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !76

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !76

merge197:                                         ; preds = %else196
  %b198 = load i64, ptr %b, align 8, !dbg !76
  %eq199 = icmp eq i64 %b198, 50, !dbg !76
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !76
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !76
  br i1 %cond201, label %then202, label %else203, !dbg !76

then202:                                          ; preds = %merge197
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !77

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !77

merge204:                                         ; preds = %else203
  %b205 = load i64, ptr %b, align 8, !dbg !77
  %eq206 = icmp eq i64 %b205, 51, !dbg !77
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !77
  %cond208 = trunc i64 %eq.i64207 to i1, !dbg !77
  br i1 %cond208, label %then209, label %else210, !dbg !77

then209:                                          ; preds = %merge204
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !78

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !78

merge211:                                         ; preds = %else210
  %b212 = load i64, ptr %b, align 8, !dbg !78
  %eq213 = icmp eq i64 %b212, 52, !dbg !78
  %eq.i64214 = zext i1 %eq213 to i64, !dbg !78
  %cond215 = trunc i64 %eq.i64214 to i1, !dbg !78
  br i1 %cond215, label %then216, label %else217, !dbg !78

then216:                                          ; preds = %merge211
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !79

else217:                                          ; preds = %merge211
  br label %merge218, !dbg !79

merge218:                                         ; preds = %else217
  %b219 = load i64, ptr %b, align 8, !dbg !79
  %eq220 = icmp eq i64 %b219, 53, !dbg !79
  %eq.i64221 = zext i1 %eq220 to i64, !dbg !79
  %cond222 = trunc i64 %eq.i64221 to i1, !dbg !79
  br i1 %cond222, label %then223, label %else224, !dbg !79

then223:                                          ; preds = %merge218
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !80

else224:                                          ; preds = %merge218
  br label %merge225, !dbg !80

merge225:                                         ; preds = %else224
  %b226 = load i64, ptr %b, align 8, !dbg !80
  %eq227 = icmp eq i64 %b226, 54, !dbg !80
  %eq.i64228 = zext i1 %eq227 to i64, !dbg !80
  %cond229 = trunc i64 %eq.i64228 to i1, !dbg !80
  br i1 %cond229, label %then230, label %else231, !dbg !80

then230:                                          ; preds = %merge225
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !81

else231:                                          ; preds = %merge225
  br label %merge232, !dbg !81

merge232:                                         ; preds = %else231
  %b233 = load i64, ptr %b, align 8, !dbg !81
  %eq234 = icmp eq i64 %b233, 55, !dbg !81
  %eq.i64235 = zext i1 %eq234 to i64, !dbg !81
  %cond236 = trunc i64 %eq.i64235 to i1, !dbg !81
  br i1 %cond236, label %then237, label %else238, !dbg !81

then237:                                          ; preds = %merge232
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !82

else238:                                          ; preds = %merge232
  br label %merge239, !dbg !82

merge239:                                         ; preds = %else238
  %b240 = load i64, ptr %b, align 8, !dbg !82
  %eq241 = icmp eq i64 %b240, 56, !dbg !82
  %eq.i64242 = zext i1 %eq241 to i64, !dbg !82
  %cond243 = trunc i64 %eq.i64242 to i1, !dbg !82
  br i1 %cond243, label %then244, label %else245, !dbg !82

then244:                                          ; preds = %merge239
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !83

else245:                                          ; preds = %merge239
  br label %merge246, !dbg !83

merge246:                                         ; preds = %else245
  %b247 = load i64, ptr %b, align 8, !dbg !83
  %eq248 = icmp eq i64 %b247, 57, !dbg !83
  %eq.i64249 = zext i1 %eq248 to i64, !dbg !83
  %cond250 = trunc i64 %eq.i64249 to i1, !dbg !83
  br i1 %cond250, label %then251, label %else252, !dbg !83

then251:                                          ; preds = %merge246
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !84

else252:                                          ; preds = %merge246
  br label %merge253, !dbg !84

merge253:                                         ; preds = %else252
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !85
}

define ptr @decode_capabilities_encoded(ptr %0) !dbg !86 {
entry:
  %encoded = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %encoded, align 8, !dbg !85
  %out = alloca ptr, align 8, !dbg !93
  %call = call ptr @__ffi_caps_default_decoded(), !dbg !93
  %r.nat = ptrtoint ptr %call to i64, !dbg !93
  store i64 %r.nat, ptr %out, align 8, !dbg !93
    #dbg_declare(ptr %out, !88, !DIExpression(), !94)
  %encoded1 = load ptr, ptr %encoded, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %encoded1 to i64, !dbg !93
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %call2 = call i1 @__ffi_str_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !93
  %p.nat = zext i1 %call2 to i64, !dbg !93
  %eq = icmp eq i64 %p.nat, 0, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  %out3 = load ptr, ptr %out, align 8, !dbg !95
  %v.i644 = ptrtoint ptr %out3 to i64, !dbg !95
  %ret.ptr = inttoptr i64 %v.i644 to ptr, !dbg !95
  ret ptr %ret.ptr, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %pos = alloca i64, align 8, !dbg !96
  store i64 13, ptr %pos, align 8, !dbg !96
    #dbg_declare(ptr %pos, !89, !DIExpression(), !97)
  %encoded5 = load ptr, ptr %encoded, align 8, !dbg !96
  %v.i646 = ptrtoint ptr %encoded5 to i64, !dbg !96
  %pos7 = load i64, ptr %pos, align 8, !dbg !96
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !96
  %call9 = call i1 @__ffi_caps_match_lit(ptr %a.ptr8, i64 %pos7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %p.nat10 = zext i1 %call9 to i64, !dbg !96
  %eq11 = icmp eq i64 %p.nat10, 0, !dbg !96
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !96
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !96
  br i1 %cond13, label %then14, label %else15, !dbg !96

then14:                                           ; preds = %merge
  %out17 = load ptr, ptr %out, align 8, !dbg !98
  %v.i6418 = ptrtoint ptr %out17 to i64, !dbg !98
  %ret.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !98
  ret ptr %ret.ptr19, !dbg !98

else15:                                           ; preds = %merge
  br label %merge16, !dbg !98

merge16:                                          ; preds = %else15
  %pos20 = load i64, ptr %pos, align 8, !dbg !99
  %add = add i64 %pos20, 8, !dbg !99
  store i64 %add, ptr %pos, align 8, !dbg !99
  %seg_end = alloca i64, align 8, !dbg !100
  %encoded21 = load ptr, ptr %encoded, align 8, !dbg !100
  %v.i6422 = ptrtoint ptr %encoded21 to i64, !dbg !100
  %pos23 = load i64, ptr %pos, align 8, !dbg !100
  %a.ptr24 = inttoptr i64 %v.i6422 to ptr, !dbg !100
  %call25 = call i64 @__ffi_caps_find_semi(ptr %a.ptr24, i64 %pos23), !dbg !100
  store i64 %call25, ptr %seg_end, align 8, !dbg !100
    #dbg_declare(ptr %seg_end, !90, !DIExpression(), !101)
  %encoded26 = load ptr, ptr %encoded, align 8, !dbg !102
  %v.i6427 = ptrtoint ptr %encoded26 to i64, !dbg !102
  %pos28 = load i64, ptr %pos, align 8, !dbg !102
  %seg_end29 = load i64, ptr %seg_end, align 8, !dbg !102
  %a.ptr30 = inttoptr i64 %v.i6427 to ptr, !dbg !102
  %call31 = call ptr @__ffi_caps_substr(ptr %a.ptr30, i64 %pos28, i64 %seg_end29), !dbg !102
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !102
  %profile = alloca i64, align 8, !dbg !102
  store i64 %r.nat32, ptr %profile, align 8, !dbg !102
    #dbg_declare(ptr %profile, !91, !DIExpression(), !103)
  %a.ptr33 = inttoptr i64 %r.nat32 to ptr, !dbg !102
  %call34 = call i64 @strlen(ptr %a.ptr33), !dbg !102
  %eq35 = icmp eq i64 %call34, 0, !dbg !102
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !102
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !102
  br i1 %cond37, label %then38, label %else39, !dbg !102

then38:                                           ; preds = %merge16
  %out41 = load ptr, ptr %out, align 8, !dbg !104
  %v.i6442 = ptrtoint ptr %out41 to i64, !dbg !104
  %ret.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !104
  ret ptr %ret.ptr43, !dbg !104

else39:                                           ; preds = %merge16
  br label %merge40, !dbg !104

merge40:                                          ; preds = %else39
  %seg_end44 = load i64, ptr %seg_end, align 8, !dbg !105
  %add45 = add i64 %seg_end44, 1, !dbg !105
  store i64 %add45, ptr %pos, align 8, !dbg !105
  %encoded46 = load ptr, ptr %encoded, align 8, !dbg !105
  %v.i6447 = ptrtoint ptr %encoded46 to i64, !dbg !105
  %pos48 = load i64, ptr %pos, align 8, !dbg !105
  %a.ptr49 = inttoptr i64 %v.i6447 to ptr, !dbg !105
  %call50 = call i1 @__ffi_caps_match_lit(ptr %a.ptr49, i64 %pos48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !105
  %p.nat51 = zext i1 %call50 to i64, !dbg !105
  %eq52 = icmp eq i64 %p.nat51, 0, !dbg !105
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !105
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !105
  br i1 %cond54, label %then55, label %else56, !dbg !105

then55:                                           ; preds = %merge40
  %out58 = load ptr, ptr %out, align 8, !dbg !106
  %v.i6459 = ptrtoint ptr %out58 to i64, !dbg !106
  %ret.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !106
  ret ptr %ret.ptr60, !dbg !106

else56:                                           ; preds = %merge40
  br label %merge57, !dbg !106

merge57:                                          ; preds = %else56
  %pos61 = load i64, ptr %pos, align 8, !dbg !107
  %add62 = add i64 %pos61, 4, !dbg !107
  store i64 %add62, ptr %pos, align 8, !dbg !107
  %encoded63 = load ptr, ptr %encoded, align 8, !dbg !108
  %v.i6464 = ptrtoint ptr %encoded63 to i64, !dbg !108
  %pos65 = load i64, ptr %pos, align 8, !dbg !108
  %a.ptr66 = inttoptr i64 %v.i6464 to ptr, !dbg !108
  %call67 = call i64 @__ffi_caps_find_semi(ptr %a.ptr66, i64 %pos65), !dbg !108
  store i64 %call67, ptr %seg_end, align 8, !dbg !108
  %seg_end68 = load i64, ptr %seg_end, align 8, !dbg !108
  %encoded69 = load ptr, ptr %encoded, align 8, !dbg !108
  %v.i6470 = ptrtoint ptr %encoded69 to i64, !dbg !108
  %a.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !108
  %call72 = call i64 @strlen(ptr %a.ptr71), !dbg !108
  %ne = icmp ne i64 %seg_end68, %call72, !dbg !108
  %ne.i64 = zext i1 %ne to i64, !dbg !108
  %cond73 = trunc i64 %ne.i64 to i1, !dbg !108
  br i1 %cond73, label %then74, label %else75, !dbg !108

then74:                                           ; preds = %merge57
  %out77 = load ptr, ptr %out, align 8, !dbg !109
  %v.i6478 = ptrtoint ptr %out77 to i64, !dbg !109
  %ret.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !109
  ret ptr %ret.ptr79, !dbg !109

else75:                                           ; preds = %merge57
  br label %merge76, !dbg !109

merge76:                                          ; preds = %else75
  %encoded80 = load ptr, ptr %encoded, align 8, !dbg !110
  %v.i6481 = ptrtoint ptr %encoded80 to i64, !dbg !110
  %pos82 = load i64, ptr %pos, align 8, !dbg !110
  %seg_end83 = load i64, ptr %seg_end, align 8, !dbg !110
  %a.ptr84 = inttoptr i64 %v.i6481 to ptr, !dbg !110
  %call85 = call ptr @__ffi_caps_substr(ptr %a.ptr84, i64 %pos82, i64 %seg_end83), !dbg !110
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !110
  %onv = alloca i64, align 8, !dbg !110
  store i64 %r.nat86, ptr %onv, align 8, !dbg !110
    #dbg_declare(ptr %onv, !92, !DIExpression(), !111)
  %call87 = call i64 @str_eq(i64 %r.nat86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !110
  %eq88 = icmp eq i64 %call87, 0, !dbg !110
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !110
  %and.l = trunc i64 %eq.i6489 to i1, !dbg !110
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !110

and.rhs:                                          ; preds = %merge76
  %call90 = call i64 @str_eq(i64 %r.nat86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !110
  %eq91 = icmp eq i64 %call90, 0, !dbg !110
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !110
  %and.r = trunc i64 %eq.i6492 to i1, !dbg !110
  br label %and.merge, !dbg !110

and.merge:                                        ; preds = %and.rhs, %merge76
  %and = phi i64 [ 0, %merge76 ], [ %eq.i6492, %and.rhs ], !dbg !110
  %cond93 = trunc i64 %and to i1, !dbg !110
  br i1 %cond93, label %then94, label %else95, !dbg !110

then94:                                           ; preds = %and.merge
  %out97 = load ptr, ptr %out, align 8, !dbg !112
  %v.i6498 = ptrtoint ptr %out97 to i64, !dbg !112
  %ret.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !112
  ret ptr %ret.ptr99, !dbg !112

else95:                                           ; preds = %and.merge
  br label %merge96, !dbg !112

merge96:                                          ; preds = %else95
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !113
  store i64 1, ptr %field, align 8, !dbg !113
  %field100 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !113
  store i64 %r.nat32, ptr %field100, align 8, !dbg !113
  %field101 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !113
  store i64 %r.nat86, ptr %field101, align 8, !dbg !113
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !113
  %ret.ptr102 = inttoptr i64 %struct.i64 to ptr, !dbg !113
  ret ptr %ret.ptr102, !dbg !113
}

declare i64 @str_eq(ptr, ptr)

define i1 @__ffi_validate_capabilities_encoded(ptr %0) !dbg !114 {
entry:
  %encoded = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %encoded, align 8, !dbg !113
  %encoded1 = load ptr, ptr %encoded, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %encoded1 to i64, !dbg !117
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %call = call ptr @decode_capabilities_encoded(ptr %a.ptr), !dbg !117
  %r.nat = ptrtoint ptr %call to i64, !dbg !117
  %d = alloca i64, align 8, !dbg !117
  store i64 %r.nat, ptr %d, align 8, !dbg !117
    #dbg_declare(ptr %d, !116, !DIExpression(), !118)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %ok = load i64, ptr %field, align 8, !dbg !119
  %r.i1 = trunc i64 %ok to i1, !dbg !119
  ret i1 %r.i1, !dbg !119
}

define i1 @__ffi_caps_is_trap_mode(ptr %0) !dbg !120 {
entry:
  %encoded = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %encoded, align 8, !dbg !119
  %encoded1 = load ptr, ptr %encoded, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %encoded1 to i64, !dbg !123
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %call = call ptr @decode_capabilities_encoded(ptr %a.ptr), !dbg !123
  %r.nat = ptrtoint ptr %call to i64, !dbg !123
  %d = alloca i64, align 8, !dbg !123
  store i64 %r.nat, ptr %d, align 8, !dbg !123
    #dbg_declare(ptr %d, !122, !DIExpression(), !124)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %ok = load i64, ptr %field, align 8, !dbg !123
  %eq = icmp eq i64 %ok, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i1 false, !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %s.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !126
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 2, !dbg !126
  %on_violation = load i64, ptr %field3, align 8, !dbg !126
  %call4 = call i64 @str_eq(i64 %on_violation, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !126
  %r.i1 = trunc i64 %call4 to i1, !dbg !126
  ret i1 %r.i1, !dbg !126
}

define i1 @type_is_result_with_sandbox_violation(ptr %0) !dbg !127 {
entry:
  %t = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %t, align 8, !dbg !126
  %t1 = load ptr, ptr %t, align 8, !dbg !126
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !126
  %match.res = alloca i64, align 8, !dbg !126
  store i64 0, ptr %match.res, align 8, !dbg !126
  %is.null = icmp eq i64 %v.i64, 0, !dbg !126
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !126

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !126
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !126
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !126
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !126
  br label %tag.done, !dbg !126

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !126
  br label %tag.done, !dbg !126

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !126
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !126
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !126
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !126
  %ctag = zext i8 %ctag.i8 to i64, !dbg !126
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !126
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !126

match.end:                                        ; preds = %match.end20
  %match.val35 = load i64, ptr %match.res, align 8, !dbg !134
  %r.i136 = trunc i64 %match.val35 to i1, !dbg !134
  ret i1 %r.i136, !dbg !134

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !126
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !126
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !126
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !135
  %gname = alloca i64, align 8, !dbg !135
  store i64 %call, ptr %gname, align 8, !dbg !135
    #dbg_declare(ptr %gname, !129, !DIExpression(), !136)
  %call2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !135
  %eq = icmp eq i64 %call2, 0, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %cond = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

match.next:                                       ; preds = %tag.done
  br label %match.arm34, !dbg !137

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !138

else:                                             ; preds = %match.arm
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %call3 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !139
  %targs = alloca i64, align 8, !dbg !139
  store i64 %call3, ptr %targs, align 8, !dbg !139
    #dbg_declare(ptr %targs, !130, !DIExpression(), !140)
  %call4 = call i64 @List.len(i64 %call3), !dbg !141
  %tcount = alloca i64, align 8, !dbg !141
  store i64 %call4, ptr %tcount, align 8, !dbg !141
    #dbg_declare(ptr %tcount, !131, !DIExpression(), !142)
  %ne = icmp ne i64 %call4, 2, !dbg !141
  %ne.i64 = zext i1 %ne to i64, !dbg !141
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !141
  br i1 %cond5, label %then6, label %else7, !dbg !141

then6:                                            ; preds = %merge
  ret i1 false, !dbg !143

else7:                                            ; preds = %merge
  br label %merge8, !dbg !143

merge8:                                           ; preds = %else7
  %idx = call i64 @List.__index(i64 %call3, i64 1), !dbg !144
  %second = alloca i64, align 8, !dbg !144
  store i64 %idx, ptr %second, align 8, !dbg !144
    #dbg_declare(ptr %second, !132, !DIExpression(), !145)
  %match.res9 = alloca i64, align 8, !dbg !144
  store i64 0, ptr %match.res9, align 8, !dbg !144
  %is.null10 = icmp eq i64 %idx, 0, !dbg !144
  br i1 %is.null10, label %tag.null12, label %tag.gep11, !dbg !144

tag.gep11:                                        ; preds = %merge8
  %subj.ptr14 = inttoptr i64 %idx to ptr, !dbg !144
  %tag.ptr15 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr14, i32 0, i32 0, !dbg !144
  %tag.i816 = load i8, ptr %tag.ptr15, align 1, !dbg !144
  %tag.ext17 = zext i8 %tag.i816 to i64, !dbg !144
  br label %tag.done13, !dbg !144

tag.null12:                                       ; preds = %merge8
  %tag.mask18 = and i64 %idx, 255, !dbg !144
  br label %tag.done13, !dbg !144

tag.done13:                                       ; preds = %tag.null12, %tag.gep11
  %tag19 = phi i64 [ %tag.ext17, %tag.gep11 ], [ %tag.mask18, %tag.null12 ], !dbg !144
  %ctor.ptr22 = call ptr @TypeExpr.Named(), !dbg !144
  %ctag.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr22, i32 0, i32 0, !dbg !144
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !144
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !144
  %match.cmp26 = icmp eq i64 %tag19, %ctag25, !dbg !144
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !144

match.end20:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res9, align 8, !dbg !137
  store i64 %match.val, ptr %match.res, align 8, !dbg !137
  br label %match.end, !dbg !137

match.arm21:                                      ; preds = %tag.done13
  %subj.ptr228 = inttoptr i64 %idx to ptr, !dbg !144
  %pay.ptr29 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr228, i32 0, i32 1, !dbg !144
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !144
  %call31 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload30), !dbg !146
  %nname = alloca i64, align 8, !dbg !146
  store i64 %call31, ptr %nname, align 8, !dbg !146
    #dbg_declare(ptr %nname, !133, !DIExpression(), !147)
  %call32 = call i64 @str_eq(i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !148
  %r.i1 = trunc i64 %call32 to i1, !dbg !148
  ret i1 %r.i1, !dbg !148

match.next27:                                     ; preds = %tag.done13
  br label %match.arm33, !dbg !148

match.arm33:                                      ; preds = %match.next27
  ret i1 false, !dbg !137

match.arm34:                                      ; preds = %match.next
  ret i1 false, !dbg !134
}

declare ptr @TypeExpr.Generic(i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @TypeExpr.Named(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

define ptr @Checker.checker_capabilities_encoded_for_fn(ptr %0, ptr %1) !dbg !149 {
entry:
  %self = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %self, align 8, !dbg !134
  %fname = alloca ptr, align 8, !dbg !134
  store ptr %1, ptr %fname, align 8, !dbg !134
  %self1 = load i64, ptr %self, align 8, !dbg !152
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !152
  %fget = call i64 @Checker.__field_get_capabilities_foreign_fns(ptr %xm.ptr), !dbg !152
  %fname2 = load ptr, ptr %fname, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %fname2 to i64, !dbg !152
  %call = call i64 @Map.get(i64 %fget, i64 %v.i64), !dbg !152
  %r = alloca i64, align 8, !dbg !152
  store i64 %call, ptr %r, align 8, !dbg !152
    #dbg_declare(ptr %r, !151, !DIExpression(), !153)
  %match.res = alloca i64, align 8, !dbg !152
  store i64 0, ptr %match.res, align 8, !dbg !152
  %tag = and i64 %call, 255, !dbg !152
  %tag.val = call i64 @Option.Some(), !dbg !152
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !152
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !152

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !154
  %ret.ptr6 = inttoptr i64 %match.val to ptr, !dbg !154
  ret ptr %ret.ptr6, !dbg !154

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !152
  %ret.ptr = inttoptr i64 %payload to ptr, !dbg !155
  ret ptr %ret.ptr, !dbg !155

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !155
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !155
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !155

match.arm3:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !154
}

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_capabilities_foreign_fns(i64)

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
!13 = !DILocation(line: 54, scope: !6)
!14 = !DILocation(line: 55, column: 5, scope: !6)
!15 = !DILocation(line: 55, scope: !6)
!16 = !DILocation(line: 56, column: 26, scope: !6)
!17 = !DILocation(line: 57, column: 5, scope: !6)
!18 = !DILocation(line: 57, scope: !6)
!19 = !DILocation(line: 58, column: 5, scope: !6)
!20 = !DILocation(line: 62, column: 5, scope: !6)
!21 = !DILocation(line: 59, column: 55, scope: !6)
!22 = !DILocation(line: 60, column: 11, scope: !6)
!23 = distinct !DISubprogram(name: "__ffi_caps_find_semi", linkageName: "__ffi_caps_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26}
!25 = !DILocalVariable(name: "sn", scope: !23, file: !1, line: 67, type: !9)
!26 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 68, type: !9)
!27 = !DILocation(line: 67, column: 5, scope: !23)
!28 = !DILocation(line: 67, scope: !23)
!29 = !DILocation(line: 68, column: 5, scope: !23)
!30 = !DILocation(line: 68, scope: !23)
!31 = !DILocation(line: 69, column: 5, scope: !23)
!32 = !DILocation(line: 73, column: 5, scope: !23)
!33 = !DILocation(line: 70, column: 34, scope: !23)
!34 = !DILocation(line: 71, column: 11, scope: !23)
!35 = distinct !DISubprogram(name: "__ffi_caps_substr", linkageName: "__ffi_caps_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38}
!37 = !DILocalVariable(name: "out", scope: !35, file: !1, line: 78, type: !9)
!38 = !DILocalVariable(name: "i", scope: !35, file: !1, line: 79, type: !9)
!39 = !DILocation(line: 78, column: 5, scope: !35)
!40 = !DILocation(line: 78, scope: !35)
!41 = !DILocation(line: 79, column: 5, scope: !35)
!42 = !DILocation(line: 79, scope: !35)
!43 = !DILocation(line: 80, column: 5, scope: !35)
!44 = !DILocation(line: 81, column: 13, scope: !35)
!45 = !DILocation(line: 82, column: 11, scope: !35)
!46 = !DILocation(line: 84, column: 5, scope: !35)
!47 = distinct !DISubprogram(name: "__ffi_caps_byte_to_str", linkageName: "__ffi_caps_byte_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 90, column: 18, scope: !47)
!49 = !DILocation(line: 91, column: 18, scope: !47)
!50 = !DILocation(line: 92, column: 18, scope: !47)
!51 = !DILocation(line: 93, column: 18, scope: !47)
!52 = !DILocation(line: 94, column: 19, scope: !47)
!53 = !DILocation(line: 95, column: 19, scope: !47)
!54 = !DILocation(line: 96, column: 19, scope: !47)
!55 = !DILocation(line: 97, column: 19, scope: !47)
!56 = !DILocation(line: 98, column: 19, scope: !47)
!57 = !DILocation(line: 99, column: 19, scope: !47)
!58 = !DILocation(line: 100, column: 19, scope: !47)
!59 = !DILocation(line: 101, column: 19, scope: !47)
!60 = !DILocation(line: 102, column: 19, scope: !47)
!61 = !DILocation(line: 103, column: 19, scope: !47)
!62 = !DILocation(line: 104, column: 19, scope: !47)
!63 = !DILocation(line: 105, column: 19, scope: !47)
!64 = !DILocation(line: 106, column: 19, scope: !47)
!65 = !DILocation(line: 107, column: 19, scope: !47)
!66 = !DILocation(line: 108, column: 19, scope: !47)
!67 = !DILocation(line: 109, column: 19, scope: !47)
!68 = !DILocation(line: 110, column: 19, scope: !47)
!69 = !DILocation(line: 111, column: 19, scope: !47)
!70 = !DILocation(line: 112, column: 19, scope: !47)
!71 = !DILocation(line: 113, column: 19, scope: !47)
!72 = !DILocation(line: 114, column: 19, scope: !47)
!73 = !DILocation(line: 115, column: 19, scope: !47)
!74 = !DILocation(line: 116, column: 19, scope: !47)
!75 = !DILocation(line: 117, column: 18, scope: !47)
!76 = !DILocation(line: 118, column: 18, scope: !47)
!77 = !DILocation(line: 119, column: 18, scope: !47)
!78 = !DILocation(line: 120, column: 18, scope: !47)
!79 = !DILocation(line: 121, column: 18, scope: !47)
!80 = !DILocation(line: 122, column: 18, scope: !47)
!81 = !DILocation(line: 123, column: 18, scope: !47)
!82 = !DILocation(line: 124, column: 18, scope: !47)
!83 = !DILocation(line: 125, column: 18, scope: !47)
!84 = !DILocation(line: 126, column: 18, scope: !47)
!85 = !DILocation(line: 127, column: 5, scope: !47)
!86 = distinct !DISubprogram(name: "decode_capabilities_encoded", linkageName: "decode_capabilities_encoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90, !91, !92}
!88 = !DILocalVariable(name: "out", scope: !86, file: !1, line: 137, type: !9)
!89 = !DILocalVariable(name: "pos", scope: !86, file: !1, line: 142, type: !9)
!90 = !DILocalVariable(name: "seg_end", scope: !86, file: !1, line: 147, type: !9)
!91 = !DILocalVariable(name: "profile", scope: !86, file: !1, line: 148, type: !9)
!92 = !DILocalVariable(name: "onv", scope: !86, file: !1, line: 157, type: !9)
!93 = !DILocation(line: 137, column: 5, scope: !86)
!94 = !DILocation(line: 137, scope: !86)
!95 = !DILocation(line: 139, column: 9, scope: !86)
!96 = !DILocation(line: 142, column: 5, scope: !86)
!97 = !DILocation(line: 142, scope: !86)
!98 = !DILocation(line: 145, column: 66, scope: !86)
!99 = !DILocation(line: 146, column: 9, scope: !86)
!100 = !DILocation(line: 147, column: 5, scope: !86)
!101 = !DILocation(line: 147, scope: !86)
!102 = !DILocation(line: 148, column: 5, scope: !86)
!103 = !DILocation(line: 148, scope: !86)
!104 = !DILocation(line: 149, column: 31, scope: !86)
!105 = !DILocation(line: 150, column: 9, scope: !86)
!106 = !DILocation(line: 153, column: 62, scope: !86)
!107 = !DILocation(line: 154, column: 9, scope: !86)
!108 = !DILocation(line: 155, column: 13, scope: !86)
!109 = !DILocation(line: 156, column: 37, scope: !86)
!110 = !DILocation(line: 157, column: 5, scope: !86)
!111 = !DILocation(line: 157, scope: !86)
!112 = !DILocation(line: 159, column: 9, scope: !86)
!113 = !DILocation(line: 162, column: 5, scope: !86)
!114 = distinct !DISubprogram(name: "__ffi_validate_capabilities_encoded", linkageName: "__ffi_validate_capabilities_encoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116}
!116 = !DILocalVariable(name: "d", scope: !114, file: !1, line: 172, type: !9)
!117 = !DILocation(line: 172, column: 5, scope: !114)
!118 = !DILocation(line: 172, scope: !114)
!119 = !DILocation(line: 173, column: 5, scope: !114)
!120 = distinct !DISubprogram(name: "__ffi_caps_is_trap_mode", linkageName: "__ffi_caps_is_trap_mode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122}
!122 = !DILocalVariable(name: "d", scope: !120, file: !1, line: 180, type: !9)
!123 = !DILocation(line: 180, column: 5, scope: !120)
!124 = !DILocation(line: 180, scope: !120)
!125 = !DILocation(line: 181, column: 24, scope: !120)
!126 = !DILocation(line: 182, column: 5, scope: !120)
!127 = distinct !DISubprogram(name: "type_is_result_with_sandbox_violation", linkageName: "type_is_result_with_sandbox_violation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130, !131, !132, !133}
!129 = !DILocalVariable(name: "gname", scope: !127, file: !1, line: 195, type: !9)
!130 = !DILocalVariable(name: "targs", scope: !127, file: !1, line: 197, type: !9)
!131 = !DILocalVariable(name: "tcount", scope: !127, file: !1, line: 198, type: !9)
!132 = !DILocalVariable(name: "second", scope: !127, file: !1, line: 200, type: !9)
!133 = !DILocalVariable(name: "nname", scope: !127, file: !1, line: 203, type: !9)
!134 = !DILocation(line: 209, column: 16, scope: !127)
!135 = !DILocation(line: 195, column: 13, scope: !127)
!136 = !DILocation(line: 195, scope: !127)
!137 = !DILocation(line: 206, column: 24, scope: !127)
!138 = !DILocation(line: 196, column: 51, scope: !127)
!139 = !DILocation(line: 197, column: 13, scope: !127)
!140 = !DILocation(line: 197, scope: !127)
!141 = !DILocation(line: 198, column: 13, scope: !127)
!142 = !DILocation(line: 198, scope: !127)
!143 = !DILocation(line: 199, column: 30, scope: !127)
!144 = !DILocation(line: 200, column: 13, scope: !127)
!145 = !DILocation(line: 200, scope: !127)
!146 = !DILocation(line: 203, column: 21, scope: !127)
!147 = !DILocation(line: 203, scope: !127)
!148 = !DILocation(line: 204, column: 21, scope: !127)
!149 = distinct !DISubprogram(name: "Checker.checker_capabilities_encoded_for_fn", linkageName: "Checker.checker_capabilities_encoded_for_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151}
!151 = !DILocalVariable(name: "r", scope: !149, file: !1, line: 223, type: !9)
!152 = !DILocation(line: 223, column: 9, scope: !149)
!153 = !DILocation(line: 223, scope: !149)
!154 = !DILocation(line: 226, column: 30, scope: !149)
!155 = !DILocation(line: 225, column: 33, scope: !149)
