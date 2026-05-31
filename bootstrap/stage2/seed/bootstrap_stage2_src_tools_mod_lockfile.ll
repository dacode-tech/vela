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
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"[[package]]\0A\00" }>
@.vstr.32 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"name = \22\00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.34 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"version = \22\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.36 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"source = \22\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.38 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"checksum = \22\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.40 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"# vela.lock -- auto-generated, do not edit\0A\00" }>
@.vstr.41 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"schema_version = \00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.43 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela_version = \22\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.45 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"generated_at = \22\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.49 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"[checksum]\0Ahash = \22\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+ \00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"- \00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"~ \00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.58 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.60 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"no changes\0A\00" }>
@.vstr.61 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" added, \00" }>
@.vstr.62 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" removed, \00" }>
@.vstr.63 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" updated\00" }>

declare i64 @println(i64)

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

define i64 @LockEntry.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @LockEntry.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @LockEntry.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_checksum(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %checksum = load i64, ptr %f.ptr, align 8
  ret i64 %checksum
}

define i64 @LockEntry.__field_set_checksum(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_source(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %source = load i64, ptr %f.ptr, align 8
  ret i64 %source
}

define i64 @LockEntry.__field_set_source(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_source_url(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %source_url = load i64, ptr %f.ptr, align 8
  ret i64 %source_url
}

define i64 @LockEntry.__field_set_source_url(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_git_rev(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %git_rev = load i64, ptr %f.ptr, align 8
  ret i64 %git_rev
}

define i64 @LockEntry.__field_set_git_rev(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockEntry.__field_get_dependencies(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %dependencies = load i64, ptr %f.ptr, align 8
  ret i64 %dependencies
}

define i64 @LockEntry.__field_set_dependencies(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_schema_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %schema_version = load i64, ptr %f.ptr, align 8
  ret i64 %schema_version
}

define i64 @Lockfile.__field_set_schema_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_vela_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %vela_version = load i64, ptr %f.ptr, align 8
  ret i64 %vela_version
}

define i64 @Lockfile.__field_set_vela_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @Lockfile.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entry_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %entry_versions = load i64, ptr %f.ptr, align 8
  ret i64 %entry_versions
}

define i64 @Lockfile.__field_set_entry_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entry_checksums(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %entry_checksums = load i64, ptr %f.ptr, align 8
  ret i64 %entry_checksums
}

define i64 @Lockfile.__field_set_entry_checksums(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entry_sources(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %entry_sources = load i64, ptr %f.ptr, align 8
  ret i64 %entry_sources
}

define i64 @Lockfile.__field_set_entry_sources(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_entry_urls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %entry_urls = load i64, ptr %f.ptr, align 8
  ret i64 %entry_urls
}

define i64 @Lockfile.__field_set_entry_urls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_generated_at(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %generated_at = load i64, ptr %f.ptr, align 8
  ret i64 %generated_at
}

define i64 @Lockfile.__field_set_generated_at(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Lockfile.__field_get_checksum(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %checksum = load i64, ptr %f.ptr, align 8
  ret i64 %checksum
}

define i64 @Lockfile.__field_set_checksum(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_added(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %added = load i64, ptr %f.ptr, align 8
  ret i64 %added
}

define i64 @LockDiff.__field_set_added(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_removed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %removed = load i64, ptr %f.ptr, align 8
  ret i64 %removed
}

define i64 @LockDiff.__field_set_removed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_updated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %updated = load i64, ptr %f.ptr, align 8
  ret i64 %updated
}

define i64 @LockDiff.__field_set_updated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_old_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %old_versions = load i64, ptr %f.ptr, align 8
  ret i64 %old_versions
}

define i64 @LockDiff.__field_set_old_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LockDiff.__field_get_new_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %new_versions = load i64, ptr %f.ptr, align 8
  ret i64 %new_versions
}

define i64 @LockDiff.__field_set_new_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_lock_entry(i64 %0, i64 %1) !dbg !2 {
entry:
  %name = alloca i64, align 8
  store i64 %0, ptr %name, align 8
  %version = alloca i64, align 8
  store i64 %1, ptr %version, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load i64, ptr %name, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %name1, ptr %field, align 8, !dbg !5
  %version2 = load i64, ptr %version, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %version2, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 %call, ptr %field8, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @new_lockfile() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 1, ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !11
  %call = call i64 @List.new(), !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %call, ptr %field2, align 8, !dbg !11
  %call3 = call i64 @List.new(), !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %call3, ptr %field4, align 8, !dbg !11
  %call5 = call i64 @List.new(), !dbg !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 %call5, ptr %field6, align 8, !dbg !11
  %call7 = call i64 @List.new(), !dbg !11
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 %call7, ptr %field8, align 8, !dbg !11
  %call9 = call i64 @List.new(), !dbg !11
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !11
  store i64 %call9, ptr %field10, align 8, !dbg !11
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !11
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @new_lock_diff() !dbg !12 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %call = call i64 @List.new(), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 %call, ptr %field, align 8, !dbg !13
  %call1 = call i64 @List.new(), !dbg !13
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 %call1, ptr %field2, align 8, !dbg !13
  %call3 = call i64 @List.new(), !dbg !13
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 %call3, ptr %field4, align 8, !dbg !13
  %call5 = call i64 @List.new(), !dbg !13
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 %call5, ptr %field6, align 8, !dbg !13
  %call7 = call i64 @List.new(), !dbg !13
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 %call7, ptr %field8, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

define i64 @lock_source_name(i64 %0) !dbg !14 {
entry:
  %s = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %s, align 8, !dbg !13
  %s1 = load i64, ptr %s, align 8, !dbg !13, !tbaa !6
  %eq = icmp eq i64 %s1, 0, !dbg !13
  %eq.i64 = zext i1 %eq to i64, !dbg !13
  %cond = trunc i64 %eq.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !15, !tbaa !6
  %eq3 = icmp eq i64 %s2, 1, !dbg !15
  %eq.i644 = zext i1 %eq3 to i64, !dbg !15
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !15
  br i1 %cond5, label %then6, label %else7, !dbg !15

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !16

else7:                                            ; preds = %merge
  br label %merge8, !dbg !16

merge8:                                           ; preds = %else7
  %s9 = load i64, ptr %s, align 8, !dbg !16, !tbaa !6
  %eq10 = icmp eq i64 %s9, 2, !dbg !16
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !16
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !16
  br i1 %cond12, label %then13, label %else14, !dbg !16

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !17

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !17

merge15:                                          ; preds = %else14
  %s16 = load i64, ptr %s, align 8, !dbg !17, !tbaa !6
  %eq17 = icmp eq i64 %s16, 3, !dbg !17
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !17
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !17
  br i1 %cond19, label %then20, label %else21, !dbg !17

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !18

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !18

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !19
}

define i64 @lock_source_from_int(i64 %0) !dbg !20 {
entry:
  %i = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %i, align 8, !dbg !19
  %i1 = load i64, ptr %i, align 8, !dbg !19, !tbaa !6
  %eq = icmp eq i64 %i1, 1, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 1, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %i2 = load i64, ptr %i, align 8, !dbg !21, !tbaa !6
  %eq3 = icmp eq i64 %i2, 2, !dbg !21
  %eq.i644 = zext i1 %eq3 to i64, !dbg !21
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !21
  br i1 %cond5, label %then6, label %else7, !dbg !21

then6:                                            ; preds = %merge
  ret i64 2, !dbg !22

else7:                                            ; preds = %merge
  br label %merge8, !dbg !22

merge8:                                           ; preds = %else7
  %i9 = load i64, ptr %i, align 8, !dbg !22, !tbaa !6
  %eq10 = icmp eq i64 %i9, 3, !dbg !22
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !22
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !22
  br i1 %cond12, label %then13, label %else14, !dbg !22

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !23

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !23

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !24
}

define i64 @is_hex_char(i64 %0) !dbg !25 {
entry:
  %b = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %b, align 8, !dbg !24
  %b1 = load i64, ptr %b, align 8, !dbg !24, !tbaa !6
  %ge = icmp sge i64 %b1, 48, !dbg !24
  %ge.i64 = zext i1 %ge to i64, !dbg !24
  %cond = trunc i64 %ge.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !24, !tbaa !6
  %le = icmp sle i64 %b2, 57, !dbg !24
  %le.i64 = zext i1 %le to i64, !dbg !24
  %cond3 = trunc i64 %le.i64 to i1, !dbg !24
  br i1 %cond3, label %then4, label %else5, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !26
  %b7 = load i64, ptr %b, align 8, !dbg !26, !tbaa !6
  %ge8 = icmp sge i64 %b7, 97, !dbg !26
  %ge.i649 = zext i1 %ge8 to i64, !dbg !26
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !26
  br i1 %cond10, label %then11, label %else12, !dbg !26

then4:                                            ; preds = %then
  ret i64 1, !dbg !26

else5:                                            ; preds = %then
  br label %merge6, !dbg !26

merge6:                                           ; preds = %else5
  br label %merge, !dbg !26

then11:                                           ; preds = %merge
  %b14 = load i64, ptr %b, align 8, !dbg !26, !tbaa !6
  %le15 = icmp sle i64 %b14, 102, !dbg !26
  %le.i6416 = zext i1 %le15 to i64, !dbg !26
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !26
  br i1 %cond17, label %then18, label %else19, !dbg !26

else12:                                           ; preds = %merge
  br label %merge13, !dbg !27

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !27
  %b22 = load i64, ptr %b, align 8, !dbg !27, !tbaa !6
  %ge23 = icmp sge i64 %b22, 65, !dbg !27
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !27
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !27
  br i1 %cond25, label %then26, label %else27, !dbg !27

then18:                                           ; preds = %then11
  ret i64 1, !dbg !27

else19:                                           ; preds = %then11
  br label %merge20, !dbg !27

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !27

then26:                                           ; preds = %merge13
  %b29 = load i64, ptr %b, align 8, !dbg !27, !tbaa !6
  %le30 = icmp sle i64 %b29, 70, !dbg !27
  %le.i6431 = zext i1 %le30 to i64, !dbg !27
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !27
  br i1 %cond32, label %then33, label %else34, !dbg !27

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !28

merge28:                                          ; preds = %else27, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else27 ], !dbg !28
  ret i64 0, !dbg !29

then33:                                           ; preds = %then26
  ret i64 1, !dbg !28

else34:                                           ; preds = %then26
  br label %merge35, !dbg !28

merge35:                                          ; preds = %else34
  br label %merge28, !dbg !28
}

define i64 @is_checksum_valid(i64 %0) !dbg !30 {
entry:
  %checksum = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %checksum, align 8, !dbg !29
  %checksum1 = load i64, ptr %checksum, align 8, !dbg !29, !tbaa !6
  %call = call i64 @len(i64 %checksum1), !dbg !29
  %eq = icmp eq i64 %call, 0, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %cond = trunc i64 %eq.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  ret i64 0, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %checksum2 = load i64, ptr %checksum, align 8, !dbg !34, !tbaa !6
  %call3 = call i64 @len(i64 %checksum2), !dbg !34
  %eq4 = icmp eq i64 %call3, 64, !dbg !34
  %eq.i645 = zext i1 %eq4 to i64, !dbg !34
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !34
  br i1 %cond6, label %then7, label %else8, !dbg !34

then7:                                            ; preds = %merge
  %i = alloca i64, align 8, !dbg !35
  store i64 0, ptr %i, align 8, !dbg !35, !tbaa !6
    #dbg_declare(ptr %i, !32, !DIExpression(), !36)
  br label %while.cond, !dbg !37

else8:                                            ; preds = %merge
  br label %merge9, !dbg !38

merge9:                                           ; preds = %else8
  ret i64 0, !dbg !39

while.cond:                                       ; preds = %merge18, %then7
  %i10 = load i64, ptr %i, align 8, !dbg !37, !tbaa !6
  %lt = icmp slt i64 %i10, 64, !dbg !37
  %lt.i64 = zext i1 %lt to i64, !dbg !37
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !37
  br i1 %cond11, label %while.body, label %while.end, !dbg !37

while.body:                                       ; preds = %while.cond
  %checksum12 = load i64, ptr %checksum, align 8, !dbg !37, !tbaa !6
  %i13 = load i64, ptr %i, align 8, !dbg !37, !tbaa !6
  %chr = call i64 @byte_at(i64 %checksum12, i64 %i13), !dbg !37
  %call14 = call i64 @is_hex_char(i64 %chr), !dbg !37
  %not.cmp = icmp eq i64 %call14, 0, !dbg !37
  %not = zext i1 %not.cmp to i64, !dbg !37
  %cond15 = trunc i64 %not to i1, !dbg !37
  br i1 %cond15, label %then16, label %else17, !dbg !37

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !38

then16:                                           ; preds = %while.body
  ret i64 0, !dbg !40

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !40

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !41, !tbaa !6
  %add = add i64 %i19, 1, !dbg !41
  store i64 %add, ptr %i, align 8, !dbg !41, !tbaa !6
  br label %while.cond, !dbg !41
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @validate_lock_entry(i64 %0) !dbg !42 {
entry:
  %entry1 = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %entry1, align 8, !dbg !39
  %entry2 = load i64, ptr %entry1, align 8, !dbg !39, !tbaa !6
  %s.ptr = inttoptr i64 %entry2 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %name = load i64, ptr %field, align 8, !dbg !39
  %call = call i64 @len(i64 %name), !dbg !39
  %eq = icmp eq i64 %call, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %entry3 = load i64, ptr %entry1, align 8, !dbg !43, !tbaa !6
  %s.ptr4 = inttoptr i64 %entry3 to ptr, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !43
  %version = load i64, ptr %field5, align 8, !dbg !43
  %call6 = call i64 @len(i64 %version), !dbg !43
  %eq7 = icmp eq i64 %call6, 0, !dbg !43
  %eq.i648 = zext i1 %eq7 to i64, !dbg !43
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !43
  br i1 %cond9, label %then10, label %else11, !dbg !43

then10:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !44

else11:                                           ; preds = %merge
  br label %merge12, !dbg !44

merge12:                                          ; preds = %else11
  %entry13 = load i64, ptr %entry1, align 8, !dbg !44, !tbaa !6
  %s.ptr14 = inttoptr i64 %entry13 to ptr, !dbg !44
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !44
  %checksum = load i64, ptr %field15, align 8, !dbg !44
  %call16 = call i64 @len(i64 %checksum), !dbg !44
  %gt = icmp sgt i64 %call16, 0, !dbg !44
  %gt.i64 = zext i1 %gt to i64, !dbg !44
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !44
  br i1 %cond17, label %then18, label %else19, !dbg !44

then18:                                           ; preds = %merge12
  %entry21 = load i64, ptr %entry1, align 8, !dbg !44, !tbaa !6
  %s.ptr22 = inttoptr i64 %entry21 to ptr, !dbg !44
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !44
  %checksum24 = load i64, ptr %field23, align 8, !dbg !44
  %call25 = call i64 @is_checksum_valid(i64 %checksum24), !dbg !44
  %not.cmp = icmp eq i64 %call25, 0, !dbg !44
  %not = zext i1 %not.cmp to i64, !dbg !44
  %cond26 = trunc i64 %not to i1, !dbg !44
  br i1 %cond26, label %then27, label %else28, !dbg !44

else19:                                           ; preds = %merge12
  br label %merge20, !dbg !45

merge20:                                          ; preds = %else19, %merge29
  %ifval = phi i64 [ 0, %merge29 ], [ 0, %else19 ], !dbg !45
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !46

then27:                                           ; preds = %then18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !45

else28:                                           ; preds = %then18
  br label %merge29, !dbg !45

merge29:                                          ; preds = %else28
  br label %merge20, !dbg !45
}

define i64 @validate_lockfile(i64 %0) !dbg !47 {
entry:
  %lf = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %lf, align 8, !dbg !46
  %lf1 = load i64, ptr %lf, align 8, !dbg !46, !tbaa !6
  %s.ptr = inttoptr i64 %lf1 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  %schema_version = load i64, ptr %field, align 8, !dbg !46
  %eq = icmp eq i64 %schema_version, 1, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  br label %merge, !dbg !46

else:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !52

merge:                                            ; preds = %then
  %lf2 = load i64, ptr %lf, align 8, !dbg !53, !tbaa !6
  %s.ptr3 = inttoptr i64 %lf2 to ptr, !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !53
  %entries = load i64, ptr %field4, align 8, !dbg !53
  %call = call i64 @List.len(i64 %entries), !dbg !53
  %n = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %n, align 8, !dbg !53
    #dbg_declare(ptr %n, !49, !DIExpression(), !54)
  %lf5 = load i64, ptr %lf, align 8, !dbg !53, !tbaa !6
  %s.ptr6 = inttoptr i64 %lf5 to ptr, !dbg !53
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !53
  %entry_versions = load i64, ptr %field7, align 8, !dbg !53
  %call8 = call i64 @List.len(i64 %entry_versions), !dbg !53
  %eq9 = icmp eq i64 %call8, %call, !dbg !53
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !53
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !53
  br i1 %cond11, label %then12, label %else13, !dbg !53

then12:                                           ; preds = %merge
  br label %merge14, !dbg !53

else13:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !55

merge14:                                          ; preds = %then12
  %lf15 = load i64, ptr %lf, align 8, !dbg !55, !tbaa !6
  %s.ptr16 = inttoptr i64 %lf15 to ptr, !dbg !55
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !55
  %entry_checksums = load i64, ptr %field17, align 8, !dbg !55
  %call18 = call i64 @List.len(i64 %entry_checksums), !dbg !55
  %eq19 = icmp eq i64 %call18, %call, !dbg !55
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !55
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !55
  br i1 %cond21, label %then22, label %else23, !dbg !55

then22:                                           ; preds = %merge14
  br label %merge24, !dbg !55

else23:                                           ; preds = %merge14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !56

merge24:                                          ; preds = %then22
  %lf25 = load i64, ptr %lf, align 8, !dbg !56, !tbaa !6
  %s.ptr26 = inttoptr i64 %lf25 to ptr, !dbg !56
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !56
  %entry_sources = load i64, ptr %field27, align 8, !dbg !56
  %call28 = call i64 @List.len(i64 %entry_sources), !dbg !56
  %eq29 = icmp eq i64 %call28, %call, !dbg !56
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !56
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !56
  br i1 %cond31, label %then32, label %else33, !dbg !56

then32:                                           ; preds = %merge24
  br label %merge34, !dbg !56

else33:                                           ; preds = %merge24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !57

merge34:                                          ; preds = %then32
  %lf35 = load i64, ptr %lf, align 8, !dbg !57, !tbaa !6
  %s.ptr36 = inttoptr i64 %lf35 to ptr, !dbg !57
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 6, !dbg !57
  %entry_urls = load i64, ptr %field37, align 8, !dbg !57
  %call38 = call i64 @List.len(i64 %entry_urls), !dbg !57
  %eq39 = icmp eq i64 %call38, %call, !dbg !57
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !57
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !57
  br i1 %cond41, label %then42, label %else43, !dbg !57

then42:                                           ; preds = %merge34
  br label %merge44, !dbg !57

else43:                                           ; preds = %merge34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !58

merge44:                                          ; preds = %then42
  %i = alloca i64, align 8, !dbg !59
  store i64 0, ptr %i, align 8, !dbg !59, !tbaa !6
    #dbg_declare(ptr %i, !50, !DIExpression(), !60)
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %while.end120, %merge44
  %i45 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %lt = icmp slt i64 %i45, %call, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond46 = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond46, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %lf47 = load i64, ptr %lf, align 8, !dbg !61, !tbaa !6
  %s.ptr48 = inttoptr i64 %lf47 to ptr, !dbg !61
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !61
  %entries50 = load i64, ptr %field49, align 8, !dbg !61
  %i51 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entries50, i64 %i51), !dbg !61
  %call52 = call i64 @len(i64 %tget), !dbg !61
  %eq53 = icmp eq i64 %call52, 0, !dbg !61
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !61
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !61
  br i1 %cond55, label %then56, label %else57, !dbg !61

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !62

then56:                                           ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !63

else57:                                           ; preds = %while.body
  br label %merge58, !dbg !63

merge58:                                          ; preds = %else57
  %lf59 = load i64, ptr %lf, align 8, !dbg !63, !tbaa !6
  %s.ptr60 = inttoptr i64 %lf59 to ptr, !dbg !63
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 3, !dbg !63
  %entry_versions62 = load i64, ptr %field61, align 8, !dbg !63
  %i63 = load i64, ptr %i, align 8, !dbg !63, !tbaa !6
  %tget64 = call i64 @__typed_list_get_8(i64 %entry_versions62, i64 %i63), !dbg !63
  %call65 = call i64 @len(i64 %tget64), !dbg !63
  %eq66 = icmp eq i64 %call65, 0, !dbg !63
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !63
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !63
  br i1 %cond68, label %then69, label %else70, !dbg !63

then69:                                           ; preds = %merge58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !64

else70:                                           ; preds = %merge58
  br label %merge71, !dbg !64

merge71:                                          ; preds = %else70
  %lf72 = load i64, ptr %lf, align 8, !dbg !64, !tbaa !6
  %s.ptr73 = inttoptr i64 %lf72 to ptr, !dbg !64
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 4, !dbg !64
  %entry_checksums75 = load i64, ptr %field74, align 8, !dbg !64
  %i76 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %tget77 = call i64 @__typed_list_get_8(i64 %entry_checksums75, i64 %i76), !dbg !64
  %call78 = call i64 @len(i64 %tget77), !dbg !64
  %gt = icmp sgt i64 %call78, 0, !dbg !64
  %gt.i64 = zext i1 %gt to i64, !dbg !64
  %cond79 = trunc i64 %gt.i64 to i1, !dbg !64
  br i1 %cond79, label %then80, label %else81, !dbg !64

then80:                                           ; preds = %merge71
  %lf83 = load i64, ptr %lf, align 8, !dbg !64, !tbaa !6
  %s.ptr84 = inttoptr i64 %lf83 to ptr, !dbg !64
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 4, !dbg !64
  %entry_checksums86 = load i64, ptr %field85, align 8, !dbg !64
  %i87 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %tget88 = call i64 @__typed_list_get_8(i64 %entry_checksums86, i64 %i87), !dbg !64
  %call89 = call i64 @is_checksum_valid(i64 %tget88), !dbg !64
  %not.cmp = icmp eq i64 %call89, 0, !dbg !64
  %not = zext i1 %not.cmp to i64, !dbg !64
  %cond90 = trunc i64 %not to i1, !dbg !64
  br i1 %cond90, label %then91, label %else92, !dbg !64

else81:                                           ; preds = %merge71
  br label %merge82, !dbg !65

merge82:                                          ; preds = %else81, %merge93
  %ifval = phi i64 [ 0, %merge93 ], [ 0, %else81 ], !dbg !65
  %lf94 = load i64, ptr %lf, align 8, !dbg !65, !tbaa !6
  %s.ptr95 = inttoptr i64 %lf94 to ptr, !dbg !65
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 5, !dbg !65
  %entry_sources97 = load i64, ptr %field96, align 8, !dbg !65
  %i98 = load i64, ptr %i, align 8, !dbg !65, !tbaa !6
  %tget99 = call i64 @__typed_list_get_8(i64 %entry_sources97, i64 %i98), !dbg !65
  %lt100 = icmp slt i64 %tget99, 0, !dbg !65
  %lt.i64101 = zext i1 %lt100 to i64, !dbg !65
  %cond102 = trunc i64 %lt.i64101 to i1, !dbg !65
  br i1 %cond102, label %then103, label %else104, !dbg !65

then91:                                           ; preds = %then80
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !65

else92:                                           ; preds = %then80
  br label %merge93, !dbg !65

merge93:                                          ; preds = %else92
  br label %merge82, !dbg !65

then103:                                          ; preds = %merge82
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !66

else104:                                          ; preds = %merge82
  br label %merge105, !dbg !66

merge105:                                         ; preds = %else104
  %lf106 = load i64, ptr %lf, align 8, !dbg !66, !tbaa !6
  %s.ptr107 = inttoptr i64 %lf106 to ptr, !dbg !66
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 5, !dbg !66
  %entry_sources109 = load i64, ptr %field108, align 8, !dbg !66
  %i110 = load i64, ptr %i, align 8, !dbg !66, !tbaa !6
  %tget111 = call i64 @__typed_list_get_8(i64 %entry_sources109, i64 %i110), !dbg !66
  %gt112 = icmp sgt i64 %tget111, 3, !dbg !66
  %gt.i64113 = zext i1 %gt112 to i64, !dbg !66
  %cond114 = trunc i64 %gt.i64113 to i1, !dbg !66
  br i1 %cond114, label %then115, label %else116, !dbg !66

then115:                                          ; preds = %merge105
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !67

else116:                                          ; preds = %merge105
  br label %merge117, !dbg !67

merge117:                                         ; preds = %else116
  %j = alloca i64, align 8, !dbg !68
  store i64 0, ptr %j, align 8, !dbg !68, !tbaa !6
    #dbg_declare(ptr %j, !51, !DIExpression(), !69)
  br label %while.cond118, !dbg !70

while.cond118:                                    ; preds = %merge143, %merge117
  %j121 = load i64, ptr %j, align 8, !dbg !70, !tbaa !6
  %i122 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %lt123 = icmp slt i64 %j121, %i122, !dbg !70
  %lt.i64124 = zext i1 %lt123 to i64, !dbg !70
  %cond125 = trunc i64 %lt.i64124 to i1, !dbg !70
  br i1 %cond125, label %while.body119, label %while.end120, !dbg !70

while.body119:                                    ; preds = %while.cond118
  %lf126 = load i64, ptr %lf, align 8, !dbg !70, !tbaa !6
  %s.ptr127 = inttoptr i64 %lf126 to ptr, !dbg !70
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 2, !dbg !70
  %entries129 = load i64, ptr %field128, align 8, !dbg !70
  %j130 = load i64, ptr %j, align 8, !dbg !70, !tbaa !6
  %tget131 = call i64 @__typed_list_get_8(i64 %entries129, i64 %j130), !dbg !70
  %lf132 = load i64, ptr %lf, align 8, !dbg !70, !tbaa !6
  %s.ptr133 = inttoptr i64 %lf132 to ptr, !dbg !70
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 2, !dbg !70
  %entries135 = load i64, ptr %field134, align 8, !dbg !70
  %i136 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %tget137 = call i64 @__typed_list_get_8(i64 %entries135, i64 %i136), !dbg !70
  %eq138 = icmp eq i64 %tget131, %tget137, !dbg !70
  %eq.i64139 = zext i1 %eq138 to i64, !dbg !70
  %cond140 = trunc i64 %eq.i64139 to i1, !dbg !70
  br i1 %cond140, label %then141, label %else142, !dbg !70

while.end120:                                     ; preds = %while.cond118
  %i145 = load i64, ptr %i, align 8, !dbg !71, !tbaa !6
  %add146 = add i64 %i145, 1, !dbg !71
  store i64 %add146, ptr %i, align 8, !dbg !71, !tbaa !6
  br label %while.cond, !dbg !71

then141:                                          ; preds = %while.body119
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !72

else142:                                          ; preds = %while.body119
  br label %merge143, !dbg !72

merge143:                                         ; preds = %else142
  %j144 = load i64, ptr %j, align 8, !dbg !73, !tbaa !6
  %add = add i64 %j144, 1, !dbg !73
  store i64 %add, ptr %j, align 8, !dbg !73, !tbaa !6
  br label %while.cond118, !dbg !73
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @entry_count(i64 %0) !dbg !74 {
entry:
  %lf = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %lf, align 8, !dbg !62
  %lf1 = load i64, ptr %lf, align 8, !dbg !75, !tbaa !6
  %s.ptr = inttoptr i64 %lf1 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !75
  %entries = load i64, ptr %field, align 8, !dbg !75
  %call = call i64 @List.len(i64 %entries), !dbg !75
  ret i64 %call, !dbg !75
}

define i64 @lockfile_schema_version(i64 %0) !dbg !76 {
entry:
  %lf = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %lf, align 8, !dbg !75
  %lf1 = load i64, ptr %lf, align 8, !dbg !77, !tbaa !6
  %s.ptr = inttoptr i64 %lf1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %schema_version = load i64, ptr %field, align 8, !dbg !77
  ret i64 %schema_version, !dbg !77
}

define i64 @lockfile_vela_version(i64 %0) !dbg !78 {
entry:
  %lf = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %lf, align 8, !dbg !77
  %lf1 = load i64, ptr %lf, align 8, !dbg !79, !tbaa !6
  %s.ptr = inttoptr i64 %lf1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %vela_version = load i64, ptr %field, align 8, !dbg !79
  ret i64 %vela_version, !dbg !79
}

define i64 @lockfile_generated_at(i64 %0) !dbg !80 {
entry:
  %lf = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %lf, align 8, !dbg !79
  %lf1 = load i64, ptr %lf, align 8, !dbg !81, !tbaa !6
  %s.ptr = inttoptr i64 %lf1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !81
  %generated_at = load i64, ptr %field, align 8, !dbg !81
  ret i64 %generated_at, !dbg !81
}

define i64 @lockfile_checksum_hash(i64 %0) !dbg !82 {
entry:
  %lf = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %lf, align 8, !dbg !81
  %lf1 = load i64, ptr %lf, align 8, !dbg !83, !tbaa !6
  %s.ptr = inttoptr i64 %lf1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !83
  %checksum = load i64, ptr %field, align 8, !dbg !83
  ret i64 %checksum, !dbg !83
}

define i64 @lockfile_entry_name(i64 %0, i64 %1) !dbg !84 {
entry:
  %lf = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %lf, align 8, !dbg !83
  %i = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %i, align 8, !dbg !83
  %i1 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %lt = icmp slt i64 %i1, 0, !dbg !83
  %lt.i64 = zext i1 %lt to i64, !dbg !83
  %or.l = trunc i64 %lt.i64 to i1, !dbg !83
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !83

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %lf3 = load i64, ptr %lf, align 8, !dbg !83, !tbaa !6
  %s.ptr = inttoptr i64 %lf3 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !83
  %entries = load i64, ptr %field, align 8, !dbg !83
  %call = call i64 @List.len(i64 %entries), !dbg !83
  %ge = icmp sge i64 %i2, %call, !dbg !83
  %ge.i64 = zext i1 %ge to i64, !dbg !83
  br label %or.merge, !dbg !83

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !83
  %cond = trunc i64 %or to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !85

else:                                             ; preds = %or.merge
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %lf4 = load i64, ptr %lf, align 8, !dbg !86, !tbaa !6
  %s.ptr5 = inttoptr i64 %lf4 to ptr, !dbg !86
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !86
  %entries7 = load i64, ptr %field6, align 8, !dbg !86
  %i8 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entries7, i64 %i8), !dbg !86
  ret i64 %tget, !dbg !86
}

define i64 @lockfile_entry_version(i64 %0, i64 %1) !dbg !87 {
entry:
  %lf = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %lf, align 8, !dbg !86
  %i = alloca i64, align 8, !dbg !86
  store i64 %1, ptr %i, align 8, !dbg !86
  %i1 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %lt = icmp slt i64 %i1, 0, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %or.l = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !86

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %lf3 = load i64, ptr %lf, align 8, !dbg !86, !tbaa !6
  %s.ptr = inttoptr i64 %lf3 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !86
  %entry_versions = load i64, ptr %field, align 8, !dbg !86
  %call = call i64 @List.len(i64 %entry_versions), !dbg !86
  %ge = icmp sge i64 %i2, %call, !dbg !86
  %ge.i64 = zext i1 %ge to i64, !dbg !86
  br label %or.merge, !dbg !86

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !86
  %cond = trunc i64 %or to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !88

else:                                             ; preds = %or.merge
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %lf4 = load i64, ptr %lf, align 8, !dbg !89, !tbaa !6
  %s.ptr5 = inttoptr i64 %lf4 to ptr, !dbg !89
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !89
  %entry_versions7 = load i64, ptr %field6, align 8, !dbg !89
  %i8 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_versions7, i64 %i8), !dbg !89
  ret i64 %tget, !dbg !89
}

define i64 @lockfile_entry_checksum(i64 %0, i64 %1) !dbg !90 {
entry:
  %lf = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %lf, align 8, !dbg !89
  %i = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %i, align 8, !dbg !89
  %i1 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %lt = icmp slt i64 %i1, 0, !dbg !89
  %lt.i64 = zext i1 %lt to i64, !dbg !89
  %or.l = trunc i64 %lt.i64 to i1, !dbg !89
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !89

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %lf3 = load i64, ptr %lf, align 8, !dbg !89, !tbaa !6
  %s.ptr = inttoptr i64 %lf3 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !89
  %entry_checksums = load i64, ptr %field, align 8, !dbg !89
  %call = call i64 @List.len(i64 %entry_checksums), !dbg !89
  %ge = icmp sge i64 %i2, %call, !dbg !89
  %ge.i64 = zext i1 %ge to i64, !dbg !89
  br label %or.merge, !dbg !89

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !89
  %cond = trunc i64 %or to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !91

else:                                             ; preds = %or.merge
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %lf4 = load i64, ptr %lf, align 8, !dbg !92, !tbaa !6
  %s.ptr5 = inttoptr i64 %lf4 to ptr, !dbg !92
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !92
  %entry_checksums7 = load i64, ptr %field6, align 8, !dbg !92
  %i8 = load i64, ptr %i, align 8, !dbg !92, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_checksums7, i64 %i8), !dbg !92
  ret i64 %tget, !dbg !92
}

