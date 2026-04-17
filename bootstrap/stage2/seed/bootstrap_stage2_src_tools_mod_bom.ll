; ModuleID = 'bootstrap/stage2/src/tools/mod/bom.vl'
source_filename = "bootstrap/stage2/src/tools/mod/bom.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.6 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.7 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.11 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.13 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"version is empty\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"invalid version prefix\00" }>
@.vstr.29 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"catalog name is required\00" }>
@.vstr.30 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"catalog version is required\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"entry \00" }>
@.vstr.32 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c" has empty package name\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"entry \00" }>
@.vstr.34 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"catalog.packages[i]}\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.36 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"duplicate entry: \00" }>
@.vstr.37 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"catalog.packages[i]}\00" }>
@.vstr.38 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Catalog: \00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" v\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.41 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Mode: enforced\0A\00" }>
@.vstr.42 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Mode: require\0A\00" }>
@.vstr.43 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Entries: \00" }>
@.vstr.44 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"catalog.packages.len()}\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.46 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"require\00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"strictly\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.49 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"catalog.packages[i]}\00" }>
@.vstr.50 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.51 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"catalog.pkg_versions[i]}\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c")\0A\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.57 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"  \22name\22: \22\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\22,\0A\00" }>
@.vstr.59 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  \22version\22: \22\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\22,\0A\00" }>
@.vstr.61 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  \22enforced\22: true,\0A\00" }>
@.vstr.62 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"  \22enforced\22: false,\0A\00" }>
@.vstr.63 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"  \22entries\22: [\0A\00" }>
@.vstr.64 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"require\00" }>
@.vstr.65 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"strictly\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.69 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\22package\22: \22\00" }>
@.vstr.70 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"\22, \22version\22: \22\00" }>
@.vstr.71 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"\22, \22strength\22: \22\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.74 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  ]\0A\00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.76 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"[catalog]\0A\00" }>
@.vstr.77 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"name = \22\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.79 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"version = \22\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.81 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"enforced = true\0A\00" }>
@.vstr.82 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"enforced = false\0A\00" }>
@.vstr.83 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"\0A[entries]\0A\00" }>
@.vstr.84 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.85 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"\22 = \22\00" }>
@.vstr.86 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\22 (strictly)\0A\00" }>
@.vstr.87 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.88 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"\22 = \22\00" }>
@.vstr.89 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>

declare void @println(ptr)

define internal i1 @str_has(ptr %0, ptr %1) !dbg !2 {
entry:
  %haystack = alloca ptr, align 8
  store ptr %0, ptr %haystack, align 8
  %needle = alloca ptr, align 8
  store ptr %1, ptr %needle, align 8
  %needle1 = load ptr, ptr %needle, align 8
  %v.i64 = ptrtoint ptr %needle1 to i64
  %call = call i64 @len(i64 %v.i64)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 true, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %haystack2 = load ptr, ptr %haystack, align 8, !dbg !11
  %v.i643 = ptrtoint ptr %haystack2 to i64, !dbg !11
  %call4 = call i64 @len(i64 %v.i643), !dbg !11
  %needle5 = load ptr, ptr %needle, align 8, !dbg !11
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !11
  %call7 = call i64 @len(i64 %v.i646), !dbg !11
  %lt = icmp slt i64 %call4, %call7, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond8, label %then9, label %else10, !dbg !11

then9:                                            ; preds = %merge
  ret i1 false, !dbg !12

else10:                                           ; preds = %merge
  br label %merge11, !dbg !12

merge11:                                          ; preds = %else10
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13
    #dbg_declare(ptr %i, !6, !DIExpression(), !14)
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !15
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !15
  %call14 = call i64 @len(i64 %v.i6413), !dbg !15
  %needle15 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !15
  %call17 = call i64 @len(i64 %v.i6416), !dbg !15
  %sub = sub i64 %call14, %call17, !dbg !15
  %add = add i64 %sub, 1, !dbg !15
  %limit = alloca i64, align 8, !dbg !15
  store i64 %add, ptr %limit, align 8, !dbg !15
    #dbg_declare(ptr %limit, !8, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge54, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !17
  %lt19 = icmp slt i64 %i18, %add, !dbg !17
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !17
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !17
  br i1 %cond21, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !18
  store i64 1, ptr %ok, align 8, !dbg !18
    #dbg_declare(ptr %ok, !9, !DIExpression(), !19)
  %j = alloca i64, align 8, !dbg !20
  store i64 0, ptr %j, align 8, !dbg !20
    #dbg_declare(ptr %j, !10, !DIExpression(), !21)
  br label %while.cond22, !dbg !22

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !23

while.cond22:                                     ; preds = %merge44, %while.body
  %j25 = load i64, ptr %j, align 8, !dbg !22
  %needle26 = load ptr, ptr %needle, align 8, !dbg !22
  %v.i6427 = ptrtoint ptr %needle26 to i64, !dbg !22
  %call28 = call i64 @len(i64 %v.i6427), !dbg !22
  %lt29 = icmp slt i64 %j25, %call28, !dbg !22
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !22
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !22
  br i1 %cond31, label %while.body23, label %while.end24, !dbg !22

while.body23:                                     ; preds = %while.cond22
  %haystack32 = load ptr, ptr %haystack, align 8, !dbg !22
  %v.i6433 = ptrtoint ptr %haystack32 to i64, !dbg !22
  %i34 = load i64, ptr %i, align 8, !dbg !22
  %j35 = load i64, ptr %j, align 8, !dbg !22
  %add36 = add i64 %i34, %j35, !dbg !22
  %chr = call i64 @byte_at(i64 %v.i6433, i64 %add36), !dbg !22
  %needle37 = load ptr, ptr %needle, align 8, !dbg !22
  %v.i6438 = ptrtoint ptr %needle37 to i64, !dbg !22
  %j39 = load i64, ptr %j, align 8, !dbg !22
  %chr40 = call i64 @byte_at(i64 %v.i6438, i64 %j39), !dbg !22
  %ne = icmp ne i64 %chr, %chr40, !dbg !22
  %ne.i64 = zext i1 %ne to i64, !dbg !22
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !22
  br i1 %cond41, label %then42, label %else43, !dbg !22

while.end24:                                      ; preds = %while.cond22
  %ok50 = load i64, ptr %ok, align 8, !dbg !24
  %cond51 = trunc i64 %ok50 to i1, !dbg !24
  br i1 %cond51, label %then52, label %else53, !dbg !24

then42:                                           ; preds = %while.body23
  store i64 0, ptr %ok, align 8, !dbg !25
  %needle45 = load ptr, ptr %needle, align 8, !dbg !26
  %v.i6446 = ptrtoint ptr %needle45 to i64, !dbg !26
  %call47 = call i64 @len(i64 %v.i6446), !dbg !26
  store i64 %call47, ptr %j, align 8, !dbg !26
  br label %merge44, !dbg !26

else43:                                           ; preds = %while.body23
  br label %merge44, !dbg !26

merge44:                                          ; preds = %else43, %then42
  %ifval = phi i64 [ %call47, %then42 ], [ 0, %else43 ], !dbg !26
  %j48 = load i64, ptr %j, align 8, !dbg !24
  %add49 = add i64 %j48, 1, !dbg !24
  store i64 %add49, ptr %j, align 8, !dbg !24
  br label %while.cond22, !dbg !24

then52:                                           ; preds = %while.end24
  ret i1 true, !dbg !27

else53:                                           ; preds = %while.end24
  br label %merge54, !dbg !27

merge54:                                          ; preds = %else53
  %i55 = load i64, ptr %i, align 8, !dbg !28
  %add56 = add i64 %i55, 1, !dbg !28
  store i64 %add56, ptr %i, align 8, !dbg !28
  br label %while.cond, !dbg !28
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i1 @is_digit(i64 %0) !dbg !29 {
entry:
  %b = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %b, align 8, !dbg !23
  %b1 = load i64, ptr %b, align 8, !dbg !23
  %ge = icmp sge i64 %b1, 48, !dbg !23
  %ge.i64 = zext i1 %ge to i64, !dbg !23
  %cond = trunc i64 %ge.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !23
  %le = icmp sle i64 %b2, 57, !dbg !23
  %le.i64 = zext i1 %le to i64, !dbg !23
  %cond3 = trunc i64 %le.i64 to i1, !dbg !23
  br i1 %cond3, label %then4, label %else5, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !30
  ret i1 false, !dbg !31

then4:                                            ; preds = %then
  ret i1 true, !dbg !30

else5:                                            ; preds = %then
  br label %merge6, !dbg !30

merge6:                                           ; preds = %else5
  br label %merge, !dbg !30
}

define internal ptr @bom_escape_json(ptr %0) !dbg !32 {
entry:
  %s = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %s, align 8, !dbg !31
  %out = alloca ptr, align 8, !dbg !37
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !37
    #dbg_declare(ptr %out, !34, !DIExpression(), !38)
  %i = alloca i64, align 8, !dbg !39
  store i64 0, ptr %i, align 8, !dbg !39
    #dbg_declare(ptr %i, !35, !DIExpression(), !40)
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !41
  %s2 = load ptr, ptr %s, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !41
  %call = call i64 @len(i64 %v.i64), !dbg !41
  %lt = icmp slt i64 %i1, %call, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !42
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !42
  %i5 = load i64, ptr %i, align 8, !dbg !42
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !42
  %b = alloca i64, align 8, !dbg !42
  store i64 %chr, ptr %b, align 8, !dbg !42
    #dbg_declare(ptr %b, !36, !DIExpression(), !43)
  %eq = icmp eq i64 %chr, 92, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond6, label %then, label %else, !dbg !42

while.end:                                        ; preds = %while.cond
  %out54 = load ptr, ptr %out, align 8, !dbg !44
  %v.i6455 = ptrtoint ptr %out54 to i64, !dbg !44
  %ret.ptr = inttoptr i64 %v.i6455 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !45
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !45
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !45
  store i64 %concat.i64, ptr %out, align 8, !dbg !45
  br label %merge, !dbg !45

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 10, !dbg !45
  %eq.i649 = zext i1 %eq8 to i64, !dbg !45
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !45
  br i1 %cond10, label %then11, label %else12, !dbg !45

merge:                                            ; preds = %merge13, %then
  %ifval52 = phi i64 [ %concat.i64, %then ], [ %ifval51, %merge13 ], !dbg !46
  %i53 = load i64, ptr %i, align 8, !dbg !47
  %add = add i64 %i53, 1, !dbg !47
  store i64 %add, ptr %i, align 8, !dbg !47
  br label %while.cond, !dbg !47

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !48
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !48
  store i64 %concat.i6416, ptr %out, align 8, !dbg !48
  br label %merge13, !dbg !48

else12:                                           ; preds = %else
  %eq17 = icmp eq i64 %chr, 13, !dbg !48
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !48
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !48
  br i1 %cond19, label %then20, label %else21, !dbg !48

merge13:                                          ; preds = %merge22, %then11
  %ifval51 = phi i64 [ %concat.i6416, %then11 ], [ %ifval50, %merge22 ], !dbg !46
  br label %merge, !dbg !46

then20:                                           ; preds = %else12
  %out23 = load ptr, ptr %out, align 8, !dbg !49
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !49
  store i64 %concat.i6425, ptr %out, align 8, !dbg !49
  br label %merge22, !dbg !49

else21:                                           ; preds = %else12
  %eq26 = icmp eq i64 %chr, 9, !dbg !49
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !49
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !49
  br i1 %cond28, label %then29, label %else30, !dbg !49

merge22:                                          ; preds = %merge31, %then20
  %ifval50 = phi i64 [ %concat.i6425, %then20 ], [ %ifval49, %merge31 ], !dbg !46
  br label %merge13, !dbg !46

then29:                                           ; preds = %else21
  %out32 = load ptr, ptr %out, align 8, !dbg !50
  %concat33 = call ptr @__vela_string_concat(ptr %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !50
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !50
  store i64 %concat.i6434, ptr %out, align 8, !dbg !50
  br label %merge31, !dbg !50

else30:                                           ; preds = %else21
  %eq35 = icmp eq i64 %chr, 34, !dbg !50
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !50
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !50
  br i1 %cond37, label %then38, label %else39, !dbg !50

merge31:                                          ; preds = %merge40, %then29
  %ifval49 = phi i64 [ %concat.i6434, %then29 ], [ %ifval, %merge40 ], !dbg !46
  br label %merge22, !dbg !46

then38:                                           ; preds = %else30
  %out41 = load ptr, ptr %out, align 8, !dbg !51
  %concat42 = call ptr @__vela_string_concat(ptr %out41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !51
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !51
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !51
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !51
  store i64 %concat.i6445, ptr %out, align 8, !dbg !51
  br label %merge40, !dbg !51

else39:                                           ; preds = %else30
  %out46 = load ptr, ptr %out, align 8, !dbg !46
  %concat47 = call ptr @__vela_string_concat(ptr %out46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !46
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !46
  store i64 %concat.i6448, ptr %out, align 8, !dbg !46
  br label %merge40, !dbg !46

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %concat.i6445, %then38 ], [ %concat.i6448, %else39 ], !dbg !46
  br label %merge31, !dbg !46
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @bom_escape_toml(ptr %0) !dbg !52 {
entry:
  %s = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %s, align 8, !dbg !44
  %out = alloca ptr, align 8, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !57
    #dbg_declare(ptr %out, !54, !DIExpression(), !58)
  %i = alloca i64, align 8, !dbg !59
  store i64 0, ptr %i, align 8, !dbg !59
    #dbg_declare(ptr %i, !55, !DIExpression(), !60)
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !61
  %s2 = load ptr, ptr %s, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !61
  %call = call i64 @len(i64 %v.i64), !dbg !61
  %lt = icmp slt i64 %i1, %call, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !62
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !62
  %i5 = load i64, ptr %i, align 8, !dbg !62
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !62
  %b = alloca i64, align 8, !dbg !62
  store i64 %chr, ptr %b, align 8, !dbg !62
    #dbg_declare(ptr %b, !56, !DIExpression(), !63)
  %eq = icmp eq i64 %chr, 92, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond6, label %then, label %else, !dbg !62

while.end:                                        ; preds = %while.cond
  %out34 = load ptr, ptr %out, align 8, !dbg !64
  %v.i6435 = ptrtoint ptr %out34 to i64, !dbg !64
  %ret.ptr = inttoptr i64 %v.i6435 to ptr, !dbg !64
  ret ptr %ret.ptr, !dbg !64

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !65
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !65
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !65
  store i64 %concat.i64, ptr %out, align 8, !dbg !65
  br label %merge, !dbg !65

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 34, !dbg !65
  %eq.i649 = zext i1 %eq8 to i64, !dbg !65
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !65
  br i1 %cond10, label %then11, label %else12, !dbg !65

merge:                                            ; preds = %merge13, %then
  %ifval32 = phi i64 [ %concat.i64, %then ], [ %ifval31, %merge13 ], !dbg !66
  %i33 = load i64, ptr %i, align 8, !dbg !67
  %add = add i64 %i33, 1, !dbg !67
  store i64 %add, ptr %i, align 8, !dbg !67
  br label %while.cond, !dbg !67

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !68
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !68
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !68
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !68
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !68
  store i64 %concat.i6418, ptr %out, align 8, !dbg !68
  br label %merge13, !dbg !68

else12:                                           ; preds = %else
  %eq19 = icmp eq i64 %chr, 10, !dbg !68
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !68
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !68
  br i1 %cond21, label %then22, label %else23, !dbg !68

merge13:                                          ; preds = %merge24, %then11
  %ifval31 = phi i64 [ %concat.i6418, %then11 ], [ %ifval, %merge24 ], !dbg !66
  br label %merge, !dbg !66

then22:                                           ; preds = %else12
  %out25 = load ptr, ptr %out, align 8, !dbg !69
  %concat26 = call ptr @__vela_string_concat(ptr %out25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !69
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !69
  store i64 %concat.i6427, ptr %out, align 8, !dbg !69
  br label %merge24, !dbg !69

else23:                                           ; preds = %else12
  %out28 = load ptr, ptr %out, align 8, !dbg !66
  %concat29 = call ptr @__vela_string_concat(ptr %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !66
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !66
  store i64 %concat.i6430, ptr %out, align 8, !dbg !66
  br label %merge24, !dbg !66

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ %concat.i6427, %then22 ], [ %concat.i6430, %else23 ], !dbg !66
  br label %merge13, !dbg !66
}

define i64 @CatalogEntry.__field_get_package_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !64
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %package_name, !dbg !64
}

define i64 @CatalogEntry.__field_set_package_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogEntry.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !64
  %version = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %version, !dbg !64
}

define i64 @CatalogEntry.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogEntry.__field_get_enforced(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !64
  %enforced = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %enforced, !dbg !64
}

define i64 @CatalogEntry.__field_set_enforced(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @VersionCatalog.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !64
  %name = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %name, !dbg !64
}

define i64 @VersionCatalog.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @VersionCatalog.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !64
  %version = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %version, !dbg !64
}

define i64 @VersionCatalog.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @VersionCatalog.__field_get_enforced(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !64
  %enforced = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %enforced, !dbg !64
}

define i64 @VersionCatalog.__field_set_enforced(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @VersionCatalog.__field_get_packages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !64
  %packages = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %packages, !dbg !64
}

define i64 @VersionCatalog.__field_set_packages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @VersionCatalog.__field_get_pkg_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !64
  %pkg_versions = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %pkg_versions, !dbg !64
}

define i64 @VersionCatalog.__field_set_pkg_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @VersionCatalog.__field_get_pkg_enforced(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !64
  %pkg_enforced = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %pkg_enforced, !dbg !64
}

define i64 @VersionCatalog.__field_set_pkg_enforced(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogConstraint.__field_get_package_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !64
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %package_name, !dbg !64
}

define i64 @CatalogConstraint.__field_set_package_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogConstraint.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !64
  %version = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %version, !dbg !64
}

