; ModuleID = 'bootstrap/stage2/src/tools/mod/manifest_parse.vl'
source_filename = "bootstrap/stage2/src/tools/mod/manifest_parse.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"dev.\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"build.\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"version\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"path\00" }>
@.vstr.14 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c".version\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".path\00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"features.\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"package.name\00" }>
@.vstr.22 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"project.name\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"package.module_path\00" }>
@.vstr.25 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"project.module_path\00" }>
@.vstr.26 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"package.version\00" }>
@.vstr.27 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"project.version\00" }>
@.vstr.28 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"package.description\00" }>
@.vstr.29 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"project.description\00" }>
@.vstr.30 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"package.license\00" }>
@.vstr.31 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"project.license\00" }>
@.vstr.32 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"package.vela_version\00" }>
@.vstr.33 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"project.vela_version\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"package.edition\00" }>
@.vstr.36 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"project.edition\00" }>
@.vstr.37 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"build.target\00" }>
@.vstr.38 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"registry.url\00" }>
@.vstr.39 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"dependencies.\00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"deps.dev.\00" }>
@.vstr.41 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"deps.build.\00" }>
@.vstr.42 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"dev-dependencies.\00" }>
@.vstr.43 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"build-dependencies.\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"deps.\00" }>
@.vstr.45 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"could not read manifest: \00" }>
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_string_concat(i64, i64)

declare i64 @toml_parse_into(i64, i64, i64)

declare i64 @toml_doc_get_string(i64, i64)

declare i64 @toml_doc_keys(i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @fs_read_contents(i64)

declare i64 @fs_read_error_code(i64)

define i64 @ManifestParseResult.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @ManifestParseResult.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_error_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_line = load i64, ptr %f.ptr, align 8
  ret i64 %error_line
}

define i64 @ManifestParseResult.__field_set_error_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_error_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_col = load i64, ptr %f.ptr, align 8
  ret i64 %error_col
}

define i64 @ManifestParseResult.__field_set_error_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_error_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %error_msg = load i64, ptr %f.ptr, align 8
  ret i64 %error_msg
}

define i64 @ManifestParseResult.__field_set_error_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_module_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %module_path = load i64, ptr %f.ptr, align 8
  ret i64 %module_path
}

define i64 @ManifestParseResult.__field_set_module_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @ManifestParseResult.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @ManifestParseResult.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_license(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %license = load i64, ptr %f.ptr, align 8
  ret i64 %license
}

define i64 @ManifestParseResult.__field_set_license(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_vela_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %vela_version = load i64, ptr %f.ptr, align 8
  ret i64 %vela_version
}

define i64 @ManifestParseResult.__field_set_vela_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_build_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %build_target = load i64, ptr %f.ptr, align 8
  ret i64 %build_target
}

define i64 @ManifestParseResult.__field_set_build_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_authors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %authors = load i64, ptr %f.ptr, align 8
  ret i64 %authors
}

define i64 @ManifestParseResult.__field_set_authors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_dep_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %dep_names = load i64, ptr %f.ptr, align 8
  ret i64 %dep_names
}

define i64 @ManifestParseResult.__field_set_dep_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_dep_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %dep_versions = load i64, ptr %f.ptr, align 8
  ret i64 %dep_versions
}

define i64 @ManifestParseResult.__field_set_dep_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_dep_kinds(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %dep_kinds = load i64, ptr %f.ptr, align 8
  ret i64 %dep_kinds
}

define i64 @ManifestParseResult.__field_set_dep_kinds(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_dep_paths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  %dep_paths = load i64, ptr %f.ptr, align 8
  ret i64 %dep_paths
}

define i64 @ManifestParseResult.__field_set_dep_paths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_features(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  %features = load i64, ptr %f.ptr, align 8
  ret i64 %features
}

