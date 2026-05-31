; ModuleID = 'bootstrap/stage2/src/tools/mod/build_detect.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_detect.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.3 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--emit-meta-dir\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--cache\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dep-meta\00" }>

declare i64 @scan_uses_in_file(i64)

declare i64 @use_scan_ok(i64)

declare i64 @use_scan_count(i64)

declare i64 @use_scan_at(i64, i64)

define internal i64 @bd_match_use_to_pkg(i64 %0, i64 %1) !dbg !2 {
entry:
  %u = alloca i64, align 8
  store i64 %0, ptr %u, align 8
  %all_pkg_names = alloca i64, align 8
  store i64 %1, ptr %all_pkg_names, align 8
  %best = alloca i64, align 8, !dbg !10
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %best, align 8, !dbg !10, !tbaa !11
    #dbg_declare(ptr %best, !6, !DIExpression(), !15)
  %i = alloca i64, align 8, !dbg !16
  store i64 0, ptr %i, align 8, !dbg !16, !tbaa !11
    #dbg_declare(ptr %i, !8, !DIExpression(), !17)
  br label %while.cond, !dbg !18

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !18, !tbaa !11
  %all_pkg_names2 = load i64, ptr %all_pkg_names, align 8, !dbg !18, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %all_pkg_names2), !dbg !18
  %lt = icmp slt i64 %i1, %tlen, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond, label %while.body, label %while.end, !dbg !18

while.body:                                       ; preds = %while.cond
  %all_pkg_names3 = load i64, ptr %all_pkg_names, align 8, !dbg !19, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !19, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %all_pkg_names3, i64 %i4), !dbg !19
  %pkg = alloca i64, align 8, !dbg !19
  store i64 %tget, ptr %pkg, align 8, !dbg !19
    #dbg_declare(ptr %pkg, !9, !DIExpression(), !20)
  %u5 = load i64, ptr %u, align 8, !dbg !19, !tbaa !11
  %streq = call i64 @str_eq(i64 %u5, i64 %tget), !dbg !19
  %cond6 = trunc i64 %streq to i1, !dbg !19
  br i1 %cond6, label %then, label %else, !dbg !19

while.end:                                        ; preds = %while.cond
  %best51 = load i64, ptr %best, align 8, !dbg !21, !tbaa !11
  ret i64 %best51, !dbg !21

then:                                             ; preds = %while.body
  %call = call i64 @len(i64 %tget), !dbg !19
  %best7 = load i64, ptr %best, align 8, !dbg !19, !tbaa !11
  %call8 = call i64 @len(i64 %best7), !dbg !19
  %gt = icmp sgt i64 %call, %call8, !dbg !19
  %gt.i64 = zext i1 %gt to i64, !dbg !19
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !19
  br i1 %cond9, label %then10, label %else11, !dbg !19

else:                                             ; preds = %while.body
  %u13 = load i64, ptr %u, align 8, !dbg !22, !tbaa !11
  %call14 = call i64 @len(i64 %u13), !dbg !22
  %call15 = call i64 @len(i64 %tget), !dbg !22
  %gt16 = icmp sgt i64 %call14, %call15, !dbg !22
  %gt.i6417 = zext i1 %gt16 to i64, !dbg !22
  %cond18 = trunc i64 %gt.i6417 to i1, !dbg !22
  br i1 %cond18, label %then19, label %else20, !dbg !22

merge:                                            ; preds = %merge21, %merge12
  %ifval49 = phi i64 [ %ifval, %merge12 ], [ %ifval48, %merge21 ], !dbg !23
  %i50 = load i64, ptr %i, align 8, !dbg !24, !tbaa !11
  %add = add i64 %i50, 1, !dbg !24
  store i64 %add, ptr %i, align 8, !dbg !24, !tbaa !11
  br label %while.cond, !dbg !24

then10:                                           ; preds = %then
  store i64 %tget, ptr %best, align 8, !dbg !22, !tbaa !11
  br label %merge12, !dbg !22

else11:                                           ; preds = %then
  br label %merge12, !dbg !22

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %tget, %then10 ], [ 0, %else11 ], !dbg !22
  br label %merge, !dbg !22

then19:                                           ; preds = %else
  %u22 = load i64, ptr %u, align 8, !dbg !22, !tbaa !11
  %call23 = call i64 @len(i64 %tget), !dbg !22
  %call24 = call i64 @slice(i64 %u22, i64 0, i64 %call23), !dbg !22
  %streq25 = call i64 @str_eq(i64 %call24, i64 %tget), !dbg !22
  %cond26 = trunc i64 %streq25 to i1, !dbg !22
  br i1 %cond26, label %then27, label %else28, !dbg !22

else20:                                           ; preds = %else
  br label %merge21, !dbg !23

merge21:                                          ; preds = %else20, %merge29
  %ifval48 = phi i64 [ %ifval47, %merge29 ], [ 0, %else20 ], !dbg !23
  br label %merge, !dbg !23

then27:                                           ; preds = %then19
  %u30 = load i64, ptr %u, align 8, !dbg !22, !tbaa !11
  %call31 = call i64 @len(i64 %tget), !dbg !22
  %chr = call i64 @byte_at(i64 %u30, i64 %call31), !dbg !22
  %eq = icmp eq i64 %chr, 46, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond32 = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond32, label %then33, label %else34, !dbg !22

else28:                                           ; preds = %then19
  br label %merge29, !dbg !23

merge29:                                          ; preds = %else28, %merge35
  %ifval47 = phi i64 [ %ifval46, %merge35 ], [ 0, %else28 ], !dbg !23
  br label %merge21, !dbg !23

then33:                                           ; preds = %then27
  %call36 = call i64 @len(i64 %tget), !dbg !22
  %best37 = load i64, ptr %best, align 8, !dbg !22, !tbaa !11
  %call38 = call i64 @len(i64 %best37), !dbg !22
  %gt39 = icmp sgt i64 %call36, %call38, !dbg !22
  %gt.i6440 = zext i1 %gt39 to i64, !dbg !22
  %cond41 = trunc i64 %gt.i6440 to i1, !dbg !22
  br i1 %cond41, label %then42, label %else43, !dbg !22

else34:                                           ; preds = %then27
  br label %merge35, !dbg !23

merge35:                                          ; preds = %else34, %merge44
  %ifval46 = phi i64 [ %ifval45, %merge44 ], [ 0, %else34 ], !dbg !23
  br label %merge29, !dbg !23

then42:                                           ; preds = %then33
  store i64 %tget, ptr %best, align 8, !dbg !23, !tbaa !11
  br label %merge44, !dbg !23

else43:                                           ; preds = %then33
  br label %merge44, !dbg !23

merge44:                                          ; preds = %else43, %then42
  %ifval45 = phi i64 [ %tget, %then42 ], [ 0, %else43 ], !dbg !23
  br label %merge35, !dbg !23
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @byte_at(i64, i64)

define internal i64 @bd_list_has(i64 %0, i64 %1) !dbg !25 {
entry:
  %xs = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %xs, align 8, !dbg !21
  %v = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %v, align 8, !dbg !21
  %i = alloca i64, align 8, !dbg !28
  store i64 0, ptr %i, align 8, !dbg !28, !tbaa !11
    #dbg_declare(ptr %i, !27, !DIExpression(), !29)
  br label %while.cond, !dbg !30

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !30, !tbaa !11
  %xs2 = load i64, ptr %xs, align 8, !dbg !30, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !30
  %lt = icmp slt i64 %i1, %tlen, !dbg !30
  %lt.i64 = zext i1 %lt to i64, !dbg !30
  %cond = trunc i64 %lt.i64 to i1, !dbg !30
  br i1 %cond, label %while.body, label %while.end, !dbg !30

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !30, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !30, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !30
  %v5 = load i64, ptr %v, align 8, !dbg !30, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %v5), !dbg !30
  %cond6 = trunc i64 %streq to i1, !dbg !30
  br i1 %cond6, label %then, label %else, !dbg !30

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !31

then:                                             ; preds = %while.body
  ret i64 1, !dbg !32

else:                                             ; preds = %while.body
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !33, !tbaa !11
  %add = add i64 %i7, 1, !dbg !33
  store i64 %add, ptr %i, align 8, !dbg !33, !tbaa !11
  br label %while.cond, !dbg !33
}

