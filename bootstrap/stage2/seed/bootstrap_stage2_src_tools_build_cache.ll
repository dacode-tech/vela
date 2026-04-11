; ModuleID = 'bootstrap/stage2/src/tools/build/cache.vl'
source_filename = "bootstrap/stage2/src/tools/build/cache.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@EVICT_LRU = constant i64 0
@EVICT_LFU = constant i64 1
@EVICT_FIFO = constant i64 2
@EVICT_SIZE = constant i64 3
@.vstr.5 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c".vela/cache\00" }>
@.vstr.6 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c".vela/cache\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.10 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"max_size_mb must be positive\00" }>
@.vstr.11 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"max_entries must be positive\00" }>
@.vstr.12 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"ttl_hours is zero or negative, entries never expire\00" }>
@.vstr.13 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"cache_dir must not be empty\00" }>
@.vstr.14 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"eviction_strategy must be non-negative\00" }>
@.vstr.15 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"eviction_strategy must be 0-3\00" }>
@.vstr.16 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"max_size_mb exceeds 10GB, consider a smaller limit\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"lru\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"lfu\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fifo\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"size\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.22 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Cache Statistics:\0A\00" }>
@.vstr.23 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  entries:    \00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.25 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  size:       \00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" KB\0A\00" }>
@.vstr.27 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  hits:       \00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.29 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  misses:     \00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.31 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  evictions:  \00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.33 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"  hit rate:   \00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.38 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"total_entries\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.41 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"total_size_bytes\00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.44 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"hit_count\00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.47 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"miss_count\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.50 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"eviction_count\00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.53 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"hit_rate_pct\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>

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

define internal ptr @cache_escape_json(ptr %0) !dbg !29 {
entry:
  %s = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %s, align 8, !dbg !23
  %out = alloca ptr, align 8, !dbg !35
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !35
    #dbg_declare(ptr %out, !31, !DIExpression(), !36)
  %i = alloca i64, align 8, !dbg !37
  store i64 0, ptr %i, align 8, !dbg !37
    #dbg_declare(ptr %i, !32, !DIExpression(), !38)
  br label %while.cond, !dbg !39

while.cond:                                       ; preds = %merge23, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !39
  %s2 = load ptr, ptr %s, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !39
  %call = call i64 @len(i64 %v.i64), !dbg !39
  %lt = icmp slt i64 %i1, %call, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond, label %while.body, label %while.end, !dbg !39

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !40
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !40
  %i5 = load i64, ptr %i, align 8, !dbg !40
  %i6 = load i64, ptr %i, align 8, !dbg !40
  %add = add i64 %i6, 1, !dbg !40
  %call7 = call ptr @slice(i64 %v.i644, i64 %i5, i64 %add), !dbg !40
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !40
  %ch = alloca i64, align 8, !dbg !40
  store i64 %r.i64, ptr %ch, align 8, !dbg !40
    #dbg_declare(ptr %ch, !33, !DIExpression(), !41)
  %escaped = alloca i64, align 8, !dbg !42
  store i64 0, ptr %escaped, align 8, !dbg !42
    #dbg_declare(ptr %escaped, !34, !DIExpression(), !43)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !42
  %cond8 = trunc i64 %streq to i1, !dbg !42
  br i1 %cond8, label %then, label %else, !dbg !42

while.end:                                        ; preds = %while.cond
  %out30 = load ptr, ptr %out, align 8, !dbg !44
  %v.i6431 = ptrtoint ptr %out30 to i64, !dbg !44
  %ret.ptr = inttoptr i64 %v.i6431 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44

then:                                             ; preds = %while.body
  %out9 = load ptr, ptr %out, align 8, !dbg !45
  %concat = call ptr @__vela_string_concat(ptr %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !45
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !45
  store i64 %concat.i64, ptr %out, align 8, !dbg !45
  store i64 1, ptr %escaped, align 8, !dbg !46
  br label %merge, !dbg !46

else:                                             ; preds = %while.body
  br label %merge, !dbg !46

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !46
  %streq10 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !46
  %cond11 = trunc i64 %streq10 to i1, !dbg !46
  br i1 %cond11, label %then12, label %else13, !dbg !46

then12:                                           ; preds = %merge
  %out15 = load ptr, ptr %out, align 8, !dbg !47
  %concat16 = call ptr @__vela_string_concat(ptr %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !47
  store i64 %concat.i6417, ptr %out, align 8, !dbg !47
  store i64 1, ptr %escaped, align 8, !dbg !48
  br label %merge14, !dbg !48

else13:                                           ; preds = %merge
  br label %merge14, !dbg !48

merge14:                                          ; preds = %else13, %then12
  %ifval18 = phi i64 [ 1, %then12 ], [ 0, %else13 ], !dbg !48
  %escaped19 = load i64, ptr %escaped, align 8, !dbg !48
  %not.cmp = icmp eq i64 %escaped19, 0, !dbg !48
  %not = zext i1 %not.cmp to i64, !dbg !48
  %cond20 = trunc i64 %not to i1, !dbg !48
  br i1 %cond20, label %then21, label %else22, !dbg !48

then21:                                           ; preds = %merge14
  %out24 = load ptr, ptr %out, align 8, !dbg !49
  %concat25 = call ptr @__vela_string_concat(ptr %out24, i64 %r.i64), !dbg !49
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !49
  store i64 %concat.i6426, ptr %out, align 8, !dbg !49
  br label %merge23, !dbg !49

else22:                                           ; preds = %merge14
  br label %merge23, !dbg !49

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ %concat.i6426, %then21 ], [ 0, %else22 ], !dbg !49
  %i28 = load i64, ptr %i, align 8, !dbg !50
  %add29 = add i64 %i28, 1, !dbg !50
  store i64 %add29, ptr %i, align 8, !dbg !50
  br label %while.cond, !dbg !50
}

declare ptr @slice(ptr, i64, i64)

declare i64 @str_eq(ptr, ptr)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @CacheKey.__field_get_source_hash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  %source_hash = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %source_hash, !dbg !44
}

define i64 @CacheKey.__field_set_source_hash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheKey.__field_get_flags_hash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  %flags_hash = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %flags_hash, !dbg !44
}

define i64 @CacheKey.__field_set_flags_hash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheKey.__field_get_dep_hash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  %dep_hash = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %dep_hash, !dbg !44
}

define i64 @CacheKey.__field_set_dep_hash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheKey.__field_get_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  %target = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %target, !dbg !44
}

