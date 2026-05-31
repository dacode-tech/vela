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
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"version is empty\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"invalid version prefix\00" }>
@.vstr.25 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"catalog name is required\00" }>
@.vstr.26 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"catalog version is required\00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"entry \00" }>
@.vstr.28 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c" has empty package name\00" }>
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"entry \00" }>
@.vstr.30 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.31 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"duplicate entry: \00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Catalog: \00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" v\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.35 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Mode: enforced\0A\00" }>
@.vstr.36 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Mode: require\0A\00" }>
@.vstr.37 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Entries: \00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"require\00" }>
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"strictly\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c")\0A\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.48 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"  \22name\22: \22\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\22,\0A\00" }>
@.vstr.50 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  \22version\22: \22\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\22,\0A\00" }>
@.vstr.52 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  \22enforced\22: true,\0A\00" }>
@.vstr.53 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"  \22enforced\22: false,\0A\00" }>
@.vstr.54 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"  \22entries\22: [\0A\00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"require\00" }>
@.vstr.56 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"strictly\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.60 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\22package\22: \22\00" }>
@.vstr.61 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"\22, \22version\22: \22\00" }>
@.vstr.62 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"\22, \22strength\22: \22\00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.65 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  ]\0A\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.67 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"[catalog]\0A\00" }>
@.vstr.68 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"name = \22\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.70 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"version = \22\00" }>
@.vstr.71 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.72 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"enforced = true\0A\00" }>
@.vstr.73 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"enforced = false\0A\00" }>
@.vstr.74 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"\0A[entries]\0A\00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.76 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"\22 = \22\00" }>
@.vstr.77 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\22 (strictly)\0A\00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.79 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"\22 = \22\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>

declare i64 @println(i64)

define internal i64 @str_has(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !11
  %call = call i64 @len(i64 %needle1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !15, !tbaa !11
  %call3 = call i64 @len(i64 %haystack2), !dbg !15
  %needle4 = load i64, ptr %needle, align 8, !dbg !15, !tbaa !11
  %call5 = call i64 @len(i64 %needle4), !dbg !15
  %lt = icmp slt i64 %call3, %call5, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond6, label %then7, label %else8, !dbg !15

then7:                                            ; preds = %merge
  ret i64 0, !dbg !16

else8:                                            ; preds = %merge
  br label %merge9, !dbg !16

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17, !tbaa !11
    #dbg_declare(ptr %i, !6, !DIExpression(), !18)
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !19, !tbaa !11
  %call11 = call i64 @len(i64 %haystack10), !dbg !19
  %needle12 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !11
  %call13 = call i64 @len(i64 %needle12), !dbg !19
  %sub = sub i64 %call11, %call13, !dbg !19
  %add = add i64 %sub, 1, !dbg !19
  %limit = alloca i64, align 8, !dbg !19
  store i64 %add, ptr %limit, align 8, !dbg !19
    #dbg_declare(ptr %limit, !8, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge46, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %lt15 = icmp slt i64 %i14, %add, !dbg !21
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !21
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !21
  br i1 %cond17, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !22
  store i64 1, ptr %ok, align 8, !dbg !22, !tbaa !11
    #dbg_declare(ptr %ok, !9, !DIExpression(), !23)
  %j = alloca i64, align 8, !dbg !24
  store i64 0, ptr %j, align 8, !dbg !24, !tbaa !11
    #dbg_declare(ptr %j, !10, !DIExpression(), !25)
  br label %while.cond18, !dbg !26

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !27

while.cond18:                                     ; preds = %merge37, %while.body
  %j21 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %needle22 = load i64, ptr %needle, align 8, !dbg !26, !tbaa !11
  %call23 = call i64 @len(i64 %needle22), !dbg !26
  %lt24 = icmp slt i64 %j21, %call23, !dbg !26
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !26
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !26
  br i1 %cond26, label %while.body19, label %while.end20, !dbg !26

while.body19:                                     ; preds = %while.cond18
  %haystack27 = load i64, ptr %haystack, align 8, !dbg !26, !tbaa !11
  %i28 = load i64, ptr %i, align 8, !dbg !26, !tbaa !11
  %j29 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %add30 = add i64 %i28, %j29, !dbg !26
  %chr = call i64 @byte_at(i64 %haystack27, i64 %add30), !dbg !26
  %needle31 = load i64, ptr %needle, align 8, !dbg !26, !tbaa !11
  %j32 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %chr33 = call i64 @byte_at(i64 %needle31, i64 %j32), !dbg !26
  %ne = icmp ne i64 %chr, %chr33, !dbg !26
  %ne.i64 = zext i1 %ne to i64, !dbg !26
  %cond34 = trunc i64 %ne.i64 to i1, !dbg !26
  br i1 %cond34, label %then35, label %else36, !dbg !26

while.end20:                                      ; preds = %while.cond18
  %ok42 = load i64, ptr %ok, align 8, !dbg !28, !tbaa !11
  %cond43 = trunc i64 %ok42 to i1, !dbg !28
  br i1 %cond43, label %then44, label %else45, !dbg !28

then35:                                           ; preds = %while.body19
  store i64 0, ptr %ok, align 8, !dbg !29, !tbaa !11
  %needle38 = load i64, ptr %needle, align 8, !dbg !30, !tbaa !11
  %call39 = call i64 @len(i64 %needle38), !dbg !30
  store i64 %call39, ptr %j, align 8, !dbg !30, !tbaa !11
  br label %merge37, !dbg !30

else36:                                           ; preds = %while.body19
  br label %merge37, !dbg !30

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !30
  %j40 = load i64, ptr %j, align 8, !dbg !28, !tbaa !11
  %add41 = add i64 %j40, 1, !dbg !28
  store i64 %add41, ptr %j, align 8, !dbg !28, !tbaa !11
  br label %while.cond18, !dbg !28

then44:                                           ; preds = %while.end20
  ret i64 1, !dbg !31

else45:                                           ; preds = %while.end20
  br label %merge46, !dbg !31

merge46:                                          ; preds = %else45
  %i47 = load i64, ptr %i, align 8, !dbg !32, !tbaa !11
  %add48 = add i64 %i47, 1, !dbg !32
  store i64 %add48, ptr %i, align 8, !dbg !32, !tbaa !11
  br label %while.cond, !dbg !32
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @is_digit(i64 %0) !dbg !33 {
entry:
  %b = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %b, align 8, !dbg !27
  %b1 = load i64, ptr %b, align 8, !dbg !27, !tbaa !11
  %ge = icmp sge i64 %b1, 48, !dbg !27
  %ge.i64 = zext i1 %ge to i64, !dbg !27
  %cond = trunc i64 %ge.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !27, !tbaa !11
  %le = icmp sle i64 %b2, 57, !dbg !27
  %le.i64 = zext i1 %le to i64, !dbg !27
  %cond3 = trunc i64 %le.i64 to i1, !dbg !27
  br i1 %cond3, label %then4, label %else5, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !34
  ret i64 0, !dbg !35

then4:                                            ; preds = %then
  ret i64 1, !dbg !34

else5:                                            ; preds = %then
  br label %merge6, !dbg !34

merge6:                                           ; preds = %else5
  br label %merge, !dbg !34
}

define internal i64 @bom_escape_json(i64 %0) !dbg !36 {
entry:
  %s = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %s, align 8, !dbg !35
  %out = alloca i64, align 8, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !41, !tbaa !11
    #dbg_declare(ptr %out, !38, !DIExpression(), !42)
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43, !tbaa !11
    #dbg_declare(ptr %i, !39, !DIExpression(), !44)
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !45, !tbaa !11
  %s2 = load i64, ptr %s, align 8, !dbg !45, !tbaa !11
  %call = call i64 @len(i64 %s2), !dbg !45
  %lt = icmp slt i64 %i1, %call, !dbg !45
  %lt.i64 = zext i1 %lt to i64, !dbg !45
  %cond = trunc i64 %lt.i64 to i1, !dbg !45
  br i1 %cond, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !46, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !46, !tbaa !11
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !46
  %b = alloca i64, align 8, !dbg !46
  store i64 %chr, ptr %b, align 8, !dbg !46
    #dbg_declare(ptr %b, !40, !DIExpression(), !47)
  %eq = icmp eq i64 %chr, 92, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond5, label %then, label %else, !dbg !46

while.end:                                        ; preds = %while.cond
  %out57 = load i64, ptr %out, align 8, !dbg !48, !tbaa !11
  ret i64 %out57, !dbg !48

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !49, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !49
  store i64 %concat, ptr %out, align 8, !dbg !49, !tbaa !11
  br label %merge, !dbg !49

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 10, !dbg !49
  %eq.i648 = zext i1 %eq7 to i64, !dbg !49
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !49
  br i1 %cond9, label %then10, label %else11, !dbg !49

merge:                                            ; preds = %merge12, %then
  %ifval54 = phi i64 [ %concat, %then ], [ %ifval53, %merge12 ], !dbg !50
  %i55 = load i64, ptr %i, align 8, !dbg !51, !tbaa !11
  %add56 = add i64 %i55, 1, !dbg !51
  store i64 %add56, ptr %i, align 8, !dbg !51, !tbaa !11
  br label %while.cond, !dbg !51

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !52, !tbaa !11
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !52
  store i64 %concat14, ptr %out, align 8, !dbg !52, !tbaa !11
  br label %merge12, !dbg !52

else11:                                           ; preds = %else
  %eq15 = icmp eq i64 %chr, 13, !dbg !52
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !52
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !52
  br i1 %cond17, label %then18, label %else19, !dbg !52

merge12:                                          ; preds = %merge20, %then10
  %ifval53 = phi i64 [ %concat14, %then10 ], [ %ifval52, %merge20 ], !dbg !50
  br label %merge, !dbg !50

then18:                                           ; preds = %else11
  %out21 = load i64, ptr %out, align 8, !dbg !53, !tbaa !11
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !53
  store i64 %concat22, ptr %out, align 8, !dbg !53, !tbaa !11
  br label %merge20, !dbg !53

else19:                                           ; preds = %else11
  %eq23 = icmp eq i64 %chr, 9, !dbg !53
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !53
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !53
  br i1 %cond25, label %then26, label %else27, !dbg !53

merge20:                                          ; preds = %merge28, %then18
  %ifval52 = phi i64 [ %concat22, %then18 ], [ %ifval51, %merge28 ], !dbg !50
  br label %merge12, !dbg !50

then26:                                           ; preds = %else19
  %out29 = load i64, ptr %out, align 8, !dbg !54, !tbaa !11
  %concat30 = call i64 @__vela_string_concat(i64 %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !54
  store i64 %concat30, ptr %out, align 8, !dbg !54, !tbaa !11
  br label %merge28, !dbg !54

else27:                                           ; preds = %else19
  %eq31 = icmp eq i64 %chr, 34, !dbg !54
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !54
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !54
  br i1 %cond33, label %then34, label %else35, !dbg !54

merge28:                                          ; preds = %merge36, %then26
  %ifval51 = phi i64 [ %concat30, %then26 ], [ %ifval, %merge36 ], !dbg !50
  br label %merge20, !dbg !50

then34:                                           ; preds = %else27
  %out37 = load i64, ptr %out, align 8, !dbg !55, !tbaa !11
  %concat38 = call i64 @__vela_string_concat(i64 %out37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !55
  %s39 = load i64, ptr %s, align 8, !dbg !55, !tbaa !11
  %i40 = load i64, ptr %i, align 8, !dbg !55, !tbaa !11
  %i41 = load i64, ptr %i, align 8, !dbg !55, !tbaa !11
  %add = add i64 %i41, 1, !dbg !55
  %call42 = call i64 @slice(i64 %s39, i64 %i40, i64 %add), !dbg !55
  %concat43 = call i64 @__vela_string_concat(i64 %concat38, i64 %call42), !dbg !55
  store i64 %concat43, ptr %out, align 8, !dbg !55, !tbaa !11
  br label %merge36, !dbg !55

else35:                                           ; preds = %else27
  %out44 = load i64, ptr %out, align 8, !dbg !50, !tbaa !11
  %s45 = load i64, ptr %s, align 8, !dbg !50, !tbaa !11
  %i46 = load i64, ptr %i, align 8, !dbg !50, !tbaa !11
  %i47 = load i64, ptr %i, align 8, !dbg !50, !tbaa !11
  %add48 = add i64 %i47, 1, !dbg !50
  %call49 = call i64 @slice(i64 %s45, i64 %i46, i64 %add48), !dbg !50
  %concat50 = call i64 @__vela_string_concat(i64 %out44, i64 %call49), !dbg !50
  store i64 %concat50, ptr %out, align 8, !dbg !50, !tbaa !11
  br label %merge36, !dbg !50

merge36:                                          ; preds = %else35, %then34
  %ifval = phi i64 [ %concat43, %then34 ], [ %concat50, %else35 ], !dbg !50
  br label %merge28, !dbg !50
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @bom_escape_toml(i64 %0) !dbg !56 {
entry:
  %s = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %s, align 8, !dbg !48
  %out = alloca i64, align 8, !dbg !61
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !61, !tbaa !11
    #dbg_declare(ptr %out, !58, !DIExpression(), !62)
  %i = alloca i64, align 8, !dbg !63
  store i64 0, ptr %i, align 8, !dbg !63, !tbaa !11
    #dbg_declare(ptr %i, !59, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !65, !tbaa !11
  %s2 = load i64, ptr %s, align 8, !dbg !65, !tbaa !11
  %call = call i64 @len(i64 %s2), !dbg !65
  %lt = icmp slt i64 %i1, %call, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !66, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !66, !tbaa !11
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !66
  %b = alloca i64, align 8, !dbg !66
  store i64 %chr, ptr %b, align 8, !dbg !66
    #dbg_declare(ptr %b, !60, !DIExpression(), !67)
  %eq = icmp eq i64 %chr, 92, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond5, label %then, label %else, !dbg !66

while.end:                                        ; preds = %while.cond
  %out39 = load i64, ptr %out, align 8, !dbg !68, !tbaa !11
  ret i64 %out39, !dbg !68

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !69, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !69
  store i64 %concat, ptr %out, align 8, !dbg !69, !tbaa !11
  br label %merge, !dbg !69

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 34, !dbg !69
  %eq.i648 = zext i1 %eq7 to i64, !dbg !69
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !69
  br i1 %cond9, label %then10, label %else11, !dbg !69

merge:                                            ; preds = %merge12, %then
  %ifval36 = phi i64 [ %concat, %then ], [ %ifval35, %merge12 ], !dbg !70
  %i37 = load i64, ptr %i, align 8, !dbg !71, !tbaa !11
  %add38 = add i64 %i37, 1, !dbg !71
  store i64 %add38, ptr %i, align 8, !dbg !71, !tbaa !11
  br label %while.cond, !dbg !71

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !72, !tbaa !11
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !72
  %s15 = load i64, ptr %s, align 8, !dbg !72, !tbaa !11
  %i16 = load i64, ptr %i, align 8, !dbg !72, !tbaa !11
  %i17 = load i64, ptr %i, align 8, !dbg !72, !tbaa !11
  %add = add i64 %i17, 1, !dbg !72
  %call18 = call i64 @slice(i64 %s15, i64 %i16, i64 %add), !dbg !72
  %concat19 = call i64 @__vela_string_concat(i64 %concat14, i64 %call18), !dbg !72
  store i64 %concat19, ptr %out, align 8, !dbg !72, !tbaa !11
  br label %merge12, !dbg !72

else11:                                           ; preds = %else
  %eq20 = icmp eq i64 %chr, 10, !dbg !72
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !72
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !72
  br i1 %cond22, label %then23, label %else24, !dbg !72

merge12:                                          ; preds = %merge25, %then10
  %ifval35 = phi i64 [ %concat19, %then10 ], [ %ifval, %merge25 ], !dbg !70
  br label %merge, !dbg !70

then23:                                           ; preds = %else11
  %out26 = load i64, ptr %out, align 8, !dbg !73, !tbaa !11
  %concat27 = call i64 @__vela_string_concat(i64 %out26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !73
  store i64 %concat27, ptr %out, align 8, !dbg !73, !tbaa !11
  br label %merge25, !dbg !73

else24:                                           ; preds = %else11
  %out28 = load i64, ptr %out, align 8, !dbg !70, !tbaa !11
  %s29 = load i64, ptr %s, align 8, !dbg !70, !tbaa !11
  %i30 = load i64, ptr %i, align 8, !dbg !70, !tbaa !11
  %i31 = load i64, ptr %i, align 8, !dbg !70, !tbaa !11
  %add32 = add i64 %i31, 1, !dbg !70
  %call33 = call i64 @slice(i64 %s29, i64 %i30, i64 %add32), !dbg !70
  %concat34 = call i64 @__vela_string_concat(i64 %out28, i64 %call33), !dbg !70
  store i64 %concat34, ptr %out, align 8, !dbg !70, !tbaa !11
  br label %merge25, !dbg !70

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %concat27, %then23 ], [ %concat34, %else24 ], !dbg !70
  br label %merge12, !dbg !70
}

define i64 @CatalogEntry.__field_get_package_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %package_name, !dbg !68
}

define i64 @CatalogEntry.__field_set_package_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogEntry.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  %version = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %version, !dbg !68
}

define i64 @CatalogEntry.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogEntry.__field_get_enforced(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  %enforced = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %enforced, !dbg !68
}

define i64 @CatalogEntry.__field_set_enforced(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @VersionCatalog.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %name = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %name, !dbg !68
}

define i64 @VersionCatalog.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @VersionCatalog.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  %version = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %version, !dbg !68
}

define i64 @VersionCatalog.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @VersionCatalog.__field_get_enforced(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  %enforced = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %enforced, !dbg !68
}

define i64 @VersionCatalog.__field_set_enforced(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @VersionCatalog.__field_get_packages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !68
  %packages = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %packages, !dbg !68
}

define i64 @VersionCatalog.__field_set_packages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @VersionCatalog.__field_get_pkg_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !68
  %pkg_versions = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %pkg_versions, !dbg !68
}

define i64 @VersionCatalog.__field_set_pkg_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @VersionCatalog.__field_get_pkg_enforced(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !68
  %pkg_enforced = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %pkg_enforced, !dbg !68
}

define i64 @VersionCatalog.__field_set_pkg_enforced(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogConstraint.__field_get_package_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %package_name, !dbg !68
}

define i64 @CatalogConstraint.__field_set_package_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogConstraint.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  %version = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %version, !dbg !68
}

