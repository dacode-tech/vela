; ModuleID = 'bootstrap/stage2/src/tools/mod/build_remote_parallel.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_remote_parallel.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"brp: no workers in cluster\00" }>
@.vstr.2 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"brp: worker \00" }>
@.vstr.3 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c" has invalid address: \00" }>
@.vstr.4 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"brp: fork unsupported mid-build (\00" }>
@.vstr.5 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c" units already built)\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".err\00" }>
@.vstr.7 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela mod build: RBE TCP-parallel dispatch \00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.9 = internal constant <{ i64, [80 x i8] }> <{ i64 79, [80 x i8] c"brp: fork/exec unsupported on this platform; recompile on Linux or use --jobs 1\00" }>
@.vstr.10 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"brp: waitpid failed for unit \00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".err\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"child exited \00" }>
@.vstr.14 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" (no .err)\00" }>
@.vstr.15 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"brp: marking \00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" down: \00" }>
@.vstr.17 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"brp: unit \00" }>
@.vstr.18 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"\0Abrp: \00" }>
@.vstr.20 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"brp: unit \00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.22 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"brp: all workers down with \00" }>
@.vstr.23 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c" unit(s) pending: \00" }>
@.vstr.24 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"brp: scheduler deadlock\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_proc_fork()

declare i64 @__vela_thread_sleep_ns(i64)

declare i64 @__libc_exit(i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_write_file(i64, i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

declare i64 @fs_write_ok(i64)

define internal i64 @brp_cat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @brp_cat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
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

define i64 @BrpDispatchResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %ok = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %ok, !dbg !11
}

define i64 @BrpDispatchResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @BrpDispatchResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %error_msg, !dbg !11
}

define i64 @BrpDispatchResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @BrpDispatchResult.__field_get_units_built(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  %units_built = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %units_built, !dbg !11
}

define i64 @BrpDispatchResult.__field_set_units_built(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @BrpDispatchResult.__field_get_units_failed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !11
  %units_failed = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %units_failed, !dbg !11
}

define i64 @BrpDispatchResult.__field_set_units_failed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @brp_dispatch_ok(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %r, align 8, !dbg !11
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %ok = load i64, ptr %field, align 8, !dbg !13
  ret i64 %ok, !dbg !13
}

define i64 @brp_dispatch_error_msg(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %error_msg = load i64, ptr %field, align 8, !dbg !15
  ret i64 %error_msg, !dbg !15
}

define i64 @brp_dispatch_units_built(i64 %0) !dbg !16 {
entry:
  %r = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %r, align 8, !dbg !15
  %r1 = load i64, ptr %r, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !17
  %units_built = load i64, ptr %field, align 8, !dbg !17
  ret i64 %units_built, !dbg !17
}

define i64 @brp_dispatch_units_failed(i64 %0) !dbg !18 {
entry:
  %r = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %r, align 8, !dbg !17
  %r1 = load i64, ptr %r, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  %units_failed = load i64, ptr %field, align 8, !dbg !19
  ret i64 %units_failed, !dbg !19
}

define internal i64 @brp_list_i64_set(i64 %0, i64 %1, i64 %2) !dbg !20 {
entry:
  %xs = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %xs, align 8, !dbg !19
  %i = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %i, align 8, !dbg !19
  %v = alloca i64, align 8, !dbg !19
  store i64 %2, ptr %v, align 8, !dbg !19
  %out = alloca i64, align 8, !dbg !26
  %call = call i64 @List.new(), !dbg !26
  store i64 %call, ptr %out, align 8, !dbg !26, !tbaa !6
    #dbg_declare(ptr %out, !22, !DIExpression(), !27)
  %k = alloca i64, align 8, !dbg !28
  store i64 0, ptr %k, align 8, !dbg !28, !tbaa !6
    #dbg_declare(ptr %k, !24, !DIExpression(), !29)
  %xs1 = load i64, ptr %xs, align 8, !dbg !30, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %xs1), !dbg !30
  %n = alloca i64, align 8, !dbg !30
  store i64 %tlen, ptr %n, align 8, !dbg !30
    #dbg_declare(ptr %n, !25, !DIExpression(), !31)
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %merge, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !32, !tbaa !6
  %lt = icmp slt i64 %k2, %tlen, !dbg !32
  %lt.i64 = zext i1 %lt to i64, !dbg !32
  %cond = trunc i64 %lt.i64 to i1, !dbg !32
  br i1 %cond, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %k3 = load i64, ptr %k, align 8, !dbg !32, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !32, !tbaa !6
  %eq = icmp eq i64 %k3, %i4, !dbg !32
  %eq.i64 = zext i1 %eq to i64, !dbg !32
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !32
  br i1 %cond5, label %then, label %else, !dbg !32

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !33, !tbaa !6
  ret i64 %out14, !dbg !33

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !32, !tbaa !6
  %v7 = load i64, ptr %v, align 8, !dbg !32, !tbaa !6
  %call8 = call i64 @List.push(i64 %out6, i64 %v7), !dbg !32
  br label %merge, !dbg !32

else:                                             ; preds = %while.body
  %out9 = load i64, ptr %out, align 8, !dbg !32, !tbaa !6
  %xs10 = load i64, ptr %xs, align 8, !dbg !32, !tbaa !6
  %k11 = load i64, ptr %k, align 8, !dbg !32, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %xs10, i64 %k11), !dbg !32
  %call12 = call i64 @List.push(i64 %out9, i64 %tget), !dbg !32
  br label %merge, !dbg !32

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call12, %else ], !dbg !32
  %k13 = load i64, ptr %k, align 8, !dbg !34, !tbaa !6
  %add = add i64 %k13, 1, !dbg !34
  store i64 %add, ptr %k, align 8, !dbg !34, !tbaa !6
  br label %while.cond, !dbg !34
}

declare i64 @List.new()

declare i64 @__typed_list_len(i64)

declare i64 @List.push(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @brp_pick_worker(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !35 {
entry:
  %start_w = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %start_w, align 8, !dbg !33
  %wcount = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %wcount, align 8, !dbg !33
  %inflight = alloca i64, align 8, !dbg !33
  store i64 %2, ptr %inflight, align 8, !dbg !33
  %capacity = alloca i64, align 8, !dbg !33
  store i64 %3, ptr %capacity, align 8, !dbg !33
  %health = alloca i64, align 8, !dbg !33
  store i64 %4, ptr %health, align 8, !dbg !33
  %k = alloca i64, align 8, !dbg !41
  store i64 0, ptr %k, align 8, !dbg !41, !tbaa !6
    #dbg_declare(ptr %k, !37, !DIExpression(), !42)
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %merge, %entry
  %k1 = load i64, ptr %k, align 8, !dbg !43, !tbaa !6
  %wcount2 = load i64, ptr %wcount, align 8, !dbg !43, !tbaa !6
  %lt = icmp slt i64 %k1, %wcount2, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %start_w3 = load i64, ptr %start_w, align 8, !dbg !44, !tbaa !6
  %k4 = load i64, ptr %k, align 8, !dbg !44, !tbaa !6
  %add = add i64 %start_w3, %k4, !dbg !44
  %wcount5 = load i64, ptr %wcount, align 8, !dbg !44, !tbaa !6
  %rem = srem i64 %add, %wcount5, !dbg !44
  %w = alloca i64, align 8, !dbg !44
  store i64 %rem, ptr %w, align 8, !dbg !44
    #dbg_declare(ptr %w, !38, !DIExpression(), !45)
  %health6 = load i64, ptr %health, align 8, !dbg !44, !tbaa !6
  %call = call i64 @cluster_health_is_down(i64 %health6, i64 %rem), !dbg !44
  %not.cmp = icmp eq i64 %call, 0, !dbg !44
  %not = zext i1 %not.cmp to i64, !dbg !44
  %cond7 = trunc i64 %not to i1, !dbg !44
  br i1 %cond7, label %then, label %else, !dbg !44

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !46

then:                                             ; preds = %while.body
  %inflight8 = load i64, ptr %inflight, align 8, !dbg !47, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %inflight8, i64 %rem), !dbg !47
  %inf = alloca i64, align 8, !dbg !47
  store i64 %tget, ptr %inf, align 8, !dbg !47
    #dbg_declare(ptr %inf, !39, !DIExpression(), !48)
  %capacity9 = load i64, ptr %capacity, align 8, !dbg !49, !tbaa !6
  %tget10 = call i64 @__typed_list_get_8(i64 %capacity9, i64 %rem), !dbg !49
  %cap = alloca i64, align 8, !dbg !49
  store i64 %tget10, ptr %cap, align 8, !dbg !49
    #dbg_declare(ptr %cap, !40, !DIExpression(), !50)
  %lt11 = icmp slt i64 %tget, %tget10, !dbg !49
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !49
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !49
  br i1 %cond13, label %then14, label %else15, !dbg !49

else:                                             ; preds = %while.body
  br label %merge, !dbg !51

merge:                                            ; preds = %else, %merge16
  %ifval = phi i64 [ 0, %merge16 ], [ 0, %else ], !dbg !51
  %k17 = load i64, ptr %k, align 8, !dbg !52, !tbaa !6
  %add18 = add i64 %k17, 1, !dbg !52
  store i64 %add18, ptr %k, align 8, !dbg !52, !tbaa !6
  br label %while.cond, !dbg !52

then14:                                           ; preds = %then
  ret i64 %rem, !dbg !51

else15:                                           ; preds = %then
  br label %merge16, !dbg !51

merge16:                                          ; preds = %else15
  br label %merge, !dbg !51
}

declare i64 @cluster_health_is_down(i64, i64)

define internal i64 @brp_drain_running(i64 %0, i64 %1) !dbg !53 {
entry:
  %state = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %state, align 8, !dbg !46
  %pid = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %pid, align 8, !dbg !46
  %new_state = alloca i64, align 8, !dbg !60
  %call = call i64 @List.new(), !dbg !60
  store i64 %call, ptr %new_state, align 8, !dbg !60, !tbaa !6
    #dbg_declare(ptr %new_state, !55, !DIExpression(), !61)
  %i = alloca i64, align 8, !dbg !62
  store i64 0, ptr %i, align 8, !dbg !62, !tbaa !6
    #dbg_declare(ptr %i, !56, !DIExpression(), !63)
  %state1 = load i64, ptr %state, align 8, !dbg !64, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %state1), !dbg !64
  %n = alloca i64, align 8, !dbg !64
  store i64 %tlen, ptr %n, align 8, !dbg !64
    #dbg_declare(ptr %n, !57, !DIExpression(), !65)
  br label %while.cond, !dbg !66

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !66, !tbaa !6
  %lt = icmp slt i64 %i2, %tlen, !dbg !66
  %lt.i64 = zext i1 %lt to i64, !dbg !66
  %cond = trunc i64 %lt.i64 to i1, !dbg !66
  br i1 %cond, label %while.body, label %while.end, !dbg !66

while.body:                                       ; preds = %while.cond
  %state3 = load i64, ptr %state, align 8, !dbg !67, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %state3, i64 %i4), !dbg !67
  %st = alloca i64, align 8, !dbg !67
  store i64 %tget, ptr %st, align 8, !dbg !67
    #dbg_declare(ptr %st, !58, !DIExpression(), !68)
  %eq = icmp eq i64 %tget, 1, !dbg !67
  %eq.i64 = zext i1 %eq to i64, !dbg !67
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !67
  br i1 %cond5, label %then, label %else, !dbg !67

while.end:                                        ; preds = %while.cond
  %new_state15 = load i64, ptr %new_state, align 8, !dbg !69, !tbaa !6
  ret i64 %new_state15, !dbg !69

then:                                             ; preds = %while.body
  %pid6 = load i64, ptr %pid, align 8, !dbg !70, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %tget8 = call i64 @__typed_list_get_8(i64 %pid6, i64 %i7), !dbg !70
  %p = alloca i64, align 8, !dbg !70
  store i64 %tget8, ptr %p, align 8, !dbg !70
    #dbg_declare(ptr %p, !59, !DIExpression(), !71)
  %call9 = call i64 @proc_wait_blocking(i64 %tget8), !dbg !70
  %new_state10 = load i64, ptr %new_state, align 8, !dbg !70, !tbaa !6
  %call11 = call i64 @List.push(i64 %new_state10, i64 3), !dbg !70
  br label %merge, !dbg !70

else:                                             ; preds = %while.body
  %new_state12 = load i64, ptr %new_state, align 8, !dbg !70, !tbaa !6
  %call13 = call i64 @List.push(i64 %new_state12, i64 %tget), !dbg !70
  br label %merge, !dbg !70

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call11, %then ], [ %call13, %else ], !dbg !70
  %i14 = load i64, ptr %i, align 8, !dbg !72, !tbaa !6
  %add = add i64 %i14, 1, !dbg !72
  store i64 %add, ptr %i, align 8, !dbg !72, !tbaa !6
  br label %while.cond, !dbg !72
}

declare i64 @proc_wait_blocking(i64)

