; ModuleID = 'bootstrap/stage2/src/tools/build/cache_driver.vl'
source_filename = "bootstrap/stage2/src/tools/build/cache_driver.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@CACHE_FORMAT_VERSION = constant i64 0
@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.3 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"index.toml\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"objects\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"00\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"objects/\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".ll\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"objects/\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c".vlmeta\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c".vlmeta\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c".vlmeta\00" }>
@.vstr.14 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"compiler_version=\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c";triple=\00" }>
@.vstr.16 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c";typed_abi=\00" }>
@.vstr.17 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c";test_mode=\00" }>
@.vstr.18 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c";test_filter=\00" }>
@.vstr.19 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c";enable_hir=\00" }>
@.vstr.20 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c";enable_mir=\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c";no_mir=\00" }>
@.vstr.22 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c";p050_nonfatal=\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c".vlmeta\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"velac2-stage2\00" }>
@.vstr.27 = internal constant <{ i64, [66 x i8] }> <{ i64 65, [66 x i8] c"vela: cache: warning: could not create cache dir; disabling cache\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"vela: cache: warning: malformed index, starting fresh\00" }>
@.vstr.30 = internal constant <{ i64, [59 x i8] }> <{ i64 58, [59 x i8] c"vela: cache: warning: could not read index, starting fresh\00" }>
@.vstr.31 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"manifests=\00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c";deps=\00" }>
@.vstr.33 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"vela: cache: warning: could not read produced .ll for store\00" }>
@.vstr.34 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"vela: cache: warning: could not create cache shard dir\00" }>
@.vstr.35 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: cache: warning: could not write cache object\00" }>
@.vstr.36 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"vela: cache: warning: could not write cache .vlmeta sidecar\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"index.lock\00" }>
@.vstr.38 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"index.lock.d\00" }>
@CD_LOCK_MAX_RETRIES = constant i64 1024
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [61 x i8] }> <{ i64 60, [61 x i8] c"vela: cache: warning: could not ensure cache dir at finalize\00" }>
@.vstr.41 = internal constant <{ i64, [135 x i8] }> <{ i64 134, [135 x i8] c"vela: cache: error: index lock acquisition exhausted after retries; another writer may be wedged or a prior crash left a stale lockdir\00" }>
@.vstr.42 = internal constant <{ i64, [132 x i8] }> <{ i64 131, [132 x i8] c"vela: cache: error: aborting finalize to avoid clobbering concurrent writers; in-memory entries from this run will NOT be persisted\00" }>
@.vstr.43 = internal constant <{ i64, [74 x i8] }> <{ i64 73, [74 x i8] c"vela: cache: error: to recover, manually remove the stale lockdir: rmdir \00" }>
@.vstr.44 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"velac2-stage2\00" }>
@.vstr.45 = internal constant <{ i64, [99 x i8] }> <{ i64 98, [99 x i8] c"vela: cache: warning: could not reload on-disk index for merge; aborting finalize to avoid clobber\00" }>
@.vstr.46 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"vela: cache: warning: could not persist cache index\00" }>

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

declare i64 @__vela_i64_to_string(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @fs_unlink(i64)

declare i64 @fs_rmdir(i64)

declare i64 @fs_mkdir(i64, i64)

declare i64 @fs_getpid()

define i64 @CacheDriverState.__field_get_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %enabled = load i64, ptr %f.ptr, align 8
  ret i64 %enabled
}

define i64 @CacheDriverState.__field_set_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheDriverState.__field_get_cache_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %cache_dir = load i64, ptr %f.ptr, align 8
  ret i64 %cache_dir
}

define i64 @CacheDriverState.__field_set_cache_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheDriverState.__field_get_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %index = load i64, ptr %f.ptr, align 8
  ret i64 %index
}

define i64 @CacheDriverState.__field_set_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheDriverState.__field_get_index_loaded(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %index_loaded = load i64, ptr %f.ptr, align 8
  ret i64 %index_loaded
}

define i64 @CacheDriverState.__field_set_index_loaded(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheDriverState.__field_get_flags_hash_str(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %flags_hash_str = load i64, ptr %f.ptr, align 8
  ret i64 %flags_hash_str
}

define i64 @CacheDriverState.__field_set_flags_hash_str(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheDriverState.__field_get_manifests_hash_str(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %manifests_hash_str = load i64, ptr %f.ptr, align 8
  ret i64 %manifests_hash_str
}

define i64 @CacheDriverState.__field_set_manifests_hash_str(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CacheDriverState.__field_get_triple(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %triple = load i64, ptr %f.ptr, align 8
  ret i64 %triple
}

define i64 @CacheDriverState.__field_set_triple(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @cd_concat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @cd_concat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %c, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !6
  %call = call i64 @cd_concat(i64 %a1, i64 %b2), !dbg !11
  %c3 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @cd_concat(i64 %call, i64 %c3), !dbg !11
  ret i64 %call4, !dbg !11
}

define internal i64 @cd_lp(i64 %0) !dbg !12 {
entry:
  %s = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %s, align 8, !dbg !11
  %s1 = load i64, ptr %s, align 8, !dbg !16, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !16
  %n = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %n, align 8, !dbg !16
    #dbg_declare(ptr %n, !14, !DIExpression(), !17)
  %call2 = call i64 @__vela_i64_to_string(i64 %call), !dbg !18
  %s3 = load i64, ptr %s, align 8, !dbg !18, !tbaa !6
  %call4 = call i64 @cd_concat3(i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %s3), !dbg !18
  ret i64 %call4, !dbg !18
}

declare i64 @len(i64)

define internal i64 @cd_bool_str(i64 %0) !dbg !19 {
entry:
  %b = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %b, align 8, !dbg !18
  %b1 = load i64, ptr %b, align 8, !dbg !18, !tbaa !6
  %cond = trunc i64 %b1 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !21
}

define internal i64 @cd_index_path(i64 %0) !dbg !22 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %cache_dir, align 8, !dbg !21
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !23, !tbaa !6
  %call = call i64 @fs_path_join(i64 %cache_dir1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !23
  ret i64 %call, !dbg !23
}

define internal i64 @cd_objects_dir(i64 %0) !dbg !24 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %cache_dir, align 8, !dbg !23
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !25, !tbaa !6
  %call = call i64 @fs_path_join(i64 %cache_dir1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !25
  ret i64 %call, !dbg !25
}

define internal i64 @cd_shard_prefix(i64 %0) !dbg !26 {
entry:
  %digest = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %digest, align 8, !dbg !25
  %digest1 = load i64, ptr %digest, align 8, !dbg !25, !tbaa !6
  %call = call i64 @len(i64 %digest1), !dbg !25
  %lt = icmp slt i64 %call, 2, !dbg !25
  %lt.i64 = zext i1 %lt to i64, !dbg !25
  %cond = trunc i64 %lt.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %digest2 = load i64, ptr %digest, align 8, !dbg !28, !tbaa !6
  %call3 = call i64 @slice(i64 %digest2, i64 0, i64 2), !dbg !28
  ret i64 %call3, !dbg !28
}

declare i64 @slice(i64, i64, i64)

define internal i64 @cd_object_shard_dir(i64 %0, i64 %1) !dbg !29 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %cache_dir, align 8, !dbg !28
  %digest = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %digest, align 8, !dbg !28
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !30, !tbaa !6
  %call = call i64 @cd_objects_dir(i64 %cache_dir1), !dbg !30
  %digest2 = load i64, ptr %digest, align 8, !dbg !30, !tbaa !6
  %call3 = call i64 @cd_shard_prefix(i64 %digest2), !dbg !30
  %call4 = call i64 @fs_path_join(i64 %call, i64 %call3), !dbg !30
  ret i64 %call4, !dbg !30
}

define internal i64 @cd_object_rel(i64 %0) !dbg !31 {
entry:
  %digest = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %digest, align 8, !dbg !30
  %digest1 = load i64, ptr %digest, align 8, !dbg !34, !tbaa !6
  %call = call i64 @cd_shard_prefix(i64 %digest1), !dbg !34
  %shard = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %shard, align 8, !dbg !34
    #dbg_declare(ptr %shard, !33, !DIExpression(), !35)
  %digest2 = load i64, ptr %digest, align 8, !dbg !36, !tbaa !6
  %call3 = call i64 @cd_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %digest2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !36
  %call4 = call i64 @cd_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call, i64 %call3), !dbg !36
  ret i64 %call4, !dbg !36
}

define internal i64 @cd_meta_object_rel(i64 %0) !dbg !37 {
entry:
  %digest = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %digest, align 8, !dbg !36
  %digest1 = load i64, ptr %digest, align 8, !dbg !40, !tbaa !6
  %call = call i64 @cd_shard_prefix(i64 %digest1), !dbg !40
  %shard = alloca i64, align 8, !dbg !40
  store i64 %call, ptr %shard, align 8, !dbg !40
    #dbg_declare(ptr %shard, !39, !DIExpression(), !41)
  %digest2 = load i64, ptr %digest, align 8, !dbg !42, !tbaa !6
  %call3 = call i64 @cd_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %digest2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !42
  %call4 = call i64 @cd_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call, i64 %call3), !dbg !42
  ret i64 %call4, !dbg !42
}

define internal i64 @cd_object_path(i64 %0, i64 %1) !dbg !43 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %cache_dir, align 8, !dbg !42
  %digest = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %digest, align 8, !dbg !42
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !44, !tbaa !6
  %digest2 = load i64, ptr %digest, align 8, !dbg !44, !tbaa !6
  %call = call i64 @cd_object_rel(i64 %digest2), !dbg !44
  %call3 = call i64 @fs_path_join(i64 %cache_dir1, i64 %call), !dbg !44
  ret i64 %call3, !dbg !44
}

define internal i64 @cd_meta_object_path(i64 %0, i64 %1) !dbg !45 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %cache_dir, align 8, !dbg !44
  %digest = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %digest, align 8, !dbg !44
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !46, !tbaa !6
  %digest2 = load i64, ptr %digest, align 8, !dbg !46, !tbaa !6
  %call = call i64 @cd_meta_object_rel(i64 %digest2), !dbg !46
  %call3 = call i64 @fs_path_join(i64 %cache_dir1, i64 %call), !dbg !46
  ret i64 %call3, !dbg !46
}

define internal i64 @cd_derive_meta_abs_from_ll_abs(i64 %0) !dbg !47 {
entry:
  %ll_abs = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %ll_abs, align 8, !dbg !46
  %ll_abs1 = load i64, ptr %ll_abs, align 8, !dbg !51, !tbaa !6
  %call = call i64 @len(i64 %ll_abs1), !dbg !51
  %n = alloca i64, align 8, !dbg !51
  store i64 %call, ptr %n, align 8, !dbg !51
    #dbg_declare(ptr %n, !49, !DIExpression(), !52)
  %lt = icmp slt i64 %call, 3, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  %ll_abs2 = load i64, ptr %ll_abs, align 8, !dbg !53, !tbaa !6
  %call3 = call i64 @cd_concat(i64 %ll_abs2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !53
  ret i64 %call3, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %ll_abs4 = load i64, ptr %ll_abs, align 8, !dbg !54, !tbaa !6
  %sub = sub i64 %call, 3, !dbg !54
  %call5 = call i64 @slice(i64 %ll_abs4, i64 0, i64 %sub), !dbg !54
  %stem = alloca i64, align 8, !dbg !54
  store i64 %call5, ptr %stem, align 8, !dbg !54
    #dbg_declare(ptr %stem, !50, !DIExpression(), !55)
  %call6 = call i64 @cd_concat(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !56
  ret i64 %call6, !dbg !56
}

define internal i64 @cd_compose_flags_string(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7) !dbg !57 {
entry:
  %triple = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %triple, align 8, !dbg !56
  %typed_abi = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %typed_abi, align 8, !dbg !56
  %test_mode = alloca i64, align 8, !dbg !56
  store i64 %2, ptr %test_mode, align 8, !dbg !56
  %test_filter = alloca i64, align 8, !dbg !56
  store i64 %3, ptr %test_filter, align 8, !dbg !56
  %enable_hir = alloca i64, align 8, !dbg !56
  store i64 %4, ptr %enable_hir, align 8, !dbg !56
  %enable_mir = alloca i64, align 8, !dbg !56
  store i64 %5, ptr %enable_mir, align 8, !dbg !56
  %no_mir = alloca i64, align 8, !dbg !56
  store i64 %6, ptr %no_mir, align 8, !dbg !56
  %p050_nonfatal = alloca i64, align 8, !dbg !56
  store i64 %7, ptr %p050_nonfatal, align 8, !dbg !56
  %s = alloca i64, align 8, !dbg !60
  %call = call i64 @cd_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 0), !dbg !60
  store i64 %call, ptr %s, align 8, !dbg !60, !tbaa !6
    #dbg_declare(ptr %s, !59, !DIExpression(), !61)
  %s1 = load i64, ptr %s, align 8, !dbg !62, !tbaa !6
  %triple2 = load i64, ptr %triple, align 8, !dbg !62, !tbaa !6
  %call3 = call i64 @cd_concat3(i64 %s1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %triple2), !dbg !62
  store i64 %call3, ptr %s, align 8, !dbg !62, !tbaa !6
  %s4 = load i64, ptr %s, align 8, !dbg !63, !tbaa !6
  %typed_abi5 = load i64, ptr %typed_abi, align 8, !dbg !63, !tbaa !6
  %call6 = call i64 @cd_bool_str(i64 %typed_abi5), !dbg !63
  %call7 = call i64 @cd_concat3(i64 %s4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call6), !dbg !63
  store i64 %call7, ptr %s, align 8, !dbg !63, !tbaa !6
  %s8 = load i64, ptr %s, align 8, !dbg !64, !tbaa !6
  %test_mode9 = load i64, ptr %test_mode, align 8, !dbg !64, !tbaa !6
  %call10 = call i64 @cd_bool_str(i64 %test_mode9), !dbg !64
  %call11 = call i64 @cd_concat3(i64 %s8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call10), !dbg !64
  store i64 %call11, ptr %s, align 8, !dbg !64, !tbaa !6
  %s12 = load i64, ptr %s, align 8, !dbg !65, !tbaa !6
  %test_filter13 = load i64, ptr %test_filter, align 8, !dbg !65, !tbaa !6
  %call14 = call i64 @cd_concat3(i64 %s12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %test_filter13), !dbg !65
  store i64 %call14, ptr %s, align 8, !dbg !65, !tbaa !6
  %s15 = load i64, ptr %s, align 8, !dbg !66, !tbaa !6
  %enable_hir16 = load i64, ptr %enable_hir, align 8, !dbg !66, !tbaa !6
  %call17 = call i64 @cd_bool_str(i64 %enable_hir16), !dbg !66
  %call18 = call i64 @cd_concat3(i64 %s15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call17), !dbg !66
  store i64 %call18, ptr %s, align 8, !dbg !66, !tbaa !6
  %s19 = load i64, ptr %s, align 8, !dbg !67, !tbaa !6
  %enable_mir20 = load i64, ptr %enable_mir, align 8, !dbg !67, !tbaa !6
  %call21 = call i64 @cd_bool_str(i64 %enable_mir20), !dbg !67
  %call22 = call i64 @cd_concat3(i64 %s19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %call21), !dbg !67
  store i64 %call22, ptr %s, align 8, !dbg !67, !tbaa !6
  %s23 = load i64, ptr %s, align 8, !dbg !68, !tbaa !6
  %no_mir24 = load i64, ptr %no_mir, align 8, !dbg !68, !tbaa !6
  %call25 = call i64 @cd_bool_str(i64 %no_mir24), !dbg !68
  %call26 = call i64 @cd_concat3(i64 %s23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call25), !dbg !68
  store i64 %call26, ptr %s, align 8, !dbg !68, !tbaa !6
  %s27 = load i64, ptr %s, align 8, !dbg !69, !tbaa !6
  %p050_nonfatal28 = load i64, ptr %p050_nonfatal, align 8, !dbg !69, !tbaa !6
  %call29 = call i64 @cd_bool_str(i64 %p050_nonfatal28), !dbg !69
  %call30 = call i64 @cd_concat3(i64 %s27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call29), !dbg !69
  store i64 %call30, ptr %s, align 8, !dbg !69, !tbaa !6
  %s31 = load i64, ptr %s, align 8, !dbg !70, !tbaa !6
  ret i64 %s31, !dbg !70
}

define internal i64 @cd_hash_string(i64 %0) !dbg !71 {
entry:
  %s = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %s, align 8, !dbg !70
  %s1 = load i64, ptr %s, align 8, !dbg !72, !tbaa !6
  %call = call i64 @hash_util_fnv1a64(i64 %s1), !dbg !72
  %call2 = call i64 @hash_util_i64_to_hex16(i64 %call), !dbg !72
  ret i64 %call2, !dbg !72
}

declare i64 @hash_util_i64_to_hex16(i64)

declare i64 @hash_util_fnv1a64(i64)

define internal i64 @cd_str_lt(i64 %0, i64 %1) !dbg !73 {
entry:
  %a = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %a, align 8, !dbg !72
  %b = alloca i64, align 8, !dbg !72
  store i64 %1, ptr %b, align 8, !dbg !72
  %i = alloca i64, align 8, !dbg !81
  store i64 0, ptr %i, align 8, !dbg !81, !tbaa !6
    #dbg_declare(ptr %i, !75, !DIExpression(), !82)
  %a1 = load i64, ptr %a, align 8, !dbg !83, !tbaa !6
  %call = call i64 @len(i64 %a1), !dbg !83
  %la = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %la, align 8, !dbg !83
    #dbg_declare(ptr %la, !76, !DIExpression(), !84)
  %b2 = load i64, ptr %b, align 8, !dbg !85, !tbaa !6
  %call3 = call i64 @len(i64 %b2), !dbg !85
  %lb = alloca i64, align 8, !dbg !85
  store i64 %call3, ptr %lb, align 8, !dbg !85
    #dbg_declare(ptr %lb, !77, !DIExpression(), !86)
  %lim = alloca i64, align 8, !dbg !87
  store i64 %call, ptr %lim, align 8, !dbg !87, !tbaa !6
    #dbg_declare(ptr %lim, !78, !DIExpression(), !88)
  %lim4 = load i64, ptr %lim, align 8, !dbg !87, !tbaa !6
  %lt = icmp slt i64 %call3, %lim4, !dbg !87
  %lt.i64 = zext i1 %lt to i64, !dbg !87
  %cond = trunc i64 %lt.i64 to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  store i64 %call3, ptr %lim, align 8, !dbg !89, !tbaa !6
  br label %merge, !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call3, %then ], [ 0, %else ], !dbg !89
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %merge24, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !90, !tbaa !6
  %lim6 = load i64, ptr %lim, align 8, !dbg !90, !tbaa !6
  %lt7 = icmp slt i64 %i5, %lim6, !dbg !90
  %lt.i648 = zext i1 %lt7 to i64, !dbg !90
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !90
  br i1 %cond9, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %a10 = load i64, ptr %a, align 8, !dbg !91, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !91, !tbaa !6
  %chr = call i64 @byte_at(i64 %a10, i64 %i11), !dbg !91
  %ca = alloca i64, align 8, !dbg !91
  store i64 %chr, ptr %ca, align 8, !dbg !91
    #dbg_declare(ptr %ca, !79, !DIExpression(), !92)
  %b12 = load i64, ptr %b, align 8, !dbg !93, !tbaa !6
  %i13 = load i64, ptr %i, align 8, !dbg !93, !tbaa !6
  %chr14 = call i64 @byte_at(i64 %b12, i64 %i13), !dbg !93
  %cb = alloca i64, align 8, !dbg !93
  store i64 %chr14, ptr %cb, align 8, !dbg !93
    #dbg_declare(ptr %cb, !80, !DIExpression(), !94)
  %lt15 = icmp slt i64 %chr, %chr14, !dbg !93
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !93
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !93
  br i1 %cond17, label %then18, label %else19, !dbg !93

while.end:                                        ; preds = %while.cond
  %lt26 = icmp slt i64 %call, %call3, !dbg !95
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !95
  ret i64 %lt.i6427, !dbg !95

then18:                                           ; preds = %while.body
  ret i64 1, !dbg !96

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !96

merge20:                                          ; preds = %else19
  %gt = icmp sgt i64 %chr, %chr14, !dbg !96
  %gt.i64 = zext i1 %gt to i64, !dbg !96
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !96
  br i1 %cond21, label %then22, label %else23, !dbg !96

then22:                                           ; preds = %merge20
  ret i64 0, !dbg !97

else23:                                           ; preds = %merge20
  br label %merge24, !dbg !97

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !98, !tbaa !6
  %add = add i64 %i25, 1, !dbg !98
  store i64 %add, ptr %i, align 8, !dbg !98, !tbaa !6
  br label %while.cond, !dbg !98
}