define i64 @ManifestParseResult.__field_set_features(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_default_features(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16
  %default_features = load i64, ptr %f.ptr, align 8
  ret i64 %default_features
}

define i64 @ManifestParseResult.__field_set_default_features(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestParseResult.__field_get_registry_url(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17
  %registry_url = load i64, ptr %f.ptr, align 8
  ret i64 %registry_url
}

define i64 @ManifestParseResult.__field_set_registry_url(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @empty_result() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 0, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !5
  store i64 %call, ptr %field10, align 8, !dbg !5
  %call11 = call i64 @List.new(), !dbg !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !5
  store i64 %call11, ptr %field12, align 8, !dbg !5
  %call13 = call i64 @List.new(), !dbg !5
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !5
  store i64 %call13, ptr %field14, align 8, !dbg !5
  %call15 = call i64 @List.new(), !dbg !5
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !5
  store i64 %call15, ptr %field16, align 8, !dbg !5
  %call17 = call i64 @List.new(), !dbg !5
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !5
  store i64 %call17, ptr %field18, align 8, !dbg !5
  %call19 = call i64 @List.new(), !dbg !5
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !5
  store i64 %call19, ptr %field20, align 8, !dbg !5
  %call21 = call i64 @List.new(), !dbg !5
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !5
  store i64 %call21, ptr %field22, align 8, !dbg !5
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field23, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal i64 @mp_concat(i64 %0, i64 %1) !dbg !6 {
entry:
  %a = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %a, align 8, !dbg !5
  %b = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %b, align 8, !dbg !5
  %a1 = load i64, ptr %a, align 8, !dbg !7, !tbaa !8
  %b2 = load i64, ptr %b, align 8, !dbg !7, !tbaa !8
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !7
  ret i64 %call, !dbg !7
}

define internal i64 @opt_string(i64 %0, i64 %1) !dbg !12 {
entry:
  %doc = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %doc, align 8, !dbg !7
  %key = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %key, align 8, !dbg !7
  %doc1 = load i64, ptr %doc, align 8, !dbg !7, !tbaa !8
  %key2 = load i64, ptr %key, align 8, !dbg !7, !tbaa !8
  %call = call i64 @toml_doc_get_string(i64 %doc1, i64 %key2), !dbg !7
  %match.res = alloca i64, align 8, !dbg !7
  store i64 0, ptr %match.res, align 8, !dbg !7
  %tag = and i64 %call, 255, !dbg !7
  %tag.val = call i64 @Option.Some(), !dbg !7
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !7
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !7

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val, !dbg !13

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !7
  ret i64 %payload, !dbg !14

match.next:                                       ; preds = %entry
  %tag.val4 = call i64 @Option.None(), !dbg !14
  %match.cmp5 = icmp eq i64 %tag, %tag.val4, !dbg !14
  br i1 %match.cmp5, label %match.arm3, label %match.end, !dbg !14

match.arm3:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !13
}

declare i64 @Option.Some()

declare i64 @Option.None()

define internal i64 @first_string(i64 %0, i64 %1, i64 %2) !dbg !15 {
entry:
  %doc = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %doc, align 8, !dbg !13
  %k1 = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %k1, align 8, !dbg !13
  %k2 = alloca i64, align 8, !dbg !13
  store i64 %2, ptr %k2, align 8, !dbg !13
  %doc1 = load i64, ptr %doc, align 8, !dbg !19, !tbaa !8
  %k12 = load i64, ptr %k1, align 8, !dbg !19, !tbaa !8
  %call = call i64 @opt_string(i64 %doc1, i64 %k12), !dbg !19
  %a = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %a, align 8, !dbg !19
    #dbg_declare(ptr %a, !17, !DIExpression(), !20)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !19
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !19
  %strne = zext i1 %strne.cmp to i64, !dbg !19
  %cond = trunc i64 %strne to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 %call, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %doc3 = load i64, ptr %doc, align 8, !dbg !22, !tbaa !8
  %k24 = load i64, ptr %k2, align 8, !dbg !22, !tbaa !8
  %call5 = call i64 @opt_string(i64 %doc3, i64 %k24), !dbg !22
  ret i64 %call5, !dbg !22
}

declare i64 @str_eq(i64, i64)

define internal i64 @starts_with(i64 %0, i64 %1) !dbg !23 {
entry:
  %s = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %s, align 8, !dbg !22
  %prefix = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %prefix, align 8, !dbg !22
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !27, !tbaa !8
  %call = call i64 @len(i64 %prefix1), !dbg !27
  %pl = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %pl, align 8, !dbg !27
    #dbg_declare(ptr %pl, !25, !DIExpression(), !28)
  %s2 = load i64, ptr %s, align 8, !dbg !27, !tbaa !8
  %call3 = call i64 @len(i64 %s2), !dbg !27
  %lt = icmp slt i64 %call3, %call, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %cond = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i64 0, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !30
  store i64 0, ptr %i, align 8, !dbg !30, !tbaa !8
    #dbg_declare(ptr %i, !26, !DIExpression(), !31)
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %merge16, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !32, !tbaa !8
  %lt5 = icmp slt i64 %i4, %call, !dbg !32
  %lt.i646 = zext i1 %lt5 to i64, !dbg !32
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !32
  br i1 %cond7, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %s8 = load i64, ptr %s, align 8, !dbg !32, !tbaa !8
  %i9 = load i64, ptr %i, align 8, !dbg !32, !tbaa !8
  %chr = call i64 @byte_at(i64 %s8, i64 %i9), !dbg !32
  %prefix10 = load i64, ptr %prefix, align 8, !dbg !32, !tbaa !8
  %i11 = load i64, ptr %i, align 8, !dbg !32, !tbaa !8
  %chr12 = call i64 @byte_at(i64 %prefix10, i64 %i11), !dbg !32
  %ne = icmp ne i64 %chr, %chr12, !dbg !32
  %ne.i64 = zext i1 %ne to i64, !dbg !32
  %cond13 = trunc i64 %ne.i64 to i1, !dbg !32
  br i1 %cond13, label %then14, label %else15, !dbg !32

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !33

then14:                                           ; preds = %while.body
  ret i64 0, !dbg !34

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !34

merge16:                                          ; preds = %else15
  %i17 = load i64, ptr %i, align 8, !dbg !35, !tbaa !8
  %add = add i64 %i17, 1, !dbg !35
  store i64 %add, ptr %i, align 8, !dbg !35, !tbaa !8
  br label %while.cond, !dbg !35
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @index_of_dot(i64 %0, i64 %1) !dbg !36 {
entry:
  %s = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %s, align 8, !dbg !33
  %from = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %from, align 8, !dbg !33
  %i = alloca i64, align 8, !dbg !39
  %from1 = load i64, ptr %from, align 8, !dbg !39, !tbaa !8
  store i64 %from1, ptr %i, align 8, !dbg !39, !tbaa !8
    #dbg_declare(ptr %i, !38, !DIExpression(), !40)
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !41, !tbaa !8
  %s3 = load i64, ptr %s, align 8, !dbg !41, !tbaa !8
  %call = call i64 @len(i64 %s3), !dbg !41
  %lt = icmp slt i64 %i2, %call, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !41, !tbaa !8
  %i5 = load i64, ptr %i, align 8, !dbg !41, !tbaa !8
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !41
  %eq = icmp eq i64 %chr, 46, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond6, label %then, label %else, !dbg !41

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !42

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !43, !tbaa !8
  ret i64 %i7, !dbg !43

else:                                             ; preds = %while.body
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !44, !tbaa !8
  %add = add i64 %i8, 1, !dbg !44
  store i64 %add, ptr %i, align 8, !dbg !44, !tbaa !8
  br label %while.cond, !dbg !44
}

define internal i64 @dep_index(i64 %0, i64 %1) !dbg !45 {
entry:
  %r = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %r, align 8, !dbg !42
  %name = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %name, align 8, !dbg !42
  %r1 = load i64, ptr %r, align 8, !dbg !49, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !49
  %dep_names = load i64, ptr %field, align 8, !dbg !49
  %xs = alloca i64, align 8, !dbg !49
  store i64 %dep_names, ptr %xs, align 8, !dbg !49
    #dbg_declare(ptr %xs, !47, !DIExpression(), !50)
  %i = alloca i64, align 8, !dbg !51
  store i64 0, ptr %i, align 8, !dbg !51, !tbaa !8
    #dbg_declare(ptr %i, !48, !DIExpression(), !52)
  br label %while.cond, !dbg !53

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !53, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %dep_names), !dbg !53
  %lt = icmp slt i64 %i2, %tlen, !dbg !53
  %lt.i64 = zext i1 %lt to i64, !dbg !53
  %cond = trunc i64 %lt.i64 to i1, !dbg !53
  br i1 %cond, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !53, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %dep_names, i64 %i3), !dbg !53
  %name4 = load i64, ptr %name, align 8, !dbg !53, !tbaa !8
  %streq = call i64 @str_eq(i64 %tget, i64 %name4), !dbg !53
  %cond5 = trunc i64 %streq to i1, !dbg !53
  br i1 %cond5, label %then, label %else, !dbg !53

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !54

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !55, !tbaa !8
  ret i64 %i6, !dbg !55

else:                                             ; preds = %while.body
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !56, !tbaa !8
  %add = add i64 %i7, 1, !dbg !56
  store i64 %add, ptr %i, align 8, !dbg !56, !tbaa !8
  br label %while.cond, !dbg !56
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @collect_section(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !57 {
entry:
  %doc = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %doc, align 8, !dbg !54
  %r = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %r, align 8, !dbg !54
  %prefix = alloca i64, align 8, !dbg !54
  store i64 %2, ptr %prefix, align 8, !dbg !54
  %kind = alloca i64, align 8, !dbg !54
  store i64 %3, ptr %kind, align 8, !dbg !54
  %doc1 = load i64, ptr %doc, align 8, !dbg !54, !tbaa !8
  %r2 = load i64, ptr %r, align 8, !dbg !54, !tbaa !8
  %prefix3 = load i64, ptr %prefix, align 8, !dbg !54, !tbaa !8
  %kind4 = load i64, ptr %kind, align 8, !dbg !54, !tbaa !8
  %call = call i64 @collect_section_filtered(i64 %doc1, i64 %r2, i64 %prefix3, i64 %kind4, i64 0), !dbg !54
  ret i64 %call, !dbg !54
}

define internal i64 @collect_section_filtered(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !58 {
entry:
  %doc = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %doc, align 8, !dbg !54
  %r = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %r, align 8, !dbg !54
  %prefix = alloca i64, align 8, !dbg !54
  store i64 %2, ptr %prefix, align 8, !dbg !54
  %kind = alloca i64, align 8, !dbg !54
  store i64 %3, ptr %kind, align 8, !dbg !54
  %skip_dev_build = alloca i64, align 8, !dbg !54
  store i64 %4, ptr %skip_dev_build, align 8, !dbg !54
  %doc1 = load i64, ptr %doc, align 8, !dbg !75, !tbaa !8
  %call = call i64 @toml_doc_keys(i64 %doc1), !dbg !75
  %all_keys = alloca i64, align 8, !dbg !75
  store i64 %call, ptr %all_keys, align 8, !dbg !75
    #dbg_declare(ptr %all_keys, !60, !DIExpression(), !76)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !77, !tbaa !8
  %call3 = call i64 @len(i64 %prefix2), !dbg !77
  %pl = alloca i64, align 8, !dbg !77
  store i64 %call3, ptr %pl, align 8, !dbg !77
    #dbg_declare(ptr %pl, !61, !DIExpression(), !78)
  %unique = alloca i64, align 8, !dbg !79
  %call4 = call i64 @List.new(), !dbg !79
  store i64 %call4, ptr %unique, align 8, !dbg !79, !tbaa !8
    #dbg_declare(ptr %unique, !62, !DIExpression(), !80)
  %i = alloca i64, align 8, !dbg !81
  store i64 0, ptr %i, align 8, !dbg !81, !tbaa !8
    #dbg_declare(ptr %i, !63, !DIExpression(), !82)
  br label %while.cond, !dbg !83

while.cond:                                       ; preds = %merge, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !83, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %call), !dbg !83
  %lt = icmp slt i64 %i5, %tlen, !dbg !83
  %lt.i64 = zext i1 %lt to i64, !dbg !83
  %cond = trunc i64 %lt.i64 to i1, !dbg !83
  br i1 %cond, label %while.body, label %while.end, !dbg !83

while.body:                                       ; preds = %while.cond
  %i6 = load i64, ptr %i, align 8, !dbg !84, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %call, i64 %i6), !dbg !84
  %k = alloca i64, align 8, !dbg !84
  store i64 %tget, ptr %k, align 8, !dbg !84
    #dbg_declare(ptr %k, !64, !DIExpression(), !85)
  %prefix7 = load i64, ptr %prefix, align 8, !dbg !84, !tbaa !8
  %call8 = call i64 @starts_with(i64 %tget, i64 %prefix7), !dbg !84
  %cond9 = trunc i64 %call8 to i1, !dbg !84
  br i1 %cond9, label %then, label %else, !dbg !84

while.end:                                        ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !86
  store i64 0, ptr %j, align 8, !dbg !86, !tbaa !8
    #dbg_declare(ptr %j, !70, !DIExpression(), !87)
  br label %while.cond82, !dbg !88

then:                                             ; preds = %while.body
  %call10 = call i64 @len(i64 %tget), !dbg !89
  %call11 = call i64 @slice(i64 %tget, i64 %call3, i64 %call10), !dbg !89
  %rest = alloca i64, align 8, !dbg !89
  store i64 %call11, ptr %rest, align 8, !dbg !89
    #dbg_declare(ptr %rest, !65, !DIExpression(), !90)
  %skip = alloca i64, align 8, !dbg !91
  store i64 0, ptr %skip, align 8, !dbg !91, !tbaa !8
    #dbg_declare(ptr %skip, !66, !DIExpression(), !92)
  %skip_dev_build12 = load i64, ptr %skip_dev_build, align 8, !dbg !91, !tbaa !8
  %cond13 = trunc i64 %skip_dev_build12 to i1, !dbg !91
  br i1 %cond13, label %then14, label %else15, !dbg !91

else:                                             ; preds = %while.body
  br label %merge, !dbg !93

merge:                                            ; preds = %else, %merge28
  %ifval79 = phi i64 [ %ifval78, %merge28 ], [ 0, %else ], !dbg !93
  %i80 = load i64, ptr %i, align 8, !dbg !94, !tbaa !8
  %add81 = add i64 %i80, 1, !dbg !94
  store i64 %add81, ptr %i, align 8, !dbg !94, !tbaa !8
  br label %while.cond, !dbg !94

then14:                                           ; preds = %then
  %call17 = call i64 @starts_with(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !91
  %or.l = trunc i64 %call17 to i1, !dbg !91
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !91

else15:                                           ; preds = %then
  br label %merge16, !dbg !95

merge16:                                          ; preds = %else15, %merge22
  %ifval23 = phi i64 [ %ifval, %merge22 ], [ 0, %else15 ], !dbg !95
  %skip24 = load i64, ptr %skip, align 8, !dbg !95, !tbaa !8
  %not.cmp = icmp eq i64 %skip24, 0, !dbg !95
  %not = zext i1 %not.cmp to i64, !dbg !95
  %cond25 = trunc i64 %not to i1, !dbg !95
  br i1 %cond25, label %then26, label %else27, !dbg !95

or.rhs:                                           ; preds = %then14
  %call18 = call i64 @starts_with(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !91
  br label %or.merge, !dbg !91

or.merge:                                         ; preds = %or.rhs, %then14
  %or = phi i64 [ 1, %then14 ], [ %call18, %or.rhs ], !dbg !91
  %cond19 = trunc i64 %or to i1, !dbg !91
  br i1 %cond19, label %then20, label %else21, !dbg !91

then20:                                           ; preds = %or.merge
  store i64 1, ptr %skip, align 8, !dbg !95, !tbaa !8
  br label %merge22, !dbg !95

else21:                                           ; preds = %or.merge
  br label %merge22, !dbg !95

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ 1, %then20 ], [ 0, %else21 ], !dbg !95
  br label %merge16, !dbg !95

then26:                                           ; preds = %merge16
  %dep_name = alloca i64, align 8, !dbg !96
  store i64 %call11, ptr %dep_name, align 8, !dbg !96, !tbaa !8
    #dbg_declare(ptr %dep_name, !67, !DIExpression(), !97)
  %call29 = call i64 @last_index_of_dot(i64 %call11), !dbg !98
  %last_dot = alloca i64, align 8, !dbg !98
  store i64 %call29, ptr %last_dot, align 8, !dbg !98
    #dbg_declare(ptr %last_dot, !68, !DIExpression(), !99)
  %ge = icmp sge i64 %call29, 0, !dbg !98
  %ge.i64 = zext i1 %ge to i64, !dbg !98
  %cond30 = trunc i64 %ge.i64 to i1, !dbg !98
  br i1 %cond30, label %then31, label %else32, !dbg !98

else27:                                           ; preds = %merge16
  br label %merge28, !dbg !93

merge28:                                          ; preds = %else27, %merge53
  %ifval78 = phi i64 [ %ifval77, %merge53 ], [ 0, %else27 ], !dbg !93
  br label %merge, !dbg !93

then31:                                           ; preds = %then26
  %add = add i64 %call29, 1, !dbg !100
  %call34 = call i64 @len(i64 %call11), !dbg !100
  %call35 = call i64 @slice(i64 %call11, i64 %add, i64 %call34), !dbg !100
  %tail = alloca i64, align 8, !dbg !100
  store i64 %call35, ptr %tail, align 8, !dbg !100
    #dbg_declare(ptr %tail, !69, !DIExpression(), !101)
  %streq = call i64 @str_eq(i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !100
  %or.l36 = trunc i64 %streq to i1, !dbg !100
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !100

else32:                                           ; preds = %then26
  br label %merge33, !dbg !93

merge33:                                          ; preds = %else32, %merge44
  %ifval47 = phi i64 [ %ifval46, %merge44 ], [ 0, %else32 ], !dbg !93
  %dep_name48 = load i64, ptr %dep_name, align 8, !dbg !93, !tbaa !8
  %call49 = call i64 @len(i64 %dep_name48), !dbg !93
  %gt = icmp sgt i64 %call49, 0, !dbg !93
  %gt.i64 = zext i1 %gt to i64, !dbg !93
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !93
  br i1 %cond50, label %then51, label %else52, !dbg !93

or.rhs37:                                         ; preds = %then31
  %streq39 = call i64 @str_eq(i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !100
  br label %or.merge38, !dbg !100

or.merge38:                                       ; preds = %or.rhs37, %then31
  %or40 = phi i64 [ 1, %then31 ], [ %streq39, %or.rhs37 ], !dbg !100
  %cond41 = trunc i64 %or40 to i1, !dbg !100
  br i1 %cond41, label %then42, label %else43, !dbg !100

then42:                                           ; preds = %or.merge38
  %call45 = call i64 @slice(i64 %call11, i64 0, i64 %call29), !dbg !93
  store i64 %call45, ptr %dep_name, align 8, !dbg !93, !tbaa !8
  br label %merge44, !dbg !93

else43:                                           ; preds = %or.merge38
  br label %merge44, !dbg !93

merge44:                                          ; preds = %else43, %then42
  %ifval46 = phi i64 [ %call45, %then42 ], [ 0, %else43 ], !dbg !93
  br label %merge33, !dbg !93

then51:                                           ; preds = %merge33
  %unique54 = load i64, ptr %unique, align 8, !dbg !93, !tbaa !8
  %ref = load ptr, ptr %unique, align 8, !dbg !93, !tbaa !102
  %dep_name55 = load i64, ptr %dep_name, align 8, !dbg !93, !tbaa !8
  %call56 = call i64 @name_in_list(ptr %ref, i64 %dep_name55), !dbg !93
  %not.cmp57 = icmp eq i64 %call56, 0, !dbg !93
  %not58 = zext i1 %not.cmp57 to i64, !dbg !93
  %cond59 = trunc i64 %not58 to i1, !dbg !93
  br i1 %cond59, label %then60, label %else61, !dbg !93

else52:                                           ; preds = %merge33
  br label %merge53, !dbg !93

merge53:                                          ; preds = %else52, %merge62
  %ifval77 = phi i64 [ %ifval76, %merge62 ], [ 0, %else52 ], !dbg !93
  br label %merge28, !dbg !93

then60:                                           ; preds = %then51
  %r63 = load i64, ptr %r, align 8, !dbg !93, !tbaa !8
  %dep_name64 = load i64, ptr %dep_name, align 8, !dbg !93, !tbaa !8
  %call65 = call i64 @dep_index(i64 %r63, i64 %dep_name64), !dbg !93
  %lt66 = icmp slt i64 %call65, 0, !dbg !93
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !93
  %cond68 = trunc i64 %lt.i6467 to i1, !dbg !93
  br i1 %cond68, label %then69, label %else70, !dbg !93

else61:                                           ; preds = %then51
  br label %merge62, !dbg !93

merge62:                                          ; preds = %else61, %merge71
  %ifval76 = phi i64 [ %ifval75, %merge71 ], [ 0, %else61 ], !dbg !93
  br label %merge53, !dbg !93

then69:                                           ; preds = %then60
  %unique72 = load i64, ptr %unique, align 8, !dbg !93, !tbaa !8
  %dep_name73 = load i64, ptr %dep_name, align 8, !dbg !93, !tbaa !8
  %call74 = call i64 @List.push(i64 %unique72, i64 %dep_name73), !dbg !93
  br label %merge71, !dbg !93

else70:                                           ; preds = %then60
  br label %merge71, !dbg !93

merge71:                                          ; preds = %else70, %then69
  %ifval75 = phi i64 [ %call74, %then69 ], [ 0, %else70 ], !dbg !93
  br label %merge62, !dbg !93

while.cond82:                                     ; preds = %merge104, %while.end
  %j85 = load i64, ptr %j, align 8, !dbg !88, !tbaa !8
  %unique86 = load i64, ptr %unique, align 8, !dbg !88, !tbaa !8
  %call87 = call i64 @List.len(i64 %unique86), !dbg !88
  %lt88 = icmp slt i64 %j85, %call87, !dbg !88
  %lt.i6489 = zext i1 %lt88 to i64, !dbg !88
  %cond90 = trunc i64 %lt.i6489 to i1, !dbg !88
  br i1 %cond90, label %while.body83, label %while.end84, !dbg !88

while.body83:                                     ; preds = %while.cond82
  %unique91 = load i64, ptr %unique, align 8, !dbg !104, !tbaa !8
  %j92 = load i64, ptr %j, align 8, !dbg !104, !tbaa !8
  %idx = call i64 @List.__index(i64 %unique91, i64 %j92), !dbg !104
  %dep_name93 = alloca i64, align 8, !dbg !104
  store i64 %idx, ptr %dep_name93, align 8, !dbg !104
    #dbg_declare(ptr %dep_name93, !71, !DIExpression(), !105)
  %doc94 = load i64, ptr %doc, align 8, !dbg !106, !tbaa !8
  %prefix95 = load i64, ptr %prefix, align 8, !dbg !106, !tbaa !8
  %call96 = call i64 @mp_concat(i64 %prefix95, i64 %idx), !dbg !106
  %call97 = call i64 @mp_concat(i64 %call96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !106
  %call98 = call i64 @opt_string(i64 %doc94, i64 %call97), !dbg !106
  %inline_v = alloca i64, align 8, !dbg !106
  store i64 %call98, ptr %inline_v, align 8, !dbg !106
    #dbg_declare(ptr %inline_v, !72, !DIExpression(), !107)
  %version_req = alloca i64, align 8, !dbg !108
  store i64 %call98, ptr %version_req, align 8, !dbg !108, !tbaa !8
    #dbg_declare(ptr %version_req, !73, !DIExpression(), !109)
  %version_req99 = load i64, ptr %version_req, align 8, !dbg !108, !tbaa !8
  %streq100 = call i64 @str_eq(i64 %version_req99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !108
  %cond101 = trunc i64 %streq100 to i1, !dbg !108
  br i1 %cond101, label %then102, label %else103, !dbg !108

while.end84:                                      ; preds = %while.cond82
  ret i64 0, !dbg !110

then102:                                          ; preds = %while.body83
  %doc105 = load i64, ptr %doc, align 8, !dbg !111, !tbaa !8
  %prefix106 = load i64, ptr %prefix, align 8, !dbg !111, !tbaa !8
  %call107 = call i64 @mp_concat(i64 %prefix106, i64 %idx), !dbg !111
  %call108 = call i64 @opt_string(i64 %doc105, i64 %call107), !dbg !111
  store i64 %call108, ptr %version_req, align 8, !dbg !111, !tbaa !8
  br label %merge104, !dbg !111

else103:                                          ; preds = %while.body83
  br label %merge104, !dbg !111

merge104:                                         ; preds = %else103, %then102
  %ifval109 = phi i64 [ %call108, %then102 ], [ 0, %else103 ], !dbg !111
  %doc110 = load i64, ptr %doc, align 8, !dbg !112, !tbaa !8
  %prefix111 = load i64, ptr %prefix, align 8, !dbg !112, !tbaa !8
  %call112 = call i64 @mp_concat(i64 %prefix111, i64 %idx), !dbg !112
  %call113 = call i64 @mp_concat(i64 %call112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !112
  %call114 = call i64 @opt_string(i64 %doc110, i64 %call113), !dbg !112
  %path_val = alloca i64, align 8, !dbg !112
  store i64 %call114, ptr %path_val, align 8, !dbg !112
    #dbg_declare(ptr %path_val, !74, !DIExpression(), !113)
  %r115 = load i64, ptr %r, align 8, !dbg !112, !tbaa !8
  %s.ptr = inttoptr i64 %r115 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !112
  %dep_names = load i64, ptr %field, align 8, !dbg !112
  %call116 = call i64 @List.push(i64 %dep_names, i64 %idx), !dbg !112
  %r117 = load i64, ptr %r, align 8, !dbg !112, !tbaa !8
  %s.ptr118 = inttoptr i64 %r117 to ptr, !dbg !112
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 12, !dbg !112
  %dep_versions = load i64, ptr %field119, align 8, !dbg !112
  %version_req120 = load i64, ptr %version_req, align 8, !dbg !112, !tbaa !8
  %call121 = call i64 @List.push(i64 %dep_versions, i64 %version_req120), !dbg !112
  %r122 = load i64, ptr %r, align 8, !dbg !112, !tbaa !8
  %s.ptr123 = inttoptr i64 %r122 to ptr, !dbg !112
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 13, !dbg !112
  %dep_kinds = load i64, ptr %field124, align 8, !dbg !112
  %kind125 = load i64, ptr %kind, align 8, !dbg !112, !tbaa !8
  %call126 = call i64 @List.push(i64 %dep_kinds, i64 %kind125), !dbg !112
  %r127 = load i64, ptr %r, align 8, !dbg !112, !tbaa !8
  %s.ptr128 = inttoptr i64 %r127 to ptr, !dbg !112
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 14, !dbg !112
  %dep_paths = load i64, ptr %field129, align 8, !dbg !112
  %call130 = call i64 @List.push(i64 %dep_paths, i64 %call114), !dbg !112
  %j131 = load i64, ptr %j, align 8, !dbg !110, !tbaa !8
  %add132 = add i64 %j131, 1, !dbg !110
  store i64 %add132, ptr %j, align 8, !dbg !110, !tbaa !8
  br label %while.cond82, !dbg !110
}

declare i64 @slice(i64, i64, i64)

define internal i64 @last_index_of_dot(i64 %0) !dbg !114 {
entry:
  %s = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %s, align 8, !dbg !117
  %i = alloca i64, align 8, !dbg !121
  %s1 = load i64, ptr %s, align 8, !dbg !121, !tbaa !8
  %call = call i64 @len(i64 %s1), !dbg !121
  %sub = sub i64 %call, 1, !dbg !121
  store i64 %sub, ptr %i, align 8, !dbg !121, !tbaa !8
    #dbg_declare(ptr %i, !116, !DIExpression(), !122)
  br label %while.cond, !dbg !123

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !123, !tbaa !8
  %ge = icmp sge i64 %i2, 0, !dbg !123
  %ge.i64 = zext i1 %ge to i64, !dbg !123
  %cond = trunc i64 %ge.i64 to i1, !dbg !123
  br i1 %cond, label %while.body, label %while.end, !dbg !123

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !123, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !123, !tbaa !8
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !123
  %eq = icmp eq i64 %chr, 46, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond5, label %then, label %else, !dbg !123

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !124

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !125, !tbaa !8
  ret i64 %i6, !dbg !125

else:                                             ; preds = %while.body
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !126, !tbaa !8
  %sub8 = sub i64 %i7, 1, !dbg !126
  store i64 %sub8, ptr %i, align 8, !dbg !126, !tbaa !8
  br label %while.cond, !dbg !126
}

define internal i64 @name_in_list(i64 %0, i64 %1) !dbg !118 {
entry:
  %xs = alloca i64, align 8, !dbg !110
  store i64 %0, ptr %xs, align 8, !dbg !110
  %name = alloca i64, align 8, !dbg !110
  store i64 %1, ptr %name, align 8, !dbg !110
  %i = alloca i64, align 8, !dbg !127
  store i64 0, ptr %i, align 8, !dbg !127, !tbaa !8
    #dbg_declare(ptr %i, !120, !DIExpression(), !128)
  br label %while.cond, !dbg !129

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !129, !tbaa !8
  %xs2 = load i64, ptr %xs, align 8, !dbg !129, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %xs2), !dbg !129
  %lt = icmp slt i64 %i1, %tlen, !dbg !129
  %lt.i64 = zext i1 %lt to i64, !dbg !129
  %cond = trunc i64 %lt.i64 to i1, !dbg !129
  br i1 %cond, label %while.body, label %while.end, !dbg !129

while.body:                                       ; preds = %while.cond
  %xs3 = load i64, ptr %xs, align 8, !dbg !129, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !129, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %xs3, i64 %i4), !dbg !129
  %name5 = load i64, ptr %name, align 8, !dbg !129, !tbaa !8
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !129
  %cond6 = trunc i64 %streq to i1, !dbg !129
  br i1 %cond6, label %then, label %else, !dbg !129

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !117

then:                                             ; preds = %while.body
  ret i64 1, !dbg !130

else:                                             ; preds = %while.body
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !131, !tbaa !8
  %add = add i64 %i7, 1, !dbg !131
  store i64 %add, ptr %i, align 8, !dbg !131, !tbaa !8
  br label %while.cond, !dbg !131
}

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @collect_features(i64 %0, i64 %1) !dbg !132 {
entry:
  %doc = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %doc, align 8, !dbg !124
  %r = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %r, align 8, !dbg !124
  %doc1 = load i64, ptr %doc, align 8, !dbg !141, !tbaa !8
  %call = call i64 @toml_doc_keys(i64 %doc1), !dbg !141
  %all_keys = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %all_keys, align 8, !dbg !141
    #dbg_declare(ptr %all_keys, !134, !DIExpression(), !142)
  %prefix = alloca i64, align 8, !dbg !143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !143
    #dbg_declare(ptr %prefix, !135, !DIExpression(), !144)
  %call2 = call i64 @len(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !145
  %pl = alloca i64, align 8, !dbg !145
  store i64 %call2, ptr %pl, align 8, !dbg !145
    #dbg_declare(ptr %pl, !136, !DIExpression(), !146)
  %i = alloca i64, align 8, !dbg !147
  store i64 0, ptr %i, align 8, !dbg !147, !tbaa !8
    #dbg_declare(ptr %i, !137, !DIExpression(), !148)
  br label %while.cond, !dbg !149

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !149, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %call), !dbg !149
  %lt = icmp slt i64 %i3, %tlen, !dbg !149
  %lt.i64 = zext i1 %lt to i64, !dbg !149
  %cond = trunc i64 %lt.i64 to i1, !dbg !149
  br i1 %cond, label %while.body, label %while.end, !dbg !149

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !150, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %call, i64 %i4), !dbg !150
  %k = alloca i64, align 8, !dbg !150
  store i64 %tget, ptr %k, align 8, !dbg !150
    #dbg_declare(ptr %k, !138, !DIExpression(), !151)
  %call5 = call i64 @starts_with(i64 %tget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !150
  %cond6 = trunc i64 %call5 to i1, !dbg !150
  br i1 %cond6, label %then, label %else, !dbg !150

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !152

then:                                             ; preds = %while.body
  %call7 = call i64 @index_of_dot(i64 %tget, i64 %call2), !dbg !153
  %dot = alloca i64, align 8, !dbg !153
  store i64 %call7, ptr %dot, align 8, !dbg !153
    #dbg_declare(ptr %dot, !139, !DIExpression(), !154)
  %feat = alloca i64, align 8, !dbg !155
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %feat, align 8, !dbg !155, !tbaa !8
    #dbg_declare(ptr %feat, !140, !DIExpression(), !156)
  %lt8 = icmp slt i64 %call7, 0, !dbg !155
  %lt.i649 = zext i1 %lt8 to i64, !dbg !155
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !155
  br i1 %cond10, label %then11, label %else12, !dbg !155

else:                                             ; preds = %while.body
  br label %merge, !dbg !157

merge:                                            ; preds = %else, %merge22
  %ifval46 = phi i64 [ %ifval45, %merge22 ], [ 0, %else ], !dbg !157
  %i47 = load i64, ptr %i, align 8, !dbg !152, !tbaa !8
  %add = add i64 %i47, 1, !dbg !152
  store i64 %add, ptr %i, align 8, !dbg !152, !tbaa !8
  br label %while.cond, !dbg !152

then11:                                           ; preds = %then
  %call14 = call i64 @len(i64 %tget), !dbg !158
  %call15 = call i64 @slice(i64 %tget, i64 %call2, i64 %call14), !dbg !158
  store i64 %call15, ptr %feat, align 8, !dbg !158, !tbaa !8
  br label %merge13, !dbg !158

else12:                                           ; preds = %then
  %call16 = call i64 @slice(i64 %tget, i64 %call2, i64 %call7), !dbg !157
  store i64 %call16, ptr %feat, align 8, !dbg !157, !tbaa !8
  br label %merge13, !dbg !157

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call15, %then11 ], [ %call16, %else12 ], !dbg !157
  %feat17 = load i64, ptr %feat, align 8, !dbg !157, !tbaa !8
  %call18 = call i64 @len(i64 %feat17), !dbg !157
  %gt = icmp sgt i64 %call18, 0, !dbg !157
  %gt.i64 = zext i1 %gt to i64, !dbg !157
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !157
  br i1 %cond19, label %then20, label %else21, !dbg !157

then20:                                           ; preds = %merge13
  %r23 = load i64, ptr %r, align 8, !dbg !157, !tbaa !8
  %feat24 = load i64, ptr %feat, align 8, !dbg !157, !tbaa !8
  %call25 = call i64 @feature_known(i64 %r23, i64 %feat24), !dbg !157
  %not.cmp = icmp eq i64 %call25, 0, !dbg !157
  %not = zext i1 %not.cmp to i64, !dbg !157
  %cond26 = trunc i64 %not to i1, !dbg !157
  br i1 %cond26, label %then27, label %else28, !dbg !157

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !157

merge22:                                          ; preds = %else21, %merge29
  %ifval45 = phi i64 [ %ifval44, %merge29 ], [ 0, %else21 ], !dbg !157
  br label %merge, !dbg !157

then27:                                           ; preds = %then20
  %r30 = load i64, ptr %r, align 8, !dbg !157, !tbaa !8
  %s.ptr = inttoptr i64 %r30 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !157
  %features = load i64, ptr %field, align 8, !dbg !157
  %feat31 = load i64, ptr %feat, align 8, !dbg !157, !tbaa !8
  %call32 = call i64 @List.push(i64 %features, i64 %feat31), !dbg !157
  %feat33 = load i64, ptr %feat, align 8, !dbg !157, !tbaa !8
  %streq = call i64 @str_eq(i64 %feat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !157
  %cond34 = trunc i64 %streq to i1, !dbg !157
  br i1 %cond34, label %then35, label %else36, !dbg !157

else28:                                           ; preds = %then20
  br label %merge29, !dbg !157

merge29:                                          ; preds = %else28, %merge37
  %ifval44 = phi i64 [ %ifval43, %merge37 ], [ 0, %else28 ], !dbg !157
  br label %merge22, !dbg !157

then35:                                           ; preds = %then27
  %r38 = load i64, ptr %r, align 8, !dbg !157, !tbaa !8
  %s.ptr39 = inttoptr i64 %r38 to ptr, !dbg !157
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 16, !dbg !157
  %default_features = load i64, ptr %field40, align 8, !dbg !157
  %feat41 = load i64, ptr %feat, align 8, !dbg !157, !tbaa !8
  %call42 = call i64 @List.push(i64 %default_features, i64 %feat41), !dbg !157
  br label %merge37, !dbg !157

else36:                                           ; preds = %then27
  br label %merge37, !dbg !157

merge37:                                          ; preds = %else36, %then35
  %ifval43 = phi i64 [ %call42, %then35 ], [ 0, %else36 ], !dbg !157
  br label %merge29, !dbg !157
}

define internal i64 @feature_known(i64 %0, i64 %1) !dbg !159 {
entry:
  %r = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %r, align 8, !dbg !152
  %name = alloca i64, align 8, !dbg !152
  store i64 %1, ptr %name, align 8, !dbg !152
  %r1 = load i64, ptr %r, align 8, !dbg !163, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !163
  %features = load i64, ptr %field, align 8, !dbg !163
  %xs = alloca i64, align 8, !dbg !163
  store i64 %features, ptr %xs, align 8, !dbg !163
    #dbg_declare(ptr %xs, !161, !DIExpression(), !164)
  %i = alloca i64, align 8, !dbg !165
  store i64 0, ptr %i, align 8, !dbg !165, !tbaa !8
    #dbg_declare(ptr %i, !162, !DIExpression(), !166)
  br label %while.cond, !dbg !167

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !167, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %features), !dbg !167
  %lt = icmp slt i64 %i2, %tlen, !dbg !167
  %lt.i64 = zext i1 %lt to i64, !dbg !167
  %cond = trunc i64 %lt.i64 to i1, !dbg !167
  br i1 %cond, label %while.body, label %while.end, !dbg !167

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !167, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %features, i64 %i3), !dbg !167
  %name4 = load i64, ptr %name, align 8, !dbg !167, !tbaa !8
  %streq = call i64 @str_eq(i64 %tget, i64 %name4), !dbg !167
  %cond5 = trunc i64 %streq to i1, !dbg !167
  br i1 %cond5, label %then, label %else, !dbg !167

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !168

then:                                             ; preds = %while.body
  ret i64 1, !dbg !169

else:                                             ; preds = %while.body
  br label %merge, !dbg !169

merge:                                            ; preds = %else
  %i6 = load i64, ptr %i, align 8, !dbg !170, !tbaa !8
  %add = add i64 %i6, 1, !dbg !170
  store i64 %add, ptr %i, align 8, !dbg !170, !tbaa !8
  br label %while.cond, !dbg !170
}

define i64 @parse_manifest_from_text(i64 %0) !dbg !171 {
entry:
  %text = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %text, align 8, !dbg !168
  %r = alloca i64, align 8, !dbg !176
  %call = call i64 @empty_result(), !dbg !176
  store i64 %call, ptr %r, align 8, !dbg !176, !tbaa !8
    #dbg_declare(ptr %r, !173, !DIExpression(), !177)
  %doc = alloca i64, align 8, !dbg !178
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !178
  %call1 = call i64 @List.new(), !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !178
  store i64 %call1, ptr %field, align 8, !dbg !178
  %call2 = call i64 @List.new(), !dbg !178
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !178
  store i64 %call2, ptr %field3, align 8, !dbg !178
  %call4 = call i64 @List.new(), !dbg !178
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !178
  store i64 %call4, ptr %field5, align 8, !dbg !178
  %call6 = call i64 @List.new(), !dbg !178
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !178
  store i64 %call6, ptr %field7, align 8, !dbg !178
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !178
  store i64 %struct.i64, ptr %doc, align 8, !dbg !178, !tbaa !8
    #dbg_declare(ptr %doc, !174, !DIExpression(), !179)
  %err = alloca i64, align 8, !dbg !180
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !180
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !180
  store i64 0, ptr %field9, align 8, !dbg !180
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !180
  store i64 0, ptr %field10, align 8, !dbg !180
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !180
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !180
  %struct.i6412 = ptrtoint ptr %struct8 to i64, !dbg !180
  store i64 %struct.i6412, ptr %err, align 8, !dbg !180, !tbaa !8
    #dbg_declare(ptr %err, !175, !DIExpression(), !181)
  %text13 = load i64, ptr %text, align 8, !dbg !180, !tbaa !8
  %doc14 = load i64, ptr %doc, align 8, !dbg !180, !tbaa !8
  %ref = load ptr, ptr %doc, align 8, !dbg !180, !tbaa !102
  %err15 = load i64, ptr %err, align 8, !dbg !180, !tbaa !8
  %ref16 = load ptr, ptr %err, align 8, !dbg !180, !tbaa !102
  %call17 = call i64 @toml_parse_into(i64 %text13, ptr %ref, ptr %ref16), !dbg !180
  %not.cmp = icmp eq i64 %call17, 0, !dbg !180
  %not = zext i1 %not.cmp to i64, !dbg !180
  %cond = trunc i64 %not to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

then:                                             ; preds = %entry
  %err18 = load i64, ptr %err, align 8, !dbg !182, !tbaa !8
  %s.ptr = inttoptr i64 %err18 to ptr, !dbg !182
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !182
  %line = load i64, ptr %field19, align 8, !dbg !182
  %r20 = load i64, ptr %r, align 8, !dbg !182, !tbaa !8
  %s.ptr21 = inttoptr i64 %r20 to ptr, !dbg !182
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !182
  store i64 %line, ptr %field22, align 8, !dbg !182
  %err23 = load i64, ptr %err, align 8, !dbg !183, !tbaa !8
  %s.ptr24 = inttoptr i64 %err23 to ptr, !dbg !183
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !183
  %col = load i64, ptr %field25, align 8, !dbg !183
  %r26 = load i64, ptr %r, align 8, !dbg !183, !tbaa !8
  %s.ptr27 = inttoptr i64 %r26 to ptr, !dbg !183
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !183
  store i64 %col, ptr %field28, align 8, !dbg !183
  %err29 = load i64, ptr %err, align 8, !dbg !184, !tbaa !8
  %s.ptr30 = inttoptr i64 %err29 to ptr, !dbg !184
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !184
  %message = load i64, ptr %field31, align 8, !dbg !184
  %r32 = load i64, ptr %r, align 8, !dbg !184, !tbaa !8
  %s.ptr33 = inttoptr i64 %r32 to ptr, !dbg !184
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !184
  store i64 %message, ptr %field34, align 8, !dbg !184
  %r35 = load i64, ptr %r, align 8, !dbg !185, !tbaa !8
  ret i64 %r35, !dbg !185

else:                                             ; preds = %entry
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %doc36 = load i64, ptr %doc, align 8, !dbg !186, !tbaa !8
  %ref37 = load ptr, ptr %doc, align 8, !dbg !186, !tbaa !102
  %call38 = call i64 @first_string(ptr %ref37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !186
  %r39 = load i64, ptr %r, align 8, !dbg !186, !tbaa !8
  %s.ptr40 = inttoptr i64 %r39 to ptr, !dbg !186
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !186
  store i64 %call38, ptr %field41, align 8, !dbg !186
  %r42 = load i64, ptr %r, align 8, !dbg !186, !tbaa !8
  %s.ptr43 = inttoptr i64 %r42 to ptr, !dbg !186
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 4, !dbg !186
  %module_path = load i64, ptr %field44, align 8, !dbg !186
  %streq = call i64 @str_eq(i64 %module_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !186
  %cond45 = trunc i64 %streq to i1, !dbg !186
  br i1 %cond45, label %then46, label %else47, !dbg !186

then46:                                           ; preds = %merge
  %doc49 = load i64, ptr %doc, align 8, !dbg !187, !tbaa !8
  %ref50 = load ptr, ptr %doc, align 8, !dbg !187, !tbaa !102
  %call51 = call i64 @first_string(ptr %ref50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !187
  %r52 = load i64, ptr %r, align 8, !dbg !187, !tbaa !8
  %s.ptr53 = inttoptr i64 %r52 to ptr, !dbg !187
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 4, !dbg !187
  store i64 %call51, ptr %field54, align 8, !dbg !187
  br label %merge48, !dbg !187

else47:                                           ; preds = %merge
  br label %merge48, !dbg !187

merge48:                                          ; preds = %else47, %then46
  %ifval = phi i64 [ %call51, %then46 ], [ 0, %else47 ], !dbg !187
  %doc55 = load i64, ptr %doc, align 8, !dbg !188, !tbaa !8
  %ref56 = load ptr, ptr %doc, align 8, !dbg !188, !tbaa !102
  %call57 = call i64 @first_string(ptr %ref56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !188
  %r58 = load i64, ptr %r, align 8, !dbg !188, !tbaa !8
  %s.ptr59 = inttoptr i64 %r58 to ptr, !dbg !188
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !188
  store i64 %call57, ptr %field60, align 8, !dbg !188
  %doc61 = load i64, ptr %doc, align 8, !dbg !189, !tbaa !8
  %ref62 = load ptr, ptr %doc, align 8, !dbg !189, !tbaa !102
  %call63 = call i64 @first_string(ptr %ref62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !189
  %r64 = load i64, ptr %r, align 8, !dbg !189, !tbaa !8
  %s.ptr65 = inttoptr i64 %r64 to ptr, !dbg !189
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 6, !dbg !189
  store i64 %call63, ptr %field66, align 8, !dbg !189
  %doc67 = load i64, ptr %doc, align 8, !dbg !190, !tbaa !8
  %ref68 = load ptr, ptr %doc, align 8, !dbg !190, !tbaa !102
  %call69 = call i64 @first_string(ptr %ref68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !190
  %r70 = load i64, ptr %r, align 8, !dbg !190, !tbaa !8
  %s.ptr71 = inttoptr i64 %r70 to ptr, !dbg !190
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 7, !dbg !190
  store i64 %call69, ptr %field72, align 8, !dbg !190
  %doc73 = load i64, ptr %doc, align 8, !dbg !191, !tbaa !8
  %ref74 = load ptr, ptr %doc, align 8, !dbg !191, !tbaa !102
  %call75 = call i64 @first_string(ptr %ref74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !191
  %r76 = load i64, ptr %r, align 8, !dbg !191, !tbaa !8
  %s.ptr77 = inttoptr i64 %r76 to ptr, !dbg !191
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 8, !dbg !191
  store i64 %call75, ptr %field78, align 8, !dbg !191
  %r79 = load i64, ptr %r, align 8, !dbg !191, !tbaa !8
  %s.ptr80 = inttoptr i64 %r79 to ptr, !dbg !191
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 8, !dbg !191
  %vela_version = load i64, ptr %field81, align 8, !dbg !191
  %streq82 = call i64 @str_eq(i64 %vela_version, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !191
  %cond83 = trunc i64 %streq82 to i1, !dbg !191
  br i1 %cond83, label %then84, label %else85, !dbg !191

then84:                                           ; preds = %merge48
  %doc87 = load i64, ptr %doc, align 8, !dbg !192, !tbaa !8
  %ref88 = load ptr, ptr %doc, align 8, !dbg !192, !tbaa !102
  %call89 = call i64 @first_string(ptr %ref88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !192
  %r90 = load i64, ptr %r, align 8, !dbg !192, !tbaa !8
  %s.ptr91 = inttoptr i64 %r90 to ptr, !dbg !192
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 8, !dbg !192
  store i64 %call89, ptr %field92, align 8, !dbg !192
  br label %merge86, !dbg !192

else85:                                           ; preds = %merge48
  br label %merge86, !dbg !192

merge86:                                          ; preds = %else85, %then84
  %ifval93 = phi i64 [ %call89, %then84 ], [ 0, %else85 ], !dbg !192
  %doc94 = load i64, ptr %doc, align 8, !dbg !193, !tbaa !8
  %ref95 = load ptr, ptr %doc, align 8, !dbg !193, !tbaa !102
  %call96 = call i64 @opt_string(ptr %ref95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !193
  %r97 = load i64, ptr %r, align 8, !dbg !193, !tbaa !8
  %s.ptr98 = inttoptr i64 %r97 to ptr, !dbg !193
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 9, !dbg !193
  store i64 %call96, ptr %field99, align 8, !dbg !193
  %doc100 = load i64, ptr %doc, align 8, !dbg !194, !tbaa !8
  %ref101 = load ptr, ptr %doc, align 8, !dbg !194, !tbaa !102
  %call102 = call i64 @opt_string(ptr %ref101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !194
  %r103 = load i64, ptr %r, align 8, !dbg !194, !tbaa !8
  %s.ptr104 = inttoptr i64 %r103 to ptr, !dbg !194
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 17, !dbg !194
  store i64 %call102, ptr %field105, align 8, !dbg !194
  %doc106 = load i64, ptr %doc, align 8, !dbg !194, !tbaa !8
  %ref107 = load ptr, ptr %doc, align 8, !dbg !194, !tbaa !102
  %r108 = load i64, ptr %r, align 8, !dbg !194, !tbaa !8
  %ref109 = load ptr, ptr %r, align 8, !dbg !194, !tbaa !102
  %call110 = call i64 @collect_section(ptr %ref107, ptr %ref109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 0), !dbg !194
  %doc111 = load i64, ptr %doc, align 8, !dbg !194, !tbaa !8
  %ref112 = load ptr, ptr %doc, align 8, !dbg !194, !tbaa !102
  %r113 = load i64, ptr %r, align 8, !dbg !194, !tbaa !8
  %ref114 = load ptr, ptr %r, align 8, !dbg !194, !tbaa !102
  %call115 = call i64 @collect_section(ptr %ref112, ptr %ref114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 1), !dbg !194
  %doc116 = load i64, ptr %doc, align 8, !dbg !194, !tbaa !8
  %ref117 = load ptr, ptr %doc, align 8, !dbg !194, !tbaa !102
  %r118 = load i64, ptr %r, align 8, !dbg !194, !tbaa !8
  %ref119 = load ptr, ptr %r, align 8, !dbg !194, !tbaa !102
  %call120 = call i64 @collect_section(ptr %ref117, ptr %ref119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 2), !dbg !194
  %doc121 = load i64, ptr %doc, align 8, !dbg !194, !tbaa !8
  %ref122 = load ptr, ptr %doc, align 8, !dbg !194, !tbaa !102
  %r123 = load i64, ptr %r, align 8, !dbg !194, !tbaa !8
  %ref124 = load ptr, ptr %r, align 8, !dbg !194, !tbaa !102
  %call125 = call i64 @collect_section(ptr %ref122, ptr %ref124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 1), !dbg !194
  %doc126 = load i64, ptr %doc, align 8, !dbg !194, !tbaa !8
  %ref127 = load ptr, ptr %doc, align 8, !dbg !194, !tbaa !102
  %r128 = load i64, ptr %r, align 8, !dbg !194, !tbaa !8
  %ref129 = load ptr, ptr %r, align 8, !dbg !194, !tbaa !102
  %call130 = call i64 @collect_section(ptr %ref127, ptr %ref129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 2), !dbg !194
  %doc131 = load i64, ptr %doc, align 8, !dbg !194, !tbaa !8
  %ref132 = load ptr, ptr %doc, align 8, !dbg !194, !tbaa !102
  %r133 = load i64, ptr %r, align 8, !dbg !194, !tbaa !8
  %ref134 = load ptr, ptr %r, align 8, !dbg !194, !tbaa !102
  %call135 = call i64 @collect_plain_deps(ptr %ref132, ptr %ref134), !dbg !194
  %doc136 = load i64, ptr %doc, align 8, !dbg !194, !tbaa !8
  %ref137 = load ptr, ptr %doc, align 8, !dbg !194, !tbaa !102
  %r138 = load i64, ptr %r, align 8, !dbg !194, !tbaa !8
  %ref139 = load ptr, ptr %r, align 8, !dbg !194, !tbaa !102
  %call140 = call i64 @collect_features(ptr %ref137, ptr %ref139), !dbg !194
  %r141 = load i64, ptr %r, align 8, !dbg !195, !tbaa !8
  %s.ptr142 = inttoptr i64 %r141 to ptr, !dbg !195
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 0, !dbg !195
  store i64 1, ptr %field143, align 8, !dbg !195
  %r144 = load i64, ptr %r, align 8, !dbg !196, !tbaa !8
  ret i64 %r144, !dbg !196
}

define internal i64 @collect_plain_deps(i64 %0, i64 %1) !dbg !197 {
entry:
  %doc = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %doc, align 8, !dbg !196
  %r = alloca i64, align 8, !dbg !196
  store i64 %1, ptr %r, align 8, !dbg !196
  %doc1 = load i64, ptr %doc, align 8, !dbg !196, !tbaa !8
  %r2 = load i64, ptr %r, align 8, !dbg !196, !tbaa !8
  %call = call i64 @collect_section_filtered(i64 %doc1, i64 %r2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !196
  ret i64 %call, !dbg !196
}

define i64 @read_manifest_from_path(i64 %0) !dbg !198 {
entry:
  %path = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %path, align 8, !dbg !196
  %path1 = load i64, ptr %path, align 8, !dbg !202, !tbaa !8
  %call = call i64 @fs_read_file(i64 %path1), !dbg !202
  %rd = alloca i64, align 8, !dbg !202
  store i64 %call, ptr %rd, align 8, !dbg !202
    #dbg_declare(ptr %rd, !200, !DIExpression(), !203)
  %call2 = call i64 @fs_read_ok(i64 %call), !dbg !202
  %not.cmp = icmp eq i64 %call2, 0, !dbg !202
  %not = zext i1 %not.cmp to i64, !dbg !202
  %cond = trunc i64 %not to i1, !dbg !202
  br i1 %cond, label %then, label %else, !dbg !202

then:                                             ; preds = %entry
  %r = alloca i64, align 8, !dbg !204
  %call3 = call i64 @empty_result(), !dbg !204
  store i64 %call3, ptr %r, align 8, !dbg !204, !tbaa !8
    #dbg_declare(ptr %r, !201, !DIExpression(), !205)
  %path4 = load i64, ptr %path, align 8, !dbg !206, !tbaa !8
  %call5 = call i64 @mp_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %path4), !dbg !206
  %r6 = load i64, ptr %r, align 8, !dbg !206, !tbaa !8
  %s.ptr = inttoptr i64 %r6 to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !206
  store i64 %call5, ptr %field, align 8, !dbg !206
  %r7 = load i64, ptr %r, align 8, !dbg !207, !tbaa !8
  %s.ptr8 = inttoptr i64 %r7 to ptr, !dbg !207
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !207
  store i64 0, ptr %field9, align 8, !dbg !207
  %call10 = call i64 @fs_read_error_code(i64 %call), !dbg !208
  %r11 = load i64, ptr %r, align 8, !dbg !208, !tbaa !8
  %s.ptr12 = inttoptr i64 %r11 to ptr, !dbg !208
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !208
  store i64 %call10, ptr %field13, align 8, !dbg !208
  %r14 = load i64, ptr %r, align 8, !dbg !209, !tbaa !8
  ret i64 %r14, !dbg !209

else:                                             ; preds = %entry
  br label %merge, !dbg !209

merge:                                            ; preds = %else
  %call15 = call i64 @fs_read_contents(i64 %call), !dbg !210
  %call16 = call i64 @parse_manifest_from_text(i64 %call15), !dbg !210
  ret i64 %call16, !dbg !210
}

define i64 @manifest_parse_ok(i64 %0) !dbg !211 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !210
  %ok = load i64, ptr %field, align 8, !dbg !210
  ret i64 %ok, !dbg !210
}

define i64 @manifest_parse_error_msg(i64 %0) !dbg !212 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !210
  %error_msg = load i64, ptr %field, align 8, !dbg !210
  ret i64 %error_msg, !dbg !210
}

define i64 @manifest_parse_error_line(i64 %0) !dbg !213 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !210
  %error_line = load i64, ptr %field, align 8, !dbg !210
  ret i64 %error_line, !dbg !210
}

define i64 @manifest_parse_error_col(i64 %0) !dbg !214 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !210
  %error_col = load i64, ptr %field, align 8, !dbg !210
  ret i64 %error_col, !dbg !210
}

define i64 @manifest_parse_module_path(i64 %0) !dbg !215 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !210
  %module_path = load i64, ptr %field, align 8, !dbg !210
  ret i64 %module_path, !dbg !210
}

define i64 @manifest_parse_version(i64 %0) !dbg !216 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !210
  %version = load i64, ptr %field, align 8, !dbg !210
  ret i64 %version, !dbg !210
}

define i64 @manifest_parse_description(i64 %0) !dbg !217 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !210
  %description = load i64, ptr %field, align 8, !dbg !210
  ret i64 %description, !dbg !210
}

define i64 @manifest_parse_license(i64 %0) !dbg !218 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !210
  %license = load i64, ptr %field, align 8, !dbg !210
  ret i64 %license, !dbg !210
}

define i64 @manifest_parse_vela_version(i64 %0) !dbg !219 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !210
  %vela_version = load i64, ptr %field, align 8, !dbg !210
  ret i64 %vela_version, !dbg !210
}

define i64 @manifest_parse_build_target(i64 %0) !dbg !220 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !210
  %build_target = load i64, ptr %field, align 8, !dbg !210
  ret i64 %build_target, !dbg !210
}

define i64 @manifest_parse_registry_url(i64 %0) !dbg !221 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17, !dbg !210
  %registry_url = load i64, ptr %field, align 8, !dbg !210
  ret i64 %registry_url, !dbg !210
}

define i64 @manifest_parse_dep_count(i64 %0) !dbg !222 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !210, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !210
  %dep_names = load i64, ptr %field, align 8, !dbg !210
  %call = call i64 @List.len(i64 %dep_names), !dbg !210
  ret i64 %call, !dbg !210
}

define i64 @manifest_parse_dep_name(i64 %0, i64 %1) !dbg !223 {
entry:
  %r = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %r, align 8, !dbg !210
  %i = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %i, align 8, !dbg !210
  %r1 = load i64, ptr %r, align 8, !dbg !226, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !226
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !226
  %dep_names = load i64, ptr %field, align 8, !dbg !226
  %xs = alloca i64, align 8, !dbg !226
  store i64 %dep_names, ptr %xs, align 8, !dbg !226
    #dbg_declare(ptr %xs, !225, !DIExpression(), !227)
  %i2 = load i64, ptr %i, align 8, !dbg !226, !tbaa !8
  %lt = icmp slt i64 %i2, 0, !dbg !226
  %lt.i64 = zext i1 %lt to i64, !dbg !226
  %or.l = trunc i64 %lt.i64 to i1, !dbg !226
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !226

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !226, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %dep_names), !dbg !226
  %ge = icmp sge i64 %i3, %tlen, !dbg !226
  %ge.i64 = zext i1 %ge to i64, !dbg !226
  br label %or.merge, !dbg !226

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !226
  %cond = trunc i64 %or to i1, !dbg !226
  br i1 %cond, label %then, label %else, !dbg !226

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !228

else:                                             ; preds = %or.merge
  br label %merge, !dbg !228

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !229, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %dep_names, i64 %i4), !dbg !229
  ret i64 %tget, !dbg !229
}

define i64 @manifest_parse_dep_version(i64 %0, i64 %1) !dbg !230 {
entry:
  %r = alloca i64, align 8, !dbg !229
  store i64 %0, ptr %r, align 8, !dbg !229
  %i = alloca i64, align 8, !dbg !229
  store i64 %1, ptr %i, align 8, !dbg !229
  %r1 = load i64, ptr %r, align 8, !dbg !233, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !233
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !233
  %dep_versions = load i64, ptr %field, align 8, !dbg !233
  %xs = alloca i64, align 8, !dbg !233
  store i64 %dep_versions, ptr %xs, align 8, !dbg !233
    #dbg_declare(ptr %xs, !232, !DIExpression(), !234)
  %i2 = load i64, ptr %i, align 8, !dbg !233, !tbaa !8
  %lt = icmp slt i64 %i2, 0, !dbg !233
  %lt.i64 = zext i1 %lt to i64, !dbg !233
  %or.l = trunc i64 %lt.i64 to i1, !dbg !233
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !233

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !233, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %dep_versions), !dbg !233
  %ge = icmp sge i64 %i3, %tlen, !dbg !233
  %ge.i64 = zext i1 %ge to i64, !dbg !233
  br label %or.merge, !dbg !233

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !233
  %cond = trunc i64 %or to i1, !dbg !233
  br i1 %cond, label %then, label %else, !dbg !233

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !235

else:                                             ; preds = %or.merge
  br label %merge, !dbg !235

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !236, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %dep_versions, i64 %i4), !dbg !236
  ret i64 %tget, !dbg !236
}

