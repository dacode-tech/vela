; ModuleID = 'bootstrap/stage2/src/tools/build/rbe.vl'
source_filename = "bootstrap/stage2/src/tools/build/rbe.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.6 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c".vela/rbe-cache\00" }>
@.vstr.7 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c".vela/rbe-cache\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"idle\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"busy\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"offline\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"draining\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pending\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"assigned\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.18 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"completed\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cancelled\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.22 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"max_workers must be positive\00" }>
@.vstr.23 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"max_retries must be non-negative\00" }>
@.vstr.24 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"timeout_secs must be positive\00" }>
@.vstr.25 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"heartbeat_interval must be positive\00" }>
@.vstr.26 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"artifact_cache_dir must not be empty\00" }>
@.vstr.27 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"max_workers exceeds recommended limit of 256\00" }>
@.vstr.28 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"timeout_secs exceeds one hour\00" }>
@.vstr.29 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cluster has no workers\00" }>
@.vstr.30 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"duplicate worker id\00" }>
@.vstr.31 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"worker count exceeds max_workers config\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"=== RBE Build Statistics ===\0A\00" }>
@.vstr.34 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Total jobs: \00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.36 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Completed: \00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.38 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Failed: \00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Retried: \00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.42 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Total build time: \00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s\0A\00" }>
@.vstr.44 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Success rate: \00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"%\0A\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.51 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"total_jobs\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.55 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"completed_jobs\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.59 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"failed_jobs\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.63 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"retried_jobs\00" }>
@.vstr.64 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.67 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"total_build_time\00" }>
@.vstr.68 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.71 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"success_rate\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.74 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"=== RBE Cluster Status ===\0A\00" }>
@.vstr.75 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Workers: \00" }>
@.vstr.76 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.77 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Jobs: \00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.79 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  worker \00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.81 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c") status=\00" }>
@.vstr.82 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" load=\00" }>
@.vstr.83 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.84 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.85 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  job \00" }>
@.vstr.86 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.87 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" status=\00" }>
@.vstr.88 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" worker=\00" }>
@.vstr.89 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

declare i64 @println(i64)

define internal i64 @str_has(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !10
  %call = call i64 @len(i64 %needle1)
  %haystack2 = load i64, ptr %haystack, align 8, !tbaa !10
  %call3 = call i64 @len(i64 %haystack2)
  %gt = icmp sgt i64 %call, %call3
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15, !tbaa !10
    #dbg_declare(ptr %i, !6, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge33, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !17, !tbaa !10
  %haystack5 = load i64, ptr %haystack, align 8, !dbg !17, !tbaa !10
  %call6 = call i64 @len(i64 %haystack5), !dbg !17
  %needle7 = load i64, ptr %needle, align 8, !dbg !17, !tbaa !10
  %call8 = call i64 @len(i64 %needle7), !dbg !17
  %sub = sub i64 %call6, %call8, !dbg !17
  %le = icmp sle i64 %i4, %sub, !dbg !17
  %le.i64 = zext i1 %le to i64, !dbg !17
  %cond9 = trunc i64 %le.i64 to i1, !dbg !17
  br i1 %cond9, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !18
  store i64 1, ptr %ok, align 8, !dbg !18, !tbaa !10
    #dbg_declare(ptr %ok, !8, !DIExpression(), !19)
  %j = alloca i64, align 8, !dbg !20
  store i64 0, ptr %j, align 8, !dbg !20, !tbaa !10
    #dbg_declare(ptr %j, !9, !DIExpression(), !21)
  br label %while.cond10, !dbg !22

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !23

while.cond10:                                     ; preds = %merge26, %while.body
  %j13 = load i64, ptr %j, align 8, !dbg !22, !tbaa !10
  %needle14 = load i64, ptr %needle, align 8, !dbg !22, !tbaa !10
  %call15 = call i64 @len(i64 %needle14), !dbg !22
  %lt = icmp slt i64 %j13, %call15, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond16, label %while.body11, label %while.end12, !dbg !22

while.body11:                                     ; preds = %while.cond10
  %haystack17 = load i64, ptr %haystack, align 8, !dbg !22, !tbaa !10
  %i18 = load i64, ptr %i, align 8, !dbg !22, !tbaa !10
  %j19 = load i64, ptr %j, align 8, !dbg !22, !tbaa !10
  %add = add i64 %i18, %j19, !dbg !22
  %chr = call i64 @byte_at(i64 %haystack17, i64 %add), !dbg !22
  %needle20 = load i64, ptr %needle, align 8, !dbg !22, !tbaa !10
  %j21 = load i64, ptr %j, align 8, !dbg !22, !tbaa !10
  %chr22 = call i64 @byte_at(i64 %needle20, i64 %j21), !dbg !22
  %ne = icmp ne i64 %chr, %chr22, !dbg !22
  %ne.i64 = zext i1 %ne to i64, !dbg !22
  %cond23 = trunc i64 %ne.i64 to i1, !dbg !22
  br i1 %cond23, label %then24, label %else25, !dbg !22

while.end12:                                      ; preds = %while.cond10
  %ok29 = load i64, ptr %ok, align 8, !dbg !24, !tbaa !10
  %cond30 = trunc i64 %ok29 to i1, !dbg !24
  br i1 %cond30, label %then31, label %else32, !dbg !24

then24:                                           ; preds = %while.body11
  store i64 0, ptr %ok, align 8, !dbg !25, !tbaa !10
  br label %merge26, !dbg !25

else25:                                           ; preds = %while.body11
  br label %merge26, !dbg !25

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ 0, %then24 ], [ 0, %else25 ], !dbg !25
  %j27 = load i64, ptr %j, align 8, !dbg !24, !tbaa !10
  %add28 = add i64 %j27, 1, !dbg !24
  store i64 %add28, ptr %j, align 8, !dbg !24, !tbaa !10
  br label %while.cond10, !dbg !24

then31:                                           ; preds = %while.end12
  ret i64 1, !dbg !26

else32:                                           ; preds = %while.end12
  br label %merge33, !dbg !26

merge33:                                          ; preds = %else32
  %i34 = load i64, ptr %i, align 8, !dbg !27, !tbaa !10
  %add35 = add i64 %i34, 1, !dbg !27
  store i64 %add35, ptr %i, align 8, !dbg !27, !tbaa !10
  br label %while.cond, !dbg !27
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @rbe_escape_json(i64 %0) !dbg !28 {
entry:
  %s = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %s, align 8, !dbg !23
  %out = alloca i64, align 8, !dbg !33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !33, !tbaa !10
    #dbg_declare(ptr %out, !30, !DIExpression(), !34)
  %i = alloca i64, align 8, !dbg !35
  store i64 0, ptr %i, align 8, !dbg !35, !tbaa !10
    #dbg_declare(ptr %i, !31, !DIExpression(), !36)
  br label %while.cond, !dbg !37

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !37, !tbaa !10
  %s2 = load i64, ptr %s, align 8, !dbg !37, !tbaa !10
  %call = call i64 @len(i64 %s2), !dbg !37
  %lt = icmp slt i64 %i1, %call, !dbg !37
  %lt.i64 = zext i1 %lt to i64, !dbg !37
  %cond = trunc i64 %lt.i64 to i1, !dbg !37
  br i1 %cond, label %while.body, label %while.end, !dbg !37

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !38, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !38, !tbaa !10
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !38
  %b = alloca i64, align 8, !dbg !38
  store i64 %chr, ptr %b, align 8, !dbg !38
    #dbg_declare(ptr %b, !32, !DIExpression(), !39)
  %eq = icmp eq i64 %chr, 92, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond5, label %then, label %else, !dbg !38

while.end:                                        ; preds = %while.cond
  %out57 = load i64, ptr %out, align 8, !dbg !40, !tbaa !10
  ret i64 %out57, !dbg !40

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !41, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !41
  store i64 %concat, ptr %out, align 8, !dbg !41, !tbaa !10
  br label %merge, !dbg !41

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 10, !dbg !41
  %eq.i648 = zext i1 %eq7 to i64, !dbg !41
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !41
  br i1 %cond9, label %then10, label %else11, !dbg !41

merge:                                            ; preds = %merge12, %then
  %ifval54 = phi i64 [ %concat, %then ], [ %ifval53, %merge12 ], !dbg !42
  %i55 = load i64, ptr %i, align 8, !dbg !43, !tbaa !10
  %add56 = add i64 %i55, 1, !dbg !43
  store i64 %add56, ptr %i, align 8, !dbg !43, !tbaa !10
  br label %while.cond, !dbg !43

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !44, !tbaa !10
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !44
  store i64 %concat14, ptr %out, align 8, !dbg !44, !tbaa !10
  br label %merge12, !dbg !44

else11:                                           ; preds = %else
  %eq15 = icmp eq i64 %chr, 13, !dbg !44
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !44
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !44
  br i1 %cond17, label %then18, label %else19, !dbg !44

merge12:                                          ; preds = %merge20, %then10
  %ifval53 = phi i64 [ %concat14, %then10 ], [ %ifval52, %merge20 ], !dbg !42
  br label %merge, !dbg !42

then18:                                           ; preds = %else11
  %out21 = load i64, ptr %out, align 8, !dbg !45, !tbaa !10
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !45
  store i64 %concat22, ptr %out, align 8, !dbg !45, !tbaa !10
  br label %merge20, !dbg !45

else19:                                           ; preds = %else11
  %eq23 = icmp eq i64 %chr, 9, !dbg !45
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !45
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !45
  br i1 %cond25, label %then26, label %else27, !dbg !45

merge20:                                          ; preds = %merge28, %then18
  %ifval52 = phi i64 [ %concat22, %then18 ], [ %ifval51, %merge28 ], !dbg !42
  br label %merge12, !dbg !42

then26:                                           ; preds = %else19
  %out29 = load i64, ptr %out, align 8, !dbg !46, !tbaa !10
  %concat30 = call i64 @__vela_string_concat(i64 %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !46
  store i64 %concat30, ptr %out, align 8, !dbg !46, !tbaa !10
  br label %merge28, !dbg !46

else27:                                           ; preds = %else19
  %eq31 = icmp eq i64 %chr, 34, !dbg !46
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !46
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !46
  br i1 %cond33, label %then34, label %else35, !dbg !46

merge28:                                          ; preds = %merge36, %then26
  %ifval51 = phi i64 [ %concat30, %then26 ], [ %ifval, %merge36 ], !dbg !42
  br label %merge20, !dbg !42

then34:                                           ; preds = %else27
  %out37 = load i64, ptr %out, align 8, !dbg !47, !tbaa !10
  %concat38 = call i64 @__vela_string_concat(i64 %out37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !47
  %s39 = load i64, ptr %s, align 8, !dbg !47, !tbaa !10
  %i40 = load i64, ptr %i, align 8, !dbg !47, !tbaa !10
  %i41 = load i64, ptr %i, align 8, !dbg !47, !tbaa !10
  %add = add i64 %i41, 1, !dbg !47
  %call42 = call i64 @slice(i64 %s39, i64 %i40, i64 %add), !dbg !47
  %concat43 = call i64 @__vela_string_concat(i64 %concat38, i64 %call42), !dbg !47
  store i64 %concat43, ptr %out, align 8, !dbg !47, !tbaa !10
  br label %merge36, !dbg !47

else35:                                           ; preds = %else27
  %out44 = load i64, ptr %out, align 8, !dbg !42, !tbaa !10
  %s45 = load i64, ptr %s, align 8, !dbg !42, !tbaa !10
  %i46 = load i64, ptr %i, align 8, !dbg !42, !tbaa !10
  %i47 = load i64, ptr %i, align 8, !dbg !42, !tbaa !10
  %add48 = add i64 %i47, 1, !dbg !42
  %call49 = call i64 @slice(i64 %s45, i64 %i46, i64 %add48), !dbg !42
  %concat50 = call i64 @__vela_string_concat(i64 %out44, i64 %call49), !dbg !42
  store i64 %concat50, ptr %out, align 8, !dbg !42, !tbaa !10
  br label %merge36, !dbg !42

merge36:                                          ; preds = %else35, %then34
  %ifval = phi i64 [ %concat43, %then34 ], [ %concat50, %else35 ], !dbg !42
  br label %merge28, !dbg !42
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @RbeWorker.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %id = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %id, !dbg !40
}

define i64 @RbeWorker.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeWorker.__field_get_address(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %address = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %address, !dbg !40
}

define i64 @RbeWorker.__field_set_address(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeWorker.__field_get_status(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %status = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %status, !dbg !40
}

define i64 @RbeWorker.__field_set_status(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeWorker.__field_get_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %capacity = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %capacity, !dbg !40
}

define i64 @RbeWorker.__field_set_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeWorker.__field_get_current_load(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  %current_load = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %current_load, !dbg !40
}

define i64 @RbeWorker.__field_set_current_load(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeWorker.__field_get_last_heartbeat(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !40
  %last_heartbeat = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %last_heartbeat, !dbg !40
}

define i64 @RbeWorker.__field_set_last_heartbeat(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeJob.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %id = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %id, !dbg !40
}

define i64 @RbeJob.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeJob.__field_get_source_module(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %source_module = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %source_module, !dbg !40
}

define i64 @RbeJob.__field_set_source_module(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeJob.__field_get_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %target = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %target, !dbg !40
}

define i64 @RbeJob.__field_set_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeJob.__field_get_status(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %status = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %status, !dbg !40
}

define i64 @RbeJob.__field_set_status(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeJob.__field_get_worker_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  %worker_id = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %worker_id, !dbg !40
}

define i64 @RbeJob.__field_set_worker_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeJob.__field_get_created_at(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !40
  %created_at = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %created_at, !dbg !40
}

define i64 @RbeJob.__field_set_created_at(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeJob.__field_get_completed_at(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !40
  %completed_at = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %completed_at, !dbg !40
}

define i64 @RbeJob.__field_set_completed_at(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeJob.__field_get_retry_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !40
  %retry_count = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %retry_count, !dbg !40
}

define i64 @RbeJob.__field_set_retry_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeConfig.__field_get_max_workers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %max_workers = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %max_workers, !dbg !40
}

define i64 @RbeConfig.__field_set_max_workers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeConfig.__field_get_max_retries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %max_retries = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %max_retries, !dbg !40
}

define i64 @RbeConfig.__field_set_max_retries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeConfig.__field_get_timeout_secs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %timeout_secs = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %timeout_secs, !dbg !40
}

define i64 @RbeConfig.__field_set_timeout_secs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeConfig.__field_get_heartbeat_interval(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %heartbeat_interval = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %heartbeat_interval, !dbg !40
}

define i64 @RbeConfig.__field_set_heartbeat_interval(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeConfig.__field_get_artifact_cache_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  %artifact_cache_dir = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %artifact_cache_dir, !dbg !40
}

define i64 @RbeConfig.__field_set_artifact_cache_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeStats.__field_get_total_jobs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %total_jobs = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %total_jobs, !dbg !40
}

define i64 @RbeStats.__field_set_total_jobs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeStats.__field_get_completed_jobs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %completed_jobs = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %completed_jobs, !dbg !40
}