define i64 @lockfile_entry_source(i64 %0, i64 %1) !dbg !93 {
entry:
  %lf = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %lf, align 8, !dbg !92
  %i = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %i, align 8, !dbg !92
  %i1 = load i64, ptr %i, align 8, !dbg !92, !tbaa !6
  %lt = icmp slt i64 %i1, 0, !dbg !92
  %lt.i64 = zext i1 %lt to i64, !dbg !92
  %or.l = trunc i64 %lt.i64 to i1, !dbg !92
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !92

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !92, !tbaa !6
  %lf3 = load i64, ptr %lf, align 8, !dbg !92, !tbaa !6
  %s.ptr = inttoptr i64 %lf3 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !92
  %entry_sources = load i64, ptr %field, align 8, !dbg !92
  %call = call i64 @List.len(i64 %entry_sources), !dbg !92
  %ge = icmp sge i64 %i2, %call, !dbg !92
  %ge.i64 = zext i1 %ge to i64, !dbg !92
  br label %or.merge, !dbg !92

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !92
  %cond = trunc i64 %or to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %or.merge
  ret i64 -1, !dbg !94

else:                                             ; preds = %or.merge
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %lf4 = load i64, ptr %lf, align 8, !dbg !95, !tbaa !6
  %s.ptr5 = inttoptr i64 %lf4 to ptr, !dbg !95
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !95
  %entry_sources7 = load i64, ptr %field6, align 8, !dbg !95
  %i8 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_sources7, i64 %i8), !dbg !95
  ret i64 %tget, !dbg !95
}

