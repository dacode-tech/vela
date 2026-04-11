; ModuleID = 'bootstrap/stage2/src/tools/mod/resolve.vl'
source_filename = "bootstrap/stage2/src/tools/mod/resolve.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"major conflict: \00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" vs \00" }>
@.vstr.6 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"no versions available for \00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.8 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"conflicts[ci]}\00" }>
@.vstr.9 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c": major-version split applied\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"no version satisfies constraints for \00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"dep.package_name}\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.15 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dep.version}\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" fails \00" }>
@.vstr.17 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"reqs[j].version_req}\00" }>
@.vstr.18 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"dep.package_name}\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.20 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dep.version}\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" is rejected\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"Resolution Report:\0A\00" }>
@.vstr.24 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"Status: success\0A\00" }>
@.vstr.25 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Status: failed\0A\00" }>
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.27 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"d.package_name}\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.29 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"d.version}\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Errors:\0A\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  - \00" }>
@.vstr.33 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"result.errors[j]}\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

declare void @println(ptr)

define internal i1 @str_has(ptr %0, ptr %1) !dbg !2 {
entry:
  %haystack = alloca ptr, align 8
  store ptr %0, ptr %haystack, align 8
  %needle = alloca ptr, align 8
  store ptr %1, ptr %needle, align 8
  %needle1 = load ptr, ptr %needle, align 8
  %v.i64 = ptrtoint ptr %needle1 to i64
  %call = call i64 @len(i64 %v.i64)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 true, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %haystack2 = load ptr, ptr %haystack, align 8, !dbg !11
  %v.i643 = ptrtoint ptr %haystack2 to i64, !dbg !11
  %call4 = call i64 @len(i64 %v.i643), !dbg !11
  %needle5 = load ptr, ptr %needle, align 8, !dbg !11
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !11
  %call7 = call i64 @len(i64 %v.i646), !dbg !11
  %lt = icmp slt i64 %call4, %call7, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond8, label %then9, label %else10, !dbg !11

then9:                                            ; preds = %merge
  ret i1 false, !dbg !12

else10:                                           ; preds = %merge
  br label %merge11, !dbg !12

merge11:                                          ; preds = %else10
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !13
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !13
  %call14 = call i64 @len(i64 %v.i6413), !dbg !13
  %needle15 = load ptr, ptr %needle, align 8, !dbg !13
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !13
  %call17 = call i64 @len(i64 %v.i6416), !dbg !13
  %sub = sub i64 %call14, %call17, !dbg !13
  %add = add i64 %sub, 1, !dbg !13
  %limit = alloca i64, align 8, !dbg !13
  store i64 %add, ptr %limit, align 8, !dbg !13
    #dbg_declare(ptr %limit, !6, !DIExpression(), !14)
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15
    #dbg_declare(ptr %i, !8, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge51, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !17
  %lt19 = icmp slt i64 %i18, %add, !dbg !17
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !17
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !17
  br i1 %cond21, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !18
  store i64 1, ptr %ok, align 8, !dbg !18
    #dbg_declare(ptr %ok, !9, !DIExpression(), !19)
  %j = alloca i64, align 8, !dbg !20
  store i64 0, ptr %j, align 8, !dbg !20
    #dbg_declare(ptr %j, !10, !DIExpression(), !21)
  br label %while.cond22, !dbg !22

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !23

while.cond22:                                     ; preds = %merge44, %while.body
  %j25 = load i64, ptr %j, align 8, !dbg !22
  %needle26 = load ptr, ptr %needle, align 8, !dbg !22
  %v.i6427 = ptrtoint ptr %needle26 to i64, !dbg !22
  %call28 = call i64 @len(i64 %v.i6427), !dbg !22
  %lt29 = icmp slt i64 %j25, %call28, !dbg !22
  %lt.i6430 = zext i1 %lt29 to i64, !dbg !22
  %cond31 = trunc i64 %lt.i6430 to i1, !dbg !22
  br i1 %cond31, label %while.body23, label %while.end24, !dbg !22

while.body23:                                     ; preds = %while.cond22
  %haystack32 = load ptr, ptr %haystack, align 8, !dbg !22
  %v.i6433 = ptrtoint ptr %haystack32 to i64, !dbg !22
  %i34 = load i64, ptr %i, align 8, !dbg !22
  %j35 = load i64, ptr %j, align 8, !dbg !22
  %add36 = add i64 %i34, %j35, !dbg !22
  %chr = call i64 @byte_at(i64 %v.i6433, i64 %add36), !dbg !22
  %needle37 = load ptr, ptr %needle, align 8, !dbg !22
  %v.i6438 = ptrtoint ptr %needle37 to i64, !dbg !22
  %j39 = load i64, ptr %j, align 8, !dbg !22
  %chr40 = call i64 @byte_at(i64 %v.i6438, i64 %j39), !dbg !22
  %ne = icmp ne i64 %chr, %chr40, !dbg !22
  %ne.i64 = zext i1 %ne to i64, !dbg !22
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !22
  br i1 %cond41, label %then42, label %else43, !dbg !22

while.end24:                                      ; preds = %while.cond22
  %ok47 = load i64, ptr %ok, align 8, !dbg !24
  %cond48 = trunc i64 %ok47 to i1, !dbg !24
  br i1 %cond48, label %then49, label %else50, !dbg !24

then42:                                           ; preds = %while.body23
  store i64 0, ptr %ok, align 8, !dbg !25
  br label %merge44, !dbg !25

else43:                                           ; preds = %while.body23
  br label %merge44, !dbg !25

merge44:                                          ; preds = %else43, %then42
  %ifval = phi i64 [ 0, %then42 ], [ 0, %else43 ], !dbg !25
  %j45 = load i64, ptr %j, align 8, !dbg !24
  %add46 = add i64 %j45, 1, !dbg !24
  store i64 %add46, ptr %j, align 8, !dbg !24
  br label %while.cond22, !dbg !24

then49:                                           ; preds = %while.end24
  ret i1 true, !dbg !26

else50:                                           ; preds = %while.end24
  br label %merge51, !dbg !26

merge51:                                          ; preds = %else50
  %i52 = load i64, ptr %i, align 8, !dbg !27
  %add53 = add i64 %i52, 1, !dbg !27
  store i64 %add53, ptr %i, align 8, !dbg !27
  br label %while.cond, !dbg !27
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @ReqKind.Require() {
entry:
  ret i64 0, !dbg !23
}

define i64 @ReqKind.Prefer() {
entry:
  ret i64 1, !dbg !23
}

define i64 @ReqKind.Strictly() {
entry:
  ret i64 2, !dbg !23
}

define i64 @ReqKind.Reject() {
entry:
  ret i64 3, !dbg !23
}

define i64 @ConflictPolicy.PolicyError() {
entry:
  ret i64 0, !dbg !23
}

define i64 @ConflictPolicy.PolicyHighest() {
entry:
  ret i64 1, !dbg !23
}

define i64 @ConflictPolicy.PolicySplit() {
entry:
  ret i64 2, !dbg !23
}

define i64 @DepRequirement.__field_get_package_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !23
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %package_name, !dbg !23
}

define i64 @DepRequirement.__field_set_package_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepRequirement.__field_get_version_req(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !23
  %version_req = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %version_req, !dbg !23
}

define i64 @DepRequirement.__field_set_version_req(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepRequirement.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !23
  %kind = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %kind, !dbg !23
}

define i64 @DepRequirement.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepRequirement.__field_get_source_package(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !23
  %source_package = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %source_package, !dbg !23
}

define i64 @DepRequirement.__field_set_source_package(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolvedDep.__field_get_package_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !23
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %package_name, !dbg !23
}

define i64 @ResolvedDep.__field_set_package_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolvedDep.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !23
  %version = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %version, !dbg !23
}

define i64 @ResolvedDep.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolvedDep.__field_get_source(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !23
  %source = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %source, !dbg !23
}

define i64 @ResolvedDep.__field_set_source(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolvedDep.__field_get_checksum(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !23
  %checksum = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %checksum, !dbg !23
}

define i64 @ResolvedDep.__field_set_checksum(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolvedDep.__field_get_is_split(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !23
  %is_split = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %is_split, !dbg !23
}

define i64 @ResolvedDep.__field_set_is_split(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepGraph.__field_get_requirements(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !23
  %requirements = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %requirements, !dbg !23
}

define i64 @DepGraph.__field_set_requirements(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepGraph.__field_get_available_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !23
  %available_versions = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %available_versions, !dbg !23
}

define i64 @DepGraph.__field_set_available_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepGraph.__field_get_available_packages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !23
  %available_packages = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %available_packages, !dbg !23
}

define i64 @DepGraph.__field_set_available_packages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepGraph.__field_get_resolved(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !23
  %resolved = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %resolved, !dbg !23
}

define i64 @DepGraph.__field_set_resolved(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepGraph.__field_get_conflict_policy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !23
  %conflict_policy = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %conflict_policy, !dbg !23
}

define i64 @DepGraph.__field_set_conflict_policy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepGraph.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !23
  %errors = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %errors, !dbg !23
}

define i64 @DepGraph.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @DepGraph.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !23
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %warnings, !dbg !23
}

define i64 @DepGraph.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolutionResult.__field_get_success(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !23
  %success = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %success, !dbg !23
}

define i64 @ResolutionResult.__field_set_success(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolutionResult.__field_get_resolved(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !23
  %resolved = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %resolved, !dbg !23
}

define i64 @ResolutionResult.__field_set_resolved(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolutionResult.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !23
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %warnings, !dbg !23
}

define i64 @ResolutionResult.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define i64 @ResolutionResult.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !23
  %errors = load i64, ptr %f.ptr, align 8, !dbg !23
  ret i64 %errors, !dbg !23
}

define i64 @ResolutionResult.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !23
  store i64 %1, ptr %f.ptr, align 8, !dbg !23
  ret i64 0, !dbg !23
}

define ptr @create_dep_graph() !dbg !28 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %call = call i64 @List.new(), !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 %call, ptr %field, align 8, !dbg !29
  %call1 = call i64 @List.new(), !dbg !29
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 %call1, ptr %field2, align 8, !dbg !29
  %call3 = call i64 @List.new(), !dbg !29
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 %call3, ptr %field4, align 8, !dbg !29
  %call5 = call i64 @List.new(), !dbg !29
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !29
  store i64 %call5, ptr %field6, align 8, !dbg !29
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !29
  store i64 0, ptr %field7, align 8, !dbg !29
  %call8 = call i64 @List.new(), !dbg !29
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !29
  store i64 %call8, ptr %field9, align 8, !dbg !29
  %call10 = call i64 @List.new(), !dbg !29
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !29
  store i64 %call10, ptr %field11, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @create_resolution_result() !dbg !30 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 1, ptr %field, align 8, !dbg !31
  %call = call i64 @List.new(), !dbg !31
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !31
  store i64 %call, ptr %field1, align 8, !dbg !31
  %call2 = call i64 @List.new(), !dbg !31
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !31
  store i64 %call2, ptr %field3, align 8, !dbg !31
  %call4 = call i64 @List.new(), !dbg !31
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !31
  store i64 %call4, ptr %field5, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !31
  ret ptr %ret.ptr, !dbg !31
}

define void @add_requirement(ptr %0, ptr %1) !dbg !32 {
entry:
  %graph = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %graph, align 8, !dbg !31
  %req = alloca ptr, align 8, !dbg !31
  store ptr %1, ptr %req, align 8, !dbg !31
  %graph1 = load ptr, ptr %graph, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %graph1 to i64, !dbg !31
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %requirements = load i64, ptr %field, align 8, !dbg !31
  %req2 = load ptr, ptr %req, align 8, !dbg !31
  %v.i643 = ptrtoint ptr %req2 to i64, !dbg !31
  %call = call i64 @List.push(i64 %requirements, i64 %v.i643), !dbg !31
  ret void, !dbg !31
}

declare i64 @List.push(i64, i64)

define void @add_available(ptr %0, ptr %1, ptr %2) !dbg !33 {
entry:
  %graph = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %graph, align 8, !dbg !31
  %pkg = alloca ptr, align 8, !dbg !31
  store ptr %1, ptr %pkg, align 8, !dbg !31
  %ver = alloca ptr, align 8, !dbg !31
  store ptr %2, ptr %ver, align 8, !dbg !31
  %graph1 = load ptr, ptr %graph, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %graph1 to i64, !dbg !31
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !31
  %available_packages = load i64, ptr %field, align 8, !dbg !31
  %pkg2 = load ptr, ptr %pkg, align 8, !dbg !31
  %v.i643 = ptrtoint ptr %pkg2 to i64, !dbg !31
  %call = call i64 @List.push(i64 %available_packages, i64 %v.i643), !dbg !31
  %graph4 = load ptr, ptr %graph, align 8, !dbg !31
  %v.i645 = ptrtoint ptr %graph4 to i64, !dbg !31
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !31
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !31
  %available_versions = load i64, ptr %field7, align 8, !dbg !31
  %ver8 = load ptr, ptr %ver, align 8, !dbg !31
  %v.i649 = ptrtoint ptr %ver8 to i64, !dbg !31
  %call10 = call i64 @List.push(i64 %available_versions, i64 %v.i649), !dbg !31
  ret void, !dbg !31
}

define internal ptr @parse_ver(ptr %0) !dbg !34 {
entry:
  %v = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %v, align 8, !dbg !31
  %parts = alloca i64, align 8, !dbg !39
  %call = call i64 @List.new(), !dbg !39
  store i64 %call, ptr %parts, align 8, !dbg !39
    #dbg_declare(ptr %parts, !36, !DIExpression(), !40)
  %cur = alloca i64, align 8, !dbg !41
  store i64 0, ptr %cur, align 8, !dbg !41
    #dbg_declare(ptr %cur, !37, !DIExpression(), !42)
  %v1 = load ptr, ptr %v, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %v1 to i64, !dbg !43
  %call2 = call i64 @len(i64 %v.i64), !dbg !43
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43
  br label %for.cond, !dbg !43

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !43
  %cmp = icmp slt i64 %i3, %call2, !dbg !43
  br i1 %cmp, label %for.body, label %for.end, !dbg !43

for.body:                                         ; preds = %for.cond
  %v4 = load ptr, ptr %v, align 8, !dbg !44
  %v.i645 = ptrtoint ptr %v4 to i64, !dbg !44
  %i6 = load i64, ptr %i, align 8, !dbg !44
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !44
  %ch = alloca i64, align 8, !dbg !44
  store i64 %chr, ptr %ch, align 8, !dbg !44
    #dbg_declare(ptr %ch, !38, !DIExpression(), !45)
  %eq = icmp eq i64 %chr, 46, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

for.inc:                                          ; preds = %merge20
  %i.cur = load i64, ptr %i, align 8, !dbg !46
  %i.next = add i64 %i.cur, 1, !dbg !46
  store i64 %i.next, ptr %i, align 8, !dbg !46
  br label %for.cond, !dbg !46

for.end:                                          ; preds = %for.cond
  %parts28 = load i64, ptr %parts, align 8, !dbg !46
  %cur29 = load i64, ptr %cur, align 8, !dbg !46
  %call30 = call i64 @List.push(i64 %parts28, i64 %cur29), !dbg !46
  %parts31 = load i64, ptr %parts, align 8, !dbg !47
  %ret.ptr = inttoptr i64 %parts31 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47

then:                                             ; preds = %for.body
  %parts7 = load i64, ptr %parts, align 8, !dbg !44
  %cur8 = load i64, ptr %cur, align 8, !dbg !44
  %call9 = call i64 @List.push(i64 %parts7, i64 %cur8), !dbg !44
  br label %merge, !dbg !44

else:                                             ; preds = %for.body
  br label %merge, !dbg !44

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !44
  %eq10 = icmp eq i64 %chr, 46, !dbg !44
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !44
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !44
  br i1 %cond12, label %then13, label %else14, !dbg !44

then13:                                           ; preds = %merge
  store i64 0, ptr %cur, align 8, !dbg !48
  br label %merge15, !dbg !48

else14:                                           ; preds = %merge
  br label %merge15, !dbg !48

merge15:                                          ; preds = %else14, %then13
  %ifval16 = phi i64 [ 0, %then13 ], [ 0, %else14 ], !dbg !48
  %ge = icmp sge i64 %chr, 48, !dbg !48
  %ge.i64 = zext i1 %ge to i64, !dbg !48
  %cond17 = trunc i64 %ge.i64 to i1, !dbg !48
  br i1 %cond17, label %then18, label %else19, !dbg !48

then18:                                           ; preds = %merge15
  %le = icmp sle i64 %chr, 57, !dbg !48
  %le.i64 = zext i1 %le to i64, !dbg !48
  %cond21 = trunc i64 %le.i64 to i1, !dbg !48
  br i1 %cond21, label %then22, label %else23, !dbg !48

else19:                                           ; preds = %merge15
  br label %merge20, !dbg !46

merge20:                                          ; preds = %else19, %merge24
  %ifval27 = phi i64 [ %ifval26, %merge24 ], [ 0, %else19 ], !dbg !46
  br label %for.inc, !dbg !46

then22:                                           ; preds = %then18
  %cur25 = load i64, ptr %cur, align 8, !dbg !46
  %mul = mul i64 %cur25, 10, !dbg !46
  %sub = sub i64 %chr, 48, !dbg !46
  %add = add i64 %mul, %sub, !dbg !46
  store i64 %add, ptr %cur, align 8, !dbg !46
  br label %merge24, !dbg !46

else23:                                           ; preds = %then18
  br label %merge24, !dbg !46

merge24:                                          ; preds = %else23, %then22
  %ifval26 = phi i64 [ %add, %then22 ], [ 0, %else23 ], !dbg !46
  br label %merge20, !dbg !46
}