define i64 @RbeStats.__field_set_completed_jobs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeStats.__field_get_failed_jobs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %failed_jobs = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %failed_jobs, !dbg !40
}

define i64 @RbeStats.__field_set_failed_jobs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeStats.__field_get_retried_jobs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %retried_jobs = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %retried_jobs, !dbg !40
}

define i64 @RbeStats.__field_set_retried_jobs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeStats.__field_get_total_build_time(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  %total_build_time = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %total_build_time, !dbg !40
}

define i64 @RbeStats.__field_set_total_build_time(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeValidation.__field_get_valid(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %valid = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %valid, !dbg !40
}

define i64 @RbeValidation.__field_set_valid(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeValidation.__field_get_error_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %error_count = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %error_count, !dbg !40
}

define i64 @RbeValidation.__field_set_error_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeValidation.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %errors = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %errors, !dbg !40
}

define i64 @RbeValidation.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeValidation.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %warnings, !dbg !40
}

define i64 @RbeValidation.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeCluster.__field_get_workers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %workers = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %workers, !dbg !40
}

define i64 @RbeCluster.__field_set_workers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeCluster.__field_get_jobs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %jobs = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %jobs, !dbg !40
}

define i64 @RbeCluster.__field_set_jobs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeCluster.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %config = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %config, !dbg !40
}

define i64 @RbeCluster.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @RbeCluster.__field_get_stats(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  %stats = load i64, ptr %f.ptr, align 8, !dbg !40
  ret i64 %stats, !dbg !40
}

define i64 @RbeCluster.__field_set_stats(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !40
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !40
  store i64 %1, ptr %f.ptr, align 8, !dbg !40
  ret i64 0, !dbg !40
}

define i64 @rbe_create_config(i64 %0, i64 %1) !dbg !48 {
entry:
  %max_workers = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %max_workers, align 8, !dbg !40
  %timeout = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %timeout, align 8, !dbg !40
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %max_workers1 = load i64, ptr %max_workers, align 8, !dbg !49, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %max_workers1, ptr %field, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 3, ptr %field2, align 8, !dbg !49
  %timeout3 = load i64, ptr %timeout, align 8, !dbg !49, !tbaa !10
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 %timeout3, ptr %field4, align 8, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 30, ptr %field5, align 8, !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

declare noalias ptr @malloc(i32)

define i64 @rbe_default_config() !dbg !50 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 8, ptr %field, align 8, !dbg !51
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 3, ptr %field1, align 8, !dbg !51
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 300, ptr %field2, align 8, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 30, ptr %field3, align 8, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  ret i64 %struct.i64, !dbg !51
}

define i64 @rbe_stats_create() !dbg !52 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 0, ptr %field, align 8, !dbg !53
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 0, ptr %field1, align 8, !dbg !53
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 0, ptr %field2, align 8, !dbg !53
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 0, ptr %field3, align 8, !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !53
  store i64 0, ptr %field4, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  ret i64 %struct.i64, !dbg !53
}

define i64 @rbe_create_cluster(i64 %0) !dbg !54 {
entry:
  %config = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %config, align 8, !dbg !53
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %call = call i64 @List.new(), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %call, ptr %field, align 8, !dbg !55
  %call1 = call i64 @List.new(), !dbg !55
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %call1, ptr %field2, align 8, !dbg !55
  %config3 = load i64, ptr %config, align 8, !dbg !55, !tbaa !10
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %config3, ptr %field4, align 8, !dbg !55
  %call5 = call i64 @rbe_stats_create(), !dbg !55
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %call5, ptr %field6, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  ret i64 %struct.i64, !dbg !55
}

declare i64 @List.new()

define i64 @rbe_add_worker(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !56 {
entry:
  %cluster = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %cluster, align 8, !dbg !55
  %id = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %id, align 8, !dbg !55
  %address = alloca i64, align 8, !dbg !55
  store i64 %2, ptr %address, align 8, !dbg !55
  %capacity = alloca i64, align 8, !dbg !55
  store i64 %3, ptr %capacity, align 8, !dbg !55
  %cluster1 = load i64, ptr %cluster, align 8, !dbg !55, !tbaa !10
  %s.ptr = inttoptr i64 %cluster1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !55
  %workers = load i64, ptr %field, align 8, !dbg !55
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %id2 = load i64, ptr %id, align 8, !dbg !55, !tbaa !10
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %id2, ptr %field3, align 8, !dbg !55
  %address4 = load i64, ptr %address, align 8, !dbg !55, !tbaa !10
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %address4, ptr %field5, align 8, !dbg !55
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 0, ptr %field6, align 8, !dbg !55
  %capacity7 = load i64, ptr %capacity, align 8, !dbg !55, !tbaa !10
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %capacity7, ptr %field8, align 8, !dbg !55
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 0, ptr %field9, align 8, !dbg !55
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !55
  store i64 0, ptr %field10, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %call = call i64 @List.push(i64 %workers, i64 %struct.i64), !dbg !55
  ret i64 %call, !dbg !55
}

declare i64 @List.push(i64, i64)

define i64 @rbe_worker_count(i64 %0) !dbg !57 {
entry:
  %cluster = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %cluster, align 8, !dbg !55
  %cluster1 = load i64, ptr %cluster, align 8, !dbg !58, !tbaa !10
  %s.ptr = inttoptr i64 %cluster1 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %workers = load i64, ptr %field, align 8, !dbg !58
  %call = call i64 @List.len(i64 %workers), !dbg !58
  ret i64 %call, !dbg !58
}

declare i64 @List.len(i64)

define i64 @rbe_cluster_worker_count(i64 %0) !dbg !59 {
entry:
  %c = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %c, align 8, !dbg !58
  %c1 = load i64, ptr %c, align 8, !dbg !60, !tbaa !10
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %workers = load i64, ptr %field, align 8, !dbg !60
  %call = call i64 @List.len(i64 %workers), !dbg !60
  ret i64 %call, !dbg !60
}

define i64 @rbe_cluster_worker_address_at(i64 %0, i64 %1) !dbg !61 {
entry:
  %c = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %c, align 8, !dbg !60
  %i = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %i, align 8, !dbg !60
  %c1 = load i64, ptr %c, align 8, !dbg !62, !tbaa !10
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %workers = load i64, ptr %field, align 8, !dbg !62
  %i2 = load i64, ptr %i, align 8, !dbg !62, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %workers, i64 %i2), !dbg !62
  %s.ptr3 = inttoptr i64 %tget to ptr, !dbg !62
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !62
  %address = load i64, ptr %field4, align 8, !dbg !62
  ret i64 %address, !dbg !62
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @rbe_cluster_worker_id_at(i64 %0, i64 %1) !dbg !63 {
entry:
  %c = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %c, align 8, !dbg !62
  %i = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %i, align 8, !dbg !62
  %c1 = load i64, ptr %c, align 8, !dbg !64, !tbaa !10
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  %workers = load i64, ptr %field, align 8, !dbg !64
  %i2 = load i64, ptr %i, align 8, !dbg !64, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %workers, i64 %i2), !dbg !64
  %s.ptr3 = inttoptr i64 %tget to ptr, !dbg !64
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !64
  %id = load i64, ptr %field4, align 8, !dbg !64
  ret i64 %id, !dbg !64
}

define i64 @rbe_cluster_worker_capacity_at(i64 %0, i64 %1) !dbg !65 {
entry:
  %c = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %c, align 8, !dbg !64
  %i = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %i, align 8, !dbg !64
  %c1 = load i64, ptr %c, align 8, !dbg !66, !tbaa !10
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %workers = load i64, ptr %field, align 8, !dbg !66
  %i2 = load i64, ptr %i, align 8, !dbg !66, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %workers, i64 %i2), !dbg !66
  %s.ptr3 = inttoptr i64 %tget to ptr, !dbg !66
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !66
  %capacity = load i64, ptr %field4, align 8, !dbg !66
  ret i64 %capacity, !dbg !66
}

define i64 @rbe_worker_status_name(i64 %0) !dbg !67 {
entry:
  %status = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %status, align 8, !dbg !66
  %status1 = load i64, ptr %status, align 8, !dbg !66, !tbaa !10
  %eq = icmp eq i64 %status1, 0, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !68, !tbaa !10
  %eq3 = icmp eq i64 %status2, 1, !dbg !68
  %eq.i644 = zext i1 %eq3 to i64, !dbg !68
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !68
  br i1 %cond5, label %then6, label %else7, !dbg !68

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !69

else7:                                            ; preds = %merge
  br label %merge8, !dbg !69

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !69, !tbaa !10
  %eq10 = icmp eq i64 %status9, 2, !dbg !69
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !69
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !69
  br i1 %cond12, label %then13, label %else14, !dbg !69

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !70

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !70

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !70, !tbaa !10
  %eq17 = icmp eq i64 %status16, 3, !dbg !70
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !70
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !70
  br i1 %cond19, label %then20, label %else21, !dbg !70

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !71

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !71

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !72
}

define i64 @rbe_create_job(i64 %0, i64 %1) !dbg !73 {
entry:
  %module = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %module, align 8, !dbg !72
  %target = alloca i64, align 8, !dbg !72
  store i64 %1, ptr %target, align 8, !dbg !72
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !74
  %module1 = load i64, ptr %module, align 8, !dbg !74, !tbaa !10
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !74
  store i64 %module1, ptr %field2, align 8, !dbg !74
  %target3 = load i64, ptr %target, align 8, !dbg !74, !tbaa !10
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !74
  store i64 %target3, ptr %field4, align 8, !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !74
  store i64 0, ptr %field5, align 8, !dbg !74
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !74
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !74
  store i64 0, ptr %field7, align 8, !dbg !74
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !74
  store i64 0, ptr %field8, align 8, !dbg !74
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !74
  store i64 0, ptr %field9, align 8, !dbg !74
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !74
  ret i64 %struct.i64, !dbg !74
}

define i64 @rbe_job_status_name(i64 %0) !dbg !75 {
entry:
  %status = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %status, align 8, !dbg !74
  %status1 = load i64, ptr %status, align 8, !dbg !74, !tbaa !10
  %eq = icmp eq i64 %status1, 0, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %cond = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !76, !tbaa !10
  %eq3 = icmp eq i64 %status2, 1, !dbg !76
  %eq.i644 = zext i1 %eq3 to i64, !dbg !76
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !76
  br i1 %cond5, label %then6, label %else7, !dbg !76

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !77

else7:                                            ; preds = %merge
  br label %merge8, !dbg !77

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !77, !tbaa !10
  %eq10 = icmp eq i64 %status9, 2, !dbg !77
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !77
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !77
  br i1 %cond12, label %then13, label %else14, !dbg !77

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !78

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !78

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !78, !tbaa !10
  %eq17 = icmp eq i64 %status16, 3, !dbg !78
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !78
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !78
  br i1 %cond19, label %then20, label %else21, !dbg !78

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !79

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !79

merge22:                                          ; preds = %else21
  %status23 = load i64, ptr %status, align 8, !dbg !79, !tbaa !10
  %eq24 = icmp eq i64 %status23, 4, !dbg !79
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !79
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !79
  br i1 %cond26, label %then27, label %else28, !dbg !79

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !80

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !80

merge29:                                          ; preds = %else28
  %status30 = load i64, ptr %status, align 8, !dbg !80, !tbaa !10
  %eq31 = icmp eq i64 %status30, 5, !dbg !80
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !80
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !80
  br i1 %cond33, label %then34, label %else35, !dbg !80

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !81

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !81

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !82
}

