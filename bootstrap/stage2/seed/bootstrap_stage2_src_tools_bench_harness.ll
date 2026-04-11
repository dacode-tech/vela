; ModuleID = 'bootstrap/stage2/src/tools/bench/harness.vl'
source_filename = "bootstrap/stage2/src/tools/bench/harness.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.4 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.5 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c".0\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".00\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".0s\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"us\00" }>
@.vstr.17 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ns\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.20 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" iters  mean=\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  min=\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  max=\00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"  alloc=\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"B\00" }>
@.vstr.25 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"Benchmark Suite: \00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"\0A---\0A\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"---\0A\00" }>
@.vstr.29 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"suite.cases.len()}\00" }>
@.vstr.30 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c" benchmarks completed\0A\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"suite\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"benchmarks\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"group\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.46 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"mean_ns\00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"min_ns\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"max_ns\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"samples\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.58 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"alloc_bytes\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.60 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"c.alloc_bytes}\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.62 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"name,group,mean_ns,min_ns,max_ns,samples,alloc_bytes\0A\00" }>
@.vstr.63 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"c.name}\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.65 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"c.group}\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.71 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"c.alloc_bytes}\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.73 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.74 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.75 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  (+\00" }>
@.vstr.76 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"%) REGRESSION\00" }>
@.vstr.77 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.78 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.79 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"  (\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"%)\00" }>
@.vstr.81 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"iterations must be positive\00" }>
@.vstr.82 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"warmup_iterations must be non-negative\00" }>
@.vstr.83 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"min_time_ns must be positive\00" }>
@.vstr.84 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"output_format must be 0, 1, or 2\00" }>
@.vstr.85 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"output_format must be 0, 1, or 2\00" }>
@.vstr.86 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

define internal i1 @contains_substr(ptr %0, ptr %1) !dbg !2 {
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
  ret i1 true, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %haystack2 = load ptr, ptr %haystack, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %haystack2 to i64, !dbg !9
  %call4 = call i64 @len(i64 %v.i643), !dbg !9
  %needle5 = load ptr, ptr %needle, align 8, !dbg !9
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !9
  %call7 = call i64 @len(i64 %v.i646), !dbg !9
  %lt = icmp slt i64 %call4, %call7, !dbg !9
  %lt.i64 = zext i1 %lt to i64, !dbg !9
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !9
  br i1 %cond8, label %then9, label %else10, !dbg !9

then9:                                            ; preds = %merge
  ret i1 false, !dbg !10

else10:                                           ; preds = %merge
  br label %merge11, !dbg !10

merge11:                                          ; preds = %else10
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !11
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !11
  %call14 = call i64 @len(i64 %v.i6413), !dbg !11
  %needle15 = load ptr, ptr %needle, align 8, !dbg !11
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !11
  %call17 = call i64 @len(i64 %v.i6416), !dbg !11
  %sub = sub i64 %call14, %call17, !dbg !11
  %add = add i64 %sub, 1, !dbg !11
  %limit = alloca i64, align 8, !dbg !11
  store i64 %add, ptr %limit, align 8, !dbg !11
    #dbg_declare(ptr %limit, !6, !DIExpression(), !12)
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13
    #dbg_declare(ptr %i, !8, !DIExpression(), !14)
  br label %while.cond, !dbg !15

while.cond:                                       ; preds = %merge36, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !15
  %lt19 = icmp slt i64 %i18, %add, !dbg !15
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !15
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !15
  br i1 %cond21, label %while.body, label %while.end, !dbg !15

while.body:                                       ; preds = %while.cond
  %haystack22 = load ptr, ptr %haystack, align 8, !dbg !15
  %v.i6423 = ptrtoint ptr %haystack22 to i64, !dbg !15
  %i24 = load i64, ptr %i, align 8, !dbg !15
  %i25 = load i64, ptr %i, align 8, !dbg !15
  %needle26 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6427 = ptrtoint ptr %needle26 to i64, !dbg !15
  %call28 = call i64 @len(i64 %v.i6427), !dbg !15
  %add29 = add i64 %i25, %call28, !dbg !15
  %call30 = call ptr @slice(i64 %v.i6423, i64 %i24, i64 %add29), !dbg !15
  %r.i64 = ptrtoint ptr %call30 to i64, !dbg !15
  %needle31 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6432 = ptrtoint ptr %needle31 to i64, !dbg !15
  %streq = call i64 @str_eq(i64 %r.i64, i64 %v.i6432), !dbg !15
  %cond33 = trunc i64 %streq to i1, !dbg !15
  br i1 %cond33, label %then34, label %else35, !dbg !15

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !16

then34:                                           ; preds = %while.body
  ret i1 true, !dbg !17

else35:                                           ; preds = %while.body
  br label %merge36, !dbg !17

merge36:                                          ; preds = %else35
  %i37 = load i64, ptr %i, align 8, !dbg !18
  %add38 = add i64 %i37, 1, !dbg !18
  store i64 %add38, ptr %i, align 8, !dbg !18
  br label %while.cond, !dbg !18
}

declare i64 @len(ptr)

declare ptr @slice(ptr, i64, i64)

declare i64 @str_eq(ptr, ptr)

define internal i64 @i64_sqrt(i64 %0) !dbg !19 {
entry:
  %val = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %val, align 8, !dbg !16
  %val1 = load i64, ptr %val, align 8, !dbg !16
  %le = icmp sle i64 %val1, 0, !dbg !16
  %le.i64 = zext i1 %le to i64, !dbg !16
  %cond = trunc i64 %le.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i64 0, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %guess = alloca i64, align 8, !dbg !24
  %val2 = load i64, ptr %val, align 8, !dbg !24
  %div = sdiv i64 %val2, 2, !dbg !24
  store i64 %div, ptr %guess, align 8, !dbg !24
    #dbg_declare(ptr %guess, !21, !DIExpression(), !25)
  %guess3 = load i64, ptr %guess, align 8, !dbg !24
  %eq = icmp eq i64 %guess3, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond4, label %then5, label %else6, !dbg !24

then5:                                            ; preds = %merge
  ret i64 1, !dbg !26

else6:                                            ; preds = %merge
  br label %merge7, !dbg !26

merge7:                                           ; preds = %else6
  %prev = alloca i64, align 8, !dbg !27
  store i64 0, ptr %prev, align 8, !dbg !27
    #dbg_declare(ptr %prev, !22, !DIExpression(), !28)
  br label %while.cond, !dbg !29

while.cond:                                       ; preds = %while.body, %merge7
  %guess8 = load i64, ptr %guess, align 8, !dbg !29
  %prev9 = load i64, ptr %prev, align 8, !dbg !29
  %ne = icmp ne i64 %guess8, %prev9, !dbg !29
  %ne.i64 = zext i1 %ne to i64, !dbg !29
  %cond10 = trunc i64 %ne.i64 to i1, !dbg !29
  br i1 %cond10, label %while.body, label %while.end, !dbg !29

while.body:                                       ; preds = %while.cond
  %guess11 = load i64, ptr %guess, align 8, !dbg !30
  store i64 %guess11, ptr %prev, align 8, !dbg !30
  %guess12 = load i64, ptr %guess, align 8, !dbg !31
  %val13 = load i64, ptr %val, align 8, !dbg !31
  %guess14 = load i64, ptr %guess, align 8, !dbg !31
  %div15 = sdiv i64 %val13, %guess14, !dbg !31
  %add = add i64 %guess12, %div15, !dbg !31
  %div16 = sdiv i64 %add, 2, !dbg !31
  store i64 %div16, ptr %guess, align 8, !dbg !31
  br label %while.cond, !dbg !31

while.end:                                        ; preds = %while.cond
  %guess17 = load i64, ptr %guess, align 8, !dbg !32
  ret i64 %guess17, !dbg !32
}

define internal ptr @escape_json_str(ptr %0) !dbg !33 {
entry:
  %s = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %s, align 8, !dbg !32
  %out = alloca ptr, align 8, !dbg !38
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !38
    #dbg_declare(ptr %out, !35, !DIExpression(), !39)
  %i = alloca i64, align 8, !dbg !40
  store i64 0, ptr %i, align 8, !dbg !40
    #dbg_declare(ptr %i, !36, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !42
  %s2 = load ptr, ptr %s, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !42
  %call = call i64 @len(i64 %v.i64), !dbg !42
  %lt = icmp slt i64 %i1, %call, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !43
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !43
  %i5 = load i64, ptr %i, align 8, !dbg !43
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !43
  %b = alloca i64, align 8, !dbg !43
  store i64 %chr, ptr %b, align 8, !dbg !43
    #dbg_declare(ptr %b, !37, !DIExpression(), !44)
  %eq = icmp eq i64 %chr, 92, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond6, label %then, label %else, !dbg !43

while.end:                                        ; preds = %while.cond
  %out34 = load ptr, ptr %out, align 8, !dbg !45
  %v.i6435 = ptrtoint ptr %out34 to i64, !dbg !45
  %ret.ptr = inttoptr i64 %v.i6435 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !46
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !46
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !46
  store i64 %concat.i64, ptr %out, align 8, !dbg !46
  br label %merge, !dbg !46

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 10, !dbg !46
  %eq.i649 = zext i1 %eq8 to i64, !dbg !46
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !46
  br i1 %cond10, label %then11, label %else12, !dbg !46

merge:                                            ; preds = %merge13, %then
  %ifval32 = phi i64 [ %concat.i64, %then ], [ %ifval31, %merge13 ], !dbg !47
  %i33 = load i64, ptr %i, align 8, !dbg !48
  %add = add i64 %i33, 1, !dbg !48
  store i64 %add, ptr %i, align 8, !dbg !48
  br label %while.cond, !dbg !48

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !49
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !49
  store i64 %concat.i6416, ptr %out, align 8, !dbg !49
  br label %merge13, !dbg !49

else12:                                           ; preds = %else
  %eq17 = icmp eq i64 %chr, 34, !dbg !49
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !49
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !49
  br i1 %cond19, label %then20, label %else21, !dbg !49

merge13:                                          ; preds = %merge22, %then11
  %ifval31 = phi i64 [ %concat.i6416, %then11 ], [ %ifval, %merge22 ], !dbg !47
  br label %merge, !dbg !47

then20:                                           ; preds = %else12
  %out23 = load ptr, ptr %out, align 8, !dbg !50
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !50
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !50
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !50
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !50
  store i64 %concat.i6427, ptr %out, align 8, !dbg !50
  br label %merge22, !dbg !50

else21:                                           ; preds = %else12
  %out28 = load ptr, ptr %out, align 8, !dbg !47
  %concat29 = call ptr @__vela_string_concat(ptr %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !47
  store i64 %concat.i6430, ptr %out, align 8, !dbg !47
  br label %merge22, !dbg !47

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %concat.i6427, %then20 ], [ %concat.i6430, %else21 ], !dbg !47
  br label %merge13, !dbg !47
}

