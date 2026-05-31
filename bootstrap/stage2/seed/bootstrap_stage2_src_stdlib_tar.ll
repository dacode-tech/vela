; ModuleID = 'bootstrap/stage2/src/stdlib/tar.vl'
source_filename = "bootstrap/stage2/src/stdlib/tar.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.4 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"tar: archive exceeds max size: \00" }>
@.vstr.5 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"tar: input length not a multiple of 512: \00" }>
@.vstr.6 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"tar: truncated header block\00" }>
@.vstr.7 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"tar: bad magic (not ustar)\00" }>
@.vstr.8 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"tar: bad mode field (octal parse failed)\00" }>
@.vstr.9 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"tar: bad size field (octal parse failed)\00" }>
@.vstr.10 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"tar: entry exceeds max size: \00" }>
@.vstr.11 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"tar: bad checksum field (octal parse failed)\00" }>
@.vstr.12 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"tar: header checksum mismatch (got=\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", want=\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.15 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"tar: long names not supported (PAX/GNU extension)\00" }>
@.vstr.16 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"tar: long names not supported (PAX/GNU extension)\00" }>
@.vstr.17 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"tar: truncated data block\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"tar: entry count exceeds max: \00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @tar_max_entry_size() !dbg !2 {
entry:
  ret i64 67108864, !dbg !5
}

define i64 @tar_max_archive_size() !dbg !6 {
entry:
  ret i64 268435456, !dbg !7
}

define i64 @tar_max_entries() !dbg !8 {
entry:
  ret i64 16384, !dbg !9
}

define i64 @tar_block_size() !dbg !10 {
entry:
  ret i64 512, !dbg !11
}

define i64 @TarEntry.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %name = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %name, !dbg !11
}

define i64 @TarEntry.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarEntry.__field_get_typeflag(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %typeflag = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %typeflag, !dbg !11
}

define i64 @TarEntry.__field_set_typeflag(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarEntry.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  %size = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %size, !dbg !11
}

define i64 @TarEntry.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarEntry.__field_get_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !11
  %mode = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %mode, !dbg !11
}

define i64 @TarEntry.__field_set_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarEntry.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !11
  %body = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %body, !dbg !11
}

define i64 @TarEntry.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarArchive.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %ok = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %ok, !dbg !11
}

define i64 @TarArchive.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarArchive.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  %error_msg = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %error_msg, !dbg !11
}

define i64 @TarArchive.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarArchive.__field_get_entry_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  %entry_count = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %entry_count, !dbg !11
}

define i64 @TarArchive.__field_set_entry_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarArchive.__field_get_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !11
  %names = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %names, !dbg !11
}

define i64 @TarArchive.__field_set_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarArchive.__field_get_typeflags(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !11
  %typeflags = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %typeflags, !dbg !11
}

define i64 @TarArchive.__field_set_typeflags(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarArchive.__field_get_sizes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !11
  %sizes = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %sizes, !dbg !11
}

define i64 @TarArchive.__field_set_sizes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarArchive.__field_get_modes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !11
  %modes = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %modes, !dbg !11
}

define i64 @TarArchive.__field_set_modes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @TarArchive.__field_get_bodies(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !11
  %bodies = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %bodies, !dbg !11
}

define i64 @TarArchive.__field_set_bodies(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !11
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @tar_archive_err(i64 %0) !dbg !12 {
entry:
  %msg = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %msg, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 0, ptr %field, align 8, !dbg !13
  %msg1 = load i64, ptr %msg, align 8, !dbg !13, !tbaa !14
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 %msg1, ptr %field2, align 8, !dbg !13
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 0, ptr %field3, align 8, !dbg !13
  %call = call i64 @List.new(), !dbg !13
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 %call, ptr %field4, align 8, !dbg !13
  %call5 = call i64 @List.new(), !dbg !13
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 %call5, ptr %field6, align 8, !dbg !13
  %call7 = call i64 @List.new(), !dbg !13
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !13
  store i64 %call7, ptr %field8, align 8, !dbg !13
  %call9 = call i64 @List.new(), !dbg !13
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !13
  store i64 %call9, ptr %field10, align 8, !dbg !13
  %call11 = call i64 @List.new(), !dbg !13
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !13
  store i64 %call11, ptr %field12, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @tar_archive_ok() !dbg !18 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 1, ptr %field, align 8, !dbg !19
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !19
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 0, ptr %field2, align 8, !dbg !19
  %call = call i64 @List.new(), !dbg !19
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !19
  store i64 %call, ptr %field3, align 8, !dbg !19
  %call4 = call i64 @List.new(), !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !19
  store i64 %call4, ptr %field5, align 8, !dbg !19
  %call6 = call i64 @List.new(), !dbg !19
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !19
  store i64 %call6, ptr %field7, align 8, !dbg !19
  %call8 = call i64 @List.new(), !dbg !19
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !19
  store i64 %call8, ptr %field9, align 8, !dbg !19
  %call10 = call i64 @List.new(), !dbg !19
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !19
  store i64 %call10, ptr %field11, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  ret i64 %struct.i64, !dbg !19
}

define i64 @tar_archive_ok_flag(i64 %0) !dbg !20 {
entry:
  %a = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %a, align 8, !dbg !19
  %a1 = load i64, ptr %a, align 8, !dbg !21, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %ok = load i64, ptr %field, align 8, !dbg !21
  ret i64 %ok, !dbg !21
}

define i64 @tar_archive_error_msg(i64 %0) !dbg !22 {
entry:
  %a = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %a, align 8, !dbg !21
  %a1 = load i64, ptr %a, align 8, !dbg !23, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !23
  %error_msg = load i64, ptr %field, align 8, !dbg !23
  ret i64 %error_msg, !dbg !23
}

define i64 @tar_archive_entry_count(i64 %0) !dbg !24 {
entry:
  %a = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %a, align 8, !dbg !23
  %a1 = load i64, ptr %a, align 8, !dbg !25, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !25
  %entry_count = load i64, ptr %field, align 8, !dbg !25
  ret i64 %entry_count, !dbg !25
}

define i64 @tar_archive_entry_name(i64 %0, i64 %1) !dbg !26 {
entry:
  %a = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %a, align 8, !dbg !25
  %i = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %i, align 8, !dbg !25
  %a1 = load i64, ptr %a, align 8, !dbg !31, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !31
  %names = load i64, ptr %field, align 8, !dbg !31
  %names2 = alloca i64, align 8, !dbg !31
  store i64 %names, ptr %names2, align 8, !dbg !31
    #dbg_declare(ptr %names2, !28, !DIExpression(), !32)
  %i3 = load i64, ptr %i, align 8, !dbg !33, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %names, i64 %i3), !dbg !33
  %x = alloca i64, align 8, !dbg !33
  store i64 %tget, ptr %x, align 8, !dbg !33
    #dbg_declare(ptr %x, !30, !DIExpression(), !34)
  ret i64 %tget, !dbg !35
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @tar_archive_entry_typeflag(i64 %0, i64 %1) !dbg !36 {
entry:
  %a = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %a, align 8, !dbg !35
  %i = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %i, align 8, !dbg !35
  %a1 = load i64, ptr %a, align 8, !dbg !40, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !40
  %typeflags = load i64, ptr %field, align 8, !dbg !40
  %flags = alloca i64, align 8, !dbg !40
  store i64 %typeflags, ptr %flags, align 8, !dbg !40
    #dbg_declare(ptr %flags, !38, !DIExpression(), !41)
  %i2 = load i64, ptr %i, align 8, !dbg !42, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %typeflags, i64 %i2), !dbg !42
  %x = alloca i64, align 8, !dbg !42
  store i64 %tget, ptr %x, align 8, !dbg !42
    #dbg_declare(ptr %x, !39, !DIExpression(), !43)
  ret i64 %tget, !dbg !44
}

define i64 @tar_archive_entry_size(i64 %0, i64 %1) !dbg !45 {
entry:
  %a = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %a, align 8, !dbg !44
  %i = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %i, align 8, !dbg !44
  %a1 = load i64, ptr %a, align 8, !dbg !49, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !49
  %sizes = load i64, ptr %field, align 8, !dbg !49
  %sizes2 = alloca i64, align 8, !dbg !49
  store i64 %sizes, ptr %sizes2, align 8, !dbg !49
    #dbg_declare(ptr %sizes2, !47, !DIExpression(), !50)
  %i3 = load i64, ptr %i, align 8, !dbg !51, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %sizes, i64 %i3), !dbg !51
  %x = alloca i64, align 8, !dbg !51
  store i64 %tget, ptr %x, align 8, !dbg !51
    #dbg_declare(ptr %x, !48, !DIExpression(), !52)
  ret i64 %tget, !dbg !53
}

define i64 @tar_archive_entry_mode(i64 %0, i64 %1) !dbg !54 {
entry:
  %a = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %a, align 8, !dbg !53
  %i = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %i, align 8, !dbg !53
  %a1 = load i64, ptr %a, align 8, !dbg !58, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !58
  %modes = load i64, ptr %field, align 8, !dbg !58
  %modes2 = alloca i64, align 8, !dbg !58
  store i64 %modes, ptr %modes2, align 8, !dbg !58
    #dbg_declare(ptr %modes2, !56, !DIExpression(), !59)
  %i3 = load i64, ptr %i, align 8, !dbg !60, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %modes, i64 %i3), !dbg !60
  %x = alloca i64, align 8, !dbg !60
  store i64 %tget, ptr %x, align 8, !dbg !60
    #dbg_declare(ptr %x, !57, !DIExpression(), !61)
  ret i64 %tget, !dbg !62
}

define i64 @tar_archive_entry_body(i64 %0, i64 %1) !dbg !63 {
entry:
  %a = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %a, align 8, !dbg !62
  %i = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %i, align 8, !dbg !62
  %a1 = load i64, ptr %a, align 8, !dbg !67, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !67
  %bodies = load i64, ptr %field, align 8, !dbg !67
  %bodies2 = alloca i64, align 8, !dbg !67
  store i64 %bodies, ptr %bodies2, align 8, !dbg !67
    #dbg_declare(ptr %bodies2, !65, !DIExpression(), !68)
  %i3 = load i64, ptr %i, align 8, !dbg !69, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %bodies, i64 %i3), !dbg !69
  %x = alloca i64, align 8, !dbg !69
  store i64 %tget, ptr %x, align 8, !dbg !69
    #dbg_declare(ptr %x, !66, !DIExpression(), !70)
  ret i64 %tget, !dbg !71
}

define i64 @tar_entry_is_regular(i64 %0) !dbg !72 {
entry:
  %typeflag = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %typeflag, align 8, !dbg !71
  %typeflag1 = load i64, ptr %typeflag, align 8, !dbg !71, !tbaa !14
  %eq = icmp eq i64 %typeflag1, 0, !dbg !71
  %eq.i64 = zext i1 %eq to i64, !dbg !71
  %cond = trunc i64 %eq.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

then:                                             ; preds = %entry
  ret i64 1, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  %typeflag2 = load i64, ptr %typeflag, align 8, !dbg !73, !tbaa !14
  %eq3 = icmp eq i64 %typeflag2, 48, !dbg !73
  %eq.i644 = zext i1 %eq3 to i64, !dbg !73
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !73
  br i1 %cond5, label %then6, label %else7, !dbg !73

then6:                                            ; preds = %merge
  ret i64 1, !dbg !74

else7:                                            ; preds = %merge
  br label %merge8, !dbg !74

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !75
}

define i64 @tar_entry_is_dir(i64 %0) !dbg !76 {
entry:
  %typeflag = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %typeflag, align 8, !dbg !75
  %typeflag1 = load i64, ptr %typeflag, align 8, !dbg !75, !tbaa !14
  %eq = icmp eq i64 %typeflag1, 53, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret i64 1, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  ret i64 0, !dbg !78
}

