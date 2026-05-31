; ModuleID = 'bootstrap/stage2/src/tools/mod/build_path_deps.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_path_deps.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"path dep resolution exceeded depth limit (cycle?)\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"path dep '\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"' not found: \00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"vela.mod\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"src\00" }>
@.vstr.10 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"failed to walk path dep '\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"' at: \00" }>
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"path dep '\00" }>
@.vstr.13 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"' contains no .vl files\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer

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

declare i64 @__vela_string_concat(i64, i64)

declare i64 @fs_dir_exists(i64)

declare i64 @fs_canonicalize(i64)

declare i64 @read_manifest_from_path(i64)

declare i64 @manifest_parse_ok(i64)

declare i64 @manifest_parse_module_path(i64)

declare i64 @manifest_parse_dep_count(i64)

declare i64 @manifest_parse_dep_name(i64, i64)

declare i64 @manifest_parse_dep_path(i64, i64)

declare i64 @manifest_parse_dep_kind(i64, i64)

declare i64 @collect_packages(i64, i64, i64, i64, i64)

define i64 @PathDepsResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @PathDepsResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathDepsResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @PathDepsResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathDepsResult.__field_get_pkg_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pkg_names = load i64, ptr %f.ptr, align 8
  ret i64 %pkg_names
}

define i64 @PathDepsResult.__field_set_pkg_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathDepsResult.__field_get_pkg_src_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %pkg_src_counts = load i64, ptr %f.ptr, align 8
  ret i64 %pkg_src_counts
}

define i64 @PathDepsResult.__field_set_pkg_src_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathDepsResult.__field_get_pkg_src_flat(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %pkg_src_flat = load i64, ptr %f.ptr, align 8
  ret i64 %pkg_src_flat
}

define i64 @PathDepsResult.__field_set_pkg_src_flat(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @pd_ok(i64 %0) !dbg !2 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %field, align 8
  ret i64 %ok
}

define i64 @pd_error_msg(i64 %0) !dbg !9 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %field, align 8
  ret i64 %error_msg
}

define i64 @pd_pkg_count(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !dbg !14, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !14
  %pkg_names = load i64, ptr %field, align 8, !dbg !14
  %xs = alloca i64, align 8, !dbg !14
  store i64 %pkg_names, ptr %xs, align 8, !dbg !14
    #dbg_declare(ptr %xs, !12, !DIExpression(), !15)
  %tlen = call i64 @__typed_list_len(i64 %pkg_names), !dbg !16
  ret i64 %tlen, !dbg !16
}

declare i64 @__typed_list_len(i64)

define i64 @pd_pkg_name(i64 %0, i64 %1) !dbg !17 {
entry:
  %r = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %r, align 8, !dbg !16
  %i = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %i, align 8, !dbg !16
  %r1 = load i64, ptr %r, align 8, !dbg !20, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !20
  %pkg_names = load i64, ptr %field, align 8, !dbg !20
  %xs = alloca i64, align 8, !dbg !20
  store i64 %pkg_names, ptr %xs, align 8, !dbg !20
    #dbg_declare(ptr %xs, !19, !DIExpression(), !21)
  %i2 = load i64, ptr %i, align 8, !dbg !20, !tbaa !5
  %lt = icmp slt i64 %i2, 0, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %or.l = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !20

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !20, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %pkg_names), !dbg !20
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
  %tget = call i64 @__typed_list_get_8(i64 %pkg_names, i64 %i4), !dbg !23
  ret i64 %tget, !dbg !23
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @pd_pkg_src_count(i64 %0, i64 %1) !dbg !24 {
entry:
  %r = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %r, align 8, !dbg !23
  %i = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %i, align 8, !dbg !23
  %r1 = load i64, ptr %r, align 8, !dbg !27, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  %pkg_src_counts = load i64, ptr %field, align 8, !dbg !27
  %cs = alloca i64, align 8, !dbg !27
  store i64 %pkg_src_counts, ptr %cs, align 8, !dbg !27
    #dbg_declare(ptr %cs, !26, !DIExpression(), !28)
  %i2 = load i64, ptr %i, align 8, !dbg !27, !tbaa !5
  %lt = icmp slt i64 %i2, 0, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %or.l = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !27

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !27, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %pkg_src_counts), !dbg !27
  %ge = icmp sge i64 %i3, %tlen, !dbg !27
  %ge.i64 = zext i1 %ge to i64, !dbg !27
  br label %or.merge, !dbg !27

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !27
  %cond = trunc i64 %or to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !29

else:                                             ; preds = %or.merge
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !30, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %pkg_src_counts, i64 %i4), !dbg !30
  ret i64 %tget, !dbg !30
}

define i64 @pd_pkg_src_at(i64 %0, i64 %1, i64 %2) !dbg !31 {
entry:
  %r = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %r, align 8, !dbg !30
  %pkg_i = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %pkg_i, align 8, !dbg !30
  %src_i = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %src_i, align 8, !dbg !30
  %r1 = load i64, ptr %r, align 8, !dbg !38, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !38
  %pkg_src_counts = load i64, ptr %field, align 8, !dbg !38
  %cs = alloca i64, align 8, !dbg !38
  store i64 %pkg_src_counts, ptr %cs, align 8, !dbg !38
    #dbg_declare(ptr %cs, !33, !DIExpression(), !39)
  %pkg_i2 = load i64, ptr %pkg_i, align 8, !dbg !38, !tbaa !5
  %lt = icmp slt i64 %pkg_i2, 0, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %or.l = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !38

or.rhs:                                           ; preds = %entry
  %pkg_i3 = load i64, ptr %pkg_i, align 8, !dbg !38, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %pkg_src_counts), !dbg !38
  %ge = icmp sge i64 %pkg_i3, %tlen, !dbg !38
  %ge.i64 = zext i1 %ge to i64, !dbg !38
  br label %or.merge, !dbg !38

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !38
  %cond = trunc i64 %or to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !40

else:                                             ; preds = %or.merge
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %base = alloca i64, align 8, !dbg !41
  store i64 0, ptr %base, align 8, !dbg !41, !tbaa !5
    #dbg_declare(ptr %base, !34, !DIExpression(), !42)
  %k = alloca i64, align 8, !dbg !43
  store i64 0, ptr %k, align 8, !dbg !43, !tbaa !5
    #dbg_declare(ptr %k, !35, !DIExpression(), !44)
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %while.body, %merge
  %k4 = load i64, ptr %k, align 8, !dbg !45, !tbaa !5
  %pkg_i5 = load i64, ptr %pkg_i, align 8, !dbg !45, !tbaa !5
  %lt6 = icmp slt i64 %k4, %pkg_i5, !dbg !45
  %lt.i647 = zext i1 %lt6 to i64, !dbg !45
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !45
  br i1 %cond8, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %base9 = load i64, ptr %base, align 8, !dbg !46, !tbaa !5
  %k10 = load i64, ptr %k, align 8, !dbg !46, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %pkg_src_counts, i64 %k10), !dbg !46
  %add = add i64 %base9, %tget, !dbg !46
  store i64 %add, ptr %base, align 8, !dbg !46, !tbaa !5
  %k11 = load i64, ptr %k, align 8, !dbg !47, !tbaa !5
  %add12 = add i64 %k11, 1, !dbg !47
  store i64 %add12, ptr %k, align 8, !dbg !47, !tbaa !5
  br label %while.cond, !dbg !47