define i64 @manifest_parse_dep_kind(i64 %0, i64 %1) !dbg !237 {
entry:
  %r = alloca i64, align 8, !dbg !236
  store i64 %0, ptr %r, align 8, !dbg !236
  %i = alloca i64, align 8, !dbg !236
  store i64 %1, ptr %i, align 8, !dbg !236
  %r1 = load i64, ptr %r, align 8, !dbg !240, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !240
  %dep_kinds = load i64, ptr %field, align 8, !dbg !240
  %xs = alloca i64, align 8, !dbg !240
  store i64 %dep_kinds, ptr %xs, align 8, !dbg !240
    #dbg_declare(ptr %xs, !239, !DIExpression(), !241)
  %i2 = load i64, ptr %i, align 8, !dbg !240, !tbaa !8
  %lt = icmp slt i64 %i2, 0, !dbg !240
  %lt.i64 = zext i1 %lt to i64, !dbg !240
  %or.l = trunc i64 %lt.i64 to i1, !dbg !240
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !240

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !240, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %dep_kinds), !dbg !240
  %ge = icmp sge i64 %i3, %tlen, !dbg !240
  %ge.i64 = zext i1 %ge to i64, !dbg !240
  br label %or.merge, !dbg !240

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !240
  %cond = trunc i64 %or to i1, !dbg !240
  br i1 %cond, label %then, label %else, !dbg !240

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !242

