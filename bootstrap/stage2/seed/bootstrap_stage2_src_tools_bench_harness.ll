; ModuleID = 'bootstrap/stage2/src/tools/bench/harness.vl'
source_filename = "bootstrap/stage2/src/tools/bench/harness.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c".0\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".00\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".0s\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"us\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ns\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.18 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" iters  mean=\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  min=\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  max=\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"  alloc=\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"B\00" }>
@.vstr.23 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Benchmark Suite: \00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"\0A---\0A\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"---\0A\00" }>
@.vstr.27 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c" benchmarks completed\0A\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"suite\00" }>
@.vstr.32 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"benchmarks\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"group\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"mean_ns\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"min_ns\00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"max_ns\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.52 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"samples\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.55 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"alloc_bytes\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.57 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"{c.alloc_bytes}\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.59 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"name,group,mean_ns,min_ns,max_ns,samples,alloc_bytes\0A\00" }>
@.vstr.60 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"{c.name}\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.62 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"{c.group}\00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.68 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"{c.alloc_bytes}\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.72 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  (+\00" }>
@.vstr.73 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"%) REGRESSION\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.75 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.76 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"  (\00" }>
@.vstr.77 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"%)\00" }>
@.vstr.78 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"iterations must be positive\00" }>
@.vstr.79 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"warmup_iterations must be non-negative\00" }>
@.vstr.80 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"min_time_ns must be positive\00" }>
@.vstr.81 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"output_format must be 0, 1, or 2\00" }>
@.vstr.82 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"output_format must be 0, 1, or 2\00" }>
@.vstr.83 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

