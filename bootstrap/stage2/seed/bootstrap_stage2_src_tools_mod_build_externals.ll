; ModuleID = 'bootstrap/stage2/src/tools/mod/build_externals.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_externals.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"/vela.lock\00" }>
@.vstr.7 = internal constant <{ i64, [84 x i8] }> <{ i64 83, [84 x i8] c"vela mod build: external dependencies require a lockfile; run `vela mod tidy` first\00" }>
@.vstr.8 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"vela mod build: failed to parse vela.lock: \00" }>
@.vstr.9 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"vela mod build: external use path '\00" }>
@.vstr.10 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"' not found in vela.lock; run `vela mod tidy`\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"/vendor/\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.13 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela mod build: vendor source missing for \00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.15 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" (expected \00" }>
@.vstr.16 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"); run `vela mod vendor`\00" }>
@.vstr.17 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela mod build: vendor walk failed for \00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" (errno \00" }>
@.vstr.21 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"); run `vela mod vendor`\00" }>
@.vstr.22 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"vela mod build: vendored package \00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.24 = internal constant <{ i64, [77 x i8] }> <{ i64 76, [77 x i8] c" contains no .vl source files (vendor dir corrupted?); run `vela mod vendor`\00" }>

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

declare i64 @fs_dir_exists(i64)

declare i64 @fs_file_exists(i64)

declare i64 @fs_walk(i64, i64)

declare i64 @fs_list_ok(i64)

declare i64 @fs_list_count(i64)

declare i64 @fs_list_entry_at(i64, i64)

declare i64 @fs_list_error_code(i64)

declare i64 @classify_external_uses(i64, i64)

declare i64 @entry_count(i64)

declare i64 @lockfile_entry_name(i64, i64)

declare i64 @lockfile_entry_version(i64, i64)

declare i64 @load_lockfile_from_path(i64)

declare i64 @lockfile_parse_ok(i64)

declare i64 @lockfile_parse_error_msg(i64)

declare i64 @lockfile_parse_get(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @ExternalsResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ExternalsResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ExternalsResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @ExternalsResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ExternalsResult.__field_get_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %names = load i64, ptr %f.ptr, align 8
  ret i64 %names
}

define i64 @ExternalsResult.__field_set_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ExternalsResult.__field_get_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %versions = load i64, ptr %f.ptr, align 8
  ret i64 %versions
}

define i64 @ExternalsResult.__field_set_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ExternalsResult.__field_get_vendor_dirs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %vendor_dirs = load i64, ptr %f.ptr, align 8
  ret i64 %vendor_dirs
}

define i64 @ExternalsResult.__field_set_vendor_dirs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ExternalsResult.__field_get_src_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %src_counts = load i64, ptr %f.ptr, align 8
  ret i64 %src_counts
}

define i64 @ExternalsResult.__field_set_src_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ExternalsResult.__field_get_src_flat(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %src_flat = load i64, ptr %f.ptr, align 8
  ret i64 %src_flat
}

define i64 @ExternalsResult.__field_set_src_flat(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ext_ok(i64 %0) !dbg !2 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %field, align 8
  ret i64 %ok
}

define i64 @ext_error_msg(i64 %0) !dbg !9 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %field, align 8
  ret i64 %error_msg
}

define i64 @ext_unit_count(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !dbg !14, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !14
  %names = load i64, ptr %field, align 8, !dbg !14
  %xs = alloca i64, align 8, !dbg !14
  store i64 %names, ptr %xs, align 8, !dbg !14
    #dbg_declare(ptr %xs, !12, !DIExpression(), !15)
  %tlen = call i64 @__typed_list_len(i64 %names), !dbg !16
  ret i64 %tlen, !dbg !16
}

declare i64 @__typed_list_len(i64)

define i64 @ext_unit_name(i64 %0, i64 %1) !dbg !17 {
entry:
  %r = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %r, align 8, !dbg !16
  %i = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %i, align 8, !dbg !16
  %r1 = load i64, ptr %r, align 8, !dbg !20, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !20
  %names = load i64, ptr %field, align 8, !dbg !20
  %xs = alloca i64, align 8, !dbg !20
  store i64 %names, ptr %xs, align 8, !dbg !20
    #dbg_declare(ptr %xs, !19, !DIExpression(), !21)
  %i2 = load i64, ptr %i, align 8, !dbg !20, !tbaa !5
  %lt = icmp slt i64 %i2, 0, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %or.l = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !20

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !20, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %names), !dbg !20
  %ge = icmp sge i64 %i3, %tlen, !dbg !20
  %ge.i64 = zext i1 %ge to i64, !dbg !20
  br label %or.merge, !dbg !20

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !20
  %cond = trunc i64 %or to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !22

else:                                             ; preds = %or.merge
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !23, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %names, i64 %i4), !dbg !23
  ret i64 %tget, !dbg !23
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @ext_unit_version(i64 %0, i64 %1) !dbg !24 {
entry:
  %r = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %r, align 8, !dbg !23
  %i = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %i, align 8, !dbg !23
  %r1 = load i64, ptr %r, align 8, !dbg !27, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  %versions = load i64, ptr %field, align 8, !dbg !27
  %xs = alloca i64, align 8, !dbg !27
  store i64 %versions, ptr %xs, align 8, !dbg !27
    #dbg_declare(ptr %xs, !26, !DIExpression(), !28)
  %i2 = load i64, ptr %i, align 8, !dbg !27, !tbaa !5
  %lt = icmp slt i64 %i2, 0, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %or.l = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !27

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !27, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %versions), !dbg !27
  %ge = icmp sge i64 %i3, %tlen, !dbg !27
  %ge.i64 = zext i1 %ge to i64, !dbg !27
  br label %or.merge, !dbg !27

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !27
  %cond = trunc i64 %or to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !29

else:                                             ; preds = %or.merge
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !30, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %versions, i64 %i4), !dbg !30
  ret i64 %tget, !dbg !30
}

define i64 @ext_unit_vendor_dir(i64 %0, i64 %1) !dbg !31 {
entry:
  %r = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %r, align 8, !dbg !30
  %i = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %i, align 8, !dbg !30
  %r1 = load i64, ptr %r, align 8, !dbg !34, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !34
  %vendor_dirs = load i64, ptr %field, align 8, !dbg !34
  %xs = alloca i64, align 8, !dbg !34
  store i64 %vendor_dirs, ptr %xs, align 8, !dbg !34
    #dbg_declare(ptr %xs, !33, !DIExpression(), !35)
  %i2 = load i64, ptr %i, align 8, !dbg !34, !tbaa !5
  %lt = icmp slt i64 %i2, 0, !dbg !34
  %lt.i64 = zext i1 %lt to i64, !dbg !34
  %or.l = trunc i64 %lt.i64 to i1, !dbg !34
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !34

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !34, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %vendor_dirs), !dbg !34
  %ge = icmp sge i64 %i3, %tlen, !dbg !34
  %ge.i64 = zext i1 %ge to i64, !dbg !34
  br label %or.merge, !dbg !34

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !34
  %cond = trunc i64 %or to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !36

else:                                             ; preds = %or.merge
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !37, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %vendor_dirs, i64 %i4), !dbg !37
  ret i64 %tget, !dbg !37
}

define i64 @ext_unit_source_count(i64 %0, i64 %1) !dbg !38 {
entry:
  %r = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %r, align 8, !dbg !37
  %i = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %i, align 8, !dbg !37
  %r1 = load i64, ptr %r, align 8, !dbg !41, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !41
  %src_counts = load i64, ptr %field, align 8, !dbg !41
  %cs = alloca i64, align 8, !dbg !41
  store i64 %src_counts, ptr %cs, align 8, !dbg !41
    #dbg_declare(ptr %cs, !40, !DIExpression(), !42)
  %i2 = load i64, ptr %i, align 8, !dbg !41, !tbaa !5
  %lt = icmp slt i64 %i2, 0, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %or.l = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !41

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !41, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %src_counts), !dbg !41
  %ge = icmp sge i64 %i3, %tlen, !dbg !41
  %ge.i64 = zext i1 %ge to i64, !dbg !41
  br label %or.merge, !dbg !41

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !41
  %cond = trunc i64 %or to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !43

else:                                             ; preds = %or.merge
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !44, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %src_counts, i64 %i4), !dbg !44
  ret i64 %tget, !dbg !44
}

define i64 @ext_unit_source_at(i64 %0, i64 %1, i64 %2) !dbg !45 {
entry:
  %r = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %r, align 8, !dbg !44
  %unit_i = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %unit_i, align 8, !dbg !44
  %src_i = alloca i64, align 8, !dbg !44
  store i64 %2, ptr %src_i, align 8, !dbg !44
  %r1 = load i64, ptr %r, align 8, !dbg !52, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !52
  %src_counts = load i64, ptr %field, align 8, !dbg !52
  %cs = alloca i64, align 8, !dbg !52
  store i64 %src_counts, ptr %cs, align 8, !dbg !52
    #dbg_declare(ptr %cs, !47, !DIExpression(), !53)
  %unit_i2 = load i64, ptr %unit_i, align 8, !dbg !52, !tbaa !5
  %lt = icmp slt i64 %unit_i2, 0, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %or.l = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !52

or.rhs:                                           ; preds = %entry
  %unit_i3 = load i64, ptr %unit_i, align 8, !dbg !52, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %src_counts), !dbg !52
  %ge = icmp sge i64 %unit_i3, %tlen, !dbg !52
  %ge.i64 = zext i1 %ge to i64, !dbg !52
  br label %or.merge, !dbg !52

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !52
  %cond = trunc i64 %or to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !54

else:                                             ; preds = %or.merge
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %base = alloca i64, align 8, !dbg !55
  store i64 0, ptr %base, align 8, !dbg !55, !tbaa !5
    #dbg_declare(ptr %base, !48, !DIExpression(), !56)
  %k = alloca i64, align 8, !dbg !57
  store i64 0, ptr %k, align 8, !dbg !57, !tbaa !5
    #dbg_declare(ptr %k, !49, !DIExpression(), !58)
  br label %while.cond, !dbg !59

while.cond:                                       ; preds = %while.body, %merge
  %k4 = load i64, ptr %k, align 8, !dbg !59, !tbaa !5
  %unit_i5 = load i64, ptr %unit_i, align 8, !dbg !59, !tbaa !5
  %lt6 = icmp slt i64 %k4, %unit_i5, !dbg !59
  %lt.i647 = zext i1 %lt6 to i64, !dbg !59
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !59
  br i1 %cond8, label %while.body, label %while.end, !dbg !59

while.body:                                       ; preds = %while.cond
  %base9 = load i64, ptr %base, align 8, !dbg !60, !tbaa !5
  %k10 = load i64, ptr %k, align 8, !dbg !60, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %src_counts, i64 %k10), !dbg !60
  %add = add i64 %base9, %tget, !dbg !60
  store i64 %add, ptr %base, align 8, !dbg !60, !tbaa !5
  %k11 = load i64, ptr %k, align 8, !dbg !61, !tbaa !5
  %add12 = add i64 %k11, 1, !dbg !61
  store i64 %add12, ptr %k, align 8, !dbg !61, !tbaa !5
  br label %while.cond, !dbg !61