else:                                             ; preds = %or.merge
  br label %merge, !dbg !242

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !243, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %dep_kinds, i64 %i4), !dbg !243
  ret i64 %tget, !dbg !243
}

define i64 @manifest_parse_dep_path(i64 %0, i64 %1) !dbg !244 {
entry:
  %r = alloca i64, align 8, !dbg !243
  store i64 %0, ptr %r, align 8, !dbg !243
  %i = alloca i64, align 8, !dbg !243
  store i64 %1, ptr %i, align 8, !dbg !243
  %r1 = load i64, ptr %r, align 8, !dbg !247, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !247
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !247
  %dep_paths = load i64, ptr %field, align 8, !dbg !247
  %xs = alloca i64, align 8, !dbg !247
  store i64 %dep_paths, ptr %xs, align 8, !dbg !247
    #dbg_declare(ptr %xs, !246, !DIExpression(), !248)
  %i2 = load i64, ptr %i, align 8, !dbg !247, !tbaa !8
  %lt = icmp slt i64 %i2, 0, !dbg !247
  %lt.i64 = zext i1 %lt to i64, !dbg !247
  %or.l = trunc i64 %lt.i64 to i1, !dbg !247
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !247

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !247, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %dep_paths), !dbg !247
  %ge = icmp sge i64 %i3, %tlen, !dbg !247
  %ge.i64 = zext i1 %ge to i64, !dbg !247
  br label %or.merge, !dbg !247

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !247
  %cond = trunc i64 %or to i1, !dbg !247
  br i1 %cond, label %then, label %else, !dbg !247

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !249