define internal i64 @contains_substr(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !9
  %call = call i64 @len(i64 %needle1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !13, !tbaa !9
  %call3 = call i64 @len(i64 %haystack2), !dbg !13
  %needle4 = load i64, ptr %needle, align 8, !dbg !13, !tbaa !9
  %call5 = call i64 @len(i64 %needle4), !dbg !13
  %lt = icmp slt i64 %call3, %call5, !dbg !13
  %lt.i64 = zext i1 %lt to i64, !dbg !13
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !13
  br i1 %cond6, label %then7, label %else8, !dbg !13

then7:                                            ; preds = %merge
  ret i64 0, !dbg !14

else8:                                            ; preds = %merge
  br label %merge9, !dbg !14

merge9:                                           ; preds = %else8
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !15, !tbaa !9
  %call11 = call i64 @len(i64 %haystack10), !dbg !15
  %needle12 = load i64, ptr %needle, align 8, !dbg !15, !tbaa !9
  %call13 = call i64 @len(i64 %needle12), !dbg !15
  %sub = sub i64 %call11, %call13, !dbg !15
  %add = add i64 %sub, 1, !dbg !15
  %limit = alloca i64, align 8, !dbg !15
  store i64 %add, ptr %limit, align 8, !dbg !15
    #dbg_declare(ptr %limit, !6, !DIExpression(), !16)
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17, !tbaa !9
    #dbg_declare(ptr %i, !8, !DIExpression(), !18)
  br label %while.cond, !dbg !19

while.cond:                                       ; preds = %merge29, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %lt15 = icmp slt i64 %i14, %add, !dbg !19
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !19
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !19
  br i1 %cond17, label %while.body, label %while.end, !dbg !19

while.body:                                       ; preds = %while.cond
  %haystack18 = load i64, ptr %haystack, align 8, !dbg !19, !tbaa !9
  %i19 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %i20 = load i64, ptr %i, align 8, !dbg !19, !tbaa !9
  %needle21 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !9
  %call22 = call i64 @len(i64 %needle21), !dbg !19
  %add23 = add i64 %i20, %call22, !dbg !19
  %call24 = call i64 @slice(i64 %haystack18, i64 %i19, i64 %add23), !dbg !19
  %needle25 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !9
  %streq = call i64 @str_eq(i64 %call24, i64 %needle25), !dbg !19
  %cond26 = trunc i64 %streq to i1, !dbg !19
  br i1 %cond26, label %then27, label %else28, !dbg !19

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !20

then27:                                           ; preds = %while.body
  ret i64 1, !dbg !21

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !21

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 8, !dbg !22, !tbaa !9
  %add31 = add i64 %i30, 1, !dbg !22
  store i64 %add31, ptr %i, align 8, !dbg !22, !tbaa !9
  br label %while.cond, !dbg !22
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @i64_sqrt(i64 %0) !dbg !23 {
entry:
  %val = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %val, align 8, !dbg !20
  %val1 = load i64, ptr %val, align 8, !dbg !20, !tbaa !9
  %le = icmp sle i64 %val1, 0, !dbg !20
  %le.i64 = zext i1 %le to i64, !dbg !20
  %cond = trunc i64 %le.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret i64 0, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %guess = alloca i64, align 8, !dbg !28
  %val2 = load i64, ptr %val, align 8, !dbg !28, !tbaa !9
  %div = sdiv i64 %val2, 2, !dbg !28
  store i64 %div, ptr %guess, align 8, !dbg !28, !tbaa !9
    #dbg_declare(ptr %guess, !25, !DIExpression(), !29)
  %guess3 = load i64, ptr %guess, align 8, !dbg !28, !tbaa !9
  %eq = icmp eq i64 %guess3, 0, !dbg !28
  %eq.i64 = zext i1 %eq to i64, !dbg !28
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !28
  br i1 %cond4, label %then5, label %else6, !dbg !28

then5:                                            ; preds = %merge
  ret i64 1, !dbg !30

else6:                                            ; preds = %merge
  br label %merge7, !dbg !30

merge7:                                           ; preds = %else6
  %prev = alloca i64, align 8, !dbg !31
  store i64 0, ptr %prev, align 8, !dbg !31, !tbaa !9
    #dbg_declare(ptr %prev, !26, !DIExpression(), !32)
  br label %while.cond, !dbg !33

while.cond:                                       ; preds = %while.body, %merge7
  %guess8 = load i64, ptr %guess, align 8, !dbg !33, !tbaa !9
  %prev9 = load i64, ptr %prev, align 8, !dbg !33, !tbaa !9
  %ne = icmp ne i64 %guess8, %prev9, !dbg !33
  %ne.i64 = zext i1 %ne to i64, !dbg !33
  %cond10 = trunc i64 %ne.i64 to i1, !dbg !33
  br i1 %cond10, label %while.body, label %while.end, !dbg !33

while.body:                                       ; preds = %while.cond
  %guess11 = load i64, ptr %guess, align 8, !dbg !34, !tbaa !9
  store i64 %guess11, ptr %prev, align 8, !dbg !34, !tbaa !9
  %guess12 = load i64, ptr %guess, align 8, !dbg !35, !tbaa !9
  %val13 = load i64, ptr %val, align 8, !dbg !35, !tbaa !9
  %guess14 = load i64, ptr %guess, align 8, !dbg !35, !tbaa !9
  %div15 = sdiv i64 %val13, %guess14, !dbg !35
  %add = add i64 %guess12, %div15, !dbg !35
  %div16 = sdiv i64 %add, 2, !dbg !35
  store i64 %div16, ptr %guess, align 8, !dbg !35, !tbaa !9
  br label %while.cond, !dbg !35

while.end:                                        ; preds = %while.cond
  %guess17 = load i64, ptr %guess, align 8, !dbg !36, !tbaa !9
  ret i64 %guess17, !dbg !36
}

define internal i64 @escape_json_str(i64 %0) !dbg !37 {
entry:
  %s = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %s, align 8, !dbg !36
  %out = alloca i64, align 8, !dbg !42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !42, !tbaa !9
    #dbg_declare(ptr %out, !39, !DIExpression(), !43)
  %i = alloca i64, align 8, !dbg !44
  store i64 0, ptr %i, align 8, !dbg !44, !tbaa !9
    #dbg_declare(ptr %i, !40, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !46, !tbaa !9
  %s2 = load i64, ptr %s, align 8, !dbg !46, !tbaa !9
  %call = call i64 @len(i64 %s2), !dbg !46
  %lt = icmp slt i64 %i1, %call, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !47, !tbaa !9
  %i4 = load i64, ptr %i, align 8, !dbg !47, !tbaa !9
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !47
  %b = alloca i64, align 8, !dbg !47
  store i64 %chr, ptr %b, align 8, !dbg !47
    #dbg_declare(ptr %b, !41, !DIExpression(), !48)
  %eq = icmp eq i64 %chr, 92, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond5, label %then, label %else, !dbg !47

while.end:                                        ; preds = %while.cond
  %out39 = load i64, ptr %out, align 8, !dbg !49, !tbaa !9
  ret i64 %out39, !dbg !49

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !50, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !50
  store i64 %concat, ptr %out, align 8, !dbg !50, !tbaa !9
  br label %merge, !dbg !50

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 10, !dbg !50
  %eq.i648 = zext i1 %eq7 to i64, !dbg !50
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !50
  br i1 %cond9, label %then10, label %else11, !dbg !50

merge:                                            ; preds = %merge12, %then
  %ifval36 = phi i64 [ %concat, %then ], [ %ifval35, %merge12 ], !dbg !51
  %i37 = load i64, ptr %i, align 8, !dbg !52, !tbaa !9
  %add38 = add i64 %i37, 1, !dbg !52
  store i64 %add38, ptr %i, align 8, !dbg !52, !tbaa !9
  br label %while.cond, !dbg !52

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !53, !tbaa !9
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !53
  store i64 %concat14, ptr %out, align 8, !dbg !53, !tbaa !9
  br label %merge12, !dbg !53

else11:                                           ; preds = %else
  %eq15 = icmp eq i64 %chr, 34, !dbg !53
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !53
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !53
  br i1 %cond17, label %then18, label %else19, !dbg !53

merge12:                                          ; preds = %merge20, %then10
  %ifval35 = phi i64 [ %concat14, %then10 ], [ %ifval, %merge20 ], !dbg !51
  br label %merge, !dbg !51

then18:                                           ; preds = %else11
  %out21 = load i64, ptr %out, align 8, !dbg !54, !tbaa !9
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !54
  %s23 = load i64, ptr %s, align 8, !dbg !54, !tbaa !9
  %i24 = load i64, ptr %i, align 8, !dbg !54, !tbaa !9
  %i25 = load i64, ptr %i, align 8, !dbg !54, !tbaa !9
  %add = add i64 %i25, 1, !dbg !54
  %call26 = call i64 @slice(i64 %s23, i64 %i24, i64 %add), !dbg !54
  %concat27 = call i64 @__vela_string_concat(i64 %concat22, i64 %call26), !dbg !54
  store i64 %concat27, ptr %out, align 8, !dbg !54, !tbaa !9
  br label %merge20, !dbg !54

else19:                                           ; preds = %else11
  %out28 = load i64, ptr %out, align 8, !dbg !51, !tbaa !9
  %s29 = load i64, ptr %s, align 8, !dbg !51, !tbaa !9
  %i30 = load i64, ptr %i, align 8, !dbg !51, !tbaa !9
  %i31 = load i64, ptr %i, align 8, !dbg !51, !tbaa !9
  %add32 = add i64 %i31, 1, !dbg !51
  %call33 = call i64 @slice(i64 %s29, i64 %i30, i64 %add32), !dbg !51
  %concat34 = call i64 @__vela_string_concat(i64 %out28, i64 %call33), !dbg !51
  store i64 %concat34, ptr %out, align 8, !dbg !51, !tbaa !9
  br label %merge20, !dbg !51

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %concat27, %then18 ], [ %concat34, %else19 ], !dbg !51
  br label %merge12, !dbg !51
}

declare i64 @byte_at(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @format_ns(i64 %0) !dbg !55 {
entry:
  %ns = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %ns, align 8, !dbg !49
  %ns1 = load i64, ptr %ns, align 8, !dbg !49, !tbaa !9
  %ge = icmp sge i64 %ns1, 1000000000, !dbg !49
  %ge.i64 = zext i1 %ge to i64, !dbg !49
  %cond = trunc i64 %ge.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %ns2 = load i64, ptr %ns, align 8, !dbg !62, !tbaa !9
  %div = sdiv i64 %ns2, 1000000000, !dbg !62
  %secs = alloca i64, align 8, !dbg !62
  store i64 %div, ptr %secs, align 8, !dbg !62
    #dbg_declare(ptr %secs, !57, !DIExpression(), !63)
  %ns3 = load i64, ptr %ns, align 8, !dbg !64, !tbaa !9
  %mul = mul i64 %div, 1000000000, !dbg !64
  %sub = sub i64 %ns3, %mul, !dbg !64
  %div4 = sdiv i64 %sub, 1000000, !dbg !64
  %frac = alloca i64, align 8, !dbg !64
  store i64 %div4, ptr %frac, align 8, !dbg !64
    #dbg_declare(ptr %frac, !58, !DIExpression(), !65)
  %ge5 = icmp sge i64 %div4, 100, !dbg !64
  %ge.i646 = zext i1 %ge5 to i64, !dbg !64
  %cond7 = trunc i64 %ge.i646 to i1, !dbg !64
  br i1 %cond7, label %then8, label %else9, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %ns36 = load i64, ptr %ns, align 8, !dbg !66, !tbaa !9
  %ge37 = icmp sge i64 %ns36, 1000000, !dbg !66
  %ge.i6438 = zext i1 %ge37 to i64, !dbg !66
  %cond39 = trunc i64 %ge.i6438 to i1, !dbg !66
  br i1 %cond39, label %then40, label %else41, !dbg !66

then8:                                            ; preds = %then
  %istr = call i64 @__vela_i64_to_string(i64 %div), !dbg !67
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !67
  %istr11 = call i64 @__vela_i64_to_string(i64 %div4), !dbg !67
  %concat12 = call i64 @__vela_string_concat(i64 %concat, i64 %istr11), !dbg !67
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !67
  ret i64 %concat13, !dbg !67

else9:                                            ; preds = %then
  br label %merge10, !dbg !67

merge10:                                          ; preds = %else9
  %ge14 = icmp sge i64 %div4, 10, !dbg !67
  %ge.i6415 = zext i1 %ge14 to i64, !dbg !67
  %cond16 = trunc i64 %ge.i6415 to i1, !dbg !67
  br i1 %cond16, label %then17, label %else18, !dbg !67

then17:                                           ; preds = %merge10
  %istr20 = call i64 @__vela_i64_to_string(i64 %div), !dbg !68
  %concat21 = call i64 @__vela_string_concat(i64 %istr20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !68
  %istr22 = call i64 @__vela_i64_to_string(i64 %div4), !dbg !68
  %concat23 = call i64 @__vela_string_concat(i64 %concat21, i64 %istr22), !dbg !68
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !68
  ret i64 %concat24, !dbg !68

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !68

merge19:                                          ; preds = %else18
  %gt = icmp sgt i64 %div4, 0, !dbg !68
  %gt.i64 = zext i1 %gt to i64, !dbg !68
  %cond25 = trunc i64 %gt.i64 to i1, !dbg !68
  br i1 %cond25, label %then26, label %else27, !dbg !68

then26:                                           ; preds = %merge19
  %istr29 = call i64 @__vela_i64_to_string(i64 %div), !dbg !69
  %concat30 = call i64 @__vela_string_concat(i64 %istr29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !69
  %istr31 = call i64 @__vela_i64_to_string(i64 %div4), !dbg !69
  %concat32 = call i64 @__vela_string_concat(i64 %concat30, i64 %istr31), !dbg !69
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !69
  ret i64 %concat33, !dbg !69

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !69

merge28:                                          ; preds = %else27
  %istr34 = call i64 @__vela_i64_to_string(i64 %div), !dbg !66
  %concat35 = call i64 @__vela_string_concat(i64 %istr34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !66
  ret i64 %concat35, !dbg !66

then40:                                           ; preds = %merge
  %ns43 = load i64, ptr %ns, align 8, !dbg !70, !tbaa !9
  %div44 = sdiv i64 %ns43, 1000000, !dbg !70
  %ms = alloca i64, align 8, !dbg !70
  store i64 %div44, ptr %ms, align 8, !dbg !70
    #dbg_declare(ptr %ms, !59, !DIExpression(), !71)
  %ns45 = load i64, ptr %ns, align 8, !dbg !72, !tbaa !9
  %mul46 = mul i64 %div44, 1000000, !dbg !72
  %sub47 = sub i64 %ns45, %mul46, !dbg !72
  %div48 = sdiv i64 %sub47, 1000, !dbg !72
  %frac49 = alloca i64, align 8, !dbg !72
  store i64 %div48, ptr %frac49, align 8, !dbg !72
    #dbg_declare(ptr %frac49, !60, !DIExpression(), !73)
  %gt50 = icmp sgt i64 %div48, 0, !dbg !72
  %gt.i6451 = zext i1 %gt50 to i64, !dbg !72
  %cond52 = trunc i64 %gt.i6451 to i1, !dbg !72
  br i1 %cond52, label %then53, label %else54, !dbg !72

else41:                                           ; preds = %merge
  br label %merge42, !dbg !74

merge42:                                          ; preds = %else41
  %ns63 = load i64, ptr %ns, align 8, !dbg !74, !tbaa !9
  %ge64 = icmp sge i64 %ns63, 1000, !dbg !74
  %ge.i6465 = zext i1 %ge64 to i64, !dbg !74
  %cond66 = trunc i64 %ge.i6465 to i1, !dbg !74
  br i1 %cond66, label %then67, label %else68, !dbg !74

then53:                                           ; preds = %then40
  %istr56 = call i64 @__vela_i64_to_string(i64 %div44), !dbg !75
  %concat57 = call i64 @__vela_string_concat(i64 %istr56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !75
  %istr58 = call i64 @__vela_i64_to_string(i64 %div48), !dbg !75
  %concat59 = call i64 @__vela_string_concat(i64 %concat57, i64 %istr58), !dbg !75
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !75
  ret i64 %concat60, !dbg !75

else54:                                           ; preds = %then40
  br label %merge55, !dbg !75

merge55:                                          ; preds = %else54
  %istr61 = call i64 @__vela_i64_to_string(i64 %div44), !dbg !74
  %concat62 = call i64 @__vela_string_concat(i64 %istr61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !74
  ret i64 %concat62, !dbg !74

then67:                                           ; preds = %merge42
  %ns70 = load i64, ptr %ns, align 8, !dbg !76, !tbaa !9
  %div71 = sdiv i64 %ns70, 1000, !dbg !76
  %us = alloca i64, align 8, !dbg !76
  store i64 %div71, ptr %us, align 8, !dbg !76
    #dbg_declare(ptr %us, !61, !DIExpression(), !77)
  %istr72 = call i64 @__vela_i64_to_string(i64 %div71), !dbg !78
  %concat73 = call i64 @__vela_string_concat(i64 %istr72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !78
  ret i64 %concat73, !dbg !78

else68:                                           ; preds = %merge42
  br label %merge69, !dbg !78

merge69:                                          ; preds = %else68
  %ns74 = load i64, ptr %ns, align 8, !dbg !79, !tbaa !9
  %istr75 = call i64 @__vela_i64_to_string(i64 %ns74), !dbg !79
  %concat76 = call i64 @__vela_string_concat(i64 %istr75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !79
  ret i64 %concat76, !dbg !79
}

declare i64 @__vela_i64_to_string(i64)

define i64 @BenchConfig.__field_get_iterations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %iterations = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %iterations, !dbg !79
}

define i64 @BenchConfig.__field_set_iterations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchConfig.__field_get_warmup_iterations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %warmup_iterations = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %warmup_iterations, !dbg !79
}

define i64 @BenchConfig.__field_set_warmup_iterations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchConfig.__field_get_min_time_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %min_time_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %min_time_ns, !dbg !79
}

define i64 @BenchConfig.__field_set_min_time_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchConfig.__field_get_output_format(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %output_format = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %output_format, !dbg !79
}

define i64 @BenchConfig.__field_set_output_format(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchConfig.__field_get_baseline_file(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %baseline_file = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %baseline_file, !dbg !79
}

define i64 @BenchConfig.__field_set_baseline_file(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchConfig.__field_get_compare_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  %compare_enabled = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %compare_enabled, !dbg !79
}

define i64 @BenchConfig.__field_set_compare_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %name = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %name, !dbg !79
}

define i64 @BenchCase.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_group(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %group = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %group, !dbg !79
}

define i64 @BenchCase.__field_set_group(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_tags(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %tags = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %tags, !dbg !79
}

define i64 @BenchCase.__field_set_tags(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_iterations_done(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %iterations_done = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %iterations_done, !dbg !79
}

define i64 @BenchCase.__field_set_iterations_done(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_total_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %total_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %total_ns, !dbg !79
}

define i64 @BenchCase.__field_set_total_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_min_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  %min_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %min_ns, !dbg !79
}

define i64 @BenchCase.__field_set_min_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_max_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !79
  %max_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %max_ns, !dbg !79
}

define i64 @BenchCase.__field_set_max_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_alloc_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !79
  %alloc_bytes = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %alloc_bytes, !dbg !79
}

define i64 @BenchCase.__field_set_alloc_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchCase.__field_get_alloc_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !79
  %alloc_count = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %alloc_count, !dbg !79
}

define i64 @BenchCase.__field_set_alloc_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchSuite.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %name = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %name, !dbg !79
}

define i64 @BenchSuite.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchSuite.__field_get_cases(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %cases = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %cases, !dbg !79
}

define i64 @BenchSuite.__field_set_cases(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchSuite.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %config = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %config, !dbg !79
}

define i64 @BenchSuite.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchComparison.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %name = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %name, !dbg !79
}

define i64 @BenchComparison.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchComparison.__field_get_old_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %old_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %old_ns, !dbg !79
}

define i64 @BenchComparison.__field_set_old_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchComparison.__field_get_new_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %new_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %new_ns, !dbg !79
}

define i64 @BenchComparison.__field_set_new_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchComparison.__field_get_delta_pct(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %delta_pct = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %delta_pct, !dbg !79
}

define i64 @BenchComparison.__field_set_delta_pct(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchComparison.__field_get_regression(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %regression = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %regression, !dbg !79
}

define i64 @BenchComparison.__field_set_regression(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchStats.__field_get_mean_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %mean_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %mean_ns, !dbg !79
}

define i64 @BenchStats.__field_set_mean_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchStats.__field_get_median_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %median_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %median_ns, !dbg !79
}

define i64 @BenchStats.__field_set_median_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchStats.__field_get_std_dev_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %std_dev_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %std_dev_ns, !dbg !79
}

define i64 @BenchStats.__field_set_std_dev_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchStats.__field_get_p99_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %p99_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %p99_ns, !dbg !79
}

