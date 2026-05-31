; ModuleID = 'bootstrap/stage2/src/tools/registry/serve.vl'
source_filename = "bootstrap/stage2/src/tools/registry/serve.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".json\00" }>
@.vstr.1 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"application/json\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".toml\00" }>
@.vstr.3 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"application/toml\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"text/plain\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".tar\00" }>
@.vstr.7 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"application/x-tar\00" }>
@.vstr.8 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"application/octet-stream\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"empty path\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"path must start with '/'\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"directory listing not supported\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"empty path segment (double slash)\00" }>
@.vstr.17 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"parent-directory segment not allowed\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"dotfile segment not allowed\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"resolved path escapes root\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"resolved path escapes root\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"resolved path escapes root\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"resolved path escapes root\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"resolved path escapes root\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"incomplete request\00" }>
@.vstr.36 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"incomplete request\00" }>
@.vstr.37 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"method not allowed:\00" }>
@.vstr.38 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"path too long:\00" }>
@.vstr.39 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"read failed: \00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"HEAD\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"incomplete request\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"registry: failed to bind port \00" }>
@.vstr.48 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"registry: listening on port \00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"registry: too many consecutive accept failures\00" }>
@.vstr.51 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"registry: req#\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.54 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" bytes)\00" }>
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer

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

declare i64 @fs_file_exists(i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

define i64 @RegistryServeResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @RegistryServeResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegistryServeResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @RegistryServeResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegistryServeResult.__field_get_requests_handled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %requests_handled = load i64, ptr %f.ptr, align 8
  ret i64 %requests_handled
}

define i64 @RegistryServeResult.__field_set_requests_handled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegistryServeResult.__field_get_bytes_served(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %bytes_served = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_served
}

define i64 @RegistryServeResult.__field_set_bytes_served(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @registry_serve_ok(i64 %0) !dbg !2 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %ok = load i64, ptr %field, align 8, !dbg !5
  ret i64 %ok, !dbg !5
}

define i64 @registry_serve_error_msg(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %r, align 8, !dbg !5
  %r1 = load i64, ptr %r, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %error_msg = load i64, ptr %field, align 8, !dbg !11
  ret i64 %error_msg, !dbg !11
}

define i64 @registry_serve_requests_handled(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %r, align 8, !dbg !11
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  %requests_handled = load i64, ptr %field, align 8, !dbg !13
  ret i64 %requests_handled, !dbg !13
}

define i64 @registry_serve_bytes_served(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  %bytes_served = load i64, ptr %field, align 8, !dbg !15
  ret i64 %bytes_served, !dbg !15
}

define internal i64 @rcat2(i64 %0, i64 %1) !dbg !16 {
entry:
  %a = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %a, align 8, !dbg !15
  %b = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %b, align 8, !dbg !15
  %a1 = load i64, ptr %a, align 8, !dbg !17, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !17, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !17
  ret i64 %call, !dbg !17
}

define internal i64 @rcat3(i64 %0, i64 %1, i64 %2) !dbg !18 {
entry:
  %a = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %a, align 8, !dbg !17
  %b = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %b, align 8, !dbg !17
  %c = alloca i64, align 8, !dbg !17
  store i64 %2, ptr %c, align 8, !dbg !17
  %a1 = load i64, ptr %a, align 8, !dbg !19, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !19, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !19
  %c3 = load i64, ptr %c, align 8, !dbg !19, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !19
  ret i64 %call4, !dbg !19
}