declare i64 @byte_at(i64, i64)

define internal i64 @cd_dep_canonical_name(i64 %0) !dbg !99 {
entry:
  %path = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %path, align 8, !dbg !95
  %path1 = load i64, ptr %path, align 8, !dbg !104, !tbaa !6
  %call = call i64 @fs_path_basename(i64 %path1), !dbg !104
  %base = alloca i64, align 8, !dbg !104
  store i64 %call, ptr %base, align 8, !dbg !104
    #dbg_declare(ptr %base, !101, !DIExpression(), !105)
  %call2 = call i64 @len(i64 %call), !dbg !106
  %n = alloca i64, align 8, !dbg !106
  store i64 %call2, ptr %n, align 8, !dbg !106
    #dbg_declare(ptr %n, !102, !DIExpression(), !107)
  %gt = icmp sgt i64 %call2, 7, !dbg !106
  %gt.i64 = zext i1 %gt to i64, !dbg !106
  %cond = trunc i64 %gt.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  %sub = sub i64 %call2, 7, !dbg !108
  %call3 = call i64 @slice(i64 %call, i64 %sub, i64 %call2), !dbg !108
  %tail = alloca i64, align 8, !dbg !108
  store i64 %call3, ptr %tail, align 8, !dbg !108
    #dbg_declare(ptr %tail, !103, !DIExpression(), !109)
  %streq = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !108
  %cond4 = trunc i64 %streq to i1, !dbg !108
  br i1 %cond4, label %then5, label %else6, !dbg !108

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !110
  ret i64 %call, !dbg !111

then5:                                            ; preds = %then
  %sub8 = sub i64 %call2, 7, !dbg !110
  %call9 = call i64 @slice(i64 %call, i64 0, i64 %sub8), !dbg !110
  ret i64 %call9, !dbg !110

else6:                                            ; preds = %then
  br label %merge7, !dbg !110

merge7:                                           ; preds = %else6
  br label %merge, !dbg !110
}

declare i64 @str_eq(i64, i64)

define internal i64 @cd_sort_indices_by_name(i64 %0) !dbg !112 {
entry:
  %names = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %names, align 8, !dbg !111
  %names1 = load i64, ptr %names, align 8, !dbg !126, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %names1), !dbg !126
  %n = alloca i64, align 8, !dbg !126
  store i64 %tlen, ptr %n, align 8, !dbg !126
    #dbg_declare(ptr %n, !114, !DIExpression(), !127)
  %taken = alloca i64, align 8, !dbg !128
  %call = call i64 @List.new(), !dbg !128
  store i64 %call, ptr %taken, align 8, !dbg !128, !tbaa !6
    #dbg_declare(ptr %taken, !115, !DIExpression(), !129)
  %ti = alloca i64, align 8, !dbg !130
  store i64 0, ptr %ti, align 8, !dbg !130, !tbaa !6
    #dbg_declare(ptr %ti, !116, !DIExpression(), !131)
  br label %while.cond, !dbg !132

while.cond:                                       ; preds = %while.body, %entry
  %ti2 = load i64, ptr %ti, align 8, !dbg !132, !tbaa !6
  %lt = icmp slt i64 %ti2, %tlen, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond, label %while.body, label %while.end, !dbg !132

while.body:                                       ; preds = %while.cond
  %taken3 = load i64, ptr %taken, align 8, !dbg !132, !tbaa !6
  %call4 = call i64 @List.push(i64 %taken3, i64 0), !dbg !132
  %ti5 = load i64, ptr %ti, align 8, !dbg !133, !tbaa !6
  %add = add i64 %ti5, 1, !dbg !133
  store i64 %add, ptr %ti, align 8, !dbg !133, !tbaa !6
  br label %while.cond, !dbg !133

while.end:                                        ; preds = %while.cond
  %order = alloca i64, align 8, !dbg !134
  %call6 = call i64 @List.new(), !dbg !134
  store i64 %call6, ptr %order, align 8, !dbg !134, !tbaa !6
    #dbg_declare(ptr %order, !117, !DIExpression(), !135)
  %emitted = alloca i64, align 8, !dbg !136
  store i64 0, ptr %emitted, align 8, !dbg !136, !tbaa !6
    #dbg_declare(ptr %emitted, !118, !DIExpression(), !137)
  br label %while.cond7, !dbg !138

while.cond7:                                      ; preds = %while.end61, %while.end
  %emitted10 = load i64, ptr %emitted, align 8, !dbg !138, !tbaa !6
  %lt11 = icmp slt i64 %emitted10, %tlen, !dbg !138
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !138
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !138
  br i1 %cond13, label %while.body8, label %while.end9, !dbg !138

while.body8:                                      ; preds = %while.cond7
  %min_idx = alloca i64, align 8, !dbg !139
  store i64 -1, ptr %min_idx, align 8, !dbg !139, !tbaa !6
    #dbg_declare(ptr %min_idx, !119, !DIExpression(), !140)
  %k = alloca i64, align 8, !dbg !141
  store i64 0, ptr %k, align 8, !dbg !141, !tbaa !6
    #dbg_declare(ptr %k, !120, !DIExpression(), !142)
  br label %while.cond14, !dbg !143

while.end9:                                       ; preds = %while.cond7
  %order87 = load i64, ptr %order, align 8, !dbg !144, !tbaa !6
  ret i64 %order87, !dbg !144

while.cond14:                                     ; preds = %merge, %while.body8
  %k17 = load i64, ptr %k, align 8, !dbg !143, !tbaa !6
  %lt18 = icmp slt i64 %k17, %tlen, !dbg !143
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !143
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !143
  br i1 %cond20, label %while.body15, label %while.end16, !dbg !143

while.body15:                                     ; preds = %while.cond14
  %taken21 = load i64, ptr %taken, align 8, !dbg !145, !tbaa !6
  %k22 = load i64, ptr %k, align 8, !dbg !145, !tbaa !6
  %idx = call i64 @List.__index(i64 %taken21, i64 %k22), !dbg !145
  %t = alloca i64, align 8, !dbg !145
  store i64 %idx, ptr %t, align 8, !dbg !145
    #dbg_declare(ptr %t, !121, !DIExpression(), !146)
  %eq = icmp eq i64 %idx, 0, !dbg !145
  %eq.i64 = zext i1 %eq to i64, !dbg !145
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !145
  br i1 %cond23, label %then, label %else, !dbg !145

while.end16:                                      ; preds = %while.cond14
  %min_idx47 = load i64, ptr %min_idx, align 8, !dbg !147, !tbaa !6
  %lt48 = icmp slt i64 %min_idx47, 0, !dbg !147
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !147
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !147
  br i1 %cond50, label %then51, label %else52, !dbg !147

then:                                             ; preds = %while.body15
  %min_idx24 = load i64, ptr %min_idx, align 8, !dbg !145, !tbaa !6
  %lt25 = icmp slt i64 %min_idx24, 0, !dbg !145
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !145
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !145
  br i1 %cond27, label %then28, label %else29, !dbg !145

else:                                             ; preds = %while.body15
  br label %merge, !dbg !148

merge:                                            ; preds = %else, %merge30
  %ifval44 = phi i64 [ %ifval43, %merge30 ], [ 0, %else ], !dbg !148
  %k45 = load i64, ptr %k, align 8, !dbg !147, !tbaa !6
  %add46 = add i64 %k45, 1, !dbg !147
  store i64 %add46, ptr %k, align 8, !dbg !147, !tbaa !6
  br label %while.cond14, !dbg !147

then28:                                           ; preds = %then
  %k31 = load i64, ptr %k, align 8, !dbg !149, !tbaa !6
  store i64 %k31, ptr %min_idx, align 8, !dbg !149, !tbaa !6
  br label %merge30, !dbg !149

else29:                                           ; preds = %then
  %names32 = load i64, ptr %names, align 8, !dbg !150, !tbaa !6
  %k33 = load i64, ptr %k, align 8, !dbg !150, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %names32, i64 %k33), !dbg !150
  %a = alloca i64, align 8, !dbg !150
  store i64 %tget, ptr %a, align 8, !dbg !150
    #dbg_declare(ptr %a, !122, !DIExpression(), !151)
  %names34 = load i64, ptr %names, align 8, !dbg !152, !tbaa !6
  %min_idx35 = load i64, ptr %min_idx, align 8, !dbg !152, !tbaa !6
  %tget36 = call i64 @__typed_list_get_8(i64 %names34, i64 %min_idx35), !dbg !152
  %b = alloca i64, align 8, !dbg !152
  store i64 %tget36, ptr %b, align 8, !dbg !152
    #dbg_declare(ptr %b, !123, !DIExpression(), !153)
  %call37 = call i64 @cd_str_lt(i64 %tget, i64 %tget36), !dbg !152
  %cond38 = trunc i64 %call37 to i1, !dbg !152
  br i1 %cond38, label %then39, label %else40, !dbg !152

merge30:                                          ; preds = %merge41, %then28
  %ifval43 = phi i64 [ %k31, %then28 ], [ %ifval, %merge41 ], !dbg !148
  br label %merge, !dbg !148

then39:                                           ; preds = %else29
  %k42 = load i64, ptr %k, align 8, !dbg !148, !tbaa !6
  store i64 %k42, ptr %min_idx, align 8, !dbg !148, !tbaa !6
  br label %merge41, !dbg !148

else40:                                           ; preds = %else29
  br label %merge41, !dbg !148

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ %k42, %then39 ], [ 0, %else40 ], !dbg !148
  br label %merge30, !dbg !148

then51:                                           ; preds = %while.end16
  %order54 = load i64, ptr %order, align 8, !dbg !154, !tbaa !6
  ret i64 %order54, !dbg !154

else52:                                           ; preds = %while.end16
  br label %merge53, !dbg !154

merge53:                                          ; preds = %else52
  %order55 = load i64, ptr %order, align 8, !dbg !154, !tbaa !6
  %min_idx56 = load i64, ptr %min_idx, align 8, !dbg !154, !tbaa !6
  %call57 = call i64 @List.push(i64 %order55, i64 %min_idx56), !dbg !154
  %new_taken = alloca i64, align 8, !dbg !155
  %call58 = call i64 @List.new(), !dbg !155
  store i64 %call58, ptr %new_taken, align 8, !dbg !155, !tbaa !6
    #dbg_declare(ptr %new_taken, !124, !DIExpression(), !156)
  %u = alloca i64, align 8, !dbg !157
  store i64 0, ptr %u, align 8, !dbg !157, !tbaa !6
    #dbg_declare(ptr %u, !125, !DIExpression(), !158)
  br label %while.cond59, !dbg !159

while.cond59:                                     ; preds = %merge73, %merge53
  %u62 = load i64, ptr %u, align 8, !dbg !159, !tbaa !6
  %lt63 = icmp slt i64 %u62, %tlen, !dbg !159
  %lt.i6464 = zext i1 %lt63 to i64, !dbg !159
  %cond65 = trunc i64 %lt.i6464 to i1, !dbg !159
  br i1 %cond65, label %while.body60, label %while.end61, !dbg !159

while.body60:                                     ; preds = %while.cond59
  %u66 = load i64, ptr %u, align 8, !dbg !159, !tbaa !6
  %min_idx67 = load i64, ptr %min_idx, align 8, !dbg !159, !tbaa !6
  %eq68 = icmp eq i64 %u66, %min_idx67, !dbg !159
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !159
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !159
  br i1 %cond70, label %then71, label %else72, !dbg !159

while.end61:                                      ; preds = %while.cond59
  %new_taken84 = load i64, ptr %new_taken, align 8, !dbg !160, !tbaa !6
  store i64 %new_taken84, ptr %taken, align 8, !dbg !160, !tbaa !6
  %emitted85 = load i64, ptr %emitted, align 8, !dbg !161, !tbaa !6
  %add86 = add i64 %emitted85, 1, !dbg !161
  store i64 %add86, ptr %emitted, align 8, !dbg !161, !tbaa !6
  br label %while.cond7, !dbg !161

then71:                                           ; preds = %while.body60
  %new_taken74 = load i64, ptr %new_taken, align 8, !dbg !159, !tbaa !6
  %call75 = call i64 @List.push(i64 %new_taken74, i64 1), !dbg !159
  br label %merge73, !dbg !159

else72:                                           ; preds = %while.body60
  %new_taken76 = load i64, ptr %new_taken, align 8, !dbg !159, !tbaa !6
  %taken77 = load i64, ptr %taken, align 8, !dbg !159, !tbaa !6
  %u78 = load i64, ptr %u, align 8, !dbg !159, !tbaa !6
  %idx79 = call i64 @List.__index(i64 %taken77, i64 %u78), !dbg !159
  %call80 = call i64 @List.push(i64 %new_taken76, i64 %idx79), !dbg !159
  br label %merge73, !dbg !159

merge73:                                          ; preds = %else72, %then71
  %ifval81 = phi i64 [ %call75, %then71 ], [ %call80, %else72 ], !dbg !159
  %u82 = load i64, ptr %u, align 8, !dbg !162, !tbaa !6
  %add83 = add i64 %u82, 1, !dbg !162
  store i64 %add83, ptr %u, align 8, !dbg !162, !tbaa !6
  br label %while.cond59, !dbg !162
}