while.end:                                        ; preds = %while.cond
  %unit_i13 = load i64, ptr %unit_i, align 8, !dbg !62, !tbaa !5
  %tget14 = call i64 @__typed_list_get_8(i64 %src_counts, i64 %unit_i13), !dbg !62
  %cnt = alloca i64, align 8, !dbg !62
  store i64 %tget14, ptr %cnt, align 8, !dbg !62
    #dbg_declare(ptr %cnt, !50, !DIExpression(), !63)
  %src_i15 = load i64, ptr %src_i, align 8, !dbg !62, !tbaa !5
  %lt16 = icmp slt i64 %src_i15, 0, !dbg !62
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !62
  %or.l18 = trunc i64 %lt.i6417 to i1, !dbg !62
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !62

or.rhs19:                                         ; preds = %while.end
  %src_i21 = load i64, ptr %src_i, align 8, !dbg !62, !tbaa !5
  %ge22 = icmp sge i64 %src_i21, %tget14, !dbg !62
  %ge.i6423 = zext i1 %ge22 to i64, !dbg !62
  br label %or.merge20, !dbg !62

or.merge20:                                       ; preds = %or.rhs19, %while.end
  %or24 = phi i64 [ 1, %while.end ], [ %ge.i6423, %or.rhs19 ], !dbg !62
  %cond25 = trunc i64 %or24 to i1, !dbg !62
  br i1 %cond25, label %then26, label %else27, !dbg !62

then26:                                           ; preds = %or.merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !64

else27:                                           ; preds = %or.merge20
  br label %merge28, !dbg !64

merge28:                                          ; preds = %else27
  %r29 = load i64, ptr %r, align 8, !dbg !65, !tbaa !5
  %s.ptr30 = inttoptr i64 %r29 to ptr, !dbg !65
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 6, !dbg !65
  %src_flat = load i64, ptr %field31, align 8, !dbg !65
  %fs = alloca i64, align 8, !dbg !65
  store i64 %src_flat, ptr %fs, align 8, !dbg !65
    #dbg_declare(ptr %fs, !51, !DIExpression(), !66)
  %base32 = load i64, ptr %base, align 8, !dbg !67, !tbaa !5
  %src_i33 = load i64, ptr %src_i, align 8, !dbg !67, !tbaa !5
  %add34 = add i64 %base32, %src_i33, !dbg !67
  %tget35 = call i64 @__typed_list_get_8(i64 %src_flat, i64 %add34), !dbg !67
  ret i64 %tget35, !dbg !67
}

define internal i64 @ext_empty_result() !dbg !68 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !69
  store i64 0, ptr %field, align 8, !dbg !69
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !69
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !69
  %call = call i64 @List.new(), !dbg !69
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !69
  store i64 %call, ptr %field2, align 8, !dbg !69
  %call3 = call i64 @List.new(), !dbg !69
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !69
  store i64 %call3, ptr %field4, align 8, !dbg !69
  %call5 = call i64 @List.new(), !dbg !69
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !69
  store i64 %call5, ptr %field6, align 8, !dbg !69
  %call7 = call i64 @List.new(), !dbg !69
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !69
  store i64 %call7, ptr %field8, align 8, !dbg !69
  %call9 = call i64 @List.new(), !dbg !69
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !69
  store i64 %call9, ptr %field10, align 8, !dbg !69
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !69
  ret i64 %struct.i64, !dbg !69
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal i64 @ext_concat(i64 %0, i64 %1) !dbg !70 {
entry:
  %a = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %a, align 8, !dbg !69
  %b = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %b, align 8, !dbg !69
  %a1 = load i64, ptr %a, align 8, !dbg !71, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !71, !tbaa !5
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !71
  ret i64 %call, !dbg !71
}

