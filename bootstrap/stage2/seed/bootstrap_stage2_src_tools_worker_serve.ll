; ModuleID = 'bootstrap/stage2/src/tools/worker/serve.vl'
source_filename = "bootstrap/stage2/src/tools/worker/serve.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"source too large\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"PING\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"PING\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.6 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"unsupported op: \00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"req-\00" }>
@.vstr.9 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"worker: failed to create request dir: \00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".ll\00" }>
@.vstr.12 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"worker: failed to write source: \00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.15 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"worker: failed to spawn velac (fork unsupported)\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.17 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"worker: failed to spawn velac: \00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.19 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"velac exited with status \00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.21 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"worker: failed to read output: \00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"incomplete request\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"worker: failed to create workdir: \00" }>
@.vstr.31 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"worker: failed to bind port \00" }>
@.vstr.32 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"worker: listening on port \00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"worker: too many consecutive accept failures\00" }>
@.vstr.35 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"COMPILE\00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"OK\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ERR\00" }>
@.vstr.38 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"worker: req#\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.41 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" bytes)\00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @fs_path_join(i64, i64)

declare i64 @fs_path_is_absolute(i64)

declare i64 @fs_path_dirname(i64)

declare i64 @fs_path_basename(i64)

declare i64 @fs_path_extension(i64)

declare i64 @fs_path_stem(i64)

declare i64 @fs_path_normalize(i64)

declare i64 @fs_is_hidden(i64)

declare i64 @fs_path_has_component(i64, i64)

declare i64 @fs_path_info(i64)

declare i64 @fs_permission_check(i64, i64)

declare i64 @fs_permission_string(i64)

declare i64 @fs_file_type_name(i64)

declare i64 @fs_size_format(i64)

declare i64 @fs_error_name(i64)

declare i64 @fs_file_info_describe(i64)

declare i64 @fs_mime_from_ext(i64)

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_thread_sleep_ns(i64)

declare i64 @tcp_listen_loopback(i64)

declare i64 @tcp_listen_any(i64)

declare i64 @tcp_accept(i64)

declare i64 @tcp_close(i64)

declare i64 @tcp_close_now(i64)

declare i64 @tcp_recv_str(i64, i64)

declare i64 @tcp_send_str(i64, i64)

declare i64 @proc_spawn_local(i64)

declare i64 @proc_wait_blocking(i64)

declare i64 @fs_make_dir_p(i64, i64)

