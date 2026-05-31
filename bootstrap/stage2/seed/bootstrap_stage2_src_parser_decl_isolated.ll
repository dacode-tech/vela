; ModuleID = 'bootstrap/stage2/src/parser/decl_isolated.vl'
source_filename = "bootstrap/stage2/src/parser/decl_isolated.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ISO_DEFAULT_POOL = constant i64 1
@ISO_DEFAULT_TIMEOUT_MS = constant i64 30000
@ISO_DEFAULT_MAX_MEM = constant i64 268435456
@ISO_MAX_KWARGS = constant i64 32
@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.14 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected '(' after @isolated\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"shmem\00" }>
@.vstr.17 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"@isolated argument list too long\00" }>
@.vstr.18 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"expected ',' between @isolated arguments\00" }>
@.vstr.19 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected @isolated argument name\00" }>
@.vstr.20 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"expected ':' or '=' after @isolated argument name\00" }>
@.vstr.21 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"transport\00" }>
@.vstr.22 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"duplicate @isolated argument: transport\00" }>
@.vstr.23 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"@isolated transport must be a string literal\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"shmem\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"pipe\00" }>
@.vstr.26 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"@isolated transport 'pipe' not yet supported (TODO pf-4c+)\00" }>
@.vstr.27 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"@isolated transport must be 'shmem'\00" }>
@.vstr.28 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"worker_pool\00" }>
@.vstr.29 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"duplicate @isolated argument: worker_pool\00" }>
@.vstr.30 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"@isolated worker_pool must be a positive integer literal\00" }>
@.vstr.31 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"@isolated worker_pool integer literal overflow or malformed\00" }>
@.vstr.32 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"@isolated worker_pool must be > 0\00" }>
@.vstr.33 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"restart_on_crash\00" }>
@.vstr.34 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"duplicate @isolated argument: restart_on_crash\00" }>
@.vstr.35 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"@isolated restart_on_crash must be true or false\00" }>
@.vstr.36 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"timeout_ms\00" }>
@.vstr.37 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"duplicate @isolated argument: timeout_ms\00" }>
@.vstr.38 = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c"@isolated timeout_ms must be a positive integer literal\00" }>
@.vstr.39 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"@isolated timeout_ms integer literal overflow or malformed\00" }>
@.vstr.40 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"@isolated timeout_ms must be > 0\00" }>
@.vstr.41 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"max_memory_bytes\00" }>
@.vstr.42 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"duplicate @isolated argument: max_memory_bytes\00" }>
@.vstr.43 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"@isolated max_memory_bytes must be a positive integer literal\00" }>
@.vstr.44 = internal constant <{ i64, [65 x i8] }> <{ i64 64, [65 x i8] c"@isolated max_memory_bytes integer literal overflow or malformed\00" }>
@.vstr.45 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"@isolated max_memory_bytes must be > 0\00" }>
@.vstr.46 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"unknown @isolated argument: \00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"expected ')' to close @isolated arguments\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"isolated:transport=\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c";pool=\00" }>
@.vstr.52 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c";restart=\00" }>
@.vstr.53 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c";timeout_ms=\00" }>
@.vstr.54 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c";max_mem=\00" }>

declare i64 @str_eq(i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @IsoParsedU64.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @IsoParsedU64.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsoParsedU64.__field_get_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %val = load i64, ptr %f.ptr, align 8
  ret i64 %val
}

define i64 @IsoParsedU64.__field_set_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @__iso_bool_to_str(i64 %0) !dbg !2 {
entry:
  %b = alloca i64, align 8
  store i64 %0, ptr %b, align 8
  %b1 = load i64, ptr %b, align 8, !tbaa !5
  %cond = trunc i64 %b1 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !10
}

define internal i64 @__iso_int_to_str(i64 %0) !dbg !11 {
entry:
  %n = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %n, align 8, !dbg !10
  %n1 = load i64, ptr %n, align 8, !dbg !10, !tbaa !5
  %eq = icmp eq i64 %n1, 0, !dbg !10
  %eq.i64 = zext i1 %eq to i64, !dbg !10
  %cond = trunc i64 %eq.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %out = alloca i64, align 8, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !19, !tbaa !5
    #dbg_declare(ptr %out, !13, !DIExpression(), !20)
  %rem = alloca i64, align 8, !dbg !21
  %n2 = load i64, ptr %n, align 8, !dbg !21, !tbaa !5
  store i64 %n2, ptr %rem, align 8, !dbg !21, !tbaa !5
    #dbg_declare(ptr %rem, !15, !DIExpression(), !22)
  br label %while.cond, !dbg !23

while.cond:                                       ; preds = %while.body, %merge
  %rem3 = load i64, ptr %rem, align 8, !dbg !23, !tbaa !5
  %gt = icmp sgt i64 %rem3, 0, !dbg !23
  %gt.i64 = zext i1 %gt to i64, !dbg !23
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !23
  br i1 %cond4, label %while.body, label %while.end, !dbg !23

while.body:                                       ; preds = %while.cond
  %rem5 = load i64, ptr %rem, align 8, !dbg !24, !tbaa !5
  %rem6 = srem i64 %rem5, 10, !dbg !24
  %d = alloca i64, align 8, !dbg !24
  store i64 %rem6, ptr %d, align 8, !dbg !24
    #dbg_declare(ptr %d, !16, !DIExpression(), !25)
  %call = call i64 @digit_char(i64 %rem6), !dbg !26
  %ch = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %ch, align 8, !dbg !26
    #dbg_declare(ptr %ch, !17, !DIExpression(), !27)
  %out7 = load i64, ptr %out, align 8, !dbg !28, !tbaa !5
  %call8 = call i64 @__vela_string_concat(i64 %call, i64 %out7), !dbg !28
  store i64 %call8, ptr %out, align 8, !dbg !28, !tbaa !5
  %rem9 = load i64, ptr %rem, align 8, !dbg !29, !tbaa !5
  %div = sdiv i64 %rem9, 10, !dbg !29
  store i64 %div, ptr %rem, align 8, !dbg !29, !tbaa !5
  br label %while.cond, !dbg !29

while.end:                                        ; preds = %while.cond
  %out10 = load i64, ptr %out, align 8, !dbg !30, !tbaa !5
  ret i64 %out10, !dbg !30
}

define internal i64 @digit_char(i64 %0) !dbg !31 {
entry:
  %d = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %d, align 8, !dbg !30
  %d1 = load i64, ptr %d, align 8, !dbg !30, !tbaa !5
  %eq = icmp eq i64 %d1, 0, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %d2 = load i64, ptr %d, align 8, !dbg !32, !tbaa !5
  %eq3 = icmp eq i64 %d2, 1, !dbg !32
  %eq.i644 = zext i1 %eq3 to i64, !dbg !32
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !32
  br i1 %cond5, label %then6, label %else7, !dbg !32

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !33

else7:                                            ; preds = %merge
  br label %merge8, !dbg !33

merge8:                                           ; preds = %else7
  %d9 = load i64, ptr %d, align 8, !dbg !33, !tbaa !5
  %eq10 = icmp eq i64 %d9, 2, !dbg !33
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !33
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !33
  br i1 %cond12, label %then13, label %else14, !dbg !33

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !34

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !34

merge15:                                          ; preds = %else14
  %d16 = load i64, ptr %d, align 8, !dbg !34, !tbaa !5
  %eq17 = icmp eq i64 %d16, 3, !dbg !34
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !34
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !34
  br i1 %cond19, label %then20, label %else21, !dbg !34

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !35

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !35

merge22:                                          ; preds = %else21
  %d23 = load i64, ptr %d, align 8, !dbg !35, !tbaa !5
  %eq24 = icmp eq i64 %d23, 4, !dbg !35
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !35
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !35
  br i1 %cond26, label %then27, label %else28, !dbg !35

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !36

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !36

merge29:                                          ; preds = %else28
  %d30 = load i64, ptr %d, align 8, !dbg !36, !tbaa !5
  %eq31 = icmp eq i64 %d30, 5, !dbg !36
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !36
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !36
  br i1 %cond33, label %then34, label %else35, !dbg !36

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !37

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !37

merge36:                                          ; preds = %else35
  %d37 = load i64, ptr %d, align 8, !dbg !37, !tbaa !5
  %eq38 = icmp eq i64 %d37, 6, !dbg !37
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !37
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !37
  br i1 %cond40, label %then41, label %else42, !dbg !37

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !38

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !38

merge43:                                          ; preds = %else42
  %d44 = load i64, ptr %d, align 8, !dbg !38, !tbaa !5
  %eq45 = icmp eq i64 %d44, 7, !dbg !38
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !38
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !38
  br i1 %cond47, label %then48, label %else49, !dbg !38

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !39

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !39

merge50:                                          ; preds = %else49
  %d51 = load i64, ptr %d, align 8, !dbg !39, !tbaa !5
  %eq52 = icmp eq i64 %d51, 8, !dbg !39
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !39
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !39
  br i1 %cond54, label %then55, label %else56, !dbg !39

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !40

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !40

merge57:                                          ; preds = %else56
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !41
}

define internal i64 @__iso_parse_u64(i64 %0) !dbg !42 {
entry:
  %lit = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %lit, align 8, !dbg !41
  %val = alloca i64, align 8, !dbg !56
  store i64 0, ptr %val, align 8, !dbg !56, !tbaa !5
    #dbg_declare(ptr %val, !44, !DIExpression(), !57)
  %idx = alloca i64, align 8, !dbg !58
  store i64 0, ptr %idx, align 8, !dbg !58, !tbaa !5
    #dbg_declare(ptr %idx, !45, !DIExpression(), !59)
  %ok = alloca i64, align 8, !dbg !60
  store i64 1, ptr %ok, align 8, !dbg !60, !tbaa !5
    #dbg_declare(ptr %ok, !46, !DIExpression(), !61)
  %digits_seen = alloca i64, align 8, !dbg !62
  store i64 0, ptr %digits_seen, align 8, !dbg !62, !tbaa !5
    #dbg_declare(ptr %digits_seen, !47, !DIExpression(), !63)
  %lit1 = load i64, ptr %lit, align 8, !dbg !64, !tbaa !5
  %call = call i64 @strlen(i64 %lit1), !dbg !64
  %n = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %n, align 8, !dbg !64
    #dbg_declare(ptr %n, !48, !DIExpression(), !65)
  %base = alloca i64, align 8, !dbg !66
  store i64 10, ptr %base, align 8, !dbg !66, !tbaa !5
    #dbg_declare(ptr %base, !49, !DIExpression(), !67)
  %ge = icmp sge i64 %call, 2, !dbg !66
  %ge.i64 = zext i1 %ge to i64, !dbg !66
  %and.l = trunc i64 %ge.i64 to i1, !dbg !66
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !66

and.rhs:                                          ; preds = %entry
  %lit2 = load i64, ptr %lit, align 8, !dbg !66, !tbaa !5
  %call3 = call i64 @byte_at(i64 %lit2, i64 0), !dbg !66
  %eq = icmp eq i64 %call3, 48, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %and.r = trunc i64 %eq.i64 to i1, !dbg !66
  br label %and.merge, !dbg !66

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !66
  %cond = trunc i64 %and to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %and.merge
  %lit4 = load i64, ptr %lit, align 8, !dbg !68, !tbaa !5
  %call5 = call i64 @byte_at(i64 %lit4, i64 1), !dbg !68
  %p = alloca i64, align 8, !dbg !68
  store i64 %call5, ptr %p, align 8, !dbg !68
    #dbg_declare(ptr %p, !50, !DIExpression(), !69)
  %eq6 = icmp eq i64 %call5, 120, !dbg !68
  %eq.i647 = zext i1 %eq6 to i64, !dbg !68
  %or.l = trunc i64 %eq.i647 to i1, !dbg !68
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !68

else:                                             ; preds = %and.merge
  br label %merge, !dbg !70

merge:                                            ; preds = %else, %merge13
  %ifval27 = phi i64 [ %ifval26, %merge13 ], [ 0, %else ], !dbg !70
  br label %while.cond, !dbg !71

or.rhs:                                           ; preds = %then
  %eq8 = icmp eq i64 %call5, 88, !dbg !68
  %eq.i649 = zext i1 %eq8 to i64, !dbg !68
  br label %or.merge, !dbg !68

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %eq.i649, %or.rhs ], !dbg !68
  %cond10 = trunc i64 %or to i1, !dbg !68
  br i1 %cond10, label %then11, label %else12, !dbg !68