define i64 @brp_dispatch_tcp_parallel(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !73 {
entry:
  %plan = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %plan, align 8, !dbg !69
  %velac_path = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %velac_path, align 8, !dbg !69
  %cache_dir = alloca i64, align 8, !dbg !69
  store i64 %2, ptr %cache_dir, align 8, !dbg !69
  %cluster = alloca i64, align 8, !dbg !69
  store i64 %3, ptr %cluster, align 8, !dbg !69
  %jobs = alloca i64, align 8, !dbg !69
  store i64 %4, ptr %jobs, align 8, !dbg !69
  %verbose = alloca i64, align 8, !dbg !69
  store i64 %5, ptr %verbose, align 8, !dbg !69
  %r = alloca i64, align 8, !dbg !130
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !130
  store i64 0, ptr %field, align 8, !dbg !130
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !130
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !130
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !130
  store i64 0, ptr %field2, align 8, !dbg !130
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !130
  store i64 0, ptr %field3, align 8, !dbg !130
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !130
  store i64 %struct.i64, ptr %r, align 8, !dbg !130, !tbaa !6
    #dbg_declare(ptr %r, !75, !DIExpression(), !131)
  %max_jobs = alloca i64, align 8, !dbg !132
  %jobs4 = load i64, ptr %jobs, align 8, !dbg !132, !tbaa !6
  store i64 %jobs4, ptr %max_jobs, align 8, !dbg !132, !tbaa !6
    #dbg_declare(ptr %max_jobs, !76, !DIExpression(), !133)
  %max_jobs5 = load i64, ptr %max_jobs, align 8, !dbg !132, !tbaa !6
  %lt = icmp slt i64 %max_jobs5, 1, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  store i64 1, ptr %max_jobs, align 8, !dbg !134, !tbaa !6
  br label %merge, !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !134

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !134
  %cluster6 = load i64, ptr %cluster, align 8, !dbg !135, !tbaa !6
  %call = call i64 @rbe_cluster_worker_count(i64 %cluster6), !dbg !135
  %wcount = alloca i64, align 8, !dbg !135
  store i64 %call, ptr %wcount, align 8, !dbg !135
    #dbg_declare(ptr %wcount, !77, !DIExpression(), !136)
  %eq = icmp eq i64 %call, 0, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %cond7, label %then8, label %else9, !dbg !135

then8:                                            ; preds = %merge
  %r11 = load i64, ptr %r, align 8, !dbg !137, !tbaa !6
  %s.ptr = inttoptr i64 %r11 to ptr, !dbg !137
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !137
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !137
  %r13 = load i64, ptr %r, align 8, !dbg !138, !tbaa !6
  ret i64 %r13, !dbg !138

else9:                                            ; preds = %merge
  br label %merge10, !dbg !138

merge10:                                          ; preds = %else9
  %worker_ip = alloca i64, align 8, !dbg !139
  %call14 = call i64 @List.new(), !dbg !139
  store i64 %call14, ptr %worker_ip, align 8, !dbg !139, !tbaa !6
    #dbg_declare(ptr %worker_ip, !78, !DIExpression(), !140)
  %worker_port = alloca i64, align 8, !dbg !141
  %call15 = call i64 @List.new(), !dbg !141
  store i64 %call15, ptr %worker_port, align 8, !dbg !141, !tbaa !6
    #dbg_declare(ptr %worker_port, !79, !DIExpression(), !142)
  %worker_addr_str = alloca i64, align 8, !dbg !143
  %call16 = call i64 @List.new(), !dbg !143
  store i64 %call16, ptr %worker_addr_str, align 8, !dbg !143, !tbaa !6
    #dbg_declare(ptr %worker_addr_str, !80, !DIExpression(), !144)
  %worker_capacity = alloca i64, align 8, !dbg !145
  %call17 = call i64 @List.new(), !dbg !145
  store i64 %call17, ptr %worker_capacity, align 8, !dbg !145, !tbaa !6
    #dbg_declare(ptr %worker_capacity, !81, !DIExpression(), !146)
  %worker_inflight = alloca i64, align 8, !dbg !147
  %call18 = call i64 @List.new(), !dbg !147
  store i64 %call18, ptr %worker_inflight, align 8, !dbg !147, !tbaa !6
    #dbg_declare(ptr %worker_inflight, !82, !DIExpression(), !148)
  %wi = alloca i64, align 8, !dbg !149
  store i64 0, ptr %wi, align 8, !dbg !149, !tbaa !6
    #dbg_declare(ptr %wi, !83, !DIExpression(), !150)
  br label %while.cond, !dbg !151

while.cond:                                       ; preds = %merge31, %merge10
  %wi19 = load i64, ptr %wi, align 8, !dbg !151, !tbaa !6
  %lt20 = icmp slt i64 %wi19, %call, !dbg !151
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !151
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !151
  br i1 %cond22, label %while.body, label %while.end, !dbg !151

while.body:                                       ; preds = %while.cond
  %cluster23 = load i64, ptr %cluster, align 8, !dbg !152, !tbaa !6
  %wi24 = load i64, ptr %wi, align 8, !dbg !152, !tbaa !6
  %call25 = call i64 @rbe_cluster_worker_address_at(i64 %cluster23, i64 %wi24), !dbg !152
  %addr_s = alloca i64, align 8, !dbg !152
  store i64 %call25, ptr %addr_s, align 8, !dbg !152
    #dbg_declare(ptr %addr_s, !84, !DIExpression(), !153)
  %call26 = call i64 @brt_resolve_address(i64 %call25), !dbg !154
  %addr = alloca i64, align 8, !dbg !154
  store i64 %call26, ptr %addr, align 8, !dbg !154
    #dbg_declare(ptr %addr, !85, !DIExpression(), !155)
  %call27 = call i64 @brt_addr_ok(i64 %call26), !dbg !154
  %not.cmp = icmp eq i64 %call27, 0, !dbg !154
  %not = zext i1 %not.cmp to i64, !dbg !154
  %cond28 = trunc i64 %not to i1, !dbg !154
  br i1 %cond28, label %then29, label %else30, !dbg !154

while.end:                                        ; preds = %while.cond
  %health = alloca i64, align 8, !dbg !156
  %call61 = call i64 @cluster_health_new(i64 %call), !dbg !156
  store i64 %call61, ptr %health, align 8, !dbg !156, !tbaa !6
    #dbg_declare(ptr %health, !87, !DIExpression(), !157)
  %plan62 = load i64, ptr %plan, align 8, !dbg !158, !tbaa !6
  %call63 = call i64 @build_plan_unit_count(i64 %plan62), !dbg !158
  %n = alloca i64, align 8, !dbg !158
  store i64 %call63, ptr %n, align 8, !dbg !158
    #dbg_declare(ptr %n, !88, !DIExpression(), !159)
  %state = alloca i64, align 8, !dbg !160
  %call64 = call i64 @List.new(), !dbg !160
  store i64 %call64, ptr %state, align 8, !dbg !160, !tbaa !6
    #dbg_declare(ptr %state, !89, !DIExpression(), !161)
  %pid = alloca i64, align 8, !dbg !162
  %call65 = call i64 @List.new(), !dbg !162
  store i64 %call65, ptr %pid, align 8, !dbg !162, !tbaa !6
    #dbg_declare(ptr %pid, !90, !DIExpression(), !163)
  %worker_idx = alloca i64, align 8, !dbg !164
  %call66 = call i64 @List.new(), !dbg !164
  store i64 %call66, ptr %worker_idx, align 8, !dbg !164, !tbaa !6
    #dbg_declare(ptr %worker_idx, !91, !DIExpression(), !165)
  %retry_count = alloca i64, align 8, !dbg !166
  %call67 = call i64 @List.new(), !dbg !166
  store i64 %call67, ptr %retry_count, align 8, !dbg !166, !tbaa !6
    #dbg_declare(ptr %retry_count, !92, !DIExpression(), !167)
  %pending_count = alloca i64, align 8, !dbg !168
  store i64 0, ptr %pending_count, align 8, !dbg !168, !tbaa !6
    #dbg_declare(ptr %pending_count, !93, !DIExpression(), !169)
  %i = alloca i64, align 8, !dbg !170
  store i64 0, ptr %i, align 8, !dbg !170, !tbaa !6
    #dbg_declare(ptr %i, !94, !DIExpression(), !171)
  br label %while.cond68, !dbg !172

then29:                                           ; preds = %while.body
  %em = alloca i64, align 8, !dbg !173
  %wi32 = load i64, ptr %wi, align 8, !dbg !173, !tbaa !6
  %call33 = call i64 @__vela_i64_to_string(i64 %wi32), !dbg !173
  %call34 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call33), !dbg !173
  store i64 %call34, ptr %em, align 8, !dbg !173, !tbaa !6
    #dbg_declare(ptr %em, !86, !DIExpression(), !174)
  %em35 = load i64, ptr %em, align 8, !dbg !175, !tbaa !6
  %call36 = call i64 @brp_cat(i64 %em35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !175
  store i64 %call36, ptr %em, align 8, !dbg !175, !tbaa !6
  %em37 = load i64, ptr %em, align 8, !dbg !176, !tbaa !6
  %call38 = call i64 @brt_addr_error_msg(i64 %call26), !dbg !176
  %call39 = call i64 @brp_cat(i64 %em37, i64 %call38), !dbg !176
  store i64 %call39, ptr %em, align 8, !dbg !176, !tbaa !6
  %em40 = load i64, ptr %em, align 8, !dbg !177, !tbaa !6
  %r41 = load i64, ptr %r, align 8, !dbg !177, !tbaa !6
  %s.ptr42 = inttoptr i64 %r41 to ptr, !dbg !177
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !177
  store i64 %em40, ptr %field43, align 8, !dbg !177
  %r44 = load i64, ptr %r, align 8, !dbg !178, !tbaa !6
  ret i64 %r44, !dbg !178

else30:                                           ; preds = %while.body
  br label %merge31, !dbg !178

merge31:                                          ; preds = %else30
  %worker_ip45 = load i64, ptr %worker_ip, align 8, !dbg !178, !tbaa !6
  %call46 = call i64 @brt_addr_ip(i64 %call26), !dbg !178
  %call47 = call i64 @List.push(i64 %worker_ip45, i64 %call46), !dbg !178
  %worker_port48 = load i64, ptr %worker_port, align 8, !dbg !178, !tbaa !6
  %call49 = call i64 @brt_addr_port(i64 %call26), !dbg !178
  %call50 = call i64 @List.push(i64 %worker_port48, i64 %call49), !dbg !178
  %worker_addr_str51 = load i64, ptr %worker_addr_str, align 8, !dbg !178, !tbaa !6
  %call52 = call i64 @List.push(i64 %worker_addr_str51, i64 %call25), !dbg !178
  %worker_capacity53 = load i64, ptr %worker_capacity, align 8, !dbg !178, !tbaa !6
  %cluster54 = load i64, ptr %cluster, align 8, !dbg !178, !tbaa !6
  %wi55 = load i64, ptr %wi, align 8, !dbg !178, !tbaa !6
  %call56 = call i64 @rbe_cluster_worker_capacity_at(i64 %cluster54, i64 %wi55), !dbg !178
  %call57 = call i64 @List.push(i64 %worker_capacity53, i64 %call56), !dbg !178
  %worker_inflight58 = load i64, ptr %worker_inflight, align 8, !dbg !178, !tbaa !6
  %call59 = call i64 @List.push(i64 %worker_inflight58, i64 0), !dbg !178
  %wi60 = load i64, ptr %wi, align 8, !dbg !179, !tbaa !6
  %add = add i64 %wi60, 1, !dbg !179
  store i64 %add, ptr %wi, align 8, !dbg !179, !tbaa !6
  br label %while.cond, !dbg !179

while.cond68:                                     ; preds = %merge84, %while.end
  %i71 = load i64, ptr %i, align 8, !dbg !172, !tbaa !6
  %lt72 = icmp slt i64 %i71, %call63, !dbg !172
  %lt.i6473 = zext i1 %lt72 to i64, !dbg !172
  %cond74 = trunc i64 %lt.i6473 to i1, !dbg !172
  br i1 %cond74, label %while.body69, label %while.end70, !dbg !172

while.body69:                                     ; preds = %while.cond68
  %plan75 = load i64, ptr %plan, align 8, !dbg !180, !tbaa !6
  %i76 = load i64, ptr %i, align 8, !dbg !180, !tbaa !6
  %call77 = call i64 @build_plan_unit_action(i64 %plan75, i64 %i76), !dbg !180
  %action = alloca i64, align 8, !dbg !180
  store i64 %call77, ptr %action, align 8, !dbg !180
    #dbg_declare(ptr %action, !95, !DIExpression(), !181)
  %call78 = call i64 @build_action_cache_hit(), !dbg !180
  %eq79 = icmp eq i64 %call77, %call78, !dbg !180
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !180
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !180
  br i1 %cond81, label %then82, label %else83, !dbg !180

while.end70:                                      ; preds = %while.cond68
  %running_count = alloca i64, align 8, !dbg !182
  store i64 0, ptr %running_count, align 8, !dbg !182, !tbaa !6
    #dbg_declare(ptr %running_count, !96, !DIExpression(), !183)
  %launched_count = alloca i64, align 8, !dbg !184
  store i64 0, ptr %launched_count, align 8, !dbg !184, !tbaa !6
    #dbg_declare(ptr %launched_count, !97, !DIExpression(), !185)
  %fork_unsupported = alloca i64, align 8, !dbg !186
  store i64 0, ptr %fork_unsupported, align 8, !dbg !186, !tbaa !6
    #dbg_declare(ptr %fork_unsupported, !98, !DIExpression(), !187)
  %failed_seen = alloca i64, align 8, !dbg !188
  store i64 0, ptr %failed_seen, align 8, !dbg !188, !tbaa !6
    #dbg_declare(ptr %failed_seen, !99, !DIExpression(), !189)
  %next_worker = alloca i64, align 8, !dbg !190
  store i64 0, ptr %next_worker, align 8, !dbg !190, !tbaa !6
    #dbg_declare(ptr %next_worker, !100, !DIExpression(), !191)
  br label %while.cond100, !dbg !192

then82:                                           ; preds = %while.body69
  %state85 = load i64, ptr %state, align 8, !dbg !180, !tbaa !6
  %call86 = call i64 @List.push(i64 %state85, i64 4), !dbg !180
  br label %merge84, !dbg !180

else83:                                           ; preds = %while.body69
  %state87 = load i64, ptr %state, align 8, !dbg !180, !tbaa !6
  %call88 = call i64 @List.push(i64 %state87, i64 0), !dbg !180
  %pending_count89 = load i64, ptr %pending_count, align 8, !dbg !193, !tbaa !6
  %add90 = add i64 %pending_count89, 1, !dbg !193
  store i64 %add90, ptr %pending_count, align 8, !dbg !193, !tbaa !6
  br label %merge84, !dbg !193

merge84:                                          ; preds = %else83, %then82
  %ifval91 = phi i64 [ %call86, %then82 ], [ %add90, %else83 ], !dbg !193
  %pid92 = load i64, ptr %pid, align 8, !dbg !193, !tbaa !6
  %call93 = call i64 @List.push(i64 %pid92, i64 0), !dbg !193
  %worker_idx94 = load i64, ptr %worker_idx, align 8, !dbg !193, !tbaa !6
  %call95 = call i64 @List.push(i64 %worker_idx94, i64 -1), !dbg !193
  %retry_count96 = load i64, ptr %retry_count, align 8, !dbg !193, !tbaa !6
  %call97 = call i64 @List.push(i64 %retry_count96, i64 0), !dbg !193
  %i98 = load i64, ptr %i, align 8, !dbg !194, !tbaa !6
  %add99 = add i64 %i98, 1, !dbg !194
  store i64 %add99, ptr %i, align 8, !dbg !194, !tbaa !6
  br label %while.cond68, !dbg !194

while.cond100:                                    ; preds = %merge524, %while.end70
  %pending_count103 = load i64, ptr %pending_count, align 8, !dbg !192, !tbaa !6
  %gt = icmp sgt i64 %pending_count103, 0, !dbg !192
  %gt.i64 = zext i1 %gt to i64, !dbg !192
  %or.l = trunc i64 %gt.i64 to i1, !dbg !192
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !192

while.body101:                                    ; preds = %or.merge
  %made_progress = alloca i64, align 8, !dbg !195
  store i64 0, ptr %made_progress, align 8, !dbg !195, !tbaa !6
    #dbg_declare(ptr %made_progress, !101, !DIExpression(), !196)
  %fork_unsupported108 = load i64, ptr %fork_unsupported, align 8, !dbg !195, !tbaa !6
  %not.cmp109 = icmp eq i64 %fork_unsupported108, 0, !dbg !195
  %not110 = zext i1 %not.cmp109 to i64, !dbg !195
  %and.l = trunc i64 %not110 to i1, !dbg !195
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !195

while.end102:                                     ; preds = %or.merge
  %r580 = load i64, ptr %r, align 8, !dbg !197, !tbaa !6
  %s.ptr581 = inttoptr i64 %r580 to ptr, !dbg !197
  %field582 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr581, i32 0, i32 3, !dbg !197
  %units_failed583 = load i64, ptr %field582, align 8, !dbg !197
  %eq584 = icmp eq i64 %units_failed583, 0, !dbg !197
  %eq.i64585 = zext i1 %eq584 to i64, !dbg !197
  %cond586 = trunc i64 %eq.i64585 to i1, !dbg !197
  br i1 %cond586, label %then587, label %else588, !dbg !197

or.rhs:                                           ; preds = %while.cond100
  %running_count104 = load i64, ptr %running_count, align 8, !dbg !192, !tbaa !6
  %gt105 = icmp sgt i64 %running_count104, 0, !dbg !192
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !192
  br label %or.merge, !dbg !192

or.merge:                                         ; preds = %or.rhs, %while.cond100
  %or = phi i64 [ 1, %while.cond100 ], [ %gt.i64106, %or.rhs ], !dbg !192
  %cond107 = trunc i64 %or to i1, !dbg !192
  br i1 %cond107, label %while.body101, label %while.end102, !dbg !192

and.rhs:                                          ; preds = %while.body101
  %failed_seen111 = load i64, ptr %failed_seen, align 8, !dbg !195, !tbaa !6
  %not.cmp112 = icmp eq i64 %failed_seen111, 0, !dbg !195
  %not113 = zext i1 %not.cmp112 to i64, !dbg !195
  %and.r = trunc i64 %not113 to i1, !dbg !195
  br label %and.merge, !dbg !195

and.merge:                                        ; preds = %and.rhs, %while.body101
  %and = phi i64 [ 0, %while.body101 ], [ %not113, %and.rhs ], !dbg !195
  %and.l114 = trunc i64 %and to i1, !dbg !195
  br i1 %and.l114, label %and.rhs115, label %and.merge116, !dbg !195

and.rhs115:                                       ; preds = %and.merge
  %pending_count117 = load i64, ptr %pending_count, align 8, !dbg !195, !tbaa !6
  %gt118 = icmp sgt i64 %pending_count117, 0, !dbg !195
  %gt.i64119 = zext i1 %gt118 to i64, !dbg !195
  %and.r120 = trunc i64 %gt.i64119 to i1, !dbg !195
  br label %and.merge116, !dbg !195

and.merge116:                                     ; preds = %and.rhs115, %and.merge
  %and121 = phi i64 [ 0, %and.merge ], [ %gt.i64119, %and.rhs115 ], !dbg !195
  %and.l122 = trunc i64 %and121 to i1, !dbg !195
  br i1 %and.l122, label %and.rhs123, label %and.merge124, !dbg !195

and.rhs123:                                       ; preds = %and.merge116
  %running_count125 = load i64, ptr %running_count, align 8, !dbg !195, !tbaa !6
  %max_jobs126 = load i64, ptr %max_jobs, align 8, !dbg !195, !tbaa !6
  %lt127 = icmp slt i64 %running_count125, %max_jobs126, !dbg !195
  %lt.i64128 = zext i1 %lt127 to i64, !dbg !195
  %and.r129 = trunc i64 %lt.i64128 to i1, !dbg !195
  br label %and.merge124, !dbg !195

and.merge124:                                     ; preds = %and.rhs123, %and.merge116
  %and130 = phi i64 [ 0, %and.merge116 ], [ %lt.i64128, %and.rhs123 ], !dbg !195
  %cond131 = trunc i64 %and130 to i1, !dbg !195
  br i1 %cond131, label %then132, label %else133, !dbg !195

then132:                                          ; preds = %and.merge124
  %li = alloca i64, align 8, !dbg !198
  store i64 0, ptr %li, align 8, !dbg !198, !tbaa !6
    #dbg_declare(ptr %li, !102, !DIExpression(), !199)
  br label %while.cond135, !dbg !200

else133:                                          ; preds = %and.merge124
  br label %merge134, !dbg !201

merge134:                                         ; preds = %else133, %merge276
  %ifval287 = phi i64 [ 0, %merge276 ], [ 0, %else133 ], !dbg !201
  %running_count288 = load i64, ptr %running_count, align 8, !dbg !201, !tbaa !6
  %gt289 = icmp sgt i64 %running_count288, 0, !dbg !201
  %gt.i64290 = zext i1 %gt289 to i64, !dbg !201
  %cond291 = trunc i64 %gt.i64290 to i1, !dbg !201
  br i1 %cond291, label %then292, label %else293, !dbg !201

while.cond135:                                    ; preds = %merge156, %then132
  %li138 = load i64, ptr %li, align 8, !dbg !200, !tbaa !6
  %lt139 = icmp slt i64 %li138, %call63, !dbg !200
  %lt.i64140 = zext i1 %lt139 to i64, !dbg !200
  %cond141 = trunc i64 %lt.i64140 to i1, !dbg !200
  br i1 %cond141, label %while.body136, label %while.end137, !dbg !200

while.body136:                                    ; preds = %while.cond135
  %running_count142 = load i64, ptr %running_count, align 8, !dbg !200, !tbaa !6
  %max_jobs143 = load i64, ptr %max_jobs, align 8, !dbg !200, !tbaa !6
  %ge = icmp sge i64 %running_count142, %max_jobs143, !dbg !200
  %ge.i64 = zext i1 %ge to i64, !dbg !200
  %cond144 = trunc i64 %ge.i64 to i1, !dbg !200
  br i1 %cond144, label %then145, label %else146, !dbg !200

while.end137:                                     ; preds = %merge195, %then167, %then145, %while.cond135
  %fork_unsupported272 = load i64, ptr %fork_unsupported, align 8, !dbg !202, !tbaa !6
  %cond273 = trunc i64 %fork_unsupported272 to i1, !dbg !202
  br i1 %cond273, label %then274, label %else275, !dbg !202

then145:                                          ; preds = %while.body136
  br label %while.end137, !dbg !203

else146:                                          ; preds = %while.body136
  br label %merge147, !dbg !203

merge147:                                         ; preds = %else146, %post.break
  %ifval148 = phi i64 [ 0, %post.break ], [ 0, %else146 ], !dbg !203
  %state149 = load i64, ptr %state, align 8, !dbg !203, !tbaa !6
  %li150 = load i64, ptr %li, align 8, !dbg !203, !tbaa !6
  %idx = call i64 @List.__index(i64 %state149, i64 %li150), !dbg !203
  %eq151 = icmp eq i64 %idx, 0, !dbg !203
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !203
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !203
  br i1 %cond153, label %then154, label %else155, !dbg !203

post.break:                                       ; No predecessors!
  br label %merge147, !dbg !203

then154:                                          ; preds = %merge147
  %next_worker157 = load i64, ptr %next_worker, align 8, !dbg !204, !tbaa !6
  %rem = srem i64 %next_worker157, %call, !dbg !204
  %worker_inflight158 = load i64, ptr %worker_inflight, align 8, !dbg !204, !tbaa !6
  %ref = load ptr, ptr %worker_inflight, align 8, !dbg !204, !tbaa !205
  %worker_capacity159 = load i64, ptr %worker_capacity, align 8, !dbg !204, !tbaa !6
  %ref160 = load ptr, ptr %worker_capacity, align 8, !dbg !204, !tbaa !205
  %health161 = load i64, ptr %health, align 8, !dbg !204, !tbaa !6
  %ref162 = load ptr, ptr %health, align 8, !dbg !204, !tbaa !205
  %call163 = call i64 @brp_pick_worker(i64 %rem, i64 %call, ptr %ref, ptr %ref160, ptr %ref162), !dbg !204
  %w = alloca i64, align 8, !dbg !204
  store i64 %call163, ptr %w, align 8, !dbg !204
    #dbg_declare(ptr %w, !103, !DIExpression(), !207)
  %lt164 = icmp slt i64 %call163, 0, !dbg !204
  %lt.i64165 = zext i1 %lt164 to i64, !dbg !204
  %cond166 = trunc i64 %lt.i64165 to i1, !dbg !204
  br i1 %cond166, label %then167, label %else168, !dbg !204

else155:                                          ; preds = %merge147
  br label %merge156, !dbg !208

merge156:                                         ; preds = %else155, %merge240
  %ifval269 = phi i64 [ 1, %merge240 ], [ 0, %else155 ], !dbg !208
  %li270 = load i64, ptr %li, align 8, !dbg !202, !tbaa !6
  %add271 = add i64 %li270, 1, !dbg !202
  store i64 %add271, ptr %li, align 8, !dbg !202, !tbaa !6
  br label %while.cond135, !dbg !202

then167:                                          ; preds = %then154
  br label %while.end137, !dbg !209

else168:                                          ; preds = %then154
  br label %merge169, !dbg !209

merge169:                                         ; preds = %else168, %post.break170
  %ifval171 = phi i64 [ 0, %post.break170 ], [ 0, %else168 ], !dbg !209
  %worker_ip172 = load i64, ptr %worker_ip, align 8, !dbg !210, !tbaa !6
  %idx173 = call i64 @List.__index(i64 %worker_ip172, i64 %call163), !dbg !210
  %ip = alloca i64, align 8, !dbg !210
  store i64 %idx173, ptr %ip, align 8, !dbg !210
    #dbg_declare(ptr %ip, !104, !DIExpression(), !211)
  %worker_port174 = load i64, ptr %worker_port, align 8, !dbg !212, !tbaa !6
  %idx175 = call i64 @List.__index(i64 %worker_port174, i64 %call163), !dbg !212
  %port = alloca i64, align 8, !dbg !212
  store i64 %idx175, ptr %port, align 8, !dbg !212
    #dbg_declare(ptr %port, !105, !DIExpression(), !213)
  %worker_addr_str176 = load i64, ptr %worker_addr_str, align 8, !dbg !214, !tbaa !6
  %idx177 = call i64 @List.__index(i64 %worker_addr_str176, i64 %call163), !dbg !214
  %addr_s178 = alloca i64, align 8, !dbg !214
  store i64 %idx177, ptr %addr_s178, align 8, !dbg !214
    #dbg_declare(ptr %addr_s178, !106, !DIExpression(), !215)
  %plan179 = load i64, ptr %plan, align 8, !dbg !216, !tbaa !6
  %li180 = load i64, ptr %li, align 8, !dbg !216, !tbaa !6
  %call181 = call i64 @build_plan_unit_name(i64 %plan179, i64 %li180), !dbg !216
  %unit_name = alloca i64, align 8, !dbg !216
  store i64 %call181, ptr %unit_name, align 8, !dbg !216
    #dbg_declare(ptr %unit_name, !107, !DIExpression(), !217)
  %call182 = call i64 @__vela_proc_fork(), !dbg !218
  %child = alloca i64, align 8, !dbg !218
  store i64 %call182, ptr %child, align 8, !dbg !218
    #dbg_declare(ptr %child, !108, !DIExpression(), !219)
  %lt183 = icmp slt i64 %call182, 0, !dbg !218
  %lt.i64184 = zext i1 %lt183 to i64, !dbg !218
  %cond185 = trunc i64 %lt.i64184 to i1, !dbg !218
  br i1 %cond185, label %then186, label %else187, !dbg !218

post.break170:                                    ; No predecessors!
  br label %merge169, !dbg !209

then186:                                          ; preds = %merge169
  %launched_count189 = load i64, ptr %launched_count, align 8, !dbg !218, !tbaa !6
  %eq190 = icmp eq i64 %launched_count189, 0, !dbg !218
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !218
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !218
  br i1 %cond192, label %then193, label %else194, !dbg !218

else187:                                          ; preds = %merge169
  br label %merge188, !dbg !220

merge188:                                         ; preds = %else187, %post.break209
  %ifval210 = phi i64 [ 0, %post.break209 ], [ 0, %else187 ], !dbg !220
  %eq211 = icmp eq i64 %call182, 0, !dbg !220
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !220
  %cond213 = trunc i64 %eq.i64212 to i1, !dbg !220
  br i1 %cond213, label %then214, label %else215, !dbg !220

then193:                                          ; preds = %then186
  store i64 1, ptr %fork_unsupported, align 8, !dbg !221, !tbaa !6
  br label %merge195, !dbg !221

else194:                                          ; preds = %then186
  %em196 = alloca i64, align 8, !dbg !222
  %r197 = load i64, ptr %r, align 8, !dbg !222, !tbaa !6
  %s.ptr198 = inttoptr i64 %r197 to ptr, !dbg !222
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 2, !dbg !222
  %units_built = load i64, ptr %field199, align 8, !dbg !222
  %call200 = call i64 @__vela_i64_to_string(i64 %units_built), !dbg !222
  %call201 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call200), !dbg !222
  store i64 %call201, ptr %em196, align 8, !dbg !222, !tbaa !6
    #dbg_declare(ptr %em196, !109, !DIExpression(), !223)
  %em202 = load i64, ptr %em196, align 8, !dbg !224, !tbaa !6
  %call203 = call i64 @brp_cat(i64 %em202, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !224
  store i64 %call203, ptr %em196, align 8, !dbg !224, !tbaa !6
  %em204 = load i64, ptr %em196, align 8, !dbg !225, !tbaa !6
  %r205 = load i64, ptr %r, align 8, !dbg !225, !tbaa !6
  %s.ptr206 = inttoptr i64 %r205 to ptr, !dbg !225
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 1, !dbg !225
  store i64 %em204, ptr %field207, align 8, !dbg !225
  store i64 1, ptr %failed_seen, align 8, !dbg !226, !tbaa !6
  br label %merge195, !dbg !226

merge195:                                         ; preds = %else194, %then193
  %ifval208 = phi i64 [ 1, %then193 ], [ 1, %else194 ], !dbg !226
  br label %while.end137, !dbg !220

post.break209:                                    ; No predecessors!
  br label %merge188, !dbg !220

then214:                                          ; preds = %merge188
  %call217 = call i64 @brt_make_addr(i64 %idx173, i64 %idx175), !dbg !227
  %addr_local = alloca i64, align 8, !dbg !227
  store i64 %call217, ptr %addr_local, align 8, !dbg !227
    #dbg_declare(ptr %addr_local, !110, !DIExpression(), !228)
  %plan218 = load i64, ptr %plan, align 8, !dbg !229, !tbaa !6
  %li219 = load i64, ptr %li, align 8, !dbg !229, !tbaa !6
  %call220 = call i64 @brt_dispatch_one(i64 %plan218, i64 %li219, i64 %call217, i64 %idx177, i64 0), !dbg !229
  %outc = alloca i64, align 8, !dbg !229
  store i64 %call220, ptr %outc, align 8, !dbg !229
    #dbg_declare(ptr %outc, !111, !DIExpression(), !230)
  %call221 = call i64 @brt_unit_outcome_ok(i64 %call220), !dbg !229
  %cond222 = trunc i64 %call221 to i1, !dbg !229
  br i1 %cond222, label %then223, label %else224, !dbg !229

else215:                                          ; preds = %merge188
  br label %merge216, !dbg !231

merge216:                                         ; preds = %else215, %merge225
  %ifval235 = phi i64 [ %call234, %merge225 ], [ 0, %else215 ], !dbg !231
  %verbose236 = load i64, ptr %verbose, align 8, !dbg !231, !tbaa !6
  %cond237 = trunc i64 %verbose236 to i1, !dbg !231
  br i1 %cond237, label %then238, label %else239, !dbg !231

then223:                                          ; preds = %then214
  %call226 = call i64 @__libc_exit(i64 0), !dbg !229
  br label %merge225, !dbg !229

else224:                                          ; preds = %then214
  br label %merge225, !dbg !229

merge225:                                         ; preds = %else224, %then223
  %ifval227 = phi i64 [ %call226, %then223 ], [ 0, %else224 ], !dbg !229
  %plan228 = load i64, ptr %plan, align 8, !dbg !232, !tbaa !6
  %li229 = load i64, ptr %li, align 8, !dbg !232, !tbaa !6
  %call230 = call i64 @build_plan_unit_out_ll_at(i64 %plan228, i64 %li229, i64 0), !dbg !232
  %out_ll0 = alloca i64, align 8, !dbg !232
  store i64 %call230, ptr %out_ll0, align 8, !dbg !232
    #dbg_declare(ptr %out_ll0, !112, !DIExpression(), !233)
  %call231 = call i64 @brp_cat(i64 %call230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !231
  %err_path = alloca i64, align 8, !dbg !231
  store i64 %call231, ptr %err_path, align 8, !dbg !231
    #dbg_declare(ptr %err_path, !113, !DIExpression(), !234)
  %call232 = call i64 @brt_unit_outcome_error_msg(i64 %call220), !dbg !231
  %call233 = call i64 @fs_write_file(i64 %call231, i64 %call232), !dbg !231
  %call234 = call i64 @__libc_exit(i64 1), !dbg !231
  br label %merge216, !dbg !231

then238:                                          ; preds = %merge216
  %call241 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %idx177), !dbg !231
  %call242 = call i64 @brp_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call181, i64 %call241), !dbg !231
  %call243 = call i64 @eprintln(i64 %call242), !dbg !231
  br label %merge240, !dbg !231

else239:                                          ; preds = %merge216
  br label %merge240, !dbg !231

merge240:                                         ; preds = %else239, %then238
  %ifval244 = phi i64 [ %call243, %then238 ], [ 0, %else239 ], !dbg !231
  %state245 = load i64, ptr %state, align 8, !dbg !235, !tbaa !6
  %ref246 = load ptr, ptr %state, align 8, !dbg !235, !tbaa !205
  %li247 = load i64, ptr %li, align 8, !dbg !235, !tbaa !6
  %call248 = call i64 @brp_list_i64_set(ptr %ref246, i64 %li247, i64 1), !dbg !235
  store i64 %call248, ptr %state, align 8, !dbg !235, !tbaa !6
  %pid249 = load i64, ptr %pid, align 8, !dbg !236, !tbaa !6
  %ref250 = load ptr, ptr %pid, align 8, !dbg !236, !tbaa !205
  %li251 = load i64, ptr %li, align 8, !dbg !236, !tbaa !6
  %call252 = call i64 @brp_list_i64_set(ptr %ref250, i64 %li251, i64 %call182), !dbg !236
  store i64 %call252, ptr %pid, align 8, !dbg !236, !tbaa !6
  %worker_idx253 = load i64, ptr %worker_idx, align 8, !dbg !237, !tbaa !6
  %ref254 = load ptr, ptr %worker_idx, align 8, !dbg !237, !tbaa !205
  %li255 = load i64, ptr %li, align 8, !dbg !237, !tbaa !6
  %call256 = call i64 @brp_list_i64_set(ptr %ref254, i64 %li255, i64 %call163), !dbg !237
  store i64 %call256, ptr %worker_idx, align 8, !dbg !237, !tbaa !6
  %worker_inflight257 = load i64, ptr %worker_inflight, align 8, !dbg !238, !tbaa !6
  %idx258 = call i64 @List.__index(i64 %worker_inflight257, i64 %call163), !dbg !238
  %add259 = add i64 %idx258, 1, !dbg !238
  %new_inf = alloca i64, align 8, !dbg !238
  store i64 %add259, ptr %new_inf, align 8, !dbg !238
    #dbg_declare(ptr %new_inf, !114, !DIExpression(), !239)
  %worker_inflight260 = load i64, ptr %worker_inflight, align 8, !dbg !240, !tbaa !6
  %ref261 = load ptr, ptr %worker_inflight, align 8, !dbg !240, !tbaa !205
  %call262 = call i64 @brp_list_i64_set(ptr %ref261, i64 %call163, i64 %add259), !dbg !240
  store i64 %call262, ptr %worker_inflight, align 8, !dbg !240, !tbaa !6
  %running_count263 = load i64, ptr %running_count, align 8, !dbg !241, !tbaa !6
  %add264 = add i64 %running_count263, 1, !dbg !241
  store i64 %add264, ptr %running_count, align 8, !dbg !241, !tbaa !6
  %pending_count265 = load i64, ptr %pending_count, align 8, !dbg !242, !tbaa !6
  %sub = sub i64 %pending_count265, 1, !dbg !242
  store i64 %sub, ptr %pending_count, align 8, !dbg !242, !tbaa !6
  %launched_count266 = load i64, ptr %launched_count, align 8, !dbg !243, !tbaa !6
  %add267 = add i64 %launched_count266, 1, !dbg !243
  store i64 %add267, ptr %launched_count, align 8, !dbg !243, !tbaa !6
  %add268 = add i64 %call163, 1, !dbg !244
  store i64 %add268, ptr %next_worker, align 8, !dbg !244, !tbaa !6
  store i64 1, ptr %made_progress, align 8, !dbg !208, !tbaa !6
  br label %merge156, !dbg !208

then274:                                          ; preds = %while.end137
  %r277 = load i64, ptr %r, align 8, !dbg !245, !tbaa !6
  %s.ptr278 = inttoptr i64 %r277 to ptr, !dbg !245
  %field279 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr278, i32 0, i32 0, !dbg !245
  store i64 0, ptr %field279, align 8, !dbg !245
  %r280 = load i64, ptr %r, align 8, !dbg !246, !tbaa !6
  %s.ptr281 = inttoptr i64 %r280 to ptr, !dbg !246
  %field282 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr281, i32 0, i32 3, !dbg !246
  store i64 0, ptr %field282, align 8, !dbg !246
  %r283 = load i64, ptr %r, align 8, !dbg !247, !tbaa !6
  %s.ptr284 = inttoptr i64 %r283 to ptr, !dbg !247
  %field285 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr284, i32 0, i32 1, !dbg !247
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field285, align 8, !dbg !247
  %r286 = load i64, ptr %r, align 8, !dbg !201, !tbaa !6
  ret i64 %r286, !dbg !201

else275:                                          ; preds = %while.end137
  br label %merge276, !dbg !201

merge276:                                         ; preds = %else275
  br label %merge134, !dbg !201

then292:                                          ; preds = %merge134
  %j = alloca i64, align 8, !dbg !248
  store i64 0, ptr %j, align 8, !dbg !248, !tbaa !6
    #dbg_declare(ptr %j, !115, !DIExpression(), !249)
  br label %while.cond295, !dbg !250

else293:                                          ; preds = %merge134
  br label %merge294, !dbg !251

merge294:                                         ; preds = %else293, %while.end297
  %ifval503 = phi i64 [ 0, %while.end297 ], [ 0, %else293 ], !dbg !251
  %failed_seen504 = load i64, ptr %failed_seen, align 8, !dbg !251, !tbaa !6
  %cond505 = trunc i64 %failed_seen504 to i1, !dbg !251
  br i1 %cond505, label %then506, label %else507, !dbg !251

while.cond295:                                    ; preds = %merge310, %then292
  %j298 = load i64, ptr %j, align 8, !dbg !250, !tbaa !6
  %lt299 = icmp slt i64 %j298, %call63, !dbg !250
  %lt.i64300 = zext i1 %lt299 to i64, !dbg !250
  %cond301 = trunc i64 %lt.i64300 to i1, !dbg !250
  br i1 %cond301, label %while.body296, label %while.end297, !dbg !250

while.body296:                                    ; preds = %while.cond295
  %state302 = load i64, ptr %state, align 8, !dbg !250, !tbaa !6
  %j303 = load i64, ptr %j, align 8, !dbg !250, !tbaa !6
  %idx304 = call i64 @List.__index(i64 %state302, i64 %j303), !dbg !250
  %eq305 = icmp eq i64 %idx304, 1, !dbg !250
  %eq.i64306 = zext i1 %eq305 to i64, !dbg !250
  %cond307 = trunc i64 %eq.i64306 to i1, !dbg !250
  br i1 %cond307, label %then308, label %else309, !dbg !250

while.end297:                                     ; preds = %while.cond295
  br label %merge294, !dbg !251

then308:                                          ; preds = %while.body296
  %pid311 = load i64, ptr %pid, align 8, !dbg !252, !tbaa !6
  %j312 = load i64, ptr %j, align 8, !dbg !252, !tbaa !6
  %idx313 = call i64 @List.__index(i64 %pid311, i64 %j312), !dbg !252
  %p_j = alloca i64, align 8, !dbg !252
  store i64 %idx313, ptr %p_j, align 8, !dbg !252
    #dbg_declare(ptr %p_j, !116, !DIExpression(), !253)
  %call314 = call i64 @proc_try_reap(i64 %idx313), !dbg !254
  %rc = alloca i64, align 8, !dbg !254
  store i64 %call314, ptr %rc, align 8, !dbg !254
    #dbg_declare(ptr %rc, !117, !DIExpression(), !255)
  %ne = icmp ne i64 %call314, -1, !dbg !254
  %ne.i64 = zext i1 %ne to i64, !dbg !254
  %cond315 = trunc i64 %ne.i64 to i1, !dbg !254
  br i1 %cond315, label %then316, label %else317, !dbg !254

else309:                                          ; preds = %while.body296
  br label %merge310, !dbg !256

merge310:                                         ; preds = %else309, %merge318
  %ifval500 = phi i64 [ %ifval499, %merge318 ], [ 0, %else309 ], !dbg !256
  %j501 = load i64, ptr %j, align 8, !dbg !251, !tbaa !6
  %add502 = add i64 %j501, 1, !dbg !251
  store i64 %add502, ptr %j, align 8, !dbg !251, !tbaa !6
  br label %while.cond295, !dbg !251

then316:                                          ; preds = %then308
  %worker_idx319 = load i64, ptr %worker_idx, align 8, !dbg !257, !tbaa !6
  %j320 = load i64, ptr %j, align 8, !dbg !257, !tbaa !6
  %idx321 = call i64 @List.__index(i64 %worker_idx319, i64 %j320), !dbg !257
  %w_j = alloca i64, align 8, !dbg !257
  store i64 %idx321, ptr %w_j, align 8, !dbg !257
    #dbg_declare(ptr %w_j, !118, !DIExpression(), !258)
  %plan322 = load i64, ptr %plan, align 8, !dbg !259, !tbaa !6
  %j323 = load i64, ptr %j, align 8, !dbg !259, !tbaa !6
  %call324 = call i64 @build_plan_unit_name(i64 %plan322, i64 %j323), !dbg !259
  %unit_name325 = alloca i64, align 8, !dbg !259
  store i64 %call324, ptr %unit_name325, align 8, !dbg !259
    #dbg_declare(ptr %unit_name325, !119, !DIExpression(), !260)
  %eq326 = icmp eq i64 %call314, -2, !dbg !259
  %eq.i64327 = zext i1 %eq326 to i64, !dbg !259
  %cond328 = trunc i64 %eq.i64327 to i1, !dbg !259
  br i1 %cond328, label %then329, label %else330, !dbg !259

else317:                                          ; preds = %then308
  br label %merge318, !dbg !256

merge318:                                         ; preds = %else317, %merge331
  %ifval499 = phi i64 [ 1, %merge331 ], [ 0, %else317 ], !dbg !256
  br label %merge310, !dbg !256

then329:                                          ; preds = %then316
  %state332 = load i64, ptr %state, align 8, !dbg !261, !tbaa !6
  %ref333 = load ptr, ptr %state, align 8, !dbg !261, !tbaa !205
  %j334 = load i64, ptr %j, align 8, !dbg !261, !tbaa !6
  %call335 = call i64 @brp_list_i64_set(ptr %ref333, i64 %j334, i64 3), !dbg !261
  store i64 %call335, ptr %state, align 8, !dbg !261, !tbaa !6
  %r336 = load i64, ptr %r, align 8, !dbg !262, !tbaa !6
  %s.ptr337 = inttoptr i64 %r336 to ptr, !dbg !262
  %field338 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr337, i32 0, i32 3, !dbg !262
  %units_failed = load i64, ptr %field338, align 8, !dbg !262
  %add339 = add i64 %units_failed, 1, !dbg !262
  %r340 = load i64, ptr %r, align 8, !dbg !262, !tbaa !6
  %s.ptr341 = inttoptr i64 %r340 to ptr, !dbg !262
  %field342 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr341, i32 0, i32 3, !dbg !262
  store i64 %add339, ptr %field342, align 8, !dbg !262
  %call343 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call324), !dbg !263
  %r344 = load i64, ptr %r, align 8, !dbg !263, !tbaa !6
  %s.ptr345 = inttoptr i64 %r344 to ptr, !dbg !263
  %field346 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr345, i32 0, i32 1, !dbg !263
  store i64 %call343, ptr %field346, align 8, !dbg !263
  store i64 1, ptr %failed_seen, align 8, !dbg !264, !tbaa !6
  br label %merge331, !dbg !264

