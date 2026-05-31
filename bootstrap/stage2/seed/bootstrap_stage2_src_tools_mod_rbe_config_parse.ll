; ModuleID = 'bootstrap/stage2/src/tools/mod/rbe_config_parse.vl'
source_filename = "bootstrap/stage2/src/tools/mod/rbe_config_parse.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"rbe-config: TOML parse error: \00" }>
@.vstr.3 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"rbe.max_workers\00" }>
@.vstr.4 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"rbe-config: [rbe] max_workers must be positive\00" }>
@.vstr.5 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"rbe.max_retries\00" }>
@.vstr.6 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"rbe-config: [rbe] max_retries must be non-negative\00" }>
@.vstr.7 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"rbe.timeout_secs\00" }>
@.vstr.8 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"rbe-config: [rbe] timeout_secs must be positive\00" }>
@.vstr.9 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"rbe.heartbeat_interval\00" }>
@.vstr.10 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"rbe-config: [rbe] heartbeat_interval must be positive\00" }>
@.vstr.11 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"rbe.artifact_cache_dir\00" }>
@.vstr.12 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"rbe-config: [rbe] artifact_cache_dir must not be empty\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"worker\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"worker\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"id\00" }>
@.vstr.17 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"rbe-config: [[worker]] index \00" }>
@.vstr.18 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" missing 'id'\00" }>
@.vstr.19 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"rbe-config: [[worker]] index \00" }>
@.vstr.20 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c" has empty 'id'\00" }>
@.vstr.21 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"rbe-config: duplicate worker id '\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"worker\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"address\00" }>
@.vstr.26 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"rbe-config: [[worker]] '\00" }>
@.vstr.27 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"' missing 'address'\00" }>
@.vstr.28 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"rbe-config: [[worker]] '\00" }>
@.vstr.29 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' has empty 'address'\00" }>
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"worker\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"capacity\00" }>
@.vstr.32 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"rbe-config: [[worker]] '\00" }>
@.vstr.33 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"' capacity must be positive\00" }>
@.vstr.34 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"rbe-config: cannot read '\00" }>
@.vstr.35 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"': errno=\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @toml_parse_into(i64, i64, i64)

declare i64 @toml_doc_get_string(i64, i64)

declare i64 @toml_doc_get_int(i64, i64)

declare i64 @toml_doc_aot_count(i64, i64)

declare i64 @toml_doc_aot_get_string(i64, i64, i64, i64)

declare i64 @toml_doc_aot_get_int(i64, i64, i64, i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

declare i64 @fs_read_error_code(i64)

declare i64 @rbe_default_config()

define i64 @RbeConfigParseResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @RbeConfigParseResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RbeConfigParseResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @RbeConfigParseResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RbeConfigParseResult.__field_get_error_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_line = load i64, ptr %f.ptr, align 8
  ret i64 %error_line
}

define i64 @RbeConfigParseResult.__field_set_error_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RbeConfigParseResult.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %config = load i64, ptr %f.ptr, align 8
  ret i64 %config
}

define i64 @RbeConfigParseResult.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RbeConfigParseResult.__field_get_worker_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %worker_ids = load i64, ptr %f.ptr, align 8
  ret i64 %worker_ids
}

define i64 @RbeConfigParseResult.__field_set_worker_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RbeConfigParseResult.__field_get_worker_addresses(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %worker_addresses = load i64, ptr %f.ptr, align 8
  ret i64 %worker_addresses
}