define i64 @tar_name_is_safe(i64 %0) !dbg !79 {
entry:
  %name = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %name, align 8, !dbg !78
  %name1 = load i64, ptr %name, align 8, !dbg !89, !tbaa !14
  %call = call i64 @len(i64 %name1), !dbg !89
  %orig_n = alloca i64, align 8, !dbg !89
  store i64 %call, ptr %orig_n, align 8, !dbg !89
    #dbg_declare(ptr %orig_n, !81, !DIExpression(), !90)
  %eq = icmp eq i64 %call, 0, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i64 0, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call, 255, !dbg !91
  %gt.i64 = zext i1 %gt to i64, !dbg !91
  %cond2 = trunc i64 %gt.i64 to i1, !dbg !91
  br i1 %cond2, label %then3, label %else4, !dbg !91

then3:                                            ; preds = %merge
  ret i64 0, !dbg !92

else4:                                            ; preds = %merge
  br label %merge5, !dbg !92

merge5:                                           ; preds = %else4
  %name6 = load i64, ptr %name, align 8, !dbg !92, !tbaa !14
  %chr = call i64 @byte_at(i64 %name6, i64 0), !dbg !92
  %eq7 = icmp eq i64 %chr, 47, !dbg !92
  %eq.i648 = zext i1 %eq7 to i64, !dbg !92
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !92
  br i1 %cond9, label %then10, label %else11, !dbg !92

then10:                                           ; preds = %merge5
  ret i64 0, !dbg !93

else11:                                           ; preds = %merge5
  br label %merge12, !dbg !93

merge12:                                          ; preds = %else11
  %n = alloca i64, align 8, !dbg !94
  store i64 %call, ptr %n, align 8, !dbg !94, !tbaa !14
    #dbg_declare(ptr %n, !82, !DIExpression(), !95)
  %name13 = load i64, ptr %name, align 8, !dbg !94, !tbaa !14
  %n14 = load i64, ptr %n, align 8, !dbg !94, !tbaa !14
  %sub = sub i64 %n14, 1, !dbg !94
  %chr15 = call i64 @byte_at(i64 %name13, i64 %sub), !dbg !94
  %eq16 = icmp eq i64 %chr15, 47, !dbg !94
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !94
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !94
  br i1 %cond18, label %then19, label %else20, !dbg !94

then19:                                           ; preds = %merge12
  %n22 = load i64, ptr %n, align 8, !dbg !96, !tbaa !14
  %sub23 = sub i64 %n22, 1, !dbg !96
  store i64 %sub23, ptr %n, align 8, !dbg !96, !tbaa !14
  %n24 = load i64, ptr %n, align 8, !dbg !96, !tbaa !14
  %eq25 = icmp eq i64 %n24, 0, !dbg !96
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !96
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !96
  br i1 %cond27, label %then28, label %else29, !dbg !96

else20:                                           ; preds = %merge12
  br label %merge21, !dbg !97

merge21:                                          ; preds = %else20, %merge30
  %ifval = phi i64 [ 0, %merge30 ], [ 0, %else20 ], !dbg !97
  %seg_start = alloca i64, align 8, !dbg !98
  store i64 0, ptr %seg_start, align 8, !dbg !98, !tbaa !14
    #dbg_declare(ptr %seg_start, !83, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100, !tbaa !14
    #dbg_declare(ptr %i, !84, !DIExpression(), !101)
  br label %while.cond, !dbg !102

then28:                                           ; preds = %then19
  ret i64 0, !dbg !97

else29:                                           ; preds = %then19
  br label %merge30, !dbg !97

merge30:                                          ; preds = %else29
  br label %merge21, !dbg !97

while.cond:                                       ; preds = %merge63, %merge21
  %i31 = load i64, ptr %i, align 8, !dbg !102, !tbaa !14
  %n32 = load i64, ptr %n, align 8, !dbg !102, !tbaa !14
  %le = icmp sle i64 %i31, %n32, !dbg !102
  %le.i64 = zext i1 %le to i64, !dbg !102
  %cond33 = trunc i64 %le.i64 to i1, !dbg !102
  br i1 %cond33, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %at_term = alloca i64, align 8, !dbg !103
  store i64 0, ptr %at_term, align 8, !dbg !103, !tbaa !14
    #dbg_declare(ptr %at_term, !85, !DIExpression(), !104)
  %i34 = load i64, ptr %i, align 8, !dbg !103, !tbaa !14
  %n35 = load i64, ptr %n, align 8, !dbg !103, !tbaa !14
  %eq36 = icmp eq i64 %i34, %n35, !dbg !103
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !103
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !103
  br i1 %cond38, label %then39, label %else40, !dbg !103

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !105

then39:                                           ; preds = %while.body
  store i64 1, ptr %at_term, align 8, !dbg !106, !tbaa !14
  br label %merge41, !dbg !106

else40:                                           ; preds = %while.body
  %name42 = load i64, ptr %name, align 8, !dbg !107, !tbaa !14
  %i43 = load i64, ptr %i, align 8, !dbg !107, !tbaa !14
  %chr44 = call i64 @byte_at(i64 %name42, i64 %i43), !dbg !107
  %c = alloca i64, align 8, !dbg !107
  store i64 %chr44, ptr %c, align 8, !dbg !107
    #dbg_declare(ptr %c, !86, !DIExpression(), !108)
  %eq45 = icmp eq i64 %chr44, 0, !dbg !107
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !107
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !107
  br i1 %cond47, label %then48, label %else49, !dbg !107

merge41:                                          ; preds = %merge56, %then39
  %ifval58 = phi i64 [ 1, %then39 ], [ %ifval57, %merge56 ], !dbg !109
  %at_term59 = load i64, ptr %at_term, align 8, !dbg !109, !tbaa !14
  %cond60 = trunc i64 %at_term59 to i1, !dbg !109
  br i1 %cond60, label %then61, label %else62, !dbg !109

then48:                                           ; preds = %else40
  ret i64 0, !dbg !110

else49:                                           ; preds = %else40
  br label %merge50, !dbg !110

merge50:                                          ; preds = %else49
  %eq51 = icmp eq i64 %chr44, 47, !dbg !110
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !110
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !110
  br i1 %cond53, label %then54, label %else55, !dbg !110

then54:                                           ; preds = %merge50
  store i64 1, ptr %at_term, align 8, !dbg !109, !tbaa !14
  br label %merge56, !dbg !109

else55:                                           ; preds = %merge50
  br label %merge56, !dbg !109

merge56:                                          ; preds = %else55, %then54
  %ifval57 = phi i64 [ 1, %then54 ], [ 0, %else55 ], !dbg !109
  br label %merge41, !dbg !109

then61:                                           ; preds = %merge41
  %i64 = load i64, ptr %i, align 8, !dbg !111, !tbaa !14
  %seg_start65 = load i64, ptr %seg_start, align 8, !dbg !111, !tbaa !14
  %sub66 = sub i64 %i64, %seg_start65, !dbg !111
  %seg_len = alloca i64, align 8, !dbg !111
  store i64 %sub66, ptr %seg_len, align 8, !dbg !111
    #dbg_declare(ptr %seg_len, !87, !DIExpression(), !112)
  %eq67 = icmp eq i64 %sub66, 0, !dbg !111
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !111
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !111
  br i1 %cond69, label %then70, label %else71, !dbg !111

else62:                                           ; preds = %merge41
  br label %merge63, !dbg !113

merge63:                                          ; preds = %else62, %merge92
  %ifval94 = phi i64 [ %add, %merge92 ], [ 0, %else62 ], !dbg !113
  %i95 = load i64, ptr %i, align 8, !dbg !114, !tbaa !14
  %add96 = add i64 %i95, 1, !dbg !114
  store i64 %add96, ptr %i, align 8, !dbg !114, !tbaa !14
  br label %while.cond, !dbg !114

then70:                                           ; preds = %then61
  ret i64 0, !dbg !115

else71:                                           ; preds = %then61
  br label %merge72, !dbg !115

merge72:                                          ; preds = %else71
  %name73 = load i64, ptr %name, align 8, !dbg !116, !tbaa !14
  %seg_start74 = load i64, ptr %seg_start, align 8, !dbg !116, !tbaa !14
  %i75 = load i64, ptr %i, align 8, !dbg !116, !tbaa !14
  %call76 = call i64 @slice(i64 %name73, i64 %seg_start74, i64 %i75), !dbg !116
  %seg = alloca i64, align 8, !dbg !116
  store i64 %call76, ptr %seg, align 8, !dbg !116
    #dbg_declare(ptr %seg, !88, !DIExpression(), !117)
  %streq = call i64 @str_eq(i64 %call76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !116
  %cond77 = trunc i64 %streq to i1, !dbg !116
  br i1 %cond77, label %then78, label %else79, !dbg !116

then78:                                           ; preds = %merge72
  ret i64 0, !dbg !118

else79:                                           ; preds = %merge72
  br label %merge80, !dbg !118

merge80:                                          ; preds = %else79
  %streq81 = call i64 @str_eq(i64 %call76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !118
  %cond82 = trunc i64 %streq81 to i1, !dbg !118
  br i1 %cond82, label %then83, label %else84, !dbg !118

then83:                                           ; preds = %merge80
  ret i64 0, !dbg !119

else84:                                           ; preds = %merge80
  br label %merge85, !dbg !119

merge85:                                          ; preds = %else84
  %chr86 = call i64 @byte_at(i64 %call76, i64 0), !dbg !119
  %eq87 = icmp eq i64 %chr86, 46, !dbg !119
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !119
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !119
  br i1 %cond89, label %then90, label %else91, !dbg !119

then90:                                           ; preds = %merge85
  ret i64 0, !dbg !120

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !120

merge92:                                          ; preds = %else91
  %i93 = load i64, ptr %i, align 8, !dbg !113, !tbaa !14
  %add = add i64 %i93, 1, !dbg !113
  store i64 %add, ptr %seg_start, align 8, !dbg !113, !tbaa !14
  br label %merge63, !dbg !113
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @tar_parse_octal(i64 %0) !dbg !121 {
entry:
  %field = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %field, align 8, !dbg !105
  %field1 = load i64, ptr %field, align 8, !dbg !130, !tbaa !14
  %call = call i64 @len(i64 %field1), !dbg !130
  %n = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %n, align 8, !dbg !130
    #dbg_declare(ptr %n, !123, !DIExpression(), !131)
  %eq = icmp eq i64 %call, 0, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %entry
  ret i64 0, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !133
  store i64 0, ptr %i, align 8, !dbg !133, !tbaa !14
    #dbg_declare(ptr %i, !124, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %merge9, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !135, !tbaa !14
  %lt = icmp slt i64 %i2, %call, !dbg !135
  %lt.i64 = zext i1 %lt to i64, !dbg !135
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !135
  br i1 %cond3, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %field4 = load i64, ptr %field, align 8, !dbg !135, !tbaa !14
  %i5 = load i64, ptr %i, align 8, !dbg !135, !tbaa !14
  %chr = call i64 @byte_at(i64 %field4, i64 %i5), !dbg !135
  %ne = icmp ne i64 %chr, 32, !dbg !135
  %ne.i64 = zext i1 %ne to i64, !dbg !135
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !135
  br i1 %cond6, label %then7, label %else8, !dbg !135

while.end:                                        ; preds = %then7, %while.cond
  %v = alloca i64, align 8, !dbg !136
  store i64 0, ptr %v, align 8, !dbg !136, !tbaa !14
    #dbg_declare(ptr %v, !125, !DIExpression(), !137)
  %saw_digit = alloca i64, align 8, !dbg !138
  store i64 0, ptr %saw_digit, align 8, !dbg !138, !tbaa !14
    #dbg_declare(ptr %saw_digit, !126, !DIExpression(), !139)
  %saw_terminator = alloca i64, align 8, !dbg !140
  store i64 0, ptr %saw_terminator, align 8, !dbg !140, !tbaa !14
    #dbg_declare(ptr %saw_terminator, !127, !DIExpression(), !141)
  br label %while.cond11, !dbg !142

then7:                                            ; preds = %while.body
  br label %while.end, !dbg !143

else8:                                            ; preds = %while.body
  br label %merge9, !dbg !143

merge9:                                           ; preds = %else8, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else8 ], !dbg !143
  %i10 = load i64, ptr %i, align 8, !dbg !144, !tbaa !14
  %add = add i64 %i10, 1, !dbg !144
  store i64 %add, ptr %i, align 8, !dbg !144, !tbaa !14
  br label %while.cond, !dbg !144

post.break:                                       ; No predecessors!
  br label %merge9, !dbg !143

while.cond11:                                     ; preds = %merge46, %while.end
  %i14 = load i64, ptr %i, align 8, !dbg !142, !tbaa !14
  %lt15 = icmp slt i64 %i14, %call, !dbg !142
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !142
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !142
  br i1 %cond17, label %while.body12, label %while.end13, !dbg !142

while.body12:                                     ; preds = %while.cond11
  %field18 = load i64, ptr %field, align 8, !dbg !145, !tbaa !14
  %i19 = load i64, ptr %i, align 8, !dbg !145, !tbaa !14
  %chr20 = call i64 @byte_at(i64 %field18, i64 %i19), !dbg !145
  %c = alloca i64, align 8, !dbg !145
  store i64 %chr20, ptr %c, align 8, !dbg !145
    #dbg_declare(ptr %c, !128, !DIExpression(), !146)
  %eq21 = icmp eq i64 %chr20, 0, !dbg !145
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !145
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !145
  br i1 %cond23, label %then24, label %else25, !dbg !145

while.end13:                                      ; preds = %then32, %then24, %while.cond11
  %saw_terminator51 = load i64, ptr %saw_terminator, align 8, !dbg !147, !tbaa !14
  %cond52 = trunc i64 %saw_terminator51 to i1, !dbg !147
  br i1 %cond52, label %then53, label %else54, !dbg !147

then24:                                           ; preds = %while.body12
  store i64 1, ptr %saw_terminator, align 8, !dbg !148, !tbaa !14
  br label %while.end13, !dbg !149

else25:                                           ; preds = %while.body12
  br label %merge26, !dbg !149

merge26:                                          ; preds = %else25, %post.break27
  %ifval28 = phi i64 [ 0, %post.break27 ], [ 0, %else25 ], !dbg !149
  %eq29 = icmp eq i64 %chr20, 32, !dbg !149
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !149
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !149
  br i1 %cond31, label %then32, label %else33, !dbg !149

post.break27:                                     ; No predecessors!
  br label %merge26, !dbg !149

then32:                                           ; preds = %merge26
  store i64 1, ptr %saw_terminator, align 8, !dbg !150, !tbaa !14
  br label %while.end13, !dbg !151

else33:                                           ; preds = %merge26
  br label %merge34, !dbg !151

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !151
  %lt37 = icmp slt i64 %chr20, 48, !dbg !151
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !151
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !151
  br i1 %cond39, label %then40, label %else41, !dbg !151

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !151

then40:                                           ; preds = %merge34
  ret i64 -1, !dbg !152

else41:                                           ; preds = %merge34
  br label %merge42, !dbg !152

merge42:                                          ; preds = %else41
  %gt = icmp sgt i64 %chr20, 55, !dbg !152
  %gt.i64 = zext i1 %gt to i64, !dbg !152
  %cond43 = trunc i64 %gt.i64 to i1, !dbg !152
  br i1 %cond43, label %then44, label %else45, !dbg !152

then44:                                           ; preds = %merge42
  ret i64 -1, !dbg !153

else45:                                           ; preds = %merge42
  br label %merge46, !dbg !153

merge46:                                          ; preds = %else45
  %v47 = load i64, ptr %v, align 8, !dbg !154, !tbaa !14
  %mul = mul i64 %v47, 8, !dbg !154
  %sub = sub i64 %chr20, 48, !dbg !154
  %add48 = add i64 %mul, %sub, !dbg !154
  store i64 %add48, ptr %v, align 8, !dbg !154, !tbaa !14
  store i64 1, ptr %saw_digit, align 8, !dbg !155, !tbaa !14
  %i49 = load i64, ptr %i, align 8, !dbg !147, !tbaa !14
  %add50 = add i64 %i49, 1, !dbg !147
  store i64 %add50, ptr %i, align 8, !dbg !147, !tbaa !14
  br label %while.cond11, !dbg !147

then53:                                           ; preds = %while.end13
  br label %while.cond56, !dbg !156

else54:                                           ; preds = %while.end13
  br label %merge55, !dbg !157

merge55:                                          ; preds = %else54, %while.end58
  %ifval81 = phi i64 [ 0, %while.end58 ], [ 0, %else54 ], !dbg !157
  %saw_digit82 = load i64, ptr %saw_digit, align 8, !dbg !157, !tbaa !14
  %not.cmp = icmp eq i64 %saw_digit82, 0, !dbg !157
  %not = zext i1 %not.cmp to i64, !dbg !157
  %cond83 = trunc i64 %not to i1, !dbg !157
  br i1 %cond83, label %then84, label %else85, !dbg !157

while.cond56:                                     ; preds = %merge71, %then53
  %i59 = load i64, ptr %i, align 8, !dbg !156, !tbaa !14
  %lt60 = icmp slt i64 %i59, %call, !dbg !156
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !156
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !156
  br i1 %cond62, label %while.body57, label %while.end58, !dbg !156

while.body57:                                     ; preds = %while.cond56
  %field63 = load i64, ptr %field, align 8, !dbg !158, !tbaa !14
  %i64 = load i64, ptr %i, align 8, !dbg !158, !tbaa !14
  %chr65 = call i64 @byte_at(i64 %field63, i64 %i64), !dbg !158
  %c2 = alloca i64, align 8, !dbg !158
  store i64 %chr65, ptr %c2, align 8, !dbg !158
    #dbg_declare(ptr %c2, !129, !DIExpression(), !159)
  %ne66 = icmp ne i64 %chr65, 0, !dbg !158
  %ne.i6467 = zext i1 %ne66 to i64, !dbg !158
  %cond68 = trunc i64 %ne.i6467 to i1, !dbg !158
  br i1 %cond68, label %then69, label %else70, !dbg !158

while.end58:                                      ; preds = %while.cond56
  br label %merge55, !dbg !157

then69:                                           ; preds = %while.body57
  %ne72 = icmp ne i64 %chr65, 32, !dbg !158
  %ne.i6473 = zext i1 %ne72 to i64, !dbg !158
  %cond74 = trunc i64 %ne.i6473 to i1, !dbg !158
  br i1 %cond74, label %then75, label %else76, !dbg !158

else70:                                           ; preds = %while.body57
  br label %merge71, !dbg !160

merge71:                                          ; preds = %else70, %merge77
  %ifval78 = phi i64 [ 0, %merge77 ], [ 0, %else70 ], !dbg !160
  %i79 = load i64, ptr %i, align 8, !dbg !157, !tbaa !14
  %add80 = add i64 %i79, 1, !dbg !157
  store i64 %add80, ptr %i, align 8, !dbg !157, !tbaa !14
  br label %while.cond56, !dbg !157

then75:                                           ; preds = %then69
  ret i64 -1, !dbg !160

else76:                                           ; preds = %then69
  br label %merge77, !dbg !160

merge77:                                          ; preds = %else76
  br label %merge71, !dbg !160

then84:                                           ; preds = %merge55
  ret i64 0, !dbg !161

else85:                                           ; preds = %merge55
  br label %merge86, !dbg !161

merge86:                                          ; preds = %else85
  %v87 = load i64, ptr %v, align 8, !dbg !162, !tbaa !14
  ret i64 %v87, !dbg !162
}

define internal i64 @tar_cat(i64 %0, i64 %1) !dbg !163 {
entry:
  %a = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %a, align 8, !dbg !162
  %b = alloca i64, align 8, !dbg !162
  store i64 %1, ptr %b, align 8, !dbg !162
  %a1 = load i64, ptr %a, align 8, !dbg !164, !tbaa !14
  %b2 = load i64, ptr %b, align 8, !dbg !164, !tbaa !14
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !164
  ret i64 %call, !dbg !164
}

define internal i64 @tar_cat3(i64 %0, i64 %1, i64 %2) !dbg !165 {
entry:
  %a = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %a, align 8, !dbg !164
  %b = alloca i64, align 8, !dbg !164
  store i64 %1, ptr %b, align 8, !dbg !164
  %c = alloca i64, align 8, !dbg !164
  store i64 %2, ptr %c, align 8, !dbg !164
  %a1 = load i64, ptr %a, align 8, !dbg !166, !tbaa !14
  %b2 = load i64, ptr %b, align 8, !dbg !166, !tbaa !14
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !166
  %c3 = load i64, ptr %c, align 8, !dbg !166, !tbaa !14
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !166
  ret i64 %call4, !dbg !166
}

define internal i64 @tar_read_cstr(i64 %0, i64 %1, i64 %2) !dbg !167 {
entry:
  %buf = alloca i64, align 8, !dbg !166
  store i64 %0, ptr %buf, align 8, !dbg !166
  %off = alloca i64, align 8, !dbg !166
  store i64 %1, ptr %off, align 8, !dbg !166
  %max = alloca i64, align 8, !dbg !166
  store i64 %2, ptr %max, align 8, !dbg !166
  %end = alloca i64, align 8, !dbg !171
  %off1 = load i64, ptr %off, align 8, !dbg !171, !tbaa !14
  store i64 %off1, ptr %end, align 8, !dbg !171, !tbaa !14
    #dbg_declare(ptr %end, !169, !DIExpression(), !172)
  %off2 = load i64, ptr %off, align 8, !dbg !173, !tbaa !14
  %max3 = load i64, ptr %max, align 8, !dbg !173, !tbaa !14
  %add = add i64 %off2, %max3, !dbg !173
  %limit = alloca i64, align 8, !dbg !173
  store i64 %add, ptr %limit, align 8, !dbg !173
    #dbg_declare(ptr %limit, !170, !DIExpression(), !174)
  br label %while.cond, !dbg !175

while.cond:                                       ; preds = %merge, %entry
  %end4 = load i64, ptr %end, align 8, !dbg !175, !tbaa !14
  %lt = icmp slt i64 %end4, %add, !dbg !175
  %lt.i64 = zext i1 %lt to i64, !dbg !175
  %cond = trunc i64 %lt.i64 to i1, !dbg !175
  br i1 %cond, label %while.body, label %while.end, !dbg !175

while.body:                                       ; preds = %while.cond
  %buf5 = load i64, ptr %buf, align 8, !dbg !175, !tbaa !14
  %end6 = load i64, ptr %end, align 8, !dbg !175, !tbaa !14
  %chr = call i64 @byte_at(i64 %buf5, i64 %end6), !dbg !175
  %eq = icmp eq i64 %chr, 0, !dbg !175
  %eq.i64 = zext i1 %eq to i64, !dbg !175
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !175
  br i1 %cond7, label %then, label %else, !dbg !175

while.end:                                        ; preds = %then, %while.cond
  %buf10 = load i64, ptr %buf, align 8, !dbg !176, !tbaa !14
  %off11 = load i64, ptr %off, align 8, !dbg !176, !tbaa !14
  %end12 = load i64, ptr %end, align 8, !dbg !176, !tbaa !14
  %call = call i64 @slice(i64 %buf10, i64 %off11, i64 %end12), !dbg !176
  ret i64 %call, !dbg !176

then:                                             ; preds = %while.body
  br label %while.end, !dbg !177

else:                                             ; preds = %while.body
  br label %merge, !dbg !177

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !177
  %end8 = load i64, ptr %end, align 8, !dbg !178, !tbaa !14
  %add9 = add i64 %end8, 1, !dbg !178
  store i64 %add9, ptr %end, align 8, !dbg !178, !tbaa !14
  br label %while.cond, !dbg !178

post.break:                                       ; No predecessors!
  br label %merge, !dbg !177
}

define internal i64 @tar_read_field(i64 %0, i64 %1, i64 %2) !dbg !179 {
entry:
  %buf = alloca i64, align 8, !dbg !176
  store i64 %0, ptr %buf, align 8, !dbg !176
  %off = alloca i64, align 8, !dbg !176
  store i64 %1, ptr %off, align 8, !dbg !176
  %max = alloca i64, align 8, !dbg !176
  store i64 %2, ptr %max, align 8, !dbg !176
  %buf1 = load i64, ptr %buf, align 8, !dbg !180, !tbaa !14
  %off2 = load i64, ptr %off, align 8, !dbg !180, !tbaa !14
  %off3 = load i64, ptr %off, align 8, !dbg !180, !tbaa !14
  %max4 = load i64, ptr %max, align 8, !dbg !180, !tbaa !14
  %add = add i64 %off3, %max4, !dbg !180
  %call = call i64 @slice(i64 %buf1, i64 %off2, i64 %add), !dbg !180
  ret i64 %call, !dbg !180
}

define internal i64 @tar_block_is_zero(i64 %0, i64 %1) !dbg !181 {
entry:
  %buf = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %buf, align 8, !dbg !180
  %off = alloca i64, align 8, !dbg !180
  store i64 %1, ptr %off, align 8, !dbg !180
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184, !tbaa !14
    #dbg_declare(ptr %i, !183, !DIExpression(), !185)
  br label %while.cond, !dbg !186

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !186, !tbaa !14
  %lt = icmp slt i64 %i1, 512, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %buf2 = load i64, ptr %buf, align 8, !dbg !186, !tbaa !14
  %off3 = load i64, ptr %off, align 8, !dbg !186, !tbaa !14
  %i4 = load i64, ptr %i, align 8, !dbg !186, !tbaa !14
  %add = add i64 %off3, %i4, !dbg !186
  %chr = call i64 @byte_at(i64 %buf2, i64 %add), !dbg !186
  %ne = icmp ne i64 %chr, 0, !dbg !186
  %ne.i64 = zext i1 %ne to i64, !dbg !186
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !186
  br i1 %cond5, label %then, label %else, !dbg !186

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !187

then:                                             ; preds = %while.body
  ret i64 0, !dbg !188

else:                                             ; preds = %while.body
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %i6 = load i64, ptr %i, align 8, !dbg !189, !tbaa !14
  %add7 = add i64 %i6, 1, !dbg !189
  store i64 %add7, ptr %i, align 8, !dbg !189, !tbaa !14
  br label %while.cond, !dbg !189
}

define internal i64 @tar_compute_checksum(i64 %0, i64 %1) !dbg !190 {
entry:
  %buf = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %buf, align 8, !dbg !187
  %off = alloca i64, align 8, !dbg !187
  store i64 %1, ptr %off, align 8, !dbg !187
  %sum = alloca i64, align 8, !dbg !194
  store i64 0, ptr %sum, align 8, !dbg !194, !tbaa !14
    #dbg_declare(ptr %sum, !192, !DIExpression(), !195)
  %i = alloca i64, align 8, !dbg !196
  store i64 0, ptr %i, align 8, !dbg !196, !tbaa !14
    #dbg_declare(ptr %i, !193, !DIExpression(), !197)
  br label %while.cond, !dbg !198

while.cond:                                       ; preds = %merge, %then8, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !198, !tbaa !14
  %lt = icmp slt i64 %i1, 512, !dbg !198
  %lt.i64 = zext i1 %lt to i64, !dbg !198
  %cond = trunc i64 %lt.i64 to i1, !dbg !198
  br i1 %cond, label %while.body, label %while.end, !dbg !198

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !198, !tbaa !14
  %ge = icmp sge i64 %i2, 148, !dbg !198
  %ge.i64 = zext i1 %ge to i64, !dbg !198
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !198
  br i1 %cond3, label %then, label %else, !dbg !198

while.end:                                        ; preds = %while.cond
  %sum23 = load i64, ptr %sum, align 8, !dbg !199, !tbaa !14
  ret i64 %sum23, !dbg !199

then:                                             ; preds = %while.body
  %i4 = load i64, ptr %i, align 8, !dbg !198, !tbaa !14
  %lt5 = icmp slt i64 %i4, 156, !dbg !198
  %lt.i646 = zext i1 %lt5 to i64, !dbg !198
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !198
  br i1 %cond7, label %then8, label %else9, !dbg !198

else:                                             ; preds = %while.body
  br label %merge, !dbg !200

merge:                                            ; preds = %else, %merge10
  %ifval14 = phi i64 [ %ifval, %merge10 ], [ 0, %else ], !dbg !200
  %sum15 = load i64, ptr %sum, align 8, !dbg !201, !tbaa !14
  %buf16 = load i64, ptr %buf, align 8, !dbg !201, !tbaa !14
  %off17 = load i64, ptr %off, align 8, !dbg !201, !tbaa !14
  %i18 = load i64, ptr %i, align 8, !dbg !201, !tbaa !14
  %add19 = add i64 %off17, %i18, !dbg !201
  %chr = call i64 @byte_at(i64 %buf16, i64 %add19), !dbg !201
  %add20 = add i64 %sum15, %chr, !dbg !201
  store i64 %add20, ptr %sum, align 8, !dbg !201, !tbaa !14
  %i21 = load i64, ptr %i, align 8, !dbg !202, !tbaa !14
  %add22 = add i64 %i21, 1, !dbg !202
  store i64 %add22, ptr %i, align 8, !dbg !202, !tbaa !14
  br label %while.cond, !dbg !202

then8:                                            ; preds = %then
  %sum11 = load i64, ptr %sum, align 8, !dbg !203, !tbaa !14
  %add = add i64 %sum11, 32, !dbg !203
  store i64 %add, ptr %sum, align 8, !dbg !203, !tbaa !14
  %i12 = load i64, ptr %i, align 8, !dbg !204, !tbaa !14
  %add13 = add i64 %i12, 1, !dbg !204
  store i64 %add13, ptr %i, align 8, !dbg !204, !tbaa !14
  br label %while.cond, !dbg !200

else9:                                            ; preds = %then
  br label %merge10, !dbg !200

merge10:                                          ; preds = %else9, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else9 ], !dbg !200
  br label %merge, !dbg !200

post.cont:                                        ; No predecessors!
  br label %merge10, !dbg !200
}

define internal i64 @tar_magic_is_ustar(i64 %0, i64 %1) !dbg !205 {
entry:
  %buf = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %buf, align 8, !dbg !199
  %off = alloca i64, align 8, !dbg !199
  store i64 %1, ptr %off, align 8, !dbg !199
  %buf1 = load i64, ptr %buf, align 8, !dbg !199, !tbaa !14
  %off2 = load i64, ptr %off, align 8, !dbg !199, !tbaa !14
  %add = add i64 %off2, 257, !dbg !199
  %chr = call i64 @byte_at(i64 %buf1, i64 %add), !dbg !199
  %ne = icmp ne i64 %chr, 117, !dbg !199
  %ne.i64 = zext i1 %ne to i64, !dbg !199
  %cond = trunc i64 %ne.i64 to i1, !dbg !199
  br i1 %cond, label %then, label %else, !dbg !199

then:                                             ; preds = %entry
  ret i64 0, !dbg !208

else:                                             ; preds = %entry
  br label %merge, !dbg !208

merge:                                            ; preds = %else
  %buf3 = load i64, ptr %buf, align 8, !dbg !208, !tbaa !14
  %off4 = load i64, ptr %off, align 8, !dbg !208, !tbaa !14
  %add5 = add i64 %off4, 258, !dbg !208
  %chr6 = call i64 @byte_at(i64 %buf3, i64 %add5), !dbg !208
  %ne7 = icmp ne i64 %chr6, 115, !dbg !208
  %ne.i648 = zext i1 %ne7 to i64, !dbg !208
  %cond9 = trunc i64 %ne.i648 to i1, !dbg !208
  br i1 %cond9, label %then10, label %else11, !dbg !208

then10:                                           ; preds = %merge
  ret i64 0, !dbg !209

else11:                                           ; preds = %merge
  br label %merge12, !dbg !209

merge12:                                          ; preds = %else11
  %buf13 = load i64, ptr %buf, align 8, !dbg !209, !tbaa !14
  %off14 = load i64, ptr %off, align 8, !dbg !209, !tbaa !14
  %add15 = add i64 %off14, 259, !dbg !209
  %chr16 = call i64 @byte_at(i64 %buf13, i64 %add15), !dbg !209
  %ne17 = icmp ne i64 %chr16, 116, !dbg !209
  %ne.i6418 = zext i1 %ne17 to i64, !dbg !209
  %cond19 = trunc i64 %ne.i6418 to i1, !dbg !209
  br i1 %cond19, label %then20, label %else21, !dbg !209

then20:                                           ; preds = %merge12
  ret i64 0, !dbg !210

else21:                                           ; preds = %merge12
  br label %merge22, !dbg !210

merge22:                                          ; preds = %else21
  %buf23 = load i64, ptr %buf, align 8, !dbg !210, !tbaa !14
  %off24 = load i64, ptr %off, align 8, !dbg !210, !tbaa !14
  %add25 = add i64 %off24, 260, !dbg !210
  %chr26 = call i64 @byte_at(i64 %buf23, i64 %add25), !dbg !210
  %ne27 = icmp ne i64 %chr26, 97, !dbg !210
  %ne.i6428 = zext i1 %ne27 to i64, !dbg !210
  %cond29 = trunc i64 %ne.i6428 to i1, !dbg !210
  br i1 %cond29, label %then30, label %else31, !dbg !210

then30:                                           ; preds = %merge22
  ret i64 0, !dbg !211

else31:                                           ; preds = %merge22
  br label %merge32, !dbg !211

merge32:                                          ; preds = %else31
  %buf33 = load i64, ptr %buf, align 8, !dbg !211, !tbaa !14
  %off34 = load i64, ptr %off, align 8, !dbg !211, !tbaa !14
  %add35 = add i64 %off34, 261, !dbg !211
  %chr36 = call i64 @byte_at(i64 %buf33, i64 %add35), !dbg !211
  %ne37 = icmp ne i64 %chr36, 114, !dbg !211
  %ne.i6438 = zext i1 %ne37 to i64, !dbg !211
  %cond39 = trunc i64 %ne.i6438 to i1, !dbg !211
  br i1 %cond39, label %then40, label %else41, !dbg !211

then40:                                           ; preds = %merge32
  ret i64 0, !dbg !212

else41:                                           ; preds = %merge32
  br label %merge42, !dbg !212

merge42:                                          ; preds = %else41
  %buf43 = load i64, ptr %buf, align 8, !dbg !213, !tbaa !14
  %off44 = load i64, ptr %off, align 8, !dbg !213, !tbaa !14
  %add45 = add i64 %off44, 262, !dbg !213
  %chr46 = call i64 @byte_at(i64 %buf43, i64 %add45), !dbg !213
  %c6 = alloca i64, align 8, !dbg !213
  store i64 %chr46, ptr %c6, align 8, !dbg !213
    #dbg_declare(ptr %c6, !207, !DIExpression(), !214)
  %eq = icmp eq i64 %chr46, 0, !dbg !213
  %eq.i64 = zext i1 %eq to i64, !dbg !213
  %cond47 = trunc i64 %eq.i64 to i1, !dbg !213
  br i1 %cond47, label %then48, label %else49, !dbg !213

then48:                                           ; preds = %merge42
  ret i64 1, !dbg !215

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !215

merge50:                                          ; preds = %else49
  %eq51 = icmp eq i64 %chr46, 32, !dbg !215
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !215
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !215
  br i1 %cond53, label %then54, label %else55, !dbg !215

then54:                                           ; preds = %merge50
  ret i64 1, !dbg !216

else55:                                           ; preds = %merge50
  br label %merge56, !dbg !216

merge56:                                          ; preds = %else55
  ret i64 0, !dbg !217
}

define internal i64 @tar_full_name(i64 %0, i64 %1) !dbg !218 {
entry:
  %buf = alloca i64, align 8, !dbg !217
  store i64 %0, ptr %buf, align 8, !dbg !217
  %off = alloca i64, align 8, !dbg !217
  store i64 %1, ptr %off, align 8, !dbg !217
  %buf1 = load i64, ptr %buf, align 8, !dbg !222, !tbaa !14
  %off2 = load i64, ptr %off, align 8, !dbg !222, !tbaa !14
  %call = call i64 @tar_read_cstr(i64 %buf1, i64 %off2, i64 100), !dbg !222
  %name = alloca i64, align 8, !dbg !222
  store i64 %call, ptr %name, align 8, !dbg !222
    #dbg_declare(ptr %name, !220, !DIExpression(), !223)
  %buf3 = load i64, ptr %buf, align 8, !dbg !224, !tbaa !14
  %off4 = load i64, ptr %off, align 8, !dbg !224, !tbaa !14
  %add = add i64 %off4, 345, !dbg !224
  %call5 = call i64 @tar_read_cstr(i64 %buf3, i64 %add, i64 155), !dbg !224
  %prefix = alloca i64, align 8, !dbg !224
  store i64 %call5, ptr %prefix, align 8, !dbg !224
    #dbg_declare(ptr %prefix, !221, !DIExpression(), !225)
  %call6 = call i64 @len(i64 %call5), !dbg !224
  %eq = icmp eq i64 %call6, 0, !dbg !224
  %eq.i64 = zext i1 %eq to i64, !dbg !224
  %cond = trunc i64 %eq.i64 to i1, !dbg !224
  br i1 %cond, label %then, label %else, !dbg !224

then:                                             ; preds = %entry
  ret i64 %call, !dbg !226

else:                                             ; preds = %entry
  br label %merge, !dbg !226

merge:                                            ; preds = %else
  %call7 = call i64 @tar_cat3(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call), !dbg !227
  ret i64 %call7, !dbg !227
}

define internal i64 @tar_push_entry(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !228 {
entry:
  %a = alloca i64, align 8, !dbg !227
  store i64 %0, ptr %a, align 8, !dbg !227
  %name = alloca i64, align 8, !dbg !227
  store i64 %1, ptr %name, align 8, !dbg !227
  %typeflag = alloca i64, align 8, !dbg !227
  store i64 %2, ptr %typeflag, align 8, !dbg !227
  %size = alloca i64, align 8, !dbg !227
  store i64 %3, ptr %size, align 8, !dbg !227
  %mode = alloca i64, align 8, !dbg !227
  store i64 %4, ptr %mode, align 8, !dbg !227
  %body = alloca i64, align 8, !dbg !227
  store i64 %5, ptr %body, align 8, !dbg !227
  %a1 = load i64, ptr %a, align 8, !dbg !227, !tbaa !14
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !227
  %names = load i64, ptr %field, align 8, !dbg !227
  %name2 = load i64, ptr %name, align 8, !dbg !227, !tbaa !14
  %call = call i64 @List.push(i64 %names, i64 %name2), !dbg !227
  %a3 = load i64, ptr %a, align 8, !dbg !227, !tbaa !14
  %s.ptr4 = inttoptr i64 %a3 to ptr, !dbg !227
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !227
  %typeflags = load i64, ptr %field5, align 8, !dbg !227
  %typeflag6 = load i64, ptr %typeflag, align 8, !dbg !227, !tbaa !14
  %call7 = call i64 @List.push(i64 %typeflags, i64 %typeflag6), !dbg !227
  %a8 = load i64, ptr %a, align 8, !dbg !227, !tbaa !14
  %s.ptr9 = inttoptr i64 %a8 to ptr, !dbg !227
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !227
  %sizes = load i64, ptr %field10, align 8, !dbg !227
  %size11 = load i64, ptr %size, align 8, !dbg !227, !tbaa !14
  %call12 = call i64 @List.push(i64 %sizes, i64 %size11), !dbg !227
  %a13 = load i64, ptr %a, align 8, !dbg !227, !tbaa !14
  %s.ptr14 = inttoptr i64 %a13 to ptr, !dbg !227
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 6, !dbg !227
  %modes = load i64, ptr %field15, align 8, !dbg !227
  %mode16 = load i64, ptr %mode, align 8, !dbg !227, !tbaa !14
  %call17 = call i64 @List.push(i64 %modes, i64 %mode16), !dbg !227
  %a18 = load i64, ptr %a, align 8, !dbg !227, !tbaa !14
  %s.ptr19 = inttoptr i64 %a18 to ptr, !dbg !227
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 7, !dbg !227
  %bodies = load i64, ptr %field20, align 8, !dbg !227
  %body21 = load i64, ptr %body, align 8, !dbg !227, !tbaa !14
  %call22 = call i64 @List.push(i64 %bodies, i64 %body21), !dbg !227
  %a23 = load i64, ptr %a, align 8, !dbg !229, !tbaa !14
  %s.ptr24 = inttoptr i64 %a23 to ptr, !dbg !229
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !229
  %entry_count = load i64, ptr %field25, align 8, !dbg !229
  %add = add i64 %entry_count, 1, !dbg !229
  %a26 = load i64, ptr %a, align 8, !dbg !229, !tbaa !14
  %s.ptr27 = inttoptr i64 %a26 to ptr, !dbg !229
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !229
  store i64 %add, ptr %field28, align 8, !dbg !229
  ret i64 %add, !dbg !229
}

declare i64 @List.push(i64, i64)

define i64 @tar_parse(i64 %0) !dbg !230 {
entry:
  %bytes = alloca i64, align 8, !dbg !229
  store i64 %0, ptr %bytes, align 8, !dbg !229
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !249, !tbaa !14
  %call = call i64 @len(i64 %bytes1), !dbg !249
  %total = alloca i64, align 8, !dbg !249
  store i64 %call, ptr %total, align 8, !dbg !249
    #dbg_declare(ptr %total, !232, !DIExpression(), !250)
  %call2 = call i64 @tar_max_archive_size(), !dbg !249
  %gt = icmp sgt i64 %call, %call2, !dbg !249
  %gt.i64 = zext i1 %gt to i64, !dbg !249
  %cond = trunc i64 %gt.i64 to i1, !dbg !249
  br i1 %cond, label %then, label %else, !dbg !249

then:                                             ; preds = %entry
  %call3 = call i64 @__vela_i64_to_string(i64 %call), !dbg !251
  %call4 = call i64 @tar_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call3), !dbg !251
  %call5 = call i64 @tar_archive_err(i64 %call4), !dbg !251
  ret i64 %call5, !dbg !251

else:                                             ; preds = %entry
  br label %merge, !dbg !251

merge:                                            ; preds = %else
  %block = alloca i64, align 8, !dbg !252
  store i64 512, ptr %block, align 8, !dbg !252
    #dbg_declare(ptr %block, !233, !DIExpression(), !253)
  %eq = icmp eq i64 %call, 0, !dbg !252
  %eq.i64 = zext i1 %eq to i64, !dbg !252
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !252
  br i1 %cond6, label %then7, label %else8, !dbg !252

then7:                                            ; preds = %merge
  %call10 = call i64 @tar_archive_ok(), !dbg !254
  ret i64 %call10, !dbg !254

else8:                                            ; preds = %merge
  br label %merge9, !dbg !254

merge9:                                           ; preds = %else8
  %div = sdiv i64 %call, 512, !dbg !254
  %mul = mul i64 %div, 512, !dbg !254
  %sub = sub i64 %call, %mul, !dbg !254
  %ne = icmp ne i64 %sub, 0, !dbg !254
  %ne.i64 = zext i1 %ne to i64, !dbg !254
  %cond11 = trunc i64 %ne.i64 to i1, !dbg !254
  br i1 %cond11, label %then12, label %else13, !dbg !254

then12:                                           ; preds = %merge9
  %call15 = call i64 @__vela_i64_to_string(i64 %call), !dbg !255
  %call16 = call i64 @tar_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call15), !dbg !255
  %call17 = call i64 @tar_archive_err(i64 %call16), !dbg !255
  ret i64 %call17, !dbg !255

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !255

merge14:                                          ; preds = %else13
  %archive = alloca i64, align 8, !dbg !256
  %call18 = call i64 @tar_archive_ok(), !dbg !256
  store i64 %call18, ptr %archive, align 8, !dbg !256, !tbaa !14
    #dbg_declare(ptr %archive, !234, !DIExpression(), !257)
  %off = alloca i64, align 8, !dbg !258
  store i64 0, ptr %off, align 8, !dbg !258, !tbaa !14
    #dbg_declare(ptr %off, !235, !DIExpression(), !259)
  %entries = alloca i64, align 8, !dbg !260
  store i64 0, ptr %entries, align 8, !dbg !260, !tbaa !14
    #dbg_declare(ptr %entries, !236, !DIExpression(), !261)
  br label %while.cond, !dbg !262

while.cond:                                       ; preds = %merge191, %then148, %then139, %merge14
  %off19 = load i64, ptr %off, align 8, !dbg !262, !tbaa !14
  %lt = icmp slt i64 %off19, %call, !dbg !262
  %lt.i64 = zext i1 %lt to i64, !dbg !262
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !262
  br i1 %cond20, label %while.body, label %while.end, !dbg !262

while.body:                                       ; preds = %while.cond
  %bytes21 = load i64, ptr %bytes, align 8, !dbg !262, !tbaa !14
  %off22 = load i64, ptr %off, align 8, !dbg !262, !tbaa !14
  %call23 = call i64 @tar_block_is_zero(i64 %bytes21, i64 %off22), !dbg !262
  %cond24 = trunc i64 %call23 to i1, !dbg !262
  br i1 %cond24, label %then25, label %else26, !dbg !262

while.end:                                        ; preds = %while.cond
  %archive199 = load i64, ptr %archive, align 8, !dbg !263, !tbaa !14
  ret i64 %archive199, !dbg !263

then25:                                           ; preds = %while.body
  %archive28 = load i64, ptr %archive, align 8, !dbg !264, !tbaa !14
  ret i64 %archive28, !dbg !264

else26:                                           ; preds = %while.body
  br label %merge27, !dbg !264

merge27:                                          ; preds = %else26
  %off29 = load i64, ptr %off, align 8, !dbg !264, !tbaa !14
  %add = add i64 %off29, 512, !dbg !264
  %gt30 = icmp sgt i64 %add, %call, !dbg !264
  %gt.i6431 = zext i1 %gt30 to i64, !dbg !264
  %cond32 = trunc i64 %gt.i6431 to i1, !dbg !264
  br i1 %cond32, label %then33, label %else34, !dbg !264

then33:                                           ; preds = %merge27
  %call36 = call i64 @tar_archive_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !265
  ret i64 %call36, !dbg !265

else34:                                           ; preds = %merge27
  br label %merge35, !dbg !265

merge35:                                          ; preds = %else34
  %bytes37 = load i64, ptr %bytes, align 8, !dbg !265, !tbaa !14
  %off38 = load i64, ptr %off, align 8, !dbg !265, !tbaa !14
  %call39 = call i64 @tar_magic_is_ustar(i64 %bytes37, i64 %off38), !dbg !265
  %not.cmp = icmp eq i64 %call39, 0, !dbg !265
  %not = zext i1 %not.cmp to i64, !dbg !265
  %cond40 = trunc i64 %not to i1, !dbg !265
  br i1 %cond40, label %then41, label %else42, !dbg !265

then41:                                           ; preds = %merge35
  %call44 = call i64 @tar_archive_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !266
  ret i64 %call44, !dbg !266

else42:                                           ; preds = %merge35
  br label %merge43, !dbg !266

merge43:                                          ; preds = %else42
  %bytes45 = load i64, ptr %bytes, align 8, !dbg !267, !tbaa !14
  %off46 = load i64, ptr %off, align 8, !dbg !267, !tbaa !14
  %add47 = add i64 %off46, 100, !dbg !267
  %call48 = call i64 @tar_read_field(i64 %bytes45, i64 %add47, i64 8), !dbg !267
  %mode_field = alloca i64, align 8, !dbg !267
  store i64 %call48, ptr %mode_field, align 8, !dbg !267
    #dbg_declare(ptr %mode_field, !237, !DIExpression(), !268)
  %call49 = call i64 @tar_parse_octal(i64 %call48), !dbg !269
  %mode = alloca i64, align 8, !dbg !269
  store i64 %call49, ptr %mode, align 8, !dbg !269
    #dbg_declare(ptr %mode, !238, !DIExpression(), !270)
  %lt50 = icmp slt i64 %call49, 0, !dbg !269
  %lt.i6451 = zext i1 %lt50 to i64, !dbg !269
  %cond52 = trunc i64 %lt.i6451 to i1, !dbg !269
  br i1 %cond52, label %then53, label %else54, !dbg !269

then53:                                           ; preds = %merge43
  %call56 = call i64 @tar_archive_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !271
  ret i64 %call56, !dbg !271

else54:                                           ; preds = %merge43
  br label %merge55, !dbg !271

merge55:                                          ; preds = %else54
  %bytes57 = load i64, ptr %bytes, align 8, !dbg !272, !tbaa !14
  %off58 = load i64, ptr %off, align 8, !dbg !272, !tbaa !14
  %add59 = add i64 %off58, 124, !dbg !272
  %call60 = call i64 @tar_read_field(i64 %bytes57, i64 %add59, i64 12), !dbg !272
  %size_field = alloca i64, align 8, !dbg !272
  store i64 %call60, ptr %size_field, align 8, !dbg !272
    #dbg_declare(ptr %size_field, !239, !DIExpression(), !273)
  %call61 = call i64 @tar_parse_octal(i64 %call60), !dbg !274
  %size = alloca i64, align 8, !dbg !274
  store i64 %call61, ptr %size, align 8, !dbg !274
    #dbg_declare(ptr %size, !240, !DIExpression(), !275)
  %lt62 = icmp slt i64 %call61, 0, !dbg !274
  %lt.i6463 = zext i1 %lt62 to i64, !dbg !274
  %cond64 = trunc i64 %lt.i6463 to i1, !dbg !274
  br i1 %cond64, label %then65, label %else66, !dbg !274

then65:                                           ; preds = %merge55
  %call68 = call i64 @tar_archive_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !276
  ret i64 %call68, !dbg !276

else66:                                           ; preds = %merge55
  br label %merge67, !dbg !276

merge67:                                          ; preds = %else66
  %call69 = call i64 @tar_max_entry_size(), !dbg !276
  %gt70 = icmp sgt i64 %call61, %call69, !dbg !276
  %gt.i6471 = zext i1 %gt70 to i64, !dbg !276
  %cond72 = trunc i64 %gt.i6471 to i1, !dbg !276
  br i1 %cond72, label %then73, label %else74, !dbg !276

then73:                                           ; preds = %merge67
  %call76 = call i64 @__vela_i64_to_string(i64 %call61), !dbg !277
  %call77 = call i64 @tar_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call76), !dbg !277
  %call78 = call i64 @tar_archive_err(i64 %call77), !dbg !277
  ret i64 %call78, !dbg !277

