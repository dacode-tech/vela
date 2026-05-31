; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/base64.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/base64.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\00" }>
@.vstr.1 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" !\00" }>
@.vstr.3 = internal constant <{ i64, [93 x i8] }> <{ i64 92, [93 x i8] c"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\09\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0D\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

define internal i64 @b64_std_alphabet() !dbg !2 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !5
}

define internal i64 @b64_url_alphabet() !dbg !6 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !7
}

define internal i64 @b64_lookup(i64 %0, i64 %1) !dbg !8 {
entry:
  %alphabet = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %alphabet, align 8, !dbg !7
  %byte_val = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %byte_val, align 8, !dbg !7
  %i = alloca i64, align 8, !dbg !9
  store i64 0, ptr %i, align 8, !dbg !9
  br label %for.cond, !dbg !9

for.cond:                                         ; preds = %for.inc, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !9
  %cmp = icmp slt i64 %i1, 64, !dbg !9
  br i1 %cmp, label %for.body, label %for.end, !dbg !9

for.body:                                         ; preds = %for.cond
  %alphabet2 = load i64, ptr %alphabet, align 8, !dbg !9, !tbaa !10
  %i3 = load i64, ptr %i, align 8, !dbg !9, !tbaa !10
  %chr = call i64 @byte_at(i64 %alphabet2, i64 %i3), !dbg !9
  %byte_val4 = load i64, ptr %byte_val, align 8, !dbg !9, !tbaa !10
  %eq = icmp eq i64 %chr, %byte_val4, !dbg !9
  %eq.i64 = zext i1 %eq to i64, !dbg !9
  %cond = trunc i64 %eq.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !14
  %i.next = add i64 %i.cur, 1, !dbg !14
  store i64 %i.next, ptr %i, align 8, !dbg !14
  br label %for.cond, !dbg !14

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !15

then:                                             ; preds = %for.body
  %i5 = load i64, ptr %i, align 8, !dbg !14, !tbaa !10
  ret i64 %i5, !dbg !14

else:                                             ; preds = %for.body
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  br label %for.inc, !dbg !14
}

declare i64 @byte_at(i64, i64)

define internal i64 @b64_byte_chr(i64 %0) !dbg !16 {
entry:
  %val = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %val, align 8, !dbg !15
  %lo = alloca i64, align 8, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %lo, align 8, !dbg !22
    #dbg_declare(ptr %lo, !18, !DIExpression(), !23)
  %hi = alloca i64, align 8, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %hi, align 8, !dbg !24
    #dbg_declare(ptr %hi, !20, !DIExpression(), !25)
  %val1 = load i64, ptr %val, align 8, !dbg !24, !tbaa !10
  %eq = icmp eq i64 %val1, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !26, !tbaa !10
  %eq3 = icmp eq i64 %val2, 9, !dbg !26
  %eq.i644 = zext i1 %eq3 to i64, !dbg !26
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !26
  br i1 %cond5, label %then6, label %else7, !dbg !26

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !27

else7:                                            ; preds = %merge
  br label %merge8, !dbg !27

merge8:                                           ; preds = %else7
  %val9 = load i64, ptr %val, align 8, !dbg !27, !tbaa !10
  %eq10 = icmp eq i64 %val9, 10, !dbg !27
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !27
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !27
  br i1 %cond12, label %then13, label %else14, !dbg !27

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !28

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !28

merge15:                                          ; preds = %else14
  %val16 = load i64, ptr %val, align 8, !dbg !28, !tbaa !10
  %eq17 = icmp eq i64 %val16, 13, !dbg !28
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !28
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !28
  br i1 %cond19, label %then20, label %else21, !dbg !28

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !29

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !29

merge22:                                          ; preds = %else21
  %val23 = load i64, ptr %val, align 8, !dbg !29, !tbaa !10
  %eq24 = icmp eq i64 %val23, 32, !dbg !29
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !29
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !29
  br i1 %cond26, label %then27, label %else28, !dbg !29

then27:                                           ; preds = %merge22
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !30
  ret i64 %call, !dbg !30

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !30

merge29:                                          ; preds = %else28
  %val30 = load i64, ptr %val, align 8, !dbg !30, !tbaa !10
  %eq31 = icmp eq i64 %val30, 33, !dbg !30
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !30
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !30
  br i1 %cond33, label %then34, label %else35, !dbg !30

then34:                                           ; preds = %merge29
  %call37 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !31
  ret i64 %call37, !dbg !31

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !31

merge36:                                          ; preds = %else35
  %val38 = load i64, ptr %val, align 8, !dbg !31, !tbaa !10
  %eq39 = icmp eq i64 %val38, 34, !dbg !31
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !31
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !31
  br i1 %cond41, label %then42, label %else43, !dbg !31

then42:                                           ; preds = %merge36
  %qr = alloca i64, align 8, !dbg !32
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %qr, align 8, !dbg !32
    #dbg_declare(ptr %qr, !21, !DIExpression(), !33)
  %call45 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !34
  ret i64 %call45, !dbg !34

else43:                                           ; preds = %merge36
  br label %merge44, !dbg !34

merge44:                                          ; preds = %else43
  %val46 = load i64, ptr %val, align 8, !dbg !34, !tbaa !10
  %ge = icmp sge i64 %val46, 35, !dbg !34
  %ge.i64 = zext i1 %ge to i64, !dbg !34
  %cond47 = trunc i64 %ge.i64 to i1, !dbg !34
  br i1 %cond47, label %then48, label %else49, !dbg !34

then48:                                           ; preds = %merge44
  %val51 = load i64, ptr %val, align 8, !dbg !34, !tbaa !10
  %le = icmp sle i64 %val51, 126, !dbg !34
  %le.i64 = zext i1 %le to i64, !dbg !34
  %cond52 = trunc i64 %le.i64 to i1, !dbg !34
  br i1 %cond52, label %then53, label %else54, !dbg !34

else49:                                           ; preds = %merge44
  br label %merge50, !dbg !35

merge50:                                          ; preds = %else49, %merge55
  %ifval = phi i64 [ 0, %merge55 ], [ 0, %else49 ], !dbg !35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !36

then53:                                           ; preds = %then48
  %val56 = load i64, ptr %val, align 8, !dbg !35, !tbaa !10
  %sub = sub i64 %val56, 35, !dbg !35
  %val57 = load i64, ptr %val, align 8, !dbg !35, !tbaa !10
  %sub58 = sub i64 %val57, 35, !dbg !35
  %add = add i64 %sub58, 1, !dbg !35
  %call59 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %sub, i64 %add), !dbg !35
  ret i64 %call59, !dbg !35

else54:                                           ; preds = %then48
  br label %merge55, !dbg !35

merge55:                                          ; preds = %else54
  br label %merge50, !dbg !35
}

declare i64 @slice(i64, i64, i64)

