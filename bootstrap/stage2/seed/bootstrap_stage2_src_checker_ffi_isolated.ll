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

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @IsolatedConfigDecoded.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @IsolatedConfigDecoded.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_transport(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %transport = load i64, ptr %f.ptr, align 8
  ret i64 %transport
}

define i64 @IsolatedConfigDecoded.__field_set_transport(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_worker_pool(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %worker_pool = load i64, ptr %f.ptr, align 8
  ret i64 %worker_pool
}

define i64 @IsolatedConfigDecoded.__field_set_worker_pool(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_restart_on_crash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %restart_on_crash = load i64, ptr %f.ptr, align 8
  ret i64 %restart_on_crash
}

define i64 @IsolatedConfigDecoded.__field_set_restart_on_crash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %timeout_ms = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_ms
}

define i64 @IsolatedConfigDecoded.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolatedConfigDecoded.__field_get_max_memory_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %max_memory_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_bytes
}

define i64 @IsolatedConfigDecoded.__field_set_max_memory_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal ptr @__ffi_iso_default_decoded() !dbg !2 {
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
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define i1 @__ffi_str_starts_with(ptr %0, ptr %1) !dbg !6 {
entry:
  %s = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %s, align 8, !dbg !5
  %prefix = alloca ptr, align 8, !dbg !5
  store ptr %1, ptr %prefix, align 8, !dbg !5
  %s1 = load ptr, ptr %s, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !12
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !12
  %call = call i64 @strlen(ptr %a.ptr), !dbg !12
  %sn = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %sn, align 8, !dbg !12
    #dbg_declare(ptr %sn, !8, !DIExpression(), !13)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !14
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !14
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !14
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !14
  %pn = alloca i64, align 8, !dbg !14
  store i64 %call5, ptr %pn, align 8, !dbg !14
    #dbg_declare(ptr %pn, !10, !DIExpression(), !15)
  %gt = icmp sgt i64 %call5, %call, !dbg !14
  %gt.i64 = zext i1 %gt to i64, !dbg !14
  %cond = trunc i64 %gt.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i1 false, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17
    #dbg_declare(ptr %i, !11, !DIExpression(), !18)
  br label %while.cond, !dbg !19

while.cond:                                       ; preds = %merge21, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !19
  %lt = icmp slt i64 %i6, %call5, !dbg !19
  %lt.i64 = zext i1 %lt to i64, !dbg !19
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !19
  br i1 %cond7, label %while.body, label %while.end, !dbg !19

while.body:                                       ; preds = %while.cond
  %s8 = load ptr, ptr %s, align 8, !dbg !19
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !19
  %i10 = load i64, ptr %i, align 8, !dbg !19
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !19
  %call12 = call i64 @byte_at(ptr %a.ptr11, i64 %i10), !dbg !19
  %prefix13 = load ptr, ptr %prefix, align 8, !dbg !19
  %v.i6414 = ptrtoint ptr %prefix13 to i64, !dbg !19
  %i15 = load i64, ptr %i, align 8, !dbg !19
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !19
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %i15), !dbg !19
  %ne = icmp ne i64 %call12, %call17, !dbg !19
  %ne.i64 = zext i1 %ne to i64, !dbg !19
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !19
  br i1 %cond18, label %then19, label %else20, !dbg !19

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !20

then19:                                           ; preds = %while.body
  ret i1 false, !dbg !21

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !21

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !22
  %add = add i64 %i22, 1, !dbg !22
  store i64 %add, ptr %i, align 8, !dbg !22
  br label %while.cond, !dbg !22
}

define i64 @IsoU64.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  %ok = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %ok, !dbg !20
}

define i64 @IsoU64.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define i64 @IsoU64.__field_get_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  %val = load i64, ptr %f.ptr, align 8, !dbg !20
  ret i64 %val, !dbg !20
}

define i64 @IsoU64.__field_set_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !20
  store i64 %1, ptr %f.ptr, align 8, !dbg !20
  ret i64 0, !dbg !20
}

define internal ptr @__ffi_iso_parse_u64_range(ptr %0, i64 %1, i64 %2) !dbg !23 {
entry:
  %s = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %s, align 8, !dbg !20
  %start = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %start, align 8, !dbg !20
  %end = alloca i64, align 8, !dbg !20
  store i64 %2, ptr %end, align 8, !dbg !20
  %val = alloca i64, align 8, !dbg !32
  store i64 0, ptr %val, align 8, !dbg !32
    #dbg_declare(ptr %val, !25, !DIExpression(), !33)
  %i = alloca i64, align 8, !dbg !34
  %start1 = load i64, ptr %start, align 8, !dbg !34
  store i64 %start1, ptr %i, align 8, !dbg !34
    #dbg_declare(ptr %i, !26, !DIExpression(), !35)
  %seen = alloca i64, align 8, !dbg !36
  store i64 0, ptr %seen, align 8, !dbg !36
    #dbg_declare(ptr %seen, !27, !DIExpression(), !37)
  %end2 = load i64, ptr %end, align 8, !dbg !36
  %start3 = load i64, ptr %start, align 8, !dbg !36
  %le = icmp sle i64 %end2, %start3, !dbg !36
  %le.i64 = zext i1 %le to i64, !dbg !36
  %cond = trunc i64 %le.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 0, ptr %field, align 8, !dbg !38
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 0, ptr %field4, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  br label %while.cond, !dbg !39

while.cond:                                       ; preds = %merge38, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !39
  %end6 = load i64, ptr %end, align 8, !dbg !39
  %lt = icmp slt i64 %i5, %end6, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond7, label %while.body, label %while.end, !dbg !39

while.body:                                       ; preds = %while.cond
  %s8 = load ptr, ptr %s, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %s8 to i64, !dbg !40
  %i9 = load i64, ptr %i, align 8, !dbg !40
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !40
  %call = call i64 @byte_at(ptr %a.ptr, i64 %i9), !dbg !40
  %c = alloca i64, align 8, !dbg !40
  store i64 %call, ptr %c, align 8, !dbg !40
    #dbg_declare(ptr %c, !28, !DIExpression(), !41)
  %lt10 = icmp slt i64 %call, 48, !dbg !40
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !40
  %or.l = trunc i64 %lt.i6411 to i1, !dbg !40
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !40

while.end:                                        ; preds = %while.cond
  %seen46 = load i64, ptr %seen, align 8, !dbg !42
  %eq = icmp eq i64 %seen46, 0, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond47 = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond47, label %then48, label %else49, !dbg !42

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call, 57, !dbg !40
  %gt.i64 = zext i1 %gt to i64, !dbg !40
  br label %or.merge, !dbg !40

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !40
  %cond12 = trunc i64 %or to i1, !dbg !40
  br i1 %cond12, label %then13, label %else14, !dbg !40

then13:                                           ; preds = %or.merge
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !43
  store i64 0, ptr %field17, align 8, !dbg !43
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !43
  store i64 0, ptr %field18, align 8, !dbg !43
  %struct.i6419 = ptrtoint ptr %struct16 to i64, !dbg !43
  %ret.ptr20 = inttoptr i64 %struct.i6419 to ptr, !dbg !43
  ret ptr %ret.ptr20, !dbg !43

else14:                                           ; preds = %or.merge
  br label %merge15, !dbg !43

merge15:                                          ; preds = %else14
  %sub = sub i64 %call, 48, !dbg !44
  %digit = alloca i64, align 8, !dbg !44
  store i64 %sub, ptr %digit, align 8, !dbg !44
    #dbg_declare(ptr %digit, !29, !DIExpression(), !45)
  %val21 = load i64, ptr %val, align 8, !dbg !46
  %mul = mul i64 %val21, 10, !dbg !46
  %mul22 = alloca i64, align 8, !dbg !46
  store i64 %mul, ptr %mul22, align 8, !dbg !46
    #dbg_declare(ptr %mul22, !30, !DIExpression(), !47)
  %div = sdiv i64 %mul, 10, !dbg !46
  %val23 = load i64, ptr %val, align 8, !dbg !46
  %ne = icmp ne i64 %div, %val23, !dbg !46
  %ne.i64 = zext i1 %ne to i64, !dbg !46
  %cond24 = trunc i64 %ne.i64 to i1, !dbg !46
  br i1 %cond24, label %then25, label %else26, !dbg !46

then25:                                           ; preds = %merge15
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !48
  store i64 0, ptr %field29, align 8, !dbg !48
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !48
  store i64 0, ptr %field30, align 8, !dbg !48
  %struct.i6431 = ptrtoint ptr %struct28 to i64, !dbg !48
  %ret.ptr32 = inttoptr i64 %struct.i6431 to ptr, !dbg !48
  ret ptr %ret.ptr32, !dbg !48

else26:                                           ; preds = %merge15
  br label %merge27, !dbg !48

merge27:                                          ; preds = %else26
  %add = add i64 %mul, %sub, !dbg !49
  %next = alloca i64, align 8, !dbg !49
  store i64 %add, ptr %next, align 8, !dbg !49
    #dbg_declare(ptr %next, !31, !DIExpression(), !50)
  %lt33 = icmp slt i64 %add, %mul, !dbg !49
  %lt.i6434 = zext i1 %lt33 to i64, !dbg !49
  %cond35 = trunc i64 %lt.i6434 to i1, !dbg !49
  br i1 %cond35, label %then36, label %else37, !dbg !49

then36:                                           ; preds = %merge27
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !51
  store i64 0, ptr %field40, align 8, !dbg !51
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !51
  store i64 0, ptr %field41, align 8, !dbg !51
  %struct.i6442 = ptrtoint ptr %struct39 to i64, !dbg !51
  %ret.ptr43 = inttoptr i64 %struct.i6442 to ptr, !dbg !51
  ret ptr %ret.ptr43, !dbg !51

else37:                                           ; preds = %merge27
  br label %merge38, !dbg !51

merge38:                                          ; preds = %else37
  store i64 %add, ptr %val, align 8, !dbg !52
  store i64 1, ptr %seen, align 8, !dbg !53
  %i44 = load i64, ptr %i, align 8, !dbg !42
  %add45 = add i64 %i44, 1, !dbg !42
  store i64 %add45, ptr %i, align 8, !dbg !42
  br label %while.cond, !dbg !42

then48:                                           ; preds = %while.end
  %struct51 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %field52 = getelementptr inbounds nuw { i64, i64 }, ptr %struct51, i32 0, i32 0, !dbg !54
  store i64 0, ptr %field52, align 8, !dbg !54
  %field53 = getelementptr inbounds nuw { i64, i64 }, ptr %struct51, i32 0, i32 1, !dbg !54
  store i64 0, ptr %field53, align 8, !dbg !54
  %struct.i6454 = ptrtoint ptr %struct51 to i64, !dbg !54
  %ret.ptr55 = inttoptr i64 %struct.i6454 to ptr, !dbg !54
  ret ptr %ret.ptr55, !dbg !54

else49:                                           ; preds = %while.end
  br label %merge50, !dbg !54

merge50:                                          ; preds = %else49
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !55
  store i64 1, ptr %field57, align 8, !dbg !55
  %val58 = load i64, ptr %val, align 8, !dbg !55
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !55
  store i64 %val58, ptr %field59, align 8, !dbg !55
  %struct.i6460 = ptrtoint ptr %struct56 to i64, !dbg !55
  %ret.ptr61 = inttoptr i64 %struct.i6460 to ptr, !dbg !55
  ret ptr %ret.ptr61, !dbg !55
}