define i64 @CatalogConstraint.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogConstraint.__field_get_strength(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  %strength = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %strength, !dbg !68
}

define i64 @CatalogConstraint.__field_set_strength(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogValidation.__field_get_valid(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %valid = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %valid, !dbg !68
}

define i64 @CatalogValidation.__field_set_valid(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogValidation.__field_get_error_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  %error_count = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %error_count, !dbg !68
}

define i64 @CatalogValidation.__field_set_error_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogValidation.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  %errors = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %errors, !dbg !68
}

define i64 @CatalogValidation.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @CatalogValidation.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !68
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !68
  ret i64 %warnings, !dbg !68
}

define i64 @CatalogValidation.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !68
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !68
  store i64 %1, ptr %f.ptr, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @bom_create_catalog(i64 %0, i64 %1) !dbg !74 {
entry:
  %name = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %name, align 8, !dbg !68
  %version = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %version, align 8, !dbg !68
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %name1 = load i64, ptr %name, align 8, !dbg !75, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 %name1, ptr %field, align 8, !dbg !75
  %version2 = load i64, ptr %version, align 8, !dbg !75, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 %version2, ptr %field3, align 8, !dbg !75
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !75
  store i64 0, ptr %field4, align 8, !dbg !75
  %call = call i64 @List.new(), !dbg !75
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !75
  store i64 %call, ptr %field5, align 8, !dbg !75
  %call6 = call i64 @List.new(), !dbg !75
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !75
  store i64 %call6, ptr %field7, align 8, !dbg !75
  %call8 = call i64 @List.new(), !dbg !75
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !75
  store i64 %call8, ptr %field9, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  ret i64 %struct.i64, !dbg !75
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal i64 @bom_create_validation() !dbg !76 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 1, ptr %field, align 8, !dbg !77
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 0, ptr %field1, align 8, !dbg !77
  %call = call i64 @List.new(), !dbg !77
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 %call, ptr %field2, align 8, !dbg !77
  %call3 = call i64 @List.new(), !dbg !77
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !77
  store i64 %call3, ptr %field4, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !77
  ret i64 %struct.i64, !dbg !77
}

define i64 @bom_add_entry(i64 %0, i64 %1, i64 %2) !dbg !78 {
entry:
  %catalog = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %catalog, align 8, !dbg !77
  %pkg = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %pkg, align 8, !dbg !77
  %version = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %version, align 8, !dbg !77
  %catalog1 = load i64, ptr %catalog, align 8, !dbg !77, !tbaa !11
  %s.ptr = inttoptr i64 %catalog1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !77
  %packages = load i64, ptr %field, align 8, !dbg !77
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !77, !tbaa !11
  %call = call i64 @List.push(i64 %packages, i64 %pkg2), !dbg !77
  %catalog3 = load i64, ptr %catalog, align 8, !dbg !77, !tbaa !11
  %s.ptr4 = inttoptr i64 %catalog3 to ptr, !dbg !77
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !77
  %pkg_versions = load i64, ptr %field5, align 8, !dbg !77
  %version6 = load i64, ptr %version, align 8, !dbg !77, !tbaa !11
  %call7 = call i64 @List.push(i64 %pkg_versions, i64 %version6), !dbg !77
  %catalog8 = load i64, ptr %catalog, align 8, !dbg !77, !tbaa !11
  %s.ptr9 = inttoptr i64 %catalog8 to ptr, !dbg !77
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !77
  %pkg_enforced = load i64, ptr %field10, align 8, !dbg !77
  %call11 = call i64 @List.push(i64 %pkg_enforced, i64 0), !dbg !77
  ret i64 %call11, !dbg !77
}

declare i64 @List.push(i64, i64)

define i64 @bom_add_enforced_entry(i64 %0, i64 %1, i64 %2) !dbg !79 {
entry:
  %catalog = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %catalog, align 8, !dbg !77
  %pkg = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %pkg, align 8, !dbg !77
  %version = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %version, align 8, !dbg !77
  %catalog1 = load i64, ptr %catalog, align 8, !dbg !77, !tbaa !11
  %s.ptr = inttoptr i64 %catalog1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !77
  %packages = load i64, ptr %field, align 8, !dbg !77
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !77, !tbaa !11
  %call = call i64 @List.push(i64 %packages, i64 %pkg2), !dbg !77
  %catalog3 = load i64, ptr %catalog, align 8, !dbg !77, !tbaa !11
  %s.ptr4 = inttoptr i64 %catalog3 to ptr, !dbg !77
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !77
  %pkg_versions = load i64, ptr %field5, align 8, !dbg !77
  %version6 = load i64, ptr %version, align 8, !dbg !77, !tbaa !11
  %call7 = call i64 @List.push(i64 %pkg_versions, i64 %version6), !dbg !77
  %catalog8 = load i64, ptr %catalog, align 8, !dbg !77, !tbaa !11
  %s.ptr9 = inttoptr i64 %catalog8 to ptr, !dbg !77
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !77
  %pkg_enforced = load i64, ptr %field10, align 8, !dbg !77
  %call11 = call i64 @List.push(i64 %pkg_enforced, i64 1), !dbg !77
  ret i64 %call11, !dbg !77
}

define i64 @bom_lookup(i64 %0, i64 %1) !dbg !80 {
entry:
  %catalog = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %catalog, align 8, !dbg !77
  %pkg_name = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %pkg_name, align 8, !dbg !77
  %i = alloca i64, align 8, !dbg !84
  store i64 0, ptr %i, align 8, !dbg !84, !tbaa !11
    #dbg_declare(ptr %i, !82, !DIExpression(), !85)
  br label %while.cond, !dbg !86

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !86, !tbaa !11
  %catalog2 = load i64, ptr %catalog, align 8, !dbg !86, !tbaa !11
  %s.ptr = inttoptr i64 %catalog2 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !86
  %packages = load i64, ptr %field, align 8, !dbg !86
  %call = call i64 @List.len(i64 %packages), !dbg !86
  %lt = icmp slt i64 %i1, %call, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond, label %while.body, label %while.end, !dbg !86

while.body:                                       ; preds = %while.cond
  %catalog3 = load i64, ptr %catalog, align 8, !dbg !86, !tbaa !11
  %s.ptr4 = inttoptr i64 %catalog3 to ptr, !dbg !86
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !86
  %packages6 = load i64, ptr %field5, align 8, !dbg !86
  %i7 = load i64, ptr %i, align 8, !dbg !86, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %packages6, i64 %i7), !dbg !86
  %pkg_name8 = load i64, ptr %pkg_name, align 8, !dbg !86, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %pkg_name8), !dbg !86
  %cond9 = trunc i64 %streq to i1, !dbg !86
  br i1 %cond9, label %then, label %else, !dbg !86

while.end:                                        ; preds = %while.cond
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !87
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field36, align 8, !dbg !87
  %field37 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !87
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct35, i32 0, i32 2, !dbg !87
  store i64 0, ptr %field38, align 8, !dbg !87
  %struct.i6439 = ptrtoint ptr %struct35 to i64, !dbg !87
  ret i64 %struct.i6439, !dbg !87

then:                                             ; preds = %while.body
  %enf = alloca i64, align 8, !dbg !88
  store i64 0, ptr %enf, align 8, !dbg !88, !tbaa !11
    #dbg_declare(ptr %enf, !83, !DIExpression(), !89)
  %catalog10 = load i64, ptr %catalog, align 8, !dbg !88, !tbaa !11
  %s.ptr11 = inttoptr i64 %catalog10 to ptr, !dbg !88
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !88
  %pkg_enforced = load i64, ptr %field12, align 8, !dbg !88
  %i13 = load i64, ptr %i, align 8, !dbg !88, !tbaa !11
  %tget14 = call i64 @__typed_list_get_8(i64 %pkg_enforced, i64 %i13), !dbg !88
  %eq = icmp eq i64 %tget14, 1, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond15, label %then16, label %else17, !dbg !88

else:                                             ; preds = %while.body
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %i34 = load i64, ptr %i, align 8, !dbg !91, !tbaa !11
  %add = add i64 %i34, 1, !dbg !91
  store i64 %add, ptr %i, align 8, !dbg !91, !tbaa !11
  br label %while.cond, !dbg !91

then16:                                           ; preds = %then
  store i64 1, ptr %enf, align 8, !dbg !92, !tbaa !11
  br label %merge18, !dbg !92

else17:                                           ; preds = %then
  br label %merge18, !dbg !92

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !92
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %catalog19 = load i64, ptr %catalog, align 8, !dbg !90, !tbaa !11
  %s.ptr20 = inttoptr i64 %catalog19 to ptr, !dbg !90
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !90
  %packages22 = load i64, ptr %field21, align 8, !dbg !90
  %i23 = load i64, ptr %i, align 8, !dbg !90, !tbaa !11
  %tget24 = call i64 @__typed_list_get_8(i64 %packages22, i64 %i23), !dbg !90
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !90
  store i64 %tget24, ptr %field25, align 8, !dbg !90
  %catalog26 = load i64, ptr %catalog, align 8, !dbg !90, !tbaa !11
  %s.ptr27 = inttoptr i64 %catalog26 to ptr, !dbg !90
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !90
  %pkg_versions = load i64, ptr %field28, align 8, !dbg !90
  %i29 = load i64, ptr %i, align 8, !dbg !90, !tbaa !11
  %tget30 = call i64 @__typed_list_get_8(i64 %pkg_versions, i64 %i29), !dbg !90
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !90
  store i64 %tget30, ptr %field31, align 8, !dbg !90
  %enf32 = load i64, ptr %enf, align 8, !dbg !90, !tbaa !11
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !90
  store i64 %enf32, ptr %field33, align 8, !dbg !90
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !90
  ret i64 %struct.i64, !dbg !90
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @bom_has_entry(i64 %0, i64 %1) !dbg !93 {
entry:
  %catalog = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %catalog, align 8, !dbg !87
  %pkg_name = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %pkg_name, align 8, !dbg !87
  %i = alloca i64, align 8, !dbg !96
  store i64 0, ptr %i, align 8, !dbg !96, !tbaa !11
    #dbg_declare(ptr %i, !95, !DIExpression(), !97)
  br label %while.cond, !dbg !98

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !98, !tbaa !11
  %catalog2 = load i64, ptr %catalog, align 8, !dbg !98, !tbaa !11
  %s.ptr = inttoptr i64 %catalog2 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !98
  %packages = load i64, ptr %field, align 8, !dbg !98
  %call = call i64 @List.len(i64 %packages), !dbg !98
  %lt = icmp slt i64 %i1, %call, !dbg !98
  %lt.i64 = zext i1 %lt to i64, !dbg !98
  %cond = trunc i64 %lt.i64 to i1, !dbg !98
  br i1 %cond, label %while.body, label %while.end, !dbg !98

while.body:                                       ; preds = %while.cond
  %catalog3 = load i64, ptr %catalog, align 8, !dbg !98, !tbaa !11
  %s.ptr4 = inttoptr i64 %catalog3 to ptr, !dbg !98
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !98
  %packages6 = load i64, ptr %field5, align 8, !dbg !98
  %i7 = load i64, ptr %i, align 8, !dbg !98, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %packages6, i64 %i7), !dbg !98
  %pkg_name8 = load i64, ptr %pkg_name, align 8, !dbg !98, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %pkg_name8), !dbg !98
  %cond9 = trunc i64 %streq to i1, !dbg !98
  br i1 %cond9, label %then, label %else, !dbg !98

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !99

then:                                             ; preds = %while.body
  ret i64 1, !dbg !100

else:                                             ; preds = %while.body
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !101, !tbaa !11
  %add = add i64 %i10, 1, !dbg !101
  store i64 %add, ptr %i, align 8, !dbg !101, !tbaa !11
  br label %while.cond, !dbg !101
}

define i64 @bom_entry_count(i64 %0) !dbg !102 {
entry:
  %catalog = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %catalog, align 8, !dbg !99
  %catalog1 = load i64, ptr %catalog, align 8, !dbg !103, !tbaa !11
  %s.ptr = inttoptr i64 %catalog1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !103
  %packages = load i64, ptr %field, align 8, !dbg !103
  %call = call i64 @List.len(i64 %packages), !dbg !103
  ret i64 %call, !dbg !103
}