else74:                                           ; preds = %merge67
  br label %merge75, !dbg !277

merge75:                                          ; preds = %else74
  %bytes79 = load i64, ptr %bytes, align 8, !dbg !278, !tbaa !14
  %off80 = load i64, ptr %off, align 8, !dbg !278, !tbaa !14
  %add81 = add i64 %off80, 148, !dbg !278
  %call82 = call i64 @tar_read_field(i64 %bytes79, i64 %add81, i64 8), !dbg !278
  %chk_field = alloca i64, align 8, !dbg !278
  store i64 %call82, ptr %chk_field, align 8, !dbg !278
    #dbg_declare(ptr %chk_field, !241, !DIExpression(), !279)
  %call83 = call i64 @tar_parse_octal(i64 %call82), !dbg !280
  %stored_chk = alloca i64, align 8, !dbg !280
  store i64 %call83, ptr %stored_chk, align 8, !dbg !280
    #dbg_declare(ptr %stored_chk, !242, !DIExpression(), !281)
  %lt84 = icmp slt i64 %call83, 0, !dbg !280
  %lt.i6485 = zext i1 %lt84 to i64, !dbg !280
  %cond86 = trunc i64 %lt.i6485 to i1, !dbg !280
  br i1 %cond86, label %then87, label %else88, !dbg !280

