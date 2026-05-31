; ModuleID = 'bootstrap/stage2/src/tools/mod/build_remote_tcp.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_remote_tcp.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loopback:\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"brt: bad address '\00" }>
@.vstr.4 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"': expected host:port\00" }>
@.vstr.5 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"brt: bad address '\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"': empty host\00" }>
@.vstr.7 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"brt: bad address '\00" }>
@.vstr.8 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"': port must be a positive integer\00" }>
@.vstr.9 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"brt: bad address '\00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"': port must be > 0\00" }>
@.vstr.11 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"brt: bad address '\00" }>
@.vstr.12 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"': port out of range\00" }>
@.vstr.13 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"localhost\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"127.0.0.1\00" }>
@.vstr.15 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"brt: cannot resolve host '\00" }>
@.vstr.16 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"': only dotted IPv4 / 127.0.0.1 / localhost supported in v1\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"brt: peer closed before any response\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"incomplete response\00" }>
@.vstr.21 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"brt: response read loop bound exceeded\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"brt: failed to read source: \00" }>
@.vstr.25 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"brt: connect failed to \00" }>
@.vstr.26 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" for unit \00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.28 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"brt: send failed for unit \00" }>
@.vstr.29 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"brt: bad response for unit \00" }>
@.vstr.30 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.31 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"brt: ERR for unit \00" }>
@.vstr.32 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.33 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"brt: failed to write out_ll: \00" }>
@.vstr.34 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela mod build: RBE TCP OK \00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"brt: no workers in cluster\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"brt: unit \00" }>
@.vstr.39 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c": all workers down (\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"brt: unit \00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.43 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"brt: marking \00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" down: \00" }>
@.vstr.45 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"brt: unit \00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"\0Abrt: \00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"\0Abrt: \00" }>
@.vstr.48 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c" unit(s) not attempted after failure\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_write_file(i64, i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

declare i64 @fs_write_ok(i64)

declare i64 @net_inaddr_loopback()

declare i64 @tcp_connect(i64, i64)

declare i64 @tcp_send_str(i64, i64)

declare i64 @tcp_recv_str(i64, i64)

declare i64 @tcp_close(i64)

declare i64 @tcp_close_now(i64)

define internal i64 @brt_cat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @brt_cat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %c, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !11
  %c3 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !11
  ret i64 %call4, !dbg !11
}

define i64 @BrtDispatchResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %ok = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %ok, !dbg !11
}

define i64 @BrtDispatchResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @BrtDispatchResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %error_msg, !dbg !11
}

define i64 @BrtDispatchResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @BrtDispatchResult.__field_get_units_built(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  %units_built = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %units_built, !dbg !11
}

define i64 @BrtDispatchResult.__field_set_units_built(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @BrtDispatchResult.__field_get_units_failed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !11
  %units_failed = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %units_failed, !dbg !11
}

define i64 @BrtDispatchResult.__field_set_units_failed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @brt_dispatch_ok(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %r, align 8, !dbg !11
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %ok = load i64, ptr %field, align 8, !dbg !13
  ret i64 %ok, !dbg !13
}

define i64 @brt_dispatch_error_msg(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %error_msg = load i64, ptr %field, align 8, !dbg !15
  ret i64 %error_msg, !dbg !15
}

define i64 @brt_dispatch_units_built(i64 %0) !dbg !16 {
entry:
  %r = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %r, align 8, !dbg !15
  %r1 = load i64, ptr %r, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !17
  %units_built = load i64, ptr %field, align 8, !dbg !17
  ret i64 %units_built, !dbg !17
}

define i64 @brt_dispatch_units_failed(i64 %0) !dbg !18 {
entry:
  %r = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %r, align 8, !dbg !17
  %r1 = load i64, ptr %r, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  %units_failed = load i64, ptr %field, align 8, !dbg !19
  ret i64 %units_failed, !dbg !19
}

define internal i64 @brt_starts_with_loopback(i64 %0) !dbg !20 {
entry:
  %s = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %s, align 8, !dbg !19
  %prefix = alloca i64, align 8, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !24
    #dbg_declare(ptr %prefix, !22, !DIExpression(), !25)
  %s1 = load i64, ptr %s, align 8, !dbg !24, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !24
  %call2 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !24
  %lt = icmp slt i64 %call, %call2, !dbg !24
  %lt.i64 = zext i1 %lt to i64, !dbg !24
  %cond = trunc i64 %lt.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i64 0, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 8, !dbg !27, !tbaa !6
  %call4 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !27
  %call5 = call i64 @slice(i64 %s3, i64 0, i64 %call4), !dbg !27
  %streq = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !27
  ret i64 %streq, !dbg !27
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @brt_count_colons(i64 %0) !dbg !28 {
entry:
  %s = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %s, align 8, !dbg !27
  %n = alloca i64, align 8, !dbg !32
  store i64 0, ptr %n, align 8, !dbg !32, !tbaa !6
    #dbg_declare(ptr %n, !30, !DIExpression(), !33)
  %i = alloca i64, align 8, !dbg !34
  store i64 0, ptr %i, align 8, !dbg !34, !tbaa !6
    #dbg_declare(ptr %i, !31, !DIExpression(), !35)
  br label %while.cond, !dbg !36

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !36, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !36, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !36
  %lt = icmp slt i64 %i1, %call, !dbg !36
  %lt.i64 = zext i1 %lt to i64, !dbg !36
  %cond = trunc i64 %lt.i64 to i1, !dbg !36
  br i1 %cond, label %while.body, label %while.end, !dbg !36

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !36, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !36, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !36
  %eq = icmp eq i64 %chr, 58, !dbg !36
  %eq.i64 = zext i1 %eq to i64, !dbg !36
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !36
  br i1 %cond5, label %then, label %else, !dbg !36

while.end:                                        ; preds = %while.cond
  %n9 = load i64, ptr %n, align 8, !dbg !37, !tbaa !6
  ret i64 %n9, !dbg !37

then:                                             ; preds = %while.body
  %n6 = load i64, ptr %n, align 8, !dbg !38, !tbaa !6
  %add = add i64 %n6, 1, !dbg !38
  store i64 %add, ptr %n, align 8, !dbg !38, !tbaa !6
  br label %merge, !dbg !38

else:                                             ; preds = %while.body
  br label %merge, !dbg !38

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !38
  %i7 = load i64, ptr %i, align 8, !dbg !39, !tbaa !6
  %add8 = add i64 %i7, 1, !dbg !39
  store i64 %add8, ptr %i, align 8, !dbg !39, !tbaa !6
  br label %while.cond, !dbg !39
}

declare i64 @byte_at(i64, i64)

define internal i64 @brt_last_index_of_colon(i64 %0) !dbg !40 {
entry:
  %s = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %s, align 8, !dbg !37
  %i = alloca i64, align 8, !dbg !43
  %s1 = load i64, ptr %s, align 8, !dbg !43, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !43
  %sub = sub i64 %call, 1, !dbg !43
  store i64 %sub, ptr %i, align 8, !dbg !43, !tbaa !6
    #dbg_declare(ptr %i, !42, !DIExpression(), !44)
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !45, !tbaa !6
  %ge = icmp sge i64 %i2, 0, !dbg !45
  %ge.i64 = zext i1 %ge to i64, !dbg !45
  %cond = trunc i64 %ge.i64 to i1, !dbg !45
  br i1 %cond, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !45, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !45, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !45
  %eq = icmp eq i64 %chr, 58, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond5, label %then, label %else, !dbg !45

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !46

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !47, !tbaa !6
  ret i64 %i6, !dbg !47

else:                                             ; preds = %while.body
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !48, !tbaa !6
  %sub8 = sub i64 %i7, 1, !dbg !48
  store i64 %sub8, ptr %i, align 8, !dbg !48, !tbaa !6
  br label %while.cond, !dbg !48
}

define internal i64 @brt_all_digits(i64 %0) !dbg !49 {
entry:
  %s = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %s, align 8, !dbg !46
  %s1 = load i64, ptr %s, align 8, !dbg !46, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !46
  %eq = icmp eq i64 %call, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret i64 0, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !54
  store i64 0, ptr %i, align 8, !dbg !54, !tbaa !6
    #dbg_declare(ptr %i, !51, !DIExpression(), !55)
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %merge17, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !56, !tbaa !6
  %s3 = load i64, ptr %s, align 8, !dbg !56, !tbaa !6
  %call4 = call i64 @len(i64 %s3), !dbg !56
  %lt = icmp slt i64 %i2, %call4, !dbg !56
  %lt.i64 = zext i1 %lt to i64, !dbg !56
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !56
  br i1 %cond5, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !57, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !57, !tbaa !6
  %chr = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !57
  %c = alloca i64, align 8, !dbg !57
  store i64 %chr, ptr %c, align 8, !dbg !57
    #dbg_declare(ptr %c, !52, !DIExpression(), !58)
  %lt8 = icmp slt i64 %chr, 48, !dbg !57
  %lt.i649 = zext i1 %lt8 to i64, !dbg !57
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !57
  br i1 %cond10, label %then11, label %else12, !dbg !57

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !59

then11:                                           ; preds = %while.body
  ret i64 0, !dbg !60

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !60

merge13:                                          ; preds = %else12
  %gt = icmp sgt i64 %chr, 57, !dbg !60
  %gt.i64 = zext i1 %gt to i64, !dbg !60
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !60
  br i1 %cond14, label %then15, label %else16, !dbg !60

then15:                                           ; preds = %merge13
  ret i64 0, !dbg !61

else16:                                           ; preds = %merge13
  br label %merge17, !dbg !61

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !62, !tbaa !6
  %add = add i64 %i18, 1, !dbg !62
  store i64 %add, ptr %i, align 8, !dbg !62, !tbaa !6
  br label %while.cond, !dbg !62
}

define internal i64 @brt_parse_digits(i64 %0) !dbg !63 {
entry:
  %s = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %s, align 8, !dbg !59
  %v = alloca i64, align 8, !dbg !67
  store i64 0, ptr %v, align 8, !dbg !67, !tbaa !6
    #dbg_declare(ptr %v, !65, !DIExpression(), !68)
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69, !tbaa !6
    #dbg_declare(ptr %i, !66, !DIExpression(), !70)
  br label %while.cond, !dbg !71

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !71, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !71, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !71
  %lt = icmp slt i64 %i1, %call, !dbg !71
  %lt.i64 = zext i1 %lt to i64, !dbg !71
  %cond = trunc i64 %lt.i64 to i1, !dbg !71
  br i1 %cond, label %while.body, label %while.end, !dbg !71

while.body:                                       ; preds = %while.cond
  %v3 = load i64, ptr %v, align 8, !dbg !72, !tbaa !6
  %mul = mul i64 %v3, 10, !dbg !72
  %s4 = load i64, ptr %s, align 8, !dbg !72, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !72, !tbaa !6
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !72
  %sub = sub i64 %chr, 48, !dbg !72
  %add = add i64 %mul, %sub, !dbg !72
  store i64 %add, ptr %v, align 8, !dbg !72, !tbaa !6
  %i6 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %add7 = add i64 %i6, 1, !dbg !73
  store i64 %add7, ptr %i, align 8, !dbg !73, !tbaa !6
  br label %while.cond, !dbg !73

while.end:                                        ; preds = %while.cond
  %v8 = load i64, ptr %v, align 8, !dbg !74, !tbaa !6
  ret i64 %v8, !dbg !74
}

define i64 @brt_all_workers_tcp(i64 %0) !dbg !75 {
entry:
  %cluster = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %cluster, align 8, !dbg !74
  %cluster1 = load i64, ptr %cluster, align 8, !dbg !83, !tbaa !6
  %call = call i64 @rbe_cluster_worker_count(i64 %cluster1), !dbg !83
  %n = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %n, align 8, !dbg !83
    #dbg_declare(ptr %n, !77, !DIExpression(), !84)
  %eq = icmp eq i64 %call, 0, !dbg !83
  %eq.i64 = zext i1 %eq to i64, !dbg !83
  %cond = trunc i64 %eq.i64 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  ret i64 0, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !86
  store i64 0, ptr %i, align 8, !dbg !86, !tbaa !6
    #dbg_declare(ptr %i, !78, !DIExpression(), !87)
  br label %while.cond, !dbg !88

while.cond:                                       ; preds = %merge35, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !88, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !88
  %lt.i64 = zext i1 %lt to i64, !dbg !88
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !88
  br i1 %cond3, label %while.body, label %while.end, !dbg !88

while.body:                                       ; preds = %while.cond
  %cluster4 = load i64, ptr %cluster, align 8, !dbg !89, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %call6 = call i64 @rbe_cluster_worker_address_at(i64 %cluster4, i64 %i5), !dbg !89
  %addr = alloca i64, align 8, !dbg !89
  store i64 %call6, ptr %addr, align 8, !dbg !89
    #dbg_declare(ptr %addr, !79, !DIExpression(), !90)
  %call7 = call i64 @brt_starts_with_loopback(i64 %call6), !dbg !89
  %cond8 = trunc i64 %call7 to i1, !dbg !89
  br i1 %cond8, label %then9, label %else10, !dbg !89

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !91

then9:                                            ; preds = %while.body
  ret i64 0, !dbg !92

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !92

merge11:                                          ; preds = %else10
  %call12 = call i64 @brt_count_colons(i64 %call6), !dbg !92
  %ne = icmp ne i64 %call12, 1, !dbg !92
  %ne.i64 = zext i1 %ne to i64, !dbg !92
  %cond13 = trunc i64 %ne.i64 to i1, !dbg !92
  br i1 %cond13, label %then14, label %else15, !dbg !92

then14:                                           ; preds = %merge11
  ret i64 0, !dbg !93

else15:                                           ; preds = %merge11
  br label %merge16, !dbg !93

merge16:                                          ; preds = %else15
  %call17 = call i64 @brt_last_index_of_colon(i64 %call6), !dbg !94
  %ci = alloca i64, align 8, !dbg !94
  store i64 %call17, ptr %ci, align 8, !dbg !94
    #dbg_declare(ptr %ci, !80, !DIExpression(), !95)
  %le = icmp sle i64 %call17, 0, !dbg !94
  %le.i64 = zext i1 %le to i64, !dbg !94
  %cond18 = trunc i64 %le.i64 to i1, !dbg !94
  br i1 %cond18, label %then19, label %else20, !dbg !94

then19:                                           ; preds = %merge16
  ret i64 0, !dbg !96

else20:                                           ; preds = %merge16
  br label %merge21, !dbg !96

merge21:                                          ; preds = %else20
  %add = add i64 %call17, 1, !dbg !97
  %call22 = call i64 @len(i64 %call6), !dbg !97
  %call23 = call i64 @slice(i64 %call6, i64 %add, i64 %call22), !dbg !97
  %port_s = alloca i64, align 8, !dbg !97
  store i64 %call23, ptr %port_s, align 8, !dbg !97
    #dbg_declare(ptr %port_s, !81, !DIExpression(), !98)
  %call24 = call i64 @brt_all_digits(i64 %call23), !dbg !97
  %not.cmp = icmp eq i64 %call24, 0, !dbg !97
  %not = zext i1 %not.cmp to i64, !dbg !97
  %cond25 = trunc i64 %not to i1, !dbg !97
  br i1 %cond25, label %then26, label %else27, !dbg !97

then26:                                           ; preds = %merge21
  ret i64 0, !dbg !99

else27:                                           ; preds = %merge21
  br label %merge28, !dbg !99

merge28:                                          ; preds = %else27
  %call29 = call i64 @brt_parse_digits(i64 %call23), !dbg !100
  %port_v = alloca i64, align 8, !dbg !100
  store i64 %call29, ptr %port_v, align 8, !dbg !100
    #dbg_declare(ptr %port_v, !82, !DIExpression(), !101)
  %le30 = icmp sle i64 %call29, 0, !dbg !100
  %le.i6431 = zext i1 %le30 to i64, !dbg !100
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !100
  br i1 %cond32, label %then33, label %else34, !dbg !100

then33:                                           ; preds = %merge28
  ret i64 0, !dbg !102

else34:                                           ; preds = %merge28
  br label %merge35, !dbg !102

merge35:                                          ; preds = %else34
  %i36 = load i64, ptr %i, align 8, !dbg !103, !tbaa !6
  %add37 = add i64 %i36, 1, !dbg !103
  store i64 %add37, ptr %i, align 8, !dbg !103, !tbaa !6
  br label %while.cond, !dbg !103
}

declare i64 @rbe_cluster_worker_count(i64)

declare i64 @rbe_cluster_worker_address_at(i64, i64)

define i64 @BrtAddr.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %ok = load i64, ptr %f.ptr, align 8, !dbg !91
  ret i64 %ok, !dbg !91
}

define i64 @BrtAddr.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  store i64 %1, ptr %f.ptr, align 8, !dbg !91
  ret i64 0, !dbg !91
}

define i64 @BrtAddr.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !91
  ret i64 %error_msg, !dbg !91
}

define i64 @BrtAddr.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  store i64 %1, ptr %f.ptr, align 8, !dbg !91
  ret i64 0, !dbg !91
}

define i64 @BrtAddr.__field_get_ip(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !91
  %ip = load i64, ptr %f.ptr, align 8, !dbg !91
  ret i64 %ip, !dbg !91
}

