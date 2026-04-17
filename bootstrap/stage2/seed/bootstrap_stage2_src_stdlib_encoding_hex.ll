; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/hex.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/hex.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" !\00" }>
@.vstr.1 = internal constant <{ i64, [93 x i8] }> <{ i64 92, [93 x i8] c"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\09\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0D\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.8 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789abcdef\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.13 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789abcdef\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789ABCDEF\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789abcdef\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"   \00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"  |\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

declare void @println(ptr)

define internal ptr @hex_chr(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %lo = alloca i64, align 8, !dbg !10
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %lo, align 8, !dbg !10
    #dbg_declare(ptr %lo, !6, !DIExpression(), !11)
  %hi = alloca i64, align 8, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %hi, align 8, !dbg !12
    #dbg_declare(ptr %hi, !8, !DIExpression(), !13)
  %val1 = load i64, ptr %val, align 8, !dbg !12
  %eq = icmp eq i64 %val1, 0, !dbg !12
  %eq.i64 = zext i1 %eq to i64, !dbg !12
  %cond = trunc i64 %eq.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !14
  %eq3 = icmp eq i64 %val2, 9, !dbg !14
  %eq.i644 = zext i1 %eq3 to i64, !dbg !14
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !14
  br i1 %cond5, label %then6, label %else7, !dbg !14

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !15

else7:                                            ; preds = %merge
  br label %merge8, !dbg !15

merge8:                                           ; preds = %else7
  %val9 = load i64, ptr %val, align 8, !dbg !15
  %eq10 = icmp eq i64 %val9, 10, !dbg !15
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !15
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !15
  br i1 %cond12, label %then13, label %else14, !dbg !15

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !16

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !16

merge15:                                          ; preds = %else14
  %val16 = load i64, ptr %val, align 8, !dbg !16
  %eq17 = icmp eq i64 %val16, 13, !dbg !16
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !16
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !16
  br i1 %cond19, label %then20, label %else21, !dbg !16

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !17

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !17

merge22:                                          ; preds = %else21
  %val23 = load i64, ptr %val, align 8, !dbg !17
  %eq24 = icmp eq i64 %val23, 32, !dbg !17
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !17
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !17
  br i1 %cond26, label %then27, label %else28, !dbg !17

then27:                                           ; preds = %merge22
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !18
  %r.nat = ptrtoint ptr %call to i64, !dbg !18
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !18

merge29:                                          ; preds = %else28
  %val30 = load i64, ptr %val, align 8, !dbg !18
  %eq31 = icmp eq i64 %val30, 33, !dbg !18
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !18
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !18
  br i1 %cond33, label %then34, label %else35, !dbg !18

then34:                                           ; preds = %merge29
  %call37 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !19
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !19
  %ret.ptr39 = inttoptr i64 %r.nat38 to ptr, !dbg !19
  ret ptr %ret.ptr39, !dbg !19

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !19

merge36:                                          ; preds = %else35
  %val40 = load i64, ptr %val, align 8, !dbg !19
  %eq41 = icmp eq i64 %val40, 34, !dbg !19
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !19
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !19
  br i1 %cond43, label %then44, label %else45, !dbg !19

then44:                                           ; preds = %merge36
  %qr = alloca i64, align 8, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %qr, align 8, !dbg !20
    #dbg_declare(ptr %qr, !9, !DIExpression(), !21)
  %call47 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !22
  %r.nat48 = ptrtoint ptr %call47 to i64, !dbg !22
  %ret.ptr49 = inttoptr i64 %r.nat48 to ptr, !dbg !22
  ret ptr %ret.ptr49, !dbg !22

else45:                                           ; preds = %merge36
  br label %merge46, !dbg !22

merge46:                                          ; preds = %else45
  %val50 = load i64, ptr %val, align 8, !dbg !22
  %ge = icmp sge i64 %val50, 35, !dbg !22
  %ge.i64 = zext i1 %ge to i64, !dbg !22
  %cond51 = trunc i64 %ge.i64 to i1, !dbg !22
  br i1 %cond51, label %then52, label %else53, !dbg !22

then52:                                           ; preds = %merge46
  %val55 = load i64, ptr %val, align 8, !dbg !22
  %le = icmp sle i64 %val55, 126, !dbg !22
  %le.i64 = zext i1 %le to i64, !dbg !22
  %cond56 = trunc i64 %le.i64 to i1, !dbg !22
  br i1 %cond56, label %then57, label %else58, !dbg !22

else53:                                           ; preds = %merge46
  br label %merge54, !dbg !23

merge54:                                          ; preds = %else53, %merge59
  %ifval = phi i64 [ 0, %merge59 ], [ 0, %else53 ], !dbg !23
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !24

then57:                                           ; preds = %then52
  %val60 = load i64, ptr %val, align 8, !dbg !23
  %sub = sub i64 %val60, 35, !dbg !23
  %val61 = load i64, ptr %val, align 8, !dbg !23
  %sub62 = sub i64 %val61, 35, !dbg !23
  %add = add i64 %sub62, 1, !dbg !23
  %call63 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %sub, i64 %add), !dbg !23
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !23
  %ret.ptr65 = inttoptr i64 %r.nat64 to ptr, !dbg !23
  ret ptr %ret.ptr65, !dbg !23

else58:                                           ; preds = %then52
  br label %merge59, !dbg !23

merge59:                                          ; preds = %else58
  br label %merge54, !dbg !23
}

declare ptr @slice(ptr, i64, i64)

define internal i64 @hex_nibble_val(i64 %0) !dbg !25 {
entry:
  %b = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %b, align 8, !dbg !24
  %b1 = load i64, ptr %b, align 8, !dbg !24
  %ge = icmp sge i64 %b1, 48, !dbg !24
  %ge.i64 = zext i1 %ge to i64, !dbg !24
  %cond = trunc i64 %ge.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !24
  %le = icmp sle i64 %b2, 57, !dbg !24
  %le.i64 = zext i1 %le to i64, !dbg !24
  %cond3 = trunc i64 %le.i64 to i1, !dbg !24
  br i1 %cond3, label %then4, label %else5, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !26
  %b8 = load i64, ptr %b, align 8, !dbg !26
  %ge9 = icmp sge i64 %b8, 65, !dbg !26
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !26
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !26
  br i1 %cond11, label %then12, label %else13, !dbg !26

then4:                                            ; preds = %then
  %b7 = load i64, ptr %b, align 8, !dbg !26
  %sub = sub i64 %b7, 48, !dbg !26
  ret i64 %sub, !dbg !26

else5:                                            ; preds = %then
  br label %merge6, !dbg !26

merge6:                                           ; preds = %else5
  br label %merge, !dbg !26

then12:                                           ; preds = %merge
  %b15 = load i64, ptr %b, align 8, !dbg !26
  %le16 = icmp sle i64 %b15, 70, !dbg !26
  %le.i6417 = zext i1 %le16 to i64, !dbg !26
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !26
  br i1 %cond18, label %then19, label %else20, !dbg !26

else13:                                           ; preds = %merge
  br label %merge14, !dbg !27

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !27
  %b25 = load i64, ptr %b, align 8, !dbg !27
  %ge26 = icmp sge i64 %b25, 97, !dbg !27
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !27
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !27
  br i1 %cond28, label %then29, label %else30, !dbg !27

then19:                                           ; preds = %then12
  %b22 = load i64, ptr %b, align 8, !dbg !27
  %sub23 = sub i64 %b22, 65, !dbg !27
  %add = add i64 %sub23, 10, !dbg !27
  ret i64 %add, !dbg !27

else20:                                           ; preds = %then12
  br label %merge21, !dbg !27

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !27

then29:                                           ; preds = %merge14
  %b32 = load i64, ptr %b, align 8, !dbg !27
  %le33 = icmp sle i64 %b32, 102, !dbg !27
  %le.i6434 = zext i1 %le33 to i64, !dbg !27
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !27
  br i1 %cond35, label %then36, label %else37, !dbg !27

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !28

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !28
  ret i64 -1, !dbg !29

then36:                                           ; preds = %then29
  %b39 = load i64, ptr %b, align 8, !dbg !28
  %sub40 = sub i64 %b39, 97, !dbg !28
  %add41 = add i64 %sub40, 10, !dbg !28
  ret i64 %add41, !dbg !28

else37:                                           ; preds = %then29
  br label %merge38, !dbg !28

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !28
}

