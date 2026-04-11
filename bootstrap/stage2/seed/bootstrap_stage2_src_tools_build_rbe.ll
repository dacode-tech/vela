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
@.vstr.6 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.7 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.8 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c".vela/rbe-cache\00" }>
@.vstr.9 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c".vela/rbe-cache\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"idle\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"busy\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"offline\00" }>
@.vstr.13 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"draining\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pending\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"assigned\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"completed\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.22 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cancelled\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.24 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"max_workers must be positive\00" }>
@.vstr.25 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"max_retries must be non-negative\00" }>
@.vstr.26 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"timeout_secs must be positive\00" }>
@.vstr.27 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"heartbeat_interval must be positive\00" }>
@.vstr.28 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"artifact_cache_dir must not be empty\00" }>
@.vstr.29 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"max_workers exceeds recommended limit of 256\00" }>
@.vstr.30 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"timeout_secs exceeds one hour\00" }>
@.vstr.31 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cluster has no workers\00" }>
@.vstr.32 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"duplicate worker id\00" }>
@.vstr.33 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"worker count exceeds max_workers config\00" }>
@.vstr.34 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"=== RBE Build Statistics ===\0A\00" }>
@.vstr.35 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Total jobs: \00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.37 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Completed: \00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Failed: \00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.41 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Retried: \00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.43 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Total build time: \00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s\0A\00" }>
@.vstr.45 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Success rate: \00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"%\0A\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.52 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"total_jobs\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.55 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.56 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"completed_jobs\00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.60 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"failed_jobs\00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.64 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"retried_jobs\00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.68 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"total_build_time\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c",\0A\00" }>
@.vstr.71 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.72 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"success_rate\00" }>
@.vstr.73 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.74 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.75 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"=== RBE Cluster Status ===\0A\00" }>
@.vstr.76 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Workers: \00" }>
@.vstr.77 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"cluster.workers.len()}\00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.79 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Jobs: \00" }>
@.vstr.80 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"cluster.jobs.len()}\00" }>
@.vstr.81 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.82 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  worker \00" }>
@.vstr.83 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"w.id}\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.85 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"w.address}\00" }>
@.vstr.86 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c") status=\00" }>
@.vstr.87 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" load=\00" }>
@.vstr.88 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"w.current_load}\00" }>
@.vstr.89 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.90 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"w.capacity}\00" }>
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.92 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  job \00" }>
@.vstr.93 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"jb.source_module}\00" }>
@.vstr.94 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.95 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"jb.target}\00" }>
@.vstr.96 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" status=\00" }>
@.vstr.97 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" worker=\00" }>
@.vstr.98 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"jb.worker_id}\00" }>
@.vstr.99 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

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
  %haystack2 = load ptr, ptr %haystack, align 8
  %v.i643 = ptrtoint ptr %haystack2 to i64
  %call4 = call i64 @len(i64 %v.i643)
  %gt = icmp sgt i64 %call, %call4
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 false, !dbg !10

else:                                             ; preds = %entry
  br label %merge, !dbg !10

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !11
  store i64 0, ptr %i, align 8, !dbg !11
    #dbg_declare(ptr %i, !6, !DIExpression(), !12)
  br label %while.cond, !dbg !13

while.cond:                                       ; preds = %merge39, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !13
  %haystack6 = load ptr, ptr %haystack, align 8, !dbg !13
  %v.i647 = ptrtoint ptr %haystack6 to i64, !dbg !13
  %call8 = call i64 @len(i64 %v.i647), !dbg !13
  %needle9 = load ptr, ptr %needle, align 8, !dbg !13
  %v.i6410 = ptrtoint ptr %needle9 to i64, !dbg !13
  %call11 = call i64 @len(i64 %v.i6410), !dbg !13
  %sub = sub i64 %call8, %call11, !dbg !13
  %le = icmp sle i64 %i5, %sub, !dbg !13
  %le.i64 = zext i1 %le to i64, !dbg !13
  %cond12 = trunc i64 %le.i64 to i1, !dbg !13
  br i1 %cond12, label %while.body, label %while.end, !dbg !13

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !14
  store i64 1, ptr %ok, align 8, !dbg !14
    #dbg_declare(ptr %ok, !8, !DIExpression(), !15)
  %j = alloca i64, align 8, !dbg !16
  store i64 0, ptr %j, align 8, !dbg !16
    #dbg_declare(ptr %j, !9, !DIExpression(), !17)
  br label %while.cond13, !dbg !18

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !19

while.cond13:                                     ; preds = %merge32, %while.body
  %j16 = load i64, ptr %j, align 8, !dbg !18
  %needle17 = load ptr, ptr %needle, align 8, !dbg !18
  %v.i6418 = ptrtoint ptr %needle17 to i64, !dbg !18
  %call19 = call i64 @len(i64 %v.i6418), !dbg !18
  %lt = icmp slt i64 %j16, %call19, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond20, label %while.body14, label %while.end15, !dbg !18

while.body14:                                     ; preds = %while.cond13
  %haystack21 = load ptr, ptr %haystack, align 8, !dbg !18
  %v.i6422 = ptrtoint ptr %haystack21 to i64, !dbg !18
  %i23 = load i64, ptr %i, align 8, !dbg !18
  %j24 = load i64, ptr %j, align 8, !dbg !18
  %add = add i64 %i23, %j24, !dbg !18
  %chr = call i64 @byte_at(i64 %v.i6422, i64 %add), !dbg !18
  %needle25 = load ptr, ptr %needle, align 8, !dbg !18
  %v.i6426 = ptrtoint ptr %needle25 to i64, !dbg !18
  %j27 = load i64, ptr %j, align 8, !dbg !18
  %chr28 = call i64 @byte_at(i64 %v.i6426, i64 %j27), !dbg !18
  %ne = icmp ne i64 %chr, %chr28, !dbg !18
  %ne.i64 = zext i1 %ne to i64, !dbg !18
  %cond29 = trunc i64 %ne.i64 to i1, !dbg !18
  br i1 %cond29, label %then30, label %else31, !dbg !18

while.end15:                                      ; preds = %while.cond13
  %ok35 = load i64, ptr %ok, align 8, !dbg !20
  %cond36 = trunc i64 %ok35 to i1, !dbg !20
  br i1 %cond36, label %then37, label %else38, !dbg !20

then30:                                           ; preds = %while.body14
  store i64 0, ptr %ok, align 8, !dbg !21
  br label %merge32, !dbg !21

else31:                                           ; preds = %while.body14
  br label %merge32, !dbg !21

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ 0, %then30 ], [ 0, %else31 ], !dbg !21
  %j33 = load i64, ptr %j, align 8, !dbg !20
  %add34 = add i64 %j33, 1, !dbg !20
  store i64 %add34, ptr %j, align 8, !dbg !20
  br label %while.cond13, !dbg !20

then37:                                           ; preds = %while.end15
  ret i1 true, !dbg !22

else38:                                           ; preds = %while.end15
  br label %merge39, !dbg !22

merge39:                                          ; preds = %else38
  %i40 = load i64, ptr %i, align 8, !dbg !23
  %add41 = add i64 %i40, 1, !dbg !23
  store i64 %add41, ptr %i, align 8, !dbg !23
  br label %while.cond, !dbg !23
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal ptr @rbe_escape_json(ptr %0) !dbg !24 {
entry:
  %s = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %s, align 8, !dbg !19
  %out = alloca ptr, align 8, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !29
    #dbg_declare(ptr %out, !26, !DIExpression(), !30)
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31
    #dbg_declare(ptr %i, !27, !DIExpression(), !32)
  br label %while.cond, !dbg !33

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !33
  %s2 = load ptr, ptr %s, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !33
  %call = call i64 @len(i64 %v.i64), !dbg !33
  %lt = icmp slt i64 %i1, %call, !dbg !33
  %lt.i64 = zext i1 %lt to i64, !dbg !33
  %cond = trunc i64 %lt.i64 to i1, !dbg !33
  br i1 %cond, label %while.body, label %while.end, !dbg !33

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !34
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !34
  %i5 = load i64, ptr %i, align 8, !dbg !34
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !34
  %b = alloca i64, align 8, !dbg !34
  store i64 %chr, ptr %b, align 8, !dbg !34
    #dbg_declare(ptr %b, !28, !DIExpression(), !35)
  %eq = icmp eq i64 %chr, 92, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond6, label %then, label %else, !dbg !34

while.end:                                        ; preds = %while.cond
  %out54 = load ptr, ptr %out, align 8, !dbg !36
  %v.i6455 = ptrtoint ptr %out54 to i64, !dbg !36
  %ret.ptr = inttoptr i64 %v.i6455 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !37
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !37
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !37
  store i64 %concat.i64, ptr %out, align 8, !dbg !37
  br label %merge, !dbg !37

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 10, !dbg !37
  %eq.i649 = zext i1 %eq8 to i64, !dbg !37
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !37
  br i1 %cond10, label %then11, label %else12, !dbg !37

merge:                                            ; preds = %merge13, %then
  %ifval52 = phi i64 [ %concat.i64, %then ], [ %ifval51, %merge13 ], !dbg !38
  %i53 = load i64, ptr %i, align 8, !dbg !39
  %add = add i64 %i53, 1, !dbg !39
  store i64 %add, ptr %i, align 8, !dbg !39
  br label %while.cond, !dbg !39

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !40
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !40
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !40
  store i64 %concat.i6416, ptr %out, align 8, !dbg !40
  br label %merge13, !dbg !40

else12:                                           ; preds = %else
  %eq17 = icmp eq i64 %chr, 13, !dbg !40
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !40
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !40
  br i1 %cond19, label %then20, label %else21, !dbg !40

merge13:                                          ; preds = %merge22, %then11
  %ifval51 = phi i64 [ %concat.i6416, %then11 ], [ %ifval50, %merge22 ], !dbg !38
  br label %merge, !dbg !38

then20:                                           ; preds = %else12
  %out23 = load ptr, ptr %out, align 8, !dbg !41
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !41
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !41
  store i64 %concat.i6425, ptr %out, align 8, !dbg !41
  br label %merge22, !dbg !41

else21:                                           ; preds = %else12
  %eq26 = icmp eq i64 %chr, 9, !dbg !41
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !41
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !41
  br i1 %cond28, label %then29, label %else30, !dbg !41

merge22:                                          ; preds = %merge31, %then20
  %ifval50 = phi i64 [ %concat.i6425, %then20 ], [ %ifval49, %merge31 ], !dbg !38
  br label %merge13, !dbg !38

then29:                                           ; preds = %else21
  %out32 = load ptr, ptr %out, align 8, !dbg !42
  %concat33 = call ptr @__vela_string_concat(ptr %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !42
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !42
  store i64 %concat.i6434, ptr %out, align 8, !dbg !42
  br label %merge31, !dbg !42

else30:                                           ; preds = %else21
  %eq35 = icmp eq i64 %chr, 34, !dbg !42
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !42
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !42
  br i1 %cond37, label %then38, label %else39, !dbg !42

merge31:                                          ; preds = %merge40, %then29
  %ifval49 = phi i64 [ %concat.i6434, %then29 ], [ %ifval, %merge40 ], !dbg !38
  br label %merge22, !dbg !38

then38:                                           ; preds = %else30
  %out41 = load ptr, ptr %out, align 8, !dbg !43
  %concat42 = call ptr @__vela_string_concat(ptr %out41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !43
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !43
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !43
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !43
  store i64 %concat.i6445, ptr %out, align 8, !dbg !43
  br label %merge40, !dbg !43

else39:                                           ; preds = %else30
  %out46 = load ptr, ptr %out, align 8, !dbg !38
  %concat47 = call ptr @__vela_string_concat(ptr %out46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !38
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !38
  store i64 %concat.i6448, ptr %out, align 8, !dbg !38
  br label %merge40, !dbg !38

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %concat.i6445, %then38 ], [ %concat.i6448, %else39 ], !dbg !38
  br label %merge31, !dbg !38
}

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @RbeWorker.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %id = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %id, !dbg !36
}

define i64 @RbeWorker.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeWorker.__field_get_address(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %address = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %address, !dbg !36
}

define i64 @RbeWorker.__field_set_address(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeWorker.__field_get_status(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %status = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %status, !dbg !36
}

define i64 @RbeWorker.__field_set_status(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeWorker.__field_get_capacity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %capacity = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %capacity, !dbg !36
}

define i64 @RbeWorker.__field_set_capacity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeWorker.__field_get_current_load(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  %current_load = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %current_load, !dbg !36
}

define i64 @RbeWorker.__field_set_current_load(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeWorker.__field_get_last_heartbeat(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !36
  %last_heartbeat = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %last_heartbeat, !dbg !36
}

define i64 @RbeWorker.__field_set_last_heartbeat(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeJob.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %id = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %id, !dbg !36
}

define i64 @RbeJob.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeJob.__field_get_source_module(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %source_module = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %source_module, !dbg !36
}

define i64 @RbeJob.__field_set_source_module(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeJob.__field_get_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %target = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %target, !dbg !36
}

define i64 @RbeJob.__field_set_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeJob.__field_get_status(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %status = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %status, !dbg !36
}

define i64 @RbeJob.__field_set_status(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeJob.__field_get_worker_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  %worker_id = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %worker_id, !dbg !36
}

define i64 @RbeJob.__field_set_worker_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeJob.__field_get_created_at(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !36
  %created_at = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %created_at, !dbg !36
}

define i64 @RbeJob.__field_set_created_at(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeJob.__field_get_completed_at(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !36
  %completed_at = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %completed_at, !dbg !36
}

define i64 @RbeJob.__field_set_completed_at(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeJob.__field_get_retry_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !36
  %retry_count = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %retry_count, !dbg !36
}

define i64 @RbeJob.__field_set_retry_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeConfig.__field_get_max_workers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %max_workers = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %max_workers, !dbg !36
}

define i64 @RbeConfig.__field_set_max_workers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeConfig.__field_get_max_retries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %max_retries = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %max_retries, !dbg !36
}

define i64 @RbeConfig.__field_set_max_retries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeConfig.__field_get_timeout_secs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %timeout_secs = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %timeout_secs, !dbg !36
}

define i64 @RbeConfig.__field_set_timeout_secs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeConfig.__field_get_heartbeat_interval(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %heartbeat_interval = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %heartbeat_interval, !dbg !36
}

define i64 @RbeConfig.__field_set_heartbeat_interval(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeConfig.__field_get_artifact_cache_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  %artifact_cache_dir = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %artifact_cache_dir, !dbg !36
}

define i64 @RbeConfig.__field_set_artifact_cache_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeStats.__field_get_total_jobs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %total_jobs = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %total_jobs, !dbg !36
}

