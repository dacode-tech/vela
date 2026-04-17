; ModuleID = 'bootstrap/stage2/src/tools/mod/lockfile.vl'
source_filename = "bootstrap/stage2/src/tools/mod/lockfile.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"registry\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"git\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"local\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"vendored\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.11 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"lock entry name is required\00" }>
@.vstr.12 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"lock entry version is required\00" }>
@.vstr.13 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"lock entry checksum must be 64 hex characters\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unsupported schema version\00" }>
@.vstr.16 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"entry_versions length mismatch\00" }>
@.vstr.17 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"entry_checksums length mismatch\00" }>
@.vstr.18 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"entry_sources length mismatch\00" }>
@.vstr.19 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"entry_urls length mismatch\00" }>
@.vstr.20 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"empty entry name at index\00" }>
@.vstr.21 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"empty entry version at index\00" }>
@.vstr.22 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"invalid checksum at index\00" }>
@.vstr.23 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"invalid source at index\00" }>
@.vstr.24 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"invalid source at index\00" }>
@.vstr.25 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"duplicate entry name\00" }>
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"[[package]]\0A\00" }>
@.vstr.28 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"name = \22\00" }>
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.30 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"version = \22\00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.32 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"source = \22\00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.34 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"checksum = \22\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.36 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"# vela.lock -- auto-generated, do not edit\0A\00" }>
@.vstr.37 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"schema_version = \00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.39 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela_version = \22\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.41 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"generated_at = \22\00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.45 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"[checksum]\0Ahash = \22\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+ \00" }>
@.vstr.49 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"diff.added[i]}\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"- \00" }>
@.vstr.52 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"diff.removed[i]}\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"~ \00" }>
@.vstr.55 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"diff.updated[i]}\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.57 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"diff.old_versions[i]}\00" }>
@.vstr.58 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.59 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"diff.new_versions[i]}\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.61 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"no changes\0A\00" }>
@.vstr.62 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"diff.added.len()}\00" }>
@.vstr.63 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" added, \00" }>
@.vstr.64 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"diff.removed.len()}\00" }>
@.vstr.65 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" removed, \00" }>
@.vstr.66 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"diff.updated.len()}\00" }>
@.vstr.67 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" updated\00" }>

declare void @println(ptr)

define i64 @LockEntrySource.LockRegistry() {
entry:
  ret i64 0
}

define i64 @LockEntrySource.LockGit() {
entry:
  ret i64 1
}

define i64 @LockEntrySource.LockLocal() {
entry:
  ret i64 2
}

define i64 @LockEntrySource.LockVendored() {
entry:
  ret i64 3
}

define i64 @LockEntry.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @LockEntry.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @LockEntry.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_checksum(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %checksum = load i64, ptr %f.ptr, align 8
  ret i64 %checksum
}

