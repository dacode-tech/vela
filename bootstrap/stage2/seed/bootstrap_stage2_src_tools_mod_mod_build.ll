; ModuleID = 'bootstrap/stage2/src/tools/mod/mod_build.vl'
source_filename = "bootstrap/stage2/src/tools/mod/mod_build.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vendor\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"target\00" }>
@.vstr.6 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"node_modules\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".git\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".svn\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".hg\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bazel-\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"VELA_VELAC\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"velac2\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"/build\00" }>
@.vstr.21 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"/vela.mod\00" }>
@.vstr.22 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"manifest parse failed: \00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"/src\00" }>
@.vstr.24 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"failed to walk source tree\00" }>
@.vstr.25 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"no .vl source files found\00" }>
@.vstr.26 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"dependency cycle detected\00" }>
@.vstr.27 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"could not create out dir: \00" }>
@.vstr.28 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"remote execution (RBE) not implemented yet\00" }>
@.vstr.29 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"vela mod build: compiling \00" }>
@.vstr.30 = internal constant <{ i64, [75 x i8] }> <{ i64 74, [75 x i8] c"subprocess execution not supported on this platform (macOS); use --dry-run\00" }>
@.vstr.31 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"compile failed for unit: \00" }>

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

declare i64 @bd_build_unit_argv(i64, i64, i64, i64)

declare i64 @ext_resolve_externals(i64, i64, i64)

declare i64 @ext_ok(i64)

declare i64 @ext_error_msg(i64)

declare i64 @ext_unit_count(i64)

declare i64 @ext_unit_name(i64, i64)

declare i64 @ext_unit_source_count(i64, i64)

declare i64 @ext_unit_source_at(i64, i64, i64)

declare i64 @pd_resolve_path_deps(i64, i64)

declare i64 @pd_ok(i64)

declare i64 @pd_error_msg(i64)

declare i64 @pd_pkg_count(i64)

declare i64 @pd_pkg_name(i64, i64)

declare i64 @pd_pkg_src_count(i64, i64)

declare i64 @pd_pkg_src_at(i64, i64, i64)

declare i64 @manifest_parse_dep_count(i64)

declare i64 @manifest_parse_dep_name(i64, i64)

declare i64 @manifest_parse_dep_path(i64, i64)

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @getenv(i64)

declare i64 @__libc_strlen(i64)

declare i64 @__libc_exit(i64)

declare i64 @proc_spawn_local(i64)

declare i64 @proc_wait_blocking(i64)

declare i64 @execute_plan_parallel(i64, i64, i64, i64, i64)

declare i64 @execute_plan_remote(i64, i64, i64, i64, i64, i64, i64)

declare i64 @fs_walk(i64, i64)

declare i64 @fs_list_ok(i64)

declare i64 @fs_list_count(i64)

declare i64 @fs_list_entry_at(i64, i64)

declare i64 @fs_dir_exists(i64)

declare i64 @fs_stat_kind(i64)

declare i64 @fs_make_dir_p(i64, i64)

declare i64 @fs_write_ok(i64)

declare i64 @read_manifest_from_path(i64)

declare i64 @manifest_parse_ok(i64)

declare i64 @manifest_parse_error_msg(i64)

declare i64 @manifest_parse_module_path(i64)

declare i64 @scan_uses_in_file(i64)

declare i64 @use_scan_ok(i64)

declare i64 @use_scan_count(i64)

declare i64 @use_scan_at(i64, i64)

define i64 @ModBuildResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ModBuildResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModBuildResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @ModBuildResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModBuildResult.__field_get_units_built(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %units_built = load i64, ptr %f.ptr, align 8
  ret i64 %units_built
}

define i64 @ModBuildResult.__field_set_units_built(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModBuildResult.__field_get_units_skipped(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %units_skipped = load i64, ptr %f.ptr, align 8
  ret i64 %units_skipped
}

define i64 @ModBuildResult.__field_set_units_skipped(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModBuildResult.__field_get_units_failed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %units_failed = load i64, ptr %f.ptr, align 8
  ret i64 %units_failed
}

define i64 @ModBuildResult.__field_set_units_failed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModBuildResult.__field_get_plan_text(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %plan_text = load i64, ptr %f.ptr, align 8
  ret i64 %plan_text
}

define i64 @ModBuildResult.__field_set_plan_text(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @mod_build_ok(i64 %0) !dbg !2 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %field, align 8
  ret i64 %ok
}

define i64 @mod_build_error_msg(i64 %0) !dbg !9 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_msg = load i64, ptr %field, align 8
  ret i64 %error_msg
}

define i64 @mod_build_units_built(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %units_built = load i64, ptr %field, align 8
  ret i64 %units_built
}

define i64 @mod_build_units_skipped(i64 %0) !dbg !11 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %units_skipped = load i64, ptr %field, align 8
  ret i64 %units_skipped
}

define i64 @mod_build_units_failed(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %units_failed = load i64, ptr %field, align 8
  ret i64 %units_failed
}

define i64 @mod_build_plan_text(i64 %0) !dbg !13 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %plan_text = load i64, ptr %field, align 8
  ret i64 %plan_text
}

define i64 @empty_result() !dbg !14 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 0, ptr %field, align 8, !dbg !15
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 0, ptr %field2, align 8, !dbg !15
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 0, ptr %field3, align 8, !dbg !15
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 0, ptr %field4, align 8, !dbg !15
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !15
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

declare noalias ptr @malloc(i32)

define i64 @mb_concat(i64 %0, i64 %1) !dbg !16 {
entry:
  %a = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %a, align 8, !dbg !15
  %b = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %b, align 8, !dbg !15
  %a1 = load i64, ptr %a, align 8, !dbg !17, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !17, !tbaa !5
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @ends_with_vl_path(i64 %0) !dbg !18 {
entry:
  %s = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %s, align 8, !dbg !17
  %s1 = load i64, ptr %s, align 8, !dbg !22, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !22
  %n = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %n, align 8, !dbg !22
    #dbg_declare(ptr %n, !20, !DIExpression(), !23)
  %lt = icmp slt i64 %call, 3, !dbg !22
  %lt.i64 = zext i1 %lt to i64, !dbg !22
  %cond = trunc i64 %lt.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 0, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !24, !tbaa !5
  %sub = sub i64 %call, 3, !dbg !24
  %chr = call i64 @byte_at(i64 %s2, i64 %sub), !dbg !24
  %ne = icmp ne i64 %chr, 46, !dbg !24
  %ne.i64 = zext i1 %ne to i64, !dbg !24
  %cond3 = trunc i64 %ne.i64 to i1, !dbg !24
  br i1 %cond3, label %then4, label %else5, !dbg !24

then4:                                            ; preds = %merge
  ret i64 0, !dbg !25

else5:                                            ; preds = %merge
  br label %merge6, !dbg !25

merge6:                                           ; preds = %else5
  %s7 = load i64, ptr %s, align 8, !dbg !25, !tbaa !5
  %sub8 = sub i64 %call, 2, !dbg !25
  %chr9 = call i64 @byte_at(i64 %s7, i64 %sub8), !dbg !25
  %ne10 = icmp ne i64 %chr9, 118, !dbg !25
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !25
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !25
  br i1 %cond12, label %then13, label %else14, !dbg !25

then13:                                           ; preds = %merge6
  ret i64 0, !dbg !26

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !26

merge15:                                          ; preds = %else14
  %s16 = load i64, ptr %s, align 8, !dbg !26, !tbaa !5
  %sub17 = sub i64 %call, 1, !dbg !26
  %chr18 = call i64 @byte_at(i64 %s16, i64 %sub17), !dbg !26
  %ne19 = icmp ne i64 %chr18, 108, !dbg !26
  %ne.i6420 = zext i1 %ne19 to i64, !dbg !26
  %cond21 = trunc i64 %ne.i6420 to i1, !dbg !26
  br i1 %cond21, label %then22, label %else23, !dbg !26

then22:                                           ; preds = %merge15
  ret i64 0, !dbg !27

else23:                                           ; preds = %merge15
  br label %merge24, !dbg !27

merge24:                                          ; preds = %else23
  ret i64 1, !dbg !28
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @strip_prefix(i64 %0, i64 %1) !dbg !29 {
entry:
  %path = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %path, align 8, !dbg !28
  %prefix = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %prefix, align 8, !dbg !28
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !28, !tbaa !5
  %call = call i64 @len(i64 %prefix1), !dbg !28
  %eq = icmp eq i64 %call, 0, !dbg !28
  %eq.i64 = zext i1 %eq to i64, !dbg !28
  %cond = trunc i64 %eq.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  %path2 = load i64, ptr %path, align 8, !dbg !32, !tbaa !5
  ret i64 %path2, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %path3 = load i64, ptr %path, align 8, !dbg !32, !tbaa !5
  %call4 = call i64 @len(i64 %path3), !dbg !32
  %prefix5 = load i64, ptr %prefix, align 8, !dbg !32, !tbaa !5
  %call6 = call i64 @len(i64 %prefix5), !dbg !32
  %lt = icmp slt i64 %call4, %call6, !dbg !32
  %lt.i64 = zext i1 %lt to i64, !dbg !32
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !32
  br i1 %cond7, label %then8, label %else9, !dbg !32

then8:                                            ; preds = %merge
  %path11 = load i64, ptr %path, align 8, !dbg !33, !tbaa !5
  ret i64 %path11, !dbg !33

else9:                                            ; preds = %merge
  br label %merge10, !dbg !33

merge10:                                          ; preds = %else9
  %path12 = load i64, ptr %path, align 8, !dbg !33, !tbaa !5
  %prefix13 = load i64, ptr %prefix, align 8, !dbg !33, !tbaa !5
  %call14 = call i64 @len(i64 %prefix13), !dbg !33
  %call15 = call i64 @slice(i64 %path12, i64 0, i64 %call14), !dbg !33
  %prefix16 = load i64, ptr %prefix, align 8, !dbg !33, !tbaa !5
  %streq = call i64 @str_eq(i64 %call15, i64 %prefix16), !dbg !33
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !33
  %strne = zext i1 %strne.cmp to i64, !dbg !33
  %cond17 = trunc i64 %strne to i1, !dbg !33
  br i1 %cond17, label %then18, label %else19, !dbg !33

then18:                                           ; preds = %merge10
  %path21 = load i64, ptr %path, align 8, !dbg !34, !tbaa !5
  ret i64 %path21, !dbg !34

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !34

merge20:                                          ; preds = %else19
  %rest_start = alloca i64, align 8, !dbg !35
  %prefix22 = load i64, ptr %prefix, align 8, !dbg !35, !tbaa !5
  %call23 = call i64 @len(i64 %prefix22), !dbg !35
  store i64 %call23, ptr %rest_start, align 8, !dbg !35, !tbaa !5
    #dbg_declare(ptr %rest_start, !31, !DIExpression(), !36)
  %rest_start24 = load i64, ptr %rest_start, align 8, !dbg !35, !tbaa !5
  %path25 = load i64, ptr %path, align 8, !dbg !35, !tbaa !5
  %call26 = call i64 @len(i64 %path25), !dbg !35
  %lt27 = icmp slt i64 %rest_start24, %call26, !dbg !35
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !35
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !35
  br i1 %cond29, label %then30, label %else31, !dbg !35

then30:                                           ; preds = %merge20
  %path33 = load i64, ptr %path, align 8, !dbg !35, !tbaa !5
  %rest_start34 = load i64, ptr %rest_start, align 8, !dbg !35, !tbaa !5
  %chr = call i64 @byte_at(i64 %path33, i64 %rest_start34), !dbg !35
  %eq35 = icmp eq i64 %chr, 47, !dbg !35
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !35
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !35
  br i1 %cond37, label %then38, label %else39, !dbg !35

else31:                                           ; preds = %merge20
  br label %merge32, !dbg !37

merge32:                                          ; preds = %else31, %merge40
  %ifval42 = phi i64 [ %ifval, %merge40 ], [ 0, %else31 ], !dbg !37
  %path43 = load i64, ptr %path, align 8, !dbg !38, !tbaa !5
  %rest_start44 = load i64, ptr %rest_start, align 8, !dbg !38, !tbaa !5
  %path45 = load i64, ptr %path, align 8, !dbg !38, !tbaa !5
  %call46 = call i64 @len(i64 %path45), !dbg !38
  %call47 = call i64 @slice(i64 %path43, i64 %rest_start44, i64 %call46), !dbg !38
  ret i64 %call47, !dbg !38

then38:                                           ; preds = %then30
  %rest_start41 = load i64, ptr %rest_start, align 8, !dbg !37, !tbaa !5
  %add = add i64 %rest_start41, 1, !dbg !37
  store i64 %add, ptr %rest_start, align 8, !dbg !37, !tbaa !5
  br label %merge40, !dbg !37

else39:                                           ; preds = %then30
  br label %merge40, !dbg !37

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %add, %then38 ], [ 0, %else39 ], !dbg !37
  br label %merge32, !dbg !37
}

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @slashes_to_dots(i64 %0) !dbg !39 {
entry:
  %s = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %s, align 8, !dbg !38
  %out = alloca i64, align 8, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !43, !tbaa !5
    #dbg_declare(ptr %out, !41, !DIExpression(), !44)
  %i = alloca i64, align 8, !dbg !45
  store i64 0, ptr %i, align 8, !dbg !45, !tbaa !5
    #dbg_declare(ptr %i, !42, !DIExpression(), !46)
  br label %while.cond, !dbg !47

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !47, !tbaa !5
  %s2 = load i64, ptr %s, align 8, !dbg !47, !tbaa !5
  %call = call i64 @len(i64 %s2), !dbg !47
  %lt = icmp slt i64 %i1, %call, !dbg !47
  %lt.i64 = zext i1 %lt to i64, !dbg !47
  %cond = trunc i64 %lt.i64 to i1, !dbg !47
  br i1 %cond, label %while.body, label %while.end, !dbg !47

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !47, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !47, !tbaa !5
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !47
  %eq = icmp eq i64 %chr, 47, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond5, label %then, label %else, !dbg !47

while.end:                                        ; preds = %while.cond
  %out16 = load i64, ptr %out, align 8, !dbg !48, !tbaa !5
  ret i64 %out16, !dbg !48

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !49, !tbaa !5
  %call7 = call i64 @mb_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !49
  store i64 %call7, ptr %out, align 8, !dbg !49, !tbaa !5
  br label %merge, !dbg !49

else:                                             ; preds = %while.body
  %out8 = load i64, ptr %out, align 8, !dbg !50, !tbaa !5
  %s9 = load i64, ptr %s, align 8, !dbg !50, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !50, !tbaa !5
  %i11 = load i64, ptr %i, align 8, !dbg !50, !tbaa !5
  %add = add i64 %i11, 1, !dbg !50
  %call12 = call i64 @slice(i64 %s9, i64 %i10, i64 %add), !dbg !50
  %call13 = call i64 @mb_concat(i64 %out8, i64 %call12), !dbg !50
  store i64 %call13, ptr %out, align 8, !dbg !50, !tbaa !5
  br label %merge, !dbg !50

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call13, %else ], !dbg !50
  %i14 = load i64, ptr %i, align 8, !dbg !51, !tbaa !5
  %add15 = add i64 %i14, 1, !dbg !51
  store i64 %add15, ptr %i, align 8, !dbg !51, !tbaa !5
  br label %while.cond, !dbg !51
}

