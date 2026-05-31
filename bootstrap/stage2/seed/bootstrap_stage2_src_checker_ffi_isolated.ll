; ModuleID = 'bootstrap/stage2/src/checker/ffi_isolated.vl'
source_filename = "bootstrap/stage2/src/checker/ffi_isolated.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"h\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"m\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"e\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"p\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"n\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"isolated:\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"transport=\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"shmem\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"pool=\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"restart=\00" }>
@.vstr.25 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"timeout_ms=\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"max_mem=\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

define i64 @IsolatedConfigDecoded.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @IsolatedConfigDecoded.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_transport(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %transport = load i64, ptr %f.ptr, align 8
  ret i64 %transport
}

define i64 @IsolatedConfigDecoded.__field_set_transport(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_worker_pool(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %worker_pool = load i64, ptr %f.ptr, align 8
  ret i64 %worker_pool
}

define i64 @IsolatedConfigDecoded.__field_set_worker_pool(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_restart_on_crash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %restart_on_crash = load i64, ptr %f.ptr, align 8
  ret i64 %restart_on_crash
}

define i64 @IsolatedConfigDecoded.__field_set_restart_on_crash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %timeout_ms = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_ms
}

define i64 @IsolatedConfigDecoded.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_max_memory_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %max_memory_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_bytes
}

define i64 @IsolatedConfigDecoded.__field_set_max_memory_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @__ffi_iso_default_decoded() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 0, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @__ffi_str_starts_with(i64 %0, i64 %1) !dbg !6 {
entry:
  %s = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %s, align 8, !dbg !5
  %prefix = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %prefix, align 8, !dbg !5
  %s1 = load i64, ptr %s, align 8, !dbg !12, !tbaa !13
  %call = call i64 @strlen(i64 %s1), !dbg !12
  %sn = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %sn, align 8, !dbg !12
    #dbg_declare(ptr %sn, !8, !DIExpression(), !17)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !18, !tbaa !13
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !18
  %pn = alloca i64, align 8, !dbg !18
  store i64 %call3, ptr %pn, align 8, !dbg !18
    #dbg_declare(ptr %pn, !10, !DIExpression(), !19)
  %gt = icmp sgt i64 %call3, %call, !dbg !18
  %gt.i64 = zext i1 %gt to i64, !dbg !18
  %cond = trunc i64 %gt.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 0, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21, !tbaa !13
    #dbg_declare(ptr %i, !11, !DIExpression(), !22)
  br label %while.cond, !dbg !23

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !23, !tbaa !13
  %lt = icmp slt i64 %i4, %call3, !dbg !23
  %lt.i64 = zext i1 %lt to i64, !dbg !23
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !23
  br i1 %cond5, label %while.body, label %while.end, !dbg !23

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !23, !tbaa !13
  %i7 = load i64, ptr %i, align 8, !dbg !23, !tbaa !13
  %call8 = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !23
  %prefix9 = load i64, ptr %prefix, align 8, !dbg !23, !tbaa !13
  %i10 = load i64, ptr %i, align 8, !dbg !23, !tbaa !13
  %call11 = call i64 @byte_at(i64 %prefix9, i64 %i10), !dbg !23
  %ne = icmp ne i64 %call8, %call11, !dbg !23
  %ne.i64 = zext i1 %ne to i64, !dbg !23
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !23
  br i1 %cond12, label %then13, label %else14, !dbg !23

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !24

then13:                                           ; preds = %while.body
  ret i64 0, !dbg !25

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !25

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 8, !dbg !26, !tbaa !13
  %add = add i64 %i16, 1, !dbg !26
  store i64 %add, ptr %i, align 8, !dbg !26, !tbaa !13
  br label %while.cond, !dbg !26
}

define i64 @IsoU64.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !24
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %ok = load i64, ptr %f.ptr, align 8, !dbg !24
  ret i64 %ok, !dbg !24
}

define i64 @IsoU64.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !24
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  store i64 %1, ptr %f.ptr, align 8, !dbg !24
  ret i64 0, !dbg !24
}

define i64 @IsoU64.__field_get_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !24
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  %val = load i64, ptr %f.ptr, align 8, !dbg !24
  ret i64 %val, !dbg !24
}

define i64 @IsoU64.__field_set_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !24
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  store i64 %1, ptr %f.ptr, align 8, !dbg !24
  ret i64 0, !dbg !24
}