define i64 @bom_enforced_count(i64 %0) !dbg !104 {
entry:
  %catalog = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %catalog, align 8, !dbg !103
  %count = alloca i64, align 8, !dbg !108
  store i64 0, ptr %count, align 8, !dbg !108, !tbaa !11
    #dbg_declare(ptr %count, !106, !DIExpression(), !109)
  %i = alloca i64, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !110, !tbaa !11
    #dbg_declare(ptr %i, !107, !DIExpression(), !111)
  br label %while.cond, !dbg !112

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !112, !tbaa !11
  %catalog2 = load i64, ptr %catalog, align 8, !dbg !112, !tbaa !11
  %s.ptr = inttoptr i64 %catalog2 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !112
  %pkg_enforced = load i64, ptr %field, align 8, !dbg !112
  %call = call i64 @List.len(i64 %pkg_enforced), !dbg !112
  %lt = icmp slt i64 %i1, %call, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond, label %while.body, label %while.end, !dbg !112

while.body:                                       ; preds = %while.cond
  %catalog3 = load i64, ptr %catalog, align 8, !dbg !112, !tbaa !11
  %s.ptr4 = inttoptr i64 %catalog3 to ptr, !dbg !112
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !112
  %pkg_enforced6 = load i64, ptr %field5, align 8, !dbg !112
  %i7 = load i64, ptr %i, align 8, !dbg !112, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_enforced6, i64 %i7), !dbg !112
  %eq = icmp eq i64 %tget, 1, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond8, label %then, label %else, !dbg !112

while.end:                                        ; preds = %while.cond
  %count12 = load i64, ptr %count, align 8, !dbg !113, !tbaa !11
  ret i64 %count12, !dbg !113

then:                                             ; preds = %while.body
  %count9 = load i64, ptr %count, align 8, !dbg !114, !tbaa !11
  %add = add i64 %count9, 1, !dbg !114
  store i64 %add, ptr %count, align 8, !dbg !114, !tbaa !11
  br label %merge, !dbg !114

else:                                             ; preds = %while.body
  br label %merge, !dbg !114

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !114
  %i10 = load i64, ptr %i, align 8, !dbg !115, !tbaa !11
  %add11 = add i64 %i10, 1, !dbg !115
  store i64 %add11, ptr %i, align 8, !dbg !115, !tbaa !11
  br label %while.cond, !dbg !115
}

define i64 @bom_is_enforced(i64 %0) !dbg !116 {
entry:
  %catalog = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %catalog, align 8, !dbg !113
  %catalog1 = load i64, ptr %catalog, align 8, !dbg !117, !tbaa !11
  %s.ptr = inttoptr i64 %catalog1 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !117
  %enforced = load i64, ptr %field, align 8, !dbg !117
  ret i64 %enforced, !dbg !117
}

define i64 @bom_resolve_version(i64 %0, i64 %1) !dbg !118 {
entry:
  %catalog = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %catalog, align 8, !dbg !117
  %pkg = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %pkg, align 8, !dbg !117
  %i = alloca i64, align 8, !dbg !121
  store i64 0, ptr %i, align 8, !dbg !121, !tbaa !11
    #dbg_declare(ptr %i, !120, !DIExpression(), !122)
  br label %while.cond, !dbg !123

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !123, !tbaa !11
  %catalog2 = load i64, ptr %catalog, align 8, !dbg !123, !tbaa !11
  %s.ptr = inttoptr i64 %catalog2 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %packages = load i64, ptr %field, align 8, !dbg !123
  %call = call i64 @List.len(i64 %packages), !dbg !123
  %lt = icmp slt i64 %i1, %call, !dbg !123
  %lt.i64 = zext i1 %lt to i64, !dbg !123
  %cond = trunc i64 %lt.i64 to i1, !dbg !123
  br i1 %cond, label %while.body, label %while.end, !dbg !123

while.body:                                       ; preds = %while.cond
  %catalog3 = load i64, ptr %catalog, align 8, !dbg !123, !tbaa !11
  %s.ptr4 = inttoptr i64 %catalog3 to ptr, !dbg !123
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !123
  %packages6 = load i64, ptr %field5, align 8, !dbg !123
  %i7 = load i64, ptr %i, align 8, !dbg !123, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %packages6, i64 %i7), !dbg !123
  %pkg8 = load i64, ptr %pkg, align 8, !dbg !123, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %pkg8), !dbg !123
  %cond9 = trunc i64 %streq to i1, !dbg !123
  br i1 %cond9, label %then, label %else, !dbg !123

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !124

then:                                             ; preds = %while.body
  %catalog10 = load i64, ptr %catalog, align 8, !dbg !125, !tbaa !11
  %s.ptr11 = inttoptr i64 %catalog10 to ptr, !dbg !125
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 4, !dbg !125
  %pkg_versions = load i64, ptr %field12, align 8, !dbg !125
  %i13 = load i64, ptr %i, align 8, !dbg !125, !tbaa !11
  %tget14 = call i64 @__typed_list_get_8(i64 %pkg_versions, i64 %i13), !dbg !125
  ret i64 %tget14, !dbg !125

else:                                             ; preds = %while.body
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %i15 = load i64, ptr %i, align 8, !dbg !126, !tbaa !11
  %add = add i64 %i15, 1, !dbg !126
  store i64 %add, ptr %i, align 8, !dbg !126, !tbaa !11
  br label %while.cond, !dbg !126
}

