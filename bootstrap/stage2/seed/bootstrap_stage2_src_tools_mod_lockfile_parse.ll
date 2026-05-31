; ModuleID = 'bootstrap/stage2/src/tools/mod/lockfile_parse.vl'
source_filename = "bootstrap/stage2/src/tools/mod/lockfile_parse.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"registry\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"git\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"local\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"vendored\00" }>
@.vstr.5 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"lockfile package[\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"] missing \00" }>
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"schema_version\00" }>
@.vstr.12 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"vela_version\00" }>
@.vstr.13 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"generated_at\00" }>
@.vstr.14 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"checksum.hash\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"version\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"version\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"source\00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"source\00" }>
@.vstr.28 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"unknown lockfile source: \00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"checksum\00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.33 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependencies\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"could not read lockfile: \00" }>

define i64 @LockfileParseResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @LockfileParseResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockfileParseResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @LockfileParseResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockfileParseResult.__field_get_lockfile(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %lockfile = load i64, ptr %f.ptr, align 8
  ret i64 %lockfile
}

define i64 @LockfileParseResult.__field_set_lockfile(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

declare i64 @toml_parse_into(i64, i64, i64)

declare i64 @toml_doc_get_int(i64, i64)

declare i64 @toml_doc_get_string(i64, i64)

declare i64 @toml_doc_aot_count(i64, i64)

declare i64 @toml_doc_aot_get_string(i64, i64, i64, i64)

declare i64 @toml_doc_aot_get_string_array(i64, i64, i64, i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

define internal i64 @empty_lockfile_parse_result() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !5
  %call = call i64 @new_lockfile(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %call, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @new_lockfile()

define internal i64 @lockfile_parse_source_code(i64 %0) !dbg !6 {
entry:
  %text = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %text, align 8, !dbg !5
  %text1 = load i64, ptr %text, align 8, !dbg !5, !tbaa !7
  %streq = call i64 @str_eq(i64 %text1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !5
  %cond = trunc i64 %streq to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 0, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %text2 = load i64, ptr %text, align 8, !dbg !11, !tbaa !7
  %streq3 = call i64 @str_eq(i64 %text2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !11
  %cond4 = trunc i64 %streq3 to i1, !dbg !11
  br i1 %cond4, label %then5, label %else6, !dbg !11

then5:                                            ; preds = %merge
  ret i64 1, !dbg !12

else6:                                            ; preds = %merge
  br label %merge7, !dbg !12

merge7:                                           ; preds = %else6
  %text8 = load i64, ptr %text, align 8, !dbg !12, !tbaa !7
  %streq9 = call i64 @str_eq(i64 %text8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !12
  %cond10 = trunc i64 %streq9 to i1, !dbg !12
  br i1 %cond10, label %then11, label %else12, !dbg !12

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !13

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !13

merge13:                                          ; preds = %else12
  %text14 = load i64, ptr %text, align 8, !dbg !13, !tbaa !7
  %streq15 = call i64 @str_eq(i64 %text14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !13
  %cond16 = trunc i64 %streq15 to i1, !dbg !13
  br i1 %cond16, label %then17, label %else18, !dbg !13

then17:                                           ; preds = %merge13
  ret i64 3, !dbg !14

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !14

merge19:                                          ; preds = %else18
  ret i64 -1, !dbg !15
}

declare i64 @str_eq(i64, i64)

define internal i64 @lockfile_parse_missing(i64 %0, i64 %1) !dbg !16 {
entry:
  %i = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %i, align 8, !dbg !15
  %key = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %key, align 8, !dbg !15
  %r = alloca i64, align 8, !dbg !20
  %call = call i64 @empty_lockfile_parse_result(), !dbg !20
  store i64 %call, ptr %r, align 8, !dbg !20, !tbaa !7
    #dbg_declare(ptr %r, !18, !DIExpression(), !21)
  %i1 = load i64, ptr %i, align 8, !dbg !22, !tbaa !7
  %istr = call i64 @__vela_i64_to_string(i64 %i1), !dbg !22
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr), !dbg !22
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !22
  %key3 = load i64, ptr %key, align 8, !dbg !22, !tbaa !7
  %concat4 = call i64 @__vela_string_concat(i64 %concat2, i64 %key3), !dbg !22
  %r5 = load i64, ptr %r, align 8, !dbg !22, !tbaa !7
  %s.ptr = inttoptr i64 %r5 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !22
  store i64 %concat4, ptr %field, align 8, !dbg !22
  %r6 = load i64, ptr %r, align 8, !dbg !23, !tbaa !7
  ret i64 %r6, !dbg !23
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @lockfile_parse_ok(i64 %0) !dbg !24 {
entry:
  %r = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %r, align 8, !dbg !23
  %r1 = load i64, ptr %r, align 8, !dbg !25, !tbaa !7
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %ok = load i64, ptr %field, align 8, !dbg !25
  ret i64 %ok, !dbg !25
}

define i64 @lockfile_parse_error_msg(i64 %0) !dbg !26 {
entry:
  %r = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %r, align 8, !dbg !25
  %r1 = load i64, ptr %r, align 8, !dbg !27, !tbaa !7
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  %error_msg = load i64, ptr %field, align 8, !dbg !27
  ret i64 %error_msg, !dbg !27
}

define i64 @lockfile_parse_get(i64 %0) !dbg !28 {
entry:
  %r = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %r, align 8, !dbg !27
  %r1 = load i64, ptr %r, align 8, !dbg !29, !tbaa !7
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !29
  %lockfile = load i64, ptr %field, align 8, !dbg !29
  ret i64 %lockfile, !dbg !29
}

define i64 @parse_lockfile_from_text(i64 %0) !dbg !30 {
entry:
  %text = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %text, align 8, !dbg !29
  %r = alloca i64, align 8, !dbg !53
  %call = call i64 @empty_lockfile_parse_result(), !dbg !53
  store i64 %call, ptr %r, align 8, !dbg !53, !tbaa !7
    #dbg_declare(ptr %r, !32, !DIExpression(), !54)
  %doc = alloca i64, align 8, !dbg !55
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %call1 = call i64 @List.new(), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %call1, ptr %field, align 8, !dbg !55
  %call2 = call i64 @List.new(), !dbg !55
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %call2, ptr %field3, align 8, !dbg !55
  %call4 = call i64 @List.new(), !dbg !55
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %call4, ptr %field5, align 8, !dbg !55
  %call6 = call i64 @List.new(), !dbg !55
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %call6, ptr %field7, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  store i64 %struct.i64, ptr %doc, align 8, !dbg !55, !tbaa !7
    #dbg_declare(ptr %doc, !33, !DIExpression(), !56)
  %err = alloca i64, align 8, !dbg !57
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !57
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !57
  store i64 0, ptr %field9, align 8, !dbg !57
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !57
  store i64 0, ptr %field10, align 8, !dbg !57
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !57
  %struct.i6412 = ptrtoint ptr %struct8 to i64, !dbg !57
  store i64 %struct.i6412, ptr %err, align 8, !dbg !57, !tbaa !7
    #dbg_declare(ptr %err, !34, !DIExpression(), !58)
  %text13 = load i64, ptr %text, align 8, !dbg !57, !tbaa !7
  %doc14 = load i64, ptr %doc, align 8, !dbg !57, !tbaa !7
  %ref = load ptr, ptr %doc, align 8, !dbg !57, !tbaa !59
  %err15 = load i64, ptr %err, align 8, !dbg !57, !tbaa !7
  %ref16 = load ptr, ptr %err, align 8, !dbg !57, !tbaa !59
  %call17 = call i64 @toml_parse_into(i64 %text13, ptr %ref, ptr %ref16), !dbg !57
  %not.cmp = icmp eq i64 %call17, 0, !dbg !57
  %not = zext i1 %not.cmp to i64, !dbg !57
  %cond = trunc i64 %not to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  %err18 = load i64, ptr %err, align 8, !dbg !61, !tbaa !7
  %s.ptr = inttoptr i64 %err18 to ptr, !dbg !61
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !61
  %message = load i64, ptr %field19, align 8, !dbg !61
  %r20 = load i64, ptr %r, align 8, !dbg !61, !tbaa !7
  %s.ptr21 = inttoptr i64 %r20 to ptr, !dbg !61
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !61
  store i64 %message, ptr %field22, align 8, !dbg !61
  %r23 = load i64, ptr %r, align 8, !dbg !62, !tbaa !7
  ret i64 %r23, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %schema_version = alloca i64, align 8, !dbg !63
  store i64 1, ptr %schema_version, align 8, !dbg !63, !tbaa !7
    #dbg_declare(ptr %schema_version, !35, !DIExpression(), !64)
  %vela_version = alloca i64, align 8, !dbg !65
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %vela_version, align 8, !dbg !65, !tbaa !7
    #dbg_declare(ptr %vela_version, !36, !DIExpression(), !66)
  %generated_at = alloca i64, align 8, !dbg !67
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %generated_at, align 8, !dbg !67, !tbaa !7
    #dbg_declare(ptr %generated_at, !37, !DIExpression(), !68)
  %checksum = alloca i64, align 8, !dbg !69
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %checksum, align 8, !dbg !69, !tbaa !7
    #dbg_declare(ptr %checksum, !38, !DIExpression(), !70)
  %entry_names = alloca i64, align 8, !dbg !71
  %call24 = call i64 @List.new(), !dbg !71
  store i64 %call24, ptr %entry_names, align 8, !dbg !71, !tbaa !7
    #dbg_declare(ptr %entry_names, !39, !DIExpression(), !72)
  %entry_versions = alloca i64, align 8, !dbg !73
  %call25 = call i64 @List.new(), !dbg !73
  store i64 %call25, ptr %entry_versions, align 8, !dbg !73, !tbaa !7
    #dbg_declare(ptr %entry_versions, !40, !DIExpression(), !74)
  %entry_checksums = alloca i64, align 8, !dbg !75
  %call26 = call i64 @List.new(), !dbg !75
  store i64 %call26, ptr %entry_checksums, align 8, !dbg !75, !tbaa !7
    #dbg_declare(ptr %entry_checksums, !41, !DIExpression(), !76)
  %entry_sources = alloca i64, align 8, !dbg !77
  %call27 = call i64 @List.new(), !dbg !77
  store i64 %call27, ptr %entry_sources, align 8, !dbg !77, !tbaa !7
    #dbg_declare(ptr %entry_sources, !42, !DIExpression(), !78)
  %entry_urls = alloca i64, align 8, !dbg !79
  %call28 = call i64 @List.new(), !dbg !79
  store i64 %call28, ptr %entry_urls, align 8, !dbg !79, !tbaa !7
    #dbg_declare(ptr %entry_urls, !43, !DIExpression(), !80)
  %doc29 = load i64, ptr %doc, align 8, !dbg !79, !tbaa !7
  %ref30 = load ptr, ptr %doc, align 8, !dbg !79, !tbaa !59
  %call31 = call i64 @toml_doc_get_int(ptr %ref30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !79
  %match.res = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res, align 8, !dbg !79
  %tag = and i64 %call31, 255, !dbg !79
  %tag.val = call i64 @Option.Some(), !dbg !79
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !79
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !79

match.end:                                        ; preds = %match.arm32, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !81
  %doc35 = load i64, ptr %doc, align 8, !dbg !81, !tbaa !7
  %ref36 = load ptr, ptr %doc, align 8, !dbg !81, !tbaa !59
  %call37 = call i64 @toml_doc_get_string(ptr %ref36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !81
  %match.res38 = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res38, align 8, !dbg !81
  %tag39 = and i64 %call37, 255, !dbg !81
  %tag.val42 = call i64 @Option.Some(), !dbg !81
  %match.cmp43 = icmp eq i64 %tag39, %tag.val42, !dbg !81
  br i1 %match.cmp43, label %match.arm41, label %match.next44, !dbg !81

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %call31, 8, !dbg !79
  store i64 %payload, ptr %schema_version, align 8, !dbg !81, !tbaa !7
  store i64 %payload, ptr %match.res, align 8, !dbg !81
  br label %match.end, !dbg !81

match.next:                                       ; preds = %merge
  %tag.val33 = call i64 @Option.None(), !dbg !81
  %match.cmp34 = icmp eq i64 %tag, %tag.val33, !dbg !81
  br i1 %match.cmp34, label %match.arm32, label %match.end, !dbg !81

match.arm32:                                      ; preds = %match.next
  br label %match.end, !dbg !81

match.end40:                                      ; preds = %match.arm46, %match.next44, %match.arm41
  %match.val49 = load i64, ptr %match.res38, align 8, !dbg !82
  %doc50 = load i64, ptr %doc, align 8, !dbg !82, !tbaa !7
  %ref51 = load ptr, ptr %doc, align 8, !dbg !82, !tbaa !59
  %call52 = call i64 @toml_doc_get_string(ptr %ref51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !82
  %match.res53 = alloca i64, align 8, !dbg !82
  store i64 0, ptr %match.res53, align 8, !dbg !82
  %tag54 = and i64 %call52, 255, !dbg !82
  %tag.val57 = call i64 @Option.Some(), !dbg !82
  %match.cmp58 = icmp eq i64 %tag54, %tag.val57, !dbg !82
  br i1 %match.cmp58, label %match.arm56, label %match.next59, !dbg !82

match.arm41:                                      ; preds = %match.end
  %payload45 = ashr i64 %call37, 8, !dbg !81
  store i64 %payload45, ptr %vela_version, align 8, !dbg !82, !tbaa !7
  store i64 %payload45, ptr %match.res38, align 8, !dbg !82
  br label %match.end40, !dbg !82

match.next44:                                     ; preds = %match.end
  %tag.val47 = call i64 @Option.None(), !dbg !82
  %match.cmp48 = icmp eq i64 %tag39, %tag.val47, !dbg !82
  br i1 %match.cmp48, label %match.arm46, label %match.end40, !dbg !82

match.arm46:                                      ; preds = %match.next44
  br label %match.end40, !dbg !82

match.end55:                                      ; preds = %match.arm61, %match.next59, %match.arm56
  %match.val64 = load i64, ptr %match.res53, align 8, !dbg !83
  %doc65 = load i64, ptr %doc, align 8, !dbg !83, !tbaa !7
  %ref66 = load ptr, ptr %doc, align 8, !dbg !83, !tbaa !59
  %call67 = call i64 @toml_doc_get_string(ptr %ref66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !83
  %match.res68 = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res68, align 8, !dbg !83
  %tag69 = and i64 %call67, 255, !dbg !83
  %tag.val72 = call i64 @Option.Some(), !dbg !83
  %match.cmp73 = icmp eq i64 %tag69, %tag.val72, !dbg !83
  br i1 %match.cmp73, label %match.arm71, label %match.next74, !dbg !83

match.arm56:                                      ; preds = %match.end40
  %payload60 = ashr i64 %call52, 8, !dbg !82
  store i64 %payload60, ptr %generated_at, align 8, !dbg !83, !tbaa !7
  store i64 %payload60, ptr %match.res53, align 8, !dbg !83
  br label %match.end55, !dbg !83

match.next59:                                     ; preds = %match.end40
  %tag.val62 = call i64 @Option.None(), !dbg !83
  %match.cmp63 = icmp eq i64 %tag54, %tag.val62, !dbg !83
  br i1 %match.cmp63, label %match.arm61, label %match.end55, !dbg !83

match.arm61:                                      ; preds = %match.next59
  br label %match.end55, !dbg !83

match.end70:                                      ; preds = %match.arm76, %match.next74, %match.arm71
  %match.val79 = load i64, ptr %match.res68, align 8, !dbg !84
  %doc80 = load i64, ptr %doc, align 8, !dbg !85, !tbaa !7
  %ref81 = load ptr, ptr %doc, align 8, !dbg !85, !tbaa !59
  %call82 = call i64 @toml_doc_aot_count(ptr %ref81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !85
  %pkg_count = alloca i64, align 8, !dbg !85
  store i64 %call82, ptr %pkg_count, align 8, !dbg !85
    #dbg_declare(ptr %pkg_count, !44, !DIExpression(), !86)
  %i = alloca i64, align 8, !dbg !87
  store i64 0, ptr %i, align 8, !dbg !87, !tbaa !7
    #dbg_declare(ptr %i, !45, !DIExpression(), !88)
  br label %while.cond, !dbg !89

match.arm71:                                      ; preds = %match.end55
  %payload75 = ashr i64 %call67, 8, !dbg !83
  store i64 %payload75, ptr %checksum, align 8, !dbg !84, !tbaa !7
  store i64 %payload75, ptr %match.res68, align 8, !dbg !84
  br label %match.end70, !dbg !84

match.next74:                                     ; preds = %match.end55
  %tag.val77 = call i64 @Option.None(), !dbg !84
  %match.cmp78 = icmp eq i64 %tag69, %tag.val77, !dbg !84
  br i1 %match.cmp78, label %match.arm76, label %match.end70, !dbg !84

match.arm76:                                      ; preds = %match.next74
  br label %match.end70, !dbg !84

while.cond:                                       ; preds = %match.end174, %match.end70
  %i83 = load i64, ptr %i, align 8, !dbg !89, !tbaa !7
  %lt = icmp slt i64 %i83, %call82, !dbg !89
  %lt.i64 = zext i1 %lt to i64, !dbg !89
  %cond84 = trunc i64 %lt.i64 to i1, !dbg !89
  br i1 %cond84, label %while.body, label %while.end, !dbg !89

while.body:                                       ; preds = %while.cond
  %name = alloca i64, align 8, !dbg !90
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !90, !tbaa !7
    #dbg_declare(ptr %name, !46, !DIExpression(), !91)
  %doc85 = load i64, ptr %doc, align 8, !dbg !90, !tbaa !7
  %ref86 = load ptr, ptr %doc, align 8, !dbg !90, !tbaa !59
  %i87 = load i64, ptr %i, align 8, !dbg !90, !tbaa !7
  %call88 = call i64 @toml_doc_aot_get_string(ptr %ref86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %i87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !90
  %match.res89 = alloca i64, align 8, !dbg !90
  store i64 0, ptr %match.res89, align 8, !dbg !90
  %tag90 = and i64 %call88, 255, !dbg !90
  %tag.val93 = call i64 @Option.Some(), !dbg !90
  %match.cmp94 = icmp eq i64 %tag90, %tag.val93, !dbg !90
  br i1 %match.cmp94, label %match.arm92, label %match.next95, !dbg !90

while.end:                                        ; preds = %while.cond
  %struct198 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %schema_version199 = load i64, ptr %schema_version, align 8, !dbg !92, !tbaa !7
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 0, !dbg !92
  store i64 %schema_version199, ptr %field200, align 8, !dbg !92
  %vela_version201 = load i64, ptr %vela_version, align 8, !dbg !92, !tbaa !7
  %field202 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 1, !dbg !92
  store i64 %vela_version201, ptr %field202, align 8, !dbg !92
  %entry_names203 = load i64, ptr %entry_names, align 8, !dbg !92, !tbaa !7
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 2, !dbg !92
  store i64 %entry_names203, ptr %field204, align 8, !dbg !92
  %entry_versions205 = load i64, ptr %entry_versions, align 8, !dbg !92, !tbaa !7
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 3, !dbg !92
  store i64 %entry_versions205, ptr %field206, align 8, !dbg !92
  %entry_checksums207 = load i64, ptr %entry_checksums, align 8, !dbg !92, !tbaa !7
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 4, !dbg !92
  store i64 %entry_checksums207, ptr %field208, align 8, !dbg !92
  %entry_sources209 = load i64, ptr %entry_sources, align 8, !dbg !92, !tbaa !7
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 5, !dbg !92
  store i64 %entry_sources209, ptr %field210, align 8, !dbg !92
  %entry_urls211 = load i64, ptr %entry_urls, align 8, !dbg !92, !tbaa !7
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 6, !dbg !92
  store i64 %entry_urls211, ptr %field212, align 8, !dbg !92
  %generated_at213 = load i64, ptr %generated_at, align 8, !dbg !92, !tbaa !7
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 7, !dbg !92
  store i64 %generated_at213, ptr %field214, align 8, !dbg !92
  %checksum215 = load i64, ptr %checksum, align 8, !dbg !92, !tbaa !7
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct198, i32 0, i32 8, !dbg !92
  store i64 %checksum215, ptr %field216, align 8, !dbg !92
  %struct.i64217 = ptrtoint ptr %struct198 to i64, !dbg !92
  %lf = alloca i64, align 8, !dbg !92
  store i64 %struct.i64217, ptr %lf, align 8, !dbg !92
    #dbg_declare(ptr %lf, !51, !DIExpression(), !93)
  %call218 = call i64 @validate_lockfile(i64 %struct.i64217), !dbg !94
  %validation = alloca i64, align 8, !dbg !94
  store i64 %call218, ptr %validation, align 8, !dbg !94
    #dbg_declare(ptr %validation, !52, !DIExpression(), !95)
  %streq = call i64 @str_eq(i64 %call218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !94
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !94
  %strne = zext i1 %strne.cmp to i64, !dbg !94
  %cond219 = trunc i64 %strne to i1, !dbg !94
  br i1 %cond219, label %then220, label %else221, !dbg !94

match.end91:                                      ; preds = %match.next95, %match.arm92
  %match.val102 = load i64, ptr %match.res89, align 8, !dbg !96
  %version = alloca i64, align 8, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %version, align 8, !dbg !97, !tbaa !7
    #dbg_declare(ptr %version, !47, !DIExpression(), !98)
  %doc103 = load i64, ptr %doc, align 8, !dbg !97, !tbaa !7
  %ref104 = load ptr, ptr %doc, align 8, !dbg !97, !tbaa !59
  %i105 = load i64, ptr %i, align 8, !dbg !97, !tbaa !7
  %call106 = call i64 @toml_doc_aot_get_string(ptr %ref104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %i105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !97
  %match.res107 = alloca i64, align 8, !dbg !97
  store i64 0, ptr %match.res107, align 8, !dbg !97
  %tag108 = and i64 %call106, 255, !dbg !97
  %tag.val111 = call i64 @Option.Some(), !dbg !97
  %match.cmp112 = icmp eq i64 %tag108, %tag.val111, !dbg !97
  br i1 %match.cmp112, label %match.arm110, label %match.next113, !dbg !97

match.arm92:                                      ; preds = %while.body
  %payload96 = ashr i64 %call88, 8, !dbg !90
  store i64 %payload96, ptr %name, align 8, !dbg !99, !tbaa !7
  store i64 %payload96, ptr %match.res89, align 8, !dbg !99
  br label %match.end91, !dbg !99

match.next95:                                     ; preds = %while.body
  %tag.val98 = call i64 @Option.None(), !dbg !99
  %match.cmp99 = icmp eq i64 %tag90, %tag.val98, !dbg !99
  br i1 %match.cmp99, label %match.arm97, label %match.end91, !dbg !99

match.arm97:                                      ; preds = %match.next95
  %i100 = load i64, ptr %i, align 8, !dbg !96, !tbaa !7
  %call101 = call i64 @lockfile_parse_missing(i64 %i100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !96
  ret i64 %call101, !dbg !96

match.end109:                                     ; preds = %match.next113, %match.arm110
  %match.val120 = load i64, ptr %match.res107, align 8, !dbg !100
  %source_text = alloca i64, align 8, !dbg !101
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %source_text, align 8, !dbg !101, !tbaa !7
    #dbg_declare(ptr %source_text, !48, !DIExpression(), !102)
  %doc121 = load i64, ptr %doc, align 8, !dbg !101, !tbaa !7
  %ref122 = load ptr, ptr %doc, align 8, !dbg !101, !tbaa !59
  %i123 = load i64, ptr %i, align 8, !dbg !101, !tbaa !7
  %call124 = call i64 @toml_doc_aot_get_string(ptr %ref122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %i123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !101
  %match.res125 = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res125, align 8, !dbg !101
  %tag126 = and i64 %call124, 255, !dbg !101
  %tag.val129 = call i64 @Option.Some(), !dbg !101
  %match.cmp130 = icmp eq i64 %tag126, %tag.val129, !dbg !101
  br i1 %match.cmp130, label %match.arm128, label %match.next131, !dbg !101

match.arm110:                                     ; preds = %match.end91
  %payload114 = ashr i64 %call106, 8, !dbg !97
  store i64 %payload114, ptr %version, align 8, !dbg !103, !tbaa !7
  store i64 %payload114, ptr %match.res107, align 8, !dbg !103
  br label %match.end109, !dbg !103

match.next113:                                    ; preds = %match.end91
  %tag.val116 = call i64 @Option.None(), !dbg !103
  %match.cmp117 = icmp eq i64 %tag108, %tag.val116, !dbg !103
  br i1 %match.cmp117, label %match.arm115, label %match.end109, !dbg !103

match.arm115:                                     ; preds = %match.next113
  %i118 = load i64, ptr %i, align 8, !dbg !100, !tbaa !7
  %call119 = call i64 @lockfile_parse_missing(i64 %i118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !100
  ret i64 %call119, !dbg !100

match.end127:                                     ; preds = %match.next131, %match.arm128
  %match.val138 = load i64, ptr %match.res125, align 8, !dbg !104
  %source_text139 = load i64, ptr %source_text, align 8, !dbg !105, !tbaa !7
  %call140 = call i64 @lockfile_parse_source_code(i64 %source_text139), !dbg !105
  %source_code = alloca i64, align 8, !dbg !105
  store i64 %call140, ptr %source_code, align 8, !dbg !105
    #dbg_declare(ptr %source_code, !49, !DIExpression(), !106)
  %lt141 = icmp slt i64 %call140, 0, !dbg !105
  %lt.i64142 = zext i1 %lt141 to i64, !dbg !105
  %cond143 = trunc i64 %lt.i64142 to i1, !dbg !105
  br i1 %cond143, label %then144, label %else145, !dbg !105

match.arm128:                                     ; preds = %match.end109
  %payload132 = ashr i64 %call124, 8, !dbg !101
  store i64 %payload132, ptr %source_text, align 8, !dbg !107, !tbaa !7
  store i64 %payload132, ptr %match.res125, align 8, !dbg !107
  br label %match.end127, !dbg !107

match.next131:                                    ; preds = %match.end109
  %tag.val134 = call i64 @Option.None(), !dbg !107
  %match.cmp135 = icmp eq i64 %tag126, %tag.val134, !dbg !107
  br i1 %match.cmp135, label %match.arm133, label %match.end127, !dbg !107

match.arm133:                                     ; preds = %match.next131
  %i136 = load i64, ptr %i, align 8, !dbg !104, !tbaa !7
  %call137 = call i64 @lockfile_parse_missing(i64 %i136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !104
  ret i64 %call137, !dbg !104

then144:                                          ; preds = %match.end127
  %source_text147 = load i64, ptr %source_text, align 8, !dbg !108, !tbaa !7
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %source_text147), !dbg !108
  %r148 = load i64, ptr %r, align 8, !dbg !108, !tbaa !7
  %s.ptr149 = inttoptr i64 %r148 to ptr, !dbg !108
  %field150 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr149, i32 0, i32 1, !dbg !108
  store i64 %concat, ptr %field150, align 8, !dbg !108
  %r151 = load i64, ptr %r, align 8, !dbg !109, !tbaa !7
  ret i64 %r151, !dbg !109

else145:                                          ; preds = %match.end127
  br label %merge146, !dbg !109

merge146:                                         ; preds = %else145
  %entry_checksum = alloca i64, align 8, !dbg !110
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %entry_checksum, align 8, !dbg !110, !tbaa !7
    #dbg_declare(ptr %entry_checksum, !50, !DIExpression(), !111)
  %doc152 = load i64, ptr %doc, align 8, !dbg !110, !tbaa !7
  %ref153 = load ptr, ptr %doc, align 8, !dbg !110, !tbaa !59
  %i154 = load i64, ptr %i, align 8, !dbg !110, !tbaa !7
  %call155 = call i64 @toml_doc_aot_get_string(ptr %ref153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %i154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !110
  %match.res156 = alloca i64, align 8, !dbg !110
  store i64 0, ptr %match.res156, align 8, !dbg !110
  %tag157 = and i64 %call155, 255, !dbg !110
  %tag.val160 = call i64 @Option.Some(), !dbg !110
  %match.cmp161 = icmp eq i64 %tag157, %tag.val160, !dbg !110
  br i1 %match.cmp161, label %match.arm159, label %match.next162, !dbg !110

match.end158:                                     ; preds = %match.arm164, %match.next162, %match.arm159
  %match.val167 = load i64, ptr %match.res156, align 8, !dbg !112
  %doc168 = load i64, ptr %doc, align 8, !dbg !112, !tbaa !7
  %ref169 = load ptr, ptr %doc, align 8, !dbg !112, !tbaa !59
  %i170 = load i64, ptr %i, align 8, !dbg !112, !tbaa !7
  %call171 = call i64 @toml_doc_aot_get_string_array(ptr %ref169, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %i170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !112
  %match.res172 = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res172, align 8, !dbg !112
  %tag173 = and i64 %call171, 255, !dbg !112
  %tag.val176 = call i64 @Option.Some(), !dbg !112
  %match.cmp177 = icmp eq i64 %tag173, %tag.val176, !dbg !112
  br i1 %match.cmp177, label %match.arm175, label %match.next178, !dbg !112

match.arm159:                                     ; preds = %merge146
  %payload163 = ashr i64 %call155, 8, !dbg !110
  store i64 %payload163, ptr %entry_checksum, align 8, !dbg !112, !tbaa !7
  store i64 %payload163, ptr %match.res156, align 8, !dbg !112
  br label %match.end158, !dbg !112

match.next162:                                    ; preds = %merge146
  %tag.val165 = call i64 @Option.None(), !dbg !112
  %match.cmp166 = icmp eq i64 %tag157, %tag.val165, !dbg !112
  br i1 %match.cmp166, label %match.arm164, label %match.end158, !dbg !112

match.arm164:                                     ; preds = %match.next162
  br label %match.end158, !dbg !112

match.end174:                                     ; preds = %match.arm180, %match.next178, %match.arm175
  %match.val183 = load i64, ptr %match.res172, align 8, !dbg !112
  %entry_names184 = load i64, ptr %entry_names, align 8, !dbg !112, !tbaa !7
  %name185 = load i64, ptr %name, align 8, !dbg !112, !tbaa !7
  %call186 = call i64 @List.push(i64 %entry_names184, i64 %name185), !dbg !112
  %entry_versions187 = load i64, ptr %entry_versions, align 8, !dbg !112, !tbaa !7
  %version188 = load i64, ptr %version, align 8, !dbg !112, !tbaa !7
  %call189 = call i64 @List.push(i64 %entry_versions187, i64 %version188), !dbg !112
  %entry_checksums190 = load i64, ptr %entry_checksums, align 8, !dbg !112, !tbaa !7
  %entry_checksum191 = load i64, ptr %entry_checksum, align 8, !dbg !112, !tbaa !7
  %call192 = call i64 @List.push(i64 %entry_checksums190, i64 %entry_checksum191), !dbg !112
  %entry_sources193 = load i64, ptr %entry_sources, align 8, !dbg !112, !tbaa !7
  %call194 = call i64 @List.push(i64 %entry_sources193, i64 %call140), !dbg !112
  %entry_urls195 = load i64, ptr %entry_urls, align 8, !dbg !112, !tbaa !7
  %call196 = call i64 @List.push(i64 %entry_urls195, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !112
  %i197 = load i64, ptr %i, align 8, !dbg !113, !tbaa !7
  %add = add i64 %i197, 1, !dbg !113
  store i64 %add, ptr %i, align 8, !dbg !113, !tbaa !7
  br label %while.cond, !dbg !113

match.arm175:                                     ; preds = %match.end158
  %payload179 = ashr i64 %call171, 8, !dbg !112
  br label %match.end174, !dbg !112

match.next178:                                    ; preds = %match.end158
  %tag.val181 = call i64 @Option.None(), !dbg !112
  %match.cmp182 = icmp eq i64 %tag173, %tag.val181, !dbg !112
  br i1 %match.cmp182, label %match.arm180, label %match.end174, !dbg !112

match.arm180:                                     ; preds = %match.next178
  br label %match.end174, !dbg !112

then220:                                          ; preds = %while.end
  %r223 = load i64, ptr %r, align 8, !dbg !114, !tbaa !7
  %s.ptr224 = inttoptr i64 %r223 to ptr, !dbg !114
  %field225 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr224, i32 0, i32 1, !dbg !114
  store i64 %call218, ptr %field225, align 8, !dbg !114
  %r226 = load i64, ptr %r, align 8, !dbg !115, !tbaa !7
  %s.ptr227 = inttoptr i64 %r226 to ptr, !dbg !115
  %field228 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr227, i32 0, i32 2, !dbg !115
  store i64 %struct.i64217, ptr %field228, align 8, !dbg !115
  %r229 = load i64, ptr %r, align 8, !dbg !116, !tbaa !7
  ret i64 %r229, !dbg !116

else221:                                          ; preds = %while.end
  br label %merge222, !dbg !116

merge222:                                         ; preds = %else221
  %r230 = load i64, ptr %r, align 8, !dbg !117, !tbaa !7
  %s.ptr231 = inttoptr i64 %r230 to ptr, !dbg !117
  %field232 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr231, i32 0, i32 0, !dbg !117
  store i64 1, ptr %field232, align 8, !dbg !117
  %r233 = load i64, ptr %r, align 8, !dbg !118, !tbaa !7
  %s.ptr234 = inttoptr i64 %r233 to ptr, !dbg !118
  %field235 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr234, i32 0, i32 2, !dbg !118
  store i64 %struct.i64217, ptr %field235, align 8, !dbg !118
  %r236 = load i64, ptr %r, align 8, !dbg !119, !tbaa !7
  ret i64 %r236, !dbg !119
}

declare i64 @List.new()

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @List.push(i64, i64)

declare i64 @validate_lockfile(i64)

define i64 @load_lockfile_from_path(i64 %0) !dbg !120 {
entry:
  %path = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %path, align 8, !dbg !119
  %r = alloca i64, align 8, !dbg !124
  %call = call i64 @empty_lockfile_parse_result(), !dbg !124
  store i64 %call, ptr %r, align 8, !dbg !124, !tbaa !7
    #dbg_declare(ptr %r, !122, !DIExpression(), !125)
  %path1 = load i64, ptr %path, align 8, !dbg !126, !tbaa !7
  %call2 = call i64 @fs_read_file(i64 %path1), !dbg !126
  %rd = alloca i64, align 8, !dbg !126
  store i64 %call2, ptr %rd, align 8, !dbg !126
    #dbg_declare(ptr %rd, !123, !DIExpression(), !127)
  %call3 = call i64 @fs_read_ok(i64 %call2), !dbg !126
  %not.cmp = icmp eq i64 %call3, 0, !dbg !126
  %not = zext i1 %not.cmp to i64, !dbg !126
  %cond = trunc i64 %not to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %entry
  %path4 = load i64, ptr %path, align 8, !dbg !128, !tbaa !7
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %path4), !dbg !128
  %r5 = load i64, ptr %r, align 8, !dbg !128, !tbaa !7
  %s.ptr = inttoptr i64 %r5 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !128
  store i64 %concat, ptr %field, align 8, !dbg !128
  %r6 = load i64, ptr %r, align 8, !dbg !129, !tbaa !7
  ret i64 %r6, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %call7 = call i64 @fs_read_contents(i64 %call2), !dbg !130
  %call8 = call i64 @parse_lockfile_from_text(i64 %call7), !dbg !130
  ret i64 %call8, !dbg !130
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/lockfile_parse.vl", directory: ".")
!2 = distinct !DISubprogram(name: "empty_lockfile_parse_result", linkageName: "empty_lockfile_parse_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 24, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "lockfile_parse_source_code", linkageName: "lockfile_parse_source_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !{!8, !8, i64 0}
!8 = !{!"vela_i64", !9, i64 0}
!9 = !{!"omnipotent_char", !10, i64 0}
!10 = !{!"Vela TBAA"}
!11 = !DILocation(line: 32, column: 29, scope: !6)
!12 = !DILocation(line: 33, column: 24, scope: !6)
!13 = !DILocation(line: 34, column: 26, scope: !6)
!14 = !DILocation(line: 35, column: 29, scope: !6)
!15 = !DILocation(line: 36, column: 5, scope: !6)
!16 = distinct !DISubprogram(name: "lockfile_parse_missing", linkageName: "lockfile_parse_missing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "r", scope: !16, file: !1, line: 40, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocation(line: 40, column: 5, scope: !16)
!21 = !DILocation(line: 40, scope: !16)
!22 = !DILocation(line: 41, column: 17, scope: !16)
!23 = !DILocation(line: 42, column: 5, scope: !16)
!24 = distinct !DISubprogram(name: "lockfile_parse_ok", linkageName: "lockfile_parse_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 45, column: 58, scope: !24)
!26 = distinct !DISubprogram(name: "lockfile_parse_error_msg", linkageName: "lockfile_parse_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 46, column: 67, scope: !26)
!28 = distinct !DISubprogram(name: "lockfile_parse_get", linkageName: "lockfile_parse_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 47, column: 63, scope: !28)
!30 = distinct !DISubprogram(name: "parse_lockfile_from_text", linkageName: "parse_lockfile_from_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52}
!32 = !DILocalVariable(name: "r", scope: !30, file: !1, line: 50, type: !19)
!33 = !DILocalVariable(name: "doc", scope: !30, file: !1, line: 51, type: !19)
!34 = !DILocalVariable(name: "err", scope: !30, file: !1, line: 52, type: !19)
!35 = !DILocalVariable(name: "schema_version", scope: !30, file: !1, line: 58, type: !19)
!36 = !DILocalVariable(name: "vela_version", scope: !30, file: !1, line: 59, type: !19)
!37 = !DILocalVariable(name: "generated_at", scope: !30, file: !1, line: 60, type: !19)
!38 = !DILocalVariable(name: "checksum", scope: !30, file: !1, line: 61, type: !19)
!39 = !DILocalVariable(name: "entry_names", scope: !30, file: !1, line: 62, type: !19)
!40 = !DILocalVariable(name: "entry_versions", scope: !30, file: !1, line: 63, type: !19)
!41 = !DILocalVariable(name: "entry_checksums", scope: !30, file: !1, line: 64, type: !19)
!42 = !DILocalVariable(name: "entry_sources", scope: !30, file: !1, line: 65, type: !19)
!43 = !DILocalVariable(name: "entry_urls", scope: !30, file: !1, line: 66, type: !19)
!44 = !DILocalVariable(name: "pkg_count", scope: !30, file: !1, line: 84, type: !19)
!45 = !DILocalVariable(name: "i", scope: !30, file: !1, line: 85, type: !19)
!46 = !DILocalVariable(name: "name", scope: !30, file: !1, line: 87, type: !19)
!47 = !DILocalVariable(name: "version", scope: !30, file: !1, line: 92, type: !19)
!48 = !DILocalVariable(name: "source_text", scope: !30, file: !1, line: 97, type: !19)
!49 = !DILocalVariable(name: "source_code", scope: !30, file: !1, line: 102, type: !19)
!50 = !DILocalVariable(name: "entry_checksum", scope: !30, file: !1, line: 107, type: !19)
!51 = !DILocalVariable(name: "lf", scope: !30, file: !1, line: 124, type: !19)
!52 = !DILocalVariable(name: "validation", scope: !30, file: !1, line: 135, type: !19)
!53 = !DILocation(line: 50, column: 5, scope: !30)
!54 = !DILocation(line: 50, scope: !30)
!55 = !DILocation(line: 51, column: 5, scope: !30)
!56 = !DILocation(line: 51, scope: !30)
!57 = !DILocation(line: 52, column: 5, scope: !30)
!58 = !DILocation(line: 52, scope: !30)
!59 = !{!60, !60, i64 0}
!60 = !{!"vela_ptr", !9, i64 0}
!61 = !DILocation(line: 54, column: 21, scope: !30)
!62 = !DILocation(line: 55, column: 9, scope: !30)
!63 = !DILocation(line: 58, column: 5, scope: !30)
!64 = !DILocation(line: 58, scope: !30)
!65 = !DILocation(line: 59, column: 5, scope: !30)
!66 = !DILocation(line: 59, scope: !30)
!67 = !DILocation(line: 60, column: 5, scope: !30)
!68 = !DILocation(line: 60, scope: !30)
!69 = !DILocation(line: 61, column: 5, scope: !30)
!70 = !DILocation(line: 61, scope: !30)
!71 = !DILocation(line: 62, column: 5, scope: !30)
!72 = !DILocation(line: 62, scope: !30)
!73 = !DILocation(line: 63, column: 5, scope: !30)
!74 = !DILocation(line: 63, scope: !30)
!75 = !DILocation(line: 64, column: 5, scope: !30)
!76 = !DILocation(line: 64, scope: !30)
!77 = !DILocation(line: 65, column: 5, scope: !30)
!78 = !DILocation(line: 65, scope: !30)
!79 = !DILocation(line: 66, column: 5, scope: !30)
!80 = !DILocation(line: 66, scope: !30)
!81 = !DILocation(line: 68, column: 44, scope: !30)
!82 = !DILocation(line: 72, column: 42, scope: !30)
!83 = !DILocation(line: 76, column: 42, scope: !30)
!84 = !DILocation(line: 80, column: 38, scope: !30)
!85 = !DILocation(line: 84, column: 5, scope: !30)
!86 = !DILocation(line: 84, scope: !30)
!87 = !DILocation(line: 85, column: 5, scope: !30)
!88 = !DILocation(line: 85, scope: !30)
!89 = !DILocation(line: 86, column: 5, scope: !30)
!90 = !DILocation(line: 87, column: 9, scope: !30)
!91 = !DILocation(line: 87, scope: !30)
!92 = !DILocation(line: 124, column: 5, scope: !30)
!93 = !DILocation(line: 124, scope: !30)
!94 = !DILocation(line: 135, column: 5, scope: !30)
!95 = !DILocation(line: 135, scope: !30)
!96 = !DILocation(line: 90, column: 30, scope: !30)
!97 = !DILocation(line: 92, column: 9, scope: !30)
!98 = !DILocation(line: 92, scope: !30)
!99 = !DILocation(line: 89, column: 38, scope: !30)
!100 = !DILocation(line: 95, column: 30, scope: !30)
!101 = !DILocation(line: 97, column: 9, scope: !30)
!102 = !DILocation(line: 97, scope: !30)
!103 = !DILocation(line: 94, column: 41, scope: !30)
!104 = !DILocation(line: 100, column: 30, scope: !30)
!105 = !DILocation(line: 102, column: 9, scope: !30)
!106 = !DILocation(line: 102, scope: !30)
!107 = !DILocation(line: 99, column: 45, scope: !30)
!108 = !DILocation(line: 104, column: 25, scope: !30)
!109 = !DILocation(line: 105, column: 13, scope: !30)
!110 = !DILocation(line: 107, column: 9, scope: !30)
!111 = !DILocation(line: 107, scope: !30)
!112 = !DILocation(line: 109, column: 48, scope: !30)
!113 = !DILocation(line: 121, column: 11, scope: !30)
!114 = !DILocation(line: 137, column: 21, scope: !30)
!115 = !DILocation(line: 138, column: 20, scope: !30)
!116 = !DILocation(line: 139, column: 9, scope: !30)
!117 = !DILocation(line: 141, column: 10, scope: !30)
!118 = !DILocation(line: 142, column: 16, scope: !30)
!119 = !DILocation(line: 143, column: 5, scope: !30)
!120 = distinct !DISubprogram(name: "load_lockfile_from_path", linkageName: "load_lockfile_from_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123}
!122 = !DILocalVariable(name: "r", scope: !120, file: !1, line: 147, type: !19)
!123 = !DILocalVariable(name: "rd", scope: !120, file: !1, line: 148, type: !19)
!124 = !DILocation(line: 147, column: 5, scope: !120)
!125 = !DILocation(line: 147, scope: !120)
!126 = !DILocation(line: 148, column: 5, scope: !120)
!127 = !DILocation(line: 148, scope: !120)
!128 = !DILocation(line: 150, column: 21, scope: !120)
!129 = !DILocation(line: 151, column: 9, scope: !120)
!130 = !DILocation(line: 153, column: 5, scope: !120)