then87:                                           ; preds = %merge75
  %call90 = call i64 @tar_archive_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !282
  ret i64 %call90, !dbg !282

else88:                                           ; preds = %merge75
  br label %merge89, !dbg !282

merge89:                                          ; preds = %else88
  %bytes91 = load i64, ptr %bytes, align 8, !dbg !283, !tbaa !14
  %off92 = load i64, ptr %off, align 8, !dbg !283, !tbaa !14
  %call93 = call i64 @tar_compute_checksum(i64 %bytes91, i64 %off92), !dbg !283
  %computed_chk = alloca i64, align 8, !dbg !283
  store i64 %call93, ptr %computed_chk, align 8, !dbg !283
    #dbg_declare(ptr %computed_chk, !243, !DIExpression(), !284)
  %ne94 = icmp ne i64 %call83, %call93, !dbg !283
  %ne.i6495 = zext i1 %ne94 to i64, !dbg !283
  %cond96 = trunc i64 %ne.i6495 to i1, !dbg !283
  br i1 %cond96, label %then97, label %else98, !dbg !283

then97:                                           ; preds = %merge89
  %call100 = call i64 @__vela_i64_to_string(i64 %call83), !dbg !285
  %call101 = call i64 @__vela_i64_to_string(i64 %call93), !dbg !285
  %call102 = call i64 @tar_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !285
  %call103 = call i64 @tar_cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call100, i64 %call102), !dbg !285
  %call104 = call i64 @tar_archive_err(i64 %call103), !dbg !285
  ret i64 %call104, !dbg !285