define i64 @BenchStats.__field_set_p99_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchStats.__field_get_min_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %min_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %min_ns, !dbg !79
}

define i64 @BenchStats.__field_set_min_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchStats.__field_get_max_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  %max_ns = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %max_ns, !dbg !79
}

define i64 @BenchStats.__field_set_max_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @BenchStats.__field_get_samples(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !79
  %samples = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %samples, !dbg !79
}

define i64 @BenchStats.__field_set_samples(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @create_bench_config() !dbg !80 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 1000, ptr %field, align 8, !dbg !81
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 100, ptr %field1, align 8, !dbg !81
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !81
  store i64 1000000000, ptr %field2, align 8, !dbg !81
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !81
  store i64 0, ptr %field3, align 8, !dbg !81
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !81
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !81
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !81
  store i64 0, ptr %field5, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  ret i64 %struct.i64, !dbg !81
}

declare noalias ptr @malloc(i32)

define i64 @create_bench_suite(i64 %0) !dbg !82 {
entry:
  %name = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %name, align 8, !dbg !81
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %name1 = load i64, ptr %name, align 8, !dbg !83, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !83
  store i64 %name1, ptr %field, align 8, !dbg !83
  %call = call i64 @List.new(), !dbg !83
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !83
  store i64 %call, ptr %field2, align 8, !dbg !83
  %call3 = call i64 @create_bench_config(), !dbg !83
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !83
  store i64 %call3, ptr %field4, align 8, !dbg !83
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !83
  ret i64 %struct.i64, !dbg !83
}

declare i64 @List.new()

define i64 @create_bench_case(i64 %0, i64 %1) !dbg !84 {
entry:
  %name = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %name, align 8, !dbg !83
  %group = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %group, align 8, !dbg !83
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %name1 = load i64, ptr %name, align 8, !dbg !85, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %name1, ptr %field, align 8, !dbg !85
  %group2 = load i64, ptr %group, align 8, !dbg !85, !tbaa !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 %group2, ptr %field3, align 8, !dbg !85
  %call = call i64 @List.new(), !dbg !85
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 %call, ptr %field4, align 8, !dbg !85
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !85
  store i64 0, ptr %field5, align 8, !dbg !85
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !85
  store i64 0, ptr %field6, align 8, !dbg !85
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !85
  store i64 9999999999, ptr %field7, align 8, !dbg !85
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !85
  store i64 0, ptr %field8, align 8, !dbg !85
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !85
  store i64 0, ptr %field9, align 8, !dbg !85
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !85
  store i64 0, ptr %field10, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  ret i64 %struct.i64, !dbg !85
}

define i64 @add_bench_case(i64 %0, i64 %1) !dbg !86 {
entry:
  %suite = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %suite, align 8, !dbg !85
  %c = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %c, align 8, !dbg !85
  %suite1 = load i64, ptr %suite, align 8, !dbg !85, !tbaa !9
  %s.ptr = inttoptr i64 %suite1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !85
  %cases = load i64, ptr %field, align 8, !dbg !85
  %c2 = load i64, ptr %c, align 8, !dbg !85, !tbaa !9
  %call = call i64 @List.push(i64 %cases, i64 %c2), !dbg !85
  ret i64 %call, !dbg !85
}

declare i64 @List.push(i64, i64)

define i64 @record_iteration(i64 %0, i64 %1, i64 %2) !dbg !87 {
entry:
  %c = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %c, align 8, !dbg !85
  %elapsed_ns = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %elapsed_ns, align 8, !dbg !85
  %ab = alloca i64, align 8, !dbg !85
  store i64 %2, ptr %ab, align 8, !dbg !85
  %c1 = load i64, ptr %c, align 8, !dbg !88, !tbaa !9
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !88
  %iterations_done = load i64, ptr %field, align 8, !dbg !88
  %add = add i64 %iterations_done, 1, !dbg !88
  %c2 = load i64, ptr %c, align 8, !dbg !88, !tbaa !9
  %s.ptr3 = inttoptr i64 %c2 to ptr, !dbg !88
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !88
  store i64 %add, ptr %field4, align 8, !dbg !88
  %c5 = load i64, ptr %c, align 8, !dbg !89, !tbaa !9
  %s.ptr6 = inttoptr i64 %c5 to ptr, !dbg !89
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !89
  %total_ns = load i64, ptr %field7, align 8, !dbg !89
  %elapsed_ns8 = load i64, ptr %elapsed_ns, align 8, !dbg !89, !tbaa !9
  %add9 = add i64 %total_ns, %elapsed_ns8, !dbg !89
  %c10 = load i64, ptr %c, align 8, !dbg !89, !tbaa !9
  %s.ptr11 = inttoptr i64 %c10 to ptr, !dbg !89
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 4, !dbg !89
  store i64 %add9, ptr %field12, align 8, !dbg !89
  %c13 = load i64, ptr %c, align 8, !dbg !90, !tbaa !9
  %s.ptr14 = inttoptr i64 %c13 to ptr, !dbg !90
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 7, !dbg !90
  %alloc_bytes = load i64, ptr %field15, align 8, !dbg !90
  %ab16 = load i64, ptr %ab, align 8, !dbg !90, !tbaa !9
  %add17 = add i64 %alloc_bytes, %ab16, !dbg !90
  %c18 = load i64, ptr %c, align 8, !dbg !90, !tbaa !9
  %s.ptr19 = inttoptr i64 %c18 to ptr, !dbg !90
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 7, !dbg !90
  store i64 %add17, ptr %field20, align 8, !dbg !90
  %c21 = load i64, ptr %c, align 8, !dbg !91, !tbaa !9
  %s.ptr22 = inttoptr i64 %c21 to ptr, !dbg !91
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 8, !dbg !91
  %alloc_count = load i64, ptr %field23, align 8, !dbg !91
  %add24 = add i64 %alloc_count, 1, !dbg !91
  %c25 = load i64, ptr %c, align 8, !dbg !91, !tbaa !9
  %s.ptr26 = inttoptr i64 %c25 to ptr, !dbg !91
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 8, !dbg !91
  store i64 %add24, ptr %field27, align 8, !dbg !91
  %elapsed_ns28 = load i64, ptr %elapsed_ns, align 8, !dbg !91, !tbaa !9
  %c29 = load i64, ptr %c, align 8, !dbg !91, !tbaa !9
  %s.ptr30 = inttoptr i64 %c29 to ptr, !dbg !91
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 5, !dbg !91
  %min_ns = load i64, ptr %field31, align 8, !dbg !91
  %lt = icmp slt i64 %elapsed_ns28, %min_ns, !dbg !91
  %lt.i64 = zext i1 %lt to i64, !dbg !91
  %cond = trunc i64 %lt.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  %elapsed_ns32 = load i64, ptr %elapsed_ns, align 8, !dbg !92, !tbaa !9
  %c33 = load i64, ptr %c, align 8, !dbg !92, !tbaa !9
  %s.ptr34 = inttoptr i64 %c33 to ptr, !dbg !92
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 5, !dbg !92
  store i64 %elapsed_ns32, ptr %field35, align 8, !dbg !92
  br label %merge, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %elapsed_ns32, %then ], [ 0, %else ], !dbg !92
  %elapsed_ns36 = load i64, ptr %elapsed_ns, align 8, !dbg !92, !tbaa !9
  %c37 = load i64, ptr %c, align 8, !dbg !92, !tbaa !9
  %s.ptr38 = inttoptr i64 %c37 to ptr, !dbg !92
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 6, !dbg !92
  %max_ns = load i64, ptr %field39, align 8, !dbg !92
  %gt = icmp sgt i64 %elapsed_ns36, %max_ns, !dbg !92
  %gt.i64 = zext i1 %gt to i64, !dbg !92
  %cond40 = trunc i64 %gt.i64 to i1, !dbg !92
  br i1 %cond40, label %then41, label %else42, !dbg !92

then41:                                           ; preds = %merge
  %elapsed_ns44 = load i64, ptr %elapsed_ns, align 8, !dbg !93, !tbaa !9
  %c45 = load i64, ptr %c, align 8, !dbg !93, !tbaa !9
  %s.ptr46 = inttoptr i64 %c45 to ptr, !dbg !93
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 6, !dbg !93
  store i64 %elapsed_ns44, ptr %field47, align 8, !dbg !93
  br label %merge43, !dbg !93

else42:                                           ; preds = %merge
  br label %merge43, !dbg !93

merge43:                                          ; preds = %else42, %then41
  %ifval48 = phi i64 [ %elapsed_ns44, %then41 ], [ 0, %else42 ], !dbg !93
  ret i64 %ifval48, !dbg !93
}

