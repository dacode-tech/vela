; ModuleID = 'bootstrap/stage2/src/tools/mod/mod_tidy.vl'
source_filename = "bootstrap/stage2/src/tools/mod/mod_tidy.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"/vela.mod\00" }>
@.vstr.3 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"no vela.mod at \00" }>
@.vstr.4 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"manifest parse failed: \00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"/src\00" }>
@.vstr.6 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"use scan failed: \00" }>
@.vstr.7 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"sha256-pending\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"vela mod tidy: declared but unused dependency: \00" }>
@.vstr.10 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"vela mod tidy: imported but undeclared package: \00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"/vela.lock\00" }>
@.vstr.15 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"could not write vela.lock to \00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @fs_dir_exists(i64)

declare i64 @fs_file_exists(i64)

declare i64 @fs_write_file_atomic(i64, i64)

declare i64 @fs_write_ok(i64)

declare i64 @fs_write_error_code(i64)

declare i64 @parse_manifest_from_text(i64)

declare i64 @read_manifest_from_path(i64)

declare i64 @manifest_parse_ok(i64)

declare i64 @manifest_parse_error_msg(i64)

declare i64 @manifest_parse_dep_count(i64)

declare i64 @manifest_parse_dep_name(i64, i64)

declare i64 @manifest_parse_dep_version(i64, i64)

declare i64 @manifest_parse_dep_kind(i64, i64)

declare i64 @manifest_parse_dep_path(i64, i64)

declare i64 @manifest_parse_match_use(i64, i64)

declare i64 @scan_uses_in_tree(i64)

declare i64 @use_scan_ok(i64)

declare i64 @use_scan_error_msg(i64)

declare i64 @use_scan_count(i64)

declare i64 @use_scan_at(i64, i64)

declare i64 @format_lockfile(i64)

define i64 @TidyResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @TidyResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TidyResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @TidyResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TidyResult.__field_get_added_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %added_count = load i64, ptr %f.ptr, align 8
  ret i64 %added_count
}

define i64 @TidyResult.__field_set_added_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TidyResult.__field_get_removed_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %removed_count = load i64, ptr %f.ptr, align 8
  ret i64 %removed_count
}

define i64 @TidyResult.__field_set_removed_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TidyResult.__field_get_unchanged_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %unchanged_count = load i64, ptr %f.ptr, align 8
  ret i64 %unchanged_count
}

define i64 @TidyResult.__field_set_unchanged_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TidyResult.__field_get_lockfile_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %lockfile_path = load i64, ptr %f.ptr, align 8
  ret i64 %lockfile_path
}

define i64 @TidyResult.__field_set_lockfile_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @empty_tidy() !dbg !2 {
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
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define internal i64 @mt_concat(i64 %0, i64 %1) !dbg !6 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !7, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !7, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !7
  ret i64 %call, !dbg !7
}

define i64 @run_mod_tidy(i64 %0) !dbg !12 {
entry:
  %project_root = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %project_root, align 8, !dbg !7
  %r = alloca i64, align 8, !dbg !45
  %call = call i64 @empty_tidy(), !dbg !45
  store i64 %call, ptr %r, align 8, !dbg !45, !tbaa !8
    #dbg_declare(ptr %r, !14, !DIExpression(), !46)
  %project_root1 = load i64, ptr %project_root, align 8, !dbg !47, !tbaa !8
  %call2 = call i64 @mt_concat(i64 %project_root1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !47
  %manifest_path = alloca i64, align 8, !dbg !47
  store i64 %call2, ptr %manifest_path, align 8, !dbg !47
    #dbg_declare(ptr %manifest_path, !16, !DIExpression(), !48)
  %call3 = call i64 @fs_file_exists(i64 %call2), !dbg !47
  %not.cmp = icmp eq i64 %call3, 0, !dbg !47
  %not = zext i1 %not.cmp to i64, !dbg !47
  %cond = trunc i64 %not to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  %call4 = call i64 @mt_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call2), !dbg !49
  %r5 = load i64, ptr %r, align 8, !dbg !49, !tbaa !8
  %s.ptr = inttoptr i64 %r5 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  store i64 %call4, ptr %field, align 8, !dbg !49
  %r6 = load i64, ptr %r, align 8, !dbg !50, !tbaa !8
  ret i64 %r6, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %call7 = call i64 @read_manifest_from_path(i64 %call2), !dbg !51
  %m = alloca i64, align 8, !dbg !51
  store i64 %call7, ptr %m, align 8, !dbg !51
    #dbg_declare(ptr %m, !17, !DIExpression(), !52)
  %call8 = call i64 @manifest_parse_ok(i64 %call7), !dbg !51
  %not.cmp9 = icmp eq i64 %call8, 0, !dbg !51
  %not10 = zext i1 %not.cmp9 to i64, !dbg !51
  %cond11 = trunc i64 %not10 to i1, !dbg !51
  br i1 %cond11, label %then12, label %else13, !dbg !51

then12:                                           ; preds = %merge
  %call15 = call i64 @manifest_parse_error_msg(i64 %call7), !dbg !53
  %call16 = call i64 @mt_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call15), !dbg !53
  %r17 = load i64, ptr %r, align 8, !dbg !53, !tbaa !8
  %s.ptr18 = inttoptr i64 %r17 to ptr, !dbg !53
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !53
  store i64 %call16, ptr %field19, align 8, !dbg !53
  %r20 = load i64, ptr %r, align 8, !dbg !54, !tbaa !8
  ret i64 %r20, !dbg !54

else13:                                           ; preds = %merge
  br label %merge14, !dbg !54