declare i64 @byte_at(ptr, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @format_ns(i64 %0) !dbg !51 {
entry:
  %ns = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %ns, align 8, !dbg !45
  %ns1 = load i64, ptr %ns, align 8, !dbg !45
  %ge = icmp sge i64 %ns1, 1000000000, !dbg !45
  %ge.i64 = zext i1 %ge to i64, !dbg !45
  %cond = trunc i64 %ge.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  %ns2 = load i64, ptr %ns, align 8, !dbg !58
  %div = sdiv i64 %ns2, 1000000000, !dbg !58
  %secs = alloca i64, align 8, !dbg !58
  store i64 %div, ptr %secs, align 8, !dbg !58
    #dbg_declare(ptr %secs, !53, !DIExpression(), !59)
  %ns3 = load i64, ptr %ns, align 8, !dbg !60
  %mul = mul i64 %div, 1000000000, !dbg !60
  %sub = sub i64 %ns3, %mul, !dbg !60
  %div4 = sdiv i64 %sub, 1000000, !dbg !60
  %frac = alloca i64, align 8, !dbg !60
  store i64 %div4, ptr %frac, align 8, !dbg !60
    #dbg_declare(ptr %frac, !54, !DIExpression(), !61)
  %ge5 = icmp sge i64 %div4, 100, !dbg !60
  %ge.i646 = zext i1 %ge5 to i64, !dbg !60
  %cond7 = trunc i64 %ge.i646 to i1, !dbg !60
  br i1 %cond7, label %then8, label %else9, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %ns54 = load i64, ptr %ns, align 8, !dbg !62
  %ge55 = icmp sge i64 %ns54, 1000000, !dbg !62
  %ge.i6456 = zext i1 %ge55 to i64, !dbg !62
  %cond57 = trunc i64 %ge.i6456 to i1, !dbg !62
  br i1 %cond57, label %then58, label %else59, !dbg !62

then8:                                            ; preds = %then
  %istr = call ptr @__vela_i64_to_string(i64 %div), !dbg !63
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !63
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !63
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !63
  %istr11 = call ptr @__vela_i64_to_string(i64 %div4), !dbg !63
  %istr.i6412 = ptrtoint ptr %istr11 to i64, !dbg !63
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i6412), !dbg !63
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !63
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !63
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !63
  %ret.ptr = inttoptr i64 %concat.i6416 to ptr, !dbg !63
  ret ptr %ret.ptr, !dbg !63

else9:                                            ; preds = %then
  br label %merge10, !dbg !63

merge10:                                          ; preds = %else9
  %ge17 = icmp sge i64 %div4, 10, !dbg !63
  %ge.i6418 = zext i1 %ge17 to i64, !dbg !63
  %cond19 = trunc i64 %ge.i6418 to i1, !dbg !63
  br i1 %cond19, label %then20, label %else21, !dbg !63

then20:                                           ; preds = %merge10
  %istr23 = call ptr @__vela_i64_to_string(i64 %div), !dbg !64
  %istr.i6424 = ptrtoint ptr %istr23 to i64, !dbg !64
  %concat25 = call ptr @__vela_string_concat(i64 %istr.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !64
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !64
  %istr27 = call ptr @__vela_i64_to_string(i64 %div4), !dbg !64
  %istr.i6428 = ptrtoint ptr %istr27 to i64, !dbg !64
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 %istr.i6428), !dbg !64
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !64
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !64
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !64
  %ret.ptr33 = inttoptr i64 %concat.i6432 to ptr, !dbg !64
  ret ptr %ret.ptr33, !dbg !64

else21:                                           ; preds = %merge10
  br label %merge22, !dbg !64

merge22:                                          ; preds = %else21
  %gt = icmp sgt i64 %div4, 0, !dbg !64
  %gt.i64 = zext i1 %gt to i64, !dbg !64
  %cond34 = trunc i64 %gt.i64 to i1, !dbg !64
  br i1 %cond34, label %then35, label %else36, !dbg !64

then35:                                           ; preds = %merge22
  %istr38 = call ptr @__vela_i64_to_string(i64 %div), !dbg !65
  %istr.i6439 = ptrtoint ptr %istr38 to i64, !dbg !65
  %concat40 = call ptr @__vela_string_concat(i64 %istr.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !65
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !65
  %istr42 = call ptr @__vela_i64_to_string(i64 %div4), !dbg !65
  %istr.i6443 = ptrtoint ptr %istr42 to i64, !dbg !65
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 %istr.i6443), !dbg !65
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !65
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !65
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !65
  %ret.ptr48 = inttoptr i64 %concat.i6447 to ptr, !dbg !65
  ret ptr %ret.ptr48, !dbg !65

else36:                                           ; preds = %merge22
  br label %merge37, !dbg !65

merge37:                                          ; preds = %else36
  %istr49 = call ptr @__vela_i64_to_string(i64 %div), !dbg !62
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !62
  %concat51 = call ptr @__vela_string_concat(i64 %istr.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !62
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !62
  %ret.ptr53 = inttoptr i64 %concat.i6452 to ptr, !dbg !62
  ret ptr %ret.ptr53, !dbg !62

then58:                                           ; preds = %merge
  %ns61 = load i64, ptr %ns, align 8, !dbg !66
  %div62 = sdiv i64 %ns61, 1000000, !dbg !66
  %ms = alloca i64, align 8, !dbg !66
  store i64 %div62, ptr %ms, align 8, !dbg !66
    #dbg_declare(ptr %ms, !55, !DIExpression(), !67)
  %ns63 = load i64, ptr %ns, align 8, !dbg !68
  %mul64 = mul i64 %div62, 1000000, !dbg !68
  %sub65 = sub i64 %ns63, %mul64, !dbg !68
  %div66 = sdiv i64 %sub65, 1000, !dbg !68
  %frac67 = alloca i64, align 8, !dbg !68
  store i64 %div66, ptr %frac67, align 8, !dbg !68
    #dbg_declare(ptr %frac67, !56, !DIExpression(), !69)
  %gt68 = icmp sgt i64 %div66, 0, !dbg !68
  %gt.i6469 = zext i1 %gt68 to i64, !dbg !68
  %cond70 = trunc i64 %gt.i6469 to i1, !dbg !68
  br i1 %cond70, label %then71, label %else72, !dbg !68

else59:                                           ; preds = %merge
  br label %merge60, !dbg !70

merge60:                                          ; preds = %else59
  %ns90 = load i64, ptr %ns, align 8, !dbg !70
  %ge91 = icmp sge i64 %ns90, 1000, !dbg !70
  %ge.i6492 = zext i1 %ge91 to i64, !dbg !70
  %cond93 = trunc i64 %ge.i6492 to i1, !dbg !70
  br i1 %cond93, label %then94, label %else95, !dbg !70

then71:                                           ; preds = %then58
  %istr74 = call ptr @__vela_i64_to_string(i64 %div62), !dbg !71
  %istr.i6475 = ptrtoint ptr %istr74 to i64, !dbg !71
  %concat76 = call ptr @__vela_string_concat(i64 %istr.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !71
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !71
  %istr78 = call ptr @__vela_i64_to_string(i64 %div66), !dbg !71
  %istr.i6479 = ptrtoint ptr %istr78 to i64, !dbg !71
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 %istr.i6479), !dbg !71
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !71
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !71
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !71
  %ret.ptr84 = inttoptr i64 %concat.i6483 to ptr, !dbg !71
  ret ptr %ret.ptr84, !dbg !71

else72:                                           ; preds = %then58
  br label %merge73, !dbg !71

merge73:                                          ; preds = %else72
  %istr85 = call ptr @__vela_i64_to_string(i64 %div62), !dbg !70
  %istr.i6486 = ptrtoint ptr %istr85 to i64, !dbg !70
  %concat87 = call ptr @__vela_string_concat(i64 %istr.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !70
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !70
  %ret.ptr89 = inttoptr i64 %concat.i6488 to ptr, !dbg !70
  ret ptr %ret.ptr89, !dbg !70

then94:                                           ; preds = %merge60
  %ns97 = load i64, ptr %ns, align 8, !dbg !72
  %div98 = sdiv i64 %ns97, 1000, !dbg !72
  %us = alloca i64, align 8, !dbg !72
  store i64 %div98, ptr %us, align 8, !dbg !72
    #dbg_declare(ptr %us, !57, !DIExpression(), !73)
  %istr99 = call ptr @__vela_i64_to_string(i64 %div98), !dbg !74
  %istr.i64100 = ptrtoint ptr %istr99 to i64, !dbg !74
  %concat101 = call ptr @__vela_string_concat(i64 %istr.i64100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !74
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !74
  %ret.ptr103 = inttoptr i64 %concat.i64102 to ptr, !dbg !74
  ret ptr %ret.ptr103, !dbg !74

else95:                                           ; preds = %merge60
  br label %merge96, !dbg !74

merge96:                                          ; preds = %else95
  %ns104 = load i64, ptr %ns, align 8, !dbg !75
  %istr105 = call ptr @__vela_i64_to_string(i64 %ns104), !dbg !75
  %istr.i64106 = ptrtoint ptr %istr105 to i64, !dbg !75
  %concat107 = call ptr @__vela_string_concat(i64 %istr.i64106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !75
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !75
  %ret.ptr109 = inttoptr i64 %concat.i64108 to ptr, !dbg !75
  ret ptr %ret.ptr109, !dbg !75
}

declare ptr @__vela_i64_to_string(i64)

define i64 @BenchConfig.__field_get_iterations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %iterations = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %iterations, !dbg !75
}

define i64 @BenchConfig.__field_set_iterations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchConfig.__field_get_warmup_iterations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %warmup_iterations = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %warmup_iterations, !dbg !75
}

define i64 @BenchConfig.__field_set_warmup_iterations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchConfig.__field_get_min_time_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %min_time_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %min_time_ns, !dbg !75
}

define i64 @BenchConfig.__field_set_min_time_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchConfig.__field_get_output_format(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %output_format = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %output_format, !dbg !75
}

define i64 @BenchConfig.__field_set_output_format(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchConfig.__field_get_baseline_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  %baseline_file = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %baseline_file, !dbg !75
}

define i64 @BenchConfig.__field_set_baseline_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchConfig.__field_get_compare_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  %compare_enabled = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %compare_enabled, !dbg !75
}

define i64 @BenchConfig.__field_set_compare_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %name = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %name, !dbg !75
}

define i64 @BenchCase.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_group(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %group = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %group, !dbg !75
}

define i64 @BenchCase.__field_set_group(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_tags(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %tags = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %tags, !dbg !75
}

define i64 @BenchCase.__field_set_tags(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_iterations_done(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %iterations_done = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %iterations_done, !dbg !75
}

define i64 @BenchCase.__field_set_iterations_done(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_total_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  %total_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %total_ns, !dbg !75
}

define i64 @BenchCase.__field_set_total_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_min_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  %min_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %min_ns, !dbg !75
}

define i64 @BenchCase.__field_set_min_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_max_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !75
  %max_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %max_ns, !dbg !75
}

define i64 @BenchCase.__field_set_max_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_alloc_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !75
  %alloc_bytes = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %alloc_bytes, !dbg !75
}

define i64 @BenchCase.__field_set_alloc_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchCase.__field_get_alloc_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !75
  %alloc_count = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %alloc_count, !dbg !75
}

define i64 @BenchCase.__field_set_alloc_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchSuite.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %name = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %name, !dbg !75
}

define i64 @BenchSuite.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchSuite.__field_get_cases(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %cases = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %cases, !dbg !75
}

define i64 @BenchSuite.__field_set_cases(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchSuite.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %config = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %config, !dbg !75
}

define i64 @BenchSuite.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchComparison.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %name = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %name, !dbg !75
}

define i64 @BenchComparison.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchComparison.__field_get_old_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %old_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %old_ns, !dbg !75
}

define i64 @BenchComparison.__field_set_old_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchComparison.__field_get_new_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %new_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %new_ns, !dbg !75
}

define i64 @BenchComparison.__field_set_new_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchComparison.__field_get_delta_pct(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %delta_pct = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %delta_pct, !dbg !75
}

define i64 @BenchComparison.__field_set_delta_pct(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchComparison.__field_get_regression(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  %regression = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %regression, !dbg !75
}

define i64 @BenchComparison.__field_set_regression(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchStats.__field_get_mean_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %mean_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %mean_ns, !dbg !75
}

define i64 @BenchStats.__field_set_mean_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchStats.__field_get_median_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %median_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %median_ns, !dbg !75
}