while.end:                                        ; preds = %while.cond
  %pkg_i13 = load i64, ptr %pkg_i, align 8, !dbg !48, !tbaa !5
  %tget14 = call i64 @__typed_list_get_8(i64 %pkg_src_counts, i64 %pkg_i13), !dbg !48
  %cnt = alloca i64, align 8, !dbg !48
  store i64 %tget14, ptr %cnt, align 8, !dbg !48
    #dbg_declare(ptr %cnt, !36, !DIExpression(), !49)
  %src_i15 = load i64, ptr %src_i, align 8, !dbg !48, !tbaa !5
  %lt16 = icmp slt i64 %src_i15, 0, !dbg !48
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !48
  %or.l18 = trunc i64 %lt.i6417 to i1, !dbg !48
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !48

or.rhs19:                                         ; preds = %while.end
  %src_i21 = load i64, ptr %src_i, align 8, !dbg !48, !tbaa !5
  %ge22 = icmp sge i64 %src_i21, %tget14, !dbg !48
  %ge.i6423 = zext i1 %ge22 to i64, !dbg !48
  br label %or.merge20, !dbg !48

or.merge20:                                       ; preds = %or.rhs19, %while.end
  %or24 = phi i64 [ 1, %while.end ], [ %ge.i6423, %or.rhs19 ], !dbg !48
  %cond25 = trunc i64 %or24 to i1, !dbg !48
  br i1 %cond25, label %then26, label %else27, !dbg !48

then26:                                           ; preds = %or.merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !50

else27:                                           ; preds = %or.merge20
  br label %merge28, !dbg !50

merge28:                                          ; preds = %else27
  %r29 = load i64, ptr %r, align 8, !dbg !51, !tbaa !5
  %s.ptr30 = inttoptr i64 %r29 to ptr, !dbg !51
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !51
  %pkg_src_flat = load i64, ptr %field31, align 8, !dbg !51
  %fs = alloca i64, align 8, !dbg !51
  store i64 %pkg_src_flat, ptr %fs, align 8, !dbg !51
    #dbg_declare(ptr %fs, !37, !DIExpression(), !52)
  %base32 = load i64, ptr %base, align 8, !dbg !53, !tbaa !5
  %src_i33 = load i64, ptr %src_i, align 8, !dbg !53, !tbaa !5
  %add34 = add i64 %base32, %src_i33, !dbg !53
  %tget35 = call i64 @__typed_list_get_8(i64 %pkg_src_flat, i64 %add34), !dbg !53
  ret i64 %tget35, !dbg !53
}

define internal i64 @pd_concat(i64 %0, i64 %1) !dbg !54 {
entry:
  %a = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %a, align 8, !dbg !53
  %b = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %b, align 8, !dbg !53
  %a1 = load i64, ptr %a, align 8, !dbg !55, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !55, !tbaa !5
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !55
  ret i64 %call, !dbg !55
}

define internal i64 @pd_list_has(i64 %0, i64 %1) !dbg !56 {
entry:
  %xs = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %xs, align 8, !dbg !55
  %v = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %v, align 8, !dbg !55
  %i = alloca i64, align 8, !dbg !59
  store i64 0, ptr %i, align 8, !dbg !59, !tbaa !5
    #dbg_declare(ptr %i, !58, !DIExpression(), !60)
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !61, !tbaa !5
  %xs2 = load i64, ptr %xs, align 8, !dbg !61, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !61
  %lt = icmp slt i64 %i1, %tlen, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !61, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !61, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !61
  %v5 = load i64, ptr %v, align 8, !dbg !61, !tbaa !5
  %streq = call i64 @str_eq(i64 %tget, i64 %v5), !dbg !61
  %cond6 = trunc i64 %streq to i1, !dbg !61
  br i1 %cond6, label %then, label %else, !dbg !61

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !62

then:                                             ; preds = %while.body
  ret i64 1, !dbg !63

else:                                             ; preds = %while.body
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !64, !tbaa !5
  %add = add i64 %i7, 1, !dbg !64
  store i64 %add, ptr %i, align 8, !dbg !64, !tbaa !5
  br label %while.cond, !dbg !64
}

declare i64 @str_eq(i64, i64)