else330:                                          ; preds = %then316
  %eq347 = icmp eq i64 %call314, 0, !dbg !264
  %eq.i64348 = zext i1 %eq347 to i64, !dbg !264
  %cond349 = trunc i64 %eq.i64348 to i1, !dbg !264
  br i1 %cond349, label %then350, label %else351, !dbg !264

merge331:                                         ; preds = %merge352, %then329
  %ifval485 = phi i64 [ 1, %then329 ], [ %ifval484, %merge352 ], !dbg !265
  %worker_inflight486 = load i64, ptr %worker_inflight, align 8, !dbg !266, !tbaa !6
  %idx487 = call i64 @List.__index(i64 %worker_inflight486, i64 %idx321), !dbg !266
  %sub488 = sub i64 %idx487, 1, !dbg !266
  %new_inf489 = alloca i64, align 8, !dbg !266
  store i64 %sub488, ptr %new_inf489, align 8, !dbg !266
    #dbg_declare(ptr %new_inf489, !128, !DIExpression(), !267)
  %worker_inflight490 = load i64, ptr %worker_inflight, align 8, !dbg !268, !tbaa !6
  %ref491 = load ptr, ptr %worker_inflight, align 8, !dbg !268, !tbaa !205
  %call492 = call i64 @brp_list_i64_set(ptr %ref491, i64 %idx321, i64 %sub488), !dbg !268
  store i64 %call492, ptr %worker_inflight, align 8, !dbg !268, !tbaa !6
  %pid493 = load i64, ptr %pid, align 8, !dbg !269, !tbaa !6
  %ref494 = load ptr, ptr %pid, align 8, !dbg !269, !tbaa !205
  %j495 = load i64, ptr %j, align 8, !dbg !269, !tbaa !6
  %call496 = call i64 @brp_list_i64_set(ptr %ref494, i64 %j495, i64 0), !dbg !269
  store i64 %call496, ptr %pid, align 8, !dbg !269, !tbaa !6
  %running_count497 = load i64, ptr %running_count, align 8, !dbg !270, !tbaa !6
  %sub498 = sub i64 %running_count497, 1, !dbg !270
  store i64 %sub498, ptr %running_count, align 8, !dbg !270, !tbaa !6
  store i64 1, ptr %made_progress, align 8, !dbg !256, !tbaa !6
  br label %merge318, !dbg !256