else98:                                           ; preds = %merge89
  br label %merge99, !dbg !285

merge99:                                          ; preds = %else98
  %bytes105 = load i64, ptr %bytes, align 8, !dbg !286, !tbaa !14
  %off106 = load i64, ptr %off, align 8, !dbg !286, !tbaa !14
  %add107 = add i64 %off106, 156, !dbg !286
  %chr = call i64 @byte_at(i64 %bytes105, i64 %add107), !dbg !286
  %typeflag = alloca i64, align 8, !dbg !286
  store i64 %chr, ptr %typeflag, align 8, !dbg !286
    #dbg_declare(ptr %typeflag, !244, !DIExpression(), !287)
  %eq108 = icmp eq i64 %chr, 76, !dbg !286
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !286
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !286
  br i1 %cond110, label %then111, label %else112, !dbg !286

then111:                                          ; preds = %merge99
  %call114 = call i64 @tar_archive_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !288
  ret i64 %call114, !dbg !288

else112:                                          ; preds = %merge99
  br label %merge113, !dbg !288

merge113:                                         ; preds = %else112
  %eq115 = icmp eq i64 %chr, 75, !dbg !288
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !288
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !288
  br i1 %cond117, label %then118, label %else119, !dbg !288

then118:                                          ; preds = %merge113
  %call121 = call i64 @tar_archive_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !289
  ret i64 %call121, !dbg !289

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !289