merge14:                                          ; preds = %else13
  %src_root = alloca i64, align 8, !dbg !55
  %project_root21 = load i64, ptr %project_root, align 8, !dbg !55, !tbaa !8
  %call22 = call i64 @mt_concat(i64 %project_root21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !55
  store i64 %call22, ptr %src_root, align 8, !dbg !55, !tbaa !8
    #dbg_declare(ptr %src_root, !18, !DIExpression(), !56)
  %src_root23 = load i64, ptr %src_root, align 8, !dbg !55, !tbaa !8
  %call24 = call i64 @fs_dir_exists(i64 %src_root23), !dbg !55
  %not.cmp25 = icmp eq i64 %call24, 0, !dbg !55
  %not26 = zext i1 %not.cmp25 to i64, !dbg !55
  %cond27 = trunc i64 %not26 to i1, !dbg !55
  br i1 %cond27, label %then28, label %else29, !dbg !55

then28:                                           ; preds = %merge14
  %project_root31 = load i64, ptr %project_root, align 8, !dbg !57, !tbaa !8
  store i64 %project_root31, ptr %src_root, align 8, !dbg !57, !tbaa !8
  br label %merge30, !dbg !57

else29:                                           ; preds = %merge14
  br label %merge30, !dbg !57

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %project_root31, %then28 ], [ 0, %else29 ], !dbg !57
  %src_root32 = load i64, ptr %src_root, align 8, !dbg !58, !tbaa !8
  %call33 = call i64 @scan_uses_in_tree(i64 %src_root32), !dbg !58
  %us = alloca i64, align 8, !dbg !58
  store i64 %call33, ptr %us, align 8, !dbg !58
    #dbg_declare(ptr %us, !19, !DIExpression(), !59)
  %call34 = call i64 @use_scan_ok(i64 %call33), !dbg !58
  %not.cmp35 = icmp eq i64 %call34, 0, !dbg !58
  %not36 = zext i1 %not.cmp35 to i64, !dbg !58
  %cond37 = trunc i64 %not36 to i1, !dbg !58
  br i1 %cond37, label %then38, label %else39, !dbg !58

then38:                                           ; preds = %merge30
  %call41 = call i64 @use_scan_error_msg(i64 %call33), !dbg !60
  %call42 = call i64 @mt_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call41), !dbg !60
  %r43 = load i64, ptr %r, align 8, !dbg !60, !tbaa !8
  %s.ptr44 = inttoptr i64 %r43 to ptr, !dbg !60
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !60
  store i64 %call42, ptr %field45, align 8, !dbg !60
  %r46 = load i64, ptr %r, align 8, !dbg !61, !tbaa !8
  ret i64 %r46, !dbg !61

else39:                                           ; preds = %merge30
  br label %merge40, !dbg !61

merge40:                                          ; preds = %else39
  %call47 = call i64 @manifest_parse_dep_count(i64 %call7), !dbg !62
  %dep_count = alloca i64, align 8, !dbg !62
  store i64 %call47, ptr %dep_count, align 8, !dbg !62
    #dbg_declare(ptr %dep_count, !20, !DIExpression(), !63)
  %used_flags = alloca i64, align 8, !dbg !64
  %call48 = call i64 @List.new(), !dbg !64
  store i64 %call48, ptr %used_flags, align 8, !dbg !64, !tbaa !8
    #dbg_declare(ptr %used_flags, !21, !DIExpression(), !65)
  %d = alloca i64, align 8, !dbg !66
  store i64 0, ptr %d, align 8, !dbg !66, !tbaa !8
    #dbg_declare(ptr %d, !22, !DIExpression(), !67)
  br label %while.cond, !dbg !68

while.cond:                                       ; preds = %while.body, %merge40
  %d49 = load i64, ptr %d, align 8, !dbg !68, !tbaa !8
  %lt = icmp slt i64 %d49, %call47, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond50 = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond50, label %while.body, label %while.end, !dbg !68

while.body:                                       ; preds = %while.cond
  %used_flags51 = load i64, ptr %used_flags, align 8, !dbg !68, !tbaa !8
  %call52 = call i64 @List.push(i64 %used_flags51, i64 0), !dbg !68
  %d53 = load i64, ptr %d, align 8, !dbg !69, !tbaa !8
  %add = add i64 %d53, 1, !dbg !69
  store i64 %add, ptr %d, align 8, !dbg !69, !tbaa !8
  br label %while.cond, !dbg !69

while.end:                                        ; preds = %while.cond
  %added_uses = alloca i64, align 8, !dbg !70
  %call54 = call i64 @List.new(), !dbg !70
  store i64 %call54, ptr %added_uses, align 8, !dbg !70, !tbaa !8
    #dbg_declare(ptr %added_uses, !23, !DIExpression(), !71)
  %call55 = call i64 @use_scan_count(i64 %call33), !dbg !72
  %uc = alloca i64, align 8, !dbg !72
  store i64 %call55, ptr %uc, align 8, !dbg !72
    #dbg_declare(ptr %uc, !24, !DIExpression(), !73)
  %i = alloca i64, align 8, !dbg !74
  store i64 0, ptr %i, align 8, !dbg !74, !tbaa !8
    #dbg_declare(ptr %i, !25, !DIExpression(), !75)
  br label %while.cond56, !dbg !76

while.cond56:                                     ; preds = %merge69, %while.end
  %i59 = load i64, ptr %i, align 8, !dbg !76, !tbaa !8
  %lt60 = icmp slt i64 %i59, %call55, !dbg !76
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !76
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !76
  br i1 %cond62, label %while.body57, label %while.end58, !dbg !76