define i64 @CatalogConstraint.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogConstraint.__field_get_strength(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !64
  %strength = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %strength, !dbg !64
}

define i64 @CatalogConstraint.__field_set_strength(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogValidation.__field_get_valid(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !64
  %valid = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %valid, !dbg !64
}

define i64 @CatalogValidation.__field_set_valid(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogValidation.__field_get_error_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !64
  %error_count = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %error_count, !dbg !64
}

define i64 @CatalogValidation.__field_set_error_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogValidation.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !64
  %errors = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %errors, !dbg !64
}

define i64 @CatalogValidation.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @CatalogValidation.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !64
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %warnings, !dbg !64
}

define i64 @CatalogValidation.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define ptr @bom_create_catalog(ptr %0, ptr %1) !dbg !70 {
entry:
  %name = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %name, align 8, !dbg !64
  %version = alloca ptr, align 8, !dbg !64
  store ptr %1, ptr %version, align 8, !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %name1 = load ptr, ptr %name, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !71
  store i64 %v.i64, ptr %field, align 8, !dbg !71
  %version2 = load ptr, ptr %version, align 8, !dbg !71
  %v.i643 = ptrtoint ptr %version2 to i64, !dbg !71
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !71
  store i64 %v.i643, ptr %field4, align 8, !dbg !71
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !71
  store i64 0, ptr %field5, align 8, !dbg !71
  %call = call i64 @List.new(), !dbg !71
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !71
  store i64 %call, ptr %field6, align 8, !dbg !71
  %call7 = call i64 @List.new(), !dbg !71
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !71
  store i64 %call7, ptr %field8, align 8, !dbg !71
  %call9 = call i64 @List.new(), !dbg !71
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !71
  store i64 %call9, ptr %field10, align 8, !dbg !71
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !71
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !71
  ret ptr %ret.ptr, !dbg !71
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal ptr @bom_create_validation() !dbg !72 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 1, ptr %field, align 8, !dbg !73
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 0, ptr %field1, align 8, !dbg !73
  %call = call i64 @List.new(), !dbg !73
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 %call, ptr %field2, align 8, !dbg !73
  %call3 = call i64 @List.new(), !dbg !73
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !73
  store i64 %call3, ptr %field4, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

define void @bom_add_entry(ptr %0, ptr %1, ptr %2) !dbg !74 {
entry:
  %catalog = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %catalog, align 8, !dbg !73
  %pkg = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %pkg, align 8, !dbg !73
  %version = alloca ptr, align 8, !dbg !73
  store ptr %2, ptr %version, align 8, !dbg !73
  %catalog1 = load ptr, ptr %catalog, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %catalog1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !73
  %packages = load i64, ptr %field, align 8, !dbg !73
  %pkg2 = load ptr, ptr %pkg, align 8, !dbg !73
  %v.i643 = ptrtoint ptr %pkg2 to i64, !dbg !73
  %call = call i64 @List.push(i64 %packages, i64 %v.i643), !dbg !73
  %catalog4 = load ptr, ptr %catalog, align 8, !dbg !73
  %v.i645 = ptrtoint ptr %catalog4 to i64, !dbg !73
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !73
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !73
  %pkg_versions = load i64, ptr %field7, align 8, !dbg !73
  %version8 = load ptr, ptr %version, align 8, !dbg !73
  %v.i649 = ptrtoint ptr %version8 to i64, !dbg !73
  %call10 = call i64 @List.push(i64 %pkg_versions, i64 %v.i649), !dbg !73
  %catalog11 = load ptr, ptr %catalog, align 8, !dbg !73
  %v.i6412 = ptrtoint ptr %catalog11 to i64, !dbg !73
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !73
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !73
  %pkg_enforced = load i64, ptr %field14, align 8, !dbg !73
  %call15 = call i64 @List.push(i64 %pkg_enforced, i64 0), !dbg !73
  ret void, !dbg !73
}

declare i64 @List.push(i64, i64)

define void @bom_add_enforced_entry(ptr %0, ptr %1, ptr %2) !dbg !75 {
entry:
  %catalog = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %catalog, align 8, !dbg !73
  %pkg = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %pkg, align 8, !dbg !73
  %version = alloca ptr, align 8, !dbg !73
  store ptr %2, ptr %version, align 8, !dbg !73
  %catalog1 = load ptr, ptr %catalog, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %catalog1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !73
  %packages = load i64, ptr %field, align 8, !dbg !73
  %pkg2 = load ptr, ptr %pkg, align 8, !dbg !73
  %v.i643 = ptrtoint ptr %pkg2 to i64, !dbg !73
  %call = call i64 @List.push(i64 %packages, i64 %v.i643), !dbg !73
  %catalog4 = load ptr, ptr %catalog, align 8, !dbg !73
  %v.i645 = ptrtoint ptr %catalog4 to i64, !dbg !73
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !73
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !73
  %pkg_versions = load i64, ptr %field7, align 8, !dbg !73
  %version8 = load ptr, ptr %version, align 8, !dbg !73
  %v.i649 = ptrtoint ptr %version8 to i64, !dbg !73
  %call10 = call i64 @List.push(i64 %pkg_versions, i64 %v.i649), !dbg !73
  %catalog11 = load ptr, ptr %catalog, align 8, !dbg !73
  %v.i6412 = ptrtoint ptr %catalog11 to i64, !dbg !73
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !73
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !73
  %pkg_enforced = load i64, ptr %field14, align 8, !dbg !73
  %call15 = call i64 @List.push(i64 %pkg_enforced, i64 1), !dbg !73
  ret void, !dbg !73
}

define ptr @bom_lookup(ptr %0, ptr %1) !dbg !76 {
entry:
  %catalog = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %catalog, align 8, !dbg !73
  %pkg_name = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %pkg_name, align 8, !dbg !73
  %i = alloca i64, align 8, !dbg !80
  store i64 0, ptr %i, align 8, !dbg !80
    #dbg_declare(ptr %i, !78, !DIExpression(), !81)
  br label %while.cond, !dbg !82

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !82
  %catalog2 = load ptr, ptr %catalog, align 8, !dbg !82
  %v.i64 = ptrtoint ptr %catalog2 to i64, !dbg !82
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !82
  %packages = load i64, ptr %field, align 8, !dbg !82
  %call = call i64 @List.len(i64 %packages), !dbg !82
  %lt = icmp slt i64 %i1, %call, !dbg !82
  %lt.i64 = zext i1 %lt to i64, !dbg !82
  %cond = trunc i64 %lt.i64 to i1, !dbg !82
  br i1 %cond, label %while.body, label %while.end, !dbg !82

while.body:                                       ; preds = %while.cond
  %catalog3 = load ptr, ptr %catalog, align 8, !dbg !82
  %v.i644 = ptrtoint ptr %catalog3 to i64, !dbg !82
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !82
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !82
  %packages7 = load i64, ptr %field6, align 8, !dbg !82
  %i8 = load i64, ptr %i, align 8, !dbg !82
  %idx = call i64 @List.__index(i64 %packages7, i64 %i8), !dbg !82
  %pkg_name9 = load ptr, ptr %pkg_name, align 8, !dbg !82
  %v.i6410 = ptrtoint ptr %pkg_name9 to i64, !dbg !82
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !82
  %cond11 = trunc i64 %streq to i1, !dbg !82
  br i1 %cond11, label %then, label %else, !dbg !82

while.end:                                        ; preds = %while.cond
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field41, align 8, !dbg !83
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !83
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !83
  store i64 0, ptr %field43, align 8, !dbg !83
  %struct.i6444 = ptrtoint ptr %struct40 to i64, !dbg !83
  %ret.ptr45 = inttoptr i64 %struct.i6444 to ptr, !dbg !83
  ret ptr %ret.ptr45, !dbg !83

then:                                             ; preds = %while.body
  %enf = alloca i64, align 8, !dbg !84
  store i64 0, ptr %enf, align 8, !dbg !84
    #dbg_declare(ptr %enf, !79, !DIExpression(), !85)
  %catalog12 = load ptr, ptr %catalog, align 8, !dbg !84
  %v.i6413 = ptrtoint ptr %catalog12 to i64, !dbg !84
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !84
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 5, !dbg !84
  %pkg_enforced = load i64, ptr %field15, align 8, !dbg !84
  %i16 = load i64, ptr %i, align 8, !dbg !84
  %idx17 = call i64 @List.__index(i64 %pkg_enforced, i64 %i16), !dbg !84
  %eq = icmp eq i64 %idx17, 1, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond18 = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond18, label %then19, label %else20, !dbg !84

else:                                             ; preds = %while.body
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %i39 = load i64, ptr %i, align 8, !dbg !87
  %add = add i64 %i39, 1, !dbg !87
  store i64 %add, ptr %i, align 8, !dbg !87
  br label %while.cond, !dbg !87

then19:                                           ; preds = %then
  store i64 1, ptr %enf, align 8, !dbg !88
  br label %merge21, !dbg !88

else20:                                           ; preds = %then
  br label %merge21, !dbg !88

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ 1, %then19 ], [ 0, %else20 ], !dbg !88
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !86
  %catalog22 = load ptr, ptr %catalog, align 8, !dbg !86
  %v.i6423 = ptrtoint ptr %catalog22 to i64, !dbg !86
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !86
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !86
  %packages26 = load i64, ptr %field25, align 8, !dbg !86
  %i27 = load i64, ptr %i, align 8, !dbg !86
  %idx28 = call i64 @List.__index(i64 %packages26, i64 %i27), !dbg !86
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !86
  store i64 %idx28, ptr %field29, align 8, !dbg !86
  %catalog30 = load ptr, ptr %catalog, align 8, !dbg !86
  %v.i6431 = ptrtoint ptr %catalog30 to i64, !dbg !86
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !86
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 4, !dbg !86
  %pkg_versions = load i64, ptr %field33, align 8, !dbg !86
  %i34 = load i64, ptr %i, align 8, !dbg !86
  %idx35 = call i64 @List.__index(i64 %pkg_versions, i64 %i34), !dbg !86
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !86
  store i64 %idx35, ptr %field36, align 8, !dbg !86
  %enf37 = load i64, ptr %enf, align 8, !dbg !86
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !86
  store i64 %enf37, ptr %field38, align 8, !dbg !86
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !86
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !86
  ret ptr %ret.ptr, !dbg !86
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define i1 @bom_has_entry(ptr %0, ptr %1) !dbg !89 {
entry:
  %catalog = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %catalog, align 8, !dbg !83
  %pkg_name = alloca ptr, align 8, !dbg !83
  store ptr %1, ptr %pkg_name, align 8, !dbg !83
  %i = alloca i64, align 8, !dbg !92
  store i64 0, ptr %i, align 8, !dbg !92
    #dbg_declare(ptr %i, !91, !DIExpression(), !93)
  br label %while.cond, !dbg !94

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !94
  %catalog2 = load ptr, ptr %catalog, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %catalog2 to i64, !dbg !94
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !94
  %packages = load i64, ptr %field, align 8, !dbg !94
  %call = call i64 @List.len(i64 %packages), !dbg !94
  %lt = icmp slt i64 %i1, %call, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond, label %while.body, label %while.end, !dbg !94

while.body:                                       ; preds = %while.cond
  %catalog3 = load ptr, ptr %catalog, align 8, !dbg !94
  %v.i644 = ptrtoint ptr %catalog3 to i64, !dbg !94
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !94
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !94
  %packages7 = load i64, ptr %field6, align 8, !dbg !94
  %i8 = load i64, ptr %i, align 8, !dbg !94
  %idx = call i64 @List.__index(i64 %packages7, i64 %i8), !dbg !94
  %pkg_name9 = load ptr, ptr %pkg_name, align 8, !dbg !94
  %v.i6410 = ptrtoint ptr %pkg_name9 to i64, !dbg !94
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !94
  %cond11 = trunc i64 %streq to i1, !dbg !94
  br i1 %cond11, label %then, label %else, !dbg !94

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !95

then:                                             ; preds = %while.body
  ret i1 true, !dbg !96

else:                                             ; preds = %while.body
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !97
  %add = add i64 %i12, 1, !dbg !97
  store i64 %add, ptr %i, align 8, !dbg !97
  br label %while.cond, !dbg !97
}

define i64 @bom_entry_count(ptr %0) !dbg !98 {
entry:
  %catalog = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %catalog, align 8, !dbg !95
  %catalog1 = load ptr, ptr %catalog, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %catalog1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !99
  %packages = load i64, ptr %field, align 8, !dbg !99
  %call = call i64 @List.len(i64 %packages), !dbg !99
  ret i64 %call, !dbg !99
}

define i64 @bom_enforced_count(ptr %0) !dbg !100 {
entry:
  %catalog = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %catalog, align 8, !dbg !99
  %count = alloca i64, align 8, !dbg !104
  store i64 0, ptr %count, align 8, !dbg !104
    #dbg_declare(ptr %count, !102, !DIExpression(), !105)
  %i = alloca i64, align 8, !dbg !106
  store i64 0, ptr %i, align 8, !dbg !106
    #dbg_declare(ptr %i, !103, !DIExpression(), !107)
  br label %while.cond, !dbg !108

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !108
  %catalog2 = load ptr, ptr %catalog, align 8, !dbg !108
  %v.i64 = ptrtoint ptr %catalog2 to i64, !dbg !108
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !108
  %pkg_enforced = load i64, ptr %field, align 8, !dbg !108
  %call = call i64 @List.len(i64 %pkg_enforced), !dbg !108
  %lt = icmp slt i64 %i1, %call, !dbg !108
  %lt.i64 = zext i1 %lt to i64, !dbg !108
  %cond = trunc i64 %lt.i64 to i1, !dbg !108
  br i1 %cond, label %while.body, label %while.end, !dbg !108

while.body:                                       ; preds = %while.cond
  %catalog3 = load ptr, ptr %catalog, align 8, !dbg !108
  %v.i644 = ptrtoint ptr %catalog3 to i64, !dbg !108
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !108
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !108
  %pkg_enforced7 = load i64, ptr %field6, align 8, !dbg !108
  %i8 = load i64, ptr %i, align 8, !dbg !108
  %idx = call i64 @List.__index(i64 %pkg_enforced7, i64 %i8), !dbg !108
  %eq = icmp eq i64 %idx, 1, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond9, label %then, label %else, !dbg !108

while.end:                                        ; preds = %while.cond
  %count13 = load i64, ptr %count, align 8, !dbg !109
  ret i64 %count13, !dbg !109

then:                                             ; preds = %while.body
  %count10 = load i64, ptr %count, align 8, !dbg !110
  %add = add i64 %count10, 1, !dbg !110
  store i64 %add, ptr %count, align 8, !dbg !110
  br label %merge, !dbg !110

else:                                             ; preds = %while.body
  br label %merge, !dbg !110

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !110
  %i11 = load i64, ptr %i, align 8, !dbg !111
  %add12 = add i64 %i11, 1, !dbg !111
  store i64 %add12, ptr %i, align 8, !dbg !111
  br label %while.cond, !dbg !111
}

define i1 @bom_is_enforced(ptr %0) !dbg !112 {
entry:
  %catalog = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %catalog, align 8, !dbg !109
  %catalog1 = load ptr, ptr %catalog, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %catalog1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !113
  %enforced = load i64, ptr %field, align 8, !dbg !113
  %r.i1 = trunc i64 %enforced to i1, !dbg !113
  ret i1 %r.i1, !dbg !113
}

define ptr @bom_resolve_version(ptr %0, ptr %1) !dbg !114 {
entry:
  %catalog = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %catalog, align 8, !dbg !113
  %pkg = alloca ptr, align 8, !dbg !113
  store ptr %1, ptr %pkg, align 8, !dbg !113
  %i = alloca i64, align 8, !dbg !117
  store i64 0, ptr %i, align 8, !dbg !117
    #dbg_declare(ptr %i, !116, !DIExpression(), !118)
  br label %while.cond, !dbg !119

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !119
  %catalog2 = load ptr, ptr %catalog, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %catalog2 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !119
  %packages = load i64, ptr %field, align 8, !dbg !119
  %call = call i64 @List.len(i64 %packages), !dbg !119
  %lt = icmp slt i64 %i1, %call, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %cond = trunc i64 %lt.i64 to i1, !dbg !119
  br i1 %cond, label %while.body, label %while.end, !dbg !119

while.body:                                       ; preds = %while.cond
  %catalog3 = load ptr, ptr %catalog, align 8, !dbg !119
  %v.i644 = ptrtoint ptr %catalog3 to i64, !dbg !119
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !119
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !119
  %packages7 = load i64, ptr %field6, align 8, !dbg !119
  %i8 = load i64, ptr %i, align 8, !dbg !119
  %idx = call i64 @List.__index(i64 %packages7, i64 %i8), !dbg !119
  %pkg9 = load ptr, ptr %pkg, align 8, !dbg !119
  %v.i6410 = ptrtoint ptr %pkg9 to i64, !dbg !119
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !119
  %cond11 = trunc i64 %streq to i1, !dbg !119
  br i1 %cond11, label %then, label %else, !dbg !119

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !120

then:                                             ; preds = %while.body
  %catalog12 = load ptr, ptr %catalog, align 8, !dbg !121
  %v.i6413 = ptrtoint ptr %catalog12 to i64, !dbg !121
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !121
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !121
  %pkg_versions = load i64, ptr %field15, align 8, !dbg !121
  %i16 = load i64, ptr %i, align 8, !dbg !121
  %idx17 = call i64 @List.__index(i64 %pkg_versions, i64 %i16), !dbg !121
  %ret.ptr = inttoptr i64 %idx17 to ptr, !dbg !121
  ret ptr %ret.ptr, !dbg !121

else:                                             ; preds = %while.body
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  %i18 = load i64, ptr %i, align 8, !dbg !122
  %add = add i64 %i18, 1, !dbg !122
  store i64 %add, ptr %i, align 8, !dbg !122
  br label %while.cond, !dbg !122
}

define ptr @bom_validate_entry_version(ptr %0) !dbg !123 {
entry:
  %version = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %version, align 8, !dbg !120
  %version1 = load ptr, ptr %version, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %version1 to i64, !dbg !120
  %call = call i64 @len(i64 %v.i64), !dbg !120
  %eq = icmp eq i64 %call, 0, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %cond = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %version2 = load ptr, ptr %version, align 8, !dbg !127
  %v.i643 = ptrtoint ptr %version2 to i64, !dbg !127
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !127
  %first = alloca i64, align 8, !dbg !127
  store i64 %chr, ptr %first, align 8, !dbg !127
    #dbg_declare(ptr %first, !125, !DIExpression(), !128)
  %call4 = call i1 @is_digit(i64 %chr), !dbg !127
  %p.nat = zext i1 %call4 to i64, !dbg !127
  %cond5 = trunc i64 %p.nat to i1, !dbg !127
  br i1 %cond5, label %then6, label %else7, !dbg !127

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !129

else7:                                            ; preds = %merge
  br label %merge8, !dbg !129

merge8:                                           ; preds = %else7
  %eq9 = icmp eq i64 %chr, 62, !dbg !129
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !129
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !129
  br i1 %cond11, label %then12, label %else13, !dbg !129

then12:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !130

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !130

merge14:                                          ; preds = %else13
  %eq15 = icmp eq i64 %chr, 60, !dbg !130
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !130
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !130
  br i1 %cond17, label %then18, label %else19, !dbg !130

then18:                                           ; preds = %merge14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !131

else19:                                           ; preds = %merge14
  br label %merge20, !dbg !131

merge20:                                          ; preds = %else19
  %eq21 = icmp eq i64 %chr, 94, !dbg !131
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !131
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !131
  br i1 %cond23, label %then24, label %else25, !dbg !131

then24:                                           ; preds = %merge20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !132

else25:                                           ; preds = %merge20
  br label %merge26, !dbg !132

merge26:                                          ; preds = %else25
  %eq27 = icmp eq i64 %chr, 126, !dbg !132
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !132
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !132
  br i1 %cond29, label %then30, label %else31, !dbg !132

then30:                                           ; preds = %merge26
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !133

else31:                                           ; preds = %merge26
  br label %merge32, !dbg !133

merge32:                                          ; preds = %else31
  %eq33 = icmp eq i64 %chr, 61, !dbg !133
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !133
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !133
  br i1 %cond35, label %then36, label %else37, !dbg !133

then36:                                           ; preds = %merge32
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !134

else37:                                           ; preds = %merge32
  br label %merge38, !dbg !134

merge38:                                          ; preds = %else37
  %version39 = load ptr, ptr %version, align 8, !dbg !134
  %v.i6440 = ptrtoint ptr %version39 to i64, !dbg !134
  %call41 = call i64 @starts_with(i64 %v.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !134
  %cond42 = trunc i64 %call41 to i1, !dbg !134
  br i1 %cond42, label %then43, label %else44, !dbg !134

then43:                                           ; preds = %merge38
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !135

else44:                                           ; preds = %merge38
  br label %merge45, !dbg !135

merge45:                                          ; preds = %else44
  %version46 = load ptr, ptr %version, align 8, !dbg !135
  %v.i6447 = ptrtoint ptr %version46 to i64, !dbg !135
  %call48 = call i64 @starts_with(i64 %v.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !135
  %cond49 = trunc i64 %call48 to i1, !dbg !135
  br i1 %cond49, label %then50, label %else51, !dbg !135

then50:                                           ; preds = %merge45
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !136

else51:                                           ; preds = %merge45
  br label %merge52, !dbg !136

merge52:                                          ; preds = %else51
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !137
}

declare i64 @starts_with(i64, i64)

define ptr @bom_validate_catalog(ptr %0) !dbg !138 {
entry:
  %catalog = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %catalog, align 8, !dbg !137
  %result = alloca ptr, align 8, !dbg !144
  %call = call ptr @bom_create_validation(), !dbg !144
  %r.nat = ptrtoint ptr %call to i64, !dbg !144
  store i64 %r.nat, ptr %result, align 8, !dbg !144
    #dbg_declare(ptr %result, !140, !DIExpression(), !145)
  %catalog1 = load ptr, ptr %catalog, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %catalog1 to i64, !dbg !144
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !144
  %name = load i64, ptr %field, align 8, !dbg !144
  %call2 = call i64 @len(i64 %name), !dbg !144
  %eq = icmp eq i64 %call2, 0, !dbg !144
  %eq.i64 = zext i1 %eq to i64, !dbg !144
  %cond = trunc i64 %eq.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  %result3 = load ptr, ptr %result, align 8, !dbg !144
  %v.i644 = ptrtoint ptr %result3 to i64, !dbg !144
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !144
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !144
  %errors = load i64, ptr %field6, align 8, !dbg !144
  %call7 = call i64 @List.push(i64 %errors, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !144
  %result8 = load ptr, ptr %result, align 8, !dbg !146
  %v.i649 = ptrtoint ptr %result8 to i64, !dbg !146
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !146
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !146
  %error_count = load i64, ptr %field11, align 8, !dbg !146
  %add = add i64 %error_count, 1, !dbg !146
  %result12 = load ptr, ptr %result, align 8, !dbg !146
  %v.i6413 = ptrtoint ptr %result12 to i64, !dbg !146
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !146
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !146
  store i64 %add, ptr %field15, align 8, !dbg !146
  %result16 = load ptr, ptr %result, align 8, !dbg !147
  %v.i6417 = ptrtoint ptr %result16 to i64, !dbg !147
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !147
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !147
  store i64 0, ptr %field19, align 8, !dbg !147
  br label %merge, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !147
  %catalog20 = load ptr, ptr %catalog, align 8, !dbg !147
  %v.i6421 = ptrtoint ptr %catalog20 to i64, !dbg !147
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !147
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !147
  %version = load i64, ptr %field23, align 8, !dbg !147
  %call24 = call i64 @len(i64 %version), !dbg !147
  %eq25 = icmp eq i64 %call24, 0, !dbg !147
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !147
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !147
  br i1 %cond27, label %then28, label %else29, !dbg !147

then28:                                           ; preds = %merge
  %result31 = load ptr, ptr %result, align 8, !dbg !147
  %v.i6432 = ptrtoint ptr %result31 to i64, !dbg !147
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !147
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !147
  %errors35 = load i64, ptr %field34, align 8, !dbg !147
  %call36 = call i64 @List.push(i64 %errors35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !147
  %result37 = load ptr, ptr %result, align 8, !dbg !148
  %v.i6438 = ptrtoint ptr %result37 to i64, !dbg !148
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !148
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !148
  %error_count41 = load i64, ptr %field40, align 8, !dbg !148
  %add42 = add i64 %error_count41, 1, !dbg !148
  %result43 = load ptr, ptr %result, align 8, !dbg !148
  %v.i6444 = ptrtoint ptr %result43 to i64, !dbg !148
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !148
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !148
  store i64 %add42, ptr %field46, align 8, !dbg !148
  %result47 = load ptr, ptr %result, align 8, !dbg !149
  %v.i6448 = ptrtoint ptr %result47 to i64, !dbg !149
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !149
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !149
  store i64 0, ptr %field50, align 8, !dbg !149
  br label %merge30, !dbg !149

else29:                                           ; preds = %merge
  br label %merge30, !dbg !149

merge30:                                          ; preds = %else29, %then28
  %ifval51 = phi i64 [ 0, %then28 ], [ 0, %else29 ], !dbg !149
  %i = alloca i64, align 8, !dbg !150
  store i64 0, ptr %i, align 8, !dbg !150
    #dbg_declare(ptr %i, !141, !DIExpression(), !151)
  br label %while.cond, !dbg !152

while.cond:                                       ; preds = %while.end140, %merge30
  %i52 = load i64, ptr %i, align 8, !dbg !152
  %catalog53 = load ptr, ptr %catalog, align 8, !dbg !152
  %v.i6454 = ptrtoint ptr %catalog53 to i64, !dbg !152
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !152
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !152
  %packages = load i64, ptr %field56, align 8, !dbg !152
  %call57 = call i64 @List.len(i64 %packages), !dbg !152
  %lt = icmp slt i64 %i52, %call57, !dbg !152
  %lt.i64 = zext i1 %lt to i64, !dbg !152
  %cond58 = trunc i64 %lt.i64 to i1, !dbg !152
  br i1 %cond58, label %while.body, label %while.end, !dbg !152

while.body:                                       ; preds = %while.cond
  %catalog59 = load ptr, ptr %catalog, align 8, !dbg !152
  %v.i6460 = ptrtoint ptr %catalog59 to i64, !dbg !152
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !152
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 3, !dbg !152
  %packages63 = load i64, ptr %field62, align 8, !dbg !152
  %i64 = load i64, ptr %i, align 8, !dbg !152
  %idx = call i64 @List.__index(i64 %packages63, i64 %i64), !dbg !152
  %call65 = call i64 @List.len(i64 %idx), !dbg !152
  %eq66 = icmp eq i64 %call65, 0, !dbg !152
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !152
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !152
  br i1 %cond68, label %then69, label %else70, !dbg !152

while.end:                                        ; preds = %while.cond
  %result197 = load ptr, ptr %result, align 8, !dbg !153
  %v.i64198 = ptrtoint ptr %result197 to i64, !dbg !153
  %ret.ptr = inttoptr i64 %v.i64198 to ptr, !dbg !153
  ret ptr %ret.ptr, !dbg !153

then69:                                           ; preds = %while.body
  %result72 = load ptr, ptr %result, align 8, !dbg !152
  %v.i6473 = ptrtoint ptr %result72 to i64, !dbg !152
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !152
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !152
  %errors76 = load i64, ptr %field75, align 8, !dbg !152
  %i77 = load i64, ptr %i, align 8, !dbg !152
  %istr = call ptr @__vela_i64_to_string(i64 %i77), !dbg !152
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !152
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !152
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !152
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !152
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !152
  %call80 = call i64 @List.push(i64 %errors76, i64 %concat.i6479), !dbg !152
  %result81 = load ptr, ptr %result, align 8, !dbg !154
  %v.i6482 = ptrtoint ptr %result81 to i64, !dbg !154
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !154
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !154
  %error_count85 = load i64, ptr %field84, align 8, !dbg !154
  %add86 = add i64 %error_count85, 1, !dbg !154
  %result87 = load ptr, ptr %result, align 8, !dbg !154
  %v.i6488 = ptrtoint ptr %result87 to i64, !dbg !154
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !154
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 1, !dbg !154
  store i64 %add86, ptr %field90, align 8, !dbg !154
  %result91 = load ptr, ptr %result, align 8, !dbg !155
  %v.i6492 = ptrtoint ptr %result91 to i64, !dbg !155
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !155
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 0, !dbg !155
  store i64 0, ptr %field94, align 8, !dbg !155
  br label %merge71, !dbg !155

else70:                                           ; preds = %while.body
  br label %merge71, !dbg !155

merge71:                                          ; preds = %else70, %then69
  %ifval95 = phi i64 [ 0, %then69 ], [ 0, %else70 ], !dbg !155
  %catalog96 = load ptr, ptr %catalog, align 8, !dbg !156
  %v.i6497 = ptrtoint ptr %catalog96 to i64, !dbg !156
  %s.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !156
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 4, !dbg !156
  %pkg_versions = load i64, ptr %field99, align 8, !dbg !156
  %i100 = load i64, ptr %i, align 8, !dbg !156
  %idx101 = call i64 @List.__index(i64 %pkg_versions, i64 %i100), !dbg !156
  %a.ptr = inttoptr i64 %idx101 to ptr, !dbg !156
  %call102 = call ptr @bom_validate_entry_version(ptr %a.ptr), !dbg !156
  %r.nat103 = ptrtoint ptr %call102 to i64, !dbg !156
  %ver_err = alloca i64, align 8, !dbg !156
  store i64 %r.nat103, ptr %ver_err, align 8, !dbg !156
    #dbg_declare(ptr %ver_err, !142, !DIExpression(), !157)
  %call104 = call i64 @len(i64 %r.nat103), !dbg !156
  %gt = icmp sgt i64 %call104, 0, !dbg !156
  %gt.i64 = zext i1 %gt to i64, !dbg !156
  %cond105 = trunc i64 %gt.i64 to i1, !dbg !156
  br i1 %cond105, label %then106, label %else107, !dbg !156

then106:                                          ; preds = %merge71
  %result109 = load ptr, ptr %result, align 8, !dbg !156
  %v.i64110 = ptrtoint ptr %result109 to i64, !dbg !156
  %s.ptr111 = inttoptr i64 %v.i64110 to ptr, !dbg !156
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 2, !dbg !156
  %errors113 = load i64, ptr %field112, align 8, !dbg !156
  %concat114 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !156
  %concat.i64115 = ptrtoint ptr %concat114 to i64, !dbg !156
  %concat116 = call ptr @__vela_string_concat(i64 %concat.i64115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !156
  %concat.i64117 = ptrtoint ptr %concat116 to i64, !dbg !156
  %concat118 = call ptr @__vela_string_concat(i64 %concat.i64117, i64 %r.nat103), !dbg !156
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !156
  %call120 = call i64 @List.push(i64 %errors113, i64 %concat.i64119), !dbg !156
  %result121 = load ptr, ptr %result, align 8, !dbg !158
  %v.i64122 = ptrtoint ptr %result121 to i64, !dbg !158
  %s.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !158
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 1, !dbg !158
  %error_count125 = load i64, ptr %field124, align 8, !dbg !158
  %add126 = add i64 %error_count125, 1, !dbg !158
  %result127 = load ptr, ptr %result, align 8, !dbg !158
  %v.i64128 = ptrtoint ptr %result127 to i64, !dbg !158
  %s.ptr129 = inttoptr i64 %v.i64128 to ptr, !dbg !158
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 1, !dbg !158
  store i64 %add126, ptr %field130, align 8, !dbg !158
  %result131 = load ptr, ptr %result, align 8, !dbg !159
  %v.i64132 = ptrtoint ptr %result131 to i64, !dbg !159
  %s.ptr133 = inttoptr i64 %v.i64132 to ptr, !dbg !159
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 0, !dbg !159
  store i64 0, ptr %field134, align 8, !dbg !159
  br label %merge108, !dbg !159

else107:                                          ; preds = %merge71
  br label %merge108, !dbg !159

merge108:                                         ; preds = %else107, %then106
  %ifval135 = phi i64 [ 0, %then106 ], [ 0, %else107 ], !dbg !159
  %j = alloca i64, align 8, !dbg !160
  %i136 = load i64, ptr %i, align 8, !dbg !160
  %add137 = add i64 %i136, 1, !dbg !160
  store i64 %add137, ptr %j, align 8, !dbg !160
    #dbg_declare(ptr %j, !143, !DIExpression(), !161)
  br label %while.cond138, !dbg !162

while.cond138:                                    ; preds = %merge170, %merge108
  %j141 = load i64, ptr %j, align 8, !dbg !162
  %catalog142 = load ptr, ptr %catalog, align 8, !dbg !162
  %v.i64143 = ptrtoint ptr %catalog142 to i64, !dbg !162
  %s.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !162
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 3, !dbg !162
  %packages146 = load i64, ptr %field145, align 8, !dbg !162
  %call147 = call i64 @List.len(i64 %packages146), !dbg !162
  %lt148 = icmp slt i64 %j141, %call147, !dbg !162
  %lt.i64149 = zext i1 %lt148 to i64, !dbg !162
  %cond150 = trunc i64 %lt.i64149 to i1, !dbg !162
  br i1 %cond150, label %while.body139, label %while.end140, !dbg !162

while.body139:                                    ; preds = %while.cond138
  %catalog151 = load ptr, ptr %catalog, align 8, !dbg !162
  %v.i64152 = ptrtoint ptr %catalog151 to i64, !dbg !162
  %s.ptr153 = inttoptr i64 %v.i64152 to ptr, !dbg !162
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 3, !dbg !162
  %packages155 = load i64, ptr %field154, align 8, !dbg !162
  %i156 = load i64, ptr %i, align 8, !dbg !162
  %idx157 = call i64 @List.__index(i64 %packages155, i64 %i156), !dbg !162
  %catalog158 = load ptr, ptr %catalog, align 8, !dbg !162
  %v.i64159 = ptrtoint ptr %catalog158 to i64, !dbg !162
  %s.ptr160 = inttoptr i64 %v.i64159 to ptr, !dbg !162
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 3, !dbg !162
  %packages162 = load i64, ptr %field161, align 8, !dbg !162
  %j163 = load i64, ptr %j, align 8, !dbg !162
  %idx164 = call i64 @List.__index(i64 %packages162, i64 %j163), !dbg !162
  %eq165 = icmp eq i64 %idx157, %idx164, !dbg !162
  %eq.i64166 = zext i1 %eq165 to i64, !dbg !162
  %cond167 = trunc i64 %eq.i64166 to i1, !dbg !162
  br i1 %cond167, label %then168, label %else169, !dbg !162

while.end140:                                     ; preds = %while.cond138
  %i195 = load i64, ptr %i, align 8, !dbg !163
  %add196 = add i64 %i195, 1, !dbg !163
  store i64 %add196, ptr %i, align 8, !dbg !163
  br label %while.cond, !dbg !163

then168:                                          ; preds = %while.body139
  %result171 = load ptr, ptr %result, align 8, !dbg !162
  %v.i64172 = ptrtoint ptr %result171 to i64, !dbg !162
  %s.ptr173 = inttoptr i64 %v.i64172 to ptr, !dbg !162
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 3, !dbg !162
  %warnings = load i64, ptr %field174, align 8, !dbg !162
  %concat175 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !162
  %concat.i64176 = ptrtoint ptr %concat175 to i64, !dbg !162
  %call177 = call i64 @List.push(i64 %warnings, i64 %concat.i64176), !dbg !162
  %result178 = load ptr, ptr %result, align 8, !dbg !164
  %v.i64179 = ptrtoint ptr %result178 to i64, !dbg !164
  %s.ptr180 = inttoptr i64 %v.i64179 to ptr, !dbg !164
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 1, !dbg !164
  %error_count182 = load i64, ptr %field181, align 8, !dbg !164
  %add183 = add i64 %error_count182, 1, !dbg !164
  %result184 = load ptr, ptr %result, align 8, !dbg !164
  %v.i64185 = ptrtoint ptr %result184 to i64, !dbg !164
  %s.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !164
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 1, !dbg !164
  store i64 %add183, ptr %field187, align 8, !dbg !164
  %result188 = load ptr, ptr %result, align 8, !dbg !165
  %v.i64189 = ptrtoint ptr %result188 to i64, !dbg !165
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !165
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 0, !dbg !165
  store i64 0, ptr %field191, align 8, !dbg !165
  br label %merge170, !dbg !165

else169:                                          ; preds = %while.body139
  br label %merge170, !dbg !165

merge170:                                         ; preds = %else169, %then168
  %ifval192 = phi i64 [ 0, %then168 ], [ 0, %else169 ], !dbg !165
  %j193 = load i64, ptr %j, align 8, !dbg !166
  %add194 = add i64 %j193, 1, !dbg !166
  store i64 %add194, ptr %j, align 8, !dbg !166
  br label %while.cond138, !dbg !166
}

declare ptr @__vela_i64_to_string(i64)

define ptr @bom_merge_catalogs(ptr %0, ptr %1) !dbg !167 {
entry:
  %a = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %a, align 8, !dbg !153
  %b = alloca ptr, align 8, !dbg !153
  store ptr %1, ptr %b, align 8, !dbg !153
  %merged = alloca ptr, align 8, !dbg !176
  %a1 = load ptr, ptr %a, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !176
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !176
  %name = load i64, ptr %field, align 8, !dbg !176
  %a2 = load ptr, ptr %a, align 8, !dbg !176
  %v.i643 = ptrtoint ptr %a2 to i64, !dbg !176
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !176
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !176
  %version = load i64, ptr %field5, align 8, !dbg !176
  %a.ptr = inttoptr i64 %name to ptr, !dbg !176
  %a.ptr6 = inttoptr i64 %version to ptr, !dbg !176
  %call = call ptr @bom_create_catalog(ptr %a.ptr, ptr %a.ptr6), !dbg !176
  %r.nat = ptrtoint ptr %call to i64, !dbg !176
  store i64 %r.nat, ptr %merged, align 8, !dbg !176
    #dbg_declare(ptr %merged, !169, !DIExpression(), !177)
  %a7 = load ptr, ptr %a, align 8, !dbg !176
  %v.i648 = ptrtoint ptr %a7 to i64, !dbg !176
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !176
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !176
  %enforced = load i64, ptr %field10, align 8, !dbg !176
  %cond = trunc i64 %enforced to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %merged11 = load ptr, ptr %merged, align 8, !dbg !178
  %v.i6412 = ptrtoint ptr %merged11 to i64, !dbg !178
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !178
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !178
  store i64 1, ptr %field14, align 8, !dbg !178
  br label %merge, !dbg !178

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !178
  %b15 = load ptr, ptr %b, align 8, !dbg !178
  %v.i6416 = ptrtoint ptr %b15 to i64, !dbg !178
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !178
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !178
  %enforced19 = load i64, ptr %field18, align 8, !dbg !178
  %cond20 = trunc i64 %enforced19 to i1, !dbg !178
  br i1 %cond20, label %then21, label %else22, !dbg !178

then21:                                           ; preds = %merge
  %merged24 = load ptr, ptr %merged, align 8, !dbg !179
  %v.i6425 = ptrtoint ptr %merged24 to i64, !dbg !179
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !179
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !179
  store i64 1, ptr %field27, align 8, !dbg !179
  br label %merge23, !dbg !179

else22:                                           ; preds = %merge
  br label %merge23, !dbg !179

merge23:                                          ; preds = %else22, %then21
  %ifval28 = phi i64 [ 1, %then21 ], [ 0, %else22 ], !dbg !179
  %i = alloca i64, align 8, !dbg !180
  store i64 0, ptr %i, align 8, !dbg !180
    #dbg_declare(ptr %i, !170, !DIExpression(), !181)
  br label %while.cond, !dbg !182

while.cond:                                       ; preds = %merge115, %merge23
  %i29 = load i64, ptr %i, align 8, !dbg !182
  %a30 = load ptr, ptr %a, align 8, !dbg !182
  %v.i6431 = ptrtoint ptr %a30 to i64, !dbg !182
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !182
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !182
  %packages = load i64, ptr %field33, align 8, !dbg !182
  %call34 = call i64 @List.len(i64 %packages), !dbg !182
  %lt = icmp slt i64 %i29, %call34, !dbg !182
  %lt.i64 = zext i1 %lt to i64, !dbg !182
  %cond35 = trunc i64 %lt.i64 to i1, !dbg !182
  br i1 %cond35, label %while.body, label %while.end, !dbg !182

while.body:                                       ; preds = %while.cond
  %overridden = alloca i64, align 8, !dbg !183
  store i64 0, ptr %overridden, align 8, !dbg !183
    #dbg_declare(ptr %overridden, !171, !DIExpression(), !184)
  %j = alloca i64, align 8, !dbg !185
  store i64 0, ptr %j, align 8, !dbg !185
    #dbg_declare(ptr %j, !172, !DIExpression(), !186)
  br label %while.cond36, !dbg !187

while.end:                                        ; preds = %while.cond
  %k = alloca i64, align 8, !dbg !188
  store i64 0, ptr %k, align 8, !dbg !188
    #dbg_declare(ptr %k, !173, !DIExpression(), !189)
  br label %while.cond158, !dbg !190

while.cond36:                                     ; preds = %merge65, %while.body
  %j39 = load i64, ptr %j, align 8, !dbg !187
  %b40 = load ptr, ptr %b, align 8, !dbg !187
  %v.i6441 = ptrtoint ptr %b40 to i64, !dbg !187
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !187
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !187
  %packages44 = load i64, ptr %field43, align 8, !dbg !187
  %call45 = call i64 @List.len(i64 %packages44), !dbg !187
  %lt46 = icmp slt i64 %j39, %call45, !dbg !187
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !187
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !187
  br i1 %cond48, label %while.body37, label %while.end38, !dbg !187

while.body37:                                     ; preds = %while.cond36
  %a49 = load ptr, ptr %a, align 8, !dbg !187
  %v.i6450 = ptrtoint ptr %a49 to i64, !dbg !187
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !187
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !187
  %packages53 = load i64, ptr %field52, align 8, !dbg !187
  %i54 = load i64, ptr %i, align 8, !dbg !187
  %idx = call i64 @List.__index(i64 %packages53, i64 %i54), !dbg !187
  %b55 = load ptr, ptr %b, align 8, !dbg !187
  %v.i6456 = ptrtoint ptr %b55 to i64, !dbg !187
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !187
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 3, !dbg !187
  %packages59 = load i64, ptr %field58, align 8, !dbg !187
  %j60 = load i64, ptr %j, align 8, !dbg !187
  %idx61 = call i64 @List.__index(i64 %packages59, i64 %j60), !dbg !187
  %eq = icmp eq i64 %idx, %idx61, !dbg !187
  %eq.i64 = zext i1 %eq to i64, !dbg !187
  %cond62 = trunc i64 %eq.i64 to i1, !dbg !187
  br i1 %cond62, label %then63, label %else64, !dbg !187

while.end38:                                      ; preds = %while.cond36
  %overridden111 = load i64, ptr %overridden, align 8, !dbg !191
  %not.cmp = icmp eq i64 %overridden111, 0, !dbg !191
  %not = zext i1 %not.cmp to i64, !dbg !191
  %cond112 = trunc i64 %not to i1, !dbg !191
  br i1 %cond112, label %then113, label %else114, !dbg !191

then63:                                           ; preds = %while.body37
  %merged66 = load ptr, ptr %merged, align 8, !dbg !187
  %v.i6467 = ptrtoint ptr %merged66 to i64, !dbg !187
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !187
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !187
  %packages70 = load i64, ptr %field69, align 8, !dbg !187
  %b71 = load ptr, ptr %b, align 8, !dbg !187
  %v.i6472 = ptrtoint ptr %b71 to i64, !dbg !187
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !187
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 3, !dbg !187
  %packages75 = load i64, ptr %field74, align 8, !dbg !187
  %j76 = load i64, ptr %j, align 8, !dbg !187
  %idx77 = call i64 @List.__index(i64 %packages75, i64 %j76), !dbg !187
  %call78 = call i64 @List.push(i64 %packages70, i64 %idx77), !dbg !187
  %merged79 = load ptr, ptr %merged, align 8, !dbg !187
  %v.i6480 = ptrtoint ptr %merged79 to i64, !dbg !187
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !187
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 4, !dbg !187
  %pkg_versions = load i64, ptr %field82, align 8, !dbg !187
  %b83 = load ptr, ptr %b, align 8, !dbg !187
  %v.i6484 = ptrtoint ptr %b83 to i64, !dbg !187
  %s.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !187
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 4, !dbg !187
  %pkg_versions87 = load i64, ptr %field86, align 8, !dbg !187
  %j88 = load i64, ptr %j, align 8, !dbg !187
  %idx89 = call i64 @List.__index(i64 %pkg_versions87, i64 %j88), !dbg !187
  %call90 = call i64 @List.push(i64 %pkg_versions, i64 %idx89), !dbg !187
  %merged91 = load ptr, ptr %merged, align 8, !dbg !187
  %v.i6492 = ptrtoint ptr %merged91 to i64, !dbg !187
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !187
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 5, !dbg !187
  %pkg_enforced = load i64, ptr %field94, align 8, !dbg !187
  %b95 = load ptr, ptr %b, align 8, !dbg !187
  %v.i6496 = ptrtoint ptr %b95 to i64, !dbg !187
  %s.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !187
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 5, !dbg !187
  %pkg_enforced99 = load i64, ptr %field98, align 8, !dbg !187
  %j100 = load i64, ptr %j, align 8, !dbg !187
  %idx101 = call i64 @List.__index(i64 %pkg_enforced99, i64 %j100), !dbg !187
  %call102 = call i64 @List.push(i64 %pkg_enforced, i64 %idx101), !dbg !187
  store i64 1, ptr %overridden, align 8, !dbg !192
  %b103 = load ptr, ptr %b, align 8, !dbg !193
  %v.i64104 = ptrtoint ptr %b103 to i64, !dbg !193
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !193
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 3, !dbg !193
  %packages107 = load i64, ptr %field106, align 8, !dbg !193
  %call108 = call i64 @List.len(i64 %packages107), !dbg !193
  store i64 %call108, ptr %j, align 8, !dbg !193
  br label %merge65, !dbg !193

else64:                                           ; preds = %while.body37
  br label %merge65, !dbg !193

merge65:                                          ; preds = %else64, %then63
  %ifval109 = phi i64 [ %call108, %then63 ], [ 0, %else64 ], !dbg !193
  %j110 = load i64, ptr %j, align 8, !dbg !191
  %add = add i64 %j110, 1, !dbg !191
  store i64 %add, ptr %j, align 8, !dbg !191
  br label %while.cond36, !dbg !191

then113:                                          ; preds = %while.end38
  %merged116 = load ptr, ptr %merged, align 8, !dbg !191
  %v.i64117 = ptrtoint ptr %merged116 to i64, !dbg !191
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !191
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 3, !dbg !191
  %packages120 = load i64, ptr %field119, align 8, !dbg !191
  %a121 = load ptr, ptr %a, align 8, !dbg !191
  %v.i64122 = ptrtoint ptr %a121 to i64, !dbg !191
  %s.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !191
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 3, !dbg !191
  %packages125 = load i64, ptr %field124, align 8, !dbg !191
  %i126 = load i64, ptr %i, align 8, !dbg !191
  %idx127 = call i64 @List.__index(i64 %packages125, i64 %i126), !dbg !191
  %call128 = call i64 @List.push(i64 %packages120, i64 %idx127), !dbg !191
  %merged129 = load ptr, ptr %merged, align 8, !dbg !191
  %v.i64130 = ptrtoint ptr %merged129 to i64, !dbg !191
  %s.ptr131 = inttoptr i64 %v.i64130 to ptr, !dbg !191
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 4, !dbg !191
  %pkg_versions133 = load i64, ptr %field132, align 8, !dbg !191
  %a134 = load ptr, ptr %a, align 8, !dbg !191
  %v.i64135 = ptrtoint ptr %a134 to i64, !dbg !191
  %s.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !191
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 4, !dbg !191
  %pkg_versions138 = load i64, ptr %field137, align 8, !dbg !191
  %i139 = load i64, ptr %i, align 8, !dbg !191
  %idx140 = call i64 @List.__index(i64 %pkg_versions138, i64 %i139), !dbg !191
  %call141 = call i64 @List.push(i64 %pkg_versions133, i64 %idx140), !dbg !191
  %merged142 = load ptr, ptr %merged, align 8, !dbg !191
  %v.i64143 = ptrtoint ptr %merged142 to i64, !dbg !191
  %s.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !191
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 5, !dbg !191
  %pkg_enforced146 = load i64, ptr %field145, align 8, !dbg !191
  %a147 = load ptr, ptr %a, align 8, !dbg !191
  %v.i64148 = ptrtoint ptr %a147 to i64, !dbg !191
  %s.ptr149 = inttoptr i64 %v.i64148 to ptr, !dbg !191
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 5, !dbg !191
  %pkg_enforced151 = load i64, ptr %field150, align 8, !dbg !191
  %i152 = load i64, ptr %i, align 8, !dbg !191
  %idx153 = call i64 @List.__index(i64 %pkg_enforced151, i64 %i152), !dbg !191
  %call154 = call i64 @List.push(i64 %pkg_enforced146, i64 %idx153), !dbg !191
  br label %merge115, !dbg !191

else114:                                          ; preds = %while.end38
  br label %merge115, !dbg !191

merge115:                                         ; preds = %else114, %then113
  %ifval155 = phi i64 [ %call154, %then113 ], [ 0, %else114 ], !dbg !191
  %i156 = load i64, ptr %i, align 8, !dbg !194
  %add157 = add i64 %i156, 1, !dbg !194
  store i64 %add157, ptr %i, align 8, !dbg !194
  br label %while.cond, !dbg !194

while.cond158:                                    ; preds = %merge219, %while.end
  %k161 = load i64, ptr %k, align 8, !dbg !190
  %b162 = load ptr, ptr %b, align 8, !dbg !190
  %v.i64163 = ptrtoint ptr %b162 to i64, !dbg !190
  %s.ptr164 = inttoptr i64 %v.i64163 to ptr, !dbg !190
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 3, !dbg !190
  %packages166 = load i64, ptr %field165, align 8, !dbg !190
  %call167 = call i64 @List.len(i64 %packages166), !dbg !190
  %lt168 = icmp slt i64 %k161, %call167, !dbg !190
  %lt.i64169 = zext i1 %lt168 to i64, !dbg !190
  %cond170 = trunc i64 %lt.i64169 to i1, !dbg !190
  br i1 %cond170, label %while.body159, label %while.end160, !dbg !190

while.body159:                                    ; preds = %while.cond158
  %found = alloca i64, align 8, !dbg !195
  store i64 0, ptr %found, align 8, !dbg !195
    #dbg_declare(ptr %found, !174, !DIExpression(), !196)
  %m = alloca i64, align 8, !dbg !197
  store i64 0, ptr %m, align 8, !dbg !197
    #dbg_declare(ptr %m, !175, !DIExpression(), !198)
  br label %while.cond171, !dbg !199

while.end160:                                     ; preds = %while.cond158
  %merged262 = load ptr, ptr %merged, align 8, !dbg !200
  %v.i64263 = ptrtoint ptr %merged262 to i64, !dbg !200
  %ret.ptr = inttoptr i64 %v.i64263 to ptr, !dbg !200
  ret ptr %ret.ptr, !dbg !200

while.cond171:                                    ; preds = %merge203, %while.body159
  %m174 = load i64, ptr %m, align 8, !dbg !199
  %a175 = load ptr, ptr %a, align 8, !dbg !199
  %v.i64176 = ptrtoint ptr %a175 to i64, !dbg !199
  %s.ptr177 = inttoptr i64 %v.i64176 to ptr, !dbg !199
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 3, !dbg !199
  %packages179 = load i64, ptr %field178, align 8, !dbg !199
  %call180 = call i64 @List.len(i64 %packages179), !dbg !199
  %lt181 = icmp slt i64 %m174, %call180, !dbg !199
  %lt.i64182 = zext i1 %lt181 to i64, !dbg !199
  %cond183 = trunc i64 %lt.i64182 to i1, !dbg !199
  br i1 %cond183, label %while.body172, label %while.end173, !dbg !199

while.body172:                                    ; preds = %while.cond171
  %a184 = load ptr, ptr %a, align 8, !dbg !199
  %v.i64185 = ptrtoint ptr %a184 to i64, !dbg !199
  %s.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !199
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 3, !dbg !199
  %packages188 = load i64, ptr %field187, align 8, !dbg !199
  %m189 = load i64, ptr %m, align 8, !dbg !199
  %idx190 = call i64 @List.__index(i64 %packages188, i64 %m189), !dbg !199
  %b191 = load ptr, ptr %b, align 8, !dbg !199
  %v.i64192 = ptrtoint ptr %b191 to i64, !dbg !199
  %s.ptr193 = inttoptr i64 %v.i64192 to ptr, !dbg !199
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr193, i32 0, i32 3, !dbg !199
  %packages195 = load i64, ptr %field194, align 8, !dbg !199
  %k196 = load i64, ptr %k, align 8, !dbg !199
  %idx197 = call i64 @List.__index(i64 %packages195, i64 %k196), !dbg !199
  %eq198 = icmp eq i64 %idx190, %idx197, !dbg !199
  %eq.i64199 = zext i1 %eq198 to i64, !dbg !199
  %cond200 = trunc i64 %eq.i64199 to i1, !dbg !199
  br i1 %cond200, label %then201, label %else202, !dbg !199

while.end173:                                     ; preds = %while.cond171
  %found213 = load i64, ptr %found, align 8, !dbg !201
  %not.cmp214 = icmp eq i64 %found213, 0, !dbg !201
  %not215 = zext i1 %not.cmp214 to i64, !dbg !201
  %cond216 = trunc i64 %not215 to i1, !dbg !201
  br i1 %cond216, label %then217, label %else218, !dbg !201

then201:                                          ; preds = %while.body172
  store i64 1, ptr %found, align 8, !dbg !202
  %a204 = load ptr, ptr %a, align 8, !dbg !203
  %v.i64205 = ptrtoint ptr %a204 to i64, !dbg !203
  %s.ptr206 = inttoptr i64 %v.i64205 to ptr, !dbg !203
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 3, !dbg !203
  %packages208 = load i64, ptr %field207, align 8, !dbg !203
  %call209 = call i64 @List.len(i64 %packages208), !dbg !203
  store i64 %call209, ptr %m, align 8, !dbg !203
  br label %merge203, !dbg !203

else202:                                          ; preds = %while.body172
  br label %merge203, !dbg !203

merge203:                                         ; preds = %else202, %then201
  %ifval210 = phi i64 [ %call209, %then201 ], [ 0, %else202 ], !dbg !203
  %m211 = load i64, ptr %m, align 8, !dbg !201
  %add212 = add i64 %m211, 1, !dbg !201
  store i64 %add212, ptr %m, align 8, !dbg !201
  br label %while.cond171, !dbg !201

then217:                                          ; preds = %while.end173
  %merged220 = load ptr, ptr %merged, align 8, !dbg !201
  %v.i64221 = ptrtoint ptr %merged220 to i64, !dbg !201
  %s.ptr222 = inttoptr i64 %v.i64221 to ptr, !dbg !201
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr222, i32 0, i32 3, !dbg !201
  %packages224 = load i64, ptr %field223, align 8, !dbg !201
  %b225 = load ptr, ptr %b, align 8, !dbg !201
  %v.i64226 = ptrtoint ptr %b225 to i64, !dbg !201
  %s.ptr227 = inttoptr i64 %v.i64226 to ptr, !dbg !201
  %field228 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr227, i32 0, i32 3, !dbg !201
  %packages229 = load i64, ptr %field228, align 8, !dbg !201
  %k230 = load i64, ptr %k, align 8, !dbg !201
  %idx231 = call i64 @List.__index(i64 %packages229, i64 %k230), !dbg !201
  %call232 = call i64 @List.push(i64 %packages224, i64 %idx231), !dbg !201
  %merged233 = load ptr, ptr %merged, align 8, !dbg !201
  %v.i64234 = ptrtoint ptr %merged233 to i64, !dbg !201
  %s.ptr235 = inttoptr i64 %v.i64234 to ptr, !dbg !201
  %field236 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr235, i32 0, i32 4, !dbg !201
  %pkg_versions237 = load i64, ptr %field236, align 8, !dbg !201
  %b238 = load ptr, ptr %b, align 8, !dbg !201
  %v.i64239 = ptrtoint ptr %b238 to i64, !dbg !201
  %s.ptr240 = inttoptr i64 %v.i64239 to ptr, !dbg !201
  %field241 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr240, i32 0, i32 4, !dbg !201
  %pkg_versions242 = load i64, ptr %field241, align 8, !dbg !201
  %k243 = load i64, ptr %k, align 8, !dbg !201
  %idx244 = call i64 @List.__index(i64 %pkg_versions242, i64 %k243), !dbg !201
  %call245 = call i64 @List.push(i64 %pkg_versions237, i64 %idx244), !dbg !201
  %merged246 = load ptr, ptr %merged, align 8, !dbg !201
  %v.i64247 = ptrtoint ptr %merged246 to i64, !dbg !201
  %s.ptr248 = inttoptr i64 %v.i64247 to ptr, !dbg !201
  %field249 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr248, i32 0, i32 5, !dbg !201
  %pkg_enforced250 = load i64, ptr %field249, align 8, !dbg !201
  %b251 = load ptr, ptr %b, align 8, !dbg !201
  %v.i64252 = ptrtoint ptr %b251 to i64, !dbg !201
  %s.ptr253 = inttoptr i64 %v.i64252 to ptr, !dbg !201
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 5, !dbg !201
  %pkg_enforced255 = load i64, ptr %field254, align 8, !dbg !201
  %k256 = load i64, ptr %k, align 8, !dbg !201
  %idx257 = call i64 @List.__index(i64 %pkg_enforced255, i64 %k256), !dbg !201
  %call258 = call i64 @List.push(i64 %pkg_enforced250, i64 %idx257), !dbg !201
  br label %merge219, !dbg !201

else218:                                          ; preds = %while.end173
  br label %merge219, !dbg !201

merge219:                                         ; preds = %else218, %then217
  %ifval259 = phi i64 [ %call258, %then217 ], [ 0, %else218 ], !dbg !201
  %k260 = load i64, ptr %k, align 8, !dbg !204
  %add261 = add i64 %k260, 1, !dbg !204
  store i64 %add261, ptr %k, align 8, !dbg !204
  br label %while.cond158, !dbg !204
}

define ptr @bom_format_text(ptr %0) !dbg !205 {
entry:
  %catalog = alloca ptr, align 8, !dbg !200
  store ptr %0, ptr %catalog, align 8, !dbg !200
  %out = alloca ptr, align 8, !dbg !210
  %catalog1 = load ptr, ptr %catalog, align 8, !dbg !210
  %field = call i64 @VersionCatalog.__field_get_name(ptr %catalog1), !dbg !210
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %field), !dbg !210
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !210
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !210
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !210
  %catalog4 = load ptr, ptr %catalog, align 8, !dbg !210
  %field5 = call i64 @VersionCatalog.__field_get_version(ptr %catalog4), !dbg !210
  %istr = call ptr @__vela_i64_to_string(i64 %field5), !dbg !210
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !210
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i64), !dbg !210
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !210
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !210
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !210
  store i64 %concat.i649, ptr %out, align 8, !dbg !210
    #dbg_declare(ptr %out, !207, !DIExpression(), !211)
  %catalog10 = load ptr, ptr %catalog, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %catalog10 to i64, !dbg !210
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !210
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !210
  %enforced = load i64, ptr %field11, align 8, !dbg !210
  %cond = trunc i64 %enforced to i1, !dbg !210
  br i1 %cond, label %then, label %else, !dbg !210

then:                                             ; preds = %entry
  %out12 = load ptr, ptr %out, align 8, !dbg !212
  %concat13 = call ptr @__vela_string_concat(ptr %out12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !212
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !212
  store i64 %concat.i6414, ptr %out, align 8, !dbg !212
  br label %merge, !dbg !212

else:                                             ; preds = %entry
  %out15 = load ptr, ptr %out, align 8, !dbg !213
  %concat16 = call ptr @__vela_string_concat(ptr %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !213
  store i64 %concat.i6417, ptr %out, align 8, !dbg !213
  br label %merge, !dbg !213

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6414, %then ], [ %concat.i6417, %else ], !dbg !213
  %out18 = load ptr, ptr %out, align 8, !dbg !214
  %concat19 = call ptr @__vela_string_concat(ptr %out18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !214
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !214
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !214
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !214
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !214
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !214
  store i64 %concat.i6424, ptr %out, align 8, !dbg !214
  %i = alloca i64, align 8, !dbg !215
  store i64 0, ptr %i, align 8, !dbg !215
    #dbg_declare(ptr %i, !208, !DIExpression(), !216)
  br label %while.cond, !dbg !217

while.cond:                                       ; preds = %merge39, %merge
  %i25 = load i64, ptr %i, align 8, !dbg !217
  %catalog26 = load ptr, ptr %catalog, align 8, !dbg !217
  %v.i6427 = ptrtoint ptr %catalog26 to i64, !dbg !217
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !217
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !217
  %packages = load i64, ptr %field29, align 8, !dbg !217
  %call = call i64 @List.len(i64 %packages), !dbg !217
  %lt = icmp slt i64 %i25, %call, !dbg !217
  %lt.i64 = zext i1 %lt to i64, !dbg !217
  %cond30 = trunc i64 %lt.i64 to i1, !dbg !217
  br i1 %cond30, label %while.body, label %while.end, !dbg !217

while.body:                                       ; preds = %while.cond
  %strength = alloca ptr, align 8, !dbg !218
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %strength, align 8, !dbg !218
    #dbg_declare(ptr %strength, !209, !DIExpression(), !219)
  %catalog31 = load ptr, ptr %catalog, align 8, !dbg !218
  %v.i6432 = ptrtoint ptr %catalog31 to i64, !dbg !218
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !218
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 5, !dbg !218
  %pkg_enforced = load i64, ptr %field34, align 8, !dbg !218
  %i35 = load i64, ptr %i, align 8, !dbg !218
  %idx = call i64 @List.__index(i64 %pkg_enforced, i64 %i35), !dbg !218
  %eq = icmp eq i64 %idx, 1, !dbg !218
  %eq.i64 = zext i1 %eq to i64, !dbg !218
  %cond36 = trunc i64 %eq.i64 to i1, !dbg !218
  br i1 %cond36, label %then37, label %else38, !dbg !218

while.end:                                        ; preds = %while.cond
  %out58 = load ptr, ptr %out, align 8, !dbg !220
  %v.i6459 = ptrtoint ptr %out58 to i64, !dbg !220
  %ret.ptr = inttoptr i64 %v.i6459 to ptr, !dbg !220
  ret ptr %ret.ptr, !dbg !220

then37:                                           ; preds = %while.body
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %strength, align 8, !dbg !221
  br label %merge39, !dbg !221

else38:                                           ; preds = %while.body
  br label %merge39, !dbg !221

merge39:                                          ; preds = %else38, %then37
  %ifval40 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), %then37 ], [ 0, %else38 ], !dbg !221
  %out41 = load ptr, ptr %out, align 8, !dbg !222
  %concat42 = call ptr @__vela_string_concat(ptr %out41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !222
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !222
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !222
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !222
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !222
  %strength52 = load ptr, ptr %strength, align 8, !dbg !222
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6451, ptr %strength52), !dbg !222
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !222
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !222
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !222
  store i64 %concat.i6456, ptr %out, align 8, !dbg !222
  %i57 = load i64, ptr %i, align 8, !dbg !223
  %add = add i64 %i57, 1, !dbg !223
  store i64 %add, ptr %i, align 8, !dbg !223
  br label %while.cond, !dbg !223
}

define ptr @bom_format_json(ptr %0) !dbg !224 {
entry:
  %catalog = alloca ptr, align 8, !dbg !220
  store ptr %0, ptr %catalog, align 8, !dbg !220
  %lb = alloca i64, align 8, !dbg !236
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !236
    #dbg_declare(ptr %lb, !226, !DIExpression(), !237)
  %rb = alloca i64, align 8, !dbg !238
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !238
    #dbg_declare(ptr %rb, !227, !DIExpression(), !239)
  %catalog1 = load ptr, ptr %catalog, align 8, !dbg !240
  %v.i64 = ptrtoint ptr %catalog1 to i64, !dbg !240
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !240
  %name = load i64, ptr %field, align 8, !dbg !240
  %a.ptr = inttoptr i64 %name to ptr, !dbg !240
  %call = call ptr @bom_escape_json(ptr %a.ptr), !dbg !240
  %r.nat = ptrtoint ptr %call to i64, !dbg !240
  %esc_name = alloca i64, align 8, !dbg !240
  store i64 %r.nat, ptr %esc_name, align 8, !dbg !240
    #dbg_declare(ptr %esc_name, !228, !DIExpression(), !241)
  %catalog2 = load ptr, ptr %catalog, align 8, !dbg !242
  %v.i643 = ptrtoint ptr %catalog2 to i64, !dbg !242
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !242
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !242
  %version = load i64, ptr %field5, align 8, !dbg !242
  %a.ptr6 = inttoptr i64 %version to ptr, !dbg !242
  %call7 = call ptr @bom_escape_json(ptr %a.ptr6), !dbg !242
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !242
  %esc_ver = alloca i64, align 8, !dbg !242
  store i64 %r.nat8, ptr %esc_ver, align 8, !dbg !242
    #dbg_declare(ptr %esc_ver, !229, !DIExpression(), !243)
  %out = alloca ptr, align 8, !dbg !244
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !244
  store i64 %concat.i64, ptr %out, align 8, !dbg !244
    #dbg_declare(ptr %out, !230, !DIExpression(), !245)
  %out9 = load ptr, ptr %out, align 8, !dbg !246
  %concat10 = call ptr @__vela_string_concat(ptr %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !246
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !246
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %r.nat), !dbg !246
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !246
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !246
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !246
  store i64 %concat.i6415, ptr %out, align 8, !dbg !246
  %out16 = load ptr, ptr %out, align 8, !dbg !247
  %concat17 = call ptr @__vela_string_concat(ptr %out16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !247
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !247
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 %r.nat8), !dbg !247
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !247
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !247
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !247
  store i64 %concat.i6422, ptr %out, align 8, !dbg !247
  %catalog23 = load ptr, ptr %catalog, align 8, !dbg !247
  %v.i6424 = ptrtoint ptr %catalog23 to i64, !dbg !247
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !247
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !247
  %enforced = load i64, ptr %field26, align 8, !dbg !247
  %cond = trunc i64 %enforced to i1, !dbg !247
  br i1 %cond, label %then, label %else, !dbg !247

then:                                             ; preds = %entry
  %out27 = load ptr, ptr %out, align 8, !dbg !248
  %concat28 = call ptr @__vela_string_concat(ptr %out27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !248
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !248
  store i64 %concat.i6429, ptr %out, align 8, !dbg !248
  br label %merge, !dbg !248

else:                                             ; preds = %entry
  %out30 = load ptr, ptr %out, align 8, !dbg !249
  %concat31 = call ptr @__vela_string_concat(ptr %out30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !249
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !249
  store i64 %concat.i6432, ptr %out, align 8, !dbg !249
  br label %merge, !dbg !249

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6429, %then ], [ %concat.i6432, %else ], !dbg !249
  %out33 = load ptr, ptr %out, align 8, !dbg !250
  %concat34 = call ptr @__vela_string_concat(ptr %out33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !250
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !250
  store i64 %concat.i6435, ptr %out, align 8, !dbg !250
  %i = alloca i64, align 8, !dbg !251
  store i64 0, ptr %i, align 8, !dbg !251
    #dbg_declare(ptr %i, !231, !DIExpression(), !252)
  br label %while.cond, !dbg !253

while.cond:                                       ; preds = %merge65, %merge
  %i36 = load i64, ptr %i, align 8, !dbg !253
  %catalog37 = load ptr, ptr %catalog, align 8, !dbg !253
  %v.i6438 = ptrtoint ptr %catalog37 to i64, !dbg !253
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !253
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 3, !dbg !253
  %packages = load i64, ptr %field40, align 8, !dbg !253
  %call41 = call i64 @List.len(i64 %packages), !dbg !253
  %lt = icmp slt i64 %i36, %call41, !dbg !253
  %lt.i64 = zext i1 %lt to i64, !dbg !253
  %cond42 = trunc i64 %lt.i64 to i1, !dbg !253
  br i1 %cond42, label %while.body, label %while.end, !dbg !253

while.body:                                       ; preds = %while.cond
  %strength = alloca ptr, align 8, !dbg !254
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), ptr %strength, align 8, !dbg !254
    #dbg_declare(ptr %strength, !232, !DIExpression(), !255)
  %catalog43 = load ptr, ptr %catalog, align 8, !dbg !254
  %v.i6444 = ptrtoint ptr %catalog43 to i64, !dbg !254
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !254
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 5, !dbg !254
  %pkg_enforced = load i64, ptr %field46, align 8, !dbg !254
  %i47 = load i64, ptr %i, align 8, !dbg !254
  %idx = call i64 @List.__index(i64 %pkg_enforced, i64 %i47), !dbg !254
  %eq = icmp eq i64 %idx, 1, !dbg !254
  %eq.i64 = zext i1 %eq to i64, !dbg !254
  %cond48 = trunc i64 %eq.i64 to i1, !dbg !254
  br i1 %cond48, label %then49, label %else50, !dbg !254

while.end:                                        ; preds = %while.cond
  %out114 = load ptr, ptr %out, align 8, !dbg !256
  %concat115 = call ptr @__vela_string_concat(ptr %out114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !256
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !256
  store i64 %concat.i64116, ptr %out, align 8, !dbg !256
  %out117 = load ptr, ptr %out, align 8, !dbg !257
  %concat118 = call ptr @__vela_string_concat(ptr %out117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !257
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !257
  %concat120 = call ptr @__vela_string_concat(i64 %concat.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !257
  %concat.i64121 = ptrtoint ptr %concat120 to i64, !dbg !257
  store i64 %concat.i64121, ptr %out, align 8, !dbg !257
  %out122 = load ptr, ptr %out, align 8, !dbg !258
  %v.i64123 = ptrtoint ptr %out122 to i64, !dbg !258
  %ret.ptr = inttoptr i64 %v.i64123 to ptr, !dbg !258
  ret ptr %ret.ptr, !dbg !258

then49:                                           ; preds = %while.body
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), ptr %strength, align 8, !dbg !259
  br label %merge51, !dbg !259

else50:                                           ; preds = %while.body
  br label %merge51, !dbg !259

merge51:                                          ; preds = %else50, %then49
  %ifval52 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), %then49 ], [ 0, %else50 ], !dbg !259
  %comma = alloca ptr, align 8, !dbg !260
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), ptr %comma, align 8, !dbg !260
    #dbg_declare(ptr %comma, !233, !DIExpression(), !261)
  %i53 = load i64, ptr %i, align 8, !dbg !260
  %catalog54 = load ptr, ptr %catalog, align 8, !dbg !260
  %v.i6455 = ptrtoint ptr %catalog54 to i64, !dbg !260
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !260
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 3, !dbg !260
  %packages58 = load i64, ptr %field57, align 8, !dbg !260
  %call59 = call i64 @List.len(i64 %packages58), !dbg !260
  %sub = sub i64 %call59, 1, !dbg !260
  %eq60 = icmp eq i64 %i53, %sub, !dbg !260
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !260
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !260
  br i1 %cond62, label %then63, label %else64, !dbg !260

then63:                                           ; preds = %merge51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %comma, align 8, !dbg !262
  br label %merge65, !dbg !262

else64:                                           ; preds = %merge51
  br label %merge65, !dbg !262

merge65:                                          ; preds = %else64, %then63
  %ifval66 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), %then63 ], [ 0, %else64 ], !dbg !262
  %catalog67 = load ptr, ptr %catalog, align 8, !dbg !263
  %v.i6468 = ptrtoint ptr %catalog67 to i64, !dbg !263
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !263
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 3, !dbg !263
  %packages71 = load i64, ptr %field70, align 8, !dbg !263
  %i72 = load i64, ptr %i, align 8, !dbg !263
  %idx73 = call i64 @List.__index(i64 %packages71, i64 %i72), !dbg !263
  %a.ptr74 = inttoptr i64 %idx73 to ptr, !dbg !263
  %call75 = call ptr @bom_escape_json(ptr %a.ptr74), !dbg !263
  %r.nat76 = ptrtoint ptr %call75 to i64, !dbg !263
  %ep = alloca i64, align 8, !dbg !263
  store i64 %r.nat76, ptr %ep, align 8, !dbg !263
    #dbg_declare(ptr %ep, !234, !DIExpression(), !264)
  %catalog77 = load ptr, ptr %catalog, align 8, !dbg !265
  %v.i6478 = ptrtoint ptr %catalog77 to i64, !dbg !265
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !265
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 4, !dbg !265
  %pkg_versions = load i64, ptr %field80, align 8, !dbg !265
  %i81 = load i64, ptr %i, align 8, !dbg !265
  %idx82 = call i64 @List.__index(i64 %pkg_versions, i64 %i81), !dbg !265
  %a.ptr83 = inttoptr i64 %idx82 to ptr, !dbg !265
  %call84 = call ptr @bom_escape_json(ptr %a.ptr83), !dbg !265
  %r.nat85 = ptrtoint ptr %call84 to i64, !dbg !265
  %ev = alloca i64, align 8, !dbg !265
  store i64 %r.nat85, ptr %ev, align 8, !dbg !265
    #dbg_declare(ptr %ev, !235, !DIExpression(), !266)
  %out86 = load ptr, ptr %out, align 8, !dbg !267
  %concat87 = call ptr @__vela_string_concat(ptr %out86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !267
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !267
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !267
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !267
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i6490, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !267
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !267
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i6492, i64 %r.nat76), !dbg !267
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !267
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !267
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !267
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 %r.nat85), !dbg !267
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !267
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !267
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !267
  %strength101 = load ptr, ptr %strength, align 8, !dbg !267
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64100, ptr %strength101), !dbg !267
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !267
  %concat104 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !267
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !267
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !267
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !267
  %comma108 = load ptr, ptr %comma, align 8, !dbg !267
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64107, ptr %comma108), !dbg !267
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !267
  %concat111 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !267
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !267
  store i64 %concat.i64112, ptr %out, align 8, !dbg !267
  %i113 = load i64, ptr %i, align 8, !dbg !268
  %add = add i64 %i113, 1, !dbg !268
  store i64 %add, ptr %i, align 8, !dbg !268
  br label %while.cond, !dbg !268
}