define i64 @pd_resolve_path_deps(i64 %0, i64 %1) !dbg !65 {
entry:
  %project_root = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %project_root, align 8, !dbg !62
  %manifest = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %manifest, align 8, !dbg !62
  %r = alloca i64, align 8, !dbg !93
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 1, ptr %field, align 8, !dbg !93
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !93
  %call = call i64 @List.new(), !dbg !93
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !93
  store i64 %call, ptr %field2, align 8, !dbg !93
  %call3 = call i64 @List.new(), !dbg !93
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !93
  store i64 %call3, ptr %field4, align 8, !dbg !93
  %call5 = call i64 @List.new(), !dbg !93
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !93
  store i64 %call5, ptr %field6, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  store i64 %struct.i64, ptr %r, align 8, !dbg !93, !tbaa !5
    #dbg_declare(ptr %r, !67, !DIExpression(), !94)
  %q_abs = alloca i64, align 8, !dbg !95
  %call7 = call i64 @List.new(), !dbg !95
  store i64 %call7, ptr %q_abs, align 8, !dbg !95, !tbaa !5
    #dbg_declare(ptr %q_abs, !68, !DIExpression(), !96)
  %q_name = alloca i64, align 8, !dbg !97
  %call8 = call i64 @List.new(), !dbg !97
  store i64 %call8, ptr %q_name, align 8, !dbg !97, !tbaa !5
    #dbg_declare(ptr %q_name, !69, !DIExpression(), !98)
  %visited = alloca i64, align 8, !dbg !99
  %call9 = call i64 @List.new(), !dbg !99
  store i64 %call9, ptr %visited, align 8, !dbg !99, !tbaa !5
    #dbg_declare(ptr %visited, !70, !DIExpression(), !100)
  %manifest10 = load i64, ptr %manifest, align 8, !dbg !99, !tbaa !5
  %project_root11 = load i64, ptr %project_root, align 8, !dbg !99, !tbaa !5
  %q_abs12 = load i64, ptr %q_abs, align 8, !dbg !99, !tbaa !5
  %ref = load ptr, ptr %q_abs, align 8, !dbg !99, !tbaa !101
  %q_name13 = load i64, ptr %q_name, align 8, !dbg !99, !tbaa !5
  %ref14 = load ptr, ptr %q_name, align 8, !dbg !99, !tbaa !101
  %call15 = call i64 @pd_enqueue_from_manifest(i64 %manifest10, i64 %project_root11, ptr %ref, ptr %ref14), !dbg !99
  %head = alloca i64, align 8, !dbg !103
  store i64 0, ptr %head, align 8, !dbg !103, !tbaa !5
    #dbg_declare(ptr %head, !71, !DIExpression(), !104)
  %max_iterations = alloca i64, align 8, !dbg !105
  store i64 256, ptr %max_iterations, align 8, !dbg !105
    #dbg_declare(ptr %max_iterations, !72, !DIExpression(), !106)
  %iterations = alloca i64, align 8, !dbg !107
  store i64 0, ptr %iterations, align 8, !dbg !107, !tbaa !5
    #dbg_declare(ptr %iterations, !73, !DIExpression(), !108)
  br label %while.cond, !dbg !109

while.cond:                                       ; preds = %while.end150, %then64, %entry
  %head16 = load i64, ptr %head, align 8, !dbg !109, !tbaa !5
  %q_abs17 = load i64, ptr %q_abs, align 8, !dbg !109, !tbaa !5
  %call18 = call i64 @List.len(i64 %q_abs17), !dbg !109
  %lt = icmp slt i64 %head16, %call18, !dbg !109
  %lt.i64 = zext i1 %lt to i64, !dbg !109
  %cond = trunc i64 %lt.i64 to i1, !dbg !109
  br i1 %cond, label %while.body, label %while.end, !dbg !109

while.body:                                       ; preds = %while.cond
  %iterations19 = load i64, ptr %iterations, align 8, !dbg !109, !tbaa !5
  %ge = icmp sge i64 %iterations19, 256, !dbg !109
  %ge.i64 = zext i1 %ge to i64, !dbg !109
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !109
  br i1 %cond20, label %then, label %else, !dbg !109

while.end:                                        ; preds = %while.cond
  %r218 = load i64, ptr %r, align 8, !dbg !110, !tbaa !5
  ret i64 %r218, !dbg !110

then:                                             ; preds = %while.body
  %r21 = load i64, ptr %r, align 8, !dbg !111, !tbaa !5
  %s.ptr = inttoptr i64 %r21 to ptr, !dbg !111
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !111
  store i64 0, ptr %field22, align 8, !dbg !111
  %r23 = load i64, ptr %r, align 8, !dbg !112, !tbaa !5
  %s.ptr24 = inttoptr i64 %r23 to ptr, !dbg !112
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !112
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !112
  %r26 = load i64, ptr %r, align 8, !dbg !113, !tbaa !5
  ret i64 %r26, !dbg !113

else:                                             ; preds = %while.body
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %iterations27 = load i64, ptr %iterations, align 8, !dbg !114, !tbaa !5
  %add = add i64 %iterations27, 1, !dbg !114
  store i64 %add, ptr %iterations, align 8, !dbg !114, !tbaa !5
  %q_abs28 = load i64, ptr %q_abs, align 8, !dbg !115, !tbaa !5
  %head29 = load i64, ptr %head, align 8, !dbg !115, !tbaa !5
  %idx = call i64 @List.__index(i64 %q_abs28, i64 %head29), !dbg !115
  %raw_path = alloca i64, align 8, !dbg !115
  store i64 %idx, ptr %raw_path, align 8, !dbg !115
    #dbg_declare(ptr %raw_path, !74, !DIExpression(), !116)
  %q_name30 = load i64, ptr %q_name, align 8, !dbg !117, !tbaa !5
  %head31 = load i64, ptr %head, align 8, !dbg !117, !tbaa !5
  %idx32 = call i64 @List.__index(i64 %q_name30, i64 %head31), !dbg !117
  %dep_name = alloca i64, align 8, !dbg !117
  store i64 %idx32, ptr %dep_name, align 8, !dbg !117
    #dbg_declare(ptr %dep_name, !75, !DIExpression(), !118)
  %head33 = load i64, ptr %head, align 8, !dbg !119, !tbaa !5
  %add34 = add i64 %head33, 1, !dbg !119
  store i64 %add34, ptr %head, align 8, !dbg !119, !tbaa !5
  %call35 = call i64 @fs_dir_exists(i64 %idx), !dbg !119
  %not.cmp = icmp eq i64 %call35, 0, !dbg !119
  %not = zext i1 %not.cmp to i64, !dbg !119
  %cond36 = trunc i64 %not to i1, !dbg !119
  br i1 %cond36, label %then37, label %else38, !dbg !119

then37:                                           ; preds = %merge
  %r40 = load i64, ptr %r, align 8, !dbg !120, !tbaa !5
  %s.ptr41 = inttoptr i64 %r40 to ptr, !dbg !120
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !120
  store i64 0, ptr %field42, align 8, !dbg !120
  %call43 = call i64 @pd_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %idx), !dbg !121
  %call44 = call i64 @pd_concat(i64 %idx32, i64 %call43), !dbg !121
  %call45 = call i64 @pd_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call44), !dbg !121
  %r46 = load i64, ptr %r, align 8, !dbg !121, !tbaa !5
  %s.ptr47 = inttoptr i64 %r46 to ptr, !dbg !121
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !121
  store i64 %call45, ptr %field48, align 8, !dbg !121
  %r49 = load i64, ptr %r, align 8, !dbg !122, !tbaa !5
  ret i64 %r49, !dbg !122

else38:                                           ; preds = %merge
  br label %merge39, !dbg !122

merge39:                                          ; preds = %else38
  %abs_path = alloca i64, align 8, !dbg !123
  store i64 %idx, ptr %abs_path, align 8, !dbg !123, !tbaa !5
    #dbg_declare(ptr %abs_path, !76, !DIExpression(), !124)
  %call50 = call i64 @fs_canonicalize(i64 %idx), !dbg !125
  %cr = alloca i64, align 8, !dbg !125
  store i64 %call50, ptr %cr, align 8, !dbg !125
    #dbg_declare(ptr %cr, !77, !DIExpression(), !126)
  %s.ptr51 = inttoptr i64 %call50 to ptr, !dbg !125
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !125
  %ok = load i64, ptr %field52, align 8, !dbg !125
  %cond53 = trunc i64 %ok to i1, !dbg !125
  br i1 %cond53, label %then54, label %else55, !dbg !125

then54:                                           ; preds = %merge39
  %s.ptr57 = inttoptr i64 %call50 to ptr, !dbg !127
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !127
  %path = load i64, ptr %field58, align 8, !dbg !127
  store i64 %path, ptr %abs_path, align 8, !dbg !127, !tbaa !5
  br label %merge56, !dbg !127

else55:                                           ; preds = %merge39
  br label %merge56, !dbg !127

merge56:                                          ; preds = %else55, %then54
  %ifval = phi i64 [ %path, %then54 ], [ 0, %else55 ], !dbg !127
  %visited59 = load i64, ptr %visited, align 8, !dbg !127, !tbaa !5
  %ref60 = load ptr, ptr %visited, align 8, !dbg !127, !tbaa !101
  %abs_path61 = load i64, ptr %abs_path, align 8, !dbg !127, !tbaa !5
  %call62 = call i64 @pd_list_has(ptr %ref60, i64 %abs_path61), !dbg !127
  %cond63 = trunc i64 %call62 to i1, !dbg !127
  br i1 %cond63, label %then64, label %else65, !dbg !127

then64:                                           ; preds = %merge56
  br label %while.cond, !dbg !128

else65:                                           ; preds = %merge56
  br label %merge66, !dbg !128