define i64 @RbeStats.__field_set_total_jobs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeStats.__field_get_completed_jobs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %completed_jobs = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %completed_jobs, !dbg !36
}

define i64 @RbeStats.__field_set_completed_jobs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeStats.__field_get_failed_jobs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %failed_jobs = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %failed_jobs, !dbg !36
}

define i64 @RbeStats.__field_set_failed_jobs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeStats.__field_get_retried_jobs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %retried_jobs = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %retried_jobs, !dbg !36
}

define i64 @RbeStats.__field_set_retried_jobs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeStats.__field_get_total_build_time(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  %total_build_time = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %total_build_time, !dbg !36
}

define i64 @RbeStats.__field_set_total_build_time(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeValidation.__field_get_valid(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %valid = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %valid, !dbg !36
}

define i64 @RbeValidation.__field_set_valid(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeValidation.__field_get_error_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %error_count = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %error_count, !dbg !36
}

define i64 @RbeValidation.__field_set_error_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeValidation.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %errors = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %errors, !dbg !36
}

define i64 @RbeValidation.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeValidation.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %warnings, !dbg !36
}

define i64 @RbeValidation.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeCluster.__field_get_workers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  %workers = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %workers, !dbg !36
}

define i64 @RbeCluster.__field_set_workers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeCluster.__field_get_jobs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  %jobs = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %jobs, !dbg !36
}

define i64 @RbeCluster.__field_set_jobs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeCluster.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  %config = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %config, !dbg !36
}

define i64 @RbeCluster.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define i64 @RbeCluster.__field_get_stats(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  %stats = load i64, ptr %f.ptr, align 8, !dbg !36
  ret i64 %stats, !dbg !36
}

define i64 @RbeCluster.__field_set_stats(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !36
  store i64 %1, ptr %f.ptr, align 8, !dbg !36
  ret i64 0, !dbg !36
}

define ptr @rbe_create_config(i64 %0, i64 %1) !dbg !44 {
entry:
  %max_workers = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %max_workers, align 8, !dbg !36
  %timeout = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %timeout, align 8, !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %max_workers1 = load i64, ptr %max_workers, align 8, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %max_workers1, ptr %field, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 3, ptr %field2, align 8, !dbg !45
  %timeout3 = load i64, ptr %timeout, align 8, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 %timeout3, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 30, ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45
}

declare noalias ptr @malloc(i32)

define ptr @rbe_default_config() !dbg !46 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 8, ptr %field, align 8, !dbg !47
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 3, ptr %field1, align 8, !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 300, ptr %field2, align 8, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 30, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47
}

define ptr @rbe_stats_create() !dbg !48 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 0, ptr %field, align 8, !dbg !49
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 0, ptr %field1, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 0, ptr %field2, align 8, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 0, ptr %field3, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 0, ptr %field4, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49
}

define ptr @rbe_create_cluster(ptr %0) !dbg !50 {
entry:
  %config = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %config, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %call = call i64 @List.new(), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %call, ptr %field, align 8, !dbg !51
  %call1 = call i64 @List.new(), !dbg !51
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %call1, ptr %field2, align 8, !dbg !51
  %config3 = load ptr, ptr %config, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %config3 to i64, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 %v.i64, ptr %field4, align 8, !dbg !51
  %call5 = call ptr @rbe_stats_create(), !dbg !51
  %r.i64 = ptrtoint ptr %call5 to i64, !dbg !51
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 %r.i64, ptr %field6, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !51
  ret ptr %ret.ptr, !dbg !51
}

declare i64 @List.new()