define ptr @bom_format_toml(ptr %0) !dbg !269 {
entry:
  %catalog = alloca ptr, align 8, !dbg !258
  store ptr %0, ptr %catalog, align 8, !dbg !258
  %catalog1 = load ptr, ptr %catalog, align 8, !dbg !277
  %v.i64 = ptrtoint ptr %catalog1 to i64, !dbg !277
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !277
  %name = load i64, ptr %field, align 8, !dbg !277
  %a.ptr = inttoptr i64 %name to ptr, !dbg !277
  %call = call ptr @bom_escape_toml(ptr %a.ptr), !dbg !277
  %r.nat = ptrtoint ptr %call to i64, !dbg !277
  %et_name = alloca i64, align 8, !dbg !277
  store i64 %r.nat, ptr %et_name, align 8, !dbg !277
    #dbg_declare(ptr %et_name, !271, !DIExpression(), !278)
  %catalog2 = load ptr, ptr %catalog, align 8, !dbg !279
  %v.i643 = ptrtoint ptr %catalog2 to i64, !dbg !279
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !279
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !279
  %version = load i64, ptr %field5, align 8, !dbg !279
  %a.ptr6 = inttoptr i64 %version to ptr, !dbg !279
  %call7 = call ptr @bom_escape_toml(ptr %a.ptr6), !dbg !279
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !279
  %et_ver = alloca i64, align 8, !dbg !279
  store i64 %r.nat8, ptr %et_ver, align 8, !dbg !279
    #dbg_declare(ptr %et_ver, !272, !DIExpression(), !280)
  %out = alloca ptr, align 8, !dbg !281
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !281
    #dbg_declare(ptr %out, !273, !DIExpression(), !282)
  %out9 = load ptr, ptr %out, align 8, !dbg !283
  %concat = call ptr @__vela_string_concat(ptr %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !283
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !283
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat), !dbg !283
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !283
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !283
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !283
  store i64 %concat.i6413, ptr %out, align 8, !dbg !283
  %out14 = load ptr, ptr %out, align 8, !dbg !284
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !284
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !284
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %r.nat8), !dbg !284
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !284
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !284
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !284
  store i64 %concat.i6420, ptr %out, align 8, !dbg !284
  %catalog21 = load ptr, ptr %catalog, align 8, !dbg !284
  %v.i6422 = ptrtoint ptr %catalog21 to i64, !dbg !284
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !284
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !284
  %enforced = load i64, ptr %field24, align 8, !dbg !284
  %cond = trunc i64 %enforced to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