define i64 @BenchStats.__field_set_median_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchStats.__field_get_std_dev_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %std_dev_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %std_dev_ns, !dbg !75
}

define i64 @BenchStats.__field_set_std_dev_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchStats.__field_get_p99_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %p99_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %p99_ns, !dbg !75
}

define i64 @BenchStats.__field_set_p99_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchStats.__field_get_min_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  %min_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %min_ns, !dbg !75
}

define i64 @BenchStats.__field_set_min_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchStats.__field_get_max_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  %max_ns = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %max_ns, !dbg !75
}

define i64 @BenchStats.__field_set_max_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @BenchStats.__field_get_samples(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !75
  %samples = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %samples, !dbg !75
}

define i64 @BenchStats.__field_set_samples(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define ptr @create_bench_config() !dbg !76 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 1000, ptr %field, align 8, !dbg !77
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 100, ptr %field1, align 8, !dbg !77
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 1000000000, ptr %field2, align 8, !dbg !77
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !77
  store i64 0, ptr %field3, align 8, !dbg !77
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !77
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !77
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !77
  store i64 0, ptr %field5, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !77
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !77
  ret ptr %ret.ptr, !dbg !77
}

declare noalias ptr @malloc(i32)

define ptr @create_bench_suite(ptr %0) !dbg !78 {
entry:
  %name = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %name, align 8, !dbg !77
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %name1 = load ptr, ptr %name, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !79
  store i64 %v.i64, ptr %field, align 8, !dbg !79
  %call = call i64 @List.new(), !dbg !79
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !79
  store i64 %call, ptr %field2, align 8, !dbg !79
  %call3 = call ptr @create_bench_config(), !dbg !79
  %r.i64 = ptrtoint ptr %call3 to i64, !dbg !79
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !79
  store i64 %r.i64, ptr %field4, align 8, !dbg !79
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !79
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !79
  ret ptr %ret.ptr, !dbg !79
}

declare i64 @List.new()

define ptr @create_bench_case(ptr %0, ptr %1) !dbg !80 {
entry:
  %name = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %name, align 8, !dbg !79
  %group = alloca ptr, align 8, !dbg !79
  store ptr %1, ptr %group, align 8, !dbg !79
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %name1 = load ptr, ptr %name, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 %v.i64, ptr %field, align 8, !dbg !81
  %group2 = load ptr, ptr %group, align 8, !dbg !81
  %v.i643 = ptrtoint ptr %group2 to i64, !dbg !81
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 %v.i643, ptr %field4, align 8, !dbg !81
  %call = call i64 @List.new(), !dbg !81
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !81
  store i64 %call, ptr %field5, align 8, !dbg !81
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !81
  store i64 0, ptr %field6, align 8, !dbg !81
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !81
  store i64 0, ptr %field7, align 8, !dbg !81
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !81
  store i64 9999999999, ptr %field8, align 8, !dbg !81
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !81
  store i64 0, ptr %field9, align 8, !dbg !81
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !81
  store i64 0, ptr %field10, align 8, !dbg !81
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !81
  store i64 0, ptr %field11, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !81
  ret ptr %ret.ptr, !dbg !81
}

define void @add_bench_case(ptr %0, ptr %1) !dbg !82 {
entry:
  %suite = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %suite, align 8, !dbg !81
  %c = alloca ptr, align 8, !dbg !81
  store ptr %1, ptr %c, align 8, !dbg !81
  %suite1 = load ptr, ptr %suite, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %suite1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !81
  %cases = load i64, ptr %field, align 8, !dbg !81
  %c2 = load ptr, ptr %c, align 8, !dbg !81
  %v.i643 = ptrtoint ptr %c2 to i64, !dbg !81
  %call = call i64 @List.push(i64 %cases, i64 %v.i643), !dbg !81
  ret void, !dbg !81
}

declare i64 @List.push(i64, i64)

define void @record_iteration(ptr %0, i64 %1, i64 %2) !dbg !83 {
entry:
  %c = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %c, align 8, !dbg !81
  %elapsed_ns = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %elapsed_ns, align 8, !dbg !81
  %ab = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %ab, align 8, !dbg !81
  %c1 = load ptr, ptr %c, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !84
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !84
  %iterations_done = load i64, ptr %field, align 8, !dbg !84
  %add = add i64 %iterations_done, 1, !dbg !84
  %c2 = load ptr, ptr %c, align 8, !dbg !84
  %v.i643 = ptrtoint ptr %c2 to i64, !dbg !84
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !84
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !84
  store i64 %add, ptr %field5, align 8, !dbg !84
  %c6 = load ptr, ptr %c, align 8, !dbg !85
  %v.i647 = ptrtoint ptr %c6 to i64, !dbg !85
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !85
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !85
  %total_ns = load i64, ptr %field9, align 8, !dbg !85
  %elapsed_ns10 = load i64, ptr %elapsed_ns, align 8, !dbg !85
  %add11 = add i64 %total_ns, %elapsed_ns10, !dbg !85
  %c12 = load ptr, ptr %c, align 8, !dbg !85
  %v.i6413 = ptrtoint ptr %c12 to i64, !dbg !85
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !85
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !85
  store i64 %add11, ptr %field15, align 8, !dbg !85
  %c16 = load ptr, ptr %c, align 8, !dbg !86
  %v.i6417 = ptrtoint ptr %c16 to i64, !dbg !86
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !86
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 7, !dbg !86
  %alloc_bytes = load i64, ptr %field19, align 8, !dbg !86
  %ab20 = load i64, ptr %ab, align 8, !dbg !86
  %add21 = add i64 %alloc_bytes, %ab20, !dbg !86
  %c22 = load ptr, ptr %c, align 8, !dbg !86
  %v.i6423 = ptrtoint ptr %c22 to i64, !dbg !86
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !86
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 7, !dbg !86
  store i64 %add21, ptr %field25, align 8, !dbg !86
  %c26 = load ptr, ptr %c, align 8, !dbg !87
  %v.i6427 = ptrtoint ptr %c26 to i64, !dbg !87
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !87
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 8, !dbg !87
  %alloc_count = load i64, ptr %field29, align 8, !dbg !87
  %add30 = add i64 %alloc_count, 1, !dbg !87
  %c31 = load ptr, ptr %c, align 8, !dbg !87
  %v.i6432 = ptrtoint ptr %c31 to i64, !dbg !87
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !87
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 8, !dbg !87
  store i64 %add30, ptr %field34, align 8, !dbg !87
  %elapsed_ns35 = load i64, ptr %elapsed_ns, align 8, !dbg !87
  %c36 = load ptr, ptr %c, align 8, !dbg !87
  %v.i6437 = ptrtoint ptr %c36 to i64, !dbg !87
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !87
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !87
  %min_ns = load i64, ptr %field39, align 8, !dbg !87
  %lt = icmp slt i64 %elapsed_ns35, %min_ns, !dbg !87
  %lt.i64 = zext i1 %lt to i64, !dbg !87
  %cond = trunc i64 %lt.i64 to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  %elapsed_ns40 = load i64, ptr %elapsed_ns, align 8, !dbg !88
  %c41 = load ptr, ptr %c, align 8, !dbg !88
  %v.i6442 = ptrtoint ptr %c41 to i64, !dbg !88
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !88
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 5, !dbg !88
  store i64 %elapsed_ns40, ptr %field44, align 8, !dbg !88
  br label %merge, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %elapsed_ns40, %then ], [ 0, %else ], !dbg !88
  %elapsed_ns45 = load i64, ptr %elapsed_ns, align 8, !dbg !88
  %c46 = load ptr, ptr %c, align 8, !dbg !88
  %v.i6447 = ptrtoint ptr %c46 to i64, !dbg !88
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !88
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 6, !dbg !88
  %max_ns = load i64, ptr %field49, align 8, !dbg !88
  %gt = icmp sgt i64 %elapsed_ns45, %max_ns, !dbg !88
  %gt.i64 = zext i1 %gt to i64, !dbg !88
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !88
  br i1 %cond50, label %then51, label %else52, !dbg !88

then51:                                           ; preds = %merge
  %elapsed_ns54 = load i64, ptr %elapsed_ns, align 8, !dbg !89
  %c55 = load ptr, ptr %c, align 8, !dbg !89
  %v.i6456 = ptrtoint ptr %c55 to i64, !dbg !89
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !89
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 6, !dbg !89
  store i64 %elapsed_ns54, ptr %field58, align 8, !dbg !89
  br label %merge53, !dbg !89

else52:                                           ; preds = %merge
  br label %merge53, !dbg !89

merge53:                                          ; preds = %else52, %then51
  %ifval59 = phi i64 [ %elapsed_ns54, %then51 ], [ 0, %else52 ], !dbg !89
  ret void, !dbg !89
}

define ptr @compute_stats(ptr %0) !dbg !90 {
entry:
  %c = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %c, align 8, !dbg !89
  %c1 = load ptr, ptr %c, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !89
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !89
  %iterations_done = load i64, ptr %field, align 8, !dbg !89
  %eq = icmp eq i64 %iterations_done, 0, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !97
  store i64 0, ptr %field2, align 8, !dbg !97
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !97
  store i64 0, ptr %field3, align 8, !dbg !97
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !97
  store i64 0, ptr %field4, align 8, !dbg !97
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !97
  store i64 0, ptr %field5, align 8, !dbg !97
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !97
  store i64 0, ptr %field6, align 8, !dbg !97
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !97
  store i64 0, ptr %field7, align 8, !dbg !97
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !97
  store i64 0, ptr %field8, align 8, !dbg !97
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !97
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !97
  ret ptr %ret.ptr, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %c9 = load ptr, ptr %c, align 8, !dbg !98
  %v.i6410 = ptrtoint ptr %c9 to i64, !dbg !98
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !98
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 4, !dbg !98
  %total_ns = load i64, ptr %field12, align 8, !dbg !98
  %c13 = load ptr, ptr %c, align 8, !dbg !98
  %v.i6414 = ptrtoint ptr %c13 to i64, !dbg !98
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !98
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !98
  %iterations_done17 = load i64, ptr %field16, align 8, !dbg !98
  %div = sdiv i64 %total_ns, %iterations_done17, !dbg !98
  %mean = alloca i64, align 8, !dbg !98
  store i64 %div, ptr %mean, align 8, !dbg !98
    #dbg_declare(ptr %mean, !92, !DIExpression(), !99)
  %c18 = load ptr, ptr %c, align 8, !dbg !100
  %v.i6419 = ptrtoint ptr %c18 to i64, !dbg !100
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !100
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 5, !dbg !100
  %min_ns = load i64, ptr %field21, align 8, !dbg !100
  %c22 = load ptr, ptr %c, align 8, !dbg !100
  %v.i6423 = ptrtoint ptr %c22 to i64, !dbg !100
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !100
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !100
  %max_ns = load i64, ptr %field25, align 8, !dbg !100
  %add = add i64 %min_ns, %max_ns, !dbg !100
  %div26 = sdiv i64 %add, 2, !dbg !100
  %median_est = alloca i64, align 8, !dbg !100
  store i64 %div26, ptr %median_est, align 8, !dbg !100
    #dbg_declare(ptr %median_est, !93, !DIExpression(), !101)
  %c27 = load ptr, ptr %c, align 8, !dbg !102
  %v.i6428 = ptrtoint ptr %c27 to i64, !dbg !102
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !102
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 6, !dbg !102
  %max_ns31 = load i64, ptr %field30, align 8, !dbg !102
  %c32 = load ptr, ptr %c, align 8, !dbg !102
  %v.i6433 = ptrtoint ptr %c32 to i64, !dbg !102
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !102
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 5, !dbg !102
  %min_ns36 = load i64, ptr %field35, align 8, !dbg !102
  %sub = sub i64 %max_ns31, %min_ns36, !dbg !102
  %range = alloca i64, align 8, !dbg !102
  store i64 %sub, ptr %range, align 8, !dbg !102
    #dbg_declare(ptr %range, !94, !DIExpression(), !103)
  %div37 = sdiv i64 %sub, 4, !dbg !104
  %std_dev_est = alloca i64, align 8, !dbg !104
  store i64 %div37, ptr %std_dev_est, align 8, !dbg !104
    #dbg_declare(ptr %std_dev_est, !95, !DIExpression(), !105)
  %c38 = load ptr, ptr %c, align 8, !dbg !106
  %v.i6439 = ptrtoint ptr %c38 to i64, !dbg !106
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !106
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 6, !dbg !106
  %max_ns42 = load i64, ptr %field41, align 8, !dbg !106
  %div43 = sdiv i64 %sub, 100, !dbg !106
  %sub44 = sub i64 %max_ns42, %div43, !dbg !106
  %p99_est = alloca i64, align 8, !dbg !106
  store i64 %sub44, ptr %p99_est, align 8, !dbg !106
    #dbg_declare(ptr %p99_est, !96, !DIExpression(), !107)
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !108
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !108
  store i64 %div, ptr %field46, align 8, !dbg !108
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !108
  store i64 %div26, ptr %field47, align 8, !dbg !108
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !108
  store i64 %div37, ptr %field48, align 8, !dbg !108
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 3, !dbg !108
  store i64 %sub44, ptr %field49, align 8, !dbg !108
  %c50 = load ptr, ptr %c, align 8, !dbg !108
  %v.i6451 = ptrtoint ptr %c50 to i64, !dbg !108
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !108
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 5, !dbg !108
  %min_ns54 = load i64, ptr %field53, align 8, !dbg !108
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 4, !dbg !108
  store i64 %min_ns54, ptr %field55, align 8, !dbg !108
  %c56 = load ptr, ptr %c, align 8, !dbg !108
  %v.i6457 = ptrtoint ptr %c56 to i64, !dbg !108
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !108
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 6, !dbg !108
  %max_ns60 = load i64, ptr %field59, align 8, !dbg !108
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 5, !dbg !108
  store i64 %max_ns60, ptr %field61, align 8, !dbg !108
  %c62 = load ptr, ptr %c, align 8, !dbg !108
  %v.i6463 = ptrtoint ptr %c62 to i64, !dbg !108
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !108
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 3, !dbg !108
  %iterations_done66 = load i64, ptr %field65, align 8, !dbg !108
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 6, !dbg !108
  store i64 %iterations_done66, ptr %field67, align 8, !dbg !108
  %struct.i6468 = ptrtoint ptr %struct45 to i64, !dbg !108
  %ret.ptr69 = inttoptr i64 %struct.i6468 to ptr, !dbg !108
  ret ptr %ret.ptr69, !dbg !108
}