define internal i64 @b64_encode_impl(i64 %0, i64 %1, i64 %2) !dbg !37 {
entry:
  %input = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %input, align 8, !dbg !36
  %alphabet = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %alphabet, align 8, !dbg !36
  %use_pad = alloca i64, align 8, !dbg !36
  store i64 %2, ptr %use_pad, align 8, !dbg !36
  %input1 = load i64, ptr %input, align 8, !dbg !69, !tbaa !10
  %call = call i64 @len(i64 %input1), !dbg !69
  %len = alloca i64, align 8, !dbg !69
  store i64 %call, ptr %len, align 8, !dbg !69
    #dbg_declare(ptr %len, !39, !DIExpression(), !70)
  %eq = icmp eq i64 %call, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !72
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !72, !tbaa !10
    #dbg_declare(ptr %result, !40, !DIExpression(), !73)
  %div = sdiv i64 %call, 3, !dbg !74
  %full_groups = alloca i64, align 8, !dbg !74
  store i64 %div, ptr %full_groups, align 8, !dbg !74
    #dbg_declare(ptr %full_groups, !41, !DIExpression(), !75)
  %g = alloca i64, align 8, !dbg !76
  store i64 0, ptr %g, align 8, !dbg !76
  br label %for.cond, !dbg !76

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %g, align 8, !dbg !76
  %cmp = icmp slt i64 %i, %div, !dbg !76
  br i1 %cmp, label %for.body, label %for.end, !dbg !76

for.body:                                         ; preds = %for.cond
  %g2 = load i64, ptr %g, align 8, !dbg !77, !tbaa !10
  %mul = mul i64 %g2, 3, !dbg !77
  %i3 = alloca i64, align 8, !dbg !77
  store i64 %mul, ptr %i3, align 8, !dbg !77
    #dbg_declare(ptr %i3, !42, !DIExpression(), !78)
  %input4 = load i64, ptr %input, align 8, !dbg !79, !tbaa !10
  %chr = call i64 @byte_at(i64 %input4, i64 %mul), !dbg !79
  %b0 = alloca i64, align 8, !dbg !79
  store i64 %chr, ptr %b0, align 8, !dbg !79
    #dbg_declare(ptr %b0, !43, !DIExpression(), !80)
  %input5 = load i64, ptr %input, align 8, !dbg !81, !tbaa !10
  %add = add i64 %mul, 1, !dbg !81
  %chr6 = call i64 @byte_at(i64 %input5, i64 %add), !dbg !81
  %b1 = alloca i64, align 8, !dbg !81
  store i64 %chr6, ptr %b1, align 8, !dbg !81
    #dbg_declare(ptr %b1, !44, !DIExpression(), !82)
  %input7 = load i64, ptr %input, align 8, !dbg !83, !tbaa !10
  %add8 = add i64 %mul, 2, !dbg !83
  %chr9 = call i64 @byte_at(i64 %input7, i64 %add8), !dbg !83
  %b2 = alloca i64, align 8, !dbg !83
  store i64 %chr9, ptr %b2, align 8, !dbg !83
    #dbg_declare(ptr %b2, !45, !DIExpression(), !84)
  %shr = ashr i64 %chr, 2, !dbg !85
  %idx0 = alloca i64, align 8, !dbg !85
  store i64 %shr, ptr %idx0, align 8, !dbg !85
    #dbg_declare(ptr %idx0, !46, !DIExpression(), !86)
  %and = and i64 %chr, 3, !dbg !87
  %shl = shl i64 %and, 4, !dbg !87
  %shr10 = ashr i64 %chr6, 4, !dbg !87
  %or = or i64 %shl, %shr10, !dbg !87
  %idx1 = alloca i64, align 8, !dbg !87
  store i64 %or, ptr %idx1, align 8, !dbg !87
    #dbg_declare(ptr %idx1, !47, !DIExpression(), !88)
  %and11 = and i64 %chr6, 15, !dbg !89
  %shl12 = shl i64 %and11, 2, !dbg !89
  %shr13 = ashr i64 %chr9, 6, !dbg !89
  %or14 = or i64 %shl12, %shr13, !dbg !89
  %idx2 = alloca i64, align 8, !dbg !89
  store i64 %or14, ptr %idx2, align 8, !dbg !89
    #dbg_declare(ptr %idx2, !48, !DIExpression(), !90)
  %and15 = and i64 %chr9, 63, !dbg !91
  %idx3 = alloca i64, align 8, !dbg !91
  store i64 %and15, ptr %idx3, align 8, !dbg !91
    #dbg_declare(ptr %idx3, !49, !DIExpression(), !92)
  %alphabet16 = load i64, ptr %alphabet, align 8, !dbg !93, !tbaa !10
  %add17 = add i64 %shr, 1, !dbg !93
  %call18 = call i64 @slice(i64 %alphabet16, i64 %shr, i64 %add17), !dbg !93
  %c0 = alloca i64, align 8, !dbg !93
  store i64 %call18, ptr %c0, align 8, !dbg !93
    #dbg_declare(ptr %c0, !50, !DIExpression(), !94)
  %alphabet19 = load i64, ptr %alphabet, align 8, !dbg !95, !tbaa !10
  %add20 = add i64 %or, 1, !dbg !95
  %call21 = call i64 @slice(i64 %alphabet19, i64 %or, i64 %add20), !dbg !95
  %c1 = alloca i64, align 8, !dbg !95
  store i64 %call21, ptr %c1, align 8, !dbg !95
    #dbg_declare(ptr %c1, !51, !DIExpression(), !96)
  %alphabet22 = load i64, ptr %alphabet, align 8, !dbg !97, !tbaa !10
  %add23 = add i64 %or14, 1, !dbg !97
  %call24 = call i64 @slice(i64 %alphabet22, i64 %or14, i64 %add23), !dbg !97
  %c2 = alloca i64, align 8, !dbg !97
  store i64 %call24, ptr %c2, align 8, !dbg !97
    #dbg_declare(ptr %c2, !52, !DIExpression(), !98)
  %alphabet25 = load i64, ptr %alphabet, align 8, !dbg !99, !tbaa !10
  %add26 = add i64 %and15, 1, !dbg !99
  %call27 = call i64 @slice(i64 %alphabet25, i64 %and15, i64 %add26), !dbg !99
  %c3 = alloca i64, align 8, !dbg !99
  store i64 %call27, ptr %c3, align 8, !dbg !99
    #dbg_declare(ptr %c3, !53, !DIExpression(), !100)
  %result28 = load i64, ptr %result, align 8, !dbg !101, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %result28, i64 %call18), !dbg !101
  %concat29 = call i64 @__vela_string_concat(i64 %concat, i64 %call21), !dbg !101
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 %call24), !dbg !101
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 %call27), !dbg !101
  store i64 %concat31, ptr %result, align 8, !dbg !101, !tbaa !10
  br label %for.inc, !dbg !101

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %g, align 8, !dbg !101
  %i.next = add i64 %i.cur, 1, !dbg !101
  store i64 %i.next, ptr %g, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.end:                                          ; preds = %for.cond
  %mul32 = mul i64 %div, 3, !dbg !102
  %rem_start = alloca i64, align 8, !dbg !102
  store i64 %mul32, ptr %rem_start, align 8, !dbg !102
    #dbg_declare(ptr %rem_start, !54, !DIExpression(), !103)
  %sub = sub i64 %call, %mul32, !dbg !104
  %rem = alloca i64, align 8, !dbg !104
  store i64 %sub, ptr %rem, align 8, !dbg !104
    #dbg_declare(ptr %rem, !55, !DIExpression(), !105)
  %eq33 = icmp eq i64 %sub, 1, !dbg !104
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !104
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !104
  br i1 %cond35, label %then36, label %else37, !dbg !104

then36:                                           ; preds = %for.end
  %input39 = load i64, ptr %input, align 8, !dbg !106, !tbaa !10
  %chr40 = call i64 @byte_at(i64 %input39, i64 %mul32), !dbg !106
  %b041 = alloca i64, align 8, !dbg !106
  store i64 %chr40, ptr %b041, align 8, !dbg !106
    #dbg_declare(ptr %b041, !56, !DIExpression(), !107)
  %shr42 = ashr i64 %chr40, 2, !dbg !108
  %idx043 = alloca i64, align 8, !dbg !108
  store i64 %shr42, ptr %idx043, align 8, !dbg !108
    #dbg_declare(ptr %idx043, !57, !DIExpression(), !109)
  %and44 = and i64 %chr40, 3, !dbg !110
  %shl45 = shl i64 %and44, 4, !dbg !110
  %idx146 = alloca i64, align 8, !dbg !110
  store i64 %shl45, ptr %idx146, align 8, !dbg !110
    #dbg_declare(ptr %idx146, !58, !DIExpression(), !111)
  %alphabet47 = load i64, ptr %alphabet, align 8, !dbg !112, !tbaa !10
  %add48 = add i64 %shr42, 1, !dbg !112
  %call49 = call i64 @slice(i64 %alphabet47, i64 %shr42, i64 %add48), !dbg !112
  %c050 = alloca i64, align 8, !dbg !112
  store i64 %call49, ptr %c050, align 8, !dbg !112
    #dbg_declare(ptr %c050, !59, !DIExpression(), !113)
  %alphabet51 = load i64, ptr %alphabet, align 8, !dbg !114, !tbaa !10
  %add52 = add i64 %shl45, 1, !dbg !114
  %call53 = call i64 @slice(i64 %alphabet51, i64 %shl45, i64 %add52), !dbg !114
  %c154 = alloca i64, align 8, !dbg !114
  store i64 %call53, ptr %c154, align 8, !dbg !114
    #dbg_declare(ptr %c154, !60, !DIExpression(), !115)
  %use_pad55 = load i64, ptr %use_pad, align 8, !dbg !114, !tbaa !10
  %cond56 = trunc i64 %use_pad55 to i1, !dbg !114
  br i1 %cond56, label %then57, label %else58, !dbg !114

else37:                                           ; preds = %for.end
  %eq67 = icmp eq i64 %sub, 2, !dbg !116
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !116
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !116
  br i1 %cond69, label %then70, label %else71, !dbg !116

merge38:                                          ; preds = %merge72, %merge59
  %ifval118 = phi i64 [ %ifval, %merge59 ], [ %ifval117, %merge72 ], !dbg !117
  %result119 = load i64, ptr %result, align 8, !dbg !118, !tbaa !10
  ret i64 %result119, !dbg !118

then57:                                           ; preds = %then36
  %result60 = load i64, ptr %result, align 8, !dbg !119, !tbaa !10
  %concat61 = call i64 @__vela_string_concat(i64 %result60, i64 %call49), !dbg !119
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 %call53), !dbg !119
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !119
  store i64 %concat63, ptr %result, align 8, !dbg !119, !tbaa !10
  br label %merge59, !dbg !119

else58:                                           ; preds = %then36
  %result64 = load i64, ptr %result, align 8, !dbg !116, !tbaa !10
  %concat65 = call i64 @__vela_string_concat(i64 %result64, i64 %call49), !dbg !116
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 %call53), !dbg !116
  store i64 %concat66, ptr %result, align 8, !dbg !116, !tbaa !10
  br label %merge59, !dbg !116

merge59:                                          ; preds = %else58, %then57
  %ifval = phi i64 [ %concat63, %then57 ], [ %concat66, %else58 ], !dbg !116
  br label %merge38, !dbg !116