then350:                                          ; preds = %else330
  %state353 = load i64, ptr %state, align 8, !dbg !271, !tbaa !6
  %ref354 = load ptr, ptr %state, align 8, !dbg !271, !tbaa !205
  %j355 = load i64, ptr %j, align 8, !dbg !271, !tbaa !6
  %call356 = call i64 @brp_list_i64_set(ptr %ref354, i64 %j355, i64 2), !dbg !271
  store i64 %call356, ptr %state, align 8, !dbg !271, !tbaa !6
  %r357 = load i64, ptr %r, align 8, !dbg !272, !tbaa !6
  %s.ptr358 = inttoptr i64 %r357 to ptr, !dbg !272
  %field359 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr358, i32 0, i32 2, !dbg !272
  %units_built360 = load i64, ptr %field359, align 8, !dbg !272
  %add361 = add i64 %units_built360, 1, !dbg !272
  %r362 = load i64, ptr %r, align 8, !dbg !272, !tbaa !6
  %s.ptr363 = inttoptr i64 %r362 to ptr, !dbg !272
  %field364 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr363, i32 0, i32 2, !dbg !272
  store i64 %add361, ptr %field364, align 8, !dbg !272
  br label %merge352, !dbg !272

else351:                                          ; preds = %else330
  %plan365 = load i64, ptr %plan, align 8, !dbg !273, !tbaa !6
  %j366 = load i64, ptr %j, align 8, !dbg !273, !tbaa !6
  %call367 = call i64 @build_plan_unit_out_ll_at(i64 %plan365, i64 %j366, i64 0), !dbg !273
  %out_ll0368 = alloca i64, align 8, !dbg !273
  store i64 %call367, ptr %out_ll0368, align 8, !dbg !273
    #dbg_declare(ptr %out_ll0368, !120, !DIExpression(), !274)
  %call369 = call i64 @brp_cat(i64 %call367, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !275
  %err_path370 = alloca i64, align 8, !dbg !275
  store i64 %call369, ptr %err_path370, align 8, !dbg !275
    #dbg_declare(ptr %err_path370, !121, !DIExpression(), !276)
  %err_body = alloca i64, align 8, !dbg !277
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %err_body, align 8, !dbg !277, !tbaa !6
    #dbg_declare(ptr %err_body, !122, !DIExpression(), !278)
  %call371 = call i64 @fs_read_file(i64 %call369), !dbg !279
  %rd = alloca i64, align 8, !dbg !279
  store i64 %call371, ptr %rd, align 8, !dbg !279
    #dbg_declare(ptr %rd, !123, !DIExpression(), !280)
  %call372 = call i64 @fs_read_ok(i64 %call371), !dbg !279
  %cond373 = trunc i64 %call372 to i1, !dbg !279
  br i1 %cond373, label %then374, label %else375, !dbg !279

merge352:                                         ; preds = %merge391, %then350
  %ifval484 = phi i64 [ %add361, %then350 ], [ %ifval483, %merge391 ], !dbg !265
  br label %merge331, !dbg !265

then374:                                          ; preds = %else351
  %call377 = call i64 @fs_read_contents(i64 %call371), !dbg !281
  store i64 %call377, ptr %err_body, align 8, !dbg !281, !tbaa !6
  br label %merge376, !dbg !281

else375:                                          ; preds = %else351
  %call378 = call i64 @__vela_i64_to_string(i64 %call314), !dbg !282
  %call379 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call378), !dbg !282
  store i64 %call379, ptr %err_body, align 8, !dbg !282, !tbaa !6
  %err_body380 = load i64, ptr %err_body, align 8, !dbg !283, !tbaa !6
  %call381 = call i64 @brp_cat(i64 %err_body380, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !283
  store i64 %call381, ptr %err_body, align 8, !dbg !283, !tbaa !6
  br label %merge376, !dbg !283

merge376:                                         ; preds = %else375, %then374
  %ifval382 = phi i64 [ %call377, %then374 ], [ %call381, %else375 ], !dbg !283
  %retry_count383 = load i64, ptr %retry_count, align 8, !dbg !284, !tbaa !6
  %j384 = load i64, ptr %j, align 8, !dbg !284, !tbaa !6
  %idx385 = call i64 @List.__index(i64 %retry_count383, i64 %j384), !dbg !284
  %cur_retries = alloca i64, align 8, !dbg !284
  store i64 %idx385, ptr %cur_retries, align 8, !dbg !284
    #dbg_declare(ptr %cur_retries, !124, !DIExpression(), !285)
  %err_body386 = load i64, ptr %err_body, align 8, !dbg !286, !tbaa !6
  %call387 = call i64 @cluster_health_is_network_failure(i64 %err_body386), !dbg !286
  %is_net = alloca i64, align 8, !dbg !286
  store i64 %call387, ptr %is_net, align 8, !dbg !286
    #dbg_declare(ptr %is_net, !125, !DIExpression(), !287)
  %cond388 = trunc i64 %call387 to i1, !dbg !286
  br i1 %cond388, label %then389, label %else390, !dbg !286

then389:                                          ; preds = %merge376
  %health392 = load i64, ptr %health, align 8, !dbg !286, !tbaa !6
  %ref393 = load ptr, ptr %health, align 8, !dbg !286, !tbaa !205
  %err_body394 = load i64, ptr %err_body, align 8, !dbg !286, !tbaa !6
  %call395 = call i64 @cluster_health_mark_down(ptr %ref393, i64 %idx321, i64 %err_body394), !dbg !286
  %verbose396 = load i64, ptr %verbose, align 8, !dbg !286, !tbaa !6
  %cond397 = trunc i64 %verbose396 to i1, !dbg !286
  br i1 %cond397, label %then398, label %else399, !dbg !286

else390:                                          ; preds = %merge376
  %state465 = load i64, ptr %state, align 8, !dbg !288, !tbaa !6
  %ref466 = load ptr, ptr %state, align 8, !dbg !288, !tbaa !205
  %j467 = load i64, ptr %j, align 8, !dbg !288, !tbaa !6
  %call468 = call i64 @brp_list_i64_set(ptr %ref466, i64 %j467, i64 3), !dbg !288
  store i64 %call468, ptr %state, align 8, !dbg !288, !tbaa !6
  %r469 = load i64, ptr %r, align 8, !dbg !289, !tbaa !6
  %s.ptr470 = inttoptr i64 %r469 to ptr, !dbg !289
  %field471 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr470, i32 0, i32 3, !dbg !289
  %units_failed472 = load i64, ptr %field471, align 8, !dbg !289
  %add473 = add i64 %units_failed472, 1, !dbg !289
  %r474 = load i64, ptr %r, align 8, !dbg !289, !tbaa !6
  %s.ptr475 = inttoptr i64 %r474 to ptr, !dbg !289
  %field476 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr475, i32 0, i32 3, !dbg !289
  store i64 %add473, ptr %field476, align 8, !dbg !289
  %err_body477 = load i64, ptr %err_body, align 8, !dbg !290, !tbaa !6
  %call478 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %err_body477), !dbg !290
  %call479 = call i64 @brp_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %call324, i64 %call478), !dbg !290
  %r480 = load i64, ptr %r, align 8, !dbg !290, !tbaa !6
  %s.ptr481 = inttoptr i64 %r480 to ptr, !dbg !290
  %field482 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr481, i32 0, i32 1, !dbg !290
  store i64 %call479, ptr %field482, align 8, !dbg !290
  store i64 1, ptr %failed_seen, align 8, !dbg !265, !tbaa !6
  br label %merge391, !dbg !265

