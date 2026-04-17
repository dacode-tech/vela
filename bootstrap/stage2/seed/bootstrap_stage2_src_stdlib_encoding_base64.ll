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

declare void @println(ptr)

define internal ptr @b64_std_alphabet() !dbg !2 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define internal ptr @b64_url_alphabet() !dbg !6 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7
}

define internal i64 @b64_lookup(ptr %0, i64 %1) !dbg !8 {
entry:
  %alphabet = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %alphabet, align 8, !dbg !7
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
  %alphabet2 = load ptr, ptr %alphabet, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %alphabet2 to i64, !dbg !9
  %i3 = load i64, ptr %i, align 8, !dbg !9
  %chr = call i64 @byte_at(i64 %v.i64, i64 %i3), !dbg !9
  %byte_val4 = load i64, ptr %byte_val, align 8, !dbg !9
  %eq = icmp eq i64 %chr, %byte_val4, !dbg !9
  %eq.i64 = zext i1 %eq to i64, !dbg !9
  %cond = trunc i64 %eq.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !10
  %i.next = add i64 %i.cur, 1, !dbg !10
  store i64 %i.next, ptr %i, align 8, !dbg !10
  br label %for.cond, !dbg !10

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !11

then:                                             ; preds = %for.body
  %i5 = load i64, ptr %i, align 8, !dbg !10
  ret i64 %i5, !dbg !10

else:                                             ; preds = %for.body
  br label %merge, !dbg !10

merge:                                            ; preds = %else
  br label %for.inc, !dbg !10
}

declare i64 @byte_at(ptr, i64)

define internal ptr @b64_byte_chr(i64 %0) !dbg !12 {
entry:
  %val = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %val, align 8, !dbg !11
  %lo = alloca i64, align 8, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %lo, align 8, !dbg !18
    #dbg_declare(ptr %lo, !14, !DIExpression(), !19)
  %hi = alloca i64, align 8, !dbg !20
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %hi, align 8, !dbg !20
    #dbg_declare(ptr %hi, !16, !DIExpression(), !21)
  %val1 = load i64, ptr %val, align 8, !dbg !20
  %eq = icmp eq i64 %val1, 0, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !22
  %eq3 = icmp eq i64 %val2, 9, !dbg !22
  %eq.i644 = zext i1 %eq3 to i64, !dbg !22
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !22
  br i1 %cond5, label %then6, label %else7, !dbg !22

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !23

else7:                                            ; preds = %merge
  br label %merge8, !dbg !23

merge8:                                           ; preds = %else7
  %val9 = load i64, ptr %val, align 8, !dbg !23
  %eq10 = icmp eq i64 %val9, 10, !dbg !23
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !23
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !23
  br i1 %cond12, label %then13, label %else14, !dbg !23

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !24

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !24

merge15:                                          ; preds = %else14
  %val16 = load i64, ptr %val, align 8, !dbg !24
  %eq17 = icmp eq i64 %val16, 13, !dbg !24
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !24
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !24
  br i1 %cond19, label %then20, label %else21, !dbg !24

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !25

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !25

merge22:                                          ; preds = %else21
  %val23 = load i64, ptr %val, align 8, !dbg !25
  %eq24 = icmp eq i64 %val23, 32, !dbg !25
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !25
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !25
  br i1 %cond26, label %then27, label %else28, !dbg !25

then27:                                           ; preds = %merge22
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !26
  %r.nat = ptrtoint ptr %call to i64, !dbg !26
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !26

merge29:                                          ; preds = %else28
  %val30 = load i64, ptr %val, align 8, !dbg !26
  %eq31 = icmp eq i64 %val30, 33, !dbg !26
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !26
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !26
  br i1 %cond33, label %then34, label %else35, !dbg !26

then34:                                           ; preds = %merge29
  %call37 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !27
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !27
  %ret.ptr39 = inttoptr i64 %r.nat38 to ptr, !dbg !27
  ret ptr %ret.ptr39, !dbg !27

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !27

merge36:                                          ; preds = %else35
  %val40 = load i64, ptr %val, align 8, !dbg !27
  %eq41 = icmp eq i64 %val40, 34, !dbg !27
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !27
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !27
  br i1 %cond43, label %then44, label %else45, !dbg !27

then44:                                           ; preds = %merge36
  %qr = alloca i64, align 8, !dbg !28
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %qr, align 8, !dbg !28
    #dbg_declare(ptr %qr, !17, !DIExpression(), !29)
  %call47 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !30
  %r.nat48 = ptrtoint ptr %call47 to i64, !dbg !30
  %ret.ptr49 = inttoptr i64 %r.nat48 to ptr, !dbg !30
  ret ptr %ret.ptr49, !dbg !30

else45:                                           ; preds = %merge36
  br label %merge46, !dbg !30

merge46:                                          ; preds = %else45
  %val50 = load i64, ptr %val, align 8, !dbg !30
  %ge = icmp sge i64 %val50, 35, !dbg !30
  %ge.i64 = zext i1 %ge to i64, !dbg !30
  %cond51 = trunc i64 %ge.i64 to i1, !dbg !30
  br i1 %cond51, label %then52, label %else53, !dbg !30

then52:                                           ; preds = %merge46
  %val55 = load i64, ptr %val, align 8, !dbg !30
  %le = icmp sle i64 %val55, 126, !dbg !30
  %le.i64 = zext i1 %le to i64, !dbg !30
  %cond56 = trunc i64 %le.i64 to i1, !dbg !30
  br i1 %cond56, label %then57, label %else58, !dbg !30

else53:                                           ; preds = %merge46
  br label %merge54, !dbg !31

merge54:                                          ; preds = %else53, %merge59
  %ifval = phi i64 [ 0, %merge59 ], [ 0, %else53 ], !dbg !31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !32

then57:                                           ; preds = %then52
  %val60 = load i64, ptr %val, align 8, !dbg !31
  %sub = sub i64 %val60, 35, !dbg !31
  %val61 = load i64, ptr %val, align 8, !dbg !31
  %sub62 = sub i64 %val61, 35, !dbg !31
  %add = add i64 %sub62, 1, !dbg !31
  %call63 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %sub, i64 %add), !dbg !31
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !31
  %ret.ptr65 = inttoptr i64 %r.nat64 to ptr, !dbg !31
  ret ptr %ret.ptr65, !dbg !31

else58:                                           ; preds = %then52
  br label %merge59, !dbg !31

merge59:                                          ; preds = %else58
  br label %merge54, !dbg !31
}

declare ptr @slice(ptr, i64, i64)