define i64 @lockfile_entry_url(i64 %0, i64 %1) !dbg !96 {
entry:
  %lf = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %lf, align 8, !dbg !95
  %i = alloca i64, align 8, !dbg !95
  store i64 %1, ptr %i, align 8, !dbg !95
  %i1 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %lt = icmp slt i64 %i1, 0, !dbg !95
  %lt.i64 = zext i1 %lt to i64, !dbg !95
  %or.l = trunc i64 %lt.i64 to i1, !dbg !95
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !95

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %lf3 = load i64, ptr %lf, align 8, !dbg !95, !tbaa !6
  %s.ptr = inttoptr i64 %lf3 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !95
  %entry_urls = load i64, ptr %field, align 8, !dbg !95
  %call = call i64 @List.len(i64 %entry_urls), !dbg !95
  %ge = icmp sge i64 %i2, %call, !dbg !95
  %ge.i64 = zext i1 %ge to i64, !dbg !95
  br label %or.merge, !dbg !95

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !95
  %cond = trunc i64 %or to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !97

else:                                             ; preds = %or.merge
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %lf4 = load i64, ptr %lf, align 8, !dbg !98, !tbaa !6
  %s.ptr5 = inttoptr i64 %lf4 to ptr, !dbg !98
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 6, !dbg !98
  %entry_urls7 = load i64, ptr %field6, align 8, !dbg !98
  %i8 = load i64, ptr %i, align 8, !dbg !98, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entry_urls7, i64 %i8), !dbg !98
  ret i64 %tget, !dbg !98
}

