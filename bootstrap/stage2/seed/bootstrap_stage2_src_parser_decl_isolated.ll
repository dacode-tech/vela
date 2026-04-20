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

declare i64 @str_eq(ptr, ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @IsoParsedU64.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @IsoParsedU64.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsoParsedU64.__field_get_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %val = load i64, ptr %f.ptr, align 8
  ret i64 %val
}

define i64 @IsoParsedU64.__field_set_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal ptr @__iso_bool_to_str(i1 %0) !dbg !2 {
entry:
  %b = alloca i64, align 8
  %p.nat = zext i1 %0 to i64
  store i64 %p.nat, ptr %b, align 8
  %b1 = load i64, ptr %b, align 8
  %cond = trunc i64 %b1 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !6
}

define internal ptr @__iso_int_to_str(i64 %0) !dbg !7 {
entry:
  %n = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %n, align 8, !dbg !6
  %n1 = load i64, ptr %n, align 8, !dbg !6
  %eq = icmp eq i64 %n1, 0, !dbg !6
  %eq.i64 = zext i1 %eq to i64, !dbg !6
  %cond = trunc i64 %eq.i64 to i1, !dbg !6
  br i1 %cond, label %then, label %else, !dbg !6

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %out = alloca ptr, align 8, !dbg !15
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !15
    #dbg_declare(ptr %out, !9, !DIExpression(), !16)
  %rem = alloca i64, align 8, !dbg !17
  %n2 = load i64, ptr %n, align 8, !dbg !17
  store i64 %n2, ptr %rem, align 8, !dbg !17
    #dbg_declare(ptr %rem, !11, !DIExpression(), !18)
  br label %while.cond, !dbg !19

while.cond:                                       ; preds = %while.body, %merge
  %rem3 = load i64, ptr %rem, align 8, !dbg !19
  %gt = icmp sgt i64 %rem3, 0, !dbg !19
  %gt.i64 = zext i1 %gt to i64, !dbg !19
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !19
  br i1 %cond4, label %while.body, label %while.end, !dbg !19

while.body:                                       ; preds = %while.cond
  %rem5 = load i64, ptr %rem, align 8, !dbg !20
  %rem6 = srem i64 %rem5, 10, !dbg !20
  %d = alloca i64, align 8, !dbg !20
  store i64 %rem6, ptr %d, align 8, !dbg !20
    #dbg_declare(ptr %d, !12, !DIExpression(), !21)
  %call = call ptr @digit_char(i64 %rem6), !dbg !22
  %r.nat = ptrtoint ptr %call to i64, !dbg !22
  %ch = alloca i64, align 8, !dbg !22
  store i64 %r.nat, ptr %ch, align 8, !dbg !22
    #dbg_declare(ptr %ch, !13, !DIExpression(), !23)
  %out7 = load ptr, ptr %out, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %out7 to i64, !dbg !24
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !24
  %a.ptr8 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %call9 = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr8), !dbg !24
  %r.nat10 = ptrtoint ptr %call9 to i64, !dbg !24
  store i64 %r.nat10, ptr %out, align 8, !dbg !24
  %rem11 = load i64, ptr %rem, align 8, !dbg !25
  %div = sdiv i64 %rem11, 10, !dbg !25
  store i64 %div, ptr %rem, align 8, !dbg !25
  br label %while.cond, !dbg !25

while.end:                                        ; preds = %while.cond
  %out12 = load ptr, ptr %out, align 8, !dbg !26
  %v.i6413 = ptrtoint ptr %out12 to i64, !dbg !26
  %ret.ptr = inttoptr i64 %v.i6413 to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26
}

define internal ptr @digit_char(i64 %0) !dbg !27 {
entry:
  %d = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %d, align 8, !dbg !26
  %d1 = load i64, ptr %d, align 8, !dbg !26
  %eq = icmp eq i64 %d1, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %d2 = load i64, ptr %d, align 8, !dbg !28
  %eq3 = icmp eq i64 %d2, 1, !dbg !28
  %eq.i644 = zext i1 %eq3 to i64, !dbg !28
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !28
  br i1 %cond5, label %then6, label %else7, !dbg !28

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !29

else7:                                            ; preds = %merge
  br label %merge8, !dbg !29

merge8:                                           ; preds = %else7
  %d9 = load i64, ptr %d, align 8, !dbg !29
  %eq10 = icmp eq i64 %d9, 2, !dbg !29
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !29
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !29
  br i1 %cond12, label %then13, label %else14, !dbg !29

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !30

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !30

merge15:                                          ; preds = %else14
  %d16 = load i64, ptr %d, align 8, !dbg !30
  %eq17 = icmp eq i64 %d16, 3, !dbg !30
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !30
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !30
  br i1 %cond19, label %then20, label %else21, !dbg !30

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !31

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !31

merge22:                                          ; preds = %else21
  %d23 = load i64, ptr %d, align 8, !dbg !31
  %eq24 = icmp eq i64 %d23, 4, !dbg !31
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !31
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !31
  br i1 %cond26, label %then27, label %else28, !dbg !31

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !32

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !32

merge29:                                          ; preds = %else28
  %d30 = load i64, ptr %d, align 8, !dbg !32
  %eq31 = icmp eq i64 %d30, 5, !dbg !32
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !32
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !32
  br i1 %cond33, label %then34, label %else35, !dbg !32

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !33

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !33

merge36:                                          ; preds = %else35
  %d37 = load i64, ptr %d, align 8, !dbg !33
  %eq38 = icmp eq i64 %d37, 6, !dbg !33
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !33
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !33
  br i1 %cond40, label %then41, label %else42, !dbg !33

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !34

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !34

merge43:                                          ; preds = %else42
  %d44 = load i64, ptr %d, align 8, !dbg !34
  %eq45 = icmp eq i64 %d44, 7, !dbg !34
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !34
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !34
  br i1 %cond47, label %then48, label %else49, !dbg !34

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !35

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !35

merge50:                                          ; preds = %else49
  %d51 = load i64, ptr %d, align 8, !dbg !35
  %eq52 = icmp eq i64 %d51, 8, !dbg !35
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !35
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !35
  br i1 %cond54, label %then55, label %else56, !dbg !35

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !36

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !36

merge57:                                          ; preds = %else56
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !37
}

define internal ptr @__iso_parse_u64(ptr %0) !dbg !38 {
entry:
  %lit = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %lit, align 8, !dbg !37
  %val = alloca i64, align 8, !dbg !52
  store i64 0, ptr %val, align 8, !dbg !52
    #dbg_declare(ptr %val, !40, !DIExpression(), !53)
  %idx = alloca i64, align 8, !dbg !54
  store i64 0, ptr %idx, align 8, !dbg !54
    #dbg_declare(ptr %idx, !41, !DIExpression(), !55)
  %ok = alloca i64, align 8, !dbg !56
  store i64 1, ptr %ok, align 8, !dbg !56
    #dbg_declare(ptr %ok, !42, !DIExpression(), !57)
  %digits_seen = alloca i64, align 8, !dbg !58
  store i64 0, ptr %digits_seen, align 8, !dbg !58
    #dbg_declare(ptr %digits_seen, !43, !DIExpression(), !59)
  %lit1 = load ptr, ptr %lit, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %lit1 to i64, !dbg !60
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !60
  %call = call i64 @strlen(ptr %a.ptr), !dbg !60
  %n = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %n, align 8, !dbg !60
    #dbg_declare(ptr %n, !44, !DIExpression(), !61)
  %base = alloca i64, align 8, !dbg !62
  store i64 10, ptr %base, align 8, !dbg !62
    #dbg_declare(ptr %base, !45, !DIExpression(), !63)
  %ge = icmp sge i64 %call, 2, !dbg !62
  %ge.i64 = zext i1 %ge to i64, !dbg !62
  %and.l = trunc i64 %ge.i64 to i1, !dbg !62
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !62

and.rhs:                                          ; preds = %entry
  %lit2 = load ptr, ptr %lit, align 8, !dbg !62
  %v.i643 = ptrtoint ptr %lit2 to i64, !dbg !62
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !62
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !62
  %eq = icmp eq i64 %call5, 48, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %and.r = trunc i64 %eq.i64 to i1, !dbg !62
  br label %and.merge, !dbg !62

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !62
  %cond = trunc i64 %and to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %and.merge
  %lit6 = load ptr, ptr %lit, align 8, !dbg !64
  %v.i647 = ptrtoint ptr %lit6 to i64, !dbg !64
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !64
  %call9 = call i64 @byte_at(ptr %a.ptr8, i64 1), !dbg !64
  %p = alloca i64, align 8, !dbg !64
  store i64 %call9, ptr %p, align 8, !dbg !64
    #dbg_declare(ptr %p, !46, !DIExpression(), !65)
  %eq10 = icmp eq i64 %call9, 120, !dbg !64
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !64
  %or.l = trunc i64 %eq.i6411 to i1, !dbg !64
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !64

else:                                             ; preds = %and.merge
  br label %merge, !dbg !66

merge:                                            ; preds = %else, %merge17
  %ifval31 = phi i64 [ %ifval30, %merge17 ], [ 0, %else ], !dbg !66
  br label %while.cond, !dbg !67

or.rhs:                                           ; preds = %then
  %eq12 = icmp eq i64 %call9, 88, !dbg !64
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !64
  br label %or.merge, !dbg !64

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %eq.i6413, %or.rhs ], !dbg !64
  %cond14 = trunc i64 %or to i1, !dbg !64
  br i1 %cond14, label %then15, label %else16, !dbg !64

then15:                                           ; preds = %or.merge
  store i64 16, ptr %base, align 8, !dbg !68
  store i64 2, ptr %idx, align 8, !dbg !69
  br label %merge17, !dbg !69

else16:                                           ; preds = %or.merge
  %eq18 = icmp eq i64 %call9, 98, !dbg !69
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !69
  %or.l20 = trunc i64 %eq.i6419 to i1, !dbg !69
  br i1 %or.l20, label %or.merge22, label %or.rhs21, !dbg !69

merge17:                                          ; preds = %merge29, %then15
  %ifval30 = phi i64 [ 2, %then15 ], [ %ifval, %merge29 ], !dbg !66
  br label %merge, !dbg !66

or.rhs21:                                         ; preds = %else16
  %eq23 = icmp eq i64 %call9, 66, !dbg !69
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !69
  br label %or.merge22, !dbg !69

or.merge22:                                       ; preds = %or.rhs21, %else16
  %or25 = phi i64 [ 1, %else16 ], [ %eq.i6424, %or.rhs21 ], !dbg !69
  %cond26 = trunc i64 %or25 to i1, !dbg !69
  br i1 %cond26, label %then27, label %else28, !dbg !69

then27:                                           ; preds = %or.merge22
  store i64 2, ptr %base, align 8, !dbg !70
  store i64 2, ptr %idx, align 8, !dbg !66
  br label %merge29, !dbg !66

else28:                                           ; preds = %or.merge22
  br label %merge29, !dbg !66

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ 2, %then27 ], [ 0, %else28 ], !dbg !66
  br label %merge17, !dbg !66

while.cond:                                       ; preds = %merge44, %merge
  %idx32 = load i64, ptr %idx, align 8, !dbg !67
  %lt = icmp slt i64 %idx32, %call, !dbg !67
  %lt.i64 = zext i1 %lt to i64, !dbg !67
  %cond33 = trunc i64 %lt.i64 to i1, !dbg !67
  br i1 %cond33, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %lit34 = load ptr, ptr %lit, align 8, !dbg !71
  %v.i6435 = ptrtoint ptr %lit34 to i64, !dbg !71
  %idx36 = load i64, ptr %idx, align 8, !dbg !71
  %a.ptr37 = inttoptr i64 %v.i6435 to ptr, !dbg !71
  %call38 = call i64 @byte_at(ptr %a.ptr37, i64 %idx36), !dbg !71
  %c = alloca i64, align 8, !dbg !71
  store i64 %call38, ptr %c, align 8, !dbg !71
    #dbg_declare(ptr %c, !47, !DIExpression(), !72)
  %eq39 = icmp eq i64 %call38, 95, !dbg !71
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !71
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !71
  br i1 %cond41, label %then42, label %else43, !dbg !71

