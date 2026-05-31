; ModuleID = 'bootstrap/stage2/src/tools/build/cache_io_codec.vl'
source_filename = "bootstrap/stage2/src/tools/build/cache_io_codec.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\22\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"\\u00\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"# vela cache index v1\0A\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"[meta]\0A\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"version = \00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.17 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"compiler_version = \00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.19 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"target = \00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.21 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"created_unix = \00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"[stats]\0A\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"hits = \00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.26 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"misses = \00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.28 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"evictions = \00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"[entries.\00" }>
@.vstr.32 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"]\0A\00" }>
@.vstr.33 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"src_hash = \00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.35 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"flags_hash = \00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.37 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"dep_hash = \00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.39 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"target = \00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.41 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"output_path = \00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"size = \00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.45 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"created_unix = \00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.47 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"last_used_unix = \00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.49 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"hit_count = \00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.51 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"meta.version\00" }>
@.vstr.52 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"meta.compiler_version\00" }>
@.vstr.53 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"meta.target\00" }>
@.vstr.54 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"meta.created_unix\00" }>
@.vstr.55 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"stats.hits\00" }>
@.vstr.56 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"stats.misses\00" }>
@.vstr.57 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"stats.evictions\00" }>
@.vstr.58 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"entries.\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"entries.\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.61 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"src_hash\00" }>
@.vstr.62 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"flags_hash\00" }>
@.vstr.63 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dep_hash\00" }>
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"target\00" }>
@.vstr.65 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"output_path\00" }>
@.vstr.66 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"size\00" }>
@.vstr.67 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"created_unix\00" }>
@.vstr.68 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"last_used_unix\00" }>
@.vstr.69 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"hit_count\00" }>
@.vstr.70 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"src_hash\00" }>
@.vstr.71 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"flags_hash\00" }>
@.vstr.72 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dep_hash\00" }>
@.vstr.73 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"target\00" }>
@.vstr.74 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"output_path\00" }>
@.vstr.75 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"size\00" }>
@.vstr.76 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"created_unix\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @toml_doc_get_string(i64, i64)

declare i64 @toml_doc_get_int(i64, i64)

declare i64 @toml_doc_keys(i64)

declare i64 @toml_doc_has_key(i64, i64)

define internal i64 @cic_concat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @cic_concat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %c, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !6
  %call = call i64 @cic_concat(i64 %a1, i64 %b2), !dbg !11
  %c3 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @cic_concat(i64 %call, i64 %c3), !dbg !11
  ret i64 %call4, !dbg !11
}