then11:                                           ; preds = %or.merge
  store i64 16, ptr %base, align 8, !dbg !72, !tbaa !5
  store i64 2, ptr %idx, align 8, !dbg !73, !tbaa !5
  br label %merge13, !dbg !73

else12:                                           ; preds = %or.merge
  %eq14 = icmp eq i64 %call5, 98, !dbg !73
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !73
  %or.l16 = trunc i64 %eq.i6415 to i1, !dbg !73
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !73

merge13:                                          ; preds = %merge25, %then11
  %ifval26 = phi i64 [ 2, %then11 ], [ %ifval, %merge25 ], !dbg !70
  br label %merge, !dbg !70

or.rhs17:                                         ; preds = %else12
  %eq19 = icmp eq i64 %call5, 66, !dbg !73
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !73
  br label %or.merge18, !dbg !73

or.merge18:                                       ; preds = %or.rhs17, %else12
  %or21 = phi i64 [ 1, %else12 ], [ %eq.i6420, %or.rhs17 ], !dbg !73
  %cond22 = trunc i64 %or21 to i1, !dbg !73
  br i1 %cond22, label %then23, label %else24, !dbg !73

then23:                                           ; preds = %or.merge18
  store i64 2, ptr %base, align 8, !dbg !74, !tbaa !5
  store i64 2, ptr %idx, align 8, !dbg !70, !tbaa !5
  br label %merge25, !dbg !70

else24:                                           ; preds = %or.merge18
  br label %merge25, !dbg !70

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ 2, %then23 ], [ 0, %else24 ], !dbg !70
  br label %merge13, !dbg !70

while.cond:                                       ; preds = %merge38, %merge
  %idx28 = load i64, ptr %idx, align 8, !dbg !71, !tbaa !5
  %lt = icmp slt i64 %idx28, %call, !dbg !71
  %lt.i64 = zext i1 %lt to i64, !dbg !71
  %cond29 = trunc i64 %lt.i64 to i1, !dbg !71
  br i1 %cond29, label %while.body, label %while.end, !dbg !71

while.body:                                       ; preds = %while.cond
  %lit30 = load i64, ptr %lit, align 8, !dbg !75, !tbaa !5
  %idx31 = load i64, ptr %idx, align 8, !dbg !75, !tbaa !5
  %call32 = call i64 @byte_at(i64 %lit30, i64 %idx31), !dbg !75
  %c = alloca i64, align 8, !dbg !75
  store i64 %call32, ptr %c, align 8, !dbg !75
    #dbg_declare(ptr %c, !51, !DIExpression(), !76)
  %eq33 = icmp eq i64 %call32, 95, !dbg !75
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !75
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !75
  br i1 %cond35, label %then36, label %else37, !dbg !75

while.end:                                        ; preds = %then150, %then140, %then131, %while.cond
  %digits_seen158 = load i64, ptr %digits_seen, align 8, !dbg !77, !tbaa !5
  %eq159 = icmp eq i64 %digits_seen158, 0, !dbg !77
  %eq.i64160 = zext i1 %eq159 to i64, !dbg !77
  %cond161 = trunc i64 %eq.i64160 to i1, !dbg !77
  br i1 %cond161, label %then162, label %else163, !dbg !77

then36:                                           ; preds = %while.body
  %idx39 = load i64, ptr %idx, align 8, !dbg !78, !tbaa !5
  %add = add i64 %idx39, 1, !dbg !78
  store i64 %add, ptr %idx, align 8, !dbg !78, !tbaa !5
  br label %merge38, !dbg !78

else37:                                           ; preds = %while.body
  %digit = alloca i64, align 8, !dbg !79
  store i64 0, ptr %digit, align 8, !dbg !79, !tbaa !5
    #dbg_declare(ptr %digit, !52, !DIExpression(), !80)
  %is_digit = alloca i64, align 8, !dbg !81
  store i64 0, ptr %is_digit, align 8, !dbg !81, !tbaa !5
    #dbg_declare(ptr %is_digit, !53, !DIExpression(), !82)
  %base40 = load i64, ptr %base, align 8, !dbg !81, !tbaa !5
  %eq41 = icmp eq i64 %base40, 16, !dbg !81
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !81
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !81
  br i1 %cond43, label %then44, label %else45, !dbg !81

merge38:                                          ; preds = %merge152, %then36
  %ifval157 = phi i64 [ %add, %then36 ], [ %add156, %merge152 ], !dbg !77
  br label %while.cond, !dbg !77

then44:                                           ; preds = %else37
  %ge47 = icmp sge i64 %call32, 48, !dbg !81
  %ge.i6448 = zext i1 %ge47 to i64, !dbg !81
  %and.l49 = trunc i64 %ge.i6448 to i1, !dbg !81
  br i1 %and.l49, label %and.rhs50, label %and.merge51, !dbg !81

else45:                                           ; preds = %else37
  %base89 = load i64, ptr %base, align 8, !dbg !83, !tbaa !5
  %eq90 = icmp eq i64 %base89, 2, !dbg !83
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !83
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !83
  br i1 %cond92, label %then93, label %else94, !dbg !83

merge46:                                          ; preds = %merge95, %merge57
  %ifval126 = phi i64 [ %ifval88, %merge57 ], [ %ifval125, %merge95 ], !dbg !84
  %is_digit127 = load i64, ptr %is_digit, align 8, !dbg !84, !tbaa !5
  %eq128 = icmp eq i64 %is_digit127, 0, !dbg !84
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !84
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !84
  br i1 %cond130, label %then131, label %else132, !dbg !84

and.rhs50:                                        ; preds = %then44
  %le = icmp sle i64 %call32, 57, !dbg !81
  %le.i64 = zext i1 %le to i64, !dbg !81
  %and.r52 = trunc i64 %le.i64 to i1, !dbg !81
  br label %and.merge51, !dbg !81

and.merge51:                                      ; preds = %and.rhs50, %then44
  %and53 = phi i64 [ 0, %then44 ], [ %le.i64, %and.rhs50 ], !dbg !81
  %cond54 = trunc i64 %and53 to i1, !dbg !81
  br i1 %cond54, label %then55, label %else56, !dbg !81

then55:                                           ; preds = %and.merge51
  %sub = sub i64 %call32, 48, !dbg !85
  store i64 %sub, ptr %digit, align 8, !dbg !85, !tbaa !5
  store i64 1, ptr %is_digit, align 8, !dbg !86, !tbaa !5
  br label %merge57, !dbg !86

else56:                                           ; preds = %and.merge51
  %ge58 = icmp sge i64 %call32, 97, !dbg !86
  %ge.i6459 = zext i1 %ge58 to i64, !dbg !86
  %and.l60 = trunc i64 %ge.i6459 to i1, !dbg !86
  br i1 %and.l60, label %and.rhs61, label %and.merge62, !dbg !86

merge57:                                          ; preds = %merge70, %then55
  %ifval88 = phi i64 [ 1, %then55 ], [ %ifval87, %merge70 ], !dbg !83
  br label %merge46, !dbg !83

and.rhs61:                                        ; preds = %else56
  %le63 = icmp sle i64 %call32, 102, !dbg !86
  %le.i6464 = zext i1 %le63 to i64, !dbg !86
  %and.r65 = trunc i64 %le.i6464 to i1, !dbg !86
  br label %and.merge62, !dbg !86

and.merge62:                                      ; preds = %and.rhs61, %else56
  %and66 = phi i64 [ 0, %else56 ], [ %le.i6464, %and.rhs61 ], !dbg !86
  %cond67 = trunc i64 %and66 to i1, !dbg !86
  br i1 %cond67, label %then68, label %else69, !dbg !86

then68:                                           ; preds = %and.merge62
  %sub71 = sub i64 %call32, 87, !dbg !87
  store i64 %sub71, ptr %digit, align 8, !dbg !87, !tbaa !5
  store i64 1, ptr %is_digit, align 8, !dbg !88, !tbaa !5
  br label %merge70, !dbg !88

else69:                                           ; preds = %and.merge62
  %ge72 = icmp sge i64 %call32, 65, !dbg !88
  %ge.i6473 = zext i1 %ge72 to i64, !dbg !88
  %and.l74 = trunc i64 %ge.i6473 to i1, !dbg !88
  br i1 %and.l74, label %and.rhs75, label %and.merge76, !dbg !88

merge70:                                          ; preds = %merge84, %then68
  %ifval87 = phi i64 [ 1, %then68 ], [ %ifval86, %merge84 ], !dbg !83
  br label %merge57, !dbg !83

and.rhs75:                                        ; preds = %else69
  %le77 = icmp sle i64 %call32, 70, !dbg !88
  %le.i6478 = zext i1 %le77 to i64, !dbg !88
  %and.r79 = trunc i64 %le.i6478 to i1, !dbg !88
  br label %and.merge76, !dbg !88

and.merge76:                                      ; preds = %and.rhs75, %else69
  %and80 = phi i64 [ 0, %else69 ], [ %le.i6478, %and.rhs75 ], !dbg !88
  %cond81 = trunc i64 %and80 to i1, !dbg !88
  br i1 %cond81, label %then82, label %else83, !dbg !88

then82:                                           ; preds = %and.merge76
  %sub85 = sub i64 %call32, 55, !dbg !89
  store i64 %sub85, ptr %digit, align 8, !dbg !89, !tbaa !5
  store i64 1, ptr %is_digit, align 8, !dbg !83, !tbaa !5
  br label %merge84, !dbg !83

else83:                                           ; preds = %and.merge76
  br label %merge84, !dbg !83

merge84:                                          ; preds = %else83, %then82
  %ifval86 = phi i64 [ 1, %then82 ], [ 0, %else83 ], !dbg !83
  br label %merge70, !dbg !83

then93:                                           ; preds = %else45
  %eq96 = icmp eq i64 %call32, 48, !dbg !83
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !83
  %or.l98 = trunc i64 %eq.i6497 to i1, !dbg !83
  br i1 %or.l98, label %or.merge100, label %or.rhs99, !dbg !83

else94:                                           ; preds = %else45
  %ge110 = icmp sge i64 %call32, 48, !dbg !90
  %ge.i64111 = zext i1 %ge110 to i64, !dbg !90
  %and.l112 = trunc i64 %ge.i64111 to i1, !dbg !90
  br i1 %and.l112, label %and.rhs113, label %and.merge114, !dbg !90

merge95:                                          ; preds = %merge122, %merge107
  %ifval125 = phi i64 [ %ifval109, %merge107 ], [ %ifval124, %merge122 ], !dbg !84
  br label %merge46, !dbg !84

or.rhs99:                                         ; preds = %then93
  %eq101 = icmp eq i64 %call32, 49, !dbg !83
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !83
  br label %or.merge100, !dbg !83

or.merge100:                                      ; preds = %or.rhs99, %then93
  %or103 = phi i64 [ 1, %then93 ], [ %eq.i64102, %or.rhs99 ], !dbg !83
  %cond104 = trunc i64 %or103 to i1, !dbg !83
  br i1 %cond104, label %then105, label %else106, !dbg !83

then105:                                          ; preds = %or.merge100
  %sub108 = sub i64 %call32, 48, !dbg !91
  store i64 %sub108, ptr %digit, align 8, !dbg !91, !tbaa !5
  store i64 1, ptr %is_digit, align 8, !dbg !90, !tbaa !5
  br label %merge107, !dbg !90

else106:                                          ; preds = %or.merge100
  br label %merge107, !dbg !90

merge107:                                         ; preds = %else106, %then105
  %ifval109 = phi i64 [ 1, %then105 ], [ 0, %else106 ], !dbg !90
  br label %merge95, !dbg !90

