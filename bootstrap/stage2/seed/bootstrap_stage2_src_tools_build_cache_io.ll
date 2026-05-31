; ModuleID = 'bootstrap/stage2/src/tools/build/cache_io.vl'
source_filename = "bootstrap/stage2/src/tools/build/cache_io.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@CACHE_INDEX_VERSION_V1 = constant i64 1
@CACHE_INDEX_DIR_MODE = constant i64 493
@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.3 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"cache_io: parallel-list invariant broken in \00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c".vela/cache\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"index.toml\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"objects\00" }>
@.vstr.7 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"cache_index_put\00" }>
@.vstr.8 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"cache_index_remove\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"could not read cache index: \00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"malformed cache index: \00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"could not create cache dir: \00" }>
@.vstr.15 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"could not write cache index: \00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer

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

declare i64 @eprintln(i64)

declare i64 @toml_parse_into(i64, i64, i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

declare i64 @fs_read_error_code(i64)

declare i64 @fs_write_file_atomic(i64, i64)

declare i64 @fs_write_ok(i64)

declare i64 @fs_write_error_code(i64)

declare i64 @fs_make_dir_p(i64, i64)

declare i64 @fs_file_exists(i64)

declare i64 @cache_index_serialise(i64)

declare i64 @cache_index_load_from_doc(i64, i64)

define i64 @CacheIndex.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @CacheIndex.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_compiler_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %compiler_version = load i64, ptr %f.ptr, align 8
  ret i64 %compiler_version
}

define i64 @CacheIndex.__field_set_compiler_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %target = load i64, ptr %f.ptr, align 8
  ret i64 %target
}

define i64 @CacheIndex.__field_set_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_created_unix(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %created_unix = load i64, ptr %f.ptr, align 8
  ret i64 %created_unix
}

define i64 @CacheIndex.__field_set_created_unix(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_stats(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %stats = load i64, ptr %f.ptr, align 8
  ret i64 %stats
}

define i64 @CacheIndex.__field_set_stats(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_keys(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %entry_keys = load i64, ptr %f.ptr, align 8
  ret i64 %entry_keys
}

define i64 @CacheIndex.__field_set_entry_keys(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_src_hashes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %entry_src_hashes = load i64, ptr %f.ptr, align 8
  ret i64 %entry_src_hashes
}

define i64 @CacheIndex.__field_set_entry_src_hashes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_flags_hashes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %entry_flags_hashes = load i64, ptr %f.ptr, align 8
  ret i64 %entry_flags_hashes
}

define i64 @CacheIndex.__field_set_entry_flags_hashes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_dep_hashes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %entry_dep_hashes = load i64, ptr %f.ptr, align 8
  ret i64 %entry_dep_hashes
}

define i64 @CacheIndex.__field_set_entry_dep_hashes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_targets(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %entry_targets = load i64, ptr %f.ptr, align 8
  ret i64 %entry_targets
}

define i64 @CacheIndex.__field_set_entry_targets(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_paths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %entry_paths = load i64, ptr %f.ptr, align 8
  ret i64 %entry_paths
}

define i64 @CacheIndex.__field_set_entry_paths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_sizes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %entry_sizes = load i64, ptr %f.ptr, align 8
  ret i64 %entry_sizes
}

define i64 @CacheIndex.__field_set_entry_sizes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_created(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %entry_created = load i64, ptr %f.ptr, align 8
  ret i64 %entry_created
}

define i64 @CacheIndex.__field_set_entry_created(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_last_used(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %entry_last_used = load i64, ptr %f.ptr, align 8
  ret i64 %entry_last_used
}

define i64 @CacheIndex.__field_set_entry_last_used(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_entry_hit_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  %entry_hit_counts = load i64, ptr %f.ptr, align 8
  ret i64 %entry_hit_counts
}

define i64 @CacheIndex.__field_set_entry_hit_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndex.__field_get_load_skipped_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  %load_skipped_count = load i64, ptr %f.ptr, align 8
  ret i64 %load_skipped_count
}

define i64 @CacheIndex.__field_set_load_skipped_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndexResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @CacheIndexResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndexResult.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_code = load i64, ptr %f.ptr, align 8
  ret i64 %error_code
}

define i64 @CacheIndexResult.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndexResult.__field_get_error_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_message = load i64, ptr %f.ptr, align 8
  ret i64 %error_message
}

define i64 @CacheIndexResult.__field_set_error_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheIndexResult.__field_get_index_present(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %index_present = load i64, ptr %f.ptr, align 8
  ret i64 %index_present
}

define i64 @CacheIndexResult.__field_set_index_present(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @ci_concat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @ci_concat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %c, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !6
  %call = call i64 @ci_concat(i64 %a1, i64 %b2), !dbg !11
  %c3 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @ci_concat(i64 %call, i64 %c3), !dbg !11
  ret i64 %call4, !dbg !11
}

define internal i64 @ci_key_src(i64 %0) !dbg !12 {
entry:
  %k = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %k, align 8, !dbg !11
  %k1 = load i64, ptr %k, align 8, !dbg !13, !tbaa !6
  %call = call i64 @CacheKey.__field_get_source_hash(i64 %k1), !dbg !13
  ret i64 %call, !dbg !13
}

declare i64 @CacheKey.__field_get_source_hash(i64)

define internal i64 @ci_key_flag(i64 %0) !dbg !14 {
entry:
  %k = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %k, align 8, !dbg !13
  %k1 = load i64, ptr %k, align 8, !dbg !15, !tbaa !6
  %call = call i64 @CacheKey.__field_get_flags_hash(i64 %k1), !dbg !15
  ret i64 %call, !dbg !15
}

declare i64 @CacheKey.__field_get_flags_hash(i64)

define internal i64 @ci_key_dep(i64 %0) !dbg !16 {
entry:
  %k = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %k, align 8, !dbg !15
  %k1 = load i64, ptr %k, align 8, !dbg !17, !tbaa !6
  %call = call i64 @CacheKey.__field_get_dep_hash(i64 %k1), !dbg !17
  ret i64 %call, !dbg !17
}

declare i64 @CacheKey.__field_get_dep_hash(i64)

define internal i64 @ci_key_tgt(i64 %0) !dbg !18 {
entry:
  %k = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %k, align 8, !dbg !17
  %k1 = load i64, ptr %k, align 8, !dbg !19, !tbaa !6
  %call = call i64 @CacheKey.__field_get_target(i64 %k1), !dbg !19
  ret i64 %call, !dbg !19
}

declare i64 @CacheKey.__field_get_target(i64)

define internal i64 @ci_entry_key(i64 %0) !dbg !20 {
entry:
  %e = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %e, align 8, !dbg !19
  %e1 = load i64, ptr %e, align 8, !dbg !21, !tbaa !6
  %call = call i64 @CacheEntry.__field_get_key(i64 %e1), !dbg !21
  ret i64 %call, !dbg !21
}

declare i64 @CacheEntry.__field_get_key(i64)

define internal i64 @ci_entry_path(i64 %0) !dbg !22 {
entry:
  %e = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %e, align 8, !dbg !21
  %e1 = load i64, ptr %e, align 8, !dbg !23, !tbaa !6
  %call = call i64 @CacheEntry.__field_get_artifact_path(i64 %e1), !dbg !23
  ret i64 %call, !dbg !23
}

declare i64 @CacheEntry.__field_get_artifact_path(i64)

define internal i64 @ci_entry_size(i64 %0) !dbg !24 {
entry:
  %e = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %e, align 8, !dbg !23
  %e1 = load i64, ptr %e, align 8, !dbg !25, !tbaa !6
  %call = call i64 @CacheEntry.__field_get_size_bytes(i64 %e1), !dbg !25
  ret i64 %call, !dbg !25
}

declare i64 @CacheEntry.__field_get_size_bytes(i64)

define internal i64 @ci_entry_created(i64 %0) !dbg !26 {
entry:
  %e = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %e, align 8, !dbg !25
  %e1 = load i64, ptr %e, align 8, !dbg !27, !tbaa !6
  %call = call i64 @CacheEntry.__field_get_created_at(i64 %e1), !dbg !27
  ret i64 %call, !dbg !27
}

declare i64 @CacheEntry.__field_get_created_at(i64)

define internal i64 @ci_entry_last(i64 %0) !dbg !28 {
entry:
  %e = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %e, align 8, !dbg !27
  %e1 = load i64, ptr %e, align 8, !dbg !29, !tbaa !6
  %call = call i64 @CacheEntry.__field_get_last_accessed(i64 %e1), !dbg !29
  ret i64 %call, !dbg !29
}

declare i64 @CacheEntry.__field_get_last_accessed(i64)

define internal i64 @ci_entry_hits(i64 %0) !dbg !30 {
entry:
  %e = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %e, align 8, !dbg !29
  %e1 = load i64, ptr %e, align 8, !dbg !31, !tbaa !6
  %call = call i64 @CacheEntry.__field_get_hit_count(i64 %e1), !dbg !31
  ret i64 %call, !dbg !31
}

declare i64 @CacheEntry.__field_get_hit_count(i64)

define internal i64 @ci_compose_key_string(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !32 {
entry:
  %src = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %src, align 8, !dbg !31
  %flags = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %flags, align 8, !dbg !31
  %dep = alloca i64, align 8, !dbg !31
  store i64 %2, ptr %dep, align 8, !dbg !31
  %target = alloca i64, align 8, !dbg !31
  store i64 %3, ptr %target, align 8, !dbg !31
  %src1 = load i64, ptr %src, align 8, !dbg !33, !tbaa !6
  %flags2 = load i64, ptr %flags, align 8, !dbg !33, !tbaa !6
  %call = call i64 @ci_concat3(i64 %src1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %flags2), !dbg !33
  %dep3 = load i64, ptr %dep, align 8, !dbg !33, !tbaa !6
  %target4 = load i64, ptr %target, align 8, !dbg !33, !tbaa !6
  %call5 = call i64 @ci_concat3(i64 %dep3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %target4), !dbg !33
  %call6 = call i64 @ci_concat3(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call5), !dbg !33
  ret i64 %call6, !dbg !33
}

define internal i64 @ci_invariant_lengths_equal(i64 %0) !dbg !34 {
entry:
  %idx = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %idx, align 8, !dbg !33
  %idx1 = load i64, ptr %idx, align 8, !dbg !38, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !38
  %entry_keys = load i64, ptr %field, align 8, !dbg !38
  %call = call i64 @List.len(i64 %entry_keys), !dbg !38
  %n = alloca i64, align 8, !dbg !38
  store i64 %call, ptr %n, align 8, !dbg !38
    #dbg_declare(ptr %n, !36, !DIExpression(), !39)
  %idx2 = load i64, ptr %idx, align 8, !dbg !38, !tbaa !6
  %s.ptr3 = inttoptr i64 %idx2 to ptr, !dbg !38
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !38
  %entry_src_hashes = load i64, ptr %field4, align 8, !dbg !38
  %call5 = call i64 @List.len(i64 %entry_src_hashes), !dbg !38
  %ne = icmp ne i64 %call5, %call, !dbg !38
  %ne.i64 = zext i1 %ne to i64, !dbg !38
  %cond = trunc i64 %ne.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 0, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %idx6 = load i64, ptr %idx, align 8, !dbg !40, !tbaa !6
  %s.ptr7 = inttoptr i64 %idx6 to ptr, !dbg !40
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 7, !dbg !40
  %entry_flags_hashes = load i64, ptr %field8, align 8, !dbg !40
  %call9 = call i64 @List.len(i64 %entry_flags_hashes), !dbg !40
  %ne10 = icmp ne i64 %call9, %call, !dbg !40
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !40
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !40
  br i1 %cond12, label %then13, label %else14, !dbg !40

then13:                                           ; preds = %merge
  ret i64 0, !dbg !41

else14:                                           ; preds = %merge
  br label %merge15, !dbg !41

merge15:                                          ; preds = %else14
  %idx16 = load i64, ptr %idx, align 8, !dbg !41, !tbaa !6
  %s.ptr17 = inttoptr i64 %idx16 to ptr, !dbg !41
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 8, !dbg !41
  %entry_dep_hashes = load i64, ptr %field18, align 8, !dbg !41
  %call19 = call i64 @List.len(i64 %entry_dep_hashes), !dbg !41
  %ne20 = icmp ne i64 %call19, %call, !dbg !41
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !41
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !41
  br i1 %cond22, label %then23, label %else24, !dbg !41

then23:                                           ; preds = %merge15
  ret i64 0, !dbg !42

else24:                                           ; preds = %merge15
  br label %merge25, !dbg !42

merge25:                                          ; preds = %else24
  %idx26 = load i64, ptr %idx, align 8, !dbg !42, !tbaa !6
  %s.ptr27 = inttoptr i64 %idx26 to ptr, !dbg !42
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 9, !dbg !42
  %entry_targets = load i64, ptr %field28, align 8, !dbg !42
  %call29 = call i64 @List.len(i64 %entry_targets), !dbg !42
  %ne30 = icmp ne i64 %call29, %call, !dbg !42
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !42
  %cond32 = trunc i64 %ne.i6431 to i1, !dbg !42
  br i1 %cond32, label %then33, label %else34, !dbg !42

then33:                                           ; preds = %merge25
  ret i64 0, !dbg !43

else34:                                           ; preds = %merge25
  br label %merge35, !dbg !43

merge35:                                          ; preds = %else34
  %idx36 = load i64, ptr %idx, align 8, !dbg !43, !tbaa !6
  %s.ptr37 = inttoptr i64 %idx36 to ptr, !dbg !43
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 10, !dbg !43
  %entry_paths = load i64, ptr %field38, align 8, !dbg !43
  %call39 = call i64 @List.len(i64 %entry_paths), !dbg !43
  %ne40 = icmp ne i64 %call39, %call, !dbg !43
  %ne.i6441 = zext i1 %ne40 to i64, !dbg !43
  %cond42 = trunc i64 %ne.i6441 to i1, !dbg !43
  br i1 %cond42, label %then43, label %else44, !dbg !43

then43:                                           ; preds = %merge35
  ret i64 0, !dbg !44

else44:                                           ; preds = %merge35
  br label %merge45, !dbg !44

merge45:                                          ; preds = %else44
  %idx46 = load i64, ptr %idx, align 8, !dbg !44, !tbaa !6
  %s.ptr47 = inttoptr i64 %idx46 to ptr, !dbg !44
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 11, !dbg !44
  %entry_sizes = load i64, ptr %field48, align 8, !dbg !44
  %call49 = call i64 @List.len(i64 %entry_sizes), !dbg !44
  %ne50 = icmp ne i64 %call49, %call, !dbg !44
  %ne.i6451 = zext i1 %ne50 to i64, !dbg !44
  %cond52 = trunc i64 %ne.i6451 to i1, !dbg !44
  br i1 %cond52, label %then53, label %else54, !dbg !44

then53:                                           ; preds = %merge45
  ret i64 0, !dbg !45

else54:                                           ; preds = %merge45
  br label %merge55, !dbg !45

merge55:                                          ; preds = %else54
  %idx56 = load i64, ptr %idx, align 8, !dbg !45, !tbaa !6
  %s.ptr57 = inttoptr i64 %idx56 to ptr, !dbg !45
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 12, !dbg !45
  %entry_created = load i64, ptr %field58, align 8, !dbg !45
  %call59 = call i64 @List.len(i64 %entry_created), !dbg !45
  %ne60 = icmp ne i64 %call59, %call, !dbg !45
  %ne.i6461 = zext i1 %ne60 to i64, !dbg !45
  %cond62 = trunc i64 %ne.i6461 to i1, !dbg !45
  br i1 %cond62, label %then63, label %else64, !dbg !45

then63:                                           ; preds = %merge55
  ret i64 0, !dbg !46

else64:                                           ; preds = %merge55
  br label %merge65, !dbg !46

merge65:                                          ; preds = %else64
  %idx66 = load i64, ptr %idx, align 8, !dbg !46, !tbaa !6
  %s.ptr67 = inttoptr i64 %idx66 to ptr, !dbg !46
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 13, !dbg !46
  %entry_last_used = load i64, ptr %field68, align 8, !dbg !46
  %call69 = call i64 @List.len(i64 %entry_last_used), !dbg !46
  %ne70 = icmp ne i64 %call69, %call, !dbg !46
  %ne.i6471 = zext i1 %ne70 to i64, !dbg !46
  %cond72 = trunc i64 %ne.i6471 to i1, !dbg !46
  br i1 %cond72, label %then73, label %else74, !dbg !46

then73:                                           ; preds = %merge65
  ret i64 0, !dbg !47

else74:                                           ; preds = %merge65
  br label %merge75, !dbg !47

merge75:                                          ; preds = %else74
  %idx76 = load i64, ptr %idx, align 8, !dbg !47, !tbaa !6
  %s.ptr77 = inttoptr i64 %idx76 to ptr, !dbg !47
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 14, !dbg !47
  %entry_hit_counts = load i64, ptr %field78, align 8, !dbg !47
  %call79 = call i64 @List.len(i64 %entry_hit_counts), !dbg !47
  %ne80 = icmp ne i64 %call79, %call, !dbg !47
  %ne.i6481 = zext i1 %ne80 to i64, !dbg !47
  %cond82 = trunc i64 %ne.i6481 to i1, !dbg !47
  br i1 %cond82, label %then83, label %else84, !dbg !47

then83:                                           ; preds = %merge75
  ret i64 0, !dbg !48

else84:                                           ; preds = %merge75
  br label %merge85, !dbg !48

merge85:                                          ; preds = %else84
  ret i64 1, !dbg !49
}

declare i64 @List.len(i64)

define internal i64 @ci_check_invariant(i64 %0, i64 %1) !dbg !50 {
entry:
  %idx = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %idx, align 8, !dbg !49
  %where_ = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %where_, align 8, !dbg !49
  %idx1 = load i64, ptr %idx, align 8, !dbg !49, !tbaa !6
  %call = call i64 @ci_invariant_lengths_equal(i64 %idx1), !dbg !49
  %not.cmp = icmp eq i64 %call, 0, !dbg !49
  %not = zext i1 %not.cmp to i64, !dbg !49
  %cond = trunc i64 %not to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %where_2 = load i64, ptr %where_, align 8, !dbg !49, !tbaa !6
  %call3 = call i64 @ci_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %where_2), !dbg !49
  %call4 = call i64 @eprintln(i64 %call3), !dbg !49
  br label %merge, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !49
  ret i64 %ifval, !dbg !49
}