define i64 @bom_validate_entry_version(i64 %0) !dbg !127 {
entry:
  %version = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %version, align 8, !dbg !124
  %version1 = load i64, ptr %version, align 8, !dbg !124, !tbaa !11
  %call = call i64 @len(i64 %version1), !dbg !124
  %eq = icmp eq i64 %call, 0, !dbg !124
  %eq.i64 = zext i1 %eq to i64, !dbg !124
  %cond = trunc i64 %eq.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %version2 = load i64, ptr %version, align 8, !dbg !131, !tbaa !11
  %chr = call i64 @byte_at(i64 %version2, i64 0), !dbg !131
  %first = alloca i64, align 8, !dbg !131
  store i64 %chr, ptr %first, align 8, !dbg !131
    #dbg_declare(ptr %first, !129, !DIExpression(), !132)
  %call3 = call i64 @is_digit(i64 %chr), !dbg !131
  %cond4 = trunc i64 %call3 to i1, !dbg !131
  br i1 %cond4, label %then5, label %else6, !dbg !131

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !133

else6:                                            ; preds = %merge
  br label %merge7, !dbg !133

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %chr, 62, !dbg !133
  %eq.i649 = zext i1 %eq8 to i64, !dbg !133
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !133
  br i1 %cond10, label %then11, label %else12, !dbg !133

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !134

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !134

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %chr, 60, !dbg !134
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !134
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !134
  br i1 %cond16, label %then17, label %else18, !dbg !134

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !135

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !135

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %chr, 94, !dbg !135
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !135
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !135
  br i1 %cond22, label %then23, label %else24, !dbg !135

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !136

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !136

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %chr, 126, !dbg !136
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !136
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !136
  br i1 %cond28, label %then29, label %else30, !dbg !136

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !137

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !137

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %chr, 61, !dbg !137
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !137
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !137
  br i1 %cond34, label %then35, label %else36, !dbg !137

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !138

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !138

merge37:                                          ; preds = %else36
  %version38 = load i64, ptr %version, align 8, !dbg !138, !tbaa !11
  %call39 = call i64 @starts_with(i64 %version38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !138
  %cond40 = trunc i64 %call39 to i1, !dbg !138
  br i1 %cond40, label %then41, label %else42, !dbg !138

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !139

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !139

merge43:                                          ; preds = %else42
  %version44 = load i64, ptr %version, align 8, !dbg !139, !tbaa !11
  %call45 = call i64 @starts_with(i64 %version44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !139
  %cond46 = trunc i64 %call45 to i1, !dbg !139
  br i1 %cond46, label %then47, label %else48, !dbg !139

then47:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !140

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !140

merge49:                                          ; preds = %else48
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !141
}

declare i64 @starts_with(i64, i64)

define i64 @bom_validate_catalog(i64 %0) !dbg !142 {
entry:
  %catalog = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %catalog, align 8, !dbg !141
  %result = alloca i64, align 8, !dbg !148
  %call = call i64 @bom_create_validation(), !dbg !148
  store i64 %call, ptr %result, align 8, !dbg !148, !tbaa !11
    #dbg_declare(ptr %result, !144, !DIExpression(), !149)
  %catalog1 = load i64, ptr %catalog, align 8, !dbg !148, !tbaa !11
  %s.ptr = inttoptr i64 %catalog1 to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !148
  %name = load i64, ptr %field, align 8, !dbg !148
  %call2 = call i64 @len(i64 %name), !dbg !148
  %eq = icmp eq i64 %call2, 0, !dbg !148
  %eq.i64 = zext i1 %eq to i64, !dbg !148
  %cond = trunc i64 %eq.i64 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !148, !tbaa !11
  %s.ptr4 = inttoptr i64 %result3 to ptr, !dbg !148
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !148
  %errors = load i64, ptr %field5, align 8, !dbg !148
  %call6 = call i64 @List.push(i64 %errors, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !148
  %result7 = load i64, ptr %result, align 8, !dbg !150, !tbaa !11
  %s.ptr8 = inttoptr i64 %result7 to ptr, !dbg !150
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !150
  %error_count = load i64, ptr %field9, align 8, !dbg !150
  %add = add i64 %error_count, 1, !dbg !150
  %result10 = load i64, ptr %result, align 8, !dbg !150, !tbaa !11
  %s.ptr11 = inttoptr i64 %result10 to ptr, !dbg !150
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !150
  store i64 %add, ptr %field12, align 8, !dbg !150
  %result13 = load i64, ptr %result, align 8, !dbg !151, !tbaa !11
  %s.ptr14 = inttoptr i64 %result13 to ptr, !dbg !151
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !151
  store i64 0, ptr %field15, align 8, !dbg !151
  br label %merge, !dbg !151

else:                                             ; preds = %entry
  br label %merge, !dbg !151

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !151
  %catalog16 = load i64, ptr %catalog, align 8, !dbg !151, !tbaa !11
  %s.ptr17 = inttoptr i64 %catalog16 to ptr, !dbg !151
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !151
  %version = load i64, ptr %field18, align 8, !dbg !151
  %call19 = call i64 @len(i64 %version), !dbg !151
  %eq20 = icmp eq i64 %call19, 0, !dbg !151
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !151
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !151
  br i1 %cond22, label %then23, label %else24, !dbg !151

then23:                                           ; preds = %merge
  %result26 = load i64, ptr %result, align 8, !dbg !151, !tbaa !11
  %s.ptr27 = inttoptr i64 %result26 to ptr, !dbg !151
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !151
  %errors29 = load i64, ptr %field28, align 8, !dbg !151
  %call30 = call i64 @List.push(i64 %errors29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !151
  %result31 = load i64, ptr %result, align 8, !dbg !152, !tbaa !11
  %s.ptr32 = inttoptr i64 %result31 to ptr, !dbg !152
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !152
  %error_count34 = load i64, ptr %field33, align 8, !dbg !152
  %add35 = add i64 %error_count34, 1, !dbg !152
  %result36 = load i64, ptr %result, align 8, !dbg !152, !tbaa !11
  %s.ptr37 = inttoptr i64 %result36 to ptr, !dbg !152
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !152
  store i64 %add35, ptr %field38, align 8, !dbg !152
  %result39 = load i64, ptr %result, align 8, !dbg !153, !tbaa !11
  %s.ptr40 = inttoptr i64 %result39 to ptr, !dbg !153
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !153
  store i64 0, ptr %field41, align 8, !dbg !153
  br label %merge25, !dbg !153

else24:                                           ; preds = %merge
  br label %merge25, !dbg !153

merge25:                                          ; preds = %else24, %then23
  %ifval42 = phi i64 [ 0, %then23 ], [ 0, %else24 ], !dbg !153
  %i = alloca i64, align 8, !dbg !154
  store i64 0, ptr %i, align 8, !dbg !154, !tbaa !11
    #dbg_declare(ptr %i, !145, !DIExpression(), !155)
  br label %while.cond, !dbg !156

while.cond:                                       ; preds = %while.end122, %merge25
  %i43 = load i64, ptr %i, align 8, !dbg !156, !tbaa !11
  %catalog44 = load i64, ptr %catalog, align 8, !dbg !156, !tbaa !11
  %s.ptr45 = inttoptr i64 %catalog44 to ptr, !dbg !156
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !156
  %packages = load i64, ptr %field46, align 8, !dbg !156
  %call47 = call i64 @List.len(i64 %packages), !dbg !156
  %lt = icmp slt i64 %i43, %call47, !dbg !156
  %lt.i64 = zext i1 %lt to i64, !dbg !156
  %cond48 = trunc i64 %lt.i64 to i1, !dbg !156
  br i1 %cond48, label %while.body, label %while.end, !dbg !156

while.body:                                       ; preds = %while.cond
  %catalog49 = load i64, ptr %catalog, align 8, !dbg !156, !tbaa !11
  %s.ptr50 = inttoptr i64 %catalog49 to ptr, !dbg !156
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !156
  %packages52 = load i64, ptr %field51, align 8, !dbg !156
  %i53 = load i64, ptr %i, align 8, !dbg !156, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %packages52, i64 %i53), !dbg !156
  %call54 = call i64 @len(i64 %tget), !dbg !156
  %eq55 = icmp eq i64 %call54, 0, !dbg !156
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !156
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !156
  br i1 %cond57, label %then58, label %else59, !dbg !156

while.end:                                        ; preds = %while.cond
  %result178 = load i64, ptr %result, align 8, !dbg !157, !tbaa !11
  ret i64 %result178, !dbg !157

then58:                                           ; preds = %while.body
  %result61 = load i64, ptr %result, align 8, !dbg !156, !tbaa !11
  %s.ptr62 = inttoptr i64 %result61 to ptr, !dbg !156
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !156
  %errors64 = load i64, ptr %field63, align 8, !dbg !156
  %i65 = load i64, ptr %i, align 8, !dbg !156, !tbaa !11
  %istr = call i64 @__vela_i64_to_string(i64 %i65), !dbg !156
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %istr), !dbg !156
  %concat66 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !156
  %call67 = call i64 @List.push(i64 %errors64, i64 %concat66), !dbg !156
  %result68 = load i64, ptr %result, align 8, !dbg !158, !tbaa !11
  %s.ptr69 = inttoptr i64 %result68 to ptr, !dbg !158
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 1, !dbg !158
  %error_count71 = load i64, ptr %field70, align 8, !dbg !158
  %add72 = add i64 %error_count71, 1, !dbg !158
  %result73 = load i64, ptr %result, align 8, !dbg !158, !tbaa !11
  %s.ptr74 = inttoptr i64 %result73 to ptr, !dbg !158
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !158
  store i64 %add72, ptr %field75, align 8, !dbg !158
  %result76 = load i64, ptr %result, align 8, !dbg !159, !tbaa !11
  %s.ptr77 = inttoptr i64 %result76 to ptr, !dbg !159
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 0, !dbg !159
  store i64 0, ptr %field78, align 8, !dbg !159
  br label %merge60, !dbg !159

else59:                                           ; preds = %while.body
  br label %merge60, !dbg !159

merge60:                                          ; preds = %else59, %then58
  %ifval79 = phi i64 [ 0, %then58 ], [ 0, %else59 ], !dbg !159
  %catalog80 = load i64, ptr %catalog, align 8, !dbg !160, !tbaa !11
  %s.ptr81 = inttoptr i64 %catalog80 to ptr, !dbg !160
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 4, !dbg !160
  %pkg_versions = load i64, ptr %field82, align 8, !dbg !160
  %i83 = load i64, ptr %i, align 8, !dbg !160, !tbaa !11
  %tget84 = call i64 @__typed_list_get_8(i64 %pkg_versions, i64 %i83), !dbg !160
  %call85 = call i64 @bom_validate_entry_version(i64 %tget84), !dbg !160
  %ver_err = alloca i64, align 8, !dbg !160
  store i64 %call85, ptr %ver_err, align 8, !dbg !160
    #dbg_declare(ptr %ver_err, !146, !DIExpression(), !161)
  %call86 = call i64 @len(i64 %call85), !dbg !160
  %gt = icmp sgt i64 %call86, 0, !dbg !160
  %gt.i64 = zext i1 %gt to i64, !dbg !160
  %cond87 = trunc i64 %gt.i64 to i1, !dbg !160
  br i1 %cond87, label %then88, label %else89, !dbg !160

then88:                                           ; preds = %merge60
  %result91 = load i64, ptr %result, align 8, !dbg !160, !tbaa !11
  %s.ptr92 = inttoptr i64 %result91 to ptr, !dbg !160
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 2, !dbg !160
  %errors94 = load i64, ptr %field93, align 8, !dbg !160
  %catalog95 = load i64, ptr %catalog, align 8, !dbg !160, !tbaa !11
  %s.ptr96 = inttoptr i64 %catalog95 to ptr, !dbg !160
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 3, !dbg !160
  %packages98 = load i64, ptr %field97, align 8, !dbg !160
  %i99 = load i64, ptr %i, align 8, !dbg !160, !tbaa !11
  %tget100 = call i64 @__typed_list_get_8(i64 %packages98, i64 %i99), !dbg !160
  %istr101 = call i64 @__vela_i64_to_string(i64 %tget100), !dbg !160
  %concat102 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %istr101), !dbg !160
  %concat103 = call i64 @__vela_string_concat(i64 %concat102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !160
  %concat104 = call i64 @__vela_string_concat(i64 %concat103, i64 %call85), !dbg !160
  %call105 = call i64 @List.push(i64 %errors94, i64 %concat104), !dbg !160
  %result106 = load i64, ptr %result, align 8, !dbg !162, !tbaa !11
  %s.ptr107 = inttoptr i64 %result106 to ptr, !dbg !162
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 1, !dbg !162
  %error_count109 = load i64, ptr %field108, align 8, !dbg !162
  %add110 = add i64 %error_count109, 1, !dbg !162
  %result111 = load i64, ptr %result, align 8, !dbg !162, !tbaa !11
  %s.ptr112 = inttoptr i64 %result111 to ptr, !dbg !162
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 1, !dbg !162
  store i64 %add110, ptr %field113, align 8, !dbg !162
  %result114 = load i64, ptr %result, align 8, !dbg !163, !tbaa !11
  %s.ptr115 = inttoptr i64 %result114 to ptr, !dbg !163
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 0, !dbg !163
  store i64 0, ptr %field116, align 8, !dbg !163
  br label %merge90, !dbg !163

else89:                                           ; preds = %merge60
  br label %merge90, !dbg !163

merge90:                                          ; preds = %else89, %then88
  %ifval117 = phi i64 [ 0, %then88 ], [ 0, %else89 ], !dbg !163
  %j = alloca i64, align 8, !dbg !164
  %i118 = load i64, ptr %i, align 8, !dbg !164, !tbaa !11
  %add119 = add i64 %i118, 1, !dbg !164
  store i64 %add119, ptr %j, align 8, !dbg !164, !tbaa !11
    #dbg_declare(ptr %j, !147, !DIExpression(), !165)
  br label %while.cond120, !dbg !166

while.cond120:                                    ; preds = %merge149, %merge90
  %j123 = load i64, ptr %j, align 8, !dbg !166, !tbaa !11
  %catalog124 = load i64, ptr %catalog, align 8, !dbg !166, !tbaa !11
  %s.ptr125 = inttoptr i64 %catalog124 to ptr, !dbg !166
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 3, !dbg !166
  %packages127 = load i64, ptr %field126, align 8, !dbg !166
  %call128 = call i64 @List.len(i64 %packages127), !dbg !166
  %lt129 = icmp slt i64 %j123, %call128, !dbg !166
  %lt.i64130 = zext i1 %lt129 to i64, !dbg !166
  %cond131 = trunc i64 %lt.i64130 to i1, !dbg !166
  br i1 %cond131, label %while.body121, label %while.end122, !dbg !166

while.body121:                                    ; preds = %while.cond120
  %catalog132 = load i64, ptr %catalog, align 8, !dbg !166, !tbaa !11
  %s.ptr133 = inttoptr i64 %catalog132 to ptr, !dbg !166
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 3, !dbg !166
  %packages135 = load i64, ptr %field134, align 8, !dbg !166
  %i136 = load i64, ptr %i, align 8, !dbg !166, !tbaa !11
  %tget137 = call i64 @__typed_list_get_8(i64 %packages135, i64 %i136), !dbg !166
  %catalog138 = load i64, ptr %catalog, align 8, !dbg !166, !tbaa !11
  %s.ptr139 = inttoptr i64 %catalog138 to ptr, !dbg !166
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 3, !dbg !166
  %packages141 = load i64, ptr %field140, align 8, !dbg !166
  %j142 = load i64, ptr %j, align 8, !dbg !166, !tbaa !11
  %tget143 = call i64 @__typed_list_get_8(i64 %packages141, i64 %j142), !dbg !166
  %eq144 = icmp eq i64 %tget137, %tget143, !dbg !166
  %eq.i64145 = zext i1 %eq144 to i64, !dbg !166
  %cond146 = trunc i64 %eq.i64145 to i1, !dbg !166
  br i1 %cond146, label %then147, label %else148, !dbg !166

while.end122:                                     ; preds = %while.cond120
  %i176 = load i64, ptr %i, align 8, !dbg !167, !tbaa !11
  %add177 = add i64 %i176, 1, !dbg !167
  store i64 %add177, ptr %i, align 8, !dbg !167, !tbaa !11
  br label %while.cond, !dbg !167

then147:                                          ; preds = %while.body121
  %result150 = load i64, ptr %result, align 8, !dbg !166, !tbaa !11
  %s.ptr151 = inttoptr i64 %result150 to ptr, !dbg !166
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 3, !dbg !166
  %warnings = load i64, ptr %field152, align 8, !dbg !166
  %catalog153 = load i64, ptr %catalog, align 8, !dbg !166, !tbaa !11
  %s.ptr154 = inttoptr i64 %catalog153 to ptr, !dbg !166
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 3, !dbg !166
  %packages156 = load i64, ptr %field155, align 8, !dbg !166
  %i157 = load i64, ptr %i, align 8, !dbg !166, !tbaa !11
  %tget158 = call i64 @__typed_list_get_8(i64 %packages156, i64 %i157), !dbg !166
  %istr159 = call i64 @__vela_i64_to_string(i64 %tget158), !dbg !166
  %concat160 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %istr159), !dbg !166
  %call161 = call i64 @List.push(i64 %warnings, i64 %concat160), !dbg !166
  %result162 = load i64, ptr %result, align 8, !dbg !168, !tbaa !11
  %s.ptr163 = inttoptr i64 %result162 to ptr, !dbg !168
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 1, !dbg !168
  %error_count165 = load i64, ptr %field164, align 8, !dbg !168
  %add166 = add i64 %error_count165, 1, !dbg !168
  %result167 = load i64, ptr %result, align 8, !dbg !168, !tbaa !11
  %s.ptr168 = inttoptr i64 %result167 to ptr, !dbg !168
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr168, i32 0, i32 1, !dbg !168
  store i64 %add166, ptr %field169, align 8, !dbg !168
  %result170 = load i64, ptr %result, align 8, !dbg !169, !tbaa !11
  %s.ptr171 = inttoptr i64 %result170 to ptr, !dbg !169
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 0, !dbg !169
  store i64 0, ptr %field172, align 8, !dbg !169
  br label %merge149, !dbg !169

else148:                                          ; preds = %while.body121
  br label %merge149, !dbg !169

merge149:                                         ; preds = %else148, %then147
  %ifval173 = phi i64 [ 0, %then147 ], [ 0, %else148 ], !dbg !169
  %j174 = load i64, ptr %j, align 8, !dbg !170, !tbaa !11
  %add175 = add i64 %j174, 1, !dbg !170
  store i64 %add175, ptr %j, align 8, !dbg !170, !tbaa !11
  br label %while.cond120, !dbg !170
}

declare i64 @__vela_i64_to_string(i64)

define i64 @bom_merge_catalogs(i64 %0, i64 %1) !dbg !171 {
entry:
  %a = alloca i64, align 8, !dbg !157
  store i64 %0, ptr %a, align 8, !dbg !157
  %b = alloca i64, align 8, !dbg !157
  store i64 %1, ptr %b, align 8, !dbg !157
  %merged = alloca i64, align 8, !dbg !180
  %a1 = load i64, ptr %a, align 8, !dbg !180, !tbaa !11
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !180
  %name = load i64, ptr %field, align 8, !dbg !180
  %a2 = load i64, ptr %a, align 8, !dbg !180, !tbaa !11
  %s.ptr3 = inttoptr i64 %a2 to ptr, !dbg !180
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !180
  %version = load i64, ptr %field4, align 8, !dbg !180
  %call = call i64 @bom_create_catalog(i64 %name, i64 %version), !dbg !180
  store i64 %call, ptr %merged, align 8, !dbg !180, !tbaa !11
    #dbg_declare(ptr %merged, !173, !DIExpression(), !181)
  %a5 = load i64, ptr %a, align 8, !dbg !180, !tbaa !11
  %s.ptr6 = inttoptr i64 %a5 to ptr, !dbg !180
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !180
  %enforced = load i64, ptr %field7, align 8, !dbg !180
  %cond = trunc i64 %enforced to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

then:                                             ; preds = %entry
  %merged8 = load i64, ptr %merged, align 8, !dbg !182, !tbaa !11
  %s.ptr9 = inttoptr i64 %merged8 to ptr, !dbg !182
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !182
  store i64 1, ptr %field10, align 8, !dbg !182
  br label %merge, !dbg !182

else:                                             ; preds = %entry
  br label %merge, !dbg !182

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !182
  %b11 = load i64, ptr %b, align 8, !dbg !182, !tbaa !11
  %s.ptr12 = inttoptr i64 %b11 to ptr, !dbg !182
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !182
  %enforced14 = load i64, ptr %field13, align 8, !dbg !182
  %cond15 = trunc i64 %enforced14 to i1, !dbg !182
  br i1 %cond15, label %then16, label %else17, !dbg !182

then16:                                           ; preds = %merge
  %merged19 = load i64, ptr %merged, align 8, !dbg !183, !tbaa !11
  %s.ptr20 = inttoptr i64 %merged19 to ptr, !dbg !183
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !183
  store i64 1, ptr %field21, align 8, !dbg !183
  br label %merge18, !dbg !183

else17:                                           ; preds = %merge
  br label %merge18, !dbg !183

merge18:                                          ; preds = %else17, %then16
  %ifval22 = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !183
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184, !tbaa !11
    #dbg_declare(ptr %i, !174, !DIExpression(), !185)
  br label %while.cond, !dbg !186

while.cond:                                       ; preds = %merge98, %merge18
  %i23 = load i64, ptr %i, align 8, !dbg !186, !tbaa !11
  %a24 = load i64, ptr %a, align 8, !dbg !186, !tbaa !11
  %s.ptr25 = inttoptr i64 %a24 to ptr, !dbg !186
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !186
  %packages = load i64, ptr %field26, align 8, !dbg !186
  %call27 = call i64 @List.len(i64 %packages), !dbg !186
  %lt = icmp slt i64 %i23, %call27, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond28 = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond28, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %overridden = alloca i64, align 8, !dbg !187
  store i64 0, ptr %overridden, align 8, !dbg !187, !tbaa !11
    #dbg_declare(ptr %overridden, !175, !DIExpression(), !188)
  %j = alloca i64, align 8, !dbg !189
  store i64 0, ptr %j, align 8, !dbg !189, !tbaa !11
    #dbg_declare(ptr %j, !176, !DIExpression(), !190)
  br label %while.cond29, !dbg !191

while.end:                                        ; preds = %while.cond
  %k = alloca i64, align 8, !dbg !192
  store i64 0, ptr %k, align 8, !dbg !192, !tbaa !11
    #dbg_declare(ptr %k, !177, !DIExpression(), !193)
  br label %while.cond135, !dbg !194

while.cond29:                                     ; preds = %merge55, %while.body
  %j32 = load i64, ptr %j, align 8, !dbg !191, !tbaa !11
  %b33 = load i64, ptr %b, align 8, !dbg !191, !tbaa !11
  %s.ptr34 = inttoptr i64 %b33 to ptr, !dbg !191
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !191
  %packages36 = load i64, ptr %field35, align 8, !dbg !191
  %call37 = call i64 @List.len(i64 %packages36), !dbg !191
  %lt38 = icmp slt i64 %j32, %call37, !dbg !191
  %lt.i6439 = zext i1 %lt38 to i64, !dbg !191
  %cond40 = trunc i64 %lt.i6439 to i1, !dbg !191
  br i1 %cond40, label %while.body30, label %while.end31, !dbg !191

while.body30:                                     ; preds = %while.cond29
  %a41 = load i64, ptr %a, align 8, !dbg !191, !tbaa !11
  %s.ptr42 = inttoptr i64 %a41 to ptr, !dbg !191
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !191
  %packages44 = load i64, ptr %field43, align 8, !dbg !191
  %i45 = load i64, ptr %i, align 8, !dbg !191, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %packages44, i64 %i45), !dbg !191
  %b46 = load i64, ptr %b, align 8, !dbg !191, !tbaa !11
  %s.ptr47 = inttoptr i64 %b46 to ptr, !dbg !191
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !191
  %packages49 = load i64, ptr %field48, align 8, !dbg !191
  %j50 = load i64, ptr %j, align 8, !dbg !191, !tbaa !11
  %tget51 = call i64 @__typed_list_get_8(i64 %packages49, i64 %j50), !dbg !191
  %eq = icmp eq i64 %tget, %tget51, !dbg !191
  %eq.i64 = zext i1 %eq to i64, !dbg !191
  %cond52 = trunc i64 %eq.i64 to i1, !dbg !191
  br i1 %cond52, label %then53, label %else54, !dbg !191

while.end31:                                      ; preds = %while.cond29
  %overridden94 = load i64, ptr %overridden, align 8, !dbg !195, !tbaa !11
  %not.cmp = icmp eq i64 %overridden94, 0, !dbg !195
  %not = zext i1 %not.cmp to i64, !dbg !195
  %cond95 = trunc i64 %not to i1, !dbg !195
  br i1 %cond95, label %then96, label %else97, !dbg !195

then53:                                           ; preds = %while.body30
  %merged56 = load i64, ptr %merged, align 8, !dbg !191, !tbaa !11
  %s.ptr57 = inttoptr i64 %merged56 to ptr, !dbg !191
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 3, !dbg !191
  %packages59 = load i64, ptr %field58, align 8, !dbg !191
  %b60 = load i64, ptr %b, align 8, !dbg !191, !tbaa !11
  %s.ptr61 = inttoptr i64 %b60 to ptr, !dbg !191
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 3, !dbg !191
  %packages63 = load i64, ptr %field62, align 8, !dbg !191
  %j64 = load i64, ptr %j, align 8, !dbg !191, !tbaa !11
  %tget65 = call i64 @__typed_list_get_8(i64 %packages63, i64 %j64), !dbg !191
  %call66 = call i64 @List.push(i64 %packages59, i64 %tget65), !dbg !191
  %merged67 = load i64, ptr %merged, align 8, !dbg !191, !tbaa !11
  %s.ptr68 = inttoptr i64 %merged67 to ptr, !dbg !191
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 4, !dbg !191
  %pkg_versions = load i64, ptr %field69, align 8, !dbg !191
  %b70 = load i64, ptr %b, align 8, !dbg !191, !tbaa !11
  %s.ptr71 = inttoptr i64 %b70 to ptr, !dbg !191
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 4, !dbg !191
  %pkg_versions73 = load i64, ptr %field72, align 8, !dbg !191
  %j74 = load i64, ptr %j, align 8, !dbg !191, !tbaa !11
  %tget75 = call i64 @__typed_list_get_8(i64 %pkg_versions73, i64 %j74), !dbg !191
  %call76 = call i64 @List.push(i64 %pkg_versions, i64 %tget75), !dbg !191
  %merged77 = load i64, ptr %merged, align 8, !dbg !191, !tbaa !11
  %s.ptr78 = inttoptr i64 %merged77 to ptr, !dbg !191
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 5, !dbg !191
  %pkg_enforced = load i64, ptr %field79, align 8, !dbg !191
  %b80 = load i64, ptr %b, align 8, !dbg !191, !tbaa !11
  %s.ptr81 = inttoptr i64 %b80 to ptr, !dbg !191
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 5, !dbg !191
  %pkg_enforced83 = load i64, ptr %field82, align 8, !dbg !191
  %j84 = load i64, ptr %j, align 8, !dbg !191, !tbaa !11
  %tget85 = call i64 @__typed_list_get_8(i64 %pkg_enforced83, i64 %j84), !dbg !191
  %call86 = call i64 @List.push(i64 %pkg_enforced, i64 %tget85), !dbg !191
  store i64 1, ptr %overridden, align 8, !dbg !196, !tbaa !11
  %b87 = load i64, ptr %b, align 8, !dbg !197, !tbaa !11
  %s.ptr88 = inttoptr i64 %b87 to ptr, !dbg !197
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 3, !dbg !197
  %packages90 = load i64, ptr %field89, align 8, !dbg !197
  %call91 = call i64 @List.len(i64 %packages90), !dbg !197
  store i64 %call91, ptr %j, align 8, !dbg !197, !tbaa !11
  br label %merge55, !dbg !197

else54:                                           ; preds = %while.body30
  br label %merge55, !dbg !197

merge55:                                          ; preds = %else54, %then53
  %ifval92 = phi i64 [ %call91, %then53 ], [ 0, %else54 ], !dbg !197
  %j93 = load i64, ptr %j, align 8, !dbg !195, !tbaa !11
  %add = add i64 %j93, 1, !dbg !195
  store i64 %add, ptr %j, align 8, !dbg !195, !tbaa !11
  br label %while.cond29, !dbg !195

then96:                                           ; preds = %while.end31
  %merged99 = load i64, ptr %merged, align 8, !dbg !195, !tbaa !11
  %s.ptr100 = inttoptr i64 %merged99 to ptr, !dbg !195
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 3, !dbg !195
  %packages102 = load i64, ptr %field101, align 8, !dbg !195
  %a103 = load i64, ptr %a, align 8, !dbg !195, !tbaa !11
  %s.ptr104 = inttoptr i64 %a103 to ptr, !dbg !195
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 3, !dbg !195
  %packages106 = load i64, ptr %field105, align 8, !dbg !195
  %i107 = load i64, ptr %i, align 8, !dbg !195, !tbaa !11
  %tget108 = call i64 @__typed_list_get_8(i64 %packages106, i64 %i107), !dbg !195
  %call109 = call i64 @List.push(i64 %packages102, i64 %tget108), !dbg !195
  %merged110 = load i64, ptr %merged, align 8, !dbg !195, !tbaa !11
  %s.ptr111 = inttoptr i64 %merged110 to ptr, !dbg !195
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 4, !dbg !195
  %pkg_versions113 = load i64, ptr %field112, align 8, !dbg !195
  %a114 = load i64, ptr %a, align 8, !dbg !195, !tbaa !11
  %s.ptr115 = inttoptr i64 %a114 to ptr, !dbg !195
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 4, !dbg !195
  %pkg_versions117 = load i64, ptr %field116, align 8, !dbg !195
  %i118 = load i64, ptr %i, align 8, !dbg !195, !tbaa !11
  %tget119 = call i64 @__typed_list_get_8(i64 %pkg_versions117, i64 %i118), !dbg !195
  %call120 = call i64 @List.push(i64 %pkg_versions113, i64 %tget119), !dbg !195
  %merged121 = load i64, ptr %merged, align 8, !dbg !195, !tbaa !11
  %s.ptr122 = inttoptr i64 %merged121 to ptr, !dbg !195
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 5, !dbg !195
  %pkg_enforced124 = load i64, ptr %field123, align 8, !dbg !195
  %a125 = load i64, ptr %a, align 8, !dbg !195, !tbaa !11
  %s.ptr126 = inttoptr i64 %a125 to ptr, !dbg !195
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 5, !dbg !195
  %pkg_enforced128 = load i64, ptr %field127, align 8, !dbg !195
  %i129 = load i64, ptr %i, align 8, !dbg !195, !tbaa !11
  %tget130 = call i64 @__typed_list_get_8(i64 %pkg_enforced128, i64 %i129), !dbg !195
  %call131 = call i64 @List.push(i64 %pkg_enforced124, i64 %tget130), !dbg !195
  br label %merge98, !dbg !195

else97:                                           ; preds = %while.end31
  br label %merge98, !dbg !195

merge98:                                          ; preds = %else97, %then96
  %ifval132 = phi i64 [ %call131, %then96 ], [ 0, %else97 ], !dbg !195
  %i133 = load i64, ptr %i, align 8, !dbg !198, !tbaa !11
  %add134 = add i64 %i133, 1, !dbg !198
  store i64 %add134, ptr %i, align 8, !dbg !198, !tbaa !11
  br label %while.cond, !dbg !198

while.cond135:                                    ; preds = %merge191, %while.end
  %k138 = load i64, ptr %k, align 8, !dbg !194, !tbaa !11
  %b139 = load i64, ptr %b, align 8, !dbg !194, !tbaa !11
  %s.ptr140 = inttoptr i64 %b139 to ptr, !dbg !194
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 3, !dbg !194
  %packages142 = load i64, ptr %field141, align 8, !dbg !194
  %call143 = call i64 @List.len(i64 %packages142), !dbg !194
  %lt144 = icmp slt i64 %k138, %call143, !dbg !194
  %lt.i64145 = zext i1 %lt144 to i64, !dbg !194
  %cond146 = trunc i64 %lt.i64145 to i1, !dbg !194
  br i1 %cond146, label %while.body136, label %while.end137, !dbg !194

while.body136:                                    ; preds = %while.cond135
  %found = alloca i64, align 8, !dbg !199
  store i64 0, ptr %found, align 8, !dbg !199, !tbaa !11
    #dbg_declare(ptr %found, !178, !DIExpression(), !200)
  %m = alloca i64, align 8, !dbg !201
  store i64 0, ptr %m, align 8, !dbg !201, !tbaa !11
    #dbg_declare(ptr %m, !179, !DIExpression(), !202)
  br label %while.cond147, !dbg !203

while.end137:                                     ; preds = %while.cond135
  %merged228 = load i64, ptr %merged, align 8, !dbg !204, !tbaa !11
  ret i64 %merged228, !dbg !204

while.cond147:                                    ; preds = %merge176, %while.body136
  %m150 = load i64, ptr %m, align 8, !dbg !203, !tbaa !11
  %a151 = load i64, ptr %a, align 8, !dbg !203, !tbaa !11
  %s.ptr152 = inttoptr i64 %a151 to ptr, !dbg !203
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 3, !dbg !203
  %packages154 = load i64, ptr %field153, align 8, !dbg !203
  %call155 = call i64 @List.len(i64 %packages154), !dbg !203
  %lt156 = icmp slt i64 %m150, %call155, !dbg !203
  %lt.i64157 = zext i1 %lt156 to i64, !dbg !203
  %cond158 = trunc i64 %lt.i64157 to i1, !dbg !203
  br i1 %cond158, label %while.body148, label %while.end149, !dbg !203

while.body148:                                    ; preds = %while.cond147
  %a159 = load i64, ptr %a, align 8, !dbg !203, !tbaa !11
  %s.ptr160 = inttoptr i64 %a159 to ptr, !dbg !203
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 3, !dbg !203
  %packages162 = load i64, ptr %field161, align 8, !dbg !203
  %m163 = load i64, ptr %m, align 8, !dbg !203, !tbaa !11
  %tget164 = call i64 @__typed_list_get_8(i64 %packages162, i64 %m163), !dbg !203
  %b165 = load i64, ptr %b, align 8, !dbg !203, !tbaa !11
  %s.ptr166 = inttoptr i64 %b165 to ptr, !dbg !203
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr166, i32 0, i32 3, !dbg !203
  %packages168 = load i64, ptr %field167, align 8, !dbg !203
  %k169 = load i64, ptr %k, align 8, !dbg !203, !tbaa !11
  %tget170 = call i64 @__typed_list_get_8(i64 %packages168, i64 %k169), !dbg !203
  %eq171 = icmp eq i64 %tget164, %tget170, !dbg !203
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !203
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !203
  br i1 %cond173, label %then174, label %else175, !dbg !203

while.end149:                                     ; preds = %while.cond147
  %found185 = load i64, ptr %found, align 8, !dbg !205, !tbaa !11
  %not.cmp186 = icmp eq i64 %found185, 0, !dbg !205
  %not187 = zext i1 %not.cmp186 to i64, !dbg !205
  %cond188 = trunc i64 %not187 to i1, !dbg !205
  br i1 %cond188, label %then189, label %else190, !dbg !205

then174:                                          ; preds = %while.body148
  store i64 1, ptr %found, align 8, !dbg !206, !tbaa !11
  %a177 = load i64, ptr %a, align 8, !dbg !207, !tbaa !11
  %s.ptr178 = inttoptr i64 %a177 to ptr, !dbg !207
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 3, !dbg !207
  %packages180 = load i64, ptr %field179, align 8, !dbg !207
  %call181 = call i64 @List.len(i64 %packages180), !dbg !207
  store i64 %call181, ptr %m, align 8, !dbg !207, !tbaa !11
  br label %merge176, !dbg !207

else175:                                          ; preds = %while.body148
  br label %merge176, !dbg !207

merge176:                                         ; preds = %else175, %then174
  %ifval182 = phi i64 [ %call181, %then174 ], [ 0, %else175 ], !dbg !207
  %m183 = load i64, ptr %m, align 8, !dbg !205, !tbaa !11
  %add184 = add i64 %m183, 1, !dbg !205
  store i64 %add184, ptr %m, align 8, !dbg !205, !tbaa !11
  br label %while.cond147, !dbg !205

then189:                                          ; preds = %while.end149
  %merged192 = load i64, ptr %merged, align 8, !dbg !205, !tbaa !11
  %s.ptr193 = inttoptr i64 %merged192 to ptr, !dbg !205
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr193, i32 0, i32 3, !dbg !205
  %packages195 = load i64, ptr %field194, align 8, !dbg !205
  %b196 = load i64, ptr %b, align 8, !dbg !205, !tbaa !11
  %s.ptr197 = inttoptr i64 %b196 to ptr, !dbg !205
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr197, i32 0, i32 3, !dbg !205
  %packages199 = load i64, ptr %field198, align 8, !dbg !205
  %k200 = load i64, ptr %k, align 8, !dbg !205, !tbaa !11
  %tget201 = call i64 @__typed_list_get_8(i64 %packages199, i64 %k200), !dbg !205
  %call202 = call i64 @List.push(i64 %packages195, i64 %tget201), !dbg !205
  %merged203 = load i64, ptr %merged, align 8, !dbg !205, !tbaa !11
  %s.ptr204 = inttoptr i64 %merged203 to ptr, !dbg !205
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr204, i32 0, i32 4, !dbg !205
  %pkg_versions206 = load i64, ptr %field205, align 8, !dbg !205
  %b207 = load i64, ptr %b, align 8, !dbg !205, !tbaa !11
  %s.ptr208 = inttoptr i64 %b207 to ptr, !dbg !205
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 4, !dbg !205
  %pkg_versions210 = load i64, ptr %field209, align 8, !dbg !205
  %k211 = load i64, ptr %k, align 8, !dbg !205, !tbaa !11
  %tget212 = call i64 @__typed_list_get_8(i64 %pkg_versions210, i64 %k211), !dbg !205
  %call213 = call i64 @List.push(i64 %pkg_versions206, i64 %tget212), !dbg !205
  %merged214 = load i64, ptr %merged, align 8, !dbg !205, !tbaa !11
  %s.ptr215 = inttoptr i64 %merged214 to ptr, !dbg !205
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 5, !dbg !205
  %pkg_enforced217 = load i64, ptr %field216, align 8, !dbg !205
  %b218 = load i64, ptr %b, align 8, !dbg !205, !tbaa !11
  %s.ptr219 = inttoptr i64 %b218 to ptr, !dbg !205
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr219, i32 0, i32 5, !dbg !205
  %pkg_enforced221 = load i64, ptr %field220, align 8, !dbg !205
  %k222 = load i64, ptr %k, align 8, !dbg !205, !tbaa !11
  %tget223 = call i64 @__typed_list_get_8(i64 %pkg_enforced221, i64 %k222), !dbg !205
  %call224 = call i64 @List.push(i64 %pkg_enforced217, i64 %tget223), !dbg !205
  br label %merge191, !dbg !205

else190:                                          ; preds = %while.end149
  br label %merge191, !dbg !205

merge191:                                         ; preds = %else190, %then189
  %ifval225 = phi i64 [ %call224, %then189 ], [ 0, %else190 ], !dbg !205
  %k226 = load i64, ptr %k, align 8, !dbg !208, !tbaa !11
  %add227 = add i64 %k226, 1, !dbg !208
  store i64 %add227, ptr %k, align 8, !dbg !208, !tbaa !11
  br label %while.cond135, !dbg !208
}