then:                                             ; preds = %entry
  %out25 = load ptr, ptr %out, align 8, !dbg !285
  %concat26 = call ptr @__vela_string_concat(ptr %out25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !285
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !285
  store i64 %concat.i6427, ptr %out, align 8, !dbg !285
  br label %merge, !dbg !285

else:                                             ; preds = %entry
  %out28 = load ptr, ptr %out, align 8, !dbg !286
  %concat29 = call ptr @__vela_string_concat(ptr %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !286
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !286
  store i64 %concat.i6430, ptr %out, align 8, !dbg !286
  br label %merge, !dbg !286

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6427, %then ], [ %concat.i6430, %else ], !dbg !286
  %out31 = load ptr, ptr %out, align 8, !dbg !287
  %concat32 = call ptr @__vela_string_concat(ptr %out31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !287
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !287
  store i64 %concat.i6433, ptr %out, align 8, !dbg !287
  %i = alloca i64, align 8, !dbg !288
  store i64 0, ptr %i, align 8, !dbg !288
    #dbg_declare(ptr %i, !274, !DIExpression(), !289)
  br label %while.cond, !dbg !290

while.cond:                                       ; preds = %merge68, %merge
  %i34 = load i64, ptr %i, align 8, !dbg !290
  %catalog35 = load ptr, ptr %catalog, align 8, !dbg !290
  %v.i6436 = ptrtoint ptr %catalog35 to i64, !dbg !290
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !290
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !290
  %packages = load i64, ptr %field38, align 8, !dbg !290
  %call39 = call i64 @List.len(i64 %packages), !dbg !290
  %lt = icmp slt i64 %i34, %call39, !dbg !290
  %lt.i64 = zext i1 %lt to i64, !dbg !290
  %cond40 = trunc i64 %lt.i64 to i1, !dbg !290
  br i1 %cond40, label %while.body, label %while.end, !dbg !290

while.body:                                       ; preds = %while.cond
  %catalog41 = load ptr, ptr %catalog, align 8, !dbg !291
  %v.i6442 = ptrtoint ptr %catalog41 to i64, !dbg !291
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !291
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !291
  %packages45 = load i64, ptr %field44, align 8, !dbg !291
  %i46 = load i64, ptr %i, align 8, !dbg !291
  %idx = call i64 @List.__index(i64 %packages45, i64 %i46), !dbg !291
  %a.ptr47 = inttoptr i64 %idx to ptr, !dbg !291
  %call48 = call ptr @bom_escape_toml(ptr %a.ptr47), !dbg !291
  %r.nat49 = ptrtoint ptr %call48 to i64, !dbg !291
  %tp = alloca i64, align 8, !dbg !291
  store i64 %r.nat49, ptr %tp, align 8, !dbg !291
    #dbg_declare(ptr %tp, !275, !DIExpression(), !292)
  %catalog50 = load ptr, ptr %catalog, align 8, !dbg !293
  %v.i6451 = ptrtoint ptr %catalog50 to i64, !dbg !293
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !293
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 4, !dbg !293
  %pkg_versions = load i64, ptr %field53, align 8, !dbg !293
  %i54 = load i64, ptr %i, align 8, !dbg !293
  %idx55 = call i64 @List.__index(i64 %pkg_versions, i64 %i54), !dbg !293
  %a.ptr56 = inttoptr i64 %idx55 to ptr, !dbg !293
  %call57 = call ptr @bom_escape_toml(ptr %a.ptr56), !dbg !293
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !293
  %tv = alloca i64, align 8, !dbg !293
  store i64 %r.nat58, ptr %tv, align 8, !dbg !293
    #dbg_declare(ptr %tv, !276, !DIExpression(), !294)
  %catalog59 = load ptr, ptr %catalog, align 8, !dbg !293
  %v.i6460 = ptrtoint ptr %catalog59 to i64, !dbg !293
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !293
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 5, !dbg !293
  %pkg_enforced = load i64, ptr %field62, align 8, !dbg !293
  %i63 = load i64, ptr %i, align 8, !dbg !293
  %idx64 = call i64 @List.__index(i64 %pkg_enforced, i64 %i63), !dbg !293
  %eq = icmp eq i64 %idx64, 1, !dbg !293
  %eq.i64 = zext i1 %eq to i64, !dbg !293
  %cond65 = trunc i64 %eq.i64 to i1, !dbg !293
  br i1 %cond65, label %then66, label %else67, !dbg !293

while.end:                                        ; preds = %while.cond
  %out93 = load ptr, ptr %out, align 8, !dbg !295
  %v.i6494 = ptrtoint ptr %out93 to i64, !dbg !295
  %ret.ptr = inttoptr i64 %v.i6494 to ptr, !dbg !295
  ret ptr %ret.ptr, !dbg !295

then66:                                           ; preds = %while.body
  %out69 = load ptr, ptr %out, align 8, !dbg !296
  %concat70 = call ptr @__vela_string_concat(ptr %out69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !296
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !296
  %concat72 = call ptr @__vela_string_concat(i64 %concat.i6471, i64 %r.nat49), !dbg !296
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !296
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !296
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !296
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 %r.nat58), !dbg !296
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !296
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !296
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !296
  store i64 %concat.i6479, ptr %out, align 8, !dbg !296
  br label %merge68, !dbg !296

else67:                                           ; preds = %while.body
  %out80 = load ptr, ptr %out, align 8, !dbg !297
  %concat81 = call ptr @__vela_string_concat(ptr %out80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !297
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !297
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 %r.nat49), !dbg !297
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !297
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !297
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !297
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 %r.nat58), !dbg !297
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !297
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !297
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !297
  store i64 %concat.i6490, ptr %out, align 8, !dbg !297
  br label %merge68, !dbg !297

merge68:                                          ; preds = %else67, %then66
  %ifval91 = phi i64 [ %concat.i6479, %then66 ], [ %concat.i6490, %else67 ], !dbg !297
  %i92 = load i64, ptr %i, align 8, !dbg !298
  %add = add i64 %i92, 1, !dbg !298
  store i64 %add, ptr %i, align 8, !dbg !298
  br label %while.cond, !dbg !298
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/bom.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 14, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 15, type: !7)
!9 = !DILocalVariable(name: "ok", scope: !2, file: !1, line: 17, type: !7)
!10 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 18, type: !7)
!11 = !DILocation(line: 12, column: 28, scope: !2)
!12 = !DILocation(line: 13, column: 40, scope: !2)
!13 = !DILocation(line: 14, column: 5, scope: !2)
!14 = !DILocation(line: 14, scope: !2)
!15 = !DILocation(line: 15, column: 5, scope: !2)
!16 = !DILocation(line: 15, scope: !2)
!17 = !DILocation(line: 16, column: 5, scope: !2)
!18 = !DILocation(line: 17, column: 9, scope: !2)
!19 = !DILocation(line: 17, scope: !2)
!20 = !DILocation(line: 18, column: 9, scope: !2)
!21 = !DILocation(line: 18, scope: !2)
!22 = !DILocation(line: 19, column: 9, scope: !2)
!23 = !DILocation(line: 29, column: 5, scope: !2)
!24 = !DILocation(line: 24, column: 15, scope: !2)
!25 = !DILocation(line: 21, column: 20, scope: !2)
!26 = !DILocation(line: 22, column: 19, scope: !2)
!27 = !DILocation(line: 26, column: 17, scope: !2)
!28 = !DILocation(line: 27, column: 11, scope: !2)
!29 = distinct !DISubprogram(name: "is_digit", linkageName: "is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 33, column: 31, scope: !29)
!31 = !DILocation(line: 34, column: 5, scope: !29)
!32 = distinct !DISubprogram(name: "bom_escape_json", linkageName: "bom_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36}
!34 = !DILocalVariable(name: "out", scope: !32, file: !1, line: 38, type: !7)
!35 = !DILocalVariable(name: "i", scope: !32, file: !1, line: 39, type: !7)
!36 = !DILocalVariable(name: "b", scope: !32, file: !1, line: 41, type: !7)
!37 = !DILocation(line: 38, column: 5, scope: !32)
!38 = !DILocation(line: 38, scope: !32)
!39 = !DILocation(line: 39, column: 5, scope: !32)
!40 = !DILocation(line: 39, scope: !32)
!41 = !DILocation(line: 40, column: 5, scope: !32)
!42 = !DILocation(line: 41, column: 9, scope: !32)
!43 = !DILocation(line: 41, scope: !32)
!44 = !DILocation(line: 50, column: 5, scope: !32)
!45 = !DILocation(line: 42, column: 26, scope: !32)
!46 = !DILocation(line: 47, column: 20, scope: !32)
!47 = !DILocation(line: 48, column: 11, scope: !32)
!48 = !DILocation(line: 43, column: 31, scope: !32)
!49 = !DILocation(line: 44, column: 31, scope: !32)
!50 = !DILocation(line: 45, column: 30, scope: !32)
!51 = !DILocation(line: 46, column: 31, scope: !32)
!52 = distinct !DISubprogram(name: "bom_escape_toml", linkageName: "bom_escape_toml", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55, !56}
!54 = !DILocalVariable(name: "out", scope: !52, file: !1, line: 54, type: !7)
!55 = !DILocalVariable(name: "i", scope: !52, file: !1, line: 55, type: !7)
!56 = !DILocalVariable(name: "b", scope: !52, file: !1, line: 57, type: !7)
!57 = !DILocation(line: 54, column: 5, scope: !52)
!58 = !DILocation(line: 54, scope: !52)
!59 = !DILocation(line: 55, column: 5, scope: !52)
!60 = !DILocation(line: 55, scope: !52)
!61 = !DILocation(line: 56, column: 5, scope: !52)
!62 = !DILocation(line: 57, column: 9, scope: !52)
!63 = !DILocation(line: 57, scope: !52)
!64 = !DILocation(line: 64, column: 5, scope: !52)
!65 = !DILocation(line: 58, column: 26, scope: !52)
!66 = !DILocation(line: 61, column: 20, scope: !52)
!67 = !DILocation(line: 62, column: 11, scope: !52)
!68 = !DILocation(line: 59, column: 31, scope: !52)
!69 = !DILocation(line: 60, column: 31, scope: !52)
!70 = distinct !DISubprogram(name: "bom_create_catalog", linkageName: "bom_create_catalog", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 104, column: 5, scope: !70)
!72 = distinct !DISubprogram(name: "bom_create_validation", linkageName: "bom_create_validation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 115, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "bom_add_entry", linkageName: "bom_add_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = distinct !DISubprogram(name: "bom_add_enforced_entry", linkageName: "bom_add_enforced_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = distinct !DISubprogram(name: "bom_lookup", linkageName: "bom_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79}
!78 = !DILocalVariable(name: "i", scope: !76, file: !1, line: 138, type: !7)
!79 = !DILocalVariable(name: "enf", scope: !76, file: !1, line: 141, type: !7)
!80 = !DILocation(line: 138, column: 5, scope: !76)
!81 = !DILocation(line: 138, scope: !76)
!82 = !DILocation(line: 139, column: 5, scope: !76)
!83 = !DILocation(line: 151, column: 5, scope: !76)
!84 = !DILocation(line: 141, column: 13, scope: !76)
!85 = !DILocation(line: 141, scope: !76)
!86 = !DILocation(line: 143, column: 13, scope: !76)
!87 = !DILocation(line: 149, column: 11, scope: !76)
!88 = !DILocation(line: 142, column: 51, scope: !76)
!89 = distinct !DISubprogram(name: "bom_has_entry", linkageName: "bom_has_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91}
!91 = !DILocalVariable(name: "i", scope: !89, file: !1, line: 159, type: !7)
!92 = !DILocation(line: 159, column: 5, scope: !89)
!93 = !DILocation(line: 159, scope: !89)
!94 = !DILocation(line: 160, column: 5, scope: !89)
!95 = !DILocation(line: 164, column: 5, scope: !89)
!96 = !DILocation(line: 161, column: 46, scope: !89)
!97 = !DILocation(line: 162, column: 11, scope: !89)
!98 = distinct !DISubprogram(name: "bom_entry_count", linkageName: "bom_entry_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 168, column: 5, scope: !98)
!100 = distinct !DISubprogram(name: "bom_enforced_count", linkageName: "bom_enforced_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103}
!102 = !DILocalVariable(name: "count", scope: !100, file: !1, line: 172, type: !7)
!103 = !DILocalVariable(name: "i", scope: !100, file: !1, line: 173, type: !7)
!104 = !DILocation(line: 172, column: 5, scope: !100)
!105 = !DILocation(line: 172, scope: !100)
!106 = !DILocation(line: 173, column: 5, scope: !100)
!107 = !DILocation(line: 173, scope: !100)
!108 = !DILocation(line: 174, column: 5, scope: !100)
!109 = !DILocation(line: 178, column: 5, scope: !100)
!110 = !DILocation(line: 175, column: 49, scope: !100)
!111 = !DILocation(line: 176, column: 11, scope: !100)
!112 = distinct !DISubprogram(name: "bom_is_enforced", linkageName: "bom_is_enforced", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 182, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "bom_resolve_version", linkageName: "bom_resolve_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116}
!116 = !DILocalVariable(name: "i", scope: !114, file: !1, line: 186, type: !7)
!117 = !DILocation(line: 186, column: 5, scope: !114)
!118 = !DILocation(line: 186, scope: !114)
!119 = !DILocation(line: 187, column: 5, scope: !114)
!120 = !DILocation(line: 193, column: 5, scope: !114)
!121 = !DILocation(line: 189, column: 13, scope: !114)
!122 = !DILocation(line: 191, column: 11, scope: !114)
!123 = distinct !DISubprogram(name: "bom_validate_entry_version", linkageName: "bom_validate_entry_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "first", scope: !123, file: !1, line: 201, type: !7)
!126 = !DILocation(line: 200, column: 29, scope: !123)
!127 = !DILocation(line: 201, column: 5, scope: !123)
!128 = !DILocation(line: 201, scope: !123)
!129 = !DILocation(line: 202, column: 26, scope: !123)
!130 = !DILocation(line: 203, column: 22, scope: !123)
!131 = !DILocation(line: 204, column: 22, scope: !123)
!132 = !DILocation(line: 205, column: 22, scope: !123)
!133 = !DILocation(line: 206, column: 23, scope: !123)
!134 = !DILocation(line: 207, column: 22, scope: !123)
!135 = !DILocation(line: 208, column: 37, scope: !123)
!136 = !DILocation(line: 209, column: 37, scope: !123)
!137 = !DILocation(line: 210, column: 5, scope: !123)
!138 = distinct !DISubprogram(name: "bom_validate_catalog", linkageName: "bom_validate_catalog", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141, !142, !143}
!140 = !DILocalVariable(name: "result", scope: !138, file: !1, line: 214, type: !7)
!141 = !DILocalVariable(name: "i", scope: !138, file: !1, line: 225, type: !7)
!142 = !DILocalVariable(name: "ver_err", scope: !138, file: !1, line: 232, type: !7)
!143 = !DILocalVariable(name: "j", scope: !138, file: !1, line: 239, type: !7)
!144 = !DILocation(line: 214, column: 5, scope: !138)
!145 = !DILocation(line: 214, scope: !138)
!146 = !DILocation(line: 217, column: 28, scope: !138)
!147 = !DILocation(line: 218, column: 22, scope: !138)
!148 = !DILocation(line: 222, column: 28, scope: !138)
!149 = !DILocation(line: 223, column: 22, scope: !138)
!150 = !DILocation(line: 225, column: 5, scope: !138)
!151 = !DILocation(line: 225, scope: !138)
!152 = !DILocation(line: 226, column: 5, scope: !138)
!153 = !DILocation(line: 250, column: 5, scope: !138)
!154 = !DILocation(line: 229, column: 32, scope: !138)
!155 = !DILocation(line: 230, column: 26, scope: !138)
!156 = !DILocation(line: 232, column: 9, scope: !138)
!157 = !DILocation(line: 232, scope: !138)
!158 = !DILocation(line: 235, column: 32, scope: !138)
!159 = !DILocation(line: 236, column: 26, scope: !138)
!160 = !DILocation(line: 239, column: 9, scope: !138)
!161 = !DILocation(line: 239, scope: !138)
!162 = !DILocation(line: 240, column: 9, scope: !138)
!163 = !DILocation(line: 248, column: 11, scope: !138)
!164 = !DILocation(line: 243, column: 36, scope: !138)
!165 = !DILocation(line: 244, column: 30, scope: !138)
!166 = !DILocation(line: 246, column: 15, scope: !138)
!167 = distinct !DISubprogram(name: "bom_merge_catalogs", linkageName: "bom_merge_catalogs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169, !170, !171, !172, !173, !174, !175}
!169 = !DILocalVariable(name: "merged", scope: !167, file: !1, line: 257, type: !7)
!170 = !DILocalVariable(name: "i", scope: !167, file: !1, line: 261, type: !7)
!171 = !DILocalVariable(name: "overridden", scope: !167, file: !1, line: 263, type: !7)
!172 = !DILocalVariable(name: "j", scope: !167, file: !1, line: 264, type: !7)
!173 = !DILocalVariable(name: "k", scope: !167, file: !1, line: 283, type: !7)
!174 = !DILocalVariable(name: "found", scope: !167, file: !1, line: 285, type: !7)
!175 = !DILocalVariable(name: "m", scope: !167, file: !1, line: 286, type: !7)
!176 = !DILocation(line: 257, column: 5, scope: !167)
!177 = !DILocation(line: 257, scope: !167)
!178 = !DILocation(line: 258, column: 37, scope: !167)
!179 = !DILocation(line: 259, column: 37, scope: !167)
!180 = !DILocation(line: 261, column: 5, scope: !167)
!181 = !DILocation(line: 261, scope: !167)
!182 = !DILocation(line: 262, column: 5, scope: !167)
!183 = !DILocation(line: 263, column: 9, scope: !167)
!184 = !DILocation(line: 263, scope: !167)
!185 = !DILocation(line: 264, column: 9, scope: !167)
!186 = !DILocation(line: 264, scope: !167)
!187 = !DILocation(line: 265, column: 9, scope: !167)
!188 = !DILocation(line: 283, column: 5, scope: !167)
!189 = !DILocation(line: 283, scope: !167)
!190 = !DILocation(line: 284, column: 5, scope: !167)
!191 = !DILocation(line: 273, column: 15, scope: !167)
!192 = !DILocation(line: 270, column: 28, scope: !167)
!193 = !DILocation(line: 271, column: 19, scope: !167)
!194 = !DILocation(line: 280, column: 11, scope: !167)
!195 = !DILocation(line: 285, column: 9, scope: !167)
!196 = !DILocation(line: 285, scope: !167)
!197 = !DILocation(line: 286, column: 9, scope: !167)
!198 = !DILocation(line: 286, scope: !167)
!199 = !DILocation(line: 287, column: 9, scope: !167)
!200 = !DILocation(line: 301, column: 5, scope: !167)
!201 = !DILocation(line: 292, column: 15, scope: !167)
!202 = !DILocation(line: 289, column: 23, scope: !167)
!203 = !DILocation(line: 290, column: 19, scope: !167)
!204 = !DILocation(line: 299, column: 11, scope: !167)
!205 = distinct !DISubprogram(name: "bom_format_text", linkageName: "bom_format_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209}
!207 = !DILocalVariable(name: "out", scope: !205, file: !1, line: 307, type: !7)
!208 = !DILocalVariable(name: "i", scope: !205, file: !1, line: 314, type: !7)
!209 = !DILocalVariable(name: "strength", scope: !205, file: !1, line: 316, type: !7)
!210 = !DILocation(line: 307, column: 5, scope: !205)
!211 = !DILocation(line: 307, scope: !205)
!212 = !DILocation(line: 309, column: 13, scope: !205)
!213 = !DILocation(line: 311, column: 13, scope: !205)
!214 = !DILocation(line: 313, column: 9, scope: !205)
!215 = !DILocation(line: 314, column: 5, scope: !205)
!216 = !DILocation(line: 314, scope: !205)
!217 = !DILocation(line: 315, column: 5, scope: !205)
!218 = !DILocation(line: 316, column: 9, scope: !205)
!219 = !DILocation(line: 316, scope: !205)
!220 = !DILocation(line: 321, column: 5, scope: !205)
!221 = !DILocation(line: 317, column: 52, scope: !205)
!222 = !DILocation(line: 318, column: 13, scope: !205)
!223 = !DILocation(line: 319, column: 11, scope: !205)
!224 = distinct !DISubprogram(name: "bom_format_json", linkageName: "bom_format_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !225)
!225 = !{!226, !227, !228, !229, !230, !231, !232, !233, !234, !235}
!226 = !DILocalVariable(name: "lb", scope: !224, file: !1, line: 325, type: !7)
!227 = !DILocalVariable(name: "rb", scope: !224, file: !1, line: 326, type: !7)
!228 = !DILocalVariable(name: "esc_name", scope: !224, file: !1, line: 327, type: !7)
!229 = !DILocalVariable(name: "esc_ver", scope: !224, file: !1, line: 328, type: !7)
!230 = !DILocalVariable(name: "out", scope: !224, file: !1, line: 329, type: !7)
!231 = !DILocalVariable(name: "i", scope: !224, file: !1, line: 338, type: !7)
!232 = !DILocalVariable(name: "strength", scope: !224, file: !1, line: 340, type: !7)
!233 = !DILocalVariable(name: "comma", scope: !224, file: !1, line: 342, type: !7)
!234 = !DILocalVariable(name: "ep", scope: !224, file: !1, line: 344, type: !7)
!235 = !DILocalVariable(name: "ev", scope: !224, file: !1, line: 345, type: !7)
!236 = !DILocation(line: 325, column: 5, scope: !224)
!237 = !DILocation(line: 325, scope: !224)
!238 = !DILocation(line: 326, column: 5, scope: !224)
!239 = !DILocation(line: 326, scope: !224)
!240 = !DILocation(line: 327, column: 5, scope: !224)
!241 = !DILocation(line: 327, scope: !224)
!242 = !DILocation(line: 328, column: 5, scope: !224)
!243 = !DILocation(line: 328, scope: !224)
!244 = !DILocation(line: 329, column: 5, scope: !224)
!245 = !DILocation(line: 329, scope: !224)
!246 = !DILocation(line: 330, column: 9, scope: !224)
!247 = !DILocation(line: 331, column: 9, scope: !224)
!248 = !DILocation(line: 333, column: 13, scope: !224)
!249 = !DILocation(line: 335, column: 13, scope: !224)
!250 = !DILocation(line: 337, column: 9, scope: !224)
!251 = !DILocation(line: 338, column: 5, scope: !224)
!252 = !DILocation(line: 338, scope: !224)
!253 = !DILocation(line: 339, column: 5, scope: !224)
!254 = !DILocation(line: 340, column: 9, scope: !224)
!255 = !DILocation(line: 340, scope: !224)
!256 = !DILocation(line: 349, column: 9, scope: !224)
!257 = !DILocation(line: 350, column: 9, scope: !224)
!258 = !DILocation(line: 351, column: 5, scope: !224)
!259 = !DILocation(line: 341, column: 52, scope: !224)
!260 = !DILocation(line: 342, column: 9, scope: !224)
!261 = !DILocation(line: 342, scope: !224)
!262 = !DILocation(line: 343, column: 52, scope: !224)
!263 = !DILocation(line: 344, column: 9, scope: !224)
!264 = !DILocation(line: 344, scope: !224)
!265 = !DILocation(line: 345, column: 9, scope: !224)
!266 = !DILocation(line: 345, scope: !224)
!267 = !DILocation(line: 346, column: 13, scope: !224)
!268 = !DILocation(line: 347, column: 11, scope: !224)
!269 = distinct !DISubprogram(name: "bom_format_toml", linkageName: "bom_format_toml", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271, !272, !273, !274, !275, !276}
!271 = !DILocalVariable(name: "et_name", scope: !269, file: !1, line: 355, type: !7)
!272 = !DILocalVariable(name: "et_ver", scope: !269, file: !1, line: 356, type: !7)
!273 = !DILocalVariable(name: "out", scope: !269, file: !1, line: 357, type: !7)
!274 = !DILocalVariable(name: "i", scope: !269, file: !1, line: 366, type: !7)
!275 = !DILocalVariable(name: "tp", scope: !269, file: !1, line: 368, type: !7)
!276 = !DILocalVariable(name: "tv", scope: !269, file: !1, line: 369, type: !7)
!277 = !DILocation(line: 355, column: 5, scope: !269)
!278 = !DILocation(line: 355, scope: !269)
!279 = !DILocation(line: 356, column: 5, scope: !269)
!280 = !DILocation(line: 356, scope: !269)
!281 = !DILocation(line: 357, column: 5, scope: !269)
!282 = !DILocation(line: 357, scope: !269)
!283 = !DILocation(line: 358, column: 9, scope: !269)
!284 = !DILocation(line: 359, column: 9, scope: !269)
!285 = !DILocation(line: 361, column: 13, scope: !269)
!286 = !DILocation(line: 363, column: 13, scope: !269)
!287 = !DILocation(line: 365, column: 9, scope: !269)
!288 = !DILocation(line: 366, column: 5, scope: !269)
!289 = !DILocation(line: 366, scope: !269)
!290 = !DILocation(line: 367, column: 5, scope: !269)
!291 = !DILocation(line: 368, column: 9, scope: !269)
!292 = !DILocation(line: 368, scope: !269)
!293 = !DILocation(line: 369, column: 9, scope: !269)
!294 = !DILocation(line: 369, scope: !269)
!295 = !DILocation(line: 377, column: 5, scope: !269)
!296 = !DILocation(line: 371, column: 17, scope: !269)
!297 = !DILocation(line: 373, column: 17, scope: !269)
!298 = !DILocation(line: 375, column: 11, scope: !269)