define ptr @format_bench_result(ptr %0, ptr %1) !dbg !109 {
entry:
  %c = alloca ptr, align 8, !dbg !108
  store ptr %0, ptr %c, align 8, !dbg !108
  %stats = alloca ptr, align 8, !dbg !108
  store ptr %1, ptr %stats, align 8, !dbg !108
  %stats1 = load ptr, ptr %stats, align 8, !dbg !114
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !114
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !114
  %mean_ns = load i64, ptr %field, align 8, !dbg !114
  %call = call ptr @format_ns(i64 %mean_ns), !dbg !114
  %r.i64 = ptrtoint ptr %call to i64, !dbg !114
  %mean_str = alloca i64, align 8, !dbg !114
  store i64 %r.i64, ptr %mean_str, align 8, !dbg !114
    #dbg_declare(ptr %mean_str, !111, !DIExpression(), !115)
  %stats2 = load ptr, ptr %stats, align 8, !dbg !116
  %v.i643 = ptrtoint ptr %stats2 to i64, !dbg !116
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !116
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !116
  %min_ns = load i64, ptr %field5, align 8, !dbg !116
  %call6 = call ptr @format_ns(i64 %min_ns), !dbg !116
  %r.i647 = ptrtoint ptr %call6 to i64, !dbg !116
  %min_str = alloca i64, align 8, !dbg !116
  store i64 %r.i647, ptr %min_str, align 8, !dbg !116
    #dbg_declare(ptr %min_str, !112, !DIExpression(), !117)
  %stats8 = load ptr, ptr %stats, align 8, !dbg !118
  %v.i649 = ptrtoint ptr %stats8 to i64, !dbg !118
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !118
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 5, !dbg !118
  %max_ns = load i64, ptr %field11, align 8, !dbg !118
  %call12 = call ptr @format_ns(i64 %max_ns), !dbg !118
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !118
  %max_str = alloca i64, align 8, !dbg !118
  store i64 %r.i6413, ptr %max_str, align 8, !dbg !118
    #dbg_declare(ptr %max_str, !113, !DIExpression(), !119)
  %c14 = load ptr, ptr %c, align 8, !dbg !120
  %field15 = call i64 @BenchCase.__field_get_name(ptr %c14), !dbg !120
  %concat = call ptr @__vela_string_concat(i64 %field15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !120
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !120
  %stats16 = load ptr, ptr %stats, align 8, !dbg !120
  %field17 = call i64 @BenchStats.__field_get_samples(ptr %stats16), !dbg !120
  %istr = call ptr @__vela_i64_to_string(i64 %field17), !dbg !120
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !120
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !120
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !120
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !120
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 %r.i64), !dbg !120
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !120
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !120
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %r.i647), !dbg !120
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !120
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !120
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 %r.i6413), !dbg !120
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !120
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !120
  %c34 = load ptr, ptr %c, align 8, !dbg !120
  %field35 = call i64 @BenchCase.__field_get_alloc_bytes(ptr %c34), !dbg !120
  %istr36 = call ptr @__vela_i64_to_string(i64 %field35), !dbg !120
  %istr.i6437 = ptrtoint ptr %istr36 to i64, !dbg !120
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6437), !dbg !120
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !120
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !120
  %ret.ptr = inttoptr i64 %concat.i6441 to ptr, !dbg !120
  ret ptr %ret.ptr, !dbg !120
}

define ptr @format_suite_text(ptr %0) !dbg !121 {
entry:
  %suite = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %suite, align 8, !dbg !120
  %out = alloca ptr, align 8, !dbg !128
  %suite1 = load ptr, ptr %suite, align 8, !dbg !128
  %field = call i64 @BenchSuite.__field_get_name(ptr %suite1), !dbg !128
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %field), !dbg !128
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !128
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !128
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !128
  store i64 %concat.i643, ptr %out, align 8, !dbg !128
    #dbg_declare(ptr %out, !123, !DIExpression(), !129)
  %i = alloca i64, align 8, !dbg !130
  store i64 0, ptr %i, align 8, !dbg !130
    #dbg_declare(ptr %i, !124, !DIExpression(), !131)
  br label %while.cond, !dbg !132

while.cond:                                       ; preds = %while.body, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !132
  %suite5 = load ptr, ptr %suite, align 8, !dbg !132
  %v.i64 = ptrtoint ptr %suite5 to i64, !dbg !132
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !132
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !132
  %cases = load i64, ptr %field6, align 8, !dbg !132
  %call = call i64 @List.len(i64 %cases), !dbg !132
  %lt = icmp slt i64 %i4, %call, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond, label %while.body, label %while.end, !dbg !132

while.body:                                       ; preds = %while.cond
  %suite7 = load ptr, ptr %suite, align 8, !dbg !133
  %v.i648 = ptrtoint ptr %suite7 to i64, !dbg !133
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !133
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !133
  %cases11 = load i64, ptr %field10, align 8, !dbg !133
  %i12 = load i64, ptr %i, align 8, !dbg !133
  %call13 = call i64 @List.get(i64 %cases11, i64 %i12), !dbg !133
  %c = alloca i64, align 8, !dbg !133
  store i64 %call13, ptr %c, align 8, !dbg !133
    #dbg_declare(ptr %c, !125, !DIExpression(), !134)
  %a.ptr = inttoptr i64 %call13 to ptr, !dbg !135
  %call14 = call ptr @compute_stats(ptr %a.ptr), !dbg !135
  %r.i64 = ptrtoint ptr %call14 to i64, !dbg !135
  %st = alloca i64, align 8, !dbg !135
  store i64 %r.i64, ptr %st, align 8, !dbg !135
    #dbg_declare(ptr %st, !126, !DIExpression(), !136)
  %a.ptr15 = inttoptr i64 %call13 to ptr, !dbg !137
  %a.ptr16 = inttoptr i64 %r.i64 to ptr, !dbg !137
  %call17 = call ptr @format_bench_result(ptr %a.ptr15, ptr %a.ptr16), !dbg !137
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !137
  %line = alloca i64, align 8, !dbg !137
  store i64 %r.i6418, ptr %line, align 8, !dbg !137
    #dbg_declare(ptr %line, !127, !DIExpression(), !138)
  %out19 = load ptr, ptr %out, align 8, !dbg !139
  %concat20 = call ptr @__vela_string_concat(ptr %out19, i64 %r.i6418), !dbg !139
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !139
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !139
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !139
  store i64 %concat.i6423, ptr %out, align 8, !dbg !139
  %i24 = load i64, ptr %i, align 8, !dbg !140
  %add = add i64 %i24, 1, !dbg !140
  store i64 %add, ptr %i, align 8, !dbg !140
  br label %while.cond, !dbg !140

while.end:                                        ; preds = %while.cond
  %out25 = load ptr, ptr %out, align 8, !dbg !141
  %concat26 = call ptr @__vela_string_concat(ptr %out25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !141
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !141
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !141
  store i64 %concat.i6431, ptr %out, align 8, !dbg !141
  %out32 = load ptr, ptr %out, align 8, !dbg !142
  %v.i6433 = ptrtoint ptr %out32 to i64, !dbg !142
  %ret.ptr = inttoptr i64 %v.i6433 to ptr, !dbg !142
  ret ptr %ret.ptr, !dbg !142
}

declare i64 @List.len(i64)

declare i64 @List.get(i64, i64)

define ptr @format_suite_json(ptr %0) !dbg !143 {
entry:
  %suite = alloca ptr, align 8, !dbg !142
  store ptr %0, ptr %suite, align 8, !dbg !142
  %lb = alloca i64, align 8, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !154
    #dbg_declare(ptr %lb, !145, !DIExpression(), !155)
  %rb = alloca i64, align 8, !dbg !156
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !156
    #dbg_declare(ptr %rb, !146, !DIExpression(), !157)
  %q = alloca i64, align 8, !dbg !158
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !158
    #dbg_declare(ptr %q, !147, !DIExpression(), !159)
  %out = alloca ptr, align 8, !dbg !160
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !160
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !160
  %concat1 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !160
  %concat.i642 = ptrtoint ptr %concat1 to i64, !dbg !160
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i642, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !160
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !160
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !160
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !160
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !160
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !160
  %suite9 = load ptr, ptr %suite, align 8, !dbg !160
  %field = call i64 @BenchSuite.__field_get_name(ptr %suite9), !dbg !160
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i648, i64 %field), !dbg !160
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !160
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !160
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !160
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !160
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !160
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !160
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !160
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !160
  store i64 %concat.i6423, ptr %out, align 8, !dbg !160
    #dbg_declare(ptr %out, !148, !DIExpression(), !161)
  %i = alloca i64, align 8, !dbg !162
  store i64 0, ptr %i, align 8, !dbg !162
    #dbg_declare(ptr %i, !149, !DIExpression(), !163)
  br label %while.cond, !dbg !164