define internal ptr @b64_encode_impl(ptr %0, ptr %1, i1 %2) !dbg !33 {
entry:
  %input = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %input, align 8, !dbg !32
  %alphabet = alloca ptr, align 8, !dbg !32
  store ptr %1, ptr %alphabet, align 8, !dbg !32
  %use_pad = alloca i64, align 8, !dbg !32
  %p.nat = zext i1 %2 to i64, !dbg !32
  store i64 %p.nat, ptr %use_pad, align 8, !dbg !32
  %input1 = load ptr, ptr %input, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !65
  %call = call i64 @len(i64 %v.i64), !dbg !65
  %len = alloca i64, align 8, !dbg !65
  store i64 %call, ptr %len, align 8, !dbg !65
    #dbg_declare(ptr %len, !35, !DIExpression(), !66)
  %eq = icmp eq i64 %call, 0, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !68
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !68
    #dbg_declare(ptr %result, !36, !DIExpression(), !69)
  %div = sdiv i64 %call, 3, !dbg !70
  %full_groups = alloca i64, align 8, !dbg !70
  store i64 %div, ptr %full_groups, align 8, !dbg !70
    #dbg_declare(ptr %full_groups, !37, !DIExpression(), !71)
  %g = alloca i64, align 8, !dbg !72
  store i64 0, ptr %g, align 8, !dbg !72
  br label %for.cond, !dbg !72

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %g, align 8, !dbg !72
  %cmp = icmp slt i64 %i, %div, !dbg !72
  br i1 %cmp, label %for.body, label %for.end, !dbg !72

for.body:                                         ; preds = %for.cond
  %g2 = load i64, ptr %g, align 8, !dbg !73
  %mul = mul i64 %g2, 3, !dbg !73
  %i3 = alloca i64, align 8, !dbg !73
  store i64 %mul, ptr %i3, align 8, !dbg !73
    #dbg_declare(ptr %i3, !38, !DIExpression(), !74)
  %input4 = load ptr, ptr %input, align 8, !dbg !75
  %v.i645 = ptrtoint ptr %input4 to i64, !dbg !75
  %chr = call i64 @byte_at(i64 %v.i645, i64 %mul), !dbg !75
  %b0 = alloca i64, align 8, !dbg !75
  store i64 %chr, ptr %b0, align 8, !dbg !75
    #dbg_declare(ptr %b0, !39, !DIExpression(), !76)
  %input6 = load ptr, ptr %input, align 8, !dbg !77
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !77
  %add = add i64 %mul, 1, !dbg !77
  %chr8 = call i64 @byte_at(i64 %v.i647, i64 %add), !dbg !77
  %b1 = alloca i64, align 8, !dbg !77
  store i64 %chr8, ptr %b1, align 8, !dbg !77
    #dbg_declare(ptr %b1, !40, !DIExpression(), !78)
  %input9 = load ptr, ptr %input, align 8, !dbg !79
  %v.i6410 = ptrtoint ptr %input9 to i64, !dbg !79
  %add11 = add i64 %mul, 2, !dbg !79
  %chr12 = call i64 @byte_at(i64 %v.i6410, i64 %add11), !dbg !79
  %b2 = alloca i64, align 8, !dbg !79
  store i64 %chr12, ptr %b2, align 8, !dbg !79
    #dbg_declare(ptr %b2, !41, !DIExpression(), !80)
  %shr = ashr i64 %chr, 2, !dbg !81
  %idx0 = alloca i64, align 8, !dbg !81
  store i64 %shr, ptr %idx0, align 8, !dbg !81
    #dbg_declare(ptr %idx0, !42, !DIExpression(), !82)
  %and = and i64 %chr, 3, !dbg !83
  %shl = shl i64 %and, 4, !dbg !83
  %shr13 = ashr i64 %chr8, 4, !dbg !83
  %or = or i64 %shl, %shr13, !dbg !83
  %idx1 = alloca i64, align 8, !dbg !83
  store i64 %or, ptr %idx1, align 8, !dbg !83
    #dbg_declare(ptr %idx1, !43, !DIExpression(), !84)
  %and14 = and i64 %chr8, 15, !dbg !85
  %shl15 = shl i64 %and14, 2, !dbg !85
  %shr16 = ashr i64 %chr12, 6, !dbg !85
  %or17 = or i64 %shl15, %shr16, !dbg !85
  %idx2 = alloca i64, align 8, !dbg !85
  store i64 %or17, ptr %idx2, align 8, !dbg !85
    #dbg_declare(ptr %idx2, !44, !DIExpression(), !86)
  %and18 = and i64 %chr12, 63, !dbg !87
  %idx3 = alloca i64, align 8, !dbg !87
  store i64 %and18, ptr %idx3, align 8, !dbg !87
    #dbg_declare(ptr %idx3, !45, !DIExpression(), !88)
  %alphabet19 = load ptr, ptr %alphabet, align 8, !dbg !89
  %v.i6420 = ptrtoint ptr %alphabet19 to i64, !dbg !89
  %add21 = add i64 %shr, 1, !dbg !89
  %call22 = call ptr @slice(i64 %v.i6420, i64 %shr, i64 %add21), !dbg !89
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !89
  %c0 = alloca i64, align 8, !dbg !89
  store i64 %r.nat, ptr %c0, align 8, !dbg !89
    #dbg_declare(ptr %c0, !46, !DIExpression(), !90)
  %alphabet23 = load ptr, ptr %alphabet, align 8, !dbg !91
  %v.i6424 = ptrtoint ptr %alphabet23 to i64, !dbg !91
  %add25 = add i64 %or, 1, !dbg !91
  %call26 = call ptr @slice(i64 %v.i6424, i64 %or, i64 %add25), !dbg !91
  %r.nat27 = ptrtoint ptr %call26 to i64, !dbg !91
  %c1 = alloca i64, align 8, !dbg !91
  store i64 %r.nat27, ptr %c1, align 8, !dbg !91
    #dbg_declare(ptr %c1, !47, !DIExpression(), !92)
  %alphabet28 = load ptr, ptr %alphabet, align 8, !dbg !93
  %v.i6429 = ptrtoint ptr %alphabet28 to i64, !dbg !93
  %add30 = add i64 %or17, 1, !dbg !93
  %call31 = call ptr @slice(i64 %v.i6429, i64 %or17, i64 %add30), !dbg !93
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !93
  %c2 = alloca i64, align 8, !dbg !93
  store i64 %r.nat32, ptr %c2, align 8, !dbg !93
    #dbg_declare(ptr %c2, !48, !DIExpression(), !94)
  %alphabet33 = load ptr, ptr %alphabet, align 8, !dbg !95
  %v.i6434 = ptrtoint ptr %alphabet33 to i64, !dbg !95
  %add35 = add i64 %and18, 1, !dbg !95
  %call36 = call ptr @slice(i64 %v.i6434, i64 %and18, i64 %add35), !dbg !95
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !95
  %c3 = alloca i64, align 8, !dbg !95
  store i64 %r.nat37, ptr %c3, align 8, !dbg !95
    #dbg_declare(ptr %c3, !49, !DIExpression(), !96)
  %result38 = load ptr, ptr %result, align 8, !dbg !97
  %concat = call ptr @__vela_string_concat(ptr %result38, i64 %r.nat), !dbg !97
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !97
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat27), !dbg !97
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !97
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 %r.nat32), !dbg !97
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !97
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %r.nat37), !dbg !97
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !97
  store i64 %concat.i6444, ptr %result, align 8, !dbg !97
  br label %for.inc, !dbg !97

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %g, align 8, !dbg !97
  %i.next = add i64 %i.cur, 1, !dbg !97
  store i64 %i.next, ptr %g, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.end:                                          ; preds = %for.cond
  %mul45 = mul i64 %div, 3, !dbg !98
  %rem_start = alloca i64, align 8, !dbg !98
  store i64 %mul45, ptr %rem_start, align 8, !dbg !98
    #dbg_declare(ptr %rem_start, !50, !DIExpression(), !99)
  %sub = sub i64 %call, %mul45, !dbg !100
  %rem = alloca i64, align 8, !dbg !100
  store i64 %sub, ptr %rem, align 8, !dbg !100
    #dbg_declare(ptr %rem, !51, !DIExpression(), !101)
  %eq46 = icmp eq i64 %sub, 1, !dbg !100
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !100
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !100
  br i1 %cond48, label %then49, label %else50, !dbg !100

then49:                                           ; preds = %for.end
  %input52 = load ptr, ptr %input, align 8, !dbg !102
  %v.i6453 = ptrtoint ptr %input52 to i64, !dbg !102
  %chr54 = call i64 @byte_at(i64 %v.i6453, i64 %mul45), !dbg !102
  %b055 = alloca i64, align 8, !dbg !102
  store i64 %chr54, ptr %b055, align 8, !dbg !102
    #dbg_declare(ptr %b055, !52, !DIExpression(), !103)
  %shr56 = ashr i64 %chr54, 2, !dbg !104
  %idx057 = alloca i64, align 8, !dbg !104
  store i64 %shr56, ptr %idx057, align 8, !dbg !104
    #dbg_declare(ptr %idx057, !53, !DIExpression(), !105)
  %and58 = and i64 %chr54, 3, !dbg !106
  %shl59 = shl i64 %and58, 4, !dbg !106
  %idx160 = alloca i64, align 8, !dbg !106
  store i64 %shl59, ptr %idx160, align 8, !dbg !106
    #dbg_declare(ptr %idx160, !54, !DIExpression(), !107)
  %alphabet61 = load ptr, ptr %alphabet, align 8, !dbg !108
  %v.i6462 = ptrtoint ptr %alphabet61 to i64, !dbg !108
  %add63 = add i64 %shr56, 1, !dbg !108
  %call64 = call ptr @slice(i64 %v.i6462, i64 %shr56, i64 %add63), !dbg !108
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !108
  %c066 = alloca i64, align 8, !dbg !108
  store i64 %r.nat65, ptr %c066, align 8, !dbg !108
    #dbg_declare(ptr %c066, !55, !DIExpression(), !109)
  %alphabet67 = load ptr, ptr %alphabet, align 8, !dbg !110
  %v.i6468 = ptrtoint ptr %alphabet67 to i64, !dbg !110
  %add69 = add i64 %shl59, 1, !dbg !110
  %call70 = call ptr @slice(i64 %v.i6468, i64 %shl59, i64 %add69), !dbg !110
  %r.nat71 = ptrtoint ptr %call70 to i64, !dbg !110
  %c172 = alloca i64, align 8, !dbg !110
  store i64 %r.nat71, ptr %c172, align 8, !dbg !110
    #dbg_declare(ptr %c172, !56, !DIExpression(), !111)
  %use_pad73 = load i64, ptr %use_pad, align 8, !dbg !110
  %cond74 = trunc i64 %use_pad73 to i1, !dbg !110
  br i1 %cond74, label %then75, label %else76, !dbg !110

else50:                                           ; preds = %for.end
  %eq90 = icmp eq i64 %sub, 2, !dbg !112
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !112
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !112
  br i1 %cond92, label %then93, label %else94, !dbg !112

merge51:                                          ; preds = %merge95, %merge77
  %ifval156 = phi i64 [ %ifval, %merge77 ], [ %ifval155, %merge95 ], !dbg !113
  %result157 = load ptr, ptr %result, align 8, !dbg !114
  %v.i64158 = ptrtoint ptr %result157 to i64, !dbg !114
  %ret.ptr = inttoptr i64 %v.i64158 to ptr, !dbg !114
  ret ptr %ret.ptr, !dbg !114

then75:                                           ; preds = %then49
  %result78 = load ptr, ptr %result, align 8, !dbg !115
  %concat79 = call ptr @__vela_string_concat(ptr %result78, i64 %r.nat65), !dbg !115
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !115
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 %r.nat71), !dbg !115
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !115
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !115
  store i64 %concat.i6484, ptr %result, align 8, !dbg !115
  br label %merge77, !dbg !115

else76:                                           ; preds = %then49
  %result85 = load ptr, ptr %result, align 8, !dbg !112
  %concat86 = call ptr @__vela_string_concat(ptr %result85, i64 %r.nat65), !dbg !112
  %concat.i6487 = ptrtoint ptr %concat86 to i64, !dbg !112
  %concat88 = call ptr @__vela_string_concat(i64 %concat.i6487, i64 %r.nat71), !dbg !112
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !112
  store i64 %concat.i6489, ptr %result, align 8, !dbg !112
  br label %merge77, !dbg !112

merge77:                                          ; preds = %else76, %then75
  %ifval = phi i64 [ %concat.i6484, %then75 ], [ %concat.i6489, %else76 ], !dbg !112
  br label %merge51, !dbg !112