else:                                             ; preds = %or.merge
  br label %merge, !dbg !249

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !250, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %dep_paths, i64 %i4), !dbg !250
  ret i64 %tget, !dbg !250
}

define i64 @manifest_parse_feature_count(i64 %0) !dbg !251 {
entry:
  %r = alloca i64, align 8, !dbg !250
  store i64 %0, ptr %r, align 8, !dbg !250
  %r1 = load i64, ptr %r, align 8, !dbg !250, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !250
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !250
  %features = load i64, ptr %field, align 8, !dbg !250
  %call = call i64 @List.len(i64 %features), !dbg !250
  ret i64 %call, !dbg !250
}

define i64 @manifest_parse_feature_at(i64 %0, i64 %1) !dbg !252 {
entry:
  %r = alloca i64, align 8, !dbg !250
  store i64 %0, ptr %r, align 8, !dbg !250
  %i = alloca i64, align 8, !dbg !250
  store i64 %1, ptr %i, align 8, !dbg !250
  %r1 = load i64, ptr %r, align 8, !dbg !255, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !255
  %features = load i64, ptr %field, align 8, !dbg !255
  %xs = alloca i64, align 8, !dbg !255
  store i64 %features, ptr %xs, align 8, !dbg !255
    #dbg_declare(ptr %xs, !254, !DIExpression(), !256)
  %i2 = load i64, ptr %i, align 8, !dbg !255, !tbaa !8
  %lt = icmp slt i64 %i2, 0, !dbg !255
  %lt.i64 = zext i1 %lt to i64, !dbg !255
  %or.l = trunc i64 %lt.i64 to i1, !dbg !255
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !255

or.rhs:                                           ; preds = %entry
  %i3 = load i64, ptr %i, align 8, !dbg !255, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %features), !dbg !255
  %ge = icmp sge i64 %i3, %tlen, !dbg !255
  %ge.i64 = zext i1 %ge to i64, !dbg !255
  br label %or.merge, !dbg !255

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !255
  %cond = trunc i64 %or to i1, !dbg !255
  br i1 %cond, label %then, label %else, !dbg !255

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !257