define i64 @CacheKey.__field_set_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheEntry.__field_get_key(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  %key = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %key, !dbg !44
}

define i64 @CacheEntry.__field_set_key(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheEntry.__field_get_artifact_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  %artifact_path = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %artifact_path, !dbg !44
}

define i64 @CacheEntry.__field_set_artifact_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheEntry.__field_get_size_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  %size_bytes = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %size_bytes, !dbg !44
}

define i64 @CacheEntry.__field_set_size_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheEntry.__field_get_created_at(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  %created_at = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %created_at, !dbg !44
}

define i64 @CacheEntry.__field_set_created_at(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheEntry.__field_get_last_accessed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !44
  %last_accessed = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %last_accessed, !dbg !44
}

define i64 @CacheEntry.__field_set_last_accessed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheEntry.__field_get_hit_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !44
  %hit_count = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %hit_count, !dbg !44
}

define i64 @CacheEntry.__field_set_hit_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheConfig.__field_get_max_size_mb(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  %max_size_mb = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %max_size_mb, !dbg !44
}

define i64 @CacheConfig.__field_set_max_size_mb(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheConfig.__field_get_max_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  %max_entries = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %max_entries, !dbg !44
}

define i64 @CacheConfig.__field_set_max_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheConfig.__field_get_ttl_hours(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  %ttl_hours = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %ttl_hours, !dbg !44
}

define i64 @CacheConfig.__field_set_ttl_hours(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheConfig.__field_get_eviction_strategy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  %eviction_strategy = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %eviction_strategy, !dbg !44
}

define i64 @CacheConfig.__field_set_eviction_strategy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheConfig.__field_get_cache_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !44
  %cache_dir = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %cache_dir, !dbg !44
}

define i64 @CacheConfig.__field_set_cache_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheStats.__field_get_total_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  %total_entries = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %total_entries, !dbg !44
}

define i64 @CacheStats.__field_set_total_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheStats.__field_get_total_size_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  %total_size_bytes = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %total_size_bytes, !dbg !44
}

define i64 @CacheStats.__field_set_total_size_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheStats.__field_get_hit_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  %hit_count = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %hit_count, !dbg !44
}

define i64 @CacheStats.__field_set_hit_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheStats.__field_get_miss_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  %miss_count = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %miss_count, !dbg !44
}

define i64 @CacheStats.__field_set_miss_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheStats.__field_get_eviction_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !44
  %eviction_count = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %eviction_count, !dbg !44
}

define i64 @CacheStats.__field_set_eviction_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheValidation.__field_get_valid(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  %valid = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %valid, !dbg !44
}

define i64 @CacheValidation.__field_set_valid(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheValidation.__field_get_error_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  %error_count = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %error_count, !dbg !44
}

define i64 @CacheValidation.__field_set_error_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheValidation.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  %errors = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %errors, !dbg !44
}

define i64 @CacheValidation.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define i64 @CacheValidation.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !44
  ret i64 %warnings, !dbg !44
}

define i64 @CacheValidation.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !44
  store i64 %1, ptr %f.ptr, align 8, !dbg !44
  ret i64 0, !dbg !44
}

define ptr @cache_create_config(i64 %0, i64 %1) !dbg !51 {
entry:
  %max_mb = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %max_mb, align 8, !dbg !44
  %max_entries = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %max_entries, align 8, !dbg !44
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %max_mb1 = load i64, ptr %max_mb, align 8, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 %max_mb1, ptr %field, align 8, !dbg !52
  %max_entries2 = load i64, ptr %max_entries, align 8, !dbg !52
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 %max_entries2, ptr %field3, align 8, !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 168, ptr %field4, align 8, !dbg !52
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 0, ptr %field5, align 8, !dbg !52
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !52
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !52
  ret ptr %ret.ptr, !dbg !52
}

declare noalias ptr @malloc(i32)

define ptr @cache_default_config() !dbg !53 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 512, ptr %field, align 8, !dbg !54
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 10000, ptr %field1, align 8, !dbg !54
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 168, ptr %field2, align 8, !dbg !54
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 0, ptr %field3, align 8, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !54
  ret ptr %ret.ptr, !dbg !54
}

define ptr @cache_create_key(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !55 {
entry:
  %src_hash = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %src_hash, align 8, !dbg !54
  %flags_hash = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %flags_hash, align 8, !dbg !54
  %dep_hash = alloca ptr, align 8, !dbg !54
  store ptr %2, ptr %dep_hash, align 8, !dbg !54
  %target = alloca ptr, align 8, !dbg !54
  store ptr %3, ptr %target, align 8, !dbg !54
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %src_hash1 = load ptr, ptr %src_hash, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %src_hash1 to i64, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %v.i64, ptr %field, align 8, !dbg !56
  %flags_hash2 = load ptr, ptr %flags_hash, align 8, !dbg !56
  %v.i643 = ptrtoint ptr %flags_hash2 to i64, !dbg !56
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 %v.i643, ptr %field4, align 8, !dbg !56
  %dep_hash5 = load ptr, ptr %dep_hash, align 8, !dbg !56
  %v.i646 = ptrtoint ptr %dep_hash5 to i64, !dbg !56
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 %v.i646, ptr %field7, align 8, !dbg !56
  %target8 = load ptr, ptr %target, align 8, !dbg !56
  %v.i649 = ptrtoint ptr %target8 to i64, !dbg !56
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 %v.i649, ptr %field10, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !56
  ret ptr %ret.ptr, !dbg !56
}

define ptr @cache_key_string(ptr %0) !dbg !57 {
entry:
  %key = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %key, align 8, !dbg !56
  %key1 = load ptr, ptr %key, align 8, !dbg !58
  %field = call i64 @CacheKey.__field_get_source_hash(ptr %key1), !dbg !58
  %concat = call ptr @__vela_string_concat(i64 %field, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !58
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !58
  %key2 = load ptr, ptr %key, align 8, !dbg !58
  %field3 = call i64 @CacheKey.__field_get_flags_hash(ptr %key2), !dbg !58
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %field3), !dbg !58
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !58
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !58
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !58
  %key8 = load ptr, ptr %key, align 8, !dbg !58
  %field9 = call i64 @CacheKey.__field_get_dep_hash(ptr %key8), !dbg !58
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i647, i64 %field9), !dbg !58
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !58
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !58
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !58
  %key14 = load ptr, ptr %key, align 8, !dbg !58
  %field15 = call i64 @CacheKey.__field_get_target(ptr %key14), !dbg !58
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %field15), !dbg !58
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !58
  %ret.ptr = inttoptr i64 %concat.i6417 to ptr, !dbg !58
  ret ptr %ret.ptr, !dbg !58
}