define i64 @should_skip_dir_segment(i64 %0) !dbg !52 {
entry:
  %seg = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %seg, align 8, !dbg !48
  %seg1 = load i64, ptr %seg, align 8, !dbg !48, !tbaa !5
  %streq = call i64 @str_eq(i64 %seg1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !48
  %or.l = trunc i64 %streq to i1, !dbg !48
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !48

or.rhs:                                           ; preds = %entry
  %seg2 = load i64, ptr %seg, align 8, !dbg !48, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %seg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !48
  br label %or.merge, !dbg !48

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %streq3, %or.rhs ], !dbg !48
  %or.l4 = trunc i64 %or to i1, !dbg !48
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !48

or.rhs5:                                          ; preds = %or.merge
  %seg7 = load i64, ptr %seg, align 8, !dbg !48, !tbaa !5
  %streq8 = call i64 @str_eq(i64 %seg7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !48
  br label %or.merge6, !dbg !48

or.merge6:                                        ; preds = %or.rhs5, %or.merge
  %or9 = phi i64 [ 1, %or.merge ], [ %streq8, %or.rhs5 ], !dbg !48
  %cond = trunc i64 %or9 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %or.merge6
  ret i64 1, !dbg !53

else:                                             ; preds = %or.merge6
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %seg10 = load i64, ptr %seg, align 8, !dbg !53, !tbaa !5
  %streq11 = call i64 @str_eq(i64 %seg10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !53
  %or.l12 = trunc i64 %streq11 to i1, !dbg !53
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !53

or.rhs13:                                         ; preds = %merge
  %seg15 = load i64, ptr %seg, align 8, !dbg !53, !tbaa !5
  %streq16 = call i64 @str_eq(i64 %seg15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !53
  br label %or.merge14, !dbg !53

or.merge14:                                       ; preds = %or.rhs13, %merge
  %or17 = phi i64 [ 1, %merge ], [ %streq16, %or.rhs13 ], !dbg !53
  %or.l18 = trunc i64 %or17 to i1, !dbg !53
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !53

or.rhs19:                                         ; preds = %or.merge14
  %seg21 = load i64, ptr %seg, align 8, !dbg !53, !tbaa !5
  %streq22 = call i64 @str_eq(i64 %seg21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !53
  br label %or.merge20, !dbg !53

or.merge20:                                       ; preds = %or.rhs19, %or.merge14
  %or23 = phi i64 [ 1, %or.merge14 ], [ %streq22, %or.rhs19 ], !dbg !53
  %cond24 = trunc i64 %or23 to i1, !dbg !53
  br i1 %cond24, label %then25, label %else26, !dbg !53

then25:                                           ; preds = %or.merge20
  ret i64 1, !dbg !54

else26:                                           ; preds = %or.merge20
  br label %merge27, !dbg !54

merge27:                                          ; preds = %else26
  %seg28 = load i64, ptr %seg, align 8, !dbg !54, !tbaa !5
  %call = call i64 @len(i64 %seg28), !dbg !54
  %gt = icmp sgt i64 %call, 0, !dbg !54
  %gt.i64 = zext i1 %gt to i64, !dbg !54
  %and.l = trunc i64 %gt.i64 to i1, !dbg !54
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !54

and.rhs:                                          ; preds = %merge27
  %seg29 = load i64, ptr %seg, align 8, !dbg !54, !tbaa !5
  %chr = call i64 @byte_at(i64 %seg29, i64 0), !dbg !54
  %eq = icmp eq i64 %chr, 46, !dbg !54
  %eq.i64 = zext i1 %eq to i64, !dbg !54
  %and.r = trunc i64 %eq.i64 to i1, !dbg !54
  br label %and.merge, !dbg !54

and.merge:                                        ; preds = %and.rhs, %merge27
  %and = phi i64 [ 0, %merge27 ], [ %eq.i64, %and.rhs ], !dbg !54
  %cond30 = trunc i64 %and to i1, !dbg !54
  br i1 %cond30, label %then31, label %else32, !dbg !54

then31:                                           ; preds = %and.merge
  ret i64 1, !dbg !55

else32:                                           ; preds = %and.merge
  br label %merge33, !dbg !55

merge33:                                          ; preds = %else32
  %seg34 = load i64, ptr %seg, align 8, !dbg !55, !tbaa !5
  %call35 = call i64 @len(i64 %seg34), !dbg !55
  %gt36 = icmp sgt i64 %call35, 6, !dbg !55
  %gt.i6437 = zext i1 %gt36 to i64, !dbg !55
  %cond38 = trunc i64 %gt.i6437 to i1, !dbg !55
  br i1 %cond38, label %then39, label %else40, !dbg !55

then39:                                           ; preds = %merge33
  %seg42 = load i64, ptr %seg, align 8, !dbg !55, !tbaa !5
  %call43 = call i64 @slice(i64 %seg42, i64 0, i64 6), !dbg !55
  %streq44 = call i64 @str_eq(i64 %call43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !55
  %cond45 = trunc i64 %streq44 to i1, !dbg !55
  br i1 %cond45, label %then46, label %else47, !dbg !55

else40:                                           ; preds = %merge33
  br label %merge41, !dbg !56

merge41:                                          ; preds = %else40, %merge48
  %ifval = phi i64 [ 0, %merge48 ], [ 0, %else40 ], !dbg !56
  ret i64 0, !dbg !57

then46:                                           ; preds = %then39
  ret i64 1, !dbg !56

else47:                                           ; preds = %then39
  br label %merge48, !dbg !56

merge48:                                          ; preds = %else47
  br label %merge41, !dbg !56
}

define internal i64 @rel_should_skip(i64 %0) !dbg !58 {
entry:
  %rel = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %rel, align 8, !dbg !57
  %start = alloca i64, align 8, !dbg !63
  store i64 0, ptr %start, align 8, !dbg !63, !tbaa !5
    #dbg_declare(ptr %start, !60, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %merge34, %entry
  %start1 = load i64, ptr %start, align 8, !dbg !65, !tbaa !5
  %rel2 = load i64, ptr %rel, align 8, !dbg !65, !tbaa !5
  %call = call i64 @len(i64 %rel2), !dbg !65
  %lt = icmp slt i64 %start1, %call, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %end = alloca i64, align 8, !dbg !66
  %start3 = load i64, ptr %start, align 8, !dbg !66, !tbaa !5
  store i64 %start3, ptr %end, align 8, !dbg !66, !tbaa !5
    #dbg_declare(ptr %end, !61, !DIExpression(), !67)
  br label %while.cond4, !dbg !68

while.end:                                        ; preds = %then32, %while.cond
  ret i64 0, !dbg !69

while.cond4:                                      ; preds = %merge, %while.body
  %end7 = load i64, ptr %end, align 8, !dbg !68, !tbaa !5
  %rel8 = load i64, ptr %rel, align 8, !dbg !68, !tbaa !5
  %call9 = call i64 @len(i64 %rel8), !dbg !68
  %lt10 = icmp slt i64 %end7, %call9, !dbg !68
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !68
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !68
  br i1 %cond12, label %while.body5, label %while.end6, !dbg !68

while.body5:                                      ; preds = %while.cond4
  %rel13 = load i64, ptr %rel, align 8, !dbg !68, !tbaa !5
  %end14 = load i64, ptr %end, align 8, !dbg !68, !tbaa !5
  %chr = call i64 @byte_at(i64 %rel13, i64 %end14), !dbg !68
  %eq = icmp eq i64 %chr, 47, !dbg !68
  %eq.i64 = zext i1 %eq to i64, !dbg !68
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %cond15, label %then, label %else, !dbg !68

while.end6:                                       ; preds = %then, %while.cond4
  %rel17 = load i64, ptr %rel, align 8, !dbg !70, !tbaa !5
  %start18 = load i64, ptr %start, align 8, !dbg !70, !tbaa !5
  %end19 = load i64, ptr %end, align 8, !dbg !70, !tbaa !5
  %call20 = call i64 @slice(i64 %rel17, i64 %start18, i64 %end19), !dbg !70
  %seg = alloca i64, align 8, !dbg !70
  store i64 %call20, ptr %seg, align 8, !dbg !70
    #dbg_declare(ptr %seg, !62, !DIExpression(), !71)
  %call21 = call i64 @should_skip_dir_segment(i64 %call20), !dbg !70
  %cond22 = trunc i64 %call21 to i1, !dbg !70
  br i1 %cond22, label %then23, label %else24, !dbg !70

then:                                             ; preds = %while.body5
  br label %while.end6, !dbg !72

else:                                             ; preds = %while.body5
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !72
  %end16 = load i64, ptr %end, align 8, !dbg !73, !tbaa !5
  %add = add i64 %end16, 1, !dbg !73
  store i64 %add, ptr %end, align 8, !dbg !73, !tbaa !5
  br label %while.cond4, !dbg !73

post.break:                                       ; No predecessors!
  br label %merge, !dbg !72

then23:                                           ; preds = %while.end6
  ret i64 1, !dbg !74

else24:                                           ; preds = %while.end6
  br label %merge25, !dbg !74

merge25:                                          ; preds = %else24
  %end26 = load i64, ptr %end, align 8, !dbg !74, !tbaa !5
  %rel27 = load i64, ptr %rel, align 8, !dbg !74, !tbaa !5
  %call28 = call i64 @len(i64 %rel27), !dbg !74
  %eq29 = icmp eq i64 %end26, %call28, !dbg !74
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !74
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !74
  br i1 %cond31, label %then32, label %else33, !dbg !74

then32:                                           ; preds = %merge25
  br label %while.end, !dbg !75

else33:                                           ; preds = %merge25
  br label %merge34, !dbg !75

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !75
  %end37 = load i64, ptr %end, align 8, !dbg !76, !tbaa !5
  %add38 = add i64 %end37, 1, !dbg !76
  store i64 %add38, ptr %start, align 8, !dbg !76, !tbaa !5
  br label %while.cond, !dbg !76

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !75
}

define i64 @collect_packages(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !77 {
entry:
  %src_root = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %src_root, align 8, !dbg !69
  %module_path = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %module_path, align 8, !dbg !69
  %out_pkg_names = alloca i64, align 8, !dbg !69
  store i64 %2, ptr %out_pkg_names, align 8, !dbg !69
  %out_pkg_src_count = alloca i64, align 8, !dbg !69
  store i64 %3, ptr %out_pkg_src_count, align 8, !dbg !69
  %out_pkg_src_flat = alloca i64, align 8, !dbg !69
  store i64 %4, ptr %out_pkg_src_flat, align 8, !dbg !69
  %src_root1 = load i64, ptr %src_root, align 8, !dbg !69, !tbaa !5
  %call = call i64 @fs_dir_exists(i64 %src_root1), !dbg !69
  %not.cmp = icmp eq i64 %call, 0, !dbg !69
  %not = zext i1 %not.cmp to i64, !dbg !69
  %cond = trunc i64 %not to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i64 0, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %src_root2 = load i64, ptr %src_root, align 8, !dbg !100, !tbaa !5
  %call3 = call i64 @fs_walk(i64 %src_root2, i64 64), !dbg !100
  %ld = alloca i64, align 8, !dbg !100
  store i64 %call3, ptr %ld, align 8, !dbg !100
    #dbg_declare(ptr %ld, !79, !DIExpression(), !101)
  %call4 = call i64 @fs_list_ok(i64 %call3), !dbg !100
  %not.cmp5 = icmp eq i64 %call4, 0, !dbg !100
  %not6 = zext i1 %not.cmp5 to i64, !dbg !100
  %cond7 = trunc i64 %not6 to i1, !dbg !100
  br i1 %cond7, label %then8, label %else9, !dbg !100

then8:                                            ; preds = %merge
  ret i64 0, !dbg !102

else9:                                            ; preds = %merge
  br label %merge10, !dbg !102

merge10:                                          ; preds = %else9
  %pkg_per_file = alloca i64, align 8, !dbg !103
  %call11 = call i64 @List.new(), !dbg !103
  store i64 %call11, ptr %pkg_per_file, align 8, !dbg !103, !tbaa !5
    #dbg_declare(ptr %pkg_per_file, !80, !DIExpression(), !104)
  %path_per_file = alloca i64, align 8, !dbg !105
  %call12 = call i64 @List.new(), !dbg !105
  store i64 %call12, ptr %path_per_file, align 8, !dbg !105, !tbaa !5
    #dbg_declare(ptr %path_per_file, !81, !DIExpression(), !106)
  %call13 = call i64 @fs_list_count(i64 %call3), !dbg !107
  %n = alloca i64, align 8, !dbg !107
  store i64 %call13, ptr %n, align 8, !dbg !107
    #dbg_declare(ptr %n, !82, !DIExpression(), !108)
  %i = alloca i64, align 8, !dbg !109
  store i64 0, ptr %i, align 8, !dbg !109, !tbaa !5
    #dbg_declare(ptr %i, !83, !DIExpression(), !110)
  br label %while.cond, !dbg !111

while.cond:                                       ; preds = %merge33, %merge10
  %i14 = load i64, ptr %i, align 8, !dbg !111, !tbaa !5
  %lt = icmp slt i64 %i14, %call13, !dbg !111
  %lt.i64 = zext i1 %lt to i64, !dbg !111
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !111
  br i1 %cond15, label %while.body, label %while.end, !dbg !111

while.body:                                       ; preds = %while.cond
  %i16 = load i64, ptr %i, align 8, !dbg !112, !tbaa !5
  %call17 = call i64 @fs_list_entry_at(i64 %call3, i64 %i16), !dbg !112
  %path = alloca i64, align 8, !dbg !112
  store i64 %call17, ptr %path, align 8, !dbg !112
    #dbg_declare(ptr %path, !84, !DIExpression(), !113)
  %src_root18 = load i64, ptr %src_root, align 8, !dbg !114, !tbaa !5
  %call19 = call i64 @strip_prefix(i64 %call17, i64 %src_root18), !dbg !114
  %rel = alloca i64, align 8, !dbg !114
  store i64 %call19, ptr %rel, align 8, !dbg !114
    #dbg_declare(ptr %rel, !85, !DIExpression(), !115)
  %call20 = call i64 @fs_path_dirname(i64 %call19), !dbg !116
  %dir_rel = alloca i64, align 8, !dbg !116
  store i64 %call20, ptr %dir_rel, align 8, !dbg !116
    #dbg_declare(ptr %dir_rel, !86, !DIExpression(), !117)
  %dir_use = alloca i64, align 8, !dbg !118
  store i64 %call20, ptr %dir_use, align 8, !dbg !118, !tbaa !5
    #dbg_declare(ptr %dir_use, !87, !DIExpression(), !119)
  %dir_use21 = load i64, ptr %dir_use, align 8, !dbg !118, !tbaa !5
  %streq = call i64 @str_eq(i64 %dir_use21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !118
  %cond22 = trunc i64 %streq to i1, !dbg !118
  br i1 %cond22, label %then23, label %else24, !dbg !118

while.end:                                        ; preds = %while.cond
  %unique = alloca i64, align 8, !dbg !120
  %call43 = call i64 @List.new(), !dbg !120
  store i64 %call43, ptr %unique, align 8, !dbg !120, !tbaa !5
    #dbg_declare(ptr %unique, !89, !DIExpression(), !121)
  %k = alloca i64, align 8, !dbg !122
  store i64 0, ptr %k, align 8, !dbg !122, !tbaa !5
    #dbg_declare(ptr %k, !90, !DIExpression(), !123)
  br label %while.cond44, !dbg !124

then23:                                           ; preds = %while.body
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %dir_use, align 8, !dbg !125, !tbaa !5
  br label %merge25, !dbg !125

else24:                                           ; preds = %while.body
  br label %merge25, !dbg !125

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), %then23 ], [ 0, %else24 ], !dbg !125
  %call26 = call i64 @ends_with_vl_path(i64 %call17), !dbg !125
  %and.l = trunc i64 %call26 to i1, !dbg !125
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !125

and.rhs:                                          ; preds = %merge25
  %call27 = call i64 @rel_should_skip(i64 %call19), !dbg !125
  %not.cmp28 = icmp eq i64 %call27, 0, !dbg !125
  %not29 = zext i1 %not.cmp28 to i64, !dbg !125
  %and.r = trunc i64 %not29 to i1, !dbg !125
  br label %and.merge, !dbg !125

and.merge:                                        ; preds = %and.rhs, %merge25
  %and = phi i64 [ 0, %merge25 ], [ %not29, %and.rhs ], !dbg !125
  %cond30 = trunc i64 %and to i1, !dbg !125
  br i1 %cond30, label %then31, label %else32, !dbg !125

then31:                                           ; preds = %and.merge
  %module_path34 = load i64, ptr %module_path, align 8, !dbg !126, !tbaa !5
  %dir_use35 = load i64, ptr %dir_use, align 8, !dbg !126, !tbaa !5
  %call36 = call i64 @build_pkg_name(i64 %module_path34, i64 %dir_use35), !dbg !126
  %pkg = alloca i64, align 8, !dbg !126
  store i64 %call36, ptr %pkg, align 8, !dbg !126
    #dbg_declare(ptr %pkg, !88, !DIExpression(), !127)
  %pkg_per_file37 = load i64, ptr %pkg_per_file, align 8, !dbg !126, !tbaa !5
  %call38 = call i64 @List.push(i64 %pkg_per_file37, i64 %call36), !dbg !126
  %path_per_file39 = load i64, ptr %path_per_file, align 8, !dbg !126, !tbaa !5
  %call40 = call i64 @List.push(i64 %path_per_file39, i64 %call17), !dbg !126
  br label %merge33, !dbg !126

else32:                                           ; preds = %and.merge
  br label %merge33, !dbg !126

merge33:                                          ; preds = %else32, %then31
  %ifval41 = phi i64 [ %call40, %then31 ], [ 0, %else32 ], !dbg !126
  %i42 = load i64, ptr %i, align 8, !dbg !128, !tbaa !5
  %add = add i64 %i42, 1, !dbg !128
  store i64 %add, ptr %i, align 8, !dbg !128, !tbaa !5
  br label %while.cond, !dbg !128

while.cond44:                                     ; preds = %merge62, %while.end
  %k47 = load i64, ptr %k, align 8, !dbg !124, !tbaa !5
  %pkg_per_file48 = load i64, ptr %pkg_per_file, align 8, !dbg !124, !tbaa !5
  %call49 = call i64 @List.len(i64 %pkg_per_file48), !dbg !124
  %lt50 = icmp slt i64 %k47, %call49, !dbg !124
  %lt.i6451 = zext i1 %lt50 to i64, !dbg !124
  %cond52 = trunc i64 %lt.i6451 to i1, !dbg !124
  br i1 %cond52, label %while.body45, label %while.end46, !dbg !124

while.body45:                                     ; preds = %while.cond44
  %pkg_per_file53 = load i64, ptr %pkg_per_file, align 8, !dbg !129, !tbaa !5
  %k54 = load i64, ptr %k, align 8, !dbg !129, !tbaa !5
  %idx = call i64 @List.__index(i64 %pkg_per_file53, i64 %k54), !dbg !129
  %name = alloca i64, align 8, !dbg !129
  store i64 %idx, ptr %name, align 8, !dbg !129
    #dbg_declare(ptr %name, !91, !DIExpression(), !130)
  %unique55 = load i64, ptr %unique, align 8, !dbg !129, !tbaa !5
  %ref = load ptr, ptr %unique, align 8, !dbg !129, !tbaa !131
  %call56 = call i64 @list_has(ptr %ref, i64 %idx), !dbg !129
  %not.cmp57 = icmp eq i64 %call56, 0, !dbg !129
  %not58 = zext i1 %not.cmp57 to i64, !dbg !129
  %cond59 = trunc i64 %not58 to i1, !dbg !129
  br i1 %cond59, label %then60, label %else61, !dbg !129

while.end46:                                      ; preds = %while.cond44
  %unique_sorted = alloca i64, align 8, !dbg !133
  %unique68 = load i64, ptr %unique, align 8, !dbg !133, !tbaa !5
  %ref69 = load ptr, ptr %unique, align 8, !dbg !133, !tbaa !131
  %call70 = call i64 @sort_strings_value(ptr %ref69), !dbg !133
  store i64 %call70, ptr %unique_sorted, align 8, !dbg !133, !tbaa !5
    #dbg_declare(ptr %unique_sorted, !92, !DIExpression(), !134)
  %p = alloca i64, align 8, !dbg !135
  store i64 0, ptr %p, align 8, !dbg !135, !tbaa !5
    #dbg_declare(ptr %p, !93, !DIExpression(), !136)
  br label %while.cond71, !dbg !137

then60:                                           ; preds = %while.body45
  %unique63 = load i64, ptr %unique, align 8, !dbg !129, !tbaa !5
  %call64 = call i64 @List.push(i64 %unique63, i64 %idx), !dbg !129
  br label %merge62, !dbg !129

else61:                                           ; preds = %while.body45
  br label %merge62, !dbg !129

merge62:                                          ; preds = %else61, %then60
  %ifval65 = phi i64 [ %call64, %then60 ], [ 0, %else61 ], !dbg !129
  %k66 = load i64, ptr %k, align 8, !dbg !138, !tbaa !5
  %add67 = add i64 %k66, 1, !dbg !138
  store i64 %add67, ptr %k, align 8, !dbg !138, !tbaa !5
  br label %while.cond44, !dbg !138

while.cond71:                                     ; preds = %while.end118, %while.end46
  %p74 = load i64, ptr %p, align 8, !dbg !137, !tbaa !5
  %unique_sorted75 = load i64, ptr %unique_sorted, align 8, !dbg !137, !tbaa !5
  %call76 = call i64 @List.len(i64 %unique_sorted75), !dbg !137
  %lt77 = icmp slt i64 %p74, %call76, !dbg !137
  %lt.i6478 = zext i1 %lt77 to i64, !dbg !137
  %cond79 = trunc i64 %lt.i6478 to i1, !dbg !137
  br i1 %cond79, label %while.body72, label %while.end73, !dbg !137

while.body72:                                     ; preds = %while.cond71
  %unique_sorted80 = load i64, ptr %unique_sorted, align 8, !dbg !139, !tbaa !5
  %p81 = load i64, ptr %p, align 8, !dbg !139, !tbaa !5
  %idx82 = call i64 @List.__index(i64 %unique_sorted80, i64 %p81), !dbg !139
  %name83 = alloca i64, align 8, !dbg !139
  store i64 %idx82, ptr %name83, align 8, !dbg !139
    #dbg_declare(ptr %name83, !94, !DIExpression(), !140)
  %srcs = alloca i64, align 8, !dbg !141
  %call84 = call i64 @List.new(), !dbg !141
  store i64 %call84, ptr %srcs, align 8, !dbg !141, !tbaa !5
    #dbg_declare(ptr %srcs, !95, !DIExpression(), !142)
  %f = alloca i64, align 8, !dbg !143
  store i64 0, ptr %f, align 8, !dbg !143, !tbaa !5
    #dbg_declare(ptr %f, !96, !DIExpression(), !144)
  br label %while.cond85, !dbg !145

while.end73:                                      ; preds = %while.cond71
  ret i64 1, !dbg !146

while.cond85:                                     ; preds = %merge101, %while.body72
  %f88 = load i64, ptr %f, align 8, !dbg !145, !tbaa !5
  %pkg_per_file89 = load i64, ptr %pkg_per_file, align 8, !dbg !145, !tbaa !5
  %call90 = call i64 @List.len(i64 %pkg_per_file89), !dbg !145
  %lt91 = icmp slt i64 %f88, %call90, !dbg !145
  %lt.i6492 = zext i1 %lt91 to i64, !dbg !145
  %cond93 = trunc i64 %lt.i6492 to i1, !dbg !145
  br i1 %cond93, label %while.body86, label %while.end87, !dbg !145

while.body86:                                     ; preds = %while.cond85
  %pkg_per_file94 = load i64, ptr %pkg_per_file, align 8, !dbg !145, !tbaa !5
  %f95 = load i64, ptr %f, align 8, !dbg !145, !tbaa !5
  %idx96 = call i64 @List.__index(i64 %pkg_per_file94, i64 %f95), !dbg !145
  %streq97 = call i64 @str_eq(i64 %idx96, i64 %idx82), !dbg !145
  %cond98 = trunc i64 %streq97 to i1, !dbg !145
  br i1 %cond98, label %then99, label %else100, !dbg !145

while.end87:                                      ; preds = %while.cond85
  %srcs110 = load i64, ptr %srcs, align 8, !dbg !147, !tbaa !5
  %ref111 = load ptr, ptr %srcs, align 8, !dbg !147, !tbaa !131
  %call112 = call i64 @sort_strings_value(ptr %ref111), !dbg !147
  %sorted_srcs = alloca i64, align 8, !dbg !147
  store i64 %call112, ptr %sorted_srcs, align 8, !dbg !147
    #dbg_declare(ptr %sorted_srcs, !97, !DIExpression(), !148)
  %out_pkg_names113 = load i64, ptr %out_pkg_names, align 8, !dbg !147, !tbaa !5
  %5 = call i64 @__typed_list_push_8(i64 %out_pkg_names113, i64 %idx82), !dbg !147
  %out_pkg_src_count114 = load i64, ptr %out_pkg_src_count, align 8, !dbg !147, !tbaa !5
  %call115 = call i64 @List.len(i64 %call112), !dbg !147
  %6 = call i64 @__typed_list_push_8(i64 %out_pkg_src_count114, i64 %call115), !dbg !147
  %s = alloca i64, align 8, !dbg !149
  store i64 0, ptr %s, align 8, !dbg !149, !tbaa !5
    #dbg_declare(ptr %s, !98, !DIExpression(), !150)
  br label %while.cond116, !dbg !151

then99:                                           ; preds = %while.body86
  %srcs102 = load i64, ptr %srcs, align 8, !dbg !145, !tbaa !5
  %path_per_file103 = load i64, ptr %path_per_file, align 8, !dbg !145, !tbaa !5
  %f104 = load i64, ptr %f, align 8, !dbg !145, !tbaa !5
  %idx105 = call i64 @List.__index(i64 %path_per_file103, i64 %f104), !dbg !145
  %call106 = call i64 @List.push(i64 %srcs102, i64 %idx105), !dbg !145
  br label %merge101, !dbg !145

else100:                                          ; preds = %while.body86
  br label %merge101, !dbg !145

merge101:                                         ; preds = %else100, %then99
  %ifval107 = phi i64 [ %call106, %then99 ], [ 0, %else100 ], !dbg !145
  %f108 = load i64, ptr %f, align 8, !dbg !152, !tbaa !5
  %add109 = add i64 %f108, 1, !dbg !152
  store i64 %add109, ptr %f, align 8, !dbg !152, !tbaa !5
  br label %while.cond85, !dbg !152

while.cond116:                                    ; preds = %while.body117, %while.end87
  %s119 = load i64, ptr %s, align 8, !dbg !151, !tbaa !5
  %call120 = call i64 @List.len(i64 %call112), !dbg !151
  %lt121 = icmp slt i64 %s119, %call120, !dbg !151
  %lt.i64122 = zext i1 %lt121 to i64, !dbg !151
  %cond123 = trunc i64 %lt.i64122 to i1, !dbg !151
  br i1 %cond123, label %while.body117, label %while.end118, !dbg !151

while.body117:                                    ; preds = %while.cond116
  %out_pkg_src_flat124 = load i64, ptr %out_pkg_src_flat, align 8, !dbg !151, !tbaa !5
  %s125 = load i64, ptr %s, align 8, !dbg !151, !tbaa !5
  %idx126 = call i64 @List.__index(i64 %call112, i64 %s125), !dbg !151
  %7 = call i64 @__typed_list_push_8(i64 %out_pkg_src_flat124, i64 %idx126), !dbg !151
  %s127 = load i64, ptr %s, align 8, !dbg !153, !tbaa !5
  %add128 = add i64 %s127, 1, !dbg !153
  store i64 %add128, ptr %s, align 8, !dbg !153, !tbaa !5
  br label %while.cond116, !dbg !153

while.end118:                                     ; preds = %while.cond116
  %p129 = load i64, ptr %p, align 8, !dbg !154, !tbaa !5
  %add130 = add i64 %p129, 1, !dbg !154
  store i64 %add130, ptr %p, align 8, !dbg !154, !tbaa !5
  br label %while.cond71, !dbg !154
}

declare i64 @List.new()

define i64 @build_pkg_name(i64 %0, i64 %1) !dbg !155 {
entry:
  %module_path = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %module_path, align 8, !dbg !146
  %dir_rel = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %dir_rel, align 8, !dbg !146
  %dir_rel1 = load i64, ptr %dir_rel, align 8, !dbg !158, !tbaa !5
  %call = call i64 @slashes_to_dots(i64 %dir_rel1), !dbg !158
  %rel_dotted = alloca i64, align 8, !dbg !158
  store i64 %call, ptr %rel_dotted, align 8, !dbg !158
    #dbg_declare(ptr %rel_dotted, !157, !DIExpression(), !159)
  %module_path2 = load i64, ptr %module_path, align 8, !dbg !158, !tbaa !5
  %call3 = call i64 @len(i64 %module_path2), !dbg !158
  %eq = icmp eq i64 %call3, 0, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  %call4 = call i64 @len(i64 %call), !dbg !158
  %eq5 = icmp eq i64 %call4, 0, !dbg !158
  %eq.i646 = zext i1 %eq5 to i64, !dbg !158
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !158
  br i1 %cond7, label %then8, label %else9, !dbg !158

else:                                             ; preds = %entry
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %call11 = call i64 @len(i64 %call), !dbg !160
  %eq12 = icmp eq i64 %call11, 0, !dbg !160
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !160
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !160
  br i1 %cond14, label %then15, label %else16, !dbg !160

then8:                                            ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !161

else9:                                            ; preds = %then
  br label %merge10, !dbg !161

merge10:                                          ; preds = %else9
  ret i64 %call, !dbg !160

then15:                                           ; preds = %merge
  %module_path18 = load i64, ptr %module_path, align 8, !dbg !162, !tbaa !5
  ret i64 %module_path18, !dbg !162

else16:                                           ; preds = %merge
  br label %merge17, !dbg !162

merge17:                                          ; preds = %else16
  %module_path19 = load i64, ptr %module_path, align 8, !dbg !163, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %module_path19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !163
  %concat20 = call i64 @__vela_string_concat(i64 %concat, i64 %call), !dbg !163
  ret i64 %concat20, !dbg !163
}

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @list_has(i64 %0, i64 %1) !dbg !164 {
entry:
  %xs = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %xs, align 8, !dbg !163
  %v = alloca i64, align 8, !dbg !163
  store i64 %1, ptr %v, align 8, !dbg !163
  %i = alloca i64, align 8, !dbg !167
  store i64 0, ptr %i, align 8, !dbg !167, !tbaa !5
    #dbg_declare(ptr %i, !166, !DIExpression(), !168)
  br label %while.cond, !dbg !169

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !169, !tbaa !5
  %xs2 = load i64, ptr %xs, align 8, !dbg !169, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !169
  %lt = icmp slt i64 %i1, %tlen, !dbg !169
  %lt.i64 = zext i1 %lt to i64, !dbg !169
  %cond = trunc i64 %lt.i64 to i1, !dbg !169
  br i1 %cond, label %while.body, label %while.end, !dbg !169

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !169, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !169, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !169
  %v5 = load i64, ptr %v, align 8, !dbg !169, !tbaa !5
  %streq = call i64 @str_eq(i64 %tget, i64 %v5), !dbg !169
  %cond6 = trunc i64 %streq to i1, !dbg !169
  br i1 %cond6, label %then, label %else, !dbg !169

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !170

then:                                             ; preds = %while.body
  ret i64 1, !dbg !171

else:                                             ; preds = %while.body
  br label %merge, !dbg !171

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !172, !tbaa !5
  %add = add i64 %i7, 1, !dbg !172
  store i64 %add, ptr %i, align 8, !dbg !172, !tbaa !5
  br label %while.cond, !dbg !172
}

define internal i64 @sort_strings_value(i64 %0) !dbg !173 {
entry:
  %xs = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %xs, align 8, !dbg !170
  %xs1 = load i64, ptr %xs, align 8, !dbg !187, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %xs1), !dbg !187
  %n = alloca i64, align 8, !dbg !187
  store i64 %tlen, ptr %n, align 8, !dbg !187
    #dbg_declare(ptr %n, !175, !DIExpression(), !188)
  %taken = alloca i64, align 8, !dbg !189
  %call = call i64 @List.new(), !dbg !189
  store i64 %call, ptr %taken, align 8, !dbg !189, !tbaa !5
    #dbg_declare(ptr %taken, !176, !DIExpression(), !190)
  %i = alloca i64, align 8, !dbg !191
  store i64 0, ptr %i, align 8, !dbg !191, !tbaa !5
    #dbg_declare(ptr %i, !177, !DIExpression(), !192)
  br label %while.cond, !dbg !193

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !193, !tbaa !5
  %lt = icmp slt i64 %i2, %tlen, !dbg !193
  %lt.i64 = zext i1 %lt to i64, !dbg !193
  %cond = trunc i64 %lt.i64 to i1, !dbg !193
  br i1 %cond, label %while.body, label %while.end, !dbg !193

while.body:                                       ; preds = %while.cond
  %taken3 = load i64, ptr %taken, align 8, !dbg !193, !tbaa !5
  %call4 = call i64 @List.push(i64 %taken3, i64 0), !dbg !193
  %i5 = load i64, ptr %i, align 8, !dbg !194, !tbaa !5
  %add = add i64 %i5, 1, !dbg !194
  store i64 %add, ptr %i, align 8, !dbg !194, !tbaa !5
  br label %while.cond, !dbg !194

while.end:                                        ; preds = %while.cond
  %out = alloca i64, align 8, !dbg !195
  %call6 = call i64 @List.new(), !dbg !195
  store i64 %call6, ptr %out, align 8, !dbg !195, !tbaa !5
    #dbg_declare(ptr %out, !178, !DIExpression(), !196)
  %emitted = alloca i64, align 8, !dbg !197
  store i64 0, ptr %emitted, align 8, !dbg !197, !tbaa !5
    #dbg_declare(ptr %emitted, !179, !DIExpression(), !198)
  br label %while.cond7, !dbg !199

while.cond7:                                      ; preds = %while.end64, %while.end
  %emitted10 = load i64, ptr %emitted, align 8, !dbg !199, !tbaa !5
  %lt11 = icmp slt i64 %emitted10, %tlen, !dbg !199
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !199
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !199
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !199

while.body8:                                      ; preds = %while.cond7
  %min_idx = alloca i64, align 8, !dbg !200
  store i64 -1, ptr %min_idx, align 8, !dbg !200, !tbaa !5
    #dbg_declare(ptr %min_idx, !180, !DIExpression(), !201)
  %k = alloca i64, align 8, !dbg !202
  store i64 0, ptr %k, align 8, !dbg !202, !tbaa !5
    #dbg_declare(ptr %k, !181, !DIExpression(), !203)
  br label %while.cond14, !dbg !204

while.end9:                                       ; preds = %while.cond7
  %out90 = load i64, ptr %out, align 8, !dbg !205, !tbaa !5
  ret i64 %out90, !dbg !205

while.cond14:                                     ; preds = %merge, %while.body8
  %k17 = load i64, ptr %k, align 8, !dbg !204, !tbaa !5
  %lt18 = icmp slt i64 %k17, %tlen, !dbg !204
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !204
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !204
  br i1 %cond20, label %while.body15, label %while.end16, !dbg !204

while.body15:                                     ; preds = %while.cond14
  %taken21 = load i64, ptr %taken, align 8, !dbg !206, !tbaa !5
  %k22 = load i64, ptr %k, align 8, !dbg !206, !tbaa !5
  %idx = call i64 @List.__index(i64 %taken21, i64 %k22), !dbg !206
  %t = alloca i64, align 8, !dbg !206
  store i64 %idx, ptr %t, align 8, !dbg !206
    #dbg_declare(ptr %t, !182, !DIExpression(), !207)
  %eq = icmp eq i64 %idx, 0, !dbg !206
  %eq.i64 = zext i1 %eq to i64, !dbg !206
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !206
  br i1 %cond23, label %then, label %else, !dbg !206

while.end16:                                      ; preds = %while.cond14
  %min_idx47 = load i64, ptr %min_idx, align 8, !dbg !208, !tbaa !5
  %lt48 = icmp slt i64 %min_idx47, 0, !dbg !208
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !208
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !208
  br i1 %cond50, label %then51, label %else52, !dbg !208

then:                                             ; preds = %while.body15
  %min_idx24 = load i64, ptr %min_idx, align 8, !dbg !206, !tbaa !5
  %lt25 = icmp slt i64 %min_idx24, 0, !dbg !206
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !206
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !206
  br i1 %cond27, label %then28, label %else29, !dbg !206

else:                                             ; preds = %while.body15
  br label %merge, !dbg !209

merge:                                            ; preds = %else, %merge30
  %ifval44 = phi i64 [ %ifval43, %merge30 ], [ 0, %else ], !dbg !209
  %k45 = load i64, ptr %k, align 8, !dbg !208, !tbaa !5
  %add46 = add i64 %k45, 1, !dbg !208
  store i64 %add46, ptr %k, align 8, !dbg !208, !tbaa !5
  br label %while.cond14, !dbg !208

then28:                                           ; preds = %then
  %k31 = load i64, ptr %k, align 8, !dbg !210, !tbaa !5
  store i64 %k31, ptr %min_idx, align 8, !dbg !210, !tbaa !5
  br label %merge30, !dbg !210

else29:                                           ; preds = %then
  %xs32 = load i64, ptr %xs, align 8, !dbg !211, !tbaa !5
  %k33 = load i64, ptr %k, align 8, !dbg !211, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %xs32, i64 %k33), !dbg !211
  %a = alloca i64, align 8, !dbg !211
  store i64 %tget, ptr %a, align 8, !dbg !211
    #dbg_declare(ptr %a, !183, !DIExpression(), !212)
  %xs34 = load i64, ptr %xs, align 8, !dbg !213, !tbaa !5
  %min_idx35 = load i64, ptr %min_idx, align 8, !dbg !213, !tbaa !5
  %tget36 = call i64 @__typed_list_get_8(i64 %xs34, i64 %min_idx35), !dbg !213
  %b = alloca i64, align 8, !dbg !213
  store i64 %tget36, ptr %b, align 8, !dbg !213
    #dbg_declare(ptr %b, !184, !DIExpression(), !214)
  %call37 = call i64 @str_cmp_lt(i64 %tget, i64 %tget36), !dbg !213
  %cond38 = trunc i64 %call37 to i1, !dbg !213
  br i1 %cond38, label %then39, label %else40, !dbg !213

merge30:                                          ; preds = %merge41, %then28
  %ifval43 = phi i64 [ %k31, %then28 ], [ %ifval, %merge41 ], !dbg !209
  br label %merge, !dbg !209

then39:                                           ; preds = %else29
  %k42 = load i64, ptr %k, align 8, !dbg !209, !tbaa !5
  store i64 %k42, ptr %min_idx, align 8, !dbg !209, !tbaa !5
  br label %merge41, !dbg !209

else40:                                           ; preds = %else29
  br label %merge41, !dbg !209

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ %k42, %then39 ], [ 0, %else40 ], !dbg !209
  br label %merge30, !dbg !209

then51:                                           ; preds = %while.end16
  %out54 = load i64, ptr %out, align 8, !dbg !215, !tbaa !5
  ret i64 %out54, !dbg !215

else52:                                           ; preds = %while.end16
  br label %merge53, !dbg !215

merge53:                                          ; preds = %else52
  %out55 = load i64, ptr %out, align 8, !dbg !215, !tbaa !5
  %xs56 = load i64, ptr %xs, align 8, !dbg !215, !tbaa !5
  %min_idx57 = load i64, ptr %min_idx, align 8, !dbg !215, !tbaa !5
  %tget58 = call i64 @__typed_list_get_8(i64 %xs56, i64 %min_idx57), !dbg !215
  %call59 = call i64 @List.push(i64 %out55, i64 %tget58), !dbg !215
  %new_taken = alloca i64, align 8, !dbg !216
  %call60 = call i64 @List.new(), !dbg !216
  store i64 %call60, ptr %new_taken, align 8, !dbg !216, !tbaa !5
    #dbg_declare(ptr %new_taken, !185, !DIExpression(), !217)
  %t61 = alloca i64, align 8, !dbg !218
  store i64 0, ptr %t61, align 8, !dbg !218, !tbaa !5
    #dbg_declare(ptr %t61, !186, !DIExpression(), !219)
  br label %while.cond62, !dbg !220

while.cond62:                                     ; preds = %merge76, %merge53
  %t65 = load i64, ptr %t61, align 8, !dbg !220, !tbaa !5
  %lt66 = icmp slt i64 %t65, %tlen, !dbg !220
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !220
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !220
  br i1 %cond68, label %while.body63, label %while.end64, !dbg !220

while.body63:                                     ; preds = %while.cond62
  %t69 = load i64, ptr %t61, align 8, !dbg !220, !tbaa !5
  %min_idx70 = load i64, ptr %min_idx, align 8, !dbg !220, !tbaa !5
  %eq71 = icmp eq i64 %t69, %min_idx70, !dbg !220
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !220
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !220
  br i1 %cond73, label %then74, label %else75, !dbg !220

while.end64:                                      ; preds = %while.cond62
  %new_taken87 = load i64, ptr %new_taken, align 8, !dbg !221, !tbaa !5
  store i64 %new_taken87, ptr %taken, align 8, !dbg !221, !tbaa !5
  %emitted88 = load i64, ptr %emitted, align 8, !dbg !222, !tbaa !5
  %add89 = add i64 %emitted88, 1, !dbg !222
  store i64 %add89, ptr %emitted, align 8, !dbg !222, !tbaa !5
  br label %while.cond7, !dbg !222

then74:                                           ; preds = %while.body63
  %new_taken77 = load i64, ptr %new_taken, align 8, !dbg !220, !tbaa !5
  %call78 = call i64 @List.push(i64 %new_taken77, i64 1), !dbg !220
  br label %merge76, !dbg !220

else75:                                           ; preds = %while.body63
  %new_taken79 = load i64, ptr %new_taken, align 8, !dbg !220, !tbaa !5
  %taken80 = load i64, ptr %taken, align 8, !dbg !220, !tbaa !5
  %t81 = load i64, ptr %t61, align 8, !dbg !220, !tbaa !5
  %idx82 = call i64 @List.__index(i64 %taken80, i64 %t81), !dbg !220
  %call83 = call i64 @List.push(i64 %new_taken79, i64 %idx82), !dbg !220
  br label %merge76, !dbg !220

merge76:                                          ; preds = %else75, %then74
  %ifval84 = phi i64 [ %call78, %then74 ], [ %call83, %else75 ], !dbg !220
  %t85 = load i64, ptr %t61, align 8, !dbg !223, !tbaa !5
  %add86 = add i64 %t85, 1, !dbg !223
  store i64 %add86, ptr %t61, align 8, !dbg !223, !tbaa !5
  br label %while.cond62, !dbg !223
}

declare i64 @__typed_list_push_8(i64, i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @str_cmp_lt(i64 %0, i64 %1) !dbg !224 {
entry:
  %a = alloca i64, align 8, !dbg !205
  store i64 %0, ptr %a, align 8, !dbg !205
  %b = alloca i64, align 8, !dbg !205
  store i64 %1, ptr %b, align 8, !dbg !205
  %i = alloca i64, align 8, !dbg !232
  store i64 0, ptr %i, align 8, !dbg !232, !tbaa !5
    #dbg_declare(ptr %i, !226, !DIExpression(), !233)
  %a1 = load i64, ptr %a, align 8, !dbg !234, !tbaa !5
  %call = call i64 @len(i64 %a1), !dbg !234
  %la = alloca i64, align 8, !dbg !234
  store i64 %call, ptr %la, align 8, !dbg !234
    #dbg_declare(ptr %la, !227, !DIExpression(), !235)
  %b2 = load i64, ptr %b, align 8, !dbg !236, !tbaa !5
  %call3 = call i64 @len(i64 %b2), !dbg !236
  %lb = alloca i64, align 8, !dbg !236
  store i64 %call3, ptr %lb, align 8, !dbg !236
    #dbg_declare(ptr %lb, !228, !DIExpression(), !237)
  %lim = alloca i64, align 8, !dbg !238
  store i64 %call, ptr %lim, align 8, !dbg !238, !tbaa !5
    #dbg_declare(ptr %lim, !229, !DIExpression(), !239)
  %lim4 = load i64, ptr %lim, align 8, !dbg !238, !tbaa !5
  %lt = icmp slt i64 %call3, %lim4, !dbg !238
  %lt.i64 = zext i1 %lt to i64, !dbg !238
  %cond = trunc i64 %lt.i64 to i1, !dbg !238
  br i1 %cond, label %then, label %else, !dbg !238

then:                                             ; preds = %entry
  store i64 %call3, ptr %lim, align 8, !dbg !240, !tbaa !5
  br label %merge, !dbg !240

else:                                             ; preds = %entry
  br label %merge, !dbg !240

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !240
  br label %while.cond, !dbg !241

while.cond:                                       ; preds = %merge24, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !241, !tbaa !5
  %lim6 = load i64, ptr %lim, align 8, !dbg !241, !tbaa !5
  %lt7 = icmp slt i64 %i5, %lim6, !dbg !241
  %lt.i648 = zext i1 %lt7 to i64, !dbg !241
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !241
  br i1 %cond9, label %while.body, label %while.end, !dbg !241

while.body:                                       ; preds = %while.cond
  %a10 = load i64, ptr %a, align 8, !dbg !242, !tbaa !5
  %i11 = load i64, ptr %i, align 8, !dbg !242, !tbaa !5
  %chr = call i64 @byte_at(i64 %a10, i64 %i11), !dbg !242
  %ca = alloca i64, align 8, !dbg !242
  store i64 %chr, ptr %ca, align 8, !dbg !242
    #dbg_declare(ptr %ca, !230, !DIExpression(), !243)
  %b12 = load i64, ptr %b, align 8, !dbg !244, !tbaa !5
  %i13 = load i64, ptr %i, align 8, !dbg !244, !tbaa !5
  %chr14 = call i64 @byte_at(i64 %b12, i64 %i13), !dbg !244
  %cb = alloca i64, align 8, !dbg !244
  store i64 %chr14, ptr %cb, align 8, !dbg !244
    #dbg_declare(ptr %cb, !231, !DIExpression(), !245)
  %lt15 = icmp slt i64 %chr, %chr14, !dbg !244
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !244
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !244
  br i1 %cond17, label %then18, label %else19, !dbg !244

while.end:                                        ; preds = %while.cond
  %lt26 = icmp slt i64 %call, %call3, !dbg !246
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !246
  ret i64 %lt.i6427, !dbg !246

then18:                                           ; preds = %while.body
  ret i64 1, !dbg !247

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !247

merge20:                                          ; preds = %else19
  %gt = icmp sgt i64 %chr, %chr14, !dbg !247
  %gt.i64 = zext i1 %gt to i64, !dbg !247
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !247
  br i1 %cond21, label %then22, label %else23, !dbg !247

then22:                                           ; preds = %merge20
  ret i64 0, !dbg !248

else23:                                           ; preds = %merge20
  br label %merge24, !dbg !248

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !249, !tbaa !5
  %add = add i64 %i25, 1, !dbg !249
  store i64 %add, ptr %i, align 8, !dbg !249, !tbaa !5
  br label %while.cond, !dbg !249
}

define i64 @compute_pkg_deps(i64 %0, i64 %1, i64 %2) !dbg !250 {
entry:
  %sources = alloca i64, align 8, !dbg !246
  store i64 %0, ptr %sources, align 8, !dbg !246
  %self_name = alloca i64, align 8, !dbg !246
  store i64 %1, ptr %self_name, align 8, !dbg !246
  %all_pkg_names = alloca i64, align 8, !dbg !246
  store i64 %2, ptr %all_pkg_names, align 8, !dbg !246
  %deps = alloca i64, align 8, !dbg !260
  %call = call i64 @List.new(), !dbg !260
  store i64 %call, ptr %deps, align 8, !dbg !260, !tbaa !5
    #dbg_declare(ptr %deps, !252, !DIExpression(), !261)
  %i = alloca i64, align 8, !dbg !262
  store i64 0, ptr %i, align 8, !dbg !262, !tbaa !5
    #dbg_declare(ptr %i, !253, !DIExpression(), !263)
  br label %while.cond, !dbg !264

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !264, !tbaa !5
  %sources2 = load i64, ptr %sources, align 8, !dbg !264, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %sources2), !dbg !264
  %lt = icmp slt i64 %i1, %tlen, !dbg !264
  %lt.i64 = zext i1 %lt to i64, !dbg !264
  %cond = trunc i64 %lt.i64 to i1, !dbg !264
  br i1 %cond, label %while.body, label %while.end, !dbg !264

while.body:                                       ; preds = %while.cond
  %sources3 = load i64, ptr %sources, align 8, !dbg !265, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !265, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %sources3, i64 %i4), !dbg !265
  %sp = alloca i64, align 8, !dbg !265
  store i64 %tget, ptr %sp, align 8, !dbg !265
    #dbg_declare(ptr %sp, !254, !DIExpression(), !266)
  %call5 = call i64 @scan_uses_in_file(i64 %tget), !dbg !267
  %us = alloca i64, align 8, !dbg !267
  store i64 %call5, ptr %us, align 8, !dbg !267
    #dbg_declare(ptr %us, !255, !DIExpression(), !268)
  %call6 = call i64 @use_scan_ok(i64 %call5), !dbg !267
  %cond7 = trunc i64 %call6 to i1, !dbg !267
  br i1 %cond7, label %then, label %else, !dbg !267

while.end:                                        ; preds = %while.cond
  %deps41 = load i64, ptr %deps, align 8, !dbg !269, !tbaa !5
  ret i64 %deps41, !dbg !269

then:                                             ; preds = %while.body
  %call8 = call i64 @use_scan_count(i64 %call5), !dbg !270
  %uc = alloca i64, align 8, !dbg !270
  store i64 %call8, ptr %uc, align 8, !dbg !270
    #dbg_declare(ptr %uc, !256, !DIExpression(), !271)
  %k = alloca i64, align 8, !dbg !272
  store i64 0, ptr %k, align 8, !dbg !272, !tbaa !5
    #dbg_declare(ptr %k, !257, !DIExpression(), !273)
  br label %while.cond9, !dbg !274

else:                                             ; preds = %while.body
  br label %merge, !dbg !275

merge:                                            ; preds = %else, %while.end11
  %ifval38 = phi i64 [ 0, %while.end11 ], [ 0, %else ], !dbg !275
  %i39 = load i64, ptr %i, align 8, !dbg !276, !tbaa !5
  %add40 = add i64 %i39, 1, !dbg !276
  store i64 %add40, ptr %i, align 8, !dbg !276, !tbaa !5
  br label %while.cond, !dbg !276

while.cond9:                                      ; preds = %merge27, %then
  %k12 = load i64, ptr %k, align 8, !dbg !274, !tbaa !5
  %lt13 = icmp slt i64 %k12, %call8, !dbg !274
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !274
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !274
  br i1 %cond15, label %while.body10, label %while.end11, !dbg !274

while.body10:                                     ; preds = %while.cond9
  %k16 = load i64, ptr %k, align 8, !dbg !277, !tbaa !5
  %call17 = call i64 @use_scan_at(i64 %call5, i64 %k16), !dbg !277
  %u = alloca i64, align 8, !dbg !277
  store i64 %call17, ptr %u, align 8, !dbg !277
    #dbg_declare(ptr %u, !258, !DIExpression(), !278)
  %all_pkg_names18 = load i64, ptr %all_pkg_names, align 8, !dbg !279, !tbaa !5
  %call19 = call i64 @match_use_to_pkg(i64 %call17, i64 %all_pkg_names18), !dbg !279
  %matched = alloca i64, align 8, !dbg !279
  store i64 %call19, ptr %matched, align 8, !dbg !279
    #dbg_declare(ptr %matched, !259, !DIExpression(), !280)
  %streq = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !279
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !279
  %strne = zext i1 %strne.cmp to i64, !dbg !279
  %and.l = trunc i64 %strne to i1, !dbg !279
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !279

while.end11:                                      ; preds = %while.cond9
  br label %merge, !dbg !275

and.rhs:                                          ; preds = %while.body10
  %self_name20 = load i64, ptr %self_name, align 8, !dbg !279, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %call19, i64 %self_name20), !dbg !279
  %strne.cmp22 = icmp eq i64 %streq21, 0, !dbg !279
  %strne23 = zext i1 %strne.cmp22 to i64, !dbg !279
  %and.r = trunc i64 %strne23 to i1, !dbg !279
  br label %and.merge, !dbg !279

and.merge:                                        ; preds = %and.rhs, %while.body10
  %and = phi i64 [ 0, %while.body10 ], [ %strne23, %and.rhs ], !dbg !279
  %cond24 = trunc i64 %and to i1, !dbg !279
  br i1 %cond24, label %then25, label %else26, !dbg !279

then25:                                           ; preds = %and.merge
  %deps28 = load i64, ptr %deps, align 8, !dbg !279, !tbaa !5
  %ref = load ptr, ptr %deps, align 8, !dbg !279, !tbaa !131
  %call29 = call i64 @list_has(ptr %ref, i64 %call19), !dbg !279
  %not.cmp = icmp eq i64 %call29, 0, !dbg !279
  %not = zext i1 %not.cmp to i64, !dbg !279
  %cond30 = trunc i64 %not to i1, !dbg !279
  br i1 %cond30, label %then31, label %else32, !dbg !279

else26:                                           ; preds = %and.merge
  br label %merge27, !dbg !279

merge27:                                          ; preds = %else26, %merge33
  %ifval36 = phi i64 [ %ifval, %merge33 ], [ 0, %else26 ], !dbg !279
  %k37 = load i64, ptr %k, align 8, !dbg !275, !tbaa !5
  %add = add i64 %k37, 1, !dbg !275
  store i64 %add, ptr %k, align 8, !dbg !275, !tbaa !5
  br label %while.cond9, !dbg !275

then31:                                           ; preds = %then25
  %deps34 = load i64, ptr %deps, align 8, !dbg !279, !tbaa !5
  %call35 = call i64 @List.push(i64 %deps34, i64 %call19), !dbg !279
  br label %merge33, !dbg !279

else32:                                           ; preds = %then25
  br label %merge33, !dbg !279

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ %call35, %then31 ], [ 0, %else32 ], !dbg !279
  br label %merge27, !dbg !279
}