merge120:                                         ; preds = %else119
  %add122 = add i64 %call61, 512, !dbg !290
  %sub123 = sub i64 %add122, 1, !dbg !290
  %div124 = sdiv i64 %sub123, 512, !dbg !290
  %data_blocks = alloca i64, align 8, !dbg !290
  store i64 %div124, ptr %data_blocks, align 8, !dbg !290
    #dbg_declare(ptr %data_blocks, !245, !DIExpression(), !291)
  %mul125 = mul i64 %div124, 512, !dbg !292
  %data_bytes = alloca i64, align 8, !dbg !292
  store i64 %mul125, ptr %data_bytes, align 8, !dbg !292
    #dbg_declare(ptr %data_bytes, !246, !DIExpression(), !293)
  %off126 = load i64, ptr %off, align 8, !dbg !292, !tbaa !14
  %add127 = add i64 %off126, 512, !dbg !292
  %add128 = add i64 %add127, %mul125, !dbg !292
  %gt129 = icmp sgt i64 %add128, %call, !dbg !292
  %gt.i64130 = zext i1 %gt129 to i64, !dbg !292
  %cond131 = trunc i64 %gt.i64130 to i1, !dbg !292
  br i1 %cond131, label %then132, label %else133, !dbg !292

then132:                                          ; preds = %merge120
  %call135 = call i64 @tar_archive_err(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !294
  ret i64 %call135, !dbg !294

else133:                                          ; preds = %merge120
  br label %merge134, !dbg !294

merge134:                                         ; preds = %else133
  %eq136 = icmp eq i64 %chr, 120, !dbg !294
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !294
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !294
  br i1 %cond138, label %then139, label %else140, !dbg !294

then139:                                          ; preds = %merge134
  %off142 = load i64, ptr %off, align 8, !dbg !295, !tbaa !14
  %add143 = add i64 %off142, 512, !dbg !295
  %add144 = add i64 %add143, %mul125, !dbg !295
  store i64 %add144, ptr %off, align 8, !dbg !295, !tbaa !14
  br label %while.cond, !dbg !296

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !296

merge141:                                         ; preds = %else140, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else140 ], !dbg !296
  %eq145 = icmp eq i64 %chr, 103, !dbg !296
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !296
  %cond147 = trunc i64 %eq.i64146 to i1, !dbg !296
  br i1 %cond147, label %then148, label %else149, !dbg !296

post.cont:                                        ; No predecessors!
  br label %merge141, !dbg !296

then148:                                          ; preds = %merge141
  %off151 = load i64, ptr %off, align 8, !dbg !297, !tbaa !14
  %add152 = add i64 %off151, 512, !dbg !297
  %add153 = add i64 %add152, %mul125, !dbg !297
  store i64 %add153, ptr %off, align 8, !dbg !297, !tbaa !14
  br label %while.cond, !dbg !298

else149:                                          ; preds = %merge141
  br label %merge150, !dbg !298

merge150:                                         ; preds = %else149, %post.cont154
  %ifval155 = phi i64 [ 0, %post.cont154 ], [ 0, %else149 ], !dbg !298
  %bytes156 = load i64, ptr %bytes, align 8, !dbg !299, !tbaa !14
  %off157 = load i64, ptr %off, align 8, !dbg !299, !tbaa !14
  %call158 = call i64 @tar_full_name(i64 %bytes156, i64 %off157), !dbg !299
  %full_name = alloca i64, align 8, !dbg !299
  store i64 %call158, ptr %full_name, align 8, !dbg !299
    #dbg_declare(ptr %full_name, !247, !DIExpression(), !300)
  %body = alloca i64, align 8, !dbg !301
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %body, align 8, !dbg !301, !tbaa !14
    #dbg_declare(ptr %body, !248, !DIExpression(), !302)
  %gt159 = icmp sgt i64 %call61, 0, !dbg !301
  %gt.i64160 = zext i1 %gt159 to i64, !dbg !301
  %cond161 = trunc i64 %gt.i64160 to i1, !dbg !301
  br i1 %cond161, label %then162, label %else163, !dbg !301

post.cont154:                                     ; No predecessors!
  br label %merge150, !dbg !298

then162:                                          ; preds = %merge150
  %call165 = call i64 @tar_entry_is_regular(i64 %chr), !dbg !301
  %cond166 = trunc i64 %call165 to i1, !dbg !301
  br i1 %cond166, label %then167, label %else168, !dbg !301

else163:                                          ; preds = %merge150
  br label %merge164, !dbg !303