define i64 @cache_index_dir(i64 %0) !dbg !51 {
entry:
  %project_root = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %project_root, align 8, !dbg !49
  %project_root1 = load i64, ptr %project_root, align 8, !dbg !52, !tbaa !6
  %call = call i64 @fs_path_join(i64 %project_root1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !52
  ret i64 %call, !dbg !52
}

define i64 @cache_index_path(i64 %0) !dbg !53 {
entry:
  %project_root = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %project_root, align 8, !dbg !52
  %project_root1 = load i64, ptr %project_root, align 8, !dbg !54, !tbaa !6
  %call = call i64 @cache_index_dir(i64 %project_root1), !dbg !54
  %call2 = call i64 @fs_path_join(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !54
  ret i64 %call2, !dbg !54
}

define i64 @cache_index_objects_dir(i64 %0) !dbg !55 {
entry:
  %project_root = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %project_root, align 8, !dbg !54
  %project_root1 = load i64, ptr %project_root, align 8, !dbg !56, !tbaa !6
  %call = call i64 @cache_index_dir(i64 %project_root1), !dbg !56
  %call2 = call i64 @fs_path_join(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !56
  ret i64 %call2, !dbg !56
}

define i64 @cache_index_default(i64 %0, i64 %1) !dbg !57 {
entry:
  %compiler_version = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %compiler_version, align 8, !dbg !56
  %target = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %target, align 8, !dbg !56
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 1, ptr %field, align 8, !dbg !58
  %compiler_version1 = load i64, ptr %compiler_version, align 8, !dbg !58, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 %compiler_version1, ptr %field2, align 8, !dbg !58
  %target3 = load i64, ptr %target, align 8, !dbg !58, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 %target3, ptr %field4, align 8, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !58
  store i64 0, ptr %field5, align 8, !dbg !58
  %call = call i64 @cache_stats_create(), !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !58
  store i64 %call, ptr %field6, align 8, !dbg !58
  %call7 = call i64 @List.new(), !dbg !58
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !58
  store i64 %call7, ptr %field8, align 8, !dbg !58
  %call9 = call i64 @List.new(), !dbg !58
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !58
  store i64 %call9, ptr %field10, align 8, !dbg !58
  %call11 = call i64 @List.new(), !dbg !58
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !58
  store i64 %call11, ptr %field12, align 8, !dbg !58
  %call13 = call i64 @List.new(), !dbg !58
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !58
  store i64 %call13, ptr %field14, align 8, !dbg !58
  %call15 = call i64 @List.new(), !dbg !58
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !58
  store i64 %call15, ptr %field16, align 8, !dbg !58
  %call17 = call i64 @List.new(), !dbg !58
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !58
  store i64 %call17, ptr %field18, align 8, !dbg !58
  %call19 = call i64 @List.new(), !dbg !58
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !58
  store i64 %call19, ptr %field20, align 8, !dbg !58
  %call21 = call i64 @List.new(), !dbg !58
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !58
  store i64 %call21, ptr %field22, align 8, !dbg !58
  %call23 = call i64 @List.new(), !dbg !58
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !58
  store i64 %call23, ptr %field24, align 8, !dbg !58
  %call25 = call i64 @List.new(), !dbg !58
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !58
  store i64 %call25, ptr %field26, align 8, !dbg !58
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !58
  store i64 0, ptr %field27, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  ret i64 %struct.i64, !dbg !58
}

declare noalias ptr @malloc(i32)

declare i64 @cache_stats_create()

declare i64 @List.new()

define i64 @cache_index_get_index(i64 %0, i64 %1) !dbg !59 {
entry:
  %idx = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %idx, align 8, !dbg !58
  %key_string = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %key_string, align 8, !dbg !58
  %idx1 = load i64, ptr %idx, align 8, !dbg !63, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !63
  %entry_keys = load i64, ptr %field, align 8, !dbg !63
  %keys = alloca i64, align 8, !dbg !63
  store i64 %entry_keys, ptr %keys, align 8, !dbg !63
    #dbg_declare(ptr %keys, !61, !DIExpression(), !64)
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65, !tbaa !6
    #dbg_declare(ptr %i, !62, !DIExpression(), !66)
  br label %while.cond, !dbg !67

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_keys), !dbg !67
  %lt = icmp slt i64 %i2, %tlen, !dbg !67
  %lt.i64 = zext i1 %lt to i64, !dbg !67
  %cond = trunc i64 %lt.i64 to i1, !dbg !67
  br i1 %cond, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_keys, i64 %i3), !dbg !67
  %key_string4 = load i64, ptr %key_string, align 8, !dbg !67, !tbaa !6
  %streq = call i64 @str_eq(i64 %tget, i64 %key_string4), !dbg !67
  %cond5 = trunc i64 %streq to i1, !dbg !67
  br i1 %cond5, label %then, label %else, !dbg !67

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !68

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !69, !tbaa !6
  ret i64 %i6, !dbg !69

else:                                             ; preds = %while.body
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %add = add i64 %i7, 1, !dbg !70
  store i64 %add, ptr %i, align 8, !dbg !70, !tbaa !6
  br label %while.cond, !dbg !70
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @cache_index_get_index_attached(i64 %0, i64 %1) !dbg !71 {
entry:
  %idx = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %idx, align 8, !dbg !68
  %key_string = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %key_string, align 8, !dbg !68
  %idx1 = load i64, ptr %idx, align 8, !dbg !72, !tbaa !6
  %key_string2 = load i64, ptr %key_string, align 8, !dbg !72, !tbaa !6
  %call = call i64 @cache_index_get_index(i64 %idx1, i64 %key_string2), !dbg !72
  ret i64 %call, !dbg !72
}

define i64 @cache_index_size(i64 %0) !dbg !73 {
entry:
  %idx = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %idx, align 8, !dbg !72
  %idx1 = load i64, ptr %idx, align 8, !dbg !76, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !76
  %entry_keys = load i64, ptr %field, align 8, !dbg !76
  %keys = alloca i64, align 8, !dbg !76
  store i64 %entry_keys, ptr %keys, align 8, !dbg !76
    #dbg_declare(ptr %keys, !75, !DIExpression(), !77)
  %tlen = call i64 @__typed_list_len(i64 %entry_keys), !dbg !78
  ret i64 %tlen, !dbg !78
}

define i64 @cache_index_entries_count(i64 %0) !dbg !79 {
entry:
  %idx = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %idx, align 8, !dbg !78
  %idx1 = load i64, ptr %idx, align 8, !dbg !80, !tbaa !6
  %call = call i64 @cache_index_size(i64 %idx1), !dbg !80
  ret i64 %call, !dbg !80
}

define i64 @cache_index_put(i64 %0, i64 %1) !dbg !81 {
entry:
  %idx = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %idx, align 8, !dbg !80
  %e = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %e, align 8, !dbg !80
  %e1 = load i64, ptr %e, align 8, !dbg !87, !tbaa !6
  %ref = load ptr, ptr %e, align 8, !dbg !87, !tbaa !88
  %call = call i64 @ci_entry_key(ptr %ref), !dbg !87
  %k = alloca i64, align 8, !dbg !87
  store i64 %call, ptr %k, align 8, !dbg !87
    #dbg_declare(ptr %k, !83, !DIExpression(), !90)
  %call2 = call i64 @ci_key_src(i64 %call), !dbg !91
  %call3 = call i64 @ci_key_flag(i64 %call), !dbg !91
  %call4 = call i64 @ci_key_dep(i64 %call), !dbg !91
  %call5 = call i64 @ci_key_tgt(i64 %call), !dbg !91
  %call6 = call i64 @ci_compose_key_string(i64 %call2, i64 %call3, i64 %call4, i64 %call5), !dbg !91
  %ks = alloca i64, align 8, !dbg !91
  store i64 %call6, ptr %ks, align 8, !dbg !91
    #dbg_declare(ptr %ks, !84, !DIExpression(), !92)
  %idx7 = load i64, ptr %idx, align 8, !dbg !93, !tbaa !6
  %call8 = call i64 @cache_index_get_index(i64 %idx7, i64 %call6), !dbg !93
  %existing = alloca i64, align 8, !dbg !93
  store i64 %call8, ptr %existing, align 8, !dbg !93
    #dbg_declare(ptr %existing, !85, !DIExpression(), !94)
  %replaced = alloca i64, align 8, !dbg !95
  store i64 0, ptr %replaced, align 8, !dbg !95, !tbaa !6
    #dbg_declare(ptr %replaced, !86, !DIExpression(), !96)
  %ge = icmp sge i64 %call8, 0, !dbg !95
  %ge.i64 = zext i1 %ge to i64, !dbg !95
  %cond = trunc i64 %ge.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  %idx9 = load i64, ptr %idx, align 8, !dbg !95, !tbaa !6
  %call10 = call i64 @cache_index_remove(i64 %idx9, i64 %call6), !dbg !95
  store i64 1, ptr %replaced, align 8, !dbg !97, !tbaa !6
  br label %merge, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !97
  %idx11 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr = inttoptr i64 %idx11 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !97
  %entry_keys = load i64, ptr %field, align 8, !dbg !97
  %call12 = call i64 @List.push(i64 %entry_keys, i64 %call6), !dbg !97
  %idx13 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr14 = inttoptr i64 %idx13 to ptr, !dbg !97
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 6, !dbg !97
  %entry_src_hashes = load i64, ptr %field15, align 8, !dbg !97
  %call16 = call i64 @ci_key_src(i64 %call), !dbg !97
  %call17 = call i64 @List.push(i64 %entry_src_hashes, i64 %call16), !dbg !97
  %idx18 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr19 = inttoptr i64 %idx18 to ptr, !dbg !97
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 7, !dbg !97
  %entry_flags_hashes = load i64, ptr %field20, align 8, !dbg !97
  %call21 = call i64 @ci_key_flag(i64 %call), !dbg !97
  %call22 = call i64 @List.push(i64 %entry_flags_hashes, i64 %call21), !dbg !97
  %idx23 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr24 = inttoptr i64 %idx23 to ptr, !dbg !97
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 8, !dbg !97
  %entry_dep_hashes = load i64, ptr %field25, align 8, !dbg !97
  %call26 = call i64 @ci_key_dep(i64 %call), !dbg !97
  %call27 = call i64 @List.push(i64 %entry_dep_hashes, i64 %call26), !dbg !97
  %idx28 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr29 = inttoptr i64 %idx28 to ptr, !dbg !97
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 9, !dbg !97
  %entry_targets = load i64, ptr %field30, align 8, !dbg !97
  %call31 = call i64 @ci_key_tgt(i64 %call), !dbg !97
  %call32 = call i64 @List.push(i64 %entry_targets, i64 %call31), !dbg !97
  %idx33 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr34 = inttoptr i64 %idx33 to ptr, !dbg !97
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 10, !dbg !97
  %entry_paths = load i64, ptr %field35, align 8, !dbg !97
  %e36 = load i64, ptr %e, align 8, !dbg !97, !tbaa !6
  %ref37 = load ptr, ptr %e, align 8, !dbg !97, !tbaa !88
  %call38 = call i64 @ci_entry_path(ptr %ref37), !dbg !97
  %call39 = call i64 @List.push(i64 %entry_paths, i64 %call38), !dbg !97
  %idx40 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr41 = inttoptr i64 %idx40 to ptr, !dbg !97
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 11, !dbg !97
  %entry_sizes = load i64, ptr %field42, align 8, !dbg !97
  %e43 = load i64, ptr %e, align 8, !dbg !97, !tbaa !6
  %ref44 = load ptr, ptr %e, align 8, !dbg !97, !tbaa !88
  %call45 = call i64 @ci_entry_size(ptr %ref44), !dbg !97
  %call46 = call i64 @List.push(i64 %entry_sizes, i64 %call45), !dbg !97
  %idx47 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr48 = inttoptr i64 %idx47 to ptr, !dbg !97
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 12, !dbg !97
  %entry_created = load i64, ptr %field49, align 8, !dbg !97
  %e50 = load i64, ptr %e, align 8, !dbg !97, !tbaa !6
  %ref51 = load ptr, ptr %e, align 8, !dbg !97, !tbaa !88
  %call52 = call i64 @ci_entry_created(ptr %ref51), !dbg !97
  %call53 = call i64 @List.push(i64 %entry_created, i64 %call52), !dbg !97
  %idx54 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr55 = inttoptr i64 %idx54 to ptr, !dbg !97
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 13, !dbg !97
  %entry_last_used = load i64, ptr %field56, align 8, !dbg !97
  %e57 = load i64, ptr %e, align 8, !dbg !97, !tbaa !6
  %ref58 = load ptr, ptr %e, align 8, !dbg !97, !tbaa !88
  %call59 = call i64 @ci_entry_last(ptr %ref58), !dbg !97
  %call60 = call i64 @List.push(i64 %entry_last_used, i64 %call59), !dbg !97
  %idx61 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %s.ptr62 = inttoptr i64 %idx61 to ptr, !dbg !97
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 14, !dbg !97
  %entry_hit_counts = load i64, ptr %field63, align 8, !dbg !97
  %e64 = load i64, ptr %e, align 8, !dbg !97, !tbaa !6
  %ref65 = load ptr, ptr %e, align 8, !dbg !97, !tbaa !88
  %call66 = call i64 @ci_entry_hits(ptr %ref65), !dbg !97
  %call67 = call i64 @List.push(i64 %entry_hit_counts, i64 %call66), !dbg !97
  %idx68 = load i64, ptr %idx, align 8, !dbg !97, !tbaa !6
  %call69 = call i64 @ci_check_invariant(i64 %idx68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !97
  %replaced70 = load i64, ptr %replaced, align 8, !dbg !98, !tbaa !6
  ret i64 %replaced70, !dbg !98
}

define i64 @cache_index_remove(i64 %0, i64 %1) !dbg !99 {
entry:
  %idx = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %idx, align 8, !dbg !98
  %key_string = alloca i64, align 8, !dbg !98
  store i64 %1, ptr %key_string, align 8, !dbg !98
  %idx1 = load i64, ptr %idx, align 8, !dbg !129, !tbaa !6
  %key_string2 = load i64, ptr %key_string, align 8, !dbg !129, !tbaa !6
  %call = call i64 @cache_index_get_index(i64 %idx1, i64 %key_string2), !dbg !129
  %pos = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %pos, align 8, !dbg !129
    #dbg_declare(ptr %pos, !101, !DIExpression(), !130)
  %lt = icmp slt i64 %call, 0, !dbg !129
  %lt.i64 = zext i1 %lt to i64, !dbg !129
  %cond = trunc i64 %lt.i64 to i1, !dbg !129
  br i1 %cond, label %then, label %else, !dbg !129

then:                                             ; preds = %entry
  ret i64 0, !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %nk = alloca i64, align 8, !dbg !132
  %call3 = call i64 @List.new(), !dbg !132
  store i64 %call3, ptr %nk, align 8, !dbg !132, !tbaa !6
    #dbg_declare(ptr %nk, !102, !DIExpression(), !133)
  %nsh = alloca i64, align 8, !dbg !134
  %call4 = call i64 @List.new(), !dbg !134
  store i64 %call4, ptr %nsh, align 8, !dbg !134, !tbaa !6
    #dbg_declare(ptr %nsh, !103, !DIExpression(), !135)
  %nfh = alloca i64, align 8, !dbg !136
  %call5 = call i64 @List.new(), !dbg !136
  store i64 %call5, ptr %nfh, align 8, !dbg !136, !tbaa !6
    #dbg_declare(ptr %nfh, !104, !DIExpression(), !137)
  %ndh = alloca i64, align 8, !dbg !138
  %call6 = call i64 @List.new(), !dbg !138
  store i64 %call6, ptr %ndh, align 8, !dbg !138, !tbaa !6
    #dbg_declare(ptr %ndh, !105, !DIExpression(), !139)
  %nt = alloca i64, align 8, !dbg !140
  %call7 = call i64 @List.new(), !dbg !140
  store i64 %call7, ptr %nt, align 8, !dbg !140, !tbaa !6
    #dbg_declare(ptr %nt, !106, !DIExpression(), !141)
  %np = alloca i64, align 8, !dbg !142
  %call8 = call i64 @List.new(), !dbg !142
  store i64 %call8, ptr %np, align 8, !dbg !142, !tbaa !6
    #dbg_declare(ptr %np, !107, !DIExpression(), !143)
  %nz = alloca i64, align 8, !dbg !144
  %call9 = call i64 @List.new(), !dbg !144
  store i64 %call9, ptr %nz, align 8, !dbg !144, !tbaa !6
    #dbg_declare(ptr %nz, !108, !DIExpression(), !145)
  %nc = alloca i64, align 8, !dbg !146
  %call10 = call i64 @List.new(), !dbg !146
  store i64 %call10, ptr %nc, align 8, !dbg !146, !tbaa !6
    #dbg_declare(ptr %nc, !109, !DIExpression(), !147)
  %nl = alloca i64, align 8, !dbg !148
  %call11 = call i64 @List.new(), !dbg !148
  store i64 %call11, ptr %nl, align 8, !dbg !148, !tbaa !6
    #dbg_declare(ptr %nl, !110, !DIExpression(), !149)
  %nh = alloca i64, align 8, !dbg !150
  %call12 = call i64 @List.new(), !dbg !150
  store i64 %call12, ptr %nh, align 8, !dbg !150, !tbaa !6
    #dbg_declare(ptr %nh, !111, !DIExpression(), !151)
  %idx13 = load i64, ptr %idx, align 8, !dbg !152, !tbaa !6
  %s.ptr = inttoptr i64 %idx13 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !152
  %entry_keys = load i64, ptr %field, align 8, !dbg !152
  %old_keys = alloca i64, align 8, !dbg !152
  store i64 %entry_keys, ptr %old_keys, align 8, !dbg !152
    #dbg_declare(ptr %old_keys, !112, !DIExpression(), !153)
  %idx14 = load i64, ptr %idx, align 8, !dbg !154, !tbaa !6
  %s.ptr15 = inttoptr i64 %idx14 to ptr, !dbg !154
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 6, !dbg !154
  %entry_src_hashes = load i64, ptr %field16, align 8, !dbg !154
  %old_src = alloca i64, align 8, !dbg !154
  store i64 %entry_src_hashes, ptr %old_src, align 8, !dbg !154
    #dbg_declare(ptr %old_src, !113, !DIExpression(), !155)
  %idx17 = load i64, ptr %idx, align 8, !dbg !156, !tbaa !6
  %s.ptr18 = inttoptr i64 %idx17 to ptr, !dbg !156
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 7, !dbg !156
  %entry_flags_hashes = load i64, ptr %field19, align 8, !dbg !156
  %old_flg = alloca i64, align 8, !dbg !156
  store i64 %entry_flags_hashes, ptr %old_flg, align 8, !dbg !156
    #dbg_declare(ptr %old_flg, !114, !DIExpression(), !157)
  %idx20 = load i64, ptr %idx, align 8, !dbg !158, !tbaa !6
  %s.ptr21 = inttoptr i64 %idx20 to ptr, !dbg !158
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 8, !dbg !158
  %entry_dep_hashes = load i64, ptr %field22, align 8, !dbg !158
  %old_dep = alloca i64, align 8, !dbg !158
  store i64 %entry_dep_hashes, ptr %old_dep, align 8, !dbg !158
    #dbg_declare(ptr %old_dep, !115, !DIExpression(), !159)
  %idx23 = load i64, ptr %idx, align 8, !dbg !160, !tbaa !6
  %s.ptr24 = inttoptr i64 %idx23 to ptr, !dbg !160
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 9, !dbg !160
  %entry_targets = load i64, ptr %field25, align 8, !dbg !160
  %old_tgt = alloca i64, align 8, !dbg !160
  store i64 %entry_targets, ptr %old_tgt, align 8, !dbg !160
    #dbg_declare(ptr %old_tgt, !116, !DIExpression(), !161)
  %idx26 = load i64, ptr %idx, align 8, !dbg !162, !tbaa !6
  %s.ptr27 = inttoptr i64 %idx26 to ptr, !dbg !162
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 10, !dbg !162
  %entry_paths = load i64, ptr %field28, align 8, !dbg !162
  %old_pth = alloca i64, align 8, !dbg !162
  store i64 %entry_paths, ptr %old_pth, align 8, !dbg !162
    #dbg_declare(ptr %old_pth, !117, !DIExpression(), !163)
  %idx29 = load i64, ptr %idx, align 8, !dbg !164, !tbaa !6
  %s.ptr30 = inttoptr i64 %idx29 to ptr, !dbg !164
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 11, !dbg !164
  %entry_sizes = load i64, ptr %field31, align 8, !dbg !164
  %old_sz = alloca i64, align 8, !dbg !164
  store i64 %entry_sizes, ptr %old_sz, align 8, !dbg !164
    #dbg_declare(ptr %old_sz, !118, !DIExpression(), !165)
  %idx32 = load i64, ptr %idx, align 8, !dbg !166, !tbaa !6
  %s.ptr33 = inttoptr i64 %idx32 to ptr, !dbg !166
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 12, !dbg !166
  %entry_created = load i64, ptr %field34, align 8, !dbg !166
  %old_cr = alloca i64, align 8, !dbg !166
  store i64 %entry_created, ptr %old_cr, align 8, !dbg !166
    #dbg_declare(ptr %old_cr, !119, !DIExpression(), !167)
  %idx35 = load i64, ptr %idx, align 8, !dbg !168, !tbaa !6
  %s.ptr36 = inttoptr i64 %idx35 to ptr, !dbg !168
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 13, !dbg !168
  %entry_last_used = load i64, ptr %field37, align 8, !dbg !168
  %old_lu = alloca i64, align 8, !dbg !168
  store i64 %entry_last_used, ptr %old_lu, align 8, !dbg !168
    #dbg_declare(ptr %old_lu, !120, !DIExpression(), !169)
  %idx38 = load i64, ptr %idx, align 8, !dbg !170, !tbaa !6
  %s.ptr39 = inttoptr i64 %idx38 to ptr, !dbg !170
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 14, !dbg !170
  %entry_hit_counts = load i64, ptr %field40, align 8, !dbg !170
  %old_hc = alloca i64, align 8, !dbg !170
  store i64 %entry_hit_counts, ptr %old_hc, align 8, !dbg !170
    #dbg_declare(ptr %old_hc, !121, !DIExpression(), !171)
  %i = alloca i64, align 8, !dbg !172
  store i64 0, ptr %i, align 8, !dbg !172, !tbaa !6
    #dbg_declare(ptr %i, !122, !DIExpression(), !173)
  br label %while.cond, !dbg !174

while.cond:                                       ; preds = %merge49, %merge
  %i41 = load i64, ptr %i, align 8, !dbg !174, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_keys), !dbg !174
  %lt42 = icmp slt i64 %i41, %tlen, !dbg !174
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !174
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !174
  br i1 %cond44, label %while.body, label %while.end, !dbg !174

while.body:                                       ; preds = %while.cond
  %i45 = load i64, ptr %i, align 8, !dbg !174, !tbaa !6
  %ne = icmp ne i64 %i45, %call, !dbg !174
  %ne.i64 = zext i1 %ne to i64, !dbg !174
  %cond46 = trunc i64 %ne.i64 to i1, !dbg !174
  br i1 %cond46, label %then47, label %else48, !dbg !174

while.end:                                        ; preds = %while.cond
  %nk90 = load i64, ptr %nk, align 8, !dbg !175, !tbaa !6
  %idx91 = load i64, ptr %idx, align 8, !dbg !175, !tbaa !6
  %s.ptr92 = inttoptr i64 %idx91 to ptr, !dbg !175
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 5, !dbg !175
  store i64 %nk90, ptr %field93, align 8, !dbg !175
  %nsh94 = load i64, ptr %nsh, align 8, !dbg !176, !tbaa !6
  %idx95 = load i64, ptr %idx, align 8, !dbg !176, !tbaa !6
  %s.ptr96 = inttoptr i64 %idx95 to ptr, !dbg !176
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 6, !dbg !176
  store i64 %nsh94, ptr %field97, align 8, !dbg !176
  %nfh98 = load i64, ptr %nfh, align 8, !dbg !177, !tbaa !6
  %idx99 = load i64, ptr %idx, align 8, !dbg !177, !tbaa !6
  %s.ptr100 = inttoptr i64 %idx99 to ptr, !dbg !177
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 7, !dbg !177
  store i64 %nfh98, ptr %field101, align 8, !dbg !177
  %ndh102 = load i64, ptr %ndh, align 8, !dbg !178, !tbaa !6
  %idx103 = load i64, ptr %idx, align 8, !dbg !178, !tbaa !6
  %s.ptr104 = inttoptr i64 %idx103 to ptr, !dbg !178
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 8, !dbg !178
  store i64 %ndh102, ptr %field105, align 8, !dbg !178
  %nt106 = load i64, ptr %nt, align 8, !dbg !179, !tbaa !6
  %idx107 = load i64, ptr %idx, align 8, !dbg !179, !tbaa !6
  %s.ptr108 = inttoptr i64 %idx107 to ptr, !dbg !179
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 9, !dbg !179
  store i64 %nt106, ptr %field109, align 8, !dbg !179
  %np110 = load i64, ptr %np, align 8, !dbg !180, !tbaa !6
  %idx111 = load i64, ptr %idx, align 8, !dbg !180, !tbaa !6
  %s.ptr112 = inttoptr i64 %idx111 to ptr, !dbg !180
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 10, !dbg !180
  store i64 %np110, ptr %field113, align 8, !dbg !180
  %nz114 = load i64, ptr %nz, align 8, !dbg !181, !tbaa !6
  %idx115 = load i64, ptr %idx, align 8, !dbg !181, !tbaa !6
  %s.ptr116 = inttoptr i64 %idx115 to ptr, !dbg !181
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 11, !dbg !181
  store i64 %nz114, ptr %field117, align 8, !dbg !181
  %nc118 = load i64, ptr %nc, align 8, !dbg !182, !tbaa !6
  %idx119 = load i64, ptr %idx, align 8, !dbg !182, !tbaa !6
  %s.ptr120 = inttoptr i64 %idx119 to ptr, !dbg !182
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 12, !dbg !182
  store i64 %nc118, ptr %field121, align 8, !dbg !182
  %nl122 = load i64, ptr %nl, align 8, !dbg !183, !tbaa !6
  %idx123 = load i64, ptr %idx, align 8, !dbg !183, !tbaa !6
  %s.ptr124 = inttoptr i64 %idx123 to ptr, !dbg !183
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 13, !dbg !183
  store i64 %nl122, ptr %field125, align 8, !dbg !183
  %nh126 = load i64, ptr %nh, align 8, !dbg !184, !tbaa !6
  %idx127 = load i64, ptr %idx, align 8, !dbg !184, !tbaa !6
  %s.ptr128 = inttoptr i64 %idx127 to ptr, !dbg !184
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 14, !dbg !184
  store i64 %nh126, ptr %field129, align 8, !dbg !184
  %idx130 = load i64, ptr %idx, align 8, !dbg !184, !tbaa !6
  %call131 = call i64 @ci_check_invariant(i64 %idx130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !184
  ret i64 1, !dbg !185

then47:                                           ; preds = %while.body
  %i50 = load i64, ptr %i, align 8, !dbg !186, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_keys, i64 %i50), !dbg !186
  %oks = alloca i64, align 8, !dbg !186
  store i64 %tget, ptr %oks, align 8, !dbg !186
    #dbg_declare(ptr %oks, !123, !DIExpression(), !187)
  %i51 = load i64, ptr %i, align 8, !dbg !188, !tbaa !6
  %tget52 = call i64 @__typed_list_get_8(i64 %entry_src_hashes, i64 %i51), !dbg !188
  %osr = alloca i64, align 8, !dbg !188
  store i64 %tget52, ptr %osr, align 8, !dbg !188
    #dbg_declare(ptr %osr, !124, !DIExpression(), !189)
  %i53 = load i64, ptr %i, align 8, !dbg !190, !tbaa !6
  %tget54 = call i64 @__typed_list_get_8(i64 %entry_flags_hashes, i64 %i53), !dbg !190
  %ofl = alloca i64, align 8, !dbg !190
  store i64 %tget54, ptr %ofl, align 8, !dbg !190
    #dbg_declare(ptr %ofl, !125, !DIExpression(), !191)
  %i55 = load i64, ptr %i, align 8, !dbg !192, !tbaa !6
  %tget56 = call i64 @__typed_list_get_8(i64 %entry_dep_hashes, i64 %i55), !dbg !192
  %odp = alloca i64, align 8, !dbg !192
  store i64 %tget56, ptr %odp, align 8, !dbg !192
    #dbg_declare(ptr %odp, !126, !DIExpression(), !193)
  %i57 = load i64, ptr %i, align 8, !dbg !194, !tbaa !6
  %tget58 = call i64 @__typed_list_get_8(i64 %entry_targets, i64 %i57), !dbg !194
  %otg = alloca i64, align 8, !dbg !194
  store i64 %tget58, ptr %otg, align 8, !dbg !194
    #dbg_declare(ptr %otg, !127, !DIExpression(), !195)
  %i59 = load i64, ptr %i, align 8, !dbg !196, !tbaa !6
  %tget60 = call i64 @__typed_list_get_8(i64 %entry_paths, i64 %i59), !dbg !196
  %opt = alloca i64, align 8, !dbg !196
  store i64 %tget60, ptr %opt, align 8, !dbg !196
    #dbg_declare(ptr %opt, !128, !DIExpression(), !197)
  %nk61 = load i64, ptr %nk, align 8, !dbg !196, !tbaa !6
  %call62 = call i64 @List.push(i64 %nk61, i64 %tget), !dbg !196
  %nsh63 = load i64, ptr %nsh, align 8, !dbg !196, !tbaa !6
  %call64 = call i64 @List.push(i64 %nsh63, i64 %tget52), !dbg !196
  %nfh65 = load i64, ptr %nfh, align 8, !dbg !196, !tbaa !6
  %call66 = call i64 @List.push(i64 %nfh65, i64 %tget54), !dbg !196
  %ndh67 = load i64, ptr %ndh, align 8, !dbg !196, !tbaa !6
  %call68 = call i64 @List.push(i64 %ndh67, i64 %tget56), !dbg !196
  %nt69 = load i64, ptr %nt, align 8, !dbg !196, !tbaa !6
  %call70 = call i64 @List.push(i64 %nt69, i64 %tget58), !dbg !196
  %np71 = load i64, ptr %np, align 8, !dbg !196, !tbaa !6
  %call72 = call i64 @List.push(i64 %np71, i64 %tget60), !dbg !196
  %nz73 = load i64, ptr %nz, align 8, !dbg !196, !tbaa !6
  %i74 = load i64, ptr %i, align 8, !dbg !196, !tbaa !6
  %tget75 = call i64 @__typed_list_get_8(i64 %entry_sizes, i64 %i74), !dbg !196
  %call76 = call i64 @List.push(i64 %nz73, i64 %tget75), !dbg !196
  %nc77 = load i64, ptr %nc, align 8, !dbg !196, !tbaa !6
  %i78 = load i64, ptr %i, align 8, !dbg !196, !tbaa !6
  %tget79 = call i64 @__typed_list_get_8(i64 %entry_created, i64 %i78), !dbg !196
  %call80 = call i64 @List.push(i64 %nc77, i64 %tget79), !dbg !196
  %nl81 = load i64, ptr %nl, align 8, !dbg !196, !tbaa !6
  %i82 = load i64, ptr %i, align 8, !dbg !196, !tbaa !6
  %tget83 = call i64 @__typed_list_get_8(i64 %entry_last_used, i64 %i82), !dbg !196
  %call84 = call i64 @List.push(i64 %nl81, i64 %tget83), !dbg !196
  %nh85 = load i64, ptr %nh, align 8, !dbg !196, !tbaa !6
  %i86 = load i64, ptr %i, align 8, !dbg !196, !tbaa !6
  %tget87 = call i64 @__typed_list_get_8(i64 %entry_hit_counts, i64 %i86), !dbg !196
  %call88 = call i64 @List.push(i64 %nh85, i64 %tget87), !dbg !196
  br label %merge49, !dbg !196

else48:                                           ; preds = %while.body
  br label %merge49, !dbg !196

merge49:                                          ; preds = %else48, %then47
  %ifval = phi i64 [ %call88, %then47 ], [ 0, %else48 ], !dbg !196
  %i89 = load i64, ptr %i, align 8, !dbg !198, !tbaa !6
  %add = add i64 %i89, 1, !dbg !198
  store i64 %add, ptr %i, align 8, !dbg !198, !tbaa !6
  br label %while.cond, !dbg !198
}

declare i64 @List.push(i64, i64)

define i64 @cache_index_clear_entries(i64 %0) !dbg !199 {
entry:
  %idx = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %idx, align 8, !dbg !185
  %call = call i64 @List.new(), !dbg !200
  %idx1 = load i64, ptr %idx, align 8, !dbg !200, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !200
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !200
  store i64 %call, ptr %field, align 8, !dbg !200
  %call2 = call i64 @List.new(), !dbg !201
  %idx3 = load i64, ptr %idx, align 8, !dbg !201, !tbaa !6
  %s.ptr4 = inttoptr i64 %idx3 to ptr, !dbg !201
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !201
  store i64 %call2, ptr %field5, align 8, !dbg !201
  %call6 = call i64 @List.new(), !dbg !202
  %idx7 = load i64, ptr %idx, align 8, !dbg !202, !tbaa !6
  %s.ptr8 = inttoptr i64 %idx7 to ptr, !dbg !202
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !202
  store i64 %call6, ptr %field9, align 8, !dbg !202
  %call10 = call i64 @List.new(), !dbg !203
  %idx11 = load i64, ptr %idx, align 8, !dbg !203, !tbaa !6
  %s.ptr12 = inttoptr i64 %idx11 to ptr, !dbg !203
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 8, !dbg !203
  store i64 %call10, ptr %field13, align 8, !dbg !203
  %call14 = call i64 @List.new(), !dbg !204
  %idx15 = load i64, ptr %idx, align 8, !dbg !204, !tbaa !6
  %s.ptr16 = inttoptr i64 %idx15 to ptr, !dbg !204
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 9, !dbg !204
  store i64 %call14, ptr %field17, align 8, !dbg !204
  %call18 = call i64 @List.new(), !dbg !205
  %idx19 = load i64, ptr %idx, align 8, !dbg !205, !tbaa !6
  %s.ptr20 = inttoptr i64 %idx19 to ptr, !dbg !205
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 10, !dbg !205
  store i64 %call18, ptr %field21, align 8, !dbg !205
  %call22 = call i64 @List.new(), !dbg !206
  %idx23 = load i64, ptr %idx, align 8, !dbg !206, !tbaa !6
  %s.ptr24 = inttoptr i64 %idx23 to ptr, !dbg !206
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 11, !dbg !206
  store i64 %call22, ptr %field25, align 8, !dbg !206
  %call26 = call i64 @List.new(), !dbg !207
  %idx27 = load i64, ptr %idx, align 8, !dbg !207, !tbaa !6
  %s.ptr28 = inttoptr i64 %idx27 to ptr, !dbg !207
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 12, !dbg !207
  store i64 %call26, ptr %field29, align 8, !dbg !207
  %call30 = call i64 @List.new(), !dbg !208
  %idx31 = load i64, ptr %idx, align 8, !dbg !208, !tbaa !6
  %s.ptr32 = inttoptr i64 %idx31 to ptr, !dbg !208
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 13, !dbg !208
  store i64 %call30, ptr %field33, align 8, !dbg !208
  %call34 = call i64 @List.new(), !dbg !209
  %idx35 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr36 = inttoptr i64 %idx35 to ptr, !dbg !209
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 14, !dbg !209
  store i64 %call34, ptr %field37, align 8, !dbg !209
  ret i64 %call34, !dbg !209
}

define i64 @cache_index_load_push_row_a(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !210 {
entry:
  %idx = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %idx, align 8, !dbg !209
  %key_string = alloca i64, align 8, !dbg !209
  store i64 %1, ptr %key_string, align 8, !dbg !209
  %src_hash = alloca i64, align 8, !dbg !209
  store i64 %2, ptr %src_hash, align 8, !dbg !209
  %flags_hash = alloca i64, align 8, !dbg !209
  store i64 %3, ptr %flags_hash, align 8, !dbg !209
  %idx1 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !209
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !209
  %entry_keys = load i64, ptr %field, align 8, !dbg !209
  %key_string2 = load i64, ptr %key_string, align 8, !dbg !209, !tbaa !6
  %call = call i64 @List.push(i64 %entry_keys, i64 %key_string2), !dbg !209
  %idx3 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr4 = inttoptr i64 %idx3 to ptr, !dbg !209
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !209
  %entry_src_hashes = load i64, ptr %field5, align 8, !dbg !209
  %src_hash6 = load i64, ptr %src_hash, align 8, !dbg !209, !tbaa !6
  %call7 = call i64 @List.push(i64 %entry_src_hashes, i64 %src_hash6), !dbg !209
  %idx8 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !209
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 7, !dbg !209
  %entry_flags_hashes = load i64, ptr %field10, align 8, !dbg !209
  %flags_hash11 = load i64, ptr %flags_hash, align 8, !dbg !209, !tbaa !6
  %call12 = call i64 @List.push(i64 %entry_flags_hashes, i64 %flags_hash11), !dbg !209
  ret i64 %call12, !dbg !209
}

define i64 @cache_index_load_push_row_b(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !211 {
entry:
  %idx = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %idx, align 8, !dbg !209
  %dep_hash = alloca i64, align 8, !dbg !209
  store i64 %1, ptr %dep_hash, align 8, !dbg !209
  %target = alloca i64, align 8, !dbg !209
  store i64 %2, ptr %target, align 8, !dbg !209
  %output_path = alloca i64, align 8, !dbg !209
  store i64 %3, ptr %output_path, align 8, !dbg !209
  %idx1 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !209
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !209
  %entry_dep_hashes = load i64, ptr %field, align 8, !dbg !209
  %dep_hash2 = load i64, ptr %dep_hash, align 8, !dbg !209, !tbaa !6
  %call = call i64 @List.push(i64 %entry_dep_hashes, i64 %dep_hash2), !dbg !209
  %idx3 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr4 = inttoptr i64 %idx3 to ptr, !dbg !209
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 9, !dbg !209
  %entry_targets = load i64, ptr %field5, align 8, !dbg !209
  %target6 = load i64, ptr %target, align 8, !dbg !209, !tbaa !6
  %call7 = call i64 @List.push(i64 %entry_targets, i64 %target6), !dbg !209
  %idx8 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !209
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 10, !dbg !209
  %entry_paths = load i64, ptr %field10, align 8, !dbg !209
  %output_path11 = load i64, ptr %output_path, align 8, !dbg !209, !tbaa !6
  %call12 = call i64 @List.push(i64 %entry_paths, i64 %output_path11), !dbg !209
  ret i64 %call12, !dbg !209
}

define i64 @cache_index_load_push_row_c(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !212 {
entry:
  %idx = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %idx, align 8, !dbg !209
  %size = alloca i64, align 8, !dbg !209
  store i64 %1, ptr %size, align 8, !dbg !209
  %created_unix = alloca i64, align 8, !dbg !209
  store i64 %2, ptr %created_unix, align 8, !dbg !209
  %last_used_unix = alloca i64, align 8, !dbg !209
  store i64 %3, ptr %last_used_unix, align 8, !dbg !209
  %idx1 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !209
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !209
  %entry_sizes = load i64, ptr %field, align 8, !dbg !209
  %size2 = load i64, ptr %size, align 8, !dbg !209, !tbaa !6
  %call = call i64 @List.push(i64 %entry_sizes, i64 %size2), !dbg !209
  %idx3 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr4 = inttoptr i64 %idx3 to ptr, !dbg !209
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 12, !dbg !209
  %entry_created = load i64, ptr %field5, align 8, !dbg !209
  %created_unix6 = load i64, ptr %created_unix, align 8, !dbg !209, !tbaa !6
  %call7 = call i64 @List.push(i64 %entry_created, i64 %created_unix6), !dbg !209
  %idx8 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !209
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 13, !dbg !209
  %entry_last_used = load i64, ptr %field10, align 8, !dbg !209
  %last_used_unix11 = load i64, ptr %last_used_unix, align 8, !dbg !209, !tbaa !6
  %call12 = call i64 @List.push(i64 %entry_last_used, i64 %last_used_unix11), !dbg !209
  ret i64 %call12, !dbg !209
}

define i64 @cache_index_load_push_row_d(i64 %0, i64 %1) !dbg !213 {
entry:
  %idx = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %idx, align 8, !dbg !209
  %hit_count = alloca i64, align 8, !dbg !209
  store i64 %1, ptr %hit_count, align 8, !dbg !209
  %idx1 = load i64, ptr %idx, align 8, !dbg !209, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !209
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !209
  %entry_hit_counts = load i64, ptr %field, align 8, !dbg !209
  %hit_count2 = load i64, ptr %hit_count, align 8, !dbg !209, !tbaa !6
  %call = call i64 @List.push(i64 %entry_hit_counts, i64 %hit_count2), !dbg !209
  ret i64 %call, !dbg !209
}

define i64 @cache_index_reset_load_skipped(i64 %0) !dbg !214 {
entry:
  %idx = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %idx, align 8, !dbg !209
  %idx1 = load i64, ptr %idx, align 8, !dbg !215, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !215
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !215
  store i64 0, ptr %field, align 8, !dbg !215
  ret i64 0, !dbg !215
}

define i64 @cache_index_inc_load_skipped(i64 %0) !dbg !216 {
entry:
  %idx = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %idx, align 8, !dbg !215
  %idx1 = load i64, ptr %idx, align 8, !dbg !217, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !217
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !217
  %load_skipped_count = load i64, ptr %field, align 8, !dbg !217
  %add = add i64 %load_skipped_count, 1, !dbg !217
  %idx2 = load i64, ptr %idx, align 8, !dbg !217, !tbaa !6
  %s.ptr3 = inttoptr i64 %idx2 to ptr, !dbg !217
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 15, !dbg !217
  store i64 %add, ptr %field4, align 8, !dbg !217
  ret i64 %add, !dbg !217
}

define i64 @cache_index_read(i64 %0, i64 %1) !dbg !218 {
entry:
  %project_root = alloca i64, align 8, !dbg !217
  store i64 %0, ptr %project_root, align 8, !dbg !217
  %idx = alloca i64, align 8, !dbg !217
  store i64 %1, ptr %idx, align 8, !dbg !217
  %project_root1 = load i64, ptr %project_root, align 8, !dbg !224, !tbaa !6
  %call = call i64 @cache_index_path(i64 %project_root1), !dbg !224
  %path = alloca i64, align 8, !dbg !224
  store i64 %call, ptr %path, align 8, !dbg !224
    #dbg_declare(ptr %path, !220, !DIExpression(), !225)
  %call2 = call i64 @fs_file_exists(i64 %call), !dbg !224
  %not.cmp = icmp eq i64 %call2, 0, !dbg !224
  %not = zext i1 %not.cmp to i64, !dbg !224
  %cond = trunc i64 %not to i1, !dbg !224
  br i1 %cond, label %then, label %else, !dbg !224

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !226
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !226
  store i64 1, ptr %field, align 8, !dbg !226
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !226
  store i64 0, ptr %field3, align 8, !dbg !226
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !226
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !226
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !226
  store i64 0, ptr %field5, align 8, !dbg !226
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !226
  ret i64 %struct.i64, !dbg !226

else:                                             ; preds = %entry
  br label %merge, !dbg !226

merge:                                            ; preds = %else
  %call6 = call i64 @fs_read_file(i64 %call), !dbg !227
  %rd = alloca i64, align 8, !dbg !227
  store i64 %call6, ptr %rd, align 8, !dbg !227
    #dbg_declare(ptr %rd, !221, !DIExpression(), !228)
  %call7 = call i64 @fs_read_ok(i64 %call6), !dbg !227
  %not.cmp8 = icmp eq i64 %call7, 0, !dbg !227
  %not9 = zext i1 %not.cmp8 to i64, !dbg !227
  %cond10 = trunc i64 %not9 to i1, !dbg !227
  br i1 %cond10, label %then11, label %else12, !dbg !227

then11:                                           ; preds = %merge
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !229
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 0, !dbg !229
  store i64 0, ptr %field15, align 8, !dbg !229
  %call16 = call i64 @fs_read_error_code(i64 %call6), !dbg !229
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 1, !dbg !229
  store i64 %call16, ptr %field17, align 8, !dbg !229
  %call18 = call i64 @ci_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call), !dbg !229
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 2, !dbg !229
  store i64 %call18, ptr %field19, align 8, !dbg !229
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct14, i32 0, i32 3, !dbg !229
  store i64 1, ptr %field20, align 8, !dbg !229
  %struct.i6421 = ptrtoint ptr %struct14 to i64, !dbg !229
  ret i64 %struct.i6421, !dbg !229

else12:                                           ; preds = %merge
  br label %merge13, !dbg !229

merge13:                                          ; preds = %else12
  %doc = alloca i64, align 8, !dbg !230
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !230
  %call23 = call i64 @List.new(), !dbg !230
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !230
  store i64 %call23, ptr %field24, align 8, !dbg !230
  %call25 = call i64 @List.new(), !dbg !230
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !230
  store i64 %call25, ptr %field26, align 8, !dbg !230
  %call27 = call i64 @List.new(), !dbg !230
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 2, !dbg !230
  store i64 %call27, ptr %field28, align 8, !dbg !230
  %call29 = call i64 @List.new(), !dbg !230
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct22, i32 0, i32 3, !dbg !230
  store i64 %call29, ptr %field30, align 8, !dbg !230
  %struct.i6431 = ptrtoint ptr %struct22 to i64, !dbg !230
  store i64 %struct.i6431, ptr %doc, align 8, !dbg !230, !tbaa !6
    #dbg_declare(ptr %doc, !222, !DIExpression(), !231)
  %perr = alloca i64, align 8, !dbg !232
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !232
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !232
  store i64 0, ptr %field33, align 8, !dbg !232
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !232
  store i64 0, ptr %field34, align 8, !dbg !232
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !232
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field35, align 8, !dbg !232
  %struct.i6436 = ptrtoint ptr %struct32 to i64, !dbg !232
  store i64 %struct.i6436, ptr %perr, align 8, !dbg !232, !tbaa !6
    #dbg_declare(ptr %perr, !223, !DIExpression(), !233)
  %call37 = call i64 @fs_read_contents(i64 %call6), !dbg !232
  %doc38 = load i64, ptr %doc, align 8, !dbg !232, !tbaa !6
  %ref = load ptr, ptr %doc, align 8, !dbg !232, !tbaa !88
  %perr39 = load i64, ptr %perr, align 8, !dbg !232, !tbaa !6
  %ref40 = load ptr, ptr %perr, align 8, !dbg !232, !tbaa !88
  %call41 = call i64 @toml_parse_into(i64 %call37, ptr %ref, ptr %ref40), !dbg !232
  %not.cmp42 = icmp eq i64 %call41, 0, !dbg !232
  %not43 = zext i1 %not.cmp42 to i64, !dbg !232
  %cond44 = trunc i64 %not43 to i1, !dbg !232
  br i1 %cond44, label %then45, label %else46, !dbg !232

then45:                                           ; preds = %merge13
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !234
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !234
  store i64 0, ptr %field49, align 8, !dbg !234
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !234
  store i64 2, ptr %field50, align 8, !dbg !234
  %perr51 = load i64, ptr %perr, align 8, !dbg !234, !tbaa !6
  %s.ptr = inttoptr i64 %perr51 to ptr, !dbg !234
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !234
  %message = load i64, ptr %field52, align 8, !dbg !234
  %call53 = call i64 @ci_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %message), !dbg !234
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !234
  store i64 %call53, ptr %field54, align 8, !dbg !234
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !234
  store i64 1, ptr %field55, align 8, !dbg !234
  %struct.i6456 = ptrtoint ptr %struct48 to i64, !dbg !234
  ret i64 %struct.i6456, !dbg !234

else46:                                           ; preds = %merge13
  br label %merge47, !dbg !234

merge47:                                          ; preds = %else46
  %idx57 = load i64, ptr %idx, align 8, !dbg !234, !tbaa !6
  %doc58 = load i64, ptr %doc, align 8, !dbg !234, !tbaa !6
  %ref59 = load ptr, ptr %doc, align 8, !dbg !234, !tbaa !88
  %call60 = call i64 @cache_index_load_from_doc(i64 %idx57, ptr %ref59), !dbg !234
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !235
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !235
  store i64 1, ptr %field62, align 8, !dbg !235
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !235
  store i64 0, ptr %field63, align 8, !dbg !235
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !235
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field64, align 8, !dbg !235
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !235
  store i64 1, ptr %field65, align 8, !dbg !235
  %struct.i6466 = ptrtoint ptr %struct61 to i64, !dbg !235
  ret i64 %struct.i6466, !dbg !235
}

define i64 @cache_index_write(i64 %0, i64 %1) !dbg !236 {
entry:
  %project_root = alloca i64, align 8, !dbg !235
  store i64 %0, ptr %project_root, align 8, !dbg !235
  %idx = alloca i64, align 8, !dbg !235
  store i64 %1, ptr %idx, align 8, !dbg !235
  %project_root1 = load i64, ptr %project_root, align 8, !dbg !243, !tbaa !6
  %call = call i64 @cache_index_dir(i64 %project_root1), !dbg !243
  %dir = alloca i64, align 8, !dbg !243
  store i64 %call, ptr %dir, align 8, !dbg !243
    #dbg_declare(ptr %dir, !238, !DIExpression(), !244)
  %call2 = call i64 @fs_make_dir_p(i64 %call, i64 493), !dbg !245
  %mk = alloca i64, align 8, !dbg !245
  store i64 %call2, ptr %mk, align 8, !dbg !245
    #dbg_declare(ptr %mk, !239, !DIExpression(), !246)
  %call3 = call i64 @fs_write_ok(i64 %call2), !dbg !245
  %not.cmp = icmp eq i64 %call3, 0, !dbg !245
  %not = zext i1 %not.cmp to i64, !dbg !245
  %cond = trunc i64 %not to i1, !dbg !245
  br i1 %cond, label %then, label %else, !dbg !245

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !247
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !247
  store i64 0, ptr %field, align 8, !dbg !247
  %call4 = call i64 @fs_write_error_code(i64 %call2), !dbg !247
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !247
  store i64 %call4, ptr %field5, align 8, !dbg !247
  %call6 = call i64 @ci_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %call), !dbg !247
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !247
  store i64 %call6, ptr %field7, align 8, !dbg !247
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !247
  store i64 0, ptr %field8, align 8, !dbg !247
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !247
  ret i64 %struct.i64, !dbg !247

else:                                             ; preds = %entry
  br label %merge, !dbg !247

merge:                                            ; preds = %else
  %idx9 = load i64, ptr %idx, align 8, !dbg !248, !tbaa !6
  %call10 = call i64 @cache_index_serialise(i64 %idx9), !dbg !248
  %text = alloca i64, align 8, !dbg !248
  store i64 %call10, ptr %text, align 8, !dbg !248
    #dbg_declare(ptr %text, !240, !DIExpression(), !249)
  %project_root11 = load i64, ptr %project_root, align 8, !dbg !250, !tbaa !6
  %call12 = call i64 @cache_index_path(i64 %project_root11), !dbg !250
  %path = alloca i64, align 8, !dbg !250
  store i64 %call12, ptr %path, align 8, !dbg !250
    #dbg_declare(ptr %path, !241, !DIExpression(), !251)
  %call13 = call i64 @fs_write_file_atomic(i64 %call12, i64 %call10), !dbg !252
  %wr = alloca i64, align 8, !dbg !252
  store i64 %call13, ptr %wr, align 8, !dbg !252
    #dbg_declare(ptr %wr, !242, !DIExpression(), !253)
  %call14 = call i64 @fs_write_ok(i64 %call13), !dbg !252
  %not.cmp15 = icmp eq i64 %call14, 0, !dbg !252
  %not16 = zext i1 %not.cmp15 to i64, !dbg !252
  %cond17 = trunc i64 %not16 to i1, !dbg !252
  br i1 %cond17, label %then18, label %else19, !dbg !252

then18:                                           ; preds = %merge
  %struct21 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !254
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct21, i32 0, i32 0, !dbg !254
  store i64 0, ptr %field22, align 8, !dbg !254
  %call23 = call i64 @fs_write_error_code(i64 %call13), !dbg !254
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct21, i32 0, i32 1, !dbg !254
  store i64 %call23, ptr %field24, align 8, !dbg !254
  %call25 = call i64 @ci_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %call12), !dbg !254
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct21, i32 0, i32 2, !dbg !254
  store i64 %call25, ptr %field26, align 8, !dbg !254
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct21, i32 0, i32 3, !dbg !254
  store i64 0, ptr %field27, align 8, !dbg !254
  %struct.i6428 = ptrtoint ptr %struct21 to i64, !dbg !254
  ret i64 %struct.i6428, !dbg !254

else19:                                           ; preds = %merge
  br label %merge20, !dbg !254

merge20:                                          ; preds = %else19
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !255
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !255
  store i64 1, ptr %field30, align 8, !dbg !255
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !255
  store i64 0, ptr %field31, align 8, !dbg !255
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !255
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field32, align 8, !dbg !255
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 3, !dbg !255
  store i64 1, ptr %field33, align 8, !dbg !255
  %struct.i6434 = ptrtoint ptr %struct29 to i64, !dbg !255
  ret i64 %struct.i6434, !dbg !255
}

define i64 @cache_index_result_ok(i64 %0) !dbg !256 {
entry:
  %r = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %r, align 8, !dbg !255
  %r1 = load i64, ptr %r, align 8, !dbg !255, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !255
  %ok = load i64, ptr %field, align 8, !dbg !255
  ret i64 %ok, !dbg !255
}

define i64 @cache_index_result_present(i64 %0) !dbg !257 {
entry:
  %r = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %r, align 8, !dbg !255
  %r1 = load i64, ptr %r, align 8, !dbg !255, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !255
  %index_present = load i64, ptr %field, align 8, !dbg !255
  ret i64 %index_present, !dbg !255
}

define i64 @cache_index_result_error(i64 %0) !dbg !258 {
entry:
  %r = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %r, align 8, !dbg !255
  %r1 = load i64, ptr %r, align 8, !dbg !255, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !255
  %error_message = load i64, ptr %field, align 8, !dbg !255
  ret i64 %error_message, !dbg !255
}

define i64 @cache_index_result_error_code(i64 %0) !dbg !259 {
entry:
  %r = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %r, align 8, !dbg !255
  %r1 = load i64, ptr %r, align 8, !dbg !255, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !255
  %error_code = load i64, ptr %field, align 8, !dbg !255
  ret i64 %error_code, !dbg !255
}

define i64 @cache_index_version(i64 %0) !dbg !260 {
entry:
  %idx = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %idx, align 8, !dbg !255
  %idx1 = load i64, ptr %idx, align 8, !dbg !261, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !261
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !261
  %version = load i64, ptr %field, align 8, !dbg !261
  ret i64 %version, !dbg !261
}

define i64 @cache_index_compiler_version(i64 %0) !dbg !262 {
entry:
  %idx = alloca i64, align 8, !dbg !261
  store i64 %0, ptr %idx, align 8, !dbg !261
  %idx1 = load i64, ptr %idx, align 8, !dbg !263, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !263
  %compiler_version = load i64, ptr %field, align 8, !dbg !263
  ret i64 %compiler_version, !dbg !263
}

define i64 @cache_index_target(i64 %0) !dbg !264 {
entry:
  %idx = alloca i64, align 8, !dbg !263
  store i64 %0, ptr %idx, align 8, !dbg !263
  %idx1 = load i64, ptr %idx, align 8, !dbg !265, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !265
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !265
  %target = load i64, ptr %field, align 8, !dbg !265
  ret i64 %target, !dbg !265
}

define i64 @cache_index_created_unix(i64 %0) !dbg !266 {
entry:
  %idx = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %idx, align 8, !dbg !265
  %idx1 = load i64, ptr %idx, align 8, !dbg !267, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !267
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !267
  %created_unix = load i64, ptr %field, align 8, !dbg !267
  ret i64 %created_unix, !dbg !267
}

define i64 @cache_index_hit_count(i64 %0) !dbg !268 {
entry:
  %idx = alloca i64, align 8, !dbg !267
  store i64 %0, ptr %idx, align 8, !dbg !267
  %idx1 = load i64, ptr %idx, align 8, !dbg !269, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !269
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !269
  %stats = load i64, ptr %field, align 8, !dbg !269
  %call = call i64 @cache_stats_hits(i64 %stats), !dbg !269
  ret i64 %call, !dbg !269
}

declare i64 @cache_stats_hits(i64)

define i64 @cache_index_miss_count(i64 %0) !dbg !270 {
entry:
  %idx = alloca i64, align 8, !dbg !269
  store i64 %0, ptr %idx, align 8, !dbg !269
  %idx1 = load i64, ptr %idx, align 8, !dbg !271, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !271
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !271
  %stats = load i64, ptr %field, align 8, !dbg !271
  %call = call i64 @cache_stats_misses(i64 %stats), !dbg !271
  ret i64 %call, !dbg !271
}

declare i64 @cache_stats_misses(i64)

define i64 @cache_index_eviction_count(i64 %0) !dbg !272 {
entry:
  %idx = alloca i64, align 8, !dbg !271
  store i64 %0, ptr %idx, align 8, !dbg !271
  %idx1 = load i64, ptr %idx, align 8, !dbg !273, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !273
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !273
  %stats = load i64, ptr %field, align 8, !dbg !273
  %call = call i64 @cache_stats_evictions(i64 %stats), !dbg !273
  ret i64 %call, !dbg !273
}

declare i64 @cache_stats_evictions(i64)

define i64 @cache_index_entry_path(i64 %0, i64 %1) !dbg !274 {
entry:
  %idx = alloca i64, align 8, !dbg !273
  store i64 %0, ptr %idx, align 8, !dbg !273
  %i = alloca i64, align 8, !dbg !273
  store i64 %1, ptr %i, align 8, !dbg !273
  %idx1 = load i64, ptr %idx, align 8, !dbg !277, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !277
  %entry_paths = load i64, ptr %field, align 8, !dbg !277
  %xs = alloca i64, align 8, !dbg !277
  store i64 %entry_paths, ptr %xs, align 8, !dbg !277
    #dbg_declare(ptr %xs, !276, !DIExpression(), !278)
  %i2 = load i64, ptr %i, align 8, !dbg !277, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !277
  %lt.i64 = zext i1 %lt to i64, !dbg !277
  %or.l = trunc i64 %lt.i64 to i1, !dbg !277
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !277

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !277, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_paths), !dbg !277
  %ge = icmp sge i64 %i3, %tlen, !dbg !277
  %ge.i64 = zext i1 %ge to i64, !dbg !277
  br label %or.merge, !dbg !277

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !277
  %cond = trunc i64 %or to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !279

else:                                             ; preds = %or.merge
  br label %merge, !dbg !279

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !280, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_paths, i64 %i4), !dbg !280
  ret i64 %tget, !dbg !280
}