else:                                             ; preds = %or.merge
  br label %merge, !dbg !257

merge:                                            ; preds = %else
  %i4 = load i64, ptr %i, align 8, !dbg !258, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %features, i64 %i4), !dbg !258
  ret i64 %tget, !dbg !258
}

define i64 @manifest_parse_match_use(i64 %0, i64 %1) !dbg !259 {
entry:
  %r = alloca i64, align 8, !dbg !258
  store i64 %0, ptr %r, align 8, !dbg !258
  %dotted_use = alloca i64, align 8, !dbg !258
  store i64 %1, ptr %dotted_use, align 8, !dbg !258
  %r1 = load i64, ptr %r, align 8, !dbg !267, !tbaa !8
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !267
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !267
  %dep_names = load i64, ptr %field, align 8, !dbg !267
  %xs = alloca i64, align 8, !dbg !267
  store i64 %dep_names, ptr %xs, align 8, !dbg !267
    #dbg_declare(ptr %xs, !261, !DIExpression(), !268)
  %best = alloca i64, align 8, !dbg !269
  store i64 -1, ptr %best, align 8, !dbg !269, !tbaa !8
    #dbg_declare(ptr %best, !262, !DIExpression(), !270)
  %best_len = alloca i64, align 8, !dbg !271
  store i64 0, ptr %best_len, align 8, !dbg !271, !tbaa !8
    #dbg_declare(ptr %best_len, !263, !DIExpression(), !272)
  %i = alloca i64, align 8, !dbg !273
  store i64 0, ptr %i, align 8, !dbg !273, !tbaa !8
    #dbg_declare(ptr %i, !264, !DIExpression(), !274)
  br label %while.cond, !dbg !275

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !275, !tbaa !8
  %tlen = call i64 @__typed_list_len(i64 %dep_names), !dbg !275
  %lt = icmp slt i64 %i2, %tlen, !dbg !275
  %lt.i64 = zext i1 %lt to i64, !dbg !275
  %cond = trunc i64 %lt.i64 to i1, !dbg !275
  br i1 %cond, label %while.body, label %while.end, !dbg !275

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !276, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %dep_names, i64 %i3), !dbg !276
  %name = alloca i64, align 8, !dbg !276
  store i64 %tget, ptr %name, align 8, !dbg !276
    #dbg_declare(ptr %name, !265, !DIExpression(), !277)
  %call = call i64 @len(i64 %tget), !dbg !278
  %nl = alloca i64, align 8, !dbg !278
  store i64 %call, ptr %nl, align 8, !dbg !278
    #dbg_declare(ptr %nl, !266, !DIExpression(), !279)
  %best_len4 = load i64, ptr %best_len, align 8, !dbg !278, !tbaa !8
  %gt = icmp sgt i64 %call, %best_len4, !dbg !278
  %gt.i64 = zext i1 %gt to i64, !dbg !278
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !278
  br i1 %cond5, label %then, label %else, !dbg !278