while.end:                                        ; preds = %then156, %then146, %then137, %while.cond
  %digits_seen164 = load i64, ptr %digits_seen, align 8, !dbg !73
  %eq165 = icmp eq i64 %digits_seen164, 0, !dbg !73
  %eq.i64166 = zext i1 %eq165 to i64, !dbg !73
  %cond167 = trunc i64 %eq.i64166 to i1, !dbg !73
  br i1 %cond167, label %then168, label %else169, !dbg !73

then42:                                           ; preds = %while.body
  %idx45 = load i64, ptr %idx, align 8, !dbg !74
  %add = add i64 %idx45, 1, !dbg !74
  store i64 %add, ptr %idx, align 8, !dbg !74
  br label %merge44, !dbg !74

else43:                                           ; preds = %while.body
  %digit = alloca i64, align 8, !dbg !75
  store i64 0, ptr %digit, align 8, !dbg !75
    #dbg_declare(ptr %digit, !48, !DIExpression(), !76)
  %is_digit = alloca i64, align 8, !dbg !77
  store i64 0, ptr %is_digit, align 8, !dbg !77
    #dbg_declare(ptr %is_digit, !49, !DIExpression(), !78)
  %base46 = load i64, ptr %base, align 8, !dbg !77
  %eq47 = icmp eq i64 %base46, 16, !dbg !77
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !77
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !77
  br i1 %cond49, label %then50, label %else51, !dbg !77

merge44:                                          ; preds = %merge158, %then42
  %ifval163 = phi i64 [ %add, %then42 ], [ %add162, %merge158 ], !dbg !73
  br label %while.cond, !dbg !73

then50:                                           ; preds = %else43
  %ge53 = icmp sge i64 %call38, 48, !dbg !77
  %ge.i6454 = zext i1 %ge53 to i64, !dbg !77
  %and.l55 = trunc i64 %ge.i6454 to i1, !dbg !77
  br i1 %and.l55, label %and.rhs56, label %and.merge57, !dbg !77

else51:                                           ; preds = %else43
  %base95 = load i64, ptr %base, align 8, !dbg !79
  %eq96 = icmp eq i64 %base95, 2, !dbg !79
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !79
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !79
  br i1 %cond98, label %then99, label %else100, !dbg !79

merge52:                                          ; preds = %merge101, %merge63
  %ifval132 = phi i64 [ %ifval94, %merge63 ], [ %ifval131, %merge101 ], !dbg !80
  %is_digit133 = load i64, ptr %is_digit, align 8, !dbg !80
  %eq134 = icmp eq i64 %is_digit133, 0, !dbg !80
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !80
  %cond136 = trunc i64 %eq.i64135 to i1, !dbg !80
  br i1 %cond136, label %then137, label %else138, !dbg !80

and.rhs56:                                        ; preds = %then50
  %le = icmp sle i64 %call38, 57, !dbg !77
  %le.i64 = zext i1 %le to i64, !dbg !77
  %and.r58 = trunc i64 %le.i64 to i1, !dbg !77
  br label %and.merge57, !dbg !77

and.merge57:                                      ; preds = %and.rhs56, %then50
  %and59 = phi i64 [ 0, %then50 ], [ %le.i64, %and.rhs56 ], !dbg !77
  %cond60 = trunc i64 %and59 to i1, !dbg !77
  br i1 %cond60, label %then61, label %else62, !dbg !77

then61:                                           ; preds = %and.merge57
  %sub = sub i64 %call38, 48, !dbg !81
  store i64 %sub, ptr %digit, align 8, !dbg !81
  store i64 1, ptr %is_digit, align 8, !dbg !82
  br label %merge63, !dbg !82

else62:                                           ; preds = %and.merge57
  %ge64 = icmp sge i64 %call38, 97, !dbg !82
  %ge.i6465 = zext i1 %ge64 to i64, !dbg !82
  %and.l66 = trunc i64 %ge.i6465 to i1, !dbg !82
  br i1 %and.l66, label %and.rhs67, label %and.merge68, !dbg !82

merge63:                                          ; preds = %merge76, %then61
  %ifval94 = phi i64 [ 1, %then61 ], [ %ifval93, %merge76 ], !dbg !79
  br label %merge52, !dbg !79

and.rhs67:                                        ; preds = %else62
  %le69 = icmp sle i64 %call38, 102, !dbg !82
  %le.i6470 = zext i1 %le69 to i64, !dbg !82
  %and.r71 = trunc i64 %le.i6470 to i1, !dbg !82
  br label %and.merge68, !dbg !82

and.merge68:                                      ; preds = %and.rhs67, %else62
  %and72 = phi i64 [ 0, %else62 ], [ %le.i6470, %and.rhs67 ], !dbg !82
  %cond73 = trunc i64 %and72 to i1, !dbg !82
  br i1 %cond73, label %then74, label %else75, !dbg !82

then74:                                           ; preds = %and.merge68
  %sub77 = sub i64 %call38, 87, !dbg !83
  store i64 %sub77, ptr %digit, align 8, !dbg !83
  store i64 1, ptr %is_digit, align 8, !dbg !84
  br label %merge76, !dbg !84

else75:                                           ; preds = %and.merge68
  %ge78 = icmp sge i64 %call38, 65, !dbg !84
  %ge.i6479 = zext i1 %ge78 to i64, !dbg !84
  %and.l80 = trunc i64 %ge.i6479 to i1, !dbg !84
  br i1 %and.l80, label %and.rhs81, label %and.merge82, !dbg !84

merge76:                                          ; preds = %merge90, %then74
  %ifval93 = phi i64 [ 1, %then74 ], [ %ifval92, %merge90 ], !dbg !79
  br label %merge63, !dbg !79

and.rhs81:                                        ; preds = %else75
  %le83 = icmp sle i64 %call38, 70, !dbg !84
  %le.i6484 = zext i1 %le83 to i64, !dbg !84
  %and.r85 = trunc i64 %le.i6484 to i1, !dbg !84
  br label %and.merge82, !dbg !84

and.merge82:                                      ; preds = %and.rhs81, %else75
  %and86 = phi i64 [ 0, %else75 ], [ %le.i6484, %and.rhs81 ], !dbg !84
  %cond87 = trunc i64 %and86 to i1, !dbg !84
  br i1 %cond87, label %then88, label %else89, !dbg !84

then88:                                           ; preds = %and.merge82
  %sub91 = sub i64 %call38, 55, !dbg !85
  store i64 %sub91, ptr %digit, align 8, !dbg !85
  store i64 1, ptr %is_digit, align 8, !dbg !79
  br label %merge90, !dbg !79

else89:                                           ; preds = %and.merge82
  br label %merge90, !dbg !79

merge90:                                          ; preds = %else89, %then88
  %ifval92 = phi i64 [ 1, %then88 ], [ 0, %else89 ], !dbg !79
  br label %merge76, !dbg !79

then99:                                           ; preds = %else51
  %eq102 = icmp eq i64 %call38, 48, !dbg !79
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !79
  %or.l104 = trunc i64 %eq.i64103 to i1, !dbg !79
  br i1 %or.l104, label %or.merge106, label %or.rhs105, !dbg !79

else100:                                          ; preds = %else51
  %ge116 = icmp sge i64 %call38, 48, !dbg !86
  %ge.i64117 = zext i1 %ge116 to i64, !dbg !86
  %and.l118 = trunc i64 %ge.i64117 to i1, !dbg !86
  br i1 %and.l118, label %and.rhs119, label %and.merge120, !dbg !86

merge101:                                         ; preds = %merge128, %merge113
  %ifval131 = phi i64 [ %ifval115, %merge113 ], [ %ifval130, %merge128 ], !dbg !80
  br label %merge52, !dbg !80

or.rhs105:                                        ; preds = %then99
  %eq107 = icmp eq i64 %call38, 49, !dbg !79
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !79
  br label %or.merge106, !dbg !79

or.merge106:                                      ; preds = %or.rhs105, %then99
  %or109 = phi i64 [ 1, %then99 ], [ %eq.i64108, %or.rhs105 ], !dbg !79
  %cond110 = trunc i64 %or109 to i1, !dbg !79
  br i1 %cond110, label %then111, label %else112, !dbg !79

then111:                                          ; preds = %or.merge106
  %sub114 = sub i64 %call38, 48, !dbg !87
  store i64 %sub114, ptr %digit, align 8, !dbg !87
  store i64 1, ptr %is_digit, align 8, !dbg !86
  br label %merge113, !dbg !86

else112:                                          ; preds = %or.merge106
  br label %merge113, !dbg !86

merge113:                                         ; preds = %else112, %then111
  %ifval115 = phi i64 [ 1, %then111 ], [ 0, %else112 ], !dbg !86
  br label %merge101, !dbg !86

and.rhs119:                                       ; preds = %else100
  %le121 = icmp sle i64 %call38, 57, !dbg !86
  %le.i64122 = zext i1 %le121 to i64, !dbg !86
  %and.r123 = trunc i64 %le.i64122 to i1, !dbg !86
  br label %and.merge120, !dbg !86

and.merge120:                                     ; preds = %and.rhs119, %else100
  %and124 = phi i64 [ 0, %else100 ], [ %le.i64122, %and.rhs119 ], !dbg !86
  %cond125 = trunc i64 %and124 to i1, !dbg !86
  br i1 %cond125, label %then126, label %else127, !dbg !86

then126:                                          ; preds = %and.merge120
  %sub129 = sub i64 %call38, 48, !dbg !88
  store i64 %sub129, ptr %digit, align 8, !dbg !88
  store i64 1, ptr %is_digit, align 8, !dbg !80
  br label %merge128, !dbg !80

else127:                                          ; preds = %and.merge120
  br label %merge128, !dbg !80

merge128:                                         ; preds = %else127, %then126
  %ifval130 = phi i64 [ 1, %then126 ], [ 0, %else127 ], !dbg !80
  br label %merge101, !dbg !80

then137:                                          ; preds = %merge52
  store i64 0, ptr %ok, align 8, !dbg !89
  br label %while.end, !dbg !90

else138:                                          ; preds = %merge52
  br label %merge139, !dbg !90

merge139:                                         ; preds = %else138, %post.break
  %ifval140 = phi i64 [ 0, %post.break ], [ 0, %else138 ], !dbg !90
  %val141 = load i64, ptr %val, align 8, !dbg !91
  %base142 = load i64, ptr %base, align 8, !dbg !91
  %mul = mul i64 %val141, %base142, !dbg !91
  %multiplied = alloca i64, align 8, !dbg !91
  store i64 %mul, ptr %multiplied, align 8, !dbg !91
    #dbg_declare(ptr %multiplied, !50, !DIExpression(), !92)
  %base143 = load i64, ptr %base, align 8, !dbg !91
  %div = sdiv i64 %mul, %base143, !dbg !91
  %val144 = load i64, ptr %val, align 8, !dbg !91
  %ne = icmp ne i64 %div, %val144, !dbg !91
  %ne.i64 = zext i1 %ne to i64, !dbg !91
  %cond145 = trunc i64 %ne.i64 to i1, !dbg !91
  br i1 %cond145, label %then146, label %else147, !dbg !91

post.break:                                       ; No predecessors!
  br label %merge139, !dbg !90

then146:                                          ; preds = %merge139
  store i64 0, ptr %ok, align 8, !dbg !93
  br label %while.end, !dbg !94

else147:                                          ; preds = %merge139
  br label %merge148, !dbg !94

merge148:                                         ; preds = %else147, %post.break149
  %ifval150 = phi i64 [ 0, %post.break149 ], [ 0, %else147 ], !dbg !94
  %digit151 = load i64, ptr %digit, align 8, !dbg !95
  %add152 = add i64 %mul, %digit151, !dbg !95
  %next = alloca i64, align 8, !dbg !95
  store i64 %add152, ptr %next, align 8, !dbg !95
    #dbg_declare(ptr %next, !51, !DIExpression(), !96)
  %lt153 = icmp slt i64 %add152, %mul, !dbg !95
  %lt.i64154 = zext i1 %lt153 to i64, !dbg !95
  %cond155 = trunc i64 %lt.i64154 to i1, !dbg !95
  br i1 %cond155, label %then156, label %else157, !dbg !95