define i64 @BrtAddr.__field_set_ip(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !91
  store i64 %1, ptr %f.ptr, align 8, !dbg !91
  ret i64 0, !dbg !91
}

define i64 @BrtAddr.__field_get_port(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !91
  %port = load i64, ptr %f.ptr, align 8, !dbg !91
  ret i64 %port, !dbg !91
}

define i64 @BrtAddr.__field_set_port(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !91
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !91
  store i64 %1, ptr %f.ptr, align 8, !dbg !91
  ret i64 0, !dbg !91
}

define i64 @brt_addr_ok(i64 %0) !dbg !104 {
entry:
  %a = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %a, align 8, !dbg !91
  %a1 = load i64, ptr %a, align 8, !dbg !105, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %ok = load i64, ptr %field, align 8, !dbg !105
  ret i64 %ok, !dbg !105
}

define i64 @brt_addr_error_msg(i64 %0) !dbg !106 {
entry:
  %a = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %a, align 8, !dbg !105
  %a1 = load i64, ptr %a, align 8, !dbg !107, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !107
  %error_msg = load i64, ptr %field, align 8, !dbg !107
  ret i64 %error_msg, !dbg !107
}

define i64 @brt_addr_ip(i64 %0) !dbg !108 {
entry:
  %a = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %a, align 8, !dbg !107
  %a1 = load i64, ptr %a, align 8, !dbg !109, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !109
  %ip = load i64, ptr %field, align 8, !dbg !109
  ret i64 %ip, !dbg !109
}

define i64 @brt_addr_port(i64 %0) !dbg !110 {
entry:
  %a = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %a, align 8, !dbg !109
  %a1 = load i64, ptr %a, align 8, !dbg !111, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !111
  %port = load i64, ptr %field, align 8, !dbg !111
  ret i64 %port, !dbg !111
}

define i64 @brt_make_addr(i64 %0, i64 %1) !dbg !112 {
entry:
  %ip = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %ip, align 8, !dbg !111
  %port = alloca i64, align 8, !dbg !111
  store i64 %1, ptr %port, align 8, !dbg !111
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !113
  store i64 1, ptr %field, align 8, !dbg !113
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !113
  %ip2 = load i64, ptr %ip, align 8, !dbg !113, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !113
  store i64 %ip2, ptr %field3, align 8, !dbg !113
  %port4 = load i64, ptr %port, align 8, !dbg !113, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !113
  store i64 %port4, ptr %field5, align 8, !dbg !113
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !113
  ret i64 %struct.i64, !dbg !113
}

declare noalias ptr @malloc(i32)

define internal i64 @brt_count_dots(i64 %0) !dbg !114 {
entry:
  %s = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %s, align 8, !dbg !113
  %n = alloca i64, align 8, !dbg !118
  store i64 0, ptr %n, align 8, !dbg !118, !tbaa !6
    #dbg_declare(ptr %n, !116, !DIExpression(), !119)
  %i = alloca i64, align 8, !dbg !120
  store i64 0, ptr %i, align 8, !dbg !120, !tbaa !6
    #dbg_declare(ptr %i, !117, !DIExpression(), !121)
  br label %while.cond, !dbg !122

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !122, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !122, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !122
  %lt = icmp slt i64 %i1, %call, !dbg !122
  %lt.i64 = zext i1 %lt to i64, !dbg !122
  %cond = trunc i64 %lt.i64 to i1, !dbg !122
  br i1 %cond, label %while.body, label %while.end, !dbg !122

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !122, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !122, !tbaa !6
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !122
  %eq = icmp eq i64 %chr, 46, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !122
  br i1 %cond5, label %then, label %else, !dbg !122

while.end:                                        ; preds = %while.cond
  %n9 = load i64, ptr %n, align 8, !dbg !123, !tbaa !6
  ret i64 %n9, !dbg !123

then:                                             ; preds = %while.body
  %n6 = load i64, ptr %n, align 8, !dbg !124, !tbaa !6
  %add = add i64 %n6, 1, !dbg !124
  store i64 %add, ptr %n, align 8, !dbg !124, !tbaa !6
  br label %merge, !dbg !124

else:                                             ; preds = %while.body
  br label %merge, !dbg !124

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !124
  %i7 = load i64, ptr %i, align 8, !dbg !125, !tbaa !6
  %add8 = add i64 %i7, 1, !dbg !125
  store i64 %add8, ptr %i, align 8, !dbg !125, !tbaa !6
  br label %while.cond, !dbg !125
}

define internal i64 @brt_parse_dotted_ipv4(i64 %0) !dbg !126 {
entry:
  %host = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %host, align 8, !dbg !123
  %host1 = load i64, ptr %host, align 8, !dbg !123, !tbaa !6
  %call = call i64 @brt_count_dots(i64 %host1), !dbg !123
  %ne = icmp ne i64 %call, 3, !dbg !123
  %ne.i64 = zext i1 %ne to i64, !dbg !123
  %cond = trunc i64 %ne.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i64 -1, !dbg !137

else:                                             ; preds = %entry
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %parts = alloca i64, align 8, !dbg !138
  %call2 = call i64 @List.new(), !dbg !138
  store i64 %call2, ptr %parts, align 8, !dbg !138, !tbaa !6
    #dbg_declare(ptr %parts, !128, !DIExpression(), !139)
  %cur = alloca i64, align 8, !dbg !140
  store i64 0, ptr %cur, align 8, !dbg !140, !tbaa !6
    #dbg_declare(ptr %cur, !129, !DIExpression(), !141)
  %have_digit = alloca i64, align 8, !dbg !142
  store i64 0, ptr %have_digit, align 8, !dbg !142, !tbaa !6
    #dbg_declare(ptr %have_digit, !130, !DIExpression(), !143)
  %i = alloca i64, align 8, !dbg !144
  store i64 0, ptr %i, align 8, !dbg !144, !tbaa !6
    #dbg_declare(ptr %i, !131, !DIExpression(), !145)
  br label %while.cond, !dbg !146

while.cond:                                       ; preds = %merge12, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !146, !tbaa !6
  %host4 = load i64, ptr %host, align 8, !dbg !146, !tbaa !6
  %call5 = call i64 @len(i64 %host4), !dbg !146
  %lt = icmp slt i64 %i3, %call5, !dbg !146
  %lt.i64 = zext i1 %lt to i64, !dbg !146
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !146
  br i1 %cond6, label %while.body, label %while.end, !dbg !146

while.body:                                       ; preds = %while.cond
  %host7 = load i64, ptr %host, align 8, !dbg !147, !tbaa !6
  %i8 = load i64, ptr %i, align 8, !dbg !147, !tbaa !6
  %chr = call i64 @byte_at(i64 %host7, i64 %i8), !dbg !147
  %c = alloca i64, align 8, !dbg !147
  store i64 %chr, ptr %c, align 8, !dbg !147
    #dbg_declare(ptr %c, !132, !DIExpression(), !148)
  %eq = icmp eq i64 %chr, 46, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond9, label %then10, label %else11, !dbg !147

while.end:                                        ; preds = %while.cond
  %have_digit41 = load i64, ptr %have_digit, align 8, !dbg !149, !tbaa !6
  %not.cmp42 = icmp eq i64 %have_digit41, 0, !dbg !149
  %not43 = zext i1 %not.cmp42 to i64, !dbg !149
  %cond44 = trunc i64 %not43 to i1, !dbg !149
  br i1 %cond44, label %then45, label %else46, !dbg !149

then10:                                           ; preds = %while.body
  %have_digit13 = load i64, ptr %have_digit, align 8, !dbg !147, !tbaa !6
  %not.cmp = icmp eq i64 %have_digit13, 0, !dbg !147
  %not = zext i1 %not.cmp to i64, !dbg !147
  %cond14 = trunc i64 %not to i1, !dbg !147
  br i1 %cond14, label %then15, label %else16, !dbg !147

else11:                                           ; preds = %while.body
  %lt21 = icmp slt i64 %chr, 48, !dbg !150
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !150
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !150
  br i1 %cond23, label %then24, label %else25, !dbg !150

merge12:                                          ; preds = %merge38, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 1, %merge38 ], !dbg !151
  %i39 = load i64, ptr %i, align 8, !dbg !149, !tbaa !6
  %add40 = add i64 %i39, 1, !dbg !149
  store i64 %add40, ptr %i, align 8, !dbg !149, !tbaa !6
  br label %while.cond, !dbg !149

then15:                                           ; preds = %then10
  ret i64 -1, !dbg !152

else16:                                           ; preds = %then10
  br label %merge17, !dbg !152

merge17:                                          ; preds = %else16
  %parts18 = load i64, ptr %parts, align 8, !dbg !152, !tbaa !6
  %cur19 = load i64, ptr %cur, align 8, !dbg !152, !tbaa !6
  %call20 = call i64 @List.push(i64 %parts18, i64 %cur19), !dbg !152
  store i64 0, ptr %cur, align 8, !dbg !153, !tbaa !6
  store i64 0, ptr %have_digit, align 8, !dbg !150, !tbaa !6
  br label %merge12, !dbg !150

then24:                                           ; preds = %else11
  ret i64 -1, !dbg !154

else25:                                           ; preds = %else11
  br label %merge26, !dbg !154

merge26:                                          ; preds = %else25
  %gt = icmp sgt i64 %chr, 57, !dbg !154
  %gt.i64 = zext i1 %gt to i64, !dbg !154
  %cond27 = trunc i64 %gt.i64 to i1, !dbg !154
  br i1 %cond27, label %then28, label %else29, !dbg !154

then28:                                           ; preds = %merge26
  ret i64 -1, !dbg !155

else29:                                           ; preds = %merge26
  br label %merge30, !dbg !155

merge30:                                          ; preds = %else29
  %cur31 = load i64, ptr %cur, align 8, !dbg !156, !tbaa !6
  %mul = mul i64 %cur31, 10, !dbg !156
  %sub = sub i64 %chr, 48, !dbg !156
  %add = add i64 %mul, %sub, !dbg !156
  store i64 %add, ptr %cur, align 8, !dbg !156, !tbaa !6
  %cur32 = load i64, ptr %cur, align 8, !dbg !156, !tbaa !6
  %gt33 = icmp sgt i64 %cur32, 255, !dbg !156
  %gt.i6434 = zext i1 %gt33 to i64, !dbg !156
  %cond35 = trunc i64 %gt.i6434 to i1, !dbg !156
  br i1 %cond35, label %then36, label %else37, !dbg !156

then36:                                           ; preds = %merge30
  ret i64 -1, !dbg !157

else37:                                           ; preds = %merge30
  br label %merge38, !dbg !157

merge38:                                          ; preds = %else37
  store i64 1, ptr %have_digit, align 8, !dbg !151, !tbaa !6
  br label %merge12, !dbg !151

then45:                                           ; preds = %while.end
  ret i64 -1, !dbg !158

else46:                                           ; preds = %while.end
  br label %merge47, !dbg !158

merge47:                                          ; preds = %else46
  %parts48 = load i64, ptr %parts, align 8, !dbg !158, !tbaa !6
  %cur49 = load i64, ptr %cur, align 8, !dbg !158, !tbaa !6
  %call50 = call i64 @List.push(i64 %parts48, i64 %cur49), !dbg !158
  %parts51 = load i64, ptr %parts, align 8, !dbg !158, !tbaa !6
  %call52 = call i64 @List.len(i64 %parts51), !dbg !158
  %ne53 = icmp ne i64 %call52, 4, !dbg !158
  %ne.i6454 = zext i1 %ne53 to i64, !dbg !158
  %cond55 = trunc i64 %ne.i6454 to i1, !dbg !158
  br i1 %cond55, label %then56, label %else57, !dbg !158

then56:                                           ; preds = %merge47
  ret i64 -1, !dbg !159

else57:                                           ; preds = %merge47
  br label %merge58, !dbg !159