define i64 @compare_ver_str(ptr %0, ptr %1) !dbg !49 {
entry:
  %a = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %a, align 8, !dbg !47
  %b = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %b, align 8, !dbg !47
  %a1 = load ptr, ptr %a, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !56
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %call = call ptr @parse_ver(ptr %a.ptr), !dbg !56
  %r.i64 = ptrtoint ptr %call to i64, !dbg !56
  %pa = alloca i64, align 8, !dbg !56
  store i64 %r.i64, ptr %pa, align 8, !dbg !56
    #dbg_declare(ptr %pa, !51, !DIExpression(), !57)
  %b2 = load ptr, ptr %b, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !58
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !58
  %call5 = call ptr @parse_ver(ptr %a.ptr4), !dbg !58
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !58
  %pb = alloca i64, align 8, !dbg !58
  store i64 %r.i646, ptr %pb, align 8, !dbg !58
    #dbg_declare(ptr %pb, !52, !DIExpression(), !59)
  %i = alloca i64, align 8, !dbg !60
  store i64 0, ptr %i, align 8, !dbg !60
    #dbg_declare(ptr %i, !53, !DIExpression(), !61)
  br label %while.cond, !dbg !62

while.cond:                                       ; preds = %merge34, %entry
  %i7 = load i64, ptr %i, align 8, !dbg !62
  %lt = icmp slt i64 %i7, 3, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  %i8 = load i64, ptr %i, align 8, !dbg !63
  %call9 = call i64 @List.len(i64 %r.i64), !dbg !63
  %lt10 = icmp slt i64 %i8, %call9, !dbg !63
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !63
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !63
  br i1 %cond12, label %then, label %else, !dbg !63

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !64

then:                                             ; preds = %while.body
  %i13 = load i64, ptr %i, align 8, !dbg !63
  %idx = call i64 @List.__index(i64 %r.i64, i64 %i13), !dbg !63
  br label %merge, !dbg !63

else:                                             ; preds = %while.body
  br label %merge, !dbg !63

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %idx, %then ], [ 0, %else ], !dbg !63
  %va = alloca i64, align 8, !dbg !63
  store i64 %ifval, ptr %va, align 8, !dbg !63
    #dbg_declare(ptr %va, !54, !DIExpression(), !65)
  %i14 = load i64, ptr %i, align 8, !dbg !66
  %call15 = call i64 @List.len(i64 %r.i646), !dbg !66
  %lt16 = icmp slt i64 %i14, %call15, !dbg !66
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !66
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !66
  br i1 %cond18, label %then19, label %else20, !dbg !66

then19:                                           ; preds = %merge
  %i22 = load i64, ptr %i, align 8, !dbg !66
  %idx23 = call i64 @List.__index(i64 %r.i646, i64 %i22), !dbg !66
  br label %merge21, !dbg !66

else20:                                           ; preds = %merge
  br label %merge21, !dbg !66

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ %idx23, %then19 ], [ 0, %else20 ], !dbg !66
  %vb = alloca i64, align 8, !dbg !66
  store i64 %ifval24, ptr %vb, align 8, !dbg !66
    #dbg_declare(ptr %vb, !55, !DIExpression(), !67)
  %lt25 = icmp slt i64 %ifval, %ifval24, !dbg !66
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !66
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !66
  br i1 %cond27, label %then28, label %else29, !dbg !66

then28:                                           ; preds = %merge21
  ret i64 -1, !dbg !68

else29:                                           ; preds = %merge21
  br label %merge30, !dbg !68

merge30:                                          ; preds = %else29
  %gt = icmp sgt i64 %ifval, %ifval24, !dbg !68
  %gt.i64 = zext i1 %gt to i64, !dbg !68
  %cond31 = trunc i64 %gt.i64 to i1, !dbg !68
  br i1 %cond31, label %then32, label %else33, !dbg !68

then32:                                           ; preds = %merge30
  ret i64 1, !dbg !69

else33:                                           ; preds = %merge30
  br label %merge34, !dbg !69

merge34:                                          ; preds = %else33
  %i35 = load i64, ptr %i, align 8, !dbg !70
  %add = add i64 %i35, 1, !dbg !70
  store i64 %add, ptr %i, align 8, !dbg !70
  br label %while.cond, !dbg !70
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i1 @satisfies_caret(ptr %0, ptr %1) !dbg !71 {
entry:
  %ver = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %ver, align 8, !dbg !64
  %target = alloca ptr, align 8, !dbg !64
  store ptr %1, ptr %target, align 8, !dbg !64
  %ver1 = load ptr, ptr %ver, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %ver1 to i64, !dbg !75
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %call = call ptr @parse_ver(ptr %a.ptr), !dbg !75
  %r.i64 = ptrtoint ptr %call to i64, !dbg !75
  %vp = alloca i64, align 8, !dbg !75
  store i64 %r.i64, ptr %vp, align 8, !dbg !75
    #dbg_declare(ptr %vp, !73, !DIExpression(), !76)
  %target2 = load ptr, ptr %target, align 8, !dbg !77
  %v.i643 = ptrtoint ptr %target2 to i64, !dbg !77
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !77
  %call5 = call ptr @parse_ver(ptr %a.ptr4), !dbg !77
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !77
  %tp = alloca i64, align 8, !dbg !77
  store i64 %r.i646, ptr %tp, align 8, !dbg !77
    #dbg_declare(ptr %tp, !74, !DIExpression(), !78)
  %call7 = call i64 @List.len(i64 %r.i64), !dbg !77
  %lt = icmp slt i64 %call7, 3, !dbg !77
  %lt.i64 = zext i1 %lt to i64, !dbg !77
  %cond = trunc i64 %lt.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i1 false, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %call8 = call i64 @List.len(i64 %r.i646), !dbg !79
  %lt9 = icmp slt i64 %call8, 3, !dbg !79
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !79
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !79
  br i1 %cond11, label %then12, label %else13, !dbg !79

then12:                                           ; preds = %merge
  ret i1 false, !dbg !80

else13:                                           ; preds = %merge
  br label %merge14, !dbg !80

merge14:                                          ; preds = %else13
  %ver15 = load ptr, ptr %ver, align 8, !dbg !80
  %v.i6416 = ptrtoint ptr %ver15 to i64, !dbg !80
  %target17 = load ptr, ptr %target, align 8, !dbg !80
  %v.i6418 = ptrtoint ptr %target17 to i64, !dbg !80
  %a.ptr19 = inttoptr i64 %v.i6416 to ptr, !dbg !80
  %a.ptr20 = inttoptr i64 %v.i6418 to ptr, !dbg !80
  %call21 = call i64 @compare_ver_str(ptr %a.ptr19, ptr %a.ptr20), !dbg !80
  %lt22 = icmp slt i64 %call21, 0, !dbg !80
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !80
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !80
  br i1 %cond24, label %then25, label %else26, !dbg !80

then25:                                           ; preds = %merge14
  ret i1 false, !dbg !81

else26:                                           ; preds = %merge14
  br label %merge27, !dbg !81

merge27:                                          ; preds = %else26
  %idx = call i64 @List.__index(i64 %r.i646, i64 0), !dbg !81
  %gt = icmp sgt i64 %idx, 0, !dbg !81
  %gt.i64 = zext i1 %gt to i64, !dbg !81
  %cond28 = trunc i64 %gt.i64 to i1, !dbg !81
  br i1 %cond28, label %then29, label %else30, !dbg !81

then29:                                           ; preds = %merge27
  %idx32 = call i64 @List.__index(i64 %r.i64, i64 0), !dbg !82
  %idx33 = call i64 @List.__index(i64 %r.i646, i64 0), !dbg !82
  %eq = icmp eq i64 %idx32, %idx33, !dbg !82
  %eq.i64 = zext i1 %eq to i64, !dbg !82
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !82
  ret i1 %r.i1, !dbg !82

else30:                                           ; preds = %merge27
  br label %merge31, !dbg !82

merge31:                                          ; preds = %else30
  %idx34 = call i64 @List.__index(i64 %r.i64, i64 0), !dbg !82
  %gt35 = icmp sgt i64 %idx34, 0, !dbg !82
  %gt.i6436 = zext i1 %gt35 to i64, !dbg !82
  %cond37 = trunc i64 %gt.i6436 to i1, !dbg !82
  br i1 %cond37, label %then38, label %else39, !dbg !82

then38:                                           ; preds = %merge31
  ret i1 false, !dbg !83

else39:                                           ; preds = %merge31
  br label %merge40, !dbg !83

merge40:                                          ; preds = %else39
  %idx41 = call i64 @List.__index(i64 %r.i646, i64 1), !dbg !83
  %gt42 = icmp sgt i64 %idx41, 0, !dbg !83
  %gt.i6443 = zext i1 %gt42 to i64, !dbg !83
  %cond44 = trunc i64 %gt.i6443 to i1, !dbg !83
  br i1 %cond44, label %then45, label %else46, !dbg !83

then45:                                           ; preds = %merge40
  %idx48 = call i64 @List.__index(i64 %r.i64, i64 1), !dbg !84
  %idx49 = call i64 @List.__index(i64 %r.i646, i64 1), !dbg !84
  %eq50 = icmp eq i64 %idx48, %idx49, !dbg !84
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !84
  %r.i152 = trunc i64 %eq.i6451 to i1, !dbg !84
  ret i1 %r.i152, !dbg !84

else46:                                           ; preds = %merge40
  br label %merge47, !dbg !84

merge47:                                          ; preds = %else46
  %idx53 = call i64 @List.__index(i64 %r.i64, i64 1), !dbg !84
  %gt54 = icmp sgt i64 %idx53, 0, !dbg !84
  %gt.i6455 = zext i1 %gt54 to i64, !dbg !84
  %cond56 = trunc i64 %gt.i6455 to i1, !dbg !84
  br i1 %cond56, label %then57, label %else58, !dbg !84

then57:                                           ; preds = %merge47
  ret i1 false, !dbg !85

else58:                                           ; preds = %merge47
  br label %merge59, !dbg !85

merge59:                                          ; preds = %else58
  %idx60 = call i64 @List.__index(i64 %r.i64, i64 2), !dbg !86
  %idx61 = call i64 @List.__index(i64 %r.i646, i64 2), !dbg !86
  %eq62 = icmp eq i64 %idx60, %idx61, !dbg !86
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !86
  %r.i164 = trunc i64 %eq.i6463 to i1, !dbg !86
  ret i1 %r.i164, !dbg !86
}

define internal i1 @satisfies_tilde(ptr %0, ptr %1) !dbg !87 {
entry:
  %ver = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %ver, align 8, !dbg !86
  %target = alloca ptr, align 8, !dbg !86
  store ptr %1, ptr %target, align 8, !dbg !86
  %ver1 = load ptr, ptr %ver, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %ver1 to i64, !dbg !91
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %call = call ptr @parse_ver(ptr %a.ptr), !dbg !91
  %r.i64 = ptrtoint ptr %call to i64, !dbg !91
  %vp = alloca i64, align 8, !dbg !91
  store i64 %r.i64, ptr %vp, align 8, !dbg !91
    #dbg_declare(ptr %vp, !89, !DIExpression(), !92)
  %target2 = load ptr, ptr %target, align 8, !dbg !93
  %v.i643 = ptrtoint ptr %target2 to i64, !dbg !93
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !93
  %call5 = call ptr @parse_ver(ptr %a.ptr4), !dbg !93
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !93
  %tp = alloca i64, align 8, !dbg !93
  store i64 %r.i646, ptr %tp, align 8, !dbg !93
    #dbg_declare(ptr %tp, !90, !DIExpression(), !94)
  %call7 = call i64 @List.len(i64 %r.i64), !dbg !93
  %lt = icmp slt i64 %call7, 3, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i1 false, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %call8 = call i64 @List.len(i64 %r.i646), !dbg !95
  %lt9 = icmp slt i64 %call8, 3, !dbg !95
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !95
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !95
  br i1 %cond11, label %then12, label %else13, !dbg !95

then12:                                           ; preds = %merge
  ret i1 false, !dbg !96

else13:                                           ; preds = %merge
  br label %merge14, !dbg !96

merge14:                                          ; preds = %else13
  %ver15 = load ptr, ptr %ver, align 8, !dbg !96
  %v.i6416 = ptrtoint ptr %ver15 to i64, !dbg !96
  %target17 = load ptr, ptr %target, align 8, !dbg !96
  %v.i6418 = ptrtoint ptr %target17 to i64, !dbg !96
  %a.ptr19 = inttoptr i64 %v.i6416 to ptr, !dbg !96
  %a.ptr20 = inttoptr i64 %v.i6418 to ptr, !dbg !96
  %call21 = call i64 @compare_ver_str(ptr %a.ptr19, ptr %a.ptr20), !dbg !96
  %lt22 = icmp slt i64 %call21, 0, !dbg !96
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !96
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !96
  br i1 %cond24, label %then25, label %else26, !dbg !96

then25:                                           ; preds = %merge14
  ret i1 false, !dbg !97

else26:                                           ; preds = %merge14
  br label %merge27, !dbg !97

merge27:                                          ; preds = %else26
  %idx = call i64 @List.__index(i64 %r.i64, i64 0), !dbg !97
  %idx28 = call i64 @List.__index(i64 %r.i646, i64 0), !dbg !97
  %ne = icmp ne i64 %idx, %idx28, !dbg !97
  %ne.i64 = zext i1 %ne to i64, !dbg !97
  %cond29 = trunc i64 %ne.i64 to i1, !dbg !97
  br i1 %cond29, label %then30, label %else31, !dbg !97

then30:                                           ; preds = %merge27
  ret i1 false, !dbg !98

else31:                                           ; preds = %merge27
  br label %merge32, !dbg !98

merge32:                                          ; preds = %else31
  %idx33 = call i64 @List.__index(i64 %r.i64, i64 1), !dbg !99
  %idx34 = call i64 @List.__index(i64 %r.i646, i64 1), !dbg !99
  %eq = icmp eq i64 %idx33, %idx34, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !99
  ret i1 %r.i1, !dbg !99
}