while.body57:                                     ; preds = %while.cond56
  %i63 = load i64, ptr %i, align 8, !dbg !77, !tbaa !8
  %call64 = call i64 @use_scan_at(i64 %call33, i64 %i63), !dbg !77
  %u = alloca i64, align 8, !dbg !77
  store i64 %call64, ptr %u, align 8, !dbg !77
    #dbg_declare(ptr %u, !26, !DIExpression(), !78)
  %call65 = call i64 @manifest_parse_match_use(i64 %call7, i64 %call64), !dbg !79
  %idx = alloca i64, align 8, !dbg !79
  store i64 %call65, ptr %idx, align 8, !dbg !79
    #dbg_declare(ptr %idx, !27, !DIExpression(), !80)
  %ge = icmp sge i64 %call65, 0, !dbg !79
  %ge.i64 = zext i1 %ge to i64, !dbg !79
  %cond66 = trunc i64 %ge.i64 to i1, !dbg !79
  br i1 %cond66, label %then67, label %else68, !dbg !79

while.end58:                                      ; preds = %while.cond56
  %entries = alloca i64, align 8, !dbg !81
  %call87 = call i64 @List.new(), !dbg !81
  store i64 %call87, ptr %entries, align 8, !dbg !81, !tbaa !8
    #dbg_declare(ptr %entries, !28, !DIExpression(), !82)
  %entry_versions = alloca i64, align 8, !dbg !83
  %call88 = call i64 @List.new(), !dbg !83
  store i64 %call88, ptr %entry_versions, align 8, !dbg !83, !tbaa !8
    #dbg_declare(ptr %entry_versions, !29, !DIExpression(), !84)
  %entry_checksums = alloca i64, align 8, !dbg !85
  %call89 = call i64 @List.new(), !dbg !85
  store i64 %call89, ptr %entry_checksums, align 8, !dbg !85, !tbaa !8
    #dbg_declare(ptr %entry_checksums, !30, !DIExpression(), !86)
  %entry_sources = alloca i64, align 8, !dbg !87
  %call90 = call i64 @List.new(), !dbg !87
  store i64 %call90, ptr %entry_sources, align 8, !dbg !87, !tbaa !8
    #dbg_declare(ptr %entry_sources, !31, !DIExpression(), !88)
  %entry_urls = alloca i64, align 8, !dbg !89
  %call91 = call i64 @List.new(), !dbg !89
  store i64 %call91, ptr %entry_urls, align 8, !dbg !89, !tbaa !8
    #dbg_declare(ptr %entry_urls, !32, !DIExpression(), !90)
  %unchanged = alloca i64, align 8, !dbg !91
  store i64 0, ptr %unchanged, align 8, !dbg !91, !tbaa !8
    #dbg_declare(ptr %unchanged, !33, !DIExpression(), !92)
  %removed = alloca i64, align 8, !dbg !93
  store i64 0, ptr %removed, align 8, !dbg !93, !tbaa !8
    #dbg_declare(ptr %removed, !34, !DIExpression(), !94)
  %k = alloca i64, align 8, !dbg !95
  store i64 0, ptr %k, align 8, !dbg !95, !tbaa !8
    #dbg_declare(ptr %k, !35, !DIExpression(), !96)
  br label %while.cond92, !dbg !97

then67:                                           ; preds = %while.body57
  %used_flags70 = load i64, ptr %used_flags, align 8, !dbg !98, !tbaa !8
  %ref = load ptr, ptr %used_flags, align 8, !dbg !98, !tbaa !99
  %call71 = call i64 @mark_used(ptr %ref, i64 %call65), !dbg !98
  store i64 %call71, ptr %used_flags, align 8, !dbg !98, !tbaa !8
  br label %merge69, !dbg !98

else68:                                           ; preds = %while.body57
  %added_uses72 = load i64, ptr %added_uses, align 8, !dbg !98, !tbaa !8
  %ref73 = load ptr, ptr %added_uses, align 8, !dbg !98, !tbaa !99
  %call74 = call i64 @list_has_str(ptr %ref73, i64 %call64), !dbg !98
  %not.cmp75 = icmp eq i64 %call74, 0, !dbg !98
  %not76 = zext i1 %not.cmp75 to i64, !dbg !98
  %cond77 = trunc i64 %not76 to i1, !dbg !98
  br i1 %cond77, label %then78, label %else79, !dbg !98

merge69:                                          ; preds = %merge80, %then67
  %ifval84 = phi i64 [ %call71, %then67 ], [ %ifval83, %merge80 ], !dbg !98
  %i85 = load i64, ptr %i, align 8, !dbg !101, !tbaa !8
  %add86 = add i64 %i85, 1, !dbg !101
  store i64 %add86, ptr %i, align 8, !dbg !101, !tbaa !8
  br label %while.cond56, !dbg !101

then78:                                           ; preds = %else68
  %added_uses81 = load i64, ptr %added_uses, align 8, !dbg !98, !tbaa !8
  %call82 = call i64 @List.push(i64 %added_uses81, i64 %call64), !dbg !98
  br label %merge80, !dbg !98

else79:                                           ; preds = %else68
  br label %merge80, !dbg !98

merge80:                                          ; preds = %else79, %then78
  %ifval83 = phi i64 [ %call82, %then78 ], [ 0, %else79 ], !dbg !98
  br label %merge69, !dbg !98

while.cond92:                                     ; preds = %merge107, %while.end58
  %k95 = load i64, ptr %k, align 8, !dbg !97, !tbaa !8
  %lt96 = icmp slt i64 %k95, %call47, !dbg !97
  %lt.i6497 = zext i1 %lt96 to i64, !dbg !97
  %cond98 = trunc i64 %lt.i6497 to i1, !dbg !97
  br i1 %cond98, label %while.body93, label %while.end94, !dbg !97