define internal i1 @hex_is_print(i64 %0) !dbg !30 {
entry:
  %b = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %b, align 8, !dbg !29
  %b1 = load i64, ptr %b, align 8, !dbg !29
  %ge = icmp sge i64 %b1, 32, !dbg !29
  %ge.i64 = zext i1 %ge to i64, !dbg !29
  %cond = trunc i64 %ge.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !29
  %le = icmp sle i64 %b2, 126, !dbg !29
  %le.i64 = zext i1 %le to i64, !dbg !29
  %cond3 = trunc i64 %le.i64 to i1, !dbg !29
  br i1 %cond3, label %then4, label %else5, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !31
  ret i1 false, !dbg !32

then4:                                            ; preds = %then
  ret i1 true, !dbg !31

else5:                                            ; preds = %then
  br label %merge6, !dbg !31

merge6:                                           ; preds = %else5
  br label %merge, !dbg !31
}

define internal ptr @hex_fmt_offset(i64 %0, i64 %1) !dbg !33 {
entry:
  %val = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %val, align 8, !dbg !32
  %width = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %width, align 8, !dbg !32
  %hex_lo = alloca i64, align 8, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %hex_lo, align 8, !dbg !41
    #dbg_declare(ptr %hex_lo, !35, !DIExpression(), !42)
  %val1 = load i64, ptr %val, align 8, !dbg !41
  %eq = icmp eq i64 %val1, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  %zeros = alloca ptr, align 8, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %zeros, align 8, !dbg !43
    #dbg_declare(ptr %zeros, !36, !DIExpression(), !44)
  %width2 = load i64, ptr %width, align 8, !dbg !45
  %i = alloca i64, align 8, !dbg !45
  store i64 0, ptr %i, align 8, !dbg !45
  br label %for.cond, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !47
    #dbg_declare(ptr %result, !37, !DIExpression(), !48)
  %v = alloca i64, align 8, !dbg !49
  %val6 = load i64, ptr %val, align 8, !dbg !49
  store i64 %val6, ptr %v, align 8, !dbg !49
    #dbg_declare(ptr %v, !38, !DIExpression(), !50)
  br label %while.cond, !dbg !51

for.cond:                                         ; preds = %for.inc, %then
  %i3 = load i64, ptr %i, align 8, !dbg !45
  %cmp = icmp slt i64 %i3, %width2, !dbg !45
  br i1 %cmp, label %for.body, label %for.end, !dbg !45

for.body:                                         ; preds = %for.cond
  %zeros4 = load ptr, ptr %zeros, align 8, !dbg !52
  %concat = call ptr @__vela_string_concat(ptr %zeros4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !52
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !52
  store i64 %concat.i64, ptr %zeros, align 8, !dbg !52
  br label %for.inc, !dbg !52

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !52
  %i.next = add i64 %i.cur, 1, !dbg !52
  store i64 %i.next, ptr %i, align 8, !dbg !52
  br label %for.cond, !dbg !52

for.end:                                          ; preds = %for.cond
  %zeros5 = load ptr, ptr %zeros, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %zeros5 to i64, !dbg !46
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46

while.cond:                                       ; preds = %while.body, %merge
  %v7 = load i64, ptr %v, align 8, !dbg !51
  %gt = icmp sgt i64 %v7, 0, !dbg !51
  %gt.i64 = zext i1 %gt to i64, !dbg !51
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !51
  br i1 %cond8, label %while.body, label %while.end, !dbg !51

while.body:                                       ; preds = %while.cond
  %v9 = load i64, ptr %v, align 8, !dbg !53
  %and = and i64 %v9, 15, !dbg !53
  %nibble = alloca i64, align 8, !dbg !53
  store i64 %and, ptr %nibble, align 8, !dbg !53
    #dbg_declare(ptr %nibble, !39, !DIExpression(), !54)
  %add = add i64 %and, 1, !dbg !55
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %and, i64 %add), !dbg !55
  %r.nat = ptrtoint ptr %call to i64, !dbg !55
  %ch = alloca i64, align 8, !dbg !55
  store i64 %r.nat, ptr %ch, align 8, !dbg !55
    #dbg_declare(ptr %ch, !40, !DIExpression(), !56)
  %result10 = load ptr, ptr %result, align 8, !dbg !57
  %concat11 = call ptr @__vela_string_concat(i64 %r.nat, ptr %result10), !dbg !57
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !57
  store i64 %concat.i6412, ptr %result, align 8, !dbg !57
  %v13 = load i64, ptr %v, align 8, !dbg !58
  %shr = ashr i64 %v13, 4, !dbg !58
  store i64 %shr, ptr %v, align 8, !dbg !58
  br label %while.cond, !dbg !58

while.end:                                        ; preds = %while.cond
  br label %while.cond14, !dbg !59

while.cond14:                                     ; preds = %while.body15, %while.end
  %result17 = load ptr, ptr %result, align 8, !dbg !59
  %v.i6418 = ptrtoint ptr %result17 to i64, !dbg !59
  %call19 = call i64 @len(i64 %v.i6418), !dbg !59
  %width20 = load i64, ptr %width, align 8, !dbg !59
  %lt = icmp slt i64 %call19, %width20, !dbg !59
  %lt.i64 = zext i1 %lt to i64, !dbg !59
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !59
  br i1 %cond21, label %while.body15, label %while.end16, !dbg !59

while.body15:                                     ; preds = %while.cond14
  %result22 = load ptr, ptr %result, align 8, !dbg !60
  %concat23 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %result22), !dbg !60
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !60
  store i64 %concat.i6424, ptr %result, align 8, !dbg !60
  br label %while.cond14, !dbg !60

while.end16:                                      ; preds = %while.cond14
  %result25 = load ptr, ptr %result, align 8, !dbg !61
  %v.i6426 = ptrtoint ptr %result25 to i64, !dbg !61
  %ret.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !61
  ret ptr %ret.ptr27, !dbg !61
}

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @len(ptr)