define i64 @cache_index_entry_size(i64 %0, i64 %1) !dbg !281 {
entry:
  %idx = alloca i64, align 8, !dbg !280
  store i64 %0, ptr %idx, align 8, !dbg !280
  %i = alloca i64, align 8, !dbg !280
  store i64 %1, ptr %i, align 8, !dbg !280
  %idx1 = load i64, ptr %idx, align 8, !dbg !284, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !284
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !284
  %entry_sizes = load i64, ptr %field, align 8, !dbg !284
  %xs = alloca i64, align 8, !dbg !284
  store i64 %entry_sizes, ptr %xs, align 8, !dbg !284
    #dbg_declare(ptr %xs, !283, !DIExpression(), !285)
  %i2 = load i64, ptr %i, align 8, !dbg !284, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !284
  %lt.i64 = zext i1 %lt to i64, !dbg !284
  %or.l = trunc i64 %lt.i64 to i1, !dbg !284
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !284

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !284, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_sizes), !dbg !284
  %ge = icmp sge i64 %i3, %tlen, !dbg !284
  %ge.i64 = zext i1 %ge to i64, !dbg !284
  br label %or.merge, !dbg !284

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !284
  %cond = trunc i64 %or to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !286

else:                                             ; preds = %or.merge
  br label %merge, !dbg !286

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !287, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_sizes, i64 %i4), !dbg !287
  ret i64 %tget, !dbg !287
}