while.body93:                                     ; preds = %while.cond92
  %used_flags99 = load i64, ptr %used_flags, align 8, !dbg !102, !tbaa !8
  %k100 = load i64, ptr %k, align 8, !dbg !102, !tbaa !8
  %idx101 = call i64 @List.__index(i64 %used_flags99, i64 %k100), !dbg !102
  %flag = alloca i64, align 8, !dbg !102
  store i64 %idx101, ptr %flag, align 8, !dbg !102
    #dbg_declare(ptr %flag, !36, !DIExpression(), !103)
  %k102 = load i64, ptr %k, align 8, !dbg !104, !tbaa !8
  %call103 = call i64 @manifest_parse_dep_name(i64 %call7, i64 %k102), !dbg !104
  %dep_name = alloca i64, align 8, !dbg !104
  store i64 %call103, ptr %dep_name, align 8, !dbg !104
    #dbg_declare(ptr %dep_name, !37, !DIExpression(), !105)
  %eq = icmp eq i64 %idx101, 1, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond104 = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond104, label %then105, label %else106, !dbg !104

while.end94:                                      ; preds = %while.cond92
  %w = alloca i64, align 8, !dbg !106
  store i64 0, ptr %w, align 8, !dbg !106, !tbaa !8
    #dbg_declare(ptr %w, !39, !DIExpression(), !107)
  br label %while.cond141, !dbg !108

then105:                                          ; preds = %while.body93
  %entries108 = load i64, ptr %entries, align 8, !dbg !104, !tbaa !8
  %call109 = call i64 @List.push(i64 %entries108, i64 %call103), !dbg !104
  %entry_versions110 = load i64, ptr %entry_versions, align 8, !dbg !104, !tbaa !8
  %k111 = load i64, ptr %k, align 8, !dbg !104, !tbaa !8
  %call112 = call i64 @manifest_parse_dep_version(i64 %call7, i64 %k111), !dbg !104
  %call113 = call i64 @List.push(i64 %entry_versions110, i64 %call112), !dbg !104
  %entry_checksums114 = load i64, ptr %entry_checksums, align 8, !dbg !104, !tbaa !8
  %call115 = call i64 @List.push(i64 %entry_checksums114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !104
  %k116 = load i64, ptr %k, align 8, !dbg !109, !tbaa !8
  %call117 = call i64 @manifest_parse_dep_path(i64 %call7, i64 %k116), !dbg !109
  %path_str = alloca i64, align 8, !dbg !109
  store i64 %call117, ptr %path_str, align 8, !dbg !109
    #dbg_declare(ptr %path_str, !38, !DIExpression(), !110)
  %call118 = call i64 @len(i64 %call117), !dbg !109
  %gt = icmp sgt i64 %call118, 0, !dbg !109
  %gt.i64 = zext i1 %gt to i64, !dbg !109
  %cond119 = trunc i64 %gt.i64 to i1, !dbg !109
  br i1 %cond119, label %then120, label %else121, !dbg !109

else106:                                          ; preds = %while.body93
  %removed134 = load i64, ptr %removed, align 8, !dbg !111, !tbaa !8
  %add135 = add i64 %removed134, 1, !dbg !111
  store i64 %add135, ptr %removed, align 8, !dbg !111, !tbaa !8
  %call136 = call i64 @mt_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call103), !dbg !111
  %call137 = call i64 @eprintln(i64 %call136), !dbg !111
  br label %merge107, !dbg !111

merge107:                                         ; preds = %else106, %merge122
  %ifval138 = phi i64 [ %add133, %merge122 ], [ %call137, %else106 ], !dbg !111
  %k139 = load i64, ptr %k, align 8, !dbg !112, !tbaa !8
  %add140 = add i64 %k139, 1, !dbg !112
  store i64 %add140, ptr %k, align 8, !dbg !112, !tbaa !8
  br label %while.cond92, !dbg !112

then120:                                          ; preds = %then105
  %entry_sources123 = load i64, ptr %entry_sources, align 8, !dbg !109, !tbaa !8
  %call124 = call i64 @List.push(i64 %entry_sources123, i64 2), !dbg !109
  %entry_urls125 = load i64, ptr %entry_urls, align 8, !dbg !109, !tbaa !8
  %call126 = call i64 @List.push(i64 %entry_urls125, i64 %call117), !dbg !109
  br label %merge122, !dbg !109

else121:                                          ; preds = %then105
  %entry_sources127 = load i64, ptr %entry_sources, align 8, !dbg !109, !tbaa !8
  %call128 = call i64 @List.push(i64 %entry_sources127, i64 0), !dbg !109
  %entry_urls129 = load i64, ptr %entry_urls, align 8, !dbg !109, !tbaa !8
  %call130 = call i64 @List.push(i64 %entry_urls129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !109
  br label %merge122, !dbg !109

merge122:                                         ; preds = %else121, %then120
  %ifval131 = phi i64 [ %call126, %then120 ], [ %call130, %else121 ], !dbg !109
  %unchanged132 = load i64, ptr %unchanged, align 8, !dbg !113, !tbaa !8
  %add133 = add i64 %unchanged132, 1, !dbg !113
  store i64 %add133, ptr %unchanged, align 8, !dbg !113, !tbaa !8
  br label %merge107, !dbg !113

while.cond141:                                    ; preds = %while.body142, %while.end94
  %w144 = load i64, ptr %w, align 8, !dbg !108, !tbaa !8
  %added_uses145 = load i64, ptr %added_uses, align 8, !dbg !108, !tbaa !8
  %call146 = call i64 @List.len(i64 %added_uses145), !dbg !108
  %lt147 = icmp slt i64 %w144, %call146, !dbg !108
  %lt.i64148 = zext i1 %lt147 to i64, !dbg !108
  %cond149 = trunc i64 %lt.i64148 to i1, !dbg !108
  br i1 %cond149, label %while.body142, label %while.end143, !dbg !108

while.body142:                                    ; preds = %while.cond141
  %added_uses150 = load i64, ptr %added_uses, align 8, !dbg !114, !tbaa !8
  %w151 = load i64, ptr %w, align 8, !dbg !114, !tbaa !8
  %idx152 = call i64 @List.__index(i64 %added_uses150, i64 %w151), !dbg !114
  %u153 = alloca i64, align 8, !dbg !114
  store i64 %idx152, ptr %u153, align 8, !dbg !114
    #dbg_declare(ptr %u153, !40, !DIExpression(), !115)
  %call154 = call i64 @mt_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %idx152), !dbg !114
  %call155 = call i64 @eprintln(i64 %call154), !dbg !114
  %w156 = load i64, ptr %w, align 8, !dbg !116, !tbaa !8
  %add157 = add i64 %w156, 1, !dbg !116
  store i64 %add157, ptr %w, align 8, !dbg !116, !tbaa !8
  br label %while.cond141, !dbg !116