then70:                                           ; preds = %else37
  %input73 = load i64, ptr %input, align 8, !dbg !120, !tbaa !10
  %chr74 = call i64 @byte_at(i64 %input73, i64 %mul32), !dbg !120
  %b075 = alloca i64, align 8, !dbg !120
  store i64 %chr74, ptr %b075, align 8, !dbg !120
    #dbg_declare(ptr %b075, !61, !DIExpression(), !121)
  %input76 = load i64, ptr %input, align 8, !dbg !122, !tbaa !10
  %add77 = add i64 %mul32, 1, !dbg !122
  %chr78 = call i64 @byte_at(i64 %input76, i64 %add77), !dbg !122
  %b179 = alloca i64, align 8, !dbg !122
  store i64 %chr78, ptr %b179, align 8, !dbg !122
    #dbg_declare(ptr %b179, !62, !DIExpression(), !123)
  %shr80 = ashr i64 %chr74, 2, !dbg !124
  %idx081 = alloca i64, align 8, !dbg !124
  store i64 %shr80, ptr %idx081, align 8, !dbg !124
    #dbg_declare(ptr %idx081, !63, !DIExpression(), !125)
  %and82 = and i64 %chr74, 3, !dbg !126
  %shl83 = shl i64 %and82, 4, !dbg !126
  %shr84 = ashr i64 %chr78, 4, !dbg !126
  %or85 = or i64 %shl83, %shr84, !dbg !126
  %idx186 = alloca i64, align 8, !dbg !126
  store i64 %or85, ptr %idx186, align 8, !dbg !126
    #dbg_declare(ptr %idx186, !64, !DIExpression(), !127)
  %and87 = and i64 %chr78, 15, !dbg !128
  %shl88 = shl i64 %and87, 2, !dbg !128
  %idx289 = alloca i64, align 8, !dbg !128
  store i64 %shl88, ptr %idx289, align 8, !dbg !128
    #dbg_declare(ptr %idx289, !65, !DIExpression(), !129)
  %alphabet90 = load i64, ptr %alphabet, align 8, !dbg !130, !tbaa !10
  %add91 = add i64 %shr80, 1, !dbg !130
  %call92 = call i64 @slice(i64 %alphabet90, i64 %shr80, i64 %add91), !dbg !130
  %c093 = alloca i64, align 8, !dbg !130
  store i64 %call92, ptr %c093, align 8, !dbg !130
    #dbg_declare(ptr %c093, !66, !DIExpression(), !131)
  %alphabet94 = load i64, ptr %alphabet, align 8, !dbg !132, !tbaa !10
  %add95 = add i64 %or85, 1, !dbg !132
  %call96 = call i64 @slice(i64 %alphabet94, i64 %or85, i64 %add95), !dbg !132
  %c197 = alloca i64, align 8, !dbg !132
  store i64 %call96, ptr %c197, align 8, !dbg !132
    #dbg_declare(ptr %c197, !67, !DIExpression(), !133)
  %alphabet98 = load i64, ptr %alphabet, align 8, !dbg !134, !tbaa !10
  %add99 = add i64 %shl88, 1, !dbg !134
  %call100 = call i64 @slice(i64 %alphabet98, i64 %shl88, i64 %add99), !dbg !134
  %c2101 = alloca i64, align 8, !dbg !134
  store i64 %call100, ptr %c2101, align 8, !dbg !134
    #dbg_declare(ptr %c2101, !68, !DIExpression(), !135)
  %use_pad102 = load i64, ptr %use_pad, align 8, !dbg !134, !tbaa !10
  %cond103 = trunc i64 %use_pad102 to i1, !dbg !134
  br i1 %cond103, label %then104, label %else105, !dbg !134

else71:                                           ; preds = %else37
  br label %merge72, !dbg !117

merge72:                                          ; preds = %else71, %merge106
  %ifval117 = phi i64 [ %ifval116, %merge106 ], [ 0, %else71 ], !dbg !117
  br label %merge38, !dbg !117

then104:                                          ; preds = %then70
  %result107 = load i64, ptr %result, align 8, !dbg !136, !tbaa !10
  %concat108 = call i64 @__vela_string_concat(i64 %result107, i64 %call92), !dbg !136
  %concat109 = call i64 @__vela_string_concat(i64 %concat108, i64 %call96), !dbg !136
  %concat110 = call i64 @__vela_string_concat(i64 %concat109, i64 %call100), !dbg !136
  %concat111 = call i64 @__vela_string_concat(i64 %concat110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !136
  store i64 %concat111, ptr %result, align 8, !dbg !136, !tbaa !10
  br label %merge106, !dbg !136

else105:                                          ; preds = %then70
  %result112 = load i64, ptr %result, align 8, !dbg !117, !tbaa !10
  %concat113 = call i64 @__vela_string_concat(i64 %result112, i64 %call92), !dbg !117
  %concat114 = call i64 @__vela_string_concat(i64 %concat113, i64 %call96), !dbg !117
  %concat115 = call i64 @__vela_string_concat(i64 %concat114, i64 %call100), !dbg !117
  store i64 %concat115, ptr %result, align 8, !dbg !117, !tbaa !10
  br label %merge106, !dbg !117

merge106:                                         ; preds = %else105, %then104
  %ifval116 = phi i64 [ %concat111, %then104 ], [ %concat115, %else105 ], !dbg !117
  br label %merge72, !dbg !117
}