define i64 @RbeConfigParseResult.__field_set_worker_addresses(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RbeConfigParseResult.__field_get_worker_capacities(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %worker_capacities = load i64, ptr %f.ptr, align 8
  ret i64 %worker_capacities
}

define i64 @RbeConfigParseResult.__field_set_worker_capacities(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @rcp_concat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @rcp_empty() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 0, ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 0, ptr %field2, align 8, !dbg !11
  %call = call i64 @rbe_default_config(), !dbg !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %call, ptr %field3, align 8, !dbg !11
  %call4 = call i64 @List.new(), !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 %call4, ptr %field5, align 8, !dbg !11
  %call6 = call i64 @List.new(), !dbg !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 %call6, ptr %field7, align 8, !dbg !11
  %call8 = call i64 @List.new(), !dbg !11
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !11
  store i64 %call8, ptr %field9, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal i64 @rcp_fail(i64 %0) !dbg !12 {
entry:
  %msg = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %msg, align 8, !dbg !11
  %r = alloca i64, align 8, !dbg !16
  %call = call i64 @rcp_empty(), !dbg !16
  store i64 %call, ptr %r, align 8, !dbg !16, !tbaa !6
    #dbg_declare(ptr %r, !14, !DIExpression(), !17)
  %msg1 = load i64, ptr %msg, align 8, !dbg !18, !tbaa !6
  %r2 = load i64, ptr %r, align 8, !dbg !18, !tbaa !6
  %s.ptr = inttoptr i64 %r2 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !18
  store i64 %msg1, ptr %field, align 8, !dbg !18
  %r3 = load i64, ptr %r, align 8, !dbg !19, !tbaa !6
  ret i64 %r3, !dbg !19
}

define internal i64 @opt_str(i64 %0, i64 %1) !dbg !20 {
entry:
  %doc = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %doc, align 8, !dbg !19
  %key = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %key, align 8, !dbg !19
  %doc1 = load i64, ptr %doc, align 8, !dbg !21, !tbaa !6
  %key2 = load i64, ptr %key, align 8, !dbg !21, !tbaa !6
  %call = call i64 @toml_doc_get_string(i64 %doc1, i64 %key2), !dbg !21
  ret i64 %call, !dbg !21
}

define internal i64 @opt_int(i64 %0, i64 %1) !dbg !22 {
entry:
  %doc = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %doc, align 8, !dbg !21
  %key = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %key, align 8, !dbg !21
  %doc1 = load i64, ptr %doc, align 8, !dbg !23, !tbaa !6
  %key2 = load i64, ptr %key, align 8, !dbg !23, !tbaa !6
  %call = call i64 @toml_doc_get_int(i64 %doc1, i64 %key2), !dbg !23
  ret i64 %call, !dbg !23
}

define internal i64 @name_in_list(i64 %0, i64 %1) !dbg !24 {
entry:
  %xs = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %xs, align 8, !dbg !23
  %name = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %name, align 8, !dbg !23
  %xs1 = load i64, ptr %xs, align 8, !dbg !28, !tbaa !6
  %xs_local = alloca i64, align 8, !dbg !28
  store i64 %xs1, ptr %xs_local, align 8, !dbg !28
    #dbg_declare(ptr %xs_local, !26, !DIExpression(), !29)
  %i = alloca i64, align 8, !dbg !30
  store i64 0, ptr %i, align 8, !dbg !30, !tbaa !6
    #dbg_declare(ptr %i, !27, !DIExpression(), !31)
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !32, !tbaa !6
  %xs3 = load i64, ptr %xs, align 8, !dbg !32, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %xs3), !dbg !32
  %lt = icmp slt i64 %i2, %tlen, !dbg !32
  %lt.i64 = zext i1 %lt to i64, !dbg !32
  %cond = trunc i64 %lt.i64 to i1, !dbg !32
  br i1 %cond, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !32, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %xs1, i64 %i4), !dbg !32
  %name5 = load i64, ptr %name, align 8, !dbg !32, !tbaa !6
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !32
  %cond6 = trunc i64 %streq to i1, !dbg !32
  br i1 %cond6, label %then, label %else, !dbg !32

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !33

then:                                             ; preds = %while.body
  ret i64 1, !dbg !34

else:                                             ; preds = %while.body
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !35, !tbaa !6
  %add = add i64 %i7, 1, !dbg !35
  store i64 %add, ptr %i, align 8, !dbg !35, !tbaa !6
  br label %while.cond, !dbg !35
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @parse_rbe_config_from_text(i64 %0) !dbg !36 {
entry:
  %text = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %text, align 8, !dbg !33
  %r = alloca i64, align 8, !dbg !51
  %call = call i64 @rcp_empty(), !dbg !51
  store i64 %call, ptr %r, align 8, !dbg !51, !tbaa !6
    #dbg_declare(ptr %r, !38, !DIExpression(), !52)
  %doc = alloca i64, align 8, !dbg !53
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %call1 = call i64 @List.new(), !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 %call1, ptr %field, align 8, !dbg !53
  %call2 = call i64 @List.new(), !dbg !53
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 %call2, ptr %field3, align 8, !dbg !53
  %call4 = call i64 @List.new(), !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 %call4, ptr %field5, align 8, !dbg !53
  %call6 = call i64 @List.new(), !dbg !53
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 %call6, ptr %field7, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  store i64 %struct.i64, ptr %doc, align 8, !dbg !53, !tbaa !6
    #dbg_declare(ptr %doc, !39, !DIExpression(), !54)
  %err = alloca i64, align 8, !dbg !55
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !55
  store i64 0, ptr %field9, align 8, !dbg !55
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !55
  store i64 0, ptr %field10, align 8, !dbg !55
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !55
  %struct.i6412 = ptrtoint ptr %struct8 to i64, !dbg !55
  store i64 %struct.i6412, ptr %err, align 8, !dbg !55, !tbaa !6
    #dbg_declare(ptr %err, !40, !DIExpression(), !56)
  %text13 = load i64, ptr %text, align 8, !dbg !55, !tbaa !6
  %doc14 = load i64, ptr %doc, align 8, !dbg !55, !tbaa !6
  %ref = load ptr, ptr %doc, align 8, !dbg !55, !tbaa !57
  %err15 = load i64, ptr %err, align 8, !dbg !55, !tbaa !6
  %ref16 = load ptr, ptr %err, align 8, !dbg !55, !tbaa !57
  %call17 = call i64 @toml_parse_into(i64 %text13, ptr %ref, ptr %ref16), !dbg !55
  %not.cmp = icmp eq i64 %call17, 0, !dbg !55
  %not = zext i1 %not.cmp to i64, !dbg !55
  %cond = trunc i64 %not to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  %err18 = load i64, ptr %err, align 8, !dbg !59, !tbaa !6
  %s.ptr = inttoptr i64 %err18 to ptr, !dbg !59
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !59
  %message = load i64, ptr %field19, align 8, !dbg !59
  %call20 = call i64 @rcp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %message), !dbg !59
  %r21 = load i64, ptr %r, align 8, !dbg !59, !tbaa !6
  %s.ptr22 = inttoptr i64 %r21 to ptr, !dbg !59
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !59
  store i64 %call20, ptr %field23, align 8, !dbg !59
  %err24 = load i64, ptr %err, align 8, !dbg !60, !tbaa !6
  %s.ptr25 = inttoptr i64 %err24 to ptr, !dbg !60
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !60
  %line = load i64, ptr %field26, align 8, !dbg !60
  %r27 = load i64, ptr %r, align 8, !dbg !60, !tbaa !6
  %s.ptr28 = inttoptr i64 %r27 to ptr, !dbg !60
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !60
  store i64 %line, ptr %field29, align 8, !dbg !60
  %r30 = load i64, ptr %r, align 8, !dbg !61, !tbaa !6
  ret i64 %r30, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %cfg = alloca i64, align 8, !dbg !62
  %call31 = call i64 @rbe_default_config(), !dbg !62
  store i64 %call31, ptr %cfg, align 8, !dbg !62, !tbaa !6
    #dbg_declare(ptr %cfg, !41, !DIExpression(), !63)
  %doc32 = load i64, ptr %doc, align 8, !dbg !62, !tbaa !6
  %ref33 = load ptr, ptr %doc, align 8, !dbg !62, !tbaa !57
  %call34 = call i64 @opt_int(ptr %ref33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !62
  %match.res = alloca i64, align 8, !dbg !62
  store i64 0, ptr %match.res, align 8, !dbg !62
  %tag = and i64 %call34, 255, !dbg !62
  %tag.val = call i64 @Option.Some(), !dbg !62
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !62
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !62

match.end:                                        ; preds = %match.arm43, %match.next, %merge38
  %match.val = load i64, ptr %match.res, align 8, !dbg !64
  %doc46 = load i64, ptr %doc, align 8, !dbg !64, !tbaa !6
  %ref47 = load ptr, ptr %doc, align 8, !dbg !64, !tbaa !57
  %call48 = call i64 @opt_int(ptr %ref47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !64
  %match.res49 = alloca i64, align 8, !dbg !64
  store i64 0, ptr %match.res49, align 8, !dbg !64
  %tag50 = and i64 %call48, 255, !dbg !64
  %tag.val53 = call i64 @Option.Some(), !dbg !64
  %match.cmp54 = icmp eq i64 %tag50, %tag.val53, !dbg !64
  br i1 %match.cmp54, label %match.arm52, label %match.next55, !dbg !64

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %call34, 8, !dbg !62
  %le = icmp sle i64 %payload, 0, !dbg !62
  %le.i64 = zext i1 %le to i64, !dbg !62
  %cond35 = trunc i64 %le.i64 to i1, !dbg !62
  br i1 %cond35, label %then36, label %else37, !dbg !62

match.next:                                       ; preds = %merge
  %tag.val44 = call i64 @Option.None(), !dbg !64
  %match.cmp45 = icmp eq i64 %tag, %tag.val44, !dbg !64
  br i1 %match.cmp45, label %match.arm43, label %match.end, !dbg !64

then36:                                           ; preds = %match.arm
  %call39 = call i64 @rcp_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !65
  ret i64 %call39, !dbg !65

else37:                                           ; preds = %match.arm
  br label %merge38, !dbg !65

merge38:                                          ; preds = %else37
  %cfg40 = load i64, ptr %cfg, align 8, !dbg !64, !tbaa !6
  %s.ptr41 = inttoptr i64 %cfg40 to ptr, !dbg !64
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !64
  store i64 %payload, ptr %field42, align 8, !dbg !64
  store i64 %payload, ptr %match.res, align 8, !dbg !64
  br label %match.end, !dbg !64

match.arm43:                                      ; preds = %match.next
  br label %match.end, !dbg !64

match.end51:                                      ; preds = %match.arm65, %match.next55, %merge60
  %match.val68 = load i64, ptr %match.res49, align 8, !dbg !66
  %doc69 = load i64, ptr %doc, align 8, !dbg !66, !tbaa !6
  %ref70 = load ptr, ptr %doc, align 8, !dbg !66, !tbaa !57
  %call71 = call i64 @opt_int(ptr %ref70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !66
  %match.res72 = alloca i64, align 8, !dbg !66
  store i64 0, ptr %match.res72, align 8, !dbg !66
  %tag73 = and i64 %call71, 255, !dbg !66
  %tag.val76 = call i64 @Option.Some(), !dbg !66
  %match.cmp77 = icmp eq i64 %tag73, %tag.val76, !dbg !66
  br i1 %match.cmp77, label %match.arm75, label %match.next78, !dbg !66

match.arm52:                                      ; preds = %match.end
  %payload56 = ashr i64 %call48, 8, !dbg !64
  %lt = icmp slt i64 %payload56, 0, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond57 = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond57, label %then58, label %else59, !dbg !64

match.next55:                                     ; preds = %match.end
  %tag.val66 = call i64 @Option.None(), !dbg !66
  %match.cmp67 = icmp eq i64 %tag50, %tag.val66, !dbg !66
  br i1 %match.cmp67, label %match.arm65, label %match.end51, !dbg !66

then58:                                           ; preds = %match.arm52
  %call61 = call i64 @rcp_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !67
  ret i64 %call61, !dbg !67

else59:                                           ; preds = %match.arm52
  br label %merge60, !dbg !67

merge60:                                          ; preds = %else59
  %cfg62 = load i64, ptr %cfg, align 8, !dbg !66, !tbaa !6
  %s.ptr63 = inttoptr i64 %cfg62 to ptr, !dbg !66
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !66
  store i64 %payload56, ptr %field64, align 8, !dbg !66
  store i64 %payload56, ptr %match.res49, align 8, !dbg !66
  br label %match.end51, !dbg !66

match.arm65:                                      ; preds = %match.next55
  br label %match.end51, !dbg !66

match.end74:                                      ; preds = %match.arm90, %match.next78, %merge85
  %match.val93 = load i64, ptr %match.res72, align 8, !dbg !68
  %doc94 = load i64, ptr %doc, align 8, !dbg !68, !tbaa !6
  %ref95 = load ptr, ptr %doc, align 8, !dbg !68, !tbaa !57
  %call96 = call i64 @opt_int(ptr %ref95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !68
  %match.res97 = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res97, align 8, !dbg !68
  %tag98 = and i64 %call96, 255, !dbg !68
  %tag.val101 = call i64 @Option.Some(), !dbg !68
  %match.cmp102 = icmp eq i64 %tag98, %tag.val101, !dbg !68
  br i1 %match.cmp102, label %match.arm100, label %match.next103, !dbg !68

match.arm75:                                      ; preds = %match.end51
  %payload79 = ashr i64 %call71, 8, !dbg !66
  %le80 = icmp sle i64 %payload79, 0, !dbg !66
  %le.i6481 = zext i1 %le80 to i64, !dbg !66
  %cond82 = trunc i64 %le.i6481 to i1, !dbg !66
  br i1 %cond82, label %then83, label %else84, !dbg !66

match.next78:                                     ; preds = %match.end51
  %tag.val91 = call i64 @Option.None(), !dbg !68
  %match.cmp92 = icmp eq i64 %tag73, %tag.val91, !dbg !68
  br i1 %match.cmp92, label %match.arm90, label %match.end74, !dbg !68

then83:                                           ; preds = %match.arm75
  %call86 = call i64 @rcp_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !69
  ret i64 %call86, !dbg !69

else84:                                           ; preds = %match.arm75
  br label %merge85, !dbg !69

merge85:                                          ; preds = %else84
  %cfg87 = load i64, ptr %cfg, align 8, !dbg !68, !tbaa !6
  %s.ptr88 = inttoptr i64 %cfg87 to ptr, !dbg !68
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !68
  store i64 %payload79, ptr %field89, align 8, !dbg !68
  store i64 %payload79, ptr %match.res72, align 8, !dbg !68
  br label %match.end74, !dbg !68

match.arm90:                                      ; preds = %match.next78
  br label %match.end74, !dbg !68

match.end99:                                      ; preds = %match.arm115, %match.next103, %merge110
  %match.val118 = load i64, ptr %match.res97, align 8, !dbg !70
  %doc119 = load i64, ptr %doc, align 8, !dbg !70, !tbaa !6
  %ref120 = load ptr, ptr %doc, align 8, !dbg !70, !tbaa !57
  %call121 = call i64 @opt_str(ptr %ref120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !70
  %match.res122 = alloca i64, align 8, !dbg !70
  store i64 0, ptr %match.res122, align 8, !dbg !70
  %tag123 = and i64 %call121, 255, !dbg !70
  %tag.val126 = call i64 @Option.Some(), !dbg !70
  %match.cmp127 = icmp eq i64 %tag123, %tag.val126, !dbg !70
  br i1 %match.cmp127, label %match.arm125, label %match.next128, !dbg !70

match.arm100:                                     ; preds = %match.end74
  %payload104 = ashr i64 %call96, 8, !dbg !68
  %le105 = icmp sle i64 %payload104, 0, !dbg !68
  %le.i64106 = zext i1 %le105 to i64, !dbg !68
  %cond107 = trunc i64 %le.i64106 to i1, !dbg !68
  br i1 %cond107, label %then108, label %else109, !dbg !68

match.next103:                                    ; preds = %match.end74
  %tag.val116 = call i64 @Option.None(), !dbg !70
  %match.cmp117 = icmp eq i64 %tag98, %tag.val116, !dbg !70
  br i1 %match.cmp117, label %match.arm115, label %match.end99, !dbg !70

then108:                                          ; preds = %match.arm100
  %call111 = call i64 @rcp_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !71
  ret i64 %call111, !dbg !71

else109:                                          ; preds = %match.arm100
  br label %merge110, !dbg !71

merge110:                                         ; preds = %else109
  %cfg112 = load i64, ptr %cfg, align 8, !dbg !70, !tbaa !6
  %s.ptr113 = inttoptr i64 %cfg112 to ptr, !dbg !70
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 3, !dbg !70
  store i64 %payload104, ptr %field114, align 8, !dbg !70
  store i64 %payload104, ptr %match.res97, align 8, !dbg !70
  br label %match.end99, !dbg !70

match.arm115:                                     ; preds = %match.next103
  br label %match.end99, !dbg !70

match.end124:                                     ; preds = %match.arm139, %match.next128, %merge134
  %match.val142 = load i64, ptr %match.res122, align 8, !dbg !72
  %cfg143 = load i64, ptr %cfg, align 8, !dbg !73, !tbaa !6
  %r144 = load i64, ptr %r, align 8, !dbg !73, !tbaa !6
  %s.ptr145 = inttoptr i64 %r144 to ptr, !dbg !73
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 3, !dbg !73
  store i64 %cfg143, ptr %field146, align 8, !dbg !73
  %doc147 = load i64, ptr %doc, align 8, !dbg !74, !tbaa !6
  %ref148 = load ptr, ptr %doc, align 8, !dbg !74, !tbaa !57
  %call149 = call i64 @toml_doc_aot_count(ptr %ref148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !74
  %wcount = alloca i64, align 8, !dbg !74
  store i64 %call149, ptr %wcount, align 8, !dbg !74
    #dbg_declare(ptr %wcount, !42, !DIExpression(), !75)
  %ids = alloca i64, align 8, !dbg !76
  %call150 = call i64 @List.new(), !dbg !76
  store i64 %call150, ptr %ids, align 8, !dbg !76, !tbaa !6
    #dbg_declare(ptr %ids, !43, !DIExpression(), !77)
  %addrs = alloca i64, align 8, !dbg !78
  %call151 = call i64 @List.new(), !dbg !78
  store i64 %call151, ptr %addrs, align 8, !dbg !78, !tbaa !6
    #dbg_declare(ptr %addrs, !44, !DIExpression(), !79)
  %caps = alloca i64, align 8, !dbg !80
  %call152 = call i64 @List.new(), !dbg !80
  store i64 %call152, ptr %caps, align 8, !dbg !80, !tbaa !6
    #dbg_declare(ptr %caps, !45, !DIExpression(), !81)
  %i = alloca i64, align 8, !dbg !82
  store i64 0, ptr %i, align 8, !dbg !82, !tbaa !6
    #dbg_declare(ptr %i, !46, !DIExpression(), !83)
  br label %while.cond, !dbg !84

match.arm125:                                     ; preds = %match.end99
  %payload129 = ashr i64 %call121, 8, !dbg !70
  %call130 = call i64 @List.len(i64 %payload129), !dbg !70
  %eq = icmp eq i64 %call130, 0, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %cond131 = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %cond131, label %then132, label %else133, !dbg !70

match.next128:                                    ; preds = %match.end99
  %tag.val140 = call i64 @Option.None(), !dbg !72
  %match.cmp141 = icmp eq i64 %tag123, %tag.val140, !dbg !72
  br i1 %match.cmp141, label %match.arm139, label %match.end124, !dbg !72

then132:                                          ; preds = %match.arm125
  %call135 = call i64 @rcp_fail(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !85
  ret i64 %call135, !dbg !85

else133:                                          ; preds = %match.arm125
  br label %merge134, !dbg !85

merge134:                                         ; preds = %else133
  %cfg136 = load i64, ptr %cfg, align 8, !dbg !72, !tbaa !6
  %s.ptr137 = inttoptr i64 %cfg136 to ptr, !dbg !72
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 4, !dbg !72
  store i64 %payload129, ptr %field138, align 8, !dbg !72
  store i64 %payload129, ptr %match.res122, align 8, !dbg !72
  br label %match.end124, !dbg !72

match.arm139:                                     ; preds = %match.next128
  br label %match.end124, !dbg !72

while.cond:                                       ; preds = %match.end239, %match.end124
  %i153 = load i64, ptr %i, align 8, !dbg !84, !tbaa !6
  %lt154 = icmp slt i64 %i153, %call149, !dbg !84
  %lt.i64155 = zext i1 %lt154 to i64, !dbg !84
  %cond156 = trunc i64 %lt.i64155 to i1, !dbg !84
  br i1 %cond156, label %while.body, label %while.end, !dbg !84

while.body:                                       ; preds = %while.cond
  %i157 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %call158 = call i64 @__vela_i64_to_string(i64 %i157), !dbg !86
  %idx_str = alloca i64, align 8, !dbg !86
  store i64 %call158, ptr %idx_str, align 8, !dbg !86
    #dbg_declare(ptr %idx_str, !47, !DIExpression(), !87)
  %wid = alloca i64, align 8, !dbg !88
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %wid, align 8, !dbg !88, !tbaa !6
    #dbg_declare(ptr %wid, !48, !DIExpression(), !89)
  %doc159 = load i64, ptr %doc, align 8, !dbg !88, !tbaa !6
  %ref160 = load ptr, ptr %doc, align 8, !dbg !88, !tbaa !57
  %i161 = load i64, ptr %i, align 8, !dbg !88, !tbaa !6
  %call162 = call i64 @toml_doc_aot_get_string(ptr %ref160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %i161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !88
  %match.res163 = alloca i64, align 8, !dbg !88
  store i64 0, ptr %match.res163, align 8, !dbg !88
  %tag164 = and i64 %call162, 255, !dbg !88
  %tag.val167 = call i64 @Option.Some(), !dbg !88
  %match.cmp168 = icmp eq i64 %tag164, %tag.val167, !dbg !88
  br i1 %match.cmp168, label %match.arm166, label %match.next169, !dbg !88

while.end:                                        ; preds = %while.cond
  %ids269 = load i64, ptr %ids, align 8, !dbg !90, !tbaa !6
  %r270 = load i64, ptr %r, align 8, !dbg !90, !tbaa !6
  %s.ptr271 = inttoptr i64 %r270 to ptr, !dbg !90
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr271, i32 0, i32 4, !dbg !90
  store i64 %ids269, ptr %field272, align 8, !dbg !90
  %addrs273 = load i64, ptr %addrs, align 8, !dbg !91, !tbaa !6
  %r274 = load i64, ptr %r, align 8, !dbg !91, !tbaa !6
  %s.ptr275 = inttoptr i64 %r274 to ptr, !dbg !91
  %field276 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr275, i32 0, i32 5, !dbg !91
  store i64 %addrs273, ptr %field276, align 8, !dbg !91
  %caps277 = load i64, ptr %caps, align 8, !dbg !92, !tbaa !6
  %r278 = load i64, ptr %r, align 8, !dbg !92, !tbaa !6
  %s.ptr279 = inttoptr i64 %r278 to ptr, !dbg !92
  %field280 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr279, i32 0, i32 6, !dbg !92
  store i64 %caps277, ptr %field280, align 8, !dbg !92
  %r281 = load i64, ptr %r, align 8, !dbg !93, !tbaa !6
  %s.ptr282 = inttoptr i64 %r281 to ptr, !dbg !93
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr282, i32 0, i32 0, !dbg !93
  store i64 1, ptr %field283, align 8, !dbg !93
  %r284 = load i64, ptr %r, align 8, !dbg !94, !tbaa !6
  ret i64 %r284, !dbg !94

match.end165:                                     ; preds = %match.next169, %match.arm166
  %match.val177 = load i64, ptr %match.res163, align 8, !dbg !95
  %wid178 = load i64, ptr %wid, align 8, !dbg !95, !tbaa !6
  %call179 = call i64 @len(i64 %wid178), !dbg !95
  %eq180 = icmp eq i64 %call179, 0, !dbg !95
  %eq.i64181 = zext i1 %eq180 to i64, !dbg !95
  %cond182 = trunc i64 %eq.i64181 to i1, !dbg !95
  br i1 %cond182, label %then183, label %else184, !dbg !95

match.arm166:                                     ; preds = %while.body
  %payload170 = ashr i64 %call162, 8, !dbg !88
  store i64 %payload170, ptr %wid, align 8, !dbg !96, !tbaa !6
  store i64 %payload170, ptr %match.res163, align 8, !dbg !96
  br label %match.end165, !dbg !96

match.next169:                                    ; preds = %while.body
  %tag.val172 = call i64 @Option.None(), !dbg !96
  %match.cmp173 = icmp eq i64 %tag164, %tag.val172, !dbg !96
  br i1 %match.cmp173, label %match.arm171, label %match.end165, !dbg !96

match.arm171:                                     ; preds = %match.next169
  %call174 = call i64 @rcp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call158), !dbg !95
  %call175 = call i64 @rcp_concat(i64 %call174, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !95
  %call176 = call i64 @rcp_fail(i64 %call175), !dbg !95
  ret i64 %call176, !dbg !95

then183:                                          ; preds = %match.end165
  %call186 = call i64 @rcp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call158), !dbg !97
  %call187 = call i64 @rcp_concat(i64 %call186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !97
  %call188 = call i64 @rcp_fail(i64 %call187), !dbg !97
  ret i64 %call188, !dbg !97

else184:                                          ; preds = %match.end165
  br label %merge185, !dbg !97

merge185:                                         ; preds = %else184
  %ids189 = load i64, ptr %ids, align 8, !dbg !97, !tbaa !6
  %ref190 = load ptr, ptr %ids, align 8, !dbg !97, !tbaa !57
  %wid191 = load i64, ptr %wid, align 8, !dbg !97, !tbaa !6
  %call192 = call i64 @name_in_list(ptr %ref190, i64 %wid191), !dbg !97
  %cond193 = trunc i64 %call192 to i1, !dbg !97
  br i1 %cond193, label %then194, label %else195, !dbg !97

then194:                                          ; preds = %merge185
  %wid197 = load i64, ptr %wid, align 8, !dbg !98, !tbaa !6
  %call198 = call i64 @rcp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %wid197), !dbg !98
  %call199 = call i64 @rcp_concat(i64 %call198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !98
  %call200 = call i64 @rcp_fail(i64 %call199), !dbg !98
  ret i64 %call200, !dbg !98

else195:                                          ; preds = %merge185
  br label %merge196, !dbg !98

merge196:                                         ; preds = %else195
  %addr = alloca i64, align 8, !dbg !99
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %addr, align 8, !dbg !99, !tbaa !6
    #dbg_declare(ptr %addr, !49, !DIExpression(), !100)
  %doc201 = load i64, ptr %doc, align 8, !dbg !99, !tbaa !6
  %ref202 = load ptr, ptr %doc, align 8, !dbg !99, !tbaa !57
  %i203 = load i64, ptr %i, align 8, !dbg !99, !tbaa !6
  %call204 = call i64 @toml_doc_aot_get_string(ptr %ref202, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %i203, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !99
  %match.res205 = alloca i64, align 8, !dbg !99
  store i64 0, ptr %match.res205, align 8, !dbg !99
  %tag206 = and i64 %call204, 255, !dbg !99
  %tag.val209 = call i64 @Option.Some(), !dbg !99
  %match.cmp210 = icmp eq i64 %tag206, %tag.val209, !dbg !99
  br i1 %match.cmp210, label %match.arm208, label %match.next211, !dbg !99

match.end207:                                     ; preds = %match.next211, %match.arm208
  %match.val220 = load i64, ptr %match.res205, align 8, !dbg !101
  %addr221 = load i64, ptr %addr, align 8, !dbg !101, !tbaa !6
  %call222 = call i64 @len(i64 %addr221), !dbg !101
  %eq223 = icmp eq i64 %call222, 0, !dbg !101
  %eq.i64224 = zext i1 %eq223 to i64, !dbg !101
  %cond225 = trunc i64 %eq.i64224 to i1, !dbg !101
  br i1 %cond225, label %then226, label %else227, !dbg !101

match.arm208:                                     ; preds = %merge196
  %payload212 = ashr i64 %call204, 8, !dbg !99
  store i64 %payload212, ptr %addr, align 8, !dbg !102, !tbaa !6
  store i64 %payload212, ptr %match.res205, align 8, !dbg !102
  br label %match.end207, !dbg !102

match.next211:                                    ; preds = %merge196
  %tag.val214 = call i64 @Option.None(), !dbg !102
  %match.cmp215 = icmp eq i64 %tag206, %tag.val214, !dbg !102
  br i1 %match.cmp215, label %match.arm213, label %match.end207, !dbg !102

match.arm213:                                     ; preds = %match.next211
  %wid216 = load i64, ptr %wid, align 8, !dbg !101, !tbaa !6
  %call217 = call i64 @rcp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %wid216), !dbg !101
  %call218 = call i64 @rcp_concat(i64 %call217, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !101
  %call219 = call i64 @rcp_fail(i64 %call218), !dbg !101
  ret i64 %call219, !dbg !101

then226:                                          ; preds = %match.end207
  %wid229 = load i64, ptr %wid, align 8, !dbg !103, !tbaa !6
  %call230 = call i64 @rcp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %wid229), !dbg !103
  %call231 = call i64 @rcp_concat(i64 %call230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !103
  %call232 = call i64 @rcp_fail(i64 %call231), !dbg !103
  ret i64 %call232, !dbg !103

else227:                                          ; preds = %match.end207
  br label %merge228, !dbg !103

merge228:                                         ; preds = %else227
  %cap = alloca i64, align 8, !dbg !104
  store i64 1, ptr %cap, align 8, !dbg !104, !tbaa !6
    #dbg_declare(ptr %cap, !50, !DIExpression(), !105)
  %doc233 = load i64, ptr %doc, align 8, !dbg !104, !tbaa !6
  %ref234 = load ptr, ptr %doc, align 8, !dbg !104, !tbaa !57
  %i235 = load i64, ptr %i, align 8, !dbg !104, !tbaa !6
  %call236 = call i64 @toml_doc_aot_get_int(ptr %ref234, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %i235, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !104
  %match.res237 = alloca i64, align 8, !dbg !104
  store i64 0, ptr %match.res237, align 8, !dbg !104
  %tag238 = and i64 %call236, 255, !dbg !104
  %tag.val241 = call i64 @Option.Some(), !dbg !104
  %match.cmp242 = icmp eq i64 %tag238, %tag.val241, !dbg !104
  br i1 %match.cmp242, label %match.arm240, label %match.next243, !dbg !104

match.end239:                                     ; preds = %match.arm255, %match.next243, %merge250
  %match.val258 = load i64, ptr %match.res237, align 8, !dbg !106
  %ids259 = load i64, ptr %ids, align 8, !dbg !106, !tbaa !6
  %wid260 = load i64, ptr %wid, align 8, !dbg !106, !tbaa !6
  %call261 = call i64 @List.push(i64 %ids259, i64 %wid260), !dbg !106
  %addrs262 = load i64, ptr %addrs, align 8, !dbg !106, !tbaa !6
  %addr263 = load i64, ptr %addr, align 8, !dbg !106, !tbaa !6
  %call264 = call i64 @List.push(i64 %addrs262, i64 %addr263), !dbg !106
  %caps265 = load i64, ptr %caps, align 8, !dbg !106, !tbaa !6
  %cap266 = load i64, ptr %cap, align 8, !dbg !106, !tbaa !6
  %call267 = call i64 @List.push(i64 %caps265, i64 %cap266), !dbg !106
  %i268 = load i64, ptr %i, align 8, !dbg !107, !tbaa !6
  %add = add i64 %i268, 1, !dbg !107
  store i64 %add, ptr %i, align 8, !dbg !107, !tbaa !6
  br label %while.cond, !dbg !107

match.arm240:                                     ; preds = %merge228
  %payload244 = ashr i64 %call236, 8, !dbg !104
  %le245 = icmp sle i64 %payload244, 0, !dbg !104
  %le.i64246 = zext i1 %le245 to i64, !dbg !104
  %cond247 = trunc i64 %le.i64246 to i1, !dbg !104
  br i1 %cond247, label %then248, label %else249, !dbg !104

match.next243:                                    ; preds = %merge228
  %tag.val256 = call i64 @Option.None(), !dbg !106
  %match.cmp257 = icmp eq i64 %tag238, %tag.val256, !dbg !106
  br i1 %match.cmp257, label %match.arm255, label %match.end239, !dbg !106

then248:                                          ; preds = %match.arm240
  %wid251 = load i64, ptr %wid, align 8, !dbg !108, !tbaa !6
  %call252 = call i64 @rcp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %wid251), !dbg !108
  %call253 = call i64 @rcp_concat(i64 %call252, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !108
  %call254 = call i64 @rcp_fail(i64 %call253), !dbg !108
  ret i64 %call254, !dbg !108

else249:                                          ; preds = %match.arm240
  br label %merge250, !dbg !108

merge250:                                         ; preds = %else249
  store i64 %payload244, ptr %cap, align 8, !dbg !106, !tbaa !6
  store i64 %payload244, ptr %match.res237, align 8, !dbg !106
  br label %match.end239, !dbg !106

match.arm255:                                     ; preds = %match.next243
  br label %match.end239, !dbg !106
}

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @List.len(i64)

declare i64 @len(i64)

declare i64 @List.push(i64, i64)

define i64 @parse_rbe_config_from_path(i64 %0) !dbg !109 {
entry:
  %path = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %path, align 8, !dbg !94
  %path1 = load i64, ptr %path, align 8, !dbg !114, !tbaa !6
  %call = call i64 @fs_read_file(i64 %path1), !dbg !114
  %rd = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %rd, align 8, !dbg !114
    #dbg_declare(ptr %rd, !111, !DIExpression(), !115)
  %call2 = call i64 @fs_read_ok(i64 %call), !dbg !114
  %not.cmp = icmp eq i64 %call2, 0, !dbg !114
  %not = zext i1 %not.cmp to i64, !dbg !114
  %cond = trunc i64 %not to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  %call3 = call i64 @fs_read_error_code(i64 %call), !dbg !116
  %code = alloca i64, align 8, !dbg !116
  store i64 %call3, ptr %code, align 8, !dbg !116
    #dbg_declare(ptr %code, !112, !DIExpression(), !117)
  %msg = alloca i64, align 8, !dbg !118
  %path4 = load i64, ptr %path, align 8, !dbg !118, !tbaa !6
  %call5 = call i64 @rcp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %path4), !dbg !118
  store i64 %call5, ptr %msg, align 8, !dbg !118, !tbaa !6
    #dbg_declare(ptr %msg, !113, !DIExpression(), !119)
  %msg6 = load i64, ptr %msg, align 8, !dbg !120, !tbaa !6
  %call7 = call i64 @rcp_concat(i64 %msg6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !120
  store i64 %call7, ptr %msg, align 8, !dbg !120, !tbaa !6
  %msg8 = load i64, ptr %msg, align 8, !dbg !121, !tbaa !6
  %call9 = call i64 @__vela_i64_to_string(i64 %call3), !dbg !121
  %call10 = call i64 @rcp_concat(i64 %msg8, i64 %call9), !dbg !121
  store i64 %call10, ptr %msg, align 8, !dbg !121, !tbaa !6
  %msg11 = load i64, ptr %msg, align 8, !dbg !122, !tbaa !6
  %call12 = call i64 @rcp_fail(i64 %msg11), !dbg !122
  ret i64 %call12, !dbg !122

else:                                             ; preds = %entry
  br label %merge, !dbg !122

merge:                                            ; preds = %else
  %call13 = call i64 @fs_read_contents(i64 %call), !dbg !123
  %call14 = call i64 @parse_rbe_config_from_text(i64 %call13), !dbg !123
  ret i64 %call14, !dbg !123
}

define i64 @rbe_config_parse_ok(i64 %0) !dbg !124 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %ok = load i64, ptr %field, align 8, !dbg !123
  ret i64 %ok, !dbg !123
}

define i64 @rbe_config_parse_error_msg(i64 %0) !dbg !125 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !123
  %error_msg = load i64, ptr %field, align 8, !dbg !123
  ret i64 %error_msg, !dbg !123
}

define i64 @rbe_config_parse_error_line(i64 %0) !dbg !126 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !123
  %error_line = load i64, ptr %field, align 8, !dbg !123
  ret i64 %error_line, !dbg !123
}

define i64 @rbe_config_parse_get_config(i64 %0) !dbg !127 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %config = load i64, ptr %field, align 8, !dbg !123
  ret i64 %config, !dbg !123
}

define i64 @rbe_config_parse_max_workers(i64 %0) !dbg !128 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %config = load i64, ptr %field, align 8, !dbg !123
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !123
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !123
  %max_workers = load i64, ptr %field3, align 8, !dbg !123
  ret i64 %max_workers, !dbg !123
}

define i64 @rbe_config_parse_max_retries(i64 %0) !dbg !129 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %config = load i64, ptr %field, align 8, !dbg !123
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !123
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !123
  %max_retries = load i64, ptr %field3, align 8, !dbg !123
  ret i64 %max_retries, !dbg !123
}

define i64 @rbe_config_parse_timeout_secs(i64 %0) !dbg !130 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %config = load i64, ptr %field, align 8, !dbg !123
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !123
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 2, !dbg !123
  %timeout_secs = load i64, ptr %field3, align 8, !dbg !123
  ret i64 %timeout_secs, !dbg !123
}

define i64 @rbe_config_parse_heartbeat_interval(i64 %0) !dbg !131 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %config = load i64, ptr %field, align 8, !dbg !123
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !123
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !123
  %heartbeat_interval = load i64, ptr %field3, align 8, !dbg !123
  ret i64 %heartbeat_interval, !dbg !123
}

define i64 @rbe_config_parse_artifact_cache_dir(i64 %0) !dbg !132 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  %config = load i64, ptr %field, align 8, !dbg !123
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !123
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 4, !dbg !123
  %artifact_cache_dir = load i64, ptr %field3, align 8, !dbg !123
  ret i64 %artifact_cache_dir, !dbg !123
}

define i64 @rbe_config_parse_worker_count(i64 %0) !dbg !133 {
entry:
  %r = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %r, align 8, !dbg !123
  %r1 = load i64, ptr %r, align 8, !dbg !134, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !134
  %worker_ids = load i64, ptr %field, align 8, !dbg !134
  %call = call i64 @List.len(i64 %worker_ids), !dbg !134
  ret i64 %call, !dbg !134
}

define i64 @rbe_config_parse_worker_id_at(i64 %0, i64 %1) !dbg !135 {
entry:
  %r = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %r, align 8, !dbg !134
  %i = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %i, align 8, !dbg !134
  %r1 = load i64, ptr %r, align 8, !dbg !138, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !138
  %worker_ids = load i64, ptr %field, align 8, !dbg !138
  %xs = alloca i64, align 8, !dbg !138
  store i64 %worker_ids, ptr %xs, align 8, !dbg !138
    #dbg_declare(ptr %xs, !137, !DIExpression(), !139)
  %i2 = load i64, ptr %i, align 8, !dbg !138, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !138
  %lt.i64 = zext i1 %lt to i64, !dbg !138
  %or.l = trunc i64 %lt.i64 to i1, !dbg !138
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !138

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !138, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %worker_ids), !dbg !138
  %ge = icmp sge i64 %i3, %tlen, !dbg !138
  %ge.i64 = zext i1 %ge to i64, !dbg !138
  br label %or.merge, !dbg !138

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !138
  %cond = trunc i64 %or to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !140

else:                                             ; preds = %or.merge
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !141, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids, i64 %i4), !dbg !141
  ret i64 %tget, !dbg !141
}

