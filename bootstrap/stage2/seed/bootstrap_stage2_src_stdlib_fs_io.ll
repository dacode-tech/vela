; ModuleID = 'bootstrap/stage2/src/stdlib/fs_io.vl'
source_filename = "bootstrap/stage2/src/stdlib/fs_io.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@__FS_IO_TMP_COUNTER = global i64 0
@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".tmp.\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @__libc_strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @fs_open_read(i64)

declare i64 @fs_open_write(i64, i64)

declare i64 @fs_close(i64)

declare i64 @fs_read(i64, i64, i64)

declare i64 @fs_write(i64, i64, i64)

declare i64 @fs_unlink(i64)

declare i64 @fs_rmdir(i64)

declare i64 @fs_rename(i64, i64)

declare i64 @fs_mkdir(i64, i64)

declare i64 @fs_access_exists(i64)

declare i64 @fs_lseek_end(i64)

declare i64 @fs_lseek_set(i64, i64)

declare i64 @fs_realpath(i64)

declare i64 @fs_opendir(i64)

declare i64 @fs_closedir(i64)

declare i64 @fs_buf_alloc(i64)

declare i64 @fs_buf_free(i64)

declare i64 @fs_buf_store_byte(i64, i64)

declare i64 @fs_buf_memcpy(i64, i64, i64)

declare i64 @fs_make_string(i64, i64)

declare i64 @fs_cstr_to_string(i64)

declare i64 @fs_cstr_strlen(i64)

declare i64 @fs_libc_free(i64)

declare i64 @fs_getpid()

declare i64 @fs_stat_size(i64)

declare i64 @fs_stat_mode(i64)

declare i64 @fs_stat_kind(i64)

declare i64 @fs_readdir_name(i64)

declare i64 @fs_errno()

define i64 @FsReadResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @FsReadResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsReadResult.__field_get_contents(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %contents = load i64, ptr %f.ptr, align 8
  ret i64 %contents
}

define i64 @FsReadResult.__field_set_contents(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsReadResult.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_code = load i64, ptr %f.ptr, align 8
  ret i64 %error_code
}

define i64 @FsReadResult.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsReadResult.__field_get_error_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %error_path = load i64, ptr %f.ptr, align 8
  ret i64 %error_path
}

define i64 @FsReadResult.__field_set_error_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsWriteResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @FsWriteResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsWriteResult.__field_get_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %bytes = load i64, ptr %f.ptr, align 8
  ret i64 %bytes
}

define i64 @FsWriteResult.__field_set_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsWriteResult.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_code = load i64, ptr %f.ptr, align 8
  ret i64 %error_code
}

define i64 @FsWriteResult.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsWriteResult.__field_get_error_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %error_path = load i64, ptr %f.ptr, align 8
  ret i64 %error_path
}

define i64 @FsWriteResult.__field_set_error_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsListResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @FsListResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsListResult.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @FsListResult.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsListResult.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_code = load i64, ptr %f.ptr, align 8
  ret i64 %error_code
}

define i64 @FsListResult.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsListResult.__field_get_error_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %error_path = load i64, ptr %f.ptr, align 8
  ret i64 %error_path
}

define i64 @FsListResult.__field_set_error_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsStatResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @FsStatResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsStatResult.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @FsStatResult.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsStatResult.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @FsStatResult.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsStatResult.__field_get_permissions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %permissions = load i64, ptr %f.ptr, align 8
  ret i64 %permissions
}

define i64 @FsStatResult.__field_set_permissions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsStatResult.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %error_code = load i64, ptr %f.ptr, align 8
  ret i64 %error_code
}

define i64 @FsStatResult.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsStatResult.__field_get_error_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %error_path = load i64, ptr %f.ptr, align 8
  ret i64 %error_path
}

define i64 @FsStatResult.__field_set_error_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsPathResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @FsPathResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsPathResult.__field_get_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @FsPathResult.__field_set_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsPathResult.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_code = load i64, ptr %f.ptr, align 8
  ret i64 %error_code
}

define i64 @FsPathResult.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsPathResult.__field_get_error_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %error_path = load i64, ptr %f.ptr, align 8
  ret i64 %error_path
}

define i64 @FsPathResult.__field_set_error_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @fs_read_ok(i64 %0) !dbg !2 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %field, align 8
  ret i64 %ok
}

define i64 @fs_read_contents(i64 %0) !dbg !9 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %contents = load i64, ptr %field, align 8
  ret i64 %contents
}

define i64 @fs_read_error_code(i64 %0) !dbg !10 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_code = load i64, ptr %field, align 8
  ret i64 %error_code
}

define i64 @fs_write_ok(i64 %0) !dbg !11 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %field, align 8
  ret i64 %ok
}

define i64 @fs_write_bytes(i64 %0) !dbg !12 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %bytes = load i64, ptr %field, align 8
  ret i64 %bytes
}

define i64 @fs_write_error_code(i64 %0) !dbg !13 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_code = load i64, ptr %field, align 8
  ret i64 %error_code
}

define i64 @fs_list_ok(i64 %0) !dbg !14 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %field, align 8
  ret i64 %ok
}

define i64 @fs_list_count(i64 %0) !dbg !15 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %entries = load i64, ptr %field, align 8
  %call = call i64 @List.len(i64 %entries)
  ret i64 %call
}

declare i64 @List.len(i64)

define i64 @fs_list_contains(i64 %0, i64 %1) !dbg !16 {
entry:
  %r = alloca i64, align 8
  store i64 %0, ptr %r, align 8
  %name = alloca i64, align 8
  store i64 %1, ptr %name, align 8
  %r1 = load i64, ptr %r, align 8, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %field, align 8
  %not.cmp = icmp eq i64 %ok, 0
  %not = zext i1 %not.cmp to i64
  %cond = trunc i64 %not to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21, !tbaa !5
    #dbg_declare(ptr %i, !18, !DIExpression(), !22)
  br label %while.cond, !dbg !23

while.cond:                                       ; preds = %merge16, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !23, !tbaa !5
  %r3 = load i64, ptr %r, align 8, !dbg !23, !tbaa !5
  %s.ptr4 = inttoptr i64 %r3 to ptr, !dbg !23
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !23
  %entries = load i64, ptr %field5, align 8, !dbg !23
  %call = call i64 @List.len(i64 %entries), !dbg !23
  %lt = icmp slt i64 %i2, %call, !dbg !23
  %lt.i64 = zext i1 %lt to i64, !dbg !23
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !23
  br i1 %cond6, label %while.body, label %while.end, !dbg !23

while.body:                                       ; preds = %while.cond
  %r7 = load i64, ptr %r, align 8, !dbg !23, !tbaa !5
  %s.ptr8 = inttoptr i64 %r7 to ptr, !dbg !23
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !23
  %entries10 = load i64, ptr %field9, align 8, !dbg !23
  %i11 = load i64, ptr %i, align 8, !dbg !23, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries10, i64 %i11), !dbg !23
  %name12 = load i64, ptr %name, align 8, !dbg !23, !tbaa !5
  %streq = call i64 @str_eq(i64 %tget, i64 %name12), !dbg !23
  %cond13 = trunc i64 %streq to i1, !dbg !23
  br i1 %cond13, label %then14, label %else15, !dbg !23

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !24

then14:                                           ; preds = %while.body
  ret i64 1, !dbg !25

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !25

merge16:                                          ; preds = %else15
  %i17 = load i64, ptr %i, align 8, !dbg !26, !tbaa !5
  %add = add i64 %i17, 1, !dbg !26
  store i64 %add, ptr %i, align 8, !dbg !26, !tbaa !5
  br label %while.cond, !dbg !26
}

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @fs_list_entry_at(i64 %0, i64 %1) !dbg !27 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %i = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %i, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  %entries = load i64, ptr %field, align 8, !dbg !24
  %i2 = load i64, ptr %i, align 8, !dbg !24, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries, i64 %i2), !dbg !24
  ret i64 %tget, !dbg !24
}

define i64 @fs_list_error_code(i64 %0) !dbg !28 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !24
  %error_code = load i64, ptr %field, align 8, !dbg !24
  ret i64 %error_code, !dbg !24
}

define i64 @fs_stat_ok(i64 %0) !dbg !29 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %ok = load i64, ptr %field, align 8, !dbg !24
  ret i64 %ok, !dbg !24
}

define i64 @fs_stat_result_size(i64 %0) !dbg !30 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  %size = load i64, ptr %field, align 8, !dbg !24
  ret i64 %size, !dbg !24
}

define i64 @fs_stat_result_kind(i64 %0) !dbg !31 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !24
  %kind = load i64, ptr %field, align 8, !dbg !24
  ret i64 %kind, !dbg !24
}

define i64 @fs_stat_error_code(i64 %0) !dbg !32 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !24
  %error_code = load i64, ptr %field, align 8, !dbg !24
  ret i64 %error_code, !dbg !24
}

define i64 @fs_path_ok(i64 %0) !dbg !33 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %ok = load i64, ptr %field, align 8, !dbg !24
  ret i64 %ok, !dbg !24
}

define i64 @fs_path_value(i64 %0) !dbg !34 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  %path = load i64, ptr %field, align 8, !dbg !24
  ret i64 %path, !dbg !24
}

define i64 @fs_path_error_code(i64 %0) !dbg !35 {
entry:
  %r = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %r, align 8, !dbg !24
  %r1 = load i64, ptr %r, align 8, !dbg !24, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !24
  %error_code = load i64, ptr %field, align 8, !dbg !24
  ret i64 %error_code, !dbg !24
}

define internal i64 @fs_io_map_errno(i64 %0) !dbg !36 {
entry:
  %e = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %e, align 8, !dbg !24
  %e1 = load i64, ptr %e, align 8, !dbg !24, !tbaa !5
  %eq = icmp eq i64 %e1, 2, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i64 1, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %e2 = load i64, ptr %e, align 8, !dbg !37, !tbaa !5
  %eq3 = icmp eq i64 %e2, 13, !dbg !37
  %eq.i644 = zext i1 %eq3 to i64, !dbg !37
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !37
  br i1 %cond5, label %then6, label %else7, !dbg !37

then6:                                            ; preds = %merge
  ret i64 2, !dbg !38

else7:                                            ; preds = %merge
  br label %merge8, !dbg !38

merge8:                                           ; preds = %else7
  %e9 = load i64, ptr %e, align 8, !dbg !38, !tbaa !5
  %eq10 = icmp eq i64 %e9, 17, !dbg !38
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !38
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !38
  br i1 %cond12, label %then13, label %else14, !dbg !38

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !39

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !39

merge15:                                          ; preds = %else14
  %e16 = load i64, ptr %e, align 8, !dbg !39, !tbaa !5
  %eq17 = icmp eq i64 %e16, 20, !dbg !39
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !39
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !39
  br i1 %cond19, label %then20, label %else21, !dbg !39

then20:                                           ; preds = %merge15
  ret i64 4, !dbg !40

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !40

merge22:                                          ; preds = %else21
  %e23 = load i64, ptr %e, align 8, !dbg !40, !tbaa !5
  %eq24 = icmp eq i64 %e23, 21, !dbg !40
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !40
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !40
  br i1 %cond26, label %then27, label %else28, !dbg !40

then27:                                           ; preds = %merge22
  ret i64 5, !dbg !41

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !41

merge29:                                          ; preds = %else28
  %e30 = load i64, ptr %e, align 8, !dbg !41, !tbaa !5
  %eq31 = icmp eq i64 %e30, 39, !dbg !41
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !41
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !41
  br i1 %cond33, label %then34, label %else35, !dbg !41

then34:                                           ; preds = %merge29
  ret i64 6, !dbg !42

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !42

merge36:                                          ; preds = %else35
  %e37 = load i64, ptr %e, align 8, !dbg !42, !tbaa !5
  %eq38 = icmp eq i64 %e37, 66, !dbg !42
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !42
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !42
  br i1 %cond40, label %then41, label %else42, !dbg !42

then41:                                           ; preds = %merge36
  ret i64 6, !dbg !43

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !43

merge43:                                          ; preds = %else42
  %e44 = load i64, ptr %e, align 8, !dbg !43, !tbaa !5
  %eq45 = icmp eq i64 %e44, 31, !dbg !43
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !43
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !43
  br i1 %cond47, label %then48, label %else49, !dbg !43

then48:                                           ; preds = %merge43
  ret i64 8, !dbg !44

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !44

merge50:                                          ; preds = %else49
  %e51 = load i64, ptr %e, align 8, !dbg !44, !tbaa !5
  %eq52 = icmp eq i64 %e51, 36, !dbg !44
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !44
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !44
  br i1 %cond54, label %then55, label %else56, !dbg !44

then55:                                           ; preds = %merge50
  ret i64 9, !dbg !45

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !45

merge57:                                          ; preds = %else56
  %e58 = load i64, ptr %e, align 8, !dbg !45, !tbaa !5
  %eq59 = icmp eq i64 %e58, 63, !dbg !45
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !45
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !45
  br i1 %cond61, label %then62, label %else63, !dbg !45

then62:                                           ; preds = %merge57
  ret i64 9, !dbg !46

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !46

merge64:                                          ; preds = %else63
  %e65 = load i64, ptr %e, align 8, !dbg !46, !tbaa !5
  %eq66 = icmp eq i64 %e65, 28, !dbg !46
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !46
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !46
  br i1 %cond68, label %then69, label %else70, !dbg !46

then69:                                           ; preds = %merge64
  ret i64 10, !dbg !47

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !47

merge71:                                          ; preds = %else70
  ret i64 7, !dbg !48
}