define i64 @rbe_assign_job(i64 %0, i64 %1) !dbg !83 {
entry:
  %cluster = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %cluster, align 8, !dbg !82
  %job = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %job, align 8, !dbg !82
  %best_idx = alloca i64, align 8, !dbg !94
  store i64 -1, ptr %best_idx, align 8, !dbg !94, !tbaa !10
    #dbg_declare(ptr %best_idx, !85, !DIExpression(), !95)
  %best_spare = alloca i64, align 8, !dbg !96
  store i64 0, ptr %best_spare, align 8, !dbg !96, !tbaa !10
    #dbg_declare(ptr %best_spare, !86, !DIExpression(), !97)
  %i = alloca i64, align 8, !dbg !98
  store i64 0, ptr %i, align 8, !dbg !98, !tbaa !10
    #dbg_declare(ptr %i, !87, !DIExpression(), !99)
  br label %while.cond, !dbg !100

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !100, !tbaa !10
  %cluster2 = load i64, ptr %cluster, align 8, !dbg !100, !tbaa !10
  %s.ptr = inttoptr i64 %cluster2 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !100
  %workers = load i64, ptr %field, align 8, !dbg !100
  %call = call i64 @List.len(i64 %workers), !dbg !100
  %lt = icmp slt i64 %i1, %call, !dbg !100
  %lt.i64 = zext i1 %lt to i64, !dbg !100
  %cond = trunc i64 %lt.i64 to i1, !dbg !100
  br i1 %cond, label %while.body, label %while.end, !dbg !100

while.body:                                       ; preds = %while.cond
  %cluster3 = load i64, ptr %cluster, align 8, !dbg !101, !tbaa !10
  %s.ptr4 = inttoptr i64 %cluster3 to ptr, !dbg !101
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !101
  %workers6 = load i64, ptr %field5, align 8, !dbg !101
  %i7 = load i64, ptr %i, align 8, !dbg !101, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %workers6, i64 %i7), !dbg !101
  %w = alloca i64, align 8, !dbg !101
  store i64 %tget, ptr %w, align 8, !dbg !101
    #dbg_declare(ptr %w, !88, !DIExpression(), !102)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !101
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !101
  %status = load i64, ptr %field9, align 8, !dbg !101
  %eq = icmp eq i64 %status, 0, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond10, label %then, label %else, !dbg !101

while.end:                                        ; preds = %while.cond
  %best_idx39 = load i64, ptr %best_idx, align 8, !dbg !103, !tbaa !10
  %lt40 = icmp slt i64 %best_idx39, 0, !dbg !103
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !103
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !103
  br i1 %cond42, label %then43, label %else44, !dbg !103

then:                                             ; preds = %while.body
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !104
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !104
  %capacity = load i64, ptr %field12, align 8, !dbg !104
  %s.ptr13 = inttoptr i64 %tget to ptr, !dbg !104
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !104
  %current_load = load i64, ptr %field14, align 8, !dbg !104
  %sub = sub i64 %capacity, %current_load, !dbg !104
  %spare = alloca i64, align 8, !dbg !104
  store i64 %sub, ptr %spare, align 8, !dbg !104
    #dbg_declare(ptr %spare, !89, !DIExpression(), !105)
  %gt = icmp sgt i64 %sub, 0, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %cond15 = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %cond15, label %then16, label %else17, !dbg !104

else:                                             ; preds = %while.body
  br label %merge, !dbg !106

merge:                                            ; preds = %else, %merge18
  %ifval37 = phi i64 [ %ifval36, %merge18 ], [ 0, %else ], !dbg !106
  %i38 = load i64, ptr %i, align 8, !dbg !103, !tbaa !10
  %add = add i64 %i38, 1, !dbg !103
  store i64 %add, ptr %i, align 8, !dbg !103, !tbaa !10
  br label %while.cond, !dbg !103

then16:                                           ; preds = %then
  %best_idx19 = load i64, ptr %best_idx, align 8, !dbg !104, !tbaa !10
  %lt20 = icmp slt i64 %best_idx19, 0, !dbg !104
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !104
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !104
  br i1 %cond22, label %then23, label %else24, !dbg !104

else17:                                           ; preds = %then
  br label %merge18, !dbg !106

merge18:                                          ; preds = %else17, %merge25
  %ifval36 = phi i64 [ %ifval35, %merge25 ], [ 0, %else17 ], !dbg !106
  br label %merge, !dbg !106

then23:                                           ; preds = %then16
  %i26 = load i64, ptr %i, align 8, !dbg !107, !tbaa !10
  store i64 %i26, ptr %best_idx, align 8, !dbg !107, !tbaa !10
  store i64 %sub, ptr %best_spare, align 8, !dbg !108, !tbaa !10
  br label %merge25, !dbg !108

else24:                                           ; preds = %then16
  %best_spare27 = load i64, ptr %best_spare, align 8, !dbg !108, !tbaa !10
  %gt28 = icmp sgt i64 %sub, %best_spare27, !dbg !108
  %gt.i6429 = zext i1 %gt28 to i64, !dbg !108
  %cond30 = trunc i64 %gt.i6429 to i1, !dbg !108
  br i1 %cond30, label %then31, label %else32, !dbg !108

merge25:                                          ; preds = %merge33, %then23
  %ifval35 = phi i64 [ %sub, %then23 ], [ %ifval, %merge33 ], !dbg !106
  br label %merge18, !dbg !106

then31:                                           ; preds = %else24
  %i34 = load i64, ptr %i, align 8, !dbg !109, !tbaa !10
  store i64 %i34, ptr %best_idx, align 8, !dbg !109, !tbaa !10
  store i64 %sub, ptr %best_spare, align 8, !dbg !106, !tbaa !10
  br label %merge33, !dbg !106

else32:                                           ; preds = %else24
  br label %merge33, !dbg !106

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ %sub, %then31 ], [ 0, %else32 ], !dbg !106
  br label %merge25, !dbg !106

then43:                                           ; preds = %while.end
  ret i64 0, !dbg !110

else44:                                           ; preds = %while.end
  br label %merge45, !dbg !110

merge45:                                          ; preds = %else44
  %new_workers = alloca i64, align 8, !dbg !111
  %call46 = call i64 @List.new(), !dbg !111
  store i64 %call46, ptr %new_workers, align 8, !dbg !111, !tbaa !10
    #dbg_declare(ptr %new_workers, !90, !DIExpression(), !112)
  %wi = alloca i64, align 8, !dbg !113
  store i64 0, ptr %wi, align 8, !dbg !113, !tbaa !10
    #dbg_declare(ptr %wi, !91, !DIExpression(), !114)
  br label %while.cond47, !dbg !115

while.cond47:                                     ; preds = %merge73, %merge45
  %wi50 = load i64, ptr %wi, align 8, !dbg !115, !tbaa !10
  %cluster51 = load i64, ptr %cluster, align 8, !dbg !115, !tbaa !10
  %s.ptr52 = inttoptr i64 %cluster51 to ptr, !dbg !115
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !115
  %workers54 = load i64, ptr %field53, align 8, !dbg !115
  %call55 = call i64 @List.len(i64 %workers54), !dbg !115
  %lt56 = icmp slt i64 %wi50, %call55, !dbg !115
  %lt.i6457 = zext i1 %lt56 to i64, !dbg !115
  %cond58 = trunc i64 %lt.i6457 to i1, !dbg !115
  br i1 %cond58, label %while.body48, label %while.end49, !dbg !115

while.body48:                                     ; preds = %while.cond47
  %cluster59 = load i64, ptr %cluster, align 8, !dbg !116, !tbaa !10
  %s.ptr60 = inttoptr i64 %cluster59 to ptr, !dbg !116
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !116
  %workers62 = load i64, ptr %field61, align 8, !dbg !116
  %wi63 = load i64, ptr %wi, align 8, !dbg !116, !tbaa !10
  %tget64 = call i64 @__typed_list_get_8(i64 %workers62, i64 %wi63), !dbg !116
  %w65 = alloca i64, align 8, !dbg !116
  store i64 %tget64, ptr %w65, align 8, !dbg !116
    #dbg_declare(ptr %w65, !92, !DIExpression(), !117)
  %wi66 = load i64, ptr %wi, align 8, !dbg !116, !tbaa !10
  %best_idx67 = load i64, ptr %best_idx, align 8, !dbg !116, !tbaa !10
  %eq68 = icmp eq i64 %wi66, %best_idx67, !dbg !116
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !116
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !116
  br i1 %cond70, label %then71, label %else72, !dbg !116

while.end49:                                      ; preds = %while.cond47
  %new_workers103 = load i64, ptr %new_workers, align 8, !dbg !118, !tbaa !10
  %cluster104 = load i64, ptr %cluster, align 8, !dbg !118, !tbaa !10
  %s.ptr105 = inttoptr i64 %cluster104 to ptr, !dbg !118
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 0, !dbg !118
  store i64 %new_workers103, ptr %field106, align 8, !dbg !118
  %cluster107 = load i64, ptr %cluster, align 8, !dbg !119, !tbaa !10
  %s.ptr108 = inttoptr i64 %cluster107 to ptr, !dbg !119
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 0, !dbg !119
  %workers110 = load i64, ptr %field109, align 8, !dbg !119
  %best_idx111 = load i64, ptr %best_idx, align 8, !dbg !119, !tbaa !10
  %tget112 = call i64 @__typed_list_get_8(i64 %workers110, i64 %best_idx111), !dbg !119
  %chosen = alloca i64, align 8, !dbg !119
  store i64 %tget112, ptr %chosen, align 8, !dbg !119
    #dbg_declare(ptr %chosen, !93, !DIExpression(), !120)
  %cluster113 = load i64, ptr %cluster, align 8, !dbg !119, !tbaa !10
  %s.ptr114 = inttoptr i64 %cluster113 to ptr, !dbg !119
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 1, !dbg !119
  %jobs = load i64, ptr %field115, align 8, !dbg !119
  %struct116 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %job117 = load i64, ptr %job, align 8, !dbg !119, !tbaa !10
  %s.ptr118 = inttoptr i64 %job117 to ptr, !dbg !119
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 0, !dbg !119
  %id120 = load i64, ptr %field119, align 8, !dbg !119
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 0, !dbg !119
  store i64 %id120, ptr %field121, align 8, !dbg !119
  %job122 = load i64, ptr %job, align 8, !dbg !119, !tbaa !10
  %s.ptr123 = inttoptr i64 %job122 to ptr, !dbg !119
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 1, !dbg !119
  %source_module = load i64, ptr %field124, align 8, !dbg !119
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 1, !dbg !119
  store i64 %source_module, ptr %field125, align 8, !dbg !119
  %job126 = load i64, ptr %job, align 8, !dbg !119, !tbaa !10
  %s.ptr127 = inttoptr i64 %job126 to ptr, !dbg !119
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 2, !dbg !119
  %target = load i64, ptr %field128, align 8, !dbg !119
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 2, !dbg !119
  store i64 %target, ptr %field129, align 8, !dbg !119
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 3, !dbg !119
  store i64 1, ptr %field130, align 8, !dbg !119
  %s.ptr131 = inttoptr i64 %tget112 to ptr, !dbg !119
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 0, !dbg !119
  %id133 = load i64, ptr %field132, align 8, !dbg !119
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 4, !dbg !119
  store i64 %id133, ptr %field134, align 8, !dbg !119
  %job135 = load i64, ptr %job, align 8, !dbg !119, !tbaa !10
  %s.ptr136 = inttoptr i64 %job135 to ptr, !dbg !119
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 5, !dbg !119
  %created_at = load i64, ptr %field137, align 8, !dbg !119
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 5, !dbg !119
  store i64 %created_at, ptr %field138, align 8, !dbg !119
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 6, !dbg !119
  store i64 0, ptr %field139, align 8, !dbg !119
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct116, i32 0, i32 7, !dbg !119
  store i64 0, ptr %field140, align 8, !dbg !119
  %struct.i64141 = ptrtoint ptr %struct116 to i64, !dbg !119
  %call142 = call i64 @List.push(i64 %jobs, i64 %struct.i64141), !dbg !119
  %cluster143 = load i64, ptr %cluster, align 8, !dbg !121, !tbaa !10
  %s.ptr144 = inttoptr i64 %cluster143 to ptr, !dbg !121
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 3, !dbg !121
  %stats = load i64, ptr %field145, align 8, !dbg !121
  %s.ptr146 = inttoptr i64 %stats to ptr, !dbg !121
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 0, !dbg !121
  %total_jobs = load i64, ptr %field147, align 8, !dbg !121
  %add148 = add i64 %total_jobs, 1, !dbg !121
  %cluster149 = load i64, ptr %cluster, align 8, !dbg !121, !tbaa !10
  %s.ptr150 = inttoptr i64 %cluster149 to ptr, !dbg !121
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 3, !dbg !121
  %stats152 = load i64, ptr %field151, align 8, !dbg !121
  %s.ptr153 = inttoptr i64 %stats152 to ptr, !dbg !121
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 0, !dbg !121
  store i64 %add148, ptr %field154, align 8, !dbg !121
  ret i64 1, !dbg !122