define i64 @match_use_to_pkg(i64 %0, i64 %1) !dbg !281 {
entry:
  %u = alloca i64, align 8, !dbg !269
  store i64 %0, ptr %u, align 8, !dbg !269
  %all_pkg_names = alloca i64, align 8, !dbg !269
  store i64 %1, ptr %all_pkg_names, align 8, !dbg !269
  %best = alloca i64, align 8, !dbg !286
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %best, align 8, !dbg !286, !tbaa !5
    #dbg_declare(ptr %best, !283, !DIExpression(), !287)
  %i = alloca i64, align 8, !dbg !288
  store i64 0, ptr %i, align 8, !dbg !288, !tbaa !5
    #dbg_declare(ptr %i, !284, !DIExpression(), !289)
  br label %while.cond, !dbg !290

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !290, !tbaa !5
  %all_pkg_names2 = load i64, ptr %all_pkg_names, align 8, !dbg !290, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %all_pkg_names2), !dbg !290
  %lt = icmp slt i64 %i1, %tlen, !dbg !290
  %lt.i64 = zext i1 %lt to i64, !dbg !290
  %cond = trunc i64 %lt.i64 to i1, !dbg !290
  br i1 %cond, label %while.body, label %while.end, !dbg !290

while.body:                                       ; preds = %while.cond
  %all_pkg_names3 = load i64, ptr %all_pkg_names, align 8, !dbg !291, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !291, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %all_pkg_names3, i64 %i4), !dbg !291
  %pkg = alloca i64, align 8, !dbg !291
  store i64 %tget, ptr %pkg, align 8, !dbg !291
    #dbg_declare(ptr %pkg, !285, !DIExpression(), !292)
  %u5 = load i64, ptr %u, align 8, !dbg !291, !tbaa !5
  %streq = call i64 @str_eq(i64 %u5, i64 %tget), !dbg !291
  %cond6 = trunc i64 %streq to i1, !dbg !291
  br i1 %cond6, label %then, label %else, !dbg !291