merge164:                                         ; preds = %else163, %merge169
  %ifval178 = phi i64 [ %ifval177, %merge169 ], [ 0, %else163 ], !dbg !303
  %archive179 = load i64, ptr %archive, align 8, !dbg !303, !tbaa !14
  %ref = load ptr, ptr %archive, align 8, !dbg !303, !tbaa !304
  %body180 = load i64, ptr %body, align 8, !dbg !303, !tbaa !14
  %call181 = call i64 @tar_push_entry(ptr %ref, i64 %call158, i64 %chr, i64 %call61, i64 %call49, i64 %body180), !dbg !303
  %entries182 = load i64, ptr %entries, align 8, !dbg !306, !tbaa !14
  %add183 = add i64 %entries182, 1, !dbg !306
  store i64 %add183, ptr %entries, align 8, !dbg !306, !tbaa !14
  %entries184 = load i64, ptr %entries, align 8, !dbg !306, !tbaa !14
  %call185 = call i64 @tar_max_entries(), !dbg !306
  %gt186 = icmp sgt i64 %entries184, %call185, !dbg !306
  %gt.i64187 = zext i1 %gt186 to i64, !dbg !306
  %cond188 = trunc i64 %gt.i64187 to i1, !dbg !306
  br i1 %cond188, label %then189, label %else190, !dbg !306

then167:                                          ; preds = %then162
  %bytes170 = load i64, ptr %bytes, align 8, !dbg !303, !tbaa !14
  %off171 = load i64, ptr %off, align 8, !dbg !303, !tbaa !14
  %add172 = add i64 %off171, 512, !dbg !303
  %off173 = load i64, ptr %off, align 8, !dbg !303, !tbaa !14
  %add174 = add i64 %off173, 512, !dbg !303
  %add175 = add i64 %add174, %call61, !dbg !303
  %call176 = call i64 @slice(i64 %bytes170, i64 %add172, i64 %add175), !dbg !303
  store i64 %call176, ptr %body, align 8, !dbg !303, !tbaa !14
  br label %merge169, !dbg !303

else168:                                          ; preds = %then162
  br label %merge169, !dbg !303

merge169:                                         ; preds = %else168, %then167
  %ifval177 = phi i64 [ %call176, %then167 ], [ 0, %else168 ], !dbg !303
  br label %merge164, !dbg !303

then189:                                          ; preds = %merge164
  %entries192 = load i64, ptr %entries, align 8, !dbg !307, !tbaa !14
  %call193 = call i64 @__vela_i64_to_string(i64 %entries192), !dbg !307
  %call194 = call i64 @tar_cat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call193), !dbg !307
  %call195 = call i64 @tar_archive_err(i64 %call194), !dbg !307
  ret i64 %call195, !dbg !307

else190:                                          ; preds = %merge164
  br label %merge191, !dbg !307