define i64 @bom_format_text(i64 %0) !dbg !209 {
entry:
  %catalog = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %catalog, align 8, !dbg !204
  %out = alloca i64, align 8, !dbg !214
  %catalog1 = load i64, ptr %catalog, align 8, !dbg !214, !tbaa !11
  %s.ptr = inttoptr i64 %catalog1 to ptr, !dbg !214
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !214
  %name = load i64, ptr %field, align 8, !dbg !214
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %name), !dbg !214
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !214
  %catalog3 = load i64, ptr %catalog, align 8, !dbg !214, !tbaa !11
  %s.ptr4 = inttoptr i64 %catalog3 to ptr, !dbg !214
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !214
  %version = load i64, ptr %field5, align 8, !dbg !214
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %version), !dbg !214
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !214
  store i64 %concat7, ptr %out, align 8, !dbg !214, !tbaa !11
    #dbg_declare(ptr %out, !211, !DIExpression(), !215)
  %catalog8 = load i64, ptr %catalog, align 8, !dbg !214, !tbaa !11
  %s.ptr9 = inttoptr i64 %catalog8 to ptr, !dbg !214
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !214
  %enforced = load i64, ptr %field10, align 8, !dbg !214
  %cond = trunc i64 %enforced to i1, !dbg !214
  br i1 %cond, label %then, label %else, !dbg !214

