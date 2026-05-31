; ModuleID = 'bootstrap/stage2/src/tools/build/hash_util.vl'
source_filename = "bootstrap/stage2/src/tools/build/hash_util.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"c\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"d\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"e\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>

declare i64 @__vela_string_concat(i64, i64)

define i64 @hash_util_fnv1a64(i64 %0) !dbg !2 {
entry:
  %data = alloca i64, align 8
  store i64 %0, ptr %data, align 8
  %h = alloca i64, align 8, !dbg !10
  store i64 -3750763034362895579, ptr %h, align 8, !dbg !10, !tbaa !11
    #dbg_declare(ptr %h, !6, !DIExpression(), !15)
  %i = alloca i64, align 8, !dbg !16
  store i64 0, ptr %i, align 8, !dbg !16, !tbaa !11
    #dbg_declare(ptr %i, !8, !DIExpression(), !17)
  br label %while.cond, !dbg !18

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !18, !tbaa !11
  %data2 = load i64, ptr %data, align 8, !dbg !18, !tbaa !11
  %call = call i64 @len(i64 %data2), !dbg !18
  %lt = icmp slt i64 %i1, %call, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond, label %while.body, label %while.end, !dbg !18

while.body:                                       ; preds = %while.cond
  %data3 = load i64, ptr %data, align 8, !dbg !19, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !19, !tbaa !11
  %chr = call i64 @byte_at(i64 %data3, i64 %i4), !dbg !19
  %b = alloca i64, align 8, !dbg !19
  store i64 %chr, ptr %b, align 8, !dbg !19
    #dbg_declare(ptr %b, !9, !DIExpression(), !20)
  %h5 = load i64, ptr %h, align 8, !dbg !21, !tbaa !11
  %xor = xor i64 %h5, %chr, !dbg !21
  store i64 %xor, ptr %h, align 8, !dbg !21, !tbaa !11
  %h6 = load i64, ptr %h, align 8, !dbg !22, !tbaa !11
  %mul = mul i64 %h6, 1099511628211, !dbg !22
  store i64 %mul, ptr %h, align 8, !dbg !22, !tbaa !11
  %i7 = load i64, ptr %i, align 8, !dbg !23, !tbaa !11
  %add = add i64 %i7, 1, !dbg !23
  store i64 %add, ptr %i, align 8, !dbg !23, !tbaa !11
  br label %while.cond, !dbg !23

while.end:                                        ; preds = %while.cond
  %h8 = load i64, ptr %h, align 8, !dbg !24, !tbaa !11
  %and = and i64 %h8, 9223372036854775807, !dbg !24
  store i64 %and, ptr %h, align 8, !dbg !24, !tbaa !11
  %h9 = load i64, ptr %h, align 8, !dbg !25, !tbaa !11
  ret i64 %h9, !dbg !25
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @hash_util_hex_nibble(i64 %0) !dbg !26 {
entry:
  %n = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %n, align 8, !dbg !25
  %n1 = load i64, ptr %n, align 8, !dbg !25, !tbaa !11
  %eq = icmp eq i64 %n1, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !27, !tbaa !11
  %eq3 = icmp eq i64 %n2, 1, !dbg !27
  %eq.i644 = zext i1 %eq3 to i64, !dbg !27
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !27
  br i1 %cond5, label %then6, label %else7, !dbg !27

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !28

else7:                                            ; preds = %merge
  br label %merge8, !dbg !28

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !28, !tbaa !11
  %eq10 = icmp eq i64 %n9, 2, !dbg !28
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !28
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !28
  br i1 %cond12, label %then13, label %else14, !dbg !28

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !29

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !29

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !29, !tbaa !11
  %eq17 = icmp eq i64 %n16, 3, !dbg !29
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !29
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !29
  br i1 %cond19, label %then20, label %else21, !dbg !29

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !30

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !30

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !30, !tbaa !11
  %eq24 = icmp eq i64 %n23, 4, !dbg !30
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !30
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !30
  br i1 %cond26, label %then27, label %else28, !dbg !30

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !31

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !31

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !31, !tbaa !11
  %eq31 = icmp eq i64 %n30, 5, !dbg !31
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !31
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !31
  br i1 %cond33, label %then34, label %else35, !dbg !31

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !32

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !32

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !32, !tbaa !11
  %eq38 = icmp eq i64 %n37, 6, !dbg !32
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !32
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !32
  br i1 %cond40, label %then41, label %else42, !dbg !32

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !33

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !33

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !33, !tbaa !11
  %eq45 = icmp eq i64 %n44, 7, !dbg !33
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !33
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !33
  br i1 %cond47, label %then48, label %else49, !dbg !33

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !34

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !34

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !34, !tbaa !11
  %eq52 = icmp eq i64 %n51, 8, !dbg !34
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !34
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !34
  br i1 %cond54, label %then55, label %else56, !dbg !34

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !35

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !35

merge57:                                          ; preds = %else56
  %n58 = load i64, ptr %n, align 8, !dbg !35, !tbaa !11
  %eq59 = icmp eq i64 %n58, 9, !dbg !35
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !35
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !35
  br i1 %cond61, label %then62, label %else63, !dbg !35

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !36

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !36

merge64:                                          ; preds = %else63
  %n65 = load i64, ptr %n, align 8, !dbg !36, !tbaa !11
  %eq66 = icmp eq i64 %n65, 10, !dbg !36
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !36
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !36
  br i1 %cond68, label %then69, label %else70, !dbg !36

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !37

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !37

merge71:                                          ; preds = %else70
  %n72 = load i64, ptr %n, align 8, !dbg !37, !tbaa !11
  %eq73 = icmp eq i64 %n72, 11, !dbg !37
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !37
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !37
  br i1 %cond75, label %then76, label %else77, !dbg !37

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !38

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !38

merge78:                                          ; preds = %else77
  %n79 = load i64, ptr %n, align 8, !dbg !38, !tbaa !11
  %eq80 = icmp eq i64 %n79, 12, !dbg !38
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !38
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !38
  br i1 %cond82, label %then83, label %else84, !dbg !38

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !39

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !39

merge85:                                          ; preds = %else84
  %n86 = load i64, ptr %n, align 8, !dbg !39, !tbaa !11
  %eq87 = icmp eq i64 %n86, 13, !dbg !39
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !39
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !39
  br i1 %cond89, label %then90, label %else91, !dbg !39

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !40

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !40

merge92:                                          ; preds = %else91
  %n93 = load i64, ptr %n, align 8, !dbg !40, !tbaa !11
  %eq94 = icmp eq i64 %n93, 14, !dbg !40
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !40
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !40
  br i1 %cond96, label %then97, label %else98, !dbg !40

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !41

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !41

merge99:                                          ; preds = %else98
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !42
}

define i64 @hash_util_i64_to_hex16(i64 %0) !dbg !43 {
entry:
  %value = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %value, align 8, !dbg !42
  %v = alloca i64, align 8, !dbg !51
  %value1 = load i64, ptr %value, align 8, !dbg !51, !tbaa !11
  store i64 %value1, ptr %v, align 8, !dbg !51, !tbaa !11
    #dbg_declare(ptr %v, !45, !DIExpression(), !52)
  %divisor = alloca i64, align 8, !dbg !53
  store i64 1152921504606846976, ptr %divisor, align 8, !dbg !53, !tbaa !11
    #dbg_declare(ptr %divisor, !46, !DIExpression(), !54)
  %out = alloca i64, align 8, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !55, !tbaa !11
    #dbg_declare(ptr %out, !47, !DIExpression(), !56)
  %i = alloca i64, align 8, !dbg !57
  store i64 0, ptr %i, align 8, !dbg !57, !tbaa !11
    #dbg_declare(ptr %i, !48, !DIExpression(), !58)
  br label %while.cond, !dbg !59

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !59, !tbaa !11
  %lt = icmp slt i64 %i2, 16, !dbg !59
  %lt.i64 = zext i1 %lt to i64, !dbg !59
  %cond = trunc i64 %lt.i64 to i1, !dbg !59
  br i1 %cond, label %while.body, label %while.end, !dbg !59

while.body:                                       ; preds = %while.cond
  %v3 = load i64, ptr %v, align 8, !dbg !60, !tbaa !11
  %divisor4 = load i64, ptr %divisor, align 8, !dbg !60, !tbaa !11
  %div = sdiv i64 %v3, %divisor4, !dbg !60
  %digit = alloca i64, align 8, !dbg !60
  store i64 %div, ptr %digit, align 8, !dbg !60
    #dbg_declare(ptr %digit, !49, !DIExpression(), !61)
  %rem = srem i64 %div, 16, !dbg !62
  %nibble = alloca i64, align 8, !dbg !62
  store i64 %rem, ptr %nibble, align 8, !dbg !62
    #dbg_declare(ptr %nibble, !50, !DIExpression(), !63)
  %out5 = load i64, ptr %out, align 8, !dbg !64, !tbaa !11
  %call = call i64 @hash_util_hex_nibble(i64 %rem), !dbg !64
  %call6 = call i64 @__vela_string_concat(i64 %out5, i64 %call), !dbg !64
  store i64 %call6, ptr %out, align 8, !dbg !64, !tbaa !11
  %v7 = load i64, ptr %v, align 8, !dbg !65, !tbaa !11
  %divisor8 = load i64, ptr %divisor, align 8, !dbg !65, !tbaa !11
  %rem9 = srem i64 %v7, %divisor8, !dbg !65
  store i64 %rem9, ptr %v, align 8, !dbg !65, !tbaa !11
  %divisor10 = load i64, ptr %divisor, align 8, !dbg !65, !tbaa !11
  %gt = icmp sgt i64 %divisor10, 1, !dbg !65
  %gt.i64 = zext i1 %gt to i64, !dbg !65
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !65
  br i1 %cond11, label %then, label %else, !dbg !65

while.end:                                        ; preds = %while.cond
  %out15 = load i64, ptr %out, align 8, !dbg !66, !tbaa !11
  ret i64 %out15, !dbg !66

then:                                             ; preds = %while.body
  %divisor12 = load i64, ptr %divisor, align 8, !dbg !67, !tbaa !11
  %div13 = sdiv i64 %divisor12, 16, !dbg !67
  store i64 %div13, ptr %divisor, align 8, !dbg !67, !tbaa !11
  br label %merge, !dbg !67

else:                                             ; preds = %while.body
  br label %merge, !dbg !67

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %div13, %then ], [ 0, %else ], !dbg !67
  %i14 = load i64, ptr %i, align 8, !dbg !68, !tbaa !11
  %add = add i64 %i14, 1, !dbg !68
  store i64 %add, ptr %i, align 8, !dbg !68, !tbaa !11
  br label %while.cond, !dbg !68
}