define void @rbe_add_worker(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !52 {
entry:
  %cluster = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %cluster, align 8, !dbg !51
  %id = alloca ptr, align 8, !dbg !51
  store ptr %1, ptr %id, align 8, !dbg !51
  %address = alloca ptr, align 8, !dbg !51
  store ptr %2, ptr %address, align 8, !dbg !51
  %capacity = alloca i64, align 8, !dbg !51
  store i64 %3, ptr %capacity, align 8, !dbg !51
  %cluster1 = load ptr, ptr %cluster, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %cluster1 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %workers = load i64, ptr %field, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %id2 = load ptr, ptr %id, align 8, !dbg !51
  %v.i643 = ptrtoint ptr %id2 to i64, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %v.i643, ptr %field4, align 8, !dbg !51
  %address5 = load ptr, ptr %address, align 8, !dbg !51
  %v.i646 = ptrtoint ptr %address5 to i64, !dbg !51
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %v.i646, ptr %field7, align 8, !dbg !51
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 0, ptr %field8, align 8, !dbg !51
  %capacity9 = load i64, ptr %capacity, align 8, !dbg !51
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 %capacity9, ptr %field10, align 8, !dbg !51
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 0, ptr %field11, align 8, !dbg !51
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 0, ptr %field12, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %call = call i64 @List.push(i64 %workers, i64 %struct.i64), !dbg !51
  ret void, !dbg !51
}

declare i64 @List.push(i64, i64)

define i64 @rbe_worker_count(ptr %0) !dbg !53 {
entry:
  %cluster = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %cluster, align 8, !dbg !51
  %cluster1 = load ptr, ptr %cluster, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %cluster1 to i64, !dbg !54
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !54
  %workers = load i64, ptr %field, align 8, !dbg !54
  %call = call i64 @List.len(i64 %workers), !dbg !54
  ret i64 %call, !dbg !54
}

declare i64 @List.len(i64)

define ptr @rbe_worker_status_name(i64 %0) !dbg !55 {
entry:
  %status = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %status, align 8, !dbg !54
  %status1 = load i64, ptr %status, align 8, !dbg !54
  %eq = icmp eq i64 %status1, 0, !dbg !54
  %eq.i64 = zext i1 %eq to i64, !dbg !54
  %cond = trunc i64 %eq.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !56
  %eq3 = icmp eq i64 %status2, 1, !dbg !56
  %eq.i644 = zext i1 %eq3 to i64, !dbg !56
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !56
  br i1 %cond5, label %then6, label %else7, !dbg !56

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !57

else7:                                            ; preds = %merge
  br label %merge8, !dbg !57

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !57
  %eq10 = icmp eq i64 %status9, 2, !dbg !57
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !57
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !57
  br i1 %cond12, label %then13, label %else14, !dbg !57

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !58

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !58

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !58
  %eq17 = icmp eq i64 %status16, 3, !dbg !58
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !58
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !58
  br i1 %cond19, label %then20, label %else21, !dbg !58

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !59

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !59

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !60
}

define ptr @rbe_create_job(ptr %0, ptr %1) !dbg !61 {
entry:
  %module = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %module, align 8, !dbg !60
  %target = alloca ptr, align 8, !dbg !60
  store ptr %1, ptr %target, align 8, !dbg !60
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !62
  %module1 = load ptr, ptr %module, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %module1 to i64, !dbg !62
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !62
  store i64 %v.i64, ptr %field2, align 8, !dbg !62
  %target3 = load ptr, ptr %target, align 8, !dbg !62
  %v.i644 = ptrtoint ptr %target3 to i64, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !62
  store i64 %v.i644, ptr %field5, align 8, !dbg !62
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !62
  store i64 0, ptr %field6, align 8, !dbg !62
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !62
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !62
  store i64 0, ptr %field8, align 8, !dbg !62
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !62
  store i64 0, ptr %field9, align 8, !dbg !62
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !62
  store i64 0, ptr %field10, align 8, !dbg !62
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !62
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !62
  ret ptr %ret.ptr, !dbg !62
}

define ptr @rbe_job_status_name(i64 %0) !dbg !63 {
entry:
  %status = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %status, align 8, !dbg !62
  %status1 = load i64, ptr %status, align 8, !dbg !62
  %eq = icmp eq i64 %status1, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !64
  %eq3 = icmp eq i64 %status2, 1, !dbg !64
  %eq.i644 = zext i1 %eq3 to i64, !dbg !64
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !64
  br i1 %cond5, label %then6, label %else7, !dbg !64

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !65

else7:                                            ; preds = %merge
  br label %merge8, !dbg !65

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !65
  %eq10 = icmp eq i64 %status9, 2, !dbg !65
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !65
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !65
  br i1 %cond12, label %then13, label %else14, !dbg !65

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !66

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !66

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !66
  %eq17 = icmp eq i64 %status16, 3, !dbg !66
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !66
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !66
  br i1 %cond19, label %then20, label %else21, !dbg !66

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !67

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !67

merge22:                                          ; preds = %else21
  %status23 = load i64, ptr %status, align 8, !dbg !67
  %eq24 = icmp eq i64 %status23, 4, !dbg !67
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !67
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !67
  br i1 %cond26, label %then27, label %else28, !dbg !67

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !68

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !68

merge29:                                          ; preds = %else28
  %status30 = load i64, ptr %status, align 8, !dbg !68
  %eq31 = icmp eq i64 %status30, 5, !dbg !68
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !68
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !68
  br i1 %cond33, label %then34, label %else35, !dbg !68

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !69

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !69

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !70
}

define i64 @rbe_assign_job(ptr %0, ptr %1) !dbg !71 {
entry:
  %cluster = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %cluster, align 8, !dbg !70
  %job = alloca ptr, align 8, !dbg !70
  store ptr %1, ptr %job, align 8, !dbg !70
  %best_idx = alloca i64, align 8, !dbg !82
  store i64 -1, ptr %best_idx, align 8, !dbg !82
    #dbg_declare(ptr %best_idx, !73, !DIExpression(), !83)
  %best_spare = alloca i64, align 8, !dbg !84
  store i64 0, ptr %best_spare, align 8, !dbg !84
    #dbg_declare(ptr %best_spare, !74, !DIExpression(), !85)
  %i = alloca i64, align 8, !dbg !86
  store i64 0, ptr %i, align 8, !dbg !86
    #dbg_declare(ptr %i, !75, !DIExpression(), !87)
  br label %while.cond, !dbg !88

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !88
  %cluster2 = load ptr, ptr %cluster, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %cluster2 to i64, !dbg !88
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !88
  %workers = load i64, ptr %field, align 8, !dbg !88
  %call = call i64 @List.len(i64 %workers), !dbg !88
  %lt = icmp slt i64 %i1, %call, !dbg !88
  %lt.i64 = zext i1 %lt to i64, !dbg !88
  %cond = trunc i64 %lt.i64 to i1, !dbg !88
  br i1 %cond, label %while.body, label %while.end, !dbg !88

while.body:                                       ; preds = %while.cond
  %cluster3 = load ptr, ptr %cluster, align 8, !dbg !89
  %v.i644 = ptrtoint ptr %cluster3 to i64, !dbg !89
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !89
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !89
  %workers7 = load i64, ptr %field6, align 8, !dbg !89
  %i8 = load i64, ptr %i, align 8, !dbg !89
  %idx = call i64 @List.__index(i64 %workers7, i64 %i8), !dbg !89
  %w = alloca i64, align 8, !dbg !89
  store i64 %idx, ptr %w, align 8, !dbg !89
    #dbg_declare(ptr %w, !76, !DIExpression(), !90)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !89
  %fget = call i64 @RbeJob.__field_get_status(ptr %f.ptr), !dbg !89
  %eq = icmp eq i64 %fget, 0, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond9, label %then, label %else, !dbg !89

while.end:                                        ; preds = %while.cond
  %best_idx38 = load i64, ptr %best_idx, align 8, !dbg !91
  %lt39 = icmp slt i64 %best_idx38, 0, !dbg !91
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !91
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !91
  br i1 %cond41, label %then42, label %else43, !dbg !91

then:                                             ; preds = %while.body
  %f.ptr10 = inttoptr i64 %idx to ptr, !dbg !92
  %fget11 = call i64 @RbeWorker.__field_get_capacity(ptr %f.ptr10), !dbg !92
  %f.ptr12 = inttoptr i64 %idx to ptr, !dbg !92
  %fget13 = call i64 @RbeWorker.__field_get_current_load(ptr %f.ptr12), !dbg !92
  %sub = sub i64 %fget11, %fget13, !dbg !92
  %spare = alloca i64, align 8, !dbg !92
  store i64 %sub, ptr %spare, align 8, !dbg !92
    #dbg_declare(ptr %spare, !77, !DIExpression(), !93)
  %gt = icmp sgt i64 %sub, 0, !dbg !92
  %gt.i64 = zext i1 %gt to i64, !dbg !92
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !92
  br i1 %cond14, label %then15, label %else16, !dbg !92

else:                                             ; preds = %while.body
  br label %merge, !dbg !94

merge:                                            ; preds = %else, %merge17
  %ifval36 = phi i64 [ %ifval35, %merge17 ], [ 0, %else ], !dbg !94
  %i37 = load i64, ptr %i, align 8, !dbg !91
  %add = add i64 %i37, 1, !dbg !91
  store i64 %add, ptr %i, align 8, !dbg !91
  br label %while.cond, !dbg !91

then15:                                           ; preds = %then
  %best_idx18 = load i64, ptr %best_idx, align 8, !dbg !92
  %lt19 = icmp slt i64 %best_idx18, 0, !dbg !92
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !92
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !92
  br i1 %cond21, label %then22, label %else23, !dbg !92

else16:                                           ; preds = %then
  br label %merge17, !dbg !94

merge17:                                          ; preds = %else16, %merge24
  %ifval35 = phi i64 [ %ifval34, %merge24 ], [ 0, %else16 ], !dbg !94
  br label %merge, !dbg !94

then22:                                           ; preds = %then15
  %i25 = load i64, ptr %i, align 8, !dbg !95
  store i64 %i25, ptr %best_idx, align 8, !dbg !95
  store i64 %sub, ptr %best_spare, align 8, !dbg !96
  br label %merge24, !dbg !96

else23:                                           ; preds = %then15
  %best_spare26 = load i64, ptr %best_spare, align 8, !dbg !96
  %gt27 = icmp sgt i64 %sub, %best_spare26, !dbg !96
  %gt.i6428 = zext i1 %gt27 to i64, !dbg !96
  %cond29 = trunc i64 %gt.i6428 to i1, !dbg !96
  br i1 %cond29, label %then30, label %else31, !dbg !96

merge24:                                          ; preds = %merge32, %then22
  %ifval34 = phi i64 [ %sub, %then22 ], [ %ifval, %merge32 ], !dbg !94
  br label %merge17, !dbg !94

then30:                                           ; preds = %else23
  %i33 = load i64, ptr %i, align 8, !dbg !97
  store i64 %i33, ptr %best_idx, align 8, !dbg !97
  store i64 %sub, ptr %best_spare, align 8, !dbg !94
  br label %merge32, !dbg !94

else31:                                           ; preds = %else23
  br label %merge32, !dbg !94

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %sub, %then30 ], [ 0, %else31 ], !dbg !94
  br label %merge24, !dbg !94

then42:                                           ; preds = %while.end
  ret i64 0, !dbg !98

else43:                                           ; preds = %while.end
  br label %merge44, !dbg !98

merge44:                                          ; preds = %else43
  %new_workers = alloca i64, align 8, !dbg !99
  %call45 = call i64 @List.new(), !dbg !99
  store i64 %call45, ptr %new_workers, align 8, !dbg !99
    #dbg_declare(ptr %new_workers, !78, !DIExpression(), !100)
  %wi = alloca i64, align 8, !dbg !101
  store i64 0, ptr %wi, align 8, !dbg !101
    #dbg_declare(ptr %wi, !79, !DIExpression(), !102)
  br label %while.cond46, !dbg !103

while.cond46:                                     ; preds = %merge74, %merge44
  %wi49 = load i64, ptr %wi, align 8, !dbg !103
  %cluster50 = load ptr, ptr %cluster, align 8, !dbg !103
  %v.i6451 = ptrtoint ptr %cluster50 to i64, !dbg !103
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !103
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !103
  %workers54 = load i64, ptr %field53, align 8, !dbg !103
  %call55 = call i64 @List.len(i64 %workers54), !dbg !103
  %lt56 = icmp slt i64 %wi49, %call55, !dbg !103
  %lt.i6457 = zext i1 %lt56 to i64, !dbg !103
  %cond58 = trunc i64 %lt.i6457 to i1, !dbg !103
  br i1 %cond58, label %while.body47, label %while.end48, !dbg !103

while.body47:                                     ; preds = %while.cond46
  %cluster59 = load ptr, ptr %cluster, align 8, !dbg !104
  %v.i6460 = ptrtoint ptr %cluster59 to i64, !dbg !104
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !104
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !104
  %workers63 = load i64, ptr %field62, align 8, !dbg !104
  %wi64 = load i64, ptr %wi, align 8, !dbg !104
  %idx65 = call i64 @List.__index(i64 %workers63, i64 %wi64), !dbg !104
  %w66 = alloca i64, align 8, !dbg !104
  store i64 %idx65, ptr %w66, align 8, !dbg !104
    #dbg_declare(ptr %w66, !80, !DIExpression(), !105)
  %wi67 = load i64, ptr %wi, align 8, !dbg !104
  %best_idx68 = load i64, ptr %best_idx, align 8, !dbg !104
  %eq69 = icmp eq i64 %wi67, %best_idx68, !dbg !104
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !104
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !104
  br i1 %cond71, label %then72, label %else73, !dbg !104

while.end48:                                      ; preds = %while.cond46
  %new_workers101 = load i64, ptr %new_workers, align 8, !dbg !106
  %cluster102 = load ptr, ptr %cluster, align 8, !dbg !106
  %v.i64103 = ptrtoint ptr %cluster102 to i64, !dbg !106
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !106
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 0, !dbg !106
  store i64 %new_workers101, ptr %field105, align 8, !dbg !106
  %cluster106 = load ptr, ptr %cluster, align 8, !dbg !107
  %v.i64107 = ptrtoint ptr %cluster106 to i64, !dbg !107
  %s.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !107
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 0, !dbg !107
  %workers110 = load i64, ptr %field109, align 8, !dbg !107
  %best_idx111 = load i64, ptr %best_idx, align 8, !dbg !107
  %idx112 = call i64 @List.__index(i64 %workers110, i64 %best_idx111), !dbg !107
  %chosen = alloca i64, align 8, !dbg !107
  store i64 %idx112, ptr %chosen, align 8, !dbg !107
    #dbg_declare(ptr %chosen, !81, !DIExpression(), !108)
  %cluster113 = load ptr, ptr %cluster, align 8, !dbg !107
  %v.i64114 = ptrtoint ptr %cluster113 to i64, !dbg !107
  %s.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !107
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 1, !dbg !107
  %jobs = load i64, ptr %field116, align 8, !dbg !107
  %struct117 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !107
  %job118 = load ptr, ptr %job, align 8, !dbg !107
  %v.i64119 = ptrtoint ptr %job118 to i64, !dbg !107
  %s.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !107
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 0, !dbg !107
  %id = load i64, ptr %field121, align 8, !dbg !107
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 0, !dbg !107
  store i64 %id, ptr %field122, align 8, !dbg !107
  %job123 = load ptr, ptr %job, align 8, !dbg !107
  %v.i64124 = ptrtoint ptr %job123 to i64, !dbg !107
  %s.ptr125 = inttoptr i64 %v.i64124 to ptr, !dbg !107
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 1, !dbg !107
  %source_module = load i64, ptr %field126, align 8, !dbg !107
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 1, !dbg !107
  store i64 %source_module, ptr %field127, align 8, !dbg !107
  %job128 = load ptr, ptr %job, align 8, !dbg !107
  %v.i64129 = ptrtoint ptr %job128 to i64, !dbg !107
  %s.ptr130 = inttoptr i64 %v.i64129 to ptr, !dbg !107
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 2, !dbg !107
  %target = load i64, ptr %field131, align 8, !dbg !107
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 2, !dbg !107
  store i64 %target, ptr %field132, align 8, !dbg !107
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 3, !dbg !107
  store i64 1, ptr %field133, align 8, !dbg !107
  %f.ptr134 = inttoptr i64 %idx112 to ptr, !dbg !107
  %fget135 = call i64 @RbeJob.__field_get_id(ptr %f.ptr134), !dbg !107
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 4, !dbg !107
  store i64 %fget135, ptr %field136, align 8, !dbg !107
  %job137 = load ptr, ptr %job, align 8, !dbg !107
  %v.i64138 = ptrtoint ptr %job137 to i64, !dbg !107
  %s.ptr139 = inttoptr i64 %v.i64138 to ptr, !dbg !107
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 5, !dbg !107
  %created_at = load i64, ptr %field140, align 8, !dbg !107
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 5, !dbg !107
  store i64 %created_at, ptr %field141, align 8, !dbg !107
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 6, !dbg !107
  store i64 0, ptr %field142, align 8, !dbg !107
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct117, i32 0, i32 7, !dbg !107
  store i64 0, ptr %field143, align 8, !dbg !107
  %struct.i64144 = ptrtoint ptr %struct117 to i64, !dbg !107
  %call145 = call i64 @List.push(i64 %jobs, i64 %struct.i64144), !dbg !107
  %cluster146 = load ptr, ptr %cluster, align 8, !dbg !109
  %v.i64147 = ptrtoint ptr %cluster146 to i64, !dbg !109
  %s.ptr148 = inttoptr i64 %v.i64147 to ptr, !dbg !109
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 3, !dbg !109
  %stats = load i64, ptr %field149, align 8, !dbg !109
  %s.ptr150 = inttoptr i64 %stats to ptr, !dbg !109
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 0, !dbg !109
  %total_jobs = load i64, ptr %field151, align 8, !dbg !109
  %add152 = add i64 %total_jobs, 1, !dbg !109
  %cluster153 = load ptr, ptr %cluster, align 8, !dbg !109
  %v.i64154 = ptrtoint ptr %cluster153 to i64, !dbg !109
  %s.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !109
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 3, !dbg !109
  %stats157 = load i64, ptr %field156, align 8, !dbg !109
  %s.ptr158 = inttoptr i64 %stats157 to ptr, !dbg !109
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 0, !dbg !109
  %total_jobs160 = load i64, ptr %field159, align 8, !dbg !109
  ret i64 1, !dbg !110

then72:                                           ; preds = %while.body47
  %new_workers75 = load i64, ptr %new_workers, align 8, !dbg !104
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !104
  %f.ptr76 = inttoptr i64 %idx65 to ptr, !dbg !104
  %fget77 = call i64 @RbeJob.__field_get_id(ptr %f.ptr76), !dbg !104
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !104
  store i64 %fget77, ptr %field78, align 8, !dbg !104
  %f.ptr79 = inttoptr i64 %idx65 to ptr, !dbg !104
  %fget80 = call i64 @RbeWorker.__field_get_address(ptr %f.ptr79), !dbg !104
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !104
  store i64 %fget80, ptr %field81, align 8, !dbg !104
  %f.ptr82 = inttoptr i64 %idx65 to ptr, !dbg !104
  %fget83 = call i64 @RbeJob.__field_get_status(ptr %f.ptr82), !dbg !104
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !104
  store i64 %fget83, ptr %field84, align 8, !dbg !104
  %f.ptr85 = inttoptr i64 %idx65 to ptr, !dbg !104
  %fget86 = call i64 @RbeWorker.__field_get_capacity(ptr %f.ptr85), !dbg !104
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !104
  store i64 %fget86, ptr %field87, align 8, !dbg !104
  %f.ptr88 = inttoptr i64 %idx65 to ptr, !dbg !104
  %fget89 = call i64 @RbeWorker.__field_get_current_load(ptr %f.ptr88), !dbg !104
  %add90 = add i64 %fget89, 1, !dbg !104
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !104
  store i64 %add90, ptr %field91, align 8, !dbg !104
  %f.ptr92 = inttoptr i64 %idx65 to ptr, !dbg !104
  %fget93 = call i64 @RbeWorker.__field_get_last_heartbeat(ptr %f.ptr92), !dbg !104
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !104
  store i64 %fget93, ptr %field94, align 8, !dbg !104
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !104
  %call95 = call i64 @List.push(i64 %new_workers75, i64 %struct.i64), !dbg !104
  br label %merge74, !dbg !104

else73:                                           ; preds = %while.body47
  %new_workers96 = load i64, ptr %new_workers, align 8, !dbg !104
  %call97 = call i64 @List.push(i64 %new_workers96, i64 %idx65), !dbg !104
  br label %merge74, !dbg !104

merge74:                                          ; preds = %else73, %then72
  %ifval98 = phi i64 [ %call95, %then72 ], [ %call97, %else73 ], !dbg !104
  %wi99 = load i64, ptr %wi, align 8, !dbg !111
  %add100 = add i64 %wi99, 1, !dbg !111
  store i64 %add100, ptr %wi, align 8, !dbg !111
  br label %while.cond46, !dbg !111
}