and.rhs113:                                       ; preds = %else94
  %le115 = icmp sle i64 %call32, 57, !dbg !90
  %le.i64116 = zext i1 %le115 to i64, !dbg !90
  %and.r117 = trunc i64 %le.i64116 to i1, !dbg !90
  br label %and.merge114, !dbg !90

and.merge114:                                     ; preds = %and.rhs113, %else94
  %and118 = phi i64 [ 0, %else94 ], [ %le.i64116, %and.rhs113 ], !dbg !90
  %cond119 = trunc i64 %and118 to i1, !dbg !90
  br i1 %cond119, label %then120, label %else121, !dbg !90

then120:                                          ; preds = %and.merge114
  %sub123 = sub i64 %call32, 48, !dbg !92
  store i64 %sub123, ptr %digit, align 8, !dbg !92, !tbaa !5
  store i64 1, ptr %is_digit, align 8, !dbg !84, !tbaa !5
  br label %merge122, !dbg !84

else121:                                          ; preds = %and.merge114
  br label %merge122, !dbg !84

merge122:                                         ; preds = %else121, %then120
  %ifval124 = phi i64 [ 1, %then120 ], [ 0, %else121 ], !dbg !84
  br label %merge95, !dbg !84

then131:                                          ; preds = %merge46
  store i64 0, ptr %ok, align 8, !dbg !93, !tbaa !5
  br label %while.end, !dbg !94

else132:                                          ; preds = %merge46
  br label %merge133, !dbg !94

merge133:                                         ; preds = %else132, %post.break
  %ifval134 = phi i64 [ 0, %post.break ], [ 0, %else132 ], !dbg !94
  %val135 = load i64, ptr %val, align 8, !dbg !95, !tbaa !5
  %base136 = load i64, ptr %base, align 8, !dbg !95, !tbaa !5
  %mul = mul i64 %val135, %base136, !dbg !95
  %multiplied = alloca i64, align 8, !dbg !95
  store i64 %mul, ptr %multiplied, align 8, !dbg !95
    #dbg_declare(ptr %multiplied, !54, !DIExpression(), !96)
  %base137 = load i64, ptr %base, align 8, !dbg !95, !tbaa !5
  %div = sdiv i64 %mul, %base137, !dbg !95
  %val138 = load i64, ptr %val, align 8, !dbg !95, !tbaa !5
  %ne = icmp ne i64 %div, %val138, !dbg !95
  %ne.i64 = zext i1 %ne to i64, !dbg !95
  %cond139 = trunc i64 %ne.i64 to i1, !dbg !95
  br i1 %cond139, label %then140, label %else141, !dbg !95

post.break:                                       ; No predecessors!
  br label %merge133, !dbg !94

then140:                                          ; preds = %merge133
  store i64 0, ptr %ok, align 8, !dbg !97, !tbaa !5
  br label %while.end, !dbg !98

else141:                                          ; preds = %merge133
  br label %merge142, !dbg !98

merge142:                                         ; preds = %else141, %post.break143
  %ifval144 = phi i64 [ 0, %post.break143 ], [ 0, %else141 ], !dbg !98
  %digit145 = load i64, ptr %digit, align 8, !dbg !99, !tbaa !5
  %add146 = add i64 %mul, %digit145, !dbg !99
  %next = alloca i64, align 8, !dbg !99
  store i64 %add146, ptr %next, align 8, !dbg !99
    #dbg_declare(ptr %next, !55, !DIExpression(), !100)
  %lt147 = icmp slt i64 %add146, %mul, !dbg !99
  %lt.i64148 = zext i1 %lt147 to i64, !dbg !99
  %cond149 = trunc i64 %lt.i64148 to i1, !dbg !99
  br i1 %cond149, label %then150, label %else151, !dbg !99

post.break143:                                    ; No predecessors!
  br label %merge142, !dbg !98

then150:                                          ; preds = %merge142
  store i64 0, ptr %ok, align 8, !dbg !101, !tbaa !5
  br label %while.end, !dbg !102

else151:                                          ; preds = %merge142
  br label %merge152, !dbg !102

merge152:                                         ; preds = %else151, %post.break153
  %ifval154 = phi i64 [ 0, %post.break153 ], [ 0, %else151 ], !dbg !102
  store i64 %add146, ptr %val, align 8, !dbg !103, !tbaa !5
  store i64 1, ptr %digits_seen, align 8, !dbg !104, !tbaa !5
  %idx155 = load i64, ptr %idx, align 8, !dbg !77, !tbaa !5
  %add156 = add i64 %idx155, 1, !dbg !77
  store i64 %add156, ptr %idx, align 8, !dbg !77, !tbaa !5
  br label %merge38, !dbg !77

post.break153:                                    ; No predecessors!
  br label %merge152, !dbg !102

then162:                                          ; preds = %while.end
  store i64 0, ptr %ok, align 8, !dbg !105, !tbaa !5
  br label %merge164, !dbg !105

else163:                                          ; preds = %while.end
  br label %merge164, !dbg !105

merge164:                                         ; preds = %else163, %then162
  %ifval165 = phi i64 [ 0, %then162 ], [ 0, %else163 ], !dbg !105
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !106
  %ok166 = load i64, ptr %ok, align 8, !dbg !106, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !106
  store i64 %ok166, ptr %field, align 8, !dbg !106
  %val167 = load i64, ptr %val, align 8, !dbg !106, !tbaa !5
  %field168 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !106
  store i64 %val167, ptr %field168, align 8, !dbg !106
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !106
  ret i64 %struct.i64, !dbg !106
}

declare noalias ptr @malloc(i32)

