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
@.vstr.45 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"m.dependencies[i]}\00" }>
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.48 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" (path: \00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.52 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" (git: \00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.58 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"[module]\0A\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"path = \22\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.61 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"version = \22\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.63 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela_version = \22\00" }>
@.vstr.64 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.65 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"description = \22\00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.67 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"license = \22\00" }>
@.vstr.68 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.69 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"build_target = \22\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\22\0A\00" }>
@.vstr.71 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"\0A[dependencies]\0A\00" }>
@.vstr.72 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"m.dependencies[i]}\00" }>
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" = \22\00" }>
@.vstr.74 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"m.dep_versions[i]}\00" }>
@.vstr.75 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\22 (\00" }>
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c")\0A\00" }>
@.vstr.77 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.79 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" deps)\00" }>

declare void @println(ptr)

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

define i64 @Dependency.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @Dependency.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_version_req(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %version_req = load i64, ptr %f.ptr, align 8
  ret i64 %version_req
}

define i64 @Dependency.__field_set_version_req(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @Dependency.__field_set_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_git_url(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %git_url = load i64, ptr %f.ptr, align 8
  ret i64 %git_url
}

define i64 @Dependency.__field_set_git_url(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_git_rev(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %git_rev = load i64, ptr %f.ptr, align 8
  ret i64 %git_rev
}

define i64 @Dependency.__field_set_git_rev(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @Dependency.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_features(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %features = load i64, ptr %f.ptr, align 8
  ret i64 %features
}

define i64 @Dependency.__field_set_features(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Dependency.__field_get_optional(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %optional = load i64, ptr %f.ptr, align 8
  ret i64 %optional
}

define i64 @Dependency.__field_set_optional(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_module_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %module_path = load i64, ptr %f.ptr, align 8
  ret i64 %module_path
}

define i64 @ModuleManifest.__field_set_module_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @ModuleManifest.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_vela_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %vela_version = load i64, ptr %f.ptr, align 8
  ret i64 %vela_version
}

define i64 @ModuleManifest.__field_set_vela_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_description(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @ModuleManifest.__field_set_description(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_license(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %license = load i64, ptr %f.ptr, align 8
  ret i64 %license
}

define i64 @ModuleManifest.__field_set_license(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_authors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %authors = load i64, ptr %f.ptr, align 8
  ret i64 %authors
}

define i64 @ModuleManifest.__field_set_authors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_dependencies(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %dependencies = load i64, ptr %f.ptr, align 8
  ret i64 %dependencies
}

define i64 @ModuleManifest.__field_set_dependencies(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_dep_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %dep_versions = load i64, ptr %f.ptr, align 8
  ret i64 %dep_versions
}

define i64 @ModuleManifest.__field_set_dep_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_dep_kinds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %dep_kinds = load i64, ptr %f.ptr, align 8
  ret i64 %dep_kinds
}

define i64 @ModuleManifest.__field_set_dep_kinds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_dep_paths(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %dep_paths = load i64, ptr %f.ptr, align 8
  ret i64 %dep_paths
}

define i64 @ModuleManifest.__field_set_dep_paths(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_build_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %build_target = load i64, ptr %f.ptr, align 8
  ret i64 %build_target
}

define i64 @ModuleManifest.__field_set_build_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_features(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %features = load i64, ptr %f.ptr, align 8
  ret i64 %features
}

define i64 @ModuleManifest.__field_set_features(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleManifest.__field_get_default_features(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %default_features = load i64, ptr %f.ptr, align 8
  ret i64 %default_features
}

define i64 @ModuleManifest.__field_set_default_features(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestError.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @ManifestError.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestError.__field_get_column(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %column = load i64, ptr %f.ptr, align 8
  ret i64 %column
}

define i64 @ManifestError.__field_set_column(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @ManifestError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ManifestError.__field_get_field(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %field = load i64, ptr %f.ptr, align 8
  ret i64 %field
}

define i64 @ManifestError.__field_set_field(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i1 @is_digit(i64 %0) !dbg !2 {
entry:
  %b = alloca i64, align 8
  store i64 %0, ptr %b, align 8
  %b1 = load i64, ptr %b, align 8
  %ge = icmp sge i64 %b1, 48
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8
  %le = icmp sle i64 %b2, 57
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !5
  ret i1 false, !dbg !6

then4:                                            ; preds = %then
  ret i1 true, !dbg !5

else5:                                            ; preds = %then
  br label %merge6, !dbg !5

merge6:                                           ; preds = %else5
  br label %merge, !dbg !5
}

define internal i1 @is_upper(i64 %0) !dbg !7 {
entry:
  %b = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %b, align 8, !dbg !6
  %b1 = load i64, ptr %b, align 8, !dbg !6
  %ge = icmp sge i64 %b1, 65, !dbg !6
  %ge.i64 = zext i1 %ge to i64, !dbg !6
  %cond = trunc i64 %ge.i64 to i1, !dbg !6
  br i1 %cond, label %then, label %else, !dbg !6

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !6
  %le = icmp sle i64 %b2, 90, !dbg !6
  %le.i64 = zext i1 %le to i64, !dbg !6
  %cond3 = trunc i64 %le.i64 to i1, !dbg !6
  br i1 %cond3, label %then4, label %else5, !dbg !6

else:                                             ; preds = %entry
  br label %merge, !dbg !8

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !8
  ret i1 false, !dbg !9

then4:                                            ; preds = %then
  ret i1 true, !dbg !8

else5:                                            ; preds = %then
  br label %merge6, !dbg !8

merge6:                                           ; preds = %else5
  br label %merge, !dbg !8
}

define internal i1 @is_sfx_char(i64 %0, i1 %1) !dbg !10 {
entry:
  %b = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %b, align 8, !dbg !9
  %hyp = alloca i64, align 8, !dbg !9
  %p.i64 = zext i1 %1 to i64, !dbg !9
  store i64 %p.i64, ptr %hyp, align 8, !dbg !9
  %b1 = load i64, ptr %b, align 8, !dbg !9
  %call = call i1 @is_digit(i64 %b1), !dbg !9
  %p.i642 = zext i1 %call to i64, !dbg !9
  %cond = trunc i64 %p.i642 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  ret i1 true, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %b3 = load i64, ptr %b, align 8, !dbg !11
  %call4 = call i1 @is_upper(i64 %b3), !dbg !11
  %p.i645 = zext i1 %call4 to i64, !dbg !11
  %cond6 = trunc i64 %p.i645 to i1, !dbg !11
  br i1 %cond6, label %then7, label %else8, !dbg !11

then7:                                            ; preds = %merge
  ret i1 true, !dbg !12

else8:                                            ; preds = %merge
  br label %merge9, !dbg !12

merge9:                                           ; preds = %else8
  %b10 = load i64, ptr %b, align 8, !dbg !12
  %ge = icmp sge i64 %b10, 97, !dbg !12
  %ge.i64 = zext i1 %ge to i64, !dbg !12
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !12
  br i1 %cond11, label %then12, label %else13, !dbg !12

then12:                                           ; preds = %merge9
  %b15 = load i64, ptr %b, align 8, !dbg !12
  %le = icmp sle i64 %b15, 122, !dbg !12
  %le.i64 = zext i1 %le to i64, !dbg !12
  %cond16 = trunc i64 %le.i64 to i1, !dbg !12
  br i1 %cond16, label %then17, label %else18, !dbg !12

else13:                                           ; preds = %merge9
  br label %merge14, !dbg !13

merge14:                                          ; preds = %else13, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else13 ], !dbg !13
  %b20 = load i64, ptr %b, align 8, !dbg !13
  %eq = icmp eq i64 %b20, 46, !dbg !13
  %eq.i64 = zext i1 %eq to i64, !dbg !13
  %cond21 = trunc i64 %eq.i64 to i1, !dbg !13
  br i1 %cond21, label %then22, label %else23, !dbg !13

then17:                                           ; preds = %then12
  ret i1 true, !dbg !13

else18:                                           ; preds = %then12
  br label %merge19, !dbg !13

merge19:                                          ; preds = %else18
  br label %merge14, !dbg !13

then22:                                           ; preds = %merge14
  ret i1 true, !dbg !14

else23:                                           ; preds = %merge14
  br label %merge24, !dbg !14

merge24:                                          ; preds = %else23
  %b25 = load i64, ptr %b, align 8, !dbg !14
  %eq26 = icmp eq i64 %b25, 45, !dbg !14
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !14
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !14
  br i1 %cond28, label %then29, label %else30, !dbg !14

then29:                                           ; preds = %merge24
  %hyp32 = load i64, ptr %hyp, align 8, !dbg !15
  %r.i1 = trunc i64 %hyp32 to i1, !dbg !15
  ret i1 %r.i1, !dbg !15

else30:                                           ; preds = %merge24
  br label %merge31, !dbg !15

merge31:                                          ; preds = %else30
  ret i1 false, !dbg !16
}

define internal i1 @str_has(ptr %0, ptr %1) !dbg !17 {
entry:
  %haystack = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %haystack, align 8, !dbg !16
  %needle = alloca ptr, align 8, !dbg !16
  store ptr %1, ptr %needle, align 8, !dbg !16
  %needle1 = load ptr, ptr %needle, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %needle1 to i64, !dbg !16
  %call = call i64 @len(i64 %v.i64), !dbg !16
  %eq = icmp eq i64 %call, 0, !dbg !16
  %eq.i64 = zext i1 %eq to i64, !dbg !16
  %cond = trunc i64 %eq.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i1 true, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %haystack2 = load ptr, ptr %haystack, align 8, !dbg !24
  %v.i643 = ptrtoint ptr %haystack2 to i64, !dbg !24
  %call4 = call i64 @len(i64 %v.i643), !dbg !24
  %needle5 = load ptr, ptr %needle, align 8, !dbg !24
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !24
  %call7 = call i64 @len(i64 %v.i646), !dbg !24
  %lt = icmp slt i64 %call4, %call7, !dbg !24
  %lt.i64 = zext i1 %lt to i64, !dbg !24
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !24
  br i1 %cond8, label %then9, label %else10, !dbg !24

then9:                                            ; preds = %merge
  ret i1 false, !dbg !25

else10:                                           ; preds = %merge
  br label %merge11, !dbg !25

merge11:                                          ; preds = %else10
  %i = alloca i64, align 8, !dbg !26
  store i64 0, ptr %i, align 8, !dbg !26
    #dbg_declare(ptr %i, !19, !DIExpression(), !27)
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !28
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !28
  %call14 = call i64 @len(i64 %v.i6413), !dbg !28
  %needle15 = load ptr, ptr %needle, align 8, !dbg !28
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !28
  %call17 = call i64 @len(i64 %v.i6416), !dbg !28
  %sub = sub i64 %call14, %call17, !dbg !28
  %add = add i64 %sub, 1, !dbg !28
  %limit = alloca i64, align 8, !dbg !28
  store i64 %add, ptr %limit, align 8, !dbg !28
    #dbg_declare(ptr %limit, !21, !DIExpression(), !29)
  br label %while.cond, !dbg !30

while.cond:                                       ; preds = %merge54, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !30
  %lt19 = icmp slt i64 %i18, %add, !dbg !30
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !30
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !30
  br i1 %cond21, label %while.body, label %while.end, !dbg !30

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !31
  store i64 1, ptr %ok, align 8, !dbg !31
    #dbg_declare(ptr %ok, !22, !DIExpression(), !32)
  %j = alloca i64, align 8, !dbg !33
  store i64 0, ptr %j, align 8, !dbg !33
    #dbg_declare(ptr %j, !23, !DIExpression(), !34)
  br label %while.cond22, !dbg !35

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !36

while.cond22:                                     ; preds = %merge44, %while.body
  %j25 = load i64, ptr %j, align 8, !dbg !35
  %needle26 = load ptr, ptr %needle, align 8, !dbg !35
  %v.i6427 = ptrtoint ptr %needle26 to i64, !dbg !35
  %call28 = call i64 @len(i64 %v.i6427), !dbg !35
  %lt29 = icmp slt i64 %j25, %call28, !dbg !35
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !35
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !35
  br i1 %cond31, label %while.body23, label %while.end24, !dbg !35

while.body23:                                     ; preds = %while.cond22
  %haystack32 = load ptr, ptr %haystack, align 8, !dbg !35
  %v.i6433 = ptrtoint ptr %haystack32 to i64, !dbg !35
  %i34 = load i64, ptr %i, align 8, !dbg !35
  %j35 = load i64, ptr %j, align 8, !dbg !35
  %add36 = add i64 %i34, %j35, !dbg !35
  %chr = call i64 @byte_at(i64 %v.i6433, i64 %add36), !dbg !35
  %needle37 = load ptr, ptr %needle, align 8, !dbg !35
  %v.i6438 = ptrtoint ptr %needle37 to i64, !dbg !35
  %j39 = load i64, ptr %j, align 8, !dbg !35
  %chr40 = call i64 @byte_at(i64 %v.i6438, i64 %j39), !dbg !35
  %ne = icmp ne i64 %chr, %chr40, !dbg !35
  %ne.i64 = zext i1 %ne to i64, !dbg !35
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !35
  br i1 %cond41, label %then42, label %else43, !dbg !35

while.end24:                                      ; preds = %while.cond22
  %ok50 = load i64, ptr %ok, align 8, !dbg !37
  %cond51 = trunc i64 %ok50 to i1, !dbg !37
  br i1 %cond51, label %then52, label %else53, !dbg !37

then42:                                           ; preds = %while.body23
  store i64 0, ptr %ok, align 8, !dbg !38
  %needle45 = load ptr, ptr %needle, align 8, !dbg !39
  %v.i6446 = ptrtoint ptr %needle45 to i64, !dbg !39
  %call47 = call i64 @len(i64 %v.i6446), !dbg !39
  store i64 %call47, ptr %j, align 8, !dbg !39
  br label %merge44, !dbg !39

else43:                                           ; preds = %while.body23
  br label %merge44, !dbg !39

merge44:                                          ; preds = %else43, %then42
  %ifval = phi i64 [ %call47, %then42 ], [ 0, %else43 ], !dbg !39
  %j48 = load i64, ptr %j, align 8, !dbg !37
  %add49 = add i64 %j48, 1, !dbg !37
  store i64 %add49, ptr %j, align 8, !dbg !37
  br label %while.cond22, !dbg !37

then52:                                           ; preds = %while.end24
  ret i1 true, !dbg !40

else53:                                           ; preds = %while.end24
  br label %merge54, !dbg !40

merge54:                                          ; preds = %else53
  %i55 = load i64, ptr %i, align 8, !dbg !41
  %add56 = add i64 %i55, 1, !dbg !41
  store i64 %add56, ptr %i, align 8, !dbg !41
  br label %while.cond, !dbg !41
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define ptr @new_dependency(ptr %0, ptr %1) !dbg !42 {
entry:
  %name = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %name, align 8, !dbg !36
  %version = alloca ptr, align 8, !dbg !36
  store ptr %1, ptr %version, align 8, !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %name1 = load ptr, ptr %name, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %v.i64, ptr %field, align 8, !dbg !43
  %version2 = load ptr, ptr %version, align 8, !dbg !43
  %v.i643 = ptrtoint ptr %version2 to i64, !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %v.i643, ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !43
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !43
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !43
  store i64 0, ptr %field8, align 8, !dbg !43
  %call = call i64 @List.new(), !dbg !43
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !43
  store i64 %call, ptr %field9, align 8, !dbg !43
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !43
  store i64 0, ptr %field10, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @new_manifest() !dbg !44 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !45
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !45
  %call = call i64 @List.new(), !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 %call, ptr %field5, align 8, !dbg !45
  %call6 = call i64 @List.new(), !dbg !45
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !45
  store i64 %call6, ptr %field7, align 8, !dbg !45
  %call8 = call i64 @List.new(), !dbg !45
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !45
  store i64 %call8, ptr %field9, align 8, !dbg !45
  %call10 = call i64 @List.new(), !dbg !45
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !45
  store i64 %call10, ptr %field11, align 8, !dbg !45
  %call12 = call i64 @List.new(), !dbg !45
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !45
  store i64 %call12, ptr %field13, align 8, !dbg !45
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !45
  %call15 = call i64 @List.new(), !dbg !45
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !45
  store i64 %call15, ptr %field16, align 8, !dbg !45
  %call17 = call i64 @List.new(), !dbg !45
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !45
  store i64 %call17, ptr %field18, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45
}

define ptr @new_manifest_error(ptr %0) !dbg !46 {
entry:
  %message = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %message, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 0, ptr %field, align 8, !dbg !47
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 0, ptr %field1, align 8, !dbg !47
  %message2 = load ptr, ptr %message, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %message2 to i64, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 %v.i64, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47
}

define ptr @dep_kind_name(i64 %0) !dbg !48 {
entry:
  %k = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %k, align 8, !dbg !47
  %k1 = load i64, ptr %k, align 8, !dbg !47
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %k1, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 0, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !50

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !51

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !51
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !51

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !52

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !52
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !52

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !53

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !53
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !53

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !49
}

define i64 @dep_kind_from_int(i64 %0) !dbg !54 {
entry:
  %k = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %k, align 8, !dbg !50
  %k1 = load i64, ptr %k, align 8, !dbg !50
  %eq = icmp eq i64 %k1, 1, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 1, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %k2 = load i64, ptr %k, align 8, !dbg !55
  %eq3 = icmp eq i64 %k2, 2, !dbg !55
  %eq.i644 = zext i1 %eq3 to i64, !dbg !55
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !55
  br i1 %cond5, label %then6, label %else7, !dbg !55

then6:                                            ; preds = %merge
  ret i64 2, !dbg !56

else7:                                            ; preds = %merge
  br label %merge8, !dbg !56

merge8:                                           ; preds = %else7
  %k9 = load i64, ptr %k, align 8, !dbg !56
  %eq10 = icmp eq i64 %k9, 3, !dbg !56
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !56
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !56
  br i1 %cond12, label %then13, label %else14, !dbg !56

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !57

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !57

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !58
}

define ptr @validate_module_path(ptr %0) !dbg !59 {
entry:
  %path = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %path, align 8, !dbg !58
  %path1 = load ptr, ptr %path, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !58
  %call = call i64 @len(i64 %v.i64), !dbg !58
  %eq = icmp eq i64 %call, 0, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %has_dot = alloca i64, align 8, !dbg !65
  store i64 0, ptr %has_dot, align 8, !dbg !65
    #dbg_declare(ptr %has_dot, !61, !DIExpression(), !66)
  %i = alloca i64, align 8, !dbg !67
  store i64 0, ptr %i, align 8, !dbg !67
    #dbg_declare(ptr %i, !62, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge26, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !69
  %path3 = load ptr, ptr %path, align 8, !dbg !69
  %v.i644 = ptrtoint ptr %path3 to i64, !dbg !69
  %call5 = call i64 @len(i64 %v.i644), !dbg !69
  %lt = icmp slt i64 %i2, %call5, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond6, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %path7 = load ptr, ptr %path, align 8, !dbg !70
  %v.i648 = ptrtoint ptr %path7 to i64, !dbg !70
  %i9 = load i64, ptr %i, align 8, !dbg !70
  %chr = call i64 @byte_at(i64 %v.i648, i64 %i9), !dbg !70
  %b = alloca i64, align 8, !dbg !70
  store i64 %chr, ptr %b, align 8, !dbg !70
    #dbg_declare(ptr %b, !63, !DIExpression(), !71)
  %eq10 = icmp eq i64 %chr, 46, !dbg !70
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !70
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !70
  br i1 %cond12, label %then13, label %else14, !dbg !70

while.end:                                        ; preds = %while.cond
  %has_dot28 = load i64, ptr %has_dot, align 8, !dbg !72
  %not.cmp = icmp eq i64 %has_dot28, 0, !dbg !72
  %not = zext i1 %not.cmp to i64, !dbg !72
  %cond29 = trunc i64 %not to i1, !dbg !72
  br i1 %cond29, label %then30, label %else31, !dbg !72

then13:                                           ; preds = %while.body
  store i64 1, ptr %has_dot, align 8, !dbg !73
  br label %merge15, !dbg !73

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !73

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ 1, %then13 ], [ 0, %else14 ], !dbg !73
  %eq16 = icmp eq i64 %chr, 32, !dbg !73
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !73
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !73
  br i1 %cond18, label %then19, label %else20, !dbg !73

then19:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !74

else20:                                           ; preds = %merge15
  br label %merge21, !dbg !74

merge21:                                          ; preds = %else20
  %call22 = call i1 @is_upper(i64 %chr), !dbg !74
  %p.i64 = zext i1 %call22 to i64, !dbg !74
  %cond23 = trunc i64 %p.i64 to i1, !dbg !74
  br i1 %cond23, label %then24, label %else25, !dbg !74

then24:                                           ; preds = %merge21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !75

else25:                                           ; preds = %merge21
  br label %merge26, !dbg !75

merge26:                                          ; preds = %else25
  %i27 = load i64, ptr %i, align 8, !dbg !72
  %add = add i64 %i27, 1, !dbg !72
  store i64 %add, ptr %i, align 8, !dbg !72
  br label %while.cond, !dbg !72

then30:                                           ; preds = %while.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !76

else31:                                           ; preds = %while.end
  br label %merge32, !dbg !76

merge32:                                          ; preds = %else31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !77
}

define internal ptr @validate_suffix(ptr %0, i64 %1) !dbg !78 {
entry:
  %ver = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %ver, align 8, !dbg !77
  %pos = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %pos, align 8, !dbg !77
  %pos1 = load i64, ptr %pos, align 8, !dbg !77
  %ver2 = load ptr, ptr %ver, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %ver2 to i64, !dbg !77
  %call = call i64 @len(i64 %v.i64), !dbg !77
  %ge = icmp sge i64 %pos1, %call, !dbg !77
  %ge.i64 = zext i1 %ge to i64, !dbg !77
  %cond = trunc i64 %ge.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %mode = alloca i64, align 8, !dbg !85
  store i64 0, ptr %mode, align 8, !dbg !85
    #dbg_declare(ptr %mode, !80, !DIExpression(), !86)
  %ver3 = load ptr, ptr %ver, align 8, !dbg !85
  %v.i644 = ptrtoint ptr %ver3 to i64, !dbg !85
  %pos5 = load i64, ptr %pos, align 8, !dbg !85
  %chr = call i64 @byte_at(i64 %v.i644, i64 %pos5), !dbg !85
  %eq = icmp eq i64 %chr, 45, !dbg !85
  %eq.i64 = zext i1 %eq to i64, !dbg !85
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !85
  br i1 %cond6, label %then7, label %else8, !dbg !85

then7:                                            ; preds = %merge
  store i64 1, ptr %mode, align 8, !dbg !87
  br label %merge9, !dbg !87

else8:                                            ; preds = %merge
  br label %merge9, !dbg !87

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ 1, %then7 ], [ 0, %else8 ], !dbg !87
  %ver10 = load ptr, ptr %ver, align 8, !dbg !87
  %v.i6411 = ptrtoint ptr %ver10 to i64, !dbg !87
  %pos12 = load i64, ptr %pos, align 8, !dbg !87
  %chr13 = call i64 @byte_at(i64 %v.i6411, i64 %pos12), !dbg !87
  %eq14 = icmp eq i64 %chr13, 43, !dbg !87
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !87
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !87
  br i1 %cond16, label %then17, label %else18, !dbg !87

then17:                                           ; preds = %merge9
  store i64 2, ptr %mode, align 8, !dbg !88
  br label %merge19, !dbg !88

else18:                                           ; preds = %merge9
  br label %merge19, !dbg !88

merge19:                                          ; preds = %else18, %then17
  %ifval20 = phi i64 [ 2, %then17 ], [ 0, %else18 ], !dbg !88
  %i = alloca i64, align 8, !dbg !89
  %pos21 = load i64, ptr %pos, align 8, !dbg !89
  %add = add i64 %pos21, 1, !dbg !89
  store i64 %add, ptr %i, align 8, !dbg !89
    #dbg_declare(ptr %i, !81, !DIExpression(), !90)
  %i22 = load i64, ptr %i, align 8, !dbg !89
  %ver23 = load ptr, ptr %ver, align 8, !dbg !89
  %v.i6424 = ptrtoint ptr %ver23 to i64, !dbg !89
  %call25 = call i64 @len(i64 %v.i6424), !dbg !89
  %ge26 = icmp sge i64 %i22, %call25, !dbg !89
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !89
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !89
  br i1 %cond28, label %then29, label %else30, !dbg !89

then29:                                           ; preds = %merge19
  %mode32 = load i64, ptr %mode, align 8, !dbg !89
  %eq33 = icmp eq i64 %mode32, 1, !dbg !89
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !89
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !89
  br i1 %cond35, label %then36, label %else37, !dbg !89

else30:                                           ; preds = %merge19
  br label %merge31, !dbg !91

merge31:                                          ; preds = %else30
  %slen = alloca i64, align 8, !dbg !92
  store i64 0, ptr %slen, align 8, !dbg !92
    #dbg_declare(ptr %slen, !82, !DIExpression(), !93)
  br label %while.cond, !dbg !94

then36:                                           ; preds = %then29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !95

else37:                                           ; preds = %then29
  br label %merge38, !dbg !95

merge38:                                          ; preds = %else37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !91

while.cond:                                       ; preds = %merge53, %merge31
  %i39 = load i64, ptr %i, align 8, !dbg !94
  %ver40 = load ptr, ptr %ver, align 8, !dbg !94
  %v.i6441 = ptrtoint ptr %ver40 to i64, !dbg !94
  %call42 = call i64 @len(i64 %v.i6441), !dbg !94
  %lt = icmp slt i64 %i39, %call42, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond43 = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond43, label %while.body, label %while.end, !dbg !94

while.body:                                       ; preds = %while.cond
  %ver44 = load ptr, ptr %ver, align 8, !dbg !96
  %v.i6445 = ptrtoint ptr %ver44 to i64, !dbg !96
  %i46 = load i64, ptr %i, align 8, !dbg !96
  %chr47 = call i64 @byte_at(i64 %v.i6445, i64 %i46), !dbg !96
  %c = alloca i64, align 8, !dbg !96
  store i64 %chr47, ptr %c, align 8, !dbg !96
    #dbg_declare(ptr %c, !83, !DIExpression(), !97)
  %eq48 = icmp eq i64 %chr47, 43, !dbg !96
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !96
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !96
  br i1 %cond50, label %then51, label %else52, !dbg !96

while.end:                                        ; preds = %while.cond
  %slen86 = load i64, ptr %slen, align 8, !dbg !98
  %eq87 = icmp eq i64 %slen86, 0, !dbg !98
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !98
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !98
  br i1 %cond89, label %then90, label %else91, !dbg !98

then51:                                           ; preds = %while.body
  %mode54 = load i64, ptr %mode, align 8, !dbg !96
  %ne = icmp ne i64 %mode54, 1, !dbg !96
  %ne.i64 = zext i1 %ne to i64, !dbg !96
  %cond55 = trunc i64 %ne.i64 to i1, !dbg !96
  br i1 %cond55, label %then56, label %else57, !dbg !96

else52:                                           ; preds = %while.body
  %mode66 = load i64, ptr %mode, align 8, !dbg !99
  %eq67 = icmp eq i64 %mode66, 1, !dbg !99
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !99
  %a.i1 = trunc i64 %eq.i6468 to i1, !dbg !99
  %call69 = call i1 @is_sfx_char(i64 %chr47, i1 %a.i1), !dbg !99
  %p.i64 = zext i1 %call69 to i64, !dbg !99
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !99
  %not = zext i1 %not.cmp to i64, !dbg !99
  %cond70 = trunc i64 %not to i1, !dbg !99
  br i1 %cond70, label %then71, label %else72, !dbg !99

merge53:                                          ; preds = %merge73, %merge65
  %ifval83 = phi i64 [ 0, %merge65 ], [ %add82, %merge73 ], !dbg !100
  %i84 = load i64, ptr %i, align 8, !dbg !98
  %add85 = add i64 %i84, 1, !dbg !98
  store i64 %add85, ptr %i, align 8, !dbg !98
  br label %while.cond, !dbg !98

then56:                                           ; preds = %then51
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !101

else57:                                           ; preds = %then51
  br label %merge58, !dbg !101

merge58:                                          ; preds = %else57
  %slen59 = load i64, ptr %slen, align 8, !dbg !101
  %eq60 = icmp eq i64 %slen59, 0, !dbg !101
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !101
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !101
  br i1 %cond62, label %then63, label %else64, !dbg !101

then63:                                           ; preds = %merge58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !102

else64:                                           ; preds = %merge58
  br label %merge65, !dbg !102

merge65:                                          ; preds = %else64
  store i64 2, ptr %mode, align 8, !dbg !103
  store i64 0, ptr %slen, align 8, !dbg !99
  br label %merge53, !dbg !99

then71:                                           ; preds = %else52
  %mode74 = load i64, ptr %mode, align 8, !dbg !99
  %eq75 = icmp eq i64 %mode74, 1, !dbg !99
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !99
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !99
  br i1 %cond77, label %then78, label %else79, !dbg !99

else72:                                           ; preds = %else52
  br label %merge73, !dbg !104

merge73:                                          ; preds = %else72
  %slen81 = load i64, ptr %slen, align 8, !dbg !100
  %add82 = add i64 %slen81, 1, !dbg !100
  store i64 %add82, ptr %slen, align 8, !dbg !100
  br label %merge53, !dbg !100

then78:                                           ; preds = %then71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !105

else79:                                           ; preds = %then71
  br label %merge80, !dbg !105

merge80:                                          ; preds = %else79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !104

then90:                                           ; preds = %while.end
  %mode93 = load i64, ptr %mode, align 8, !dbg !98
  %eq94 = icmp eq i64 %mode93, 1, !dbg !98
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !98
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !98
  br i1 %cond96, label %then97, label %else98, !dbg !98

else91:                                           ; preds = %while.end
  br label %merge92, !dbg !106

merge92:                                          ; preds = %else91
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !107

then97:                                           ; preds = %then90
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !108

else98:                                           ; preds = %then90
  br label %merge99, !dbg !108

merge99:                                          ; preds = %else98
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !106
}

define ptr @validate_version(ptr %0) !dbg !109 {
entry:
  %ver = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %ver, align 8, !dbg !107
  %ver1 = load ptr, ptr %ver, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %ver1 to i64, !dbg !107
  %call = call i64 @len(i64 %v.i64), !dbg !107
  %eq = icmp eq i64 %call, 0, !dbg !107
  %eq.i64 = zext i1 %eq to i64, !dbg !107
  %cond = trunc i64 %eq.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !116

else:                                             ; preds = %entry
  br label %merge, !dbg !116

merge:                                            ; preds = %else
  %dots = alloca i64, align 8, !dbg !117
  store i64 0, ptr %dots, align 8, !dbg !117
    #dbg_declare(ptr %dots, !111, !DIExpression(), !118)
  %seg = alloca i64, align 8, !dbg !119
  store i64 0, ptr %seg, align 8, !dbg !119
    #dbg_declare(ptr %seg, !112, !DIExpression(), !120)
  %cend = alloca i64, align 8, !dbg !121
  %ver2 = load ptr, ptr %ver, align 8, !dbg !121
  %v.i643 = ptrtoint ptr %ver2 to i64, !dbg !121
  %call4 = call i64 @len(i64 %v.i643), !dbg !121
  store i64 %call4, ptr %cend, align 8, !dbg !121
    #dbg_declare(ptr %cend, !113, !DIExpression(), !122)
  %i = alloca i64, align 8, !dbg !123
  store i64 0, ptr %i, align 8, !dbg !123
    #dbg_declare(ptr %i, !114, !DIExpression(), !124)
  br label %while.cond, !dbg !125

while.cond:                                       ; preds = %merge33, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !125
  %cend6 = load i64, ptr %cend, align 8, !dbg !125
  %lt = icmp slt i64 %i5, %cend6, !dbg !125
  %lt.i64 = zext i1 %lt to i64, !dbg !125
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !125
  br i1 %cond7, label %while.body, label %while.end, !dbg !125

while.body:                                       ; preds = %while.cond
  %ver8 = load ptr, ptr %ver, align 8, !dbg !126
  %v.i649 = ptrtoint ptr %ver8 to i64, !dbg !126
  %i10 = load i64, ptr %i, align 8, !dbg !126
  %chr = call i64 @byte_at(i64 %v.i649, i64 %i10), !dbg !126
  %b = alloca i64, align 8, !dbg !126
  store i64 %chr, ptr %b, align 8, !dbg !126
    #dbg_declare(ptr %b, !115, !DIExpression(), !127)
  %eq11 = icmp eq i64 %chr, 45, !dbg !126
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !126
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !126
  br i1 %cond13, label %then14, label %else15, !dbg !126

while.end:                                        ; preds = %while.cond
  %dots64 = load i64, ptr %dots, align 8, !dbg !128
  %ne = icmp ne i64 %dots64, 2, !dbg !128
  %ne.i64 = zext i1 %ne to i64, !dbg !128
  %cond65 = trunc i64 %ne.i64 to i1, !dbg !128
  br i1 %cond65, label %then66, label %else67, !dbg !128

then14:                                           ; preds = %while.body
  %i17 = load i64, ptr %i, align 8, !dbg !129
  store i64 %i17, ptr %cend, align 8, !dbg !129
  br label %merge16, !dbg !129

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !129

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %i17, %then14 ], [ 0, %else15 ], !dbg !129
  %eq18 = icmp eq i64 %chr, 43, !dbg !129
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !129
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !129
  br i1 %cond20, label %then21, label %else22, !dbg !129

then21:                                           ; preds = %merge16
  %i24 = load i64, ptr %i, align 8, !dbg !130
  store i64 %i24, ptr %cend, align 8, !dbg !130
  br label %merge23, !dbg !130

else22:                                           ; preds = %merge16
  br label %merge23, !dbg !130

merge23:                                          ; preds = %else22, %then21
  %ifval25 = phi i64 [ %i24, %then21 ], [ 0, %else22 ], !dbg !130
  %i26 = load i64, ptr %i, align 8, !dbg !130
  %cend27 = load i64, ptr %cend, align 8, !dbg !130
  %lt28 = icmp slt i64 %i26, %cend27, !dbg !130
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !130
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !130
  br i1 %cond30, label %then31, label %else32, !dbg !130

then31:                                           ; preds = %merge23
  %eq34 = icmp eq i64 %chr, 46, !dbg !130
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !130
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !130
  br i1 %cond36, label %then37, label %else38, !dbg !130

else32:                                           ; preds = %merge23
  br label %merge33, !dbg !131

merge33:                                          ; preds = %else32, %merge39
  %ifval61 = phi i64 [ %ifval60, %merge39 ], [ 0, %else32 ], !dbg !131
  %i62 = load i64, ptr %i, align 8, !dbg !128
  %add63 = add i64 %i62, 1, !dbg !128
  store i64 %add63, ptr %i, align 8, !dbg !128
  br label %while.cond, !dbg !128

then37:                                           ; preds = %then31
  %seg40 = load i64, ptr %seg, align 8, !dbg !130
  %eq41 = icmp eq i64 %seg40, 0, !dbg !130
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !130
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !130
  br i1 %cond43, label %then44, label %else45, !dbg !130

else38:                                           ; preds = %then31
  %call53 = call i1 @is_digit(i64 %chr), !dbg !132
  %p.i64 = zext i1 %call53 to i64, !dbg !132
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !132
  %not = zext i1 %not.cmp to i64, !dbg !132
  %cond54 = trunc i64 %not to i1, !dbg !132
  br i1 %cond54, label %then55, label %else56, !dbg !132

merge39:                                          ; preds = %merge57, %merge52
  %ifval60 = phi i64 [ 0, %merge52 ], [ %add59, %merge57 ], !dbg !131
  br label %merge33, !dbg !131

then44:                                           ; preds = %then37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !133

else45:                                           ; preds = %then37
  br label %merge46, !dbg !133

merge46:                                          ; preds = %else45
  %dots47 = load i64, ptr %dots, align 8, !dbg !134
  %add = add i64 %dots47, 1, !dbg !134
  store i64 %add, ptr %dots, align 8, !dbg !134
  %dots48 = load i64, ptr %dots, align 8, !dbg !134
  %gt = icmp sgt i64 %dots48, 2, !dbg !134
  %gt.i64 = zext i1 %gt to i64, !dbg !134
  %cond49 = trunc i64 %gt.i64 to i1, !dbg !134
  br i1 %cond49, label %then50, label %else51, !dbg !134

then50:                                           ; preds = %merge46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !135

else51:                                           ; preds = %merge46
  br label %merge52, !dbg !135

merge52:                                          ; preds = %else51
  store i64 0, ptr %seg, align 8, !dbg !132
  br label %merge39, !dbg !132

then55:                                           ; preds = %else38
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !136

else56:                                           ; preds = %else38
  br label %merge57, !dbg !136

merge57:                                          ; preds = %else56
  %seg58 = load i64, ptr %seg, align 8, !dbg !131
  %add59 = add i64 %seg58, 1, !dbg !131
  store i64 %add59, ptr %seg, align 8, !dbg !131
  br label %merge39, !dbg !131

then66:                                           ; preds = %while.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !137

else67:                                           ; preds = %while.end
  br label %merge68, !dbg !137

merge68:                                          ; preds = %else67
  %seg69 = load i64, ptr %seg, align 8, !dbg !137
  %eq70 = icmp eq i64 %seg69, 0, !dbg !137
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !137
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !137
  br i1 %cond72, label %then73, label %else74, !dbg !137

then73:                                           ; preds = %merge68
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !138

else74:                                           ; preds = %merge68
  br label %merge75, !dbg !138

merge75:                                          ; preds = %else74
  %ver76 = load ptr, ptr %ver, align 8, !dbg !139
  %v.i6477 = ptrtoint ptr %ver76 to i64, !dbg !139
  %cend78 = load i64, ptr %cend, align 8, !dbg !139
  %a.ptr = inttoptr i64 %v.i6477 to ptr, !dbg !139
  %call79 = call ptr @validate_suffix(ptr %a.ptr, i64 %cend78), !dbg !139
  %r.i64 = ptrtoint ptr %call79 to i64, !dbg !139
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !139
  ret ptr %ret.ptr, !dbg !139
}

define ptr @validate_manifest(ptr %0) !dbg !140 {
entry:
  %m = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %m, align 8, !dbg !139
  %m1 = load ptr, ptr %m, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !139
  %module_path = load i64, ptr %field, align 8, !dbg !139
  %call = call i64 @len(i64 %module_path), !dbg !139
  %eq = icmp eq i64 %call, 0, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  %cond = trunc i64 %eq.i64 to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %m2 = load ptr, ptr %m, align 8, !dbg !148
  %v.i643 = ptrtoint ptr %m2 to i64, !dbg !148
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !148
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !148
  %module_path6 = load i64, ptr %field5, align 8, !dbg !148
  %a.ptr = inttoptr i64 %module_path6 to ptr, !dbg !148
  %call7 = call ptr @validate_module_path(ptr %a.ptr), !dbg !148
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !148
  %path_err = alloca i64, align 8, !dbg !148
  store i64 %r.i64, ptr %path_err, align 8, !dbg !148
    #dbg_declare(ptr %path_err, !142, !DIExpression(), !149)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !148
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !148
  %strne = zext i1 %strne.cmp to i64, !dbg !148
  %cond8 = trunc i64 %strne to i1, !dbg !148
  br i1 %cond8, label %then9, label %else10, !dbg !148

then9:                                            ; preds = %merge
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !150
  ret ptr %ret.ptr, !dbg !150

else10:                                           ; preds = %merge
  br label %merge11, !dbg !150

merge11:                                          ; preds = %else10
  %m12 = load ptr, ptr %m, align 8, !dbg !150
  %v.i6413 = ptrtoint ptr %m12 to i64, !dbg !150
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !150
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !150
  %version = load i64, ptr %field15, align 8, !dbg !150
  %call16 = call i64 @len(i64 %version), !dbg !150
  %eq17 = icmp eq i64 %call16, 0, !dbg !150
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !150
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !150
  br i1 %cond19, label %then20, label %else21, !dbg !150

then20:                                           ; preds = %merge11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !151

else21:                                           ; preds = %merge11
  br label %merge22, !dbg !151

merge22:                                          ; preds = %else21
  %m23 = load ptr, ptr %m, align 8, !dbg !152
  %v.i6424 = ptrtoint ptr %m23 to i64, !dbg !152
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !152
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !152
  %version27 = load i64, ptr %field26, align 8, !dbg !152
  %a.ptr28 = inttoptr i64 %version27 to ptr, !dbg !152
  %call29 = call ptr @validate_version(ptr %a.ptr28), !dbg !152
  %r.i6430 = ptrtoint ptr %call29 to i64, !dbg !152
  %ver_err = alloca i64, align 8, !dbg !152
  store i64 %r.i6430, ptr %ver_err, align 8, !dbg !152
    #dbg_declare(ptr %ver_err, !143, !DIExpression(), !153)
  %streq31 = call i64 @str_eq(i64 %r.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !152
  %strne.cmp32 = icmp eq i64 %streq31, 0, !dbg !152
  %strne33 = zext i1 %strne.cmp32 to i64, !dbg !152
  %cond34 = trunc i64 %strne33 to i1, !dbg !152
  br i1 %cond34, label %then35, label %else36, !dbg !152

then35:                                           ; preds = %merge22
  %ret.ptr38 = inttoptr i64 %r.i6430 to ptr, !dbg !154
  ret ptr %ret.ptr38, !dbg !154

else36:                                           ; preds = %merge22
  br label %merge37, !dbg !154

merge37:                                          ; preds = %else36
  %m39 = load ptr, ptr %m, align 8, !dbg !155
  %v.i6440 = ptrtoint ptr %m39 to i64, !dbg !155
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !155
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 6, !dbg !155
  %dependencies = load i64, ptr %field42, align 8, !dbg !155
  %call43 = call i64 @List.len(i64 %dependencies), !dbg !155
  %dep_len = alloca i64, align 8, !dbg !155
  store i64 %call43, ptr %dep_len, align 8, !dbg !155
    #dbg_declare(ptr %dep_len, !144, !DIExpression(), !156)
  %m44 = load ptr, ptr %m, align 8, !dbg !155
  %v.i6445 = ptrtoint ptr %m44 to i64, !dbg !155
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !155
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 7, !dbg !155
  %dep_versions = load i64, ptr %field47, align 8, !dbg !155
  %call48 = call i64 @List.len(i64 %dep_versions), !dbg !155
  %ne = icmp ne i64 %call48, %call43, !dbg !155
  %ne.i64 = zext i1 %ne to i64, !dbg !155
  %cond49 = trunc i64 %ne.i64 to i1, !dbg !155
  br i1 %cond49, label %then50, label %else51, !dbg !155

then50:                                           ; preds = %merge37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !157

else51:                                           ; preds = %merge37
  br label %merge52, !dbg !157

merge52:                                          ; preds = %else51
  %m53 = load ptr, ptr %m, align 8, !dbg !157
  %v.i6454 = ptrtoint ptr %m53 to i64, !dbg !157
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !157
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 8, !dbg !157
  %dep_kinds = load i64, ptr %field56, align 8, !dbg !157
  %call57 = call i64 @List.len(i64 %dep_kinds), !dbg !157
  %ne58 = icmp ne i64 %call57, %call43, !dbg !157
  %ne.i6459 = zext i1 %ne58 to i64, !dbg !157
  %cond60 = trunc i64 %ne.i6459 to i1, !dbg !157
  br i1 %cond60, label %then61, label %else62, !dbg !157

then61:                                           ; preds = %merge52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !158

else62:                                           ; preds = %merge52
  br label %merge63, !dbg !158

merge63:                                          ; preds = %else62
  %m64 = load ptr, ptr %m, align 8, !dbg !158
  %v.i6465 = ptrtoint ptr %m64 to i64, !dbg !158
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !158
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 9, !dbg !158
  %dep_paths = load i64, ptr %field67, align 8, !dbg !158
  %call68 = call i64 @List.len(i64 %dep_paths), !dbg !158
  %ne69 = icmp ne i64 %call68, %call43, !dbg !158
  %ne.i6470 = zext i1 %ne69 to i64, !dbg !158
  %cond71 = trunc i64 %ne.i6470 to i1, !dbg !158
  br i1 %cond71, label %then72, label %else73, !dbg !158

then72:                                           ; preds = %merge63
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !159

else73:                                           ; preds = %merge63
  br label %merge74, !dbg !159

merge74:                                          ; preds = %else73
  %i = alloca i64, align 8, !dbg !160
  store i64 0, ptr %i, align 8, !dbg !160
    #dbg_declare(ptr %i, !145, !DIExpression(), !161)
  br label %while.cond, !dbg !162

while.cond:                                       ; preds = %while.end93, %merge74
  %i75 = load i64, ptr %i, align 8, !dbg !162
  %lt = icmp slt i64 %i75, %call43, !dbg !162
  %lt.i64 = zext i1 %lt to i64, !dbg !162
  %cond76 = trunc i64 %lt.i64 to i1, !dbg !162
  br i1 %cond76, label %while.body, label %while.end, !dbg !162

while.body:                                       ; preds = %while.cond
  %m77 = load ptr, ptr %m, align 8, !dbg !162
  %v.i6478 = ptrtoint ptr %m77 to i64, !dbg !162
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !162
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 6, !dbg !162
  %dependencies81 = load i64, ptr %field80, align 8, !dbg !162
  %i82 = load i64, ptr %i, align 8, !dbg !162
  %idx = call i64 @List.__index(i64 %dependencies81, i64 %i82), !dbg !162
  %call83 = call i64 @List.len(i64 %idx), !dbg !162
  %eq84 = icmp eq i64 %call83, 0, !dbg !162
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !162
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !162
  br i1 %cond86, label %then87, label %else88, !dbg !162

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !163

then87:                                           ; preds = %while.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !164

else88:                                           ; preds = %while.body
  br label %merge89, !dbg !164

merge89:                                          ; preds = %else88
  %j = alloca i64, align 8, !dbg !165
  %i90 = load i64, ptr %i, align 8, !dbg !165
  %add = add i64 %i90, 1, !dbg !165
  store i64 %add, ptr %j, align 8, !dbg !165
    #dbg_declare(ptr %j, !146, !DIExpression(), !166)
  br label %while.cond91, !dbg !167

while.cond91:                                     ; preds = %merge117, %merge89
  %j94 = load i64, ptr %j, align 8, !dbg !167
  %lt95 = icmp slt i64 %j94, %call43, !dbg !167
  %lt.i6496 = zext i1 %lt95 to i64, !dbg !167
  %cond97 = trunc i64 %lt.i6496 to i1, !dbg !167
  br i1 %cond97, label %while.body92, label %while.end93, !dbg !167

while.body92:                                     ; preds = %while.cond91
  %m98 = load ptr, ptr %m, align 8, !dbg !167
  %v.i6499 = ptrtoint ptr %m98 to i64, !dbg !167
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !167
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 6, !dbg !167
  %dependencies102 = load i64, ptr %field101, align 8, !dbg !167
  %i103 = load i64, ptr %i, align 8, !dbg !167
  %idx104 = call i64 @List.__index(i64 %dependencies102, i64 %i103), !dbg !167
  %m105 = load ptr, ptr %m, align 8, !dbg !167
  %v.i64106 = ptrtoint ptr %m105 to i64, !dbg !167
  %s.ptr107 = inttoptr i64 %v.i64106 to ptr, !dbg !167
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 6, !dbg !167
  %dependencies109 = load i64, ptr %field108, align 8, !dbg !167
  %j110 = load i64, ptr %j, align 8, !dbg !167
  %idx111 = call i64 @List.__index(i64 %dependencies109, i64 %j110), !dbg !167
  %eq112 = icmp eq i64 %idx104, %idx111, !dbg !167
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !167
  %cond114 = trunc i64 %eq.i64113 to i1, !dbg !167
  br i1 %cond114, label %then115, label %else116, !dbg !167

while.end93:                                      ; preds = %while.cond91
  %i121 = load i64, ptr %i, align 8, !dbg !168
  %add122 = add i64 %i121, 1, !dbg !168
  store i64 %add122, ptr %i, align 8, !dbg !168
  br label %while.cond, !dbg !168

then115:                                          ; preds = %while.body92
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !169
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !169
  %ret.ptr118 = inttoptr i64 %concat.i64 to ptr, !dbg !169
  ret ptr %ret.ptr118, !dbg !169

else116:                                          ; preds = %while.body92
  br label %merge117, !dbg !169

merge117:                                         ; preds = %else116
  %j119 = load i64, ptr %j, align 8, !dbg !170
  %add120 = add i64 %j119, 1, !dbg !170
  store i64 %add120, ptr %j, align 8, !dbg !170
  br label %while.cond91, !dbg !170
}

declare i64 @str_eq(ptr, ptr)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @dep_count(ptr %0) !dbg !171 {
entry:
  %m = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %m, align 8, !dbg !163
  %m1 = load ptr, ptr %m, align 8, !dbg !172
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !172
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !172
  %dependencies = load i64, ptr %field, align 8, !dbg !172
  %call = call i64 @List.len(i64 %dependencies), !dbg !172
  ret i64 %call, !dbg !172
}

define i1 @has_dependency(ptr %0, ptr %1) !dbg !173 {
entry:
  %m = alloca ptr, align 8, !dbg !172
  store ptr %0, ptr %m, align 8, !dbg !172
  %name = alloca ptr, align 8, !dbg !172
  store ptr %1, ptr %name, align 8, !dbg !172
  %i = alloca i64, align 8, !dbg !176
  store i64 0, ptr %i, align 8, !dbg !176
    #dbg_declare(ptr %i, !175, !DIExpression(), !177)
  br label %while.cond, !dbg !178

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !178
  %m2 = load ptr, ptr %m, align 8, !dbg !178
  %v.i64 = ptrtoint ptr %m2 to i64, !dbg !178
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !178
  %dependencies = load i64, ptr %field, align 8, !dbg !178
  %call = call i64 @List.len(i64 %dependencies), !dbg !178
  %lt = icmp slt i64 %i1, %call, !dbg !178
  %lt.i64 = zext i1 %lt to i64, !dbg !178
  %cond = trunc i64 %lt.i64 to i1, !dbg !178
  br i1 %cond, label %while.body, label %while.end, !dbg !178

while.body:                                       ; preds = %while.cond
  %m3 = load ptr, ptr %m, align 8, !dbg !178
  %v.i644 = ptrtoint ptr %m3 to i64, !dbg !178
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !178
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 6, !dbg !178
  %dependencies7 = load i64, ptr %field6, align 8, !dbg !178
  %i8 = load i64, ptr %i, align 8, !dbg !178
  %idx = call i64 @List.__index(i64 %dependencies7, i64 %i8), !dbg !178
  %name9 = load ptr, ptr %name, align 8, !dbg !178
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !178
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !178
  %cond11 = trunc i64 %streq to i1, !dbg !178
  br i1 %cond11, label %then, label %else, !dbg !178

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !179

then:                                             ; preds = %while.body
  ret i1 true, !dbg !180

else:                                             ; preds = %while.body
  br label %merge, !dbg !180

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !181
  %add = add i64 %i12, 1, !dbg !181
  store i64 %add, ptr %i, align 8, !dbg !181
  br label %while.cond, !dbg !181
}

define i1 @is_dev_dependency(ptr %0, i64 %1) !dbg !182 {
entry:
  %m = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %m, align 8, !dbg !179
  %index = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %index, align 8, !dbg !179
  %index1 = load i64, ptr %index, align 8, !dbg !179
  %lt = icmp slt i64 %index1, 0, !dbg !179
  %lt.i64 = zext i1 %lt to i64, !dbg !179
  %cond = trunc i64 %lt.i64 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %entry
  ret i1 false, !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %index2 = load i64, ptr %index, align 8, !dbg !183
  %m3 = load ptr, ptr %m, align 8, !dbg !183
  %v.i64 = ptrtoint ptr %m3 to i64, !dbg !183
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !183
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !183
  %dep_kinds = load i64, ptr %field, align 8, !dbg !183
  %call = call i64 @List.len(i64 %dep_kinds), !dbg !183
  %ge = icmp sge i64 %index2, %call, !dbg !183
  %ge.i64 = zext i1 %ge to i64, !dbg !183
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !183
  br i1 %cond4, label %then5, label %else6, !dbg !183

then5:                                            ; preds = %merge
  ret i1 false, !dbg !184

else6:                                            ; preds = %merge
  br label %merge7, !dbg !184

merge7:                                           ; preds = %else6
  %m8 = load ptr, ptr %m, align 8, !dbg !185
  %v.i649 = ptrtoint ptr %m8 to i64, !dbg !185
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !185
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 8, !dbg !185
  %dep_kinds12 = load i64, ptr %field11, align 8, !dbg !185
  %index13 = load i64, ptr %index, align 8, !dbg !185
  %idx = call i64 @List.__index(i64 %dep_kinds12, i64 %index13), !dbg !185
  %eq = icmp eq i64 %idx, 1, !dbg !185
  %eq.i64 = zext i1 %eq to i64, !dbg !185
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !185
  ret i1 %r.i1, !dbg !185
}

define ptr @format_dependency(ptr %0) !dbg !186 {
entry:
  %dep = alloca ptr, align 8, !dbg !185
  store ptr %0, ptr %dep, align 8, !dbg !185
  %dep1 = load ptr, ptr %dep, align 8, !dbg !189
  %v.i64 = ptrtoint ptr %dep1 to i64, !dbg !189
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !189
  %kind = load i64, ptr %field, align 8, !dbg !189
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !189
  %call = call ptr @dep_kind_name(ptr %a.ptr), !dbg !189
  %r.i64 = ptrtoint ptr %call to i64, !dbg !189
  %kind_str = alloca i64, align 8, !dbg !189
  store i64 %r.i64, ptr %kind_str, align 8, !dbg !189
    #dbg_declare(ptr %kind_str, !188, !DIExpression(), !190)
  %dep2 = load ptr, ptr %dep, align 8, !dbg !189
  %v.i643 = ptrtoint ptr %dep2 to i64, !dbg !189
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !189
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !189
  %path = load i64, ptr %field5, align 8, !dbg !189
  %call6 = call i64 @len(i64 %path), !dbg !189
  %gt = icmp sgt i64 %call6, 0, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  %dep7 = load ptr, ptr %dep, align 8, !dbg !191
  %field8 = call i64 @Dependency.__field_get_name(ptr %dep7), !dbg !191
  %concat = call ptr @__vela_string_concat(i64 %field8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !191
  %dep9 = load ptr, ptr %dep, align 8, !dbg !191
  %field10 = call i64 @Dependency.__field_get_version_req(ptr %dep9), !dbg !191
  %istr = call ptr @__vela_i64_to_string(i64 %field10), !dbg !191
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !191
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !191
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !191
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !191
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !191
  %dep15 = load ptr, ptr %dep, align 8, !dbg !191
  %field16 = call i64 @Dependency.__field_get_path(ptr %dep15), !dbg !191
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 %field16), !dbg !191
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !191
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !191
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !191
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %r.i64), !dbg !191
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !191
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !191
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !191
  %ret.ptr = inttoptr i64 %concat.i6424 to ptr, !dbg !191
  ret ptr %ret.ptr, !dbg !191

else:                                             ; preds = %entry
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  %dep25 = load ptr, ptr %dep, align 8, !dbg !191
  %v.i6426 = ptrtoint ptr %dep25 to i64, !dbg !191
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !191
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !191
  %git_url = load i64, ptr %field28, align 8, !dbg !191
  %call29 = call i64 @len(i64 %git_url), !dbg !191
  %gt30 = icmp sgt i64 %call29, 0, !dbg !191
  %gt.i6431 = zext i1 %gt30 to i64, !dbg !191
  %cond32 = trunc i64 %gt.i6431 to i1, !dbg !191
  br i1 %cond32, label %then33, label %else34, !dbg !191

then33:                                           ; preds = %merge
  %dep36 = load ptr, ptr %dep, align 8, !dbg !192
  %field37 = call i64 @Dependency.__field_get_name(ptr %dep36), !dbg !192
  %concat38 = call ptr @__vela_string_concat(i64 %field37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !192
  %dep40 = load ptr, ptr %dep, align 8, !dbg !192
  %field41 = call i64 @Dependency.__field_get_version_req(ptr %dep40), !dbg !192
  %istr42 = call ptr @__vela_i64_to_string(i64 %field41), !dbg !192
  %istr.i6443 = ptrtoint ptr %istr42 to i64, !dbg !192
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 %istr.i6443), !dbg !192
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !192
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !192
  %dep48 = load ptr, ptr %dep, align 8, !dbg !192
  %field49 = call i64 @Dependency.__field_get_git_url(ptr %dep48), !dbg !192
  %istr50 = call ptr @__vela_i64_to_string(i64 %field49), !dbg !192
  %istr.i6451 = ptrtoint ptr %istr50 to i64, !dbg !192
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 %istr.i6451), !dbg !192
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !192
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !192
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 %r.i64), !dbg !192
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !192
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !192
  %ret.ptr60 = inttoptr i64 %concat.i6459 to ptr, !dbg !192
  ret ptr %ret.ptr60, !dbg !192

else34:                                           ; preds = %merge
  br label %merge35, !dbg !192

merge35:                                          ; preds = %else34
  %dep61 = load ptr, ptr %dep, align 8, !dbg !193
  %field62 = call i64 @Dependency.__field_get_name(ptr %dep61), !dbg !193
  %concat63 = call ptr @__vela_string_concat(i64 %field62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !193
  %dep65 = load ptr, ptr %dep, align 8, !dbg !193
  %field66 = call i64 @Dependency.__field_get_version_req(ptr %dep65), !dbg !193
  %istr67 = call ptr @__vela_i64_to_string(i64 %field66), !dbg !193
  %istr.i6468 = ptrtoint ptr %istr67 to i64, !dbg !193
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 %istr.i6468), !dbg !193
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !193
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !193
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 %r.i64), !dbg !193
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !193
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !193
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !193
  %ret.ptr77 = inttoptr i64 %concat.i6476 to ptr, !dbg !193
  ret ptr %ret.ptr77, !dbg !193
}

declare ptr @__vela_i64_to_string(i64)

define ptr @format_manifest(ptr %0) !dbg !194 {
entry:
  %m = alloca ptr, align 8, !dbg !193
  store ptr %0, ptr %m, align 8, !dbg !193
  %out = alloca ptr, align 8, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !199
    #dbg_declare(ptr %out, !196, !DIExpression(), !200)
  %out1 = load ptr, ptr %out, align 8, !dbg !201
  %concat = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !201
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !201
  %m2 = load ptr, ptr %m, align 8, !dbg !201
  %field = call i64 @ModuleManifest.__field_get_module_path(ptr %m2), !dbg !201
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !201
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !201
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !201
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !201
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !201
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !201
  store i64 %concat.i646, ptr %out, align 8, !dbg !201
  %out7 = load ptr, ptr %out, align 8, !dbg !202
  %concat8 = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !202
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !202
  %m10 = load ptr, ptr %m, align 8, !dbg !202
  %field11 = call i64 @ModuleManifest.__field_get_version(ptr %m10), !dbg !202
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !202
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !202
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !202
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !202
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !202
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !202
  store i64 %concat.i6417, ptr %out, align 8, !dbg !202
  %m18 = load ptr, ptr %m, align 8, !dbg !202
  %v.i64 = ptrtoint ptr %m18 to i64, !dbg !202
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !202
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !202
  %vela_version = load i64, ptr %field19, align 8, !dbg !202
  %call = call i64 @len(i64 %vela_version), !dbg !202
  %gt = icmp sgt i64 %call, 0, !dbg !202
  %gt.i64 = zext i1 %gt to i64, !dbg !202
  %cond = trunc i64 %gt.i64 to i1, !dbg !202
  br i1 %cond, label %then, label %else, !dbg !202

then:                                             ; preds = %entry
  %out20 = load ptr, ptr %out, align 8, !dbg !203
  %concat21 = call ptr @__vela_string_concat(ptr %out20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !203
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !203
  %m23 = load ptr, ptr %m, align 8, !dbg !203
  %field24 = call i64 @ModuleManifest.__field_get_vela_version(ptr %m23), !dbg !203
  %istr25 = call ptr @__vela_i64_to_string(i64 %field24), !dbg !203
  %istr.i6426 = ptrtoint ptr %istr25 to i64, !dbg !203
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %istr.i6426), !dbg !203
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !203
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !203
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !203
  store i64 %concat.i6430, ptr %out, align 8, !dbg !203
  br label %merge, !dbg !203

else:                                             ; preds = %entry
  br label %merge, !dbg !203

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6430, %then ], [ 0, %else ], !dbg !203
  %m31 = load ptr, ptr %m, align 8, !dbg !203
  %v.i6432 = ptrtoint ptr %m31 to i64, !dbg !203
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !203
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !203
  %description = load i64, ptr %field34, align 8, !dbg !203
  %call35 = call i64 @len(i64 %description), !dbg !203
  %gt36 = icmp sgt i64 %call35, 0, !dbg !203
  %gt.i6437 = zext i1 %gt36 to i64, !dbg !203
  %cond38 = trunc i64 %gt.i6437 to i1, !dbg !203
  br i1 %cond38, label %then39, label %else40, !dbg !203

then39:                                           ; preds = %merge
  %out42 = load ptr, ptr %out, align 8, !dbg !204
  %concat43 = call ptr @__vela_string_concat(ptr %out42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !204
  %m45 = load ptr, ptr %m, align 8, !dbg !204
  %field46 = call i64 @ModuleManifest.__field_get_description(ptr %m45), !dbg !204
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 %field46), !dbg !204
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !204
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !204
  store i64 %concat.i6450, ptr %out, align 8, !dbg !204
  br label %merge41, !dbg !204

else40:                                           ; preds = %merge
  br label %merge41, !dbg !204

merge41:                                          ; preds = %else40, %then39
  %ifval51 = phi i64 [ %concat.i6450, %then39 ], [ 0, %else40 ], !dbg !204
  %m52 = load ptr, ptr %m, align 8, !dbg !204
  %v.i6453 = ptrtoint ptr %m52 to i64, !dbg !204
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !204
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 4, !dbg !204
  %license = load i64, ptr %field55, align 8, !dbg !204
  %call56 = call i64 @len(i64 %license), !dbg !204
  %gt57 = icmp sgt i64 %call56, 0, !dbg !204
  %gt.i6458 = zext i1 %gt57 to i64, !dbg !204
  %cond59 = trunc i64 %gt.i6458 to i1, !dbg !204
  br i1 %cond59, label %then60, label %else61, !dbg !204

then60:                                           ; preds = %merge41
  %out63 = load ptr, ptr %out, align 8, !dbg !205
  %concat64 = call ptr @__vela_string_concat(ptr %out63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !205
  %m66 = load ptr, ptr %m, align 8, !dbg !205
  %field67 = call i64 @ModuleManifest.__field_get_license(ptr %m66), !dbg !205
  %istr68 = call ptr @__vela_i64_to_string(i64 %field67), !dbg !205
  %istr.i6469 = ptrtoint ptr %istr68 to i64, !dbg !205
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 %istr.i6469), !dbg !205
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !205
  %concat72 = call ptr @__vela_string_concat(i64 %concat.i6471, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !205
  store i64 %concat.i6473, ptr %out, align 8, !dbg !205
  br label %merge62, !dbg !205

else61:                                           ; preds = %merge41
  br label %merge62, !dbg !205

merge62:                                          ; preds = %else61, %then60
  %ifval74 = phi i64 [ %concat.i6473, %then60 ], [ 0, %else61 ], !dbg !205
  %m75 = load ptr, ptr %m, align 8, !dbg !205
  %v.i6476 = ptrtoint ptr %m75 to i64, !dbg !205
  %s.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !205
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 10, !dbg !205
  %build_target = load i64, ptr %field78, align 8, !dbg !205
  %call79 = call i64 @len(i64 %build_target), !dbg !205
  %gt80 = icmp sgt i64 %call79, 0, !dbg !205
  %gt.i6481 = zext i1 %gt80 to i64, !dbg !205
  %cond82 = trunc i64 %gt.i6481 to i1, !dbg !205
  br i1 %cond82, label %then83, label %else84, !dbg !205

then83:                                           ; preds = %merge62
  %out86 = load ptr, ptr %out, align 8, !dbg !206
  %concat87 = call ptr @__vela_string_concat(ptr %out86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !206
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !206
  %m89 = load ptr, ptr %m, align 8, !dbg !206
  %field90 = call i64 @ModuleManifest.__field_get_build_target(ptr %m89), !dbg !206
  %istr91 = call ptr @__vela_i64_to_string(i64 %field90), !dbg !206
  %istr.i6492 = ptrtoint ptr %istr91 to i64, !dbg !206
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 %istr.i6492), !dbg !206
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !206
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !206
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !206
  store i64 %concat.i6496, ptr %out, align 8, !dbg !206
  br label %merge85, !dbg !206

else84:                                           ; preds = %merge62
  br label %merge85, !dbg !206

merge85:                                          ; preds = %else84, %then83
  %ifval97 = phi i64 [ %concat.i6496, %then83 ], [ 0, %else84 ], !dbg !206
  %m98 = load ptr, ptr %m, align 8, !dbg !206
  %v.i6499 = ptrtoint ptr %m98 to i64, !dbg !206
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !206
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 6, !dbg !206
  %dependencies = load i64, ptr %field101, align 8, !dbg !206
  %call102 = call i64 @List.len(i64 %dependencies), !dbg !206
  %gt103 = icmp sgt i64 %call102, 0, !dbg !206
  %gt.i64104 = zext i1 %gt103 to i64, !dbg !206
  %cond105 = trunc i64 %gt.i64104 to i1, !dbg !206
  br i1 %cond105, label %then106, label %else107, !dbg !206

then106:                                          ; preds = %merge85
  %out109 = load ptr, ptr %out, align 8, !dbg !207
  %concat110 = call ptr @__vela_string_concat(ptr %out109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !207
  %concat.i64111 = ptrtoint ptr %concat110 to i64, !dbg !207
  store i64 %concat.i64111, ptr %out, align 8, !dbg !207
  %i = alloca i64, align 8, !dbg !208
  store i64 0, ptr %i, align 8, !dbg !208
    #dbg_declare(ptr %i, !197, !DIExpression(), !209)
  br label %while.cond, !dbg !210

else107:                                          ; preds = %merge85
  br label %merge108, !dbg !211

merge108:                                         ; preds = %else107, %while.end
  %ifval141 = phi i64 [ 0, %while.end ], [ 0, %else107 ], !dbg !211
  %out142 = load ptr, ptr %out, align 8, !dbg !212
  %v.i64143 = ptrtoint ptr %out142 to i64, !dbg !212
  %ret.ptr = inttoptr i64 %v.i64143 to ptr, !dbg !212
  ret ptr %ret.ptr, !dbg !212

while.cond:                                       ; preds = %while.body, %then106
  %i112 = load i64, ptr %i, align 8, !dbg !210
  %m113 = load ptr, ptr %m, align 8, !dbg !210
  %v.i64114 = ptrtoint ptr %m113 to i64, !dbg !210
  %s.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !210
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 6, !dbg !210
  %dependencies117 = load i64, ptr %field116, align 8, !dbg !210
  %call118 = call i64 @List.len(i64 %dependencies117), !dbg !210
  %lt = icmp slt i64 %i112, %call118, !dbg !210
  %lt.i64 = zext i1 %lt to i64, !dbg !210
  %cond119 = trunc i64 %lt.i64 to i1, !dbg !210
  br i1 %cond119, label %while.body, label %while.end, !dbg !210

while.body:                                       ; preds = %while.cond
  %m120 = load ptr, ptr %m, align 8, !dbg !213
  %v.i64121 = ptrtoint ptr %m120 to i64, !dbg !213
  %s.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !213
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 8, !dbg !213
  %dep_kinds = load i64, ptr %field123, align 8, !dbg !213
  %i124 = load i64, ptr %i, align 8, !dbg !213
  %idx = call i64 @List.__index(i64 %dep_kinds, i64 %i124), !dbg !213
  %call125 = call i64 @dep_kind_from_int(i64 %idx), !dbg !213
  %a.ptr = inttoptr i64 %call125 to ptr, !dbg !213
  %call126 = call ptr @dep_kind_name(ptr %a.ptr), !dbg !213
  %r.i64 = ptrtoint ptr %call126 to i64, !dbg !213
  %kn = alloca i64, align 8, !dbg !213
  store i64 %r.i64, ptr %kn, align 8, !dbg !213
    #dbg_declare(ptr %kn, !198, !DIExpression(), !214)
  %out127 = load ptr, ptr %out, align 8, !dbg !215
  %concat128 = call ptr @__vela_string_concat(ptr %out127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !215
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !215
  %concat130 = call ptr @__vela_string_concat(i64 %concat.i64129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !215
  %concat.i64131 = ptrtoint ptr %concat130 to i64, !dbg !215
  %concat132 = call ptr @__vela_string_concat(i64 %concat.i64131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !215
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !215
  %concat134 = call ptr @__vela_string_concat(i64 %concat.i64133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !215
  %concat.i64135 = ptrtoint ptr %concat134 to i64, !dbg !215
  %concat136 = call ptr @__vela_string_concat(i64 %concat.i64135, i64 %r.i64), !dbg !215
  %concat.i64137 = ptrtoint ptr %concat136 to i64, !dbg !215
  %concat138 = call ptr @__vela_string_concat(i64 %concat.i64137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !215
  %concat.i64139 = ptrtoint ptr %concat138 to i64, !dbg !215
  store i64 %concat.i64139, ptr %out, align 8, !dbg !215
  %i140 = load i64, ptr %i, align 8, !dbg !211
  %add = add i64 %i140, 1, !dbg !211
  store i64 %add, ptr %i, align 8, !dbg !211
  br label %while.cond, !dbg !211

while.end:                                        ; preds = %while.cond
  br label %merge108, !dbg !211
}

define ptr @manifest_summary(ptr %0) !dbg !216 {
entry:
  %m = alloca ptr, align 8, !dbg !212
  store ptr %0, ptr %m, align 8, !dbg !212
  %m1 = load ptr, ptr %m, align 8, !dbg !219
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !219
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !219
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !219
  %dependencies = load i64, ptr %field, align 8, !dbg !219
  %call = call i64 @List.len(i64 %dependencies), !dbg !219
  %n = alloca i64, align 8, !dbg !219
  store i64 %call, ptr %n, align 8, !dbg !219
    #dbg_declare(ptr %n, !218, !DIExpression(), !220)
  %m2 = load ptr, ptr %m, align 8, !dbg !221
  %field3 = call i64 @ModuleManifest.__field_get_module_path(ptr %m2), !dbg !221
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !221
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !221
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !221
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !221
  %m4 = load ptr, ptr %m, align 8, !dbg !221
  %field5 = call i64 @ModuleManifest.__field_get_version(ptr %m4), !dbg !221
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !221
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !221
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i647), !dbg !221
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !221
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !221
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !221
  %istr12 = call ptr @__vela_i64_to_string(i64 %call), !dbg !221
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !221
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6413), !dbg !221
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !221
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !221
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !221
  %ret.ptr = inttoptr i64 %concat.i6417 to ptr, !dbg !221
  ret ptr %ret.ptr, !dbg !221
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/manifest.vl", directory: ".")
!2 = distinct !DISubprogram(name: "is_digit", linkageName: "is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 52, column: 31, scope: !2)
!6 = !DILocation(line: 53, column: 5, scope: !2)
!7 = distinct !DISubprogram(name: "is_upper", linkageName: "is_upper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 57, column: 31, scope: !7)
!9 = !DILocation(line: 58, column: 5, scope: !7)
!10 = distinct !DISubprogram(name: "is_sfx_char", linkageName: "is_sfx_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 62, column: 22, scope: !10)
!12 = !DILocation(line: 63, column: 22, scope: !10)
!13 = !DILocation(line: 64, column: 32, scope: !10)
!14 = !DILocation(line: 65, column: 18, scope: !10)
!15 = !DILocation(line: 66, column: 18, scope: !10)
!16 = !DILocation(line: 67, column: 5, scope: !10)
!17 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19, !21, !22, !23}
!19 = !DILocalVariable(name: "i", scope: !17, file: !1, line: 74, type: !20)
!20 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!21 = !DILocalVariable(name: "limit", scope: !17, file: !1, line: 75, type: !20)
!22 = !DILocalVariable(name: "ok", scope: !17, file: !1, line: 77, type: !20)
!23 = !DILocalVariable(name: "j", scope: !17, file: !1, line: 78, type: !20)
!24 = !DILocation(line: 72, column: 28, scope: !17)
!25 = !DILocation(line: 73, column: 40, scope: !17)
!26 = !DILocation(line: 74, column: 5, scope: !17)
!27 = !DILocation(line: 74, scope: !17)
!28 = !DILocation(line: 75, column: 5, scope: !17)
!29 = !DILocation(line: 75, scope: !17)
!30 = !DILocation(line: 76, column: 5, scope: !17)
!31 = !DILocation(line: 77, column: 9, scope: !17)
!32 = !DILocation(line: 77, scope: !17)
!33 = !DILocation(line: 78, column: 9, scope: !17)
!34 = !DILocation(line: 78, scope: !17)
!35 = !DILocation(line: 79, column: 9, scope: !17)
!36 = !DILocation(line: 89, column: 5, scope: !17)
!37 = !DILocation(line: 84, column: 15, scope: !17)
!38 = !DILocation(line: 81, column: 20, scope: !17)
!39 = !DILocation(line: 82, column: 19, scope: !17)
!40 = !DILocation(line: 86, column: 17, scope: !17)
!41 = !DILocation(line: 87, column: 11, scope: !17)
!42 = distinct !DISubprogram(name: "new_dependency", linkageName: "new_dependency", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 95, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "new_manifest", linkageName: "new_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 108, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "new_manifest_error", linkageName: "new_manifest_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 126, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "dep_kind_name", linkageName: "dep_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 139, column: 34, scope: !48)
!50 = !DILocation(line: 141, column: 5, scope: !48)
!51 = !DILocation(line: 136, column: 32, scope: !48)
!52 = !DILocation(line: 137, column: 29, scope: !48)
!53 = !DILocation(line: 138, column: 31, scope: !48)
!54 = distinct !DISubprogram(name: "dep_kind_from_int", linkageName: "dep_kind_from_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 145, column: 17, scope: !54)
!56 = !DILocation(line: 146, column: 17, scope: !54)
!57 = !DILocation(line: 147, column: 17, scope: !54)
!58 = !DILocation(line: 148, column: 5, scope: !54)
!59 = distinct !DISubprogram(name: "validate_module_path", linkageName: "validate_module_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63}
!61 = !DILocalVariable(name: "has_dot", scope: !59, file: !1, line: 153, type: !20)
!62 = !DILocalVariable(name: "i", scope: !59, file: !1, line: 154, type: !20)
!63 = !DILocalVariable(name: "b", scope: !59, file: !1, line: 156, type: !20)
!64 = !DILocation(line: 152, column: 26, scope: !59)
!65 = !DILocation(line: 153, column: 5, scope: !59)
!66 = !DILocation(line: 153, scope: !59)
!67 = !DILocation(line: 154, column: 5, scope: !59)
!68 = !DILocation(line: 154, scope: !59)
!69 = !DILocation(line: 155, column: 5, scope: !59)
!70 = !DILocation(line: 156, column: 9, scope: !59)
!71 = !DILocation(line: 156, scope: !59)
!72 = !DILocation(line: 160, column: 11, scope: !59)
!73 = !DILocation(line: 157, column: 30, scope: !59)
!74 = !DILocation(line: 158, column: 22, scope: !59)
!75 = !DILocation(line: 159, column: 26, scope: !59)
!76 = !DILocation(line: 162, column: 22, scope: !59)
!77 = !DILocation(line: 163, column: 5, scope: !59)
!78 = distinct !DISubprogram(name: "validate_suffix", linkageName: "validate_suffix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82, !83}
!80 = !DILocalVariable(name: "mode", scope: !78, file: !1, line: 168, type: !20)
!81 = !DILocalVariable(name: "i", scope: !78, file: !1, line: 171, type: !20)
!82 = !DILocalVariable(name: "slen", scope: !78, file: !1, line: 176, type: !20)
!83 = !DILocalVariable(name: "c", scope: !78, file: !1, line: 178, type: !20)
!84 = !DILocation(line: 167, column: 27, scope: !78)
!85 = !DILocation(line: 168, column: 5, scope: !78)
!86 = !DILocation(line: 168, scope: !78)
!87 = !DILocation(line: 169, column: 30, scope: !78)
!88 = !DILocation(line: 170, column: 30, scope: !78)
!89 = !DILocation(line: 171, column: 5, scope: !78)
!90 = !DILocation(line: 171, scope: !78)
!91 = !DILocation(line: 174, column: 9, scope: !78)
!92 = !DILocation(line: 176, column: 5, scope: !78)
!93 = !DILocation(line: 176, scope: !78)
!94 = !DILocation(line: 177, column: 5, scope: !78)
!95 = !DILocation(line: 173, column: 24, scope: !78)
!96 = !DILocation(line: 178, column: 9, scope: !78)
!97 = !DILocation(line: 178, scope: !78)
!98 = !DILocation(line: 191, column: 11, scope: !78)
!99 = !DILocation(line: 183, column: 18, scope: !78)
!100 = !DILocation(line: 189, column: 18, scope: !78)
!101 = !DILocation(line: 180, column: 28, scope: !78)
!102 = !DILocation(line: 181, column: 28, scope: !78)
!103 = !DILocation(line: 182, column: 18, scope: !78)
!104 = !DILocation(line: 187, column: 17, scope: !78)
!105 = !DILocation(line: 186, column: 32, scope: !78)
!106 = !DILocation(line: 195, column: 9, scope: !78)
!107 = !DILocation(line: 197, column: 5, scope: !78)
!108 = !DILocation(line: 194, column: 24, scope: !78)
!109 = distinct !DISubprogram(name: "validate_version", linkageName: "validate_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113, !114, !115}
!111 = !DILocalVariable(name: "dots", scope: !109, file: !1, line: 202, type: !20)
!112 = !DILocalVariable(name: "seg", scope: !109, file: !1, line: 203, type: !20)
!113 = !DILocalVariable(name: "cend", scope: !109, file: !1, line: 204, type: !20)
!114 = !DILocalVariable(name: "i", scope: !109, file: !1, line: 205, type: !20)
!115 = !DILocalVariable(name: "b", scope: !109, file: !1, line: 207, type: !20)
!116 = !DILocation(line: 201, column: 25, scope: !109)
!117 = !DILocation(line: 202, column: 5, scope: !109)
!118 = !DILocation(line: 202, scope: !109)
!119 = !DILocation(line: 203, column: 5, scope: !109)
!120 = !DILocation(line: 203, scope: !109)
!121 = !DILocation(line: 204, column: 5, scope: !109)
!122 = !DILocation(line: 204, scope: !109)
!123 = !DILocation(line: 205, column: 5, scope: !109)
!124 = !DILocation(line: 205, scope: !109)
!125 = !DILocation(line: 206, column: 5, scope: !109)
!126 = !DILocation(line: 207, column: 9, scope: !109)
!127 = !DILocation(line: 207, scope: !109)
!128 = !DILocation(line: 221, column: 11, scope: !109)
!129 = !DILocation(line: 208, column: 27, scope: !109)
!130 = !DILocation(line: 209, column: 27, scope: !109)
!131 = !DILocation(line: 218, column: 21, scope: !109)
!132 = !DILocation(line: 215, column: 21, scope: !109)
!133 = !DILocation(line: 212, column: 31, scope: !109)
!134 = !DILocation(line: 213, column: 22, scope: !109)
!135 = !DILocation(line: 214, column: 31, scope: !109)
!136 = !DILocation(line: 217, column: 38, scope: !109)
!137 = !DILocation(line: 223, column: 20, scope: !109)
!138 = !DILocation(line: 224, column: 19, scope: !109)
!139 = !DILocation(line: 225, column: 5, scope: !109)
!140 = distinct !DISubprogram(name: "validate_manifest", linkageName: "validate_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146}
!142 = !DILocalVariable(name: "path_err", scope: !140, file: !1, line: 230, type: !20)
!143 = !DILocalVariable(name: "ver_err", scope: !140, file: !1, line: 233, type: !20)
!144 = !DILocalVariable(name: "dep_len", scope: !140, file: !1, line: 235, type: !20)
!145 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 240, type: !20)
!146 = !DILocalVariable(name: "j", scope: !140, file: !1, line: 243, type: !20)
!147 = !DILocation(line: 229, column: 35, scope: !140)
!148 = !DILocation(line: 230, column: 5, scope: !140)
!149 = !DILocation(line: 230, scope: !140)
!150 = !DILocation(line: 231, column: 25, scope: !140)
!151 = !DILocation(line: 232, column: 31, scope: !140)
!152 = !DILocation(line: 233, column: 5, scope: !140)
!153 = !DILocation(line: 233, scope: !140)
!154 = !DILocation(line: 234, column: 24, scope: !140)
!155 = !DILocation(line: 235, column: 5, scope: !140)
!156 = !DILocation(line: 235, scope: !140)
!157 = !DILocation(line: 236, column: 42, scope: !140)
!158 = !DILocation(line: 237, column: 39, scope: !140)
!159 = !DILocation(line: 238, column: 39, scope: !140)
!160 = !DILocation(line: 240, column: 5, scope: !140)
!161 = !DILocation(line: 240, scope: !140)
!162 = !DILocation(line: 241, column: 5, scope: !140)
!163 = !DILocation(line: 252, column: 5, scope: !140)
!164 = !DILocation(line: 242, column: 43, scope: !140)
!165 = !DILocation(line: 243, column: 9, scope: !140)
!166 = !DILocation(line: 243, scope: !140)
!167 = !DILocation(line: 244, column: 9, scope: !140)
!168 = !DILocation(line: 250, column: 11, scope: !140)
!169 = !DILocation(line: 246, column: 17, scope: !140)
!170 = !DILocation(line: 248, column: 15, scope: !140)
!171 = distinct !DISubprogram(name: "dep_count", linkageName: "dep_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!172 = !DILocation(line: 256, column: 5, scope: !171)
!173 = distinct !DISubprogram(name: "has_dependency", linkageName: "has_dependency", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !174)
!174 = !{!175}
!175 = !DILocalVariable(name: "i", scope: !173, file: !1, line: 260, type: !20)
!176 = !DILocation(line: 260, column: 5, scope: !173)
!177 = !DILocation(line: 260, scope: !173)
!178 = !DILocation(line: 261, column: 5, scope: !173)
!179 = !DILocation(line: 265, column: 5, scope: !173)
!180 = !DILocation(line: 262, column: 40, scope: !173)
!181 = !DILocation(line: 263, column: 11, scope: !173)
!182 = distinct !DISubprogram(name: "is_dev_dependency", linkageName: "is_dev_dependency", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!183 = !DILocation(line: 269, column: 20, scope: !182)
!184 = !DILocation(line: 270, column: 37, scope: !182)
!185 = !DILocation(line: 271, column: 5, scope: !182)
!186 = distinct !DISubprogram(name: "format_dependency", linkageName: "format_dependency", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188}
!188 = !DILocalVariable(name: "kind_str", scope: !186, file: !1, line: 275, type: !20)
!189 = !DILocation(line: 275, column: 5, scope: !186)
!190 = !DILocation(line: 275, scope: !186)
!191 = !DILocation(line: 277, column: 9, scope: !186)
!192 = !DILocation(line: 280, column: 9, scope: !186)
!193 = !DILocation(line: 282, column: 5, scope: !186)
!194 = distinct !DISubprogram(name: "format_manifest", linkageName: "format_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !195)
!195 = !{!196, !197, !198}
!196 = !DILocalVariable(name: "out", scope: !194, file: !1, line: 286, type: !20)
!197 = !DILocalVariable(name: "i", scope: !194, file: !1, line: 303, type: !20)
!198 = !DILocalVariable(name: "kn", scope: !194, file: !1, line: 305, type: !20)
!199 = !DILocation(line: 286, column: 5, scope: !194)
!200 = !DILocation(line: 286, scope: !194)
!201 = !DILocation(line: 287, column: 9, scope: !194)
!202 = !DILocation(line: 288, column: 9, scope: !194)
!203 = !DILocation(line: 290, column: 13, scope: !194)
!204 = !DILocation(line: 293, column: 13, scope: !194)
!205 = !DILocation(line: 296, column: 13, scope: !194)
!206 = !DILocation(line: 299, column: 13, scope: !194)
!207 = !DILocation(line: 302, column: 13, scope: !194)
!208 = !DILocation(line: 303, column: 9, scope: !194)
!209 = !DILocation(line: 303, scope: !194)
!210 = !DILocation(line: 304, column: 9, scope: !194)
!211 = !DILocation(line: 307, column: 15, scope: !194)
!212 = !DILocation(line: 310, column: 5, scope: !194)
!213 = !DILocation(line: 305, column: 13, scope: !194)
!214 = !DILocation(line: 305, scope: !194)
!215 = !DILocation(line: 306, column: 17, scope: !194)
!216 = distinct !DISubprogram(name: "manifest_summary", linkageName: "manifest_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218}
!218 = !DILocalVariable(name: "n", scope: !216, file: !1, line: 314, type: !20)
!219 = !DILocation(line: 314, column: 5, scope: !216)
!220 = !DILocation(line: 314, scope: !216)
!221 = !DILocation(line: 315, column: 5, scope: !216)