declare i64 @len(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @b64_decode_impl(i64 %0, i64 %1) !dbg !137 {
entry:
  %input = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %input, align 8, !dbg !118
  %alphabet = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %alphabet, align 8, !dbg !118
  %len = alloca i64, align 8, !dbg !166
  %input1 = load i64, ptr %input, align 8, !dbg !166, !tbaa !10
  %call = call i64 @len(i64 %input1), !dbg !166
  store i64 %call, ptr %len, align 8, !dbg !166, !tbaa !10
    #dbg_declare(ptr %len, !139, !DIExpression(), !167)
  %len2 = load i64, ptr %len, align 8, !dbg !166, !tbaa !10
  %eq = icmp eq i64 %len2, 0, !dbg !166
  %eq.i64 = zext i1 %eq to i64, !dbg !166
  %cond = trunc i64 %eq.i64 to i1, !dbg !166
  br i1 %cond, label %then, label %else, !dbg !166

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %len3 = load i64, ptr %len, align 8, !dbg !168, !tbaa !10
  %gt = icmp sgt i64 %len3, 0, !dbg !168
  %gt.i64 = zext i1 %gt to i64, !dbg !168
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !168
  br i1 %cond4, label %then5, label %else6, !dbg !168

then5:                                            ; preds = %merge
  %input8 = load i64, ptr %input, align 8, !dbg !168, !tbaa !10
  %len9 = load i64, ptr %len, align 8, !dbg !168, !tbaa !10
  %sub = sub i64 %len9, 1, !dbg !168
  %chr = call i64 @byte_at(i64 %input8, i64 %sub), !dbg !168
  %eq10 = icmp eq i64 %chr, 61, !dbg !168
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !168
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !168
  br i1 %cond12, label %then13, label %else14, !dbg !168

else6:                                            ; preds = %merge
  br label %merge7, !dbg !169

merge7:                                           ; preds = %else6, %merge15
  %ifval18 = phi i64 [ %ifval, %merge15 ], [ 0, %else6 ], !dbg !169
  %len19 = load i64, ptr %len, align 8, !dbg !169, !tbaa !10
  %gt20 = icmp sgt i64 %len19, 0, !dbg !169
  %gt.i6421 = zext i1 %gt20 to i64, !dbg !169
  %cond22 = trunc i64 %gt.i6421 to i1, !dbg !169
  br i1 %cond22, label %then23, label %else24, !dbg !169

then13:                                           ; preds = %then5
  %len16 = load i64, ptr %len, align 8, !dbg !169, !tbaa !10
  %sub17 = sub i64 %len16, 1, !dbg !169
  store i64 %sub17, ptr %len, align 8, !dbg !169, !tbaa !10
  br label %merge15, !dbg !169

else14:                                           ; preds = %then5
  br label %merge15, !dbg !169

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %sub17, %then13 ], [ 0, %else14 ], !dbg !169
  br label %merge7, !dbg !169

then23:                                           ; preds = %merge7
  %input26 = load i64, ptr %input, align 8, !dbg !169, !tbaa !10
  %len27 = load i64, ptr %len, align 8, !dbg !169, !tbaa !10
  %sub28 = sub i64 %len27, 1, !dbg !169
  %chr29 = call i64 @byte_at(i64 %input26, i64 %sub28), !dbg !169
  %eq30 = icmp eq i64 %chr29, 61, !dbg !169
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !169
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !169
  br i1 %cond32, label %then33, label %else34, !dbg !169

else24:                                           ; preds = %merge7
  br label %merge25, !dbg !170

merge25:                                          ; preds = %else24, %merge35
  %ifval39 = phi i64 [ %ifval38, %merge35 ], [ 0, %else24 ], !dbg !170
  %result = alloca i64, align 8, !dbg !171
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !171, !tbaa !10
    #dbg_declare(ptr %result, !140, !DIExpression(), !172)
  %len40 = load i64, ptr %len, align 8, !dbg !173, !tbaa !10
  %div = sdiv i64 %len40, 4, !dbg !173
  %full_groups = alloca i64, align 8, !dbg !173
  store i64 %div, ptr %full_groups, align 8, !dbg !173
    #dbg_declare(ptr %full_groups, !141, !DIExpression(), !174)
  %g = alloca i64, align 8, !dbg !175
  store i64 0, ptr %g, align 8, !dbg !175
  br label %for.cond, !dbg !175

then33:                                           ; preds = %then23
  %len36 = load i64, ptr %len, align 8, !dbg !170, !tbaa !10
  %sub37 = sub i64 %len36, 1, !dbg !170
  store i64 %sub37, ptr %len, align 8, !dbg !170, !tbaa !10
  br label %merge35, !dbg !170

else34:                                           ; preds = %then23
  br label %merge35, !dbg !170

merge35:                                          ; preds = %else34, %then33
  %ifval38 = phi i64 [ %sub37, %then33 ], [ 0, %else34 ], !dbg !170
  br label %merge25, !dbg !170

for.cond:                                         ; preds = %for.inc, %merge25
  %i = load i64, ptr %g, align 8, !dbg !175
  %cmp = icmp slt i64 %i, %div, !dbg !175
  br i1 %cmp, label %for.body, label %for.end, !dbg !175

for.body:                                         ; preds = %for.cond
  %g41 = load i64, ptr %g, align 8, !dbg !176, !tbaa !10
  %mul = mul i64 %g41, 4, !dbg !176
  %i42 = alloca i64, align 8, !dbg !176
  store i64 %mul, ptr %i42, align 8, !dbg !176
    #dbg_declare(ptr %i42, !142, !DIExpression(), !177)
  %alphabet43 = load i64, ptr %alphabet, align 8, !dbg !178, !tbaa !10
  %input44 = load i64, ptr %input, align 8, !dbg !178, !tbaa !10
  %chr45 = call i64 @byte_at(i64 %input44, i64 %mul), !dbg !178
  %call46 = call i64 @b64_lookup(i64 %alphabet43, i64 %chr45), !dbg !178
  %v0 = alloca i64, align 8, !dbg !178
  store i64 %call46, ptr %v0, align 8, !dbg !178
    #dbg_declare(ptr %v0, !143, !DIExpression(), !179)
  %alphabet47 = load i64, ptr %alphabet, align 8, !dbg !180, !tbaa !10
  %input48 = load i64, ptr %input, align 8, !dbg !180, !tbaa !10
  %add = add i64 %mul, 1, !dbg !180
  %chr49 = call i64 @byte_at(i64 %input48, i64 %add), !dbg !180
  %call50 = call i64 @b64_lookup(i64 %alphabet47, i64 %chr49), !dbg !180
  %v1 = alloca i64, align 8, !dbg !180
  store i64 %call50, ptr %v1, align 8, !dbg !180
    #dbg_declare(ptr %v1, !144, !DIExpression(), !181)
  %alphabet51 = load i64, ptr %alphabet, align 8, !dbg !182, !tbaa !10
  %input52 = load i64, ptr %input, align 8, !dbg !182, !tbaa !10
  %add53 = add i64 %mul, 2, !dbg !182
  %chr54 = call i64 @byte_at(i64 %input52, i64 %add53), !dbg !182
  %call55 = call i64 @b64_lookup(i64 %alphabet51, i64 %chr54), !dbg !182
  %v2 = alloca i64, align 8, !dbg !182
  store i64 %call55, ptr %v2, align 8, !dbg !182
    #dbg_declare(ptr %v2, !145, !DIExpression(), !183)
  %alphabet56 = load i64, ptr %alphabet, align 8, !dbg !184, !tbaa !10
  %input57 = load i64, ptr %input, align 8, !dbg !184, !tbaa !10
  %add58 = add i64 %mul, 3, !dbg !184
  %chr59 = call i64 @byte_at(i64 %input57, i64 %add58), !dbg !184
  %call60 = call i64 @b64_lookup(i64 %alphabet56, i64 %chr59), !dbg !184
  %v3 = alloca i64, align 8, !dbg !184
  store i64 %call60, ptr %v3, align 8, !dbg !184
    #dbg_declare(ptr %v3, !146, !DIExpression(), !185)
  %lt = icmp slt i64 %call46, 0, !dbg !184
  %lt.i64 = zext i1 %lt to i64, !dbg !184
  %cond61 = trunc i64 %lt.i64 to i1, !dbg !184
  br i1 %cond61, label %then62, label %else63, !dbg !184

for.inc:                                          ; preds = %merge82
  %i.cur = load i64, ptr %g, align 8, !dbg !186
  %i.next = add i64 %i.cur, 1, !dbg !186
  store i64 %i.next, ptr %g, align 8, !dbg !186
  br label %for.cond, !dbg !186

for.end:                                          ; preds = %for.cond
  %mul95 = mul i64 %div, 4, !dbg !187
  %rem_start = alloca i64, align 8, !dbg !187
  store i64 %mul95, ptr %rem_start, align 8, !dbg !187
    #dbg_declare(ptr %rem_start, !153, !DIExpression(), !188)
  %len96 = load i64, ptr %len, align 8, !dbg !189, !tbaa !10
  %sub97 = sub i64 %len96, %mul95, !dbg !189
  %rem = alloca i64, align 8, !dbg !189
  store i64 %sub97, ptr %rem, align 8, !dbg !189
    #dbg_declare(ptr %rem, !154, !DIExpression(), !190)
  %eq98 = icmp eq i64 %sub97, 2, !dbg !189
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !189
  %cond100 = trunc i64 %eq.i6499 to i1, !dbg !189
  br i1 %cond100, label %then101, label %else102, !dbg !189

then62:                                           ; preds = %for.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !191

else63:                                           ; preds = %for.body
  br label %merge64, !dbg !191

merge64:                                          ; preds = %else63
  %lt65 = icmp slt i64 %call50, 0, !dbg !191
  %lt.i6466 = zext i1 %lt65 to i64, !dbg !191
  %cond67 = trunc i64 %lt.i6466 to i1, !dbg !191
  br i1 %cond67, label %then68, label %else69, !dbg !191

then68:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !192

else69:                                           ; preds = %merge64
  br label %merge70, !dbg !192

merge70:                                          ; preds = %else69
  %lt71 = icmp slt i64 %call55, 0, !dbg !192
  %lt.i6472 = zext i1 %lt71 to i64, !dbg !192
  %cond73 = trunc i64 %lt.i6472 to i1, !dbg !192
  br i1 %cond73, label %then74, label %else75, !dbg !192

then74:                                           ; preds = %merge70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !193

else75:                                           ; preds = %merge70
  br label %merge76, !dbg !193

merge76:                                          ; preds = %else75
  %lt77 = icmp slt i64 %call60, 0, !dbg !193
  %lt.i6478 = zext i1 %lt77 to i64, !dbg !193
  %cond79 = trunc i64 %lt.i6478 to i1, !dbg !193
  br i1 %cond79, label %then80, label %else81, !dbg !193

then80:                                           ; preds = %merge76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !194

else81:                                           ; preds = %merge76
  br label %merge82, !dbg !194

merge82:                                          ; preds = %else81
  %shl = shl i64 %call46, 2, !dbg !195
  %shr = ashr i64 %call50, 4, !dbg !195
  %or = or i64 %shl, %shr, !dbg !195
  %byte0 = alloca i64, align 8, !dbg !195
  store i64 %or, ptr %byte0, align 8, !dbg !195
    #dbg_declare(ptr %byte0, !147, !DIExpression(), !196)
  %and = and i64 %call50, 15, !dbg !197
  %shl83 = shl i64 %and, 4, !dbg !197
  %shr84 = ashr i64 %call55, 2, !dbg !197
  %or85 = or i64 %shl83, %shr84, !dbg !197
  %byte1 = alloca i64, align 8, !dbg !197
  store i64 %or85, ptr %byte1, align 8, !dbg !197
    #dbg_declare(ptr %byte1, !148, !DIExpression(), !198)
  %and86 = and i64 %call55, 3, !dbg !199
  %shl87 = shl i64 %and86, 6, !dbg !199
  %or88 = or i64 %shl87, %call60, !dbg !199
  %byte2 = alloca i64, align 8, !dbg !199
  store i64 %or88, ptr %byte2, align 8, !dbg !199
    #dbg_declare(ptr %byte2, !149, !DIExpression(), !200)
  %call89 = call i64 @b64_byte_chr(i64 %or), !dbg !201
  %ch0 = alloca i64, align 8, !dbg !201
  store i64 %call89, ptr %ch0, align 8, !dbg !201
    #dbg_declare(ptr %ch0, !150, !DIExpression(), !202)
  %call90 = call i64 @b64_byte_chr(i64 %or85), !dbg !203
  %ch1 = alloca i64, align 8, !dbg !203
  store i64 %call90, ptr %ch1, align 8, !dbg !203
    #dbg_declare(ptr %ch1, !151, !DIExpression(), !204)
  %call91 = call i64 @b64_byte_chr(i64 %or88), !dbg !205
  %ch2 = alloca i64, align 8, !dbg !205
  store i64 %call91, ptr %ch2, align 8, !dbg !205
    #dbg_declare(ptr %ch2, !152, !DIExpression(), !206)
  %result92 = load i64, ptr %result, align 8, !dbg !186, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %result92, i64 %call89), !dbg !186
  %concat93 = call i64 @__vela_string_concat(i64 %concat, i64 %call90), !dbg !186
  %concat94 = call i64 @__vela_string_concat(i64 %concat93, i64 %call91), !dbg !186
  store i64 %concat94, ptr %result, align 8, !dbg !186, !tbaa !10
  br label %for.inc, !dbg !186

then101:                                          ; preds = %for.end
  %alphabet104 = load i64, ptr %alphabet, align 8, !dbg !207, !tbaa !10
  %input105 = load i64, ptr %input, align 8, !dbg !207, !tbaa !10
  %chr106 = call i64 @byte_at(i64 %input105, i64 %mul95), !dbg !207
  %call107 = call i64 @b64_lookup(i64 %alphabet104, i64 %chr106), !dbg !207
  %v0108 = alloca i64, align 8, !dbg !207
  store i64 %call107, ptr %v0108, align 8, !dbg !207
    #dbg_declare(ptr %v0108, !155, !DIExpression(), !208)
  %alphabet109 = load i64, ptr %alphabet, align 8, !dbg !209, !tbaa !10
  %input110 = load i64, ptr %input, align 8, !dbg !209, !tbaa !10
  %add111 = add i64 %mul95, 1, !dbg !209
  %chr112 = call i64 @byte_at(i64 %input110, i64 %add111), !dbg !209
  %call113 = call i64 @b64_lookup(i64 %alphabet109, i64 %chr112), !dbg !209
  %v1114 = alloca i64, align 8, !dbg !209
  store i64 %call113, ptr %v1114, align 8, !dbg !209
    #dbg_declare(ptr %v1114, !156, !DIExpression(), !210)
  %lt115 = icmp slt i64 %call107, 0, !dbg !209
  %lt.i64116 = zext i1 %lt115 to i64, !dbg !209
  %cond117 = trunc i64 %lt.i64116 to i1, !dbg !209
  br i1 %cond117, label %then118, label %else119, !dbg !209