then:                                             ; preds = %entry
  %out11 = load i64, ptr %out, align 8, !dbg !216, !tbaa !11
  %istr = call i64 @__vela_i64_to_string(i64 %out11), !dbg !216
  %concat12 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !216
  store i64 %concat12, ptr %out, align 8, !dbg !216, !tbaa !11
  br label %merge, !dbg !216

else:                                             ; preds = %entry
  %out13 = load i64, ptr %out, align 8, !dbg !217, !tbaa !11
  %istr14 = call i64 @__vela_i64_to_string(i64 %out13), !dbg !217
  %concat15 = call i64 @__vela_string_concat(i64 %istr14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !217
  store i64 %concat15, ptr %out, align 8, !dbg !217, !tbaa !11
  br label %merge, !dbg !217

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat12, %then ], [ %concat15, %else ], !dbg !217
  %out16 = load i64, ptr %out, align 8, !dbg !218, !tbaa !11
  %istr17 = call i64 @__vela_i64_to_string(i64 %out16), !dbg !218
  %concat18 = call i64 @__vela_string_concat(i64 %istr17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !218
  %catalog19 = load i64, ptr %catalog, align 8, !dbg !218, !tbaa !11
  %s.ptr20 = inttoptr i64 %catalog19 to ptr, !dbg !218
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !218
  %packages = load i64, ptr %field21, align 8, !dbg !218
  %call = call i64 @List.len(i64 %packages), !dbg !218
  %istr22 = call i64 @__vela_i64_to_string(i64 %call), !dbg !218
  %concat23 = call i64 @__vela_string_concat(i64 %concat18, i64 %istr22), !dbg !218
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !218
  store i64 %concat24, ptr %out, align 8, !dbg !218, !tbaa !11
  %i = alloca i64, align 8, !dbg !219
  store i64 0, ptr %i, align 8, !dbg !219, !tbaa !11
    #dbg_declare(ptr %i, !212, !DIExpression(), !220)
  br label %while.cond, !dbg !221

while.cond:                                       ; preds = %merge39, %merge
  %i25 = load i64, ptr %i, align 8, !dbg !221, !tbaa !11
  %catalog26 = load i64, ptr %catalog, align 8, !dbg !221, !tbaa !11
  %s.ptr27 = inttoptr i64 %catalog26 to ptr, !dbg !221
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !221
  %packages29 = load i64, ptr %field28, align 8, !dbg !221
  %call30 = call i64 @List.len(i64 %packages29), !dbg !221
  %lt = icmp slt i64 %i25, %call30, !dbg !221
  %lt.i64 = zext i1 %lt to i64, !dbg !221
  %cond31 = trunc i64 %lt.i64 to i1, !dbg !221
  br i1 %cond31, label %while.body, label %while.end, !dbg !221

while.body:                                       ; preds = %while.cond
  %strength = alloca i64, align 8, !dbg !222
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %strength, align 8, !dbg !222, !tbaa !11
    #dbg_declare(ptr %strength, !213, !DIExpression(), !223)
  %catalog32 = load i64, ptr %catalog, align 8, !dbg !222, !tbaa !11
  %s.ptr33 = inttoptr i64 %catalog32 to ptr, !dbg !222
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 5, !dbg !222
  %pkg_enforced = load i64, ptr %field34, align 8, !dbg !222
  %i35 = load i64, ptr %i, align 8, !dbg !222, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_enforced, i64 %i35), !dbg !222
  %eq = icmp eq i64 %tget, 1, !dbg !222
  %eq.i64 = zext i1 %eq to i64, !dbg !222
  %cond36 = trunc i64 %eq.i64 to i1, !dbg !222
  br i1 %cond36, label %then37, label %else38, !dbg !222

while.end:                                        ; preds = %while.cond
  %out65 = load i64, ptr %out, align 8, !dbg !224, !tbaa !11
  ret i64 %out65, !dbg !224

then37:                                           ; preds = %while.body
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %strength, align 8, !dbg !225, !tbaa !11
  br label %merge39, !dbg !225

else38:                                           ; preds = %while.body
  br label %merge39, !dbg !225

merge39:                                          ; preds = %else38, %then37
  %ifval40 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), %then37 ], [ 0, %else38 ], !dbg !225
  %out41 = load i64, ptr %out, align 8, !dbg !226, !tbaa !11
  %istr42 = call i64 @__vela_i64_to_string(i64 %out41), !dbg !226
  %concat43 = call i64 @__vela_string_concat(i64 %istr42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !226
  %catalog44 = load i64, ptr %catalog, align 8, !dbg !226, !tbaa !11
  %s.ptr45 = inttoptr i64 %catalog44 to ptr, !dbg !226
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !226
  %packages47 = load i64, ptr %field46, align 8, !dbg !226
  %i48 = load i64, ptr %i, align 8, !dbg !226, !tbaa !11
  %tget49 = call i64 @__typed_list_get_8(i64 %packages47, i64 %i48), !dbg !226
  %istr50 = call i64 @__vela_i64_to_string(i64 %tget49), !dbg !226
  %concat51 = call i64 @__vela_string_concat(i64 %concat43, i64 %istr50), !dbg !226
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !226
  %catalog53 = load i64, ptr %catalog, align 8, !dbg !226, !tbaa !11
  %s.ptr54 = inttoptr i64 %catalog53 to ptr, !dbg !226
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 4, !dbg !226
  %pkg_versions = load i64, ptr %field55, align 8, !dbg !226
  %i56 = load i64, ptr %i, align 8, !dbg !226, !tbaa !11
  %tget57 = call i64 @__typed_list_get_8(i64 %pkg_versions, i64 %i56), !dbg !226
  %istr58 = call i64 @__vela_i64_to_string(i64 %tget57), !dbg !226
  %concat59 = call i64 @__vela_string_concat(i64 %concat52, i64 %istr58), !dbg !226
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !226
  %strength61 = load i64, ptr %strength, align 8, !dbg !226, !tbaa !11
  %concat62 = call i64 @__vela_string_concat(i64 %concat60, i64 %strength61), !dbg !226
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !226
  store i64 %concat63, ptr %out, align 8, !dbg !226, !tbaa !11
  %i64 = load i64, ptr %i, align 8, !dbg !227, !tbaa !11
  %add = add i64 %i64, 1, !dbg !227
  store i64 %add, ptr %i, align 8, !dbg !227, !tbaa !11
  br label %while.cond, !dbg !227
}

define i64 @bom_format_json(i64 %0) !dbg !228 {
entry:
  %catalog = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %catalog, align 8, !dbg !224
  %lb = alloca i64, align 8, !dbg !240
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !240
    #dbg_declare(ptr %lb, !230, !DIExpression(), !241)
  %rb = alloca i64, align 8, !dbg !242
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !242
    #dbg_declare(ptr %rb, !231, !DIExpression(), !243)
  %catalog1 = load i64, ptr %catalog, align 8, !dbg !244, !tbaa !11
  %s.ptr = inttoptr i64 %catalog1 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !244
  %name = load i64, ptr %field, align 8, !dbg !244
  %call = call i64 @bom_escape_json(i64 %name), !dbg !244
  %esc_name = alloca i64, align 8, !dbg !244
  store i64 %call, ptr %esc_name, align 8, !dbg !244
    #dbg_declare(ptr %esc_name, !232, !DIExpression(), !245)
  %catalog2 = load i64, ptr %catalog, align 8, !dbg !246, !tbaa !11
  %s.ptr3 = inttoptr i64 %catalog2 to ptr, !dbg !246
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !246
  %version = load i64, ptr %field4, align 8, !dbg !246
  %call5 = call i64 @bom_escape_json(i64 %version), !dbg !246
  %esc_ver = alloca i64, align 8, !dbg !246
  store i64 %call5, ptr %esc_ver, align 8, !dbg !246
    #dbg_declare(ptr %esc_ver, !233, !DIExpression(), !247)
  %out = alloca i64, align 8, !dbg !248
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !248
  store i64 %concat, ptr %out, align 8, !dbg !248, !tbaa !11
    #dbg_declare(ptr %out, !234, !DIExpression(), !249)
  %out6 = load i64, ptr %out, align 8, !dbg !250, !tbaa !11
  %istr = call i64 @__vela_i64_to_string(i64 %out6), !dbg !250
  %concat7 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !250
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 %call), !dbg !250
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !250
  store i64 %concat9, ptr %out, align 8, !dbg !250, !tbaa !11
  %out10 = load i64, ptr %out, align 8, !dbg !251, !tbaa !11
  %istr11 = call i64 @__vela_i64_to_string(i64 %out10), !dbg !251
  %concat12 = call i64 @__vela_string_concat(i64 %istr11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !251
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 %call5), !dbg !251
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !251
  store i64 %concat14, ptr %out, align 8, !dbg !251, !tbaa !11
  %catalog15 = load i64, ptr %catalog, align 8, !dbg !251, !tbaa !11
  %s.ptr16 = inttoptr i64 %catalog15 to ptr, !dbg !251
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !251
  %enforced = load i64, ptr %field17, align 8, !dbg !251
  %cond = trunc i64 %enforced to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