define i64 @cache_index_entry_key_string(i64 %0, i64 %1) !dbg !288 {
entry:
  %idx = alloca i64, align 8, !dbg !287
  store i64 %0, ptr %idx, align 8, !dbg !287
  %i = alloca i64, align 8, !dbg !287
  store i64 %1, ptr %i, align 8, !dbg !287
  %idx1 = load i64, ptr %idx, align 8, !dbg !291, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !291
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !291
  %entry_keys = load i64, ptr %field, align 8, !dbg !291
  %xs = alloca i64, align 8, !dbg !291
  store i64 %entry_keys, ptr %xs, align 8, !dbg !291
    #dbg_declare(ptr %xs, !290, !DIExpression(), !292)
  %i2 = load i64, ptr %i, align 8, !dbg !291, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !291
  %lt.i64 = zext i1 %lt to i64, !dbg !291
  %or.l = trunc i64 %lt.i64 to i1, !dbg !291
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !291

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !291, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_keys), !dbg !291
  %ge = icmp sge i64 %i3, %tlen, !dbg !291
  %ge.i64 = zext i1 %ge to i64, !dbg !291
  br label %or.merge, !dbg !291

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !291
  %cond = trunc i64 %or to i1, !dbg !291
  br i1 %cond, label %then, label %else, !dbg !291

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !293