define ptr @hex_encode(ptr %0) !dbg !62 {
entry:
  %input = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %input, align 8, !dbg !61
  %hex_chars = alloca i64, align 8, !dbg !71
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %hex_chars, align 8, !dbg !71
    #dbg_declare(ptr %hex_chars, !64, !DIExpression(), !72)
  %result = alloca ptr, align 8, !dbg !73
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !73
    #dbg_declare(ptr %result, !65, !DIExpression(), !74)
  %input1 = load ptr, ptr %input, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !75
  %call = call i64 @len(i64 %v.i64), !dbg !75
  %i = alloca i64, align 8, !dbg !75
  store i64 0, ptr %i, align 8, !dbg !75
  br label %for.cond, !dbg !75

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !75
  %cmp = icmp slt i64 %i2, %call, !dbg !75
  br i1 %cmp, label %for.body, label %for.end, !dbg !75

for.body:                                         ; preds = %for.cond
  %input3 = load ptr, ptr %input, align 8, !dbg !76
  %v.i644 = ptrtoint ptr %input3 to i64, !dbg !76
  %i5 = load i64, ptr %i, align 8, !dbg !76
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !76
  %b = alloca i64, align 8, !dbg !76
  store i64 %chr, ptr %b, align 8, !dbg !76
    #dbg_declare(ptr %b, !66, !DIExpression(), !77)
  %shr = ashr i64 %chr, 4, !dbg !78
  %hi_nibble = alloca i64, align 8, !dbg !78
  store i64 %shr, ptr %hi_nibble, align 8, !dbg !78
    #dbg_declare(ptr %hi_nibble, !67, !DIExpression(), !79)
  %and = and i64 %chr, 15, !dbg !80
  %lo_nibble = alloca i64, align 8, !dbg !80
  store i64 %and, ptr %lo_nibble, align 8, !dbg !80
    #dbg_declare(ptr %lo_nibble, !68, !DIExpression(), !81)
  %add = add i64 %shr, 1, !dbg !82
  %call6 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %shr, i64 %add), !dbg !82
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !82
  %hi_ch = alloca i64, align 8, !dbg !82
  store i64 %r.nat, ptr %hi_ch, align 8, !dbg !82
    #dbg_declare(ptr %hi_ch, !69, !DIExpression(), !83)
  %add7 = add i64 %and, 1, !dbg !84
  %call8 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %and, i64 %add7), !dbg !84
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !84
  %lo_ch = alloca i64, align 8, !dbg !84
  store i64 %r.nat9, ptr %lo_ch, align 8, !dbg !84
    #dbg_declare(ptr %lo_ch, !70, !DIExpression(), !85)
  %result10 = load ptr, ptr %result, align 8, !dbg !86
  %concat = call ptr @__vela_string_concat(ptr %result10, i64 %r.nat), !dbg !86
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !86
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat9), !dbg !86
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !86
  store i64 %concat.i6412, ptr %result, align 8, !dbg !86
  br label %for.inc, !dbg !86

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !86
  %i.next = add i64 %i.cur, 1, !dbg !86
  store i64 %i.next, ptr %i, align 8, !dbg !86
  br label %for.cond, !dbg !86

for.end:                                          ; preds = %for.cond
  %result13 = load ptr, ptr %result, align 8, !dbg !87
  %v.i6414 = ptrtoint ptr %result13 to i64, !dbg !87
  %ret.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87
}

declare i64 @byte_at(ptr, i64)

define ptr @hex_encode_upper(ptr %0) !dbg !88 {
entry:
  %input = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %input, align 8, !dbg !87
  %hex_chars = alloca i64, align 8, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %hex_chars, align 8, !dbg !97
    #dbg_declare(ptr %hex_chars, !90, !DIExpression(), !98)
  %result = alloca ptr, align 8, !dbg !99
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !99
    #dbg_declare(ptr %result, !91, !DIExpression(), !100)
  %input1 = load ptr, ptr %input, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !101
  %call = call i64 @len(i64 %v.i64), !dbg !101
  %i = alloca i64, align 8, !dbg !101
  store i64 0, ptr %i, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !101
  %cmp = icmp slt i64 %i2, %call, !dbg !101
  br i1 %cmp, label %for.body, label %for.end, !dbg !101

for.body:                                         ; preds = %for.cond
  %input3 = load ptr, ptr %input, align 8, !dbg !102
  %v.i644 = ptrtoint ptr %input3 to i64, !dbg !102
  %i5 = load i64, ptr %i, align 8, !dbg !102
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !102
  %b = alloca i64, align 8, !dbg !102
  store i64 %chr, ptr %b, align 8, !dbg !102
    #dbg_declare(ptr %b, !92, !DIExpression(), !103)
  %shr = ashr i64 %chr, 4, !dbg !104
  %hi_nibble = alloca i64, align 8, !dbg !104
  store i64 %shr, ptr %hi_nibble, align 8, !dbg !104
    #dbg_declare(ptr %hi_nibble, !93, !DIExpression(), !105)
  %and = and i64 %chr, 15, !dbg !106
  %lo_nibble = alloca i64, align 8, !dbg !106
  store i64 %and, ptr %lo_nibble, align 8, !dbg !106
    #dbg_declare(ptr %lo_nibble, !94, !DIExpression(), !107)
  %add = add i64 %shr, 1, !dbg !108
  %call6 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %shr, i64 %add), !dbg !108
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !108
  %hi_ch = alloca i64, align 8, !dbg !108
  store i64 %r.nat, ptr %hi_ch, align 8, !dbg !108
    #dbg_declare(ptr %hi_ch, !95, !DIExpression(), !109)
  %add7 = add i64 %and, 1, !dbg !110
  %call8 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %and, i64 %add7), !dbg !110
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !110
  %lo_ch = alloca i64, align 8, !dbg !110
  store i64 %r.nat9, ptr %lo_ch, align 8, !dbg !110
    #dbg_declare(ptr %lo_ch, !96, !DIExpression(), !111)
  %result10 = load ptr, ptr %result, align 8, !dbg !112
  %concat = call ptr @__vela_string_concat(ptr %result10, i64 %r.nat), !dbg !112
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !112
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat9), !dbg !112
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !112
  store i64 %concat.i6412, ptr %result, align 8, !dbg !112
  br label %for.inc, !dbg !112

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !112
  %i.next = add i64 %i.cur, 1, !dbg !112
  store i64 %i.next, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.end:                                          ; preds = %for.cond
  %result13 = load ptr, ptr %result, align 8, !dbg !113
  %v.i6414 = ptrtoint ptr %result13 to i64, !dbg !113
  %ret.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !113
  ret ptr %ret.ptr, !dbg !113
}