define i64 @hash_util_i64_to_dec(i64 %0) !dbg !69 {
entry:
  %value = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %value, align 8, !dbg !66
  %value1 = load i64, ptr %value, align 8, !dbg !66, !tbaa !11
  %eq = icmp eq i64 %value1, 0, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !75

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %v = alloca i64, align 8, !dbg !76
  %value2 = load i64, ptr %value, align 8, !dbg !76, !tbaa !11
  store i64 %value2, ptr %v, align 8, !dbg !76, !tbaa !11
    #dbg_declare(ptr %v, !71, !DIExpression(), !77)
  %negative = alloca i64, align 8, !dbg !78
  store i64 0, ptr %negative, align 8, !dbg !78, !tbaa !11
    #dbg_declare(ptr %negative, !72, !DIExpression(), !79)
  %v3 = load i64, ptr %v, align 8, !dbg !78, !tbaa !11
  %lt = icmp slt i64 %v3, 0, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond4, label %then5, label %else6, !dbg !78

then5:                                            ; preds = %merge
  store i64 1, ptr %negative, align 8, !dbg !80, !tbaa !11
  %v8 = load i64, ptr %v, align 8, !dbg !81, !tbaa !11
  %sub = sub i64 0, %v8, !dbg !81
  store i64 %sub, ptr %v, align 8, !dbg !81, !tbaa !11
  br label %merge7, !dbg !81

else6:                                            ; preds = %merge
  br label %merge7, !dbg !81

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !81
  %out = alloca i64, align 8, !dbg !82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !82, !tbaa !11
    #dbg_declare(ptr %out, !73, !DIExpression(), !83)
  br label %while.cond, !dbg !84

while.cond:                                       ; preds = %while.body, %merge7
  %v9 = load i64, ptr %v, align 8, !dbg !84, !tbaa !11
  %gt = icmp sgt i64 %v9, 0, !dbg !84
  %gt.i64 = zext i1 %gt to i64, !dbg !84
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !84
  br i1 %cond10, label %while.body, label %while.end, !dbg !84

while.body:                                       ; preds = %while.cond
  %v11 = load i64, ptr %v, align 8, !dbg !85, !tbaa !11
  %rem = srem i64 %v11, 10, !dbg !85
  %d = alloca i64, align 8, !dbg !85
  store i64 %rem, ptr %d, align 8, !dbg !85
    #dbg_declare(ptr %d, !74, !DIExpression(), !86)
  %call = call i64 @hash_util_hex_nibble(i64 %rem), !dbg !87
  %out12 = load i64, ptr %out, align 8, !dbg !87, !tbaa !11
  %call13 = call i64 @__vela_string_concat(i64 %call, i64 %out12), !dbg !87
  store i64 %call13, ptr %out, align 8, !dbg !87, !tbaa !11
  %v14 = load i64, ptr %v, align 8, !dbg !88, !tbaa !11
  %div = sdiv i64 %v14, 10, !dbg !88
  store i64 %div, ptr %v, align 8, !dbg !88, !tbaa !11
  br label %while.cond, !dbg !88

while.end:                                        ; preds = %while.cond
  %negative15 = load i64, ptr %negative, align 8, !dbg !88, !tbaa !11
  %cond16 = trunc i64 %negative15 to i1, !dbg !88
  br i1 %cond16, label %then17, label %else18, !dbg !88

then17:                                           ; preds = %while.end
  %out20 = load i64, ptr %out, align 8, !dbg !89, !tbaa !11
  %call21 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %out20), !dbg !89
  store i64 %call21, ptr %out, align 8, !dbg !89, !tbaa !11
  br label %merge19, !dbg !89