define i1 @satisfies_req(ptr %0, ptr %1) !dbg !100 {
entry:
  %ver = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %ver, align 8, !dbg !99
  %req = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %req, align 8, !dbg !99
  %req1 = load ptr, ptr %req, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %req1 to i64, !dbg !99
  %call = call i64 @len(i64 %v.i64), !dbg !99
  %eq = icmp eq i64 %call, 0, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  ret i1 true, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %req2 = load ptr, ptr %req, align 8, !dbg !104
  %v.i643 = ptrtoint ptr %req2 to i64, !dbg !104
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !104
  %first = alloca i64, align 8, !dbg !104
  store i64 %chr, ptr %first, align 8, !dbg !104
    #dbg_declare(ptr %first, !102, !DIExpression(), !105)
  %eq4 = icmp eq i64 %chr, 94, !dbg !104
  %eq.i645 = zext i1 %eq4 to i64, !dbg !104
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !104
  br i1 %cond6, label %then7, label %else8, !dbg !104

then7:                                            ; preds = %merge
  %req10 = load ptr, ptr %req, align 8, !dbg !104
  %v.i6411 = ptrtoint ptr %req10 to i64, !dbg !104
  %call12 = call i64 @len(i64 %v.i6411), !dbg !104
  %gt = icmp sgt i64 %call12, 1, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %cond13, label %then14, label %else15, !dbg !104

else8:                                            ; preds = %merge
  br label %merge9, !dbg !106

merge9:                                           ; preds = %else8
  %eq27 = icmp eq i64 %chr, 126, !dbg !106
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !106
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !106
  br i1 %cond29, label %then30, label %else31, !dbg !106

then14:                                           ; preds = %then7
  %ver17 = load ptr, ptr %ver, align 8, !dbg !107
  %v.i6418 = ptrtoint ptr %ver17 to i64, !dbg !107
  %req19 = load ptr, ptr %req, align 8, !dbg !107
  %v.i6420 = ptrtoint ptr %req19 to i64, !dbg !107
  %req21 = load ptr, ptr %req, align 8, !dbg !107
  %v.i6422 = ptrtoint ptr %req21 to i64, !dbg !107
  %call23 = call i64 @len(i64 %v.i6422), !dbg !107
  %call24 = call ptr @slice(i64 %v.i6420, i64 1, i64 %call23), !dbg !107
  %r.i64 = ptrtoint ptr %call24 to i64, !dbg !107
  %a.ptr = inttoptr i64 %v.i6418 to ptr, !dbg !107
  %a.ptr25 = inttoptr i64 %r.i64 to ptr, !dbg !107
  %call26 = call i1 @satisfies_caret(ptr %a.ptr, ptr %a.ptr25), !dbg !107
  %p.i64 = zext i1 %call26 to i64, !dbg !107
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !107
  ret i1 %r.i1, !dbg !107

else15:                                           ; preds = %then7
  br label %merge16, !dbg !107

merge16:                                          ; preds = %else15
  ret i1 true, !dbg !106

then30:                                           ; preds = %merge9
  %req33 = load ptr, ptr %req, align 8, !dbg !106
  %v.i6434 = ptrtoint ptr %req33 to i64, !dbg !106
  %call35 = call i64 @len(i64 %v.i6434), !dbg !106
  %gt36 = icmp sgt i64 %call35, 1, !dbg !106
  %gt.i6437 = zext i1 %gt36 to i64, !dbg !106
  %cond38 = trunc i64 %gt.i6437 to i1, !dbg !106
  br i1 %cond38, label %then39, label %else40, !dbg !106

else31:                                           ; preds = %merge9
  br label %merge32, !dbg !108

merge32:                                          ; preds = %else31
  %eq56 = icmp eq i64 %chr, 62, !dbg !108
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !108
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !108
  br i1 %cond58, label %then59, label %else60, !dbg !108

then39:                                           ; preds = %then30
  %ver42 = load ptr, ptr %ver, align 8, !dbg !109
  %v.i6443 = ptrtoint ptr %ver42 to i64, !dbg !109
  %req44 = load ptr, ptr %req, align 8, !dbg !109
  %v.i6445 = ptrtoint ptr %req44 to i64, !dbg !109
  %req46 = load ptr, ptr %req, align 8, !dbg !109
  %v.i6447 = ptrtoint ptr %req46 to i64, !dbg !109
  %call48 = call i64 @len(i64 %v.i6447), !dbg !109
  %call49 = call ptr @slice(i64 %v.i6445, i64 1, i64 %call48), !dbg !109
  %r.i6450 = ptrtoint ptr %call49 to i64, !dbg !109
  %a.ptr51 = inttoptr i64 %v.i6443 to ptr, !dbg !109
  %a.ptr52 = inttoptr i64 %r.i6450 to ptr, !dbg !109
  %call53 = call i1 @satisfies_tilde(ptr %a.ptr51, ptr %a.ptr52), !dbg !109
  %p.i6454 = zext i1 %call53 to i64, !dbg !109
  %r.i155 = trunc i64 %p.i6454 to i1, !dbg !109
  ret i1 %r.i155, !dbg !109

else40:                                           ; preds = %then30
  br label %merge41, !dbg !109

merge41:                                          ; preds = %else40
  ret i1 true, !dbg !108

then59:                                           ; preds = %merge32
  %req62 = load ptr, ptr %req, align 8, !dbg !108
  %v.i6463 = ptrtoint ptr %req62 to i64, !dbg !108
  %call64 = call i64 @len(i64 %v.i6463), !dbg !108
  %gt65 = icmp sgt i64 %call64, 1, !dbg !108
  %gt.i6466 = zext i1 %gt65 to i64, !dbg !108
  %cond67 = trunc i64 %gt.i6466 to i1, !dbg !108
  br i1 %cond67, label %then68, label %else69, !dbg !108

else60:                                           ; preds = %merge32
  br label %merge61, !dbg !110

merge61:                                          ; preds = %else60
  %eq108 = icmp eq i64 %chr, 60, !dbg !110
  %eq.i64109 = zext i1 %eq108 to i64, !dbg !110
  %cond110 = trunc i64 %eq.i64109 to i1, !dbg !110
  br i1 %cond110, label %then111, label %else112, !dbg !110

then68:                                           ; preds = %then59
  %req71 = load ptr, ptr %req, align 8, !dbg !108
  %v.i6472 = ptrtoint ptr %req71 to i64, !dbg !108
  %chr73 = call i64 @byte_at(i64 %v.i6472, i64 1), !dbg !108
  %eq74 = icmp eq i64 %chr73, 61, !dbg !108
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !108
  %cond76 = trunc i64 %eq.i6475 to i1, !dbg !108
  br i1 %cond76, label %then77, label %else78, !dbg !108

else69:                                           ; preds = %then59
  br label %merge70, !dbg !111

merge70:                                          ; preds = %else69, %merge79
  %ifval = phi i64 [ 0, %merge79 ], [ 0, %else69 ], !dbg !111
  %ver93 = load ptr, ptr %ver, align 8, !dbg !110
  %v.i6494 = ptrtoint ptr %ver93 to i64, !dbg !110
  %req95 = load ptr, ptr %req, align 8, !dbg !110
  %v.i6496 = ptrtoint ptr %req95 to i64, !dbg !110
  %req97 = load ptr, ptr %req, align 8, !dbg !110
  %v.i6498 = ptrtoint ptr %req97 to i64, !dbg !110
  %call99 = call i64 @len(i64 %v.i6498), !dbg !110
  %call100 = call ptr @slice(i64 %v.i6496, i64 1, i64 %call99), !dbg !110
  %r.i64101 = ptrtoint ptr %call100 to i64, !dbg !110
  %a.ptr102 = inttoptr i64 %v.i6494 to ptr, !dbg !110
  %a.ptr103 = inttoptr i64 %r.i64101 to ptr, !dbg !110
  %call104 = call i64 @compare_ver_str(ptr %a.ptr102, ptr %a.ptr103), !dbg !110
  %gt105 = icmp sgt i64 %call104, 0, !dbg !110
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !110
  %r.i1107 = trunc i64 %gt.i64106 to i1, !dbg !110
  ret i1 %r.i1107, !dbg !110

then77:                                           ; preds = %then68
  %ver80 = load ptr, ptr %ver, align 8, !dbg !111
  %v.i6481 = ptrtoint ptr %ver80 to i64, !dbg !111
  %req82 = load ptr, ptr %req, align 8, !dbg !111
  %v.i6483 = ptrtoint ptr %req82 to i64, !dbg !111
  %req84 = load ptr, ptr %req, align 8, !dbg !111
  %v.i6485 = ptrtoint ptr %req84 to i64, !dbg !111
  %call86 = call i64 @len(i64 %v.i6485), !dbg !111
  %call87 = call ptr @slice(i64 %v.i6483, i64 2, i64 %call86), !dbg !111
  %r.i6488 = ptrtoint ptr %call87 to i64, !dbg !111
  %a.ptr89 = inttoptr i64 %v.i6481 to ptr, !dbg !111
  %a.ptr90 = inttoptr i64 %r.i6488 to ptr, !dbg !111
  %call91 = call i64 @compare_ver_str(ptr %a.ptr89, ptr %a.ptr90), !dbg !111
  %ge = icmp sge i64 %call91, 0, !dbg !111
  %ge.i64 = zext i1 %ge to i64, !dbg !111
  %r.i192 = trunc i64 %ge.i64 to i1, !dbg !111
  ret i1 %r.i192, !dbg !111

else78:                                           ; preds = %then68
  br label %merge79, !dbg !111

merge79:                                          ; preds = %else78
  br label %merge70, !dbg !111

then111:                                          ; preds = %merge61
  %req114 = load ptr, ptr %req, align 8, !dbg !110
  %v.i64115 = ptrtoint ptr %req114 to i64, !dbg !110
  %call116 = call i64 @len(i64 %v.i64115), !dbg !110
  %gt117 = icmp sgt i64 %call116, 1, !dbg !110
  %gt.i64118 = zext i1 %gt117 to i64, !dbg !110
  %cond119 = trunc i64 %gt.i64118 to i1, !dbg !110
  br i1 %cond119, label %then120, label %else121, !dbg !110

else112:                                          ; preds = %merge61
  br label %merge113, !dbg !112

merge113:                                         ; preds = %else112
  %eq159 = icmp eq i64 %chr, 61, !dbg !112
  %eq.i64160 = zext i1 %eq159 to i64, !dbg !112
  %cond161 = trunc i64 %eq.i64160 to i1, !dbg !112
  br i1 %cond161, label %then162, label %else163, !dbg !112

then120:                                          ; preds = %then111
  %req123 = load ptr, ptr %req, align 8, !dbg !110
  %v.i64124 = ptrtoint ptr %req123 to i64, !dbg !110
  %chr125 = call i64 @byte_at(i64 %v.i64124, i64 1), !dbg !110
  %eq126 = icmp eq i64 %chr125, 61, !dbg !110
  %eq.i64127 = zext i1 %eq126 to i64, !dbg !110
  %cond128 = trunc i64 %eq.i64127 to i1, !dbg !110
  br i1 %cond128, label %then129, label %else130, !dbg !110

else121:                                          ; preds = %then111
  br label %merge122, !dbg !113

merge122:                                         ; preds = %else121, %merge131
  %ifval145 = phi i64 [ 0, %merge131 ], [ 0, %else121 ], !dbg !113
  %ver146 = load ptr, ptr %ver, align 8, !dbg !112
  %v.i64147 = ptrtoint ptr %ver146 to i64, !dbg !112
  %req148 = load ptr, ptr %req, align 8, !dbg !112
  %v.i64149 = ptrtoint ptr %req148 to i64, !dbg !112
  %req150 = load ptr, ptr %req, align 8, !dbg !112
  %v.i64151 = ptrtoint ptr %req150 to i64, !dbg !112
  %call152 = call i64 @len(i64 %v.i64151), !dbg !112
  %call153 = call ptr @slice(i64 %v.i64149, i64 1, i64 %call152), !dbg !112
  %r.i64154 = ptrtoint ptr %call153 to i64, !dbg !112
  %a.ptr155 = inttoptr i64 %v.i64147 to ptr, !dbg !112
  %a.ptr156 = inttoptr i64 %r.i64154 to ptr, !dbg !112
  %call157 = call i64 @compare_ver_str(ptr %a.ptr155, ptr %a.ptr156), !dbg !112
  %lt = icmp slt i64 %call157, 0, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %r.i1158 = trunc i64 %lt.i64 to i1, !dbg !112
  ret i1 %r.i1158, !dbg !112

then129:                                          ; preds = %then120
  %ver132 = load ptr, ptr %ver, align 8, !dbg !113
  %v.i64133 = ptrtoint ptr %ver132 to i64, !dbg !113
  %req134 = load ptr, ptr %req, align 8, !dbg !113
  %v.i64135 = ptrtoint ptr %req134 to i64, !dbg !113
  %req136 = load ptr, ptr %req, align 8, !dbg !113
  %v.i64137 = ptrtoint ptr %req136 to i64, !dbg !113
  %call138 = call i64 @len(i64 %v.i64137), !dbg !113
  %call139 = call ptr @slice(i64 %v.i64135, i64 2, i64 %call138), !dbg !113
  %r.i64140 = ptrtoint ptr %call139 to i64, !dbg !113
  %a.ptr141 = inttoptr i64 %v.i64133 to ptr, !dbg !113
  %a.ptr142 = inttoptr i64 %r.i64140 to ptr, !dbg !113
  %call143 = call i64 @compare_ver_str(ptr %a.ptr141, ptr %a.ptr142), !dbg !113
  %le = icmp sle i64 %call143, 0, !dbg !113
  %le.i64 = zext i1 %le to i64, !dbg !113
  %r.i1144 = trunc i64 %le.i64 to i1, !dbg !113
  ret i1 %r.i1144, !dbg !113

else130:                                          ; preds = %then120
  br label %merge131, !dbg !113

merge131:                                         ; preds = %else130
  br label %merge122, !dbg !113

then162:                                          ; preds = %merge113
  %ver165 = load ptr, ptr %ver, align 8, !dbg !114
  %v.i64166 = ptrtoint ptr %ver165 to i64, !dbg !114
  %req167 = load ptr, ptr %req, align 8, !dbg !114
  %v.i64168 = ptrtoint ptr %req167 to i64, !dbg !114
  %req169 = load ptr, ptr %req, align 8, !dbg !114
  %v.i64170 = ptrtoint ptr %req169 to i64, !dbg !114
  %call171 = call i64 @len(i64 %v.i64170), !dbg !114
  %call172 = call ptr @slice(i64 %v.i64168, i64 1, i64 %call171), !dbg !114
  %r.i64173 = ptrtoint ptr %call172 to i64, !dbg !114
  %a.ptr174 = inttoptr i64 %v.i64166 to ptr, !dbg !114
  %a.ptr175 = inttoptr i64 %r.i64173 to ptr, !dbg !114
  %call176 = call i64 @compare_ver_str(ptr %a.ptr174, ptr %a.ptr175), !dbg !114
  %eq177 = icmp eq i64 %call176, 0, !dbg !114
  %eq.i64178 = zext i1 %eq177 to i64, !dbg !114
  %r.i1179 = trunc i64 %eq.i64178 to i1, !dbg !114
  ret i1 %r.i1179, !dbg !114

else163:                                          ; preds = %merge113
  br label %merge164, !dbg !114

merge164:                                         ; preds = %else163
  %ver180 = load ptr, ptr %ver, align 8, !dbg !115
  %v.i64181 = ptrtoint ptr %ver180 to i64, !dbg !115
  %req182 = load ptr, ptr %req, align 8, !dbg !115
  %v.i64183 = ptrtoint ptr %req182 to i64, !dbg !115
  %a.ptr184 = inttoptr i64 %v.i64181 to ptr, !dbg !115
  %a.ptr185 = inttoptr i64 %v.i64183 to ptr, !dbg !115
  %call186 = call i64 @compare_ver_str(ptr %a.ptr184, ptr %a.ptr185), !dbg !115
  %eq187 = icmp eq i64 %call186, 0, !dbg !115
  %eq.i64188 = zext i1 %eq187 to i64, !dbg !115
  %r.i1189 = trunc i64 %eq.i64188 to i1, !dbg !115
  ret i1 %r.i1189, !dbg !115
}

declare ptr @slice(ptr, i64, i64)

define internal ptr @collect_available(ptr %0, ptr %1) !dbg !116 {
entry:
  %graph = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %graph, align 8, !dbg !115
  %pkg = alloca ptr, align 8, !dbg !115
  store ptr %1, ptr %pkg, align 8, !dbg !115
  %result = alloca i64, align 8, !dbg !120
  %call = call i64 @List.new(), !dbg !120
  store i64 %call, ptr %result, align 8, !dbg !120
    #dbg_declare(ptr %result, !118, !DIExpression(), !121)
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122
    #dbg_declare(ptr %i, !119, !DIExpression(), !123)
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !124
  %graph2 = load ptr, ptr %graph, align 8, !dbg !124
  %v.i64 = ptrtoint ptr %graph2 to i64, !dbg !124
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !124
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !124
  %available_packages = load i64, ptr %field, align 8, !dbg !124
  %call3 = call i64 @List.len(i64 %available_packages), !dbg !124
  %lt = icmp slt i64 %i1, %call3, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %graph4 = load ptr, ptr %graph, align 8, !dbg !124
  %v.i645 = ptrtoint ptr %graph4 to i64, !dbg !124
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !124
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !124
  %available_packages8 = load i64, ptr %field7, align 8, !dbg !124
  %i9 = load i64, ptr %i, align 8, !dbg !124
  %idx = call i64 @List.__index(i64 %available_packages8, i64 %i9), !dbg !124
  %pkg10 = load ptr, ptr %pkg, align 8, !dbg !124
  %v.i6411 = ptrtoint ptr %pkg10 to i64, !dbg !124
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !124
  %cond12 = trunc i64 %streq to i1, !dbg !124
  br i1 %cond12, label %then, label %else, !dbg !124

while.end:                                        ; preds = %while.cond
  %result22 = load i64, ptr %result, align 8, !dbg !125
  %ret.ptr = inttoptr i64 %result22 to ptr, !dbg !125
  ret ptr %ret.ptr, !dbg !125

then:                                             ; preds = %while.body
  %result13 = load i64, ptr %result, align 8, !dbg !124
  %graph14 = load ptr, ptr %graph, align 8, !dbg !124
  %v.i6415 = ptrtoint ptr %graph14 to i64, !dbg !124
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !124
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !124
  %available_versions = load i64, ptr %field17, align 8, !dbg !124
  %i18 = load i64, ptr %i, align 8, !dbg !124
  %idx19 = call i64 @List.__index(i64 %available_versions, i64 %i18), !dbg !124
  %call20 = call i64 @List.push(i64 %result13, i64 %idx19), !dbg !124
  br label %merge, !dbg !124

else:                                             ; preds = %while.body
  br label %merge, !dbg !124

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call20, %then ], [ 0, %else ], !dbg !124
  %i21 = load i64, ptr %i, align 8, !dbg !126
  %add = add i64 %i21, 1, !dbg !126
  store i64 %add, ptr %i, align 8, !dbg !126
  br label %while.cond, !dbg !126
}

declare i64 @str_eq(ptr, ptr)

define internal ptr @collect_reqs(ptr %0, ptr %1) !dbg !127 {
entry:
  %graph = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %graph, align 8, !dbg !125
  %pkg = alloca ptr, align 8, !dbg !125
  store ptr %1, ptr %pkg, align 8, !dbg !125
  %result = alloca i64, align 8, !dbg !131
  %call = call i64 @List.new(), !dbg !131
  store i64 %call, ptr %result, align 8, !dbg !131
    #dbg_declare(ptr %result, !129, !DIExpression(), !132)
  %i = alloca i64, align 8, !dbg !133
  store i64 0, ptr %i, align 8, !dbg !133
    #dbg_declare(ptr %i, !130, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !135
  %graph2 = load ptr, ptr %graph, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %graph2 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !135
  %requirements = load i64, ptr %field, align 8, !dbg !135
  %call3 = call i64 @List.len(i64 %requirements), !dbg !135
  %lt = icmp slt i64 %i1, %call3, !dbg !135
  %lt.i64 = zext i1 %lt to i64, !dbg !135
  %cond = trunc i64 %lt.i64 to i1, !dbg !135
  br i1 %cond, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %graph4 = load ptr, ptr %graph, align 8, !dbg !135
  %v.i645 = ptrtoint ptr %graph4 to i64, !dbg !135
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !135
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !135
  %requirements8 = load i64, ptr %field7, align 8, !dbg !135
  %i9 = load i64, ptr %i, align 8, !dbg !135
  %idx = call i64 @List.__index(i64 %requirements8, i64 %i9), !dbg !135
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !135
  %fget = call i64 @ResolvedDep.__field_get_package_name(ptr %f.ptr), !dbg !135
  %pkg10 = load ptr, ptr %pkg, align 8, !dbg !135
  %v.i6411 = ptrtoint ptr %pkg10 to i64, !dbg !135
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6411), !dbg !135
  %cond12 = trunc i64 %streq to i1, !dbg !135
  br i1 %cond12, label %then, label %else, !dbg !135

while.end:                                        ; preds = %while.cond
  %result23 = load i64, ptr %result, align 8, !dbg !136
  %ret.ptr = inttoptr i64 %result23 to ptr, !dbg !136
  ret ptr %ret.ptr, !dbg !136

then:                                             ; preds = %while.body
  %result13 = load i64, ptr %result, align 8, !dbg !135
  %graph14 = load ptr, ptr %graph, align 8, !dbg !135
  %v.i6415 = ptrtoint ptr %graph14 to i64, !dbg !135
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !135
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !135
  %requirements18 = load i64, ptr %field17, align 8, !dbg !135
  %i19 = load i64, ptr %i, align 8, !dbg !135
  %idx20 = call i64 @List.__index(i64 %requirements18, i64 %i19), !dbg !135
  %call21 = call i64 @List.push(i64 %result13, i64 %idx20), !dbg !135
  br label %merge, !dbg !135