then93:                                           ; preds = %else50
  %input96 = load ptr, ptr %input, align 8, !dbg !116
  %v.i6497 = ptrtoint ptr %input96 to i64, !dbg !116
  %chr98 = call i64 @byte_at(i64 %v.i6497, i64 %mul45), !dbg !116
  %b099 = alloca i64, align 8, !dbg !116
  store i64 %chr98, ptr %b099, align 8, !dbg !116
    #dbg_declare(ptr %b099, !57, !DIExpression(), !117)
  %input100 = load ptr, ptr %input, align 8, !dbg !118
  %v.i64101 = ptrtoint ptr %input100 to i64, !dbg !118
  %add102 = add i64 %mul45, 1, !dbg !118
  %chr103 = call i64 @byte_at(i64 %v.i64101, i64 %add102), !dbg !118
  %b1104 = alloca i64, align 8, !dbg !118
  store i64 %chr103, ptr %b1104, align 8, !dbg !118
    #dbg_declare(ptr %b1104, !58, !DIExpression(), !119)
  %shr105 = ashr i64 %chr98, 2, !dbg !120
  %idx0106 = alloca i64, align 8, !dbg !120
  store i64 %shr105, ptr %idx0106, align 8, !dbg !120
    #dbg_declare(ptr %idx0106, !59, !DIExpression(), !121)
  %and107 = and i64 %chr98, 3, !dbg !122
  %shl108 = shl i64 %and107, 4, !dbg !122
  %shr109 = ashr i64 %chr103, 4, !dbg !122
  %or110 = or i64 %shl108, %shr109, !dbg !122
  %idx1111 = alloca i64, align 8, !dbg !122
  store i64 %or110, ptr %idx1111, align 8, !dbg !122
    #dbg_declare(ptr %idx1111, !60, !DIExpression(), !123)
  %and112 = and i64 %chr103, 15, !dbg !124
  %shl113 = shl i64 %and112, 2, !dbg !124
  %idx2114 = alloca i64, align 8, !dbg !124
  store i64 %shl113, ptr %idx2114, align 8, !dbg !124
    #dbg_declare(ptr %idx2114, !61, !DIExpression(), !125)
  %alphabet115 = load ptr, ptr %alphabet, align 8, !dbg !126
  %v.i64116 = ptrtoint ptr %alphabet115 to i64, !dbg !126
  %add117 = add i64 %shr105, 1, !dbg !126
  %call118 = call ptr @slice(i64 %v.i64116, i64 %shr105, i64 %add117), !dbg !126
  %r.nat119 = ptrtoint ptr %call118 to i64, !dbg !126
  %c0120 = alloca i64, align 8, !dbg !126
  store i64 %r.nat119, ptr %c0120, align 8, !dbg !126
    #dbg_declare(ptr %c0120, !62, !DIExpression(), !127)
  %alphabet121 = load ptr, ptr %alphabet, align 8, !dbg !128
  %v.i64122 = ptrtoint ptr %alphabet121 to i64, !dbg !128
  %add123 = add i64 %or110, 1, !dbg !128
  %call124 = call ptr @slice(i64 %v.i64122, i64 %or110, i64 %add123), !dbg !128
  %r.nat125 = ptrtoint ptr %call124 to i64, !dbg !128
  %c1126 = alloca i64, align 8, !dbg !128
  store i64 %r.nat125, ptr %c1126, align 8, !dbg !128
    #dbg_declare(ptr %c1126, !63, !DIExpression(), !129)
  %alphabet127 = load ptr, ptr %alphabet, align 8, !dbg !130
  %v.i64128 = ptrtoint ptr %alphabet127 to i64, !dbg !130
  %add129 = add i64 %shl113, 1, !dbg !130
  %call130 = call ptr @slice(i64 %v.i64128, i64 %shl113, i64 %add129), !dbg !130
  %r.nat131 = ptrtoint ptr %call130 to i64, !dbg !130
  %c2132 = alloca i64, align 8, !dbg !130
  store i64 %r.nat131, ptr %c2132, align 8, !dbg !130
    #dbg_declare(ptr %c2132, !64, !DIExpression(), !131)
  %use_pad133 = load i64, ptr %use_pad, align 8, !dbg !130
  %cond134 = trunc i64 %use_pad133 to i1, !dbg !130
  br i1 %cond134, label %then135, label %else136, !dbg !130

else94:                                           ; preds = %else50
  br label %merge95, !dbg !113

merge95:                                          ; preds = %else94, %merge137
  %ifval155 = phi i64 [ %ifval154, %merge137 ], [ 0, %else94 ], !dbg !113
  br label %merge51, !dbg !113

then135:                                          ; preds = %then93
  %result138 = load ptr, ptr %result, align 8, !dbg !132
  %concat139 = call ptr @__vela_string_concat(ptr %result138, i64 %r.nat119), !dbg !132
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !132
  %concat141 = call ptr @__vela_string_concat(i64 %concat.i64140, i64 %r.nat125), !dbg !132
  %concat.i64142 = ptrtoint ptr %concat141 to i64, !dbg !132
  %concat143 = call ptr @__vela_string_concat(i64 %concat.i64142, i64 %r.nat131), !dbg !132
  %concat.i64144 = ptrtoint ptr %concat143 to i64, !dbg !132
  %concat145 = call ptr @__vela_string_concat(i64 %concat.i64144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64146 = ptrtoint ptr %concat145 to i64, !dbg !132
  store i64 %concat.i64146, ptr %result, align 8, !dbg !132
  br label %merge137, !dbg !132

else136:                                          ; preds = %then93
  %result147 = load ptr, ptr %result, align 8, !dbg !113
  %concat148 = call ptr @__vela_string_concat(ptr %result147, i64 %r.nat119), !dbg !113
  %concat.i64149 = ptrtoint ptr %concat148 to i64, !dbg !113
  %concat150 = call ptr @__vela_string_concat(i64 %concat.i64149, i64 %r.nat125), !dbg !113
  %concat.i64151 = ptrtoint ptr %concat150 to i64, !dbg !113
  %concat152 = call ptr @__vela_string_concat(i64 %concat.i64151, i64 %r.nat131), !dbg !113
  %concat.i64153 = ptrtoint ptr %concat152 to i64, !dbg !113
  store i64 %concat.i64153, ptr %result, align 8, !dbg !113
  br label %merge137, !dbg !113

merge137:                                         ; preds = %else136, %then135
  %ifval154 = phi i64 [ %concat.i64146, %then135 ], [ %concat.i64153, %else136 ], !dbg !113
  br label %merge95, !dbg !113
}