merge391:                                         ; preds = %else390, %merge425
  %ifval483 = phi i64 [ %ifval464, %merge425 ], [ 1, %else390 ], !dbg !265
  br label %merge352, !dbg !265

then398:                                          ; preds = %then389
  %worker_addr_str401 = load i64, ptr %worker_addr_str, align 8, !dbg !291, !tbaa !6
  %idx402 = call i64 @List.__index(i64 %worker_addr_str401, i64 %idx321), !dbg !291
  %addr_s403 = alloca i64, align 8, !dbg !291
  store i64 %idx402, ptr %addr_s403, align 8, !dbg !291
    #dbg_declare(ptr %addr_s403, !126, !DIExpression(), !292)
  %err_body404 = load i64, ptr %err_body, align 8, !dbg !291, !tbaa !6
  %call405 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %err_body404), !dbg !291
  %call406 = call i64 @brp_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %idx402, i64 %call405), !dbg !291
  %call407 = call i64 @eprintln(i64 %call406), !dbg !291
  br label %merge400, !dbg !291

else399:                                          ; preds = %then389
  br label %merge400, !dbg !291

merge400:                                         ; preds = %else399, %then398
  %ifval408 = phi i64 [ %call407, %then398 ], [ 0, %else399 ], !dbg !291
  %add409 = add i64 %idx385, 1, !dbg !291
  %lt410 = icmp slt i64 %add409, %call, !dbg !291
  %lt.i64411 = zext i1 %lt410 to i64, !dbg !291
  %and.l412 = trunc i64 %lt.i64411 to i1, !dbg !291
  br i1 %and.l412, label %and.rhs413, label %and.merge414, !dbg !291