define internal i1 @__ffi_iso_match_lit(ptr %0, i64 %1, ptr %2) !dbg !56 {
entry:
  %s = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %s, align 8, !dbg !55
  %start = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %start, align 8, !dbg !55
  %lit = alloca ptr, align 8, !dbg !55
  store ptr %2, ptr %lit, align 8, !dbg !55
  %s1 = load ptr, ptr %s, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !61
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %call = call i64 @strlen(ptr %a.ptr), !dbg !61
  %sn = alloca i64, align 8, !dbg !61
  store i64 %call, ptr %sn, align 8, !dbg !61
    #dbg_declare(ptr %sn, !58, !DIExpression(), !62)
  %lit2 = load ptr, ptr %lit, align 8, !dbg !63
  %v.i643 = ptrtoint ptr %lit2 to i64, !dbg !63
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !63
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !63
  %ln = alloca i64, align 8, !dbg !63
  store i64 %call5, ptr %ln, align 8, !dbg !63
    #dbg_declare(ptr %ln, !59, !DIExpression(), !64)
  %start6 = load i64, ptr %start, align 8, !dbg !63
  %add = add i64 %start6, %call5, !dbg !63
  %gt = icmp sgt i64 %add, %call, !dbg !63
  %gt.i64 = zext i1 %gt to i64, !dbg !63
  %cond = trunc i64 %gt.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i1 false, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !66
  store i64 0, ptr %i, align 8, !dbg !66
    #dbg_declare(ptr %i, !60, !DIExpression(), !67)
  br label %while.cond, !dbg !68

while.cond:                                       ; preds = %merge24, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !68
  %lt = icmp slt i64 %i7, %call5, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond8, label %while.body, label %while.end, !dbg !68

while.body:                                       ; preds = %while.cond
  %s9 = load ptr, ptr %s, align 8, !dbg !68
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !68
  %start11 = load i64, ptr %start, align 8, !dbg !68
  %i12 = load i64, ptr %i, align 8, !dbg !68
  %add13 = add i64 %start11, %i12, !dbg !68
  %a.ptr14 = inttoptr i64 %v.i6410 to ptr, !dbg !68
  %call15 = call i64 @byte_at(ptr %a.ptr14, i64 %add13), !dbg !68
  %lit16 = load ptr, ptr %lit, align 8, !dbg !68
  %v.i6417 = ptrtoint ptr %lit16 to i64, !dbg !68
  %i18 = load i64, ptr %i, align 8, !dbg !68
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !68
  %call20 = call i64 @byte_at(ptr %a.ptr19, i64 %i18), !dbg !68
  %ne = icmp ne i64 %call15, %call20, !dbg !68
  %ne.i64 = zext i1 %ne to i64, !dbg !68
  %cond21 = trunc i64 %ne.i64 to i1, !dbg !68
  br i1 %cond21, label %then22, label %else23, !dbg !68

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !69

then22:                                           ; preds = %while.body
  ret i1 false, !dbg !70

else23:                                           ; preds = %while.body
  br label %merge24, !dbg !70

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !71
  %add26 = add i64 %i25, 1, !dbg !71
  store i64 %add26, ptr %i, align 8, !dbg !71
  br label %while.cond, !dbg !71
}

define internal i64 @__ffi_iso_find_semi(ptr %0, i64 %1) !dbg !72 {
entry:
  %s = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %s, align 8, !dbg !69
  %start = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %start, align 8, !dbg !69
  %s1 = load ptr, ptr %s, align 8, !dbg !76
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !76
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !76
  %call = call i64 @strlen(ptr %a.ptr), !dbg !76
  %sn = alloca i64, align 8, !dbg !76
  store i64 %call, ptr %sn, align 8, !dbg !76
    #dbg_declare(ptr %sn, !74, !DIExpression(), !77)
  %i = alloca i64, align 8, !dbg !78
  %start2 = load i64, ptr %start, align 8, !dbg !78
  store i64 %start2, ptr %i, align 8, !dbg !78
    #dbg_declare(ptr %i, !75, !DIExpression(), !79)
  br label %while.cond, !dbg !80

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !80
  %lt = icmp slt i64 %i3, %call, !dbg !80
  %lt.i64 = zext i1 %lt to i64, !dbg !80
  %cond = trunc i64 %lt.i64 to i1, !dbg !80
  br i1 %cond, label %while.body, label %while.end, !dbg !80

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !80
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !80
  %i6 = load i64, ptr %i, align 8, !dbg !80
  %a.ptr7 = inttoptr i64 %v.i645 to ptr, !dbg !80
  %call8 = call i64 @byte_at(ptr %a.ptr7, i64 %i6), !dbg !80
  %eq = icmp eq i64 %call8, 59, !dbg !80
  %eq.i64 = zext i1 %eq to i64, !dbg !80
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !80
  br i1 %cond9, label %then, label %else, !dbg !80

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !81

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !82
  ret i64 %i10, !dbg !82

else:                                             ; preds = %while.body
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !83
  %add = add i64 %i11, 1, !dbg !83
  store i64 %add, ptr %i, align 8, !dbg !83
  br label %while.cond, !dbg !83
}