else:                                             ; preds = %while.body
  br label %merge, !dbg !135

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call21, %then ], [ 0, %else ], !dbg !135
  %i22 = load i64, ptr %i, align 8, !dbg !137
  %add = add i64 %i22, 1, !dbg !137
  store i64 %add, ptr %i, align 8, !dbg !137
  br label %while.cond, !dbg !137
}

define internal ptr @unique_packages(ptr %0) !dbg !138 {
entry:
  %graph = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %graph, align 8, !dbg !136
  %result = alloca i64, align 8, !dbg !145
  %call = call i64 @List.new(), !dbg !145
  store i64 %call, ptr %result, align 8, !dbg !145
    #dbg_declare(ptr %result, !140, !DIExpression(), !146)
  %i = alloca i64, align 8, !dbg !147
  store i64 0, ptr %i, align 8, !dbg !147
    #dbg_declare(ptr %i, !141, !DIExpression(), !148)
  br label %while.cond, !dbg !149

while.cond:                                       ; preds = %merge28, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !149
  %graph2 = load ptr, ptr %graph, align 8, !dbg !149
  %v.i64 = ptrtoint ptr %graph2 to i64, !dbg !149
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !149
  %requirements = load i64, ptr %field, align 8, !dbg !149
  %call3 = call i64 @List.len(i64 %requirements), !dbg !149
  %lt = icmp slt i64 %i1, %call3, !dbg !149
  %lt.i64 = zext i1 %lt to i64, !dbg !149
  %cond = trunc i64 %lt.i64 to i1, !dbg !149
  br i1 %cond, label %while.body, label %while.end, !dbg !149

while.body:                                       ; preds = %while.cond
  %graph4 = load ptr, ptr %graph, align 8, !dbg !150
  %v.i645 = ptrtoint ptr %graph4 to i64, !dbg !150
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !150
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !150
  %requirements8 = load i64, ptr %field7, align 8, !dbg !150
  %i9 = load i64, ptr %i, align 8, !dbg !150
  %idx = call i64 @List.__index(i64 %requirements8, i64 %i9), !dbg !150
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !150
  %fget = call i64 @ResolvedDep.__field_get_package_name(ptr %f.ptr), !dbg !150
  %name = alloca i64, align 8, !dbg !150
  store i64 %fget, ptr %name, align 8, !dbg !150
    #dbg_declare(ptr %name, !142, !DIExpression(), !151)
  %found = alloca i64, align 8, !dbg !152
  store i64 0, ptr %found, align 8, !dbg !152
    #dbg_declare(ptr %found, !143, !DIExpression(), !153)
  %j = alloca i64, align 8, !dbg !154
  store i64 0, ptr %j, align 8, !dbg !154
    #dbg_declare(ptr %j, !144, !DIExpression(), !155)
  br label %while.cond10, !dbg !156

while.end:                                        ; preds = %while.cond
  %result34 = load i64, ptr %result, align 8, !dbg !157
  %ret.ptr = inttoptr i64 %result34 to ptr, !dbg !157
  ret ptr %ret.ptr, !dbg !157

while.cond10:                                     ; preds = %merge, %while.body
  %j13 = load i64, ptr %j, align 8, !dbg !156
  %result14 = load i64, ptr %result, align 8, !dbg !156
  %call15 = call i64 @List.len(i64 %result14), !dbg !156
  %lt16 = icmp slt i64 %j13, %call15, !dbg !156
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !156
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !156
  br i1 %cond18, label %while.body11, label %while.end12, !dbg !156

while.body11:                                     ; preds = %while.cond10
  %result19 = load i64, ptr %result, align 8, !dbg !156
  %j20 = load i64, ptr %j, align 8, !dbg !156
  %idx21 = call i64 @List.__index(i64 %result19, i64 %j20), !dbg !156
  %eq = icmp eq i64 %idx21, %fget, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond22, label %then, label %else, !dbg !156

while.end12:                                      ; preds = %while.cond10
  %found24 = load i64, ptr %found, align 8, !dbg !158
  %not.cmp = icmp eq i64 %found24, 0, !dbg !158
  %not = zext i1 %not.cmp to i64, !dbg !158
  %cond25 = trunc i64 %not to i1, !dbg !158
  br i1 %cond25, label %then26, label %else27, !dbg !158

then:                                             ; preds = %while.body11
  store i64 1, ptr %found, align 8, !dbg !159
  br label %merge, !dbg !159

else:                                             ; preds = %while.body11
  br label %merge, !dbg !159

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !159
  %j23 = load i64, ptr %j, align 8, !dbg !158
  %add = add i64 %j23, 1, !dbg !158
  store i64 %add, ptr %j, align 8, !dbg !158
  br label %while.cond10, !dbg !158

then26:                                           ; preds = %while.end12
  %result29 = load i64, ptr %result, align 8, !dbg !158
  %call30 = call i64 @List.push(i64 %result29, i64 %fget), !dbg !158
  br label %merge28, !dbg !158

else27:                                           ; preds = %while.end12
  br label %merge28, !dbg !158

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %call30, %then26 ], [ 0, %else27 ], !dbg !158
  %i32 = load i64, ptr %i, align 8, !dbg !160
  %add33 = add i64 %i32, 1, !dbg !160
  store i64 %add33, ptr %i, align 8, !dbg !160
  br label %while.cond, !dbg !160
}

define ptr @find_minimum_satisfying(ptr %0, ptr %1) !dbg !161 {
entry:
  %reqs = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %reqs, align 8, !dbg !157
  %available = alloca ptr, align 8, !dbg !157
  store ptr %1, ptr %available, align 8, !dbg !157
  %best = alloca ptr, align 8, !dbg !169
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %best, align 8, !dbg !169
    #dbg_declare(ptr %best, !163, !DIExpression(), !170)
  %i = alloca i64, align 8, !dbg !171
  store i64 0, ptr %i, align 8, !dbg !171
    #dbg_declare(ptr %i, !164, !DIExpression(), !172)
  br label %while.cond, !dbg !173

while.cond:                                       ; preds = %merge72, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !173
  %available2 = load i64, ptr %available, align 8, !dbg !173
  %call = call i64 @List.len(i64 %available2), !dbg !173
  %lt = icmp slt i64 %i1, %call, !dbg !173
  %lt.i64 = zext i1 %lt to i64, !dbg !173
  %cond = trunc i64 %lt.i64 to i1, !dbg !173
  br i1 %cond, label %while.body, label %while.end, !dbg !173

while.body:                                       ; preds = %while.cond
  %available3 = load i64, ptr %available, align 8, !dbg !174
  %i4 = load i64, ptr %i, align 8, !dbg !174
  %idx = call i64 @List.__index(i64 %available3, i64 %i4), !dbg !174
  %ver = alloca i64, align 8, !dbg !174
  store i64 %idx, ptr %ver, align 8, !dbg !174
    #dbg_declare(ptr %ver, !165, !DIExpression(), !175)
  %ok = alloca i64, align 8, !dbg !176
  store i64 1, ptr %ok, align 8, !dbg !176
    #dbg_declare(ptr %ok, !166, !DIExpression(), !177)
  %j = alloca i64, align 8, !dbg !178
  store i64 0, ptr %j, align 8, !dbg !178
    #dbg_declare(ptr %j, !167, !DIExpression(), !179)
  br label %while.cond5, !dbg !180

while.end:                                        ; preds = %while.cond
  %best94 = load ptr, ptr %best, align 8, !dbg !181
  %v.i6495 = ptrtoint ptr %best94 to i64, !dbg !181
  %ret.ptr = inttoptr i64 %v.i6495 to ptr, !dbg !181
  ret ptr %ret.ptr, !dbg !181

while.cond5:                                      ; preds = %merge52, %while.body
  %j8 = load i64, ptr %j, align 8, !dbg !180
  %reqs9 = load i64, ptr %reqs, align 8, !dbg !180
  %call10 = call i64 @List.len(i64 %reqs9), !dbg !180
  %lt11 = icmp slt i64 %j8, %call10, !dbg !180
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !180
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !180
  br i1 %cond13, label %while.body6, label %while.end7, !dbg !180

while.body6:                                      ; preds = %while.cond5
  %reqs14 = load i64, ptr %reqs, align 8, !dbg !182
  %j15 = load i64, ptr %j, align 8, !dbg !182
  %idx16 = call i64 @List.__index(i64 %reqs14, i64 %j15), !dbg !182
  %req = alloca i64, align 8, !dbg !182
  store i64 %idx16, ptr %req, align 8, !dbg !182
    #dbg_declare(ptr %req, !168, !DIExpression(), !183)
  %f.ptr = inttoptr i64 %idx16 to ptr, !dbg !182
  %fget = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr), !dbg !182
  %eq = icmp eq i64 %fget, 3, !dbg !182
  %eq.i64 = zext i1 %eq to i64, !dbg !182
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !182
  br i1 %cond17, label %then, label %else, !dbg !182

while.end7:                                       ; preds = %while.cond5
  %ok68 = load i64, ptr %ok, align 8, !dbg !184
  %cond69 = trunc i64 %ok68 to i1, !dbg !184
  br i1 %cond69, label %then70, label %else71, !dbg !184

then:                                             ; preds = %while.body6
  %f.ptr18 = inttoptr i64 %idx16 to ptr, !dbg !182
  %fget19 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr18), !dbg !182
  %eq20 = icmp eq i64 %idx, %fget19, !dbg !182
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !182
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !182
  br i1 %cond22, label %then23, label %else24, !dbg !182

else:                                             ; preds = %while.body6
  br label %merge, !dbg !185

merge:                                            ; preds = %else, %merge25
  %ifval26 = phi i64 [ %ifval, %merge25 ], [ 0, %else ], !dbg !185
  %f.ptr27 = inttoptr i64 %idx16 to ptr, !dbg !185
  %fget28 = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr27), !dbg !185
  %eq29 = icmp eq i64 %fget28, 0, !dbg !185
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !185
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !185
  br i1 %cond31, label %then32, label %else33, !dbg !185

then23:                                           ; preds = %then
  store i64 0, ptr %ok, align 8, !dbg !185
  br label %merge25, !dbg !185

else24:                                           ; preds = %then
  br label %merge25, !dbg !185

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ 0, %then23 ], [ 0, %else24 ], !dbg !185
  br label %merge, !dbg !185

then32:                                           ; preds = %merge
  %f.ptr35 = inttoptr i64 %idx16 to ptr, !dbg !185
  %fget36 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr35), !dbg !185
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !185
  %a.ptr37 = inttoptr i64 %fget36 to ptr, !dbg !185
  %call38 = call i1 @satisfies_req(ptr %a.ptr, ptr %a.ptr37), !dbg !185
  %p.i64 = zext i1 %call38 to i64, !dbg !185
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !185
  %not = zext i1 %not.cmp to i64, !dbg !185
  %cond39 = trunc i64 %not to i1, !dbg !185
  br i1 %cond39, label %then40, label %else41, !dbg !185

else33:                                           ; preds = %merge
  br label %merge34, !dbg !186

merge34:                                          ; preds = %else33, %merge42
  %ifval44 = phi i64 [ %ifval43, %merge42 ], [ 0, %else33 ], !dbg !186
  %f.ptr45 = inttoptr i64 %idx16 to ptr, !dbg !186
  %fget46 = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr45), !dbg !186
  %eq47 = icmp eq i64 %fget46, 2, !dbg !186
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !186
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !186
  br i1 %cond49, label %then50, label %else51, !dbg !186

then40:                                           ; preds = %then32
  store i64 0, ptr %ok, align 8, !dbg !186
  br label %merge42, !dbg !186

else41:                                           ; preds = %then32
  br label %merge42, !dbg !186

merge42:                                          ; preds = %else41, %then40
  %ifval43 = phi i64 [ 0, %then40 ], [ 0, %else41 ], !dbg !186
  br label %merge34, !dbg !186

then50:                                           ; preds = %merge34
  %f.ptr53 = inttoptr i64 %idx16 to ptr, !dbg !186
  %fget54 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr53), !dbg !186
  %a.ptr55 = inttoptr i64 %idx to ptr, !dbg !186
  %a.ptr56 = inttoptr i64 %fget54 to ptr, !dbg !186
  %call57 = call i1 @satisfies_req(ptr %a.ptr55, ptr %a.ptr56), !dbg !186
  %p.i6458 = zext i1 %call57 to i64, !dbg !186
  %not.cmp59 = icmp eq i64 %p.i6458, 0, !dbg !186
  %not60 = zext i1 %not.cmp59 to i64, !dbg !186
  %cond61 = trunc i64 %not60 to i1, !dbg !186
  br i1 %cond61, label %then62, label %else63, !dbg !186

else51:                                           ; preds = %merge34
  br label %merge52, !dbg !187

merge52:                                          ; preds = %else51, %merge64
  %ifval66 = phi i64 [ %ifval65, %merge64 ], [ 0, %else51 ], !dbg !187
  %j67 = load i64, ptr %j, align 8, !dbg !184
  %add = add i64 %j67, 1, !dbg !184
  store i64 %add, ptr %j, align 8, !dbg !184
  br label %while.cond5, !dbg !184

then62:                                           ; preds = %then50
  store i64 0, ptr %ok, align 8, !dbg !187
  br label %merge64, !dbg !187

else63:                                           ; preds = %then50
  br label %merge64, !dbg !187

merge64:                                          ; preds = %else63, %then62
  %ifval65 = phi i64 [ 0, %then62 ], [ 0, %else63 ], !dbg !187
  br label %merge52, !dbg !187

then70:                                           ; preds = %while.end7
  %best73 = load ptr, ptr %best, align 8, !dbg !184
  %v.i64 = ptrtoint ptr %best73 to i64, !dbg !184
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !184
  %cond74 = trunc i64 %streq to i1, !dbg !184
  br i1 %cond74, label %then75, label %else76, !dbg !184

else71:                                           ; preds = %while.end7
  br label %merge72, !dbg !188

merge72:                                          ; preds = %else71, %merge77
  %ifval91 = phi i64 [ %ifval90, %merge77 ], [ 0, %else71 ], !dbg !188
  %i92 = load i64, ptr %i, align 8, !dbg !189
  %add93 = add i64 %i92, 1, !dbg !189
  store i64 %add93, ptr %i, align 8, !dbg !189
  br label %while.cond, !dbg !189

then75:                                           ; preds = %then70
  store i64 %idx, ptr %best, align 8, !dbg !190
  br label %merge77, !dbg !190

else76:                                           ; preds = %then70
  %best78 = load ptr, ptr %best, align 8, !dbg !190
  %v.i6479 = ptrtoint ptr %best78 to i64, !dbg !190
  %a.ptr80 = inttoptr i64 %idx to ptr, !dbg !190
  %a.ptr81 = inttoptr i64 %v.i6479 to ptr, !dbg !190
  %call82 = call i64 @compare_ver_str(ptr %a.ptr80, ptr %a.ptr81), !dbg !190
  %lt83 = icmp slt i64 %call82, 0, !dbg !190
  %lt.i6484 = zext i1 %lt83 to i64, !dbg !190
  %cond85 = trunc i64 %lt.i6484 to i1, !dbg !190
  br i1 %cond85, label %then86, label %else87, !dbg !190

merge77:                                          ; preds = %merge88, %then75
  %ifval90 = phi i64 [ %idx, %then75 ], [ %ifval89, %merge88 ], !dbg !188
  br label %merge72, !dbg !188

then86:                                           ; preds = %else76
  store i64 %idx, ptr %best, align 8, !dbg !188
  br label %merge88, !dbg !188

else87:                                           ; preds = %else76
  br label %merge88, !dbg !188

merge88:                                          ; preds = %else87, %then86
  %ifval89 = phi i64 [ %idx, %then86 ], [ 0, %else87 ], !dbg !188
  br label %merge77, !dbg !188
}

define ptr @apply_strictly(ptr %0, ptr %1) !dbg !191 {
entry:
  %version = alloca ptr, align 8, !dbg !181
  store ptr %0, ptr %version, align 8, !dbg !181
  %constraints = alloca ptr, align 8, !dbg !181
  store ptr %1, ptr %constraints, align 8, !dbg !181
  %i = alloca i64, align 8, !dbg !194
  store i64 0, ptr %i, align 8, !dbg !194
    #dbg_declare(ptr %i, !193, !DIExpression(), !195)
  br label %while.cond, !dbg !196

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !196
  %constraints2 = load i64, ptr %constraints, align 8, !dbg !196
  %call = call i64 @List.len(i64 %constraints2), !dbg !196
  %lt = icmp slt i64 %i1, %call, !dbg !196
  %lt.i64 = zext i1 %lt to i64, !dbg !196
  %cond = trunc i64 %lt.i64 to i1, !dbg !196
  br i1 %cond, label %while.body, label %while.end, !dbg !196

while.body:                                       ; preds = %while.cond
  %constraints3 = load i64, ptr %constraints, align 8, !dbg !196
  %i4 = load i64, ptr %i, align 8, !dbg !196
  %idx = call i64 @List.__index(i64 %constraints3, i64 %i4), !dbg !196
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !196
  %fget = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr), !dbg !196
  %eq = icmp eq i64 %fget, 2, !dbg !196
  %eq.i64 = zext i1 %eq to i64, !dbg !196
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !196
  br i1 %cond5, label %then, label %else, !dbg !196

while.end:                                        ; preds = %while.cond
  %version19 = load ptr, ptr %version, align 8, !dbg !197
  %v.i6420 = ptrtoint ptr %version19 to i64, !dbg !197
  %ret.ptr = inttoptr i64 %v.i6420 to ptr, !dbg !197
  ret ptr %ret.ptr, !dbg !197