define internal i64 @fs_io_current_errno_code() !dbg !49 {
entry:
  %call = call i64 @fs_errno(), !dbg !50
  %call1 = call i64 @fs_io_map_errno(i64 %call), !dbg !50
  ret i64 %call1, !dbg !50
}

define internal i64 @fs_io_next_tmp_id() !dbg !51 {
entry:
  %__FS_IO_TMP_COUNTER = load i64, ptr @__FS_IO_TMP_COUNTER, align 8, !dbg !52, !tbaa !5
  %add = add i64 %__FS_IO_TMP_COUNTER, 1, !dbg !52
  store i64 %add, ptr @__FS_IO_TMP_COUNTER, align 8, !dbg !52, !tbaa !5
  %__FS_IO_TMP_COUNTER1 = load i64, ptr @__FS_IO_TMP_COUNTER, align 8, !dbg !53, !tbaa !5
  ret i64 %__FS_IO_TMP_COUNTER1, !dbg !53
}

define internal i64 @fs_io_tmp_name(i64 %0) !dbg !54 {
entry:
  %path = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %path, align 8, !dbg !53
  %call = call i64 @fs_getpid(), !dbg !58
  %pid = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %pid, align 8, !dbg !58
    #dbg_declare(ptr %pid, !56, !DIExpression(), !59)
  %call1 = call i64 @fs_io_next_tmp_id(), !dbg !60
  %seq = alloca i64, align 8, !dbg !60
  store i64 %call1, ptr %seq, align 8, !dbg !60
    #dbg_declare(ptr %seq, !57, !DIExpression(), !61)
  %path2 = load i64, ptr %path, align 8, !dbg !62, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %path2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !62
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !62
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !62
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !62
  %istr5 = call i64 @__vela_i64_to_string(i64 %call1), !dbg !62
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %istr5), !dbg !62
  ret i64 %concat6, !dbg !62
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @fs_read_file(i64 %0) !dbg !63 {
entry:
  %path = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %path, align 8, !dbg !62
  %path1 = load i64, ptr %path, align 8, !dbg !74, !tbaa !5
  %call = call i64 @fs_open_read(i64 %path1), !dbg !74
  %fd = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %fd, align 8, !dbg !74
    #dbg_declare(ptr %fd, !65, !DIExpression(), !75)
  %lt = icmp slt i64 %call, 0, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %cond = trunc i64 %lt.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !76
  store i64 0, ptr %field, align 8, !dbg !76
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !76
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !76
  %call3 = call i64 @fs_io_current_errno_code(), !dbg !76
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !76
  store i64 %call3, ptr %field4, align 8, !dbg !76
  %path5 = load i64, ptr %path, align 8, !dbg !76, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !76
  store i64 %path5, ptr %field6, align 8, !dbg !76
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !76
  ret i64 %struct.i64, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %call7 = call i64 @fs_lseek_end(i64 %call), !dbg !77
  %size = alloca i64, align 8, !dbg !77
  store i64 %call7, ptr %size, align 8, !dbg !77
    #dbg_declare(ptr %size, !66, !DIExpression(), !78)
  %lt8 = icmp slt i64 %call7, 0, !dbg !77
  %lt.i649 = zext i1 %lt8 to i64, !dbg !77
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !77
  br i1 %cond10, label %then11, label %else12, !dbg !77

then11:                                           ; preds = %merge
  %call14 = call i64 @fs_io_current_errno_code(), !dbg !79
  %ec = alloca i64, align 8, !dbg !79
  store i64 %call14, ptr %ec, align 8, !dbg !79
    #dbg_declare(ptr %ec, !67, !DIExpression(), !80)
  %call15 = call i64 @fs_close(i64 %call), !dbg !79
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !81
  store i64 0, ptr %field17, align 8, !dbg !81
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !81
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !81
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !81
  store i64 %call14, ptr %field19, align 8, !dbg !81
  %path20 = load i64, ptr %path, align 8, !dbg !81, !tbaa !5
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !81
  store i64 %path20, ptr %field21, align 8, !dbg !81
  %struct.i6422 = ptrtoint ptr %struct16 to i64, !dbg !81
  ret i64 %struct.i6422, !dbg !81

else12:                                           ; preds = %merge
  br label %merge13, !dbg !81

merge13:                                          ; preds = %else12
  %call23 = call i64 @fs_lseek_set(i64 %call, i64 0), !dbg !81
  %eq = icmp eq i64 %call7, 0, !dbg !81
  %eq.i64 = zext i1 %eq to i64, !dbg !81
  %cond24 = trunc i64 %eq.i64 to i1, !dbg !81
  br i1 %cond24, label %then25, label %else26, !dbg !81

then25:                                           ; preds = %merge13
  %call28 = call i64 @fs_close(i64 %call), !dbg !81
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !82
  store i64 1, ptr %field30, align 8, !dbg !82
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field31, align 8, !dbg !82
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !82
  store i64 0, ptr %field32, align 8, !dbg !82
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 3, !dbg !82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field33, align 8, !dbg !82
  %struct.i6434 = ptrtoint ptr %struct29 to i64, !dbg !82
  ret i64 %struct.i6434, !dbg !82

else26:                                           ; preds = %merge13
  br label %merge27, !dbg !82

merge27:                                          ; preds = %else26
  %add = add i64 %call7, 1, !dbg !83
  %call35 = call i64 @fs_buf_alloc(i64 %add), !dbg !83
  %buf = alloca i64, align 8, !dbg !83
  store i64 %call35, ptr %buf, align 8, !dbg !83
    #dbg_declare(ptr %buf, !68, !DIExpression(), !84)
  %eq36 = icmp eq i64 %call35, 0, !dbg !83
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !83
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !83
  br i1 %cond38, label %then39, label %else40, !dbg !83

then39:                                           ; preds = %merge27
  %call42 = call i64 @fs_close(i64 %call), !dbg !83
  %struct43 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 0, !dbg !85
  store i64 0, ptr %field44, align 8, !dbg !85
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 1, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field45, align 8, !dbg !85
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 2, !dbg !85
  store i64 7, ptr %field46, align 8, !dbg !85
  %path47 = load i64, ptr %path, align 8, !dbg !85, !tbaa !5
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 3, !dbg !85
  store i64 %path47, ptr %field48, align 8, !dbg !85
  %struct.i6449 = ptrtoint ptr %struct43 to i64, !dbg !85
  ret i64 %struct.i6449, !dbg !85

else40:                                           ; preds = %merge27
  br label %merge41, !dbg !85

merge41:                                          ; preds = %else40
  %total = alloca i64, align 8, !dbg !86
  store i64 0, ptr %total, align 8, !dbg !86, !tbaa !5
    #dbg_declare(ptr %total, !69, !DIExpression(), !87)
  %read_err = alloca i64, align 8, !dbg !88
  store i64 0, ptr %read_err, align 8, !dbg !88, !tbaa !5
    #dbg_declare(ptr %read_err, !70, !DIExpression(), !89)
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %merge61, %merge41
  %total50 = load i64, ptr %total, align 8, !dbg !90, !tbaa !5
  %lt51 = icmp slt i64 %total50, %call7, !dbg !90
  %lt.i6452 = zext i1 %lt51 to i64, !dbg !90
  %cond53 = trunc i64 %lt.i6452 to i1, !dbg !90
  br i1 %cond53, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %total54 = load i64, ptr %total, align 8, !dbg !91, !tbaa !5
  %add55 = add i64 %call35, %total54, !dbg !91
  %total56 = load i64, ptr %total, align 8, !dbg !91, !tbaa !5
  %sub = sub i64 %call7, %total56, !dbg !91
  %call57 = call i64 @fs_read(i64 %call, i64 %add55, i64 %sub), !dbg !91
  %n = alloca i64, align 8, !dbg !91
  store i64 %call57, ptr %n, align 8, !dbg !91
    #dbg_declare(ptr %n, !71, !DIExpression(), !92)
  %le = icmp sle i64 %call57, 0, !dbg !91
  %le.i64 = zext i1 %le to i64, !dbg !91
  %cond58 = trunc i64 %le.i64 to i1, !dbg !91
  br i1 %cond58, label %then59, label %else60, !dbg !91

while.end:                                        ; preds = %merge67, %then65, %while.cond
  %call72 = call i64 @fs_close(i64 %call), !dbg !93
  %read_err73 = load i64, ptr %read_err, align 8, !dbg !93, !tbaa !5
  %cond74 = trunc i64 %read_err73 to i1, !dbg !93
  br i1 %cond74, label %then75, label %else76, !dbg !93

then59:                                           ; preds = %while.body
  %eq62 = icmp eq i64 %call57, 0, !dbg !91
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !91
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !91
  br i1 %cond64, label %then65, label %else66, !dbg !91

else60:                                           ; preds = %while.body
  br label %merge61, !dbg !94

merge61:                                          ; preds = %else60, %post.break68
  %ifval69 = phi i64 [ 0, %post.break68 ], [ 0, %else60 ], !dbg !94
  %total70 = load i64, ptr %total, align 8, !dbg !93, !tbaa !5
  %add71 = add i64 %total70, %call57, !dbg !93
  store i64 %add71, ptr %total, align 8, !dbg !93, !tbaa !5
  br label %while.cond, !dbg !93

then65:                                           ; preds = %then59
  store i64 0, ptr %read_err, align 8, !dbg !95, !tbaa !5
  br label %while.end, !dbg !96

else66:                                           ; preds = %then59
  br label %merge67, !dbg !96

merge67:                                          ; preds = %else66, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else66 ], !dbg !96
  store i64 1, ptr %read_err, align 8, !dbg !97, !tbaa !5
  br label %while.end, !dbg !94

post.break:                                       ; No predecessors!
  br label %merge67, !dbg !96

post.break68:                                     ; No predecessors!
  br label %merge61, !dbg !94

then75:                                           ; preds = %while.end
  %call78 = call i64 @fs_io_current_errno_code(), !dbg !98
  %ec79 = alloca i64, align 8, !dbg !98
  store i64 %call78, ptr %ec79, align 8, !dbg !98
    #dbg_declare(ptr %ec79, !72, !DIExpression(), !99)
  %call80 = call i64 @fs_buf_free(i64 %call35), !dbg !98
  %struct81 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 0, !dbg !100
  store i64 0, ptr %field82, align 8, !dbg !100
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 1, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field83, align 8, !dbg !100
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 2, !dbg !100
  store i64 %call78, ptr %field84, align 8, !dbg !100
  %path85 = load i64, ptr %path, align 8, !dbg !100, !tbaa !5
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 3, !dbg !100
  store i64 %path85, ptr %field86, align 8, !dbg !100
  %struct.i6487 = ptrtoint ptr %struct81 to i64, !dbg !100
  ret i64 %struct.i6487, !dbg !100

else76:                                           ; preds = %while.end
  br label %merge77, !dbg !100

merge77:                                          ; preds = %else76
  %total88 = load i64, ptr %total, align 8, !dbg !101, !tbaa !5
  %call89 = call i64 @fs_make_string(i64 %call35, i64 %total88), !dbg !101
  %s = alloca i64, align 8, !dbg !101
  store i64 %call89, ptr %s, align 8, !dbg !101
    #dbg_declare(ptr %s, !73, !DIExpression(), !102)
  %call90 = call i64 @fs_buf_free(i64 %call35), !dbg !101
  %struct91 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 0, !dbg !103
  store i64 1, ptr %field92, align 8, !dbg !103
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 1, !dbg !103
  store i64 %call89, ptr %field93, align 8, !dbg !103
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 2, !dbg !103
  store i64 0, ptr %field94, align 8, !dbg !103
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct91, i32 0, i32 3, !dbg !103
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field95, align 8, !dbg !103
  %struct.i6496 = ptrtoint ptr %struct91 to i64, !dbg !103
  ret i64 %struct.i6496, !dbg !103
}

declare noalias ptr @malloc(i32)