else:                                             ; preds = %or.merge
  br label %merge, !dbg !293

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !294, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_keys, i64 %i4), !dbg !294
  ret i64 %tget, !dbg !294
}

define i64 @cache_index_entry_src_hash(i64 %0, i64 %1) !dbg !295 {
entry:
  %idx = alloca i64, align 8, !dbg !294
  store i64 %0, ptr %idx, align 8, !dbg !294
  %i = alloca i64, align 8, !dbg !294
  store i64 %1, ptr %i, align 8, !dbg !294
  %idx1 = load i64, ptr %idx, align 8, !dbg !298, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !298
  %entry_src_hashes = load i64, ptr %field, align 8, !dbg !298
  %xs = alloca i64, align 8, !dbg !298
  store i64 %entry_src_hashes, ptr %xs, align 8, !dbg !298
    #dbg_declare(ptr %xs, !297, !DIExpression(), !299)
  %i2 = load i64, ptr %i, align 8, !dbg !298, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !298
  %lt.i64 = zext i1 %lt to i64, !dbg !298
  %or.l = trunc i64 %lt.i64 to i1, !dbg !298
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !298

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !298, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_src_hashes), !dbg !298
  %ge = icmp sge i64 %i3, %tlen, !dbg !298
  %ge.i64 = zext i1 %ge to i64, !dbg !298
  br label %or.merge, !dbg !298

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !298
  %cond = trunc i64 %or to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !300