merge58:                                          ; preds = %else57
  %parts59 = load i64, ptr %parts, align 8, !dbg !160, !tbaa !6
  %idx = call i64 @List.__index(i64 %parts59, i64 0), !dbg !160
  %b0 = alloca i64, align 8, !dbg !160
  store i64 %idx, ptr %b0, align 8, !dbg !160
    #dbg_declare(ptr %b0, !133, !DIExpression(), !161)
  %parts60 = load i64, ptr %parts, align 8, !dbg !162, !tbaa !6
  %idx61 = call i64 @List.__index(i64 %parts60, i64 1), !dbg !162
  %b1 = alloca i64, align 8, !dbg !162
  store i64 %idx61, ptr %b1, align 8, !dbg !162
    #dbg_declare(ptr %b1, !134, !DIExpression(), !163)
  %parts62 = load i64, ptr %parts, align 8, !dbg !164, !tbaa !6
  %idx63 = call i64 @List.__index(i64 %parts62, i64 2), !dbg !164
  %b2 = alloca i64, align 8, !dbg !164
  store i64 %idx63, ptr %b2, align 8, !dbg !164
    #dbg_declare(ptr %b2, !135, !DIExpression(), !165)
  %parts64 = load i64, ptr %parts, align 8, !dbg !166, !tbaa !6
  %idx65 = call i64 @List.__index(i64 %parts64, i64 3), !dbg !166
  %b3 = alloca i64, align 8, !dbg !166
  store i64 %idx65, ptr %b3, align 8, !dbg !166
    #dbg_declare(ptr %b3, !136, !DIExpression(), !167)
  %mul66 = mul i64 %idx, 16777216, !dbg !168
  %mul67 = mul i64 %idx61, 65536, !dbg !168
  %add68 = add i64 %mul66, %mul67, !dbg !168
  %mul69 = mul i64 %idx63, 256, !dbg !168
  %add70 = add i64 %add68, %mul69, !dbg !168
  %add71 = add i64 %add70, %idx65, !dbg !168
  ret i64 %add71, !dbg !168
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @brt_resolve_address(i64 %0) !dbg !169 {
entry:
  %addr = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %addr, align 8, !dbg !168
  %out = alloca i64, align 8, !dbg !178
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !178
  store i64 0, ptr %field, align 8, !dbg !178
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !178
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !178
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !178
  store i64 0, ptr %field2, align 8, !dbg !178
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !178
  store i64 0, ptr %field3, align 8, !dbg !178
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !178
  store i64 %struct.i64, ptr %out, align 8, !dbg !178, !tbaa !6
    #dbg_declare(ptr %out, !171, !DIExpression(), !179)
  %addr4 = load i64, ptr %addr, align 8, !dbg !178, !tbaa !6
  %call = call i64 @brt_count_colons(i64 %addr4), !dbg !178
  %ne = icmp ne i64 %call, 1, !dbg !178
  %ne.i64 = zext i1 %ne to i64, !dbg !178
  %cond = trunc i64 %ne.i64 to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

then:                                             ; preds = %entry
  %addr5 = load i64, ptr %addr, align 8, !dbg !180, !tbaa !6
  %call6 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %addr5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !180
  %out7 = load i64, ptr %out, align 8, !dbg !180, !tbaa !6
  %s.ptr = inttoptr i64 %out7 to ptr, !dbg !180
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !180
  store i64 %call6, ptr %field8, align 8, !dbg !180
  %out9 = load i64, ptr %out, align 8, !dbg !181, !tbaa !6
  ret i64 %out9, !dbg !181

else:                                             ; preds = %entry
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %addr10 = load i64, ptr %addr, align 8, !dbg !182, !tbaa !6
  %call11 = call i64 @brt_last_index_of_colon(i64 %addr10), !dbg !182
  %ci = alloca i64, align 8, !dbg !182
  store i64 %call11, ptr %ci, align 8, !dbg !182
    #dbg_declare(ptr %ci, !172, !DIExpression(), !183)
  %addr12 = load i64, ptr %addr, align 8, !dbg !184, !tbaa !6
  %call13 = call i64 @slice(i64 %addr12, i64 0, i64 %call11), !dbg !184
  %host = alloca i64, align 8, !dbg !184
  store i64 %call13, ptr %host, align 8, !dbg !184
    #dbg_declare(ptr %host, !173, !DIExpression(), !185)
  %addr14 = load i64, ptr %addr, align 8, !dbg !186, !tbaa !6
  %add = add i64 %call11, 1, !dbg !186
  %addr15 = load i64, ptr %addr, align 8, !dbg !186, !tbaa !6
  %call16 = call i64 @len(i64 %addr15), !dbg !186
  %call17 = call i64 @slice(i64 %addr14, i64 %add, i64 %call16), !dbg !186
  %port_s = alloca i64, align 8, !dbg !186
  store i64 %call17, ptr %port_s, align 8, !dbg !186
    #dbg_declare(ptr %port_s, !174, !DIExpression(), !187)
  %call18 = call i64 @len(i64 %call13), !dbg !186
  %eq = icmp eq i64 %call18, 0, !dbg !186
  %eq.i64 = zext i1 %eq to i64, !dbg !186
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !186
  br i1 %cond19, label %then20, label %else21, !dbg !186

then20:                                           ; preds = %merge
  %addr23 = load i64, ptr %addr, align 8, !dbg !188, !tbaa !6
  %call24 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %addr23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !188
  %out25 = load i64, ptr %out, align 8, !dbg !188, !tbaa !6
  %s.ptr26 = inttoptr i64 %out25 to ptr, !dbg !188
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !188
  store i64 %call24, ptr %field27, align 8, !dbg !188
  %out28 = load i64, ptr %out, align 8, !dbg !189, !tbaa !6
  ret i64 %out28, !dbg !189

else21:                                           ; preds = %merge
  br label %merge22, !dbg !189

merge22:                                          ; preds = %else21
  %call29 = call i64 @brt_all_digits(i64 %call17), !dbg !189
  %not.cmp = icmp eq i64 %call29, 0, !dbg !189
  %not = zext i1 %not.cmp to i64, !dbg !189
  %cond30 = trunc i64 %not to i1, !dbg !189
  br i1 %cond30, label %then31, label %else32, !dbg !189

then31:                                           ; preds = %merge22
  %addr34 = load i64, ptr %addr, align 8, !dbg !190, !tbaa !6
  %call35 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %addr34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !190
  %out36 = load i64, ptr %out, align 8, !dbg !190, !tbaa !6
  %s.ptr37 = inttoptr i64 %out36 to ptr, !dbg !190
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !190
  store i64 %call35, ptr %field38, align 8, !dbg !190
  %out39 = load i64, ptr %out, align 8, !dbg !191, !tbaa !6
  ret i64 %out39, !dbg !191

else32:                                           ; preds = %merge22
  br label %merge33, !dbg !191

merge33:                                          ; preds = %else32
  %call40 = call i64 @brt_parse_digits(i64 %call17), !dbg !192
  %port_v = alloca i64, align 8, !dbg !192
  store i64 %call40, ptr %port_v, align 8, !dbg !192
    #dbg_declare(ptr %port_v, !175, !DIExpression(), !193)
  %le = icmp sle i64 %call40, 0, !dbg !192
  %le.i64 = zext i1 %le to i64, !dbg !192
  %cond41 = trunc i64 %le.i64 to i1, !dbg !192
  br i1 %cond41, label %then42, label %else43, !dbg !192

then42:                                           ; preds = %merge33
  %addr45 = load i64, ptr %addr, align 8, !dbg !194, !tbaa !6
  %call46 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %addr45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !194
  %out47 = load i64, ptr %out, align 8, !dbg !194, !tbaa !6
  %s.ptr48 = inttoptr i64 %out47 to ptr, !dbg !194
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !194
  store i64 %call46, ptr %field49, align 8, !dbg !194
  %out50 = load i64, ptr %out, align 8, !dbg !195, !tbaa !6
  ret i64 %out50, !dbg !195

else43:                                           ; preds = %merge33
  br label %merge44, !dbg !195

merge44:                                          ; preds = %else43
  %gt = icmp sgt i64 %call40, 65535, !dbg !195
  %gt.i64 = zext i1 %gt to i64, !dbg !195
  %cond51 = trunc i64 %gt.i64 to i1, !dbg !195
  br i1 %cond51, label %then52, label %else53, !dbg !195

then52:                                           ; preds = %merge44
  %addr55 = load i64, ptr %addr, align 8, !dbg !196, !tbaa !6
  %call56 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %addr55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !196
  %out57 = load i64, ptr %out, align 8, !dbg !196, !tbaa !6
  %s.ptr58 = inttoptr i64 %out57 to ptr, !dbg !196
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !196
  store i64 %call56, ptr %field59, align 8, !dbg !196
  %out60 = load i64, ptr %out, align 8, !dbg !197, !tbaa !6
  ret i64 %out60, !dbg !197

else53:                                           ; preds = %merge44
  br label %merge54, !dbg !197

merge54:                                          ; preds = %else53
  %ip_v = alloca i64, align 8, !dbg !198
  store i64 0, ptr %ip_v, align 8, !dbg !198, !tbaa !6
    #dbg_declare(ptr %ip_v, !176, !DIExpression(), !199)
  %streq = call i64 @str_eq(i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !198
  %cond61 = trunc i64 %streq to i1, !dbg !198
  br i1 %cond61, label %then62, label %else63, !dbg !198

then62:                                           ; preds = %merge54
  %call65 = call i64 @net_inaddr_loopback(), !dbg !200
  store i64 %call65, ptr %ip_v, align 8, !dbg !200, !tbaa !6
  br label %merge64, !dbg !200

else63:                                           ; preds = %merge54
  %streq66 = call i64 @str_eq(i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !200
  %cond67 = trunc i64 %streq66 to i1, !dbg !200
  br i1 %cond67, label %then68, label %else69, !dbg !200

merge64:                                          ; preds = %merge70, %then62
  %ifval82 = phi i64 [ %call65, %then62 ], [ %ifval, %merge70 ], !dbg !201
  %out83 = load i64, ptr %out, align 8, !dbg !202, !tbaa !6
  %s.ptr84 = inttoptr i64 %out83 to ptr, !dbg !202
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 0, !dbg !202
  store i64 1, ptr %field85, align 8, !dbg !202
  %ip_v86 = load i64, ptr %ip_v, align 8, !dbg !203, !tbaa !6
  %out87 = load i64, ptr %out, align 8, !dbg !203, !tbaa !6
  %s.ptr88 = inttoptr i64 %out87 to ptr, !dbg !203
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !203
  store i64 %ip_v86, ptr %field89, align 8, !dbg !203
  %out90 = load i64, ptr %out, align 8, !dbg !204, !tbaa !6
  %s.ptr91 = inttoptr i64 %out90 to ptr, !dbg !204
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 3, !dbg !204
  store i64 %call40, ptr %field92, align 8, !dbg !204
  %out93 = load i64, ptr %out, align 8, !dbg !205, !tbaa !6
  ret i64 %out93, !dbg !205

then68:                                           ; preds = %else63
  %call71 = call i64 @net_inaddr_loopback(), !dbg !206
  store i64 %call71, ptr %ip_v, align 8, !dbg !206, !tbaa !6
  br label %merge70, !dbg !206

else69:                                           ; preds = %else63
  %call72 = call i64 @brt_parse_dotted_ipv4(i64 %call13), !dbg !207
  %dotted = alloca i64, align 8, !dbg !207
  store i64 %call72, ptr %dotted, align 8, !dbg !207
    #dbg_declare(ptr %dotted, !177, !DIExpression(), !208)
  %lt = icmp slt i64 %call72, 0, !dbg !207
  %lt.i64 = zext i1 %lt to i64, !dbg !207
  %cond73 = trunc i64 %lt.i64 to i1, !dbg !207
  br i1 %cond73, label %then74, label %else75, !dbg !207

merge70:                                          ; preds = %merge76, %then68
  %ifval = phi i64 [ %call71, %then68 ], [ %call72, %merge76 ], !dbg !201
  br label %merge64, !dbg !201

then74:                                           ; preds = %else69
  %call77 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !209
  %out78 = load i64, ptr %out, align 8, !dbg !209, !tbaa !6
  %s.ptr79 = inttoptr i64 %out78 to ptr, !dbg !209
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 1, !dbg !209
  store i64 %call77, ptr %field80, align 8, !dbg !209
  %out81 = load i64, ptr %out, align 8, !dbg !210, !tbaa !6
  ret i64 %out81, !dbg !210

else75:                                           ; preds = %else69
  br label %merge76, !dbg !210

merge76:                                          ; preds = %else75
  store i64 %call72, ptr %ip_v, align 8, !dbg !201, !tbaa !6
  br label %merge70, !dbg !201
}

define i64 @brt_count_remaining_dispatch_units(i64 %0, i64 %1) !dbg !211 {
entry:
  %plan = alloca i64, align 8, !dbg !205
  store i64 %0, ptr %plan, align 8, !dbg !205
  %start_i = alloca i64, align 8, !dbg !205
  store i64 %1, ptr %start_i, align 8, !dbg !205
  %plan1 = load i64, ptr %plan, align 8, !dbg !216, !tbaa !6
  %call = call i64 @build_plan_unit_count(i64 %plan1), !dbg !216
  %n = alloca i64, align 8, !dbg !216
  store i64 %call, ptr %n, align 8, !dbg !216
    #dbg_declare(ptr %n, !213, !DIExpression(), !217)
  %remaining = alloca i64, align 8, !dbg !218
  store i64 0, ptr %remaining, align 8, !dbg !218, !tbaa !6
    #dbg_declare(ptr %remaining, !214, !DIExpression(), !219)
  %i = alloca i64, align 8, !dbg !220
  %start_i2 = load i64, ptr %start_i, align 8, !dbg !220, !tbaa !6
  store i64 %start_i2, ptr %i, align 8, !dbg !220, !tbaa !6
    #dbg_declare(ptr %i, !215, !DIExpression(), !221)
  br label %while.cond, !dbg !222

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !222, !tbaa !6
  %lt = icmp slt i64 %i3, %call, !dbg !222
  %lt.i64 = zext i1 %lt to i64, !dbg !222
  %cond = trunc i64 %lt.i64 to i1, !dbg !222
  br i1 %cond, label %while.body, label %while.end, !dbg !222

while.body:                                       ; preds = %while.cond
  %plan4 = load i64, ptr %plan, align 8, !dbg !222, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !222, !tbaa !6
  %call6 = call i64 @build_plan_unit_action(i64 %plan4, i64 %i5), !dbg !222
  %call7 = call i64 @build_action_cache_hit(), !dbg !222
  %ne = icmp ne i64 %call6, %call7, !dbg !222
  %ne.i64 = zext i1 %ne to i64, !dbg !222
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !222
  br i1 %cond8, label %then, label %else, !dbg !222

while.end:                                        ; preds = %while.cond
  %remaining12 = load i64, ptr %remaining, align 8, !dbg !223, !tbaa !6
  ret i64 %remaining12, !dbg !223

then:                                             ; preds = %while.body
  %remaining9 = load i64, ptr %remaining, align 8, !dbg !224, !tbaa !6
  %add = add i64 %remaining9, 1, !dbg !224
  store i64 %add, ptr %remaining, align 8, !dbg !224, !tbaa !6
  br label %merge, !dbg !224

else:                                             ; preds = %while.body
  br label %merge, !dbg !224

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !224
  %i10 = load i64, ptr %i, align 8, !dbg !225, !tbaa !6
  %add11 = add i64 %i10, 1, !dbg !225
  store i64 %add11, ptr %i, align 8, !dbg !225, !tbaa !6
  br label %while.cond, !dbg !225
}

declare i64 @build_plan_unit_count(i64)

declare i64 @build_plan_unit_action(i64, i64)

declare i64 @build_action_cache_hit()

define internal i64 @brt_basename(i64 %0) !dbg !226 {
entry:
  %path = alloca i64, align 8, !dbg !223
  store i64 %0, ptr %path, align 8, !dbg !223
  %i = alloca i64, align 8, !dbg !229
  %path1 = load i64, ptr %path, align 8, !dbg !229, !tbaa !6
  %call = call i64 @len(i64 %path1), !dbg !229
  %sub = sub i64 %call, 1, !dbg !229
  store i64 %sub, ptr %i, align 8, !dbg !229, !tbaa !6
    #dbg_declare(ptr %i, !228, !DIExpression(), !230)
  br label %while.cond, !dbg !231

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !231, !tbaa !6
  %ge = icmp sge i64 %i2, 0, !dbg !231
  %ge.i64 = zext i1 %ge to i64, !dbg !231
  %cond = trunc i64 %ge.i64 to i1, !dbg !231
  br i1 %cond, label %while.body, label %while.end, !dbg !231

while.body:                                       ; preds = %while.cond
  %path3 = load i64, ptr %path, align 8, !dbg !231, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !231, !tbaa !6
  %chr = call i64 @byte_at(i64 %path3, i64 %i4), !dbg !231
  %eq = icmp eq i64 %chr, 47, !dbg !231
  %eq.i64 = zext i1 %eq to i64, !dbg !231
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !231
  br i1 %cond5, label %then, label %else, !dbg !231

while.end:                                        ; preds = %while.cond
  %path13 = load i64, ptr %path, align 8, !dbg !232, !tbaa !6
  ret i64 %path13, !dbg !232

then:                                             ; preds = %while.body
  %path6 = load i64, ptr %path, align 8, !dbg !233, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !233, !tbaa !6
  %add = add i64 %i7, 1, !dbg !233
  %path8 = load i64, ptr %path, align 8, !dbg !233, !tbaa !6
  %call9 = call i64 @len(i64 %path8), !dbg !233
  %call10 = call i64 @slice(i64 %path6, i64 %add, i64 %call9), !dbg !233
  ret i64 %call10, !dbg !233

else:                                             ; preds = %while.body
  br label %merge, !dbg !233

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !234, !tbaa !6
  %sub12 = sub i64 %i11, 1, !dbg !234
  store i64 %sub12, ptr %i, align 8, !dbg !234, !tbaa !6
  br label %while.cond, !dbg !234
}

define internal i64 @brt_send_all(i64 %0, i64 %1) !dbg !235 {
entry:
  %fd = alloca i64, align 8, !dbg !232
  store i64 %0, ptr %fd, align 8, !dbg !232
  %payload = alloca i64, align 8, !dbg !232
  store i64 %1, ptr %payload, align 8, !dbg !232
  %sent = alloca i64, align 8, !dbg !242
  store i64 0, ptr %sent, align 8, !dbg !242, !tbaa !6
    #dbg_declare(ptr %sent, !237, !DIExpression(), !243)
  %payload1 = load i64, ptr %payload, align 8, !dbg !244, !tbaa !6
  %call = call i64 @len(i64 %payload1), !dbg !244
  %total = alloca i64, align 8, !dbg !244
  store i64 %call, ptr %total, align 8, !dbg !244
    #dbg_declare(ptr %total, !238, !DIExpression(), !245)
  %attempts = alloca i64, align 8, !dbg !246
  store i64 0, ptr %attempts, align 8, !dbg !246, !tbaa !6
    #dbg_declare(ptr %attempts, !239, !DIExpression(), !247)
  br label %while.cond, !dbg !248

while.cond:                                       ; preds = %merge16, %entry
  %sent2 = load i64, ptr %sent, align 8, !dbg !248, !tbaa !6
  %lt = icmp slt i64 %sent2, %call, !dbg !248
  %lt.i64 = zext i1 %lt to i64, !dbg !248
  %cond = trunc i64 %lt.i64 to i1, !dbg !248
  br i1 %cond, label %while.body, label %while.end, !dbg !248

while.body:                                       ; preds = %while.cond
  %payload3 = load i64, ptr %payload, align 8, !dbg !249, !tbaa !6
  %sent4 = load i64, ptr %sent, align 8, !dbg !249, !tbaa !6
  %call5 = call i64 @slice(i64 %payload3, i64 %sent4, i64 %call), !dbg !249
  %remaining = alloca i64, align 8, !dbg !249
  store i64 %call5, ptr %remaining, align 8, !dbg !249
    #dbg_declare(ptr %remaining, !240, !DIExpression(), !250)
  %fd6 = load i64, ptr %fd, align 8, !dbg !251, !tbaa !6
  %call7 = call i64 @tcp_send_str(i64 %fd6, i64 %call5), !dbg !251
  %n = alloca i64, align 8, !dbg !251
  store i64 %call7, ptr %n, align 8, !dbg !251
    #dbg_declare(ptr %n, !241, !DIExpression(), !252)
  %le = icmp sle i64 %call7, 0, !dbg !251
  %le.i64 = zext i1 %le to i64, !dbg !251
  %cond8 = trunc i64 %le.i64 to i1, !dbg !251
  br i1 %cond8, label %then, label %else, !dbg !251

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !253

then:                                             ; preds = %while.body
  ret i64 0, !dbg !254

else:                                             ; preds = %while.body
  br label %merge, !dbg !254

merge:                                            ; preds = %else
  %sent9 = load i64, ptr %sent, align 8, !dbg !255, !tbaa !6
  %add = add i64 %sent9, %call7, !dbg !255
  store i64 %add, ptr %sent, align 8, !dbg !255, !tbaa !6
  %attempts10 = load i64, ptr %attempts, align 8, !dbg !256, !tbaa !6
  %add11 = add i64 %attempts10, 1, !dbg !256
  store i64 %add11, ptr %attempts, align 8, !dbg !256, !tbaa !6
  %attempts12 = load i64, ptr %attempts, align 8, !dbg !256, !tbaa !6
  %gt = icmp sgt i64 %attempts12, 65536, !dbg !256
  %gt.i64 = zext i1 %gt to i64, !dbg !256
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !256
  br i1 %cond13, label %then14, label %else15, !dbg !256

then14:                                           ; preds = %merge
  ret i64 0, !dbg !257

else15:                                           ; preds = %merge
  br label %merge16, !dbg !257

merge16:                                          ; preds = %else15
  br label %while.cond, !dbg !257
}

define internal i64 @brt_recv_response(i64 %0) !dbg !258 {
entry:
  %fd = alloca i64, align 8, !dbg !253
  store i64 %0, ptr %fd, align 8, !dbg !253
  %buf = alloca i64, align 8, !dbg !270
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !270, !tbaa !6
    #dbg_declare(ptr %buf, !260, !DIExpression(), !271)
  %have_headers = alloca i64, align 8, !dbg !272
  store i64 0, ptr %have_headers, align 8, !dbg !272, !tbaa !6
    #dbg_declare(ptr %have_headers, !261, !DIExpression(), !273)
  %declared_total = alloca i64, align 8, !dbg !274
  store i64 0, ptr %declared_total, align 8, !dbg !274, !tbaa !6
    #dbg_declare(ptr %declared_total, !262, !DIExpression(), !275)
  %loops = alloca i64, align 8, !dbg !276
  store i64 0, ptr %loops, align 8, !dbg !276, !tbaa !6
    #dbg_declare(ptr %loops, !263, !DIExpression(), !277)
  br label %while.cond, !dbg !278

while.cond:                                       ; preds = %merge42, %entry
  %loops1 = load i64, ptr %loops, align 8, !dbg !278, !tbaa !6
  %lt = icmp slt i64 %loops1, 65536, !dbg !278
  %lt.i64 = zext i1 %lt to i64, !dbg !278
  %cond = trunc i64 %lt.i64 to i1, !dbg !278
  br i1 %cond, label %while.body, label %while.end, !dbg !278

while.body:                                       ; preds = %while.cond
  %have_headers2 = load i64, ptr %have_headers, align 8, !dbg !278, !tbaa !6
  %cond3 = trunc i64 %have_headers2 to i1, !dbg !278
  br i1 %cond3, label %then, label %else, !dbg !278

while.end:                                        ; preds = %while.cond
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !279
  %field86 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !279
  store i64 0, ptr %field86, align 8, !dbg !279
  %field87 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !279
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field87, align 8, !dbg !279
  %struct88 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !279
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct88, i32 0, i32 0, !dbg !279
  store i64 0, ptr %field89, align 8, !dbg !279
  %field90 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct88, i32 0, i32 1, !dbg !279
  store i64 0, ptr %field90, align 8, !dbg !279
  %field91 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct88, i32 0, i32 2, !dbg !279
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field91, align 8, !dbg !279
  %struct.i6492 = ptrtoint ptr %struct88 to i64, !dbg !279
  %field93 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct85, i32 0, i32 2, !dbg !279
  store i64 %struct.i6492, ptr %field93, align 8, !dbg !279
  %struct.i6494 = ptrtoint ptr %struct85 to i64, !dbg !279
  ret i64 %struct.i6494, !dbg !279

then:                                             ; preds = %while.body
  %buf4 = load i64, ptr %buf, align 8, !dbg !278, !tbaa !6
  %call = call i64 @len(i64 %buf4), !dbg !278
  %declared_total5 = load i64, ptr %declared_total, align 8, !dbg !278, !tbaa !6
  %ge = icmp sge i64 %call, %declared_total5, !dbg !278
  %ge.i64 = zext i1 %ge to i64, !dbg !278
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !278
  br i1 %cond6, label %then7, label %else8, !dbg !278

else:                                             ; preds = %while.body
  br label %merge, !dbg !280

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !280
  %fd12 = load i64, ptr %fd, align 8, !dbg !281, !tbaa !6
  %call13 = call i64 @tcp_recv_str(i64 %fd12, i64 65536), !dbg !281
  %chunk = alloca i64, align 8, !dbg !281
  store i64 %call13, ptr %chunk, align 8, !dbg !281
    #dbg_declare(ptr %chunk, !264, !DIExpression(), !282)
  %call14 = call i64 @len(i64 %call13), !dbg !281
  %eq = icmp eq i64 %call14, 0, !dbg !281
  %eq.i64 = zext i1 %eq to i64, !dbg !281
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !281
  br i1 %cond15, label %then16, label %else17, !dbg !281

then7:                                            ; preds = %then
  %buf10 = load i64, ptr %buf, align 8, !dbg !280, !tbaa !6
  %call11 = call i64 @wire_parse_response(i64 %buf10), !dbg !280
  ret i64 %call11, !dbg !280

else8:                                            ; preds = %then
  br label %merge9, !dbg !280

merge9:                                           ; preds = %else8
  br label %merge, !dbg !280

then16:                                           ; preds = %merge
  %buf19 = load i64, ptr %buf, align 8, !dbg !281, !tbaa !6
  %call20 = call i64 @len(i64 %buf19), !dbg !281
  %eq21 = icmp eq i64 %call20, 0, !dbg !281
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !281
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !281
  br i1 %cond23, label %then24, label %else25, !dbg !281

else17:                                           ; preds = %merge
  br label %merge18, !dbg !283

merge18:                                          ; preds = %else17
  %buf36 = load i64, ptr %buf, align 8, !dbg !284, !tbaa !6
  %call37 = call i64 @brt_cat(i64 %buf36, i64 %call13), !dbg !284
  store i64 %call37, ptr %buf, align 8, !dbg !284, !tbaa !6
  %have_headers38 = load i64, ptr %have_headers, align 8, !dbg !284, !tbaa !6
  %not.cmp = icmp eq i64 %have_headers38, 0, !dbg !284
  %not = zext i1 %not.cmp to i64, !dbg !284
  %cond39 = trunc i64 %not to i1, !dbg !284
  br i1 %cond39, label %then40, label %else41, !dbg !284

then24:                                           ; preds = %then16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !285
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !285
  store i64 0, ptr %field, align 8, !dbg !285
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !285
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field27, align 8, !dbg !285
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !285
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !285
  store i64 0, ptr %field29, align 8, !dbg !285
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !285
  store i64 0, ptr %field30, align 8, !dbg !285
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !285
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field31, align 8, !dbg !285
  %struct.i64 = ptrtoint ptr %struct28 to i64, !dbg !285
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !285
  store i64 %struct.i64, ptr %field32, align 8, !dbg !285
  %struct.i6433 = ptrtoint ptr %struct to i64, !dbg !285
  ret i64 %struct.i6433, !dbg !285

else25:                                           ; preds = %then16
  br label %merge26, !dbg !285

merge26:                                          ; preds = %else25
  %buf34 = load i64, ptr %buf, align 8, !dbg !283, !tbaa !6
  %call35 = call i64 @wire_parse_response(i64 %buf34), !dbg !283
  ret i64 %call35, !dbg !283

then40:                                           ; preds = %merge18
  %buf43 = load i64, ptr %buf, align 8, !dbg !286, !tbaa !6
  %call44 = call i64 @wire_parse_response(i64 %buf43), !dbg !286
  %probe = alloca i64, align 8, !dbg !286
  store i64 %call44, ptr %probe, align 8, !dbg !286
    #dbg_declare(ptr %probe, !265, !DIExpression(), !287)
  %call45 = call i64 @wire_response_parse_ok(i64 %call44), !dbg !286
  %cond46 = trunc i64 %call45 to i1, !dbg !286
  br i1 %cond46, label %then47, label %else48, !dbg !286

else41:                                           ; preds = %merge18
  br label %merge42, !dbg !288

merge42:                                          ; preds = %else41, %merge54
  %ifval82 = phi i64 [ %ifval81, %merge54 ], [ 0, %else41 ], !dbg !288
  %loops83 = load i64, ptr %loops, align 8, !dbg !289, !tbaa !6
  %add84 = add i64 %loops83, 1, !dbg !289
  store i64 %add84, ptr %loops, align 8, !dbg !289, !tbaa !6
  br label %while.cond, !dbg !289

then47:                                           ; preds = %then40
  ret i64 %call44, !dbg !290

else48:                                           ; preds = %then40
  br label %merge49, !dbg !290

merge49:                                          ; preds = %else48
  %call50 = call i64 @wire_response_parse_error_msg(i64 %call44), !dbg !291
  %msg = alloca i64, align 8, !dbg !291
  store i64 %call50, ptr %msg, align 8, !dbg !291
    #dbg_declare(ptr %msg, !266, !DIExpression(), !292)
  %streq = call i64 @str_eq(i64 %call50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !291
  %cond51 = trunc i64 %streq to i1, !dbg !291
  br i1 %cond51, label %then52, label %else53, !dbg !291

then52:                                           ; preds = %merge49
  %call55 = call i64 @wire_response_parse_get(i64 %call44), !dbg !293
  %r = alloca i64, align 8, !dbg !293
  store i64 %call55, ptr %r, align 8, !dbg !293
    #dbg_declare(ptr %r, !267, !DIExpression(), !294)
  %call56 = call i64 @wire_response_size(i64 %call55), !dbg !295
  %declared_size = alloca i64, align 8, !dbg !295
  store i64 %call56, ptr %declared_size, align 8, !dbg !295
    #dbg_declare(ptr %declared_size, !268, !DIExpression(), !296)
  %ge57 = icmp sge i64 %call56, 0, !dbg !295
  %ge.i6458 = zext i1 %ge57 to i64, !dbg !295
  %cond59 = trunc i64 %ge.i6458 to i1, !dbg !295
  br i1 %cond59, label %then60, label %else61, !dbg !295

else53:                                           ; preds = %merge49
  ret i64 %call44, !dbg !288

merge54:                                          ; preds = %merge62
  br label %merge42, !dbg !288

then60:                                           ; preds = %then52
  %buf63 = load i64, ptr %buf, align 8, !dbg !297, !tbaa !6
  %call64 = call i64 @wire_find_header_end(i64 %buf63), !dbg !297
  %he = alloca i64, align 8, !dbg !297
  store i64 %call64, ptr %he, align 8, !dbg !297
    #dbg_declare(ptr %he, !269, !DIExpression(), !298)
  %gt = icmp sgt i64 %call64, 0, !dbg !297
  %gt.i64 = zext i1 %gt to i64, !dbg !297
  %cond65 = trunc i64 %gt.i64 to i1, !dbg !297
  br i1 %cond65, label %then66, label %else67, !dbg !297

else61:                                           ; preds = %then52
  br label %merge62, !dbg !299

merge62:                                          ; preds = %else61, %merge68
  %ifval81 = phi i64 [ %ifval80, %merge68 ], [ 0, %else61 ], !dbg !299
  br label %merge54, !dbg !299

then66:                                           ; preds = %then60
  %add = add i64 %call64, %call56, !dbg !300
  store i64 %add, ptr %declared_total, align 8, !dbg !300, !tbaa !6
  store i64 1, ptr %have_headers, align 8, !dbg !301, !tbaa !6
  %buf69 = load i64, ptr %buf, align 8, !dbg !301, !tbaa !6
  %call70 = call i64 @len(i64 %buf69), !dbg !301
  %declared_total71 = load i64, ptr %declared_total, align 8, !dbg !301, !tbaa !6
  %ge72 = icmp sge i64 %call70, %declared_total71, !dbg !301
  %ge.i6473 = zext i1 %ge72 to i64, !dbg !301
  %cond74 = trunc i64 %ge.i6473 to i1, !dbg !301
  br i1 %cond74, label %then75, label %else76, !dbg !301

else67:                                           ; preds = %then60
  br label %merge68, !dbg !299

merge68:                                          ; preds = %else67, %merge77
  %ifval80 = phi i64 [ 0, %merge77 ], [ 0, %else67 ], !dbg !299
  br label %merge62, !dbg !299

then75:                                           ; preds = %then66
  %buf78 = load i64, ptr %buf, align 8, !dbg !299, !tbaa !6
  %call79 = call i64 @wire_parse_response(i64 %buf78), !dbg !299
  ret i64 %call79, !dbg !299

else76:                                           ; preds = %then66
  br label %merge77, !dbg !299

merge77:                                          ; preds = %else76
  br label %merge68, !dbg !299
}

declare i64 @wire_parse_response(i64)

declare i64 @wire_response_parse_ok(i64)

declare i64 @wire_response_parse_error_msg(i64)

declare i64 @wire_response_parse_get(i64)

declare i64 @wire_response_size(i64)

declare i64 @wire_find_header_end(i64)

define i64 @BrtUnitOutcome.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !279
  %ok = load i64, ptr %f.ptr, align 8, !dbg !279
  ret i64 %ok, !dbg !279
}

define i64 @BrtUnitOutcome.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !279
  store i64 %1, ptr %f.ptr, align 8, !dbg !279
  ret i64 0, !dbg !279
}

define i64 @BrtUnitOutcome.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !279
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !279
  ret i64 %error_msg, !dbg !279
}