define i64 @has_entry(i64 %0, i64 %1) !dbg !99 {
entry:
  %lf = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %lf, align 8, !dbg !98
  %name = alloca i64, align 8, !dbg !98
  store i64 %1, ptr %name, align 8, !dbg !98
  %i = alloca i64, align 8, !dbg !102
  store i64 0, ptr %i, align 8, !dbg !102, !tbaa !6
    #dbg_declare(ptr %i, !101, !DIExpression(), !103)
  br label %while.cond, !dbg !104

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !104, !tbaa !6
  %lf2 = load i64, ptr %lf, align 8, !dbg !104, !tbaa !6
  %s.ptr = inttoptr i64 %lf2 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !104
  %entries = load i64, ptr %field, align 8, !dbg !104
  %call = call i64 @List.len(i64 %entries), !dbg !104
  %lt = icmp slt i64 %i1, %call, !dbg !104
  %lt.i64 = zext i1 %lt to i64, !dbg !104
  %cond = trunc i64 %lt.i64 to i1, !dbg !104
  br i1 %cond, label %while.body, label %while.end, !dbg !104

while.body:                                       ; preds = %while.cond
  %lf3 = load i64, ptr %lf, align 8, !dbg !104, !tbaa !6
  %s.ptr4 = inttoptr i64 %lf3 to ptr, !dbg !104
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !104
  %entries6 = load i64, ptr %field5, align 8, !dbg !104
  %i7 = load i64, ptr %i, align 8, !dbg !104, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entries6, i64 %i7), !dbg !104
  %name8 = load i64, ptr %name, align 8, !dbg !104, !tbaa !6
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !104
  %cond9 = trunc i64 %streq to i1, !dbg !104
  br i1 %cond9, label %then, label %else, !dbg !104

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !105