declare i64 @fs_write_file(i64, i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_write_ok(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

define i64 @WorkerServeResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @WorkerServeResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerServeResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @WorkerServeResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerServeResult.__field_get_requests_handled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %requests_handled = load i64, ptr %f.ptr, align 8
  ret i64 %requests_handled
}

define i64 @WorkerServeResult.__field_set_requests_handled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerServeResult.__field_get_cache_hits(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %cache_hits = load i64, ptr %f.ptr, align 8
  ret i64 %cache_hits
}

define i64 @WorkerServeResult.__field_set_cache_hits(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerServeResult.__field_get_cache_misses(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %cache_misses = load i64, ptr %f.ptr, align 8
  ret i64 %cache_misses
}

define i64 @WorkerServeResult.__field_set_cache_misses(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @worker_serve_ok(i64 %0) !dbg !2 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %ok = load i64, ptr %field, align 8, !dbg !5
  ret i64 %ok, !dbg !5
}

define i64 @worker_serve_error_msg(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %error_msg = load i64, ptr %field, align 8, !dbg !11
  ret i64 %error_msg, !dbg !11
}

define i64 @worker_serve_requests_handled(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %r, align 8, !dbg !11
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  %requests_handled = load i64, ptr %field, align 8, !dbg !13
  ret i64 %requests_handled, !dbg !13
}

define i64 @worker_serve_cache_hits(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  %cache_hits = load i64, ptr %field, align 8, !dbg !15
  ret i64 %cache_hits, !dbg !15
}

define i64 @worker_serve_cache_misses(i64 %0) !dbg !16 {
entry:
  %r = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %r, align 8, !dbg !15
  %r1 = load i64, ptr %r, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !17
  %cache_misses = load i64, ptr %field, align 8, !dbg !17
  ret i64 %cache_misses, !dbg !17
}

define i64 @ServeHandleResult.__field_get_response(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %response = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %response, !dbg !17
}

define i64 @ServeHandleResult.__field_set_response(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @ServeHandleResult.__field_get_cache_hit(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !17
  %cache_hit = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %cache_hit, !dbg !17
}

define i64 @ServeHandleResult.__field_set_cache_hit(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @ServeHandleResult.__field_get_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !17
  %op = load i64, ptr %f.ptr, align 8, !dbg !17
  ret i64 %op, !dbg !17
}

define i64 @ServeHandleResult.__field_set_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !17
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !17
  store i64 %1, ptr %f.ptr, align 8, !dbg !17
  ret i64 0, !dbg !17
}

define i64 @serve_handle_response(i64 %0) !dbg !18 {
entry:
  %r = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %r, align 8, !dbg !17
  %r1 = load i64, ptr %r, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %response = load i64, ptr %field, align 8, !dbg !19
  ret i64 %response, !dbg !19
}

define i64 @serve_handle_cache_hit(i64 %0) !dbg !20 {
entry:
  %r = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %r, align 8, !dbg !19
  %r1 = load i64, ptr %r, align 8, !dbg !21, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  %cache_hit = load i64, ptr %field, align 8, !dbg !21
  ret i64 %cache_hit, !dbg !21
}

define i64 @serve_handle_op(i64 %0) !dbg !22 {
entry:
  %r = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %r, align 8, !dbg !21
  %r1 = load i64, ptr %r, align 8, !dbg !23, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !23
  %op = load i64, ptr %field, align 8, !dbg !23
  ret i64 %op, !dbg !23
}

define internal i64 @scat2(i64 %0, i64 %1) !dbg !24 {
entry:
  %a = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %a, align 8, !dbg !23
  %b = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %b, align 8, !dbg !23
  %a1 = load i64, ptr %a, align 8, !dbg !25, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !25, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !25
  ret i64 %call, !dbg !25
}

define internal i64 @scat3(i64 %0, i64 %1, i64 %2) !dbg !26 {
entry:
  %a = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %a, align 8, !dbg !25
  %b = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %b, align 8, !dbg !25
  %c = alloca i64, align 8, !dbg !25
  store i64 %2, ptr %c, align 8, !dbg !25
  %a1 = load i64, ptr %a, align 8, !dbg !27, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !27, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !27
  %c3 = load i64, ptr %c, align 8, !dbg !27, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !27
  ret i64 %call4, !dbg !27
}

define internal i64 @serve_msg_is_too_large(i64 %0) !dbg !28 {
entry:
  %msg = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %msg, align 8, !dbg !27
  %prefix = alloca i64, align 8, !dbg !32
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !32
    #dbg_declare(ptr %prefix, !30, !DIExpression(), !33)
  %msg1 = load i64, ptr %msg, align 8, !dbg !32, !tbaa !6
  %call = call i64 @len(i64 %msg1), !dbg !32
  %call2 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !32
  %lt = icmp slt i64 %call, %call2, !dbg !32
  %lt.i64 = zext i1 %lt to i64, !dbg !32
  %cond = trunc i64 %lt.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret i64 0, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %msg3 = load i64, ptr %msg, align 8, !dbg !35, !tbaa !6
  %call4 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !35
  %call5 = call i64 @slice(i64 %msg3, i64 0, i64 %call4), !dbg !35
  %streq = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !35
  ret i64 %streq, !dbg !35
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @serve_handle_buffer(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !36 {
entry:
  %buf = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %buf, align 8, !dbg !35
  %velac_path = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %velac_path, align 8, !dbg !35
  %workdir = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %workdir, align 8, !dbg !35
  %seq = alloca i64, align 8, !dbg !35
  store i64 %3, ptr %seq, align 8, !dbg !35
  %cache_dir = alloca i64, align 8, !dbg !35
  store i64 %4, ptr %cache_dir, align 8, !dbg !35
  %buf1 = load i64, ptr %buf, align 8, !dbg !56, !tbaa !6
  %call = call i64 @wire_parse_request(i64 %buf1), !dbg !56
  %parsed = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %parsed, align 8, !dbg !56
    #dbg_declare(ptr %parsed, !38, !DIExpression(), !57)
  %call2 = call i64 @wire_parse_ok(i64 %call), !dbg !56
  %not.cmp = icmp eq i64 %call2, 0, !dbg !56
  %not = zext i1 %not.cmp to i64, !dbg !56
  %cond = trunc i64 %not to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %call3 = call i64 @wire_parse_error_msg(i64 %call), !dbg !58
  %call4 = call i64 @wire_make_err_response(i64 %call3), !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 %call4, ptr %field, align 8, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 0, ptr %field5, align 8, !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  ret i64 %struct.i64, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %call7 = call i64 @wire_parse_request_get(i64 %call), !dbg !59
  %req = alloca i64, align 8, !dbg !59
  store i64 %call7, ptr %req, align 8, !dbg !59
    #dbg_declare(ptr %req, !39, !DIExpression(), !60)
  %call8 = call i64 @wire_request_op(i64 %call7), !dbg !61
  %op = alloca i64, align 8, !dbg !61
  store i64 %call8, ptr %op, align 8, !dbg !61
    #dbg_declare(ptr %op, !40, !DIExpression(), !62)
  %streq = call i64 @str_eq(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !61
  %cond9 = trunc i64 %streq to i1, !dbg !61
  br i1 %cond9, label %then10, label %else11, !dbg !61

then10:                                           ; preds = %merge
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %call14 = call i64 @wire_make_ok_response(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !63
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !63
  store i64 %call14, ptr %field15, align 8, !dbg !63
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !63
  store i64 0, ptr %field16, align 8, !dbg !63
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct13, i32 0, i32 2, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !63
  %struct.i6418 = ptrtoint ptr %struct13 to i64, !dbg !63
  ret i64 %struct.i6418, !dbg !63

else11:                                           ; preds = %merge
  br label %merge12, !dbg !63

merge12:                                          ; preds = %else11
  %streq19 = call i64 @str_eq(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !63
  %strne.cmp = icmp eq i64 %streq19, 0, !dbg !63
  %strne = zext i1 %strne.cmp to i64, !dbg !63
  %cond20 = trunc i64 %strne to i1, !dbg !63
  br i1 %cond20, label %then21, label %else22, !dbg !63

then21:                                           ; preds = %merge12
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %call25 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call8), !dbg !64
  %call26 = call i64 @wire_make_err_response(i64 %call25), !dbg !64
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !64
  store i64 %call26, ptr %field27, align 8, !dbg !64
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !64
  store i64 0, ptr %field28, align 8, !dbg !64
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !64
  store i64 %call8, ptr %field29, align 8, !dbg !64
  %struct.i6430 = ptrtoint ptr %struct24 to i64, !dbg !64
  ret i64 %struct.i6430, !dbg !64

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !64

merge23:                                          ; preds = %else22
  %cache_dir31 = load i64, ptr %cache_dir, align 8, !dbg !64, !tbaa !6
  %call32 = call i64 @len(i64 %cache_dir31), !dbg !64
  %gt = icmp sgt i64 %call32, 0, !dbg !64
  %gt.i64 = zext i1 %gt to i64, !dbg !64
  %cond33 = trunc i64 %gt.i64 to i1, !dbg !64
  br i1 %cond33, label %then34, label %else35, !dbg !64

then34:                                           ; preds = %merge23
  %call37 = call i64 @wire_request_body(i64 %call7), !dbg !65
  %velac_path38 = load i64, ptr %velac_path, align 8, !dbg !65, !tbaa !6
  %call39 = call i64 @worker_cache_compute_key(i64 %call37, i64 %velac_path38), !dbg !65
  %ck = alloca i64, align 8, !dbg !65
  store i64 %call39, ptr %ck, align 8, !dbg !65
    #dbg_declare(ptr %ck, !41, !DIExpression(), !66)
  %cache_dir40 = load i64, ptr %cache_dir, align 8, !dbg !67, !tbaa !6
  %call41 = call i64 @worker_cache_lookup(i64 %cache_dir40, i64 %call39), !dbg !67
  %lk = alloca i64, align 8, !dbg !67
  store i64 %call41, ptr %lk, align 8, !dbg !67
    #dbg_declare(ptr %lk, !42, !DIExpression(), !68)
  %call42 = call i64 @worker_cache_lookup_hit(i64 %call41), !dbg !67
  %cond43 = trunc i64 %call42 to i1, !dbg !67
  br i1 %cond43, label %then44, label %else45, !dbg !67

else35:                                           ; preds = %merge23
  br label %merge36, !dbg !69

merge36:                                          ; preds = %else35, %merge46
  %ifval = phi i64 [ 0, %merge46 ], [ 0, %else35 ], !dbg !69
  %seq54 = load i64, ptr %seq, align 8, !dbg !70, !tbaa !6
  %call55 = call i64 @__vela_i64_to_string(i64 %seq54), !dbg !70
  %seq_str = alloca i64, align 8, !dbg !70
  store i64 %call55, ptr %seq_str, align 8, !dbg !70
    #dbg_declare(ptr %seq_str, !43, !DIExpression(), !71)
  %workdir56 = load i64, ptr %workdir, align 8, !dbg !72, !tbaa !6
  %call57 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call55), !dbg !72
  %call58 = call i64 @fs_path_join(i64 %workdir56, i64 %call57), !dbg !72
  %req_dir = alloca i64, align 8, !dbg !72
  store i64 %call58, ptr %req_dir, align 8, !dbg !72
    #dbg_declare(ptr %req_dir, !44, !DIExpression(), !73)
  %call59 = call i64 @fs_make_dir_p(i64 %call58, i64 448), !dbg !74
  %mk = alloca i64, align 8, !dbg !74
  store i64 %call59, ptr %mk, align 8, !dbg !74
    #dbg_declare(ptr %mk, !45, !DIExpression(), !75)
  %call60 = call i64 @fs_write_ok(i64 %call59), !dbg !74
  %not.cmp61 = icmp eq i64 %call60, 0, !dbg !74
  %not62 = zext i1 %not.cmp61 to i64, !dbg !74
  %cond63 = trunc i64 %not62 to i1, !dbg !74
  br i1 %cond63, label %then64, label %else65, !dbg !74

then44:                                           ; preds = %then34
  %struct47 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %call48 = call i64 @worker_cache_lookup_body(i64 %call41), !dbg !69
  %call49 = call i64 @wire_make_ok_response(i64 %call48), !dbg !69
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 0, !dbg !69
  store i64 %call49, ptr %field50, align 8, !dbg !69
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 1, !dbg !69
  store i64 1, ptr %field51, align 8, !dbg !69
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 2, !dbg !69
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field52, align 8, !dbg !69
  %struct.i6453 = ptrtoint ptr %struct47 to i64, !dbg !69
  ret i64 %struct.i6453, !dbg !69

else45:                                           ; preds = %then34
  br label %merge46, !dbg !69

merge46:                                          ; preds = %else45
  br label %merge36, !dbg !69

then64:                                           ; preds = %merge36
  %struct67 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %call68 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call58), !dbg !76
  %call69 = call i64 @wire_make_err_response(i64 %call68), !dbg !76
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct67, i32 0, i32 0, !dbg !76
  store i64 %call69, ptr %field70, align 8, !dbg !76
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct67, i32 0, i32 1, !dbg !76
  store i64 0, ptr %field71, align 8, !dbg !76
  %field72 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct67, i32 0, i32 2, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field72, align 8, !dbg !76
  %struct.i6473 = ptrtoint ptr %struct67 to i64, !dbg !76
  ret i64 %struct.i6473, !dbg !76

else65:                                           ; preds = %merge36
  br label %merge66, !dbg !76

merge66:                                          ; preds = %else65
  %call74 = call i64 @wire_request_source(i64 %call7), !dbg !77
  %src_basename = alloca i64, align 8, !dbg !77
  store i64 %call74, ptr %src_basename, align 8, !dbg !77
    #dbg_declare(ptr %src_basename, !46, !DIExpression(), !78)
  %call75 = call i64 @fs_path_join(i64 %call58, i64 %call74), !dbg !79
  %src_path = alloca i64, align 8, !dbg !79
  store i64 %call75, ptr %src_path, align 8, !dbg !79
    #dbg_declare(ptr %src_path, !47, !DIExpression(), !80)
  %call76 = call i64 @scat2(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !81
  %call77 = call i64 @fs_path_join(i64 %call58, i64 %call76), !dbg !81
  %out_ll_path = alloca i64, align 8, !dbg !81
  store i64 %call77, ptr %out_ll_path, align 8, !dbg !81
    #dbg_declare(ptr %out_ll_path, !48, !DIExpression(), !82)
  %call78 = call i64 @wire_request_body(i64 %call7), !dbg !83
  %call79 = call i64 @fs_write_file(i64 %call75, i64 %call78), !dbg !83
  %wr = alloca i64, align 8, !dbg !83
  store i64 %call79, ptr %wr, align 8, !dbg !83
    #dbg_declare(ptr %wr, !49, !DIExpression(), !84)
  %call80 = call i64 @fs_write_ok(i64 %call79), !dbg !83
  %not.cmp81 = icmp eq i64 %call80, 0, !dbg !83
  %not82 = zext i1 %not.cmp81 to i64, !dbg !83
  %cond83 = trunc i64 %not82 to i1, !dbg !83
  br i1 %cond83, label %then84, label %else85, !dbg !83

then84:                                           ; preds = %merge66
  %struct87 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %call88 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call75), !dbg !85
  %call89 = call i64 @wire_make_err_response(i64 %call88), !dbg !85
  %field90 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 0, !dbg !85
  store i64 %call89, ptr %field90, align 8, !dbg !85
  %field91 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 1, !dbg !85
  store i64 0, ptr %field91, align 8, !dbg !85
  %field92 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct87, i32 0, i32 2, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field92, align 8, !dbg !85
  %struct.i6493 = ptrtoint ptr %struct87 to i64, !dbg !85
  ret i64 %struct.i6493, !dbg !85

else85:                                           ; preds = %merge66
  br label %merge86, !dbg !85

merge86:                                          ; preds = %else85
  %argv = alloca i64, align 8, !dbg !86
  %call94 = call i64 @List.new(), !dbg !86
  store i64 %call94, ptr %argv, align 8, !dbg !86, !tbaa !6
    #dbg_declare(ptr %argv, !50, !DIExpression(), !87)
  %argv95 = load i64, ptr %argv, align 8, !dbg !86, !tbaa !6
  %velac_path96 = load i64, ptr %velac_path, align 8, !dbg !86, !tbaa !6
  %call97 = call i64 @List.push(i64 %argv95, i64 %velac_path96), !dbg !86
  %argv98 = load i64, ptr %argv, align 8, !dbg !86, !tbaa !6
  %call99 = call i64 @List.push(i64 %argv98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !86
  %argv100 = load i64, ptr %argv, align 8, !dbg !86, !tbaa !6
  %call101 = call i64 @List.push(i64 %argv100, i64 %call77), !dbg !86
  %argv102 = load i64, ptr %argv, align 8, !dbg !86, !tbaa !6
  %call103 = call i64 @List.push(i64 %argv102, i64 %call75), !dbg !86
  %argv104 = load i64, ptr %argv, align 8, !dbg !88, !tbaa !6
  %ref = load ptr, ptr %argv, align 8, !dbg !88, !tbaa !89
  %call105 = call i64 @proc_spawn_local(ptr %ref), !dbg !88
  %pid = alloca i64, align 8, !dbg !88
  store i64 %call105, ptr %pid, align 8, !dbg !88
    #dbg_declare(ptr %pid, !51, !DIExpression(), !91)
  %le = icmp sle i64 %call105, 0, !dbg !88
  %le.i64 = zext i1 %le to i64, !dbg !88
  %cond106 = trunc i64 %le.i64 to i1, !dbg !88
  br i1 %cond106, label %then107, label %else108, !dbg !88

then107:                                          ; preds = %merge86
  %eq = icmp eq i64 %call105, -1, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond110 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond110, label %then111, label %else112, !dbg !88

else108:                                          ; preds = %merge86
  br label %merge109, !dbg !92

merge109:                                         ; preds = %else108
  %call128 = call i64 @proc_wait_blocking(i64 %call105), !dbg !93
  %status = alloca i64, align 8, !dbg !93
  store i64 %call128, ptr %status, align 8, !dbg !93
    #dbg_declare(ptr %status, !52, !DIExpression(), !94)
  %ne = icmp ne i64 %call128, 0, !dbg !93
  %ne.i64 = zext i1 %ne to i64, !dbg !93
  %cond129 = trunc i64 %ne.i64 to i1, !dbg !93
  br i1 %cond129, label %then130, label %else131, !dbg !93

then111:                                          ; preds = %then107
  %struct114 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %call115 = call i64 @wire_make_err_response(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !95
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct114, i32 0, i32 0, !dbg !95
  store i64 %call115, ptr %field116, align 8, !dbg !95
  %field117 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct114, i32 0, i32 1, !dbg !95
  store i64 0, ptr %field117, align 8, !dbg !95
  %field118 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct114, i32 0, i32 2, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field118, align 8, !dbg !95
  %struct.i64119 = ptrtoint ptr %struct114 to i64, !dbg !95
  ret i64 %struct.i64119, !dbg !95

else112:                                          ; preds = %then107
  br label %merge113, !dbg !95

merge113:                                         ; preds = %else112
  %struct120 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %velac_path121 = load i64, ptr %velac_path, align 8, !dbg !92, !tbaa !6
  %call122 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %velac_path121), !dbg !92
  %call123 = call i64 @wire_make_err_response(i64 %call122), !dbg !92
  %field124 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 0, !dbg !92
  store i64 %call123, ptr %field124, align 8, !dbg !92
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 1, !dbg !92
  store i64 0, ptr %field125, align 8, !dbg !92
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct120, i32 0, i32 2, !dbg !92
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field126, align 8, !dbg !92
  %struct.i64127 = ptrtoint ptr %struct120 to i64, !dbg !92
  ret i64 %struct.i64127, !dbg !92

then130:                                          ; preds = %merge109
  %struct133 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %call134 = call i64 @__vela_i64_to_string(i64 %call128), !dbg !96
  %call135 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call134), !dbg !96
  %call136 = call i64 @wire_make_err_response(i64 %call135), !dbg !96
  %field137 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct133, i32 0, i32 0, !dbg !96
  store i64 %call136, ptr %field137, align 8, !dbg !96
  %field138 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct133, i32 0, i32 1, !dbg !96
  store i64 0, ptr %field138, align 8, !dbg !96
  %field139 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct133, i32 0, i32 2, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field139, align 8, !dbg !96
  %struct.i64140 = ptrtoint ptr %struct133 to i64, !dbg !96
  ret i64 %struct.i64140, !dbg !96

else131:                                          ; preds = %merge109
  br label %merge132, !dbg !96

merge132:                                         ; preds = %else131
  %call141 = call i64 @fs_read_file(i64 %call77), !dbg !97
  %rd = alloca i64, align 8, !dbg !97
  store i64 %call141, ptr %rd, align 8, !dbg !97
    #dbg_declare(ptr %rd, !53, !DIExpression(), !98)
  %call142 = call i64 @fs_read_ok(i64 %call141), !dbg !97
  %not.cmp143 = icmp eq i64 %call142, 0, !dbg !97
  %not144 = zext i1 %not.cmp143 to i64, !dbg !97
  %cond145 = trunc i64 %not144 to i1, !dbg !97
  br i1 %cond145, label %then146, label %else147, !dbg !97

then146:                                          ; preds = %merge132
  %struct149 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %call150 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call77), !dbg !99
  %call151 = call i64 @wire_make_err_response(i64 %call150), !dbg !99
  %field152 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct149, i32 0, i32 0, !dbg !99
  store i64 %call151, ptr %field152, align 8, !dbg !99
  %field153 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct149, i32 0, i32 1, !dbg !99
  store i64 0, ptr %field153, align 8, !dbg !99
  %field154 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct149, i32 0, i32 2, !dbg !99
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field154, align 8, !dbg !99
  %struct.i64155 = ptrtoint ptr %struct149 to i64, !dbg !99
  ret i64 %struct.i64155, !dbg !99

else147:                                          ; preds = %merge132
  br label %merge148, !dbg !99

merge148:                                         ; preds = %else147
  %call156 = call i64 @fs_read_contents(i64 %call141), !dbg !100
  %body = alloca i64, align 8, !dbg !100
  store i64 %call156, ptr %body, align 8, !dbg !100
    #dbg_declare(ptr %body, !54, !DIExpression(), !101)
  %cache_dir157 = load i64, ptr %cache_dir, align 8, !dbg !100, !tbaa !6
  %call158 = call i64 @len(i64 %cache_dir157), !dbg !100
  %gt159 = icmp sgt i64 %call158, 0, !dbg !100
  %gt.i64160 = zext i1 %gt159 to i64, !dbg !100
  %cond161 = trunc i64 %gt.i64160 to i1, !dbg !100
  br i1 %cond161, label %then162, label %else163, !dbg !100

then162:                                          ; preds = %merge148
  %call165 = call i64 @wire_request_body(i64 %call7), !dbg !102
  %velac_path166 = load i64, ptr %velac_path, align 8, !dbg !102, !tbaa !6
  %call167 = call i64 @worker_cache_compute_key(i64 %call165, i64 %velac_path166), !dbg !102
  %ck2 = alloca i64, align 8, !dbg !102
  store i64 %call167, ptr %ck2, align 8, !dbg !102
    #dbg_declare(ptr %ck2, !55, !DIExpression(), !103)
  %cache_dir168 = load i64, ptr %cache_dir, align 8, !dbg !102, !tbaa !6
  %call169 = call i64 @worker_cache_store(i64 %cache_dir168, i64 %call167, i64 %call156), !dbg !102
  br label %merge164, !dbg !102

else163:                                          ; preds = %merge148
  br label %merge164, !dbg !102

merge164:                                         ; preds = %else163, %then162
  %ifval170 = phi i64 [ %call169, %then162 ], [ 0, %else163 ], !dbg !102
  %struct171 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !104
  %call172 = call i64 @wire_make_ok_response(i64 %call156), !dbg !104
  %field173 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 0, !dbg !104
  store i64 %call172, ptr %field173, align 8, !dbg !104
  %field174 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 1, !dbg !104
  store i64 0, ptr %field174, align 8, !dbg !104
  %field175 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct171, i32 0, i32 2, !dbg !104
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field175, align 8, !dbg !104
  %struct.i64176 = ptrtoint ptr %struct171 to i64, !dbg !104
  ret i64 %struct.i64176, !dbg !104
}

declare i64 @wire_parse_request(i64)

declare i64 @wire_parse_ok(i64)

declare noalias ptr @malloc(i32)

declare i64 @wire_make_err_response(i64)

declare i64 @wire_parse_error_msg(i64)

declare i64 @wire_parse_request_get(i64)

declare i64 @wire_request_op(i64)

declare i64 @wire_make_ok_response(i64)

declare i64 @worker_cache_compute_key(i64, i64)

declare i64 @wire_request_body(i64)

declare i64 @worker_cache_lookup(i64, i64)

declare i64 @worker_cache_lookup_hit(i64)

declare i64 @worker_cache_lookup_body(i64)

declare i64 @wire_request_source(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @worker_cache_store(i64, i64, i64)

define internal i64 @serve_send_response(i64 %0, i64 %1) !dbg !105 {
entry:
  %cfd = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %cfd, align 8, !dbg !104
  %resp = alloca i64, align 8, !dbg !104
  store i64 %1, ptr %resp, align 8, !dbg !104
  %resp1 = load i64, ptr %resp, align 8, !dbg !108, !tbaa !6
  %call = call i64 @wire_encode_response(i64 %resp1), !dbg !108
  %wire_bytes = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %wire_bytes, align 8, !dbg !108
    #dbg_declare(ptr %wire_bytes, !107, !DIExpression(), !109)
  %cfd2 = load i64, ptr %cfd, align 8, !dbg !108, !tbaa !6
  %call3 = call i64 @tcp_send_str(i64 %cfd2, i64 %call), !dbg !108
  ret i64 %call3, !dbg !108
}

declare i64 @wire_encode_response(i64)

define internal i64 @serve_drain_request(i64 %0, i64 %1) !dbg !110 {
entry:
  %cfd = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %cfd, align 8, !dbg !108
  %max_bytes = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %max_bytes, align 8, !dbg !108
  %buf = alloca i64, align 8, !dbg !122
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !122, !tbaa !6
    #dbg_declare(ptr %buf, !112, !DIExpression(), !123)
  %have_headers = alloca i64, align 8, !dbg !124
  store i64 0, ptr %have_headers, align 8, !dbg !124, !tbaa !6
    #dbg_declare(ptr %have_headers, !113, !DIExpression(), !125)
  %declared_total = alloca i64, align 8, !dbg !126
  store i64 0, ptr %declared_total, align 8, !dbg !126, !tbaa !6
    #dbg_declare(ptr %declared_total, !114, !DIExpression(), !127)
  %loops = alloca i64, align 8, !dbg !128
  store i64 0, ptr %loops, align 8, !dbg !128, !tbaa !6
    #dbg_declare(ptr %loops, !115, !DIExpression(), !129)
  br label %while.cond, !dbg !130

while.cond:                                       ; preds = %merge24, %entry
  %loops1 = load i64, ptr %loops, align 8, !dbg !130, !tbaa !6
  %lt = icmp slt i64 %loops1, 65536, !dbg !130
  %lt.i64 = zext i1 %lt to i64, !dbg !130
  %cond = trunc i64 %lt.i64 to i1, !dbg !130
  br i1 %cond, label %while.body, label %while.end, !dbg !130

while.body:                                       ; preds = %while.cond
  %have_headers2 = load i64, ptr %have_headers, align 8, !dbg !130, !tbaa !6
  %cond3 = trunc i64 %have_headers2 to i1, !dbg !130
  br i1 %cond3, label %then, label %else, !dbg !130

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !131

then:                                             ; preds = %while.body
  %buf4 = load i64, ptr %buf, align 8, !dbg !130, !tbaa !6
  %call = call i64 @len(i64 %buf4), !dbg !130
  %declared_total5 = load i64, ptr %declared_total, align 8, !dbg !130, !tbaa !6
  %ge = icmp sge i64 %call, %declared_total5, !dbg !130
  %ge.i64 = zext i1 %ge to i64, !dbg !130
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !130
  br i1 %cond6, label %then7, label %else8, !dbg !130

else:                                             ; preds = %while.body
  br label %merge, !dbg !132

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !132
  %cfd11 = load i64, ptr %cfd, align 8, !dbg !133, !tbaa !6
  %call12 = call i64 @tcp_recv_str(i64 %cfd11, i64 4096), !dbg !133
  %chunk = alloca i64, align 8, !dbg !133
  store i64 %call12, ptr %chunk, align 8, !dbg !133
    #dbg_declare(ptr %chunk, !116, !DIExpression(), !134)
  %call13 = call i64 @len(i64 %call12), !dbg !133
  %eq = icmp eq i64 %call13, 0, !dbg !133
  %eq.i64 = zext i1 %eq to i64, !dbg !133
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !133
  br i1 %cond14, label %then15, label %else16, !dbg !133

then7:                                            ; preds = %then
  %buf10 = load i64, ptr %buf, align 8, !dbg !132, !tbaa !6
  ret i64 %buf10, !dbg !132

else8:                                            ; preds = %then
  br label %merge9, !dbg !132

merge9:                                           ; preds = %else8
  br label %merge, !dbg !132

then15:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !135

else16:                                           ; preds = %merge
  br label %merge17, !dbg !135

merge17:                                          ; preds = %else16
  %buf18 = load i64, ptr %buf, align 8, !dbg !136, !tbaa !6
  %call19 = call i64 @scat2(i64 %buf18, i64 %call12), !dbg !136
  store i64 %call19, ptr %buf, align 8, !dbg !136, !tbaa !6
  %have_headers20 = load i64, ptr %have_headers, align 8, !dbg !136, !tbaa !6
  %not.cmp = icmp eq i64 %have_headers20, 0, !dbg !136
  %not = zext i1 %not.cmp to i64, !dbg !136
  %cond21 = trunc i64 %not to i1, !dbg !136
  br i1 %cond21, label %then22, label %else23, !dbg !136

then22:                                           ; preds = %merge17
  %buf25 = load i64, ptr %buf, align 8, !dbg !137, !tbaa !6
  %call26 = call i64 @wire_find_header_end(i64 %buf25), !dbg !137
  %he = alloca i64, align 8, !dbg !137
  store i64 %call26, ptr %he, align 8, !dbg !137
    #dbg_declare(ptr %he, !117, !DIExpression(), !138)
  %ge27 = icmp sge i64 %call26, 0, !dbg !137
  %ge.i6428 = zext i1 %ge27 to i64, !dbg !137
  %cond29 = trunc i64 %ge.i6428 to i1, !dbg !137
  br i1 %cond29, label %then30, label %else31, !dbg !137

else23:                                           ; preds = %merge17
  br label %merge24, !dbg !139

merge24:                                          ; preds = %else23, %merge32
  %ifval70 = phi i64 [ %ifval69, %merge32 ], [ 0, %else23 ], !dbg !139
  %loops71 = load i64, ptr %loops, align 8, !dbg !140, !tbaa !6
  %add72 = add i64 %loops71, 1, !dbg !140
  store i64 %add72, ptr %loops, align 8, !dbg !140, !tbaa !6
  br label %while.cond, !dbg !140

then30:                                           ; preds = %then22
  %buf33 = load i64, ptr %buf, align 8, !dbg !141, !tbaa !6
  %call34 = call i64 @wire_parse_request(i64 %buf33), !dbg !141
  %parsed = alloca i64, align 8, !dbg !141
  store i64 %call34, ptr %parsed, align 8, !dbg !141
    #dbg_declare(ptr %parsed, !118, !DIExpression(), !142)
  %call35 = call i64 @wire_parse_ok(i64 %call34), !dbg !141
  %cond36 = trunc i64 %call35 to i1, !dbg !141
  br i1 %cond36, label %then37, label %else38, !dbg !141

else31:                                           ; preds = %then22
  br label %merge32, !dbg !139

merge32:                                          ; preds = %else31, %merge45
  %ifval69 = phi i64 [ 0, %merge45 ], [ 0, %else31 ], !dbg !139
  br label %merge24, !dbg !139

then37:                                           ; preds = %then30
  %buf40 = load i64, ptr %buf, align 8, !dbg !143, !tbaa !6
  ret i64 %buf40, !dbg !143

else38:                                           ; preds = %then30
  br label %merge39, !dbg !143

merge39:                                          ; preds = %else38
  %call41 = call i64 @wire_parse_error_msg(i64 %call34), !dbg !144
  %msg = alloca i64, align 8, !dbg !144
  store i64 %call41, ptr %msg, align 8, !dbg !144
    #dbg_declare(ptr %msg, !119, !DIExpression(), !145)
  %streq = call i64 @str_eq(i64 %call41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !144
  %cond42 = trunc i64 %streq to i1, !dbg !144
  br i1 %cond42, label %then43, label %else44, !dbg !144

then43:                                           ; preds = %merge39
  %call46 = call i64 @wire_parse_request_get(i64 %call34), !dbg !146
  %req = alloca i64, align 8, !dbg !146
  store i64 %call46, ptr %req, align 8, !dbg !146
    #dbg_declare(ptr %req, !120, !DIExpression(), !147)
  %call47 = call i64 @wire_request_size(i64 %call46), !dbg !148
  %declared_size = alloca i64, align 8, !dbg !148
  store i64 %call47, ptr %declared_size, align 8, !dbg !148
    #dbg_declare(ptr %declared_size, !121, !DIExpression(), !149)
  %max_bytes48 = load i64, ptr %max_bytes, align 8, !dbg !148, !tbaa !6
  %gt = icmp sgt i64 %call47, %max_bytes48, !dbg !148
  %gt.i64 = zext i1 %gt to i64, !dbg !148
  %cond49 = trunc i64 %gt.i64 to i1, !dbg !148
  br i1 %cond49, label %then50, label %else51, !dbg !148

else44:                                           ; preds = %merge39
  %call63 = call i64 @serve_msg_is_too_large(i64 %call41), !dbg !150
  %cond64 = trunc i64 %call63 to i1, !dbg !150
  br i1 %cond64, label %then65, label %else66, !dbg !150

merge45:                                          ; preds = %merge61
  br label %merge32, !dbg !139

then50:                                           ; preds = %then43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !151

else51:                                           ; preds = %then43
  br label %merge52, !dbg !151

merge52:                                          ; preds = %else51
  %add = add i64 %call26, %call47, !dbg !152
  store i64 %add, ptr %declared_total, align 8, !dbg !152, !tbaa !6
  store i64 1, ptr %have_headers, align 8, !dbg !153, !tbaa !6
  %buf53 = load i64, ptr %buf, align 8, !dbg !153, !tbaa !6
  %call54 = call i64 @len(i64 %buf53), !dbg !153
  %declared_total55 = load i64, ptr %declared_total, align 8, !dbg !153, !tbaa !6
  %ge56 = icmp sge i64 %call54, %declared_total55, !dbg !153
  %ge.i6457 = zext i1 %ge56 to i64, !dbg !153
  %cond58 = trunc i64 %ge.i6457 to i1, !dbg !153
  br i1 %cond58, label %then59, label %else60, !dbg !153

then59:                                           ; preds = %merge52
  %buf62 = load i64, ptr %buf, align 8, !dbg !150, !tbaa !6
  ret i64 %buf62, !dbg !150

else60:                                           ; preds = %merge52
  br label %merge61, !dbg !150

merge61:                                          ; preds = %else60
  br label %merge45, !dbg !150

then65:                                           ; preds = %else44
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !154

else66:                                           ; preds = %else44
  br label %merge67, !dbg !154

merge67:                                          ; preds = %else66
  %buf68 = load i64, ptr %buf, align 8, !dbg !139, !tbaa !6
  ret i64 %buf68, !dbg !139
}

declare i64 @wire_find_header_end(i64)

declare i64 @wire_request_size(i64)

define i64 @worker_serve(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !155 {
entry:
  %port = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %port, align 8, !dbg !131
  %workdir = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %workdir, align 8, !dbg !131
  %velac_path = alloca i64, align 8, !dbg !131
  store i64 %2, ptr %velac_path, align 8, !dbg !131
  %max_requests = alloca i64, align 8, !dbg !131
  store i64 %3, ptr %max_requests, align 8, !dbg !131
  %bind_loopback_only = alloca i64, align 8, !dbg !131
  store i64 %4, ptr %bind_loopback_only, align 8, !dbg !131
  %verbose = alloca i64, align 8, !dbg !131
  store i64 %5, ptr %verbose, align 8, !dbg !131
  %cache_dir = alloca i64, align 8, !dbg !131
  store i64 %6, ptr %cache_dir, align 8, !dbg !131
  %workdir1 = load i64, ptr %workdir, align 8, !dbg !174, !tbaa !6
  %call = call i64 @fs_make_dir_p(i64 %workdir1, i64 448), !dbg !174
  %mk = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %mk, align 8, !dbg !174
    #dbg_declare(ptr %mk, !157, !DIExpression(), !175)
  %call2 = call i64 @fs_write_ok(i64 %call), !dbg !174
  %not.cmp = icmp eq i64 %call2, 0, !dbg !174
  %not = zext i1 %not.cmp to i64, !dbg !174
  %cond = trunc i64 %not to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !176
  store i64 0, ptr %field, align 8, !dbg !176
  %workdir3 = load i64, ptr %workdir, align 8, !dbg !176, !tbaa !6
  %call4 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %workdir3), !dbg !176
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !176
  store i64 %call4, ptr %field5, align 8, !dbg !176
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !176
  store i64 0, ptr %field6, align 8, !dbg !176
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !176
  store i64 0, ptr %field7, align 8, !dbg !176
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !176
  store i64 0, ptr %field8, align 8, !dbg !176
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !176
  ret i64 %struct.i64, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !176

merge:                                            ; preds = %else
  %server_fd = alloca i64, align 8, !dbg !177
  store i64 0, ptr %server_fd, align 8, !dbg !177, !tbaa !6
    #dbg_declare(ptr %server_fd, !158, !DIExpression(), !178)
  %bind_loopback_only9 = load i64, ptr %bind_loopback_only, align 8, !dbg !177, !tbaa !6
  %cond10 = trunc i64 %bind_loopback_only9 to i1, !dbg !177
  br i1 %cond10, label %then11, label %else12, !dbg !177

then11:                                           ; preds = %merge
  %port14 = load i64, ptr %port, align 8, !dbg !179, !tbaa !6
  %call15 = call i64 @tcp_listen_loopback(i64 %port14), !dbg !179
  store i64 %call15, ptr %server_fd, align 8, !dbg !179, !tbaa !6
  br label %merge13, !dbg !179

else12:                                           ; preds = %merge
  %port16 = load i64, ptr %port, align 8, !dbg !180, !tbaa !6
  %call17 = call i64 @tcp_listen_any(i64 %port16), !dbg !180
  store i64 %call17, ptr %server_fd, align 8, !dbg !180, !tbaa !6
  br label %merge13, !dbg !180

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call15, %then11 ], [ %call17, %else12 ], !dbg !180
  %server_fd18 = load i64, ptr %server_fd, align 8, !dbg !180, !tbaa !6
  %le = icmp sle i64 %server_fd18, 0, !dbg !180
  %le.i64 = zext i1 %le to i64, !dbg !180
  %cond19 = trunc i64 %le.i64 to i1, !dbg !180
  br i1 %cond19, label %then20, label %else21, !dbg !180

then20:                                           ; preds = %merge13
  %struct23 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct23, i32 0, i32 0, !dbg !181
  store i64 0, ptr %field24, align 8, !dbg !181
  %port25 = load i64, ptr %port, align 8, !dbg !181, !tbaa !6
  %call26 = call i64 @__vela_i64_to_string(i64 %port25), !dbg !181
  %call27 = call i64 @scat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call26), !dbg !181
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct23, i32 0, i32 1, !dbg !181
  store i64 %call27, ptr %field28, align 8, !dbg !181
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct23, i32 0, i32 2, !dbg !181
  store i64 0, ptr %field29, align 8, !dbg !181
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct23, i32 0, i32 3, !dbg !181
  store i64 0, ptr %field30, align 8, !dbg !181
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct23, i32 0, i32 4, !dbg !181
  store i64 0, ptr %field31, align 8, !dbg !181
  %struct.i6432 = ptrtoint ptr %struct23 to i64, !dbg !181
  ret i64 %struct.i6432, !dbg !181

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !181

merge22:                                          ; preds = %else21
  %verbose33 = load i64, ptr %verbose, align 8, !dbg !181, !tbaa !6
  %cond34 = trunc i64 %verbose33 to i1, !dbg !181
  br i1 %cond34, label %then35, label %else36, !dbg !181

then35:                                           ; preds = %merge22
  %port38 = load i64, ptr %port, align 8, !dbg !181, !tbaa !6
  %call39 = call i64 @__vela_i64_to_string(i64 %port38), !dbg !181
  %call40 = call i64 @scat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %call39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !181
  %call41 = call i64 @eprintln(i64 %call40), !dbg !181
  br label %merge37, !dbg !181

else36:                                           ; preds = %merge22
  br label %merge37, !dbg !181

merge37:                                          ; preds = %else36, %then35
  %ifval42 = phi i64 [ %call41, %then35 ], [ 0, %else36 ], !dbg !181
  %seq = alloca i64, align 8, !dbg !182
  store i64 0, ptr %seq, align 8, !dbg !182, !tbaa !6
    #dbg_declare(ptr %seq, !159, !DIExpression(), !183)
  %handled = alloca i64, align 8, !dbg !184
  store i64 0, ptr %handled, align 8, !dbg !184, !tbaa !6
    #dbg_declare(ptr %handled, !160, !DIExpression(), !185)
  %cache_hits = alloca i64, align 8, !dbg !186
  store i64 0, ptr %cache_hits, align 8, !dbg !186, !tbaa !6
    #dbg_declare(ptr %cache_hits, !161, !DIExpression(), !187)
  %cache_misses = alloca i64, align 8, !dbg !188
  store i64 0, ptr %cache_misses, align 8, !dbg !188, !tbaa !6
    #dbg_declare(ptr %cache_misses, !162, !DIExpression(), !189)
  %accept_failures = alloca i64, align 8, !dbg !190
  store i64 0, ptr %accept_failures, align 8, !dbg !190, !tbaa !6
    #dbg_declare(ptr %accept_failures, !163, !DIExpression(), !191)
  %call43 = call i64 @wire_max_source_bytes(), !dbg !192
  %max_bytes = alloca i64, align 8, !dbg !192
  store i64 %call43, ptr %max_bytes, align 8, !dbg !192
    #dbg_declare(ptr %max_bytes, !164, !DIExpression(), !193)
  br label %while.cond, !dbg !194

while.cond:                                       ; preds = %merge151, %then75, %merge57, %merge37
  br i1 true, label %while.body, label %while.end, !dbg !194

while.body:                                       ; preds = %while.cond
  %server_fd44 = load i64, ptr %server_fd, align 8, !dbg !195, !tbaa !6
  %call45 = call i64 @tcp_accept(i64 %server_fd44), !dbg !195
  %cfd = alloca i64, align 8, !dbg !195
  store i64 %call45, ptr %cfd, align 8, !dbg !195
    #dbg_declare(ptr %cfd, !165, !DIExpression(), !196)
  %le46 = icmp sle i64 %call45, 0, !dbg !195
  %le.i6447 = zext i1 %le46 to i64, !dbg !195
  %cond48 = trunc i64 %le.i6447 to i1, !dbg !195
  br i1 %cond48, label %then49, label %else50, !dbg !195

while.end:                                        ; preds = %then157, %while.cond
  %server_fd162 = load i64, ptr %server_fd, align 8, !dbg !197, !tbaa !6
  %call163 = call i64 @tcp_close(i64 %server_fd162), !dbg !197
  %struct164 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !198
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct164, i32 0, i32 0, !dbg !198
  store i64 1, ptr %field165, align 8, !dbg !198
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct164, i32 0, i32 1, !dbg !198
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %field166, align 8, !dbg !198
  %handled167 = load i64, ptr %handled, align 8, !dbg !198, !tbaa !6
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct164, i32 0, i32 2, !dbg !198
  store i64 %handled167, ptr %field168, align 8, !dbg !198
  %cache_hits169 = load i64, ptr %cache_hits, align 8, !dbg !198, !tbaa !6
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct164, i32 0, i32 3, !dbg !198
  store i64 %cache_hits169, ptr %field170, align 8, !dbg !198
  %cache_misses171 = load i64, ptr %cache_misses, align 8, !dbg !198, !tbaa !6
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct164, i32 0, i32 4, !dbg !198
  store i64 %cache_misses171, ptr %field172, align 8, !dbg !198
  %struct.i64173 = ptrtoint ptr %struct164 to i64, !dbg !198
  ret i64 %struct.i64173, !dbg !198

then49:                                           ; preds = %while.body
  %accept_failures52 = load i64, ptr %accept_failures, align 8, !dbg !199, !tbaa !6
  %add = add i64 %accept_failures52, 1, !dbg !199
  store i64 %add, ptr %accept_failures, align 8, !dbg !199, !tbaa !6
  %accept_failures53 = load i64, ptr %accept_failures, align 8, !dbg !199, !tbaa !6
  %ge = icmp sge i64 %accept_failures53, 100, !dbg !199
  %ge.i64 = zext i1 %ge to i64, !dbg !199
  %cond54 = trunc i64 %ge.i64 to i1, !dbg !199
  br i1 %cond54, label %then55, label %else56, !dbg !199

else50:                                           ; preds = %while.body
  br label %merge51, !dbg !200

merge51:                                          ; preds = %else50, %post.cont
  %ifval71 = phi i64 [ 0, %post.cont ], [ 0, %else50 ], !dbg !200
  store i64 0, ptr %accept_failures, align 8, !dbg !201, !tbaa !6
  %call72 = call i64 @serve_drain_request(i64 %call45, i64 %call43), !dbg !202
  %buf = alloca i64, align 8, !dbg !202
  store i64 %call72, ptr %buf, align 8, !dbg !202
    #dbg_declare(ptr %buf, !166, !DIExpression(), !203)
  %call73 = call i64 @len(i64 %call72), !dbg !202
  %eq = icmp eq i64 %call73, 0, !dbg !202
  %eq.i64 = zext i1 %eq to i64, !dbg !202
  %cond74 = trunc i64 %eq.i64 to i1, !dbg !202
  br i1 %cond74, label %then75, label %else76, !dbg !202

then55:                                           ; preds = %then49
  %server_fd58 = load i64, ptr %server_fd, align 8, !dbg !199, !tbaa !6
  %call59 = call i64 @tcp_close(i64 %server_fd58), !dbg !199
  %struct60 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !204
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 0, !dbg !204
  store i64 0, ptr %field61, align 8, !dbg !204
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 1, !dbg !204
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field62, align 8, !dbg !204
  %handled63 = load i64, ptr %handled, align 8, !dbg !204, !tbaa !6
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 2, !dbg !204
  store i64 %handled63, ptr %field64, align 8, !dbg !204
  %cache_hits65 = load i64, ptr %cache_hits, align 8, !dbg !204, !tbaa !6
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 3, !dbg !204
  store i64 %cache_hits65, ptr %field66, align 8, !dbg !204
  %cache_misses67 = load i64, ptr %cache_misses, align 8, !dbg !204, !tbaa !6
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct60, i32 0, i32 4, !dbg !204
  store i64 %cache_misses67, ptr %field68, align 8, !dbg !204
  %struct.i6469 = ptrtoint ptr %struct60 to i64, !dbg !204
  ret i64 %struct.i6469, !dbg !204

else56:                                           ; preds = %then49
  br label %merge57, !dbg !204

merge57:                                          ; preds = %else56
  %call70 = call i64 @__vela_thread_sleep_ns(i64 1000000), !dbg !204
  br label %while.cond, !dbg !200

post.cont:                                        ; No predecessors!
  br label %merge51, !dbg !200

then75:                                           ; preds = %merge51
  %call78 = call i64 @tcp_close_now(i64 %call45), !dbg !202
  br label %while.cond, !dbg !205

else76:                                           ; preds = %merge51
  br label %merge77, !dbg !205

merge77:                                          ; preds = %else76, %post.cont79
  %ifval80 = phi i64 [ 0, %post.cont79 ], [ 0, %else76 ], !dbg !205
  %velac_path81 = load i64, ptr %velac_path, align 8, !dbg !206, !tbaa !6
  %workdir82 = load i64, ptr %workdir, align 8, !dbg !206, !tbaa !6
  %seq83 = load i64, ptr %seq, align 8, !dbg !206, !tbaa !6
  %cache_dir84 = load i64, ptr %cache_dir, align 8, !dbg !206, !tbaa !6
  %call85 = call i64 @serve_handle_buffer(i64 %call72, i64 %velac_path81, i64 %workdir82, i64 %seq83, i64 %cache_dir84), !dbg !206
  %handle_result = alloca i64, align 8, !dbg !206
  store i64 %call85, ptr %handle_result, align 8, !dbg !206
    #dbg_declare(ptr %handle_result, !167, !DIExpression(), !207)
  %call86 = call i64 @serve_handle_response(i64 %call85), !dbg !208
  %resp = alloca i64, align 8, !dbg !208
  store i64 %call86, ptr %resp, align 8, !dbg !208
    #dbg_declare(ptr %resp, !168, !DIExpression(), !209)
  %call87 = call i64 @serve_handle_cache_hit(i64 %call85), !dbg !210
  %was_hit = alloca i64, align 8, !dbg !210
  store i64 %call87, ptr %was_hit, align 8, !dbg !210
    #dbg_declare(ptr %was_hit, !169, !DIExpression(), !211)
  %call88 = call i64 @serve_handle_op(i64 %call85), !dbg !212
  %handled_op = alloca i64, align 8, !dbg !212
  store i64 %call88, ptr %handled_op, align 8, !dbg !212
    #dbg_declare(ptr %handled_op, !170, !DIExpression(), !213)
  %call89 = call i64 @serve_send_response(i64 %call45, i64 %call86), !dbg !212
  %call90 = call i64 @tcp_close(i64 %call45), !dbg !212
  %cache_dir91 = load i64, ptr %cache_dir, align 8, !dbg !212, !tbaa !6
  %call92 = call i64 @len(i64 %cache_dir91), !dbg !212
  %gt = icmp sgt i64 %call92, 0, !dbg !212
  %gt.i64 = zext i1 %gt to i64, !dbg !212
  %cond93 = trunc i64 %gt.i64 to i1, !dbg !212
  br i1 %cond93, label %then94, label %else95, !dbg !212

post.cont79:                                      ; No predecessors!
  br label %merge77, !dbg !205

then94:                                           ; preds = %merge77
  %streq = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !212
  %cond97 = trunc i64 %streq to i1, !dbg !212
  br i1 %cond97, label %then98, label %else99, !dbg !212

else95:                                           ; preds = %merge77
  br label %merge96, !dbg !214

merge96:                                          ; preds = %else95, %merge100
  %ifval117 = phi i64 [ %ifval116, %merge100 ], [ 0, %else95 ], !dbg !214
  %verbose118 = load i64, ptr %verbose, align 8, !dbg !214, !tbaa !6
  %cond119 = trunc i64 %verbose118 to i1, !dbg !214
  br i1 %cond119, label %then120, label %else121, !dbg !214

then98:                                           ; preds = %then94
  %cond101 = trunc i64 %call87 to i1, !dbg !212
  br i1 %cond101, label %then102, label %else103, !dbg !212

else99:                                           ; preds = %then94
  br label %merge100, !dbg !214

merge100:                                         ; preds = %else99, %merge104
  %ifval116 = phi i64 [ %ifval115, %merge104 ], [ 0, %else99 ], !dbg !214
  br label %merge96, !dbg !214

then102:                                          ; preds = %then98
  %cache_hits105 = load i64, ptr %cache_hits, align 8, !dbg !215, !tbaa !6
  %add106 = add i64 %cache_hits105, 1, !dbg !215
  store i64 %add106, ptr %cache_hits, align 8, !dbg !215, !tbaa !6
  br label %merge104, !dbg !215

else103:                                          ; preds = %then98
  %call107 = call i64 @wire_response_ok(i64 %call86), !dbg !215
  %cond108 = trunc i64 %call107 to i1, !dbg !215
  br i1 %cond108, label %then109, label %else110, !dbg !215

merge104:                                         ; preds = %merge111, %then102
  %ifval115 = phi i64 [ %add106, %then102 ], [ %ifval114, %merge111 ], !dbg !214
  br label %merge100, !dbg !214

then109:                                          ; preds = %else103
  %cache_misses112 = load i64, ptr %cache_misses, align 8, !dbg !214, !tbaa !6
  %add113 = add i64 %cache_misses112, 1, !dbg !214
  store i64 %add113, ptr %cache_misses, align 8, !dbg !214, !tbaa !6
  br label %merge111, !dbg !214

else110:                                          ; preds = %else103
  br label %merge111, !dbg !214

merge111:                                         ; preds = %else110, %then109
  %ifval114 = phi i64 [ %add113, %then109 ], [ 0, %else110 ], !dbg !214
  br label %merge104, !dbg !214

then120:                                          ; preds = %merge96
  %status = alloca i64, align 8, !dbg !216
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %status, align 8, !dbg !216, !tbaa !6
    #dbg_declare(ptr %status, !171, !DIExpression(), !217)
  %call123 = call i64 @wire_response_ok(i64 %call86), !dbg !216
  %not.cmp124 = icmp eq i64 %call123, 0, !dbg !216
  %not125 = zext i1 %not.cmp124 to i64, !dbg !216
  %cond126 = trunc i64 %not125 to i1, !dbg !216
  br i1 %cond126, label %then127, label %else128, !dbg !216

else121:                                          ; preds = %merge96
  br label %merge122, !dbg !218

merge122:                                         ; preds = %else121, %merge129
  %ifval140 = phi i64 [ %call139, %merge129 ], [ 0, %else121 ], !dbg !218
  %seq141 = load i64, ptr %seq, align 8, !dbg !219, !tbaa !6
  %add142 = add i64 %seq141, 1, !dbg !219
  store i64 %add142, ptr %seq, align 8, !dbg !219, !tbaa !6
  %handled143 = load i64, ptr %handled, align 8, !dbg !220, !tbaa !6
  %add144 = add i64 %handled143, 1, !dbg !220
  store i64 %add144, ptr %handled, align 8, !dbg !220, !tbaa !6
  %max_requests145 = load i64, ptr %max_requests, align 8, !dbg !220, !tbaa !6
  %gt146 = icmp sgt i64 %max_requests145, 0, !dbg !220
  %gt.i64147 = zext i1 %gt146 to i64, !dbg !220
  %cond148 = trunc i64 %gt.i64147 to i1, !dbg !220
  br i1 %cond148, label %then149, label %else150, !dbg !220

then127:                                          ; preds = %then120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %status, align 8, !dbg !221, !tbaa !6
  br label %merge129, !dbg !221

else128:                                          ; preds = %then120
  br label %merge129, !dbg !221

merge129:                                         ; preds = %else128, %then127
  %ifval130 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), %then127 ], [ 0, %else128 ], !dbg !221
  %seq131 = load i64, ptr %seq, align 8, !dbg !222, !tbaa !6
  %call132 = call i64 @__vela_i64_to_string(i64 %seq131), !dbg !222
  %call133 = call i64 @scat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %call132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !222
  %head = alloca i64, align 8, !dbg !222
  store i64 %call133, ptr %head, align 8, !dbg !222
    #dbg_declare(ptr %head, !172, !DIExpression(), !223)
  %call134 = call i64 @wire_response_size(i64 %call86), !dbg !218
  %call135 = call i64 @__vela_i64_to_string(i64 %call134), !dbg !218
  %call136 = call i64 @scat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 %call135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !218
  %tail = alloca i64, align 8, !dbg !218
  store i64 %call136, ptr %tail, align 8, !dbg !218
    #dbg_declare(ptr %tail, !173, !DIExpression(), !224)
  %status137 = load i64, ptr %status, align 8, !dbg !218, !tbaa !6
  %call138 = call i64 @scat3(i64 %call133, i64 %status137, i64 %call136), !dbg !218
  %call139 = call i64 @eprintln(i64 %call138), !dbg !218
  br label %merge122, !dbg !218

then149:                                          ; preds = %merge122
  %handled152 = load i64, ptr %handled, align 8, !dbg !220, !tbaa !6
  %max_requests153 = load i64, ptr %max_requests, align 8, !dbg !220, !tbaa !6
  %ge154 = icmp sge i64 %handled152, %max_requests153, !dbg !220
  %ge.i64155 = zext i1 %ge154 to i64, !dbg !220
  %cond156 = trunc i64 %ge.i64155 to i1, !dbg !220
  br i1 %cond156, label %then157, label %else158, !dbg !220

else150:                                          ; preds = %merge122
  br label %merge151, !dbg !197

merge151:                                         ; preds = %else150, %merge159
  %ifval161 = phi i64 [ %ifval160, %merge159 ], [ 0, %else150 ], !dbg !197
  br label %while.cond, !dbg !197

then157:                                          ; preds = %then149
  br label %while.end, !dbg !197

else158:                                          ; preds = %then149
  br label %merge159, !dbg !197

merge159:                                         ; preds = %else158, %post.break
  %ifval160 = phi i64 [ 0, %post.break ], [ 0, %else158 ], !dbg !197
  br label %merge151, !dbg !197

post.break:                                       ; No predecessors!
  br label %merge159, !dbg !197
}

declare i64 @wire_max_source_bytes()

declare i64 @wire_response_ok(i64)

declare i64 @wire_response_size(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/worker/serve.vl", directory: ".")
!2 = distinct !DISubprogram(name: "worker_serve_ok", linkageName: "worker_serve_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 58, column: 54, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "worker_serve_error_msg", linkageName: "worker_serve_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 59, column: 63, scope: !10)
!12 = distinct !DISubprogram(name: "worker_serve_requests_handled", linkageName: "worker_serve_requests_handled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 60, column: 67, scope: !12)
!14 = distinct !DISubprogram(name: "worker_serve_cache_hits", linkageName: "worker_serve_cache_hits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 61, column: 61, scope: !14)
!16 = distinct !DISubprogram(name: "worker_serve_cache_misses", linkageName: "worker_serve_cache_misses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 62, column: 63, scope: !16)
!18 = distinct !DISubprogram(name: "serve_handle_response", linkageName: "serve_handle_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 76, column: 68, scope: !18)
!20 = distinct !DISubprogram(name: "serve_handle_cache_hit", linkageName: "serve_handle_cache_hit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 77, column: 61, scope: !20)
!22 = distinct !DISubprogram(name: "serve_handle_op", linkageName: "serve_handle_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 78, column: 56, scope: !22)
!24 = distinct !DISubprogram(name: "scat2", linkageName: "scat2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 82, column: 41, scope: !24)
!26 = distinct !DISubprogram(name: "scat3", linkageName: "scat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 84, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "serve_msg_is_too_large", linkageName: "serve_msg_is_too_large", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30}
!30 = !DILocalVariable(name: "prefix", scope: !28, file: !1, line: 90, type: !31)
!31 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!32 = !DILocation(line: 90, column: 5, scope: !28)
!33 = !DILocation(line: 90, scope: !28)
!34 = !DILocation(line: 91, column: 35, scope: !28)
!35 = !DILocation(line: 92, column: 5, scope: !28)
!36 = distinct !DISubprogram(name: "serve_handle_buffer", linkageName: "serve_handle_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55}
!38 = !DILocalVariable(name: "parsed", scope: !36, file: !1, line: 117, type: !31)
!39 = !DILocalVariable(name: "req", scope: !36, file: !1, line: 125, type: !31)
!40 = !DILocalVariable(name: "op", scope: !36, file: !1, line: 126, type: !31)
!41 = !DILocalVariable(name: "ck", scope: !36, file: !1, line: 146, type: !31)
!42 = !DILocalVariable(name: "lk", scope: !36, file: !1, line: 147, type: !31)
!43 = !DILocalVariable(name: "seq_str", scope: !36, file: !1, line: 157, type: !31)
!44 = !DILocalVariable(name: "req_dir", scope: !36, file: !1, line: 158, type: !31)
!45 = !DILocalVariable(name: "mk", scope: !36, file: !1, line: 159, type: !31)
!46 = !DILocalVariable(name: "src_basename", scope: !36, file: !1, line: 168, type: !31)
!47 = !DILocalVariable(name: "src_path", scope: !36, file: !1, line: 169, type: !31)
!48 = !DILocalVariable(name: "out_ll_path", scope: !36, file: !1, line: 170, type: !31)
!49 = !DILocalVariable(name: "wr", scope: !36, file: !1, line: 172, type: !31)
!50 = !DILocalVariable(name: "argv", scope: !36, file: !1, line: 181, type: !31)
!51 = !DILocalVariable(name: "pid", scope: !36, file: !1, line: 187, type: !31)
!52 = !DILocalVariable(name: "status", scope: !36, file: !1, line: 202, type: !31)
!53 = !DILocalVariable(name: "rd", scope: !36, file: !1, line: 211, type: !31)
!54 = !DILocalVariable(name: "body", scope: !36, file: !1, line: 220, type: !31)
!55 = !DILocalVariable(name: "ck2", scope: !36, file: !1, line: 226, type: !31)
!56 = !DILocation(line: 117, column: 5, scope: !36)
!57 = !DILocation(line: 117, scope: !36)
!58 = !DILocation(line: 119, column: 9, scope: !36)
!59 = !DILocation(line: 125, column: 5, scope: !36)
!60 = !DILocation(line: 125, scope: !36)
!61 = !DILocation(line: 126, column: 5, scope: !36)
!62 = !DILocation(line: 126, scope: !36)
!63 = !DILocation(line: 128, column: 9, scope: !36)
!64 = !DILocation(line: 135, column: 9, scope: !36)
!65 = !DILocation(line: 146, column: 9, scope: !36)
!66 = !DILocation(line: 146, scope: !36)
!67 = !DILocation(line: 147, column: 9, scope: !36)
!68 = !DILocation(line: 147, scope: !36)
!69 = !DILocation(line: 149, column: 13, scope: !36)
!70 = !DILocation(line: 157, column: 5, scope: !36)
!71 = !DILocation(line: 157, scope: !36)
!72 = !DILocation(line: 158, column: 5, scope: !36)
!73 = !DILocation(line: 158, scope: !36)
!74 = !DILocation(line: 159, column: 5, scope: !36)
!75 = !DILocation(line: 159, scope: !36)
!76 = !DILocation(line: 161, column: 9, scope: !36)
!77 = !DILocation(line: 168, column: 5, scope: !36)
!78 = !DILocation(line: 168, scope: !36)
!79 = !DILocation(line: 169, column: 5, scope: !36)
!80 = !DILocation(line: 169, scope: !36)
!81 = !DILocation(line: 170, column: 5, scope: !36)
!82 = !DILocation(line: 170, scope: !36)
!83 = !DILocation(line: 172, column: 5, scope: !36)
!84 = !DILocation(line: 172, scope: !36)
!85 = !DILocation(line: 174, column: 9, scope: !36)
!86 = !DILocation(line: 181, column: 5, scope: !36)
!87 = !DILocation(line: 181, scope: !36)
!88 = !DILocation(line: 187, column: 5, scope: !36)
!89 = !{!90, !90, i64 0}
!90 = !{!"vela_ptr", !8, i64 0}
!91 = !DILocation(line: 187, scope: !36)
!92 = !DILocation(line: 196, column: 9, scope: !36)
!93 = !DILocation(line: 202, column: 5, scope: !36)
!94 = !DILocation(line: 202, scope: !36)
!95 = !DILocation(line: 190, column: 13, scope: !36)
!96 = !DILocation(line: 204, column: 9, scope: !36)
!97 = !DILocation(line: 211, column: 5, scope: !36)
!98 = !DILocation(line: 211, scope: !36)
!99 = !DILocation(line: 213, column: 9, scope: !36)
!100 = !DILocation(line: 220, column: 5, scope: !36)
!101 = !DILocation(line: 220, scope: !36)
!102 = !DILocation(line: 226, column: 9, scope: !36)
!103 = !DILocation(line: 226, scope: !36)
!104 = !DILocation(line: 230, column: 5, scope: !36)
!105 = distinct !DISubprogram(name: "serve_send_response", linkageName: "serve_send_response", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107}
!107 = !DILocalVariable(name: "wire_bytes", scope: !105, file: !1, line: 240, type: !31)
!108 = !DILocation(line: 240, column: 5, scope: !105)
!109 = !DILocation(line: 240, scope: !105)
!110 = distinct !DISubprogram(name: "serve_drain_request", linkageName: "serve_drain_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112, !113, !114, !115, !116, !117, !118, !119, !120, !121}
!112 = !DILocalVariable(name: "buf", scope: !110, file: !1, line: 248, type: !31)
!113 = !DILocalVariable(name: "have_headers", scope: !110, file: !1, line: 249, type: !31)
!114 = !DILocalVariable(name: "declared_total", scope: !110, file: !1, line: 250, type: !31)
!115 = !DILocalVariable(name: "loops", scope: !110, file: !1, line: 252, type: !31)
!116 = !DILocalVariable(name: "chunk", scope: !110, file: !1, line: 257, type: !31)
!117 = !DILocalVariable(name: "he", scope: !110, file: !1, line: 264, type: !31)
!118 = !DILocalVariable(name: "parsed", scope: !110, file: !1, line: 267, type: !31)
!119 = !DILocalVariable(name: "msg", scope: !110, file: !1, line: 274, type: !31)
!120 = !DILocalVariable(name: "req", scope: !110, file: !1, line: 276, type: !31)
!121 = !DILocalVariable(name: "declared_size", scope: !110, file: !1, line: 277, type: !31)
!122 = !DILocation(line: 248, column: 5, scope: !110)
!123 = !DILocation(line: 248, scope: !110)
!124 = !DILocation(line: 249, column: 5, scope: !110)
!125 = !DILocation(line: 249, scope: !110)
!126 = !DILocation(line: 250, column: 5, scope: !110)
!127 = !DILocation(line: 250, scope: !110)
!128 = !DILocation(line: 252, column: 5, scope: !110)
!129 = !DILocation(line: 252, scope: !110)
!130 = !DILocation(line: 253, column: 5, scope: !110)
!131 = !DILocation(line: 297, column: 5, scope: !110)
!132 = !DILocation(line: 255, column: 46, scope: !110)
!133 = !DILocation(line: 257, column: 9, scope: !110)
!134 = !DILocation(line: 257, scope: !110)
!135 = !DILocation(line: 260, column: 13, scope: !110)
!136 = !DILocation(line: 262, column: 13, scope: !110)
!137 = !DILocation(line: 264, column: 13, scope: !110)
!138 = !DILocation(line: 264, scope: !110)
!139 = !DILocation(line: 291, column: 21, scope: !110)
!140 = !DILocation(line: 295, column: 15, scope: !110)
!141 = !DILocation(line: 267, column: 17, scope: !110)
!142 = !DILocation(line: 267, scope: !110)
!143 = !DILocation(line: 272, column: 21, scope: !110)
!144 = !DILocation(line: 274, column: 17, scope: !110)
!145 = !DILocation(line: 274, scope: !110)
!146 = !DILocation(line: 276, column: 21, scope: !110)
!147 = !DILocation(line: 276, scope: !110)
!148 = !DILocation(line: 277, column: 21, scope: !110)
!149 = !DILocation(line: 277, scope: !110)
!150 = !DILocation(line: 284, column: 54, scope: !110)
!151 = !DILocation(line: 280, column: 25, scope: !110)
!152 = !DILocation(line: 282, column: 36, scope: !110)
!153 = !DILocation(line: 283, column: 34, scope: !110)
!154 = !DILocation(line: 289, column: 25, scope: !110)
!155 = distinct !DISubprogram(name: "worker_serve", linkageName: "worker_serve", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173}
!157 = !DILocalVariable(name: "mk", scope: !155, file: !1, line: 309, type: !31)
!158 = !DILocalVariable(name: "server_fd", scope: !155, file: !1, line: 320, type: !31)
!159 = !DILocalVariable(name: "seq", scope: !155, file: !1, line: 340, type: !31)
!160 = !DILocalVariable(name: "handled", scope: !155, file: !1, line: 341, type: !31)
!161 = !DILocalVariable(name: "cache_hits", scope: !155, file: !1, line: 342, type: !31)
!162 = !DILocalVariable(name: "cache_misses", scope: !155, file: !1, line: 343, type: !31)
!163 = !DILocalVariable(name: "accept_failures", scope: !155, file: !1, line: 344, type: !31)
!164 = !DILocalVariable(name: "max_bytes", scope: !155, file: !1, line: 345, type: !31)
!165 = !DILocalVariable(name: "cfd", scope: !155, file: !1, line: 348, type: !31)
!166 = !DILocalVariable(name: "buf", scope: !155, file: !1, line: 366, type: !31)
!167 = !DILocalVariable(name: "handle_result", scope: !155, file: !1, line: 373, type: !31)
!168 = !DILocalVariable(name: "resp", scope: !155, file: !1, line: 374, type: !31)
!169 = !DILocalVariable(name: "was_hit", scope: !155, file: !1, line: 375, type: !31)
!170 = !DILocalVariable(name: "handled_op", scope: !155, file: !1, line: 376, type: !31)
!171 = !DILocalVariable(name: "status", scope: !155, file: !1, line: 395, type: !31)
!172 = !DILocalVariable(name: "head", scope: !155, file: !1, line: 397, type: !31)
!173 = !DILocalVariable(name: "tail", scope: !155, file: !1, line: 398, type: !31)
!174 = !DILocation(line: 309, column: 5, scope: !155)
!175 = !DILocation(line: 309, scope: !155)
!176 = !DILocation(line: 311, column: 9, scope: !155)
!177 = !DILocation(line: 320, column: 5, scope: !155)
!178 = !DILocation(line: 320, scope: !155)
!179 = !DILocation(line: 322, column: 19, scope: !155)
!180 = !DILocation(line: 324, column: 19, scope: !155)
!181 = !DILocation(line: 327, column: 9, scope: !155)
!182 = !DILocation(line: 340, column: 5, scope: !155)
!183 = !DILocation(line: 340, scope: !155)
!184 = !DILocation(line: 341, column: 5, scope: !155)
!185 = !DILocation(line: 341, scope: !155)
!186 = !DILocation(line: 342, column: 5, scope: !155)
!187 = !DILocation(line: 342, scope: !155)
!188 = !DILocation(line: 343, column: 5, scope: !155)
!189 = !DILocation(line: 343, scope: !155)
!190 = !DILocation(line: 344, column: 5, scope: !155)
!191 = !DILocation(line: 344, scope: !155)
!192 = !DILocation(line: 345, column: 5, scope: !155)
!193 = !DILocation(line: 345, scope: !155)
!194 = !DILocation(line: 347, column: 5, scope: !155)
!195 = !DILocation(line: 348, column: 9, scope: !155)
!196 = !DILocation(line: 348, scope: !155)
!197 = !DILocation(line: 405, column: 42, scope: !155)
!198 = !DILocation(line: 410, column: 5, scope: !155)
!199 = !DILocation(line: 350, column: 29, scope: !155)
!200 = !DILocation(line: 362, column: 13, scope: !155)
!201 = !DILocation(line: 364, column: 25, scope: !155)
!202 = !DILocation(line: 366, column: 9, scope: !155)
!203 = !DILocation(line: 366, scope: !155)
!204 = !DILocation(line: 353, column: 17, scope: !155)
!205 = !DILocation(line: 370, column: 13, scope: !155)
!206 = !DILocation(line: 373, column: 9, scope: !155)
!207 = !DILocation(line: 373, scope: !155)
!208 = !DILocation(line: 374, column: 9, scope: !155)
!209 = !DILocation(line: 374, scope: !155)
!210 = !DILocation(line: 375, column: 9, scope: !155)
!211 = !DILocation(line: 375, scope: !155)
!212 = !DILocation(line: 376, column: 9, scope: !155)
!213 = !DILocation(line: 376, scope: !155)
!214 = !DILocation(line: 388, column: 38, scope: !155)
!215 = !DILocation(line: 385, column: 32, scope: !155)
!216 = !DILocation(line: 395, column: 13, scope: !155)
!217 = !DILocation(line: 395, scope: !155)
!218 = !DILocation(line: 398, column: 13, scope: !155)
!219 = !DILocation(line: 402, column: 13, scope: !155)
!220 = !DILocation(line: 403, column: 17, scope: !155)
!221 = !DILocation(line: 396, column: 53, scope: !155)
!222 = !DILocation(line: 397, column: 13, scope: !155)
!223 = !DILocation(line: 397, scope: !155)
!224 = !DILocation(line: 398, scope: !155)