else:                                             ; preds = %or.merge
  br label %merge, !dbg !300

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !301, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_src_hashes, i64 %i4), !dbg !301
  ret i64 %tget, !dbg !301
}

define i64 @cache_index_entry_flags_hash(i64 %0, i64 %1) !dbg !302 {
entry:
  %idx = alloca i64, align 8, !dbg !301
  store i64 %0, ptr %idx, align 8, !dbg !301
  %i = alloca i64, align 8, !dbg !301
  store i64 %1, ptr %i, align 8, !dbg !301
  %idx1 = load i64, ptr %idx, align 8, !dbg !305, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !305
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !305
  %entry_flags_hashes = load i64, ptr %field, align 8, !dbg !305
  %xs = alloca i64, align 8, !dbg !305
  store i64 %entry_flags_hashes, ptr %xs, align 8, !dbg !305
    #dbg_declare(ptr %xs, !304, !DIExpression(), !306)
  %i2 = load i64, ptr %i, align 8, !dbg !305, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !305
  %lt.i64 = zext i1 %lt to i64, !dbg !305
  %or.l = trunc i64 %lt.i64 to i1, !dbg !305
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !305

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !305, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_flags_hashes), !dbg !305
  %ge = icmp sge i64 %i3, %tlen, !dbg !305
  %ge.i64 = zext i1 %ge to i64, !dbg !305
  br label %or.merge, !dbg !305

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !305
  %cond = trunc i64 %or to i1, !dbg !305
  br i1 %cond, label %then, label %else, !dbg !305

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !307

else:                                             ; preds = %or.merge
  br label %merge, !dbg !307

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !308, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_flags_hashes, i64 %i4), !dbg !308
  ret i64 %tget, !dbg !308
}

define i64 @cache_index_entry_dep_hash(i64 %0, i64 %1) !dbg !309 {
entry:
  %idx = alloca i64, align 8, !dbg !308
  store i64 %0, ptr %idx, align 8, !dbg !308
  %i = alloca i64, align 8, !dbg !308
  store i64 %1, ptr %i, align 8, !dbg !308
  %idx1 = load i64, ptr %idx, align 8, !dbg !312, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !312
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !312
  %entry_dep_hashes = load i64, ptr %field, align 8, !dbg !312
  %xs = alloca i64, align 8, !dbg !312
  store i64 %entry_dep_hashes, ptr %xs, align 8, !dbg !312
    #dbg_declare(ptr %xs, !311, !DIExpression(), !313)
  %i2 = load i64, ptr %i, align 8, !dbg !312, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !312
  %lt.i64 = zext i1 %lt to i64, !dbg !312
  %or.l = trunc i64 %lt.i64 to i1, !dbg !312
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !312

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !312, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_dep_hashes), !dbg !312
  %ge = icmp sge i64 %i3, %tlen, !dbg !312
  %ge.i64 = zext i1 %ge to i64, !dbg !312
  br label %or.merge, !dbg !312

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !312
  %cond = trunc i64 %or to i1, !dbg !312
  br i1 %cond, label %then, label %else, !dbg !312

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !314

else:                                             ; preds = %or.merge
  br label %merge, !dbg !314

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !315, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_dep_hashes, i64 %i4), !dbg !315
  ret i64 %tget, !dbg !315
}

define i64 @cache_index_entry_target(i64 %0, i64 %1) !dbg !316 {
entry:
  %idx = alloca i64, align 8, !dbg !315
  store i64 %0, ptr %idx, align 8, !dbg !315
  %i = alloca i64, align 8, !dbg !315
  store i64 %1, ptr %i, align 8, !dbg !315
  %idx1 = load i64, ptr %idx, align 8, !dbg !319, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !319
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !319
  %entry_targets = load i64, ptr %field, align 8, !dbg !319
  %xs = alloca i64, align 8, !dbg !319
  store i64 %entry_targets, ptr %xs, align 8, !dbg !319
    #dbg_declare(ptr %xs, !318, !DIExpression(), !320)
  %i2 = load i64, ptr %i, align 8, !dbg !319, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !319
  %lt.i64 = zext i1 %lt to i64, !dbg !319
  %or.l = trunc i64 %lt.i64 to i1, !dbg !319
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !319

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !319, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_targets), !dbg !319
  %ge = icmp sge i64 %i3, %tlen, !dbg !319
  %ge.i64 = zext i1 %ge to i64, !dbg !319
  br label %or.merge, !dbg !319

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !319
  %cond = trunc i64 %or to i1, !dbg !319
  br i1 %cond, label %then, label %else, !dbg !319

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !321

else:                                             ; preds = %or.merge
  br label %merge, !dbg !321

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !322, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_targets, i64 %i4), !dbg !322
  ret i64 %tget, !dbg !322
}

define i64 @cache_index_entry_created_unix(i64 %0, i64 %1) !dbg !323 {
entry:
  %idx = alloca i64, align 8, !dbg !322
  store i64 %0, ptr %idx, align 8, !dbg !322
  %i = alloca i64, align 8, !dbg !322
  store i64 %1, ptr %i, align 8, !dbg !322
  %idx1 = load i64, ptr %idx, align 8, !dbg !326, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !326
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !326
  %entry_created = load i64, ptr %field, align 8, !dbg !326
  %xs = alloca i64, align 8, !dbg !326
  store i64 %entry_created, ptr %xs, align 8, !dbg !326
    #dbg_declare(ptr %xs, !325, !DIExpression(), !327)
  %i2 = load i64, ptr %i, align 8, !dbg !326, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !326
  %lt.i64 = zext i1 %lt to i64, !dbg !326
  %or.l = trunc i64 %lt.i64 to i1, !dbg !326
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !326

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !326, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_created), !dbg !326
  %ge = icmp sge i64 %i3, %tlen, !dbg !326
  %ge.i64 = zext i1 %ge to i64, !dbg !326
  br label %or.merge, !dbg !326

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !326
  %cond = trunc i64 %or to i1, !dbg !326
  br i1 %cond, label %then, label %else, !dbg !326

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !328

else:                                             ; preds = %or.merge
  br label %merge, !dbg !328

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !329, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_created, i64 %i4), !dbg !329
  ret i64 %tget, !dbg !329
}

define i64 @cache_index_entry_last_used_unix(i64 %0, i64 %1) !dbg !330 {
entry:
  %idx = alloca i64, align 8, !dbg !329
  store i64 %0, ptr %idx, align 8, !dbg !329
  %i = alloca i64, align 8, !dbg !329
  store i64 %1, ptr %i, align 8, !dbg !329
  %idx1 = load i64, ptr %idx, align 8, !dbg !333, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !333
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !333
  %entry_last_used = load i64, ptr %field, align 8, !dbg !333
  %xs = alloca i64, align 8, !dbg !333
  store i64 %entry_last_used, ptr %xs, align 8, !dbg !333
    #dbg_declare(ptr %xs, !332, !DIExpression(), !334)
  %i2 = load i64, ptr %i, align 8, !dbg !333, !tbaa !6
  %lt = icmp slt i64 %i2, 0, !dbg !333
  %lt.i64 = zext i1 %lt to i64, !dbg !333
  %or.l = trunc i64 %lt.i64 to i1, !dbg !333
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !333

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !333, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %entry_last_used), !dbg !333
  %ge = icmp sge i64 %i3, %tlen, !dbg !333
  %ge.i64 = zext i1 %ge to i64, !dbg !333
  br label %or.merge, !dbg !333

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !333
  %cond = trunc i64 %or to i1, !dbg !333
  br i1 %cond, label %then, label %else, !dbg !333

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !335

else:                                             ; preds = %or.merge
  br label %merge, !dbg !335

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !336, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_last_used, i64 %i4), !dbg !336
  ret i64 %tget, !dbg !336
}

define i64 @cache_index_entry_hit_count(i64 %0, i64 %1) !dbg !337 {
entry:
  %idx = alloca i64, align 8, !dbg !336
  store i64 %0, ptr %idx, align 8, !dbg !336
  %key_string = alloca i64, align 8, !dbg !336
  store i64 %1, ptr %key_string, align 8, !dbg !336
  %idx1 = load i64, ptr %idx, align 8, !dbg !341, !tbaa !6
  %key_string2 = load i64, ptr %key_string, align 8, !dbg !341, !tbaa !6
  %call = call i64 @cache_index_get_index(i64 %idx1, i64 %key_string2), !dbg !341
  %pos = alloca i64, align 8, !dbg !341
  store i64 %call, ptr %pos, align 8, !dbg !341
    #dbg_declare(ptr %pos, !339, !DIExpression(), !342)
  %lt = icmp slt i64 %call, 0, !dbg !341
  %lt.i64 = zext i1 %lt to i64, !dbg !341
  %cond = trunc i64 %lt.i64 to i1, !dbg !341
  br i1 %cond, label %then, label %else, !dbg !341

then:                                             ; preds = %entry
  ret i64 0, !dbg !343

else:                                             ; preds = %entry
  br label %merge, !dbg !343

merge:                                            ; preds = %else
  %idx3 = load i64, ptr %idx, align 8, !dbg !344, !tbaa !6
  %s.ptr = inttoptr i64 %idx3 to ptr, !dbg !344
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !344
  %entry_hit_counts = load i64, ptr %field, align 8, !dbg !344
  %xs = alloca i64, align 8, !dbg !344
  store i64 %entry_hit_counts, ptr %xs, align 8, !dbg !344
    #dbg_declare(ptr %xs, !340, !DIExpression(), !345)
  %tlen = call i64 @__typed_list_len(i64 %entry_hit_counts), !dbg !344
  %ge = icmp sge i64 %call, %tlen, !dbg !344
  %ge.i64 = zext i1 %ge to i64, !dbg !344
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !344
  br i1 %cond4, label %then5, label %else6, !dbg !344

then5:                                            ; preds = %merge
  ret i64 0, !dbg !346

else6:                                            ; preds = %merge
  br label %merge7, !dbg !346

merge7:                                           ; preds = %else6
  %tget = call i64 @__typed_list_get_8(i64 %entry_hit_counts, i64 %call), !dbg !347
  ret i64 %tget, !dbg !347
}

define i64 @cache_index_load_skipped_count(i64 %0) !dbg !348 {
entry:
  %idx = alloca i64, align 8, !dbg !347
  store i64 %0, ptr %idx, align 8, !dbg !347
  %idx1 = load i64, ptr %idx, align 8, !dbg !349, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !349
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !349
  %load_skipped_count = load i64, ptr %field, align 8, !dbg !349
  ret i64 %load_skipped_count, !dbg !349
}

define i64 @cache_index_set_created_unix(i64 %0, i64 %1) !dbg !350 {
entry:
  %idx = alloca i64, align 8, !dbg !349
  store i64 %0, ptr %idx, align 8, !dbg !349
  %v = alloca i64, align 8, !dbg !349
  store i64 %1, ptr %v, align 8, !dbg !349
  %v1 = load i64, ptr %v, align 8, !dbg !351, !tbaa !6
  %idx2 = load i64, ptr %idx, align 8, !dbg !351, !tbaa !6
  %s.ptr = inttoptr i64 %idx2 to ptr, !dbg !351
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !351
  store i64 %v1, ptr %field, align 8, !dbg !351
  ret i64 %v1, !dbg !351
}

define i64 @cache_index_record_hit(i64 %0) !dbg !352 {
entry:
  %idx = alloca i64, align 8, !dbg !351
  store i64 %0, ptr %idx, align 8, !dbg !351
  %s = alloca i64, align 8, !dbg !355
  %idx1 = load i64, ptr %idx, align 8, !dbg !355, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !355
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !355
  %stats = load i64, ptr %field, align 8, !dbg !355
  store i64 %stats, ptr %s, align 8, !dbg !355, !tbaa !6
    #dbg_declare(ptr %s, !354, !DIExpression(), !356)
  %s2 = load i64, ptr %s, align 8, !dbg !355, !tbaa !6
  %ref = load ptr, ptr %s, align 8, !dbg !355, !tbaa !88
  %s3 = load i64, ptr %s, align 8, !dbg !355, !tbaa !6
  %ref4 = load ptr, ptr %s, align 8, !dbg !355, !tbaa !88
  %call = call i64 @cache_stats_hits(ptr %ref4), !dbg !355
  %add = add i64 %call, 1, !dbg !355
  %call5 = call i64 @cache_stats_set_hits(ptr %ref, i64 %add), !dbg !355
  %s6 = load i64, ptr %s, align 8, !dbg !357, !tbaa !6
  %idx7 = load i64, ptr %idx, align 8, !dbg !357, !tbaa !6
  %s.ptr8 = inttoptr i64 %idx7 to ptr, !dbg !357
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !357
  store i64 %s6, ptr %field9, align 8, !dbg !357
  ret i64 %s6, !dbg !357
}

declare i64 @cache_stats_set_hits(i64, i64)

define i64 @cache_index_record_miss(i64 %0) !dbg !358 {
entry:
  %idx = alloca i64, align 8, !dbg !357
  store i64 %0, ptr %idx, align 8, !dbg !357
  %s = alloca i64, align 8, !dbg !361
  %idx1 = load i64, ptr %idx, align 8, !dbg !361, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !361
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !361
  %stats = load i64, ptr %field, align 8, !dbg !361
  store i64 %stats, ptr %s, align 8, !dbg !361, !tbaa !6
    #dbg_declare(ptr %s, !360, !DIExpression(), !362)
  %s2 = load i64, ptr %s, align 8, !dbg !361, !tbaa !6
  %ref = load ptr, ptr %s, align 8, !dbg !361, !tbaa !88
  %s3 = load i64, ptr %s, align 8, !dbg !361, !tbaa !6
  %ref4 = load ptr, ptr %s, align 8, !dbg !361, !tbaa !88
  %call = call i64 @cache_stats_misses(ptr %ref4), !dbg !361
  %add = add i64 %call, 1, !dbg !361
  %call5 = call i64 @cache_stats_set_misses(ptr %ref, i64 %add), !dbg !361
  %s6 = load i64, ptr %s, align 8, !dbg !363, !tbaa !6
  %idx7 = load i64, ptr %idx, align 8, !dbg !363, !tbaa !6
  %s.ptr8 = inttoptr i64 %idx7 to ptr, !dbg !363
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !363
  store i64 %s6, ptr %field9, align 8, !dbg !363
  ret i64 %s6, !dbg !363
}