define internal i64 @fs_io_write_inner(i64 %0, i64 %1) !dbg !104 {
entry:
  %path = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %path, align 8, !dbg !103
  %contents = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %contents, align 8, !dbg !103
  %path1 = load i64, ptr %path, align 8, !dbg !111, !tbaa !5
  %call = call i64 @fs_open_write(i64 %path1, i64 420), !dbg !111
  %fd = alloca i64, align 8, !dbg !111
  store i64 %call, ptr %fd, align 8, !dbg !111
    #dbg_declare(ptr %fd, !106, !DIExpression(), !112)
  %lt = icmp slt i64 %call, 0, !dbg !111
  %lt.i64 = zext i1 %lt to i64, !dbg !111
  %cond = trunc i64 %lt.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !113
  store i64 0, ptr %field, align 8, !dbg !113
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !113
  store i64 0, ptr %field2, align 8, !dbg !113
  %call3 = call i64 @fs_io_current_errno_code(), !dbg !113
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !113
  store i64 %call3, ptr %field4, align 8, !dbg !113
  %path5 = load i64, ptr %path, align 8, !dbg !113, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !113
  store i64 %path5, ptr %field6, align 8, !dbg !113
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !113
  ret i64 %struct.i64, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %contents7 = load i64, ptr %contents, align 8, !dbg !114, !tbaa !5
  %call8 = call i64 @__libc_strlen(i64 %contents7), !dbg !114
  %len = alloca i64, align 8, !dbg !114
  store i64 %call8, ptr %len, align 8, !dbg !114
    #dbg_declare(ptr %len, !107, !DIExpression(), !115)
  %total = alloca i64, align 8, !dbg !116
  store i64 0, ptr %total, align 8, !dbg !116, !tbaa !5
    #dbg_declare(ptr %total, !108, !DIExpression(), !117)
  %write_err = alloca i64, align 8, !dbg !118
  store i64 0, ptr %write_err, align 8, !dbg !118, !tbaa !5
    #dbg_declare(ptr %write_err, !109, !DIExpression(), !119)
  br label %while.cond, !dbg !120

while.cond:                                       ; preds = %merge20, %merge
  %total9 = load i64, ptr %total, align 8, !dbg !120, !tbaa !5
  %lt10 = icmp slt i64 %total9, %call8, !dbg !120
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !120
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !120
  br i1 %cond12, label %while.body, label %while.end, !dbg !120

while.body:                                       ; preds = %while.cond
  %contents13 = load i64, ptr %contents, align 8, !dbg !121, !tbaa !5
  %total14 = load i64, ptr %total, align 8, !dbg !121, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %contents13, i64 %total14), !dbg !121
  %total15 = load i64, ptr %total, align 8, !dbg !121, !tbaa !5
  %sub = sub i64 %call8, %total15, !dbg !121
  %call16 = call i64 @fs_write(i64 %call, i64 %concat, i64 %sub), !dbg !121
  %n = alloca i64, align 8, !dbg !121
  store i64 %call16, ptr %n, align 8, !dbg !121
    #dbg_declare(ptr %n, !110, !DIExpression(), !122)
  %le = icmp sle i64 %call16, 0, !dbg !121
  %le.i64 = zext i1 %le to i64, !dbg !121
  %cond17 = trunc i64 %le.i64 to i1, !dbg !121
  br i1 %cond17, label %then18, label %else19, !dbg !121

while.end:                                        ; preds = %then18, %while.cond
  %call22 = call i64 @fs_close(i64 %call), !dbg !123
  %write_err23 = load i64, ptr %write_err, align 8, !dbg !123, !tbaa !5
  %cond24 = trunc i64 %write_err23 to i1, !dbg !123
  br i1 %cond24, label %then25, label %else26, !dbg !123

then18:                                           ; preds = %while.body
  store i64 1, ptr %write_err, align 8, !dbg !124, !tbaa !5
  br label %while.end, !dbg !125

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !125

merge20:                                          ; preds = %else19, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else19 ], !dbg !125
  %total21 = load i64, ptr %total, align 8, !dbg !123, !tbaa !5
  %add = add i64 %total21, %call16, !dbg !123
  store i64 %add, ptr %total, align 8, !dbg !123, !tbaa !5
  br label %while.cond, !dbg !123

post.break:                                       ; No predecessors!
  br label %merge20, !dbg !125

then25:                                           ; preds = %while.end
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !126
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !126
  store i64 0, ptr %field29, align 8, !dbg !126
  %total30 = load i64, ptr %total, align 8, !dbg !126, !tbaa !5
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !126
  store i64 %total30, ptr %field31, align 8, !dbg !126
  %call32 = call i64 @fs_io_current_errno_code(), !dbg !126
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !126
  store i64 %call32, ptr %field33, align 8, !dbg !126
  %path34 = load i64, ptr %path, align 8, !dbg !126, !tbaa !5
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct28, i32 0, i32 3, !dbg !126
  store i64 %path34, ptr %field35, align 8, !dbg !126
  %struct.i6436 = ptrtoint ptr %struct28 to i64, !dbg !126
  ret i64 %struct.i6436, !dbg !126

else26:                                           ; preds = %while.end
  br label %merge27, !dbg !126

merge27:                                          ; preds = %else26
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !127
  store i64 1, ptr %field38, align 8, !dbg !127
  %total39 = load i64, ptr %total, align 8, !dbg !127, !tbaa !5
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !127
  store i64 %total39, ptr %field40, align 8, !dbg !127
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !127
  store i64 0, ptr %field41, align 8, !dbg !127
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 3, !dbg !127
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !127
  %struct.i6443 = ptrtoint ptr %struct37 to i64, !dbg !127
  ret i64 %struct.i6443, !dbg !127
}

define i64 @fs_write_file(i64 %0, i64 %1) !dbg !128 {
entry:
  %path = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %path, align 8, !dbg !127
  %contents = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %contents, align 8, !dbg !127
  %path1 = load i64, ptr %path, align 8, !dbg !129, !tbaa !5
  %contents2 = load i64, ptr %contents, align 8, !dbg !129, !tbaa !5
  %call = call i64 @fs_io_write_inner(i64 %path1, i64 %contents2), !dbg !129
  ret i64 %call, !dbg !129
}

define i64 @fs_write_file_atomic(i64 %0, i64 %1) !dbg !130 {
entry:
  %path = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %path, align 8, !dbg !129
  %contents = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %contents, align 8, !dbg !129
  %path1 = load i64, ptr %path, align 8, !dbg !136, !tbaa !5
  %call = call i64 @fs_io_tmp_name(i64 %path1), !dbg !136
  %tmp = alloca i64, align 8, !dbg !136
  store i64 %call, ptr %tmp, align 8, !dbg !136
    #dbg_declare(ptr %tmp, !132, !DIExpression(), !137)
  %contents2 = load i64, ptr %contents, align 8, !dbg !138, !tbaa !5
  %call3 = call i64 @fs_io_write_inner(i64 %call, i64 %contents2), !dbg !138
  %wr = alloca i64, align 8, !dbg !138
  store i64 %call3, ptr %wr, align 8, !dbg !138
    #dbg_declare(ptr %wr, !133, !DIExpression(), !139)
  %s.ptr = inttoptr i64 %call3 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !138
  %ok = load i64, ptr %field, align 8, !dbg !138
  %not.cmp = icmp eq i64 %ok, 0, !dbg !138
  %not = zext i1 %not.cmp to i64, !dbg !138
  %cond = trunc i64 %not to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  ret i64 %call3, !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %path4 = load i64, ptr %path, align 8, !dbg !141, !tbaa !5
  %call5 = call i64 @fs_rename(i64 %call, i64 %path4), !dbg !141
  %rc = alloca i64, align 8, !dbg !141
  store i64 %call5, ptr %rc, align 8, !dbg !141
    #dbg_declare(ptr %rc, !134, !DIExpression(), !142)
  %ne = icmp ne i64 %call5, 0, !dbg !141
  %ne.i64 = zext i1 %ne to i64, !dbg !141
  %cond6 = trunc i64 %ne.i64 to i1, !dbg !141
  br i1 %cond6, label %then7, label %else8, !dbg !141

then7:                                            ; preds = %merge
  %call10 = call i64 @fs_io_current_errno_code(), !dbg !143
  %ec = alloca i64, align 8, !dbg !143
  store i64 %call10, ptr %ec, align 8, !dbg !143
    #dbg_declare(ptr %ec, !135, !DIExpression(), !144)
  %call11 = call i64 @fs_unlink(i64 %call), !dbg !143
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !145
  store i64 0, ptr %field12, align 8, !dbg !145
  %s.ptr13 = inttoptr i64 %call3 to ptr, !dbg !145
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !145
  %bytes = load i64, ptr %field14, align 8, !dbg !145
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !145
  store i64 %bytes, ptr %field15, align 8, !dbg !145
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !145
  store i64 %call10, ptr %field16, align 8, !dbg !145
  %path17 = load i64, ptr %path, align 8, !dbg !145, !tbaa !5
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !145
  store i64 %path17, ptr %field18, align 8, !dbg !145
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !145
  ret i64 %struct.i64, !dbg !145

else8:                                            ; preds = %merge
  br label %merge9, !dbg !145

merge9:                                           ; preds = %else8
  ret i64 %call3, !dbg !146
}

define i64 @fs_file_exists(i64 %0) !dbg !147 {
entry:
  %path = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %path, align 8, !dbg !146
  %path1 = load i64, ptr %path, align 8, !dbg !146, !tbaa !5
  %call = call i64 @fs_access_exists(i64 %path1), !dbg !146
  %ne = icmp ne i64 %call, 1, !dbg !146
  %ne.i64 = zext i1 %ne to i64, !dbg !146
  %cond = trunc i64 %ne.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  ret i64 0, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !151, !tbaa !5
  %call3 = call i64 @fs_stat_kind(i64 %path2), !dbg !151
  %k = alloca i64, align 8, !dbg !151
  store i64 %call3, ptr %k, align 8, !dbg !151
    #dbg_declare(ptr %k, !149, !DIExpression(), !152)
  %eq = icmp eq i64 %call3, 0, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  ret i64 %eq.i64, !dbg !153
}

define i64 @fs_dir_exists(i64 %0) !dbg !154 {
entry:
  %path = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %path, align 8, !dbg !153
  %path1 = load i64, ptr %path, align 8, !dbg !153, !tbaa !5
  %call = call i64 @fs_access_exists(i64 %path1), !dbg !153
  %ne = icmp ne i64 %call, 1, !dbg !153
  %ne.i64 = zext i1 %ne to i64, !dbg !153
  %cond = trunc i64 %ne.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  ret i64 0, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !158, !tbaa !5
  %call3 = call i64 @fs_stat_kind(i64 %path2), !dbg !158
  %k = alloca i64, align 8, !dbg !158
  store i64 %call3, ptr %k, align 8, !dbg !158
    #dbg_declare(ptr %k, !156, !DIExpression(), !159)
  %eq = icmp eq i64 %call3, 1, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  ret i64 %eq.i64, !dbg !160
}

define i64 @fs_stat(i64 %0) !dbg !161 {
entry:
  %path = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %path, align 8, !dbg !160
  %path1 = load i64, ptr %path, align 8, !dbg !160, !tbaa !5
  %call = call i64 @fs_access_exists(i64 %path1), !dbg !160
  %ne = icmp ne i64 %call, 1, !dbg !160
  %ne.i64 = zext i1 %ne to i64, !dbg !160
  %cond = trunc i64 %ne.i64 to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !167
  store i64 0, ptr %field, align 8, !dbg !167
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !167
  store i64 0, ptr %field2, align 8, !dbg !167
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !167
  store i64 0, ptr %field3, align 8, !dbg !167
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !167
  store i64 0, ptr %field4, align 8, !dbg !167
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !167
  store i64 1, ptr %field5, align 8, !dbg !167
  %path6 = load i64, ptr %path, align 8, !dbg !167, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !167
  store i64 %path6, ptr %field7, align 8, !dbg !167
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !167
  ret i64 %struct.i64, !dbg !167

else:                                             ; preds = %entry
  br label %merge, !dbg !167

merge:                                            ; preds = %else
  %path8 = load i64, ptr %path, align 8, !dbg !168, !tbaa !5
  %call9 = call i64 @fs_stat_size(i64 %path8), !dbg !168
  %size = alloca i64, align 8, !dbg !168
  store i64 %call9, ptr %size, align 8, !dbg !168
    #dbg_declare(ptr %size, !163, !DIExpression(), !169)
  %path10 = load i64, ptr %path, align 8, !dbg !170, !tbaa !5
  %call11 = call i64 @fs_stat_mode(i64 %path10), !dbg !170
  %mode = alloca i64, align 8, !dbg !170
  store i64 %call11, ptr %mode, align 8, !dbg !170
    #dbg_declare(ptr %mode, !164, !DIExpression(), !171)
  %path12 = load i64, ptr %path, align 8, !dbg !172, !tbaa !5
  %call13 = call i64 @fs_stat_kind(i64 %path12), !dbg !172
  %kind = alloca i64, align 8, !dbg !172
  store i64 %call13, ptr %kind, align 8, !dbg !172
    #dbg_declare(ptr %kind, !165, !DIExpression(), !173)
  %lt = icmp slt i64 %call9, 0, !dbg !172
  %lt.i64 = zext i1 %lt to i64, !dbg !172
  %or.l = trunc i64 %lt.i64 to i1, !dbg !172
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !172

or.rhs:                                           ; preds = %merge
  %lt14 = icmp slt i64 %call11, 0, !dbg !172
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !172
  br label %or.merge, !dbg !172

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %lt.i6415, %or.rhs ], !dbg !172
  %or.l16 = trunc i64 %or to i1, !dbg !172
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !172

or.rhs17:                                         ; preds = %or.merge
  %lt19 = icmp slt i64 %call13, 0, !dbg !172
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !172
  br label %or.merge18, !dbg !172

or.merge18:                                       ; preds = %or.rhs17, %or.merge
  %or21 = phi i64 [ 1, %or.merge ], [ %lt.i6420, %or.rhs17 ], !dbg !172
  %cond22 = trunc i64 %or21 to i1, !dbg !172
  br i1 %cond22, label %then23, label %else24, !dbg !172

then23:                                           ; preds = %or.merge18
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !174
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !174
  store i64 0, ptr %field27, align 8, !dbg !174
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !174
  store i64 0, ptr %field28, align 8, !dbg !174
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !174
  store i64 0, ptr %field29, align 8, !dbg !174
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !174
  store i64 0, ptr %field30, align 8, !dbg !174
  %call31 = call i64 @fs_io_current_errno_code(), !dbg !174
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 4, !dbg !174
  store i64 %call31, ptr %field32, align 8, !dbg !174
  %path33 = load i64, ptr %path, align 8, !dbg !174, !tbaa !5
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 5, !dbg !174
  store i64 %path33, ptr %field34, align 8, !dbg !174
  %struct.i6435 = ptrtoint ptr %struct26 to i64, !dbg !174
  ret i64 %struct.i6435, !dbg !174