define internal i64 @ext_ends_with_vl(i64 %0) !dbg !72 {
entry:
  %s = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %s, align 8, !dbg !71
  %s1 = load i64, ptr %s, align 8, !dbg !75, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !75
  %n = alloca i64, align 8, !dbg !75
  store i64 %call, ptr %n, align 8, !dbg !75
    #dbg_declare(ptr %n, !74, !DIExpression(), !76)
  %lt = icmp slt i64 %call, 3, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret i64 0, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !77, !tbaa !5
  %sub = sub i64 %call, 3, !dbg !77
  %chr = call i64 @byte_at(i64 %s2, i64 %sub), !dbg !77
  %ne = icmp ne i64 %chr, 46, !dbg !77
  %ne.i64 = zext i1 %ne to i64, !dbg !77
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !77
  br i1 %cond3, label %then4, label %else5, !dbg !77

then4:                                            ; preds = %merge
  ret i64 0, !dbg !78

else5:                                            ; preds = %merge
  br label %merge6, !dbg !78

merge6:                                           ; preds = %else5
  %s7 = load i64, ptr %s, align 8, !dbg !78, !tbaa !5
  %sub8 = sub i64 %call, 2, !dbg !78
  %chr9 = call i64 @byte_at(i64 %s7, i64 %sub8), !dbg !78
  %ne10 = icmp ne i64 %chr9, 118, !dbg !78
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !78
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !78
  br i1 %cond12, label %then13, label %else14, !dbg !78

then13:                                           ; preds = %merge6
  ret i64 0, !dbg !79

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !79

merge15:                                          ; preds = %else14
  %s16 = load i64, ptr %s, align 8, !dbg !79, !tbaa !5
  %sub17 = sub i64 %call, 1, !dbg !79
  %chr18 = call i64 @byte_at(i64 %s16, i64 %sub17), !dbg !79
  %ne19 = icmp ne i64 %chr18, 108, !dbg !79
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !79
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !79
  br i1 %cond21, label %then22, label %else23, !dbg !79

then22:                                           ; preds = %merge15
  ret i64 0, !dbg !80

else23:                                           ; preds = %merge15
  br label %merge24, !dbg !80

merge24:                                          ; preds = %else23
  ret i64 1, !dbg !81
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @ext_list_has(i64 %0, i64 %1) !dbg !82 {
entry:
  %xs = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %xs, align 8, !dbg !81
  %v = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %v, align 8, !dbg !81
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85, !tbaa !5
    #dbg_declare(ptr %i, !84, !DIExpression(), !86)
  br label %while.cond, !dbg !87

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !87, !tbaa !5
  %xs2 = load i64, ptr %xs, align 8, !dbg !87, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !87
  %lt = icmp slt i64 %i1, %tlen, !dbg !87
  %lt.i64 = zext i1 %lt to i64, !dbg !87
  %cond = trunc i64 %lt.i64 to i1, !dbg !87
  br i1 %cond, label %while.body, label %while.end, !dbg !87

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !87, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !87, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !87
  %v5 = load i64, ptr %v, align 8, !dbg !87, !tbaa !5
  %streq = call i64 @str_eq(i64 %tget, i64 %v5), !dbg !87
  %cond6 = trunc i64 %streq to i1, !dbg !87
  br i1 %cond6, label %then, label %else, !dbg !87

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !88

then:                                             ; preds = %while.body
  ret i64 1, !dbg !89

else:                                             ; preds = %while.body
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !90, !tbaa !5
  %add = add i64 %i7, 1, !dbg !90
  store i64 %add, ptr %i, align 8, !dbg !90, !tbaa !5
  br label %while.cond, !dbg !90
}

declare i64 @str_eq(i64, i64)

define internal i64 @ext_list_has_i64(i64 %0, i64 %1) !dbg !91 {
entry:
  %xs = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %xs, align 8, !dbg !88
  %v = alloca i64, align 8, !dbg !88
  store i64 %1, ptr %v, align 8, !dbg !88
  %i = alloca i64, align 8, !dbg !94
  store i64 0, ptr %i, align 8, !dbg !94, !tbaa !5
    #dbg_declare(ptr %i, !93, !DIExpression(), !95)
  br label %while.cond, !dbg !96

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !96, !tbaa !5
  %xs2 = load i64, ptr %xs, align 8, !dbg !96, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !96
  %lt = icmp slt i64 %i1, %tlen, !dbg !96
  %lt.i64 = zext i1 %lt to i64, !dbg !96
  %cond = trunc i64 %lt.i64 to i1, !dbg !96
  br i1 %cond, label %while.body, label %while.end, !dbg !96

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !96, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !96, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !96
  %v5 = load i64, ptr %v, align 8, !dbg !96, !tbaa !5
  %eq = icmp eq i64 %tget, %v5, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond6, label %then, label %else, !dbg !96

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !97

then:                                             ; preds = %while.body
  ret i64 1, !dbg !98

else:                                             ; preds = %while.body
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !99, !tbaa !5
  %add = add i64 %i7, 1, !dbg !99
  store i64 %add, ptr %i, align 8, !dbg !99, !tbaa !5
  br label %while.cond, !dbg !99
}

define internal i64 @ext_str_lt(i64 %0, i64 %1) !dbg !100 {
entry:
  %a = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %a, align 8, !dbg !97
  %b = alloca i64, align 8, !dbg !97
  store i64 %1, ptr %b, align 8, !dbg !97
  %i = alloca i64, align 8, !dbg !108
  store i64 0, ptr %i, align 8, !dbg !108, !tbaa !5
    #dbg_declare(ptr %i, !102, !DIExpression(), !109)
  %a1 = load i64, ptr %a, align 8, !dbg !110, !tbaa !5
  %call = call i64 @len(i64 %a1), !dbg !110
  %la = alloca i64, align 8, !dbg !110
  store i64 %call, ptr %la, align 8, !dbg !110
    #dbg_declare(ptr %la, !103, !DIExpression(), !111)
  %b2 = load i64, ptr %b, align 8, !dbg !112, !tbaa !5
  %call3 = call i64 @len(i64 %b2), !dbg !112
  %lb = alloca i64, align 8, !dbg !112
  store i64 %call3, ptr %lb, align 8, !dbg !112
    #dbg_declare(ptr %lb, !104, !DIExpression(), !113)
  %lim = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %lim, align 8, !dbg !114, !tbaa !5
    #dbg_declare(ptr %lim, !105, !DIExpression(), !115)
  %lim4 = load i64, ptr %lim, align 8, !dbg !114, !tbaa !5
  %lt = icmp slt i64 %call3, %lim4, !dbg !114
  %lt.i64 = zext i1 %lt to i64, !dbg !114
  %cond = trunc i64 %lt.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  store i64 %call3, ptr %lim, align 8, !dbg !116, !tbaa !5
  br label %merge, !dbg !116

else:                                             ; preds = %entry
  br label %merge, !dbg !116

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !116
  br label %while.cond, !dbg !117

while.cond:                                       ; preds = %merge24, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !117, !tbaa !5
  %lim6 = load i64, ptr %lim, align 8, !dbg !117, !tbaa !5
  %lt7 = icmp slt i64 %i5, %lim6, !dbg !117
  %lt.i648 = zext i1 %lt7 to i64, !dbg !117
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !117
  br i1 %cond9, label %while.body, label %while.end, !dbg !117

while.body:                                       ; preds = %while.cond
  %a10 = load i64, ptr %a, align 8, !dbg !118, !tbaa !5
  %i11 = load i64, ptr %i, align 8, !dbg !118, !tbaa !5
  %chr = call i64 @byte_at(i64 %a10, i64 %i11), !dbg !118
  %ca = alloca i64, align 8, !dbg !118
  store i64 %chr, ptr %ca, align 8, !dbg !118
    #dbg_declare(ptr %ca, !106, !DIExpression(), !119)
  %b12 = load i64, ptr %b, align 8, !dbg !120, !tbaa !5
  %i13 = load i64, ptr %i, align 8, !dbg !120, !tbaa !5
  %chr14 = call i64 @byte_at(i64 %b12, i64 %i13), !dbg !120
  %cb = alloca i64, align 8, !dbg !120
  store i64 %chr14, ptr %cb, align 8, !dbg !120
    #dbg_declare(ptr %cb, !107, !DIExpression(), !121)
  %lt15 = icmp slt i64 %chr, %chr14, !dbg !120
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !120
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !120
  br i1 %cond17, label %then18, label %else19, !dbg !120

while.end:                                        ; preds = %while.cond
  %lt26 = icmp slt i64 %call, %call3, !dbg !122
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !122
  ret i64 %lt.i6427, !dbg !122

then18:                                           ; preds = %while.body
  ret i64 1, !dbg !123

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !123

merge20:                                          ; preds = %else19
  %gt = icmp sgt i64 %chr, %chr14, !dbg !123
  %gt.i64 = zext i1 %gt to i64, !dbg !123
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !123
  br i1 %cond21, label %then22, label %else23, !dbg !123

then22:                                           ; preds = %merge20
  ret i64 0, !dbg !124

else23:                                           ; preds = %merge20
  br label %merge24, !dbg !124

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !125, !tbaa !5
  %add = add i64 %i25, 1, !dbg !125
  store i64 %add, ptr %i, align 8, !dbg !125, !tbaa !5
  br label %while.cond, !dbg !125
}

define internal i64 @ext_sort_strings(i64 %0) !dbg !126 {
entry:
  %xs = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %xs, align 8, !dbg !122
  %xs1 = load i64, ptr %xs, align 8, !dbg !140, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %xs1), !dbg !140
  %n = alloca i64, align 8, !dbg !140
  store i64 %tlen, ptr %n, align 8, !dbg !140
    #dbg_declare(ptr %n, !128, !DIExpression(), !141)
  %taken = alloca i64, align 8, !dbg !142
  %call = call i64 @List.new(), !dbg !142
  store i64 %call, ptr %taken, align 8, !dbg !142, !tbaa !5
    #dbg_declare(ptr %taken, !129, !DIExpression(), !143)
  %i = alloca i64, align 8, !dbg !144
  store i64 0, ptr %i, align 8, !dbg !144, !tbaa !5
    #dbg_declare(ptr %i, !130, !DIExpression(), !145)
  br label %while.cond, !dbg !146

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !146, !tbaa !5
  %lt = icmp slt i64 %i2, %tlen, !dbg !146
  %lt.i64 = zext i1 %lt to i64, !dbg !146
  %cond = trunc i64 %lt.i64 to i1, !dbg !146
  br i1 %cond, label %while.body, label %while.end, !dbg !146

while.body:                                       ; preds = %while.cond
  %taken3 = load i64, ptr %taken, align 8, !dbg !146, !tbaa !5
  %call4 = call i64 @List.push(i64 %taken3, i64 0), !dbg !146
  %i5 = load i64, ptr %i, align 8, !dbg !147, !tbaa !5
  %add = add i64 %i5, 1, !dbg !147
  store i64 %add, ptr %i, align 8, !dbg !147, !tbaa !5
  br label %while.cond, !dbg !147

while.end:                                        ; preds = %while.cond
  %out = alloca i64, align 8, !dbg !148
  %call6 = call i64 @List.new(), !dbg !148
  store i64 %call6, ptr %out, align 8, !dbg !148, !tbaa !5
    #dbg_declare(ptr %out, !131, !DIExpression(), !149)
  %emitted = alloca i64, align 8, !dbg !150
  store i64 0, ptr %emitted, align 8, !dbg !150, !tbaa !5
    #dbg_declare(ptr %emitted, !132, !DIExpression(), !151)
  br label %while.cond7, !dbg !152

while.cond7:                                      ; preds = %while.end64, %while.end
  %emitted10 = load i64, ptr %emitted, align 8, !dbg !152, !tbaa !5
  %lt11 = icmp slt i64 %emitted10, %tlen, !dbg !152
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !152
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !152
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !152

while.body8:                                      ; preds = %while.cond7
  %min_idx = alloca i64, align 8, !dbg !153
  store i64 -1, ptr %min_idx, align 8, !dbg !153, !tbaa !5
    #dbg_declare(ptr %min_idx, !133, !DIExpression(), !154)
  %k = alloca i64, align 8, !dbg !155
  store i64 0, ptr %k, align 8, !dbg !155, !tbaa !5
    #dbg_declare(ptr %k, !134, !DIExpression(), !156)
  br label %while.cond14, !dbg !157

while.end9:                                       ; preds = %while.cond7
  %out90 = load i64, ptr %out, align 8, !dbg !158, !tbaa !5
  ret i64 %out90, !dbg !158

while.cond14:                                     ; preds = %merge, %while.body8
  %k17 = load i64, ptr %k, align 8, !dbg !157, !tbaa !5
  %lt18 = icmp slt i64 %k17, %tlen, !dbg !157
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !157
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !157
  br i1 %cond20, label %while.body15, label %while.end16, !dbg !157

while.body15:                                     ; preds = %while.cond14
  %taken21 = load i64, ptr %taken, align 8, !dbg !159, !tbaa !5
  %k22 = load i64, ptr %k, align 8, !dbg !159, !tbaa !5
  %idx = call i64 @List.__index(i64 %taken21, i64 %k22), !dbg !159
  %t = alloca i64, align 8, !dbg !159
  store i64 %idx, ptr %t, align 8, !dbg !159
    #dbg_declare(ptr %t, !135, !DIExpression(), !160)
  %eq = icmp eq i64 %idx, 0, !dbg !159
  %eq.i64 = zext i1 %eq to i64, !dbg !159
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !159
  br i1 %cond23, label %then, label %else, !dbg !159

while.end16:                                      ; preds = %while.cond14
  %min_idx47 = load i64, ptr %min_idx, align 8, !dbg !161, !tbaa !5
  %lt48 = icmp slt i64 %min_idx47, 0, !dbg !161
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !161
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !161
  br i1 %cond50, label %then51, label %else52, !dbg !161

then:                                             ; preds = %while.body15
  %min_idx24 = load i64, ptr %min_idx, align 8, !dbg !159, !tbaa !5
  %lt25 = icmp slt i64 %min_idx24, 0, !dbg !159
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !159
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !159
  br i1 %cond27, label %then28, label %else29, !dbg !159

else:                                             ; preds = %while.body15
  br label %merge, !dbg !162

merge:                                            ; preds = %else, %merge30
  %ifval44 = phi i64 [ %ifval43, %merge30 ], [ 0, %else ], !dbg !162
  %k45 = load i64, ptr %k, align 8, !dbg !161, !tbaa !5
  %add46 = add i64 %k45, 1, !dbg !161
  store i64 %add46, ptr %k, align 8, !dbg !161, !tbaa !5
  br label %while.cond14, !dbg !161

then28:                                           ; preds = %then
  %k31 = load i64, ptr %k, align 8, !dbg !163, !tbaa !5
  store i64 %k31, ptr %min_idx, align 8, !dbg !163, !tbaa !5
  br label %merge30, !dbg !163

else29:                                           ; preds = %then
  %xs32 = load i64, ptr %xs, align 8, !dbg !164, !tbaa !5
  %k33 = load i64, ptr %k, align 8, !dbg !164, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %xs32, i64 %k33), !dbg !164
  %a = alloca i64, align 8, !dbg !164
  store i64 %tget, ptr %a, align 8, !dbg !164
    #dbg_declare(ptr %a, !136, !DIExpression(), !165)
  %xs34 = load i64, ptr %xs, align 8, !dbg !166, !tbaa !5
  %min_idx35 = load i64, ptr %min_idx, align 8, !dbg !166, !tbaa !5
  %tget36 = call i64 @__typed_list_get_8(i64 %xs34, i64 %min_idx35), !dbg !166
  %b = alloca i64, align 8, !dbg !166
  store i64 %tget36, ptr %b, align 8, !dbg !166
    #dbg_declare(ptr %b, !137, !DIExpression(), !167)
  %call37 = call i64 @ext_str_lt(i64 %tget, i64 %tget36), !dbg !166
  %cond38 = trunc i64 %call37 to i1, !dbg !166
  br i1 %cond38, label %then39, label %else40, !dbg !166

merge30:                                          ; preds = %merge41, %then28
  %ifval43 = phi i64 [ %k31, %then28 ], [ %ifval, %merge41 ], !dbg !162
  br label %merge, !dbg !162

then39:                                           ; preds = %else29
  %k42 = load i64, ptr %k, align 8, !dbg !162, !tbaa !5
  store i64 %k42, ptr %min_idx, align 8, !dbg !162, !tbaa !5
  br label %merge41, !dbg !162

else40:                                           ; preds = %else29
  br label %merge41, !dbg !162

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ %k42, %then39 ], [ 0, %else40 ], !dbg !162
  br label %merge30, !dbg !162

then51:                                           ; preds = %while.end16
  %out54 = load i64, ptr %out, align 8, !dbg !168, !tbaa !5
  ret i64 %out54, !dbg !168

else52:                                           ; preds = %while.end16
  br label %merge53, !dbg !168

merge53:                                          ; preds = %else52
  %out55 = load i64, ptr %out, align 8, !dbg !168, !tbaa !5
  %xs56 = load i64, ptr %xs, align 8, !dbg !168, !tbaa !5
  %min_idx57 = load i64, ptr %min_idx, align 8, !dbg !168, !tbaa !5
  %tget58 = call i64 @__typed_list_get_8(i64 %xs56, i64 %min_idx57), !dbg !168
  %call59 = call i64 @List.push(i64 %out55, i64 %tget58), !dbg !168
  %new_taken = alloca i64, align 8, !dbg !169
  %call60 = call i64 @List.new(), !dbg !169
  store i64 %call60, ptr %new_taken, align 8, !dbg !169, !tbaa !5
    #dbg_declare(ptr %new_taken, !138, !DIExpression(), !170)
  %t61 = alloca i64, align 8, !dbg !171
  store i64 0, ptr %t61, align 8, !dbg !171, !tbaa !5
    #dbg_declare(ptr %t61, !139, !DIExpression(), !172)
  br label %while.cond62, !dbg !173

while.cond62:                                     ; preds = %merge76, %merge53
  %t65 = load i64, ptr %t61, align 8, !dbg !173, !tbaa !5
  %lt66 = icmp slt i64 %t65, %tlen, !dbg !173
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !173
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !173
  br i1 %cond68, label %while.body63, label %while.end64, !dbg !173

while.body63:                                     ; preds = %while.cond62
  %t69 = load i64, ptr %t61, align 8, !dbg !173, !tbaa !5
  %min_idx70 = load i64, ptr %min_idx, align 8, !dbg !173, !tbaa !5
  %eq71 = icmp eq i64 %t69, %min_idx70, !dbg !173
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !173
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !173
  br i1 %cond73, label %then74, label %else75, !dbg !173