define internal i64 @__ffi_iso_parse_u64_range(i64 %0, i64 %1, i64 %2) !dbg !27 {
entry:
  %s = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %s, align 8, !dbg !24
  %start = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %start, align 8, !dbg !24
  %end = alloca i64, align 8, !dbg !24
  store i64 %2, ptr %end, align 8, !dbg !24
  %val = alloca i64, align 8, !dbg !36
  store i64 0, ptr %val, align 8, !dbg !36, !tbaa !13
    #dbg_declare(ptr %val, !29, !DIExpression(), !37)
  %i = alloca i64, align 8, !dbg !38
  %start1 = load i64, ptr %start, align 8, !dbg !38, !tbaa !13
  store i64 %start1, ptr %i, align 8, !dbg !38, !tbaa !13
    #dbg_declare(ptr %i, !30, !DIExpression(), !39)
  %seen = alloca i64, align 8, !dbg !40
  store i64 0, ptr %seen, align 8, !dbg !40, !tbaa !13
    #dbg_declare(ptr %seen, !31, !DIExpression(), !41)
  %end2 = load i64, ptr %end, align 8, !dbg !40, !tbaa !13
  %start3 = load i64, ptr %start, align 8, !dbg !40, !tbaa !13
  %le = icmp sle i64 %end2, %start3, !dbg !40
  %le.i64 = zext i1 %le to i64, !dbg !40
  %cond = trunc i64 %le.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !42
  store i64 0, ptr %field, align 8, !dbg !42
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !42
  store i64 0, ptr %field4, align 8, !dbg !42
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !42
  ret i64 %struct.i64, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %merge36, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !43, !tbaa !13
  %end6 = load i64, ptr %end, align 8, !dbg !43, !tbaa !13
  %lt = icmp slt i64 %i5, %end6, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond7, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %s8 = load i64, ptr %s, align 8, !dbg !44, !tbaa !13
  %i9 = load i64, ptr %i, align 8, !dbg !44, !tbaa !13
  %call = call i64 @byte_at(i64 %s8, i64 %i9), !dbg !44
  %c = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %c, align 8, !dbg !44
    #dbg_declare(ptr %c, !32, !DIExpression(), !45)
  %lt10 = icmp slt i64 %call, 48, !dbg !44
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !44
  %or.l = trunc i64 %lt.i6411 to i1, !dbg !44
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !44

while.end:                                        ; preds = %while.cond
  %seen43 = load i64, ptr %seen, align 8, !dbg !46, !tbaa !13
  %eq = icmp eq i64 %seen43, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond44 = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond44, label %then45, label %else46, !dbg !46

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call, 57, !dbg !44
  %gt.i64 = zext i1 %gt to i64, !dbg !44
  br label %or.merge, !dbg !44

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !44
  %cond12 = trunc i64 %or to i1, !dbg !44
  br i1 %cond12, label %then13, label %else14, !dbg !44

then13:                                           ; preds = %or.merge
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !47
  store i64 0, ptr %field17, align 8, !dbg !47
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !47
  store i64 0, ptr %field18, align 8, !dbg !47
  %struct.i6419 = ptrtoint ptr %struct16 to i64, !dbg !47
  ret i64 %struct.i6419, !dbg !47

else14:                                           ; preds = %or.merge
  br label %merge15, !dbg !47

merge15:                                          ; preds = %else14
  %sub = sub i64 %call, 48, !dbg !48
  %digit = alloca i64, align 8, !dbg !48
  store i64 %sub, ptr %digit, align 8, !dbg !48
    #dbg_declare(ptr %digit, !33, !DIExpression(), !49)
  %val20 = load i64, ptr %val, align 8, !dbg !50, !tbaa !13
  %mul = mul i64 %val20, 10, !dbg !50
  %mul21 = alloca i64, align 8, !dbg !50
  store i64 %mul, ptr %mul21, align 8, !dbg !50
    #dbg_declare(ptr %mul21, !34, !DIExpression(), !51)
  %div = sdiv i64 %mul, 10, !dbg !50
  %val22 = load i64, ptr %val, align 8, !dbg !50, !tbaa !13
  %ne = icmp ne i64 %div, %val22, !dbg !50
  %ne.i64 = zext i1 %ne to i64, !dbg !50
  %cond23 = trunc i64 %ne.i64 to i1, !dbg !50
  br i1 %cond23, label %then24, label %else25, !dbg !50

then24:                                           ; preds = %merge15
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %field28 = getelementptr inbounds nuw { i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !52
  store i64 0, ptr %field28, align 8, !dbg !52
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !52
  store i64 0, ptr %field29, align 8, !dbg !52
  %struct.i6430 = ptrtoint ptr %struct27 to i64, !dbg !52
  ret i64 %struct.i6430, !dbg !52

else25:                                           ; preds = %merge15
  br label %merge26, !dbg !52

merge26:                                          ; preds = %else25
  %add = add i64 %mul, %sub, !dbg !53
  %next = alloca i64, align 8, !dbg !53
  store i64 %add, ptr %next, align 8, !dbg !53
    #dbg_declare(ptr %next, !35, !DIExpression(), !54)
  %lt31 = icmp slt i64 %add, %mul, !dbg !53
  %lt.i6432 = zext i1 %lt31 to i64, !dbg !53
  %cond33 = trunc i64 %lt.i6432 to i1, !dbg !53
  br i1 %cond33, label %then34, label %else35, !dbg !53

then34:                                           ; preds = %merge26
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !55
  store i64 0, ptr %field38, align 8, !dbg !55
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !55
  store i64 0, ptr %field39, align 8, !dbg !55
  %struct.i6440 = ptrtoint ptr %struct37 to i64, !dbg !55
  ret i64 %struct.i6440, !dbg !55

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !55

merge36:                                          ; preds = %else35
  store i64 %add, ptr %val, align 8, !dbg !56, !tbaa !13
  store i64 1, ptr %seen, align 8, !dbg !57, !tbaa !13
  %i41 = load i64, ptr %i, align 8, !dbg !46, !tbaa !13
  %add42 = add i64 %i41, 1, !dbg !46
  store i64 %add42, ptr %i, align 8, !dbg !46, !tbaa !13
  br label %while.cond, !dbg !46

then45:                                           ; preds = %while.end
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !58
  store i64 0, ptr %field49, align 8, !dbg !58
  %field50 = getelementptr inbounds nuw { i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !58
  store i64 0, ptr %field50, align 8, !dbg !58
  %struct.i6451 = ptrtoint ptr %struct48 to i64, !dbg !58
  ret i64 %struct.i6451, !dbg !58

else46:                                           ; preds = %while.end
  br label %merge47, !dbg !58

merge47:                                          ; preds = %else46
  %struct52 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %field53 = getelementptr inbounds nuw { i64, i64 }, ptr %struct52, i32 0, i32 0, !dbg !59
  store i64 1, ptr %field53, align 8, !dbg !59
  %val54 = load i64, ptr %val, align 8, !dbg !59, !tbaa !13
  %field55 = getelementptr inbounds nuw { i64, i64 }, ptr %struct52, i32 0, i32 1, !dbg !59
  store i64 %val54, ptr %field55, align 8, !dbg !59
  %struct.i6456 = ptrtoint ptr %struct52 to i64, !dbg !59
  ret i64 %struct.i6456, !dbg !59
}

define internal i64 @__ffi_iso_match_lit(i64 %0, i64 %1, i64 %2) !dbg !60 {
entry:
  %s = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %s, align 8, !dbg !59
  %start = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %start, align 8, !dbg !59
  %lit = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %lit, align 8, !dbg !59
  %s1 = load i64, ptr %s, align 8, !dbg !65, !tbaa !13
  %call = call i64 @strlen(i64 %s1), !dbg !65
  %sn = alloca i64, align 8, !dbg !65
  store i64 %call, ptr %sn, align 8, !dbg !65
    #dbg_declare(ptr %sn, !62, !DIExpression(), !66)
  %lit2 = load i64, ptr %lit, align 8, !dbg !67, !tbaa !13
  %call3 = call i64 @strlen(i64 %lit2), !dbg !67
  %ln = alloca i64, align 8, !dbg !67
  store i64 %call3, ptr %ln, align 8, !dbg !67
    #dbg_declare(ptr %ln, !63, !DIExpression(), !68)
  %start4 = load i64, ptr %start, align 8, !dbg !67, !tbaa !13
  %add = add i64 %start4, %call3, !dbg !67
  %gt = icmp sgt i64 %add, %call, !dbg !67
  %gt.i64 = zext i1 %gt to i64, !dbg !67
  %cond = trunc i64 %gt.i64 to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret i64 0, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70, !tbaa !13
    #dbg_declare(ptr %i, !64, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %merge18, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !72, !tbaa !13
  %lt = icmp slt i64 %i5, %call3, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond6, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %s7 = load i64, ptr %s, align 8, !dbg !72, !tbaa !13
  %start8 = load i64, ptr %start, align 8, !dbg !72, !tbaa !13
  %i9 = load i64, ptr %i, align 8, !dbg !72, !tbaa !13
  %add10 = add i64 %start8, %i9, !dbg !72
  %call11 = call i64 @byte_at(i64 %s7, i64 %add10), !dbg !72
  %lit12 = load i64, ptr %lit, align 8, !dbg !72, !tbaa !13
  %i13 = load i64, ptr %i, align 8, !dbg !72, !tbaa !13
  %call14 = call i64 @byte_at(i64 %lit12, i64 %i13), !dbg !72
  %ne = icmp ne i64 %call11, %call14, !dbg !72
  %ne.i64 = zext i1 %ne to i64, !dbg !72
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !72
  br i1 %cond15, label %then16, label %else17, !dbg !72

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !73

then16:                                           ; preds = %while.body
  ret i64 0, !dbg !74

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !74

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !75, !tbaa !13
  %add20 = add i64 %i19, 1, !dbg !75
  store i64 %add20, ptr %i, align 8, !dbg !75, !tbaa !13
  br label %while.cond, !dbg !75
}

define internal i64 @__ffi_iso_find_semi(i64 %0, i64 %1) !dbg !76 {
entry:
  %s = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %s, align 8, !dbg !73
  %start = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %start, align 8, !dbg !73
  %s1 = load i64, ptr %s, align 8, !dbg !80, !tbaa !13
  %call = call i64 @strlen(i64 %s1), !dbg !80
  %sn = alloca i64, align 8, !dbg !80
  store i64 %call, ptr %sn, align 8, !dbg !80
    #dbg_declare(ptr %sn, !78, !DIExpression(), !81)
  %i = alloca i64, align 8, !dbg !82
  %start2 = load i64, ptr %start, align 8, !dbg !82, !tbaa !13
  store i64 %start2, ptr %i, align 8, !dbg !82, !tbaa !13
    #dbg_declare(ptr %i, !79, !DIExpression(), !83)
  br label %while.cond, !dbg !84

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !84, !tbaa !13
  %lt = icmp slt i64 %i3, %call, !dbg !84
  %lt.i64 = zext i1 %lt to i64, !dbg !84
  %cond = trunc i64 %lt.i64 to i1, !dbg !84
  br i1 %cond, label %while.body, label %while.end, !dbg !84

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !84, !tbaa !13
  %i5 = load i64, ptr %i, align 8, !dbg !84, !tbaa !13
  %call6 = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !84
  %eq = icmp eq i64 %call6, 59, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond7, label %then, label %else, !dbg !84

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !85

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !86, !tbaa !13
  ret i64 %i8, !dbg !86

else:                                             ; preds = %while.body
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !87, !tbaa !13
  %add = add i64 %i9, 1, !dbg !87
  store i64 %add, ptr %i, align 8, !dbg !87, !tbaa !13
  br label %while.cond, !dbg !87
}

define internal i64 @__ffi_iso_substr(i64 %0, i64 %1, i64 %2) !dbg !88 {
entry:
  %s = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %s, align 8, !dbg !85
  %start = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %start, align 8, !dbg !85
  %end = alloca i64, align 8, !dbg !85
  store i64 %2, ptr %end, align 8, !dbg !85
  %out = alloca i64, align 8, !dbg !92
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !92, !tbaa !13
    #dbg_declare(ptr %out, !90, !DIExpression(), !93)
  %i = alloca i64, align 8, !dbg !94
  %start1 = load i64, ptr %start, align 8, !dbg !94, !tbaa !13
  store i64 %start1, ptr %i, align 8, !dbg !94, !tbaa !13
    #dbg_declare(ptr %i, !91, !DIExpression(), !95)
  br label %while.cond, !dbg !96

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !96, !tbaa !13
  %end3 = load i64, ptr %end, align 8, !dbg !96, !tbaa !13
  %lt = icmp slt i64 %i2, %end3, !dbg !96
  %lt.i64 = zext i1 %lt to i64, !dbg !96
  %cond = trunc i64 %lt.i64 to i1, !dbg !96
  br i1 %cond, label %while.body, label %while.end, !dbg !96

while.body:                                       ; preds = %while.cond
  %out4 = load i64, ptr %out, align 8, !dbg !97, !tbaa !13
  %s5 = load i64, ptr %s, align 8, !dbg !97, !tbaa !13
  %i6 = load i64, ptr %i, align 8, !dbg !97, !tbaa !13
  %call = call i64 @byte_at(i64 %s5, i64 %i6), !dbg !97
  %call7 = call i64 @__ffi_iso_byte_to_str(i64 %call), !dbg !97
  %call8 = call i64 @__vela_string_concat(i64 %out4, i64 %call7), !dbg !97
  store i64 %call8, ptr %out, align 8, !dbg !97, !tbaa !13
  %i9 = load i64, ptr %i, align 8, !dbg !98, !tbaa !13
  %add = add i64 %i9, 1, !dbg !98
  store i64 %add, ptr %i, align 8, !dbg !98, !tbaa !13
  br label %while.cond, !dbg !98

while.end:                                        ; preds = %while.cond
  %out10 = load i64, ptr %out, align 8, !dbg !99, !tbaa !13
  ret i64 %out10, !dbg !99
}

define internal i64 @__ffi_iso_byte_to_str(i64 %0) !dbg !100 {
entry:
  %b = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %b, align 8, !dbg !99
  %b1 = load i64, ptr %b, align 8, !dbg !99, !tbaa !13
  %eq = icmp eq i64 %b1, 115, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !101, !tbaa !13
  %eq3 = icmp eq i64 %b2, 104, !dbg !101
  %eq.i644 = zext i1 %eq3 to i64, !dbg !101
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !101
  br i1 %cond5, label %then6, label %else7, !dbg !101

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !102

else7:                                            ; preds = %merge
  br label %merge8, !dbg !102

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !102, !tbaa !13
  %eq10 = icmp eq i64 %b9, 109, !dbg !102
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !102
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !102
  br i1 %cond12, label %then13, label %else14, !dbg !102

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !103

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !103

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !103, !tbaa !13
  %eq17 = icmp eq i64 %b16, 101, !dbg !103
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !103
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !103
  br i1 %cond19, label %then20, label %else21, !dbg !103

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !104

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !104

merge22:                                          ; preds = %else21
  %b23 = load i64, ptr %b, align 8, !dbg !104, !tbaa !13
  %eq24 = icmp eq i64 %b23, 112, !dbg !104
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !104
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !104
  br i1 %cond26, label %then27, label %else28, !dbg !104

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !105

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !105

merge29:                                          ; preds = %else28
  %b30 = load i64, ptr %b, align 8, !dbg !105, !tbaa !13
  %eq31 = icmp eq i64 %b30, 105, !dbg !105
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !105
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !105
  br i1 %cond33, label %then34, label %else35, !dbg !105

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !106

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !106

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !106, !tbaa !13
  %eq38 = icmp eq i64 %b37, 110, !dbg !106
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !106
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !106
  br i1 %cond40, label %then41, label %else42, !dbg !106

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !107

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !107

merge43:                                          ; preds = %else42
  %b44 = load i64, ptr %b, align 8, !dbg !107, !tbaa !13
  %eq45 = icmp eq i64 %b44, 48, !dbg !107
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !107
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !107
  br i1 %cond47, label %then48, label %else49, !dbg !107

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !108

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !108

merge50:                                          ; preds = %else49
  %b51 = load i64, ptr %b, align 8, !dbg !108, !tbaa !13
  %eq52 = icmp eq i64 %b51, 49, !dbg !108
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !108
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !108
  br i1 %cond54, label %then55, label %else56, !dbg !108

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !109

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !109

merge57:                                          ; preds = %else56
  %b58 = load i64, ptr %b, align 8, !dbg !109, !tbaa !13
  %eq59 = icmp eq i64 %b58, 50, !dbg !109
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !109
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !109
  br i1 %cond61, label %then62, label %else63, !dbg !109

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !110

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !110

merge64:                                          ; preds = %else63
  %b65 = load i64, ptr %b, align 8, !dbg !110, !tbaa !13
  %eq66 = icmp eq i64 %b65, 51, !dbg !110
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !110
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !110
  br i1 %cond68, label %then69, label %else70, !dbg !110

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !111

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !111

merge71:                                          ; preds = %else70
  %b72 = load i64, ptr %b, align 8, !dbg !111, !tbaa !13
  %eq73 = icmp eq i64 %b72, 52, !dbg !111
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !111
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !111
  br i1 %cond75, label %then76, label %else77, !dbg !111

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !112

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !112

merge78:                                          ; preds = %else77
  %b79 = load i64, ptr %b, align 8, !dbg !112, !tbaa !13
  %eq80 = icmp eq i64 %b79, 53, !dbg !112
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !112
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !112
  br i1 %cond82, label %then83, label %else84, !dbg !112

then83:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !113

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !113

merge85:                                          ; preds = %else84
  %b86 = load i64, ptr %b, align 8, !dbg !113, !tbaa !13
  %eq87 = icmp eq i64 %b86, 54, !dbg !113
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !113
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !113
  br i1 %cond89, label %then90, label %else91, !dbg !113

then90:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !114

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !114

merge92:                                          ; preds = %else91
  %b93 = load i64, ptr %b, align 8, !dbg !114, !tbaa !13
  %eq94 = icmp eq i64 %b93, 55, !dbg !114
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !114
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !114
  br i1 %cond96, label %then97, label %else98, !dbg !114

then97:                                           ; preds = %merge92
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !115

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !115

merge99:                                          ; preds = %else98
  %b100 = load i64, ptr %b, align 8, !dbg !115, !tbaa !13
  %eq101 = icmp eq i64 %b100, 56, !dbg !115
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !115
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !115
  br i1 %cond103, label %then104, label %else105, !dbg !115

then104:                                          ; preds = %merge99
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !116

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !116

merge106:                                         ; preds = %else105
  %b107 = load i64, ptr %b, align 8, !dbg !116, !tbaa !13
  %eq108 = icmp eq i64 %b107, 57, !dbg !116
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !116
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !116
  br i1 %cond110, label %then111, label %else112, !dbg !116

then111:                                          ; preds = %merge106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !117

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !117

merge113:                                         ; preds = %else112
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !118
}

define i64 @decode_isolated_encoded(i64 %0) !dbg !119 {
entry:
  %encoded = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %encoded, align 8, !dbg !118
  %out = alloca i64, align 8, !dbg !130
  %call = call i64 @__ffi_iso_default_decoded(), !dbg !130
  store i64 %call, ptr %out, align 8, !dbg !130, !tbaa !13
    #dbg_declare(ptr %out, !121, !DIExpression(), !131)
  %encoded1 = load i64, ptr %encoded, align 8, !dbg !130, !tbaa !13
  %call2 = call i64 @__ffi_str_starts_with(i64 %encoded1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !130
  %eq = icmp eq i64 %call2, 0, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %entry
  %out3 = load i64, ptr %out, align 8, !dbg !132, !tbaa !13
  ret i64 %out3, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %pos = alloca i64, align 8, !dbg !133
  store i64 9, ptr %pos, align 8, !dbg !133, !tbaa !13
    #dbg_declare(ptr %pos, !122, !DIExpression(), !134)
  %encoded4 = load i64, ptr %encoded, align 8, !dbg !133, !tbaa !13
  %pos5 = load i64, ptr %pos, align 8, !dbg !133, !tbaa !13
  %call6 = call i64 @__ffi_iso_match_lit(i64 %encoded4, i64 %pos5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !133
  %eq7 = icmp eq i64 %call6, 0, !dbg !133
  %eq.i648 = zext i1 %eq7 to i64, !dbg !133
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !133
  br i1 %cond9, label %then10, label %else11, !dbg !133

then10:                                           ; preds = %merge
  %out13 = load i64, ptr %out, align 8, !dbg !135, !tbaa !13
  ret i64 %out13, !dbg !135

else11:                                           ; preds = %merge
  br label %merge12, !dbg !135

merge12:                                          ; preds = %else11
  %pos14 = load i64, ptr %pos, align 8, !dbg !136, !tbaa !13
  %add = add i64 %pos14, 10, !dbg !136
  store i64 %add, ptr %pos, align 8, !dbg !136, !tbaa !13
  %seg_end = alloca i64, align 8, !dbg !137
  %encoded15 = load i64, ptr %encoded, align 8, !dbg !137, !tbaa !13
  %pos16 = load i64, ptr %pos, align 8, !dbg !137, !tbaa !13
  %call17 = call i64 @__ffi_iso_find_semi(i64 %encoded15, i64 %pos16), !dbg !137
  store i64 %call17, ptr %seg_end, align 8, !dbg !137, !tbaa !13
    #dbg_declare(ptr %seg_end, !123, !DIExpression(), !138)
  %encoded18 = load i64, ptr %encoded, align 8, !dbg !139, !tbaa !13
  %pos19 = load i64, ptr %pos, align 8, !dbg !139, !tbaa !13
  %seg_end20 = load i64, ptr %seg_end, align 8, !dbg !139, !tbaa !13
  %call21 = call i64 @__ffi_iso_substr(i64 %encoded18, i64 %pos19, i64 %seg_end20), !dbg !139
  %transport = alloca i64, align 8, !dbg !139
  store i64 %call21, ptr %transport, align 8, !dbg !139
    #dbg_declare(ptr %transport, !124, !DIExpression(), !140)
  %call22 = call i64 @str_eq(i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !139
  %eq23 = icmp eq i64 %call22, 0, !dbg !139
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !139
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !139
  br i1 %cond25, label %then26, label %else27, !dbg !139

then26:                                           ; preds = %merge12
  %out29 = load i64, ptr %out, align 8, !dbg !141, !tbaa !13
  ret i64 %out29, !dbg !141

else27:                                           ; preds = %merge12
  br label %merge28, !dbg !141

merge28:                                          ; preds = %else27
  %seg_end30 = load i64, ptr %seg_end, align 8, !dbg !142, !tbaa !13
  %add31 = add i64 %seg_end30, 1, !dbg !142
  store i64 %add31, ptr %pos, align 8, !dbg !142, !tbaa !13
  %encoded32 = load i64, ptr %encoded, align 8, !dbg !142, !tbaa !13
  %pos33 = load i64, ptr %pos, align 8, !dbg !142, !tbaa !13
  %call34 = call i64 @__ffi_iso_match_lit(i64 %encoded32, i64 %pos33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !142
  %eq35 = icmp eq i64 %call34, 0, !dbg !142
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !142
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !142
  br i1 %cond37, label %then38, label %else39, !dbg !142

then38:                                           ; preds = %merge28
  %out41 = load i64, ptr %out, align 8, !dbg !143, !tbaa !13
  ret i64 %out41, !dbg !143

else39:                                           ; preds = %merge28
  br label %merge40, !dbg !143

merge40:                                          ; preds = %else39
  %pos42 = load i64, ptr %pos, align 8, !dbg !144, !tbaa !13
  %add43 = add i64 %pos42, 5, !dbg !144
  store i64 %add43, ptr %pos, align 8, !dbg !144, !tbaa !13
  %encoded44 = load i64, ptr %encoded, align 8, !dbg !145, !tbaa !13
  %pos45 = load i64, ptr %pos, align 8, !dbg !145, !tbaa !13
  %call46 = call i64 @__ffi_iso_find_semi(i64 %encoded44, i64 %pos45), !dbg !145
  store i64 %call46, ptr %seg_end, align 8, !dbg !145, !tbaa !13
  %encoded47 = load i64, ptr %encoded, align 8, !dbg !146, !tbaa !13
  %pos48 = load i64, ptr %pos, align 8, !dbg !146, !tbaa !13
  %seg_end49 = load i64, ptr %seg_end, align 8, !dbg !146, !tbaa !13
  %call50 = call i64 @__ffi_iso_parse_u64_range(i64 %encoded47, i64 %pos48, i64 %seg_end49), !dbg !146
  %pool = alloca i64, align 8, !dbg !146
  store i64 %call50, ptr %pool, align 8, !dbg !146
    #dbg_declare(ptr %pool, !125, !DIExpression(), !147)
  %s.ptr = inttoptr i64 %call50 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !146
  %ok = load i64, ptr %field, align 8, !dbg !146
  %eq51 = icmp eq i64 %ok, 0, !dbg !146
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !146
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !146
  br i1 %cond53, label %then54, label %else55, !dbg !146

then54:                                           ; preds = %merge40
  %out57 = load i64, ptr %out, align 8, !dbg !148, !tbaa !13
  ret i64 %out57, !dbg !148

else55:                                           ; preds = %merge40
  br label %merge56, !dbg !148

merge56:                                          ; preds = %else55
  %s.ptr58 = inttoptr i64 %call50 to ptr, !dbg !148
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !148
  %val = load i64, ptr %field59, align 8, !dbg !148
  %eq60 = icmp eq i64 %val, 0, !dbg !148
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !148
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !148
  br i1 %cond62, label %then63, label %else64, !dbg !148

then63:                                           ; preds = %merge56
  %out66 = load i64, ptr %out, align 8, !dbg !149, !tbaa !13
  ret i64 %out66, !dbg !149

else64:                                           ; preds = %merge56
  br label %merge65, !dbg !149

merge65:                                          ; preds = %else64
  %seg_end67 = load i64, ptr %seg_end, align 8, !dbg !150, !tbaa !13
  %add68 = add i64 %seg_end67, 1, !dbg !150
  store i64 %add68, ptr %pos, align 8, !dbg !150, !tbaa !13
  %encoded69 = load i64, ptr %encoded, align 8, !dbg !150, !tbaa !13
  %pos70 = load i64, ptr %pos, align 8, !dbg !150, !tbaa !13
  %call71 = call i64 @__ffi_iso_match_lit(i64 %encoded69, i64 %pos70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !150
  %eq72 = icmp eq i64 %call71, 0, !dbg !150
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !150
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !150
  br i1 %cond74, label %then75, label %else76, !dbg !150

then75:                                           ; preds = %merge65
  %out78 = load i64, ptr %out, align 8, !dbg !151, !tbaa !13
  ret i64 %out78, !dbg !151

else76:                                           ; preds = %merge65
  br label %merge77, !dbg !151

merge77:                                          ; preds = %else76
  %pos79 = load i64, ptr %pos, align 8, !dbg !152, !tbaa !13
  %add80 = add i64 %pos79, 8, !dbg !152
  store i64 %add80, ptr %pos, align 8, !dbg !152, !tbaa !13
  %encoded81 = load i64, ptr %encoded, align 8, !dbg !153, !tbaa !13
  %pos82 = load i64, ptr %pos, align 8, !dbg !153, !tbaa !13
  %call83 = call i64 @__ffi_iso_find_semi(i64 %encoded81, i64 %pos82), !dbg !153
  store i64 %call83, ptr %seg_end, align 8, !dbg !153, !tbaa !13
  %seg_end84 = load i64, ptr %seg_end, align 8, !dbg !153, !tbaa !13
  %pos85 = load i64, ptr %pos, align 8, !dbg !153, !tbaa !13
  %add86 = add i64 %pos85, 1, !dbg !153
  %ne = icmp ne i64 %seg_end84, %add86, !dbg !153
  %ne.i64 = zext i1 %ne to i64, !dbg !153
  %cond87 = trunc i64 %ne.i64 to i1, !dbg !153
  br i1 %cond87, label %then88, label %else89, !dbg !153

then88:                                           ; preds = %merge77
  %out91 = load i64, ptr %out, align 8, !dbg !154, !tbaa !13
  ret i64 %out91, !dbg !154

else89:                                           ; preds = %merge77
  br label %merge90, !dbg !154

merge90:                                          ; preds = %else89
  %encoded92 = load i64, ptr %encoded, align 8, !dbg !155, !tbaa !13
  %pos93 = load i64, ptr %pos, align 8, !dbg !155, !tbaa !13
  %call94 = call i64 @byte_at(i64 %encoded92, i64 %pos93), !dbg !155
  %rb = alloca i64, align 8, !dbg !155
  store i64 %call94, ptr %rb, align 8, !dbg !155
    #dbg_declare(ptr %rb, !126, !DIExpression(), !156)
  %restart = alloca i64, align 8, !dbg !157
  store i64 0, ptr %restart, align 8, !dbg !157, !tbaa !13
    #dbg_declare(ptr %restart, !127, !DIExpression(), !158)
  %eq95 = icmp eq i64 %call94, 49, !dbg !157
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !157
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !157
  br i1 %cond97, label %then98, label %else99, !dbg !157

then98:                                           ; preds = %merge90
  store i64 1, ptr %restart, align 8, !dbg !159, !tbaa !13
  br label %merge100, !dbg !159

else99:                                           ; preds = %merge90
  %eq101 = icmp eq i64 %call94, 48, !dbg !159
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !159
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !159
  br i1 %cond103, label %then104, label %else105, !dbg !159

merge100:                                         ; preds = %merge106, %then98
  %ifval = phi i64 [ 1, %then98 ], [ 0, %merge106 ], !dbg !160
  %seg_end108 = load i64, ptr %seg_end, align 8, !dbg !161, !tbaa !13
  %add109 = add i64 %seg_end108, 1, !dbg !161
  store i64 %add109, ptr %pos, align 8, !dbg !161, !tbaa !13
  %encoded110 = load i64, ptr %encoded, align 8, !dbg !161, !tbaa !13
  %pos111 = load i64, ptr %pos, align 8, !dbg !161, !tbaa !13
  %call112 = call i64 @__ffi_iso_match_lit(i64 %encoded110, i64 %pos111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !161
  %eq113 = icmp eq i64 %call112, 0, !dbg !161
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !161
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !161
  br i1 %cond115, label %then116, label %else117, !dbg !161

then104:                                          ; preds = %else99
  store i64 0, ptr %restart, align 8, !dbg !162, !tbaa !13
  br label %merge106, !dbg !162

else105:                                          ; preds = %else99
  %out107 = load i64, ptr %out, align 8, !dbg !160, !tbaa !13
  ret i64 %out107, !dbg !160

merge106:                                         ; preds = %then104
  br label %merge100, !dbg !160

then116:                                          ; preds = %merge100
  %out119 = load i64, ptr %out, align 8, !dbg !163, !tbaa !13
  ret i64 %out119, !dbg !163

else117:                                          ; preds = %merge100
  br label %merge118, !dbg !163

merge118:                                         ; preds = %else117
  %pos120 = load i64, ptr %pos, align 8, !dbg !164, !tbaa !13
  %add121 = add i64 %pos120, 11, !dbg !164
  store i64 %add121, ptr %pos, align 8, !dbg !164, !tbaa !13
  %encoded122 = load i64, ptr %encoded, align 8, !dbg !165, !tbaa !13
  %pos123 = load i64, ptr %pos, align 8, !dbg !165, !tbaa !13
  %call124 = call i64 @__ffi_iso_find_semi(i64 %encoded122, i64 %pos123), !dbg !165
  store i64 %call124, ptr %seg_end, align 8, !dbg !165, !tbaa !13
  %encoded125 = load i64, ptr %encoded, align 8, !dbg !166, !tbaa !13
  %pos126 = load i64, ptr %pos, align 8, !dbg !166, !tbaa !13
  %seg_end127 = load i64, ptr %seg_end, align 8, !dbg !166, !tbaa !13
  %call128 = call i64 @__ffi_iso_parse_u64_range(i64 %encoded125, i64 %pos126, i64 %seg_end127), !dbg !166
  %timeout = alloca i64, align 8, !dbg !166
  store i64 %call128, ptr %timeout, align 8, !dbg !166
    #dbg_declare(ptr %timeout, !128, !DIExpression(), !167)
  %s.ptr129 = inttoptr i64 %call128 to ptr, !dbg !166
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr129, i32 0, i32 0, !dbg !166
  %ok131 = load i64, ptr %field130, align 8, !dbg !166
  %eq132 = icmp eq i64 %ok131, 0, !dbg !166
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !166
  %cond134 = trunc i64 %eq.i64133 to i1, !dbg !166
  br i1 %cond134, label %then135, label %else136, !dbg !166

then135:                                          ; preds = %merge118
  %out138 = load i64, ptr %out, align 8, !dbg !168, !tbaa !13
  ret i64 %out138, !dbg !168

else136:                                          ; preds = %merge118
  br label %merge137, !dbg !168

merge137:                                         ; preds = %else136
  %s.ptr139 = inttoptr i64 %call128 to ptr, !dbg !168
  %field140 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr139, i32 0, i32 1, !dbg !168
  %val141 = load i64, ptr %field140, align 8, !dbg !168
  %eq142 = icmp eq i64 %val141, 0, !dbg !168
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !168
  %cond144 = trunc i64 %eq.i64143 to i1, !dbg !168
  br i1 %cond144, label %then145, label %else146, !dbg !168

then145:                                          ; preds = %merge137
  %out148 = load i64, ptr %out, align 8, !dbg !169, !tbaa !13
  ret i64 %out148, !dbg !169

else146:                                          ; preds = %merge137
  br label %merge147, !dbg !169

merge147:                                         ; preds = %else146
  %seg_end149 = load i64, ptr %seg_end, align 8, !dbg !170, !tbaa !13
  %add150 = add i64 %seg_end149, 1, !dbg !170
  store i64 %add150, ptr %pos, align 8, !dbg !170, !tbaa !13
  %encoded151 = load i64, ptr %encoded, align 8, !dbg !170, !tbaa !13
  %pos152 = load i64, ptr %pos, align 8, !dbg !170, !tbaa !13
  %call153 = call i64 @__ffi_iso_match_lit(i64 %encoded151, i64 %pos152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !170
  %eq154 = icmp eq i64 %call153, 0, !dbg !170
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !170
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !170
  br i1 %cond156, label %then157, label %else158, !dbg !170

then157:                                          ; preds = %merge147
  %out160 = load i64, ptr %out, align 8, !dbg !171, !tbaa !13
  ret i64 %out160, !dbg !171

else158:                                          ; preds = %merge147
  br label %merge159, !dbg !171

merge159:                                         ; preds = %else158
  %pos161 = load i64, ptr %pos, align 8, !dbg !172, !tbaa !13
  %add162 = add i64 %pos161, 8, !dbg !172
  store i64 %add162, ptr %pos, align 8, !dbg !172, !tbaa !13
  %encoded163 = load i64, ptr %encoded, align 8, !dbg !173, !tbaa !13
  %pos164 = load i64, ptr %pos, align 8, !dbg !173, !tbaa !13
  %call165 = call i64 @__ffi_iso_find_semi(i64 %encoded163, i64 %pos164), !dbg !173
  store i64 %call165, ptr %seg_end, align 8, !dbg !173, !tbaa !13
  %seg_end166 = load i64, ptr %seg_end, align 8, !dbg !173, !tbaa !13
  %encoded167 = load i64, ptr %encoded, align 8, !dbg !173, !tbaa !13
  %call168 = call i64 @strlen(i64 %encoded167), !dbg !173
  %ne169 = icmp ne i64 %seg_end166, %call168, !dbg !173
  %ne.i64170 = zext i1 %ne169 to i64, !dbg !173
  %cond171 = trunc i64 %ne.i64170 to i1, !dbg !173
  br i1 %cond171, label %then172, label %else173, !dbg !173

then172:                                          ; preds = %merge159
  %out175 = load i64, ptr %out, align 8, !dbg !174, !tbaa !13
  ret i64 %out175, !dbg !174

else173:                                          ; preds = %merge159
  br label %merge174, !dbg !174

merge174:                                         ; preds = %else173
  %encoded176 = load i64, ptr %encoded, align 8, !dbg !175, !tbaa !13
  %pos177 = load i64, ptr %pos, align 8, !dbg !175, !tbaa !13
  %seg_end178 = load i64, ptr %seg_end, align 8, !dbg !175, !tbaa !13
  %call179 = call i64 @__ffi_iso_parse_u64_range(i64 %encoded176, i64 %pos177, i64 %seg_end178), !dbg !175
  %max_mem = alloca i64, align 8, !dbg !175
  store i64 %call179, ptr %max_mem, align 8, !dbg !175
    #dbg_declare(ptr %max_mem, !129, !DIExpression(), !176)
  %s.ptr180 = inttoptr i64 %call179 to ptr, !dbg !175
  %field181 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr180, i32 0, i32 0, !dbg !175
  %ok182 = load i64, ptr %field181, align 8, !dbg !175
  %eq183 = icmp eq i64 %ok182, 0, !dbg !175
  %eq.i64184 = zext i1 %eq183 to i64, !dbg !175
  %cond185 = trunc i64 %eq.i64184 to i1, !dbg !175
  br i1 %cond185, label %then186, label %else187, !dbg !175

then186:                                          ; preds = %merge174
  %out189 = load i64, ptr %out, align 8, !dbg !177, !tbaa !13
  ret i64 %out189, !dbg !177

else187:                                          ; preds = %merge174
  br label %merge188, !dbg !177

merge188:                                         ; preds = %else187
  %s.ptr190 = inttoptr i64 %call179 to ptr, !dbg !177
  %field191 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr190, i32 0, i32 1, !dbg !177
  %val192 = load i64, ptr %field191, align 8, !dbg !177
  %eq193 = icmp eq i64 %val192, 0, !dbg !177
  %eq.i64194 = zext i1 %eq193 to i64, !dbg !177
  %cond195 = trunc i64 %eq.i64194 to i1, !dbg !177
  br i1 %cond195, label %then196, label %else197, !dbg !177

then196:                                          ; preds = %merge188
  %out199 = load i64, ptr %out, align 8, !dbg !178, !tbaa !13
  ret i64 %out199, !dbg !178

else197:                                          ; preds = %merge188
  br label %merge198, !dbg !178

merge198:                                         ; preds = %else197
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !179
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !179
  store i64 1, ptr %field200, align 8, !dbg !179
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !179
  store i64 %call21, ptr %field201, align 8, !dbg !179
  %s.ptr202 = inttoptr i64 %call50 to ptr, !dbg !179
  %field203 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr202, i32 0, i32 1, !dbg !179
  %val204 = load i64, ptr %field203, align 8, !dbg !179
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !179
  store i64 %val204, ptr %field205, align 8, !dbg !179
  %restart206 = load i64, ptr %restart, align 8, !dbg !179, !tbaa !13
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !179
  store i64 %restart206, ptr %field207, align 8, !dbg !179
  %s.ptr208 = inttoptr i64 %call128 to ptr, !dbg !179
  %field209 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr208, i32 0, i32 1, !dbg !179
  %val210 = load i64, ptr %field209, align 8, !dbg !179
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !179
  store i64 %val210, ptr %field211, align 8, !dbg !179
  %s.ptr212 = inttoptr i64 %call179 to ptr, !dbg !179
  %field213 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr212, i32 0, i32 1, !dbg !179
  %val214 = load i64, ptr %field213, align 8, !dbg !179
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !179
  store i64 %val214, ptr %field215, align 8, !dbg !179
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !179
  ret i64 %struct.i64, !dbg !179
}

declare i64 @str_eq(i64, i64)

define i64 @__ffi_validate_isolated_encoded(i64 %0) !dbg !180 {
entry:
  %encoded = alloca i64, align 8, !dbg !179
  store i64 %0, ptr %encoded, align 8, !dbg !179
  %encoded1 = load i64, ptr %encoded, align 8, !dbg !183, !tbaa !13
  %call = call i64 @decode_isolated_encoded(i64 %encoded1), !dbg !183
  %d = alloca i64, align 8, !dbg !183
  store i64 %call, ptr %d, align 8, !dbg !183
    #dbg_declare(ptr %d, !182, !DIExpression(), !184)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !185
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !185
  %ok = load i64, ptr %field, align 8, !dbg !185
  ret i64 %ok, !dbg !185
}

define i64 @Checker.checker_isolated_encoded_for_fn(i64 %0, i64 %1) !dbg !186 {
entry:
  %self = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %self, align 8, !dbg !185
  %fname = alloca i64, align 8, !dbg !185
  store i64 %1, ptr %fname, align 8, !dbg !185
  %self1 = load i64, ptr %self, align 8, !dbg !189, !tbaa !13
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !189
  %isolated_foreign_fns = load i64, ptr %field, align 8, !dbg !189
  %fname2 = load i64, ptr %fname, align 8, !dbg !189, !tbaa !13
  %call = call i64 @Map.get(i64 %isolated_foreign_fns, i64 %fname2), !dbg !189
  %r = alloca i64, align 8, !dbg !189
  store i64 %call, ptr %r, align 8, !dbg !189
    #dbg_declare(ptr %r, !188, !DIExpression(), !190)
  %match.res = alloca i64, align 8, !dbg !189
  store i64 0, ptr %match.res, align 8, !dbg !189
  %tag = and i64 %call, 255, !dbg !189
  %tag.val = call i64 @Option.Some(), !dbg !189
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !189
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !189

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !191
  ret i64 %match.val, !dbg !191

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !189
  ret i64 %payload, !dbg !192

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !192
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !192
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !192

match.arm3:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !191
}

declare i64 @Map.get(i64, i64)

declare i64 @Option.Some()

declare i64 @Option.None()

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/ffi_isolated.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__ffi_iso_default_decoded", linkageName: "__ffi_iso_default_decoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 46, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "__ffi_str_starts_with", linkageName: "__ffi_str_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "sn", scope: !6, file: !1, line: 61, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "pn", scope: !6, file: !1, line: 62, type: !9)
!11 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 64, type: !9)
!12 = !DILocation(line: 61, column: 5, scope: !6)
!13 = !{!14, !14, i64 0}
!14 = !{!"vela_i64", !15, i64 0}
!15 = !{!"omnipotent_char", !16, i64 0}
!16 = !{!"Vela TBAA"}
!17 = !DILocation(line: 61, scope: !6)
!18 = !DILocation(line: 62, column: 5, scope: !6)
!19 = !DILocation(line: 62, scope: !6)
!20 = !DILocation(line: 63, column: 18, scope: !6)
!21 = !DILocation(line: 64, column: 5, scope: !6)
!22 = !DILocation(line: 64, scope: !6)
!23 = !DILocation(line: 65, column: 5, scope: !6)
!24 = !DILocation(line: 69, column: 5, scope: !6)
!25 = !DILocation(line: 66, column: 50, scope: !6)
!26 = !DILocation(line: 67, column: 11, scope: !6)
!27 = distinct !DISubprogram(name: "__ffi_iso_parse_u64_range", linkageName: "__ffi_iso_parse_u64_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !30, !31, !32, !33, !34, !35}
!29 = !DILocalVariable(name: "val", scope: !27, file: !1, line: 80, type: !9)
!30 = !DILocalVariable(name: "i", scope: !27, file: !1, line: 81, type: !9)
!31 = !DILocalVariable(name: "seen", scope: !27, file: !1, line: 82, type: !9)
!32 = !DILocalVariable(name: "c", scope: !27, file: !1, line: 87, type: !9)
!33 = !DILocalVariable(name: "digit", scope: !27, file: !1, line: 91, type: !9)
!34 = !DILocalVariable(name: "mul", scope: !27, file: !1, line: 92, type: !9)
!35 = !DILocalVariable(name: "next", scope: !27, file: !1, line: 96, type: !9)
!36 = !DILocation(line: 80, column: 5, scope: !27)
!37 = !DILocation(line: 80, scope: !27)
!38 = !DILocation(line: 81, column: 5, scope: !27)
!39 = !DILocation(line: 81, scope: !27)
!40 = !DILocation(line: 82, column: 5, scope: !27)
!41 = !DILocation(line: 82, scope: !27)
!42 = !DILocation(line: 84, column: 9, scope: !27)
!43 = !DILocation(line: 86, column: 5, scope: !27)
!44 = !DILocation(line: 87, column: 9, scope: !27)
!45 = !DILocation(line: 87, scope: !27)
!46 = !DILocation(line: 102, column: 11, scope: !27)
!47 = !DILocation(line: 89, column: 13, scope: !27)
!48 = !DILocation(line: 91, column: 9, scope: !27)
!49 = !DILocation(line: 91, scope: !27)
!50 = !DILocation(line: 92, column: 9, scope: !27)
!51 = !DILocation(line: 92, scope: !27)
!52 = !DILocation(line: 94, column: 13, scope: !27)
!53 = !DILocation(line: 96, column: 9, scope: !27)
!54 = !DILocation(line: 96, scope: !27)
!55 = !DILocation(line: 98, column: 13, scope: !27)
!56 = !DILocation(line: 100, column: 13, scope: !27)
!57 = !DILocation(line: 101, column: 14, scope: !27)
!58 = !DILocation(line: 105, column: 9, scope: !27)
!59 = !DILocation(line: 107, column: 5, scope: !27)
!60 = distinct !DISubprogram(name: "__ffi_iso_match_lit", linkageName: "__ffi_iso_match_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64}
!62 = !DILocalVariable(name: "sn", scope: !60, file: !1, line: 112, type: !9)
!63 = !DILocalVariable(name: "ln", scope: !60, file: !1, line: 113, type: !9)
!64 = !DILocalVariable(name: "i", scope: !60, file: !1, line: 115, type: !9)
!65 = !DILocation(line: 112, column: 5, scope: !60)
!66 = !DILocation(line: 112, scope: !60)
!67 = !DILocation(line: 113, column: 5, scope: !60)
!68 = !DILocation(line: 113, scope: !60)
!69 = !DILocation(line: 114, column: 26, scope: !60)
!70 = !DILocation(line: 115, column: 5, scope: !60)
!71 = !DILocation(line: 115, scope: !60)
!72 = !DILocation(line: 116, column: 5, scope: !60)
!73 = !DILocation(line: 120, column: 5, scope: !60)
!74 = !DILocation(line: 117, column: 55, scope: !60)
!75 = !DILocation(line: 118, column: 11, scope: !60)
!76 = distinct !DISubprogram(name: "__ffi_iso_find_semi", linkageName: "__ffi_iso_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79}
!78 = !DILocalVariable(name: "sn", scope: !76, file: !1, line: 126, type: !9)
!79 = !DILocalVariable(name: "i", scope: !76, file: !1, line: 127, type: !9)
!80 = !DILocation(line: 126, column: 5, scope: !76)
!81 = !DILocation(line: 126, scope: !76)
!82 = !DILocation(line: 127, column: 5, scope: !76)
!83 = !DILocation(line: 127, scope: !76)
!84 = !DILocation(line: 128, column: 5, scope: !76)
!85 = !DILocation(line: 132, column: 5, scope: !76)
!86 = !DILocation(line: 129, column: 34, scope: !76)
!87 = !DILocation(line: 130, column: 11, scope: !76)
!88 = distinct !DISubprogram(name: "__ffi_iso_substr", linkageName: "__ffi_iso_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91}
!90 = !DILocalVariable(name: "out", scope: !88, file: !1, line: 139, type: !9)
!91 = !DILocalVariable(name: "i", scope: !88, file: !1, line: 140, type: !9)
!92 = !DILocation(line: 139, column: 5, scope: !88)
!93 = !DILocation(line: 139, scope: !88)
!94 = !DILocation(line: 140, column: 5, scope: !88)
!95 = !DILocation(line: 140, scope: !88)
!96 = !DILocation(line: 141, column: 5, scope: !88)
!97 = !DILocation(line: 142, column: 13, scope: !88)
!98 = !DILocation(line: 143, column: 11, scope: !88)
!99 = !DILocation(line: 145, column: 5, scope: !88)
!100 = distinct !DISubprogram(name: "__ffi_iso_byte_to_str", linkageName: "__ffi_iso_byte_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 151, column: 19, scope: !100)
!102 = !DILocation(line: 152, column: 19, scope: !100)
!103 = !DILocation(line: 153, column: 19, scope: !100)
!104 = !DILocation(line: 154, column: 19, scope: !100)
!105 = !DILocation(line: 155, column: 19, scope: !100)
!106 = !DILocation(line: 156, column: 19, scope: !100)
!107 = !DILocation(line: 157, column: 19, scope: !100)
!108 = !DILocation(line: 159, column: 18, scope: !100)
!109 = !DILocation(line: 160, column: 18, scope: !100)
!110 = !DILocation(line: 161, column: 18, scope: !100)
!111 = !DILocation(line: 162, column: 18, scope: !100)
!112 = !DILocation(line: 163, column: 18, scope: !100)
!113 = !DILocation(line: 164, column: 18, scope: !100)
!114 = !DILocation(line: 165, column: 18, scope: !100)
!115 = !DILocation(line: 166, column: 18, scope: !100)
!116 = !DILocation(line: 167, column: 18, scope: !100)
!117 = !DILocation(line: 168, column: 18, scope: !100)
!118 = !DILocation(line: 169, column: 5, scope: !100)
!119 = distinct !DISubprogram(name: "decode_isolated_encoded", linkageName: "decode_isolated_encoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !122, !123, !124, !125, !126, !127, !128, !129}
!121 = !DILocalVariable(name: "out", scope: !119, file: !1, line: 181, type: !9)
!122 = !DILocalVariable(name: "pos", scope: !119, file: !1, line: 186, type: !9)
!123 = !DILocalVariable(name: "seg_end", scope: !119, file: !1, line: 191, type: !9)
!124 = !DILocalVariable(name: "transport", scope: !119, file: !1, line: 192, type: !9)
!125 = !DILocalVariable(name: "pool", scope: !119, file: !1, line: 200, type: !9)
!126 = !DILocalVariable(name: "rb", scope: !119, file: !1, line: 210, type: !9)
!127 = !DILocalVariable(name: "restart", scope: !119, file: !1, line: 211, type: !9)
!128 = !DILocalVariable(name: "timeout", scope: !119, file: !1, line: 225, type: !9)
!129 = !DILocalVariable(name: "max_mem", scope: !119, file: !1, line: 235, type: !9)
!130 = !DILocation(line: 181, column: 5, scope: !119)
!131 = !DILocation(line: 181, scope: !119)
!132 = !DILocation(line: 183, column: 9, scope: !119)
!133 = !DILocation(line: 186, column: 5, scope: !119)
!134 = !DILocation(line: 186, scope: !119)
!135 = !DILocation(line: 189, column: 67, scope: !119)
!136 = !DILocation(line: 190, column: 9, scope: !119)
!137 = !DILocation(line: 191, column: 5, scope: !119)
!138 = !DILocation(line: 191, scope: !119)
!139 = !DILocation(line: 192, column: 5, scope: !119)
!140 = !DILocation(line: 192, scope: !119)
!141 = !DILocation(line: 193, column: 46, scope: !119)
!142 = !DILocation(line: 194, column: 9, scope: !119)
!143 = !DILocation(line: 197, column: 62, scope: !119)
!144 = !DILocation(line: 198, column: 9, scope: !119)
!145 = !DILocation(line: 199, column: 13, scope: !119)
!146 = !DILocation(line: 200, column: 5, scope: !119)
!147 = !DILocation(line: 200, scope: !119)
!148 = !DILocation(line: 201, column: 27, scope: !119)
!149 = !DILocation(line: 202, column: 24, scope: !119)
!150 = !DILocation(line: 203, column: 9, scope: !119)
!151 = !DILocation(line: 206, column: 65, scope: !119)
!152 = !DILocation(line: 207, column: 9, scope: !119)
!153 = !DILocation(line: 208, column: 13, scope: !119)
!154 = !DILocation(line: 209, column: 29, scope: !119)
!155 = !DILocation(line: 210, column: 5, scope: !119)
!156 = !DILocation(line: 210, scope: !119)
!157 = !DILocation(line: 211, column: 5, scope: !119)
!158 = !DILocation(line: 211, scope: !119)
!159 = !DILocation(line: 213, column: 17, scope: !119)
!160 = !DILocation(line: 217, column: 9, scope: !119)
!161 = !DILocation(line: 219, column: 9, scope: !119)
!162 = !DILocation(line: 215, column: 17, scope: !119)
!163 = !DILocation(line: 222, column: 68, scope: !119)
!164 = !DILocation(line: 223, column: 9, scope: !119)
!165 = !DILocation(line: 224, column: 13, scope: !119)
!166 = !DILocation(line: 225, column: 5, scope: !119)
!167 = !DILocation(line: 225, scope: !119)
!168 = !DILocation(line: 226, column: 30, scope: !119)
!169 = !DILocation(line: 227, column: 27, scope: !119)
!170 = !DILocation(line: 228, column: 9, scope: !119)
!171 = !DILocation(line: 231, column: 65, scope: !119)
!172 = !DILocation(line: 232, column: 9, scope: !119)
!173 = !DILocation(line: 233, column: 13, scope: !119)
!174 = !DILocation(line: 234, column: 37, scope: !119)
!175 = !DILocation(line: 235, column: 5, scope: !119)
!176 = !DILocation(line: 235, scope: !119)
!177 = !DILocation(line: 236, column: 30, scope: !119)
!178 = !DILocation(line: 237, column: 27, scope: !119)
!179 = !DILocation(line: 239, column: 5, scope: !119)
!180 = distinct !DISubprogram(name: "__ffi_validate_isolated_encoded", linkageName: "__ffi_validate_isolated_encoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182}
!182 = !DILocalVariable(name: "d", scope: !180, file: !1, line: 253, type: !9)
!183 = !DILocation(line: 253, column: 5, scope: !180)
!184 = !DILocation(line: 253, scope: !180)
!185 = !DILocation(line: 254, column: 5, scope: !180)
!186 = distinct !DISubprogram(name: "Checker.checker_isolated_encoded_for_fn", linkageName: "Checker.checker_isolated_encoded_for_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188}
!188 = !DILocalVariable(name: "r", scope: !186, file: !1, line: 264, type: !9)
!189 = !DILocation(line: 264, column: 9, scope: !186)
!190 = !DILocation(line: 264, scope: !186)
!191 = !DILocation(line: 267, column: 30, scope: !186)
!192 = !DILocation(line: 266, column: 33, scope: !186)