declare i64 @len(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @b64_decode_impl(ptr %0, ptr %1) !dbg !133 {
entry:
  %input = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %input, align 8, !dbg !114
  %alphabet = alloca ptr, align 8, !dbg !114
  store ptr %1, ptr %alphabet, align 8, !dbg !114
  %len = alloca i64, align 8, !dbg !162
  %input1 = load ptr, ptr %input, align 8, !dbg !162
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !162
  %call = call i64 @len(i64 %v.i64), !dbg !162
  store i64 %call, ptr %len, align 8, !dbg !162
    #dbg_declare(ptr %len, !135, !DIExpression(), !163)
  %len2 = load i64, ptr %len, align 8, !dbg !162
  %eq = icmp eq i64 %len2, 0, !dbg !162
  %eq.i64 = zext i1 %eq to i64, !dbg !162
  %cond = trunc i64 %eq.i64 to i1, !dbg !162
  br i1 %cond, label %then, label %else, !dbg !162

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !164

else:                                             ; preds = %entry
  br label %merge, !dbg !164

merge:                                            ; preds = %else
  %len3 = load i64, ptr %len, align 8, !dbg !164
  %gt = icmp sgt i64 %len3, 0, !dbg !164
  %gt.i64 = zext i1 %gt to i64, !dbg !164
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !164
  br i1 %cond4, label %then5, label %else6, !dbg !164

then5:                                            ; preds = %merge
  %input8 = load ptr, ptr %input, align 8, !dbg !164
  %v.i649 = ptrtoint ptr %input8 to i64, !dbg !164
  %len10 = load i64, ptr %len, align 8, !dbg !164
  %sub = sub i64 %len10, 1, !dbg !164
  %chr = call i64 @byte_at(i64 %v.i649, i64 %sub), !dbg !164
  %eq11 = icmp eq i64 %chr, 61, !dbg !164
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !164
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !164
  br i1 %cond13, label %then14, label %else15, !dbg !164

else6:                                            ; preds = %merge
  br label %merge7, !dbg !165

merge7:                                           ; preds = %else6, %merge16
  %ifval19 = phi i64 [ %ifval, %merge16 ], [ 0, %else6 ], !dbg !165
  %len20 = load i64, ptr %len, align 8, !dbg !165
  %gt21 = icmp sgt i64 %len20, 0, !dbg !165
  %gt.i6422 = zext i1 %gt21 to i64, !dbg !165
  %cond23 = trunc i64 %gt.i6422 to i1, !dbg !165
  br i1 %cond23, label %then24, label %else25, !dbg !165

then14:                                           ; preds = %then5
  %len17 = load i64, ptr %len, align 8, !dbg !165
  %sub18 = sub i64 %len17, 1, !dbg !165
  store i64 %sub18, ptr %len, align 8, !dbg !165
  br label %merge16, !dbg !165

else15:                                           ; preds = %then5
  br label %merge16, !dbg !165

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %sub18, %then14 ], [ 0, %else15 ], !dbg !165
  br label %merge7, !dbg !165

then24:                                           ; preds = %merge7
  %input27 = load ptr, ptr %input, align 8, !dbg !165
  %v.i6428 = ptrtoint ptr %input27 to i64, !dbg !165
  %len29 = load i64, ptr %len, align 8, !dbg !165
  %sub30 = sub i64 %len29, 1, !dbg !165
  %chr31 = call i64 @byte_at(i64 %v.i6428, i64 %sub30), !dbg !165
  %eq32 = icmp eq i64 %chr31, 61, !dbg !165
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !165
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !165
  br i1 %cond34, label %then35, label %else36, !dbg !165

else25:                                           ; preds = %merge7
  br label %merge26, !dbg !166

merge26:                                          ; preds = %else25, %merge37
  %ifval41 = phi i64 [ %ifval40, %merge37 ], [ 0, %else25 ], !dbg !166
  %result = alloca ptr, align 8, !dbg !167
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !167
    #dbg_declare(ptr %result, !136, !DIExpression(), !168)
  %len42 = load i64, ptr %len, align 8, !dbg !169
  %div = sdiv i64 %len42, 4, !dbg !169
  %full_groups = alloca i64, align 8, !dbg !169
  store i64 %div, ptr %full_groups, align 8, !dbg !169
    #dbg_declare(ptr %full_groups, !137, !DIExpression(), !170)
  %g = alloca i64, align 8, !dbg !171
  store i64 0, ptr %g, align 8, !dbg !171
  br label %for.cond, !dbg !171

then35:                                           ; preds = %then24
  %len38 = load i64, ptr %len, align 8, !dbg !166
  %sub39 = sub i64 %len38, 1, !dbg !166
  store i64 %sub39, ptr %len, align 8, !dbg !166
  br label %merge37, !dbg !166

else36:                                           ; preds = %then24
  br label %merge37, !dbg !166

merge37:                                          ; preds = %else36, %then35
  %ifval40 = phi i64 [ %sub39, %then35 ], [ 0, %else36 ], !dbg !166
  br label %merge26, !dbg !166

for.cond:                                         ; preds = %for.inc, %merge26
  %i = load i64, ptr %g, align 8, !dbg !171
  %cmp = icmp slt i64 %i, %div, !dbg !171
  br i1 %cmp, label %for.body, label %for.end, !dbg !171

for.body:                                         ; preds = %for.cond
  %g43 = load i64, ptr %g, align 8, !dbg !172
  %mul = mul i64 %g43, 4, !dbg !172
  %i44 = alloca i64, align 8, !dbg !172
  store i64 %mul, ptr %i44, align 8, !dbg !172
    #dbg_declare(ptr %i44, !138, !DIExpression(), !173)
  %alphabet45 = load ptr, ptr %alphabet, align 8, !dbg !174
  %v.i6446 = ptrtoint ptr %alphabet45 to i64, !dbg !174
  %input47 = load ptr, ptr %input, align 8, !dbg !174
  %v.i6448 = ptrtoint ptr %input47 to i64, !dbg !174
  %chr49 = call i64 @byte_at(i64 %v.i6448, i64 %mul), !dbg !174
  %a.ptr = inttoptr i64 %v.i6446 to ptr, !dbg !174
  %call50 = call i64 @b64_lookup(ptr %a.ptr, i64 %chr49), !dbg !174
  %v0 = alloca i64, align 8, !dbg !174
  store i64 %call50, ptr %v0, align 8, !dbg !174
    #dbg_declare(ptr %v0, !139, !DIExpression(), !175)
  %alphabet51 = load ptr, ptr %alphabet, align 8, !dbg !176
  %v.i6452 = ptrtoint ptr %alphabet51 to i64, !dbg !176
  %input53 = load ptr, ptr %input, align 8, !dbg !176
  %v.i6454 = ptrtoint ptr %input53 to i64, !dbg !176
  %add = add i64 %mul, 1, !dbg !176
  %chr55 = call i64 @byte_at(i64 %v.i6454, i64 %add), !dbg !176
  %a.ptr56 = inttoptr i64 %v.i6452 to ptr, !dbg !176
  %call57 = call i64 @b64_lookup(ptr %a.ptr56, i64 %chr55), !dbg !176
  %v1 = alloca i64, align 8, !dbg !176
  store i64 %call57, ptr %v1, align 8, !dbg !176
    #dbg_declare(ptr %v1, !140, !DIExpression(), !177)
  %alphabet58 = load ptr, ptr %alphabet, align 8, !dbg !178
  %v.i6459 = ptrtoint ptr %alphabet58 to i64, !dbg !178
  %input60 = load ptr, ptr %input, align 8, !dbg !178
  %v.i6461 = ptrtoint ptr %input60 to i64, !dbg !178
  %add62 = add i64 %mul, 2, !dbg !178
  %chr63 = call i64 @byte_at(i64 %v.i6461, i64 %add62), !dbg !178
  %a.ptr64 = inttoptr i64 %v.i6459 to ptr, !dbg !178
  %call65 = call i64 @b64_lookup(ptr %a.ptr64, i64 %chr63), !dbg !178
  %v2 = alloca i64, align 8, !dbg !178
  store i64 %call65, ptr %v2, align 8, !dbg !178
    #dbg_declare(ptr %v2, !141, !DIExpression(), !179)
  %alphabet66 = load ptr, ptr %alphabet, align 8, !dbg !180
  %v.i6467 = ptrtoint ptr %alphabet66 to i64, !dbg !180
  %input68 = load ptr, ptr %input, align 8, !dbg !180
  %v.i6469 = ptrtoint ptr %input68 to i64, !dbg !180
  %add70 = add i64 %mul, 3, !dbg !180
  %chr71 = call i64 @byte_at(i64 %v.i6469, i64 %add70), !dbg !180
  %a.ptr72 = inttoptr i64 %v.i6467 to ptr, !dbg !180
  %call73 = call i64 @b64_lookup(ptr %a.ptr72, i64 %chr71), !dbg !180
  %v3 = alloca i64, align 8, !dbg !180
  store i64 %call73, ptr %v3, align 8, !dbg !180
    #dbg_declare(ptr %v3, !142, !DIExpression(), !181)
  %lt = icmp slt i64 %call50, 0, !dbg !180
  %lt.i64 = zext i1 %lt to i64, !dbg !180
  %cond74 = trunc i64 %lt.i64 to i1, !dbg !180
  br i1 %cond74, label %then75, label %else76, !dbg !180

for.inc:                                          ; preds = %merge95
  %i.cur = load i64, ptr %g, align 8, !dbg !182
  %i.next = add i64 %i.cur, 1, !dbg !182
  store i64 %i.next, ptr %g, align 8, !dbg !182
  br label %for.cond, !dbg !182

for.end:                                          ; preds = %for.cond
  %mul112 = mul i64 %div, 4, !dbg !183
  %rem_start = alloca i64, align 8, !dbg !183
  store i64 %mul112, ptr %rem_start, align 8, !dbg !183
    #dbg_declare(ptr %rem_start, !149, !DIExpression(), !184)
  %len113 = load i64, ptr %len, align 8, !dbg !185
  %sub114 = sub i64 %len113, %mul112, !dbg !185
  %rem = alloca i64, align 8, !dbg !185
  store i64 %sub114, ptr %rem, align 8, !dbg !185
    #dbg_declare(ptr %rem, !150, !DIExpression(), !186)
  %eq115 = icmp eq i64 %sub114, 2, !dbg !185
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !185
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !185
  br i1 %cond117, label %then118, label %else119, !dbg !185

then75:                                           ; preds = %for.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !187

else76:                                           ; preds = %for.body
  br label %merge77, !dbg !187

merge77:                                          ; preds = %else76
  %lt78 = icmp slt i64 %call57, 0, !dbg !187
  %lt.i6479 = zext i1 %lt78 to i64, !dbg !187
  %cond80 = trunc i64 %lt.i6479 to i1, !dbg !187
  br i1 %cond80, label %then81, label %else82, !dbg !187

then81:                                           ; preds = %merge77
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !188

else82:                                           ; preds = %merge77
  br label %merge83, !dbg !188

merge83:                                          ; preds = %else82
  %lt84 = icmp slt i64 %call65, 0, !dbg !188
  %lt.i6485 = zext i1 %lt84 to i64, !dbg !188
  %cond86 = trunc i64 %lt.i6485 to i1, !dbg !188
  br i1 %cond86, label %then87, label %else88, !dbg !188

then87:                                           ; preds = %merge83
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !189

else88:                                           ; preds = %merge83
  br label %merge89, !dbg !189

merge89:                                          ; preds = %else88
  %lt90 = icmp slt i64 %call73, 0, !dbg !189
  %lt.i6491 = zext i1 %lt90 to i64, !dbg !189
  %cond92 = trunc i64 %lt.i6491 to i1, !dbg !189
  br i1 %cond92, label %then93, label %else94, !dbg !189

then93:                                           ; preds = %merge89
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !190

else94:                                           ; preds = %merge89
  br label %merge95, !dbg !190

merge95:                                          ; preds = %else94
  %shl = shl i64 %call50, 2, !dbg !191
  %shr = ashr i64 %call57, 4, !dbg !191
  %or = or i64 %shl, %shr, !dbg !191
  %byte0 = alloca i64, align 8, !dbg !191
  store i64 %or, ptr %byte0, align 8, !dbg !191
    #dbg_declare(ptr %byte0, !143, !DIExpression(), !192)
  %and = and i64 %call57, 15, !dbg !193
  %shl96 = shl i64 %and, 4, !dbg !193
  %shr97 = ashr i64 %call65, 2, !dbg !193
  %or98 = or i64 %shl96, %shr97, !dbg !193
  %byte1 = alloca i64, align 8, !dbg !193
  store i64 %or98, ptr %byte1, align 8, !dbg !193
    #dbg_declare(ptr %byte1, !144, !DIExpression(), !194)
  %and99 = and i64 %call65, 3, !dbg !195
  %shl100 = shl i64 %and99, 6, !dbg !195
  %or101 = or i64 %shl100, %call73, !dbg !195
  %byte2 = alloca i64, align 8, !dbg !195
  store i64 %or101, ptr %byte2, align 8, !dbg !195
    #dbg_declare(ptr %byte2, !145, !DIExpression(), !196)
  %call102 = call ptr @b64_byte_chr(i64 %or), !dbg !197
  %r.nat = ptrtoint ptr %call102 to i64, !dbg !197
  %ch0 = alloca i64, align 8, !dbg !197
  store i64 %r.nat, ptr %ch0, align 8, !dbg !197
    #dbg_declare(ptr %ch0, !146, !DIExpression(), !198)
  %call103 = call ptr @b64_byte_chr(i64 %or98), !dbg !199
  %r.nat104 = ptrtoint ptr %call103 to i64, !dbg !199
  %ch1 = alloca i64, align 8, !dbg !199
  store i64 %r.nat104, ptr %ch1, align 8, !dbg !199
    #dbg_declare(ptr %ch1, !147, !DIExpression(), !200)
  %call105 = call ptr @b64_byte_chr(i64 %or101), !dbg !201
  %r.nat106 = ptrtoint ptr %call105 to i64, !dbg !201
  %ch2 = alloca i64, align 8, !dbg !201
  store i64 %r.nat106, ptr %ch2, align 8, !dbg !201
    #dbg_declare(ptr %ch2, !148, !DIExpression(), !202)
  %result107 = load ptr, ptr %result, align 8, !dbg !182
  %concat = call ptr @__vela_string_concat(ptr %result107, i64 %r.nat), !dbg !182
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !182
  %concat108 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat104), !dbg !182
  %concat.i64109 = ptrtoint ptr %concat108 to i64, !dbg !182
  %concat110 = call ptr @__vela_string_concat(i64 %concat.i64109, i64 %r.nat106), !dbg !182
  %concat.i64111 = ptrtoint ptr %concat110 to i64, !dbg !182
  store i64 %concat.i64111, ptr %result, align 8, !dbg !182
  br label %for.inc, !dbg !182

then118:                                          ; preds = %for.end
  %alphabet121 = load ptr, ptr %alphabet, align 8, !dbg !203
  %v.i64122 = ptrtoint ptr %alphabet121 to i64, !dbg !203
  %input123 = load ptr, ptr %input, align 8, !dbg !203
  %v.i64124 = ptrtoint ptr %input123 to i64, !dbg !203
  %chr125 = call i64 @byte_at(i64 %v.i64124, i64 %mul112), !dbg !203
  %a.ptr126 = inttoptr i64 %v.i64122 to ptr, !dbg !203
  %call127 = call i64 @b64_lookup(ptr %a.ptr126, i64 %chr125), !dbg !203
  %v0128 = alloca i64, align 8, !dbg !203
  store i64 %call127, ptr %v0128, align 8, !dbg !203
    #dbg_declare(ptr %v0128, !151, !DIExpression(), !204)
  %alphabet129 = load ptr, ptr %alphabet, align 8, !dbg !205
  %v.i64130 = ptrtoint ptr %alphabet129 to i64, !dbg !205
  %input131 = load ptr, ptr %input, align 8, !dbg !205
  %v.i64132 = ptrtoint ptr %input131 to i64, !dbg !205
  %add133 = add i64 %mul112, 1, !dbg !205
  %chr134 = call i64 @byte_at(i64 %v.i64132, i64 %add133), !dbg !205
  %a.ptr135 = inttoptr i64 %v.i64130 to ptr, !dbg !205
  %call136 = call i64 @b64_lookup(ptr %a.ptr135, i64 %chr134), !dbg !205
  %v1137 = alloca i64, align 8, !dbg !205
  store i64 %call136, ptr %v1137, align 8, !dbg !205
    #dbg_declare(ptr %v1137, !152, !DIExpression(), !206)
  %lt138 = icmp slt i64 %call127, 0, !dbg !205
  %lt.i64139 = zext i1 %lt138 to i64, !dbg !205
  %cond140 = trunc i64 %lt.i64139 to i1, !dbg !205
  br i1 %cond140, label %then141, label %else142, !dbg !205