define internal ptr @__ffi_iso_substr(ptr %0, i64 %1, i64 %2) !dbg !84 {
entry:
  %s = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %s, align 8, !dbg !81
  %start = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %start, align 8, !dbg !81
  %end = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %end, align 8, !dbg !81
  %out = alloca ptr, align 8, !dbg !88
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !88
    #dbg_declare(ptr %out, !86, !DIExpression(), !89)
  %i = alloca i64, align 8, !dbg !90
  %start1 = load i64, ptr %start, align 8, !dbg !90
  store i64 %start1, ptr %i, align 8, !dbg !90
    #dbg_declare(ptr %i, !87, !DIExpression(), !91)
  br label %while.cond, !dbg !92

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !92
  %end3 = load i64, ptr %end, align 8, !dbg !92
  %lt = icmp slt i64 %i2, %end3, !dbg !92
  %lt.i64 = zext i1 %lt to i64, !dbg !92
  %cond = trunc i64 %lt.i64 to i1, !dbg !92
  br i1 %cond, label %while.body, label %while.end, !dbg !92

while.body:                                       ; preds = %while.cond
  %out4 = load ptr, ptr %out, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %out4 to i64, !dbg !93
  %s5 = load ptr, ptr %s, align 8, !dbg !93
  %v.i646 = ptrtoint ptr %s5 to i64, !dbg !93
  %i7 = load i64, ptr %i, align 8, !dbg !93
  %a.ptr = inttoptr i64 %v.i646 to ptr, !dbg !93
  %call = call i64 @byte_at(ptr %a.ptr, i64 %i7), !dbg !93
  %call8 = call ptr @__ffi_iso_byte_to_str(i64 %call), !dbg !93
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !93
  %a.ptr9 = inttoptr i64 %v.i64 to ptr, !dbg !93
  %a.ptr10 = inttoptr i64 %r.nat to ptr, !dbg !93
  %call11 = call ptr @__vela_string_concat(ptr %a.ptr9, ptr %a.ptr10), !dbg !93
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !93
  store i64 %r.nat12, ptr %out, align 8, !dbg !93
  %i13 = load i64, ptr %i, align 8, !dbg !94
  %add = add i64 %i13, 1, !dbg !94
  store i64 %add, ptr %i, align 8, !dbg !94
  br label %while.cond, !dbg !94

while.end:                                        ; preds = %while.cond
  %out14 = load ptr, ptr %out, align 8, !dbg !95
  %v.i6415 = ptrtoint ptr %out14 to i64, !dbg !95
  %ret.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !95
  ret ptr %ret.ptr, !dbg !95
}

define internal ptr @__ffi_iso_byte_to_str(i64 %0) !dbg !96 {
entry:
  %b = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %b, align 8, !dbg !95
  %b1 = load i64, ptr %b, align 8, !dbg !95
  %eq = icmp eq i64 %b1, 115, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !97
  %eq3 = icmp eq i64 %b2, 104, !dbg !97
  %eq.i644 = zext i1 %eq3 to i64, !dbg !97
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !97
  br i1 %cond5, label %then6, label %else7, !dbg !97

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !98

else7:                                            ; preds = %merge
  br label %merge8, !dbg !98

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !98
  %eq10 = icmp eq i64 %b9, 109, !dbg !98
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !98
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !98
  br i1 %cond12, label %then13, label %else14, !dbg !98

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !99

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !99

merge15:                                          ; preds = %else14
  %b16 = load i64, ptr %b, align 8, !dbg !99
  %eq17 = icmp eq i64 %b16, 101, !dbg !99
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !99
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !99
  br i1 %cond19, label %then20, label %else21, !dbg !99

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !100

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !100

merge22:                                          ; preds = %else21
  %b23 = load i64, ptr %b, align 8, !dbg !100
  %eq24 = icmp eq i64 %b23, 112, !dbg !100
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !100
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !100
  br i1 %cond26, label %then27, label %else28, !dbg !100

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !101

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !101

merge29:                                          ; preds = %else28
  %b30 = load i64, ptr %b, align 8, !dbg !101
  %eq31 = icmp eq i64 %b30, 105, !dbg !101
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !101
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !101
  br i1 %cond33, label %then34, label %else35, !dbg !101

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !102

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !102

merge36:                                          ; preds = %else35
  %b37 = load i64, ptr %b, align 8, !dbg !102
  %eq38 = icmp eq i64 %b37, 110, !dbg !102
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !102
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !102
  br i1 %cond40, label %then41, label %else42, !dbg !102

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !103

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !103

merge43:                                          ; preds = %else42
  %b44 = load i64, ptr %b, align 8, !dbg !103
  %eq45 = icmp eq i64 %b44, 48, !dbg !103
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !103
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !103
  br i1 %cond47, label %then48, label %else49, !dbg !103

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !104

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !104

merge50:                                          ; preds = %else49
  %b51 = load i64, ptr %b, align 8, !dbg !104
  %eq52 = icmp eq i64 %b51, 49, !dbg !104
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !104
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !104
  br i1 %cond54, label %then55, label %else56, !dbg !104

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !105

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !105

merge57:                                          ; preds = %else56
  %b58 = load i64, ptr %b, align 8, !dbg !105
  %eq59 = icmp eq i64 %b58, 50, !dbg !105
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !105
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !105
  br i1 %cond61, label %then62, label %else63, !dbg !105

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !106

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !106

merge64:                                          ; preds = %else63
  %b65 = load i64, ptr %b, align 8, !dbg !106
  %eq66 = icmp eq i64 %b65, 51, !dbg !106
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !106
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !106
  br i1 %cond68, label %then69, label %else70, !dbg !106

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !107

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !107

merge71:                                          ; preds = %else70
  %b72 = load i64, ptr %b, align 8, !dbg !107
  %eq73 = icmp eq i64 %b72, 52, !dbg !107
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !107
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !107
  br i1 %cond75, label %then76, label %else77, !dbg !107

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !108

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !108

merge78:                                          ; preds = %else77
  %b79 = load i64, ptr %b, align 8, !dbg !108
  %eq80 = icmp eq i64 %b79, 53, !dbg !108
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !108
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !108
  br i1 %cond82, label %then83, label %else84, !dbg !108

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !109

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !109

merge85:                                          ; preds = %else84
  %b86 = load i64, ptr %b, align 8, !dbg !109
  %eq87 = icmp eq i64 %b86, 54, !dbg !109
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !109
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !109
  br i1 %cond89, label %then90, label %else91, !dbg !109

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !110

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !110

merge92:                                          ; preds = %else91
  %b93 = load i64, ptr %b, align 8, !dbg !110
  %eq94 = icmp eq i64 %b93, 55, !dbg !110
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !110
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !110
  br i1 %cond96, label %then97, label %else98, !dbg !110

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !111

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !111

merge99:                                          ; preds = %else98
  %b100 = load i64, ptr %b, align 8, !dbg !111
  %eq101 = icmp eq i64 %b100, 56, !dbg !111
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !111
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !111
  br i1 %cond103, label %then104, label %else105, !dbg !111

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !112

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !112

merge106:                                         ; preds = %else105
  %b107 = load i64, ptr %b, align 8, !dbg !112
  %eq108 = icmp eq i64 %b107, 57, !dbg !112
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !112
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !112
  br i1 %cond110, label %then111, label %else112, !dbg !112

then111:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !113

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !113

merge113:                                         ; preds = %else112
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !114
}