and.rhs413:                                       ; preds = %merge400
  %health415 = load i64, ptr %health, align 8, !dbg !291, !tbaa !6
  %ref416 = load ptr, ptr %health, align 8, !dbg !291, !tbaa !205
  %call417 = call i64 @cluster_health_down_count(ptr %ref416), !dbg !291
  %lt418 = icmp slt i64 %call417, %call, !dbg !291
  %lt.i64419 = zext i1 %lt418 to i64, !dbg !291
  %and.r420 = trunc i64 %lt.i64419 to i1, !dbg !291
  br label %and.merge414, !dbg !291

and.merge414:                                     ; preds = %and.rhs413, %merge400
  %and421 = phi i64 [ 0, %merge400 ], [ %lt.i64419, %and.rhs413 ], !dbg !291
  %cond422 = trunc i64 %and421 to i1, !dbg !291
  br i1 %cond422, label %then423, label %else424, !dbg !291

then423:                                          ; preds = %and.merge414
  %retry_count426 = load i64, ptr %retry_count, align 8, !dbg !293, !tbaa !6
  %ref427 = load ptr, ptr %retry_count, align 8, !dbg !293, !tbaa !205
  %j428 = load i64, ptr %j, align 8, !dbg !293, !tbaa !6
  %add429 = add i64 %idx385, 1, !dbg !293
  %call430 = call i64 @brp_list_i64_set(ptr %ref427, i64 %j428, i64 %add429), !dbg !293
  store i64 %call430, ptr %retry_count, align 8, !dbg !293, !tbaa !6
  %state431 = load i64, ptr %state, align 8, !dbg !294, !tbaa !6
  %ref432 = load ptr, ptr %state, align 8, !dbg !294, !tbaa !205
  %j433 = load i64, ptr %j, align 8, !dbg !294, !tbaa !6
  %call434 = call i64 @brp_list_i64_set(ptr %ref432, i64 %j433, i64 0), !dbg !294
  store i64 %call434, ptr %state, align 8, !dbg !294, !tbaa !6
  %pending_count435 = load i64, ptr %pending_count, align 8, !dbg !295, !tbaa !6
  %add436 = add i64 %pending_count435, 1, !dbg !295
  store i64 %add436, ptr %pending_count, align 8, !dbg !295, !tbaa !6
  br label %merge425, !dbg !295

else424:                                          ; preds = %and.merge414
  %state437 = load i64, ptr %state, align 8, !dbg !296, !tbaa !6
  %ref438 = load ptr, ptr %state, align 8, !dbg !296, !tbaa !205
  %j439 = load i64, ptr %j, align 8, !dbg !296, !tbaa !6
  %call440 = call i64 @brp_list_i64_set(ptr %ref438, i64 %j439, i64 3), !dbg !296
  store i64 %call440, ptr %state, align 8, !dbg !296, !tbaa !6
  %r441 = load i64, ptr %r, align 8, !dbg !297, !tbaa !6
  %s.ptr442 = inttoptr i64 %r441 to ptr, !dbg !297
  %field443 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr442, i32 0, i32 3, !dbg !297
  %units_failed444 = load i64, ptr %field443, align 8, !dbg !297
  %add445 = add i64 %units_failed444, 1, !dbg !297
  %r446 = load i64, ptr %r, align 8, !dbg !297, !tbaa !6
  %s.ptr447 = inttoptr i64 %r446 to ptr, !dbg !297
  %field448 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr447, i32 0, i32 3, !dbg !297
  store i64 %add445, ptr %field448, align 8, !dbg !297
  %em449 = alloca i64, align 8, !dbg !298
  %err_body450 = load i64, ptr %err_body, align 8, !dbg !298, !tbaa !6
  %call451 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %err_body450), !dbg !298
  %call452 = call i64 @brp_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call324, i64 %call451), !dbg !298
  store i64 %call452, ptr %em449, align 8, !dbg !298, !tbaa !6
    #dbg_declare(ptr %em449, !127, !DIExpression(), !299)
  %em453 = load i64, ptr %em449, align 8, !dbg !300, !tbaa !6
  %call454 = call i64 @brp_cat(i64 %em453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !300
  store i64 %call454, ptr %em449, align 8, !dbg !300, !tbaa !6
  %em455 = load i64, ptr %em449, align 8, !dbg !301, !tbaa !6
  %health456 = load i64, ptr %health, align 8, !dbg !301, !tbaa !6
  %ref457 = load ptr, ptr %health, align 8, !dbg !301, !tbaa !205
  %call458 = call i64 @cluster_health_format_summary(ptr %ref457), !dbg !301
  %call459 = call i64 @brp_cat(i64 %em455, i64 %call458), !dbg !301
  store i64 %call459, ptr %em449, align 8, !dbg !301, !tbaa !6
  %em460 = load i64, ptr %em449, align 8, !dbg !302, !tbaa !6
  %r461 = load i64, ptr %r, align 8, !dbg !302, !tbaa !6
  %s.ptr462 = inttoptr i64 %r461 to ptr, !dbg !302
  %field463 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr462, i32 0, i32 1, !dbg !302
  store i64 %em460, ptr %field463, align 8, !dbg !302
  store i64 1, ptr %failed_seen, align 8, !dbg !303, !tbaa !6
  br label %merge425, !dbg !303

merge425:                                         ; preds = %else424, %then423
  %ifval464 = phi i64 [ %add436, %then423 ], [ 1, %else424 ], !dbg !303
  br label %merge391, !dbg !303

then506:                                          ; preds = %merge294
  %state509 = load i64, ptr %state, align 8, !dbg !304, !tbaa !6
  %ref510 = load ptr, ptr %state, align 8, !dbg !304, !tbaa !205
  %pid511 = load i64, ptr %pid, align 8, !dbg !304, !tbaa !6
  %ref512 = load ptr, ptr %pid, align 8, !dbg !304, !tbaa !205
  %call513 = call i64 @brp_drain_running(ptr %ref510, ptr %ref512), !dbg !304
  store i64 %call513, ptr %state, align 8, !dbg !304, !tbaa !6
  %r514 = load i64, ptr %r, align 8, !dbg !305, !tbaa !6
  %s.ptr515 = inttoptr i64 %r514 to ptr, !dbg !305
  %field516 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr515, i32 0, i32 0, !dbg !305
  store i64 0, ptr %field516, align 8, !dbg !305
  %r517 = load i64, ptr %r, align 8, !dbg !306, !tbaa !6
  ret i64 %r517, !dbg !306

else507:                                          ; preds = %merge294
  br label %merge508, !dbg !306

merge508:                                         ; preds = %else507
  %made_progress518 = load i64, ptr %made_progress, align 8, !dbg !306, !tbaa !6
  %not.cmp519 = icmp eq i64 %made_progress518, 0, !dbg !306
  %not520 = zext i1 %not.cmp519 to i64, !dbg !306
  %cond521 = trunc i64 %not520 to i1, !dbg !306
  br i1 %cond521, label %then522, label %else523, !dbg !306

then522:                                          ; preds = %merge508
  %running_count525 = load i64, ptr %running_count, align 8, !dbg !306, !tbaa !6
  %gt526 = icmp sgt i64 %running_count525, 0, !dbg !306
  %gt.i64527 = zext i1 %gt526 to i64, !dbg !306
  %cond528 = trunc i64 %gt.i64527 to i1, !dbg !306
  br i1 %cond528, label %then529, label %else530, !dbg !306

else523:                                          ; preds = %merge508
  br label %merge524, !dbg !197

merge524:                                         ; preds = %else523, %merge531
  %ifval579 = phi i64 [ %ifval578, %merge531 ], [ 0, %else523 ], !dbg !197
  br label %while.cond100, !dbg !197

then529:                                          ; preds = %then522
  %call532 = call i64 @__vela_thread_sleep_ns(i64 1000000), !dbg !306
  br label %merge531, !dbg !306

else530:                                          ; preds = %then522
  %pending_count533 = load i64, ptr %pending_count, align 8, !dbg !306, !tbaa !6
  %gt534 = icmp sgt i64 %pending_count533, 0, !dbg !306
  %gt.i64535 = zext i1 %gt534 to i64, !dbg !306
  %cond536 = trunc i64 %gt.i64535 to i1, !dbg !306
  br i1 %cond536, label %then537, label %else538, !dbg !306

merge531:                                         ; preds = %merge539, %then529
  %ifval578 = phi i64 [ %call532, %then529 ], [ 0, %merge539 ], !dbg !197
  br label %merge524, !dbg !197

then537:                                          ; preds = %else530
  %health540 = load i64, ptr %health, align 8, !dbg !306, !tbaa !6
  %ref541 = load ptr, ptr %health, align 8, !dbg !306, !tbaa !205
  %call542 = call i64 @cluster_health_down_count(ptr %ref541), !dbg !306
  %ge543 = icmp sge i64 %call542, %call, !dbg !306
  %ge.i64544 = zext i1 %ge543 to i64, !dbg !306
  %cond545 = trunc i64 %ge.i64544 to i1, !dbg !306
  br i1 %cond545, label %then546, label %else547, !dbg !306

else538:                                          ; preds = %else530
  br label %merge539, !dbg !197

merge539:                                         ; preds = %else538
  br label %merge531, !dbg !197

then546:                                          ; preds = %then537
  %em549 = alloca i64, align 8, !dbg !307
  %pending_count550 = load i64, ptr %pending_count, align 8, !dbg !307, !tbaa !6
  %call551 = call i64 @__vela_i64_to_string(i64 %pending_count550), !dbg !307
  %call552 = call i64 @brp_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call551), !dbg !307
  store i64 %call552, ptr %em549, align 8, !dbg !307, !tbaa !6
    #dbg_declare(ptr %em549, !129, !DIExpression(), !308)
  %em553 = load i64, ptr %em549, align 8, !dbg !309, !tbaa !6
  %call554 = call i64 @brp_cat(i64 %em553, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !309
  store i64 %call554, ptr %em549, align 8, !dbg !309, !tbaa !6
  %em555 = load i64, ptr %em549, align 8, !dbg !310, !tbaa !6
  %health556 = load i64, ptr %health, align 8, !dbg !310, !tbaa !6
  %ref557 = load ptr, ptr %health, align 8, !dbg !310, !tbaa !205
  %call558 = call i64 @cluster_health_format_summary(ptr %ref557), !dbg !310
  %call559 = call i64 @brp_cat(i64 %em555, i64 %call558), !dbg !310
  store i64 %call559, ptr %em549, align 8, !dbg !310, !tbaa !6
  %em560 = load i64, ptr %em549, align 8, !dbg !311, !tbaa !6
  %r561 = load i64, ptr %r, align 8, !dbg !311, !tbaa !6
  %s.ptr562 = inttoptr i64 %r561 to ptr, !dbg !311
  %field563 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr562, i32 0, i32 1, !dbg !311
  store i64 %em560, ptr %field563, align 8, !dbg !311
  %r564 = load i64, ptr %r, align 8, !dbg !312, !tbaa !6
  %s.ptr565 = inttoptr i64 %r564 to ptr, !dbg !312
  %field566 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr565, i32 0, i32 3, !dbg !312
  %units_failed567 = load i64, ptr %field566, align 8, !dbg !312
  %pending_count568 = load i64, ptr %pending_count, align 8, !dbg !312, !tbaa !6
  %add569 = add i64 %units_failed567, %pending_count568, !dbg !312
  %r570 = load i64, ptr %r, align 8, !dbg !312, !tbaa !6
  %s.ptr571 = inttoptr i64 %r570 to ptr, !dbg !312
  %field572 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr571, i32 0, i32 3, !dbg !312
  store i64 %add569, ptr %field572, align 8, !dbg !312
  %r573 = load i64, ptr %r, align 8, !dbg !313, !tbaa !6
  ret i64 %r573, !dbg !313

else547:                                          ; preds = %then537
  br label %merge548, !dbg !313

merge548:                                         ; preds = %else547
  %r574 = load i64, ptr %r, align 8, !dbg !314, !tbaa !6
  %s.ptr575 = inttoptr i64 %r574 to ptr, !dbg !314
  %field576 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr575, i32 0, i32 1, !dbg !314
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field576, align 8, !dbg !314
  %r577 = load i64, ptr %r, align 8, !dbg !197, !tbaa !6
  ret i64 %r577, !dbg !197

then587:                                          ; preds = %while.end102
  %r590 = load i64, ptr %r, align 8, !dbg !315, !tbaa !6
  %s.ptr591 = inttoptr i64 %r590 to ptr, !dbg !315
  %field592 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr591, i32 0, i32 0, !dbg !315
  store i64 1, ptr %field592, align 8, !dbg !315
  %r593 = load i64, ptr %r, align 8, !dbg !316, !tbaa !6
  %s.ptr594 = inttoptr i64 %r593 to ptr, !dbg !316
  %field595 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr594, i32 0, i32 1, !dbg !316
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field595, align 8, !dbg !316
  br label %merge589, !dbg !316

else588:                                          ; preds = %while.end102
  br label %merge589, !dbg !316

merge589:                                         ; preds = %else588, %then587
  %ifval596 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), %then587 ], [ 0, %else588 ], !dbg !316
  %r597 = load i64, ptr %r, align 8, !dbg !317, !tbaa !6
  ret i64 %r597, !dbg !317
}