define internal i64 @bd_str_lt(i64 %0, i64 %1) !dbg !34 {
entry:
  %a = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %a, align 8, !dbg !31
  %b = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %b, align 8, !dbg !31
  %i = alloca i64, align 8, !dbg !42
  store i64 0, ptr %i, align 8, !dbg !42, !tbaa !11
    #dbg_declare(ptr %i, !36, !DIExpression(), !43)
  %a1 = load i64, ptr %a, align 8, !dbg !44, !tbaa !11
  %call = call i64 @len(i64 %a1), !dbg !44
  %la = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %la, align 8, !dbg !44
    #dbg_declare(ptr %la, !37, !DIExpression(), !45)
  %b2 = load i64, ptr %b, align 8, !dbg !46, !tbaa !11
  %call3 = call i64 @len(i64 %b2), !dbg !46
  %lb = alloca i64, align 8, !dbg !46
  store i64 %call3, ptr %lb, align 8, !dbg !46
    #dbg_declare(ptr %lb, !38, !DIExpression(), !47)
  %lim = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %lim, align 8, !dbg !48, !tbaa !11
    #dbg_declare(ptr %lim, !39, !DIExpression(), !49)
  %lim4 = load i64, ptr %lim, align 8, !dbg !48, !tbaa !11
  %lt = icmp slt i64 %call3, %lim4, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  store i64 %call3, ptr %lim, align 8, !dbg !50, !tbaa !11
  br label %merge, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !50
  br label %while.cond, !dbg !51

while.cond:                                       ; preds = %merge24, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !51, !tbaa !11
  %lim6 = load i64, ptr %lim, align 8, !dbg !51, !tbaa !11
  %lt7 = icmp slt i64 %i5, %lim6, !dbg !51
  %lt.i648 = zext i1 %lt7 to i64, !dbg !51
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !51
  br i1 %cond9, label %while.body, label %while.end, !dbg !51

while.body:                                       ; preds = %while.cond
  %a10 = load i64, ptr %a, align 8, !dbg !52, !tbaa !11
  %i11 = load i64, ptr %i, align 8, !dbg !52, !tbaa !11
  %chr = call i64 @byte_at(i64 %a10, i64 %i11), !dbg !52
  %ca = alloca i64, align 8, !dbg !52
  store i64 %chr, ptr %ca, align 8, !dbg !52
    #dbg_declare(ptr %ca, !40, !DIExpression(), !53)
  %b12 = load i64, ptr %b, align 8, !dbg !54, !tbaa !11
  %i13 = load i64, ptr %i, align 8, !dbg !54, !tbaa !11
  %chr14 = call i64 @byte_at(i64 %b12, i64 %i13), !dbg !54
  %cb = alloca i64, align 8, !dbg !54
  store i64 %chr14, ptr %cb, align 8, !dbg !54
    #dbg_declare(ptr %cb, !41, !DIExpression(), !55)
  %lt15 = icmp slt i64 %chr, %chr14, !dbg !54
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !54
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !54
  br i1 %cond17, label %then18, label %else19, !dbg !54

while.end:                                        ; preds = %while.cond
  %lt26 = icmp slt i64 %call, %call3, !dbg !56
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !56
  ret i64 %lt.i6427, !dbg !56

then18:                                           ; preds = %while.body
  ret i64 1, !dbg !57

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !57

merge20:                                          ; preds = %else19
  %gt = icmp sgt i64 %chr, %chr14, !dbg !57
  %gt.i64 = zext i1 %gt to i64, !dbg !57
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !57
  br i1 %cond21, label %then22, label %else23, !dbg !57

then22:                                           ; preds = %merge20
  ret i64 0, !dbg !58

else23:                                           ; preds = %merge20
  br label %merge24, !dbg !58

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !59, !tbaa !11
  %add = add i64 %i25, 1, !dbg !59
  store i64 %add, ptr %i, align 8, !dbg !59, !tbaa !11
  br label %while.cond, !dbg !59
}

define internal i64 @bd_sort_strings(i64 %0) !dbg !60 {
entry:
  %xs = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %xs, align 8, !dbg !56
  %xs1 = load i64, ptr %xs, align 8, !dbg !74, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %xs1), !dbg !74
  %n = alloca i64, align 8, !dbg !74
  store i64 %tlen, ptr %n, align 8, !dbg !74
    #dbg_declare(ptr %n, !62, !DIExpression(), !75)
  %taken = alloca i64, align 8, !dbg !76
  %call = call i64 @List.new(), !dbg !76
  store i64 %call, ptr %taken, align 8, !dbg !76, !tbaa !11
    #dbg_declare(ptr %taken, !63, !DIExpression(), !77)
  %i = alloca i64, align 8, !dbg !78
  store i64 0, ptr %i, align 8, !dbg !78, !tbaa !11
    #dbg_declare(ptr %i, !64, !DIExpression(), !79)
  br label %while.cond, !dbg !80

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !80, !tbaa !11
  %lt = icmp slt i64 %i2, %tlen, !dbg !80
  %lt.i64 = zext i1 %lt to i64, !dbg !80
  %cond = trunc i64 %lt.i64 to i1, !dbg !80
  br i1 %cond, label %while.body, label %while.end, !dbg !80

while.body:                                       ; preds = %while.cond
  %taken3 = load i64, ptr %taken, align 8, !dbg !80, !tbaa !11
  %call4 = call i64 @List.push(i64 %taken3, i64 0), !dbg !80
  %i5 = load i64, ptr %i, align 8, !dbg !81, !tbaa !11
  %add = add i64 %i5, 1, !dbg !81
  store i64 %add, ptr %i, align 8, !dbg !81, !tbaa !11
  br label %while.cond, !dbg !81

while.end:                                        ; preds = %while.cond
  %out = alloca i64, align 8, !dbg !82
  %call6 = call i64 @List.new(), !dbg !82
  store i64 %call6, ptr %out, align 8, !dbg !82, !tbaa !11
    #dbg_declare(ptr %out, !65, !DIExpression(), !83)
  %emitted = alloca i64, align 8, !dbg !84
  store i64 0, ptr %emitted, align 8, !dbg !84, !tbaa !11
    #dbg_declare(ptr %emitted, !66, !DIExpression(), !85)
  br label %while.cond7, !dbg !86

while.cond7:                                      ; preds = %while.end64, %while.end
  %emitted10 = load i64, ptr %emitted, align 8, !dbg !86, !tbaa !11
  %lt11 = icmp slt i64 %emitted10, %tlen, !dbg !86
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !86
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !86
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !86

while.body8:                                      ; preds = %while.cond7
  %min_idx = alloca i64, align 8, !dbg !87
  store i64 -1, ptr %min_idx, align 8, !dbg !87, !tbaa !11
    #dbg_declare(ptr %min_idx, !67, !DIExpression(), !88)
  %k = alloca i64, align 8, !dbg !89
  store i64 0, ptr %k, align 8, !dbg !89, !tbaa !11
    #dbg_declare(ptr %k, !68, !DIExpression(), !90)
  br label %while.cond14, !dbg !91

while.end9:                                       ; preds = %while.cond7
  %out90 = load i64, ptr %out, align 8, !dbg !92, !tbaa !11
  ret i64 %out90, !dbg !92

while.cond14:                                     ; preds = %merge, %while.body8
  %k17 = load i64, ptr %k, align 8, !dbg !91, !tbaa !11
  %lt18 = icmp slt i64 %k17, %tlen, !dbg !91
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !91
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !91
  br i1 %cond20, label %while.body15, label %while.end16, !dbg !91

while.body15:                                     ; preds = %while.cond14
  %taken21 = load i64, ptr %taken, align 8, !dbg !93, !tbaa !11
  %k22 = load i64, ptr %k, align 8, !dbg !93, !tbaa !11
  %idx = call i64 @List.__index(i64 %taken21, i64 %k22), !dbg !93
  %t = alloca i64, align 8, !dbg !93
  store i64 %idx, ptr %t, align 8, !dbg !93
    #dbg_declare(ptr %t, !69, !DIExpression(), !94)
  %eq = icmp eq i64 %idx, 0, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond23, label %then, label %else, !dbg !93

while.end16:                                      ; preds = %while.cond14
  %min_idx47 = load i64, ptr %min_idx, align 8, !dbg !95, !tbaa !11
  %lt48 = icmp slt i64 %min_idx47, 0, !dbg !95
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !95
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !95
  br i1 %cond50, label %then51, label %else52, !dbg !95

then:                                             ; preds = %while.body15
  %min_idx24 = load i64, ptr %min_idx, align 8, !dbg !93, !tbaa !11
  %lt25 = icmp slt i64 %min_idx24, 0, !dbg !93
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !93
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !93
  br i1 %cond27, label %then28, label %else29, !dbg !93

else:                                             ; preds = %while.body15
  br label %merge, !dbg !96

merge:                                            ; preds = %else, %merge30
  %ifval44 = phi i64 [ %ifval43, %merge30 ], [ 0, %else ], !dbg !96
  %k45 = load i64, ptr %k, align 8, !dbg !95, !tbaa !11
  %add46 = add i64 %k45, 1, !dbg !95
  store i64 %add46, ptr %k, align 8, !dbg !95, !tbaa !11
  br label %while.cond14, !dbg !95

then28:                                           ; preds = %then
  %k31 = load i64, ptr %k, align 8, !dbg !97, !tbaa !11
  store i64 %k31, ptr %min_idx, align 8, !dbg !97, !tbaa !11
  br label %merge30, !dbg !97

else29:                                           ; preds = %then
  %xs32 = load i64, ptr %xs, align 8, !dbg !98, !tbaa !11
  %k33 = load i64, ptr %k, align 8, !dbg !98, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %xs32, i64 %k33), !dbg !98
  %a = alloca i64, align 8, !dbg !98
  store i64 %tget, ptr %a, align 8, !dbg !98
    #dbg_declare(ptr %a, !70, !DIExpression(), !99)
  %xs34 = load i64, ptr %xs, align 8, !dbg !100, !tbaa !11
  %min_idx35 = load i64, ptr %min_idx, align 8, !dbg !100, !tbaa !11
  %tget36 = call i64 @__typed_list_get_8(i64 %xs34, i64 %min_idx35), !dbg !100
  %b = alloca i64, align 8, !dbg !100
  store i64 %tget36, ptr %b, align 8, !dbg !100
    #dbg_declare(ptr %b, !71, !DIExpression(), !101)
  %call37 = call i64 @bd_str_lt(i64 %tget, i64 %tget36), !dbg !100
  %cond38 = trunc i64 %call37 to i1, !dbg !100
  br i1 %cond38, label %then39, label %else40, !dbg !100

merge30:                                          ; preds = %merge41, %then28
  %ifval43 = phi i64 [ %k31, %then28 ], [ %ifval, %merge41 ], !dbg !96
  br label %merge, !dbg !96

then39:                                           ; preds = %else29
  %k42 = load i64, ptr %k, align 8, !dbg !96, !tbaa !11
  store i64 %k42, ptr %min_idx, align 8, !dbg !96, !tbaa !11
  br label %merge41, !dbg !96

else40:                                           ; preds = %else29
  br label %merge41, !dbg !96

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ %k42, %then39 ], [ 0, %else40 ], !dbg !96
  br label %merge30, !dbg !96

then51:                                           ; preds = %while.end16
  %out54 = load i64, ptr %out, align 8, !dbg !102, !tbaa !11
  ret i64 %out54, !dbg !102