else119:                                          ; preds = %for.end
  %eq160 = icmp eq i64 %sub114, 3, !dbg !207
  %eq.i64161 = zext i1 %eq160 to i64, !dbg !207
  %cond162 = trunc i64 %eq.i64161 to i1, !dbg !207
  br i1 %cond162, label %then163, label %else164, !dbg !207

merge120:                                         ; preds = %merge165, %merge149
  %ifval231 = phi i64 [ %concat.i64159, %merge149 ], [ %ifval230, %merge165 ], !dbg !208
  %result232 = load ptr, ptr %result, align 8, !dbg !209
  %v.i64233 = ptrtoint ptr %result232 to i64, !dbg !209
  %ret.ptr = inttoptr i64 %v.i64233 to ptr, !dbg !209
  ret ptr %ret.ptr, !dbg !209

then141:                                          ; preds = %then118
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !210

else142:                                          ; preds = %then118
  br label %merge143, !dbg !210

merge143:                                         ; preds = %else142
  %lt144 = icmp slt i64 %call136, 0, !dbg !210
  %lt.i64145 = zext i1 %lt144 to i64, !dbg !210
  %cond146 = trunc i64 %lt.i64145 to i1, !dbg !210
  br i1 %cond146, label %then147, label %else148, !dbg !210

then147:                                          ; preds = %merge143
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !211

else148:                                          ; preds = %merge143
  br label %merge149, !dbg !211

merge149:                                         ; preds = %else148
  %shl150 = shl i64 %call127, 2, !dbg !212
  %shr151 = ashr i64 %call136, 4, !dbg !212
  %or152 = or i64 %shl150, %shr151, !dbg !212
  %byte0153 = alloca i64, align 8, !dbg !212
  store i64 %or152, ptr %byte0153, align 8, !dbg !212
    #dbg_declare(ptr %byte0153, !153, !DIExpression(), !213)
  %call154 = call ptr @b64_byte_chr(i64 %or152), !dbg !214
  %r.nat155 = ptrtoint ptr %call154 to i64, !dbg !214
  %ch0156 = alloca i64, align 8, !dbg !214
  store i64 %r.nat155, ptr %ch0156, align 8, !dbg !214
    #dbg_declare(ptr %ch0156, !154, !DIExpression(), !215)
  %result157 = load ptr, ptr %result, align 8, !dbg !207
  %concat158 = call ptr @__vela_string_concat(ptr %result157, i64 %r.nat155), !dbg !207
  %concat.i64159 = ptrtoint ptr %concat158 to i64, !dbg !207
  store i64 %concat.i64159, ptr %result, align 8, !dbg !207
  br label %merge120, !dbg !207

then163:                                          ; preds = %else119
  %alphabet166 = load ptr, ptr %alphabet, align 8, !dbg !216
  %v.i64167 = ptrtoint ptr %alphabet166 to i64, !dbg !216
  %input168 = load ptr, ptr %input, align 8, !dbg !216
  %v.i64169 = ptrtoint ptr %input168 to i64, !dbg !216
  %chr170 = call i64 @byte_at(i64 %v.i64169, i64 %mul112), !dbg !216
  %a.ptr171 = inttoptr i64 %v.i64167 to ptr, !dbg !216
  %call172 = call i64 @b64_lookup(ptr %a.ptr171, i64 %chr170), !dbg !216
  %v0173 = alloca i64, align 8, !dbg !216
  store i64 %call172, ptr %v0173, align 8, !dbg !216
    #dbg_declare(ptr %v0173, !155, !DIExpression(), !217)
  %alphabet174 = load ptr, ptr %alphabet, align 8, !dbg !218
  %v.i64175 = ptrtoint ptr %alphabet174 to i64, !dbg !218
  %input176 = load ptr, ptr %input, align 8, !dbg !218
  %v.i64177 = ptrtoint ptr %input176 to i64, !dbg !218
  %add178 = add i64 %mul112, 1, !dbg !218
  %chr179 = call i64 @byte_at(i64 %v.i64177, i64 %add178), !dbg !218
  %a.ptr180 = inttoptr i64 %v.i64175 to ptr, !dbg !218
  %call181 = call i64 @b64_lookup(ptr %a.ptr180, i64 %chr179), !dbg !218
  %v1182 = alloca i64, align 8, !dbg !218
  store i64 %call181, ptr %v1182, align 8, !dbg !218
    #dbg_declare(ptr %v1182, !156, !DIExpression(), !219)
  %alphabet183 = load ptr, ptr %alphabet, align 8, !dbg !220
  %v.i64184 = ptrtoint ptr %alphabet183 to i64, !dbg !220
  %input185 = load ptr, ptr %input, align 8, !dbg !220
  %v.i64186 = ptrtoint ptr %input185 to i64, !dbg !220
  %add187 = add i64 %mul112, 2, !dbg !220
  %chr188 = call i64 @byte_at(i64 %v.i64186, i64 %add187), !dbg !220
  %a.ptr189 = inttoptr i64 %v.i64184 to ptr, !dbg !220
  %call190 = call i64 @b64_lookup(ptr %a.ptr189, i64 %chr188), !dbg !220
  %v2191 = alloca i64, align 8, !dbg !220
  store i64 %call190, ptr %v2191, align 8, !dbg !220
    #dbg_declare(ptr %v2191, !157, !DIExpression(), !221)
  %lt192 = icmp slt i64 %call172, 0, !dbg !220
  %lt.i64193 = zext i1 %lt192 to i64, !dbg !220
  %cond194 = trunc i64 %lt.i64193 to i1, !dbg !220
  br i1 %cond194, label %then195, label %else196, !dbg !220

else164:                                          ; preds = %else119
  br label %merge165, !dbg !208

merge165:                                         ; preds = %else164, %merge209
  %ifval230 = phi i64 [ %concat.i64229, %merge209 ], [ 0, %else164 ], !dbg !208
  br label %merge120, !dbg !208

then195:                                          ; preds = %then163
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !222

else196:                                          ; preds = %then163
  br label %merge197, !dbg !222

merge197:                                         ; preds = %else196
  %lt198 = icmp slt i64 %call181, 0, !dbg !222
  %lt.i64199 = zext i1 %lt198 to i64, !dbg !222
  %cond200 = trunc i64 %lt.i64199 to i1, !dbg !222
  br i1 %cond200, label %then201, label %else202, !dbg !222

then201:                                          ; preds = %merge197
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !223

else202:                                          ; preds = %merge197
  br label %merge203, !dbg !223

merge203:                                         ; preds = %else202
  %lt204 = icmp slt i64 %call190, 0, !dbg !223
  %lt.i64205 = zext i1 %lt204 to i64, !dbg !223
  %cond206 = trunc i64 %lt.i64205 to i1, !dbg !223
  br i1 %cond206, label %then207, label %else208, !dbg !223

then207:                                          ; preds = %merge203
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !224

else208:                                          ; preds = %merge203
  br label %merge209, !dbg !224

merge209:                                         ; preds = %else208
  %shl210 = shl i64 %call172, 2, !dbg !225
  %shr211 = ashr i64 %call181, 4, !dbg !225
  %or212 = or i64 %shl210, %shr211, !dbg !225
  %byte0213 = alloca i64, align 8, !dbg !225
  store i64 %or212, ptr %byte0213, align 8, !dbg !225
    #dbg_declare(ptr %byte0213, !158, !DIExpression(), !226)
  %and214 = and i64 %call181, 15, !dbg !227
  %shl215 = shl i64 %and214, 4, !dbg !227
  %shr216 = ashr i64 %call190, 2, !dbg !227
  %or217 = or i64 %shl215, %shr216, !dbg !227
  %byte1218 = alloca i64, align 8, !dbg !227
  store i64 %or217, ptr %byte1218, align 8, !dbg !227
    #dbg_declare(ptr %byte1218, !159, !DIExpression(), !228)
  %call219 = call ptr @b64_byte_chr(i64 %or212), !dbg !229
  %r.nat220 = ptrtoint ptr %call219 to i64, !dbg !229
  %ch0221 = alloca i64, align 8, !dbg !229
  store i64 %r.nat220, ptr %ch0221, align 8, !dbg !229
    #dbg_declare(ptr %ch0221, !160, !DIExpression(), !230)
  %call222 = call ptr @b64_byte_chr(i64 %or217), !dbg !231
  %r.nat223 = ptrtoint ptr %call222 to i64, !dbg !231
  %ch1224 = alloca i64, align 8, !dbg !231
  store i64 %r.nat223, ptr %ch1224, align 8, !dbg !231
    #dbg_declare(ptr %ch1224, !161, !DIExpression(), !232)
  %result225 = load ptr, ptr %result, align 8, !dbg !208
  %concat226 = call ptr @__vela_string_concat(ptr %result225, i64 %r.nat220), !dbg !208
  %concat.i64227 = ptrtoint ptr %concat226 to i64, !dbg !208
  %concat228 = call ptr @__vela_string_concat(i64 %concat.i64227, i64 %r.nat223), !dbg !208
  %concat.i64229 = ptrtoint ptr %concat228 to i64, !dbg !208
  store i64 %concat.i64229, ptr %result, align 8, !dbg !208
  br label %merge165, !dbg !208
}