post.break149:                                    ; No predecessors!
  br label %merge148, !dbg !94

then156:                                          ; preds = %merge148
  store i64 0, ptr %ok, align 8, !dbg !97
  br label %while.end, !dbg !98

else157:                                          ; preds = %merge148
  br label %merge158, !dbg !98

merge158:                                         ; preds = %else157, %post.break159
  %ifval160 = phi i64 [ 0, %post.break159 ], [ 0, %else157 ], !dbg !98
  store i64 %add152, ptr %val, align 8, !dbg !99
  store i64 1, ptr %digits_seen, align 8, !dbg !100
  %idx161 = load i64, ptr %idx, align 8, !dbg !73
  %add162 = add i64 %idx161, 1, !dbg !73
  store i64 %add162, ptr %idx, align 8, !dbg !73
  br label %merge44, !dbg !73

post.break159:                                    ; No predecessors!
  br label %merge158, !dbg !98

then168:                                          ; preds = %while.end
  store i64 0, ptr %ok, align 8, !dbg !101
  br label %merge170, !dbg !101

else169:                                          ; preds = %while.end
  br label %merge170, !dbg !101

merge170:                                         ; preds = %else169, %then168
  %ifval171 = phi i64 [ 0, %then168 ], [ 0, %else169 ], !dbg !101
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !102
  %ok172 = load i64, ptr %ok, align 8, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !102
  store i64 %ok172, ptr %field, align 8, !dbg !102
  %val173 = load i64, ptr %val, align 8, !dbg !102
  %field174 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !102
  store i64 %val173, ptr %field174, align 8, !dbg !102
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !102
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !102
  ret ptr %ret.ptr, !dbg !102
}

declare noalias ptr @malloc(i32)