declare i64 @cache_stats_set_misses(i64, i64)

define i64 @cache_index_record_eviction(i64 %0) !dbg !364 {
entry:
  %idx = alloca i64, align 8, !dbg !363
  store i64 %0, ptr %idx, align 8, !dbg !363
  %s = alloca i64, align 8, !dbg !367
  %idx1 = load i64, ptr %idx, align 8, !dbg !367, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !367
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !367
  %stats = load i64, ptr %field, align 8, !dbg !367
  store i64 %stats, ptr %s, align 8, !dbg !367, !tbaa !6
    #dbg_declare(ptr %s, !366, !DIExpression(), !368)
  %s2 = load i64, ptr %s, align 8, !dbg !367, !tbaa !6
  %ref = load ptr, ptr %s, align 8, !dbg !367, !tbaa !88
  %s3 = load i64, ptr %s, align 8, !dbg !367, !tbaa !6
  %ref4 = load ptr, ptr %s, align 8, !dbg !367, !tbaa !88
  %call = call i64 @cache_stats_evictions(ptr %ref4), !dbg !367
  %add = add i64 %call, 1, !dbg !367
  %call5 = call i64 @cache_stats_set_evictions(ptr %ref, i64 %add), !dbg !367
  %s6 = load i64, ptr %s, align 8, !dbg !369, !tbaa !6
  %idx7 = load i64, ptr %idx, align 8, !dbg !369, !tbaa !6
  %s.ptr8 = inttoptr i64 %idx7 to ptr, !dbg !369
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !369
  store i64 %s6, ptr %field9, align 8, !dbg !369
  ret i64 %s6, !dbg !369
}

declare i64 @cache_stats_set_evictions(i64, i64)