then:                                             ; preds = %while.body
  ret i64 1, !dbg !106

else:                                             ; preds = %while.body
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !107, !tbaa !6
  %add = add i64 %i10, 1, !dbg !107
  store i64 %add, ptr %i, align 8, !dbg !107, !tbaa !6
  br label %while.cond, !dbg !107
}

declare i64 @str_eq(i64, i64)

define i64 @find_entry_index(i64 %0, i64 %1) !dbg !108 {
entry:
  %lf = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %lf, align 8, !dbg !105
  %name = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %name, align 8, !dbg !105
  %i = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i, align 8, !dbg !111, !tbaa !6
    #dbg_declare(ptr %i, !110, !DIExpression(), !112)
  br label %while.cond, !dbg !113

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !113, !tbaa !6
  %lf2 = load i64, ptr %lf, align 8, !dbg !113, !tbaa !6
  %s.ptr = inttoptr i64 %lf2 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !113
  %entries = load i64, ptr %field, align 8, !dbg !113
  %call = call i64 @List.len(i64 %entries), !dbg !113
  %lt = icmp slt i64 %i1, %call, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond, label %while.body, label %while.end, !dbg !113

while.body:                                       ; preds = %while.cond
  %lf3 = load i64, ptr %lf, align 8, !dbg !113, !tbaa !6
  %s.ptr4 = inttoptr i64 %lf3 to ptr, !dbg !113
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !113
  %entries6 = load i64, ptr %field5, align 8, !dbg !113
  %i7 = load i64, ptr %i, align 8, !dbg !113, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entries6, i64 %i7), !dbg !113
  %name8 = load i64, ptr %name, align 8, !dbg !113, !tbaa !6
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !113
  %cond9 = trunc i64 %streq to i1, !dbg !113
  br i1 %cond9, label %then, label %else, !dbg !113

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !114

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !115, !tbaa !6
  ret i64 %i10, !dbg !115

else:                                             ; preds = %while.body
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !116, !tbaa !6
  %add = add i64 %i11, 1, !dbg !116
  store i64 %add, ptr %i, align 8, !dbg !116, !tbaa !6
  br label %while.cond, !dbg !116
}