else102:                                          ; preds = %for.end
  %eq135 = icmp eq i64 %sub97, 3, !dbg !211
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !211
  %cond137 = trunc i64 %eq.i64136 to i1, !dbg !211
  br i1 %cond137, label %then138, label %else139, !dbg !211

merge103:                                         ; preds = %merge140, %merge126
  %ifval193 = phi i64 [ %concat134, %merge126 ], [ %ifval192, %merge140 ], !dbg !212
  %result194 = load i64, ptr %result, align 8, !dbg !213, !tbaa !10
  ret i64 %result194, !dbg !213

then118:                                          ; preds = %then101
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !214

else119:                                          ; preds = %then101
  br label %merge120, !dbg !214

merge120:                                         ; preds = %else119
  %lt121 = icmp slt i64 %call113, 0, !dbg !214
  %lt.i64122 = zext i1 %lt121 to i64, !dbg !214
  %cond123 = trunc i64 %lt.i64122 to i1, !dbg !214
  br i1 %cond123, label %then124, label %else125, !dbg !214

then124:                                          ; preds = %merge120
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !215

else125:                                          ; preds = %merge120
  br label %merge126, !dbg !215

merge126:                                         ; preds = %else125
  %shl127 = shl i64 %call107, 2, !dbg !216
  %shr128 = ashr i64 %call113, 4, !dbg !216
  %or129 = or i64 %shl127, %shr128, !dbg !216
  %byte0130 = alloca i64, align 8, !dbg !216
  store i64 %or129, ptr %byte0130, align 8, !dbg !216
    #dbg_declare(ptr %byte0130, !157, !DIExpression(), !217)
  %call131 = call i64 @b64_byte_chr(i64 %or129), !dbg !218
  %ch0132 = alloca i64, align 8, !dbg !218
  store i64 %call131, ptr %ch0132, align 8, !dbg !218
    #dbg_declare(ptr %ch0132, !158, !DIExpression(), !219)
  %result133 = load i64, ptr %result, align 8, !dbg !211, !tbaa !10
  %concat134 = call i64 @__vela_string_concat(i64 %result133, i64 %call131), !dbg !211
  store i64 %concat134, ptr %result, align 8, !dbg !211, !tbaa !10
  br label %merge103, !dbg !211

then138:                                          ; preds = %else102
  %alphabet141 = load i64, ptr %alphabet, align 8, !dbg !220, !tbaa !10
  %input142 = load i64, ptr %input, align 8, !dbg !220, !tbaa !10
  %chr143 = call i64 @byte_at(i64 %input142, i64 %mul95), !dbg !220
  %call144 = call i64 @b64_lookup(i64 %alphabet141, i64 %chr143), !dbg !220
  %v0145 = alloca i64, align 8, !dbg !220
  store i64 %call144, ptr %v0145, align 8, !dbg !220
    #dbg_declare(ptr %v0145, !159, !DIExpression(), !221)
  %alphabet146 = load i64, ptr %alphabet, align 8, !dbg !222, !tbaa !10
  %input147 = load i64, ptr %input, align 8, !dbg !222, !tbaa !10
  %add148 = add i64 %mul95, 1, !dbg !222
  %chr149 = call i64 @byte_at(i64 %input147, i64 %add148), !dbg !222
  %call150 = call i64 @b64_lookup(i64 %alphabet146, i64 %chr149), !dbg !222
  %v1151 = alloca i64, align 8, !dbg !222
  store i64 %call150, ptr %v1151, align 8, !dbg !222
    #dbg_declare(ptr %v1151, !160, !DIExpression(), !223)
  %alphabet152 = load i64, ptr %alphabet, align 8, !dbg !224, !tbaa !10
  %input153 = load i64, ptr %input, align 8, !dbg !224, !tbaa !10
  %add154 = add i64 %mul95, 2, !dbg !224
  %chr155 = call i64 @byte_at(i64 %input153, i64 %add154), !dbg !224
  %call156 = call i64 @b64_lookup(i64 %alphabet152, i64 %chr155), !dbg !224
  %v2157 = alloca i64, align 8, !dbg !224
  store i64 %call156, ptr %v2157, align 8, !dbg !224
    #dbg_declare(ptr %v2157, !161, !DIExpression(), !225)
  %lt158 = icmp slt i64 %call144, 0, !dbg !224
  %lt.i64159 = zext i1 %lt158 to i64, !dbg !224
  %cond160 = trunc i64 %lt.i64159 to i1, !dbg !224
  br i1 %cond160, label %then161, label %else162, !dbg !224

else139:                                          ; preds = %else102
  br label %merge140, !dbg !212

merge140:                                         ; preds = %else139, %merge175
  %ifval192 = phi i64 [ %concat191, %merge175 ], [ 0, %else139 ], !dbg !212
  br label %merge103, !dbg !212

then161:                                          ; preds = %then138
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !226

else162:                                          ; preds = %then138
  br label %merge163, !dbg !226

merge163:                                         ; preds = %else162
  %lt164 = icmp slt i64 %call150, 0, !dbg !226
  %lt.i64165 = zext i1 %lt164 to i64, !dbg !226
  %cond166 = trunc i64 %lt.i64165 to i1, !dbg !226
  br i1 %cond166, label %then167, label %else168, !dbg !226

then167:                                          ; preds = %merge163
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !227

else168:                                          ; preds = %merge163
  br label %merge169, !dbg !227

merge169:                                         ; preds = %else168
  %lt170 = icmp slt i64 %call156, 0, !dbg !227
  %lt.i64171 = zext i1 %lt170 to i64, !dbg !227
  %cond172 = trunc i64 %lt.i64171 to i1, !dbg !227
  br i1 %cond172, label %then173, label %else174, !dbg !227

then173:                                          ; preds = %merge169
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !228

else174:                                          ; preds = %merge169
  br label %merge175, !dbg !228

merge175:                                         ; preds = %else174
  %shl176 = shl i64 %call144, 2, !dbg !229
  %shr177 = ashr i64 %call150, 4, !dbg !229
  %or178 = or i64 %shl176, %shr177, !dbg !229
  %byte0179 = alloca i64, align 8, !dbg !229
  store i64 %or178, ptr %byte0179, align 8, !dbg !229
    #dbg_declare(ptr %byte0179, !162, !DIExpression(), !230)
  %and180 = and i64 %call150, 15, !dbg !231
  %shl181 = shl i64 %and180, 4, !dbg !231
  %shr182 = ashr i64 %call156, 2, !dbg !231
  %or183 = or i64 %shl181, %shr182, !dbg !231
  %byte1184 = alloca i64, align 8, !dbg !231
  store i64 %or183, ptr %byte1184, align 8, !dbg !231
    #dbg_declare(ptr %byte1184, !163, !DIExpression(), !232)
  %call185 = call i64 @b64_byte_chr(i64 %or178), !dbg !233
  %ch0186 = alloca i64, align 8, !dbg !233
  store i64 %call185, ptr %ch0186, align 8, !dbg !233
    #dbg_declare(ptr %ch0186, !164, !DIExpression(), !234)
  %call187 = call i64 @b64_byte_chr(i64 %or183), !dbg !235
  %ch1188 = alloca i64, align 8, !dbg !235
  store i64 %call187, ptr %ch1188, align 8, !dbg !235
    #dbg_declare(ptr %ch1188, !165, !DIExpression(), !236)
  %result189 = load i64, ptr %result, align 8, !dbg !212, !tbaa !10
  %concat190 = call i64 @__vela_string_concat(i64 %result189, i64 %call185), !dbg !212
  %concat191 = call i64 @__vela_string_concat(i64 %concat190, i64 %call187), !dbg !212
  store i64 %concat191, ptr %result, align 8, !dbg !212, !tbaa !10
  br label %merge140, !dbg !212
}

define i64 @b64_encode(i64 %0) !dbg !237 {
entry:
  %input = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %input, align 8, !dbg !213
  %input1 = load i64, ptr %input, align 8, !dbg !238, !tbaa !10
  %call = call i64 @b64_std_alphabet(), !dbg !238
  %call2 = call i64 @b64_encode_impl(i64 %input1, i64 %call, i64 1), !dbg !238
  ret i64 %call2, !dbg !238
}

define i64 @b64_decode(i64 %0) !dbg !239 {
entry:
  %input = alloca i64, align 8, !dbg !238
  store i64 %0, ptr %input, align 8, !dbg !238
  %input1 = load i64, ptr %input, align 8, !dbg !240, !tbaa !10
  %call = call i64 @b64_std_alphabet(), !dbg !240
  %call2 = call i64 @b64_decode_impl(i64 %input1, i64 %call), !dbg !240
  ret i64 %call2, !dbg !240
}

define i64 @b64_encode_url(i64 %0) !dbg !241 {
entry:
  %input = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %input, align 8, !dbg !240
  %input1 = load i64, ptr %input, align 8, !dbg !242, !tbaa !10
  %call = call i64 @b64_url_alphabet(), !dbg !242
  %call2 = call i64 @b64_encode_impl(i64 %input1, i64 %call, i64 1), !dbg !242
  ret i64 %call2, !dbg !242
}

define i64 @b64_decode_url(i64 %0) !dbg !243 {
entry:
  %input = alloca i64, align 8, !dbg !242
  store i64 %0, ptr %input, align 8, !dbg !242
  %input1 = load i64, ptr %input, align 8, !dbg !244, !tbaa !10
  %call = call i64 @b64_url_alphabet(), !dbg !244
  %call2 = call i64 @b64_decode_impl(i64 %input1, i64 %call), !dbg !244
  ret i64 %call2, !dbg !244
}

