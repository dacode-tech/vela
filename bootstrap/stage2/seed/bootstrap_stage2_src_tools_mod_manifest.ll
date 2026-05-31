; ModuleID = 'bootstrap/stage2/src/tools/mod/manifest.vl'
source_filename = "bootstrap/stage2/src/tools/mod/manifest.vl"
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
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"normal\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"dev\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"build\00" }>
@.vstr.13 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"optional\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.15 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"module path is empty\00" }>
@.vstr.16 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"module path contains spaces\00" }>
@.vstr.17 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"module path contains uppercase\00" }>
@.vstr.18 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"module path must contain at least one dot\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"version has empty pre-release\00" }>
@.vstr.22 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"version has empty build metadata\00" }>
@.vstr.23 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"build metadata has invalid char\00" }>
@.vstr.24 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"version has empty pre-release\00" }>
@.vstr.25 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"pre-release has invalid char\00" }>
@.vstr.26 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"build metadata has invalid char\00" }>
@.vstr.27 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"version has empty pre-release\00" }>
@.vstr.28 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"version has empty build metadata\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"version is empty\00" }>
@.vstr.31 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"version has empty numeric part\00" }>
@.vstr.32 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"version has too many dots\00" }>
@.vstr.33 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"version contains invalid character\00" }>
@.vstr.34 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"version must be in N.N.N format\00" }>
@.vstr.35 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"version has empty patch\00" }>
@.vstr.36 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"module_path is required\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"version is required\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"dep_versions length mismatch\00" }>
@.vstr.41 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"dep_kinds length mismatch\00" }>
@.vstr.42 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"dep_paths length mismatch\00" }>
@.vstr.43 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"dependency name cannot be empty\00" }>
@.vstr.44 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"duplicate dependency: \00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" (path: \00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.50 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.51 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" (git: \00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.54 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.55 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.57 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"[module]\0A\00" }>
@.vstr.58 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"path = \22\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.60 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"version = \22\00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.62 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela_version = \22\00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.64 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"description = \22\00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.66 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"license = \22\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.68 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"build_target = \22\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.70 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"\0A[dependencies]\0A\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" = \22\00" }>
@.vstr.72 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\22 (\00" }>
@.vstr.73 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c")\0A\00" }>
@.vstr.74 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.75 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.76 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" deps)\00" }>

declare i64 @println(i64)

define i64 @DepKind.DepNormal() {
entry:
  ret i64 0
}

define i64 @DepKind.DepDev() {
entry:
  ret i64 1
}

define i64 @DepKind.DepBuild() {
entry:
  ret i64 2
}

define i64 @DepKind.DepOptional() {
entry:
  ret i64 3
}

define i64 @Dependency.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @Dependency.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_version_req(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %version_req = load i64, ptr %f.ptr, align 8
  ret i64 %version_req
}