else52:                                           ; preds = %while.end16
  br label %merge53, !dbg !102

merge53:                                          ; preds = %else52
  %out55 = load i64, ptr %out, align 8, !dbg !102, !tbaa !11
  %xs56 = load i64, ptr %xs, align 8, !dbg !102, !tbaa !11
  %min_idx57 = load i64, ptr %min_idx, align 8, !dbg !102, !tbaa !11
  %tget58 = call i64 @__typed_list_get_8(i64 %xs56, i64 %min_idx57), !dbg !102
  %call59 = call i64 @List.push(i64 %out55, i64 %tget58), !dbg !102
  %new_taken = alloca i64, align 8, !dbg !103
  %call60 = call i64 @List.new(), !dbg !103
  store i64 %call60, ptr %new_taken, align 8, !dbg !103, !tbaa !11
    #dbg_declare(ptr %new_taken, !72, !DIExpression(), !104)
  %t61 = alloca i64, align 8, !dbg !105
  store i64 0, ptr %t61, align 8, !dbg !105, !tbaa !11
    #dbg_declare(ptr %t61, !73, !DIExpression(), !106)
  br label %while.cond62, !dbg !107

while.cond62:                                     ; preds = %merge76, %merge53
  %t65 = load i64, ptr %t61, align 8, !dbg !107, !tbaa !11
  %lt66 = icmp slt i64 %t65, %tlen, !dbg !107
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !107
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !107
  br i1 %cond68, label %while.body63, label %while.end64, !dbg !107

while.body63:                                     ; preds = %while.cond62
  %t69 = load i64, ptr %t61, align 8, !dbg !107, !tbaa !11
  %min_idx70 = load i64, ptr %min_idx, align 8, !dbg !107, !tbaa !11
  %eq71 = icmp eq i64 %t69, %min_idx70, !dbg !107
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !107
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !107
  br i1 %cond73, label %then74, label %else75, !dbg !107

while.end64:                                      ; preds = %while.cond62
  %new_taken87 = load i64, ptr %new_taken, align 8, !dbg !108, !tbaa !11
  store i64 %new_taken87, ptr %taken, align 8, !dbg !108, !tbaa !11
  %emitted88 = load i64, ptr %emitted, align 8, !dbg !109, !tbaa !11
  %add89 = add i64 %emitted88, 1, !dbg !109
  store i64 %add89, ptr %emitted, align 8, !dbg !109, !tbaa !11
  br label %while.cond7, !dbg !109

then74:                                           ; preds = %while.body63
  %new_taken77 = load i64, ptr %new_taken, align 8, !dbg !107, !tbaa !11
  %call78 = call i64 @List.push(i64 %new_taken77, i64 1), !dbg !107
  br label %merge76, !dbg !107

else75:                                           ; preds = %while.body63
  %new_taken79 = load i64, ptr %new_taken, align 8, !dbg !107, !tbaa !11
  %taken80 = load i64, ptr %taken, align 8, !dbg !107, !tbaa !11
  %t81 = load i64, ptr %t61, align 8, !dbg !107, !tbaa !11
  %idx82 = call i64 @List.__index(i64 %taken80, i64 %t81), !dbg !107
  %call83 = call i64 @List.push(i64 %new_taken79, i64 %idx82), !dbg !107
  br label %merge76, !dbg !107

merge76:                                          ; preds = %else75, %then74
  %ifval84 = phi i64 [ %call78, %then74 ], [ %call83, %else75 ], !dbg !107
  %t85 = load i64, ptr %t61, align 8, !dbg !110, !tbaa !11
  %add86 = add i64 %t85, 1, !dbg !110
  store i64 %add86, ptr %t61, align 8, !dbg !110, !tbaa !11
  br label %while.cond62, !dbg !110
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define i64 @classify_external_uses(i64 %0, i64 %1) !dbg !111 {
entry:
  %uses = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %uses, align 8, !dbg !92
  %pkg_names = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %pkg_names, align 8, !dbg !92
  %ext = alloca i64, align 8, !dbg !117
  %call = call i64 @List.new(), !dbg !117
  store i64 %call, ptr %ext, align 8, !dbg !117, !tbaa !11
    #dbg_declare(ptr %ext, !113, !DIExpression(), !118)
  %i = alloca i64, align 8, !dbg !119
  store i64 0, ptr %i, align 8, !dbg !119, !tbaa !11
    #dbg_declare(ptr %i, !114, !DIExpression(), !120)
  br label %while.cond, !dbg !121

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !121, !tbaa !11
  %uses2 = load i64, ptr %uses, align 8, !dbg !121, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %uses2), !dbg !121
  %lt = icmp slt i64 %i1, %tlen, !dbg !121
  %lt.i64 = zext i1 %lt to i64, !dbg !121
  %cond = trunc i64 %lt.i64 to i1, !dbg !121
  br i1 %cond, label %while.body, label %while.end, !dbg !121

while.body:                                       ; preds = %while.cond
  %uses3 = load i64, ptr %uses, align 8, !dbg !122, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !122, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %uses3, i64 %i4), !dbg !122
  %u = alloca i64, align 8, !dbg !122
  store i64 %tget, ptr %u, align 8, !dbg !122
    #dbg_declare(ptr %u, !115, !DIExpression(), !123)
  %pkg_names5 = load i64, ptr %pkg_names, align 8, !dbg !124, !tbaa !11
  %call6 = call i64 @bd_match_use_to_pkg(i64 %tget, i64 %pkg_names5), !dbg !124
  %matched = alloca i64, align 8, !dbg !124
  store i64 %call6, ptr %matched, align 8, !dbg !124
    #dbg_declare(ptr %matched, !116, !DIExpression(), !125)
  %streq = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !124
  %cond7 = trunc i64 %streq to i1, !dbg !124
  br i1 %cond7, label %then, label %else, !dbg !124

while.end:                                        ; preds = %while.cond
  %ext18 = load i64, ptr %ext, align 8, !dbg !126, !tbaa !11
  %ref19 = load ptr, ptr %ext, align 8, !dbg !126, !tbaa !127
  %call20 = call i64 @bd_sort_strings(ptr %ref19), !dbg !126
  ret i64 %call20, !dbg !126

then:                                             ; preds = %while.body
  %ext8 = load i64, ptr %ext, align 8, !dbg !124, !tbaa !11
  %ref = load ptr, ptr %ext, align 8, !dbg !124, !tbaa !127
  %call9 = call i64 @bd_list_has(ptr %ref, i64 %tget), !dbg !124
  %not.cmp = icmp eq i64 %call9, 0, !dbg !124
  %not = zext i1 %not.cmp to i64, !dbg !124
  %cond10 = trunc i64 %not to i1, !dbg !124
  br i1 %cond10, label %then11, label %else12, !dbg !124

else:                                             ; preds = %while.body
  br label %merge, !dbg !124

merge:                                            ; preds = %else, %merge13
  %ifval16 = phi i64 [ %ifval, %merge13 ], [ 0, %else ], !dbg !124
  %i17 = load i64, ptr %i, align 8, !dbg !129, !tbaa !11
  %add = add i64 %i17, 1, !dbg !129
  store i64 %add, ptr %i, align 8, !dbg !129, !tbaa !11
  br label %while.cond, !dbg !129

then11:                                           ; preds = %then
  %ext14 = load i64, ptr %ext, align 8, !dbg !124, !tbaa !11
  %call15 = call i64 @List.push(i64 %ext14, i64 %tget), !dbg !124
  br label %merge13, !dbg !124

else12:                                           ; preds = %then
  br label %merge13, !dbg !124

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call15, %then11 ], [ 0, %else12 ], !dbg !124
  br label %merge, !dbg !124
}

define i64 @detect_external_uses(i64 %0, i64 %1) !dbg !130 {
entry:
  %all_srcs = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %all_srcs, align 8, !dbg !126
  %pkg_names = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %pkg_names, align 8, !dbg !126
  %collected = alloca i64, align 8, !dbg !139
  %call = call i64 @List.new(), !dbg !139
  store i64 %call, ptr %collected, align 8, !dbg !139, !tbaa !11
    #dbg_declare(ptr %collected, !132, !DIExpression(), !140)
  %i = alloca i64, align 8, !dbg !141
  store i64 0, ptr %i, align 8, !dbg !141, !tbaa !11
    #dbg_declare(ptr %i, !133, !DIExpression(), !142)
  br label %while.cond, !dbg !143

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !143, !tbaa !11
  %all_srcs2 = load i64, ptr %all_srcs, align 8, !dbg !143, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %all_srcs2), !dbg !143
  %lt = icmp slt i64 %i1, %tlen, !dbg !143
  %lt.i64 = zext i1 %lt to i64, !dbg !143
  %cond = trunc i64 %lt.i64 to i1, !dbg !143
  br i1 %cond, label %while.body, label %while.end, !dbg !143

while.body:                                       ; preds = %while.cond
  %all_srcs3 = load i64, ptr %all_srcs, align 8, !dbg !144, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !144, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %all_srcs3, i64 %i4), !dbg !144
  %path = alloca i64, align 8, !dbg !144
  store i64 %tget, ptr %path, align 8, !dbg !144
    #dbg_declare(ptr %path, !134, !DIExpression(), !145)
  %call5 = call i64 @scan_uses_in_file(i64 %tget), !dbg !146
  %us = alloca i64, align 8, !dbg !146
  store i64 %call5, ptr %us, align 8, !dbg !146
    #dbg_declare(ptr %us, !135, !DIExpression(), !147)
  %call6 = call i64 @use_scan_ok(i64 %call5), !dbg !146
  %cond7 = trunc i64 %call6 to i1, !dbg !146
  br i1 %cond7, label %then, label %else, !dbg !146