define i64 @BrtUnitOutcome.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !279
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !279
  store i64 %1, ptr %f.ptr, align 8, !dbg !279
  ret i64 0, !dbg !279
}

define i64 @brt_unit_outcome_ok(i64 %0) !dbg !302 {
entry:
  %o = alloca i64, align 8, !dbg !279
  store i64 %0, ptr %o, align 8, !dbg !279
  %o1 = load i64, ptr %o, align 8, !dbg !303, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !303
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !303
  %ok = load i64, ptr %field, align 8, !dbg !303
  ret i64 %ok, !dbg !303
}

define i64 @brt_unit_outcome_error_msg(i64 %0) !dbg !304 {
entry:
  %o = alloca i64, align 8, !dbg !303
  store i64 %0, ptr %o, align 8, !dbg !303
  %o1 = load i64, ptr %o, align 8, !dbg !305, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !305
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !305
  %error_msg = load i64, ptr %field, align 8, !dbg !305
  ret i64 %error_msg, !dbg !305
}

define i64 @brt_dispatch_one(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !306 {
entry:
  %plan = alloca i64, align 8, !dbg !305
  store i64 %0, ptr %plan, align 8, !dbg !305
  %unit_index = alloca i64, align 8, !dbg !305
  store i64 %1, ptr %unit_index, align 8, !dbg !305
  %addr = alloca i64, align 8, !dbg !305
  store i64 %2, ptr %addr, align 8, !dbg !305
  %addr_s = alloca i64, align 8, !dbg !305
  store i64 %3, ptr %addr_s, align 8, !dbg !305
  %verbose = alloca i64, align 8, !dbg !305
  store i64 %4, ptr %verbose, align 8, !dbg !305
  %out = alloca i64, align 8, !dbg !323
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !323
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !323
  store i64 0, ptr %field, align 8, !dbg !323
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !323
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !323
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !323
  store i64 %struct.i64, ptr %out, align 8, !dbg !323, !tbaa !6
    #dbg_declare(ptr %out, !308, !DIExpression(), !324)
  %plan2 = load i64, ptr %plan, align 8, !dbg !325, !tbaa !6
  %unit_index3 = load i64, ptr %unit_index, align 8, !dbg !325, !tbaa !6
  %call = call i64 @build_plan_unit_name(i64 %plan2, i64 %unit_index3), !dbg !325
  %unit_name = alloca i64, align 8, !dbg !325
  store i64 %call, ptr %unit_name, align 8, !dbg !325
    #dbg_declare(ptr %unit_name, !309, !DIExpression(), !326)
  %plan4 = load i64, ptr %plan, align 8, !dbg !327, !tbaa !6
  %unit_index5 = load i64, ptr %unit_index, align 8, !dbg !327, !tbaa !6
  %call6 = call i64 @build_plan_unit_source_count(i64 %plan4, i64 %unit_index5), !dbg !327
  %sc = alloca i64, align 8, !dbg !327
  store i64 %call6, ptr %sc, align 8, !dbg !327
    #dbg_declare(ptr %sc, !310, !DIExpression(), !328)
  %s = alloca i64, align 8, !dbg !329
  store i64 0, ptr %s, align 8, !dbg !329, !tbaa !6
    #dbg_declare(ptr %s, !311, !DIExpression(), !330)
  br label %while.cond, !dbg !331

while.cond:                                       ; preds = %merge102, %entry
  %s7 = load i64, ptr %s, align 8, !dbg !331, !tbaa !6
  %lt = icmp slt i64 %s7, %call6, !dbg !331
  %lt.i64 = zext i1 %lt to i64, !dbg !331
  %cond = trunc i64 %lt.i64 to i1, !dbg !331
  br i1 %cond, label %while.body, label %while.end, !dbg !331

while.body:                                       ; preds = %while.cond
  %plan8 = load i64, ptr %plan, align 8, !dbg !332, !tbaa !6
  %unit_index9 = load i64, ptr %unit_index, align 8, !dbg !332, !tbaa !6
  %s10 = load i64, ptr %s, align 8, !dbg !332, !tbaa !6
  %call11 = call i64 @build_plan_unit_source_at(i64 %plan8, i64 %unit_index9, i64 %s10), !dbg !332
  %src_path = alloca i64, align 8, !dbg !332
  store i64 %call11, ptr %src_path, align 8, !dbg !332
    #dbg_declare(ptr %src_path, !312, !DIExpression(), !333)
  %plan12 = load i64, ptr %plan, align 8, !dbg !334, !tbaa !6
  %unit_index13 = load i64, ptr %unit_index, align 8, !dbg !334, !tbaa !6
  %s14 = load i64, ptr %s, align 8, !dbg !334, !tbaa !6
  %call15 = call i64 @build_plan_unit_out_ll_at(i64 %plan12, i64 %unit_index13, i64 %s14), !dbg !334
  %out_ll_path = alloca i64, align 8, !dbg !334
  store i64 %call15, ptr %out_ll_path, align 8, !dbg !334
    #dbg_declare(ptr %out_ll_path, !313, !DIExpression(), !335)
  %call16 = call i64 @fs_read_file(i64 %call11), !dbg !336
  %rd = alloca i64, align 8, !dbg !336
  store i64 %call16, ptr %rd, align 8, !dbg !336
    #dbg_declare(ptr %rd, !314, !DIExpression(), !337)
  %call17 = call i64 @fs_read_ok(i64 %call16), !dbg !336
  %not.cmp = icmp eq i64 %call17, 0, !dbg !336
  %not = zext i1 %not.cmp to i64, !dbg !336
  %cond18 = trunc i64 %not to i1, !dbg !336
  br i1 %cond18, label %then, label %else, !dbg !336

while.end:                                        ; preds = %while.cond
  %out109 = load i64, ptr %out, align 8, !dbg !338, !tbaa !6
  %s.ptr110 = inttoptr i64 %out109 to ptr, !dbg !338
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !338
  store i64 1, ptr %field111, align 8, !dbg !338
  %verbose112 = load i64, ptr %verbose, align 8, !dbg !338, !tbaa !6
  %cond113 = trunc i64 %verbose112 to i1, !dbg !338
  br i1 %cond113, label %then114, label %else115, !dbg !338

then:                                             ; preds = %while.body
  %call19 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call11), !dbg !339
  %out20 = load i64, ptr %out, align 8, !dbg !339, !tbaa !6
  %s.ptr = inttoptr i64 %out20 to ptr, !dbg !339
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !339
  store i64 %call19, ptr %field21, align 8, !dbg !339
  %out22 = load i64, ptr %out, align 8, !dbg !340, !tbaa !6
  ret i64 %out22, !dbg !340

else:                                             ; preds = %while.body
  br label %merge, !dbg !340

merge:                                            ; preds = %else
  %call23 = call i64 @fs_read_contents(i64 %call16), !dbg !341
  %src_body = alloca i64, align 8, !dbg !341
  store i64 %call23, ptr %src_body, align 8, !dbg !341
    #dbg_declare(ptr %src_body, !315, !DIExpression(), !342)
  %call24 = call i64 @brt_basename(i64 %call11), !dbg !343
  %src_basename = alloca i64, align 8, !dbg !343
  store i64 %call24, ptr %src_basename, align 8, !dbg !343
    #dbg_declare(ptr %src_basename, !316, !DIExpression(), !344)
  %addr25 = load i64, ptr %addr, align 8, !dbg !345, !tbaa !6
  %call26 = call i64 @brt_addr_ip(i64 %addr25), !dbg !345
  %addr27 = load i64, ptr %addr, align 8, !dbg !345, !tbaa !6
  %call28 = call i64 @brt_addr_port(i64 %addr27), !dbg !345
  %call29 = call i64 @tcp_connect(i64 %call26, i64 %call28), !dbg !345
  %fd = alloca i64, align 8, !dbg !345
  store i64 %call29, ptr %fd, align 8, !dbg !345
    #dbg_declare(ptr %fd, !317, !DIExpression(), !346)
  %le = icmp sle i64 %call29, 0, !dbg !345
  %le.i64 = zext i1 %le to i64, !dbg !345
  %cond30 = trunc i64 %le.i64 to i1, !dbg !345
  br i1 %cond30, label %then31, label %else32, !dbg !345

then31:                                           ; preds = %merge
  %addr_s34 = load i64, ptr %addr_s, align 8, !dbg !347, !tbaa !6
  %call35 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %call), !dbg !347
  %call36 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %addr_s34, i64 %call35), !dbg !347
  %out37 = load i64, ptr %out, align 8, !dbg !347, !tbaa !6
  %s.ptr38 = inttoptr i64 %out37 to ptr, !dbg !347
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !347
  store i64 %call36, ptr %field39, align 8, !dbg !347
  %out40 = load i64, ptr %out, align 8, !dbg !348, !tbaa !6
  ret i64 %out40, !dbg !348