declare noalias ptr @malloc(i32)

declare i64 @rbe_cluster_worker_count(i64)

declare i64 @rbe_cluster_worker_address_at(i64, i64)

declare i64 @brt_resolve_address(i64)

declare i64 @brt_addr_ok(i64)

declare i64 @brt_addr_error_msg(i64)

declare i64 @brt_addr_ip(i64)

declare i64 @brt_addr_port(i64)

declare i64 @rbe_cluster_worker_capacity_at(i64, i64)

declare i64 @cluster_health_new(i64)

declare i64 @build_plan_unit_count(i64)

declare i64 @build_plan_unit_action(i64, i64)

declare i64 @build_action_cache_hit()

declare i64 @List.__index(i64, i64)

declare i64 @build_plan_unit_name(i64, i64)

declare i64 @brt_make_addr(i64, i64)

declare i64 @brt_dispatch_one(i64, i64, i64, i64, i64)

declare i64 @brt_unit_outcome_ok(i64)

declare i64 @build_plan_unit_out_ll_at(i64, i64, i64)

declare i64 @brt_unit_outcome_error_msg(i64)

declare i64 @proc_try_reap(i64)

declare i64 @cluster_health_is_network_failure(i64)

declare i64 @cluster_health_mark_down(i64, i64, i64)

declare i64 @cluster_health_down_count(i64)