define ptr @b64_encode(ptr %0) !dbg !233 {
entry:
  %input = alloca ptr, align 8, !dbg !209
  store ptr %0, ptr %input, align 8, !dbg !209
  %input1 = load ptr, ptr %input, align 8, !dbg !234
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !234
  %call = call ptr @b64_std_alphabet(), !dbg !234
  %r.nat = ptrtoint ptr %call to i64, !dbg !234
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !234
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !234
  %call3 = call ptr @b64_encode_impl(ptr %a.ptr, ptr %a.ptr2, i1 true), !dbg !234
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !234
  %ret.ptr = inttoptr i64 %r.nat4 to ptr, !dbg !234
  ret ptr %ret.ptr, !dbg !234
}

define ptr @b64_decode(ptr %0) !dbg !235 {
entry:
  %input = alloca ptr, align 8, !dbg !234
  store ptr %0, ptr %input, align 8, !dbg !234
  %input1 = load ptr, ptr %input, align 8, !dbg !236
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !236
  %call = call ptr @b64_std_alphabet(), !dbg !236
  %r.nat = ptrtoint ptr %call to i64, !dbg !236
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !236
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !236
  %call3 = call ptr @b64_decode_impl(ptr %a.ptr, ptr %a.ptr2), !dbg !236
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !236
  %ret.ptr = inttoptr i64 %r.nat4 to ptr, !dbg !236
  ret ptr %ret.ptr, !dbg !236
}

define ptr @b64_encode_url(ptr %0) !dbg !237 {
entry:
  %input = alloca ptr, align 8, !dbg !236
  store ptr %0, ptr %input, align 8, !dbg !236
  %input1 = load ptr, ptr %input, align 8, !dbg !238
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !238
  %call = call ptr @b64_url_alphabet(), !dbg !238
  %r.nat = ptrtoint ptr %call to i64, !dbg !238
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !238
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !238
  %call3 = call ptr @b64_encode_impl(ptr %a.ptr, ptr %a.ptr2, i1 true), !dbg !238
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !238
  %ret.ptr = inttoptr i64 %r.nat4 to ptr, !dbg !238
  ret ptr %ret.ptr, !dbg !238
}

define ptr @b64_decode_url(ptr %0) !dbg !239 {
entry:
  %input = alloca ptr, align 8, !dbg !238
  store ptr %0, ptr %input, align 8, !dbg !238
  %input1 = load ptr, ptr %input, align 8, !dbg !240
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !240
  %call = call ptr @b64_url_alphabet(), !dbg !240
  %r.nat = ptrtoint ptr %call to i64, !dbg !240
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !240
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !240
  %call3 = call ptr @b64_decode_impl(ptr %a.ptr, ptr %a.ptr2), !dbg !240
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !240
  %ret.ptr = inttoptr i64 %r.nat4 to ptr, !dbg !240
  ret ptr %ret.ptr, !dbg !240
}

define i1 @b64_is_valid(ptr %0) !dbg !241 {
entry:
  %input = alloca ptr, align 8, !dbg !240
  store ptr %0, ptr %input, align 8, !dbg !240
  %input1 = load ptr, ptr %input, align 8, !dbg !247
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !247
  %call = call i64 @len(i64 %v.i64), !dbg !247
  %len = alloca i64, align 8, !dbg !247
  store i64 %call, ptr %len, align 8, !dbg !247
    #dbg_declare(ptr %len, !243, !DIExpression(), !248)
  %eq = icmp eq i64 %call, 0, !dbg !247
  %eq.i64 = zext i1 %eq to i64, !dbg !247
  %cond = trunc i64 %eq.i64 to i1, !dbg !247
  br i1 %cond, label %then, label %else, !dbg !247

then:                                             ; preds = %entry
  ret i1 true, !dbg !249

else:                                             ; preds = %entry
  br label %merge, !dbg !249

merge:                                            ; preds = %else
  %pad_count = alloca i64, align 8, !dbg !250
  store i64 0, ptr %pad_count, align 8, !dbg !250
    #dbg_declare(ptr %pad_count, !244, !DIExpression(), !251)
  %input2 = load ptr, ptr %input, align 8, !dbg !250
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !250
  %sub = sub i64 %call, 1, !dbg !250
  %chr = call i64 @byte_at(i64 %v.i643, i64 %sub), !dbg !250
  %eq4 = icmp eq i64 %chr, 61, !dbg !250
  %eq.i645 = zext i1 %eq4 to i64, !dbg !250
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !250
  br i1 %cond6, label %then7, label %else8, !dbg !250

then7:                                            ; preds = %merge
  %pad_count10 = load i64, ptr %pad_count, align 8, !dbg !252
  %add = add i64 %pad_count10, 1, !dbg !252
  store i64 %add, ptr %pad_count, align 8, !dbg !252
  br label %merge9, !dbg !252

else8:                                            ; preds = %merge
  br label %merge9, !dbg !252

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %add, %then7 ], [ 0, %else8 ], !dbg !252
  %gt = icmp sgt i64 %call, 1, !dbg !252
  %gt.i64 = zext i1 %gt to i64, !dbg !252
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !252
  br i1 %cond11, label %then12, label %else13, !dbg !252

then12:                                           ; preds = %merge9
  %input15 = load ptr, ptr %input, align 8, !dbg !252
  %v.i6416 = ptrtoint ptr %input15 to i64, !dbg !252
  %sub17 = sub i64 %call, 2, !dbg !252
  %chr18 = call i64 @byte_at(i64 %v.i6416, i64 %sub17), !dbg !252
  %eq19 = icmp eq i64 %chr18, 61, !dbg !252
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !252
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !252
  br i1 %cond21, label %then22, label %else23, !dbg !252

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !253

merge14:                                          ; preds = %else13, %merge24
  %ifval28 = phi i64 [ %ifval27, %merge24 ], [ 0, %else13 ], !dbg !253
  %pad_count29 = load i64, ptr %pad_count, align 8, !dbg !254
  %sub30 = sub i64 %call, %pad_count29, !dbg !254
  %data_len = alloca i64, align 8, !dbg !254
  store i64 %sub30, ptr %data_len, align 8, !dbg !254
    #dbg_declare(ptr %data_len, !245, !DIExpression(), !255)
  %call31 = call ptr @b64_std_alphabet(), !dbg !256
  %r.nat = ptrtoint ptr %call31 to i64, !dbg !256
  %alphabet = alloca i64, align 8, !dbg !256
  store i64 %r.nat, ptr %alphabet, align 8, !dbg !256
    #dbg_declare(ptr %alphabet, !246, !DIExpression(), !257)
  %i = alloca i64, align 8, !dbg !258
  store i64 0, ptr %i, align 8, !dbg !258
  br label %for.cond, !dbg !258

then22:                                           ; preds = %then12
  %pad_count25 = load i64, ptr %pad_count, align 8, !dbg !253
  %add26 = add i64 %pad_count25, 1, !dbg !253
  store i64 %add26, ptr %pad_count, align 8, !dbg !253
  br label %merge24, !dbg !253

else23:                                           ; preds = %then12
  br label %merge24, !dbg !253

merge24:                                          ; preds = %else23, %then22
  %ifval27 = phi i64 [ %add26, %then22 ], [ 0, %else23 ], !dbg !253
  br label %merge14, !dbg !253

for.cond:                                         ; preds = %for.inc, %merge14
  %i32 = load i64, ptr %i, align 8, !dbg !258
  %cmp = icmp slt i64 %i32, %sub30, !dbg !258
  br i1 %cmp, label %for.body, label %for.end, !dbg !258

for.body:                                         ; preds = %for.cond
  %input33 = load ptr, ptr %input, align 8, !dbg !258
  %v.i6434 = ptrtoint ptr %input33 to i64, !dbg !258
  %i35 = load i64, ptr %i, align 8, !dbg !258
  %chr36 = call i64 @byte_at(i64 %v.i6434, i64 %i35), !dbg !258
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !258
  %call37 = call i64 @b64_lookup(ptr %a.ptr, i64 %chr36), !dbg !258
  %lt = icmp slt i64 %call37, 0, !dbg !258
  %lt.i64 = zext i1 %lt to i64, !dbg !258
  %cond38 = trunc i64 %lt.i64 to i1, !dbg !258
  br i1 %cond38, label %then39, label %else40, !dbg !258

for.inc:                                          ; preds = %merge41
  %i.cur = load i64, ptr %i, align 8, !dbg !259
  %i.next = add i64 %i.cur, 1, !dbg !259
  store i64 %i.next, ptr %i, align 8, !dbg !259
  br label %for.cond, !dbg !259

for.end:                                          ; preds = %for.cond
  %pad_count42 = load i64, ptr %pad_count, align 8, !dbg !259
  %gt43 = icmp sgt i64 %pad_count42, 0, !dbg !259
  %gt.i6444 = zext i1 %gt43 to i64, !dbg !259
  %cond45 = trunc i64 %gt.i6444 to i1, !dbg !259
  br i1 %cond45, label %then46, label %else47, !dbg !259

then39:                                           ; preds = %for.body
  ret i1 false, !dbg !259

else40:                                           ; preds = %for.body
  br label %merge41, !dbg !259

merge41:                                          ; preds = %else40
  br label %for.inc, !dbg !259

then46:                                           ; preds = %for.end
  %rem = srem i64 %call, 4, !dbg !259
  %ne = icmp ne i64 %rem, 0, !dbg !259
  %ne.i64 = zext i1 %ne to i64, !dbg !259
  %cond49 = trunc i64 %ne.i64 to i1, !dbg !259
  br i1 %cond49, label %then50, label %else51, !dbg !259

else47:                                           ; preds = %for.end
  br label %merge48, !dbg !260

merge48:                                          ; preds = %else47, %merge52
  %ifval53 = phi i64 [ 0, %merge52 ], [ 0, %else47 ], !dbg !260
  ret i1 true, !dbg !261

then50:                                           ; preds = %then46
  ret i1 false, !dbg !260

else51:                                           ; preds = %then46
  br label %merge52, !dbg !260

merge52:                                          ; preds = %else51
  br label %merge48, !dbg !260
}

define i64 @b64_encoded_length(i64 %0) !dbg !262 {
entry:
  %input_len = alloca i64, align 8, !dbg !261
  store i64 %0, ptr %input_len, align 8, !dbg !261
  %input_len1 = load i64, ptr %input_len, align 8, !dbg !261
  %eq = icmp eq i64 %input_len1, 0, !dbg !261
  %eq.i64 = zext i1 %eq to i64, !dbg !261
  %cond = trunc i64 %eq.i64 to i1, !dbg !261
  br i1 %cond, label %then, label %else, !dbg !261

then:                                             ; preds = %entry
  ret i64 0, !dbg !263

else:                                             ; preds = %entry
  br label %merge, !dbg !263

merge:                                            ; preds = %else
  %input_len2 = load i64, ptr %input_len, align 8, !dbg !264
  %add = add i64 %input_len2, 2, !dbg !264
  %div = sdiv i64 %add, 3, !dbg !264
  %mul = mul i64 %div, 4, !dbg !264
  ret i64 %mul, !dbg !264
}