else32:                                           ; preds = %merge
  br label %merge33, !dbg !348

merge33:                                          ; preds = %else32
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !349
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 0, !dbg !349
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !349
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 1, !dbg !349
  store i64 %call, ptr %field43, align 8, !dbg !349
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 2, !dbg !349
  store i64 %call24, ptr %field44, align 8, !dbg !349
  %call45 = call i64 @len(i64 %call23), !dbg !349
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 3, !dbg !349
  store i64 %call45, ptr %field46, align 8, !dbg !349
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 4, !dbg !349
  store i64 %call23, ptr %field47, align 8, !dbg !349
  %struct.i6448 = ptrtoint ptr %struct41 to i64, !dbg !349
  %req = alloca i64, align 8, !dbg !349
  store i64 %struct.i6448, ptr %req, align 8, !dbg !349
    #dbg_declare(ptr %req, !318, !DIExpression(), !350)
  %call49 = call i64 @wire_encode_request(i64 %struct.i6448), !dbg !351
  %wire_bytes = alloca i64, align 8, !dbg !351
  store i64 %call49, ptr %wire_bytes, align 8, !dbg !351
    #dbg_declare(ptr %wire_bytes, !319, !DIExpression(), !352)
  %call50 = call i64 @brt_send_all(i64 %call29, i64 %call49), !dbg !351
  %not.cmp51 = icmp eq i64 %call50, 0, !dbg !351
  %not52 = zext i1 %not.cmp51 to i64, !dbg !351
  %cond53 = trunc i64 %not52 to i1, !dbg !351
  br i1 %cond53, label %then54, label %else55, !dbg !351

then54:                                           ; preds = %merge33
  %call57 = call i64 @tcp_close_now(i64 %call29), !dbg !351
  %call58 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call), !dbg !353
  %out59 = load i64, ptr %out, align 8, !dbg !353, !tbaa !6
  %s.ptr60 = inttoptr i64 %out59 to ptr, !dbg !353
  %field61 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !353
  store i64 %call58, ptr %field61, align 8, !dbg !353
  %out62 = load i64, ptr %out, align 8, !dbg !354, !tbaa !6
  ret i64 %out62, !dbg !354

else55:                                           ; preds = %merge33
  br label %merge56, !dbg !354

merge56:                                          ; preds = %else55
  %call63 = call i64 @brt_recv_response(i64 %call29), !dbg !355
  %parsed = alloca i64, align 8, !dbg !355
  store i64 %call63, ptr %parsed, align 8, !dbg !355
    #dbg_declare(ptr %parsed, !320, !DIExpression(), !356)
  %call64 = call i64 @tcp_close(i64 %call29), !dbg !355
  %call65 = call i64 @wire_response_parse_ok(i64 %call63), !dbg !355
  %not.cmp66 = icmp eq i64 %call65, 0, !dbg !355
  %not67 = zext i1 %not.cmp66 to i64, !dbg !355
  %cond68 = trunc i64 %not67 to i1, !dbg !355
  br i1 %cond68, label %then69, label %else70, !dbg !355

then69:                                           ; preds = %merge56
  %call72 = call i64 @wire_response_parse_error_msg(i64 %call63), !dbg !357
  %call73 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call72), !dbg !357
  %call74 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call, i64 %call73), !dbg !357
  %out75 = load i64, ptr %out, align 8, !dbg !357, !tbaa !6
  %s.ptr76 = inttoptr i64 %out75 to ptr, !dbg !357
  %field77 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !357
  store i64 %call74, ptr %field77, align 8, !dbg !357
  %out78 = load i64, ptr %out, align 8, !dbg !358, !tbaa !6
  ret i64 %out78, !dbg !358

else70:                                           ; preds = %merge56
  br label %merge71, !dbg !358

merge71:                                          ; preds = %else70
  %call79 = call i64 @wire_response_parse_get(i64 %call63), !dbg !359
  %resp = alloca i64, align 8, !dbg !359
  store i64 %call79, ptr %resp, align 8, !dbg !359
    #dbg_declare(ptr %resp, !321, !DIExpression(), !360)
  %call80 = call i64 @wire_response_ok(i64 %call79), !dbg !359
  %not.cmp81 = icmp eq i64 %call80, 0, !dbg !359
  %not82 = zext i1 %not.cmp81 to i64, !dbg !359
  %cond83 = trunc i64 %not82 to i1, !dbg !359
  br i1 %cond83, label %then84, label %else85, !dbg !359

then84:                                           ; preds = %merge71
  %call87 = call i64 @wire_response_body(i64 %call79), !dbg !361
  %call88 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %call87), !dbg !361
  %call89 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call, i64 %call88), !dbg !361
  %out90 = load i64, ptr %out, align 8, !dbg !361, !tbaa !6
  %s.ptr91 = inttoptr i64 %out90 to ptr, !dbg !361
  %field92 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr91, i32 0, i32 1, !dbg !361
  store i64 %call89, ptr %field92, align 8, !dbg !361
  %out93 = load i64, ptr %out, align 8, !dbg !362, !tbaa !6
  ret i64 %out93, !dbg !362

else85:                                           ; preds = %merge71
  br label %merge86, !dbg !362

merge86:                                          ; preds = %else85
  %call94 = call i64 @wire_response_body(i64 %call79), !dbg !363
  %call95 = call i64 @fs_write_file(i64 %call15, i64 %call94), !dbg !363
  %wr = alloca i64, align 8, !dbg !363
  store i64 %call95, ptr %wr, align 8, !dbg !363
    #dbg_declare(ptr %wr, !322, !DIExpression(), !364)
  %call96 = call i64 @fs_write_ok(i64 %call95), !dbg !363
  %not.cmp97 = icmp eq i64 %call96, 0, !dbg !363
  %not98 = zext i1 %not.cmp97 to i64, !dbg !363
  %cond99 = trunc i64 %not98 to i1, !dbg !363
  br i1 %cond99, label %then100, label %else101, !dbg !363

then100:                                          ; preds = %merge86
  %call103 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call15), !dbg !365
  %out104 = load i64, ptr %out, align 8, !dbg !365, !tbaa !6
  %s.ptr105 = inttoptr i64 %out104 to ptr, !dbg !365
  %field106 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr105, i32 0, i32 1, !dbg !365
  store i64 %call103, ptr %field106, align 8, !dbg !365
  %out107 = load i64, ptr %out, align 8, !dbg !366, !tbaa !6
  ret i64 %out107, !dbg !366

else101:                                          ; preds = %merge86
  br label %merge102, !dbg !366

merge102:                                         ; preds = %else101
  %s108 = load i64, ptr %s, align 8, !dbg !367, !tbaa !6
  %add = add i64 %s108, 1, !dbg !367
  store i64 %add, ptr %s, align 8, !dbg !367, !tbaa !6
  br label %while.cond, !dbg !367

then114:                                          ; preds = %while.end
  %call117 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %call), !dbg !338
  %call118 = call i64 @eprintln(i64 %call117), !dbg !338
  br label %merge116, !dbg !338

else115:                                          ; preds = %while.end
  br label %merge116, !dbg !338

merge116:                                         ; preds = %else115, %then114
  %ifval = phi i64 [ %call118, %then114 ], [ 0, %else115 ], !dbg !338
  %out119 = load i64, ptr %out, align 8, !dbg !368, !tbaa !6
  ret i64 %out119, !dbg !368
}

declare i64 @build_plan_unit_name(i64, i64)

declare i64 @build_plan_unit_source_count(i64, i64)

declare i64 @build_plan_unit_source_at(i64, i64, i64)

declare i64 @build_plan_unit_out_ll_at(i64, i64, i64)

declare i64 @wire_encode_request(i64)

declare i64 @wire_response_ok(i64)

declare i64 @wire_response_body(i64)