declare i64 @__typed_list_len(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @cd_compose_deps_hash(i64 %0, i64 %1) !dbg !163 {
entry:
  %dep_meta_paths = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %dep_meta_paths, align 8, !dbg !144
  %dep_meta_contents = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %dep_meta_contents, align 8, !dbg !144
  %dep_meta_paths1 = load i64, ptr %dep_meta_paths, align 8, !dbg !177, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %dep_meta_paths1), !dbg !177
  %n = alloca i64, align 8, !dbg !177
  store i64 %tlen, ptr %n, align 8, !dbg !177
    #dbg_declare(ptr %n, !165, !DIExpression(), !178)
  %dep_meta_contents2 = load i64, ptr %dep_meta_contents, align 8, !dbg !177, !tbaa !6
  %tlen3 = call i64 @__typed_list_len(i64 %dep_meta_contents2), !dbg !177
  %ne = icmp ne i64 %tlen3, %tlen, !dbg !177
  %ne.i64 = zext i1 %ne to i64, !dbg !177
  %cond = trunc i64 %ne.i64 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %entry
  %call = call i64 @cd_hash_string(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !179
  ret i64 %call, !dbg !179

else:                                             ; preds = %entry
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  %names = alloca i64, align 8, !dbg !180
  %call4 = call i64 @List.new(), !dbg !180
  store i64 %call4, ptr %names, align 8, !dbg !180, !tbaa !6
    #dbg_declare(ptr %names, !166, !DIExpression(), !181)
  %chashes = alloca i64, align 8, !dbg !182
  %call5 = call i64 @List.new(), !dbg !182
  store i64 %call5, ptr %chashes, align 8, !dbg !182, !tbaa !6
    #dbg_declare(ptr %chashes, !167, !DIExpression(), !183)
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184, !tbaa !6
    #dbg_declare(ptr %i, !168, !DIExpression(), !185)
  br label %while.cond, !dbg !186

while.cond:                                       ; preds = %while.body, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !186, !tbaa !6
  %lt = icmp slt i64 %i6, %tlen, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond7, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %dep_meta_paths8 = load i64, ptr %dep_meta_paths, align 8, !dbg !187, !tbaa !6
  %i9 = load i64, ptr %i, align 8, !dbg !187, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %dep_meta_paths8, i64 %i9), !dbg !187
  %p = alloca i64, align 8, !dbg !187
  store i64 %tget, ptr %p, align 8, !dbg !187
    #dbg_declare(ptr %p, !169, !DIExpression(), !188)
  %dep_meta_contents10 = load i64, ptr %dep_meta_contents, align 8, !dbg !189, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !189, !tbaa !6
  %tget12 = call i64 @__typed_list_get_8(i64 %dep_meta_contents10, i64 %i11), !dbg !189
  %c = alloca i64, align 8, !dbg !189
  store i64 %tget12, ptr %c, align 8, !dbg !189
    #dbg_declare(ptr %c, !170, !DIExpression(), !190)
  %names13 = load i64, ptr %names, align 8, !dbg !189, !tbaa !6
  %call14 = call i64 @cd_dep_canonical_name(i64 %tget), !dbg !189
  %call15 = call i64 @List.push(i64 %names13, i64 %call14), !dbg !189
  %chashes16 = load i64, ptr %chashes, align 8, !dbg !189, !tbaa !6
  %call17 = call i64 @cd_hash_string(i64 %tget12), !dbg !189
  %call18 = call i64 @List.push(i64 %chashes16, i64 %call17), !dbg !189
  %i19 = load i64, ptr %i, align 8, !dbg !191, !tbaa !6
  %add = add i64 %i19, 1, !dbg !191
  store i64 %add, ptr %i, align 8, !dbg !191, !tbaa !6
  br label %while.cond, !dbg !191

while.end:                                        ; preds = %while.cond
  %names20 = load i64, ptr %names, align 8, !dbg !192, !tbaa !6
  %ref = load ptr, ptr %names, align 8, !dbg !192, !tbaa !193
  %call21 = call i64 @cd_sort_indices_by_name(ptr %ref), !dbg !192
  %order = alloca i64, align 8, !dbg !192
  store i64 %call21, ptr %order, align 8, !dbg !192
    #dbg_declare(ptr %order, !171, !DIExpression(), !195)
  %blob = alloca i64, align 8, !dbg !196
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %blob, align 8, !dbg !196, !tbaa !6
    #dbg_declare(ptr %blob, !172, !DIExpression(), !197)
  %k = alloca i64, align 8, !dbg !198
  store i64 0, ptr %k, align 8, !dbg !198, !tbaa !6
    #dbg_declare(ptr %k, !173, !DIExpression(), !199)
  br label %while.cond22, !dbg !200

while.cond22:                                     ; preds = %while.body23, %while.end
  %k25 = load i64, ptr %k, align 8, !dbg !200, !tbaa !6
  %lt26 = icmp slt i64 %k25, %tlen, !dbg !200
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !200
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !200
  br i1 %cond28, label %while.body23, label %while.end24, !dbg !200

while.body23:                                     ; preds = %while.cond22
  %k29 = load i64, ptr %k, align 8, !dbg !201, !tbaa !6
  %idx = call i64 @List.__index(i64 %call21, i64 %k29), !dbg !201
  %idx30 = alloca i64, align 8, !dbg !201
  store i64 %idx, ptr %idx30, align 8, !dbg !201
    #dbg_declare(ptr %idx30, !174, !DIExpression(), !202)
  %names31 = load i64, ptr %names, align 8, !dbg !203, !tbaa !6
  %idx32 = call i64 @List.__index(i64 %names31, i64 %idx), !dbg !203
  %nm = alloca i64, align 8, !dbg !203
  store i64 %idx32, ptr %nm, align 8, !dbg !203
    #dbg_declare(ptr %nm, !175, !DIExpression(), !204)
  %chashes33 = load i64, ptr %chashes, align 8, !dbg !205, !tbaa !6
  %idx34 = call i64 @List.__index(i64 %chashes33, i64 %idx), !dbg !205
  %ch = alloca i64, align 8, !dbg !205
  store i64 %idx34, ptr %ch, align 8, !dbg !205
    #dbg_declare(ptr %ch, !176, !DIExpression(), !206)
  %blob35 = load i64, ptr %blob, align 8, !dbg !207, !tbaa !6
  %call36 = call i64 @cd_lp(i64 %idx32), !dbg !207
  %call37 = call i64 @cd_concat(i64 %blob35, i64 %call36), !dbg !207
  store i64 %call37, ptr %blob, align 8, !dbg !207, !tbaa !6
  %blob38 = load i64, ptr %blob, align 8, !dbg !208, !tbaa !6
  %call39 = call i64 @cd_lp(i64 %idx34), !dbg !208
  %call40 = call i64 @cd_concat(i64 %blob38, i64 %call39), !dbg !208
  store i64 %call40, ptr %blob, align 8, !dbg !208, !tbaa !6
  %k41 = load i64, ptr %k, align 8, !dbg !209, !tbaa !6
  %add42 = add i64 %k41, 1, !dbg !209
  store i64 %add42, ptr %k, align 8, !dbg !209, !tbaa !6
  br label %while.cond22, !dbg !209

while.end24:                                      ; preds = %while.cond22
  %blob43 = load i64, ptr %blob, align 8, !dbg !210, !tbaa !6
  %call44 = call i64 @cd_hash_string(i64 %blob43), !dbg !210
  ret i64 %call44, !dbg !210
}

define internal i64 @cd_compose_manifests_hash(i64 %0, i64 %1, i64 %2) !dbg !211 {
entry:
  %struct_manifest = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %struct_manifest, align 8, !dbg !210
  %func_manifest = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %func_manifest, align 8, !dbg !210
  %enum_manifest = alloca i64, align 8, !dbg !210
  store i64 %2, ptr %enum_manifest, align 8, !dbg !210
  %blob = alloca i64, align 8, !dbg !214
  %struct_manifest1 = load i64, ptr %struct_manifest, align 8, !dbg !214, !tbaa !6
  %call = call i64 @cd_lp(i64 %struct_manifest1), !dbg !214
  store i64 %call, ptr %blob, align 8, !dbg !214, !tbaa !6
    #dbg_declare(ptr %blob, !213, !DIExpression(), !215)
  %blob2 = load i64, ptr %blob, align 8, !dbg !216, !tbaa !6
  %func_manifest3 = load i64, ptr %func_manifest, align 8, !dbg !216, !tbaa !6
  %call4 = call i64 @cd_lp(i64 %func_manifest3), !dbg !216
  %call5 = call i64 @cd_concat(i64 %blob2, i64 %call4), !dbg !216
  store i64 %call5, ptr %blob, align 8, !dbg !216, !tbaa !6
  %blob6 = load i64, ptr %blob, align 8, !dbg !217, !tbaa !6
  %enum_manifest7 = load i64, ptr %enum_manifest, align 8, !dbg !217, !tbaa !6
  %call8 = call i64 @cd_lp(i64 %enum_manifest7), !dbg !217
  %call9 = call i64 @cd_concat(i64 %blob6, i64 %call8), !dbg !217
  store i64 %call9, ptr %blob, align 8, !dbg !217, !tbaa !6
  %blob10 = load i64, ptr %blob, align 8, !dbg !218, !tbaa !6
  %call11 = call i64 @cd_hash_string(i64 %blob10), !dbg !218
  ret i64 %call11, !dbg !218
}

define i64 @cache_driver_init(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10, i64 %11) !dbg !219 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %cache_dir, align 8, !dbg !218
  %triple = alloca i64, align 8, !dbg !218
  store i64 %1, ptr %triple, align 8, !dbg !218
  %typed_abi = alloca i64, align 8, !dbg !218
  store i64 %2, ptr %typed_abi, align 8, !dbg !218
  %test_mode = alloca i64, align 8, !dbg !218
  store i64 %3, ptr %test_mode, align 8, !dbg !218
  %test_filter = alloca i64, align 8, !dbg !218
  store i64 %4, ptr %test_filter, align 8, !dbg !218
  %enable_hir = alloca i64, align 8, !dbg !218
  store i64 %5, ptr %enable_hir, align 8, !dbg !218
  %enable_mir = alloca i64, align 8, !dbg !218
  store i64 %6, ptr %enable_mir, align 8, !dbg !218
  %no_mir = alloca i64, align 8, !dbg !218
  store i64 %7, ptr %no_mir, align 8, !dbg !218
  %p050_nonfatal = alloca i64, align 8, !dbg !218
  store i64 %8, ptr %p050_nonfatal, align 8, !dbg !218
  %struct_manifest = alloca i64, align 8, !dbg !218
  store i64 %9, ptr %struct_manifest, align 8, !dbg !218
  %func_manifest = alloca i64, align 8, !dbg !218
  store i64 %10, ptr %func_manifest, align 8, !dbg !218
  %enum_manifest = alloca i64, align 8, !dbg !218
  store i64 %11, ptr %enum_manifest, align 8, !dbg !218
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !232, !tbaa !6
  %call = call i64 @len(i64 %cache_dir1), !dbg !232
  %gt = icmp sgt i64 %call, 0, !dbg !232
  %gt.i64 = zext i1 %gt to i64, !dbg !232
  %enabled = alloca i64, align 8, !dbg !232
  store i64 %gt.i64, ptr %enabled, align 8, !dbg !232
    #dbg_declare(ptr %enabled, !221, !DIExpression(), !233)
  %triple2 = load i64, ptr %triple, align 8, !dbg !234, !tbaa !6
  %typed_abi3 = load i64, ptr %typed_abi, align 8, !dbg !234, !tbaa !6
  %test_mode4 = load i64, ptr %test_mode, align 8, !dbg !234, !tbaa !6
  %test_filter5 = load i64, ptr %test_filter, align 8, !dbg !234, !tbaa !6
  %enable_hir6 = load i64, ptr %enable_hir, align 8, !dbg !234, !tbaa !6
  %enable_mir7 = load i64, ptr %enable_mir, align 8, !dbg !234, !tbaa !6
  %no_mir8 = load i64, ptr %no_mir, align 8, !dbg !234, !tbaa !6
  %p050_nonfatal9 = load i64, ptr %p050_nonfatal, align 8, !dbg !234, !tbaa !6
  %call10 = call i64 @cd_compose_flags_string(i64 %triple2, i64 %typed_abi3, i64 %test_mode4, i64 %test_filter5, i64 %enable_hir6, i64 %enable_mir7, i64 %no_mir8, i64 %p050_nonfatal9), !dbg !234
  %flags_str = alloca i64, align 8, !dbg !234
  store i64 %call10, ptr %flags_str, align 8, !dbg !234
    #dbg_declare(ptr %flags_str, !222, !DIExpression(), !235)
  %call11 = call i64 @cd_hash_string(i64 %call10), !dbg !236
  %flags_hash = alloca i64, align 8, !dbg !236
  store i64 %call11, ptr %flags_hash, align 8, !dbg !236
    #dbg_declare(ptr %flags_hash, !223, !DIExpression(), !237)
  %struct_manifest12 = load i64, ptr %struct_manifest, align 8, !dbg !238, !tbaa !6
  %func_manifest13 = load i64, ptr %func_manifest, align 8, !dbg !238, !tbaa !6
  %enum_manifest14 = load i64, ptr %enum_manifest, align 8, !dbg !238, !tbaa !6
  %call15 = call i64 @cd_compose_manifests_hash(i64 %struct_manifest12, i64 %func_manifest13, i64 %enum_manifest14), !dbg !238
  %manifests_hash = alloca i64, align 8, !dbg !238
  store i64 %call15, ptr %manifests_hash, align 8, !dbg !238
    #dbg_declare(ptr %manifests_hash, !224, !DIExpression(), !239)
  %idx = alloca i64, align 8, !dbg !240
  %triple16 = load i64, ptr %triple, align 8, !dbg !240, !tbaa !6
  %call17 = call i64 @cache_index_default(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %triple16), !dbg !240
  store i64 %call17, ptr %idx, align 8, !dbg !240, !tbaa !6
    #dbg_declare(ptr %idx, !225, !DIExpression(), !241)
  %loaded = alloca i64, align 8, !dbg !242
  store i64 0, ptr %loaded, align 8, !dbg !242, !tbaa !6
    #dbg_declare(ptr %loaded, !226, !DIExpression(), !243)
  %cond = trunc i64 %gt.i64 to i1, !dbg !242
  br i1 %cond, label %then, label %else, !dbg !242

then:                                             ; preds = %entry
  %cache_dir18 = load i64, ptr %cache_dir, align 8, !dbg !244, !tbaa !6
  %call19 = call i64 @fs_make_dir_p(i64 %cache_dir18, i64 493), !dbg !244
  %mk = alloca i64, align 8, !dbg !244
  store i64 %call19, ptr %mk, align 8, !dbg !244
    #dbg_declare(ptr %mk, !227, !DIExpression(), !245)
  %call20 = call i64 @fs_write_ok(i64 %call19), !dbg !244
  %not.cmp = icmp eq i64 %call20, 0, !dbg !244
  %not = zext i1 %not.cmp to i64, !dbg !244
  %cond21 = trunc i64 %not to i1, !dbg !244
  br i1 %cond21, label %then22, label %else23, !dbg !244

else:                                             ; preds = %entry
  br label %merge, !dbg !246

merge:                                            ; preds = %else, %merge41
  %ifval81 = phi i64 [ %ifval80, %merge41 ], [ 0, %else ], !dbg !246
  %struct82 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !247
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 0, !dbg !247
  store i64 %gt.i64, ptr %field83, align 8, !dbg !247
  %cache_dir84 = load i64, ptr %cache_dir, align 8, !dbg !247, !tbaa !6
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 1, !dbg !247
  store i64 %cache_dir84, ptr %field85, align 8, !dbg !247
  %idx86 = load i64, ptr %idx, align 8, !dbg !247, !tbaa !6
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 2, !dbg !247
  store i64 %idx86, ptr %field87, align 8, !dbg !247
  %loaded88 = load i64, ptr %loaded, align 8, !dbg !247, !tbaa !6
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 3, !dbg !247
  store i64 %loaded88, ptr %field89, align 8, !dbg !247
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 4, !dbg !247
  store i64 %call11, ptr %field90, align 8, !dbg !247
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 5, !dbg !247
  store i64 %call15, ptr %field91, align 8, !dbg !247
  %triple92 = load i64, ptr %triple, align 8, !dbg !247, !tbaa !6
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct82, i32 0, i32 6, !dbg !247
  store i64 %triple92, ptr %field93, align 8, !dbg !247
  %struct.i6494 = ptrtoint ptr %struct82 to i64, !dbg !247
  ret i64 %struct.i6494, !dbg !247