define i64 @compute_stats(i64 %0) !dbg !94 {
entry:
  %c = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %c, align 8, !dbg !93
  %c1 = load i64, ptr %c, align 8, !dbg !93, !tbaa !9
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !93
  %iterations_done = load i64, ptr %field, align 8, !dbg !93
  %eq = icmp eq i64 %iterations_done, 0, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !101
  store i64 0, ptr %field2, align 8, !dbg !101
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !101
  store i64 0, ptr %field3, align 8, !dbg !101
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !101
  store i64 0, ptr %field4, align 8, !dbg !101
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !101
  store i64 0, ptr %field5, align 8, !dbg !101
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !101
  store i64 0, ptr %field6, align 8, !dbg !101
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !101
  store i64 0, ptr %field7, align 8, !dbg !101
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !101
  store i64 0, ptr %field8, align 8, !dbg !101
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !101
  ret i64 %struct.i64, !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %c9 = load i64, ptr %c, align 8, !dbg !102, !tbaa !9
  %s.ptr10 = inttoptr i64 %c9 to ptr, !dbg !102
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !102
  %total_ns = load i64, ptr %field11, align 8, !dbg !102
  %c12 = load i64, ptr %c, align 8, !dbg !102, !tbaa !9
  %s.ptr13 = inttoptr i64 %c12 to ptr, !dbg !102
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !102
  %iterations_done15 = load i64, ptr %field14, align 8, !dbg !102
  %div = sdiv i64 %total_ns, %iterations_done15, !dbg !102
  %mean = alloca i64, align 8, !dbg !102
  store i64 %div, ptr %mean, align 8, !dbg !102
    #dbg_declare(ptr %mean, !96, !DIExpression(), !103)
  %c16 = load i64, ptr %c, align 8, !dbg !104, !tbaa !9
  %s.ptr17 = inttoptr i64 %c16 to ptr, !dbg !104
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 5, !dbg !104
  %min_ns = load i64, ptr %field18, align 8, !dbg !104
  %c19 = load i64, ptr %c, align 8, !dbg !104, !tbaa !9
  %s.ptr20 = inttoptr i64 %c19 to ptr, !dbg !104
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 6, !dbg !104
  %max_ns = load i64, ptr %field21, align 8, !dbg !104
  %add = add i64 %min_ns, %max_ns, !dbg !104
  %div22 = sdiv i64 %add, 2, !dbg !104
  %median_est = alloca i64, align 8, !dbg !104
  store i64 %div22, ptr %median_est, align 8, !dbg !104
    #dbg_declare(ptr %median_est, !97, !DIExpression(), !105)
  %c23 = load i64, ptr %c, align 8, !dbg !106, !tbaa !9
  %s.ptr24 = inttoptr i64 %c23 to ptr, !dbg !106
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !106
  %max_ns26 = load i64, ptr %field25, align 8, !dbg !106
  %c27 = load i64, ptr %c, align 8, !dbg !106, !tbaa !9
  %s.ptr28 = inttoptr i64 %c27 to ptr, !dbg !106
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 5, !dbg !106
  %min_ns30 = load i64, ptr %field29, align 8, !dbg !106
  %sub = sub i64 %max_ns26, %min_ns30, !dbg !106
  %range = alloca i64, align 8, !dbg !106
  store i64 %sub, ptr %range, align 8, !dbg !106
    #dbg_declare(ptr %range, !98, !DIExpression(), !107)
  %div31 = sdiv i64 %sub, 4, !dbg !108
  %std_dev_est = alloca i64, align 8, !dbg !108
  store i64 %div31, ptr %std_dev_est, align 8, !dbg !108
    #dbg_declare(ptr %std_dev_est, !99, !DIExpression(), !109)
  %c32 = load i64, ptr %c, align 8, !dbg !110, !tbaa !9
  %s.ptr33 = inttoptr i64 %c32 to ptr, !dbg !110
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 6, !dbg !110
  %max_ns35 = load i64, ptr %field34, align 8, !dbg !110
  %div36 = sdiv i64 %sub, 100, !dbg !110
  %sub37 = sub i64 %max_ns35, %div36, !dbg !110
  %p99_est = alloca i64, align 8, !dbg !110
  store i64 %sub37, ptr %p99_est, align 8, !dbg !110
    #dbg_declare(ptr %p99_est, !100, !DIExpression(), !111)
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !112
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !112
  store i64 %div, ptr %field39, align 8, !dbg !112
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !112
  store i64 %div22, ptr %field40, align 8, !dbg !112
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 2, !dbg !112
  store i64 %div31, ptr %field41, align 8, !dbg !112
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 3, !dbg !112
  store i64 %sub37, ptr %field42, align 8, !dbg !112
  %c43 = load i64, ptr %c, align 8, !dbg !112, !tbaa !9
  %s.ptr44 = inttoptr i64 %c43 to ptr, !dbg !112
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 5, !dbg !112
  %min_ns46 = load i64, ptr %field45, align 8, !dbg !112
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 4, !dbg !112
  store i64 %min_ns46, ptr %field47, align 8, !dbg !112
  %c48 = load i64, ptr %c, align 8, !dbg !112, !tbaa !9
  %s.ptr49 = inttoptr i64 %c48 to ptr, !dbg !112
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 6, !dbg !112
  %max_ns51 = load i64, ptr %field50, align 8, !dbg !112
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 5, !dbg !112
  store i64 %max_ns51, ptr %field52, align 8, !dbg !112
  %c53 = load i64, ptr %c, align 8, !dbg !112, !tbaa !9
  %s.ptr54 = inttoptr i64 %c53 to ptr, !dbg !112
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 3, !dbg !112
  %iterations_done56 = load i64, ptr %field55, align 8, !dbg !112
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct38, i32 0, i32 6, !dbg !112
  store i64 %iterations_done56, ptr %field57, align 8, !dbg !112
  %struct.i6458 = ptrtoint ptr %struct38 to i64, !dbg !112
  ret i64 %struct.i6458, !dbg !112
}

define i64 @format_bench_result(i64 %0, i64 %1) !dbg !113 {
entry:
  %c = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %c, align 8, !dbg !112
  %stats = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %stats, align 8, !dbg !112
  %stats1 = load i64, ptr %stats, align 8, !dbg !118, !tbaa !9
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !118
  %mean_ns = load i64, ptr %field, align 8, !dbg !118
  %call = call i64 @format_ns(i64 %mean_ns), !dbg !118
  %mean_str = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %mean_str, align 8, !dbg !118
    #dbg_declare(ptr %mean_str, !115, !DIExpression(), !119)
  %stats2 = load i64, ptr %stats, align 8, !dbg !120, !tbaa !9
  %s.ptr3 = inttoptr i64 %stats2 to ptr, !dbg !120
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !120
  %min_ns = load i64, ptr %field4, align 8, !dbg !120
  %call5 = call i64 @format_ns(i64 %min_ns), !dbg !120
  %min_str = alloca i64, align 8, !dbg !120
  store i64 %call5, ptr %min_str, align 8, !dbg !120
    #dbg_declare(ptr %min_str, !116, !DIExpression(), !121)
  %stats6 = load i64, ptr %stats, align 8, !dbg !122, !tbaa !9
  %s.ptr7 = inttoptr i64 %stats6 to ptr, !dbg !122
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !122
  %max_ns = load i64, ptr %field8, align 8, !dbg !122
  %call9 = call i64 @format_ns(i64 %max_ns), !dbg !122
  %max_str = alloca i64, align 8, !dbg !122
  store i64 %call9, ptr %max_str, align 8, !dbg !122
    #dbg_declare(ptr %max_str, !117, !DIExpression(), !123)
  %c10 = load i64, ptr %c, align 8, !dbg !124, !tbaa !9
  %s.ptr11 = inttoptr i64 %c10 to ptr, !dbg !124
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !124
  %name = load i64, ptr %field12, align 8, !dbg !124
  %concat = call i64 @__vela_string_concat(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !124
  %stats13 = load i64, ptr %stats, align 8, !dbg !124, !tbaa !9
  %s.ptr14 = inttoptr i64 %stats13 to ptr, !dbg !124
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 6, !dbg !124
  %samples = load i64, ptr %field15, align 8, !dbg !124
  %istr = call i64 @__vela_i64_to_string(i64 %samples), !dbg !124
  %concat16 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !124
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !124
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 %call), !dbg !124
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !124
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 %call5), !dbg !124
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !124
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 %call9), !dbg !124
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !124
  %c24 = load i64, ptr %c, align 8, !dbg !124, !tbaa !9
  %s.ptr25 = inttoptr i64 %c24 to ptr, !dbg !124
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 7, !dbg !124
  %alloc_bytes = load i64, ptr %field26, align 8, !dbg !124
  %istr27 = call i64 @__vela_i64_to_string(i64 %alloc_bytes), !dbg !124
  %concat28 = call i64 @__vela_string_concat(i64 %concat23, i64 %istr27), !dbg !124
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !124
  ret i64 %concat29, !dbg !124
}

define i64 @format_suite_text(i64 %0) !dbg !125 {
entry:
  %suite = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %suite, align 8, !dbg !124
  %out = alloca i64, align 8, !dbg !132
  %suite1 = load i64, ptr %suite, align 8, !dbg !132, !tbaa !9
  %s.ptr = inttoptr i64 %suite1 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !132
  %name = load i64, ptr %field, align 8, !dbg !132
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %name), !dbg !132
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !132
  store i64 %concat2, ptr %out, align 8, !dbg !132, !tbaa !9
    #dbg_declare(ptr %out, !127, !DIExpression(), !133)
  %i = alloca i64, align 8, !dbg !134
  store i64 0, ptr %i, align 8, !dbg !134, !tbaa !9
    #dbg_declare(ptr %i, !128, !DIExpression(), !135)
  br label %while.cond, !dbg !136

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !136, !tbaa !9
  %suite4 = load i64, ptr %suite, align 8, !dbg !136, !tbaa !9
  %s.ptr5 = inttoptr i64 %suite4 to ptr, !dbg !136
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !136
  %cases = load i64, ptr %field6, align 8, !dbg !136
  %call = call i64 @List.len(i64 %cases), !dbg !136
  %lt = icmp slt i64 %i3, %call, !dbg !136
  %lt.i64 = zext i1 %lt to i64, !dbg !136
  %cond = trunc i64 %lt.i64 to i1, !dbg !136
  br i1 %cond, label %while.body, label %while.end, !dbg !136

while.body:                                       ; preds = %while.cond
  %suite7 = load i64, ptr %suite, align 8, !dbg !137, !tbaa !9
  %s.ptr8 = inttoptr i64 %suite7 to ptr, !dbg !137
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !137
  %cases10 = load i64, ptr %field9, align 8, !dbg !137
  %i11 = load i64, ptr %i, align 8, !dbg !137, !tbaa !9
  %call12 = call i64 @List.get(i64 %cases10, i64 %i11), !dbg !137
  %c = alloca i64, align 8, !dbg !137
  store i64 %call12, ptr %c, align 8, !dbg !137
    #dbg_declare(ptr %c, !129, !DIExpression(), !138)
  %call13 = call i64 @compute_stats(i64 %call12), !dbg !139
  %st = alloca i64, align 8, !dbg !139
  store i64 %call13, ptr %st, align 8, !dbg !139
    #dbg_declare(ptr %st, !130, !DIExpression(), !140)
  %call14 = call i64 @format_bench_result(i64 %call12, i64 %call13), !dbg !141
  %line = alloca i64, align 8, !dbg !141
  store i64 %call14, ptr %line, align 8, !dbg !141
    #dbg_declare(ptr %line, !131, !DIExpression(), !142)
  %out15 = load i64, ptr %out, align 8, !dbg !143, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %out15), !dbg !143
  %concat16 = call i64 @__vela_string_concat(i64 %istr, i64 %call14), !dbg !143
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !143
  store i64 %concat17, ptr %out, align 8, !dbg !143, !tbaa !9
  %i18 = load i64, ptr %i, align 8, !dbg !144, !tbaa !9
  %add = add i64 %i18, 1, !dbg !144
  store i64 %add, ptr %i, align 8, !dbg !144, !tbaa !9
  br label %while.cond, !dbg !144

while.end:                                        ; preds = %while.cond
  %out19 = load i64, ptr %out, align 8, !dbg !145, !tbaa !9
  %istr20 = call i64 @__vela_i64_to_string(i64 %out19), !dbg !145
  %concat21 = call i64 @__vela_string_concat(i64 %istr20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !145
  %suite22 = load i64, ptr %suite, align 8, !dbg !145, !tbaa !9
  %s.ptr23 = inttoptr i64 %suite22 to ptr, !dbg !145
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !145
  %cases25 = load i64, ptr %field24, align 8, !dbg !145
  %call26 = call i64 @List.len(i64 %cases25), !dbg !145
  %istr27 = call i64 @__vela_i64_to_string(i64 %call26), !dbg !145
  %concat28 = call i64 @__vela_string_concat(i64 %concat21, i64 %istr27), !dbg !145
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !145
  store i64 %concat29, ptr %out, align 8, !dbg !145, !tbaa !9
  %out30 = load i64, ptr %out, align 8, !dbg !146, !tbaa !9
  ret i64 %out30, !dbg !146
}

declare i64 @List.len(i64)

declare i64 @List.get(i64, i64)