define i64 @Dependency.__field_set_version_req(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @Dependency.__field_set_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_git_url(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %git_url = load i64, ptr %f.ptr, align 8
  ret i64 %git_url
}

define i64 @Dependency.__field_set_git_url(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_git_rev(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %git_rev = load i64, ptr %f.ptr, align 8
  ret i64 %git_rev
}

define i64 @Dependency.__field_set_git_rev(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @Dependency.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_features(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %features = load i64, ptr %f.ptr, align 8
  ret i64 %features
}

define i64 @Dependency.__field_set_features(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_optional(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %optional = load i64, ptr %f.ptr, align 8
  ret i64 %optional
}

define i64 @Dependency.__field_set_optional(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_module_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %module_path = load i64, ptr %f.ptr, align 8
  ret i64 %module_path
}

define i64 @ModuleManifest.__field_set_module_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @ModuleManifest.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_vela_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %vela_version = load i64, ptr %f.ptr, align 8
  ret i64 %vela_version
}

define i64 @ModuleManifest.__field_set_vela_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @ModuleManifest.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_license(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %license = load i64, ptr %f.ptr, align 8
  ret i64 %license
}

define i64 @ModuleManifest.__field_set_license(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_authors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %authors = load i64, ptr %f.ptr, align 8
  ret i64 %authors
}

define i64 @ModuleManifest.__field_set_authors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_dependencies(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %dependencies = load i64, ptr %f.ptr, align 8
  ret i64 %dependencies
}

define i64 @ModuleManifest.__field_set_dependencies(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_dep_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %dep_versions = load i64, ptr %f.ptr, align 8
  ret i64 %dep_versions
}

define i64 @ModuleManifest.__field_set_dep_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_dep_kinds(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %dep_kinds = load i64, ptr %f.ptr, align 8
  ret i64 %dep_kinds
}

define i64 @ModuleManifest.__field_set_dep_kinds(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_dep_paths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %dep_paths = load i64, ptr %f.ptr, align 8
  ret i64 %dep_paths
}

define i64 @ModuleManifest.__field_set_dep_paths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_build_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %build_target = load i64, ptr %f.ptr, align 8
  ret i64 %build_target
}

define i64 @ModuleManifest.__field_set_build_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_features(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %features = load i64, ptr %f.ptr, align 8
  ret i64 %features
}

define i64 @ModuleManifest.__field_set_features(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_default_features(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %default_features = load i64, ptr %f.ptr, align 8
  ret i64 %default_features
}

define i64 @ModuleManifest.__field_set_default_features(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestError.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @ManifestError.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestError.__field_get_column(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %column = load i64, ptr %f.ptr, align 8
  ret i64 %column
}

define i64 @ManifestError.__field_set_column(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @ManifestError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestError.__field_get_field(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %field = load i64, ptr %f.ptr, align 8
  ret i64 %field
}

define i64 @ManifestError.__field_set_field(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @is_digit(i64 %0) !dbg !2 {
entry:
  %b = alloca i64, align 8
  store i64 %0, ptr %b, align 8
  %b1 = load i64, ptr %b, align 8, !tbaa !5
  %ge = icmp sge i64 %b1, 48
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !tbaa !5
  %le = icmp sle i64 %b2, 57
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !9
  ret i64 0, !dbg !10

then4:                                            ; preds = %then
  ret i64 1, !dbg !9

else5:                                            ; preds = %then
  br label %merge6, !dbg !9

merge6:                                           ; preds = %else5
  br label %merge, !dbg !9
}

define internal i64 @is_upper(i64 %0) !dbg !11 {
entry:
  %b = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %b, align 8, !dbg !10
  %b1 = load i64, ptr %b, align 8, !dbg !10, !tbaa !5
  %ge = icmp sge i64 %b1, 65, !dbg !10
  %ge.i64 = zext i1 %ge to i64, !dbg !10
  %cond = trunc i64 %ge.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !10, !tbaa !5
  %le = icmp sle i64 %b2, 90, !dbg !10
  %le.i64 = zext i1 %le to i64, !dbg !10
  %cond3 = trunc i64 %le.i64 to i1, !dbg !10
  br i1 %cond3, label %then4, label %else5, !dbg !10

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !12
  ret i64 0, !dbg !13

then4:                                            ; preds = %then
  ret i64 1, !dbg !12

else5:                                            ; preds = %then
  br label %merge6, !dbg !12

merge6:                                           ; preds = %else5
  br label %merge, !dbg !12
}

define internal i64 @is_sfx_char(i64 %0, i64 %1) !dbg !14 {
entry:
  %b = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %b, align 8, !dbg !13
  %hyp = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %hyp, align 8, !dbg !13
  %b1 = load i64, ptr %b, align 8, !dbg !13, !tbaa !5
  %call = call i64 @is_digit(i64 %b1), !dbg !13
  %cond = trunc i64 %call to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  ret i64 1, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !15, !tbaa !5
  %call3 = call i64 @is_upper(i64 %b2), !dbg !15
  %cond4 = trunc i64 %call3 to i1, !dbg !15
  br i1 %cond4, label %then5, label %else6, !dbg !15

then5:                                            ; preds = %merge
  ret i64 1, !dbg !16

else6:                                            ; preds = %merge
  br label %merge7, !dbg !16

merge7:                                           ; preds = %else6
  %b8 = load i64, ptr %b, align 8, !dbg !16, !tbaa !5
  %ge = icmp sge i64 %b8, 97, !dbg !16
  %ge.i64 = zext i1 %ge to i64, !dbg !16
  %cond9 = trunc i64 %ge.i64 to i1, !dbg !16
  br i1 %cond9, label %then10, label %else11, !dbg !16

then10:                                           ; preds = %merge7
  %b13 = load i64, ptr %b, align 8, !dbg !16, !tbaa !5
  %le = icmp sle i64 %b13, 122, !dbg !16
  %le.i64 = zext i1 %le to i64, !dbg !16
  %cond14 = trunc i64 %le.i64 to i1, !dbg !16
  br i1 %cond14, label %then15, label %else16, !dbg !16

else11:                                           ; preds = %merge7
  br label %merge12, !dbg !17

merge12:                                          ; preds = %else11, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 0, %else11 ], !dbg !17
  %b18 = load i64, ptr %b, align 8, !dbg !17, !tbaa !5
  %eq = icmp eq i64 %b18, 46, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond19, label %then20, label %else21, !dbg !17

then15:                                           ; preds = %then10
  ret i64 1, !dbg !17

else16:                                           ; preds = %then10
  br label %merge17, !dbg !17

merge17:                                          ; preds = %else16
  br label %merge12, !dbg !17

then20:                                           ; preds = %merge12
  ret i64 1, !dbg !18

else21:                                           ; preds = %merge12
  br label %merge22, !dbg !18

merge22:                                          ; preds = %else21
  %b23 = load i64, ptr %b, align 8, !dbg !18, !tbaa !5
  %eq24 = icmp eq i64 %b23, 45, !dbg !18
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !18
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !18
  br i1 %cond26, label %then27, label %else28, !dbg !18

then27:                                           ; preds = %merge22
  %hyp30 = load i64, ptr %hyp, align 8, !dbg !19, !tbaa !5
  ret i64 %hyp30, !dbg !19

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !19

merge29:                                          ; preds = %else28
  ret i64 0, !dbg !20
}

define internal i64 @str_has(i64 %0, i64 %1) !dbg !21 {
entry:
  %haystack = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %haystack, align 8, !dbg !20
  %needle = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %needle, align 8, !dbg !20
  %needle1 = load i64, ptr %needle, align 8, !dbg !20, !tbaa !5
  %call = call i64 @len(i64 %needle1), !dbg !20
  %eq = icmp eq i64 %call, 0, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret i64 1, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !28, !tbaa !5
  %call3 = call i64 @len(i64 %haystack2), !dbg !28
  %needle4 = load i64, ptr %needle, align 8, !dbg !28, !tbaa !5
  %call5 = call i64 @len(i64 %needle4), !dbg !28
  %lt = icmp slt i64 %call3, %call5, !dbg !28
  %lt.i64 = zext i1 %lt to i64, !dbg !28
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !28
  br i1 %cond6, label %then7, label %else8, !dbg !28

then7:                                            ; preds = %merge
  ret i64 0, !dbg !29

else8:                                            ; preds = %merge
  br label %merge9, !dbg !29

merge9:                                           ; preds = %else8
  %i = alloca i64, align 8, !dbg !30
  store i64 0, ptr %i, align 8, !dbg !30, !tbaa !5
    #dbg_declare(ptr %i, !23, !DIExpression(), !31)
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !32, !tbaa !5
  %call11 = call i64 @len(i64 %haystack10), !dbg !32
  %needle12 = load i64, ptr %needle, align 8, !dbg !32, !tbaa !5
  %call13 = call i64 @len(i64 %needle12), !dbg !32
  %sub = sub i64 %call11, %call13, !dbg !32
  %add = add i64 %sub, 1, !dbg !32
  %limit = alloca i64, align 8, !dbg !32
  store i64 %add, ptr %limit, align 8, !dbg !32
    #dbg_declare(ptr %limit, !25, !DIExpression(), !33)
  br label %while.cond, !dbg !34

while.cond:                                       ; preds = %merge46, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !34, !tbaa !5
  %lt15 = icmp slt i64 %i14, %add, !dbg !34
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !34
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !34
  br i1 %cond17, label %while.body, label %while.end, !dbg !34

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !35
  store i64 1, ptr %ok, align 8, !dbg !35, !tbaa !5
    #dbg_declare(ptr %ok, !26, !DIExpression(), !36)
  %j = alloca i64, align 8, !dbg !37
  store i64 0, ptr %j, align 8, !dbg !37, !tbaa !5
    #dbg_declare(ptr %j, !27, !DIExpression(), !38)
  br label %while.cond18, !dbg !39

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !40

while.cond18:                                     ; preds = %merge37, %while.body
  %j21 = load i64, ptr %j, align 8, !dbg !39, !tbaa !5
  %needle22 = load i64, ptr %needle, align 8, !dbg !39, !tbaa !5
  %call23 = call i64 @len(i64 %needle22), !dbg !39
  %lt24 = icmp slt i64 %j21, %call23, !dbg !39
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !39
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !39
  br i1 %cond26, label %while.body19, label %while.end20, !dbg !39

while.body19:                                     ; preds = %while.cond18
  %haystack27 = load i64, ptr %haystack, align 8, !dbg !39, !tbaa !5
  %i28 = load i64, ptr %i, align 8, !dbg !39, !tbaa !5
  %j29 = load i64, ptr %j, align 8, !dbg !39, !tbaa !5
  %add30 = add i64 %i28, %j29, !dbg !39
  %chr = call i64 @byte_at(i64 %haystack27, i64 %add30), !dbg !39
  %needle31 = load i64, ptr %needle, align 8, !dbg !39, !tbaa !5
  %j32 = load i64, ptr %j, align 8, !dbg !39, !tbaa !5
  %chr33 = call i64 @byte_at(i64 %needle31, i64 %j32), !dbg !39
  %ne = icmp ne i64 %chr, %chr33, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  %cond34 = trunc i64 %ne.i64 to i1, !dbg !39
  br i1 %cond34, label %then35, label %else36, !dbg !39

while.end20:                                      ; preds = %while.cond18
  %ok42 = load i64, ptr %ok, align 8, !dbg !41, !tbaa !5
  %cond43 = trunc i64 %ok42 to i1, !dbg !41
  br i1 %cond43, label %then44, label %else45, !dbg !41

then35:                                           ; preds = %while.body19
  store i64 0, ptr %ok, align 8, !dbg !42, !tbaa !5
  %needle38 = load i64, ptr %needle, align 8, !dbg !43, !tbaa !5
  %call39 = call i64 @len(i64 %needle38), !dbg !43
  store i64 %call39, ptr %j, align 8, !dbg !43, !tbaa !5
  br label %merge37, !dbg !43

else36:                                           ; preds = %while.body19
  br label %merge37, !dbg !43

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !43
  %j40 = load i64, ptr %j, align 8, !dbg !41, !tbaa !5
  %add41 = add i64 %j40, 1, !dbg !41
  store i64 %add41, ptr %j, align 8, !dbg !41, !tbaa !5
  br label %while.cond18, !dbg !41

then44:                                           ; preds = %while.end20
  ret i64 1, !dbg !44

else45:                                           ; preds = %while.end20
  br label %merge46, !dbg !44

merge46:                                          ; preds = %else45
  %i47 = load i64, ptr %i, align 8, !dbg !45, !tbaa !5
  %add48 = add i64 %i47, 1, !dbg !45
  store i64 %add48, ptr %i, align 8, !dbg !45, !tbaa !5
  br label %while.cond, !dbg !45
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @new_dependency(i64 %0, i64 %1) !dbg !46 {
entry:
  %name = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %name, align 8, !dbg !40
  %version = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %version, align 8, !dbg !40
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %name1 = load i64, ptr %name, align 8, !dbg !47, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %name1, ptr %field, align 8, !dbg !47
  %version2 = load i64, ptr %version, align 8, !dbg !47, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %version2, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !47
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 0, ptr %field7, align 8, !dbg !47
  %call = call i64 @List.new(), !dbg !47
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !47
  store i64 %call, ptr %field8, align 8, !dbg !47
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !47
  store i64 0, ptr %field9, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  ret i64 %struct.i64, !dbg !47
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @new_manifest() !dbg !48 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !49
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !49
  %call = call i64 @List.new(), !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 %call, ptr %field5, align 8, !dbg !49
  %call6 = call i64 @List.new(), !dbg !49
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !49
  store i64 %call6, ptr %field7, align 8, !dbg !49
  %call8 = call i64 @List.new(), !dbg !49
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !49
  store i64 %call8, ptr %field9, align 8, !dbg !49
  %call10 = call i64 @List.new(), !dbg !49
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !49
  store i64 %call10, ptr %field11, align 8, !dbg !49
  %call12 = call i64 @List.new(), !dbg !49
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !49
  store i64 %call12, ptr %field13, align 8, !dbg !49
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !49
  %call15 = call i64 @List.new(), !dbg !49
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !49
  store i64 %call15, ptr %field16, align 8, !dbg !49
  %call17 = call i64 @List.new(), !dbg !49
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !49
  store i64 %call17, ptr %field18, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

define i64 @new_manifest_error(i64 %0) !dbg !50 {
entry:
  %message = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %message, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 0, ptr %field, align 8, !dbg !51
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 0, ptr %field1, align 8, !dbg !51
  %message2 = load i64, ptr %message, align 8, !dbg !51, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 %message2, ptr %field3, align 8, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  ret i64 %struct.i64, !dbg !51
}

define i64 @dep_kind_name(i64 %0) !dbg !52 {
entry:
  %k = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %k, align 8, !dbg !51
  %k1 = load i64, ptr %k, align 8, !dbg !51, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !51
  store i64 0, ptr %match.res, align 8, !dbg !51
  %tag = and i64 %k1, 255, !dbg !51
  %match.cmp = icmp eq i64 %tag, 0, !dbg !51
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !51

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !53
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !54

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !55

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !55
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !55

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !56

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !56
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !56

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !57

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !57
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !57

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !53
}

define i64 @dep_kind_from_int(i64 %0) !dbg !58 {
entry:
  %k = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %k, align 8, !dbg !54
  %k1 = load i64, ptr %k, align 8, !dbg !54, !tbaa !5
  %eq = icmp eq i64 %k1, 1, !dbg !54
  %eq.i64 = zext i1 %eq to i64, !dbg !54
  %cond = trunc i64 %eq.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret i64 1, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %k2 = load i64, ptr %k, align 8, !dbg !59, !tbaa !5
  %eq3 = icmp eq i64 %k2, 2, !dbg !59
  %eq.i644 = zext i1 %eq3 to i64, !dbg !59
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !59
  br i1 %cond5, label %then6, label %else7, !dbg !59

then6:                                            ; preds = %merge
  ret i64 2, !dbg !60

else7:                                            ; preds = %merge
  br label %merge8, !dbg !60

merge8:                                           ; preds = %else7
  %k9 = load i64, ptr %k, align 8, !dbg !60, !tbaa !5
  %eq10 = icmp eq i64 %k9, 3, !dbg !60
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !60
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !60
  br i1 %cond12, label %then13, label %else14, !dbg !60

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !61

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !61

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !62
}

define i64 @validate_module_path(i64 %0) !dbg !63 {
entry:
  %path = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %path, align 8, !dbg !62
  %path1 = load i64, ptr %path, align 8, !dbg !62, !tbaa !5
  %call = call i64 @len(i64 %path1), !dbg !62
  %eq = icmp eq i64 %call, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %has_dot = alloca i64, align 8, !dbg !69
  store i64 0, ptr %has_dot, align 8, !dbg !69, !tbaa !5
    #dbg_declare(ptr %has_dot, !65, !DIExpression(), !70)
  %i = alloca i64, align 8, !dbg !71
  store i64 0, ptr %i, align 8, !dbg !71, !tbaa !5
    #dbg_declare(ptr %i, !66, !DIExpression(), !72)
  br label %while.cond, !dbg !73

while.cond:                                       ; preds = %merge24, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !73, !tbaa !5
  %path3 = load i64, ptr %path, align 8, !dbg !73, !tbaa !5
  %call4 = call i64 @len(i64 %path3), !dbg !73
  %lt = icmp slt i64 %i2, %call4, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond5, label %while.body, label %while.end, !dbg !73

while.body:                                       ; preds = %while.cond
  %path6 = load i64, ptr %path, align 8, !dbg !74, !tbaa !5
  %i7 = load i64, ptr %i, align 8, !dbg !74, !tbaa !5
  %chr = call i64 @byte_at(i64 %path6, i64 %i7), !dbg !74
  %b = alloca i64, align 8, !dbg !74
  store i64 %chr, ptr %b, align 8, !dbg !74
    #dbg_declare(ptr %b, !67, !DIExpression(), !75)
  %eq8 = icmp eq i64 %chr, 46, !dbg !74
  %eq.i649 = zext i1 %eq8 to i64, !dbg !74
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !74
  br i1 %cond10, label %then11, label %else12, !dbg !74

while.end:                                        ; preds = %while.cond
  %has_dot26 = load i64, ptr %has_dot, align 8, !dbg !76, !tbaa !5
  %not.cmp = icmp eq i64 %has_dot26, 0, !dbg !76
  %not = zext i1 %not.cmp to i64, !dbg !76
  %cond27 = trunc i64 %not to i1, !dbg !76
  br i1 %cond27, label %then28, label %else29, !dbg !76

then11:                                           ; preds = %while.body
  store i64 1, ptr %has_dot, align 8, !dbg !77, !tbaa !5
  br label %merge13, !dbg !77

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !77

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ 1, %then11 ], [ 0, %else12 ], !dbg !77
  %eq14 = icmp eq i64 %chr, 32, !dbg !77
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !77
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !77
  br i1 %cond16, label %then17, label %else18, !dbg !77

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !78

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !78

merge19:                                          ; preds = %else18
  %call20 = call i64 @is_upper(i64 %chr), !dbg !78
  %cond21 = trunc i64 %call20 to i1, !dbg !78
  br i1 %cond21, label %then22, label %else23, !dbg !78

then22:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !79

else23:                                           ; preds = %merge19
  br label %merge24, !dbg !79

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !76, !tbaa !5
  %add = add i64 %i25, 1, !dbg !76
  store i64 %add, ptr %i, align 8, !dbg !76, !tbaa !5
  br label %while.cond, !dbg !76

then28:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !80

else29:                                           ; preds = %while.end
  br label %merge30, !dbg !80

merge30:                                          ; preds = %else29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !81
}

define internal i64 @validate_suffix(i64 %0, i64 %1) !dbg !82 {
entry:
  %ver = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %ver, align 8, !dbg !81
  %pos = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %pos, align 8, !dbg !81
  %pos1 = load i64, ptr %pos, align 8, !dbg !81, !tbaa !5
  %ver2 = load i64, ptr %ver, align 8, !dbg !81, !tbaa !5
  %call = call i64 @len(i64 %ver2), !dbg !81
  %ge = icmp sge i64 %pos1, %call, !dbg !81
  %ge.i64 = zext i1 %ge to i64, !dbg !81
  %cond = trunc i64 %ge.i64 to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %mode = alloca i64, align 8, !dbg !89
  store i64 0, ptr %mode, align 8, !dbg !89, !tbaa !5
    #dbg_declare(ptr %mode, !84, !DIExpression(), !90)
  %ver3 = load i64, ptr %ver, align 8, !dbg !89, !tbaa !5
  %pos4 = load i64, ptr %pos, align 8, !dbg !89, !tbaa !5
  %chr = call i64 @byte_at(i64 %ver3, i64 %pos4), !dbg !89
  %eq = icmp eq i64 %chr, 45, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond5, label %then6, label %else7, !dbg !89

then6:                                            ; preds = %merge
  store i64 1, ptr %mode, align 8, !dbg !91, !tbaa !5
  br label %merge8, !dbg !91

else7:                                            ; preds = %merge
  br label %merge8, !dbg !91

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ 1, %then6 ], [ 0, %else7 ], !dbg !91
  %ver9 = load i64, ptr %ver, align 8, !dbg !91, !tbaa !5
  %pos10 = load i64, ptr %pos, align 8, !dbg !91, !tbaa !5
  %chr11 = call i64 @byte_at(i64 %ver9, i64 %pos10), !dbg !91
  %eq12 = icmp eq i64 %chr11, 43, !dbg !91
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !91
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !91
  br i1 %cond14, label %then15, label %else16, !dbg !91

then15:                                           ; preds = %merge8
  store i64 2, ptr %mode, align 8, !dbg !92, !tbaa !5
  br label %merge17, !dbg !92

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !92

merge17:                                          ; preds = %else16, %then15
  %ifval18 = phi i64 [ 2, %then15 ], [ 0, %else16 ], !dbg !92
  %i = alloca i64, align 8, !dbg !93
  %pos19 = load i64, ptr %pos, align 8, !dbg !93, !tbaa !5
  %add = add i64 %pos19, 1, !dbg !93
  store i64 %add, ptr %i, align 8, !dbg !93, !tbaa !5
    #dbg_declare(ptr %i, !85, !DIExpression(), !94)
  %i20 = load i64, ptr %i, align 8, !dbg !93, !tbaa !5
  %ver21 = load i64, ptr %ver, align 8, !dbg !93, !tbaa !5
  %call22 = call i64 @len(i64 %ver21), !dbg !93
  %ge23 = icmp sge i64 %i20, %call22, !dbg !93
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !93
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !93
  br i1 %cond25, label %then26, label %else27, !dbg !93

then26:                                           ; preds = %merge17
  %mode29 = load i64, ptr %mode, align 8, !dbg !93, !tbaa !5
  %eq30 = icmp eq i64 %mode29, 1, !dbg !93
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !93
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !93
  br i1 %cond32, label %then33, label %else34, !dbg !93

else27:                                           ; preds = %merge17
  br label %merge28, !dbg !95

merge28:                                          ; preds = %else27
  %slen = alloca i64, align 8, !dbg !96
  store i64 0, ptr %slen, align 8, !dbg !96, !tbaa !5
    #dbg_declare(ptr %slen, !86, !DIExpression(), !97)
  br label %while.cond, !dbg !98

then33:                                           ; preds = %then26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !99

else34:                                           ; preds = %then26
  br label %merge35, !dbg !99

merge35:                                          ; preds = %else34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !95

while.cond:                                       ; preds = %merge48, %merge28
  %i36 = load i64, ptr %i, align 8, !dbg !98, !tbaa !5
  %ver37 = load i64, ptr %ver, align 8, !dbg !98, !tbaa !5
  %call38 = call i64 @len(i64 %ver37), !dbg !98
  %lt = icmp slt i64 %i36, %call38, !dbg !98
  %lt.i64 = zext i1 %lt to i64, !dbg !98
  %cond39 = trunc i64 %lt.i64 to i1, !dbg !98
  br i1 %cond39, label %while.body, label %while.end, !dbg !98

while.body:                                       ; preds = %while.cond
  %ver40 = load i64, ptr %ver, align 8, !dbg !100, !tbaa !5
  %i41 = load i64, ptr %i, align 8, !dbg !100, !tbaa !5
  %chr42 = call i64 @byte_at(i64 %ver40, i64 %i41), !dbg !100
  %c = alloca i64, align 8, !dbg !100
  store i64 %chr42, ptr %c, align 8, !dbg !100
    #dbg_declare(ptr %c, !87, !DIExpression(), !101)
  %eq43 = icmp eq i64 %chr42, 43, !dbg !100
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !100
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !100
  br i1 %cond45, label %then46, label %else47, !dbg !100

while.end:                                        ; preds = %while.cond
  %slen81 = load i64, ptr %slen, align 8, !dbg !102, !tbaa !5
  %eq82 = icmp eq i64 %slen81, 0, !dbg !102
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !102
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !102
  br i1 %cond84, label %then85, label %else86, !dbg !102

then46:                                           ; preds = %while.body
  %mode49 = load i64, ptr %mode, align 8, !dbg !100, !tbaa !5
  %ne = icmp ne i64 %mode49, 1, !dbg !100
  %ne.i64 = zext i1 %ne to i64, !dbg !100
  %cond50 = trunc i64 %ne.i64 to i1, !dbg !100
  br i1 %cond50, label %then51, label %else52, !dbg !100

else47:                                           ; preds = %while.body
  %mode61 = load i64, ptr %mode, align 8, !dbg !103, !tbaa !5
  %eq62 = icmp eq i64 %mode61, 1, !dbg !103
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !103
  %call64 = call i64 @is_sfx_char(i64 %chr42, i64 %eq.i6463), !dbg !103
  %not.cmp = icmp eq i64 %call64, 0, !dbg !103
  %not = zext i1 %not.cmp to i64, !dbg !103
  %cond65 = trunc i64 %not to i1, !dbg !103
  br i1 %cond65, label %then66, label %else67, !dbg !103

merge48:                                          ; preds = %merge68, %merge60
  %ifval78 = phi i64 [ 0, %merge60 ], [ %add77, %merge68 ], !dbg !104
  %i79 = load i64, ptr %i, align 8, !dbg !102, !tbaa !5
  %add80 = add i64 %i79, 1, !dbg !102
  store i64 %add80, ptr %i, align 8, !dbg !102, !tbaa !5
  br label %while.cond, !dbg !102

then51:                                           ; preds = %then46
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !105

else52:                                           ; preds = %then46
  br label %merge53, !dbg !105

merge53:                                          ; preds = %else52
  %slen54 = load i64, ptr %slen, align 8, !dbg !105, !tbaa !5
  %eq55 = icmp eq i64 %slen54, 0, !dbg !105
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !105
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !105
  br i1 %cond57, label %then58, label %else59, !dbg !105

then58:                                           ; preds = %merge53
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !106

else59:                                           ; preds = %merge53
  br label %merge60, !dbg !106

merge60:                                          ; preds = %else59
  store i64 2, ptr %mode, align 8, !dbg !107, !tbaa !5
  store i64 0, ptr %slen, align 8, !dbg !103, !tbaa !5
  br label %merge48, !dbg !103

then66:                                           ; preds = %else47
  %mode69 = load i64, ptr %mode, align 8, !dbg !103, !tbaa !5
  %eq70 = icmp eq i64 %mode69, 1, !dbg !103
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !103
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !103
  br i1 %cond72, label %then73, label %else74, !dbg !103

else67:                                           ; preds = %else47
  br label %merge68, !dbg !108

merge68:                                          ; preds = %else67
  %slen76 = load i64, ptr %slen, align 8, !dbg !104, !tbaa !5
  %add77 = add i64 %slen76, 1, !dbg !104
  store i64 %add77, ptr %slen, align 8, !dbg !104, !tbaa !5
  br label %merge48, !dbg !104

then73:                                           ; preds = %then66
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !109

else74:                                           ; preds = %then66
  br label %merge75, !dbg !109

merge75:                                          ; preds = %else74
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !108

then85:                                           ; preds = %while.end
  %mode88 = load i64, ptr %mode, align 8, !dbg !102, !tbaa !5
  %eq89 = icmp eq i64 %mode88, 1, !dbg !102
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !102
  %cond91 = trunc i64 %eq.i6490 to i1, !dbg !102
  br i1 %cond91, label %then92, label %else93, !dbg !102

else86:                                           ; preds = %while.end
  br label %merge87, !dbg !110

merge87:                                          ; preds = %else86
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !111

then92:                                           ; preds = %then85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !112

else93:                                           ; preds = %then85
  br label %merge94, !dbg !112

merge94:                                          ; preds = %else93
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !110
}

define i64 @validate_version(i64 %0) !dbg !113 {
entry:
  %ver = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %ver, align 8, !dbg !111
  %ver1 = load i64, ptr %ver, align 8, !dbg !111, !tbaa !5
  %call = call i64 @len(i64 %ver1), !dbg !111
  %eq = icmp eq i64 %call, 0, !dbg !111
  %eq.i64 = zext i1 %eq to i64, !dbg !111
  %cond = trunc i64 %eq.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  %dots = alloca i64, align 8, !dbg !121
  store i64 0, ptr %dots, align 8, !dbg !121, !tbaa !5
    #dbg_declare(ptr %dots, !115, !DIExpression(), !122)
  %seg = alloca i64, align 8, !dbg !123
  store i64 0, ptr %seg, align 8, !dbg !123, !tbaa !5
    #dbg_declare(ptr %seg, !116, !DIExpression(), !124)
  %cend = alloca i64, align 8, !dbg !125
  %ver2 = load i64, ptr %ver, align 8, !dbg !125, !tbaa !5
  %call3 = call i64 @len(i64 %ver2), !dbg !125
  store i64 %call3, ptr %cend, align 8, !dbg !125, !tbaa !5
    #dbg_declare(ptr %cend, !117, !DIExpression(), !126)
  %i = alloca i64, align 8, !dbg !127
  store i64 0, ptr %i, align 8, !dbg !127, !tbaa !5
    #dbg_declare(ptr %i, !118, !DIExpression(), !128)
  br label %while.cond, !dbg !129

while.cond:                                       ; preds = %merge31, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !129, !tbaa !5
  %cend5 = load i64, ptr %cend, align 8, !dbg !129, !tbaa !5
  %lt = icmp slt i64 %i4, %cend5, !dbg !129
  %lt.i64 = zext i1 %lt to i64, !dbg !129
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !129
  br i1 %cond6, label %while.body, label %while.end, !dbg !129

while.body:                                       ; preds = %while.cond
  %ver7 = load i64, ptr %ver, align 8, !dbg !130, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !130, !tbaa !5
  %chr = call i64 @byte_at(i64 %ver7, i64 %i8), !dbg !130
  %b = alloca i64, align 8, !dbg !130
  store i64 %chr, ptr %b, align 8, !dbg !130
    #dbg_declare(ptr %b, !119, !DIExpression(), !131)
  %eq9 = icmp eq i64 %chr, 45, !dbg !130
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !130
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !130
  br i1 %cond11, label %then12, label %else13, !dbg !130

while.end:                                        ; preds = %while.cond
  %dots62 = load i64, ptr %dots, align 8, !dbg !132, !tbaa !5
  %ne = icmp ne i64 %dots62, 2, !dbg !132
  %ne.i64 = zext i1 %ne to i64, !dbg !132
  %cond63 = trunc i64 %ne.i64 to i1, !dbg !132
  br i1 %cond63, label %then64, label %else65, !dbg !132

then12:                                           ; preds = %while.body
  %i15 = load i64, ptr %i, align 8, !dbg !133, !tbaa !5
  store i64 %i15, ptr %cend, align 8, !dbg !133, !tbaa !5
  br label %merge14, !dbg !133

else13:                                           ; preds = %while.body
  br label %merge14, !dbg !133

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %i15, %then12 ], [ 0, %else13 ], !dbg !133
  %eq16 = icmp eq i64 %chr, 43, !dbg !133
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !133
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !133
  br i1 %cond18, label %then19, label %else20, !dbg !133

then19:                                           ; preds = %merge14
  %i22 = load i64, ptr %i, align 8, !dbg !134, !tbaa !5
  store i64 %i22, ptr %cend, align 8, !dbg !134, !tbaa !5
  br label %merge21, !dbg !134

else20:                                           ; preds = %merge14
  br label %merge21, !dbg !134

merge21:                                          ; preds = %else20, %then19
  %ifval23 = phi i64 [ %i22, %then19 ], [ 0, %else20 ], !dbg !134
  %i24 = load i64, ptr %i, align 8, !dbg !134, !tbaa !5
  %cend25 = load i64, ptr %cend, align 8, !dbg !134, !tbaa !5
  %lt26 = icmp slt i64 %i24, %cend25, !dbg !134
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !134
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !134
  br i1 %cond28, label %then29, label %else30, !dbg !134

then29:                                           ; preds = %merge21
  %eq32 = icmp eq i64 %chr, 46, !dbg !134
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !134
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !134
  br i1 %cond34, label %then35, label %else36, !dbg !134

else30:                                           ; preds = %merge21
  br label %merge31, !dbg !135

merge31:                                          ; preds = %else30, %merge37
  %ifval59 = phi i64 [ %ifval58, %merge37 ], [ 0, %else30 ], !dbg !135
  %i60 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %add61 = add i64 %i60, 1, !dbg !132
  store i64 %add61, ptr %i, align 8, !dbg !132, !tbaa !5
  br label %while.cond, !dbg !132

then35:                                           ; preds = %then29
  %seg38 = load i64, ptr %seg, align 8, !dbg !134, !tbaa !5
  %eq39 = icmp eq i64 %seg38, 0, !dbg !134
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !134
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !134
  br i1 %cond41, label %then42, label %else43, !dbg !134

else36:                                           ; preds = %then29
  %call51 = call i64 @is_digit(i64 %chr), !dbg !136
  %not.cmp = icmp eq i64 %call51, 0, !dbg !136
  %not = zext i1 %not.cmp to i64, !dbg !136
  %cond52 = trunc i64 %not to i1, !dbg !136
  br i1 %cond52, label %then53, label %else54, !dbg !136

merge37:                                          ; preds = %merge55, %merge50
  %ifval58 = phi i64 [ 0, %merge50 ], [ %add57, %merge55 ], !dbg !135
  br label %merge31, !dbg !135

then42:                                           ; preds = %then35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !137

else43:                                           ; preds = %then35
  br label %merge44, !dbg !137

merge44:                                          ; preds = %else43
  %dots45 = load i64, ptr %dots, align 8, !dbg !138, !tbaa !5
  %add = add i64 %dots45, 1, !dbg !138
  store i64 %add, ptr %dots, align 8, !dbg !138, !tbaa !5
  %dots46 = load i64, ptr %dots, align 8, !dbg !138, !tbaa !5
  %gt = icmp sgt i64 %dots46, 2, !dbg !138
  %gt.i64 = zext i1 %gt to i64, !dbg !138
  %cond47 = trunc i64 %gt.i64 to i1, !dbg !138
  br i1 %cond47, label %then48, label %else49, !dbg !138

then48:                                           ; preds = %merge44
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !139

else49:                                           ; preds = %merge44
  br label %merge50, !dbg !139

merge50:                                          ; preds = %else49
  store i64 0, ptr %seg, align 8, !dbg !136, !tbaa !5
  br label %merge37, !dbg !136

then53:                                           ; preds = %else36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !140

else54:                                           ; preds = %else36
  br label %merge55, !dbg !140

merge55:                                          ; preds = %else54
  %seg56 = load i64, ptr %seg, align 8, !dbg !135, !tbaa !5
  %add57 = add i64 %seg56, 1, !dbg !135
  store i64 %add57, ptr %seg, align 8, !dbg !135, !tbaa !5
  br label %merge37, !dbg !135

then64:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !141

else65:                                           ; preds = %while.end
  br label %merge66, !dbg !141

merge66:                                          ; preds = %else65
  %seg67 = load i64, ptr %seg, align 8, !dbg !141, !tbaa !5
  %eq68 = icmp eq i64 %seg67, 0, !dbg !141
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !141
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !141
  br i1 %cond70, label %then71, label %else72, !dbg !141

then71:                                           ; preds = %merge66
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !142

else72:                                           ; preds = %merge66
  br label %merge73, !dbg !142

merge73:                                          ; preds = %else72
  %ver74 = load i64, ptr %ver, align 8, !dbg !143, !tbaa !5
  %cend75 = load i64, ptr %cend, align 8, !dbg !143, !tbaa !5
  %call76 = call i64 @validate_suffix(i64 %ver74, i64 %cend75), !dbg !143
  ret i64 %call76, !dbg !143
}

define i64 @validate_manifest(i64 %0) !dbg !144 {
entry:
  %m = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %m, align 8, !dbg !143
  %m1 = load i64, ptr %m, align 8, !dbg !143, !tbaa !5
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  %module_path = load i64, ptr %field, align 8, !dbg !143
  %call = call i64 @len(i64 %module_path), !dbg !143
  %eq = icmp eq i64 %call, 0, !dbg !143
  %eq.i64 = zext i1 %eq to i64, !dbg !143
  %cond = trunc i64 %eq.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !151

else:                                             ; preds = %entry
  br label %merge, !dbg !151

merge:                                            ; preds = %else
  %m2 = load i64, ptr %m, align 8, !dbg !152, !tbaa !5
  %s.ptr3 = inttoptr i64 %m2 to ptr, !dbg !152
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !152
  %module_path5 = load i64, ptr %field4, align 8, !dbg !152
  %call6 = call i64 @validate_module_path(i64 %module_path5), !dbg !152
  %path_err = alloca i64, align 8, !dbg !152
  store i64 %call6, ptr %path_err, align 8, !dbg !152
    #dbg_declare(ptr %path_err, !146, !DIExpression(), !153)
  %streq = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !152
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !152
  %strne = zext i1 %strne.cmp to i64, !dbg !152
  %cond7 = trunc i64 %strne to i1, !dbg !152
  br i1 %cond7, label %then8, label %else9, !dbg !152

then8:                                            ; preds = %merge
  ret i64 %call6, !dbg !154

else9:                                            ; preds = %merge
  br label %merge10, !dbg !154

merge10:                                          ; preds = %else9
  %m11 = load i64, ptr %m, align 8, !dbg !154, !tbaa !5
  %s.ptr12 = inttoptr i64 %m11 to ptr, !dbg !154
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !154
  %version = load i64, ptr %field13, align 8, !dbg !154
  %call14 = call i64 @len(i64 %version), !dbg !154
  %eq15 = icmp eq i64 %call14, 0, !dbg !154
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !154
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !154
  br i1 %cond17, label %then18, label %else19, !dbg !154

then18:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !155

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !155

merge20:                                          ; preds = %else19
  %m21 = load i64, ptr %m, align 8, !dbg !156, !tbaa !5
  %s.ptr22 = inttoptr i64 %m21 to ptr, !dbg !156
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !156
  %version24 = load i64, ptr %field23, align 8, !dbg !156
  %call25 = call i64 @validate_version(i64 %version24), !dbg !156
  %ver_err = alloca i64, align 8, !dbg !156
  store i64 %call25, ptr %ver_err, align 8, !dbg !156
    #dbg_declare(ptr %ver_err, !147, !DIExpression(), !157)
  %streq26 = call i64 @str_eq(i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !156
  %strne.cmp27 = icmp eq i64 %streq26, 0, !dbg !156
  %strne28 = zext i1 %strne.cmp27 to i64, !dbg !156
  %cond29 = trunc i64 %strne28 to i1, !dbg !156
  br i1 %cond29, label %then30, label %else31, !dbg !156

then30:                                           ; preds = %merge20
  ret i64 %call25, !dbg !158

else31:                                           ; preds = %merge20
  br label %merge32, !dbg !158

merge32:                                          ; preds = %else31
  %m33 = load i64, ptr %m, align 8, !dbg !159, !tbaa !5
  %s.ptr34 = inttoptr i64 %m33 to ptr, !dbg !159
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 6, !dbg !159
  %dependencies = load i64, ptr %field35, align 8, !dbg !159
  %call36 = call i64 @List.len(i64 %dependencies), !dbg !159
  %dep_len = alloca i64, align 8, !dbg !159
  store i64 %call36, ptr %dep_len, align 8, !dbg !159
    #dbg_declare(ptr %dep_len, !148, !DIExpression(), !160)
  %m37 = load i64, ptr %m, align 8, !dbg !159, !tbaa !5
  %s.ptr38 = inttoptr i64 %m37 to ptr, !dbg !159
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 7, !dbg !159
  %dep_versions = load i64, ptr %field39, align 8, !dbg !159
  %call40 = call i64 @List.len(i64 %dep_versions), !dbg !159
  %ne = icmp ne i64 %call40, %call36, !dbg !159
  %ne.i64 = zext i1 %ne to i64, !dbg !159
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !159
  br i1 %cond41, label %then42, label %else43, !dbg !159

then42:                                           ; preds = %merge32
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !161

else43:                                           ; preds = %merge32
  br label %merge44, !dbg !161

merge44:                                          ; preds = %else43
  %m45 = load i64, ptr %m, align 8, !dbg !161, !tbaa !5
  %s.ptr46 = inttoptr i64 %m45 to ptr, !dbg !161
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 8, !dbg !161
  %dep_kinds = load i64, ptr %field47, align 8, !dbg !161
  %call48 = call i64 @List.len(i64 %dep_kinds), !dbg !161
  %ne49 = icmp ne i64 %call48, %call36, !dbg !161
  %ne.i6450 = zext i1 %ne49 to i64, !dbg !161
  %cond51 = trunc i64 %ne.i6450 to i1, !dbg !161
  br i1 %cond51, label %then52, label %else53, !dbg !161

then52:                                           ; preds = %merge44
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !162

else53:                                           ; preds = %merge44
  br label %merge54, !dbg !162

merge54:                                          ; preds = %else53
  %m55 = load i64, ptr %m, align 8, !dbg !162, !tbaa !5
  %s.ptr56 = inttoptr i64 %m55 to ptr, !dbg !162
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 9, !dbg !162
  %dep_paths = load i64, ptr %field57, align 8, !dbg !162
  %call58 = call i64 @List.len(i64 %dep_paths), !dbg !162
  %ne59 = icmp ne i64 %call58, %call36, !dbg !162
  %ne.i6460 = zext i1 %ne59 to i64, !dbg !162
  %cond61 = trunc i64 %ne.i6460 to i1, !dbg !162
  br i1 %cond61, label %then62, label %else63, !dbg !162

then62:                                           ; preds = %merge54
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !163

else63:                                           ; preds = %merge54
  br label %merge64, !dbg !163

merge64:                                          ; preds = %else63
  %i = alloca i64, align 8, !dbg !164
  store i64 0, ptr %i, align 8, !dbg !164, !tbaa !5
    #dbg_declare(ptr %i, !149, !DIExpression(), !165)
  br label %while.cond, !dbg !166

while.cond:                                       ; preds = %while.end82, %merge64
  %i65 = load i64, ptr %i, align 8, !dbg !166, !tbaa !5
  %lt = icmp slt i64 %i65, %call36, !dbg !166
  %lt.i64 = zext i1 %lt to i64, !dbg !166
  %cond66 = trunc i64 %lt.i64 to i1, !dbg !166
  br i1 %cond66, label %while.body, label %while.end, !dbg !166

while.body:                                       ; preds = %while.cond
  %m67 = load i64, ptr %m, align 8, !dbg !166, !tbaa !5
  %s.ptr68 = inttoptr i64 %m67 to ptr, !dbg !166
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 6, !dbg !166
  %dependencies70 = load i64, ptr %field69, align 8, !dbg !166
  %i71 = load i64, ptr %i, align 8, !dbg !166, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %dependencies70, i64 %i71), !dbg !166
  %call72 = call i64 @len(i64 %tget), !dbg !166
  %eq73 = icmp eq i64 %call72, 0, !dbg !166
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !166
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !166
  br i1 %cond75, label %then76, label %else77, !dbg !166

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !167

then76:                                           ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !168

else77:                                           ; preds = %while.body
  br label %merge78, !dbg !168

merge78:                                          ; preds = %else77
  %j = alloca i64, align 8, !dbg !169
  %i79 = load i64, ptr %i, align 8, !dbg !169, !tbaa !5
  %add = add i64 %i79, 1, !dbg !169
  store i64 %add, ptr %j, align 8, !dbg !169, !tbaa !5
    #dbg_declare(ptr %j, !150, !DIExpression(), !170)
  br label %while.cond80, !dbg !171

while.cond80:                                     ; preds = %merge104, %merge78
  %j83 = load i64, ptr %j, align 8, !dbg !171, !tbaa !5
  %lt84 = icmp slt i64 %j83, %call36, !dbg !171
  %lt.i6485 = zext i1 %lt84 to i64, !dbg !171
  %cond86 = trunc i64 %lt.i6485 to i1, !dbg !171
  br i1 %cond86, label %while.body81, label %while.end82, !dbg !171

while.body81:                                     ; preds = %while.cond80
  %m87 = load i64, ptr %m, align 8, !dbg !171, !tbaa !5
  %s.ptr88 = inttoptr i64 %m87 to ptr, !dbg !171
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 6, !dbg !171
  %dependencies90 = load i64, ptr %field89, align 8, !dbg !171
  %i91 = load i64, ptr %i, align 8, !dbg !171, !tbaa !5
  %tget92 = call i64 @__typed_list_get_8(i64 %dependencies90, i64 %i91), !dbg !171
  %m93 = load i64, ptr %m, align 8, !dbg !171, !tbaa !5
  %s.ptr94 = inttoptr i64 %m93 to ptr, !dbg !171
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 6, !dbg !171
  %dependencies96 = load i64, ptr %field95, align 8, !dbg !171
  %j97 = load i64, ptr %j, align 8, !dbg !171, !tbaa !5
  %tget98 = call i64 @__typed_list_get_8(i64 %dependencies96, i64 %j97), !dbg !171
  %eq99 = icmp eq i64 %tget92, %tget98, !dbg !171
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !171
  %cond101 = trunc i64 %eq.i64100 to i1, !dbg !171
  br i1 %cond101, label %then102, label %else103, !dbg !171

while.end82:                                      ; preds = %while.cond80
  %i113 = load i64, ptr %i, align 8, !dbg !172, !tbaa !5
  %add114 = add i64 %i113, 1, !dbg !172
  store i64 %add114, ptr %i, align 8, !dbg !172, !tbaa !5
  br label %while.cond, !dbg !172

then102:                                          ; preds = %while.body81
  %m105 = load i64, ptr %m, align 8, !dbg !173, !tbaa !5
  %s.ptr106 = inttoptr i64 %m105 to ptr, !dbg !173
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 6, !dbg !173
  %dependencies108 = load i64, ptr %field107, align 8, !dbg !173
  %i109 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %tget110 = call i64 @__typed_list_get_8(i64 %dependencies108, i64 %i109), !dbg !173
  %istr = call i64 @__vela_i64_to_string(i64 %tget110), !dbg !173
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %istr), !dbg !173
  ret i64 %concat, !dbg !173

else103:                                          ; preds = %while.body81
  br label %merge104, !dbg !173

merge104:                                         ; preds = %else103
  %j111 = load i64, ptr %j, align 8, !dbg !174, !tbaa !5
  %add112 = add i64 %j111, 1, !dbg !174
  store i64 %add112, ptr %j, align 8, !dbg !174, !tbaa !5
  br label %while.cond80, !dbg !174
}

declare i64 @str_eq(i64, i64)

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @dep_count(i64 %0) !dbg !175 {
entry:
  %m = alloca i64, align 8, !dbg !167
  store i64 %0, ptr %m, align 8, !dbg !167
  %m1 = load i64, ptr %m, align 8, !dbg !176, !tbaa !5
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !176
  %dependencies = load i64, ptr %field, align 8, !dbg !176
  %call = call i64 @List.len(i64 %dependencies), !dbg !176
  ret i64 %call, !dbg !176
}

define i64 @has_dependency(i64 %0, i64 %1) !dbg !177 {
entry:
  %m = alloca i64, align 8, !dbg !176
  store i64 %0, ptr %m, align 8, !dbg !176
  %name = alloca i64, align 8, !dbg !176
  store i64 %1, ptr %name, align 8, !dbg !176
  %i = alloca i64, align 8, !dbg !180
  store i64 0, ptr %i, align 8, !dbg !180, !tbaa !5
    #dbg_declare(ptr %i, !179, !DIExpression(), !181)
  br label %while.cond, !dbg !182

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !182, !tbaa !5
  %m2 = load i64, ptr %m, align 8, !dbg !182, !tbaa !5
  %s.ptr = inttoptr i64 %m2 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !182
  %dependencies = load i64, ptr %field, align 8, !dbg !182
  %call = call i64 @List.len(i64 %dependencies), !dbg !182
  %lt = icmp slt i64 %i1, %call, !dbg !182
  %lt.i64 = zext i1 %lt to i64, !dbg !182
  %cond = trunc i64 %lt.i64 to i1, !dbg !182
  br i1 %cond, label %while.body, label %while.end, !dbg !182

while.body:                                       ; preds = %while.cond
  %m3 = load i64, ptr %m, align 8, !dbg !182, !tbaa !5
  %s.ptr4 = inttoptr i64 %m3 to ptr, !dbg !182
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !182
  %dependencies6 = load i64, ptr %field5, align 8, !dbg !182
  %i7 = load i64, ptr %i, align 8, !dbg !182, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %dependencies6, i64 %i7), !dbg !182
  %name8 = load i64, ptr %name, align 8, !dbg !182, !tbaa !5
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !182
  %cond9 = trunc i64 %streq to i1, !dbg !182
  br i1 %cond9, label %then, label %else, !dbg !182

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !183

then:                                             ; preds = %while.body
  ret i64 1, !dbg !184

else:                                             ; preds = %while.body
  br label %merge, !dbg !184

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !185, !tbaa !5
  %add = add i64 %i10, 1, !dbg !185
  store i64 %add, ptr %i, align 8, !dbg !185, !tbaa !5
  br label %while.cond, !dbg !185
}

define i64 @is_dev_dependency(i64 %0, i64 %1) !dbg !186 {
entry:
  %m = alloca i64, align 8, !dbg !183
  store i64 %0, ptr %m, align 8, !dbg !183
  %index = alloca i64, align 8, !dbg !183
  store i64 %1, ptr %index, align 8, !dbg !183
  %index1 = load i64, ptr %index, align 8, !dbg !183, !tbaa !5
  %lt = icmp slt i64 %index1, 0, !dbg !183
  %lt.i64 = zext i1 %lt to i64, !dbg !183
  %cond = trunc i64 %lt.i64 to i1, !dbg !183
  br i1 %cond, label %then, label %else, !dbg !183

then:                                             ; preds = %entry
  ret i64 0, !dbg !187

else:                                             ; preds = %entry
  br label %merge, !dbg !187

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !187, !tbaa !5
  %m3 = load i64, ptr %m, align 8, !dbg !187, !tbaa !5
  %s.ptr = inttoptr i64 %m3 to ptr, !dbg !187
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !187
  %dep_kinds = load i64, ptr %field, align 8, !dbg !187
  %call = call i64 @List.len(i64 %dep_kinds), !dbg !187
  %ge = icmp sge i64 %index2, %call, !dbg !187
  %ge.i64 = zext i1 %ge to i64, !dbg !187
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !187
  br i1 %cond4, label %then5, label %else6, !dbg !187

then5:                                            ; preds = %merge
  ret i64 0, !dbg !188

else6:                                            ; preds = %merge
  br label %merge7, !dbg !188

merge7:                                           ; preds = %else6
  %m8 = load i64, ptr %m, align 8, !dbg !189, !tbaa !5
  %s.ptr9 = inttoptr i64 %m8 to ptr, !dbg !189
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 8, !dbg !189
  %dep_kinds11 = load i64, ptr %field10, align 8, !dbg !189
  %index12 = load i64, ptr %index, align 8, !dbg !189, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %dep_kinds11, i64 %index12), !dbg !189
  %eq = icmp eq i64 %tget, 1, !dbg !189
  %eq.i64 = zext i1 %eq to i64, !dbg !189
  ret i64 %eq.i64, !dbg !189
}

define i64 @format_dependency(i64 %0) !dbg !190 {
entry:
  %dep = alloca i64, align 8, !dbg !189
  store i64 %0, ptr %dep, align 8, !dbg !189
  %dep1 = load i64, ptr %dep, align 8, !dbg !193, !tbaa !5
  %s.ptr = inttoptr i64 %dep1 to ptr, !dbg !193
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !193
  %kind = load i64, ptr %field, align 8, !dbg !193
  %call = call i64 @dep_kind_name(i64 %kind), !dbg !193
  %kind_str = alloca i64, align 8, !dbg !193
  store i64 %call, ptr %kind_str, align 8, !dbg !193
    #dbg_declare(ptr %kind_str, !192, !DIExpression(), !194)
  %dep2 = load i64, ptr %dep, align 8, !dbg !193, !tbaa !5
  %s.ptr3 = inttoptr i64 %dep2 to ptr, !dbg !193
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !193
  %path = load i64, ptr %field4, align 8, !dbg !193
  %call5 = call i64 @len(i64 %path), !dbg !193
  %gt = icmp sgt i64 %call5, 0, !dbg !193
  %gt.i64 = zext i1 %gt to i64, !dbg !193
  %cond = trunc i64 %gt.i64 to i1, !dbg !193
  br i1 %cond, label %then, label %else, !dbg !193

then:                                             ; preds = %entry
  %dep6 = load i64, ptr %dep, align 8, !dbg !195, !tbaa !5
  %s.ptr7 = inttoptr i64 %dep6 to ptr, !dbg !195
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !195
  %name = load i64, ptr %field8, align 8, !dbg !195
  %concat = call i64 @__vela_string_concat(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !195
  %dep9 = load i64, ptr %dep, align 8, !dbg !195, !tbaa !5
  %s.ptr10 = inttoptr i64 %dep9 to ptr, !dbg !195
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !195
  %version_req = load i64, ptr %field11, align 8, !dbg !195
  %concat12 = call i64 @__vela_string_concat(i64 %concat, i64 %version_req), !dbg !195
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !195
  %dep14 = load i64, ptr %dep, align 8, !dbg !195, !tbaa !5
  %s.ptr15 = inttoptr i64 %dep14 to ptr, !dbg !195
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !195
  %path17 = load i64, ptr %field16, align 8, !dbg !195
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %path17), !dbg !195
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !195
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 %call), !dbg !195
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !195
  ret i64 %concat21, !dbg !195

else:                                             ; preds = %entry
  br label %merge, !dbg !195

merge:                                            ; preds = %else
  %dep22 = load i64, ptr %dep, align 8, !dbg !195, !tbaa !5
  %s.ptr23 = inttoptr i64 %dep22 to ptr, !dbg !195
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !195
  %git_url = load i64, ptr %field24, align 8, !dbg !195
  %call25 = call i64 @len(i64 %git_url), !dbg !195
  %gt26 = icmp sgt i64 %call25, 0, !dbg !195
  %gt.i6427 = zext i1 %gt26 to i64, !dbg !195
  %cond28 = trunc i64 %gt.i6427 to i1, !dbg !195
  br i1 %cond28, label %then29, label %else30, !dbg !195

then29:                                           ; preds = %merge
  %dep32 = load i64, ptr %dep, align 8, !dbg !196, !tbaa !5
  %s.ptr33 = inttoptr i64 %dep32 to ptr, !dbg !196
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !196
  %name35 = load i64, ptr %field34, align 8, !dbg !196
  %concat36 = call i64 @__vela_string_concat(i64 %name35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !196
  %dep37 = load i64, ptr %dep, align 8, !dbg !196, !tbaa !5
  %s.ptr38 = inttoptr i64 %dep37 to ptr, !dbg !196
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !196
  %version_req40 = load i64, ptr %field39, align 8, !dbg !196
  %concat41 = call i64 @__vela_string_concat(i64 %concat36, i64 %version_req40), !dbg !196
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !196
  %dep43 = load i64, ptr %dep, align 8, !dbg !196, !tbaa !5
  %s.ptr44 = inttoptr i64 %dep43 to ptr, !dbg !196
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 3, !dbg !196
  %git_url46 = load i64, ptr %field45, align 8, !dbg !196
  %concat47 = call i64 @__vela_string_concat(i64 %concat42, i64 %git_url46), !dbg !196
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !196
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 %call), !dbg !196
  %concat50 = call i64 @__vela_string_concat(i64 %concat49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !196
  ret i64 %concat50, !dbg !196

else30:                                           ; preds = %merge
  br label %merge31, !dbg !196

merge31:                                          ; preds = %else30
  %dep51 = load i64, ptr %dep, align 8, !dbg !197, !tbaa !5
  %s.ptr52 = inttoptr i64 %dep51 to ptr, !dbg !197
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !197
  %name54 = load i64, ptr %field53, align 8, !dbg !197
  %concat55 = call i64 @__vela_string_concat(i64 %name54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !197
  %dep56 = load i64, ptr %dep, align 8, !dbg !197, !tbaa !5
  %s.ptr57 = inttoptr i64 %dep56 to ptr, !dbg !197
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !197
  %version_req59 = load i64, ptr %field58, align 8, !dbg !197
  %concat60 = call i64 @__vela_string_concat(i64 %concat55, i64 %version_req59), !dbg !197
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !197
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 %call), !dbg !197
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !197
  ret i64 %concat63, !dbg !197
}

define i64 @format_manifest(i64 %0) !dbg !198 {
entry:
  %m = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %m, align 8, !dbg !197
  %out = alloca i64, align 8, !dbg !203
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !203, !tbaa !5
    #dbg_declare(ptr %out, !200, !DIExpression(), !204)
  %out1 = load i64, ptr %out, align 8, !dbg !205, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !205
  %m2 = load i64, ptr %m, align 8, !dbg !205, !tbaa !5
  %s.ptr = inttoptr i64 %m2 to ptr, !dbg !205
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !205
  %module_path = load i64, ptr %field, align 8, !dbg !205
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %module_path), !dbg !205
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !205
  store i64 %concat4, ptr %out, align 8, !dbg !205, !tbaa !5
  %out5 = load i64, ptr %out, align 8, !dbg !206, !tbaa !5
  %concat6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !206
  %m7 = load i64, ptr %m, align 8, !dbg !206, !tbaa !5
  %s.ptr8 = inttoptr i64 %m7 to ptr, !dbg !206
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !206
  %version = load i64, ptr %field9, align 8, !dbg !206
  %concat10 = call i64 @__vela_string_concat(i64 %concat6, i64 %version), !dbg !206
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !206
  store i64 %concat11, ptr %out, align 8, !dbg !206, !tbaa !5
  %m12 = load i64, ptr %m, align 8, !dbg !206, !tbaa !5
  %s.ptr13 = inttoptr i64 %m12 to ptr, !dbg !206
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !206
  %vela_version = load i64, ptr %field14, align 8, !dbg !206
  %call = call i64 @len(i64 %vela_version), !dbg !206
  %gt = icmp sgt i64 %call, 0, !dbg !206
  %gt.i64 = zext i1 %gt to i64, !dbg !206
  %cond = trunc i64 %gt.i64 to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  %out15 = load i64, ptr %out, align 8, !dbg !207, !tbaa !5
  %concat16 = call i64 @__vela_string_concat(i64 %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !207
  %m17 = load i64, ptr %m, align 8, !dbg !207, !tbaa !5
  %s.ptr18 = inttoptr i64 %m17 to ptr, !dbg !207
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !207
  %vela_version20 = load i64, ptr %field19, align 8, !dbg !207
  %concat21 = call i64 @__vela_string_concat(i64 %concat16, i64 %vela_version20), !dbg !207
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !207
  store i64 %concat22, ptr %out, align 8, !dbg !207, !tbaa !5
  br label %merge, !dbg !207

else:                                             ; preds = %entry
  br label %merge, !dbg !207

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat22, %then ], [ 0, %else ], !dbg !207
  %m23 = load i64, ptr %m, align 8, !dbg !207, !tbaa !5
  %s.ptr24 = inttoptr i64 %m23 to ptr, !dbg !207
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !207
  %description = load i64, ptr %field25, align 8, !dbg !207
  %call26 = call i64 @len(i64 %description), !dbg !207
  %gt27 = icmp sgt i64 %call26, 0, !dbg !207
  %gt.i6428 = zext i1 %gt27 to i64, !dbg !207
  %cond29 = trunc i64 %gt.i6428 to i1, !dbg !207
  br i1 %cond29, label %then30, label %else31, !dbg !207

then30:                                           ; preds = %merge
  %out33 = load i64, ptr %out, align 8, !dbg !208, !tbaa !5
  %concat34 = call i64 @__vela_string_concat(i64 %out33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !208
  %m35 = load i64, ptr %m, align 8, !dbg !208, !tbaa !5
  %s.ptr36 = inttoptr i64 %m35 to ptr, !dbg !208
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 3, !dbg !208
  %description38 = load i64, ptr %field37, align 8, !dbg !208
  %concat39 = call i64 @__vela_string_concat(i64 %concat34, i64 %description38), !dbg !208
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !208
  store i64 %concat40, ptr %out, align 8, !dbg !208, !tbaa !5
  br label %merge32, !dbg !208

else31:                                           ; preds = %merge
  br label %merge32, !dbg !208

merge32:                                          ; preds = %else31, %then30
  %ifval41 = phi i64 [ %concat40, %then30 ], [ 0, %else31 ], !dbg !208
  %m42 = load i64, ptr %m, align 8, !dbg !208, !tbaa !5
  %s.ptr43 = inttoptr i64 %m42 to ptr, !dbg !208
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 4, !dbg !208
  %license = load i64, ptr %field44, align 8, !dbg !208
  %call45 = call i64 @len(i64 %license), !dbg !208
  %gt46 = icmp sgt i64 %call45, 0, !dbg !208
  %gt.i6447 = zext i1 %gt46 to i64, !dbg !208
  %cond48 = trunc i64 %gt.i6447 to i1, !dbg !208
  br i1 %cond48, label %then49, label %else50, !dbg !208

then49:                                           ; preds = %merge32
  %out52 = load i64, ptr %out, align 8, !dbg !209, !tbaa !5
  %concat53 = call i64 @__vela_string_concat(i64 %out52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !209
  %m54 = load i64, ptr %m, align 8, !dbg !209, !tbaa !5
  %s.ptr55 = inttoptr i64 %m54 to ptr, !dbg !209
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 4, !dbg !209
  %license57 = load i64, ptr %field56, align 8, !dbg !209
  %concat58 = call i64 @__vela_string_concat(i64 %concat53, i64 %license57), !dbg !209
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !209
  store i64 %concat59, ptr %out, align 8, !dbg !209, !tbaa !5
  br label %merge51, !dbg !209

else50:                                           ; preds = %merge32
  br label %merge51, !dbg !209

merge51:                                          ; preds = %else50, %then49
  %ifval60 = phi i64 [ %concat59, %then49 ], [ 0, %else50 ], !dbg !209
  %m61 = load i64, ptr %m, align 8, !dbg !209, !tbaa !5
  %s.ptr62 = inttoptr i64 %m61 to ptr, !dbg !209
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 10, !dbg !209
  %build_target = load i64, ptr %field63, align 8, !dbg !209
  %call64 = call i64 @len(i64 %build_target), !dbg !209
  %gt65 = icmp sgt i64 %call64, 0, !dbg !209
  %gt.i6466 = zext i1 %gt65 to i64, !dbg !209
  %cond67 = trunc i64 %gt.i6466 to i1, !dbg !209
  br i1 %cond67, label %then68, label %else69, !dbg !209

then68:                                           ; preds = %merge51
  %out71 = load i64, ptr %out, align 8, !dbg !210, !tbaa !5
  %concat72 = call i64 @__vela_string_concat(i64 %out71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !210
  %m73 = load i64, ptr %m, align 8, !dbg !210, !tbaa !5
  %s.ptr74 = inttoptr i64 %m73 to ptr, !dbg !210
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 10, !dbg !210
  %build_target76 = load i64, ptr %field75, align 8, !dbg !210
  %concat77 = call i64 @__vela_string_concat(i64 %concat72, i64 %build_target76), !dbg !210
  %concat78 = call i64 @__vela_string_concat(i64 %concat77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !210
  store i64 %concat78, ptr %out, align 8, !dbg !210, !tbaa !5
  br label %merge70, !dbg !210

else69:                                           ; preds = %merge51
  br label %merge70, !dbg !210

merge70:                                          ; preds = %else69, %then68
  %ifval79 = phi i64 [ %concat78, %then68 ], [ 0, %else69 ], !dbg !210
  %m80 = load i64, ptr %m, align 8, !dbg !210, !tbaa !5
  %s.ptr81 = inttoptr i64 %m80 to ptr, !dbg !210
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 6, !dbg !210
  %dependencies = load i64, ptr %field82, align 8, !dbg !210
  %call83 = call i64 @List.len(i64 %dependencies), !dbg !210
  %gt84 = icmp sgt i64 %call83, 0, !dbg !210
  %gt.i6485 = zext i1 %gt84 to i64, !dbg !210
  %cond86 = trunc i64 %gt.i6485 to i1, !dbg !210
  br i1 %cond86, label %then87, label %else88, !dbg !210

then87:                                           ; preds = %merge70
  %out90 = load i64, ptr %out, align 8, !dbg !211, !tbaa !5
  %concat91 = call i64 @__vela_string_concat(i64 %out90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !211
  store i64 %concat91, ptr %out, align 8, !dbg !211, !tbaa !5
  %i = alloca i64, align 8, !dbg !212
  store i64 0, ptr %i, align 8, !dbg !212, !tbaa !5
    #dbg_declare(ptr %i, !201, !DIExpression(), !213)
  br label %while.cond, !dbg !214

else88:                                           ; preds = %merge70
  br label %merge89, !dbg !215

merge89:                                          ; preds = %else88, %while.end
  %ifval125 = phi i64 [ 0, %while.end ], [ 0, %else88 ], !dbg !215
  %out126 = load i64, ptr %out, align 8, !dbg !216, !tbaa !5
  ret i64 %out126, !dbg !216

while.cond:                                       ; preds = %while.body, %then87
  %i92 = load i64, ptr %i, align 8, !dbg !214, !tbaa !5
  %m93 = load i64, ptr %m, align 8, !dbg !214, !tbaa !5
  %s.ptr94 = inttoptr i64 %m93 to ptr, !dbg !214
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 6, !dbg !214
  %dependencies96 = load i64, ptr %field95, align 8, !dbg !214
  %call97 = call i64 @List.len(i64 %dependencies96), !dbg !214
  %lt = icmp slt i64 %i92, %call97, !dbg !214
  %lt.i64 = zext i1 %lt to i64, !dbg !214
  %cond98 = trunc i64 %lt.i64 to i1, !dbg !214
  br i1 %cond98, label %while.body, label %while.end, !dbg !214

while.body:                                       ; preds = %while.cond
  %m99 = load i64, ptr %m, align 8, !dbg !217, !tbaa !5
  %s.ptr100 = inttoptr i64 %m99 to ptr, !dbg !217
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 8, !dbg !217
  %dep_kinds = load i64, ptr %field101, align 8, !dbg !217
  %i102 = load i64, ptr %i, align 8, !dbg !217, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %dep_kinds, i64 %i102), !dbg !217
  %call103 = call i64 @dep_kind_from_int(i64 %tget), !dbg !217
  %call104 = call i64 @dep_kind_name(i64 %call103), !dbg !217
  %kn = alloca i64, align 8, !dbg !217
  store i64 %call104, ptr %kn, align 8, !dbg !217
    #dbg_declare(ptr %kn, !202, !DIExpression(), !218)
  %out105 = load i64, ptr %out, align 8, !dbg !219, !tbaa !5
  %m106 = load i64, ptr %m, align 8, !dbg !219, !tbaa !5
  %s.ptr107 = inttoptr i64 %m106 to ptr, !dbg !219
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 6, !dbg !219
  %dependencies109 = load i64, ptr %field108, align 8, !dbg !219
  %i110 = load i64, ptr %i, align 8, !dbg !219, !tbaa !5
  %tget111 = call i64 @__typed_list_get_8(i64 %dependencies109, i64 %i110), !dbg !219
  %istr = call i64 @__vela_i64_to_string(i64 %tget111), !dbg !219
  %concat112 = call i64 @__vela_string_concat(i64 %out105, i64 %istr), !dbg !219
  %concat113 = call i64 @__vela_string_concat(i64 %concat112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !219
  %m114 = load i64, ptr %m, align 8, !dbg !219, !tbaa !5
  %s.ptr115 = inttoptr i64 %m114 to ptr, !dbg !219
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 7, !dbg !219
  %dep_versions = load i64, ptr %field116, align 8, !dbg !219
  %i117 = load i64, ptr %i, align 8, !dbg !219, !tbaa !5
  %tget118 = call i64 @__typed_list_get_8(i64 %dep_versions, i64 %i117), !dbg !219
  %istr119 = call i64 @__vela_i64_to_string(i64 %tget118), !dbg !219
  %concat120 = call i64 @__vela_string_concat(i64 %concat113, i64 %istr119), !dbg !219
  %concat121 = call i64 @__vela_string_concat(i64 %concat120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !219
  %concat122 = call i64 @__vela_string_concat(i64 %concat121, i64 %call104), !dbg !219
  %concat123 = call i64 @__vela_string_concat(i64 %concat122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !219
  store i64 %concat123, ptr %out, align 8, !dbg !219, !tbaa !5
  %i124 = load i64, ptr %i, align 8, !dbg !215, !tbaa !5
  %add = add i64 %i124, 1, !dbg !215
  store i64 %add, ptr %i, align 8, !dbg !215, !tbaa !5
  br label %while.cond, !dbg !215

while.end:                                        ; preds = %while.cond
  br label %merge89, !dbg !215
}

define i64 @manifest_summary(i64 %0) !dbg !220 {
entry:
  %m = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %m, align 8, !dbg !216
  %m1 = load i64, ptr %m, align 8, !dbg !223, !tbaa !5
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !223
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !223
  %dependencies = load i64, ptr %field, align 8, !dbg !223
  %call = call i64 @List.len(i64 %dependencies), !dbg !223
  %n = alloca i64, align 8, !dbg !223
  store i64 %call, ptr %n, align 8, !dbg !223
    #dbg_declare(ptr %n, !222, !DIExpression(), !224)
  %m2 = load i64, ptr %m, align 8, !dbg !225, !tbaa !5
  %s.ptr3 = inttoptr i64 %m2 to ptr, !dbg !225
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !225
  %module_path = load i64, ptr %field4, align 8, !dbg !225
  %concat = call i64 @__vela_string_concat(i64 %module_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !225
  %m5 = load i64, ptr %m, align 8, !dbg !225, !tbaa !5
  %s.ptr6 = inttoptr i64 %m5 to ptr, !dbg !225
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !225
  %version = load i64, ptr %field7, align 8, !dbg !225
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 %version), !dbg !225
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !225
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !225
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 %istr), !dbg !225
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !225
  ret i64 %concat11, !dbg !225
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/manifest.vl", directory: ".")
!2 = distinct !DISubprogram(name: "is_digit", linkageName: "is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 52, column: 31, scope: !2)
!10 = !DILocation(line: 53, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "is_upper", linkageName: "is_upper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 57, column: 31, scope: !11)
!13 = !DILocation(line: 58, column: 5, scope: !11)
!14 = distinct !DISubprogram(name: "is_sfx_char", linkageName: "is_sfx_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 62, column: 22, scope: !14)
!16 = !DILocation(line: 63, column: 22, scope: !14)
!17 = !DILocation(line: 64, column: 32, scope: !14)
!18 = !DILocation(line: 65, column: 18, scope: !14)
!19 = !DILocation(line: 66, column: 18, scope: !14)
!20 = !DILocation(line: 67, column: 5, scope: !14)
!21 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !25, !26, !27}
!23 = !DILocalVariable(name: "i", scope: !21, file: !1, line: 74, type: !24)
!24 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!25 = !DILocalVariable(name: "limit", scope: !21, file: !1, line: 75, type: !24)
!26 = !DILocalVariable(name: "ok", scope: !21, file: !1, line: 77, type: !24)
!27 = !DILocalVariable(name: "j", scope: !21, file: !1, line: 78, type: !24)
!28 = !DILocation(line: 72, column: 28, scope: !21)
!29 = !DILocation(line: 73, column: 40, scope: !21)
!30 = !DILocation(line: 74, column: 5, scope: !21)
!31 = !DILocation(line: 74, scope: !21)
!32 = !DILocation(line: 75, column: 5, scope: !21)
!33 = !DILocation(line: 75, scope: !21)
!34 = !DILocation(line: 76, column: 5, scope: !21)
!35 = !DILocation(line: 77, column: 9, scope: !21)
!36 = !DILocation(line: 77, scope: !21)
!37 = !DILocation(line: 78, column: 9, scope: !21)
!38 = !DILocation(line: 78, scope: !21)
!39 = !DILocation(line: 79, column: 9, scope: !21)
!40 = !DILocation(line: 89, column: 5, scope: !21)
!41 = !DILocation(line: 84, column: 15, scope: !21)
!42 = !DILocation(line: 81, column: 20, scope: !21)
!43 = !DILocation(line: 82, column: 19, scope: !21)
!44 = !DILocation(line: 86, column: 17, scope: !21)
!45 = !DILocation(line: 87, column: 11, scope: !21)
!46 = distinct !DISubprogram(name: "new_dependency", linkageName: "new_dependency", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 95, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "new_manifest", linkageName: "new_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 108, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "new_manifest_error", linkageName: "new_manifest_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 126, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "dep_kind_name", linkageName: "dep_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 139, column: 34, scope: !52)
!54 = !DILocation(line: 141, column: 5, scope: !52)
!55 = !DILocation(line: 136, column: 32, scope: !52)
!56 = !DILocation(line: 137, column: 29, scope: !52)
!57 = !DILocation(line: 138, column: 31, scope: !52)
!58 = distinct !DISubprogram(name: "dep_kind_from_int", linkageName: "dep_kind_from_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 145, column: 17, scope: !58)
!60 = !DILocation(line: 146, column: 17, scope: !58)
!61 = !DILocation(line: 147, column: 17, scope: !58)
!62 = !DILocation(line: 148, column: 5, scope: !58)
!63 = distinct !DISubprogram(name: "validate_module_path", linkageName: "validate_module_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67}
!65 = !DILocalVariable(name: "has_dot", scope: !63, file: !1, line: 153, type: !24)
!66 = !DILocalVariable(name: "i", scope: !63, file: !1, line: 154, type: !24)
!67 = !DILocalVariable(name: "b", scope: !63, file: !1, line: 156, type: !24)
!68 = !DILocation(line: 152, column: 26, scope: !63)
!69 = !DILocation(line: 153, column: 5, scope: !63)
!70 = !DILocation(line: 153, scope: !63)
!71 = !DILocation(line: 154, column: 5, scope: !63)
!72 = !DILocation(line: 154, scope: !63)
!73 = !DILocation(line: 155, column: 5, scope: !63)
!74 = !DILocation(line: 156, column: 9, scope: !63)
!75 = !DILocation(line: 156, scope: !63)
!76 = !DILocation(line: 160, column: 11, scope: !63)
!77 = !DILocation(line: 157, column: 30, scope: !63)
!78 = !DILocation(line: 158, column: 22, scope: !63)
!79 = !DILocation(line: 159, column: 26, scope: !63)
!80 = !DILocation(line: 162, column: 22, scope: !63)
!81 = !DILocation(line: 163, column: 5, scope: !63)
!82 = distinct !DISubprogram(name: "validate_suffix", linkageName: "validate_suffix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86, !87}
!84 = !DILocalVariable(name: "mode", scope: !82, file: !1, line: 168, type: !24)
!85 = !DILocalVariable(name: "i", scope: !82, file: !1, line: 171, type: !24)
!86 = !DILocalVariable(name: "slen", scope: !82, file: !1, line: 176, type: !24)
!87 = !DILocalVariable(name: "c", scope: !82, file: !1, line: 178, type: !24)
!88 = !DILocation(line: 167, column: 27, scope: !82)
!89 = !DILocation(line: 168, column: 5, scope: !82)
!90 = !DILocation(line: 168, scope: !82)
!91 = !DILocation(line: 169, column: 30, scope: !82)
!92 = !DILocation(line: 170, column: 30, scope: !82)
!93 = !DILocation(line: 171, column: 5, scope: !82)
!94 = !DILocation(line: 171, scope: !82)
!95 = !DILocation(line: 174, column: 9, scope: !82)
!96 = !DILocation(line: 176, column: 5, scope: !82)
!97 = !DILocation(line: 176, scope: !82)
!98 = !DILocation(line: 177, column: 5, scope: !82)
!99 = !DILocation(line: 173, column: 24, scope: !82)
!100 = !DILocation(line: 178, column: 9, scope: !82)
!101 = !DILocation(line: 178, scope: !82)
!102 = !DILocation(line: 191, column: 11, scope: !82)
!103 = !DILocation(line: 183, column: 18, scope: !82)
!104 = !DILocation(line: 189, column: 18, scope: !82)
!105 = !DILocation(line: 180, column: 28, scope: !82)
!106 = !DILocation(line: 181, column: 28, scope: !82)
!107 = !DILocation(line: 182, column: 18, scope: !82)
!108 = !DILocation(line: 187, column: 17, scope: !82)
!109 = !DILocation(line: 186, column: 32, scope: !82)
!110 = !DILocation(line: 195, column: 9, scope: !82)
!111 = !DILocation(line: 197, column: 5, scope: !82)
!112 = !DILocation(line: 194, column: 24, scope: !82)
!113 = distinct !DISubprogram(name: "validate_version", linkageName: "validate_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116, !117, !118, !119}
!115 = !DILocalVariable(name: "dots", scope: !113, file: !1, line: 202, type: !24)
!116 = !DILocalVariable(name: "seg", scope: !113, file: !1, line: 203, type: !24)
!117 = !DILocalVariable(name: "cend", scope: !113, file: !1, line: 204, type: !24)
!118 = !DILocalVariable(name: "i", scope: !113, file: !1, line: 205, type: !24)
!119 = !DILocalVariable(name: "b", scope: !113, file: !1, line: 207, type: !24)
!120 = !DILocation(line: 201, column: 25, scope: !113)
!121 = !DILocation(line: 202, column: 5, scope: !113)
!122 = !DILocation(line: 202, scope: !113)
!123 = !DILocation(line: 203, column: 5, scope: !113)
!124 = !DILocation(line: 203, scope: !113)
!125 = !DILocation(line: 204, column: 5, scope: !113)
!126 = !DILocation(line: 204, scope: !113)
!127 = !DILocation(line: 205, column: 5, scope: !113)
!128 = !DILocation(line: 205, scope: !113)
!129 = !DILocation(line: 206, column: 5, scope: !113)
!130 = !DILocation(line: 207, column: 9, scope: !113)
!131 = !DILocation(line: 207, scope: !113)
!132 = !DILocation(line: 221, column: 11, scope: !113)
!133 = !DILocation(line: 208, column: 27, scope: !113)
!134 = !DILocation(line: 209, column: 27, scope: !113)
!135 = !DILocation(line: 218, column: 21, scope: !113)
!136 = !DILocation(line: 215, column: 21, scope: !113)
!137 = !DILocation(line: 212, column: 31, scope: !113)
!138 = !DILocation(line: 213, column: 22, scope: !113)
!139 = !DILocation(line: 214, column: 31, scope: !113)
!140 = !DILocation(line: 217, column: 38, scope: !113)
!141 = !DILocation(line: 223, column: 20, scope: !113)
!142 = !DILocation(line: 224, column: 19, scope: !113)
!143 = !DILocation(line: 225, column: 5, scope: !113)
!144 = distinct !DISubprogram(name: "validate_manifest", linkageName: "validate_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !145)
!145 = !{!146, !147, !148, !149, !150}
!146 = !DILocalVariable(name: "path_err", scope: !144, file: !1, line: 230, type: !24)
!147 = !DILocalVariable(name: "ver_err", scope: !144, file: !1, line: 233, type: !24)
!148 = !DILocalVariable(name: "dep_len", scope: !144, file: !1, line: 235, type: !24)
!149 = !DILocalVariable(name: "i", scope: !144, file: !1, line: 240, type: !24)
!150 = !DILocalVariable(name: "j", scope: !144, file: !1, line: 243, type: !24)
!151 = !DILocation(line: 229, column: 35, scope: !144)
!152 = !DILocation(line: 230, column: 5, scope: !144)
!153 = !DILocation(line: 230, scope: !144)
!154 = !DILocation(line: 231, column: 25, scope: !144)
!155 = !DILocation(line: 232, column: 31, scope: !144)
!156 = !DILocation(line: 233, column: 5, scope: !144)
!157 = !DILocation(line: 233, scope: !144)
!158 = !DILocation(line: 234, column: 24, scope: !144)
!159 = !DILocation(line: 235, column: 5, scope: !144)
!160 = !DILocation(line: 235, scope: !144)
!161 = !DILocation(line: 236, column: 42, scope: !144)
!162 = !DILocation(line: 237, column: 39, scope: !144)
!163 = !DILocation(line: 238, column: 39, scope: !144)
!164 = !DILocation(line: 240, column: 5, scope: !144)
!165 = !DILocation(line: 240, scope: !144)
!166 = !DILocation(line: 241, column: 5, scope: !144)
!167 = !DILocation(line: 252, column: 5, scope: !144)
!168 = !DILocation(line: 242, column: 43, scope: !144)
!169 = !DILocation(line: 243, column: 9, scope: !144)
!170 = !DILocation(line: 243, scope: !144)
!171 = !DILocation(line: 244, column: 9, scope: !144)
!172 = !DILocation(line: 250, column: 11, scope: !144)
!173 = !DILocation(line: 246, column: 17, scope: !144)
!174 = !DILocation(line: 248, column: 15, scope: !144)
!175 = distinct !DISubprogram(name: "dep_count", linkageName: "dep_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = !DILocation(line: 256, column: 5, scope: !175)
!177 = distinct !DISubprogram(name: "has_dependency", linkageName: "has_dependency", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179}
!179 = !DILocalVariable(name: "i", scope: !177, file: !1, line: 260, type: !24)
!180 = !DILocation(line: 260, column: 5, scope: !177)
!181 = !DILocation(line: 260, scope: !177)
!182 = !DILocation(line: 261, column: 5, scope: !177)
!183 = !DILocation(line: 265, column: 5, scope: !177)
!184 = !DILocation(line: 262, column: 40, scope: !177)
!185 = !DILocation(line: 263, column: 11, scope: !177)
!186 = distinct !DISubprogram(name: "is_dev_dependency", linkageName: "is_dev_dependency", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!187 = !DILocation(line: 269, column: 20, scope: !186)
!188 = !DILocation(line: 270, column: 37, scope: !186)
!189 = !DILocation(line: 271, column: 5, scope: !186)
!190 = distinct !DISubprogram(name: "format_dependency", linkageName: "format_dependency", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192}
!192 = !DILocalVariable(name: "kind_str", scope: !190, file: !1, line: 275, type: !24)
!193 = !DILocation(line: 275, column: 5, scope: !190)
!194 = !DILocation(line: 275, scope: !190)
!195 = !DILocation(line: 277, column: 9, scope: !190)
!196 = !DILocation(line: 280, column: 9, scope: !190)
!197 = !DILocation(line: 282, column: 5, scope: !190)
!198 = distinct !DISubprogram(name: "format_manifest", linkageName: "format_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202}
!200 = !DILocalVariable(name: "out", scope: !198, file: !1, line: 286, type: !24)
!201 = !DILocalVariable(name: "i", scope: !198, file: !1, line: 303, type: !24)
!202 = !DILocalVariable(name: "kn", scope: !198, file: !1, line: 305, type: !24)
!203 = !DILocation(line: 286, column: 5, scope: !198)
!204 = !DILocation(line: 286, scope: !198)
!205 = !DILocation(line: 287, column: 9, scope: !198)
!206 = !DILocation(line: 288, column: 9, scope: !198)
!207 = !DILocation(line: 290, column: 13, scope: !198)
!208 = !DILocation(line: 293, column: 13, scope: !198)
!209 = !DILocation(line: 296, column: 13, scope: !198)
!210 = !DILocation(line: 299, column: 13, scope: !198)
!211 = !DILocation(line: 302, column: 13, scope: !198)
!212 = !DILocation(line: 303, column: 9, scope: !198)
!213 = !DILocation(line: 303, scope: !198)
!214 = !DILocation(line: 304, column: 9, scope: !198)
!215 = !DILocation(line: 307, column: 15, scope: !198)
!216 = !DILocation(line: 310, column: 5, scope: !198)
!217 = !DILocation(line: 305, column: 13, scope: !198)
!218 = !DILocation(line: 305, scope: !198)
!219 = !DILocation(line: 306, column: 17, scope: !198)
!220 = distinct !DISubprogram(name: "manifest_summary", linkageName: "manifest_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !221)
!221 = !{!222}
!222 = !DILocalVariable(name: "n", scope: !220, file: !1, line: 314, type: !24)
!223 = !DILocation(line: 314, column: 5, scope: !220)
!224 = !DILocation(line: 314, scope: !220)
!225 = !DILocation(line: 315, column: 5, scope: !220)