else24:                                           ; preds = %or.merge18
  br label %merge25, !dbg !174

merge25:                                          ; preds = %else24
  %rem = srem i64 %call11, 512, !dbg !175
  %perms = alloca i64, align 8, !dbg !175
  store i64 %rem, ptr %perms, align 8, !dbg !175
    #dbg_declare(ptr %perms, !166, !DIExpression(), !176)
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !177
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !177
  store i64 1, ptr %field37, align 8, !dbg !177
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !177
  store i64 %call9, ptr %field38, align 8, !dbg !177
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 2, !dbg !177
  store i64 %call13, ptr %field39, align 8, !dbg !177
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 3, !dbg !177
  store i64 %rem, ptr %field40, align 8, !dbg !177
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 4, !dbg !177
  store i64 0, ptr %field41, align 8, !dbg !177
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct36, i32 0, i32 5, !dbg !177
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !177
  %struct.i6443 = ptrtoint ptr %struct36 to i64, !dbg !177
  ret i64 %struct.i6443, !dbg !177
}

define i64 @fs_canonicalize(i64 %0) !dbg !178 {
entry:
  %path = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %path, align 8, !dbg !177
  %path1 = load i64, ptr %path, align 8, !dbg !182, !tbaa !5
  %call = call i64 @fs_realpath(i64 %path1), !dbg !182
  %p = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %p, align 8, !dbg !182
    #dbg_declare(ptr %p, !180, !DIExpression(), !183)
  %eq = icmp eq i64 %call, 0, !dbg !182
  %eq.i64 = zext i1 %eq to i64, !dbg !182
  %cond = trunc i64 %eq.i64 to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !184
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !184
  store i64 0, ptr %field, align 8, !dbg !184
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !184
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !184
  %call3 = call i64 @fs_io_current_errno_code(), !dbg !184
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !184
  store i64 %call3, ptr %field4, align 8, !dbg !184
  %path5 = load i64, ptr %path, align 8, !dbg !184, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !184
  store i64 %path5, ptr %field6, align 8, !dbg !184
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !184
  ret i64 %struct.i64, !dbg !184

else:                                             ; preds = %entry
  br label %merge, !dbg !184

merge:                                            ; preds = %else
  %call7 = call i64 @fs_cstr_to_string(i64 %call), !dbg !185
  %s = alloca i64, align 8, !dbg !185
  store i64 %call7, ptr %s, align 8, !dbg !185
    #dbg_declare(ptr %s, !181, !DIExpression(), !186)
  %call8 = call i64 @fs_libc_free(i64 %call), !dbg !185
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !187
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !187
  store i64 1, ptr %field10, align 8, !dbg !187
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !187
  store i64 %call7, ptr %field11, align 8, !dbg !187
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 2, !dbg !187
  store i64 0, ptr %field12, align 8, !dbg !187
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 3, !dbg !187
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !187
  %struct.i6414 = ptrtoint ptr %struct9 to i64, !dbg !187
  ret i64 %struct.i6414, !dbg !187
}

define i64 @fs_make_dir(i64 %0, i64 %1) !dbg !188 {
entry:
  %path = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %path, align 8, !dbg !187
  %mode = alloca i64, align 8, !dbg !187
  store i64 %1, ptr %mode, align 8, !dbg !187
  %path1 = load i64, ptr %path, align 8, !dbg !191, !tbaa !5
  %mode2 = load i64, ptr %mode, align 8, !dbg !191, !tbaa !5
  %call = call i64 @fs_mkdir(i64 %path1, i64 %mode2), !dbg !191
  %rc = alloca i64, align 8, !dbg !191
  store i64 %call, ptr %rc, align 8, !dbg !191
    #dbg_declare(ptr %rc, !190, !DIExpression(), !192)
  %ne = icmp ne i64 %call, 0, !dbg !191
  %ne.i64 = zext i1 %ne to i64, !dbg !191
  %cond = trunc i64 %ne.i64 to i1, !dbg !191
  br i1 %cond, label %then, label %else, !dbg !191

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !193
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !193
  store i64 0, ptr %field, align 8, !dbg !193
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !193
  store i64 0, ptr %field3, align 8, !dbg !193
  %call4 = call i64 @fs_io_current_errno_code(), !dbg !193
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !193
  store i64 %call4, ptr %field5, align 8, !dbg !193
  %path6 = load i64, ptr %path, align 8, !dbg !193, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !193
  store i64 %path6, ptr %field7, align 8, !dbg !193
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !193
  ret i64 %struct.i64, !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !194
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !194
  store i64 1, ptr %field9, align 8, !dbg !194
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !194
  store i64 0, ptr %field10, align 8, !dbg !194
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !194
  store i64 0, ptr %field11, align 8, !dbg !194
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !194
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !194
  %struct.i6413 = ptrtoint ptr %struct8 to i64, !dbg !194
  ret i64 %struct.i6413, !dbg !194
}

define i64 @fs_make_dir_p(i64 %0, i64 %1) !dbg !195 {
entry:
  %path = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %path, align 8, !dbg !194
  %mode = alloca i64, align 8, !dbg !194
  store i64 %1, ptr %mode, align 8, !dbg !194
  %path1 = load i64, ptr %path, align 8, !dbg !194, !tbaa !5
  %call = call i64 @len(i64 %path1), !dbg !194
  %eq = icmp eq i64 %call, 0, !dbg !194
  %eq.i64 = zext i1 %eq to i64, !dbg !194
  %cond = trunc i64 %eq.i64 to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !204
  store i64 0, ptr %field, align 8, !dbg !204
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !204
  store i64 0, ptr %field2, align 8, !dbg !204
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !204
  store i64 1, ptr %field3, align 8, !dbg !204
  %path4 = load i64, ptr %path, align 8, !dbg !204, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !204
  store i64 %path4, ptr %field5, align 8, !dbg !204
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !204
  ret i64 %struct.i64, !dbg !204

else:                                             ; preds = %entry
  br label %merge, !dbg !204

merge:                                            ; preds = %else
  %path6 = load i64, ptr %path, align 8, !dbg !204, !tbaa !5
  %call7 = call i64 @fs_dir_exists(i64 %path6), !dbg !204
  %cond8 = trunc i64 %call7 to i1, !dbg !204
  br i1 %cond8, label %then9, label %else10, !dbg !204

then9:                                            ; preds = %merge
  %struct12 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !205
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 0, !dbg !205
  store i64 1, ptr %field13, align 8, !dbg !205
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 1, !dbg !205
  store i64 0, ptr %field14, align 8, !dbg !205
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 2, !dbg !205
  store i64 0, ptr %field15, align 8, !dbg !205
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 3, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field16, align 8, !dbg !205
  %struct.i6417 = ptrtoint ptr %struct12 to i64, !dbg !205
  ret i64 %struct.i6417, !dbg !205

else10:                                           ; preds = %merge
  br label %merge11, !dbg !205

merge11:                                          ; preds = %else10
  %prefix = alloca i64, align 8, !dbg !206
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !206, !tbaa !5
    #dbg_declare(ptr %prefix, !197, !DIExpression(), !207)
  %path18 = load i64, ptr %path, align 8, !dbg !206, !tbaa !5
  %chr = call i64 @byte_at(i64 %path18, i64 0), !dbg !206
  %eq19 = icmp eq i64 %chr, 47, !dbg !206
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !206
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !206
  br i1 %cond21, label %then22, label %else23, !dbg !206

then22:                                           ; preds = %merge11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !208, !tbaa !5
  br label %merge24, !dbg !208

else23:                                           ; preds = %merge11
  br label %merge24, !dbg !208

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), %then22 ], [ 0, %else23 ], !dbg !208
  %seg_start = alloca i64, align 8, !dbg !209
  store i64 0, ptr %seg_start, align 8, !dbg !209, !tbaa !5
    #dbg_declare(ptr %seg_start, !198, !DIExpression(), !210)
  %path25 = load i64, ptr %path, align 8, !dbg !209, !tbaa !5
  %chr26 = call i64 @byte_at(i64 %path25, i64 0), !dbg !209
  %eq27 = icmp eq i64 %chr26, 47, !dbg !209
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !209
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !209
  br i1 %cond29, label %then30, label %else31, !dbg !209

then30:                                           ; preds = %merge24
  store i64 1, ptr %seg_start, align 8, !dbg !211, !tbaa !5
  br label %merge32, !dbg !211

else31:                                           ; preds = %merge24
  br label %merge32, !dbg !211

merge32:                                          ; preds = %else31, %then30
  %ifval33 = phi i64 [ 1, %then30 ], [ 0, %else31 ], !dbg !211
  %i = alloca i64, align 8, !dbg !212
  %seg_start34 = load i64, ptr %seg_start, align 8, !dbg !212, !tbaa !5
  store i64 %seg_start34, ptr %i, align 8, !dbg !212, !tbaa !5
    #dbg_declare(ptr %i, !199, !DIExpression(), !213)
  br label %while.cond, !dbg !214

while.cond:                                       ; preds = %merge63, %merge32
  %i35 = load i64, ptr %i, align 8, !dbg !214, !tbaa !5
  %path36 = load i64, ptr %path, align 8, !dbg !214, !tbaa !5
  %call37 = call i64 @len(i64 %path36), !dbg !214
  %le = icmp sle i64 %i35, %call37, !dbg !214
  %le.i64 = zext i1 %le to i64, !dbg !214
  %cond38 = trunc i64 %le.i64 to i1, !dbg !214
  br i1 %cond38, label %while.body, label %while.end, !dbg !214

while.body:                                       ; preds = %while.cond
  %at_sep = alloca i64, align 8, !dbg !215
  store i64 0, ptr %at_sep, align 8, !dbg !215, !tbaa !5
    #dbg_declare(ptr %at_sep, !200, !DIExpression(), !216)
  %i39 = load i64, ptr %i, align 8, !dbg !215, !tbaa !5
  %path40 = load i64, ptr %path, align 8, !dbg !215, !tbaa !5
  %call41 = call i64 @len(i64 %path40), !dbg !215
  %eq42 = icmp eq i64 %i39, %call41, !dbg !215
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !215
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !215
  br i1 %cond44, label %then45, label %else46, !dbg !215

while.end:                                        ; preds = %while.cond
  %struct125 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !217
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 0, !dbg !217
  store i64 1, ptr %field126, align 8, !dbg !217
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 1, !dbg !217
  store i64 0, ptr %field127, align 8, !dbg !217
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 2, !dbg !217
  store i64 0, ptr %field128, align 8, !dbg !217
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 3, !dbg !217
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field129, align 8, !dbg !217
  %struct.i64130 = ptrtoint ptr %struct125 to i64, !dbg !217
  ret i64 %struct.i64130, !dbg !217

then45:                                           ; preds = %while.body
  store i64 1, ptr %at_sep, align 8, !dbg !218, !tbaa !5
  br label %merge47, !dbg !218

else46:                                           ; preds = %while.body
  %path48 = load i64, ptr %path, align 8, !dbg !218, !tbaa !5
  %i49 = load i64, ptr %i, align 8, !dbg !218, !tbaa !5
  %chr50 = call i64 @byte_at(i64 %path48, i64 %i49), !dbg !218
  %eq51 = icmp eq i64 %chr50, 47, !dbg !218
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !218
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !218
  br i1 %cond53, label %then54, label %else55, !dbg !218

merge47:                                          ; preds = %merge56, %then45
  %ifval58 = phi i64 [ 1, %then45 ], [ %ifval57, %merge56 ], !dbg !219
  %at_sep59 = load i64, ptr %at_sep, align 8, !dbg !219, !tbaa !5
  %cond60 = trunc i64 %at_sep59 to i1, !dbg !219
  br i1 %cond60, label %then61, label %else62, !dbg !219

then54:                                           ; preds = %else46
  store i64 1, ptr %at_sep, align 8, !dbg !219, !tbaa !5
  br label %merge56, !dbg !219

else55:                                           ; preds = %else46
  br label %merge56, !dbg !219

merge56:                                          ; preds = %else55, %then54
  %ifval57 = phi i64 [ 1, %then54 ], [ 0, %else55 ], !dbg !219
  br label %merge47, !dbg !219

then61:                                           ; preds = %merge47
  %i64 = load i64, ptr %i, align 8, !dbg !219, !tbaa !5
  %seg_start65 = load i64, ptr %seg_start, align 8, !dbg !219, !tbaa !5
  %gt = icmp sgt i64 %i64, %seg_start65, !dbg !219
  %gt.i64 = zext i1 %gt to i64, !dbg !219
  %cond66 = trunc i64 %gt.i64 to i1, !dbg !219
  br i1 %cond66, label %then67, label %else68, !dbg !219

else62:                                           ; preds = %merge47
  br label %merge63, !dbg !220

merge63:                                          ; preds = %else62, %merge69
  %ifval122 = phi i64 [ %add, %merge69 ], [ 0, %else62 ], !dbg !220
  %i123 = load i64, ptr %i, align 8, !dbg !221, !tbaa !5
  %add124 = add i64 %i123, 1, !dbg !221
  store i64 %add124, ptr %i, align 8, !dbg !221, !tbaa !5
  br label %while.cond, !dbg !221

