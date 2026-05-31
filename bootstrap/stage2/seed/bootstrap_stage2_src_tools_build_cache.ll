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

define internal i64 @cache_escape_json(i64 %0) !dbg !33 {
entry:
  %s = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %s, align 8, !dbg !27
  %out = alloca i64, align 8, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !39, !tbaa !11
    #dbg_declare(ptr %out, !35, !DIExpression(), !40)
  %i = alloca i64, align 8, !dbg !41
  store i64 0, ptr %i, align 8, !dbg !41, !tbaa !11
    #dbg_declare(ptr %i, !36, !DIExpression(), !42)
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %merge21, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !43, !tbaa !11
  %s2 = load i64, ptr %s, align 8, !dbg !43, !tbaa !11
  %call = call i64 @len(i64 %s2), !dbg !43
  %lt = icmp slt i64 %i1, %call, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !44, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !44, !tbaa !11
  %i5 = load i64, ptr %i, align 8, !dbg !44, !tbaa !11
  %add = add i64 %i5, 1, !dbg !44
  %call6 = call i64 @slice(i64 %s3, i64 %i4, i64 %add), !dbg !44
  %ch = alloca i64, align 8, !dbg !44
  store i64 %call6, ptr %ch, align 8, !dbg !44
    #dbg_declare(ptr %ch, !37, !DIExpression(), !45)
  %escaped = alloca i64, align 8, !dbg !46
  store i64 0, ptr %escaped, align 8, !dbg !46, !tbaa !11
    #dbg_declare(ptr %escaped, !38, !DIExpression(), !47)
  %streq = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !46
  %cond7 = trunc i64 %streq to i1, !dbg !46
  br i1 %cond7, label %then, label %else, !dbg !46

while.end:                                        ; preds = %while.cond
  %out27 = load i64, ptr %out, align 8, !dbg !48, !tbaa !11
  ret i64 %out27, !dbg !48

then:                                             ; preds = %while.body
  %out8 = load i64, ptr %out, align 8, !dbg !49, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !49
  store i64 %concat, ptr %out, align 8, !dbg !49, !tbaa !11
  store i64 1, ptr %escaped, align 8, !dbg !50, !tbaa !11
  br label %merge, !dbg !50

else:                                             ; preds = %while.body
  br label %merge, !dbg !50

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !50
  %streq9 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !50
  %cond10 = trunc i64 %streq9 to i1, !dbg !50
  br i1 %cond10, label %then11, label %else12, !dbg !50

then11:                                           ; preds = %merge
  %out14 = load i64, ptr %out, align 8, !dbg !51, !tbaa !11
  %concat15 = call i64 @__vela_string_concat(i64 %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !51
  store i64 %concat15, ptr %out, align 8, !dbg !51, !tbaa !11
  store i64 1, ptr %escaped, align 8, !dbg !52, !tbaa !11
  br label %merge13, !dbg !52

else12:                                           ; preds = %merge
  br label %merge13, !dbg !52

merge13:                                          ; preds = %else12, %then11
  %ifval16 = phi i64 [ 1, %then11 ], [ 0, %else12 ], !dbg !52
  %escaped17 = load i64, ptr %escaped, align 8, !dbg !52, !tbaa !11
  %not.cmp = icmp eq i64 %escaped17, 0, !dbg !52
  %not = zext i1 %not.cmp to i64, !dbg !52
  %cond18 = trunc i64 %not to i1, !dbg !52
  br i1 %cond18, label %then19, label %else20, !dbg !52

then19:                                           ; preds = %merge13
  %out22 = load i64, ptr %out, align 8, !dbg !53, !tbaa !11
  %concat23 = call i64 @__vela_string_concat(i64 %out22, i64 %call6), !dbg !53
  store i64 %concat23, ptr %out, align 8, !dbg !53, !tbaa !11
  br label %merge21, !dbg !53

else20:                                           ; preds = %merge13
  br label %merge21, !dbg !53

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %concat23, %then19 ], [ 0, %else20 ], !dbg !53
  %i25 = load i64, ptr %i, align 8, !dbg !54, !tbaa !11
  %add26 = add i64 %i25, 1, !dbg !54
  store i64 %add26, ptr %i, align 8, !dbg !54, !tbaa !11
  br label %while.cond, !dbg !54
}

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @CacheKey.__field_get_source_hash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %source_hash = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %source_hash, !dbg !48
}

define i64 @CacheKey.__field_set_source_hash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheKey.__field_get_flags_hash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  %flags_hash = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %flags_hash, !dbg !48
}

define i64 @CacheKey.__field_set_flags_hash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheKey.__field_get_dep_hash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  %dep_hash = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %dep_hash, !dbg !48
}

define i64 @CacheKey.__field_set_dep_hash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheKey.__field_get_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  %target = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %target, !dbg !48
}

define i64 @CacheKey.__field_set_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheEntry.__field_get_key(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %key = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %key, !dbg !48
}

define i64 @CacheEntry.__field_set_key(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheEntry.__field_get_artifact_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  %artifact_path = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %artifact_path, !dbg !48
}

define i64 @CacheEntry.__field_set_artifact_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheEntry.__field_get_size_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  %size_bytes = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %size_bytes, !dbg !48
}

define i64 @CacheEntry.__field_set_size_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheEntry.__field_get_created_at(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  %created_at = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %created_at, !dbg !48
}

define i64 @CacheEntry.__field_set_created_at(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheEntry.__field_get_last_accessed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !48
  %last_accessed = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %last_accessed, !dbg !48
}

define i64 @CacheEntry.__field_set_last_accessed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheEntry.__field_get_hit_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !48
  %hit_count = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %hit_count, !dbg !48
}

define i64 @CacheEntry.__field_set_hit_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheConfig.__field_get_max_size_mb(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %max_size_mb = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %max_size_mb, !dbg !48
}

define i64 @CacheConfig.__field_set_max_size_mb(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheConfig.__field_get_max_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  %max_entries = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %max_entries, !dbg !48
}

define i64 @CacheConfig.__field_set_max_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheConfig.__field_get_ttl_hours(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  %ttl_hours = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %ttl_hours, !dbg !48
}

define i64 @CacheConfig.__field_set_ttl_hours(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheConfig.__field_get_eviction_strategy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  %eviction_strategy = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %eviction_strategy, !dbg !48
}

define i64 @CacheConfig.__field_set_eviction_strategy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheConfig.__field_get_cache_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !48
  %cache_dir = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %cache_dir, !dbg !48
}

define i64 @CacheConfig.__field_set_cache_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheStats.__field_get_total_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %total_entries = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %total_entries, !dbg !48
}

define i64 @CacheStats.__field_set_total_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheStats.__field_get_total_size_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  %total_size_bytes = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %total_size_bytes, !dbg !48
}