while.end143:                                     ; preds = %while.cond141
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !117
  store i64 1, ptr %field158, align 8, !dbg !117
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field159, align 8, !dbg !117
  %entries160 = load i64, ptr %entries, align 8, !dbg !117, !tbaa !8
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !117
  store i64 %entries160, ptr %field161, align 8, !dbg !117
  %entry_versions162 = load i64, ptr %entry_versions, align 8, !dbg !117, !tbaa !8
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !117
  store i64 %entry_versions162, ptr %field163, align 8, !dbg !117
  %entry_checksums164 = load i64, ptr %entry_checksums, align 8, !dbg !117, !tbaa !8
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !117
  store i64 %entry_checksums164, ptr %field165, align 8, !dbg !117
  %entry_sources166 = load i64, ptr %entry_sources, align 8, !dbg !117, !tbaa !8
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !117
  store i64 %entry_sources166, ptr %field167, align 8, !dbg !117
  %entry_urls168 = load i64, ptr %entry_urls, align 8, !dbg !117, !tbaa !8
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !117
  store i64 %entry_urls168, ptr %field169, align 8, !dbg !117
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field170, align 8, !dbg !117
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field171, align 8, !dbg !117
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !117
  %lf = alloca i64, align 8, !dbg !117
  store i64 %struct.i64, ptr %lf, align 8, !dbg !117
    #dbg_declare(ptr %lf, !41, !DIExpression(), !118)
  %call172 = call i64 @format_lockfile(i64 %struct.i64), !dbg !119
  %lock_text = alloca i64, align 8, !dbg !119
  store i64 %call172, ptr %lock_text, align 8, !dbg !119
    #dbg_declare(ptr %lock_text, !42, !DIExpression(), !120)
  %project_root173 = load i64, ptr %project_root, align 8, !dbg !121, !tbaa !8
  %call174 = call i64 @mt_concat(i64 %project_root173, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !121
  %lock_path = alloca i64, align 8, !dbg !121
  store i64 %call174, ptr %lock_path, align 8, !dbg !121
    #dbg_declare(ptr %lock_path, !43, !DIExpression(), !122)
  %call175 = call i64 @fs_write_file_atomic(i64 %call174, i64 %call172), !dbg !123
  %wr = alloca i64, align 8, !dbg !123
  store i64 %call175, ptr %wr, align 8, !dbg !123
    #dbg_declare(ptr %wr, !44, !DIExpression(), !124)
  %call176 = call i64 @fs_write_ok(i64 %call175), !dbg !123
  %not.cmp177 = icmp eq i64 %call176, 0, !dbg !123
  %not178 = zext i1 %not.cmp177 to i64, !dbg !123
  %cond179 = trunc i64 %not178 to i1, !dbg !123
  br i1 %cond179, label %then180, label %else181, !dbg !123

then180:                                          ; preds = %while.end143
  %call183 = call i64 @mt_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call174), !dbg !125
  %r184 = load i64, ptr %r, align 8, !dbg !125, !tbaa !8
  %s.ptr185 = inttoptr i64 %r184 to ptr, !dbg !125
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 1, !dbg !125
  store i64 %call183, ptr %field186, align 8, !dbg !125
  %r187 = load i64, ptr %r, align 8, !dbg !126, !tbaa !8
  ret i64 %r187, !dbg !126

else181:                                          ; preds = %while.end143
  br label %merge182, !dbg !126