declare i64 @List.__index(i64, i64)

define ptr @rbe_validate_config(ptr %0) !dbg !112 {
entry:
  %config = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %config, align 8, !dbg !110
  %errors = alloca i64, align 8, !dbg !117
  %call = call i64 @List.new(), !dbg !117
  store i64 %call, ptr %errors, align 8, !dbg !117
    #dbg_declare(ptr %errors, !114, !DIExpression(), !118)
  %warnings = alloca i64, align 8, !dbg !119
  %call1 = call i64 @List.new(), !dbg !119
  store i64 %call1, ptr %warnings, align 8, !dbg !119
    #dbg_declare(ptr %warnings, !115, !DIExpression(), !120)
  %config2 = load ptr, ptr %config, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %max_workers = load i64, ptr %field, align 8, !dbg !119
  %le = icmp sle i64 %max_workers, 0, !dbg !119
  %le.i64 = zext i1 %le to i64, !dbg !119
  %cond = trunc i64 %le.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  %errors3 = load i64, ptr %errors, align 8, !dbg !119
  %call4 = call i64 @List.push(i64 %errors3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !119
  br label %merge, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !119
  %config5 = load ptr, ptr %config, align 8, !dbg !119
  %v.i646 = ptrtoint ptr %config5 to i64, !dbg !119
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !119
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !119
  %max_retries = load i64, ptr %field8, align 8, !dbg !119
  %lt = icmp slt i64 %max_retries, 0, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !119
  br i1 %cond9, label %then10, label %else11, !dbg !119

then10:                                           ; preds = %merge
  %errors13 = load i64, ptr %errors, align 8, !dbg !119
  %call14 = call i64 @List.push(i64 %errors13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !119
  br label %merge12, !dbg !119

else11:                                           ; preds = %merge
  br label %merge12, !dbg !119

merge12:                                          ; preds = %else11, %then10
  %ifval15 = phi i64 [ %call14, %then10 ], [ 0, %else11 ], !dbg !119
  %config16 = load ptr, ptr %config, align 8, !dbg !119
  %v.i6417 = ptrtoint ptr %config16 to i64, !dbg !119
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !119
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !119
  %timeout_secs = load i64, ptr %field19, align 8, !dbg !119
  %le20 = icmp sle i64 %timeout_secs, 0, !dbg !119
  %le.i6421 = zext i1 %le20 to i64, !dbg !119
  %cond22 = trunc i64 %le.i6421 to i1, !dbg !119
  br i1 %cond22, label %then23, label %else24, !dbg !119

then23:                                           ; preds = %merge12
  %errors26 = load i64, ptr %errors, align 8, !dbg !119
  %call27 = call i64 @List.push(i64 %errors26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !119
  br label %merge25, !dbg !119

else24:                                           ; preds = %merge12
  br label %merge25, !dbg !119

merge25:                                          ; preds = %else24, %then23
  %ifval28 = phi i64 [ %call27, %then23 ], [ 0, %else24 ], !dbg !119
  %config29 = load ptr, ptr %config, align 8, !dbg !119
  %v.i6430 = ptrtoint ptr %config29 to i64, !dbg !119
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !119
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !119
  %heartbeat_interval = load i64, ptr %field32, align 8, !dbg !119
  %le33 = icmp sle i64 %heartbeat_interval, 0, !dbg !119
  %le.i6434 = zext i1 %le33 to i64, !dbg !119
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !119
  br i1 %cond35, label %then36, label %else37, !dbg !119

then36:                                           ; preds = %merge25
  %errors39 = load i64, ptr %errors, align 8, !dbg !119
  %call40 = call i64 @List.push(i64 %errors39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !119
  br label %merge38, !dbg !119

else37:                                           ; preds = %merge25
  br label %merge38, !dbg !119

merge38:                                          ; preds = %else37, %then36
  %ifval41 = phi i64 [ %call40, %then36 ], [ 0, %else37 ], !dbg !119
  %config42 = load ptr, ptr %config, align 8, !dbg !119
  %v.i6443 = ptrtoint ptr %config42 to i64, !dbg !119
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !119
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 4, !dbg !119
  %artifact_cache_dir = load i64, ptr %field45, align 8, !dbg !119
  %call46 = call i64 @len(i64 %artifact_cache_dir), !dbg !119
  %eq = icmp eq i64 %call46, 0, !dbg !119
  %eq.i64 = zext i1 %eq to i64, !dbg !119
  %cond47 = trunc i64 %eq.i64 to i1, !dbg !119
  br i1 %cond47, label %then48, label %else49, !dbg !119

then48:                                           ; preds = %merge38
  %errors51 = load i64, ptr %errors, align 8, !dbg !119
  %call52 = call i64 @List.push(i64 %errors51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !119
  br label %merge50, !dbg !119

else49:                                           ; preds = %merge38
  br label %merge50, !dbg !119

merge50:                                          ; preds = %else49, %then48
  %ifval53 = phi i64 [ %call52, %then48 ], [ 0, %else49 ], !dbg !119
  %config54 = load ptr, ptr %config, align 8, !dbg !119
  %v.i6455 = ptrtoint ptr %config54 to i64, !dbg !119
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !119
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !119
  %max_workers58 = load i64, ptr %field57, align 8, !dbg !119
  %gt = icmp sgt i64 %max_workers58, 256, !dbg !119
  %gt.i64 = zext i1 %gt to i64, !dbg !119
  %cond59 = trunc i64 %gt.i64 to i1, !dbg !119
  br i1 %cond59, label %then60, label %else61, !dbg !119

then60:                                           ; preds = %merge50
  %warnings63 = load i64, ptr %warnings, align 8, !dbg !119
  %call64 = call i64 @List.push(i64 %warnings63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !119
  br label %merge62, !dbg !119

else61:                                           ; preds = %merge50
  br label %merge62, !dbg !119

merge62:                                          ; preds = %else61, %then60
  %ifval65 = phi i64 [ %call64, %then60 ], [ 0, %else61 ], !dbg !119
  %config66 = load ptr, ptr %config, align 8, !dbg !119
  %v.i6467 = ptrtoint ptr %config66 to i64, !dbg !119
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !119
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 2, !dbg !119
  %timeout_secs70 = load i64, ptr %field69, align 8, !dbg !119
  %gt71 = icmp sgt i64 %timeout_secs70, 3600, !dbg !119
  %gt.i6472 = zext i1 %gt71 to i64, !dbg !119
  %cond73 = trunc i64 %gt.i6472 to i1, !dbg !119
  br i1 %cond73, label %then74, label %else75, !dbg !119

then74:                                           ; preds = %merge62
  %warnings77 = load i64, ptr %warnings, align 8, !dbg !119
  %call78 = call i64 @List.push(i64 %warnings77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !119
  br label %merge76, !dbg !119

else75:                                           ; preds = %merge62
  br label %merge76, !dbg !119

merge76:                                          ; preds = %else75, %then74
  %ifval79 = phi i64 [ %call78, %then74 ], [ 0, %else75 ], !dbg !119
  %is_valid = alloca i64, align 8, !dbg !121
  store i64 1, ptr %is_valid, align 8, !dbg !121
    #dbg_declare(ptr %is_valid, !116, !DIExpression(), !122)
  %errors80 = load i64, ptr %errors, align 8, !dbg !121
  %call81 = call i64 @List.len(i64 %errors80), !dbg !121
  %gt82 = icmp sgt i64 %call81, 0, !dbg !121
  %gt.i6483 = zext i1 %gt82 to i64, !dbg !121
  %cond84 = trunc i64 %gt.i6483 to i1, !dbg !121
  br i1 %cond84, label %then85, label %else86, !dbg !121

then85:                                           ; preds = %merge76
  store i64 0, ptr %is_valid, align 8, !dbg !123
  br label %merge87, !dbg !123

else86:                                           ; preds = %merge76
  br label %merge87, !dbg !123

merge87:                                          ; preds = %else86, %then85
  %ifval88 = phi i64 [ 0, %then85 ], [ 0, %else86 ], !dbg !123
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !124
  %is_valid89 = load i64, ptr %is_valid, align 8, !dbg !124
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !124
  store i64 %is_valid89, ptr %field90, align 8, !dbg !124
  %errors91 = load i64, ptr %errors, align 8, !dbg !124
  %call92 = call i64 @List.len(i64 %errors91), !dbg !124
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !124
  store i64 %call92, ptr %field93, align 8, !dbg !124
  %errors94 = load i64, ptr %errors, align 8, !dbg !124
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !124
  store i64 %errors94, ptr %field95, align 8, !dbg !124
  %warnings96 = load i64, ptr %warnings, align 8, !dbg !124
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !124
  store i64 %warnings96, ptr %field97, align 8, !dbg !124
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !124
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !124
  ret ptr %ret.ptr, !dbg !124
}

define ptr @rbe_validate_cluster(ptr %0) !dbg !125 {
entry:
  %cluster = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %cluster, align 8, !dbg !124
  %errors = alloca i64, align 8, !dbg !135
  %call = call i64 @List.new(), !dbg !135
  store i64 %call, ptr %errors, align 8, !dbg !135
    #dbg_declare(ptr %errors, !127, !DIExpression(), !136)
  %warnings = alloca i64, align 8, !dbg !137
  %call1 = call i64 @List.new(), !dbg !137
  store i64 %call1, ptr %warnings, align 8, !dbg !137
    #dbg_declare(ptr %warnings, !128, !DIExpression(), !138)
  %cluster2 = load ptr, ptr %cluster, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %cluster2 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !139
  %config = load i64, ptr %field, align 8, !dbg !139
  %a.ptr = inttoptr i64 %config to ptr, !dbg !139
  %call3 = call ptr @rbe_validate_config(ptr %a.ptr), !dbg !139
  %r.i64 = ptrtoint ptr %call3 to i64, !dbg !139
  %cfg_v = alloca i64, align 8, !dbg !139
  store i64 %r.i64, ptr %cfg_v, align 8, !dbg !139
    #dbg_declare(ptr %cfg_v, !129, !DIExpression(), !140)
  %ei = alloca i64, align 8, !dbg !141
  store i64 0, ptr %ei, align 8, !dbg !141
    #dbg_declare(ptr %ei, !130, !DIExpression(), !142)
  br label %while.cond, !dbg !143

while.cond:                                       ; preds = %while.body, %entry
  %ei4 = load i64, ptr %ei, align 8, !dbg !143
  %s.ptr5 = inttoptr i64 %r.i64 to ptr, !dbg !143
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !143
  %errors7 = load i64, ptr %field6, align 8, !dbg !143
  %call8 = call i64 @List.len(i64 %errors7), !dbg !143
  %lt = icmp slt i64 %ei4, %call8, !dbg !143
  %lt.i64 = zext i1 %lt to i64, !dbg !143
  %cond = trunc i64 %lt.i64 to i1, !dbg !143
  br i1 %cond, label %while.body, label %while.end, !dbg !143

while.body:                                       ; preds = %while.cond
  %errors9 = load i64, ptr %errors, align 8, !dbg !143
  %s.ptr10 = inttoptr i64 %r.i64 to ptr, !dbg !143
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !143
  %errors12 = load i64, ptr %field11, align 8, !dbg !143
  %ei13 = load i64, ptr %ei, align 8, !dbg !143
  %idx = call i64 @List.__index(i64 %errors12, i64 %ei13), !dbg !143
  %call14 = call i64 @List.push(i64 %errors9, i64 %idx), !dbg !143
  %ei15 = load i64, ptr %ei, align 8, !dbg !144
  %add = add i64 %ei15, 1, !dbg !144
  store i64 %add, ptr %ei, align 8, !dbg !144
  br label %while.cond, !dbg !144

while.end:                                        ; preds = %while.cond
  %wi = alloca i64, align 8, !dbg !145
  store i64 0, ptr %wi, align 8, !dbg !145
    #dbg_declare(ptr %wi, !131, !DIExpression(), !146)
  br label %while.cond16, !dbg !147

while.cond16:                                     ; preds = %while.body17, %while.end
  %wi19 = load i64, ptr %wi, align 8, !dbg !147
  %s.ptr20 = inttoptr i64 %r.i64 to ptr, !dbg !147
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !147
  %warnings22 = load i64, ptr %field21, align 8, !dbg !147
  %call23 = call i64 @List.len(i64 %warnings22), !dbg !147
  %lt24 = icmp slt i64 %wi19, %call23, !dbg !147
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !147
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !147
  br i1 %cond26, label %while.body17, label %while.end18, !dbg !147

while.body17:                                     ; preds = %while.cond16
  %warnings27 = load i64, ptr %warnings, align 8, !dbg !147
  %s.ptr28 = inttoptr i64 %r.i64 to ptr, !dbg !147
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !147
  %warnings30 = load i64, ptr %field29, align 8, !dbg !147
  %wi31 = load i64, ptr %wi, align 8, !dbg !147
  %idx32 = call i64 @List.__index(i64 %warnings30, i64 %wi31), !dbg !147
  %call33 = call i64 @List.push(i64 %warnings27, i64 %idx32), !dbg !147
  %wi34 = load i64, ptr %wi, align 8, !dbg !148
  %add35 = add i64 %wi34, 1, !dbg !148
  store i64 %add35, ptr %wi, align 8, !dbg !148
  br label %while.cond16, !dbg !148

while.end18:                                      ; preds = %while.cond16
  %cluster36 = load ptr, ptr %cluster, align 8, !dbg !148
  %v.i6437 = ptrtoint ptr %cluster36 to i64, !dbg !148
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !148
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !148
  %workers = load i64, ptr %field39, align 8, !dbg !148
  %call40 = call i64 @List.len(i64 %workers), !dbg !148
  %eq = icmp eq i64 %call40, 0, !dbg !148
  %eq.i64 = zext i1 %eq to i64, !dbg !148
  %cond41 = trunc i64 %eq.i64 to i1, !dbg !148
  br i1 %cond41, label %then, label %else, !dbg !148

then:                                             ; preds = %while.end18
  %errors42 = load i64, ptr %errors, align 8, !dbg !148
  %call43 = call i64 @List.push(i64 %errors42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !148
  br label %merge, !dbg !148

else:                                             ; preds = %while.end18
  br label %merge, !dbg !148

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call43, %then ], [ 0, %else ], !dbg !148
  %di = alloca i64, align 8, !dbg !149
  store i64 0, ptr %di, align 8, !dbg !149
    #dbg_declare(ptr %di, !132, !DIExpression(), !150)
  br label %while.cond44, !dbg !151

while.cond44:                                     ; preds = %while.end61, %merge
  %di47 = load i64, ptr %di, align 8, !dbg !151
  %cluster48 = load ptr, ptr %cluster, align 8, !dbg !151
  %v.i6449 = ptrtoint ptr %cluster48 to i64, !dbg !151
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !151
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !151
  %workers52 = load i64, ptr %field51, align 8, !dbg !151
  %call53 = call i64 @List.len(i64 %workers52), !dbg !151
  %lt54 = icmp slt i64 %di47, %call53, !dbg !151
  %lt.i6455 = zext i1 %lt54 to i64, !dbg !151
  %cond56 = trunc i64 %lt.i6455 to i1, !dbg !151
  br i1 %cond56, label %while.body45, label %while.end46, !dbg !151

while.body45:                                     ; preds = %while.cond44
  %dj = alloca i64, align 8, !dbg !152
  %di57 = load i64, ptr %di, align 8, !dbg !152
  %add58 = add i64 %di57, 1, !dbg !152
  store i64 %add58, ptr %dj, align 8, !dbg !152
    #dbg_declare(ptr %dj, !133, !DIExpression(), !153)
  br label %while.cond59, !dbg !154

while.end46:                                      ; preds = %while.cond44
  %cluster101 = load ptr, ptr %cluster, align 8, !dbg !155
  %v.i64102 = ptrtoint ptr %cluster101 to i64, !dbg !155
  %s.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !155
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 0, !dbg !155
  %workers105 = load i64, ptr %field104, align 8, !dbg !155
  %call106 = call i64 @List.len(i64 %workers105), !dbg !155
  %cluster107 = load ptr, ptr %cluster, align 8, !dbg !155
  %v.i64108 = ptrtoint ptr %cluster107 to i64, !dbg !155
  %s.ptr109 = inttoptr i64 %v.i64108 to ptr, !dbg !155
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 2, !dbg !155
  %config111 = load i64, ptr %field110, align 8, !dbg !155
  %s.ptr112 = inttoptr i64 %config111 to ptr, !dbg !155
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 0, !dbg !155
  %max_workers = load i64, ptr %field113, align 8, !dbg !155
  %gt = icmp sgt i64 %call106, %max_workers, !dbg !155
  %gt.i64 = zext i1 %gt to i64, !dbg !155
  %cond114 = trunc i64 %gt.i64 to i1, !dbg !155
  br i1 %cond114, label %then115, label %else116, !dbg !155

while.cond59:                                     ; preds = %merge93, %while.body45
  %dj62 = load i64, ptr %dj, align 8, !dbg !154
  %cluster63 = load ptr, ptr %cluster, align 8, !dbg !154
  %v.i6464 = ptrtoint ptr %cluster63 to i64, !dbg !154
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !154
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !154
  %workers67 = load i64, ptr %field66, align 8, !dbg !154
  %call68 = call i64 @List.len(i64 %workers67), !dbg !154
  %lt69 = icmp slt i64 %dj62, %call68, !dbg !154
  %lt.i6470 = zext i1 %lt69 to i64, !dbg !154
  %cond71 = trunc i64 %lt.i6470 to i1, !dbg !154
  br i1 %cond71, label %while.body60, label %while.end61, !dbg !154

while.body60:                                     ; preds = %while.cond59
  %cluster72 = load ptr, ptr %cluster, align 8, !dbg !154
  %v.i6473 = ptrtoint ptr %cluster72 to i64, !dbg !154
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !154
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !154
  %workers76 = load i64, ptr %field75, align 8, !dbg !154
  %di77 = load i64, ptr %di, align 8, !dbg !154
  %idx78 = call i64 @List.__index(i64 %workers76, i64 %di77), !dbg !154
  %f.ptr = inttoptr i64 %idx78 to ptr, !dbg !154
  %fget = call i64 @RbeJob.__field_get_id(ptr %f.ptr), !dbg !154
  %cluster79 = load ptr, ptr %cluster, align 8, !dbg !154
  %v.i6480 = ptrtoint ptr %cluster79 to i64, !dbg !154
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !154
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 0, !dbg !154
  %workers83 = load i64, ptr %field82, align 8, !dbg !154
  %dj84 = load i64, ptr %dj, align 8, !dbg !154
  %idx85 = call i64 @List.__index(i64 %workers83, i64 %dj84), !dbg !154
  %f.ptr86 = inttoptr i64 %idx85 to ptr, !dbg !154
  %fget87 = call i64 @RbeJob.__field_get_id(ptr %f.ptr86), !dbg !154
  %eq88 = icmp eq i64 %fget, %fget87, !dbg !154
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !154
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !154
  br i1 %cond90, label %then91, label %else92, !dbg !154

while.end61:                                      ; preds = %while.cond59
  %di99 = load i64, ptr %di, align 8, !dbg !155
  %add100 = add i64 %di99, 1, !dbg !155
  store i64 %add100, ptr %di, align 8, !dbg !155
  br label %while.cond44, !dbg !155

then91:                                           ; preds = %while.body60
  %errors94 = load i64, ptr %errors, align 8, !dbg !154
  %call95 = call i64 @List.push(i64 %errors94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !154
  br label %merge93, !dbg !154

else92:                                           ; preds = %while.body60
  br label %merge93, !dbg !154

merge93:                                          ; preds = %else92, %then91
  %ifval96 = phi i64 [ %call95, %then91 ], [ 0, %else92 ], !dbg !154
  %dj97 = load i64, ptr %dj, align 8, !dbg !156
  %add98 = add i64 %dj97, 1, !dbg !156
  store i64 %add98, ptr %dj, align 8, !dbg !156
  br label %while.cond59, !dbg !156

then115:                                          ; preds = %while.end46
  %warnings118 = load i64, ptr %warnings, align 8, !dbg !155
  %call119 = call i64 @List.push(i64 %warnings118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !155
  br label %merge117, !dbg !155

else116:                                          ; preds = %while.end46
  br label %merge117, !dbg !155

merge117:                                         ; preds = %else116, %then115
  %ifval120 = phi i64 [ %call119, %then115 ], [ 0, %else116 ], !dbg !155
  %is_valid = alloca i64, align 8, !dbg !157
  store i64 1, ptr %is_valid, align 8, !dbg !157
    #dbg_declare(ptr %is_valid, !134, !DIExpression(), !158)
  %errors121 = load i64, ptr %errors, align 8, !dbg !157
  %call122 = call i64 @List.len(i64 %errors121), !dbg !157
  %gt123 = icmp sgt i64 %call122, 0, !dbg !157
  %gt.i64124 = zext i1 %gt123 to i64, !dbg !157
  %cond125 = trunc i64 %gt.i64124 to i1, !dbg !157
  br i1 %cond125, label %then126, label %else127, !dbg !157

then126:                                          ; preds = %merge117
  store i64 0, ptr %is_valid, align 8, !dbg !159
  br label %merge128, !dbg !159

else127:                                          ; preds = %merge117
  br label %merge128, !dbg !159

merge128:                                         ; preds = %else127, %then126
  %ifval129 = phi i64 [ 0, %then126 ], [ 0, %else127 ], !dbg !159
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !160
  %is_valid130 = load i64, ptr %is_valid, align 8, !dbg !160
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !160
  store i64 %is_valid130, ptr %field131, align 8, !dbg !160
  %errors132 = load i64, ptr %errors, align 8, !dbg !160
  %call133 = call i64 @List.len(i64 %errors132), !dbg !160
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !160
  store i64 %call133, ptr %field134, align 8, !dbg !160
  %errors135 = load i64, ptr %errors, align 8, !dbg !160
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !160
  store i64 %errors135, ptr %field136, align 8, !dbg !160
  %warnings137 = load i64, ptr %warnings, align 8, !dbg !160
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !160
  store i64 %warnings137, ptr %field138, align 8, !dbg !160
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !160
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !160
  ret ptr %ret.ptr, !dbg !160
}

define i64 @rbe_compute_success_rate(ptr %0) !dbg !161 {
entry:
  %stats = alloca ptr, align 8, !dbg !160
  store ptr %0, ptr %stats, align 8, !dbg !160
  %stats1 = load ptr, ptr %stats, align 8, !dbg !160
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !160
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !160
  %total_jobs = load i64, ptr %field, align 8, !dbg !160
  %eq = icmp eq i64 %total_jobs, 0, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i64 0, !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %stats2 = load ptr, ptr %stats, align 8, !dbg !163
  %v.i643 = ptrtoint ptr %stats2 to i64, !dbg !163
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !163
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !163
  %completed_jobs = load i64, ptr %field5, align 8, !dbg !163
  %stats6 = load ptr, ptr %stats, align 8, !dbg !163
  %v.i647 = ptrtoint ptr %stats6 to i64, !dbg !163
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !163
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !163
  %total_jobs10 = load i64, ptr %field9, align 8, !dbg !163
  %div = sdiv i64 %completed_jobs, %total_jobs10, !dbg !163
  %mul = mul i64 %div, 100, !dbg !163
  %stats11 = load ptr, ptr %stats, align 8, !dbg !163
  %v.i6412 = ptrtoint ptr %stats11 to i64, !dbg !163
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !163
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !163
  %completed_jobs15 = load i64, ptr %field14, align 8, !dbg !163
  %stats16 = load ptr, ptr %stats, align 8, !dbg !163
  %v.i6417 = ptrtoint ptr %stats16 to i64, !dbg !163
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !163
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !163
  %total_jobs20 = load i64, ptr %field19, align 8, !dbg !163
  %rem = srem i64 %completed_jobs15, %total_jobs20, !dbg !163
  %mul21 = mul i64 %rem, 100, !dbg !163
  %stats22 = load ptr, ptr %stats, align 8, !dbg !163
  %v.i6423 = ptrtoint ptr %stats22 to i64, !dbg !163
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !163
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !163
  %total_jobs26 = load i64, ptr %field25, align 8, !dbg !163
  %div27 = sdiv i64 %mul21, %total_jobs26, !dbg !163
  %add = add i64 %mul, %div27, !dbg !163
  ret i64 %add, !dbg !163
}

define ptr @rbe_format_stats_text(ptr %0) !dbg !164 {
entry:
  %stats = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %stats, align 8, !dbg !163
  %out = alloca ptr, align 8, !dbg !168
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !168
    #dbg_declare(ptr %out, !166, !DIExpression(), !169)
  %out1 = load ptr, ptr %out, align 8, !dbg !170
  %concat = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !170
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !170
  %stats2 = load ptr, ptr %stats, align 8, !dbg !170
  %field = call i64 @RbeStats.__field_get_total_jobs(ptr %stats2), !dbg !170
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !170
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !170
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !170
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !170
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !170
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !170
  store i64 %concat.i646, ptr %out, align 8, !dbg !170
  %out7 = load ptr, ptr %out, align 8, !dbg !171
  %concat8 = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !171
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !171
  %stats10 = load ptr, ptr %stats, align 8, !dbg !171
  %field11 = call i64 @RbeStats.__field_get_completed_jobs(ptr %stats10), !dbg !171
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !171
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !171
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !171
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !171
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !171
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !171
  store i64 %concat.i6417, ptr %out, align 8, !dbg !171
  %out18 = load ptr, ptr %out, align 8, !dbg !172
  %concat19 = call ptr @__vela_string_concat(ptr %out18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !172
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !172
  %stats21 = load ptr, ptr %stats, align 8, !dbg !172
  %field22 = call i64 @RbeStats.__field_get_failed_jobs(ptr %stats21), !dbg !172
  %istr23 = call ptr @__vela_i64_to_string(i64 %field22), !dbg !172
  %istr.i6424 = ptrtoint ptr %istr23 to i64, !dbg !172
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %istr.i6424), !dbg !172
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !172
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !172
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !172
  store i64 %concat.i6428, ptr %out, align 8, !dbg !172
  %out29 = load ptr, ptr %out, align 8, !dbg !173
  %concat30 = call ptr @__vela_string_concat(ptr %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !173
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !173
  %stats32 = load ptr, ptr %stats, align 8, !dbg !173
  %field33 = call i64 @RbeStats.__field_get_retried_jobs(ptr %stats32), !dbg !173
  %istr34 = call ptr @__vela_i64_to_string(i64 %field33), !dbg !173
  %istr.i6435 = ptrtoint ptr %istr34 to i64, !dbg !173
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 %istr.i6435), !dbg !173
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !173
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !173
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !173
  store i64 %concat.i6439, ptr %out, align 8, !dbg !173
  %out40 = load ptr, ptr %out, align 8, !dbg !174
  %concat41 = call ptr @__vela_string_concat(ptr %out40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !174
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !174
  %stats43 = load ptr, ptr %stats, align 8, !dbg !174
  %field44 = call i64 @RbeStats.__field_get_total_build_time(ptr %stats43), !dbg !174
  %istr45 = call ptr @__vela_i64_to_string(i64 %field44), !dbg !174
  %istr.i6446 = ptrtoint ptr %istr45 to i64, !dbg !174
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %istr.i6446), !dbg !174
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !174
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !174
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !174
  store i64 %concat.i6450, ptr %out, align 8, !dbg !174
  %stats51 = load ptr, ptr %stats, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %stats51 to i64, !dbg !175
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %call = call i64 @rbe_compute_success_rate(ptr %a.ptr), !dbg !175
  %rate = alloca i64, align 8, !dbg !175
  store i64 %call, ptr %rate, align 8, !dbg !175
    #dbg_declare(ptr %rate, !167, !DIExpression(), !176)
  %out52 = load ptr, ptr %out, align 8, !dbg !177
  %concat53 = call ptr @__vela_string_concat(ptr %out52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !177
  %istr55 = call ptr @__vela_i64_to_string(i64 %call), !dbg !177
  %istr.i6456 = ptrtoint ptr %istr55 to i64, !dbg !177
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 %istr.i6456), !dbg !177
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !177
  %concat59 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !177
  store i64 %concat.i6460, ptr %out, align 8, !dbg !177
  %out61 = load ptr, ptr %out, align 8, !dbg !178
  %v.i6462 = ptrtoint ptr %out61 to i64, !dbg !178
  %ret.ptr = inttoptr i64 %v.i6462 to ptr, !dbg !178
  ret ptr %ret.ptr, !dbg !178
}

declare ptr @__vela_i64_to_string(i64)

define ptr @rbe_format_stats_json(ptr %0) !dbg !179 {
entry:
  %stats = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %stats, align 8, !dbg !178
  %lb = alloca i64, align 8, !dbg !186
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !186
    #dbg_declare(ptr %lb, !181, !DIExpression(), !187)
  %rb = alloca i64, align 8, !dbg !188
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !188
    #dbg_declare(ptr %rb, !182, !DIExpression(), !189)
  %q = alloca i64, align 8, !dbg !190
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !190
    #dbg_declare(ptr %q, !183, !DIExpression(), !191)
  %stats1 = load ptr, ptr %stats, align 8, !dbg !192
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !192
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !192
  %call = call i64 @rbe_compute_success_rate(ptr %a.ptr), !dbg !192
  %rate = alloca i64, align 8, !dbg !192
  store i64 %call, ptr %rate, align 8, !dbg !192
    #dbg_declare(ptr %rate, !184, !DIExpression(), !193)
  %out = alloca ptr, align 8, !dbg !194
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !194
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !194
  store i64 %concat.i64, ptr %out, align 8, !dbg !194
    #dbg_declare(ptr %out, !185, !DIExpression(), !195)
  %out2 = load ptr, ptr %out, align 8, !dbg !196
  %concat3 = call ptr @__vela_string_concat(ptr %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !196
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !196
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !196
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !196
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !196
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !196
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !196
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !196
  %stats13 = load ptr, ptr %stats, align 8, !dbg !196
  %field = call i64 @RbeStats.__field_get_total_jobs(ptr %stats13), !dbg !196
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !196
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !196
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 %istr.i64), !dbg !196
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !196
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !196
  store i64 %concat.i6417, ptr %out, align 8, !dbg !196
  %out18 = load ptr, ptr %out, align 8, !dbg !197
  %concat19 = call ptr @__vela_string_concat(ptr %out18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !197
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !197
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !197
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !197
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !197
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !197
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !197
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !197
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !197
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !197
  %stats29 = load ptr, ptr %stats, align 8, !dbg !197
  %field30 = call i64 @RbeStats.__field_get_completed_jobs(ptr %stats29), !dbg !197
  %istr31 = call ptr @__vela_i64_to_string(i64 %field30), !dbg !197
  %istr.i6432 = ptrtoint ptr %istr31 to i64, !dbg !197
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 %istr.i6432), !dbg !197
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !197
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !197
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !197
  store i64 %concat.i6436, ptr %out, align 8, !dbg !197
  %out37 = load ptr, ptr %out, align 8, !dbg !198
  %concat38 = call ptr @__vela_string_concat(ptr %out37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !198
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !198
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !198
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !198
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !198
  %stats48 = load ptr, ptr %stats, align 8, !dbg !198
  %field49 = call i64 @RbeStats.__field_get_failed_jobs(ptr %stats48), !dbg !198
  %istr50 = call ptr @__vela_i64_to_string(i64 %field49), !dbg !198
  %istr.i6451 = ptrtoint ptr %istr50 to i64, !dbg !198
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 %istr.i6451), !dbg !198
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !198
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !198
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !198
  store i64 %concat.i6455, ptr %out, align 8, !dbg !198
  %out56 = load ptr, ptr %out, align 8, !dbg !199
  %concat57 = call ptr @__vela_string_concat(ptr %out56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !199
  %concat59 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !199
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6460, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !199
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !199
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !199
  %stats67 = load ptr, ptr %stats, align 8, !dbg !199
  %field68 = call i64 @RbeStats.__field_get_retried_jobs(ptr %stats67), !dbg !199
  %istr69 = call ptr @__vela_i64_to_string(i64 %field68), !dbg !199
  %istr.i6470 = ptrtoint ptr %istr69 to i64, !dbg !199
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 %istr.i6470), !dbg !199
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !199
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !199
  store i64 %concat.i6474, ptr %out, align 8, !dbg !199
  %out75 = load ptr, ptr %out, align 8, !dbg !200
  %concat76 = call ptr @__vela_string_concat(ptr %out75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !200
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !200
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !200
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !200
  %concat84 = call ptr @__vela_string_concat(i64 %concat.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !200
  %stats86 = load ptr, ptr %stats, align 8, !dbg !200
  %field87 = call i64 @RbeStats.__field_get_total_build_time(ptr %stats86), !dbg !200
  %istr88 = call ptr @__vela_i64_to_string(i64 %field87), !dbg !200
  %istr.i6489 = ptrtoint ptr %istr88 to i64, !dbg !200
  %concat90 = call ptr @__vela_string_concat(i64 %concat.i6485, i64 %istr.i6489), !dbg !200
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !200
  %concat92 = call ptr @__vela_string_concat(i64 %concat.i6491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !200
  %concat.i6493 = ptrtoint ptr %concat92 to i64, !dbg !200
  store i64 %concat.i6493, ptr %out, align 8, !dbg !200
  %out94 = load ptr, ptr %out, align 8, !dbg !201
  %concat95 = call ptr @__vela_string_concat(ptr %out94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !201
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !201
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !201
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !201
  %concat101 = call ptr @__vela_string_concat(i64 %concat.i64100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !201
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !201
  %concat103 = call ptr @__vela_string_concat(i64 %concat.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !201
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !201
  %istr105 = call ptr @__vela_i64_to_string(i64 %call), !dbg !201
  %istr.i64106 = ptrtoint ptr %istr105 to i64, !dbg !201
  %concat107 = call ptr @__vela_string_concat(i64 %concat.i64104, i64 %istr.i64106), !dbg !201
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !201
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !201
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !201
  store i64 %concat.i64110, ptr %out, align 8, !dbg !201
  %out111 = load ptr, ptr %out, align 8, !dbg !202
  %concat112 = call ptr @__vela_string_concat(ptr %out111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !202
  %concat.i64113 = ptrtoint ptr %concat112 to i64, !dbg !202
  store i64 %concat.i64113, ptr %out, align 8, !dbg !202
  %out114 = load ptr, ptr %out, align 8, !dbg !203
  %v.i64115 = ptrtoint ptr %out114 to i64, !dbg !203
  %ret.ptr = inttoptr i64 %v.i64115 to ptr, !dbg !203
  ret ptr %ret.ptr, !dbg !203
}

define ptr @rbe_format_cluster_text(ptr %0) !dbg !204 {
entry:
  %cluster = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %cluster, align 8, !dbg !203
  %out = alloca ptr, align 8, !dbg !213
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !213
    #dbg_declare(ptr %out, !206, !DIExpression(), !214)
  %out1 = load ptr, ptr %out, align 8, !dbg !215
  %concat = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !215
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !215
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !215
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !215
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !215
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !215
  store i64 %concat.i645, ptr %out, align 8, !dbg !215
  %out6 = load ptr, ptr %out, align 8, !dbg !216
  %concat7 = call ptr @__vela_string_concat(ptr %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !216
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !216
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !216
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !216
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !216
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !216
  store i64 %concat.i6412, ptr %out, align 8, !dbg !216
  %i = alloca i64, align 8, !dbg !217
  store i64 0, ptr %i, align 8, !dbg !217
    #dbg_declare(ptr %i, !207, !DIExpression(), !218)
  br label %while.cond, !dbg !219

while.cond:                                       ; preds = %while.body, %entry
  %i13 = load i64, ptr %i, align 8, !dbg !219
  %cluster14 = load ptr, ptr %cluster, align 8, !dbg !219
  %v.i64 = ptrtoint ptr %cluster14 to i64, !dbg !219
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !219
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !219
  %workers = load i64, ptr %field, align 8, !dbg !219
  %call = call i64 @List.len(i64 %workers), !dbg !219
  %lt = icmp slt i64 %i13, %call, !dbg !219
  %lt.i64 = zext i1 %lt to i64, !dbg !219
  %cond = trunc i64 %lt.i64 to i1, !dbg !219
  br i1 %cond, label %while.body, label %while.end, !dbg !219

while.body:                                       ; preds = %while.cond
  %cluster15 = load ptr, ptr %cluster, align 8, !dbg !220
  %v.i6416 = ptrtoint ptr %cluster15 to i64, !dbg !220
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !220
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !220
  %workers19 = load i64, ptr %field18, align 8, !dbg !220
  %i20 = load i64, ptr %i, align 8, !dbg !220
  %idx = call i64 @List.__index(i64 %workers19, i64 %i20), !dbg !220
  %w = alloca i64, align 8, !dbg !220
  store i64 %idx, ptr %w, align 8, !dbg !220
    #dbg_declare(ptr %w, !208, !DIExpression(), !221)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !222
  %fget = call i64 @RbeJob.__field_get_status(ptr %f.ptr), !dbg !222
  %call21 = call ptr @rbe_worker_status_name(i64 %fget), !dbg !222
  %r.i64 = ptrtoint ptr %call21 to i64, !dbg !222
  %st = alloca i64, align 8, !dbg !222
  store i64 %r.i64, ptr %st, align 8, !dbg !222
    #dbg_declare(ptr %st, !209, !DIExpression(), !223)
  %out22 = load ptr, ptr %out, align 8, !dbg !224
  %concat23 = call ptr @__vela_string_concat(ptr %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !224
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !224
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !224
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !224
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !224
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 %r.i64), !dbg !224
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !224
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !224
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !224
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !224
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !224
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !224
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !224
  store i64 %concat.i6444, ptr %out, align 8, !dbg !224
  %i45 = load i64, ptr %i, align 8, !dbg !225
  %add = add i64 %i45, 1, !dbg !225
  store i64 %add, ptr %i, align 8, !dbg !225
  br label %while.cond, !dbg !225

while.end:                                        ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !226
  store i64 0, ptr %j, align 8, !dbg !226
    #dbg_declare(ptr %j, !210, !DIExpression(), !227)
  br label %while.cond46, !dbg !228

while.cond46:                                     ; preds = %while.body47, %while.end
  %j49 = load i64, ptr %j, align 8, !dbg !228
  %cluster50 = load ptr, ptr %cluster, align 8, !dbg !228
  %v.i6451 = ptrtoint ptr %cluster50 to i64, !dbg !228
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !228
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !228
  %jobs = load i64, ptr %field53, align 8, !dbg !228
  %call54 = call i64 @List.len(i64 %jobs), !dbg !228
  %lt55 = icmp slt i64 %j49, %call54, !dbg !228
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !228
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !228
  br i1 %cond57, label %while.body47, label %while.end48, !dbg !228

while.body47:                                     ; preds = %while.cond46
  %cluster58 = load ptr, ptr %cluster, align 8, !dbg !229
  %v.i6459 = ptrtoint ptr %cluster58 to i64, !dbg !229
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !229
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !229
  %jobs62 = load i64, ptr %field61, align 8, !dbg !229
  %j63 = load i64, ptr %j, align 8, !dbg !229
  %idx64 = call i64 @List.__index(i64 %jobs62, i64 %j63), !dbg !229
  %jb = alloca i64, align 8, !dbg !229
  store i64 %idx64, ptr %jb, align 8, !dbg !229
    #dbg_declare(ptr %jb, !211, !DIExpression(), !230)
  %f.ptr65 = inttoptr i64 %idx64 to ptr, !dbg !231
  %fget66 = call i64 @RbeJob.__field_get_status(ptr %f.ptr65), !dbg !231
  %call67 = call ptr @rbe_job_status_name(i64 %fget66), !dbg !231
  %r.i6468 = ptrtoint ptr %call67 to i64, !dbg !231
  %js = alloca i64, align 8, !dbg !231
  store i64 %r.i6468, ptr %js, align 8, !dbg !231
    #dbg_declare(ptr %js, !212, !DIExpression(), !232)
  %out69 = load ptr, ptr %out, align 8, !dbg !233
  %concat70 = call ptr @__vela_string_concat(ptr %out69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !233
  %concat72 = call ptr @__vela_string_concat(i64 %concat.i6471, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !233
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !233
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !233
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !233
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 %r.i6468), !dbg !233
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !233
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !233
  %concat84 = call ptr @__vela_string_concat(i64 %concat.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !233
  %concat86 = call ptr @__vela_string_concat(i64 %concat.i6485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6487 = ptrtoint ptr %concat86 to i64, !dbg !233
  store i64 %concat.i6487, ptr %out, align 8, !dbg !233
  %j88 = load i64, ptr %j, align 8, !dbg !234
  %add89 = add i64 %j88, 1, !dbg !234
  store i64 %add89, ptr %j, align 8, !dbg !234
  br label %while.cond46, !dbg !234

while.end48:                                      ; preds = %while.cond46
  %out90 = load ptr, ptr %out, align 8, !dbg !235
  %v.i6491 = ptrtoint ptr %out90 to i64, !dbg !235
  %ret.ptr = inttoptr i64 %v.i6491 to ptr, !dbg !235
  ret ptr %ret.ptr, !dbg !235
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
!10 = !DILocation(line: 7, column: 40, scope: !2)
!11 = !DILocation(line: 8, column: 5, scope: !2)
!12 = !DILocation(line: 8, scope: !2)
!13 = !DILocation(line: 9, column: 5, scope: !2)
!14 = !DILocation(line: 10, column: 9, scope: !2)
!15 = !DILocation(line: 10, scope: !2)
!16 = !DILocation(line: 11, column: 9, scope: !2)
!17 = !DILocation(line: 11, scope: !2)
!18 = !DILocation(line: 12, column: 9, scope: !2)
!19 = !DILocation(line: 19, column: 5, scope: !2)
!20 = !DILocation(line: 14, column: 15, scope: !2)
!21 = !DILocation(line: 13, column: 50, scope: !2)
!22 = !DILocation(line: 16, column: 17, scope: !2)
!23 = !DILocation(line: 17, column: 11, scope: !2)
!24 = distinct !DISubprogram(name: "rbe_escape_json", linkageName: "rbe_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28}
!26 = !DILocalVariable(name: "out", scope: !24, file: !1, line: 23, type: !7)
!27 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 24, type: !7)
!28 = !DILocalVariable(name: "b", scope: !24, file: !1, line: 26, type: !7)
!29 = !DILocation(line: 23, column: 5, scope: !24)
!30 = !DILocation(line: 23, scope: !24)
!31 = !DILocation(line: 24, column: 5, scope: !24)
!32 = !DILocation(line: 24, scope: !24)
!33 = !DILocation(line: 25, column: 5, scope: !24)
!34 = !DILocation(line: 26, column: 9, scope: !24)
!35 = !DILocation(line: 26, scope: !24)
!36 = !DILocation(line: 35, column: 5, scope: !24)
!37 = !DILocation(line: 27, column: 26, scope: !24)
!38 = !DILocation(line: 32, column: 20, scope: !24)
!39 = !DILocation(line: 33, column: 11, scope: !24)
!40 = !DILocation(line: 28, column: 31, scope: !24)
!41 = !DILocation(line: 29, column: 31, scope: !24)
!42 = !DILocation(line: 30, column: 30, scope: !24)
!43 = !DILocation(line: 31, column: 31, scope: !24)
!44 = distinct !DISubprogram(name: "rbe_create_config", linkageName: "rbe_create_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 84, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "rbe_default_config", linkageName: "rbe_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 92, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "rbe_stats_create", linkageName: "rbe_stats_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 99, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "rbe_create_cluster", linkageName: "rbe_create_cluster", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 106, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "rbe_add_worker", linkageName: "rbe_add_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = distinct !DISubprogram(name: "rbe_worker_count", linkageName: "rbe_worker_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 120, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "rbe_worker_status_name", linkageName: "rbe_worker_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 124, column: 22, scope: !55)
!57 = !DILocation(line: 125, column: 22, scope: !55)
!58 = !DILocation(line: 126, column: 22, scope: !55)
!59 = !DILocation(line: 127, column: 22, scope: !55)
!60 = !DILocation(line: 128, column: 5, scope: !55)
!61 = distinct !DISubprogram(name: "rbe_create_job", linkageName: "rbe_create_job", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 132, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "rbe_job_status_name", linkageName: "rbe_job_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 139, column: 22, scope: !63)
!65 = !DILocation(line: 140, column: 22, scope: !63)
!66 = !DILocation(line: 141, column: 22, scope: !63)
!67 = !DILocation(line: 142, column: 22, scope: !63)
!68 = !DILocation(line: 143, column: 22, scope: !63)
!69 = !DILocation(line: 144, column: 22, scope: !63)
!70 = !DILocation(line: 145, column: 5, scope: !63)
!71 = distinct !DISubprogram(name: "rbe_assign_job", linkageName: "rbe_assign_job", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74, !75, !76, !77, !78, !79, !80, !81}
!73 = !DILocalVariable(name: "best_idx", scope: !71, file: !1, line: 149, type: !7)
!74 = !DILocalVariable(name: "best_spare", scope: !71, file: !1, line: 150, type: !7)
!75 = !DILocalVariable(name: "i", scope: !71, file: !1, line: 151, type: !7)
!76 = !DILocalVariable(name: "w", scope: !71, file: !1, line: 153, type: !7)
!77 = !DILocalVariable(name: "spare", scope: !71, file: !1, line: 155, type: !7)
!78 = !DILocalVariable(name: "new_workers", scope: !71, file: !1, line: 169, type: !7)
!79 = !DILocalVariable(name: "wi", scope: !71, file: !1, line: 170, type: !7)
!80 = !DILocalVariable(name: "w", scope: !71, file: !1, line: 172, type: !7)
!81 = !DILocalVariable(name: "chosen", scope: !71, file: !1, line: 183, type: !7)
!82 = !DILocation(line: 149, column: 5, scope: !71)
!83 = !DILocation(line: 149, scope: !71)
!84 = !DILocation(line: 150, column: 5, scope: !71)
!85 = !DILocation(line: 150, scope: !71)
!86 = !DILocation(line: 151, column: 5, scope: !71)
!87 = !DILocation(line: 151, scope: !71)
!88 = !DILocation(line: 152, column: 5, scope: !71)
!89 = !DILocation(line: 153, column: 9, scope: !71)
!90 = !DILocation(line: 153, scope: !71)
!91 = !DILocation(line: 166, column: 11, scope: !71)
!92 = !DILocation(line: 155, column: 13, scope: !71)
!93 = !DILocation(line: 155, scope: !71)
!94 = !DILocation(line: 162, column: 32, scope: !71)
!95 = !DILocation(line: 158, column: 30, scope: !71)
!96 = !DILocation(line: 159, column: 32, scope: !71)
!97 = !DILocation(line: 161, column: 30, scope: !71)
!98 = !DILocation(line: 168, column: 23, scope: !71)
!99 = !DILocation(line: 169, column: 5, scope: !71)
!100 = !DILocation(line: 169, scope: !71)
!101 = !DILocation(line: 170, column: 5, scope: !71)
!102 = !DILocation(line: 170, scope: !71)
!103 = !DILocation(line: 171, column: 5, scope: !71)
!104 = !DILocation(line: 172, column: 9, scope: !71)
!105 = !DILocation(line: 172, scope: !71)
!106 = !DILocation(line: 182, column: 21, scope: !71)
!107 = !DILocation(line: 183, column: 5, scope: !71)
!108 = !DILocation(line: 183, scope: !71)
!109 = !DILocation(line: 189, column: 30, scope: !71)
!110 = !DILocation(line: 190, column: 5, scope: !71)
!111 = !DILocation(line: 180, column: 12, scope: !71)
!112 = distinct !DISubprogram(name: "rbe_validate_config", linkageName: "rbe_validate_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116}
!114 = !DILocalVariable(name: "errors", scope: !112, file: !1, line: 194, type: !7)
!115 = !DILocalVariable(name: "warnings", scope: !112, file: !1, line: 195, type: !7)
!116 = !DILocalVariable(name: "is_valid", scope: !112, file: !1, line: 203, type: !7)
!117 = !DILocation(line: 194, column: 5, scope: !112)
!118 = !DILocation(line: 194, scope: !112)
!119 = !DILocation(line: 195, column: 5, scope: !112)
!120 = !DILocation(line: 195, scope: !112)
!121 = !DILocation(line: 203, column: 5, scope: !112)
!122 = !DILocation(line: 203, scope: !112)
!123 = !DILocation(line: 204, column: 36, scope: !112)
!124 = !DILocation(line: 205, column: 5, scope: !112)
!125 = distinct !DISubprogram(name: "rbe_validate_cluster", linkageName: "rbe_validate_cluster", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128, !129, !130, !131, !132, !133, !134}
!127 = !DILocalVariable(name: "errors", scope: !125, file: !1, line: 212, type: !7)
!128 = !DILocalVariable(name: "warnings", scope: !125, file: !1, line: 213, type: !7)
!129 = !DILocalVariable(name: "cfg_v", scope: !125, file: !1, line: 214, type: !7)
!130 = !DILocalVariable(name: "ei", scope: !125, file: !1, line: 215, type: !7)
!131 = !DILocalVariable(name: "wi", scope: !125, file: !1, line: 220, type: !7)
!132 = !DILocalVariable(name: "di", scope: !125, file: !1, line: 226, type: !7)
!133 = !DILocalVariable(name: "dj", scope: !125, file: !1, line: 228, type: !7)
!134 = !DILocalVariable(name: "is_valid", scope: !125, file: !1, line: 240, type: !7)
!135 = !DILocation(line: 212, column: 5, scope: !125)
!136 = !DILocation(line: 212, scope: !125)
!137 = !DILocation(line: 213, column: 5, scope: !125)
!138 = !DILocation(line: 213, scope: !125)
!139 = !DILocation(line: 214, column: 5, scope: !125)
!140 = !DILocation(line: 214, scope: !125)
!141 = !DILocation(line: 215, column: 5, scope: !125)
!142 = !DILocation(line: 215, scope: !125)
!143 = !DILocation(line: 216, column: 5, scope: !125)
!144 = !DILocation(line: 218, column: 12, scope: !125)
!145 = !DILocation(line: 220, column: 5, scope: !125)
!146 = !DILocation(line: 220, scope: !125)
!147 = !DILocation(line: 221, column: 5, scope: !125)
!148 = !DILocation(line: 223, column: 12, scope: !125)
!149 = !DILocation(line: 226, column: 5, scope: !125)
!150 = !DILocation(line: 226, scope: !125)
!151 = !DILocation(line: 227, column: 5, scope: !125)
!152 = !DILocation(line: 228, column: 9, scope: !125)
!153 = !DILocation(line: 228, scope: !125)
!154 = !DILocation(line: 229, column: 9, scope: !125)
!155 = !DILocation(line: 235, column: 12, scope: !125)
!156 = !DILocation(line: 233, column: 16, scope: !125)
!157 = !DILocation(line: 240, column: 5, scope: !125)
!158 = !DILocation(line: 240, scope: !125)
!159 = !DILocation(line: 241, column: 36, scope: !125)
!160 = !DILocation(line: 242, column: 5, scope: !125)
!161 = distinct !DISubprogram(name: "rbe_compute_success_rate", linkageName: "rbe_compute_success_rate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!162 = !DILocation(line: 251, column: 32, scope: !161)
!163 = !DILocation(line: 253, column: 5, scope: !161)
!164 = distinct !DISubprogram(name: "rbe_format_stats_text", linkageName: "rbe_format_stats_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167}
!166 = !DILocalVariable(name: "out", scope: !164, file: !1, line: 257, type: !7)
!167 = !DILocalVariable(name: "rate", scope: !164, file: !1, line: 263, type: !7)
!168 = !DILocation(line: 257, column: 5, scope: !164)
!169 = !DILocation(line: 257, scope: !164)
!170 = !DILocation(line: 258, column: 9, scope: !164)
!171 = !DILocation(line: 259, column: 9, scope: !164)
!172 = !DILocation(line: 260, column: 9, scope: !164)
!173 = !DILocation(line: 261, column: 9, scope: !164)
!174 = !DILocation(line: 262, column: 9, scope: !164)
!175 = !DILocation(line: 263, column: 5, scope: !164)
!176 = !DILocation(line: 263, scope: !164)
!177 = !DILocation(line: 264, column: 9, scope: !164)
!178 = !DILocation(line: 265, column: 5, scope: !164)
!179 = distinct !DISubprogram(name: "rbe_format_stats_json", linkageName: "rbe_format_stats_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181, !182, !183, !184, !185}
!181 = !DILocalVariable(name: "lb", scope: !179, file: !1, line: 269, type: !7)
!182 = !DILocalVariable(name: "rb", scope: !179, file: !1, line: 270, type: !7)
!183 = !DILocalVariable(name: "q", scope: !179, file: !1, line: 271, type: !7)
!184 = !DILocalVariable(name: "rate", scope: !179, file: !1, line: 274, type: !7)
!185 = !DILocalVariable(name: "out", scope: !179, file: !1, line: 275, type: !7)
!186 = !DILocation(line: 269, column: 5, scope: !179)
!187 = !DILocation(line: 269, scope: !179)
!188 = !DILocation(line: 270, column: 5, scope: !179)
!189 = !DILocation(line: 270, scope: !179)
!190 = !DILocation(line: 271, column: 5, scope: !179)
!191 = !DILocation(line: 271, scope: !179)
!192 = !DILocation(line: 274, column: 5, scope: !179)
!193 = !DILocation(line: 274, scope: !179)
!194 = !DILocation(line: 275, column: 5, scope: !179)
!195 = !DILocation(line: 275, scope: !179)
!196 = !DILocation(line: 276, column: 9, scope: !179)
!197 = !DILocation(line: 277, column: 9, scope: !179)
!198 = !DILocation(line: 278, column: 9, scope: !179)
!199 = !DILocation(line: 279, column: 9, scope: !179)
!200 = !DILocation(line: 280, column: 9, scope: !179)
!201 = !DILocation(line: 281, column: 9, scope: !179)
!202 = !DILocation(line: 282, column: 9, scope: !179)
!203 = !DILocation(line: 283, column: 5, scope: !179)
!204 = distinct !DISubprogram(name: "rbe_format_cluster_text", linkageName: "rbe_format_cluster_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206, !207, !208, !209, !210, !211, !212}
!206 = !DILocalVariable(name: "out", scope: !204, file: !1, line: 287, type: !7)
!207 = !DILocalVariable(name: "i", scope: !204, file: !1, line: 290, type: !7)
!208 = !DILocalVariable(name: "w", scope: !204, file: !1, line: 292, type: !7)
!209 = !DILocalVariable(name: "st", scope: !204, file: !1, line: 293, type: !7)
!210 = !DILocalVariable(name: "j", scope: !204, file: !1, line: 297, type: !7)
!211 = !DILocalVariable(name: "jb", scope: !204, file: !1, line: 299, type: !7)
!212 = !DILocalVariable(name: "js", scope: !204, file: !1, line: 300, type: !7)
!213 = !DILocation(line: 287, column: 5, scope: !204)
!214 = !DILocation(line: 287, scope: !204)
!215 = !DILocation(line: 288, column: 9, scope: !204)
!216 = !DILocation(line: 289, column: 9, scope: !204)
!217 = !DILocation(line: 290, column: 5, scope: !204)
!218 = !DILocation(line: 290, scope: !204)
!219 = !DILocation(line: 291, column: 5, scope: !204)
!220 = !DILocation(line: 292, column: 9, scope: !204)
!221 = !DILocation(line: 292, scope: !204)
!222 = !DILocation(line: 293, column: 9, scope: !204)
!223 = !DILocation(line: 293, scope: !204)
!224 = !DILocation(line: 294, column: 13, scope: !204)
!225 = !DILocation(line: 295, column: 11, scope: !204)
!226 = !DILocation(line: 297, column: 5, scope: !204)
!227 = !DILocation(line: 297, scope: !204)
!228 = !DILocation(line: 298, column: 5, scope: !204)
!229 = !DILocation(line: 299, column: 9, scope: !204)
!230 = !DILocation(line: 299, scope: !204)
!231 = !DILocation(line: 300, column: 9, scope: !204)
!232 = !DILocation(line: 300, scope: !204)
!233 = !DILocation(line: 301, column: 13, scope: !204)
!234 = !DILocation(line: 302, column: 11, scope: !204)
!235 = !DILocation(line: 304, column: 5, scope: !204)