then:                                             ; preds = %entry
  %out18 = load i64, ptr %out, align 8, !dbg !252, !tbaa !11
  %istr19 = call i64 @__vela_i64_to_string(i64 %out18), !dbg !252
  %concat20 = call i64 @__vela_string_concat(i64 %istr19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !252
  store i64 %concat20, ptr %out, align 8, !dbg !252, !tbaa !11
  br label %merge, !dbg !252

else:                                             ; preds = %entry
  %out21 = load i64, ptr %out, align 8, !dbg !253, !tbaa !11
  %istr22 = call i64 @__vela_i64_to_string(i64 %out21), !dbg !253
  %concat23 = call i64 @__vela_string_concat(i64 %istr22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !253
  store i64 %concat23, ptr %out, align 8, !dbg !253, !tbaa !11
  br label %merge, !dbg !253

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat20, %then ], [ %concat23, %else ], !dbg !253
  %out24 = load i64, ptr %out, align 8, !dbg !254, !tbaa !11
  %istr25 = call i64 @__vela_i64_to_string(i64 %out24), !dbg !254
  %concat26 = call i64 @__vela_string_concat(i64 %istr25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !254
  store i64 %concat26, ptr %out, align 8, !dbg !254, !tbaa !11
  %i = alloca i64, align 8, !dbg !255
  store i64 0, ptr %i, align 8, !dbg !255, !tbaa !11
    #dbg_declare(ptr %i, !235, !DIExpression(), !256)
  br label %while.cond, !dbg !257

while.cond:                                       ; preds = %merge53, %merge
  %i27 = load i64, ptr %i, align 8, !dbg !257, !tbaa !11
  %catalog28 = load i64, ptr %catalog, align 8, !dbg !257, !tbaa !11
  %s.ptr29 = inttoptr i64 %catalog28 to ptr, !dbg !257
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 3, !dbg !257
  %packages = load i64, ptr %field30, align 8, !dbg !257
  %call31 = call i64 @List.len(i64 %packages), !dbg !257
  %lt = icmp slt i64 %i27, %call31, !dbg !257
  %lt.i64 = zext i1 %lt to i64, !dbg !257
  %cond32 = trunc i64 %lt.i64 to i1, !dbg !257
  br i1 %cond32, label %while.body, label %while.end, !dbg !257

while.body:                                       ; preds = %while.cond
  %strength = alloca i64, align 8, !dbg !258
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %strength, align 8, !dbg !258, !tbaa !11
    #dbg_declare(ptr %strength, !236, !DIExpression(), !259)
  %catalog33 = load i64, ptr %catalog, align 8, !dbg !258, !tbaa !11
  %s.ptr34 = inttoptr i64 %catalog33 to ptr, !dbg !258
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 5, !dbg !258
  %pkg_enforced = load i64, ptr %field35, align 8, !dbg !258
  %i36 = load i64, ptr %i, align 8, !dbg !258, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_enforced, i64 %i36), !dbg !258
  %eq = icmp eq i64 %tget, 1, !dbg !258
  %eq.i64 = zext i1 %eq to i64, !dbg !258
  %cond37 = trunc i64 %eq.i64 to i1, !dbg !258
  br i1 %cond37, label %then38, label %else39, !dbg !258

while.end:                                        ; preds = %while.cond
  %out85 = load i64, ptr %out, align 8, !dbg !260, !tbaa !11
  %istr86 = call i64 @__vela_i64_to_string(i64 %out85), !dbg !260
  %concat87 = call i64 @__vela_string_concat(i64 %istr86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !260
  store i64 %concat87, ptr %out, align 8, !dbg !260, !tbaa !11
  %out88 = load i64, ptr %out, align 8, !dbg !261, !tbaa !11
  %istr89 = call i64 @__vela_i64_to_string(i64 %out88), !dbg !261
  %concat90 = call i64 @__vela_string_concat(i64 %istr89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !261
  %concat91 = call i64 @__vela_string_concat(i64 %concat90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !261
  store i64 %concat91, ptr %out, align 8, !dbg !261, !tbaa !11
  %out92 = load i64, ptr %out, align 8, !dbg !262, !tbaa !11
  ret i64 %out92, !dbg !262

then38:                                           ; preds = %while.body
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %strength, align 8, !dbg !263, !tbaa !11
  br label %merge40, !dbg !263

else39:                                           ; preds = %while.body
  br label %merge40, !dbg !263

merge40:                                          ; preds = %else39, %then38
  %ifval41 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), %then38 ], [ 0, %else39 ], !dbg !263
  %comma = alloca i64, align 8, !dbg !264
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %comma, align 8, !dbg !264, !tbaa !11
    #dbg_declare(ptr %comma, !237, !DIExpression(), !265)
  %i42 = load i64, ptr %i, align 8, !dbg !264, !tbaa !11
  %catalog43 = load i64, ptr %catalog, align 8, !dbg !264, !tbaa !11
  %s.ptr44 = inttoptr i64 %catalog43 to ptr, !dbg !264
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 3, !dbg !264
  %packages46 = load i64, ptr %field45, align 8, !dbg !264
  %call47 = call i64 @List.len(i64 %packages46), !dbg !264
  %sub = sub i64 %call47, 1, !dbg !264
  %eq48 = icmp eq i64 %i42, %sub, !dbg !264
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !264
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !264
  br i1 %cond50, label %then51, label %else52, !dbg !264

then51:                                           ; preds = %merge40
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %comma, align 8, !dbg !266, !tbaa !11
  br label %merge53, !dbg !266

else52:                                           ; preds = %merge40
  br label %merge53, !dbg !266

merge53:                                          ; preds = %else52, %then51
  %ifval54 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), %then51 ], [ 0, %else52 ], !dbg !266
  %catalog55 = load i64, ptr %catalog, align 8, !dbg !267, !tbaa !11
  %s.ptr56 = inttoptr i64 %catalog55 to ptr, !dbg !267
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 3, !dbg !267
  %packages58 = load i64, ptr %field57, align 8, !dbg !267
  %i59 = load i64, ptr %i, align 8, !dbg !267, !tbaa !11
  %tget60 = call i64 @__typed_list_get_8(i64 %packages58, i64 %i59), !dbg !267
  %call61 = call i64 @bom_escape_json(i64 %tget60), !dbg !267
  %ep = alloca i64, align 8, !dbg !267
  store i64 %call61, ptr %ep, align 8, !dbg !267
    #dbg_declare(ptr %ep, !238, !DIExpression(), !268)
  %catalog62 = load i64, ptr %catalog, align 8, !dbg !269, !tbaa !11
  %s.ptr63 = inttoptr i64 %catalog62 to ptr, !dbg !269
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 4, !dbg !269
  %pkg_versions = load i64, ptr %field64, align 8, !dbg !269
  %i65 = load i64, ptr %i, align 8, !dbg !269, !tbaa !11
  %tget66 = call i64 @__typed_list_get_8(i64 %pkg_versions, i64 %i65), !dbg !269
  %call67 = call i64 @bom_escape_json(i64 %tget66), !dbg !269
  %ev = alloca i64, align 8, !dbg !269
  store i64 %call67, ptr %ev, align 8, !dbg !269
    #dbg_declare(ptr %ev, !239, !DIExpression(), !270)
  %out68 = load i64, ptr %out, align 8, !dbg !271, !tbaa !11
  %istr69 = call i64 @__vela_i64_to_string(i64 %out68), !dbg !271
  %concat70 = call i64 @__vela_string_concat(i64 %istr69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !271
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !271
  %concat72 = call i64 @__vela_string_concat(i64 %concat71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !271
  %concat73 = call i64 @__vela_string_concat(i64 %concat72, i64 %call61), !dbg !271
  %concat74 = call i64 @__vela_string_concat(i64 %concat73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !271
  %concat75 = call i64 @__vela_string_concat(i64 %concat74, i64 %call67), !dbg !271
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !271
  %strength77 = load i64, ptr %strength, align 8, !dbg !271, !tbaa !11
  %concat78 = call i64 @__vela_string_concat(i64 %concat76, i64 %strength77), !dbg !271
  %concat79 = call i64 @__vela_string_concat(i64 %concat78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !271
  %concat80 = call i64 @__vela_string_concat(i64 %concat79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !271
  %comma81 = load i64, ptr %comma, align 8, !dbg !271, !tbaa !11
  %concat82 = call i64 @__vela_string_concat(i64 %concat80, i64 %comma81), !dbg !271
  %concat83 = call i64 @__vela_string_concat(i64 %concat82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !271
  store i64 %concat83, ptr %out, align 8, !dbg !271, !tbaa !11
  %i84 = load i64, ptr %i, align 8, !dbg !272, !tbaa !11
  %add = add i64 %i84, 1, !dbg !272
  store i64 %add, ptr %i, align 8, !dbg !272, !tbaa !11
  br label %while.cond, !dbg !272
}

define i64 @bom_format_toml(i64 %0) !dbg !273 {
entry:
  %catalog = alloca i64, align 8, !dbg !262
  store i64 %0, ptr %catalog, align 8, !dbg !262
  %catalog1 = load i64, ptr %catalog, align 8, !dbg !281, !tbaa !11
  %s.ptr = inttoptr i64 %catalog1 to ptr, !dbg !281
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !281
  %name = load i64, ptr %field, align 8, !dbg !281
  %call = call i64 @bom_escape_toml(i64 %name), !dbg !281
  %et_name = alloca i64, align 8, !dbg !281
  store i64 %call, ptr %et_name, align 8, !dbg !281
    #dbg_declare(ptr %et_name, !275, !DIExpression(), !282)
  %catalog2 = load i64, ptr %catalog, align 8, !dbg !283, !tbaa !11
  %s.ptr3 = inttoptr i64 %catalog2 to ptr, !dbg !283
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !283
  %version = load i64, ptr %field4, align 8, !dbg !283
  %call5 = call i64 @bom_escape_toml(i64 %version), !dbg !283
  %et_ver = alloca i64, align 8, !dbg !283
  store i64 %call5, ptr %et_ver, align 8, !dbg !283
    #dbg_declare(ptr %et_ver, !276, !DIExpression(), !284)
  %out = alloca i64, align 8, !dbg !285
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !285, !tbaa !11
    #dbg_declare(ptr %out, !277, !DIExpression(), !286)
  %out6 = load i64, ptr %out, align 8, !dbg !287, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !287
  %concat7 = call i64 @__vela_string_concat(i64 %concat, i64 %call), !dbg !287
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !287
  store i64 %concat8, ptr %out, align 8, !dbg !287, !tbaa !11
  %out9 = load i64, ptr %out, align 8, !dbg !288, !tbaa !11
  %concat10 = call i64 @__vela_string_concat(i64 %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !288
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 %call5), !dbg !288
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !288
  store i64 %concat12, ptr %out, align 8, !dbg !288, !tbaa !11
  %catalog13 = load i64, ptr %catalog, align 8, !dbg !288, !tbaa !11
  %s.ptr14 = inttoptr i64 %catalog13 to ptr, !dbg !288
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !288
  %enforced = load i64, ptr %field15, align 8, !dbg !288
  %cond = trunc i64 %enforced to i1, !dbg !288
  br i1 %cond, label %then, label %else, !dbg !288

then:                                             ; preds = %entry
  %out16 = load i64, ptr %out, align 8, !dbg !289, !tbaa !11
  %concat17 = call i64 @__vela_string_concat(i64 %out16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !289
  store i64 %concat17, ptr %out, align 8, !dbg !289, !tbaa !11
  br label %merge, !dbg !289

else:                                             ; preds = %entry
  %out18 = load i64, ptr %out, align 8, !dbg !290, !tbaa !11
  %concat19 = call i64 @__vela_string_concat(i64 %out18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !290
  store i64 %concat19, ptr %out, align 8, !dbg !290, !tbaa !11
  br label %merge, !dbg !290

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat17, %then ], [ %concat19, %else ], !dbg !290
  %out20 = load i64, ptr %out, align 8, !dbg !291, !tbaa !11
  %concat21 = call i64 @__vela_string_concat(i64 %out20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !291
  store i64 %concat21, ptr %out, align 8, !dbg !291, !tbaa !11
  %i = alloca i64, align 8, !dbg !292
  store i64 0, ptr %i, align 8, !dbg !292, !tbaa !11
    #dbg_declare(ptr %i, !278, !DIExpression(), !293)
  br label %while.cond, !dbg !294

while.cond:                                       ; preds = %merge48, %merge
  %i22 = load i64, ptr %i, align 8, !dbg !294, !tbaa !11
  %catalog23 = load i64, ptr %catalog, align 8, !dbg !294, !tbaa !11
  %s.ptr24 = inttoptr i64 %catalog23 to ptr, !dbg !294
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !294
  %packages = load i64, ptr %field25, align 8, !dbg !294
  %call26 = call i64 @List.len(i64 %packages), !dbg !294
  %lt = icmp slt i64 %i22, %call26, !dbg !294
  %lt.i64 = zext i1 %lt to i64, !dbg !294
  %cond27 = trunc i64 %lt.i64 to i1, !dbg !294
  br i1 %cond27, label %while.body, label %while.end, !dbg !294

while.body:                                       ; preds = %while.cond
  %catalog28 = load i64, ptr %catalog, align 8, !dbg !295, !tbaa !11
  %s.ptr29 = inttoptr i64 %catalog28 to ptr, !dbg !295
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 3, !dbg !295
  %packages31 = load i64, ptr %field30, align 8, !dbg !295
  %i32 = load i64, ptr %i, align 8, !dbg !295, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %packages31, i64 %i32), !dbg !295
  %call33 = call i64 @bom_escape_toml(i64 %tget), !dbg !295
  %tp = alloca i64, align 8, !dbg !295
  store i64 %call33, ptr %tp, align 8, !dbg !295
    #dbg_declare(ptr %tp, !279, !DIExpression(), !296)
  %catalog34 = load i64, ptr %catalog, align 8, !dbg !297, !tbaa !11
  %s.ptr35 = inttoptr i64 %catalog34 to ptr, !dbg !297
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 4, !dbg !297
  %pkg_versions = load i64, ptr %field36, align 8, !dbg !297
  %i37 = load i64, ptr %i, align 8, !dbg !297, !tbaa !11
  %tget38 = call i64 @__typed_list_get_8(i64 %pkg_versions, i64 %i37), !dbg !297
  %call39 = call i64 @bom_escape_toml(i64 %tget38), !dbg !297
  %tv = alloca i64, align 8, !dbg !297
  store i64 %call39, ptr %tv, align 8, !dbg !297
    #dbg_declare(ptr %tv, !280, !DIExpression(), !298)
  %catalog40 = load i64, ptr %catalog, align 8, !dbg !297, !tbaa !11
  %s.ptr41 = inttoptr i64 %catalog40 to ptr, !dbg !297
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 5, !dbg !297
  %pkg_enforced = load i64, ptr %field42, align 8, !dbg !297
  %i43 = load i64, ptr %i, align 8, !dbg !297, !tbaa !11
  %tget44 = call i64 @__typed_list_get_8(i64 %pkg_enforced, i64 %i43), !dbg !297
  %eq = icmp eq i64 %tget44, 1, !dbg !297
  %eq.i64 = zext i1 %eq to i64, !dbg !297
  %cond45 = trunc i64 %eq.i64 to i1, !dbg !297
  br i1 %cond45, label %then46, label %else47, !dbg !297

while.end:                                        ; preds = %while.cond
  %out63 = load i64, ptr %out, align 8, !dbg !299, !tbaa !11
  ret i64 %out63, !dbg !299

then46:                                           ; preds = %while.body
  %out49 = load i64, ptr %out, align 8, !dbg !300, !tbaa !11
  %concat50 = call i64 @__vela_string_concat(i64 %out49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !300
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 %call33), !dbg !300
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !300
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 %call39), !dbg !300
  %concat54 = call i64 @__vela_string_concat(i64 %concat53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !300
  store i64 %concat54, ptr %out, align 8, !dbg !300, !tbaa !11
  br label %merge48, !dbg !300

else47:                                           ; preds = %while.body
  %out55 = load i64, ptr %out, align 8, !dbg !301, !tbaa !11
  %concat56 = call i64 @__vela_string_concat(i64 %out55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !301
  %concat57 = call i64 @__vela_string_concat(i64 %concat56, i64 %call33), !dbg !301
  %concat58 = call i64 @__vela_string_concat(i64 %concat57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !301
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 %call39), !dbg !301
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !301
  store i64 %concat60, ptr %out, align 8, !dbg !301, !tbaa !11
  br label %merge48, !dbg !301

merge48:                                          ; preds = %else47, %then46
  %ifval61 = phi i64 [ %concat54, %then46 ], [ %concat60, %else47 ], !dbg !301
  %i62 = load i64, ptr %i, align 8, !dbg !302, !tbaa !11
  %add = add i64 %i62, 1, !dbg !302
  store i64 %add, ptr %i, align 8, !dbg !302, !tbaa !11
  br label %while.cond, !dbg !302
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
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 12, column: 28, scope: !2)
!16 = !DILocation(line: 13, column: 40, scope: !2)
!17 = !DILocation(line: 14, column: 5, scope: !2)
!18 = !DILocation(line: 14, scope: !2)
!19 = !DILocation(line: 15, column: 5, scope: !2)
!20 = !DILocation(line: 15, scope: !2)
!21 = !DILocation(line: 16, column: 5, scope: !2)
!22 = !DILocation(line: 17, column: 9, scope: !2)
!23 = !DILocation(line: 17, scope: !2)
!24 = !DILocation(line: 18, column: 9, scope: !2)
!25 = !DILocation(line: 18, scope: !2)
!26 = !DILocation(line: 19, column: 9, scope: !2)
!27 = !DILocation(line: 29, column: 5, scope: !2)
!28 = !DILocation(line: 24, column: 15, scope: !2)
!29 = !DILocation(line: 21, column: 20, scope: !2)
!30 = !DILocation(line: 22, column: 19, scope: !2)
!31 = !DILocation(line: 26, column: 17, scope: !2)
!32 = !DILocation(line: 27, column: 11, scope: !2)
!33 = distinct !DISubprogram(name: "is_digit", linkageName: "is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 33, column: 31, scope: !33)
!35 = !DILocation(line: 34, column: 5, scope: !33)
!36 = distinct !DISubprogram(name: "bom_escape_json", linkageName: "bom_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40}
!38 = !DILocalVariable(name: "out", scope: !36, file: !1, line: 38, type: !7)
!39 = !DILocalVariable(name: "i", scope: !36, file: !1, line: 39, type: !7)
!40 = !DILocalVariable(name: "b", scope: !36, file: !1, line: 41, type: !7)
!41 = !DILocation(line: 38, column: 5, scope: !36)
!42 = !DILocation(line: 38, scope: !36)
!43 = !DILocation(line: 39, column: 5, scope: !36)
!44 = !DILocation(line: 39, scope: !36)
!45 = !DILocation(line: 40, column: 5, scope: !36)
!46 = !DILocation(line: 41, column: 9, scope: !36)
!47 = !DILocation(line: 41, scope: !36)
!48 = !DILocation(line: 50, column: 5, scope: !36)
!49 = !DILocation(line: 42, column: 26, scope: !36)
!50 = !DILocation(line: 47, column: 20, scope: !36)
!51 = !DILocation(line: 48, column: 11, scope: !36)
!52 = !DILocation(line: 43, column: 31, scope: !36)
!53 = !DILocation(line: 44, column: 31, scope: !36)
!54 = !DILocation(line: 45, column: 30, scope: !36)
!55 = !DILocation(line: 46, column: 31, scope: !36)
!56 = distinct !DISubprogram(name: "bom_escape_toml", linkageName: "bom_escape_toml", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59, !60}
!58 = !DILocalVariable(name: "out", scope: !56, file: !1, line: 54, type: !7)
!59 = !DILocalVariable(name: "i", scope: !56, file: !1, line: 55, type: !7)
!60 = !DILocalVariable(name: "b", scope: !56, file: !1, line: 57, type: !7)
!61 = !DILocation(line: 54, column: 5, scope: !56)
!62 = !DILocation(line: 54, scope: !56)
!63 = !DILocation(line: 55, column: 5, scope: !56)
!64 = !DILocation(line: 55, scope: !56)
!65 = !DILocation(line: 56, column: 5, scope: !56)
!66 = !DILocation(line: 57, column: 9, scope: !56)
!67 = !DILocation(line: 57, scope: !56)
!68 = !DILocation(line: 64, column: 5, scope: !56)
!69 = !DILocation(line: 58, column: 26, scope: !56)
!70 = !DILocation(line: 61, column: 20, scope: !56)
!71 = !DILocation(line: 62, column: 11, scope: !56)
!72 = !DILocation(line: 59, column: 31, scope: !56)
!73 = !DILocation(line: 60, column: 31, scope: !56)
!74 = distinct !DISubprogram(name: "bom_create_catalog", linkageName: "bom_create_catalog", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 104, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "bom_create_validation", linkageName: "bom_create_validation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 115, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "bom_add_entry", linkageName: "bom_add_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = distinct !DISubprogram(name: "bom_add_enforced_entry", linkageName: "bom_add_enforced_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = distinct !DISubprogram(name: "bom_lookup", linkageName: "bom_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "i", scope: !80, file: !1, line: 138, type: !7)
!83 = !DILocalVariable(name: "enf", scope: !80, file: !1, line: 141, type: !7)
!84 = !DILocation(line: 138, column: 5, scope: !80)
!85 = !DILocation(line: 138, scope: !80)
!86 = !DILocation(line: 139, column: 5, scope: !80)
!87 = !DILocation(line: 151, column: 5, scope: !80)
!88 = !DILocation(line: 141, column: 13, scope: !80)
!89 = !DILocation(line: 141, scope: !80)
!90 = !DILocation(line: 143, column: 13, scope: !80)
!91 = !DILocation(line: 149, column: 11, scope: !80)
!92 = !DILocation(line: 142, column: 51, scope: !80)
!93 = distinct !DISubprogram(name: "bom_has_entry", linkageName: "bom_has_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95}
!95 = !DILocalVariable(name: "i", scope: !93, file: !1, line: 159, type: !7)
!96 = !DILocation(line: 159, column: 5, scope: !93)
!97 = !DILocation(line: 159, scope: !93)
!98 = !DILocation(line: 160, column: 5, scope: !93)
!99 = !DILocation(line: 164, column: 5, scope: !93)
!100 = !DILocation(line: 161, column: 46, scope: !93)
!101 = !DILocation(line: 162, column: 11, scope: !93)
!102 = distinct !DISubprogram(name: "bom_entry_count", linkageName: "bom_entry_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 168, column: 5, scope: !102)
!104 = distinct !DISubprogram(name: "bom_enforced_count", linkageName: "bom_enforced_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107}
!106 = !DILocalVariable(name: "count", scope: !104, file: !1, line: 172, type: !7)
!107 = !DILocalVariable(name: "i", scope: !104, file: !1, line: 173, type: !7)
!108 = !DILocation(line: 172, column: 5, scope: !104)
!109 = !DILocation(line: 172, scope: !104)
!110 = !DILocation(line: 173, column: 5, scope: !104)
!111 = !DILocation(line: 173, scope: !104)
!112 = !DILocation(line: 174, column: 5, scope: !104)
!113 = !DILocation(line: 178, column: 5, scope: !104)
!114 = !DILocation(line: 175, column: 49, scope: !104)
!115 = !DILocation(line: 176, column: 11, scope: !104)
!116 = distinct !DISubprogram(name: "bom_is_enforced", linkageName: "bom_is_enforced", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 182, column: 5, scope: !116)
!118 = distinct !DISubprogram(name: "bom_resolve_version", linkageName: "bom_resolve_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120}
!120 = !DILocalVariable(name: "i", scope: !118, file: !1, line: 186, type: !7)
!121 = !DILocation(line: 186, column: 5, scope: !118)
!122 = !DILocation(line: 186, scope: !118)
!123 = !DILocation(line: 187, column: 5, scope: !118)
!124 = !DILocation(line: 193, column: 5, scope: !118)
!125 = !DILocation(line: 189, column: 13, scope: !118)
!126 = !DILocation(line: 191, column: 11, scope: !118)
!127 = distinct !DISubprogram(name: "bom_validate_entry_version", linkageName: "bom_validate_entry_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129}
!129 = !DILocalVariable(name: "first", scope: !127, file: !1, line: 201, type: !7)
!130 = !DILocation(line: 200, column: 29, scope: !127)
!131 = !DILocation(line: 201, column: 5, scope: !127)
!132 = !DILocation(line: 201, scope: !127)
!133 = !DILocation(line: 202, column: 26, scope: !127)
!134 = !DILocation(line: 203, column: 22, scope: !127)
!135 = !DILocation(line: 204, column: 22, scope: !127)
!136 = !DILocation(line: 205, column: 22, scope: !127)
!137 = !DILocation(line: 206, column: 23, scope: !127)
!138 = !DILocation(line: 207, column: 22, scope: !127)
!139 = !DILocation(line: 208, column: 37, scope: !127)
!140 = !DILocation(line: 209, column: 37, scope: !127)
!141 = !DILocation(line: 210, column: 5, scope: !127)
!142 = distinct !DISubprogram(name: "bom_validate_catalog", linkageName: "bom_validate_catalog", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145, !146, !147}
!144 = !DILocalVariable(name: "result", scope: !142, file: !1, line: 214, type: !7)
!145 = !DILocalVariable(name: "i", scope: !142, file: !1, line: 225, type: !7)
!146 = !DILocalVariable(name: "ver_err", scope: !142, file: !1, line: 232, type: !7)
!147 = !DILocalVariable(name: "j", scope: !142, file: !1, line: 239, type: !7)
!148 = !DILocation(line: 214, column: 5, scope: !142)
!149 = !DILocation(line: 214, scope: !142)
!150 = !DILocation(line: 217, column: 28, scope: !142)
!151 = !DILocation(line: 218, column: 22, scope: !142)
!152 = !DILocation(line: 222, column: 28, scope: !142)
!153 = !DILocation(line: 223, column: 22, scope: !142)
!154 = !DILocation(line: 225, column: 5, scope: !142)
!155 = !DILocation(line: 225, scope: !142)
!156 = !DILocation(line: 226, column: 5, scope: !142)
!157 = !DILocation(line: 250, column: 5, scope: !142)
!158 = !DILocation(line: 229, column: 32, scope: !142)
!159 = !DILocation(line: 230, column: 26, scope: !142)
!160 = !DILocation(line: 232, column: 9, scope: !142)
!161 = !DILocation(line: 232, scope: !142)
!162 = !DILocation(line: 235, column: 32, scope: !142)
!163 = !DILocation(line: 236, column: 26, scope: !142)
!164 = !DILocation(line: 239, column: 9, scope: !142)
!165 = !DILocation(line: 239, scope: !142)
!166 = !DILocation(line: 240, column: 9, scope: !142)
!167 = !DILocation(line: 248, column: 11, scope: !142)
!168 = !DILocation(line: 243, column: 36, scope: !142)
!169 = !DILocation(line: 244, column: 30, scope: !142)
!170 = !DILocation(line: 246, column: 15, scope: !142)
!171 = distinct !DISubprogram(name: "bom_merge_catalogs", linkageName: "bom_merge_catalogs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175, !176, !177, !178, !179}
!173 = !DILocalVariable(name: "merged", scope: !171, file: !1, line: 257, type: !7)
!174 = !DILocalVariable(name: "i", scope: !171, file: !1, line: 261, type: !7)
!175 = !DILocalVariable(name: "overridden", scope: !171, file: !1, line: 263, type: !7)
!176 = !DILocalVariable(name: "j", scope: !171, file: !1, line: 264, type: !7)
!177 = !DILocalVariable(name: "k", scope: !171, file: !1, line: 283, type: !7)
!178 = !DILocalVariable(name: "found", scope: !171, file: !1, line: 285, type: !7)
!179 = !DILocalVariable(name: "m", scope: !171, file: !1, line: 286, type: !7)
!180 = !DILocation(line: 257, column: 5, scope: !171)
!181 = !DILocation(line: 257, scope: !171)
!182 = !DILocation(line: 258, column: 37, scope: !171)
!183 = !DILocation(line: 259, column: 37, scope: !171)
!184 = !DILocation(line: 261, column: 5, scope: !171)
!185 = !DILocation(line: 261, scope: !171)
!186 = !DILocation(line: 262, column: 5, scope: !171)
!187 = !DILocation(line: 263, column: 9, scope: !171)
!188 = !DILocation(line: 263, scope: !171)
!189 = !DILocation(line: 264, column: 9, scope: !171)
!190 = !DILocation(line: 264, scope: !171)
!191 = !DILocation(line: 265, column: 9, scope: !171)
!192 = !DILocation(line: 283, column: 5, scope: !171)
!193 = !DILocation(line: 283, scope: !171)
!194 = !DILocation(line: 284, column: 5, scope: !171)
!195 = !DILocation(line: 273, column: 15, scope: !171)
!196 = !DILocation(line: 270, column: 28, scope: !171)
!197 = !DILocation(line: 271, column: 19, scope: !171)
!198 = !DILocation(line: 280, column: 11, scope: !171)
!199 = !DILocation(line: 285, column: 9, scope: !171)
!200 = !DILocation(line: 285, scope: !171)
!201 = !DILocation(line: 286, column: 9, scope: !171)
!202 = !DILocation(line: 286, scope: !171)
!203 = !DILocation(line: 287, column: 9, scope: !171)
!204 = !DILocation(line: 301, column: 5, scope: !171)
!205 = !DILocation(line: 292, column: 15, scope: !171)
!206 = !DILocation(line: 289, column: 23, scope: !171)
!207 = !DILocation(line: 290, column: 19, scope: !171)
!208 = !DILocation(line: 299, column: 11, scope: !171)
!209 = distinct !DISubprogram(name: "bom_format_text", linkageName: "bom_format_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211, !212, !213}
!211 = !DILocalVariable(name: "out", scope: !209, file: !1, line: 307, type: !7)
!212 = !DILocalVariable(name: "i", scope: !209, file: !1, line: 314, type: !7)
!213 = !DILocalVariable(name: "strength", scope: !209, file: !1, line: 316, type: !7)
!214 = !DILocation(line: 307, column: 5, scope: !209)
!215 = !DILocation(line: 307, scope: !209)
!216 = !DILocation(line: 309, column: 13, scope: !209)
!217 = !DILocation(line: 311, column: 13, scope: !209)
!218 = !DILocation(line: 313, column: 9, scope: !209)
!219 = !DILocation(line: 314, column: 5, scope: !209)
!220 = !DILocation(line: 314, scope: !209)
!221 = !DILocation(line: 315, column: 5, scope: !209)
!222 = !DILocation(line: 316, column: 9, scope: !209)
!223 = !DILocation(line: 316, scope: !209)
!224 = !DILocation(line: 321, column: 5, scope: !209)
!225 = !DILocation(line: 317, column: 52, scope: !209)
!226 = !DILocation(line: 318, column: 13, scope: !209)
!227 = !DILocation(line: 319, column: 11, scope: !209)
!228 = distinct !DISubprogram(name: "bom_format_json", linkageName: "bom_format_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230, !231, !232, !233, !234, !235, !236, !237, !238, !239}
!230 = !DILocalVariable(name: "lb", scope: !228, file: !1, line: 325, type: !7)
!231 = !DILocalVariable(name: "rb", scope: !228, file: !1, line: 326, type: !7)
!232 = !DILocalVariable(name: "esc_name", scope: !228, file: !1, line: 327, type: !7)
!233 = !DILocalVariable(name: "esc_ver", scope: !228, file: !1, line: 328, type: !7)
!234 = !DILocalVariable(name: "out", scope: !228, file: !1, line: 329, type: !7)
!235 = !DILocalVariable(name: "i", scope: !228, file: !1, line: 338, type: !7)
!236 = !DILocalVariable(name: "strength", scope: !228, file: !1, line: 340, type: !7)
!237 = !DILocalVariable(name: "comma", scope: !228, file: !1, line: 342, type: !7)
!238 = !DILocalVariable(name: "ep", scope: !228, file: !1, line: 344, type: !7)
!239 = !DILocalVariable(name: "ev", scope: !228, file: !1, line: 345, type: !7)
!240 = !DILocation(line: 325, column: 5, scope: !228)
!241 = !DILocation(line: 325, scope: !228)
!242 = !DILocation(line: 326, column: 5, scope: !228)
!243 = !DILocation(line: 326, scope: !228)
!244 = !DILocation(line: 327, column: 5, scope: !228)
!245 = !DILocation(line: 327, scope: !228)
!246 = !DILocation(line: 328, column: 5, scope: !228)
!247 = !DILocation(line: 328, scope: !228)
!248 = !DILocation(line: 329, column: 5, scope: !228)
!249 = !DILocation(line: 329, scope: !228)
!250 = !DILocation(line: 330, column: 9, scope: !228)
!251 = !DILocation(line: 331, column: 9, scope: !228)
!252 = !DILocation(line: 333, column: 13, scope: !228)
!253 = !DILocation(line: 335, column: 13, scope: !228)
!254 = !DILocation(line: 337, column: 9, scope: !228)
!255 = !DILocation(line: 338, column: 5, scope: !228)
!256 = !DILocation(line: 338, scope: !228)
!257 = !DILocation(line: 339, column: 5, scope: !228)
!258 = !DILocation(line: 340, column: 9, scope: !228)
!259 = !DILocation(line: 340, scope: !228)
!260 = !DILocation(line: 349, column: 9, scope: !228)
!261 = !DILocation(line: 350, column: 9, scope: !228)
!262 = !DILocation(line: 351, column: 5, scope: !228)
!263 = !DILocation(line: 341, column: 52, scope: !228)
!264 = !DILocation(line: 342, column: 9, scope: !228)
!265 = !DILocation(line: 342, scope: !228)
!266 = !DILocation(line: 343, column: 52, scope: !228)
!267 = !DILocation(line: 344, column: 9, scope: !228)
!268 = !DILocation(line: 344, scope: !228)
!269 = !DILocation(line: 345, column: 9, scope: !228)
!270 = !DILocation(line: 345, scope: !228)
!271 = !DILocation(line: 346, column: 13, scope: !228)
!272 = !DILocation(line: 347, column: 11, scope: !228)
!273 = distinct !DISubprogram(name: "bom_format_toml", linkageName: "bom_format_toml", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !274)
!274 = !{!275, !276, !277, !278, !279, !280}
!275 = !DILocalVariable(name: "et_name", scope: !273, file: !1, line: 355, type: !7)
!276 = !DILocalVariable(name: "et_ver", scope: !273, file: !1, line: 356, type: !7)
!277 = !DILocalVariable(name: "out", scope: !273, file: !1, line: 357, type: !7)
!278 = !DILocalVariable(name: "i", scope: !273, file: !1, line: 366, type: !7)
!279 = !DILocalVariable(name: "tp", scope: !273, file: !1, line: 368, type: !7)
!280 = !DILocalVariable(name: "tv", scope: !273, file: !1, line: 369, type: !7)
!281 = !DILocation(line: 355, column: 5, scope: !273)
!282 = !DILocation(line: 355, scope: !273)
!283 = !DILocation(line: 356, column: 5, scope: !273)
!284 = !DILocation(line: 356, scope: !273)
!285 = !DILocation(line: 357, column: 5, scope: !273)
!286 = !DILocation(line: 357, scope: !273)
!287 = !DILocation(line: 358, column: 9, scope: !273)
!288 = !DILocation(line: 359, column: 9, scope: !273)
!289 = !DILocation(line: 361, column: 13, scope: !273)
!290 = !DILocation(line: 363, column: 13, scope: !273)
!291 = !DILocation(line: 365, column: 9, scope: !273)
!292 = !DILocation(line: 366, column: 5, scope: !273)
!293 = !DILocation(line: 366, scope: !273)
!294 = !DILocation(line: 367, column: 5, scope: !273)
!295 = !DILocation(line: 368, column: 9, scope: !273)
!296 = !DILocation(line: 368, scope: !273)
!297 = !DILocation(line: 369, column: 9, scope: !273)
!298 = !DILocation(line: 369, scope: !273)
!299 = !DILocation(line: 377, column: 5, scope: !273)
!300 = !DILocation(line: 371, column: 17, scope: !273)
!301 = !DILocation(line: 373, column: 17, scope: !273)
!302 = !DILocation(line: 375, column: 11, scope: !273)