merge66:                                          ; preds = %else65, %post.cont
  %ifval67 = phi i64 [ 0, %post.cont ], [ 0, %else65 ], !dbg !128
  %visited68 = load i64, ptr %visited, align 8, !dbg !128, !tbaa !5
  %abs_path69 = load i64, ptr %abs_path, align 8, !dbg !128, !tbaa !5
  %call70 = call i64 @List.push(i64 %visited68, i64 %abs_path69), !dbg !128
  %dep_module_path = alloca i64, align 8, !dbg !129
  store i64 %idx32, ptr %dep_module_path, align 8, !dbg !129, !tbaa !5
    #dbg_declare(ptr %dep_module_path, !78, !DIExpression(), !130)
  %abs_path71 = load i64, ptr %abs_path, align 8, !dbg !131, !tbaa !5
  %call72 = call i64 @fs_path_join(i64 %abs_path71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !131
  %dep_manifest_path = alloca i64, align 8, !dbg !131
  store i64 %call72, ptr %dep_manifest_path, align 8, !dbg !131
    #dbg_declare(ptr %dep_manifest_path, !79, !DIExpression(), !132)
  %call73 = call i64 @read_manifest_from_path(i64 %call72), !dbg !133
  %dm = alloca i64, align 8, !dbg !133
  store i64 %call73, ptr %dm, align 8, !dbg !133
    #dbg_declare(ptr %dm, !80, !DIExpression(), !134)
  %call74 = call i64 @manifest_parse_ok(i64 %call73), !dbg !133
  %cond75 = trunc i64 %call74 to i1, !dbg !133
  br i1 %cond75, label %then76, label %else77, !dbg !133

post.cont:                                        ; No predecessors!
  br label %merge66, !dbg !128

then76:                                           ; preds = %merge66
  %call79 = call i64 @manifest_parse_module_path(i64 %call73), !dbg !135
  %mp = alloca i64, align 8, !dbg !135
  store i64 %call79, ptr %mp, align 8, !dbg !135
    #dbg_declare(ptr %mp, !81, !DIExpression(), !136)
  %streq = call i64 @str_eq(i64 %call79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !135
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !135
  %strne = zext i1 %strne.cmp to i64, !dbg !135
  %cond80 = trunc i64 %strne to i1, !dbg !135
  br i1 %cond80, label %then81, label %else82, !dbg !135

else77:                                           ; preds = %merge66
  br label %merge78, !dbg !137

merge78:                                          ; preds = %else77, %merge83
  %ifval91 = phi i64 [ %call90, %merge83 ], [ 0, %else77 ], !dbg !137
  %dep_src_root = alloca i64, align 8, !dbg !138
  %abs_path92 = load i64, ptr %abs_path, align 8, !dbg !138, !tbaa !5
  %call93 = call i64 @fs_path_join(i64 %abs_path92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !138
  store i64 %call93, ptr %dep_src_root, align 8, !dbg !138, !tbaa !5
    #dbg_declare(ptr %dep_src_root, !82, !DIExpression(), !139)
  %dep_src_root94 = load i64, ptr %dep_src_root, align 8, !dbg !138, !tbaa !5
  %call95 = call i64 @fs_dir_exists(i64 %dep_src_root94), !dbg !138
  %not.cmp96 = icmp eq i64 %call95, 0, !dbg !138
  %not97 = zext i1 %not.cmp96 to i64, !dbg !138
  %cond98 = trunc i64 %not97 to i1, !dbg !138
  br i1 %cond98, label %then99, label %else100, !dbg !138

then81:                                           ; preds = %then76
  store i64 %call79, ptr %dep_module_path, align 8, !dbg !137, !tbaa !5
  br label %merge83, !dbg !137

else82:                                           ; preds = %then76
  br label %merge83, !dbg !137

merge83:                                          ; preds = %else82, %then81
  %ifval84 = phi i64 [ %call79, %then81 ], [ 0, %else82 ], !dbg !137
  %abs_path85 = load i64, ptr %abs_path, align 8, !dbg !137, !tbaa !5
  %q_abs86 = load i64, ptr %q_abs, align 8, !dbg !137, !tbaa !5
  %ref87 = load ptr, ptr %q_abs, align 8, !dbg !137, !tbaa !101
  %q_name88 = load i64, ptr %q_name, align 8, !dbg !137, !tbaa !5
  %ref89 = load ptr, ptr %q_name, align 8, !dbg !137, !tbaa !101
  %call90 = call i64 @pd_enqueue_from_manifest(i64 %call73, i64 %abs_path85, ptr %ref87, ptr %ref89), !dbg !137
  br label %merge78, !dbg !137

then99:                                           ; preds = %merge78
  %abs_path102 = load i64, ptr %abs_path, align 8, !dbg !140, !tbaa !5
  store i64 %abs_path102, ptr %dep_src_root, align 8, !dbg !140, !tbaa !5
  br label %merge101, !dbg !140

else100:                                          ; preds = %merge78
  br label %merge101, !dbg !140

merge101:                                         ; preds = %else100, %then99
  %ifval103 = phi i64 [ %abs_path102, %then99 ], [ 0, %else100 ], !dbg !140
  %dep_pkg_names = alloca i64, align 8, !dbg !141
  %call104 = call i64 @List.new(), !dbg !141
  store i64 %call104, ptr %dep_pkg_names, align 8, !dbg !141, !tbaa !5
    #dbg_declare(ptr %dep_pkg_names, !83, !DIExpression(), !142)
  %dep_pkg_src_counts = alloca i64, align 8, !dbg !143
  %call105 = call i64 @List.new(), !dbg !143
  store i64 %call105, ptr %dep_pkg_src_counts, align 8, !dbg !143, !tbaa !5
    #dbg_declare(ptr %dep_pkg_src_counts, !84, !DIExpression(), !144)
  %dep_pkg_src_flat = alloca i64, align 8, !dbg !145
  %call106 = call i64 @List.new(), !dbg !145
  store i64 %call106, ptr %dep_pkg_src_flat, align 8, !dbg !145, !tbaa !5
    #dbg_declare(ptr %dep_pkg_src_flat, !85, !DIExpression(), !146)
  %dep_src_root107 = load i64, ptr %dep_src_root, align 8, !dbg !145, !tbaa !5
  %dep_module_path108 = load i64, ptr %dep_module_path, align 8, !dbg !145, !tbaa !5
  %dep_pkg_names109 = load i64, ptr %dep_pkg_names, align 8, !dbg !145, !tbaa !5
  %ref110 = load ptr, ptr %dep_pkg_names, align 8, !dbg !145, !tbaa !101
  %dep_pkg_src_counts111 = load i64, ptr %dep_pkg_src_counts, align 8, !dbg !145, !tbaa !5
  %ref112 = load ptr, ptr %dep_pkg_src_counts, align 8, !dbg !145, !tbaa !101
  %dep_pkg_src_flat113 = load i64, ptr %dep_pkg_src_flat, align 8, !dbg !145, !tbaa !5
  %ref114 = load ptr, ptr %dep_pkg_src_flat, align 8, !dbg !145, !tbaa !101
  %call115 = call i64 @collect_packages(i64 %dep_src_root107, i64 %dep_module_path108, ptr %ref110, ptr %ref112, ptr %ref114), !dbg !145
  %not.cmp116 = icmp eq i64 %call115, 0, !dbg !145
  %not117 = zext i1 %not.cmp116 to i64, !dbg !145
  %cond118 = trunc i64 %not117 to i1, !dbg !145
  br i1 %cond118, label %then119, label %else120, !dbg !145

then119:                                          ; preds = %merge101
  %r122 = load i64, ptr %r, align 8, !dbg !147, !tbaa !5
  %s.ptr123 = inttoptr i64 %r122 to ptr, !dbg !147
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 0, !dbg !147
  store i64 0, ptr %field124, align 8, !dbg !147
  %dep_src_root125 = load i64, ptr %dep_src_root, align 8, !dbg !148, !tbaa !5
  %call126 = call i64 @pd_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %dep_src_root125), !dbg !148
  %call127 = call i64 @pd_concat(i64 %idx32, i64 %call126), !dbg !148
  %call128 = call i64 @pd_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call127), !dbg !148
  %r129 = load i64, ptr %r, align 8, !dbg !148, !tbaa !5
  %s.ptr130 = inttoptr i64 %r129 to ptr, !dbg !148
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 1, !dbg !148
  store i64 %call128, ptr %field131, align 8, !dbg !148
  %r132 = load i64, ptr %r, align 8, !dbg !149, !tbaa !5
  ret i64 %r132, !dbg !149

else120:                                          ; preds = %merge101
  br label %merge121, !dbg !149

merge121:                                         ; preds = %else120
  %dep_pkg_names133 = load i64, ptr %dep_pkg_names, align 8, !dbg !149, !tbaa !5
  %call134 = call i64 @List.len(i64 %dep_pkg_names133), !dbg !149
  %eq = icmp eq i64 %call134, 0, !dbg !149
  %eq.i64 = zext i1 %eq to i64, !dbg !149
  %cond135 = trunc i64 %eq.i64 to i1, !dbg !149
  br i1 %cond135, label %then136, label %else137, !dbg !149

then136:                                          ; preds = %merge121
  %r139 = load i64, ptr %r, align 8, !dbg !150, !tbaa !5
  %s.ptr140 = inttoptr i64 %r139 to ptr, !dbg !150
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 0, !dbg !150
  store i64 0, ptr %field141, align 8, !dbg !150
  %call142 = call i64 @pd_concat(i64 %idx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !151
  %call143 = call i64 @pd_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call142), !dbg !151
  %r144 = load i64, ptr %r, align 8, !dbg !151, !tbaa !5
  %s.ptr145 = inttoptr i64 %r144 to ptr, !dbg !151
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 1, !dbg !151
  store i64 %call143, ptr %field146, align 8, !dbg !151
  %r147 = load i64, ptr %r, align 8, !dbg !152, !tbaa !5
  ret i64 %r147, !dbg !152

else137:                                          ; preds = %merge121
  br label %merge138, !dbg !152

merge138:                                         ; preds = %else137
  %j = alloca i64, align 8, !dbg !153
  store i64 0, ptr %j, align 8, !dbg !153, !tbaa !5
    #dbg_declare(ptr %j, !86, !DIExpression(), !154)
  br label %while.cond148, !dbg !155

while.cond148:                                    ; preds = %merge169, %merge138
  %j151 = load i64, ptr %j, align 8, !dbg !155, !tbaa !5
  %dep_pkg_names152 = load i64, ptr %dep_pkg_names, align 8, !dbg !155, !tbaa !5
  %call153 = call i64 @List.len(i64 %dep_pkg_names152), !dbg !155
  %lt154 = icmp slt i64 %j151, %call153, !dbg !155
  %lt.i64155 = zext i1 %lt154 to i64, !dbg !155
  %cond156 = trunc i64 %lt.i64155 to i1, !dbg !155
  br i1 %cond156, label %while.body149, label %while.end150, !dbg !155

while.body149:                                    ; preds = %while.cond148
  %dep_pkg_names157 = load i64, ptr %dep_pkg_names, align 8, !dbg !156, !tbaa !5
  %j158 = load i64, ptr %j, align 8, !dbg !156, !tbaa !5
  %idx159 = call i64 @List.__index(i64 %dep_pkg_names157, i64 %j158), !dbg !156
  %pn = alloca i64, align 8, !dbg !156
  store i64 %idx159, ptr %pn, align 8, !dbg !156
    #dbg_declare(ptr %pn, !87, !DIExpression(), !157)
  %r160 = load i64, ptr %r, align 8, !dbg !156, !tbaa !5
  %s.ptr161 = inttoptr i64 %r160 to ptr, !dbg !156
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 2, !dbg !156
  %pkg_names = load i64, ptr %field162, align 8, !dbg !156
  %call163 = call i64 @pd_list_has(i64 %pkg_names, i64 %idx159), !dbg !156
  %not.cmp164 = icmp eq i64 %call163, 0, !dbg !156
  %not165 = zext i1 %not.cmp164 to i64, !dbg !156
  %cond166 = trunc i64 %not165 to i1, !dbg !156
  br i1 %cond166, label %then167, label %else168, !dbg !156

while.end150:                                     ; preds = %while.cond148
  br label %while.cond, !dbg !158

then167:                                          ; preds = %while.body149
  %r170 = load i64, ptr %r, align 8, !dbg !156, !tbaa !5
  %s.ptr171 = inttoptr i64 %r170 to ptr, !dbg !156
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 2, !dbg !156
  %pkg_names173 = load i64, ptr %field172, align 8, !dbg !156
  %call174 = call i64 @List.push(i64 %pkg_names173, i64 %idx159), !dbg !156
  %dep_pkg_src_counts175 = load i64, ptr %dep_pkg_src_counts, align 8, !dbg !159, !tbaa !5
  %j176 = load i64, ptr %j, align 8, !dbg !159, !tbaa !5
  %idx177 = call i64 @List.__index(i64 %dep_pkg_src_counts175, i64 %j176), !dbg !159
  %sc = alloca i64, align 8, !dbg !159
  store i64 %idx177, ptr %sc, align 8, !dbg !159
    #dbg_declare(ptr %sc, !88, !DIExpression(), !160)
  %r178 = load i64, ptr %r, align 8, !dbg !159, !tbaa !5
  %s.ptr179 = inttoptr i64 %r178 to ptr, !dbg !159
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 3, !dbg !159
  %pkg_src_counts = load i64, ptr %field180, align 8, !dbg !159
  %call181 = call i64 @List.push(i64 %pkg_src_counts, i64 %idx177), !dbg !159
  %dep_base = alloca i64, align 8, !dbg !161
  store i64 0, ptr %dep_base, align 8, !dbg !161, !tbaa !5
    #dbg_declare(ptr %dep_base, !89, !DIExpression(), !162)
  %db = alloca i64, align 8, !dbg !163
  store i64 0, ptr %db, align 8, !dbg !163, !tbaa !5
    #dbg_declare(ptr %db, !90, !DIExpression(), !164)
  br label %while.cond182, !dbg !165

else168:                                          ; preds = %while.body149
  br label %merge169, !dbg !166

merge169:                                         ; preds = %else168, %while.end199
  %ifval215 = phi i64 [ 0, %while.end199 ], [ 0, %else168 ], !dbg !166
  %j216 = load i64, ptr %j, align 8, !dbg !158, !tbaa !5
  %add217 = add i64 %j216, 1, !dbg !158
  store i64 %add217, ptr %j, align 8, !dbg !158, !tbaa !5
  br label %while.cond148, !dbg !158

while.cond182:                                    ; preds = %while.body183, %then167
  %db185 = load i64, ptr %db, align 8, !dbg !165, !tbaa !5
  %j186 = load i64, ptr %j, align 8, !dbg !165, !tbaa !5
  %lt187 = icmp slt i64 %db185, %j186, !dbg !165
  %lt.i64188 = zext i1 %lt187 to i64, !dbg !165
  %cond189 = trunc i64 %lt.i64188 to i1, !dbg !165
  br i1 %cond189, label %while.body183, label %while.end184, !dbg !165

while.body183:                                    ; preds = %while.cond182
  %dep_base190 = load i64, ptr %dep_base, align 8, !dbg !167, !tbaa !5
  %dep_pkg_src_counts191 = load i64, ptr %dep_pkg_src_counts, align 8, !dbg !167, !tbaa !5
  %db192 = load i64, ptr %db, align 8, !dbg !167, !tbaa !5
  %idx193 = call i64 @List.__index(i64 %dep_pkg_src_counts191, i64 %db192), !dbg !167
  %add194 = add i64 %dep_base190, %idx193, !dbg !167
  store i64 %add194, ptr %dep_base, align 8, !dbg !167, !tbaa !5
  %db195 = load i64, ptr %db, align 8, !dbg !168, !tbaa !5
  %add196 = add i64 %db195, 1, !dbg !168
  store i64 %add196, ptr %db, align 8, !dbg !168, !tbaa !5
  br label %while.cond182, !dbg !168

while.end184:                                     ; preds = %while.cond182
  %s = alloca i64, align 8, !dbg !169
  store i64 0, ptr %s, align 8, !dbg !169, !tbaa !5
    #dbg_declare(ptr %s, !91, !DIExpression(), !170)
  br label %while.cond197, !dbg !171

while.cond197:                                    ; preds = %while.body198, %while.end184
  %s200 = load i64, ptr %s, align 8, !dbg !171, !tbaa !5
  %lt201 = icmp slt i64 %s200, %idx177, !dbg !171
  %lt.i64202 = zext i1 %lt201 to i64, !dbg !171
  %cond203 = trunc i64 %lt.i64202 to i1, !dbg !171
  br i1 %cond203, label %while.body198, label %while.end199, !dbg !171

while.body198:                                    ; preds = %while.cond197
  %dep_pkg_src_flat204 = load i64, ptr %dep_pkg_src_flat, align 8, !dbg !172, !tbaa !5
  %dep_base205 = load i64, ptr %dep_base, align 8, !dbg !172, !tbaa !5
  %s206 = load i64, ptr %s, align 8, !dbg !172, !tbaa !5
  %add207 = add i64 %dep_base205, %s206, !dbg !172
  %idx208 = call i64 @List.__index(i64 %dep_pkg_src_flat204, i64 %add207), !dbg !172
  %sp = alloca i64, align 8, !dbg !172
  store i64 %idx208, ptr %sp, align 8, !dbg !172
    #dbg_declare(ptr %sp, !92, !DIExpression(), !173)
  %r209 = load i64, ptr %r, align 8, !dbg !172, !tbaa !5
  %s.ptr210 = inttoptr i64 %r209 to ptr, !dbg !172
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 4, !dbg !172
  %pkg_src_flat = load i64, ptr %field211, align 8, !dbg !172
  %call212 = call i64 @List.push(i64 %pkg_src_flat, i64 %idx208), !dbg !172
  %s213 = load i64, ptr %s, align 8, !dbg !166, !tbaa !5
  %add214 = add i64 %s213, 1, !dbg !166
  store i64 %add214, ptr %s, align 8, !dbg !166, !tbaa !5
  br label %while.cond197, !dbg !166

while.end199:                                     ; preds = %while.cond197
  br label %merge169, !dbg !166
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal i64 @pd_enqueue_from_manifest(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !174 {
entry:
  %manifest = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %manifest, align 8, !dbg !110
  %resolve_from = alloca i64, align 8, !dbg !110
  store i64 %1, ptr %resolve_from, align 8, !dbg !110
  %q_abs = alloca i64, align 8, !dbg !110
  store i64 %2, ptr %q_abs, align 8, !dbg !110
  %q_name = alloca i64, align 8, !dbg !110
  store i64 %3, ptr %q_name, align 8, !dbg !110
  %manifest1 = load i64, ptr %manifest, align 8, !dbg !182, !tbaa !5
  %call = call i64 @manifest_parse_dep_count(i64 %manifest1), !dbg !182
  %dep_count = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %dep_count, align 8, !dbg !182
    #dbg_declare(ptr %dep_count, !176, !DIExpression(), !183)
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184, !tbaa !5
    #dbg_declare(ptr %i, !177, !DIExpression(), !185)
  br label %while.cond, !dbg !186

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !186, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %manifest3 = load i64, ptr %manifest, align 8, !dbg !187, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !187, !tbaa !5
  %call5 = call i64 @manifest_parse_dep_kind(i64 %manifest3, i64 %i4), !dbg !187
  %dep_kind = alloca i64, align 8, !dbg !187
  store i64 %call5, ptr %dep_kind, align 8, !dbg !187
    #dbg_declare(ptr %dep_kind, !178, !DIExpression(), !188)
  %eq = icmp eq i64 %call5, 0, !dbg !187
  %eq.i64 = zext i1 %eq to i64, !dbg !187
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !187
  br i1 %cond6, label %then, label %else, !dbg !187

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !189

then:                                             ; preds = %while.body
  %manifest7 = load i64, ptr %manifest, align 8, !dbg !190, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !190, !tbaa !5
  %call9 = call i64 @manifest_parse_dep_path(i64 %manifest7, i64 %i8), !dbg !190
  %dep_path = alloca i64, align 8, !dbg !190
  store i64 %call9, ptr %dep_path, align 8, !dbg !190
    #dbg_declare(ptr %dep_path, !179, !DIExpression(), !191)
  %streq = call i64 @str_eq(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !190
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !190
  %strne = zext i1 %strne.cmp to i64, !dbg !190
  %cond10 = trunc i64 %strne to i1, !dbg !190
  br i1 %cond10, label %then11, label %else12, !dbg !190

else:                                             ; preds = %while.body
  br label %merge, !dbg !192

merge:                                            ; preds = %else, %merge13
  %ifval28 = phi i64 [ %ifval27, %merge13 ], [ 0, %else ], !dbg !192
  %i29 = load i64, ptr %i, align 8, !dbg !189, !tbaa !5
  %add = add i64 %i29, 1, !dbg !189
  store i64 %add, ptr %i, align 8, !dbg !189, !tbaa !5
  br label %while.cond, !dbg !189

then11:                                           ; preds = %then
  %manifest14 = load i64, ptr %manifest, align 8, !dbg !193, !tbaa !5
  %i15 = load i64, ptr %i, align 8, !dbg !193, !tbaa !5
  %call16 = call i64 @manifest_parse_dep_name(i64 %manifest14, i64 %i15), !dbg !193
  %dep_name = alloca i64, align 8, !dbg !193
  store i64 %call16, ptr %dep_name, align 8, !dbg !193
    #dbg_declare(ptr %dep_name, !180, !DIExpression(), !194)
  %abs_path = alloca i64, align 8, !dbg !195
  store i64 %call9, ptr %abs_path, align 8, !dbg !195, !tbaa !5
    #dbg_declare(ptr %abs_path, !181, !DIExpression(), !196)
  %call17 = call i64 @fs_path_is_absolute(i64 %call9), !dbg !195
  %not.cmp = icmp eq i64 %call17, 0, !dbg !195
  %not = zext i1 %not.cmp to i64, !dbg !195
  %cond18 = trunc i64 %not to i1, !dbg !195
  br i1 %cond18, label %then19, label %else20, !dbg !195

else12:                                           ; preds = %then
  br label %merge13, !dbg !192

merge13:                                          ; preds = %else12, %merge21
  %ifval27 = phi i64 [ %5, %merge21 ], [ 0, %else12 ], !dbg !192
  br label %merge, !dbg !192

then19:                                           ; preds = %then11
  %resolve_from22 = load i64, ptr %resolve_from, align 8, !dbg !192, !tbaa !5
  %call23 = call i64 @fs_path_join(i64 %resolve_from22, i64 %call9), !dbg !192
  store i64 %call23, ptr %abs_path, align 8, !dbg !192, !tbaa !5
  br label %merge21, !dbg !192

else20:                                           ; preds = %then11
  br label %merge21, !dbg !192

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ %call23, %then19 ], [ 0, %else20 ], !dbg !192
  %q_abs24 = load i64, ptr %q_abs, align 8, !dbg !192, !tbaa !5
  %abs_path25 = load i64, ptr %abs_path, align 8, !dbg !192, !tbaa !5
  %4 = call i64 @__typed_list_push_8(i64 %q_abs24, i64 %abs_path25), !dbg !192
  %q_name26 = load i64, ptr %q_name, align 8, !dbg !192, !tbaa !5
  %5 = call i64 @__typed_list_push_8(i64 %q_name26, i64 %call16), !dbg !192
  br label %merge13, !dbg !192
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @__typed_list_push_8(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_path_deps.vl", directory: ".")
!2 = distinct !DISubprogram(name: "pd_ok", linkageName: "pd_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = distinct !DISubprogram(name: "pd_error_msg", linkageName: "pd_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = distinct !DISubprogram(name: "pd_pkg_count", linkageName: "pd_pkg_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "xs", scope: !10, file: !1, line: 57, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 57, column: 5, scope: !10)
!15 = !DILocation(line: 57, scope: !10)
!16 = !DILocation(line: 58, column: 5, scope: !10)
!17 = distinct !DISubprogram(name: "pd_pkg_name", linkageName: "pd_pkg_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19}
!19 = !DILocalVariable(name: "xs", scope: !17, file: !1, line: 62, type: !13)
!20 = !DILocation(line: 62, column: 5, scope: !17)
!21 = !DILocation(line: 62, scope: !17)
!22 = !DILocation(line: 63, column: 33, scope: !17)
!23 = !DILocation(line: 64, column: 5, scope: !17)
!24 = distinct !DISubprogram(name: "pd_pkg_src_count", linkageName: "pd_pkg_src_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "cs", scope: !24, file: !1, line: 68, type: !13)
!27 = !DILocation(line: 68, column: 5, scope: !24)
!28 = !DILocation(line: 68, scope: !24)
!29 = !DILocation(line: 69, column: 33, scope: !24)
!30 = !DILocation(line: 70, column: 5, scope: !24)
!31 = distinct !DISubprogram(name: "pd_pkg_src_at", linkageName: "pd_pkg_src_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34, !35, !36, !37}
!33 = !DILocalVariable(name: "cs", scope: !31, file: !1, line: 74, type: !13)
!34 = !DILocalVariable(name: "base", scope: !31, file: !1, line: 76, type: !13)
!35 = !DILocalVariable(name: "k", scope: !31, file: !1, line: 77, type: !13)
!36 = !DILocalVariable(name: "cnt", scope: !31, file: !1, line: 82, type: !13)
!37 = !DILocalVariable(name: "fs", scope: !31, file: !1, line: 84, type: !13)
!38 = !DILocation(line: 74, column: 5, scope: !31)
!39 = !DILocation(line: 74, scope: !31)
!40 = !DILocation(line: 75, column: 41, scope: !31)
!41 = !DILocation(line: 76, column: 5, scope: !31)
!42 = !DILocation(line: 76, scope: !31)
!43 = !DILocation(line: 77, column: 5, scope: !31)
!44 = !DILocation(line: 77, scope: !31)
!45 = !DILocation(line: 78, column: 5, scope: !31)
!46 = !DILocation(line: 79, column: 14, scope: !31)
!47 = !DILocation(line: 80, column: 11, scope: !31)
!48 = !DILocation(line: 82, column: 5, scope: !31)
!49 = !DILocation(line: 82, scope: !31)
!50 = !DILocation(line: 83, column: 36, scope: !31)
!51 = !DILocation(line: 84, column: 5, scope: !31)
!52 = !DILocation(line: 84, scope: !31)
!53 = !DILocation(line: 85, column: 5, scope: !31)
!54 = distinct !DISubprogram(name: "pd_concat", linkageName: "pd_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 88, column: 45, scope: !54)
!56 = distinct !DISubprogram(name: "pd_list_has", linkageName: "pd_list_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58}
!58 = !DILocalVariable(name: "i", scope: !56, file: !1, line: 91, type: !13)
!59 = !DILocation(line: 91, column: 5, scope: !56)
!60 = !DILocation(line: 91, scope: !56)
!61 = !DILocation(line: 92, column: 5, scope: !56)
!62 = !DILocation(line: 96, column: 5, scope: !56)
!63 = !DILocation(line: 93, column: 25, scope: !56)
!64 = !DILocation(line: 94, column: 11, scope: !56)
!65 = distinct !DISubprogram(name: "pd_resolve_path_deps", linkageName: "pd_resolve_path_deps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92}
!67 = !DILocalVariable(name: "r", scope: !65, file: !1, line: 119, type: !13)
!68 = !DILocalVariable(name: "q_abs", scope: !65, file: !1, line: 128, type: !13)
!69 = !DILocalVariable(name: "q_name", scope: !65, file: !1, line: 129, type: !13)
!70 = !DILocalVariable(name: "visited", scope: !65, file: !1, line: 130, type: !13)
!71 = !DILocalVariable(name: "head", scope: !65, file: !1, line: 136, type: !13)
!72 = !DILocalVariable(name: "max_iterations", scope: !65, file: !1, line: 137, type: !13)
!73 = !DILocalVariable(name: "iterations", scope: !65, file: !1, line: 138, type: !13)
!74 = !DILocalVariable(name: "raw_path", scope: !65, file: !1, line: 147, type: !13)
!75 = !DILocalVariable(name: "dep_name", scope: !65, file: !1, line: 148, type: !13)
!76 = !DILocalVariable(name: "abs_path", scope: !65, file: !1, line: 159, type: !13)
!77 = !DILocalVariable(name: "cr", scope: !65, file: !1, line: 160, type: !13)
!78 = !DILocalVariable(name: "dep_module_path", scope: !65, file: !1, line: 168, type: !13)
!79 = !DILocalVariable(name: "dep_manifest_path", scope: !65, file: !1, line: 169, type: !13)
!80 = !DILocalVariable(name: "dm", scope: !65, file: !1, line: 170, type: !13)
!81 = !DILocalVariable(name: "mp", scope: !65, file: !1, line: 172, type: !13)
!82 = !DILocalVariable(name: "dep_src_root", scope: !65, file: !1, line: 179, type: !13)
!83 = !DILocalVariable(name: "dep_pkg_names", scope: !65, file: !1, line: 183, type: !13)
!84 = !DILocalVariable(name: "dep_pkg_src_counts", scope: !65, file: !1, line: 184, type: !13)
!85 = !DILocalVariable(name: "dep_pkg_src_flat", scope: !65, file: !1, line: 185, type: !13)
!86 = !DILocalVariable(name: "j", scope: !65, file: !1, line: 199, type: !13)
!87 = !DILocalVariable(name: "pn", scope: !65, file: !1, line: 201, type: !13)
!88 = !DILocalVariable(name: "sc", scope: !65, file: !1, line: 204, type: !13)
!89 = !DILocalVariable(name: "dep_base", scope: !65, file: !1, line: 206, type: !13)
!90 = !DILocalVariable(name: "db", scope: !65, file: !1, line: 207, type: !13)
!91 = !DILocalVariable(name: "s", scope: !65, file: !1, line: 212, type: !13)
!92 = !DILocalVariable(name: "sp", scope: !65, file: !1, line: 214, type: !13)
!93 = !DILocation(line: 119, column: 5, scope: !65)
!94 = !DILocation(line: 119, scope: !65)
!95 = !DILocation(line: 128, column: 5, scope: !65)
!96 = !DILocation(line: 128, scope: !65)
!97 = !DILocation(line: 129, column: 5, scope: !65)
!98 = !DILocation(line: 129, scope: !65)
!99 = !DILocation(line: 130, column: 5, scope: !65)
!100 = !DILocation(line: 130, scope: !65)
!101 = !{!102, !102, i64 0}
!102 = !{!"vela_ptr", !7, i64 0}
!103 = !DILocation(line: 136, column: 5, scope: !65)
!104 = !DILocation(line: 136, scope: !65)
!105 = !DILocation(line: 137, column: 5, scope: !65)
!106 = !DILocation(line: 137, scope: !65)
!107 = !DILocation(line: 138, column: 5, scope: !65)
!108 = !DILocation(line: 138, scope: !65)
!109 = !DILocation(line: 139, column: 5, scope: !65)
!110 = !DILocation(line: 223, column: 5, scope: !65)
!111 = !DILocation(line: 141, column: 18, scope: !65)
!112 = !DILocation(line: 142, column: 25, scope: !65)
!113 = !DILocation(line: 143, column: 13, scope: !65)
!114 = !DILocation(line: 145, column: 20, scope: !65)
!115 = !DILocation(line: 147, column: 9, scope: !65)
!116 = !DILocation(line: 147, scope: !65)
!117 = !DILocation(line: 148, column: 9, scope: !65)
!118 = !DILocation(line: 148, scope: !65)
!119 = !DILocation(line: 149, column: 14, scope: !65)
!120 = !DILocation(line: 153, column: 18, scope: !65)
!121 = !DILocation(line: 154, column: 25, scope: !65)
!122 = !DILocation(line: 155, column: 13, scope: !65)
!123 = !DILocation(line: 159, column: 9, scope: !65)
!124 = !DILocation(line: 159, scope: !65)
!125 = !DILocation(line: 160, column: 9, scope: !65)
!126 = !DILocation(line: 160, scope: !65)
!127 = !DILocation(line: 161, column: 29, scope: !65)
!128 = !DILocation(line: 164, column: 46, scope: !65)
!129 = !DILocation(line: 168, column: 9, scope: !65)
!130 = !DILocation(line: 168, scope: !65)
!131 = !DILocation(line: 169, column: 9, scope: !65)
!132 = !DILocation(line: 169, scope: !65)
!133 = !DILocation(line: 170, column: 9, scope: !65)
!134 = !DILocation(line: 170, scope: !65)
!135 = !DILocation(line: 172, column: 13, scope: !65)
!136 = !DILocation(line: 172, scope: !65)
!137 = !DILocation(line: 173, column: 43, scope: !65)
!138 = !DILocation(line: 179, column: 9, scope: !65)
!139 = !DILocation(line: 179, scope: !65)
!140 = !DILocation(line: 180, column: 59, scope: !65)
!141 = !DILocation(line: 183, column: 9, scope: !65)
!142 = !DILocation(line: 183, scope: !65)
!143 = !DILocation(line: 184, column: 9, scope: !65)
!144 = !DILocation(line: 184, scope: !65)
!145 = !DILocation(line: 185, column: 9, scope: !65)
!146 = !DILocation(line: 185, scope: !65)
!147 = !DILocation(line: 187, column: 18, scope: !65)
!148 = !DILocation(line: 188, column: 25, scope: !65)
!149 = !DILocation(line: 189, column: 13, scope: !65)
!150 = !DILocation(line: 193, column: 18, scope: !65)
!151 = !DILocation(line: 194, column: 25, scope: !65)
!152 = !DILocation(line: 195, column: 13, scope: !65)
!153 = !DILocation(line: 199, column: 9, scope: !65)
!154 = !DILocation(line: 199, scope: !65)
!155 = !DILocation(line: 200, column: 9, scope: !65)
!156 = !DILocation(line: 201, column: 13, scope: !65)
!157 = !DILocation(line: 201, scope: !65)
!158 = !DILocation(line: 219, column: 15, scope: !65)
!159 = !DILocation(line: 204, column: 17, scope: !65)
!160 = !DILocation(line: 204, scope: !65)
!161 = !DILocation(line: 206, column: 17, scope: !65)
!162 = !DILocation(line: 206, scope: !65)
!163 = !DILocation(line: 207, column: 17, scope: !65)
!164 = !DILocation(line: 207, scope: !65)
!165 = !DILocation(line: 208, column: 17, scope: !65)
!166 = !DILocation(line: 216, column: 23, scope: !65)
!167 = !DILocation(line: 209, column: 30, scope: !65)
!168 = !DILocation(line: 210, column: 24, scope: !65)
!169 = !DILocation(line: 212, column: 17, scope: !65)
!170 = !DILocation(line: 212, scope: !65)
!171 = !DILocation(line: 213, column: 17, scope: !65)
!172 = !DILocation(line: 214, column: 21, scope: !65)
!173 = !DILocation(line: 214, scope: !65)
!174 = distinct !DISubprogram(name: "pd_enqueue_from_manifest", linkageName: "pd_enqueue_from_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177, !178, !179, !180, !181}
!176 = !DILocalVariable(name: "dep_count", scope: !174, file: !1, line: 234, type: !13)
!177 = !DILocalVariable(name: "i", scope: !174, file: !1, line: 235, type: !13)
!178 = !DILocalVariable(name: "dep_kind", scope: !174, file: !1, line: 237, type: !13)
!179 = !DILocalVariable(name: "dep_path", scope: !174, file: !1, line: 239, type: !13)
!180 = !DILocalVariable(name: "dep_name", scope: !174, file: !1, line: 241, type: !13)
!181 = !DILocalVariable(name: "abs_path", scope: !174, file: !1, line: 242, type: !13)
!182 = !DILocation(line: 234, column: 5, scope: !174)
!183 = !DILocation(line: 234, scope: !174)
!184 = !DILocation(line: 235, column: 5, scope: !174)
!185 = !DILocation(line: 235, scope: !174)
!186 = !DILocation(line: 236, column: 5, scope: !174)
!187 = !DILocation(line: 237, column: 9, scope: !174)
!188 = !DILocation(line: 237, scope: !174)
!189 = !DILocation(line: 250, column: 11, scope: !174)
!190 = !DILocation(line: 239, column: 13, scope: !174)
!191 = !DILocation(line: 239, scope: !174)
!192 = !DILocation(line: 244, column: 30, scope: !174)
!193 = !DILocation(line: 241, column: 17, scope: !174)
!194 = !DILocation(line: 241, scope: !174)
!195 = !DILocation(line: 242, column: 17, scope: !174)
!196 = !DILocation(line: 242, scope: !174)