define ptr @decode_isolated_encoded(ptr %0) !dbg !115 {
entry:
  %encoded = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %encoded, align 8, !dbg !114
  %out = alloca ptr, align 8, !dbg !126
  %call = call ptr @__ffi_iso_default_decoded(), !dbg !126
  %r.nat = ptrtoint ptr %call to i64, !dbg !126
  store i64 %r.nat, ptr %out, align 8, !dbg !126
    #dbg_declare(ptr %out, !117, !DIExpression(), !127)
  %encoded1 = load ptr, ptr %encoded, align 8, !dbg !126
  %v.i64 = ptrtoint ptr %encoded1 to i64, !dbg !126
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !126
  %call2 = call i1 @__ffi_str_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %p.nat = zext i1 %call2 to i64, !dbg !126
  %eq = icmp eq i64 %p.nat, 0, !dbg !126
  %eq.i64 = zext i1 %eq to i64, !dbg !126
  %cond = trunc i64 %eq.i64 to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %entry
  %out3 = load ptr, ptr %out, align 8, !dbg !128
  %v.i644 = ptrtoint ptr %out3 to i64, !dbg !128
  %ret.ptr = inttoptr i64 %v.i644 to ptr, !dbg !128
  ret ptr %ret.ptr, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %pos = alloca i64, align 8, !dbg !129
  store i64 9, ptr %pos, align 8, !dbg !129
    #dbg_declare(ptr %pos, !118, !DIExpression(), !130)
  %encoded5 = load ptr, ptr %encoded, align 8, !dbg !129
  %v.i646 = ptrtoint ptr %encoded5 to i64, !dbg !129
  %pos7 = load i64, ptr %pos, align 8, !dbg !129
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !129
  %call9 = call i1 @__ffi_iso_match_lit(ptr %a.ptr8, i64 %pos7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !129
  %p.nat10 = zext i1 %call9 to i64, !dbg !129
  %eq11 = icmp eq i64 %p.nat10, 0, !dbg !129
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !129
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !129
  br i1 %cond13, label %then14, label %else15, !dbg !129

then14:                                           ; preds = %merge
  %out17 = load ptr, ptr %out, align 8, !dbg !131
  %v.i6418 = ptrtoint ptr %out17 to i64, !dbg !131
  %ret.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !131
  ret ptr %ret.ptr19, !dbg !131

else15:                                           ; preds = %merge
  br label %merge16, !dbg !131

merge16:                                          ; preds = %else15
  %pos20 = load i64, ptr %pos, align 8, !dbg !132
  %add = add i64 %pos20, 10, !dbg !132
  store i64 %add, ptr %pos, align 8, !dbg !132
  %seg_end = alloca i64, align 8, !dbg !133
  %encoded21 = load ptr, ptr %encoded, align 8, !dbg !133
  %v.i6422 = ptrtoint ptr %encoded21 to i64, !dbg !133
  %pos23 = load i64, ptr %pos, align 8, !dbg !133
  %a.ptr24 = inttoptr i64 %v.i6422 to ptr, !dbg !133
  %call25 = call i64 @__ffi_iso_find_semi(ptr %a.ptr24, i64 %pos23), !dbg !133
  store i64 %call25, ptr %seg_end, align 8, !dbg !133
    #dbg_declare(ptr %seg_end, !119, !DIExpression(), !134)
  %encoded26 = load ptr, ptr %encoded, align 8, !dbg !135
  %v.i6427 = ptrtoint ptr %encoded26 to i64, !dbg !135
  %pos28 = load i64, ptr %pos, align 8, !dbg !135
  %seg_end29 = load i64, ptr %seg_end, align 8, !dbg !135
  %a.ptr30 = inttoptr i64 %v.i6427 to ptr, !dbg !135
  %call31 = call ptr @__ffi_iso_substr(ptr %a.ptr30, i64 %pos28, i64 %seg_end29), !dbg !135
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !135
  %transport = alloca i64, align 8, !dbg !135
  store i64 %r.nat32, ptr %transport, align 8, !dbg !135
    #dbg_declare(ptr %transport, !120, !DIExpression(), !136)
  %call33 = call i64 @str_eq(i64 %r.nat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !135
  %eq34 = icmp eq i64 %call33, 0, !dbg !135
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !135
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !135
  br i1 %cond36, label %then37, label %else38, !dbg !135

then37:                                           ; preds = %merge16
  %out40 = load ptr, ptr %out, align 8, !dbg !137
  %v.i6441 = ptrtoint ptr %out40 to i64, !dbg !137
  %ret.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !137
  ret ptr %ret.ptr42, !dbg !137

else38:                                           ; preds = %merge16
  br label %merge39, !dbg !137

merge39:                                          ; preds = %else38
  %seg_end43 = load i64, ptr %seg_end, align 8, !dbg !138
  %add44 = add i64 %seg_end43, 1, !dbg !138
  store i64 %add44, ptr %pos, align 8, !dbg !138
  %encoded45 = load ptr, ptr %encoded, align 8, !dbg !138
  %v.i6446 = ptrtoint ptr %encoded45 to i64, !dbg !138
  %pos47 = load i64, ptr %pos, align 8, !dbg !138
  %a.ptr48 = inttoptr i64 %v.i6446 to ptr, !dbg !138
  %call49 = call i1 @__ffi_iso_match_lit(ptr %a.ptr48, i64 %pos47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !138
  %p.nat50 = zext i1 %call49 to i64, !dbg !138
  %eq51 = icmp eq i64 %p.nat50, 0, !dbg !138
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !138
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !138
  br i1 %cond53, label %then54, label %else55, !dbg !138

then54:                                           ; preds = %merge39
  %out57 = load ptr, ptr %out, align 8, !dbg !139
  %v.i6458 = ptrtoint ptr %out57 to i64, !dbg !139
  %ret.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !139
  ret ptr %ret.ptr59, !dbg !139

else55:                                           ; preds = %merge39
  br label %merge56, !dbg !139

merge56:                                          ; preds = %else55
  %pos60 = load i64, ptr %pos, align 8, !dbg !140
  %add61 = add i64 %pos60, 5, !dbg !140
  store i64 %add61, ptr %pos, align 8, !dbg !140
  %encoded62 = load ptr, ptr %encoded, align 8, !dbg !141
  %v.i6463 = ptrtoint ptr %encoded62 to i64, !dbg !141
  %pos64 = load i64, ptr %pos, align 8, !dbg !141
  %a.ptr65 = inttoptr i64 %v.i6463 to ptr, !dbg !141
  %call66 = call i64 @__ffi_iso_find_semi(ptr %a.ptr65, i64 %pos64), !dbg !141
  store i64 %call66, ptr %seg_end, align 8, !dbg !141
  %encoded67 = load ptr, ptr %encoded, align 8, !dbg !142
  %v.i6468 = ptrtoint ptr %encoded67 to i64, !dbg !142
  %pos69 = load i64, ptr %pos, align 8, !dbg !142
  %seg_end70 = load i64, ptr %seg_end, align 8, !dbg !142
  %a.ptr71 = inttoptr i64 %v.i6468 to ptr, !dbg !142
  %call72 = call ptr @__ffi_iso_parse_u64_range(ptr %a.ptr71, i64 %pos69, i64 %seg_end70), !dbg !142
  %r.nat73 = ptrtoint ptr %call72 to i64, !dbg !142
  %pool = alloca i64, align 8, !dbg !142
  store i64 %r.nat73, ptr %pool, align 8, !dbg !142
    #dbg_declare(ptr %pool, !121, !DIExpression(), !143)
  %s.ptr = inttoptr i64 %r.nat73 to ptr, !dbg !142
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !142
  %ok = load i64, ptr %field, align 8, !dbg !142
  %eq74 = icmp eq i64 %ok, 0, !dbg !142
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !142
  %cond76 = trunc i64 %eq.i6475 to i1, !dbg !142
  br i1 %cond76, label %then77, label %else78, !dbg !142

then77:                                           ; preds = %merge56
  %out80 = load ptr, ptr %out, align 8, !dbg !144
  %v.i6481 = ptrtoint ptr %out80 to i64, !dbg !144
  %ret.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !144
  ret ptr %ret.ptr82, !dbg !144

else78:                                           ; preds = %merge56
  br label %merge79, !dbg !144

merge79:                                          ; preds = %else78
  %s.ptr83 = inttoptr i64 %r.nat73 to ptr, !dbg !144
  %field84 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !144
  %val = load i64, ptr %field84, align 8, !dbg !144
  %eq85 = icmp eq i64 %val, 0, !dbg !144
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !144
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !144
  br i1 %cond87, label %then88, label %else89, !dbg !144

then88:                                           ; preds = %merge79
  %out91 = load ptr, ptr %out, align 8, !dbg !145
  %v.i6492 = ptrtoint ptr %out91 to i64, !dbg !145
  %ret.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !145
  ret ptr %ret.ptr93, !dbg !145

else89:                                           ; preds = %merge79
  br label %merge90, !dbg !145

merge90:                                          ; preds = %else89
  %seg_end94 = load i64, ptr %seg_end, align 8, !dbg !146
  %add95 = add i64 %seg_end94, 1, !dbg !146
  store i64 %add95, ptr %pos, align 8, !dbg !146
  %encoded96 = load ptr, ptr %encoded, align 8, !dbg !146
  %v.i6497 = ptrtoint ptr %encoded96 to i64, !dbg !146
  %pos98 = load i64, ptr %pos, align 8, !dbg !146
  %a.ptr99 = inttoptr i64 %v.i6497 to ptr, !dbg !146
  %call100 = call i1 @__ffi_iso_match_lit(ptr %a.ptr99, i64 %pos98, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %p.nat101 = zext i1 %call100 to i64, !dbg !146
  %eq102 = icmp eq i64 %p.nat101, 0, !dbg !146
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !146
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !146
  br i1 %cond104, label %then105, label %else106, !dbg !146

then105:                                          ; preds = %merge90
  %out108 = load ptr, ptr %out, align 8, !dbg !147
  %v.i64109 = ptrtoint ptr %out108 to i64, !dbg !147
  %ret.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !147
  ret ptr %ret.ptr110, !dbg !147

else106:                                          ; preds = %merge90
  br label %merge107, !dbg !147

merge107:                                         ; preds = %else106
  %pos111 = load i64, ptr %pos, align 8, !dbg !148
  %add112 = add i64 %pos111, 8, !dbg !148
  store i64 %add112, ptr %pos, align 8, !dbg !148
  %encoded113 = load ptr, ptr %encoded, align 8, !dbg !149
  %v.i64114 = ptrtoint ptr %encoded113 to i64, !dbg !149
  %pos115 = load i64, ptr %pos, align 8, !dbg !149
  %a.ptr116 = inttoptr i64 %v.i64114 to ptr, !dbg !149
  %call117 = call i64 @__ffi_iso_find_semi(ptr %a.ptr116, i64 %pos115), !dbg !149
  store i64 %call117, ptr %seg_end, align 8, !dbg !149
  %seg_end118 = load i64, ptr %seg_end, align 8, !dbg !149
  %pos119 = load i64, ptr %pos, align 8, !dbg !149
  %add120 = add i64 %pos119, 1, !dbg !149
  %ne = icmp ne i64 %seg_end118, %add120, !dbg !149
  %ne.i64 = zext i1 %ne to i64, !dbg !149
  %cond121 = trunc i64 %ne.i64 to i1, !dbg !149
  br i1 %cond121, label %then122, label %else123, !dbg !149

then122:                                          ; preds = %merge107
  %out125 = load ptr, ptr %out, align 8, !dbg !150
  %v.i64126 = ptrtoint ptr %out125 to i64, !dbg !150
  %ret.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !150
  ret ptr %ret.ptr127, !dbg !150

else123:                                          ; preds = %merge107
  br label %merge124, !dbg !150

merge124:                                         ; preds = %else123
  %encoded128 = load ptr, ptr %encoded, align 8, !dbg !151
  %v.i64129 = ptrtoint ptr %encoded128 to i64, !dbg !151
  %pos130 = load i64, ptr %pos, align 8, !dbg !151
  %a.ptr131 = inttoptr i64 %v.i64129 to ptr, !dbg !151
  %call132 = call i64 @byte_at(ptr %a.ptr131, i64 %pos130), !dbg !151
  %rb = alloca i64, align 8, !dbg !151
  store i64 %call132, ptr %rb, align 8, !dbg !151
    #dbg_declare(ptr %rb, !122, !DIExpression(), !152)
  %restart = alloca i64, align 8, !dbg !153
  store i64 0, ptr %restart, align 8, !dbg !153
    #dbg_declare(ptr %restart, !123, !DIExpression(), !154)
  %eq133 = icmp eq i64 %call132, 49, !dbg !153
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !153
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !153
  br i1 %cond135, label %then136, label %else137, !dbg !153

then136:                                          ; preds = %merge124
  store i64 1, ptr %restart, align 8, !dbg !155
  br label %merge138, !dbg !155

else137:                                          ; preds = %merge124
  %eq139 = icmp eq i64 %call132, 48, !dbg !155
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !155
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !155
  br i1 %cond141, label %then142, label %else143, !dbg !155

merge138:                                         ; preds = %merge144, %then136
  %ifval = phi i64 [ 1, %then136 ], [ 0, %merge144 ], !dbg !156
  %seg_end148 = load i64, ptr %seg_end, align 8, !dbg !157
  %add149 = add i64 %seg_end148, 1, !dbg !157
  store i64 %add149, ptr %pos, align 8, !dbg !157
  %encoded150 = load ptr, ptr %encoded, align 8, !dbg !157
  %v.i64151 = ptrtoint ptr %encoded150 to i64, !dbg !157
  %pos152 = load i64, ptr %pos, align 8, !dbg !157
  %a.ptr153 = inttoptr i64 %v.i64151 to ptr, !dbg !157
  %call154 = call i1 @__ffi_iso_match_lit(ptr %a.ptr153, i64 %pos152, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !157
  %p.nat155 = zext i1 %call154 to i64, !dbg !157
  %eq156 = icmp eq i64 %p.nat155, 0, !dbg !157
  %eq.i64157 = zext i1 %eq156 to i64, !dbg !157
  %cond158 = trunc i64 %eq.i64157 to i1, !dbg !157
  br i1 %cond158, label %then159, label %else160, !dbg !157

then142:                                          ; preds = %else137
  store i64 0, ptr %restart, align 8, !dbg !158
  br label %merge144, !dbg !158

else143:                                          ; preds = %else137
  %out145 = load ptr, ptr %out, align 8, !dbg !156
  %v.i64146 = ptrtoint ptr %out145 to i64, !dbg !156
  %ret.ptr147 = inttoptr i64 %v.i64146 to ptr, !dbg !156
  ret ptr %ret.ptr147, !dbg !156

merge144:                                         ; preds = %then142
  br label %merge138, !dbg !156

then159:                                          ; preds = %merge138
  %out162 = load ptr, ptr %out, align 8, !dbg !159
  %v.i64163 = ptrtoint ptr %out162 to i64, !dbg !159
  %ret.ptr164 = inttoptr i64 %v.i64163 to ptr, !dbg !159
  ret ptr %ret.ptr164, !dbg !159

else160:                                          ; preds = %merge138
  br label %merge161, !dbg !159

merge161:                                         ; preds = %else160
  %pos165 = load i64, ptr %pos, align 8, !dbg !160
  %add166 = add i64 %pos165, 11, !dbg !160
  store i64 %add166, ptr %pos, align 8, !dbg !160
  %encoded167 = load ptr, ptr %encoded, align 8, !dbg !161
  %v.i64168 = ptrtoint ptr %encoded167 to i64, !dbg !161
  %pos169 = load i64, ptr %pos, align 8, !dbg !161
  %a.ptr170 = inttoptr i64 %v.i64168 to ptr, !dbg !161
  %call171 = call i64 @__ffi_iso_find_semi(ptr %a.ptr170, i64 %pos169), !dbg !161
  store i64 %call171, ptr %seg_end, align 8, !dbg !161
  %encoded172 = load ptr, ptr %encoded, align 8, !dbg !162
  %v.i64173 = ptrtoint ptr %encoded172 to i64, !dbg !162
  %pos174 = load i64, ptr %pos, align 8, !dbg !162
  %seg_end175 = load i64, ptr %seg_end, align 8, !dbg !162
  %a.ptr176 = inttoptr i64 %v.i64173 to ptr, !dbg !162
  %call177 = call ptr @__ffi_iso_parse_u64_range(ptr %a.ptr176, i64 %pos174, i64 %seg_end175), !dbg !162
  %r.nat178 = ptrtoint ptr %call177 to i64, !dbg !162
  %timeout = alloca i64, align 8, !dbg !162
  store i64 %r.nat178, ptr %timeout, align 8, !dbg !162
    #dbg_declare(ptr %timeout, !124, !DIExpression(), !163)
  %s.ptr179 = inttoptr i64 %r.nat178 to ptr, !dbg !162
  %field180 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr179, i32 0, i32 0, !dbg !162
  %ok181 = load i64, ptr %field180, align 8, !dbg !162
  %eq182 = icmp eq i64 %ok181, 0, !dbg !162
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !162
  %cond184 = trunc i64 %eq.i64183 to i1, !dbg !162
  br i1 %cond184, label %then185, label %else186, !dbg !162

then185:                                          ; preds = %merge161
  %out188 = load ptr, ptr %out, align 8, !dbg !164
  %v.i64189 = ptrtoint ptr %out188 to i64, !dbg !164
  %ret.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !164
  ret ptr %ret.ptr190, !dbg !164

else186:                                          ; preds = %merge161
  br label %merge187, !dbg !164

merge187:                                         ; preds = %else186
  %s.ptr191 = inttoptr i64 %r.nat178 to ptr, !dbg !164
  %field192 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr191, i32 0, i32 1, !dbg !164
  %val193 = load i64, ptr %field192, align 8, !dbg !164
  %eq194 = icmp eq i64 %val193, 0, !dbg !164
  %eq.i64195 = zext i1 %eq194 to i64, !dbg !164
  %cond196 = trunc i64 %eq.i64195 to i1, !dbg !164
  br i1 %cond196, label %then197, label %else198, !dbg !164

then197:                                          ; preds = %merge187
  %out200 = load ptr, ptr %out, align 8, !dbg !165
  %v.i64201 = ptrtoint ptr %out200 to i64, !dbg !165
  %ret.ptr202 = inttoptr i64 %v.i64201 to ptr, !dbg !165
  ret ptr %ret.ptr202, !dbg !165

else198:                                          ; preds = %merge187
  br label %merge199, !dbg !165

merge199:                                         ; preds = %else198
  %seg_end203 = load i64, ptr %seg_end, align 8, !dbg !166
  %add204 = add i64 %seg_end203, 1, !dbg !166
  store i64 %add204, ptr %pos, align 8, !dbg !166
  %encoded205 = load ptr, ptr %encoded, align 8, !dbg !166
  %v.i64206 = ptrtoint ptr %encoded205 to i64, !dbg !166
  %pos207 = load i64, ptr %pos, align 8, !dbg !166
  %a.ptr208 = inttoptr i64 %v.i64206 to ptr, !dbg !166
  %call209 = call i1 @__ffi_iso_match_lit(ptr %a.ptr208, i64 %pos207, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !166
  %p.nat210 = zext i1 %call209 to i64, !dbg !166
  %eq211 = icmp eq i64 %p.nat210, 0, !dbg !166
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !166
  %cond213 = trunc i64 %eq.i64212 to i1, !dbg !166
  br i1 %cond213, label %then214, label %else215, !dbg !166

then214:                                          ; preds = %merge199
  %out217 = load ptr, ptr %out, align 8, !dbg !167
  %v.i64218 = ptrtoint ptr %out217 to i64, !dbg !167
  %ret.ptr219 = inttoptr i64 %v.i64218 to ptr, !dbg !167
  ret ptr %ret.ptr219, !dbg !167

else215:                                          ; preds = %merge199
  br label %merge216, !dbg !167

merge216:                                         ; preds = %else215
  %pos220 = load i64, ptr %pos, align 8, !dbg !168
  %add221 = add i64 %pos220, 8, !dbg !168
  store i64 %add221, ptr %pos, align 8, !dbg !168
  %encoded222 = load ptr, ptr %encoded, align 8, !dbg !169
  %v.i64223 = ptrtoint ptr %encoded222 to i64, !dbg !169
  %pos224 = load i64, ptr %pos, align 8, !dbg !169
  %a.ptr225 = inttoptr i64 %v.i64223 to ptr, !dbg !169
  %call226 = call i64 @__ffi_iso_find_semi(ptr %a.ptr225, i64 %pos224), !dbg !169
  store i64 %call226, ptr %seg_end, align 8, !dbg !169
  %seg_end227 = load i64, ptr %seg_end, align 8, !dbg !169
  %encoded228 = load ptr, ptr %encoded, align 8, !dbg !169
  %v.i64229 = ptrtoint ptr %encoded228 to i64, !dbg !169
  %a.ptr230 = inttoptr i64 %v.i64229 to ptr, !dbg !169
  %call231 = call i64 @strlen(ptr %a.ptr230), !dbg !169
  %ne232 = icmp ne i64 %seg_end227, %call231, !dbg !169
  %ne.i64233 = zext i1 %ne232 to i64, !dbg !169
  %cond234 = trunc i64 %ne.i64233 to i1, !dbg !169
  br i1 %cond234, label %then235, label %else236, !dbg !169

then235:                                          ; preds = %merge216
  %out238 = load ptr, ptr %out, align 8, !dbg !170
  %v.i64239 = ptrtoint ptr %out238 to i64, !dbg !170
  %ret.ptr240 = inttoptr i64 %v.i64239 to ptr, !dbg !170
  ret ptr %ret.ptr240, !dbg !170

else236:                                          ; preds = %merge216
  br label %merge237, !dbg !170

merge237:                                         ; preds = %else236
  %encoded241 = load ptr, ptr %encoded, align 8, !dbg !171
  %v.i64242 = ptrtoint ptr %encoded241 to i64, !dbg !171
  %pos243 = load i64, ptr %pos, align 8, !dbg !171
  %seg_end244 = load i64, ptr %seg_end, align 8, !dbg !171
  %a.ptr245 = inttoptr i64 %v.i64242 to ptr, !dbg !171
  %call246 = call ptr @__ffi_iso_parse_u64_range(ptr %a.ptr245, i64 %pos243, i64 %seg_end244), !dbg !171
  %r.nat247 = ptrtoint ptr %call246 to i64, !dbg !171
  %max_mem = alloca i64, align 8, !dbg !171
  store i64 %r.nat247, ptr %max_mem, align 8, !dbg !171
    #dbg_declare(ptr %max_mem, !125, !DIExpression(), !172)
  %s.ptr248 = inttoptr i64 %r.nat247 to ptr, !dbg !171
  %field249 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr248, i32 0, i32 0, !dbg !171
  %ok250 = load i64, ptr %field249, align 8, !dbg !171
  %eq251 = icmp eq i64 %ok250, 0, !dbg !171
  %eq.i64252 = zext i1 %eq251 to i64, !dbg !171
  %cond253 = trunc i64 %eq.i64252 to i1, !dbg !171
  br i1 %cond253, label %then254, label %else255, !dbg !171

then254:                                          ; preds = %merge237
  %out257 = load ptr, ptr %out, align 8, !dbg !173
  %v.i64258 = ptrtoint ptr %out257 to i64, !dbg !173
  %ret.ptr259 = inttoptr i64 %v.i64258 to ptr, !dbg !173
  ret ptr %ret.ptr259, !dbg !173

else255:                                          ; preds = %merge237
  br label %merge256, !dbg !173

merge256:                                         ; preds = %else255
  %s.ptr260 = inttoptr i64 %r.nat247 to ptr, !dbg !173
  %field261 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr260, i32 0, i32 1, !dbg !173
  %val262 = load i64, ptr %field261, align 8, !dbg !173
  %eq263 = icmp eq i64 %val262, 0, !dbg !173
  %eq.i64264 = zext i1 %eq263 to i64, !dbg !173
  %cond265 = trunc i64 %eq.i64264 to i1, !dbg !173
  br i1 %cond265, label %then266, label %else267, !dbg !173

then266:                                          ; preds = %merge256
  %out269 = load ptr, ptr %out, align 8, !dbg !174
  %v.i64270 = ptrtoint ptr %out269 to i64, !dbg !174
  %ret.ptr271 = inttoptr i64 %v.i64270 to ptr, !dbg !174
  ret ptr %ret.ptr271, !dbg !174

else267:                                          ; preds = %merge256
  br label %merge268, !dbg !174

merge268:                                         ; preds = %else267
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !175
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !175
  store i64 1, ptr %field272, align 8, !dbg !175
  %field273 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !175
  store i64 %r.nat32, ptr %field273, align 8, !dbg !175
  %s.ptr274 = inttoptr i64 %r.nat73 to ptr, !dbg !175
  %field275 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr274, i32 0, i32 1, !dbg !175
  %val276 = load i64, ptr %field275, align 8, !dbg !175
  %field277 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !175
  store i64 %val276, ptr %field277, align 8, !dbg !175
  %restart278 = load i64, ptr %restart, align 8, !dbg !175
  %field279 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !175
  store i64 %restart278, ptr %field279, align 8, !dbg !175
  %s.ptr280 = inttoptr i64 %r.nat178 to ptr, !dbg !175
  %field281 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr280, i32 0, i32 1, !dbg !175
  %val282 = load i64, ptr %field281, align 8, !dbg !175
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !175
  store i64 %val282, ptr %field283, align 8, !dbg !175
  %s.ptr284 = inttoptr i64 %r.nat247 to ptr, !dbg !175
  %field285 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr284, i32 0, i32 1, !dbg !175
  %val286 = load i64, ptr %field285, align 8, !dbg !175
  %field287 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !175
  store i64 %val286, ptr %field287, align 8, !dbg !175
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !175
  %ret.ptr288 = inttoptr i64 %struct.i64 to ptr, !dbg !175
  ret ptr %ret.ptr288, !dbg !175
}

declare i64 @str_eq(ptr, ptr)

define i1 @__ffi_validate_isolated_encoded(ptr %0) !dbg !176 {
entry:
  %encoded = alloca ptr, align 8, !dbg !175
  store ptr %0, ptr %encoded, align 8, !dbg !175
  %encoded1 = load ptr, ptr %encoded, align 8, !dbg !179
  %v.i64 = ptrtoint ptr %encoded1 to i64, !dbg !179
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !179
  %call = call ptr @decode_isolated_encoded(ptr %a.ptr), !dbg !179
  %r.nat = ptrtoint ptr %call to i64, !dbg !179
  %d = alloca i64, align 8, !dbg !179
  store i64 %r.nat, ptr %d, align 8, !dbg !179
    #dbg_declare(ptr %d, !178, !DIExpression(), !180)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !181
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !181
  %ok = load i64, ptr %field, align 8, !dbg !181
  %r.i1 = trunc i64 %ok to i1, !dbg !181
  ret i1 %r.i1, !dbg !181
}

define ptr @Checker.checker_isolated_encoded_for_fn(ptr %0, ptr %1) !dbg !182 {
entry:
  %self = alloca ptr, align 8, !dbg !181
  store ptr %0, ptr %self, align 8, !dbg !181
  %fname = alloca ptr, align 8, !dbg !181
  store ptr %1, ptr %fname, align 8, !dbg !181
  %self1 = load i64, ptr %self, align 8, !dbg !185
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !185
  %fget = call i64 @Checker.__field_get_isolated_foreign_fns(ptr %xm.ptr), !dbg !185
  %fname2 = load ptr, ptr %fname, align 8, !dbg !185
  %v.i64 = ptrtoint ptr %fname2 to i64, !dbg !185
  %call = call i64 @Map.get(i64 %fget, i64 %v.i64), !dbg !185
  %r = alloca i64, align 8, !dbg !185
  store i64 %call, ptr %r, align 8, !dbg !185
    #dbg_declare(ptr %r, !184, !DIExpression(), !186)
  %match.res = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res, align 8, !dbg !185
  %tag = and i64 %call, 255, !dbg !185
  %tag.val = call i64 @Option.Some(), !dbg !185
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !185
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !185

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !187
  %ret.ptr6 = inttoptr i64 %match.val to ptr, !dbg !187
  ret ptr %ret.ptr6, !dbg !187

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !185
  %ret.ptr = inttoptr i64 %payload to ptr, !dbg !188
  ret ptr %ret.ptr, !dbg !188

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !188
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !188
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !188

match.arm3:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !187
}

declare i64 @Map.get(i64, i64)

declare i64 @Checker.__field_get_isolated_foreign_fns(i64)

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
!13 = !DILocation(line: 61, scope: !6)
!14 = !DILocation(line: 62, column: 5, scope: !6)
!15 = !DILocation(line: 62, scope: !6)
!16 = !DILocation(line: 63, column: 18, scope: !6)
!17 = !DILocation(line: 64, column: 5, scope: !6)
!18 = !DILocation(line: 64, scope: !6)
!19 = !DILocation(line: 65, column: 5, scope: !6)
!20 = !DILocation(line: 69, column: 5, scope: !6)
!21 = !DILocation(line: 66, column: 50, scope: !6)
!22 = !DILocation(line: 67, column: 11, scope: !6)
!23 = distinct !DISubprogram(name: "__ffi_iso_parse_u64_range", linkageName: "__ffi_iso_parse_u64_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26, !27, !28, !29, !30, !31}
!25 = !DILocalVariable(name: "val", scope: !23, file: !1, line: 80, type: !9)
!26 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 81, type: !9)
!27 = !DILocalVariable(name: "seen", scope: !23, file: !1, line: 82, type: !9)
!28 = !DILocalVariable(name: "c", scope: !23, file: !1, line: 87, type: !9)
!29 = !DILocalVariable(name: "digit", scope: !23, file: !1, line: 91, type: !9)
!30 = !DILocalVariable(name: "mul", scope: !23, file: !1, line: 92, type: !9)
!31 = !DILocalVariable(name: "next", scope: !23, file: !1, line: 96, type: !9)
!32 = !DILocation(line: 80, column: 5, scope: !23)
!33 = !DILocation(line: 80, scope: !23)
!34 = !DILocation(line: 81, column: 5, scope: !23)
!35 = !DILocation(line: 81, scope: !23)
!36 = !DILocation(line: 82, column: 5, scope: !23)
!37 = !DILocation(line: 82, scope: !23)
!38 = !DILocation(line: 84, column: 9, scope: !23)
!39 = !DILocation(line: 86, column: 5, scope: !23)
!40 = !DILocation(line: 87, column: 9, scope: !23)
!41 = !DILocation(line: 87, scope: !23)
!42 = !DILocation(line: 102, column: 11, scope: !23)
!43 = !DILocation(line: 89, column: 13, scope: !23)
!44 = !DILocation(line: 91, column: 9, scope: !23)
!45 = !DILocation(line: 91, scope: !23)
!46 = !DILocation(line: 92, column: 9, scope: !23)
!47 = !DILocation(line: 92, scope: !23)
!48 = !DILocation(line: 94, column: 13, scope: !23)
!49 = !DILocation(line: 96, column: 9, scope: !23)
!50 = !DILocation(line: 96, scope: !23)
!51 = !DILocation(line: 98, column: 13, scope: !23)
!52 = !DILocation(line: 100, column: 13, scope: !23)
!53 = !DILocation(line: 101, column: 14, scope: !23)
!54 = !DILocation(line: 105, column: 9, scope: !23)
!55 = !DILocation(line: 107, column: 5, scope: !23)
!56 = distinct !DISubprogram(name: "__ffi_iso_match_lit", linkageName: "__ffi_iso_match_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59, !60}
!58 = !DILocalVariable(name: "sn", scope: !56, file: !1, line: 112, type: !9)
!59 = !DILocalVariable(name: "ln", scope: !56, file: !1, line: 113, type: !9)
!60 = !DILocalVariable(name: "i", scope: !56, file: !1, line: 115, type: !9)
!61 = !DILocation(line: 112, column: 5, scope: !56)
!62 = !DILocation(line: 112, scope: !56)
!63 = !DILocation(line: 113, column: 5, scope: !56)
!64 = !DILocation(line: 113, scope: !56)
!65 = !DILocation(line: 114, column: 26, scope: !56)
!66 = !DILocation(line: 115, column: 5, scope: !56)
!67 = !DILocation(line: 115, scope: !56)
!68 = !DILocation(line: 116, column: 5, scope: !56)
!69 = !DILocation(line: 120, column: 5, scope: !56)
!70 = !DILocation(line: 117, column: 55, scope: !56)
!71 = !DILocation(line: 118, column: 11, scope: !56)
!72 = distinct !DISubprogram(name: "__ffi_iso_find_semi", linkageName: "__ffi_iso_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74, !75}
!74 = !DILocalVariable(name: "sn", scope: !72, file: !1, line: 126, type: !9)
!75 = !DILocalVariable(name: "i", scope: !72, file: !1, line: 127, type: !9)
!76 = !DILocation(line: 126, column: 5, scope: !72)
!77 = !DILocation(line: 126, scope: !72)
!78 = !DILocation(line: 127, column: 5, scope: !72)
!79 = !DILocation(line: 127, scope: !72)
!80 = !DILocation(line: 128, column: 5, scope: !72)
!81 = !DILocation(line: 132, column: 5, scope: !72)
!82 = !DILocation(line: 129, column: 34, scope: !72)
!83 = !DILocation(line: 130, column: 11, scope: !72)
!84 = distinct !DISubprogram(name: "__ffi_iso_substr", linkageName: "__ffi_iso_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "out", scope: !84, file: !1, line: 139, type: !9)
!87 = !DILocalVariable(name: "i", scope: !84, file: !1, line: 140, type: !9)
!88 = !DILocation(line: 139, column: 5, scope: !84)
!89 = !DILocation(line: 139, scope: !84)
!90 = !DILocation(line: 140, column: 5, scope: !84)
!91 = !DILocation(line: 140, scope: !84)
!92 = !DILocation(line: 141, column: 5, scope: !84)
!93 = !DILocation(line: 142, column: 13, scope: !84)
!94 = !DILocation(line: 143, column: 11, scope: !84)
!95 = !DILocation(line: 145, column: 5, scope: !84)
!96 = distinct !DISubprogram(name: "__ffi_iso_byte_to_str", linkageName: "__ffi_iso_byte_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 151, column: 19, scope: !96)
!98 = !DILocation(line: 152, column: 19, scope: !96)
!99 = !DILocation(line: 153, column: 19, scope: !96)
!100 = !DILocation(line: 154, column: 19, scope: !96)
!101 = !DILocation(line: 155, column: 19, scope: !96)
!102 = !DILocation(line: 156, column: 19, scope: !96)
!103 = !DILocation(line: 157, column: 19, scope: !96)
!104 = !DILocation(line: 159, column: 18, scope: !96)
!105 = !DILocation(line: 160, column: 18, scope: !96)
!106 = !DILocation(line: 161, column: 18, scope: !96)
!107 = !DILocation(line: 162, column: 18, scope: !96)
!108 = !DILocation(line: 163, column: 18, scope: !96)
!109 = !DILocation(line: 164, column: 18, scope: !96)
!110 = !DILocation(line: 165, column: 18, scope: !96)
!111 = !DILocation(line: 166, column: 18, scope: !96)
!112 = !DILocation(line: 167, column: 18, scope: !96)
!113 = !DILocation(line: 168, column: 18, scope: !96)
!114 = !DILocation(line: 169, column: 5, scope: !96)
!115 = distinct !DISubprogram(name: "decode_isolated_encoded", linkageName: "decode_isolated_encoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117, !118, !119, !120, !121, !122, !123, !124, !125}
!117 = !DILocalVariable(name: "out", scope: !115, file: !1, line: 181, type: !9)
!118 = !DILocalVariable(name: "pos", scope: !115, file: !1, line: 186, type: !9)
!119 = !DILocalVariable(name: "seg_end", scope: !115, file: !1, line: 191, type: !9)
!120 = !DILocalVariable(name: "transport", scope: !115, file: !1, line: 192, type: !9)
!121 = !DILocalVariable(name: "pool", scope: !115, file: !1, line: 200, type: !9)
!122 = !DILocalVariable(name: "rb", scope: !115, file: !1, line: 210, type: !9)
!123 = !DILocalVariable(name: "restart", scope: !115, file: !1, line: 211, type: !9)
!124 = !DILocalVariable(name: "timeout", scope: !115, file: !1, line: 225, type: !9)
!125 = !DILocalVariable(name: "max_mem", scope: !115, file: !1, line: 235, type: !9)
!126 = !DILocation(line: 181, column: 5, scope: !115)
!127 = !DILocation(line: 181, scope: !115)
!128 = !DILocation(line: 183, column: 9, scope: !115)
!129 = !DILocation(line: 186, column: 5, scope: !115)
!130 = !DILocation(line: 186, scope: !115)
!131 = !DILocation(line: 189, column: 67, scope: !115)
!132 = !DILocation(line: 190, column: 9, scope: !115)
!133 = !DILocation(line: 191, column: 5, scope: !115)
!134 = !DILocation(line: 191, scope: !115)
!135 = !DILocation(line: 192, column: 5, scope: !115)
!136 = !DILocation(line: 192, scope: !115)
!137 = !DILocation(line: 193, column: 46, scope: !115)
!138 = !DILocation(line: 194, column: 9, scope: !115)
!139 = !DILocation(line: 197, column: 62, scope: !115)
!140 = !DILocation(line: 198, column: 9, scope: !115)
!141 = !DILocation(line: 199, column: 13, scope: !115)
!142 = !DILocation(line: 200, column: 5, scope: !115)
!143 = !DILocation(line: 200, scope: !115)
!144 = !DILocation(line: 201, column: 27, scope: !115)
!145 = !DILocation(line: 202, column: 24, scope: !115)
!146 = !DILocation(line: 203, column: 9, scope: !115)
!147 = !DILocation(line: 206, column: 65, scope: !115)
!148 = !DILocation(line: 207, column: 9, scope: !115)
!149 = !DILocation(line: 208, column: 13, scope: !115)
!150 = !DILocation(line: 209, column: 29, scope: !115)
!151 = !DILocation(line: 210, column: 5, scope: !115)
!152 = !DILocation(line: 210, scope: !115)
!153 = !DILocation(line: 211, column: 5, scope: !115)
!154 = !DILocation(line: 211, scope: !115)
!155 = !DILocation(line: 213, column: 17, scope: !115)
!156 = !DILocation(line: 217, column: 9, scope: !115)
!157 = !DILocation(line: 219, column: 9, scope: !115)
!158 = !DILocation(line: 215, column: 17, scope: !115)
!159 = !DILocation(line: 222, column: 68, scope: !115)
!160 = !DILocation(line: 223, column: 9, scope: !115)
!161 = !DILocation(line: 224, column: 13, scope: !115)
!162 = !DILocation(line: 225, column: 5, scope: !115)
!163 = !DILocation(line: 225, scope: !115)
!164 = !DILocation(line: 226, column: 30, scope: !115)
!165 = !DILocation(line: 227, column: 27, scope: !115)
!166 = !DILocation(line: 228, column: 9, scope: !115)
!167 = !DILocation(line: 231, column: 65, scope: !115)
!168 = !DILocation(line: 232, column: 9, scope: !115)
!169 = !DILocation(line: 233, column: 13, scope: !115)
!170 = !DILocation(line: 234, column: 37, scope: !115)
!171 = !DILocation(line: 235, column: 5, scope: !115)
!172 = !DILocation(line: 235, scope: !115)
!173 = !DILocation(line: 236, column: 30, scope: !115)
!174 = !DILocation(line: 237, column: 27, scope: !115)
!175 = !DILocation(line: 239, column: 5, scope: !115)
!176 = distinct !DISubprogram(name: "__ffi_validate_isolated_encoded", linkageName: "__ffi_validate_isolated_encoded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178}
!178 = !DILocalVariable(name: "d", scope: !176, file: !1, line: 253, type: !9)
!179 = !DILocation(line: 253, column: 5, scope: !176)
!180 = !DILocation(line: 253, scope: !176)
!181 = !DILocation(line: 254, column: 5, scope: !176)
!182 = distinct !DISubprogram(name: "Checker.checker_isolated_encoded_for_fn", linkageName: "Checker.checker_isolated_encoded_for_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !183)
!183 = !{!184}
!184 = !DILocalVariable(name: "r", scope: !182, file: !1, line: 264, type: !9)
!185 = !DILocation(line: 264, column: 9, scope: !182)
!186 = !DILocation(line: 264, scope: !182)
!187 = !DILocation(line: 267, column: 30, scope: !182)
!188 = !DILocation(line: 266, column: 33, scope: !182)