while.end64:                                      ; preds = %while.cond62
  %new_taken87 = load i64, ptr %new_taken, align 8, !dbg !174, !tbaa !5
  store i64 %new_taken87, ptr %taken, align 8, !dbg !174, !tbaa !5
  %emitted88 = load i64, ptr %emitted, align 8, !dbg !175, !tbaa !5
  %add89 = add i64 %emitted88, 1, !dbg !175
  store i64 %add89, ptr %emitted, align 8, !dbg !175, !tbaa !5
  br label %while.cond7, !dbg !175

then74:                                           ; preds = %while.body63
  %new_taken77 = load i64, ptr %new_taken, align 8, !dbg !173, !tbaa !5
  %call78 = call i64 @List.push(i64 %new_taken77, i64 1), !dbg !173
  br label %merge76, !dbg !173

else75:                                           ; preds = %while.body63
  %new_taken79 = load i64, ptr %new_taken, align 8, !dbg !173, !tbaa !5
  %taken80 = load i64, ptr %taken, align 8, !dbg !173, !tbaa !5
  %t81 = load i64, ptr %t61, align 8, !dbg !173, !tbaa !5
  %idx82 = call i64 @List.__index(i64 %taken80, i64 %t81), !dbg !173
  %call83 = call i64 @List.push(i64 %new_taken79, i64 %idx82), !dbg !173
  br label %merge76, !dbg !173

merge76:                                          ; preds = %else75, %then74
  %ifval84 = phi i64 [ %call78, %then74 ], [ %call83, %else75 ], !dbg !173
  %t85 = load i64, ptr %t61, align 8, !dbg !176, !tbaa !5
  %add86 = add i64 %t85, 1, !dbg !176
  store i64 %add86, ptr %t61, align 8, !dbg !176, !tbaa !5
  br label %while.cond62, !dbg !176
}

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define i64 @ext_match_use_to_lockfile(i64 %0, i64 %1) !dbg !177 {
entry:
  %use_path = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %use_path, align 8, !dbg !158
  %lf = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %lf, align 8, !dbg !158
  %best_idx = alloca i64, align 8, !dbg !185
  store i64 -1, ptr %best_idx, align 8, !dbg !185, !tbaa !5
    #dbg_declare(ptr %best_idx, !179, !DIExpression(), !186)
  %best_len = alloca i64, align 8, !dbg !187
  store i64 -1, ptr %best_len, align 8, !dbg !187, !tbaa !5
    #dbg_declare(ptr %best_len, !180, !DIExpression(), !188)
  %lf1 = load i64, ptr %lf, align 8, !dbg !189, !tbaa !5
  %call = call i64 @entry_count(i64 %lf1), !dbg !189
  %n = alloca i64, align 8, !dbg !189
  store i64 %call, ptr %n, align 8, !dbg !189
    #dbg_declare(ptr %n, !181, !DIExpression(), !190)
  %i = alloca i64, align 8, !dbg !191
  store i64 0, ptr %i, align 8, !dbg !191, !tbaa !5
    #dbg_declare(ptr %i, !182, !DIExpression(), !192)
  br label %while.cond, !dbg !193

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !193, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !193
  %lt.i64 = zext i1 %lt to i64, !dbg !193
  %cond = trunc i64 %lt.i64 to i1, !dbg !193
  br i1 %cond, label %while.body, label %while.end, !dbg !193

while.body:                                       ; preds = %while.cond
  %lf3 = load i64, ptr %lf, align 8, !dbg !194, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !194, !tbaa !5
  %call5 = call i64 @lockfile_entry_name(i64 %lf3, i64 %i4), !dbg !194
  %name = alloca i64, align 8, !dbg !194
  store i64 %call5, ptr %name, align 8, !dbg !194
    #dbg_declare(ptr %name, !183, !DIExpression(), !195)
  %call6 = call i64 @len(i64 %call5), !dbg !196
  %nl = alloca i64, align 8, !dbg !196
  store i64 %call6, ptr %nl, align 8, !dbg !196
    #dbg_declare(ptr %nl, !184, !DIExpression(), !197)
  %use_path7 = load i64, ptr %use_path, align 8, !dbg !196, !tbaa !5
  %streq = call i64 @str_eq(i64 %use_path7, i64 %call5), !dbg !196
  %cond8 = trunc i64 %streq to i1, !dbg !196
  br i1 %cond8, label %then, label %else, !dbg !196

while.end:                                        ; preds = %while.cond
  %best_idx49 = load i64, ptr %best_idx, align 8, !dbg !198, !tbaa !5
  ret i64 %best_idx49, !dbg !198

then:                                             ; preds = %while.body
  %best_len9 = load i64, ptr %best_len, align 8, !dbg !196, !tbaa !5
  %gt = icmp sgt i64 %call6, %best_len9, !dbg !196
  %gt.i64 = zext i1 %gt to i64, !dbg !196
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !196
  br i1 %cond10, label %then11, label %else12, !dbg !196

else:                                             ; preds = %while.body
  %use_path15 = load i64, ptr %use_path, align 8, !dbg !199, !tbaa !5
  %call16 = call i64 @len(i64 %use_path15), !dbg !199
  %gt17 = icmp sgt i64 %call16, %call6, !dbg !199
  %gt.i6418 = zext i1 %gt17 to i64, !dbg !199
  %cond19 = trunc i64 %gt.i6418 to i1, !dbg !199
  br i1 %cond19, label %then20, label %else21, !dbg !199

merge:                                            ; preds = %merge22, %merge13
  %ifval47 = phi i64 [ %ifval, %merge13 ], [ %ifval46, %merge22 ], !dbg !200
  %i48 = load i64, ptr %i, align 8, !dbg !201, !tbaa !5
  %add = add i64 %i48, 1, !dbg !201
  store i64 %add, ptr %i, align 8, !dbg !201, !tbaa !5
  br label %while.cond, !dbg !201

then11:                                           ; preds = %then
  %i14 = load i64, ptr %i, align 8, !dbg !202, !tbaa !5
  store i64 %i14, ptr %best_idx, align 8, !dbg !202, !tbaa !5
  store i64 %call6, ptr %best_len, align 8, !dbg !199, !tbaa !5
  br label %merge13, !dbg !199

else12:                                           ; preds = %then
  br label %merge13, !dbg !199

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call6, %then11 ], [ 0, %else12 ], !dbg !199
  br label %merge, !dbg !199

then20:                                           ; preds = %else
  %use_path23 = load i64, ptr %use_path, align 8, !dbg !199, !tbaa !5
  %call24 = call i64 @slice(i64 %use_path23, i64 0, i64 %call6), !dbg !199
  %streq25 = call i64 @str_eq(i64 %call24, i64 %call5), !dbg !199
  %cond26 = trunc i64 %streq25 to i1, !dbg !199
  br i1 %cond26, label %then27, label %else28, !dbg !199

else21:                                           ; preds = %else
  br label %merge22, !dbg !200

merge22:                                          ; preds = %else21, %merge29
  %ifval46 = phi i64 [ %ifval45, %merge29 ], [ 0, %else21 ], !dbg !200
  br label %merge, !dbg !200

then27:                                           ; preds = %then20
  %use_path30 = load i64, ptr %use_path, align 8, !dbg !199, !tbaa !5
  %chr = call i64 @byte_at(i64 %use_path30, i64 %call6), !dbg !199
  %eq = icmp eq i64 %chr, 46, !dbg !199
  %eq.i64 = zext i1 %eq to i64, !dbg !199
  %cond31 = trunc i64 %eq.i64 to i1, !dbg !199
  br i1 %cond31, label %then32, label %else33, !dbg !199

else28:                                           ; preds = %then20
  br label %merge29, !dbg !200

merge29:                                          ; preds = %else28, %merge34
  %ifval45 = phi i64 [ %ifval44, %merge34 ], [ 0, %else28 ], !dbg !200
  br label %merge22, !dbg !200

then32:                                           ; preds = %then27
  %best_len35 = load i64, ptr %best_len, align 8, !dbg !199, !tbaa !5
  %gt36 = icmp sgt i64 %call6, %best_len35, !dbg !199
  %gt.i6437 = zext i1 %gt36 to i64, !dbg !199
  %cond38 = trunc i64 %gt.i6437 to i1, !dbg !199
  br i1 %cond38, label %then39, label %else40, !dbg !199

else33:                                           ; preds = %then27
  br label %merge34, !dbg !200

merge34:                                          ; preds = %else33, %merge41
  %ifval44 = phi i64 [ %ifval43, %merge41 ], [ 0, %else33 ], !dbg !200
  br label %merge29, !dbg !200

then39:                                           ; preds = %then32
  %i42 = load i64, ptr %i, align 8, !dbg !203, !tbaa !5
  store i64 %i42, ptr %best_idx, align 8, !dbg !203, !tbaa !5
  store i64 %call6, ptr %best_len, align 8, !dbg !200, !tbaa !5
  br label %merge41, !dbg !200

else40:                                           ; preds = %then32
  br label %merge41, !dbg !200

merge41:                                          ; preds = %else40, %then39
  %ifval43 = phi i64 [ %call6, %then39 ], [ 0, %else40 ], !dbg !200
  br label %merge34, !dbg !200
}

declare i64 @slice(i64, i64, i64)