define i64 @brt_dispatch_tcp(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !369 {
entry:
  %plan = alloca i64, align 8, !dbg !368
  store i64 %0, ptr %plan, align 8, !dbg !368
  %velac_path = alloca i64, align 8, !dbg !368
  store i64 %1, ptr %velac_path, align 8, !dbg !368
  %cache_dir = alloca i64, align 8, !dbg !368
  store i64 %2, ptr %cache_dir, align 8, !dbg !368
  %cluster = alloca i64, align 8, !dbg !368
  store i64 %3, ptr %cluster, align 8, !dbg !368
  %verbose = alloca i64, align 8, !dbg !368
  store i64 %4, ptr %verbose, align 8, !dbg !368
  %r = alloca i64, align 8, !dbg !392
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !392
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !392
  store i64 0, ptr %field, align 8, !dbg !392
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !392
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !392
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !392
  store i64 0, ptr %field2, align 8, !dbg !392
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !392
  store i64 0, ptr %field3, align 8, !dbg !392
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !392
  store i64 %struct.i64, ptr %r, align 8, !dbg !392, !tbaa !6
    #dbg_declare(ptr %r, !371, !DIExpression(), !393)
  %cluster4 = load i64, ptr %cluster, align 8, !dbg !394, !tbaa !6
  %call = call i64 @rbe_cluster_worker_count(i64 %cluster4), !dbg !394
  %wcount = alloca i64, align 8, !dbg !394
  store i64 %call, ptr %wcount, align 8, !dbg !394
    #dbg_declare(ptr %wcount, !372, !DIExpression(), !395)
  %eq = icmp eq i64 %call, 0, !dbg !394
  %eq.i64 = zext i1 %eq to i64, !dbg !394
  %cond = trunc i64 %eq.i64 to i1, !dbg !394
  br i1 %cond, label %then, label %else, !dbg !394

then:                                             ; preds = %entry
  %r5 = load i64, ptr %r, align 8, !dbg !396, !tbaa !6
  %s.ptr = inttoptr i64 %r5 to ptr, !dbg !396
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !396
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !396
  %r7 = load i64, ptr %r, align 8, !dbg !397, !tbaa !6
  ret i64 %r7, !dbg !397

else:                                             ; preds = %entry
  br label %merge, !dbg !397

merge:                                            ; preds = %else
  %health = alloca i64, align 8, !dbg !398
  %call8 = call i64 @cluster_health_new(i64 %call), !dbg !398
  store i64 %call8, ptr %health, align 8, !dbg !398, !tbaa !6
    #dbg_declare(ptr %health, !373, !DIExpression(), !399)
  %plan9 = load i64, ptr %plan, align 8, !dbg !400, !tbaa !6
  %call10 = call i64 @build_plan_unit_count(i64 %plan9), !dbg !400
  %n = alloca i64, align 8, !dbg !400
  store i64 %call10, ptr %n, align 8, !dbg !400
    #dbg_declare(ptr %n, !374, !DIExpression(), !401)
  %i = alloca i64, align 8, !dbg !402
  store i64 0, ptr %i, align 8, !dbg !402, !tbaa !6
    #dbg_declare(ptr %i, !375, !DIExpression(), !403)
  %rr_cursor = alloca i64, align 8, !dbg !404
  store i64 0, ptr %rr_cursor, align 8, !dbg !404, !tbaa !6
    #dbg_declare(ptr %rr_cursor, !376, !DIExpression(), !405)
  %failed = alloca i64, align 8, !dbg !406
  store i64 0, ptr %failed, align 8, !dbg !406, !tbaa !6
    #dbg_declare(ptr %failed, !377, !DIExpression(), !407)
  br label %while.cond, !dbg !408

while.cond:                                       ; preds = %merge22, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !408, !tbaa !6
  %lt = icmp slt i64 %i11, %call10, !dbg !408
  %lt.i64 = zext i1 %lt to i64, !dbg !408
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !408
  br i1 %cond12, label %while.body, label %while.end, !dbg !408

while.body:                                       ; preds = %while.cond
  %plan13 = load i64, ptr %plan, align 8, !dbg !409, !tbaa !6
  %i14 = load i64, ptr %i, align 8, !dbg !409, !tbaa !6
  %call15 = call i64 @build_plan_unit_action(i64 %plan13, i64 %i14), !dbg !409
  %action = alloca i64, align 8, !dbg !409
  store i64 %call15, ptr %action, align 8, !dbg !409
    #dbg_declare(ptr %action, !378, !DIExpression(), !410)
  %call16 = call i64 @build_action_cache_hit(), !dbg !409
  %eq17 = icmp eq i64 %call15, %call16, !dbg !409
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !409
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !409
  br i1 %cond19, label %then20, label %else21, !dbg !409

while.end:                                        ; preds = %merge179, %while.cond
  %failed195 = load i64, ptr %failed, align 8, !dbg !411, !tbaa !6
  %not.cmp196 = icmp eq i64 %failed195, 0, !dbg !411
  %not197 = zext i1 %not.cmp196 to i64, !dbg !411
  %cond198 = trunc i64 %not197 to i1, !dbg !411
  br i1 %cond198, label %then199, label %else200, !dbg !411

then20:                                           ; preds = %while.body
  %i23 = load i64, ptr %i, align 8, !dbg !412, !tbaa !6
  %add = add i64 %i23, 1, !dbg !412
  store i64 %add, ptr %i, align 8, !dbg !412, !tbaa !6
  br label %merge22, !dbg !412

else21:                                           ; preds = %while.body
  %plan24 = load i64, ptr %plan, align 8, !dbg !413, !tbaa !6
  %i25 = load i64, ptr %i, align 8, !dbg !413, !tbaa !6
  %call26 = call i64 @build_plan_unit_name(i64 %plan24, i64 %i25), !dbg !413
  %unit_name = alloca i64, align 8, !dbg !413
  store i64 %call26, ptr %unit_name, align 8, !dbg !413
    #dbg_declare(ptr %unit_name, !379, !DIExpression(), !414)
  %attempts = alloca i64, align 8, !dbg !415
  store i64 0, ptr %attempts, align 8, !dbg !415, !tbaa !6
    #dbg_declare(ptr %attempts, !380, !DIExpression(), !416)
  %unit_done = alloca i64, align 8, !dbg !417
  store i64 0, ptr %unit_done, align 8, !dbg !417, !tbaa !6
    #dbg_declare(ptr %unit_done, !381, !DIExpression(), !418)
  %last_err = alloca i64, align 8, !dbg !419
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %last_err, align 8, !dbg !419, !tbaa !6
    #dbg_declare(ptr %last_err, !382, !DIExpression(), !420)
  br label %while.cond27, !dbg !421

merge22:                                          ; preds = %merge115, %then20
  %ifval194 = phi i64 [ %add, %then20 ], [ %add193, %merge115 ], !dbg !411
  br label %while.cond, !dbg !411

while.cond27:                                     ; preds = %post.break108, %merge99, %then58, %else21
  %attempts30 = load i64, ptr %attempts, align 8, !dbg !421, !tbaa !6
  %lt31 = icmp slt i64 %attempts30, %call, !dbg !421
  %lt.i6432 = zext i1 %lt31 to i64, !dbg !421
  %cond33 = trunc i64 %lt.i6432 to i1, !dbg !421
  br i1 %cond33, label %while.body28, label %while.end29, !dbg !421

while.body28:                                     ; preds = %while.cond27
  %health34 = load i64, ptr %health, align 8, !dbg !422, !tbaa !6
  %ref = load ptr, ptr %health, align 8, !dbg !422, !tbaa !423
  %rr_cursor35 = load i64, ptr %rr_cursor, align 8, !dbg !422, !tbaa !6
  %call36 = call i64 @cluster_health_first_healthy_from(ptr %ref, i64 %rr_cursor35), !dbg !422
  %w = alloca i64, align 8, !dbg !422
  store i64 %call36, ptr %w, align 8, !dbg !422
    #dbg_declare(ptr %w, !383, !DIExpression(), !425)
  %lt37 = icmp slt i64 %call36, 0, !dbg !422
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !422
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !422
  br i1 %cond39, label %then40, label %else41, !dbg !422

while.end29:                                      ; preds = %merge91, %then80, %then40, %while.cond27
  %unit_done109 = load i64, ptr %unit_done, align 8, !dbg !426, !tbaa !6
  %not.cmp110 = icmp eq i64 %unit_done109, 0, !dbg !426
  %not111 = zext i1 %not.cmp110 to i64, !dbg !426
  %cond112 = trunc i64 %not111 to i1, !dbg !426
  br i1 %cond112, label %then113, label %else114, !dbg !426

then40:                                           ; preds = %while.body28
  %em = alloca i64, align 8, !dbg !427
  %call43 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !427
  store i64 %call43, ptr %em, align 8, !dbg !427, !tbaa !6
    #dbg_declare(ptr %em, !384, !DIExpression(), !428)
  %em44 = load i64, ptr %em, align 8, !dbg !429, !tbaa !6
  %health45 = load i64, ptr %health, align 8, !dbg !429, !tbaa !6
  %ref46 = load ptr, ptr %health, align 8, !dbg !429, !tbaa !423
  %call47 = call i64 @cluster_health_format_summary(ptr %ref46), !dbg !429
  %call48 = call i64 @brt_cat(i64 %em44, i64 %call47), !dbg !429
  store i64 %call48, ptr %em, align 8, !dbg !429, !tbaa !6
  %em49 = load i64, ptr %em, align 8, !dbg !430, !tbaa !6
  %call50 = call i64 @brt_cat(i64 %em49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !430
  store i64 %call50, ptr %em, align 8, !dbg !430, !tbaa !6
  %em51 = load i64, ptr %em, align 8, !dbg !431, !tbaa !6
  store i64 %em51, ptr %last_err, align 8, !dbg !431, !tbaa !6
  br label %while.end29, !dbg !432

else41:                                           ; preds = %while.body28
  br label %merge42, !dbg !432

merge42:                                          ; preds = %else41, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else41 ], !dbg !432
  %add52 = add i64 %call36, 1, !dbg !433
  store i64 %add52, ptr %rr_cursor, align 8, !dbg !433, !tbaa !6
  %cluster53 = load i64, ptr %cluster, align 8, !dbg !434, !tbaa !6
  %call54 = call i64 @rbe_cluster_worker_address_at(i64 %cluster53, i64 %call36), !dbg !434
  %addr_s = alloca i64, align 8, !dbg !434
  store i64 %call54, ptr %addr_s, align 8, !dbg !434
    #dbg_declare(ptr %addr_s, !385, !DIExpression(), !435)
  %call55 = call i64 @brt_resolve_address(i64 %call54), !dbg !436
  %addr = alloca i64, align 8, !dbg !436
  store i64 %call55, ptr %addr, align 8, !dbg !436
    #dbg_declare(ptr %addr, !386, !DIExpression(), !437)
  %call56 = call i64 @brt_addr_ok(i64 %call55), !dbg !436
  %not.cmp = icmp eq i64 %call56, 0, !dbg !436
  %not = zext i1 %not.cmp to i64, !dbg !436
  %cond57 = trunc i64 %not to i1, !dbg !436
  br i1 %cond57, label %then58, label %else59, !dbg !436

post.break:                                       ; No predecessors!
  br label %merge42, !dbg !432

then58:                                           ; preds = %merge42
  %em61 = alloca i64, align 8, !dbg !438
  %call62 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !438
  store i64 %call62, ptr %em61, align 8, !dbg !438, !tbaa !6
    #dbg_declare(ptr %em61, !387, !DIExpression(), !439)
  %em63 = load i64, ptr %em61, align 8, !dbg !440, !tbaa !6
  %call64 = call i64 @brt_addr_error_msg(i64 %call55), !dbg !440
  %call65 = call i64 @brt_cat(i64 %em63, i64 %call64), !dbg !440
  store i64 %call65, ptr %em61, align 8, !dbg !440, !tbaa !6
  %em66 = load i64, ptr %em61, align 8, !dbg !441, !tbaa !6
  store i64 %em66, ptr %last_err, align 8, !dbg !441, !tbaa !6
  %health67 = load i64, ptr %health, align 8, !dbg !441, !tbaa !6
  %ref68 = load ptr, ptr %health, align 8, !dbg !441, !tbaa !423
  %call69 = call i64 @brt_addr_error_msg(i64 %call55), !dbg !441
  %call70 = call i64 @cluster_health_mark_down(ptr %ref68, i64 %call36, i64 %call69), !dbg !441
  %attempts71 = load i64, ptr %attempts, align 8, !dbg !442, !tbaa !6
  %add72 = add i64 %attempts71, 1, !dbg !442
  store i64 %add72, ptr %attempts, align 8, !dbg !442, !tbaa !6
  br label %while.cond27, !dbg !443

else59:                                           ; preds = %merge42
  br label %merge60, !dbg !443

merge60:                                          ; preds = %else59, %post.cont
  %ifval73 = phi i64 [ 0, %post.cont ], [ 0, %else59 ], !dbg !443
  %plan74 = load i64, ptr %plan, align 8, !dbg !444, !tbaa !6
  %i75 = load i64, ptr %i, align 8, !dbg !444, !tbaa !6
  %verbose76 = load i64, ptr %verbose, align 8, !dbg !444, !tbaa !6
  %call77 = call i64 @brt_dispatch_one(i64 %plan74, i64 %i75, i64 %call55, i64 %call54, i64 %verbose76), !dbg !444
  %outc = alloca i64, align 8, !dbg !444
  store i64 %call77, ptr %outc, align 8, !dbg !444
    #dbg_declare(ptr %outc, !388, !DIExpression(), !445)
  %call78 = call i64 @brt_unit_outcome_ok(i64 %call77), !dbg !444
  %cond79 = trunc i64 %call78 to i1, !dbg !444
  br i1 %cond79, label %then80, label %else81, !dbg !444

post.cont:                                        ; No predecessors!
  br label %merge60, !dbg !443

then80:                                           ; preds = %merge60
  store i64 1, ptr %unit_done, align 8, !dbg !446, !tbaa !6
  br label %while.end29, !dbg !447

else81:                                           ; preds = %merge60
  br label %merge82, !dbg !447

merge82:                                          ; preds = %else81, %post.break83
  %ifval84 = phi i64 [ 0, %post.break83 ], [ 0, %else81 ], !dbg !447
  %call85 = call i64 @brt_unit_outcome_error_msg(i64 %call77), !dbg !448
  %em86 = alloca i64, align 8, !dbg !448
  store i64 %call85, ptr %em86, align 8, !dbg !448
    #dbg_declare(ptr %em86, !389, !DIExpression(), !449)
  store i64 %call85, ptr %last_err, align 8, !dbg !450, !tbaa !6
  %call87 = call i64 @cluster_health_is_network_failure(i64 %call85), !dbg !450
  %cond88 = trunc i64 %call87 to i1, !dbg !450
  br i1 %cond88, label %then89, label %else90, !dbg !450

post.break83:                                     ; No predecessors!
  br label %merge82, !dbg !447

then89:                                           ; preds = %merge82
  %health92 = load i64, ptr %health, align 8, !dbg !450, !tbaa !6
  %ref93 = load ptr, ptr %health, align 8, !dbg !450, !tbaa !423
  %call94 = call i64 @cluster_health_mark_down(ptr %ref93, i64 %call36, i64 %call85), !dbg !450
  %verbose95 = load i64, ptr %verbose, align 8, !dbg !450, !tbaa !6
  %cond96 = trunc i64 %verbose95 to i1, !dbg !450
  br i1 %cond96, label %then97, label %else98, !dbg !450

else90:                                           ; preds = %merge82
  br label %merge91, !dbg !451

merge91:                                          ; preds = %else90, %post.cont106
  %ifval107 = phi i64 [ 0, %post.cont106 ], [ 0, %else90 ], !dbg !451
  br label %while.end29, !dbg !426

then97:                                           ; preds = %then89
  %call100 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %call85), !dbg !450
  %call101 = call i64 @brt_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %call54, i64 %call100), !dbg !450
  %call102 = call i64 @eprintln(i64 %call101), !dbg !450
  br label %merge99, !dbg !450

else98:                                           ; preds = %then89
  br label %merge99, !dbg !450

merge99:                                          ; preds = %else98, %then97
  %ifval103 = phi i64 [ %call102, %then97 ], [ 0, %else98 ], !dbg !450
  %attempts104 = load i64, ptr %attempts, align 8, !dbg !452, !tbaa !6
  %add105 = add i64 %attempts104, 1, !dbg !452
  store i64 %add105, ptr %attempts, align 8, !dbg !452, !tbaa !6
  br label %while.cond27, !dbg !451

post.cont106:                                     ; No predecessors!
  br label %merge91, !dbg !451

post.break108:                                    ; No predecessors!
  br label %while.cond27, !dbg !426

then113:                                          ; preds = %while.end29
  %r116 = load i64, ptr %r, align 8, !dbg !453, !tbaa !6
  %s.ptr117 = inttoptr i64 %r116 to ptr, !dbg !453
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 3, !dbg !453
  %units_failed = load i64, ptr %field118, align 8, !dbg !453
  %add119 = add i64 %units_failed, 1, !dbg !453
  %r120 = load i64, ptr %r, align 8, !dbg !453, !tbaa !6
  %s.ptr121 = inttoptr i64 %r120 to ptr, !dbg !453
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 3, !dbg !453
  store i64 %add119, ptr %field122, align 8, !dbg !453
  %em123 = alloca i64, align 8, !dbg !454
  %last_err124 = load i64, ptr %last_err, align 8, !dbg !454, !tbaa !6
  store i64 %last_err124, ptr %em123, align 8, !dbg !454, !tbaa !6
    #dbg_declare(ptr %em123, !390, !DIExpression(), !455)
  %em125 = load i64, ptr %em123, align 8, !dbg !454, !tbaa !6
  %call126 = call i64 @len(i64 %em125), !dbg !454
  %eq127 = icmp eq i64 %call126, 0, !dbg !454
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !454
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !454
  br i1 %cond129, label %then130, label %else131, !dbg !454

else114:                                          ; preds = %while.end29
  br label %merge115, !dbg !456

merge115:                                         ; preds = %else114, %post.break183
  %ifval184 = phi i64 [ 0, %post.break183 ], [ 0, %else114 ], !dbg !456
  %r185 = load i64, ptr %r, align 8, !dbg !457, !tbaa !6
  %s.ptr186 = inttoptr i64 %r185 to ptr, !dbg !457
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 2, !dbg !457
  %units_built = load i64, ptr %field187, align 8, !dbg !457
  %add188 = add i64 %units_built, 1, !dbg !457
  %r189 = load i64, ptr %r, align 8, !dbg !457, !tbaa !6
  %s.ptr190 = inttoptr i64 %r189 to ptr, !dbg !457
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 2, !dbg !457
  store i64 %add188, ptr %field191, align 8, !dbg !457
  %i192 = load i64, ptr %i, align 8, !dbg !411, !tbaa !6
  %add193 = add i64 %i192, 1, !dbg !411
  store i64 %add193, ptr %i, align 8, !dbg !411, !tbaa !6
  br label %merge22, !dbg !411

then130:                                          ; preds = %then113
  %call133 = call i64 @brt_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %call26), !dbg !458
  store i64 %call133, ptr %em123, align 8, !dbg !458, !tbaa !6
  br label %merge132, !dbg !458

else131:                                          ; preds = %then113
  br label %merge132, !dbg !458

merge132:                                         ; preds = %else131, %then130
  %ifval134 = phi i64 [ %call133, %then130 ], [ 0, %else131 ], !dbg !458
  %health135 = load i64, ptr %health, align 8, !dbg !458, !tbaa !6
  %ref136 = load ptr, ptr %health, align 8, !dbg !458, !tbaa !423
  %call137 = call i64 @cluster_health_down_count(ptr %ref136), !dbg !458
  %gt = icmp sgt i64 %call137, 0, !dbg !458
  %gt.i64 = zext i1 %gt to i64, !dbg !458
  %cond138 = trunc i64 %gt.i64 to i1, !dbg !458
  br i1 %cond138, label %then139, label %else140, !dbg !458

then139:                                          ; preds = %merge132
  %em142 = load i64, ptr %em123, align 8, !dbg !459, !tbaa !6
  %call143 = call i64 @brt_cat(i64 %em142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !459
  store i64 %call143, ptr %em123, align 8, !dbg !459, !tbaa !6
  %em144 = load i64, ptr %em123, align 8, !dbg !460, !tbaa !6
  %health145 = load i64, ptr %health, align 8, !dbg !460, !tbaa !6
  %ref146 = load ptr, ptr %health, align 8, !dbg !460, !tbaa !423
  %call147 = call i64 @cluster_health_format_summary(ptr %ref146), !dbg !460
  %call148 = call i64 @brt_cat(i64 %em144, i64 %call147), !dbg !460
  store i64 %call148, ptr %em123, align 8, !dbg !460, !tbaa !6
  br label %merge141, !dbg !460

else140:                                          ; preds = %merge132
  br label %merge141, !dbg !460

merge141:                                         ; preds = %else140, %then139
  %ifval149 = phi i64 [ %call148, %then139 ], [ 0, %else140 ], !dbg !460
  %plan150 = load i64, ptr %plan, align 8, !dbg !461, !tbaa !6
  %i151 = load i64, ptr %i, align 8, !dbg !461, !tbaa !6
  %add152 = add i64 %i151, 1, !dbg !461
  %call153 = call i64 @brt_count_remaining_dispatch_units(i64 %plan150, i64 %add152), !dbg !461
  %remaining = alloca i64, align 8, !dbg !461
  store i64 %call153, ptr %remaining, align 8, !dbg !461
    #dbg_declare(ptr %remaining, !391, !DIExpression(), !462)
  %gt154 = icmp sgt i64 %call153, 0, !dbg !461
  %gt.i64155 = zext i1 %gt154 to i64, !dbg !461
  %cond156 = trunc i64 %gt.i64155 to i1, !dbg !461
  br i1 %cond156, label %then157, label %else158, !dbg !461

then157:                                          ; preds = %merge141
  %em160 = load i64, ptr %em123, align 8, !dbg !463, !tbaa !6
  %call161 = call i64 @brt_cat(i64 %em160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !463
  store i64 %call161, ptr %em123, align 8, !dbg !463, !tbaa !6
  %em162 = load i64, ptr %em123, align 8, !dbg !464, !tbaa !6
  %call163 = call i64 @__vela_i64_to_string(i64 %call153), !dbg !464
  %call164 = call i64 @brt_cat(i64 %em162, i64 %call163), !dbg !464
  store i64 %call164, ptr %em123, align 8, !dbg !464, !tbaa !6
  %em165 = load i64, ptr %em123, align 8, !dbg !465, !tbaa !6
  %call166 = call i64 @brt_cat(i64 %em165, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !465
  store i64 %call166, ptr %em123, align 8, !dbg !465, !tbaa !6
  br label %merge159, !dbg !465

else158:                                          ; preds = %merge141
  br label %merge159, !dbg !465

merge159:                                         ; preds = %else158, %then157
  %ifval167 = phi i64 [ %call166, %then157 ], [ 0, %else158 ], !dbg !465
  %r168 = load i64, ptr %r, align 8, !dbg !466, !tbaa !6
  %s.ptr169 = inttoptr i64 %r168 to ptr, !dbg !466
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 0, !dbg !466
  store i64 0, ptr %field170, align 8, !dbg !466
  %em171 = load i64, ptr %em123, align 8, !dbg !467, !tbaa !6
  %r172 = load i64, ptr %r, align 8, !dbg !467, !tbaa !6
  %s.ptr173 = inttoptr i64 %r172 to ptr, !dbg !467
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 1, !dbg !467
  store i64 %em171, ptr %field174, align 8, !dbg !467
  %verbose175 = load i64, ptr %verbose, align 8, !dbg !467, !tbaa !6
  %cond176 = trunc i64 %verbose175 to i1, !dbg !467
  br i1 %cond176, label %then177, label %else178, !dbg !467

then177:                                          ; preds = %merge159
  %em180 = load i64, ptr %em123, align 8, !dbg !467, !tbaa !6
  %call181 = call i64 @eprintln(i64 %em180), !dbg !467
  br label %merge179, !dbg !467

else178:                                          ; preds = %merge159
  br label %merge179, !dbg !467

merge179:                                         ; preds = %else178, %then177
  %ifval182 = phi i64 [ %call181, %then177 ], [ 0, %else178 ], !dbg !467
  store i64 1, ptr %failed, align 8, !dbg !468, !tbaa !6
  br label %while.end, !dbg !456

post.break183:                                    ; No predecessors!
  br label %merge115, !dbg !456

then199:                                          ; preds = %while.end
  %r202 = load i64, ptr %r, align 8, !dbg !469, !tbaa !6
  %s.ptr203 = inttoptr i64 %r202 to ptr, !dbg !469
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr203, i32 0, i32 0, !dbg !469
  store i64 1, ptr %field204, align 8, !dbg !469
  %r205 = load i64, ptr %r, align 8, !dbg !470, !tbaa !6
  %s.ptr206 = inttoptr i64 %r205 to ptr, !dbg !470
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 1, !dbg !470
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %field207, align 8, !dbg !470
  br label %merge201, !dbg !470

else200:                                          ; preds = %while.end
  br label %merge201, !dbg !470

merge201:                                         ; preds = %else200, %then199
  %ifval208 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), %then199 ], [ 0, %else200 ], !dbg !470
  %r209 = load i64, ptr %r, align 8, !dbg !471, !tbaa !6
  ret i64 %r209, !dbg !471
}