while.end:                                        ; preds = %while.cond
  %collected30 = load i64, ptr %collected, align 8, !dbg !148, !tbaa !11
  %ref31 = load ptr, ptr %collected, align 8, !dbg !148, !tbaa !127
  %pkg_names32 = load i64, ptr %pkg_names, align 8, !dbg !148, !tbaa !11
  %call33 = call i64 @classify_external_uses(ptr %ref31, i64 %pkg_names32), !dbg !148
  ret i64 %call33, !dbg !148

then:                                             ; preds = %while.body
  %call8 = call i64 @use_scan_count(i64 %call5), !dbg !149
  %uc = alloca i64, align 8, !dbg !149
  store i64 %call8, ptr %uc, align 8, !dbg !149
    #dbg_declare(ptr %uc, !136, !DIExpression(), !150)
  %k = alloca i64, align 8, !dbg !151
  store i64 0, ptr %k, align 8, !dbg !151, !tbaa !11
    #dbg_declare(ptr %k, !137, !DIExpression(), !152)
  br label %while.cond9, !dbg !153

else:                                             ; preds = %while.body
  br label %merge, !dbg !154

merge:                                            ; preds = %else, %while.end11
  %ifval27 = phi i64 [ 0, %while.end11 ], [ 0, %else ], !dbg !154
  %i28 = load i64, ptr %i, align 8, !dbg !155, !tbaa !11
  %add29 = add i64 %i28, 1, !dbg !155
  store i64 %add29, ptr %i, align 8, !dbg !155, !tbaa !11
  br label %while.cond, !dbg !155

while.cond9:                                      ; preds = %merge23, %then
  %k12 = load i64, ptr %k, align 8, !dbg !153, !tbaa !11
  %lt13 = icmp slt i64 %k12, %call8, !dbg !153
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !153
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !153
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !153

while.body10:                                     ; preds = %while.cond9
  %k16 = load i64, ptr %k, align 8, !dbg !156, !tbaa !11
  %call17 = call i64 @use_scan_at(i64 %call5, i64 %k16), !dbg !156
  %u = alloca i64, align 8, !dbg !156
  store i64 %call17, ptr %u, align 8, !dbg !156
    #dbg_declare(ptr %u, !138, !DIExpression(), !157)
  %collected18 = load i64, ptr %collected, align 8, !dbg !156, !tbaa !11
  %ref = load ptr, ptr %collected, align 8, !dbg !156, !tbaa !127
  %call19 = call i64 @bd_list_has(ptr %ref, i64 %call17), !dbg !156
  %not.cmp = icmp eq i64 %call19, 0, !dbg !156
  %not = zext i1 %not.cmp to i64, !dbg !156
  %cond20 = trunc i64 %not to i1, !dbg !156
  br i1 %cond20, label %then21, label %else22, !dbg !156

while.end11:                                      ; preds = %while.cond9
  br label %merge, !dbg !154

then21:                                           ; preds = %while.body10
  %collected24 = load i64, ptr %collected, align 8, !dbg !156, !tbaa !11
  %call25 = call i64 @List.push(i64 %collected24, i64 %call17), !dbg !156
  br label %merge23, !dbg !156

else22:                                           ; preds = %while.body10
  br label %merge23, !dbg !156

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %call25, %then21 ], [ 0, %else22 ], !dbg !156
  %k26 = load i64, ptr %k, align 8, !dbg !154, !tbaa !11
  %add = add i64 %k26, 1, !dbg !154
  store i64 %add, ptr %k, align 8, !dbg !154, !tbaa !11
  br label %while.cond9, !dbg !154
}