then22:                                           ; preds = %then
  %call25 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [66 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !244
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !248
  store i64 0, ptr %field, align 8, !dbg !248
  %cache_dir26 = load i64, ptr %cache_dir, align 8, !dbg !248, !tbaa !6
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !248
  store i64 %cache_dir26, ptr %field27, align 8, !dbg !248
  %idx28 = load i64, ptr %idx, align 8, !dbg !248, !tbaa !6
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !248
  store i64 %idx28, ptr %field29, align 8, !dbg !248
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !248
  store i64 0, ptr %field30, align 8, !dbg !248
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !248
  store i64 %call11, ptr %field31, align 8, !dbg !248
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !248
  store i64 %call15, ptr %field32, align 8, !dbg !248
  %triple33 = load i64, ptr %triple, align 8, !dbg !248, !tbaa !6
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !248
  store i64 %triple33, ptr %field34, align 8, !dbg !248
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !248
  ret i64 %struct.i64, !dbg !248

else23:                                           ; preds = %then
  br label %merge24, !dbg !248

merge24:                                          ; preds = %else23
  %cache_dir35 = load i64, ptr %cache_dir, align 8, !dbg !249, !tbaa !6
  %call36 = call i64 @cd_index_path(i64 %cache_dir35), !dbg !249
  %ipath = alloca i64, align 8, !dbg !249
  store i64 %call36, ptr %ipath, align 8, !dbg !249
    #dbg_declare(ptr %ipath, !228, !DIExpression(), !250)
  %call37 = call i64 @fs_file_exists(i64 %call36), !dbg !249
  %cond38 = trunc i64 %call37 to i1, !dbg !249
  br i1 %cond38, label %then39, label %else40, !dbg !249

then39:                                           ; preds = %merge24
  %call42 = call i64 @fs_read_file(i64 %call36), !dbg !251
  %rd = alloca i64, align 8, !dbg !251
  store i64 %call42, ptr %rd, align 8, !dbg !251
    #dbg_declare(ptr %rd, !229, !DIExpression(), !252)
  %call43 = call i64 @fs_read_ok(i64 %call42), !dbg !251
  %cond44 = trunc i64 %call43 to i1, !dbg !251
  br i1 %cond44, label %then45, label %else46, !dbg !251

else40:                                           ; preds = %merge24
  br label %merge41, !dbg !246

merge41:                                          ; preds = %else40, %merge47
  %ifval80 = phi i64 [ %ifval79, %merge47 ], [ 0, %else40 ], !dbg !246
  br label %merge, !dbg !246

then45:                                           ; preds = %then39
  %doc = alloca i64, align 8, !dbg !253
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %call49 = call i64 @List.new(), !dbg !253
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !253
  store i64 %call49, ptr %field50, align 8, !dbg !253
  %call51 = call i64 @List.new(), !dbg !253
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !253
  store i64 %call51, ptr %field52, align 8, !dbg !253
  %call53 = call i64 @List.new(), !dbg !253
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !253
  store i64 %call53, ptr %field54, align 8, !dbg !253
  %call55 = call i64 @List.new(), !dbg !253
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !253
  store i64 %call55, ptr %field56, align 8, !dbg !253
  %struct.i6457 = ptrtoint ptr %struct48 to i64, !dbg !253
  store i64 %struct.i6457, ptr %doc, align 8, !dbg !253, !tbaa !6
    #dbg_declare(ptr %doc, !230, !DIExpression(), !254)
  %perr = alloca i64, align 8, !dbg !255
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !255
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !255
  store i64 0, ptr %field59, align 8, !dbg !255
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !255
  store i64 0, ptr %field60, align 8, !dbg !255
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct58, i32 0, i32 2, !dbg !255
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field61, align 8, !dbg !255
  %struct.i6462 = ptrtoint ptr %struct58 to i64, !dbg !255
  store i64 %struct.i6462, ptr %perr, align 8, !dbg !255, !tbaa !6
    #dbg_declare(ptr %perr, !231, !DIExpression(), !256)
  %call63 = call i64 @fs_read_contents(i64 %call42), !dbg !255
  %doc64 = load i64, ptr %doc, align 8, !dbg !255, !tbaa !6
  %ref = load ptr, ptr %doc, align 8, !dbg !255, !tbaa !193
  %perr65 = load i64, ptr %perr, align 8, !dbg !255, !tbaa !6
  %ref66 = load ptr, ptr %perr, align 8, !dbg !255, !tbaa !193
  %call67 = call i64 @toml_parse_into(i64 %call63, ptr %ref, ptr %ref66), !dbg !255
  %cond68 = trunc i64 %call67 to i1, !dbg !255
  br i1 %cond68, label %then69, label %else70, !dbg !255

else46:                                           ; preds = %then39
  %call78 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [59 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !246
  br label %merge47, !dbg !246

merge47:                                          ; preds = %else46, %merge71
  %ifval79 = phi i64 [ %ifval, %merge71 ], [ %call78, %else46 ], !dbg !246
  br label %merge41, !dbg !246

then69:                                           ; preds = %then45
  %idx72 = load i64, ptr %idx, align 8, !dbg !255, !tbaa !6
  %ref73 = load ptr, ptr %idx, align 8, !dbg !255, !tbaa !193
  %doc74 = load i64, ptr %doc, align 8, !dbg !255, !tbaa !6
  %ref75 = load ptr, ptr %doc, align 8, !dbg !255, !tbaa !193
  %call76 = call i64 @cache_index_load_from_doc(ptr %ref73, ptr %ref75), !dbg !255
  store i64 1, ptr %loaded, align 8, !dbg !246, !tbaa !6
  br label %merge71, !dbg !246

else70:                                           ; preds = %then45
  %call77 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !246
  br label %merge71, !dbg !246

merge71:                                          ; preds = %else70, %then69
  %ifval = phi i64 [ 1, %then69 ], [ %call77, %else70 ], !dbg !246
  br label %merge47, !dbg !246
}

declare i64 @cache_index_default(i64, i64)

declare i64 @fs_make_dir_p(i64, i64)

declare i64 @fs_write_ok(i64)

declare noalias ptr @malloc(i32)

declare i64 @fs_file_exists(i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @toml_parse_into(i64, i64, i64)

declare i64 @fs_read_contents(i64)

declare i64 @cache_index_load_from_doc(i64, i64)

define i64 @cache_driver_compose_key(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !257 {
entry:
  %s = alloca i64, align 8, !dbg !247
  store i64 %0, ptr %s, align 8, !dbg !247
  %source_path = alloca i64, align 8, !dbg !247
  store i64 %1, ptr %source_path, align 8, !dbg !247
  %source_bytes = alloca i64, align 8, !dbg !247
  store i64 %2, ptr %source_bytes, align 8, !dbg !247
  %dep_meta_paths = alloca i64, align 8, !dbg !247
  store i64 %3, ptr %dep_meta_paths, align 8, !dbg !247
  %dep_meta_contents = alloca i64, align 8, !dbg !247
  store i64 %4, ptr %dep_meta_contents, align 8, !dbg !247
  %source_path1 = load i64, ptr %source_path, align 8, !dbg !264, !tbaa !6
  %call = call i64 @cd_lp(i64 %source_path1), !dbg !264
  %source_bytes2 = load i64, ptr %source_bytes, align 8, !dbg !264, !tbaa !6
  %call3 = call i64 @cd_lp(i64 %source_bytes2), !dbg !264
  %call4 = call i64 @cd_concat(i64 %call, i64 %call3), !dbg !264
  %src_blob = alloca i64, align 8, !dbg !264
  store i64 %call4, ptr %src_blob, align 8, !dbg !264
    #dbg_declare(ptr %src_blob, !259, !DIExpression(), !265)
  %call5 = call i64 @cd_hash_string(i64 %call4), !dbg !266
  %src_hash = alloca i64, align 8, !dbg !266
  store i64 %call5, ptr %src_hash, align 8, !dbg !266
    #dbg_declare(ptr %src_hash, !260, !DIExpression(), !267)
  %dep_meta_paths6 = load i64, ptr %dep_meta_paths, align 8, !dbg !268, !tbaa !6
  %dep_meta_contents7 = load i64, ptr %dep_meta_contents, align 8, !dbg !268, !tbaa !6
  %call8 = call i64 @cd_compose_deps_hash(i64 %dep_meta_paths6, i64 %dep_meta_contents7), !dbg !268
  %dep_only_hash = alloca i64, align 8, !dbg !268
  store i64 %call8, ptr %dep_only_hash, align 8, !dbg !268
    #dbg_declare(ptr %dep_only_hash, !261, !DIExpression(), !269)
  %combined = alloca i64, align 8, !dbg !270
  %s9 = load i64, ptr %s, align 8, !dbg !270, !tbaa !6
  %s.ptr = inttoptr i64 %s9 to ptr, !dbg !270
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !270
  %manifests_hash_str = load i64, ptr %field, align 8, !dbg !270
  %call10 = call i64 @cd_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %manifests_hash_str), !dbg !270
  store i64 %call10, ptr %combined, align 8, !dbg !270, !tbaa !6
    #dbg_declare(ptr %combined, !262, !DIExpression(), !271)
  %combined11 = load i64, ptr %combined, align 8, !dbg !272, !tbaa !6
  %call12 = call i64 @cd_concat3(i64 %combined11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %call8), !dbg !272
  store i64 %call12, ptr %combined, align 8, !dbg !272, !tbaa !6
  %combined13 = load i64, ptr %combined, align 8, !dbg !273, !tbaa !6
  %call14 = call i64 @cd_hash_string(i64 %combined13), !dbg !273
  %dep_hash = alloca i64, align 8, !dbg !273
  store i64 %call14, ptr %dep_hash, align 8, !dbg !273
    #dbg_declare(ptr %dep_hash, !263, !DIExpression(), !274)
  %s15 = load i64, ptr %s, align 8, !dbg !275, !tbaa !6
  %s.ptr16 = inttoptr i64 %s15 to ptr, !dbg !275
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !275
  %flags_hash_str = load i64, ptr %field17, align 8, !dbg !275
  %s18 = load i64, ptr %s, align 8, !dbg !275, !tbaa !6
  %s.ptr19 = inttoptr i64 %s18 to ptr, !dbg !275
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 6, !dbg !275
  %triple = load i64, ptr %field20, align 8, !dbg !275
  %call21 = call i64 @cache_create_key(i64 %call5, i64 %flags_hash_str, i64 %call14, i64 %triple), !dbg !275
  ret i64 %call21, !dbg !275
}

declare i64 @cache_create_key(i64, i64, i64, i64)

define i64 @cache_driver_try_hit(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !276 {
entry:
  %s = alloca i64, align 8, !dbg !275
  store i64 %0, ptr %s, align 8, !dbg !275
  %key = alloca i64, align 8, !dbg !275
  store i64 %1, ptr %key, align 8, !dbg !275
  %out_path = alloca i64, align 8, !dbg !275
  store i64 %2, ptr %out_path, align 8, !dbg !275
  %meta_dst_path = alloca i64, align 8, !dbg !275
  store i64 %3, ptr %meta_dst_path, align 8, !dbg !275
  %s1 = load i64, ptr %s, align 8, !dbg !275, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !275
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !275
  %enabled = load i64, ptr %field, align 8, !dbg !275
  %not.cmp = icmp eq i64 %enabled, 0, !dbg !275
  %not = zext i1 %not.cmp to i64, !dbg !275
  %cond = trunc i64 %not to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

then:                                             ; preds = %entry
  ret i64 0, !dbg !288

else:                                             ; preds = %entry
  br label %merge, !dbg !288

merge:                                            ; preds = %else
  %key2 = load i64, ptr %key, align 8, !dbg !289, !tbaa !6
  %call = call i64 @cache_key_string(i64 %key2), !dbg !289
  %ks = alloca i64, align 8, !dbg !289
  store i64 %call, ptr %ks, align 8, !dbg !289
    #dbg_declare(ptr %ks, !278, !DIExpression(), !290)
  %s3 = load i64, ptr %s, align 8, !dbg !291, !tbaa !6
  %s.ptr4 = inttoptr i64 %s3 to ptr, !dbg !291
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !291
  %index = load i64, ptr %field5, align 8, !dbg !291
  %call6 = call i64 @cache_index_get_index(i64 %index, i64 %call), !dbg !291
  %pos = alloca i64, align 8, !dbg !291
  store i64 %call6, ptr %pos, align 8, !dbg !291
    #dbg_declare(ptr %pos, !279, !DIExpression(), !292)
  %lt = icmp slt i64 %call6, 0, !dbg !291
  %lt.i64 = zext i1 %lt to i64, !dbg !291
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !291
  br i1 %cond7, label %then8, label %else9, !dbg !291

then8:                                            ; preds = %merge
  %s11 = load i64, ptr %s, align 8, !dbg !291, !tbaa !6
  %s.ptr12 = inttoptr i64 %s11 to ptr, !dbg !291
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !291
  %index14 = load i64, ptr %field13, align 8, !dbg !291
  %call15 = call i64 @cache_index_record_miss(i64 %index14), !dbg !291
  ret i64 0, !dbg !293

else9:                                            ; preds = %merge
  br label %merge10, !dbg !293

merge10:                                          ; preds = %else9
  %s16 = load i64, ptr %s, align 8, !dbg !294, !tbaa !6
  %s.ptr17 = inttoptr i64 %s16 to ptr, !dbg !294
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !294
  %index19 = load i64, ptr %field18, align 8, !dbg !294
  %call20 = call i64 @cache_index_entry_path(i64 %index19, i64 %call6), !dbg !294
  %stored_rel = alloca i64, align 8, !dbg !294
  store i64 %call20, ptr %stored_rel, align 8, !dbg !294
    #dbg_declare(ptr %stored_rel, !280, !DIExpression(), !295)
  %call21 = call i64 @len(i64 %call20), !dbg !294
  %eq = icmp eq i64 %call21, 0, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !294
  br i1 %cond22, label %then23, label %else24, !dbg !294

then23:                                           ; preds = %merge10
  %s26 = load i64, ptr %s, align 8, !dbg !294, !tbaa !6
  %s.ptr27 = inttoptr i64 %s26 to ptr, !dbg !294
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !294
  %index29 = load i64, ptr %field28, align 8, !dbg !294
  %call30 = call i64 @cache_index_record_miss(i64 %index29), !dbg !294
  ret i64 0, !dbg !296

else24:                                           ; preds = %merge10
  br label %merge25, !dbg !296

merge25:                                          ; preds = %else24
  %s31 = load i64, ptr %s, align 8, !dbg !297, !tbaa !6
  %s.ptr32 = inttoptr i64 %s31 to ptr, !dbg !297
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !297
  %cache_dir = load i64, ptr %field33, align 8, !dbg !297
  %call34 = call i64 @fs_path_join(i64 %cache_dir, i64 %call20), !dbg !297
  %stored_abs = alloca i64, align 8, !dbg !297
  store i64 %call34, ptr %stored_abs, align 8, !dbg !297
    #dbg_declare(ptr %stored_abs, !281, !DIExpression(), !298)
  %call35 = call i64 @fs_read_file(i64 %call34), !dbg !299
  %rd = alloca i64, align 8, !dbg !299
  store i64 %call35, ptr %rd, align 8, !dbg !299
    #dbg_declare(ptr %rd, !282, !DIExpression(), !300)
  %call36 = call i64 @fs_read_ok(i64 %call35), !dbg !299
  %not.cmp37 = icmp eq i64 %call36, 0, !dbg !299
  %not38 = zext i1 %not.cmp37 to i64, !dbg !299
  %cond39 = trunc i64 %not38 to i1, !dbg !299
  br i1 %cond39, label %then40, label %else41, !dbg !299

then40:                                           ; preds = %merge25
  %s43 = load i64, ptr %s, align 8, !dbg !299, !tbaa !6
  %s.ptr44 = inttoptr i64 %s43 to ptr, !dbg !299
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !299
  %index46 = load i64, ptr %field45, align 8, !dbg !299
  %call47 = call i64 @cache_index_record_miss(i64 %index46), !dbg !299
  ret i64 0, !dbg !301

else41:                                           ; preds = %merge25
  br label %merge42, !dbg !301

merge42:                                          ; preds = %else41
  %meta_dst_path48 = load i64, ptr %meta_dst_path, align 8, !dbg !301, !tbaa !6
  %call49 = call i64 @len(i64 %meta_dst_path48), !dbg !301
  %gt = icmp sgt i64 %call49, 0, !dbg !301
  %gt.i64 = zext i1 %gt to i64, !dbg !301
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !301
  br i1 %cond50, label %then51, label %else52, !dbg !301

then51:                                           ; preds = %merge42
  %call54 = call i64 @cd_derive_meta_abs_from_ll_abs(i64 %call34), !dbg !302
  %meta_src = alloca i64, align 8, !dbg !302
  store i64 %call54, ptr %meta_src, align 8, !dbg !302
    #dbg_declare(ptr %meta_src, !283, !DIExpression(), !303)
  %call55 = call i64 @fs_file_exists(i64 %call54), !dbg !302
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !302
  %not57 = zext i1 %not.cmp56 to i64, !dbg !302
  %cond58 = trunc i64 %not57 to i1, !dbg !302
  br i1 %cond58, label %then59, label %else60, !dbg !302

else52:                                           ; preds = %merge42
  br label %merge53, !dbg !304

merge53:                                          ; preds = %else52
  %out_path115 = load i64, ptr %out_path, align 8, !dbg !305, !tbaa !6
  %call116 = call i64 @fs_read_contents(i64 %call35), !dbg !305
  %call117 = call i64 @fs_write_file_atomic(i64 %out_path115, i64 %call116), !dbg !305
  %wr118 = alloca i64, align 8, !dbg !305
  store i64 %call117, ptr %wr118, align 8, !dbg !305
    #dbg_declare(ptr %wr118, !287, !DIExpression(), !306)
  %call119 = call i64 @fs_write_ok(i64 %call117), !dbg !305
  %not.cmp120 = icmp eq i64 %call119, 0, !dbg !305
  %not121 = zext i1 %not.cmp120 to i64, !dbg !305
  %cond122 = trunc i64 %not121 to i1, !dbg !305
  br i1 %cond122, label %then123, label %else124, !dbg !305

then59:                                           ; preds = %then51
  %s62 = load i64, ptr %s, align 8, !dbg !302, !tbaa !6
  %s.ptr63 = inttoptr i64 %s62 to ptr, !dbg !302
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 2, !dbg !302
  %index65 = load i64, ptr %field64, align 8, !dbg !302
  %call66 = call i64 @cache_index_record_miss(i64 %index65), !dbg !302
  ret i64 0, !dbg !307

else60:                                           ; preds = %then51
  br label %merge61, !dbg !307

merge61:                                          ; preds = %else60
  %call67 = call i64 @fs_read_file(i64 %call54), !dbg !308
  %mrd = alloca i64, align 8, !dbg !308
  store i64 %call67, ptr %mrd, align 8, !dbg !308
    #dbg_declare(ptr %mrd, !284, !DIExpression(), !309)
  %call68 = call i64 @fs_read_ok(i64 %call67), !dbg !308
  %not.cmp69 = icmp eq i64 %call68, 0, !dbg !308
  %not70 = zext i1 %not.cmp69 to i64, !dbg !308
  %cond71 = trunc i64 %not70 to i1, !dbg !308
  br i1 %cond71, label %then72, label %else73, !dbg !308

then72:                                           ; preds = %merge61
  %s75 = load i64, ptr %s, align 8, !dbg !308, !tbaa !6
  %s.ptr76 = inttoptr i64 %s75 to ptr, !dbg !308
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !308
  %index78 = load i64, ptr %field77, align 8, !dbg !308
  %call79 = call i64 @cache_index_record_miss(i64 %index78), !dbg !308
  ret i64 0, !dbg !310

else73:                                           ; preds = %merge61
  br label %merge74, !dbg !310

merge74:                                          ; preds = %else73
  %out_path80 = load i64, ptr %out_path, align 8, !dbg !311, !tbaa !6
  %call81 = call i64 @fs_read_contents(i64 %call35), !dbg !311
  %call82 = call i64 @fs_write_file_atomic(i64 %out_path80, i64 %call81), !dbg !311
  %wr = alloca i64, align 8, !dbg !311
  store i64 %call82, ptr %wr, align 8, !dbg !311
    #dbg_declare(ptr %wr, !285, !DIExpression(), !312)
  %call83 = call i64 @fs_write_ok(i64 %call82), !dbg !311
  %not.cmp84 = icmp eq i64 %call83, 0, !dbg !311
  %not85 = zext i1 %not.cmp84 to i64, !dbg !311
  %cond86 = trunc i64 %not85 to i1, !dbg !311
  br i1 %cond86, label %then87, label %else88, !dbg !311

then87:                                           ; preds = %merge74
  %s90 = load i64, ptr %s, align 8, !dbg !311, !tbaa !6
  %s.ptr91 = inttoptr i64 %s90 to ptr, !dbg !311
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 2, !dbg !311
  %index93 = load i64, ptr %field92, align 8, !dbg !311
  %call94 = call i64 @cache_index_record_miss(i64 %index93), !dbg !311
  ret i64 0, !dbg !313

else88:                                           ; preds = %merge74
  br label %merge89, !dbg !313

merge89:                                          ; preds = %else88
  %meta_dst_path95 = load i64, ptr %meta_dst_path, align 8, !dbg !314, !tbaa !6
  %call96 = call i64 @fs_read_contents(i64 %call67), !dbg !314
  %call97 = call i64 @fs_write_file_atomic(i64 %meta_dst_path95, i64 %call96), !dbg !314
  %mwr = alloca i64, align 8, !dbg !314
  store i64 %call97, ptr %mwr, align 8, !dbg !314
    #dbg_declare(ptr %mwr, !286, !DIExpression(), !315)
  %call98 = call i64 @fs_write_ok(i64 %call97), !dbg !314
  %not.cmp99 = icmp eq i64 %call98, 0, !dbg !314
  %not100 = zext i1 %not.cmp99 to i64, !dbg !314
  %cond101 = trunc i64 %not100 to i1, !dbg !314
  br i1 %cond101, label %then102, label %else103, !dbg !314

then102:                                          ; preds = %merge89
  %s105 = load i64, ptr %s, align 8, !dbg !314, !tbaa !6
  %s.ptr106 = inttoptr i64 %s105 to ptr, !dbg !314
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 2, !dbg !314
  %index108 = load i64, ptr %field107, align 8, !dbg !314
  %call109 = call i64 @cache_index_record_miss(i64 %index108), !dbg !314
  ret i64 0, !dbg !316

else103:                                          ; preds = %merge89
  br label %merge104, !dbg !316

merge104:                                         ; preds = %else103
  %s110 = load i64, ptr %s, align 8, !dbg !316, !tbaa !6
  %s.ptr111 = inttoptr i64 %s110 to ptr, !dbg !316
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 2, !dbg !316
  %index113 = load i64, ptr %field112, align 8, !dbg !316
  %call114 = call i64 @cache_index_record_hit(i64 %index113), !dbg !316
  ret i64 1, !dbg !304

then123:                                          ; preds = %merge53
  %s126 = load i64, ptr %s, align 8, !dbg !305, !tbaa !6
  %s.ptr127 = inttoptr i64 %s126 to ptr, !dbg !305
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 2, !dbg !305
  %index129 = load i64, ptr %field128, align 8, !dbg !305
  %call130 = call i64 @cache_index_record_miss(i64 %index129), !dbg !305
  ret i64 0, !dbg !317

else124:                                          ; preds = %merge53
  br label %merge125, !dbg !317

merge125:                                         ; preds = %else124
  %s131 = load i64, ptr %s, align 8, !dbg !317, !tbaa !6
  %s.ptr132 = inttoptr i64 %s131 to ptr, !dbg !317
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 2, !dbg !317
  %index134 = load i64, ptr %field133, align 8, !dbg !317
  %call135 = call i64 @cache_index_record_hit(i64 %index134), !dbg !317
  ret i64 1, !dbg !318
}

declare i64 @cache_key_string(i64)

declare i64 @cache_index_get_index(i64, i64)

declare i64 @cache_index_record_miss(i64)

declare i64 @cache_index_entry_path(i64, i64)

declare i64 @fs_write_file_atomic(i64, i64)

declare i64 @cache_index_record_hit(i64)

define i64 @cache_driver_store(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !319 {
entry:
  %s = alloca i64, align 8, !dbg !318
  store i64 %0, ptr %s, align 8, !dbg !318
  %key = alloca i64, align 8, !dbg !318
  store i64 %1, ptr %key, align 8, !dbg !318
  %source_path = alloca i64, align 8, !dbg !318
  store i64 %2, ptr %source_path, align 8, !dbg !318
  %produced_ll_path = alloca i64, align 8, !dbg !318
  store i64 %3, ptr %produced_ll_path, align 8, !dbg !318
  %meta_src_path = alloca i64, align 8, !dbg !318
  store i64 %4, ptr %meta_src_path, align 8, !dbg !318
  %s1 = load i64, ptr %s, align 8, !dbg !318, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !318
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !318
  %enabled = load i64, ptr %field, align 8, !dbg !318
  %not.cmp = icmp eq i64 %enabled, 0, !dbg !318
  %not = zext i1 %not.cmp to i64, !dbg !318
  %cond = trunc i64 %not to i1, !dbg !318
  br i1 %cond, label %then, label %else, !dbg !318

then:                                             ; preds = %entry
  ret i64 0, !dbg !334

else:                                             ; preds = %entry
  br label %merge, !dbg !334

merge:                                            ; preds = %else
  %produced_ll_path2 = load i64, ptr %produced_ll_path, align 8, !dbg !335, !tbaa !6
  %call = call i64 @fs_read_file(i64 %produced_ll_path2), !dbg !335
  %rd = alloca i64, align 8, !dbg !335
  store i64 %call, ptr %rd, align 8, !dbg !335
    #dbg_declare(ptr %rd, !321, !DIExpression(), !336)
  %call3 = call i64 @fs_read_ok(i64 %call), !dbg !335
  %not.cmp4 = icmp eq i64 %call3, 0, !dbg !335
  %not5 = zext i1 %not.cmp4 to i64, !dbg !335
  %cond6 = trunc i64 %not5 to i1, !dbg !335
  br i1 %cond6, label %then7, label %else8, !dbg !335

then7:                                            ; preds = %merge
  %call10 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !335
  ret i64 0, !dbg !337

else8:                                            ; preds = %merge
  br label %merge9, !dbg !337

merge9:                                           ; preds = %else8
  %call11 = call i64 @fs_read_contents(i64 %call), !dbg !338
  %contents = alloca i64, align 8, !dbg !338
  store i64 %call11, ptr %contents, align 8, !dbg !338
    #dbg_declare(ptr %contents, !322, !DIExpression(), !339)
  %key12 = load i64, ptr %key, align 8, !dbg !340, !tbaa !6
  %ref = load ptr, ptr %key, align 8, !dbg !340, !tbaa !193
  %call13 = call i64 @cache_key_string(ptr %ref), !dbg !340
  %ks = alloca i64, align 8, !dbg !340
  store i64 %call13, ptr %ks, align 8, !dbg !340
    #dbg_declare(ptr %ks, !323, !DIExpression(), !341)
  %call14 = call i64 @cache_index_key_digest(i64 %call13), !dbg !342
  %digest = alloca i64, align 8, !dbg !342
  store i64 %call14, ptr %digest, align 8, !dbg !342
    #dbg_declare(ptr %digest, !324, !DIExpression(), !343)
  %call15 = call i64 @cd_object_rel(i64 %call14), !dbg !344
  %obj_rel = alloca i64, align 8, !dbg !344
  store i64 %call15, ptr %obj_rel, align 8, !dbg !344
    #dbg_declare(ptr %obj_rel, !325, !DIExpression(), !345)
  %s16 = load i64, ptr %s, align 8, !dbg !346, !tbaa !6
  %s.ptr17 = inttoptr i64 %s16 to ptr, !dbg !346
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !346
  %cache_dir = load i64, ptr %field18, align 8, !dbg !346
  %call19 = call i64 @cd_object_path(i64 %cache_dir, i64 %call14), !dbg !346
  %obj_abs = alloca i64, align 8, !dbg !346
  store i64 %call19, ptr %obj_abs, align 8, !dbg !346
    #dbg_declare(ptr %obj_abs, !326, !DIExpression(), !347)
  %s20 = load i64, ptr %s, align 8, !dbg !348, !tbaa !6
  %s.ptr21 = inttoptr i64 %s20 to ptr, !dbg !348
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !348
  %cache_dir23 = load i64, ptr %field22, align 8, !dbg !348
  %call24 = call i64 @cd_object_shard_dir(i64 %cache_dir23, i64 %call14), !dbg !348
  %call25 = call i64 @fs_make_dir_p(i64 %call24, i64 493), !dbg !348
  %mk = alloca i64, align 8, !dbg !348
  store i64 %call25, ptr %mk, align 8, !dbg !348
    #dbg_declare(ptr %mk, !327, !DIExpression(), !349)
  %call26 = call i64 @fs_write_ok(i64 %call25), !dbg !348
  %not.cmp27 = icmp eq i64 %call26, 0, !dbg !348
  %not28 = zext i1 %not.cmp27 to i64, !dbg !348
  %cond29 = trunc i64 %not28 to i1, !dbg !348
  br i1 %cond29, label %then30, label %else31, !dbg !348

then30:                                           ; preds = %merge9
  %call33 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !348
  ret i64 0, !dbg !350

else31:                                           ; preds = %merge9
  br label %merge32, !dbg !350

merge32:                                          ; preds = %else31
  %call34 = call i64 @fs_write_file_atomic(i64 %call19, i64 %call11), !dbg !351
  %wr = alloca i64, align 8, !dbg !351
  store i64 %call34, ptr %wr, align 8, !dbg !351
    #dbg_declare(ptr %wr, !328, !DIExpression(), !352)
  %call35 = call i64 @fs_write_ok(i64 %call34), !dbg !351
  %not.cmp36 = icmp eq i64 %call35, 0, !dbg !351
  %not37 = zext i1 %not.cmp36 to i64, !dbg !351
  %cond38 = trunc i64 %not37 to i1, !dbg !351
  br i1 %cond38, label %then39, label %else40, !dbg !351

then39:                                           ; preds = %merge32
  %call42 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !351
  ret i64 0, !dbg !353

else40:                                           ; preds = %merge32
  br label %merge41, !dbg !353

merge41:                                          ; preds = %else40
  %meta_src_path43 = load i64, ptr %meta_src_path, align 8, !dbg !353, !tbaa !6
  %call44 = call i64 @len(i64 %meta_src_path43), !dbg !353
  %gt = icmp sgt i64 %call44, 0, !dbg !353
  %gt.i64 = zext i1 %gt to i64, !dbg !353
  %cond45 = trunc i64 %gt.i64 to i1, !dbg !353
  br i1 %cond45, label %then46, label %else47, !dbg !353

then46:                                           ; preds = %merge41
  %meta_src_path49 = load i64, ptr %meta_src_path, align 8, !dbg !353, !tbaa !6
  %call50 = call i64 @fs_file_exists(i64 %meta_src_path49), !dbg !353
  %cond51 = trunc i64 %call50 to i1, !dbg !353
  br i1 %cond51, label %then52, label %else53, !dbg !353

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !354

merge48:                                          ; preds = %else47, %merge54
  %ifval79 = phi i64 [ %ifval78, %merge54 ], [ 0, %else47 ], !dbg !354
  %call80 = call i64 @len(i64 %call11), !dbg !355
  %sz = alloca i64, align 8, !dbg !355
  store i64 %call80, ptr %sz, align 8, !dbg !355
    #dbg_declare(ptr %sz, !332, !DIExpression(), !356)
  %key81 = load i64, ptr %key, align 8, !dbg !357, !tbaa !6
  %call82 = call i64 @cache_create_entry(i64 %key81, i64 %call15, i64 %call80), !dbg !357
  %entry83 = alloca i64, align 8, !dbg !357
  store i64 %call82, ptr %entry83, align 8, !dbg !357
    #dbg_declare(ptr %entry83, !333, !DIExpression(), !358)
  %s84 = load i64, ptr %s, align 8, !dbg !357, !tbaa !6
  %s.ptr85 = inttoptr i64 %s84 to ptr, !dbg !357
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 2, !dbg !357
  %index = load i64, ptr %field86, align 8, !dbg !357
  %call87 = call i64 @cache_index_put(i64 %index, i64 %call82), !dbg !357
  ret i64 %call87, !dbg !357

then52:                                           ; preds = %then46
  %meta_src_path55 = load i64, ptr %meta_src_path, align 8, !dbg !359, !tbaa !6
  %call56 = call i64 @fs_read_file(i64 %meta_src_path55), !dbg !359
  %mrd = alloca i64, align 8, !dbg !359
  store i64 %call56, ptr %mrd, align 8, !dbg !359
    #dbg_declare(ptr %mrd, !329, !DIExpression(), !360)
  %call57 = call i64 @fs_read_ok(i64 %call56), !dbg !359
  %cond58 = trunc i64 %call57 to i1, !dbg !359
  br i1 %cond58, label %then59, label %else60, !dbg !359

else53:                                           ; preds = %then46
  br label %merge54, !dbg !354

merge54:                                          ; preds = %else53, %merge61
  %ifval78 = phi i64 [ %ifval77, %merge61 ], [ 0, %else53 ], !dbg !354
  br label %merge48, !dbg !354

then59:                                           ; preds = %then52
  %s62 = load i64, ptr %s, align 8, !dbg !361, !tbaa !6
  %s.ptr63 = inttoptr i64 %s62 to ptr, !dbg !361
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !361
  %cache_dir65 = load i64, ptr %field64, align 8, !dbg !361
  %call66 = call i64 @cd_meta_object_path(i64 %cache_dir65, i64 %call14), !dbg !361
  %meta_obj_abs = alloca i64, align 8, !dbg !361
  store i64 %call66, ptr %meta_obj_abs, align 8, !dbg !361
    #dbg_declare(ptr %meta_obj_abs, !330, !DIExpression(), !362)
  %call67 = call i64 @fs_read_contents(i64 %call56), !dbg !354
  %call68 = call i64 @fs_write_file_atomic(i64 %call66, i64 %call67), !dbg !354
  %mwr = alloca i64, align 8, !dbg !354
  store i64 %call68, ptr %mwr, align 8, !dbg !354
    #dbg_declare(ptr %mwr, !331, !DIExpression(), !363)
  %call69 = call i64 @fs_write_ok(i64 %call68), !dbg !354
  %not.cmp70 = icmp eq i64 %call69, 0, !dbg !354
  %not71 = zext i1 %not.cmp70 to i64, !dbg !354
  %cond72 = trunc i64 %not71 to i1, !dbg !354
  br i1 %cond72, label %then73, label %else74, !dbg !354

else60:                                           ; preds = %then52
  br label %merge61, !dbg !354

merge61:                                          ; preds = %else60, %merge75
  %ifval77 = phi i64 [ %ifval, %merge75 ], [ 0, %else60 ], !dbg !354
  br label %merge54, !dbg !354

then73:                                           ; preds = %then59
  %call76 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !354
  br label %merge75, !dbg !354

else74:                                           ; preds = %then59
  br label %merge75, !dbg !354

merge75:                                          ; preds = %else74, %then73
  %ifval = phi i64 [ %call76, %then73 ], [ 0, %else74 ], !dbg !354
  br label %merge61, !dbg !354
}

declare i64 @cache_index_key_digest(i64)

declare i64 @cache_create_entry(i64, i64, i64)

declare i64 @cache_index_put(i64, i64)

define internal i64 @cd_lock_path(i64 %0) !dbg !364 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !357
  store i64 %0, ptr %cache_dir, align 8, !dbg !357
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !365, !tbaa !6
  %call = call i64 @fs_path_join(i64 %cache_dir1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !365
  ret i64 %call, !dbg !365
}

define internal i64 @cd_lockdir_path(i64 %0) !dbg !366 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !365
  store i64 %0, ptr %cache_dir, align 8, !dbg !365
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !367, !tbaa !6
  %call = call i64 @fs_path_join(i64 %cache_dir1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !367
  ret i64 %call, !dbg !367
}

define internal i64 @cd_try_acquire_lock(i64 %0) !dbg !368 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !367
  store i64 %0, ptr %cache_dir, align 8, !dbg !367
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !373, !tbaa !6
  %call = call i64 @cd_lockdir_path(i64 %cache_dir1), !dbg !373
  %lock_dir = alloca i64, align 8, !dbg !373
  store i64 %call, ptr %lock_dir, align 8, !dbg !373
    #dbg_declare(ptr %lock_dir, !370, !DIExpression(), !374)
  %i = alloca i64, align 8, !dbg !375
  store i64 0, ptr %i, align 8, !dbg !375, !tbaa !6
    #dbg_declare(ptr %i, !371, !DIExpression(), !376)
  br label %while.cond, !dbg !377

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !377, !tbaa !6
  %lt = icmp slt i64 %i2, 1024, !dbg !377
  %lt.i64 = zext i1 %lt to i64, !dbg !377
  %cond = trunc i64 %lt.i64 to i1, !dbg !377
  br i1 %cond, label %while.body, label %while.end, !dbg !377

while.body:                                       ; preds = %while.cond
  %call3 = call i64 @fs_mkdir(i64 %call, i64 493), !dbg !378
  %rc = alloca i64, align 8, !dbg !378
  store i64 %call3, ptr %rc, align 8, !dbg !378
    #dbg_declare(ptr %rc, !372, !DIExpression(), !379)
  %eq = icmp eq i64 %call3, 0, !dbg !378
  %eq.i64 = zext i1 %eq to i64, !dbg !378
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !378
  br i1 %cond4, label %then, label %else, !dbg !378

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !380

then:                                             ; preds = %while.body
  ret i64 1, !dbg !381

else:                                             ; preds = %while.body
  br label %merge, !dbg !381

merge:                                            ; preds = %else
  %i5 = load i64, ptr %i, align 8, !dbg !382, !tbaa !6
  %add = add i64 %i5, 1, !dbg !382
  store i64 %add, ptr %i, align 8, !dbg !382, !tbaa !6
  br label %while.cond, !dbg !382
}

define internal i64 @cd_release_lock(i64 %0) !dbg !383 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !380
  store i64 %0, ptr %cache_dir, align 8, !dbg !380
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !380, !tbaa !6
  %call = call i64 @cd_lockdir_path(i64 %cache_dir1), !dbg !380
  %call2 = call i64 @fs_rmdir(i64 %call), !dbg !380
  ret i64 %call2, !dbg !380
}

define internal i64 @cd_reload_disk_index(i64 %0, i64 %1) !dbg !384 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !380
  store i64 %0, ptr %cache_dir, align 8, !dbg !380
  %out_idx = alloca i64, align 8, !dbg !380
  store i64 %1, ptr %out_idx, align 8, !dbg !380
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !390, !tbaa !6
  %call = call i64 @cd_index_path(i64 %cache_dir1), !dbg !390
  %ipath = alloca i64, align 8, !dbg !390
  store i64 %call, ptr %ipath, align 8, !dbg !390
    #dbg_declare(ptr %ipath, !386, !DIExpression(), !391)
  %call2 = call i64 @fs_file_exists(i64 %call), !dbg !390
  %not.cmp = icmp eq i64 %call2, 0, !dbg !390
  %not = zext i1 %not.cmp to i64, !dbg !390
  %cond = trunc i64 %not to i1, !dbg !390
  br i1 %cond, label %then, label %else, !dbg !390

then:                                             ; preds = %entry
  ret i64 1, !dbg !392

else:                                             ; preds = %entry
  br label %merge, !dbg !392

merge:                                            ; preds = %else
  %call3 = call i64 @fs_read_file(i64 %call), !dbg !393
  %rd = alloca i64, align 8, !dbg !393
  store i64 %call3, ptr %rd, align 8, !dbg !393
    #dbg_declare(ptr %rd, !387, !DIExpression(), !394)
  %call4 = call i64 @fs_read_ok(i64 %call3), !dbg !393
  %not.cmp5 = icmp eq i64 %call4, 0, !dbg !393
  %not6 = zext i1 %not.cmp5 to i64, !dbg !393
  %cond7 = trunc i64 %not6 to i1, !dbg !393
  br i1 %cond7, label %then8, label %else9, !dbg !393

then8:                                            ; preds = %merge
  ret i64 0, !dbg !395

else9:                                            ; preds = %merge
  br label %merge10, !dbg !395

merge10:                                          ; preds = %else9
  %doc = alloca i64, align 8, !dbg !396
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !396
  %call11 = call i64 @List.new(), !dbg !396
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !396
  store i64 %call11, ptr %field, align 8, !dbg !396
  %call12 = call i64 @List.new(), !dbg !396
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !396
  store i64 %call12, ptr %field13, align 8, !dbg !396
  %call14 = call i64 @List.new(), !dbg !396
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !396
  store i64 %call14, ptr %field15, align 8, !dbg !396
  %call16 = call i64 @List.new(), !dbg !396
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !396
  store i64 %call16, ptr %field17, align 8, !dbg !396
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !396
  store i64 %struct.i64, ptr %doc, align 8, !dbg !396, !tbaa !6
    #dbg_declare(ptr %doc, !388, !DIExpression(), !397)
  %perr = alloca i64, align 8, !dbg !398
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !398
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !398
  store i64 0, ptr %field19, align 8, !dbg !398
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !398
  store i64 0, ptr %field20, align 8, !dbg !398
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct18, i32 0, i32 2, !dbg !398
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !398
  %struct.i6422 = ptrtoint ptr %struct18 to i64, !dbg !398
  store i64 %struct.i6422, ptr %perr, align 8, !dbg !398, !tbaa !6
    #dbg_declare(ptr %perr, !389, !DIExpression(), !399)
  %call23 = call i64 @fs_read_contents(i64 %call3), !dbg !398
  %doc24 = load i64, ptr %doc, align 8, !dbg !398, !tbaa !6
  %ref = load ptr, ptr %doc, align 8, !dbg !398, !tbaa !193
  %perr25 = load i64, ptr %perr, align 8, !dbg !398, !tbaa !6
  %ref26 = load ptr, ptr %perr, align 8, !dbg !398, !tbaa !193
  %call27 = call i64 @toml_parse_into(i64 %call23, ptr %ref, ptr %ref26), !dbg !398
  %not.cmp28 = icmp eq i64 %call27, 0, !dbg !398
  %not29 = zext i1 %not.cmp28 to i64, !dbg !398
  %cond30 = trunc i64 %not29 to i1, !dbg !398
  br i1 %cond30, label %then31, label %else32, !dbg !398

then31:                                           ; preds = %merge10
  ret i64 0, !dbg !400

else32:                                           ; preds = %merge10
  br label %merge33, !dbg !400

merge33:                                          ; preds = %else32
  %out_idx34 = load i64, ptr %out_idx, align 8, !dbg !400, !tbaa !6
  %doc35 = load i64, ptr %doc, align 8, !dbg !400, !tbaa !6
  %ref36 = load ptr, ptr %doc, align 8, !dbg !400, !tbaa !193
  %call37 = call i64 @cache_index_load_from_doc(i64 %out_idx34, ptr %ref36), !dbg !400
  ret i64 1, !dbg !401
}

define internal i64 @cd_merge_into(i64 %0, i64 %1) !dbg !402 {
entry:
  %disk = alloca i64, align 8, !dbg !401
  store i64 %0, ptr %disk, align 8, !dbg !401
  %mem = alloca i64, align 8, !dbg !401
  store i64 %1, ptr %mem, align 8, !dbg !401
  %mem1 = load i64, ptr %mem, align 8, !dbg !414, !tbaa !6
  %call = call i64 @cache_index_entries_count(i64 %mem1), !dbg !414
  %n = alloca i64, align 8, !dbg !414
  store i64 %call, ptr %n, align 8, !dbg !414
    #dbg_declare(ptr %n, !404, !DIExpression(), !415)
  %i = alloca i64, align 8, !dbg !416
  store i64 0, ptr %i, align 8, !dbg !416, !tbaa !6
    #dbg_declare(ptr %i, !405, !DIExpression(), !417)
  br label %while.cond, !dbg !418

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !418, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !418
  %lt.i64 = zext i1 %lt to i64, !dbg !418
  %cond = trunc i64 %lt.i64 to i1, !dbg !418
  br i1 %cond, label %while.body, label %while.end, !dbg !418

while.body:                                       ; preds = %while.cond
  %mem3 = load i64, ptr %mem, align 8, !dbg !419, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !419, !tbaa !6
  %call5 = call i64 @cache_index_entry_src_hash(i64 %mem3, i64 %i4), !dbg !419
  %src = alloca i64, align 8, !dbg !419
  store i64 %call5, ptr %src, align 8, !dbg !419
    #dbg_declare(ptr %src, !406, !DIExpression(), !420)
  %mem6 = load i64, ptr %mem, align 8, !dbg !421, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !421, !tbaa !6
  %call8 = call i64 @cache_index_entry_flags_hash(i64 %mem6, i64 %i7), !dbg !421
  %flags = alloca i64, align 8, !dbg !421
  store i64 %call8, ptr %flags, align 8, !dbg !421
    #dbg_declare(ptr %flags, !407, !DIExpression(), !422)
  %mem9 = load i64, ptr %mem, align 8, !dbg !423, !tbaa !6
  %i10 = load i64, ptr %i, align 8, !dbg !423, !tbaa !6
  %call11 = call i64 @cache_index_entry_dep_hash(i64 %mem9, i64 %i10), !dbg !423
  %dep = alloca i64, align 8, !dbg !423
  store i64 %call11, ptr %dep, align 8, !dbg !423
    #dbg_declare(ptr %dep, !408, !DIExpression(), !424)
  %mem12 = load i64, ptr %mem, align 8, !dbg !425, !tbaa !6
  %i13 = load i64, ptr %i, align 8, !dbg !425, !tbaa !6
  %call14 = call i64 @cache_index_entry_target(i64 %mem12, i64 %i13), !dbg !425
  %tgt = alloca i64, align 8, !dbg !425
  store i64 %call14, ptr %tgt, align 8, !dbg !425
    #dbg_declare(ptr %tgt, !409, !DIExpression(), !426)
  %mem15 = load i64, ptr %mem, align 8, !dbg !427, !tbaa !6
  %i16 = load i64, ptr %i, align 8, !dbg !427, !tbaa !6
  %call17 = call i64 @cache_index_entry_path(i64 %mem15, i64 %i16), !dbg !427
  %path = alloca i64, align 8, !dbg !427
  store i64 %call17, ptr %path, align 8, !dbg !427
    #dbg_declare(ptr %path, !410, !DIExpression(), !428)
  %mem18 = load i64, ptr %mem, align 8, !dbg !429, !tbaa !6
  %i19 = load i64, ptr %i, align 8, !dbg !429, !tbaa !6
  %call20 = call i64 @cache_index_entry_size(i64 %mem18, i64 %i19), !dbg !429
  %sz = alloca i64, align 8, !dbg !429
  store i64 %call20, ptr %sz, align 8, !dbg !429
    #dbg_declare(ptr %sz, !411, !DIExpression(), !430)
  %call21 = call i64 @cache_create_key(i64 %call5, i64 %call8, i64 %call11, i64 %call14), !dbg !431
  %k = alloca i64, align 8, !dbg !431
  store i64 %call21, ptr %k, align 8, !dbg !431
    #dbg_declare(ptr %k, !412, !DIExpression(), !432)
  %call22 = call i64 @cache_create_entry(i64 %call21, i64 %call17, i64 %call20), !dbg !433
  %e = alloca i64, align 8, !dbg !433
  store i64 %call22, ptr %e, align 8, !dbg !433
    #dbg_declare(ptr %e, !413, !DIExpression(), !434)
  %disk23 = load i64, ptr %disk, align 8, !dbg !433, !tbaa !6
  %call24 = call i64 @cache_index_put(i64 %disk23, i64 %call22), !dbg !433
  %i25 = load i64, ptr %i, align 8, !dbg !435, !tbaa !6
  %add = add i64 %i25, 1, !dbg !435
  store i64 %add, ptr %i, align 8, !dbg !435, !tbaa !6
  br label %while.cond, !dbg !435

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !435
}

declare i64 @cache_index_entries_count(i64)

declare i64 @cache_index_entry_src_hash(i64, i64)

declare i64 @cache_index_entry_flags_hash(i64, i64)

declare i64 @cache_index_entry_dep_hash(i64, i64)

declare i64 @cache_index_entry_target(i64, i64)

declare i64 @cache_index_entry_size(i64, i64)

define i64 @cache_driver_finalize_with_merge(i64 %0) !dbg !436 {
entry:
  %s = alloca i64, align 8, !dbg !435
  store i64 %0, ptr %s, align 8, !dbg !435
  %s1 = load i64, ptr %s, align 8, !dbg !435, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !435
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !435
  %enabled = load i64, ptr %field, align 8, !dbg !435
  %not.cmp = icmp eq i64 %enabled, 0, !dbg !435
  %not = zext i1 %not.cmp to i64, !dbg !435
  %cond = trunc i64 %not to i1, !dbg !435
  br i1 %cond, label %then, label %else, !dbg !435

then:                                             ; preds = %entry
  ret i64 0, !dbg !446

else:                                             ; preds = %entry
  br label %merge, !dbg !446

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !447, !tbaa !6
  %s.ptr3 = inttoptr i64 %s2 to ptr, !dbg !447
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !447
  %cache_dir = load i64, ptr %field4, align 8, !dbg !447
  %call = call i64 @fs_make_dir_p(i64 %cache_dir, i64 493), !dbg !447
  %mk = alloca i64, align 8, !dbg !447
  store i64 %call, ptr %mk, align 8, !dbg !447
    #dbg_declare(ptr %mk, !438, !DIExpression(), !448)
  %call5 = call i64 @fs_write_ok(i64 %call), !dbg !447
  %not.cmp6 = icmp eq i64 %call5, 0, !dbg !447
  %not7 = zext i1 %not.cmp6 to i64, !dbg !447
  %cond8 = trunc i64 %not7 to i1, !dbg !447
  br i1 %cond8, label %then9, label %else10, !dbg !447

then9:                                            ; preds = %merge
  %call12 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !447
  ret i64 0, !dbg !449

else10:                                           ; preds = %merge
  br label %merge11, !dbg !449

merge11:                                          ; preds = %else10
  %s13 = load i64, ptr %s, align 8, !dbg !450, !tbaa !6
  %s.ptr14 = inttoptr i64 %s13 to ptr, !dbg !450
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !450
  %cache_dir16 = load i64, ptr %field15, align 8, !dbg !450
  %call17 = call i64 @cd_try_acquire_lock(i64 %cache_dir16), !dbg !450
  %have_lock = alloca i64, align 8, !dbg !450
  store i64 %call17, ptr %have_lock, align 8, !dbg !450
    #dbg_declare(ptr %have_lock, !439, !DIExpression(), !451)
  %not.cmp18 = icmp eq i64 %call17, 0, !dbg !450
  %not19 = zext i1 %not.cmp18 to i64, !dbg !450
  %cond20 = trunc i64 %not19 to i1, !dbg !450
  br i1 %cond20, label %then21, label %else22, !dbg !450

then21:                                           ; preds = %merge11
  %call24 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [135 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !450
  %call25 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [132 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !450
  %s26 = load i64, ptr %s, align 8, !dbg !450, !tbaa !6
  %s.ptr27 = inttoptr i64 %s26 to ptr, !dbg !450
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !450
  %cache_dir29 = load i64, ptr %field28, align 8, !dbg !450
  %call30 = call i64 @cd_lockdir_path(i64 %cache_dir29), !dbg !450
  %call31 = call i64 @cd_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [74 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %call30), !dbg !450
  %call32 = call i64 @eprintln(i64 %call31), !dbg !450
  ret i64 0, !dbg !452

else22:                                           ; preds = %merge11
  br label %merge23, !dbg !452

merge23:                                          ; preds = %else22
  %disk_idx = alloca i64, align 8, !dbg !453
  %s33 = load i64, ptr %s, align 8, !dbg !453, !tbaa !6
  %s.ptr34 = inttoptr i64 %s33 to ptr, !dbg !453
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 6, !dbg !453
  %triple = load i64, ptr %field35, align 8, !dbg !453
  %call36 = call i64 @cache_index_default(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %triple), !dbg !453
  store i64 %call36, ptr %disk_idx, align 8, !dbg !453, !tbaa !6
    #dbg_declare(ptr %disk_idx, !440, !DIExpression(), !454)
  %s37 = load i64, ptr %s, align 8, !dbg !455, !tbaa !6
  %s.ptr38 = inttoptr i64 %s37 to ptr, !dbg !455
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !455
  %cache_dir40 = load i64, ptr %field39, align 8, !dbg !455
  %call41 = call i64 @cd_index_path(i64 %cache_dir40), !dbg !455
  %ipath = alloca i64, align 8, !dbg !455
  store i64 %call41, ptr %ipath, align 8, !dbg !455
    #dbg_declare(ptr %ipath, !441, !DIExpression(), !456)
  %call42 = call i64 @fs_file_exists(i64 %call41), !dbg !457
  %had_index = alloca i64, align 8, !dbg !457
  store i64 %call42, ptr %had_index, align 8, !dbg !457
    #dbg_declare(ptr %had_index, !442, !DIExpression(), !458)
  %s43 = load i64, ptr %s, align 8, !dbg !459, !tbaa !6
  %s.ptr44 = inttoptr i64 %s43 to ptr, !dbg !459
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !459
  %cache_dir46 = load i64, ptr %field45, align 8, !dbg !459
  %disk_idx47 = load i64, ptr %disk_idx, align 8, !dbg !459, !tbaa !6
  %ref = load ptr, ptr %disk_idx, align 8, !dbg !459, !tbaa !193
  %call48 = call i64 @cd_reload_disk_index(i64 %cache_dir46, ptr %ref), !dbg !459
  %reloaded = alloca i64, align 8, !dbg !459
  store i64 %call48, ptr %reloaded, align 8, !dbg !459
    #dbg_declare(ptr %reloaded, !443, !DIExpression(), !460)
  %not.cmp49 = icmp eq i64 %call48, 0, !dbg !459
  %not50 = zext i1 %not.cmp49 to i64, !dbg !459
  %cond51 = trunc i64 %not50 to i1, !dbg !459
  br i1 %cond51, label %then52, label %else53, !dbg !459

then52:                                           ; preds = %merge23
  %cond55 = trunc i64 %call42 to i1, !dbg !459
  br i1 %cond55, label %then56, label %else57, !dbg !459

else53:                                           ; preds = %merge23
  br label %merge54, !dbg !461

merge54:                                          ; preds = %else53, %merge58
  %ifval = phi i64 [ 0, %merge58 ], [ 0, %else53 ], !dbg !461
  %disk_idx65 = load i64, ptr %disk_idx, align 8, !dbg !461, !tbaa !6
  %ref66 = load ptr, ptr %disk_idx, align 8, !dbg !461, !tbaa !193
  %s67 = load i64, ptr %s, align 8, !dbg !461, !tbaa !6
  %s.ptr68 = inttoptr i64 %s67 to ptr, !dbg !461
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 2, !dbg !461
  %index = load i64, ptr %field69, align 8, !dbg !461
  %call70 = call i64 @cd_merge_into(ptr %ref66, i64 %index), !dbg !461
  %disk_idx71 = load i64, ptr %disk_idx, align 8, !dbg !461, !tbaa !6
  %ref72 = load ptr, ptr %disk_idx, align 8, !dbg !461, !tbaa !193
  %s73 = load i64, ptr %s, align 8, !dbg !461, !tbaa !6
  %s.ptr74 = inttoptr i64 %s73 to ptr, !dbg !461
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !461
  %index76 = load i64, ptr %field75, align 8, !dbg !461
  %call77 = call i64 @cache_index_hit_count(i64 %index76), !dbg !461
  %s78 = load i64, ptr %s, align 8, !dbg !461, !tbaa !6
  %s.ptr79 = inttoptr i64 %s78 to ptr, !dbg !461
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 2, !dbg !461
  %index81 = load i64, ptr %field80, align 8, !dbg !461
  %call82 = call i64 @cache_index_miss_count(i64 %index81), !dbg !461
  %s83 = load i64, ptr %s, align 8, !dbg !461, !tbaa !6
  %s.ptr84 = inttoptr i64 %s83 to ptr, !dbg !461
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 2, !dbg !461
  %index86 = load i64, ptr %field85, align 8, !dbg !461
  %call87 = call i64 @cache_index_eviction_count(i64 %index86), !dbg !461
  %call88 = call i64 @cache_index_set_stats(ptr %ref72, i64 %call77, i64 %call82, i64 %call87), !dbg !461
  %disk_idx89 = load i64, ptr %disk_idx, align 8, !dbg !462, !tbaa !6
  %ref90 = load ptr, ptr %disk_idx, align 8, !dbg !462, !tbaa !193
  %call91 = call i64 @cache_index_serialise(ptr %ref90), !dbg !462
  %text = alloca i64, align 8, !dbg !462
  store i64 %call91, ptr %text, align 8, !dbg !462
    #dbg_declare(ptr %text, !444, !DIExpression(), !463)
  %call92 = call i64 @fs_write_file_atomic(i64 %call41, i64 %call91), !dbg !464
  %wr = alloca i64, align 8, !dbg !464
  store i64 %call92, ptr %wr, align 8, !dbg !464
    #dbg_declare(ptr %wr, !445, !DIExpression(), !465)
  %call93 = call i64 @fs_write_ok(i64 %call92), !dbg !464
  %not.cmp94 = icmp eq i64 %call93, 0, !dbg !464
  %not95 = zext i1 %not.cmp94 to i64, !dbg !464
  %cond96 = trunc i64 %not95 to i1, !dbg !464
  br i1 %cond96, label %then97, label %else98, !dbg !464

then56:                                           ; preds = %then52
  %call59 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [99 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !459
  %s60 = load i64, ptr %s, align 8, !dbg !459, !tbaa !6
  %s.ptr61 = inttoptr i64 %s60 to ptr, !dbg !459
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 1, !dbg !459
  %cache_dir63 = load i64, ptr %field62, align 8, !dbg !459
  %call64 = call i64 @cd_release_lock(i64 %cache_dir63), !dbg !459
  ret i64 0, !dbg !461

else57:                                           ; preds = %then52
  br label %merge58, !dbg !461

merge58:                                          ; preds = %else57
  br label %merge54, !dbg !461

then97:                                           ; preds = %merge54
  %call100 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !464
  br label %merge99, !dbg !464

else98:                                           ; preds = %merge54
  br label %merge99, !dbg !464

merge99:                                          ; preds = %else98, %then97
  %ifval101 = phi i64 [ %call100, %then97 ], [ 0, %else98 ], !dbg !464
  %s102 = load i64, ptr %s, align 8, !dbg !464, !tbaa !6
  %s.ptr103 = inttoptr i64 %s102 to ptr, !dbg !464
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 1, !dbg !464
  %cache_dir105 = load i64, ptr %field104, align 8, !dbg !464
  %call106 = call i64 @cd_release_lock(i64 %cache_dir105), !dbg !464
  ret i64 %call106, !dbg !464
}

declare i64 @cache_index_set_stats(i64, i64, i64, i64)

declare i64 @cache_index_hit_count(i64)

declare i64 @cache_index_miss_count(i64)

declare i64 @cache_index_eviction_count(i64)

declare i64 @cache_index_serialise(i64)

define i64 @cache_driver_finalize(i64 %0) !dbg !466 {
entry:
  %s = alloca i64, align 8, !dbg !464
  store i64 %0, ptr %s, align 8, !dbg !464
  %s1 = load i64, ptr %s, align 8, !dbg !464, !tbaa !6
  %call = call i64 @cache_driver_finalize_with_merge(i64 %s1), !dbg !464
  ret i64 %call, !dbg !464
}

define i64 @cache_driver_enabled(i64 %0) !dbg !467 {
entry:
  %s = alloca i64, align 8, !dbg !464
  store i64 %0, ptr %s, align 8, !dbg !464
  %s1 = load i64, ptr %s, align 8, !dbg !468, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !468
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !468
  %enabled = load i64, ptr %field, align 8, !dbg !468
  ret i64 %enabled, !dbg !468
}

define i64 @cache_driver_index_loaded(i64 %0) !dbg !469 {
entry:
  %s = alloca i64, align 8, !dbg !468
  store i64 %0, ptr %s, align 8, !dbg !468
  %s1 = load i64, ptr %s, align 8, !dbg !470, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !470
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !470
  %index_loaded = load i64, ptr %field, align 8, !dbg !470
  ret i64 %index_loaded, !dbg !470
}

define i64 @cache_driver_cache_dir(i64 %0) !dbg !471 {
entry:
  %s = alloca i64, align 8, !dbg !470
  store i64 %0, ptr %s, align 8, !dbg !470
  %s1 = load i64, ptr %s, align 8, !dbg !472, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !472
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !472
  %cache_dir = load i64, ptr %field, align 8, !dbg !472
  ret i64 %cache_dir, !dbg !472
}

define i64 @cache_driver_flags_hash(i64 %0) !dbg !473 {
entry:
  %s = alloca i64, align 8, !dbg !472
  store i64 %0, ptr %s, align 8, !dbg !472
  %s1 = load i64, ptr %s, align 8, !dbg !474, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !474
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !474
  %flags_hash_str = load i64, ptr %field, align 8, !dbg !474
  ret i64 %flags_hash_str, !dbg !474
}

define i64 @cache_driver_manifests_hash(i64 %0) !dbg !475 {
entry:
  %s = alloca i64, align 8, !dbg !474
  store i64 %0, ptr %s, align 8, !dbg !474
  %s1 = load i64, ptr %s, align 8, !dbg !476, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !476
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !476
  %manifests_hash_str = load i64, ptr %field, align 8, !dbg !476
  ret i64 %manifests_hash_str, !dbg !476
}

define i64 @cache_driver_hits(i64 %0) !dbg !477 {
entry:
  %s = alloca i64, align 8, !dbg !476
  store i64 %0, ptr %s, align 8, !dbg !476
  %s1 = load i64, ptr %s, align 8, !dbg !478, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !478
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !478
  %index = load i64, ptr %field, align 8, !dbg !478
  %call = call i64 @cache_index_hit_count(i64 %index), !dbg !478
  ret i64 %call, !dbg !478
}

define i64 @cache_driver_misses(i64 %0) !dbg !479 {
entry:
  %s = alloca i64, align 8, !dbg !478
  store i64 %0, ptr %s, align 8, !dbg !478
  %s1 = load i64, ptr %s, align 8, !dbg !480, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !480
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !480
  %index = load i64, ptr %field, align 8, !dbg !480
  %call = call i64 @cache_index_miss_count(i64 %index), !dbg !480
  ret i64 %call, !dbg !480
}

define i64 @cache_driver_entries(i64 %0) !dbg !481 {
entry:
  %s = alloca i64, align 8, !dbg !480
  store i64 %0, ptr %s, align 8, !dbg !480
  %s1 = load i64, ptr %s, align 8, !dbg !482, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !482
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !482
  %index = load i64, ptr %field, align 8, !dbg !482
  %call = call i64 @cache_index_entries_count(i64 %index), !dbg !482
  ret i64 %call, !dbg !482
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/build/cache_driver.vl", directory: ".")
!2 = distinct !DISubprogram(name: "cd_concat", linkageName: "cd_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 115, column: 45, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "cd_concat3", linkageName: "cd_concat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 116, column: 57, scope: !10)
!12 = distinct !DISubprogram(name: "cd_lp", linkageName: "cd_lp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "n", scope: !12, file: !1, line: 123, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocation(line: 123, column: 5, scope: !12)
!17 = !DILocation(line: 123, scope: !12)
!18 = !DILocation(line: 124, column: 5, scope: !12)
!19 = distinct !DISubprogram(name: "cd_bool_str", linkageName: "cd_bool_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 128, column: 12, scope: !19)
!21 = !DILocation(line: 129, column: 5, scope: !19)
!22 = distinct !DISubprogram(name: "cd_index_path", linkageName: "cd_index_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 133, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "cd_objects_dir", linkageName: "cd_objects_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 137, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "cd_shard_prefix", linkageName: "cd_shard_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 147, column: 27, scope: !26)
!28 = !DILocation(line: 148, column: 5, scope: !26)
!29 = distinct !DISubprogram(name: "cd_object_shard_dir", linkageName: "cd_object_shard_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 152, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "cd_object_rel", linkageName: "cd_object_rel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "shard", scope: !31, file: !1, line: 159, type: !15)
!34 = !DILocation(line: 159, column: 5, scope: !31)
!35 = !DILocation(line: 159, scope: !31)
!36 = !DILocation(line: 160, column: 5, scope: !31)
!37 = distinct !DISubprogram(name: "cd_meta_object_rel", linkageName: "cd_meta_object_rel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "shard", scope: !37, file: !1, line: 164, type: !15)
!40 = !DILocation(line: 164, column: 5, scope: !37)
!41 = !DILocation(line: 164, scope: !37)
!42 = !DILocation(line: 165, column: 5, scope: !37)
!43 = distinct !DISubprogram(name: "cd_object_path", linkageName: "cd_object_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 169, column: 5, scope: !43)
!45 = distinct !DISubprogram(name: "cd_meta_object_path", linkageName: "cd_meta_object_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 173, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "cd_derive_meta_abs_from_ll_abs", linkageName: "cd_derive_meta_abs_from_ll_abs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50}
!49 = !DILocalVariable(name: "n", scope: !47, file: !1, line: 184, type: !15)
!50 = !DILocalVariable(name: "stem", scope: !47, file: !1, line: 186, type: !15)
!51 = !DILocation(line: 184, column: 5, scope: !47)
!52 = !DILocation(line: 184, scope: !47)
!53 = !DILocation(line: 185, column: 16, scope: !47)
!54 = !DILocation(line: 186, column: 5, scope: !47)
!55 = !DILocation(line: 186, scope: !47)
!56 = !DILocation(line: 187, column: 5, scope: !47)
!57 = distinct !DISubprogram(name: "cd_compose_flags_string", linkageName: "cd_compose_flags_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "s", scope: !57, file: !1, line: 194, type: !15)
!60 = !DILocation(line: 194, column: 5, scope: !57)
!61 = !DILocation(line: 194, scope: !57)
!62 = !DILocation(line: 195, column: 7, scope: !57)
!63 = !DILocation(line: 196, column: 7, scope: !57)
!64 = !DILocation(line: 197, column: 7, scope: !57)
!65 = !DILocation(line: 198, column: 7, scope: !57)
!66 = !DILocation(line: 199, column: 7, scope: !57)
!67 = !DILocation(line: 200, column: 7, scope: !57)
!68 = !DILocation(line: 201, column: 7, scope: !57)
!69 = !DILocation(line: 202, column: 7, scope: !57)
!70 = !DILocation(line: 203, column: 5, scope: !57)
!71 = distinct !DISubprogram(name: "cd_hash_string", linkageName: "cd_hash_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 207, column: 5, scope: !71)
!73 = distinct !DISubprogram(name: "cd_str_lt", linkageName: "cd_str_lt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76, !77, !78, !79, !80}
!75 = !DILocalVariable(name: "i", scope: !73, file: !1, line: 212, type: !15)
!76 = !DILocalVariable(name: "la", scope: !73, file: !1, line: 213, type: !15)
!77 = !DILocalVariable(name: "lb", scope: !73, file: !1, line: 214, type: !15)
!78 = !DILocalVariable(name: "lim", scope: !73, file: !1, line: 215, type: !15)
!79 = !DILocalVariable(name: "ca", scope: !73, file: !1, line: 218, type: !15)
!80 = !DILocalVariable(name: "cb", scope: !73, file: !1, line: 219, type: !15)
!81 = !DILocation(line: 212, column: 5, scope: !73)
!82 = !DILocation(line: 212, scope: !73)
!83 = !DILocation(line: 213, column: 5, scope: !73)
!84 = !DILocation(line: 213, scope: !73)
!85 = !DILocation(line: 214, column: 5, scope: !73)
!86 = !DILocation(line: 214, scope: !73)
!87 = !DILocation(line: 215, column: 5, scope: !73)
!88 = !DILocation(line: 215, scope: !73)
!89 = !DILocation(line: 216, column: 23, scope: !73)
!90 = !DILocation(line: 217, column: 5, scope: !73)
!91 = !DILocation(line: 218, column: 9, scope: !73)
!92 = !DILocation(line: 218, scope: !73)
!93 = !DILocation(line: 219, column: 9, scope: !73)
!94 = !DILocation(line: 219, scope: !73)
!95 = !DILocation(line: 224, column: 5, scope: !73)
!96 = !DILocation(line: 220, column: 22, scope: !73)
!97 = !DILocation(line: 221, column: 22, scope: !73)
!98 = !DILocation(line: 222, column: 11, scope: !73)
!99 = distinct !DISubprogram(name: "cd_dep_canonical_name", linkageName: "cd_dep_canonical_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103}
!101 = !DILocalVariable(name: "base", scope: !99, file: !1, line: 229, type: !15)
!102 = !DILocalVariable(name: "n", scope: !99, file: !1, line: 230, type: !15)
!103 = !DILocalVariable(name: "tail", scope: !99, file: !1, line: 232, type: !15)
!104 = !DILocation(line: 229, column: 5, scope: !99)
!105 = !DILocation(line: 229, scope: !99)
!106 = !DILocation(line: 230, column: 5, scope: !99)
!107 = !DILocation(line: 230, scope: !99)
!108 = !DILocation(line: 232, column: 9, scope: !99)
!109 = !DILocation(line: 232, scope: !99)
!110 = !DILocation(line: 233, column: 32, scope: !99)
!111 = !DILocation(line: 235, column: 5, scope: !99)
!112 = distinct !DISubprogram(name: "cd_sort_indices_by_name", linkageName: "cd_sort_indices_by_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125}
!114 = !DILocalVariable(name: "n", scope: !112, file: !1, line: 242, type: !15)
!115 = !DILocalVariable(name: "taken", scope: !112, file: !1, line: 243, type: !15)
!116 = !DILocalVariable(name: "ti", scope: !112, file: !1, line: 244, type: !15)
!117 = !DILocalVariable(name: "order", scope: !112, file: !1, line: 249, type: !15)
!118 = !DILocalVariable(name: "emitted", scope: !112, file: !1, line: 250, type: !15)
!119 = !DILocalVariable(name: "min_idx", scope: !112, file: !1, line: 252, type: !15)
!120 = !DILocalVariable(name: "k", scope: !112, file: !1, line: 253, type: !15)
!121 = !DILocalVariable(name: "t", scope: !112, file: !1, line: 255, type: !15)
!122 = !DILocalVariable(name: "a", scope: !112, file: !1, line: 260, type: !15)
!123 = !DILocalVariable(name: "b", scope: !112, file: !1, line: 261, type: !15)
!124 = !DILocalVariable(name: "new_taken", scope: !112, file: !1, line: 269, type: !15)
!125 = !DILocalVariable(name: "u", scope: !112, file: !1, line: 270, type: !15)
!126 = !DILocation(line: 242, column: 5, scope: !112)
!127 = !DILocation(line: 242, scope: !112)
!128 = !DILocation(line: 243, column: 5, scope: !112)
!129 = !DILocation(line: 243, scope: !112)
!130 = !DILocation(line: 244, column: 5, scope: !112)
!131 = !DILocation(line: 244, scope: !112)
!132 = !DILocation(line: 245, column: 5, scope: !112)
!133 = !DILocation(line: 247, column: 12, scope: !112)
!134 = !DILocation(line: 249, column: 5, scope: !112)
!135 = !DILocation(line: 249, scope: !112)
!136 = !DILocation(line: 250, column: 5, scope: !112)
!137 = !DILocation(line: 250, scope: !112)
!138 = !DILocation(line: 251, column: 5, scope: !112)
!139 = !DILocation(line: 252, column: 9, scope: !112)
!140 = !DILocation(line: 252, scope: !112)
!141 = !DILocation(line: 253, column: 9, scope: !112)
!142 = !DILocation(line: 253, scope: !112)
!143 = !DILocation(line: 254, column: 9, scope: !112)
!144 = !DILocation(line: 278, column: 5, scope: !112)
!145 = !DILocation(line: 255, column: 13, scope: !112)
!146 = !DILocation(line: 255, scope: !112)
!147 = !DILocation(line: 265, column: 15, scope: !112)
!148 = !DILocation(line: 262, column: 50, scope: !112)
!149 = !DILocation(line: 258, column: 29, scope: !112)
!150 = !DILocation(line: 260, column: 21, scope: !112)
!151 = !DILocation(line: 260, scope: !112)
!152 = !DILocation(line: 261, column: 21, scope: !112)
!153 = !DILocation(line: 261, scope: !112)
!154 = !DILocation(line: 267, column: 26, scope: !112)
!155 = !DILocation(line: 269, column: 9, scope: !112)
!156 = !DILocation(line: 269, scope: !112)
!157 = !DILocation(line: 270, column: 9, scope: !112)
!158 = !DILocation(line: 270, scope: !112)
!159 = !DILocation(line: 271, column: 9, scope: !112)
!160 = !DILocation(line: 275, column: 15, scope: !112)
!161 = !DILocation(line: 276, column: 17, scope: !112)
!162 = !DILocation(line: 273, column: 15, scope: !112)
!163 = distinct !DISubprogram(name: "cd_compose_deps_hash", linkageName: "cd_compose_deps_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176}
!165 = !DILocalVariable(name: "n", scope: !163, file: !1, line: 286, type: !15)
!166 = !DILocalVariable(name: "names", scope: !163, file: !1, line: 288, type: !15)
!167 = !DILocalVariable(name: "chashes", scope: !163, file: !1, line: 289, type: !15)
!168 = !DILocalVariable(name: "i", scope: !163, file: !1, line: 290, type: !15)
!169 = !DILocalVariable(name: "p", scope: !163, file: !1, line: 292, type: !15)
!170 = !DILocalVariable(name: "c", scope: !163, file: !1, line: 293, type: !15)
!171 = !DILocalVariable(name: "order", scope: !163, file: !1, line: 298, type: !15)
!172 = !DILocalVariable(name: "blob", scope: !163, file: !1, line: 299, type: !15)
!173 = !DILocalVariable(name: "k", scope: !163, file: !1, line: 300, type: !15)
!174 = !DILocalVariable(name: "idx", scope: !163, file: !1, line: 302, type: !15)
!175 = !DILocalVariable(name: "nm", scope: !163, file: !1, line: 303, type: !15)
!176 = !DILocalVariable(name: "ch", scope: !163, file: !1, line: 304, type: !15)
!177 = !DILocation(line: 286, column: 5, scope: !163)
!178 = !DILocation(line: 286, scope: !163)
!179 = !DILocation(line: 287, column: 39, scope: !163)
!180 = !DILocation(line: 288, column: 5, scope: !163)
!181 = !DILocation(line: 288, scope: !163)
!182 = !DILocation(line: 289, column: 5, scope: !163)
!183 = !DILocation(line: 289, scope: !163)
!184 = !DILocation(line: 290, column: 5, scope: !163)
!185 = !DILocation(line: 290, scope: !163)
!186 = !DILocation(line: 291, column: 5, scope: !163)
!187 = !DILocation(line: 292, column: 9, scope: !163)
!188 = !DILocation(line: 292, scope: !163)
!189 = !DILocation(line: 293, column: 9, scope: !163)
!190 = !DILocation(line: 293, scope: !163)
!191 = !DILocation(line: 296, column: 11, scope: !163)
!192 = !DILocation(line: 298, column: 5, scope: !163)
!193 = !{!194, !194, i64 0}
!194 = !{!"vela_ptr", !8, i64 0}
!195 = !DILocation(line: 298, scope: !163)
!196 = !DILocation(line: 299, column: 5, scope: !163)
!197 = !DILocation(line: 299, scope: !163)
!198 = !DILocation(line: 300, column: 5, scope: !163)
!199 = !DILocation(line: 300, scope: !163)
!200 = !DILocation(line: 301, column: 5, scope: !163)
!201 = !DILocation(line: 302, column: 9, scope: !163)
!202 = !DILocation(line: 302, scope: !163)
!203 = !DILocation(line: 303, column: 9, scope: !163)
!204 = !DILocation(line: 303, scope: !163)
!205 = !DILocation(line: 304, column: 9, scope: !163)
!206 = !DILocation(line: 304, scope: !163)
!207 = !DILocation(line: 305, column: 14, scope: !163)
!208 = !DILocation(line: 306, column: 14, scope: !163)
!209 = !DILocation(line: 307, column: 11, scope: !163)
!210 = !DILocation(line: 309, column: 5, scope: !163)
!211 = distinct !DISubprogram(name: "cd_compose_manifests_hash", linkageName: "cd_compose_manifests_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !212)
!212 = !{!213}
!213 = !DILocalVariable(name: "blob", scope: !211, file: !1, line: 318, type: !15)
!214 = !DILocation(line: 318, column: 5, scope: !211)
!215 = !DILocation(line: 318, scope: !211)
!216 = !DILocation(line: 319, column: 10, scope: !211)
!217 = !DILocation(line: 320, column: 10, scope: !211)
!218 = !DILocation(line: 321, column: 5, scope: !211)
!219 = distinct !DISubprogram(name: "cache_driver_init", linkageName: "cache_driver_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !220)
!220 = !{!221, !222, !223, !224, !225, !226, !227, !228, !229, !230, !231}
!221 = !DILocalVariable(name: "enabled", scope: !219, file: !1, line: 327, type: !15)
!222 = !DILocalVariable(name: "flags_str", scope: !219, file: !1, line: 328, type: !15)
!223 = !DILocalVariable(name: "flags_hash", scope: !219, file: !1, line: 329, type: !15)
!224 = !DILocalVariable(name: "manifests_hash", scope: !219, file: !1, line: 330, type: !15)
!225 = !DILocalVariable(name: "idx", scope: !219, file: !1, line: 331, type: !15)
!226 = !DILocalVariable(name: "loaded", scope: !219, file: !1, line: 332, type: !15)
!227 = !DILocalVariable(name: "mk", scope: !219, file: !1, line: 336, type: !15)
!228 = !DILocalVariable(name: "ipath", scope: !219, file: !1, line: 349, type: !15)
!229 = !DILocalVariable(name: "rd", scope: !219, file: !1, line: 351, type: !15)
!230 = !DILocalVariable(name: "doc", scope: !219, file: !1, line: 353, type: !15)
!231 = !DILocalVariable(name: "perr", scope: !219, file: !1, line: 354, type: !15)
!232 = !DILocation(line: 327, column: 5, scope: !219)
!233 = !DILocation(line: 327, scope: !219)
!234 = !DILocation(line: 328, column: 5, scope: !219)
!235 = !DILocation(line: 328, scope: !219)
!236 = !DILocation(line: 329, column: 5, scope: !219)
!237 = !DILocation(line: 329, scope: !219)
!238 = !DILocation(line: 330, column: 5, scope: !219)
!239 = !DILocation(line: 330, scope: !219)
!240 = !DILocation(line: 331, column: 5, scope: !219)
!241 = !DILocation(line: 331, scope: !219)
!242 = !DILocation(line: 332, column: 5, scope: !219)
!243 = !DILocation(line: 332, scope: !219)
!244 = !DILocation(line: 336, column: 9, scope: !219)
!245 = !DILocation(line: 336, scope: !219)
!246 = !DILocation(line: 357, column: 28, scope: !219)
!247 = !DILocation(line: 366, column: 5, scope: !219)
!248 = !DILocation(line: 339, column: 13, scope: !219)
!249 = !DILocation(line: 349, column: 9, scope: !219)
!250 = !DILocation(line: 349, scope: !219)
!251 = !DILocation(line: 351, column: 13, scope: !219)
!252 = !DILocation(line: 351, scope: !219)
!253 = !DILocation(line: 353, column: 17, scope: !219)
!254 = !DILocation(line: 353, scope: !219)
!255 = !DILocation(line: 354, column: 17, scope: !219)
!256 = !DILocation(line: 354, scope: !219)
!257 = distinct !DISubprogram(name: "cache_driver_compose_key", linkageName: "cache_driver_compose_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !258)
!258 = !{!259, !260, !261, !262, !263}
!259 = !DILocalVariable(name: "src_blob", scope: !257, file: !1, line: 389, type: !15)
!260 = !DILocalVariable(name: "src_hash", scope: !257, file: !1, line: 390, type: !15)
!261 = !DILocalVariable(name: "dep_only_hash", scope: !257, file: !1, line: 391, type: !15)
!262 = !DILocalVariable(name: "combined", scope: !257, file: !1, line: 395, type: !15)
!263 = !DILocalVariable(name: "dep_hash", scope: !257, file: !1, line: 397, type: !15)
!264 = !DILocation(line: 389, column: 5, scope: !257)
!265 = !DILocation(line: 389, scope: !257)
!266 = !DILocation(line: 390, column: 5, scope: !257)
!267 = !DILocation(line: 390, scope: !257)
!268 = !DILocation(line: 391, column: 5, scope: !257)
!269 = !DILocation(line: 391, scope: !257)
!270 = !DILocation(line: 395, column: 5, scope: !257)
!271 = !DILocation(line: 395, scope: !257)
!272 = !DILocation(line: 396, column: 14, scope: !257)
!273 = !DILocation(line: 397, column: 5, scope: !257)
!274 = !DILocation(line: 397, scope: !257)
!275 = !DILocation(line: 398, column: 5, scope: !257)
!276 = distinct !DISubprogram(name: "cache_driver_try_hit", linkageName: "cache_driver_try_hit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278, !279, !280, !281, !282, !283, !284, !285, !286, !287}
!278 = !DILocalVariable(name: "ks", scope: !276, file: !1, line: 415, type: !15)
!279 = !DILocalVariable(name: "pos", scope: !276, file: !1, line: 416, type: !15)
!280 = !DILocalVariable(name: "stored_rel", scope: !276, file: !1, line: 421, type: !15)
!281 = !DILocalVariable(name: "stored_abs", scope: !276, file: !1, line: 426, type: !15)
!282 = !DILocalVariable(name: "rd", scope: !276, file: !1, line: 427, type: !15)
!283 = !DILocalVariable(name: "meta_src", scope: !276, file: !1, line: 441, type: !15)
!284 = !DILocalVariable(name: "mrd", scope: !276, file: !1, line: 446, type: !15)
!285 = !DILocalVariable(name: "wr", scope: !276, file: !1, line: 451, type: !15)
!286 = !DILocalVariable(name: "mwr", scope: !276, file: !1, line: 456, type: !15)
!287 = !DILocalVariable(name: "wr", scope: !276, file: !1, line: 464, type: !15)
!288 = !DILocation(line: 414, column: 24, scope: !276)
!289 = !DILocation(line: 415, column: 5, scope: !276)
!290 = !DILocation(line: 415, scope: !276)
!291 = !DILocation(line: 416, column: 5, scope: !276)
!292 = !DILocation(line: 416, scope: !276)
!293 = !DILocation(line: 419, column: 9, scope: !276)
!294 = !DILocation(line: 421, column: 5, scope: !276)
!295 = !DILocation(line: 421, scope: !276)
!296 = !DILocation(line: 424, column: 9, scope: !276)
!297 = !DILocation(line: 426, column: 5, scope: !276)
!298 = !DILocation(line: 426, scope: !276)
!299 = !DILocation(line: 427, column: 5, scope: !276)
!300 = !DILocation(line: 427, scope: !276)
!301 = !DILocation(line: 431, column: 9, scope: !276)
!302 = !DILocation(line: 441, column: 9, scope: !276)
!303 = !DILocation(line: 441, scope: !276)
!304 = !DILocation(line: 462, column: 9, scope: !276)
!305 = !DILocation(line: 464, column: 5, scope: !276)
!306 = !DILocation(line: 464, scope: !276)
!307 = !DILocation(line: 444, column: 13, scope: !276)
!308 = !DILocation(line: 446, column: 9, scope: !276)
!309 = !DILocation(line: 446, scope: !276)
!310 = !DILocation(line: 449, column: 13, scope: !276)
!311 = !DILocation(line: 451, column: 9, scope: !276)
!312 = !DILocation(line: 451, scope: !276)
!313 = !DILocation(line: 454, column: 13, scope: !276)
!314 = !DILocation(line: 456, column: 9, scope: !276)
!315 = !DILocation(line: 456, scope: !276)
!316 = !DILocation(line: 459, column: 13, scope: !276)
!317 = !DILocation(line: 467, column: 9, scope: !276)
!318 = !DILocation(line: 470, column: 5, scope: !276)
!319 = distinct !DISubprogram(name: "cache_driver_store", linkageName: "cache_driver_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !320)
!320 = !{!321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333}
!321 = !DILocalVariable(name: "rd", scope: !319, file: !1, line: 485, type: !15)
!322 = !DILocalVariable(name: "contents", scope: !319, file: !1, line: 490, type: !15)
!323 = !DILocalVariable(name: "ks", scope: !319, file: !1, line: 491, type: !15)
!324 = !DILocalVariable(name: "digest", scope: !319, file: !1, line: 492, type: !15)
!325 = !DILocalVariable(name: "obj_rel", scope: !319, file: !1, line: 493, type: !15)
!326 = !DILocalVariable(name: "obj_abs", scope: !319, file: !1, line: 494, type: !15)
!327 = !DILocalVariable(name: "mk", scope: !319, file: !1, line: 497, type: !15)
!328 = !DILocalVariable(name: "wr", scope: !319, file: !1, line: 502, type: !15)
!329 = !DILocalVariable(name: "mrd", scope: !319, file: !1, line: 513, type: !15)
!330 = !DILocalVariable(name: "meta_obj_abs", scope: !319, file: !1, line: 515, type: !15)
!331 = !DILocalVariable(name: "mwr", scope: !319, file: !1, line: 516, type: !15)
!332 = !DILocalVariable(name: "sz", scope: !319, file: !1, line: 523, type: !15)
!333 = !DILocalVariable(name: "entry", scope: !319, file: !1, line: 524, type: !15)
!334 = !DILocation(line: 484, column: 24, scope: !319)
!335 = !DILocation(line: 485, column: 5, scope: !319)
!336 = !DILocation(line: 485, scope: !319)
!337 = !DILocation(line: 488, column: 9, scope: !319)
!338 = !DILocation(line: 490, column: 5, scope: !319)
!339 = !DILocation(line: 490, scope: !319)
!340 = !DILocation(line: 491, column: 5, scope: !319)
!341 = !DILocation(line: 491, scope: !319)
!342 = !DILocation(line: 492, column: 5, scope: !319)
!343 = !DILocation(line: 492, scope: !319)
!344 = !DILocation(line: 493, column: 5, scope: !319)
!345 = !DILocation(line: 493, scope: !319)
!346 = !DILocation(line: 494, column: 5, scope: !319)
!347 = !DILocation(line: 494, scope: !319)
!348 = !DILocation(line: 497, column: 5, scope: !319)
!349 = !DILocation(line: 497, scope: !319)
!350 = !DILocation(line: 500, column: 9, scope: !319)
!351 = !DILocation(line: 502, column: 5, scope: !319)
!352 = !DILocation(line: 502, scope: !319)
!353 = !DILocation(line: 505, column: 9, scope: !319)
!354 = !DILocation(line: 516, column: 17, scope: !319)
!355 = !DILocation(line: 523, column: 5, scope: !319)
!356 = !DILocation(line: 523, scope: !319)
!357 = !DILocation(line: 524, column: 5, scope: !319)
!358 = !DILocation(line: 524, scope: !319)
!359 = !DILocation(line: 513, column: 13, scope: !319)
!360 = !DILocation(line: 513, scope: !319)
!361 = !DILocation(line: 515, column: 17, scope: !319)
!362 = !DILocation(line: 515, scope: !319)
!363 = !DILocation(line: 516, scope: !319)
!364 = distinct !DISubprogram(name: "cd_lock_path", linkageName: "cd_lock_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!365 = !DILocation(line: 531, column: 5, scope: !364)
!366 = distinct !DISubprogram(name: "cd_lockdir_path", linkageName: "cd_lockdir_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!367 = !DILocation(line: 535, column: 5, scope: !366)
!368 = distinct !DISubprogram(name: "cd_try_acquire_lock", linkageName: "cd_try_acquire_lock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !369)
!369 = !{!370, !371, !372}
!370 = !DILocalVariable(name: "lock_dir", scope: !368, file: !1, line: 555, type: !15)
!371 = !DILocalVariable(name: "i", scope: !368, file: !1, line: 556, type: !15)
!372 = !DILocalVariable(name: "rc", scope: !368, file: !1, line: 558, type: !15)
!373 = !DILocation(line: 555, column: 5, scope: !368)
!374 = !DILocation(line: 555, scope: !368)
!375 = !DILocation(line: 556, column: 5, scope: !368)
!376 = !DILocation(line: 556, scope: !368)
!377 = !DILocation(line: 557, column: 5, scope: !368)
!378 = !DILocation(line: 558, column: 9, scope: !368)
!379 = !DILocation(line: 558, scope: !368)
!380 = !DILocation(line: 562, column: 5, scope: !368)
!381 = !DILocation(line: 559, column: 22, scope: !368)
!382 = !DILocation(line: 560, column: 11, scope: !368)
!383 = distinct !DISubprogram(name: "cd_release_lock", linkageName: "cd_release_lock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!384 = distinct !DISubprogram(name: "cd_reload_disk_index", linkageName: "cd_reload_disk_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !385)
!385 = !{!386, !387, !388, !389}
!386 = !DILocalVariable(name: "ipath", scope: !384, file: !1, line: 577, type: !15)
!387 = !DILocalVariable(name: "rd", scope: !384, file: !1, line: 579, type: !15)
!388 = !DILocalVariable(name: "doc", scope: !384, file: !1, line: 581, type: !15)
!389 = !DILocalVariable(name: "perr", scope: !384, file: !1, line: 582, type: !15)
!390 = !DILocation(line: 577, column: 5, scope: !384)
!391 = !DILocation(line: 577, scope: !384)
!392 = !DILocation(line: 578, column: 36, scope: !384)
!393 = !DILocation(line: 579, column: 5, scope: !384)
!394 = !DILocation(line: 579, scope: !384)
!395 = !DILocation(line: 580, column: 29, scope: !384)
!396 = !DILocation(line: 581, column: 5, scope: !384)
!397 = !DILocation(line: 581, scope: !384)
!398 = !DILocation(line: 582, column: 5, scope: !384)
!399 = !DILocation(line: 582, scope: !384)
!400 = !DILocation(line: 583, column: 73, scope: !384)
!401 = !DILocation(line: 585, column: 5, scope: !384)
!402 = distinct !DISubprogram(name: "cd_merge_into", linkageName: "cd_merge_into", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !403)
!403 = !{!404, !405, !406, !407, !408, !409, !410, !411, !412, !413}
!404 = !DILocalVariable(name: "n", scope: !402, file: !1, line: 595, type: !15)
!405 = !DILocalVariable(name: "i", scope: !402, file: !1, line: 596, type: !15)
!406 = !DILocalVariable(name: "src", scope: !402, file: !1, line: 598, type: !15)
!407 = !DILocalVariable(name: "flags", scope: !402, file: !1, line: 599, type: !15)
!408 = !DILocalVariable(name: "dep", scope: !402, file: !1, line: 600, type: !15)
!409 = !DILocalVariable(name: "tgt", scope: !402, file: !1, line: 601, type: !15)
!410 = !DILocalVariable(name: "path", scope: !402, file: !1, line: 602, type: !15)
!411 = !DILocalVariable(name: "sz", scope: !402, file: !1, line: 603, type: !15)
!412 = !DILocalVariable(name: "k", scope: !402, file: !1, line: 604, type: !15)
!413 = !DILocalVariable(name: "e", scope: !402, file: !1, line: 605, type: !15)
!414 = !DILocation(line: 595, column: 5, scope: !402)
!415 = !DILocation(line: 595, scope: !402)
!416 = !DILocation(line: 596, column: 5, scope: !402)
!417 = !DILocation(line: 596, scope: !402)
!418 = !DILocation(line: 597, column: 5, scope: !402)
!419 = !DILocation(line: 598, column: 9, scope: !402)
!420 = !DILocation(line: 598, scope: !402)
!421 = !DILocation(line: 599, column: 9, scope: !402)
!422 = !DILocation(line: 599, scope: !402)
!423 = !DILocation(line: 600, column: 9, scope: !402)
!424 = !DILocation(line: 600, scope: !402)
!425 = !DILocation(line: 601, column: 9, scope: !402)
!426 = !DILocation(line: 601, scope: !402)
!427 = !DILocation(line: 602, column: 9, scope: !402)
!428 = !DILocation(line: 602, scope: !402)
!429 = !DILocation(line: 603, column: 9, scope: !402)
!430 = !DILocation(line: 603, scope: !402)
!431 = !DILocation(line: 604, column: 9, scope: !402)
!432 = !DILocation(line: 604, scope: !402)
!433 = !DILocation(line: 605, column: 9, scope: !402)
!434 = !DILocation(line: 605, scope: !402)
!435 = !DILocation(line: 607, column: 11, scope: !402)
!436 = distinct !DISubprogram(name: "cache_driver_finalize_with_merge", linkageName: "cache_driver_finalize_with_merge", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !437)
!437 = !{!438, !439, !440, !441, !442, !443, !444, !445}
!438 = !DILocalVariable(name: "mk", scope: !436, file: !1, line: 629, type: !15)
!439 = !DILocalVariable(name: "have_lock", scope: !436, file: !1, line: 634, type: !15)
!440 = !DILocalVariable(name: "disk_idx", scope: !436, file: !1, line: 646, type: !15)
!441 = !DILocalVariable(name: "ipath", scope: !436, file: !1, line: 647, type: !15)
!442 = !DILocalVariable(name: "had_index", scope: !436, file: !1, line: 648, type: !15)
!443 = !DILocalVariable(name: "reloaded", scope: !436, file: !1, line: 649, type: !15)
!444 = !DILocalVariable(name: "text", scope: !436, file: !1, line: 664, type: !15)
!445 = !DILocalVariable(name: "wr", scope: !436, file: !1, line: 665, type: !15)
!446 = !DILocation(line: 628, column: 24, scope: !436)
!447 = !DILocation(line: 629, column: 5, scope: !436)
!448 = !DILocation(line: 629, scope: !436)
!449 = !DILocation(line: 632, column: 9, scope: !436)
!450 = !DILocation(line: 634, column: 5, scope: !436)
!451 = !DILocation(line: 634, scope: !436)
!452 = !DILocation(line: 639, column: 9, scope: !436)
!453 = !DILocation(line: 646, column: 5, scope: !436)
!454 = !DILocation(line: 646, scope: !436)
!455 = !DILocation(line: 647, column: 5, scope: !436)
!456 = !DILocation(line: 647, scope: !436)
!457 = !DILocation(line: 648, column: 5, scope: !436)
!458 = !DILocation(line: 648, scope: !436)
!459 = !DILocation(line: 649, column: 5, scope: !436)
!460 = !DILocation(line: 649, scope: !436)
!461 = !DILocation(line: 654, column: 13, scope: !436)
!462 = !DILocation(line: 664, column: 5, scope: !436)
!463 = !DILocation(line: 664, scope: !436)
!464 = !DILocation(line: 665, column: 5, scope: !436)
!465 = !DILocation(line: 665, scope: !436)
!466 = distinct !DISubprogram(name: "cache_driver_finalize", linkageName: "cache_driver_finalize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!467 = distinct !DISubprogram(name: "cache_driver_enabled", linkageName: "cache_driver_enabled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!468 = !DILocation(line: 681, column: 5, scope: !467)
!469 = distinct !DISubprogram(name: "cache_driver_index_loaded", linkageName: "cache_driver_index_loaded", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!470 = !DILocation(line: 685, column: 5, scope: !469)
!471 = distinct !DISubprogram(name: "cache_driver_cache_dir", linkageName: "cache_driver_cache_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!472 = !DILocation(line: 689, column: 5, scope: !471)
!473 = distinct !DISubprogram(name: "cache_driver_flags_hash", linkageName: "cache_driver_flags_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!474 = !DILocation(line: 693, column: 5, scope: !473)
!475 = distinct !DISubprogram(name: "cache_driver_manifests_hash", linkageName: "cache_driver_manifests_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!476 = !DILocation(line: 697, column: 5, scope: !475)
!477 = distinct !DISubprogram(name: "cache_driver_hits", linkageName: "cache_driver_hits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!478 = !DILocation(line: 701, column: 5, scope: !477)
!479 = distinct !DISubprogram(name: "cache_driver_misses", linkageName: "cache_driver_misses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!480 = !DILocation(line: 705, column: 5, scope: !479)
!481 = distinct !DISubprogram(name: "cache_driver_entries", linkageName: "cache_driver_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!482 = !DILocation(line: 709, column: 5, scope: !481)