define internal i64 @cic_concat4(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !12 {
entry:
  %a = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %a, align 8, !dbg !11
  %b = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %b, align 8, !dbg !11
  %c = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %c, align 8, !dbg !11
  %d = alloca i64, align 8, !dbg !11
  store i64 %3, ptr %d, align 8, !dbg !11
  %a1 = load i64, ptr %a, align 8, !dbg !13, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !13, !tbaa !6
  %c3 = load i64, ptr %c, align 8, !dbg !13, !tbaa !6
  %call = call i64 @cic_concat3(i64 %a1, i64 %b2, i64 %c3), !dbg !13
  %d4 = load i64, ptr %d, align 8, !dbg !13, !tbaa !6
  %call5 = call i64 @cic_concat(i64 %call, i64 %d4), !dbg !13
  ret i64 %call5, !dbg !13
}

define internal i64 @cic_toml_escape(i64 %0) !dbg !14 {
entry:
  %s = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %s, align 8, !dbg !13
  %out = alloca i64, align 8, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !22, !tbaa !6
    #dbg_declare(ptr %out, !16, !DIExpression(), !23)
  %i = alloca i64, align 8, !dbg !24
  store i64 0, ptr %i, align 8, !dbg !24, !tbaa !6
    #dbg_declare(ptr %i, !18, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !26, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !26, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !26
  %lt = icmp slt i64 %i1, %call, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !27, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !27, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !27
  %b = alloca i64, align 8, !dbg !27
  store i64 %chr, ptr %b, align 8, !dbg !27
    #dbg_declare(ptr %b, !19, !DIExpression(), !28)
  %eq = icmp eq i64 %chr, 92, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond5, label %then, label %else, !dbg !27

while.end:                                        ; preds = %while.cond
  %out68 = load i64, ptr %out, align 8, !dbg !29, !tbaa !6
  ret i64 %out68, !dbg !29

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !30, !tbaa !6
  %call7 = call i64 @cic_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !30
  store i64 %call7, ptr %out, align 8, !dbg !30, !tbaa !6
  br label %merge, !dbg !30

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 34, !dbg !30
  %eq.i649 = zext i1 %eq8 to i64, !dbg !30
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !30
  br i1 %cond10, label %then11, label %else12, !dbg !30

merge:                                            ; preds = %merge13, %then
  %ifval65 = phi i64 [ %call7, %then ], [ %ifval64, %merge13 ], !dbg !31
  %i66 = load i64, ptr %i, align 8, !dbg !32, !tbaa !6
  %add67 = add i64 %i66, 1, !dbg !32
  store i64 %add67, ptr %i, align 8, !dbg !32, !tbaa !6
  br label %while.cond, !dbg !32

then11:                                           ; preds = %else
  %out14 = load i64, ptr %out, align 8, !dbg !33, !tbaa !6
  %call15 = call i64 @cic_concat(i64 %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !33
  store i64 %call15, ptr %out, align 8, !dbg !33, !tbaa !6
  br label %merge13, !dbg !33

else12:                                           ; preds = %else
  %eq16 = icmp eq i64 %chr, 10, !dbg !33
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !33
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !33
  br i1 %cond18, label %then19, label %else20, !dbg !33

merge13:                                          ; preds = %merge21, %then11
  %ifval64 = phi i64 [ %call15, %then11 ], [ %ifval63, %merge21 ], !dbg !31
  br label %merge, !dbg !31

then19:                                           ; preds = %else12
  %out22 = load i64, ptr %out, align 8, !dbg !34, !tbaa !6
  %call23 = call i64 @cic_concat(i64 %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !34
  store i64 %call23, ptr %out, align 8, !dbg !34, !tbaa !6
  br label %merge21, !dbg !34

else20:                                           ; preds = %else12
  %eq24 = icmp eq i64 %chr, 13, !dbg !34
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !34
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !34
  br i1 %cond26, label %then27, label %else28, !dbg !34

merge21:                                          ; preds = %merge29, %then19
  %ifval63 = phi i64 [ %call23, %then19 ], [ %ifval62, %merge29 ], !dbg !31
  br label %merge13, !dbg !31

then27:                                           ; preds = %else20
  %out30 = load i64, ptr %out, align 8, !dbg !35, !tbaa !6
  %call31 = call i64 @cic_concat(i64 %out30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !35
  store i64 %call31, ptr %out, align 8, !dbg !35, !tbaa !6
  br label %merge29, !dbg !35

else28:                                           ; preds = %else20
  %eq32 = icmp eq i64 %chr, 9, !dbg !35
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !35
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !35
  br i1 %cond34, label %then35, label %else36, !dbg !35

merge29:                                          ; preds = %merge37, %then27
  %ifval62 = phi i64 [ %call31, %then27 ], [ %ifval61, %merge37 ], !dbg !31
  br label %merge21, !dbg !31

then35:                                           ; preds = %else28
  %out38 = load i64, ptr %out, align 8, !dbg !36, !tbaa !6
  %call39 = call i64 @cic_concat(i64 %out38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !36
  store i64 %call39, ptr %out, align 8, !dbg !36, !tbaa !6
  br label %merge37, !dbg !36

else36:                                           ; preds = %else28
  %lt40 = icmp slt i64 %chr, 32, !dbg !36
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !36
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !36
  br i1 %cond42, label %then43, label %else44, !dbg !36

merge37:                                          ; preds = %merge45, %then35
  %ifval61 = phi i64 [ %call39, %then35 ], [ %ifval, %merge45 ], !dbg !31
  br label %merge29, !dbg !31

then43:                                           ; preds = %else36
  %div = sdiv i64 %chr, 16, !dbg !37
  %rem = srem i64 %div, 16, !dbg !37
  %hi = alloca i64, align 8, !dbg !37
  store i64 %rem, ptr %hi, align 8, !dbg !37
    #dbg_declare(ptr %hi, !20, !DIExpression(), !38)
  %rem46 = srem i64 %chr, 16, !dbg !39
  %lo = alloca i64, align 8, !dbg !39
  store i64 %rem46, ptr %lo, align 8, !dbg !39
    #dbg_declare(ptr %lo, !21, !DIExpression(), !40)
  %out47 = load i64, ptr %out, align 8, !dbg !41, !tbaa !6
  %call48 = call i64 @cic_concat(i64 %out47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !41
  store i64 %call48, ptr %out, align 8, !dbg !41, !tbaa !6
  %out49 = load i64, ptr %out, align 8, !dbg !42, !tbaa !6
  %call50 = call i64 @hash_util_hex_nibble(i64 %rem), !dbg !42
  %call51 = call i64 @cic_concat(i64 %out49, i64 %call50), !dbg !42
  store i64 %call51, ptr %out, align 8, !dbg !42, !tbaa !6
  %out52 = load i64, ptr %out, align 8, !dbg !43, !tbaa !6
  %call53 = call i64 @hash_util_hex_nibble(i64 %rem46), !dbg !43
  %call54 = call i64 @cic_concat(i64 %out52, i64 %call53), !dbg !43
  store i64 %call54, ptr %out, align 8, !dbg !43, !tbaa !6
  br label %merge45, !dbg !43

else44:                                           ; preds = %else36
  %out55 = load i64, ptr %out, align 8, !dbg !31, !tbaa !6
  %s56 = load i64, ptr %s, align 8, !dbg !31, !tbaa !6
  %i57 = load i64, ptr %i, align 8, !dbg !31, !tbaa !6
  %i58 = load i64, ptr %i, align 8, !dbg !31, !tbaa !6
  %add = add i64 %i58, 1, !dbg !31
  %call59 = call i64 @slice(i64 %s56, i64 %i57, i64 %add), !dbg !31
  %call60 = call i64 @cic_concat(i64 %out55, i64 %call59), !dbg !31
  store i64 %call60, ptr %out, align 8, !dbg !31, !tbaa !6
  br label %merge45, !dbg !31

merge45:                                          ; preds = %else44, %then43
  %ifval = phi i64 [ %call54, %then43 ], [ %call60, %else44 ], !dbg !31
  br label %merge37, !dbg !31
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @hash_util_hex_nibble(i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @cic_quote(i64 %0) !dbg !44 {
entry:
  %s = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %s, align 8, !dbg !29
  %s1 = load i64, ptr %s, align 8, !dbg !45, !tbaa !6
  %call = call i64 @cic_toml_escape(i64 %s1), !dbg !45
  %call2 = call i64 @cic_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !45
  ret i64 %call2, !dbg !45
}

define internal i64 @cic_compose_key_string(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !46 {
entry:
  %src = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %src, align 8, !dbg !45
  %flags = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %flags, align 8, !dbg !45
  %dep = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %dep, align 8, !dbg !45
  %target = alloca i64, align 8, !dbg !45
  store i64 %3, ptr %target, align 8, !dbg !45
  %src1 = load i64, ptr %src, align 8, !dbg !47, !tbaa !6
  %flags2 = load i64, ptr %flags, align 8, !dbg !47, !tbaa !6
  %call = call i64 @cic_concat3(i64 %src1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %flags2), !dbg !47
  %dep3 = load i64, ptr %dep, align 8, !dbg !47, !tbaa !6
  %target4 = load i64, ptr %target, align 8, !dbg !47, !tbaa !6
  %call5 = call i64 @cic_concat3(i64 %dep3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %target4), !dbg !47
  %call6 = call i64 @cic_concat3(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call5), !dbg !47
  ret i64 %call6, !dbg !47
}

define internal i64 @cic_key_digest(i64 %0) !dbg !48 {
entry:
  %key_string = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %key_string, align 8, !dbg !47
  %key_string1 = load i64, ptr %key_string, align 8, !dbg !49, !tbaa !6
  %call = call i64 @hash_util_fnv1a64(i64 %key_string1), !dbg !49
  %call2 = call i64 @hash_util_i64_to_hex16(i64 %call), !dbg !49
  ret i64 %call2, !dbg !49
}

declare i64 @hash_util_i64_to_hex16(i64)

declare i64 @hash_util_fnv1a64(i64)

define internal i64 @cic_str_lt(i64 %0, i64 %1) !dbg !50 {
entry:
  %a = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %a, align 8, !dbg !49
  %b = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %b, align 8, !dbg !49
  %i = alloca i64, align 8, !dbg !58
  store i64 0, ptr %i, align 8, !dbg !58, !tbaa !6
    #dbg_declare(ptr %i, !52, !DIExpression(), !59)
  %a1 = load i64, ptr %a, align 8, !dbg !60, !tbaa !6
  %call = call i64 @len(i64 %a1), !dbg !60
  %an = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %an, align 8, !dbg !60
    #dbg_declare(ptr %an, !53, !DIExpression(), !61)
  %b2 = load i64, ptr %b, align 8, !dbg !62, !tbaa !6
  %call3 = call i64 @len(i64 %b2), !dbg !62
  %bn = alloca i64, align 8, !dbg !62
  store i64 %call3, ptr %bn, align 8, !dbg !62
    #dbg_declare(ptr %bn, !54, !DIExpression(), !63)
  %n = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %n, align 8, !dbg !64, !tbaa !6
    #dbg_declare(ptr %n, !55, !DIExpression(), !65)
  %n4 = load i64, ptr %n, align 8, !dbg !64, !tbaa !6
  %lt = icmp slt i64 %call3, %n4, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  store i64 %call3, ptr %n, align 8, !dbg !66, !tbaa !6
  br label %merge, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !66
  br label %while.cond, !dbg !67

while.cond:                                       ; preds = %merge24, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %n6 = load i64, ptr %n, align 8, !dbg !67, !tbaa !6
  %lt7 = icmp slt i64 %i5, %n6, !dbg !67
  %lt.i648 = zext i1 %lt7 to i64, !dbg !67
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !67
  br i1 %cond9, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %a10 = load i64, ptr %a, align 8, !dbg !68, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !68, !tbaa !6
  %chr = call i64 @byte_at(i64 %a10, i64 %i11), !dbg !68
  %ca = alloca i64, align 8, !dbg !68
  store i64 %chr, ptr %ca, align 8, !dbg !68
    #dbg_declare(ptr %ca, !56, !DIExpression(), !69)
  %b12 = load i64, ptr %b, align 8, !dbg !70, !tbaa !6
  %i13 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %chr14 = call i64 @byte_at(i64 %b12, i64 %i13), !dbg !70
  %cb = alloca i64, align 8, !dbg !70
  store i64 %chr14, ptr %cb, align 8, !dbg !70
    #dbg_declare(ptr %cb, !57, !DIExpression(), !71)
  %lt15 = icmp slt i64 %chr, %chr14, !dbg !70
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !70
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !70
  br i1 %cond17, label %then18, label %else19, !dbg !70

while.end:                                        ; preds = %while.cond
  %lt26 = icmp slt i64 %call, %call3, !dbg !72
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !72
  ret i64 %lt.i6427, !dbg !72

then18:                                           ; preds = %while.body
  ret i64 1, !dbg !73

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !73

merge20:                                          ; preds = %else19
  %gt = icmp sgt i64 %chr, %chr14, !dbg !73
  %gt.i64 = zext i1 %gt to i64, !dbg !73
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !73
  br i1 %cond21, label %then22, label %else23, !dbg !73

then22:                                           ; preds = %merge20
  ret i64 0, !dbg !74

else23:                                           ; preds = %merge20
  br label %merge24, !dbg !74

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !75, !tbaa !6
  %add = add i64 %i25, 1, !dbg !75
  store i64 %add, ptr %i, align 8, !dbg !75, !tbaa !6
  br label %while.cond, !dbg !75
}

define internal i64 @cic_sorted_indices(i64 %0) !dbg !76 {
entry:
  %idx = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %idx, align 8, !dbg !72
  %order = alloca i64, align 8, !dbg !90
  %call = call i64 @List.new(), !dbg !90
  store i64 %call, ptr %order, align 8, !dbg !90, !tbaa !6
    #dbg_declare(ptr %order, !78, !DIExpression(), !91)
  %idx1 = load i64, ptr %idx, align 8, !dbg !92, !tbaa !6
  %call2 = call i64 @CacheIndex.__field_get_entry_keys(i64 %idx1), !dbg !92
  %keys = alloca i64, align 8, !dbg !92
  store i64 %call2, ptr %keys, align 8, !dbg !92
    #dbg_declare(ptr %keys, !79, !DIExpression(), !93)
  %tlen = call i64 @__typed_list_len(i64 %call2), !dbg !94
  %n = alloca i64, align 8, !dbg !94
  store i64 %tlen, ptr %n, align 8, !dbg !94
    #dbg_declare(ptr %n, !80, !DIExpression(), !95)
  %i = alloca i64, align 8, !dbg !96
  store i64 0, ptr %i, align 8, !dbg !96, !tbaa !6
    #dbg_declare(ptr %i, !81, !DIExpression(), !97)
  br label %while.cond, !dbg !98

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !98, !tbaa !6
  %lt = icmp slt i64 %i3, %tlen, !dbg !98
  %lt.i64 = zext i1 %lt to i64, !dbg !98
  %cond = trunc i64 %lt.i64 to i1, !dbg !98
  br i1 %cond, label %while.body, label %while.end, !dbg !98

while.body:                                       ; preds = %while.cond
  %order4 = load i64, ptr %order, align 8, !dbg !98, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !98, !tbaa !6
  %call6 = call i64 @List.push(i64 %order4, i64 %i5), !dbg !98
  %i7 = load i64, ptr %i, align 8, !dbg !99, !tbaa !6
  %add = add i64 %i7, 1, !dbg !99
  store i64 %add, ptr %i, align 8, !dbg !99, !tbaa !6
  br label %while.cond, !dbg !99

while.end:                                        ; preds = %while.cond
  %a = alloca i64, align 8, !dbg !100
  store i64 0, ptr %a, align 8, !dbg !100, !tbaa !6
    #dbg_declare(ptr %a, !82, !DIExpression(), !101)
  br label %while.cond8, !dbg !102

while.cond8:                                      ; preds = %merge44, %while.end
  %a11 = load i64, ptr %a, align 8, !dbg !102, !tbaa !6
  %lt12 = icmp slt i64 %a11, %tlen, !dbg !102
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !102
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !102
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !102

while.body9:                                      ; preds = %while.cond8
  %best = alloca i64, align 8, !dbg !103
  %a15 = load i64, ptr %a, align 8, !dbg !103, !tbaa !6
  store i64 %a15, ptr %best, align 8, !dbg !103, !tbaa !6
    #dbg_declare(ptr %best, !83, !DIExpression(), !104)
  %b = alloca i64, align 8, !dbg !105
  %a16 = load i64, ptr %a, align 8, !dbg !105, !tbaa !6
  %add17 = add i64 %a16, 1, !dbg !105
  store i64 %add17, ptr %b, align 8, !dbg !105, !tbaa !6
    #dbg_declare(ptr %b, !84, !DIExpression(), !106)
  br label %while.cond18, !dbg !107

while.end10:                                      ; preds = %while.cond8
  %order90 = load i64, ptr %order, align 8, !dbg !108, !tbaa !6
  ret i64 %order90, !dbg !108

while.cond18:                                     ; preds = %merge, %while.body9
  %b21 = load i64, ptr %b, align 8, !dbg !107, !tbaa !6
  %lt22 = icmp slt i64 %b21, %tlen, !dbg !107
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !107
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !107
  br i1 %cond24, label %while.body19, label %while.end20, !dbg !107

while.body19:                                     ; preds = %while.cond18
  %order25 = load i64, ptr %order, align 8, !dbg !109, !tbaa !6
  %best26 = load i64, ptr %best, align 8, !dbg !109, !tbaa !6
  %idx27 = call i64 @List.__index(i64 %order25, i64 %best26), !dbg !109
  %tget = call i64 @__typed_list_get_8(i64 %call2, i64 %idx27), !dbg !109
  %ka = alloca i64, align 8, !dbg !109
  store i64 %tget, ptr %ka, align 8, !dbg !109
    #dbg_declare(ptr %ka, !85, !DIExpression(), !110)
  %order28 = load i64, ptr %order, align 8, !dbg !111, !tbaa !6
  %b29 = load i64, ptr %b, align 8, !dbg !111, !tbaa !6
  %idx30 = call i64 @List.__index(i64 %order28, i64 %b29), !dbg !111
  %tget31 = call i64 @__typed_list_get_8(i64 %call2, i64 %idx30), !dbg !111
  %kb = alloca i64, align 8, !dbg !111
  store i64 %tget31, ptr %kb, align 8, !dbg !111
    #dbg_declare(ptr %kb, !86, !DIExpression(), !112)
  %call32 = call i64 @cic_key_digest(i64 %tget31), !dbg !111
  %call33 = call i64 @cic_key_digest(i64 %tget), !dbg !111
  %call34 = call i64 @cic_str_lt(i64 %call32, i64 %call33), !dbg !111
  %cond35 = trunc i64 %call34 to i1, !dbg !111
  br i1 %cond35, label %then, label %else, !dbg !111

while.end20:                                      ; preds = %while.cond18
  %best39 = load i64, ptr %best, align 8, !dbg !113, !tbaa !6
  %a40 = load i64, ptr %a, align 8, !dbg !113, !tbaa !6
  %ne = icmp ne i64 %best39, %a40, !dbg !113
  %ne.i64 = zext i1 %ne to i64, !dbg !113
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !113
  br i1 %cond41, label %then42, label %else43, !dbg !113

then:                                             ; preds = %while.body19
  %b36 = load i64, ptr %b, align 8, !dbg !114, !tbaa !6
  store i64 %b36, ptr %best, align 8, !dbg !114, !tbaa !6
  br label %merge, !dbg !114

else:                                             ; preds = %while.body19
  br label %merge, !dbg !114

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %b36, %then ], [ 0, %else ], !dbg !114
  %b37 = load i64, ptr %b, align 8, !dbg !113, !tbaa !6
  %add38 = add i64 %b37, 1, !dbg !113
  store i64 %add38, ptr %b, align 8, !dbg !113, !tbaa !6
  br label %while.cond18, !dbg !113

then42:                                           ; preds = %while.end20
  %order45 = load i64, ptr %order, align 8, !dbg !115, !tbaa !6
  %a46 = load i64, ptr %a, align 8, !dbg !115, !tbaa !6
  %idx47 = call i64 @List.__index(i64 %order45, i64 %a46), !dbg !115
  %tmp = alloca i64, align 8, !dbg !115
  store i64 %idx47, ptr %tmp, align 8, !dbg !115
    #dbg_declare(ptr %tmp, !87, !DIExpression(), !116)
  %swapped = alloca i64, align 8, !dbg !117
  %call48 = call i64 @List.new(), !dbg !117
  store i64 %call48, ptr %swapped, align 8, !dbg !117, !tbaa !6
    #dbg_declare(ptr %swapped, !88, !DIExpression(), !118)
  %k = alloca i64, align 8, !dbg !119
  store i64 0, ptr %k, align 8, !dbg !119, !tbaa !6
    #dbg_declare(ptr %k, !89, !DIExpression(), !120)
  br label %while.cond49, !dbg !121

else43:                                           ; preds = %while.end20
  br label %merge44, !dbg !122

merge44:                                          ; preds = %else43, %while.end51
  %ifval87 = phi i64 [ %swapped86, %while.end51 ], [ 0, %else43 ], !dbg !122
  %a88 = load i64, ptr %a, align 8, !dbg !123, !tbaa !6
  %add89 = add i64 %a88, 1, !dbg !123
  store i64 %add89, ptr %a, align 8, !dbg !123, !tbaa !6
  br label %while.cond8, !dbg !123

while.cond49:                                     ; preds = %merge61, %then42
  %k52 = load i64, ptr %k, align 8, !dbg !121, !tbaa !6
  %lt53 = icmp slt i64 %k52, %tlen, !dbg !121
  %lt.i6454 = zext i1 %lt53 to i64, !dbg !121
  %cond55 = trunc i64 %lt.i6454 to i1, !dbg !121
  br i1 %cond55, label %while.body50, label %while.end51, !dbg !121

while.body50:                                     ; preds = %while.cond49
  %k56 = load i64, ptr %k, align 8, !dbg !121, !tbaa !6
  %a57 = load i64, ptr %a, align 8, !dbg !121, !tbaa !6
  %eq = icmp eq i64 %k56, %a57, !dbg !121
  %eq.i64 = zext i1 %eq to i64, !dbg !121
  %cond58 = trunc i64 %eq.i64 to i1, !dbg !121
  br i1 %cond58, label %then59, label %else60, !dbg !121

while.end51:                                      ; preds = %while.cond49
  %swapped86 = load i64, ptr %swapped, align 8, !dbg !122, !tbaa !6
  store i64 %swapped86, ptr %order, align 8, !dbg !122, !tbaa !6
  br label %merge44, !dbg !122

then59:                                           ; preds = %while.body50
  %swapped62 = load i64, ptr %swapped, align 8, !dbg !121, !tbaa !6
  %order63 = load i64, ptr %order, align 8, !dbg !121, !tbaa !6
  %best64 = load i64, ptr %best, align 8, !dbg !121, !tbaa !6
  %idx65 = call i64 @List.__index(i64 %order63, i64 %best64), !dbg !121
  %call66 = call i64 @List.push(i64 %swapped62, i64 %idx65), !dbg !121
  br label %merge61, !dbg !121

else60:                                           ; preds = %while.body50
  %k67 = load i64, ptr %k, align 8, !dbg !121, !tbaa !6
  %best68 = load i64, ptr %best, align 8, !dbg !121, !tbaa !6
  %eq69 = icmp eq i64 %k67, %best68, !dbg !121
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !121
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !121
  br i1 %cond71, label %then72, label %else73, !dbg !121

merge61:                                          ; preds = %merge74, %then59
  %ifval83 = phi i64 [ %call66, %then59 ], [ %ifval82, %merge74 ], !dbg !121
  %k84 = load i64, ptr %k, align 8, !dbg !124, !tbaa !6
  %add85 = add i64 %k84, 1, !dbg !124
  store i64 %add85, ptr %k, align 8, !dbg !124, !tbaa !6
  br label %while.cond49, !dbg !124

then72:                                           ; preds = %else60
  %swapped75 = load i64, ptr %swapped, align 8, !dbg !121, !tbaa !6
  %call76 = call i64 @List.push(i64 %swapped75, i64 %idx47), !dbg !121
  br label %merge74, !dbg !121

else73:                                           ; preds = %else60
  %swapped77 = load i64, ptr %swapped, align 8, !dbg !121, !tbaa !6
  %order78 = load i64, ptr %order, align 8, !dbg !121, !tbaa !6
  %k79 = load i64, ptr %k, align 8, !dbg !121, !tbaa !6
  %idx80 = call i64 @List.__index(i64 %order78, i64 %k79), !dbg !121
  %call81 = call i64 @List.push(i64 %swapped77, i64 %idx80), !dbg !121
  br label %merge74, !dbg !121

merge74:                                          ; preds = %else73, %then72
  %ifval82 = phi i64 [ %call76, %then72 ], [ %call81, %else73 ], !dbg !121
  br label %merge61, !dbg !121
}

declare i64 @List.new()

declare i64 @CacheIndex.__field_get_entry_keys(i64)

declare i64 @__typed_list_len(i64)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @cic_digest_seen(i64 %0, i64 %1) !dbg !125 {
entry:
  %xs = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %xs, align 8, !dbg !108
  %name = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %name, align 8, !dbg !108
  %i = alloca i64, align 8, !dbg !128
  store i64 0, ptr %i, align 8, !dbg !128, !tbaa !6
    #dbg_declare(ptr %i, !127, !DIExpression(), !129)
  br label %while.cond, !dbg !130

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !130, !tbaa !6
  %xs2 = load i64, ptr %xs, align 8, !dbg !130, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !130
  %lt = icmp slt i64 %i1, %tlen, !dbg !130
  %lt.i64 = zext i1 %lt to i64, !dbg !130
  %cond = trunc i64 %lt.i64 to i1, !dbg !130
  br i1 %cond, label %while.body, label %while.end, !dbg !130

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !130, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !130, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !130
  %name5 = load i64, ptr %name, align 8, !dbg !130, !tbaa !6
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !130
  %cond6 = trunc i64 %streq to i1, !dbg !130
  br i1 %cond6, label %then, label %else, !dbg !130

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !131

then:                                             ; preds = %while.body
  ret i64 1, !dbg !132

else:                                             ; preds = %while.body
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !133, !tbaa !6
  %add = add i64 %i7, 1, !dbg !133
  store i64 %add, ptr %i, align 8, !dbg !133, !tbaa !6
  br label %while.cond, !dbg !133
}

declare i64 @str_eq(i64, i64)

define internal i64 @cic_doc_str(i64 %0, i64 %1) !dbg !134 {
entry:
  %doc = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %doc, align 8, !dbg !131
  %key = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %key, align 8, !dbg !131
  %doc1 = load i64, ptr %doc, align 8, !dbg !131, !tbaa !6
  %key2 = load i64, ptr %key, align 8, !dbg !131, !tbaa !6
  %call = call i64 @toml_doc_get_string(i64 %doc1, i64 %key2), !dbg !131
  %match.res = alloca i64, align 8, !dbg !131
  store i64 0, ptr %match.res, align 8, !dbg !131
  %tag = and i64 %call, 255, !dbg !131
  %tag.val = call i64 @Option.Some(), !dbg !131
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !131
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !131

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !135
  ret i64 %match.val, !dbg !135

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !131
  ret i64 %payload, !dbg !136

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !136
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !136
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !136

match.arm3:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !135
}

declare i64 @Option.Some()

declare i64 @Option.None()

define internal i64 @cic_doc_int(i64 %0, i64 %1) !dbg !137 {
entry:
  %doc = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %doc, align 8, !dbg !135
  %key = alloca i64, align 8, !dbg !135
  store i64 %1, ptr %key, align 8, !dbg !135
  %doc1 = load i64, ptr %doc, align 8, !dbg !135, !tbaa !6
  %key2 = load i64, ptr %key, align 8, !dbg !135, !tbaa !6
  %call = call i64 @toml_doc_get_int(i64 %doc1, i64 %key2), !dbg !135
  %match.res = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  %tag = and i64 %call, 255, !dbg !135
  %tag.val = call i64 @Option.Some(), !dbg !135
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !135
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !135

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !138
  ret i64 %match.val, !dbg !138

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !135
  ret i64 %payload, !dbg !139

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !139
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !139
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !139

match.arm3:                                       ; preds = %match.next
  ret i64 0, !dbg !138
}

define internal i64 @cic_starts_with(i64 %0, i64 %1) !dbg !140 {
entry:
  %s = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %s, align 8, !dbg !138
  %prefix = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %prefix, align 8, !dbg !138
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !144, !tbaa !6
  %call = call i64 @len(i64 %prefix1), !dbg !144
  %pl = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %pl, align 8, !dbg !144
    #dbg_declare(ptr %pl, !142, !DIExpression(), !145)
  %s2 = load i64, ptr %s, align 8, !dbg !144, !tbaa !6
  %call3 = call i64 @len(i64 %s2), !dbg !144
  %lt = icmp slt i64 %call3, %call, !dbg !144
  %lt.i64 = zext i1 %lt to i64, !dbg !144
  %cond = trunc i64 %lt.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  ret i64 0, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !147
  store i64 0, ptr %i, align 8, !dbg !147, !tbaa !6
    #dbg_declare(ptr %i, !143, !DIExpression(), !148)
  br label %while.cond, !dbg !149

while.cond:                                       ; preds = %merge16, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !149, !tbaa !6
  %lt5 = icmp slt i64 %i4, %call, !dbg !149
  %lt.i646 = zext i1 %lt5 to i64, !dbg !149
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !149
  br i1 %cond7, label %while.body, label %while.end, !dbg !149

while.body:                                       ; preds = %while.cond
  %s8 = load i64, ptr %s, align 8, !dbg !149, !tbaa !6
  %i9 = load i64, ptr %i, align 8, !dbg !149, !tbaa !6
  %chr = call i64 @byte_at(i64 %s8, i64 %i9), !dbg !149
  %prefix10 = load i64, ptr %prefix, align 8, !dbg !149, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !149, !tbaa !6
  %chr12 = call i64 @byte_at(i64 %prefix10, i64 %i11), !dbg !149
  %ne = icmp ne i64 %chr, %chr12, !dbg !149
  %ne.i64 = zext i1 %ne to i64, !dbg !149
  %cond13 = trunc i64 %ne.i64 to i1, !dbg !149
  br i1 %cond13, label %then14, label %else15, !dbg !149

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !150

then14:                                           ; preds = %while.body
  ret i64 0, !dbg !151

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !151

merge16:                                          ; preds = %else15
  %i17 = load i64, ptr %i, align 8, !dbg !152, !tbaa !6
  %add = add i64 %i17, 1, !dbg !152
  store i64 %add, ptr %i, align 8, !dbg !152, !tbaa !6
  br label %while.cond, !dbg !152
}

define internal i64 @cic_index_of_byte(i64 %0, i64 %1, i64 %2) !dbg !153 {
entry:
  %s = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %s, align 8, !dbg !150
  %b = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %b, align 8, !dbg !150
  %from = alloca i64, align 8, !dbg !150
  store i64 %2, ptr %from, align 8, !dbg !150
  %i = alloca i64, align 8, !dbg !156
  %from1 = load i64, ptr %from, align 8, !dbg !156, !tbaa !6
  store i64 %from1, ptr %i, align 8, !dbg !156, !tbaa !6
    #dbg_declare(ptr %i, !155, !DIExpression(), !157)
  br label %while.cond, !dbg !158

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !158, !tbaa !6
  %s3 = load i64, ptr %s, align 8, !dbg !158, !tbaa !6
  %call = call i64 @len(i64 %s3), !dbg !158
  %lt = icmp slt i64 %i2, %call, !dbg !158
  %lt.i64 = zext i1 %lt to i64, !dbg !158
  %cond = trunc i64 %lt.i64 to i1, !dbg !158
  br i1 %cond, label %while.body, label %while.end, !dbg !158

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !158, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !158, !tbaa !6
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !158
  %b6 = load i64, ptr %b, align 8, !dbg !158, !tbaa !6
  %eq = icmp eq i64 %chr, %b6, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond7, label %then, label %else, !dbg !158

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !159

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !160, !tbaa !6
  ret i64 %i8, !dbg !160

else:                                             ; preds = %while.body
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !161, !tbaa !6
  %add = add i64 %i9, 1, !dbg !161
  store i64 %add, ptr %i, align 8, !dbg !161, !tbaa !6
  br label %while.cond, !dbg !161
}

define i64 @cache_index_serialise(i64 %0) !dbg !162 {
entry:
  %idx = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %idx, align 8, !dbg !159
  %out = alloca i64, align 8, !dbg !186
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !186, !tbaa !6
    #dbg_declare(ptr %out, !164, !DIExpression(), !187)
  %out1 = load i64, ptr %out, align 8, !dbg !188, !tbaa !6
  %call = call i64 @cic_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !188
  store i64 %call, ptr %out, align 8, !dbg !188, !tbaa !6
  %out2 = load i64, ptr %out, align 8, !dbg !189, !tbaa !6
  %idx3 = load i64, ptr %idx, align 8, !dbg !189, !tbaa !6
  %call4 = call i64 @CacheIndex.__field_get_version(i64 %idx3), !dbg !189
  %call5 = call i64 @hash_util_i64_to_dec(i64 %call4), !dbg !189
  %call6 = call i64 @cic_concat3(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call5), !dbg !189
  store i64 %call6, ptr %out, align 8, !dbg !189, !tbaa !6
  %out7 = load i64, ptr %out, align 8, !dbg !190, !tbaa !6
  %call8 = call i64 @cic_concat(i64 %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !190
  store i64 %call8, ptr %out, align 8, !dbg !190, !tbaa !6
  %out9 = load i64, ptr %out, align 8, !dbg !191, !tbaa !6
  %idx10 = load i64, ptr %idx, align 8, !dbg !191, !tbaa !6
  %call11 = call i64 @CacheIndex.__field_get_compiler_version(i64 %idx10), !dbg !191
  %call12 = call i64 @cic_quote(i64 %call11), !dbg !191
  %call13 = call i64 @cic_concat3(i64 %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call12), !dbg !191
  store i64 %call13, ptr %out, align 8, !dbg !191, !tbaa !6
  %out14 = load i64, ptr %out, align 8, !dbg !192, !tbaa !6
  %call15 = call i64 @cic_concat(i64 %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !192
  store i64 %call15, ptr %out, align 8, !dbg !192, !tbaa !6
  %out16 = load i64, ptr %out, align 8, !dbg !193, !tbaa !6
  %idx17 = load i64, ptr %idx, align 8, !dbg !193, !tbaa !6
  %call18 = call i64 @CacheIndex.__field_get_target(i64 %idx17), !dbg !193
  %call19 = call i64 @cic_quote(i64 %call18), !dbg !193
  %call20 = call i64 @cic_concat3(i64 %out16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call19), !dbg !193
  store i64 %call20, ptr %out, align 8, !dbg !193, !tbaa !6
  %out21 = load i64, ptr %out, align 8, !dbg !194, !tbaa !6
  %call22 = call i64 @cic_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !194
  store i64 %call22, ptr %out, align 8, !dbg !194, !tbaa !6
  %out23 = load i64, ptr %out, align 8, !dbg !195, !tbaa !6
  %idx24 = load i64, ptr %idx, align 8, !dbg !195, !tbaa !6
  %call25 = call i64 @CacheIndex.__field_get_created_unix(i64 %idx24), !dbg !195
  %call26 = call i64 @hash_util_i64_to_dec(i64 %call25), !dbg !195
  %call27 = call i64 @cic_concat3(i64 %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call26), !dbg !195
  store i64 %call27, ptr %out, align 8, !dbg !195, !tbaa !6
  %out28 = load i64, ptr %out, align 8, !dbg !196, !tbaa !6
  %call29 = call i64 @cic_concat(i64 %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !196
  store i64 %call29, ptr %out, align 8, !dbg !196, !tbaa !6
  %out30 = load i64, ptr %out, align 8, !dbg !197, !tbaa !6
  %call31 = call i64 @cic_concat(i64 %out30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !197
  store i64 %call31, ptr %out, align 8, !dbg !197, !tbaa !6
  %idx32 = load i64, ptr %idx, align 8, !dbg !198, !tbaa !6
  %call33 = call i64 @CacheIndex.__field_get_stats(i64 %idx32), !dbg !198
  %stats = alloca i64, align 8, !dbg !198
  store i64 %call33, ptr %stats, align 8, !dbg !198
    #dbg_declare(ptr %stats, !165, !DIExpression(), !199)
  %out34 = load i64, ptr %out, align 8, !dbg !200, !tbaa !6
  %call35 = call i64 @cache_stats_hits(i64 %call33), !dbg !200
  %call36 = call i64 @hash_util_i64_to_dec(i64 %call35), !dbg !200
  %call37 = call i64 @cic_concat3(i64 %out34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call36), !dbg !200
  store i64 %call37, ptr %out, align 8, !dbg !200, !tbaa !6
  %out38 = load i64, ptr %out, align 8, !dbg !201, !tbaa !6
  %call39 = call i64 @cic_concat(i64 %out38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !201
  store i64 %call39, ptr %out, align 8, !dbg !201, !tbaa !6
  %out40 = load i64, ptr %out, align 8, !dbg !202, !tbaa !6
  %call41 = call i64 @cache_stats_misses(i64 %call33), !dbg !202
  %call42 = call i64 @hash_util_i64_to_dec(i64 %call41), !dbg !202
  %call43 = call i64 @cic_concat3(i64 %out40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %call42), !dbg !202
  store i64 %call43, ptr %out, align 8, !dbg !202, !tbaa !6
  %out44 = load i64, ptr %out, align 8, !dbg !203, !tbaa !6
  %call45 = call i64 @cic_concat(i64 %out44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !203
  store i64 %call45, ptr %out, align 8, !dbg !203, !tbaa !6
  %out46 = load i64, ptr %out, align 8, !dbg !204, !tbaa !6
  %call47 = call i64 @cache_stats_evictions(i64 %call33), !dbg !204
  %call48 = call i64 @hash_util_i64_to_dec(i64 %call47), !dbg !204
  %call49 = call i64 @cic_concat3(i64 %out46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call48), !dbg !204
  store i64 %call49, ptr %out, align 8, !dbg !204, !tbaa !6
  %out50 = load i64, ptr %out, align 8, !dbg !205, !tbaa !6
  %call51 = call i64 @cic_concat(i64 %out50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !205
  store i64 %call51, ptr %out, align 8, !dbg !205, !tbaa !6
  %idx52 = load i64, ptr %idx, align 8, !dbg !206, !tbaa !6
  %call53 = call i64 @cic_sorted_indices(i64 %idx52), !dbg !206
  %order = alloca i64, align 8, !dbg !206
  store i64 %call53, ptr %order, align 8, !dbg !206
    #dbg_declare(ptr %order, !166, !DIExpression(), !207)
  %idx54 = load i64, ptr %idx, align 8, !dbg !208, !tbaa !6
  %call55 = call i64 @CacheIndex.__field_get_entry_keys(i64 %idx54), !dbg !208
  %keys = alloca i64, align 8, !dbg !208
  store i64 %call55, ptr %keys, align 8, !dbg !208
    #dbg_declare(ptr %keys, !167, !DIExpression(), !209)
  %idx56 = load i64, ptr %idx, align 8, !dbg !210, !tbaa !6
  %call57 = call i64 @CacheIndex.__field_get_entry_src_hashes(i64 %idx56), !dbg !210
  %srcs = alloca i64, align 8, !dbg !210
  store i64 %call57, ptr %srcs, align 8, !dbg !210
    #dbg_declare(ptr %srcs, !168, !DIExpression(), !211)
  %idx58 = load i64, ptr %idx, align 8, !dbg !212, !tbaa !6
  %call59 = call i64 @CacheIndex.__field_get_entry_flags_hashes(i64 %idx58), !dbg !212
  %flags = alloca i64, align 8, !dbg !212
  store i64 %call59, ptr %flags, align 8, !dbg !212
    #dbg_declare(ptr %flags, !169, !DIExpression(), !213)
  %idx60 = load i64, ptr %idx, align 8, !dbg !214, !tbaa !6
  %call61 = call i64 @CacheIndex.__field_get_entry_dep_hashes(i64 %idx60), !dbg !214
  %deps = alloca i64, align 8, !dbg !214
  store i64 %call61, ptr %deps, align 8, !dbg !214
    #dbg_declare(ptr %deps, !170, !DIExpression(), !215)
  %idx62 = load i64, ptr %idx, align 8, !dbg !216, !tbaa !6
  %call63 = call i64 @CacheIndex.__field_get_entry_targets(i64 %idx62), !dbg !216
  %tgts = alloca i64, align 8, !dbg !216
  store i64 %call63, ptr %tgts, align 8, !dbg !216
    #dbg_declare(ptr %tgts, !171, !DIExpression(), !217)
  %idx64 = load i64, ptr %idx, align 8, !dbg !218, !tbaa !6
  %call65 = call i64 @CacheIndex.__field_get_entry_paths(i64 %idx64), !dbg !218
  %paths = alloca i64, align 8, !dbg !218
  store i64 %call65, ptr %paths, align 8, !dbg !218
    #dbg_declare(ptr %paths, !172, !DIExpression(), !219)
  %idx66 = load i64, ptr %idx, align 8, !dbg !220, !tbaa !6
  %call67 = call i64 @CacheIndex.__field_get_entry_sizes(i64 %idx66), !dbg !220
  %sizes = alloca i64, align 8, !dbg !220
  store i64 %call67, ptr %sizes, align 8, !dbg !220
    #dbg_declare(ptr %sizes, !173, !DIExpression(), !221)
  %idx68 = load i64, ptr %idx, align 8, !dbg !222, !tbaa !6
  %call69 = call i64 @CacheIndex.__field_get_entry_created(i64 %idx68), !dbg !222
  %cres = alloca i64, align 8, !dbg !222
  store i64 %call69, ptr %cres, align 8, !dbg !222
    #dbg_declare(ptr %cres, !174, !DIExpression(), !223)
  %idx70 = load i64, ptr %idx, align 8, !dbg !224, !tbaa !6
  %call71 = call i64 @CacheIndex.__field_get_entry_last_used(i64 %idx70), !dbg !224
  %lasts = alloca i64, align 8, !dbg !224
  store i64 %call71, ptr %lasts, align 8, !dbg !224
    #dbg_declare(ptr %lasts, !175, !DIExpression(), !225)
  %idx72 = load i64, ptr %idx, align 8, !dbg !226, !tbaa !6
  %call73 = call i64 @CacheIndex.__field_get_entry_hit_counts(i64 %idx72), !dbg !226
  %hits = alloca i64, align 8, !dbg !226
  store i64 %call73, ptr %hits, align 8, !dbg !226
    #dbg_declare(ptr %hits, !176, !DIExpression(), !227)
  %i = alloca i64, align 8, !dbg !228
  store i64 0, ptr %i, align 8, !dbg !228, !tbaa !6
    #dbg_declare(ptr %i, !177, !DIExpression(), !229)
  br label %while.cond, !dbg !230

while.cond:                                       ; preds = %while.body, %entry
  %i74 = load i64, ptr %i, align 8, !dbg !230, !tbaa !6
  %call75 = call i64 @List.len(i64 %call53), !dbg !230
  %lt = icmp slt i64 %i74, %call75, !dbg !230
  %lt.i64 = zext i1 %lt to i64, !dbg !230
  %cond = trunc i64 %lt.i64 to i1, !dbg !230
  br i1 %cond, label %while.body, label %while.end, !dbg !230

while.body:                                       ; preds = %while.cond
  %i76 = load i64, ptr %i, align 8, !dbg !231, !tbaa !6
  %idx77 = call i64 @List.__index(i64 %call53, i64 %i76), !dbg !231
  %slot = alloca i64, align 8, !dbg !231
  store i64 %idx77, ptr %slot, align 8, !dbg !231
    #dbg_declare(ptr %slot, !178, !DIExpression(), !232)
  %tget = call i64 @__typed_list_get_8(i64 %call55, i64 %idx77), !dbg !233
  %ks = alloca i64, align 8, !dbg !233
  store i64 %tget, ptr %ks, align 8, !dbg !233
    #dbg_declare(ptr %ks, !179, !DIExpression(), !234)
  %tget78 = call i64 @__typed_list_get_8(i64 %call57, i64 %idx77), !dbg !235
  %src = alloca i64, align 8, !dbg !235
  store i64 %tget78, ptr %src, align 8, !dbg !235
    #dbg_declare(ptr %src, !180, !DIExpression(), !236)
  %tget79 = call i64 @__typed_list_get_8(i64 %call59, i64 %idx77), !dbg !237
  %flg = alloca i64, align 8, !dbg !237
  store i64 %tget79, ptr %flg, align 8, !dbg !237
    #dbg_declare(ptr %flg, !181, !DIExpression(), !238)
  %tget80 = call i64 @__typed_list_get_8(i64 %call61, i64 %idx77), !dbg !239
  %dep = alloca i64, align 8, !dbg !239
  store i64 %tget80, ptr %dep, align 8, !dbg !239
    #dbg_declare(ptr %dep, !182, !DIExpression(), !240)
  %tget81 = call i64 @__typed_list_get_8(i64 %call63, i64 %idx77), !dbg !241
  %tgt = alloca i64, align 8, !dbg !241
  store i64 %tget81, ptr %tgt, align 8, !dbg !241
    #dbg_declare(ptr %tgt, !183, !DIExpression(), !242)
  %tget82 = call i64 @__typed_list_get_8(i64 %call65, i64 %idx77), !dbg !243
  %pth = alloca i64, align 8, !dbg !243
  store i64 %tget82, ptr %pth, align 8, !dbg !243
    #dbg_declare(ptr %pth, !184, !DIExpression(), !244)
  %call83 = call i64 @cic_key_digest(i64 %tget), !dbg !245
  %dgst = alloca i64, align 8, !dbg !245
  store i64 %call83, ptr %dgst, align 8, !dbg !245
    #dbg_declare(ptr %dgst, !185, !DIExpression(), !246)
  %out84 = load i64, ptr %out, align 8, !dbg !247, !tbaa !6
  %call85 = call i64 @cic_concat(i64 %out84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !247
  store i64 %call85, ptr %out, align 8, !dbg !247, !tbaa !6
  %out86 = load i64, ptr %out, align 8, !dbg !248, !tbaa !6
  %call87 = call i64 @cic_concat4(i64 %out86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !248
  store i64 %call87, ptr %out, align 8, !dbg !248, !tbaa !6
  %out88 = load i64, ptr %out, align 8, !dbg !249, !tbaa !6
  %call89 = call i64 @cic_quote(i64 %tget78), !dbg !249
  %call90 = call i64 @cic_concat4(i64 %out88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !249
  store i64 %call90, ptr %out, align 8, !dbg !249, !tbaa !6
  %out91 = load i64, ptr %out, align 8, !dbg !250, !tbaa !6
  %call92 = call i64 @cic_quote(i64 %tget79), !dbg !250
  %call93 = call i64 @cic_concat4(i64 %out91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %call92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !250
  store i64 %call93, ptr %out, align 8, !dbg !250, !tbaa !6
  %out94 = load i64, ptr %out, align 8, !dbg !251, !tbaa !6
  %call95 = call i64 @cic_quote(i64 %tget80), !dbg !251
  %call96 = call i64 @cic_concat4(i64 %out94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %call95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !251
  store i64 %call96, ptr %out, align 8, !dbg !251, !tbaa !6
  %out97 = load i64, ptr %out, align 8, !dbg !252, !tbaa !6
  %call98 = call i64 @cic_quote(i64 %tget81), !dbg !252
  %call99 = call i64 @cic_concat4(i64 %out97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !252
  store i64 %call99, ptr %out, align 8, !dbg !252, !tbaa !6
  %out100 = load i64, ptr %out, align 8, !dbg !253, !tbaa !6
  %call101 = call i64 @cic_quote(i64 %tget82), !dbg !253
  %call102 = call i64 @cic_concat4(i64 %out100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %call101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !253
  store i64 %call102, ptr %out, align 8, !dbg !253, !tbaa !6
  %out103 = load i64, ptr %out, align 8, !dbg !254, !tbaa !6
  %tget104 = call i64 @__typed_list_get_8(i64 %call67, i64 %idx77), !dbg !254
  %call105 = call i64 @hash_util_i64_to_dec(i64 %tget104), !dbg !254
  %call106 = call i64 @cic_concat4(i64 %out103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %call105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !254
  store i64 %call106, ptr %out, align 8, !dbg !254, !tbaa !6
  %out107 = load i64, ptr %out, align 8, !dbg !255, !tbaa !6
  %tget108 = call i64 @__typed_list_get_8(i64 %call69, i64 %idx77), !dbg !255
  %call109 = call i64 @hash_util_i64_to_dec(i64 %tget108), !dbg !255
  %call110 = call i64 @cic_concat4(i64 %out107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !255
  store i64 %call110, ptr %out, align 8, !dbg !255, !tbaa !6
  %out111 = load i64, ptr %out, align 8, !dbg !256, !tbaa !6
  %tget112 = call i64 @__typed_list_get_8(i64 %call71, i64 %idx77), !dbg !256
  %call113 = call i64 @hash_util_i64_to_dec(i64 %tget112), !dbg !256
  %call114 = call i64 @cic_concat4(i64 %out111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %call113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !256
  store i64 %call114, ptr %out, align 8, !dbg !256, !tbaa !6
  %out115 = load i64, ptr %out, align 8, !dbg !257, !tbaa !6
  %tget116 = call i64 @__typed_list_get_8(i64 %call73, i64 %idx77), !dbg !257
  %call117 = call i64 @hash_util_i64_to_dec(i64 %tget116), !dbg !257
  %call118 = call i64 @cic_concat4(i64 %out115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 %call117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !257
  store i64 %call118, ptr %out, align 8, !dbg !257, !tbaa !6
  %i119 = load i64, ptr %i, align 8, !dbg !258, !tbaa !6
  %add = add i64 %i119, 1, !dbg !258
  store i64 %add, ptr %i, align 8, !dbg !258, !tbaa !6
  br label %while.cond, !dbg !258

while.end:                                        ; preds = %while.cond
  %out120 = load i64, ptr %out, align 8, !dbg !259, !tbaa !6
  ret i64 %out120, !dbg !259
}

declare i64 @hash_util_i64_to_dec(i64)

declare i64 @CacheIndex.__field_get_version(i64)

declare i64 @CacheIndex.__field_get_compiler_version(i64)

declare i64 @CacheIndex.__field_get_target(i64)

declare i64 @CacheIndex.__field_get_created_unix(i64)

declare i64 @CacheIndex.__field_get_stats(i64)

declare i64 @cache_stats_hits(i64)

declare i64 @cache_stats_misses(i64)

declare i64 @cache_stats_evictions(i64)

declare i64 @CacheIndex.__field_get_entry_src_hashes(i64)

declare i64 @CacheIndex.__field_get_entry_flags_hashes(i64)

declare i64 @CacheIndex.__field_get_entry_dep_hashes(i64)

declare i64 @CacheIndex.__field_get_entry_targets(i64)

declare i64 @CacheIndex.__field_get_entry_paths(i64)

declare i64 @CacheIndex.__field_get_entry_sizes(i64)

declare i64 @CacheIndex.__field_get_entry_created(i64)

declare i64 @CacheIndex.__field_get_entry_last_used(i64)

declare i64 @CacheIndex.__field_get_entry_hit_counts(i64)

declare i64 @List.len(i64)

define i64 @cache_index_load_from_doc(i64 %0, i64 %1) !dbg !260 {
entry:
  %idx = alloca i64, align 8, !dbg !259
  store i64 %0, ptr %idx, align 8, !dbg !259
  %doc = alloca i64, align 8, !dbg !259
  store i64 %1, ptr %doc, align 8, !dbg !259
  %doc1 = load i64, ptr %doc, align 8, !dbg !259, !tbaa !6
  %call = call i64 @toml_doc_get_int(i64 %doc1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !259
  %match.res = alloca i64, align 8, !dbg !259
  store i64 0, ptr %match.res, align 8, !dbg !259
  %tag = and i64 %call, 255, !dbg !259
  %tag.val = call i64 @Option.Some(), !dbg !259
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !259
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !259

match.end:                                        ; preds = %match.arm4, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !259
  %doc7 = load i64, ptr %doc, align 8, !dbg !259, !tbaa !6
  %call8 = call i64 @toml_doc_get_string(i64 %doc7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !259
  %match.res9 = alloca i64, align 8, !dbg !259
  store i64 0, ptr %match.res9, align 8, !dbg !259
  %tag10 = and i64 %call8, 255, !dbg !259
  %tag.val13 = call i64 @Option.Some(), !dbg !259
  %match.cmp14 = icmp eq i64 %tag10, %tag.val13, !dbg !259
  br i1 %match.cmp14, label %match.arm12, label %match.next15, !dbg !259

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !259
  %idx2 = load i64, ptr %idx, align 8, !dbg !259, !tbaa !6
  %call3 = call i64 @CacheIndex.__field_set_version(i64 %idx2, i64 %payload), !dbg !259
  store i64 %call3, ptr %match.res, align 8, !dbg !259
  br label %match.end, !dbg !259

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !259
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !259
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !259

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !259

match.end11:                                      ; preds = %match.arm19, %match.next15, %match.arm12
  %match.val22 = load i64, ptr %match.res9, align 8, !dbg !259
  %doc23 = load i64, ptr %doc, align 8, !dbg !259, !tbaa !6
  %call24 = call i64 @toml_doc_get_string(i64 %doc23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !259
  %match.res25 = alloca i64, align 8, !dbg !259
  store i64 0, ptr %match.res25, align 8, !dbg !259
  %tag26 = and i64 %call24, 255, !dbg !259
  %tag.val29 = call i64 @Option.Some(), !dbg !259
  %match.cmp30 = icmp eq i64 %tag26, %tag.val29, !dbg !259
  br i1 %match.cmp30, label %match.arm28, label %match.next31, !dbg !259

match.arm12:                                      ; preds = %match.end
  %payload16 = ashr i64 %call8, 8, !dbg !259
  %idx17 = load i64, ptr %idx, align 8, !dbg !259, !tbaa !6
  %call18 = call i64 @CacheIndex.__field_set_compiler_version(i64 %idx17, i64 %payload16), !dbg !259
  store i64 %call18, ptr %match.res9, align 8, !dbg !259
  br label %match.end11, !dbg !259

match.next15:                                     ; preds = %match.end
  %tag.val20 = call i64 @Option.None(), !dbg !259
  %match.cmp21 = icmp eq i64 %tag10, %tag.val20, !dbg !259
  br i1 %match.cmp21, label %match.arm19, label %match.end11, !dbg !259

match.arm19:                                      ; preds = %match.next15
  br label %match.end11, !dbg !259

match.end27:                                      ; preds = %match.arm35, %match.next31, %match.arm28
  %match.val38 = load i64, ptr %match.res25, align 8, !dbg !259
  %doc39 = load i64, ptr %doc, align 8, !dbg !259, !tbaa !6
  %call40 = call i64 @toml_doc_get_int(i64 %doc39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !259
  %match.res41 = alloca i64, align 8, !dbg !259
  store i64 0, ptr %match.res41, align 8, !dbg !259
  %tag42 = and i64 %call40, 255, !dbg !259
  %tag.val45 = call i64 @Option.Some(), !dbg !259
  %match.cmp46 = icmp eq i64 %tag42, %tag.val45, !dbg !259
  br i1 %match.cmp46, label %match.arm44, label %match.next47, !dbg !259

match.arm28:                                      ; preds = %match.end11
  %payload32 = ashr i64 %call24, 8, !dbg !259
  %idx33 = load i64, ptr %idx, align 8, !dbg !259, !tbaa !6
  %call34 = call i64 @CacheIndex.__field_set_target(i64 %idx33, i64 %payload32), !dbg !259
  store i64 %call34, ptr %match.res25, align 8, !dbg !259
  br label %match.end27, !dbg !259

match.next31:                                     ; preds = %match.end11
  %tag.val36 = call i64 @Option.None(), !dbg !259
  %match.cmp37 = icmp eq i64 %tag26, %tag.val36, !dbg !259
  br i1 %match.cmp37, label %match.arm35, label %match.end27, !dbg !259

match.arm35:                                      ; preds = %match.next31
  br label %match.end27, !dbg !259

match.end43:                                      ; preds = %match.arm51, %match.next47, %match.arm44
  %match.val54 = load i64, ptr %match.res41, align 8, !dbg !259
  %stats = alloca i64, align 8, !dbg !283
  %idx55 = load i64, ptr %idx, align 8, !dbg !283, !tbaa !6
  %call56 = call i64 @CacheIndex.__field_get_stats(i64 %idx55), !dbg !283
  store i64 %call56, ptr %stats, align 8, !dbg !283, !tbaa !6
    #dbg_declare(ptr %stats, !262, !DIExpression(), !284)
  %doc57 = load i64, ptr %doc, align 8, !dbg !283, !tbaa !6
  %call58 = call i64 @toml_doc_get_int(i64 %doc57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !283
  %match.res59 = alloca i64, align 8, !dbg !283
  store i64 0, ptr %match.res59, align 8, !dbg !283
  %tag60 = and i64 %call58, 255, !dbg !283
  %tag.val63 = call i64 @Option.Some(), !dbg !283
  %match.cmp64 = icmp eq i64 %tag60, %tag.val63, !dbg !283
  br i1 %match.cmp64, label %match.arm62, label %match.next65, !dbg !283

match.arm44:                                      ; preds = %match.end27
  %payload48 = ashr i64 %call40, 8, !dbg !259
  %idx49 = load i64, ptr %idx, align 8, !dbg !259, !tbaa !6
  %call50 = call i64 @CacheIndex.__field_set_created_unix(i64 %idx49, i64 %payload48), !dbg !259
  store i64 %call50, ptr %match.res41, align 8, !dbg !259
  br label %match.end43, !dbg !259

match.next47:                                     ; preds = %match.end27
  %tag.val52 = call i64 @Option.None(), !dbg !259
  %match.cmp53 = icmp eq i64 %tag42, %tag.val52, !dbg !259
  br i1 %match.cmp53, label %match.arm51, label %match.end43, !dbg !259

match.arm51:                                      ; preds = %match.next47
  br label %match.end43, !dbg !259

match.end61:                                      ; preds = %match.arm69, %match.next65, %match.arm62
  %match.val72 = load i64, ptr %match.res59, align 8, !dbg !283
  %doc73 = load i64, ptr %doc, align 8, !dbg !283, !tbaa !6
  %call74 = call i64 @toml_doc_get_int(i64 %doc73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !283
  %match.res75 = alloca i64, align 8, !dbg !283
  store i64 0, ptr %match.res75, align 8, !dbg !283
  %tag76 = and i64 %call74, 255, !dbg !283
  %tag.val79 = call i64 @Option.Some(), !dbg !283
  %match.cmp80 = icmp eq i64 %tag76, %tag.val79, !dbg !283
  br i1 %match.cmp80, label %match.arm78, label %match.next81, !dbg !283

match.arm62:                                      ; preds = %match.end43
  %payload66 = ashr i64 %call58, 8, !dbg !283
  %stats67 = load i64, ptr %stats, align 8, !dbg !283, !tbaa !6
  %ref = load ptr, ptr %stats, align 8, !dbg !283, !tbaa !285
  %call68 = call i64 @cache_stats_set_hits(ptr %ref, i64 %payload66), !dbg !283
  store i64 %call68, ptr %match.res59, align 8, !dbg !283
  br label %match.end61, !dbg !283

match.next65:                                     ; preds = %match.end43
  %tag.val70 = call i64 @Option.None(), !dbg !283
  %match.cmp71 = icmp eq i64 %tag60, %tag.val70, !dbg !283
  br i1 %match.cmp71, label %match.arm69, label %match.end61, !dbg !283

match.arm69:                                      ; preds = %match.next65
  br label %match.end61, !dbg !283

match.end77:                                      ; preds = %match.arm86, %match.next81, %match.arm78
  %match.val89 = load i64, ptr %match.res75, align 8, !dbg !283
  %doc90 = load i64, ptr %doc, align 8, !dbg !283, !tbaa !6
  %call91 = call i64 @toml_doc_get_int(i64 %doc90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !283
  %match.res92 = alloca i64, align 8, !dbg !283
  store i64 0, ptr %match.res92, align 8, !dbg !283
  %tag93 = and i64 %call91, 255, !dbg !283
  %tag.val96 = call i64 @Option.Some(), !dbg !283
  %match.cmp97 = icmp eq i64 %tag93, %tag.val96, !dbg !283
  br i1 %match.cmp97, label %match.arm95, label %match.next98, !dbg !283

match.arm78:                                      ; preds = %match.end61
  %payload82 = ashr i64 %call74, 8, !dbg !283
  %stats83 = load i64, ptr %stats, align 8, !dbg !283, !tbaa !6
  %ref84 = load ptr, ptr %stats, align 8, !dbg !283, !tbaa !285
  %call85 = call i64 @cache_stats_set_misses(ptr %ref84, i64 %payload82), !dbg !283
  store i64 %call85, ptr %match.res75, align 8, !dbg !283
  br label %match.end77, !dbg !283

match.next81:                                     ; preds = %match.end61
  %tag.val87 = call i64 @Option.None(), !dbg !283
  %match.cmp88 = icmp eq i64 %tag76, %tag.val87, !dbg !283
  br i1 %match.cmp88, label %match.arm86, label %match.end77, !dbg !283

match.arm86:                                      ; preds = %match.next81
  br label %match.end77, !dbg !283

match.end94:                                      ; preds = %match.arm103, %match.next98, %match.arm95
  %match.val106 = load i64, ptr %match.res92, align 8, !dbg !283
  %idx107 = load i64, ptr %idx, align 8, !dbg !283, !tbaa !6
  %stats108 = load i64, ptr %stats, align 8, !dbg !283, !tbaa !6
  %call109 = call i64 @CacheIndex.__field_set_stats(i64 %idx107, i64 %stats108), !dbg !283
  %idx110 = load i64, ptr %idx, align 8, !dbg !283, !tbaa !6
  %call111 = call i64 @cache_index_clear_entries(i64 %idx110), !dbg !283
  %idx112 = load i64, ptr %idx, align 8, !dbg !283, !tbaa !6
  %call113 = call i64 @cache_index_reset_load_skipped(i64 %idx112), !dbg !283
  %doc114 = load i64, ptr %doc, align 8, !dbg !287, !tbaa !6
  %call115 = call i64 @toml_doc_keys(i64 %doc114), !dbg !287
  %all_keys = alloca i64, align 8, !dbg !287
  store i64 %call115, ptr %all_keys, align 8, !dbg !287
    #dbg_declare(ptr %all_keys, !263, !DIExpression(), !288)
  %digests = alloca i64, align 8, !dbg !289
  %call116 = call i64 @List.new(), !dbg !289
  store i64 %call116, ptr %digests, align 8, !dbg !289, !tbaa !6
    #dbg_declare(ptr %digests, !264, !DIExpression(), !290)
  %i = alloca i64, align 8, !dbg !291
  store i64 0, ptr %i, align 8, !dbg !291, !tbaa !6
    #dbg_declare(ptr %i, !265, !DIExpression(), !292)
  br label %while.cond, !dbg !293

match.arm95:                                      ; preds = %match.end77
  %payload99 = ashr i64 %call91, 8, !dbg !283
  %stats100 = load i64, ptr %stats, align 8, !dbg !283, !tbaa !6
  %ref101 = load ptr, ptr %stats, align 8, !dbg !283, !tbaa !285
  %call102 = call i64 @cache_stats_set_evictions(ptr %ref101, i64 %payload99), !dbg !283
  store i64 %call102, ptr %match.res92, align 8, !dbg !283
  br label %match.end94, !dbg !283

match.next98:                                     ; preds = %match.end77
  %tag.val104 = call i64 @Option.None(), !dbg !283
  %match.cmp105 = icmp eq i64 %tag93, %tag.val104, !dbg !283
  br i1 %match.cmp105, label %match.arm103, label %match.end94, !dbg !283

match.arm103:                                     ; preds = %match.next98
  br label %match.end94, !dbg !283

while.cond:                                       ; preds = %merge, %match.end94
  %i117 = load i64, ptr %i, align 8, !dbg !293, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %call115), !dbg !293
  %lt = icmp slt i64 %i117, %tlen, !dbg !293
  %lt.i64 = zext i1 %lt to i64, !dbg !293
  %cond = trunc i64 %lt.i64 to i1, !dbg !293
  br i1 %cond, label %while.body, label %while.end, !dbg !293

while.body:                                       ; preds = %while.cond
  %i118 = load i64, ptr %i, align 8, !dbg !294, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %call115, i64 %i118), !dbg !294
  %k = alloca i64, align 8, !dbg !294
  store i64 %tget, ptr %k, align 8, !dbg !294
    #dbg_declare(ptr %k, !266, !DIExpression(), !295)
  %call119 = call i64 @cic_starts_with(i64 %tget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !294
  %cond120 = trunc i64 %call119 to i1, !dbg !294
  br i1 %cond120, label %then, label %else, !dbg !294

while.end:                                        ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !296
  store i64 0, ptr %j, align 8, !dbg !296, !tbaa !6
    #dbg_declare(ptr %j, !270, !DIExpression(), !297)
  br label %while.cond141, !dbg !298

then:                                             ; preds = %while.body
  %call121 = call i64 @len(i64 %tget), !dbg !299
  %call122 = call i64 @slice(i64 %tget, i64 8, i64 %call121), !dbg !299
  %rest = alloca i64, align 8, !dbg !299
  store i64 %call122, ptr %rest, align 8, !dbg !299
    #dbg_declare(ptr %rest, !267, !DIExpression(), !300)
  %call123 = call i64 @cic_index_of_byte(i64 %call122, i64 46, i64 0), !dbg !301
  %dot = alloca i64, align 8, !dbg !301
  store i64 %call123, ptr %dot, align 8, !dbg !301
    #dbg_declare(ptr %dot, !268, !DIExpression(), !302)
  %gt = icmp sgt i64 %call123, 0, !dbg !301
  %gt.i64 = zext i1 %gt to i64, !dbg !301
  %cond124 = trunc i64 %gt.i64 to i1, !dbg !301
  br i1 %cond124, label %then125, label %else126, !dbg !301

else:                                             ; preds = %while.body
  br label %merge, !dbg !303

merge:                                            ; preds = %else, %merge127
  %ifval139 = phi i64 [ %ifval138, %merge127 ], [ 0, %else ], !dbg !303
  %i140 = load i64, ptr %i, align 8, !dbg !304, !tbaa !6
  %add = add i64 %i140, 1, !dbg !304
  store i64 %add, ptr %i, align 8, !dbg !304, !tbaa !6
  br label %while.cond, !dbg !304

then125:                                          ; preds = %then
  %call128 = call i64 @slice(i64 %call122, i64 0, i64 %call123), !dbg !303
  %dgst = alloca i64, align 8, !dbg !303
  store i64 %call128, ptr %dgst, align 8, !dbg !303
    #dbg_declare(ptr %dgst, !269, !DIExpression(), !305)
  %digests129 = load i64, ptr %digests, align 8, !dbg !303, !tbaa !6
  %ref130 = load ptr, ptr %digests, align 8, !dbg !303, !tbaa !285
  %call131 = call i64 @cic_digest_seen(ptr %ref130, i64 %call128), !dbg !303
  %not.cmp = icmp eq i64 %call131, 0, !dbg !303
  %not = zext i1 %not.cmp to i64, !dbg !303
  %cond132 = trunc i64 %not to i1, !dbg !303
  br i1 %cond132, label %then133, label %else134, !dbg !303

else126:                                          ; preds = %then
  br label %merge127, !dbg !303

merge127:                                         ; preds = %else126, %merge135
  %ifval138 = phi i64 [ %ifval, %merge135 ], [ 0, %else126 ], !dbg !303
  br label %merge, !dbg !303

then133:                                          ; preds = %then125
  %digests136 = load i64, ptr %digests, align 8, !dbg !303, !tbaa !6
  %call137 = call i64 @List.push(i64 %digests136, i64 %call128), !dbg !303
  br label %merge135, !dbg !303

else134:                                          ; preds = %then125
  br label %merge135, !dbg !303

merge135:                                         ; preds = %else134, %then133
  %ifval = phi i64 [ %call137, %then133 ], [ 0, %else134 ], !dbg !303
  br label %merge127, !dbg !303

while.cond141:                                    ; preds = %merge198, %then196, %then158, %while.end
  %j144 = load i64, ptr %j, align 8, !dbg !298, !tbaa !6
  %digests145 = load i64, ptr %digests, align 8, !dbg !298, !tbaa !6
  %call146 = call i64 @List.len(i64 %digests145), !dbg !298
  %lt147 = icmp slt i64 %j144, %call146, !dbg !298
  %lt.i64148 = zext i1 %lt147 to i64, !dbg !298
  %cond149 = trunc i64 %lt.i64148 to i1, !dbg !298
  br i1 %cond149, label %while.body142, label %while.end143, !dbg !298

while.body142:                                    ; preds = %while.cond141
  %digests150 = load i64, ptr %digests, align 8, !dbg !306, !tbaa !6
  %j151 = load i64, ptr %j, align 8, !dbg !306, !tbaa !6
  %idx152 = call i64 @List.__index(i64 %digests150, i64 %j151), !dbg !306
  %dgst153 = alloca i64, align 8, !dbg !306
  store i64 %idx152, ptr %dgst153, align 8, !dbg !306
    #dbg_declare(ptr %dgst153, !271, !DIExpression(), !307)
  %call154 = call i64 @cic_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %idx152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !308
  %prefix = alloca i64, align 8, !dbg !308
  store i64 %call154, ptr %prefix, align 8, !dbg !308
    #dbg_declare(ptr %prefix, !272, !DIExpression(), !309)
  %doc155 = load i64, ptr %doc, align 8, !dbg !308, !tbaa !6
  %call156 = call i64 @cic_row_missing_required(i64 %doc155, i64 %call154), !dbg !308
  %cond157 = trunc i64 %call156 to i1, !dbg !308
  br i1 %cond157, label %then158, label %else159, !dbg !308

while.end143:                                     ; preds = %while.cond141
  ret i64 0, !dbg !310

then158:                                          ; preds = %while.body142
  %idx161 = load i64, ptr %idx, align 8, !dbg !308, !tbaa !6
  %call162 = call i64 @cache_index_inc_load_skipped(i64 %idx161), !dbg !308
  %j163 = load i64, ptr %j, align 8, !dbg !311, !tbaa !6
  %add164 = add i64 %j163, 1, !dbg !311
  store i64 %add164, ptr %j, align 8, !dbg !311, !tbaa !6
  br label %while.cond141, !dbg !312

else159:                                          ; preds = %while.body142
  br label %merge160, !dbg !312

merge160:                                         ; preds = %else159, %post.cont
  %ifval165 = phi i64 [ 0, %post.cont ], [ 0, %else159 ], !dbg !312
  %doc166 = load i64, ptr %doc, align 8, !dbg !313, !tbaa !6
  %call167 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !313
  %call168 = call i64 @cic_doc_str(i64 %doc166, i64 %call167), !dbg !313
  %src = alloca i64, align 8, !dbg !313
  store i64 %call168, ptr %src, align 8, !dbg !313
    #dbg_declare(ptr %src, !273, !DIExpression(), !314)
  %doc169 = load i64, ptr %doc, align 8, !dbg !315, !tbaa !6
  %call170 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !315
  %call171 = call i64 @cic_doc_str(i64 %doc169, i64 %call170), !dbg !315
  %flags = alloca i64, align 8, !dbg !315
  store i64 %call171, ptr %flags, align 8, !dbg !315
    #dbg_declare(ptr %flags, !274, !DIExpression(), !316)
  %doc172 = load i64, ptr %doc, align 8, !dbg !317, !tbaa !6
  %call173 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !317
  %call174 = call i64 @cic_doc_str(i64 %doc172, i64 %call173), !dbg !317
  %dep = alloca i64, align 8, !dbg !317
  store i64 %call174, ptr %dep, align 8, !dbg !317
    #dbg_declare(ptr %dep, !275, !DIExpression(), !318)
  %doc175 = load i64, ptr %doc, align 8, !dbg !319, !tbaa !6
  %call176 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !319
  %call177 = call i64 @cic_doc_str(i64 %doc175, i64 %call176), !dbg !319
  %tgt = alloca i64, align 8, !dbg !319
  store i64 %call177, ptr %tgt, align 8, !dbg !319
    #dbg_declare(ptr %tgt, !276, !DIExpression(), !320)
  %doc178 = load i64, ptr %doc, align 8, !dbg !321, !tbaa !6
  %call179 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !321
  %call180 = call i64 @cic_doc_str(i64 %doc178, i64 %call179), !dbg !321
  %path = alloca i64, align 8, !dbg !321
  store i64 %call180, ptr %path, align 8, !dbg !321
    #dbg_declare(ptr %path, !277, !DIExpression(), !322)
  %doc181 = load i64, ptr %doc, align 8, !dbg !323, !tbaa !6
  %call182 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !323
  %call183 = call i64 @cic_doc_int(i64 %doc181, i64 %call182), !dbg !323
  %size = alloca i64, align 8, !dbg !323
  store i64 %call183, ptr %size, align 8, !dbg !323
    #dbg_declare(ptr %size, !278, !DIExpression(), !324)
  %doc184 = load i64, ptr %doc, align 8, !dbg !325, !tbaa !6
  %call185 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !325
  %call186 = call i64 @cic_doc_int(i64 %doc184, i64 %call185), !dbg !325
  %cre = alloca i64, align 8, !dbg !325
  store i64 %call186, ptr %cre, align 8, !dbg !325
    #dbg_declare(ptr %cre, !279, !DIExpression(), !326)
  %doc187 = load i64, ptr %doc, align 8, !dbg !327, !tbaa !6
  %call188 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !327
  %call189 = call i64 @cic_doc_int(i64 %doc187, i64 %call188), !dbg !327
  %lst = alloca i64, align 8, !dbg !327
  store i64 %call189, ptr %lst, align 8, !dbg !327
    #dbg_declare(ptr %lst, !280, !DIExpression(), !328)
  %doc190 = load i64, ptr %doc, align 8, !dbg !329, !tbaa !6
  %call191 = call i64 @cic_concat(i64 %call154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !329
  %call192 = call i64 @cic_doc_int(i64 %doc190, i64 %call191), !dbg !329
  %hits = alloca i64, align 8, !dbg !329
  store i64 %call192, ptr %hits, align 8, !dbg !329
    #dbg_declare(ptr %hits, !281, !DIExpression(), !330)
  %call193 = call i64 @cic_compose_key_string(i64 %call168, i64 %call171, i64 %call174, i64 %call177), !dbg !331
  %ks = alloca i64, align 8, !dbg !331
  store i64 %call193, ptr %ks, align 8, !dbg !331
    #dbg_declare(ptr %ks, !282, !DIExpression(), !332)
  %call194 = call i64 @cic_key_digest(i64 %call193), !dbg !331
  %streq = call i64 @str_eq(i64 %call194, i64 %idx152), !dbg !331
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !331
  %strne = zext i1 %strne.cmp to i64, !dbg !331
  %cond195 = trunc i64 %strne to i1, !dbg !331
  br i1 %cond195, label %then196, label %else197, !dbg !331

post.cont:                                        ; No predecessors!
  br label %merge160, !dbg !312

then196:                                          ; preds = %merge160
  %idx199 = load i64, ptr %idx, align 8, !dbg !331, !tbaa !6
  %call200 = call i64 @cache_index_inc_load_skipped(i64 %idx199), !dbg !331
  %j201 = load i64, ptr %j, align 8, !dbg !333, !tbaa !6
  %add202 = add i64 %j201, 1, !dbg !333
  store i64 %add202, ptr %j, align 8, !dbg !333, !tbaa !6
  br label %while.cond141, !dbg !334

else197:                                          ; preds = %merge160
  br label %merge198, !dbg !334

merge198:                                         ; preds = %else197, %post.cont203
  %ifval204 = phi i64 [ 0, %post.cont203 ], [ 0, %else197 ], !dbg !334
  %idx205 = load i64, ptr %idx, align 8, !dbg !334, !tbaa !6
  %call206 = call i64 @cache_index_load_push_row_a(i64 %idx205, i64 %call193, i64 %call168, i64 %call171), !dbg !334
  %idx207 = load i64, ptr %idx, align 8, !dbg !334, !tbaa !6
  %call208 = call i64 @cache_index_load_push_row_b(i64 %idx207, i64 %call174, i64 %call177, i64 %call180), !dbg !334
  %idx209 = load i64, ptr %idx, align 8, !dbg !334, !tbaa !6
  %call210 = call i64 @cache_index_load_push_row_c(i64 %idx209, i64 %call183, i64 %call186, i64 %call189), !dbg !334
  %idx211 = load i64, ptr %idx, align 8, !dbg !334, !tbaa !6
  %call212 = call i64 @cache_index_load_push_row_d(i64 %idx211, i64 %call192), !dbg !334
  %j213 = load i64, ptr %j, align 8, !dbg !310, !tbaa !6
  %add214 = add i64 %j213, 1, !dbg !310
  store i64 %add214, ptr %j, align 8, !dbg !310, !tbaa !6
  br label %while.cond141, !dbg !310

post.cont203:                                     ; No predecessors!
  br label %merge198, !dbg !334
}

declare i64 @CacheIndex.__field_set_version(i64, i64)

declare i64 @CacheIndex.__field_set_compiler_version(i64, i64)

declare i64 @CacheIndex.__field_set_target(i64, i64)

declare i64 @CacheIndex.__field_set_created_unix(i64, i64)

declare i64 @cache_stats_set_hits(i64, i64)

declare i64 @cache_stats_set_misses(i64, i64)

declare i64 @cache_stats_set_evictions(i64, i64)

declare i64 @CacheIndex.__field_set_stats(i64, i64)

declare i64 @cache_index_clear_entries(i64)

declare i64 @cache_index_reset_load_skipped(i64)

define internal i64 @cic_row_missing_required(i64 %0, i64 %1) !dbg !335 {
entry:
  %doc = alloca i64, align 8, !dbg !310
  store i64 %0, ptr %doc, align 8, !dbg !310
  %prefix = alloca i64, align 8, !dbg !310
  store i64 %1, ptr %prefix, align 8, !dbg !310
  %doc1 = load i64, ptr %doc, align 8, !dbg !310, !tbaa !6
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !310, !tbaa !6
  %call = call i64 @cic_concat(i64 %prefix2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !310
  %call3 = call i64 @cic_doc_str_missing(i64 %doc1, i64 %call), !dbg !310
  %cond = trunc i64 %call3 to i1, !dbg !310
  br i1 %cond, label %then, label %else, !dbg !310

then:                                             ; preds = %entry
  ret i64 1, !dbg !336

else:                                             ; preds = %entry
  br label %merge, !dbg !336

merge:                                            ; preds = %else
  %doc4 = load i64, ptr %doc, align 8, !dbg !336, !tbaa !6
  %prefix5 = load i64, ptr %prefix, align 8, !dbg !336, !tbaa !6
  %call6 = call i64 @cic_concat(i64 %prefix5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !336
  %call7 = call i64 @cic_doc_str_missing(i64 %doc4, i64 %call6), !dbg !336
  %cond8 = trunc i64 %call7 to i1, !dbg !336
  br i1 %cond8, label %then9, label %else10, !dbg !336

then9:                                            ; preds = %merge
  ret i64 1, !dbg !337

else10:                                           ; preds = %merge
  br label %merge11, !dbg !337

merge11:                                          ; preds = %else10
  %doc12 = load i64, ptr %doc, align 8, !dbg !337, !tbaa !6
  %prefix13 = load i64, ptr %prefix, align 8, !dbg !337, !tbaa !6
  %call14 = call i64 @cic_concat(i64 %prefix13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !337
  %call15 = call i64 @cic_doc_str_missing(i64 %doc12, i64 %call14), !dbg !337
  %cond16 = trunc i64 %call15 to i1, !dbg !337
  br i1 %cond16, label %then17, label %else18, !dbg !337

then17:                                           ; preds = %merge11
  ret i64 1, !dbg !338

else18:                                           ; preds = %merge11
  br label %merge19, !dbg !338

merge19:                                          ; preds = %else18
  %doc20 = load i64, ptr %doc, align 8, !dbg !338, !tbaa !6
  %prefix21 = load i64, ptr %prefix, align 8, !dbg !338, !tbaa !6
  %call22 = call i64 @cic_concat(i64 %prefix21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !338
  %call23 = call i64 @cic_doc_str_missing(i64 %doc20, i64 %call22), !dbg !338
  %cond24 = trunc i64 %call23 to i1, !dbg !338
  br i1 %cond24, label %then25, label %else26, !dbg !338

then25:                                           ; preds = %merge19
  ret i64 1, !dbg !339

else26:                                           ; preds = %merge19
  br label %merge27, !dbg !339

merge27:                                          ; preds = %else26
  %doc28 = load i64, ptr %doc, align 8, !dbg !339, !tbaa !6
  %prefix29 = load i64, ptr %prefix, align 8, !dbg !339, !tbaa !6
  %call30 = call i64 @cic_concat(i64 %prefix29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !339
  %call31 = call i64 @cic_doc_str_missing(i64 %doc28, i64 %call30), !dbg !339
  %cond32 = trunc i64 %call31 to i1, !dbg !339
  br i1 %cond32, label %then33, label %else34, !dbg !339

then33:                                           ; preds = %merge27
  ret i64 1, !dbg !340

else34:                                           ; preds = %merge27
  br label %merge35, !dbg !340

merge35:                                          ; preds = %else34
  %doc36 = load i64, ptr %doc, align 8, !dbg !340, !tbaa !6
  %prefix37 = load i64, ptr %prefix, align 8, !dbg !340, !tbaa !6
  %call38 = call i64 @cic_concat(i64 %prefix37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !340
  %call39 = call i64 @cic_doc_int_missing(i64 %doc36, i64 %call38), !dbg !340
  %cond40 = trunc i64 %call39 to i1, !dbg !340
  br i1 %cond40, label %then41, label %else42, !dbg !340

then41:                                           ; preds = %merge35
  ret i64 1, !dbg !341

else42:                                           ; preds = %merge35
  br label %merge43, !dbg !341

merge43:                                          ; preds = %else42
  %doc44 = load i64, ptr %doc, align 8, !dbg !341, !tbaa !6
  %prefix45 = load i64, ptr %prefix, align 8, !dbg !341, !tbaa !6
  %call46 = call i64 @cic_concat(i64 %prefix45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !341
  %call47 = call i64 @cic_doc_int_missing(i64 %doc44, i64 %call46), !dbg !341
  %cond48 = trunc i64 %call47 to i1, !dbg !341
  br i1 %cond48, label %then49, label %else50, !dbg !341

then49:                                           ; preds = %merge43
  ret i64 1, !dbg !342

else50:                                           ; preds = %merge43
  br label %merge51, !dbg !342

merge51:                                          ; preds = %else50
  ret i64 0, !dbg !343
}

declare i64 @cache_index_inc_load_skipped(i64)

declare i64 @cache_index_load_push_row_a(i64, i64, i64, i64)

declare i64 @cache_index_load_push_row_b(i64, i64, i64, i64)

declare i64 @cache_index_load_push_row_c(i64, i64, i64, i64)

declare i64 @cache_index_load_push_row_d(i64, i64)

define internal i64 @cic_doc_str_missing(i64 %0, i64 %1) !dbg !344 {
entry:
  %doc = alloca i64, align 8, !dbg !343
  store i64 %0, ptr %doc, align 8, !dbg !343
  %key = alloca i64, align 8, !dbg !343
  store i64 %1, ptr %key, align 8, !dbg !343
  %doc1 = load i64, ptr %doc, align 8, !dbg !343, !tbaa !6
  %key2 = load i64, ptr %key, align 8, !dbg !343, !tbaa !6
  %call = call i64 @toml_doc_get_string(i64 %doc1, i64 %key2), !dbg !343
  %match.res = alloca i64, align 8, !dbg !343
  store i64 0, ptr %match.res, align 8, !dbg !343
  %tag = and i64 %call, 255, !dbg !343
  %tag.val = call i64 @Option.Some(), !dbg !343
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !343
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !343

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !345
  ret i64 %match.val, !dbg !345

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !343
  ret i64 0, !dbg !346

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !346
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !346
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !346

match.arm3:                                       ; preds = %match.next
  ret i64 1, !dbg !345
}

define internal i64 @cic_doc_int_missing(i64 %0, i64 %1) !dbg !347 {
entry:
  %doc = alloca i64, align 8, !dbg !345
  store i64 %0, ptr %doc, align 8, !dbg !345
  %key = alloca i64, align 8, !dbg !345
  store i64 %1, ptr %key, align 8, !dbg !345
  %doc1 = load i64, ptr %doc, align 8, !dbg !345, !tbaa !6
  %key2 = load i64, ptr %key, align 8, !dbg !345, !tbaa !6
  %call = call i64 @toml_doc_get_int(i64 %doc1, i64 %key2), !dbg !345
  %match.res = alloca i64, align 8, !dbg !345
  store i64 0, ptr %match.res, align 8, !dbg !345
  %tag = and i64 %call, 255, !dbg !345
  %tag.val = call i64 @Option.Some(), !dbg !345
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !345
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !345

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !348
  ret i64 %match.val, !dbg !348

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !345
  ret i64 0, !dbg !349

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !349
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !349
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !349

match.arm3:                                       ; preds = %match.next
  ret i64 1, !dbg !348
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/build/cache_io_codec.vl", directory: ".")
!2 = distinct !DISubprogram(name: "cic_concat", linkageName: "cic_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 41, column: 46, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "cic_concat3", linkageName: "cic_concat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 42, column: 58, scope: !10)
!12 = distinct !DISubprogram(name: "cic_concat4", linkageName: "cic_concat4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 46, column: 69, scope: !12)
!14 = distinct !DISubprogram(name: "cic_toml_escape", linkageName: "cic_toml_escape", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16, !18, !19, !20, !21}
!16 = !DILocalVariable(name: "out", scope: !14, file: !1, line: 61, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocalVariable(name: "i", scope: !14, file: !1, line: 62, type: !17)
!19 = !DILocalVariable(name: "b", scope: !14, file: !1, line: 64, type: !17)
!20 = !DILocalVariable(name: "hi", scope: !14, file: !1, line: 77, type: !17)
!21 = !DILocalVariable(name: "lo", scope: !14, file: !1, line: 78, type: !17)
!22 = !DILocation(line: 61, column: 5, scope: !14)
!23 = !DILocation(line: 61, scope: !14)
!24 = !DILocation(line: 62, column: 5, scope: !14)
!25 = !DILocation(line: 62, scope: !14)
!26 = !DILocation(line: 63, column: 5, scope: !14)
!27 = !DILocation(line: 64, column: 9, scope: !14)
!28 = !DILocation(line: 64, scope: !14)
!29 = !DILocation(line: 87, column: 5, scope: !14)
!30 = !DILocation(line: 66, column: 17, scope: !14)
!31 = !DILocation(line: 83, column: 17, scope: !14)
!32 = !DILocation(line: 85, column: 11, scope: !14)
!33 = !DILocation(line: 68, column: 17, scope: !14)
!34 = !DILocation(line: 70, column: 17, scope: !14)
!35 = !DILocation(line: 72, column: 17, scope: !14)
!36 = !DILocation(line: 74, column: 17, scope: !14)
!37 = !DILocation(line: 77, column: 13, scope: !14)
!38 = !DILocation(line: 77, scope: !14)
!39 = !DILocation(line: 78, column: 13, scope: !14)
!40 = !DILocation(line: 78, scope: !14)
!41 = !DILocation(line: 79, column: 17, scope: !14)
!42 = !DILocation(line: 80, column: 17, scope: !14)
!43 = !DILocation(line: 81, column: 17, scope: !14)
!44 = distinct !DISubprogram(name: "cic_quote", linkageName: "cic_quote", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 91, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "cic_compose_key_string", linkageName: "cic_compose_key_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 97, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "cic_key_digest", linkageName: "cic_key_digest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 101, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "cic_str_lt", linkageName: "cic_str_lt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55, !56, !57}
!52 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 107, type: !17)
!53 = !DILocalVariable(name: "an", scope: !50, file: !1, line: 108, type: !17)
!54 = !DILocalVariable(name: "bn", scope: !50, file: !1, line: 109, type: !17)
!55 = !DILocalVariable(name: "n", scope: !50, file: !1, line: 110, type: !17)
!56 = !DILocalVariable(name: "ca", scope: !50, file: !1, line: 113, type: !17)
!57 = !DILocalVariable(name: "cb", scope: !50, file: !1, line: 114, type: !17)
!58 = !DILocation(line: 107, column: 5, scope: !50)
!59 = !DILocation(line: 107, scope: !50)
!60 = !DILocation(line: 108, column: 5, scope: !50)
!61 = !DILocation(line: 108, scope: !50)
!62 = !DILocation(line: 109, column: 5, scope: !50)
!63 = !DILocation(line: 109, scope: !50)
!64 = !DILocation(line: 110, column: 5, scope: !50)
!65 = !DILocation(line: 110, scope: !50)
!66 = !DILocation(line: 111, column: 19, scope: !50)
!67 = !DILocation(line: 112, column: 5, scope: !50)
!68 = !DILocation(line: 113, column: 9, scope: !50)
!69 = !DILocation(line: 113, scope: !50)
!70 = !DILocation(line: 114, column: 9, scope: !50)
!71 = !DILocation(line: 114, scope: !50)
!72 = !DILocation(line: 119, column: 5, scope: !50)
!73 = !DILocation(line: 115, column: 22, scope: !50)
!74 = !DILocation(line: 116, column: 22, scope: !50)
!75 = !DILocation(line: 117, column: 11, scope: !50)
!76 = distinct !DISubprogram(name: "cic_sorted_indices", linkageName: "cic_sorted_indices", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89}
!78 = !DILocalVariable(name: "order", scope: !76, file: !1, line: 123, type: !17)
!79 = !DILocalVariable(name: "keys", scope: !76, file: !1, line: 124, type: !17)
!80 = !DILocalVariable(name: "n", scope: !76, file: !1, line: 125, type: !17)
!81 = !DILocalVariable(name: "i", scope: !76, file: !1, line: 126, type: !17)
!82 = !DILocalVariable(name: "a", scope: !76, file: !1, line: 131, type: !17)
!83 = !DILocalVariable(name: "best", scope: !76, file: !1, line: 133, type: !17)
!84 = !DILocalVariable(name: "b", scope: !76, file: !1, line: 134, type: !17)
!85 = !DILocalVariable(name: "ka", scope: !76, file: !1, line: 136, type: !17)
!86 = !DILocalVariable(name: "kb", scope: !76, file: !1, line: 137, type: !17)
!87 = !DILocalVariable(name: "tmp", scope: !76, file: !1, line: 142, type: !17)
!88 = !DILocalVariable(name: "swapped", scope: !76, file: !1, line: 143, type: !17)
!89 = !DILocalVariable(name: "k", scope: !76, file: !1, line: 144, type: !17)
!90 = !DILocation(line: 123, column: 5, scope: !76)
!91 = !DILocation(line: 123, scope: !76)
!92 = !DILocation(line: 124, column: 5, scope: !76)
!93 = !DILocation(line: 124, scope: !76)
!94 = !DILocation(line: 125, column: 5, scope: !76)
!95 = !DILocation(line: 125, scope: !76)
!96 = !DILocation(line: 126, column: 5, scope: !76)
!97 = !DILocation(line: 126, scope: !76)
!98 = !DILocation(line: 127, column: 5, scope: !76)
!99 = !DILocation(line: 129, column: 11, scope: !76)
!100 = !DILocation(line: 131, column: 5, scope: !76)
!101 = !DILocation(line: 131, scope: !76)
!102 = !DILocation(line: 132, column: 5, scope: !76)
!103 = !DILocation(line: 133, column: 9, scope: !76)
!104 = !DILocation(line: 133, scope: !76)
!105 = !DILocation(line: 134, column: 9, scope: !76)
!106 = !DILocation(line: 134, scope: !76)
!107 = !DILocation(line: 135, column: 9, scope: !76)
!108 = !DILocation(line: 159, column: 5, scope: !76)
!109 = !DILocation(line: 136, column: 13, scope: !76)
!110 = !DILocation(line: 136, scope: !76)
!111 = !DILocation(line: 137, column: 13, scope: !76)
!112 = !DILocation(line: 137, scope: !76)
!113 = !DILocation(line: 139, column: 15, scope: !76)
!114 = !DILocation(line: 138, column: 74, scope: !76)
!115 = !DILocation(line: 142, column: 13, scope: !76)
!116 = !DILocation(line: 142, scope: !76)
!117 = !DILocation(line: 143, column: 13, scope: !76)
!118 = !DILocation(line: 143, scope: !76)
!119 = !DILocation(line: 144, column: 13, scope: !76)
!120 = !DILocation(line: 144, scope: !76)
!121 = !DILocation(line: 145, column: 13, scope: !76)
!122 = !DILocation(line: 155, column: 19, scope: !76)
!123 = !DILocation(line: 157, column: 11, scope: !76)
!124 = !DILocation(line: 153, column: 19, scope: !76)
!125 = distinct !DISubprogram(name: "cic_digest_seen", linkageName: "cic_digest_seen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127}
!127 = !DILocalVariable(name: "i", scope: !125, file: !1, line: 165, type: !17)
!128 = !DILocation(line: 165, column: 5, scope: !125)
!129 = !DILocation(line: 165, scope: !125)
!130 = !DILocation(line: 166, column: 5, scope: !125)
!131 = !DILocation(line: 170, column: 5, scope: !125)
!132 = !DILocation(line: 167, column: 28, scope: !125)
!133 = !DILocation(line: 168, column: 11, scope: !125)
!134 = distinct !DISubprogram(name: "cic_doc_str", linkageName: "cic_doc_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 176, column: 26, scope: !134)
!136 = !DILocation(line: 175, column: 29, scope: !134)
!137 = distinct !DISubprogram(name: "cic_doc_int", linkageName: "cic_doc_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 183, column: 26, scope: !137)
!139 = !DILocation(line: 182, column: 29, scope: !137)
!140 = distinct !DISubprogram(name: "cic_starts_with", linkageName: "cic_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143}
!142 = !DILocalVariable(name: "pl", scope: !140, file: !1, line: 188, type: !17)
!143 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 190, type: !17)
!144 = !DILocation(line: 188, column: 5, scope: !140)
!145 = !DILocation(line: 188, scope: !140)
!146 = !DILocation(line: 189, column: 23, scope: !140)
!147 = !DILocation(line: 190, column: 5, scope: !140)
!148 = !DILocation(line: 190, scope: !140)
!149 = !DILocation(line: 191, column: 5, scope: !140)
!150 = !DILocation(line: 195, column: 5, scope: !140)
!151 = !DILocation(line: 192, column: 32, scope: !140)
!152 = !DILocation(line: 193, column: 11, scope: !140)
!153 = distinct !DISubprogram(name: "cic_index_of_byte", linkageName: "cic_index_of_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155}
!155 = !DILocalVariable(name: "i", scope: !153, file: !1, line: 199, type: !17)
!156 = !DILocation(line: 199, column: 5, scope: !153)
!157 = !DILocation(line: 199, scope: !153)
!158 = !DILocation(line: 200, column: 5, scope: !153)
!159 = !DILocation(line: 204, column: 5, scope: !153)
!160 = !DILocation(line: 201, column: 24, scope: !153)
!161 = !DILocation(line: 202, column: 11, scope: !153)
!162 = distinct !DISubprogram(name: "cache_index_serialise", linkageName: "cache_index_serialise", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185}
!164 = !DILocalVariable(name: "out", scope: !162, file: !1, line: 212, type: !17)
!165 = !DILocalVariable(name: "stats", scope: !162, file: !1, line: 224, type: !17)
!166 = !DILocalVariable(name: "order", scope: !162, file: !1, line: 232, type: !17)
!167 = !DILocalVariable(name: "keys", scope: !162, file: !1, line: 233, type: !17)
!168 = !DILocalVariable(name: "srcs", scope: !162, file: !1, line: 234, type: !17)
!169 = !DILocalVariable(name: "flags", scope: !162, file: !1, line: 235, type: !17)
!170 = !DILocalVariable(name: "deps", scope: !162, file: !1, line: 236, type: !17)
!171 = !DILocalVariable(name: "tgts", scope: !162, file: !1, line: 237, type: !17)
!172 = !DILocalVariable(name: "paths", scope: !162, file: !1, line: 238, type: !17)
!173 = !DILocalVariable(name: "sizes", scope: !162, file: !1, line: 239, type: !17)
!174 = !DILocalVariable(name: "cres", scope: !162, file: !1, line: 240, type: !17)
!175 = !DILocalVariable(name: "lasts", scope: !162, file: !1, line: 241, type: !17)
!176 = !DILocalVariable(name: "hits", scope: !162, file: !1, line: 242, type: !17)
!177 = !DILocalVariable(name: "i", scope: !162, file: !1, line: 243, type: !17)
!178 = !DILocalVariable(name: "slot", scope: !162, file: !1, line: 245, type: !17)
!179 = !DILocalVariable(name: "ks", scope: !162, file: !1, line: 246, type: !17)
!180 = !DILocalVariable(name: "src", scope: !162, file: !1, line: 247, type: !17)
!181 = !DILocalVariable(name: "flg", scope: !162, file: !1, line: 248, type: !17)
!182 = !DILocalVariable(name: "dep", scope: !162, file: !1, line: 249, type: !17)
!183 = !DILocalVariable(name: "tgt", scope: !162, file: !1, line: 250, type: !17)
!184 = !DILocalVariable(name: "pth", scope: !162, file: !1, line: 251, type: !17)
!185 = !DILocalVariable(name: "dgst", scope: !162, file: !1, line: 252, type: !17)
!186 = !DILocation(line: 212, column: 5, scope: !162)
!187 = !DILocation(line: 212, scope: !162)
!188 = !DILocation(line: 213, column: 9, scope: !162)
!189 = !DILocation(line: 214, column: 9, scope: !162)
!190 = !DILocation(line: 215, column: 9, scope: !162)
!191 = !DILocation(line: 216, column: 9, scope: !162)
!192 = !DILocation(line: 217, column: 9, scope: !162)
!193 = !DILocation(line: 218, column: 9, scope: !162)
!194 = !DILocation(line: 219, column: 9, scope: !162)
!195 = !DILocation(line: 220, column: 9, scope: !162)
!196 = !DILocation(line: 221, column: 9, scope: !162)
!197 = !DILocation(line: 223, column: 9, scope: !162)
!198 = !DILocation(line: 224, column: 5, scope: !162)
!199 = !DILocation(line: 224, scope: !162)
!200 = !DILocation(line: 225, column: 9, scope: !162)
!201 = !DILocation(line: 226, column: 9, scope: !162)
!202 = !DILocation(line: 227, column: 9, scope: !162)
!203 = !DILocation(line: 228, column: 9, scope: !162)
!204 = !DILocation(line: 229, column: 9, scope: !162)
!205 = !DILocation(line: 230, column: 9, scope: !162)
!206 = !DILocation(line: 232, column: 5, scope: !162)
!207 = !DILocation(line: 232, scope: !162)
!208 = !DILocation(line: 233, column: 5, scope: !162)
!209 = !DILocation(line: 233, scope: !162)
!210 = !DILocation(line: 234, column: 5, scope: !162)
!211 = !DILocation(line: 234, scope: !162)
!212 = !DILocation(line: 235, column: 5, scope: !162)
!213 = !DILocation(line: 235, scope: !162)
!214 = !DILocation(line: 236, column: 5, scope: !162)
!215 = !DILocation(line: 236, scope: !162)
!216 = !DILocation(line: 237, column: 5, scope: !162)
!217 = !DILocation(line: 237, scope: !162)
!218 = !DILocation(line: 238, column: 5, scope: !162)
!219 = !DILocation(line: 238, scope: !162)
!220 = !DILocation(line: 239, column: 5, scope: !162)
!221 = !DILocation(line: 239, scope: !162)
!222 = !DILocation(line: 240, column: 5, scope: !162)
!223 = !DILocation(line: 240, scope: !162)
!224 = !DILocation(line: 241, column: 5, scope: !162)
!225 = !DILocation(line: 241, scope: !162)
!226 = !DILocation(line: 242, column: 5, scope: !162)
!227 = !DILocation(line: 242, scope: !162)
!228 = !DILocation(line: 243, column: 5, scope: !162)
!229 = !DILocation(line: 243, scope: !162)
!230 = !DILocation(line: 244, column: 5, scope: !162)
!231 = !DILocation(line: 245, column: 9, scope: !162)
!232 = !DILocation(line: 245, scope: !162)
!233 = !DILocation(line: 246, column: 9, scope: !162)
!234 = !DILocation(line: 246, scope: !162)
!235 = !DILocation(line: 247, column: 9, scope: !162)
!236 = !DILocation(line: 247, scope: !162)
!237 = !DILocation(line: 248, column: 9, scope: !162)
!238 = !DILocation(line: 248, scope: !162)
!239 = !DILocation(line: 249, column: 9, scope: !162)
!240 = !DILocation(line: 249, scope: !162)
!241 = !DILocation(line: 250, column: 9, scope: !162)
!242 = !DILocation(line: 250, scope: !162)
!243 = !DILocation(line: 251, column: 9, scope: !162)
!244 = !DILocation(line: 251, scope: !162)
!245 = !DILocation(line: 252, column: 9, scope: !162)
!246 = !DILocation(line: 252, scope: !162)
!247 = !DILocation(line: 253, column: 13, scope: !162)
!248 = !DILocation(line: 254, column: 13, scope: !162)
!249 = !DILocation(line: 255, column: 13, scope: !162)
!250 = !DILocation(line: 256, column: 13, scope: !162)
!251 = !DILocation(line: 257, column: 13, scope: !162)
!252 = !DILocation(line: 258, column: 13, scope: !162)
!253 = !DILocation(line: 259, column: 13, scope: !162)
!254 = !DILocation(line: 260, column: 13, scope: !162)
!255 = !DILocation(line: 261, column: 13, scope: !162)
!256 = !DILocation(line: 262, column: 13, scope: !162)
!257 = !DILocation(line: 263, column: 13, scope: !162)
!258 = !DILocation(line: 264, column: 11, scope: !162)
!259 = !DILocation(line: 266, column: 5, scope: !162)
!260 = distinct !DISubprogram(name: "cache_index_load_from_doc", linkageName: "cache_index_load_from_doc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !261)
!261 = !{!262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282}
!262 = !DILocalVariable(name: "stats", scope: !260, file: !1, line: 289, type: !17)
!263 = !DILocalVariable(name: "all_keys", scope: !260, file: !1, line: 309, type: !17)
!264 = !DILocalVariable(name: "digests", scope: !260, file: !1, line: 310, type: !17)
!265 = !DILocalVariable(name: "i", scope: !260, file: !1, line: 311, type: !17)
!266 = !DILocalVariable(name: "k", scope: !260, file: !1, line: 313, type: !17)
!267 = !DILocalVariable(name: "rest", scope: !260, file: !1, line: 315, type: !17)
!268 = !DILocalVariable(name: "dot", scope: !260, file: !1, line: 316, type: !17)
!269 = !DILocalVariable(name: "dgst", scope: !260, file: !1, line: 318, type: !17)
!270 = !DILocalVariable(name: "j", scope: !260, file: !1, line: 326, type: !17)
!271 = !DILocalVariable(name: "dgst", scope: !260, file: !1, line: 328, type: !17)
!272 = !DILocalVariable(name: "prefix", scope: !260, file: !1, line: 329, type: !17)
!273 = !DILocalVariable(name: "src", scope: !260, file: !1, line: 337, type: !17)
!274 = !DILocalVariable(name: "flags", scope: !260, file: !1, line: 338, type: !17)
!275 = !DILocalVariable(name: "dep", scope: !260, file: !1, line: 339, type: !17)
!276 = !DILocalVariable(name: "tgt", scope: !260, file: !1, line: 340, type: !17)
!277 = !DILocalVariable(name: "path", scope: !260, file: !1, line: 341, type: !17)
!278 = !DILocalVariable(name: "size", scope: !260, file: !1, line: 342, type: !17)
!279 = !DILocalVariable(name: "cre", scope: !260, file: !1, line: 343, type: !17)
!280 = !DILocalVariable(name: "lst", scope: !260, file: !1, line: 344, type: !17)
!281 = !DILocalVariable(name: "hits", scope: !260, file: !1, line: 345, type: !17)
!282 = !DILocalVariable(name: "ks", scope: !260, file: !1, line: 346, type: !17)
!283 = !DILocation(line: 289, column: 5, scope: !260)
!284 = !DILocation(line: 289, scope: !260)
!285 = !{!286, !286, i64 0}
!286 = !{!"vela_ptr", !8, i64 0}
!287 = !DILocation(line: 309, column: 5, scope: !260)
!288 = !DILocation(line: 309, scope: !260)
!289 = !DILocation(line: 310, column: 5, scope: !260)
!290 = !DILocation(line: 310, scope: !260)
!291 = !DILocation(line: 311, column: 5, scope: !260)
!292 = !DILocation(line: 311, scope: !260)
!293 = !DILocation(line: 312, column: 5, scope: !260)
!294 = !DILocation(line: 313, column: 9, scope: !260)
!295 = !DILocation(line: 313, scope: !260)
!296 = !DILocation(line: 326, column: 5, scope: !260)
!297 = !DILocation(line: 326, scope: !260)
!298 = !DILocation(line: 327, column: 5, scope: !260)
!299 = !DILocation(line: 315, column: 13, scope: !260)
!300 = !DILocation(line: 315, scope: !260)
!301 = !DILocation(line: 316, column: 13, scope: !260)
!302 = !DILocation(line: 316, scope: !260)
!303 = !DILocation(line: 318, column: 17, scope: !260)
!304 = !DILocation(line: 324, column: 11, scope: !260)
!305 = !DILocation(line: 318, scope: !260)
!306 = !DILocation(line: 328, column: 9, scope: !260)
!307 = !DILocation(line: 328, scope: !260)
!308 = !DILocation(line: 329, column: 9, scope: !260)
!309 = !DILocation(line: 329, scope: !260)
!310 = !DILocation(line: 363, column: 11, scope: !260)
!311 = !DILocation(line: 334, column: 15, scope: !260)
!312 = !DILocation(line: 335, column: 13, scope: !260)
!313 = !DILocation(line: 337, column: 9, scope: !260)
!314 = !DILocation(line: 337, scope: !260)
!315 = !DILocation(line: 338, column: 9, scope: !260)
!316 = !DILocation(line: 338, scope: !260)
!317 = !DILocation(line: 339, column: 9, scope: !260)
!318 = !DILocation(line: 339, scope: !260)
!319 = !DILocation(line: 340, column: 9, scope: !260)
!320 = !DILocation(line: 340, scope: !260)
!321 = !DILocation(line: 341, column: 9, scope: !260)
!322 = !DILocation(line: 341, scope: !260)
!323 = !DILocation(line: 342, column: 9, scope: !260)
!324 = !DILocation(line: 342, scope: !260)
!325 = !DILocation(line: 343, column: 9, scope: !260)
!326 = !DILocation(line: 343, scope: !260)
!327 = !DILocation(line: 344, column: 9, scope: !260)
!328 = !DILocation(line: 344, scope: !260)
!329 = !DILocation(line: 345, column: 9, scope: !260)
!330 = !DILocation(line: 345, scope: !260)
!331 = !DILocation(line: 346, column: 9, scope: !260)
!332 = !DILocation(line: 346, scope: !260)
!333 = !DILocation(line: 352, column: 15, scope: !260)
!334 = !DILocation(line: 353, column: 13, scope: !260)
!335 = distinct !DISubprogram(name: "cic_row_missing_required", linkageName: "cic_row_missing_required", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!336 = !DILocation(line: 374, column: 71, scope: !335)
!337 = !DILocation(line: 375, column: 71, scope: !335)
!338 = !DILocation(line: 376, column: 71, scope: !335)
!339 = !DILocation(line: 377, column: 71, scope: !335)
!340 = !DILocation(line: 378, column: 71, scope: !335)
!341 = !DILocation(line: 379, column: 71, scope: !335)
!342 = !DILocation(line: 380, column: 71, scope: !335)
!343 = !DILocation(line: 381, column: 5, scope: !335)
!344 = distinct !DISubprogram(name: "cic_doc_str_missing", linkageName: "cic_doc_str_missing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!345 = !DILocation(line: 387, column: 26, scope: !344)
!346 = !DILocation(line: 386, column: 29, scope: !344)
!347 = distinct !DISubprogram(name: "cic_doc_int_missing", linkageName: "cic_doc_int_missing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!348 = !DILocation(line: 394, column: 26, scope: !347)
!349 = !DILocation(line: 393, column: 29, scope: !347)