define i64 @compute_transitive_deps(i64 %0, i64 %1) !dbg !158 {
entry:
  %plan = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %plan, align 8, !dbg !148
  %unit_i = alloca i64, align 8, !dbg !148
  store i64 %1, ptr %unit_i, align 8, !dbg !148
  %out = alloca i64, align 8, !dbg !174
  %call = call i64 @List.new(), !dbg !174
  store i64 %call, ptr %out, align 8, !dbg !174, !tbaa !11
    #dbg_declare(ptr %out, !160, !DIExpression(), !175)
  %plan1 = load i64, ptr %plan, align 8, !dbg !176, !tbaa !11
  %call2 = call i64 @build_plan_unit_count(i64 %plan1), !dbg !176
  %n = alloca i64, align 8, !dbg !176
  store i64 %call2, ptr %n, align 8, !dbg !176
    #dbg_declare(ptr %n, !161, !DIExpression(), !177)
  %unit_i3 = load i64, ptr %unit_i, align 8, !dbg !176, !tbaa !11
  %lt = icmp slt i64 %unit_i3, 0, !dbg !176
  %lt.i64 = zext i1 %lt to i64, !dbg !176
  %cond = trunc i64 %lt.i64 to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %out4 = load i64, ptr %out, align 8, !dbg !178, !tbaa !11
  ret i64 %out4, !dbg !178

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else
  %unit_i5 = load i64, ptr %unit_i, align 8, !dbg !178, !tbaa !11
  %ge = icmp sge i64 %unit_i5, %call2, !dbg !178
  %ge.i64 = zext i1 %ge to i64, !dbg !178
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !178
  br i1 %cond6, label %then7, label %else8, !dbg !178

then7:                                            ; preds = %merge
  %out10 = load i64, ptr %out, align 8, !dbg !179, !tbaa !11
  ret i64 %out10, !dbg !179

else8:                                            ; preds = %merge
  br label %merge9, !dbg !179

merge9:                                           ; preds = %else8
  %frontier = alloca i64, align 8, !dbg !180
  %call11 = call i64 @List.new(), !dbg !180
  store i64 %call11, ptr %frontier, align 8, !dbg !180, !tbaa !11
    #dbg_declare(ptr %frontier, !162, !DIExpression(), !181)
  %plan12 = load i64, ptr %plan, align 8, !dbg !182, !tbaa !11
  %unit_i13 = load i64, ptr %unit_i, align 8, !dbg !182, !tbaa !11
  %call14 = call i64 @build_plan_unit_dep_count(i64 %plan12, i64 %unit_i13), !dbg !182
  %dc0 = alloca i64, align 8, !dbg !182
  store i64 %call14, ptr %dc0, align 8, !dbg !182
    #dbg_declare(ptr %dc0, !163, !DIExpression(), !183)
  %d0 = alloca i64, align 8, !dbg !184
  store i64 0, ptr %d0, align 8, !dbg !184, !tbaa !11
    #dbg_declare(ptr %d0, !164, !DIExpression(), !185)
  br label %while.cond, !dbg !186

while.cond:                                       ; preds = %while.body, %merge9
  %d015 = load i64, ptr %d0, align 8, !dbg !186, !tbaa !11
  %lt16 = icmp slt i64 %d015, %call14, !dbg !186
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !186
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !186
  br i1 %cond18, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %frontier19 = load i64, ptr %frontier, align 8, !dbg !186, !tbaa !11
  %plan20 = load i64, ptr %plan, align 8, !dbg !186, !tbaa !11
  %unit_i21 = load i64, ptr %unit_i, align 8, !dbg !186, !tbaa !11
  %d022 = load i64, ptr %d0, align 8, !dbg !186, !tbaa !11
  %call23 = call i64 @build_plan_unit_dep_at(i64 %plan20, i64 %unit_i21, i64 %d022), !dbg !186
  %call24 = call i64 @List.push(i64 %frontier19, i64 %call23), !dbg !186
  %d025 = load i64, ptr %d0, align 8, !dbg !187, !tbaa !11
  %add = add i64 %d025, 1, !dbg !187
  store i64 %add, ptr %d0, align 8, !dbg !187, !tbaa !11
  br label %while.cond, !dbg !187

while.end:                                        ; preds = %while.cond
  br label %while.cond26, !dbg !188

while.cond26:                                     ; preds = %while.end35, %while.end
  %frontier29 = load i64, ptr %frontier, align 8, !dbg !188, !tbaa !11
  %call30 = call i64 @List.len(i64 %frontier29), !dbg !188
  %gt = icmp sgt i64 %call30, 0, !dbg !188
  %gt.i64 = zext i1 %gt to i64, !dbg !188
  %cond31 = trunc i64 %gt.i64 to i1, !dbg !188
  br i1 %cond31, label %while.body27, label %while.end28, !dbg !188

while.body27:                                     ; preds = %while.cond26
  %next = alloca i64, align 8, !dbg !189
  %call32 = call i64 @List.new(), !dbg !189
  store i64 %call32, ptr %next, align 8, !dbg !189, !tbaa !11
    #dbg_declare(ptr %next, !165, !DIExpression(), !190)
  %fi = alloca i64, align 8, !dbg !191
  store i64 0, ptr %fi, align 8, !dbg !191, !tbaa !11
    #dbg_declare(ptr %fi, !166, !DIExpression(), !192)
  br label %while.cond33, !dbg !193

while.end28:                                      ; preds = %while.cond26
  %out108 = load i64, ptr %out, align 8, !dbg !194, !tbaa !11
  ret i64 %out108, !dbg !194

while.cond33:                                     ; preds = %merge50, %while.body27
  %fi36 = load i64, ptr %fi, align 8, !dbg !193, !tbaa !11
  %frontier37 = load i64, ptr %frontier, align 8, !dbg !193, !tbaa !11
  %call38 = call i64 @List.len(i64 %frontier37), !dbg !193
  %lt39 = icmp slt i64 %fi36, %call38, !dbg !193
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !193
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !193
  br i1 %cond41, label %while.body34, label %while.end35, !dbg !193

while.body34:                                     ; preds = %while.cond33
  %frontier42 = load i64, ptr %frontier, align 8, !dbg !195, !tbaa !11
  %fi43 = load i64, ptr %fi, align 8, !dbg !195, !tbaa !11
  %idx = call i64 @List.__index(i64 %frontier42, i64 %fi43), !dbg !195
  %name = alloca i64, align 8, !dbg !195
  store i64 %idx, ptr %name, align 8, !dbg !195
    #dbg_declare(ptr %name, !167, !DIExpression(), !196)
  %plan44 = load i64, ptr %plan, align 8, !dbg !197, !tbaa !11
  %unit_i45 = load i64, ptr %unit_i, align 8, !dbg !197, !tbaa !11
  %call46 = call i64 @build_plan_unit_name(i64 %plan44, i64 %unit_i45), !dbg !197
  %self_name = alloca i64, align 8, !dbg !197
  store i64 %call46, ptr %self_name, align 8, !dbg !197
    #dbg_declare(ptr %self_name, !168, !DIExpression(), !198)
  %streq = call i64 @str_eq(i64 %idx, i64 %call46), !dbg !197
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !197
  %strne = zext i1 %strne.cmp to i64, !dbg !197
  %cond47 = trunc i64 %strne to i1, !dbg !197
  br i1 %cond47, label %then48, label %else49, !dbg !197

while.end35:                                      ; preds = %while.cond33
  %next107 = load i64, ptr %next, align 8, !dbg !199, !tbaa !11
  store i64 %next107, ptr %frontier, align 8, !dbg !199, !tbaa !11
  br label %while.cond26, !dbg !199

then48:                                           ; preds = %while.body34
  %out51 = load i64, ptr %out, align 8, !dbg !197, !tbaa !11
  %ref = load ptr, ptr %out, align 8, !dbg !197, !tbaa !127
  %call52 = call i64 @bd_list_has(ptr %ref, i64 %idx), !dbg !197
  %not.cmp = icmp eq i64 %call52, 0, !dbg !197
  %not = zext i1 %not.cmp to i64, !dbg !197
  %cond53 = trunc i64 %not to i1, !dbg !197
  br i1 %cond53, label %then54, label %else55, !dbg !197

else49:                                           ; preds = %while.body34
  br label %merge50, !dbg !200

merge50:                                          ; preds = %else49, %merge56
  %ifval104 = phi i64 [ %ifval103, %merge56 ], [ 0, %else49 ], !dbg !200
  %fi105 = load i64, ptr %fi, align 8, !dbg !201, !tbaa !11
  %add106 = add i64 %fi105, 1, !dbg !201
  store i64 %add106, ptr %fi, align 8, !dbg !201, !tbaa !11
  br label %while.cond33, !dbg !201

then54:                                           ; preds = %then48
  %found_idx = alloca i64, align 8, !dbg !202
  store i64 -1, ptr %found_idx, align 8, !dbg !202, !tbaa !11
    #dbg_declare(ptr %found_idx, !169, !DIExpression(), !203)
  %u = alloca i64, align 8, !dbg !204
  store i64 0, ptr %u, align 8, !dbg !204, !tbaa !11
    #dbg_declare(ptr %u, !170, !DIExpression(), !205)
  br label %while.cond57, !dbg !206

else55:                                           ; preds = %then48
  br label %merge56, !dbg !200

merge56:                                          ; preds = %else55, %merge81
  %ifval103 = phi i64 [ %ifval102, %merge81 ], [ 0, %else55 ], !dbg !200
  br label %merge50, !dbg !200

while.cond57:                                     ; preds = %merge71, %then54
  %u60 = load i64, ptr %u, align 8, !dbg !206, !tbaa !11
  %lt61 = icmp slt i64 %u60, %call2, !dbg !206
  %lt.i6462 = zext i1 %lt61 to i64, !dbg !206
  %cond63 = trunc i64 %lt.i6462 to i1, !dbg !206
  br i1 %cond63, label %while.body58, label %while.end59, !dbg !206

while.body58:                                     ; preds = %while.cond57
  %plan64 = load i64, ptr %plan, align 8, !dbg !206, !tbaa !11
  %u65 = load i64, ptr %u, align 8, !dbg !206, !tbaa !11
  %call66 = call i64 @build_plan_unit_name(i64 %plan64, i64 %u65), !dbg !206
  %streq67 = call i64 @str_eq(i64 %call66, i64 %idx), !dbg !206
  %cond68 = trunc i64 %streq67 to i1, !dbg !206
  br i1 %cond68, label %then69, label %else70, !dbg !206

while.end59:                                      ; preds = %while.cond57
  %found_idx75 = load i64, ptr %found_idx, align 8, !dbg !207, !tbaa !11
  %ge76 = icmp sge i64 %found_idx75, 0, !dbg !207
  %ge.i6477 = zext i1 %ge76 to i64, !dbg !207
  %cond78 = trunc i64 %ge.i6477 to i1, !dbg !207
  br i1 %cond78, label %then79, label %else80, !dbg !207

then69:                                           ; preds = %while.body58
  %u72 = load i64, ptr %u, align 8, !dbg !208, !tbaa !11
  store i64 %u72, ptr %found_idx, align 8, !dbg !208, !tbaa !11
  br label %merge71, !dbg !208

else70:                                           ; preds = %while.body58
  br label %merge71, !dbg !208

merge71:                                          ; preds = %else70, %then69
  %ifval = phi i64 [ %u72, %then69 ], [ 0, %else70 ], !dbg !208
  %u73 = load i64, ptr %u, align 8, !dbg !207, !tbaa !11
  %add74 = add i64 %u73, 1, !dbg !207
  store i64 %add74, ptr %u, align 8, !dbg !207, !tbaa !11
  br label %while.cond57, !dbg !207

then79:                                           ; preds = %while.end59
  %out82 = load i64, ptr %out, align 8, !dbg !207, !tbaa !11
  %call83 = call i64 @List.push(i64 %out82, i64 %idx), !dbg !207
  %plan84 = load i64, ptr %plan, align 8, !dbg !209, !tbaa !11
  %found_idx85 = load i64, ptr %found_idx, align 8, !dbg !209, !tbaa !11
  %call86 = call i64 @build_plan_unit_dep_count(i64 %plan84, i64 %found_idx85), !dbg !209
  %dc = alloca i64, align 8, !dbg !209
  store i64 %call86, ptr %dc, align 8, !dbg !209
    #dbg_declare(ptr %dc, !171, !DIExpression(), !210)
  %d = alloca i64, align 8, !dbg !211
  store i64 0, ptr %d, align 8, !dbg !211, !tbaa !11
    #dbg_declare(ptr %d, !172, !DIExpression(), !212)
  br label %while.cond87, !dbg !213

else80:                                           ; preds = %while.end59
  br label %merge81, !dbg !200

merge81:                                          ; preds = %else80, %while.end89
  %ifval102 = phi i64 [ 0, %while.end89 ], [ 0, %else80 ], !dbg !200
  br label %merge56, !dbg !200

while.cond87:                                     ; preds = %while.body88, %then79
  %d90 = load i64, ptr %d, align 8, !dbg !213, !tbaa !11
  %lt91 = icmp slt i64 %d90, %call86, !dbg !213
  %lt.i6492 = zext i1 %lt91 to i64, !dbg !213
  %cond93 = trunc i64 %lt.i6492 to i1, !dbg !213
  br i1 %cond93, label %while.body88, label %while.end89, !dbg !213

while.body88:                                     ; preds = %while.cond87
  %plan94 = load i64, ptr %plan, align 8, !dbg !214, !tbaa !11
  %found_idx95 = load i64, ptr %found_idx, align 8, !dbg !214, !tbaa !11
  %d96 = load i64, ptr %d, align 8, !dbg !214, !tbaa !11
  %call97 = call i64 @build_plan_unit_dep_at(i64 %plan94, i64 %found_idx95, i64 %d96), !dbg !214
  %child = alloca i64, align 8, !dbg !214
  store i64 %call97, ptr %child, align 8, !dbg !214
    #dbg_declare(ptr %child, !173, !DIExpression(), !215)
  %next98 = load i64, ptr %next, align 8, !dbg !214, !tbaa !11
  %call99 = call i64 @List.push(i64 %next98, i64 %call97), !dbg !214
  %d100 = load i64, ptr %d, align 8, !dbg !200, !tbaa !11
  %add101 = add i64 %d100, 1, !dbg !200
  store i64 %add101, ptr %d, align 8, !dbg !200, !tbaa !11
  br label %while.cond87, !dbg !200

while.end89:                                      ; preds = %while.cond87
  br label %merge81, !dbg !200
}

declare i64 @build_plan_unit_count(i64)

declare i64 @build_plan_unit_dep_count(i64, i64)

declare i64 @build_plan_unit_dep_at(i64, i64, i64)

declare i64 @List.len(i64)

declare i64 @build_plan_unit_name(i64, i64)

define internal i64 @bd_find_unit_idx(i64 %0, i64 %1) !dbg !216 {
entry:
  %plan = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %plan, align 8, !dbg !194
  %name = alloca i64, align 8, !dbg !194
  store i64 %1, ptr %name, align 8, !dbg !194
  %plan1 = load i64, ptr %plan, align 8, !dbg !220, !tbaa !11
  %call = call i64 @build_plan_unit_count(i64 %plan1), !dbg !220
  %n = alloca i64, align 8, !dbg !220
  store i64 %call, ptr %n, align 8, !dbg !220
    #dbg_declare(ptr %n, !218, !DIExpression(), !221)
  %i = alloca i64, align 8, !dbg !222
  store i64 0, ptr %i, align 8, !dbg !222, !tbaa !11
    #dbg_declare(ptr %i, !219, !DIExpression(), !223)
  br label %while.cond, !dbg !224

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !224, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !224
  %lt.i64 = zext i1 %lt to i64, !dbg !224
  %cond = trunc i64 %lt.i64 to i1, !dbg !224
  br i1 %cond, label %while.body, label %while.end, !dbg !224

while.body:                                       ; preds = %while.cond
  %plan3 = load i64, ptr %plan, align 8, !dbg !224, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !224, !tbaa !11
  %call5 = call i64 @build_plan_unit_name(i64 %plan3, i64 %i4), !dbg !224
  %name6 = load i64, ptr %name, align 8, !dbg !224, !tbaa !11
  %streq = call i64 @str_eq(i64 %call5, i64 %name6), !dbg !224
  %cond7 = trunc i64 %streq to i1, !dbg !224
  br i1 %cond7, label %then, label %else, !dbg !224

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !225

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !226, !tbaa !11
  ret i64 %i8, !dbg !226

else:                                             ; preds = %while.body
  br label %merge, !dbg !226

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !227, !tbaa !11
  %add = add i64 %i9, 1, !dbg !227
  store i64 %add, ptr %i, align 8, !dbg !227, !tbaa !11
  br label %while.cond, !dbg !227
}