while.cond:                                       ; preds = %merge, %entry
  %i24 = load i64, ptr %i, align 8, !dbg !164
  %suite25 = load ptr, ptr %suite, align 8, !dbg !164
  %v.i64 = ptrtoint ptr %suite25 to i64, !dbg !164
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !164
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !164
  %cases = load i64, ptr %field26, align 8, !dbg !164
  %call = call i64 @List.len(i64 %cases), !dbg !164
  %lt = icmp slt i64 %i24, %call, !dbg !164
  %lt.i64 = zext i1 %lt to i64, !dbg !164
  %cond = trunc i64 %lt.i64 to i1, !dbg !164
  br i1 %cond, label %while.body, label %while.end, !dbg !164

while.body:                                       ; preds = %while.cond
  %suite27 = load ptr, ptr %suite, align 8, !dbg !165
  %v.i6428 = ptrtoint ptr %suite27 to i64, !dbg !165
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !165
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !165
  %cases31 = load i64, ptr %field30, align 8, !dbg !165
  %i32 = load i64, ptr %i, align 8, !dbg !165
  %call33 = call i64 @List.get(i64 %cases31, i64 %i32), !dbg !165
  %c = alloca i64, align 8, !dbg !165
  store i64 %call33, ptr %c, align 8, !dbg !165
    #dbg_declare(ptr %c, !150, !DIExpression(), !166)
  %a.ptr = inttoptr i64 %call33 to ptr, !dbg !167
  %call34 = call ptr @compute_stats(ptr %a.ptr), !dbg !167
  %r.i64 = ptrtoint ptr %call34 to i64, !dbg !167
  %st = alloca i64, align 8, !dbg !167
  store i64 %r.i64, ptr %st, align 8, !dbg !167
    #dbg_declare(ptr %st, !151, !DIExpression(), !168)
  %f.ptr = inttoptr i64 %call33 to ptr, !dbg !169
  %fget = call i64 @BenchComparison.__field_get_name(ptr %f.ptr), !dbg !169
  %a.ptr35 = inttoptr i64 %fget to ptr, !dbg !169
  %call36 = call ptr @escape_json_str(ptr %a.ptr35), !dbg !169
  %r.i6437 = ptrtoint ptr %call36 to i64, !dbg !169
  %esc_name = alloca i64, align 8, !dbg !169
  store i64 %r.i6437, ptr %esc_name, align 8, !dbg !169
    #dbg_declare(ptr %esc_name, !152, !DIExpression(), !170)
  %f.ptr38 = inttoptr i64 %call33 to ptr, !dbg !171
  %fget39 = call i64 @BenchCase.__field_get_group(ptr %f.ptr38), !dbg !171
  %a.ptr40 = inttoptr i64 %fget39 to ptr, !dbg !171
  %call41 = call ptr @escape_json_str(ptr %a.ptr40), !dbg !171
  %r.i6442 = ptrtoint ptr %call41 to i64, !dbg !171
  %esc_group = alloca i64, align 8, !dbg !171
  store i64 %r.i6442, ptr %esc_group, align 8, !dbg !171
    #dbg_declare(ptr %esc_group, !153, !DIExpression(), !172)
  %i43 = load i64, ptr %i, align 8, !dbg !171
  %gt = icmp sgt i64 %i43, 0, !dbg !171
  %gt.i64 = zext i1 %gt to i64, !dbg !171
  %cond44 = trunc i64 %gt.i64 to i1, !dbg !171
  br i1 %cond44, label %then, label %else, !dbg !171

