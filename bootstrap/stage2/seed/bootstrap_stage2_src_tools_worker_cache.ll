; ModuleID = 'bootstrap/stage2/src/tools/worker/cache.vl'
source_filename = "bootstrap/stage2/src/tools/worker/cache.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"\\x00\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".ll\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".ll\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer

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

declare i64 @fs_make_dir_p(i64, i64)

declare i64 @fs_write_file(i64, i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_write_ok(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

define internal i64 @worker_cache_scat2(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @worker_cache_scat3(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %c, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !11, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !11
  %c3 = load i64, ptr %c, align 8, !dbg !11, !tbaa !6
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !11
  ret i64 %call4, !dbg !11
}

define i64 @WorkerCacheLookup.__field_get_hit(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %hit = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %hit, !dbg !11
}

define i64 @WorkerCacheLookup.__field_set_hit(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @WorkerCacheLookup.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %body = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %body, !dbg !11
}

define i64 @WorkerCacheLookup.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @worker_cache_lookup_hit(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %r, align 8, !dbg !11
  %r1 = load i64, ptr %r, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %hit = load i64, ptr %field, align 8, !dbg !13
  ret i64 %hit, !dbg !13
}

define i64 @worker_cache_lookup_body(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %r, align 8, !dbg !13
  %r1 = load i64, ptr %r, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %body = load i64, ptr %field, align 8, !dbg !15
  ret i64 %body, !dbg !15
}

define i64 @WorkerCacheStats.__field_get_hits(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %hits = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %hits, !dbg !15
}

define i64 @WorkerCacheStats.__field_set_hits(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @WorkerCacheStats.__field_get_misses(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %misses = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %misses, !dbg !15
}

define i64 @WorkerCacheStats.__field_set_misses(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @WorkerCacheStats.__field_get_stores(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %stores = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %stores, !dbg !15
}

define i64 @WorkerCacheStats.__field_set_stores(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @worker_cache_stats_new() !dbg !16 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 0, ptr %field, align 8, !dbg !17
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 0, ptr %field1, align 8, !dbg !17
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 0, ptr %field2, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  ret i64 %struct.i64, !dbg !17
}

declare noalias ptr @malloc(i32)

define i64 @worker_cache_stats_hits(i64 %0) !dbg !18 {
entry:
  %s = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %s, align 8, !dbg !17
  %s1 = load i64, ptr %s, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %hits = load i64, ptr %field, align 8, !dbg !19
  ret i64 %hits, !dbg !19
}

define i64 @worker_cache_stats_misses(i64 %0) !dbg !20 {
entry:
  %s = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %s, align 8, !dbg !19
  %s1 = load i64, ptr %s, align 8, !dbg !21, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  %misses = load i64, ptr %field, align 8, !dbg !21
  ret i64 %misses, !dbg !21
}

define i64 @worker_cache_stats_stores(i64 %0) !dbg !22 {
entry:
  %s = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %s, align 8, !dbg !21
  %s1 = load i64, ptr %s, align 8, !dbg !23, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !23
  %stores = load i64, ptr %field, align 8, !dbg !23
  ret i64 %stores, !dbg !23
}

define i64 @worker_cache_stats_inc_hits(i64 %0) !dbg !24 {
entry:
  %s = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %s, align 8, !dbg !23
  %s1 = load i64, ptr %s, align 8, !dbg !25, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %hits = load i64, ptr %field, align 8, !dbg !25
  %add = add i64 %hits, 1, !dbg !25
  %s2 = load i64, ptr %s, align 8, !dbg !25, !tbaa !6
  %s.ptr3 = inttoptr i64 %s2 to ptr, !dbg !25
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !25
  store i64 %add, ptr %field4, align 8, !dbg !25
  ret i64 %add, !dbg !25
}

define i64 @worker_cache_stats_inc_misses(i64 %0) !dbg !26 {
entry:
  %s = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %s, align 8, !dbg !25
  %s1 = load i64, ptr %s, align 8, !dbg !27, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  %misses = load i64, ptr %field, align 8, !dbg !27
  %add = add i64 %misses, 1, !dbg !27
  %s2 = load i64, ptr %s, align 8, !dbg !27, !tbaa !6
  %s.ptr3 = inttoptr i64 %s2 to ptr, !dbg !27
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !27
  store i64 %add, ptr %field4, align 8, !dbg !27
  ret i64 %add, !dbg !27
}

define i64 @worker_cache_stats_inc_stores(i64 %0) !dbg !28 {
entry:
  %s = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %s, align 8, !dbg !27
  %s1 = load i64, ptr %s, align 8, !dbg !29, !tbaa !6
  %s.ptr = inttoptr i64 %s1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !29
  %stores = load i64, ptr %field, align 8, !dbg !29
  %add = add i64 %stores, 1, !dbg !29
  %s2 = load i64, ptr %s, align 8, !dbg !29, !tbaa !6
  %s.ptr3 = inttoptr i64 %s2 to ptr, !dbg !29
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !29
  store i64 %add, ptr %field4, align 8, !dbg !29
  ret i64 %add, !dbg !29
}

define i64 @worker_cache_compute_key(i64 %0, i64 %1) !dbg !30 {
entry:
  %source_body = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %source_body, align 8, !dbg !29
  %velac_path = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %velac_path, align 8, !dbg !29
  %sep = alloca i64, align 8, !dbg !36
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %sep, align 8, !dbg !36
    #dbg_declare(ptr %sep, !32, !DIExpression(), !37)
  %source_body1 = load i64, ptr %source_body, align 8, !dbg !38, !tbaa !6
  %velac_path2 = load i64, ptr %velac_path, align 8, !dbg !38, !tbaa !6
  %call = call i64 @worker_cache_scat3(i64 %source_body1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %velac_path2), !dbg !38
  %mixed = alloca i64, align 8, !dbg !38
  store i64 %call, ptr %mixed, align 8, !dbg !38
    #dbg_declare(ptr %mixed, !34, !DIExpression(), !39)
  %call3 = call i64 @hash_util_fnv1a64(i64 %call), !dbg !40
  %h = alloca i64, align 8, !dbg !40
  store i64 %call3, ptr %h, align 8, !dbg !40
    #dbg_declare(ptr %h, !35, !DIExpression(), !41)
  %call4 = call i64 @hash_util_i64_to_hex16(i64 %call3), !dbg !42
  ret i64 %call4, !dbg !42
}

declare i64 @hash_util_fnv1a64(i64)

declare i64 @hash_util_i64_to_hex16(i64)

define i64 @worker_cache_path(i64 %0, i64 %1) !dbg !43 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %cache_dir, align 8, !dbg !42
  %key = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %key, align 8, !dbg !42
  %key1 = load i64, ptr %key, align 8, !dbg !42, !tbaa !6
  %call = call i64 @len(i64 %key1), !dbg !42
  %lt = icmp slt i64 %call, 16, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  %cache_dir2 = load i64, ptr %cache_dir, align 8, !dbg !48, !tbaa !6
  %key3 = load i64, ptr %key, align 8, !dbg !48, !tbaa !6
  %call4 = call i64 @worker_cache_scat2(i64 %key3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !48
  %call5 = call i64 @fs_path_join(i64 %cache_dir2, i64 %call4), !dbg !48
  ret i64 %call5, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %key6 = load i64, ptr %key, align 8, !dbg !49, !tbaa !6
  %call7 = call i64 @slice(i64 %key6, i64 0, i64 2), !dbg !49
  %fanout = alloca i64, align 8, !dbg !49
  store i64 %call7, ptr %fanout, align 8, !dbg !49
    #dbg_declare(ptr %fanout, !45, !DIExpression(), !50)
  %key8 = load i64, ptr %key, align 8, !dbg !51, !tbaa !6
  %call9 = call i64 @slice(i64 %key8, i64 2, i64 16), !dbg !51
  %rest = alloca i64, align 8, !dbg !51
  store i64 %call9, ptr %rest, align 8, !dbg !51
    #dbg_declare(ptr %rest, !46, !DIExpression(), !52)
  %cache_dir10 = load i64, ptr %cache_dir, align 8, !dbg !53, !tbaa !6
  %call11 = call i64 @fs_path_join(i64 %cache_dir10, i64 %call7), !dbg !53
  %dir = alloca i64, align 8, !dbg !53
  store i64 %call11, ptr %dir, align 8, !dbg !53
    #dbg_declare(ptr %dir, !47, !DIExpression(), !54)
  %call12 = call i64 @worker_cache_scat2(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !55
  %call13 = call i64 @fs_path_join(i64 %call11, i64 %call12), !dbg !55
  ret i64 %call13, !dbg !55
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @worker_cache_fanout_dir(i64 %0, i64 %1) !dbg !56 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %cache_dir, align 8, !dbg !55
  %key = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %key, align 8, !dbg !55
  %key1 = load i64, ptr %key, align 8, !dbg !55, !tbaa !6
  %call = call i64 @len(i64 %key1), !dbg !55
  %lt = icmp slt i64 %call, 16, !dbg !55
  %lt.i64 = zext i1 %lt to i64, !dbg !55
  %cond = trunc i64 %lt.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  %cache_dir2 = load i64, ptr %cache_dir, align 8, !dbg !57, !tbaa !6
  ret i64 %cache_dir2, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %cache_dir3 = load i64, ptr %cache_dir, align 8, !dbg !58, !tbaa !6
  %key4 = load i64, ptr %key, align 8, !dbg !58, !tbaa !6
  %call5 = call i64 @slice(i64 %key4, i64 0, i64 2), !dbg !58
  %call6 = call i64 @fs_path_join(i64 %cache_dir3, i64 %call5), !dbg !58
  ret i64 %call6, !dbg !58
}

define i64 @worker_cache_lookup(i64 %0, i64 %1) !dbg !59 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %cache_dir, align 8, !dbg !58
  %key = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %key, align 8, !dbg !58
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !58, !tbaa !6
  %call = call i64 @len(i64 %cache_dir1), !dbg !58
  %eq = icmp eq i64 %call, 0, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !63
  store i64 0, ptr %field, align 8, !dbg !63
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !63
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !63
  ret i64 %struct.i64, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %cache_dir3 = load i64, ptr %cache_dir, align 8, !dbg !64, !tbaa !6
  %key4 = load i64, ptr %key, align 8, !dbg !64, !tbaa !6
  %call5 = call i64 @worker_cache_path(i64 %cache_dir3, i64 %key4), !dbg !64
  %path = alloca i64, align 8, !dbg !64
  store i64 %call5, ptr %path, align 8, !dbg !64
    #dbg_declare(ptr %path, !61, !DIExpression(), !65)
  %call6 = call i64 @fs_read_file(i64 %call5), !dbg !66
  %rd = alloca i64, align 8, !dbg !66
  store i64 %call6, ptr %rd, align 8, !dbg !66
    #dbg_declare(ptr %rd, !62, !DIExpression(), !67)
  %call7 = call i64 @fs_read_ok(i64 %call6), !dbg !66
  %not.cmp = icmp eq i64 %call7, 0, !dbg !66
  %not = zext i1 %not.cmp to i64, !dbg !66
  %cond8 = trunc i64 %not to i1, !dbg !66
  br i1 %cond8, label %then9, label %else10, !dbg !66

then9:                                            ; preds = %merge
  %struct12 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct12, i32 0, i32 0, !dbg !68
  store i64 0, ptr %field13, align 8, !dbg !68
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct12, i32 0, i32 1, !dbg !68
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !68
  %struct.i6415 = ptrtoint ptr %struct12 to i64, !dbg !68
  ret i64 %struct.i6415, !dbg !68

else10:                                           ; preds = %merge
  br label %merge11, !dbg !68

merge11:                                          ; preds = %else10
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !69
  store i64 1, ptr %field17, align 8, !dbg !69
  %call18 = call i64 @fs_read_contents(i64 %call6), !dbg !69
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !69
  store i64 %call18, ptr %field19, align 8, !dbg !69
  %struct.i6420 = ptrtoint ptr %struct16 to i64, !dbg !69
  ret i64 %struct.i6420, !dbg !69
}

define i64 @worker_cache_store(i64 %0, i64 %1, i64 %2) !dbg !70 {
entry:
  %cache_dir = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %cache_dir, align 8, !dbg !69
  %key = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %key, align 8, !dbg !69
  %body = alloca i64, align 8, !dbg !69
  store i64 %2, ptr %body, align 8, !dbg !69
  %cache_dir1 = load i64, ptr %cache_dir, align 8, !dbg !69, !tbaa !6
  %call = call i64 @len(i64 %cache_dir1), !dbg !69
  %eq = icmp eq i64 %call, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i64 0, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %cache_dir2 = load i64, ptr %cache_dir, align 8, !dbg !77, !tbaa !6
  %key3 = load i64, ptr %key, align 8, !dbg !77, !tbaa !6
  %call4 = call i64 @worker_cache_fanout_dir(i64 %cache_dir2, i64 %key3), !dbg !77
  %dir = alloca i64, align 8, !dbg !77
  store i64 %call4, ptr %dir, align 8, !dbg !77
    #dbg_declare(ptr %dir, !72, !DIExpression(), !78)
  %call5 = call i64 @fs_make_dir_p(i64 %call4, i64 448), !dbg !79
  %mk = alloca i64, align 8, !dbg !79
  store i64 %call5, ptr %mk, align 8, !dbg !79
    #dbg_declare(ptr %mk, !73, !DIExpression(), !80)
  %call6 = call i64 @fs_write_ok(i64 %call5), !dbg !79
  %not.cmp = icmp eq i64 %call6, 0, !dbg !79
  %not = zext i1 %not.cmp to i64, !dbg !79
  %cond7 = trunc i64 %not to i1, !dbg !79
  br i1 %cond7, label %then8, label %else9, !dbg !79

then8:                                            ; preds = %merge
  ret i64 0, !dbg !81

else9:                                            ; preds = %merge
  br label %merge10, !dbg !81

merge10:                                          ; preds = %else9
  %cache_dir11 = load i64, ptr %cache_dir, align 8, !dbg !82, !tbaa !6
  %key12 = load i64, ptr %key, align 8, !dbg !82, !tbaa !6
  %call13 = call i64 @worker_cache_path(i64 %cache_dir11, i64 %key12), !dbg !82
  %path = alloca i64, align 8, !dbg !82
  store i64 %call13, ptr %path, align 8, !dbg !82
    #dbg_declare(ptr %path, !74, !DIExpression(), !83)
  %body14 = load i64, ptr %body, align 8, !dbg !84, !tbaa !6
  %call15 = call i64 @fs_write_file(i64 %call13, i64 %body14), !dbg !84
  %wr = alloca i64, align 8, !dbg !84
  store i64 %call15, ptr %wr, align 8, !dbg !84
    #dbg_declare(ptr %wr, !75, !DIExpression(), !85)
  %call16 = call i64 @fs_write_ok(i64 %call15), !dbg !84
  %not.cmp17 = icmp eq i64 %call16, 0, !dbg !84
  %not18 = zext i1 %not.cmp17 to i64, !dbg !84
  %cond19 = trunc i64 %not18 to i1, !dbg !84
  br i1 %cond19, label %then20, label %else21, !dbg !84

then20:                                           ; preds = %merge10
  ret i64 0, !dbg !86

else21:                                           ; preds = %merge10
  br label %merge22, !dbg !86

merge22:                                          ; preds = %else21
  ret i64 1, !dbg !87
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/worker/cache.vl", directory: ".")
!2 = distinct !DISubprogram(name: "worker_cache_scat2", linkageName: "worker_cache_scat2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 43, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "worker_cache_scat3", linkageName: "worker_cache_scat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 47, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "worker_cache_lookup_hit", linkageName: "worker_cache_lookup_hit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 57, column: 62, scope: !12)
!14 = distinct !DISubprogram(name: "worker_cache_lookup_body", linkageName: "worker_cache_lookup_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 58, column: 65, scope: !14)
!16 = distinct !DISubprogram(name: "worker_cache_stats_new", linkageName: "worker_cache_stats_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 69, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "worker_cache_stats_hits", linkageName: "worker_cache_stats_hits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 72, column: 60, scope: !18)
!20 = distinct !DISubprogram(name: "worker_cache_stats_misses", linkageName: "worker_cache_stats_misses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 73, column: 62, scope: !20)
!22 = distinct !DISubprogram(name: "worker_cache_stats_stores", linkageName: "worker_cache_stats_stores", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 74, column: 62, scope: !22)
!24 = distinct !DISubprogram(name: "worker_cache_stats_inc_hits", linkageName: "worker_cache_stats_inc_hits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 77, column: 12, scope: !24)
!26 = distinct !DISubprogram(name: "worker_cache_stats_inc_misses", linkageName: "worker_cache_stats_inc_misses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 80, column: 14, scope: !26)
!28 = distinct !DISubprogram(name: "worker_cache_stats_inc_stores", linkageName: "worker_cache_stats_inc_stores", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 83, column: 14, scope: !28)
!30 = distinct !DISubprogram(name: "worker_cache_compute_key", linkageName: "worker_cache_compute_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !34, !35}
!32 = !DILocalVariable(name: "sep", scope: !30, file: !1, line: 93, type: !33)
!33 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!34 = !DILocalVariable(name: "mixed", scope: !30, file: !1, line: 94, type: !33)
!35 = !DILocalVariable(name: "h", scope: !30, file: !1, line: 95, type: !33)
!36 = !DILocation(line: 93, column: 5, scope: !30)
!37 = !DILocation(line: 93, scope: !30)
!38 = !DILocation(line: 94, column: 5, scope: !30)
!39 = !DILocation(line: 94, scope: !30)
!40 = !DILocation(line: 95, column: 5, scope: !30)
!41 = !DILocation(line: 95, scope: !30)
!42 = !DILocation(line: 96, column: 5, scope: !30)
!43 = distinct !DISubprogram(name: "worker_cache_path", linkageName: "worker_cache_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47}
!45 = !DILocalVariable(name: "fanout", scope: !43, file: !1, line: 109, type: !33)
!46 = !DILocalVariable(name: "rest", scope: !43, file: !1, line: 110, type: !33)
!47 = !DILocalVariable(name: "dir", scope: !43, file: !1, line: 111, type: !33)
!48 = !DILocation(line: 107, column: 9, scope: !43)
!49 = !DILocation(line: 109, column: 5, scope: !43)
!50 = !DILocation(line: 109, scope: !43)
!51 = !DILocation(line: 110, column: 5, scope: !43)
!52 = !DILocation(line: 110, scope: !43)
!53 = !DILocation(line: 111, column: 5, scope: !43)
!54 = !DILocation(line: 111, scope: !43)
!55 = !DILocation(line: 112, column: 5, scope: !43)
!56 = distinct !DISubprogram(name: "worker_cache_fanout_dir", linkageName: "worker_cache_fanout_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 118, column: 9, scope: !56)
!58 = !DILocation(line: 120, column: 5, scope: !56)
!59 = distinct !DISubprogram(name: "worker_cache_lookup", linkageName: "worker_cache_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62}
!61 = !DILocalVariable(name: "path", scope: !59, file: !1, line: 129, type: !33)
!62 = !DILocalVariable(name: "rd", scope: !59, file: !1, line: 130, type: !33)
!63 = !DILocation(line: 127, column: 9, scope: !59)
!64 = !DILocation(line: 129, column: 5, scope: !59)
!65 = !DILocation(line: 129, scope: !59)
!66 = !DILocation(line: 130, column: 5, scope: !59)
!67 = !DILocation(line: 130, scope: !59)
!68 = !DILocation(line: 132, column: 9, scope: !59)
!69 = !DILocation(line: 134, column: 5, scope: !59)
!70 = distinct !DISubprogram(name: "worker_cache_store", linkageName: "worker_cache_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74, !75}
!72 = !DILocalVariable(name: "dir", scope: !70, file: !1, line: 143, type: !33)
!73 = !DILocalVariable(name: "mk", scope: !70, file: !1, line: 144, type: !33)
!74 = !DILocalVariable(name: "path", scope: !70, file: !1, line: 148, type: !33)
!75 = !DILocalVariable(name: "wr", scope: !70, file: !1, line: 149, type: !33)
!76 = !DILocation(line: 141, column: 9, scope: !70)
!77 = !DILocation(line: 143, column: 5, scope: !70)
!78 = !DILocation(line: 143, scope: !70)
!79 = !DILocation(line: 144, column: 5, scope: !70)
!80 = !DILocation(line: 144, scope: !70)
!81 = !DILocation(line: 146, column: 9, scope: !70)
!82 = !DILocation(line: 148, column: 5, scope: !70)
!83 = !DILocation(line: 148, scope: !70)
!84 = !DILocation(line: 149, column: 5, scope: !70)
!85 = !DILocation(line: 149, scope: !70)
!86 = !DILocation(line: 151, column: 9, scope: !70)
!87 = !DILocation(line: 153, column: 5, scope: !70)