define i64 @bd_build_unit_argv(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !228 {
entry:
  %plan = alloca i64, align 8, !dbg !225
  store i64 %0, ptr %plan, align 8, !dbg !225
  %unit_i = alloca i64, align 8, !dbg !225
  store i64 %1, ptr %unit_i, align 8, !dbg !225
  %velac_path = alloca i64, align 8, !dbg !225
  store i64 %2, ptr %velac_path, align 8, !dbg !225
  %cache_dir = alloca i64, align 8, !dbg !225
  store i64 %3, ptr %cache_dir, align 8, !dbg !225
  %argv = alloca i64, align 8, !dbg !240
  %call = call i64 @List.new(), !dbg !240
  store i64 %call, ptr %argv, align 8, !dbg !240, !tbaa !11
    #dbg_declare(ptr %argv, !230, !DIExpression(), !241)
  %argv1 = load i64, ptr %argv, align 8, !dbg !240, !tbaa !11
  %velac_path2 = load i64, ptr %velac_path, align 8, !dbg !240, !tbaa !11
  %call3 = call i64 @List.push(i64 %argv1, i64 %velac_path2), !dbg !240
  %plan4 = load i64, ptr %plan, align 8, !dbg !242, !tbaa !11
  %unit_i5 = load i64, ptr %unit_i, align 8, !dbg !242, !tbaa !11
  %call6 = call i64 @build_plan_unit_source_count(i64 %plan4, i64 %unit_i5), !dbg !242
  %sc = alloca i64, align 8, !dbg !242
  store i64 %call6, ptr %sc, align 8, !dbg !242
    #dbg_declare(ptr %sc, !231, !DIExpression(), !243)
  %s = alloca i64, align 8, !dbg !244
  store i64 0, ptr %s, align 8, !dbg !244, !tbaa !11
    #dbg_declare(ptr %s, !232, !DIExpression(), !245)
  br label %while.cond, !dbg !246

while.cond:                                       ; preds = %while.body, %entry
  %s7 = load i64, ptr %s, align 8, !dbg !246, !tbaa !11
  %lt = icmp slt i64 %s7, %call6, !dbg !246
  %lt.i64 = zext i1 %lt to i64, !dbg !246
  %cond = trunc i64 %lt.i64 to i1, !dbg !246
  br i1 %cond, label %while.body, label %while.end, !dbg !246

while.body:                                       ; preds = %while.cond
  %argv8 = load i64, ptr %argv, align 8, !dbg !246, !tbaa !11
  %plan9 = load i64, ptr %plan, align 8, !dbg !246, !tbaa !11
  %unit_i10 = load i64, ptr %unit_i, align 8, !dbg !246, !tbaa !11
  %s11 = load i64, ptr %s, align 8, !dbg !246, !tbaa !11
  %call12 = call i64 @build_plan_unit_source_at(i64 %plan9, i64 %unit_i10, i64 %s11), !dbg !246
  %call13 = call i64 @List.push(i64 %argv8, i64 %call12), !dbg !246
  %s14 = load i64, ptr %s, align 8, !dbg !247, !tbaa !11
  %add = add i64 %s14, 1, !dbg !247
  store i64 %add, ptr %s, align 8, !dbg !247, !tbaa !11
  br label %while.cond, !dbg !247

while.end:                                        ; preds = %while.cond
  %plan15 = load i64, ptr %plan, align 8, !dbg !248, !tbaa !11
  %call16 = call i64 @build_plan_out_dir(i64 %plan15), !dbg !248
  %out_dir = alloca i64, align 8, !dbg !248
  store i64 %call16, ptr %out_dir, align 8, !dbg !248
    #dbg_declare(ptr %out_dir, !233, !DIExpression(), !249)
  %argv17 = load i64, ptr %argv, align 8, !dbg !248, !tbaa !11
  %call18 = call i64 @List.push(i64 %argv17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !248
  %argv19 = load i64, ptr %argv, align 8, !dbg !248, !tbaa !11
  %call20 = call i64 @List.push(i64 %argv19, i64 %call16), !dbg !248
  %argv21 = load i64, ptr %argv, align 8, !dbg !248, !tbaa !11
  %call22 = call i64 @List.push(i64 %argv21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !248
  %argv23 = load i64, ptr %argv, align 8, !dbg !248, !tbaa !11
  %call24 = call i64 @List.push(i64 %argv23, i64 %call16), !dbg !248
  %cache_dir25 = load i64, ptr %cache_dir, align 8, !dbg !248, !tbaa !11
  %streq = call i64 @str_eq(i64 %cache_dir25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !248
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !248
  %strne = zext i1 %strne.cmp to i64, !dbg !248
  %cond26 = trunc i64 %strne to i1, !dbg !248
  br i1 %cond26, label %then, label %else, !dbg !248

then:                                             ; preds = %while.end
  %argv27 = load i64, ptr %argv, align 8, !dbg !248, !tbaa !11
  %call28 = call i64 @List.push(i64 %argv27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !248
  %argv29 = load i64, ptr %argv, align 8, !dbg !248, !tbaa !11
  %cache_dir30 = load i64, ptr %cache_dir, align 8, !dbg !248, !tbaa !11
  %call31 = call i64 @List.push(i64 %argv29, i64 %cache_dir30), !dbg !248
  br label %merge, !dbg !248

else:                                             ; preds = %while.end
  br label %merge, !dbg !248

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call31, %then ], [ 0, %else ], !dbg !248
  %plan32 = load i64, ptr %plan, align 8, !dbg !250, !tbaa !11
  %unit_i33 = load i64, ptr %unit_i, align 8, !dbg !250, !tbaa !11
  %call34 = call i64 @compute_transitive_deps(i64 %plan32, i64 %unit_i33), !dbg !250
  %tdeps = alloca i64, align 8, !dbg !250
  store i64 %call34, ptr %tdeps, align 8, !dbg !250
    #dbg_declare(ptr %tdeps, !234, !DIExpression(), !251)
  %d = alloca i64, align 8, !dbg !252
  store i64 0, ptr %d, align 8, !dbg !252, !tbaa !11
    #dbg_declare(ptr %d, !235, !DIExpression(), !253)
  br label %while.cond35, !dbg !254

while.cond35:                                     ; preds = %merge49, %merge
  %d38 = load i64, ptr %d, align 8, !dbg !254, !tbaa !11
  %call39 = call i64 @List.len(i64 %call34), !dbg !254
  %lt40 = icmp slt i64 %d38, %call39, !dbg !254
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !254
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !254
  br i1 %cond42, label %while.body36, label %while.end37, !dbg !254

while.body36:                                     ; preds = %while.cond35
  %d43 = load i64, ptr %d, align 8, !dbg !255, !tbaa !11
  %idx = call i64 @List.__index(i64 %call34, i64 %d43), !dbg !255
  %dep_name = alloca i64, align 8, !dbg !255
  store i64 %idx, ptr %dep_name, align 8, !dbg !255
    #dbg_declare(ptr %dep_name, !236, !DIExpression(), !256)
  %plan44 = load i64, ptr %plan, align 8, !dbg !257, !tbaa !11
  %call45 = call i64 @bd_find_unit_idx(i64 %plan44, i64 %idx), !dbg !257
  %up_idx = alloca i64, align 8, !dbg !257
  store i64 %call45, ptr %up_idx, align 8, !dbg !257
    #dbg_declare(ptr %up_idx, !237, !DIExpression(), !258)
  %ge = icmp sge i64 %call45, 0, !dbg !257
  %ge.i64 = zext i1 %ge to i64, !dbg !257
  %cond46 = trunc i64 %ge.i64 to i1, !dbg !257
  br i1 %cond46, label %then47, label %else48, !dbg !257

while.end37:                                      ; preds = %while.cond35
  %argv71 = load i64, ptr %argv, align 8, !dbg !259, !tbaa !11
  ret i64 %argv71, !dbg !259

then47:                                           ; preds = %while.body36
  %plan50 = load i64, ptr %plan, align 8, !dbg !260, !tbaa !11
  %call51 = call i64 @build_plan_unit_source_count(i64 %plan50, i64 %call45), !dbg !260
  %up_sc = alloca i64, align 8, !dbg !260
  store i64 %call51, ptr %up_sc, align 8, !dbg !260
    #dbg_declare(ptr %up_sc, !238, !DIExpression(), !261)
  %k = alloca i64, align 8, !dbg !262
  store i64 0, ptr %k, align 8, !dbg !262, !tbaa !11
    #dbg_declare(ptr %k, !239, !DIExpression(), !263)
  br label %while.cond52, !dbg !264

else48:                                           ; preds = %while.body36
  br label %merge49, !dbg !265

merge49:                                          ; preds = %else48, %while.end54
  %ifval68 = phi i64 [ 0, %while.end54 ], [ 0, %else48 ], !dbg !265
  %d69 = load i64, ptr %d, align 8, !dbg !266, !tbaa !11
  %add70 = add i64 %d69, 1, !dbg !266
  store i64 %add70, ptr %d, align 8, !dbg !266, !tbaa !11
  br label %while.cond35, !dbg !266

while.cond52:                                     ; preds = %while.body53, %then47
  %k55 = load i64, ptr %k, align 8, !dbg !264, !tbaa !11
  %lt56 = icmp slt i64 %k55, %call51, !dbg !264
  %lt.i6457 = zext i1 %lt56 to i64, !dbg !264
  %cond58 = trunc i64 %lt.i6457 to i1, !dbg !264
  br i1 %cond58, label %while.body53, label %while.end54, !dbg !264

while.body53:                                     ; preds = %while.cond52
  %argv59 = load i64, ptr %argv, align 8, !dbg !264, !tbaa !11
  %call60 = call i64 @List.push(i64 %argv59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !264
  %argv61 = load i64, ptr %argv, align 8, !dbg !264, !tbaa !11
  %plan62 = load i64, ptr %plan, align 8, !dbg !264, !tbaa !11
  %k63 = load i64, ptr %k, align 8, !dbg !264, !tbaa !11
  %call64 = call i64 @build_plan_unit_out_meta_at(i64 %plan62, i64 %call45, i64 %k63), !dbg !264
  %call65 = call i64 @List.push(i64 %argv61, i64 %call64), !dbg !264
  %k66 = load i64, ptr %k, align 8, !dbg !265, !tbaa !11
  %add67 = add i64 %k66, 1, !dbg !265
  store i64 %add67, ptr %k, align 8, !dbg !265, !tbaa !11
  br label %while.cond52, !dbg !265

while.end54:                                      ; preds = %while.cond52
  br label %merge49, !dbg !265
}

declare i64 @build_plan_unit_source_count(i64, i64)

declare i64 @build_plan_unit_source_at(i64, i64, i64)

declare i64 @build_plan_out_dir(i64)

declare i64 @build_plan_unit_out_meta_at(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_detect.vl", directory: ".")
!2 = distinct !DISubprogram(name: "bd_match_use_to_pkg", linkageName: "bd_match_use_to_pkg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "best", scope: !2, file: !1, line: 41, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 42, type: !7)
!9 = !DILocalVariable(name: "pkg", scope: !2, file: !1, line: 44, type: !7)
!10 = !DILocation(line: 41, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 41, scope: !2)
!16 = !DILocation(line: 42, column: 5, scope: !2)
!17 = !DILocation(line: 42, scope: !2)
!18 = !DILocation(line: 43, column: 5, scope: !2)
!19 = !DILocation(line: 44, column: 9, scope: !2)
!20 = !DILocation(line: 44, scope: !2)
!21 = !DILocation(line: 58, column: 5, scope: !2)
!22 = !DILocation(line: 46, column: 46, scope: !2)
!23 = !DILocation(line: 51, column: 58, scope: !2)
!24 = !DILocation(line: 56, column: 11, scope: !2)
!25 = distinct !DISubprogram(name: "bd_list_has", linkageName: "bd_list_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27}
!27 = !DILocalVariable(name: "i", scope: !25, file: !1, line: 62, type: !7)
!28 = !DILocation(line: 62, column: 5, scope: !25)
!29 = !DILocation(line: 62, scope: !25)
!30 = !DILocation(line: 63, column: 5, scope: !25)
!31 = !DILocation(line: 67, column: 5, scope: !25)
!32 = !DILocation(line: 64, column: 25, scope: !25)
!33 = !DILocation(line: 65, column: 11, scope: !25)
!34 = distinct !DISubprogram(name: "bd_str_lt", linkageName: "bd_str_lt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37, !38, !39, !40, !41}
!36 = !DILocalVariable(name: "i", scope: !34, file: !1, line: 71, type: !7)
!37 = !DILocalVariable(name: "la", scope: !34, file: !1, line: 72, type: !7)
!38 = !DILocalVariable(name: "lb", scope: !34, file: !1, line: 73, type: !7)
!39 = !DILocalVariable(name: "lim", scope: !34, file: !1, line: 74, type: !7)
!40 = !DILocalVariable(name: "ca", scope: !34, file: !1, line: 77, type: !7)
!41 = !DILocalVariable(name: "cb", scope: !34, file: !1, line: 78, type: !7)
!42 = !DILocation(line: 71, column: 5, scope: !34)
!43 = !DILocation(line: 71, scope: !34)
!44 = !DILocation(line: 72, column: 5, scope: !34)
!45 = !DILocation(line: 72, scope: !34)
!46 = !DILocation(line: 73, column: 5, scope: !34)
!47 = !DILocation(line: 73, scope: !34)
!48 = !DILocation(line: 74, column: 5, scope: !34)
!49 = !DILocation(line: 74, scope: !34)
!50 = !DILocation(line: 75, column: 23, scope: !34)
!51 = !DILocation(line: 76, column: 5, scope: !34)
!52 = !DILocation(line: 77, column: 9, scope: !34)
!53 = !DILocation(line: 77, scope: !34)
!54 = !DILocation(line: 78, column: 9, scope: !34)
!55 = !DILocation(line: 78, scope: !34)
!56 = !DILocation(line: 83, column: 5, scope: !34)
!57 = !DILocation(line: 79, column: 22, scope: !34)
!58 = !DILocation(line: 80, column: 22, scope: !34)
!59 = !DILocation(line: 81, column: 11, scope: !34)
!60 = distinct !DISubprogram(name: "bd_sort_strings", linkageName: "bd_sort_strings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73}
!62 = !DILocalVariable(name: "n", scope: !60, file: !1, line: 89, type: !7)
!63 = !DILocalVariable(name: "taken", scope: !60, file: !1, line: 90, type: !7)
!64 = !DILocalVariable(name: "i", scope: !60, file: !1, line: 91, type: !7)
!65 = !DILocalVariable(name: "out", scope: !60, file: !1, line: 96, type: !7)
!66 = !DILocalVariable(name: "emitted", scope: !60, file: !1, line: 97, type: !7)
!67 = !DILocalVariable(name: "min_idx", scope: !60, file: !1, line: 99, type: !7)
!68 = !DILocalVariable(name: "k", scope: !60, file: !1, line: 100, type: !7)
!69 = !DILocalVariable(name: "t", scope: !60, file: !1, line: 102, type: !7)
!70 = !DILocalVariable(name: "a", scope: !60, file: !1, line: 107, type: !7)
!71 = !DILocalVariable(name: "b", scope: !60, file: !1, line: 108, type: !7)
!72 = !DILocalVariable(name: "new_taken", scope: !60, file: !1, line: 116, type: !7)
!73 = !DILocalVariable(name: "t", scope: !60, file: !1, line: 117, type: !7)
!74 = !DILocation(line: 89, column: 5, scope: !60)
!75 = !DILocation(line: 89, scope: !60)
!76 = !DILocation(line: 90, column: 5, scope: !60)
!77 = !DILocation(line: 90, scope: !60)
!78 = !DILocation(line: 91, column: 5, scope: !60)
!79 = !DILocation(line: 91, scope: !60)
!80 = !DILocation(line: 92, column: 5, scope: !60)
!81 = !DILocation(line: 94, column: 11, scope: !60)
!82 = !DILocation(line: 96, column: 5, scope: !60)
!83 = !DILocation(line: 96, scope: !60)
!84 = !DILocation(line: 97, column: 5, scope: !60)
!85 = !DILocation(line: 97, scope: !60)
!86 = !DILocation(line: 98, column: 5, scope: !60)
!87 = !DILocation(line: 99, column: 9, scope: !60)
!88 = !DILocation(line: 99, scope: !60)
!89 = !DILocation(line: 100, column: 9, scope: !60)
!90 = !DILocation(line: 100, scope: !60)
!91 = !DILocation(line: 101, column: 9, scope: !60)
!92 = !DILocation(line: 125, column: 5, scope: !60)
!93 = !DILocation(line: 102, column: 13, scope: !60)
!94 = !DILocation(line: 102, scope: !60)
!95 = !DILocation(line: 112, column: 15, scope: !60)
!96 = !DILocation(line: 109, column: 50, scope: !60)
!97 = !DILocation(line: 105, column: 29, scope: !60)
!98 = !DILocation(line: 107, column: 21, scope: !60)
!99 = !DILocation(line: 107, scope: !60)
!100 = !DILocation(line: 108, column: 21, scope: !60)
!101 = !DILocation(line: 108, scope: !60)
!102 = !DILocation(line: 114, column: 26, scope: !60)
!103 = !DILocation(line: 116, column: 9, scope: !60)
!104 = !DILocation(line: 116, scope: !60)
!105 = !DILocation(line: 117, column: 9, scope: !60)
!106 = !DILocation(line: 117, scope: !60)
!107 = !DILocation(line: 118, column: 9, scope: !60)
!108 = !DILocation(line: 122, column: 15, scope: !60)
!109 = !DILocation(line: 123, column: 17, scope: !60)
!110 = !DILocation(line: 120, column: 15, scope: !60)
!111 = distinct !DISubprogram(name: "classify_external_uses", linkageName: "classify_external_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114, !115, !116}
!113 = !DILocalVariable(name: "ext", scope: !111, file: !1, line: 137, type: !7)
!114 = !DILocalVariable(name: "i", scope: !111, file: !1, line: 138, type: !7)
!115 = !DILocalVariable(name: "u", scope: !111, file: !1, line: 140, type: !7)
!116 = !DILocalVariable(name: "matched", scope: !111, file: !1, line: 141, type: !7)
!117 = !DILocation(line: 137, column: 5, scope: !111)
!118 = !DILocation(line: 137, scope: !111)
!119 = !DILocation(line: 138, column: 5, scope: !111)
!120 = !DILocation(line: 138, scope: !111)
!121 = !DILocation(line: 139, column: 5, scope: !111)
!122 = !DILocation(line: 140, column: 9, scope: !111)
!123 = !DILocation(line: 140, scope: !111)
!124 = !DILocation(line: 141, column: 9, scope: !111)
!125 = !DILocation(line: 141, scope: !111)
!126 = !DILocation(line: 147, column: 5, scope: !111)
!127 = !{!128, !128, i64 0}
!128 = !{!"vela_ptr", !13, i64 0}
!129 = !DILocation(line: 145, column: 11, scope: !111)
!130 = distinct !DISubprogram(name: "detect_external_uses", linkageName: "detect_external_uses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135, !136, !137, !138}
!132 = !DILocalVariable(name: "collected", scope: !130, file: !1, line: 156, type: !7)
!133 = !DILocalVariable(name: "i", scope: !130, file: !1, line: 157, type: !7)
!134 = !DILocalVariable(name: "path", scope: !130, file: !1, line: 159, type: !7)
!135 = !DILocalVariable(name: "us", scope: !130, file: !1, line: 160, type: !7)
!136 = !DILocalVariable(name: "uc", scope: !130, file: !1, line: 162, type: !7)
!137 = !DILocalVariable(name: "k", scope: !130, file: !1, line: 163, type: !7)
!138 = !DILocalVariable(name: "u", scope: !130, file: !1, line: 165, type: !7)
!139 = !DILocation(line: 156, column: 5, scope: !130)
!140 = !DILocation(line: 156, scope: !130)
!141 = !DILocation(line: 157, column: 5, scope: !130)
!142 = !DILocation(line: 157, scope: !130)
!143 = !DILocation(line: 158, column: 5, scope: !130)
!144 = !DILocation(line: 159, column: 9, scope: !130)
!145 = !DILocation(line: 159, scope: !130)
!146 = !DILocation(line: 160, column: 9, scope: !130)
!147 = !DILocation(line: 160, scope: !130)
!148 = !DILocation(line: 172, column: 5, scope: !130)
!149 = !DILocation(line: 162, column: 13, scope: !130)
!150 = !DILocation(line: 162, scope: !130)
!151 = !DILocation(line: 163, column: 13, scope: !130)
!152 = !DILocation(line: 163, scope: !130)
!153 = !DILocation(line: 164, column: 13, scope: !130)
!154 = !DILocation(line: 167, column: 19, scope: !130)
!155 = !DILocation(line: 170, column: 11, scope: !130)
!156 = !DILocation(line: 165, column: 17, scope: !130)
!157 = !DILocation(line: 165, scope: !130)
!158 = distinct !DISubprogram(name: "compute_transitive_deps", linkageName: "compute_transitive_deps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173}
!160 = !DILocalVariable(name: "out", scope: !158, file: !1, line: 183, type: !7)
!161 = !DILocalVariable(name: "n", scope: !158, file: !1, line: 184, type: !7)
!162 = !DILocalVariable(name: "frontier", scope: !158, file: !1, line: 189, type: !7)
!163 = !DILocalVariable(name: "dc0", scope: !158, file: !1, line: 190, type: !7)
!164 = !DILocalVariable(name: "d0", scope: !158, file: !1, line: 191, type: !7)
!165 = !DILocalVariable(name: "next", scope: !158, file: !1, line: 198, type: !7)
!166 = !DILocalVariable(name: "fi", scope: !158, file: !1, line: 199, type: !7)
!167 = !DILocalVariable(name: "name", scope: !158, file: !1, line: 201, type: !7)
!168 = !DILocalVariable(name: "self_name", scope: !158, file: !1, line: 202, type: !7)
!169 = !DILocalVariable(name: "found_idx", scope: !158, file: !1, line: 208, type: !7)
!170 = !DILocalVariable(name: "u", scope: !158, file: !1, line: 209, type: !7)
!171 = !DILocalVariable(name: "dc", scope: !158, file: !1, line: 218, type: !7)
!172 = !DILocalVariable(name: "d", scope: !158, file: !1, line: 219, type: !7)
!173 = !DILocalVariable(name: "child", scope: !158, file: !1, line: 221, type: !7)
!174 = !DILocation(line: 183, column: 5, scope: !158)
!175 = !DILocation(line: 183, scope: !158)
!176 = !DILocation(line: 184, column: 5, scope: !158)
!177 = !DILocation(line: 184, scope: !158)
!178 = !DILocation(line: 185, column: 21, scope: !158)
!179 = !DILocation(line: 186, column: 22, scope: !158)
!180 = !DILocation(line: 189, column: 5, scope: !158)
!181 = !DILocation(line: 189, scope: !158)
!182 = !DILocation(line: 190, column: 5, scope: !158)
!183 = !DILocation(line: 190, scope: !158)
!184 = !DILocation(line: 191, column: 5, scope: !158)
!185 = !DILocation(line: 191, scope: !158)
!186 = !DILocation(line: 192, column: 5, scope: !158)
!187 = !DILocation(line: 194, column: 12, scope: !158)
!188 = !DILocation(line: 197, column: 5, scope: !158)
!189 = !DILocation(line: 198, column: 9, scope: !158)
!190 = !DILocation(line: 198, scope: !158)
!191 = !DILocation(line: 199, column: 9, scope: !158)
!192 = !DILocation(line: 199, scope: !158)
!193 = !DILocation(line: 200, column: 9, scope: !158)
!194 = !DILocation(line: 232, column: 5, scope: !158)
!195 = !DILocation(line: 201, column: 13, scope: !158)
!196 = !DILocation(line: 201, scope: !158)
!197 = !DILocation(line: 202, column: 13, scope: !158)
!198 = !DILocation(line: 202, scope: !158)
!199 = !DILocation(line: 230, column: 18, scope: !158)
!200 = !DILocation(line: 223, column: 31, scope: !158)
!201 = !DILocation(line: 228, column: 16, scope: !158)
!202 = !DILocation(line: 208, column: 21, scope: !158)
!203 = !DILocation(line: 208, scope: !158)
!204 = !DILocation(line: 209, column: 21, scope: !158)
!205 = !DILocation(line: 209, scope: !158)
!206 = !DILocation(line: 210, column: 21, scope: !158)
!207 = !DILocation(line: 214, column: 27, scope: !158)
!208 = !DILocation(line: 212, column: 39, scope: !158)
!209 = !DILocation(line: 218, column: 25, scope: !158)
!210 = !DILocation(line: 218, scope: !158)
!211 = !DILocation(line: 219, column: 25, scope: !158)
!212 = !DILocation(line: 219, scope: !158)
!213 = !DILocation(line: 220, column: 25, scope: !158)
!214 = !DILocation(line: 221, column: 29, scope: !158)
!215 = !DILocation(line: 221, scope: !158)
!216 = distinct !DISubprogram(name: "bd_find_unit_idx", linkageName: "bd_find_unit_idx", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219}
!218 = !DILocalVariable(name: "n", scope: !216, file: !1, line: 236, type: !7)
!219 = !DILocalVariable(name: "i", scope: !216, file: !1, line: 237, type: !7)
!220 = !DILocation(line: 236, column: 5, scope: !216)
!221 = !DILocation(line: 236, scope: !216)
!222 = !DILocation(line: 237, column: 5, scope: !216)
!223 = !DILocation(line: 237, scope: !216)
!224 = !DILocation(line: 238, column: 5, scope: !216)
!225 = !DILocation(line: 242, column: 5, scope: !216)
!226 = !DILocation(line: 239, column: 52, scope: !216)
!227 = !DILocation(line: 240, column: 11, scope: !216)
!228 = distinct !DISubprogram(name: "bd_build_unit_argv", linkageName: "bd_build_unit_argv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230, !231, !232, !233, !234, !235, !236, !237, !238, !239}
!230 = !DILocalVariable(name: "argv", scope: !228, file: !1, line: 256, type: !7)
!231 = !DILocalVariable(name: "sc", scope: !228, file: !1, line: 259, type: !7)
!232 = !DILocalVariable(name: "s", scope: !228, file: !1, line: 260, type: !7)
!233 = !DILocalVariable(name: "out_dir", scope: !228, file: !1, line: 270, type: !7)
!234 = !DILocalVariable(name: "tdeps", scope: !228, file: !1, line: 286, type: !7)
!235 = !DILocalVariable(name: "d", scope: !228, file: !1, line: 287, type: !7)
!236 = !DILocalVariable(name: "dep_name", scope: !228, file: !1, line: 289, type: !7)
!237 = !DILocalVariable(name: "up_idx", scope: !228, file: !1, line: 290, type: !7)
!238 = !DILocalVariable(name: "up_sc", scope: !228, file: !1, line: 292, type: !7)
!239 = !DILocalVariable(name: "k", scope: !228, file: !1, line: 293, type: !7)
!240 = !DILocation(line: 256, column: 5, scope: !228)
!241 = !DILocation(line: 256, scope: !228)
!242 = !DILocation(line: 259, column: 5, scope: !228)
!243 = !DILocation(line: 259, scope: !228)
!244 = !DILocation(line: 260, column: 5, scope: !228)
!245 = !DILocation(line: 260, scope: !228)
!246 = !DILocation(line: 261, column: 5, scope: !228)
!247 = !DILocation(line: 263, column: 11, scope: !228)
!248 = !DILocation(line: 270, column: 5, scope: !228)
!249 = !DILocation(line: 270, scope: !228)
!250 = !DILocation(line: 286, column: 5, scope: !228)
!251 = !DILocation(line: 286, scope: !228)
!252 = !DILocation(line: 287, column: 5, scope: !228)
!253 = !DILocation(line: 287, scope: !228)
!254 = !DILocation(line: 288, column: 5, scope: !228)
!255 = !DILocation(line: 289, column: 9, scope: !228)
!256 = !DILocation(line: 289, scope: !228)
!257 = !DILocation(line: 290, column: 9, scope: !228)
!258 = !DILocation(line: 290, scope: !228)
!259 = !DILocation(line: 303, column: 5, scope: !228)
!260 = !DILocation(line: 292, column: 13, scope: !228)
!261 = !DILocation(line: 292, scope: !228)
!262 = !DILocation(line: 293, column: 13, scope: !228)
!263 = !DILocation(line: 293, scope: !228)
!264 = !DILocation(line: 294, column: 13, scope: !228)
!265 = !DILocation(line: 297, column: 19, scope: !228)
!266 = !DILocation(line: 300, column: 11, scope: !228)