define ptr @hex_decode(ptr %0) !dbg !114 {
entry:
  %input = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %input, align 8, !dbg !113
  %input1 = load ptr, ptr %input, align 8, !dbg !124
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !124
  %call = call i64 @len(i64 %v.i64), !dbg !124
  %len = alloca i64, align 8, !dbg !124
  store i64 %call, ptr %len, align 8, !dbg !124
    #dbg_declare(ptr %len, !116, !DIExpression(), !125)
  %eq = icmp eq i64 %call, 0, !dbg !124
  %eq.i64 = zext i1 %eq to i64, !dbg !124
  %cond = trunc i64 %eq.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %rem = srem i64 %call, 2, !dbg !126
  %ne = icmp ne i64 %rem, 0, !dbg !126
  %ne.i64 = zext i1 %ne to i64, !dbg !126
  %cond2 = trunc i64 %ne.i64 to i1, !dbg !126
  br i1 %cond2, label %then3, label %else4, !dbg !126

then3:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !127

else4:                                            ; preds = %merge
  br label %merge5, !dbg !127

merge5:                                           ; preds = %else4
  %result = alloca ptr, align 8, !dbg !128
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !128
    #dbg_declare(ptr %result, !117, !DIExpression(), !129)
  %div = sdiv i64 %call, 2, !dbg !130
  %pairs = alloca i64, align 8, !dbg !130
  store i64 %div, ptr %pairs, align 8, !dbg !130
    #dbg_declare(ptr %pairs, !118, !DIExpression(), !131)
  %p = alloca i64, align 8, !dbg !132
  store i64 0, ptr %p, align 8, !dbg !132
  br label %for.cond, !dbg !132

for.cond:                                         ; preds = %for.inc, %merge5
  %i = load i64, ptr %p, align 8, !dbg !132
  %cmp = icmp slt i64 %i, %div, !dbg !132
  br i1 %cmp, label %for.body, label %for.end, !dbg !132

for.body:                                         ; preds = %for.cond
  %p6 = load i64, ptr %p, align 8, !dbg !133
  %mul = mul i64 %p6, 2, !dbg !133
  %i7 = alloca i64, align 8, !dbg !133
  store i64 %mul, ptr %i7, align 8, !dbg !133
    #dbg_declare(ptr %i7, !119, !DIExpression(), !134)
  %input8 = load ptr, ptr %input, align 8, !dbg !135
  %v.i649 = ptrtoint ptr %input8 to i64, !dbg !135
  %chr = call i64 @byte_at(i64 %v.i649, i64 %mul), !dbg !135
  %call10 = call i64 @hex_nibble_val(i64 %chr), !dbg !135
  %hi = alloca i64, align 8, !dbg !135
  store i64 %call10, ptr %hi, align 8, !dbg !135
    #dbg_declare(ptr %hi, !120, !DIExpression(), !136)
  %input11 = load ptr, ptr %input, align 8, !dbg !137
  %v.i6412 = ptrtoint ptr %input11 to i64, !dbg !137
  %add = add i64 %mul, 1, !dbg !137
  %chr13 = call i64 @byte_at(i64 %v.i6412, i64 %add), !dbg !137
  %call14 = call i64 @hex_nibble_val(i64 %chr13), !dbg !137
  %lo = alloca i64, align 8, !dbg !137
  store i64 %call14, ptr %lo, align 8, !dbg !137
    #dbg_declare(ptr %lo, !121, !DIExpression(), !138)
  %lt = icmp slt i64 %call10, 0, !dbg !137
  %lt.i64 = zext i1 %lt to i64, !dbg !137
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !137
  br i1 %cond15, label %then16, label %else17, !dbg !137

for.inc:                                          ; preds = %merge24
  %i.cur = load i64, ptr %p, align 8, !dbg !139
  %i.next = add i64 %i.cur, 1, !dbg !139
  store i64 %i.next, ptr %p, align 8, !dbg !139
  br label %for.cond, !dbg !139

for.end:                                          ; preds = %for.cond
  %result27 = load ptr, ptr %result, align 8, !dbg !140
  %v.i6428 = ptrtoint ptr %result27 to i64, !dbg !140
  %ret.ptr = inttoptr i64 %v.i6428 to ptr, !dbg !140
  ret ptr %ret.ptr, !dbg !140

then16:                                           ; preds = %for.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !141

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !141

merge18:                                          ; preds = %else17
  %lt19 = icmp slt i64 %call14, 0, !dbg !141
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !141
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !141
  br i1 %cond21, label %then22, label %else23, !dbg !141

then22:                                           ; preds = %merge18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !142

else23:                                           ; preds = %merge18
  br label %merge24, !dbg !142

merge24:                                          ; preds = %else23
  %shl = shl i64 %call10, 4, !dbg !143
  %or = or i64 %shl, %call14, !dbg !143
  %byte_val = alloca i64, align 8, !dbg !143
  store i64 %or, ptr %byte_val, align 8, !dbg !143
    #dbg_declare(ptr %byte_val, !122, !DIExpression(), !144)
  %call25 = call ptr @hex_chr(i64 %or), !dbg !145
  %r.nat = ptrtoint ptr %call25 to i64, !dbg !145
  %ch = alloca i64, align 8, !dbg !145
  store i64 %r.nat, ptr %ch, align 8, !dbg !145
    #dbg_declare(ptr %ch, !123, !DIExpression(), !146)
  %result26 = load ptr, ptr %result, align 8, !dbg !139
  %concat = call ptr @__vela_string_concat(ptr %result26, i64 %r.nat), !dbg !139
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !139
  store i64 %concat.i64, ptr %result, align 8, !dbg !139
  br label %for.inc, !dbg !139
}

define i1 @hex_is_valid(ptr %0) !dbg !147 {
entry:
  %input = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %input, align 8, !dbg !140
  %input1 = load ptr, ptr %input, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !150
  %call = call i64 @len(i64 %v.i64), !dbg !150
  %len = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %len, align 8, !dbg !150
    #dbg_declare(ptr %len, !149, !DIExpression(), !151)
  %rem = srem i64 %call, 2, !dbg !150
  %ne = icmp ne i64 %rem, 0, !dbg !150
  %ne.i64 = zext i1 %ne to i64, !dbg !150
  %cond = trunc i64 %ne.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  ret i1 false, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !153
  store i64 0, ptr %i, align 8, !dbg !153
  br label %for.cond, !dbg !153

for.cond:                                         ; preds = %for.inc, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !153
  %cmp = icmp slt i64 %i2, %call, !dbg !153
  br i1 %cmp, label %for.body, label %for.end, !dbg !153

for.body:                                         ; preds = %for.cond
  %input3 = load ptr, ptr %input, align 8, !dbg !153
  %v.i644 = ptrtoint ptr %input3 to i64, !dbg !153
  %i5 = load i64, ptr %i, align 8, !dbg !153
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !153
  %call6 = call i64 @hex_nibble_val(i64 %chr), !dbg !153
  %lt = icmp slt i64 %call6, 0, !dbg !153
  %lt.i64 = zext i1 %lt to i64, !dbg !153
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !153
  br i1 %cond7, label %then8, label %else9, !dbg !153

for.inc:                                          ; preds = %merge10
  %i.cur = load i64, ptr %i, align 8, !dbg !154
  %i.next = add i64 %i.cur, 1, !dbg !154
  store i64 %i.next, ptr %i, align 8, !dbg !154
  br label %for.cond, !dbg !154

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !155

then8:                                            ; preds = %for.body
  ret i1 false, !dbg !154

else9:                                            ; preds = %for.body
  br label %merge10, !dbg !154

merge10:                                          ; preds = %else9
  br label %for.inc, !dbg !154
}

define ptr @hex_byte_to_hex(i64 %0) !dbg !156 {
entry:
  %b = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %b, align 8, !dbg !155
  %hex_chars = alloca i64, align 8, !dbg !163
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %hex_chars, align 8, !dbg !163
    #dbg_declare(ptr %hex_chars, !158, !DIExpression(), !164)
  %b1 = load i64, ptr %b, align 8, !dbg !165
  %shr = ashr i64 %b1, 4, !dbg !165
  %hi_nibble = alloca i64, align 8, !dbg !165
  store i64 %shr, ptr %hi_nibble, align 8, !dbg !165
    #dbg_declare(ptr %hi_nibble, !159, !DIExpression(), !166)
  %b2 = load i64, ptr %b, align 8, !dbg !167
  %and = and i64 %b2, 15, !dbg !167
  %lo_nibble = alloca i64, align 8, !dbg !167
  store i64 %and, ptr %lo_nibble, align 8, !dbg !167
    #dbg_declare(ptr %lo_nibble, !160, !DIExpression(), !168)
  %add = add i64 %shr, 1, !dbg !169
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %shr, i64 %add), !dbg !169
  %r.nat = ptrtoint ptr %call to i64, !dbg !169
  %hi_ch = alloca i64, align 8, !dbg !169
  store i64 %r.nat, ptr %hi_ch, align 8, !dbg !169
    #dbg_declare(ptr %hi_ch, !161, !DIExpression(), !170)
  %add3 = add i64 %and, 1, !dbg !171
  %call4 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %and, i64 %add3), !dbg !171
  %r.nat5 = ptrtoint ptr %call4 to i64, !dbg !171
  %lo_ch = alloca i64, align 8, !dbg !171
  store i64 %r.nat5, ptr %lo_ch, align 8, !dbg !171
    #dbg_declare(ptr %lo_ch, !162, !DIExpression(), !172)
  %concat = call ptr @__vela_string_concat(i64 %r.nat, i64 %r.nat5), !dbg !173
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !173
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !173
  ret ptr %ret.ptr, !dbg !173
}