define i64 @CacheStats.__field_set_total_size_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheStats.__field_get_hit_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  %hit_count = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %hit_count, !dbg !48
}

define i64 @CacheStats.__field_set_hit_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheStats.__field_get_miss_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  %miss_count = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %miss_count, !dbg !48
}

define i64 @CacheStats.__field_set_miss_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheStats.__field_get_eviction_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !48
  %eviction_count = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %eviction_count, !dbg !48
}

define i64 @CacheStats.__field_set_eviction_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheValidation.__field_get_valid(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  %valid = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %valid, !dbg !48
}

define i64 @CacheValidation.__field_set_valid(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheValidation.__field_get_error_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  %error_count = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %error_count, !dbg !48
}

define i64 @CacheValidation.__field_set_error_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheValidation.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  %errors = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %errors, !dbg !48
}

define i64 @CacheValidation.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @CacheValidation.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !48
  ret i64 %warnings, !dbg !48
}

define i64 @CacheValidation.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !48
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  store i64 %1, ptr %f.ptr, align 8, !dbg !48
  ret i64 0, !dbg !48
}

define i64 @cache_create_config(i64 %0, i64 %1) !dbg !55 {
entry:
  %max_mb = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %max_mb, align 8, !dbg !48
  %max_entries = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %max_entries, align 8, !dbg !48
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %max_mb1 = load i64, ptr %max_mb, align 8, !dbg !56, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %max_mb1, ptr %field, align 8, !dbg !56
  %max_entries2 = load i64, ptr %max_entries, align 8, !dbg !56, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 %max_entries2, ptr %field3, align 8, !dbg !56
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 168, ptr %field4, align 8, !dbg !56
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 0, ptr %field5, align 8, !dbg !56
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  ret i64 %struct.i64, !dbg !56
}

declare noalias ptr @malloc(i32)

define i64 @cache_default_config() !dbg !57 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 512, ptr %field, align 8, !dbg !58
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 10000, ptr %field1, align 8, !dbg !58
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 168, ptr %field2, align 8, !dbg !58
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !58
  store i64 0, ptr %field3, align 8, !dbg !58
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  ret i64 %struct.i64, !dbg !58
}