then:                                             ; preds = %while.body
  %version6 = load ptr, ptr %version, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %version6 to i64, !dbg !196
  %constraints7 = load i64, ptr %constraints, align 8, !dbg !196
  %i8 = load i64, ptr %i, align 8, !dbg !196
  %idx9 = call i64 @List.__index(i64 %constraints7, i64 %i8), !dbg !196
  %f.ptr10 = inttoptr i64 %idx9 to ptr, !dbg !196
  %fget11 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr10), !dbg !196
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !196
  %a.ptr12 = inttoptr i64 %fget11 to ptr, !dbg !196
  %call13 = call i1 @satisfies_req(ptr %a.ptr, ptr %a.ptr12), !dbg !196
  %p.i64 = zext i1 %call13 to i64, !dbg !196
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !196
  %not = zext i1 %not.cmp to i64, !dbg !196
  %cond14 = trunc i64 %not to i1, !dbg !196
  br i1 %cond14, label %then15, label %else16, !dbg !196

else:                                             ; preds = %while.body
  br label %merge, !dbg !198

merge:                                            ; preds = %else, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 0, %else ], !dbg !198
  %i18 = load i64, ptr %i, align 8, !dbg !199
  %add = add i64 %i18, 1, !dbg !199
  store i64 %add, ptr %i, align 8, !dbg !199
  br label %while.cond, !dbg !199

then15:                                           ; preds = %then
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !198

else16:                                           ; preds = %then
  br label %merge17, !dbg !198

merge17:                                          ; preds = %else16
  br label %merge, !dbg !198
}

define ptr @apply_rejects(ptr %0, ptr %1) !dbg !200 {
entry:
  %version = alloca ptr, align 8, !dbg !197
  store ptr %0, ptr %version, align 8, !dbg !197
  %rejects = alloca ptr, align 8, !dbg !197
  store ptr %1, ptr %rejects, align 8, !dbg !197
  %i = alloca i64, align 8, !dbg !203
  store i64 0, ptr %i, align 8, !dbg !203
    #dbg_declare(ptr %i, !202, !DIExpression(), !204)
  br label %while.cond, !dbg !205

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !205
  %rejects2 = load i64, ptr %rejects, align 8, !dbg !205
  %call = call i64 @List.len(i64 %rejects2), !dbg !205
  %lt = icmp slt i64 %i1, %call, !dbg !205
  %lt.i64 = zext i1 %lt to i64, !dbg !205
  %cond = trunc i64 %lt.i64 to i1, !dbg !205
  br i1 %cond, label %while.body, label %while.end, !dbg !205

while.body:                                       ; preds = %while.cond
  %version3 = load ptr, ptr %version, align 8, !dbg !205
  %v.i64 = ptrtoint ptr %version3 to i64, !dbg !205
  %rejects4 = load i64, ptr %rejects, align 8, !dbg !205
  %i5 = load i64, ptr %i, align 8, !dbg !205
  %idx = call i64 @List.__index(i64 %rejects4, i64 %i5), !dbg !205
  %streq = call i64 @str_eq(i64 %v.i64, i64 %idx), !dbg !205
  %cond6 = trunc i64 %streq to i1, !dbg !205
  br i1 %cond6, label %then, label %else, !dbg !205

while.end:                                        ; preds = %while.cond
  %version8 = load ptr, ptr %version, align 8, !dbg !206
  %v.i649 = ptrtoint ptr %version8 to i64, !dbg !206
  %ret.ptr = inttoptr i64 %v.i649 to ptr, !dbg !206
  ret ptr %ret.ptr, !dbg !206

then:                                             ; preds = %while.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !207

else:                                             ; preds = %while.body
  br label %merge, !dbg !207

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !208
  %add = add i64 %i7, 1, !dbg !208
  store i64 %add, ptr %i, align 8, !dbg !208
  br label %while.cond, !dbg !208
}

define internal ptr @apply_prefer(ptr %0, ptr %1) !dbg !209 {
entry:
  %reqs = alloca ptr, align 8, !dbg !206
  store ptr %0, ptr %reqs, align 8, !dbg !206
  %selected = alloca ptr, align 8, !dbg !206
  store ptr %1, ptr %selected, align 8, !dbg !206
  %i = alloca i64, align 8, !dbg !212
  store i64 0, ptr %i, align 8, !dbg !212
    #dbg_declare(ptr %i, !211, !DIExpression(), !213)
  br label %while.cond, !dbg !214

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !214
  %reqs2 = load i64, ptr %reqs, align 8, !dbg !214
  %call = call i64 @List.len(i64 %reqs2), !dbg !214
  %lt = icmp slt i64 %i1, %call, !dbg !214
  %lt.i64 = zext i1 %lt to i64, !dbg !214
  %cond = trunc i64 %lt.i64 to i1, !dbg !214
  br i1 %cond, label %while.body, label %while.end, !dbg !214

while.body:                                       ; preds = %while.cond
  %reqs3 = load i64, ptr %reqs, align 8, !dbg !214
  %i4 = load i64, ptr %i, align 8, !dbg !214
  %idx = call i64 @List.__index(i64 %reqs3, i64 %i4), !dbg !214
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !214
  %fget = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr), !dbg !214
  %eq = icmp eq i64 %fget, 1, !dbg !214
  %eq.i64 = zext i1 %eq to i64, !dbg !214
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !214
  br i1 %cond5, label %then, label %else, !dbg !214

while.end:                                        ; preds = %while.cond
  %selected24 = load ptr, ptr %selected, align 8, !dbg !215
  %v.i6425 = ptrtoint ptr %selected24 to i64, !dbg !215
  %ret.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !215
  ret ptr %ret.ptr26, !dbg !215

then:                                             ; preds = %while.body
  %reqs6 = load i64, ptr %reqs, align 8, !dbg !214
  %i7 = load i64, ptr %i, align 8, !dbg !214
  %idx8 = call i64 @List.__index(i64 %reqs6, i64 %i7), !dbg !214
  %f.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !214
  %fget10 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr9), !dbg !214
  %selected11 = load ptr, ptr %selected, align 8, !dbg !214
  %v.i64 = ptrtoint ptr %selected11 to i64, !dbg !214
  %a.ptr = inttoptr i64 %fget10 to ptr, !dbg !214
  %a.ptr12 = inttoptr i64 %v.i64 to ptr, !dbg !214
  %call13 = call i64 @compare_ver_str(ptr %a.ptr, ptr %a.ptr12), !dbg !214
  %ge = icmp sge i64 %call13, 0, !dbg !214
  %ge.i64 = zext i1 %ge to i64, !dbg !214
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !214
  br i1 %cond14, label %then15, label %else16, !dbg !214

else:                                             ; preds = %while.body
  br label %merge, !dbg !216

merge:                                            ; preds = %else, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 0, %else ], !dbg !216
  %i23 = load i64, ptr %i, align 8, !dbg !217
  %add = add i64 %i23, 1, !dbg !217
  store i64 %add, ptr %i, align 8, !dbg !217
  br label %while.cond, !dbg !217

then15:                                           ; preds = %then
  %reqs18 = load i64, ptr %reqs, align 8, !dbg !216
  %i19 = load i64, ptr %i, align 8, !dbg !216
  %idx20 = call i64 @List.__index(i64 %reqs18, i64 %i19), !dbg !216
  %f.ptr21 = inttoptr i64 %idx20 to ptr, !dbg !216
  %fget22 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr21), !dbg !216
  %ret.ptr = inttoptr i64 %fget22 to ptr, !dbg !216
  ret ptr %ret.ptr, !dbg !216

else16:                                           ; preds = %then
  br label %merge17, !dbg !216

merge17:                                          ; preds = %else16
  br label %merge, !dbg !216
}

define ptr @detect_conflicts(ptr %0) !dbg !218 {
entry:
  %reqs = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %reqs, align 8, !dbg !215
  %conflicts = alloca i64, align 8, !dbg !227
  %call = call i64 @List.new(), !dbg !227
  store i64 %call, ptr %conflicts, align 8, !dbg !227
    #dbg_declare(ptr %conflicts, !220, !DIExpression(), !228)
  %i = alloca i64, align 8, !dbg !229
  store i64 0, ptr %i, align 8, !dbg !229
    #dbg_declare(ptr %i, !221, !DIExpression(), !230)
  br label %while.cond, !dbg !231

while.cond:                                       ; preds = %while.end7, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !231
  %reqs2 = load i64, ptr %reqs, align 8, !dbg !231
  %call3 = call i64 @List.len(i64 %reqs2), !dbg !231
  %lt = icmp slt i64 %i1, %call3, !dbg !231
  %lt.i64 = zext i1 %lt to i64, !dbg !231
  %cond = trunc i64 %lt.i64 to i1, !dbg !231
  br i1 %cond, label %while.body, label %while.end, !dbg !231

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !232
  %i4 = load i64, ptr %i, align 8, !dbg !232
  %add = add i64 %i4, 1, !dbg !232
  store i64 %add, ptr %j, align 8, !dbg !232
    #dbg_declare(ptr %j, !222, !DIExpression(), !233)
  br label %while.cond5, !dbg !234

while.end:                                        ; preds = %while.cond
  %conflicts120 = load i64, ptr %conflicts, align 8, !dbg !235
  %ret.ptr = inttoptr i64 %conflicts120 to ptr, !dbg !235
  ret ptr %ret.ptr, !dbg !235

while.cond5:                                      ; preds = %merge, %while.body
  %j8 = load i64, ptr %j, align 8, !dbg !234
  %reqs9 = load i64, ptr %reqs, align 8, !dbg !234
  %call10 = call i64 @List.len(i64 %reqs9), !dbg !234
  %lt11 = icmp slt i64 %j8, %call10, !dbg !234
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !234
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !234
  br i1 %cond13, label %while.body6, label %while.end7, !dbg !234

while.body6:                                      ; preds = %while.cond5
  %reqs14 = load i64, ptr %reqs, align 8, !dbg !234
  %i15 = load i64, ptr %i, align 8, !dbg !234
  %idx = call i64 @List.__index(i64 %reqs14, i64 %i15), !dbg !234
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !234
  %fget = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr), !dbg !234
  %eq = icmp eq i64 %fget, 0, !dbg !234
  %eq.i64 = zext i1 %eq to i64, !dbg !234
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !234
  br i1 %cond16, label %then, label %else, !dbg !234

while.end7:                                       ; preds = %while.cond5
  %i118 = load i64, ptr %i, align 8, !dbg !236
  %add119 = add i64 %i118, 1, !dbg !236
  store i64 %add119, ptr %i, align 8, !dbg !236
  br label %while.cond, !dbg !236

then:                                             ; preds = %while.body6
  %reqs17 = load i64, ptr %reqs, align 8, !dbg !234
  %j18 = load i64, ptr %j, align 8, !dbg !234
  %idx19 = call i64 @List.__index(i64 %reqs17, i64 %j18), !dbg !234
  %f.ptr20 = inttoptr i64 %idx19 to ptr, !dbg !234
  %fget21 = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr20), !dbg !234
  %eq22 = icmp eq i64 %fget21, 0, !dbg !234
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !234
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !234
  br i1 %cond24, label %then25, label %else26, !dbg !234

else:                                             ; preds = %while.body6
  br label %merge, !dbg !237

merge:                                            ; preds = %else, %merge27
  %ifval115 = phi i64 [ %ifval114, %merge27 ], [ 0, %else ], !dbg !237
  %j116 = load i64, ptr %j, align 8, !dbg !238
  %add117 = add i64 %j116, 1, !dbg !238
  store i64 %add117, ptr %j, align 8, !dbg !238
  br label %while.cond5, !dbg !238

then25:                                           ; preds = %then
  %reqs28 = load i64, ptr %reqs, align 8, !dbg !239
  %i29 = load i64, ptr %i, align 8, !dbg !239
  %idx30 = call i64 @List.__index(i64 %reqs28, i64 %i29), !dbg !239
  %f.ptr31 = inttoptr i64 %idx30 to ptr, !dbg !239
  %fget32 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr31), !dbg !239
  %ri = alloca i64, align 8, !dbg !239
  store i64 %fget32, ptr %ri, align 8, !dbg !239
    #dbg_declare(ptr %ri, !223, !DIExpression(), !240)
  %reqs33 = load i64, ptr %reqs, align 8, !dbg !241
  %j34 = load i64, ptr %j, align 8, !dbg !241
  %idx35 = call i64 @List.__index(i64 %reqs33, i64 %j34), !dbg !241
  %f.ptr36 = inttoptr i64 %idx35 to ptr, !dbg !241
  %fget37 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr36), !dbg !241
  %rj = alloca i64, align 8, !dbg !241
  store i64 %fget37, ptr %rj, align 8, !dbg !241
    #dbg_declare(ptr %rj, !224, !DIExpression(), !242)
  %call38 = call i64 @List.len(i64 %fget32), !dbg !241
  %gt = icmp sgt i64 %call38, 1, !dbg !241
  %gt.i64 = zext i1 %gt to i64, !dbg !241
  %cond39 = trunc i64 %gt.i64 to i1, !dbg !241
  br i1 %cond39, label %then40, label %else41, !dbg !241

else26:                                           ; preds = %then
  br label %merge27, !dbg !237

merge27:                                          ; preds = %else26, %merge42
  %ifval114 = phi i64 [ %ifval113, %merge42 ], [ 0, %else26 ], !dbg !237
  br label %merge, !dbg !237

then40:                                           ; preds = %then25
  %call43 = call i64 @List.len(i64 %fget37), !dbg !241
  %gt44 = icmp sgt i64 %call43, 1, !dbg !241
  %gt.i6445 = zext i1 %gt44 to i64, !dbg !241
  %cond46 = trunc i64 %gt.i6445 to i1, !dbg !241
  br i1 %cond46, label %then47, label %else48, !dbg !241

else41:                                           ; preds = %then25
  br label %merge42, !dbg !237

merge42:                                          ; preds = %else41, %merge49
  %ifval113 = phi i64 [ %ifval112, %merge49 ], [ 0, %else41 ], !dbg !237
  br label %merge27, !dbg !237

then47:                                           ; preds = %then40
  %idx50 = call i64 @List.__index(i64 %fget32, i64 0), !dbg !243
  %eq51 = icmp eq i64 %idx50, 94, !dbg !243
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !243
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !243
  br i1 %cond53, label %then54, label %else55, !dbg !243

else48:                                           ; preds = %then40
  br label %merge49, !dbg !237

merge49:                                          ; preds = %else48, %merge87
  %ifval112 = phi i64 [ %ifval111, %merge87 ], [ 0, %else48 ], !dbg !237
  br label %merge42, !dbg !237

then54:                                           ; preds = %then47
  %call57 = call i64 @List.len(i64 %fget32), !dbg !243
  %a.ptr = inttoptr i64 %fget32 to ptr, !dbg !243
  %call58 = call ptr @slice(ptr %a.ptr, i64 1, i64 %call57), !dbg !243
  %r.i64 = ptrtoint ptr %call58 to i64, !dbg !243
  %a.ptr59 = inttoptr i64 %r.i64 to ptr, !dbg !243
  %call60 = call ptr @parse_ver(ptr %a.ptr59), !dbg !243
  %r.i6461 = ptrtoint ptr %call60 to i64, !dbg !243
  br label %merge56, !dbg !243

else55:                                           ; preds = %then47
  %a.ptr62 = inttoptr i64 %fget32 to ptr, !dbg !243
  %call63 = call ptr @parse_ver(ptr %a.ptr62), !dbg !243
  %r.i6464 = ptrtoint ptr %call63 to i64, !dbg !243
  br label %merge56, !dbg !243

merge56:                                          ; preds = %else55, %then54
  %ifval = phi i64 [ %r.i6461, %then54 ], [ %r.i6464, %else55 ], !dbg !243
  %pi = alloca i64, align 8, !dbg !243
  store i64 %ifval, ptr %pi, align 8, !dbg !243
    #dbg_declare(ptr %pi, !225, !DIExpression(), !244)
  %idx65 = call i64 @List.__index(i64 %fget37, i64 0), !dbg !237
  %eq66 = icmp eq i64 %idx65, 94, !dbg !237
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !237
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !237
  br i1 %cond68, label %then69, label %else70, !dbg !237

then69:                                           ; preds = %merge56
  %call72 = call i64 @List.len(i64 %fget37), !dbg !237
  %a.ptr73 = inttoptr i64 %fget37 to ptr, !dbg !237
  %call74 = call ptr @slice(ptr %a.ptr73, i64 1, i64 %call72), !dbg !237
  %r.i6475 = ptrtoint ptr %call74 to i64, !dbg !237
  %a.ptr76 = inttoptr i64 %r.i6475 to ptr, !dbg !237
  %call77 = call ptr @parse_ver(ptr %a.ptr76), !dbg !237
  %r.i6478 = ptrtoint ptr %call77 to i64, !dbg !237
  br label %merge71, !dbg !237

else70:                                           ; preds = %merge56
  %a.ptr79 = inttoptr i64 %fget37 to ptr, !dbg !237
  %call80 = call ptr @parse_ver(ptr %a.ptr79), !dbg !237
  %r.i6481 = ptrtoint ptr %call80 to i64, !dbg !237
  br label %merge71, !dbg !237

merge71:                                          ; preds = %else70, %then69
  %ifval82 = phi i64 [ %r.i6478, %then69 ], [ %r.i6481, %else70 ], !dbg !237
  %pj = alloca i64, align 8, !dbg !237
  store i64 %ifval82, ptr %pj, align 8, !dbg !237
    #dbg_declare(ptr %pj, !226, !DIExpression(), !245)
  %call83 = call i64 @List.len(i64 %ifval), !dbg !237
  %ge = icmp sge i64 %call83, 1, !dbg !237
  %ge.i64 = zext i1 %ge to i64, !dbg !237
  %cond84 = trunc i64 %ge.i64 to i1, !dbg !237
  br i1 %cond84, label %then85, label %else86, !dbg !237