while.end:                                        ; preds = %while.cond
  %best51 = load i64, ptr %best, align 8, !dbg !293, !tbaa !5
  ret i64 %best51, !dbg !293

then:                                             ; preds = %while.body
  %call = call i64 @len(i64 %tget), !dbg !291
  %best7 = load i64, ptr %best, align 8, !dbg !291, !tbaa !5
  %call8 = call i64 @len(i64 %best7), !dbg !291
  %gt = icmp sgt i64 %call, %call8, !dbg !291
  %gt.i64 = zext i1 %gt to i64, !dbg !291
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !291
  br i1 %cond9, label %then10, label %else11, !dbg !291

else:                                             ; preds = %while.body
  %u13 = load i64, ptr %u, align 8, !dbg !294, !tbaa !5
  %call14 = call i64 @len(i64 %u13), !dbg !294
  %call15 = call i64 @len(i64 %tget), !dbg !294
  %gt16 = icmp sgt i64 %call14, %call15, !dbg !294
  %gt.i6417 = zext i1 %gt16 to i64, !dbg !294
  %cond18 = trunc i64 %gt.i6417 to i1, !dbg !294
  br i1 %cond18, label %then19, label %else20, !dbg !294

merge:                                            ; preds = %merge21, %merge12
  %ifval49 = phi i64 [ %ifval, %merge12 ], [ %ifval48, %merge21 ], !dbg !295
  %i50 = load i64, ptr %i, align 8, !dbg !296, !tbaa !5
  %add = add i64 %i50, 1, !dbg !296
  store i64 %add, ptr %i, align 8, !dbg !296, !tbaa !5
  br label %while.cond, !dbg !296

then10:                                           ; preds = %then
  store i64 %tget, ptr %best, align 8, !dbg !294, !tbaa !5
  br label %merge12, !dbg !294

else11:                                           ; preds = %then
  br label %merge12, !dbg !294

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %tget, %then10 ], [ 0, %else11 ], !dbg !294
  br label %merge, !dbg !294

then19:                                           ; preds = %else
  %u22 = load i64, ptr %u, align 8, !dbg !294, !tbaa !5
  %call23 = call i64 @len(i64 %tget), !dbg !294
  %call24 = call i64 @slice(i64 %u22, i64 0, i64 %call23), !dbg !294
  %streq25 = call i64 @str_eq(i64 %call24, i64 %tget), !dbg !294
  %cond26 = trunc i64 %streq25 to i1, !dbg !294
  br i1 %cond26, label %then27, label %else28, !dbg !294

else20:                                           ; preds = %else
  br label %merge21, !dbg !295

merge21:                                          ; preds = %else20, %merge29
  %ifval48 = phi i64 [ %ifval47, %merge29 ], [ 0, %else20 ], !dbg !295
  br label %merge, !dbg !295

then27:                                           ; preds = %then19
  %u30 = load i64, ptr %u, align 8, !dbg !294, !tbaa !5
  %call31 = call i64 @len(i64 %tget), !dbg !294
  %chr = call i64 @byte_at(i64 %u30, i64 %call31), !dbg !294
  %eq = icmp eq i64 %chr, 46, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %cond32 = trunc i64 %eq.i64 to i1, !dbg !294
  br i1 %cond32, label %then33, label %else34, !dbg !294

else28:                                           ; preds = %then19
  br label %merge29, !dbg !295

merge29:                                          ; preds = %else28, %merge35
  %ifval47 = phi i64 [ %ifval46, %merge35 ], [ 0, %else28 ], !dbg !295
  br label %merge21, !dbg !295

then33:                                           ; preds = %then27
  %call36 = call i64 @len(i64 %tget), !dbg !294
  %best37 = load i64, ptr %best, align 8, !dbg !294, !tbaa !5
  %call38 = call i64 @len(i64 %best37), !dbg !294
  %gt39 = icmp sgt i64 %call36, %call38, !dbg !294
  %gt.i6440 = zext i1 %gt39 to i64, !dbg !294
  %cond41 = trunc i64 %gt.i6440 to i1, !dbg !294
  br i1 %cond41, label %then42, label %else43, !dbg !294

else34:                                           ; preds = %then27
  br label %merge35, !dbg !295

merge35:                                          ; preds = %else34, %merge44
  %ifval46 = phi i64 [ %ifval45, %merge44 ], [ 0, %else34 ], !dbg !295
  br label %merge29, !dbg !295

then42:                                           ; preds = %then33
  store i64 %tget, ptr %best, align 8, !dbg !295, !tbaa !5
  br label %merge44, !dbg !295

else43:                                           ; preds = %then33
  br label %merge44, !dbg !295

merge44:                                          ; preds = %else43, %then42
  %ifval45 = phi i64 [ %tget, %then42 ], [ 0, %else43 ], !dbg !295
  br label %merge35, !dbg !295
}

define internal i64 @proc_run_local(i64 %0) !dbg !297 {
entry:
  %argv = alloca i64, align 8, !dbg !293
  store i64 %0, ptr %argv, align 8, !dbg !293
  %argv1 = load i64, ptr %argv, align 8, !dbg !293, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %argv1), !dbg !293
  %eq = icmp eq i64 %tlen, 0, !dbg !293
  %eq.i64 = zext i1 %eq to i64, !dbg !293
  %cond = trunc i64 %eq.i64 to i1, !dbg !293
  br i1 %cond, label %then, label %else, !dbg !293

then:                                             ; preds = %entry
  ret i64 127, !dbg !300

else:                                             ; preds = %entry
  br label %merge, !dbg !300

merge:                                            ; preds = %else
  %argv2 = load i64, ptr %argv, align 8, !dbg !301, !tbaa !5
  %call = call i64 @proc_spawn_local(i64 %argv2), !dbg !301
  %pid = alloca i64, align 8, !dbg !301
  store i64 %call, ptr %pid, align 8, !dbg !301
    #dbg_declare(ptr %pid, !299, !DIExpression(), !302)
  %eq3 = icmp eq i64 %call, -1, !dbg !301
  %eq.i644 = zext i1 %eq3 to i64, !dbg !301
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !301
  br i1 %cond5, label %then6, label %else7, !dbg !301

then6:                                            ; preds = %merge
  ret i64 -1, !dbg !303

else7:                                            ; preds = %merge
  br label %merge8, !dbg !303

merge8:                                           ; preds = %else7
  %lt = icmp slt i64 %call, 0, !dbg !303
  %lt.i64 = zext i1 %lt to i64, !dbg !303
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !303
  br i1 %cond9, label %then10, label %else11, !dbg !303

then10:                                           ; preds = %merge8
  ret i64 127, !dbg !304

else11:                                           ; preds = %merge8
  br label %merge12, !dbg !304

merge12:                                          ; preds = %else11
  %call13 = call i64 @proc_wait_blocking(i64 %call), !dbg !305
  ret i64 %call13, !dbg !305
}

define i64 @default_velac_path() !dbg !306 {
entry:
  %call = call i64 @getenv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !310
  %env = alloca i64, align 8, !dbg !310
  store i64 %call, ptr %env, align 8, !dbg !310
    #dbg_declare(ptr %env, !308, !DIExpression(), !311)
  %ne = icmp ne i64 %call, 0, !dbg !310
  %ne.i64 = zext i1 %ne to i64, !dbg !310
  %cond = trunc i64 %ne.i64 to i1, !dbg !310
  br i1 %cond, label %then, label %else, !dbg !310

then:                                             ; preds = %entry
  %call1 = call i64 @__libc_strlen(i64 %call), !dbg !312
  %len = alloca i64, align 8, !dbg !312
  store i64 %call1, ptr %len, align 8, !dbg !312
    #dbg_declare(ptr %len, !309, !DIExpression(), !313)
  %gt = icmp sgt i64 %call1, 0, !dbg !312
  %gt.i64 = zext i1 %gt to i64, !dbg !312
  %cond2 = trunc i64 %gt.i64 to i1, !dbg !312
  br i1 %cond2, label %then3, label %else4, !dbg !312

else:                                             ; preds = %entry
  br label %merge, !dbg !314

merge:                                            ; preds = %else, %merge5
  %ifval = phi i64 [ 0, %merge5 ], [ 0, %else ], !dbg !314
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !315

then3:                                            ; preds = %then
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call, i64 %call1), !dbg !314
  ret i64 %strlit, !dbg !314

else4:                                            ; preds = %then
  br label %merge5, !dbg !314

merge5:                                           ; preds = %else4
  br label %merge, !dbg !314
}

declare i64 @__vela_string_from_ptr_len(i64, i64)