define i64 @b64_decoded_length(i64 %0) !dbg !265 {
entry:
  %encoded_len = alloca i64, align 8, !dbg !264
  store i64 %0, ptr %encoded_len, align 8, !dbg !264
  %encoded_len1 = load i64, ptr %encoded_len, align 8, !dbg !264
  %eq = icmp eq i64 %encoded_len1, 0, !dbg !264
  %eq.i64 = zext i1 %eq to i64, !dbg !264
  %cond = trunc i64 %eq.i64 to i1, !dbg !264
  br i1 %cond, label %then, label %else, !dbg !264

then:                                             ; preds = %entry
  ret i64 0, !dbg !266

else:                                             ; preds = %entry
  br label %merge, !dbg !266

merge:                                            ; preds = %else
  %encoded_len2 = load i64, ptr %encoded_len, align 8, !dbg !267
  %div = sdiv i64 %encoded_len2, 4, !dbg !267
  %mul = mul i64 %div, 3, !dbg !267
  ret i64 %mul, !dbg !267
}

define ptr @b64_encode_no_pad(ptr %0) !dbg !268 {
entry:
  %input = alloca ptr, align 8, !dbg !267
  store ptr %0, ptr %input, align 8, !dbg !267
  %input1 = load ptr, ptr %input, align 8, !dbg !269
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !269
  %call = call ptr @b64_std_alphabet(), !dbg !269
  %r.nat = ptrtoint ptr %call to i64, !dbg !269
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !269
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !269
  %call3 = call ptr @b64_encode_impl(ptr %a.ptr, ptr %a.ptr2, i1 false), !dbg !269
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !269
  %ret.ptr = inttoptr i64 %r.nat4 to ptr, !dbg !269
  ret ptr %ret.ptr, !dbg !269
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
!10 = !DILocation(line: 21, column: 13, scope: !8)
!11 = !DILocation(line: 24, column: 5, scope: !8)
!12 = distinct !DISubprogram(name: "b64_byte_chr", linkageName: "b64_byte_chr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14, !16, !17}
!14 = !DILocalVariable(name: "lo", scope: !12, file: !1, line: 30, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "hi", scope: !12, file: !1, line: 31, type: !15)
!17 = !DILocalVariable(name: "qr", scope: !12, file: !1, line: 39, type: !15)
!18 = !DILocation(line: 30, column: 5, scope: !12)
!19 = !DILocation(line: 30, scope: !12)
!20 = !DILocation(line: 31, column: 5, scope: !12)
!21 = !DILocation(line: 31, scope: !12)
!22 = !DILocation(line: 32, column: 19, scope: !12)
!23 = !DILocation(line: 33, column: 19, scope: !12)
!24 = !DILocation(line: 34, column: 20, scope: !12)
!25 = !DILocation(line: 35, column: 20, scope: !12)
!26 = !DILocation(line: 36, column: 20, scope: !12)
!27 = !DILocation(line: 37, column: 20, scope: !12)
!28 = !DILocation(line: 39, column: 9, scope: !12)
!29 = !DILocation(line: 39, scope: !12)
!30 = !DILocation(line: 42, column: 9, scope: !12)
!31 = !DILocation(line: 46, column: 13, scope: !12)
!32 = !DILocation(line: 49, column: 5, scope: !12)
!33 = distinct !DISubprogram(name: "b64_encode_impl", linkageName: "b64_encode_impl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64}
!35 = !DILocalVariable(name: "len", scope: !33, file: !1, line: 54, type: !15)
!36 = !DILocalVariable(name: "result", scope: !33, file: !1, line: 56, type: !15)
!37 = !DILocalVariable(name: "full_groups", scope: !33, file: !1, line: 57, type: !15)
!38 = !DILocalVariable(name: "i", scope: !33, file: !1, line: 61, type: !15)
!39 = !DILocalVariable(name: "b0", scope: !33, file: !1, line: 62, type: !15)
!40 = !DILocalVariable(name: "b1", scope: !33, file: !1, line: 63, type: !15)
!41 = !DILocalVariable(name: "b2", scope: !33, file: !1, line: 64, type: !15)
!42 = !DILocalVariable(name: "idx0", scope: !33, file: !1, line: 65, type: !15)
!43 = !DILocalVariable(name: "idx1", scope: !33, file: !1, line: 66, type: !15)
!44 = !DILocalVariable(name: "idx2", scope: !33, file: !1, line: 67, type: !15)
!45 = !DILocalVariable(name: "idx3", scope: !33, file: !1, line: 68, type: !15)
!46 = !DILocalVariable(name: "c0", scope: !33, file: !1, line: 69, type: !15)
!47 = !DILocalVariable(name: "c1", scope: !33, file: !1, line: 70, type: !15)
!48 = !DILocalVariable(name: "c2", scope: !33, file: !1, line: 71, type: !15)
!49 = !DILocalVariable(name: "c3", scope: !33, file: !1, line: 72, type: !15)
!50 = !DILocalVariable(name: "rem_start", scope: !33, file: !1, line: 77, type: !15)
!51 = !DILocalVariable(name: "rem", scope: !33, file: !1, line: 78, type: !15)
!52 = !DILocalVariable(name: "b0", scope: !33, file: !1, line: 80, type: !15)
!53 = !DILocalVariable(name: "idx0", scope: !33, file: !1, line: 81, type: !15)
!54 = !DILocalVariable(name: "idx1", scope: !33, file: !1, line: 82, type: !15)
!55 = !DILocalVariable(name: "c0", scope: !33, file: !1, line: 83, type: !15)
!56 = !DILocalVariable(name: "c1", scope: !33, file: !1, line: 84, type: !15)
!57 = !DILocalVariable(name: "b0", scope: !33, file: !1, line: 91, type: !15)
!58 = !DILocalVariable(name: "b1", scope: !33, file: !1, line: 92, type: !15)
!59 = !DILocalVariable(name: "idx0", scope: !33, file: !1, line: 93, type: !15)
!60 = !DILocalVariable(name: "idx1", scope: !33, file: !1, line: 94, type: !15)
!61 = !DILocalVariable(name: "idx2", scope: !33, file: !1, line: 95, type: !15)
!62 = !DILocalVariable(name: "c0", scope: !33, file: !1, line: 96, type: !15)
!63 = !DILocalVariable(name: "c1", scope: !33, file: !1, line: 97, type: !15)
!64 = !DILocalVariable(name: "c2", scope: !33, file: !1, line: 98, type: !15)
!65 = !DILocation(line: 54, column: 5, scope: !33)
!66 = !DILocation(line: 54, scope: !33)
!67 = !DILocation(line: 55, column: 19, scope: !33)
!68 = !DILocation(line: 56, column: 5, scope: !33)
!69 = !DILocation(line: 56, scope: !33)
!70 = !DILocation(line: 57, column: 5, scope: !33)
!71 = !DILocation(line: 57, scope: !33)
!72 = !DILocation(line: 60, column: 5, scope: !33)
!73 = !DILocation(line: 61, column: 9, scope: !33)
!74 = !DILocation(line: 61, scope: !33)
!75 = !DILocation(line: 62, column: 9, scope: !33)
!76 = !DILocation(line: 62, scope: !33)
!77 = !DILocation(line: 63, column: 9, scope: !33)
!78 = !DILocation(line: 63, scope: !33)
!79 = !DILocation(line: 64, column: 9, scope: !33)
!80 = !DILocation(line: 64, scope: !33)
!81 = !DILocation(line: 65, column: 9, scope: !33)
!82 = !DILocation(line: 65, scope: !33)
!83 = !DILocation(line: 66, column: 9, scope: !33)
!84 = !DILocation(line: 66, scope: !33)
!85 = !DILocation(line: 67, column: 9, scope: !33)
!86 = !DILocation(line: 67, scope: !33)
!87 = !DILocation(line: 68, column: 9, scope: !33)
!88 = !DILocation(line: 68, scope: !33)
!89 = !DILocation(line: 69, column: 9, scope: !33)
!90 = !DILocation(line: 69, scope: !33)
!91 = !DILocation(line: 70, column: 9, scope: !33)
!92 = !DILocation(line: 70, scope: !33)
!93 = !DILocation(line: 71, column: 9, scope: !33)
!94 = !DILocation(line: 71, scope: !33)
!95 = !DILocation(line: 72, column: 9, scope: !33)
!96 = !DILocation(line: 72, scope: !33)
!97 = !DILocation(line: 73, column: 16, scope: !33)
!98 = !DILocation(line: 77, column: 5, scope: !33)
!99 = !DILocation(line: 77, scope: !33)
!100 = !DILocation(line: 78, column: 5, scope: !33)
!101 = !DILocation(line: 78, scope: !33)
!102 = !DILocation(line: 80, column: 9, scope: !33)
!103 = !DILocation(line: 80, scope: !33)
!104 = !DILocation(line: 81, column: 9, scope: !33)
!105 = !DILocation(line: 81, scope: !33)
!106 = !DILocation(line: 82, column: 9, scope: !33)
!107 = !DILocation(line: 82, scope: !33)
!108 = !DILocation(line: 83, column: 9, scope: !33)
!109 = !DILocation(line: 83, scope: !33)
!110 = !DILocation(line: 84, column: 9, scope: !33)
!111 = !DILocation(line: 84, scope: !33)
!112 = !DILocation(line: 88, column: 20, scope: !33)
!113 = !DILocation(line: 102, column: 20, scope: !33)
!114 = !DILocation(line: 106, column: 5, scope: !33)
!115 = !DILocation(line: 86, column: 20, scope: !33)
!116 = !DILocation(line: 91, column: 9, scope: !33)
!117 = !DILocation(line: 91, scope: !33)
!118 = !DILocation(line: 92, column: 9, scope: !33)
!119 = !DILocation(line: 92, scope: !33)
!120 = !DILocation(line: 93, column: 9, scope: !33)
!121 = !DILocation(line: 93, scope: !33)
!122 = !DILocation(line: 94, column: 9, scope: !33)
!123 = !DILocation(line: 94, scope: !33)
!124 = !DILocation(line: 95, column: 9, scope: !33)
!125 = !DILocation(line: 95, scope: !33)
!126 = !DILocation(line: 96, column: 9, scope: !33)
!127 = !DILocation(line: 96, scope: !33)
!128 = !DILocation(line: 97, column: 9, scope: !33)
!129 = !DILocation(line: 97, scope: !33)
!130 = !DILocation(line: 98, column: 9, scope: !33)
!131 = !DILocation(line: 98, scope: !33)
!132 = !DILocation(line: 100, column: 20, scope: !33)
!133 = distinct !DISubprogram(name: "b64_decode_impl", linkageName: "b64_decode_impl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161}
!135 = !DILocalVariable(name: "len", scope: !133, file: !1, line: 111, type: !15)
!136 = !DILocalVariable(name: "result", scope: !133, file: !1, line: 122, type: !15)
!137 = !DILocalVariable(name: "full_groups", scope: !133, file: !1, line: 123, type: !15)
!138 = !DILocalVariable(name: "i", scope: !133, file: !1, line: 127, type: !15)
!139 = !DILocalVariable(name: "v0", scope: !133, file: !1, line: 128, type: !15)
!140 = !DILocalVariable(name: "v1", scope: !133, file: !1, line: 129, type: !15)
!141 = !DILocalVariable(name: "v2", scope: !133, file: !1, line: 130, type: !15)
!142 = !DILocalVariable(name: "v3", scope: !133, file: !1, line: 131, type: !15)
!143 = !DILocalVariable(name: "byte0", scope: !133, file: !1, line: 136, type: !15)
!144 = !DILocalVariable(name: "byte1", scope: !133, file: !1, line: 137, type: !15)
!145 = !DILocalVariable(name: "byte2", scope: !133, file: !1, line: 138, type: !15)
!146 = !DILocalVariable(name: "ch0", scope: !133, file: !1, line: 139, type: !15)
!147 = !DILocalVariable(name: "ch1", scope: !133, file: !1, line: 140, type: !15)
!148 = !DILocalVariable(name: "ch2", scope: !133, file: !1, line: 141, type: !15)
!149 = !DILocalVariable(name: "rem_start", scope: !133, file: !1, line: 146, type: !15)
!150 = !DILocalVariable(name: "rem", scope: !133, file: !1, line: 147, type: !15)
!151 = !DILocalVariable(name: "v0", scope: !133, file: !1, line: 149, type: !15)
!152 = !DILocalVariable(name: "v1", scope: !133, file: !1, line: 150, type: !15)
!153 = !DILocalVariable(name: "byte0", scope: !133, file: !1, line: 153, type: !15)
!154 = !DILocalVariable(name: "ch0", scope: !133, file: !1, line: 154, type: !15)
!155 = !DILocalVariable(name: "v0", scope: !133, file: !1, line: 157, type: !15)
!156 = !DILocalVariable(name: "v1", scope: !133, file: !1, line: 158, type: !15)
!157 = !DILocalVariable(name: "v2", scope: !133, file: !1, line: 159, type: !15)
!158 = !DILocalVariable(name: "byte0", scope: !133, file: !1, line: 163, type: !15)
!159 = !DILocalVariable(name: "byte1", scope: !133, file: !1, line: 164, type: !15)
!160 = !DILocalVariable(name: "ch0", scope: !133, file: !1, line: 165, type: !15)
!161 = !DILocalVariable(name: "ch1", scope: !133, file: !1, line: 166, type: !15)
!162 = !DILocation(line: 111, column: 5, scope: !133)
!163 = !DILocation(line: 111, scope: !133)
!164 = !DILocation(line: 112, column: 19, scope: !133)
!165 = !DILocation(line: 116, column: 39, scope: !133)
!166 = !DILocation(line: 119, column: 39, scope: !133)
!167 = !DILocation(line: 122, column: 5, scope: !133)
!168 = !DILocation(line: 122, scope: !133)
!169 = !DILocation(line: 123, column: 5, scope: !133)
!170 = !DILocation(line: 123, scope: !133)
!171 = !DILocation(line: 126, column: 5, scope: !133)
!172 = !DILocation(line: 127, column: 9, scope: !133)
!173 = !DILocation(line: 127, scope: !133)
!174 = !DILocation(line: 128, column: 9, scope: !133)
!175 = !DILocation(line: 128, scope: !133)
!176 = !DILocation(line: 129, column: 9, scope: !133)
!177 = !DILocation(line: 129, scope: !133)
!178 = !DILocation(line: 130, column: 9, scope: !133)
!179 = !DILocation(line: 130, scope: !133)
!180 = !DILocation(line: 131, column: 9, scope: !133)
!181 = !DILocation(line: 131, scope: !133)
!182 = !DILocation(line: 142, column: 16, scope: !133)
!183 = !DILocation(line: 146, column: 5, scope: !133)
!184 = !DILocation(line: 146, scope: !133)
!185 = !DILocation(line: 147, column: 5, scope: !133)
!186 = !DILocation(line: 147, scope: !133)
!187 = !DILocation(line: 132, column: 21, scope: !133)
!188 = !DILocation(line: 133, column: 21, scope: !133)
!189 = !DILocation(line: 134, column: 21, scope: !133)
!190 = !DILocation(line: 135, column: 21, scope: !133)
!191 = !DILocation(line: 136, column: 9, scope: !133)
!192 = !DILocation(line: 136, scope: !133)
!193 = !DILocation(line: 137, column: 9, scope: !133)
!194 = !DILocation(line: 137, scope: !133)
!195 = !DILocation(line: 138, column: 9, scope: !133)
!196 = !DILocation(line: 138, scope: !133)
!197 = !DILocation(line: 139, column: 9, scope: !133)
!198 = !DILocation(line: 139, scope: !133)
!199 = !DILocation(line: 140, column: 9, scope: !133)
!200 = !DILocation(line: 140, scope: !133)
!201 = !DILocation(line: 141, column: 9, scope: !133)
!202 = !DILocation(line: 141, scope: !133)
!203 = !DILocation(line: 149, column: 9, scope: !133)
!204 = !DILocation(line: 149, scope: !133)
!205 = !DILocation(line: 150, column: 9, scope: !133)
!206 = !DILocation(line: 150, scope: !133)
!207 = !DILocation(line: 155, column: 16, scope: !133)
!208 = !DILocation(line: 167, column: 16, scope: !133)
!209 = !DILocation(line: 170, column: 5, scope: !133)
!210 = !DILocation(line: 151, column: 21, scope: !133)
!211 = !DILocation(line: 152, column: 21, scope: !133)
!212 = !DILocation(line: 153, column: 9, scope: !133)
!213 = !DILocation(line: 153, scope: !133)
!214 = !DILocation(line: 154, column: 9, scope: !133)
!215 = !DILocation(line: 154, scope: !133)
!216 = !DILocation(line: 157, column: 9, scope: !133)
!217 = !DILocation(line: 157, scope: !133)
!218 = !DILocation(line: 158, column: 9, scope: !133)
!219 = !DILocation(line: 158, scope: !133)
!220 = !DILocation(line: 159, column: 9, scope: !133)
!221 = !DILocation(line: 159, scope: !133)
!222 = !DILocation(line: 160, column: 21, scope: !133)
!223 = !DILocation(line: 161, column: 21, scope: !133)
!224 = !DILocation(line: 162, column: 21, scope: !133)
!225 = !DILocation(line: 163, column: 9, scope: !133)
!226 = !DILocation(line: 163, scope: !133)
!227 = !DILocation(line: 164, column: 9, scope: !133)
!228 = !DILocation(line: 164, scope: !133)
!229 = !DILocation(line: 165, column: 9, scope: !133)
!230 = !DILocation(line: 165, scope: !133)
!231 = !DILocation(line: 166, column: 9, scope: !133)
!232 = !DILocation(line: 166, scope: !133)
!233 = distinct !DISubprogram(name: "b64_encode", linkageName: "b64_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!234 = !DILocation(line: 177, column: 5, scope: !233)
!235 = distinct !DISubprogram(name: "b64_decode", linkageName: "b64_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!236 = !DILocation(line: 182, column: 5, scope: !235)
!237 = distinct !DISubprogram(name: "b64_encode_url", linkageName: "b64_encode_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!238 = !DILocation(line: 187, column: 5, scope: !237)
!239 = distinct !DISubprogram(name: "b64_decode_url", linkageName: "b64_decode_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 192, column: 5, scope: !239)
!241 = distinct !DISubprogram(name: "b64_is_valid", linkageName: "b64_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243, !244, !245, !246}
!243 = !DILocalVariable(name: "len", scope: !241, file: !1, line: 197, type: !15)
!244 = !DILocalVariable(name: "pad_count", scope: !241, file: !1, line: 201, type: !15)
!245 = !DILocalVariable(name: "data_len", scope: !241, file: !1, line: 207, type: !15)
!246 = !DILocalVariable(name: "alphabet", scope: !241, file: !1, line: 208, type: !15)
!247 = !DILocation(line: 197, column: 5, scope: !241)
!248 = !DILocation(line: 197, scope: !241)
!249 = !DILocation(line: 198, column: 19, scope: !241)
!250 = !DILocation(line: 201, column: 5, scope: !241)
!251 = !DILocation(line: 201, scope: !241)
!252 = !DILocation(line: 202, column: 41, scope: !241)
!253 = !DILocation(line: 204, column: 45, scope: !241)
!254 = !DILocation(line: 207, column: 5, scope: !241)
!255 = !DILocation(line: 207, scope: !241)
!256 = !DILocation(line: 208, column: 5, scope: !241)
!257 = !DILocation(line: 208, scope: !241)
!258 = !DILocation(line: 211, column: 5, scope: !241)
!259 = !DILocation(line: 213, column: 13, scope: !241)
!260 = !DILocation(line: 219, column: 27, scope: !241)
!261 = !DILocation(line: 222, column: 5, scope: !241)
!262 = distinct !DISubprogram(name: "b64_encoded_length", linkageName: "b64_encoded_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!263 = !DILocation(line: 227, column: 25, scope: !262)
!264 = !DILocation(line: 228, column: 5, scope: !262)
!265 = distinct !DISubprogram(name: "b64_decoded_length", linkageName: "b64_decoded_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!266 = !DILocation(line: 233, column: 27, scope: !265)
!267 = !DILocation(line: 234, column: 5, scope: !265)
!268 = distinct !DISubprogram(name: "b64_encode_no_pad", linkageName: "b64_encode_no_pad", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = !DILocation(line: 239, column: 5, scope: !268)