while.end:                                        ; preds = %while.cond
  %out154 = load ptr, ptr %out, align 8, !dbg !173
  %concat155 = call ptr @__vela_string_concat(ptr %out154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !173
  %concat.i64156 = ptrtoint ptr %concat155 to i64, !dbg !173
  %concat157 = call ptr @__vela_string_concat(i64 %concat.i64156, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !173
  %concat.i64158 = ptrtoint ptr %concat157 to i64, !dbg !173
  store i64 %concat.i64158, ptr %out, align 8, !dbg !173
  %out159 = load ptr, ptr %out, align 8, !dbg !174
  %v.i64160 = ptrtoint ptr %out159 to i64, !dbg !174
  %ret.ptr = inttoptr i64 %v.i64160 to ptr, !dbg !174
  ret ptr %ret.ptr, !dbg !174

then:                                             ; preds = %while.body
  %out45 = load ptr, ptr %out, align 8, !dbg !175
  %concat46 = call ptr @__vela_string_concat(ptr %out45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !175
  store i64 %concat.i6447, ptr %out, align 8, !dbg !175
  br label %merge, !dbg !175

else:                                             ; preds = %while.body
  br label %merge, !dbg !175

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6447, %then ], [ 0, %else ], !dbg !175
  %out48 = load ptr, ptr %out, align 8, !dbg !176
  %concat49 = call ptr @__vela_string_concat(ptr %out48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !176
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !176
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !176
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !176
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !176
  %concat59 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !176
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6460, i64 %r.i6437), !dbg !176
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !176
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !176
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !176
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !176
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !176
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !176
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !176
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !176
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 %r.i6442), !dbg !176
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !176
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i6478, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !176
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !176
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !176
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !176
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !176
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !176
  %field91 = call i64 @BenchStats.__field_get_mean_ns(i64 %r.i64), !dbg !176
  %istr = call ptr @__vela_i64_to_string(i64 %field91), !dbg !176
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !176
  %concat92 = call ptr @__vela_string_concat(i64 %concat.i6490, i64 %istr.i64), !dbg !176
  %concat.i6493 = ptrtoint ptr %concat92 to i64, !dbg !176
  %concat94 = call ptr @__vela_string_concat(i64 %concat.i6493, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6495 = ptrtoint ptr %concat94 to i64, !dbg !176
  %concat96 = call ptr @__vela_string_concat(i64 %concat.i6495, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !176
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !176
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !176
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !176
  %field104 = call i64 @BenchStats.__field_get_min_ns(i64 %r.i64), !dbg !176
  %istr105 = call ptr @__vela_i64_to_string(i64 %field104), !dbg !176
  %istr.i64106 = ptrtoint ptr %istr105 to i64, !dbg !176
  %concat107 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 %istr.i64106), !dbg !176
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !176
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !176
  %concat111 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !176
  %concat113 = call ptr @__vela_string_concat(i64 %concat.i64112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64114 = ptrtoint ptr %concat113 to i64, !dbg !176
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !176
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !176
  %field119 = call i64 @BenchStats.__field_get_max_ns(i64 %r.i64), !dbg !176
  %istr120 = call ptr @__vela_i64_to_string(i64 %field119), !dbg !176
  %istr.i64121 = ptrtoint ptr %istr120 to i64, !dbg !176
  %concat122 = call ptr @__vela_string_concat(i64 %concat.i64118, i64 %istr.i64121), !dbg !176
  %concat.i64123 = ptrtoint ptr %concat122 to i64, !dbg !176
  %concat124 = call ptr @__vela_string_concat(i64 %concat.i64123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64125 = ptrtoint ptr %concat124 to i64, !dbg !176
  %concat126 = call ptr @__vela_string_concat(i64 %concat.i64125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64127 = ptrtoint ptr %concat126 to i64, !dbg !176
  %concat128 = call ptr @__vela_string_concat(i64 %concat.i64127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !176
  %concat130 = call ptr @__vela_string_concat(i64 %concat.i64129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64131 = ptrtoint ptr %concat130 to i64, !dbg !176
  %concat132 = call ptr @__vela_string_concat(i64 %concat.i64131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !176
  %field134 = call i64 @BenchStats.__field_get_samples(i64 %r.i64), !dbg !176
  %istr135 = call ptr @__vela_i64_to_string(i64 %field134), !dbg !176
  %istr.i64136 = ptrtoint ptr %istr135 to i64, !dbg !176
  %concat137 = call ptr @__vela_string_concat(i64 %concat.i64133, i64 %istr.i64136), !dbg !176
  %concat.i64138 = ptrtoint ptr %concat137 to i64, !dbg !176
  %concat139 = call ptr @__vela_string_concat(i64 %concat.i64138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !176
  %concat141 = call ptr @__vela_string_concat(i64 %concat.i64140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64142 = ptrtoint ptr %concat141 to i64, !dbg !176
  %concat143 = call ptr @__vela_string_concat(i64 %concat.i64142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64144 = ptrtoint ptr %concat143 to i64, !dbg !176
  %concat145 = call ptr @__vela_string_concat(i64 %concat.i64144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64146 = ptrtoint ptr %concat145 to i64, !dbg !176
  %concat147 = call ptr @__vela_string_concat(i64 %concat.i64146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64148 = ptrtoint ptr %concat147 to i64, !dbg !176
  %concat149 = call ptr @__vela_string_concat(i64 %concat.i64148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64150 = ptrtoint ptr %concat149 to i64, !dbg !176
  %concat151 = call ptr @__vela_string_concat(i64 %concat.i64150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !176
  %concat.i64152 = ptrtoint ptr %concat151 to i64, !dbg !176
  store i64 %concat.i64152, ptr %out, align 8, !dbg !176
  %i153 = load i64, ptr %i, align 8, !dbg !177
  %add = add i64 %i153, 1, !dbg !177
  store i64 %add, ptr %i, align 8, !dbg !177
  br label %while.cond, !dbg !177
}

define ptr @format_suite_csv(ptr %0) !dbg !178 {
entry:
  %suite = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %suite, align 8, !dbg !174
  %out = alloca ptr, align 8, !dbg !184
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !184
    #dbg_declare(ptr %out, !180, !DIExpression(), !185)
  %i = alloca i64, align 8, !dbg !186
  store i64 0, ptr %i, align 8, !dbg !186
    #dbg_declare(ptr %i, !181, !DIExpression(), !187)
  br label %while.cond, !dbg !188

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !188
  %suite2 = load ptr, ptr %suite, align 8, !dbg !188
  %v.i64 = ptrtoint ptr %suite2 to i64, !dbg !188
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !188
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !188
  %cases = load i64, ptr %field, align 8, !dbg !188
  %call = call i64 @List.len(i64 %cases), !dbg !188
  %lt = icmp slt i64 %i1, %call, !dbg !188
  %lt.i64 = zext i1 %lt to i64, !dbg !188
  %cond = trunc i64 %lt.i64 to i1, !dbg !188
  br i1 %cond, label %while.body, label %while.end, !dbg !188

while.body:                                       ; preds = %while.cond
  %suite3 = load ptr, ptr %suite, align 8, !dbg !189
  %v.i644 = ptrtoint ptr %suite3 to i64, !dbg !189
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !189
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !189
  %cases7 = load i64, ptr %field6, align 8, !dbg !189
  %i8 = load i64, ptr %i, align 8, !dbg !189
  %call9 = call i64 @List.get(i64 %cases7, i64 %i8), !dbg !189
  %c = alloca i64, align 8, !dbg !189
  store i64 %call9, ptr %c, align 8, !dbg !189
    #dbg_declare(ptr %c, !182, !DIExpression(), !190)
  %a.ptr = inttoptr i64 %call9 to ptr, !dbg !191
  %call10 = call ptr @compute_stats(ptr %a.ptr), !dbg !191
  %r.i64 = ptrtoint ptr %call10 to i64, !dbg !191
  %st = alloca i64, align 8, !dbg !191
  store i64 %r.i64, ptr %st, align 8, !dbg !191
    #dbg_declare(ptr %st, !183, !DIExpression(), !192)
  %out11 = load ptr, ptr %out, align 8, !dbg !193
  %concat = call ptr @__vela_string_concat(ptr %out11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !193
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !193
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !193
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !193
  %field18 = call i64 @BenchStats.__field_get_mean_ns(i64 %r.i64), !dbg !193
  %istr = call ptr @__vela_i64_to_string(i64 %field18), !dbg !193
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !193
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i64), !dbg !193
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !193
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !193
  %field23 = call i64 @BenchStats.__field_get_min_ns(i64 %r.i64), !dbg !193
  %istr24 = call ptr @__vela_i64_to_string(i64 %field23), !dbg !193
  %istr.i6425 = ptrtoint ptr %istr24 to i64, !dbg !193
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %istr.i6425), !dbg !193
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !193
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !193
  %field30 = call i64 @BenchStats.__field_get_max_ns(i64 %r.i64), !dbg !193
  %istr31 = call ptr @__vela_i64_to_string(i64 %field30), !dbg !193
  %istr.i6432 = ptrtoint ptr %istr31 to i64, !dbg !193
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 %istr.i6432), !dbg !193
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !193
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !193
  %field37 = call i64 @BenchStats.__field_get_samples(i64 %r.i64), !dbg !193
  %istr38 = call ptr @__vela_i64_to_string(i64 %field37), !dbg !193
  %istr.i6439 = ptrtoint ptr %istr38 to i64, !dbg !193
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 %istr.i6439), !dbg !193
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !193
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !193
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !193
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !193
  store i64 %concat.i6447, ptr %out, align 8, !dbg !193
  %i48 = load i64, ptr %i, align 8, !dbg !194
  %add = add i64 %i48, 1, !dbg !194
  store i64 %add, ptr %i, align 8, !dbg !194
  br label %while.cond, !dbg !194

while.end:                                        ; preds = %while.cond
  %out49 = load ptr, ptr %out, align 8, !dbg !195
  %v.i6450 = ptrtoint ptr %out49 to i64, !dbg !195
  %ret.ptr = inttoptr i64 %v.i6450 to ptr, !dbg !195
  ret ptr %ret.ptr, !dbg !195
}

define ptr @compare_results(ptr %0, ptr %1) !dbg !196 {
entry:
  %old_case = alloca ptr, align 8, !dbg !195
  store ptr %0, ptr %old_case, align 8, !dbg !195
  %new_case = alloca ptr, align 8, !dbg !195
  store ptr %1, ptr %new_case, align 8, !dbg !195
  %old_case1 = load ptr, ptr %old_case, align 8, !dbg !202
  %v.i64 = ptrtoint ptr %old_case1 to i64, !dbg !202
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !202
  %call = call ptr @compute_stats(ptr %a.ptr), !dbg !202
  %r.i64 = ptrtoint ptr %call to i64, !dbg !202
  %old_st = alloca i64, align 8, !dbg !202
  store i64 %r.i64, ptr %old_st, align 8, !dbg !202
    #dbg_declare(ptr %old_st, !198, !DIExpression(), !203)
  %new_case2 = load ptr, ptr %new_case, align 8, !dbg !204
  %v.i643 = ptrtoint ptr %new_case2 to i64, !dbg !204
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !204
  %call5 = call ptr @compute_stats(ptr %a.ptr4), !dbg !204
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !204
  %new_st = alloca i64, align 8, !dbg !204
  store i64 %r.i646, ptr %new_st, align 8, !dbg !204
    #dbg_declare(ptr %new_st, !199, !DIExpression(), !205)
  %delta = alloca i64, align 8, !dbg !206
  store i64 0, ptr %delta, align 8, !dbg !206
    #dbg_declare(ptr %delta, !200, !DIExpression(), !207)
  %regr = alloca i64, align 8, !dbg !208
  store i64 0, ptr %regr, align 8, !dbg !208
    #dbg_declare(ptr %regr, !201, !DIExpression(), !209)
  %s.ptr = inttoptr i64 %r.i64 to ptr, !dbg !208
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !208
  %mean_ns = load i64, ptr %field, align 8, !dbg !208
  %gt = icmp sgt i64 %mean_ns, 0, !dbg !208
  %gt.i64 = zext i1 %gt to i64, !dbg !208
  %cond = trunc i64 %gt.i64 to i1, !dbg !208
  br i1 %cond, label %then, label %else, !dbg !208

then:                                             ; preds = %entry
  %s.ptr7 = inttoptr i64 %r.i646 to ptr, !dbg !210
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !210
  %mean_ns9 = load i64, ptr %field8, align 8, !dbg !210
  %s.ptr10 = inttoptr i64 %r.i64 to ptr, !dbg !210
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !210
  %mean_ns12 = load i64, ptr %field11, align 8, !dbg !210
  %sub = sub i64 %mean_ns9, %mean_ns12, !dbg !210
  %mul = mul i64 %sub, 100, !dbg !210
  %s.ptr13 = inttoptr i64 %r.i64 to ptr, !dbg !210
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !210
  %mean_ns15 = load i64, ptr %field14, align 8, !dbg !210
  %div = sdiv i64 %mul, %mean_ns15, !dbg !210
  store i64 %div, ptr %delta, align 8, !dbg !210
  br label %merge, !dbg !210

else:                                             ; preds = %entry
  br label %merge, !dbg !210

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %div, %then ], [ 0, %else ], !dbg !210
  %delta16 = load i64, ptr %delta, align 8, !dbg !210
  %gt17 = icmp sgt i64 %delta16, 0, !dbg !210
  %gt.i6418 = zext i1 %gt17 to i64, !dbg !210
  %cond19 = trunc i64 %gt.i6418 to i1, !dbg !210
  br i1 %cond19, label %then20, label %else21, !dbg !210

then20:                                           ; preds = %merge
  store i64 1, ptr %regr, align 8, !dbg !211
  br label %merge22, !dbg !211

else21:                                           ; preds = %merge
  br label %merge22, !dbg !211

merge22:                                          ; preds = %else21, %then20
  %ifval23 = phi i64 [ 1, %then20 ], [ 0, %else21 ], !dbg !211
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !212
  %old_case24 = load ptr, ptr %old_case, align 8, !dbg !212
  %v.i6425 = ptrtoint ptr %old_case24 to i64, !dbg !212
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !212
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !212
  %name = load i64, ptr %field27, align 8, !dbg !212
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !212
  store i64 %name, ptr %field28, align 8, !dbg !212
  %s.ptr29 = inttoptr i64 %r.i64 to ptr, !dbg !212
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !212
  %mean_ns31 = load i64, ptr %field30, align 8, !dbg !212
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !212
  store i64 %mean_ns31, ptr %field32, align 8, !dbg !212
  %s.ptr33 = inttoptr i64 %r.i646 to ptr, !dbg !212
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !212
  %mean_ns35 = load i64, ptr %field34, align 8, !dbg !212
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !212
  store i64 %mean_ns35, ptr %field36, align 8, !dbg !212
  %delta37 = load i64, ptr %delta, align 8, !dbg !212
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !212
  store i64 %delta37, ptr %field38, align 8, !dbg !212
  %regr39 = load i64, ptr %regr, align 8, !dbg !212
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !212
  store i64 %regr39, ptr %field40, align 8, !dbg !212
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !212
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !212
  ret ptr %ret.ptr, !dbg !212
}

define i1 @is_regression(ptr %0, i64 %1) !dbg !213 {
entry:
  %comp = alloca ptr, align 8, !dbg !212
  store ptr %0, ptr %comp, align 8, !dbg !212
  %threshold_pct = alloca i64, align 8, !dbg !212
  store i64 %1, ptr %threshold_pct, align 8, !dbg !212
  %comp1 = load ptr, ptr %comp, align 8, !dbg !212
  %v.i64 = ptrtoint ptr %comp1 to i64, !dbg !212
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !212
  %regression = load i64, ptr %field, align 8, !dbg !212
  %not.cmp = icmp eq i64 %regression, 0, !dbg !212
  %not = zext i1 %not.cmp to i64, !dbg !212
  %cond = trunc i64 %not to i1, !dbg !212
  br i1 %cond, label %then, label %else, !dbg !212

then:                                             ; preds = %entry
  ret i1 false, !dbg !214

else:                                             ; preds = %entry
  br label %merge, !dbg !214

merge:                                            ; preds = %else
  %comp2 = load ptr, ptr %comp, align 8, !dbg !214
  %v.i643 = ptrtoint ptr %comp2 to i64, !dbg !214
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !214
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !214
  %delta_pct = load i64, ptr %field5, align 8, !dbg !214
  %threshold_pct6 = load i64, ptr %threshold_pct, align 8, !dbg !214
  %gt = icmp sgt i64 %delta_pct, %threshold_pct6, !dbg !214
  %gt.i64 = zext i1 %gt to i64, !dbg !214
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !214
  br i1 %cond7, label %then8, label %else9, !dbg !214

then8:                                            ; preds = %merge
  ret i1 true, !dbg !215

else9:                                            ; preds = %merge
  br label %merge10, !dbg !215

merge10:                                          ; preds = %else9
  ret i1 false, !dbg !216
}

define ptr @format_comparison(ptr %0) !dbg !217 {
entry:
  %comp = alloca ptr, align 8, !dbg !216
  store ptr %0, ptr %comp, align 8, !dbg !216
  %comp1 = load ptr, ptr %comp, align 8, !dbg !221
  %v.i64 = ptrtoint ptr %comp1 to i64, !dbg !221
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !221
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !221
  %old_ns = load i64, ptr %field, align 8, !dbg !221
  %call = call ptr @format_ns(i64 %old_ns), !dbg !221
  %r.i64 = ptrtoint ptr %call to i64, !dbg !221
  %old_str = alloca i64, align 8, !dbg !221
  store i64 %r.i64, ptr %old_str, align 8, !dbg !221
    #dbg_declare(ptr %old_str, !219, !DIExpression(), !222)
  %comp2 = load ptr, ptr %comp, align 8, !dbg !223
  %v.i643 = ptrtoint ptr %comp2 to i64, !dbg !223
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !223
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !223
  %new_ns = load i64, ptr %field5, align 8, !dbg !223
  %call6 = call ptr @format_ns(i64 %new_ns), !dbg !223
  %r.i647 = ptrtoint ptr %call6 to i64, !dbg !223
  %new_str = alloca i64, align 8, !dbg !223
  store i64 %r.i647, ptr %new_str, align 8, !dbg !223
    #dbg_declare(ptr %new_str, !220, !DIExpression(), !224)
  %comp8 = load ptr, ptr %comp, align 8, !dbg !223
  %v.i649 = ptrtoint ptr %comp8 to i64, !dbg !223
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !223
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !223
  %regression = load i64, ptr %field11, align 8, !dbg !223
  %cond = trunc i64 %regression to i1, !dbg !223
  br i1 %cond, label %then, label %else, !dbg !223

then:                                             ; preds = %entry
  %comp12 = load ptr, ptr %comp, align 8, !dbg !225
  %field13 = call i64 @BenchComparison.__field_get_name(ptr %comp12), !dbg !225
  %concat = call ptr @__vela_string_concat(i64 %field13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !225
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !225
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.i64), !dbg !225
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !225
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !225
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %r.i647), !dbg !225
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !225
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !225
  %comp22 = load ptr, ptr %comp, align 8, !dbg !225
  %field23 = call i64 @BenchComparison.__field_get_delta_pct(ptr %comp22), !dbg !225
  %istr = call ptr @__vela_i64_to_string(i64 %field23), !dbg !225
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !225
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 %istr.i64), !dbg !225
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !225
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !225
  %ret.ptr = inttoptr i64 %concat.i6427 to ptr, !dbg !225
  ret ptr %ret.ptr, !dbg !225

else:                                             ; preds = %entry
  br label %merge, !dbg !225

merge:                                            ; preds = %else
  %comp28 = load ptr, ptr %comp, align 8, !dbg !226
  %field29 = call i64 @BenchComparison.__field_get_name(ptr %comp28), !dbg !226
  %concat30 = call ptr @__vela_string_concat(i64 %field29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !226
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !226
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 %r.i64), !dbg !226
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !226
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !226
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !226
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %r.i647), !dbg !226
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !226
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !226
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !226
  %comp40 = load ptr, ptr %comp, align 8, !dbg !226
  %field41 = call i64 @BenchComparison.__field_get_delta_pct(ptr %comp40), !dbg !226
  %istr42 = call ptr @__vela_i64_to_string(i64 %field41), !dbg !226
  %istr.i6443 = ptrtoint ptr %istr42 to i64, !dbg !226
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 %istr.i6443), !dbg !226
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !226
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !226
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !226
  %ret.ptr48 = inttoptr i64 %concat.i6447 to ptr, !dbg !226
  ret ptr %ret.ptr48, !dbg !226
}

define ptr @validate_bench_config(ptr %0) !dbg !227 {
entry:
  %config = alloca ptr, align 8, !dbg !226
  store ptr %0, ptr %config, align 8, !dbg !226
  %config1 = load ptr, ptr %config, align 8, !dbg !226
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !226
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !226
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !226
  %iterations = load i64, ptr %field, align 8, !dbg !226
  %le = icmp sle i64 %iterations, 0, !dbg !226
  %le.i64 = zext i1 %le to i64, !dbg !226
  %cond = trunc i64 %le.i64 to i1, !dbg !226
  br i1 %cond, label %then, label %else, !dbg !226

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !228

else:                                             ; preds = %entry
  br label %merge, !dbg !228

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !228
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !228
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !228
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !228
  %warmup_iterations = load i64, ptr %field5, align 8, !dbg !228
  %lt = icmp slt i64 %warmup_iterations, 0, !dbg !228
  %lt.i64 = zext i1 %lt to i64, !dbg !228
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !228
  br i1 %cond6, label %then7, label %else8, !dbg !228

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !229

else8:                                            ; preds = %merge
  br label %merge9, !dbg !229

merge9:                                           ; preds = %else8
  %config10 = load ptr, ptr %config, align 8, !dbg !229
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !229
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !229
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !229
  %min_time_ns = load i64, ptr %field13, align 8, !dbg !229
  %le14 = icmp sle i64 %min_time_ns, 0, !dbg !229
  %le.i6415 = zext i1 %le14 to i64, !dbg !229
  %cond16 = trunc i64 %le.i6415 to i1, !dbg !229
  br i1 %cond16, label %then17, label %else18, !dbg !229

then17:                                           ; preds = %merge9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !230

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !230

merge19:                                          ; preds = %else18
  %config20 = load ptr, ptr %config, align 8, !dbg !230
  %v.i6421 = ptrtoint ptr %config20 to i64, !dbg !230
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !230
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 3, !dbg !230
  %output_format = load i64, ptr %field23, align 8, !dbg !230
  %lt24 = icmp slt i64 %output_format, 0, !dbg !230
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !230
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !230
  br i1 %cond26, label %then27, label %else28, !dbg !230

then27:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !231

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !231

merge29:                                          ; preds = %else28
  %config30 = load ptr, ptr %config, align 8, !dbg !231
  %v.i6431 = ptrtoint ptr %config30 to i64, !dbg !231
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !231
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !231
  %output_format34 = load i64, ptr %field33, align 8, !dbg !231
  %gt = icmp sgt i64 %output_format34, 2, !dbg !231
  %gt.i64 = zext i1 %gt to i64, !dbg !231
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !231
  br i1 %cond35, label %then36, label %else37, !dbg !231

then36:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !232

else37:                                           ; preds = %merge29
  br label %merge38, !dbg !232

merge38:                                          ; preds = %else37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !233
}

define ptr @filter_cases_by_group(ptr %0, ptr %1) !dbg !234 {
entry:
  %suite = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %suite, align 8, !dbg !233
  %group = alloca ptr, align 8, !dbg !233
  store ptr %1, ptr %group, align 8, !dbg !233
  %result = alloca i64, align 8, !dbg !239
  %call = call i64 @List.new(), !dbg !239
  store i64 %call, ptr %result, align 8, !dbg !239
    #dbg_declare(ptr %result, !236, !DIExpression(), !240)
  %i = alloca i64, align 8, !dbg !241
  store i64 0, ptr %i, align 8, !dbg !241
    #dbg_declare(ptr %i, !237, !DIExpression(), !242)
  br label %while.cond, !dbg !243

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !243
  %suite2 = load ptr, ptr %suite, align 8, !dbg !243
  %v.i64 = ptrtoint ptr %suite2 to i64, !dbg !243
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !243
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !243
  %cases = load i64, ptr %field, align 8, !dbg !243
  %call3 = call i64 @List.len(i64 %cases), !dbg !243
  %lt = icmp slt i64 %i1, %call3, !dbg !243
  %lt.i64 = zext i1 %lt to i64, !dbg !243
  %cond = trunc i64 %lt.i64 to i1, !dbg !243
  br i1 %cond, label %while.body, label %while.end, !dbg !243

while.body:                                       ; preds = %while.cond
  %suite4 = load ptr, ptr %suite, align 8, !dbg !244
  %v.i645 = ptrtoint ptr %suite4 to i64, !dbg !244
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !244
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !244
  %cases8 = load i64, ptr %field7, align 8, !dbg !244
  %i9 = load i64, ptr %i, align 8, !dbg !244
  %call10 = call i64 @List.get(i64 %cases8, i64 %i9), !dbg !244
  %c = alloca i64, align 8, !dbg !244
  store i64 %call10, ptr %c, align 8, !dbg !244
    #dbg_declare(ptr %c, !238, !DIExpression(), !245)
  %f.ptr = inttoptr i64 %call10 to ptr, !dbg !244
  %fget = call i64 @BenchCase.__field_get_group(ptr %f.ptr), !dbg !244
  %group11 = load ptr, ptr %group, align 8, !dbg !244
  %v.i6412 = ptrtoint ptr %group11 to i64, !dbg !244
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6412), !dbg !244
  %cond13 = trunc i64 %streq to i1, !dbg !244
  br i1 %cond13, label %then, label %else, !dbg !244

while.end:                                        ; preds = %while.cond
  %result17 = load i64, ptr %result, align 8, !dbg !246
  %ret.ptr = inttoptr i64 %result17 to ptr, !dbg !246
  ret ptr %ret.ptr, !dbg !246

then:                                             ; preds = %while.body
  %result14 = load i64, ptr %result, align 8, !dbg !244
  %call15 = call i64 @List.push(i64 %result14, i64 %call10), !dbg !244
  br label %merge, !dbg !244

else:                                             ; preds = %while.body
  br label %merge, !dbg !244

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !244
  %i16 = load i64, ptr %i, align 8, !dbg !247
  %add = add i64 %i16, 1, !dbg !247
  store i64 %add, ptr %i, align 8, !dbg !247
  br label %while.cond, !dbg !247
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
!9 = !DILocation(line: 7, column: 28, scope: !2)
!10 = !DILocation(line: 8, column: 40, scope: !2)
!11 = !DILocation(line: 9, column: 5, scope: !2)
!12 = !DILocation(line: 9, scope: !2)
!13 = !DILocation(line: 10, column: 5, scope: !2)
!14 = !DILocation(line: 10, scope: !2)
!15 = !DILocation(line: 11, column: 5, scope: !2)
!16 = !DILocation(line: 15, column: 5, scope: !2)
!17 = !DILocation(line: 12, column: 60, scope: !2)
!18 = !DILocation(line: 13, column: 11, scope: !2)
!19 = distinct !DISubprogram(name: "i64_sqrt", linkageName: "i64_sqrt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21, !22}
!21 = !DILocalVariable(name: "guess", scope: !19, file: !1, line: 20, type: !7)
!22 = !DILocalVariable(name: "prev", scope: !19, file: !1, line: 22, type: !7)
!23 = !DILocation(line: 19, column: 19, scope: !19)
!24 = !DILocation(line: 20, column: 5, scope: !19)
!25 = !DILocation(line: 20, scope: !19)
!26 = !DILocation(line: 21, column: 21, scope: !19)
!27 = !DILocation(line: 22, column: 5, scope: !19)
!28 = !DILocation(line: 22, scope: !19)
!29 = !DILocation(line: 23, column: 5, scope: !19)
!30 = !DILocation(line: 24, column: 14, scope: !19)
!31 = !DILocation(line: 25, column: 15, scope: !19)
!32 = !DILocation(line: 27, column: 5, scope: !19)
!33 = distinct !DISubprogram(name: "escape_json_str", linkageName: "escape_json_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37}
!35 = !DILocalVariable(name: "out", scope: !33, file: !1, line: 31, type: !7)
!36 = !DILocalVariable(name: "i", scope: !33, file: !1, line: 32, type: !7)
!37 = !DILocalVariable(name: "b", scope: !33, file: !1, line: 34, type: !7)
!38 = !DILocation(line: 31, column: 5, scope: !33)
!39 = !DILocation(line: 31, scope: !33)
!40 = !DILocation(line: 32, column: 5, scope: !33)
!41 = !DILocation(line: 32, scope: !33)
!42 = !DILocation(line: 33, column: 5, scope: !33)
!43 = !DILocation(line: 34, column: 9, scope: !33)
!44 = !DILocation(line: 34, scope: !33)
!45 = !DILocation(line: 41, column: 5, scope: !33)
!46 = !DILocation(line: 35, column: 26, scope: !33)
!47 = !DILocation(line: 38, column: 20, scope: !33)
!48 = !DILocation(line: 39, column: 11, scope: !33)
!49 = !DILocation(line: 36, column: 31, scope: !33)
!50 = !DILocation(line: 37, column: 31, scope: !33)
!51 = distinct !DISubprogram(name: "format_ns", linkageName: "format_ns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55, !56, !57}
!53 = !DILocalVariable(name: "secs", scope: !51, file: !1, line: 46, type: !7)
!54 = !DILocalVariable(name: "frac", scope: !51, file: !1, line: 47, type: !7)
!55 = !DILocalVariable(name: "ms", scope: !51, file: !1, line: 54, type: !7)
!56 = !DILocalVariable(name: "frac", scope: !51, file: !1, line: 55, type: !7)
!57 = !DILocalVariable(name: "us", scope: !51, file: !1, line: 60, type: !7)
!58 = !DILocation(line: 46, column: 9, scope: !51)
!59 = !DILocation(line: 46, scope: !51)
!60 = !DILocation(line: 47, column: 9, scope: !51)
!61 = !DILocation(line: 47, scope: !51)
!62 = !DILocation(line: 51, column: 9, scope: !51)
!63 = !DILocation(line: 48, column: 26, scope: !51)
!64 = !DILocation(line: 49, column: 25, scope: !51)
!65 = !DILocation(line: 50, column: 23, scope: !51)
!66 = !DILocation(line: 54, column: 9, scope: !51)
!67 = !DILocation(line: 54, scope: !51)
!68 = !DILocation(line: 55, column: 9, scope: !51)
!69 = !DILocation(line: 55, scope: !51)
!70 = !DILocation(line: 57, column: 9, scope: !51)
!71 = !DILocation(line: 56, column: 23, scope: !51)
!72 = !DILocation(line: 60, column: 9, scope: !51)
!73 = !DILocation(line: 60, scope: !51)
!74 = !DILocation(line: 61, column: 9, scope: !51)
!75 = !DILocation(line: 63, column: 5, scope: !51)
!76 = distinct !DISubprogram(name: "create_bench_config", linkageName: "create_bench_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 112, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "create_bench_suite", linkageName: "create_bench_suite", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 123, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "create_bench_case", linkageName: "create_bench_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 131, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "add_bench_case", linkageName: "add_bench_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = distinct !DISubprogram(name: "record_iteration", linkageName: "record_iteration", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 170, column: 23, scope: !83)
!85 = !DILocation(line: 171, column: 16, scope: !83)
!86 = !DILocation(line: 172, column: 19, scope: !83)
!87 = !DILocation(line: 173, column: 19, scope: !83)
!88 = !DILocation(line: 174, column: 41, scope: !83)
!89 = !DILocation(line: 175, column: 41, scope: !83)
!90 = distinct !DISubprogram(name: "compute_stats", linkageName: "compute_stats", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96}
!92 = !DILocalVariable(name: "mean", scope: !90, file: !1, line: 204, type: !7)
!93 = !DILocalVariable(name: "median_est", scope: !90, file: !1, line: 206, type: !7)
!94 = !DILocalVariable(name: "range", scope: !90, file: !1, line: 207, type: !7)
!95 = !DILocalVariable(name: "std_dev_est", scope: !90, file: !1, line: 208, type: !7)
!96 = !DILocalVariable(name: "p99_est", scope: !90, file: !1, line: 209, type: !7)
!97 = !DILocation(line: 199, column: 9, scope: !90)
!98 = !DILocation(line: 204, column: 5, scope: !90)
!99 = !DILocation(line: 204, scope: !90)
!100 = !DILocation(line: 206, column: 5, scope: !90)
!101 = !DILocation(line: 206, scope: !90)
!102 = !DILocation(line: 207, column: 5, scope: !90)
!103 = !DILocation(line: 207, scope: !90)
!104 = !DILocation(line: 208, column: 5, scope: !90)
!105 = !DILocation(line: 208, scope: !90)
!106 = !DILocation(line: 209, column: 5, scope: !90)
!107 = !DILocation(line: 209, scope: !90)
!108 = !DILocation(line: 210, column: 5, scope: !90)
!109 = distinct !DISubprogram(name: "format_bench_result", linkageName: "format_bench_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113}
!111 = !DILocalVariable(name: "mean_str", scope: !109, file: !1, line: 247, type: !7)
!112 = !DILocalVariable(name: "min_str", scope: !109, file: !1, line: 248, type: !7)
!113 = !DILocalVariable(name: "max_str", scope: !109, file: !1, line: 249, type: !7)
!114 = !DILocation(line: 247, column: 5, scope: !109)
!115 = !DILocation(line: 247, scope: !109)
!116 = !DILocation(line: 248, column: 5, scope: !109)
!117 = !DILocation(line: 248, scope: !109)
!118 = !DILocation(line: 249, column: 5, scope: !109)
!119 = !DILocation(line: 249, scope: !109)
!120 = !DILocation(line: 250, column: 5, scope: !109)
!121 = distinct !DISubprogram(name: "format_suite_text", linkageName: "format_suite_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124, !125, !126, !127}
!123 = !DILocalVariable(name: "out", scope: !121, file: !1, line: 262, type: !7)
!124 = !DILocalVariable(name: "i", scope: !121, file: !1, line: 263, type: !7)
!125 = !DILocalVariable(name: "c", scope: !121, file: !1, line: 265, type: !7)
!126 = !DILocalVariable(name: "st", scope: !121, file: !1, line: 266, type: !7)
!127 = !DILocalVariable(name: "line", scope: !121, file: !1, line: 267, type: !7)
!128 = !DILocation(line: 262, column: 5, scope: !121)
!129 = !DILocation(line: 262, scope: !121)
!130 = !DILocation(line: 263, column: 5, scope: !121)
!131 = !DILocation(line: 263, scope: !121)
!132 = !DILocation(line: 264, column: 5, scope: !121)
!133 = !DILocation(line: 265, column: 9, scope: !121)
!134 = !DILocation(line: 265, scope: !121)
!135 = !DILocation(line: 266, column: 9, scope: !121)
!136 = !DILocation(line: 266, scope: !121)
!137 = !DILocation(line: 267, column: 9, scope: !121)
!138 = !DILocation(line: 267, scope: !121)
!139 = !DILocation(line: 268, column: 13, scope: !121)
!140 = !DILocation(line: 269, column: 11, scope: !121)
!141 = !DILocation(line: 271, column: 9, scope: !121)
!142 = !DILocation(line: 272, column: 5, scope: !121)
!143 = distinct !DISubprogram(name: "format_suite_json", linkageName: "format_suite_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147, !148, !149, !150, !151, !152, !153}
!145 = !DILocalVariable(name: "lb", scope: !143, file: !1, line: 286, type: !7)
!146 = !DILocalVariable(name: "rb", scope: !143, file: !1, line: 287, type: !7)
!147 = !DILocalVariable(name: "q", scope: !143, file: !1, line: 288, type: !7)
!148 = !DILocalVariable(name: "out", scope: !143, file: !1, line: 291, type: !7)
!149 = !DILocalVariable(name: "i", scope: !143, file: !1, line: 292, type: !7)
!150 = !DILocalVariable(name: "c", scope: !143, file: !1, line: 294, type: !7)
!151 = !DILocalVariable(name: "st", scope: !143, file: !1, line: 295, type: !7)
!152 = !DILocalVariable(name: "esc_name", scope: !143, file: !1, line: 296, type: !7)
!153 = !DILocalVariable(name: "esc_group", scope: !143, file: !1, line: 297, type: !7)
!154 = !DILocation(line: 286, column: 5, scope: !143)
!155 = !DILocation(line: 286, scope: !143)
!156 = !DILocation(line: 287, column: 5, scope: !143)
!157 = !DILocation(line: 287, scope: !143)
!158 = !DILocation(line: 288, column: 5, scope: !143)
!159 = !DILocation(line: 288, scope: !143)
!160 = !DILocation(line: 291, column: 5, scope: !143)
!161 = !DILocation(line: 291, scope: !143)
!162 = !DILocation(line: 292, column: 5, scope: !143)
!163 = !DILocation(line: 292, scope: !143)
!164 = !DILocation(line: 293, column: 5, scope: !143)
!165 = !DILocation(line: 294, column: 9, scope: !143)
!166 = !DILocation(line: 294, scope: !143)
!167 = !DILocation(line: 295, column: 9, scope: !143)
!168 = !DILocation(line: 295, scope: !143)
!169 = !DILocation(line: 296, column: 9, scope: !143)
!170 = !DILocation(line: 296, scope: !143)
!171 = !DILocation(line: 297, column: 9, scope: !143)
!172 = !DILocation(line: 297, scope: !143)
!173 = !DILocation(line: 302, column: 9, scope: !143)
!174 = !DILocation(line: 303, column: 5, scope: !143)
!175 = !DILocation(line: 298, column: 24, scope: !143)
!176 = !DILocation(line: 299, column: 13, scope: !143)
!177 = !DILocation(line: 300, column: 11, scope: !143)
!178 = distinct !DISubprogram(name: "format_suite_csv", linkageName: "format_suite_csv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !179)
!179 = !{!180, !181, !182, !183}
!180 = !DILocalVariable(name: "out", scope: !178, file: !1, line: 318, type: !7)
!181 = !DILocalVariable(name: "i", scope: !178, file: !1, line: 319, type: !7)
!182 = !DILocalVariable(name: "c", scope: !178, file: !1, line: 321, type: !7)
!183 = !DILocalVariable(name: "st", scope: !178, file: !1, line: 322, type: !7)
!184 = !DILocation(line: 318, column: 5, scope: !178)
!185 = !DILocation(line: 318, scope: !178)
!186 = !DILocation(line: 319, column: 5, scope: !178)
!187 = !DILocation(line: 319, scope: !178)
!188 = !DILocation(line: 320, column: 5, scope: !178)
!189 = !DILocation(line: 321, column: 9, scope: !178)
!190 = !DILocation(line: 321, scope: !178)
!191 = !DILocation(line: 322, column: 9, scope: !178)
!192 = !DILocation(line: 322, scope: !178)
!193 = !DILocation(line: 323, column: 13, scope: !178)
!194 = !DILocation(line: 324, column: 11, scope: !178)
!195 = !DILocation(line: 326, column: 5, scope: !178)
!196 = distinct !DISubprogram(name: "compare_results", linkageName: "compare_results", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198, !199, !200, !201}
!198 = !DILocalVariable(name: "old_st", scope: !196, file: !1, line: 338, type: !7)
!199 = !DILocalVariable(name: "new_st", scope: !196, file: !1, line: 339, type: !7)
!200 = !DILocalVariable(name: "delta", scope: !196, file: !1, line: 340, type: !7)
!201 = !DILocalVariable(name: "regr", scope: !196, file: !1, line: 341, type: !7)
!202 = !DILocation(line: 338, column: 5, scope: !196)
!203 = !DILocation(line: 338, scope: !196)
!204 = !DILocation(line: 339, column: 5, scope: !196)
!205 = !DILocation(line: 339, scope: !196)
!206 = !DILocation(line: 340, column: 5, scope: !196)
!207 = !DILocation(line: 340, scope: !196)
!208 = !DILocation(line: 341, column: 5, scope: !196)
!209 = !DILocation(line: 341, scope: !196)
!210 = !DILocation(line: 343, column: 15, scope: !196)
!211 = !DILocation(line: 345, column: 25, scope: !196)
!212 = !DILocation(line: 346, column: 5, scope: !196)
!213 = distinct !DISubprogram(name: "is_regression", linkageName: "is_regression", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!214 = !DILocation(line: 356, column: 30, scope: !213)
!215 = !DILocation(line: 357, column: 41, scope: !213)
!216 = !DILocation(line: 358, column: 5, scope: !213)
!217 = distinct !DISubprogram(name: "format_comparison", linkageName: "format_comparison", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220}
!219 = !DILocalVariable(name: "old_str", scope: !217, file: !1, line: 362, type: !7)
!220 = !DILocalVariable(name: "new_str", scope: !217, file: !1, line: 363, type: !7)
!221 = !DILocation(line: 362, column: 5, scope: !217)
!222 = !DILocation(line: 362, scope: !217)
!223 = !DILocation(line: 363, column: 5, scope: !217)
!224 = !DILocation(line: 363, scope: !217)
!225 = !DILocation(line: 365, column: 9, scope: !217)
!226 = !DILocation(line: 367, column: 5, scope: !217)
!227 = distinct !DISubprogram(name: "validate_bench_config", linkageName: "validate_bench_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!228 = !DILocation(line: 421, column: 33, scope: !227)
!229 = !DILocation(line: 422, column: 39, scope: !227)
!230 = !DILocation(line: 423, column: 34, scope: !227)
!231 = !DILocation(line: 424, column: 35, scope: !227)
!232 = !DILocation(line: 425, column: 35, scope: !227)
!233 = !DILocation(line: 426, column: 5, scope: !227)
!234 = distinct !DISubprogram(name: "filter_cases_by_group", linkageName: "filter_cases_by_group", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !235)
!235 = !{!236, !237, !238}
!236 = !DILocalVariable(name: "result", scope: !234, file: !1, line: 458, type: !7)
!237 = !DILocalVariable(name: "i", scope: !234, file: !1, line: 459, type: !7)
!238 = !DILocalVariable(name: "c", scope: !234, file: !1, line: 461, type: !7)
!239 = !DILocation(line: 458, column: 5, scope: !234)
!240 = !DILocation(line: 458, scope: !234)
!241 = !DILocation(line: 459, column: 5, scope: !234)
!242 = !DILocation(line: 459, scope: !234)
!243 = !DILocation(line: 460, column: 5, scope: !234)
!244 = !DILocation(line: 461, column: 9, scope: !234)
!245 = !DILocation(line: 461, scope: !234)
!246 = !DILocation(line: 465, column: 5, scope: !234)
!247 = !DILocation(line: 463, column: 11, scope: !234)
