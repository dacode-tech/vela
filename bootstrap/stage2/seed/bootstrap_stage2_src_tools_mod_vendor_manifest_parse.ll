; ModuleID = 'bootstrap/stage2/src/tools/mod/vendor_manifest_parse.vl'
source_filename = "bootstrap/stage2/src/tools/mod/vendor_manifest_parse.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"vendor manifest package[\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"] missing \00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"version\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"version\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"source_dir\00" }>
@.vstr.16 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"source_dir\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"package\00" }>
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vendor_dir\00" }>
@.vstr.20 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vendor_dir\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vendor/\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vendor/\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"could not read vendor manifest: \00" }>

define i64 @VendorManifestParseResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @VendorManifestParseResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VendorManifestParseResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @VendorManifestParseResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VendorManifestParseResult.__field_get_manifest(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %manifest = load i64, ptr %f.ptr, align 8
  ret i64 %manifest
}

define i64 @VendorManifestParseResult.__field_set_manifest(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

declare i64 @toml_parse_into(i64, i64, i64)

declare i64 @toml_doc_aot_count(i64, i64)

declare i64 @toml_doc_aot_get_string(i64, i64, i64, i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

define internal i64 @empty_vendor_manifest_parse_result() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !5
  %call = call i64 @create_vendor_manifest(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %call, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @create_vendor_manifest()

define internal i64 @vendor_manifest_parse_missing(i64 %0, i64 %1) !dbg !6 {
entry:
  %i = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %i, align 8, !dbg !5
  %key = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %key, align 8, !dbg !5
  %r = alloca i64, align 8, !dbg !10
  %call = call i64 @empty_vendor_manifest_parse_result(), !dbg !10
  store i64 %call, ptr %r, align 8, !dbg !10, !tbaa !11
    #dbg_declare(ptr %r, !8, !DIExpression(), !15)
  %i1 = load i64, ptr %i, align 8, !dbg !16, !tbaa !11
  %istr = call i64 @__vela_i64_to_string(i64 %i1), !dbg !16
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %istr), !dbg !16
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !16
  %key3 = load i64, ptr %key, align 8, !dbg !16, !tbaa !11
  %concat4 = call i64 @__vela_string_concat(i64 %concat2, i64 %key3), !dbg !16
  %r5 = load i64, ptr %r, align 8, !dbg !16, !tbaa !11
  %s.ptr = inttoptr i64 %r5 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  store i64 %concat4, ptr %field, align 8, !dbg !16
  %r6 = load i64, ptr %r, align 8, !dbg !17, !tbaa !11
  ret i64 %r6, !dbg !17
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @vendor_manifest_parse_ok(i64 %0) !dbg !18 {
entry:
  %r = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %r, align 8, !dbg !17
  %r1 = load i64, ptr %r, align 8, !dbg !19, !tbaa !11
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %ok = load i64, ptr %field, align 8, !dbg !19
  ret i64 %ok, !dbg !19
}

define i64 @vendor_manifest_parse_error_msg(i64 %0) !dbg !20 {
entry:
  %r = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %r, align 8, !dbg !19
  %r1 = load i64, ptr %r, align 8, !dbg !21, !tbaa !11
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  %error_msg = load i64, ptr %field, align 8, !dbg !21
  ret i64 %error_msg, !dbg !21
}

define i64 @vendor_manifest_parse_get(i64 %0) !dbg !22 {
entry:
  %r = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %r, align 8, !dbg !21
  %r1 = load i64, ptr %r, align 8, !dbg !23, !tbaa !11
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !23
  %manifest = load i64, ptr %field, align 8, !dbg !23
  ret i64 %manifest, !dbg !23
}

define i64 @parse_vendor_manifest_from_text(i64 %0) !dbg !24 {
entry:
  %text = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %text, align 8, !dbg !23
  %r = alloca i64, align 8, !dbg !45
  %call = call i64 @empty_vendor_manifest_parse_result(), !dbg !45
  store i64 %call, ptr %r, align 8, !dbg !45, !tbaa !11
    #dbg_declare(ptr %r, !26, !DIExpression(), !46)
  %doc = alloca i64, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %call1 = call i64 @List.new(), !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %call1, ptr %field, align 8, !dbg !47
  %call2 = call i64 @List.new(), !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %call2, ptr %field3, align 8, !dbg !47
  %call4 = call i64 @List.new(), !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 %call4, ptr %field5, align 8, !dbg !47
  %call6 = call i64 @List.new(), !dbg !47
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 %call6, ptr %field7, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  store i64 %struct.i64, ptr %doc, align 8, !dbg !47, !tbaa !11
    #dbg_declare(ptr %doc, !27, !DIExpression(), !48)
  %err = alloca i64, align 8, !dbg !49
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !49
  store i64 0, ptr %field9, align 8, !dbg !49
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !49
  store i64 0, ptr %field10, align 8, !dbg !49
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !49
  %struct.i6412 = ptrtoint ptr %struct8 to i64, !dbg !49
  store i64 %struct.i6412, ptr %err, align 8, !dbg !49, !tbaa !11
    #dbg_declare(ptr %err, !28, !DIExpression(), !50)
  %text13 = load i64, ptr %text, align 8, !dbg !49, !tbaa !11
  %doc14 = load i64, ptr %doc, align 8, !dbg !49, !tbaa !11
  %ref = load ptr, ptr %doc, align 8, !dbg !49, !tbaa !51
  %err15 = load i64, ptr %err, align 8, !dbg !49, !tbaa !11
  %ref16 = load ptr, ptr %err, align 8, !dbg !49, !tbaa !51
  %call17 = call i64 @toml_parse_into(i64 %text13, ptr %ref, ptr %ref16), !dbg !49
  %not.cmp = icmp eq i64 %call17, 0, !dbg !49
  %not = zext i1 %not.cmp to i64, !dbg !49
  %cond = trunc i64 %not to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %err18 = load i64, ptr %err, align 8, !dbg !53, !tbaa !11
  %s.ptr = inttoptr i64 %err18 to ptr, !dbg !53
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !53
  %message = load i64, ptr %field19, align 8, !dbg !53
  %r20 = load i64, ptr %r, align 8, !dbg !53, !tbaa !11
  %s.ptr21 = inttoptr i64 %r20 to ptr, !dbg !53
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !53
  store i64 %message, ptr %field22, align 8, !dbg !53
  %r23 = load i64, ptr %r, align 8, !dbg !54, !tbaa !11
  ret i64 %r23, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %pkg_names = alloca i64, align 8, !dbg !55
  %call24 = call i64 @List.new(), !dbg !55
  store i64 %call24, ptr %pkg_names, align 8, !dbg !55, !tbaa !11
    #dbg_declare(ptr %pkg_names, !29, !DIExpression(), !56)
  %pkg_versions = alloca i64, align 8, !dbg !57
  %call25 = call i64 @List.new(), !dbg !57
  store i64 %call25, ptr %pkg_versions, align 8, !dbg !57, !tbaa !11
    #dbg_declare(ptr %pkg_versions, !30, !DIExpression(), !58)
  %pkg_checksums = alloca i64, align 8, !dbg !59
  %call26 = call i64 @List.new(), !dbg !59
  store i64 %call26, ptr %pkg_checksums, align 8, !dbg !59, !tbaa !11
    #dbg_declare(ptr %pkg_checksums, !31, !DIExpression(), !60)
  %pkg_source_urls = alloca i64, align 8, !dbg !61
  %call27 = call i64 @List.new(), !dbg !61
  store i64 %call27, ptr %pkg_source_urls, align 8, !dbg !61, !tbaa !11
    #dbg_declare(ptr %pkg_source_urls, !32, !DIExpression(), !62)
  %pkg_local_paths = alloca i64, align 8, !dbg !63
  %call28 = call i64 @List.new(), !dbg !63
  store i64 %call28, ptr %pkg_local_paths, align 8, !dbg !63, !tbaa !11
    #dbg_declare(ptr %pkg_local_paths, !33, !DIExpression(), !64)
  %pkg_vendored = alloca i64, align 8, !dbg !65
  %call29 = call i64 @List.new(), !dbg !65
  store i64 %call29, ptr %pkg_vendored, align 8, !dbg !65, !tbaa !11
    #dbg_declare(ptr %pkg_vendored, !34, !DIExpression(), !66)
  %doc30 = load i64, ptr %doc, align 8, !dbg !67, !tbaa !11
  %ref31 = load ptr, ptr %doc, align 8, !dbg !67, !tbaa !51
  %call32 = call i64 @toml_doc_aot_count(ptr %ref31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !67
  %pkg_count = alloca i64, align 8, !dbg !67
  store i64 %call32, ptr %pkg_count, align 8, !dbg !67
    #dbg_declare(ptr %pkg_count, !35, !DIExpression(), !68)
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69, !tbaa !11
    #dbg_declare(ptr %i, !36, !DIExpression(), !70)
  br label %while.cond, !dbg !71

while.cond:                                       ; preds = %merge123, %merge
  %i33 = load i64, ptr %i, align 8, !dbg !71, !tbaa !11
  %lt = icmp slt i64 %i33, %call32, !dbg !71
  %lt.i64 = zext i1 %lt to i64, !dbg !71
  %cond34 = trunc i64 %lt.i64 to i1, !dbg !71
  br i1 %cond34, label %while.body, label %while.end, !dbg !71

while.body:                                       ; preds = %while.cond
  %name = alloca i64, align 8, !dbg !72
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !72, !tbaa !11
    #dbg_declare(ptr %name, !37, !DIExpression(), !73)
  %doc35 = load i64, ptr %doc, align 8, !dbg !72, !tbaa !11
  %ref36 = load ptr, ptr %doc, align 8, !dbg !72, !tbaa !51
  %i37 = load i64, ptr %i, align 8, !dbg !72, !tbaa !11
  %call38 = call i64 @toml_doc_aot_get_string(ptr %ref36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %i37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !72
  %match.res = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res, align 8, !dbg !72
  %tag = and i64 %call38, 255, !dbg !72
  %tag.val = call i64 @Option.Some(), !dbg !72
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !72
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !72

while.end:                                        ; preds = %while.cond
  %struct148 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %pkg_names149 = load i64, ptr %pkg_names, align 8, !dbg !74, !tbaa !11
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 0, !dbg !74
  store i64 %pkg_names149, ptr %field150, align 8, !dbg !74
  %pkg_versions151 = load i64, ptr %pkg_versions, align 8, !dbg !74, !tbaa !11
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 1, !dbg !74
  store i64 %pkg_versions151, ptr %field152, align 8, !dbg !74
  %pkg_checksums153 = load i64, ptr %pkg_checksums, align 8, !dbg !74, !tbaa !11
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 2, !dbg !74
  store i64 %pkg_checksums153, ptr %field154, align 8, !dbg !74
  %pkg_source_urls155 = load i64, ptr %pkg_source_urls, align 8, !dbg !74, !tbaa !11
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 3, !dbg !74
  store i64 %pkg_source_urls155, ptr %field156, align 8, !dbg !74
  %pkg_local_paths157 = load i64, ptr %pkg_local_paths, align 8, !dbg !74, !tbaa !11
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 4, !dbg !74
  store i64 %pkg_local_paths157, ptr %field158, align 8, !dbg !74
  %pkg_vendored159 = load i64, ptr %pkg_vendored, align 8, !dbg !74, !tbaa !11
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 5, !dbg !74
  store i64 %pkg_vendored159, ptr %field160, align 8, !dbg !74
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 6, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field161, align 8, !dbg !74
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 7, !dbg !74
  store i64 0, ptr %field162, align 8, !dbg !74
  %pkg_names163 = load i64, ptr %pkg_names, align 8, !dbg !74, !tbaa !11
  %call164 = call i64 @List.len(i64 %pkg_names163), !dbg !74
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 8, !dbg !74
  store i64 %call164, ptr %field165, align 8, !dbg !74
  %struct.i64166 = ptrtoint ptr %struct148 to i64, !dbg !74
  %manifest = alloca i64, align 8, !dbg !74
  store i64 %struct.i64166, ptr %manifest, align 8, !dbg !74
    #dbg_declare(ptr %manifest, !43, !DIExpression(), !75)
  %call167 = call i64 @validate_vendor_manifest(i64 %struct.i64166), !dbg !76
  %validation = alloca i64, align 8, !dbg !76
  store i64 %call167, ptr %validation, align 8, !dbg !76
    #dbg_declare(ptr %validation, !44, !DIExpression(), !77)
  %streq168 = call i64 @str_eq(i64 %call167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !76
  %strne.cmp169 = icmp eq i64 %streq168, 0, !dbg !76
  %strne170 = zext i1 %strne.cmp169 to i64, !dbg !76
  %cond171 = trunc i64 %strne170 to i1, !dbg !76
  br i1 %cond171, label %then172, label %else173, !dbg !76

match.end:                                        ; preds = %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  %version = alloca i64, align 8, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %version, align 8, !dbg !79, !tbaa !11
    #dbg_declare(ptr %version, !38, !DIExpression(), !80)
  %doc44 = load i64, ptr %doc, align 8, !dbg !79, !tbaa !11
  %ref45 = load ptr, ptr %doc, align 8, !dbg !79, !tbaa !51
  %i46 = load i64, ptr %i, align 8, !dbg !79, !tbaa !11
  %call47 = call i64 @toml_doc_aot_get_string(ptr %ref45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %i46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !79
  %match.res48 = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res48, align 8, !dbg !79
  %tag49 = and i64 %call47, 255, !dbg !79
  %tag.val52 = call i64 @Option.Some(), !dbg !79
  %match.cmp53 = icmp eq i64 %tag49, %tag.val52, !dbg !79
  br i1 %match.cmp53, label %match.arm51, label %match.next54, !dbg !79

match.arm:                                        ; preds = %while.body
  %payload = ashr i64 %call38, 8, !dbg !72
  store i64 %payload, ptr %name, align 8, !dbg !81, !tbaa !11
  store i64 %payload, ptr %match.res, align 8, !dbg !81
  br label %match.end, !dbg !81

match.next:                                       ; preds = %while.body
  %tag.val40 = call i64 @Option.None(), !dbg !81
  %match.cmp41 = icmp eq i64 %tag, %tag.val40, !dbg !81
  br i1 %match.cmp41, label %match.arm39, label %match.end, !dbg !81

match.arm39:                                      ; preds = %match.next
  %i42 = load i64, ptr %i, align 8, !dbg !78, !tbaa !11
  %call43 = call i64 @vendor_manifest_parse_missing(i64 %i42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !78
  ret i64 %call43, !dbg !78

match.end50:                                      ; preds = %match.next54, %match.arm51
  %match.val61 = load i64, ptr %match.res48, align 8, !dbg !82
  %source_dir = alloca i64, align 8, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %source_dir, align 8, !dbg !83, !tbaa !11
    #dbg_declare(ptr %source_dir, !39, !DIExpression(), !84)
  %doc62 = load i64, ptr %doc, align 8, !dbg !83, !tbaa !11
  %ref63 = load ptr, ptr %doc, align 8, !dbg !83, !tbaa !51
  %i64 = load i64, ptr %i, align 8, !dbg !83, !tbaa !11
  %call65 = call i64 @toml_doc_aot_get_string(ptr %ref63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !83
  %match.res66 = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res66, align 8, !dbg !83
  %tag67 = and i64 %call65, 255, !dbg !83
  %tag.val70 = call i64 @Option.Some(), !dbg !83
  %match.cmp71 = icmp eq i64 %tag67, %tag.val70, !dbg !83
  br i1 %match.cmp71, label %match.arm69, label %match.next72, !dbg !83

match.arm51:                                      ; preds = %match.end
  %payload55 = ashr i64 %call47, 8, !dbg !79
  store i64 %payload55, ptr %version, align 8, !dbg !85, !tbaa !11
  store i64 %payload55, ptr %match.res48, align 8, !dbg !85
  br label %match.end50, !dbg !85

match.next54:                                     ; preds = %match.end
  %tag.val57 = call i64 @Option.None(), !dbg !85
  %match.cmp58 = icmp eq i64 %tag49, %tag.val57, !dbg !85
  br i1 %match.cmp58, label %match.arm56, label %match.end50, !dbg !85

match.arm56:                                      ; preds = %match.next54
  %i59 = load i64, ptr %i, align 8, !dbg !82, !tbaa !11
  %call60 = call i64 @vendor_manifest_parse_missing(i64 %i59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !82
  ret i64 %call60, !dbg !82

match.end68:                                      ; preds = %match.next72, %match.arm69
  %match.val79 = load i64, ptr %match.res66, align 8, !dbg !86
  %vendor_dir = alloca i64, align 8, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %vendor_dir, align 8, !dbg !87, !tbaa !11
    #dbg_declare(ptr %vendor_dir, !40, !DIExpression(), !88)
  %doc80 = load i64, ptr %doc, align 8, !dbg !87, !tbaa !11
  %ref81 = load ptr, ptr %doc, align 8, !dbg !87, !tbaa !51
  %i82 = load i64, ptr %i, align 8, !dbg !87, !tbaa !11
  %call83 = call i64 @toml_doc_aot_get_string(ptr %ref81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %i82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !87
  %match.res84 = alloca i64, align 8, !dbg !87
  store i64 0, ptr %match.res84, align 8, !dbg !87
  %tag85 = and i64 %call83, 255, !dbg !87
  %tag.val88 = call i64 @Option.Some(), !dbg !87
  %match.cmp89 = icmp eq i64 %tag85, %tag.val88, !dbg !87
  br i1 %match.cmp89, label %match.arm87, label %match.next90, !dbg !87

match.arm69:                                      ; preds = %match.end50
  %payload73 = ashr i64 %call65, 8, !dbg !83
  store i64 %payload73, ptr %source_dir, align 8, !dbg !89, !tbaa !11
  store i64 %payload73, ptr %match.res66, align 8, !dbg !89
  br label %match.end68, !dbg !89

match.next72:                                     ; preds = %match.end50
  %tag.val75 = call i64 @Option.None(), !dbg !89
  %match.cmp76 = icmp eq i64 %tag67, %tag.val75, !dbg !89
  br i1 %match.cmp76, label %match.arm74, label %match.end68, !dbg !89

match.arm74:                                      ; preds = %match.next72
  %i77 = load i64, ptr %i, align 8, !dbg !86, !tbaa !11
  %call78 = call i64 @vendor_manifest_parse_missing(i64 %i77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !86
  ret i64 %call78, !dbg !86

match.end86:                                      ; preds = %match.next90, %match.arm87
  %match.val97 = load i64, ptr %match.res84, align 8, !dbg !90
  %struct98 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %pkg_names99 = load i64, ptr %pkg_names, align 8, !dbg !91, !tbaa !11
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 0, !dbg !91
  store i64 %pkg_names99, ptr %field100, align 8, !dbg !91
  %pkg_versions101 = load i64, ptr %pkg_versions, align 8, !dbg !91, !tbaa !11
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 1, !dbg !91
  store i64 %pkg_versions101, ptr %field102, align 8, !dbg !91
  %pkg_checksums103 = load i64, ptr %pkg_checksums, align 8, !dbg !91, !tbaa !11
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 2, !dbg !91
  store i64 %pkg_checksums103, ptr %field104, align 8, !dbg !91
  %pkg_source_urls105 = load i64, ptr %pkg_source_urls, align 8, !dbg !91, !tbaa !11
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 3, !dbg !91
  store i64 %pkg_source_urls105, ptr %field106, align 8, !dbg !91
  %pkg_local_paths107 = load i64, ptr %pkg_local_paths, align 8, !dbg !91, !tbaa !11
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 4, !dbg !91
  store i64 %pkg_local_paths107, ptr %field108, align 8, !dbg !91
  %pkg_vendored109 = load i64, ptr %pkg_vendored, align 8, !dbg !91, !tbaa !11
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 5, !dbg !91
  store i64 %pkg_vendored109, ptr %field110, align 8, !dbg !91
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 6, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field111, align 8, !dbg !91
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 7, !dbg !91
  store i64 0, ptr %field112, align 8, !dbg !91
  %pkg_names113 = load i64, ptr %pkg_names, align 8, !dbg !91, !tbaa !11
  %call114 = call i64 @List.len(i64 %pkg_names113), !dbg !91
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct98, i32 0, i32 8, !dbg !91
  store i64 %call114, ptr %field115, align 8, !dbg !91
  %struct.i64116 = ptrtoint ptr %struct98 to i64, !dbg !91
  %manifest_so_far = alloca i64, align 8, !dbg !91
  store i64 %struct.i64116, ptr %manifest_so_far, align 8, !dbg !91
    #dbg_declare(ptr %manifest_so_far, !41, !DIExpression(), !92)
  %name117 = load i64, ptr %name, align 8, !dbg !93, !tbaa !11
  %version118 = load i64, ptr %version, align 8, !dbg !93, !tbaa !11
  %call119 = call i64 @add_vendor_entry(i64 %struct.i64116, i64 %name117, i64 %version118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 1), !dbg !93
  %append_err = alloca i64, align 8, !dbg !93
  store i64 %call119, ptr %append_err, align 8, !dbg !93
    #dbg_declare(ptr %append_err, !42, !DIExpression(), !94)
  %streq = call i64 @str_eq(i64 %call119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !93
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !93
  %strne = zext i1 %strne.cmp to i64, !dbg !93
  %cond120 = trunc i64 %strne to i1, !dbg !93
  br i1 %cond120, label %then121, label %else122, !dbg !93

match.arm87:                                      ; preds = %match.end68
  %payload91 = ashr i64 %call83, 8, !dbg !87
  store i64 %payload91, ptr %vendor_dir, align 8, !dbg !95, !tbaa !11
  store i64 %payload91, ptr %match.res84, align 8, !dbg !95
  br label %match.end86, !dbg !95

match.next90:                                     ; preds = %match.end68
  %tag.val93 = call i64 @Option.None(), !dbg !95
  %match.cmp94 = icmp eq i64 %tag85, %tag.val93, !dbg !95
  br i1 %match.cmp94, label %match.arm92, label %match.end86, !dbg !95

match.arm92:                                      ; preds = %match.next90
  %i95 = load i64, ptr %i, align 8, !dbg !90, !tbaa !11
  %call96 = call i64 @vendor_manifest_parse_missing(i64 %i95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !90
  ret i64 %call96, !dbg !90

then121:                                          ; preds = %match.end86
  %r124 = load i64, ptr %r, align 8, !dbg !96, !tbaa !11
  %s.ptr125 = inttoptr i64 %r124 to ptr, !dbg !96
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 1, !dbg !96
  store i64 %call119, ptr %field126, align 8, !dbg !96
  %r127 = load i64, ptr %r, align 8, !dbg !97, !tbaa !11
  %s.ptr128 = inttoptr i64 %r127 to ptr, !dbg !97
  %field129 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 2, !dbg !97
  store i64 %struct.i64116, ptr %field129, align 8, !dbg !97
  %r130 = load i64, ptr %r, align 8, !dbg !98, !tbaa !11
  ret i64 %r130, !dbg !98

else122:                                          ; preds = %match.end86
  br label %merge123, !dbg !98

merge123:                                         ; preds = %else122
  %pkg_names131 = load i64, ptr %pkg_names, align 8, !dbg !98, !tbaa !11
  %name132 = load i64, ptr %name, align 8, !dbg !98, !tbaa !11
  %call133 = call i64 @List.push(i64 %pkg_names131, i64 %name132), !dbg !98
  %pkg_versions134 = load i64, ptr %pkg_versions, align 8, !dbg !98, !tbaa !11
  %version135 = load i64, ptr %version, align 8, !dbg !98, !tbaa !11
  %call136 = call i64 @List.push(i64 %pkg_versions134, i64 %version135), !dbg !98
  %pkg_checksums137 = load i64, ptr %pkg_checksums, align 8, !dbg !98, !tbaa !11
  %call138 = call i64 @List.push(i64 %pkg_checksums137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !98
  %pkg_source_urls139 = load i64, ptr %pkg_source_urls, align 8, !dbg !98, !tbaa !11
  %source_dir140 = load i64, ptr %source_dir, align 8, !dbg !98, !tbaa !11
  %call141 = call i64 @List.push(i64 %pkg_source_urls139, i64 %source_dir140), !dbg !98
  %pkg_local_paths142 = load i64, ptr %pkg_local_paths, align 8, !dbg !98, !tbaa !11
  %vendor_dir143 = load i64, ptr %vendor_dir, align 8, !dbg !98, !tbaa !11
  %call144 = call i64 @List.push(i64 %pkg_local_paths142, i64 %vendor_dir143), !dbg !98
  %pkg_vendored145 = load i64, ptr %pkg_vendored, align 8, !dbg !98, !tbaa !11
  %call146 = call i64 @List.push(i64 %pkg_vendored145, i64 1), !dbg !98
  %i147 = load i64, ptr %i, align 8, !dbg !99, !tbaa !11
  %add = add i64 %i147, 1, !dbg !99
  store i64 %add, ptr %i, align 8, !dbg !99, !tbaa !11
  br label %while.cond, !dbg !99

then172:                                          ; preds = %while.end
  %r175 = load i64, ptr %r, align 8, !dbg !100, !tbaa !11
  %s.ptr176 = inttoptr i64 %r175 to ptr, !dbg !100
  %field177 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 1, !dbg !100
  store i64 %call167, ptr %field177, align 8, !dbg !100
  %r178 = load i64, ptr %r, align 8, !dbg !101, !tbaa !11
  %s.ptr179 = inttoptr i64 %r178 to ptr, !dbg !101
  %field180 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 2, !dbg !101
  store i64 %struct.i64166, ptr %field180, align 8, !dbg !101
  %r181 = load i64, ptr %r, align 8, !dbg !102, !tbaa !11
  ret i64 %r181, !dbg !102

else173:                                          ; preds = %while.end
  br label %merge174, !dbg !102

merge174:                                         ; preds = %else173
  %r182 = load i64, ptr %r, align 8, !dbg !103, !tbaa !11
  %s.ptr183 = inttoptr i64 %r182 to ptr, !dbg !103
  %field184 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 0, !dbg !103
  store i64 1, ptr %field184, align 8, !dbg !103
  %r185 = load i64, ptr %r, align 8, !dbg !104, !tbaa !11
  %s.ptr186 = inttoptr i64 %r185 to ptr, !dbg !104
  %field187 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 2, !dbg !104
  store i64 %struct.i64166, ptr %field187, align 8, !dbg !104
  %r188 = load i64, ptr %r, align 8, !dbg !105, !tbaa !11
  ret i64 %r188, !dbg !105
}

declare i64 @List.new()

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @List.len(i64)

declare i64 @add_vendor_entry(i64, i64, i64, i64, i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @validate_vendor_manifest(i64)

define i64 @load_vendor_manifest_from_path(i64 %0) !dbg !106 {
entry:
  %path = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %path, align 8, !dbg !105
  %r = alloca i64, align 8, !dbg !110
  %call = call i64 @empty_vendor_manifest_parse_result(), !dbg !110
  store i64 %call, ptr %r, align 8, !dbg !110, !tbaa !11
    #dbg_declare(ptr %r, !108, !DIExpression(), !111)
  %path1 = load i64, ptr %path, align 8, !dbg !112, !tbaa !11
  %call2 = call i64 @fs_read_file(i64 %path1), !dbg !112
  %rd = alloca i64, align 8, !dbg !112
  store i64 %call2, ptr %rd, align 8, !dbg !112
    #dbg_declare(ptr %rd, !109, !DIExpression(), !113)
  %call3 = call i64 @fs_read_ok(i64 %call2), !dbg !112
  %not.cmp = icmp eq i64 %call3, 0, !dbg !112
  %not = zext i1 %not.cmp to i64, !dbg !112
  %cond = trunc i64 %not to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  %path4 = load i64, ptr %path, align 8, !dbg !114, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %path4), !dbg !114
  %r5 = load i64, ptr %r, align 8, !dbg !114, !tbaa !11
  %s.ptr = inttoptr i64 %r5 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !114
  store i64 %concat, ptr %field, align 8, !dbg !114
  %r6 = load i64, ptr %r, align 8, !dbg !115, !tbaa !11
  ret i64 %r6, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %call7 = call i64 @fs_read_contents(i64 %call2), !dbg !116
  %call8 = call i64 @parse_vendor_manifest_from_text(i64 %call7), !dbg !116
  ret i64 %call8, !dbg !116
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/vendor_manifest_parse.vl", directory: ".")
!2 = distinct !DISubprogram(name: "empty_vendor_manifest_parse_result", linkageName: "empty_vendor_manifest_parse_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 21, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "vendor_manifest_parse_missing", linkageName: "vendor_manifest_parse_missing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "r", scope: !6, file: !1, line: 29, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 29, column: 5, scope: !6)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 29, scope: !6)
!16 = !DILocation(line: 30, column: 17, scope: !6)
!17 = !DILocation(line: 31, column: 5, scope: !6)
!18 = distinct !DISubprogram(name: "vendor_manifest_parse_ok", linkageName: "vendor_manifest_parse_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 34, column: 71, scope: !18)
!20 = distinct !DISubprogram(name: "vendor_manifest_parse_error_msg", linkageName: "vendor_manifest_parse_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 35, column: 80, scope: !20)
!22 = distinct !DISubprogram(name: "vendor_manifest_parse_get", linkageName: "vendor_manifest_parse_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 36, column: 82, scope: !22)
!24 = distinct !DISubprogram(name: "parse_vendor_manifest_from_text", linkageName: "parse_vendor_manifest_from_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44}
!26 = !DILocalVariable(name: "r", scope: !24, file: !1, line: 39, type: !9)
!27 = !DILocalVariable(name: "doc", scope: !24, file: !1, line: 40, type: !9)
!28 = !DILocalVariable(name: "err", scope: !24, file: !1, line: 41, type: !9)
!29 = !DILocalVariable(name: "pkg_names", scope: !24, file: !1, line: 47, type: !9)
!30 = !DILocalVariable(name: "pkg_versions", scope: !24, file: !1, line: 48, type: !9)
!31 = !DILocalVariable(name: "pkg_checksums", scope: !24, file: !1, line: 49, type: !9)
!32 = !DILocalVariable(name: "pkg_source_urls", scope: !24, file: !1, line: 50, type: !9)
!33 = !DILocalVariable(name: "pkg_local_paths", scope: !24, file: !1, line: 51, type: !9)
!34 = !DILocalVariable(name: "pkg_vendored", scope: !24, file: !1, line: 52, type: !9)
!35 = !DILocalVariable(name: "pkg_count", scope: !24, file: !1, line: 53, type: !9)
!36 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 54, type: !9)
!37 = !DILocalVariable(name: "name", scope: !24, file: !1, line: 56, type: !9)
!38 = !DILocalVariable(name: "version", scope: !24, file: !1, line: 61, type: !9)
!39 = !DILocalVariable(name: "source_dir", scope: !24, file: !1, line: 66, type: !9)
!40 = !DILocalVariable(name: "vendor_dir", scope: !24, file: !1, line: 71, type: !9)
!41 = !DILocalVariable(name: "manifest_so_far", scope: !24, file: !1, line: 76, type: !9)
!42 = !DILocalVariable(name: "append_err", scope: !24, file: !1, line: 87, type: !9)
!43 = !DILocalVariable(name: "manifest", scope: !24, file: !1, line: 102, type: !9)
!44 = !DILocalVariable(name: "validation", scope: !24, file: !1, line: 113, type: !9)
!45 = !DILocation(line: 39, column: 5, scope: !24)
!46 = !DILocation(line: 39, scope: !24)
!47 = !DILocation(line: 40, column: 5, scope: !24)
!48 = !DILocation(line: 40, scope: !24)
!49 = !DILocation(line: 41, column: 5, scope: !24)
!50 = !DILocation(line: 41, scope: !24)
!51 = !{!52, !52, i64 0}
!52 = !{!"vela_ptr", !13, i64 0}
!53 = !DILocation(line: 43, column: 21, scope: !24)
!54 = !DILocation(line: 44, column: 9, scope: !24)
!55 = !DILocation(line: 47, column: 5, scope: !24)
!56 = !DILocation(line: 47, scope: !24)
!57 = !DILocation(line: 48, column: 5, scope: !24)
!58 = !DILocation(line: 48, scope: !24)
!59 = !DILocation(line: 49, column: 5, scope: !24)
!60 = !DILocation(line: 49, scope: !24)
!61 = !DILocation(line: 50, column: 5, scope: !24)
!62 = !DILocation(line: 50, scope: !24)
!63 = !DILocation(line: 51, column: 5, scope: !24)
!64 = !DILocation(line: 51, scope: !24)
!65 = !DILocation(line: 52, column: 5, scope: !24)
!66 = !DILocation(line: 52, scope: !24)
!67 = !DILocation(line: 53, column: 5, scope: !24)
!68 = !DILocation(line: 53, scope: !24)
!69 = !DILocation(line: 54, column: 5, scope: !24)
!70 = !DILocation(line: 54, scope: !24)
!71 = !DILocation(line: 55, column: 5, scope: !24)
!72 = !DILocation(line: 56, column: 9, scope: !24)
!73 = !DILocation(line: 56, scope: !24)
!74 = !DILocation(line: 102, column: 5, scope: !24)
!75 = !DILocation(line: 102, scope: !24)
!76 = !DILocation(line: 113, column: 5, scope: !24)
!77 = !DILocation(line: 113, scope: !24)
!78 = !DILocation(line: 59, column: 30, scope: !24)
!79 = !DILocation(line: 61, column: 9, scope: !24)
!80 = !DILocation(line: 61, scope: !24)
!81 = !DILocation(line: 58, column: 38, scope: !24)
!82 = !DILocation(line: 64, column: 30, scope: !24)
!83 = !DILocation(line: 66, column: 9, scope: !24)
!84 = !DILocation(line: 66, scope: !24)
!85 = !DILocation(line: 63, column: 41, scope: !24)
!86 = !DILocation(line: 69, column: 30, scope: !24)
!87 = !DILocation(line: 71, column: 9, scope: !24)
!88 = !DILocation(line: 71, scope: !24)
!89 = !DILocation(line: 68, column: 44, scope: !24)
!90 = !DILocation(line: 74, column: 30, scope: !24)
!91 = !DILocation(line: 76, column: 9, scope: !24)
!92 = !DILocation(line: 76, scope: !24)
!93 = !DILocation(line: 87, column: 9, scope: !24)
!94 = !DILocation(line: 87, scope: !24)
!95 = !DILocation(line: 73, column: 44, scope: !24)
!96 = !DILocation(line: 89, column: 25, scope: !24)
!97 = !DILocation(line: 90, column: 24, scope: !24)
!98 = !DILocation(line: 91, column: 13, scope: !24)
!99 = !DILocation(line: 99, column: 11, scope: !24)
!100 = !DILocation(line: 115, column: 21, scope: !24)
!101 = !DILocation(line: 116, column: 20, scope: !24)
!102 = !DILocation(line: 117, column: 9, scope: !24)
!103 = !DILocation(line: 119, column: 10, scope: !24)
!104 = !DILocation(line: 120, column: 16, scope: !24)
!105 = !DILocation(line: 121, column: 5, scope: !24)
!106 = distinct !DISubprogram(name: "load_vendor_manifest_from_path", linkageName: "load_vendor_manifest_from_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109}
!108 = !DILocalVariable(name: "r", scope: !106, file: !1, line: 125, type: !9)
!109 = !DILocalVariable(name: "rd", scope: !106, file: !1, line: 126, type: !9)
!110 = !DILocation(line: 125, column: 5, scope: !106)
!111 = !DILocation(line: 125, scope: !106)
!112 = !DILocation(line: 126, column: 5, scope: !106)
!113 = !DILocation(line: 126, scope: !106)
!114 = !DILocation(line: 128, column: 21, scope: !106)
!115 = !DILocation(line: 129, column: 9, scope: !106)
!116 = !DILocation(line: 131, column: 5, scope: !106)