merge182:                                         ; preds = %else181
  %r188 = load i64, ptr %r, align 8, !dbg !127, !tbaa !8
  %s.ptr189 = inttoptr i64 %r188 to ptr, !dbg !127
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 0, !dbg !127
  store i64 1, ptr %field190, align 8, !dbg !127
  %added_uses191 = load i64, ptr %added_uses, align 8, !dbg !128, !tbaa !8
  %call192 = call i64 @List.len(i64 %added_uses191), !dbg !128
  %r193 = load i64, ptr %r, align 8, !dbg !128, !tbaa !8
  %s.ptr194 = inttoptr i64 %r193 to ptr, !dbg !128
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 2, !dbg !128
  store i64 %call192, ptr %field195, align 8, !dbg !128
  %removed196 = load i64, ptr %removed, align 8, !dbg !129, !tbaa !8
  %r197 = load i64, ptr %r, align 8, !dbg !129, !tbaa !8
  %s.ptr198 = inttoptr i64 %r197 to ptr, !dbg !129
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 3, !dbg !129
  store i64 %removed196, ptr %field199, align 8, !dbg !129
  %unchanged200 = load i64, ptr %unchanged, align 8, !dbg !130, !tbaa !8
  %r201 = load i64, ptr %r, align 8, !dbg !130, !tbaa !8
  %s.ptr202 = inttoptr i64 %r201 to ptr, !dbg !130
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr202, i32 0, i32 4, !dbg !130
  store i64 %unchanged200, ptr %field203, align 8, !dbg !130
  %r204 = load i64, ptr %r, align 8, !dbg !131, !tbaa !8
  %s.ptr205 = inttoptr i64 %r204 to ptr, !dbg !131
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 5, !dbg !131
  store i64 %call174, ptr %field206, align 8, !dbg !131
  %r207 = load i64, ptr %r, align 8, !dbg !132, !tbaa !8
  ret i64 %r207, !dbg !132
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @mark_used(i64 %0, i64 %1) !dbg !133 {
entry:
  %xs = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %xs, align 8, !dbg !137
  %idx = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %idx, align 8, !dbg !137
  %out = alloca i64, align 8, !dbg !141
  %call = call i64 @List.new(), !dbg !141
  store i64 %call, ptr %out, align 8, !dbg !141, !tbaa !8
    #dbg_declare(ptr %out, !135, !DIExpression(), !142)
  %i = alloca i64, align 8, !dbg !143
  store i64 0, ptr %i, align 8, !dbg !143, !tbaa !8
    #dbg_declare(ptr %i, !136, !DIExpression(), !144)
  br label %while.cond, !dbg !145

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !145, !tbaa !8
  %xs2 = load i64, ptr %xs, align 8, !dbg !145, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !145
  %lt = icmp slt i64 %i1, %tlen, !dbg !145
  %lt.i64 = zext i1 %lt to i64, !dbg !145
  %cond = trunc i64 %lt.i64 to i1, !dbg !145
  br i1 %cond, label %while.body, label %while.end, !dbg !145

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !145, !tbaa !8
  %idx4 = load i64, ptr %idx, align 8, !dbg !145, !tbaa !8
  %eq = icmp eq i64 %i3, %idx4, !dbg !145
  %eq.i64 = zext i1 %eq to i64, !dbg !145
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !145
  br i1 %cond5, label %then, label %else, !dbg !145

while.end:                                        ; preds = %while.cond
  %out13 = load i64, ptr %out, align 8, !dbg !146, !tbaa !8
  ret i64 %out13, !dbg !146

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !145, !tbaa !8
  %call7 = call i64 @List.push(i64 %out6, i64 1), !dbg !145
  br label %merge, !dbg !145

else:                                             ; preds = %while.body
  %out8 = load i64, ptr %out, align 8, !dbg !145, !tbaa !8
  %xs9 = load i64, ptr %xs, align 8, !dbg !145, !tbaa !8
  %i10 = load i64, ptr %i, align 8, !dbg !145, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %xs9, i64 %i10), !dbg !145
  %call11 = call i64 @List.push(i64 %out8, i64 %tget), !dbg !145
  br label %merge, !dbg !145

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call11, %else ], !dbg !145
  %i12 = load i64, ptr %i, align 8, !dbg !147, !tbaa !8
  %add = add i64 %i12, 1, !dbg !147
  store i64 %add, ptr %i, align 8, !dbg !147, !tbaa !8
  br label %while.cond, !dbg !147
}

define internal i64 @list_has_str(i64 %0, i64 %1) !dbg !138 {
entry:
  %xs = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %xs, align 8, !dbg !132
  %name = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %name, align 8, !dbg !132
  %i = alloca i64, align 8, !dbg !148
  store i64 0, ptr %i, align 8, !dbg !148, !tbaa !8
    #dbg_declare(ptr %i, !140, !DIExpression(), !149)
  br label %while.cond, !dbg !150

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !150, !tbaa !8
  %xs2 = load i64, ptr %xs, align 8, !dbg !150, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !150
  %lt = icmp slt i64 %i1, %tlen, !dbg !150
  %lt.i64 = zext i1 %lt to i64, !dbg !150
  %cond = trunc i64 %lt.i64 to i1, !dbg !150
  br i1 %cond, label %while.body, label %while.end, !dbg !150

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !150, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !150, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !150
  %name5 = load i64, ptr %name, align 8, !dbg !150, !tbaa !8
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !150
  %cond6 = trunc i64 %streq to i1, !dbg !150
  br i1 %cond6, label %then, label %else, !dbg !150

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !137

then:                                             ; preds = %while.body
  ret i64 1, !dbg !151

else:                                             ; preds = %while.body
  br label %merge, !dbg !151

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !152, !tbaa !8
  %add = add i64 %i7, 1, !dbg !152
  store i64 %add, ptr %i, align 8, !dbg !152, !tbaa !8
  br label %while.cond, !dbg !152
}

declare i64 @List.__index(i64, i64)

declare i64 @len(i64)