define i64 @run_mod_build(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9) !dbg !316 {
entry:
  %project_root = alloca i64, align 8, !dbg !315
  store i64 %0, ptr %project_root, align 8, !dbg !315
  %out_dir_in = alloca i64, align 8, !dbg !315
  store i64 %1, ptr %out_dir_in, align 8, !dbg !315
  %cache_dir = alloca i64, align 8, !dbg !315
  store i64 %2, ptr %cache_dir, align 8, !dbg !315
  %velac_path = alloca i64, align 8, !dbg !315
  store i64 %3, ptr %velac_path, align 8, !dbg !315
  %dry_run = alloca i64, align 8, !dbg !315
  store i64 %4, ptr %dry_run, align 8, !dbg !315
  %verbose = alloca i64, align 8, !dbg !315
  store i64 %5, ptr %verbose, align 8, !dbg !315
  %jobs = alloca i64, align 8, !dbg !315
  store i64 %6, ptr %jobs, align 8, !dbg !315
  %rbe_enabled = alloca i64, align 8, !dbg !315
  store i64 %7, ptr %rbe_enabled, align 8, !dbg !315
  %rbe_config_path = alloca i64, align 8, !dbg !315
  store i64 %8, ptr %rbe_config_path, align 8, !dbg !315
  %rbe_worker_specs = alloca i64, align 8, !dbg !315
  store i64 %9, ptr %rbe_worker_specs, align 8, !dbg !315
  %r = alloca i64, align 8, !dbg !360
  %call = call i64 @empty_result(), !dbg !360
  store i64 %call, ptr %r, align 8, !dbg !360, !tbaa !5
    #dbg_declare(ptr %r, !318, !DIExpression(), !361)
  %out_dir = alloca i64, align 8, !dbg !362
  %out_dir_in1 = load i64, ptr %out_dir_in, align 8, !dbg !362, !tbaa !5
  store i64 %out_dir_in1, ptr %out_dir, align 8, !dbg !362, !tbaa !5
    #dbg_declare(ptr %out_dir, !319, !DIExpression(), !363)
  %out_dir2 = load i64, ptr %out_dir, align 8, !dbg !362, !tbaa !5
  %streq = call i64 @str_eq(i64 %out_dir2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !362
  %cond = trunc i64 %streq to i1, !dbg !362
  br i1 %cond, label %then, label %else, !dbg !362

then:                                             ; preds = %entry
  %project_root3 = load i64, ptr %project_root, align 8, !dbg !364, !tbaa !5
  %call4 = call i64 @mb_concat(i64 %project_root3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !364
  store i64 %call4, ptr %out_dir, align 8, !dbg !364, !tbaa !5
  br label %merge, !dbg !364

else:                                             ; preds = %entry
  br label %merge, !dbg !364

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !364
  %project_root5 = load i64, ptr %project_root, align 8, !dbg !365, !tbaa !5
  %call6 = call i64 @mb_concat(i64 %project_root5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !365
  %manifest_path = alloca i64, align 8, !dbg !365
  store i64 %call6, ptr %manifest_path, align 8, !dbg !365
    #dbg_declare(ptr %manifest_path, !320, !DIExpression(), !366)
  %call7 = call i64 @read_manifest_from_path(i64 %call6), !dbg !367
  %m = alloca i64, align 8, !dbg !367
  store i64 %call7, ptr %m, align 8, !dbg !367
    #dbg_declare(ptr %m, !321, !DIExpression(), !368)
  %call8 = call i64 @manifest_parse_ok(i64 %call7), !dbg !367
  %not.cmp = icmp eq i64 %call8, 0, !dbg !367
  %not = zext i1 %not.cmp to i64, !dbg !367
  %cond9 = trunc i64 %not to i1, !dbg !367
  br i1 %cond9, label %then10, label %else11, !dbg !367

then10:                                           ; preds = %merge
  %call13 = call i64 @manifest_parse_error_msg(i64 %call7), !dbg !369
  %call14 = call i64 @mb_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call13), !dbg !369
  %r15 = load i64, ptr %r, align 8, !dbg !369, !tbaa !5
  %s.ptr = inttoptr i64 %r15 to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !369
  store i64 %call14, ptr %field, align 8, !dbg !369
  %r16 = load i64, ptr %r, align 8, !dbg !370, !tbaa !5
  ret i64 %r16, !dbg !370

else11:                                           ; preds = %merge
  br label %merge12, !dbg !370

merge12:                                          ; preds = %else11
  %call17 = call i64 @manifest_parse_module_path(i64 %call7), !dbg !371
  %module_path = alloca i64, align 8, !dbg !371
  store i64 %call17, ptr %module_path, align 8, !dbg !371
    #dbg_declare(ptr %module_path, !322, !DIExpression(), !372)
  %src_root = alloca i64, align 8, !dbg !373
  %project_root18 = load i64, ptr %project_root, align 8, !dbg !373, !tbaa !5
  %call19 = call i64 @mb_concat(i64 %project_root18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !373
  store i64 %call19, ptr %src_root, align 8, !dbg !373, !tbaa !5
    #dbg_declare(ptr %src_root, !323, !DIExpression(), !374)
  %src_root20 = load i64, ptr %src_root, align 8, !dbg !373, !tbaa !5
  %call21 = call i64 @fs_dir_exists(i64 %src_root20), !dbg !373
  %not.cmp22 = icmp eq i64 %call21, 0, !dbg !373
  %not23 = zext i1 %not.cmp22 to i64, !dbg !373
  %cond24 = trunc i64 %not23 to i1, !dbg !373
  br i1 %cond24, label %then25, label %else26, !dbg !373

then25:                                           ; preds = %merge12
  %project_root28 = load i64, ptr %project_root, align 8, !dbg !375, !tbaa !5
  store i64 %project_root28, ptr %src_root, align 8, !dbg !375, !tbaa !5
  br label %merge27, !dbg !375

else26:                                           ; preds = %merge12
  br label %merge27, !dbg !375

merge27:                                          ; preds = %else26, %then25
  %ifval29 = phi i64 [ %project_root28, %then25 ], [ 0, %else26 ], !dbg !375
  %pkg_names = alloca i64, align 8, !dbg !376
  %call30 = call i64 @List.new(), !dbg !376
  store i64 %call30, ptr %pkg_names, align 8, !dbg !376, !tbaa !5
    #dbg_declare(ptr %pkg_names, !324, !DIExpression(), !377)
  %pkg_src_count = alloca i64, align 8, !dbg !378
  %call31 = call i64 @List.new(), !dbg !378
  store i64 %call31, ptr %pkg_src_count, align 8, !dbg !378, !tbaa !5
    #dbg_declare(ptr %pkg_src_count, !325, !DIExpression(), !379)
  %pkg_src_flat = alloca i64, align 8, !dbg !380
  %call32 = call i64 @List.new(), !dbg !380
  store i64 %call32, ptr %pkg_src_flat, align 8, !dbg !380, !tbaa !5
    #dbg_declare(ptr %pkg_src_flat, !326, !DIExpression(), !381)
  %src_root33 = load i64, ptr %src_root, align 8, !dbg !380, !tbaa !5
  %pkg_names34 = load i64, ptr %pkg_names, align 8, !dbg !380, !tbaa !5
  %ref = load ptr, ptr %pkg_names, align 8, !dbg !380, !tbaa !131
  %pkg_src_count35 = load i64, ptr %pkg_src_count, align 8, !dbg !380, !tbaa !5
  %ref36 = load ptr, ptr %pkg_src_count, align 8, !dbg !380, !tbaa !131
  %pkg_src_flat37 = load i64, ptr %pkg_src_flat, align 8, !dbg !380, !tbaa !5
  %ref38 = load ptr, ptr %pkg_src_flat, align 8, !dbg !380, !tbaa !131
  %call39 = call i64 @collect_packages(i64 %src_root33, i64 %call17, ptr %ref, ptr %ref36, ptr %ref38), !dbg !380
  %not.cmp40 = icmp eq i64 %call39, 0, !dbg !380
  %not41 = zext i1 %not.cmp40 to i64, !dbg !380
  %cond42 = trunc i64 %not41 to i1, !dbg !380
  br i1 %cond42, label %then43, label %else44, !dbg !380

then43:                                           ; preds = %merge27
  %r46 = load i64, ptr %r, align 8, !dbg !382, !tbaa !5
  %s.ptr47 = inttoptr i64 %r46 to ptr, !dbg !382
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !382
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field48, align 8, !dbg !382
  %r49 = load i64, ptr %r, align 8, !dbg !383, !tbaa !5
  ret i64 %r49, !dbg !383

else44:                                           ; preds = %merge27
  br label %merge45, !dbg !383

merge45:                                          ; preds = %else44
  %pkg_names50 = load i64, ptr %pkg_names, align 8, !dbg !383, !tbaa !5
  %call51 = call i64 @List.len(i64 %pkg_names50), !dbg !383
  %eq = icmp eq i64 %call51, 0, !dbg !383
  %eq.i64 = zext i1 %eq to i64, !dbg !383
  %cond52 = trunc i64 %eq.i64 to i1, !dbg !383
  br i1 %cond52, label %then53, label %else54, !dbg !383

then53:                                           ; preds = %merge45
  %r56 = load i64, ptr %r, align 8, !dbg !384, !tbaa !5
  %s.ptr57 = inttoptr i64 %r56 to ptr, !dbg !384
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !384
  store i64 1, ptr %field58, align 8, !dbg !384
  %r59 = load i64, ptr %r, align 8, !dbg !385, !tbaa !5
  %s.ptr60 = inttoptr i64 %r59 to ptr, !dbg !385
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !385
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field61, align 8, !dbg !385
  %r62 = load i64, ptr %r, align 8, !dbg !386, !tbaa !5
  ret i64 %r62, !dbg !386

else54:                                           ; preds = %merge45
  br label %merge55, !dbg !386

merge55:                                          ; preds = %else54
  %project_root63 = load i64, ptr %project_root, align 8, !dbg !387, !tbaa !5
  %call64 = call i64 @pd_resolve_path_deps(i64 %project_root63, i64 %call7), !dbg !387
  %pd = alloca i64, align 8, !dbg !387
  store i64 %call64, ptr %pd, align 8, !dbg !387
    #dbg_declare(ptr %pd, !327, !DIExpression(), !388)
  %call65 = call i64 @pd_ok(i64 %call64), !dbg !387
  %not.cmp66 = icmp eq i64 %call65, 0, !dbg !387
  %not67 = zext i1 %not.cmp66 to i64, !dbg !387
  %cond68 = trunc i64 %not67 to i1, !dbg !387
  br i1 %cond68, label %then69, label %else70, !dbg !387

then69:                                           ; preds = %merge55
  %call72 = call i64 @pd_error_msg(i64 %call64), !dbg !389
  %r73 = load i64, ptr %r, align 8, !dbg !389, !tbaa !5
  %s.ptr74 = inttoptr i64 %r73 to ptr, !dbg !389
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !389
  store i64 %call72, ptr %field75, align 8, !dbg !389
  %r76 = load i64, ptr %r, align 8, !dbg !390, !tbaa !5
  ret i64 %r76, !dbg !390

else70:                                           ; preds = %merge55
  br label %merge71, !dbg !390

merge71:                                          ; preds = %else70
  %call77 = call i64 @pd_pkg_count(i64 %call64), !dbg !391
  %pd_count = alloca i64, align 8, !dbg !391
  store i64 %call77, ptr %pd_count, align 8, !dbg !391
    #dbg_declare(ptr %pd_count, !328, !DIExpression(), !392)
  %pdi = alloca i64, align 8, !dbg !393
  store i64 0, ptr %pdi, align 8, !dbg !393, !tbaa !5
    #dbg_declare(ptr %pdi, !329, !DIExpression(), !394)
  br label %while.cond, !dbg !395

while.cond:                                       ; preds = %merge90, %merge71
  %pdi78 = load i64, ptr %pdi, align 8, !dbg !395, !tbaa !5
  %lt = icmp slt i64 %pdi78, %call77, !dbg !395
  %lt.i64 = zext i1 %lt to i64, !dbg !395
  %cond79 = trunc i64 %lt.i64 to i1, !dbg !395
  br i1 %cond79, label %while.body, label %while.end, !dbg !395

while.body:                                       ; preds = %while.cond
  %pdi80 = load i64, ptr %pdi, align 8, !dbg !396, !tbaa !5
  %call81 = call i64 @pd_pkg_name(i64 %call64, i64 %pdi80), !dbg !396
  %pd_name = alloca i64, align 8, !dbg !396
  store i64 %call81, ptr %pd_name, align 8, !dbg !396
    #dbg_declare(ptr %pd_name, !330, !DIExpression(), !397)
  %pkg_names82 = load i64, ptr %pkg_names, align 8, !dbg !396, !tbaa !5
  %ref83 = load ptr, ptr %pkg_names, align 8, !dbg !396, !tbaa !131
  %call84 = call i64 @list_has(ptr %ref83, i64 %call81), !dbg !396
  %not.cmp85 = icmp eq i64 %call84, 0, !dbg !396
  %not86 = zext i1 %not.cmp85 to i64, !dbg !396
  %cond87 = trunc i64 %not86 to i1, !dbg !396
  br i1 %cond87, label %then88, label %else89, !dbg !396

while.end:                                        ; preds = %while.cond
  %project_uses = alloca i64, align 8, !dbg !398
  %call113 = call i64 @List.new(), !dbg !398
  store i64 %call113, ptr %project_uses, align 8, !dbg !398, !tbaa !5
    #dbg_declare(ptr %project_uses, !333, !DIExpression(), !399)
  %ui = alloca i64, align 8, !dbg !400
  store i64 0, ptr %ui, align 8, !dbg !400, !tbaa !5
    #dbg_declare(ptr %ui, !334, !DIExpression(), !401)
  br label %while.cond114, !dbg !402

then88:                                           ; preds = %while.body
  %pkg_names91 = load i64, ptr %pkg_names, align 8, !dbg !396, !tbaa !5
  %call92 = call i64 @List.push(i64 %pkg_names91, i64 %call81), !dbg !396
  %pdi93 = load i64, ptr %pdi, align 8, !dbg !403, !tbaa !5
  %call94 = call i64 @pd_pkg_src_count(i64 %call64, i64 %pdi93), !dbg !403
  %pd_sc = alloca i64, align 8, !dbg !403
  store i64 %call94, ptr %pd_sc, align 8, !dbg !403
    #dbg_declare(ptr %pd_sc, !331, !DIExpression(), !404)
  %pkg_src_count95 = load i64, ptr %pkg_src_count, align 8, !dbg !403, !tbaa !5
  %call96 = call i64 @List.push(i64 %pkg_src_count95, i64 %call94), !dbg !403
  %pds = alloca i64, align 8, !dbg !405
  store i64 0, ptr %pds, align 8, !dbg !405, !tbaa !5
    #dbg_declare(ptr %pds, !332, !DIExpression(), !406)
  br label %while.cond97, !dbg !407

else89:                                           ; preds = %while.body
  br label %merge90, !dbg !408

merge90:                                          ; preds = %else89, %while.end99
  %ifval110 = phi i64 [ 0, %while.end99 ], [ 0, %else89 ], !dbg !408
  %pdi111 = load i64, ptr %pdi, align 8, !dbg !409, !tbaa !5
  %add112 = add i64 %pdi111, 1, !dbg !409
  store i64 %add112, ptr %pdi, align 8, !dbg !409, !tbaa !5
  br label %while.cond, !dbg !409

while.cond97:                                     ; preds = %while.body98, %then88
  %pds100 = load i64, ptr %pds, align 8, !dbg !407, !tbaa !5
  %lt101 = icmp slt i64 %pds100, %call94, !dbg !407
  %lt.i64102 = zext i1 %lt101 to i64, !dbg !407
  %cond103 = trunc i64 %lt.i64102 to i1, !dbg !407
  br i1 %cond103, label %while.body98, label %while.end99, !dbg !407

while.body98:                                     ; preds = %while.cond97
  %pkg_src_flat104 = load i64, ptr %pkg_src_flat, align 8, !dbg !407, !tbaa !5
  %pdi105 = load i64, ptr %pdi, align 8, !dbg !407, !tbaa !5
  %pds106 = load i64, ptr %pds, align 8, !dbg !407, !tbaa !5
  %call107 = call i64 @pd_pkg_src_at(i64 %call64, i64 %pdi105, i64 %pds106), !dbg !407
  %call108 = call i64 @List.push(i64 %pkg_src_flat104, i64 %call107), !dbg !407
  %pds109 = load i64, ptr %pds, align 8, !dbg !408, !tbaa !5
  %add = add i64 %pds109, 1, !dbg !408
  store i64 %add, ptr %pds, align 8, !dbg !408, !tbaa !5
  br label %while.cond97, !dbg !408

while.end99:                                      ; preds = %while.cond97
  br label %merge90, !dbg !408

while.cond114:                                    ; preds = %merge130, %while.end
  %ui117 = load i64, ptr %ui, align 8, !dbg !402, !tbaa !5
  %pkg_src_flat118 = load i64, ptr %pkg_src_flat, align 8, !dbg !402, !tbaa !5
  %call119 = call i64 @List.len(i64 %pkg_src_flat118), !dbg !402
  %lt120 = icmp slt i64 %ui117, %call119, !dbg !402
  %lt.i64121 = zext i1 %lt120 to i64, !dbg !402
  %cond122 = trunc i64 %lt.i64121 to i1, !dbg !402
  br i1 %cond122, label %while.body115, label %while.end116, !dbg !402

while.body115:                                    ; preds = %while.cond114
  %pkg_src_flat123 = load i64, ptr %pkg_src_flat, align 8, !dbg !410, !tbaa !5
  %ui124 = load i64, ptr %ui, align 8, !dbg !410, !tbaa !5
  %idx = call i64 @List.__index(i64 %pkg_src_flat123, i64 %ui124), !dbg !410
  %sp = alloca i64, align 8, !dbg !410
  store i64 %idx, ptr %sp, align 8, !dbg !410
    #dbg_declare(ptr %sp, !335, !DIExpression(), !411)
  %call125 = call i64 @scan_uses_in_file(i64 %idx), !dbg !412
  %us = alloca i64, align 8, !dbg !412
  store i64 %call125, ptr %us, align 8, !dbg !412
    #dbg_declare(ptr %us, !336, !DIExpression(), !413)
  %call126 = call i64 @use_scan_ok(i64 %call125), !dbg !412
  %cond127 = trunc i64 %call126 to i1, !dbg !412
  br i1 %cond127, label %then128, label %else129, !dbg !412

while.end116:                                     ; preds = %while.cond114
  %project_root158 = load i64, ptr %project_root, align 8, !dbg !414, !tbaa !5
  %pkg_names159 = load i64, ptr %pkg_names, align 8, !dbg !414, !tbaa !5
  %ref160 = load ptr, ptr %pkg_names, align 8, !dbg !414, !tbaa !131
  %project_uses161 = load i64, ptr %project_uses, align 8, !dbg !414, !tbaa !5
  %ref162 = load ptr, ptr %project_uses, align 8, !dbg !414, !tbaa !131
  %call163 = call i64 @ext_resolve_externals(i64 %project_root158, ptr %ref160, ptr %ref162), !dbg !414
  %ext = alloca i64, align 8, !dbg !414
  store i64 %call163, ptr %ext, align 8, !dbg !414
    #dbg_declare(ptr %ext, !340, !DIExpression(), !415)
  %call164 = call i64 @ext_ok(i64 %call163), !dbg !414
  %not.cmp165 = icmp eq i64 %call164, 0, !dbg !414
  %not166 = zext i1 %not.cmp165 to i64, !dbg !414
  %cond167 = trunc i64 %not166 to i1, !dbg !414
  br i1 %cond167, label %then168, label %else169, !dbg !414

then128:                                          ; preds = %while.body115
  %call131 = call i64 @use_scan_count(i64 %call125), !dbg !416
  %uc = alloca i64, align 8, !dbg !416
  store i64 %call131, ptr %uc, align 8, !dbg !416
    #dbg_declare(ptr %uc, !337, !DIExpression(), !417)
  %k = alloca i64, align 8, !dbg !418
  store i64 0, ptr %k, align 8, !dbg !418, !tbaa !5
    #dbg_declare(ptr %k, !338, !DIExpression(), !419)
  br label %while.cond132, !dbg !420

else129:                                          ; preds = %while.body115
  br label %merge130, !dbg !421

merge130:                                         ; preds = %else129, %while.end134
  %ifval155 = phi i64 [ 0, %while.end134 ], [ 0, %else129 ], !dbg !421
  %ui156 = load i64, ptr %ui, align 8, !dbg !422, !tbaa !5
  %add157 = add i64 %ui156, 1, !dbg !422
  store i64 %add157, ptr %ui, align 8, !dbg !422, !tbaa !5
  br label %while.cond114, !dbg !422

while.cond132:                                    ; preds = %merge149, %then128
  %k135 = load i64, ptr %k, align 8, !dbg !420, !tbaa !5
  %lt136 = icmp slt i64 %k135, %call131, !dbg !420
  %lt.i64137 = zext i1 %lt136 to i64, !dbg !420
  %cond138 = trunc i64 %lt.i64137 to i1, !dbg !420
  br i1 %cond138, label %while.body133, label %while.end134, !dbg !420

while.body133:                                    ; preds = %while.cond132
  %k139 = load i64, ptr %k, align 8, !dbg !423, !tbaa !5
  %call140 = call i64 @use_scan_at(i64 %call125, i64 %k139), !dbg !423
  %u = alloca i64, align 8, !dbg !423
  store i64 %call140, ptr %u, align 8, !dbg !423
    #dbg_declare(ptr %u, !339, !DIExpression(), !424)
  %project_uses141 = load i64, ptr %project_uses, align 8, !dbg !423, !tbaa !5
  %ref142 = load ptr, ptr %project_uses, align 8, !dbg !423, !tbaa !131
  %call143 = call i64 @list_has(ptr %ref142, i64 %call140), !dbg !423
  %not.cmp144 = icmp eq i64 %call143, 0, !dbg !423
  %not145 = zext i1 %not.cmp144 to i64, !dbg !423
  %cond146 = trunc i64 %not145 to i1, !dbg !423
  br i1 %cond146, label %then147, label %else148, !dbg !423

while.end134:                                     ; preds = %while.cond132
  br label %merge130, !dbg !421

then147:                                          ; preds = %while.body133
  %project_uses150 = load i64, ptr %project_uses, align 8, !dbg !423, !tbaa !5
  %call151 = call i64 @List.push(i64 %project_uses150, i64 %call140), !dbg !423
  br label %merge149, !dbg !423

else148:                                          ; preds = %while.body133
  br label %merge149, !dbg !423

merge149:                                         ; preds = %else148, %then147
  %ifval152 = phi i64 [ %call151, %then147 ], [ 0, %else148 ], !dbg !423
  %k153 = load i64, ptr %k, align 8, !dbg !421, !tbaa !5
  %add154 = add i64 %k153, 1, !dbg !421
  store i64 %add154, ptr %k, align 8, !dbg !421, !tbaa !5
  br label %while.cond132, !dbg !421

then168:                                          ; preds = %while.end116
  %call171 = call i64 @ext_error_msg(i64 %call163), !dbg !425
  %r172 = load i64, ptr %r, align 8, !dbg !425, !tbaa !5
  %s.ptr173 = inttoptr i64 %r172 to ptr, !dbg !425
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 1, !dbg !425
  store i64 %call171, ptr %field174, align 8, !dbg !425
  %r175 = load i64, ptr %r, align 8, !dbg !426, !tbaa !5
  ret i64 %r175, !dbg !426

else169:                                          ; preds = %while.end116
  br label %merge170, !dbg !426

merge170:                                         ; preds = %else169
  %all_pkg_names = alloca i64, align 8, !dbg !427
  %call176 = call i64 @List.new(), !dbg !427
  store i64 %call176, ptr %all_pkg_names, align 8, !dbg !427, !tbaa !5
    #dbg_declare(ptr %all_pkg_names, !341, !DIExpression(), !428)
  %pn = alloca i64, align 8, !dbg !429
  store i64 0, ptr %pn, align 8, !dbg !429, !tbaa !5
    #dbg_declare(ptr %pn, !342, !DIExpression(), !430)
  br label %while.cond177, !dbg !431

while.cond177:                                    ; preds = %while.body178, %merge170
  %pn180 = load i64, ptr %pn, align 8, !dbg !431, !tbaa !5
  %pkg_names181 = load i64, ptr %pkg_names, align 8, !dbg !431, !tbaa !5
  %call182 = call i64 @List.len(i64 %pkg_names181), !dbg !431
  %lt183 = icmp slt i64 %pn180, %call182, !dbg !431
  %lt.i64184 = zext i1 %lt183 to i64, !dbg !431
  %cond185 = trunc i64 %lt.i64184 to i1, !dbg !431
  br i1 %cond185, label %while.body178, label %while.end179, !dbg !431

while.body178:                                    ; preds = %while.cond177
  %all_pkg_names186 = load i64, ptr %all_pkg_names, align 8, !dbg !431, !tbaa !5
  %pkg_names187 = load i64, ptr %pkg_names, align 8, !dbg !431, !tbaa !5
  %pn188 = load i64, ptr %pn, align 8, !dbg !431, !tbaa !5
  %idx189 = call i64 @List.__index(i64 %pkg_names187, i64 %pn188), !dbg !431
  %call190 = call i64 @List.push(i64 %all_pkg_names186, i64 %idx189), !dbg !431
  %pn191 = load i64, ptr %pn, align 8, !dbg !432, !tbaa !5
  %add192 = add i64 %pn191, 1, !dbg !432
  store i64 %add192, ptr %pn, align 8, !dbg !432, !tbaa !5
  br label %while.cond177, !dbg !432

while.end179:                                     ; preds = %while.cond177
  %call193 = call i64 @ext_unit_count(i64 %call163), !dbg !433
  %ext_n = alloca i64, align 8, !dbg !433
  store i64 %call193, ptr %ext_n, align 8, !dbg !433
    #dbg_declare(ptr %ext_n, !343, !DIExpression(), !434)
  %en = alloca i64, align 8, !dbg !435
  store i64 0, ptr %en, align 8, !dbg !435, !tbaa !5
    #dbg_declare(ptr %en, !344, !DIExpression(), !436)
  br label %while.cond194, !dbg !437

while.cond194:                                    ; preds = %while.body195, %while.end179
  %en197 = load i64, ptr %en, align 8, !dbg !437, !tbaa !5
  %lt198 = icmp slt i64 %en197, %call193, !dbg !437
  %lt.i64199 = zext i1 %lt198 to i64, !dbg !437
  %cond200 = trunc i64 %lt.i64199 to i1, !dbg !437
  br i1 %cond200, label %while.body195, label %while.end196, !dbg !437

while.body195:                                    ; preds = %while.cond194
  %all_pkg_names201 = load i64, ptr %all_pkg_names, align 8, !dbg !437, !tbaa !5
  %en202 = load i64, ptr %en, align 8, !dbg !437, !tbaa !5
  %call203 = call i64 @ext_unit_name(i64 %call163, i64 %en202), !dbg !437
  %call204 = call i64 @List.push(i64 %all_pkg_names201, i64 %call203), !dbg !437
  %en205 = load i64, ptr %en, align 8, !dbg !438, !tbaa !5
  %add206 = add i64 %en205, 1, !dbg !438
  store i64 %add206, ptr %en, align 8, !dbg !438, !tbaa !5
  br label %while.cond194, !dbg !438

while.end196:                                     ; preds = %while.cond194
  %plan = alloca i64, align 8, !dbg !439
  %call207 = call i64 @empty_build_plan(), !dbg !439
  store i64 %call207, ptr %plan, align 8, !dbg !439, !tbaa !5
    #dbg_declare(ptr %plan, !345, !DIExpression(), !440)
  %plan208 = load i64, ptr %plan, align 8, !dbg !439, !tbaa !5
  %ref209 = load ptr, ptr %plan, align 8, !dbg !439, !tbaa !131
  %project_root210 = load i64, ptr %project_root, align 8, !dbg !439, !tbaa !5
  %out_dir211 = load i64, ptr %out_dir, align 8, !dbg !439, !tbaa !5
  %cache_dir212 = load i64, ptr %cache_dir, align 8, !dbg !439, !tbaa !5
  %call213 = call i64 @build_plan_set_paths(ptr %ref209, i64 %project_root210, i64 %out_dir211, i64 %cache_dir212), !dbg !439
  %src_base = alloca i64, align 8, !dbg !441
  store i64 0, ptr %src_base, align 8, !dbg !441, !tbaa !5
    #dbg_declare(ptr %src_base, !346, !DIExpression(), !442)
  %p = alloca i64, align 8, !dbg !443
  store i64 0, ptr %p, align 8, !dbg !443, !tbaa !5
    #dbg_declare(ptr %p, !347, !DIExpression(), !444)
  br label %while.cond214, !dbg !445

while.cond214:                                    ; preds = %while.end232, %while.end196
  %p217 = load i64, ptr %p, align 8, !dbg !445, !tbaa !5
  %pkg_names218 = load i64, ptr %pkg_names, align 8, !dbg !445, !tbaa !5
  %call219 = call i64 @List.len(i64 %pkg_names218), !dbg !445
  %lt220 = icmp slt i64 %p217, %call219, !dbg !445
  %lt.i64221 = zext i1 %lt220 to i64, !dbg !445
  %cond222 = trunc i64 %lt.i64221 to i1, !dbg !445
  br i1 %cond222, label %while.body215, label %while.end216, !dbg !445

while.body215:                                    ; preds = %while.cond214
  %pkg_names223 = load i64, ptr %pkg_names, align 8, !dbg !446, !tbaa !5
  %p224 = load i64, ptr %p, align 8, !dbg !446, !tbaa !5
  %idx225 = call i64 @List.__index(i64 %pkg_names223, i64 %p224), !dbg !446
  %name = alloca i64, align 8, !dbg !446
  store i64 %idx225, ptr %name, align 8, !dbg !446
    #dbg_declare(ptr %name, !348, !DIExpression(), !447)
  %pkg_src_count226 = load i64, ptr %pkg_src_count, align 8, !dbg !448, !tbaa !5
  %p227 = load i64, ptr %p, align 8, !dbg !448, !tbaa !5
  %idx228 = call i64 @List.__index(i64 %pkg_src_count226, i64 %p227), !dbg !448
  %cnt = alloca i64, align 8, !dbg !448
  store i64 %idx228, ptr %cnt, align 8, !dbg !448
    #dbg_declare(ptr %cnt, !349, !DIExpression(), !449)
  %srcs = alloca i64, align 8, !dbg !450
  %call229 = call i64 @List.new(), !dbg !450
  store i64 %call229, ptr %srcs, align 8, !dbg !450, !tbaa !5
    #dbg_declare(ptr %srcs, !350, !DIExpression(), !451)
  %s = alloca i64, align 8, !dbg !452
  store i64 0, ptr %s, align 8, !dbg !452, !tbaa !5
    #dbg_declare(ptr %s, !351, !DIExpression(), !453)
  br label %while.cond230, !dbg !454

while.end216:                                     ; preds = %while.cond214
  %eu = alloca i64, align 8, !dbg !455
  store i64 0, ptr %eu, align 8, !dbg !455, !tbaa !5
    #dbg_declare(ptr %eu, !353, !DIExpression(), !456)
  br label %while.cond260, !dbg !457

while.cond230:                                    ; preds = %while.body231, %while.body215
  %s233 = load i64, ptr %s, align 8, !dbg !454, !tbaa !5
  %lt234 = icmp slt i64 %s233, %idx228, !dbg !454
  %lt.i64235 = zext i1 %lt234 to i64, !dbg !454
  %cond236 = trunc i64 %lt.i64235 to i1, !dbg !454
  br i1 %cond236, label %while.body231, label %while.end232, !dbg !454

while.body231:                                    ; preds = %while.cond230
  %srcs237 = load i64, ptr %srcs, align 8, !dbg !454, !tbaa !5
  %pkg_src_flat238 = load i64, ptr %pkg_src_flat, align 8, !dbg !454, !tbaa !5
  %src_base239 = load i64, ptr %src_base, align 8, !dbg !454, !tbaa !5
  %s240 = load i64, ptr %s, align 8, !dbg !454, !tbaa !5
  %add241 = add i64 %src_base239, %s240, !dbg !454
  %idx242 = call i64 @List.__index(i64 %pkg_src_flat238, i64 %add241), !dbg !454
  %call243 = call i64 @List.push(i64 %srcs237, i64 %idx242), !dbg !454
  %s244 = load i64, ptr %s, align 8, !dbg !458, !tbaa !5
  %add245 = add i64 %s244, 1, !dbg !458
  store i64 %add245, ptr %s, align 8, !dbg !458, !tbaa !5
  br label %while.cond230, !dbg !458

while.end232:                                     ; preds = %while.cond230
  %srcs246 = load i64, ptr %srcs, align 8, !dbg !459, !tbaa !5
  %ref247 = load ptr, ptr %srcs, align 8, !dbg !459, !tbaa !131
  %all_pkg_names248 = load i64, ptr %all_pkg_names, align 8, !dbg !459, !tbaa !5
  %ref249 = load ptr, ptr %all_pkg_names, align 8, !dbg !459, !tbaa !131
  %call250 = call i64 @compute_pkg_deps(ptr %ref247, i64 %idx225, ptr %ref249), !dbg !459
  %deps = alloca i64, align 8, !dbg !459
  store i64 %call250, ptr %deps, align 8, !dbg !459
    #dbg_declare(ptr %deps, !352, !DIExpression(), !460)
  %plan251 = load i64, ptr %plan, align 8, !dbg !459, !tbaa !5
  %ref252 = load ptr, ptr %plan, align 8, !dbg !459, !tbaa !131
  %srcs253 = load i64, ptr %srcs, align 8, !dbg !459, !tbaa !5
  %ref254 = load ptr, ptr %srcs, align 8, !dbg !459, !tbaa !131
  %call255 = call i64 @build_plan_add_unit(ptr %ref252, i64 %idx225, ptr %ref254, i64 %call250), !dbg !459
  %src_base256 = load i64, ptr %src_base, align 8, !dbg !461, !tbaa !5
  %add257 = add i64 %src_base256, %idx228, !dbg !461
  store i64 %add257, ptr %src_base, align 8, !dbg !461, !tbaa !5
  %p258 = load i64, ptr %p, align 8, !dbg !462, !tbaa !5
  %add259 = add i64 %p258, 1, !dbg !462
  store i64 %add259, ptr %p, align 8, !dbg !462, !tbaa !5
  br label %while.cond214, !dbg !462

while.cond260:                                    ; preds = %while.end274, %while.end216
  %eu263 = load i64, ptr %eu, align 8, !dbg !457, !tbaa !5
  %lt264 = icmp slt i64 %eu263, %call193, !dbg !457
  %lt.i64265 = zext i1 %lt264 to i64, !dbg !457
  %cond266 = trunc i64 %lt.i64265 to i1, !dbg !457
  br i1 %cond266, label %while.body261, label %while.end262, !dbg !457

while.body261:                                    ; preds = %while.cond260
  %eu267 = load i64, ptr %eu, align 8, !dbg !463, !tbaa !5
  %call268 = call i64 @ext_unit_name(i64 %call163, i64 %eu267), !dbg !463
  %ename = alloca i64, align 8, !dbg !463
  store i64 %call268, ptr %ename, align 8, !dbg !463
    #dbg_declare(ptr %ename, !354, !DIExpression(), !464)
  %eu269 = load i64, ptr %eu, align 8, !dbg !465, !tbaa !5
  %call270 = call i64 @ext_unit_source_count(i64 %call163, i64 %eu269), !dbg !465
  %esc = alloca i64, align 8, !dbg !465
  store i64 %call270, ptr %esc, align 8, !dbg !465
    #dbg_declare(ptr %esc, !355, !DIExpression(), !466)
  %esrcs = alloca i64, align 8, !dbg !467
  %call271 = call i64 @List.new(), !dbg !467
  store i64 %call271, ptr %esrcs, align 8, !dbg !467, !tbaa !5
    #dbg_declare(ptr %esrcs, !356, !DIExpression(), !468)
  %es = alloca i64, align 8, !dbg !469
  store i64 0, ptr %es, align 8, !dbg !469, !tbaa !5
    #dbg_declare(ptr %es, !357, !DIExpression(), !470)
  br label %while.cond272, !dbg !471

while.end262:                                     ; preds = %while.cond260
  %plan298 = load i64, ptr %plan, align 8, !dbg !472, !tbaa !5
  %ref299 = load ptr, ptr %plan, align 8, !dbg !472, !tbaa !131
  %call300 = call i64 @build_plan_topo_sort(ptr %ref299), !dbg !472
  %ts = alloca i64, align 8, !dbg !472
  store i64 %call300, ptr %ts, align 8, !dbg !472
    #dbg_declare(ptr %ts, !359, !DIExpression(), !473)
  %ne = icmp ne i64 %call300, 0, !dbg !472
  %ne.i64 = zext i1 %ne to i64, !dbg !472
  %cond301 = trunc i64 %ne.i64 to i1, !dbg !472
  br i1 %cond301, label %then302, label %else303, !dbg !472

while.cond272:                                    ; preds = %while.body273, %while.body261
  %es275 = load i64, ptr %es, align 8, !dbg !471, !tbaa !5
  %lt276 = icmp slt i64 %es275, %call270, !dbg !471
  %lt.i64277 = zext i1 %lt276 to i64, !dbg !471
  %cond278 = trunc i64 %lt.i64277 to i1, !dbg !471
  br i1 %cond278, label %while.body273, label %while.end274, !dbg !471

while.body273:                                    ; preds = %while.cond272
  %esrcs279 = load i64, ptr %esrcs, align 8, !dbg !471, !tbaa !5
  %eu280 = load i64, ptr %eu, align 8, !dbg !471, !tbaa !5
  %es281 = load i64, ptr %es, align 8, !dbg !471, !tbaa !5
  %call282 = call i64 @ext_unit_source_at(i64 %call163, i64 %eu280, i64 %es281), !dbg !471
  %call283 = call i64 @List.push(i64 %esrcs279, i64 %call282), !dbg !471
  %es284 = load i64, ptr %es, align 8, !dbg !474, !tbaa !5
  %add285 = add i64 %es284, 1, !dbg !474
  store i64 %add285, ptr %es, align 8, !dbg !474, !tbaa !5
  br label %while.cond272, !dbg !474

while.end274:                                     ; preds = %while.cond272
  %esrcs286 = load i64, ptr %esrcs, align 8, !dbg !475, !tbaa !5
  %ref287 = load ptr, ptr %esrcs, align 8, !dbg !475, !tbaa !131
  %all_pkg_names288 = load i64, ptr %all_pkg_names, align 8, !dbg !475, !tbaa !5
  %ref289 = load ptr, ptr %all_pkg_names, align 8, !dbg !475, !tbaa !131
  %call290 = call i64 @compute_pkg_deps(ptr %ref287, i64 %call268, ptr %ref289), !dbg !475
  %edeps = alloca i64, align 8, !dbg !475
  store i64 %call290, ptr %edeps, align 8, !dbg !475
    #dbg_declare(ptr %edeps, !358, !DIExpression(), !476)
  %plan291 = load i64, ptr %plan, align 8, !dbg !475, !tbaa !5
  %ref292 = load ptr, ptr %plan, align 8, !dbg !475, !tbaa !131
  %esrcs293 = load i64, ptr %esrcs, align 8, !dbg !475, !tbaa !5
  %ref294 = load ptr, ptr %esrcs, align 8, !dbg !475, !tbaa !131
  %call295 = call i64 @build_plan_add_unit(ptr %ref292, i64 %call268, ptr %ref294, i64 %call290), !dbg !475
  %eu296 = load i64, ptr %eu, align 8, !dbg !477, !tbaa !5
  %add297 = add i64 %eu296, 1, !dbg !477
  store i64 %add297, ptr %eu, align 8, !dbg !477, !tbaa !5
  br label %while.cond260, !dbg !477

then302:                                          ; preds = %while.end262
  %r305 = load i64, ptr %r, align 8, !dbg !478, !tbaa !5
  %s.ptr306 = inttoptr i64 %r305 to ptr, !dbg !478
  %field307 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr306, i32 0, i32 1, !dbg !478
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field307, align 8, !dbg !478
  %r308 = load i64, ptr %r, align 8, !dbg !479, !tbaa !5
  ret i64 %r308, !dbg !479

else303:                                          ; preds = %while.end262
  br label %merge304, !dbg !479

merge304:                                         ; preds = %else303
  %dry_run309 = load i64, ptr %dry_run, align 8, !dbg !479, !tbaa !5
  %cond310 = trunc i64 %dry_run309 to i1, !dbg !479
  br i1 %cond310, label %then311, label %else312, !dbg !479

then311:                                          ; preds = %merge304
  %r314 = load i64, ptr %r, align 8, !dbg !480, !tbaa !5
  %s.ptr315 = inttoptr i64 %r314 to ptr, !dbg !480
  %field316 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr315, i32 0, i32 0, !dbg !480
  store i64 1, ptr %field316, align 8, !dbg !480
  %plan317 = load i64, ptr %plan, align 8, !dbg !481, !tbaa !5
  %ref318 = load ptr, ptr %plan, align 8, !dbg !481, !tbaa !131
  %call319 = call i64 @build_plan_format_dry_run(ptr %ref318), !dbg !481
  %r320 = load i64, ptr %r, align 8, !dbg !481, !tbaa !5
  %s.ptr321 = inttoptr i64 %r320 to ptr, !dbg !481
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr321, i32 0, i32 5, !dbg !481
  store i64 %call319, ptr %field322, align 8, !dbg !481
  %r323 = load i64, ptr %r, align 8, !dbg !482, !tbaa !5
  ret i64 %r323, !dbg !482

else312:                                          ; preds = %merge304
  br label %merge313, !dbg !482

merge313:                                         ; preds = %else312
  %out_dir324 = load i64, ptr %out_dir, align 8, !dbg !482, !tbaa !5
  %call325 = call i64 @fs_make_dir_p(i64 %out_dir324, i64 493), !dbg !482
  %call326 = call i64 @fs_write_ok(i64 %call325), !dbg !482
  %not.cmp327 = icmp eq i64 %call326, 0, !dbg !482
  %not328 = zext i1 %not.cmp327 to i64, !dbg !482
  %cond329 = trunc i64 %not328 to i1, !dbg !482
  br i1 %cond329, label %then330, label %else331, !dbg !482

then330:                                          ; preds = %merge313
  %out_dir333 = load i64, ptr %out_dir, align 8, !dbg !483, !tbaa !5
  %call334 = call i64 @mb_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %out_dir333), !dbg !483
  %r335 = load i64, ptr %r, align 8, !dbg !483, !tbaa !5
  %s.ptr336 = inttoptr i64 %r335 to ptr, !dbg !483
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr336, i32 0, i32 1, !dbg !483
  store i64 %call334, ptr %field337, align 8, !dbg !483
  %r338 = load i64, ptr %r, align 8, !dbg !484, !tbaa !5
  ret i64 %r338, !dbg !484

else331:                                          ; preds = %merge313
  br label %merge332, !dbg !484

merge332:                                         ; preds = %else331
  %rbe_enabled339 = load i64, ptr %rbe_enabled, align 8, !dbg !484, !tbaa !5
  %cond340 = trunc i64 %rbe_enabled339 to i1, !dbg !484
  br i1 %cond340, label %then341, label %else342, !dbg !484

then341:                                          ; preds = %merge332
  %plan344 = load i64, ptr %plan, align 8, !dbg !485, !tbaa !5
  %ref345 = load ptr, ptr %plan, align 8, !dbg !485, !tbaa !131
  %velac_path346 = load i64, ptr %velac_path, align 8, !dbg !485, !tbaa !5
  %cache_dir347 = load i64, ptr %cache_dir, align 8, !dbg !485, !tbaa !5
  %rbe_config_path348 = load i64, ptr %rbe_config_path, align 8, !dbg !485, !tbaa !5
  %rbe_worker_specs349 = load i64, ptr %rbe_worker_specs, align 8, !dbg !485, !tbaa !5
  %jobs350 = load i64, ptr %jobs, align 8, !dbg !485, !tbaa !5
  %verbose351 = load i64, ptr %verbose, align 8, !dbg !485, !tbaa !5
  %call352 = call i64 @execute_plan_remote(ptr %ref345, i64 %velac_path346, i64 %cache_dir347, i64 %rbe_config_path348, i64 %rbe_worker_specs349, i64 %jobs350, i64 %verbose351), !dbg !485
  ret i64 %call352, !dbg !485

else342:                                          ; preds = %merge332
  br label %merge343, !dbg !485

merge343:                                         ; preds = %else342
  %jobs353 = load i64, ptr %jobs, align 8, !dbg !485, !tbaa !5
  %gt = icmp sgt i64 %jobs353, 1, !dbg !485
  %gt.i64 = zext i1 %gt to i64, !dbg !485
  %cond354 = trunc i64 %gt.i64 to i1, !dbg !485
  br i1 %cond354, label %then355, label %else356, !dbg !485

then355:                                          ; preds = %merge343
  %plan358 = load i64, ptr %plan, align 8, !dbg !486, !tbaa !5
  %ref359 = load ptr, ptr %plan, align 8, !dbg !486, !tbaa !131
  %velac_path360 = load i64, ptr %velac_path, align 8, !dbg !486, !tbaa !5
  %cache_dir361 = load i64, ptr %cache_dir, align 8, !dbg !486, !tbaa !5
  %jobs362 = load i64, ptr %jobs, align 8, !dbg !486, !tbaa !5
  %verbose363 = load i64, ptr %verbose, align 8, !dbg !486, !tbaa !5
  %call364 = call i64 @execute_plan_parallel(ptr %ref359, i64 %velac_path360, i64 %cache_dir361, i64 %jobs362, i64 %verbose363), !dbg !486
  ret i64 %call364, !dbg !486

else356:                                          ; preds = %merge343
  br label %merge357, !dbg !486

merge357:                                         ; preds = %else356
  %plan365 = load i64, ptr %plan, align 8, !dbg !487, !tbaa !5
  %ref366 = load ptr, ptr %plan, align 8, !dbg !487, !tbaa !131
  %velac_path367 = load i64, ptr %velac_path, align 8, !dbg !487, !tbaa !5
  %cache_dir368 = load i64, ptr %cache_dir, align 8, !dbg !487, !tbaa !5
  %verbose369 = load i64, ptr %verbose, align 8, !dbg !487, !tbaa !5
  %call370 = call i64 @execute_plan_local(ptr %ref366, i64 %velac_path367, i64 %cache_dir368, i64 %verbose369), !dbg !487
  ret i64 %call370, !dbg !487
}

declare i64 @empty_build_plan()

declare i64 @build_plan_set_paths(i64, i64, i64, i64)

declare i64 @build_plan_add_unit(i64, i64, i64, i64)

declare i64 @build_plan_topo_sort(i64)

declare i64 @build_plan_format_dry_run(i64)

define i64 @execute_plan_local(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !488 {
entry:
  %plan = alloca i64, align 8, !dbg !487
  store i64 %0, ptr %plan, align 8, !dbg !487
  %velac_path = alloca i64, align 8, !dbg !487
  store i64 %1, ptr %velac_path, align 8, !dbg !487
  %cache_dir = alloca i64, align 8, !dbg !487
  store i64 %2, ptr %cache_dir, align 8, !dbg !487
  %verbose = alloca i64, align 8, !dbg !487
  store i64 %3, ptr %verbose, align 8, !dbg !487
  %r = alloca i64, align 8, !dbg !496
  %call = call i64 @empty_result(), !dbg !496
  store i64 %call, ptr %r, align 8, !dbg !496, !tbaa !5
    #dbg_declare(ptr %r, !490, !DIExpression(), !497)
  %plan1 = load i64, ptr %plan, align 8, !dbg !498, !tbaa !5
  %call2 = call i64 @build_plan_unit_count(i64 %plan1), !dbg !498
  %n = alloca i64, align 8, !dbg !498
  store i64 %call2, ptr %n, align 8, !dbg !498
    #dbg_declare(ptr %n, !491, !DIExpression(), !499)
  %i = alloca i64, align 8, !dbg !500
  store i64 0, ptr %i, align 8, !dbg !500, !tbaa !5
    #dbg_declare(ptr %i, !492, !DIExpression(), !501)
  br label %while.cond, !dbg !502

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !502, !tbaa !5
  %lt = icmp slt i64 %i3, %call2, !dbg !502
  %lt.i64 = zext i1 %lt to i64, !dbg !502
  %cond = trunc i64 %lt.i64 to i1, !dbg !502
  br i1 %cond, label %while.body, label %while.end, !dbg !502

while.body:                                       ; preds = %while.cond
  %plan4 = load i64, ptr %plan, align 8, !dbg !503, !tbaa !5
  %i5 = load i64, ptr %i, align 8, !dbg !503, !tbaa !5
  %call6 = call i64 @build_plan_unit_action(i64 %plan4, i64 %i5), !dbg !503
  %action = alloca i64, align 8, !dbg !503
  store i64 %call6, ptr %action, align 8, !dbg !503
    #dbg_declare(ptr %action, !493, !DIExpression(), !504)
  %call7 = call i64 @build_action_cache_hit(), !dbg !503
  %eq = icmp eq i64 %call6, %call7, !dbg !503
  %eq.i64 = zext i1 %eq to i64, !dbg !503
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !503
  br i1 %cond8, label %then, label %else, !dbg !503

while.end:                                        ; preds = %while.cond
  %r81 = load i64, ptr %r, align 8, !dbg !505, !tbaa !5
  %s.ptr82 = inttoptr i64 %r81 to ptr, !dbg !505
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 0, !dbg !505
  store i64 1, ptr %field83, align 8, !dbg !505
  %r84 = load i64, ptr %r, align 8, !dbg !506, !tbaa !5
  ret i64 %r84, !dbg !506

then:                                             ; preds = %while.body
  %r9 = load i64, ptr %r, align 8, !dbg !507, !tbaa !5
  %s.ptr = inttoptr i64 %r9 to ptr, !dbg !507
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !507
  %units_skipped = load i64, ptr %field, align 8, !dbg !507
  %add = add i64 %units_skipped, 1, !dbg !507
  %r10 = load i64, ptr %r, align 8, !dbg !507, !tbaa !5
  %s.ptr11 = inttoptr i64 %r10 to ptr, !dbg !507
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !507
  store i64 %add, ptr %field12, align 8, !dbg !507
  %i13 = load i64, ptr %i, align 8, !dbg !508, !tbaa !5
  %add14 = add i64 %i13, 1, !dbg !508
  store i64 %add14, ptr %i, align 8, !dbg !508, !tbaa !5
  br label %merge, !dbg !508

else:                                             ; preds = %while.body
  %call15 = call i64 @build_action_remote(), !dbg !508
  %eq16 = icmp eq i64 %call6, %call15, !dbg !508
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !508
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !508
  br i1 %cond18, label %then19, label %else20, !dbg !508

merge:                                            ; preds = %merge55, %then
  %ifval80 = phi i64 [ %add14, %then ], [ %add79, %merge55 ], !dbg !509
  br label %while.cond, !dbg !509

then19:                                           ; preds = %else
  %r22 = load i64, ptr %r, align 8, !dbg !510, !tbaa !5
  %s.ptr23 = inttoptr i64 %r22 to ptr, !dbg !510
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !510
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field24, align 8, !dbg !510
  %r25 = load i64, ptr %r, align 8, !dbg !511, !tbaa !5
  ret i64 %r25, !dbg !511

else20:                                           ; preds = %else
  br label %merge21, !dbg !511

merge21:                                          ; preds = %else20
  %plan26 = load i64, ptr %plan, align 8, !dbg !512, !tbaa !5
  %i27 = load i64, ptr %i, align 8, !dbg !512, !tbaa !5
  %velac_path28 = load i64, ptr %velac_path, align 8, !dbg !512, !tbaa !5
  %cache_dir29 = load i64, ptr %cache_dir, align 8, !dbg !512, !tbaa !5
  %call30 = call i64 @build_unit_argv(i64 %plan26, i64 %i27, i64 %velac_path28, i64 %cache_dir29), !dbg !512
  %argv = alloca i64, align 8, !dbg !512
  store i64 %call30, ptr %argv, align 8, !dbg !512
    #dbg_declare(ptr %argv, !494, !DIExpression(), !513)
  %verbose31 = load i64, ptr %verbose, align 8, !dbg !512, !tbaa !5
  %cond32 = trunc i64 %verbose31 to i1, !dbg !512
  br i1 %cond32, label %then33, label %else34, !dbg !512

then33:                                           ; preds = %merge21
  %plan36 = load i64, ptr %plan, align 8, !dbg !512, !tbaa !5
  %i37 = load i64, ptr %i, align 8, !dbg !512, !tbaa !5
  %call38 = call i64 @build_plan_unit_name(i64 %plan36, i64 %i37), !dbg !512
  %call39 = call i64 @mb_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call38), !dbg !512
  %call40 = call i64 @eprintln(i64 %call39), !dbg !512
  br label %merge35, !dbg !512

else34:                                           ; preds = %merge21
  br label %merge35, !dbg !512

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ %call40, %then33 ], [ 0, %else34 ], !dbg !512
  %call41 = call i64 @proc_run_local(i64 %call30), !dbg !514
  %rc = alloca i64, align 8, !dbg !514
  store i64 %call41, ptr %rc, align 8, !dbg !514
    #dbg_declare(ptr %rc, !495, !DIExpression(), !515)
  %lt42 = icmp slt i64 %call41, 0, !dbg !514
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !514
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !514
  br i1 %cond44, label %then45, label %else46, !dbg !514

then45:                                           ; preds = %merge35
  %r48 = load i64, ptr %r, align 8, !dbg !516, !tbaa !5
  %s.ptr49 = inttoptr i64 %r48 to ptr, !dbg !516
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 1, !dbg !516
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [75 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field50, align 8, !dbg !516
  %r51 = load i64, ptr %r, align 8, !dbg !517, !tbaa !5
  ret i64 %r51, !dbg !517

else46:                                           ; preds = %merge35
  br label %merge47, !dbg !517

merge47:                                          ; preds = %else46
  %ne = icmp ne i64 %call41, 0, !dbg !517
  %ne.i64 = zext i1 %ne to i64, !dbg !517
  %cond52 = trunc i64 %ne.i64 to i1, !dbg !517
  br i1 %cond52, label %then53, label %else54, !dbg !517

then53:                                           ; preds = %merge47
  %r56 = load i64, ptr %r, align 8, !dbg !518, !tbaa !5
  %s.ptr57 = inttoptr i64 %r56 to ptr, !dbg !518
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 4, !dbg !518
  %units_failed = load i64, ptr %field58, align 8, !dbg !518
  %add59 = add i64 %units_failed, 1, !dbg !518
  %r60 = load i64, ptr %r, align 8, !dbg !518, !tbaa !5
  %s.ptr61 = inttoptr i64 %r60 to ptr, !dbg !518
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 4, !dbg !518
  store i64 %add59, ptr %field62, align 8, !dbg !518
  %plan63 = load i64, ptr %plan, align 8, !dbg !519, !tbaa !5
  %i64 = load i64, ptr %i, align 8, !dbg !519, !tbaa !5
  %call65 = call i64 @build_plan_unit_name(i64 %plan63, i64 %i64), !dbg !519
  %call66 = call i64 @mb_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call65), !dbg !519
  %r67 = load i64, ptr %r, align 8, !dbg !519, !tbaa !5
  %s.ptr68 = inttoptr i64 %r67 to ptr, !dbg !519
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 1, !dbg !519
  store i64 %call66, ptr %field69, align 8, !dbg !519
  %r70 = load i64, ptr %r, align 8, !dbg !520, !tbaa !5
  ret i64 %r70, !dbg !520

else54:                                           ; preds = %merge47
  br label %merge55, !dbg !520

merge55:                                          ; preds = %else54
  %r71 = load i64, ptr %r, align 8, !dbg !521, !tbaa !5
  %s.ptr72 = inttoptr i64 %r71 to ptr, !dbg !521
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 2, !dbg !521
  %units_built = load i64, ptr %field73, align 8, !dbg !521
  %add74 = add i64 %units_built, 1, !dbg !521
  %r75 = load i64, ptr %r, align 8, !dbg !521, !tbaa !5
  %s.ptr76 = inttoptr i64 %r75 to ptr, !dbg !521
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !521
  store i64 %add74, ptr %field77, align 8, !dbg !521
  %i78 = load i64, ptr %i, align 8, !dbg !509, !tbaa !5
  %add79 = add i64 %i78, 1, !dbg !509
  store i64 %add79, ptr %i, align 8, !dbg !509, !tbaa !5
  br label %merge, !dbg !509
}

declare i64 @build_plan_unit_count(i64)

declare i64 @build_plan_unit_action(i64, i64)

declare i64 @build_action_cache_hit()

declare i64 @build_action_remote()

define i64 @build_unit_argv(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !522 {
entry:
  %plan = alloca i64, align 8, !dbg !506
  store i64 %0, ptr %plan, align 8, !dbg !506
  %unit_i = alloca i64, align 8, !dbg !506
  store i64 %1, ptr %unit_i, align 8, !dbg !506
  %velac_path = alloca i64, align 8, !dbg !506
  store i64 %2, ptr %velac_path, align 8, !dbg !506
  %cache_dir = alloca i64, align 8, !dbg !506
  store i64 %3, ptr %cache_dir, align 8, !dbg !506
  %plan1 = load i64, ptr %plan, align 8, !dbg !523, !tbaa !5
  %unit_i2 = load i64, ptr %unit_i, align 8, !dbg !523, !tbaa !5
  %velac_path3 = load i64, ptr %velac_path, align 8, !dbg !523, !tbaa !5
  %cache_dir4 = load i64, ptr %cache_dir, align 8, !dbg !523, !tbaa !5
  %call = call i64 @bd_build_unit_argv(i64 %plan1, i64 %unit_i2, i64 %velac_path3, i64 %cache_dir4), !dbg !523
  ret i64 %call, !dbg !523
}

declare i64 @build_plan_unit_name(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_build.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mod_build_ok", linkageName: "mod_build_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = distinct !DISubprogram(name: "mod_build_error_msg", linkageName: "mod_build_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = distinct !DISubprogram(name: "mod_build_units_built", linkageName: "mod_build_units_built", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "mod_build_units_skipped", linkageName: "mod_build_units_skipped", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = distinct !DISubprogram(name: "mod_build_units_failed", linkageName: "mod_build_units_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = distinct !DISubprogram(name: "mod_build_plan_text", linkageName: "mod_build_plan_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = distinct !DISubprogram(name: "empty_result", linkageName: "empty_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 119, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "mb_concat", linkageName: "mb_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 129, column: 49, scope: !16)
!18 = distinct !DISubprogram(name: "ends_with_vl_path", linkageName: "ends_with_vl_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20}
!20 = !DILocalVariable(name: "n", scope: !18, file: !1, line: 141, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocation(line: 141, column: 5, scope: !18)
!23 = !DILocation(line: 141, scope: !18)
!24 = !DILocation(line: 142, column: 16, scope: !18)
!25 = !DILocation(line: 143, column: 25, scope: !18)
!26 = !DILocation(line: 144, column: 26, scope: !18)
!27 = !DILocation(line: 145, column: 26, scope: !18)
!28 = !DILocation(line: 146, column: 5, scope: !18)
!29 = distinct !DISubprogram(name: "strip_prefix", linkageName: "strip_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "rest_start", scope: !29, file: !1, line: 154, type: !21)
!32 = !DILocation(line: 151, column: 28, scope: !29)
!33 = !DILocation(line: 152, column: 36, scope: !29)
!34 = !DILocation(line: 153, column: 48, scope: !29)
!35 = !DILocation(line: 154, column: 5, scope: !29)
!36 = !DILocation(line: 154, scope: !29)
!37 = !DILocation(line: 156, column: 48, scope: !29)
!38 = !DILocation(line: 158, column: 5, scope: !29)
!39 = distinct !DISubprogram(name: "slashes_to_dots", linkageName: "slashes_to_dots", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42}
!41 = !DILocalVariable(name: "out", scope: !39, file: !1, line: 163, type: !21)
!42 = !DILocalVariable(name: "i", scope: !39, file: !1, line: 164, type: !21)
!43 = !DILocation(line: 163, column: 5, scope: !39)
!44 = !DILocation(line: 163, scope: !39)
!45 = !DILocation(line: 164, column: 5, scope: !39)
!46 = !DILocation(line: 164, scope: !39)
!47 = !DILocation(line: 165, column: 5, scope: !39)
!48 = !DILocation(line: 173, column: 5, scope: !39)
!49 = !DILocation(line: 167, column: 17, scope: !39)
!50 = !DILocation(line: 169, column: 17, scope: !39)
!51 = !DILocation(line: 171, column: 11, scope: !39)
!52 = distinct !DISubprogram(name: "should_skip_dir_segment", linkageName: "should_skip_dir_segment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 178, column: 70, scope: !52)
!54 = !DILocation(line: 179, column: 57, scope: !52)
!55 = !DILocation(line: 180, column: 41, scope: !52)
!56 = !DILocation(line: 182, column: 42, scope: !52)
!57 = !DILocation(line: 184, column: 5, scope: !52)
!58 = distinct !DISubprogram(name: "rel_should_skip", linkageName: "rel_should_skip", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60, !61, !62}
!60 = !DILocalVariable(name: "start", scope: !58, file: !1, line: 188, type: !21)
!61 = !DILocalVariable(name: "end", scope: !58, file: !1, line: 190, type: !21)
!62 = !DILocalVariable(name: "seg", scope: !58, file: !1, line: 195, type: !21)
!63 = !DILocation(line: 188, column: 5, scope: !58)
!64 = !DILocation(line: 188, scope: !58)
!65 = !DILocation(line: 189, column: 5, scope: !58)
!66 = !DILocation(line: 190, column: 9, scope: !58)
!67 = !DILocation(line: 190, scope: !58)
!68 = !DILocation(line: 191, column: 9, scope: !58)
!69 = !DILocation(line: 200, column: 5, scope: !58)
!70 = !DILocation(line: 195, column: 9, scope: !58)
!71 = !DILocation(line: 195, scope: !58)
!72 = !DILocation(line: 192, column: 33, scope: !58)
!73 = !DILocation(line: 193, column: 17, scope: !58)
!74 = !DILocation(line: 196, column: 43, scope: !58)
!75 = !DILocation(line: 197, column: 31, scope: !58)
!76 = !DILocation(line: 198, column: 15, scope: !58)
!77 = distinct !DISubprogram(name: "collect_packages", linkageName: "collect_packages", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98}
!79 = !DILocalVariable(name: "ld", scope: !77, file: !1, line: 221, type: !21)
!80 = !DILocalVariable(name: "pkg_per_file", scope: !77, file: !1, line: 226, type: !21)
!81 = !DILocalVariable(name: "path_per_file", scope: !77, file: !1, line: 227, type: !21)
!82 = !DILocalVariable(name: "n", scope: !77, file: !1, line: 229, type: !21)
!83 = !DILocalVariable(name: "i", scope: !77, file: !1, line: 230, type: !21)
!84 = !DILocalVariable(name: "path", scope: !77, file: !1, line: 232, type: !21)
!85 = !DILocalVariable(name: "rel", scope: !77, file: !1, line: 233, type: !21)
!86 = !DILocalVariable(name: "dir_rel", scope: !77, file: !1, line: 234, type: !21)
!87 = !DILocalVariable(name: "dir_use", scope: !77, file: !1, line: 235, type: !21)
!88 = !DILocalVariable(name: "pkg", scope: !77, file: !1, line: 239, type: !21)
!89 = !DILocalVariable(name: "unique", scope: !77, file: !1, line: 247, type: !21)
!90 = !DILocalVariable(name: "k", scope: !77, file: !1, line: 248, type: !21)
!91 = !DILocalVariable(name: "name", scope: !77, file: !1, line: 250, type: !21)
!92 = !DILocalVariable(name: "unique_sorted", scope: !77, file: !1, line: 254, type: !21)
!93 = !DILocalVariable(name: "p", scope: !77, file: !1, line: 257, type: !21)
!94 = !DILocalVariable(name: "name", scope: !77, file: !1, line: 259, type: !21)
!95 = !DILocalVariable(name: "srcs", scope: !77, file: !1, line: 260, type: !21)
!96 = !DILocalVariable(name: "f", scope: !77, file: !1, line: 261, type: !21)
!97 = !DILocalVariable(name: "sorted_srcs", scope: !77, file: !1, line: 266, type: !21)
!98 = !DILocalVariable(name: "s", scope: !77, file: !1, line: 269, type: !21)
!99 = !DILocation(line: 219, column: 38, scope: !77)
!100 = !DILocation(line: 221, column: 5, scope: !77)
!101 = !DILocation(line: 221, scope: !77)
!102 = !DILocation(line: 222, column: 29, scope: !77)
!103 = !DILocation(line: 226, column: 5, scope: !77)
!104 = !DILocation(line: 226, scope: !77)
!105 = !DILocation(line: 227, column: 5, scope: !77)
!106 = !DILocation(line: 227, scope: !77)
!107 = !DILocation(line: 229, column: 5, scope: !77)
!108 = !DILocation(line: 229, scope: !77)
!109 = !DILocation(line: 230, column: 5, scope: !77)
!110 = !DILocation(line: 230, scope: !77)
!111 = !DILocation(line: 231, column: 5, scope: !77)
!112 = !DILocation(line: 232, column: 9, scope: !77)
!113 = !DILocation(line: 232, scope: !77)
!114 = !DILocation(line: 233, column: 9, scope: !77)
!115 = !DILocation(line: 233, scope: !77)
!116 = !DILocation(line: 234, column: 9, scope: !77)
!117 = !DILocation(line: 234, scope: !77)
!118 = !DILocation(line: 235, column: 9, scope: !77)
!119 = !DILocation(line: 235, scope: !77)
!120 = !DILocation(line: 247, column: 5, scope: !77)
!121 = !DILocation(line: 247, scope: !77)
!122 = !DILocation(line: 248, column: 5, scope: !77)
!123 = !DILocation(line: 248, scope: !77)
!124 = !DILocation(line: 249, column: 5, scope: !77)
!125 = !DILocation(line: 236, column: 37, scope: !77)
!126 = !DILocation(line: 239, column: 13, scope: !77)
!127 = !DILocation(line: 239, scope: !77)
!128 = !DILocation(line: 243, column: 11, scope: !77)
!129 = !DILocation(line: 250, column: 9, scope: !77)
!130 = !DILocation(line: 250, scope: !77)
!131 = !{!132, !132, i64 0}
!132 = !{!"vela_ptr", !7, i64 0}
!133 = !DILocation(line: 254, column: 5, scope: !77)
!134 = !DILocation(line: 254, scope: !77)
!135 = !DILocation(line: 257, column: 5, scope: !77)
!136 = !DILocation(line: 257, scope: !77)
!137 = !DILocation(line: 258, column: 5, scope: !77)
!138 = !DILocation(line: 252, column: 11, scope: !77)
!139 = !DILocation(line: 259, column: 9, scope: !77)
!140 = !DILocation(line: 259, scope: !77)
!141 = !DILocation(line: 260, column: 9, scope: !77)
!142 = !DILocation(line: 260, scope: !77)
!143 = !DILocation(line: 261, column: 9, scope: !77)
!144 = !DILocation(line: 261, scope: !77)
!145 = !DILocation(line: 262, column: 9, scope: !77)
!146 = !DILocation(line: 277, column: 5, scope: !77)
!147 = !DILocation(line: 266, column: 9, scope: !77)
!148 = !DILocation(line: 266, scope: !77)
!149 = !DILocation(line: 269, column: 9, scope: !77)
!150 = !DILocation(line: 269, scope: !77)
!151 = !DILocation(line: 270, column: 9, scope: !77)
!152 = !DILocation(line: 264, column: 15, scope: !77)
!153 = !DILocation(line: 272, column: 15, scope: !77)
!154 = !DILocation(line: 274, column: 11, scope: !77)
!155 = distinct !DISubprogram(name: "build_pkg_name", linkageName: "build_pkg_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157}
!157 = !DILocalVariable(name: "rel_dotted", scope: !155, file: !1, line: 281, type: !21)
!158 = !DILocation(line: 281, column: 5, scope: !155)
!159 = !DILocation(line: 281, scope: !155)
!160 = !DILocation(line: 284, column: 9, scope: !155)
!161 = !DILocation(line: 283, column: 36, scope: !155)
!162 = !DILocation(line: 286, column: 32, scope: !155)
!163 = !DILocation(line: 287, column: 5, scope: !155)
!164 = distinct !DISubprogram(name: "list_has", linkageName: "list_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166}
!166 = !DILocalVariable(name: "i", scope: !164, file: !1, line: 291, type: !21)
!167 = !DILocation(line: 291, column: 5, scope: !164)
!168 = !DILocation(line: 291, scope: !164)
!169 = !DILocation(line: 292, column: 5, scope: !164)
!170 = !DILocation(line: 296, column: 5, scope: !164)
!171 = !DILocation(line: 293, column: 25, scope: !164)
!172 = !DILocation(line: 294, column: 11, scope: !164)
!173 = distinct !DISubprogram(name: "sort_strings_value", linkageName: "sort_strings_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !174)
!174 = !{!175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186}
!175 = !DILocalVariable(name: "n", scope: !173, file: !1, line: 304, type: !21)
!176 = !DILocalVariable(name: "taken", scope: !173, file: !1, line: 305, type: !21)
!177 = !DILocalVariable(name: "i", scope: !173, file: !1, line: 306, type: !21)
!178 = !DILocalVariable(name: "out", scope: !173, file: !1, line: 311, type: !21)
!179 = !DILocalVariable(name: "emitted", scope: !173, file: !1, line: 312, type: !21)
!180 = !DILocalVariable(name: "min_idx", scope: !173, file: !1, line: 314, type: !21)
!181 = !DILocalVariable(name: "k", scope: !173, file: !1, line: 315, type: !21)
!182 = !DILocalVariable(name: "t", scope: !173, file: !1, line: 317, type: !21)
!183 = !DILocalVariable(name: "a", scope: !173, file: !1, line: 322, type: !21)
!184 = !DILocalVariable(name: "b", scope: !173, file: !1, line: 323, type: !21)
!185 = !DILocalVariable(name: "new_taken", scope: !173, file: !1, line: 331, type: !21)
!186 = !DILocalVariable(name: "t", scope: !173, file: !1, line: 332, type: !21)
!187 = !DILocation(line: 304, column: 5, scope: !173)
!188 = !DILocation(line: 304, scope: !173)
!189 = !DILocation(line: 305, column: 5, scope: !173)
!190 = !DILocation(line: 305, scope: !173)
!191 = !DILocation(line: 306, column: 5, scope: !173)
!192 = !DILocation(line: 306, scope: !173)
!193 = !DILocation(line: 307, column: 5, scope: !173)
!194 = !DILocation(line: 309, column: 11, scope: !173)
!195 = !DILocation(line: 311, column: 5, scope: !173)
!196 = !DILocation(line: 311, scope: !173)
!197 = !DILocation(line: 312, column: 5, scope: !173)
!198 = !DILocation(line: 312, scope: !173)
!199 = !DILocation(line: 313, column: 5, scope: !173)
!200 = !DILocation(line: 314, column: 9, scope: !173)
!201 = !DILocation(line: 314, scope: !173)
!202 = !DILocation(line: 315, column: 9, scope: !173)
!203 = !DILocation(line: 315, scope: !173)
!204 = !DILocation(line: 316, column: 9, scope: !173)
!205 = !DILocation(line: 340, column: 5, scope: !173)
!206 = !DILocation(line: 317, column: 13, scope: !173)
!207 = !DILocation(line: 317, scope: !173)
!208 = !DILocation(line: 327, column: 15, scope: !173)
!209 = !DILocation(line: 324, column: 51, scope: !173)
!210 = !DILocation(line: 320, column: 29, scope: !173)
!211 = !DILocation(line: 322, column: 21, scope: !173)
!212 = !DILocation(line: 322, scope: !173)
!213 = !DILocation(line: 323, column: 21, scope: !173)
!214 = !DILocation(line: 323, scope: !173)
!215 = !DILocation(line: 329, column: 26, scope: !173)
!216 = !DILocation(line: 331, column: 9, scope: !173)
!217 = !DILocation(line: 331, scope: !173)
!218 = !DILocation(line: 332, column: 9, scope: !173)
!219 = !DILocation(line: 332, scope: !173)
!220 = !DILocation(line: 333, column: 9, scope: !173)
!221 = !DILocation(line: 337, column: 15, scope: !173)
!222 = !DILocation(line: 338, column: 17, scope: !173)
!223 = !DILocation(line: 335, column: 15, scope: !173)
!224 = distinct !DISubprogram(name: "str_cmp_lt", linkageName: "str_cmp_lt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !225)
!225 = !{!226, !227, !228, !229, !230, !231}
!226 = !DILocalVariable(name: "i", scope: !224, file: !1, line: 344, type: !21)
!227 = !DILocalVariable(name: "la", scope: !224, file: !1, line: 345, type: !21)
!228 = !DILocalVariable(name: "lb", scope: !224, file: !1, line: 346, type: !21)
!229 = !DILocalVariable(name: "lim", scope: !224, file: !1, line: 347, type: !21)
!230 = !DILocalVariable(name: "ca", scope: !224, file: !1, line: 350, type: !21)
!231 = !DILocalVariable(name: "cb", scope: !224, file: !1, line: 351, type: !21)
!232 = !DILocation(line: 344, column: 5, scope: !224)
!233 = !DILocation(line: 344, scope: !224)
!234 = !DILocation(line: 345, column: 5, scope: !224)
!235 = !DILocation(line: 345, scope: !224)
!236 = !DILocation(line: 346, column: 5, scope: !224)
!237 = !DILocation(line: 346, scope: !224)
!238 = !DILocation(line: 347, column: 5, scope: !224)
!239 = !DILocation(line: 347, scope: !224)
!240 = !DILocation(line: 348, column: 23, scope: !224)
!241 = !DILocation(line: 349, column: 5, scope: !224)
!242 = !DILocation(line: 350, column: 9, scope: !224)
!243 = !DILocation(line: 350, scope: !224)
!244 = !DILocation(line: 351, column: 9, scope: !224)
!245 = !DILocation(line: 351, scope: !224)
!246 = !DILocation(line: 356, column: 5, scope: !224)
!247 = !DILocation(line: 352, column: 22, scope: !224)
!248 = !DILocation(line: 353, column: 22, scope: !224)
!249 = !DILocation(line: 354, column: 11, scope: !224)
!250 = distinct !DISubprogram(name: "compute_pkg_deps", linkageName: "compute_pkg_deps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255, !256, !257, !258, !259}
!252 = !DILocalVariable(name: "deps", scope: !250, file: !1, line: 371, type: !21)
!253 = !DILocalVariable(name: "i", scope: !250, file: !1, line: 372, type: !21)
!254 = !DILocalVariable(name: "sp", scope: !250, file: !1, line: 374, type: !21)
!255 = !DILocalVariable(name: "us", scope: !250, file: !1, line: 375, type: !21)
!256 = !DILocalVariable(name: "uc", scope: !250, file: !1, line: 377, type: !21)
!257 = !DILocalVariable(name: "k", scope: !250, file: !1, line: 378, type: !21)
!258 = !DILocalVariable(name: "u", scope: !250, file: !1, line: 380, type: !21)
!259 = !DILocalVariable(name: "matched", scope: !250, file: !1, line: 382, type: !21)
!260 = !DILocation(line: 371, column: 5, scope: !250)
!261 = !DILocation(line: 371, scope: !250)
!262 = !DILocation(line: 372, column: 5, scope: !250)
!263 = !DILocation(line: 372, scope: !250)
!264 = !DILocation(line: 373, column: 5, scope: !250)
!265 = !DILocation(line: 374, column: 9, scope: !250)
!266 = !DILocation(line: 374, scope: !250)
!267 = !DILocation(line: 375, column: 9, scope: !250)
!268 = !DILocation(line: 375, scope: !250)
!269 = !DILocation(line: 391, column: 5, scope: !250)
!270 = !DILocation(line: 377, column: 13, scope: !250)
!271 = !DILocation(line: 377, scope: !250)
!272 = !DILocation(line: 378, column: 13, scope: !250)
!273 = !DILocation(line: 378, scope: !250)
!274 = !DILocation(line: 379, column: 13, scope: !250)
!275 = !DILocation(line: 386, column: 19, scope: !250)
!276 = !DILocation(line: 389, column: 11, scope: !250)
!277 = !DILocation(line: 380, column: 17, scope: !250)
!278 = !DILocation(line: 380, scope: !250)
!279 = !DILocation(line: 382, column: 17, scope: !250)
!280 = !DILocation(line: 382, scope: !250)
!281 = distinct !DISubprogram(name: "match_use_to_pkg", linkageName: "match_use_to_pkg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283, !284, !285}
!283 = !DILocalVariable(name: "best", scope: !281, file: !1, line: 398, type: !21)
!284 = !DILocalVariable(name: "i", scope: !281, file: !1, line: 399, type: !21)
!285 = !DILocalVariable(name: "pkg", scope: !281, file: !1, line: 401, type: !21)
!286 = !DILocation(line: 398, column: 5, scope: !281)
!287 = !DILocation(line: 398, scope: !281)
!288 = !DILocation(line: 399, column: 5, scope: !281)
!289 = !DILocation(line: 399, scope: !281)
!290 = !DILocation(line: 400, column: 5, scope: !281)
!291 = !DILocation(line: 401, column: 9, scope: !281)
!292 = !DILocation(line: 401, scope: !281)
!293 = !DILocation(line: 415, column: 5, scope: !281)
!294 = !DILocation(line: 403, column: 46, scope: !281)
!295 = !DILocation(line: 408, column: 58, scope: !281)
!296 = !DILocation(line: 413, column: 11, scope: !281)
!297 = distinct !DISubprogram(name: "proc_run_local", linkageName: "proc_run_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !298)
!298 = !{!299}
!299 = !DILocalVariable(name: "pid", scope: !297, file: !1, line: 430, type: !21)
!300 = !DILocation(line: 429, column: 26, scope: !297)
!301 = !DILocation(line: 430, column: 5, scope: !297)
!302 = !DILocation(line: 430, scope: !297)
!303 = !DILocation(line: 431, column: 20, scope: !297)
!304 = !DILocation(line: 432, column: 18, scope: !297)
!305 = !DILocation(line: 433, column: 5, scope: !297)
!306 = distinct !DISubprogram(name: "default_velac_path", linkageName: "default_velac_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !307)
!307 = !{!308, !309}
!308 = !DILocalVariable(name: "env", scope: !306, file: !1, line: 439, type: !21)
!309 = !DILocalVariable(name: "len", scope: !306, file: !1, line: 441, type: !21)
!310 = !DILocation(line: 439, column: 5, scope: !306)
!311 = !DILocation(line: 439, scope: !306)
!312 = !DILocation(line: 441, column: 9, scope: !306)
!313 = !DILocation(line: 441, scope: !306)
!314 = !DILocation(line: 443, column: 13, scope: !306)
!315 = !DILocation(line: 448, column: 5, scope: !306)
!316 = distinct !DISubprogram(name: "run_mod_build", linkageName: "run_mod_build", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !317)
!317 = !{!318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359}
!318 = !DILocalVariable(name: "r", scope: !316, file: !1, line: 463, type: !21)
!319 = !DILocalVariable(name: "out_dir", scope: !316, file: !1, line: 465, type: !21)
!320 = !DILocalVariable(name: "manifest_path", scope: !316, file: !1, line: 469, type: !21)
!321 = !DILocalVariable(name: "m", scope: !316, file: !1, line: 470, type: !21)
!322 = !DILocalVariable(name: "module_path", scope: !316, file: !1, line: 475, type: !21)
!323 = !DILocalVariable(name: "src_root", scope: !316, file: !1, line: 478, type: !21)
!324 = !DILocalVariable(name: "pkg_names", scope: !316, file: !1, line: 482, type: !21)
!325 = !DILocalVariable(name: "pkg_src_count", scope: !316, file: !1, line: 483, type: !21)
!326 = !DILocalVariable(name: "pkg_src_flat", scope: !316, file: !1, line: 484, type: !21)
!327 = !DILocalVariable(name: "pd", scope: !316, file: !1, line: 499, type: !21)
!328 = !DILocalVariable(name: "pd_count", scope: !316, file: !1, line: 504, type: !21)
!329 = !DILocalVariable(name: "pdi", scope: !316, file: !1, line: 505, type: !21)
!330 = !DILocalVariable(name: "pd_name", scope: !316, file: !1, line: 507, type: !21)
!331 = !DILocalVariable(name: "pd_sc", scope: !316, file: !1, line: 510, type: !21)
!332 = !DILocalVariable(name: "pds", scope: !316, file: !1, line: 512, type: !21)
!333 = !DILocalVariable(name: "project_uses", scope: !316, file: !1, line: 523, type: !21)
!334 = !DILocalVariable(name: "ui", scope: !316, file: !1, line: 524, type: !21)
!335 = !DILocalVariable(name: "sp", scope: !316, file: !1, line: 526, type: !21)
!336 = !DILocalVariable(name: "us", scope: !316, file: !1, line: 527, type: !21)
!337 = !DILocalVariable(name: "uc", scope: !316, file: !1, line: 529, type: !21)
!338 = !DILocalVariable(name: "k", scope: !316, file: !1, line: 530, type: !21)
!339 = !DILocalVariable(name: "u", scope: !316, file: !1, line: 532, type: !21)
!340 = !DILocalVariable(name: "ext", scope: !316, file: !1, line: 541, type: !21)
!341 = !DILocalVariable(name: "all_pkg_names", scope: !316, file: !1, line: 549, type: !21)
!342 = !DILocalVariable(name: "pn", scope: !316, file: !1, line: 550, type: !21)
!343 = !DILocalVariable(name: "ext_n", scope: !316, file: !1, line: 555, type: !21)
!344 = !DILocalVariable(name: "en", scope: !316, file: !1, line: 556, type: !21)
!345 = !DILocalVariable(name: "plan", scope: !316, file: !1, line: 563, type: !21)
!346 = !DILocalVariable(name: "src_base", scope: !316, file: !1, line: 566, type: !21)
!347 = !DILocalVariable(name: "p", scope: !316, file: !1, line: 567, type: !21)
!348 = !DILocalVariable(name: "name", scope: !316, file: !1, line: 569, type: !21)
!349 = !DILocalVariable(name: "cnt", scope: !316, file: !1, line: 570, type: !21)
!350 = !DILocalVariable(name: "srcs", scope: !316, file: !1, line: 571, type: !21)
!351 = !DILocalVariable(name: "s", scope: !316, file: !1, line: 572, type: !21)
!352 = !DILocalVariable(name: "deps", scope: !316, file: !1, line: 577, type: !21)
!353 = !DILocalVariable(name: "eu", scope: !316, file: !1, line: 586, type: !21)
!354 = !DILocalVariable(name: "ename", scope: !316, file: !1, line: 588, type: !21)
!355 = !DILocalVariable(name: "esc", scope: !316, file: !1, line: 589, type: !21)
!356 = !DILocalVariable(name: "esrcs", scope: !316, file: !1, line: 590, type: !21)
!357 = !DILocalVariable(name: "es", scope: !316, file: !1, line: 591, type: !21)
!358 = !DILocalVariable(name: "edeps", scope: !316, file: !1, line: 596, type: !21)
!359 = !DILocalVariable(name: "ts", scope: !316, file: !1, line: 602, type: !21)
!360 = !DILocation(line: 463, column: 5, scope: !316)
!361 = !DILocation(line: 463, scope: !316)
!362 = !DILocation(line: 465, column: 5, scope: !316)
!363 = !DILocation(line: 465, scope: !316)
!364 = !DILocation(line: 466, column: 32, scope: !316)
!365 = !DILocation(line: 469, column: 5, scope: !316)
!366 = !DILocation(line: 469, scope: !316)
!367 = !DILocation(line: 470, column: 5, scope: !316)
!368 = !DILocation(line: 470, scope: !316)
!369 = !DILocation(line: 472, column: 21, scope: !316)
!370 = !DILocation(line: 473, column: 9, scope: !316)
!371 = !DILocation(line: 475, column: 5, scope: !316)
!372 = !DILocation(line: 475, scope: !316)
!373 = !DILocation(line: 478, column: 5, scope: !316)
!374 = !DILocation(line: 478, scope: !316)
!375 = !DILocation(line: 479, column: 47, scope: !316)
!376 = !DILocation(line: 482, column: 5, scope: !316)
!377 = !DILocation(line: 482, scope: !316)
!378 = !DILocation(line: 483, column: 5, scope: !316)
!379 = !DILocation(line: 483, scope: !316)
!380 = !DILocation(line: 484, column: 5, scope: !316)
!381 = !DILocation(line: 484, scope: !316)
!382 = !DILocation(line: 486, column: 21, scope: !316)
!383 = !DILocation(line: 487, column: 9, scope: !316)
!384 = !DILocation(line: 491, column: 14, scope: !316)
!385 = !DILocation(line: 492, column: 21, scope: !316)
!386 = !DILocation(line: 493, column: 9, scope: !316)
!387 = !DILocation(line: 499, column: 5, scope: !316)
!388 = !DILocation(line: 499, scope: !316)
!389 = !DILocation(line: 501, column: 21, scope: !316)
!390 = !DILocation(line: 502, column: 9, scope: !316)
!391 = !DILocation(line: 504, column: 5, scope: !316)
!392 = !DILocation(line: 504, scope: !316)
!393 = !DILocation(line: 505, column: 5, scope: !316)
!394 = !DILocation(line: 505, scope: !316)
!395 = !DILocation(line: 506, column: 5, scope: !316)
!396 = !DILocation(line: 507, column: 9, scope: !316)
!397 = !DILocation(line: 507, scope: !316)
!398 = !DILocation(line: 523, column: 5, scope: !316)
!399 = !DILocation(line: 523, scope: !316)
!400 = !DILocation(line: 524, column: 5, scope: !316)
!401 = !DILocation(line: 524, scope: !316)
!402 = !DILocation(line: 525, column: 5, scope: !316)
!403 = !DILocation(line: 510, column: 13, scope: !316)
!404 = !DILocation(line: 510, scope: !316)
!405 = !DILocation(line: 512, column: 13, scope: !316)
!406 = !DILocation(line: 512, scope: !316)
!407 = !DILocation(line: 513, column: 13, scope: !316)
!408 = !DILocation(line: 515, column: 21, scope: !316)
!409 = !DILocation(line: 518, column: 13, scope: !316)
!410 = !DILocation(line: 526, column: 9, scope: !316)
!411 = !DILocation(line: 526, scope: !316)
!412 = !DILocation(line: 527, column: 9, scope: !316)
!413 = !DILocation(line: 527, scope: !316)
!414 = !DILocation(line: 541, column: 5, scope: !316)
!415 = !DILocation(line: 541, scope: !316)
!416 = !DILocation(line: 529, column: 13, scope: !316)
!417 = !DILocation(line: 529, scope: !316)
!418 = !DILocation(line: 530, column: 13, scope: !316)
!419 = !DILocation(line: 530, scope: !316)
!420 = !DILocation(line: 531, column: 13, scope: !316)
!421 = !DILocation(line: 534, column: 19, scope: !316)
!422 = !DILocation(line: 537, column: 12, scope: !316)
!423 = !DILocation(line: 532, column: 17, scope: !316)
!424 = !DILocation(line: 532, scope: !316)
!425 = !DILocation(line: 543, column: 21, scope: !316)
!426 = !DILocation(line: 544, column: 9, scope: !316)
!427 = !DILocation(line: 549, column: 5, scope: !316)
!428 = !DILocation(line: 549, scope: !316)
!429 = !DILocation(line: 550, column: 5, scope: !316)
!430 = !DILocation(line: 550, scope: !316)
!431 = !DILocation(line: 551, column: 5, scope: !316)
!432 = !DILocation(line: 553, column: 12, scope: !316)
!433 = !DILocation(line: 555, column: 5, scope: !316)
!434 = !DILocation(line: 555, scope: !316)
!435 = !DILocation(line: 556, column: 5, scope: !316)
!436 = !DILocation(line: 556, scope: !316)
!437 = !DILocation(line: 557, column: 5, scope: !316)
!438 = !DILocation(line: 559, column: 12, scope: !316)
!439 = !DILocation(line: 563, column: 5, scope: !316)
!440 = !DILocation(line: 563, scope: !316)
!441 = !DILocation(line: 566, column: 5, scope: !316)
!442 = !DILocation(line: 566, scope: !316)
!443 = !DILocation(line: 567, column: 5, scope: !316)
!444 = !DILocation(line: 567, scope: !316)
!445 = !DILocation(line: 568, column: 5, scope: !316)
!446 = !DILocation(line: 569, column: 9, scope: !316)
!447 = !DILocation(line: 569, scope: !316)
!448 = !DILocation(line: 570, column: 9, scope: !316)
!449 = !DILocation(line: 570, scope: !316)
!450 = !DILocation(line: 571, column: 9, scope: !316)
!451 = !DILocation(line: 571, scope: !316)
!452 = !DILocation(line: 572, column: 9, scope: !316)
!453 = !DILocation(line: 572, scope: !316)
!454 = !DILocation(line: 573, column: 9, scope: !316)
!455 = !DILocation(line: 586, column: 5, scope: !316)
!456 = !DILocation(line: 586, scope: !316)
!457 = !DILocation(line: 587, column: 5, scope: !316)
!458 = !DILocation(line: 575, column: 15, scope: !316)
!459 = !DILocation(line: 577, column: 9, scope: !316)
!460 = !DILocation(line: 577, scope: !316)
!461 = !DILocation(line: 579, column: 18, scope: !316)
!462 = !DILocation(line: 580, column: 11, scope: !316)
!463 = !DILocation(line: 588, column: 9, scope: !316)
!464 = !DILocation(line: 588, scope: !316)
!465 = !DILocation(line: 589, column: 9, scope: !316)
!466 = !DILocation(line: 589, scope: !316)
!467 = !DILocation(line: 590, column: 9, scope: !316)
!468 = !DILocation(line: 590, scope: !316)
!469 = !DILocation(line: 591, column: 9, scope: !316)
!470 = !DILocation(line: 591, scope: !316)
!471 = !DILocation(line: 592, column: 9, scope: !316)
!472 = !DILocation(line: 602, column: 5, scope: !316)
!473 = !DILocation(line: 602, scope: !316)
!474 = !DILocation(line: 594, column: 16, scope: !316)
!475 = !DILocation(line: 596, column: 9, scope: !316)
!476 = !DILocation(line: 596, scope: !316)
!477 = !DILocation(line: 598, column: 12, scope: !316)
!478 = !DILocation(line: 604, column: 21, scope: !316)
!479 = !DILocation(line: 605, column: 9, scope: !316)
!480 = !DILocation(line: 610, column: 14, scope: !316)
!481 = !DILocation(line: 611, column: 21, scope: !316)
!482 = !DILocation(line: 612, column: 9, scope: !316)
!483 = !DILocation(line: 617, column: 21, scope: !316)
!484 = !DILocation(line: 618, column: 9, scope: !316)
!485 = !DILocation(line: 624, column: 9, scope: !316)
!486 = !DILocation(line: 627, column: 9, scope: !316)
!487 = !DILocation(line: 629, column: 5, scope: !316)
!488 = distinct !DISubprogram(name: "execute_plan_local", linkageName: "execute_plan_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !489)
!489 = !{!490, !491, !492, !493, !494, !495}
!490 = !DILocalVariable(name: "r", scope: !488, file: !1, line: 633, type: !21)
!491 = !DILocalVariable(name: "n", scope: !488, file: !1, line: 634, type: !21)
!492 = !DILocalVariable(name: "i", scope: !488, file: !1, line: 636, type: !21)
!493 = !DILocalVariable(name: "action", scope: !488, file: !1, line: 638, type: !21)
!494 = !DILocalVariable(name: "argv", scope: !488, file: !1, line: 650, type: !21)
!495 = !DILocalVariable(name: "rc", scope: !488, file: !1, line: 654, type: !21)
!496 = !DILocation(line: 633, column: 5, scope: !488)
!497 = !DILocation(line: 633, scope: !488)
!498 = !DILocation(line: 634, column: 5, scope: !488)
!499 = !DILocation(line: 634, scope: !488)
!500 = !DILocation(line: 636, column: 5, scope: !488)
!501 = !DILocation(line: 636, scope: !488)
!502 = !DILocation(line: 637, column: 5, scope: !488)
!503 = !DILocation(line: 638, column: 9, scope: !488)
!504 = !DILocation(line: 638, scope: !488)
!505 = !DILocation(line: 668, column: 10, scope: !488)
!506 = !DILocation(line: 669, column: 5, scope: !488)
!507 = !DILocation(line: 643, column: 29, scope: !488)
!508 = !DILocation(line: 644, column: 15, scope: !488)
!509 = !DILocation(line: 665, column: 15, scope: !488)
!510 = !DILocation(line: 647, column: 29, scope: !488)
!511 = !DILocation(line: 648, column: 17, scope: !488)
!512 = !DILocation(line: 650, column: 13, scope: !488)
!513 = !DILocation(line: 650, scope: !488)
!514 = !DILocation(line: 654, column: 13, scope: !488)
!515 = !DILocation(line: 654, scope: !488)
!516 = !DILocation(line: 656, column: 29, scope: !488)
!517 = !DILocation(line: 657, column: 17, scope: !488)
!518 = !DILocation(line: 660, column: 32, scope: !488)
!519 = !DILocation(line: 661, column: 29, scope: !488)
!520 = !DILocation(line: 662, column: 17, scope: !488)
!521 = !DILocation(line: 664, column: 27, scope: !488)
!522 = distinct !DISubprogram(name: "build_unit_argv", linkageName: "build_unit_argv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!523 = !DILocation(line: 682, column: 5, scope: !522)