then85:                                           ; preds = %merge71
  %call88 = call i64 @List.len(i64 %ifval82), !dbg !237
  %ge89 = icmp sge i64 %call88, 1, !dbg !237
  %ge.i6490 = zext i1 %ge89 to i64, !dbg !237
  %cond91 = trunc i64 %ge.i6490 to i1, !dbg !237
  br i1 %cond91, label %then92, label %else93, !dbg !237

else86:                                           ; preds = %merge71
  br label %merge87, !dbg !237

merge87:                                          ; preds = %else86, %merge94
  %ifval111 = phi i64 [ %ifval110, %merge94 ], [ 0, %else86 ], !dbg !237
  br label %merge49, !dbg !237

then92:                                           ; preds = %then85
  %idx95 = call i64 @List.__index(i64 %ifval, i64 0), !dbg !237
  %idx96 = call i64 @List.__index(i64 %ifval82, i64 0), !dbg !237
  %ne = icmp ne i64 %idx95, %idx96, !dbg !237
  %ne.i64 = zext i1 %ne to i64, !dbg !237
  %cond97 = trunc i64 %ne.i64 to i1, !dbg !237
  br i1 %cond97, label %then98, label %else99, !dbg !237

else93:                                           ; preds = %then85
  br label %merge94, !dbg !237

merge94:                                          ; preds = %else93, %merge100
  %ifval110 = phi i64 [ %ifval109, %merge100 ], [ 0, %else93 ], !dbg !237
  br label %merge87, !dbg !237

then98:                                           ; preds = %then92
  %conflicts101 = load i64, ptr %conflicts, align 8, !dbg !237
  %istr = call ptr @__vela_i64_to_string(i64 %fget32), !dbg !237
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !237
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !237
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !237
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !237
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !237
  %istr104 = call ptr @__vela_i64_to_string(i64 %fget37), !dbg !237
  %istr.i64105 = ptrtoint ptr %istr104 to i64, !dbg !237
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 %istr.i64105), !dbg !237
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !237
  %call108 = call i64 @List.push(i64 %conflicts101, i64 %concat.i64107), !dbg !237
  br label %merge100, !dbg !237

else99:                                           ; preds = %then92
  br label %merge100, !dbg !237

merge100:                                         ; preds = %else99, %then98
  %ifval109 = phi i64 [ %call108, %then98 ], [ 0, %else99 ], !dbg !237
  br label %merge94, !dbg !237
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @resolve_all(ptr %0) !dbg !246 {
entry:
  %graph = alloca ptr, align 8, !dbg !235
  store ptr %0, ptr %graph, align 8, !dbg !235
  %result = alloca ptr, align 8, !dbg !257
  %call = call ptr @create_resolution_result(), !dbg !257
  %r.i64 = ptrtoint ptr %call to i64, !dbg !257
  store i64 %r.i64, ptr %result, align 8, !dbg !257
    #dbg_declare(ptr %result, !248, !DIExpression(), !258)
  %graph1 = load ptr, ptr %graph, align 8, !dbg !259
  %v.i64 = ptrtoint ptr %graph1 to i64, !dbg !259
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !259
  %call2 = call ptr @unique_packages(ptr %a.ptr), !dbg !259
  %r.i643 = ptrtoint ptr %call2 to i64, !dbg !259
  %pkgs = alloca i64, align 8, !dbg !259
  store i64 %r.i643, ptr %pkgs, align 8, !dbg !259
    #dbg_declare(ptr %pkgs, !249, !DIExpression(), !260)
  %i = alloca i64, align 8, !dbg !261
  store i64 0, ptr %i, align 8, !dbg !261
    #dbg_declare(ptr %i, !250, !DIExpression(), !262)
  br label %while.cond, !dbg !263

while.cond:                                       ; preds = %merge110, %then108, %while.end51, %then, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !263
  %call5 = call i64 @List.len(i64 %r.i643), !dbg !263
  %lt = icmp slt i64 %i4, %call5, !dbg !263
  %lt.i64 = zext i1 %lt to i64, !dbg !263
  %cond = trunc i64 %lt.i64 to i1, !dbg !263
  br i1 %cond, label %while.body, label %while.end, !dbg !263

while.body:                                       ; preds = %while.cond
  %i6 = load i64, ptr %i, align 8, !dbg !264
  %idx = call i64 @List.__index(i64 %r.i643, i64 %i6), !dbg !264
  %pkg = alloca i64, align 8, !dbg !264
  store i64 %idx, ptr %pkg, align 8, !dbg !264
    #dbg_declare(ptr %pkg, !251, !DIExpression(), !265)
  %i7 = load i64, ptr %i, align 8, !dbg !266
  %add = add i64 %i7, 1, !dbg !266
  store i64 %add, ptr %i, align 8, !dbg !266
  %reqs = alloca i64, align 8, !dbg !267
  %graph8 = load ptr, ptr %graph, align 8, !dbg !267
  %v.i649 = ptrtoint ptr %graph8 to i64, !dbg !267
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !267
  %a.ptr11 = inttoptr i64 %idx to ptr, !dbg !267
  %call12 = call ptr @collect_reqs(ptr %a.ptr10, ptr %a.ptr11), !dbg !267
  %r.i6413 = ptrtoint ptr %call12 to i64, !dbg !267
  store i64 %r.i6413, ptr %reqs, align 8, !dbg !267
    #dbg_declare(ptr %reqs, !252, !DIExpression(), !268)
  %avail = alloca i64, align 8, !dbg !269
  %graph14 = load ptr, ptr %graph, align 8, !dbg !269
  %v.i6415 = ptrtoint ptr %graph14 to i64, !dbg !269
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !269
  %a.ptr17 = inttoptr i64 %idx to ptr, !dbg !269
  %call18 = call ptr @collect_available(ptr %a.ptr16, ptr %a.ptr17), !dbg !269
  %r.i6419 = ptrtoint ptr %call18 to i64, !dbg !269
  store i64 %r.i6419, ptr %avail, align 8, !dbg !269
    #dbg_declare(ptr %avail, !253, !DIExpression(), !270)
  %avail20 = load i64, ptr %avail, align 8, !dbg !269
  %call21 = call i64 @List.len(i64 %avail20), !dbg !269
  %eq = icmp eq i64 %call21, 0, !dbg !269
  %eq.i64 = zext i1 %eq to i64, !dbg !269
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !269
  br i1 %cond22, label %then, label %else, !dbg !269

while.end:                                        ; preds = %while.cond
  %result153 = load ptr, ptr %result, align 8, !dbg !271
  %v.i64154 = ptrtoint ptr %result153 to i64, !dbg !271
  %ret.ptr = inttoptr i64 %v.i64154 to ptr, !dbg !271
  ret ptr %ret.ptr, !dbg !271

then:                                             ; preds = %while.body
  %result23 = load ptr, ptr %result, align 8, !dbg !269
  %v.i6424 = ptrtoint ptr %result23 to i64, !dbg !269
  %s.ptr = inttoptr i64 %v.i6424 to ptr, !dbg !269
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !269
  %errors = load i64, ptr %field, align 8, !dbg !269
  %istr = call ptr @__vela_i64_to_string(i64 %idx), !dbg !269
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !269
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !269
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !269
  %call25 = call i64 @List.push(i64 %errors, i64 %concat.i64), !dbg !269
  %result26 = load ptr, ptr %result, align 8, !dbg !272
  %v.i6427 = ptrtoint ptr %result26 to i64, !dbg !272
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !272
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !272
  store i64 0, ptr %field29, align 8, !dbg !272
  br label %while.cond, !dbg !273

else:                                             ; preds = %while.body
  br label %merge, !dbg !273

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !273
  %reqs30 = load i64, ptr %reqs, align 8, !dbg !274
  %a.ptr31 = inttoptr i64 %reqs30 to ptr, !dbg !274
  %call32 = call ptr @detect_conflicts(ptr %a.ptr31), !dbg !274
  %r.i6433 = ptrtoint ptr %call32 to i64, !dbg !274
  %conflicts = alloca i64, align 8, !dbg !274
  store i64 %r.i6433, ptr %conflicts, align 8, !dbg !274
    #dbg_declare(ptr %conflicts, !254, !DIExpression(), !275)
  %call34 = call i64 @List.len(i64 %r.i6433), !dbg !274
  %gt = icmp sgt i64 %call34, 0, !dbg !274
  %gt.i64 = zext i1 %gt to i64, !dbg !274
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !274
  br i1 %cond35, label %then36, label %else37, !dbg !274

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !273

then36:                                           ; preds = %merge
  %graph39 = load ptr, ptr %graph, align 8, !dbg !274
  %v.i6440 = ptrtoint ptr %graph39 to i64, !dbg !274
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !274
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 4, !dbg !274
  %conflict_policy = load i64, ptr %field42, align 8, !dbg !274
  %eq43 = icmp eq i64 %conflict_policy, 0, !dbg !274
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !274
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !274
  br i1 %cond45, label %then46, label %else47, !dbg !274

else37:                                           ; preds = %merge
  br label %merge38, !dbg !276

merge38:                                          ; preds = %else37, %merge87
  %ifval98 = phi i64 [ %ifval97, %merge87 ], [ 0, %else37 ], !dbg !276
  %selected = alloca ptr, align 8, !dbg !277
  %reqs99 = load i64, ptr %reqs, align 8, !dbg !277
  %avail100 = load i64, ptr %avail, align 8, !dbg !277
  %a.ptr101 = inttoptr i64 %reqs99 to ptr, !dbg !277
  %a.ptr102 = inttoptr i64 %avail100 to ptr, !dbg !277
  %call103 = call ptr @find_minimum_satisfying(ptr %a.ptr101, ptr %a.ptr102), !dbg !277
  %r.i64104 = ptrtoint ptr %call103 to i64, !dbg !277
  store i64 %r.i64104, ptr %selected, align 8, !dbg !277
    #dbg_declare(ptr %selected, !256, !DIExpression(), !278)
  %selected105 = load ptr, ptr %selected, align 8, !dbg !277
  %v.i64106 = ptrtoint ptr %selected105 to i64, !dbg !277
  %streq = call i64 @str_eq(i64 %v.i64106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !277
  %cond107 = trunc i64 %streq to i1, !dbg !277
  br i1 %cond107, label %then108, label %else109, !dbg !277

then46:                                           ; preds = %then36
  %ci = alloca i64, align 8, !dbg !279
  store i64 0, ptr %ci, align 8, !dbg !279
    #dbg_declare(ptr %ci, !255, !DIExpression(), !280)
  br label %while.cond49, !dbg !281

else47:                                           ; preds = %then36
  br label %merge48, !dbg !276

merge48:                                          ; preds = %else47, %post.cont75
  %ifval76 = phi i64 [ 0, %post.cont75 ], [ 0, %else47 ], !dbg !276
  %graph77 = load ptr, ptr %graph, align 8, !dbg !276
  %v.i6478 = ptrtoint ptr %graph77 to i64, !dbg !276
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !276
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 4, !dbg !276
  %conflict_policy81 = load i64, ptr %field80, align 8, !dbg !276
  %eq82 = icmp eq i64 %conflict_policy81, 2, !dbg !276
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !276
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !276
  br i1 %cond84, label %then85, label %else86, !dbg !276

while.cond49:                                     ; preds = %while.body50, %then46
  %ci52 = load i64, ptr %ci, align 8, !dbg !281
  %call53 = call i64 @List.len(i64 %r.i6433), !dbg !281
  %lt54 = icmp slt i64 %ci52, %call53, !dbg !281
  %lt.i6455 = zext i1 %lt54 to i64, !dbg !281
  %cond56 = trunc i64 %lt.i6455 to i1, !dbg !281
  br i1 %cond56, label %while.body50, label %while.end51, !dbg !281

while.body50:                                     ; preds = %while.cond49
  %result57 = load ptr, ptr %result, align 8, !dbg !281
  %v.i6458 = ptrtoint ptr %result57 to i64, !dbg !281
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !281
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 3, !dbg !281
  %errors61 = load i64, ptr %field60, align 8, !dbg !281
  %istr62 = call ptr @__vela_i64_to_string(i64 %idx), !dbg !281
  %istr.i6463 = ptrtoint ptr %istr62 to i64, !dbg !281
  %concat64 = call ptr @__vela_string_concat(i64 %istr.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !281
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !281
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !281
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !281
  %call68 = call i64 @List.push(i64 %errors61, i64 %concat.i6467), !dbg !281
  %ci69 = load i64, ptr %ci, align 8, !dbg !282
  %add70 = add i64 %ci69, 1, !dbg !282
  store i64 %add70, ptr %ci, align 8, !dbg !282
  br label %while.cond49, !dbg !282

while.end51:                                      ; preds = %while.cond49
  %result71 = load ptr, ptr %result, align 8, !dbg !283
  %v.i6472 = ptrtoint ptr %result71 to i64, !dbg !283
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !283
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !283
  store i64 0, ptr %field74, align 8, !dbg !283
  br label %while.cond, !dbg !276

post.cont75:                                      ; No predecessors!
  br label %merge48, !dbg !276

then85:                                           ; preds = %merge48
  %result88 = load ptr, ptr %result, align 8, !dbg !276
  %v.i6489 = ptrtoint ptr %result88 to i64, !dbg !276
  %s.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !276
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 2, !dbg !276
  %warnings = load i64, ptr %field91, align 8, !dbg !276
  %istr92 = call ptr @__vela_i64_to_string(i64 %idx), !dbg !276
  %istr.i6493 = ptrtoint ptr %istr92 to i64, !dbg !276
  %concat94 = call ptr @__vela_string_concat(i64 %istr.i6493, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !276
  %concat.i6495 = ptrtoint ptr %concat94 to i64, !dbg !276
  %call96 = call i64 @List.push(i64 %warnings, i64 %concat.i6495), !dbg !276
  br label %merge87, !dbg !276

else86:                                           ; preds = %merge48
  br label %merge87, !dbg !276

merge87:                                          ; preds = %else86, %then85
  %ifval97 = phi i64 [ %call96, %then85 ], [ 0, %else86 ], !dbg !276
  br label %merge38, !dbg !276

then108:                                          ; preds = %merge38
  %result111 = load ptr, ptr %result, align 8, !dbg !277
  %v.i64112 = ptrtoint ptr %result111 to i64, !dbg !277
  %s.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !277
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 3, !dbg !277
  %errors115 = load i64, ptr %field114, align 8, !dbg !277
  %istr116 = call ptr @__vela_i64_to_string(i64 %idx), !dbg !277
  %istr.i64117 = ptrtoint ptr %istr116 to i64, !dbg !277
  %concat118 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %istr.i64117), !dbg !277
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !277
  %call120 = call i64 @List.push(i64 %errors115, i64 %concat.i64119), !dbg !277
  %result121 = load ptr, ptr %result, align 8, !dbg !284
  %v.i64122 = ptrtoint ptr %result121 to i64, !dbg !284
  %s.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !284
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 0, !dbg !284
  store i64 0, ptr %field124, align 8, !dbg !284
  br label %while.cond, !dbg !285

else109:                                          ; preds = %merge38
  br label %merge110, !dbg !285

merge110:                                         ; preds = %else109, %post.cont125
  %ifval126 = phi i64 [ 0, %post.cont125 ], [ 0, %else109 ], !dbg !285
  %reqs127 = load i64, ptr %reqs, align 8, !dbg !286
  %selected128 = load ptr, ptr %selected, align 8, !dbg !286
  %v.i64129 = ptrtoint ptr %selected128 to i64, !dbg !286
  %a.ptr130 = inttoptr i64 %reqs127 to ptr, !dbg !286
  %a.ptr131 = inttoptr i64 %v.i64129 to ptr, !dbg !286
  %call132 = call ptr @apply_prefer(ptr %a.ptr130, ptr %a.ptr131), !dbg !286
  %r.i64133 = ptrtoint ptr %call132 to i64, !dbg !286
  store i64 %r.i64133, ptr %selected, align 8, !dbg !286
  %result134 = load ptr, ptr %result, align 8, !dbg !286
  %v.i64135 = ptrtoint ptr %result134 to i64, !dbg !286
  %s.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !286
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 1, !dbg !286
  %resolved = load i64, ptr %field137, align 8, !dbg !286
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !286
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !286
  store i64 %idx, ptr %field138, align 8, !dbg !286
  %selected139 = load ptr, ptr %selected, align 8, !dbg !286
  %v.i64140 = ptrtoint ptr %selected139 to i64, !dbg !286
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !286
  store i64 %v.i64140, ptr %field141, align 8, !dbg !286
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !286
  store i64 0, ptr %field142, align 8, !dbg !286
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !286
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field143, align 8, !dbg !286
  %graph144 = load ptr, ptr %graph, align 8, !dbg !286
  %v.i64145 = ptrtoint ptr %graph144 to i64, !dbg !286
  %s.ptr146 = inttoptr i64 %v.i64145 to ptr, !dbg !286
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 4, !dbg !286
  %conflict_policy148 = load i64, ptr %field147, align 8, !dbg !286
  %eq149 = icmp eq i64 %conflict_policy148, 2, !dbg !286
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !286
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !286
  store i64 %eq.i64150, ptr %field151, align 8, !dbg !286
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !286
  %call152 = call i64 @List.push(i64 %resolved, i64 %struct.i64), !dbg !286
  br label %while.cond, !dbg !286

post.cont125:                                     ; No predecessors!
  br label %merge110, !dbg !285
}

define ptr @validate_resolution(ptr %0, ptr %1) !dbg !287 {
entry:
  %graph = alloca ptr, align 8, !dbg !271
  store ptr %0, ptr %graph, align 8, !dbg !271
  %result = alloca ptr, align 8, !dbg !271
  store ptr %1, ptr %result, align 8, !dbg !271
  %i = alloca i64, align 8, !dbg !293
  store i64 0, ptr %i, align 8, !dbg !293
    #dbg_declare(ptr %i, !289, !DIExpression(), !294)
  br label %while.cond, !dbg !295

while.cond:                                       ; preds = %while.end15, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !295
  %result2 = load ptr, ptr %result, align 8, !dbg !295
  %v.i64 = ptrtoint ptr %result2 to i64, !dbg !295
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !295
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !295
  %resolved = load i64, ptr %field, align 8, !dbg !295
  %call = call i64 @List.len(i64 %resolved), !dbg !295
  %lt = icmp slt i64 %i1, %call, !dbg !295
  %lt.i64 = zext i1 %lt to i64, !dbg !295
  %cond = trunc i64 %lt.i64 to i1, !dbg !295
  br i1 %cond, label %while.body, label %while.end, !dbg !295

while.body:                                       ; preds = %while.cond
  %result3 = load ptr, ptr %result, align 8, !dbg !296
  %v.i644 = ptrtoint ptr %result3 to i64, !dbg !296
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !296
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !296
  %resolved7 = load i64, ptr %field6, align 8, !dbg !296
  %i8 = load i64, ptr %i, align 8, !dbg !296
  %idx = call i64 @List.__index(i64 %resolved7, i64 %i8), !dbg !296
  %dep = alloca i64, align 8, !dbg !296
  store i64 %idx, ptr %dep, align 8, !dbg !296
    #dbg_declare(ptr %dep, !290, !DIExpression(), !297)
  %graph9 = load ptr, ptr %graph, align 8, !dbg !298
  %v.i6410 = ptrtoint ptr %graph9 to i64, !dbg !298
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !298
  %fget = call i64 @ResolvedDep.__field_get_package_name(ptr %f.ptr), !dbg !298
  %a.ptr = inttoptr i64 %v.i6410 to ptr, !dbg !298
  %a.ptr11 = inttoptr i64 %fget to ptr, !dbg !298
  %call12 = call ptr @collect_reqs(ptr %a.ptr, ptr %a.ptr11), !dbg !298
  %r.i64 = ptrtoint ptr %call12 to i64, !dbg !298
  %reqs = alloca i64, align 8, !dbg !298
  store i64 %r.i64, ptr %reqs, align 8, !dbg !298
    #dbg_declare(ptr %reqs, !291, !DIExpression(), !299)
  %j = alloca i64, align 8, !dbg !300
  store i64 0, ptr %j, align 8, !dbg !300
    #dbg_declare(ptr %j, !292, !DIExpression(), !301)
  br label %while.cond13, !dbg !302

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !303

while.cond13:                                     ; preds = %merge54, %while.body
  %j16 = load i64, ptr %j, align 8, !dbg !302
  %call17 = call i64 @List.len(i64 %r.i64), !dbg !302
  %lt18 = icmp slt i64 %j16, %call17, !dbg !302
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !302
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !302
  br i1 %cond20, label %while.body14, label %while.end15, !dbg !302

while.body14:                                     ; preds = %while.cond13
  %j21 = load i64, ptr %j, align 8, !dbg !302
  %idx22 = call i64 @List.__index(i64 %r.i64, i64 %j21), !dbg !302
  %f.ptr23 = inttoptr i64 %idx22 to ptr, !dbg !302
  %fget24 = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr23), !dbg !302
  %eq = icmp eq i64 %fget24, 0, !dbg !302
  %eq.i64 = zext i1 %eq to i64, !dbg !302
  %cond25 = trunc i64 %eq.i64 to i1, !dbg !302
  br i1 %cond25, label %then, label %else, !dbg !302

while.end15:                                      ; preds = %while.cond13
  %i76 = load i64, ptr %i, align 8, !dbg !304
  %add77 = add i64 %i76, 1, !dbg !304
  store i64 %add77, ptr %i, align 8, !dbg !304
  br label %while.cond, !dbg !304

then:                                             ; preds = %while.body14
  %f.ptr26 = inttoptr i64 %idx to ptr, !dbg !302
  %fget27 = call i64 @ResolvedDep.__field_get_version(ptr %f.ptr26), !dbg !302
  %j28 = load i64, ptr %j, align 8, !dbg !302
  %idx29 = call i64 @List.__index(i64 %r.i64, i64 %j28), !dbg !302
  %f.ptr30 = inttoptr i64 %idx29 to ptr, !dbg !302
  %fget31 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr30), !dbg !302
  %a.ptr32 = inttoptr i64 %fget27 to ptr, !dbg !302
  %a.ptr33 = inttoptr i64 %fget31 to ptr, !dbg !302
  %call34 = call i1 @satisfies_req(ptr %a.ptr32, ptr %a.ptr33), !dbg !302
  %p.i64 = zext i1 %call34 to i64, !dbg !302
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !302
  %not = zext i1 %not.cmp to i64, !dbg !302
  %cond35 = trunc i64 %not to i1, !dbg !302
  br i1 %cond35, label %then36, label %else37, !dbg !302

else:                                             ; preds = %while.body14
  br label %merge, !dbg !305

merge:                                            ; preds = %else, %merge38
  %ifval = phi i64 [ 0, %merge38 ], [ 0, %else ], !dbg !305
  %j45 = load i64, ptr %j, align 8, !dbg !305
  %idx46 = call i64 @List.__index(i64 %r.i64, i64 %j45), !dbg !305
  %f.ptr47 = inttoptr i64 %idx46 to ptr, !dbg !305
  %fget48 = call i64 @DepRequirement.__field_get_kind(ptr %f.ptr47), !dbg !305
  %eq49 = icmp eq i64 %fget48, 3, !dbg !305
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !305
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !305
  br i1 %cond51, label %then52, label %else53, !dbg !305

then36:                                           ; preds = %then
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !305
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !305
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !305
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !305
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !305
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !305
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !305
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !305
  %ret.ptr = inttoptr i64 %concat.i6444 to ptr, !dbg !305
  ret ptr %ret.ptr, !dbg !305

else37:                                           ; preds = %then
  br label %merge38, !dbg !305

merge38:                                          ; preds = %else37
  br label %merge, !dbg !305

then52:                                           ; preds = %merge
  %f.ptr55 = inttoptr i64 %idx to ptr, !dbg !305
  %fget56 = call i64 @ResolvedDep.__field_get_version(ptr %f.ptr55), !dbg !305
  %j57 = load i64, ptr %j, align 8, !dbg !305
  %idx58 = call i64 @List.__index(i64 %r.i64, i64 %j57), !dbg !305
  %f.ptr59 = inttoptr i64 %idx58 to ptr, !dbg !305
  %fget60 = call i64 @DepRequirement.__field_get_version_req(ptr %f.ptr59), !dbg !305
  %eq61 = icmp eq i64 %fget56, %fget60, !dbg !305
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !305
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !305
  br i1 %cond63, label %then64, label %else65, !dbg !305

else53:                                           ; preds = %merge
  br label %merge54, !dbg !306

merge54:                                          ; preds = %else53, %merge66
  %ifval74 = phi i64 [ 0, %merge66 ], [ 0, %else53 ], !dbg !306
  %j75 = load i64, ptr %j, align 8, !dbg !307
  %add = add i64 %j75, 1, !dbg !307
  store i64 %add, ptr %j, align 8, !dbg !307
  br label %while.cond13, !dbg !307

then64:                                           ; preds = %then52
  %concat67 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !306
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !306
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !306
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !306
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !306
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !306
  %ret.ptr73 = inttoptr i64 %concat.i6472 to ptr, !dbg !306
  ret ptr %ret.ptr73, !dbg !306

else65:                                           ; preds = %then52
  br label %merge66, !dbg !306

merge66:                                          ; preds = %else65
  br label %merge54, !dbg !306
}