define i64 @format_suite_json(i64 %0) !dbg !147 {
entry:
  %suite = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %suite, align 8, !dbg !146
  %lb = alloca i64, align 8, !dbg !158
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !158
    #dbg_declare(ptr %lb, !149, !DIExpression(), !159)
  %rb = alloca i64, align 8, !dbg !160
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !160
    #dbg_declare(ptr %rb, !150, !DIExpression(), !161)
  %q = alloca i64, align 8, !dbg !162
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !162
    #dbg_declare(ptr %q, !151, !DIExpression(), !163)
  %out = alloca i64, align 8, !dbg !164
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !164
  %concat1 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !164
  %concat2 = call i64 @__vela_string_concat(i64 %concat1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !164
  %concat3 = call i64 @__vela_string_concat(i64 %concat2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !164
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !164
  %suite5 = load i64, ptr %suite, align 8, !dbg !164, !tbaa !9
  %s.ptr = inttoptr i64 %suite5 to ptr, !dbg !164
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  %name = load i64, ptr %field, align 8, !dbg !164
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %name), !dbg !164
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !164
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !164
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !164
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !164
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !164
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !164
  store i64 %concat12, ptr %out, align 8, !dbg !164, !tbaa !9
    #dbg_declare(ptr %out, !152, !DIExpression(), !165)
  %i = alloca i64, align 8, !dbg !166
  store i64 0, ptr %i, align 8, !dbg !166, !tbaa !9
    #dbg_declare(ptr %i, !153, !DIExpression(), !167)
  br label %while.cond, !dbg !168

while.cond:                                       ; preds = %merge, %entry
  %i13 = load i64, ptr %i, align 8, !dbg !168, !tbaa !9
  %suite14 = load i64, ptr %suite, align 8, !dbg !168, !tbaa !9
  %s.ptr15 = inttoptr i64 %suite14 to ptr, !dbg !168
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !168
  %cases = load i64, ptr %field16, align 8, !dbg !168
  %call = call i64 @List.len(i64 %cases), !dbg !168
  %lt = icmp slt i64 %i13, %call, !dbg !168
  %lt.i64 = zext i1 %lt to i64, !dbg !168
  %cond = trunc i64 %lt.i64 to i1, !dbg !168
  br i1 %cond, label %while.body, label %while.end, !dbg !168

while.body:                                       ; preds = %while.cond
  %suite17 = load i64, ptr %suite, align 8, !dbg !169, !tbaa !9
  %s.ptr18 = inttoptr i64 %suite17 to ptr, !dbg !169
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !169
  %cases20 = load i64, ptr %field19, align 8, !dbg !169
  %i21 = load i64, ptr %i, align 8, !dbg !169, !tbaa !9
  %call22 = call i64 @List.get(i64 %cases20, i64 %i21), !dbg !169
  %c = alloca i64, align 8, !dbg !169
  store i64 %call22, ptr %c, align 8, !dbg !169
    #dbg_declare(ptr %c, !154, !DIExpression(), !170)
  %call23 = call i64 @compute_stats(i64 %call22), !dbg !171
  %st = alloca i64, align 8, !dbg !171
  store i64 %call23, ptr %st, align 8, !dbg !171
    #dbg_declare(ptr %st, !155, !DIExpression(), !172)
  %fget = call i64 @BenchComparison.__field_get_name(i64 %call22), !dbg !173
  %call24 = call i64 @escape_json_str(i64 %fget), !dbg !173
  %esc_name = alloca i64, align 8, !dbg !173
  store i64 %call24, ptr %esc_name, align 8, !dbg !173
    #dbg_declare(ptr %esc_name, !156, !DIExpression(), !174)
  %fget25 = call i64 @BenchCase.__field_get_group(i64 %call22), !dbg !175
  %call26 = call i64 @escape_json_str(i64 %fget25), !dbg !175
  %esc_group = alloca i64, align 8, !dbg !175
  store i64 %call26, ptr %esc_group, align 8, !dbg !175
    #dbg_declare(ptr %esc_group, !157, !DIExpression(), !176)
  %i27 = load i64, ptr %i, align 8, !dbg !175, !tbaa !9
  %gt = icmp sgt i64 %i27, 0, !dbg !175
  %gt.i64 = zext i1 %gt to i64, !dbg !175
  %cond28 = trunc i64 %gt.i64 to i1, !dbg !175
  br i1 %cond28, label %then, label %else, !dbg !175

while.end:                                        ; preds = %while.cond
  %out93 = load i64, ptr %out, align 8, !dbg !177, !tbaa !9
  %istr94 = call i64 @__vela_i64_to_string(i64 %out93), !dbg !177
  %concat95 = call i64 @__vela_string_concat(i64 %istr94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !177
  %concat96 = call i64 @__vela_string_concat(i64 %concat95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !177
  store i64 %concat96, ptr %out, align 8, !dbg !177, !tbaa !9
  %out97 = load i64, ptr %out, align 8, !dbg !178, !tbaa !9
  ret i64 %out97, !dbg !178

then:                                             ; preds = %while.body
  %out29 = load i64, ptr %out, align 8, !dbg !179, !tbaa !9
  %istr = call i64 @__vela_i64_to_string(i64 %out29), !dbg !179
  %concat30 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !179
  store i64 %concat30, ptr %out, align 8, !dbg !179, !tbaa !9
  br label %merge, !dbg !179

else:                                             ; preds = %while.body
  br label %merge, !dbg !179

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat30, %then ], [ 0, %else ], !dbg !179
  %out31 = load i64, ptr %out, align 8, !dbg !180, !tbaa !9
  %istr32 = call i64 @__vela_i64_to_string(i64 %out31), !dbg !180
  %concat33 = call i64 @__vela_string_concat(i64 %istr32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !180
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !180
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !180
  %concat38 = call i64 @__vela_string_concat(i64 %concat37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 %call24), !dbg !180
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !180
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !180
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat45 = call i64 @__vela_string_concat(i64 %concat44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !180
  %concat46 = call i64 @__vela_string_concat(i64 %concat45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat47 = call i64 @__vela_string_concat(i64 %concat46, i64 %call26), !dbg !180
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !180
  %concat50 = call i64 @__vela_string_concat(i64 %concat49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !180
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !180
  %s.ptr54 = inttoptr i64 %call23 to ptr, !dbg !180
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !180
  %mean_ns = load i64, ptr %field55, align 8, !dbg !180
  %istr56 = call i64 @__vela_i64_to_string(i64 %mean_ns), !dbg !180
  %concat57 = call i64 @__vela_string_concat(i64 %concat53, i64 %istr56), !dbg !180
  %concat58 = call i64 @__vela_string_concat(i64 %concat57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !180
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !180
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !180
  %s.ptr63 = inttoptr i64 %call23 to ptr, !dbg !180
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 4, !dbg !180
  %min_ns = load i64, ptr %field64, align 8, !dbg !180
  %istr65 = call i64 @__vela_i64_to_string(i64 %min_ns), !dbg !180
  %concat66 = call i64 @__vela_string_concat(i64 %concat62, i64 %istr65), !dbg !180
  %concat67 = call i64 @__vela_string_concat(i64 %concat66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !180
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !180
  %concat70 = call i64 @__vela_string_concat(i64 %concat69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !180
  %s.ptr72 = inttoptr i64 %call23 to ptr, !dbg !180
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 5, !dbg !180
  %max_ns = load i64, ptr %field73, align 8, !dbg !180
  %istr74 = call i64 @__vela_i64_to_string(i64 %max_ns), !dbg !180
  %concat75 = call i64 @__vela_string_concat(i64 %concat71, i64 %istr74), !dbg !180
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !180
  %concat77 = call i64 @__vela_string_concat(i64 %concat76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat78 = call i64 @__vela_string_concat(i64 %concat77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !180
  %concat79 = call i64 @__vela_string_concat(i64 %concat78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat80 = call i64 @__vela_string_concat(i64 %concat79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !180
  %s.ptr81 = inttoptr i64 %call23 to ptr, !dbg !180
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 6, !dbg !180
  %samples = load i64, ptr %field82, align 8, !dbg !180
  %istr83 = call i64 @__vela_i64_to_string(i64 %samples), !dbg !180
  %concat84 = call i64 @__vela_string_concat(i64 %concat80, i64 %istr83), !dbg !180
  %concat85 = call i64 @__vela_string_concat(i64 %concat84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !180
  %concat86 = call i64 @__vela_string_concat(i64 %concat85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat87 = call i64 @__vela_string_concat(i64 %concat86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !180
  %concat88 = call i64 @__vela_string_concat(i64 %concat87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !180
  %concat89 = call i64 @__vela_string_concat(i64 %concat88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !180
  %concat90 = call i64 @__vela_string_concat(i64 %concat89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !180
  %concat91 = call i64 @__vela_string_concat(i64 %concat90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !180
  store i64 %concat91, ptr %out, align 8, !dbg !180, !tbaa !9
  %i92 = load i64, ptr %i, align 8, !dbg !181, !tbaa !9
  %add = add i64 %i92, 1, !dbg !181
  store i64 %add, ptr %i, align 8, !dbg !181, !tbaa !9
  br label %while.cond, !dbg !181
}

define i64 @format_suite_csv(i64 %0) !dbg !182 {
entry:
  %suite = alloca i64, align 8, !dbg !178
  store i64 %0, ptr %suite, align 8, !dbg !178
  %out = alloca i64, align 8, !dbg !188
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !188, !tbaa !9
    #dbg_declare(ptr %out, !184, !DIExpression(), !189)
  %i = alloca i64, align 8, !dbg !190
  store i64 0, ptr %i, align 8, !dbg !190, !tbaa !9
    #dbg_declare(ptr %i, !185, !DIExpression(), !191)
  br label %while.cond, !dbg !192

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !192, !tbaa !9
  %suite2 = load i64, ptr %suite, align 8, !dbg !192, !tbaa !9
  %s.ptr = inttoptr i64 %suite2 to ptr, !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !192
  %cases = load i64, ptr %field, align 8, !dbg !192
  %call = call i64 @List.len(i64 %cases), !dbg !192
  %lt = icmp slt i64 %i1, %call, !dbg !192
  %lt.i64 = zext i1 %lt to i64, !dbg !192
  %cond = trunc i64 %lt.i64 to i1, !dbg !192
  br i1 %cond, label %while.body, label %while.end, !dbg !192

while.body:                                       ; preds = %while.cond
  %suite3 = load i64, ptr %suite, align 8, !dbg !193, !tbaa !9
  %s.ptr4 = inttoptr i64 %suite3 to ptr, !dbg !193
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !193
  %cases6 = load i64, ptr %field5, align 8, !dbg !193
  %i7 = load i64, ptr %i, align 8, !dbg !193, !tbaa !9
  %call8 = call i64 @List.get(i64 %cases6, i64 %i7), !dbg !193
  %c = alloca i64, align 8, !dbg !193
  store i64 %call8, ptr %c, align 8, !dbg !193
    #dbg_declare(ptr %c, !186, !DIExpression(), !194)
  %call9 = call i64 @compute_stats(i64 %call8), !dbg !195
  %st = alloca i64, align 8, !dbg !195
  store i64 %call9, ptr %st, align 8, !dbg !195
    #dbg_declare(ptr %st, !187, !DIExpression(), !196)
  %out10 = load i64, ptr %out, align 8, !dbg !197, !tbaa !9
  %concat = call i64 @__vela_string_concat(i64 %out10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !197
  %concat11 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !197
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !197
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !197
  %s.ptr14 = inttoptr i64 %call9 to ptr, !dbg !197
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !197
  %mean_ns = load i64, ptr %field15, align 8, !dbg !197
  %istr = call i64 @__vela_i64_to_string(i64 %mean_ns), !dbg !197
  %concat16 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr), !dbg !197
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !197
  %s.ptr18 = inttoptr i64 %call9 to ptr, !dbg !197
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !197
  %min_ns = load i64, ptr %field19, align 8, !dbg !197
  %istr20 = call i64 @__vela_i64_to_string(i64 %min_ns), !dbg !197
  %concat21 = call i64 @__vela_string_concat(i64 %concat17, i64 %istr20), !dbg !197
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !197
  %s.ptr23 = inttoptr i64 %call9 to ptr, !dbg !197
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !197
  %max_ns = load i64, ptr %field24, align 8, !dbg !197
  %istr25 = call i64 @__vela_i64_to_string(i64 %max_ns), !dbg !197
  %concat26 = call i64 @__vela_string_concat(i64 %concat22, i64 %istr25), !dbg !197
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !197
  %s.ptr28 = inttoptr i64 %call9 to ptr, !dbg !197
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !197
  %samples = load i64, ptr %field29, align 8, !dbg !197
  %istr30 = call i64 @__vela_i64_to_string(i64 %samples), !dbg !197
  %concat31 = call i64 @__vela_string_concat(i64 %concat27, i64 %istr30), !dbg !197
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !197
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !197
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !197
  store i64 %concat34, ptr %out, align 8, !dbg !197, !tbaa !9
  %i35 = load i64, ptr %i, align 8, !dbg !198, !tbaa !9
  %add = add i64 %i35, 1, !dbg !198
  store i64 %add, ptr %i, align 8, !dbg !198, !tbaa !9
  br label %while.cond, !dbg !198

while.end:                                        ; preds = %while.cond
  %out36 = load i64, ptr %out, align 8, !dbg !199, !tbaa !9
  ret i64 %out36, !dbg !199
}

define i64 @compare_results(i64 %0, i64 %1) !dbg !200 {
entry:
  %old_case = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %old_case, align 8, !dbg !199
  %new_case = alloca i64, align 8, !dbg !199
  store i64 %1, ptr %new_case, align 8, !dbg !199
  %old_case1 = load i64, ptr %old_case, align 8, !dbg !206, !tbaa !9
  %call = call i64 @compute_stats(i64 %old_case1), !dbg !206
  %old_st = alloca i64, align 8, !dbg !206
  store i64 %call, ptr %old_st, align 8, !dbg !206
    #dbg_declare(ptr %old_st, !202, !DIExpression(), !207)
  %new_case2 = load i64, ptr %new_case, align 8, !dbg !208, !tbaa !9
  %call3 = call i64 @compute_stats(i64 %new_case2), !dbg !208
  %new_st = alloca i64, align 8, !dbg !208
  store i64 %call3, ptr %new_st, align 8, !dbg !208
    #dbg_declare(ptr %new_st, !203, !DIExpression(), !209)
  %delta = alloca i64, align 8, !dbg !210
  store i64 0, ptr %delta, align 8, !dbg !210, !tbaa !9
    #dbg_declare(ptr %delta, !204, !DIExpression(), !211)
  %regr = alloca i64, align 8, !dbg !212
  store i64 0, ptr %regr, align 8, !dbg !212, !tbaa !9
    #dbg_declare(ptr %regr, !205, !DIExpression(), !213)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !212
  %mean_ns = load i64, ptr %field, align 8, !dbg !212
  %gt = icmp sgt i64 %mean_ns, 0, !dbg !212
  %gt.i64 = zext i1 %gt to i64, !dbg !212
  %cond = trunc i64 %gt.i64 to i1, !dbg !212
  br i1 %cond, label %then, label %else, !dbg !212

then:                                             ; preds = %entry
  %s.ptr4 = inttoptr i64 %call3 to ptr, !dbg !214
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !214
  %mean_ns6 = load i64, ptr %field5, align 8, !dbg !214
  %s.ptr7 = inttoptr i64 %call to ptr, !dbg !214
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !214
  %mean_ns9 = load i64, ptr %field8, align 8, !dbg !214
  %sub = sub i64 %mean_ns6, %mean_ns9, !dbg !214
  %mul = mul i64 %sub, 100, !dbg !214
  %s.ptr10 = inttoptr i64 %call to ptr, !dbg !214
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !214
  %mean_ns12 = load i64, ptr %field11, align 8, !dbg !214
  %div = sdiv i64 %mul, %mean_ns12, !dbg !214
  store i64 %div, ptr %delta, align 8, !dbg !214, !tbaa !9
  br label %merge, !dbg !214

else:                                             ; preds = %entry
  br label %merge, !dbg !214

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %div, %then ], [ 0, %else ], !dbg !214
  %delta13 = load i64, ptr %delta, align 8, !dbg !214, !tbaa !9
  %gt14 = icmp sgt i64 %delta13, 0, !dbg !214
  %gt.i6415 = zext i1 %gt14 to i64, !dbg !214
  %cond16 = trunc i64 %gt.i6415 to i1, !dbg !214
  br i1 %cond16, label %then17, label %else18, !dbg !214

then17:                                           ; preds = %merge
  store i64 1, ptr %regr, align 8, !dbg !215, !tbaa !9
  br label %merge19, !dbg !215

else18:                                           ; preds = %merge
  br label %merge19, !dbg !215

merge19:                                          ; preds = %else18, %then17
  %ifval20 = phi i64 [ 1, %then17 ], [ 0, %else18 ], !dbg !215
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !216
  %old_case21 = load i64, ptr %old_case, align 8, !dbg !216, !tbaa !9
  %s.ptr22 = inttoptr i64 %old_case21 to ptr, !dbg !216
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !216
  %name = load i64, ptr %field23, align 8, !dbg !216
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !216
  store i64 %name, ptr %field24, align 8, !dbg !216
  %s.ptr25 = inttoptr i64 %call to ptr, !dbg !216
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !216
  %mean_ns27 = load i64, ptr %field26, align 8, !dbg !216
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !216
  store i64 %mean_ns27, ptr %field28, align 8, !dbg !216
  %s.ptr29 = inttoptr i64 %call3 to ptr, !dbg !216
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !216
  %mean_ns31 = load i64, ptr %field30, align 8, !dbg !216
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !216
  store i64 %mean_ns31, ptr %field32, align 8, !dbg !216
  %delta33 = load i64, ptr %delta, align 8, !dbg !216, !tbaa !9
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !216
  store i64 %delta33, ptr %field34, align 8, !dbg !216
  %regr35 = load i64, ptr %regr, align 8, !dbg !216, !tbaa !9
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !216
  store i64 %regr35, ptr %field36, align 8, !dbg !216
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !216
  ret i64 %struct.i64, !dbg !216
}

define i64 @is_regression(i64 %0, i64 %1) !dbg !217 {
entry:
  %comp = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %comp, align 8, !dbg !216
  %threshold_pct = alloca i64, align 8, !dbg !216
  store i64 %1, ptr %threshold_pct, align 8, !dbg !216
  %comp1 = load i64, ptr %comp, align 8, !dbg !216, !tbaa !9
  %s.ptr = inttoptr i64 %comp1 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !216
  %regression = load i64, ptr %field, align 8, !dbg !216
  %not.cmp = icmp eq i64 %regression, 0, !dbg !216
  %not = zext i1 %not.cmp to i64, !dbg !216
  %cond = trunc i64 %not to i1, !dbg !216
  br i1 %cond, label %then, label %else, !dbg !216

then:                                             ; preds = %entry
  ret i64 0, !dbg !218

else:                                             ; preds = %entry
  br label %merge, !dbg !218

merge:                                            ; preds = %else
  %comp2 = load i64, ptr %comp, align 8, !dbg !218, !tbaa !9
  %s.ptr3 = inttoptr i64 %comp2 to ptr, !dbg !218
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !218
  %delta_pct = load i64, ptr %field4, align 8, !dbg !218
  %threshold_pct5 = load i64, ptr %threshold_pct, align 8, !dbg !218, !tbaa !9
  %gt = icmp sgt i64 %delta_pct, %threshold_pct5, !dbg !218
  %gt.i64 = zext i1 %gt to i64, !dbg !218
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !218
  br i1 %cond6, label %then7, label %else8, !dbg !218

then7:                                            ; preds = %merge
  ret i64 1, !dbg !219

else8:                                            ; preds = %merge
  br label %merge9, !dbg !219

merge9:                                           ; preds = %else8
  ret i64 0, !dbg !220
}

define i64 @format_comparison(i64 %0) !dbg !221 {
entry:
  %comp = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %comp, align 8, !dbg !220
  %comp1 = load i64, ptr %comp, align 8, !dbg !225, !tbaa !9
  %s.ptr = inttoptr i64 %comp1 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !225
  %old_ns = load i64, ptr %field, align 8, !dbg !225
  %call = call i64 @format_ns(i64 %old_ns), !dbg !225
  %old_str = alloca i64, align 8, !dbg !225
  store i64 %call, ptr %old_str, align 8, !dbg !225
    #dbg_declare(ptr %old_str, !223, !DIExpression(), !226)
  %comp2 = load i64, ptr %comp, align 8, !dbg !227, !tbaa !9
  %s.ptr3 = inttoptr i64 %comp2 to ptr, !dbg !227
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !227
  %new_ns = load i64, ptr %field4, align 8, !dbg !227
  %call5 = call i64 @format_ns(i64 %new_ns), !dbg !227
  %new_str = alloca i64, align 8, !dbg !227
  store i64 %call5, ptr %new_str, align 8, !dbg !227
    #dbg_declare(ptr %new_str, !224, !DIExpression(), !228)
  %comp6 = load i64, ptr %comp, align 8, !dbg !227, !tbaa !9
  %s.ptr7 = inttoptr i64 %comp6 to ptr, !dbg !227
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !227
  %regression = load i64, ptr %field8, align 8, !dbg !227
  %cond = trunc i64 %regression to i1, !dbg !227
  br i1 %cond, label %then, label %else, !dbg !227

then:                                             ; preds = %entry
  %comp9 = load i64, ptr %comp, align 8, !dbg !229, !tbaa !9
  %s.ptr10 = inttoptr i64 %comp9 to ptr, !dbg !229
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !229
  %name = load i64, ptr %field11, align 8, !dbg !229
  %concat = call i64 @__vela_string_concat(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !229
  %concat12 = call i64 @__vela_string_concat(i64 %concat, i64 %call), !dbg !229
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !229
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %call5), !dbg !229
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !229
  %comp16 = load i64, ptr %comp, align 8, !dbg !229, !tbaa !9
  %s.ptr17 = inttoptr i64 %comp16 to ptr, !dbg !229
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !229
  %delta_pct = load i64, ptr %field18, align 8, !dbg !229
  %istr = call i64 @__vela_i64_to_string(i64 %delta_pct), !dbg !229
  %concat19 = call i64 @__vela_string_concat(i64 %concat15, i64 %istr), !dbg !229
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !229
  ret i64 %concat20, !dbg !229

else:                                             ; preds = %entry
  br label %merge, !dbg !229

merge:                                            ; preds = %else
  %comp21 = load i64, ptr %comp, align 8, !dbg !230, !tbaa !9
  %s.ptr22 = inttoptr i64 %comp21 to ptr, !dbg !230
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !230
  %name24 = load i64, ptr %field23, align 8, !dbg !230
  %concat25 = call i64 @__vela_string_concat(i64 %name24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !230
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 %call), !dbg !230
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !230
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 %call5), !dbg !230
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !230
  %comp30 = load i64, ptr %comp, align 8, !dbg !230, !tbaa !9
  %s.ptr31 = inttoptr i64 %comp30 to ptr, !dbg !230
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !230
  %delta_pct33 = load i64, ptr %field32, align 8, !dbg !230
  %istr34 = call i64 @__vela_i64_to_string(i64 %delta_pct33), !dbg !230
  %concat35 = call i64 @__vela_string_concat(i64 %concat29, i64 %istr34), !dbg !230
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !230
  ret i64 %concat36, !dbg !230
}

define i64 @validate_bench_config(i64 %0) !dbg !231 {
entry:
  %config = alloca i64, align 8, !dbg !230
  store i64 %0, ptr %config, align 8, !dbg !230
  %config1 = load i64, ptr %config, align 8, !dbg !230, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !230
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !230
  %iterations = load i64, ptr %field, align 8, !dbg !230
  %le = icmp sle i64 %iterations, 0, !dbg !230
  %le.i64 = zext i1 %le to i64, !dbg !230
  %cond = trunc i64 %le.i64 to i1, !dbg !230
  br i1 %cond, label %then, label %else, !dbg !230

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !232

else:                                             ; preds = %entry
  br label %merge, !dbg !232

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !232, !tbaa !9
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !232
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !232
  %warmup_iterations = load i64, ptr %field4, align 8, !dbg !232
  %lt = icmp slt i64 %warmup_iterations, 0, !dbg !232
  %lt.i64 = zext i1 %lt to i64, !dbg !232
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !232
  br i1 %cond5, label %then6, label %else7, !dbg !232

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !233

else7:                                            ; preds = %merge
  br label %merge8, !dbg !233

merge8:                                           ; preds = %else7
  %config9 = load i64, ptr %config, align 8, !dbg !233, !tbaa !9
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !233
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !233
  %min_time_ns = load i64, ptr %field11, align 8, !dbg !233
  %le12 = icmp sle i64 %min_time_ns, 0, !dbg !233
  %le.i6413 = zext i1 %le12 to i64, !dbg !233
  %cond14 = trunc i64 %le.i6413 to i1, !dbg !233
  br i1 %cond14, label %then15, label %else16, !dbg !233

then15:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), !dbg !234

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !234

merge17:                                          ; preds = %else16
  %config18 = load i64, ptr %config, align 8, !dbg !234, !tbaa !9
  %s.ptr19 = inttoptr i64 %config18 to ptr, !dbg !234
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !234
  %output_format = load i64, ptr %field20, align 8, !dbg !234
  %lt21 = icmp slt i64 %output_format, 0, !dbg !234
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !234
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !234
  br i1 %cond23, label %then24, label %else25, !dbg !234

then24:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !235

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !235

merge26:                                          ; preds = %else25
  %config27 = load i64, ptr %config, align 8, !dbg !235, !tbaa !9
  %s.ptr28 = inttoptr i64 %config27 to ptr, !dbg !235
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !235
  %output_format30 = load i64, ptr %field29, align 8, !dbg !235
  %gt = icmp sgt i64 %output_format30, 2, !dbg !235
  %gt.i64 = zext i1 %gt to i64, !dbg !235
  %cond31 = trunc i64 %gt.i64 to i1, !dbg !235
  br i1 %cond31, label %then32, label %else33, !dbg !235

then32:                                           ; preds = %merge26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !236

else33:                                           ; preds = %merge26
  br label %merge34, !dbg !236

merge34:                                          ; preds = %else33
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !237
}

define i64 @filter_cases_by_group(i64 %0, i64 %1) !dbg !238 {
entry:
  %suite = alloca i64, align 8, !dbg !237
  store i64 %0, ptr %suite, align 8, !dbg !237
  %group = alloca i64, align 8, !dbg !237
  store i64 %1, ptr %group, align 8, !dbg !237
  %result = alloca i64, align 8, !dbg !243
  %call = call i64 @List.new(), !dbg !243
  store i64 %call, ptr %result, align 8, !dbg !243, !tbaa !9
    #dbg_declare(ptr %result, !240, !DIExpression(), !244)
  %i = alloca i64, align 8, !dbg !245
  store i64 0, ptr %i, align 8, !dbg !245, !tbaa !9
    #dbg_declare(ptr %i, !241, !DIExpression(), !246)
  br label %while.cond, !dbg !247

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !247, !tbaa !9
  %suite2 = load i64, ptr %suite, align 8, !dbg !247, !tbaa !9
  %s.ptr = inttoptr i64 %suite2 to ptr, !dbg !247
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !247
  %cases = load i64, ptr %field, align 8, !dbg !247
  %call3 = call i64 @List.len(i64 %cases), !dbg !247
  %lt = icmp slt i64 %i1, %call3, !dbg !247
  %lt.i64 = zext i1 %lt to i64, !dbg !247
  %cond = trunc i64 %lt.i64 to i1, !dbg !247
  br i1 %cond, label %while.body, label %while.end, !dbg !247

while.body:                                       ; preds = %while.cond
  %suite4 = load i64, ptr %suite, align 8, !dbg !248, !tbaa !9
  %s.ptr5 = inttoptr i64 %suite4 to ptr, !dbg !248
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !248
  %cases7 = load i64, ptr %field6, align 8, !dbg !248
  %i8 = load i64, ptr %i, align 8, !dbg !248, !tbaa !9
  %call9 = call i64 @List.get(i64 %cases7, i64 %i8), !dbg !248
  %c = alloca i64, align 8, !dbg !248
  store i64 %call9, ptr %c, align 8, !dbg !248
    #dbg_declare(ptr %c, !242, !DIExpression(), !249)
  %fget = call i64 @BenchCase.__field_get_group(i64 %call9), !dbg !248
  %group10 = load i64, ptr %group, align 8, !dbg !248, !tbaa !9
  %streq = call i64 @str_eq(i64 %fget, i64 %group10), !dbg !248
  %cond11 = trunc i64 %streq to i1, !dbg !248
  br i1 %cond11, label %then, label %else, !dbg !248

while.end:                                        ; preds = %while.cond
  %result15 = load i64, ptr %result, align 8, !dbg !250, !tbaa !9
  ret i64 %result15, !dbg !250

then:                                             ; preds = %while.body
  %result12 = load i64, ptr %result, align 8, !dbg !248, !tbaa !9
  %call13 = call i64 @List.push(i64 %result12, i64 %call9), !dbg !248
  br label %merge, !dbg !248

else:                                             ; preds = %while.body
  br label %merge, !dbg !248

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ], !dbg !248
  %i14 = load i64, ptr %i, align 8, !dbg !251, !tbaa !9
  %add = add i64 %i14, 1, !dbg !251
  store i64 %add, ptr %i, align 8, !dbg !251, !tbaa !9
  br label %while.cond, !dbg !251
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/bench/harness.vl", directory: ".")
!2 = distinct !DISubprogram(name: "contains_substr", linkageName: "contains_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 9, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 10, type: !7)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 7, column: 28, scope: !2)
!14 = !DILocation(line: 8, column: 40, scope: !2)
!15 = !DILocation(line: 9, column: 5, scope: !2)
!16 = !DILocation(line: 9, scope: !2)
!17 = !DILocation(line: 10, column: 5, scope: !2)
!18 = !DILocation(line: 10, scope: !2)
!19 = !DILocation(line: 11, column: 5, scope: !2)
!20 = !DILocation(line: 15, column: 5, scope: !2)
!21 = !DILocation(line: 12, column: 60, scope: !2)
!22 = !DILocation(line: 13, column: 11, scope: !2)
!23 = distinct !DISubprogram(name: "i64_sqrt", linkageName: "i64_sqrt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26}
!25 = !DILocalVariable(name: "guess", scope: !23, file: !1, line: 20, type: !7)
!26 = !DILocalVariable(name: "prev", scope: !23, file: !1, line: 22, type: !7)
!27 = !DILocation(line: 19, column: 19, scope: !23)
!28 = !DILocation(line: 20, column: 5, scope: !23)
!29 = !DILocation(line: 20, scope: !23)
!30 = !DILocation(line: 21, column: 21, scope: !23)
!31 = !DILocation(line: 22, column: 5, scope: !23)
!32 = !DILocation(line: 22, scope: !23)
!33 = !DILocation(line: 23, column: 5, scope: !23)
!34 = !DILocation(line: 24, column: 14, scope: !23)
!35 = !DILocation(line: 25, column: 15, scope: !23)
!36 = !DILocation(line: 27, column: 5, scope: !23)
!37 = distinct !DISubprogram(name: "escape_json_str", linkageName: "escape_json_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40, !41}
!39 = !DILocalVariable(name: "out", scope: !37, file: !1, line: 31, type: !7)
!40 = !DILocalVariable(name: "i", scope: !37, file: !1, line: 32, type: !7)
!41 = !DILocalVariable(name: "b", scope: !37, file: !1, line: 34, type: !7)
!42 = !DILocation(line: 31, column: 5, scope: !37)
!43 = !DILocation(line: 31, scope: !37)
!44 = !DILocation(line: 32, column: 5, scope: !37)
!45 = !DILocation(line: 32, scope: !37)
!46 = !DILocation(line: 33, column: 5, scope: !37)
!47 = !DILocation(line: 34, column: 9, scope: !37)
!48 = !DILocation(line: 34, scope: !37)
!49 = !DILocation(line: 41, column: 5, scope: !37)
!50 = !DILocation(line: 35, column: 26, scope: !37)
!51 = !DILocation(line: 38, column: 20, scope: !37)
!52 = !DILocation(line: 39, column: 11, scope: !37)
!53 = !DILocation(line: 36, column: 31, scope: !37)
!54 = !DILocation(line: 37, column: 31, scope: !37)
!55 = distinct !DISubprogram(name: "format_ns", linkageName: "format_ns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59, !60, !61}
!57 = !DILocalVariable(name: "secs", scope: !55, file: !1, line: 46, type: !7)
!58 = !DILocalVariable(name: "frac", scope: !55, file: !1, line: 47, type: !7)
!59 = !DILocalVariable(name: "ms", scope: !55, file: !1, line: 54, type: !7)
!60 = !DILocalVariable(name: "frac", scope: !55, file: !1, line: 55, type: !7)
!61 = !DILocalVariable(name: "us", scope: !55, file: !1, line: 60, type: !7)
!62 = !DILocation(line: 46, column: 9, scope: !55)
!63 = !DILocation(line: 46, scope: !55)
!64 = !DILocation(line: 47, column: 9, scope: !55)
!65 = !DILocation(line: 47, scope: !55)
!66 = !DILocation(line: 51, column: 9, scope: !55)
!67 = !DILocation(line: 48, column: 26, scope: !55)
!68 = !DILocation(line: 49, column: 25, scope: !55)
!69 = !DILocation(line: 50, column: 23, scope: !55)
!70 = !DILocation(line: 54, column: 9, scope: !55)
!71 = !DILocation(line: 54, scope: !55)
!72 = !DILocation(line: 55, column: 9, scope: !55)
!73 = !DILocation(line: 55, scope: !55)
!74 = !DILocation(line: 57, column: 9, scope: !55)
!75 = !DILocation(line: 56, column: 23, scope: !55)
!76 = !DILocation(line: 60, column: 9, scope: !55)
!77 = !DILocation(line: 60, scope: !55)
!78 = !DILocation(line: 61, column: 9, scope: !55)
!79 = !DILocation(line: 63, column: 5, scope: !55)
!80 = distinct !DISubprogram(name: "create_bench_config", linkageName: "create_bench_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 112, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "create_bench_suite", linkageName: "create_bench_suite", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 123, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "create_bench_case", linkageName: "create_bench_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 131, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "add_bench_case", linkageName: "add_bench_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = distinct !DISubprogram(name: "record_iteration", linkageName: "record_iteration", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 170, column: 23, scope: !87)
!89 = !DILocation(line: 171, column: 16, scope: !87)
!90 = !DILocation(line: 172, column: 19, scope: !87)
!91 = !DILocation(line: 173, column: 19, scope: !87)
!92 = !DILocation(line: 174, column: 41, scope: !87)
!93 = !DILocation(line: 175, column: 41, scope: !87)
!94 = distinct !DISubprogram(name: "compute_stats", linkageName: "compute_stats", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97, !98, !99, !100}
!96 = !DILocalVariable(name: "mean", scope: !94, file: !1, line: 204, type: !7)
!97 = !DILocalVariable(name: "median_est", scope: !94, file: !1, line: 206, type: !7)
!98 = !DILocalVariable(name: "range", scope: !94, file: !1, line: 207, type: !7)
!99 = !DILocalVariable(name: "std_dev_est", scope: !94, file: !1, line: 208, type: !7)
!100 = !DILocalVariable(name: "p99_est", scope: !94, file: !1, line: 209, type: !7)
!101 = !DILocation(line: 199, column: 9, scope: !94)
!102 = !DILocation(line: 204, column: 5, scope: !94)
!103 = !DILocation(line: 204, scope: !94)
!104 = !DILocation(line: 206, column: 5, scope: !94)
!105 = !DILocation(line: 206, scope: !94)
!106 = !DILocation(line: 207, column: 5, scope: !94)
!107 = !DILocation(line: 207, scope: !94)
!108 = !DILocation(line: 208, column: 5, scope: !94)
!109 = !DILocation(line: 208, scope: !94)
!110 = !DILocation(line: 209, column: 5, scope: !94)
!111 = !DILocation(line: 209, scope: !94)
!112 = !DILocation(line: 210, column: 5, scope: !94)
!113 = distinct !DISubprogram(name: "format_bench_result", linkageName: "format_bench_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116, !117}
!115 = !DILocalVariable(name: "mean_str", scope: !113, file: !1, line: 247, type: !7)
!116 = !DILocalVariable(name: "min_str", scope: !113, file: !1, line: 248, type: !7)
!117 = !DILocalVariable(name: "max_str", scope: !113, file: !1, line: 249, type: !7)
!118 = !DILocation(line: 247, column: 5, scope: !113)
!119 = !DILocation(line: 247, scope: !113)
!120 = !DILocation(line: 248, column: 5, scope: !113)
!121 = !DILocation(line: 248, scope: !113)
!122 = !DILocation(line: 249, column: 5, scope: !113)
!123 = !DILocation(line: 249, scope: !113)
!124 = !DILocation(line: 250, column: 5, scope: !113)
!125 = distinct !DISubprogram(name: "format_suite_text", linkageName: "format_suite_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128, !129, !130, !131}
!127 = !DILocalVariable(name: "out", scope: !125, file: !1, line: 262, type: !7)
!128 = !DILocalVariable(name: "i", scope: !125, file: !1, line: 263, type: !7)
!129 = !DILocalVariable(name: "c", scope: !125, file: !1, line: 265, type: !7)
!130 = !DILocalVariable(name: "st", scope: !125, file: !1, line: 266, type: !7)
!131 = !DILocalVariable(name: "line", scope: !125, file: !1, line: 267, type: !7)
!132 = !DILocation(line: 262, column: 5, scope: !125)
!133 = !DILocation(line: 262, scope: !125)
!134 = !DILocation(line: 263, column: 5, scope: !125)
!135 = !DILocation(line: 263, scope: !125)
!136 = !DILocation(line: 264, column: 5, scope: !125)
!137 = !DILocation(line: 265, column: 9, scope: !125)
!138 = !DILocation(line: 265, scope: !125)
!139 = !DILocation(line: 266, column: 9, scope: !125)
!140 = !DILocation(line: 266, scope: !125)
!141 = !DILocation(line: 267, column: 9, scope: !125)
!142 = !DILocation(line: 267, scope: !125)
!143 = !DILocation(line: 268, column: 13, scope: !125)
!144 = !DILocation(line: 269, column: 11, scope: !125)
!145 = !DILocation(line: 271, column: 9, scope: !125)
!146 = !DILocation(line: 272, column: 5, scope: !125)
!147 = distinct !DISubprogram(name: "format_suite_json", linkageName: "format_suite_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152, !153, !154, !155, !156, !157}
!149 = !DILocalVariable(name: "lb", scope: !147, file: !1, line: 286, type: !7)
!150 = !DILocalVariable(name: "rb", scope: !147, file: !1, line: 287, type: !7)
!151 = !DILocalVariable(name: "q", scope: !147, file: !1, line: 288, type: !7)
!152 = !DILocalVariable(name: "out", scope: !147, file: !1, line: 291, type: !7)
!153 = !DILocalVariable(name: "i", scope: !147, file: !1, line: 292, type: !7)
!154 = !DILocalVariable(name: "c", scope: !147, file: !1, line: 294, type: !7)
!155 = !DILocalVariable(name: "st", scope: !147, file: !1, line: 295, type: !7)
!156 = !DILocalVariable(name: "esc_name", scope: !147, file: !1, line: 296, type: !7)
!157 = !DILocalVariable(name: "esc_group", scope: !147, file: !1, line: 297, type: !7)
!158 = !DILocation(line: 286, column: 5, scope: !147)
!159 = !DILocation(line: 286, scope: !147)
!160 = !DILocation(line: 287, column: 5, scope: !147)
!161 = !DILocation(line: 287, scope: !147)
!162 = !DILocation(line: 288, column: 5, scope: !147)
!163 = !DILocation(line: 288, scope: !147)
!164 = !DILocation(line: 291, column: 5, scope: !147)
!165 = !DILocation(line: 291, scope: !147)
!166 = !DILocation(line: 292, column: 5, scope: !147)
!167 = !DILocation(line: 292, scope: !147)
!168 = !DILocation(line: 293, column: 5, scope: !147)
!169 = !DILocation(line: 294, column: 9, scope: !147)
!170 = !DILocation(line: 294, scope: !147)
!171 = !DILocation(line: 295, column: 9, scope: !147)
!172 = !DILocation(line: 295, scope: !147)
!173 = !DILocation(line: 296, column: 9, scope: !147)
!174 = !DILocation(line: 296, scope: !147)
!175 = !DILocation(line: 297, column: 9, scope: !147)
!176 = !DILocation(line: 297, scope: !147)
!177 = !DILocation(line: 302, column: 9, scope: !147)
!178 = !DILocation(line: 303, column: 5, scope: !147)
!179 = !DILocation(line: 298, column: 24, scope: !147)
!180 = !DILocation(line: 299, column: 13, scope: !147)
!181 = !DILocation(line: 300, column: 11, scope: !147)
!182 = distinct !DISubprogram(name: "format_suite_csv", linkageName: "format_suite_csv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !183)
!183 = !{!184, !185, !186, !187}
!184 = !DILocalVariable(name: "out", scope: !182, file: !1, line: 318, type: !7)
!185 = !DILocalVariable(name: "i", scope: !182, file: !1, line: 319, type: !7)
!186 = !DILocalVariable(name: "c", scope: !182, file: !1, line: 321, type: !7)
!187 = !DILocalVariable(name: "st", scope: !182, file: !1, line: 322, type: !7)
!188 = !DILocation(line: 318, column: 5, scope: !182)
!189 = !DILocation(line: 318, scope: !182)
!190 = !DILocation(line: 319, column: 5, scope: !182)
!191 = !DILocation(line: 319, scope: !182)
!192 = !DILocation(line: 320, column: 5, scope: !182)
!193 = !DILocation(line: 321, column: 9, scope: !182)
!194 = !DILocation(line: 321, scope: !182)
!195 = !DILocation(line: 322, column: 9, scope: !182)
!196 = !DILocation(line: 322, scope: !182)
!197 = !DILocation(line: 323, column: 13, scope: !182)
!198 = !DILocation(line: 324, column: 11, scope: !182)
!199 = !DILocation(line: 326, column: 5, scope: !182)
!200 = distinct !DISubprogram(name: "compare_results", linkageName: "compare_results", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202, !203, !204, !205}
!202 = !DILocalVariable(name: "old_st", scope: !200, file: !1, line: 338, type: !7)
!203 = !DILocalVariable(name: "new_st", scope: !200, file: !1, line: 339, type: !7)
!204 = !DILocalVariable(name: "delta", scope: !200, file: !1, line: 340, type: !7)
!205 = !DILocalVariable(name: "regr", scope: !200, file: !1, line: 341, type: !7)
!206 = !DILocation(line: 338, column: 5, scope: !200)
!207 = !DILocation(line: 338, scope: !200)
!208 = !DILocation(line: 339, column: 5, scope: !200)
!209 = !DILocation(line: 339, scope: !200)
!210 = !DILocation(line: 340, column: 5, scope: !200)
!211 = !DILocation(line: 340, scope: !200)
!212 = !DILocation(line: 341, column: 5, scope: !200)
!213 = !DILocation(line: 341, scope: !200)
!214 = !DILocation(line: 343, column: 15, scope: !200)
!215 = !DILocation(line: 345, column: 25, scope: !200)
!216 = !DILocation(line: 346, column: 5, scope: !200)
!217 = distinct !DISubprogram(name: "is_regression", linkageName: "is_regression", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = !DILocation(line: 356, column: 30, scope: !217)
!219 = !DILocation(line: 357, column: 41, scope: !217)
!220 = !DILocation(line: 358, column: 5, scope: !217)
!221 = distinct !DISubprogram(name: "format_comparison", linkageName: "format_comparison", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223, !224}
!223 = !DILocalVariable(name: "old_str", scope: !221, file: !1, line: 362, type: !7)
!224 = !DILocalVariable(name: "new_str", scope: !221, file: !1, line: 363, type: !7)
!225 = !DILocation(line: 362, column: 5, scope: !221)
!226 = !DILocation(line: 362, scope: !221)
!227 = !DILocation(line: 363, column: 5, scope: !221)
!228 = !DILocation(line: 363, scope: !221)
!229 = !DILocation(line: 365, column: 9, scope: !221)
!230 = !DILocation(line: 367, column: 5, scope: !221)
!231 = distinct !DISubprogram(name: "validate_bench_config", linkageName: "validate_bench_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!232 = !DILocation(line: 421, column: 33, scope: !231)
!233 = !DILocation(line: 422, column: 39, scope: !231)
!234 = !DILocation(line: 423, column: 34, scope: !231)
!235 = !DILocation(line: 424, column: 35, scope: !231)
!236 = !DILocation(line: 425, column: 35, scope: !231)
!237 = !DILocation(line: 426, column: 5, scope: !231)
!238 = distinct !DISubprogram(name: "filter_cases_by_group", linkageName: "filter_cases_by_group", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !239)
!239 = !{!240, !241, !242}
!240 = !DILocalVariable(name: "result", scope: !238, file: !1, line: 458, type: !7)
!241 = !DILocalVariable(name: "i", scope: !238, file: !1, line: 459, type: !7)
!242 = !DILocalVariable(name: "c", scope: !238, file: !1, line: 461, type: !7)
!243 = !DILocation(line: 458, column: 5, scope: !238)
!244 = !DILocation(line: 458, scope: !238)
!245 = !DILocation(line: 459, column: 5, scope: !238)
!246 = !DILocation(line: 459, scope: !238)
!247 = !DILocation(line: 460, column: 5, scope: !238)
!248 = !DILocation(line: 461, column: 9, scope: !238)
!249 = !DILocation(line: 461, scope: !238)
!250 = !DILocation(line: 465, column: 5, scope: !238)
!251 = !DILocation(line: 463, column: 11, scope: !238)