define i64 @rbe_config_parse_worker_address_at(i64 %0, i64 %1) !dbg !142 {
entry:
  %r = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %r, align 8, !dbg !141
  %i = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %i, align 8, !dbg !141
  %r1 = load i64, ptr %r, align 8, !dbg !145, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !145
  %worker_addresses = load i64, ptr %field, align 8, !dbg !145
  %xs = alloca i64, align 8, !dbg !145
  store i64 %worker_addresses, ptr %xs, align 8, !dbg !145
    #dbg_declare(ptr %xs, !144, !DIExpression(), !146)
  %i2 = load i64, ptr %i, align 8, !dbg !145, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !145
  %lt.i64 = zext i1 %lt to i64, !dbg !145
  %or.l = trunc i64 %lt.i64 to i1, !dbg !145
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !145

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !145, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %worker_addresses), !dbg !145
  %ge = icmp sge i64 %i3, %tlen, !dbg !145
  %ge.i64 = zext i1 %ge to i64, !dbg !145
  br label %or.merge, !dbg !145

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !145
  %cond = trunc i64 %or to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !147

else:                                             ; preds = %or.merge
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !148, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %worker_addresses, i64 %i4), !dbg !148
  ret i64 %tget, !dbg !148
}

define i64 @rbe_config_parse_worker_capacity_at(i64 %0, i64 %1) !dbg !149 {
entry:
  %r = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %r, align 8, !dbg !148
  %i = alloca i64, align 8, !dbg !148
  store i64 %1, ptr %i, align 8, !dbg !148
  %r1 = load i64, ptr %r, align 8, !dbg !152, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !152
  %worker_capacities = load i64, ptr %field, align 8, !dbg !152
  %xs = alloca i64, align 8, !dbg !152
  store i64 %worker_capacities, ptr %xs, align 8, !dbg !152
    #dbg_declare(ptr %xs, !151, !DIExpression(), !153)
  %i2 = load i64, ptr %i, align 8, !dbg !152, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !152
  %lt.i64 = zext i1 %lt to i64, !dbg !152
  %or.l = trunc i64 %lt.i64 to i1, !dbg !152
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !152

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !152, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %worker_capacities), !dbg !152
  %ge = icmp sge i64 %i3, %tlen, !dbg !152
  %ge.i64 = zext i1 %ge to i64, !dbg !152
  br label %or.merge, !dbg !152

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !152
  %cond = trunc i64 %or to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !154