define i64 @Parser.parse_isolated_annotation_args(i64 %0, i64 %1) !dbg !107 {
entry:
  %self = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %self, align 8, !dbg !106
  %at_pos = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %at_pos, align 8, !dbg !106
  %self1 = load i64, ptr %self, align 8, !dbg !106, !tbaa !5
  %call = call i64 @Parser.check(i64 %self1, i64 53), !dbg !106
  %eq = icmp eq i64 %call, 0, !dbg !106
  %eq.i64 = zext i1 %eq to i64, !dbg !106
  %cond = trunc i64 %eq.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !106, !tbaa !5
  %at_pos3 = load i64, ptr %at_pos, align 8, !dbg !106, !tbaa !5
  %call4 = call i64 @Parser.error(i64 %self2, i64 %at_pos3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !132, !tbaa !5
  %call6 = call i64 @Parser.advance(i64 %self5), !dbg !132
  %self7 = load i64, ptr %self, align 8, !dbg !132, !tbaa !5
  %call8 = call i64 @Parser.skip_newlines(i64 %self7), !dbg !132
  %transport = alloca i64, align 8, !dbg !133
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %transport, align 8, !dbg !133, !tbaa !5
    #dbg_declare(ptr %transport, !109, !DIExpression(), !134)
  %pool = alloca i64, align 8, !dbg !135
  store i64 1, ptr %pool, align 8, !dbg !135, !tbaa !5
    #dbg_declare(ptr %pool, !110, !DIExpression(), !136)
  %restart = alloca i64, align 8, !dbg !137
  store i64 1, ptr %restart, align 8, !dbg !137, !tbaa !5
    #dbg_declare(ptr %restart, !111, !DIExpression(), !138)
  %timeout_ms = alloca i64, align 8, !dbg !139
  store i64 30000, ptr %timeout_ms, align 8, !dbg !139, !tbaa !5
    #dbg_declare(ptr %timeout_ms, !112, !DIExpression(), !140)
  %max_mem = alloca i64, align 8, !dbg !141
  store i64 268435456, ptr %max_mem, align 8, !dbg !141, !tbaa !5
    #dbg_declare(ptr %max_mem, !113, !DIExpression(), !142)
  %seen_transport = alloca i64, align 8, !dbg !143
  store i64 0, ptr %seen_transport, align 8, !dbg !143, !tbaa !5
    #dbg_declare(ptr %seen_transport, !114, !DIExpression(), !144)
  %seen_pool = alloca i64, align 8, !dbg !145
  store i64 0, ptr %seen_pool, align 8, !dbg !145, !tbaa !5
    #dbg_declare(ptr %seen_pool, !115, !DIExpression(), !146)
  %seen_restart = alloca i64, align 8, !dbg !147
  store i64 0, ptr %seen_restart, align 8, !dbg !147, !tbaa !5
    #dbg_declare(ptr %seen_restart, !116, !DIExpression(), !148)
  %seen_timeout = alloca i64, align 8, !dbg !149
  store i64 0, ptr %seen_timeout, align 8, !dbg !149, !tbaa !5
    #dbg_declare(ptr %seen_timeout, !117, !DIExpression(), !150)
  %seen_max_mem = alloca i64, align 8, !dbg !151
  store i64 0, ptr %seen_max_mem, align 8, !dbg !151, !tbaa !5
    #dbg_declare(ptr %seen_max_mem, !118, !DIExpression(), !152)
  %had_error = alloca i64, align 8, !dbg !153
  store i64 0, ptr %had_error, align 8, !dbg !153, !tbaa !5
    #dbg_declare(ptr %had_error, !119, !DIExpression(), !154)
  %first = alloca i64, align 8, !dbg !155
  store i64 1, ptr %first, align 8, !dbg !155, !tbaa !5
    #dbg_declare(ptr %first, !120, !DIExpression(), !156)
  %iters = alloca i64, align 8, !dbg !157
  store i64 0, ptr %iters, align 8, !dbg !157, !tbaa !5
    #dbg_declare(ptr %iters, !121, !DIExpression(), !158)
  br label %while.cond, !dbg !159

while.cond:                                       ; preds = %merge118, %merge
  %self9 = load i64, ptr %self, align 8, !dbg !159, !tbaa !5
  %call10 = call i64 @Parser.check(i64 %self9, i64 54), !dbg !159
  %eq11 = icmp eq i64 %call10, 0, !dbg !159
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !159
  %and.l = trunc i64 %eq.i6412 to i1, !dbg !159
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !159

while.body:                                       ; preds = %and.merge
  %iters18 = load i64, ptr %iters, align 8, !dbg !159, !tbaa !5
  %ge = icmp sge i64 %iters18, 32, !dbg !159
  %ge.i64 = zext i1 %ge to i64, !dbg !159
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !159
  br i1 %cond19, label %then20, label %else21, !dbg !159

while.end:                                        ; preds = %else328, %then377, %then363, %then344, %then332, %then316, %then302, %then283, %then271, %else251, %then232, %then216, %then203, %then188, %then176, %merge159, %then133, %then121, %else101, %then76, %then65, %then49, %then32, %then20, %and.merge
  %had_error393 = load i64, ptr %had_error, align 8, !dbg !160, !tbaa !5
  %cond394 = trunc i64 %had_error393 to i1, !dbg !160
  br i1 %cond394, label %then395, label %else396, !dbg !160

and.rhs:                                          ; preds = %while.cond
  %self13 = load i64, ptr %self, align 8, !dbg !159, !tbaa !5
  %call14 = call i64 @Parser.at_end(i64 %self13), !dbg !159
  %eq15 = icmp eq i64 %call14, 0, !dbg !159
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !159
  %and.r = trunc i64 %eq.i6416 to i1, !dbg !159
  br label %and.merge, !dbg !159

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i6416, %and.rhs ], !dbg !159
  %cond17 = trunc i64 %and to i1, !dbg !159
  br i1 %cond17, label %while.body, label %while.end, !dbg !159

then20:                                           ; preds = %while.body
  %self23 = load i64, ptr %self, align 8, !dbg !159, !tbaa !5
  %at_pos24 = load i64, ptr %at_pos, align 8, !dbg !159, !tbaa !5
  %call25 = call i64 @Parser.error(i64 %self23, i64 %at_pos24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !159
  store i64 1, ptr %had_error, align 8, !dbg !161, !tbaa !5
  br label %while.end, !dbg !162

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !162

merge22:                                          ; preds = %else21, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else21 ], !dbg !162
  %iters26 = load i64, ptr %iters, align 8, !dbg !163, !tbaa !5
  %add = add i64 %iters26, 1, !dbg !163
  store i64 %add, ptr %iters, align 8, !dbg !163, !tbaa !5
  %self27 = load i64, ptr %self, align 8, !dbg !163, !tbaa !5
  %call28 = call i64 @Parser.skip_newlines(i64 %self27), !dbg !163
  %self29 = load i64, ptr %self, align 8, !dbg !163, !tbaa !5
  %call30 = call i64 @Parser.check(i64 %self29, i64 54), !dbg !163
  %cond31 = trunc i64 %call30 to i1, !dbg !163
  br i1 %cond31, label %then32, label %else33, !dbg !163

post.break:                                       ; No predecessors!
  br label %merge22, !dbg !162

then32:                                           ; preds = %merge22
  br label %while.end, !dbg !164

else33:                                           ; preds = %merge22
  br label %merge34, !dbg !164

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !164
  %first37 = load i64, ptr %first, align 8, !dbg !164, !tbaa !5
  %eq38 = icmp eq i64 %first37, 0, !dbg !164
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !164
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !164
  br i1 %cond40, label %then41, label %else42, !dbg !164

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !164

then41:                                           ; preds = %merge34
  %self44 = load i64, ptr %self, align 8, !dbg !164, !tbaa !5
  %call45 = call i64 @Parser.check(i64 %self44, i64 59), !dbg !164
  %eq46 = icmp eq i64 %call45, 0, !dbg !164
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !164
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !164
  br i1 %cond48, label %then49, label %else50, !dbg !164

else42:                                           ; preds = %merge34
  br label %merge43, !dbg !165

merge43:                                          ; preds = %else42, %merge67
  %ifval70 = phi i64 [ %ifval69, %merge67 ], [ 0, %else42 ], !dbg !165
  store i64 0, ptr %first, align 8, !dbg !166, !tbaa !5
  %self71 = load i64, ptr %self, align 8, !dbg !166, !tbaa !5
  %call72 = call i64 @Parser.check(i64 %self71, i64 3), !dbg !166
  %eq73 = icmp eq i64 %call72, 0, !dbg !166
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !166
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !166
  br i1 %cond75, label %then76, label %else77, !dbg !166

then49:                                           ; preds = %then41
  %self52 = load i64, ptr %self, align 8, !dbg !164, !tbaa !5
  %self53 = load i64, ptr %self, align 8, !dbg !164, !tbaa !5
  %call54 = call i64 @Parser.cur_pos(i64 %self53), !dbg !164
  %call55 = call i64 @Parser.error(i64 %self52, i64 %call54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !164
  store i64 1, ptr %had_error, align 8, !dbg !167, !tbaa !5
  br label %while.end, !dbg !168

else50:                                           ; preds = %then41
  br label %merge51, !dbg !168

merge51:                                          ; preds = %else50, %post.break56
  %ifval57 = phi i64 [ 0, %post.break56 ], [ 0, %else50 ], !dbg !168
  %self58 = load i64, ptr %self, align 8, !dbg !168, !tbaa !5
  %call59 = call i64 @Parser.advance(i64 %self58), !dbg !168
  %self60 = load i64, ptr %self, align 8, !dbg !168, !tbaa !5
  %call61 = call i64 @Parser.skip_newlines(i64 %self60), !dbg !168
  %self62 = load i64, ptr %self, align 8, !dbg !168, !tbaa !5
  %call63 = call i64 @Parser.check(i64 %self62, i64 54), !dbg !168
  %cond64 = trunc i64 %call63 to i1, !dbg !168
  br i1 %cond64, label %then65, label %else66, !dbg !168

post.break56:                                     ; No predecessors!
  br label %merge51, !dbg !168

then65:                                           ; preds = %merge51
  br label %while.end, !dbg !165

else66:                                           ; preds = %merge51
  br label %merge67, !dbg !165

merge67:                                          ; preds = %else66, %post.break68
  %ifval69 = phi i64 [ 0, %post.break68 ], [ 0, %else66 ], !dbg !165
  br label %merge43, !dbg !165

post.break68:                                     ; No predecessors!
  br label %merge67, !dbg !165

then76:                                           ; preds = %merge43
  %self79 = load i64, ptr %self, align 8, !dbg !166, !tbaa !5
  %self80 = load i64, ptr %self, align 8, !dbg !166, !tbaa !5
  %call81 = call i64 @Parser.cur_pos(i64 %self80), !dbg !166
  %call82 = call i64 @Parser.error(i64 %self79, i64 %call81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !166
  store i64 1, ptr %had_error, align 8, !dbg !169, !tbaa !5
  br label %while.end, !dbg !170

else77:                                           ; preds = %merge43
  br label %merge78, !dbg !170

merge78:                                          ; preds = %else77, %post.break83
  %ifval84 = phi i64 [ 0, %post.break83 ], [ 0, %else77 ], !dbg !170
  %self85 = load i64, ptr %self, align 8, !dbg !171, !tbaa !5
  %call86 = call i64 @Parser.cur_pos(i64 %self85), !dbg !171
  %key_pos = alloca i64, align 8, !dbg !171
  store i64 %call86, ptr %key_pos, align 8, !dbg !171
    #dbg_declare(ptr %key_pos, !122, !DIExpression(), !172)
  %self87 = load i64, ptr %self, align 8, !dbg !173, !tbaa !5
  %call88 = call i64 @Parser.advance_lexeme(i64 %self87), !dbg !173
  %key = alloca i64, align 8, !dbg !173
  store i64 %call88, ptr %key, align 8, !dbg !173
    #dbg_declare(ptr %key, !123, !DIExpression(), !174)
  %self89 = load i64, ptr %self, align 8, !dbg !173, !tbaa !5
  %call90 = call i64 @Parser.check(i64 %self89, i64 61), !dbg !173
  %cond91 = trunc i64 %call90 to i1, !dbg !173
  br i1 %cond91, label %then92, label %else93, !dbg !173

post.break83:                                     ; No predecessors!
  br label %merge78, !dbg !170

then92:                                           ; preds = %merge78
  %self95 = load i64, ptr %self, align 8, !dbg !173, !tbaa !5
  %call96 = call i64 @Parser.advance(i64 %self95), !dbg !173
  br label %merge94, !dbg !173

else93:                                           ; preds = %merge78
  %self97 = load i64, ptr %self, align 8, !dbg !173, !tbaa !5
  %call98 = call i64 @Parser.check(i64 %self97, i64 66), !dbg !173
  %cond99 = trunc i64 %call98 to i1, !dbg !173
  br i1 %cond99, label %then100, label %else101, !dbg !173

merge94:                                          ; preds = %merge102, %then92
  %ifval111 = phi i64 [ %call96, %then92 ], [ %ifval110, %merge102 ], !dbg !175
  %call112 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !175
  %eq113 = icmp eq i64 %call112, 1, !dbg !175
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !175
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !175
  br i1 %cond115, label %then116, label %else117, !dbg !175

then100:                                          ; preds = %else93
  %self103 = load i64, ptr %self, align 8, !dbg !173, !tbaa !5
  %call104 = call i64 @Parser.advance(i64 %self103), !dbg !173
  br label %merge102, !dbg !173

else101:                                          ; preds = %else93
  %self105 = load i64, ptr %self, align 8, !dbg !173, !tbaa !5
  %self106 = load i64, ptr %self, align 8, !dbg !173, !tbaa !5
  %call107 = call i64 @Parser.cur_pos(i64 %self106), !dbg !173
  %call108 = call i64 @Parser.error(i64 %self105, i64 %call107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !173
  store i64 1, ptr %had_error, align 8, !dbg !176, !tbaa !5
  br label %while.end, !dbg !175

merge102:                                         ; preds = %post.break109, %then100
  %ifval110 = phi i64 [ %call104, %then100 ], [ 0, %post.break109 ], !dbg !175
  br label %merge94, !dbg !175

post.break109:                                    ; No predecessors!
  br label %merge102, !dbg !175

then116:                                          ; preds = %merge94
  %seen_transport119 = load i64, ptr %seen_transport, align 8, !dbg !175, !tbaa !5
  %cond120 = trunc i64 %seen_transport119 to i1, !dbg !175
  br i1 %cond120, label %then121, label %else122, !dbg !175

else117:                                          ; preds = %merge94
  %call167 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !177
  %eq168 = icmp eq i64 %call167, 1, !dbg !177
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !177
  %cond170 = trunc i64 %eq.i64169 to i1, !dbg !177
  br i1 %cond170, label %then171, label %else172, !dbg !177

merge118:                                         ; preds = %merge173, %merge151
  %ifval392 = phi i64 [ %ifval166, %merge151 ], [ %ifval391, %merge173 ], !dbg !160
  br label %while.cond, !dbg !160

then121:                                          ; preds = %then116
  %self124 = load i64, ptr %self, align 8, !dbg !175, !tbaa !5
  %call125 = call i64 @Parser.error(i64 %self124, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !175
  store i64 1, ptr %had_error, align 8, !dbg !178, !tbaa !5
  br label %while.end, !dbg !179

else122:                                          ; preds = %then116
  br label %merge123, !dbg !179

merge123:                                         ; preds = %else122, %post.break126
  %ifval127 = phi i64 [ 0, %post.break126 ], [ 0, %else122 ], !dbg !179
  store i64 1, ptr %seen_transport, align 8, !dbg !180, !tbaa !5
  %self128 = load i64, ptr %self, align 8, !dbg !180, !tbaa !5
  %call129 = call i64 @Parser.check(i64 %self128, i64 6), !dbg !180
  %eq130 = icmp eq i64 %call129, 0, !dbg !180
  %eq.i64131 = zext i1 %eq130 to i64, !dbg !180
  %cond132 = trunc i64 %eq.i64131 to i1, !dbg !180
  br i1 %cond132, label %then133, label %else134, !dbg !180

post.break126:                                    ; No predecessors!
  br label %merge123, !dbg !179

then133:                                          ; preds = %merge123
  %self136 = load i64, ptr %self, align 8, !dbg !180, !tbaa !5
  %self137 = load i64, ptr %self, align 8, !dbg !180, !tbaa !5
  %call138 = call i64 @Parser.cur_pos(i64 %self137), !dbg !180
  %call139 = call i64 @Parser.error(i64 %self136, i64 %call138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !180
  store i64 1, ptr %had_error, align 8, !dbg !181, !tbaa !5
  br label %while.end, !dbg !182

else134:                                          ; preds = %merge123
  br label %merge135, !dbg !182

merge135:                                         ; preds = %else134, %post.break140
  %ifval141 = phi i64 [ 0, %post.break140 ], [ 0, %else134 ], !dbg !182
  %self142 = load i64, ptr %self, align 8, !dbg !183, !tbaa !5
  %call143 = call i64 @Parser.parse_string_content(i64 %self142), !dbg !183
  store i64 %call143, ptr %transport, align 8, !dbg !183, !tbaa !5
  %transport144 = load i64, ptr %transport, align 8, !dbg !183, !tbaa !5
  %call145 = call i64 @str_eq(i64 %transport144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !183
  %eq146 = icmp eq i64 %call145, 0, !dbg !183
  %eq.i64147 = zext i1 %eq146 to i64, !dbg !183
  %cond148 = trunc i64 %eq.i64147 to i1, !dbg !183
  br i1 %cond148, label %then149, label %else150, !dbg !183

post.break140:                                    ; No predecessors!
  br label %merge135, !dbg !182

then149:                                          ; preds = %merge135
  %transport152 = load i64, ptr %transport, align 8, !dbg !183, !tbaa !5
  %call153 = call i64 @str_eq(i64 %transport152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !183
  %eq154 = icmp eq i64 %call153, 1, !dbg !183
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !183
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !183
  br i1 %cond156, label %then157, label %else158, !dbg !183

else150:                                          ; preds = %merge135
  br label %merge151, !dbg !177

merge151:                                         ; preds = %else150, %post.break165
  %ifval166 = phi i64 [ 0, %post.break165 ], [ 0, %else150 ], !dbg !177
  br label %merge118, !dbg !177

then157:                                          ; preds = %then149
  %self160 = load i64, ptr %self, align 8, !dbg !183, !tbaa !5
  %call161 = call i64 @Parser.error(i64 %self160, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !183
  br label %merge159, !dbg !183

else158:                                          ; preds = %then149
  %self162 = load i64, ptr %self, align 8, !dbg !183, !tbaa !5
  %call163 = call i64 @Parser.error(i64 %self162, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !183
  br label %merge159, !dbg !183

merge159:                                         ; preds = %else158, %then157
  %ifval164 = phi i64 [ %call161, %then157 ], [ %call163, %else158 ], !dbg !183
  store i64 1, ptr %had_error, align 8, !dbg !184, !tbaa !5
  br label %while.end, !dbg !177

post.break165:                                    ; No predecessors!
  br label %merge151, !dbg !177

then171:                                          ; preds = %else117
  %seen_pool174 = load i64, ptr %seen_pool, align 8, !dbg !177, !tbaa !5
  %cond175 = trunc i64 %seen_pool174 to i1, !dbg !177
  br i1 %cond175, label %then176, label %else177, !dbg !177

else172:                                          ; preds = %else117
  %call223 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !185
  %eq224 = icmp eq i64 %call223, 1, !dbg !185
  %eq.i64225 = zext i1 %eq224 to i64, !dbg !185
  %cond226 = trunc i64 %eq.i64225 to i1, !dbg !185
  br i1 %cond226, label %then227, label %else228, !dbg !185

merge173:                                         ; preds = %merge229, %merge218
  %ifval391 = phi i64 [ %ifval222, %merge218 ], [ %ifval390, %merge229 ], !dbg !160
  br label %merge118, !dbg !160

then176:                                          ; preds = %then171
  %self179 = load i64, ptr %self, align 8, !dbg !177, !tbaa !5
  %call180 = call i64 @Parser.error(i64 %self179, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !177
  store i64 1, ptr %had_error, align 8, !dbg !186, !tbaa !5
  br label %while.end, !dbg !187

else177:                                          ; preds = %then171
  br label %merge178, !dbg !187

merge178:                                         ; preds = %else177, %post.break181
  %ifval182 = phi i64 [ 0, %post.break181 ], [ 0, %else177 ], !dbg !187
  store i64 1, ptr %seen_pool, align 8, !dbg !188, !tbaa !5
  %self183 = load i64, ptr %self, align 8, !dbg !188, !tbaa !5
  %call184 = call i64 @Parser.check(i64 %self183, i64 4), !dbg !188
  %eq185 = icmp eq i64 %call184, 0, !dbg !188
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !188
  %cond187 = trunc i64 %eq.i64186 to i1, !dbg !188
  br i1 %cond187, label %then188, label %else189, !dbg !188

post.break181:                                    ; No predecessors!
  br label %merge178, !dbg !187

then188:                                          ; preds = %merge178
  %self191 = load i64, ptr %self, align 8, !dbg !188, !tbaa !5
  %self192 = load i64, ptr %self, align 8, !dbg !188, !tbaa !5
  %call193 = call i64 @Parser.cur_pos(i64 %self192), !dbg !188
  %call194 = call i64 @Parser.error(i64 %self191, i64 %call193, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !188
  store i64 1, ptr %had_error, align 8, !dbg !189, !tbaa !5
  br label %while.end, !dbg !190

else189:                                          ; preds = %merge178
  br label %merge190, !dbg !190

merge190:                                         ; preds = %else189, %post.break195
  %ifval196 = phi i64 [ 0, %post.break195 ], [ 0, %else189 ], !dbg !190
  %self197 = load i64, ptr %self, align 8, !dbg !191, !tbaa !5
  %call198 = call i64 @Parser.advance_lexeme(i64 %self197), !dbg !191
  %lit = alloca i64, align 8, !dbg !191
  store i64 %call198, ptr %lit, align 8, !dbg !191
    #dbg_declare(ptr %lit, !124, !DIExpression(), !192)
  %call199 = call i64 @__iso_parse_u64(i64 %call198), !dbg !193
  %pool_res = alloca i64, align 8, !dbg !193
  store i64 %call199, ptr %pool_res, align 8, !dbg !193
    #dbg_declare(ptr %pool_res, !125, !DIExpression(), !194)
  %s.ptr = inttoptr i64 %call199 to ptr, !dbg !193
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !193
  %ok = load i64, ptr %field, align 8, !dbg !193
  %eq200 = icmp eq i64 %ok, 0, !dbg !193
  %eq.i64201 = zext i1 %eq200 to i64, !dbg !193
  %cond202 = trunc i64 %eq.i64201 to i1, !dbg !193
  br i1 %cond202, label %then203, label %else204, !dbg !193

post.break195:                                    ; No predecessors!
  br label %merge190, !dbg !190

then203:                                          ; preds = %merge190
  %self206 = load i64, ptr %self, align 8, !dbg !193, !tbaa !5
  %call207 = call i64 @Parser.error(i64 %self206, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !193
  store i64 1, ptr %had_error, align 8, !dbg !195, !tbaa !5
  br label %while.end, !dbg !196

else204:                                          ; preds = %merge190
  br label %merge205, !dbg !196

merge205:                                         ; preds = %else204, %post.break208
  %ifval209 = phi i64 [ 0, %post.break208 ], [ 0, %else204 ], !dbg !196
  %s.ptr210 = inttoptr i64 %call199 to ptr, !dbg !197
  %field211 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr210, i32 0, i32 1, !dbg !197
  %val = load i64, ptr %field211, align 8, !dbg !197
  store i64 %val, ptr %pool, align 8, !dbg !197, !tbaa !5
  %pool212 = load i64, ptr %pool, align 8, !dbg !197, !tbaa !5
  %eq213 = icmp eq i64 %pool212, 0, !dbg !197
  %eq.i64214 = zext i1 %eq213 to i64, !dbg !197
  %cond215 = trunc i64 %eq.i64214 to i1, !dbg !197
  br i1 %cond215, label %then216, label %else217, !dbg !197

post.break208:                                    ; No predecessors!
  br label %merge205, !dbg !196

then216:                                          ; preds = %merge205
  %self219 = load i64, ptr %self, align 8, !dbg !197, !tbaa !5
  %call220 = call i64 @Parser.error(i64 %self219, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !197
  store i64 1, ptr %had_error, align 8, !dbg !198, !tbaa !5
  br label %while.end, !dbg !185

else217:                                          ; preds = %merge205
  br label %merge218, !dbg !185

merge218:                                         ; preds = %else217, %post.break221
  %ifval222 = phi i64 [ 0, %post.break221 ], [ 0, %else217 ], !dbg !185
  br label %merge173, !dbg !185

post.break221:                                    ; No predecessors!
  br label %merge218, !dbg !185

then227:                                          ; preds = %else172
  %seen_restart230 = load i64, ptr %seen_restart, align 8, !dbg !185, !tbaa !5
  %cond231 = trunc i64 %seen_restart230 to i1, !dbg !185
  br i1 %cond231, label %then232, label %else233, !dbg !185

else228:                                          ; preds = %else172
  %call262 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !199
  %eq263 = icmp eq i64 %call262, 1, !dbg !199
  %eq.i64264 = zext i1 %eq263 to i64, !dbg !199
  %cond265 = trunc i64 %eq.i64264 to i1, !dbg !199
  br i1 %cond265, label %then266, label %else267, !dbg !199

merge229:                                         ; preds = %merge268, %merge244
  %ifval390 = phi i64 [ %ifval261, %merge244 ], [ %ifval389, %merge268 ], !dbg !160
  br label %merge173, !dbg !160

then232:                                          ; preds = %then227
  %self235 = load i64, ptr %self, align 8, !dbg !185, !tbaa !5
  %call236 = call i64 @Parser.error(i64 %self235, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !185
  store i64 1, ptr %had_error, align 8, !dbg !200, !tbaa !5
  br label %while.end, !dbg !201

else233:                                          ; preds = %then227
  br label %merge234, !dbg !201

merge234:                                         ; preds = %else233, %post.break237
  %ifval238 = phi i64 [ 0, %post.break237 ], [ 0, %else233 ], !dbg !201
  store i64 1, ptr %seen_restart, align 8, !dbg !202, !tbaa !5
  %self239 = load i64, ptr %self, align 8, !dbg !202, !tbaa !5
  %call240 = call i64 @Parser.check(i64 %self239, i64 33), !dbg !202
  %cond241 = trunc i64 %call240 to i1, !dbg !202
  br i1 %cond241, label %then242, label %else243, !dbg !202

post.break237:                                    ; No predecessors!
  br label %merge234, !dbg !201

then242:                                          ; preds = %merge234
  store i64 1, ptr %restart, align 8, !dbg !203, !tbaa !5
  %self245 = load i64, ptr %self, align 8, !dbg !203, !tbaa !5
  %call246 = call i64 @Parser.advance(i64 %self245), !dbg !203
  br label %merge244, !dbg !203

else243:                                          ; preds = %merge234
  %self247 = load i64, ptr %self, align 8, !dbg !203, !tbaa !5
  %call248 = call i64 @Parser.check(i64 %self247, i64 34), !dbg !203
  %cond249 = trunc i64 %call248 to i1, !dbg !203
  br i1 %cond249, label %then250, label %else251, !dbg !203

merge244:                                         ; preds = %merge252, %then242
  %ifval261 = phi i64 [ %call246, %then242 ], [ %ifval260, %merge252 ], !dbg !199
  br label %merge229, !dbg !199

then250:                                          ; preds = %else243
  store i64 0, ptr %restart, align 8, !dbg !204, !tbaa !5
  %self253 = load i64, ptr %self, align 8, !dbg !204, !tbaa !5
  %call254 = call i64 @Parser.advance(i64 %self253), !dbg !204
  br label %merge252, !dbg !204

else251:                                          ; preds = %else243
  %self255 = load i64, ptr %self, align 8, !dbg !204, !tbaa !5
  %self256 = load i64, ptr %self, align 8, !dbg !204, !tbaa !5
  %call257 = call i64 @Parser.cur_pos(i64 %self256), !dbg !204
  %call258 = call i64 @Parser.error(i64 %self255, i64 %call257, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !204
  store i64 1, ptr %had_error, align 8, !dbg !205, !tbaa !5
  br label %while.end, !dbg !199

merge252:                                         ; preds = %post.break259, %then250
  %ifval260 = phi i64 [ %call254, %then250 ], [ 0, %post.break259 ], !dbg !199
  br label %merge244, !dbg !199

post.break259:                                    ; No predecessors!
  br label %merge252, !dbg !199

then266:                                          ; preds = %else228
  %seen_timeout269 = load i64, ptr %seen_timeout, align 8, !dbg !199, !tbaa !5
  %cond270 = trunc i64 %seen_timeout269 to i1, !dbg !199
  br i1 %cond270, label %then271, label %else272, !dbg !199

else267:                                          ; preds = %else228
  %call323 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !206
  %eq324 = icmp eq i64 %call323, 1, !dbg !206
  %eq.i64325 = zext i1 %eq324 to i64, !dbg !206
  %cond326 = trunc i64 %eq.i64325 to i1, !dbg !206
  br i1 %cond326, label %then327, label %else328, !dbg !206

merge268:                                         ; preds = %merge329, %merge318
  %ifval389 = phi i64 [ %ifval322, %merge318 ], [ %ifval388, %merge329 ], !dbg !160
  br label %merge229, !dbg !160

then271:                                          ; preds = %then266
  %self274 = load i64, ptr %self, align 8, !dbg !199, !tbaa !5
  %call275 = call i64 @Parser.error(i64 %self274, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !199
  store i64 1, ptr %had_error, align 8, !dbg !207, !tbaa !5
  br label %while.end, !dbg !208

else272:                                          ; preds = %then266
  br label %merge273, !dbg !208

merge273:                                         ; preds = %else272, %post.break276
  %ifval277 = phi i64 [ 0, %post.break276 ], [ 0, %else272 ], !dbg !208
  store i64 1, ptr %seen_timeout, align 8, !dbg !209, !tbaa !5
  %self278 = load i64, ptr %self, align 8, !dbg !209, !tbaa !5
  %call279 = call i64 @Parser.check(i64 %self278, i64 4), !dbg !209
  %eq280 = icmp eq i64 %call279, 0, !dbg !209
  %eq.i64281 = zext i1 %eq280 to i64, !dbg !209
  %cond282 = trunc i64 %eq.i64281 to i1, !dbg !209
  br i1 %cond282, label %then283, label %else284, !dbg !209

post.break276:                                    ; No predecessors!
  br label %merge273, !dbg !208

then283:                                          ; preds = %merge273
  %self286 = load i64, ptr %self, align 8, !dbg !209, !tbaa !5
  %self287 = load i64, ptr %self, align 8, !dbg !209, !tbaa !5
  %call288 = call i64 @Parser.cur_pos(i64 %self287), !dbg !209
  %call289 = call i64 @Parser.error(i64 %self286, i64 %call288, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !209
  store i64 1, ptr %had_error, align 8, !dbg !210, !tbaa !5
  br label %while.end, !dbg !211

else284:                                          ; preds = %merge273
  br label %merge285, !dbg !211

merge285:                                         ; preds = %else284, %post.break290
  %ifval291 = phi i64 [ 0, %post.break290 ], [ 0, %else284 ], !dbg !211
  %self292 = load i64, ptr %self, align 8, !dbg !212, !tbaa !5
  %call293 = call i64 @Parser.advance_lexeme(i64 %self292), !dbg !212
  %lit294 = alloca i64, align 8, !dbg !212
  store i64 %call293, ptr %lit294, align 8, !dbg !212
    #dbg_declare(ptr %lit294, !126, !DIExpression(), !213)
  %call295 = call i64 @__iso_parse_u64(i64 %call293), !dbg !214
  %timeout_res = alloca i64, align 8, !dbg !214
  store i64 %call295, ptr %timeout_res, align 8, !dbg !214
    #dbg_declare(ptr %timeout_res, !127, !DIExpression(), !215)
  %s.ptr296 = inttoptr i64 %call295 to ptr, !dbg !214
  %field297 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr296, i32 0, i32 0, !dbg !214
  %ok298 = load i64, ptr %field297, align 8, !dbg !214
  %eq299 = icmp eq i64 %ok298, 0, !dbg !214
  %eq.i64300 = zext i1 %eq299 to i64, !dbg !214
  %cond301 = trunc i64 %eq.i64300 to i1, !dbg !214
  br i1 %cond301, label %then302, label %else303, !dbg !214

post.break290:                                    ; No predecessors!
  br label %merge285, !dbg !211

then302:                                          ; preds = %merge285
  %self305 = load i64, ptr %self, align 8, !dbg !214, !tbaa !5
  %call306 = call i64 @Parser.error(i64 %self305, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !214
  store i64 1, ptr %had_error, align 8, !dbg !216, !tbaa !5
  br label %while.end, !dbg !217

else303:                                          ; preds = %merge285
  br label %merge304, !dbg !217

merge304:                                         ; preds = %else303, %post.break307
  %ifval308 = phi i64 [ 0, %post.break307 ], [ 0, %else303 ], !dbg !217
  %s.ptr309 = inttoptr i64 %call295 to ptr, !dbg !218
  %field310 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr309, i32 0, i32 1, !dbg !218
  %val311 = load i64, ptr %field310, align 8, !dbg !218
  store i64 %val311, ptr %timeout_ms, align 8, !dbg !218, !tbaa !5
  %timeout_ms312 = load i64, ptr %timeout_ms, align 8, !dbg !218, !tbaa !5
  %eq313 = icmp eq i64 %timeout_ms312, 0, !dbg !218
  %eq.i64314 = zext i1 %eq313 to i64, !dbg !218
  %cond315 = trunc i64 %eq.i64314 to i1, !dbg !218
  br i1 %cond315, label %then316, label %else317, !dbg !218

post.break307:                                    ; No predecessors!
  br label %merge304, !dbg !217

then316:                                          ; preds = %merge304
  %self319 = load i64, ptr %self, align 8, !dbg !218, !tbaa !5
  %call320 = call i64 @Parser.error(i64 %self319, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !218
  store i64 1, ptr %had_error, align 8, !dbg !219, !tbaa !5
  br label %while.end, !dbg !206

else317:                                          ; preds = %merge304
  br label %merge318, !dbg !206

merge318:                                         ; preds = %else317, %post.break321
  %ifval322 = phi i64 [ 0, %post.break321 ], [ 0, %else317 ], !dbg !206
  br label %merge268, !dbg !206

post.break321:                                    ; No predecessors!
  br label %merge318, !dbg !206

then327:                                          ; preds = %else267
  %seen_max_mem330 = load i64, ptr %seen_max_mem, align 8, !dbg !206, !tbaa !5
  %cond331 = trunc i64 %seen_max_mem330 to i1, !dbg !206
  br i1 %cond331, label %then332, label %else333, !dbg !206

else328:                                          ; preds = %else267
  %self384 = load i64, ptr %self, align 8, !dbg !220, !tbaa !5
  %call385 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 %call88), !dbg !220
  %call386 = call i64 @Parser.error(i64 %self384, i64 %call86, i64 %call385), !dbg !220
  store i64 1, ptr %had_error, align 8, !dbg !221, !tbaa !5
  br label %while.end, !dbg !160

merge329:                                         ; preds = %post.break387, %merge379
  %ifval388 = phi i64 [ %ifval383, %merge379 ], [ 0, %post.break387 ], !dbg !160
  br label %merge268, !dbg !160

then332:                                          ; preds = %then327
  %self335 = load i64, ptr %self, align 8, !dbg !206, !tbaa !5
  %call336 = call i64 @Parser.error(i64 %self335, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !206
  store i64 1, ptr %had_error, align 8, !dbg !222, !tbaa !5
  br label %while.end, !dbg !223

else333:                                          ; preds = %then327
  br label %merge334, !dbg !223

merge334:                                         ; preds = %else333, %post.break337
  %ifval338 = phi i64 [ 0, %post.break337 ], [ 0, %else333 ], !dbg !223
  store i64 1, ptr %seen_max_mem, align 8, !dbg !224, !tbaa !5
  %self339 = load i64, ptr %self, align 8, !dbg !224, !tbaa !5
  %call340 = call i64 @Parser.check(i64 %self339, i64 4), !dbg !224
  %eq341 = icmp eq i64 %call340, 0, !dbg !224
  %eq.i64342 = zext i1 %eq341 to i64, !dbg !224
  %cond343 = trunc i64 %eq.i64342 to i1, !dbg !224
  br i1 %cond343, label %then344, label %else345, !dbg !224

post.break337:                                    ; No predecessors!
  br label %merge334, !dbg !223

then344:                                          ; preds = %merge334
  %self347 = load i64, ptr %self, align 8, !dbg !224, !tbaa !5
  %self348 = load i64, ptr %self, align 8, !dbg !224, !tbaa !5
  %call349 = call i64 @Parser.cur_pos(i64 %self348), !dbg !224
  %call350 = call i64 @Parser.error(i64 %self347, i64 %call349, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !224
  store i64 1, ptr %had_error, align 8, !dbg !225, !tbaa !5
  br label %while.end, !dbg !226

else345:                                          ; preds = %merge334
  br label %merge346, !dbg !226

merge346:                                         ; preds = %else345, %post.break351
  %ifval352 = phi i64 [ 0, %post.break351 ], [ 0, %else345 ], !dbg !226
  %self353 = load i64, ptr %self, align 8, !dbg !227, !tbaa !5
  %call354 = call i64 @Parser.advance_lexeme(i64 %self353), !dbg !227
  %lit355 = alloca i64, align 8, !dbg !227
  store i64 %call354, ptr %lit355, align 8, !dbg !227
    #dbg_declare(ptr %lit355, !128, !DIExpression(), !228)
  %call356 = call i64 @__iso_parse_u64(i64 %call354), !dbg !229
  %max_mem_res = alloca i64, align 8, !dbg !229
  store i64 %call356, ptr %max_mem_res, align 8, !dbg !229
    #dbg_declare(ptr %max_mem_res, !129, !DIExpression(), !230)
  %s.ptr357 = inttoptr i64 %call356 to ptr, !dbg !229
  %field358 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr357, i32 0, i32 0, !dbg !229
  %ok359 = load i64, ptr %field358, align 8, !dbg !229
  %eq360 = icmp eq i64 %ok359, 0, !dbg !229
  %eq.i64361 = zext i1 %eq360 to i64, !dbg !229
  %cond362 = trunc i64 %eq.i64361 to i1, !dbg !229
  br i1 %cond362, label %then363, label %else364, !dbg !229

post.break351:                                    ; No predecessors!
  br label %merge346, !dbg !226

then363:                                          ; preds = %merge346
  %self366 = load i64, ptr %self, align 8, !dbg !229, !tbaa !5
  %call367 = call i64 @Parser.error(i64 %self366, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !229
  store i64 1, ptr %had_error, align 8, !dbg !231, !tbaa !5
  br label %while.end, !dbg !232

else364:                                          ; preds = %merge346
  br label %merge365, !dbg !232

merge365:                                         ; preds = %else364, %post.break368
  %ifval369 = phi i64 [ 0, %post.break368 ], [ 0, %else364 ], !dbg !232
  %s.ptr370 = inttoptr i64 %call356 to ptr, !dbg !233
  %field371 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr370, i32 0, i32 1, !dbg !233
  %val372 = load i64, ptr %field371, align 8, !dbg !233
  store i64 %val372, ptr %max_mem, align 8, !dbg !233, !tbaa !5
  %max_mem373 = load i64, ptr %max_mem, align 8, !dbg !233, !tbaa !5
  %eq374 = icmp eq i64 %max_mem373, 0, !dbg !233
  %eq.i64375 = zext i1 %eq374 to i64, !dbg !233
  %cond376 = trunc i64 %eq.i64375 to i1, !dbg !233
  br i1 %cond376, label %then377, label %else378, !dbg !233

post.break368:                                    ; No predecessors!
  br label %merge365, !dbg !232

then377:                                          ; preds = %merge365
  %self380 = load i64, ptr %self, align 8, !dbg !233, !tbaa !5
  %call381 = call i64 @Parser.error(i64 %self380, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !233
  store i64 1, ptr %had_error, align 8, !dbg !234, !tbaa !5
  br label %while.end, !dbg !220

else378:                                          ; preds = %merge365
  br label %merge379, !dbg !220

merge379:                                         ; preds = %else378, %post.break382
  %ifval383 = phi i64 [ 0, %post.break382 ], [ 0, %else378 ], !dbg !220
  br label %merge329, !dbg !220

post.break382:                                    ; No predecessors!
  br label %merge379, !dbg !220

post.break387:                                    ; No predecessors!
  br label %merge329, !dbg !160

then395:                                          ; preds = %while.end
  %skip = alloca i64, align 8, !dbg !235
  store i64 0, ptr %skip, align 8, !dbg !235, !tbaa !5
    #dbg_declare(ptr %skip, !130, !DIExpression(), !236)
  br label %while.cond398, !dbg !237

else396:                                          ; preds = %while.end
  br label %merge397, !dbg !238

merge397:                                         ; preds = %else396
  %self434 = load i64, ptr %self, align 8, !dbg !238, !tbaa !5
  %call435 = call i64 @Parser.check(i64 %self434, i64 54), !dbg !238
  %eq436 = icmp eq i64 %call435, 0, !dbg !238
  %eq.i64437 = zext i1 %eq436 to i64, !dbg !238
  %cond438 = trunc i64 %eq.i64437 to i1, !dbg !238
  br i1 %cond438, label %then439, label %else440, !dbg !238

while.cond398:                                    ; preds = %while.body399, %then395
  %self401 = load i64, ptr %self, align 8, !dbg !237, !tbaa !5
  %call402 = call i64 @Parser.check(i64 %self401, i64 54), !dbg !237
  %eq403 = icmp eq i64 %call402, 0, !dbg !237
  %eq.i64404 = zext i1 %eq403 to i64, !dbg !237
  %and.l405 = trunc i64 %eq.i64404 to i1, !dbg !237
  br i1 %and.l405, label %and.rhs406, label %and.merge407, !dbg !237

while.body399:                                    ; preds = %and.merge416
  %self421 = load i64, ptr %self, align 8, !dbg !237, !tbaa !5
  %call422 = call i64 @Parser.advance(i64 %self421), !dbg !237
  %skip423 = load i64, ptr %skip, align 8, !dbg !239, !tbaa !5
  %add424 = add i64 %skip423, 1, !dbg !239
  store i64 %add424, ptr %skip, align 8, !dbg !239, !tbaa !5
  br label %while.cond398, !dbg !239

while.end400:                                     ; preds = %and.merge416
  %self425 = load i64, ptr %self, align 8, !dbg !239, !tbaa !5
  %call426 = call i64 @Parser.check(i64 %self425, i64 54), !dbg !239
  %cond427 = trunc i64 %call426 to i1, !dbg !239
  br i1 %cond427, label %then428, label %else429, !dbg !239

and.rhs406:                                       ; preds = %while.cond398
  %self408 = load i64, ptr %self, align 8, !dbg !237, !tbaa !5
  %call409 = call i64 @Parser.at_end(i64 %self408), !dbg !237
  %eq410 = icmp eq i64 %call409, 0, !dbg !237
  %eq.i64411 = zext i1 %eq410 to i64, !dbg !237
  %and.r412 = trunc i64 %eq.i64411 to i1, !dbg !237
  br label %and.merge407, !dbg !237

and.merge407:                                     ; preds = %and.rhs406, %while.cond398
  %and413 = phi i64 [ 0, %while.cond398 ], [ %eq.i64411, %and.rhs406 ], !dbg !237
  %and.l414 = trunc i64 %and413 to i1, !dbg !237
  br i1 %and.l414, label %and.rhs415, label %and.merge416, !dbg !237

and.rhs415:                                       ; preds = %and.merge407
  %skip417 = load i64, ptr %skip, align 8, !dbg !237, !tbaa !5
  %lt = icmp slt i64 %skip417, 256, !dbg !237
  %lt.i64 = zext i1 %lt to i64, !dbg !237
  %and.r418 = trunc i64 %lt.i64 to i1, !dbg !237
  br label %and.merge416, !dbg !237

and.merge416:                                     ; preds = %and.rhs415, %and.merge407
  %and419 = phi i64 [ 0, %and.merge407 ], [ %lt.i64, %and.rhs415 ], !dbg !237
  %cond420 = trunc i64 %and419 to i1, !dbg !237
  br i1 %cond420, label %while.body399, label %while.end400, !dbg !237

then428:                                          ; preds = %while.end400
  %self431 = load i64, ptr %self, align 8, !dbg !239, !tbaa !5
  %call432 = call i64 @Parser.advance(i64 %self431), !dbg !239
  br label %merge430, !dbg !239

else429:                                          ; preds = %while.end400
  br label %merge430, !dbg !239

merge430:                                         ; preds = %else429, %then428
  %ifval433 = phi i64 [ %call432, %then428 ], [ 0, %else429 ], !dbg !239
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !238

then439:                                          ; preds = %merge397
  %self442 = load i64, ptr %self, align 8, !dbg !238, !tbaa !5
  %at_pos443 = load i64, ptr %at_pos, align 8, !dbg !238, !tbaa !5
  %call444 = call i64 @Parser.error(i64 %self442, i64 %at_pos443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !238
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !240

else440:                                          ; preds = %merge397
  br label %merge441, !dbg !240

merge441:                                         ; preds = %else440
  %self445 = load i64, ptr %self, align 8, !dbg !240, !tbaa !5
  %call446 = call i64 @Parser.advance(i64 %self445), !dbg !240
  %s = alloca i64, align 8, !dbg !241
  %transport447 = load i64, ptr %transport, align 8, !dbg !241, !tbaa !5
  %call448 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %transport447), !dbg !241
  store i64 %call448, ptr %s, align 8, !dbg !241, !tbaa !5
    #dbg_declare(ptr %s, !131, !DIExpression(), !242)
  %s449 = load i64, ptr %s, align 8, !dbg !243, !tbaa !5
  %call450 = call i64 @__vela_string_concat(i64 %s449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !243
  store i64 %call450, ptr %s, align 8, !dbg !243, !tbaa !5
  %s451 = load i64, ptr %s, align 8, !dbg !244, !tbaa !5
  %pool452 = load i64, ptr %pool, align 8, !dbg !244, !tbaa !5
  %call453 = call i64 @__iso_int_to_str(i64 %pool452), !dbg !244
  %call454 = call i64 @__vela_string_concat(i64 %s451, i64 %call453), !dbg !244
  store i64 %call454, ptr %s, align 8, !dbg !244, !tbaa !5
  %s455 = load i64, ptr %s, align 8, !dbg !245, !tbaa !5
  %call456 = call i64 @__vela_string_concat(i64 %s455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !245
  store i64 %call456, ptr %s, align 8, !dbg !245, !tbaa !5
  %s457 = load i64, ptr %s, align 8, !dbg !246, !tbaa !5
  %restart458 = load i64, ptr %restart, align 8, !dbg !246, !tbaa !5
  %call459 = call i64 @__iso_bool_to_str(i64 %restart458), !dbg !246
  %call460 = call i64 @__vela_string_concat(i64 %s457, i64 %call459), !dbg !246
  store i64 %call460, ptr %s, align 8, !dbg !246, !tbaa !5
  %s461 = load i64, ptr %s, align 8, !dbg !247, !tbaa !5
  %call462 = call i64 @__vela_string_concat(i64 %s461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !247
  store i64 %call462, ptr %s, align 8, !dbg !247, !tbaa !5
  %s463 = load i64, ptr %s, align 8, !dbg !248, !tbaa !5
  %timeout_ms464 = load i64, ptr %timeout_ms, align 8, !dbg !248, !tbaa !5
  %call465 = call i64 @__iso_int_to_str(i64 %timeout_ms464), !dbg !248
  %call466 = call i64 @__vela_string_concat(i64 %s463, i64 %call465), !dbg !248
  store i64 %call466, ptr %s, align 8, !dbg !248, !tbaa !5
  %s467 = load i64, ptr %s, align 8, !dbg !249, !tbaa !5
  %call468 = call i64 @__vela_string_concat(i64 %s467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !249
  store i64 %call468, ptr %s, align 8, !dbg !249, !tbaa !5
  %s469 = load i64, ptr %s, align 8, !dbg !250, !tbaa !5
  %max_mem470 = load i64, ptr %max_mem, align 8, !dbg !250, !tbaa !5
  %call471 = call i64 @__iso_int_to_str(i64 %max_mem470), !dbg !250
  %call472 = call i64 @__vela_string_concat(i64 %s469, i64 %call471), !dbg !250
  store i64 %call472, ptr %s, align 8, !dbg !250, !tbaa !5
  %s473 = load i64, ptr %s, align 8, !dbg !251, !tbaa !5
  ret i64 %s473, !dbg !251
}

declare i64 @Parser.check(i64, i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.at_end(i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.parse_string_content(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl_isolated.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__iso_bool_to_str", linkageName: "__iso_bool_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 43, column: 12, scope: !2)
!10 = !DILocation(line: 44, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "__iso_int_to_str", linkageName: "__iso_int_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !15, !16, !17}
!13 = !DILocalVariable(name: "out", scope: !11, file: !1, line: 53, type: !14)
!14 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!15 = !DILocalVariable(name: "rem", scope: !11, file: !1, line: 54, type: !14)
!16 = !DILocalVariable(name: "d", scope: !11, file: !1, line: 56, type: !14)
!17 = !DILocalVariable(name: "ch", scope: !11, file: !1, line: 57, type: !14)
!18 = !DILocation(line: 51, column: 17, scope: !11)
!19 = !DILocation(line: 53, column: 5, scope: !11)
!20 = !DILocation(line: 53, scope: !11)
!21 = !DILocation(line: 54, column: 5, scope: !11)
!22 = !DILocation(line: 54, scope: !11)
!23 = !DILocation(line: 55, column: 5, scope: !11)
!24 = !DILocation(line: 56, column: 9, scope: !11)
!25 = !DILocation(line: 56, scope: !11)
!26 = !DILocation(line: 57, column: 9, scope: !11)
!27 = !DILocation(line: 57, scope: !11)
!28 = !DILocation(line: 58, column: 13, scope: !11)
!29 = !DILocation(line: 59, column: 13, scope: !11)
!30 = !DILocation(line: 61, column: 5, scope: !11)
!31 = distinct !DISubprogram(name: "digit_char", linkageName: "digit_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 65, column: 17, scope: !31)
!33 = !DILocation(line: 66, column: 17, scope: !31)
!34 = !DILocation(line: 67, column: 17, scope: !31)
!35 = !DILocation(line: 68, column: 17, scope: !31)
!36 = !DILocation(line: 69, column: 17, scope: !31)
!37 = !DILocation(line: 70, column: 17, scope: !31)
!38 = !DILocation(line: 71, column: 17, scope: !31)
!39 = !DILocation(line: 72, column: 17, scope: !31)
!40 = !DILocation(line: 73, column: 17, scope: !31)
!41 = !DILocation(line: 74, column: 5, scope: !31)
!42 = distinct !DISubprogram(name: "__iso_parse_u64", linkageName: "__iso_parse_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55}
!44 = !DILocalVariable(name: "val", scope: !42, file: !1, line: 86, type: !14)
!45 = !DILocalVariable(name: "idx", scope: !42, file: !1, line: 87, type: !14)
!46 = !DILocalVariable(name: "ok", scope: !42, file: !1, line: 88, type: !14)
!47 = !DILocalVariable(name: "digits_seen", scope: !42, file: !1, line: 89, type: !14)
!48 = !DILocalVariable(name: "n", scope: !42, file: !1, line: 90, type: !14)
!49 = !DILocalVariable(name: "base", scope: !42, file: !1, line: 92, type: !14)
!50 = !DILocalVariable(name: "p", scope: !42, file: !1, line: 94, type: !14)
!51 = !DILocalVariable(name: "c", scope: !42, file: !1, line: 105, type: !14)
!52 = !DILocalVariable(name: "digit", scope: !42, file: !1, line: 110, type: !14)
!53 = !DILocalVariable(name: "is_digit", scope: !42, file: !1, line: 111, type: !14)
!54 = !DILocalVariable(name: "multiplied", scope: !42, file: !1, line: 138, type: !14)
!55 = !DILocalVariable(name: "next", scope: !42, file: !1, line: 143, type: !14)
!56 = !DILocation(line: 86, column: 5, scope: !42)
!57 = !DILocation(line: 86, scope: !42)
!58 = !DILocation(line: 87, column: 5, scope: !42)
!59 = !DILocation(line: 87, scope: !42)
!60 = !DILocation(line: 88, column: 5, scope: !42)
!61 = !DILocation(line: 88, scope: !42)
!62 = !DILocation(line: 89, column: 5, scope: !42)
!63 = !DILocation(line: 89, scope: !42)
!64 = !DILocation(line: 90, column: 5, scope: !42)
!65 = !DILocation(line: 90, scope: !42)
!66 = !DILocation(line: 92, column: 5, scope: !42)
!67 = !DILocation(line: 92, scope: !42)
!68 = !DILocation(line: 94, column: 9, scope: !42)
!69 = !DILocation(line: 94, scope: !42)
!70 = !DILocation(line: 100, column: 17, scope: !42)
!71 = !DILocation(line: 104, column: 5, scope: !42)
!72 = !DILocation(line: 96, column: 18, scope: !42)
!73 = !DILocation(line: 97, column: 17, scope: !42)
!74 = !DILocation(line: 99, column: 18, scope: !42)
!75 = !DILocation(line: 105, column: 9, scope: !42)
!76 = !DILocation(line: 105, scope: !42)
!77 = !DILocation(line: 150, column: 17, scope: !42)
!78 = !DILocation(line: 108, column: 17, scope: !42)
!79 = !DILocation(line: 110, column: 13, scope: !42)
!80 = !DILocation(line: 110, scope: !42)
!81 = !DILocation(line: 111, column: 13, scope: !42)
!82 = !DILocation(line: 111, scope: !42)
!83 = !DILocation(line: 121, column: 30, scope: !42)
!84 = !DILocation(line: 131, column: 30, scope: !42)
!85 = !DILocation(line: 114, column: 27, scope: !42)
!86 = !DILocation(line: 115, column: 30, scope: !42)
!87 = !DILocation(line: 117, column: 27, scope: !42)
!88 = !DILocation(line: 118, column: 30, scope: !42)
!89 = !DILocation(line: 120, column: 27, scope: !42)
!90 = !DILocation(line: 126, column: 30, scope: !42)
!91 = !DILocation(line: 125, column: 27, scope: !42)
!92 = !DILocation(line: 130, column: 27, scope: !42)
!93 = !DILocation(line: 135, column: 20, scope: !42)
!94 = !DILocation(line: 136, column: 17, scope: !42)
!95 = !DILocation(line: 138, column: 13, scope: !42)
!96 = !DILocation(line: 138, scope: !42)
!97 = !DILocation(line: 140, column: 20, scope: !42)
!98 = !DILocation(line: 141, column: 17, scope: !42)
!99 = !DILocation(line: 143, column: 13, scope: !42)
!100 = !DILocation(line: 143, scope: !42)
!101 = !DILocation(line: 145, column: 20, scope: !42)
!102 = !DILocation(line: 146, column: 17, scope: !42)
!103 = !DILocation(line: 148, column: 17, scope: !42)
!104 = !DILocation(line: 149, column: 25, scope: !42)
!105 = !DILocation(line: 155, column: 12, scope: !42)
!106 = !DILocation(line: 158, column: 5, scope: !42)
!107 = distinct !DISubprogram(name: "Parser.parse_isolated_annotation_args", linkageName: "Parser.parse_isolated_annotation_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131}
!109 = !DILocalVariable(name: "transport", scope: !107, file: !1, line: 177, type: !14)
!110 = !DILocalVariable(name: "pool", scope: !107, file: !1, line: 178, type: !14)
!111 = !DILocalVariable(name: "restart", scope: !107, file: !1, line: 179, type: !14)
!112 = !DILocalVariable(name: "timeout_ms", scope: !107, file: !1, line: 180, type: !14)
!113 = !DILocalVariable(name: "max_mem", scope: !107, file: !1, line: 181, type: !14)
!114 = !DILocalVariable(name: "seen_transport", scope: !107, file: !1, line: 183, type: !14)
!115 = !DILocalVariable(name: "seen_pool", scope: !107, file: !1, line: 184, type: !14)
!116 = !DILocalVariable(name: "seen_restart", scope: !107, file: !1, line: 185, type: !14)
!117 = !DILocalVariable(name: "seen_timeout", scope: !107, file: !1, line: 186, type: !14)
!118 = !DILocalVariable(name: "seen_max_mem", scope: !107, file: !1, line: 187, type: !14)
!119 = !DILocalVariable(name: "had_error", scope: !107, file: !1, line: 189, type: !14)
!120 = !DILocalVariable(name: "first", scope: !107, file: !1, line: 190, type: !14)
!121 = !DILocalVariable(name: "iters", scope: !107, file: !1, line: 191, type: !14)
!122 = !DILocalVariable(name: "key_pos", scope: !107, file: !1, line: 220, type: !14)
!123 = !DILocalVariable(name: "key", scope: !107, file: !1, line: 221, type: !14)
!124 = !DILocalVariable(name: "lit", scope: !107, file: !1, line: 269, type: !14)
!125 = !DILocalVariable(name: "pool_res", scope: !107, file: !1, line: 270, type: !14)
!126 = !DILocalVariable(name: "lit", scope: !107, file: !1, line: 312, type: !14)
!127 = !DILocalVariable(name: "timeout_res", scope: !107, file: !1, line: 313, type: !14)
!128 = !DILocalVariable(name: "lit", scope: !107, file: !1, line: 337, type: !14)
!129 = !DILocalVariable(name: "max_mem_res", scope: !107, file: !1, line: 338, type: !14)
!130 = !DILocalVariable(name: "skip", scope: !107, file: !1, line: 360, type: !14)
!131 = !DILocalVariable(name: "s", scope: !107, file: !1, line: 376, type: !14)
!132 = !DILocation(line: 172, column: 13, scope: !107)
!133 = !DILocation(line: 177, column: 9, scope: !107)
!134 = !DILocation(line: 177, scope: !107)
!135 = !DILocation(line: 178, column: 9, scope: !107)
!136 = !DILocation(line: 178, scope: !107)
!137 = !DILocation(line: 179, column: 9, scope: !107)
!138 = !DILocation(line: 179, scope: !107)
!139 = !DILocation(line: 180, column: 9, scope: !107)
!140 = !DILocation(line: 180, scope: !107)
!141 = !DILocation(line: 181, column: 9, scope: !107)
!142 = !DILocation(line: 181, scope: !107)
!143 = !DILocation(line: 183, column: 9, scope: !107)
!144 = !DILocation(line: 183, scope: !107)
!145 = !DILocation(line: 184, column: 9, scope: !107)
!146 = !DILocation(line: 184, scope: !107)
!147 = !DILocation(line: 185, column: 9, scope: !107)
!148 = !DILocation(line: 185, scope: !107)
!149 = !DILocation(line: 186, column: 9, scope: !107)
!150 = !DILocation(line: 186, scope: !107)
!151 = !DILocation(line: 187, column: 9, scope: !107)
!152 = !DILocation(line: 187, scope: !107)
!153 = !DILocation(line: 189, column: 9, scope: !107)
!154 = !DILocation(line: 189, scope: !107)
!155 = !DILocation(line: 190, column: 9, scope: !107)
!156 = !DILocation(line: 190, scope: !107)
!157 = !DILocation(line: 191, column: 9, scope: !107)
!158 = !DILocation(line: 191, scope: !107)
!159 = !DILocation(line: 193, column: 9, scope: !107)
!160 = !DILocation(line: 353, column: 17, scope: !107)
!161 = !DILocation(line: 196, column: 27, scope: !107)
!162 = !DILocation(line: 197, column: 17, scope: !107)
!163 = !DILocation(line: 199, column: 19, scope: !107)
!164 = !DILocation(line: 201, column: 47, scope: !107)
!165 = !DILocation(line: 211, column: 51, scope: !107)
!166 = !DILocation(line: 213, column: 19, scope: !107)
!167 = !DILocation(line: 206, column: 31, scope: !107)
!168 = !DILocation(line: 207, column: 21, scope: !107)
!169 = !DILocation(line: 217, column: 27, scope: !107)
!170 = !DILocation(line: 218, column: 17, scope: !107)
!171 = !DILocation(line: 220, column: 13, scope: !107)
!172 = !DILocation(line: 220, scope: !107)
!173 = !DILocation(line: 221, column: 13, scope: !107)
!174 = !DILocation(line: 221, scope: !107)
!175 = !DILocation(line: 232, column: 17, scope: !107)
!176 = !DILocation(line: 231, column: 27, scope: !107)
!177 = !DILocation(line: 255, column: 21, scope: !107)
!178 = !DILocation(line: 238, column: 31, scope: !107)
!179 = !DILocation(line: 239, column: 21, scope: !107)
!180 = !DILocation(line: 241, column: 32, scope: !107)
!181 = !DILocation(line: 244, column: 31, scope: !107)
!182 = !DILocation(line: 245, column: 21, scope: !107)
!183 = !DILocation(line: 247, column: 27, scope: !107)
!184 = !DILocation(line: 254, column: 31, scope: !107)
!185 = !DILocation(line: 280, column: 21, scope: !107)
!186 = !DILocation(line: 260, column: 31, scope: !107)
!187 = !DILocation(line: 261, column: 21, scope: !107)
!188 = !DILocation(line: 263, column: 27, scope: !107)
!189 = !DILocation(line: 266, column: 31, scope: !107)
!190 = !DILocation(line: 267, column: 21, scope: !107)
!191 = !DILocation(line: 269, column: 17, scope: !107)
!192 = !DILocation(line: 269, scope: !107)
!193 = !DILocation(line: 270, column: 17, scope: !107)
!194 = !DILocation(line: 270, scope: !107)
!195 = !DILocation(line: 273, column: 31, scope: !107)
!196 = !DILocation(line: 274, column: 21, scope: !107)
!197 = !DILocation(line: 276, column: 22, scope: !107)
!198 = !DILocation(line: 279, column: 31, scope: !107)
!199 = !DILocation(line: 298, column: 21, scope: !107)
!200 = !DILocation(line: 285, column: 31, scope: !107)
!201 = !DILocation(line: 286, column: 21, scope: !107)
!202 = !DILocation(line: 288, column: 30, scope: !107)
!203 = !DILocation(line: 290, column: 29, scope: !107)
!204 = !DILocation(line: 293, column: 29, scope: !107)
!205 = !DILocation(line: 297, column: 31, scope: !107)
!206 = !DILocation(line: 323, column: 21, scope: !107)
!207 = !DILocation(line: 303, column: 31, scope: !107)
!208 = !DILocation(line: 304, column: 21, scope: !107)
!209 = !DILocation(line: 306, column: 30, scope: !107)
!210 = !DILocation(line: 309, column: 31, scope: !107)
!211 = !DILocation(line: 310, column: 21, scope: !107)
!212 = !DILocation(line: 312, column: 17, scope: !107)
!213 = !DILocation(line: 312, scope: !107)
!214 = !DILocation(line: 313, column: 17, scope: !107)
!215 = !DILocation(line: 313, scope: !107)
!216 = !DILocation(line: 316, column: 31, scope: !107)
!217 = !DILocation(line: 317, column: 21, scope: !107)
!218 = !DILocation(line: 319, column: 28, scope: !107)
!219 = !DILocation(line: 322, column: 31, scope: !107)
!220 = !DILocation(line: 348, column: 21, scope: !107)
!221 = !DILocation(line: 352, column: 27, scope: !107)
!222 = !DILocation(line: 328, column: 31, scope: !107)
!223 = !DILocation(line: 329, column: 21, scope: !107)
!224 = !DILocation(line: 331, column: 30, scope: !107)
!225 = !DILocation(line: 334, column: 31, scope: !107)
!226 = !DILocation(line: 335, column: 21, scope: !107)
!227 = !DILocation(line: 337, column: 17, scope: !107)
!228 = !DILocation(line: 337, scope: !107)
!229 = !DILocation(line: 338, column: 17, scope: !107)
!230 = !DILocation(line: 338, scope: !107)
!231 = !DILocation(line: 341, column: 31, scope: !107)
!232 = !DILocation(line: 342, column: 21, scope: !107)
!233 = !DILocation(line: 344, column: 25, scope: !107)
!234 = !DILocation(line: 347, column: 31, scope: !107)
!235 = !DILocation(line: 360, column: 13, scope: !107)
!236 = !DILocation(line: 360, scope: !107)
!237 = !DILocation(line: 361, column: 13, scope: !107)
!238 = !DILocation(line: 366, column: 13, scope: !107)
!239 = !DILocation(line: 363, column: 22, scope: !107)
!240 = !DILocation(line: 371, column: 13, scope: !107)
!241 = !DILocation(line: 376, column: 9, scope: !107)
!242 = !DILocation(line: 376, scope: !107)
!243 = !DILocation(line: 377, column: 11, scope: !107)
!244 = !DILocation(line: 378, column: 11, scope: !107)
!245 = !DILocation(line: 379, column: 11, scope: !107)
!246 = !DILocation(line: 380, column: 11, scope: !107)
!247 = !DILocation(line: 381, column: 11, scope: !107)
!248 = !DILocation(line: 382, column: 11, scope: !107)
!249 = !DILocation(line: 383, column: 11, scope: !107)
!250 = !DILocation(line: 384, column: 11, scope: !107)
!251 = !DILocation(line: 385, column: 9, scope: !107)