then71:                                           ; preds = %while.body48
  %new_workers74 = load i64, ptr %new_workers, align 8, !dbg !116, !tbaa !10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %s.ptr75 = inttoptr i64 %tget64 to ptr, !dbg !116
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 0, !dbg !116
  %id = load i64, ptr %field76, align 8, !dbg !116
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !116
  store i64 %id, ptr %field77, align 8, !dbg !116
  %s.ptr78 = inttoptr i64 %tget64 to ptr, !dbg !116
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 1, !dbg !116
  %address = load i64, ptr %field79, align 8, !dbg !116
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !116
  store i64 %address, ptr %field80, align 8, !dbg !116
  %s.ptr81 = inttoptr i64 %tget64 to ptr, !dbg !116
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 2, !dbg !116
  %status83 = load i64, ptr %field82, align 8, !dbg !116
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !116
  store i64 %status83, ptr %field84, align 8, !dbg !116
  %s.ptr85 = inttoptr i64 %tget64 to ptr, !dbg !116
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 3, !dbg !116
  %capacity87 = load i64, ptr %field86, align 8, !dbg !116
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !116
  store i64 %capacity87, ptr %field88, align 8, !dbg !116
  %s.ptr89 = inttoptr i64 %tget64 to ptr, !dbg !116
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 4, !dbg !116
  %current_load91 = load i64, ptr %field90, align 8, !dbg !116
  %add92 = add i64 %current_load91, 1, !dbg !116
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !116
  store i64 %add92, ptr %field93, align 8, !dbg !116
  %s.ptr94 = inttoptr i64 %tget64 to ptr, !dbg !116
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 5, !dbg !116
  %last_heartbeat = load i64, ptr %field95, align 8, !dbg !116
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !116
  store i64 %last_heartbeat, ptr %field96, align 8, !dbg !116
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !116
  %call97 = call i64 @List.push(i64 %new_workers74, i64 %struct.i64), !dbg !116
  br label %merge73, !dbg !116

else72:                                           ; preds = %while.body48
  %new_workers98 = load i64, ptr %new_workers, align 8, !dbg !116, !tbaa !10
  %call99 = call i64 @List.push(i64 %new_workers98, i64 %tget64), !dbg !116
  br label %merge73, !dbg !116

merge73:                                          ; preds = %else72, %then71
  %ifval100 = phi i64 [ %call97, %then71 ], [ %call99, %else72 ], !dbg !116
  %wi101 = load i64, ptr %wi, align 8, !dbg !123, !tbaa !10
  %add102 = add i64 %wi101, 1, !dbg !123
  store i64 %add102, ptr %wi, align 8, !dbg !123, !tbaa !10
  br label %while.cond47, !dbg !123
}