while.end:                                        ; preds = %while.cond
  %best37 = load i64, ptr %best, align 8, !dbg !280, !tbaa !8
  ret i64 %best37, !dbg !280

then:                                             ; preds = %while.body
  %dotted_use6 = load i64, ptr %dotted_use, align 8, !dbg !278, !tbaa !8
  %streq = call i64 @str_eq(i64 %dotted_use6, i64 %tget), !dbg !278
  %cond7 = trunc i64 %streq to i1, !dbg !278
  br i1 %cond7, label %then8, label %else9, !dbg !278

else:                                             ; preds = %while.body
  br label %merge, !dbg !281

merge:                                            ; preds = %else, %merge10
  %ifval35 = phi i64 [ %ifval34, %merge10 ], [ 0, %else ], !dbg !281
  %i36 = load i64, ptr %i, align 8, !dbg !282, !tbaa !8
  %add = add i64 %i36, 1, !dbg !282
  store i64 %add, ptr %i, align 8, !dbg !282, !tbaa !8
  br label %while.cond, !dbg !282

then8:                                            ; preds = %then
  %i11 = load i64, ptr %i, align 8, !dbg !283, !tbaa !8
  store i64 %i11, ptr %best, align 8, !dbg !283, !tbaa !8
  store i64 %call, ptr %best_len, align 8, !dbg !284, !tbaa !8
  br label %merge10, !dbg !284

else9:                                            ; preds = %then
  %dotted_use12 = load i64, ptr %dotted_use, align 8, !dbg !284, !tbaa !8
  %call13 = call i64 @len(i64 %dotted_use12), !dbg !284
  %gt14 = icmp sgt i64 %call13, %call, !dbg !284
  %gt.i6415 = zext i1 %gt14 to i64, !dbg !284
  %cond16 = trunc i64 %gt.i6415 to i1, !dbg !284
  br i1 %cond16, label %then17, label %else18, !dbg !284

merge10:                                          ; preds = %merge19, %then8
  %ifval34 = phi i64 [ %call, %then8 ], [ %ifval33, %merge19 ], !dbg !281
  br label %merge, !dbg !281

then17:                                           ; preds = %else9
  %dotted_use20 = load i64, ptr %dotted_use, align 8, !dbg !284, !tbaa !8
  %call21 = call i64 @starts_with(i64 %dotted_use20, i64 %tget), !dbg !284
  %cond22 = trunc i64 %call21 to i1, !dbg !284
  br i1 %cond22, label %then23, label %else24, !dbg !284

else18:                                           ; preds = %else9
  br label %merge19, !dbg !281

merge19:                                          ; preds = %else18, %merge25
  %ifval33 = phi i64 [ %ifval32, %merge25 ], [ 0, %else18 ], !dbg !281
  br label %merge10, !dbg !281

then23:                                           ; preds = %then17
  %dotted_use26 = load i64, ptr %dotted_use, align 8, !dbg !284, !tbaa !8
  %chr = call i64 @byte_at(i64 %dotted_use26, i64 %call), !dbg !284
  %eq = icmp eq i64 %chr, 46, !dbg !284
  %eq.i64 = zext i1 %eq to i64, !dbg !284
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !284
  br i1 %cond27, label %then28, label %else29, !dbg !284

else24:                                           ; preds = %then17
  br label %merge25, !dbg !281

merge25:                                          ; preds = %else24, %merge30
  %ifval32 = phi i64 [ %ifval, %merge30 ], [ 0, %else24 ], !dbg !281
  br label %merge19, !dbg !281

then28:                                           ; preds = %then23
  %i31 = load i64, ptr %i, align 8, !dbg !285, !tbaa !8
  store i64 %i31, ptr %best, align 8, !dbg !285, !tbaa !8
  store i64 %call, ptr %best_len, align 8, !dbg !281, !tbaa !8
  br label %merge30, !dbg !281