define i64 @hex_hex_to_byte(ptr %0) !dbg !174 {
entry:
  %h = alloca ptr, align 8, !dbg !173
  store ptr %0, ptr %h, align 8, !dbg !173
  %h1 = load ptr, ptr %h, align 8, !dbg !173
  %v.i64 = ptrtoint ptr %h1 to i64, !dbg !173
  %call = call i64 @len(i64 %v.i64), !dbg !173
  %ne = icmp ne i64 %call, 2, !dbg !173
  %ne.i64 = zext i1 %ne to i64, !dbg !173
  %cond = trunc i64 %ne.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %entry
  ret i64 -1, !dbg !178

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else
  %h2 = load ptr, ptr %h, align 8, !dbg !179
  %v.i643 = ptrtoint ptr %h2 to i64, !dbg !179
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !179
  %call4 = call i64 @hex_nibble_val(i64 %chr), !dbg !179
  %hi = alloca i64, align 8, !dbg !179
  store i64 %call4, ptr %hi, align 8, !dbg !179
    #dbg_declare(ptr %hi, !176, !DIExpression(), !180)
  %h5 = load ptr, ptr %h, align 8, !dbg !181
  %v.i646 = ptrtoint ptr %h5 to i64, !dbg !181
  %chr7 = call i64 @byte_at(i64 %v.i646, i64 1), !dbg !181
  %call8 = call i64 @hex_nibble_val(i64 %chr7), !dbg !181
  %lo = alloca i64, align 8, !dbg !181
  store i64 %call8, ptr %lo, align 8, !dbg !181
    #dbg_declare(ptr %lo, !177, !DIExpression(), !182)
  %lt = icmp slt i64 %call4, 0, !dbg !181
  %lt.i64 = zext i1 %lt to i64, !dbg !181
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !181
  br i1 %cond9, label %then10, label %else11, !dbg !181

then10:                                           ; preds = %merge
  ret i64 -1, !dbg !183

else11:                                           ; preds = %merge
  br label %merge12, !dbg !183

merge12:                                          ; preds = %else11
  %lt13 = icmp slt i64 %call8, 0, !dbg !183
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !183
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !183
  br i1 %cond15, label %then16, label %else17, !dbg !183

then16:                                           ; preds = %merge12
  ret i64 -1, !dbg !184

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !184

merge18:                                          ; preds = %else17
  %shl = shl i64 %call4, 4, !dbg !185
  %or = or i64 %shl, %call8, !dbg !185
  ret i64 %or, !dbg !185
}

define i64 @hex_encoded_length(i64 %0) !dbg !186 {
entry:
  %input_len = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %input_len, align 8, !dbg !185
  %input_len1 = load i64, ptr %input_len, align 8, !dbg !187
  %mul = mul i64 %input_len1, 2, !dbg !187
  ret i64 %mul, !dbg !187
}

define ptr @hex_dump(ptr %0, i64 %1) !dbg !188 {
entry:
  %input = alloca ptr, align 8, !dbg !187
  store ptr %0, ptr %input, align 8, !dbg !187
  %bytes_per_line = alloca i64, align 8, !dbg !187
  store i64 %1, ptr %bytes_per_line, align 8, !dbg !187
  %input1 = load ptr, ptr %input, align 8, !dbg !201
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !201
  %call = call i64 @len(i64 %v.i64), !dbg !201
  %len = alloca i64, align 8, !dbg !201
  store i64 %call, ptr %len, align 8, !dbg !201
    #dbg_declare(ptr %len, !190, !DIExpression(), !202)
  %eq = icmp eq i64 %call, 0, !dbg !201
  %eq.i64 = zext i1 %eq to i64, !dbg !201
  %cond = trunc i64 %eq.i64 to i1, !dbg !201
  br i1 %cond, label %then, label %else, !dbg !201

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !203

else:                                             ; preds = %entry
  br label %merge, !dbg !203

merge:                                            ; preds = %else
  %bytes_per_line2 = load i64, ptr %bytes_per_line, align 8, !dbg !203
  %le = icmp sle i64 %bytes_per_line2, 0, !dbg !203
  %le.i64 = zext i1 %le to i64, !dbg !203
  %cond3 = trunc i64 %le.i64 to i1, !dbg !203
  br i1 %cond3, label %then4, label %else5, !dbg !203

then4:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !204

else5:                                            ; preds = %merge
  br label %merge6, !dbg !204

merge6:                                           ; preds = %else5
  %result = alloca ptr, align 8, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !205
    #dbg_declare(ptr %result, !191, !DIExpression(), !206)
  %offset = alloca i64, align 8, !dbg !207
  store i64 0, ptr %offset, align 8, !dbg !207
    #dbg_declare(ptr %offset, !192, !DIExpression(), !208)
  br label %while.cond, !dbg !209

while.cond:                                       ; preds = %merge91, %merge6
  %offset7 = load i64, ptr %offset, align 8, !dbg !209
  %lt = icmp slt i64 %offset7, %call, !dbg !209
  %lt.i64 = zext i1 %lt to i64, !dbg !209
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !209
  br i1 %cond8, label %while.body, label %while.end, !dbg !209

while.body:                                       ; preds = %while.cond
  %offset9 = load i64, ptr %offset, align 8, !dbg !210
  %call10 = call ptr @hex_fmt_offset(i64 %offset9, i64 8), !dbg !210
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !210
  %off_str = alloca i64, align 8, !dbg !210
  store i64 %r.nat, ptr %off_str, align 8, !dbg !210
    #dbg_declare(ptr %off_str, !193, !DIExpression(), !211)
  %hex_part = alloca ptr, align 8, !dbg !212
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %hex_part, align 8, !dbg !212
    #dbg_declare(ptr %hex_part, !194, !DIExpression(), !213)
  %ascii_part = alloca ptr, align 8, !dbg !214
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %ascii_part, align 8, !dbg !214
    #dbg_declare(ptr %ascii_part, !195, !DIExpression(), !215)
  %col = alloca i64, align 8, !dbg !216
  store i64 0, ptr %col, align 8, !dbg !216
    #dbg_declare(ptr %col, !196, !DIExpression(), !217)
  br label %while.cond11, !dbg !218

while.end:                                        ; preds = %while.cond
  %result101 = load ptr, ptr %result, align 8, !dbg !219
  %v.i64102 = ptrtoint ptr %result101 to i64, !dbg !219
  %ret.ptr = inttoptr i64 %v.i64102 to ptr, !dbg !219
  ret ptr %ret.ptr, !dbg !219

while.cond11:                                     ; preds = %merge26, %while.body
  %col14 = load i64, ptr %col, align 8, !dbg !218
  %bytes_per_line15 = load i64, ptr %bytes_per_line, align 8, !dbg !218
  %lt16 = icmp slt i64 %col14, %bytes_per_line15, !dbg !218
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !218
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !218
  br i1 %cond18, label %while.body12, label %while.end13, !dbg !218

while.body12:                                     ; preds = %while.cond11
  %offset19 = load i64, ptr %offset, align 8, !dbg !218
  %col20 = load i64, ptr %col, align 8, !dbg !218
  %add = add i64 %offset19, %col20, !dbg !218
  %lt21 = icmp slt i64 %add, %call, !dbg !218
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !218
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !218
  br i1 %cond23, label %then24, label %else25, !dbg !218

while.end13:                                      ; preds = %while.cond11
  %concat73 = call ptr @__vela_string_concat(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !220
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !220
  %hex_part75 = load ptr, ptr %hex_part, align 8, !dbg !220
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6474, ptr %hex_part75), !dbg !220
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !220
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !220
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !220
  %ascii_part80 = load ptr, ptr %ascii_part, align 8, !dbg !220
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6479, ptr %ascii_part80), !dbg !220
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !220
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !220
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !220
  %line = alloca i64, align 8, !dbg !220
  store i64 %concat.i6484, ptr %line, align 8, !dbg !220
    #dbg_declare(ptr %line, !200, !DIExpression(), !221)
  %offset85 = load i64, ptr %offset, align 8, !dbg !220
  %gt86 = icmp sgt i64 %offset85, 0, !dbg !220
  %gt.i6487 = zext i1 %gt86 to i64, !dbg !220
  %cond88 = trunc i64 %gt.i6487 to i1, !dbg !220
  br i1 %cond88, label %then89, label %else90, !dbg !220