declare i64 @List.len(i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @mod_tidy_ok(i64 %0) !dbg !153 {
entry:
  %r = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %r, align 8, !dbg !146
  %r1 = load i64, ptr %r, align 8, !dbg !146, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !146
  %ok = load i64, ptr %field, align 8, !dbg !146
  ret i64 %ok, !dbg !146
}

define i64 @mod_tidy_error_msg(i64 %0) !dbg !154 {
entry:
  %r = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %r, align 8, !dbg !146
  %r1 = load i64, ptr %r, align 8, !dbg !146, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !146
  %error_msg = load i64, ptr %field, align 8, !dbg !146
  ret i64 %error_msg, !dbg !146
}

define i64 @mod_tidy_added_count(i64 %0) !dbg !155 {
entry:
  %r = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %r, align 8, !dbg !146
  %r1 = load i64, ptr %r, align 8, !dbg !146, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !146
  %added_count = load i64, ptr %field, align 8, !dbg !146
  ret i64 %added_count, !dbg !146
}

define i64 @mod_tidy_removed_count(i64 %0) !dbg !156 {
entry:
  %r = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %r, align 8, !dbg !146
  %r1 = load i64, ptr %r, align 8, !dbg !146, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !146
  %removed_count = load i64, ptr %field, align 8, !dbg !146
  ret i64 %removed_count, !dbg !146
}

define i64 @mod_tidy_unchanged_count(i64 %0) !dbg !157 {
entry:
  %r = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %r, align 8, !dbg !146
  %r1 = load i64, ptr %r, align 8, !dbg !146, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !146
  %unchanged_count = load i64, ptr %field, align 8, !dbg !146
  ret i64 %unchanged_count, !dbg !146
}

define i64 @mod_tidy_lockfile_path(i64 %0) !dbg !158 {
entry:
  %r = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %r, align 8, !dbg !146
  %r1 = load i64, ptr %r, align 8, !dbg !146, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !146
  %lockfile_path = load i64, ptr %field, align 8, !dbg !146
  ret i64 %lockfile_path, !dbg !146
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_tidy.vl", directory: ".")
!2 = distinct !DISubprogram(name: "empty_tidy", linkageName: "empty_tidy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 65, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "mt_concat", linkageName: "mt_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 75, column: 45, scope: !6)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = distinct !DISubprogram(name: "run_mod_tidy", linkageName: "run_mod_tidy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44}
!14 = !DILocalVariable(name: "r", scope: !12, file: !1, line: 80, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "manifest_path", scope: !12, file: !1, line: 82, type: !15)
!17 = !DILocalVariable(name: "m", scope: !12, file: !1, line: 87, type: !15)
!18 = !DILocalVariable(name: "src_root", scope: !12, file: !1, line: 93, type: !15)
!19 = !DILocalVariable(name: "us", scope: !12, file: !1, line: 98, type: !15)
!20 = !DILocalVariable(name: "dep_count", scope: !12, file: !1, line: 105, type: !15)
!21 = !DILocalVariable(name: "used_flags", scope: !12, file: !1, line: 106, type: !15)
!22 = !DILocalVariable(name: "d", scope: !12, file: !1, line: 107, type: !15)
!23 = !DILocalVariable(name: "added_uses", scope: !12, file: !1, line: 113, type: !15)
!24 = !DILocalVariable(name: "uc", scope: !12, file: !1, line: 114, type: !15)
!25 = !DILocalVariable(name: "i", scope: !12, file: !1, line: 115, type: !15)
!26 = !DILocalVariable(name: "u", scope: !12, file: !1, line: 117, type: !15)
!27 = !DILocalVariable(name: "idx", scope: !12, file: !1, line: 118, type: !15)
!28 = !DILocalVariable(name: "entries", scope: !12, file: !1, line: 130, type: !15)
!29 = !DILocalVariable(name: "entry_versions", scope: !12, file: !1, line: 131, type: !15)
!30 = !DILocalVariable(name: "entry_checksums", scope: !12, file: !1, line: 132, type: !15)
!31 = !DILocalVariable(name: "entry_sources", scope: !12, file: !1, line: 133, type: !15)
!32 = !DILocalVariable(name: "entry_urls", scope: !12, file: !1, line: 134, type: !15)
!33 = !DILocalVariable(name: "unchanged", scope: !12, file: !1, line: 136, type: !15)
!34 = !DILocalVariable(name: "removed", scope: !12, file: !1, line: 137, type: !15)
!35 = !DILocalVariable(name: "k", scope: !12, file: !1, line: 138, type: !15)
!36 = !DILocalVariable(name: "flag", scope: !12, file: !1, line: 140, type: !15)
!37 = !DILocalVariable(name: "dep_name", scope: !12, file: !1, line: 141, type: !15)
!38 = !DILocalVariable(name: "path_str", scope: !12, file: !1, line: 147, type: !15)
!39 = !DILocalVariable(name: "w", scope: !12, file: !1, line: 164, type: !15)
!40 = !DILocalVariable(name: "u", scope: !12, file: !1, line: 166, type: !15)
!41 = !DILocalVariable(name: "lf", scope: !12, file: !1, line: 171, type: !15)
!42 = !DILocalVariable(name: "lock_text", scope: !12, file: !1, line: 183, type: !15)
!43 = !DILocalVariable(name: "lock_path", scope: !12, file: !1, line: 184, type: !15)
!44 = !DILocalVariable(name: "wr", scope: !12, file: !1, line: 185, type: !15)
!45 = !DILocation(line: 80, column: 5, scope: !12)
!46 = !DILocation(line: 80, scope: !12)
!47 = !DILocation(line: 82, column: 5, scope: !12)
!48 = !DILocation(line: 82, scope: !12)
!49 = !DILocation(line: 84, column: 21, scope: !12)
!50 = !DILocation(line: 85, column: 9, scope: !12)
!51 = !DILocation(line: 87, column: 5, scope: !12)
!52 = !DILocation(line: 87, scope: !12)
!53 = !DILocation(line: 89, column: 21, scope: !12)
!54 = !DILocation(line: 90, column: 9, scope: !12)
!55 = !DILocation(line: 93, column: 5, scope: !12)
!56 = !DILocation(line: 93, scope: !12)
!57 = !DILocation(line: 95, column: 18, scope: !12)
!58 = !DILocation(line: 98, column: 5, scope: !12)
!59 = !DILocation(line: 98, scope: !12)
!60 = !DILocation(line: 100, column: 21, scope: !12)
!61 = !DILocation(line: 101, column: 9, scope: !12)
!62 = !DILocation(line: 105, column: 5, scope: !12)
!63 = !DILocation(line: 105, scope: !12)
!64 = !DILocation(line: 106, column: 5, scope: !12)
!65 = !DILocation(line: 106, scope: !12)
!66 = !DILocation(line: 107, column: 5, scope: !12)
!67 = !DILocation(line: 107, scope: !12)
!68 = !DILocation(line: 108, column: 5, scope: !12)
!69 = !DILocation(line: 110, column: 11, scope: !12)
!70 = !DILocation(line: 113, column: 5, scope: !12)
!71 = !DILocation(line: 113, scope: !12)
!72 = !DILocation(line: 114, column: 5, scope: !12)
!73 = !DILocation(line: 114, scope: !12)
!74 = !DILocation(line: 115, column: 5, scope: !12)
!75 = !DILocation(line: 115, scope: !12)
!76 = !DILocation(line: 116, column: 5, scope: !12)
!77 = !DILocation(line: 117, column: 9, scope: !12)
!78 = !DILocation(line: 117, scope: !12)
!79 = !DILocation(line: 118, column: 9, scope: !12)
!80 = !DILocation(line: 118, scope: !12)
!81 = !DILocation(line: 130, column: 5, scope: !12)
!82 = !DILocation(line: 130, scope: !12)
!83 = !DILocation(line: 131, column: 5, scope: !12)
!84 = !DILocation(line: 131, scope: !12)
!85 = !DILocation(line: 132, column: 5, scope: !12)
!86 = !DILocation(line: 132, scope: !12)
!87 = !DILocation(line: 133, column: 5, scope: !12)
!88 = !DILocation(line: 133, scope: !12)
!89 = !DILocation(line: 134, column: 5, scope: !12)
!90 = !DILocation(line: 134, scope: !12)
!91 = !DILocation(line: 136, column: 5, scope: !12)
!92 = !DILocation(line: 136, scope: !12)
!93 = !DILocation(line: 137, column: 5, scope: !12)
!94 = !DILocation(line: 137, scope: !12)
!95 = !DILocation(line: 138, column: 5, scope: !12)
!96 = !DILocation(line: 138, scope: !12)
!97 = !DILocation(line: 139, column: 5, scope: !12)
!98 = !DILocation(line: 120, column: 24, scope: !12)
!99 = !{!100, !100, i64 0}
!100 = !{!"vela_ptr", !10, i64 0}
!101 = !DILocation(line: 126, column: 11, scope: !12)
!102 = !DILocation(line: 140, column: 9, scope: !12)
!103 = !DILocation(line: 140, scope: !12)
!104 = !DILocation(line: 141, column: 9, scope: !12)
!105 = !DILocation(line: 141, scope: !12)
!106 = !DILocation(line: 164, column: 5, scope: !12)
!107 = !DILocation(line: 164, scope: !12)
!108 = !DILocation(line: 165, column: 5, scope: !12)
!109 = !DILocation(line: 147, column: 13, scope: !12)
!110 = !DILocation(line: 147, scope: !12)
!111 = !DILocation(line: 157, column: 21, scope: !12)
!112 = !DILocation(line: 160, column: 11, scope: !12)
!113 = !DILocation(line: 155, column: 23, scope: !12)
!114 = !DILocation(line: 166, column: 9, scope: !12)
!115 = !DILocation(line: 166, scope: !12)
!116 = !DILocation(line: 168, column: 11, scope: !12)
!117 = !DILocation(line: 171, column: 5, scope: !12)
!118 = !DILocation(line: 171, scope: !12)
!119 = !DILocation(line: 183, column: 5, scope: !12)
!120 = !DILocation(line: 183, scope: !12)
!121 = !DILocation(line: 184, column: 5, scope: !12)
!122 = !DILocation(line: 184, scope: !12)
!123 = !DILocation(line: 185, column: 5, scope: !12)
!124 = !DILocation(line: 185, scope: !12)
!125 = !DILocation(line: 187, column: 21, scope: !12)
!126 = !DILocation(line: 188, column: 9, scope: !12)
!127 = !DILocation(line: 191, column: 10, scope: !12)
!128 = !DILocation(line: 192, column: 19, scope: !12)
!129 = !DILocation(line: 193, column: 21, scope: !12)
!130 = !DILocation(line: 194, column: 23, scope: !12)
!131 = !DILocation(line: 195, column: 21, scope: !12)
!132 = !DILocation(line: 196, column: 5, scope: !12)
!133 = distinct !DISubprogram(name: "mark_used", linkageName: "mark_used", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136}
!135 = !DILocalVariable(name: "out", scope: !133, file: !1, line: 210, type: !15)
!136 = !DILocalVariable(name: "i", scope: !133, file: !1, line: 211, type: !15)
!137 = !DILocation(line: 205, column: 5, scope: !138)
!138 = distinct !DISubprogram(name: "list_has_str", linkageName: "list_has_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140}
!140 = !DILocalVariable(name: "i", scope: !138, file: !1, line: 200, type: !15)
!141 = !DILocation(line: 210, column: 5, scope: !133)
!142 = !DILocation(line: 210, scope: !133)
!143 = !DILocation(line: 211, column: 5, scope: !133)
!144 = !DILocation(line: 211, scope: !133)
!145 = !DILocation(line: 212, column: 5, scope: !133)
!146 = !DILocation(line: 220, column: 5, scope: !133)
!147 = !DILocation(line: 218, column: 11, scope: !133)
!148 = !DILocation(line: 200, column: 5, scope: !138)
!149 = !DILocation(line: 200, scope: !138)
!150 = !DILocation(line: 201, column: 5, scope: !138)
!151 = !DILocation(line: 202, column: 28, scope: !138)
!152 = !DILocation(line: 203, column: 11, scope: !138)
!153 = distinct !DISubprogram(name: "mod_tidy_ok", linkageName: "mod_tidy_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = distinct !DISubprogram(name: "mod_tidy_error_msg", linkageName: "mod_tidy_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = distinct !DISubprogram(name: "mod_tidy_added_count", linkageName: "mod_tidy_added_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = distinct !DISubprogram(name: "mod_tidy_removed_count", linkageName: "mod_tidy_removed_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = distinct !DISubprogram(name: "mod_tidy_unchanged_count", linkageName: "mod_tidy_unchanged_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = distinct !DISubprogram(name: "mod_tidy_lockfile_path", linkageName: "mod_tidy_lockfile_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