else18:                                           ; preds = %while.end
  br label %merge19, !dbg !89

merge19:                                          ; preds = %else18, %then17
  %ifval22 = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !89
  %out23 = load i64, ptr %out, align 8, !dbg !90, !tbaa !11
  ret i64 %out23, !dbg !90
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/build/hash_util.vl", directory: ".")
!2 = distinct !DISubprogram(name: "hash_util_fnv1a64", linkageName: "hash_util_fnv1a64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "h", scope: !2, file: !1, line: 31, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 32, type: !7)
!9 = !DILocalVariable(name: "b", scope: !2, file: !1, line: 34, type: !7)
!10 = !DILocation(line: 31, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 31, scope: !2)
!16 = !DILocation(line: 32, column: 5, scope: !2)
!17 = !DILocation(line: 32, scope: !2)
!18 = !DILocation(line: 33, column: 5, scope: !2)
!19 = !DILocation(line: 34, column: 9, scope: !2)
!20 = !DILocation(line: 34, scope: !2)
!21 = !DILocation(line: 35, column: 11, scope: !2)
!22 = !DILocation(line: 36, column: 11, scope: !2)
!23 = !DILocation(line: 37, column: 11, scope: !2)
!24 = !DILocation(line: 39, column: 7, scope: !2)
!25 = !DILocation(line: 40, column: 5, scope: !2)
!26 = distinct !DISubprogram(name: "hash_util_hex_nibble", linkageName: "hash_util_hex_nibble", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 44, column: 18, scope: !26)
!28 = !DILocation(line: 45, column: 18, scope: !26)
!29 = !DILocation(line: 46, column: 18, scope: !26)
!30 = !DILocation(line: 47, column: 18, scope: !26)
!31 = !DILocation(line: 48, column: 18, scope: !26)
!32 = !DILocation(line: 49, column: 18, scope: !26)
!33 = !DILocation(line: 50, column: 18, scope: !26)
!34 = !DILocation(line: 51, column: 18, scope: !26)
!35 = !DILocation(line: 52, column: 18, scope: !26)
!36 = !DILocation(line: 53, column: 18, scope: !26)
!37 = !DILocation(line: 54, column: 18, scope: !26)
!38 = !DILocation(line: 55, column: 18, scope: !26)
!39 = !DILocation(line: 56, column: 18, scope: !26)
!40 = !DILocation(line: 57, column: 18, scope: !26)
!41 = !DILocation(line: 58, column: 18, scope: !26)
!42 = !DILocation(line: 59, column: 5, scope: !26)
!43 = distinct !DISubprogram(name: "hash_util_i64_to_hex16", linkageName: "hash_util_i64_to_hex16", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47, !48, !49, !50}
!45 = !DILocalVariable(name: "v", scope: !43, file: !1, line: 66, type: !7)
!46 = !DILocalVariable(name: "divisor", scope: !43, file: !1, line: 67, type: !7)
!47 = !DILocalVariable(name: "out", scope: !43, file: !1, line: 68, type: !7)
!48 = !DILocalVariable(name: "i", scope: !43, file: !1, line: 69, type: !7)
!49 = !DILocalVariable(name: "digit", scope: !43, file: !1, line: 71, type: !7)
!50 = !DILocalVariable(name: "nibble", scope: !43, file: !1, line: 72, type: !7)
!51 = !DILocation(line: 66, column: 5, scope: !43)
!52 = !DILocation(line: 66, scope: !43)
!53 = !DILocation(line: 67, column: 5, scope: !43)
!54 = !DILocation(line: 67, scope: !43)
!55 = !DILocation(line: 68, column: 5, scope: !43)
!56 = !DILocation(line: 68, scope: !43)
!57 = !DILocation(line: 69, column: 5, scope: !43)
!58 = !DILocation(line: 69, scope: !43)
!59 = !DILocation(line: 70, column: 5, scope: !43)
!60 = !DILocation(line: 71, column: 9, scope: !43)
!61 = !DILocation(line: 71, scope: !43)
!62 = !DILocation(line: 72, column: 9, scope: !43)
!63 = !DILocation(line: 72, scope: !43)
!64 = !DILocation(line: 73, column: 13, scope: !43)
!65 = !DILocation(line: 74, column: 11, scope: !43)
!66 = !DILocation(line: 78, column: 5, scope: !43)
!67 = !DILocation(line: 75, column: 34, scope: !43)
!68 = !DILocation(line: 76, column: 11, scope: !43)
!69 = distinct !DISubprogram(name: "hash_util_i64_to_dec", linkageName: "hash_util_i64_to_dec", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74}
!71 = !DILocalVariable(name: "v", scope: !69, file: !1, line: 83, type: !7)
!72 = !DILocalVariable(name: "negative", scope: !69, file: !1, line: 84, type: !7)
!73 = !DILocalVariable(name: "out", scope: !69, file: !1, line: 89, type: !7)
!74 = !DILocalVariable(name: "d", scope: !69, file: !1, line: 91, type: !7)
!75 = !DILocation(line: 82, column: 21, scope: !69)
!76 = !DILocation(line: 83, column: 5, scope: !69)
!77 = !DILocation(line: 83, scope: !69)
!78 = !DILocation(line: 84, column: 5, scope: !69)
!79 = !DILocation(line: 84, scope: !69)
!80 = !DILocation(line: 86, column: 18, scope: !69)
!81 = !DILocation(line: 87, column: 11, scope: !69)
!82 = !DILocation(line: 89, column: 5, scope: !69)
!83 = !DILocation(line: 89, scope: !69)
!84 = !DILocation(line: 90, column: 5, scope: !69)
!85 = !DILocation(line: 91, column: 9, scope: !69)
!86 = !DILocation(line: 91, scope: !69)
!87 = !DILocation(line: 92, column: 13, scope: !69)
!88 = !DILocation(line: 93, column: 11, scope: !69)
!89 = !DILocation(line: 95, column: 23, scope: !69)
!90 = !DILocation(line: 96, column: 5, scope: !69)