then24:                                           ; preds = %while.body12
  %input27 = load ptr, ptr %input, align 8, !dbg !222
  %v.i6428 = ptrtoint ptr %input27 to i64, !dbg !222
  %offset29 = load i64, ptr %offset, align 8, !dbg !222
  %col30 = load i64, ptr %col, align 8, !dbg !222
  %add31 = add i64 %offset29, %col30, !dbg !222
  %chr = call i64 @byte_at(i64 %v.i6428, i64 %add31), !dbg !222
  %b = alloca i64, align 8, !dbg !222
  store i64 %chr, ptr %b, align 8, !dbg !222
    #dbg_declare(ptr %b, !197, !DIExpression(), !223)
  %call32 = call ptr @hex_byte_to_hex(i64 %chr), !dbg !224
  %r.nat33 = ptrtoint ptr %call32 to i64, !dbg !224
  %hx = alloca i64, align 8, !dbg !224
  store i64 %r.nat33, ptr %hx, align 8, !dbg !224
    #dbg_declare(ptr %hx, !198, !DIExpression(), !225)
  %col34 = load i64, ptr %col, align 8, !dbg !224
  %gt = icmp sgt i64 %col34, 0, !dbg !224
  %gt.i64 = zext i1 %gt to i64, !dbg !224
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !224
  br i1 %cond35, label %then36, label %else37, !dbg !224

else25:                                           ; preds = %while.body12
  %col56 = load i64, ptr %col, align 8, !dbg !226
  %gt57 = icmp sgt i64 %col56, 0, !dbg !226
  %gt.i6458 = zext i1 %gt57 to i64, !dbg !226
  %cond59 = trunc i64 %gt.i6458 to i1, !dbg !226
  br i1 %cond59, label %then60, label %else61, !dbg !226

merge26:                                          ; preds = %merge62, %merge46
  %ifval70 = phi i64 [ %ifval55, %merge46 ], [ %concat.i6469, %merge62 ], !dbg !227
  %col71 = load i64, ptr %col, align 8, !dbg !228
  %add72 = add i64 %col71, 1, !dbg !228
  store i64 %add72, ptr %col, align 8, !dbg !228
  br label %while.cond11, !dbg !228

then36:                                           ; preds = %then24
  %hex_part39 = load ptr, ptr %hex_part, align 8, !dbg !229
  %concat = call ptr @__vela_string_concat(ptr %hex_part39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !229
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !229
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat33), !dbg !229
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !229
  store i64 %concat.i6441, ptr %hex_part, align 8, !dbg !229
  br label %merge38, !dbg !229

else37:                                           ; preds = %then24
  store i64 %r.nat33, ptr %hex_part, align 8, !dbg !230
  br label %merge38, !dbg !230

merge38:                                          ; preds = %else37, %then36
  %ifval = phi i64 [ %concat.i6441, %then36 ], [ %r.nat33, %else37 ], !dbg !230
  %call42 = call i1 @hex_is_print(i64 %chr), !dbg !230
  %p.nat = zext i1 %call42 to i64, !dbg !230
  %cond43 = trunc i64 %p.nat to i1, !dbg !230
  br i1 %cond43, label %then44, label %else45, !dbg !230

then44:                                           ; preds = %merge38
  %call47 = call ptr @hex_chr(i64 %chr), !dbg !231
  %r.nat48 = ptrtoint ptr %call47 to i64, !dbg !231
  %ch = alloca i64, align 8, !dbg !231
  store i64 %r.nat48, ptr %ch, align 8, !dbg !231
    #dbg_declare(ptr %ch, !199, !DIExpression(), !232)
  %ascii_part49 = load ptr, ptr %ascii_part, align 8, !dbg !233
  %concat50 = call ptr @__vela_string_concat(ptr %ascii_part49, i64 %r.nat48), !dbg !233
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !233
  store i64 %concat.i6451, ptr %ascii_part, align 8, !dbg !233
  br label %merge46, !dbg !233