then67:                                           ; preds = %then61
  %path70 = load i64, ptr %path, align 8, !dbg !222, !tbaa !5
  %seg_start71 = load i64, ptr %seg_start, align 8, !dbg !222, !tbaa !5
  %i72 = load i64, ptr %i, align 8, !dbg !222, !tbaa !5
  %call73 = call i64 @slice(i64 %path70, i64 %seg_start71, i64 %i72), !dbg !222
  %seg = alloca i64, align 8, !dbg !222
  store i64 %call73, ptr %seg, align 8, !dbg !222
    #dbg_declare(ptr %seg, !201, !DIExpression(), !223)
  %prefix74 = load i64, ptr %prefix, align 8, !dbg !222, !tbaa !5
  %streq = call i64 @str_eq(i64 %prefix74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !222
  %cond75 = trunc i64 %streq to i1, !dbg !222
  br i1 %cond75, label %then76, label %else77, !dbg !222

else68:                                           ; preds = %then61
  br label %merge69, !dbg !224

merge69:                                          ; preds = %else68, %merge95
  %ifval120 = phi i64 [ %ifval119, %merge95 ], [ 0, %else68 ], !dbg !224
  %i121 = load i64, ptr %i, align 8, !dbg !220, !tbaa !5
  %add = add i64 %i121, 1, !dbg !220
  store i64 %add, ptr %seg_start, align 8, !dbg !220, !tbaa !5
  br label %merge63, !dbg !220

then76:                                           ; preds = %then67
  store i64 %call73, ptr %prefix, align 8, !dbg !225, !tbaa !5
  br label %merge78, !dbg !225

else77:                                           ; preds = %then67
  %prefix79 = load i64, ptr %prefix, align 8, !dbg !225, !tbaa !5
  %streq80 = call i64 @str_eq(i64 %prefix79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !225
  %cond81 = trunc i64 %streq80 to i1, !dbg !225
  br i1 %cond81, label %then82, label %else83, !dbg !225

merge78:                                          ; preds = %merge84, %then76
  %ifval89 = phi i64 [ %call73, %then76 ], [ %ifval88, %merge84 ], !dbg !226
  %prefix90 = load i64, ptr %prefix, align 8, !dbg !226, !tbaa !5
  %call91 = call i64 @fs_dir_exists(i64 %prefix90), !dbg !226
  %not.cmp = icmp eq i64 %call91, 0, !dbg !226
  %not = zext i1 %not.cmp to i64, !dbg !226
  %cond92 = trunc i64 %not to i1, !dbg !226
  br i1 %cond92, label %then93, label %else94, !dbg !226

then82:                                           ; preds = %else77
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call73), !dbg !227
  store i64 %concat, ptr %prefix, align 8, !dbg !227, !tbaa !5
  br label %merge84, !dbg !227

else83:                                           ; preds = %else77
  %prefix85 = load i64, ptr %prefix, align 8, !dbg !226, !tbaa !5
  %concat86 = call i64 @__vela_string_concat(i64 %prefix85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !226
  %concat87 = call i64 @__vela_string_concat(i64 %concat86, i64 %call73), !dbg !226
  store i64 %concat87, ptr %prefix, align 8, !dbg !226, !tbaa !5
  br label %merge84, !dbg !226

merge84:                                          ; preds = %else83, %then82
  %ifval88 = phi i64 [ %concat, %then82 ], [ %concat87, %else83 ], !dbg !226
  br label %merge78, !dbg !226

then93:                                           ; preds = %merge78
  %prefix96 = load i64, ptr %prefix, align 8, !dbg !228, !tbaa !5
  %mode97 = load i64, ptr %mode, align 8, !dbg !228, !tbaa !5
  %call98 = call i64 @fs_mkdir(i64 %prefix96, i64 %mode97), !dbg !228
  %rc = alloca i64, align 8, !dbg !228
  store i64 %call98, ptr %rc, align 8, !dbg !228
    #dbg_declare(ptr %rc, !202, !DIExpression(), !229)
  %ne = icmp ne i64 %call98, 0, !dbg !228
  %ne.i64 = zext i1 %ne to i64, !dbg !228
  %cond99 = trunc i64 %ne.i64 to i1, !dbg !228
  br i1 %cond99, label %then100, label %else101, !dbg !228

else94:                                           ; preds = %merge78
  br label %merge95, !dbg !224

merge95:                                          ; preds = %else94, %merge102
  %ifval119 = phi i64 [ %ifval118, %merge102 ], [ 0, %else94 ], !dbg !224
  br label %merge69, !dbg !224

then100:                                          ; preds = %then93
  %call103 = call i64 @fs_errno(), !dbg !230
  %e = alloca i64, align 8, !dbg !230
  store i64 %call103, ptr %e, align 8, !dbg !230
    #dbg_declare(ptr %e, !203, !DIExpression(), !231)
  %ne104 = icmp ne i64 %call103, 17, !dbg !230
  %ne.i64105 = zext i1 %ne104 to i64, !dbg !230
  %cond106 = trunc i64 %ne.i64105 to i1, !dbg !230
  br i1 %cond106, label %then107, label %else108, !dbg !230

else101:                                          ; preds = %then93
  br label %merge102, !dbg !224

merge102:                                         ; preds = %else101, %merge109
  %ifval118 = phi i64 [ 0, %merge109 ], [ 0, %else101 ], !dbg !224
  br label %merge95, !dbg !224

then107:                                          ; preds = %then100
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !224
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !224
  store i64 0, ptr %field111, align 8, !dbg !224
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !224
  store i64 0, ptr %field112, align 8, !dbg !224
  %call113 = call i64 @fs_io_map_errno(i64 %call103), !dbg !224
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !224
  store i64 %call113, ptr %field114, align 8, !dbg !224
  %prefix115 = load i64, ptr %prefix, align 8, !dbg !224, !tbaa !5
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 3, !dbg !224
  store i64 %prefix115, ptr %field116, align 8, !dbg !224
  %struct.i64117 = ptrtoint ptr %struct110 to i64, !dbg !224
  ret i64 %struct.i64117, !dbg !224

else108:                                          ; preds = %then100
  br label %merge109, !dbg !224

merge109:                                         ; preds = %else108
  br label %merge102, !dbg !224
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

define i64 @fs_remove_file(i64 %0) !dbg !232 {
entry:
  %path = alloca i64, align 8, !dbg !217
  store i64 %0, ptr %path, align 8, !dbg !217
  %path1 = load i64, ptr %path, align 8, !dbg !235, !tbaa !5
  %call = call i64 @fs_unlink(i64 %path1), !dbg !235
  %rc = alloca i64, align 8, !dbg !235
  store i64 %call, ptr %rc, align 8, !dbg !235
    #dbg_declare(ptr %rc, !234, !DIExpression(), !236)
  %ne = icmp ne i64 %call, 0, !dbg !235
  %ne.i64 = zext i1 %ne to i64, !dbg !235
  %cond = trunc i64 %ne.i64 to i1, !dbg !235
  br i1 %cond, label %then, label %else, !dbg !235

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !237
  store i64 0, ptr %field, align 8, !dbg !237
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !237
  store i64 0, ptr %field2, align 8, !dbg !237
  %call3 = call i64 @fs_io_current_errno_code(), !dbg !237
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !237
  store i64 %call3, ptr %field4, align 8, !dbg !237
  %path5 = load i64, ptr %path, align 8, !dbg !237, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !237
  store i64 %path5, ptr %field6, align 8, !dbg !237
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !237
  ret i64 %struct.i64, !dbg !237

else:                                             ; preds = %entry
  br label %merge, !dbg !237

merge:                                            ; preds = %else
  %struct7 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !238
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct7, i32 0, i32 0, !dbg !238
  store i64 1, ptr %field8, align 8, !dbg !238
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct7, i32 0, i32 1, !dbg !238
  store i64 0, ptr %field9, align 8, !dbg !238
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct7, i32 0, i32 2, !dbg !238
  store i64 0, ptr %field10, align 8, !dbg !238
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct7, i32 0, i32 3, !dbg !238
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !238
  %struct.i6412 = ptrtoint ptr %struct7 to i64, !dbg !238
  ret i64 %struct.i6412, !dbg !238
}

define i64 @fs_copy_file(i64 %0, i64 %1) !dbg !239 {
entry:
  %src = alloca i64, align 8, !dbg !238
  store i64 %0, ptr %src, align 8, !dbg !238
  %dst = alloca i64, align 8, !dbg !238
  store i64 %1, ptr %dst, align 8, !dbg !238
  %src1 = load i64, ptr %src, align 8, !dbg !242, !tbaa !5
  %call = call i64 @fs_read_file(i64 %src1), !dbg !242
  %rd = alloca i64, align 8, !dbg !242
  store i64 %call, ptr %rd, align 8, !dbg !242
    #dbg_declare(ptr %rd, !241, !DIExpression(), !243)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !242
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !242
  %ok = load i64, ptr %field, align 8, !dbg !242
  %not.cmp = icmp eq i64 %ok, 0, !dbg !242
  %not = zext i1 %not.cmp to i64, !dbg !242
  %cond = trunc i64 %not to i1, !dbg !242
  br i1 %cond, label %then, label %else, !dbg !242

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !244
  store i64 0, ptr %field2, align 8, !dbg !244
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !244
  store i64 0, ptr %field3, align 8, !dbg !244
  %s.ptr4 = inttoptr i64 %call to ptr, !dbg !244
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !244
  %error_code = load i64, ptr %field5, align 8, !dbg !244
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !244
  store i64 %error_code, ptr %field6, align 8, !dbg !244
  %s.ptr7 = inttoptr i64 %call to ptr, !dbg !244
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !244
  %error_path = load i64, ptr %field8, align 8, !dbg !244
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !244
  store i64 %error_path, ptr %field9, align 8, !dbg !244
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !244
  ret i64 %struct.i64, !dbg !244

else:                                             ; preds = %entry
  br label %merge, !dbg !244

merge:                                            ; preds = %else
  %dst10 = load i64, ptr %dst, align 8, !dbg !245, !tbaa !5
  %s.ptr11 = inttoptr i64 %call to ptr, !dbg !245
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !245
  %contents = load i64, ptr %field12, align 8, !dbg !245
  %call13 = call i64 @fs_io_write_inner(i64 %dst10, i64 %contents), !dbg !245
  ret i64 %call13, !dbg !245
}

define internal i64 @fs_io_cstr_eq(i64 %0, i64 %1) !dbg !246 {
entry:
  %addr = alloca i64, align 8, !dbg !245
  store i64 %0, ptr %addr, align 8, !dbg !245
  %s = alloca i64, align 8, !dbg !245
  store i64 %1, ptr %s, align 8, !dbg !245
  %s1 = load i64, ptr %s, align 8, !dbg !251, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !251
  %slen = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %slen, align 8, !dbg !251
    #dbg_declare(ptr %slen, !248, !DIExpression(), !252)
  %addr2 = load i64, ptr %addr, align 8, !dbg !253, !tbaa !5
  %call3 = call i64 @fs_cstr_strlen(i64 %addr2), !dbg !253
  %cl = alloca i64, align 8, !dbg !253
  store i64 %call3, ptr %cl, align 8, !dbg !253
    #dbg_declare(ptr %cl, !249, !DIExpression(), !254)
  %ne = icmp ne i64 %call3, %call, !dbg !253
  %ne.i64 = zext i1 %ne to i64, !dbg !253
  %cond = trunc i64 %ne.i64 to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  ret i64 0, !dbg !255

else:                                             ; preds = %entry
  br label %merge, !dbg !255

merge:                                            ; preds = %else
  %addr4 = load i64, ptr %addr, align 8, !dbg !256, !tbaa !5
  %call5 = call i64 @fs_cstr_to_string(i64 %addr4), !dbg !256
  %v = alloca i64, align 8, !dbg !256
  store i64 %call5, ptr %v, align 8, !dbg !256
    #dbg_declare(ptr %v, !250, !DIExpression(), !257)
  %s6 = load i64, ptr %s, align 8, !dbg !258, !tbaa !5
  %streq = call i64 @str_eq(i64 %call5, i64 %s6), !dbg !258
  ret i64 %streq, !dbg !258
}

define i64 @fs_read_dir(i64 %0) !dbg !259 {
entry:
  %path = alloca i64, align 8, !dbg !258
  store i64 %0, ptr %path, align 8, !dbg !258
  %path1 = load i64, ptr %path, align 8, !dbg !268, !tbaa !5
  %call = call i64 @fs_opendir(i64 %path1), !dbg !268
  %dir = alloca i64, align 8, !dbg !268
  store i64 %call, ptr %dir, align 8, !dbg !268
    #dbg_declare(ptr %dir, !261, !DIExpression(), !269)
  %entries = alloca i64, align 8, !dbg !270
  %call2 = call i64 @List.new(), !dbg !270
  store i64 %call2, ptr %entries, align 8, !dbg !270, !tbaa !5
    #dbg_declare(ptr %entries, !262, !DIExpression(), !271)
  %eq = icmp eq i64 %call, 0, !dbg !270
  %eq.i64 = zext i1 %eq to i64, !dbg !270
  %cond = trunc i64 %eq.i64 to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !272
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !272
  store i64 0, ptr %field, align 8, !dbg !272
  %entries3 = load i64, ptr %entries, align 8, !dbg !272, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !272
  store i64 %entries3, ptr %field4, align 8, !dbg !272
  %call5 = call i64 @fs_io_current_errno_code(), !dbg !272
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !272
  store i64 %call5, ptr %field6, align 8, !dbg !272
  %path7 = load i64, ptr %path, align 8, !dbg !272, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !272
  store i64 %path7, ptr %field8, align 8, !dbg !272
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !272
  ret i64 %struct.i64, !dbg !272

else:                                             ; preds = %entry
  br label %merge, !dbg !272

merge:                                            ; preds = %else
  %done = alloca i64, align 8, !dbg !273
  store i64 0, ptr %done, align 8, !dbg !273, !tbaa !5
    #dbg_declare(ptr %done, !263, !DIExpression(), !274)
  %read_err = alloca i64, align 8, !dbg !275
  store i64 0, ptr %read_err, align 8, !dbg !275, !tbaa !5
    #dbg_declare(ptr %read_err, !264, !DIExpression(), !276)
  %read_err_code = alloca i64, align 8, !dbg !277
  store i64 0, ptr %read_err_code, align 8, !dbg !277, !tbaa !5
    #dbg_declare(ptr %read_err_code, !265, !DIExpression(), !278)
  br label %while.cond, !dbg !279

while.cond:                                       ; preds = %merge17, %merge
  %done9 = load i64, ptr %done, align 8, !dbg !279, !tbaa !5
  %not.cmp = icmp eq i64 %done9, 0, !dbg !279
  %not = zext i1 %not.cmp to i64, !dbg !279
  %cond10 = trunc i64 %not to i1, !dbg !279
  br i1 %cond10, label %while.body, label %while.end, !dbg !279

while.body:                                       ; preds = %while.cond
  %call11 = call i64 @fs_readdir_name(i64 %call), !dbg !280
  %name_addr = alloca i64, align 8, !dbg !280
  store i64 %call11, ptr %name_addr, align 8, !dbg !280
    #dbg_declare(ptr %name_addr, !266, !DIExpression(), !281)
  %eq12 = icmp eq i64 %call11, 0, !dbg !280
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !280
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !280
  br i1 %cond14, label %then15, label %else16, !dbg !280

while.end:                                        ; preds = %while.cond
  %call39 = call i64 @fs_closedir(i64 %call), !dbg !282
  %read_err40 = load i64, ptr %read_err, align 8, !dbg !282, !tbaa !5
  %cond41 = trunc i64 %read_err40 to i1, !dbg !282
  br i1 %cond41, label %then42, label %else43, !dbg !282

then15:                                           ; preds = %while.body
  store i64 1, ptr %done, align 8, !dbg !283, !tbaa !5
  br label %merge17, !dbg !283

else16:                                           ; preds = %while.body
  %lt = icmp slt i64 %call11, 0, !dbg !283
  %lt.i64 = zext i1 %lt to i64, !dbg !283
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !283
  br i1 %cond18, label %then19, label %else20, !dbg !283

merge17:                                          ; preds = %merge21, %then15
  %ifval38 = phi i64 [ 1, %then15 ], [ %ifval37, %merge21 ], !dbg !282
  br label %while.cond, !dbg !282

then19:                                           ; preds = %else16
  store i64 1, ptr %read_err, align 8, !dbg !284, !tbaa !5
  %call22 = call i64 @fs_io_current_errno_code(), !dbg !285
  store i64 %call22, ptr %read_err_code, align 8, !dbg !285, !tbaa !5
  store i64 1, ptr %done, align 8, !dbg !286, !tbaa !5
  br label %merge21, !dbg !286

else20:                                           ; preds = %else16
  %call23 = call i64 @fs_io_cstr_eq(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !286
  %cond24 = trunc i64 %call23 to i1, !dbg !286
  br i1 %cond24, label %then25, label %else26, !dbg !286

merge21:                                          ; preds = %merge27, %then19
  %ifval37 = phi i64 [ 1, %then19 ], [ %ifval36, %merge27 ], !dbg !282
  br label %merge17, !dbg !282

then25:                                           ; preds = %else20
  br label %merge27, !dbg !286

else26:                                           ; preds = %else20
  %call28 = call i64 @fs_io_cstr_eq(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !286
  %cond29 = trunc i64 %call28 to i1, !dbg !286
  br i1 %cond29, label %then30, label %else31, !dbg !286

merge27:                                          ; preds = %merge32, %then25
  %ifval36 = phi i64 [ 0, %then25 ], [ %ifval, %merge32 ], !dbg !282
  br label %merge21, !dbg !282

then30:                                           ; preds = %else26
  br label %merge32, !dbg !286

else31:                                           ; preds = %else26
  %call33 = call i64 @fs_cstr_to_string(i64 %call11), !dbg !282
  %name = alloca i64, align 8, !dbg !282
  store i64 %call33, ptr %name, align 8, !dbg !282
    #dbg_declare(ptr %name, !267, !DIExpression(), !287)
  %entries34 = load i64, ptr %entries, align 8, !dbg !282, !tbaa !5
  %call35 = call i64 @List.push(i64 %entries34, i64 %call33), !dbg !282
  br label %merge32, !dbg !282

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ 0, %then30 ], [ %call35, %else31 ], !dbg !282
  br label %merge27, !dbg !282

then42:                                           ; preds = %while.end
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !288
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !288
  store i64 0, ptr %field46, align 8, !dbg !288
  %entries47 = load i64, ptr %entries, align 8, !dbg !288, !tbaa !5
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !288
  store i64 %entries47, ptr %field48, align 8, !dbg !288
  %read_err_code49 = load i64, ptr %read_err_code, align 8, !dbg !288, !tbaa !5
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !288
  store i64 %read_err_code49, ptr %field50, align 8, !dbg !288
  %path51 = load i64, ptr %path, align 8, !dbg !288, !tbaa !5
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 3, !dbg !288
  store i64 %path51, ptr %field52, align 8, !dbg !288
  %struct.i6453 = ptrtoint ptr %struct45 to i64, !dbg !288
  ret i64 %struct.i6453, !dbg !288

else43:                                           ; preds = %while.end
  br label %merge44, !dbg !288

merge44:                                          ; preds = %else43
  %struct54 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !289
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 0, !dbg !289
  store i64 1, ptr %field55, align 8, !dbg !289
  %entries56 = load i64, ptr %entries, align 8, !dbg !289, !tbaa !5
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 1, !dbg !289
  store i64 %entries56, ptr %field57, align 8, !dbg !289
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 2, !dbg !289
  store i64 0, ptr %field58, align 8, !dbg !289
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct54, i32 0, i32 3, !dbg !289
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field59, align 8, !dbg !289
  %struct.i6460 = ptrtoint ptr %struct54 to i64, !dbg !289
  ret i64 %struct.i6460, !dbg !289
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @fs_walk(i64 %0, i64 %1) !dbg !290 {
entry:
  %path = alloca i64, align 8, !dbg !289
  store i64 %0, ptr %path, align 8, !dbg !289
  %max_depth = alloca i64, align 8, !dbg !289
  store i64 %1, ptr %max_depth, align 8, !dbg !289
  %result = alloca i64, align 8, !dbg !294
  %call = call i64 @List.new(), !dbg !294
  store i64 %call, ptr %result, align 8, !dbg !294, !tbaa !5
    #dbg_declare(ptr %result, !292, !DIExpression(), !295)
  %max_depth1 = load i64, ptr %max_depth, align 8, !dbg !294, !tbaa !5
  %lt = icmp slt i64 %max_depth1, 0, !dbg !294
  %lt.i64 = zext i1 %lt to i64, !dbg !294
  %cond = trunc i64 %lt.i64 to i1, !dbg !294
  br i1 %cond, label %then, label %else, !dbg !294

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !296
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !296
  store i64 0, ptr %field, align 8, !dbg !296
  %result2 = load i64, ptr %result, align 8, !dbg !296, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !296
  store i64 %result2, ptr %field3, align 8, !dbg !296
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !296
  store i64 7, ptr %field4, align 8, !dbg !296
  %path5 = load i64, ptr %path, align 8, !dbg !296, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !296
  store i64 %path5, ptr %field6, align 8, !dbg !296
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !296
  ret i64 %struct.i64, !dbg !296

else:                                             ; preds = %entry
  br label %merge, !dbg !296

merge:                                            ; preds = %else
  %path7 = load i64, ptr %path, align 8, !dbg !297, !tbaa !5
  %max_depth8 = load i64, ptr %max_depth, align 8, !dbg !297, !tbaa !5
  %result9 = load i64, ptr %result, align 8, !dbg !297, !tbaa !5
  %ref = load ptr, ptr %result, align 8, !dbg !297, !tbaa !298
  %call10 = call i64 @fs_io_walk_into(i64 %path7, i64 %max_depth8, ptr %ref), !dbg !297
  %r = alloca i64, align 8, !dbg !297
  store i64 %call10, ptr %r, align 8, !dbg !297
    #dbg_declare(ptr %r, !293, !DIExpression(), !300)
  %s.ptr = inttoptr i64 %call10 to ptr, !dbg !297
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !297
  %ok = load i64, ptr %field11, align 8, !dbg !297
  %not.cmp = icmp eq i64 %ok, 0, !dbg !297
  %not = zext i1 %not.cmp to i64, !dbg !297
  %cond12 = trunc i64 %not to i1, !dbg !297
  br i1 %cond12, label %then13, label %else14, !dbg !297

then13:                                           ; preds = %merge
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !301
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !301
  store i64 0, ptr %field17, align 8, !dbg !301
  %result18 = load i64, ptr %result, align 8, !dbg !301, !tbaa !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !301
  store i64 %result18, ptr %field19, align 8, !dbg !301
  %s.ptr20 = inttoptr i64 %call10 to ptr, !dbg !301
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !301
  %error_code = load i64, ptr %field21, align 8, !dbg !301
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !301
  store i64 %error_code, ptr %field22, align 8, !dbg !301
  %s.ptr23 = inttoptr i64 %call10 to ptr, !dbg !301
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !301
  %error_path = load i64, ptr %field24, align 8, !dbg !301
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !301
  store i64 %error_path, ptr %field25, align 8, !dbg !301
  %struct.i6426 = ptrtoint ptr %struct16 to i64, !dbg !301
  ret i64 %struct.i6426, !dbg !301

else14:                                           ; preds = %merge
  br label %merge15, !dbg !301

merge15:                                          ; preds = %else14
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !302
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !302
  store i64 1, ptr %field28, align 8, !dbg !302
  %result29 = load i64, ptr %result, align 8, !dbg !302, !tbaa !5
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !302
  store i64 %result29, ptr %field30, align 8, !dbg !302
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !302
  store i64 0, ptr %field31, align 8, !dbg !302
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 3, !dbg !302
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field32, align 8, !dbg !302
  %struct.i6433 = ptrtoint ptr %struct27 to i64, !dbg !302
  ret i64 %struct.i6433, !dbg !302
}

define internal i64 @fs_io_walk_into(i64 %0, i64 %1, i64 %2) !dbg !303 {
entry:
  %path = alloca i64, align 8, !dbg !302
  store i64 %0, ptr %path, align 8, !dbg !302
  %depth = alloca i64, align 8, !dbg !302
  store i64 %1, ptr %depth, align 8, !dbg !302
  %out = alloca i64, align 8, !dbg !302
  store i64 %2, ptr %out, align 8, !dbg !302
  %path1 = load i64, ptr %path, align 8, !dbg !311, !tbaa !5
  %call = call i64 @fs_read_dir(i64 %path1), !dbg !311
  %ld = alloca i64, align 8, !dbg !311
  store i64 %call, ptr %ld, align 8, !dbg !311
    #dbg_declare(ptr %ld, !305, !DIExpression(), !312)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !311
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !311
  %ok = load i64, ptr %field, align 8, !dbg !311
  %not.cmp = icmp eq i64 %ok, 0, !dbg !311
  %not = zext i1 %not.cmp to i64, !dbg !311
  %cond = trunc i64 %not to i1, !dbg !311
  br i1 %cond, label %then, label %else, !dbg !311

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !313
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !313
  store i64 0, ptr %field2, align 8, !dbg !313
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !313
  store i64 0, ptr %field3, align 8, !dbg !313
  %s.ptr4 = inttoptr i64 %call to ptr, !dbg !313
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !313
  %error_code = load i64, ptr %field5, align 8, !dbg !313
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !313
  store i64 %error_code, ptr %field6, align 8, !dbg !313
  %s.ptr7 = inttoptr i64 %call to ptr, !dbg !313
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !313
  %error_path = load i64, ptr %field8, align 8, !dbg !313
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !313
  store i64 %error_path, ptr %field9, align 8, !dbg !313
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !313
  ret i64 %struct.i64, !dbg !313

else:                                             ; preds = %entry
  br label %merge, !dbg !313

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !314
  store i64 0, ptr %i, align 8, !dbg !314, !tbaa !5
    #dbg_declare(ptr %i, !306, !DIExpression(), !315)
  br label %while.cond, !dbg !316

while.cond:                                       ; preds = %merge26, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !316, !tbaa !5
  %s.ptr11 = inttoptr i64 %call to ptr, !dbg !316
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !316
  %entries = load i64, ptr %field12, align 8, !dbg !316
  %call13 = call i64 @List.len(i64 %entries), !dbg !316
  %lt = icmp slt i64 %i10, %call13, !dbg !316
  %lt.i64 = zext i1 %lt to i64, !dbg !316
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !316
  br i1 %cond14, label %while.body, label %while.end, !dbg !316

while.body:                                       ; preds = %while.cond
  %s.ptr15 = inttoptr i64 %call to ptr, !dbg !317
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !317
  %entries17 = load i64, ptr %field16, align 8, !dbg !317
  %i18 = load i64, ptr %i, align 8, !dbg !317, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %entries17, i64 %i18), !dbg !317
  %name = alloca i64, align 8, !dbg !317
  store i64 %tget, ptr %name, align 8, !dbg !317
    #dbg_declare(ptr %name, !307, !DIExpression(), !318)
  %path19 = load i64, ptr %path, align 8, !dbg !319, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %path19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !319
  %concat20 = call i64 @__vela_string_concat(i64 %concat, i64 %tget), !dbg !319
  %child = alloca i64, align 8, !dbg !319
  store i64 %concat20, ptr %child, align 8, !dbg !319
    #dbg_declare(ptr %child, !308, !DIExpression(), !320)
  %out21 = load i64, ptr %out, align 8, !dbg !319, !tbaa !5
  %3 = call i64 @__typed_list_push_8(i64 %out21, i64 %concat20), !dbg !319
  %depth22 = load i64, ptr %depth, align 8, !dbg !319, !tbaa !5
  %gt = icmp sgt i64 %depth22, 0, !dbg !319
  %gt.i64 = zext i1 %gt to i64, !dbg !319
  %cond23 = trunc i64 %gt.i64 to i1, !dbg !319
  br i1 %cond23, label %then24, label %else25, !dbg !319

while.end:                                        ; preds = %while.cond
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !321
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 0, !dbg !321
  store i64 1, ptr %field47, align 8, !dbg !321
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 1, !dbg !321
  store i64 0, ptr %field48, align 8, !dbg !321
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 2, !dbg !321
  store i64 0, ptr %field49, align 8, !dbg !321
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 3, !dbg !321
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field50, align 8, !dbg !321
  %struct.i6451 = ptrtoint ptr %struct46 to i64, !dbg !321
  ret i64 %struct.i6451, !dbg !321

then24:                                           ; preds = %while.body
  %call27 = call i64 @fs_stat_kind(i64 %concat20), !dbg !322
  %k = alloca i64, align 8, !dbg !322
  store i64 %call27, ptr %k, align 8, !dbg !322
    #dbg_declare(ptr %k, !309, !DIExpression(), !323)
  %eq = icmp eq i64 %call27, 1, !dbg !322
  %eq.i64 = zext i1 %eq to i64, !dbg !322
  %cond28 = trunc i64 %eq.i64 to i1, !dbg !322
  br i1 %cond28, label %then29, label %else30, !dbg !322

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !324

merge26:                                          ; preds = %else25, %merge31
  %ifval44 = phi i64 [ %ifval, %merge31 ], [ 0, %else25 ], !dbg !324
  %i45 = load i64, ptr %i, align 8, !dbg !325, !tbaa !5
  %add = add i64 %i45, 1, !dbg !325
  store i64 %add, ptr %i, align 8, !dbg !325, !tbaa !5
  br label %while.cond, !dbg !325

then29:                                           ; preds = %then24
  %depth32 = load i64, ptr %depth, align 8, !dbg !326, !tbaa !5
  %sub = sub i64 %depth32, 1, !dbg !326
  %out33 = load i64, ptr %out, align 8, !dbg !326, !tbaa !5
  %call34 = call i64 @fs_io_walk_into(i64 %concat20, i64 %sub, i64 %out33), !dbg !326
  %rec = alloca i64, align 8, !dbg !326
  store i64 %call34, ptr %rec, align 8, !dbg !326
    #dbg_declare(ptr %rec, !310, !DIExpression(), !327)
  %s.ptr35 = inttoptr i64 %call34 to ptr, !dbg !326
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !326
  %ok37 = load i64, ptr %field36, align 8, !dbg !326
  %not.cmp38 = icmp eq i64 %ok37, 0, !dbg !326
  %not39 = zext i1 %not.cmp38 to i64, !dbg !326
  %cond40 = trunc i64 %not39 to i1, !dbg !326
  br i1 %cond40, label %then41, label %else42, !dbg !326

else30:                                           ; preds = %then24
  br label %merge31, !dbg !324

merge31:                                          ; preds = %else30, %merge43
  %ifval = phi i64 [ 0, %merge43 ], [ 0, %else30 ], !dbg !324
  br label %merge26, !dbg !324

then41:                                           ; preds = %then29
  ret i64 %call34, !dbg !324

else42:                                           ; preds = %then29
  br label %merge43, !dbg !324

merge43:                                          ; preds = %else42
  br label %merge31, !dbg !324
}

declare i64 @__typed_list_push_8(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/fs_io.vl", directory: ".")
!2 = distinct !DISubprogram(name: "fs_read_ok", linkageName: "fs_read_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = distinct !DISubprogram(name: "fs_read_contents", linkageName: "fs_read_contents", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = distinct !DISubprogram(name: "fs_read_error_code", linkageName: "fs_read_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = distinct !DISubprogram(name: "fs_write_ok", linkageName: "fs_write_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = distinct !DISubprogram(name: "fs_write_bytes", linkageName: "fs_write_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = distinct !DISubprogram(name: "fs_write_error_code", linkageName: "fs_write_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = distinct !DISubprogram(name: "fs_list_ok", linkageName: "fs_list_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = distinct !DISubprogram(name: "fs_list_count", linkageName: "fs_list_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = distinct !DISubprogram(name: "fs_list_contains", linkageName: "fs_list_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18}
!18 = !DILocalVariable(name: "i", scope: !16, file: !1, line: 117, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocation(line: 116, column: 19, scope: !16)
!21 = !DILocation(line: 117, column: 5, scope: !16)
!22 = !DILocation(line: 117, scope: !16)
!23 = !DILocation(line: 118, column: 5, scope: !16)
!24 = !DILocation(line: 124, column: 5, scope: !16)
!25 = !DILocation(line: 120, column: 13, scope: !16)
!26 = !DILocation(line: 122, column: 11, scope: !16)
!27 = distinct !DISubprogram(name: "fs_list_entry_at", linkageName: "fs_list_entry_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = distinct !DISubprogram(name: "fs_list_error_code", linkageName: "fs_list_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = distinct !DISubprogram(name: "fs_stat_ok", linkageName: "fs_stat_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = distinct !DISubprogram(name: "fs_stat_result_size", linkageName: "fs_stat_result_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = distinct !DISubprogram(name: "fs_stat_result_kind", linkageName: "fs_stat_result_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = distinct !DISubprogram(name: "fs_stat_error_code", linkageName: "fs_stat_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = distinct !DISubprogram(name: "fs_path_ok", linkageName: "fs_path_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = distinct !DISubprogram(name: "fs_path_value", linkageName: "fs_path_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = distinct !DISubprogram(name: "fs_path_error_code", linkageName: "fs_path_error_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = distinct !DISubprogram(name: "fs_io_map_errno", linkageName: "fs_io_map_errno", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 150, column: 17, scope: !36)
!38 = !DILocation(line: 151, column: 18, scope: !36)
!39 = !DILocation(line: 152, column: 18, scope: !36)
!40 = !DILocation(line: 153, column: 18, scope: !36)
!41 = !DILocation(line: 154, column: 18, scope: !36)
!42 = !DILocation(line: 155, column: 18, scope: !36)
!43 = !DILocation(line: 156, column: 18, scope: !36)
!44 = !DILocation(line: 157, column: 18, scope: !36)
!45 = !DILocation(line: 158, column: 18, scope: !36)
!46 = !DILocation(line: 159, column: 18, scope: !36)
!47 = !DILocation(line: 160, column: 18, scope: !36)
!48 = !DILocation(line: 161, column: 5, scope: !36)
!49 = distinct !DISubprogram(name: "fs_io_current_errno_code", linkageName: "fs_io_current_errno_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 165, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "fs_io_next_tmp_id", linkageName: "fs_io_next_tmp_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 175, column: 25, scope: !51)
!53 = !DILocation(line: 176, column: 5, scope: !51)
!54 = distinct !DISubprogram(name: "fs_io_tmp_name", linkageName: "fs_io_tmp_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57}
!56 = !DILocalVariable(name: "pid", scope: !54, file: !1, line: 180, type: !19)
!57 = !DILocalVariable(name: "seq", scope: !54, file: !1, line: 181, type: !19)
!58 = !DILocation(line: 180, column: 5, scope: !54)
!59 = !DILocation(line: 180, scope: !54)
!60 = !DILocation(line: 181, column: 5, scope: !54)
!61 = !DILocation(line: 181, scope: !54)
!62 = !DILocation(line: 182, column: 5, scope: !54)
!63 = distinct !DISubprogram(name: "fs_read_file", linkageName: "fs_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67, !68, !69, !70, !71, !72, !73}
!65 = !DILocalVariable(name: "fd", scope: !63, file: !1, line: 190, type: !19)
!66 = !DILocalVariable(name: "size", scope: !63, file: !1, line: 199, type: !19)
!67 = !DILocalVariable(name: "ec", scope: !63, file: !1, line: 201, type: !19)
!68 = !DILocalVariable(name: "buf", scope: !63, file: !1, line: 220, type: !19)
!69 = !DILocalVariable(name: "total", scope: !63, file: !1, line: 230, type: !19)
!70 = !DILocalVariable(name: "read_err", scope: !63, file: !1, line: 231, type: !19)
!71 = !DILocalVariable(name: "n", scope: !63, file: !1, line: 233, type: !19)
!72 = !DILocalVariable(name: "ec", scope: !63, file: !1, line: 247, type: !19)
!73 = !DILocalVariable(name: "s", scope: !63, file: !1, line: 256, type: !19)
!74 = !DILocation(line: 190, column: 5, scope: !63)
!75 = !DILocation(line: 190, scope: !63)
!76 = !DILocation(line: 192, column: 9, scope: !63)
!77 = !DILocation(line: 199, column: 5, scope: !63)
!78 = !DILocation(line: 199, scope: !63)
!79 = !DILocation(line: 201, column: 9, scope: !63)
!80 = !DILocation(line: 201, scope: !63)
!81 = !DILocation(line: 203, column: 9, scope: !63)
!82 = !DILocation(line: 213, column: 9, scope: !63)
!83 = !DILocation(line: 220, column: 5, scope: !63)
!84 = !DILocation(line: 220, scope: !63)
!85 = !DILocation(line: 223, column: 9, scope: !63)
!86 = !DILocation(line: 230, column: 5, scope: !63)
!87 = !DILocation(line: 230, scope: !63)
!88 = !DILocation(line: 231, column: 5, scope: !63)
!89 = !DILocation(line: 231, scope: !63)
!90 = !DILocation(line: 232, column: 5, scope: !63)
!91 = !DILocation(line: 233, column: 9, scope: !63)
!92 = !DILocation(line: 233, scope: !63)
!93 = !DILocation(line: 243, column: 15, scope: !63)
!94 = !DILocation(line: 241, column: 13, scope: !63)
!95 = !DILocation(line: 237, column: 26, scope: !63)
!96 = !DILocation(line: 238, column: 17, scope: !63)
!97 = !DILocation(line: 240, column: 22, scope: !63)
!98 = !DILocation(line: 247, column: 9, scope: !63)
!99 = !DILocation(line: 247, scope: !63)
!100 = !DILocation(line: 249, column: 9, scope: !63)
!101 = !DILocation(line: 256, column: 5, scope: !63)
!102 = !DILocation(line: 256, scope: !63)
!103 = !DILocation(line: 258, column: 5, scope: !63)
!104 = distinct !DISubprogram(name: "fs_io_write_inner", linkageName: "fs_io_write_inner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107, !108, !109, !110}
!106 = !DILocalVariable(name: "fd", scope: !104, file: !1, line: 272, type: !19)
!107 = !DILocalVariable(name: "len", scope: !104, file: !1, line: 281, type: !19)
!108 = !DILocalVariable(name: "total", scope: !104, file: !1, line: 282, type: !19)
!109 = !DILocalVariable(name: "write_err", scope: !104, file: !1, line: 283, type: !19)
!110 = !DILocalVariable(name: "n", scope: !104, file: !1, line: 285, type: !19)
!111 = !DILocation(line: 272, column: 5, scope: !104)
!112 = !DILocation(line: 272, scope: !104)
!113 = !DILocation(line: 274, column: 9, scope: !104)
!114 = !DILocation(line: 281, column: 5, scope: !104)
!115 = !DILocation(line: 281, scope: !104)
!116 = !DILocation(line: 282, column: 5, scope: !104)
!117 = !DILocation(line: 282, scope: !104)
!118 = !DILocation(line: 283, column: 5, scope: !104)
!119 = !DILocation(line: 283, scope: !104)
!120 = !DILocation(line: 284, column: 5, scope: !104)
!121 = !DILocation(line: 285, column: 9, scope: !104)
!122 = !DILocation(line: 285, scope: !104)
!123 = !DILocation(line: 290, column: 15, scope: !104)
!124 = !DILocation(line: 287, column: 23, scope: !104)
!125 = !DILocation(line: 288, column: 13, scope: !104)
!126 = !DILocation(line: 294, column: 9, scope: !104)
!127 = !DILocation(line: 301, column: 5, scope: !104)
!128 = distinct !DISubprogram(name: "fs_write_file", linkageName: "fs_write_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 310, column: 5, scope: !128)
!130 = distinct !DISubprogram(name: "fs_write_file_atomic", linkageName: "fs_write_file_atomic", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135}
!132 = !DILocalVariable(name: "tmp", scope: !130, file: !1, line: 318, type: !19)
!133 = !DILocalVariable(name: "wr", scope: !130, file: !1, line: 319, type: !19)
!134 = !DILocalVariable(name: "rc", scope: !130, file: !1, line: 323, type: !19)
!135 = !DILocalVariable(name: "ec", scope: !130, file: !1, line: 325, type: !19)
!136 = !DILocation(line: 318, column: 5, scope: !130)
!137 = !DILocation(line: 318, scope: !130)
!138 = !DILocation(line: 319, column: 5, scope: !130)
!139 = !DILocation(line: 319, scope: !130)
!140 = !DILocation(line: 321, column: 9, scope: !130)
!141 = !DILocation(line: 323, column: 5, scope: !130)
!142 = !DILocation(line: 323, scope: !130)
!143 = !DILocation(line: 325, column: 9, scope: !130)
!144 = !DILocation(line: 325, scope: !130)
!145 = !DILocation(line: 328, column: 9, scope: !130)
!146 = !DILocation(line: 335, column: 5, scope: !130)
!147 = distinct !DISubprogram(name: "fs_file_exists", linkageName: "fs_file_exists", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "k", scope: !147, file: !1, line: 344, type: !19)
!150 = !DILocation(line: 343, column: 38, scope: !147)
!151 = !DILocation(line: 344, column: 5, scope: !147)
!152 = !DILocation(line: 344, scope: !147)
!153 = !DILocation(line: 345, column: 5, scope: !147)
!154 = distinct !DISubprogram(name: "fs_dir_exists", linkageName: "fs_dir_exists", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156}
!156 = !DILocalVariable(name: "k", scope: !154, file: !1, line: 350, type: !19)
!157 = !DILocation(line: 349, column: 38, scope: !154)
!158 = !DILocation(line: 350, column: 5, scope: !154)
!159 = !DILocation(line: 350, scope: !154)
!160 = !DILocation(line: 351, column: 5, scope: !154)
!161 = distinct !DISubprogram(name: "fs_stat", linkageName: "fs_stat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164, !165, !166}
!163 = !DILocalVariable(name: "size", scope: !161, file: !1, line: 365, type: !19)
!164 = !DILocalVariable(name: "mode", scope: !161, file: !1, line: 366, type: !19)
!165 = !DILocalVariable(name: "kind", scope: !161, file: !1, line: 367, type: !19)
!166 = !DILocalVariable(name: "perms", scope: !161, file: !1, line: 379, type: !19)
!167 = !DILocation(line: 356, column: 9, scope: !161)
!168 = !DILocation(line: 365, column: 5, scope: !161)
!169 = !DILocation(line: 365, scope: !161)
!170 = !DILocation(line: 366, column: 5, scope: !161)
!171 = !DILocation(line: 366, scope: !161)
!172 = !DILocation(line: 367, column: 5, scope: !161)
!173 = !DILocation(line: 367, scope: !161)
!174 = !DILocation(line: 369, column: 9, scope: !161)
!175 = !DILocation(line: 379, column: 5, scope: !161)
!176 = !DILocation(line: 379, scope: !161)
!177 = !DILocation(line: 380, column: 5, scope: !161)
!178 = distinct !DISubprogram(name: "fs_canonicalize", linkageName: "fs_canonicalize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !179)
!179 = !{!180, !181}
!180 = !DILocalVariable(name: "p", scope: !178, file: !1, line: 391, type: !19)
!181 = !DILocalVariable(name: "s", scope: !178, file: !1, line: 400, type: !19)
!182 = !DILocation(line: 391, column: 5, scope: !178)
!183 = !DILocation(line: 391, scope: !178)
!184 = !DILocation(line: 393, column: 9, scope: !178)
!185 = !DILocation(line: 400, column: 5, scope: !178)
!186 = !DILocation(line: 400, scope: !178)
!187 = !DILocation(line: 404, column: 5, scope: !178)
!188 = distinct !DISubprogram(name: "fs_make_dir", linkageName: "fs_make_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190}
!190 = !DILocalVariable(name: "rc", scope: !188, file: !1, line: 417, type: !19)
!191 = !DILocation(line: 417, column: 5, scope: !188)
!192 = !DILocation(line: 417, scope: !188)
!193 = !DILocation(line: 419, column: 9, scope: !188)
!194 = !DILocation(line: 426, column: 5, scope: !188)
!195 = distinct !DISubprogram(name: "fs_make_dir_p", linkageName: "fs_make_dir_p", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200, !201, !202, !203}
!197 = !DILocalVariable(name: "prefix", scope: !195, file: !1, line: 453, type: !19)
!198 = !DILocalVariable(name: "seg_start", scope: !195, file: !1, line: 457, type: !19)
!199 = !DILocalVariable(name: "i", scope: !195, file: !1, line: 459, type: !19)
!200 = !DILocalVariable(name: "at_sep", scope: !195, file: !1, line: 461, type: !19)
!201 = !DILocalVariable(name: "seg", scope: !195, file: !1, line: 471, type: !19)
!202 = !DILocalVariable(name: "rc", scope: !195, file: !1, line: 482, type: !19)
!203 = !DILocalVariable(name: "e", scope: !195, file: !1, line: 485, type: !19)
!204 = !DILocation(line: 438, column: 9, scope: !195)
!205 = !DILocation(line: 446, column: 9, scope: !195)
!206 = !DILocation(line: 453, column: 5, scope: !195)
!207 = !DILocation(line: 453, scope: !195)
!208 = !DILocation(line: 455, column: 16, scope: !195)
!209 = !DILocation(line: 457, column: 5, scope: !195)
!210 = !DILocation(line: 457, scope: !195)
!211 = !DILocation(line: 458, column: 34, scope: !195)
!212 = !DILocation(line: 459, column: 5, scope: !195)
!213 = !DILocation(line: 459, scope: !195)
!214 = !DILocation(line: 460, column: 5, scope: !195)
!215 = !DILocation(line: 461, column: 9, scope: !195)
!216 = !DILocation(line: 461, scope: !195)
!217 = !DILocation(line: 501, column: 5, scope: !195)
!218 = !DILocation(line: 463, column: 20, scope: !195)
!219 = !DILocation(line: 466, column: 24, scope: !195)
!220 = !DILocation(line: 497, column: 23, scope: !195)
!221 = !DILocation(line: 499, column: 11, scope: !195)
!222 = !DILocation(line: 471, column: 17, scope: !195)
!223 = !DILocation(line: 471, scope: !195)
!224 = !DILocation(line: 487, column: 29, scope: !195)
!225 = !DILocation(line: 473, column: 28, scope: !195)
!226 = !DILocation(line: 478, column: 32, scope: !195)
!227 = !DILocation(line: 476, column: 32, scope: !195)
!228 = !DILocation(line: 482, column: 21, scope: !195)
!229 = !DILocation(line: 482, scope: !195)
!230 = !DILocation(line: 485, column: 25, scope: !195)
!231 = !DILocation(line: 485, scope: !195)
!232 = distinct !DISubprogram(name: "fs_remove_file", linkageName: "fs_remove_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !233)
!233 = !{!234}
!234 = !DILocalVariable(name: "rc", scope: !232, file: !1, line: 510, type: !19)
!235 = !DILocation(line: 510, column: 5, scope: !232)
!236 = !DILocation(line: 510, scope: !232)
!237 = !DILocation(line: 512, column: 9, scope: !232)
!238 = !DILocation(line: 519, column: 5, scope: !232)
!239 = distinct !DISubprogram(name: "fs_copy_file", linkageName: "fs_copy_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !240)
!240 = !{!241}
!241 = !DILocalVariable(name: "rd", scope: !239, file: !1, line: 528, type: !19)
!242 = !DILocation(line: 528, column: 5, scope: !239)
!243 = !DILocation(line: 528, scope: !239)
!244 = !DILocation(line: 530, column: 9, scope: !239)
!245 = !DILocation(line: 537, column: 5, scope: !239)
!246 = distinct !DISubprogram(name: "fs_io_cstr_eq", linkageName: "fs_io_cstr_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248, !249, !250}
!248 = !DILocalVariable(name: "slen", scope: !246, file: !1, line: 544, type: !19)
!249 = !DILocalVariable(name: "cl", scope: !246, file: !1, line: 545, type: !19)
!250 = !DILocalVariable(name: "v", scope: !246, file: !1, line: 547, type: !19)
!251 = !DILocation(line: 544, column: 5, scope: !246)
!252 = !DILocation(line: 544, scope: !246)
!253 = !DILocation(line: 545, column: 5, scope: !246)
!254 = !DILocation(line: 545, scope: !246)
!255 = !DILocation(line: 546, column: 21, scope: !246)
!256 = !DILocation(line: 547, column: 5, scope: !246)
!257 = !DILocation(line: 547, scope: !246)
!258 = !DILocation(line: 548, column: 5, scope: !246)
!259 = distinct !DISubprogram(name: "fs_read_dir", linkageName: "fs_read_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261, !262, !263, !264, !265, !266, !267}
!261 = !DILocalVariable(name: "dir", scope: !259, file: !1, line: 552, type: !19)
!262 = !DILocalVariable(name: "entries", scope: !259, file: !1, line: 553, type: !19)
!263 = !DILocalVariable(name: "done", scope: !259, file: !1, line: 562, type: !19)
!264 = !DILocalVariable(name: "read_err", scope: !259, file: !1, line: 563, type: !19)
!265 = !DILocalVariable(name: "read_err_code", scope: !259, file: !1, line: 564, type: !19)
!266 = !DILocalVariable(name: "name_addr", scope: !259, file: !1, line: 566, type: !19)
!267 = !DILocalVariable(name: "name", scope: !259, file: !1, line: 581, type: !19)
!268 = !DILocation(line: 552, column: 5, scope: !259)
!269 = !DILocation(line: 552, scope: !259)
!270 = !DILocation(line: 553, column: 5, scope: !259)
!271 = !DILocation(line: 553, scope: !259)
!272 = !DILocation(line: 555, column: 9, scope: !259)
!273 = !DILocation(line: 562, column: 5, scope: !259)
!274 = !DILocation(line: 562, scope: !259)
!275 = !DILocation(line: 563, column: 5, scope: !259)
!276 = !DILocation(line: 563, scope: !259)
!277 = !DILocation(line: 564, column: 5, scope: !259)
!278 = !DILocation(line: 564, scope: !259)
!279 = !DILocation(line: 565, column: 5, scope: !259)
!280 = !DILocation(line: 566, column: 9, scope: !259)
!281 = !DILocation(line: 566, scope: !259)
!282 = !DILocation(line: 581, column: 25, scope: !259)
!283 = !DILocation(line: 568, column: 18, scope: !259)
!284 = !DILocation(line: 571, column: 26, scope: !259)
!285 = !DILocation(line: 572, column: 31, scope: !259)
!286 = !DILocation(line: 573, column: 22, scope: !259)
!287 = !DILocation(line: 581, scope: !259)
!288 = !DILocation(line: 590, column: 9, scope: !259)
!289 = !DILocation(line: 597, column: 5, scope: !259)
!290 = distinct !DISubprogram(name: "fs_walk", linkageName: "fs_walk", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !291)
!291 = !{!292, !293}
!292 = !DILocalVariable(name: "result", scope: !290, file: !1, line: 610, type: !19)
!293 = !DILocalVariable(name: "r", scope: !290, file: !1, line: 619, type: !19)
!294 = !DILocation(line: 610, column: 5, scope: !290)
!295 = !DILocation(line: 610, scope: !290)
!296 = !DILocation(line: 612, column: 9, scope: !290)
!297 = !DILocation(line: 619, column: 5, scope: !290)
!298 = !{!299, !299, i64 0}
!299 = !{!"vela_ptr", !7, i64 0}
!300 = !DILocation(line: 619, scope: !290)
!301 = !DILocation(line: 621, column: 9, scope: !290)
!302 = !DILocation(line: 628, column: 5, scope: !290)
!303 = distinct !DISubprogram(name: "fs_io_walk_into", linkageName: "fs_io_walk_into", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !304)
!304 = !{!305, !306, !307, !308, !309, !310}
!305 = !DILocalVariable(name: "ld", scope: !303, file: !1, line: 637, type: !19)
!306 = !DILocalVariable(name: "i", scope: !303, file: !1, line: 646, type: !19)
!307 = !DILocalVariable(name: "name", scope: !303, file: !1, line: 648, type: !19)
!308 = !DILocalVariable(name: "child", scope: !303, file: !1, line: 649, type: !19)
!309 = !DILocalVariable(name: "k", scope: !303, file: !1, line: 652, type: !19)
!310 = !DILocalVariable(name: "rec", scope: !303, file: !1, line: 654, type: !19)
!311 = !DILocation(line: 637, column: 5, scope: !303)
!312 = !DILocation(line: 637, scope: !303)
!313 = !DILocation(line: 639, column: 9, scope: !303)
!314 = !DILocation(line: 646, column: 5, scope: !303)
!315 = !DILocation(line: 646, scope: !303)
!316 = !DILocation(line: 647, column: 5, scope: !303)
!317 = !DILocation(line: 648, column: 9, scope: !303)
!318 = !DILocation(line: 648, scope: !303)
!319 = !DILocation(line: 649, column: 9, scope: !303)
!320 = !DILocation(line: 649, scope: !303)
!321 = !DILocation(line: 662, column: 5, scope: !303)
!322 = !DILocation(line: 652, column: 13, scope: !303)
!323 = !DILocation(line: 652, scope: !303)
!324 = !DILocation(line: 656, column: 21, scope: !303)
!325 = !DILocation(line: 660, column: 11, scope: !303)
!326 = !DILocation(line: 654, column: 17, scope: !303)
!327 = !DILocation(line: 654, scope: !303)