define i64 @b64_is_valid(i64 %0) !dbg !245 {
entry:
  %input = alloca i64, align 8, !dbg !244
  store i64 %0, ptr %input, align 8, !dbg !244
  %input1 = load i64, ptr %input, align 8, !dbg !251, !tbaa !10
  %call = call i64 @len(i64 %input1), !dbg !251
  %len = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %len, align 8, !dbg !251
    #dbg_declare(ptr %len, !247, !DIExpression(), !252)
  %eq = icmp eq i64 %call, 0, !dbg !251
  %eq.i64 = zext i1 %eq to i64, !dbg !251
  %cond = trunc i64 %eq.i64 to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

then:                                             ; preds = %entry
  ret i64 1, !dbg !253

else:                                             ; preds = %entry
  br label %merge, !dbg !253

merge:                                            ; preds = %else
  %pad_count = alloca i64, align 8, !dbg !254
  store i64 0, ptr %pad_count, align 8, !dbg !254, !tbaa !10
    #dbg_declare(ptr %pad_count, !248, !DIExpression(), !255)
  %input2 = load i64, ptr %input, align 8, !dbg !254, !tbaa !10
  %sub = sub i64 %call, 1, !dbg !254
  %chr = call i64 @byte_at(i64 %input2, i64 %sub), !dbg !254
  %eq3 = icmp eq i64 %chr, 61, !dbg !254
  %eq.i644 = zext i1 %eq3 to i64, !dbg !254
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !254
  br i1 %cond5, label %then6, label %else7, !dbg !254

then6:                                            ; preds = %merge
  %pad_count9 = load i64, ptr %pad_count, align 8, !dbg !256, !tbaa !10
  %add = add i64 %pad_count9, 1, !dbg !256
  store i64 %add, ptr %pad_count, align 8, !dbg !256, !tbaa !10
  br label %merge8, !dbg !256

else7:                                            ; preds = %merge
  br label %merge8, !dbg !256

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ %add, %then6 ], [ 0, %else7 ], !dbg !256
  %gt = icmp sgt i64 %call, 1, !dbg !256
  %gt.i64 = zext i1 %gt to i64, !dbg !256
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !256
  br i1 %cond10, label %then11, label %else12, !dbg !256

then11:                                           ; preds = %merge8
  %input14 = load i64, ptr %input, align 8, !dbg !256, !tbaa !10
  %sub15 = sub i64 %call, 2, !dbg !256
  %chr16 = call i64 @byte_at(i64 %input14, i64 %sub15), !dbg !256
  %eq17 = icmp eq i64 %chr16, 61, !dbg !256
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !256
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !256
  br i1 %cond19, label %then20, label %else21, !dbg !256

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !257

merge13:                                          ; preds = %else12, %merge22
  %ifval26 = phi i64 [ %ifval25, %merge22 ], [ 0, %else12 ], !dbg !257
  %pad_count27 = load i64, ptr %pad_count, align 8, !dbg !258, !tbaa !10
  %sub28 = sub i64 %call, %pad_count27, !dbg !258
  %data_len = alloca i64, align 8, !dbg !258
  store i64 %sub28, ptr %data_len, align 8, !dbg !258
    #dbg_declare(ptr %data_len, !249, !DIExpression(), !259)
  %call29 = call i64 @b64_std_alphabet(), !dbg !260
  %alphabet = alloca i64, align 8, !dbg !260
  store i64 %call29, ptr %alphabet, align 8, !dbg !260
    #dbg_declare(ptr %alphabet, !250, !DIExpression(), !261)
  %i = alloca i64, align 8, !dbg !262
  store i64 0, ptr %i, align 8, !dbg !262
  br label %for.cond, !dbg !262

then20:                                           ; preds = %then11
  %pad_count23 = load i64, ptr %pad_count, align 8, !dbg !257, !tbaa !10
  %add24 = add i64 %pad_count23, 1, !dbg !257
  store i64 %add24, ptr %pad_count, align 8, !dbg !257, !tbaa !10
  br label %merge22, !dbg !257

else21:                                           ; preds = %then11
  br label %merge22, !dbg !257

merge22:                                          ; preds = %else21, %then20
  %ifval25 = phi i64 [ %add24, %then20 ], [ 0, %else21 ], !dbg !257
  br label %merge13, !dbg !257

for.cond:                                         ; preds = %for.inc, %merge13
  %i30 = load i64, ptr %i, align 8, !dbg !262
  %cmp = icmp slt i64 %i30, %sub28, !dbg !262
  br i1 %cmp, label %for.body, label %for.end, !dbg !262

for.body:                                         ; preds = %for.cond
  %input31 = load i64, ptr %input, align 8, !dbg !262, !tbaa !10
  %i32 = load i64, ptr %i, align 8, !dbg !262, !tbaa !10
  %chr33 = call i64 @byte_at(i64 %input31, i64 %i32), !dbg !262
  %call34 = call i64 @b64_lookup(i64 %call29, i64 %chr33), !dbg !262
  %lt = icmp slt i64 %call34, 0, !dbg !262
  %lt.i64 = zext i1 %lt to i64, !dbg !262
  %cond35 = trunc i64 %lt.i64 to i1, !dbg !262
  br i1 %cond35, label %then36, label %else37, !dbg !262

for.inc:                                          ; preds = %merge38
  %i.cur = load i64, ptr %i, align 8, !dbg !263
  %i.next = add i64 %i.cur, 1, !dbg !263
  store i64 %i.next, ptr %i, align 8, !dbg !263
  br label %for.cond, !dbg !263

for.end:                                          ; preds = %for.cond
  %pad_count39 = load i64, ptr %pad_count, align 8, !dbg !263, !tbaa !10
  %gt40 = icmp sgt i64 %pad_count39, 0, !dbg !263
  %gt.i6441 = zext i1 %gt40 to i64, !dbg !263
  %cond42 = trunc i64 %gt.i6441 to i1, !dbg !263
  br i1 %cond42, label %then43, label %else44, !dbg !263

then36:                                           ; preds = %for.body
  ret i64 0, !dbg !263

else37:                                           ; preds = %for.body
  br label %merge38, !dbg !263

merge38:                                          ; preds = %else37
  br label %for.inc, !dbg !263

then43:                                           ; preds = %for.end
  %rem = srem i64 %call, 4, !dbg !263
  %ne = icmp ne i64 %rem, 0, !dbg !263
  %ne.i64 = zext i1 %ne to i64, !dbg !263
  %cond46 = trunc i64 %ne.i64 to i1, !dbg !263
  br i1 %cond46, label %then47, label %else48, !dbg !263

else44:                                           ; preds = %for.end
  br label %merge45, !dbg !264

merge45:                                          ; preds = %else44, %merge49
  %ifval50 = phi i64 [ 0, %merge49 ], [ 0, %else44 ], !dbg !264
  ret i64 1, !dbg !265

then47:                                           ; preds = %then43
  ret i64 0, !dbg !264

else48:                                           ; preds = %then43
  br label %merge49, !dbg !264

merge49:                                          ; preds = %else48
  br label %merge45, !dbg !264
}

define i64 @b64_encoded_length(i64 %0) !dbg !266 {
entry:
  %input_len = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %input_len, align 8, !dbg !265
  %input_len1 = load i64, ptr %input_len, align 8, !dbg !265, !tbaa !10
  %eq = icmp eq i64 %input_len1, 0, !dbg !265
  %eq.i64 = zext i1 %eq to i64, !dbg !265
  %cond = trunc i64 %eq.i64 to i1, !dbg !265
  br i1 %cond, label %then, label %else, !dbg !265

then:                                             ; preds = %entry
  ret i64 0, !dbg !267

else:                                             ; preds = %entry
  br label %merge, !dbg !267

merge:                                            ; preds = %else
  %input_len2 = load i64, ptr %input_len, align 8, !dbg !268, !tbaa !10
  %add = add i64 %input_len2, 2, !dbg !268
  %div = sdiv i64 %add, 3, !dbg !268
  %mul = mul i64 %div, 4, !dbg !268
  ret i64 %mul, !dbg !268
}

define i64 @b64_decoded_length(i64 %0) !dbg !269 {
entry:
  %encoded_len = alloca i64, align 8, !dbg !268
  store i64 %0, ptr %encoded_len, align 8, !dbg !268
  %encoded_len1 = load i64, ptr %encoded_len, align 8, !dbg !268, !tbaa !10
  %eq = icmp eq i64 %encoded_len1, 0, !dbg !268
  %eq.i64 = zext i1 %eq to i64, !dbg !268
  %cond = trunc i64 %eq.i64 to i1, !dbg !268
  br i1 %cond, label %then, label %else, !dbg !268

then:                                             ; preds = %entry
  ret i64 0, !dbg !270

else:                                             ; preds = %entry
  br label %merge, !dbg !270

merge:                                            ; preds = %else
  %encoded_len2 = load i64, ptr %encoded_len, align 8, !dbg !271, !tbaa !10
  %div = sdiv i64 %encoded_len2, 4, !dbg !271
  %mul = mul i64 %div, 3, !dbg !271
  ret i64 %mul, !dbg !271
}