else45:                                           ; preds = %merge38
  %ascii_part52 = load ptr, ptr %ascii_part, align 8, !dbg !226
  %concat53 = call ptr @__vela_string_concat(ptr %ascii_part52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !226
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !226
  store i64 %concat.i6454, ptr %ascii_part, align 8, !dbg !226
  br label %merge46, !dbg !226

merge46:                                          ; preds = %else45, %then44
  %ifval55 = phi i64 [ %concat.i6451, %then44 ], [ %concat.i6454, %else45 ], !dbg !226
  br label %merge26, !dbg !226

then60:                                           ; preds = %else25
  %hex_part63 = load ptr, ptr %hex_part, align 8, !dbg !234
  %concat64 = call ptr @__vela_string_concat(ptr %hex_part63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !234
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !234
  store i64 %concat.i6465, ptr %hex_part, align 8, !dbg !234
  br label %merge62, !dbg !234

else61:                                           ; preds = %else25
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %hex_part, align 8, !dbg !235
  br label %merge62, !dbg !235

merge62:                                          ; preds = %else61, %then60
  %ifval66 = phi i64 [ %concat.i6465, %then60 ], [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), %else61 ], !dbg !235
  %ascii_part67 = load ptr, ptr %ascii_part, align 8, !dbg !227
  %concat68 = call ptr @__vela_string_concat(ptr %ascii_part67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !227
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !227
  store i64 %concat.i6469, ptr %ascii_part, align 8, !dbg !227
  br label %merge26, !dbg !227

then89:                                           ; preds = %while.end13
  %result92 = load ptr, ptr %result, align 8, !dbg !236
  %concat93 = call ptr @__vela_string_concat(ptr %result92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !236
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !236
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 %concat.i6484), !dbg !236
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !236
  store i64 %concat.i6496, ptr %result, align 8, !dbg !236
  br label %merge91, !dbg !236

else90:                                           ; preds = %while.end13
  store i64 %concat.i6484, ptr %result, align 8, !dbg !237
  br label %merge91, !dbg !237

merge91:                                          ; preds = %else90, %then89
  %ifval97 = phi i64 [ %concat.i6496, %then89 ], [ %concat.i6484, %else90 ], !dbg !237
  %offset98 = load i64, ptr %offset, align 8, !dbg !238
  %bytes_per_line99 = load i64, ptr %bytes_per_line, align 8, !dbg !238
  %add100 = add i64 %offset98, %bytes_per_line99, !dbg !238
  store i64 %add100, ptr %offset, align 8, !dbg !238
  br label %while.cond, !dbg !238
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/hex.vl", directory: ".")
!2 = distinct !DISubprogram(name: "hex_chr", linkageName: "hex_chr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "lo", scope: !2, file: !1, line: 11, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "hi", scope: !2, file: !1, line: 12, type: !7)
!9 = !DILocalVariable(name: "qr", scope: !2, file: !1, line: 20, type: !7)
!10 = !DILocation(line: 11, column: 5, scope: !2)
!11 = !DILocation(line: 11, scope: !2)
!12 = !DILocation(line: 12, column: 5, scope: !2)
!13 = !DILocation(line: 12, scope: !2)
!14 = !DILocation(line: 13, column: 19, scope: !2)
!15 = !DILocation(line: 14, column: 19, scope: !2)
!16 = !DILocation(line: 15, column: 20, scope: !2)
!17 = !DILocation(line: 16, column: 20, scope: !2)
!18 = !DILocation(line: 17, column: 20, scope: !2)
!19 = !DILocation(line: 18, column: 20, scope: !2)
!20 = !DILocation(line: 20, column: 9, scope: !2)
!21 = !DILocation(line: 20, scope: !2)
!22 = !DILocation(line: 23, column: 9, scope: !2)
!23 = !DILocation(line: 27, column: 13, scope: !2)
!24 = !DILocation(line: 30, column: 5, scope: !2)
!25 = distinct !DISubprogram(name: "hex_nibble_val", linkageName: "hex_nibble_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 37, column: 22, scope: !25)
!27 = !DILocation(line: 41, column: 22, scope: !25)
!28 = !DILocation(line: 45, column: 23, scope: !25)
!29 = !DILocation(line: 47, column: 5, scope: !25)
!30 = distinct !DISubprogram(name: "hex_is_print", linkageName: "hex_is_print", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 53, column: 23, scope: !30)
!32 = !DILocation(line: 55, column: 5, scope: !30)
!33 = distinct !DISubprogram(name: "hex_fmt_offset", linkageName: "hex_fmt_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37, !38, !39, !40}
!35 = !DILocalVariable(name: "hex_lo", scope: !33, file: !1, line: 60, type: !7)
!36 = !DILocalVariable(name: "zeros", scope: !33, file: !1, line: 62, type: !7)
!37 = !DILocalVariable(name: "result", scope: !33, file: !1, line: 68, type: !7)
!38 = !DILocalVariable(name: "v", scope: !33, file: !1, line: 69, type: !7)
!39 = !DILocalVariable(name: "nibble", scope: !33, file: !1, line: 71, type: !7)
!40 = !DILocalVariable(name: "ch", scope: !33, file: !1, line: 72, type: !7)
!41 = !DILocation(line: 60, column: 5, scope: !33)
!42 = !DILocation(line: 60, scope: !33)
!43 = !DILocation(line: 62, column: 9, scope: !33)
!44 = !DILocation(line: 62, scope: !33)
!45 = !DILocation(line: 63, column: 9, scope: !33)
!46 = !DILocation(line: 66, column: 9, scope: !33)
!47 = !DILocation(line: 68, column: 5, scope: !33)
!48 = !DILocation(line: 68, scope: !33)
!49 = !DILocation(line: 69, column: 5, scope: !33)
!50 = !DILocation(line: 69, scope: !33)
!51 = !DILocation(line: 70, column: 5, scope: !33)
!52 = !DILocation(line: 64, column: 19, scope: !33)
!53 = !DILocation(line: 71, column: 9, scope: !33)
!54 = !DILocation(line: 71, scope: !33)
!55 = !DILocation(line: 72, column: 9, scope: !33)
!56 = !DILocation(line: 72, scope: !33)
!57 = !DILocation(line: 73, column: 16, scope: !33)
!58 = !DILocation(line: 74, column: 11, scope: !33)
!59 = !DILocation(line: 76, column: 5, scope: !33)
!60 = !DILocation(line: 77, column: 16, scope: !33)
!61 = !DILocation(line: 79, column: 5, scope: !33)
!62 = distinct !DISubprogram(name: "hex_encode", linkageName: "hex_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66, !67, !68, !69, !70}
!64 = !DILocalVariable(name: "hex_chars", scope: !62, file: !1, line: 86, type: !7)
!65 = !DILocalVariable(name: "result", scope: !62, file: !1, line: 87, type: !7)
!66 = !DILocalVariable(name: "b", scope: !62, file: !1, line: 89, type: !7)
!67 = !DILocalVariable(name: "hi_nibble", scope: !62, file: !1, line: 90, type: !7)
!68 = !DILocalVariable(name: "lo_nibble", scope: !62, file: !1, line: 91, type: !7)
!69 = !DILocalVariable(name: "hi_ch", scope: !62, file: !1, line: 92, type: !7)
!70 = !DILocalVariable(name: "lo_ch", scope: !62, file: !1, line: 93, type: !7)
!71 = !DILocation(line: 86, column: 5, scope: !62)
!72 = !DILocation(line: 86, scope: !62)
!73 = !DILocation(line: 87, column: 5, scope: !62)
!74 = !DILocation(line: 87, scope: !62)
!75 = !DILocation(line: 88, column: 5, scope: !62)
!76 = !DILocation(line: 89, column: 9, scope: !62)
!77 = !DILocation(line: 89, scope: !62)
!78 = !DILocation(line: 90, column: 9, scope: !62)
!79 = !DILocation(line: 90, scope: !62)
!80 = !DILocation(line: 91, column: 9, scope: !62)
!81 = !DILocation(line: 91, scope: !62)
!82 = !DILocation(line: 92, column: 9, scope: !62)
!83 = !DILocation(line: 92, scope: !62)
!84 = !DILocation(line: 93, column: 9, scope: !62)
!85 = !DILocation(line: 93, scope: !62)
!86 = !DILocation(line: 94, column: 16, scope: !62)
!87 = !DILocation(line: 96, column: 5, scope: !62)
!88 = distinct !DISubprogram(name: "hex_encode_upper", linkageName: "hex_encode_upper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94, !95, !96}
!90 = !DILocalVariable(name: "hex_chars", scope: !88, file: !1, line: 101, type: !7)
!91 = !DILocalVariable(name: "result", scope: !88, file: !1, line: 102, type: !7)
!92 = !DILocalVariable(name: "b", scope: !88, file: !1, line: 104, type: !7)
!93 = !DILocalVariable(name: "hi_nibble", scope: !88, file: !1, line: 105, type: !7)
!94 = !DILocalVariable(name: "lo_nibble", scope: !88, file: !1, line: 106, type: !7)
!95 = !DILocalVariable(name: "hi_ch", scope: !88, file: !1, line: 107, type: !7)
!96 = !DILocalVariable(name: "lo_ch", scope: !88, file: !1, line: 108, type: !7)
!97 = !DILocation(line: 101, column: 5, scope: !88)
!98 = !DILocation(line: 101, scope: !88)
!99 = !DILocation(line: 102, column: 5, scope: !88)
!100 = !DILocation(line: 102, scope: !88)
!101 = !DILocation(line: 103, column: 5, scope: !88)
!102 = !DILocation(line: 104, column: 9, scope: !88)
!103 = !DILocation(line: 104, scope: !88)
!104 = !DILocation(line: 105, column: 9, scope: !88)
!105 = !DILocation(line: 105, scope: !88)
!106 = !DILocation(line: 106, column: 9, scope: !88)
!107 = !DILocation(line: 106, scope: !88)
!108 = !DILocation(line: 107, column: 9, scope: !88)
!109 = !DILocation(line: 107, scope: !88)
!110 = !DILocation(line: 108, column: 9, scope: !88)
!111 = !DILocation(line: 108, scope: !88)
!112 = !DILocation(line: 109, column: 16, scope: !88)
!113 = !DILocation(line: 111, column: 5, scope: !88)
!114 = distinct !DISubprogram(name: "hex_decode", linkageName: "hex_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117, !118, !119, !120, !121, !122, !123}
!116 = !DILocalVariable(name: "len", scope: !114, file: !1, line: 117, type: !7)
!117 = !DILocalVariable(name: "result", scope: !114, file: !1, line: 121, type: !7)
!118 = !DILocalVariable(name: "pairs", scope: !114, file: !1, line: 122, type: !7)
!119 = !DILocalVariable(name: "i", scope: !114, file: !1, line: 124, type: !7)
!120 = !DILocalVariable(name: "hi", scope: !114, file: !1, line: 125, type: !7)
!121 = !DILocalVariable(name: "lo", scope: !114, file: !1, line: 126, type: !7)
!122 = !DILocalVariable(name: "byte_val", scope: !114, file: !1, line: 129, type: !7)
!123 = !DILocalVariable(name: "ch", scope: !114, file: !1, line: 130, type: !7)
!124 = !DILocation(line: 117, column: 5, scope: !114)
!125 = !DILocation(line: 117, scope: !114)
!126 = !DILocation(line: 118, column: 19, scope: !114)
!127 = !DILocation(line: 119, column: 23, scope: !114)
!128 = !DILocation(line: 121, column: 5, scope: !114)
!129 = !DILocation(line: 121, scope: !114)
!130 = !DILocation(line: 122, column: 5, scope: !114)
!131 = !DILocation(line: 122, scope: !114)
!132 = !DILocation(line: 123, column: 5, scope: !114)
!133 = !DILocation(line: 124, column: 9, scope: !114)
!134 = !DILocation(line: 124, scope: !114)
!135 = !DILocation(line: 125, column: 9, scope: !114)
!136 = !DILocation(line: 125, scope: !114)
!137 = !DILocation(line: 126, column: 9, scope: !114)
!138 = !DILocation(line: 126, scope: !114)
!139 = !DILocation(line: 131, column: 16, scope: !114)
!140 = !DILocation(line: 133, column: 5, scope: !114)
!141 = !DILocation(line: 127, column: 21, scope: !114)
!142 = !DILocation(line: 128, column: 21, scope: !114)
!143 = !DILocation(line: 129, column: 9, scope: !114)
!144 = !DILocation(line: 129, scope: !114)
!145 = !DILocation(line: 130, column: 9, scope: !114)
!146 = !DILocation(line: 130, scope: !114)
!147 = distinct !DISubprogram(name: "hex_is_valid", linkageName: "hex_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "len", scope: !147, file: !1, line: 138, type: !7)
!150 = !DILocation(line: 138, column: 5, scope: !147)
!151 = !DILocation(line: 138, scope: !147)
!152 = !DILocation(line: 139, column: 23, scope: !147)
!153 = !DILocation(line: 140, column: 5, scope: !147)
!154 = !DILocation(line: 142, column: 13, scope: !147)
!155 = !DILocation(line: 145, column: 5, scope: !147)
!156 = distinct !DISubprogram(name: "hex_byte_to_hex", linkageName: "hex_byte_to_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160, !161, !162}
!158 = !DILocalVariable(name: "hex_chars", scope: !156, file: !1, line: 150, type: !7)
!159 = !DILocalVariable(name: "hi_nibble", scope: !156, file: !1, line: 151, type: !7)
!160 = !DILocalVariable(name: "lo_nibble", scope: !156, file: !1, line: 152, type: !7)
!161 = !DILocalVariable(name: "hi_ch", scope: !156, file: !1, line: 153, type: !7)
!162 = !DILocalVariable(name: "lo_ch", scope: !156, file: !1, line: 154, type: !7)
!163 = !DILocation(line: 150, column: 5, scope: !156)
!164 = !DILocation(line: 150, scope: !156)
!165 = !DILocation(line: 151, column: 5, scope: !156)
!166 = !DILocation(line: 151, scope: !156)
!167 = !DILocation(line: 152, column: 5, scope: !156)
!168 = !DILocation(line: 152, scope: !156)
!169 = !DILocation(line: 153, column: 5, scope: !156)
!170 = !DILocation(line: 153, scope: !156)
!171 = !DILocation(line: 154, column: 5, scope: !156)
!172 = !DILocation(line: 154, scope: !156)
!173 = !DILocation(line: 155, column: 5, scope: !156)
!174 = distinct !DISubprogram(name: "hex_hex_to_byte", linkageName: "hex_hex_to_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177}
!176 = !DILocalVariable(name: "hi", scope: !174, file: !1, line: 162, type: !7)
!177 = !DILocalVariable(name: "lo", scope: !174, file: !1, line: 163, type: !7)
!178 = !DILocation(line: 161, column: 23, scope: !174)
!179 = !DILocation(line: 162, column: 5, scope: !174)
!180 = !DILocation(line: 162, scope: !174)
!181 = !DILocation(line: 163, column: 5, scope: !174)
!182 = !DILocation(line: 163, scope: !174)
!183 = !DILocation(line: 164, column: 17, scope: !174)
!184 = !DILocation(line: 165, column: 17, scope: !174)
!185 = !DILocation(line: 166, column: 5, scope: !174)
!186 = distinct !DISubprogram(name: "hex_encoded_length", linkageName: "hex_encoded_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!187 = !DILocation(line: 171, column: 5, scope: !186)
!188 = distinct !DISubprogram(name: "hex_dump", linkageName: "hex_dump", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200}
!190 = !DILocalVariable(name: "len", scope: !188, file: !1, line: 177, type: !7)
!191 = !DILocalVariable(name: "result", scope: !188, file: !1, line: 181, type: !7)
!192 = !DILocalVariable(name: "offset", scope: !188, file: !1, line: 182, type: !7)
!193 = !DILocalVariable(name: "off_str", scope: !188, file: !1, line: 185, type: !7)
!194 = !DILocalVariable(name: "hex_part", scope: !188, file: !1, line: 186, type: !7)
!195 = !DILocalVariable(name: "ascii_part", scope: !188, file: !1, line: 187, type: !7)
!196 = !DILocalVariable(name: "col", scope: !188, file: !1, line: 189, type: !7)
!197 = !DILocalVariable(name: "b", scope: !188, file: !1, line: 192, type: !7)
!198 = !DILocalVariable(name: "hx", scope: !188, file: !1, line: 193, type: !7)
!199 = !DILocalVariable(name: "ch", scope: !188, file: !1, line: 200, type: !7)
!200 = !DILocalVariable(name: "line", scope: !188, file: !1, line: 217, type: !7)
!201 = !DILocation(line: 177, column: 5, scope: !188)
!202 = !DILocation(line: 177, scope: !188)
!203 = !DILocation(line: 178, column: 19, scope: !188)
!204 = !DILocation(line: 179, column: 30, scope: !188)
!205 = !DILocation(line: 181, column: 5, scope: !188)
!206 = !DILocation(line: 181, scope: !188)
!207 = !DILocation(line: 182, column: 5, scope: !188)
!208 = !DILocation(line: 182, scope: !188)
!209 = !DILocation(line: 184, column: 5, scope: !188)
!210 = !DILocation(line: 185, column: 9, scope: !188)
!211 = !DILocation(line: 185, scope: !188)
!212 = !DILocation(line: 186, column: 9, scope: !188)
!213 = !DILocation(line: 186, scope: !188)
!214 = !DILocation(line: 187, column: 9, scope: !188)
!215 = !DILocation(line: 187, scope: !188)
!216 = !DILocation(line: 189, column: 9, scope: !188)
!217 = !DILocation(line: 189, scope: !188)
!218 = !DILocation(line: 190, column: 9, scope: !188)
!219 = !DILocation(line: 226, column: 5, scope: !188)
!220 = !DILocation(line: 217, column: 9, scope: !188)
!221 = !DILocation(line: 217, scope: !188)
!222 = !DILocation(line: 192, column: 17, scope: !188)
!223 = !DILocation(line: 192, scope: !188)
!224 = !DILocation(line: 193, column: 17, scope: !188)
!225 = !DILocation(line: 193, scope: !188)
!226 = !DILocation(line: 203, column: 32, scope: !188)
!227 = !DILocation(line: 212, column: 28, scope: !188)
!228 = !DILocation(line: 214, column: 17, scope: !188)
!229 = !DILocation(line: 195, column: 30, scope: !188)
!230 = !DILocation(line: 197, column: 30, scope: !188)
!231 = !DILocation(line: 200, column: 21, scope: !188)
!232 = !DILocation(line: 200, scope: !188)
!233 = !DILocation(line: 201, column: 32, scope: !188)
!234 = !DILocation(line: 208, column: 30, scope: !188)
!235 = !DILocation(line: 210, column: 30, scope: !188)
!236 = !DILocation(line: 219, column: 20, scope: !188)
!237 = !DILocation(line: 221, column: 20, scope: !188)
!238 = !DILocation(line: 223, column: 16, scope: !188)