define internal i64 @registry_has_suffix(i64 %0, i64 %1) !dbg !20 {
entry:
  %s = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %s, align 8, !dbg !19
  %suf = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %suf, align 8, !dbg !19
  %s1 = load i64, ptr %s, align 8, !dbg !25, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !25
  %ns = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %ns, align 8, !dbg !25
    #dbg_declare(ptr %ns, !22, !DIExpression(), !26)
  %suf2 = load i64, ptr %suf, align 8, !dbg !27, !tbaa !6
  %call3 = call i64 @len(i64 %suf2), !dbg !27
  %nf = alloca i64, align 8, !dbg !27
  store i64 %call3, ptr %nf, align 8, !dbg !27
    #dbg_declare(ptr %nf, !24, !DIExpression(), !28)
  %eq = icmp eq i64 %call3, 0, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i64 1, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %lt = icmp slt i64 %call, %call3, !dbg !29
  %lt.i64 = zext i1 %lt to i64, !dbg !29
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !29
  br i1 %cond4, label %then5, label %else6, !dbg !29

then5:                                            ; preds = %merge
  ret i64 0, !dbg !30

else6:                                            ; preds = %merge
  br label %merge7, !dbg !30

merge7:                                           ; preds = %else6
  %s8 = load i64, ptr %s, align 8, !dbg !31, !tbaa !6
  %sub = sub i64 %call, %call3, !dbg !31
  %call9 = call i64 @slice(i64 %s8, i64 %sub, i64 %call), !dbg !31
  %suf10 = load i64, ptr %suf, align 8, !dbg !31, !tbaa !6
  %streq = call i64 @str_eq(i64 %call9, i64 %suf10), !dbg !31
  ret i64 %streq, !dbg !31
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @registry_content_type_for(i64 %0) !dbg !32 {
entry:
  %path = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %path, align 8, !dbg !31
  %path1 = load i64, ptr %path, align 8, !dbg !31, !tbaa !6
  %call = call i64 @registry_has_suffix(i64 %path1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !31
  %cond = trunc i64 %call to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !33, !tbaa !6
  %call3 = call i64 @registry_has_suffix(i64 %path2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !33
  %cond4 = trunc i64 %call3 to i1, !dbg !33
  br i1 %cond4, label %then5, label %else6, !dbg !33

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !34

else6:                                            ; preds = %merge
  br label %merge7, !dbg !34

merge7:                                           ; preds = %else6
  %path8 = load i64, ptr %path, align 8, !dbg !34, !tbaa !6
  %call9 = call i64 @registry_has_suffix(i64 %path8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !34
  %cond10 = trunc i64 %call9 to i1, !dbg !34
  br i1 %cond10, label %then11, label %else12, !dbg !34

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !35

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !35

merge13:                                          ; preds = %else12
  %path14 = load i64, ptr %path, align 8, !dbg !35, !tbaa !6
  %call15 = call i64 @registry_has_suffix(i64 %path14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !35
  %cond16 = trunc i64 %call15 to i1, !dbg !35
  br i1 %cond16, label %then17, label %else18, !dbg !35

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !36

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !36

merge19:                                          ; preds = %else18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !37
}

define i64 @PathSafeResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %ok = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %ok, !dbg !37
}

define i64 @PathSafeResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @PathSafeResult.__field_get_abs_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %abs_path = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %abs_path, !dbg !37
}

define i64 @PathSafeResult.__field_set_abs_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @PathSafeResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %error_msg, !dbg !37
}

define i64 @PathSafeResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define internal i64 @registry_path_safe(i64 %0, i64 %1) !dbg !38 {
entry:
  %url_path = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %url_path, align 8, !dbg !37
  %root = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %root, align 8, !dbg !37
  %url_path1 = load i64, ptr %url_path, align 8, !dbg !50, !tbaa !6
  %call = call i64 @len(i64 %url_path1), !dbg !50
  %n = alloca i64, align 8, !dbg !50
  store i64 %call, ptr %n, align 8, !dbg !50
    #dbg_declare(ptr %n, !40, !DIExpression(), !51)
  %lt = icmp slt i64 %call, 1, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 0, ptr %field, align 8, !dbg !52
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !52
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  ret i64 %struct.i64, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %url_path4 = load i64, ptr %url_path, align 8, !dbg !52, !tbaa !6
  %chr = call i64 @byte_at(i64 %url_path4, i64 0), !dbg !52
  %ne = icmp ne i64 %chr, 47, !dbg !52
  %ne.i64 = zext i1 %ne to i64, !dbg !52
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !52
  br i1 %cond5, label %then6, label %else7, !dbg !52

then6:                                            ; preds = %merge
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !53
  store i64 0, ptr %field10, align 8, !dbg !53
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !53
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct9, i32 0, i32 2, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !53
  %struct.i6413 = ptrtoint ptr %struct9 to i64, !dbg !53
  ret i64 %struct.i6413, !dbg !53

else7:                                            ; preds = %merge
  br label %merge8, !dbg !53

merge8:                                           ; preds = %else7
  %eq = icmp eq i64 %call, 1, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond14, label %then15, label %else16, !dbg !53

then15:                                           ; preds = %merge8
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !54
  store i64 0, ptr %field19, align 8, !dbg !54
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field20, align 8, !dbg !54
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 2, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !54
  %struct.i6422 = ptrtoint ptr %struct18 to i64, !dbg !54
  ret i64 %struct.i6422, !dbg !54

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !54

merge17:                                          ; preds = %else16
  %seg_start = alloca i64, align 8, !dbg !55
  store i64 1, ptr %seg_start, align 8, !dbg !55, !tbaa !6
    #dbg_declare(ptr %seg_start, !41, !DIExpression(), !56)
  %i = alloca i64, align 8, !dbg !57
  store i64 1, ptr %i, align 8, !dbg !57, !tbaa !6
    #dbg_declare(ptr %i, !42, !DIExpression(), !58)
  br label %while.cond, !dbg !59

while.cond:                                       ; preds = %merge47, %merge17
  %i23 = load i64, ptr %i, align 8, !dbg !59, !tbaa !6
  %le = icmp sle i64 %i23, %call, !dbg !59
  %le.i64 = zext i1 %le to i64, !dbg !59
  %cond24 = trunc i64 %le.i64 to i1, !dbg !59
  br i1 %cond24, label %while.body, label %while.end, !dbg !59

while.body:                                       ; preds = %while.cond
  %seg_end = alloca i64, align 8, !dbg !60
  %i25 = load i64, ptr %i, align 8, !dbg !60, !tbaa !6
  store i64 %i25, ptr %seg_end, align 8, !dbg !60, !tbaa !6
    #dbg_declare(ptr %seg_end, !43, !DIExpression(), !61)
  %at_terminator = alloca i64, align 8, !dbg !62
  store i64 0, ptr %at_terminator, align 8, !dbg !62, !tbaa !6
    #dbg_declare(ptr %at_terminator, !44, !DIExpression(), !63)
  %i26 = load i64, ptr %i, align 8, !dbg !62, !tbaa !6
  %eq27 = icmp eq i64 %i26, %call, !dbg !62
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !62
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !62
  br i1 %cond29, label %then30, label %else31, !dbg !62

while.end:                                        ; preds = %while.cond
  %url_path90 = load i64, ptr %url_path, align 8, !dbg !64, !tbaa !6
  %call91 = call i64 @slice(i64 %url_path90, i64 1, i64 %call), !dbg !64
  %rel = alloca i64, align 8, !dbg !64
  store i64 %call91, ptr %rel, align 8, !dbg !64
    #dbg_declare(ptr %rel, !47, !DIExpression(), !65)
  %root92 = load i64, ptr %root, align 8, !dbg !66, !tbaa !6
  %call93 = call i64 @fs_path_join(i64 %root92, i64 %call91), !dbg !66
  %abs = alloca i64, align 8, !dbg !66
  store i64 %call93, ptr %abs, align 8, !dbg !66
    #dbg_declare(ptr %abs, !48, !DIExpression(), !67)
  %root94 = load i64, ptr %root, align 8, !dbg !68, !tbaa !6
  %call95 = call i64 @len(i64 %root94), !dbg !68
  %root_n = alloca i64, align 8, !dbg !68
  store i64 %call95, ptr %root_n, align 8, !dbg !68
    #dbg_declare(ptr %root_n, !49, !DIExpression(), !69)
  %eq96 = icmp eq i64 %call95, 1, !dbg !68
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !68
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !68
  br i1 %cond98, label %then99, label %else100, !dbg !68

then30:                                           ; preds = %while.body
  store i64 1, ptr %at_terminator, align 8, !dbg !70, !tbaa !6
  br label %merge32, !dbg !70

else31:                                           ; preds = %while.body
  %url_path33 = load i64, ptr %url_path, align 8, !dbg !70, !tbaa !6
  %i34 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %chr35 = call i64 @byte_at(i64 %url_path33, i64 %i34), !dbg !70
  %eq36 = icmp eq i64 %chr35, 47, !dbg !70
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !70
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !70
  br i1 %cond38, label %then39, label %else40, !dbg !70

merge32:                                          ; preds = %merge41, %then30
  %ifval42 = phi i64 [ 1, %then30 ], [ %ifval, %merge41 ], !dbg !71
  %at_terminator43 = load i64, ptr %at_terminator, align 8, !dbg !71, !tbaa !6
  %cond44 = trunc i64 %at_terminator43 to i1, !dbg !71
  br i1 %cond44, label %then45, label %else46, !dbg !71

then39:                                           ; preds = %else31
  store i64 1, ptr %at_terminator, align 8, !dbg !71, !tbaa !6
  br label %merge41, !dbg !71

else40:                                           ; preds = %else31
  br label %merge41, !dbg !71

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ 1, %then39 ], [ 0, %else40 ], !dbg !71
  br label %merge32, !dbg !71

then45:                                           ; preds = %merge32
  %seg_end48 = load i64, ptr %seg_end, align 8, !dbg !72, !tbaa !6
  %seg_start49 = load i64, ptr %seg_start, align 8, !dbg !72, !tbaa !6
  %sub = sub i64 %seg_end48, %seg_start49, !dbg !72
  %seg_len = alloca i64, align 8, !dbg !72
  store i64 %sub, ptr %seg_len, align 8, !dbg !72
    #dbg_declare(ptr %seg_len, !45, !DIExpression(), !73)
  %eq50 = icmp eq i64 %sub, 0, !dbg !72
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !72
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !72
  br i1 %cond52, label %then53, label %else54, !dbg !72

else46:                                           ; preds = %merge32
  br label %merge47, !dbg !74

merge47:                                          ; preds = %else46, %merge80
  %ifval87 = phi i64 [ %add, %merge80 ], [ 0, %else46 ], !dbg !74
  %i88 = load i64, ptr %i, align 8, !dbg !75, !tbaa !6
  %add89 = add i64 %i88, 1, !dbg !75
  store i64 %add89, ptr %i, align 8, !dbg !75, !tbaa !6
  br label %while.cond, !dbg !75

then53:                                           ; preds = %then45
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %field57 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !76
  store i64 0, ptr %field57, align 8, !dbg !76
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field58, align 8, !dbg !76
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct56, i32 0, i32 2, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field59, align 8, !dbg !76
  %struct.i6460 = ptrtoint ptr %struct56 to i64, !dbg !76
  ret i64 %struct.i6460, !dbg !76

else54:                                           ; preds = %then45
  br label %merge55, !dbg !76

merge55:                                          ; preds = %else54
  %url_path61 = load i64, ptr %url_path, align 8, !dbg !77, !tbaa !6
  %seg_start62 = load i64, ptr %seg_start, align 8, !dbg !77, !tbaa !6
  %seg_end63 = load i64, ptr %seg_end, align 8, !dbg !77, !tbaa !6
  %call64 = call i64 @slice(i64 %url_path61, i64 %seg_start62, i64 %seg_end63), !dbg !77
  %seg = alloca i64, align 8, !dbg !77
  store i64 %call64, ptr %seg, align 8, !dbg !77
    #dbg_declare(ptr %seg, !46, !DIExpression(), !78)
  %streq = call i64 @str_eq(i64 %call64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !77
  %cond65 = trunc i64 %streq to i1, !dbg !77
  br i1 %cond65, label %then66, label %else67, !dbg !77

then66:                                           ; preds = %merge55
  %struct69 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct69, i32 0, i32 0, !dbg !79
  store i64 0, ptr %field70, align 8, !dbg !79
  %field71 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct69, i32 0, i32 1, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field71, align 8, !dbg !79
  %field72 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct69, i32 0, i32 2, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field72, align 8, !dbg !79
  %struct.i6473 = ptrtoint ptr %struct69 to i64, !dbg !79
  ret i64 %struct.i6473, !dbg !79

else67:                                           ; preds = %merge55
  br label %merge68, !dbg !79

merge68:                                          ; preds = %else67
  %chr74 = call i64 @byte_at(i64 %call64, i64 0), !dbg !79
  %eq75 = icmp eq i64 %chr74, 46, !dbg !79
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !79
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !79
  br i1 %cond77, label %then78, label %else79, !dbg !79

then78:                                           ; preds = %merge68
  %struct81 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field82 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct81, i32 0, i32 0, !dbg !80
  store i64 0, ptr %field82, align 8, !dbg !80
  %field83 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct81, i32 0, i32 1, !dbg !80
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field83, align 8, !dbg !80
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct81, i32 0, i32 2, !dbg !80
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field84, align 8, !dbg !80
  %struct.i6485 = ptrtoint ptr %struct81 to i64, !dbg !80
  ret i64 %struct.i6485, !dbg !80

else79:                                           ; preds = %merge68
  br label %merge80, !dbg !80

merge80:                                          ; preds = %else79
  %i86 = load i64, ptr %i, align 8, !dbg !74, !tbaa !6
  %add = add i64 %i86, 1, !dbg !74
  store i64 %add, ptr %seg_start, align 8, !dbg !74, !tbaa !6
  br label %merge47, !dbg !74

then99:                                           ; preds = %while.end
  %root102 = load i64, ptr %root, align 8, !dbg !68, !tbaa !6
  %streq103 = call i64 @str_eq(i64 %root102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !68
  %cond104 = trunc i64 %streq103 to i1, !dbg !68
  br i1 %cond104, label %then105, label %else106, !dbg !68

else100:                                          ; preds = %while.end
  br label %merge101, !dbg !81

merge101:                                         ; preds = %else100, %merge107
  %ifval137 = phi i64 [ 0, %merge107 ], [ 0, %else100 ], !dbg !81
  %call138 = call i64 @len(i64 %call93), !dbg !81
  %le139 = icmp sle i64 %call138, %call95, !dbg !81
  %le.i64140 = zext i1 %le139 to i64, !dbg !81
  %cond141 = trunc i64 %le.i64140 to i1, !dbg !81
  br i1 %cond141, label %then142, label %else143, !dbg !81

then105:                                          ; preds = %then99
  %call108 = call i64 @len(i64 %call93), !dbg !68
  %lt109 = icmp slt i64 %call108, 1, !dbg !68
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !68
  %cond111 = trunc i64 %lt.i64110 to i1, !dbg !68
  br i1 %cond111, label %then112, label %else113, !dbg !68

else106:                                          ; preds = %then99
  br label %merge107, !dbg !81

merge107:                                         ; preds = %else106
  br label %merge101, !dbg !81

then112:                                          ; preds = %then105
  %struct115 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %field116 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct115, i32 0, i32 0, !dbg !82
  store i64 0, ptr %field116, align 8, !dbg !82
  %field117 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct115, i32 0, i32 1, !dbg !82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field117, align 8, !dbg !82
  %field118 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct115, i32 0, i32 2, !dbg !82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field118, align 8, !dbg !82
  %struct.i64119 = ptrtoint ptr %struct115 to i64, !dbg !82
  ret i64 %struct.i64119, !dbg !82

else113:                                          ; preds = %then105
  br label %merge114, !dbg !82

merge114:                                         ; preds = %else113
  %chr120 = call i64 @byte_at(i64 %call93, i64 0), !dbg !82
  %ne121 = icmp ne i64 %chr120, 47, !dbg !82
  %ne.i64122 = zext i1 %ne121 to i64, !dbg !82
  %cond123 = trunc i64 %ne.i64122 to i1, !dbg !82
  br i1 %cond123, label %then124, label %else125, !dbg !82

then124:                                          ; preds = %merge114
  %struct127 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field128 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct127, i32 0, i32 0, !dbg !83
  store i64 0, ptr %field128, align 8, !dbg !83
  %field129 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct127, i32 0, i32 1, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field129, align 8, !dbg !83
  %field130 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct127, i32 0, i32 2, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field130, align 8, !dbg !83
  %struct.i64131 = ptrtoint ptr %struct127 to i64, !dbg !83
  ret i64 %struct.i64131, !dbg !83

else125:                                          ; preds = %merge114
  br label %merge126, !dbg !83

merge126:                                         ; preds = %else125
  %struct132 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %field133 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 0, !dbg !81
  store i64 1, ptr %field133, align 8, !dbg !81
  %field134 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 1, !dbg !81
  store i64 %call93, ptr %field134, align 8, !dbg !81
  %field135 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct132, i32 0, i32 2, !dbg !81
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field135, align 8, !dbg !81
  %struct.i64136 = ptrtoint ptr %struct132 to i64, !dbg !81
  ret i64 %struct.i64136, !dbg !81

then142:                                          ; preds = %merge101
  %struct145 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field146 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct145, i32 0, i32 0, !dbg !84
  store i64 0, ptr %field146, align 8, !dbg !84
  %field147 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct145, i32 0, i32 1, !dbg !84
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field147, align 8, !dbg !84
  %field148 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct145, i32 0, i32 2, !dbg !84
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field148, align 8, !dbg !84
  %struct.i64149 = ptrtoint ptr %struct145 to i64, !dbg !84
  ret i64 %struct.i64149, !dbg !84

else143:                                          ; preds = %merge101
  br label %merge144, !dbg !84

merge144:                                         ; preds = %else143
  %call150 = call i64 @slice(i64 %call93, i64 0, i64 %call95), !dbg !84
  %root151 = load i64, ptr %root, align 8, !dbg !84, !tbaa !6
  %streq152 = call i64 @str_eq(i64 %call150, i64 %root151), !dbg !84
  %strne.cmp = icmp eq i64 %streq152, 0, !dbg !84
  %strne = zext i1 %strne.cmp to i64, !dbg !84
  %cond153 = trunc i64 %strne to i1, !dbg !84
  br i1 %cond153, label %then154, label %else155, !dbg !84

then154:                                          ; preds = %merge144
  %struct157 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field158 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct157, i32 0, i32 0, !dbg !85
  store i64 0, ptr %field158, align 8, !dbg !85
  %field159 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct157, i32 0, i32 1, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field159, align 8, !dbg !85
  %field160 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct157, i32 0, i32 2, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field160, align 8, !dbg !85
  %struct.i64161 = ptrtoint ptr %struct157 to i64, !dbg !85
  ret i64 %struct.i64161, !dbg !85

else155:                                          ; preds = %merge144
  br label %merge156, !dbg !85

merge156:                                         ; preds = %else155
  %chr162 = call i64 @byte_at(i64 %call93, i64 %call95), !dbg !85
  %ne163 = icmp ne i64 %chr162, 47, !dbg !85
  %ne.i64164 = zext i1 %ne163 to i64, !dbg !85
  %cond165 = trunc i64 %ne.i64164 to i1, !dbg !85
  br i1 %cond165, label %then166, label %else167, !dbg !85

then166:                                          ; preds = %merge156
  %struct169 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !86
  %field170 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct169, i32 0, i32 0, !dbg !86
  store i64 0, ptr %field170, align 8, !dbg !86
  %field171 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct169, i32 0, i32 1, !dbg !86
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field171, align 8, !dbg !86
  %field172 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct169, i32 0, i32 2, !dbg !86
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %field172, align 8, !dbg !86
  %struct.i64173 = ptrtoint ptr %struct169 to i64, !dbg !86
  ret i64 %struct.i64173, !dbg !86

else167:                                          ; preds = %merge156
  br label %merge168, !dbg !86

merge168:                                         ; preds = %else167
  %struct174 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !87
  %field175 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct174, i32 0, i32 0, !dbg !87
  store i64 1, ptr %field175, align 8, !dbg !87
  %field176 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct174, i32 0, i32 1, !dbg !87
  store i64 %call93, ptr %field176, align 8, !dbg !87
  %field177 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct174, i32 0, i32 2, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field177, align 8, !dbg !87
  %struct.i64178 = ptrtoint ptr %struct174 to i64, !dbg !87
  ret i64 %struct.i64178, !dbg !87
}

declare noalias ptr @malloc(i32)

declare i64 @byte_at(i64, i64)

define internal i64 @registry_normalize_root(i64 %0) !dbg !88 {
entry:
  %root = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %root, align 8, !dbg !87
  %r = alloca i64, align 8, !dbg !91
  %root1 = load i64, ptr %root, align 8, !dbg !91, !tbaa !6
  store i64 %root1, ptr %r, align 8, !dbg !91, !tbaa !6
    #dbg_declare(ptr %r, !90, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %merge, %entry
  %r2 = load i64, ptr %r, align 8, !dbg !93, !tbaa !6
  %call = call i64 @len(i64 %r2), !dbg !93
  %gt = icmp sgt i64 %call, 1, !dbg !93
  %gt.i64 = zext i1 %gt to i64, !dbg !93
  %cond = trunc i64 %gt.i64 to i1, !dbg !93
  br i1 %cond, label %while.body, label %while.end, !dbg !93

while.body:                                       ; preds = %while.cond
  %r3 = load i64, ptr %r, align 8, !dbg !93, !tbaa !6
  %r4 = load i64, ptr %r, align 8, !dbg !93, !tbaa !6
  %call5 = call i64 @len(i64 %r4), !dbg !93
  %sub = sub i64 %call5, 1, !dbg !93
  %chr = call i64 @byte_at(i64 %r3, i64 %sub), !dbg !93
  %ne = icmp ne i64 %chr, 47, !dbg !93
  %ne.i64 = zext i1 %ne to i64, !dbg !93
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !93
  br i1 %cond6, label %then, label %else, !dbg !93

while.end:                                        ; preds = %then, %while.cond
  %r12 = load i64, ptr %r, align 8, !dbg !94, !tbaa !6
  ret i64 %r12, !dbg !94

then:                                             ; preds = %while.body
  br label %while.end, !dbg !95

else:                                             ; preds = %while.body
  br label %merge, !dbg !95

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !95
  %r7 = load i64, ptr %r, align 8, !dbg !96, !tbaa !6
  %r8 = load i64, ptr %r, align 8, !dbg !96, !tbaa !6
  %call9 = call i64 @len(i64 %r8), !dbg !96
  %sub10 = sub i64 %call9, 1, !dbg !96
  %call11 = call i64 @slice(i64 %r7, i64 0, i64 %sub10), !dbg !96
  store i64 %call11, ptr %r, align 8, !dbg !96, !tbaa !6
  br label %while.cond, !dbg !96

post.break:                                       ; No predecessors!
  br label %merge, !dbg !95
}

define i64 @registry_handle_buffer(i64 %0, i64 %1) !dbg !97 {
entry:
  %buf_in = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %buf_in, align 8, !dbg !94
  %root_in = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %root_in, align 8, !dbg !94
  %root_in1 = load i64, ptr %root_in, align 8, !dbg !112, !tbaa !6
  %call = call i64 @registry_normalize_root(i64 %root_in1), !dbg !112
  %root = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %root, align 8, !dbg !112
    #dbg_declare(ptr %root, !99, !DIExpression(), !113)
  %buf_in2 = load i64, ptr %buf_in, align 8, !dbg !114, !tbaa !6
  %buf = alloca i64, align 8, !dbg !114
  store i64 %buf_in2, ptr %buf, align 8, !dbg !114
    #dbg_declare(ptr %buf, !100, !DIExpression(), !115)
  %call3 = call i64 @rwire_parse_request(i64 %buf_in2), !dbg !116
  %parsed = alloca i64, align 8, !dbg !116
  store i64 %call3, ptr %parsed, align 8, !dbg !116
    #dbg_declare(ptr %parsed, !101, !DIExpression(), !117)
  %call4 = call i64 @rwire_parse_ok(i64 %call3), !dbg !116
  %not.cmp = icmp eq i64 %call4, 0, !dbg !116
  %not = zext i1 %not.cmp to i64, !dbg !116
  %cond = trunc i64 %not to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %entry
  %call5 = call i64 @rwire_parse_error_msg(i64 %call3), !dbg !118
  %msg = alloca i64, align 8, !dbg !118
  store i64 %call5, ptr %msg, align 8, !dbg !118
    #dbg_declare(ptr %msg, !102, !DIExpression(), !119)
  %streq = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !118
  %cond6 = trunc i64 %streq to i1, !dbg !118
  br i1 %cond6, label %then7, label %else8, !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %call39 = call i64 @rwire_parse_request_get(i64 %call3), !dbg !121
  %req = alloca i64, align 8, !dbg !121
  store i64 %call39, ptr %req, align 8, !dbg !121
    #dbg_declare(ptr %req, !103, !DIExpression(), !122)
  %call40 = call i64 @rwire_request_method(i64 %call39), !dbg !123
  %method = alloca i64, align 8, !dbg !123
  store i64 %call40, ptr %method, align 8, !dbg !123
    #dbg_declare(ptr %method, !104, !DIExpression(), !124)
  %call41 = call i64 @rwire_request_path(i64 %call39), !dbg !125
  %url_path = alloca i64, align 8, !dbg !125
  store i64 %call41, ptr %url_path, align 8, !dbg !125
    #dbg_declare(ptr %url_path, !105, !DIExpression(), !126)
  %call42 = call i64 @registry_path_safe(i64 %call41, i64 %call), !dbg !127
  %safe = alloca i64, align 8, !dbg !127
  store i64 %call42, ptr %safe, align 8, !dbg !127
    #dbg_declare(ptr %safe, !106, !DIExpression(), !128)
  %s.ptr = inttoptr i64 %call42 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !127
  %ok = load i64, ptr %field, align 8, !dbg !127
  %not.cmp43 = icmp eq i64 %ok, 0, !dbg !127
  %not44 = zext i1 %not.cmp43 to i64, !dbg !127
  %cond45 = trunc i64 %not44 to i1, !dbg !127
  br i1 %cond45, label %then46, label %else47, !dbg !127

then7:                                            ; preds = %then
  %call10 = call i64 @rwire_status_400(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !129
  ret i64 %call10, !dbg !129

else8:                                            ; preds = %then
  br label %merge9, !dbg !129

merge9:                                           ; preds = %else8
  %call11 = call i64 @len(i64 %call5), !dbg !129
  %ge = icmp sge i64 %call11, 19, !dbg !129
  %ge.i64 = zext i1 %ge to i64, !dbg !129
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !129
  br i1 %cond12, label %then13, label %else14, !dbg !129

then13:                                           ; preds = %merge9
  %call16 = call i64 @slice(i64 %call5, i64 0, i64 19), !dbg !129
  %streq17 = call i64 @str_eq(i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !129
  %cond18 = trunc i64 %streq17 to i1, !dbg !129
  br i1 %cond18, label %then19, label %else20, !dbg !129

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !130

merge15:                                          ; preds = %else14, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else14 ], !dbg !130
  %call23 = call i64 @len(i64 %call5), !dbg !130
  %ge24 = icmp sge i64 %call23, 14, !dbg !130
  %ge.i6425 = zext i1 %ge24 to i64, !dbg !130
  %cond26 = trunc i64 %ge.i6425 to i1, !dbg !130
  br i1 %cond26, label %then27, label %else28, !dbg !130

then19:                                           ; preds = %then13
  %call22 = call i64 @rwire_status_405(), !dbg !130
  ret i64 %call22, !dbg !130

else20:                                           ; preds = %then13
  br label %merge21, !dbg !130

merge21:                                          ; preds = %else20
  br label %merge15, !dbg !130

then27:                                           ; preds = %merge15
  %call30 = call i64 @slice(i64 %call5, i64 0, i64 14), !dbg !130
  %streq31 = call i64 @str_eq(i64 %call30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !130
  %cond32 = trunc i64 %streq31 to i1, !dbg !130
  br i1 %cond32, label %then33, label %else34, !dbg !130

else28:                                           ; preds = %merge15
  br label %merge29, !dbg !131

merge29:                                          ; preds = %else28, %merge35
  %ifval37 = phi i64 [ 0, %merge35 ], [ 0, %else28 ], !dbg !131
  %call38 = call i64 @rwire_status_400(i64 %call5), !dbg !120
  ret i64 %call38, !dbg !120

then33:                                           ; preds = %then27
  %call36 = call i64 @rwire_status_414(), !dbg !131
  ret i64 %call36, !dbg !131

else34:                                           ; preds = %then27
  br label %merge35, !dbg !131

merge35:                                          ; preds = %else34
  br label %merge29, !dbg !131

then46:                                           ; preds = %merge
  %s.ptr49 = inttoptr i64 %call42 to ptr, !dbg !132
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !132
  %error_msg = load i64, ptr %field50, align 8, !dbg !132
  %call51 = call i64 @rwire_status_400(i64 %error_msg), !dbg !132
  ret i64 %call51, !dbg !132

else47:                                           ; preds = %merge
  br label %merge48, !dbg !132

merge48:                                          ; preds = %else47
  %s.ptr52 = inttoptr i64 %call42 to ptr, !dbg !133
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !133
  %abs_path = load i64, ptr %field53, align 8, !dbg !133
  %abs = alloca i64, align 8, !dbg !133
  store i64 %abs_path, ptr %abs, align 8, !dbg !133
    #dbg_declare(ptr %abs, !107, !DIExpression(), !134)
  %call54 = call i64 @fs_file_exists(i64 %abs_path), !dbg !133
  %not.cmp55 = icmp eq i64 %call54, 0, !dbg !133
  %not56 = zext i1 %not.cmp55 to i64, !dbg !133
  %cond57 = trunc i64 %not56 to i1, !dbg !133
  br i1 %cond57, label %then58, label %else59, !dbg !133

then58:                                           ; preds = %merge48
  %call61 = call i64 @rwire_status_404(i64 %call41), !dbg !135
  ret i64 %call61, !dbg !135

else59:                                           ; preds = %merge48
  br label %merge60, !dbg !135

merge60:                                          ; preds = %else59
  %call62 = call i64 @fs_read_file(i64 %abs_path), !dbg !136
  %rd = alloca i64, align 8, !dbg !136
  store i64 %call62, ptr %rd, align 8, !dbg !136
    #dbg_declare(ptr %rd, !108, !DIExpression(), !137)
  %call63 = call i64 @fs_read_ok(i64 %call62), !dbg !136
  %not.cmp64 = icmp eq i64 %call63, 0, !dbg !136
  %not65 = zext i1 %not.cmp64 to i64, !dbg !136
  %cond66 = trunc i64 %not65 to i1, !dbg !136
  br i1 %cond66, label %then67, label %else68, !dbg !136

then67:                                           ; preds = %merge60
  %call70 = call i64 @rcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %call41), !dbg !138
  %call71 = call i64 @rwire_status_500(i64 %call70), !dbg !138
  ret i64 %call71, !dbg !138

else68:                                           ; preds = %merge60
  br label %merge69, !dbg !138

merge69:                                          ; preds = %else68
  %call72 = call i64 @fs_read_contents(i64 %call62), !dbg !139
  %body = alloca i64, align 8, !dbg !139
  store i64 %call72, ptr %body, align 8, !dbg !139
    #dbg_declare(ptr %body, !109, !DIExpression(), !140)
  %call73 = call i64 @len(i64 %call72), !dbg !141
  %body_len = alloca i64, align 8, !dbg !141
  store i64 %call73, ptr %body_len, align 8, !dbg !141
    #dbg_declare(ptr %body_len, !110, !DIExpression(), !142)
  %call74 = call i64 @registry_content_type_for(i64 %call41), !dbg !143
  %ct = alloca i64, align 8, !dbg !143
  store i64 %call74, ptr %ct, align 8, !dbg !143
    #dbg_declare(ptr %ct, !111, !DIExpression(), !144)
  %streq75 = call i64 @str_eq(i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !143
  %cond76 = trunc i64 %streq75 to i1, !dbg !143
  br i1 %cond76, label %then77, label %else78, !dbg !143

then77:                                           ; preds = %merge69
  %call80 = call i64 @rwire_encode_response_with_length(i64 200, i64 %call74, i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !145
  ret i64 %call80, !dbg !145

else78:                                           ; preds = %merge69
  br label %merge79, !dbg !145

merge79:                                          ; preds = %else78
  %call81 = call i64 @rwire_encode_response_with_length(i64 200, i64 %call74, i64 %call73, i64 %call72), !dbg !146
  ret i64 %call81, !dbg !146
}

declare i64 @rwire_parse_request(i64)

declare i64 @rwire_parse_ok(i64)

declare i64 @rwire_parse_error_msg(i64)

declare i64 @rwire_status_400(i64)

declare i64 @rwire_status_405()

declare i64 @rwire_status_414()

declare i64 @rwire_parse_request_get(i64)

declare i64 @rwire_request_method(i64)

declare i64 @rwire_request_path(i64)

declare i64 @rwire_status_404(i64)

declare i64 @rwire_status_500(i64)

declare i64 @rwire_encode_response_with_length(i64, i64, i64, i64)

define internal i64 @registry_drain_request(i64 %0, i64 %1) !dbg !147 {
entry:
  %cfd = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %cfd, align 8, !dbg !146
  %max_header_bytes = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %max_header_bytes, align 8, !dbg !146
  %buf = alloca i64, align 8, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %buf, align 8, !dbg !154, !tbaa !6
    #dbg_declare(ptr %buf, !149, !DIExpression(), !155)
  %loops = alloca i64, align 8, !dbg !156
  store i64 0, ptr %loops, align 8, !dbg !156, !tbaa !6
    #dbg_declare(ptr %loops, !150, !DIExpression(), !157)
  br label %while.cond, !dbg !158

while.cond:                                       ; preds = %merge25, %entry
  %loops1 = load i64, ptr %loops, align 8, !dbg !158, !tbaa !6
  %lt = icmp slt i64 %loops1, 65536, !dbg !158
  %lt.i64 = zext i1 %lt to i64, !dbg !158
  %cond = trunc i64 %lt.i64 to i1, !dbg !158
  br i1 %cond, label %while.body, label %while.end, !dbg !158

while.body:                                       ; preds = %while.cond
  %buf2 = load i64, ptr %buf, align 8, !dbg !158, !tbaa !6
  %call = call i64 @len(i64 %buf2), !dbg !158
  %max_header_bytes3 = load i64, ptr %max_header_bytes, align 8, !dbg !158, !tbaa !6
  %gt = icmp sgt i64 %call, %max_header_bytes3, !dbg !158
  %gt.i64 = zext i1 %gt to i64, !dbg !158
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !158
  br i1 %cond4, label %then, label %else, !dbg !158

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !159

then:                                             ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !160

else:                                             ; preds = %while.body
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %buf5 = load i64, ptr %buf, align 8, !dbg !161, !tbaa !6
  %call6 = call i64 @rwire_parse_request(i64 %buf5), !dbg !161
  %probe = alloca i64, align 8, !dbg !161
  store i64 %call6, ptr %probe, align 8, !dbg !161
    #dbg_declare(ptr %probe, !151, !DIExpression(), !162)
  %call7 = call i64 @rwire_parse_ok(i64 %call6), !dbg !161
  %cond8 = trunc i64 %call7 to i1, !dbg !161
  br i1 %cond8, label %then9, label %else10, !dbg !161

then9:                                            ; preds = %merge
  %buf12 = load i64, ptr %buf, align 8, !dbg !163, !tbaa !6
  ret i64 %buf12, !dbg !163

else10:                                           ; preds = %merge
  br label %merge11, !dbg !163

merge11:                                          ; preds = %else10
  %call13 = call i64 @rwire_parse_error_msg(i64 %call6), !dbg !164
  %msg = alloca i64, align 8, !dbg !164
  store i64 %call13, ptr %msg, align 8, !dbg !164
    #dbg_declare(ptr %msg, !152, !DIExpression(), !165)
  %streq = call i64 @str_eq(i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !164
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !164
  %strne = zext i1 %strne.cmp to i64, !dbg !164
  %cond14 = trunc i64 %strne to i1, !dbg !164
  br i1 %cond14, label %then15, label %else16, !dbg !164

then15:                                           ; preds = %merge11
  %buf18 = load i64, ptr %buf, align 8, !dbg !166, !tbaa !6
  ret i64 %buf18, !dbg !166

else16:                                           ; preds = %merge11
  br label %merge17, !dbg !166

merge17:                                          ; preds = %else16
  %cfd19 = load i64, ptr %cfd, align 8, !dbg !167, !tbaa !6
  %call20 = call i64 @tcp_recv_str(i64 %cfd19, i64 4096), !dbg !167
  %chunk = alloca i64, align 8, !dbg !167
  store i64 %call20, ptr %chunk, align 8, !dbg !167
    #dbg_declare(ptr %chunk, !153, !DIExpression(), !168)
  %call21 = call i64 @len(i64 %call20), !dbg !167
  %eq = icmp eq i64 %call21, 0, !dbg !167
  %eq.i64 = zext i1 %eq to i64, !dbg !167
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !167
  br i1 %cond22, label %then23, label %else24, !dbg !167

then23:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !169

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !169

merge25:                                          ; preds = %else24
  %buf26 = load i64, ptr %buf, align 8, !dbg !170, !tbaa !6
  %call27 = call i64 @rcat2(i64 %buf26, i64 %call20), !dbg !170
  store i64 %call27, ptr %buf, align 8, !dbg !170, !tbaa !6
  %loops28 = load i64, ptr %loops, align 8, !dbg !171, !tbaa !6
  %add = add i64 %loops28, 1, !dbg !171
  store i64 %add, ptr %loops, align 8, !dbg !171, !tbaa !6
  br label %while.cond, !dbg !171
}

define i64 @registry_serve(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !172 {
entry:
  %port = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %port, align 8, !dbg !159
  %root = alloca i64, align 8, !dbg !159
  store i64 %1, ptr %root, align 8, !dbg !159
  %max_requests = alloca i64, align 8, !dbg !159
  store i64 %2, ptr %max_requests, align 8, !dbg !159
  %bind_loopback_only = alloca i64, align 8, !dbg !159
  store i64 %3, ptr %bind_loopback_only, align 8, !dbg !159
  %verbose = alloca i64, align 8, !dbg !159
  store i64 %4, ptr %verbose, align 8, !dbg !159
  %server_fd = alloca i64, align 8, !dbg !184
  store i64 0, ptr %server_fd, align 8, !dbg !184, !tbaa !6
    #dbg_declare(ptr %server_fd, !174, !DIExpression(), !185)
  %bind_loopback_only1 = load i64, ptr %bind_loopback_only, align 8, !dbg !184, !tbaa !6
  %cond = trunc i64 %bind_loopback_only1 to i1, !dbg !184
  br i1 %cond, label %then, label %else, !dbg !184

then:                                             ; preds = %entry
  %port2 = load i64, ptr %port, align 8, !dbg !186, !tbaa !6
  %call = call i64 @tcp_listen_loopback(i64 %port2), !dbg !186
  store i64 %call, ptr %server_fd, align 8, !dbg !186, !tbaa !6
  br label %merge, !dbg !186

else:                                             ; preds = %entry
  %port3 = load i64, ptr %port, align 8, !dbg !187, !tbaa !6
  %call4 = call i64 @tcp_listen_any(i64 %port3), !dbg !187
  store i64 %call4, ptr %server_fd, align 8, !dbg !187, !tbaa !6
  br label %merge, !dbg !187

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ %call4, %else ], !dbg !187
  %server_fd5 = load i64, ptr %server_fd, align 8, !dbg !187, !tbaa !6
  %le = icmp sle i64 %server_fd5, 0, !dbg !187
  %le.i64 = zext i1 %le to i64, !dbg !187
  %cond6 = trunc i64 %le.i64 to i1, !dbg !187
  br i1 %cond6, label %then7, label %else8, !dbg !187

then7:                                            ; preds = %merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !188
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !188
  store i64 0, ptr %field, align 8, !dbg !188
  %port10 = load i64, ptr %port, align 8, !dbg !188, !tbaa !6
  %call11 = call i64 @__vela_i64_to_string(i64 %port10), !dbg !188
  %call12 = call i64 @rcat2(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %call11), !dbg !188
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !188
  store i64 %call12, ptr %field13, align 8, !dbg !188
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !188
  store i64 0, ptr %field14, align 8, !dbg !188
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !188
  store i64 0, ptr %field15, align 8, !dbg !188
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !188
  ret i64 %struct.i64, !dbg !188

else8:                                            ; preds = %merge
  br label %merge9, !dbg !188

merge9:                                           ; preds = %else8
  %verbose16 = load i64, ptr %verbose, align 8, !dbg !188, !tbaa !6
  %cond17 = trunc i64 %verbose16 to i1, !dbg !188
  br i1 %cond17, label %then18, label %else19, !dbg !188

then18:                                           ; preds = %merge9
  %port21 = load i64, ptr %port, align 8, !dbg !188, !tbaa !6
  %call22 = call i64 @__vela_i64_to_string(i64 %port21), !dbg !188
  %call23 = call i64 @rcat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %call22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !188
  %call24 = call i64 @eprintln(i64 %call23), !dbg !188
  br label %merge20, !dbg !188

else19:                                           ; preds = %merge9
  br label %merge20, !dbg !188

merge20:                                          ; preds = %else19, %then18
  %ifval25 = phi i64 [ %call24, %then18 ], [ 0, %else19 ], !dbg !188
  %handled = alloca i64, align 8, !dbg !189
  store i64 0, ptr %handled, align 8, !dbg !189, !tbaa !6
    #dbg_declare(ptr %handled, !175, !DIExpression(), !190)
  %bytes_served = alloca i64, align 8, !dbg !191
  store i64 0, ptr %bytes_served, align 8, !dbg !191, !tbaa !6
    #dbg_declare(ptr %bytes_served, !176, !DIExpression(), !192)
  %accept_failures = alloca i64, align 8, !dbg !193
  store i64 0, ptr %accept_failures, align 8, !dbg !193, !tbaa !6
    #dbg_declare(ptr %accept_failures, !177, !DIExpression(), !194)
  %max_header_bytes = alloca i64, align 8, !dbg !195
  store i64 16384, ptr %max_header_bytes, align 8, !dbg !195
    #dbg_declare(ptr %max_header_bytes, !178, !DIExpression(), !196)
  br label %while.cond, !dbg !197

while.cond:                                       ; preds = %merge88, %then55, %merge39, %merge20
  br i1 true, label %while.body, label %while.end, !dbg !197

while.body:                                       ; preds = %while.cond
  %server_fd26 = load i64, ptr %server_fd, align 8, !dbg !198, !tbaa !6
  %call27 = call i64 @tcp_accept(i64 %server_fd26), !dbg !198
  %cfd = alloca i64, align 8, !dbg !198
  store i64 %call27, ptr %cfd, align 8, !dbg !198
    #dbg_declare(ptr %cfd, !179, !DIExpression(), !199)
  %le28 = icmp sle i64 %call27, 0, !dbg !198
  %le.i6429 = zext i1 %le28 to i64, !dbg !198
  %cond30 = trunc i64 %le.i6429 to i1, !dbg !198
  br i1 %cond30, label %then31, label %else32, !dbg !198

while.end:                                        ; preds = %then94, %while.cond
  %server_fd99 = load i64, ptr %server_fd, align 8, !dbg !200, !tbaa !6
  %call100 = call i64 @tcp_close(i64 %server_fd99), !dbg !200
  %struct101 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !201
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 0, !dbg !201
  store i64 1, ptr %field102, align 8, !dbg !201
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 1, !dbg !201
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %field103, align 8, !dbg !201
  %handled104 = load i64, ptr %handled, align 8, !dbg !201, !tbaa !6
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 2, !dbg !201
  store i64 %handled104, ptr %field105, align 8, !dbg !201
  %bytes_served106 = load i64, ptr %bytes_served, align 8, !dbg !201, !tbaa !6
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 3, !dbg !201
  store i64 %bytes_served106, ptr %field107, align 8, !dbg !201
  %struct.i64108 = ptrtoint ptr %struct101 to i64, !dbg !201
  ret i64 %struct.i64108, !dbg !201

then31:                                           ; preds = %while.body
  %accept_failures34 = load i64, ptr %accept_failures, align 8, !dbg !202, !tbaa !6
  %add = add i64 %accept_failures34, 1, !dbg !202
  store i64 %add, ptr %accept_failures, align 8, !dbg !202, !tbaa !6
  %accept_failures35 = load i64, ptr %accept_failures, align 8, !dbg !202, !tbaa !6
  %ge = icmp sge i64 %accept_failures35, 100, !dbg !202
  %ge.i64 = zext i1 %ge to i64, !dbg !202
  %cond36 = trunc i64 %ge.i64 to i1, !dbg !202
  br i1 %cond36, label %then37, label %else38, !dbg !202

else32:                                           ; preds = %while.body
  br label %merge33, !dbg !203

merge33:                                          ; preds = %else32, %post.cont
  %ifval51 = phi i64 [ 0, %post.cont ], [ 0, %else32 ], !dbg !203
  store i64 0, ptr %accept_failures, align 8, !dbg !204, !tbaa !6
  %call52 = call i64 @registry_drain_request(i64 %call27, i64 16384), !dbg !205
  %buf = alloca i64, align 8, !dbg !205
  store i64 %call52, ptr %buf, align 8, !dbg !205
    #dbg_declare(ptr %buf, !180, !DIExpression(), !206)
  %call53 = call i64 @len(i64 %call52), !dbg !205
  %eq = icmp eq i64 %call53, 0, !dbg !205
  %eq.i64 = zext i1 %eq to i64, !dbg !205
  %cond54 = trunc i64 %eq.i64 to i1, !dbg !205
  br i1 %cond54, label %then55, label %else56, !dbg !205

then37:                                           ; preds = %then31
  %server_fd40 = load i64, ptr %server_fd, align 8, !dbg !202, !tbaa !6
  %call41 = call i64 @tcp_close(i64 %server_fd40), !dbg !202
  %struct42 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !207
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 0, !dbg !207
  store i64 0, ptr %field43, align 8, !dbg !207
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 1, !dbg !207
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %field44, align 8, !dbg !207
  %handled45 = load i64, ptr %handled, align 8, !dbg !207, !tbaa !6
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 2, !dbg !207
  store i64 %handled45, ptr %field46, align 8, !dbg !207
  %bytes_served47 = load i64, ptr %bytes_served, align 8, !dbg !207, !tbaa !6
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct42, i32 0, i32 3, !dbg !207
  store i64 %bytes_served47, ptr %field48, align 8, !dbg !207
  %struct.i6449 = ptrtoint ptr %struct42 to i64, !dbg !207
  ret i64 %struct.i6449, !dbg !207

else38:                                           ; preds = %then31
  br label %merge39, !dbg !207

merge39:                                          ; preds = %else38
  %call50 = call i64 @__vela_thread_sleep_ns(i64 1000000), !dbg !207
  br label %while.cond, !dbg !203

post.cont:                                        ; No predecessors!
  br label %merge33, !dbg !203

then55:                                           ; preds = %merge33
  %call58 = call i64 @tcp_close_now(i64 %call27), !dbg !205
  br label %while.cond, !dbg !208

else56:                                           ; preds = %merge33
  br label %merge57, !dbg !208

merge57:                                          ; preds = %else56, %post.cont59
  %ifval60 = phi i64 [ 0, %post.cont59 ], [ 0, %else56 ], !dbg !208
  %root61 = load i64, ptr %root, align 8, !dbg !209, !tbaa !6
  %call62 = call i64 @registry_handle_buffer(i64 %call52, i64 %root61), !dbg !209
  %wire = alloca i64, align 8, !dbg !209
  store i64 %call62, ptr %wire, align 8, !dbg !209
    #dbg_declare(ptr %wire, !181, !DIExpression(), !210)
  %call63 = call i64 @tcp_send_str(i64 %call27, i64 %call62), !dbg !209
  %call64 = call i64 @tcp_close(i64 %call27), !dbg !209
  %bytes_served65 = load i64, ptr %bytes_served, align 8, !dbg !211, !tbaa !6
  %call66 = call i64 @len(i64 %call62), !dbg !211
  %add67 = add i64 %bytes_served65, %call66, !dbg !211
  store i64 %add67, ptr %bytes_served, align 8, !dbg !211, !tbaa !6
  %handled68 = load i64, ptr %handled, align 8, !dbg !212, !tbaa !6
  %add69 = add i64 %handled68, 1, !dbg !212
  store i64 %add69, ptr %handled, align 8, !dbg !212, !tbaa !6
  %verbose70 = load i64, ptr %verbose, align 8, !dbg !212, !tbaa !6
  %cond71 = trunc i64 %verbose70 to i1, !dbg !212
  br i1 %cond71, label %then72, label %else73, !dbg !212

post.cont59:                                      ; No predecessors!
  br label %merge57, !dbg !208

then72:                                           ; preds = %merge57
  %handled75 = load i64, ptr %handled, align 8, !dbg !213, !tbaa !6
  %sub = sub i64 %handled75, 1, !dbg !213
  %call76 = call i64 @__vela_i64_to_string(i64 %sub), !dbg !213
  %call77 = call i64 @rcat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %call76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !213
  %head = alloca i64, align 8, !dbg !213
  store i64 %call77, ptr %head, align 8, !dbg !213
    #dbg_declare(ptr %head, !182, !DIExpression(), !214)
  %call78 = call i64 @len(i64 %call62), !dbg !215
  %call79 = call i64 @__vela_i64_to_string(i64 %call78), !dbg !215
  %call80 = call i64 @rcat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 %call79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !215
  %tail = alloca i64, align 8, !dbg !215
  store i64 %call80, ptr %tail, align 8, !dbg !215
    #dbg_declare(ptr %tail, !183, !DIExpression(), !216)
  %call81 = call i64 @rcat2(i64 %call77, i64 %call80), !dbg !215
  %call82 = call i64 @eprintln(i64 %call81), !dbg !215
  br label %merge74, !dbg !215

else73:                                           ; preds = %merge57
  br label %merge74, !dbg !215

merge74:                                          ; preds = %else73, %then72
  %ifval83 = phi i64 [ %call82, %then72 ], [ 0, %else73 ], !dbg !215
  %max_requests84 = load i64, ptr %max_requests, align 8, !dbg !215, !tbaa !6
  %gt = icmp sgt i64 %max_requests84, 0, !dbg !215
  %gt.i64 = zext i1 %gt to i64, !dbg !215
  %cond85 = trunc i64 %gt.i64 to i1, !dbg !215
  br i1 %cond85, label %then86, label %else87, !dbg !215

then86:                                           ; preds = %merge74
  %handled89 = load i64, ptr %handled, align 8, !dbg !215, !tbaa !6
  %max_requests90 = load i64, ptr %max_requests, align 8, !dbg !215, !tbaa !6
  %ge91 = icmp sge i64 %handled89, %max_requests90, !dbg !215
  %ge.i6492 = zext i1 %ge91 to i64, !dbg !215
  %cond93 = trunc i64 %ge.i6492 to i1, !dbg !215
  br i1 %cond93, label %then94, label %else95, !dbg !215

else87:                                           ; preds = %merge74
  br label %merge88, !dbg !200

merge88:                                          ; preds = %else87, %merge96
  %ifval98 = phi i64 [ %ifval97, %merge96 ], [ 0, %else87 ], !dbg !200
  br label %while.cond, !dbg !200

then94:                                           ; preds = %then86
  br label %while.end, !dbg !200

else95:                                           ; preds = %then86
  br label %merge96, !dbg !200

merge96:                                          ; preds = %else95, %post.break
  %ifval97 = phi i64 [ 0, %post.break ], [ 0, %else95 ], !dbg !200
  br label %merge88, !dbg !200

post.break:                                       ; No predecessors!
  br label %merge96, !dbg !200
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/registry/serve.vl", directory: ".")
!2 = distinct !DISubprogram(name: "registry_serve_ok", linkageName: "registry_serve_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 53, column: 58, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "registry_serve_error_msg", linkageName: "registry_serve_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 54, column: 67, scope: !10)
!12 = distinct !DISubprogram(name: "registry_serve_requests_handled", linkageName: "registry_serve_requests_handled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 55, column: 71, scope: !12)
!14 = distinct !DISubprogram(name: "registry_serve_bytes_served", linkageName: "registry_serve_bytes_served", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 56, column: 67, scope: !14)
!16 = distinct !DISubprogram(name: "rcat2", linkageName: "rcat2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 60, column: 41, scope: !16)
!18 = distinct !DISubprogram(name: "rcat3", linkageName: "rcat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 62, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "registry_has_suffix", linkageName: "registry_has_suffix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !24}
!22 = !DILocalVariable(name: "ns", scope: !20, file: !1, line: 68, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocalVariable(name: "nf", scope: !20, file: !1, line: 69, type: !23)
!25 = !DILocation(line: 68, column: 5, scope: !20)
!26 = !DILocation(line: 68, scope: !20)
!27 = !DILocation(line: 69, column: 5, scope: !20)
!28 = !DILocation(line: 69, scope: !20)
!29 = !DILocation(line: 70, column: 18, scope: !20)
!30 = !DILocation(line: 71, column: 18, scope: !20)
!31 = !DILocation(line: 72, column: 5, scope: !20)
!32 = distinct !DISubprogram(name: "registry_content_type_for", linkageName: "registry_content_type_for", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 77, column: 45, scope: !32)
!34 = !DILocation(line: 78, column: 45, scope: !32)
!35 = !DILocation(line: 79, column: 43, scope: !32)
!36 = !DILocation(line: 80, column: 44, scope: !32)
!37 = !DILocation(line: 81, column: 5, scope: !32)
!38 = distinct !DISubprogram(name: "registry_path_safe", linkageName: "registry_path_safe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41, !42, !43, !44, !45, !46, !47, !48, !49}
!40 = !DILocalVariable(name: "n", scope: !38, file: !1, line: 109, type: !23)
!41 = !DILocalVariable(name: "seg_start", scope: !38, file: !1, line: 122, type: !23)
!42 = !DILocalVariable(name: "i", scope: !38, file: !1, line: 123, type: !23)
!43 = !DILocalVariable(name: "seg_end", scope: !38, file: !1, line: 125, type: !23)
!44 = !DILocalVariable(name: "at_terminator", scope: !38, file: !1, line: 126, type: !23)
!45 = !DILocalVariable(name: "seg_len", scope: !38, file: !1, line: 135, type: !23)
!46 = !DILocalVariable(name: "seg", scope: !38, file: !1, line: 143, type: !23)
!47 = !DILocalVariable(name: "rel", scope: !38, file: !1, line: 165, type: !23)
!48 = !DILocalVariable(name: "abs", scope: !38, file: !1, line: 166, type: !23)
!49 = !DILocalVariable(name: "root_n", scope: !38, file: !1, line: 175, type: !23)
!50 = !DILocation(line: 109, column: 5, scope: !38)
!51 = !DILocation(line: 109, scope: !38)
!52 = !DILocation(line: 111, column: 9, scope: !38)
!53 = !DILocation(line: 114, column: 9, scope: !38)
!54 = !DILocation(line: 118, column: 9, scope: !38)
!55 = !DILocation(line: 122, column: 5, scope: !38)
!56 = !DILocation(line: 122, scope: !38)
!57 = !DILocation(line: 123, column: 5, scope: !38)
!58 = !DILocation(line: 123, scope: !38)
!59 = !DILocation(line: 124, column: 5, scope: !38)
!60 = !DILocation(line: 125, column: 9, scope: !38)
!61 = !DILocation(line: 125, scope: !38)
!62 = !DILocation(line: 126, column: 9, scope: !38)
!63 = !DILocation(line: 126, scope: !38)
!64 = !DILocation(line: 165, column: 5, scope: !38)
!65 = !DILocation(line: 165, scope: !38)
!66 = !DILocation(line: 166, column: 5, scope: !38)
!67 = !DILocation(line: 166, scope: !38)
!68 = !DILocation(line: 175, column: 5, scope: !38)
!69 = !DILocation(line: 175, scope: !38)
!70 = !DILocation(line: 128, column: 27, scope: !38)
!71 = !DILocation(line: 131, column: 31, scope: !38)
!72 = !DILocation(line: 135, column: 13, scope: !38)
!73 = !DILocation(line: 135, scope: !38)
!74 = !DILocation(line: 159, column: 23, scope: !38)
!75 = !DILocation(line: 161, column: 11, scope: !38)
!76 = !DILocation(line: 137, column: 17, scope: !38)
!77 = !DILocation(line: 143, column: 13, scope: !38)
!78 = !DILocation(line: 143, scope: !38)
!79 = !DILocation(line: 145, column: 17, scope: !38)
!80 = !DILocation(line: 153, column: 17, scope: !38)
!81 = !DILocation(line: 192, column: 13, scope: !38)
!82 = !DILocation(line: 179, column: 17, scope: !38)
!83 = !DILocation(line: 186, column: 17, scope: !38)
!84 = !DILocation(line: 199, column: 9, scope: !38)
!85 = !DILocation(line: 206, column: 9, scope: !38)
!86 = !DILocation(line: 214, column: 9, scope: !38)
!87 = !DILocation(line: 221, column: 5, scope: !38)
!88 = distinct !DISubprogram(name: "registry_normalize_root", linkageName: "registry_normalize_root", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90}
!90 = !DILocalVariable(name: "r", scope: !88, file: !1, line: 242, type: !23)
!91 = !DILocation(line: 242, column: 5, scope: !88)
!92 = !DILocation(line: 242, scope: !88)
!93 = !DILocation(line: 244, column: 5, scope: !88)
!94 = !DILocation(line: 248, column: 5, scope: !88)
!95 = !DILocation(line: 245, column: 35, scope: !88)
!96 = !DILocation(line: 246, column: 11, scope: !88)
!97 = distinct !DISubprogram(name: "registry_handle_buffer", linkageName: "registry_handle_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111}
!99 = !DILocalVariable(name: "root", scope: !97, file: !1, line: 252, type: !23)
!100 = !DILocalVariable(name: "buf", scope: !97, file: !1, line: 253, type: !23)
!101 = !DILocalVariable(name: "parsed", scope: !97, file: !1, line: 254, type: !23)
!102 = !DILocalVariable(name: "msg", scope: !97, file: !1, line: 256, type: !23)
!103 = !DILocalVariable(name: "req", scope: !97, file: !1, line: 278, type: !23)
!104 = !DILocalVariable(name: "method", scope: !97, file: !1, line: 279, type: !23)
!105 = !DILocalVariable(name: "url_path", scope: !97, file: !1, line: 280, type: !23)
!106 = !DILocalVariable(name: "safe", scope: !97, file: !1, line: 282, type: !23)
!107 = !DILocalVariable(name: "abs", scope: !97, file: !1, line: 287, type: !23)
!108 = !DILocalVariable(name: "rd", scope: !97, file: !1, line: 292, type: !23)
!109 = !DILocalVariable(name: "body", scope: !97, file: !1, line: 296, type: !23)
!110 = !DILocalVariable(name: "body_len", scope: !97, file: !1, line: 297, type: !23)
!111 = !DILocalVariable(name: "ct", scope: !97, file: !1, line: 298, type: !23)
!112 = !DILocation(line: 252, column: 5, scope: !97)
!113 = !DILocation(line: 252, scope: !97)
!114 = !DILocation(line: 253, column: 5, scope: !97)
!115 = !DILocation(line: 253, scope: !97)
!116 = !DILocation(line: 254, column: 5, scope: !97)
!117 = !DILocation(line: 254, scope: !97)
!118 = !DILocation(line: 256, column: 9, scope: !97)
!119 = !DILocation(line: 256, scope: !97)
!120 = !DILocation(line: 275, column: 9, scope: !97)
!121 = !DILocation(line: 278, column: 5, scope: !97)
!122 = !DILocation(line: 278, scope: !97)
!123 = !DILocation(line: 279, column: 5, scope: !97)
!124 = !DILocation(line: 279, scope: !97)
!125 = !DILocation(line: 280, column: 5, scope: !97)
!126 = !DILocation(line: 280, scope: !97)
!127 = !DILocation(line: 282, column: 5, scope: !97)
!128 = !DILocation(line: 282, scope: !97)
!129 = !DILocation(line: 263, column: 13, scope: !97)
!130 = !DILocation(line: 267, column: 17, scope: !97)
!131 = !DILocation(line: 272, column: 17, scope: !97)
!132 = !DILocation(line: 284, column: 9, scope: !97)
!133 = !DILocation(line: 287, column: 5, scope: !97)
!134 = !DILocation(line: 287, scope: !97)
!135 = !DILocation(line: 289, column: 9, scope: !97)
!136 = !DILocation(line: 292, column: 5, scope: !97)
!137 = !DILocation(line: 292, scope: !97)
!138 = !DILocation(line: 294, column: 9, scope: !97)
!139 = !DILocation(line: 296, column: 5, scope: !97)
!140 = !DILocation(line: 296, scope: !97)
!141 = !DILocation(line: 297, column: 5, scope: !97)
!142 = !DILocation(line: 297, scope: !97)
!143 = !DILocation(line: 298, column: 5, scope: !97)
!144 = !DILocation(line: 298, scope: !97)
!145 = !DILocation(line: 300, column: 9, scope: !97)
!146 = !DILocation(line: 302, column: 5, scope: !97)
!147 = distinct !DISubprogram(name: "registry_drain_request", linkageName: "registry_drain_request", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152, !153}
!149 = !DILocalVariable(name: "buf", scope: !147, file: !1, line: 314, type: !23)
!150 = !DILocalVariable(name: "loops", scope: !147, file: !1, line: 315, type: !23)
!151 = !DILocalVariable(name: "probe", scope: !147, file: !1, line: 323, type: !23)
!152 = !DILocalVariable(name: "msg", scope: !147, file: !1, line: 325, type: !23)
!153 = !DILocalVariable(name: "chunk", scope: !147, file: !1, line: 332, type: !23)
!154 = !DILocation(line: 314, column: 5, scope: !147)
!155 = !DILocation(line: 314, scope: !147)
!156 = !DILocation(line: 315, column: 5, scope: !147)
!157 = !DILocation(line: 315, scope: !147)
!158 = !DILocation(line: 316, column: 5, scope: !147)
!159 = !DILocation(line: 340, column: 5, scope: !147)
!160 = !DILocation(line: 319, column: 13, scope: !147)
!161 = !DILocation(line: 323, column: 9, scope: !147)
!162 = !DILocation(line: 323, scope: !147)
!163 = !DILocation(line: 324, column: 37, scope: !147)
!164 = !DILocation(line: 325, column: 9, scope: !147)
!165 = !DILocation(line: 325, scope: !147)
!166 = !DILocation(line: 330, column: 13, scope: !147)
!167 = !DILocation(line: 332, column: 9, scope: !147)
!168 = !DILocation(line: 332, scope: !147)
!169 = !DILocation(line: 335, column: 13, scope: !147)
!170 = !DILocation(line: 337, column: 13, scope: !147)
!171 = !DILocation(line: 338, column: 15, scope: !147)
!172 = distinct !DISubprogram(name: "registry_serve", linkageName: "registry_serve", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175, !176, !177, !178, !179, !180, !181, !182, !183}
!174 = !DILocalVariable(name: "server_fd", scope: !172, file: !1, line: 350, type: !23)
!175 = !DILocalVariable(name: "handled", scope: !172, file: !1, line: 369, type: !23)
!176 = !DILocalVariable(name: "bytes_served", scope: !172, file: !1, line: 370, type: !23)
!177 = !DILocalVariable(name: "accept_failures", scope: !172, file: !1, line: 371, type: !23)
!178 = !DILocalVariable(name: "max_header_bytes", scope: !172, file: !1, line: 374, type: !23)
!179 = !DILocalVariable(name: "cfd", scope: !172, file: !1, line: 377, type: !23)
!180 = !DILocalVariable(name: "buf", scope: !172, file: !1, line: 394, type: !23)
!181 = !DILocalVariable(name: "wire", scope: !172, file: !1, line: 400, type: !23)
!182 = !DILocalVariable(name: "head", scope: !172, file: !1, line: 408, type: !23)
!183 = !DILocalVariable(name: "tail", scope: !172, file: !1, line: 409, type: !23)
!184 = !DILocation(line: 350, column: 5, scope: !172)
!185 = !DILocation(line: 350, scope: !172)
!186 = !DILocation(line: 352, column: 19, scope: !172)
!187 = !DILocation(line: 354, column: 19, scope: !172)
!188 = !DILocation(line: 357, column: 9, scope: !172)
!189 = !DILocation(line: 369, column: 5, scope: !172)
!190 = !DILocation(line: 369, scope: !172)
!191 = !DILocation(line: 370, column: 5, scope: !172)
!192 = !DILocation(line: 370, scope: !172)
!193 = !DILocation(line: 371, column: 5, scope: !172)
!194 = !DILocation(line: 371, scope: !172)
!195 = !DILocation(line: 374, column: 5, scope: !172)
!196 = !DILocation(line: 374, scope: !172)
!197 = !DILocation(line: 376, column: 5, scope: !172)
!198 = !DILocation(line: 377, column: 9, scope: !172)
!199 = !DILocation(line: 377, scope: !172)
!200 = !DILocation(line: 414, column: 42, scope: !172)
!201 = !DILocation(line: 419, column: 5, scope: !172)
!202 = !DILocation(line: 379, column: 29, scope: !172)
!203 = !DILocation(line: 390, column: 13, scope: !172)
!204 = !DILocation(line: 392, column: 25, scope: !172)
!205 = !DILocation(line: 394, column: 9, scope: !172)
!206 = !DILocation(line: 394, scope: !172)
!207 = !DILocation(line: 382, column: 17, scope: !172)
!208 = !DILocation(line: 397, column: 13, scope: !172)
!209 = !DILocation(line: 400, column: 9, scope: !172)
!210 = !DILocation(line: 400, scope: !172)
!211 = !DILocation(line: 404, column: 22, scope: !172)
!212 = !DILocation(line: 405, column: 17, scope: !172)
!213 = !DILocation(line: 408, column: 13, scope: !172)
!214 = !DILocation(line: 408, scope: !172)
!215 = !DILocation(line: 409, column: 13, scope: !172)
!216 = !DILocation(line: 409, scope: !172)