define i64 @cache_index_set_stats(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !370 {
entry:
  %idx = alloca i64, align 8, !dbg !369
  store i64 %0, ptr %idx, align 8, !dbg !369
  %hits = alloca i64, align 8, !dbg !369
  store i64 %1, ptr %hits, align 8, !dbg !369
  %misses = alloca i64, align 8, !dbg !369
  store i64 %2, ptr %misses, align 8, !dbg !369
  %evictions = alloca i64, align 8, !dbg !369
  store i64 %3, ptr %evictions, align 8, !dbg !369
  %s = alloca i64, align 8, !dbg !373
  %idx1 = load i64, ptr %idx, align 8, !dbg !373, !tbaa !6
  %s.ptr = inttoptr i64 %idx1 to ptr, !dbg !373
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !373
  %stats = load i64, ptr %field, align 8, !dbg !373
  store i64 %stats, ptr %s, align 8, !dbg !373, !tbaa !6
    #dbg_declare(ptr %s, !372, !DIExpression(), !374)
  %s2 = load i64, ptr %s, align 8, !dbg !373, !tbaa !6
  %ref = load ptr, ptr %s, align 8, !dbg !373, !tbaa !88
  %hits3 = load i64, ptr %hits, align 8, !dbg !373, !tbaa !6
  %call = call i64 @cache_stats_set_hits(ptr %ref, i64 %hits3), !dbg !373
  %s4 = load i64, ptr %s, align 8, !dbg !373, !tbaa !6
  %ref5 = load ptr, ptr %s, align 8, !dbg !373, !tbaa !88
  %misses6 = load i64, ptr %misses, align 8, !dbg !373, !tbaa !6
  %call7 = call i64 @cache_stats_set_misses(ptr %ref5, i64 %misses6), !dbg !373
  %s8 = load i64, ptr %s, align 8, !dbg !373, !tbaa !6
  %ref9 = load ptr, ptr %s, align 8, !dbg !373, !tbaa !88
  %evictions10 = load i64, ptr %evictions, align 8, !dbg !373, !tbaa !6
  %call11 = call i64 @cache_stats_set_evictions(ptr %ref9, i64 %evictions10), !dbg !373
  %s12 = load i64, ptr %s, align 8, !dbg !375, !tbaa !6
  %idx13 = load i64, ptr %idx, align 8, !dbg !375, !tbaa !6
  %s.ptr14 = inttoptr i64 %idx13 to ptr, !dbg !375
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !375
  store i64 %s12, ptr %field15, align 8, !dbg !375
  ret i64 %s12, !dbg !375
}

define i64 @cache_index_key_digest(i64 %0) !dbg !376 {
entry:
  %key_string = alloca i64, align 8, !dbg !375
  store i64 %0, ptr %key_string, align 8, !dbg !375
  %key_string1 = load i64, ptr %key_string, align 8, !dbg !377, !tbaa !6
  %call = call i64 @hash_util_fnv1a64(i64 %key_string1), !dbg !377
  %call2 = call i64 @hash_util_i64_to_hex16(i64 %call), !dbg !377
  ret i64 %call2, !dbg !377
}

declare i64 @hash_util_i64_to_hex16(i64)

declare i64 @hash_util_fnv1a64(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/build/cache_io.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ci_concat", linkageName: "ci_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 115, column: 45, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "ci_concat3", linkageName: "ci_concat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 116, column: 57, scope: !10)
!12 = distinct !DISubprogram(name: "ci_key_src", linkageName: "ci_key_src", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 121, column: 39, scope: !12)
!14 = distinct !DISubprogram(name: "ci_key_flag", linkageName: "ci_key_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 122, column: 39, scope: !14)
!16 = distinct !DISubprogram(name: "ci_key_dep", linkageName: "ci_key_dep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 123, column: 39, scope: !16)
!18 = distinct !DISubprogram(name: "ci_key_tgt", linkageName: "ci_key_tgt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 124, column: 39, scope: !18)
!20 = distinct !DISubprogram(name: "ci_entry_key", linkageName: "ci_entry_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 126, column: 44, scope: !20)
!22 = distinct !DISubprogram(name: "ci_entry_path", linkageName: "ci_entry_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 127, column: 44, scope: !22)
!24 = distinct !DISubprogram(name: "ci_entry_size", linkageName: "ci_entry_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 128, column: 44, scope: !24)
!26 = distinct !DISubprogram(name: "ci_entry_created", linkageName: "ci_entry_created", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 129, column: 44, scope: !26)
!28 = distinct !DISubprogram(name: "ci_entry_last", linkageName: "ci_entry_last", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 130, column: 44, scope: !28)
!30 = distinct !DISubprogram(name: "ci_entry_hits", linkageName: "ci_entry_hits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 131, column: 44, scope: !30)
!32 = distinct !DISubprogram(name: "ci_compose_key_string", linkageName: "ci_compose_key_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 134, column: 5, scope: !32)
!34 = distinct !DISubprogram(name: "ci_invariant_lengths_equal", linkageName: "ci_invariant_lengths_equal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36}
!36 = !DILocalVariable(name: "n", scope: !34, file: !1, line: 143, type: !37)
!37 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!38 = !DILocation(line: 143, column: 5, scope: !34)
!39 = !DILocation(line: 143, scope: !34)
!40 = !DILocation(line: 144, column: 42, scope: !34)
!41 = !DILocation(line: 145, column: 44, scope: !34)
!42 = !DILocation(line: 146, column: 42, scope: !34)
!43 = !DILocation(line: 147, column: 39, scope: !34)
!44 = !DILocation(line: 148, column: 37, scope: !34)
!45 = !DILocation(line: 149, column: 37, scope: !34)
!46 = !DILocation(line: 150, column: 39, scope: !34)
!47 = !DILocation(line: 151, column: 41, scope: !34)
!48 = !DILocation(line: 152, column: 42, scope: !34)
!49 = !DILocation(line: 153, column: 5, scope: !34)
!50 = distinct !DISubprogram(name: "ci_check_invariant", linkageName: "ci_check_invariant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = distinct !DISubprogram(name: "cache_index_dir", linkageName: "cache_index_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 165, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "cache_index_path", linkageName: "cache_index_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 169, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "cache_index_objects_dir", linkageName: "cache_index_objects_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 173, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "cache_index_default", linkageName: "cache_index_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 179, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "cache_index_get_index", linkageName: "cache_index_get_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62}
!61 = !DILocalVariable(name: "keys", scope: !59, file: !1, line: 203, type: !37)
!62 = !DILocalVariable(name: "i", scope: !59, file: !1, line: 204, type: !37)
!63 = !DILocation(line: 203, column: 5, scope: !59)
!64 = !DILocation(line: 203, scope: !59)
!65 = !DILocation(line: 204, column: 5, scope: !59)
!66 = !DILocation(line: 204, scope: !59)
!67 = !DILocation(line: 205, column: 5, scope: !59)
!68 = !DILocation(line: 209, column: 5, scope: !59)
!69 = !DILocation(line: 206, column: 36, scope: !59)
!70 = !DILocation(line: 207, column: 11, scope: !59)
!71 = distinct !DISubprogram(name: "cache_index_get_index_attached", linkageName: "cache_index_get_index_attached", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 215, column: 5, scope: !71)
!73 = distinct !DISubprogram(name: "cache_index_size", linkageName: "cache_index_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75}
!75 = !DILocalVariable(name: "keys", scope: !73, file: !1, line: 219, type: !37)
!76 = !DILocation(line: 219, column: 5, scope: !73)
!77 = !DILocation(line: 219, scope: !73)
!78 = !DILocation(line: 220, column: 5, scope: !73)
!79 = distinct !DISubprogram(name: "cache_index_entries_count", linkageName: "cache_index_entries_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 224, column: 5, scope: !79)
!81 = distinct !DISubprogram(name: "cache_index_put", linkageName: "cache_index_put", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85, !86}
!83 = !DILocalVariable(name: "k", scope: !81, file: !1, line: 229, type: !37)
!84 = !DILocalVariable(name: "ks", scope: !81, file: !1, line: 230, type: !37)
!85 = !DILocalVariable(name: "existing", scope: !81, file: !1, line: 231, type: !37)
!86 = !DILocalVariable(name: "replaced", scope: !81, file: !1, line: 232, type: !37)
!87 = !DILocation(line: 229, column: 5, scope: !81)
!88 = !{!89, !89, i64 0}
!89 = !{!"vela_ptr", !8, i64 0}
!90 = !DILocation(line: 229, scope: !81)
!91 = !DILocation(line: 230, column: 5, scope: !81)
!92 = !DILocation(line: 230, scope: !81)
!93 = !DILocation(line: 231, column: 5, scope: !81)
!94 = !DILocation(line: 231, scope: !81)
!95 = !DILocation(line: 232, column: 5, scope: !81)
!96 = !DILocation(line: 232, scope: !81)
!97 = !DILocation(line: 235, column: 18, scope: !81)
!98 = !DILocation(line: 248, column: 5, scope: !81)
!99 = distinct !DISubprogram(name: "cache_index_remove", linkageName: "cache_index_remove", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128}
!101 = !DILocalVariable(name: "pos", scope: !99, file: !1, line: 252, type: !37)
!102 = !DILocalVariable(name: "nk", scope: !99, file: !1, line: 254, type: !37)
!103 = !DILocalVariable(name: "nsh", scope: !99, file: !1, line: 255, type: !37)
!104 = !DILocalVariable(name: "nfh", scope: !99, file: !1, line: 256, type: !37)
!105 = !DILocalVariable(name: "ndh", scope: !99, file: !1, line: 257, type: !37)
!106 = !DILocalVariable(name: "nt", scope: !99, file: !1, line: 258, type: !37)
!107 = !DILocalVariable(name: "np", scope: !99, file: !1, line: 259, type: !37)
!108 = !DILocalVariable(name: "nz", scope: !99, file: !1, line: 260, type: !37)
!109 = !DILocalVariable(name: "nc", scope: !99, file: !1, line: 261, type: !37)
!110 = !DILocalVariable(name: "nl", scope: !99, file: !1, line: 262, type: !37)
!111 = !DILocalVariable(name: "nh", scope: !99, file: !1, line: 263, type: !37)
!112 = !DILocalVariable(name: "old_keys", scope: !99, file: !1, line: 264, type: !37)
!113 = !DILocalVariable(name: "old_src", scope: !99, file: !1, line: 265, type: !37)
!114 = !DILocalVariable(name: "old_flg", scope: !99, file: !1, line: 266, type: !37)
!115 = !DILocalVariable(name: "old_dep", scope: !99, file: !1, line: 267, type: !37)
!116 = !DILocalVariable(name: "old_tgt", scope: !99, file: !1, line: 268, type: !37)
!117 = !DILocalVariable(name: "old_pth", scope: !99, file: !1, line: 269, type: !37)
!118 = !DILocalVariable(name: "old_sz", scope: !99, file: !1, line: 270, type: !37)
!119 = !DILocalVariable(name: "old_cr", scope: !99, file: !1, line: 271, type: !37)
!120 = !DILocalVariable(name: "old_lu", scope: !99, file: !1, line: 272, type: !37)
!121 = !DILocalVariable(name: "old_hc", scope: !99, file: !1, line: 273, type: !37)
!122 = !DILocalVariable(name: "i", scope: !99, file: !1, line: 274, type: !37)
!123 = !DILocalVariable(name: "oks", scope: !99, file: !1, line: 277, type: !37)
!124 = !DILocalVariable(name: "osr", scope: !99, file: !1, line: 278, type: !37)
!125 = !DILocalVariable(name: "ofl", scope: !99, file: !1, line: 279, type: !37)
!126 = !DILocalVariable(name: "odp", scope: !99, file: !1, line: 280, type: !37)
!127 = !DILocalVariable(name: "otg", scope: !99, file: !1, line: 281, type: !37)
!128 = !DILocalVariable(name: "opt", scope: !99, file: !1, line: 282, type: !37)
!129 = !DILocation(line: 252, column: 5, scope: !99)
!130 = !DILocation(line: 252, scope: !99)
!131 = !DILocation(line: 253, column: 18, scope: !99)
!132 = !DILocation(line: 254, column: 5, scope: !99)
!133 = !DILocation(line: 254, scope: !99)
!134 = !DILocation(line: 255, column: 5, scope: !99)
!135 = !DILocation(line: 255, scope: !99)
!136 = !DILocation(line: 256, column: 5, scope: !99)
!137 = !DILocation(line: 256, scope: !99)
!138 = !DILocation(line: 257, column: 5, scope: !99)
!139 = !DILocation(line: 257, scope: !99)
!140 = !DILocation(line: 258, column: 5, scope: !99)
!141 = !DILocation(line: 258, scope: !99)
!142 = !DILocation(line: 259, column: 5, scope: !99)
!143 = !DILocation(line: 259, scope: !99)
!144 = !DILocation(line: 260, column: 5, scope: !99)
!145 = !DILocation(line: 260, scope: !99)
!146 = !DILocation(line: 261, column: 5, scope: !99)
!147 = !DILocation(line: 261, scope: !99)
!148 = !DILocation(line: 262, column: 5, scope: !99)
!149 = !DILocation(line: 262, scope: !99)
!150 = !DILocation(line: 263, column: 5, scope: !99)
!151 = !DILocation(line: 263, scope: !99)
!152 = !DILocation(line: 264, column: 5, scope: !99)
!153 = !DILocation(line: 264, scope: !99)
!154 = !DILocation(line: 265, column: 5, scope: !99)
!155 = !DILocation(line: 265, scope: !99)
!156 = !DILocation(line: 266, column: 5, scope: !99)
!157 = !DILocation(line: 266, scope: !99)
!158 = !DILocation(line: 267, column: 5, scope: !99)
!159 = !DILocation(line: 267, scope: !99)
!160 = !DILocation(line: 268, column: 5, scope: !99)
!161 = !DILocation(line: 268, scope: !99)
!162 = !DILocation(line: 269, column: 5, scope: !99)
!163 = !DILocation(line: 269, scope: !99)
!164 = !DILocation(line: 270, column: 5, scope: !99)
!165 = !DILocation(line: 270, scope: !99)
!166 = !DILocation(line: 271, column: 5, scope: !99)
!167 = !DILocation(line: 271, scope: !99)
!168 = !DILocation(line: 272, column: 5, scope: !99)
!169 = !DILocation(line: 272, scope: !99)
!170 = !DILocation(line: 273, column: 5, scope: !99)
!171 = !DILocation(line: 273, scope: !99)
!172 = !DILocation(line: 274, column: 5, scope: !99)
!173 = !DILocation(line: 274, scope: !99)
!174 = !DILocation(line: 275, column: 5, scope: !99)
!175 = !DILocation(line: 296, column: 20, scope: !99)
!176 = !DILocation(line: 297, column: 26, scope: !99)
!177 = !DILocation(line: 298, column: 28, scope: !99)
!178 = !DILocation(line: 299, column: 26, scope: !99)
!179 = !DILocation(line: 300, column: 23, scope: !99)
!180 = !DILocation(line: 301, column: 21, scope: !99)
!181 = !DILocation(line: 302, column: 21, scope: !99)
!182 = !DILocation(line: 303, column: 23, scope: !99)
!183 = !DILocation(line: 304, column: 25, scope: !99)
!184 = !DILocation(line: 305, column: 26, scope: !99)
!185 = !DILocation(line: 307, column: 5, scope: !99)
!186 = !DILocation(line: 277, column: 13, scope: !99)
!187 = !DILocation(line: 277, scope: !99)
!188 = !DILocation(line: 278, column: 13, scope: !99)
!189 = !DILocation(line: 278, scope: !99)
!190 = !DILocation(line: 279, column: 13, scope: !99)
!191 = !DILocation(line: 279, scope: !99)
!192 = !DILocation(line: 280, column: 13, scope: !99)
!193 = !DILocation(line: 280, scope: !99)
!194 = !DILocation(line: 281, column: 13, scope: !99)
!195 = !DILocation(line: 281, scope: !99)
!196 = !DILocation(line: 282, column: 13, scope: !99)
!197 = !DILocation(line: 282, scope: !99)
!198 = !DILocation(line: 294, column: 11, scope: !99)
!199 = distinct !DISubprogram(name: "cache_index_clear_entries", linkageName: "cache_index_clear_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!200 = !DILocation(line: 319, column: 20, scope: !199)
!201 = !DILocation(line: 320, column: 26, scope: !199)
!202 = !DILocation(line: 321, column: 28, scope: !199)
!203 = !DILocation(line: 322, column: 26, scope: !199)
!204 = !DILocation(line: 323, column: 23, scope: !199)
!205 = !DILocation(line: 324, column: 21, scope: !199)
!206 = !DILocation(line: 325, column: 21, scope: !199)
!207 = !DILocation(line: 326, column: 23, scope: !199)
!208 = !DILocation(line: 327, column: 25, scope: !199)
!209 = !DILocation(line: 328, column: 26, scope: !199)
!210 = distinct !DISubprogram(name: "cache_index_load_push_row_a", linkageName: "cache_index_load_push_row_a", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!211 = distinct !DISubprogram(name: "cache_index_load_push_row_b", linkageName: "cache_index_load_push_row_b", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = distinct !DISubprogram(name: "cache_index_load_push_row_c", linkageName: "cache_index_load_push_row_c", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!213 = distinct !DISubprogram(name: "cache_index_load_push_row_d", linkageName: "cache_index_load_push_row_d", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!214 = distinct !DISubprogram(name: "cache_index_reset_load_skipped", linkageName: "cache_index_reset_load_skipped", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!215 = !DILocation(line: 357, column: 28, scope: !214)
!216 = distinct !DISubprogram(name: "cache_index_inc_load_skipped", linkageName: "cache_index_inc_load_skipped", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!217 = !DILocation(line: 361, column: 28, scope: !216)
!218 = distinct !DISubprogram(name: "cache_index_read", linkageName: "cache_index_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223}
!220 = !DILocalVariable(name: "path", scope: !218, file: !1, line: 371, type: !37)
!221 = !DILocalVariable(name: "rd", scope: !218, file: !1, line: 380, type: !37)
!222 = !DILocalVariable(name: "doc", scope: !218, file: !1, line: 389, type: !37)
!223 = !DILocalVariable(name: "perr", scope: !218, file: !1, line: 390, type: !37)
!224 = !DILocation(line: 371, column: 5, scope: !218)
!225 = !DILocation(line: 371, scope: !218)
!226 = !DILocation(line: 373, column: 9, scope: !218)
!227 = !DILocation(line: 380, column: 5, scope: !218)
!228 = !DILocation(line: 380, scope: !218)
!229 = !DILocation(line: 382, column: 9, scope: !218)
!230 = !DILocation(line: 389, column: 5, scope: !218)
!231 = !DILocation(line: 389, scope: !218)
!232 = !DILocation(line: 390, column: 5, scope: !218)
!233 = !DILocation(line: 390, scope: !218)
!234 = !DILocation(line: 392, column: 9, scope: !218)
!235 = !DILocation(line: 400, column: 5, scope: !218)
!236 = distinct !DISubprogram(name: "cache_index_write", linkageName: "cache_index_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !237)
!237 = !{!238, !239, !240, !241, !242}
!238 = !DILocalVariable(name: "dir", scope: !236, file: !1, line: 411, type: !37)
!239 = !DILocalVariable(name: "mk", scope: !236, file: !1, line: 412, type: !37)
!240 = !DILocalVariable(name: "text", scope: !236, file: !1, line: 421, type: !37)
!241 = !DILocalVariable(name: "path", scope: !236, file: !1, line: 422, type: !37)
!242 = !DILocalVariable(name: "wr", scope: !236, file: !1, line: 423, type: !37)
!243 = !DILocation(line: 411, column: 5, scope: !236)
!244 = !DILocation(line: 411, scope: !236)
!245 = !DILocation(line: 412, column: 5, scope: !236)
!246 = !DILocation(line: 412, scope: !236)
!247 = !DILocation(line: 414, column: 9, scope: !236)
!248 = !DILocation(line: 421, column: 5, scope: !236)
!249 = !DILocation(line: 421, scope: !236)
!250 = !DILocation(line: 422, column: 5, scope: !236)
!251 = !DILocation(line: 422, scope: !236)
!252 = !DILocation(line: 423, column: 5, scope: !236)
!253 = !DILocation(line: 423, scope: !236)
!254 = !DILocation(line: 425, column: 9, scope: !236)
!255 = !DILocation(line: 432, column: 5, scope: !236)
!256 = distinct !DISubprogram(name: "cache_index_result_ok", linkageName: "cache_index_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!257 = distinct !DISubprogram(name: "cache_index_result_present", linkageName: "cache_index_result_present", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!258 = distinct !DISubprogram(name: "cache_index_result_error", linkageName: "cache_index_result_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!259 = distinct !DISubprogram(name: "cache_index_result_error_code", linkageName: "cache_index_result_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!260 = distinct !DISubprogram(name: "cache_index_version", linkageName: "cache_index_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!261 = !DILocation(line: 447, column: 52, scope: !260)
!262 = distinct !DISubprogram(name: "cache_index_compiler_version", linkageName: "cache_index_compiler_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!263 = !DILocation(line: 448, column: 64, scope: !262)
!264 = distinct !DISubprogram(name: "cache_index_target", linkageName: "cache_index_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = !DILocation(line: 449, column: 54, scope: !264)
!266 = distinct !DISubprogram(name: "cache_index_created_unix", linkageName: "cache_index_created_unix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!267 = !DILocation(line: 450, column: 57, scope: !266)
!268 = distinct !DISubprogram(name: "cache_index_hit_count", linkageName: "cache_index_hit_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = !DILocation(line: 452, column: 54, scope: !268)
!270 = distinct !DISubprogram(name: "cache_index_miss_count", linkageName: "cache_index_miss_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!271 = !DILocation(line: 453, column: 55, scope: !270)
!272 = distinct !DISubprogram(name: "cache_index_eviction_count", linkageName: "cache_index_eviction_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!273 = !DILocation(line: 454, column: 59, scope: !272)
!274 = distinct !DISubprogram(name: "cache_index_entry_path", linkageName: "cache_index_entry_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !275)
!275 = !{!276}
!276 = !DILocalVariable(name: "xs", scope: !274, file: !1, line: 457, type: !37)
!277 = !DILocation(line: 457, column: 5, scope: !274)
!278 = !DILocation(line: 457, scope: !274)
!279 = !DILocation(line: 458, column: 33, scope: !274)
!280 = !DILocation(line: 459, column: 5, scope: !274)
!281 = distinct !DISubprogram(name: "cache_index_entry_size", linkageName: "cache_index_entry_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283}
!283 = !DILocalVariable(name: "xs", scope: !281, file: !1, line: 462, type: !37)
!284 = !DILocation(line: 462, column: 5, scope: !281)
!285 = !DILocation(line: 462, scope: !281)
!286 = !DILocation(line: 463, column: 33, scope: !281)
!287 = !DILocation(line: 464, column: 5, scope: !281)
!288 = distinct !DISubprogram(name: "cache_index_entry_key_string", linkageName: "cache_index_entry_key_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !289)
!289 = !{!290}
!290 = !DILocalVariable(name: "xs", scope: !288, file: !1, line: 467, type: !37)
!291 = !DILocation(line: 467, column: 5, scope: !288)
!292 = !DILocation(line: 467, scope: !288)
!293 = !DILocation(line: 468, column: 33, scope: !288)
!294 = !DILocation(line: 469, column: 5, scope: !288)
!295 = distinct !DISubprogram(name: "cache_index_entry_src_hash", linkageName: "cache_index_entry_src_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !296)
!296 = !{!297}
!297 = !DILocalVariable(name: "xs", scope: !295, file: !1, line: 472, type: !37)
!298 = !DILocation(line: 472, column: 5, scope: !295)
!299 = !DILocation(line: 472, scope: !295)
!300 = !DILocation(line: 473, column: 33, scope: !295)
!301 = !DILocation(line: 474, column: 5, scope: !295)
!302 = distinct !DISubprogram(name: "cache_index_entry_flags_hash", linkageName: "cache_index_entry_flags_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !303)
!303 = !{!304}
!304 = !DILocalVariable(name: "xs", scope: !302, file: !1, line: 477, type: !37)
!305 = !DILocation(line: 477, column: 5, scope: !302)
!306 = !DILocation(line: 477, scope: !302)
!307 = !DILocation(line: 478, column: 33, scope: !302)
!308 = !DILocation(line: 479, column: 5, scope: !302)
!309 = distinct !DISubprogram(name: "cache_index_entry_dep_hash", linkageName: "cache_index_entry_dep_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !310)
!310 = !{!311}
!311 = !DILocalVariable(name: "xs", scope: !309, file: !1, line: 482, type: !37)
!312 = !DILocation(line: 482, column: 5, scope: !309)
!313 = !DILocation(line: 482, scope: !309)
!314 = !DILocation(line: 483, column: 33, scope: !309)
!315 = !DILocation(line: 484, column: 5, scope: !309)
!316 = distinct !DISubprogram(name: "cache_index_entry_target", linkageName: "cache_index_entry_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !317)
!317 = !{!318}
!318 = !DILocalVariable(name: "xs", scope: !316, file: !1, line: 487, type: !37)
!319 = !DILocation(line: 487, column: 5, scope: !316)
!320 = !DILocation(line: 487, scope: !316)
!321 = !DILocation(line: 488, column: 33, scope: !316)
!322 = !DILocation(line: 489, column: 5, scope: !316)
!323 = distinct !DISubprogram(name: "cache_index_entry_created_unix", linkageName: "cache_index_entry_created_unix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !324)
!324 = !{!325}
!325 = !DILocalVariable(name: "xs", scope: !323, file: !1, line: 492, type: !37)
!326 = !DILocation(line: 492, column: 5, scope: !323)
!327 = !DILocation(line: 492, scope: !323)
!328 = !DILocation(line: 493, column: 33, scope: !323)
!329 = !DILocation(line: 494, column: 5, scope: !323)
!330 = distinct !DISubprogram(name: "cache_index_entry_last_used_unix", linkageName: "cache_index_entry_last_used_unix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !331)
!331 = !{!332}
!332 = !DILocalVariable(name: "xs", scope: !330, file: !1, line: 497, type: !37)
!333 = !DILocation(line: 497, column: 5, scope: !330)
!334 = !DILocation(line: 497, scope: !330)
!335 = !DILocation(line: 498, column: 33, scope: !330)
!336 = !DILocation(line: 499, column: 5, scope: !330)
!337 = distinct !DISubprogram(name: "cache_index_entry_hit_count", linkageName: "cache_index_entry_hit_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !338)
!338 = !{!339, !340}
!339 = !DILocalVariable(name: "pos", scope: !337, file: !1, line: 506, type: !37)
!340 = !DILocalVariable(name: "xs", scope: !337, file: !1, line: 508, type: !37)
!341 = !DILocation(line: 506, column: 5, scope: !337)
!342 = !DILocation(line: 506, scope: !337)
!343 = !DILocation(line: 507, column: 18, scope: !337)
!344 = !DILocation(line: 508, column: 5, scope: !337)
!345 = !DILocation(line: 508, scope: !337)
!346 = !DILocation(line: 509, column: 26, scope: !337)
!347 = !DILocation(line: 510, column: 5, scope: !337)
!348 = distinct !DISubprogram(name: "cache_index_load_skipped_count", linkageName: "cache_index_load_skipped_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!349 = !DILocation(line: 518, column: 5, scope: !348)
!350 = distinct !DISubprogram(name: "cache_index_set_created_unix", linkageName: "cache_index_set_created_unix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!351 = !DILocation(line: 529, column: 22, scope: !350)
!352 = distinct !DISubprogram(name: "cache_index_record_hit", linkageName: "cache_index_record_hit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !353)
!353 = !{!354}
!354 = !DILocalVariable(name: "s", scope: !352, file: !1, line: 533, type: !37)
!355 = !DILocation(line: 533, column: 5, scope: !352)
!356 = !DILocation(line: 533, scope: !352)
!357 = !DILocation(line: 535, column: 15, scope: !352)
!358 = distinct !DISubprogram(name: "cache_index_record_miss", linkageName: "cache_index_record_miss", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !359)
!359 = !{!360}
!360 = !DILocalVariable(name: "s", scope: !358, file: !1, line: 539, type: !37)
!361 = !DILocation(line: 539, column: 5, scope: !358)
!362 = !DILocation(line: 539, scope: !358)
!363 = !DILocation(line: 541, column: 15, scope: !358)
!364 = distinct !DISubprogram(name: "cache_index_record_eviction", linkageName: "cache_index_record_eviction", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !365)
!365 = !{!366}
!366 = !DILocalVariable(name: "s", scope: !364, file: !1, line: 545, type: !37)
!367 = !DILocation(line: 545, column: 5, scope: !364)
!368 = !DILocation(line: 545, scope: !364)
!369 = !DILocation(line: 547, column: 15, scope: !364)
!370 = distinct !DISubprogram(name: "cache_index_set_stats", linkageName: "cache_index_set_stats", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !371)
!371 = !{!372}
!372 = !DILocalVariable(name: "s", scope: !370, file: !1, line: 555, type: !37)
!373 = !DILocation(line: 555, column: 5, scope: !370)
!374 = !DILocation(line: 555, scope: !370)
!375 = !DILocation(line: 559, column: 15, scope: !370)
!376 = distinct !DISubprogram(name: "cache_index_key_digest", linkageName: "cache_index_key_digest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!377 = !DILocation(line: 565, column: 5, scope: !376)