define ptr @format_resolution_report(ptr %0) !dbg !308 {
entry:
  %result = alloca ptr, align 8, !dbg !303
  store ptr %0, ptr %result, align 8, !dbg !303
  %out = alloca ptr, align 8, !dbg !314
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !314
    #dbg_declare(ptr %out, !310, !DIExpression(), !315)
  %result1 = load ptr, ptr %result, align 8, !dbg !314
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !314
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !314
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !314
  %success = load i64, ptr %field, align 8, !dbg !314
  %cond = trunc i64 %success to i1, !dbg !314
  br i1 %cond, label %then, label %else, !dbg !314

then:                                             ; preds = %entry
  %out2 = load ptr, ptr %out, align 8, !dbg !316
  %concat = call ptr @__vela_string_concat(ptr %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !316
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !316
  store i64 %concat.i64, ptr %out, align 8, !dbg !316
  br label %merge, !dbg !316

else:                                             ; preds = %entry
  %out3 = load ptr, ptr %out, align 8, !dbg !317
  %concat4 = call ptr @__vela_string_concat(ptr %out3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !317
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !317
  store i64 %concat.i645, ptr %out, align 8, !dbg !317
  br label %merge, !dbg !317

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ %concat.i645, %else ], !dbg !317
  %i = alloca i64, align 8, !dbg !318
  store i64 0, ptr %i, align 8, !dbg !318
    #dbg_declare(ptr %i, !311, !DIExpression(), !319)
  br label %while.cond, !dbg !320

while.cond:                                       ; preds = %while.body, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !320
  %result7 = load ptr, ptr %result, align 8, !dbg !320
  %v.i648 = ptrtoint ptr %result7 to i64, !dbg !320
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !320
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !320
  %resolved = load i64, ptr %field10, align 8, !dbg !320
  %call = call i64 @List.len(i64 %resolved), !dbg !320
  %lt = icmp slt i64 %i6, %call, !dbg !320
  %lt.i64 = zext i1 %lt to i64, !dbg !320
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !320
  br i1 %cond11, label %while.body, label %while.end, !dbg !320

while.body:                                       ; preds = %while.cond
  %result12 = load ptr, ptr %result, align 8, !dbg !321
  %v.i6413 = ptrtoint ptr %result12 to i64, !dbg !321
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !321
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !321
  %resolved16 = load i64, ptr %field15, align 8, !dbg !321
  %i17 = load i64, ptr %i, align 8, !dbg !321
  %idx = call i64 @List.__index(i64 %resolved16, i64 %i17), !dbg !321
  %d = alloca i64, align 8, !dbg !321
  store i64 %idx, ptr %d, align 8, !dbg !321
    #dbg_declare(ptr %d, !312, !DIExpression(), !322)
  %out18 = load ptr, ptr %out, align 8, !dbg !323
  %concat19 = call ptr @__vela_string_concat(ptr %out18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !323
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !323
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !323
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !323
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !323
  store i64 %concat.i6428, ptr %out, align 8, !dbg !323
  %i29 = load i64, ptr %i, align 8, !dbg !324
  %add = add i64 %i29, 1, !dbg !324
  store i64 %add, ptr %i, align 8, !dbg !324
  br label %while.cond, !dbg !324

while.end:                                        ; preds = %while.cond
  %result30 = load ptr, ptr %result, align 8, !dbg !324
  %v.i6431 = ptrtoint ptr %result30 to i64, !dbg !324
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !324
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !324
  %errors = load i64, ptr %field33, align 8, !dbg !324
  %call34 = call i64 @List.len(i64 %errors), !dbg !324
  %gt = icmp sgt i64 %call34, 0, !dbg !324
  %gt.i64 = zext i1 %gt to i64, !dbg !324
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !324
  br i1 %cond35, label %then36, label %else37, !dbg !324

then36:                                           ; preds = %while.end
  %out39 = load ptr, ptr %out, align 8, !dbg !325
  %concat40 = call ptr @__vela_string_concat(ptr %out39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !325
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !325
  store i64 %concat.i6441, ptr %out, align 8, !dbg !325
  %j = alloca i64, align 8, !dbg !326
  store i64 0, ptr %j, align 8, !dbg !326
    #dbg_declare(ptr %j, !313, !DIExpression(), !327)
  br label %while.cond42, !dbg !328

else37:                                           ; preds = %while.end
  br label %merge38, !dbg !329

merge38:                                          ; preds = %else37, %while.end44
  %ifval64 = phi i64 [ 0, %while.end44 ], [ 0, %else37 ], !dbg !329
  %out65 = load ptr, ptr %out, align 8, !dbg !330
  %v.i6466 = ptrtoint ptr %out65 to i64, !dbg !330
  %ret.ptr = inttoptr i64 %v.i6466 to ptr, !dbg !330
  ret ptr %ret.ptr, !dbg !330

while.cond42:                                     ; preds = %while.body43, %then36
  %j45 = load i64, ptr %j, align 8, !dbg !328
  %result46 = load ptr, ptr %result, align 8, !dbg !328
  %v.i6447 = ptrtoint ptr %result46 to i64, !dbg !328
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !328
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 3, !dbg !328
  %errors50 = load i64, ptr %field49, align 8, !dbg !328
  %call51 = call i64 @List.len(i64 %errors50), !dbg !328
  %lt52 = icmp slt i64 %j45, %call51, !dbg !328
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !328
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !328
  br i1 %cond54, label %while.body43, label %while.end44, !dbg !328

while.body43:                                     ; preds = %while.cond42
  %out55 = load ptr, ptr %out, align 8, !dbg !331
  %concat56 = call ptr @__vela_string_concat(ptr %out55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !331
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !331
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !331
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !331
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !331
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !331
  store i64 %concat.i6461, ptr %out, align 8, !dbg !331
  %j62 = load i64, ptr %j, align 8, !dbg !329
  %add63 = add i64 %j62, 1, !dbg !329
  store i64 %add63, ptr %j, align 8, !dbg !329
  br label %while.cond42, !dbg !329

while.end44:                                      ; preds = %while.cond42
  br label %merge38, !dbg !329
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/resolve.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 7, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 8, type: !7)
!9 = !DILocalVariable(name: "ok", scope: !2, file: !1, line: 10, type: !7)
!10 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 11, type: !7)
!11 = !DILocation(line: 5, column: 28, scope: !2)
!12 = !DILocation(line: 6, column: 40, scope: !2)
!13 = !DILocation(line: 7, column: 5, scope: !2)
!14 = !DILocation(line: 7, scope: !2)
!15 = !DILocation(line: 8, column: 5, scope: !2)
!16 = !DILocation(line: 8, scope: !2)
!17 = !DILocation(line: 9, column: 5, scope: !2)
!18 = !DILocation(line: 10, column: 9, scope: !2)
!19 = !DILocation(line: 10, scope: !2)
!20 = !DILocation(line: 11, column: 9, scope: !2)
!21 = !DILocation(line: 11, scope: !2)
!22 = !DILocation(line: 12, column: 9, scope: !2)
!23 = !DILocation(line: 19, column: 5, scope: !2)
!24 = !DILocation(line: 14, column: 15, scope: !2)
!25 = !DILocation(line: 13, column: 50, scope: !2)
!26 = !DILocation(line: 16, column: 17, scope: !2)
!27 = !DILocation(line: 17, column: 11, scope: !2)
!28 = distinct !DISubprogram(name: "create_dep_graph", linkageName: "create_dep_graph", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 61, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "create_resolution_result", linkageName: "create_resolution_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 72, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "add_requirement", linkageName: "add_requirement", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = distinct !DISubprogram(name: "add_available", linkageName: "add_available", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = distinct !DISubprogram(name: "parse_ver", linkageName: "parse_ver", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37, !38}
!36 = !DILocalVariable(name: "parts", scope: !34, file: !1, line: 87, type: !7)
!37 = !DILocalVariable(name: "cur", scope: !34, file: !1, line: 88, type: !7)
!38 = !DILocalVariable(name: "ch", scope: !34, file: !1, line: 90, type: !7)
!39 = !DILocation(line: 87, column: 5, scope: !34)
!40 = !DILocation(line: 87, scope: !34)
!41 = !DILocation(line: 88, column: 5, scope: !34)
!42 = !DILocation(line: 88, scope: !34)
!43 = !DILocation(line: 89, column: 5, scope: !34)
!44 = !DILocation(line: 90, column: 9, scope: !34)
!45 = !DILocation(line: 90, scope: !34)
!46 = !DILocation(line: 93, column: 41, scope: !34)
!47 = !DILocation(line: 96, column: 5, scope: !34)
!48 = !DILocation(line: 92, column: 27, scope: !34)
!49 = distinct !DISubprogram(name: "compare_ver_str", linkageName: "compare_ver_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54, !55}
!51 = !DILocalVariable(name: "pa", scope: !49, file: !1, line: 99, type: !7)
!52 = !DILocalVariable(name: "pb", scope: !49, file: !1, line: 100, type: !7)
!53 = !DILocalVariable(name: "i", scope: !49, file: !1, line: 101, type: !7)
!54 = !DILocalVariable(name: "va", scope: !49, file: !1, line: 103, type: !7)
!55 = !DILocalVariable(name: "vb", scope: !49, file: !1, line: 104, type: !7)
!56 = !DILocation(line: 99, column: 5, scope: !49)
!57 = !DILocation(line: 99, scope: !49)
!58 = !DILocation(line: 100, column: 5, scope: !49)
!59 = !DILocation(line: 100, scope: !49)
!60 = !DILocation(line: 101, column: 5, scope: !49)
!61 = !DILocation(line: 101, scope: !49)
!62 = !DILocation(line: 102, column: 5, scope: !49)
!63 = !DILocation(line: 103, column: 9, scope: !49)
!64 = !DILocation(line: 109, column: 5, scope: !49)
!65 = !DILocation(line: 103, scope: !49)
!66 = !DILocation(line: 104, column: 9, scope: !49)
!67 = !DILocation(line: 104, scope: !49)
!68 = !DILocation(line: 105, column: 22, scope: !49)
!69 = !DILocation(line: 106, column: 22, scope: !49)
!70 = !DILocation(line: 107, column: 11, scope: !49)
!71 = distinct !DISubprogram(name: "satisfies_caret", linkageName: "satisfies_caret", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74}
!73 = !DILocalVariable(name: "vp", scope: !71, file: !1, line: 113, type: !7)
!74 = !DILocalVariable(name: "tp", scope: !71, file: !1, line: 114, type: !7)
!75 = !DILocation(line: 113, column: 5, scope: !71)
!76 = !DILocation(line: 113, scope: !71)
!77 = !DILocation(line: 114, column: 5, scope: !71)
!78 = !DILocation(line: 114, scope: !71)
!79 = !DILocation(line: 115, column: 23, scope: !71)
!80 = !DILocation(line: 116, column: 23, scope: !71)
!81 = !DILocation(line: 117, column: 43, scope: !71)
!82 = !DILocation(line: 118, column: 20, scope: !71)
!83 = !DILocation(line: 119, column: 20, scope: !71)
!84 = !DILocation(line: 120, column: 20, scope: !71)
!85 = !DILocation(line: 121, column: 20, scope: !71)
!86 = !DILocation(line: 122, column: 5, scope: !71)
!87 = distinct !DISubprogram(name: "satisfies_tilde", linkageName: "satisfies_tilde", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90}
!89 = !DILocalVariable(name: "vp", scope: !87, file: !1, line: 126, type: !7)
!90 = !DILocalVariable(name: "tp", scope: !87, file: !1, line: 127, type: !7)
!91 = !DILocation(line: 126, column: 5, scope: !87)
!92 = !DILocation(line: 126, scope: !87)
!93 = !DILocation(line: 127, column: 5, scope: !87)
!94 = !DILocation(line: 127, scope: !87)
!95 = !DILocation(line: 128, column: 23, scope: !87)
!96 = !DILocation(line: 129, column: 23, scope: !87)
!97 = !DILocation(line: 130, column: 43, scope: !87)
!98 = !DILocation(line: 131, column: 25, scope: !87)
!99 = !DILocation(line: 132, column: 5, scope: !87)
!100 = distinct !DISubprogram(name: "satisfies_req", linkageName: "satisfies_req", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102}
!102 = !DILocalVariable(name: "first", scope: !100, file: !1, line: 136, type: !7)
!103 = !DILocation(line: 135, column: 25, scope: !100)
!104 = !DILocation(line: 136, column: 5, scope: !100)
!105 = !DILocation(line: 136, scope: !100)
!106 = !DILocation(line: 139, column: 9, scope: !100)
!107 = !DILocation(line: 138, column: 28, scope: !100)
!108 = !DILocation(line: 143, column: 9, scope: !100)
!109 = !DILocation(line: 142, column: 28, scope: !100)
!110 = !DILocation(line: 149, column: 9, scope: !100)
!111 = !DILocation(line: 147, column: 31, scope: !100)
!112 = !DILocation(line: 155, column: 9, scope: !100)
!113 = !DILocation(line: 153, column: 31, scope: !100)
!114 = !DILocation(line: 157, column: 22, scope: !100)
!115 = !DILocation(line: 158, column: 5, scope: !100)
!116 = distinct !DISubprogram(name: "collect_available", linkageName: "collect_available", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118, !119}
!118 = !DILocalVariable(name: "result", scope: !116, file: !1, line: 161, type: !7)
!119 = !DILocalVariable(name: "i", scope: !116, file: !1, line: 162, type: !7)
!120 = !DILocation(line: 161, column: 5, scope: !116)
!121 = !DILocation(line: 161, scope: !116)
!122 = !DILocation(line: 162, column: 5, scope: !116)
!123 = !DILocation(line: 162, scope: !116)
!124 = !DILocation(line: 163, column: 5, scope: !116)
!125 = !DILocation(line: 167, column: 5, scope: !116)
!126 = !DILocation(line: 165, column: 11, scope: !116)
!127 = distinct !DISubprogram(name: "collect_reqs", linkageName: "collect_reqs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130}
!129 = !DILocalVariable(name: "result", scope: !127, file: !1, line: 170, type: !7)
!130 = !DILocalVariable(name: "i", scope: !127, file: !1, line: 171, type: !7)
!131 = !DILocation(line: 170, column: 5, scope: !127)
!132 = !DILocation(line: 170, scope: !127)
!133 = !DILocation(line: 171, column: 5, scope: !127)
!134 = !DILocation(line: 171, scope: !127)
!135 = !DILocation(line: 172, column: 5, scope: !127)
!136 = !DILocation(line: 176, column: 5, scope: !127)
!137 = !DILocation(line: 174, column: 11, scope: !127)
!138 = distinct !DISubprogram(name: "unique_packages", linkageName: "unique_packages", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141, !142, !143, !144}
!140 = !DILocalVariable(name: "result", scope: !138, file: !1, line: 179, type: !7)
!141 = !DILocalVariable(name: "i", scope: !138, file: !1, line: 180, type: !7)
!142 = !DILocalVariable(name: "name", scope: !138, file: !1, line: 182, type: !7)
!143 = !DILocalVariable(name: "found", scope: !138, file: !1, line: 183, type: !7)
!144 = !DILocalVariable(name: "j", scope: !138, file: !1, line: 184, type: !7)
!145 = !DILocation(line: 179, column: 5, scope: !138)
!146 = !DILocation(line: 179, scope: !138)
!147 = !DILocation(line: 180, column: 5, scope: !138)
!148 = !DILocation(line: 180, scope: !138)
!149 = !DILocation(line: 181, column: 5, scope: !138)
!150 = !DILocation(line: 182, column: 9, scope: !138)
!151 = !DILocation(line: 182, scope: !138)
!152 = !DILocation(line: 183, column: 9, scope: !138)
!153 = !DILocation(line: 183, scope: !138)
!154 = !DILocation(line: 184, column: 9, scope: !138)
!155 = !DILocation(line: 184, scope: !138)
!156 = !DILocation(line: 185, column: 9, scope: !138)
!157 = !DILocation(line: 192, column: 5, scope: !138)
!158 = !DILocation(line: 187, column: 15, scope: !138)
!159 = !DILocation(line: 186, column: 42, scope: !138)
!160 = !DILocation(line: 190, column: 11, scope: !138)
!161 = distinct !DISubprogram(name: "find_minimum_satisfying", linkageName: "find_minimum_satisfying", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164, !165, !166, !167, !168}
!163 = !DILocalVariable(name: "best", scope: !161, file: !1, line: 195, type: !7)
!164 = !DILocalVariable(name: "i", scope: !161, file: !1, line: 196, type: !7)
!165 = !DILocalVariable(name: "ver", scope: !161, file: !1, line: 198, type: !7)
!166 = !DILocalVariable(name: "ok", scope: !161, file: !1, line: 199, type: !7)
!167 = !DILocalVariable(name: "j", scope: !161, file: !1, line: 200, type: !7)
!168 = !DILocalVariable(name: "req", scope: !161, file: !1, line: 202, type: !7)
!169 = !DILocation(line: 195, column: 5, scope: !161)
!170 = !DILocation(line: 195, scope: !161)
!171 = !DILocation(line: 196, column: 5, scope: !161)
!172 = !DILocation(line: 196, scope: !161)
!173 = !DILocation(line: 197, column: 5, scope: !161)
!174 = !DILocation(line: 198, column: 9, scope: !161)
!175 = !DILocation(line: 198, scope: !161)
!176 = !DILocation(line: 199, column: 9, scope: !161)
!177 = !DILocation(line: 199, scope: !161)
!178 = !DILocation(line: 200, column: 9, scope: !161)
!179 = !DILocation(line: 200, scope: !161)
!180 = !DILocation(line: 201, column: 9, scope: !161)
!181 = !DILocation(line: 214, column: 5, scope: !161)
!182 = !DILocation(line: 202, column: 13, scope: !161)
!183 = !DILocation(line: 202, scope: !161)
!184 = !DILocation(line: 206, column: 15, scope: !161)
!185 = !DILocation(line: 203, column: 76, scope: !161)
!186 = !DILocation(line: 204, column: 94, scope: !161)
!187 = !DILocation(line: 205, column: 95, scope: !161)
!188 = !DILocation(line: 210, column: 61, scope: !161)
!189 = !DILocation(line: 212, column: 11, scope: !161)
!190 = !DILocation(line: 209, column: 34, scope: !161)
!191 = distinct !DISubprogram(name: "apply_strictly", linkageName: "apply_strictly", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !192)
!192 = !{!193}
!193 = !DILocalVariable(name: "i", scope: !191, file: !1, line: 217, type: !7)
!194 = !DILocation(line: 217, column: 5, scope: !191)
!195 = !DILocation(line: 217, scope: !191)
!196 = !DILocation(line: 218, column: 5, scope: !191)
!197 = !DILocation(line: 224, column: 5, scope: !191)
!198 = !DILocation(line: 220, column: 73, scope: !191)
!199 = !DILocation(line: 222, column: 11, scope: !191)
!200 = distinct !DISubprogram(name: "apply_rejects", linkageName: "apply_rejects", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202}
!202 = !DILocalVariable(name: "i", scope: !200, file: !1, line: 227, type: !7)
!203 = !DILocation(line: 227, column: 5, scope: !200)
!204 = !DILocation(line: 227, scope: !200)
!205 = !DILocation(line: 228, column: 5, scope: !200)
!206 = !DILocation(line: 232, column: 5, scope: !200)
!207 = !DILocation(line: 229, column: 36, scope: !200)
!208 = !DILocation(line: 230, column: 11, scope: !200)
!209 = distinct !DISubprogram(name: "apply_prefer", linkageName: "apply_prefer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211}
!211 = !DILocalVariable(name: "i", scope: !209, file: !1, line: 235, type: !7)
!212 = !DILocation(line: 235, column: 5, scope: !209)
!213 = !DILocation(line: 235, scope: !209)
!214 = !DILocation(line: 236, column: 5, scope: !209)
!215 = !DILocation(line: 242, column: 5, scope: !209)
!216 = !DILocation(line: 238, column: 70, scope: !209)
!217 = !DILocation(line: 240, column: 11, scope: !209)
!218 = distinct !DISubprogram(name: "detect_conflicts", linkageName: "detect_conflicts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223, !224, !225, !226}
!220 = !DILocalVariable(name: "conflicts", scope: !218, file: !1, line: 245, type: !7)
!221 = !DILocalVariable(name: "i", scope: !218, file: !1, line: 246, type: !7)
!222 = !DILocalVariable(name: "j", scope: !218, file: !1, line: 248, type: !7)
!223 = !DILocalVariable(name: "ri", scope: !218, file: !1, line: 252, type: !7)
!224 = !DILocalVariable(name: "rj", scope: !218, file: !1, line: 253, type: !7)
!225 = !DILocalVariable(name: "pi", scope: !218, file: !1, line: 255, type: !7)
!226 = !DILocalVariable(name: "pj", scope: !218, file: !1, line: 256, type: !7)
!227 = !DILocation(line: 245, column: 5, scope: !218)
!228 = !DILocation(line: 245, scope: !218)
!229 = !DILocation(line: 246, column: 5, scope: !218)
!230 = !DILocation(line: 246, scope: !218)
!231 = !DILocation(line: 247, column: 5, scope: !218)
!232 = !DILocation(line: 248, column: 9, scope: !218)
!233 = !DILocation(line: 248, scope: !218)
!234 = !DILocation(line: 249, column: 9, scope: !218)
!235 = !DILocation(line: 267, column: 5, scope: !218)
!236 = !DILocation(line: 265, column: 11, scope: !218)
!237 = !DILocation(line: 256, column: 25, scope: !218)
!238 = !DILocation(line: 263, column: 15, scope: !218)
!239 = !DILocation(line: 252, column: 21, scope: !218)
!240 = !DILocation(line: 252, scope: !218)
!241 = !DILocation(line: 253, column: 21, scope: !218)
!242 = !DILocation(line: 253, scope: !218)
!243 = !DILocation(line: 255, column: 25, scope: !218)
!244 = !DILocation(line: 255, scope: !218)
!245 = !DILocation(line: 256, scope: !218)
!246 = distinct !DISubprogram(name: "resolve_all", linkageName: "resolve_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248, !249, !250, !251, !252, !253, !254, !255, !256}
!248 = !DILocalVariable(name: "result", scope: !246, file: !1, line: 270, type: !7)
!249 = !DILocalVariable(name: "pkgs", scope: !246, file: !1, line: 271, type: !7)
!250 = !DILocalVariable(name: "i", scope: !246, file: !1, line: 272, type: !7)
!251 = !DILocalVariable(name: "pkg", scope: !246, file: !1, line: 274, type: !7)
!252 = !DILocalVariable(name: "reqs", scope: !246, file: !1, line: 276, type: !7)
!253 = !DILocalVariable(name: "avail", scope: !246, file: !1, line: 277, type: !7)
!254 = !DILocalVariable(name: "conflicts", scope: !246, file: !1, line: 283, type: !7)
!255 = !DILocalVariable(name: "ci", scope: !246, file: !1, line: 286, type: !7)
!256 = !DILocalVariable(name: "selected", scope: !246, file: !1, line: 298, type: !7)
!257 = !DILocation(line: 270, column: 5, scope: !246)
!258 = !DILocation(line: 270, scope: !246)
!259 = !DILocation(line: 271, column: 5, scope: !246)
!260 = !DILocation(line: 271, scope: !246)
!261 = !DILocation(line: 272, column: 5, scope: !246)
!262 = !DILocation(line: 272, scope: !246)
!263 = !DILocation(line: 273, column: 5, scope: !246)
!264 = !DILocation(line: 274, column: 9, scope: !246)
!265 = !DILocation(line: 274, scope: !246)
!266 = !DILocation(line: 275, column: 11, scope: !246)
!267 = !DILocation(line: 276, column: 9, scope: !246)
!268 = !DILocation(line: 276, scope: !246)
!269 = !DILocation(line: 277, column: 9, scope: !246)
!270 = !DILocation(line: 277, scope: !246)
!271 = !DILocation(line: 307, column: 5, scope: !246)
!272 = !DILocation(line: 280, column: 28, scope: !246)
!273 = !DILocation(line: 281, column: 13, scope: !246)
!274 = !DILocation(line: 283, column: 9, scope: !246)
!275 = !DILocation(line: 283, scope: !246)
!276 = !DILocation(line: 292, column: 17, scope: !246)
!277 = !DILocation(line: 298, column: 9, scope: !246)
!278 = !DILocation(line: 298, scope: !246)
!279 = !DILocation(line: 286, column: 17, scope: !246)
!280 = !DILocation(line: 286, scope: !246)
!281 = !DILocation(line: 287, column: 17, scope: !246)
!282 = !DILocation(line: 289, column: 24, scope: !246)
!283 = !DILocation(line: 291, column: 32, scope: !246)
!284 = !DILocation(line: 301, column: 28, scope: !246)
!285 = !DILocation(line: 302, column: 13, scope: !246)
!286 = !DILocation(line: 304, column: 18, scope: !246)
!287 = distinct !DISubprogram(name: "validate_resolution", linkageName: "validate_resolution", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289, !290, !291, !292}
!289 = !DILocalVariable(name: "i", scope: !287, file: !1, line: 310, type: !7)
!290 = !DILocalVariable(name: "dep", scope: !287, file: !1, line: 312, type: !7)
!291 = !DILocalVariable(name: "reqs", scope: !287, file: !1, line: 313, type: !7)
!292 = !DILocalVariable(name: "j", scope: !287, file: !1, line: 314, type: !7)
!293 = !DILocation(line: 310, column: 5, scope: !287)
!294 = !DILocation(line: 310, scope: !287)
!295 = !DILocation(line: 311, column: 5, scope: !287)
!296 = !DILocation(line: 312, column: 9, scope: !287)
!297 = !DILocation(line: 312, scope: !287)
!298 = !DILocation(line: 313, column: 9, scope: !287)
!299 = !DILocation(line: 313, scope: !287)
!300 = !DILocation(line: 314, column: 9, scope: !287)
!301 = !DILocation(line: 314, scope: !287)
!302 = !DILocation(line: 315, column: 9, scope: !287)
!303 = !DILocation(line: 328, column: 5, scope: !287)
!304 = !DILocation(line: 326, column: 11, scope: !287)
!305 = !DILocation(line: 318, column: 21, scope: !287)
!306 = !DILocation(line: 322, column: 57, scope: !287)
!307 = !DILocation(line: 324, column: 15, scope: !287)
!308 = distinct !DISubprogram(name: "format_resolution_report", linkageName: "format_resolution_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !309)
!309 = !{!310, !311, !312, !313}
!310 = !DILocalVariable(name: "out", scope: !308, file: !1, line: 331, type: !7)
!311 = !DILocalVariable(name: "i", scope: !308, file: !1, line: 333, type: !7)
!312 = !DILocalVariable(name: "d", scope: !308, file: !1, line: 335, type: !7)
!313 = !DILocalVariable(name: "j", scope: !308, file: !1, line: 341, type: !7)
!314 = !DILocation(line: 331, column: 5, scope: !308)
!315 = !DILocation(line: 331, scope: !308)
!316 = !DILocation(line: 332, column: 29, scope: !308)
!317 = !DILocation(line: 332, column: 69, scope: !308)
!318 = !DILocation(line: 333, column: 5, scope: !308)
!319 = !DILocation(line: 333, scope: !308)
!320 = !DILocation(line: 334, column: 5, scope: !308)
!321 = !DILocation(line: 335, column: 9, scope: !308)
!322 = !DILocation(line: 335, scope: !308)
!323 = !DILocation(line: 336, column: 13, scope: !308)
!324 = !DILocation(line: 337, column: 11, scope: !308)
!325 = !DILocation(line: 340, column: 13, scope: !308)
!326 = !DILocation(line: 341, column: 9, scope: !308)
!327 = !DILocation(line: 341, scope: !308)
!328 = !DILocation(line: 342, column: 9, scope: !308)
!329 = !DILocation(line: 344, column: 15, scope: !308)
!330 = !DILocation(line: 347, column: 5, scope: !308)
!331 = !DILocation(line: 343, column: 17, scope: !308)