define i64 @rbe_validate_config(i64 %0) !dbg !124 {
entry:
  %config = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %config, align 8, !dbg !122
  %errors = alloca i64, align 8, !dbg !129
  %call = call i64 @List.new(), !dbg !129
  store i64 %call, ptr %errors, align 8, !dbg !129, !tbaa !10
    #dbg_declare(ptr %errors, !126, !DIExpression(), !130)
  %warnings = alloca i64, align 8, !dbg !131
  %call1 = call i64 @List.new(), !dbg !131
  store i64 %call1, ptr %warnings, align 8, !dbg !131, !tbaa !10
    #dbg_declare(ptr %warnings, !127, !DIExpression(), !132)
  %config2 = load i64, ptr %config, align 8, !dbg !131, !tbaa !10
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !131
  %max_workers = load i64, ptr %field, align 8, !dbg !131
  %le = icmp sle i64 %max_workers, 0, !dbg !131
  %le.i64 = zext i1 %le to i64, !dbg !131
  %cond = trunc i64 %le.i64 to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

then:                                             ; preds = %entry
  %errors3 = load i64, ptr %errors, align 8, !dbg !131, !tbaa !10
  %call4 = call i64 @List.push(i64 %errors3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !131
  br label %merge, !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !131
  %config5 = load i64, ptr %config, align 8, !dbg !131, !tbaa !10
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !131
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !131
  %max_retries = load i64, ptr %field7, align 8, !dbg !131
  %lt = icmp slt i64 %max_retries, 0, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond8, label %then9, label %else10, !dbg !131

then9:                                            ; preds = %merge
  %errors12 = load i64, ptr %errors, align 8, !dbg !131, !tbaa !10
  %call13 = call i64 @List.push(i64 %errors12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !131
  br label %merge11, !dbg !131

else10:                                           ; preds = %merge
  br label %merge11, !dbg !131

merge11:                                          ; preds = %else10, %then9
  %ifval14 = phi i64 [ %call13, %then9 ], [ 0, %else10 ], !dbg !131
  %config15 = load i64, ptr %config, align 8, !dbg !131, !tbaa !10
  %s.ptr16 = inttoptr i64 %config15 to ptr, !dbg !131
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !131
  %timeout_secs = load i64, ptr %field17, align 8, !dbg !131
  %le18 = icmp sle i64 %timeout_secs, 0, !dbg !131
  %le.i6419 = zext i1 %le18 to i64, !dbg !131
  %cond20 = trunc i64 %le.i6419 to i1, !dbg !131
  br i1 %cond20, label %then21, label %else22, !dbg !131

then21:                                           ; preds = %merge11
  %errors24 = load i64, ptr %errors, align 8, !dbg !131, !tbaa !10
  %call25 = call i64 @List.push(i64 %errors24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !131
  br label %merge23, !dbg !131

else22:                                           ; preds = %merge11
  br label %merge23, !dbg !131

merge23:                                          ; preds = %else22, %then21
  %ifval26 = phi i64 [ %call25, %then21 ], [ 0, %else22 ], !dbg !131
  %config27 = load i64, ptr %config, align 8, !dbg !131, !tbaa !10
  %s.ptr28 = inttoptr i64 %config27 to ptr, !dbg !131
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !131
  %heartbeat_interval = load i64, ptr %field29, align 8, !dbg !131
  %le30 = icmp sle i64 %heartbeat_interval, 0, !dbg !131
  %le.i6431 = zext i1 %le30 to i64, !dbg !131
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !131
  br i1 %cond32, label %then33, label %else34, !dbg !131

then33:                                           ; preds = %merge23
  %errors36 = load i64, ptr %errors, align 8, !dbg !131, !tbaa !10
  %call37 = call i64 @List.push(i64 %errors36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !131
  br label %merge35, !dbg !131

else34:                                           ; preds = %merge23
  br label %merge35, !dbg !131

merge35:                                          ; preds = %else34, %then33
  %ifval38 = phi i64 [ %call37, %then33 ], [ 0, %else34 ], !dbg !131
  %config39 = load i64, ptr %config, align 8, !dbg !131, !tbaa !10
  %s.ptr40 = inttoptr i64 %config39 to ptr, !dbg !131
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !131
  %artifact_cache_dir = load i64, ptr %field41, align 8, !dbg !131
  %call42 = call i64 @len(i64 %artifact_cache_dir), !dbg !131
  %eq = icmp eq i64 %call42, 0, !dbg !131
  %eq.i64 = zext i1 %eq to i64, !dbg !131
  %cond43 = trunc i64 %eq.i64 to i1, !dbg !131
  br i1 %cond43, label %then44, label %else45, !dbg !131

then44:                                           ; preds = %merge35
  %errors47 = load i64, ptr %errors, align 8, !dbg !131, !tbaa !10
  %call48 = call i64 @List.push(i64 %errors47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !131
  br label %merge46, !dbg !131

else45:                                           ; preds = %merge35
  br label %merge46, !dbg !131

merge46:                                          ; preds = %else45, %then44
  %ifval49 = phi i64 [ %call48, %then44 ], [ 0, %else45 ], !dbg !131
  %config50 = load i64, ptr %config, align 8, !dbg !131, !tbaa !10
  %s.ptr51 = inttoptr i64 %config50 to ptr, !dbg !131
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !131
  %max_workers53 = load i64, ptr %field52, align 8, !dbg !131
  %gt = icmp sgt i64 %max_workers53, 256, !dbg !131
  %gt.i64 = zext i1 %gt to i64, !dbg !131
  %cond54 = trunc i64 %gt.i64 to i1, !dbg !131
  br i1 %cond54, label %then55, label %else56, !dbg !131

then55:                                           ; preds = %merge46
  %warnings58 = load i64, ptr %warnings, align 8, !dbg !131, !tbaa !10
  %call59 = call i64 @List.push(i64 %warnings58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !131
  br label %merge57, !dbg !131

else56:                                           ; preds = %merge46
  br label %merge57, !dbg !131

merge57:                                          ; preds = %else56, %then55
  %ifval60 = phi i64 [ %call59, %then55 ], [ 0, %else56 ], !dbg !131
  %config61 = load i64, ptr %config, align 8, !dbg !131, !tbaa !10
  %s.ptr62 = inttoptr i64 %config61 to ptr, !dbg !131
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !131
  %timeout_secs64 = load i64, ptr %field63, align 8, !dbg !131
  %gt65 = icmp sgt i64 %timeout_secs64, 3600, !dbg !131
  %gt.i6466 = zext i1 %gt65 to i64, !dbg !131
  %cond67 = trunc i64 %gt.i6466 to i1, !dbg !131
  br i1 %cond67, label %then68, label %else69, !dbg !131

then68:                                           ; preds = %merge57
  %warnings71 = load i64, ptr %warnings, align 8, !dbg !131, !tbaa !10
  %call72 = call i64 @List.push(i64 %warnings71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !131
  br label %merge70, !dbg !131

else69:                                           ; preds = %merge57
  br label %merge70, !dbg !131

merge70:                                          ; preds = %else69, %then68
  %ifval73 = phi i64 [ %call72, %then68 ], [ 0, %else69 ], !dbg !131
  %is_valid = alloca i64, align 8, !dbg !133
  store i64 1, ptr %is_valid, align 8, !dbg !133, !tbaa !10
    #dbg_declare(ptr %is_valid, !128, !DIExpression(), !134)
  %errors74 = load i64, ptr %errors, align 8, !dbg !133, !tbaa !10
  %call75 = call i64 @List.len(i64 %errors74), !dbg !133
  %gt76 = icmp sgt i64 %call75, 0, !dbg !133
  %gt.i6477 = zext i1 %gt76 to i64, !dbg !133
  %cond78 = trunc i64 %gt.i6477 to i1, !dbg !133
  br i1 %cond78, label %then79, label %else80, !dbg !133

then79:                                           ; preds = %merge70
  store i64 0, ptr %is_valid, align 8, !dbg !135, !tbaa !10
  br label %merge81, !dbg !135

else80:                                           ; preds = %merge70
  br label %merge81, !dbg !135

merge81:                                          ; preds = %else80, %then79
  %ifval82 = phi i64 [ 0, %then79 ], [ 0, %else80 ], !dbg !135
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !136
  %is_valid83 = load i64, ptr %is_valid, align 8, !dbg !136, !tbaa !10
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !136
  store i64 %is_valid83, ptr %field84, align 8, !dbg !136
  %errors85 = load i64, ptr %errors, align 8, !dbg !136, !tbaa !10
  %call86 = call i64 @List.len(i64 %errors85), !dbg !136
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !136
  store i64 %call86, ptr %field87, align 8, !dbg !136
  %errors88 = load i64, ptr %errors, align 8, !dbg !136, !tbaa !10
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !136
  store i64 %errors88, ptr %field89, align 8, !dbg !136
  %warnings90 = load i64, ptr %warnings, align 8, !dbg !136, !tbaa !10
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !136
  store i64 %warnings90, ptr %field91, align 8, !dbg !136
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !136
  ret i64 %struct.i64, !dbg !136
}

define i64 @rbe_validate_cluster(i64 %0) !dbg !137 {
entry:
  %cluster = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %cluster, align 8, !dbg !136
  %errors = alloca i64, align 8, !dbg !147
  %call = call i64 @List.new(), !dbg !147
  store i64 %call, ptr %errors, align 8, !dbg !147, !tbaa !10
    #dbg_declare(ptr %errors, !139, !DIExpression(), !148)
  %warnings = alloca i64, align 8, !dbg !149
  %call1 = call i64 @List.new(), !dbg !149
  store i64 %call1, ptr %warnings, align 8, !dbg !149, !tbaa !10
    #dbg_declare(ptr %warnings, !140, !DIExpression(), !150)
  %cluster2 = load i64, ptr %cluster, align 8, !dbg !151, !tbaa !10
  %s.ptr = inttoptr i64 %cluster2 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !151
  %config = load i64, ptr %field, align 8, !dbg !151
  %call3 = call i64 @rbe_validate_config(i64 %config), !dbg !151
  %cfg_v = alloca i64, align 8, !dbg !151
  store i64 %call3, ptr %cfg_v, align 8, !dbg !151
    #dbg_declare(ptr %cfg_v, !141, !DIExpression(), !152)
  %ei = alloca i64, align 8, !dbg !153
  store i64 0, ptr %ei, align 8, !dbg !153, !tbaa !10
    #dbg_declare(ptr %ei, !142, !DIExpression(), !154)
  br label %while.cond, !dbg !155

while.cond:                                       ; preds = %while.body, %entry
  %ei4 = load i64, ptr %ei, align 8, !dbg !155, !tbaa !10
  %s.ptr5 = inttoptr i64 %call3 to ptr, !dbg !155
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !155
  %errors7 = load i64, ptr %field6, align 8, !dbg !155
  %call8 = call i64 @List.len(i64 %errors7), !dbg !155
  %lt = icmp slt i64 %ei4, %call8, !dbg !155
  %lt.i64 = zext i1 %lt to i64, !dbg !155
  %cond = trunc i64 %lt.i64 to i1, !dbg !155
  br i1 %cond, label %while.body, label %while.end, !dbg !155

while.body:                                       ; preds = %while.cond
  %errors9 = load i64, ptr %errors, align 8, !dbg !155, !tbaa !10
  %s.ptr10 = inttoptr i64 %call3 to ptr, !dbg !155
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !155
  %errors12 = load i64, ptr %field11, align 8, !dbg !155
  %ei13 = load i64, ptr %ei, align 8, !dbg !155, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %errors12, i64 %ei13), !dbg !155
  %call14 = call i64 @List.push(i64 %errors9, i64 %tget), !dbg !155
  %ei15 = load i64, ptr %ei, align 8, !dbg !156, !tbaa !10
  %add = add i64 %ei15, 1, !dbg !156
  store i64 %add, ptr %ei, align 8, !dbg !156, !tbaa !10
  br label %while.cond, !dbg !156

while.end:                                        ; preds = %while.cond
  %wi = alloca i64, align 8, !dbg !157
  store i64 0, ptr %wi, align 8, !dbg !157, !tbaa !10
    #dbg_declare(ptr %wi, !143, !DIExpression(), !158)
  br label %while.cond16, !dbg !159

while.cond16:                                     ; preds = %while.body17, %while.end
  %wi19 = load i64, ptr %wi, align 8, !dbg !159, !tbaa !10
  %s.ptr20 = inttoptr i64 %call3 to ptr, !dbg !159
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !159
  %warnings22 = load i64, ptr %field21, align 8, !dbg !159
  %call23 = call i64 @List.len(i64 %warnings22), !dbg !159
  %lt24 = icmp slt i64 %wi19, %call23, !dbg !159
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !159
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !159
  br i1 %cond26, label %while.body17, label %while.end18, !dbg !159

while.body17:                                     ; preds = %while.cond16
  %warnings27 = load i64, ptr %warnings, align 8, !dbg !159, !tbaa !10
  %s.ptr28 = inttoptr i64 %call3 to ptr, !dbg !159
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !159
  %warnings30 = load i64, ptr %field29, align 8, !dbg !159
  %wi31 = load i64, ptr %wi, align 8, !dbg !159, !tbaa !10
  %tget32 = call i64 @__typed_list_get_8(i64 %warnings30, i64 %wi31), !dbg !159
  %call33 = call i64 @List.push(i64 %warnings27, i64 %tget32), !dbg !159
  %wi34 = load i64, ptr %wi, align 8, !dbg !160, !tbaa !10
  %add35 = add i64 %wi34, 1, !dbg !160
  store i64 %add35, ptr %wi, align 8, !dbg !160, !tbaa !10
  br label %while.cond16, !dbg !160

while.end18:                                      ; preds = %while.cond16
  %cluster36 = load i64, ptr %cluster, align 8, !dbg !160, !tbaa !10
  %s.ptr37 = inttoptr i64 %cluster36 to ptr, !dbg !160
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !160
  %workers = load i64, ptr %field38, align 8, !dbg !160
  %call39 = call i64 @List.len(i64 %workers), !dbg !160
  %eq = icmp eq i64 %call39, 0, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond40 = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond40, label %then, label %else, !dbg !160

then:                                             ; preds = %while.end18
  %errors41 = load i64, ptr %errors, align 8, !dbg !160, !tbaa !10
  %call42 = call i64 @List.push(i64 %errors41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !160
  br label %merge, !dbg !160

else:                                             ; preds = %while.end18
  br label %merge, !dbg !160

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call42, %then ], [ 0, %else ], !dbg !160
  %di = alloca i64, align 8, !dbg !161
  store i64 0, ptr %di, align 8, !dbg !161, !tbaa !10
    #dbg_declare(ptr %di, !144, !DIExpression(), !162)
  br label %while.cond43, !dbg !163

while.cond43:                                     ; preds = %while.end59, %merge
  %di46 = load i64, ptr %di, align 8, !dbg !163, !tbaa !10
  %cluster47 = load i64, ptr %cluster, align 8, !dbg !163, !tbaa !10
  %s.ptr48 = inttoptr i64 %cluster47 to ptr, !dbg !163
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !163
  %workers50 = load i64, ptr %field49, align 8, !dbg !163
  %call51 = call i64 @List.len(i64 %workers50), !dbg !163
  %lt52 = icmp slt i64 %di46, %call51, !dbg !163
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !163
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !163
  br i1 %cond54, label %while.body44, label %while.end45, !dbg !163

while.body44:                                     ; preds = %while.cond43
  %dj = alloca i64, align 8, !dbg !164
  %di55 = load i64, ptr %di, align 8, !dbg !164, !tbaa !10
  %add56 = add i64 %di55, 1, !dbg !164
  store i64 %add56, ptr %dj, align 8, !dbg !164, !tbaa !10
    #dbg_declare(ptr %dj, !145, !DIExpression(), !165)
  br label %while.cond57, !dbg !166

while.end45:                                      ; preds = %while.cond43
  %cluster97 = load i64, ptr %cluster, align 8, !dbg !167, !tbaa !10
  %s.ptr98 = inttoptr i64 %cluster97 to ptr, !dbg !167
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 0, !dbg !167
  %workers100 = load i64, ptr %field99, align 8, !dbg !167
  %call101 = call i64 @List.len(i64 %workers100), !dbg !167
  %cluster102 = load i64, ptr %cluster, align 8, !dbg !167, !tbaa !10
  %s.ptr103 = inttoptr i64 %cluster102 to ptr, !dbg !167
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 2, !dbg !167
  %config105 = load i64, ptr %field104, align 8, !dbg !167
  %s.ptr106 = inttoptr i64 %config105 to ptr, !dbg !167
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 0, !dbg !167
  %max_workers = load i64, ptr %field107, align 8, !dbg !167
  %gt = icmp sgt i64 %call101, %max_workers, !dbg !167
  %gt.i64 = zext i1 %gt to i64, !dbg !167
  %cond108 = trunc i64 %gt.i64 to i1, !dbg !167
  br i1 %cond108, label %then109, label %else110, !dbg !167

while.cond57:                                     ; preds = %merge89, %while.body44
  %dj60 = load i64, ptr %dj, align 8, !dbg !166, !tbaa !10
  %cluster61 = load i64, ptr %cluster, align 8, !dbg !166, !tbaa !10
  %s.ptr62 = inttoptr i64 %cluster61 to ptr, !dbg !166
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !166
  %workers64 = load i64, ptr %field63, align 8, !dbg !166
  %call65 = call i64 @List.len(i64 %workers64), !dbg !166
  %lt66 = icmp slt i64 %dj60, %call65, !dbg !166
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !166
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !166
  br i1 %cond68, label %while.body58, label %while.end59, !dbg !166

while.body58:                                     ; preds = %while.cond57
  %cluster69 = load i64, ptr %cluster, align 8, !dbg !166, !tbaa !10
  %s.ptr70 = inttoptr i64 %cluster69 to ptr, !dbg !166
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 0, !dbg !166
  %workers72 = load i64, ptr %field71, align 8, !dbg !166
  %di73 = load i64, ptr %di, align 8, !dbg !166, !tbaa !10
  %tget74 = call i64 @__typed_list_get_8(i64 %workers72, i64 %di73), !dbg !166
  %s.ptr75 = inttoptr i64 %tget74 to ptr, !dbg !166
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 0, !dbg !166
  %id = load i64, ptr %field76, align 8, !dbg !166
  %cluster77 = load i64, ptr %cluster, align 8, !dbg !166, !tbaa !10
  %s.ptr78 = inttoptr i64 %cluster77 to ptr, !dbg !166
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 0, !dbg !166
  %workers80 = load i64, ptr %field79, align 8, !dbg !166
  %dj81 = load i64, ptr %dj, align 8, !dbg !166, !tbaa !10
  %tget82 = call i64 @__typed_list_get_8(i64 %workers80, i64 %dj81), !dbg !166
  %s.ptr83 = inttoptr i64 %tget82 to ptr, !dbg !166
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 0, !dbg !166
  %id85 = load i64, ptr %field84, align 8, !dbg !166
  %streq = call i64 @str_eq(i64 %id, i64 %id85), !dbg !166
  %cond86 = trunc i64 %streq to i1, !dbg !166
  br i1 %cond86, label %then87, label %else88, !dbg !166

while.end59:                                      ; preds = %while.cond57
  %di95 = load i64, ptr %di, align 8, !dbg !167, !tbaa !10
  %add96 = add i64 %di95, 1, !dbg !167
  store i64 %add96, ptr %di, align 8, !dbg !167, !tbaa !10
  br label %while.cond43, !dbg !167

then87:                                           ; preds = %while.body58
  %errors90 = load i64, ptr %errors, align 8, !dbg !166, !tbaa !10
  %call91 = call i64 @List.push(i64 %errors90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !166
  br label %merge89, !dbg !166

else88:                                           ; preds = %while.body58
  br label %merge89, !dbg !166

merge89:                                          ; preds = %else88, %then87
  %ifval92 = phi i64 [ %call91, %then87 ], [ 0, %else88 ], !dbg !166
  %dj93 = load i64, ptr %dj, align 8, !dbg !168, !tbaa !10
  %add94 = add i64 %dj93, 1, !dbg !168
  store i64 %add94, ptr %dj, align 8, !dbg !168, !tbaa !10
  br label %while.cond57, !dbg !168

then109:                                          ; preds = %while.end45
  %warnings112 = load i64, ptr %warnings, align 8, !dbg !167, !tbaa !10
  %call113 = call i64 @List.push(i64 %warnings112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !167
  br label %merge111, !dbg !167

else110:                                          ; preds = %while.end45
  br label %merge111, !dbg !167

merge111:                                         ; preds = %else110, %then109
  %ifval114 = phi i64 [ %call113, %then109 ], [ 0, %else110 ], !dbg !167
  %is_valid = alloca i64, align 8, !dbg !169
  store i64 1, ptr %is_valid, align 8, !dbg !169, !tbaa !10
    #dbg_declare(ptr %is_valid, !146, !DIExpression(), !170)
  %errors115 = load i64, ptr %errors, align 8, !dbg !169, !tbaa !10
  %call116 = call i64 @List.len(i64 %errors115), !dbg !169
  %gt117 = icmp sgt i64 %call116, 0, !dbg !169
  %gt.i64118 = zext i1 %gt117 to i64, !dbg !169
  %cond119 = trunc i64 %gt.i64118 to i1, !dbg !169
  br i1 %cond119, label %then120, label %else121, !dbg !169

then120:                                          ; preds = %merge111
  store i64 0, ptr %is_valid, align 8, !dbg !171, !tbaa !10
  br label %merge122, !dbg !171

else121:                                          ; preds = %merge111
  br label %merge122, !dbg !171

merge122:                                         ; preds = %else121, %then120
  %ifval123 = phi i64 [ 0, %then120 ], [ 0, %else121 ], !dbg !171
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !172
  %is_valid124 = load i64, ptr %is_valid, align 8, !dbg !172, !tbaa !10
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !172
  store i64 %is_valid124, ptr %field125, align 8, !dbg !172
  %errors126 = load i64, ptr %errors, align 8, !dbg !172, !tbaa !10
  %call127 = call i64 @List.len(i64 %errors126), !dbg !172
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !172
  store i64 %call127, ptr %field128, align 8, !dbg !172
  %errors129 = load i64, ptr %errors, align 8, !dbg !172, !tbaa !10
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !172
  store i64 %errors129, ptr %field130, align 8, !dbg !172
  %warnings131 = load i64, ptr %warnings, align 8, !dbg !172, !tbaa !10
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !172
  store i64 %warnings131, ptr %field132, align 8, !dbg !172
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !172
  ret i64 %struct.i64, !dbg !172
}

declare i64 @str_eq(i64, i64)

define i64 @rbe_validation_ok(i64 %0) !dbg !173 {
entry:
  %v = alloca i64, align 8, !dbg !172
  store i64 %0, ptr %v, align 8, !dbg !172
  %v1 = load i64, ptr %v, align 8, !dbg !174, !tbaa !10
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !174
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !174
  %valid = load i64, ptr %field, align 8, !dbg !174
  ret i64 %valid, !dbg !174
}

define i64 @rbe_validation_first_error(i64 %0) !dbg !175 {
entry:
  %v = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %v, align 8, !dbg !174
  %v1 = load i64, ptr %v, align 8, !dbg !178, !tbaa !10
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !178
  %errors = load i64, ptr %field, align 8, !dbg !178
  %errs = alloca i64, align 8, !dbg !178
  store i64 %errors, ptr %errs, align 8, !dbg !178
    #dbg_declare(ptr %errs, !177, !DIExpression(), !179)
  %tlen = call i64 @__typed_list_len(i64 %errors), !dbg !178
  %eq = icmp eq i64 %tlen, 0, !dbg !178
  %eq.i64 = zext i1 %eq to i64, !dbg !178
  %cond = trunc i64 %eq.i64 to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !180

else:                                             ; preds = %entry
  br label %merge, !dbg !180

merge:                                            ; preds = %else
  %tget = call i64 @__typed_list_get_8(i64 %errors, i64 0), !dbg !181
  ret i64 %tget, !dbg !181
}

declare i64 @__typed_list_len(i64)

define i64 @rbe_compute_success_rate(i64 %0) !dbg !182 {
entry:
  %stats = alloca i64, align 8, !dbg !181
  store i64 %0, ptr %stats, align 8, !dbg !181
  %stats1 = load i64, ptr %stats, align 8, !dbg !181, !tbaa !10
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !181
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !181
  %total_jobs = load i64, ptr %field, align 8, !dbg !181
  %eq = icmp eq i64 %total_jobs, 0, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

then:                                             ; preds = %entry
  ret i64 0, !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %stats2 = load i64, ptr %stats, align 8, !dbg !184, !tbaa !10
  %s.ptr3 = inttoptr i64 %stats2 to ptr, !dbg !184
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !184
  %completed_jobs = load i64, ptr %field4, align 8, !dbg !184
  %stats5 = load i64, ptr %stats, align 8, !dbg !184, !tbaa !10
  %s.ptr6 = inttoptr i64 %stats5 to ptr, !dbg !184
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !184
  %total_jobs8 = load i64, ptr %field7, align 8, !dbg !184
  %div = sdiv i64 %completed_jobs, %total_jobs8, !dbg !184
  %mul = mul i64 %div, 100, !dbg !184
  %stats9 = load i64, ptr %stats, align 8, !dbg !184, !tbaa !10
  %s.ptr10 = inttoptr i64 %stats9 to ptr, !dbg !184
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !184
  %completed_jobs12 = load i64, ptr %field11, align 8, !dbg !184
  %stats13 = load i64, ptr %stats, align 8, !dbg !184, !tbaa !10
  %s.ptr14 = inttoptr i64 %stats13 to ptr, !dbg !184
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !184
  %total_jobs16 = load i64, ptr %field15, align 8, !dbg !184
  %rem = srem i64 %completed_jobs12, %total_jobs16, !dbg !184
  %mul17 = mul i64 %rem, 100, !dbg !184
  %stats18 = load i64, ptr %stats, align 8, !dbg !184, !tbaa !10
  %s.ptr19 = inttoptr i64 %stats18 to ptr, !dbg !184
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !184
  %total_jobs21 = load i64, ptr %field20, align 8, !dbg !184
  %div22 = sdiv i64 %mul17, %total_jobs21, !dbg !184
  %add = add i64 %mul, %div22, !dbg !184
  ret i64 %add, !dbg !184
}

define i64 @rbe_format_stats_text(i64 %0) !dbg !185 {
entry:
  %stats = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %stats, align 8, !dbg !184
  %out = alloca i64, align 8, !dbg !189
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !189, !tbaa !10
    #dbg_declare(ptr %out, !187, !DIExpression(), !190)
  %out1 = load i64, ptr %out, align 8, !dbg !191, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !191
  %stats2 = load i64, ptr %stats, align 8, !dbg !191, !tbaa !10
  %s.ptr = inttoptr i64 %stats2 to ptr, !dbg !191
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !191
  %total_jobs = load i64, ptr %field, align 8, !dbg !191
  %istr = call i64 @__vela_i64_to_string(i64 %total_jobs), !dbg !191
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !191
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !191
  store i64 %concat4, ptr %out, align 8, !dbg !191, !tbaa !10
  %out5 = load i64, ptr %out, align 8, !dbg !192, !tbaa !10
  %concat6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !192
  %stats7 = load i64, ptr %stats, align 8, !dbg !192, !tbaa !10
  %s.ptr8 = inttoptr i64 %stats7 to ptr, !dbg !192
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !192
  %completed_jobs = load i64, ptr %field9, align 8, !dbg !192
  %istr10 = call i64 @__vela_i64_to_string(i64 %completed_jobs), !dbg !192
  %concat11 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr10), !dbg !192
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !192
  store i64 %concat12, ptr %out, align 8, !dbg !192, !tbaa !10
  %out13 = load i64, ptr %out, align 8, !dbg !193, !tbaa !10
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !193
  %stats15 = load i64, ptr %stats, align 8, !dbg !193, !tbaa !10
  %s.ptr16 = inttoptr i64 %stats15 to ptr, !dbg !193
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !193
  %failed_jobs = load i64, ptr %field17, align 8, !dbg !193
  %istr18 = call i64 @__vela_i64_to_string(i64 %failed_jobs), !dbg !193
  %concat19 = call i64 @__vela_string_concat(i64 %concat14, i64 %istr18), !dbg !193
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !193
  store i64 %concat20, ptr %out, align 8, !dbg !193, !tbaa !10
  %out21 = load i64, ptr %out, align 8, !dbg !194, !tbaa !10
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !194
  %stats23 = load i64, ptr %stats, align 8, !dbg !194, !tbaa !10
  %s.ptr24 = inttoptr i64 %stats23 to ptr, !dbg !194
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !194
  %retried_jobs = load i64, ptr %field25, align 8, !dbg !194
  %istr26 = call i64 @__vela_i64_to_string(i64 %retried_jobs), !dbg !194
  %concat27 = call i64 @__vela_string_concat(i64 %concat22, i64 %istr26), !dbg !194
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !194
  store i64 %concat28, ptr %out, align 8, !dbg !194, !tbaa !10
  %out29 = load i64, ptr %out, align 8, !dbg !195, !tbaa !10
  %concat30 = call i64 @__vela_string_concat(i64 %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !195
  %stats31 = load i64, ptr %stats, align 8, !dbg !195, !tbaa !10
  %s.ptr32 = inttoptr i64 %stats31 to ptr, !dbg !195
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 4, !dbg !195
  %total_build_time = load i64, ptr %field33, align 8, !dbg !195
  %istr34 = call i64 @__vela_i64_to_string(i64 %total_build_time), !dbg !195
  %concat35 = call i64 @__vela_string_concat(i64 %concat30, i64 %istr34), !dbg !195
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !195
  store i64 %concat36, ptr %out, align 8, !dbg !195, !tbaa !10
  %stats37 = load i64, ptr %stats, align 8, !dbg !196, !tbaa !10
  %call = call i64 @rbe_compute_success_rate(i64 %stats37), !dbg !196
  %rate = alloca i64, align 8, !dbg !196
  store i64 %call, ptr %rate, align 8, !dbg !196
    #dbg_declare(ptr %rate, !188, !DIExpression(), !197)
  %out38 = load i64, ptr %out, align 8, !dbg !198, !tbaa !10
  %concat39 = call i64 @__vela_string_concat(i64 %out38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !198
  %istr40 = call i64 @__vela_i64_to_string(i64 %call), !dbg !198
  %concat41 = call i64 @__vela_string_concat(i64 %concat39, i64 %istr40), !dbg !198
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !198
  store i64 %concat42, ptr %out, align 8, !dbg !198, !tbaa !10
  %out43 = load i64, ptr %out, align 8, !dbg !199, !tbaa !10
  ret i64 %out43, !dbg !199
}

declare i64 @__vela_i64_to_string(i64)

define i64 @rbe_format_stats_json(i64 %0) !dbg !200 {
entry:
  %stats = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %stats, align 8, !dbg !199
  %lb = alloca i64, align 8, !dbg !207
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !207
    #dbg_declare(ptr %lb, !202, !DIExpression(), !208)
  %rb = alloca i64, align 8, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !209
    #dbg_declare(ptr %rb, !203, !DIExpression(), !210)
  %q = alloca i64, align 8, !dbg !211
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !211
    #dbg_declare(ptr %q, !204, !DIExpression(), !212)
  %stats1 = load i64, ptr %stats, align 8, !dbg !213, !tbaa !10
  %call = call i64 @rbe_compute_success_rate(i64 %stats1), !dbg !213
  %rate = alloca i64, align 8, !dbg !213
  store i64 %call, ptr %rate, align 8, !dbg !213
    #dbg_declare(ptr %rate, !205, !DIExpression(), !214)
  %out = alloca i64, align 8, !dbg !215
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !215
  store i64 %concat, ptr %out, align 8, !dbg !215, !tbaa !10
    #dbg_declare(ptr %out, !206, !DIExpression(), !216)
  %out2 = load i64, ptr %out, align 8, !dbg !217, !tbaa !10
  %istr = call i64 @__vela_i64_to_string(i64 %out2), !dbg !217
  %concat3 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !217
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !217
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !217
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !217
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !217
  %stats8 = load i64, ptr %stats, align 8, !dbg !217, !tbaa !10
  %s.ptr = inttoptr i64 %stats8 to ptr, !dbg !217
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !217
  %total_jobs = load i64, ptr %field, align 8, !dbg !217
  %istr9 = call i64 @__vela_i64_to_string(i64 %total_jobs), !dbg !217
  %concat10 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr9), !dbg !217
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !217
  store i64 %concat11, ptr %out, align 8, !dbg !217, !tbaa !10
  %out12 = load i64, ptr %out, align 8, !dbg !218, !tbaa !10
  %istr13 = call i64 @__vela_i64_to_string(i64 %out12), !dbg !218
  %concat14 = call i64 @__vela_string_concat(i64 %istr13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !218
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !218
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !218
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !218
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !218
  %stats19 = load i64, ptr %stats, align 8, !dbg !218, !tbaa !10
  %s.ptr20 = inttoptr i64 %stats19 to ptr, !dbg !218
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !218
  %completed_jobs = load i64, ptr %field21, align 8, !dbg !218
  %istr22 = call i64 @__vela_i64_to_string(i64 %completed_jobs), !dbg !218
  %concat23 = call i64 @__vela_string_concat(i64 %concat18, i64 %istr22), !dbg !218
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !218
  store i64 %concat24, ptr %out, align 8, !dbg !218, !tbaa !10
  %out25 = load i64, ptr %out, align 8, !dbg !219, !tbaa !10
  %istr26 = call i64 @__vela_i64_to_string(i64 %out25), !dbg !219
  %concat27 = call i64 @__vela_string_concat(i64 %istr26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !219
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !219
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !219
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !219
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !219
  %stats32 = load i64, ptr %stats, align 8, !dbg !219, !tbaa !10
  %s.ptr33 = inttoptr i64 %stats32 to ptr, !dbg !219
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !219
  %failed_jobs = load i64, ptr %field34, align 8, !dbg !219
  %istr35 = call i64 @__vela_i64_to_string(i64 %failed_jobs), !dbg !219
  %concat36 = call i64 @__vela_string_concat(i64 %concat31, i64 %istr35), !dbg !219
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !219
  store i64 %concat37, ptr %out, align 8, !dbg !219, !tbaa !10
  %out38 = load i64, ptr %out, align 8, !dbg !220, !tbaa !10
  %istr39 = call i64 @__vela_i64_to_string(i64 %out38), !dbg !220
  %concat40 = call i64 @__vela_string_concat(i64 %istr39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !220
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !220
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !220
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !220
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !220
  %stats45 = load i64, ptr %stats, align 8, !dbg !220, !tbaa !10
  %s.ptr46 = inttoptr i64 %stats45 to ptr, !dbg !220
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !220
  %retried_jobs = load i64, ptr %field47, align 8, !dbg !220
  %istr48 = call i64 @__vela_i64_to_string(i64 %retried_jobs), !dbg !220
  %concat49 = call i64 @__vela_string_concat(i64 %concat44, i64 %istr48), !dbg !220
  %concat50 = call i64 @__vela_string_concat(i64 %concat49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !220
  store i64 %concat50, ptr %out, align 8, !dbg !220, !tbaa !10
  %out51 = load i64, ptr %out, align 8, !dbg !221, !tbaa !10
  %istr52 = call i64 @__vela_i64_to_string(i64 %out51), !dbg !221
  %concat53 = call i64 @__vela_string_concat(i64 %istr52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !221
  %concat54 = call i64 @__vela_string_concat(i64 %concat53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !221
  %concat55 = call i64 @__vela_string_concat(i64 %concat54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !221
  %concat56 = call i64 @__vela_string_concat(i64 %concat55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !221
  %concat57 = call i64 @__vela_string_concat(i64 %concat56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !221
  %stats58 = load i64, ptr %stats, align 8, !dbg !221, !tbaa !10
  %s.ptr59 = inttoptr i64 %stats58 to ptr, !dbg !221
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 4, !dbg !221
  %total_build_time = load i64, ptr %field60, align 8, !dbg !221
  %istr61 = call i64 @__vela_i64_to_string(i64 %total_build_time), !dbg !221
  %concat62 = call i64 @__vela_string_concat(i64 %concat57, i64 %istr61), !dbg !221
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !221
  store i64 %concat63, ptr %out, align 8, !dbg !221, !tbaa !10
  %out64 = load i64, ptr %out, align 8, !dbg !222, !tbaa !10
  %istr65 = call i64 @__vela_i64_to_string(i64 %out64), !dbg !222
  %concat66 = call i64 @__vela_string_concat(i64 %istr65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !222
  %concat67 = call i64 @__vela_string_concat(i64 %concat66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !222
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !222
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !222
  %concat70 = call i64 @__vela_string_concat(i64 %concat69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !222
  %istr71 = call i64 @__vela_i64_to_string(i64 %call), !dbg !222
  %concat72 = call i64 @__vela_string_concat(i64 %concat70, i64 %istr71), !dbg !222
  %concat73 = call i64 @__vela_string_concat(i64 %concat72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !222
  store i64 %concat73, ptr %out, align 8, !dbg !222, !tbaa !10
  %out74 = load i64, ptr %out, align 8, !dbg !223, !tbaa !10
  %istr75 = call i64 @__vela_i64_to_string(i64 %out74), !dbg !223
  %concat76 = call i64 @__vela_string_concat(i64 %istr75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !223
  store i64 %concat76, ptr %out, align 8, !dbg !223, !tbaa !10
  %out77 = load i64, ptr %out, align 8, !dbg !224, !tbaa !10
  ret i64 %out77, !dbg !224
}

define i64 @rbe_format_cluster_text(i64 %0) !dbg !225 {
entry:
  %cluster = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %cluster, align 8, !dbg !224
  %out = alloca i64, align 8, !dbg !234
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !234, !tbaa !10
    #dbg_declare(ptr %out, !227, !DIExpression(), !235)
  %out1 = load i64, ptr %out, align 8, !dbg !236, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !236
  %cluster2 = load i64, ptr %cluster, align 8, !dbg !236, !tbaa !10
  %s.ptr = inttoptr i64 %cluster2 to ptr, !dbg !236
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !236
  %workers = load i64, ptr %field, align 8, !dbg !236
  %call = call i64 @List.len(i64 %workers), !dbg !236
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !236
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !236
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !236
  store i64 %concat4, ptr %out, align 8, !dbg !236, !tbaa !10
  %out5 = load i64, ptr %out, align 8, !dbg !237, !tbaa !10
  %concat6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !237
  %cluster7 = load i64, ptr %cluster, align 8, !dbg !237, !tbaa !10
  %s.ptr8 = inttoptr i64 %cluster7 to ptr, !dbg !237
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !237
  %jobs = load i64, ptr %field9, align 8, !dbg !237
  %call10 = call i64 @List.len(i64 %jobs), !dbg !237
  %istr11 = call i64 @__vela_i64_to_string(i64 %call10), !dbg !237
  %concat12 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr11), !dbg !237
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !237
  store i64 %concat13, ptr %out, align 8, !dbg !237, !tbaa !10
  %i = alloca i64, align 8, !dbg !238
  store i64 0, ptr %i, align 8, !dbg !238, !tbaa !10
    #dbg_declare(ptr %i, !228, !DIExpression(), !239)
  br label %while.cond, !dbg !240

while.cond:                                       ; preds = %while.body, %entry
  %i14 = load i64, ptr %i, align 8, !dbg !240, !tbaa !10
  %cluster15 = load i64, ptr %cluster, align 8, !dbg !240, !tbaa !10
  %s.ptr16 = inttoptr i64 %cluster15 to ptr, !dbg !240
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !240
  %workers18 = load i64, ptr %field17, align 8, !dbg !240
  %call19 = call i64 @List.len(i64 %workers18), !dbg !240
  %lt = icmp slt i64 %i14, %call19, !dbg !240
  %lt.i64 = zext i1 %lt to i64, !dbg !240
  %cond = trunc i64 %lt.i64 to i1, !dbg !240
  br i1 %cond, label %while.body, label %while.end, !dbg !240

while.body:                                       ; preds = %while.cond
  %cluster20 = load i64, ptr %cluster, align 8, !dbg !241, !tbaa !10
  %s.ptr21 = inttoptr i64 %cluster20 to ptr, !dbg !241
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !241
  %workers23 = load i64, ptr %field22, align 8, !dbg !241
  %i24 = load i64, ptr %i, align 8, !dbg !241, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %workers23, i64 %i24), !dbg !241
  %w = alloca i64, align 8, !dbg !241
  store i64 %tget, ptr %w, align 8, !dbg !241
    #dbg_declare(ptr %w, !229, !DIExpression(), !242)
  %s.ptr25 = inttoptr i64 %tget to ptr, !dbg !243
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !243
  %status = load i64, ptr %field26, align 8, !dbg !243
  %call27 = call i64 @rbe_worker_status_name(i64 %status), !dbg !243
  %st = alloca i64, align 8, !dbg !243
  store i64 %call27, ptr %st, align 8, !dbg !243
    #dbg_declare(ptr %st, !230, !DIExpression(), !244)
  %out28 = load i64, ptr %out, align 8, !dbg !245, !tbaa !10
  %concat29 = call i64 @__vela_string_concat(i64 %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !245
  %s.ptr30 = inttoptr i64 %tget to ptr, !dbg !245
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !245
  %id = load i64, ptr %field31, align 8, !dbg !245
  %concat32 = call i64 @__vela_string_concat(i64 %concat29, i64 %id), !dbg !245
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !245
  %s.ptr34 = inttoptr i64 %tget to ptr, !dbg !245
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !245
  %address = load i64, ptr %field35, align 8, !dbg !245
  %concat36 = call i64 @__vela_string_concat(i64 %concat33, i64 %address), !dbg !245
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !245
  %concat38 = call i64 @__vela_string_concat(i64 %concat37, i64 %call27), !dbg !245
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !245
  %s.ptr40 = inttoptr i64 %tget to ptr, !dbg !245
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !245
  %current_load = load i64, ptr %field41, align 8, !dbg !245
  %istr42 = call i64 @__vela_i64_to_string(i64 %current_load), !dbg !245
  %concat43 = call i64 @__vela_string_concat(i64 %concat39, i64 %istr42), !dbg !245
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !245
  %s.ptr45 = inttoptr i64 %tget to ptr, !dbg !245
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !245
  %capacity = load i64, ptr %field46, align 8, !dbg !245
  %istr47 = call i64 @__vela_i64_to_string(i64 %capacity), !dbg !245
  %concat48 = call i64 @__vela_string_concat(i64 %concat44, i64 %istr47), !dbg !245
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !245
  store i64 %concat49, ptr %out, align 8, !dbg !245, !tbaa !10
  %i50 = load i64, ptr %i, align 8, !dbg !246, !tbaa !10
  %add = add i64 %i50, 1, !dbg !246
  store i64 %add, ptr %i, align 8, !dbg !246, !tbaa !10
  br label %while.cond, !dbg !246

while.end:                                        ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !247
  store i64 0, ptr %j, align 8, !dbg !247, !tbaa !10
    #dbg_declare(ptr %j, !231, !DIExpression(), !248)
  br label %while.cond51, !dbg !249

while.cond51:                                     ; preds = %while.body52, %while.end
  %j54 = load i64, ptr %j, align 8, !dbg !249, !tbaa !10
  %cluster55 = load i64, ptr %cluster, align 8, !dbg !249, !tbaa !10
  %s.ptr56 = inttoptr i64 %cluster55 to ptr, !dbg !249
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !249
  %jobs58 = load i64, ptr %field57, align 8, !dbg !249
  %call59 = call i64 @List.len(i64 %jobs58), !dbg !249
  %lt60 = icmp slt i64 %j54, %call59, !dbg !249
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !249
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !249
  br i1 %cond62, label %while.body52, label %while.end53, !dbg !249

while.body52:                                     ; preds = %while.cond51
  %cluster63 = load i64, ptr %cluster, align 8, !dbg !250, !tbaa !10
  %s.ptr64 = inttoptr i64 %cluster63 to ptr, !dbg !250
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !250
  %jobs66 = load i64, ptr %field65, align 8, !dbg !250
  %j67 = load i64, ptr %j, align 8, !dbg !250, !tbaa !10
  %tget68 = call i64 @__typed_list_get_8(i64 %jobs66, i64 %j67), !dbg !250
  %jb = alloca i64, align 8, !dbg !250
  store i64 %tget68, ptr %jb, align 8, !dbg !250
    #dbg_declare(ptr %jb, !232, !DIExpression(), !251)
  %s.ptr69 = inttoptr i64 %tget68 to ptr, !dbg !252
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 3, !dbg !252
  %status71 = load i64, ptr %field70, align 8, !dbg !252
  %call72 = call i64 @rbe_job_status_name(i64 %status71), !dbg !252
  %js = alloca i64, align 8, !dbg !252
  store i64 %call72, ptr %js, align 8, !dbg !252
    #dbg_declare(ptr %js, !233, !DIExpression(), !253)
  %out73 = load i64, ptr %out, align 8, !dbg !254, !tbaa !10
  %concat74 = call i64 @__vela_string_concat(i64 %out73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !254
  %s.ptr75 = inttoptr i64 %tget68 to ptr, !dbg !254
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 1, !dbg !254
  %source_module = load i64, ptr %field76, align 8, !dbg !254
  %concat77 = call i64 @__vela_string_concat(i64 %concat74, i64 %source_module), !dbg !254
  %concat78 = call i64 @__vela_string_concat(i64 %concat77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !254
  %s.ptr79 = inttoptr i64 %tget68 to ptr, !dbg !254
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 2, !dbg !254
  %target = load i64, ptr %field80, align 8, !dbg !254
  %concat81 = call i64 @__vela_string_concat(i64 %concat78, i64 %target), !dbg !254
  %concat82 = call i64 @__vela_string_concat(i64 %concat81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !254
  %concat83 = call i64 @__vela_string_concat(i64 %concat82, i64 %call72), !dbg !254
  %concat84 = call i64 @__vela_string_concat(i64 %concat83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !254
  %s.ptr85 = inttoptr i64 %tget68 to ptr, !dbg !254
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 4, !dbg !254
  %worker_id = load i64, ptr %field86, align 8, !dbg !254
  %concat87 = call i64 @__vela_string_concat(i64 %concat84, i64 %worker_id), !dbg !254
  %concat88 = call i64 @__vela_string_concat(i64 %concat87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !254
  store i64 %concat88, ptr %out, align 8, !dbg !254, !tbaa !10
  %j89 = load i64, ptr %j, align 8, !dbg !255, !tbaa !10
  %add90 = add i64 %j89, 1, !dbg !255
  store i64 %add90, ptr %j, align 8, !dbg !255, !tbaa !10
  br label %while.cond51, !dbg !255

while.end53:                                      ; preds = %while.cond51
  %out91 = load i64, ptr %out, align 8, !dbg !256, !tbaa !10
  ret i64 %out91, !dbg !256
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/build/rbe.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 8, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "ok", scope: !2, file: !1, line: 10, type: !7)
!9 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 11, type: !7)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 7, column: 40, scope: !2)
!15 = !DILocation(line: 8, column: 5, scope: !2)
!16 = !DILocation(line: 8, scope: !2)
!17 = !DILocation(line: 9, column: 5, scope: !2)
!18 = !DILocation(line: 10, column: 9, scope: !2)
!19 = !DILocation(line: 10, scope: !2)
!20 = !DILocation(line: 11, column: 9, scope: !2)
!21 = !DILocation(line: 11, scope: !2)
!22 = !DILocation(line: 12, column: 9, scope: !2)
!23 = !DILocation(line: 19, column: 5, scope: !2)
!24 = !DILocation(line: 14, column: 15, scope: !2)
!25 = !DILocation(line: 13, column: 50, scope: !2)
!26 = !DILocation(line: 16, column: 17, scope: !2)
!27 = !DILocation(line: 17, column: 11, scope: !2)
!28 = distinct !DISubprogram(name: "rbe_escape_json", linkageName: "rbe_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32}
!30 = !DILocalVariable(name: "out", scope: !28, file: !1, line: 23, type: !7)
!31 = !DILocalVariable(name: "i", scope: !28, file: !1, line: 24, type: !7)
!32 = !DILocalVariable(name: "b", scope: !28, file: !1, line: 26, type: !7)
!33 = !DILocation(line: 23, column: 5, scope: !28)
!34 = !DILocation(line: 23, scope: !28)
!35 = !DILocation(line: 24, column: 5, scope: !28)
!36 = !DILocation(line: 24, scope: !28)
!37 = !DILocation(line: 25, column: 5, scope: !28)
!38 = !DILocation(line: 26, column: 9, scope: !28)
!39 = !DILocation(line: 26, scope: !28)
!40 = !DILocation(line: 35, column: 5, scope: !28)
!41 = !DILocation(line: 27, column: 26, scope: !28)
!42 = !DILocation(line: 32, column: 20, scope: !28)
!43 = !DILocation(line: 33, column: 11, scope: !28)
!44 = !DILocation(line: 28, column: 31, scope: !28)
!45 = !DILocation(line: 29, column: 31, scope: !28)
!46 = !DILocation(line: 30, column: 30, scope: !28)
!47 = !DILocation(line: 31, column: 31, scope: !28)
!48 = distinct !DISubprogram(name: "rbe_create_config", linkageName: "rbe_create_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 84, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "rbe_default_config", linkageName: "rbe_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 92, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "rbe_stats_create", linkageName: "rbe_stats_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 99, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "rbe_create_cluster", linkageName: "rbe_create_cluster", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 106, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "rbe_add_worker", linkageName: "rbe_add_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = distinct !DISubprogram(name: "rbe_worker_count", linkageName: "rbe_worker_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 120, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "rbe_cluster_worker_count", linkageName: "rbe_cluster_worker_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 126, column: 55, scope: !59)
!61 = distinct !DISubprogram(name: "rbe_cluster_worker_address_at", linkageName: "rbe_cluster_worker_address_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 128, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "rbe_cluster_worker_id_at", linkageName: "rbe_cluster_worker_id_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 131, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "rbe_cluster_worker_capacity_at", linkageName: "rbe_cluster_worker_capacity_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 134, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "rbe_worker_status_name", linkageName: "rbe_worker_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 138, column: 22, scope: !67)
!69 = !DILocation(line: 139, column: 22, scope: !67)
!70 = !DILocation(line: 140, column: 22, scope: !67)
!71 = !DILocation(line: 141, column: 22, scope: !67)
!72 = !DILocation(line: 142, column: 5, scope: !67)
!73 = distinct !DISubprogram(name: "rbe_create_job", linkageName: "rbe_create_job", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 146, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "rbe_job_status_name", linkageName: "rbe_job_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 153, column: 22, scope: !75)
!77 = !DILocation(line: 154, column: 22, scope: !75)
!78 = !DILocation(line: 155, column: 22, scope: !75)
!79 = !DILocation(line: 156, column: 22, scope: !75)
!80 = !DILocation(line: 157, column: 22, scope: !75)
!81 = !DILocation(line: 158, column: 22, scope: !75)
!82 = !DILocation(line: 159, column: 5, scope: !75)
!83 = distinct !DISubprogram(name: "rbe_assign_job", linkageName: "rbe_assign_job", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86, !87, !88, !89, !90, !91, !92, !93}
!85 = !DILocalVariable(name: "best_idx", scope: !83, file: !1, line: 163, type: !7)
!86 = !DILocalVariable(name: "best_spare", scope: !83, file: !1, line: 164, type: !7)
!87 = !DILocalVariable(name: "i", scope: !83, file: !1, line: 165, type: !7)
!88 = !DILocalVariable(name: "w", scope: !83, file: !1, line: 167, type: !7)
!89 = !DILocalVariable(name: "spare", scope: !83, file: !1, line: 169, type: !7)
!90 = !DILocalVariable(name: "new_workers", scope: !83, file: !1, line: 183, type: !7)
!91 = !DILocalVariable(name: "wi", scope: !83, file: !1, line: 184, type: !7)
!92 = !DILocalVariable(name: "w", scope: !83, file: !1, line: 186, type: !7)
!93 = !DILocalVariable(name: "chosen", scope: !83, file: !1, line: 197, type: !7)
!94 = !DILocation(line: 163, column: 5, scope: !83)
!95 = !DILocation(line: 163, scope: !83)
!96 = !DILocation(line: 164, column: 5, scope: !83)
!97 = !DILocation(line: 164, scope: !83)
!98 = !DILocation(line: 165, column: 5, scope: !83)
!99 = !DILocation(line: 165, scope: !83)
!100 = !DILocation(line: 166, column: 5, scope: !83)
!101 = !DILocation(line: 167, column: 9, scope: !83)
!102 = !DILocation(line: 167, scope: !83)
!103 = !DILocation(line: 180, column: 11, scope: !83)
!104 = !DILocation(line: 169, column: 13, scope: !83)
!105 = !DILocation(line: 169, scope: !83)
!106 = !DILocation(line: 176, column: 32, scope: !83)
!107 = !DILocation(line: 172, column: 30, scope: !83)
!108 = !DILocation(line: 173, column: 32, scope: !83)
!109 = !DILocation(line: 175, column: 30, scope: !83)
!110 = !DILocation(line: 182, column: 23, scope: !83)
!111 = !DILocation(line: 183, column: 5, scope: !83)
!112 = !DILocation(line: 183, scope: !83)
!113 = !DILocation(line: 184, column: 5, scope: !83)
!114 = !DILocation(line: 184, scope: !83)
!115 = !DILocation(line: 185, column: 5, scope: !83)
!116 = !DILocation(line: 186, column: 9, scope: !83)
!117 = !DILocation(line: 186, scope: !83)
!118 = !DILocation(line: 196, column: 21, scope: !83)
!119 = !DILocation(line: 197, column: 5, scope: !83)
!120 = !DILocation(line: 197, scope: !83)
!121 = !DILocation(line: 203, column: 30, scope: !83)
!122 = !DILocation(line: 204, column: 5, scope: !83)
!123 = !DILocation(line: 194, column: 12, scope: !83)
!124 = distinct !DISubprogram(name: "rbe_validate_config", linkageName: "rbe_validate_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127, !128}
!126 = !DILocalVariable(name: "errors", scope: !124, file: !1, line: 208, type: !7)
!127 = !DILocalVariable(name: "warnings", scope: !124, file: !1, line: 209, type: !7)
!128 = !DILocalVariable(name: "is_valid", scope: !124, file: !1, line: 217, type: !7)
!129 = !DILocation(line: 208, column: 5, scope: !124)
!130 = !DILocation(line: 208, scope: !124)
!131 = !DILocation(line: 209, column: 5, scope: !124)
!132 = !DILocation(line: 209, scope: !124)
!133 = !DILocation(line: 217, column: 5, scope: !124)
!134 = !DILocation(line: 217, scope: !124)
!135 = !DILocation(line: 218, column: 36, scope: !124)
!136 = !DILocation(line: 219, column: 5, scope: !124)
!137 = distinct !DISubprogram(name: "rbe_validate_cluster", linkageName: "rbe_validate_cluster", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141, !142, !143, !144, !145, !146}
!139 = !DILocalVariable(name: "errors", scope: !137, file: !1, line: 226, type: !7)
!140 = !DILocalVariable(name: "warnings", scope: !137, file: !1, line: 227, type: !7)
!141 = !DILocalVariable(name: "cfg_v", scope: !137, file: !1, line: 228, type: !7)
!142 = !DILocalVariable(name: "ei", scope: !137, file: !1, line: 229, type: !7)
!143 = !DILocalVariable(name: "wi", scope: !137, file: !1, line: 234, type: !7)
!144 = !DILocalVariable(name: "di", scope: !137, file: !1, line: 240, type: !7)
!145 = !DILocalVariable(name: "dj", scope: !137, file: !1, line: 242, type: !7)
!146 = !DILocalVariable(name: "is_valid", scope: !137, file: !1, line: 254, type: !7)
!147 = !DILocation(line: 226, column: 5, scope: !137)
!148 = !DILocation(line: 226, scope: !137)
!149 = !DILocation(line: 227, column: 5, scope: !137)
!150 = !DILocation(line: 227, scope: !137)
!151 = !DILocation(line: 228, column: 5, scope: !137)
!152 = !DILocation(line: 228, scope: !137)
!153 = !DILocation(line: 229, column: 5, scope: !137)
!154 = !DILocation(line: 229, scope: !137)
!155 = !DILocation(line: 230, column: 5, scope: !137)
!156 = !DILocation(line: 232, column: 12, scope: !137)
!157 = !DILocation(line: 234, column: 5, scope: !137)
!158 = !DILocation(line: 234, scope: !137)
!159 = !DILocation(line: 235, column: 5, scope: !137)
!160 = !DILocation(line: 237, column: 12, scope: !137)
!161 = !DILocation(line: 240, column: 5, scope: !137)
!162 = !DILocation(line: 240, scope: !137)
!163 = !DILocation(line: 241, column: 5, scope: !137)
!164 = !DILocation(line: 242, column: 9, scope: !137)
!165 = !DILocation(line: 242, scope: !137)
!166 = !DILocation(line: 243, column: 9, scope: !137)
!167 = !DILocation(line: 249, column: 12, scope: !137)
!168 = !DILocation(line: 247, column: 16, scope: !137)
!169 = !DILocation(line: 254, column: 5, scope: !137)
!170 = !DILocation(line: 254, scope: !137)
!171 = !DILocation(line: 255, column: 36, scope: !137)
!172 = !DILocation(line: 256, column: 5, scope: !137)
!173 = distinct !DISubprogram(name: "rbe_validation_ok", linkageName: "rbe_validation_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!174 = !DILocation(line: 262, column: 52, scope: !173)
!175 = distinct !DISubprogram(name: "rbe_validation_first_error", linkageName: "rbe_validation_first_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177}
!177 = !DILocalVariable(name: "errs", scope: !175, file: !1, line: 265, type: !7)
!178 = !DILocation(line: 265, column: 5, scope: !175)
!179 = !DILocation(line: 265, scope: !175)
!180 = !DILocation(line: 266, column: 26, scope: !175)
!181 = !DILocation(line: 267, column: 5, scope: !175)
!182 = distinct !DISubprogram(name: "rbe_compute_success_rate", linkageName: "rbe_compute_success_rate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!183 = !DILocation(line: 273, column: 32, scope: !182)
!184 = !DILocation(line: 275, column: 5, scope: !182)
!185 = distinct !DISubprogram(name: "rbe_format_stats_text", linkageName: "rbe_format_stats_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187, !188}
!187 = !DILocalVariable(name: "out", scope: !185, file: !1, line: 279, type: !7)
!188 = !DILocalVariable(name: "rate", scope: !185, file: !1, line: 285, type: !7)
!189 = !DILocation(line: 279, column: 5, scope: !185)
!190 = !DILocation(line: 279, scope: !185)
!191 = !DILocation(line: 280, column: 9, scope: !185)
!192 = !DILocation(line: 281, column: 9, scope: !185)
!193 = !DILocation(line: 282, column: 9, scope: !185)
!194 = !DILocation(line: 283, column: 9, scope: !185)
!195 = !DILocation(line: 284, column: 9, scope: !185)
!196 = !DILocation(line: 285, column: 5, scope: !185)
!197 = !DILocation(line: 285, scope: !185)
!198 = !DILocation(line: 286, column: 9, scope: !185)
!199 = !DILocation(line: 287, column: 5, scope: !185)
!200 = distinct !DISubprogram(name: "rbe_format_stats_json", linkageName: "rbe_format_stats_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202, !203, !204, !205, !206}
!202 = !DILocalVariable(name: "lb", scope: !200, file: !1, line: 291, type: !7)
!203 = !DILocalVariable(name: "rb", scope: !200, file: !1, line: 292, type: !7)
!204 = !DILocalVariable(name: "q", scope: !200, file: !1, line: 293, type: !7)
!205 = !DILocalVariable(name: "rate", scope: !200, file: !1, line: 296, type: !7)
!206 = !DILocalVariable(name: "out", scope: !200, file: !1, line: 297, type: !7)
!207 = !DILocation(line: 291, column: 5, scope: !200)
!208 = !DILocation(line: 291, scope: !200)
!209 = !DILocation(line: 292, column: 5, scope: !200)
!210 = !DILocation(line: 292, scope: !200)
!211 = !DILocation(line: 293, column: 5, scope: !200)
!212 = !DILocation(line: 293, scope: !200)
!213 = !DILocation(line: 296, column: 5, scope: !200)
!214 = !DILocation(line: 296, scope: !200)
!215 = !DILocation(line: 297, column: 5, scope: !200)
!216 = !DILocation(line: 297, scope: !200)
!217 = !DILocation(line: 298, column: 9, scope: !200)
!218 = !DILocation(line: 299, column: 9, scope: !200)
!219 = !DILocation(line: 300, column: 9, scope: !200)
!220 = !DILocation(line: 301, column: 9, scope: !200)
!221 = !DILocation(line: 302, column: 9, scope: !200)
!222 = !DILocation(line: 303, column: 9, scope: !200)
!223 = !DILocation(line: 304, column: 9, scope: !200)
!224 = !DILocation(line: 305, column: 5, scope: !200)
!225 = distinct !DISubprogram(name: "rbe_format_cluster_text", linkageName: "rbe_format_cluster_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !226)
!226 = !{!227, !228, !229, !230, !231, !232, !233}
!227 = !DILocalVariable(name: "out", scope: !225, file: !1, line: 309, type: !7)
!228 = !DILocalVariable(name: "i", scope: !225, file: !1, line: 312, type: !7)
!229 = !DILocalVariable(name: "w", scope: !225, file: !1, line: 314, type: !7)
!230 = !DILocalVariable(name: "st", scope: !225, file: !1, line: 315, type: !7)
!231 = !DILocalVariable(name: "j", scope: !225, file: !1, line: 319, type: !7)
!232 = !DILocalVariable(name: "jb", scope: !225, file: !1, line: 321, type: !7)
!233 = !DILocalVariable(name: "js", scope: !225, file: !1, line: 322, type: !7)
!234 = !DILocation(line: 309, column: 5, scope: !225)
!235 = !DILocation(line: 309, scope: !225)
!236 = !DILocation(line: 310, column: 9, scope: !225)
!237 = !DILocation(line: 311, column: 9, scope: !225)
!238 = !DILocation(line: 312, column: 5, scope: !225)
!239 = !DILocation(line: 312, scope: !225)
!240 = !DILocation(line: 313, column: 5, scope: !225)
!241 = !DILocation(line: 314, column: 9, scope: !225)
!242 = !DILocation(line: 314, scope: !225)
!243 = !DILocation(line: 315, column: 9, scope: !225)
!244 = !DILocation(line: 315, scope: !225)
!245 = !DILocation(line: 316, column: 13, scope: !225)
!246 = !DILocation(line: 317, column: 11, scope: !225)
!247 = !DILocation(line: 319, column: 5, scope: !225)
!248 = !DILocation(line: 319, scope: !225)
!249 = !DILocation(line: 320, column: 5, scope: !225)
!250 = !DILocation(line: 321, column: 9, scope: !225)
!251 = !DILocation(line: 321, scope: !225)
!252 = !DILocation(line: 322, column: 9, scope: !225)
!253 = !DILocation(line: 322, scope: !225)
!254 = !DILocation(line: 323, column: 13, scope: !225)
!255 = !DILocation(line: 324, column: 11, scope: !225)
!256 = !DILocation(line: 326, column: 5, scope: !225)