merge191:                                         ; preds = %else190
  %off196 = load i64, ptr %off, align 8, !dbg !308, !tbaa !14
  %add197 = add i64 %off196, 512, !dbg !308
  %add198 = add i64 %add197, %mul125, !dbg !308
  store i64 %add198, ptr %off, align 8, !dbg !308, !tbaa !14
  br label %while.cond, !dbg !308
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/tar.vl", directory: ".")
!2 = distinct !DISubprogram(name: "tar_max_entry_size", linkageName: "tar_max_entry_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 38, column: 35, scope: !2)
!6 = distinct !DISubprogram(name: "tar_max_archive_size", linkageName: "tar_max_archive_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 39, column: 37, scope: !6)
!8 = distinct !DISubprogram(name: "tar_max_entries", linkageName: "tar_max_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 40, column: 32, scope: !8)
!10 = distinct !DISubprogram(name: "tar_block_size", linkageName: "tar_block_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 41, column: 31, scope: !10)
!12 = distinct !DISubprogram(name: "tar_archive_err", linkageName: "tar_archive_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 71, column: 5, scope: !12)
!14 = !{!15, !15, i64 0}
!15 = !{!"vela_i64", !16, i64 0}
!16 = !{!"omnipotent_char", !17, i64 0}
!17 = !{!"Vela TBAA"}
!18 = distinct !DISubprogram(name: "tar_archive_ok", linkageName: "tar_archive_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 84, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "tar_archive_ok_flag", linkageName: "tar_archive_ok_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 100, column: 51, scope: !20)
!22 = distinct !DISubprogram(name: "tar_archive_error_msg", linkageName: "tar_archive_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 101, column: 55, scope: !22)
!24 = distinct !DISubprogram(name: "tar_archive_entry_count", linkageName: "tar_archive_entry_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 102, column: 54, scope: !24)
!26 = distinct !DISubprogram(name: "tar_archive_entry_name", linkageName: "tar_archive_entry_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !30}
!28 = !DILocalVariable(name: "names", scope: !26, file: !1, line: 105, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocalVariable(name: "x", scope: !26, file: !1, line: 106, type: !29)
!31 = !DILocation(line: 105, column: 5, scope: !26)
!32 = !DILocation(line: 105, scope: !26)
!33 = !DILocation(line: 106, column: 5, scope: !26)
!34 = !DILocation(line: 106, scope: !26)
!35 = !DILocation(line: 107, column: 5, scope: !26)
!36 = distinct !DISubprogram(name: "tar_archive_entry_typeflag", linkageName: "tar_archive_entry_typeflag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "flags", scope: !36, file: !1, line: 111, type: !29)
!39 = !DILocalVariable(name: "x", scope: !36, file: !1, line: 112, type: !29)
!40 = !DILocation(line: 111, column: 5, scope: !36)
!41 = !DILocation(line: 111, scope: !36)
!42 = !DILocation(line: 112, column: 5, scope: !36)
!43 = !DILocation(line: 112, scope: !36)
!44 = !DILocation(line: 113, column: 5, scope: !36)
!45 = distinct !DISubprogram(name: "tar_archive_entry_size", linkageName: "tar_archive_entry_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48}
!47 = !DILocalVariable(name: "sizes", scope: !45, file: !1, line: 117, type: !29)
!48 = !DILocalVariable(name: "x", scope: !45, file: !1, line: 118, type: !29)
!49 = !DILocation(line: 117, column: 5, scope: !45)
!50 = !DILocation(line: 117, scope: !45)
!51 = !DILocation(line: 118, column: 5, scope: !45)
!52 = !DILocation(line: 118, scope: !45)
!53 = !DILocation(line: 119, column: 5, scope: !45)
!54 = distinct !DISubprogram(name: "tar_archive_entry_mode", linkageName: "tar_archive_entry_mode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57}
!56 = !DILocalVariable(name: "modes", scope: !54, file: !1, line: 123, type: !29)
!57 = !DILocalVariable(name: "x", scope: !54, file: !1, line: 124, type: !29)
!58 = !DILocation(line: 123, column: 5, scope: !54)
!59 = !DILocation(line: 123, scope: !54)
!60 = !DILocation(line: 124, column: 5, scope: !54)
!61 = !DILocation(line: 124, scope: !54)
!62 = !DILocation(line: 125, column: 5, scope: !54)
!63 = distinct !DISubprogram(name: "tar_archive_entry_body", linkageName: "tar_archive_entry_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66}
!65 = !DILocalVariable(name: "bodies", scope: !63, file: !1, line: 129, type: !29)
!66 = !DILocalVariable(name: "x", scope: !63, file: !1, line: 130, type: !29)
!67 = !DILocation(line: 129, column: 5, scope: !63)
!68 = !DILocation(line: 129, scope: !63)
!69 = !DILocation(line: 130, column: 5, scope: !63)
!70 = !DILocation(line: 130, scope: !63)
!71 = !DILocation(line: 131, column: 5, scope: !63)
!72 = distinct !DISubprogram(name: "tar_entry_is_regular", linkageName: "tar_entry_is_regular", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 139, column: 24, scope: !72)
!74 = !DILocation(line: 140, column: 25, scope: !72)
!75 = !DILocation(line: 141, column: 5, scope: !72)
!76 = distinct !DISubprogram(name: "tar_entry_is_dir", linkageName: "tar_entry_is_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 145, column: 25, scope: !76)
!78 = !DILocation(line: 146, column: 5, scope: !76)
!79 = distinct !DISubprogram(name: "tar_name_is_safe", linkageName: "tar_name_is_safe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83, !84, !85, !86, !87, !88}
!81 = !DILocalVariable(name: "orig_n", scope: !79, file: !1, line: 161, type: !29)
!82 = !DILocalVariable(name: "n", scope: !79, file: !1, line: 168, type: !29)
!83 = !DILocalVariable(name: "seg_start", scope: !79, file: !1, line: 174, type: !29)
!84 = !DILocalVariable(name: "i", scope: !79, file: !1, line: 175, type: !29)
!85 = !DILocalVariable(name: "at_term", scope: !79, file: !1, line: 177, type: !29)
!86 = !DILocalVariable(name: "c", scope: !79, file: !1, line: 181, type: !29)
!87 = !DILocalVariable(name: "seg_len", scope: !79, file: !1, line: 186, type: !29)
!88 = !DILocalVariable(name: "seg", scope: !79, file: !1, line: 188, type: !29)
!89 = !DILocation(line: 161, column: 5, scope: !79)
!90 = !DILocation(line: 161, scope: !79)
!91 = !DILocation(line: 162, column: 22, scope: !79)
!92 = !DILocation(line: 163, column: 23, scope: !79)
!93 = !DILocation(line: 164, column: 24, scope: !79)
!94 = !DILocation(line: 168, column: 5, scope: !79)
!95 = !DILocation(line: 168, scope: !79)
!96 = !DILocation(line: 170, column: 11, scope: !79)
!97 = !DILocation(line: 171, column: 21, scope: !79)
!98 = !DILocation(line: 174, column: 5, scope: !79)
!99 = !DILocation(line: 174, scope: !79)
!100 = !DILocation(line: 175, column: 5, scope: !79)
!101 = !DILocation(line: 175, scope: !79)
!102 = !DILocation(line: 176, column: 5, scope: !79)
!103 = !DILocation(line: 177, column: 9, scope: !79)
!104 = !DILocation(line: 177, scope: !79)
!105 = !DILocation(line: 196, column: 5, scope: !79)
!106 = !DILocation(line: 179, column: 21, scope: !79)
!107 = !DILocation(line: 181, column: 13, scope: !79)
!108 = !DILocation(line: 181, scope: !79)
!109 = !DILocation(line: 183, column: 34, scope: !79)
!110 = !DILocation(line: 182, column: 25, scope: !79)
!111 = !DILocation(line: 186, column: 13, scope: !79)
!112 = !DILocation(line: 186, scope: !79)
!113 = !DILocation(line: 192, column: 23, scope: !79)
!114 = !DILocation(line: 194, column: 11, scope: !79)
!115 = !DILocation(line: 187, column: 31, scope: !79)
!116 = !DILocation(line: 188, column: 13, scope: !79)
!117 = !DILocation(line: 188, scope: !79)
!118 = !DILocation(line: 189, column: 30, scope: !79)
!119 = !DILocation(line: 190, column: 29, scope: !79)
!120 = !DILocation(line: 191, column: 31, scope: !79)
!121 = distinct !DISubprogram(name: "tar_parse_octal", linkageName: "tar_parse_octal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124, !125, !126, !127, !128, !129}
!123 = !DILocalVariable(name: "n", scope: !121, file: !1, line: 208, type: !29)
!124 = !DILocalVariable(name: "i", scope: !121, file: !1, line: 210, type: !29)
!125 = !DILocalVariable(name: "v", scope: !121, file: !1, line: 216, type: !29)
!126 = !DILocalVariable(name: "saw_digit", scope: !121, file: !1, line: 217, type: !29)
!127 = !DILocalVariable(name: "saw_terminator", scope: !121, file: !1, line: 218, type: !29)
!128 = !DILocalVariable(name: "c", scope: !121, file: !1, line: 220, type: !29)
!129 = !DILocalVariable(name: "c2", scope: !121, file: !1, line: 238, type: !29)
!130 = !DILocation(line: 208, column: 5, scope: !121)
!131 = !DILocation(line: 208, scope: !121)
!132 = !DILocation(line: 209, column: 17, scope: !121)
!133 = !DILocation(line: 210, column: 5, scope: !121)
!134 = !DILocation(line: 210, scope: !121)
!135 = !DILocation(line: 212, column: 5, scope: !121)
!136 = !DILocation(line: 216, column: 5, scope: !121)
!137 = !DILocation(line: 216, scope: !121)
!138 = !DILocation(line: 217, column: 5, scope: !121)
!139 = !DILocation(line: 217, scope: !121)
!140 = !DILocation(line: 218, column: 5, scope: !121)
!141 = !DILocation(line: 218, scope: !121)
!142 = !DILocation(line: 219, column: 5, scope: !121)
!143 = !DILocation(line: 213, column: 29, scope: !121)
!144 = !DILocation(line: 214, column: 11, scope: !121)
!145 = !DILocation(line: 220, column: 9, scope: !121)
!146 = !DILocation(line: 220, scope: !121)
!147 = !DILocation(line: 233, column: 11, scope: !121)
!148 = !DILocation(line: 222, column: 28, scope: !121)
!149 = !DILocation(line: 223, column: 13, scope: !121)
!150 = !DILocation(line: 226, column: 28, scope: !121)
!151 = !DILocation(line: 227, column: 13, scope: !121)
!152 = !DILocation(line: 229, column: 21, scope: !121)
!153 = !DILocation(line: 230, column: 21, scope: !121)
!154 = !DILocation(line: 231, column: 11, scope: !121)
!155 = !DILocation(line: 232, column: 19, scope: !121)
!156 = !DILocation(line: 237, column: 9, scope: !121)
!157 = !DILocation(line: 242, column: 15, scope: !121)
!158 = !DILocation(line: 238, column: 13, scope: !121)
!159 = !DILocation(line: 238, scope: !121)
!160 = !DILocation(line: 240, column: 31, scope: !121)
!161 = !DILocation(line: 249, column: 9, scope: !121)
!162 = !DILocation(line: 251, column: 5, scope: !121)
!163 = distinct !DISubprogram(name: "tar_cat", linkageName: "tar_cat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!164 = !DILocation(line: 258, column: 43, scope: !163)
!165 = distinct !DISubprogram(name: "tar_cat3", linkageName: "tar_cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 260, column: 5, scope: !165)
!167 = distinct !DISubprogram(name: "tar_read_cstr", linkageName: "tar_read_cstr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169, !170}
!169 = !DILocalVariable(name: "end", scope: !167, file: !1, line: 267, type: !29)
!170 = !DILocalVariable(name: "limit", scope: !167, file: !1, line: 268, type: !29)
!171 = !DILocation(line: 267, column: 5, scope: !167)
!172 = !DILocation(line: 267, scope: !167)
!173 = !DILocation(line: 268, column: 5, scope: !167)
!174 = !DILocation(line: 268, scope: !167)
!175 = !DILocation(line: 269, column: 5, scope: !167)
!176 = !DILocation(line: 273, column: 5, scope: !167)
!177 = !DILocation(line: 270, column: 28, scope: !167)
!178 = !DILocation(line: 271, column: 13, scope: !167)
!179 = distinct !DISubprogram(name: "tar_read_field", linkageName: "tar_read_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!180 = !DILocation(line: 277, column: 5, scope: !179)
!181 = distinct !DISubprogram(name: "tar_block_is_zero", linkageName: "tar_block_is_zero", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183}
!183 = !DILocalVariable(name: "i", scope: !181, file: !1, line: 282, type: !29)
!184 = !DILocation(line: 282, column: 5, scope: !181)
!185 = !DILocation(line: 282, scope: !181)
!186 = !DILocation(line: 283, column: 5, scope: !181)
!187 = !DILocation(line: 287, column: 5, scope: !181)
!188 = !DILocation(line: 284, column: 32, scope: !181)
!189 = !DILocation(line: 285, column: 11, scope: !181)
!190 = distinct !DISubprogram(name: "tar_compute_checksum", linkageName: "tar_compute_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193}
!192 = !DILocalVariable(name: "sum", scope: !190, file: !1, line: 293, type: !29)
!193 = !DILocalVariable(name: "i", scope: !190, file: !1, line: 294, type: !29)
!194 = !DILocation(line: 293, column: 5, scope: !190)
!195 = !DILocation(line: 293, scope: !190)
!196 = !DILocation(line: 294, column: 5, scope: !190)
!197 = !DILocation(line: 294, scope: !190)
!198 = !DILocation(line: 295, column: 5, scope: !190)
!199 = !DILocation(line: 306, column: 5, scope: !190)
!200 = !DILocation(line: 300, column: 17, scope: !190)
!201 = !DILocation(line: 303, column: 13, scope: !190)
!202 = !DILocation(line: 304, column: 11, scope: !190)
!203 = !DILocation(line: 298, column: 21, scope: !190)
!204 = !DILocation(line: 299, column: 19, scope: !190)
!205 = distinct !DISubprogram(name: "tar_magic_is_ustar", linkageName: "tar_magic_is_ustar", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207}
!207 = !DILocalVariable(name: "c6", scope: !205, file: !1, line: 317, type: !29)
!208 = !DILocation(line: 312, column: 32, scope: !205)
!209 = !DILocation(line: 313, column: 32, scope: !205)
!210 = !DILocation(line: 314, column: 32, scope: !205)
!211 = !DILocation(line: 315, column: 31, scope: !205)
!212 = !DILocation(line: 316, column: 32, scope: !205)
!213 = !DILocation(line: 317, column: 5, scope: !205)
!214 = !DILocation(line: 317, scope: !205)
!215 = !DILocation(line: 318, column: 18, scope: !205)
!216 = !DILocation(line: 319, column: 19, scope: !205)
!217 = !DILocation(line: 320, column: 5, scope: !205)
!218 = distinct !DISubprogram(name: "tar_full_name", linkageName: "tar_full_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221}
!220 = !DILocalVariable(name: "name", scope: !218, file: !1, line: 324, type: !29)
!221 = !DILocalVariable(name: "prefix", scope: !218, file: !1, line: 325, type: !29)
!222 = !DILocation(line: 324, column: 5, scope: !218)
!223 = !DILocation(line: 324, scope: !218)
!224 = !DILocation(line: 325, column: 5, scope: !218)
!225 = !DILocation(line: 325, scope: !218)
!226 = !DILocation(line: 326, column: 28, scope: !218)
!227 = !DILocation(line: 327, column: 5, scope: !218)
!228 = distinct !DISubprogram(name: "tar_push_entry", linkageName: "tar_push_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!229 = !DILocation(line: 336, column: 19, scope: !228)
!230 = distinct !DISubprogram(name: "tar_parse", linkageName: "tar_parse", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248}
!232 = !DILocalVariable(name: "total", scope: !230, file: !1, line: 344, type: !29)
!233 = !DILocalVariable(name: "block", scope: !230, file: !1, line: 348, type: !29)
!234 = !DILocalVariable(name: "archive", scope: !230, file: !1, line: 356, type: !29)
!235 = !DILocalVariable(name: "off", scope: !230, file: !1, line: 357, type: !29)
!236 = !DILocalVariable(name: "entries", scope: !230, file: !1, line: 358, type: !29)
!237 = !DILocalVariable(name: "mode_field", scope: !230, file: !1, line: 376, type: !29)
!238 = !DILocalVariable(name: "mode", scope: !230, file: !1, line: 377, type: !29)
!239 = !DILocalVariable(name: "size_field", scope: !230, file: !1, line: 382, type: !29)
!240 = !DILocalVariable(name: "size", scope: !230, file: !1, line: 383, type: !29)
!241 = !DILocalVariable(name: "chk_field", scope: !230, file: !1, line: 391, type: !29)
!242 = !DILocalVariable(name: "stored_chk", scope: !230, file: !1, line: 392, type: !29)
!243 = !DILocalVariable(name: "computed_chk", scope: !230, file: !1, line: 396, type: !29)
!244 = !DILocalVariable(name: "typeflag", scope: !230, file: !1, line: 401, type: !29)
!245 = !DILocalVariable(name: "data_blocks", scope: !230, file: !1, line: 411, type: !29)
!246 = !DILocalVariable(name: "data_bytes", scope: !230, file: !1, line: 412, type: !29)
!247 = !DILocalVariable(name: "full_name", scope: !230, file: !1, line: 427, type: !29)
!248 = !DILocalVariable(name: "body", scope: !230, file: !1, line: 429, type: !29)
!249 = !DILocation(line: 344, column: 5, scope: !230)
!250 = !DILocation(line: 344, scope: !230)
!251 = !DILocation(line: 346, column: 9, scope: !230)
!252 = !DILocation(line: 348, column: 5, scope: !230)
!253 = !DILocation(line: 348, scope: !230)
!254 = !DILocation(line: 350, column: 9, scope: !230)
!255 = !DILocation(line: 353, column: 9, scope: !230)
!256 = !DILocation(line: 356, column: 5, scope: !230)
!257 = !DILocation(line: 356, scope: !230)
!258 = !DILocation(line: 357, column: 5, scope: !230)
!259 = !DILocation(line: 357, scope: !230)
!260 = !DILocation(line: 358, column: 5, scope: !230)
!261 = !DILocation(line: 358, scope: !230)
!262 = !DILocation(line: 359, column: 5, scope: !230)
!263 = !DILocation(line: 447, column: 5, scope: !230)
!264 = !DILocation(line: 362, column: 13, scope: !230)
!265 = !DILocation(line: 367, column: 13, scope: !230)
!266 = !DILocation(line: 372, column: 13, scope: !230)
!267 = !DILocation(line: 376, column: 9, scope: !230)
!268 = !DILocation(line: 376, scope: !230)
!269 = !DILocation(line: 377, column: 9, scope: !230)
!270 = !DILocation(line: 377, scope: !230)
!271 = !DILocation(line: 379, column: 13, scope: !230)
!272 = !DILocation(line: 382, column: 9, scope: !230)
!273 = !DILocation(line: 382, scope: !230)
!274 = !DILocation(line: 383, column: 9, scope: !230)
!275 = !DILocation(line: 383, scope: !230)
!276 = !DILocation(line: 385, column: 13, scope: !230)
!277 = !DILocation(line: 388, column: 13, scope: !230)
!278 = !DILocation(line: 391, column: 9, scope: !230)
!279 = !DILocation(line: 391, scope: !230)
!280 = !DILocation(line: 392, column: 9, scope: !230)
!281 = !DILocation(line: 392, scope: !230)
!282 = !DILocation(line: 394, column: 13, scope: !230)
!283 = !DILocation(line: 396, column: 9, scope: !230)
!284 = !DILocation(line: 396, scope: !230)
!285 = !DILocation(line: 398, column: 13, scope: !230)
!286 = !DILocation(line: 401, column: 9, scope: !230)
!287 = !DILocation(line: 401, scope: !230)
!288 = !DILocation(line: 405, column: 13, scope: !230)
!289 = !DILocation(line: 408, column: 13, scope: !230)
!290 = !DILocation(line: 411, column: 9, scope: !230)
!291 = !DILocation(line: 411, scope: !230)
!292 = !DILocation(line: 412, column: 9, scope: !230)
!293 = !DILocation(line: 412, scope: !230)
!294 = !DILocation(line: 414, column: 13, scope: !230)
!295 = !DILocation(line: 419, column: 17, scope: !230)
!296 = !DILocation(line: 420, column: 13, scope: !230)
!297 = !DILocation(line: 423, column: 17, scope: !230)
!298 = !DILocation(line: 424, column: 13, scope: !230)
!299 = !DILocation(line: 427, column: 9, scope: !230)
!300 = !DILocation(line: 427, scope: !230)
!301 = !DILocation(line: 429, column: 9, scope: !230)
!302 = !DILocation(line: 429, scope: !230)
!303 = !DILocation(line: 432, column: 22, scope: !230)
!304 = !{!305, !305, i64 0}
!305 = !{!"vela_ptr", !16, i64 0}
!306 = !DILocation(line: 439, column: 17, scope: !230)
!307 = !DILocation(line: 441, column: 13, scope: !230)
!308 = !DILocation(line: 444, column: 13, scope: !230)