define i64 @LockEntry.__field_set_checksum(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_source(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %source = load i64, ptr %f.ptr, align 8
  ret i64 %source
}

define i64 @LockEntry.__field_set_source(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_source_url(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %source_url = load i64, ptr %f.ptr, align 8
  ret i64 %source_url
}

define i64 @LockEntry.__field_set_source_url(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_git_rev(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %git_rev = load i64, ptr %f.ptr, align 8
  ret i64 %git_rev
}

define i64 @LockEntry.__field_set_git_rev(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_dependencies(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %dependencies = load i64, ptr %f.ptr, align 8
  ret i64 %dependencies
}

define i64 @LockEntry.__field_set_dependencies(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_schema_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %schema_version = load i64, ptr %f.ptr, align 8
  ret i64 %schema_version
}

define i64 @Lockfile.__field_set_schema_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_vela_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %vela_version = load i64, ptr %f.ptr, align 8
  ret i64 %vela_version
}

define i64 @Lockfile.__field_set_vela_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @Lockfile.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entry_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %entry_versions = load i64, ptr %f.ptr, align 8
  ret i64 %entry_versions
}

define i64 @Lockfile.__field_set_entry_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entry_checksums(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %entry_checksums = load i64, ptr %f.ptr, align 8
  ret i64 %entry_checksums
}

define i64 @Lockfile.__field_set_entry_checksums(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entry_sources(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %entry_sources = load i64, ptr %f.ptr, align 8
  ret i64 %entry_sources
}

define i64 @Lockfile.__field_set_entry_sources(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entry_urls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %entry_urls = load i64, ptr %f.ptr, align 8
  ret i64 %entry_urls
}

define i64 @Lockfile.__field_set_entry_urls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_generated_at(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %generated_at = load i64, ptr %f.ptr, align 8
  ret i64 %generated_at
}

define i64 @Lockfile.__field_set_generated_at(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_checksum(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %checksum = load i64, ptr %f.ptr, align 8
  ret i64 %checksum
}

define i64 @Lockfile.__field_set_checksum(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_added(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %added = load i64, ptr %f.ptr, align 8
  ret i64 %added
}

define i64 @LockDiff.__field_set_added(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_removed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %removed = load i64, ptr %f.ptr, align 8
  ret i64 %removed
}

define i64 @LockDiff.__field_set_removed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_updated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %updated = load i64, ptr %f.ptr, align 8
  ret i64 %updated
}

define i64 @LockDiff.__field_set_updated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_old_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %old_versions = load i64, ptr %f.ptr, align 8
  ret i64 %old_versions
}

define i64 @LockDiff.__field_set_old_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_new_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %new_versions = load i64, ptr %f.ptr, align 8
  ret i64 %new_versions
}

define i64 @LockDiff.__field_set_new_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_lock_entry(ptr %0, ptr %1) !dbg !2 {
entry:
  %name = alloca ptr, align 8
  store ptr %0, ptr %name, align 8
  %version = alloca ptr, align 8
  store ptr %1, ptr %version, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load ptr, ptr %name, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %v.i64, ptr %field, align 8, !dbg !5
  %version2 = load ptr, ptr %version, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %version2 to i64, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %v.i643, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 %call, ptr %field9, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @new_lockfile() !dbg !6 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 1, ptr %field, align 8, !dbg !7
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !7
  %call = call i64 @List.new(), !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 %call, ptr %field2, align 8, !dbg !7
  %call3 = call i64 @List.new(), !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 %call3, ptr %field4, align 8, !dbg !7
  %call5 = call i64 @List.new(), !dbg !7
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 %call5, ptr %field6, align 8, !dbg !7
  %call7 = call i64 @List.new(), !dbg !7
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !7
  store i64 %call7, ptr %field8, align 8, !dbg !7
  %call9 = call i64 @List.new(), !dbg !7
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !7
  store i64 %call9, ptr %field10, align 8, !dbg !7
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !7
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @new_lock_diff() !dbg !8 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %call = call i64 @List.new(), !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 %call, ptr %field, align 8, !dbg !9
  %call1 = call i64 @List.new(), !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 %call1, ptr %field2, align 8, !dbg !9
  %call3 = call i64 @List.new(), !dbg !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 %call3, ptr %field4, align 8, !dbg !9
  %call5 = call i64 @List.new(), !dbg !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 %call5, ptr %field6, align 8, !dbg !9
  %call7 = call i64 @List.new(), !dbg !9
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !9
  store i64 %call7, ptr %field8, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define ptr @lock_source_name(i64 %0) !dbg !10 {
entry:
  %s = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %s, align 8, !dbg !9
  %s1 = load i64, ptr %s, align 8, !dbg !9
  %eq = icmp eq i64 %s1, 0, !dbg !9
  %eq.i64 = zext i1 %eq to i64, !dbg !9
  %cond = trunc i64 %eq.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !11
  %eq3 = icmp eq i64 %s2, 1, !dbg !11
  %eq.i644 = zext i1 %eq3 to i64, !dbg !11
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !11
  br i1 %cond5, label %then6, label %else7, !dbg !11

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !12

else7:                                            ; preds = %merge
  br label %merge8, !dbg !12

merge8:                                           ; preds = %else7
  %s9 = load i64, ptr %s, align 8, !dbg !12
  %eq10 = icmp eq i64 %s9, 2, !dbg !12
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !12
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !12
  br i1 %cond12, label %then13, label %else14, !dbg !12

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !13

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !13

merge15:                                          ; preds = %else14
  %s16 = load i64, ptr %s, align 8, !dbg !13
  %eq17 = icmp eq i64 %s16, 3, !dbg !13
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !13
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !13
  br i1 %cond19, label %then20, label %else21, !dbg !13

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !14

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !14

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !15
}

define i64 @lock_source_from_int(i64 %0) !dbg !16 {
entry:
  %i = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %i, align 8, !dbg !15
  %i1 = load i64, ptr %i, align 8, !dbg !15
  %eq = icmp eq i64 %i1, 1, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 1, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %i2 = load i64, ptr %i, align 8, !dbg !17
  %eq3 = icmp eq i64 %i2, 2, !dbg !17
  %eq.i644 = zext i1 %eq3 to i64, !dbg !17
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !17
  br i1 %cond5, label %then6, label %else7, !dbg !17

then6:                                            ; preds = %merge
  ret i64 2, !dbg !18

else7:                                            ; preds = %merge
  br label %merge8, !dbg !18

merge8:                                           ; preds = %else7
  %i9 = load i64, ptr %i, align 8, !dbg !18
  %eq10 = icmp eq i64 %i9, 3, !dbg !18
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !18
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !18
  br i1 %cond12, label %then13, label %else14, !dbg !18

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !19

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !19

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !20
}

define i1 @is_hex_char(i64 %0) !dbg !21 {
entry:
  %b = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %b, align 8, !dbg !20
  %b1 = load i64, ptr %b, align 8, !dbg !20
  %ge = icmp sge i64 %b1, 48, !dbg !20
  %ge.i64 = zext i1 %ge to i64, !dbg !20
  %cond = trunc i64 %ge.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !20
  %le = icmp sle i64 %b2, 57, !dbg !20
  %le.i64 = zext i1 %le to i64, !dbg !20
  %cond3 = trunc i64 %le.i64 to i1, !dbg !20
  br i1 %cond3, label %then4, label %else5, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !22
  %b7 = load i64, ptr %b, align 8, !dbg !22
  %ge8 = icmp sge i64 %b7, 97, !dbg !22
  %ge.i649 = zext i1 %ge8 to i64, !dbg !22
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !22
  br i1 %cond10, label %then11, label %else12, !dbg !22

then4:                                            ; preds = %then
  ret i1 true, !dbg !22

else5:                                            ; preds = %then
  br label %merge6, !dbg !22

merge6:                                           ; preds = %else5
  br label %merge, !dbg !22

then11:                                           ; preds = %merge
  %b14 = load i64, ptr %b, align 8, !dbg !22
  %le15 = icmp sle i64 %b14, 102, !dbg !22
  %le.i6416 = zext i1 %le15 to i64, !dbg !22
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !22
  br i1 %cond17, label %then18, label %else19, !dbg !22

else12:                                           ; preds = %merge
  br label %merge13, !dbg !23

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !23
  %b22 = load i64, ptr %b, align 8, !dbg !23
  %ge23 = icmp sge i64 %b22, 65, !dbg !23
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !23
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !23
  br i1 %cond25, label %then26, label %else27, !dbg !23

then18:                                           ; preds = %then11
  ret i1 true, !dbg !23

else19:                                           ; preds = %then11
  br label %merge20, !dbg !23

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !23

then26:                                           ; preds = %merge13
  %b29 = load i64, ptr %b, align 8, !dbg !23
  %le30 = icmp sle i64 %b29, 70, !dbg !23
  %le.i6431 = zext i1 %le30 to i64, !dbg !23
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !23
  br i1 %cond32, label %then33, label %else34, !dbg !23

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !24

merge28:                                          ; preds = %else27, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else27 ], !dbg !24
  ret i1 false, !dbg !25

then33:                                           ; preds = %then26
  ret i1 true, !dbg !24

else34:                                           ; preds = %then26
  br label %merge35, !dbg !24

merge35:                                          ; preds = %else34
  br label %merge28, !dbg !24
}

define i1 @is_checksum_valid(ptr %0) !dbg !26 {
entry:
  %checksum = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %checksum, align 8, !dbg !25
  %checksum1 = load ptr, ptr %checksum, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %checksum1 to i64, !dbg !25
  %call = call i64 @len(i64 %v.i64), !dbg !25
  %eq = icmp eq i64 %call, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i1 false, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %checksum2 = load ptr, ptr %checksum, align 8, !dbg !30
  %v.i643 = ptrtoint ptr %checksum2 to i64, !dbg !30
  %call4 = call i64 @len(i64 %v.i643), !dbg !30
  %eq5 = icmp eq i64 %call4, 64, !dbg !30
  %eq.i646 = zext i1 %eq5 to i64, !dbg !30
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !30
  br i1 %cond7, label %then8, label %else9, !dbg !30

then8:                                            ; preds = %merge
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31
    #dbg_declare(ptr %i, !28, !DIExpression(), !32)
  br label %while.cond, !dbg !33

else9:                                            ; preds = %merge
  br label %merge10, !dbg !34

merge10:                                          ; preds = %else9
  ret i1 false, !dbg !35

while.cond:                                       ; preds = %merge20, %then8
  %i11 = load i64, ptr %i, align 8, !dbg !33
  %lt = icmp slt i64 %i11, 64, !dbg !33
  %lt.i64 = zext i1 %lt to i64, !dbg !33
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !33
  br i1 %cond12, label %while.body, label %while.end, !dbg !33

while.body:                                       ; preds = %while.cond
  %checksum13 = load ptr, ptr %checksum, align 8, !dbg !33
  %v.i6414 = ptrtoint ptr %checksum13 to i64, !dbg !33
  %i15 = load i64, ptr %i, align 8, !dbg !33
  %chr = call i64 @byte_at(i64 %v.i6414, i64 %i15), !dbg !33
  %call16 = call i1 @is_hex_char(i64 %chr), !dbg !33
  %p.nat = zext i1 %call16 to i64, !dbg !33
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !33
  %not = zext i1 %not.cmp to i64, !dbg !33
  %cond17 = trunc i64 %not to i1, !dbg !33
  br i1 %cond17, label %then18, label %else19, !dbg !33

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !34

then18:                                           ; preds = %while.body
  ret i1 false, !dbg !36

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !36

merge20:                                          ; preds = %else19
  %i21 = load i64, ptr %i, align 8, !dbg !37
  %add = add i64 %i21, 1, !dbg !37
  store i64 %add, ptr %i, align 8, !dbg !37
  br label %while.cond, !dbg !37
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define ptr @validate_lock_entry(ptr %0) !dbg !38 {
entry:
  %entry1 = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %entry1, align 8, !dbg !35
  %entry2 = load ptr, ptr %entry1, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %entry2 to i64, !dbg !35
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %name = load i64, ptr %field, align 8, !dbg !35
  %call = call i64 @len(i64 %name), !dbg !35
  %eq = icmp eq i64 %call, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %entry3 = load ptr, ptr %entry1, align 8, !dbg !39
  %v.i644 = ptrtoint ptr %entry3 to i64, !dbg !39
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !39
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !39
  %version = load i64, ptr %field6, align 8, !dbg !39
  %call7 = call i64 @len(i64 %version), !dbg !39
  %eq8 = icmp eq i64 %call7, 0, !dbg !39
  %eq.i649 = zext i1 %eq8 to i64, !dbg !39
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !39
  br i1 %cond10, label %then11, label %else12, !dbg !39

then11:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !40

else12:                                           ; preds = %merge
  br label %merge13, !dbg !40

merge13:                                          ; preds = %else12
  %entry14 = load ptr, ptr %entry1, align 8, !dbg !40
  %v.i6415 = ptrtoint ptr %entry14 to i64, !dbg !40
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !40
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !40
  %checksum = load i64, ptr %field17, align 8, !dbg !40
  %call18 = call i64 @len(i64 %checksum), !dbg !40
  %gt = icmp sgt i64 %call18, 0, !dbg !40
  %gt.i64 = zext i1 %gt to i64, !dbg !40
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !40
  br i1 %cond19, label %then20, label %else21, !dbg !40

then20:                                           ; preds = %merge13
  %entry23 = load ptr, ptr %entry1, align 8, !dbg !40
  %v.i6424 = ptrtoint ptr %entry23 to i64, !dbg !40
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !40
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !40
  %checksum27 = load i64, ptr %field26, align 8, !dbg !40
  %a.ptr = inttoptr i64 %checksum27 to ptr, !dbg !40
  %call28 = call i1 @is_checksum_valid(ptr %a.ptr), !dbg !40
  %p.nat = zext i1 %call28 to i64, !dbg !40
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !40
  %not = zext i1 %not.cmp to i64, !dbg !40
  %cond29 = trunc i64 %not to i1, !dbg !40
  br i1 %cond29, label %then30, label %else31, !dbg !40

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !41

merge22:                                          ; preds = %else21, %merge32
  %ifval = phi i64 [ 0, %merge32 ], [ 0, %else21 ], !dbg !41
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !42

then30:                                           ; preds = %then20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !41

else31:                                           ; preds = %then20
  br label %merge32, !dbg !41

merge32:                                          ; preds = %else31
  br label %merge22, !dbg !41
}

define ptr @validate_lockfile(ptr %0) !dbg !43 {
entry:
  %lf = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %lf, align 8, !dbg !42
  %lf1 = load ptr, ptr %lf, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %lf1 to i64, !dbg !42
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  %schema_version = load i64, ptr %field, align 8, !dbg !42
  %eq = icmp eq i64 %schema_version, 1, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  br label %merge, !dbg !42

else:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !48

merge:                                            ; preds = %then
  %lf2 = load ptr, ptr %lf, align 8, !dbg !49
  %v.i643 = ptrtoint ptr %lf2 to i64, !dbg !49
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !49
  %entries = load i64, ptr %field5, align 8, !dbg !49
  %call = call i64 @List.len(i64 %entries), !dbg !49
  %n = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %n, align 8, !dbg !49
    #dbg_declare(ptr %n, !45, !DIExpression(), !50)
  %lf6 = load ptr, ptr %lf, align 8, !dbg !49
  %v.i647 = ptrtoint ptr %lf6 to i64, !dbg !49
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !49
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !49
  %entry_versions = load i64, ptr %field9, align 8, !dbg !49
  %call10 = call i64 @List.len(i64 %entry_versions), !dbg !49
  %eq11 = icmp eq i64 %call10, %call, !dbg !49
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !49
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !49
  br i1 %cond13, label %then14, label %else15, !dbg !49

then14:                                           ; preds = %merge
  br label %merge16, !dbg !49

else15:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !51

merge16:                                          ; preds = %then14
  %lf17 = load ptr, ptr %lf, align 8, !dbg !51
  %v.i6418 = ptrtoint ptr %lf17 to i64, !dbg !51
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !51
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !51
  %entry_checksums = load i64, ptr %field20, align 8, !dbg !51
  %call21 = call i64 @List.len(i64 %entry_checksums), !dbg !51
  %eq22 = icmp eq i64 %call21, %call, !dbg !51
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !51
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !51
  br i1 %cond24, label %then25, label %else26, !dbg !51

then25:                                           ; preds = %merge16
  br label %merge27, !dbg !51

else26:                                           ; preds = %merge16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !52

merge27:                                          ; preds = %then25
  %lf28 = load ptr, ptr %lf, align 8, !dbg !52
  %v.i6429 = ptrtoint ptr %lf28 to i64, !dbg !52
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !52
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 5, !dbg !52
  %entry_sources = load i64, ptr %field31, align 8, !dbg !52
  %call32 = call i64 @List.len(i64 %entry_sources), !dbg !52
  %eq33 = icmp eq i64 %call32, %call, !dbg !52
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !52
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !52
  br i1 %cond35, label %then36, label %else37, !dbg !52

then36:                                           ; preds = %merge27
  br label %merge38, !dbg !52

else37:                                           ; preds = %merge27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !53

merge38:                                          ; preds = %then36
  %lf39 = load ptr, ptr %lf, align 8, !dbg !53
  %v.i6440 = ptrtoint ptr %lf39 to i64, !dbg !53
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !53
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 6, !dbg !53
  %entry_urls = load i64, ptr %field42, align 8, !dbg !53
  %call43 = call i64 @List.len(i64 %entry_urls), !dbg !53
  %eq44 = icmp eq i64 %call43, %call, !dbg !53
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !53
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !53
  br i1 %cond46, label %then47, label %else48, !dbg !53

then47:                                           ; preds = %merge38
  br label %merge49, !dbg !53

else48:                                           ; preds = %merge38
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !54

merge49:                                          ; preds = %then47
  %i = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i, align 8, !dbg !55
    #dbg_declare(ptr %i, !46, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %while.end131, %merge49
  %i50 = load i64, ptr %i, align 8, !dbg !57
  %lt = icmp slt i64 %i50, %call, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond51 = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond51, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %lf52 = load ptr, ptr %lf, align 8, !dbg !57
  %v.i6453 = ptrtoint ptr %lf52 to i64, !dbg !57
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !57
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !57
  %entries56 = load i64, ptr %field55, align 8, !dbg !57
  %i57 = load i64, ptr %i, align 8, !dbg !57
  %idx = call i64 @List.__index(i64 %entries56, i64 %i57), !dbg !57
  %call58 = call i64 @List.len(i64 %idx), !dbg !57
  %eq59 = icmp eq i64 %call58, 0, !dbg !57
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !57
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !57
  br i1 %cond61, label %then62, label %else63, !dbg !57

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !58

then62:                                           ; preds = %while.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !59

else63:                                           ; preds = %while.body
  br label %merge64, !dbg !59

merge64:                                          ; preds = %else63
  %lf65 = load ptr, ptr %lf, align 8, !dbg !59
  %v.i6466 = ptrtoint ptr %lf65 to i64, !dbg !59
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !59
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 3, !dbg !59
  %entry_versions69 = load i64, ptr %field68, align 8, !dbg !59
  %i70 = load i64, ptr %i, align 8, !dbg !59
  %idx71 = call i64 @List.__index(i64 %entry_versions69, i64 %i70), !dbg !59
  %call72 = call i64 @List.len(i64 %idx71), !dbg !59
  %eq73 = icmp eq i64 %call72, 0, !dbg !59
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !59
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !59
  br i1 %cond75, label %then76, label %else77, !dbg !59

then76:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !60

else77:                                           ; preds = %merge64
  br label %merge78, !dbg !60

merge78:                                          ; preds = %else77
  %lf79 = load ptr, ptr %lf, align 8, !dbg !60
  %v.i6480 = ptrtoint ptr %lf79 to i64, !dbg !60
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !60
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 4, !dbg !60
  %entry_checksums83 = load i64, ptr %field82, align 8, !dbg !60
  %i84 = load i64, ptr %i, align 8, !dbg !60
  %idx85 = call i64 @List.__index(i64 %entry_checksums83, i64 %i84), !dbg !60
  %call86 = call i64 @List.len(i64 %idx85), !dbg !60
  %gt = icmp sgt i64 %call86, 0, !dbg !60
  %gt.i64 = zext i1 %gt to i64, !dbg !60
  %cond87 = trunc i64 %gt.i64 to i1, !dbg !60
  br i1 %cond87, label %then88, label %else89, !dbg !60

then88:                                           ; preds = %merge78
  %lf91 = load ptr, ptr %lf, align 8, !dbg !60
  %v.i6492 = ptrtoint ptr %lf91 to i64, !dbg !60
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !60
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 4, !dbg !60
  %entry_checksums95 = load i64, ptr %field94, align 8, !dbg !60
  %i96 = load i64, ptr %i, align 8, !dbg !60
  %idx97 = call i64 @List.__index(i64 %entry_checksums95, i64 %i96), !dbg !60
  %a.ptr = inttoptr i64 %idx97 to ptr, !dbg !60
  %call98 = call i1 @is_checksum_valid(ptr %a.ptr), !dbg !60
  %p.nat = zext i1 %call98 to i64, !dbg !60
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !60
  %not = zext i1 %not.cmp to i64, !dbg !60
  %cond99 = trunc i64 %not to i1, !dbg !60
  br i1 %cond99, label %then100, label %else101, !dbg !60

else89:                                           ; preds = %merge78
  br label %merge90, !dbg !61

merge90:                                          ; preds = %else89, %merge102
  %ifval = phi i64 [ 0, %merge102 ], [ 0, %else89 ], !dbg !61
  %lf103 = load ptr, ptr %lf, align 8, !dbg !61
  %v.i64104 = ptrtoint ptr %lf103 to i64, !dbg !61
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !61
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 5, !dbg !61
  %entry_sources107 = load i64, ptr %field106, align 8, !dbg !61
  %i108 = load i64, ptr %i, align 8, !dbg !61
  %idx109 = call i64 @List.__index(i64 %entry_sources107, i64 %i108), !dbg !61
  %lt110 = icmp slt i64 %idx109, 0, !dbg !61
  %lt.i64111 = zext i1 %lt110 to i64, !dbg !61
  %cond112 = trunc i64 %lt.i64111 to i1, !dbg !61
  br i1 %cond112, label %then113, label %else114, !dbg !61

then100:                                          ; preds = %then88
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !61

else101:                                          ; preds = %then88
  br label %merge102, !dbg !61

merge102:                                         ; preds = %else101
  br label %merge90, !dbg !61

then113:                                          ; preds = %merge90
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !62

else114:                                          ; preds = %merge90
  br label %merge115, !dbg !62

merge115:                                         ; preds = %else114
  %lf116 = load ptr, ptr %lf, align 8, !dbg !62
  %v.i64117 = ptrtoint ptr %lf116 to i64, !dbg !62
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !62
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 5, !dbg !62
  %entry_sources120 = load i64, ptr %field119, align 8, !dbg !62
  %i121 = load i64, ptr %i, align 8, !dbg !62
  %idx122 = call i64 @List.__index(i64 %entry_sources120, i64 %i121), !dbg !62
  %gt123 = icmp sgt i64 %idx122, 3, !dbg !62
  %gt.i64124 = zext i1 %gt123 to i64, !dbg !62
  %cond125 = trunc i64 %gt.i64124 to i1, !dbg !62
  br i1 %cond125, label %then126, label %else127, !dbg !62

then126:                                          ; preds = %merge115
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !63

else127:                                          ; preds = %merge115
  br label %merge128, !dbg !63

merge128:                                         ; preds = %else127
  %j = alloca i64, align 8, !dbg !64
  store i64 0, ptr %j, align 8, !dbg !64
    #dbg_declare(ptr %j, !47, !DIExpression(), !65)
  br label %while.cond129, !dbg !66

while.cond129:                                    ; preds = %merge156, %merge128
  %j132 = load i64, ptr %j, align 8, !dbg !66
  %i133 = load i64, ptr %i, align 8, !dbg !66
  %lt134 = icmp slt i64 %j132, %i133, !dbg !66
  %lt.i64135 = zext i1 %lt134 to i64, !dbg !66
  %cond136 = trunc i64 %lt.i64135 to i1, !dbg !66
  br i1 %cond136, label %while.body130, label %while.end131, !dbg !66

while.body130:                                    ; preds = %while.cond129
  %lf137 = load ptr, ptr %lf, align 8, !dbg !66
  %v.i64138 = ptrtoint ptr %lf137 to i64, !dbg !66
  %s.ptr139 = inttoptr i64 %v.i64138 to ptr, !dbg !66
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 2, !dbg !66
  %entries141 = load i64, ptr %field140, align 8, !dbg !66
  %j142 = load i64, ptr %j, align 8, !dbg !66
  %idx143 = call i64 @List.__index(i64 %entries141, i64 %j142), !dbg !66
  %lf144 = load ptr, ptr %lf, align 8, !dbg !66
  %v.i64145 = ptrtoint ptr %lf144 to i64, !dbg !66
  %s.ptr146 = inttoptr i64 %v.i64145 to ptr, !dbg !66
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 2, !dbg !66
  %entries148 = load i64, ptr %field147, align 8, !dbg !66
  %i149 = load i64, ptr %i, align 8, !dbg !66
  %idx150 = call i64 @List.__index(i64 %entries148, i64 %i149), !dbg !66
  %eq151 = icmp eq i64 %idx143, %idx150, !dbg !66
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !66
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !66
  br i1 %cond153, label %then154, label %else155, !dbg !66

while.end131:                                     ; preds = %while.cond129
  %i158 = load i64, ptr %i, align 8, !dbg !67
  %add159 = add i64 %i158, 1, !dbg !67
  store i64 %add159, ptr %i, align 8, !dbg !67
  br label %while.cond, !dbg !67

then154:                                          ; preds = %while.body130
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !68

else155:                                          ; preds = %while.body130
  br label %merge156, !dbg !68

merge156:                                         ; preds = %else155
  %j157 = load i64, ptr %j, align 8, !dbg !69
  %add = add i64 %j157, 1, !dbg !69
  store i64 %add, ptr %j, align 8, !dbg !69
  br label %while.cond129, !dbg !69
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @entry_count(ptr %0) !dbg !70 {
entry:
  %lf = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %lf, align 8, !dbg !58
  %lf1 = load ptr, ptr %lf, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %lf1 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !71
  %entries = load i64, ptr %field, align 8, !dbg !71
  %call = call i64 @List.len(i64 %entries), !dbg !71
  ret i64 %call, !dbg !71
}

define i1 @has_entry(ptr %0, ptr %1) !dbg !72 {
entry:
  %lf = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %lf, align 8, !dbg !71
  %name = alloca ptr, align 8, !dbg !71
  store ptr %1, ptr %name, align 8, !dbg !71
  %i = alloca i64, align 8, !dbg !75
  store i64 0, ptr %i, align 8, !dbg !75
    #dbg_declare(ptr %i, !74, !DIExpression(), !76)
  br label %while.cond, !dbg !77

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !77
  %lf2 = load ptr, ptr %lf, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %lf2 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  %entries = load i64, ptr %field, align 8, !dbg !77
  %call = call i64 @List.len(i64 %entries), !dbg !77
  %lt = icmp slt i64 %i1, %call, !dbg !77
  %lt.i64 = zext i1 %lt to i64, !dbg !77
  %cond = trunc i64 %lt.i64 to i1, !dbg !77
  br i1 %cond, label %while.body, label %while.end, !dbg !77

while.body:                                       ; preds = %while.cond
  %lf3 = load ptr, ptr %lf, align 8, !dbg !77
  %v.i644 = ptrtoint ptr %lf3 to i64, !dbg !77
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !77
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !77
  %entries7 = load i64, ptr %field6, align 8, !dbg !77
  %i8 = load i64, ptr %i, align 8, !dbg !77
  %idx = call i64 @List.__index(i64 %entries7, i64 %i8), !dbg !77
  %name9 = load ptr, ptr %name, align 8, !dbg !77
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !77
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !77
  %cond11 = trunc i64 %streq to i1, !dbg !77
  br i1 %cond11, label %then, label %else, !dbg !77

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !78

then:                                             ; preds = %while.body
  ret i1 true, !dbg !79

else:                                             ; preds = %while.body
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !80
  %add = add i64 %i12, 1, !dbg !80
  store i64 %add, ptr %i, align 8, !dbg !80
  br label %while.cond, !dbg !80
}

declare i64 @str_eq(ptr, ptr)

define i64 @find_entry_index(ptr %0, ptr %1) !dbg !81 {
entry:
  %lf = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %lf, align 8, !dbg !78
  %name = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %name, align 8, !dbg !78
  %i = alloca i64, align 8, !dbg !84
  store i64 0, ptr %i, align 8, !dbg !84
    #dbg_declare(ptr %i, !83, !DIExpression(), !85)
  br label %while.cond, !dbg !86

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !86
  %lf2 = load ptr, ptr %lf, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %lf2 to i64, !dbg !86
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !86
  %entries = load i64, ptr %field, align 8, !dbg !86
  %call = call i64 @List.len(i64 %entries), !dbg !86
  %lt = icmp slt i64 %i1, %call, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond, label %while.body, label %while.end, !dbg !86

while.body:                                       ; preds = %while.cond
  %lf3 = load ptr, ptr %lf, align 8, !dbg !86
  %v.i644 = ptrtoint ptr %lf3 to i64, !dbg !86
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !86
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !86
  %entries7 = load i64, ptr %field6, align 8, !dbg !86
  %i8 = load i64, ptr %i, align 8, !dbg !86
  %idx = call i64 @List.__index(i64 %entries7, i64 %i8), !dbg !86
  %name9 = load ptr, ptr %name, align 8, !dbg !86
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !86
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !86
  %cond11 = trunc i64 %streq to i1, !dbg !86
  br i1 %cond11, label %then, label %else, !dbg !86

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !87

then:                                             ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !88
  ret i64 %i12, !dbg !88

else:                                             ; preds = %while.body
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !89
  %add = add i64 %i13, 1, !dbg !89
  store i64 %add, ptr %i, align 8, !dbg !89
  br label %while.cond, !dbg !89
}

define ptr @format_lock_entry(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !90 {
entry:
  %name = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %name, align 8, !dbg !87
  %version = alloca ptr, align 8, !dbg !87
  store ptr %1, ptr %version, align 8, !dbg !87
  %checksum = alloca ptr, align 8, !dbg !87
  store ptr %2, ptr %checksum, align 8, !dbg !87
  %source = alloca i64, align 8, !dbg !87
  store i64 %3, ptr %source, align 8, !dbg !87
  %source1 = load i64, ptr %source, align 8, !dbg !94
  %call = call i64 @lock_source_from_int(i64 %source1), !dbg !94
  %a.ptr = inttoptr i64 %call to ptr, !dbg !94
  %call2 = call ptr @lock_source_name(ptr %a.ptr), !dbg !94
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !94
  %src_name = alloca i64, align 8, !dbg !94
  store i64 %r.nat, ptr %src_name, align 8, !dbg !94
    #dbg_declare(ptr %src_name, !92, !DIExpression(), !95)
  %out = alloca ptr, align 8, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !96
    #dbg_declare(ptr %out, !93, !DIExpression(), !97)
  %out3 = load ptr, ptr %out, align 8, !dbg !98
  %concat = call ptr @__vela_string_concat(ptr %out3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !98
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !98
  %name4 = load ptr, ptr %name, align 8, !dbg !98
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %name4), !dbg !98
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !98
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !98
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !98
  store i64 %concat.i648, ptr %out, align 8, !dbg !98
  %out9 = load ptr, ptr %out, align 8, !dbg !99
  %concat10 = call ptr @__vela_string_concat(ptr %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !99
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !99
  %version12 = load ptr, ptr %version, align 8, !dbg !99
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6411, ptr %version12), !dbg !99
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !99
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !99
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !99
  store i64 %concat.i6416, ptr %out, align 8, !dbg !99
  %out17 = load ptr, ptr %out, align 8, !dbg !100
  %concat18 = call ptr @__vela_string_concat(ptr %out17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !100
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !100
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %r.nat), !dbg !100
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !100
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !100
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !100
  store i64 %concat.i6423, ptr %out, align 8, !dbg !100
  %checksum24 = load ptr, ptr %checksum, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %checksum24 to i64, !dbg !100
  %call25 = call i64 @len(i64 %v.i64), !dbg !100
  %gt = icmp sgt i64 %call25, 0, !dbg !100
  %gt.i64 = zext i1 %gt to i64, !dbg !100
  %cond = trunc i64 %gt.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  %out26 = load ptr, ptr %out, align 8, !dbg !101
  %concat27 = call ptr @__vela_string_concat(ptr %out26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !101
  %checksum29 = load ptr, ptr %checksum, align 8, !dbg !101
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6428, ptr %checksum29), !dbg !101
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !101
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !101
  store i64 %concat.i6433, ptr %out, align 8, !dbg !101
  br label %merge, !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6433, %then ], [ 0, %else ], !dbg !101
  %out34 = load ptr, ptr %out, align 8, !dbg !102
  %v.i6435 = ptrtoint ptr %out34 to i64, !dbg !102
  %ret.ptr = inttoptr i64 %v.i6435 to ptr, !dbg !102
  ret ptr %ret.ptr, !dbg !102
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @format_lockfile(ptr %0) !dbg !103 {
entry:
  %lf = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %lf, align 8, !dbg !102
  %out = alloca ptr, align 8, !dbg !108
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !108
    #dbg_declare(ptr %out, !105, !DIExpression(), !109)
  %out1 = load ptr, ptr %out, align 8, !dbg !110
  %concat = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !110
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !110
  %lf2 = load ptr, ptr %lf, align 8, !dbg !110
  %field = call i64 @Lockfile.__field_get_schema_version(ptr %lf2), !dbg !110
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !110
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !110
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !110
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !110
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !110
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !110
  store i64 %concat.i646, ptr %out, align 8, !dbg !110
  %lf7 = load ptr, ptr %lf, align 8, !dbg !110
  %v.i64 = ptrtoint ptr %lf7 to i64, !dbg !110
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !110
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !110
  %vela_version = load i64, ptr %field8, align 8, !dbg !110
  %call = call i64 @len(i64 %vela_version), !dbg !110
  %gt = icmp sgt i64 %call, 0, !dbg !110
  %gt.i64 = zext i1 %gt to i64, !dbg !110
  %cond = trunc i64 %gt.i64 to i1, !dbg !110
  br i1 %cond, label %then, label %else, !dbg !110

then:                                             ; preds = %entry
  %out9 = load ptr, ptr %out, align 8, !dbg !111
  %concat10 = call ptr @__vela_string_concat(ptr %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !111
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !111
  %lf12 = load ptr, ptr %lf, align 8, !dbg !111
  %field13 = call i64 @Lockfile.__field_get_vela_version(ptr %lf12), !dbg !111
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !111
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !111
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !111
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !111
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !111
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !111
  store i64 %concat.i6419, ptr %out, align 8, !dbg !111
  br label %merge, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6419, %then ], [ 0, %else ], !dbg !111
  %lf20 = load ptr, ptr %lf, align 8, !dbg !111
  %v.i6421 = ptrtoint ptr %lf20 to i64, !dbg !111
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !111
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 7, !dbg !111
  %generated_at = load i64, ptr %field23, align 8, !dbg !111
  %call24 = call i64 @len(i64 %generated_at), !dbg !111
  %gt25 = icmp sgt i64 %call24, 0, !dbg !111
  %gt.i6426 = zext i1 %gt25 to i64, !dbg !111
  %cond27 = trunc i64 %gt.i6426 to i1, !dbg !111
  br i1 %cond27, label %then28, label %else29, !dbg !111

then28:                                           ; preds = %merge
  %out31 = load ptr, ptr %out, align 8, !dbg !112
  %concat32 = call ptr @__vela_string_concat(ptr %out31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !112
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !112
  %lf34 = load ptr, ptr %lf, align 8, !dbg !112
  %field35 = call i64 @Lockfile.__field_get_generated_at(ptr %lf34), !dbg !112
  %istr36 = call ptr @__vela_i64_to_string(i64 %field35), !dbg !112
  %istr.i6437 = ptrtoint ptr %istr36 to i64, !dbg !112
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6437), !dbg !112
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !112
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !112
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !112
  store i64 %concat.i6441, ptr %out, align 8, !dbg !112
  br label %merge30, !dbg !112

else29:                                           ; preds = %merge
  br label %merge30, !dbg !112

merge30:                                          ; preds = %else29, %then28
  %ifval42 = phi i64 [ %concat.i6441, %then28 ], [ 0, %else29 ], !dbg !112
  %out43 = load ptr, ptr %out, align 8, !dbg !113
  %concat44 = call ptr @__vela_string_concat(ptr %out43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !113
  store i64 %concat.i6445, ptr %out, align 8, !dbg !113
  %i = alloca i64, align 8, !dbg !114
  store i64 0, ptr %i, align 8, !dbg !114
    #dbg_declare(ptr %i, !106, !DIExpression(), !115)
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %while.body, %merge30
  %i46 = load i64, ptr %i, align 8, !dbg !116
  %lf47 = load ptr, ptr %lf, align 8, !dbg !116
  %v.i6448 = ptrtoint ptr %lf47 to i64, !dbg !116
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !116
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !116
  %entries = load i64, ptr %field50, align 8, !dbg !116
  %call51 = call i64 @List.len(i64 %entries), !dbg !116
  %lt = icmp slt i64 %i46, %call51, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond52 = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond52, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %lf53 = load ptr, ptr %lf, align 8, !dbg !117
  %v.i6454 = ptrtoint ptr %lf53 to i64, !dbg !117
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !117
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 2, !dbg !117
  %entries57 = load i64, ptr %field56, align 8, !dbg !117
  %i58 = load i64, ptr %i, align 8, !dbg !117
  %idx = call i64 @List.__index(i64 %entries57, i64 %i58), !dbg !117
  %lf59 = load ptr, ptr %lf, align 8, !dbg !117
  %v.i6460 = ptrtoint ptr %lf59 to i64, !dbg !117
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !117
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 3, !dbg !117
  %entry_versions = load i64, ptr %field62, align 8, !dbg !117
  %i63 = load i64, ptr %i, align 8, !dbg !117
  %idx64 = call i64 @List.__index(i64 %entry_versions, i64 %i63), !dbg !117
  %lf65 = load ptr, ptr %lf, align 8, !dbg !117
  %v.i6466 = ptrtoint ptr %lf65 to i64, !dbg !117
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !117
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 4, !dbg !117
  %entry_checksums = load i64, ptr %field68, align 8, !dbg !117
  %i69 = load i64, ptr %i, align 8, !dbg !117
  %idx70 = call i64 @List.__index(i64 %entry_checksums, i64 %i69), !dbg !117
  %lf71 = load ptr, ptr %lf, align 8, !dbg !117
  %v.i6472 = ptrtoint ptr %lf71 to i64, !dbg !117
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !117
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 5, !dbg !117
  %entry_sources = load i64, ptr %field74, align 8, !dbg !117
  %i75 = load i64, ptr %i, align 8, !dbg !117
  %idx76 = call i64 @List.__index(i64 %entry_sources, i64 %i75), !dbg !117
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !117
  %a.ptr77 = inttoptr i64 %idx64 to ptr, !dbg !117
  %a.ptr78 = inttoptr i64 %idx70 to ptr, !dbg !117
  %call79 = call ptr @format_lock_entry(ptr %a.ptr, ptr %a.ptr77, ptr %a.ptr78, i64 %idx76), !dbg !117
  %r.nat = ptrtoint ptr %call79 to i64, !dbg !117
  %entry_str = alloca i64, align 8, !dbg !117
  store i64 %r.nat, ptr %entry_str, align 8, !dbg !117
    #dbg_declare(ptr %entry_str, !107, !DIExpression(), !118)
  %out80 = load ptr, ptr %out, align 8, !dbg !119
  %concat81 = call ptr @__vela_string_concat(ptr %out80, i64 %r.nat), !dbg !119
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !119
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !119
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !119
  store i64 %concat.i6484, ptr %out, align 8, !dbg !119
  %i85 = load i64, ptr %i, align 8, !dbg !120
  %add = add i64 %i85, 1, !dbg !120
  store i64 %add, ptr %i, align 8, !dbg !120
  br label %while.cond, !dbg !120

while.end:                                        ; preds = %while.cond
  %lf86 = load ptr, ptr %lf, align 8, !dbg !120
  %v.i6487 = ptrtoint ptr %lf86 to i64, !dbg !120
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !120
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 8, !dbg !120
  %checksum = load i64, ptr %field89, align 8, !dbg !120
  %call90 = call i64 @len(i64 %checksum), !dbg !120
  %gt91 = icmp sgt i64 %call90, 0, !dbg !120
  %gt.i6492 = zext i1 %gt91 to i64, !dbg !120
  %cond93 = trunc i64 %gt.i6492 to i1, !dbg !120
  br i1 %cond93, label %then94, label %else95, !dbg !120

then94:                                           ; preds = %while.end
  %out97 = load ptr, ptr %out, align 8, !dbg !121
  %concat98 = call ptr @__vela_string_concat(ptr %out97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !121
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !121
  %lf100 = load ptr, ptr %lf, align 8, !dbg !121
  %field101 = call i64 @Lockfile.__field_get_checksum(ptr %lf100), !dbg !121
  %istr102 = call ptr @__vela_i64_to_string(i64 %field101), !dbg !121
  %istr.i64103 = ptrtoint ptr %istr102 to i64, !dbg !121
  %concat104 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 %istr.i64103), !dbg !121
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !121
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !121
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !121
  store i64 %concat.i64107, ptr %out, align 8, !dbg !121
  br label %merge96, !dbg !121

else95:                                           ; preds = %while.end
  br label %merge96, !dbg !121

merge96:                                          ; preds = %else95, %then94
  %ifval108 = phi i64 [ %concat.i64107, %then94 ], [ 0, %else95 ], !dbg !121
  %out109 = load ptr, ptr %out, align 8, !dbg !122
  %v.i64110 = ptrtoint ptr %out109 to i64, !dbg !122
  %ret.ptr = inttoptr i64 %v.i64110 to ptr, !dbg !122
  ret ptr %ret.ptr, !dbg !122
}

declare ptr @__vela_i64_to_string(i64)

define ptr @format_lock_diff(ptr %0) !dbg !123 {
entry:
  %diff = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %diff, align 8, !dbg !122
  %out = alloca ptr, align 8, !dbg !127
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !127
    #dbg_declare(ptr %out, !125, !DIExpression(), !128)
  %i = alloca i64, align 8, !dbg !129
  store i64 0, ptr %i, align 8, !dbg !129
    #dbg_declare(ptr %i, !126, !DIExpression(), !130)
  br label %while.cond, !dbg !131

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !131
  %diff2 = load ptr, ptr %diff, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %diff2 to i64, !dbg !131
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !131
  %added = load i64, ptr %field, align 8, !dbg !131
  %call = call i64 @List.len(i64 %added), !dbg !131
  %lt = icmp slt i64 %i1, %call, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond, label %while.body, label %while.end, !dbg !131

while.body:                                       ; preds = %while.cond
  %out3 = load ptr, ptr %out, align 8, !dbg !132
  %concat = call ptr @__vela_string_concat(ptr %out3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !132
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !132
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !132
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !132
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !132
  store i64 %concat.i647, ptr %out, align 8, !dbg !132
  %i8 = load i64, ptr %i, align 8, !dbg !133
  %add = add i64 %i8, 1, !dbg !133
  store i64 %add, ptr %i, align 8, !dbg !133
  br label %while.cond, !dbg !133

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !134
  br label %while.cond9, !dbg !135

while.cond9:                                      ; preds = %while.body10, %while.end
  %i12 = load i64, ptr %i, align 8, !dbg !135
  %diff13 = load ptr, ptr %diff, align 8, !dbg !135
  %v.i6414 = ptrtoint ptr %diff13 to i64, !dbg !135
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !135
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !135
  %removed = load i64, ptr %field16, align 8, !dbg !135
  %call17 = call i64 @List.len(i64 %removed), !dbg !135
  %lt18 = icmp slt i64 %i12, %call17, !dbg !135
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !135
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !135
  br i1 %cond20, label %while.body10, label %while.end11, !dbg !135

while.body10:                                     ; preds = %while.cond9
  %out21 = load ptr, ptr %out, align 8, !dbg !136
  %concat22 = call ptr @__vela_string_concat(ptr %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !136
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !136
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !136
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !136
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !136
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !136
  store i64 %concat.i6427, ptr %out, align 8, !dbg !136
  %i28 = load i64, ptr %i, align 8, !dbg !137
  %add29 = add i64 %i28, 1, !dbg !137
  store i64 %add29, ptr %i, align 8, !dbg !137
  br label %while.cond9, !dbg !137

while.end11:                                      ; preds = %while.cond9
  store i64 0, ptr %i, align 8, !dbg !138
  br label %while.cond30, !dbg !139

while.cond30:                                     ; preds = %merge, %while.end11
  %i33 = load i64, ptr %i, align 8, !dbg !139
  %diff34 = load ptr, ptr %diff, align 8, !dbg !139
  %v.i6435 = ptrtoint ptr %diff34 to i64, !dbg !139
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !139
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !139
  %updated = load i64, ptr %field37, align 8, !dbg !139
  %call38 = call i64 @List.len(i64 %updated), !dbg !139
  %lt39 = icmp slt i64 %i33, %call38, !dbg !139
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !139
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !139
  br i1 %cond41, label %while.body31, label %while.end32, !dbg !139

while.body31:                                     ; preds = %while.cond30
  %i42 = load i64, ptr %i, align 8, !dbg !139
  %diff43 = load ptr, ptr %diff, align 8, !dbg !139
  %v.i6444 = ptrtoint ptr %diff43 to i64, !dbg !139
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !139
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !139
  %old_versions = load i64, ptr %field46, align 8, !dbg !139
  %call47 = call i64 @List.len(i64 %old_versions), !dbg !139
  %lt48 = icmp slt i64 %i42, %call47, !dbg !139
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !139
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !139
  br i1 %cond50, label %then, label %else, !dbg !139

while.end32:                                      ; preds = %while.cond30
  %out81 = load ptr, ptr %out, align 8, !dbg !140
  %v.i6482 = ptrtoint ptr %out81 to i64, !dbg !140
  %call83 = call i64 @len(i64 %v.i6482), !dbg !140
  %eq = icmp eq i64 %call83, 0, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond84 = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond84, label %then85, label %else86, !dbg !140

then:                                             ; preds = %while.body31
  %i51 = load i64, ptr %i, align 8, !dbg !139
  %diff52 = load ptr, ptr %diff, align 8, !dbg !139
  %v.i6453 = ptrtoint ptr %diff52 to i64, !dbg !139
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !139
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 4, !dbg !139
  %new_versions = load i64, ptr %field55, align 8, !dbg !139
  %call56 = call i64 @List.len(i64 %new_versions), !dbg !139
  %lt57 = icmp slt i64 %i51, %call56, !dbg !139
  %lt.i6458 = zext i1 %lt57 to i64, !dbg !139
  %cond59 = trunc i64 %lt.i6458 to i1, !dbg !139
  br i1 %cond59, label %then60, label %else61, !dbg !139

else:                                             ; preds = %while.body31
  br label %merge, !dbg !141

merge:                                            ; preds = %else, %merge62
  %ifval78 = phi i64 [ %ifval, %merge62 ], [ 0, %else ], !dbg !141
  %i79 = load i64, ptr %i, align 8, !dbg !140
  %add80 = add i64 %i79, 1, !dbg !140
  store i64 %add80, ptr %i, align 8, !dbg !140
  br label %while.cond30, !dbg !140

then60:                                           ; preds = %then
  %out63 = load ptr, ptr %out, align 8, !dbg !141
  %concat64 = call ptr @__vela_string_concat(ptr %out63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !141
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !141
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !141
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6469, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !141
  %concat72 = call ptr @__vela_string_concat(i64 %concat.i6471, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !141
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !141
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !141
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !141
  store i64 %concat.i6477, ptr %out, align 8, !dbg !141
  br label %merge62, !dbg !141

else61:                                           ; preds = %then
  br label %merge62, !dbg !141

merge62:                                          ; preds = %else61, %then60
  %ifval = phi i64 [ %concat.i6477, %then60 ], [ 0, %else61 ], !dbg !141
  br label %merge, !dbg !141

then85:                                           ; preds = %while.end32
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !142

else86:                                           ; preds = %while.end32
  br label %merge87, !dbg !142

merge87:                                          ; preds = %else86
  %out88 = load ptr, ptr %out, align 8, !dbg !143
  %v.i6489 = ptrtoint ptr %out88 to i64, !dbg !143
  %ret.ptr = inttoptr i64 %v.i6489 to ptr, !dbg !143
  ret ptr %ret.ptr, !dbg !143
}

define ptr @diff_summary(ptr %0) !dbg !144 {
entry:
  %diff = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %diff, align 8, !dbg !143
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !145
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !145
  %concat1 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !145
  %concat.i642 = ptrtoint ptr %concat1 to i64, !dbg !145
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i642, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !145
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !145
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !145
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !145
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !145
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !145
  %ret.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !145
  ret ptr %ret.ptr, !dbg !145
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/lockfile.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_lock_entry", linkageName: "new_lock_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 54, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "new_lockfile", linkageName: "new_lockfile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 66, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "new_lock_diff", linkageName: "new_lock_diff", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 80, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "lock_source_name", linkageName: "lock_source_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 92, column: 44, scope: !10)
!12 = !DILocation(line: 93, column: 39, scope: !10)
!13 = !DILocation(line: 94, column: 41, scope: !10)
!14 = !DILocation(line: 95, column: 44, scope: !10)
!15 = !DILocation(line: 96, column: 5, scope: !10)
!16 = distinct !DISubprogram(name: "lock_source_from_int", linkageName: "lock_source_from_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 100, column: 17, scope: !16)
!18 = !DILocation(line: 101, column: 17, scope: !16)
!19 = !DILocation(line: 102, column: 17, scope: !16)
!20 = !DILocation(line: 103, column: 5, scope: !16)
!21 = distinct !DISubprogram(name: "is_hex_char", linkageName: "is_hex_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 110, column: 22, scope: !21)
!23 = !DILocation(line: 113, column: 23, scope: !21)
!24 = !DILocation(line: 116, column: 22, scope: !21)
!25 = !DILocation(line: 118, column: 5, scope: !21)
!26 = distinct !DISubprogram(name: "is_checksum_valid", linkageName: "is_checksum_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "i", scope: !26, file: !1, line: 124, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocation(line: 122, column: 30, scope: !26)
!31 = !DILocation(line: 124, column: 9, scope: !26)
!32 = !DILocation(line: 124, scope: !26)
!33 = !DILocation(line: 125, column: 9, scope: !26)
!34 = !DILocation(line: 129, column: 9, scope: !26)
!35 = !DILocation(line: 131, column: 5, scope: !26)
!36 = !DILocation(line: 126, column: 47, scope: !26)
!37 = !DILocation(line: 127, column: 15, scope: !26)
!38 = distinct !DISubprogram(name: "validate_lock_entry", linkageName: "validate_lock_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 135, column: 32, scope: !38)
!40 = !DILocation(line: 136, column: 35, scope: !38)
!41 = !DILocation(line: 139, column: 13, scope: !38)
!42 = !DILocation(line: 142, column: 5, scope: !38)
!43 = distinct !DISubprogram(name: "validate_lockfile", linkageName: "validate_lockfile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47}
!45 = !DILocalVariable(name: "n", scope: !43, file: !1, line: 150, type: !29)
!46 = !DILocalVariable(name: "i", scope: !43, file: !1, line: 168, type: !29)
!47 = !DILocalVariable(name: "j", scope: !43, file: !1, line: 178, type: !29)
!48 = !DILocation(line: 148, column: 9, scope: !43)
!49 = !DILocation(line: 150, column: 5, scope: !43)
!50 = !DILocation(line: 150, scope: !43)
!51 = !DILocation(line: 153, column: 9, scope: !43)
!52 = !DILocation(line: 157, column: 9, scope: !43)
!53 = !DILocation(line: 161, column: 9, scope: !43)
!54 = !DILocation(line: 165, column: 9, scope: !43)
!55 = !DILocation(line: 168, column: 5, scope: !43)
!56 = !DILocation(line: 168, scope: !43)
!57 = !DILocation(line: 169, column: 5, scope: !43)
!58 = !DILocation(line: 187, column: 5, scope: !43)
!59 = !DILocation(line: 170, column: 39, scope: !43)
!60 = !DILocation(line: 171, column: 46, scope: !43)
!61 = !DILocation(line: 173, column: 63, scope: !43)
!62 = !DILocation(line: 175, column: 38, scope: !43)
!63 = !DILocation(line: 176, column: 38, scope: !43)
!64 = !DILocation(line: 178, column: 9, scope: !43)
!65 = !DILocation(line: 178, scope: !43)
!66 = !DILocation(line: 179, column: 9, scope: !43)
!67 = !DILocation(line: 185, column: 11, scope: !43)
!68 = !DILocation(line: 181, column: 17, scope: !43)
!69 = !DILocation(line: 183, column: 15, scope: !43)
!70 = distinct !DISubprogram(name: "entry_count", linkageName: "entry_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 193, column: 5, scope: !70)
!72 = distinct !DISubprogram(name: "has_entry", linkageName: "has_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !73)
!73 = !{!74}
!74 = !DILocalVariable(name: "i", scope: !72, file: !1, line: 197, type: !29)
!75 = !DILocation(line: 197, column: 5, scope: !72)
!76 = !DILocation(line: 197, scope: !72)
!77 = !DILocation(line: 198, column: 5, scope: !72)
!78 = !DILocation(line: 202, column: 5, scope: !72)
!79 = !DILocation(line: 199, column: 36, scope: !72)
!80 = !DILocation(line: 200, column: 11, scope: !72)
!81 = distinct !DISubprogram(name: "find_entry_index", linkageName: "find_entry_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83}
!83 = !DILocalVariable(name: "i", scope: !81, file: !1, line: 206, type: !29)
!84 = !DILocation(line: 206, column: 5, scope: !81)
!85 = !DILocation(line: 206, scope: !81)
!86 = !DILocation(line: 207, column: 5, scope: !81)
!87 = !DILocation(line: 211, column: 5, scope: !81)
!88 = !DILocation(line: 208, column: 36, scope: !81)
!89 = !DILocation(line: 209, column: 11, scope: !81)
!90 = distinct !DISubprogram(name: "format_lock_entry", linkageName: "format_lock_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93}
!92 = !DILocalVariable(name: "src_name", scope: !90, file: !1, line: 217, type: !29)
!93 = !DILocalVariable(name: "out", scope: !90, file: !1, line: 218, type: !29)
!94 = !DILocation(line: 217, column: 5, scope: !90)
!95 = !DILocation(line: 217, scope: !90)
!96 = !DILocation(line: 218, column: 5, scope: !90)
!97 = !DILocation(line: 218, scope: !90)
!98 = !DILocation(line: 219, column: 9, scope: !90)
!99 = !DILocation(line: 220, column: 9, scope: !90)
!100 = !DILocation(line: 221, column: 9, scope: !90)
!101 = !DILocation(line: 223, column: 13, scope: !90)
!102 = !DILocation(line: 225, column: 5, scope: !90)
!103 = distinct !DISubprogram(name: "format_lockfile", linkageName: "format_lockfile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106, !107}
!105 = !DILocalVariable(name: "out", scope: !103, file: !1, line: 229, type: !29)
!106 = !DILocalVariable(name: "i", scope: !103, file: !1, line: 238, type: !29)
!107 = !DILocalVariable(name: "entry_str", scope: !103, file: !1, line: 240, type: !29)
!108 = !DILocation(line: 229, column: 5, scope: !103)
!109 = !DILocation(line: 229, scope: !103)
!110 = !DILocation(line: 230, column: 9, scope: !103)
!111 = !DILocation(line: 232, column: 13, scope: !103)
!112 = !DILocation(line: 235, column: 13, scope: !103)
!113 = !DILocation(line: 237, column: 9, scope: !103)
!114 = !DILocation(line: 238, column: 5, scope: !103)
!115 = !DILocation(line: 238, scope: !103)
!116 = !DILocation(line: 239, column: 5, scope: !103)
!117 = !DILocation(line: 240, column: 9, scope: !103)
!118 = !DILocation(line: 240, scope: !103)
!119 = !DILocation(line: 241, column: 13, scope: !103)
!120 = !DILocation(line: 242, column: 11, scope: !103)
!121 = !DILocation(line: 245, column: 13, scope: !103)
!122 = !DILocation(line: 247, column: 5, scope: !103)
!123 = distinct !DISubprogram(name: "format_lock_diff", linkageName: "format_lock_diff", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126}
!125 = !DILocalVariable(name: "out", scope: !123, file: !1, line: 251, type: !29)
!126 = !DILocalVariable(name: "i", scope: !123, file: !1, line: 252, type: !29)
!127 = !DILocation(line: 251, column: 5, scope: !123)
!128 = !DILocation(line: 251, scope: !123)
!129 = !DILocation(line: 252, column: 5, scope: !123)
!130 = !DILocation(line: 252, scope: !123)
!131 = !DILocation(line: 253, column: 5, scope: !123)
!132 = !DILocation(line: 254, column: 13, scope: !123)
!133 = !DILocation(line: 255, column: 11, scope: !123)
!134 = !DILocation(line: 257, column: 7, scope: !123)
!135 = !DILocation(line: 258, column: 5, scope: !123)
!136 = !DILocation(line: 259, column: 13, scope: !123)
!137 = !DILocation(line: 260, column: 11, scope: !123)
!138 = !DILocation(line: 262, column: 7, scope: !123)
!139 = !DILocation(line: 263, column: 5, scope: !123)
!140 = !DILocation(line: 269, column: 11, scope: !123)
!141 = !DILocation(line: 266, column: 21, scope: !123)
!142 = !DILocation(line: 271, column: 25, scope: !123)
!143 = !DILocation(line: 272, column: 5, scope: !123)
!144 = distinct !DISubprogram(name: "diff_summary", linkageName: "diff_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 276, column: 5, scope: !144)