else:                                             ; preds = %or.merge
  br label %merge, !dbg !154

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !155, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %worker_capacities, i64 %i4), !dbg !155
  ret i64 %tget, !dbg !155
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/rbe_config_parse.vl", directory: ".")
!2 = distinct !DISubprogram(name: "rcp_concat", linkageName: "rcp_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 56, column: 46, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "rcp_empty", linkageName: "rcp_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 59, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "rcp_fail", linkageName: "rcp_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "r", scope: !12, file: !1, line: 71, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocation(line: 71, column: 5, scope: !12)
!17 = !DILocation(line: 71, scope: !12)
!18 = !DILocation(line: 72, column: 17, scope: !12)
!19 = !DILocation(line: 73, column: 5, scope: !12)
!20 = distinct !DISubprogram(name: "opt_str", linkageName: "opt_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 79, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "opt_int", linkageName: "opt_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 83, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "name_in_list", linkageName: "name_in_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27}
!26 = !DILocalVariable(name: "xs_local", scope: !24, file: !1, line: 87, type: !15)
!27 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 88, type: !15)
!28 = !DILocation(line: 87, column: 5, scope: !24)
!29 = !DILocation(line: 87, scope: !24)
!30 = !DILocation(line: 88, column: 5, scope: !24)
!31 = !DILocation(line: 88, scope: !24)
!32 = !DILocation(line: 89, column: 5, scope: !24)
!33 = !DILocation(line: 93, column: 5, scope: !24)
!34 = !DILocation(line: 90, column: 34, scope: !24)
!35 = !DILocation(line: 91, column: 11, scope: !24)
!36 = distinct !DISubprogram(name: "parse_rbe_config_from_text", linkageName: "parse_rbe_config_from_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50}
!38 = !DILocalVariable(name: "r", scope: !36, file: !1, line: 99, type: !15)
!39 = !DILocalVariable(name: "doc", scope: !36, file: !1, line: 100, type: !15)
!40 = !DILocalVariable(name: "err", scope: !36, file: !1, line: 101, type: !15)
!41 = !DILocalVariable(name: "cfg", scope: !36, file: !1, line: 108, type: !15)
!42 = !DILocalVariable(name: "wcount", scope: !36, file: !1, line: 158, type: !15)
!43 = !DILocalVariable(name: "ids", scope: !36, file: !1, line: 159, type: !15)
!44 = !DILocalVariable(name: "addrs", scope: !36, file: !1, line: 160, type: !15)
!45 = !DILocalVariable(name: "caps", scope: !36, file: !1, line: 161, type: !15)
!46 = !DILocalVariable(name: "i", scope: !36, file: !1, line: 162, type: !15)
!47 = !DILocalVariable(name: "idx_str", scope: !36, file: !1, line: 164, type: !15)
!48 = !DILocalVariable(name: "wid", scope: !36, file: !1, line: 165, type: !15)
!49 = !DILocalVariable(name: "addr", scope: !36, file: !1, line: 178, type: !15)
!50 = !DILocalVariable(name: "cap", scope: !36, file: !1, line: 188, type: !15)
!51 = !DILocation(line: 99, column: 5, scope: !36)
!52 = !DILocation(line: 99, scope: !36)
!53 = !DILocation(line: 100, column: 5, scope: !36)
!54 = !DILocation(line: 100, scope: !36)
!55 = !DILocation(line: 101, column: 5, scope: !36)
!56 = !DILocation(line: 101, scope: !36)
!57 = !{!58, !58, i64 0}
!58 = !{!"vela_ptr", !8, i64 0}
!59 = !DILocation(line: 103, column: 21, scope: !36)
!60 = !DILocation(line: 104, column: 22, scope: !36)
!61 = !DILocation(line: 105, column: 9, scope: !36)
!62 = !DILocation(line: 108, column: 5, scope: !36)
!63 = !DILocation(line: 108, scope: !36)
!64 = !DILocation(line: 115, column: 29, scope: !36)
!65 = !DILocation(line: 113, column: 17, scope: !36)
!66 = !DILocation(line: 124, column: 29, scope: !36)
!67 = !DILocation(line: 122, column: 17, scope: !36)
!68 = !DILocation(line: 133, column: 30, scope: !36)
!69 = !DILocation(line: 131, column: 17, scope: !36)
!70 = !DILocation(line: 142, column: 36, scope: !36)
!71 = !DILocation(line: 140, column: 17, scope: !36)
!72 = !DILocation(line: 151, column: 36, scope: !36)
!73 = !DILocation(line: 156, column: 14, scope: !36)
!74 = !DILocation(line: 158, column: 5, scope: !36)
!75 = !DILocation(line: 158, scope: !36)
!76 = !DILocation(line: 159, column: 5, scope: !36)
!77 = !DILocation(line: 159, scope: !36)
!78 = !DILocation(line: 160, column: 5, scope: !36)
!79 = !DILocation(line: 160, scope: !36)
!80 = !DILocation(line: 161, column: 5, scope: !36)
!81 = !DILocation(line: 161, scope: !36)
!82 = !DILocation(line: 162, column: 5, scope: !36)
!83 = !DILocation(line: 162, scope: !36)
!84 = !DILocation(line: 163, column: 5, scope: !36)
!85 = !DILocation(line: 149, column: 17, scope: !36)
!86 = !DILocation(line: 164, column: 9, scope: !36)
!87 = !DILocation(line: 164, scope: !36)
!88 = !DILocation(line: 165, column: 9, scope: !36)
!89 = !DILocation(line: 165, scope: !36)
!90 = !DILocation(line: 204, column: 18, scope: !36)
!91 = !DILocation(line: 205, column: 24, scope: !36)
!92 = !DILocation(line: 206, column: 25, scope: !36)
!93 = !DILocation(line: 207, column: 10, scope: !36)
!94 = !DILocation(line: 208, column: 5, scope: !36)
!95 = !DILocation(line: 169, column: 17, scope: !36)
!96 = !DILocation(line: 167, column: 37, scope: !36)
!97 = !DILocation(line: 173, column: 13, scope: !36)
!98 = !DILocation(line: 176, column: 13, scope: !36)
!99 = !DILocation(line: 178, column: 9, scope: !36)
!100 = !DILocation(line: 178, scope: !36)
!101 = !DILocation(line: 182, column: 17, scope: !36)
!102 = !DILocation(line: 180, column: 38, scope: !36)
!103 = !DILocation(line: 186, column: 13, scope: !36)
!104 = !DILocation(line: 188, column: 9, scope: !36)
!105 = !DILocation(line: 188, scope: !36)
!106 = !DILocation(line: 194, column: 21, scope: !36)
!107 = !DILocation(line: 201, column: 11, scope: !36)
!108 = !DILocation(line: 192, column: 21, scope: !36)
!109 = distinct !DISubprogram(name: "parse_rbe_config_from_path", linkageName: "parse_rbe_config_from_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113}
!111 = !DILocalVariable(name: "rd", scope: !109, file: !1, line: 212, type: !15)
!112 = !DILocalVariable(name: "code", scope: !109, file: !1, line: 214, type: !15)
!113 = !DILocalVariable(name: "msg", scope: !109, file: !1, line: 215, type: !15)
!114 = !DILocation(line: 212, column: 5, scope: !109)
!115 = !DILocation(line: 212, scope: !109)
!116 = !DILocation(line: 214, column: 9, scope: !109)
!117 = !DILocation(line: 214, scope: !109)
!118 = !DILocation(line: 215, column: 9, scope: !109)
!119 = !DILocation(line: 215, scope: !109)
!120 = !DILocation(line: 216, column: 13, scope: !109)
!121 = !DILocation(line: 217, column: 13, scope: !109)
!122 = !DILocation(line: 218, column: 9, scope: !109)
!123 = !DILocation(line: 220, column: 5, scope: !109)
!124 = distinct !DISubprogram(name: "rbe_config_parse_ok", linkageName: "rbe_config_parse_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = distinct !DISubprogram(name: "rbe_config_parse_error_msg", linkageName: "rbe_config_parse_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = distinct !DISubprogram(name: "rbe_config_parse_error_line", linkageName: "rbe_config_parse_error_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = distinct !DISubprogram(name: "rbe_config_parse_get_config", linkageName: "rbe_config_parse_get_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = distinct !DISubprogram(name: "rbe_config_parse_max_workers", linkageName: "rbe_config_parse_max_workers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = distinct !DISubprogram(name: "rbe_config_parse_max_retries", linkageName: "rbe_config_parse_max_retries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = distinct !DISubprogram(name: "rbe_config_parse_timeout_secs", linkageName: "rbe_config_parse_timeout_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = distinct !DISubprogram(name: "rbe_config_parse_heartbeat_interval", linkageName: "rbe_config_parse_heartbeat_interval", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = distinct !DISubprogram(name: "rbe_config_parse_artifact_cache_dir", linkageName: "rbe_config_parse_artifact_cache_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = distinct !DISubprogram(name: "rbe_config_parse_worker_count", linkageName: "rbe_config_parse_worker_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 237, column: 5, scope: !133)
!135 = distinct !DISubprogram(name: "rbe_config_parse_worker_id_at", linkageName: "rbe_config_parse_worker_id_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137}
!137 = !DILocalVariable(name: "xs", scope: !135, file: !1, line: 241, type: !15)
!138 = !DILocation(line: 241, column: 5, scope: !135)
!139 = !DILocation(line: 241, scope: !135)
!140 = !DILocation(line: 242, column: 33, scope: !135)
!141 = !DILocation(line: 243, column: 5, scope: !135)
!142 = distinct !DISubprogram(name: "rbe_config_parse_worker_address_at", linkageName: "rbe_config_parse_worker_address_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144}
!144 = !DILocalVariable(name: "xs", scope: !142, file: !1, line: 247, type: !15)
!145 = !DILocation(line: 247, column: 5, scope: !142)
!146 = !DILocation(line: 247, scope: !142)
!147 = !DILocation(line: 248, column: 33, scope: !142)
!148 = !DILocation(line: 249, column: 5, scope: !142)
!149 = distinct !DISubprogram(name: "rbe_config_parse_worker_capacity_at", linkageName: "rbe_config_parse_worker_capacity_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151}
!151 = !DILocalVariable(name: "xs", scope: !149, file: !1, line: 253, type: !15)
!152 = !DILocation(line: 253, column: 5, scope: !149)
!153 = !DILocation(line: 253, scope: !149)
!154 = !DILocation(line: 254, column: 33, scope: !149)
!155 = !DILocation(line: 255, column: 5, scope: !149)