declare i64 @cluster_health_new(i64)

declare i64 @cluster_health_first_healthy_from(i64, i64)

declare i64 @cluster_health_format_summary(i64)

declare i64 @cluster_health_mark_down(i64, i64, i64)

declare i64 @cluster_health_is_network_failure(i64)

declare i64 @cluster_health_down_count(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_remote_tcp.vl", directory: ".")
!2 = distinct !DISubprogram(name: "brt_cat", linkageName: "brt_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 48, column: 43, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "brt_cat3", linkageName: "brt_cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 50, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "brt_dispatch_ok", linkageName: "brt_dispatch_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 64, column: 54, scope: !12)
!14 = distinct !DISubprogram(name: "brt_dispatch_error_msg", linkageName: "brt_dispatch_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 65, column: 63, scope: !14)
!16 = distinct !DISubprogram(name: "brt_dispatch_units_built", linkageName: "brt_dispatch_units_built", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 66, column: 62, scope: !16)
!18 = distinct !DISubprogram(name: "brt_dispatch_units_failed", linkageName: "brt_dispatch_units_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 67, column: 63, scope: !18)
!20 = distinct !DISubprogram(name: "brt_starts_with_loopback", linkageName: "brt_starts_with_loopback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "prefix", scope: !20, file: !1, line: 74, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocation(line: 74, column: 5, scope: !20)
!25 = !DILocation(line: 74, scope: !20)
!26 = !DILocation(line: 75, column: 33, scope: !20)
!27 = !DILocation(line: 76, column: 5, scope: !20)
!28 = distinct !DISubprogram(name: "brt_count_colons", linkageName: "brt_count_colons", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31}
!30 = !DILocalVariable(name: "n", scope: !28, file: !1, line: 80, type: !23)
!31 = !DILocalVariable(name: "i", scope: !28, file: !1, line: 81, type: !23)
!32 = !DILocation(line: 80, column: 5, scope: !28)
!33 = !DILocation(line: 80, scope: !28)
!34 = !DILocation(line: 81, column: 5, scope: !28)
!35 = !DILocation(line: 81, scope: !28)
!36 = !DILocation(line: 82, column: 5, scope: !28)
!37 = !DILocation(line: 86, column: 5, scope: !28)
!38 = !DILocation(line: 83, column: 27, scope: !28)
!39 = !DILocation(line: 84, column: 11, scope: !28)
!40 = distinct !DISubprogram(name: "brt_last_index_of_colon", linkageName: "brt_last_index_of_colon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42}
!42 = !DILocalVariable(name: "i", scope: !40, file: !1, line: 90, type: !23)
!43 = !DILocation(line: 90, column: 5, scope: !40)
!44 = !DILocation(line: 90, scope: !40)
!45 = !DILocation(line: 91, column: 5, scope: !40)
!46 = !DILocation(line: 95, column: 5, scope: !40)
!47 = !DILocation(line: 92, column: 25, scope: !40)
!48 = !DILocation(line: 93, column: 11, scope: !40)
!49 = distinct !DISubprogram(name: "brt_all_digits", linkageName: "brt_all_digits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52}
!51 = !DILocalVariable(name: "i", scope: !49, file: !1, line: 100, type: !23)
!52 = !DILocalVariable(name: "c", scope: !49, file: !1, line: 102, type: !23)
!53 = !DILocation(line: 99, column: 23, scope: !49)
!54 = !DILocation(line: 100, column: 5, scope: !49)
!55 = !DILocation(line: 100, scope: !49)
!56 = !DILocation(line: 101, column: 5, scope: !49)
!57 = !DILocation(line: 102, column: 9, scope: !49)
!58 = !DILocation(line: 102, scope: !49)
!59 = !DILocation(line: 107, column: 5, scope: !49)
!60 = !DILocation(line: 103, column: 21, scope: !49)
!61 = !DILocation(line: 104, column: 21, scope: !49)
!62 = !DILocation(line: 105, column: 11, scope: !49)
!63 = distinct !DISubprogram(name: "brt_parse_digits", linkageName: "brt_parse_digits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66}
!65 = !DILocalVariable(name: "v", scope: !63, file: !1, line: 111, type: !23)
!66 = !DILocalVariable(name: "i", scope: !63, file: !1, line: 112, type: !23)
!67 = !DILocation(line: 111, column: 5, scope: !63)
!68 = !DILocation(line: 111, scope: !63)
!69 = !DILocation(line: 112, column: 5, scope: !63)
!70 = !DILocation(line: 112, scope: !63)
!71 = !DILocation(line: 113, column: 5, scope: !63)
!72 = !DILocation(line: 114, column: 11, scope: !63)
!73 = !DILocation(line: 115, column: 11, scope: !63)
!74 = !DILocation(line: 117, column: 5, scope: !63)
!75 = distinct !DISubprogram(name: "brt_all_workers_tcp", linkageName: "brt_all_workers_tcp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78, !79, !80, !81, !82}
!77 = !DILocalVariable(name: "n", scope: !75, file: !1, line: 121, type: !23)
!78 = !DILocalVariable(name: "i", scope: !75, file: !1, line: 123, type: !23)
!79 = !DILocalVariable(name: "addr", scope: !75, file: !1, line: 125, type: !23)
!80 = !DILocalVariable(name: "ci", scope: !75, file: !1, line: 128, type: !23)
!81 = !DILocalVariable(name: "port_s", scope: !75, file: !1, line: 130, type: !23)
!82 = !DILocalVariable(name: "port_v", scope: !75, file: !1, line: 132, type: !23)
!83 = !DILocation(line: 121, column: 5, scope: !75)
!84 = !DILocation(line: 121, scope: !75)
!85 = !DILocation(line: 122, column: 17, scope: !75)
!86 = !DILocation(line: 123, column: 5, scope: !75)
!87 = !DILocation(line: 123, scope: !75)
!88 = !DILocation(line: 124, column: 5, scope: !75)
!89 = !DILocation(line: 125, column: 9, scope: !75)
!90 = !DILocation(line: 125, scope: !75)
!91 = !DILocation(line: 136, column: 5, scope: !75)
!92 = !DILocation(line: 126, column: 45, scope: !75)
!93 = !DILocation(line: 127, column: 42, scope: !75)
!94 = !DILocation(line: 128, column: 9, scope: !75)
!95 = !DILocation(line: 128, scope: !75)
!96 = !DILocation(line: 129, column: 22, scope: !75)
!97 = !DILocation(line: 130, column: 9, scope: !75)
!98 = !DILocation(line: 130, scope: !75)
!99 = !DILocation(line: 131, column: 41, scope: !75)
!100 = !DILocation(line: 132, column: 9, scope: !75)
!101 = !DILocation(line: 132, scope: !75)
!102 = !DILocation(line: 133, column: 26, scope: !75)
!103 = !DILocation(line: 134, column: 11, scope: !75)
!104 = distinct !DISubprogram(name: "brt_addr_ok", linkageName: "brt_addr_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 150, column: 40, scope: !104)
!106 = distinct !DISubprogram(name: "brt_addr_error_msg", linkageName: "brt_addr_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 151, column: 49, scope: !106)
!108 = distinct !DISubprogram(name: "brt_addr_ip", linkageName: "brt_addr_ip", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 152, column: 39, scope: !108)
!110 = distinct !DISubprogram(name: "brt_addr_port", linkageName: "brt_addr_port", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 153, column: 41, scope: !110)
!112 = distinct !DISubprogram(name: "brt_make_addr", linkageName: "brt_make_addr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 160, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "brt_count_dots", linkageName: "brt_count_dots", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117}
!116 = !DILocalVariable(name: "n", scope: !114, file: !1, line: 164, type: !23)
!117 = !DILocalVariable(name: "i", scope: !114, file: !1, line: 165, type: !23)
!118 = !DILocation(line: 164, column: 5, scope: !114)
!119 = !DILocation(line: 164, scope: !114)
!120 = !DILocation(line: 165, column: 5, scope: !114)
!121 = !DILocation(line: 165, scope: !114)
!122 = !DILocation(line: 166, column: 5, scope: !114)
!123 = !DILocation(line: 170, column: 5, scope: !114)
!124 = !DILocation(line: 167, column: 27, scope: !114)
!125 = !DILocation(line: 168, column: 11, scope: !114)
!126 = distinct !DISubprogram(name: "brt_parse_dotted_ipv4", linkageName: "brt_parse_dotted_ipv4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135, !136}
!128 = !DILocalVariable(name: "parts", scope: !126, file: !1, line: 178, type: !23)
!129 = !DILocalVariable(name: "cur", scope: !126, file: !1, line: 179, type: !23)
!130 = !DILocalVariable(name: "have_digit", scope: !126, file: !1, line: 180, type: !23)
!131 = !DILocalVariable(name: "i", scope: !126, file: !1, line: 181, type: !23)
!132 = !DILocalVariable(name: "c", scope: !126, file: !1, line: 183, type: !23)
!133 = !DILocalVariable(name: "b0", scope: !126, file: !1, line: 201, type: !23)
!134 = !DILocalVariable(name: "b1", scope: !126, file: !1, line: 202, type: !23)
!135 = !DILocalVariable(name: "b2", scope: !126, file: !1, line: 203, type: !23)
!136 = !DILocalVariable(name: "b3", scope: !126, file: !1, line: 204, type: !23)
!137 = !DILocation(line: 177, column: 36, scope: !126)
!138 = !DILocation(line: 178, column: 5, scope: !126)
!139 = !DILocation(line: 178, scope: !126)
!140 = !DILocation(line: 179, column: 5, scope: !126)
!141 = !DILocation(line: 179, scope: !126)
!142 = !DILocation(line: 180, column: 5, scope: !126)
!143 = !DILocation(line: 180, scope: !126)
!144 = !DILocation(line: 181, column: 5, scope: !126)
!145 = !DILocation(line: 181, scope: !126)
!146 = !DILocation(line: 182, column: 5, scope: !126)
!147 = !DILocation(line: 183, column: 9, scope: !126)
!148 = !DILocation(line: 183, scope: !126)
!149 = !DILocation(line: 196, column: 11, scope: !126)
!150 = !DILocation(line: 188, column: 24, scope: !126)
!151 = !DILocation(line: 194, column: 24, scope: !126)
!152 = !DILocation(line: 185, column: 33, scope: !126)
!153 = !DILocation(line: 187, column: 17, scope: !126)
!154 = !DILocation(line: 190, column: 25, scope: !126)
!155 = !DILocation(line: 191, column: 25, scope: !126)
!156 = !DILocation(line: 192, column: 17, scope: !126)
!157 = !DILocation(line: 193, column: 28, scope: !126)
!158 = !DILocation(line: 198, column: 25, scope: !126)
!159 = !DILocation(line: 200, column: 27, scope: !126)
!160 = !DILocation(line: 201, column: 5, scope: !126)
!161 = !DILocation(line: 201, scope: !126)
!162 = !DILocation(line: 202, column: 5, scope: !126)
!163 = !DILocation(line: 202, scope: !126)
!164 = !DILocation(line: 203, column: 5, scope: !126)
!165 = !DILocation(line: 203, scope: !126)
!166 = !DILocation(line: 204, column: 5, scope: !126)
!167 = !DILocation(line: 204, scope: !126)
!168 = !DILocation(line: 205, column: 5, scope: !126)
!169 = distinct !DISubprogram(name: "brt_resolve_address", linkageName: "brt_resolve_address", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172, !173, !174, !175, !176, !177}
!171 = !DILocalVariable(name: "out", scope: !169, file: !1, line: 209, type: !23)
!172 = !DILocalVariable(name: "ci", scope: !169, file: !1, line: 214, type: !23)
!173 = !DILocalVariable(name: "host", scope: !169, file: !1, line: 215, type: !23)
!174 = !DILocalVariable(name: "port_s", scope: !169, file: !1, line: 216, type: !23)
!175 = !DILocalVariable(name: "port_v", scope: !169, file: !1, line: 225, type: !23)
!176 = !DILocalVariable(name: "ip_v", scope: !169, file: !1, line: 235, type: !23)
!177 = !DILocalVariable(name: "dotted", scope: !169, file: !1, line: 241, type: !23)
!178 = !DILocation(line: 209, column: 5, scope: !169)
!179 = !DILocation(line: 209, scope: !169)
!180 = !DILocation(line: 211, column: 23, scope: !169)
!181 = !DILocation(line: 212, column: 9, scope: !169)
!182 = !DILocation(line: 214, column: 5, scope: !169)
!183 = !DILocation(line: 214, scope: !169)
!184 = !DILocation(line: 215, column: 5, scope: !169)
!185 = !DILocation(line: 215, scope: !169)
!186 = !DILocation(line: 216, column: 5, scope: !169)
!187 = !DILocation(line: 216, scope: !169)
!188 = !DILocation(line: 218, column: 23, scope: !169)
!189 = !DILocation(line: 219, column: 9, scope: !169)
!190 = !DILocation(line: 222, column: 23, scope: !169)
!191 = !DILocation(line: 223, column: 9, scope: !169)
!192 = !DILocation(line: 225, column: 5, scope: !169)
!193 = !DILocation(line: 225, scope: !169)
!194 = !DILocation(line: 227, column: 23, scope: !169)
!195 = !DILocation(line: 228, column: 9, scope: !169)
!196 = !DILocation(line: 231, column: 23, scope: !169)
!197 = !DILocation(line: 232, column: 9, scope: !169)
!198 = !DILocation(line: 235, column: 5, scope: !169)
!199 = !DILocation(line: 235, scope: !169)
!200 = !DILocation(line: 237, column: 14, scope: !169)
!201 = !DILocation(line: 246, column: 14, scope: !169)
!202 = !DILocation(line: 249, column: 12, scope: !169)
!203 = !DILocation(line: 250, column: 12, scope: !169)
!204 = !DILocation(line: 251, column: 14, scope: !169)
!205 = !DILocation(line: 252, column: 5, scope: !169)
!206 = !DILocation(line: 239, column: 14, scope: !169)
!207 = !DILocation(line: 241, column: 9, scope: !169)
!208 = !DILocation(line: 241, scope: !169)
!209 = !DILocation(line: 243, column: 27, scope: !169)
!210 = !DILocation(line: 244, column: 13, scope: !169)
!211 = distinct !DISubprogram(name: "brt_count_remaining_dispatch_units", linkageName: "brt_count_remaining_dispatch_units", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !212)
!212 = !{!213, !214, !215}
!213 = !DILocalVariable(name: "n", scope: !211, file: !1, line: 260, type: !23)
!214 = !DILocalVariable(name: "remaining", scope: !211, file: !1, line: 261, type: !23)
!215 = !DILocalVariable(name: "i", scope: !211, file: !1, line: 262, type: !23)
!216 = !DILocation(line: 260, column: 5, scope: !211)
!217 = !DILocation(line: 260, scope: !211)
!218 = !DILocation(line: 261, column: 5, scope: !211)
!219 = !DILocation(line: 261, scope: !211)
!220 = !DILocation(line: 262, column: 5, scope: !211)
!221 = !DILocation(line: 262, scope: !211)
!222 = !DILocation(line: 263, column: 5, scope: !211)
!223 = !DILocation(line: 269, column: 5, scope: !211)
!224 = !DILocation(line: 265, column: 23, scope: !211)
!225 = !DILocation(line: 267, column: 11, scope: !211)
!226 = distinct !DISubprogram(name: "brt_basename", linkageName: "brt_basename", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228}
!228 = !DILocalVariable(name: "i", scope: !226, file: !1, line: 273, type: !23)
!229 = !DILocation(line: 273, column: 5, scope: !226)
!230 = !DILocation(line: 273, scope: !226)
!231 = !DILocation(line: 274, column: 5, scope: !226)
!232 = !DILocation(line: 278, column: 5, scope: !226)
!233 = !DILocation(line: 275, column: 28, scope: !226)
!234 = !DILocation(line: 276, column: 11, scope: !226)
!235 = distinct !DISubprogram(name: "brt_send_all", linkageName: "brt_send_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237, !238, !239, !240, !241}
!237 = !DILocalVariable(name: "sent", scope: !235, file: !1, line: 282, type: !23)
!238 = !DILocalVariable(name: "total", scope: !235, file: !1, line: 283, type: !23)
!239 = !DILocalVariable(name: "attempts", scope: !235, file: !1, line: 284, type: !23)
!240 = !DILocalVariable(name: "remaining", scope: !235, file: !1, line: 286, type: !23)
!241 = !DILocalVariable(name: "n", scope: !235, file: !1, line: 287, type: !23)
!242 = !DILocation(line: 282, column: 5, scope: !235)
!243 = !DILocation(line: 282, scope: !235)
!244 = !DILocation(line: 283, column: 5, scope: !235)
!245 = !DILocation(line: 283, scope: !235)
!246 = !DILocation(line: 284, column: 5, scope: !235)
!247 = !DILocation(line: 284, scope: !235)
!248 = !DILocation(line: 285, column: 5, scope: !235)
!249 = !DILocation(line: 286, column: 9, scope: !235)
!250 = !DILocation(line: 286, scope: !235)
!251 = !DILocation(line: 287, column: 9, scope: !235)
!252 = !DILocation(line: 287, scope: !235)
!253 = !DILocation(line: 293, column: 5, scope: !235)
!254 = !DILocation(line: 288, column: 21, scope: !235)
!255 = !DILocation(line: 289, column: 14, scope: !235)
!256 = !DILocation(line: 290, column: 18, scope: !235)
!257 = !DILocation(line: 291, column: 31, scope: !235)
!258 = distinct !DISubprogram(name: "brt_recv_response", linkageName: "brt_recv_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !259)
!259 = !{!260, !261, !262, !263, !264, !265, !266, !267, !268, !269}
!260 = !DILocalVariable(name: "buf", scope: !258, file: !1, line: 300, type: !23)
!261 = !DILocalVariable(name: "have_headers", scope: !258, file: !1, line: 301, type: !23)
!262 = !DILocalVariable(name: "declared_total", scope: !258, file: !1, line: 302, type: !23)
!263 = !DILocalVariable(name: "loops", scope: !258, file: !1, line: 303, type: !23)
!264 = !DILocalVariable(name: "chunk", scope: !258, file: !1, line: 310, type: !23)
!265 = !DILocalVariable(name: "probe", scope: !258, file: !1, line: 324, type: !23)
!266 = !DILocalVariable(name: "msg", scope: !258, file: !1, line: 328, type: !23)
!267 = !DILocalVariable(name: "r", scope: !258, file: !1, line: 330, type: !23)
!268 = !DILocalVariable(name: "declared_size", scope: !258, file: !1, line: 331, type: !23)
!269 = !DILocalVariable(name: "he", scope: !258, file: !1, line: 334, type: !23)
!270 = !DILocation(line: 300, column: 5, scope: !258)
!271 = !DILocation(line: 300, scope: !258)
!272 = !DILocation(line: 301, column: 5, scope: !258)
!273 = !DILocation(line: 301, scope: !258)
!274 = !DILocation(line: 302, column: 5, scope: !258)
!275 = !DILocation(line: 302, scope: !258)
!276 = !DILocation(line: 303, column: 5, scope: !258)
!277 = !DILocation(line: 303, scope: !258)
!278 = !DILocation(line: 304, column: 5, scope: !258)
!279 = !DILocation(line: 350, column: 5, scope: !258)
!280 = !DILocation(line: 307, column: 17, scope: !258)
!281 = !DILocation(line: 310, column: 9, scope: !258)
!282 = !DILocation(line: 310, scope: !258)
!283 = !DILocation(line: 320, column: 13, scope: !258)
!284 = !DILocation(line: 322, column: 13, scope: !258)
!285 = !DILocation(line: 313, column: 17, scope: !258)
!286 = !DILocation(line: 324, column: 13, scope: !258)
!287 = !DILocation(line: 324, scope: !258)
!288 = !DILocation(line: 345, column: 17, scope: !258)
!289 = !DILocation(line: 348, column: 15, scope: !258)
!290 = !DILocation(line: 326, column: 17, scope: !258)
!291 = !DILocation(line: 328, column: 13, scope: !258)
!292 = !DILocation(line: 328, scope: !258)
!293 = !DILocation(line: 330, column: 17, scope: !258)
!294 = !DILocation(line: 330, scope: !258)
!295 = !DILocation(line: 331, column: 17, scope: !258)
!296 = !DILocation(line: 331, scope: !258)
!297 = !DILocation(line: 334, column: 21, scope: !258)
!298 = !DILocation(line: 334, scope: !258)
!299 = !DILocation(line: 339, column: 29, scope: !258)
!300 = !DILocation(line: 336, column: 40, scope: !258)
!301 = !DILocation(line: 337, column: 38, scope: !258)
!302 = distinct !DISubprogram(name: "brt_unit_outcome_ok", linkageName: "brt_unit_outcome_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!303 = !DILocation(line: 366, column: 55, scope: !302)
!304 = distinct !DISubprogram(name: "brt_unit_outcome_error_msg", linkageName: "brt_unit_outcome_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!305 = !DILocation(line: 367, column: 64, scope: !304)
!306 = distinct !DISubprogram(name: "brt_dispatch_one", linkageName: "brt_dispatch_one", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !307)
!307 = !{!308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322}
!308 = !DILocalVariable(name: "out", scope: !306, file: !1, line: 379, type: !23)
!309 = !DILocalVariable(name: "unit_name", scope: !306, file: !1, line: 380, type: !23)
!310 = !DILocalVariable(name: "sc", scope: !306, file: !1, line: 381, type: !23)
!311 = !DILocalVariable(name: "s", scope: !306, file: !1, line: 382, type: !23)
!312 = !DILocalVariable(name: "src_path", scope: !306, file: !1, line: 384, type: !23)
!313 = !DILocalVariable(name: "out_ll_path", scope: !306, file: !1, line: 385, type: !23)
!314 = !DILocalVariable(name: "rd", scope: !306, file: !1, line: 386, type: !23)
!315 = !DILocalVariable(name: "src_body", scope: !306, file: !1, line: 391, type: !23)
!316 = !DILocalVariable(name: "src_basename", scope: !306, file: !1, line: 392, type: !23)
!317 = !DILocalVariable(name: "fd", scope: !306, file: !1, line: 394, type: !23)
!318 = !DILocalVariable(name: "req", scope: !306, file: !1, line: 400, type: !23)
!319 = !DILocalVariable(name: "wire_bytes", scope: !306, file: !1, line: 407, type: !23)
!320 = !DILocalVariable(name: "parsed", scope: !306, file: !1, line: 414, type: !23)
!321 = !DILocalVariable(name: "resp", scope: !306, file: !1, line: 420, type: !23)
!322 = !DILocalVariable(name: "wr", scope: !306, file: !1, line: 426, type: !23)
!323 = !DILocation(line: 379, column: 5, scope: !306)
!324 = !DILocation(line: 379, scope: !306)
!325 = !DILocation(line: 380, column: 5, scope: !306)
!326 = !DILocation(line: 380, scope: !306)
!327 = !DILocation(line: 381, column: 5, scope: !306)
!328 = !DILocation(line: 381, scope: !306)
!329 = !DILocation(line: 382, column: 5, scope: !306)
!330 = !DILocation(line: 382, scope: !306)
!331 = !DILocation(line: 383, column: 5, scope: !306)
!332 = !DILocation(line: 384, column: 9, scope: !306)
!333 = !DILocation(line: 384, scope: !306)
!334 = !DILocation(line: 385, column: 9, scope: !306)
!335 = !DILocation(line: 385, scope: !306)
!336 = !DILocation(line: 386, column: 9, scope: !306)
!337 = !DILocation(line: 386, scope: !306)
!338 = !DILocation(line: 433, column: 12, scope: !306)
!339 = !DILocation(line: 388, column: 27, scope: !306)
!340 = !DILocation(line: 389, column: 13, scope: !306)
!341 = !DILocation(line: 391, column: 9, scope: !306)
!342 = !DILocation(line: 391, scope: !306)
!343 = !DILocation(line: 392, column: 9, scope: !306)
!344 = !DILocation(line: 392, scope: !306)
!345 = !DILocation(line: 394, column: 9, scope: !306)
!346 = !DILocation(line: 394, scope: !306)
!347 = !DILocation(line: 396, column: 27, scope: !306)
!348 = !DILocation(line: 397, column: 13, scope: !306)
!349 = !DILocation(line: 400, column: 9, scope: !306)
!350 = !DILocation(line: 400, scope: !306)
!351 = !DILocation(line: 407, column: 9, scope: !306)
!352 = !DILocation(line: 407, scope: !306)
!353 = !DILocation(line: 410, column: 27, scope: !306)
!354 = !DILocation(line: 411, column: 13, scope: !306)
!355 = !DILocation(line: 414, column: 9, scope: !306)
!356 = !DILocation(line: 414, scope: !306)
!357 = !DILocation(line: 417, column: 27, scope: !306)
!358 = !DILocation(line: 418, column: 13, scope: !306)
!359 = !DILocation(line: 420, column: 9, scope: !306)
!360 = !DILocation(line: 420, scope: !306)
!361 = !DILocation(line: 422, column: 27, scope: !306)
!362 = !DILocation(line: 423, column: 13, scope: !306)
!363 = !DILocation(line: 426, column: 9, scope: !306)
!364 = !DILocation(line: 426, scope: !306)
!365 = !DILocation(line: 428, column: 27, scope: !306)
!366 = !DILocation(line: 429, column: 13, scope: !306)
!367 = !DILocation(line: 431, column: 11, scope: !306)
!368 = !DILocation(line: 437, column: 5, scope: !306)
!369 = distinct !DISubprogram(name: "brt_dispatch_tcp", linkageName: "brt_dispatch_tcp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !370)
!370 = !{!371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391}
!371 = !DILocalVariable(name: "r", scope: !369, file: !1, line: 451, type: !23)
!372 = !DILocalVariable(name: "wcount", scope: !369, file: !1, line: 458, type: !23)
!373 = !DILocalVariable(name: "health", scope: !369, file: !1, line: 464, type: !23)
!374 = !DILocalVariable(name: "n", scope: !369, file: !1, line: 465, type: !23)
!375 = !DILocalVariable(name: "i", scope: !369, file: !1, line: 466, type: !23)
!376 = !DILocalVariable(name: "rr_cursor", scope: !369, file: !1, line: 467, type: !23)
!377 = !DILocalVariable(name: "failed", scope: !369, file: !1, line: 468, type: !23)
!378 = !DILocalVariable(name: "action", scope: !369, file: !1, line: 470, type: !23)
!379 = !DILocalVariable(name: "unit_name", scope: !369, file: !1, line: 474, type: !23)
!380 = !DILocalVariable(name: "attempts", scope: !369, file: !1, line: 475, type: !23)
!381 = !DILocalVariable(name: "unit_done", scope: !369, file: !1, line: 476, type: !23)
!382 = !DILocalVariable(name: "last_err", scope: !369, file: !1, line: 477, type: !23)
!383 = !DILocalVariable(name: "w", scope: !369, file: !1, line: 479, type: !23)
!384 = !DILocalVariable(name: "em", scope: !369, file: !1, line: 481, type: !23)
!385 = !DILocalVariable(name: "addr_s", scope: !369, file: !1, line: 489, type: !23)
!386 = !DILocalVariable(name: "addr", scope: !369, file: !1, line: 490, type: !23)
!387 = !DILocalVariable(name: "em", scope: !369, file: !1, line: 494, type: !23)
!388 = !DILocalVariable(name: "outc", scope: !369, file: !1, line: 502, type: !23)
!389 = !DILocalVariable(name: "em", scope: !369, file: !1, line: 507, type: !23)
!390 = !DILocalVariable(name: "em", scope: !369, file: !1, line: 523, type: !23)
!391 = !DILocalVariable(name: "remaining", scope: !369, file: !1, line: 531, type: !23)
!392 = !DILocation(line: 451, column: 5, scope: !369)
!393 = !DILocation(line: 451, scope: !369)
!394 = !DILocation(line: 458, column: 5, scope: !369)
!395 = !DILocation(line: 458, scope: !369)
!396 = !DILocation(line: 460, column: 21, scope: !369)
!397 = !DILocation(line: 461, column: 9, scope: !369)
!398 = !DILocation(line: 464, column: 5, scope: !369)
!399 = !DILocation(line: 464, scope: !369)
!400 = !DILocation(line: 465, column: 5, scope: !369)
!401 = !DILocation(line: 465, scope: !369)
!402 = !DILocation(line: 466, column: 5, scope: !369)
!403 = !DILocation(line: 466, scope: !369)
!404 = !DILocation(line: 467, column: 5, scope: !369)
!405 = !DILocation(line: 467, scope: !369)
!406 = !DILocation(line: 468, column: 5, scope: !369)
!407 = !DILocation(line: 468, scope: !369)
!408 = !DILocation(line: 469, column: 5, scope: !369)
!409 = !DILocation(line: 470, column: 9, scope: !369)
!410 = !DILocation(line: 470, scope: !369)
!411 = !DILocation(line: 545, column: 15, scope: !369)
!412 = !DILocation(line: 472, column: 15, scope: !369)
!413 = !DILocation(line: 474, column: 13, scope: !369)
!414 = !DILocation(line: 474, scope: !369)
!415 = !DILocation(line: 475, column: 13, scope: !369)
!416 = !DILocation(line: 475, scope: !369)
!417 = !DILocation(line: 476, column: 13, scope: !369)
!418 = !DILocation(line: 476, scope: !369)
!419 = !DILocation(line: 477, column: 13, scope: !369)
!420 = !DILocation(line: 477, scope: !369)
!421 = !DILocation(line: 478, column: 13, scope: !369)
!422 = !DILocation(line: 479, column: 17, scope: !369)
!423 = !{!424, !424, i64 0}
!424 = !{!"vela_ptr", !8, i64 0}
!425 = !DILocation(line: 479, scope: !369)
!426 = !DILocation(line: 518, column: 17, scope: !369)
!427 = !DILocation(line: 481, column: 21, scope: !369)
!428 = !DILocation(line: 481, scope: !369)
!429 = !DILocation(line: 482, column: 24, scope: !369)
!430 = !DILocation(line: 483, column: 24, scope: !369)
!431 = !DILocation(line: 484, column: 30, scope: !369)
!432 = !DILocation(line: 485, column: 21, scope: !369)
!433 = !DILocation(line: 487, column: 27, scope: !369)
!434 = !DILocation(line: 489, column: 17, scope: !369)
!435 = !DILocation(line: 489, scope: !369)
!436 = !DILocation(line: 490, column: 17, scope: !369)
!437 = !DILocation(line: 490, scope: !369)
!438 = !DILocation(line: 494, column: 21, scope: !369)
!439 = !DILocation(line: 494, scope: !369)
!440 = !DILocation(line: 495, column: 24, scope: !369)
!441 = !DILocation(line: 496, column: 30, scope: !369)
!442 = !DILocation(line: 498, column: 30, scope: !369)
!443 = !DILocation(line: 499, column: 21, scope: !369)
!444 = !DILocation(line: 502, column: 17, scope: !369)
!445 = !DILocation(line: 502, scope: !369)
!446 = !DILocation(line: 504, column: 31, scope: !369)
!447 = !DILocation(line: 505, column: 21, scope: !369)
!448 = !DILocation(line: 507, column: 17, scope: !369)
!449 = !DILocation(line: 507, scope: !369)
!450 = !DILocation(line: 508, column: 26, scope: !369)
!451 = !DILocation(line: 515, column: 21, scope: !369)
!452 = !DILocation(line: 514, column: 30, scope: !369)
!453 = !DILocation(line: 522, column: 32, scope: !369)
!454 = !DILocation(line: 523, column: 17, scope: !369)
!455 = !DILocation(line: 523, scope: !369)
!456 = !DILocation(line: 541, column: 17, scope: !369)
!457 = !DILocation(line: 544, column: 27, scope: !369)
!458 = !DILocation(line: 525, column: 24, scope: !369)
!459 = !DILocation(line: 528, column: 24, scope: !369)
!460 = !DILocation(line: 529, column: 24, scope: !369)
!461 = !DILocation(line: 531, column: 17, scope: !369)
!462 = !DILocation(line: 531, scope: !369)
!463 = !DILocation(line: 533, column: 24, scope: !369)
!464 = !DILocation(line: 534, column: 24, scope: !369)
!465 = !DILocation(line: 535, column: 24, scope: !369)
!466 = !DILocation(line: 537, column: 22, scope: !369)
!467 = !DILocation(line: 538, column: 29, scope: !369)
!468 = !DILocation(line: 540, column: 24, scope: !369)
!469 = !DILocation(line: 550, column: 14, scope: !369)
!470 = !DILocation(line: 551, column: 21, scope: !369)
!471 = !DILocation(line: 553, column: 5, scope: !369)