else29:                                           ; preds = %then23
  br label %merge30, !dbg !281

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %call, %then28 ], [ 0, %else29 ], !dbg !281
  br label %merge25, !dbg !281
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/manifest_parse.vl", directory: ".")
!2 = distinct !DISubprogram(name: "empty_result", linkageName: "empty_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 70, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "mp_concat", linkageName: "mp_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 92, column: 45, scope: !6)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = distinct !DISubprogram(name: "opt_string", linkageName: "opt_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 99, column: 26, scope: !12)
!14 = !DILocation(line: 98, column: 29, scope: !12)
!15 = distinct !DISubprogram(name: "first_string", linkageName: "first_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "a", scope: !15, file: !1, line: 105, type: !18)
!18 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!19 = !DILocation(line: 105, column: 5, scope: !15)
!20 = !DILocation(line: 105, scope: !15)
!21 = !DILocation(line: 106, column: 18, scope: !15)
!22 = !DILocation(line: 107, column: 5, scope: !15)
!23 = distinct !DISubprogram(name: "starts_with", linkageName: "starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26}
!25 = !DILocalVariable(name: "pl", scope: !23, file: !1, line: 111, type: !18)
!26 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 113, type: !18)
!27 = !DILocation(line: 111, column: 5, scope: !23)
!28 = !DILocation(line: 111, scope: !23)
!29 = !DILocation(line: 112, column: 23, scope: !23)
!30 = !DILocation(line: 113, column: 5, scope: !23)
!31 = !DILocation(line: 113, scope: !23)
!32 = !DILocation(line: 114, column: 5, scope: !23)
!33 = !DILocation(line: 118, column: 5, scope: !23)
!34 = !DILocation(line: 115, column: 32, scope: !23)
!35 = !DILocation(line: 116, column: 11, scope: !23)
!36 = distinct !DISubprogram(name: "index_of_dot", linkageName: "index_of_dot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38}
!38 = !DILocalVariable(name: "i", scope: !36, file: !1, line: 123, type: !18)
!39 = !DILocation(line: 123, column: 5, scope: !36)
!40 = !DILocation(line: 123, scope: !36)
!41 = !DILocation(line: 124, column: 5, scope: !36)
!42 = !DILocation(line: 128, column: 5, scope: !36)
!43 = !DILocation(line: 125, column: 25, scope: !36)
!44 = !DILocation(line: 126, column: 11, scope: !36)
!45 = distinct !DISubprogram(name: "dep_index", linkageName: "dep_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48}
!47 = !DILocalVariable(name: "xs", scope: !45, file: !1, line: 133, type: !18)
!48 = !DILocalVariable(name: "i", scope: !45, file: !1, line: 134, type: !18)
!49 = !DILocation(line: 133, column: 5, scope: !45)
!50 = !DILocation(line: 133, scope: !45)
!51 = !DILocation(line: 134, column: 5, scope: !45)
!52 = !DILocation(line: 134, scope: !45)
!53 = !DILocation(line: 135, column: 5, scope: !45)
!54 = !DILocation(line: 139, column: 5, scope: !45)
!55 = !DILocation(line: 136, column: 28, scope: !45)
!56 = !DILocation(line: 137, column: 11, scope: !45)
!57 = distinct !DISubprogram(name: "collect_section", linkageName: "collect_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = distinct !DISubprogram(name: "collect_section_filtered", linkageName: "collect_section_filtered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74}
!60 = !DILocalVariable(name: "all_keys", scope: !58, file: !1, line: 165, type: !18)
!61 = !DILocalVariable(name: "pl", scope: !58, file: !1, line: 166, type: !18)
!62 = !DILocalVariable(name: "unique", scope: !58, file: !1, line: 167, type: !18)
!63 = !DILocalVariable(name: "i", scope: !58, file: !1, line: 168, type: !18)
!64 = !DILocalVariable(name: "k", scope: !58, file: !1, line: 170, type: !18)
!65 = !DILocalVariable(name: "rest", scope: !58, file: !1, line: 172, type: !18)
!66 = !DILocalVariable(name: "skip", scope: !58, file: !1, line: 173, type: !18)
!67 = !DILocalVariable(name: "dep_name", scope: !58, file: !1, line: 180, type: !18)
!68 = !DILocalVariable(name: "last_dot", scope: !58, file: !1, line: 181, type: !18)
!69 = !DILocalVariable(name: "tail", scope: !58, file: !1, line: 183, type: !18)
!70 = !DILocalVariable(name: "j", scope: !58, file: !1, line: 199, type: !18)
!71 = !DILocalVariable(name: "dep_name", scope: !58, file: !1, line: 201, type: !18)
!72 = !DILocalVariable(name: "inline_v", scope: !58, file: !1, line: 202, type: !18)
!73 = !DILocalVariable(name: "version_req", scope: !58, file: !1, line: 203, type: !18)
!74 = !DILocalVariable(name: "path_val", scope: !58, file: !1, line: 207, type: !18)
!75 = !DILocation(line: 165, column: 5, scope: !58)
!76 = !DILocation(line: 165, scope: !58)
!77 = !DILocation(line: 166, column: 5, scope: !58)
!78 = !DILocation(line: 166, scope: !58)
!79 = !DILocation(line: 167, column: 5, scope: !58)
!80 = !DILocation(line: 167, scope: !58)
!81 = !DILocation(line: 168, column: 5, scope: !58)
!82 = !DILocation(line: 168, scope: !58)
!83 = !DILocation(line: 169, column: 5, scope: !58)
!84 = !DILocation(line: 170, column: 9, scope: !58)
!85 = !DILocation(line: 170, scope: !58)
!86 = !DILocation(line: 199, column: 5, scope: !58)
!87 = !DILocation(line: 199, scope: !58)
!88 = !DILocation(line: 200, column: 5, scope: !58)
!89 = !DILocation(line: 172, column: 13, scope: !58)
!90 = !DILocation(line: 172, scope: !58)
!91 = !DILocation(line: 173, column: 13, scope: !58)
!92 = !DILocation(line: 173, scope: !58)
!93 = !DILocation(line: 185, column: 34, scope: !58)
!94 = !DILocation(line: 197, column: 11, scope: !58)
!95 = !DILocation(line: 176, column: 26, scope: !58)
!96 = !DILocation(line: 180, column: 17, scope: !58)
!97 = !DILocation(line: 180, scope: !58)
!98 = !DILocation(line: 181, column: 17, scope: !58)
!99 = !DILocation(line: 181, scope: !58)
!100 = !DILocation(line: 183, column: 21, scope: !58)
!101 = !DILocation(line: 183, scope: !58)
!102 = !{!103, !103, i64 0}
!103 = !{!"vela_ptr", !10, i64 0}
!104 = !DILocation(line: 201, column: 9, scope: !58)
!105 = !DILocation(line: 201, scope: !58)
!106 = !DILocation(line: 202, column: 9, scope: !58)
!107 = !DILocation(line: 202, scope: !58)
!108 = !DILocation(line: 203, column: 9, scope: !58)
!109 = !DILocation(line: 203, scope: !58)
!110 = !DILocation(line: 212, column: 11, scope: !58)
!111 = !DILocation(line: 205, column: 25, scope: !58)
!112 = !DILocation(line: 207, column: 9, scope: !58)
!113 = !DILocation(line: 207, scope: !58)
!114 = distinct !DISubprogram(name: "last_index_of_dot", linkageName: "last_index_of_dot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116}
!116 = !DILocalVariable(name: "i", scope: !114, file: !1, line: 226, type: !18)
!117 = !DILocation(line: 222, column: 5, scope: !118)
!118 = distinct !DISubprogram(name: "name_in_list", linkageName: "name_in_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120}
!120 = !DILocalVariable(name: "i", scope: !118, file: !1, line: 217, type: !18)
!121 = !DILocation(line: 226, column: 5, scope: !114)
!122 = !DILocation(line: 226, scope: !114)
!123 = !DILocation(line: 227, column: 5, scope: !114)
!124 = !DILocation(line: 231, column: 5, scope: !114)
!125 = !DILocation(line: 228, column: 25, scope: !114)
!126 = !DILocation(line: 229, column: 11, scope: !114)
!127 = !DILocation(line: 217, column: 5, scope: !118)
!128 = !DILocation(line: 217, scope: !118)
!129 = !DILocation(line: 218, column: 5, scope: !118)
!130 = !DILocation(line: 219, column: 28, scope: !118)
!131 = !DILocation(line: 220, column: 11, scope: !118)
!132 = distinct !DISubprogram(name: "collect_features", linkageName: "collect_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !133)
!133 = !{!134, !135, !136, !137, !138, !139, !140}
!134 = !DILocalVariable(name: "all_keys", scope: !132, file: !1, line: 237, type: !18)
!135 = !DILocalVariable(name: "prefix", scope: !132, file: !1, line: 238, type: !18)
!136 = !DILocalVariable(name: "pl", scope: !132, file: !1, line: 239, type: !18)
!137 = !DILocalVariable(name: "i", scope: !132, file: !1, line: 240, type: !18)
!138 = !DILocalVariable(name: "k", scope: !132, file: !1, line: 242, type: !18)
!139 = !DILocalVariable(name: "dot", scope: !132, file: !1, line: 244, type: !18)
!140 = !DILocalVariable(name: "feat", scope: !132, file: !1, line: 245, type: !18)
!141 = !DILocation(line: 237, column: 5, scope: !132)
!142 = !DILocation(line: 237, scope: !132)
!143 = !DILocation(line: 238, column: 5, scope: !132)
!144 = !DILocation(line: 238, scope: !132)
!145 = !DILocation(line: 239, column: 5, scope: !132)
!146 = !DILocation(line: 239, scope: !132)
!147 = !DILocation(line: 240, column: 5, scope: !132)
!148 = !DILocation(line: 240, scope: !132)
!149 = !DILocation(line: 241, column: 5, scope: !132)
!150 = !DILocation(line: 242, column: 9, scope: !132)
!151 = !DILocation(line: 242, scope: !132)
!152 = !DILocation(line: 260, column: 11, scope: !132)
!153 = !DILocation(line: 244, column: 13, scope: !132)
!154 = !DILocation(line: 244, scope: !132)
!155 = !DILocation(line: 245, column: 13, scope: !132)
!156 = !DILocation(line: 245, scope: !132)
!157 = !DILocation(line: 249, column: 22, scope: !132)
!158 = !DILocation(line: 247, column: 22, scope: !132)
!159 = distinct !DISubprogram(name: "feature_known", linkageName: "feature_known", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162}
!161 = !DILocalVariable(name: "xs", scope: !159, file: !1, line: 265, type: !18)
!162 = !DILocalVariable(name: "i", scope: !159, file: !1, line: 266, type: !18)
!163 = !DILocation(line: 265, column: 5, scope: !159)
!164 = !DILocation(line: 265, scope: !159)
!165 = !DILocation(line: 266, column: 5, scope: !159)
!166 = !DILocation(line: 266, scope: !159)
!167 = !DILocation(line: 267, column: 5, scope: !159)
!168 = !DILocation(line: 271, column: 5, scope: !159)
!169 = !DILocation(line: 268, column: 28, scope: !159)
!170 = !DILocation(line: 269, column: 11, scope: !159)
!171 = distinct !DISubprogram(name: "parse_manifest_from_text", linkageName: "parse_manifest_from_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175}
!173 = !DILocalVariable(name: "r", scope: !171, file: !1, line: 277, type: !18)
!174 = !DILocalVariable(name: "doc", scope: !171, file: !1, line: 278, type: !18)
!175 = !DILocalVariable(name: "err", scope: !171, file: !1, line: 279, type: !18)
!176 = !DILocation(line: 277, column: 5, scope: !171)
!177 = !DILocation(line: 277, scope: !171)
!178 = !DILocation(line: 278, column: 5, scope: !171)
!179 = !DILocation(line: 278, scope: !171)
!180 = !DILocation(line: 279, column: 5, scope: !171)
!181 = !DILocation(line: 279, scope: !171)
!182 = !DILocation(line: 281, column: 22, scope: !171)
!183 = !DILocation(line: 282, column: 21, scope: !171)
!184 = !DILocation(line: 283, column: 21, scope: !171)
!185 = !DILocation(line: 284, column: 9, scope: !171)
!186 = !DILocation(line: 288, column: 19, scope: !171)
!187 = !DILocation(line: 291, column: 23, scope: !171)
!188 = !DILocation(line: 293, column: 15, scope: !171)
!189 = !DILocation(line: 294, column: 19, scope: !171)
!190 = !DILocation(line: 295, column: 15, scope: !171)
!191 = !DILocation(line: 296, column: 20, scope: !171)
!192 = !DILocation(line: 298, column: 24, scope: !171)
!193 = !DILocation(line: 302, column: 20, scope: !171)
!194 = !DILocation(line: 305, column: 20, scope: !171)
!195 = !DILocation(line: 319, column: 10, scope: !171)
!196 = !DILocation(line: 320, column: 5, scope: !171)
!197 = distinct !DISubprogram(name: "collect_plain_deps", linkageName: "collect_plain_deps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!198 = distinct !DISubprogram(name: "read_manifest_from_path", linkageName: "read_manifest_from_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201}
!200 = !DILocalVariable(name: "rd", scope: !198, file: !1, line: 331, type: !18)
!201 = !DILocalVariable(name: "r", scope: !198, file: !1, line: 333, type: !18)
!202 = !DILocation(line: 331, column: 5, scope: !198)
!203 = !DILocation(line: 331, scope: !198)
!204 = !DILocation(line: 333, column: 9, scope: !198)
!205 = !DILocation(line: 333, scope: !198)
!206 = !DILocation(line: 334, column: 21, scope: !198)
!207 = !DILocation(line: 335, column: 22, scope: !198)
!208 = !DILocation(line: 336, column: 21, scope: !198)
!209 = !DILocation(line: 337, column: 9, scope: !198)
!210 = !DILocation(line: 339, column: 5, scope: !198)
!211 = distinct !DISubprogram(name: "manifest_parse_ok", linkageName: "manifest_parse_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = distinct !DISubprogram(name: "manifest_parse_error_msg", linkageName: "manifest_parse_error_msg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!213 = distinct !DISubprogram(name: "manifest_parse_error_line", linkageName: "manifest_parse_error_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!214 = distinct !DISubprogram(name: "manifest_parse_error_col", linkageName: "manifest_parse_error_col", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!215 = distinct !DISubprogram(name: "manifest_parse_module_path", linkageName: "manifest_parse_module_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = distinct !DISubprogram(name: "manifest_parse_version", linkageName: "manifest_parse_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!217 = distinct !DISubprogram(name: "manifest_parse_description", linkageName: "manifest_parse_description", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = distinct !DISubprogram(name: "manifest_parse_license", linkageName: "manifest_parse_license", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!219 = distinct !DISubprogram(name: "manifest_parse_vela_version", linkageName: "manifest_parse_vela_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!220 = distinct !DISubprogram(name: "manifest_parse_build_target", linkageName: "manifest_parse_build_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!221 = distinct !DISubprogram(name: "manifest_parse_registry_url", linkageName: "manifest_parse_registry_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = distinct !DISubprogram(name: "manifest_parse_dep_count", linkageName: "manifest_parse_dep_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!223 = distinct !DISubprogram(name: "manifest_parse_dep_name", linkageName: "manifest_parse_dep_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225}
!225 = !DILocalVariable(name: "xs", scope: !223, file: !1, line: 360, type: !18)
!226 = !DILocation(line: 360, column: 5, scope: !223)
!227 = !DILocation(line: 360, scope: !223)
!228 = !DILocation(line: 361, column: 33, scope: !223)
!229 = !DILocation(line: 362, column: 5, scope: !223)
!230 = distinct !DISubprogram(name: "manifest_parse_dep_version", linkageName: "manifest_parse_dep_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232}
!232 = !DILocalVariable(name: "xs", scope: !230, file: !1, line: 366, type: !18)
!233 = !DILocation(line: 366, column: 5, scope: !230)
!234 = !DILocation(line: 366, scope: !230)
!235 = !DILocation(line: 367, column: 33, scope: !230)
!236 = !DILocation(line: 368, column: 5, scope: !230)
!237 = distinct !DISubprogram(name: "manifest_parse_dep_kind", linkageName: "manifest_parse_dep_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239}
!239 = !DILocalVariable(name: "xs", scope: !237, file: !1, line: 372, type: !18)
!240 = !DILocation(line: 372, column: 5, scope: !237)
!241 = !DILocation(line: 372, scope: !237)
!242 = !DILocation(line: 373, column: 33, scope: !237)
!243 = !DILocation(line: 374, column: 5, scope: !237)
!244 = distinct !DISubprogram(name: "manifest_parse_dep_path", linkageName: "manifest_parse_dep_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !245)
!245 = !{!246}
!246 = !DILocalVariable(name: "xs", scope: !244, file: !1, line: 378, type: !18)
!247 = !DILocation(line: 378, column: 5, scope: !244)
!248 = !DILocation(line: 378, scope: !244)
!249 = !DILocation(line: 379, column: 33, scope: !244)
!250 = !DILocation(line: 380, column: 5, scope: !244)
!251 = distinct !DISubprogram(name: "manifest_parse_feature_count", linkageName: "manifest_parse_feature_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!252 = distinct !DISubprogram(name: "manifest_parse_feature_at", linkageName: "manifest_parse_feature_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !253)
!253 = !{!254}
!254 = !DILocalVariable(name: "xs", scope: !252, file: !1, line: 385, type: !18)
!255 = !DILocation(line: 385, column: 5, scope: !252)
!256 = !DILocation(line: 385, scope: !252)
!257 = !DILocation(line: 386, column: 33, scope: !252)
!258 = !DILocation(line: 387, column: 5, scope: !252)
!259 = distinct !DISubprogram(name: "manifest_parse_match_use", linkageName: "manifest_parse_match_use", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261, !262, !263, !264, !265, !266}
!261 = !DILocalVariable(name: "xs", scope: !259, file: !1, line: 395, type: !18)
!262 = !DILocalVariable(name: "best", scope: !259, file: !1, line: 396, type: !18)
!263 = !DILocalVariable(name: "best_len", scope: !259, file: !1, line: 397, type: !18)
!264 = !DILocalVariable(name: "i", scope: !259, file: !1, line: 398, type: !18)
!265 = !DILocalVariable(name: "name", scope: !259, file: !1, line: 400, type: !18)
!266 = !DILocalVariable(name: "nl", scope: !259, file: !1, line: 401, type: !18)
!267 = !DILocation(line: 395, column: 5, scope: !259)
!268 = !DILocation(line: 395, scope: !259)
!269 = !DILocation(line: 396, column: 5, scope: !259)
!270 = !DILocation(line: 396, scope: !259)
!271 = !DILocation(line: 397, column: 5, scope: !259)
!272 = !DILocation(line: 397, scope: !259)
!273 = !DILocation(line: 398, column: 5, scope: !259)
!274 = !DILocation(line: 398, scope: !259)
!275 = !DILocation(line: 399, column: 5, scope: !259)
!276 = !DILocation(line: 400, column: 9, scope: !259)
!277 = !DILocation(line: 400, scope: !259)
!278 = !DILocation(line: 401, column: 9, scope: !259)
!279 = !DILocation(line: 401, scope: !259)
!280 = !DILocation(line: 419, column: 5, scope: !259)
!281 = !DILocation(line: 411, column: 38, scope: !259)
!282 = !DILocation(line: 417, column: 11, scope: !259)
!283 = !DILocation(line: 404, column: 22, scope: !259)
!284 = !DILocation(line: 405, column: 26, scope: !259)
!285 = !DILocation(line: 410, column: 34, scope: !259)