define i64 @ext_resolve_externals(i64 %0, i64 %1, i64 %2) !dbg !204 {
entry:
  %project_root = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %project_root, align 8, !dbg !198
  %project_pkg_names = alloca i64, align 8, !dbg !198
  store i64 %1, ptr %project_pkg_names, align 8, !dbg !198
  %project_uses = alloca i64, align 8, !dbg !198
  store i64 %2, ptr %project_uses, align 8, !dbg !198
  %r = alloca i64, align 8, !dbg !229
  %call = call i64 @ext_empty_result(), !dbg !229
  store i64 %call, ptr %r, align 8, !dbg !229, !tbaa !5
    #dbg_declare(ptr %r, !206, !DIExpression(), !230)
  %ext_uses = alloca i64, align 8, !dbg !231
  %project_uses1 = load i64, ptr %project_uses, align 8, !dbg !231, !tbaa !5
  %project_pkg_names2 = load i64, ptr %project_pkg_names, align 8, !dbg !231, !tbaa !5
  %call3 = call i64 @classify_external_uses(i64 %project_uses1, i64 %project_pkg_names2), !dbg !231
  store i64 %call3, ptr %ext_uses, align 8, !dbg !231, !tbaa !5
    #dbg_declare(ptr %ext_uses, !207, !DIExpression(), !232)
  %ext_uses4 = load i64, ptr %ext_uses, align 8, !dbg !231, !tbaa !5
  %call5 = call i64 @List.len(i64 %ext_uses4), !dbg !231
  %eq = icmp eq i64 %call5, 0, !dbg !231
  %eq.i64 = zext i1 %eq to i64, !dbg !231
  %cond = trunc i64 %eq.i64 to i1, !dbg !231
  br i1 %cond, label %then, label %else, !dbg !231

then:                                             ; preds = %entry
  %r6 = load i64, ptr %r, align 8, !dbg !233, !tbaa !5
  %s.ptr = inttoptr i64 %r6 to ptr, !dbg !233
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !233
  store i64 1, ptr %field, align 8, !dbg !233
  %r7 = load i64, ptr %r, align 8, !dbg !234, !tbaa !5
  ret i64 %r7, !dbg !234

else:                                             ; preds = %entry
  br label %merge, !dbg !234

merge:                                            ; preds = %else
  %project_root8 = load i64, ptr %project_root, align 8, !dbg !235, !tbaa !5
  %call9 = call i64 @ext_concat(i64 %project_root8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !235
  %lock_path = alloca i64, align 8, !dbg !235
  store i64 %call9, ptr %lock_path, align 8, !dbg !235
    #dbg_declare(ptr %lock_path, !208, !DIExpression(), !236)
  %call10 = call i64 @fs_file_exists(i64 %call9), !dbg !235
  %not.cmp = icmp eq i64 %call10, 0, !dbg !235
  %not = zext i1 %not.cmp to i64, !dbg !235
  %cond11 = trunc i64 %not to i1, !dbg !235
  br i1 %cond11, label %then12, label %else13, !dbg !235

then12:                                           ; preds = %merge
  %r15 = load i64, ptr %r, align 8, !dbg !237, !tbaa !5
  %s.ptr16 = inttoptr i64 %r15 to ptr, !dbg !237
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !237
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [84 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !237
  %r18 = load i64, ptr %r, align 8, !dbg !238, !tbaa !5
  ret i64 %r18, !dbg !238

else13:                                           ; preds = %merge
  br label %merge14, !dbg !238

merge14:                                          ; preds = %else13
  %call19 = call i64 @load_lockfile_from_path(i64 %call9), !dbg !239
  %lf_res = alloca i64, align 8, !dbg !239
  store i64 %call19, ptr %lf_res, align 8, !dbg !239
    #dbg_declare(ptr %lf_res, !209, !DIExpression(), !240)
  %call20 = call i64 @lockfile_parse_ok(i64 %call19), !dbg !239
  %not.cmp21 = icmp eq i64 %call20, 0, !dbg !239
  %not22 = zext i1 %not.cmp21 to i64, !dbg !239
  %cond23 = trunc i64 %not22 to i1, !dbg !239
  br i1 %cond23, label %then24, label %else25, !dbg !239

then24:                                           ; preds = %merge14
  %call27 = call i64 @lockfile_parse_error_msg(i64 %call19), !dbg !241
  %call28 = call i64 @ext_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call27), !dbg !241
  %r29 = load i64, ptr %r, align 8, !dbg !241, !tbaa !5
  %s.ptr30 = inttoptr i64 %r29 to ptr, !dbg !241
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !241
  store i64 %call28, ptr %field31, align 8, !dbg !241
  %r32 = load i64, ptr %r, align 8, !dbg !242, !tbaa !5
  ret i64 %r32, !dbg !242

else25:                                           ; preds = %merge14
  br label %merge26, !dbg !242

merge26:                                          ; preds = %else25
  %call33 = call i64 @lockfile_parse_get(i64 %call19), !dbg !243
  %lf = alloca i64, align 8, !dbg !243
  store i64 %call33, ptr %lf, align 8, !dbg !243
    #dbg_declare(ptr %lf, !210, !DIExpression(), !244)
  %picked_idx = alloca i64, align 8, !dbg !245
  %call34 = call i64 @List.new(), !dbg !245
  store i64 %call34, ptr %picked_idx, align 8, !dbg !245, !tbaa !5
    #dbg_declare(ptr %picked_idx, !211, !DIExpression(), !246)
  %u = alloca i64, align 8, !dbg !247
  store i64 0, ptr %u, align 8, !dbg !247, !tbaa !5
    #dbg_declare(ptr %u, !212, !DIExpression(), !248)
  br label %while.cond, !dbg !249

while.cond:                                       ; preds = %merge61, %merge26
  %u35 = load i64, ptr %u, align 8, !dbg !249, !tbaa !5
  %ext_uses36 = load i64, ptr %ext_uses, align 8, !dbg !249, !tbaa !5
  %call37 = call i64 @List.len(i64 %ext_uses36), !dbg !249
  %lt = icmp slt i64 %u35, %call37, !dbg !249
  %lt.i64 = zext i1 %lt to i64, !dbg !249
  %cond38 = trunc i64 %lt.i64 to i1, !dbg !249
  br i1 %cond38, label %while.body, label %while.end, !dbg !249

while.body:                                       ; preds = %while.cond
  %ext_uses39 = load i64, ptr %ext_uses, align 8, !dbg !250, !tbaa !5
  %u40 = load i64, ptr %u, align 8, !dbg !250, !tbaa !5
  %idx = call i64 @List.__index(i64 %ext_uses39, i64 %u40), !dbg !250
  %up = alloca i64, align 8, !dbg !250
  store i64 %idx, ptr %up, align 8, !dbg !250
    #dbg_declare(ptr %up, !213, !DIExpression(), !251)
  %call41 = call i64 @ext_match_use_to_lockfile(i64 %idx, i64 %call33), !dbg !252
  %idx42 = alloca i64, align 8, !dbg !252
  store i64 %call41, ptr %idx42, align 8, !dbg !252
    #dbg_declare(ptr %idx42, !214, !DIExpression(), !253)
  %lt43 = icmp slt i64 %call41, 0, !dbg !252
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !252
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !252
  br i1 %cond45, label %then46, label %else47, !dbg !252

while.end:                                        ; preds = %while.cond
  %pi = alloca i64, align 8, !dbg !254
  store i64 0, ptr %pi, align 8, !dbg !254, !tbaa !5
    #dbg_declare(ptr %pi, !215, !DIExpression(), !255)
  br label %while.cond65, !dbg !256

then46:                                           ; preds = %while.body
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %idx), !dbg !257
  %concat49 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !257
  %r50 = load i64, ptr %r, align 8, !dbg !257, !tbaa !5
  %s.ptr51 = inttoptr i64 %r50 to ptr, !dbg !257
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 1, !dbg !257
  store i64 %concat49, ptr %field52, align 8, !dbg !257
  %r53 = load i64, ptr %r, align 8, !dbg !258, !tbaa !5
  ret i64 %r53, !dbg !258

else47:                                           ; preds = %while.body
  br label %merge48, !dbg !258

merge48:                                          ; preds = %else47
  %picked_idx54 = load i64, ptr %picked_idx, align 8, !dbg !258, !tbaa !5
  %ref = load ptr, ptr %picked_idx, align 8, !dbg !258, !tbaa !259
  %call55 = call i64 @ext_list_has_i64(ptr %ref, i64 %call41), !dbg !258
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !258
  %not57 = zext i1 %not.cmp56 to i64, !dbg !258
  %cond58 = trunc i64 %not57 to i1, !dbg !258
  br i1 %cond58, label %then59, label %else60, !dbg !258

then59:                                           ; preds = %merge48
  %picked_idx62 = load i64, ptr %picked_idx, align 8, !dbg !258, !tbaa !5
  %call63 = call i64 @List.push(i64 %picked_idx62, i64 %call41), !dbg !258
  br label %merge61, !dbg !258

else60:                                           ; preds = %merge48
  br label %merge61, !dbg !258

merge61:                                          ; preds = %else60, %then59
  %ifval = phi i64 [ %call63, %then59 ], [ 0, %else60 ], !dbg !258
  %u64 = load i64, ptr %u, align 8, !dbg !261, !tbaa !5
  %add = add i64 %u64, 1, !dbg !261
  store i64 %add, ptr %u, align 8, !dbg !261, !tbaa !5
  br label %while.cond, !dbg !261

while.cond65:                                     ; preds = %while.end200, %while.end
  %pi68 = load i64, ptr %pi, align 8, !dbg !256, !tbaa !5
  %picked_idx69 = load i64, ptr %picked_idx, align 8, !dbg !256, !tbaa !5
  %call70 = call i64 @List.len(i64 %picked_idx69), !dbg !256
  %lt71 = icmp slt i64 %pi68, %call70, !dbg !256
  %lt.i6472 = zext i1 %lt71 to i64, !dbg !256
  %cond73 = trunc i64 %lt.i6472 to i1, !dbg !256
  br i1 %cond73, label %while.body66, label %while.end67, !dbg !256

while.body66:                                     ; preds = %while.cond65
  %picked_idx74 = load i64, ptr %picked_idx, align 8, !dbg !262, !tbaa !5
  %pi75 = load i64, ptr %pi, align 8, !dbg !262, !tbaa !5
  %idx76 = call i64 @List.__index(i64 %picked_idx74, i64 %pi75), !dbg !262
  %idx77 = alloca i64, align 8, !dbg !262
  store i64 %idx76, ptr %idx77, align 8, !dbg !262
    #dbg_declare(ptr %idx77, !216, !DIExpression(), !263)
  %call78 = call i64 @lockfile_entry_name(i64 %call33, i64 %idx76), !dbg !264
  %name = alloca i64, align 8, !dbg !264
  store i64 %call78, ptr %name, align 8, !dbg !264
    #dbg_declare(ptr %name, !217, !DIExpression(), !265)
  %call79 = call i64 @lockfile_entry_version(i64 %call33, i64 %idx76), !dbg !266
  %version = alloca i64, align 8, !dbg !266
  store i64 %call79, ptr %version, align 8, !dbg !266
    #dbg_declare(ptr %version, !218, !DIExpression(), !267)
  %project_root80 = load i64, ptr %project_root, align 8, !dbg !268, !tbaa !5
  %concat81 = call i64 @__vela_string_concat(i64 %project_root80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !268
  %concat82 = call i64 @__vela_string_concat(i64 %concat81, i64 %call78), !dbg !268
  %concat83 = call i64 @__vela_string_concat(i64 %concat82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !268
  %concat84 = call i64 @__vela_string_concat(i64 %concat83, i64 %call79), !dbg !268
  %vdir = alloca i64, align 8, !dbg !268
  store i64 %concat84, ptr %vdir, align 8, !dbg !268
    #dbg_declare(ptr %vdir, !219, !DIExpression(), !269)
  %call85 = call i64 @fs_dir_exists(i64 %concat84), !dbg !268
  %not.cmp86 = icmp eq i64 %call85, 0, !dbg !268
  %not87 = zext i1 %not.cmp86 to i64, !dbg !268
  %cond88 = trunc i64 %not87 to i1, !dbg !268
  br i1 %cond88, label %then89, label %else90, !dbg !268

while.end67:                                      ; preds = %while.cond65
  %r216 = load i64, ptr %r, align 8, !dbg !270, !tbaa !5
  %s.ptr217 = inttoptr i64 %r216 to ptr, !dbg !270
  %field218 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr217, i32 0, i32 0, !dbg !270
  store i64 1, ptr %field218, align 8, !dbg !270
  %r219 = load i64, ptr %r, align 8, !dbg !271, !tbaa !5
  ret i64 %r219, !dbg !271

then89:                                           ; preds = %while.body66
  %concat92 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call78), !dbg !272
  %concat93 = call i64 @__vela_string_concat(i64 %concat92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !272
  %concat94 = call i64 @__vela_string_concat(i64 %concat93, i64 %call79), !dbg !272
  %concat95 = call i64 @__vela_string_concat(i64 %concat94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !272
  %istr = call i64 @__vela_i64_to_string(i64 %concat84), !dbg !272
  %concat96 = call i64 @__vela_string_concat(i64 %concat95, i64 %istr), !dbg !272
  %concat97 = call i64 @__vela_string_concat(i64 %concat96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !272
  %r98 = load i64, ptr %r, align 8, !dbg !272, !tbaa !5
  %s.ptr99 = inttoptr i64 %r98 to ptr, !dbg !272
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 1, !dbg !272
  store i64 %concat97, ptr %field100, align 8, !dbg !272
  %r101 = load i64, ptr %r, align 8, !dbg !273, !tbaa !5
  ret i64 %r101, !dbg !273

else90:                                           ; preds = %while.body66
  br label %merge91, !dbg !273

merge91:                                          ; preds = %else90
  %srcs = alloca i64, align 8, !dbg !274
  %call102 = call i64 @List.new(), !dbg !274
  store i64 %call102, ptr %srcs, align 8, !dbg !274, !tbaa !5
    #dbg_declare(ptr %srcs, !220, !DIExpression(), !275)
  %call103 = call i64 @fs_walk(i64 %concat84, i64 64), !dbg !276
  %ld = alloca i64, align 8, !dbg !276
  store i64 %call103, ptr %ld, align 8, !dbg !276
    #dbg_declare(ptr %ld, !221, !DIExpression(), !277)
  %call104 = call i64 @fs_list_ok(i64 %call103), !dbg !276
  %not.cmp105 = icmp eq i64 %call104, 0, !dbg !276
  %not106 = zext i1 %not.cmp105 to i64, !dbg !276
  %cond107 = trunc i64 %not106 to i1, !dbg !276
  br i1 %cond107, label %then108, label %else109, !dbg !276

then108:                                          ; preds = %merge91
  %call111 = call i64 @fs_list_error_code(i64 %call103), !dbg !278
  %ec = alloca i64, align 8, !dbg !278
  store i64 %call111, ptr %ec, align 8, !dbg !278
    #dbg_declare(ptr %ec, !222, !DIExpression(), !279)
  %concat112 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call78), !dbg !280
  %concat113 = call i64 @__vela_string_concat(i64 %concat112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !280
  %concat114 = call i64 @__vela_string_concat(i64 %concat113, i64 %call79), !dbg !280
  %concat115 = call i64 @__vela_string_concat(i64 %concat114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !280
  %istr116 = call i64 @__vela_i64_to_string(i64 %concat84), !dbg !280
  %concat117 = call i64 @__vela_string_concat(i64 %concat115, i64 %istr116), !dbg !280
  %concat118 = call i64 @__vela_string_concat(i64 %concat117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !280
  %istr119 = call i64 @__vela_i64_to_string(i64 %call111), !dbg !280
  %concat120 = call i64 @__vela_string_concat(i64 %concat118, i64 %istr119), !dbg !280
  %concat121 = call i64 @__vela_string_concat(i64 %concat120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !280
  %r122 = load i64, ptr %r, align 8, !dbg !280, !tbaa !5
  %s.ptr123 = inttoptr i64 %r122 to ptr, !dbg !280
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 1, !dbg !280
  store i64 %concat121, ptr %field124, align 8, !dbg !280
  %r125 = load i64, ptr %r, align 8, !dbg !281, !tbaa !5
  ret i64 %r125, !dbg !281

else109:                                          ; preds = %merge91
  br label %merge110, !dbg !281

merge110:                                         ; preds = %else109
  %call126 = call i64 @fs_list_count(i64 %call103), !dbg !282
  %cnt = alloca i64, align 8, !dbg !282
  store i64 %call126, ptr %cnt, align 8, !dbg !282
    #dbg_declare(ptr %cnt, !223, !DIExpression(), !283)
  %k = alloca i64, align 8, !dbg !284
  store i64 0, ptr %k, align 8, !dbg !284, !tbaa !5
    #dbg_declare(ptr %k, !224, !DIExpression(), !285)
  br label %while.cond127, !dbg !286

while.cond127:                                    ; preds = %merge156, %then145, %merge110
  %k130 = load i64, ptr %k, align 8, !dbg !286, !tbaa !5
  %lt131 = icmp slt i64 %k130, %call126, !dbg !286
  %lt.i64132 = zext i1 %lt131 to i64, !dbg !286
  %cond133 = trunc i64 %lt.i64132 to i1, !dbg !286
  br i1 %cond133, label %while.body128, label %while.end129, !dbg !286

while.body128:                                    ; preds = %while.cond127
  %k134 = load i64, ptr %k, align 8, !dbg !287, !tbaa !5
  %call135 = call i64 @fs_list_entry_at(i64 %call103, i64 %k134), !dbg !287
  %path = alloca i64, align 8, !dbg !287
  store i64 %call135, ptr %path, align 8, !dbg !287
    #dbg_declare(ptr %path, !225, !DIExpression(), !288)
  %call136 = call i64 @fs_path_basename(i64 %call135), !dbg !289
  %base = alloca i64, align 8, !dbg !289
  store i64 %call136, ptr %base, align 8, !dbg !289
    #dbg_declare(ptr %base, !226, !DIExpression(), !290)
  %call137 = call i64 @len(i64 %call136), !dbg !289
  %gt = icmp sgt i64 %call137, 0, !dbg !289
  %gt.i64 = zext i1 %gt to i64, !dbg !289
  %cond138 = trunc i64 %gt.i64 to i1, !dbg !289
  br i1 %cond138, label %then139, label %else140, !dbg !289

while.end129:                                     ; preds = %while.cond127
  %srcs162 = load i64, ptr %srcs, align 8, !dbg !291, !tbaa !5
  %call163 = call i64 @List.len(i64 %srcs162), !dbg !291
  %eq164 = icmp eq i64 %call163, 0, !dbg !291
  %eq.i64165 = zext i1 %eq164 to i64, !dbg !291
  %cond166 = trunc i64 %eq.i64165 to i1, !dbg !291
  br i1 %cond166, label %then167, label %else168, !dbg !291

then139:                                          ; preds = %while.body128
  %chr = call i64 @byte_at(i64 %call136, i64 0), !dbg !289
  %eq142 = icmp eq i64 %chr, 46, !dbg !289
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !289
  %cond144 = trunc i64 %eq.i64143 to i1, !dbg !289
  br i1 %cond144, label %then145, label %else146, !dbg !289

else140:                                          ; preds = %while.body128
  br label %merge141, !dbg !292

merge141:                                         ; preds = %else140, %merge147
  %ifval151 = phi i64 [ %ifval150, %merge147 ], [ 0, %else140 ], !dbg !292
  %call152 = call i64 @ext_ends_with_vl(i64 %call135), !dbg !292
  %cond153 = trunc i64 %call152 to i1, !dbg !292
  br i1 %cond153, label %then154, label %else155, !dbg !292

then145:                                          ; preds = %then139
  %k148 = load i64, ptr %k, align 8, !dbg !293, !tbaa !5
  %add149 = add i64 %k148, 1, !dbg !293
  store i64 %add149, ptr %k, align 8, !dbg !293, !tbaa !5
  br label %while.cond127, !dbg !292

else146:                                          ; preds = %then139
  br label %merge147, !dbg !292

merge147:                                         ; preds = %else146, %post.cont
  %ifval150 = phi i64 [ 0, %post.cont ], [ 0, %else146 ], !dbg !292
  br label %merge141, !dbg !292

post.cont:                                        ; No predecessors!
  br label %merge147, !dbg !292

then154:                                          ; preds = %merge141
  %srcs157 = load i64, ptr %srcs, align 8, !dbg !292, !tbaa !5
  %call158 = call i64 @List.push(i64 %srcs157, i64 %call135), !dbg !292
  br label %merge156, !dbg !292

else155:                                          ; preds = %merge141
  br label %merge156, !dbg !292

merge156:                                         ; preds = %else155, %then154
  %ifval159 = phi i64 [ %call158, %then154 ], [ 0, %else155 ], !dbg !292
  %k160 = load i64, ptr %k, align 8, !dbg !291, !tbaa !5
  %add161 = add i64 %k160, 1, !dbg !291
  store i64 %add161, ptr %k, align 8, !dbg !291, !tbaa !5
  br label %while.cond127, !dbg !291

then167:                                          ; preds = %while.end129
  %concat170 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call78), !dbg !294
  %concat171 = call i64 @__vela_string_concat(i64 %concat170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !294
  %concat172 = call i64 @__vela_string_concat(i64 %concat171, i64 %call79), !dbg !294
  %concat173 = call i64 @__vela_string_concat(i64 %concat172, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !294
  %r174 = load i64, ptr %r, align 8, !dbg !294, !tbaa !5
  %s.ptr175 = inttoptr i64 %r174 to ptr, !dbg !294
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 1, !dbg !294
  store i64 %concat173, ptr %field176, align 8, !dbg !294
  %r177 = load i64, ptr %r, align 8, !dbg !295, !tbaa !5
  ret i64 %r177, !dbg !295

else168:                                          ; preds = %while.end129
  br label %merge169, !dbg !295

merge169:                                         ; preds = %else168
  %srcs178 = load i64, ptr %srcs, align 8, !dbg !296, !tbaa !5
  %ref179 = load ptr, ptr %srcs, align 8, !dbg !296, !tbaa !259
  %call180 = call i64 @ext_sort_strings(ptr %ref179), !dbg !296
  %sorted = alloca i64, align 8, !dbg !296
  store i64 %call180, ptr %sorted, align 8, !dbg !296
    #dbg_declare(ptr %sorted, !227, !DIExpression(), !297)
  %r181 = load i64, ptr %r, align 8, !dbg !296, !tbaa !5
  %s.ptr182 = inttoptr i64 %r181 to ptr, !dbg !296
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 2, !dbg !296
  %names = load i64, ptr %field183, align 8, !dbg !296
  %call184 = call i64 @List.push(i64 %names, i64 %call78), !dbg !296
  %r185 = load i64, ptr %r, align 8, !dbg !296, !tbaa !5
  %s.ptr186 = inttoptr i64 %r185 to ptr, !dbg !296
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 3, !dbg !296
  %versions = load i64, ptr %field187, align 8, !dbg !296
  %call188 = call i64 @List.push(i64 %versions, i64 %call79), !dbg !296
  %r189 = load i64, ptr %r, align 8, !dbg !296, !tbaa !5
  %s.ptr190 = inttoptr i64 %r189 to ptr, !dbg !296
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 4, !dbg !296
  %vendor_dirs = load i64, ptr %field191, align 8, !dbg !296
  %call192 = call i64 @List.push(i64 %vendor_dirs, i64 %concat84), !dbg !296
  %r193 = load i64, ptr %r, align 8, !dbg !296, !tbaa !5
  %s.ptr194 = inttoptr i64 %r193 to ptr, !dbg !296
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 5, !dbg !296
  %src_counts = load i64, ptr %field195, align 8, !dbg !296
  %call196 = call i64 @List.len(i64 %call180), !dbg !296
  %call197 = call i64 @List.push(i64 %src_counts, i64 %call196), !dbg !296
  %s = alloca i64, align 8, !dbg !298
  store i64 0, ptr %s, align 8, !dbg !298, !tbaa !5
    #dbg_declare(ptr %s, !228, !DIExpression(), !299)
  br label %while.cond198, !dbg !300

while.cond198:                                    ; preds = %while.body199, %merge169
  %s201 = load i64, ptr %s, align 8, !dbg !300, !tbaa !5
  %call202 = call i64 @List.len(i64 %call180), !dbg !300
  %lt203 = icmp slt i64 %s201, %call202, !dbg !300
  %lt.i64204 = zext i1 %lt203 to i64, !dbg !300
  %cond205 = trunc i64 %lt.i64204 to i1, !dbg !300
  br i1 %cond205, label %while.body199, label %while.end200, !dbg !300

while.body199:                                    ; preds = %while.cond198
  %r206 = load i64, ptr %r, align 8, !dbg !300, !tbaa !5
  %s.ptr207 = inttoptr i64 %r206 to ptr, !dbg !300
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 6, !dbg !300
  %src_flat = load i64, ptr %field208, align 8, !dbg !300
  %s209 = load i64, ptr %s, align 8, !dbg !300, !tbaa !5
  %idx210 = call i64 @List.__index(i64 %call180, i64 %s209), !dbg !300
  %call211 = call i64 @List.push(i64 %src_flat, i64 %idx210), !dbg !300
  %s212 = load i64, ptr %s, align 8, !dbg !301, !tbaa !5
  %add213 = add i64 %s212, 1, !dbg !301
  store i64 %add213, ptr %s, align 8, !dbg !301, !tbaa !5
  br label %while.cond198, !dbg !301

while.end200:                                     ; preds = %while.cond198
  %pi214 = load i64, ptr %pi, align 8, !dbg !302, !tbaa !5
  %add215 = add i64 %pi214, 1, !dbg !302
  store i64 %add215, ptr %pi, align 8, !dbg !302, !tbaa !5
  br label %while.cond65, !dbg !302
}

declare i64 @List.len(i64)

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_externals.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ext_ok", linkageName: "ext_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = distinct !DISubprogram(name: "ext_error_msg", linkageName: "ext_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = distinct !DISubprogram(name: "ext_unit_count", linkageName: "ext_unit_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "xs", scope: !10, file: !1, line: 65, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 65, column: 5, scope: !10)
!15 = !DILocation(line: 65, scope: !10)
!16 = !DILocation(line: 66, column: 5, scope: !10)
!17 = distinct !DISubprogram(name: "ext_unit_name", linkageName: "ext_unit_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19}
!19 = !DILocalVariable(name: "xs", scope: !17, file: !1, line: 70, type: !13)
!20 = !DILocation(line: 70, column: 5, scope: !17)
!21 = !DILocation(line: 70, scope: !17)
!22 = !DILocation(line: 71, column: 33, scope: !17)
!23 = !DILocation(line: 72, column: 5, scope: !17)
!24 = distinct !DISubprogram(name: "ext_unit_version", linkageName: "ext_unit_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "xs", scope: !24, file: !1, line: 76, type: !13)
!27 = !DILocation(line: 76, column: 5, scope: !24)
!28 = !DILocation(line: 76, scope: !24)
!29 = !DILocation(line: 77, column: 33, scope: !24)
!30 = !DILocation(line: 78, column: 5, scope: !24)
!31 = distinct !DISubprogram(name: "ext_unit_vendor_dir", linkageName: "ext_unit_vendor_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "xs", scope: !31, file: !1, line: 82, type: !13)
!34 = !DILocation(line: 82, column: 5, scope: !31)
!35 = !DILocation(line: 82, scope: !31)
!36 = !DILocation(line: 83, column: 33, scope: !31)
!37 = !DILocation(line: 84, column: 5, scope: !31)
!38 = distinct !DISubprogram(name: "ext_unit_source_count", linkageName: "ext_unit_source_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40}
!40 = !DILocalVariable(name: "cs", scope: !38, file: !1, line: 88, type: !13)
!41 = !DILocation(line: 88, column: 5, scope: !38)
!42 = !DILocation(line: 88, scope: !38)
!43 = !DILocation(line: 89, column: 33, scope: !38)
!44 = !DILocation(line: 90, column: 5, scope: !38)
!45 = distinct !DISubprogram(name: "ext_unit_source_at", linkageName: "ext_unit_source_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48, !49, !50, !51}
!47 = !DILocalVariable(name: "cs", scope: !45, file: !1, line: 94, type: !13)
!48 = !DILocalVariable(name: "base", scope: !45, file: !1, line: 96, type: !13)
!49 = !DILocalVariable(name: "k", scope: !45, file: !1, line: 97, type: !13)
!50 = !DILocalVariable(name: "cnt", scope: !45, file: !1, line: 102, type: !13)
!51 = !DILocalVariable(name: "fs", scope: !45, file: !1, line: 104, type: !13)
!52 = !DILocation(line: 94, column: 5, scope: !45)
!53 = !DILocation(line: 94, scope: !45)
!54 = !DILocation(line: 95, column: 43, scope: !45)
!55 = !DILocation(line: 96, column: 5, scope: !45)
!56 = !DILocation(line: 96, scope: !45)
!57 = !DILocation(line: 97, column: 5, scope: !45)
!58 = !DILocation(line: 97, scope: !45)
!59 = !DILocation(line: 98, column: 5, scope: !45)
!60 = !DILocation(line: 99, column: 14, scope: !45)
!61 = !DILocation(line: 100, column: 11, scope: !45)
!62 = !DILocation(line: 102, column: 5, scope: !45)
!63 = !DILocation(line: 102, scope: !45)
!64 = !DILocation(line: 103, column: 36, scope: !45)
!65 = !DILocation(line: 104, column: 5, scope: !45)
!66 = !DILocation(line: 104, scope: !45)
!67 = !DILocation(line: 105, column: 5, scope: !45)
!68 = distinct !DISubprogram(name: "ext_empty_result", linkageName: "ext_empty_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 109, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "ext_concat", linkageName: "ext_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 122, column: 46, scope: !70)
!72 = distinct !DISubprogram(name: "ext_ends_with_vl", linkageName: "ext_ends_with_vl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74}
!74 = !DILocalVariable(name: "n", scope: !72, file: !1, line: 125, type: !13)
!75 = !DILocation(line: 125, column: 5, scope: !72)
!76 = !DILocation(line: 125, scope: !72)
!77 = !DILocation(line: 126, column: 16, scope: !72)
!78 = !DILocation(line: 127, column: 25, scope: !72)
!79 = !DILocation(line: 128, column: 26, scope: !72)
!80 = !DILocation(line: 129, column: 26, scope: !72)
!81 = !DILocation(line: 130, column: 5, scope: !72)
!82 = distinct !DISubprogram(name: "ext_list_has", linkageName: "ext_list_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "i", scope: !82, file: !1, line: 134, type: !13)
!85 = !DILocation(line: 134, column: 5, scope: !82)
!86 = !DILocation(line: 134, scope: !82)
!87 = !DILocation(line: 135, column: 5, scope: !82)
!88 = !DILocation(line: 139, column: 5, scope: !82)
!89 = !DILocation(line: 136, column: 25, scope: !82)
!90 = !DILocation(line: 137, column: 11, scope: !82)
!91 = distinct !DISubprogram(name: "ext_list_has_i64", linkageName: "ext_list_has_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93}
!93 = !DILocalVariable(name: "i", scope: !91, file: !1, line: 143, type: !13)
!94 = !DILocation(line: 143, column: 5, scope: !91)
!95 = !DILocation(line: 143, scope: !91)
!96 = !DILocation(line: 144, column: 5, scope: !91)
!97 = !DILocation(line: 148, column: 5, scope: !91)
!98 = !DILocation(line: 145, column: 25, scope: !91)
!99 = !DILocation(line: 146, column: 11, scope: !91)
!100 = distinct !DISubprogram(name: "ext_str_lt", linkageName: "ext_str_lt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103, !104, !105, !106, !107}
!102 = !DILocalVariable(name: "i", scope: !100, file: !1, line: 152, type: !13)
!103 = !DILocalVariable(name: "la", scope: !100, file: !1, line: 153, type: !13)
!104 = !DILocalVariable(name: "lb", scope: !100, file: !1, line: 154, type: !13)
!105 = !DILocalVariable(name: "lim", scope: !100, file: !1, line: 155, type: !13)
!106 = !DILocalVariable(name: "ca", scope: !100, file: !1, line: 158, type: !13)
!107 = !DILocalVariable(name: "cb", scope: !100, file: !1, line: 159, type: !13)
!108 = !DILocation(line: 152, column: 5, scope: !100)
!109 = !DILocation(line: 152, scope: !100)
!110 = !DILocation(line: 153, column: 5, scope: !100)
!111 = !DILocation(line: 153, scope: !100)
!112 = !DILocation(line: 154, column: 5, scope: !100)
!113 = !DILocation(line: 154, scope: !100)
!114 = !DILocation(line: 155, column: 5, scope: !100)
!115 = !DILocation(line: 155, scope: !100)
!116 = !DILocation(line: 156, column: 23, scope: !100)
!117 = !DILocation(line: 157, column: 5, scope: !100)
!118 = !DILocation(line: 158, column: 9, scope: !100)
!119 = !DILocation(line: 158, scope: !100)
!120 = !DILocation(line: 159, column: 9, scope: !100)
!121 = !DILocation(line: 159, scope: !100)
!122 = !DILocation(line: 164, column: 5, scope: !100)
!123 = !DILocation(line: 160, column: 22, scope: !100)
!124 = !DILocation(line: 161, column: 22, scope: !100)
!125 = !DILocation(line: 162, column: 11, scope: !100)
!126 = distinct !DISubprogram(name: "ext_sort_strings", linkageName: "ext_sort_strings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139}
!128 = !DILocalVariable(name: "n", scope: !126, file: !1, line: 170, type: !13)
!129 = !DILocalVariable(name: "taken", scope: !126, file: !1, line: 171, type: !13)
!130 = !DILocalVariable(name: "i", scope: !126, file: !1, line: 172, type: !13)
!131 = !DILocalVariable(name: "out", scope: !126, file: !1, line: 177, type: !13)
!132 = !DILocalVariable(name: "emitted", scope: !126, file: !1, line: 178, type: !13)
!133 = !DILocalVariable(name: "min_idx", scope: !126, file: !1, line: 180, type: !13)
!134 = !DILocalVariable(name: "k", scope: !126, file: !1, line: 181, type: !13)
!135 = !DILocalVariable(name: "t", scope: !126, file: !1, line: 183, type: !13)
!136 = !DILocalVariable(name: "a", scope: !126, file: !1, line: 188, type: !13)
!137 = !DILocalVariable(name: "b", scope: !126, file: !1, line: 189, type: !13)
!138 = !DILocalVariable(name: "new_taken", scope: !126, file: !1, line: 197, type: !13)
!139 = !DILocalVariable(name: "t", scope: !126, file: !1, line: 198, type: !13)
!140 = !DILocation(line: 170, column: 5, scope: !126)
!141 = !DILocation(line: 170, scope: !126)
!142 = !DILocation(line: 171, column: 5, scope: !126)
!143 = !DILocation(line: 171, scope: !126)
!144 = !DILocation(line: 172, column: 5, scope: !126)
!145 = !DILocation(line: 172, scope: !126)
!146 = !DILocation(line: 173, column: 5, scope: !126)
!147 = !DILocation(line: 175, column: 11, scope: !126)
!148 = !DILocation(line: 177, column: 5, scope: !126)
!149 = !DILocation(line: 177, scope: !126)
!150 = !DILocation(line: 178, column: 5, scope: !126)
!151 = !DILocation(line: 178, scope: !126)
!152 = !DILocation(line: 179, column: 5, scope: !126)
!153 = !DILocation(line: 180, column: 9, scope: !126)
!154 = !DILocation(line: 180, scope: !126)
!155 = !DILocation(line: 181, column: 9, scope: !126)
!156 = !DILocation(line: 181, scope: !126)
!157 = !DILocation(line: 182, column: 9, scope: !126)
!158 = !DILocation(line: 206, column: 5, scope: !126)
!159 = !DILocation(line: 183, column: 13, scope: !126)
!160 = !DILocation(line: 183, scope: !126)
!161 = !DILocation(line: 193, column: 15, scope: !126)
!162 = !DILocation(line: 190, column: 51, scope: !126)
!163 = !DILocation(line: 186, column: 29, scope: !126)
!164 = !DILocation(line: 188, column: 21, scope: !126)
!165 = !DILocation(line: 188, scope: !126)
!166 = !DILocation(line: 189, column: 21, scope: !126)
!167 = !DILocation(line: 189, scope: !126)
!168 = !DILocation(line: 195, column: 26, scope: !126)
!169 = !DILocation(line: 197, column: 9, scope: !126)
!170 = !DILocation(line: 197, scope: !126)
!171 = !DILocation(line: 198, column: 9, scope: !126)
!172 = !DILocation(line: 198, scope: !126)
!173 = !DILocation(line: 199, column: 9, scope: !126)
!174 = !DILocation(line: 203, column: 15, scope: !126)
!175 = !DILocation(line: 204, column: 17, scope: !126)
!176 = !DILocation(line: 201, column: 15, scope: !126)
!177 = distinct !DISubprogram(name: "ext_match_use_to_lockfile", linkageName: "ext_match_use_to_lockfile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179, !180, !181, !182, !183, !184}
!179 = !DILocalVariable(name: "best_idx", scope: !177, file: !1, line: 213, type: !13)
!180 = !DILocalVariable(name: "best_len", scope: !177, file: !1, line: 214, type: !13)
!181 = !DILocalVariable(name: "n", scope: !177, file: !1, line: 215, type: !13)
!182 = !DILocalVariable(name: "i", scope: !177, file: !1, line: 216, type: !13)
!183 = !DILocalVariable(name: "name", scope: !177, file: !1, line: 218, type: !13)
!184 = !DILocalVariable(name: "nl", scope: !177, file: !1, line: 219, type: !13)
!185 = !DILocation(line: 213, column: 5, scope: !177)
!186 = !DILocation(line: 213, scope: !177)
!187 = !DILocation(line: 214, column: 5, scope: !177)
!188 = !DILocation(line: 214, scope: !177)
!189 = !DILocation(line: 215, column: 5, scope: !177)
!190 = !DILocation(line: 215, scope: !177)
!191 = !DILocation(line: 216, column: 5, scope: !177)
!192 = !DILocation(line: 216, scope: !177)
!193 = !DILocation(line: 217, column: 5, scope: !177)
!194 = !DILocation(line: 218, column: 9, scope: !177)
!195 = !DILocation(line: 218, scope: !177)
!196 = !DILocation(line: 219, column: 9, scope: !177)
!197 = !DILocation(line: 219, scope: !177)
!198 = !DILocation(line: 239, column: 5, scope: !177)
!199 = !DILocation(line: 223, column: 26, scope: !177)
!200 = !DILocation(line: 231, column: 38, scope: !177)
!201 = !DILocation(line: 237, column: 11, scope: !177)
!202 = !DILocation(line: 222, column: 26, scope: !177)
!203 = !DILocation(line: 230, column: 38, scope: !177)
!204 = distinct !DISubprogram(name: "ext_resolve_externals", linkageName: "ext_resolve_externals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225, !226, !227, !228}
!206 = !DILocalVariable(name: "r", scope: !204, file: !1, line: 253, type: !13)
!207 = !DILocalVariable(name: "ext_uses", scope: !204, file: !1, line: 256, type: !13)
!208 = !DILocalVariable(name: "lock_path", scope: !204, file: !1, line: 263, type: !13)
!209 = !DILocalVariable(name: "lf_res", scope: !204, file: !1, line: 268, type: !13)
!210 = !DILocalVariable(name: "lf", scope: !204, file: !1, line: 273, type: !13)
!211 = !DILocalVariable(name: "picked_idx", scope: !204, file: !1, line: 276, type: !13)
!212 = !DILocalVariable(name: "u", scope: !204, file: !1, line: 277, type: !13)
!213 = !DILocalVariable(name: "up", scope: !204, file: !1, line: 279, type: !13)
!214 = !DILocalVariable(name: "idx", scope: !204, file: !1, line: 280, type: !13)
!215 = !DILocalVariable(name: "pi", scope: !204, file: !1, line: 291, type: !13)
!216 = !DILocalVariable(name: "idx", scope: !204, file: !1, line: 293, type: !13)
!217 = !DILocalVariable(name: "name", scope: !204, file: !1, line: 294, type: !13)
!218 = !DILocalVariable(name: "version", scope: !204, file: !1, line: 295, type: !13)
!219 = !DILocalVariable(name: "vdir", scope: !204, file: !1, line: 296, type: !13)
!220 = !DILocalVariable(name: "srcs", scope: !204, file: !1, line: 301, type: !13)
!221 = !DILocalVariable(name: "ld", scope: !204, file: !1, line: 302, type: !13)
!222 = !DILocalVariable(name: "ec", scope: !204, file: !1, line: 304, type: !13)
!223 = !DILocalVariable(name: "cnt", scope: !204, file: !1, line: 308, type: !13)
!224 = !DILocalVariable(name: "k", scope: !204, file: !1, line: 309, type: !13)
!225 = !DILocalVariable(name: "path", scope: !204, file: !1, line: 311, type: !13)
!226 = !DILocalVariable(name: "base", scope: !204, file: !1, line: 312, type: !13)
!227 = !DILocalVariable(name: "sorted", scope: !204, file: !1, line: 326, type: !13)
!228 = !DILocalVariable(name: "s", scope: !204, file: !1, line: 331, type: !13)
!229 = !DILocation(line: 253, column: 5, scope: !204)
!230 = !DILocation(line: 253, scope: !204)
!231 = !DILocation(line: 256, column: 5, scope: !204)
!232 = !DILocation(line: 256, scope: !204)
!233 = !DILocation(line: 258, column: 14, scope: !204)
!234 = !DILocation(line: 259, column: 9, scope: !204)
!235 = !DILocation(line: 263, column: 5, scope: !204)
!236 = !DILocation(line: 263, scope: !204)
!237 = !DILocation(line: 265, column: 21, scope: !204)
!238 = !DILocation(line: 266, column: 9, scope: !204)
!239 = !DILocation(line: 268, column: 5, scope: !204)
!240 = !DILocation(line: 268, scope: !204)
!241 = !DILocation(line: 270, column: 21, scope: !204)
!242 = !DILocation(line: 271, column: 9, scope: !204)
!243 = !DILocation(line: 273, column: 5, scope: !204)
!244 = !DILocation(line: 273, scope: !204)
!245 = !DILocation(line: 276, column: 5, scope: !204)
!246 = !DILocation(line: 276, scope: !204)
!247 = !DILocation(line: 277, column: 5, scope: !204)
!248 = !DILocation(line: 277, scope: !204)
!249 = !DILocation(line: 278, column: 5, scope: !204)
!250 = !DILocation(line: 279, column: 9, scope: !204)
!251 = !DILocation(line: 279, scope: !204)
!252 = !DILocation(line: 280, column: 9, scope: !204)
!253 = !DILocation(line: 280, scope: !204)
!254 = !DILocation(line: 291, column: 5, scope: !204)
!255 = !DILocation(line: 291, scope: !204)
!256 = !DILocation(line: 292, column: 5, scope: !204)
!257 = !DILocation(line: 282, column: 25, scope: !204)
!258 = !DILocation(line: 283, column: 13, scope: !204)
!259 = !{!260, !260, i64 0}
!260 = !{!"vela_ptr", !7, i64 0}
!261 = !DILocation(line: 286, column: 11, scope: !204)
!262 = !DILocation(line: 293, column: 9, scope: !204)
!263 = !DILocation(line: 293, scope: !204)
!264 = !DILocation(line: 294, column: 9, scope: !204)
!265 = !DILocation(line: 294, scope: !204)
!266 = !DILocation(line: 295, column: 9, scope: !204)
!267 = !DILocation(line: 295, scope: !204)
!268 = !DILocation(line: 296, column: 9, scope: !204)
!269 = !DILocation(line: 296, scope: !204)
!270 = !DILocation(line: 339, column: 10, scope: !204)
!271 = !DILocation(line: 340, column: 5, scope: !204)
!272 = !DILocation(line: 298, column: 25, scope: !204)
!273 = !DILocation(line: 299, column: 13, scope: !204)
!274 = !DILocation(line: 301, column: 9, scope: !204)
!275 = !DILocation(line: 301, scope: !204)
!276 = !DILocation(line: 302, column: 9, scope: !204)
!277 = !DILocation(line: 302, scope: !204)
!278 = !DILocation(line: 304, column: 13, scope: !204)
!279 = !DILocation(line: 304, scope: !204)
!280 = !DILocation(line: 305, column: 25, scope: !204)
!281 = !DILocation(line: 306, column: 13, scope: !204)
!282 = !DILocation(line: 308, column: 9, scope: !204)
!283 = !DILocation(line: 308, scope: !204)
!284 = !DILocation(line: 309, column: 9, scope: !204)
!285 = !DILocation(line: 309, scope: !204)
!286 = !DILocation(line: 310, column: 9, scope: !204)
!287 = !DILocation(line: 311, column: 13, scope: !204)
!288 = !DILocation(line: 311, scope: !204)
!289 = !DILocation(line: 312, column: 13, scope: !204)
!290 = !DILocation(line: 312, scope: !204)
!291 = !DILocation(line: 320, column: 15, scope: !204)
!292 = !DILocation(line: 316, column: 21, scope: !204)
!293 = !DILocation(line: 315, column: 23, scope: !204)
!294 = !DILocation(line: 323, column: 25, scope: !204)
!295 = !DILocation(line: 324, column: 13, scope: !204)
!296 = !DILocation(line: 326, column: 9, scope: !204)
!297 = !DILocation(line: 326, scope: !204)
!298 = !DILocation(line: 331, column: 9, scope: !204)
!299 = !DILocation(line: 331, scope: !204)
!300 = !DILocation(line: 332, column: 9, scope: !204)
!301 = !DILocation(line: 334, column: 15, scope: !204)
!302 = !DILocation(line: 336, column: 12, scope: !204)