define ptr @Parser.parse_isolated_annotation_args(ptr %0, i64 %1) !dbg !103 {
entry:
  %self = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %self, align 8, !dbg !102
  %at_pos = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %at_pos, align 8, !dbg !102
  %self1 = load i64, ptr %self, align 8, !dbg !102
  %etag = call i64 @TokenKind.LParen(), !dbg !102
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !102
  %eq = icmp eq i64 %call, 0, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !102
  %at_pos3 = load i64, ptr %at_pos, align 8, !dbg !102
  %call4 = call i64 @Parser.error(i64 %self2, i64 %at_pos3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !102
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !128
  %call6 = call i64 @Parser.advance(i64 %self5), !dbg !128
  %self7 = load i64, ptr %self, align 8, !dbg !128
  %call8 = call i64 @Parser.skip_newlines(i64 %self7), !dbg !128
  %transport = alloca ptr, align 8, !dbg !129
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %transport, align 8, !dbg !129
    #dbg_declare(ptr %transport, !105, !DIExpression(), !130)
  %pool = alloca i64, align 8, !dbg !131
  store i64 1, ptr %pool, align 8, !dbg !131
    #dbg_declare(ptr %pool, !106, !DIExpression(), !132)
  %restart = alloca i64, align 8, !dbg !133
  store i64 1, ptr %restart, align 8, !dbg !133
    #dbg_declare(ptr %restart, !107, !DIExpression(), !134)
  %timeout_ms = alloca i64, align 8, !dbg !135
  store i64 30000, ptr %timeout_ms, align 8, !dbg !135
    #dbg_declare(ptr %timeout_ms, !108, !DIExpression(), !136)
  %max_mem = alloca i64, align 8, !dbg !137
  store i64 268435456, ptr %max_mem, align 8, !dbg !137
    #dbg_declare(ptr %max_mem, !109, !DIExpression(), !138)
  %seen_transport = alloca i64, align 8, !dbg !139
  store i64 0, ptr %seen_transport, align 8, !dbg !139
    #dbg_declare(ptr %seen_transport, !110, !DIExpression(), !140)
  %seen_pool = alloca i64, align 8, !dbg !141
  store i64 0, ptr %seen_pool, align 8, !dbg !141
    #dbg_declare(ptr %seen_pool, !111, !DIExpression(), !142)
  %seen_restart = alloca i64, align 8, !dbg !143
  store i64 0, ptr %seen_restart, align 8, !dbg !143
    #dbg_declare(ptr %seen_restart, !112, !DIExpression(), !144)
  %seen_timeout = alloca i64, align 8, !dbg !145
  store i64 0, ptr %seen_timeout, align 8, !dbg !145
    #dbg_declare(ptr %seen_timeout, !113, !DIExpression(), !146)
  %seen_max_mem = alloca i64, align 8, !dbg !147
  store i64 0, ptr %seen_max_mem, align 8, !dbg !147
    #dbg_declare(ptr %seen_max_mem, !114, !DIExpression(), !148)
  %had_error = alloca i64, align 8, !dbg !149
  store i64 0, ptr %had_error, align 8, !dbg !149
    #dbg_declare(ptr %had_error, !115, !DIExpression(), !150)
  %first = alloca i64, align 8, !dbg !151
  store i64 1, ptr %first, align 8, !dbg !151
    #dbg_declare(ptr %first, !116, !DIExpression(), !152)
  %iters = alloca i64, align 8, !dbg !153
  store i64 0, ptr %iters, align 8, !dbg !153
    #dbg_declare(ptr %iters, !117, !DIExpression(), !154)
  br label %while.cond, !dbg !155

while.cond:                                       ; preds = %merge125, %merge
  %self9 = load i64, ptr %self, align 8, !dbg !155
  %etag10 = call i64 @TokenKind.RParen(), !dbg !155
  %call11 = call i64 @Parser.check(i64 %self9, i64 %etag10), !dbg !155
  %eq12 = icmp eq i64 %call11, 0, !dbg !155
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !155
  %and.l = trunc i64 %eq.i6413 to i1, !dbg !155
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !155

while.body:                                       ; preds = %and.merge
  %iters19 = load i64, ptr %iters, align 8, !dbg !155
  %ge = icmp sge i64 %iters19, 32, !dbg !155
  %ge.i64 = zext i1 %ge to i64, !dbg !155
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !155
  br i1 %cond20, label %then21, label %else22, !dbg !155

while.end:                                        ; preds = %else350, %then402, %then388, %then367, %then354, %then337, %then323, %then302, %then289, %else268, %then247, %then230, %then217, %then201, %then188, %merge170, %then141, %then128, %else108, %then81, %then69, %then52, %then34, %then21, %and.merge
  %had_error420 = load i64, ptr %had_error, align 8, !dbg !156
  %cond421 = trunc i64 %had_error420 to i1, !dbg !156
  br i1 %cond421, label %then422, label %else423, !dbg !156

and.rhs:                                          ; preds = %while.cond
  %self14 = load i64, ptr %self, align 8, !dbg !155
  %call15 = call i64 @Parser.at_end(i64 %self14), !dbg !155
  %eq16 = icmp eq i64 %call15, 0, !dbg !155
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !155
  %and.r = trunc i64 %eq.i6417 to i1, !dbg !155
  br label %and.merge, !dbg !155

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i6417, %and.rhs ], !dbg !155
  %cond18 = trunc i64 %and to i1, !dbg !155
  br i1 %cond18, label %while.body, label %while.end, !dbg !155

then21:                                           ; preds = %while.body
  %self24 = load i64, ptr %self, align 8, !dbg !155
  %at_pos25 = load i64, ptr %at_pos, align 8, !dbg !155
  %call26 = call i64 @Parser.error(i64 %self24, i64 %at_pos25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !155
  store i64 1, ptr %had_error, align 8, !dbg !157
  br label %while.end, !dbg !158

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !158

merge23:                                          ; preds = %else22, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else22 ], !dbg !158
  %iters27 = load i64, ptr %iters, align 8, !dbg !159
  %add = add i64 %iters27, 1, !dbg !159
  store i64 %add, ptr %iters, align 8, !dbg !159
  %self28 = load i64, ptr %self, align 8, !dbg !159
  %call29 = call i64 @Parser.skip_newlines(i64 %self28), !dbg !159
  %self30 = load i64, ptr %self, align 8, !dbg !159
  %etag31 = call i64 @TokenKind.RParen(), !dbg !159
  %call32 = call i64 @Parser.check(i64 %self30, i64 %etag31), !dbg !159
  %cond33 = trunc i64 %call32 to i1, !dbg !159
  br i1 %cond33, label %then34, label %else35, !dbg !159

post.break:                                       ; No predecessors!
  br label %merge23, !dbg !158

then34:                                           ; preds = %merge23
  br label %while.end, !dbg !160

else35:                                           ; preds = %merge23
  br label %merge36, !dbg !160

merge36:                                          ; preds = %else35, %post.break37
  %ifval38 = phi i64 [ 0, %post.break37 ], [ 0, %else35 ], !dbg !160
  %first39 = load i64, ptr %first, align 8, !dbg !160
  %eq40 = icmp eq i64 %first39, 0, !dbg !160
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !160
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !160
  br i1 %cond42, label %then43, label %else44, !dbg !160

post.break37:                                     ; No predecessors!
  br label %merge36, !dbg !160

then43:                                           ; preds = %merge36
  %self46 = load i64, ptr %self, align 8, !dbg !160
  %etag47 = call i64 @TokenKind.Comma(), !dbg !160
  %call48 = call i64 @Parser.check(i64 %self46, i64 %etag47), !dbg !160
  %eq49 = icmp eq i64 %call48, 0, !dbg !160
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !160
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !160
  br i1 %cond51, label %then52, label %else53, !dbg !160

else44:                                           ; preds = %merge36
  br label %merge45, !dbg !161

merge45:                                          ; preds = %else44, %merge71
  %ifval74 = phi i64 [ %ifval73, %merge71 ], [ 0, %else44 ], !dbg !161
  store i64 0, ptr %first, align 8, !dbg !162
  %self75 = load i64, ptr %self, align 8, !dbg !162
  %etag76 = call i64 @TokenKind.Ident(), !dbg !162
  %call77 = call i64 @Parser.check(i64 %self75, i64 %etag76), !dbg !162
  %eq78 = icmp eq i64 %call77, 0, !dbg !162
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !162
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !162
  br i1 %cond80, label %then81, label %else82, !dbg !162

then52:                                           ; preds = %then43
  %self55 = load i64, ptr %self, align 8, !dbg !160
  %self56 = load i64, ptr %self, align 8, !dbg !160
  %call57 = call i64 @Parser.cur_pos(i64 %self56), !dbg !160
  %call58 = call i64 @Parser.error(i64 %self55, i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !160
  store i64 1, ptr %had_error, align 8, !dbg !163
  br label %while.end, !dbg !164

else53:                                           ; preds = %then43
  br label %merge54, !dbg !164

merge54:                                          ; preds = %else53, %post.break59
  %ifval60 = phi i64 [ 0, %post.break59 ], [ 0, %else53 ], !dbg !164
  %self61 = load i64, ptr %self, align 8, !dbg !164
  %call62 = call i64 @Parser.advance(i64 %self61), !dbg !164
  %self63 = load i64, ptr %self, align 8, !dbg !164
  %call64 = call i64 @Parser.skip_newlines(i64 %self63), !dbg !164
  %self65 = load i64, ptr %self, align 8, !dbg !164
  %etag66 = call i64 @TokenKind.RParen(), !dbg !164
  %call67 = call i64 @Parser.check(i64 %self65, i64 %etag66), !dbg !164
  %cond68 = trunc i64 %call67 to i1, !dbg !164
  br i1 %cond68, label %then69, label %else70, !dbg !164

post.break59:                                     ; No predecessors!
  br label %merge54, !dbg !164

then69:                                           ; preds = %merge54
  br label %while.end, !dbg !161

else70:                                           ; preds = %merge54
  br label %merge71, !dbg !161

merge71:                                          ; preds = %else70, %post.break72
  %ifval73 = phi i64 [ 0, %post.break72 ], [ 0, %else70 ], !dbg !161
  br label %merge45, !dbg !161

post.break72:                                     ; No predecessors!
  br label %merge71, !dbg !161

then81:                                           ; preds = %merge45
  %self84 = load i64, ptr %self, align 8, !dbg !162
  %self85 = load i64, ptr %self, align 8, !dbg !162
  %call86 = call i64 @Parser.cur_pos(i64 %self85), !dbg !162
  %call87 = call i64 @Parser.error(i64 %self84, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !162
  store i64 1, ptr %had_error, align 8, !dbg !165
  br label %while.end, !dbg !166

else82:                                           ; preds = %merge45
  br label %merge83, !dbg !166

merge83:                                          ; preds = %else82, %post.break88
  %ifval89 = phi i64 [ 0, %post.break88 ], [ 0, %else82 ], !dbg !166
  %self90 = load i64, ptr %self, align 8, !dbg !167
  %call91 = call i64 @Parser.cur_pos(i64 %self90), !dbg !167
  %key_pos = alloca i64, align 8, !dbg !167
  store i64 %call91, ptr %key_pos, align 8, !dbg !167
    #dbg_declare(ptr %key_pos, !118, !DIExpression(), !168)
  %self92 = load i64, ptr %self, align 8, !dbg !169
  %call93 = call i64 @Parser.advance_lexeme(i64 %self92), !dbg !169
  %key = alloca i64, align 8, !dbg !169
  store i64 %call93, ptr %key, align 8, !dbg !169
    #dbg_declare(ptr %key, !119, !DIExpression(), !170)
  %self94 = load i64, ptr %self, align 8, !dbg !169
  %etag95 = call i64 @TokenKind.Colon(), !dbg !169
  %call96 = call i64 @Parser.check(i64 %self94, i64 %etag95), !dbg !169
  %cond97 = trunc i64 %call96 to i1, !dbg !169
  br i1 %cond97, label %then98, label %else99, !dbg !169

post.break88:                                     ; No predecessors!
  br label %merge83, !dbg !166

then98:                                           ; preds = %merge83
  %self101 = load i64, ptr %self, align 8, !dbg !169
  %call102 = call i64 @Parser.advance(i64 %self101), !dbg !169
  br label %merge100, !dbg !169

else99:                                           ; preds = %merge83
  %self103 = load i64, ptr %self, align 8, !dbg !169
  %etag104 = call i64 @TokenKind.Assign(), !dbg !169
  %call105 = call i64 @Parser.check(i64 %self103, i64 %etag104), !dbg !169
  %cond106 = trunc i64 %call105 to i1, !dbg !169
  br i1 %cond106, label %then107, label %else108, !dbg !169

merge100:                                         ; preds = %merge109, %then98
  %ifval118 = phi i64 [ %call102, %then98 ], [ %ifval117, %merge109 ], !dbg !171
  %a.ptr = inttoptr i64 %call93 to ptr, !dbg !171
  %call119 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !171
  %eq120 = icmp eq i64 %call119, 1, !dbg !171
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !171
  %cond122 = trunc i64 %eq.i64121 to i1, !dbg !171
  br i1 %cond122, label %then123, label %else124, !dbg !171

then107:                                          ; preds = %else99
  %self110 = load i64, ptr %self, align 8, !dbg !169
  %call111 = call i64 @Parser.advance(i64 %self110), !dbg !169
  br label %merge109, !dbg !169

else108:                                          ; preds = %else99
  %self112 = load i64, ptr %self, align 8, !dbg !169
  %self113 = load i64, ptr %self, align 8, !dbg !169
  %call114 = call i64 @Parser.cur_pos(i64 %self113), !dbg !169
  %call115 = call i64 @Parser.error(i64 %self112, i64 %call114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !169
  store i64 1, ptr %had_error, align 8, !dbg !172
  br label %while.end, !dbg !171

merge109:                                         ; preds = %post.break116, %then107
  %ifval117 = phi i64 [ %call111, %then107 ], [ 0, %post.break116 ], !dbg !171
  br label %merge100, !dbg !171

post.break116:                                    ; No predecessors!
  br label %merge109, !dbg !171

then123:                                          ; preds = %merge100
  %seen_transport126 = load i64, ptr %seen_transport, align 8, !dbg !171
  %cond127 = trunc i64 %seen_transport126 to i1, !dbg !171
  br i1 %cond127, label %then128, label %else129, !dbg !171

else124:                                          ; preds = %merge100
  %a.ptr178 = inttoptr i64 %call93 to ptr, !dbg !173
  %call179 = call i64 @str_eq(ptr %a.ptr178, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %eq180 = icmp eq i64 %call179, 1, !dbg !173
  %eq.i64181 = zext i1 %eq180 to i64, !dbg !173
  %cond182 = trunc i64 %eq.i64181 to i1, !dbg !173
  br i1 %cond182, label %then183, label %else184, !dbg !173

merge125:                                         ; preds = %merge185, %merge160
  %ifval419 = phi i64 [ %ifval177, %merge160 ], [ %ifval418, %merge185 ], !dbg !156
  br label %while.cond, !dbg !156

then128:                                          ; preds = %then123
  %self131 = load i64, ptr %self, align 8, !dbg !171
  %call132 = call i64 @Parser.error(i64 %self131, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !171
  store i64 1, ptr %had_error, align 8, !dbg !174
  br label %while.end, !dbg !175

else129:                                          ; preds = %then123
  br label %merge130, !dbg !175

merge130:                                         ; preds = %else129, %post.break133
  %ifval134 = phi i64 [ 0, %post.break133 ], [ 0, %else129 ], !dbg !175
  store i64 1, ptr %seen_transport, align 8, !dbg !176
  %self135 = load i64, ptr %self, align 8, !dbg !176
  %etag136 = call i64 @TokenKind.StringLit(), !dbg !176
  %call137 = call i64 @Parser.check(i64 %self135, i64 %etag136), !dbg !176
  %eq138 = icmp eq i64 %call137, 0, !dbg !176
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !176
  %cond140 = trunc i64 %eq.i64139 to i1, !dbg !176
  br i1 %cond140, label %then141, label %else142, !dbg !176

post.break133:                                    ; No predecessors!
  br label %merge130, !dbg !175

then141:                                          ; preds = %merge130
  %self144 = load i64, ptr %self, align 8, !dbg !176
  %self145 = load i64, ptr %self, align 8, !dbg !176
  %call146 = call i64 @Parser.cur_pos(i64 %self145), !dbg !176
  %call147 = call i64 @Parser.error(i64 %self144, i64 %call146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !176
  store i64 1, ptr %had_error, align 8, !dbg !177
  br label %while.end, !dbg !178

else142:                                          ; preds = %merge130
  br label %merge143, !dbg !178

merge143:                                         ; preds = %else142, %post.break148
  %ifval149 = phi i64 [ 0, %post.break148 ], [ 0, %else142 ], !dbg !178
  %self150 = load i64, ptr %self, align 8, !dbg !179
  %call151 = call i64 @Parser.parse_string_content(i64 %self150), !dbg !179
  store i64 %call151, ptr %transport, align 8, !dbg !179
  %transport152 = load ptr, ptr %transport, align 8, !dbg !179
  %v.i64 = ptrtoint ptr %transport152 to i64, !dbg !179
  %a.ptr153 = inttoptr i64 %v.i64 to ptr, !dbg !179
  %call154 = call i64 @str_eq(ptr %a.ptr153, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !179
  %eq155 = icmp eq i64 %call154, 0, !dbg !179
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !179
  %cond157 = trunc i64 %eq.i64156 to i1, !dbg !179
  br i1 %cond157, label %then158, label %else159, !dbg !179

post.break148:                                    ; No predecessors!
  br label %merge143, !dbg !178

then158:                                          ; preds = %merge143
  %transport161 = load ptr, ptr %transport, align 8, !dbg !179
  %v.i64162 = ptrtoint ptr %transport161 to i64, !dbg !179
  %a.ptr163 = inttoptr i64 %v.i64162 to ptr, !dbg !179
  %call164 = call i64 @str_eq(ptr %a.ptr163, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !179
  %eq165 = icmp eq i64 %call164, 1, !dbg !179
  %eq.i64166 = zext i1 %eq165 to i64, !dbg !179
  %cond167 = trunc i64 %eq.i64166 to i1, !dbg !179
  br i1 %cond167, label %then168, label %else169, !dbg !179

else159:                                          ; preds = %merge143
  br label %merge160, !dbg !173

merge160:                                         ; preds = %else159, %post.break176
  %ifval177 = phi i64 [ 0, %post.break176 ], [ 0, %else159 ], !dbg !173
  br label %merge125, !dbg !173

then168:                                          ; preds = %then158
  %self171 = load i64, ptr %self, align 8, !dbg !179
  %call172 = call i64 @Parser.error(i64 %self171, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !179
  br label %merge170, !dbg !179

else169:                                          ; preds = %then158
  %self173 = load i64, ptr %self, align 8, !dbg !179
  %call174 = call i64 @Parser.error(i64 %self173, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !179
  br label %merge170, !dbg !179

merge170:                                         ; preds = %else169, %then168
  %ifval175 = phi i64 [ %call172, %then168 ], [ %call174, %else169 ], !dbg !179
  store i64 1, ptr %had_error, align 8, !dbg !180
  br label %while.end, !dbg !173

post.break176:                                    ; No predecessors!
  br label %merge160, !dbg !173

then183:                                          ; preds = %else124
  %seen_pool186 = load i64, ptr %seen_pool, align 8, !dbg !173
  %cond187 = trunc i64 %seen_pool186 to i1, !dbg !173
  br i1 %cond187, label %then188, label %else189, !dbg !173

else184:                                          ; preds = %else124
  %a.ptr237 = inttoptr i64 %call93 to ptr, !dbg !181
  %call238 = call i64 @str_eq(ptr %a.ptr237, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !181
  %eq239 = icmp eq i64 %call238, 1, !dbg !181
  %eq.i64240 = zext i1 %eq239 to i64, !dbg !181
  %cond241 = trunc i64 %eq.i64240 to i1, !dbg !181
  br i1 %cond241, label %then242, label %else243, !dbg !181

merge185:                                         ; preds = %merge244, %merge232
  %ifval418 = phi i64 [ %ifval236, %merge232 ], [ %ifval417, %merge244 ], !dbg !156
  br label %merge125, !dbg !156

then188:                                          ; preds = %then183
  %self191 = load i64, ptr %self, align 8, !dbg !173
  %call192 = call i64 @Parser.error(i64 %self191, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !173
  store i64 1, ptr %had_error, align 8, !dbg !182
  br label %while.end, !dbg !183

else189:                                          ; preds = %then183
  br label %merge190, !dbg !183

merge190:                                         ; preds = %else189, %post.break193
  %ifval194 = phi i64 [ 0, %post.break193 ], [ 0, %else189 ], !dbg !183
  store i64 1, ptr %seen_pool, align 8, !dbg !184
  %self195 = load i64, ptr %self, align 8, !dbg !184
  %etag196 = call i64 @TokenKind.IntLit(), !dbg !184
  %call197 = call i64 @Parser.check(i64 %self195, i64 %etag196), !dbg !184
  %eq198 = icmp eq i64 %call197, 0, !dbg !184
  %eq.i64199 = zext i1 %eq198 to i64, !dbg !184
  %cond200 = trunc i64 %eq.i64199 to i1, !dbg !184
  br i1 %cond200, label %then201, label %else202, !dbg !184

post.break193:                                    ; No predecessors!
  br label %merge190, !dbg !183

then201:                                          ; preds = %merge190
  %self204 = load i64, ptr %self, align 8, !dbg !184
  %self205 = load i64, ptr %self, align 8, !dbg !184
  %call206 = call i64 @Parser.cur_pos(i64 %self205), !dbg !184
  %call207 = call i64 @Parser.error(i64 %self204, i64 %call206, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !184
  store i64 1, ptr %had_error, align 8, !dbg !185
  br label %while.end, !dbg !186

else202:                                          ; preds = %merge190
  br label %merge203, !dbg !186

merge203:                                         ; preds = %else202, %post.break208
  %ifval209 = phi i64 [ 0, %post.break208 ], [ 0, %else202 ], !dbg !186
  %self210 = load i64, ptr %self, align 8, !dbg !187
  %call211 = call i64 @Parser.advance_lexeme(i64 %self210), !dbg !187
  %lit = alloca i64, align 8, !dbg !187
  store i64 %call211, ptr %lit, align 8, !dbg !187
    #dbg_declare(ptr %lit, !120, !DIExpression(), !188)
  %a.ptr212 = inttoptr i64 %call211 to ptr, !dbg !189
  %call213 = call ptr @__iso_parse_u64(ptr %a.ptr212), !dbg !189
  %r.nat = ptrtoint ptr %call213 to i64, !dbg !189
  %pool_res = alloca i64, align 8, !dbg !189
  store i64 %r.nat, ptr %pool_res, align 8, !dbg !189
    #dbg_declare(ptr %pool_res, !121, !DIExpression(), !190)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !189
  %ok = load i64, ptr %field, align 8, !dbg !189
  %eq214 = icmp eq i64 %ok, 0, !dbg !189
  %eq.i64215 = zext i1 %eq214 to i64, !dbg !189
  %cond216 = trunc i64 %eq.i64215 to i1, !dbg !189
  br i1 %cond216, label %then217, label %else218, !dbg !189

post.break208:                                    ; No predecessors!
  br label %merge203, !dbg !186

then217:                                          ; preds = %merge203
  %self220 = load i64, ptr %self, align 8, !dbg !189
  %call221 = call i64 @Parser.error(i64 %self220, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !189
  store i64 1, ptr %had_error, align 8, !dbg !191
  br label %while.end, !dbg !192

else218:                                          ; preds = %merge203
  br label %merge219, !dbg !192

merge219:                                         ; preds = %else218, %post.break222
  %ifval223 = phi i64 [ 0, %post.break222 ], [ 0, %else218 ], !dbg !192
  %s.ptr224 = inttoptr i64 %r.nat to ptr, !dbg !193
  %field225 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr224, i32 0, i32 1, !dbg !193
  %val = load i64, ptr %field225, align 8, !dbg !193
  store i64 %val, ptr %pool, align 8, !dbg !193
  %pool226 = load i64, ptr %pool, align 8, !dbg !193
  %eq227 = icmp eq i64 %pool226, 0, !dbg !193
  %eq.i64228 = zext i1 %eq227 to i64, !dbg !193
  %cond229 = trunc i64 %eq.i64228 to i1, !dbg !193
  br i1 %cond229, label %then230, label %else231, !dbg !193

post.break222:                                    ; No predecessors!
  br label %merge219, !dbg !192

then230:                                          ; preds = %merge219
  %self233 = load i64, ptr %self, align 8, !dbg !193
  %call234 = call i64 @Parser.error(i64 %self233, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !193
  store i64 1, ptr %had_error, align 8, !dbg !194
  br label %while.end, !dbg !181

else231:                                          ; preds = %merge219
  br label %merge232, !dbg !181

merge232:                                         ; preds = %else231, %post.break235
  %ifval236 = phi i64 [ 0, %post.break235 ], [ 0, %else231 ], !dbg !181
  br label %merge185, !dbg !181

post.break235:                                    ; No predecessors!
  br label %merge232, !dbg !181

then242:                                          ; preds = %else184
  %seen_restart245 = load i64, ptr %seen_restart, align 8, !dbg !181
  %cond246 = trunc i64 %seen_restart245 to i1, !dbg !181
  br i1 %cond246, label %then247, label %else248, !dbg !181

else243:                                          ; preds = %else184
  %a.ptr279 = inttoptr i64 %call93 to ptr, !dbg !195
  %call280 = call i64 @str_eq(ptr %a.ptr279, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !195
  %eq281 = icmp eq i64 %call280, 1, !dbg !195
  %eq.i64282 = zext i1 %eq281 to i64, !dbg !195
  %cond283 = trunc i64 %eq.i64282 to i1, !dbg !195
  br i1 %cond283, label %then284, label %else285, !dbg !195

merge244:                                         ; preds = %merge286, %merge260
  %ifval417 = phi i64 [ %ifval278, %merge260 ], [ %ifval416, %merge286 ], !dbg !156
  br label %merge185, !dbg !156

then247:                                          ; preds = %then242
  %self250 = load i64, ptr %self, align 8, !dbg !181
  %call251 = call i64 @Parser.error(i64 %self250, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !181
  store i64 1, ptr %had_error, align 8, !dbg !196
  br label %while.end, !dbg !197

else248:                                          ; preds = %then242
  br label %merge249, !dbg !197

merge249:                                         ; preds = %else248, %post.break252
  %ifval253 = phi i64 [ 0, %post.break252 ], [ 0, %else248 ], !dbg !197
  store i64 1, ptr %seen_restart, align 8, !dbg !198
  %self254 = load i64, ptr %self, align 8, !dbg !198
  %etag255 = call i64 @TokenKind.KwTrue(), !dbg !198
  %call256 = call i64 @Parser.check(i64 %self254, i64 %etag255), !dbg !198
  %cond257 = trunc i64 %call256 to i1, !dbg !198
  br i1 %cond257, label %then258, label %else259, !dbg !198

post.break252:                                    ; No predecessors!
  br label %merge249, !dbg !197

then258:                                          ; preds = %merge249
  store i64 1, ptr %restart, align 8, !dbg !199
  %self261 = load i64, ptr %self, align 8, !dbg !199
  %call262 = call i64 @Parser.advance(i64 %self261), !dbg !199
  br label %merge260, !dbg !199

else259:                                          ; preds = %merge249
  %self263 = load i64, ptr %self, align 8, !dbg !199
  %etag264 = call i64 @TokenKind.KwFalse(), !dbg !199
  %call265 = call i64 @Parser.check(i64 %self263, i64 %etag264), !dbg !199
  %cond266 = trunc i64 %call265 to i1, !dbg !199
  br i1 %cond266, label %then267, label %else268, !dbg !199

merge260:                                         ; preds = %merge269, %then258
  %ifval278 = phi i64 [ %call262, %then258 ], [ %ifval277, %merge269 ], !dbg !195
  br label %merge244, !dbg !195

then267:                                          ; preds = %else259
  store i64 0, ptr %restart, align 8, !dbg !200
  %self270 = load i64, ptr %self, align 8, !dbg !200
  %call271 = call i64 @Parser.advance(i64 %self270), !dbg !200
  br label %merge269, !dbg !200

else268:                                          ; preds = %else259
  %self272 = load i64, ptr %self, align 8, !dbg !200
  %self273 = load i64, ptr %self, align 8, !dbg !200
  %call274 = call i64 @Parser.cur_pos(i64 %self273), !dbg !200
  %call275 = call i64 @Parser.error(i64 %self272, i64 %call274, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !200
  store i64 1, ptr %had_error, align 8, !dbg !201
  br label %while.end, !dbg !195

merge269:                                         ; preds = %post.break276, %then267
  %ifval277 = phi i64 [ %call271, %then267 ], [ 0, %post.break276 ], !dbg !195
  br label %merge260, !dbg !195

post.break276:                                    ; No predecessors!
  br label %merge269, !dbg !195

then284:                                          ; preds = %else243
  %seen_timeout287 = load i64, ptr %seen_timeout, align 8, !dbg !195
  %cond288 = trunc i64 %seen_timeout287 to i1, !dbg !195
  br i1 %cond288, label %then289, label %else290, !dbg !195

else285:                                          ; preds = %else243
  %a.ptr344 = inttoptr i64 %call93 to ptr, !dbg !202
  %call345 = call i64 @str_eq(ptr %a.ptr344, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !202
  %eq346 = icmp eq i64 %call345, 1, !dbg !202
  %eq.i64347 = zext i1 %eq346 to i64, !dbg !202
  %cond348 = trunc i64 %eq.i64347 to i1, !dbg !202
  br i1 %cond348, label %then349, label %else350, !dbg !202

merge286:                                         ; preds = %merge351, %merge339
  %ifval416 = phi i64 [ %ifval343, %merge339 ], [ %ifval415, %merge351 ], !dbg !156
  br label %merge244, !dbg !156

then289:                                          ; preds = %then284
  %self292 = load i64, ptr %self, align 8, !dbg !195
  %call293 = call i64 @Parser.error(i64 %self292, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !195
  store i64 1, ptr %had_error, align 8, !dbg !203
  br label %while.end, !dbg !204

else290:                                          ; preds = %then284
  br label %merge291, !dbg !204

merge291:                                         ; preds = %else290, %post.break294
  %ifval295 = phi i64 [ 0, %post.break294 ], [ 0, %else290 ], !dbg !204
  store i64 1, ptr %seen_timeout, align 8, !dbg !205
  %self296 = load i64, ptr %self, align 8, !dbg !205
  %etag297 = call i64 @TokenKind.IntLit(), !dbg !205
  %call298 = call i64 @Parser.check(i64 %self296, i64 %etag297), !dbg !205
  %eq299 = icmp eq i64 %call298, 0, !dbg !205
  %eq.i64300 = zext i1 %eq299 to i64, !dbg !205
  %cond301 = trunc i64 %eq.i64300 to i1, !dbg !205
  br i1 %cond301, label %then302, label %else303, !dbg !205

post.break294:                                    ; No predecessors!
  br label %merge291, !dbg !204

then302:                                          ; preds = %merge291
  %self305 = load i64, ptr %self, align 8, !dbg !205
  %self306 = load i64, ptr %self, align 8, !dbg !205
  %call307 = call i64 @Parser.cur_pos(i64 %self306), !dbg !205
  %call308 = call i64 @Parser.error(i64 %self305, i64 %call307, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !205
  store i64 1, ptr %had_error, align 8, !dbg !206
  br label %while.end, !dbg !207

else303:                                          ; preds = %merge291
  br label %merge304, !dbg !207

merge304:                                         ; preds = %else303, %post.break309
  %ifval310 = phi i64 [ 0, %post.break309 ], [ 0, %else303 ], !dbg !207
  %self311 = load i64, ptr %self, align 8, !dbg !208
  %call312 = call i64 @Parser.advance_lexeme(i64 %self311), !dbg !208
  %lit313 = alloca i64, align 8, !dbg !208
  store i64 %call312, ptr %lit313, align 8, !dbg !208
    #dbg_declare(ptr %lit313, !122, !DIExpression(), !209)
  %a.ptr314 = inttoptr i64 %call312 to ptr, !dbg !210
  %call315 = call ptr @__iso_parse_u64(ptr %a.ptr314), !dbg !210
  %r.nat316 = ptrtoint ptr %call315 to i64, !dbg !210
  %timeout_res = alloca i64, align 8, !dbg !210
  store i64 %r.nat316, ptr %timeout_res, align 8, !dbg !210
    #dbg_declare(ptr %timeout_res, !123, !DIExpression(), !211)
  %s.ptr317 = inttoptr i64 %r.nat316 to ptr, !dbg !210
  %field318 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr317, i32 0, i32 0, !dbg !210
  %ok319 = load i64, ptr %field318, align 8, !dbg !210
  %eq320 = icmp eq i64 %ok319, 0, !dbg !210
  %eq.i64321 = zext i1 %eq320 to i64, !dbg !210
  %cond322 = trunc i64 %eq.i64321 to i1, !dbg !210
  br i1 %cond322, label %then323, label %else324, !dbg !210

post.break309:                                    ; No predecessors!
  br label %merge304, !dbg !207

then323:                                          ; preds = %merge304
  %self326 = load i64, ptr %self, align 8, !dbg !210
  %call327 = call i64 @Parser.error(i64 %self326, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !210
  store i64 1, ptr %had_error, align 8, !dbg !212
  br label %while.end, !dbg !213

else324:                                          ; preds = %merge304
  br label %merge325, !dbg !213

merge325:                                         ; preds = %else324, %post.break328
  %ifval329 = phi i64 [ 0, %post.break328 ], [ 0, %else324 ], !dbg !213
  %s.ptr330 = inttoptr i64 %r.nat316 to ptr, !dbg !214
  %field331 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr330, i32 0, i32 1, !dbg !214
  %val332 = load i64, ptr %field331, align 8, !dbg !214
  store i64 %val332, ptr %timeout_ms, align 8, !dbg !214
  %timeout_ms333 = load i64, ptr %timeout_ms, align 8, !dbg !214
  %eq334 = icmp eq i64 %timeout_ms333, 0, !dbg !214
  %eq.i64335 = zext i1 %eq334 to i64, !dbg !214
  %cond336 = trunc i64 %eq.i64335 to i1, !dbg !214
  br i1 %cond336, label %then337, label %else338, !dbg !214

post.break328:                                    ; No predecessors!
  br label %merge325, !dbg !213

then337:                                          ; preds = %merge325
  %self340 = load i64, ptr %self, align 8, !dbg !214
  %call341 = call i64 @Parser.error(i64 %self340, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !214
  store i64 1, ptr %had_error, align 8, !dbg !215
  br label %while.end, !dbg !202

else338:                                          ; preds = %merge325
  br label %merge339, !dbg !202

merge339:                                         ; preds = %else338, %post.break342
  %ifval343 = phi i64 [ 0, %post.break342 ], [ 0, %else338 ], !dbg !202
  br label %merge286, !dbg !202

post.break342:                                    ; No predecessors!
  br label %merge339, !dbg !202

then349:                                          ; preds = %else285
  %seen_max_mem352 = load i64, ptr %seen_max_mem, align 8, !dbg !202
  %cond353 = trunc i64 %seen_max_mem352 to i1, !dbg !202
  br i1 %cond353, label %then354, label %else355, !dbg !202

else350:                                          ; preds = %else285
  %self409 = load i64, ptr %self, align 8, !dbg !216
  %a.ptr410 = inttoptr i64 %call93 to ptr, !dbg !216
  %call411 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), ptr %a.ptr410), !dbg !216
  %r.nat412 = ptrtoint ptr %call411 to i64, !dbg !216
  %call413 = call i64 @Parser.error(i64 %self409, i64 %call91, i64 %r.nat412), !dbg !216
  store i64 1, ptr %had_error, align 8, !dbg !217
  br label %while.end, !dbg !156

merge351:                                         ; preds = %post.break414, %merge404
  %ifval415 = phi i64 [ %ifval408, %merge404 ], [ 0, %post.break414 ], !dbg !156
  br label %merge286, !dbg !156

then354:                                          ; preds = %then349
  %self357 = load i64, ptr %self, align 8, !dbg !202
  %call358 = call i64 @Parser.error(i64 %self357, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !202
  store i64 1, ptr %had_error, align 8, !dbg !218
  br label %while.end, !dbg !219

else355:                                          ; preds = %then349
  br label %merge356, !dbg !219

merge356:                                         ; preds = %else355, %post.break359
  %ifval360 = phi i64 [ 0, %post.break359 ], [ 0, %else355 ], !dbg !219
  store i64 1, ptr %seen_max_mem, align 8, !dbg !220
  %self361 = load i64, ptr %self, align 8, !dbg !220
  %etag362 = call i64 @TokenKind.IntLit(), !dbg !220
  %call363 = call i64 @Parser.check(i64 %self361, i64 %etag362), !dbg !220
  %eq364 = icmp eq i64 %call363, 0, !dbg !220
  %eq.i64365 = zext i1 %eq364 to i64, !dbg !220
  %cond366 = trunc i64 %eq.i64365 to i1, !dbg !220
  br i1 %cond366, label %then367, label %else368, !dbg !220

post.break359:                                    ; No predecessors!
  br label %merge356, !dbg !219

then367:                                          ; preds = %merge356
  %self370 = load i64, ptr %self, align 8, !dbg !220
  %self371 = load i64, ptr %self, align 8, !dbg !220
  %call372 = call i64 @Parser.cur_pos(i64 %self371), !dbg !220
  %call373 = call i64 @Parser.error(i64 %self370, i64 %call372, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !220
  store i64 1, ptr %had_error, align 8, !dbg !221
  br label %while.end, !dbg !222

else368:                                          ; preds = %merge356
  br label %merge369, !dbg !222

merge369:                                         ; preds = %else368, %post.break374
  %ifval375 = phi i64 [ 0, %post.break374 ], [ 0, %else368 ], !dbg !222
  %self376 = load i64, ptr %self, align 8, !dbg !223
  %call377 = call i64 @Parser.advance_lexeme(i64 %self376), !dbg !223
  %lit378 = alloca i64, align 8, !dbg !223
  store i64 %call377, ptr %lit378, align 8, !dbg !223
    #dbg_declare(ptr %lit378, !124, !DIExpression(), !224)
  %a.ptr379 = inttoptr i64 %call377 to ptr, !dbg !225
  %call380 = call ptr @__iso_parse_u64(ptr %a.ptr379), !dbg !225
  %r.nat381 = ptrtoint ptr %call380 to i64, !dbg !225
  %max_mem_res = alloca i64, align 8, !dbg !225
  store i64 %r.nat381, ptr %max_mem_res, align 8, !dbg !225
    #dbg_declare(ptr %max_mem_res, !125, !DIExpression(), !226)
  %s.ptr382 = inttoptr i64 %r.nat381 to ptr, !dbg !225
  %field383 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr382, i32 0, i32 0, !dbg !225
  %ok384 = load i64, ptr %field383, align 8, !dbg !225
  %eq385 = icmp eq i64 %ok384, 0, !dbg !225
  %eq.i64386 = zext i1 %eq385 to i64, !dbg !225
  %cond387 = trunc i64 %eq.i64386 to i1, !dbg !225
  br i1 %cond387, label %then388, label %else389, !dbg !225

post.break374:                                    ; No predecessors!
  br label %merge369, !dbg !222

then388:                                          ; preds = %merge369
  %self391 = load i64, ptr %self, align 8, !dbg !225
  %call392 = call i64 @Parser.error(i64 %self391, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [65 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !225
  store i64 1, ptr %had_error, align 8, !dbg !227
  br label %while.end, !dbg !228

else389:                                          ; preds = %merge369
  br label %merge390, !dbg !228

merge390:                                         ; preds = %else389, %post.break393
  %ifval394 = phi i64 [ 0, %post.break393 ], [ 0, %else389 ], !dbg !228
  %s.ptr395 = inttoptr i64 %r.nat381 to ptr, !dbg !229
  %field396 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr395, i32 0, i32 1, !dbg !229
  %val397 = load i64, ptr %field396, align 8, !dbg !229
  store i64 %val397, ptr %max_mem, align 8, !dbg !229
  %max_mem398 = load i64, ptr %max_mem, align 8, !dbg !229
  %eq399 = icmp eq i64 %max_mem398, 0, !dbg !229
  %eq.i64400 = zext i1 %eq399 to i64, !dbg !229
  %cond401 = trunc i64 %eq.i64400 to i1, !dbg !229
  br i1 %cond401, label %then402, label %else403, !dbg !229

post.break393:                                    ; No predecessors!
  br label %merge390, !dbg !228

then402:                                          ; preds = %merge390
  %self405 = load i64, ptr %self, align 8, !dbg !229
  %call406 = call i64 @Parser.error(i64 %self405, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !229
  store i64 1, ptr %had_error, align 8, !dbg !230
  br label %while.end, !dbg !216

else403:                                          ; preds = %merge390
  br label %merge404, !dbg !216

merge404:                                         ; preds = %else403, %post.break407
  %ifval408 = phi i64 [ 0, %post.break407 ], [ 0, %else403 ], !dbg !216
  br label %merge351, !dbg !216

post.break407:                                    ; No predecessors!
  br label %merge404, !dbg !216

post.break414:                                    ; No predecessors!
  br label %merge351, !dbg !156

then422:                                          ; preds = %while.end
  %skip = alloca i64, align 8, !dbg !231
  store i64 0, ptr %skip, align 8, !dbg !231
    #dbg_declare(ptr %skip, !126, !DIExpression(), !232)
  br label %while.cond425, !dbg !233

else423:                                          ; preds = %while.end
  br label %merge424, !dbg !234

merge424:                                         ; preds = %else423
  %self463 = load i64, ptr %self, align 8, !dbg !234
  %etag464 = call i64 @TokenKind.RParen(), !dbg !234
  %call465 = call i64 @Parser.check(i64 %self463, i64 %etag464), !dbg !234
  %eq466 = icmp eq i64 %call465, 0, !dbg !234
  %eq.i64467 = zext i1 %eq466 to i64, !dbg !234
  %cond468 = trunc i64 %eq.i64467 to i1, !dbg !234
  br i1 %cond468, label %then469, label %else470, !dbg !234

while.cond425:                                    ; preds = %while.body426, %then422
  %self428 = load i64, ptr %self, align 8, !dbg !233
  %etag429 = call i64 @TokenKind.RParen(), !dbg !233
  %call430 = call i64 @Parser.check(i64 %self428, i64 %etag429), !dbg !233
  %eq431 = icmp eq i64 %call430, 0, !dbg !233
  %eq.i64432 = zext i1 %eq431 to i64, !dbg !233
  %and.l433 = trunc i64 %eq.i64432 to i1, !dbg !233
  br i1 %and.l433, label %and.rhs434, label %and.merge435, !dbg !233

while.body426:                                    ; preds = %and.merge444
  %self449 = load i64, ptr %self, align 8, !dbg !233
  %call450 = call i64 @Parser.advance(i64 %self449), !dbg !233
  %skip451 = load i64, ptr %skip, align 8, !dbg !235
  %add452 = add i64 %skip451, 1, !dbg !235
  store i64 %add452, ptr %skip, align 8, !dbg !235
  br label %while.cond425, !dbg !235

while.end427:                                     ; preds = %and.merge444
  %self453 = load i64, ptr %self, align 8, !dbg !235
  %etag454 = call i64 @TokenKind.RParen(), !dbg !235
  %call455 = call i64 @Parser.check(i64 %self453, i64 %etag454), !dbg !235
  %cond456 = trunc i64 %call455 to i1, !dbg !235
  br i1 %cond456, label %then457, label %else458, !dbg !235

and.rhs434:                                       ; preds = %while.cond425
  %self436 = load i64, ptr %self, align 8, !dbg !233
  %call437 = call i64 @Parser.at_end(i64 %self436), !dbg !233
  %eq438 = icmp eq i64 %call437, 0, !dbg !233
  %eq.i64439 = zext i1 %eq438 to i64, !dbg !233
  %and.r440 = trunc i64 %eq.i64439 to i1, !dbg !233
  br label %and.merge435, !dbg !233

and.merge435:                                     ; preds = %and.rhs434, %while.cond425
  %and441 = phi i64 [ 0, %while.cond425 ], [ %eq.i64439, %and.rhs434 ], !dbg !233
  %and.l442 = trunc i64 %and441 to i1, !dbg !233
  br i1 %and.l442, label %and.rhs443, label %and.merge444, !dbg !233

and.rhs443:                                       ; preds = %and.merge435
  %skip445 = load i64, ptr %skip, align 8, !dbg !233
  %lt = icmp slt i64 %skip445, 256, !dbg !233
  %lt.i64 = zext i1 %lt to i64, !dbg !233
  %and.r446 = trunc i64 %lt.i64 to i1, !dbg !233
  br label %and.merge444, !dbg !233

and.merge444:                                     ; preds = %and.rhs443, %and.merge435
  %and447 = phi i64 [ 0, %and.merge435 ], [ %lt.i64, %and.rhs443 ], !dbg !233
  %cond448 = trunc i64 %and447 to i1, !dbg !233
  br i1 %cond448, label %while.body426, label %while.end427, !dbg !233

then457:                                          ; preds = %while.end427
  %self460 = load i64, ptr %self, align 8, !dbg !235
  %call461 = call i64 @Parser.advance(i64 %self460), !dbg !235
  br label %merge459, !dbg !235

else458:                                          ; preds = %while.end427
  br label %merge459, !dbg !235

merge459:                                         ; preds = %else458, %then457
  %ifval462 = phi i64 [ %call461, %then457 ], [ 0, %else458 ], !dbg !235
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !234

then469:                                          ; preds = %merge424
  %self472 = load i64, ptr %self, align 8, !dbg !234
  %at_pos473 = load i64, ptr %at_pos, align 8, !dbg !234
  %call474 = call i64 @Parser.error(i64 %self472, i64 %at_pos473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !234
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !236

else470:                                          ; preds = %merge424
  br label %merge471, !dbg !236

merge471:                                         ; preds = %else470
  %self475 = load i64, ptr %self, align 8, !dbg !236
  %call476 = call i64 @Parser.advance(i64 %self475), !dbg !236
  %s = alloca ptr, align 8, !dbg !237
  %transport477 = load ptr, ptr %transport, align 8, !dbg !237
  %v.i64478 = ptrtoint ptr %transport477 to i64, !dbg !237
  %a.ptr479 = inttoptr i64 %v.i64478 to ptr, !dbg !237
  %call480 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), ptr %a.ptr479), !dbg !237
  %r.nat481 = ptrtoint ptr %call480 to i64, !dbg !237
  store i64 %r.nat481, ptr %s, align 8, !dbg !237
    #dbg_declare(ptr %s, !127, !DIExpression(), !238)
  %s482 = load ptr, ptr %s, align 8, !dbg !239
  %v.i64483 = ptrtoint ptr %s482 to i64, !dbg !239
  %a.ptr484 = inttoptr i64 %v.i64483 to ptr, !dbg !239
  %call485 = call ptr @__vela_string_concat(ptr %a.ptr484, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !239
  %r.nat486 = ptrtoint ptr %call485 to i64, !dbg !239
  store i64 %r.nat486, ptr %s, align 8, !dbg !239
  %s487 = load ptr, ptr %s, align 8, !dbg !240
  %v.i64488 = ptrtoint ptr %s487 to i64, !dbg !240
  %pool489 = load i64, ptr %pool, align 8, !dbg !240
  %call490 = call ptr @__iso_int_to_str(i64 %pool489), !dbg !240
  %r.nat491 = ptrtoint ptr %call490 to i64, !dbg !240
  %a.ptr492 = inttoptr i64 %v.i64488 to ptr, !dbg !240
  %a.ptr493 = inttoptr i64 %r.nat491 to ptr, !dbg !240
  %call494 = call ptr @__vela_string_concat(ptr %a.ptr492, ptr %a.ptr493), !dbg !240
  %r.nat495 = ptrtoint ptr %call494 to i64, !dbg !240
  store i64 %r.nat495, ptr %s, align 8, !dbg !240
  %s496 = load ptr, ptr %s, align 8, !dbg !241
  %v.i64497 = ptrtoint ptr %s496 to i64, !dbg !241
  %a.ptr498 = inttoptr i64 %v.i64497 to ptr, !dbg !241
  %call499 = call ptr @__vela_string_concat(ptr %a.ptr498, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !241
  %r.nat500 = ptrtoint ptr %call499 to i64, !dbg !241
  store i64 %r.nat500, ptr %s, align 8, !dbg !241
  %s501 = load ptr, ptr %s, align 8, !dbg !242
  %v.i64502 = ptrtoint ptr %s501 to i64, !dbg !242
  %restart503 = load i64, ptr %restart, align 8, !dbg !242
  %a.i1 = trunc i64 %restart503 to i1, !dbg !242
  %call504 = call ptr @__iso_bool_to_str(i1 %a.i1), !dbg !242
  %r.nat505 = ptrtoint ptr %call504 to i64, !dbg !242
  %a.ptr506 = inttoptr i64 %v.i64502 to ptr, !dbg !242
  %a.ptr507 = inttoptr i64 %r.nat505 to ptr, !dbg !242
  %call508 = call ptr @__vela_string_concat(ptr %a.ptr506, ptr %a.ptr507), !dbg !242
  %r.nat509 = ptrtoint ptr %call508 to i64, !dbg !242
  store i64 %r.nat509, ptr %s, align 8, !dbg !242
  %s510 = load ptr, ptr %s, align 8, !dbg !243
  %v.i64511 = ptrtoint ptr %s510 to i64, !dbg !243
  %a.ptr512 = inttoptr i64 %v.i64511 to ptr, !dbg !243
  %call513 = call ptr @__vela_string_concat(ptr %a.ptr512, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !243
  %r.nat514 = ptrtoint ptr %call513 to i64, !dbg !243
  store i64 %r.nat514, ptr %s, align 8, !dbg !243
  %s515 = load ptr, ptr %s, align 8, !dbg !244
  %v.i64516 = ptrtoint ptr %s515 to i64, !dbg !244
  %timeout_ms517 = load i64, ptr %timeout_ms, align 8, !dbg !244
  %call518 = call ptr @__iso_int_to_str(i64 %timeout_ms517), !dbg !244
  %r.nat519 = ptrtoint ptr %call518 to i64, !dbg !244
  %a.ptr520 = inttoptr i64 %v.i64516 to ptr, !dbg !244
  %a.ptr521 = inttoptr i64 %r.nat519 to ptr, !dbg !244
  %call522 = call ptr @__vela_string_concat(ptr %a.ptr520, ptr %a.ptr521), !dbg !244
  %r.nat523 = ptrtoint ptr %call522 to i64, !dbg !244
  store i64 %r.nat523, ptr %s, align 8, !dbg !244
  %s524 = load ptr, ptr %s, align 8, !dbg !245
  %v.i64525 = ptrtoint ptr %s524 to i64, !dbg !245
  %a.ptr526 = inttoptr i64 %v.i64525 to ptr, !dbg !245
  %call527 = call ptr @__vela_string_concat(ptr %a.ptr526, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !245
  %r.nat528 = ptrtoint ptr %call527 to i64, !dbg !245
  store i64 %r.nat528, ptr %s, align 8, !dbg !245
  %s529 = load ptr, ptr %s, align 8, !dbg !246
  %v.i64530 = ptrtoint ptr %s529 to i64, !dbg !246
  %max_mem531 = load i64, ptr %max_mem, align 8, !dbg !246
  %call532 = call ptr @__iso_int_to_str(i64 %max_mem531), !dbg !246
  %r.nat533 = ptrtoint ptr %call532 to i64, !dbg !246
  %a.ptr534 = inttoptr i64 %v.i64530 to ptr, !dbg !246
  %a.ptr535 = inttoptr i64 %r.nat533 to ptr, !dbg !246
  %call536 = call ptr @__vela_string_concat(ptr %a.ptr534, ptr %a.ptr535), !dbg !246
  %r.nat537 = ptrtoint ptr %call536 to i64, !dbg !246
  store i64 %r.nat537, ptr %s, align 8, !dbg !246
  %s538 = load ptr, ptr %s, align 8, !dbg !247
  %v.i64539 = ptrtoint ptr %s538 to i64, !dbg !247
  %ret.ptr = inttoptr i64 %v.i64539 to ptr, !dbg !247
  ret ptr %ret.ptr, !dbg !247
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.LParen()

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @TokenKind.RParen()

declare i64 @Parser.at_end(i64)

declare i64 @TokenKind.Comma()

declare i64 @Parser.cur_pos(i64)

declare i64 @TokenKind.Ident()

declare i64 @Parser.advance_lexeme(i64)

declare i64 @TokenKind.Colon()

declare i64 @TokenKind.Assign()

declare i64 @TokenKind.StringLit()

declare i64 @Parser.parse_string_content(i64)

declare i64 @TokenKind.IntLit()

declare i64 @TokenKind.KwTrue()

declare i64 @TokenKind.KwFalse()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl_isolated.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__iso_bool_to_str", linkageName: "__iso_bool_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 43, column: 12, scope: !2)
!6 = !DILocation(line: 44, column: 5, scope: !2)
!7 = distinct !DISubprogram(name: "__iso_int_to_str", linkageName: "__iso_int_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !8)
!8 = !{!9, !11, !12, !13}
!9 = !DILocalVariable(name: "out", scope: !7, file: !1, line: 53, type: !10)
!10 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!11 = !DILocalVariable(name: "rem", scope: !7, file: !1, line: 54, type: !10)
!12 = !DILocalVariable(name: "d", scope: !7, file: !1, line: 56, type: !10)
!13 = !DILocalVariable(name: "ch", scope: !7, file: !1, line: 57, type: !10)
!14 = !DILocation(line: 51, column: 17, scope: !7)
!15 = !DILocation(line: 53, column: 5, scope: !7)
!16 = !DILocation(line: 53, scope: !7)
!17 = !DILocation(line: 54, column: 5, scope: !7)
!18 = !DILocation(line: 54, scope: !7)
!19 = !DILocation(line: 55, column: 5, scope: !7)
!20 = !DILocation(line: 56, column: 9, scope: !7)
!21 = !DILocation(line: 56, scope: !7)
!22 = !DILocation(line: 57, column: 9, scope: !7)
!23 = !DILocation(line: 57, scope: !7)
!24 = !DILocation(line: 58, column: 13, scope: !7)
!25 = !DILocation(line: 59, column: 13, scope: !7)
!26 = !DILocation(line: 61, column: 5, scope: !7)
!27 = distinct !DISubprogram(name: "digit_char", linkageName: "digit_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 65, column: 17, scope: !27)
!29 = !DILocation(line: 66, column: 17, scope: !27)
!30 = !DILocation(line: 67, column: 17, scope: !27)
!31 = !DILocation(line: 68, column: 17, scope: !27)
!32 = !DILocation(line: 69, column: 17, scope: !27)
!33 = !DILocation(line: 70, column: 17, scope: !27)
!34 = !DILocation(line: 71, column: 17, scope: !27)
!35 = !DILocation(line: 72, column: 17, scope: !27)
!36 = !DILocation(line: 73, column: 17, scope: !27)
!37 = !DILocation(line: 74, column: 5, scope: !27)
!38 = distinct !DISubprogram(name: "__iso_parse_u64", linkageName: "__iso_parse_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51}
!40 = !DILocalVariable(name: "val", scope: !38, file: !1, line: 86, type: !10)
!41 = !DILocalVariable(name: "idx", scope: !38, file: !1, line: 87, type: !10)
!42 = !DILocalVariable(name: "ok", scope: !38, file: !1, line: 88, type: !10)
!43 = !DILocalVariable(name: "digits_seen", scope: !38, file: !1, line: 89, type: !10)
!44 = !DILocalVariable(name: "n", scope: !38, file: !1, line: 90, type: !10)
!45 = !DILocalVariable(name: "base", scope: !38, file: !1, line: 92, type: !10)
!46 = !DILocalVariable(name: "p", scope: !38, file: !1, line: 94, type: !10)
!47 = !DILocalVariable(name: "c", scope: !38, file: !1, line: 105, type: !10)
!48 = !DILocalVariable(name: "digit", scope: !38, file: !1, line: 110, type: !10)
!49 = !DILocalVariable(name: "is_digit", scope: !38, file: !1, line: 111, type: !10)
!50 = !DILocalVariable(name: "multiplied", scope: !38, file: !1, line: 138, type: !10)
!51 = !DILocalVariable(name: "next", scope: !38, file: !1, line: 143, type: !10)
!52 = !DILocation(line: 86, column: 5, scope: !38)
!53 = !DILocation(line: 86, scope: !38)
!54 = !DILocation(line: 87, column: 5, scope: !38)
!55 = !DILocation(line: 87, scope: !38)
!56 = !DILocation(line: 88, column: 5, scope: !38)
!57 = !DILocation(line: 88, scope: !38)
!58 = !DILocation(line: 89, column: 5, scope: !38)
!59 = !DILocation(line: 89, scope: !38)
!60 = !DILocation(line: 90, column: 5, scope: !38)
!61 = !DILocation(line: 90, scope: !38)
!62 = !DILocation(line: 92, column: 5, scope: !38)
!63 = !DILocation(line: 92, scope: !38)
!64 = !DILocation(line: 94, column: 9, scope: !38)
!65 = !DILocation(line: 94, scope: !38)
!66 = !DILocation(line: 100, column: 17, scope: !38)
!67 = !DILocation(line: 104, column: 5, scope: !38)
!68 = !DILocation(line: 96, column: 18, scope: !38)
!69 = !DILocation(line: 97, column: 17, scope: !38)
!70 = !DILocation(line: 99, column: 18, scope: !38)
!71 = !DILocation(line: 105, column: 9, scope: !38)
!72 = !DILocation(line: 105, scope: !38)
!73 = !DILocation(line: 150, column: 17, scope: !38)
!74 = !DILocation(line: 108, column: 17, scope: !38)
!75 = !DILocation(line: 110, column: 13, scope: !38)
!76 = !DILocation(line: 110, scope: !38)
!77 = !DILocation(line: 111, column: 13, scope: !38)
!78 = !DILocation(line: 111, scope: !38)
!79 = !DILocation(line: 121, column: 30, scope: !38)
!80 = !DILocation(line: 131, column: 30, scope: !38)
!81 = !DILocation(line: 114, column: 27, scope: !38)
!82 = !DILocation(line: 115, column: 30, scope: !38)
!83 = !DILocation(line: 117, column: 27, scope: !38)
!84 = !DILocation(line: 118, column: 30, scope: !38)
!85 = !DILocation(line: 120, column: 27, scope: !38)
!86 = !DILocation(line: 126, column: 30, scope: !38)
!87 = !DILocation(line: 125, column: 27, scope: !38)
!88 = !DILocation(line: 130, column: 27, scope: !38)
!89 = !DILocation(line: 135, column: 20, scope: !38)
!90 = !DILocation(line: 136, column: 17, scope: !38)
!91 = !DILocation(line: 138, column: 13, scope: !38)
!92 = !DILocation(line: 138, scope: !38)
!93 = !DILocation(line: 140, column: 20, scope: !38)
!94 = !DILocation(line: 141, column: 17, scope: !38)
!95 = !DILocation(line: 143, column: 13, scope: !38)
!96 = !DILocation(line: 143, scope: !38)
!97 = !DILocation(line: 145, column: 20, scope: !38)
!98 = !DILocation(line: 146, column: 17, scope: !38)
!99 = !DILocation(line: 148, column: 17, scope: !38)
!100 = !DILocation(line: 149, column: 25, scope: !38)
!101 = !DILocation(line: 155, column: 12, scope: !38)
!102 = !DILocation(line: 158, column: 5, scope: !38)
!103 = distinct !DISubprogram(name: "Parser.parse_isolated_annotation_args", linkageName: "Parser.parse_isolated_annotation_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127}
!105 = !DILocalVariable(name: "transport", scope: !103, file: !1, line: 177, type: !10)
!106 = !DILocalVariable(name: "pool", scope: !103, file: !1, line: 178, type: !10)
!107 = !DILocalVariable(name: "restart", scope: !103, file: !1, line: 179, type: !10)
!108 = !DILocalVariable(name: "timeout_ms", scope: !103, file: !1, line: 180, type: !10)
!109 = !DILocalVariable(name: "max_mem", scope: !103, file: !1, line: 181, type: !10)
!110 = !DILocalVariable(name: "seen_transport", scope: !103, file: !1, line: 183, type: !10)
!111 = !DILocalVariable(name: "seen_pool", scope: !103, file: !1, line: 184, type: !10)
!112 = !DILocalVariable(name: "seen_restart", scope: !103, file: !1, line: 185, type: !10)
!113 = !DILocalVariable(name: "seen_timeout", scope: !103, file: !1, line: 186, type: !10)
!114 = !DILocalVariable(name: "seen_max_mem", scope: !103, file: !1, line: 187, type: !10)
!115 = !DILocalVariable(name: "had_error", scope: !103, file: !1, line: 189, type: !10)
!116 = !DILocalVariable(name: "first", scope: !103, file: !1, line: 190, type: !10)
!117 = !DILocalVariable(name: "iters", scope: !103, file: !1, line: 191, type: !10)
!118 = !DILocalVariable(name: "key_pos", scope: !103, file: !1, line: 220, type: !10)
!119 = !DILocalVariable(name: "key", scope: !103, file: !1, line: 221, type: !10)
!120 = !DILocalVariable(name: "lit", scope: !103, file: !1, line: 269, type: !10)
!121 = !DILocalVariable(name: "pool_res", scope: !103, file: !1, line: 270, type: !10)
!122 = !DILocalVariable(name: "lit", scope: !103, file: !1, line: 312, type: !10)
!123 = !DILocalVariable(name: "timeout_res", scope: !103, file: !1, line: 313, type: !10)
!124 = !DILocalVariable(name: "lit", scope: !103, file: !1, line: 337, type: !10)
!125 = !DILocalVariable(name: "max_mem_res", scope: !103, file: !1, line: 338, type: !10)
!126 = !DILocalVariable(name: "skip", scope: !103, file: !1, line: 360, type: !10)
!127 = !DILocalVariable(name: "s", scope: !103, file: !1, line: 376, type: !10)
!128 = !DILocation(line: 172, column: 13, scope: !103)
!129 = !DILocation(line: 177, column: 9, scope: !103)
!130 = !DILocation(line: 177, scope: !103)
!131 = !DILocation(line: 178, column: 9, scope: !103)
!132 = !DILocation(line: 178, scope: !103)
!133 = !DILocation(line: 179, column: 9, scope: !103)
!134 = !DILocation(line: 179, scope: !103)
!135 = !DILocation(line: 180, column: 9, scope: !103)
!136 = !DILocation(line: 180, scope: !103)
!137 = !DILocation(line: 181, column: 9, scope: !103)
!138 = !DILocation(line: 181, scope: !103)
!139 = !DILocation(line: 183, column: 9, scope: !103)
!140 = !DILocation(line: 183, scope: !103)
!141 = !DILocation(line: 184, column: 9, scope: !103)
!142 = !DILocation(line: 184, scope: !103)
!143 = !DILocation(line: 185, column: 9, scope: !103)
!144 = !DILocation(line: 185, scope: !103)
!145 = !DILocation(line: 186, column: 9, scope: !103)
!146 = !DILocation(line: 186, scope: !103)
!147 = !DILocation(line: 187, column: 9, scope: !103)
!148 = !DILocation(line: 187, scope: !103)
!149 = !DILocation(line: 189, column: 9, scope: !103)
!150 = !DILocation(line: 189, scope: !103)
!151 = !DILocation(line: 190, column: 9, scope: !103)
!152 = !DILocation(line: 190, scope: !103)
!153 = !DILocation(line: 191, column: 9, scope: !103)
!154 = !DILocation(line: 191, scope: !103)
!155 = !DILocation(line: 193, column: 9, scope: !103)
!156 = !DILocation(line: 353, column: 17, scope: !103)
!157 = !DILocation(line: 196, column: 27, scope: !103)
!158 = !DILocation(line: 197, column: 17, scope: !103)
!159 = !DILocation(line: 199, column: 19, scope: !103)
!160 = !DILocation(line: 201, column: 47, scope: !103)
!161 = !DILocation(line: 211, column: 51, scope: !103)
!162 = !DILocation(line: 213, column: 19, scope: !103)
!163 = !DILocation(line: 206, column: 31, scope: !103)
!164 = !DILocation(line: 207, column: 21, scope: !103)
!165 = !DILocation(line: 217, column: 27, scope: !103)
!166 = !DILocation(line: 218, column: 17, scope: !103)
!167 = !DILocation(line: 220, column: 13, scope: !103)
!168 = !DILocation(line: 220, scope: !103)
!169 = !DILocation(line: 221, column: 13, scope: !103)
!170 = !DILocation(line: 221, scope: !103)
!171 = !DILocation(line: 232, column: 17, scope: !103)
!172 = !DILocation(line: 231, column: 27, scope: !103)
!173 = !DILocation(line: 255, column: 21, scope: !103)
!174 = !DILocation(line: 238, column: 31, scope: !103)
!175 = !DILocation(line: 239, column: 21, scope: !103)
!176 = !DILocation(line: 241, column: 32, scope: !103)
!177 = !DILocation(line: 244, column: 31, scope: !103)
!178 = !DILocation(line: 245, column: 21, scope: !103)
!179 = !DILocation(line: 247, column: 27, scope: !103)
!180 = !DILocation(line: 254, column: 31, scope: !103)
!181 = !DILocation(line: 280, column: 21, scope: !103)
!182 = !DILocation(line: 260, column: 31, scope: !103)
!183 = !DILocation(line: 261, column: 21, scope: !103)
!184 = !DILocation(line: 263, column: 27, scope: !103)
!185 = !DILocation(line: 266, column: 31, scope: !103)
!186 = !DILocation(line: 267, column: 21, scope: !103)
!187 = !DILocation(line: 269, column: 17, scope: !103)
!188 = !DILocation(line: 269, scope: !103)
!189 = !DILocation(line: 270, column: 17, scope: !103)
!190 = !DILocation(line: 270, scope: !103)
!191 = !DILocation(line: 273, column: 31, scope: !103)
!192 = !DILocation(line: 274, column: 21, scope: !103)
!193 = !DILocation(line: 276, column: 22, scope: !103)
!194 = !DILocation(line: 279, column: 31, scope: !103)
!195 = !DILocation(line: 298, column: 21, scope: !103)
!196 = !DILocation(line: 285, column: 31, scope: !103)
!197 = !DILocation(line: 286, column: 21, scope: !103)
!198 = !DILocation(line: 288, column: 30, scope: !103)
!199 = !DILocation(line: 290, column: 29, scope: !103)
!200 = !DILocation(line: 293, column: 29, scope: !103)
!201 = !DILocation(line: 297, column: 31, scope: !103)
!202 = !DILocation(line: 323, column: 21, scope: !103)
!203 = !DILocation(line: 303, column: 31, scope: !103)
!204 = !DILocation(line: 304, column: 21, scope: !103)
!205 = !DILocation(line: 306, column: 30, scope: !103)
!206 = !DILocation(line: 309, column: 31, scope: !103)
!207 = !DILocation(line: 310, column: 21, scope: !103)
!208 = !DILocation(line: 312, column: 17, scope: !103)
!209 = !DILocation(line: 312, scope: !103)
!210 = !DILocation(line: 313, column: 17, scope: !103)
!211 = !DILocation(line: 313, scope: !103)
!212 = !DILocation(line: 316, column: 31, scope: !103)
!213 = !DILocation(line: 317, column: 21, scope: !103)
!214 = !DILocation(line: 319, column: 28, scope: !103)
!215 = !DILocation(line: 322, column: 31, scope: !103)
!216 = !DILocation(line: 348, column: 21, scope: !103)
!217 = !DILocation(line: 352, column: 27, scope: !103)
!218 = !DILocation(line: 328, column: 31, scope: !103)
!219 = !DILocation(line: 329, column: 21, scope: !103)
!220 = !DILocation(line: 331, column: 30, scope: !103)
!221 = !DILocation(line: 334, column: 31, scope: !103)
!222 = !DILocation(line: 335, column: 21, scope: !103)
!223 = !DILocation(line: 337, column: 17, scope: !103)
!224 = !DILocation(line: 337, scope: !103)
!225 = !DILocation(line: 338, column: 17, scope: !103)
!226 = !DILocation(line: 338, scope: !103)
!227 = !DILocation(line: 341, column: 31, scope: !103)
!228 = !DILocation(line: 342, column: 21, scope: !103)
!229 = !DILocation(line: 344, column: 25, scope: !103)
!230 = !DILocation(line: 347, column: 31, scope: !103)
!231 = !DILocation(line: 360, column: 13, scope: !103)
!232 = !DILocation(line: 360, scope: !103)
!233 = !DILocation(line: 361, column: 13, scope: !103)
!234 = !DILocation(line: 366, column: 13, scope: !103)
!235 = !DILocation(line: 363, column: 22, scope: !103)
!236 = !DILocation(line: 371, column: 13, scope: !103)
!237 = !DILocation(line: 376, column: 9, scope: !103)
!238 = !DILocation(line: 376, scope: !103)
!239 = !DILocation(line: 377, column: 11, scope: !103)
!240 = !DILocation(line: 378, column: 11, scope: !103)
!241 = !DILocation(line: 379, column: 11, scope: !103)
!242 = !DILocation(line: 380, column: 11, scope: !103)
!243 = !DILocation(line: 381, column: 11, scope: !103)
!244 = !DILocation(line: 382, column: 11, scope: !103)
!245 = !DILocation(line: 383, column: 11, scope: !103)
!246 = !DILocation(line: 384, column: 11, scope: !103)
!247 = !DILocation(line: 385, column: 9, scope: !103)