define i64 @cache_create_key(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !59 {
entry:
  %src_hash = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %src_hash, align 8, !dbg !58
  %flags_hash = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %flags_hash, align 8, !dbg !58
  %dep_hash = alloca i64, align 8, !dbg !58
  store i64 %2, ptr %dep_hash, align 8, !dbg !58
  %target = alloca i64, align 8, !dbg !58
  store i64 %3, ptr %target, align 8, !dbg !58
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %src_hash1 = load i64, ptr %src_hash, align 8, !dbg !60, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %src_hash1, ptr %field, align 8, !dbg !60
  %flags_hash2 = load i64, ptr %flags_hash, align 8, !dbg !60, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %flags_hash2, ptr %field3, align 8, !dbg !60
  %dep_hash4 = load i64, ptr %dep_hash, align 8, !dbg !60, !tbaa !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 %dep_hash4, ptr %field5, align 8, !dbg !60
  %target6 = load i64, ptr %target, align 8, !dbg !60, !tbaa !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 %target6, ptr %field7, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  ret i64 %struct.i64, !dbg !60
}

define i64 @cache_key_string(i64 %0) !dbg !61 {
entry:
  %key = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %key, align 8, !dbg !60
  %key1 = load i64, ptr %key, align 8, !dbg !62, !tbaa !11
  %s.ptr = inttoptr i64 %key1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %source_hash = load i64, ptr %field, align 8, !dbg !62
  %concat = call i64 @__vela_string_concat(i64 %source_hash, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !62
  %key2 = load i64, ptr %key, align 8, !dbg !62, !tbaa !11
  %s.ptr3 = inttoptr i64 %key2 to ptr, !dbg !62
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !62
  %flags_hash = load i64, ptr %field4, align 8, !dbg !62
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %flags_hash), !dbg !62
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !62
  %key7 = load i64, ptr %key, align 8, !dbg !62, !tbaa !11
  %s.ptr8 = inttoptr i64 %key7 to ptr, !dbg !62
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !62
  %dep_hash = load i64, ptr %field9, align 8, !dbg !62
  %concat10 = call i64 @__vela_string_concat(i64 %concat6, i64 %dep_hash), !dbg !62
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !62
  %key12 = load i64, ptr %key, align 8, !dbg !62, !tbaa !11
  %s.ptr13 = inttoptr i64 %key12 to ptr, !dbg !62
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !62
  %target = load i64, ptr %field14, align 8, !dbg !62
  %concat15 = call i64 @__vela_string_concat(i64 %concat11, i64 %target), !dbg !62
  ret i64 %concat15, !dbg !62
}

define i64 @cache_create_entry(i64 %0, i64 %1, i64 %2) !dbg !63 {
entry:
  %key = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %key, align 8, !dbg !62
  %path = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %path, align 8, !dbg !62
  %size = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %size, align 8, !dbg !62
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %key1 = load i64, ptr %key, align 8, !dbg !64, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 %key1, ptr %field, align 8, !dbg !64
  %path2 = load i64, ptr %path, align 8, !dbg !64, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 %path2, ptr %field3, align 8, !dbg !64
  %size4 = load i64, ptr %size, align 8, !dbg !64, !tbaa !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 %size4, ptr %field5, align 8, !dbg !64
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 0, ptr %field6, align 8, !dbg !64
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !64
  store i64 0, ptr %field7, align 8, !dbg !64
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !64
  store i64 0, ptr %field8, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  ret i64 %struct.i64, !dbg !64
}

define i64 @cache_validate_config(i64 %0) !dbg !65 {
entry:
  %config = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %config, align 8, !dbg !64
  %errors = alloca i64, align 8, !dbg !70
  %call = call i64 @List.new(), !dbg !70
  store i64 %call, ptr %errors, align 8, !dbg !70, !tbaa !11
    #dbg_declare(ptr %errors, !67, !DIExpression(), !71)
  %warnings = alloca i64, align 8, !dbg !72
  %call1 = call i64 @List.new(), !dbg !72
  store i64 %call1, ptr %warnings, align 8, !dbg !72, !tbaa !11
    #dbg_declare(ptr %warnings, !68, !DIExpression(), !73)
  %config2 = load i64, ptr %config, align 8, !dbg !72, !tbaa !11
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %max_size_mb = load i64, ptr %field, align 8, !dbg !72
  %le = icmp sle i64 %max_size_mb, 0, !dbg !72
  %le.i64 = zext i1 %le to i64, !dbg !72
  %cond = trunc i64 %le.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  %errors3 = load i64, ptr %errors, align 8, !dbg !72, !tbaa !11
  %call4 = call i64 @List.push(i64 %errors3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !72
  br label %merge, !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !72
  %config5 = load i64, ptr %config, align 8, !dbg !72, !tbaa !11
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !72
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !72
  %max_entries = load i64, ptr %field7, align 8, !dbg !72
  %le8 = icmp sle i64 %max_entries, 0, !dbg !72
  %le.i649 = zext i1 %le8 to i64, !dbg !72
  %cond10 = trunc i64 %le.i649 to i1, !dbg !72
  br i1 %cond10, label %then11, label %else12, !dbg !72

then11:                                           ; preds = %merge
  %errors14 = load i64, ptr %errors, align 8, !dbg !72, !tbaa !11
  %call15 = call i64 @List.push(i64 %errors14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !72
  br label %merge13, !dbg !72

else12:                                           ; preds = %merge
  br label %merge13, !dbg !72

merge13:                                          ; preds = %else12, %then11
  %ifval16 = phi i64 [ %call15, %then11 ], [ 0, %else12 ], !dbg !72
  %config17 = load i64, ptr %config, align 8, !dbg !72, !tbaa !11
  %s.ptr18 = inttoptr i64 %config17 to ptr, !dbg !72
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !72
  %ttl_hours = load i64, ptr %field19, align 8, !dbg !72
  %le20 = icmp sle i64 %ttl_hours, 0, !dbg !72
  %le.i6421 = zext i1 %le20 to i64, !dbg !72
  %cond22 = trunc i64 %le.i6421 to i1, !dbg !72
  br i1 %cond22, label %then23, label %else24, !dbg !72

then23:                                           ; preds = %merge13
  %warnings26 = load i64, ptr %warnings, align 8, !dbg !72, !tbaa !11
  %call27 = call i64 @List.push(i64 %warnings26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !72
  br label %merge25, !dbg !72

else24:                                           ; preds = %merge13
  br label %merge25, !dbg !72

merge25:                                          ; preds = %else24, %then23
  %ifval28 = phi i64 [ %call27, %then23 ], [ 0, %else24 ], !dbg !72
  %config29 = load i64, ptr %config, align 8, !dbg !72, !tbaa !11
  %s.ptr30 = inttoptr i64 %config29 to ptr, !dbg !72
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !72
  %cache_dir = load i64, ptr %field31, align 8, !dbg !72
  %call32 = call i64 @len(i64 %cache_dir), !dbg !72
  %eq = icmp eq i64 %call32, 0, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %cond33 = trunc i64 %eq.i64 to i1, !dbg !72
  br i1 %cond33, label %then34, label %else35, !dbg !72

then34:                                           ; preds = %merge25
  %errors37 = load i64, ptr %errors, align 8, !dbg !72, !tbaa !11
  %call38 = call i64 @List.push(i64 %errors37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !72
  br label %merge36, !dbg !72

else35:                                           ; preds = %merge25
  br label %merge36, !dbg !72

merge36:                                          ; preds = %else35, %then34
  %ifval39 = phi i64 [ %call38, %then34 ], [ 0, %else35 ], !dbg !72
  %config40 = load i64, ptr %config, align 8, !dbg !72, !tbaa !11
  %s.ptr41 = inttoptr i64 %config40 to ptr, !dbg !72
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !72
  %eviction_strategy = load i64, ptr %field42, align 8, !dbg !72
  %lt = icmp slt i64 %eviction_strategy, 0, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond43 = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond43, label %then44, label %else45, !dbg !72

then44:                                           ; preds = %merge36
  %errors47 = load i64, ptr %errors, align 8, !dbg !72, !tbaa !11
  %call48 = call i64 @List.push(i64 %errors47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !72
  br label %merge46, !dbg !72

else45:                                           ; preds = %merge36
  br label %merge46, !dbg !72

merge46:                                          ; preds = %else45, %then44
  %ifval49 = phi i64 [ %call48, %then44 ], [ 0, %else45 ], !dbg !72
  %config50 = load i64, ptr %config, align 8, !dbg !72, !tbaa !11
  %s.ptr51 = inttoptr i64 %config50 to ptr, !dbg !72
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !72
  %eviction_strategy53 = load i64, ptr %field52, align 8, !dbg !72
  %gt = icmp sgt i64 %eviction_strategy53, 3, !dbg !72
  %gt.i64 = zext i1 %gt to i64, !dbg !72
  %cond54 = trunc i64 %gt.i64 to i1, !dbg !72
  br i1 %cond54, label %then55, label %else56, !dbg !72

then55:                                           ; preds = %merge46
  %errors58 = load i64, ptr %errors, align 8, !dbg !72, !tbaa !11
  %call59 = call i64 @List.push(i64 %errors58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !72
  br label %merge57, !dbg !72

else56:                                           ; preds = %merge46
  br label %merge57, !dbg !72

merge57:                                          ; preds = %else56, %then55
  %ifval60 = phi i64 [ %call59, %then55 ], [ 0, %else56 ], !dbg !72
  %config61 = load i64, ptr %config, align 8, !dbg !72, !tbaa !11
  %s.ptr62 = inttoptr i64 %config61 to ptr, !dbg !72
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !72
  %max_size_mb64 = load i64, ptr %field63, align 8, !dbg !72
  %gt65 = icmp sgt i64 %max_size_mb64, 10240, !dbg !72
  %gt.i6466 = zext i1 %gt65 to i64, !dbg !72
  %cond67 = trunc i64 %gt.i6466 to i1, !dbg !72
  br i1 %cond67, label %then68, label %else69, !dbg !72

then68:                                           ; preds = %merge57
  %warnings71 = load i64, ptr %warnings, align 8, !dbg !72, !tbaa !11
  %call72 = call i64 @List.push(i64 %warnings71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !72
  br label %merge70, !dbg !72

else69:                                           ; preds = %merge57
  br label %merge70, !dbg !72

merge70:                                          ; preds = %else69, %then68
  %ifval73 = phi i64 [ %call72, %then68 ], [ 0, %else69 ], !dbg !72
  %errors74 = load i64, ptr %errors, align 8, !dbg !74, !tbaa !11
  %call75 = call i64 @List.len(i64 %errors74), !dbg !74
  %eq76 = icmp eq i64 %call75, 0, !dbg !74
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !74
  %valid_result = alloca i64, align 8, !dbg !74
  store i64 %eq.i6477, ptr %valid_result, align 8, !dbg !74
    #dbg_declare(ptr %valid_result, !69, !DIExpression(), !75)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !76
  store i64 %eq.i6477, ptr %field78, align 8, !dbg !76
  %errors79 = load i64, ptr %errors, align 8, !dbg !76, !tbaa !11
  %call80 = call i64 @List.len(i64 %errors79), !dbg !76
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !76
  store i64 %call80, ptr %field81, align 8, !dbg !76
  %errors82 = load i64, ptr %errors, align 8, !dbg !76, !tbaa !11
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !76
  store i64 %errors82, ptr %field83, align 8, !dbg !76
  %warnings84 = load i64, ptr %warnings, align 8, !dbg !76, !tbaa !11
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !76
  store i64 %warnings84, ptr %field85, align 8, !dbg !76
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !76
  ret i64 %struct.i64, !dbg !76
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

define i64 @cache_eviction_name(i64 %0) !dbg !77 {
entry:
  %strategy = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %strategy, align 8, !dbg !76
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !76, !tbaa !11
  %eq = icmp eq i64 %strategy1, 0, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %cond = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %strategy2 = load i64, ptr %strategy, align 8, !dbg !78, !tbaa !11
  %eq3 = icmp eq i64 %strategy2, 1, !dbg !78
  %eq.i644 = zext i1 %eq3 to i64, !dbg !78
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !78
  br i1 %cond5, label %then6, label %else7, !dbg !78

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !79

else7:                                            ; preds = %merge
  br label %merge8, !dbg !79

merge8:                                           ; preds = %else7
  %strategy9 = load i64, ptr %strategy, align 8, !dbg !79, !tbaa !11
  %eq10 = icmp eq i64 %strategy9, 2, !dbg !79
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !79
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !79
  br i1 %cond12, label %then13, label %else14, !dbg !79

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !80

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !80

merge15:                                          ; preds = %else14
  %strategy16 = load i64, ptr %strategy, align 8, !dbg !80, !tbaa !11
  %eq17 = icmp eq i64 %strategy16, 3, !dbg !80
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !80
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !80
  br i1 %cond19, label %then20, label %else21, !dbg !80

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !81

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !81

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !82
}

define i64 @cache_stats_create() !dbg !83 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 0, ptr %field, align 8, !dbg !84
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 0, ptr %field1, align 8, !dbg !84
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 0, ptr %field2, align 8, !dbg !84
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 0, ptr %field3, align 8, !dbg !84
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !84
  store i64 0, ptr %field4, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  ret i64 %struct.i64, !dbg !84
}

define i64 @cache_record_hit(i64 %0) !dbg !85 {
entry:
  %stats = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %stats, align 8, !dbg !84
  %stats1 = load i64, ptr %stats, align 8, !dbg !86, !tbaa !11
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !86
  %hit_count = load i64, ptr %field, align 8, !dbg !86
  %add = add i64 %hit_count, 1, !dbg !86
  %stats2 = load i64, ptr %stats, align 8, !dbg !86, !tbaa !11
  %s.ptr3 = inttoptr i64 %stats2 to ptr, !dbg !86
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !86
  store i64 %add, ptr %field4, align 8, !dbg !86
  ret i64 %add, !dbg !86
}

define i64 @cache_record_miss(i64 %0) !dbg !87 {
entry:
  %stats = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %stats, align 8, !dbg !86
  %stats1 = load i64, ptr %stats, align 8, !dbg !88, !tbaa !11
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !88
  %miss_count = load i64, ptr %field, align 8, !dbg !88
  %add = add i64 %miss_count, 1, !dbg !88
  %stats2 = load i64, ptr %stats, align 8, !dbg !88, !tbaa !11
  %s.ptr3 = inttoptr i64 %stats2 to ptr, !dbg !88
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !88
  store i64 %add, ptr %field4, align 8, !dbg !88
  ret i64 %add, !dbg !88
}

define i64 @cache_stats_hits(i64 %0) !dbg !89 {
entry:
  %s = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %s, align 8, !dbg !88
  %s1 = load i64, ptr %s, align 8, !dbg !90, !tbaa !11
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !90
  %hit_count = load i64, ptr %field, align 8, !dbg !90
  ret i64 %hit_count, !dbg !90
}

define i64 @cache_stats_misses(i64 %0) !dbg !91 {
entry:
  %s = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %s, align 8, !dbg !90
  %s1 = load i64, ptr %s, align 8, !dbg !92, !tbaa !11
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !92
  %miss_count = load i64, ptr %field, align 8, !dbg !92
  ret i64 %miss_count, !dbg !92
}

define i64 @cache_stats_evictions(i64 %0) !dbg !93 {
entry:
  %s = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %s, align 8, !dbg !92
  %s1 = load i64, ptr %s, align 8, !dbg !94, !tbaa !11
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !94
  %eviction_count = load i64, ptr %field, align 8, !dbg !94
  ret i64 %eviction_count, !dbg !94
}

define i64 @cache_stats_set_hits(i64 %0, i64 %1) !dbg !95 {
entry:
  %s = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %s, align 8, !dbg !94
  %v = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %v, align 8, !dbg !94
  %v1 = load i64, ptr %v, align 8, !dbg !96, !tbaa !11
  %s2 = load i64, ptr %s, align 8, !dbg !96, !tbaa !11
  %s.ptr = inttoptr i64 %s2 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !96
  store i64 %v1, ptr %field, align 8, !dbg !96
  ret i64 %v1, !dbg !96
}

define i64 @cache_stats_set_misses(i64 %0, i64 %1) !dbg !97 {
entry:
  %s = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %s, align 8, !dbg !96
  %v = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %v, align 8, !dbg !96
  %v1 = load i64, ptr %v, align 8, !dbg !98, !tbaa !11
  %s2 = load i64, ptr %s, align 8, !dbg !98, !tbaa !11
  %s.ptr = inttoptr i64 %s2 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !98
  store i64 %v1, ptr %field, align 8, !dbg !98
  ret i64 %v1, !dbg !98
}

define i64 @cache_stats_set_evictions(i64 %0, i64 %1) !dbg !99 {
entry:
  %s = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %s, align 8, !dbg !98
  %v = alloca i64, align 8, !dbg !98
  store i64 %1, ptr %v, align 8, !dbg !98
  %v1 = load i64, ptr %v, align 8, !dbg !100, !tbaa !11
  %s2 = load i64, ptr %s, align 8, !dbg !100, !tbaa !11
  %s.ptr = inttoptr i64 %s2 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !100
  store i64 %v1, ptr %field, align 8, !dbg !100
  ret i64 %v1, !dbg !100
}

define i64 @cache_compute_hit_rate(i64 %0) !dbg !101 {
entry:
  %stats = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %stats, align 8, !dbg !100
  %stats1 = load i64, ptr %stats, align 8, !dbg !104, !tbaa !11
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !104
  %hit_count = load i64, ptr %field, align 8, !dbg !104
  %stats2 = load i64, ptr %stats, align 8, !dbg !104, !tbaa !11
  %s.ptr3 = inttoptr i64 %stats2 to ptr, !dbg !104
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !104
  %miss_count = load i64, ptr %field4, align 8, !dbg !104
  %add = add i64 %hit_count, %miss_count, !dbg !104
  %total = alloca i64, align 8, !dbg !104
  store i64 %add, ptr %total, align 8, !dbg !104
    #dbg_declare(ptr %total, !103, !DIExpression(), !105)
  %eq = icmp eq i64 %add, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  ret i64 0, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %stats5 = load i64, ptr %stats, align 8, !dbg !107, !tbaa !11
  %s.ptr6 = inttoptr i64 %stats5 to ptr, !dbg !107
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !107
  %hit_count8 = load i64, ptr %field7, align 8, !dbg !107
  %div = sdiv i64 %hit_count8, %add, !dbg !107
  %mul = mul i64 %div, 100, !dbg !107
  %stats9 = load i64, ptr %stats, align 8, !dbg !107, !tbaa !11
  %s.ptr10 = inttoptr i64 %stats9 to ptr, !dbg !107
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !107
  %hit_count12 = load i64, ptr %field11, align 8, !dbg !107
  %rem = srem i64 %hit_count12, %add, !dbg !107
  %mul13 = mul i64 %rem, 100, !dbg !107
  %div14 = sdiv i64 %mul13, %add, !dbg !107
  %add15 = add i64 %mul, %div14, !dbg !107
  ret i64 %add15, !dbg !107
}

define i64 @cache_should_evict(i64 %0, i64 %1) !dbg !108 {
entry:
  %config = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %config, align 8, !dbg !107
  %stats = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %stats, align 8, !dbg !107
  %stats1 = load i64, ptr %stats, align 8, !dbg !111, !tbaa !11
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !111
  %total_size_bytes = load i64, ptr %field, align 8, !dbg !111
  %div = sdiv i64 %total_size_bytes, 1048576, !dbg !111
  %size_mb = alloca i64, align 8, !dbg !111
  store i64 %div, ptr %size_mb, align 8, !dbg !111
    #dbg_declare(ptr %size_mb, !110, !DIExpression(), !112)
  %config2 = load i64, ptr %config, align 8, !dbg !111, !tbaa !11
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !111
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !111
  %max_size_mb = load i64, ptr %field4, align 8, !dbg !111
  %ge = icmp sge i64 %div, %max_size_mb, !dbg !111
  %ge.i64 = zext i1 %ge to i64, !dbg !111
  %cond = trunc i64 %ge.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  ret i64 1, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %stats5 = load i64, ptr %stats, align 8, !dbg !113, !tbaa !11
  %s.ptr6 = inttoptr i64 %stats5 to ptr, !dbg !113
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !113
  %total_entries = load i64, ptr %field7, align 8, !dbg !113
  %config8 = load i64, ptr %config, align 8, !dbg !113, !tbaa !11
  %s.ptr9 = inttoptr i64 %config8 to ptr, !dbg !113
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !113
  %max_entries = load i64, ptr %field10, align 8, !dbg !113
  %ge11 = icmp sge i64 %total_entries, %max_entries, !dbg !113
  %ge.i6412 = zext i1 %ge11 to i64, !dbg !113
  %cond13 = trunc i64 %ge.i6412 to i1, !dbg !113
  br i1 %cond13, label %then14, label %else15, !dbg !113

then14:                                           ; preds = %merge
  ret i64 1, !dbg !114

else15:                                           ; preds = %merge
  br label %merge16, !dbg !114

merge16:                                          ; preds = %else15
  ret i64 0, !dbg !115
}

define i64 @cache_entry_expired(i64 %0, i64 %1, i64 %2) !dbg !116 {
entry:
  %entry1 = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %entry1, align 8, !dbg !115
  %now = alloca i64, align 8, !dbg !115
  store i64 %1, ptr %now, align 8, !dbg !115
  %ttl_hours = alloca i64, align 8, !dbg !115
  store i64 %2, ptr %ttl_hours, align 8, !dbg !115
  %ttl_hours2 = load i64, ptr %ttl_hours, align 8, !dbg !115, !tbaa !11
  %le = icmp sle i64 %ttl_hours2, 0, !dbg !115
  %le.i64 = zext i1 %le to i64, !dbg !115
  %cond = trunc i64 %le.i64 to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %entry
  ret i64 0, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %ttl_hours3 = load i64, ptr %ttl_hours, align 8, !dbg !121, !tbaa !11
  %mul = mul i64 %ttl_hours3, 3600, !dbg !121
  %ttl_seconds = alloca i64, align 8, !dbg !121
  store i64 %mul, ptr %ttl_seconds, align 8, !dbg !121
    #dbg_declare(ptr %ttl_seconds, !118, !DIExpression(), !122)
  %now4 = load i64, ptr %now, align 8, !dbg !123, !tbaa !11
  %entry5 = load i64, ptr %entry1, align 8, !dbg !123, !tbaa !11
  %s.ptr = inttoptr i64 %entry5 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %created_at = load i64, ptr %field, align 8, !dbg !123
  %sub = sub i64 %now4, %created_at, !dbg !123
  %age = alloca i64, align 8, !dbg !123
  store i64 %sub, ptr %age, align 8, !dbg !123
    #dbg_declare(ptr %age, !119, !DIExpression(), !124)
  %ge = icmp sge i64 %sub, %mul, !dbg !123
  %ge.i64 = zext i1 %ge to i64, !dbg !123
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !123
  br i1 %cond6, label %then7, label %else8, !dbg !123

then7:                                            ; preds = %merge
  ret i64 1, !dbg !125

else8:                                            ; preds = %merge
  br label %merge9, !dbg !125

merge9:                                           ; preds = %else8
  ret i64 0, !dbg !126
}

define i64 @cache_format_stats_text(i64 %0) !dbg !127 {
entry:
  %stats = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %stats, align 8, !dbg !126
  %stats1 = load i64, ptr %stats, align 8, !dbg !132, !tbaa !11
  %call = call i64 @cache_compute_hit_rate(i64 %stats1), !dbg !132
  %rate = alloca i64, align 8, !dbg !132
  store i64 %call, ptr %rate, align 8, !dbg !132
    #dbg_declare(ptr %rate, !129, !DIExpression(), !133)
  %stats2 = load i64, ptr %stats, align 8, !dbg !134, !tbaa !11
  %s.ptr = inttoptr i64 %stats2 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !134
  %total_size_bytes = load i64, ptr %field, align 8, !dbg !134
  %div = sdiv i64 %total_size_bytes, 1024, !dbg !134
  %size_kb = alloca i64, align 8, !dbg !134
  store i64 %div, ptr %size_kb, align 8, !dbg !134
    #dbg_declare(ptr %size_kb, !130, !DIExpression(), !135)
  %out = alloca i64, align 8, !dbg !136
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !136, !tbaa !11
    #dbg_declare(ptr %out, !131, !DIExpression(), !137)
  %out3 = load i64, ptr %out, align 8, !dbg !138, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !138
  %stats4 = load i64, ptr %stats, align 8, !dbg !138, !tbaa !11
  %s.ptr5 = inttoptr i64 %stats4 to ptr, !dbg !138
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !138
  %total_entries = load i64, ptr %field6, align 8, !dbg !138
  %istr = call i64 @__vela_i64_to_string(i64 %total_entries), !dbg !138
  %concat7 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !138
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !138
  store i64 %concat8, ptr %out, align 8, !dbg !138, !tbaa !11
  %out9 = load i64, ptr %out, align 8, !dbg !139, !tbaa !11
  %concat10 = call i64 @__vela_string_concat(i64 %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !139
  %istr11 = call i64 @__vela_i64_to_string(i64 %div), !dbg !139
  %concat12 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr11), !dbg !139
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !139
  store i64 %concat13, ptr %out, align 8, !dbg !139, !tbaa !11
  %out14 = load i64, ptr %out, align 8, !dbg !140, !tbaa !11
  %concat15 = call i64 @__vela_string_concat(i64 %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !140
  %stats16 = load i64, ptr %stats, align 8, !dbg !140, !tbaa !11
  %s.ptr17 = inttoptr i64 %stats16 to ptr, !dbg !140
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !140
  %hit_count = load i64, ptr %field18, align 8, !dbg !140
  %istr19 = call i64 @__vela_i64_to_string(i64 %hit_count), !dbg !140
  %concat20 = call i64 @__vela_string_concat(i64 %concat15, i64 %istr19), !dbg !140
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !140
  store i64 %concat21, ptr %out, align 8, !dbg !140, !tbaa !11
  %out22 = load i64, ptr %out, align 8, !dbg !141, !tbaa !11
  %concat23 = call i64 @__vela_string_concat(i64 %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !141
  %stats24 = load i64, ptr %stats, align 8, !dbg !141, !tbaa !11
  %s.ptr25 = inttoptr i64 %stats24 to ptr, !dbg !141
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !141
  %miss_count = load i64, ptr %field26, align 8, !dbg !141
  %istr27 = call i64 @__vela_i64_to_string(i64 %miss_count), !dbg !141
  %concat28 = call i64 @__vela_string_concat(i64 %concat23, i64 %istr27), !dbg !141
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !141
  store i64 %concat29, ptr %out, align 8, !dbg !141, !tbaa !11
  %out30 = load i64, ptr %out, align 8, !dbg !142, !tbaa !11
  %concat31 = call i64 @__vela_string_concat(i64 %out30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !142
  %stats32 = load i64, ptr %stats, align 8, !dbg !142, !tbaa !11
  %s.ptr33 = inttoptr i64 %stats32 to ptr, !dbg !142
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !142
  %eviction_count = load i64, ptr %field34, align 8, !dbg !142
  %istr35 = call i64 @__vela_i64_to_string(i64 %eviction_count), !dbg !142
  %concat36 = call i64 @__vela_string_concat(i64 %concat31, i64 %istr35), !dbg !142
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !142
  store i64 %concat37, ptr %out, align 8, !dbg !142, !tbaa !11
  %out38 = load i64, ptr %out, align 8, !dbg !143, !tbaa !11
  %concat39 = call i64 @__vela_string_concat(i64 %out38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !143
  %istr40 = call i64 @__vela_i64_to_string(i64 %call), !dbg !143
  %concat41 = call i64 @__vela_string_concat(i64 %concat39, i64 %istr40), !dbg !143
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !143
  store i64 %concat42, ptr %out, align 8, !dbg !143, !tbaa !11
  %out43 = load i64, ptr %out, align 8, !dbg !144, !tbaa !11
  ret i64 %out43, !dbg !144
}

declare i64 @__vela_i64_to_string(i64)

define i64 @cache_format_stats_json(i64 %0) !dbg !145 {
entry:
  %stats = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %stats, align 8, !dbg !144
  %stats1 = load i64, ptr %stats, align 8, !dbg !152, !tbaa !11
  %call = call i64 @cache_compute_hit_rate(i64 %stats1), !dbg !152
  %rate = alloca i64, align 8, !dbg !152
  store i64 %call, ptr %rate, align 8, !dbg !152
    #dbg_declare(ptr %rate, !147, !DIExpression(), !153)
  %lb = alloca i64, align 8, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !154
    #dbg_declare(ptr %lb, !148, !DIExpression(), !155)
  %rb = alloca i64, align 8, !dbg !156
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !156
    #dbg_declare(ptr %rb, !149, !DIExpression(), !157)
  %q = alloca i64, align 8, !dbg !158
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !158
    #dbg_declare(ptr %q, !150, !DIExpression(), !159)
  %out = alloca i64, align 8, !dbg !160
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !160, !tbaa !11
    #dbg_declare(ptr %out, !151, !DIExpression(), !161)
  %out2 = load i64, ptr %out, align 8, !dbg !162, !tbaa !11
  %istr = call i64 @__vela_i64_to_string(i64 %out2), !dbg !162
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !162
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !162
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !162
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !162
  %stats6 = load i64, ptr %stats, align 8, !dbg !162, !tbaa !11
  %s.ptr = inttoptr i64 %stats6 to ptr, !dbg !162
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !162
  %total_entries = load i64, ptr %field, align 8, !dbg !162
  %istr7 = call i64 @__vela_i64_to_string(i64 %total_entries), !dbg !162
  %concat8 = call i64 @__vela_string_concat(i64 %concat5, i64 %istr7), !dbg !162
  store i64 %concat8, ptr %out, align 8, !dbg !162, !tbaa !11
  %out9 = load i64, ptr %out, align 8, !dbg !163, !tbaa !11
  %istr10 = call i64 @__vela_i64_to_string(i64 %out9), !dbg !163
  %concat11 = call i64 @__vela_string_concat(i64 %istr10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !163
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !163
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !163
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !163
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !163
  %stats16 = load i64, ptr %stats, align 8, !dbg !163, !tbaa !11
  %s.ptr17 = inttoptr i64 %stats16 to ptr, !dbg !163
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !163
  %total_size_bytes = load i64, ptr %field18, align 8, !dbg !163
  %istr19 = call i64 @__vela_i64_to_string(i64 %total_size_bytes), !dbg !163
  %concat20 = call i64 @__vela_string_concat(i64 %concat15, i64 %istr19), !dbg !163
  store i64 %concat20, ptr %out, align 8, !dbg !163, !tbaa !11
  %out21 = load i64, ptr %out, align 8, !dbg !164, !tbaa !11
  %istr22 = call i64 @__vela_i64_to_string(i64 %out21), !dbg !164
  %concat23 = call i64 @__vela_string_concat(i64 %istr22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !164
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !164
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !164
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !164
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !164
  %stats28 = load i64, ptr %stats, align 8, !dbg !164, !tbaa !11
  %s.ptr29 = inttoptr i64 %stats28 to ptr, !dbg !164
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !164
  %hit_count = load i64, ptr %field30, align 8, !dbg !164
  %istr31 = call i64 @__vela_i64_to_string(i64 %hit_count), !dbg !164
  %concat32 = call i64 @__vela_string_concat(i64 %concat27, i64 %istr31), !dbg !164
  store i64 %concat32, ptr %out, align 8, !dbg !164, !tbaa !11
  %out33 = load i64, ptr %out, align 8, !dbg !165, !tbaa !11
  %istr34 = call i64 @__vela_i64_to_string(i64 %out33), !dbg !165
  %concat35 = call i64 @__vela_string_concat(i64 %istr34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !165
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !165
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !165
  %concat38 = call i64 @__vela_string_concat(i64 %concat37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !165
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !165
  %stats40 = load i64, ptr %stats, align 8, !dbg !165, !tbaa !11
  %s.ptr41 = inttoptr i64 %stats40 to ptr, !dbg !165
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !165
  %miss_count = load i64, ptr %field42, align 8, !dbg !165
  %istr43 = call i64 @__vela_i64_to_string(i64 %miss_count), !dbg !165
  %concat44 = call i64 @__vela_string_concat(i64 %concat39, i64 %istr43), !dbg !165
  store i64 %concat44, ptr %out, align 8, !dbg !165, !tbaa !11
  %out45 = load i64, ptr %out, align 8, !dbg !166, !tbaa !11
  %istr46 = call i64 @__vela_i64_to_string(i64 %out45), !dbg !166
  %concat47 = call i64 @__vela_string_concat(i64 %istr46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !166
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !166
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !166
  %concat50 = call i64 @__vela_string_concat(i64 %concat49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !166
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !166
  %stats52 = load i64, ptr %stats, align 8, !dbg !166, !tbaa !11
  %s.ptr53 = inttoptr i64 %stats52 to ptr, !dbg !166
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 4, !dbg !166
  %eviction_count = load i64, ptr %field54, align 8, !dbg !166
  %istr55 = call i64 @__vela_i64_to_string(i64 %eviction_count), !dbg !166
  %concat56 = call i64 @__vela_string_concat(i64 %concat51, i64 %istr55), !dbg !166
  store i64 %concat56, ptr %out, align 8, !dbg !166, !tbaa !11
  %out57 = load i64, ptr %out, align 8, !dbg !167, !tbaa !11
  %istr58 = call i64 @__vela_i64_to_string(i64 %out57), !dbg !167
  %concat59 = call i64 @__vela_string_concat(i64 %istr58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !167
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !167
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !167
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !167
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !167
  %istr64 = call i64 @__vela_i64_to_string(i64 %call), !dbg !167
  %concat65 = call i64 @__vela_string_concat(i64 %concat63, i64 %istr64), !dbg !167
  store i64 %concat65, ptr %out, align 8, !dbg !167, !tbaa !11
  %out66 = load i64, ptr %out, align 8, !dbg !168, !tbaa !11
  %istr67 = call i64 @__vela_i64_to_string(i64 %out66), !dbg !168
  %concat68 = call i64 @__vela_string_concat(i64 %istr67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !168
  store i64 %concat68, ptr %out, align 8, !dbg !168, !tbaa !11
  %out69 = load i64, ptr %out, align 8, !dbg !169, !tbaa !11
  ret i64 %out69, !dbg !169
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
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 8, column: 28, scope: !2)
!16 = !DILocation(line: 9, column: 40, scope: !2)
!17 = !DILocation(line: 10, column: 5, scope: !2)
!18 = !DILocation(line: 10, scope: !2)
!19 = !DILocation(line: 11, column: 5, scope: !2)
!20 = !DILocation(line: 11, scope: !2)
!21 = !DILocation(line: 12, column: 5, scope: !2)
!22 = !DILocation(line: 13, column: 9, scope: !2)
!23 = !DILocation(line: 13, scope: !2)
!24 = !DILocation(line: 14, column: 9, scope: !2)
!25 = !DILocation(line: 14, scope: !2)
!26 = !DILocation(line: 15, column: 9, scope: !2)
!27 = !DILocation(line: 25, column: 5, scope: !2)
!28 = !DILocation(line: 20, column: 15, scope: !2)
!29 = !DILocation(line: 17, column: 20, scope: !2)
!30 = !DILocation(line: 18, column: 19, scope: !2)
!31 = !DILocation(line: 22, column: 17, scope: !2)
!32 = !DILocation(line: 23, column: 11, scope: !2)
!33 = distinct !DISubprogram(name: "cache_escape_json", linkageName: "cache_escape_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37, !38}
!35 = !DILocalVariable(name: "out", scope: !33, file: !1, line: 29, type: !7)
!36 = !DILocalVariable(name: "i", scope: !33, file: !1, line: 30, type: !7)
!37 = !DILocalVariable(name: "ch", scope: !33, file: !1, line: 32, type: !7)
!38 = !DILocalVariable(name: "escaped", scope: !33, file: !1, line: 33, type: !7)
!39 = !DILocation(line: 29, column: 5, scope: !33)
!40 = !DILocation(line: 29, scope: !33)
!41 = !DILocation(line: 30, column: 5, scope: !33)
!42 = !DILocation(line: 30, scope: !33)
!43 = !DILocation(line: 31, column: 5, scope: !33)
!44 = !DILocation(line: 32, column: 9, scope: !33)
!45 = !DILocation(line: 32, scope: !33)
!46 = !DILocation(line: 33, column: 9, scope: !33)
!47 = !DILocation(line: 33, scope: !33)
!48 = !DILocation(line: 47, column: 5, scope: !33)
!49 = !DILocation(line: 35, column: 17, scope: !33)
!50 = !DILocation(line: 36, column: 21, scope: !33)
!51 = !DILocation(line: 39, column: 17, scope: !33)
!52 = !DILocation(line: 40, column: 21, scope: !33)
!53 = !DILocation(line: 43, column: 17, scope: !33)
!54 = !DILocation(line: 45, column: 11, scope: !33)
!55 = distinct !DISubprogram(name: "cache_create_config", linkageName: "cache_create_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 101, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "cache_default_config", linkageName: "cache_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 111, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "cache_create_key", linkageName: "cache_create_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 140, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "cache_key_string", linkageName: "cache_key_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 149, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "cache_create_entry", linkageName: "cache_create_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 169, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "cache_validate_config", linkageName: "cache_validate_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69}
!67 = !DILocalVariable(name: "errors", scope: !65, file: !1, line: 192, type: !7)
!68 = !DILocalVariable(name: "warnings", scope: !65, file: !1, line: 193, type: !7)
!69 = !DILocalVariable(name: "valid_result", scope: !65, file: !1, line: 215, type: !7)
!70 = !DILocation(line: 192, column: 5, scope: !65)
!71 = !DILocation(line: 192, scope: !65)
!72 = !DILocation(line: 193, column: 5, scope: !65)
!73 = !DILocation(line: 193, scope: !65)
!74 = !DILocation(line: 215, column: 5, scope: !65)
!75 = !DILocation(line: 215, scope: !65)
!76 = !DILocation(line: 216, column: 5, scope: !65)
!77 = distinct !DISubprogram(name: "cache_eviction_name", linkageName: "cache_eviction_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 262, column: 24, scope: !77)
!79 = !DILocation(line: 263, column: 24, scope: !77)
!80 = !DILocation(line: 264, column: 24, scope: !77)
!81 = !DILocation(line: 265, column: 24, scope: !77)
!82 = !DILocation(line: 266, column: 5, scope: !77)
!83 = distinct !DISubprogram(name: "cache_stats_create", linkageName: "cache_stats_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 280, column: 5, scope: !83)
!85 = distinct !DISubprogram(name: "cache_record_hit", linkageName: "cache_record_hit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 290, column: 21, scope: !85)
!87 = distinct !DISubprogram(name: "cache_record_miss", linkageName: "cache_record_miss", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 294, column: 22, scope: !87)
!89 = distinct !DISubprogram(name: "cache_stats_hits", linkageName: "cache_stats_hits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 301, column: 47, scope: !89)
!91 = distinct !DISubprogram(name: "cache_stats_misses", linkageName: "cache_stats_misses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 302, column: 49, scope: !91)
!93 = distinct !DISubprogram(name: "cache_stats_evictions", linkageName: "cache_stats_evictions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 303, column: 52, scope: !93)
!95 = distinct !DISubprogram(name: "cache_stats_set_hits", linkageName: "cache_stats_set_hits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 306, column: 17, scope: !95)
!97 = distinct !DISubprogram(name: "cache_stats_set_misses", linkageName: "cache_stats_set_misses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 309, column: 18, scope: !97)
!99 = distinct !DISubprogram(name: "cache_stats_set_evictions", linkageName: "cache_stats_set_evictions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 312, column: 22, scope: !99)
!101 = distinct !DISubprogram(name: "cache_compute_hit_rate", linkageName: "cache_compute_hit_rate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103}
!103 = !DILocalVariable(name: "total", scope: !101, file: !1, line: 316, type: !7)
!104 = !DILocation(line: 316, column: 5, scope: !101)
!105 = !DILocation(line: 316, scope: !101)
!106 = !DILocation(line: 317, column: 21, scope: !101)
!107 = !DILocation(line: 319, column: 5, scope: !101)
!108 = distinct !DISubprogram(name: "cache_should_evict", linkageName: "cache_should_evict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110}
!110 = !DILocalVariable(name: "size_mb", scope: !108, file: !1, line: 354, type: !7)
!111 = !DILocation(line: 354, column: 5, scope: !108)
!112 = !DILocation(line: 354, scope: !108)
!113 = !DILocation(line: 355, column: 40, scope: !108)
!114 = !DILocation(line: 356, column: 52, scope: !108)
!115 = !DILocation(line: 357, column: 5, scope: !108)
!116 = distinct !DISubprogram(name: "cache_entry_expired", linkageName: "cache_entry_expired", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119}
!118 = !DILocalVariable(name: "ttl_seconds", scope: !116, file: !1, line: 385, type: !7)
!119 = !DILocalVariable(name: "age", scope: !116, file: !1, line: 386, type: !7)
!120 = !DILocation(line: 384, column: 25, scope: !116)
!121 = !DILocation(line: 385, column: 5, scope: !116)
!122 = !DILocation(line: 385, scope: !116)
!123 = !DILocation(line: 386, column: 5, scope: !116)
!124 = !DILocation(line: 386, scope: !116)
!125 = !DILocation(line: 387, column: 29, scope: !116)
!126 = !DILocation(line: 388, column: 5, scope: !116)
!127 = distinct !DISubprogram(name: "cache_format_stats_text", linkageName: "cache_format_stats_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130, !131}
!129 = !DILocalVariable(name: "rate", scope: !127, file: !1, line: 416, type: !7)
!130 = !DILocalVariable(name: "size_kb", scope: !127, file: !1, line: 417, type: !7)
!131 = !DILocalVariable(name: "out", scope: !127, file: !1, line: 418, type: !7)
!132 = !DILocation(line: 416, column: 5, scope: !127)
!133 = !DILocation(line: 416, scope: !127)
!134 = !DILocation(line: 417, column: 5, scope: !127)
!135 = !DILocation(line: 417, scope: !127)
!136 = !DILocation(line: 418, column: 5, scope: !127)
!137 = !DILocation(line: 418, scope: !127)
!138 = !DILocation(line: 419, column: 9, scope: !127)
!139 = !DILocation(line: 420, column: 9, scope: !127)
!140 = !DILocation(line: 421, column: 9, scope: !127)
!141 = !DILocation(line: 422, column: 9, scope: !127)
!142 = !DILocation(line: 423, column: 9, scope: !127)
!143 = !DILocation(line: 424, column: 9, scope: !127)
!144 = !DILocation(line: 425, column: 5, scope: !127)
!145 = distinct !DISubprogram(name: "cache_format_stats_json", linkageName: "cache_format_stats_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149, !150, !151}
!147 = !DILocalVariable(name: "rate", scope: !145, file: !1, line: 445, type: !7)
!148 = !DILocalVariable(name: "lb", scope: !145, file: !1, line: 446, type: !7)
!149 = !DILocalVariable(name: "rb", scope: !145, file: !1, line: 447, type: !7)
!150 = !DILocalVariable(name: "q", scope: !145, file: !1, line: 448, type: !7)
!151 = !DILocalVariable(name: "out", scope: !145, file: !1, line: 451, type: !7)
!152 = !DILocation(line: 445, column: 5, scope: !145)
!153 = !DILocation(line: 445, scope: !145)
!154 = !DILocation(line: 446, column: 5, scope: !145)
!155 = !DILocation(line: 446, scope: !145)
!156 = !DILocation(line: 447, column: 5, scope: !145)
!157 = !DILocation(line: 447, scope: !145)
!158 = !DILocation(line: 448, column: 5, scope: !145)
!159 = !DILocation(line: 448, scope: !145)
!160 = !DILocation(line: 451, column: 5, scope: !145)
!161 = !DILocation(line: 451, scope: !145)
!162 = !DILocation(line: 452, column: 9, scope: !145)
!163 = !DILocation(line: 453, column: 9, scope: !145)
!164 = !DILocation(line: 454, column: 9, scope: !145)
!165 = !DILocation(line: 455, column: 9, scope: !145)
!166 = !DILocation(line: 456, column: 9, scope: !145)
!167 = !DILocation(line: 457, column: 9, scope: !145)
!168 = !DILocation(line: 458, column: 9, scope: !145)
!169 = !DILocation(line: 459, column: 5, scope: !145)