define i64 @b64_encode_no_pad(i64 %0) !dbg !272 {
entry:
  %input = alloca i64, align 8, !dbg !271
  store i64 %0, ptr %input, align 8, !dbg !271
  %input1 = load i64, ptr %input, align 8, !dbg !273, !tbaa !10
  %call = call i64 @b64_std_alphabet(), !dbg !273
  %call2 = call i64 @b64_encode_impl(i64 %input1, i64 %call, i64 0), !dbg !273
  ret i64 %call2, !dbg !273
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/base64.vl", directory: ".")
!2 = distinct !DISubprogram(name: "b64_std_alphabet", linkageName: "b64_std_alphabet", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 9, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "b64_url_alphabet", linkageName: "b64_url_alphabet", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 14, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "b64_lookup", linkageName: "b64_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 19, column: 5, scope: !8)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 21, column: 13, scope: !8)
!15 = !DILocation(line: 24, column: 5, scope: !8)
!16 = distinct !DISubprogram(name: "b64_byte_chr", linkageName: "b64_byte_chr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !20, !21}
!18 = !DILocalVariable(name: "lo", scope: !16, file: !1, line: 30, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocalVariable(name: "hi", scope: !16, file: !1, line: 31, type: !19)
!21 = !DILocalVariable(name: "qr", scope: !16, file: !1, line: 39, type: !19)
!22 = !DILocation(line: 30, column: 5, scope: !16)
!23 = !DILocation(line: 30, scope: !16)
!24 = !DILocation(line: 31, column: 5, scope: !16)
!25 = !DILocation(line: 31, scope: !16)
!26 = !DILocation(line: 32, column: 19, scope: !16)
!27 = !DILocation(line: 33, column: 19, scope: !16)
!28 = !DILocation(line: 34, column: 20, scope: !16)
!29 = !DILocation(line: 35, column: 20, scope: !16)
!30 = !DILocation(line: 36, column: 20, scope: !16)
!31 = !DILocation(line: 37, column: 20, scope: !16)
!32 = !DILocation(line: 39, column: 9, scope: !16)
!33 = !DILocation(line: 39, scope: !16)
!34 = !DILocation(line: 42, column: 9, scope: !16)
!35 = !DILocation(line: 46, column: 13, scope: !16)
!36 = !DILocation(line: 49, column: 5, scope: !16)
!37 = distinct !DISubprogram(name: "b64_encode_impl", linkageName: "b64_encode_impl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68}
!39 = !DILocalVariable(name: "len", scope: !37, file: !1, line: 54, type: !19)
!40 = !DILocalVariable(name: "result", scope: !37, file: !1, line: 56, type: !19)
!41 = !DILocalVariable(name: "full_groups", scope: !37, file: !1, line: 57, type: !19)
!42 = !DILocalVariable(name: "i", scope: !37, file: !1, line: 61, type: !19)
!43 = !DILocalVariable(name: "b0", scope: !37, file: !1, line: 62, type: !19)
!44 = !DILocalVariable(name: "b1", scope: !37, file: !1, line: 63, type: !19)
!45 = !DILocalVariable(name: "b2", scope: !37, file: !1, line: 64, type: !19)
!46 = !DILocalVariable(name: "idx0", scope: !37, file: !1, line: 65, type: !19)
!47 = !DILocalVariable(name: "idx1", scope: !37, file: !1, line: 66, type: !19)
!48 = !DILocalVariable(name: "idx2", scope: !37, file: !1, line: 67, type: !19)
!49 = !DILocalVariable(name: "idx3", scope: !37, file: !1, line: 68, type: !19)
!50 = !DILocalVariable(name: "c0", scope: !37, file: !1, line: 69, type: !19)
!51 = !DILocalVariable(name: "c1", scope: !37, file: !1, line: 70, type: !19)
!52 = !DILocalVariable(name: "c2", scope: !37, file: !1, line: 71, type: !19)
!53 = !DILocalVariable(name: "c3", scope: !37, file: !1, line: 72, type: !19)
!54 = !DILocalVariable(name: "rem_start", scope: !37, file: !1, line: 77, type: !19)
!55 = !DILocalVariable(name: "rem", scope: !37, file: !1, line: 78, type: !19)
!56 = !DILocalVariable(name: "b0", scope: !37, file: !1, line: 80, type: !19)
!57 = !DILocalVariable(name: "idx0", scope: !37, file: !1, line: 81, type: !19)
!58 = !DILocalVariable(name: "idx1", scope: !37, file: !1, line: 82, type: !19)
!59 = !DILocalVariable(name: "c0", scope: !37, file: !1, line: 83, type: !19)
!60 = !DILocalVariable(name: "c1", scope: !37, file: !1, line: 84, type: !19)
!61 = !DILocalVariable(name: "b0", scope: !37, file: !1, line: 91, type: !19)
!62 = !DILocalVariable(name: "b1", scope: !37, file: !1, line: 92, type: !19)
!63 = !DILocalVariable(name: "idx0", scope: !37, file: !1, line: 93, type: !19)
!64 = !DILocalVariable(name: "idx1", scope: !37, file: !1, line: 94, type: !19)
!65 = !DILocalVariable(name: "idx2", scope: !37, file: !1, line: 95, type: !19)
!66 = !DILocalVariable(name: "c0", scope: !37, file: !1, line: 96, type: !19)
!67 = !DILocalVariable(name: "c1", scope: !37, file: !1, line: 97, type: !19)
!68 = !DILocalVariable(name: "c2", scope: !37, file: !1, line: 98, type: !19)
!69 = !DILocation(line: 54, column: 5, scope: !37)
!70 = !DILocation(line: 54, scope: !37)
!71 = !DILocation(line: 55, column: 19, scope: !37)
!72 = !DILocation(line: 56, column: 5, scope: !37)
!73 = !DILocation(line: 56, scope: !37)
!74 = !DILocation(line: 57, column: 5, scope: !37)
!75 = !DILocation(line: 57, scope: !37)
!76 = !DILocation(line: 60, column: 5, scope: !37)
!77 = !DILocation(line: 61, column: 9, scope: !37)
!78 = !DILocation(line: 61, scope: !37)
!79 = !DILocation(line: 62, column: 9, scope: !37)
!80 = !DILocation(line: 62, scope: !37)
!81 = !DILocation(line: 63, column: 9, scope: !37)
!82 = !DILocation(line: 63, scope: !37)
!83 = !DILocation(line: 64, column: 9, scope: !37)
!84 = !DILocation(line: 64, scope: !37)
!85 = !DILocation(line: 65, column: 9, scope: !37)
!86 = !DILocation(line: 65, scope: !37)
!87 = !DILocation(line: 66, column: 9, scope: !37)
!88 = !DILocation(line: 66, scope: !37)
!89 = !DILocation(line: 67, column: 9, scope: !37)
!90 = !DILocation(line: 67, scope: !37)
!91 = !DILocation(line: 68, column: 9, scope: !37)
!92 = !DILocation(line: 68, scope: !37)
!93 = !DILocation(line: 69, column: 9, scope: !37)
!94 = !DILocation(line: 69, scope: !37)
!95 = !DILocation(line: 70, column: 9, scope: !37)
!96 = !DILocation(line: 70, scope: !37)
!97 = !DILocation(line: 71, column: 9, scope: !37)
!98 = !DILocation(line: 71, scope: !37)
!99 = !DILocation(line: 72, column: 9, scope: !37)
!100 = !DILocation(line: 72, scope: !37)
!101 = !DILocation(line: 73, column: 16, scope: !37)
!102 = !DILocation(line: 77, column: 5, scope: !37)
!103 = !DILocation(line: 77, scope: !37)
!104 = !DILocation(line: 78, column: 5, scope: !37)
!105 = !DILocation(line: 78, scope: !37)
!106 = !DILocation(line: 80, column: 9, scope: !37)
!107 = !DILocation(line: 80, scope: !37)
!108 = !DILocation(line: 81, column: 9, scope: !37)
!109 = !DILocation(line: 81, scope: !37)
!110 = !DILocation(line: 82, column: 9, scope: !37)
!111 = !DILocation(line: 82, scope: !37)
!112 = !DILocation(line: 83, column: 9, scope: !37)
!113 = !DILocation(line: 83, scope: !37)
!114 = !DILocation(line: 84, column: 9, scope: !37)
!115 = !DILocation(line: 84, scope: !37)
!116 = !DILocation(line: 88, column: 20, scope: !37)
!117 = !DILocation(line: 102, column: 20, scope: !37)
!118 = !DILocation(line: 106, column: 5, scope: !37)
!119 = !DILocation(line: 86, column: 20, scope: !37)
!120 = !DILocation(line: 91, column: 9, scope: !37)
!121 = !DILocation(line: 91, scope: !37)
!122 = !DILocation(line: 92, column: 9, scope: !37)
!123 = !DILocation(line: 92, scope: !37)
!124 = !DILocation(line: 93, column: 9, scope: !37)
!125 = !DILocation(line: 93, scope: !37)
!126 = !DILocation(line: 94, column: 9, scope: !37)
!127 = !DILocation(line: 94, scope: !37)
!128 = !DILocation(line: 95, column: 9, scope: !37)
!129 = !DILocation(line: 95, scope: !37)
!130 = !DILocation(line: 96, column: 9, scope: !37)
!131 = !DILocation(line: 96, scope: !37)
!132 = !DILocation(line: 97, column: 9, scope: !37)
!133 = !DILocation(line: 97, scope: !37)
!134 = !DILocation(line: 98, column: 9, scope: !37)
!135 = !DILocation(line: 98, scope: !37)
!136 = !DILocation(line: 100, column: 20, scope: !37)
!137 = distinct !DISubprogram(name: "b64_decode_impl", linkageName: "b64_decode_impl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165}
!139 = !DILocalVariable(name: "len", scope: !137, file: !1, line: 111, type: !19)
!140 = !DILocalVariable(name: "result", scope: !137, file: !1, line: 122, type: !19)
!141 = !DILocalVariable(name: "full_groups", scope: !137, file: !1, line: 123, type: !19)
!142 = !DILocalVariable(name: "i", scope: !137, file: !1, line: 127, type: !19)
!143 = !DILocalVariable(name: "v0", scope: !137, file: !1, line: 128, type: !19)
!144 = !DILocalVariable(name: "v1", scope: !137, file: !1, line: 129, type: !19)
!145 = !DILocalVariable(name: "v2", scope: !137, file: !1, line: 130, type: !19)
!146 = !DILocalVariable(name: "v3", scope: !137, file: !1, line: 131, type: !19)
!147 = !DILocalVariable(name: "byte0", scope: !137, file: !1, line: 136, type: !19)
!148 = !DILocalVariable(name: "byte1", scope: !137, file: !1, line: 137, type: !19)
!149 = !DILocalVariable(name: "byte2", scope: !137, file: !1, line: 138, type: !19)
!150 = !DILocalVariable(name: "ch0", scope: !137, file: !1, line: 139, type: !19)
!151 = !DILocalVariable(name: "ch1", scope: !137, file: !1, line: 140, type: !19)
!152 = !DILocalVariable(name: "ch2", scope: !137, file: !1, line: 141, type: !19)
!153 = !DILocalVariable(name: "rem_start", scope: !137, file: !1, line: 146, type: !19)
!154 = !DILocalVariable(name: "rem", scope: !137, file: !1, line: 147, type: !19)
!155 = !DILocalVariable(name: "v0", scope: !137, file: !1, line: 149, type: !19)
!156 = !DILocalVariable(name: "v1", scope: !137, file: !1, line: 150, type: !19)
!157 = !DILocalVariable(name: "byte0", scope: !137, file: !1, line: 153, type: !19)
!158 = !DILocalVariable(name: "ch0", scope: !137, file: !1, line: 154, type: !19)
!159 = !DILocalVariable(name: "v0", scope: !137, file: !1, line: 157, type: !19)
!160 = !DILocalVariable(name: "v1", scope: !137, file: !1, line: 158, type: !19)
!161 = !DILocalVariable(name: "v2", scope: !137, file: !1, line: 159, type: !19)
!162 = !DILocalVariable(name: "byte0", scope: !137, file: !1, line: 163, type: !19)
!163 = !DILocalVariable(name: "byte1", scope: !137, file: !1, line: 164, type: !19)
!164 = !DILocalVariable(name: "ch0", scope: !137, file: !1, line: 165, type: !19)
!165 = !DILocalVariable(name: "ch1", scope: !137, file: !1, line: 166, type: !19)
!166 = !DILocation(line: 111, column: 5, scope: !137)
!167 = !DILocation(line: 111, scope: !137)
!168 = !DILocation(line: 112, column: 19, scope: !137)
!169 = !DILocation(line: 116, column: 39, scope: !137)
!170 = !DILocation(line: 119, column: 39, scope: !137)
!171 = !DILocation(line: 122, column: 5, scope: !137)
!172 = !DILocation(line: 122, scope: !137)
!173 = !DILocation(line: 123, column: 5, scope: !137)
!174 = !DILocation(line: 123, scope: !137)
!175 = !DILocation(line: 126, column: 5, scope: !137)
!176 = !DILocation(line: 127, column: 9, scope: !137)
!177 = !DILocation(line: 127, scope: !137)
!178 = !DILocation(line: 128, column: 9, scope: !137)
!179 = !DILocation(line: 128, scope: !137)
!180 = !DILocation(line: 129, column: 9, scope: !137)
!181 = !DILocation(line: 129, scope: !137)
!182 = !DILocation(line: 130, column: 9, scope: !137)
!183 = !DILocation(line: 130, scope: !137)
!184 = !DILocation(line: 131, column: 9, scope: !137)
!185 = !DILocation(line: 131, scope: !137)
!186 = !DILocation(line: 142, column: 16, scope: !137)
!187 = !DILocation(line: 146, column: 5, scope: !137)
!188 = !DILocation(line: 146, scope: !137)
!189 = !DILocation(line: 147, column: 5, scope: !137)
!190 = !DILocation(line: 147, scope: !137)
!191 = !DILocation(line: 132, column: 21, scope: !137)
!192 = !DILocation(line: 133, column: 21, scope: !137)
!193 = !DILocation(line: 134, column: 21, scope: !137)
!194 = !DILocation(line: 135, column: 21, scope: !137)
!195 = !DILocation(line: 136, column: 9, scope: !137)
!196 = !DILocation(line: 136, scope: !137)
!197 = !DILocation(line: 137, column: 9, scope: !137)
!198 = !DILocation(line: 137, scope: !137)
!199 = !DILocation(line: 138, column: 9, scope: !137)
!200 = !DILocation(line: 138, scope: !137)
!201 = !DILocation(line: 139, column: 9, scope: !137)
!202 = !DILocation(line: 139, scope: !137)
!203 = !DILocation(line: 140, column: 9, scope: !137)
!204 = !DILocation(line: 140, scope: !137)
!205 = !DILocation(line: 141, column: 9, scope: !137)
!206 = !DILocation(line: 141, scope: !137)
!207 = !DILocation(line: 149, column: 9, scope: !137)
!208 = !DILocation(line: 149, scope: !137)
!209 = !DILocation(line: 150, column: 9, scope: !137)
!210 = !DILocation(line: 150, scope: !137)
!211 = !DILocation(line: 155, column: 16, scope: !137)
!212 = !DILocation(line: 167, column: 16, scope: !137)
!213 = !DILocation(line: 170, column: 5, scope: !137)
!214 = !DILocation(line: 151, column: 21, scope: !137)
!215 = !DILocation(line: 152, column: 21, scope: !137)
!216 = !DILocation(line: 153, column: 9, scope: !137)
!217 = !DILocation(line: 153, scope: !137)
!218 = !DILocation(line: 154, column: 9, scope: !137)
!219 = !DILocation(line: 154, scope: !137)
!220 = !DILocation(line: 157, column: 9, scope: !137)
!221 = !DILocation(line: 157, scope: !137)
!222 = !DILocation(line: 158, column: 9, scope: !137)
!223 = !DILocation(line: 158, scope: !137)
!224 = !DILocation(line: 159, column: 9, scope: !137)
!225 = !DILocation(line: 159, scope: !137)
!226 = !DILocation(line: 160, column: 21, scope: !137)
!227 = !DILocation(line: 161, column: 21, scope: !137)
!228 = !DILocation(line: 162, column: 21, scope: !137)
!229 = !DILocation(line: 163, column: 9, scope: !137)
!230 = !DILocation(line: 163, scope: !137)
!231 = !DILocation(line: 164, column: 9, scope: !137)
!232 = !DILocation(line: 164, scope: !137)
!233 = !DILocation(line: 165, column: 9, scope: !137)
!234 = !DILocation(line: 165, scope: !137)
!235 = !DILocation(line: 166, column: 9, scope: !137)
!236 = !DILocation(line: 166, scope: !137)
!237 = distinct !DISubprogram(name: "b64_encode", linkageName: "b64_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!238 = !DILocation(line: 177, column: 5, scope: !237)
!239 = distinct !DISubprogram(name: "b64_decode", linkageName: "b64_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 182, column: 5, scope: !239)
!241 = distinct !DISubprogram(name: "b64_encode_url", linkageName: "b64_encode_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!242 = !DILocation(line: 187, column: 5, scope: !241)
!243 = distinct !DISubprogram(name: "b64_decode_url", linkageName: "b64_decode_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!244 = !DILocation(line: 192, column: 5, scope: !243)
!245 = distinct !DISubprogram(name: "b64_is_valid", linkageName: "b64_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !246)
!246 = !{!247, !248, !249, !250}
!247 = !DILocalVariable(name: "len", scope: !245, file: !1, line: 197, type: !19)
!248 = !DILocalVariable(name: "pad_count", scope: !245, file: !1, line: 201, type: !19)
!249 = !DILocalVariable(name: "data_len", scope: !245, file: !1, line: 207, type: !19)
!250 = !DILocalVariable(name: "alphabet", scope: !245, file: !1, line: 208, type: !19)
!251 = !DILocation(line: 197, column: 5, scope: !245)
!252 = !DILocation(line: 197, scope: !245)
!253 = !DILocation(line: 198, column: 19, scope: !245)
!254 = !DILocation(line: 201, column: 5, scope: !245)
!255 = !DILocation(line: 201, scope: !245)
!256 = !DILocation(line: 202, column: 41, scope: !245)
!257 = !DILocation(line: 204, column: 45, scope: !245)
!258 = !DILocation(line: 207, column: 5, scope: !245)
!259 = !DILocation(line: 207, scope: !245)
!260 = !DILocation(line: 208, column: 5, scope: !245)
!261 = !DILocation(line: 208, scope: !245)
!262 = !DILocation(line: 211, column: 5, scope: !245)
!263 = !DILocation(line: 213, column: 13, scope: !245)
!264 = !DILocation(line: 219, column: 27, scope: !245)
!265 = !DILocation(line: 222, column: 5, scope: !245)
!266 = distinct !DISubprogram(name: "b64_encoded_length", linkageName: "b64_encoded_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!267 = !DILocation(line: 227, column: 25, scope: !266)
!268 = !DILocation(line: 228, column: 5, scope: !266)
!269 = distinct !DISubprogram(name: "b64_decoded_length", linkageName: "b64_decoded_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!270 = !DILocation(line: 233, column: 27, scope: !269)
!271 = !DILocation(line: 234, column: 5, scope: !269)
!272 = distinct !DISubprogram(name: "b64_encode_no_pad", linkageName: "b64_encode_no_pad", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!273 = !DILocation(line: 239, column: 5, scope: !272)