declare i64 @cluster_health_format_summary(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_remote_parallel.vl", directory: ".")
!2 = distinct !DISubprogram(name: "brp_cat", linkageName: "brp_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 51, column: 43, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "brp_cat3", linkageName: "brp_cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 53, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "brp_dispatch_ok", linkageName: "brp_dispatch_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 67, column: 54, scope: !12)
!14 = distinct !DISubprogram(name: "brp_dispatch_error_msg", linkageName: "brp_dispatch_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 68, column: 63, scope: !14)
!16 = distinct !DISubprogram(name: "brp_dispatch_units_built", linkageName: "brp_dispatch_units_built", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 69, column: 62, scope: !16)
!18 = distinct !DISubprogram(name: "brp_dispatch_units_failed", linkageName: "brp_dispatch_units_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 70, column: 63, scope: !18)
!20 = distinct !DISubprogram(name: "brp_list_i64_set", linkageName: "brp_list_i64_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !24, !25}
!22 = !DILocalVariable(name: "out", scope: !20, file: !1, line: 77, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocalVariable(name: "k", scope: !20, file: !1, line: 78, type: !23)
!25 = !DILocalVariable(name: "n", scope: !20, file: !1, line: 79, type: !23)
!26 = !DILocation(line: 77, column: 5, scope: !20)
!27 = !DILocation(line: 77, scope: !20)
!28 = !DILocation(line: 78, column: 5, scope: !20)
!29 = !DILocation(line: 78, scope: !20)
!30 = !DILocation(line: 79, column: 5, scope: !20)
!31 = !DILocation(line: 79, scope: !20)
!32 = !DILocation(line: 80, column: 5, scope: !20)
!33 = !DILocation(line: 84, column: 5, scope: !20)
!34 = !DILocation(line: 82, column: 11, scope: !20)
!35 = distinct !DISubprogram(name: "brp_pick_worker", linkageName: "brp_pick_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38, !39, !40}
!37 = !DILocalVariable(name: "k", scope: !35, file: !1, line: 97, type: !23)
!38 = !DILocalVariable(name: "w", scope: !35, file: !1, line: 99, type: !23)
!39 = !DILocalVariable(name: "inf", scope: !35, file: !1, line: 101, type: !23)
!40 = !DILocalVariable(name: "cap", scope: !35, file: !1, line: 102, type: !23)
!41 = !DILocation(line: 97, column: 5, scope: !35)
!42 = !DILocation(line: 97, scope: !35)
!43 = !DILocation(line: 98, column: 5, scope: !35)
!44 = !DILocation(line: 99, column: 9, scope: !35)
!45 = !DILocation(line: 99, scope: !35)
!46 = !DILocation(line: 107, column: 5, scope: !35)
!47 = !DILocation(line: 101, column: 13, scope: !35)
!48 = !DILocation(line: 101, scope: !35)
!49 = !DILocation(line: 102, column: 13, scope: !35)
!50 = !DILocation(line: 102, scope: !35)
!51 = !DILocation(line: 103, column: 28, scope: !35)
!52 = !DILocation(line: 105, column: 11, scope: !35)
!53 = distinct !DISubprogram(name: "brp_drain_running", linkageName: "brp_drain_running", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57, !58, !59}
!55 = !DILocalVariable(name: "new_state", scope: !53, file: !1, line: 113, type: !23)
!56 = !DILocalVariable(name: "i", scope: !53, file: !1, line: 114, type: !23)
!57 = !DILocalVariable(name: "n", scope: !53, file: !1, line: 115, type: !23)
!58 = !DILocalVariable(name: "st", scope: !53, file: !1, line: 117, type: !23)
!59 = !DILocalVariable(name: "p", scope: !53, file: !1, line: 119, type: !23)
!60 = !DILocation(line: 113, column: 5, scope: !53)
!61 = !DILocation(line: 113, scope: !53)
!62 = !DILocation(line: 114, column: 5, scope: !53)
!63 = !DILocation(line: 114, scope: !53)
!64 = !DILocation(line: 115, column: 5, scope: !53)
!65 = !DILocation(line: 115, scope: !53)
!66 = !DILocation(line: 116, column: 5, scope: !53)
!67 = !DILocation(line: 117, column: 9, scope: !53)
!68 = !DILocation(line: 117, scope: !53)
!69 = !DILocation(line: 127, column: 5, scope: !53)
!70 = !DILocation(line: 119, column: 13, scope: !53)
!71 = !DILocation(line: 119, scope: !53)
!72 = !DILocation(line: 125, column: 11, scope: !53)
!73 = distinct !DISubprogram(name: "brp_dispatch_tcp_parallel", linkageName: "brp_dispatch_tcp_parallel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129}
!75 = !DILocalVariable(name: "r", scope: !73, file: !1, line: 142, type: !23)
!76 = !DILocalVariable(name: "max_jobs", scope: !73, file: !1, line: 149, type: !23)
!77 = !DILocalVariable(name: "wcount", scope: !73, file: !1, line: 152, type: !23)
!78 = !DILocalVariable(name: "worker_ip", scope: !73, file: !1, line: 160, type: !23)
!79 = !DILocalVariable(name: "worker_port", scope: !73, file: !1, line: 161, type: !23)
!80 = !DILocalVariable(name: "worker_addr_str", scope: !73, file: !1, line: 162, type: !23)
!81 = !DILocalVariable(name: "worker_capacity", scope: !73, file: !1, line: 163, type: !23)
!82 = !DILocalVariable(name: "worker_inflight", scope: !73, file: !1, line: 164, type: !23)
!83 = !DILocalVariable(name: "wi", scope: !73, file: !1, line: 166, type: !23)
!84 = !DILocalVariable(name: "addr_s", scope: !73, file: !1, line: 168, type: !23)
!85 = !DILocalVariable(name: "addr", scope: !73, file: !1, line: 169, type: !23)
!86 = !DILocalVariable(name: "em", scope: !73, file: !1, line: 171, type: !23)
!87 = !DILocalVariable(name: "health", scope: !73, file: !1, line: 185, type: !23)
!88 = !DILocalVariable(name: "n", scope: !73, file: !1, line: 190, type: !23)
!89 = !DILocalVariable(name: "state", scope: !73, file: !1, line: 191, type: !23)
!90 = !DILocalVariable(name: "pid", scope: !73, file: !1, line: 192, type: !23)
!91 = !DILocalVariable(name: "worker_idx", scope: !73, file: !1, line: 193, type: !23)
!92 = !DILocalVariable(name: "retry_count", scope: !73, file: !1, line: 194, type: !23)
!93 = !DILocalVariable(name: "pending_count", scope: !73, file: !1, line: 195, type: !23)
!94 = !DILocalVariable(name: "i", scope: !73, file: !1, line: 196, type: !23)
!95 = !DILocalVariable(name: "action", scope: !73, file: !1, line: 198, type: !23)
!96 = !DILocalVariable(name: "running_count", scope: !73, file: !1, line: 211, type: !23)
!97 = !DILocalVariable(name: "launched_count", scope: !73, file: !1, line: 212, type: !23)
!98 = !DILocalVariable(name: "fork_unsupported", scope: !73, file: !1, line: 213, type: !23)
!99 = !DILocalVariable(name: "failed_seen", scope: !73, file: !1, line: 214, type: !23)
!100 = !DILocalVariable(name: "next_worker", scope: !73, file: !1, line: 215, type: !23)
!101 = !DILocalVariable(name: "made_progress", scope: !73, file: !1, line: 218, type: !23)
!102 = !DILocalVariable(name: "li", scope: !73, file: !1, line: 222, type: !23)
!103 = !DILocalVariable(name: "w", scope: !73, file: !1, line: 226, type: !23)
!104 = !DILocalVariable(name: "ip", scope: !73, file: !1, line: 229, type: !23)
!105 = !DILocalVariable(name: "port", scope: !73, file: !1, line: 230, type: !23)
!106 = !DILocalVariable(name: "addr_s", scope: !73, file: !1, line: 231, type: !23)
!107 = !DILocalVariable(name: "unit_name", scope: !73, file: !1, line: 232, type: !23)
!108 = !DILocalVariable(name: "child", scope: !73, file: !1, line: 234, type: !23)
!109 = !DILocalVariable(name: "em", scope: !73, file: !1, line: 239, type: !23)
!110 = !DILocalVariable(name: "addr_local", scope: !73, file: !1, line: 250, type: !23)
!111 = !DILocalVariable(name: "outc", scope: !73, file: !1, line: 251, type: !23)
!112 = !DILocalVariable(name: "out_ll0", scope: !73, file: !1, line: 255, type: !23)
!113 = !DILocalVariable(name: "err_path", scope: !73, file: !1, line: 256, type: !23)
!114 = !DILocalVariable(name: "new_inf", scope: !73, file: !1, line: 268, type: !23)
!115 = !DILocalVariable(name: "j", scope: !73, file: !1, line: 289, type: !23)
!116 = !DILocalVariable(name: "p_j", scope: !73, file: !1, line: 292, type: !23)
!117 = !DILocalVariable(name: "rc", scope: !73, file: !1, line: 293, type: !23)
!118 = !DILocalVariable(name: "w_j", scope: !73, file: !1, line: 295, type: !23)
!119 = !DILocalVariable(name: "unit_name", scope: !73, file: !1, line: 296, type: !23)
!120 = !DILocalVariable(name: "out_ll0", scope: !73, file: !1, line: 307, type: !23)
!121 = !DILocalVariable(name: "err_path", scope: !73, file: !1, line: 308, type: !23)
!122 = !DILocalVariable(name: "err_body", scope: !73, file: !1, line: 309, type: !23)
!123 = !DILocalVariable(name: "rd", scope: !73, file: !1, line: 310, type: !23)
!124 = !DILocalVariable(name: "cur_retries", scope: !73, file: !1, line: 317, type: !23)
!125 = !DILocalVariable(name: "is_net", scope: !73, file: !1, line: 318, type: !23)
!126 = !DILocalVariable(name: "addr_s", scope: !73, file: !1, line: 324, type: !23)
!127 = !DILocalVariable(name: "em", scope: !73, file: !1, line: 334, type: !23)
!128 = !DILocalVariable(name: "new_inf", scope: !73, file: !1, line: 348, type: !23)
!129 = !DILocalVariable(name: "em", scope: !73, file: !1, line: 371, type: !23)
!130 = !DILocation(line: 142, column: 5, scope: !73)
!131 = !DILocation(line: 142, scope: !73)
!132 = !DILocation(line: 149, column: 5, scope: !73)
!133 = !DILocation(line: 149, scope: !73)
!134 = !DILocation(line: 150, column: 32, scope: !73)
!135 = !DILocation(line: 152, column: 5, scope: !73)
!136 = !DILocation(line: 152, scope: !73)
!137 = !DILocation(line: 154, column: 21, scope: !73)
!138 = !DILocation(line: 155, column: 9, scope: !73)
!139 = !DILocation(line: 160, column: 5, scope: !73)
!140 = !DILocation(line: 160, scope: !73)
!141 = !DILocation(line: 161, column: 5, scope: !73)
!142 = !DILocation(line: 161, scope: !73)
!143 = !DILocation(line: 162, column: 5, scope: !73)
!144 = !DILocation(line: 162, scope: !73)
!145 = !DILocation(line: 163, column: 5, scope: !73)
!146 = !DILocation(line: 163, scope: !73)
!147 = !DILocation(line: 164, column: 5, scope: !73)
!148 = !DILocation(line: 164, scope: !73)
!149 = !DILocation(line: 166, column: 5, scope: !73)
!150 = !DILocation(line: 166, scope: !73)
!151 = !DILocation(line: 167, column: 5, scope: !73)
!152 = !DILocation(line: 168, column: 9, scope: !73)
!153 = !DILocation(line: 168, scope: !73)
!154 = !DILocation(line: 169, column: 9, scope: !73)
!155 = !DILocation(line: 169, scope: !73)
!156 = !DILocation(line: 185, column: 5, scope: !73)
!157 = !DILocation(line: 185, scope: !73)
!158 = !DILocation(line: 190, column: 5, scope: !73)
!159 = !DILocation(line: 190, scope: !73)
!160 = !DILocation(line: 191, column: 5, scope: !73)
!161 = !DILocation(line: 191, scope: !73)
!162 = !DILocation(line: 192, column: 5, scope: !73)
!163 = !DILocation(line: 192, scope: !73)
!164 = !DILocation(line: 193, column: 5, scope: !73)
!165 = !DILocation(line: 193, scope: !73)
!166 = !DILocation(line: 194, column: 5, scope: !73)
!167 = !DILocation(line: 194, scope: !73)
!168 = !DILocation(line: 195, column: 5, scope: !73)
!169 = !DILocation(line: 195, scope: !73)
!170 = !DILocation(line: 196, column: 5, scope: !73)
!171 = !DILocation(line: 196, scope: !73)
!172 = !DILocation(line: 197, column: 5, scope: !73)
!173 = !DILocation(line: 171, column: 13, scope: !73)
!174 = !DILocation(line: 171, scope: !73)
!175 = !DILocation(line: 172, column: 16, scope: !73)
!176 = !DILocation(line: 173, column: 16, scope: !73)
!177 = !DILocation(line: 174, column: 25, scope: !73)
!178 = !DILocation(line: 175, column: 13, scope: !73)
!179 = !DILocation(line: 182, column: 12, scope: !73)
!180 = !DILocation(line: 198, column: 9, scope: !73)
!181 = !DILocation(line: 198, scope: !73)
!182 = !DILocation(line: 211, column: 5, scope: !73)
!183 = !DILocation(line: 211, scope: !73)
!184 = !DILocation(line: 212, column: 5, scope: !73)
!185 = !DILocation(line: 212, scope: !73)
!186 = !DILocation(line: 213, column: 5, scope: !73)
!187 = !DILocation(line: 213, scope: !73)
!188 = !DILocation(line: 214, column: 5, scope: !73)
!189 = !DILocation(line: 214, scope: !73)
!190 = !DILocation(line: 215, column: 5, scope: !73)
!191 = !DILocation(line: 215, scope: !73)
!192 = !DILocation(line: 217, column: 5, scope: !73)
!193 = !DILocation(line: 203, column: 27, scope: !73)
!194 = !DILocation(line: 208, column: 11, scope: !73)
!195 = !DILocation(line: 218, column: 9, scope: !73)
!196 = !DILocation(line: 218, scope: !73)
!197 = !DILocation(line: 379, column: 21, scope: !73)
!198 = !DILocation(line: 222, column: 13, scope: !73)
!199 = !DILocation(line: 222, scope: !73)
!200 = !DILocation(line: 223, column: 13, scope: !73)
!201 = !DILocation(line: 283, column: 17, scope: !73)
!202 = !DILocation(line: 276, column: 20, scope: !73)
!203 = !DILocation(line: 224, column: 48, scope: !73)
!204 = !DILocation(line: 226, column: 21, scope: !73)
!205 = !{!206, !206, i64 0}
!206 = !{!"vela_ptr", !8, i64 0}
!207 = !DILocation(line: 226, scope: !73)
!208 = !DILocation(line: 274, column: 35, scope: !73)
!209 = !DILocation(line: 227, column: 32, scope: !73)
!210 = !DILocation(line: 229, column: 21, scope: !73)
!211 = !DILocation(line: 229, scope: !73)
!212 = !DILocation(line: 230, column: 21, scope: !73)
!213 = !DILocation(line: 230, scope: !73)
!214 = !DILocation(line: 231, column: 21, scope: !73)
!215 = !DILocation(line: 231, scope: !73)
!216 = !DILocation(line: 232, column: 21, scope: !73)
!217 = !DILocation(line: 232, scope: !73)
!218 = !DILocation(line: 234, column: 21, scope: !73)
!219 = !DILocation(line: 234, scope: !73)
!220 = !DILocation(line: 244, column: 25, scope: !73)
!221 = !DILocation(line: 237, column: 46, scope: !73)
!222 = !DILocation(line: 239, column: 29, scope: !73)
!223 = !DILocation(line: 239, scope: !73)
!224 = !DILocation(line: 240, column: 32, scope: !73)
!225 = !DILocation(line: 241, column: 41, scope: !73)
!226 = !DILocation(line: 242, column: 41, scope: !73)
!227 = !DILocation(line: 250, column: 25, scope: !73)
!228 = !DILocation(line: 250, scope: !73)
!229 = !DILocation(line: 251, column: 25, scope: !73)
!230 = !DILocation(line: 251, scope: !73)
!231 = !DILocation(line: 256, column: 25, scope: !73)
!232 = !DILocation(line: 255, column: 25, scope: !73)
!233 = !DILocation(line: 255, scope: !73)
!234 = !DILocation(line: 256, scope: !73)
!235 = !DILocation(line: 265, column: 27, scope: !73)
!236 = !DILocation(line: 266, column: 25, scope: !73)
!237 = !DILocation(line: 267, column: 32, scope: !73)
!238 = !DILocation(line: 268, column: 21, scope: !73)
!239 = !DILocation(line: 268, scope: !73)
!240 = !DILocation(line: 269, column: 37, scope: !73)
!241 = !DILocation(line: 270, column: 35, scope: !73)
!242 = !DILocation(line: 271, column: 35, scope: !73)
!243 = !DILocation(line: 272, column: 36, scope: !73)
!244 = !DILocation(line: 273, column: 33, scope: !73)
!245 = !DILocation(line: 280, column: 22, scope: !73)
!246 = !DILocation(line: 281, column: 32, scope: !73)
!247 = !DILocation(line: 282, column: 29, scope: !73)
!248 = !DILocation(line: 289, column: 13, scope: !73)
!249 = !DILocation(line: 289, scope: !73)
!250 = !DILocation(line: 290, column: 13, scope: !73)
!251 = !DILocation(line: 355, column: 19, scope: !73)
!252 = !DILocation(line: 292, column: 21, scope: !73)
!253 = !DILocation(line: 292, scope: !73)
!254 = !DILocation(line: 293, column: 21, scope: !73)
!255 = !DILocation(line: 293, scope: !73)
!256 = !DILocation(line: 352, column: 39, scope: !73)
!257 = !DILocation(line: 295, column: 25, scope: !73)
!258 = !DILocation(line: 295, scope: !73)
!259 = !DILocation(line: 296, column: 25, scope: !73)
!260 = !DILocation(line: 296, scope: !73)
!261 = !DILocation(line: 298, column: 35, scope: !73)
!262 = !DILocation(line: 299, column: 44, scope: !73)
!263 = !DILocation(line: 300, column: 41, scope: !73)
!264 = !DILocation(line: 301, column: 41, scope: !73)
!265 = !DILocation(line: 344, column: 49, scope: !73)
!266 = !DILocation(line: 348, column: 25, scope: !73)
!267 = !DILocation(line: 348, scope: !73)
!268 = !DILocation(line: 349, column: 41, scope: !73)
!269 = !DILocation(line: 350, column: 29, scope: !73)
!270 = !DILocation(line: 351, column: 39, scope: !73)
!271 = !DILocation(line: 304, column: 39, scope: !73)
!272 = !DILocation(line: 305, column: 47, scope: !73)
!273 = !DILocation(line: 307, column: 33, scope: !73)
!274 = !DILocation(line: 307, scope: !73)
!275 = !DILocation(line: 308, column: 33, scope: !73)
!276 = !DILocation(line: 308, scope: !73)
!277 = !DILocation(line: 309, column: 33, scope: !73)
!278 = !DILocation(line: 309, scope: !73)
!279 = !DILocation(line: 310, column: 33, scope: !73)
!280 = !DILocation(line: 310, scope: !73)
!281 = !DILocation(line: 312, column: 46, scope: !73)
!282 = !DILocation(line: 314, column: 46, scope: !73)
!283 = !DILocation(line: 315, column: 46, scope: !73)
!284 = !DILocation(line: 317, column: 33, scope: !73)
!285 = !DILocation(line: 317, scope: !73)
!286 = !DILocation(line: 318, column: 33, scope: !73)
!287 = !DILocation(line: 318, scope: !73)
!288 = !DILocation(line: 341, column: 43, scope: !73)
!289 = !DILocation(line: 342, column: 52, scope: !73)
!290 = !DILocation(line: 343, column: 49, scope: !73)
!291 = !DILocation(line: 324, column: 41, scope: !73)
!292 = !DILocation(line: 324, scope: !73)
!293 = !DILocation(line: 328, column: 53, scope: !73)
!294 = !DILocation(line: 329, column: 47, scope: !73)
!295 = !DILocation(line: 330, column: 55, scope: !73)
!296 = !DILocation(line: 332, column: 47, scope: !73)
!297 = !DILocation(line: 333, column: 56, scope: !73)
!298 = !DILocation(line: 334, column: 41, scope: !73)
!299 = !DILocation(line: 334, scope: !73)
!300 = !DILocation(line: 335, column: 44, scope: !73)
!301 = !DILocation(line: 336, column: 44, scope: !73)
!302 = !DILocation(line: 337, column: 53, scope: !73)
!303 = !DILocation(line: 338, column: 53, scope: !73)
!304 = !DILocation(line: 360, column: 19, scope: !73)
!305 = !DILocation(line: 361, column: 18, scope: !73)
!306 = !DILocation(line: 362, column: 13, scope: !73)
!307 = !DILocation(line: 371, column: 25, scope: !73)
!308 = !DILocation(line: 371, scope: !73)
!309 = !DILocation(line: 372, column: 28, scope: !73)
!310 = !DILocation(line: 373, column: 28, scope: !73)
!311 = !DILocation(line: 374, column: 37, scope: !73)
!312 = !DILocation(line: 375, column: 40, scope: !73)
!313 = !DILocation(line: 376, column: 25, scope: !73)
!314 = !DILocation(line: 378, column: 33, scope: !73)
!315 = !DILocation(line: 386, column: 14, scope: !73)
!316 = !DILocation(line: 387, column: 21, scope: !73)
!317 = !DILocation(line: 389, column: 5, scope: !73)