define i64 @format_lock_entry(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !117 {
entry:
  %name = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %name, align 8, !dbg !114
  %version = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %version, align 8, !dbg !114
  %checksum = alloca i64, align 8, !dbg !114
  store i64 %2, ptr %checksum, align 8, !dbg !114
  %source = alloca i64, align 8, !dbg !114
  store i64 %3, ptr %source, align 8, !dbg !114
  %source1 = load i64, ptr %source, align 8, !dbg !121, !tbaa !6
  %call = call i64 @lock_source_from_int(i64 %source1), !dbg !121
  %call2 = call i64 @lock_source_name(i64 %call), !dbg !121
  %src_name = alloca i64, align 8, !dbg !121
  store i64 %call2, ptr %src_name, align 8, !dbg !121
    #dbg_declare(ptr %src_name, !119, !DIExpression(), !122)
  %out = alloca i64, align 8, !dbg !123
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !123, !tbaa !6
    #dbg_declare(ptr %out, !120, !DIExpression(), !124)
  %out3 = load i64, ptr %out, align 8, !dbg !125, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %out3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !125
  %name4 = load i64, ptr %name, align 8, !dbg !125, !tbaa !6
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %name4), !dbg !125
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !125
  store i64 %concat6, ptr %out, align 8, !dbg !125, !tbaa !6
  %out7 = load i64, ptr %out, align 8, !dbg !126, !tbaa !6
  %concat8 = call i64 @__vela_string_concat(i64 %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !126
  %version9 = load i64, ptr %version, align 8, !dbg !126, !tbaa !6
  %concat10 = call i64 @__vela_string_concat(i64 %concat8, i64 %version9), !dbg !126
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !126
  store i64 %concat11, ptr %out, align 8, !dbg !126, !tbaa !6
  %out12 = load i64, ptr %out, align 8, !dbg !127, !tbaa !6
  %concat13 = call i64 @__vela_string_concat(i64 %out12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !127
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %call2), !dbg !127
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !127
  store i64 %concat15, ptr %out, align 8, !dbg !127, !tbaa !6
  %checksum16 = load i64, ptr %checksum, align 8, !dbg !127, !tbaa !6
  %call17 = call i64 @len(i64 %checksum16), !dbg !127
  %gt = icmp sgt i64 %call17, 0, !dbg !127
  %gt.i64 = zext i1 %gt to i64, !dbg !127
  %cond = trunc i64 %gt.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  %out18 = load i64, ptr %out, align 8, !dbg !128, !tbaa !6
  %concat19 = call i64 @__vela_string_concat(i64 %out18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !128
  %checksum20 = load i64, ptr %checksum, align 8, !dbg !128, !tbaa !6
  %concat21 = call i64 @__vela_string_concat(i64 %concat19, i64 %checksum20), !dbg !128
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !128
  store i64 %concat22, ptr %out, align 8, !dbg !128, !tbaa !6
  br label %merge, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat22, %then ], [ 0, %else ], !dbg !128
  %out23 = load i64, ptr %out, align 8, !dbg !129, !tbaa !6
  ret i64 %out23, !dbg !129
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @format_lockfile(i64 %0) !dbg !130 {
entry:
  %lf = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %lf, align 8, !dbg !129
  %out = alloca i64, align 8, !dbg !135
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !135, !tbaa !6
    #dbg_declare(ptr %out, !132, !DIExpression(), !136)
  %out1 = load i64, ptr %out, align 8, !dbg !137, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !137
  %lf2 = load i64, ptr %lf, align 8, !dbg !137, !tbaa !6
  %s.ptr = inttoptr i64 %lf2 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !137
  %schema_version = load i64, ptr %field, align 8, !dbg !137
  %istr = call i64 @__vela_i64_to_string(i64 %schema_version), !dbg !137
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !137
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !137
  store i64 %concat4, ptr %out, align 8, !dbg !137, !tbaa !6
  %lf5 = load i64, ptr %lf, align 8, !dbg !137, !tbaa !6
  %s.ptr6 = inttoptr i64 %lf5 to ptr, !dbg !137
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !137
  %vela_version = load i64, ptr %field7, align 8, !dbg !137
  %call = call i64 @len(i64 %vela_version), !dbg !137
  %gt = icmp sgt i64 %call, 0, !dbg !137
  %gt.i64 = zext i1 %gt to i64, !dbg !137
  %cond = trunc i64 %gt.i64 to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

then:                                             ; preds = %entry
  %out8 = load i64, ptr %out, align 8, !dbg !138, !tbaa !6
  %concat9 = call i64 @__vela_string_concat(i64 %out8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !138
  %lf10 = load i64, ptr %lf, align 8, !dbg !138, !tbaa !6
  %s.ptr11 = inttoptr i64 %lf10 to ptr, !dbg !138
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !138
  %vela_version13 = load i64, ptr %field12, align 8, !dbg !138
  %concat14 = call i64 @__vela_string_concat(i64 %concat9, i64 %vela_version13), !dbg !138
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !138
  store i64 %concat15, ptr %out, align 8, !dbg !138, !tbaa !6
  br label %merge, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat15, %then ], [ 0, %else ], !dbg !138
  %lf16 = load i64, ptr %lf, align 8, !dbg !138, !tbaa !6
  %s.ptr17 = inttoptr i64 %lf16 to ptr, !dbg !138
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 7, !dbg !138
  %generated_at = load i64, ptr %field18, align 8, !dbg !138
  %call19 = call i64 @len(i64 %generated_at), !dbg !138
  %gt20 = icmp sgt i64 %call19, 0, !dbg !138
  %gt.i6421 = zext i1 %gt20 to i64, !dbg !138
  %cond22 = trunc i64 %gt.i6421 to i1, !dbg !138
  br i1 %cond22, label %then23, label %else24, !dbg !138

then23:                                           ; preds = %merge
  %out26 = load i64, ptr %out, align 8, !dbg !139, !tbaa !6
  %concat27 = call i64 @__vela_string_concat(i64 %out26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !139
  %lf28 = load i64, ptr %lf, align 8, !dbg !139, !tbaa !6
  %s.ptr29 = inttoptr i64 %lf28 to ptr, !dbg !139
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 7, !dbg !139
  %generated_at31 = load i64, ptr %field30, align 8, !dbg !139
  %concat32 = call i64 @__vela_string_concat(i64 %concat27, i64 %generated_at31), !dbg !139
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !139
  store i64 %concat33, ptr %out, align 8, !dbg !139, !tbaa !6
  br label %merge25, !dbg !139

else24:                                           ; preds = %merge
  br label %merge25, !dbg !139

merge25:                                          ; preds = %else24, %then23
  %ifval34 = phi i64 [ %concat33, %then23 ], [ 0, %else24 ], !dbg !139
  %out35 = load i64, ptr %out, align 8, !dbg !140, !tbaa !6
  %concat36 = call i64 @__vela_string_concat(i64 %out35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !140
  store i64 %concat36, ptr %out, align 8, !dbg !140, !tbaa !6
  %i = alloca i64, align 8, !dbg !141
  store i64 0, ptr %i, align 8, !dbg !141, !tbaa !6
    #dbg_declare(ptr %i, !133, !DIExpression(), !142)
  br label %while.cond, !dbg !143

while.cond:                                       ; preds = %while.body, %merge25
  %i37 = load i64, ptr %i, align 8, !dbg !143, !tbaa !6
  %lf38 = load i64, ptr %lf, align 8, !dbg !143, !tbaa !6
  %s.ptr39 = inttoptr i64 %lf38 to ptr, !dbg !143
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !143
  %entries = load i64, ptr %field40, align 8, !dbg !143
  %call41 = call i64 @List.len(i64 %entries), !dbg !143
  %lt = icmp slt i64 %i37, %call41, !dbg !143
  %lt.i64 = zext i1 %lt to i64, !dbg !143
  %cond42 = trunc i64 %lt.i64 to i1, !dbg !143
  br i1 %cond42, label %while.body, label %while.end, !dbg !143

while.body:                                       ; preds = %while.cond
  %lf43 = load i64, ptr %lf, align 8, !dbg !144, !tbaa !6
  %s.ptr44 = inttoptr i64 %lf43 to ptr, !dbg !144
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !144
  %entries46 = load i64, ptr %field45, align 8, !dbg !144
  %i47 = load i64, ptr %i, align 8, !dbg !144, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %entries46, i64 %i47), !dbg !144
  %lf48 = load i64, ptr %lf, align 8, !dbg !144, !tbaa !6
  %s.ptr49 = inttoptr i64 %lf48 to ptr, !dbg !144
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 3, !dbg !144
  %entry_versions = load i64, ptr %field50, align 8, !dbg !144
  %i51 = load i64, ptr %i, align 8, !dbg !144, !tbaa !6
  %tget52 = call i64 @__typed_list_get_8(i64 %entry_versions, i64 %i51), !dbg !144
  %lf53 = load i64, ptr %lf, align 8, !dbg !144, !tbaa !6
  %s.ptr54 = inttoptr i64 %lf53 to ptr, !dbg !144
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 4, !dbg !144
  %entry_checksums = load i64, ptr %field55, align 8, !dbg !144
  %i56 = load i64, ptr %i, align 8, !dbg !144, !tbaa !6
  %tget57 = call i64 @__typed_list_get_8(i64 %entry_checksums, i64 %i56), !dbg !144
  %lf58 = load i64, ptr %lf, align 8, !dbg !144, !tbaa !6
  %s.ptr59 = inttoptr i64 %lf58 to ptr, !dbg !144
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !144
  %entry_sources = load i64, ptr %field60, align 8, !dbg !144
  %i61 = load i64, ptr %i, align 8, !dbg !144, !tbaa !6
  %tget62 = call i64 @__typed_list_get_8(i64 %entry_sources, i64 %i61), !dbg !144
  %call63 = call i64 @format_lock_entry(i64 %tget, i64 %tget52, i64 %tget57, i64 %tget62), !dbg !144
  %entry_str = alloca i64, align 8, !dbg !144
  store i64 %call63, ptr %entry_str, align 8, !dbg !144
    #dbg_declare(ptr %entry_str, !134, !DIExpression(), !145)
  %out64 = load i64, ptr %out, align 8, !dbg !146, !tbaa !6
  %concat65 = call i64 @__vela_string_concat(i64 %out64, i64 %call63), !dbg !146
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !146
  store i64 %concat66, ptr %out, align 8, !dbg !146, !tbaa !6
  %i67 = load i64, ptr %i, align 8, !dbg !147, !tbaa !6
  %add = add i64 %i67, 1, !dbg !147
  store i64 %add, ptr %i, align 8, !dbg !147, !tbaa !6
  br label %while.cond, !dbg !147

while.end:                                        ; preds = %while.cond
  %lf68 = load i64, ptr %lf, align 8, !dbg !147, !tbaa !6
  %s.ptr69 = inttoptr i64 %lf68 to ptr, !dbg !147
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 8, !dbg !147
  %checksum = load i64, ptr %field70, align 8, !dbg !147
  %call71 = call i64 @len(i64 %checksum), !dbg !147
  %gt72 = icmp sgt i64 %call71, 0, !dbg !147
  %gt.i6473 = zext i1 %gt72 to i64, !dbg !147
  %cond74 = trunc i64 %gt.i6473 to i1, !dbg !147
  br i1 %cond74, label %then75, label %else76, !dbg !147

then75:                                           ; preds = %while.end
  %out78 = load i64, ptr %out, align 8, !dbg !148, !tbaa !6
  %concat79 = call i64 @__vela_string_concat(i64 %out78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !148
  %lf80 = load i64, ptr %lf, align 8, !dbg !148, !tbaa !6
  %s.ptr81 = inttoptr i64 %lf80 to ptr, !dbg !148
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 8, !dbg !148
  %checksum83 = load i64, ptr %field82, align 8, !dbg !148
  %concat84 = call i64 @__vela_string_concat(i64 %concat79, i64 %checksum83), !dbg !148
  %concat85 = call i64 @__vela_string_concat(i64 %concat84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !148
  store i64 %concat85, ptr %out, align 8, !dbg !148, !tbaa !6
  br label %merge77, !dbg !148

else76:                                           ; preds = %while.end
  br label %merge77, !dbg !148

merge77:                                          ; preds = %else76, %then75
  %ifval86 = phi i64 [ %concat85, %then75 ], [ 0, %else76 ], !dbg !148
  %out87 = load i64, ptr %out, align 8, !dbg !149, !tbaa !6
  ret i64 %out87, !dbg !149
}

declare i64 @__vela_i64_to_string(i64)

define i64 @format_lock_diff(i64 %0) !dbg !150 {
entry:
  %diff = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %diff, align 8, !dbg !149
  %out = alloca i64, align 8, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !154, !tbaa !6
    #dbg_declare(ptr %out, !152, !DIExpression(), !155)
  %i = alloca i64, align 8, !dbg !156
  store i64 0, ptr %i, align 8, !dbg !156, !tbaa !6
    #dbg_declare(ptr %i, !153, !DIExpression(), !157)
  br label %while.cond, !dbg !158

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !158, !tbaa !6
  %diff2 = load i64, ptr %diff, align 8, !dbg !158, !tbaa !6
  %s.ptr = inttoptr i64 %diff2 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !158
  %added = load i64, ptr %field, align 8, !dbg !158
  %call = call i64 @List.len(i64 %added), !dbg !158
  %lt = icmp slt i64 %i1, %call, !dbg !158
  %lt.i64 = zext i1 %lt to i64, !dbg !158
  %cond = trunc i64 %lt.i64 to i1, !dbg !158
  br i1 %cond, label %while.body, label %while.end, !dbg !158

while.body:                                       ; preds = %while.cond
  %out3 = load i64, ptr %out, align 8, !dbg !159, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %out3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !159
  %diff4 = load i64, ptr %diff, align 8, !dbg !159, !tbaa !6
  %s.ptr5 = inttoptr i64 %diff4 to ptr, !dbg !159
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !159
  %added7 = load i64, ptr %field6, align 8, !dbg !159
  %i8 = load i64, ptr %i, align 8, !dbg !159, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %added7, i64 %i8), !dbg !159
  %istr = call i64 @__vela_i64_to_string(i64 %tget), !dbg !159
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !159
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !159
  store i64 %concat10, ptr %out, align 8, !dbg !159, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !160, !tbaa !6
  %add = add i64 %i11, 1, !dbg !160
  store i64 %add, ptr %i, align 8, !dbg !160, !tbaa !6
  br label %while.cond, !dbg !160

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !161, !tbaa !6
  br label %while.cond12, !dbg !162

while.cond12:                                     ; preds = %while.body13, %while.end
  %i15 = load i64, ptr %i, align 8, !dbg !162, !tbaa !6
  %diff16 = load i64, ptr %diff, align 8, !dbg !162, !tbaa !6
  %s.ptr17 = inttoptr i64 %diff16 to ptr, !dbg !162
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !162
  %removed = load i64, ptr %field18, align 8, !dbg !162
  %call19 = call i64 @List.len(i64 %removed), !dbg !162
  %lt20 = icmp slt i64 %i15, %call19, !dbg !162
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !162
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !162
  br i1 %cond22, label %while.body13, label %while.end14, !dbg !162

while.body13:                                     ; preds = %while.cond12
  %out23 = load i64, ptr %out, align 8, !dbg !163, !tbaa !6
  %concat24 = call i64 @__vela_string_concat(i64 %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !163
  %diff25 = load i64, ptr %diff, align 8, !dbg !163, !tbaa !6
  %s.ptr26 = inttoptr i64 %diff25 to ptr, !dbg !163
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !163
  %removed28 = load i64, ptr %field27, align 8, !dbg !163
  %i29 = load i64, ptr %i, align 8, !dbg !163, !tbaa !6
  %tget30 = call i64 @__typed_list_get_8(i64 %removed28, i64 %i29), !dbg !163
  %istr31 = call i64 @__vela_i64_to_string(i64 %tget30), !dbg !163
  %concat32 = call i64 @__vela_string_concat(i64 %concat24, i64 %istr31), !dbg !163
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !163
  store i64 %concat33, ptr %out, align 8, !dbg !163, !tbaa !6
  %i34 = load i64, ptr %i, align 8, !dbg !164, !tbaa !6
  %add35 = add i64 %i34, 1, !dbg !164
  store i64 %add35, ptr %i, align 8, !dbg !164, !tbaa !6
  br label %while.cond12, !dbg !164

while.end14:                                      ; preds = %while.cond12
  store i64 0, ptr %i, align 8, !dbg !165, !tbaa !6
  br label %while.cond36, !dbg !166

while.cond36:                                     ; preds = %merge, %while.end14
  %i39 = load i64, ptr %i, align 8, !dbg !166, !tbaa !6
  %diff40 = load i64, ptr %diff, align 8, !dbg !166, !tbaa !6
  %s.ptr41 = inttoptr i64 %diff40 to ptr, !dbg !166
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !166
  %updated = load i64, ptr %field42, align 8, !dbg !166
  %call43 = call i64 @List.len(i64 %updated), !dbg !166
  %lt44 = icmp slt i64 %i39, %call43, !dbg !166
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !166
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !166
  br i1 %cond46, label %while.body37, label %while.end38, !dbg !166

while.body37:                                     ; preds = %while.cond36
  %i47 = load i64, ptr %i, align 8, !dbg !166, !tbaa !6
  %diff48 = load i64, ptr %diff, align 8, !dbg !166, !tbaa !6
  %s.ptr49 = inttoptr i64 %diff48 to ptr, !dbg !166
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 3, !dbg !166
  %old_versions = load i64, ptr %field50, align 8, !dbg !166
  %call51 = call i64 @List.len(i64 %old_versions), !dbg !166
  %lt52 = icmp slt i64 %i47, %call51, !dbg !166
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !166
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !166
  br i1 %cond54, label %then, label %else, !dbg !166

while.end38:                                      ; preds = %while.cond36
  %out98 = load i64, ptr %out, align 8, !dbg !167, !tbaa !6
  %call99 = call i64 @len(i64 %out98), !dbg !167
  %eq = icmp eq i64 %call99, 0, !dbg !167
  %eq.i64 = zext i1 %eq to i64, !dbg !167
  %cond100 = trunc i64 %eq.i64 to i1, !dbg !167
  br i1 %cond100, label %then101, label %else102, !dbg !167

then:                                             ; preds = %while.body37
  %i55 = load i64, ptr %i, align 8, !dbg !166, !tbaa !6
  %diff56 = load i64, ptr %diff, align 8, !dbg !166, !tbaa !6
  %s.ptr57 = inttoptr i64 %diff56 to ptr, !dbg !166
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 4, !dbg !166
  %new_versions = load i64, ptr %field58, align 8, !dbg !166
  %call59 = call i64 @List.len(i64 %new_versions), !dbg !166
  %lt60 = icmp slt i64 %i55, %call59, !dbg !166
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !166
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !166
  br i1 %cond62, label %then63, label %else64, !dbg !166

else:                                             ; preds = %while.body37
  br label %merge, !dbg !168

merge:                                            ; preds = %else, %merge65
  %ifval95 = phi i64 [ %ifval, %merge65 ], [ 0, %else ], !dbg !168
  %i96 = load i64, ptr %i, align 8, !dbg !167, !tbaa !6
  %add97 = add i64 %i96, 1, !dbg !167
  store i64 %add97, ptr %i, align 8, !dbg !167, !tbaa !6
  br label %while.cond36, !dbg !167

then63:                                           ; preds = %then
  %out66 = load i64, ptr %out, align 8, !dbg !168, !tbaa !6
  %concat67 = call i64 @__vela_string_concat(i64 %out66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !168
  %diff68 = load i64, ptr %diff, align 8, !dbg !168, !tbaa !6
  %s.ptr69 = inttoptr i64 %diff68 to ptr, !dbg !168
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 2, !dbg !168
  %updated71 = load i64, ptr %field70, align 8, !dbg !168
  %i72 = load i64, ptr %i, align 8, !dbg !168, !tbaa !6
  %tget73 = call i64 @__typed_list_get_8(i64 %updated71, i64 %i72), !dbg !168
  %istr74 = call i64 @__vela_i64_to_string(i64 %tget73), !dbg !168
  %concat75 = call i64 @__vela_string_concat(i64 %concat67, i64 %istr74), !dbg !168
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !168
  %diff77 = load i64, ptr %diff, align 8, !dbg !168, !tbaa !6
  %s.ptr78 = inttoptr i64 %diff77 to ptr, !dbg !168
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 3, !dbg !168
  %old_versions80 = load i64, ptr %field79, align 8, !dbg !168
  %i81 = load i64, ptr %i, align 8, !dbg !168, !tbaa !6
  %tget82 = call i64 @__typed_list_get_8(i64 %old_versions80, i64 %i81), !dbg !168
  %istr83 = call i64 @__vela_i64_to_string(i64 %tget82), !dbg !168
  %concat84 = call i64 @__vela_string_concat(i64 %concat76, i64 %istr83), !dbg !168
  %concat85 = call i64 @__vela_string_concat(i64 %concat84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !168
  %diff86 = load i64, ptr %diff, align 8, !dbg !168, !tbaa !6
  %s.ptr87 = inttoptr i64 %diff86 to ptr, !dbg !168
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 4, !dbg !168
  %new_versions89 = load i64, ptr %field88, align 8, !dbg !168
  %i90 = load i64, ptr %i, align 8, !dbg !168, !tbaa !6
  %tget91 = call i64 @__typed_list_get_8(i64 %new_versions89, i64 %i90), !dbg !168
  %istr92 = call i64 @__vela_i64_to_string(i64 %tget91), !dbg !168
  %concat93 = call i64 @__vela_string_concat(i64 %concat85, i64 %istr92), !dbg !168
  %concat94 = call i64 @__vela_string_concat(i64 %concat93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !168
  store i64 %concat94, ptr %out, align 8, !dbg !168, !tbaa !6
  br label %merge65, !dbg !168

else64:                                           ; preds = %then
  br label %merge65, !dbg !168

merge65:                                          ; preds = %else64, %then63
  %ifval = phi i64 [ %concat94, %then63 ], [ 0, %else64 ], !dbg !168
  br label %merge, !dbg !168

then101:                                          ; preds = %while.end38
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !169

else102:                                          ; preds = %while.end38
  br label %merge103, !dbg !169

merge103:                                         ; preds = %else102
  %out104 = load i64, ptr %out, align 8, !dbg !170, !tbaa !6
  ret i64 %out104, !dbg !170
}

define i64 @diff_summary(i64 %0) !dbg !171 {
entry:
  %diff = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %diff, align 8, !dbg !170
  %diff1 = load i64, ptr %diff, align 8, !dbg !172, !tbaa !6
  %s.ptr = inttoptr i64 %diff1 to ptr, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !172
  %added = load i64, ptr %field, align 8, !dbg !172
  %call = call i64 @List.len(i64 %added), !dbg !172
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !172
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !172
  %diff2 = load i64, ptr %diff, align 8, !dbg !172, !tbaa !6
  %s.ptr3 = inttoptr i64 %diff2 to ptr, !dbg !172
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !172
  %removed = load i64, ptr %field4, align 8, !dbg !172
  %call5 = call i64 @List.len(i64 %removed), !dbg !172
  %istr6 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !172
  %concat7 = call i64 @__vela_string_concat(i64 %concat, i64 %istr6), !dbg !172
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !172
  %diff9 = load i64, ptr %diff, align 8, !dbg !172, !tbaa !6
  %s.ptr10 = inttoptr i64 %diff9 to ptr, !dbg !172
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !172
  %updated = load i64, ptr %field11, align 8, !dbg !172
  %call12 = call i64 @List.len(i64 %updated), !dbg !172
  %istr13 = call i64 @__vela_i64_to_string(i64 %call12), !dbg !172
  %concat14 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr13), !dbg !172
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !172
  ret i64 %concat15, !dbg !172
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/lockfile.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_lock_entry", linkageName: "new_lock_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 54, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "new_lockfile", linkageName: "new_lockfile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 66, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "new_lock_diff", linkageName: "new_lock_diff", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 80, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "lock_source_name", linkageName: "lock_source_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 92, column: 44, scope: !14)
!16 = !DILocation(line: 93, column: 39, scope: !14)
!17 = !DILocation(line: 94, column: 41, scope: !14)
!18 = !DILocation(line: 95, column: 44, scope: !14)
!19 = !DILocation(line: 96, column: 5, scope: !14)
!20 = distinct !DISubprogram(name: "lock_source_from_int", linkageName: "lock_source_from_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 100, column: 17, scope: !20)
!22 = !DILocation(line: 101, column: 17, scope: !20)
!23 = !DILocation(line: 102, column: 17, scope: !20)
!24 = !DILocation(line: 103, column: 5, scope: !20)
!25 = distinct !DISubprogram(name: "is_hex_char", linkageName: "is_hex_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 110, column: 22, scope: !25)
!27 = !DILocation(line: 113, column: 23, scope: !25)
!28 = !DILocation(line: 116, column: 22, scope: !25)
!29 = !DILocation(line: 118, column: 5, scope: !25)
!30 = distinct !DISubprogram(name: "is_checksum_valid", linkageName: "is_checksum_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "i", scope: !30, file: !1, line: 124, type: !33)
!33 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!34 = !DILocation(line: 122, column: 30, scope: !30)
!35 = !DILocation(line: 124, column: 9, scope: !30)
!36 = !DILocation(line: 124, scope: !30)
!37 = !DILocation(line: 125, column: 9, scope: !30)
!38 = !DILocation(line: 129, column: 9, scope: !30)
!39 = !DILocation(line: 131, column: 5, scope: !30)
!40 = !DILocation(line: 126, column: 47, scope: !30)
!41 = !DILocation(line: 127, column: 15, scope: !30)
!42 = distinct !DISubprogram(name: "validate_lock_entry", linkageName: "validate_lock_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 135, column: 32, scope: !42)
!44 = !DILocation(line: 136, column: 35, scope: !42)
!45 = !DILocation(line: 139, column: 13, scope: !42)
!46 = !DILocation(line: 142, column: 5, scope: !42)
!47 = distinct !DISubprogram(name: "validate_lockfile", linkageName: "validate_lockfile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51}
!49 = !DILocalVariable(name: "n", scope: !47, file: !1, line: 150, type: !33)
!50 = !DILocalVariable(name: "i", scope: !47, file: !1, line: 168, type: !33)
!51 = !DILocalVariable(name: "j", scope: !47, file: !1, line: 178, type: !33)
!52 = !DILocation(line: 148, column: 9, scope: !47)
!53 = !DILocation(line: 150, column: 5, scope: !47)
!54 = !DILocation(line: 150, scope: !47)
!55 = !DILocation(line: 153, column: 9, scope: !47)
!56 = !DILocation(line: 157, column: 9, scope: !47)
!57 = !DILocation(line: 161, column: 9, scope: !47)
!58 = !DILocation(line: 165, column: 9, scope: !47)
!59 = !DILocation(line: 168, column: 5, scope: !47)
!60 = !DILocation(line: 168, scope: !47)
!61 = !DILocation(line: 169, column: 5, scope: !47)
!62 = !DILocation(line: 187, column: 5, scope: !47)
!63 = !DILocation(line: 170, column: 39, scope: !47)
!64 = !DILocation(line: 171, column: 46, scope: !47)
!65 = !DILocation(line: 173, column: 63, scope: !47)
!66 = !DILocation(line: 175, column: 38, scope: !47)
!67 = !DILocation(line: 176, column: 38, scope: !47)
!68 = !DILocation(line: 178, column: 9, scope: !47)
!69 = !DILocation(line: 178, scope: !47)
!70 = !DILocation(line: 179, column: 9, scope: !47)
!71 = !DILocation(line: 185, column: 11, scope: !47)
!72 = !DILocation(line: 181, column: 17, scope: !47)
!73 = !DILocation(line: 183, column: 15, scope: !47)
!74 = distinct !DISubprogram(name: "entry_count", linkageName: "entry_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 193, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "lockfile_schema_version", linkageName: "lockfile_schema_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 196, column: 53, scope: !76)
!78 = distinct !DISubprogram(name: "lockfile_vela_version", linkageName: "lockfile_vela_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 197, column: 54, scope: !78)
!80 = distinct !DISubprogram(name: "lockfile_generated_at", linkageName: "lockfile_generated_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 198, column: 54, scope: !80)
!82 = distinct !DISubprogram(name: "lockfile_checksum_hash", linkageName: "lockfile_checksum_hash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 199, column: 55, scope: !82)
!84 = distinct !DISubprogram(name: "lockfile_entry_name", linkageName: "lockfile_entry_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 202, column: 41, scope: !84)
!86 = !DILocation(line: 203, column: 5, scope: !84)
!87 = distinct !DISubprogram(name: "lockfile_entry_version", linkageName: "lockfile_entry_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 207, column: 48, scope: !87)
!89 = !DILocation(line: 208, column: 5, scope: !87)
!90 = distinct !DISubprogram(name: "lockfile_entry_checksum", linkageName: "lockfile_entry_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 212, column: 49, scope: !90)
!92 = !DILocation(line: 213, column: 5, scope: !90)
!93 = distinct !DISubprogram(name: "lockfile_entry_source", linkageName: "lockfile_entry_source", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 217, column: 47, scope: !93)
!95 = !DILocation(line: 218, column: 5, scope: !93)
!96 = distinct !DISubprogram(name: "lockfile_entry_url", linkageName: "lockfile_entry_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 222, column: 44, scope: !96)
!98 = !DILocation(line: 223, column: 5, scope: !96)
!99 = distinct !DISubprogram(name: "has_entry", linkageName: "has_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101}
!101 = !DILocalVariable(name: "i", scope: !99, file: !1, line: 227, type: !33)
!102 = !DILocation(line: 227, column: 5, scope: !99)
!103 = !DILocation(line: 227, scope: !99)
!104 = !DILocation(line: 228, column: 5, scope: !99)
!105 = !DILocation(line: 232, column: 5, scope: !99)
!106 = !DILocation(line: 229, column: 36, scope: !99)
!107 = !DILocation(line: 230, column: 11, scope: !99)
!108 = distinct !DISubprogram(name: "find_entry_index", linkageName: "find_entry_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110}
!110 = !DILocalVariable(name: "i", scope: !108, file: !1, line: 236, type: !33)
!111 = !DILocation(line: 236, column: 5, scope: !108)
!112 = !DILocation(line: 236, scope: !108)
!113 = !DILocation(line: 237, column: 5, scope: !108)
!114 = !DILocation(line: 241, column: 5, scope: !108)
!115 = !DILocation(line: 238, column: 36, scope: !108)
!116 = !DILocation(line: 239, column: 11, scope: !108)
!117 = distinct !DISubprogram(name: "format_lock_entry", linkageName: "format_lock_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120}
!119 = !DILocalVariable(name: "src_name", scope: !117, file: !1, line: 247, type: !33)
!120 = !DILocalVariable(name: "out", scope: !117, file: !1, line: 248, type: !33)
!121 = !DILocation(line: 247, column: 5, scope: !117)
!122 = !DILocation(line: 247, scope: !117)
!123 = !DILocation(line: 248, column: 5, scope: !117)
!124 = !DILocation(line: 248, scope: !117)
!125 = !DILocation(line: 249, column: 9, scope: !117)
!126 = !DILocation(line: 250, column: 9, scope: !117)
!127 = !DILocation(line: 251, column: 9, scope: !117)
!128 = !DILocation(line: 253, column: 13, scope: !117)
!129 = !DILocation(line: 255, column: 5, scope: !117)
!130 = distinct !DISubprogram(name: "format_lockfile", linkageName: "format_lockfile", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134}
!132 = !DILocalVariable(name: "out", scope: !130, file: !1, line: 259, type: !33)
!133 = !DILocalVariable(name: "i", scope: !130, file: !1, line: 268, type: !33)
!134 = !DILocalVariable(name: "entry_str", scope: !130, file: !1, line: 270, type: !33)
!135 = !DILocation(line: 259, column: 5, scope: !130)
!136 = !DILocation(line: 259, scope: !130)
!137 = !DILocation(line: 260, column: 9, scope: !130)
!138 = !DILocation(line: 262, column: 13, scope: !130)
!139 = !DILocation(line: 265, column: 13, scope: !130)
!140 = !DILocation(line: 267, column: 9, scope: !130)
!141 = !DILocation(line: 268, column: 5, scope: !130)
!142 = !DILocation(line: 268, scope: !130)
!143 = !DILocation(line: 269, column: 5, scope: !130)
!144 = !DILocation(line: 270, column: 9, scope: !130)
!145 = !DILocation(line: 270, scope: !130)
!146 = !DILocation(line: 271, column: 13, scope: !130)
!147 = !DILocation(line: 272, column: 11, scope: !130)
!148 = !DILocation(line: 275, column: 13, scope: !130)
!149 = !DILocation(line: 277, column: 5, scope: !130)
!150 = distinct !DISubprogram(name: "format_lock_diff", linkageName: "format_lock_diff", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152, !153}
!152 = !DILocalVariable(name: "out", scope: !150, file: !1, line: 281, type: !33)
!153 = !DILocalVariable(name: "i", scope: !150, file: !1, line: 282, type: !33)
!154 = !DILocation(line: 281, column: 5, scope: !150)
!155 = !DILocation(line: 281, scope: !150)
!156 = !DILocation(line: 282, column: 5, scope: !150)
!157 = !DILocation(line: 282, scope: !150)
!158 = !DILocation(line: 283, column: 5, scope: !150)
!159 = !DILocation(line: 284, column: 13, scope: !150)
!160 = !DILocation(line: 285, column: 11, scope: !150)
!161 = !DILocation(line: 287, column: 7, scope: !150)
!162 = !DILocation(line: 288, column: 5, scope: !150)
!163 = !DILocation(line: 289, column: 13, scope: !150)
!164 = !DILocation(line: 290, column: 11, scope: !150)
!165 = !DILocation(line: 292, column: 7, scope: !150)
!166 = !DILocation(line: 293, column: 5, scope: !150)
!167 = !DILocation(line: 299, column: 11, scope: !150)
!168 = !DILocation(line: 296, column: 21, scope: !150)
!169 = !DILocation(line: 301, column: 25, scope: !150)
!170 = !DILocation(line: 302, column: 5, scope: !150)
!171 = distinct !DISubprogram(name: "diff_summary", linkageName: "diff_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!172 = !DILocation(line: 306, column: 5, scope: !171)