define ptr @cache_create_entry(ptr %0, ptr %1, i64 %2) !dbg !59 {
entry:
  %key = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %key, align 8, !dbg !58
  %path = alloca ptr, align 8, !dbg !58
  store ptr %1, ptr %path, align 8, !dbg !58
  %size = alloca i64, align 8, !dbg !58
  store i64 %2, ptr %size, align 8, !dbg !58
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %key1 = load ptr, ptr %key, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %v.i64, ptr %field, align 8, !dbg !60
  %path2 = load ptr, ptr %path, align 8, !dbg !60
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !60
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %v.i643, ptr %field4, align 8, !dbg !60
  %size5 = load i64, ptr %size, align 8, !dbg !60
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 %size5, ptr %field6, align 8, !dbg !60
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 0, ptr %field7, align 8, !dbg !60
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !60
  store i64 0, ptr %field8, align 8, !dbg !60
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !60
  store i64 0, ptr %field9, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60
}

define ptr @cache_validate_config(ptr %0) !dbg !61 {
entry:
  %config = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %config, align 8, !dbg !60
  %errors = alloca i64, align 8, !dbg !66
  %call = call i64 @List.new(), !dbg !66
  store i64 %call, ptr %errors, align 8, !dbg !66
    #dbg_declare(ptr %errors, !63, !DIExpression(), !67)
  %warnings = alloca i64, align 8, !dbg !68
  %call1 = call i64 @List.new(), !dbg !68
  store i64 %call1, ptr %warnings, align 8, !dbg !68
    #dbg_declare(ptr %warnings, !64, !DIExpression(), !69)
  %config2 = load ptr, ptr %config, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %config2 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %max_size_mb = load i64, ptr %field, align 8, !dbg !68
  %le = icmp sle i64 %max_size_mb, 0, !dbg !68
  %le.i64 = zext i1 %le to i64, !dbg !68
  %cond = trunc i64 %le.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  %errors3 = load i64, ptr %errors, align 8, !dbg !68
  %call4 = call i64 @List.push(i64 %errors3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !68
  br label %merge, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !68
  %config5 = load ptr, ptr %config, align 8, !dbg !68
  %v.i646 = ptrtoint ptr %config5 to i64, !dbg !68
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !68
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !68
  %max_entries = load i64, ptr %field8, align 8, !dbg !68
  %le9 = icmp sle i64 %max_entries, 0, !dbg !68
  %le.i6410 = zext i1 %le9 to i64, !dbg !68
  %cond11 = trunc i64 %le.i6410 to i1, !dbg !68
  br i1 %cond11, label %then12, label %else13, !dbg !68

then12:                                           ; preds = %merge
  %errors15 = load i64, ptr %errors, align 8, !dbg !68
  %call16 = call i64 @List.push(i64 %errors15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !68
  br label %merge14, !dbg !68

else13:                                           ; preds = %merge
  br label %merge14, !dbg !68

merge14:                                          ; preds = %else13, %then12
  %ifval17 = phi i64 [ %call16, %then12 ], [ 0, %else13 ], !dbg !68
  %config18 = load ptr, ptr %config, align 8, !dbg !68
  %v.i6419 = ptrtoint ptr %config18 to i64, !dbg !68
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !68
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !68
  %ttl_hours = load i64, ptr %field21, align 8, !dbg !68
  %le22 = icmp sle i64 %ttl_hours, 0, !dbg !68
  %le.i6423 = zext i1 %le22 to i64, !dbg !68
  %cond24 = trunc i64 %le.i6423 to i1, !dbg !68
  br i1 %cond24, label %then25, label %else26, !dbg !68

then25:                                           ; preds = %merge14
  %warnings28 = load i64, ptr %warnings, align 8, !dbg !68
  %call29 = call i64 @List.push(i64 %warnings28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !68
  br label %merge27, !dbg !68

else26:                                           ; preds = %merge14
  br label %merge27, !dbg !68

merge27:                                          ; preds = %else26, %then25
  %ifval30 = phi i64 [ %call29, %then25 ], [ 0, %else26 ], !dbg !68
  %config31 = load ptr, ptr %config, align 8, !dbg !68
  %v.i6432 = ptrtoint ptr %config31 to i64, !dbg !68
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !68
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !68
  %cache_dir = load i64, ptr %field34, align 8, !dbg !68
  %call35 = call i64 @len(i64 %cache_dir), !dbg !68
  %eq = icmp eq i64 %call35, 0, !dbg !68
  %eq.i64 = zext i1 %eq to i64, !dbg !68
  %cond36 = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %cond36, label %then37, label %else38, !dbg !68

then37:                                           ; preds = %merge27
  %errors40 = load i64, ptr %errors, align 8, !dbg !68
  %call41 = call i64 @List.push(i64 %errors40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !68
  br label %merge39, !dbg !68

else38:                                           ; preds = %merge27
  br label %merge39, !dbg !68

merge39:                                          ; preds = %else38, %then37
  %ifval42 = phi i64 [ %call41, %then37 ], [ 0, %else38 ], !dbg !68
  %config43 = load ptr, ptr %config, align 8, !dbg !68
  %v.i6444 = ptrtoint ptr %config43 to i64, !dbg !68
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !68
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !68
  %eviction_strategy = load i64, ptr %field46, align 8, !dbg !68
  %lt = icmp slt i64 %eviction_strategy, 0, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond47 = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond47, label %then48, label %else49, !dbg !68

then48:                                           ; preds = %merge39
  %errors51 = load i64, ptr %errors, align 8, !dbg !68
  %call52 = call i64 @List.push(i64 %errors51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !68
  br label %merge50, !dbg !68

else49:                                           ; preds = %merge39
  br label %merge50, !dbg !68

merge50:                                          ; preds = %else49, %then48
  %ifval53 = phi i64 [ %call52, %then48 ], [ 0, %else49 ], !dbg !68
  %config54 = load ptr, ptr %config, align 8, !dbg !68
  %v.i6455 = ptrtoint ptr %config54 to i64, !dbg !68
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !68
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 3, !dbg !68
  %eviction_strategy58 = load i64, ptr %field57, align 8, !dbg !68
  %gt = icmp sgt i64 %eviction_strategy58, 3, !dbg !68
  %gt.i64 = zext i1 %gt to i64, !dbg !68
  %cond59 = trunc i64 %gt.i64 to i1, !dbg !68
  br i1 %cond59, label %then60, label %else61, !dbg !68

then60:                                           ; preds = %merge50
  %errors63 = load i64, ptr %errors, align 8, !dbg !68
  %call64 = call i64 @List.push(i64 %errors63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !68
  br label %merge62, !dbg !68

else61:                                           ; preds = %merge50
  br label %merge62, !dbg !68

merge62:                                          ; preds = %else61, %then60
  %ifval65 = phi i64 [ %call64, %then60 ], [ 0, %else61 ], !dbg !68
  %config66 = load ptr, ptr %config, align 8, !dbg !68
  %v.i6467 = ptrtoint ptr %config66 to i64, !dbg !68
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !68
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 0, !dbg !68
  %max_size_mb70 = load i64, ptr %field69, align 8, !dbg !68
  %gt71 = icmp sgt i64 %max_size_mb70, 10240, !dbg !68
  %gt.i6472 = zext i1 %gt71 to i64, !dbg !68
  %cond73 = trunc i64 %gt.i6472 to i1, !dbg !68
  br i1 %cond73, label %then74, label %else75, !dbg !68

then74:                                           ; preds = %merge62
  %warnings77 = load i64, ptr %warnings, align 8, !dbg !68
  %call78 = call i64 @List.push(i64 %warnings77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !68
  br label %merge76, !dbg !68

else75:                                           ; preds = %merge62
  br label %merge76, !dbg !68

merge76:                                          ; preds = %else75, %then74
  %ifval79 = phi i64 [ %call78, %then74 ], [ 0, %else75 ], !dbg !68
  %errors80 = load i64, ptr %errors, align 8, !dbg !70
  %call81 = call i64 @List.len(i64 %errors80), !dbg !70
  %eq82 = icmp eq i64 %call81, 0, !dbg !70
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !70
  %valid_result = alloca i64, align 8, !dbg !70
  store i64 %eq.i6483, ptr %valid_result, align 8, !dbg !70
    #dbg_declare(ptr %valid_result, !65, !DIExpression(), !71)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !72
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !72
  store i64 %eq.i6483, ptr %field84, align 8, !dbg !72
  %errors85 = load i64, ptr %errors, align 8, !dbg !72
  %call86 = call i64 @List.len(i64 %errors85), !dbg !72
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !72
  store i64 %call86, ptr %field87, align 8, !dbg !72
  %errors88 = load i64, ptr %errors, align 8, !dbg !72
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !72
  store i64 %errors88, ptr %field89, align 8, !dbg !72
  %warnings90 = load i64, ptr %warnings, align 8, !dbg !72
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !72
  store i64 %warnings90, ptr %field91, align 8, !dbg !72
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !72
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !72
  ret ptr %ret.ptr, !dbg !72
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

define ptr @cache_eviction_name(i64 %0) !dbg !73 {
entry:
  %strategy = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %strategy, align 8, !dbg !72
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !72
  %eq = icmp eq i64 %strategy1, 0, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %cond = trunc i64 %eq.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %strategy2 = load i64, ptr %strategy, align 8, !dbg !74
  %eq3 = icmp eq i64 %strategy2, 1, !dbg !74
  %eq.i644 = zext i1 %eq3 to i64, !dbg !74
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !74
  br i1 %cond5, label %then6, label %else7, !dbg !74

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !75

else7:                                            ; preds = %merge
  br label %merge8, !dbg !75

merge8:                                           ; preds = %else7
  %strategy9 = load i64, ptr %strategy, align 8, !dbg !75
  %eq10 = icmp eq i64 %strategy9, 2, !dbg !75
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !75
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !75
  br i1 %cond12, label %then13, label %else14, !dbg !75

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !76

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !76

merge15:                                          ; preds = %else14
  %strategy16 = load i64, ptr %strategy, align 8, !dbg !76
  %eq17 = icmp eq i64 %strategy16, 3, !dbg !76
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !76
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !76
  br i1 %cond19, label %then20, label %else21, !dbg !76

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !77

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !77

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !78
}

define ptr @cache_stats_create() !dbg !79 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !80
  store i64 0, ptr %field, align 8, !dbg !80
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !80
  store i64 0, ptr %field1, align 8, !dbg !80
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !80
  store i64 0, ptr %field2, align 8, !dbg !80
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !80
  store i64 0, ptr %field3, align 8, !dbg !80
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !80
  store i64 0, ptr %field4, align 8, !dbg !80
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !80
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80
}

define void @cache_record_hit(ptr %0) !dbg !81 {
entry:
  %stats = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %stats, align 8, !dbg !80
  %stats1 = load ptr, ptr %stats, align 8, !dbg !82
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !82
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !82
  %hit_count = load i64, ptr %field, align 8, !dbg !82
  %add = add i64 %hit_count, 1, !dbg !82
  %stats2 = load ptr, ptr %stats, align 8, !dbg !82
  %v.i643 = ptrtoint ptr %stats2 to i64, !dbg !82
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !82
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !82
  store i64 %add, ptr %field5, align 8, !dbg !82
  ret void, !dbg !82
}

define void @cache_record_miss(ptr %0) !dbg !83 {
entry:
  %stats = alloca ptr, align 8, !dbg !82
  store ptr %0, ptr %stats, align 8, !dbg !82
  %stats1 = load ptr, ptr %stats, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !84
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !84
  %miss_count = load i64, ptr %field, align 8, !dbg !84
  %add = add i64 %miss_count, 1, !dbg !84
  %stats2 = load ptr, ptr %stats, align 8, !dbg !84
  %v.i643 = ptrtoint ptr %stats2 to i64, !dbg !84
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !84
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !84
  store i64 %add, ptr %field5, align 8, !dbg !84
  ret void, !dbg !84
}

define i64 @cache_compute_hit_rate(ptr %0) !dbg !85 {
entry:
  %stats = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %stats, align 8, !dbg !84
  %stats1 = load ptr, ptr %stats, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !88
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !88
  %hit_count = load i64, ptr %field, align 8, !dbg !88
  %stats2 = load ptr, ptr %stats, align 8, !dbg !88
  %v.i643 = ptrtoint ptr %stats2 to i64, !dbg !88
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !88
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !88
  %miss_count = load i64, ptr %field5, align 8, !dbg !88
  %add = add i64 %hit_count, %miss_count, !dbg !88
  %total = alloca i64, align 8, !dbg !88
  store i64 %add, ptr %total, align 8, !dbg !88
    #dbg_declare(ptr %total, !87, !DIExpression(), !89)
  %eq = icmp eq i64 %add, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  ret i64 0, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %stats6 = load ptr, ptr %stats, align 8, !dbg !91
  %v.i647 = ptrtoint ptr %stats6 to i64, !dbg !91
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !91
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !91
  %hit_count10 = load i64, ptr %field9, align 8, !dbg !91
  %div = sdiv i64 %hit_count10, %add, !dbg !91
  %mul = mul i64 %div, 100, !dbg !91
  %stats11 = load ptr, ptr %stats, align 8, !dbg !91
  %v.i6412 = ptrtoint ptr %stats11 to i64, !dbg !91
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !91
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !91
  %hit_count15 = load i64, ptr %field14, align 8, !dbg !91
  %rem = srem i64 %hit_count15, %add, !dbg !91
  %mul16 = mul i64 %rem, 100, !dbg !91
  %div17 = sdiv i64 %mul16, %add, !dbg !91
  %add18 = add i64 %mul, %div17, !dbg !91
  ret i64 %add18, !dbg !91
}

define i1 @cache_should_evict(ptr %0, ptr %1) !dbg !92 {
entry:
  %config = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %config, align 8, !dbg !91
  %stats = alloca ptr, align 8, !dbg !91
  store ptr %1, ptr %stats, align 8, !dbg !91
  %stats1 = load ptr, ptr %stats, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !95
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !95
  %total_size_bytes = load i64, ptr %field, align 8, !dbg !95
  %div = sdiv i64 %total_size_bytes, 1048576, !dbg !95
  %size_mb = alloca i64, align 8, !dbg !95
  store i64 %div, ptr %size_mb, align 8, !dbg !95
    #dbg_declare(ptr %size_mb, !94, !DIExpression(), !96)
  %config2 = load ptr, ptr %config, align 8, !dbg !95
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !95
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !95
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !95
  %max_size_mb = load i64, ptr %field5, align 8, !dbg !95
  %ge = icmp sge i64 %div, %max_size_mb, !dbg !95
  %ge.i64 = zext i1 %ge to i64, !dbg !95
  %cond = trunc i64 %ge.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret i1 true, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %stats6 = load ptr, ptr %stats, align 8, !dbg !97
  %v.i647 = ptrtoint ptr %stats6 to i64, !dbg !97
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !97
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !97
  %total_entries = load i64, ptr %field9, align 8, !dbg !97
  %config10 = load ptr, ptr %config, align 8, !dbg !97
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !97
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !97
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !97
  %max_entries = load i64, ptr %field13, align 8, !dbg !97
  %ge14 = icmp sge i64 %total_entries, %max_entries, !dbg !97
  %ge.i6415 = zext i1 %ge14 to i64, !dbg !97
  %cond16 = trunc i64 %ge.i6415 to i1, !dbg !97
  br i1 %cond16, label %then17, label %else18, !dbg !97

then17:                                           ; preds = %merge
  ret i1 true, !dbg !98

else18:                                           ; preds = %merge
  br label %merge19, !dbg !98

merge19:                                          ; preds = %else18
  ret i1 false, !dbg !99
}

define i1 @cache_entry_expired(ptr %0, i64 %1, i64 %2) !dbg !100 {
entry:
  %entry1 = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %entry1, align 8, !dbg !99
  %now = alloca i64, align 8, !dbg !99
  store i64 %1, ptr %now, align 8, !dbg !99
  %ttl_hours = alloca i64, align 8, !dbg !99
  store i64 %2, ptr %ttl_hours, align 8, !dbg !99
  %ttl_hours2 = load i64, ptr %ttl_hours, align 8, !dbg !99
  %le = icmp sle i64 %ttl_hours2, 0, !dbg !99
  %le.i64 = zext i1 %le to i64, !dbg !99
  %cond = trunc i64 %le.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  ret i1 false, !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %ttl_hours3 = load i64, ptr %ttl_hours, align 8, !dbg !105
  %mul = mul i64 %ttl_hours3, 3600, !dbg !105
  %ttl_seconds = alloca i64, align 8, !dbg !105
  store i64 %mul, ptr %ttl_seconds, align 8, !dbg !105
    #dbg_declare(ptr %ttl_seconds, !102, !DIExpression(), !106)
  %now4 = load i64, ptr %now, align 8, !dbg !107
  %entry5 = load ptr, ptr %entry1, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %entry5 to i64, !dbg !107
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !107
  %created_at = load i64, ptr %field, align 8, !dbg !107
  %sub = sub i64 %now4, %created_at, !dbg !107
  %age = alloca i64, align 8, !dbg !107
  store i64 %sub, ptr %age, align 8, !dbg !107
    #dbg_declare(ptr %age, !103, !DIExpression(), !108)
  %ge = icmp sge i64 %sub, %mul, !dbg !107
  %ge.i64 = zext i1 %ge to i64, !dbg !107
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !107
  br i1 %cond6, label %then7, label %else8, !dbg !107

then7:                                            ; preds = %merge
  ret i1 true, !dbg !109

else8:                                            ; preds = %merge
  br label %merge9, !dbg !109

merge9:                                           ; preds = %else8
  ret i1 false, !dbg !110
}

define ptr @cache_format_stats_text(ptr %0) !dbg !111 {
entry:
  %stats = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %stats, align 8, !dbg !110
  %stats1 = load ptr, ptr %stats, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !116
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %call = call i64 @cache_compute_hit_rate(ptr %a.ptr), !dbg !116
  %rate = alloca i64, align 8, !dbg !116
  store i64 %call, ptr %rate, align 8, !dbg !116
    #dbg_declare(ptr %rate, !113, !DIExpression(), !117)
  %stats2 = load ptr, ptr %stats, align 8, !dbg !118
  %v.i643 = ptrtoint ptr %stats2 to i64, !dbg !118
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !118
  %total_size_bytes = load i64, ptr %field, align 8, !dbg !118
  %div = sdiv i64 %total_size_bytes, 1024, !dbg !118
  %size_kb = alloca i64, align 8, !dbg !118
  store i64 %div, ptr %size_kb, align 8, !dbg !118
    #dbg_declare(ptr %size_kb, !114, !DIExpression(), !119)
  %out = alloca ptr, align 8, !dbg !120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !120
    #dbg_declare(ptr %out, !115, !DIExpression(), !121)
  %out4 = load ptr, ptr %out, align 8, !dbg !122
  %concat = call ptr @__vela_string_concat(ptr %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !122
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !122
  %stats5 = load ptr, ptr %stats, align 8, !dbg !122
  %field6 = call i64 @CacheStats.__field_get_total_entries(ptr %stats5), !dbg !122
  %istr = call ptr @__vela_i64_to_string(i64 %field6), !dbg !122
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !122
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !122
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !122
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !122
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !122
  store i64 %concat.i6410, ptr %out, align 8, !dbg !122
  %out11 = load ptr, ptr %out, align 8, !dbg !123
  %concat12 = call ptr @__vela_string_concat(ptr %out11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !123
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !123
  %istr14 = call ptr @__vela_i64_to_string(i64 %div), !dbg !123
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !123
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %istr.i6415), !dbg !123
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !123
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !123
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !123
  store i64 %concat.i6419, ptr %out, align 8, !dbg !123
  %out20 = load ptr, ptr %out, align 8, !dbg !124
  %concat21 = call ptr @__vela_string_concat(ptr %out20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !124
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !124
  %stats23 = load ptr, ptr %stats, align 8, !dbg !124
  %field24 = call i64 @CacheStats.__field_get_hit_count(ptr %stats23), !dbg !124
  %istr25 = call ptr @__vela_i64_to_string(i64 %field24), !dbg !124
  %istr.i6426 = ptrtoint ptr %istr25 to i64, !dbg !124
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %istr.i6426), !dbg !124
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !124
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !124
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !124
  store i64 %concat.i6430, ptr %out, align 8, !dbg !124
  %out31 = load ptr, ptr %out, align 8, !dbg !125
  %concat32 = call ptr @__vela_string_concat(ptr %out31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !125
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !125
  %stats34 = load ptr, ptr %stats, align 8, !dbg !125
  %field35 = call i64 @CacheStats.__field_get_miss_count(ptr %stats34), !dbg !125
  %istr36 = call ptr @__vela_i64_to_string(i64 %field35), !dbg !125
  %istr.i6437 = ptrtoint ptr %istr36 to i64, !dbg !125
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6437), !dbg !125
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !125
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !125
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !125
  store i64 %concat.i6441, ptr %out, align 8, !dbg !125
  %out42 = load ptr, ptr %out, align 8, !dbg !126
  %concat43 = call ptr @__vela_string_concat(ptr %out42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !126
  %stats45 = load ptr, ptr %stats, align 8, !dbg !126
  %field46 = call i64 @CacheStats.__field_get_eviction_count(ptr %stats45), !dbg !126
  %istr47 = call ptr @__vela_i64_to_string(i64 %field46), !dbg !126
  %istr.i6448 = ptrtoint ptr %istr47 to i64, !dbg !126
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 %istr.i6448), !dbg !126
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !126
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !126
  store i64 %concat.i6452, ptr %out, align 8, !dbg !126
  %out53 = load ptr, ptr %out, align 8, !dbg !127
  %concat54 = call ptr @__vela_string_concat(ptr %out53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !127
  %istr56 = call ptr @__vela_i64_to_string(i64 %call), !dbg !127
  %istr.i6457 = ptrtoint ptr %istr56 to i64, !dbg !127
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 %istr.i6457), !dbg !127
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !127
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !127
  store i64 %concat.i6461, ptr %out, align 8, !dbg !127
  %out62 = load ptr, ptr %out, align 8, !dbg !128
  %v.i6463 = ptrtoint ptr %out62 to i64, !dbg !128
  %ret.ptr = inttoptr i64 %v.i6463 to ptr, !dbg !128
  ret ptr %ret.ptr, !dbg !128
}

declare ptr @__vela_i64_to_string(i64)

define ptr @cache_format_stats_json(ptr %0) !dbg !129 {
entry:
  %stats = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %stats, align 8, !dbg !128
  %stats1 = load ptr, ptr %stats, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !136
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %call = call i64 @cache_compute_hit_rate(ptr %a.ptr), !dbg !136
  %rate = alloca i64, align 8, !dbg !136
  store i64 %call, ptr %rate, align 8, !dbg !136
    #dbg_declare(ptr %rate, !131, !DIExpression(), !137)
  %lb = alloca i64, align 8, !dbg !138
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !138
    #dbg_declare(ptr %lb, !132, !DIExpression(), !139)
  %rb = alloca i64, align 8, !dbg !140
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !140
    #dbg_declare(ptr %rb, !133, !DIExpression(), !141)
  %q = alloca i64, align 8, !dbg !142
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !142
    #dbg_declare(ptr %q, !134, !DIExpression(), !143)
  %out = alloca ptr, align 8, !dbg !144
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !144
    #dbg_declare(ptr %out, !135, !DIExpression(), !145)
  %out2 = load ptr, ptr %out, align 8, !dbg !146
  %concat = call ptr @__vela_string_concat(ptr %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !146
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !146
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !146
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !146
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !146
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !146
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !146
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !146
  %stats9 = load ptr, ptr %stats, align 8, !dbg !146
  %field = call i64 @CacheStats.__field_get_total_entries(ptr %stats9), !dbg !146
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !146
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !146
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i648, i64 %istr.i64), !dbg !146
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !146
  store i64 %concat.i6411, ptr %out, align 8, !dbg !146
  %out12 = load ptr, ptr %out, align 8, !dbg !147
  %concat13 = call ptr @__vela_string_concat(ptr %out12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !147
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !147
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !147
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !147
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !147
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !147
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !147
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !147
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !147
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !147
  %stats23 = load ptr, ptr %stats, align 8, !dbg !147
  %field24 = call i64 @CacheStats.__field_get_total_size_bytes(ptr %stats23), !dbg !147
  %istr25 = call ptr @__vela_i64_to_string(i64 %field24), !dbg !147
  %istr.i6426 = ptrtoint ptr %istr25 to i64, !dbg !147
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %istr.i6426), !dbg !147
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !147
  store i64 %concat.i6428, ptr %out, align 8, !dbg !147
  %out29 = load ptr, ptr %out, align 8, !dbg !148
  %concat30 = call ptr @__vela_string_concat(ptr %out29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !148
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !148
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !148
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !148
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !148
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !148
  %stats40 = load ptr, ptr %stats, align 8, !dbg !148
  %field41 = call i64 @CacheStats.__field_get_hit_count(ptr %stats40), !dbg !148
  %istr42 = call ptr @__vela_i64_to_string(i64 %field41), !dbg !148
  %istr.i6443 = ptrtoint ptr %istr42 to i64, !dbg !148
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 %istr.i6443), !dbg !148
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !148
  store i64 %concat.i6445, ptr %out, align 8, !dbg !148
  %out46 = load ptr, ptr %out, align 8, !dbg !149
  %concat47 = call ptr @__vela_string_concat(ptr %out46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !149
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !149
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !149
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !149
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !149
  %stats57 = load ptr, ptr %stats, align 8, !dbg !149
  %field58 = call i64 @CacheStats.__field_get_miss_count(ptr %stats57), !dbg !149
  %istr59 = call ptr @__vela_i64_to_string(i64 %field58), !dbg !149
  %istr.i6460 = ptrtoint ptr %istr59 to i64, !dbg !149
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 %istr.i6460), !dbg !149
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !149
  store i64 %concat.i6462, ptr %out, align 8, !dbg !149
  %out63 = load ptr, ptr %out, align 8, !dbg !150
  %concat64 = call ptr @__vela_string_concat(ptr %out63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !150
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !150
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !150
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !150
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !150
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !150
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6469, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !150
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !150
  %concat72 = call ptr @__vela_string_concat(i64 %concat.i6471, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !150
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !150
  %stats74 = load ptr, ptr %stats, align 8, !dbg !150
  %field75 = call i64 @CacheStats.__field_get_eviction_count(ptr %stats74), !dbg !150
  %istr76 = call ptr @__vela_i64_to_string(i64 %field75), !dbg !150
  %istr.i6477 = ptrtoint ptr %istr76 to i64, !dbg !150
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6473, i64 %istr.i6477), !dbg !150
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !150
  store i64 %concat.i6479, ptr %out, align 8, !dbg !150
  %out80 = load ptr, ptr %out, align 8, !dbg !151
  %concat81 = call ptr @__vela_string_concat(ptr %out80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !151
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !151
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !151
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !151
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !151
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !151
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !151
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !151
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !151
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !151
  %istr91 = call ptr @__vela_i64_to_string(i64 %call), !dbg !151
  %istr.i6492 = ptrtoint ptr %istr91 to i64, !dbg !151
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i6490, i64 %istr.i6492), !dbg !151
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !151
  store i64 %concat.i6494, ptr %out, align 8, !dbg !151
  %out95 = load ptr, ptr %out, align 8, !dbg !152
  %concat96 = call ptr @__vela_string_concat(ptr %out95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !152
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !152
  store i64 %concat.i6497, ptr %out, align 8, !dbg !152
  %out98 = load ptr, ptr %out, align 8, !dbg !153
  %v.i6499 = ptrtoint ptr %out98 to i64, !dbg !153
  %ret.ptr = inttoptr i64 %v.i6499 to ptr, !dbg !153
  ret ptr %ret.ptr, !dbg !153
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/build/cache.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 10, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 11, type: !7)
!9 = !DILocalVariable(name: "ok", scope: !2, file: !1, line: 13, type: !7)
!10 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 14, type: !7)
!11 = !DILocation(line: 8, column: 28, scope: !2)
!12 = !DILocation(line: 9, column: 40, scope: !2)
!13 = !DILocation(line: 10, column: 5, scope: !2)
!14 = !DILocation(line: 10, scope: !2)
!15 = !DILocation(line: 11, column: 5, scope: !2)
!16 = !DILocation(line: 11, scope: !2)
!17 = !DILocation(line: 12, column: 5, scope: !2)
!18 = !DILocation(line: 13, column: 9, scope: !2)
!19 = !DILocation(line: 13, scope: !2)
!20 = !DILocation(line: 14, column: 9, scope: !2)
!21 = !DILocation(line: 14, scope: !2)
!22 = !DILocation(line: 15, column: 9, scope: !2)
!23 = !DILocation(line: 25, column: 5, scope: !2)
!24 = !DILocation(line: 20, column: 15, scope: !2)
!25 = !DILocation(line: 17, column: 20, scope: !2)
!26 = !DILocation(line: 18, column: 19, scope: !2)
!27 = !DILocation(line: 22, column: 17, scope: !2)
!28 = !DILocation(line: 23, column: 11, scope: !2)
!29 = distinct !DISubprogram(name: "cache_escape_json", linkageName: "cache_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33, !34}
!31 = !DILocalVariable(name: "out", scope: !29, file: !1, line: 29, type: !7)
!32 = !DILocalVariable(name: "i", scope: !29, file: !1, line: 30, type: !7)
!33 = !DILocalVariable(name: "ch", scope: !29, file: !1, line: 32, type: !7)
!34 = !DILocalVariable(name: "escaped", scope: !29, file: !1, line: 33, type: !7)
!35 = !DILocation(line: 29, column: 5, scope: !29)
!36 = !DILocation(line: 29, scope: !29)
!37 = !DILocation(line: 30, column: 5, scope: !29)
!38 = !DILocation(line: 30, scope: !29)
!39 = !DILocation(line: 31, column: 5, scope: !29)
!40 = !DILocation(line: 32, column: 9, scope: !29)
!41 = !DILocation(line: 32, scope: !29)
!42 = !DILocation(line: 33, column: 9, scope: !29)
!43 = !DILocation(line: 33, scope: !29)
!44 = !DILocation(line: 47, column: 5, scope: !29)
!45 = !DILocation(line: 35, column: 17, scope: !29)
!46 = !DILocation(line: 36, column: 21, scope: !29)
!47 = !DILocation(line: 39, column: 17, scope: !29)
!48 = !DILocation(line: 40, column: 21, scope: !29)
!49 = !DILocation(line: 43, column: 17, scope: !29)
!50 = !DILocation(line: 45, column: 11, scope: !29)
!51 = distinct !DISubprogram(name: "cache_create_config", linkageName: "cache_create_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 101, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "cache_default_config", linkageName: "cache_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 111, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "cache_create_key", linkageName: "cache_create_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 140, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "cache_key_string", linkageName: "cache_key_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 149, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "cache_create_entry", linkageName: "cache_create_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 169, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "cache_validate_config", linkageName: "cache_validate_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65}
!63 = !DILocalVariable(name: "errors", scope: !61, file: !1, line: 192, type: !7)
!64 = !DILocalVariable(name: "warnings", scope: !61, file: !1, line: 193, type: !7)
!65 = !DILocalVariable(name: "valid_result", scope: !61, file: !1, line: 215, type: !7)
!66 = !DILocation(line: 192, column: 5, scope: !61)
!67 = !DILocation(line: 192, scope: !61)
!68 = !DILocation(line: 193, column: 5, scope: !61)
!69 = !DILocation(line: 193, scope: !61)
!70 = !DILocation(line: 215, column: 5, scope: !61)
!71 = !DILocation(line: 215, scope: !61)
!72 = !DILocation(line: 216, column: 5, scope: !61)
!73 = distinct !DISubprogram(name: "cache_eviction_name", linkageName: "cache_eviction_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 262, column: 24, scope: !73)
!75 = !DILocation(line: 263, column: 24, scope: !73)
!76 = !DILocation(line: 264, column: 24, scope: !73)
!77 = !DILocation(line: 265, column: 24, scope: !73)
!78 = !DILocation(line: 266, column: 5, scope: !73)
!79 = distinct !DISubprogram(name: "cache_stats_create", linkageName: "cache_stats_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 280, column: 5, scope: !79)
!81 = distinct !DISubprogram(name: "cache_record_hit", linkageName: "cache_record_hit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 290, column: 21, scope: !81)
!83 = distinct !DISubprogram(name: "cache_record_miss", linkageName: "cache_record_miss", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 294, column: 22, scope: !83)
!85 = distinct !DISubprogram(name: "cache_compute_hit_rate", linkageName: "cache_compute_hit_rate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87}
!87 = !DILocalVariable(name: "total", scope: !85, file: !1, line: 298, type: !7)
!88 = !DILocation(line: 298, column: 5, scope: !85)
!89 = !DILocation(line: 298, scope: !85)
!90 = !DILocation(line: 299, column: 21, scope: !85)
!91 = !DILocation(line: 301, column: 5, scope: !85)
!92 = distinct !DISubprogram(name: "cache_should_evict", linkageName: "cache_should_evict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94}
!94 = !DILocalVariable(name: "size_mb", scope: !92, file: !1, line: 336, type: !7)
!95 = !DILocation(line: 336, column: 5, scope: !92)
!96 = !DILocation(line: 336, scope: !92)
!97 = !DILocation(line: 337, column: 40, scope: !92)
!98 = !DILocation(line: 338, column: 52, scope: !92)
!99 = !DILocation(line: 339, column: 5, scope: !92)
!100 = distinct !DISubprogram(name: "cache_entry_expired", linkageName: "cache_entry_expired", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103}
!102 = !DILocalVariable(name: "ttl_seconds", scope: !100, file: !1, line: 367, type: !7)
!103 = !DILocalVariable(name: "age", scope: !100, file: !1, line: 368, type: !7)
!104 = !DILocation(line: 366, column: 25, scope: !100)
!105 = !DILocation(line: 367, column: 5, scope: !100)
!106 = !DILocation(line: 367, scope: !100)
!107 = !DILocation(line: 368, column: 5, scope: !100)
!108 = !DILocation(line: 368, scope: !100)
!109 = !DILocation(line: 369, column: 29, scope: !100)
!110 = !DILocation(line: 370, column: 5, scope: !100)
!111 = distinct !DISubprogram(name: "cache_format_stats_text", linkageName: "cache_format_stats_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114, !115}
!113 = !DILocalVariable(name: "rate", scope: !111, file: !1, line: 398, type: !7)
!114 = !DILocalVariable(name: "size_kb", scope: !111, file: !1, line: 399, type: !7)
!115 = !DILocalVariable(name: "out", scope: !111, file: !1, line: 400, type: !7)
!116 = !DILocation(line: 398, column: 5, scope: !111)
!117 = !DILocation(line: 398, scope: !111)
!118 = !DILocation(line: 399, column: 5, scope: !111)
!119 = !DILocation(line: 399, scope: !111)
!120 = !DILocation(line: 400, column: 5, scope: !111)
!121 = !DILocation(line: 400, scope: !111)
!122 = !DILocation(line: 401, column: 9, scope: !111)
!123 = !DILocation(line: 402, column: 9, scope: !111)
!124 = !DILocation(line: 403, column: 9, scope: !111)
!125 = !DILocation(line: 404, column: 9, scope: !111)
!126 = !DILocation(line: 405, column: 9, scope: !111)
!127 = !DILocation(line: 406, column: 9, scope: !111)
!128 = !DILocation(line: 407, column: 5, scope: !111)
!129 = distinct !DISubprogram(name: "cache_format_stats_json", linkageName: "cache_format_stats_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133, !134, !135}
!131 = !DILocalVariable(name: "rate", scope: !129, file: !1, line: 427, type: !7)
!132 = !DILocalVariable(name: "lb", scope: !129, file: !1, line: 428, type: !7)
!133 = !DILocalVariable(name: "rb", scope: !129, file: !1, line: 429, type: !7)
!134 = !DILocalVariable(name: "q", scope: !129, file: !1, line: 430, type: !7)
!135 = !DILocalVariable(name: "out", scope: !129, file: !1, line: 433, type: !7)
!136 = !DILocation(line: 427, column: 5, scope: !129)
!137 = !DILocation(line: 427, scope: !129)
!138 = !DILocation(line: 428, column: 5, scope: !129)
!139 = !DILocation(line: 428, scope: !129)
!140 = !DILocation(line: 429, column: 5, scope: !129)
!141 = !DILocation(line: 429, scope: !129)
!142 = !DILocation(line: 430, column: 5, scope: !129)
!143 = !DILocation(line: 430, scope: !129)
!144 = !DILocation(line: 433, column: 5, scope: !129)
!145 = !DILocation(line: 433, scope: !129)
!146 = !DILocation(line: 434, column: 9, scope: !129)
!147 = !DILocation(line: 435, column: 9, scope: !129)
!148 = !DILocation(line: 436, column: 9, scope: !129)
!149 = !DILocation(line: 437, column: 9, scope: !129)
!150 = !DILocation(line: 438, column: 9, scope: !129)
!151 = !DILocation(line: 439, column: 9, scope: !129)
!152 = !DILocation(line: 440, column: 9, scope: !129)
!153 = !DILocation(line: 441, column: 5, scope: !129)
