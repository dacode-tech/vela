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
@.vstr.8 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c": major-version split applied\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"no version satisfies constraints for \00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" fails \00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.15 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" is rejected\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"Resolution Report:\0A\00" }>
@.vstr.18 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"Status: success\0A\00" }>
@.vstr.19 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Status: failed\0A\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Errors:\0A\00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"  - \00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

declare i64 @println(i64)

define internal i64 @str_has(i64 %0, i64 %1) !dbg !2 {
entry:
  %haystack = alloca i64, align 8
  store i64 %0, ptr %haystack, align 8
  %needle = alloca i64, align 8
  store i64 %1, ptr %needle, align 8
  %needle1 = load i64, ptr %needle, align 8, !tbaa !11
  %call = call i64 @len(i64 %needle1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 1, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !15, !tbaa !11
  %call3 = call i64 @len(i64 %haystack2), !dbg !15
  %needle4 = load i64, ptr %needle, align 8, !dbg !15, !tbaa !11
  %call5 = call i64 @len(i64 %needle4), !dbg !15
  %lt = icmp slt i64 %call3, %call5, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond6, label %then7, label %else8, !dbg !15

then7:                                            ; preds = %merge
  ret i64 0, !dbg !16

else8:                                            ; preds = %merge
  br label %merge9, !dbg !16

merge9:                                           ; preds = %else8
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !17, !tbaa !11
  %call11 = call i64 @len(i64 %haystack10), !dbg !17
  %needle12 = load i64, ptr %needle, align 8, !dbg !17, !tbaa !11
  %call13 = call i64 @len(i64 %needle12), !dbg !17
  %sub = sub i64 %call11, %call13, !dbg !17
  %add = add i64 %sub, 1, !dbg !17
  %limit = alloca i64, align 8, !dbg !17
  store i64 %add, ptr %limit, align 8, !dbg !17
    #dbg_declare(ptr %limit, !6, !DIExpression(), !18)
  %i = alloca i64, align 8, !dbg !19
  store i64 0, ptr %i, align 8, !dbg !19, !tbaa !11
    #dbg_declare(ptr %i, !8, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge44, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %lt15 = icmp slt i64 %i14, %add, !dbg !21
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !21
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !21
  br i1 %cond17, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %ok = alloca i64, align 8, !dbg !22
  store i64 1, ptr %ok, align 8, !dbg !22, !tbaa !11
    #dbg_declare(ptr %ok, !9, !DIExpression(), !23)
  %j = alloca i64, align 8, !dbg !24
  store i64 0, ptr %j, align 8, !dbg !24, !tbaa !11
    #dbg_declare(ptr %j, !10, !DIExpression(), !25)
  br label %while.cond18, !dbg !26

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !27

while.cond18:                                     ; preds = %merge37, %while.body
  %j21 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %needle22 = load i64, ptr %needle, align 8, !dbg !26, !tbaa !11
  %call23 = call i64 @len(i64 %needle22), !dbg !26
  %lt24 = icmp slt i64 %j21, %call23, !dbg !26
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !26
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !26
  br i1 %cond26, label %while.body19, label %while.end20, !dbg !26

while.body19:                                     ; preds = %while.cond18
  %haystack27 = load i64, ptr %haystack, align 8, !dbg !26, !tbaa !11
  %i28 = load i64, ptr %i, align 8, !dbg !26, !tbaa !11
  %j29 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %add30 = add i64 %i28, %j29, !dbg !26
  %chr = call i64 @byte_at(i64 %haystack27, i64 %add30), !dbg !26
  %needle31 = load i64, ptr %needle, align 8, !dbg !26, !tbaa !11
  %j32 = load i64, ptr %j, align 8, !dbg !26, !tbaa !11
  %chr33 = call i64 @byte_at(i64 %needle31, i64 %j32), !dbg !26
  %ne = icmp ne i64 %chr, %chr33, !dbg !26
  %ne.i64 = zext i1 %ne to i64, !dbg !26
  %cond34 = trunc i64 %ne.i64 to i1, !dbg !26
  br i1 %cond34, label %then35, label %else36, !dbg !26

while.end20:                                      ; preds = %while.cond18
  %ok40 = load i64, ptr %ok, align 8, !dbg !28, !tbaa !11
  %cond41 = trunc i64 %ok40 to i1, !dbg !28
  br i1 %cond41, label %then42, label %else43, !dbg !28

then35:                                           ; preds = %while.body19
  store i64 0, ptr %ok, align 8, !dbg !29, !tbaa !11
  br label %merge37, !dbg !29

else36:                                           ; preds = %while.body19
  br label %merge37, !dbg !29

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ 0, %then35 ], [ 0, %else36 ], !dbg !29
  %j38 = load i64, ptr %j, align 8, !dbg !28, !tbaa !11
  %add39 = add i64 %j38, 1, !dbg !28
  store i64 %add39, ptr %j, align 8, !dbg !28, !tbaa !11
  br label %while.cond18, !dbg !28

then42:                                           ; preds = %while.end20
  ret i64 1, !dbg !30

else43:                                           ; preds = %while.end20
  br label %merge44, !dbg !30

merge44:                                          ; preds = %else43
  %i45 = load i64, ptr %i, align 8, !dbg !31, !tbaa !11
  %add46 = add i64 %i45, 1, !dbg !31
  store i64 %add46, ptr %i, align 8, !dbg !31, !tbaa !11
  br label %while.cond, !dbg !31
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @ReqKind.Require() {
entry:
  ret i64 0, !dbg !27
}

define i64 @ReqKind.Prefer() {
entry:
  ret i64 1, !dbg !27
}

define i64 @ReqKind.Strictly() {
entry:
  ret i64 2, !dbg !27
}

define i64 @ReqKind.Reject() {
entry:
  ret i64 3, !dbg !27
}

define i64 @ConflictPolicy.PolicyError() {
entry:
  ret i64 0, !dbg !27
}

define i64 @ConflictPolicy.PolicyHighest() {
entry:
  ret i64 1, !dbg !27
}

define i64 @ConflictPolicy.PolicySplit() {
entry:
  ret i64 2, !dbg !27
}

define i64 @DepRequirement.__field_get_package_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %package_name, !dbg !27
}

define i64 @DepRequirement.__field_set_package_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepRequirement.__field_get_version_req(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  %version_req = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %version_req, !dbg !27
}

define i64 @DepRequirement.__field_set_version_req(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepRequirement.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  %kind = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %kind, !dbg !27
}

define i64 @DepRequirement.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepRequirement.__field_get_source_package(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  %source_package = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %source_package, !dbg !27
}

define i64 @DepRequirement.__field_set_source_package(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolvedDep.__field_get_package_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %package_name, !dbg !27
}

define i64 @ResolvedDep.__field_set_package_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolvedDep.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  %version = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %version, !dbg !27
}

define i64 @ResolvedDep.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolvedDep.__field_get_source(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  %source = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %source, !dbg !27
}

define i64 @ResolvedDep.__field_set_source(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolvedDep.__field_get_checksum(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  %checksum = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %checksum, !dbg !27
}

define i64 @ResolvedDep.__field_set_checksum(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolvedDep.__field_get_is_split(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !27
  %is_split = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %is_split, !dbg !27
}

define i64 @ResolvedDep.__field_set_is_split(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepGraph.__field_get_requirements(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %requirements = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %requirements, !dbg !27
}

define i64 @DepGraph.__field_set_requirements(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepGraph.__field_get_available_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  %available_versions = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %available_versions, !dbg !27
}

define i64 @DepGraph.__field_set_available_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepGraph.__field_get_available_packages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  %available_packages = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %available_packages, !dbg !27
}

define i64 @DepGraph.__field_set_available_packages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepGraph.__field_get_resolved(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  %resolved = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %resolved, !dbg !27
}

define i64 @DepGraph.__field_set_resolved(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepGraph.__field_get_conflict_policy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !27
  %conflict_policy = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %conflict_policy, !dbg !27
}

define i64 @DepGraph.__field_set_conflict_policy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepGraph.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !27
  %errors = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %errors, !dbg !27
}

define i64 @DepGraph.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @DepGraph.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !27
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %warnings, !dbg !27
}

define i64 @DepGraph.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolutionResult.__field_get_success(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %success = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %success, !dbg !27
}

define i64 @ResolutionResult.__field_set_success(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolutionResult.__field_get_resolved(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  %resolved = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %resolved, !dbg !27
}

define i64 @ResolutionResult.__field_set_resolved(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolutionResult.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %warnings, !dbg !27
}

define i64 @ResolutionResult.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @ResolutionResult.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  %errors = load i64, ptr %f.ptr, align 8, !dbg !27
  ret i64 %errors, !dbg !27
}

define i64 @ResolutionResult.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !27
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  store i64 %1, ptr %f.ptr, align 8, !dbg !27
  ret i64 0, !dbg !27
}

define i64 @create_dep_graph() !dbg !32 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %call = call i64 @List.new(), !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 %call, ptr %field, align 8, !dbg !33
  %call1 = call i64 @List.new(), !dbg !33
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !33
  store i64 %call1, ptr %field2, align 8, !dbg !33
  %call3 = call i64 @List.new(), !dbg !33
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !33
  store i64 %call3, ptr %field4, align 8, !dbg !33
  %call5 = call i64 @List.new(), !dbg !33
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !33
  store i64 %call5, ptr %field6, align 8, !dbg !33
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !33
  store i64 0, ptr %field7, align 8, !dbg !33
  %call8 = call i64 @List.new(), !dbg !33
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !33
  store i64 %call8, ptr %field9, align 8, !dbg !33
  %call10 = call i64 @List.new(), !dbg !33
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !33
  store i64 %call10, ptr %field11, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  ret i64 %struct.i64, !dbg !33
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @create_resolution_result() !dbg !34 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !35
  store i64 1, ptr %field, align 8, !dbg !35
  %call = call i64 @List.new(), !dbg !35
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !35
  store i64 %call, ptr %field1, align 8, !dbg !35
  %call2 = call i64 @List.new(), !dbg !35
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !35
  store i64 %call2, ptr %field3, align 8, !dbg !35
  %call4 = call i64 @List.new(), !dbg !35
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !35
  store i64 %call4, ptr %field5, align 8, !dbg !35
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !35
  ret i64 %struct.i64, !dbg !35
}

define i64 @add_requirement(i64 %0, i64 %1) !dbg !36 {
entry:
  %graph = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %graph, align 8, !dbg !35
  %req = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %req, align 8, !dbg !35
  %graph1 = load i64, ptr %graph, align 8, !dbg !35, !tbaa !11
  %s.ptr = inttoptr i64 %graph1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %requirements = load i64, ptr %field, align 8, !dbg !35
  %req2 = load i64, ptr %req, align 8, !dbg !35, !tbaa !11
  %call = call i64 @List.push(i64 %requirements, i64 %req2), !dbg !35
  ret i64 %call, !dbg !35
}

declare i64 @List.push(i64, i64)

define i64 @add_available(i64 %0, i64 %1, i64 %2) !dbg !37 {
entry:
  %graph = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %graph, align 8, !dbg !35
  %pkg = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %pkg, align 8, !dbg !35
  %ver = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %ver, align 8, !dbg !35
  %graph1 = load i64, ptr %graph, align 8, !dbg !35, !tbaa !11
  %s.ptr = inttoptr i64 %graph1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !35
  %available_packages = load i64, ptr %field, align 8, !dbg !35
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !35, !tbaa !11
  %call = call i64 @List.push(i64 %available_packages, i64 %pkg2), !dbg !35
  %graph3 = load i64, ptr %graph, align 8, !dbg !35, !tbaa !11
  %s.ptr4 = inttoptr i64 %graph3 to ptr, !dbg !35
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !35
  %available_versions = load i64, ptr %field5, align 8, !dbg !35
  %ver6 = load i64, ptr %ver, align 8, !dbg !35, !tbaa !11
  %call7 = call i64 @List.push(i64 %available_versions, i64 %ver6), !dbg !35
  ret i64 %call7, !dbg !35
}

define internal i64 @parse_ver(i64 %0) !dbg !38 {
entry:
  %v = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %v, align 8, !dbg !35
  %parts = alloca i64, align 8, !dbg !43
  %call = call i64 @List.new(), !dbg !43
  store i64 %call, ptr %parts, align 8, !dbg !43, !tbaa !11
    #dbg_declare(ptr %parts, !40, !DIExpression(), !44)
  %cur = alloca i64, align 8, !dbg !45
  store i64 0, ptr %cur, align 8, !dbg !45, !tbaa !11
    #dbg_declare(ptr %cur, !41, !DIExpression(), !46)
  %v1 = load i64, ptr %v, align 8, !dbg !47, !tbaa !11
  %call2 = call i64 @len(i64 %v1), !dbg !47
  %i = alloca i64, align 8, !dbg !47
  store i64 0, ptr %i, align 8, !dbg !47
  br label %for.cond, !dbg !47

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !47
  %cmp = icmp slt i64 %i3, %call2, !dbg !47
  br i1 %cmp, label %for.body, label %for.end, !dbg !47

for.body:                                         ; preds = %for.cond
  %v4 = load i64, ptr %v, align 8, !dbg !48, !tbaa !11
  %i5 = load i64, ptr %i, align 8, !dbg !48, !tbaa !11
  %chr = call i64 @byte_at(i64 %v4, i64 %i5), !dbg !48
  %ch = alloca i64, align 8, !dbg !48
  store i64 %chr, ptr %ch, align 8, !dbg !48
    #dbg_declare(ptr %ch, !42, !DIExpression(), !49)
  %eq = icmp eq i64 %chr, 46, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %i, align 8, !dbg !50
  %i.next = add i64 %i.cur, 1, !dbg !50
  store i64 %i.next, ptr %i, align 8, !dbg !50
  br label %for.cond, !dbg !50

for.end:                                          ; preds = %for.cond
  %parts27 = load i64, ptr %parts, align 8, !dbg !50, !tbaa !11
  %cur28 = load i64, ptr %cur, align 8, !dbg !50, !tbaa !11
  %call29 = call i64 @List.push(i64 %parts27, i64 %cur28), !dbg !50
  %parts30 = load i64, ptr %parts, align 8, !dbg !51, !tbaa !11
  ret i64 %parts30, !dbg !51

then:                                             ; preds = %for.body
  %parts6 = load i64, ptr %parts, align 8, !dbg !48, !tbaa !11
  %cur7 = load i64, ptr %cur, align 8, !dbg !48, !tbaa !11
  %call8 = call i64 @List.push(i64 %parts6, i64 %cur7), !dbg !48
  br label %merge, !dbg !48

else:                                             ; preds = %for.body
  br label %merge, !dbg !48

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ 0, %else ], !dbg !48
  %eq9 = icmp eq i64 %chr, 46, !dbg !48
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !48
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !48
  br i1 %cond11, label %then12, label %else13, !dbg !48

then12:                                           ; preds = %merge
  store i64 0, ptr %cur, align 8, !dbg !52, !tbaa !11
  br label %merge14, !dbg !52

else13:                                           ; preds = %merge
  br label %merge14, !dbg !52

merge14:                                          ; preds = %else13, %then12
  %ifval15 = phi i64 [ 0, %then12 ], [ 0, %else13 ], !dbg !52
  %ge = icmp sge i64 %chr, 48, !dbg !52
  %ge.i64 = zext i1 %ge to i64, !dbg !52
  %cond16 = trunc i64 %ge.i64 to i1, !dbg !52
  br i1 %cond16, label %then17, label %else18, !dbg !52

then17:                                           ; preds = %merge14
  %le = icmp sle i64 %chr, 57, !dbg !52
  %le.i64 = zext i1 %le to i64, !dbg !52
  %cond20 = trunc i64 %le.i64 to i1, !dbg !52
  br i1 %cond20, label %then21, label %else22, !dbg !52

else18:                                           ; preds = %merge14
  br label %merge19, !dbg !50

merge19:                                          ; preds = %else18, %merge23
  %ifval26 = phi i64 [ %ifval25, %merge23 ], [ 0, %else18 ], !dbg !50
  br label %for.inc, !dbg !50

then21:                                           ; preds = %then17
  %cur24 = load i64, ptr %cur, align 8, !dbg !50, !tbaa !11
  %mul = mul i64 %cur24, 10, !dbg !50
  %sub = sub i64 %chr, 48, !dbg !50
  %add = add i64 %mul, %sub, !dbg !50
  store i64 %add, ptr %cur, align 8, !dbg !50, !tbaa !11
  br label %merge23, !dbg !50

else22:                                           ; preds = %then17
  br label %merge23, !dbg !50

merge23:                                          ; preds = %else22, %then21
  %ifval25 = phi i64 [ %add, %then21 ], [ 0, %else22 ], !dbg !50
  br label %merge19, !dbg !50
}

define i64 @compare_ver_str(i64 %0, i64 %1) !dbg !53 {
entry:
  %a = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %a, align 8, !dbg !51
  %b = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %b, align 8, !dbg !51
  %a1 = load i64, ptr %a, align 8, !dbg !60, !tbaa !11
  %call = call i64 @parse_ver(i64 %a1), !dbg !60
  %pa = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %pa, align 8, !dbg !60
    #dbg_declare(ptr %pa, !55, !DIExpression(), !61)
  %b2 = load i64, ptr %b, align 8, !dbg !62, !tbaa !11
  %call3 = call i64 @parse_ver(i64 %b2), !dbg !62
  %pb = alloca i64, align 8, !dbg !62
  store i64 %call3, ptr %pb, align 8, !dbg !62
    #dbg_declare(ptr %pb, !56, !DIExpression(), !63)
  %i = alloca i64, align 8, !dbg !64
  store i64 0, ptr %i, align 8, !dbg !64, !tbaa !11
    #dbg_declare(ptr %i, !57, !DIExpression(), !65)
  br label %while.cond, !dbg !66

while.cond:                                       ; preds = %merge31, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !66, !tbaa !11
  %lt = icmp slt i64 %i4, 3, !dbg !66
  %lt.i64 = zext i1 %lt to i64, !dbg !66
  %cond = trunc i64 %lt.i64 to i1, !dbg !66
  br i1 %cond, label %while.body, label %while.end, !dbg !66

while.body:                                       ; preds = %while.cond
  %i5 = load i64, ptr %i, align 8, !dbg !67, !tbaa !11
  %call6 = call i64 @List.len(i64 %call), !dbg !67
  %lt7 = icmp slt i64 %i5, %call6, !dbg !67
  %lt.i648 = zext i1 %lt7 to i64, !dbg !67
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !67
  br i1 %cond9, label %then, label %else, !dbg !67

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !68

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !67, !tbaa !11
  %idx = call i64 @List.__index(i64 %call, i64 %i10), !dbg !67
  br label %merge, !dbg !67

else:                                             ; preds = %while.body
  br label %merge, !dbg !67

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %idx, %then ], [ 0, %else ], !dbg !67
  %va = alloca i64, align 8, !dbg !67
  store i64 %ifval, ptr %va, align 8, !dbg !67
    #dbg_declare(ptr %va, !58, !DIExpression(), !69)
  %i11 = load i64, ptr %i, align 8, !dbg !70, !tbaa !11
  %call12 = call i64 @List.len(i64 %call3), !dbg !70
  %lt13 = icmp slt i64 %i11, %call12, !dbg !70
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !70
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !70
  br i1 %cond15, label %then16, label %else17, !dbg !70

then16:                                           ; preds = %merge
  %i19 = load i64, ptr %i, align 8, !dbg !70, !tbaa !11
  %idx20 = call i64 @List.__index(i64 %call3, i64 %i19), !dbg !70
  br label %merge18, !dbg !70

else17:                                           ; preds = %merge
  br label %merge18, !dbg !70

merge18:                                          ; preds = %else17, %then16
  %ifval21 = phi i64 [ %idx20, %then16 ], [ 0, %else17 ], !dbg !70
  %vb = alloca i64, align 8, !dbg !70
  store i64 %ifval21, ptr %vb, align 8, !dbg !70
    #dbg_declare(ptr %vb, !59, !DIExpression(), !71)
  %lt22 = icmp slt i64 %ifval, %ifval21, !dbg !70
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !70
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !70
  br i1 %cond24, label %then25, label %else26, !dbg !70

then25:                                           ; preds = %merge18
  ret i64 -1, !dbg !72

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !72

merge27:                                          ; preds = %else26
  %gt = icmp sgt i64 %ifval, %ifval21, !dbg !72
  %gt.i64 = zext i1 %gt to i64, !dbg !72
  %cond28 = trunc i64 %gt.i64 to i1, !dbg !72
  br i1 %cond28, label %then29, label %else30, !dbg !72

then29:                                           ; preds = %merge27
  ret i64 1, !dbg !73

else30:                                           ; preds = %merge27
  br label %merge31, !dbg !73

merge31:                                          ; preds = %else30
  %i32 = load i64, ptr %i, align 8, !dbg !74, !tbaa !11
  %add = add i64 %i32, 1, !dbg !74
  store i64 %add, ptr %i, align 8, !dbg !74, !tbaa !11
  br label %while.cond, !dbg !74
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @satisfies_caret(i64 %0, i64 %1) !dbg !75 {
entry:
  %ver = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %ver, align 8, !dbg !68
  %target = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %target, align 8, !dbg !68
  %ver1 = load i64, ptr %ver, align 8, !dbg !79, !tbaa !11
  %call = call i64 @parse_ver(i64 %ver1), !dbg !79
  %vp = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %vp, align 8, !dbg !79
    #dbg_declare(ptr %vp, !77, !DIExpression(), !80)
  %target2 = load i64, ptr %target, align 8, !dbg !81, !tbaa !11
  %call3 = call i64 @parse_ver(i64 %target2), !dbg !81
  %tp = alloca i64, align 8, !dbg !81
  store i64 %call3, ptr %tp, align 8, !dbg !81
    #dbg_declare(ptr %tp, !78, !DIExpression(), !82)
  %call4 = call i64 @List.len(i64 %call), !dbg !81
  %lt = icmp slt i64 %call4, 3, !dbg !81
  %lt.i64 = zext i1 %lt to i64, !dbg !81
  %cond = trunc i64 %lt.i64 to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i64 0, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %call5 = call i64 @List.len(i64 %call3), !dbg !83
  %lt6 = icmp slt i64 %call5, 3, !dbg !83
  %lt.i647 = zext i1 %lt6 to i64, !dbg !83
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !83
  br i1 %cond8, label %then9, label %else10, !dbg !83

then9:                                            ; preds = %merge
  ret i64 0, !dbg !84

else10:                                           ; preds = %merge
  br label %merge11, !dbg !84

merge11:                                          ; preds = %else10
  %ver12 = load i64, ptr %ver, align 8, !dbg !84, !tbaa !11
  %target13 = load i64, ptr %target, align 8, !dbg !84, !tbaa !11
  %call14 = call i64 @compare_ver_str(i64 %ver12, i64 %target13), !dbg !84
  %lt15 = icmp slt i64 %call14, 0, !dbg !84
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !84
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !84
  br i1 %cond17, label %then18, label %else19, !dbg !84

then18:                                           ; preds = %merge11
  ret i64 0, !dbg !85

else19:                                           ; preds = %merge11
  br label %merge20, !dbg !85

merge20:                                          ; preds = %else19
  %idx = call i64 @List.__index(i64 %call3, i64 0), !dbg !85
  %gt = icmp sgt i64 %idx, 0, !dbg !85
  %gt.i64 = zext i1 %gt to i64, !dbg !85
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !85
  br i1 %cond21, label %then22, label %else23, !dbg !85

then22:                                           ; preds = %merge20
  %idx25 = call i64 @List.__index(i64 %call, i64 0), !dbg !86
  %idx26 = call i64 @List.__index(i64 %call3, i64 0), !dbg !86
  %eq = icmp eq i64 %idx25, %idx26, !dbg !86
  %eq.i64 = zext i1 %eq to i64, !dbg !86
  ret i64 %eq.i64, !dbg !86

else23:                                           ; preds = %merge20
  br label %merge24, !dbg !86

merge24:                                          ; preds = %else23
  %idx27 = call i64 @List.__index(i64 %call, i64 0), !dbg !86
  %gt28 = icmp sgt i64 %idx27, 0, !dbg !86
  %gt.i6429 = zext i1 %gt28 to i64, !dbg !86
  %cond30 = trunc i64 %gt.i6429 to i1, !dbg !86
  br i1 %cond30, label %then31, label %else32, !dbg !86

then31:                                           ; preds = %merge24
  ret i64 0, !dbg !87

else32:                                           ; preds = %merge24
  br label %merge33, !dbg !87

merge33:                                          ; preds = %else32
  %idx34 = call i64 @List.__index(i64 %call3, i64 1), !dbg !87
  %gt35 = icmp sgt i64 %idx34, 0, !dbg !87
  %gt.i6436 = zext i1 %gt35 to i64, !dbg !87
  %cond37 = trunc i64 %gt.i6436 to i1, !dbg !87
  br i1 %cond37, label %then38, label %else39, !dbg !87

then38:                                           ; preds = %merge33
  %idx41 = call i64 @List.__index(i64 %call, i64 1), !dbg !88
  %idx42 = call i64 @List.__index(i64 %call3, i64 1), !dbg !88
  %eq43 = icmp eq i64 %idx41, %idx42, !dbg !88
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !88
  ret i64 %eq.i6444, !dbg !88

else39:                                           ; preds = %merge33
  br label %merge40, !dbg !88

merge40:                                          ; preds = %else39
  %idx45 = call i64 @List.__index(i64 %call, i64 1), !dbg !88
  %gt46 = icmp sgt i64 %idx45, 0, !dbg !88
  %gt.i6447 = zext i1 %gt46 to i64, !dbg !88
  %cond48 = trunc i64 %gt.i6447 to i1, !dbg !88
  br i1 %cond48, label %then49, label %else50, !dbg !88

then49:                                           ; preds = %merge40
  ret i64 0, !dbg !89

else50:                                           ; preds = %merge40
  br label %merge51, !dbg !89

merge51:                                          ; preds = %else50
  %idx52 = call i64 @List.__index(i64 %call, i64 2), !dbg !90
  %idx53 = call i64 @List.__index(i64 %call3, i64 2), !dbg !90
  %eq54 = icmp eq i64 %idx52, %idx53, !dbg !90
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !90
  ret i64 %eq.i6455, !dbg !90
}

define internal i64 @satisfies_tilde(i64 %0, i64 %1) !dbg !91 {
entry:
  %ver = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %ver, align 8, !dbg !90
  %target = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %target, align 8, !dbg !90
  %ver1 = load i64, ptr %ver, align 8, !dbg !95, !tbaa !11
  %call = call i64 @parse_ver(i64 %ver1), !dbg !95
  %vp = alloca i64, align 8, !dbg !95
  store i64 %call, ptr %vp, align 8, !dbg !95
    #dbg_declare(ptr %vp, !93, !DIExpression(), !96)
  %target2 = load i64, ptr %target, align 8, !dbg !97, !tbaa !11
  %call3 = call i64 @parse_ver(i64 %target2), !dbg !97
  %tp = alloca i64, align 8, !dbg !97
  store i64 %call3, ptr %tp, align 8, !dbg !97
    #dbg_declare(ptr %tp, !94, !DIExpression(), !98)
  %call4 = call i64 @List.len(i64 %call), !dbg !97
  %lt = icmp slt i64 %call4, 3, !dbg !97
  %lt.i64 = zext i1 %lt to i64, !dbg !97
  %cond = trunc i64 %lt.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret i64 0, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %call5 = call i64 @List.len(i64 %call3), !dbg !99
  %lt6 = icmp slt i64 %call5, 3, !dbg !99
  %lt.i647 = zext i1 %lt6 to i64, !dbg !99
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !99
  br i1 %cond8, label %then9, label %else10, !dbg !99

then9:                                            ; preds = %merge
  ret i64 0, !dbg !100

else10:                                           ; preds = %merge
  br label %merge11, !dbg !100

merge11:                                          ; preds = %else10
  %ver12 = load i64, ptr %ver, align 8, !dbg !100, !tbaa !11
  %target13 = load i64, ptr %target, align 8, !dbg !100, !tbaa !11
  %call14 = call i64 @compare_ver_str(i64 %ver12, i64 %target13), !dbg !100
  %lt15 = icmp slt i64 %call14, 0, !dbg !100
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !100
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !100
  br i1 %cond17, label %then18, label %else19, !dbg !100

then18:                                           ; preds = %merge11
  ret i64 0, !dbg !101

else19:                                           ; preds = %merge11
  br label %merge20, !dbg !101

merge20:                                          ; preds = %else19
  %idx = call i64 @List.__index(i64 %call, i64 0), !dbg !101
  %idx21 = call i64 @List.__index(i64 %call3, i64 0), !dbg !101
  %ne = icmp ne i64 %idx, %idx21, !dbg !101
  %ne.i64 = zext i1 %ne to i64, !dbg !101
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !101
  br i1 %cond22, label %then23, label %else24, !dbg !101

then23:                                           ; preds = %merge20
  ret i64 0, !dbg !102

else24:                                           ; preds = %merge20
  br label %merge25, !dbg !102

merge25:                                          ; preds = %else24
  %idx26 = call i64 @List.__index(i64 %call, i64 1), !dbg !103
  %idx27 = call i64 @List.__index(i64 %call3, i64 1), !dbg !103
  %eq = icmp eq i64 %idx26, %idx27, !dbg !103
  %eq.i64 = zext i1 %eq to i64, !dbg !103
  ret i64 %eq.i64, !dbg !103
}

define i64 @satisfies_req(i64 %0, i64 %1) !dbg !104 {
entry:
  %ver = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %ver, align 8, !dbg !103
  %req = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %req, align 8, !dbg !103
  %req1 = load i64, ptr %req, align 8, !dbg !103, !tbaa !11
  %call = call i64 @len(i64 %req1), !dbg !103
  %eq = icmp eq i64 %call, 0, !dbg !103
  %eq.i64 = zext i1 %eq to i64, !dbg !103
  %cond = trunc i64 %eq.i64 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

then:                                             ; preds = %entry
  ret i64 1, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %req2 = load i64, ptr %req, align 8, !dbg !108, !tbaa !11
  %chr = call i64 @byte_at(i64 %req2, i64 0), !dbg !108
  %first = alloca i64, align 8, !dbg !108
  store i64 %chr, ptr %first, align 8, !dbg !108
    #dbg_declare(ptr %first, !106, !DIExpression(), !109)
  %eq3 = icmp eq i64 %chr, 94, !dbg !108
  %eq.i644 = zext i1 %eq3 to i64, !dbg !108
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !108
  br i1 %cond5, label %then6, label %else7, !dbg !108

then6:                                            ; preds = %merge
  %req9 = load i64, ptr %req, align 8, !dbg !108, !tbaa !11
  %call10 = call i64 @len(i64 %req9), !dbg !108
  %gt = icmp sgt i64 %call10, 1, !dbg !108
  %gt.i64 = zext i1 %gt to i64, !dbg !108
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !108
  br i1 %cond11, label %then12, label %else13, !dbg !108

else7:                                            ; preds = %merge
  br label %merge8, !dbg !110

merge8:                                           ; preds = %else7
  %eq21 = icmp eq i64 %chr, 126, !dbg !110
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !110
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !110
  br i1 %cond23, label %then24, label %else25, !dbg !110

then12:                                           ; preds = %then6
  %ver15 = load i64, ptr %ver, align 8, !dbg !111, !tbaa !11
  %req16 = load i64, ptr %req, align 8, !dbg !111, !tbaa !11
  %req17 = load i64, ptr %req, align 8, !dbg !111, !tbaa !11
  %call18 = call i64 @len(i64 %req17), !dbg !111
  %call19 = call i64 @slice(i64 %req16, i64 1, i64 %call18), !dbg !111
  %call20 = call i64 @satisfies_caret(i64 %ver15, i64 %call19), !dbg !111
  ret i64 %call20, !dbg !111

else13:                                           ; preds = %then6
  br label %merge14, !dbg !111

merge14:                                          ; preds = %else13
  ret i64 1, !dbg !110

then24:                                           ; preds = %merge8
  %req27 = load i64, ptr %req, align 8, !dbg !110, !tbaa !11
  %call28 = call i64 @len(i64 %req27), !dbg !110
  %gt29 = icmp sgt i64 %call28, 1, !dbg !110
  %gt.i6430 = zext i1 %gt29 to i64, !dbg !110
  %cond31 = trunc i64 %gt.i6430 to i1, !dbg !110
  br i1 %cond31, label %then32, label %else33, !dbg !110

else25:                                           ; preds = %merge8
  br label %merge26, !dbg !112

merge26:                                          ; preds = %else25
  %eq41 = icmp eq i64 %chr, 62, !dbg !112
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !112
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !112
  br i1 %cond43, label %then44, label %else45, !dbg !112

then32:                                           ; preds = %then24
  %ver35 = load i64, ptr %ver, align 8, !dbg !113, !tbaa !11
  %req36 = load i64, ptr %req, align 8, !dbg !113, !tbaa !11
  %req37 = load i64, ptr %req, align 8, !dbg !113, !tbaa !11
  %call38 = call i64 @len(i64 %req37), !dbg !113
  %call39 = call i64 @slice(i64 %req36, i64 1, i64 %call38), !dbg !113
  %call40 = call i64 @satisfies_tilde(i64 %ver35, i64 %call39), !dbg !113
  ret i64 %call40, !dbg !113

else33:                                           ; preds = %then24
  br label %merge34, !dbg !113

merge34:                                          ; preds = %else33
  ret i64 1, !dbg !112

then44:                                           ; preds = %merge26
  %req47 = load i64, ptr %req, align 8, !dbg !112, !tbaa !11
  %call48 = call i64 @len(i64 %req47), !dbg !112
  %gt49 = icmp sgt i64 %call48, 1, !dbg !112
  %gt.i6450 = zext i1 %gt49 to i64, !dbg !112
  %cond51 = trunc i64 %gt.i6450 to i1, !dbg !112
  br i1 %cond51, label %then52, label %else53, !dbg !112

else45:                                           ; preds = %merge26
  br label %merge46, !dbg !114

merge46:                                          ; preds = %else45
  %eq77 = icmp eq i64 %chr, 60, !dbg !114
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !114
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !114
  br i1 %cond79, label %then80, label %else81, !dbg !114

then52:                                           ; preds = %then44
  %req55 = load i64, ptr %req, align 8, !dbg !112, !tbaa !11
  %chr56 = call i64 @byte_at(i64 %req55, i64 1), !dbg !112
  %eq57 = icmp eq i64 %chr56, 61, !dbg !112
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !112
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !112
  br i1 %cond59, label %then60, label %else61, !dbg !112

else53:                                           ; preds = %then44
  br label %merge54, !dbg !115

merge54:                                          ; preds = %else53, %merge62
  %ifval = phi i64 [ 0, %merge62 ], [ 0, %else53 ], !dbg !115
  %ver69 = load i64, ptr %ver, align 8, !dbg !114, !tbaa !11
  %req70 = load i64, ptr %req, align 8, !dbg !114, !tbaa !11
  %req71 = load i64, ptr %req, align 8, !dbg !114, !tbaa !11
  %call72 = call i64 @len(i64 %req71), !dbg !114
  %call73 = call i64 @slice(i64 %req70, i64 1, i64 %call72), !dbg !114
  %call74 = call i64 @compare_ver_str(i64 %ver69, i64 %call73), !dbg !114
  %gt75 = icmp sgt i64 %call74, 0, !dbg !114
  %gt.i6476 = zext i1 %gt75 to i64, !dbg !114
  ret i64 %gt.i6476, !dbg !114

then60:                                           ; preds = %then52
  %ver63 = load i64, ptr %ver, align 8, !dbg !115, !tbaa !11
  %req64 = load i64, ptr %req, align 8, !dbg !115, !tbaa !11
  %req65 = load i64, ptr %req, align 8, !dbg !115, !tbaa !11
  %call66 = call i64 @len(i64 %req65), !dbg !115
  %call67 = call i64 @slice(i64 %req64, i64 2, i64 %call66), !dbg !115
  %call68 = call i64 @compare_ver_str(i64 %ver63, i64 %call67), !dbg !115
  %ge = icmp sge i64 %call68, 0, !dbg !115
  %ge.i64 = zext i1 %ge to i64, !dbg !115
  ret i64 %ge.i64, !dbg !115

else61:                                           ; preds = %then52
  br label %merge62, !dbg !115

merge62:                                          ; preds = %else61
  br label %merge54, !dbg !115

then80:                                           ; preds = %merge46
  %req83 = load i64, ptr %req, align 8, !dbg !114, !tbaa !11
  %call84 = call i64 @len(i64 %req83), !dbg !114
  %gt85 = icmp sgt i64 %call84, 1, !dbg !114
  %gt.i6486 = zext i1 %gt85 to i64, !dbg !114
  %cond87 = trunc i64 %gt.i6486 to i1, !dbg !114
  br i1 %cond87, label %then88, label %else89, !dbg !114

else81:                                           ; preds = %merge46
  br label %merge82, !dbg !116

merge82:                                          ; preds = %else81
  %eq112 = icmp eq i64 %chr, 61, !dbg !116
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !116
  %cond114 = trunc i64 %eq.i64113 to i1, !dbg !116
  br i1 %cond114, label %then115, label %else116, !dbg !116

then88:                                           ; preds = %then80
  %req91 = load i64, ptr %req, align 8, !dbg !114, !tbaa !11
  %chr92 = call i64 @byte_at(i64 %req91, i64 1), !dbg !114
  %eq93 = icmp eq i64 %chr92, 61, !dbg !114
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !114
  %cond95 = trunc i64 %eq.i6494 to i1, !dbg !114
  br i1 %cond95, label %then96, label %else97, !dbg !114

else89:                                           ; preds = %then80
  br label %merge90, !dbg !117

merge90:                                          ; preds = %else89, %merge98
  %ifval105 = phi i64 [ 0, %merge98 ], [ 0, %else89 ], !dbg !117
  %ver106 = load i64, ptr %ver, align 8, !dbg !116, !tbaa !11
  %req107 = load i64, ptr %req, align 8, !dbg !116, !tbaa !11
  %req108 = load i64, ptr %req, align 8, !dbg !116, !tbaa !11
  %call109 = call i64 @len(i64 %req108), !dbg !116
  %call110 = call i64 @slice(i64 %req107, i64 1, i64 %call109), !dbg !116
  %call111 = call i64 @compare_ver_str(i64 %ver106, i64 %call110), !dbg !116
  %lt = icmp slt i64 %call111, 0, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  ret i64 %lt.i64, !dbg !116

then96:                                           ; preds = %then88
  %ver99 = load i64, ptr %ver, align 8, !dbg !117, !tbaa !11
  %req100 = load i64, ptr %req, align 8, !dbg !117, !tbaa !11
  %req101 = load i64, ptr %req, align 8, !dbg !117, !tbaa !11
  %call102 = call i64 @len(i64 %req101), !dbg !117
  %call103 = call i64 @slice(i64 %req100, i64 2, i64 %call102), !dbg !117
  %call104 = call i64 @compare_ver_str(i64 %ver99, i64 %call103), !dbg !117
  %le = icmp sle i64 %call104, 0, !dbg !117
  %le.i64 = zext i1 %le to i64, !dbg !117
  ret i64 %le.i64, !dbg !117

else97:                                           ; preds = %then88
  br label %merge98, !dbg !117

merge98:                                          ; preds = %else97
  br label %merge90, !dbg !117

then115:                                          ; preds = %merge82
  %ver118 = load i64, ptr %ver, align 8, !dbg !118, !tbaa !11
  %req119 = load i64, ptr %req, align 8, !dbg !118, !tbaa !11
  %req120 = load i64, ptr %req, align 8, !dbg !118, !tbaa !11
  %call121 = call i64 @len(i64 %req120), !dbg !118
  %call122 = call i64 @slice(i64 %req119, i64 1, i64 %call121), !dbg !118
  %call123 = call i64 @compare_ver_str(i64 %ver118, i64 %call122), !dbg !118
  %eq124 = icmp eq i64 %call123, 0, !dbg !118
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !118
  ret i64 %eq.i64125, !dbg !118

else116:                                          ; preds = %merge82
  br label %merge117, !dbg !118

merge117:                                         ; preds = %else116
  %ver126 = load i64, ptr %ver, align 8, !dbg !119, !tbaa !11
  %req127 = load i64, ptr %req, align 8, !dbg !119, !tbaa !11
  %call128 = call i64 @compare_ver_str(i64 %ver126, i64 %req127), !dbg !119
  %eq129 = icmp eq i64 %call128, 0, !dbg !119
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !119
  ret i64 %eq.i64130, !dbg !119
}

declare i64 @slice(i64, i64, i64)

define internal i64 @collect_available(i64 %0, i64 %1) !dbg !120 {
entry:
  %graph = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %graph, align 8, !dbg !119
  %pkg = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %pkg, align 8, !dbg !119
  %result = alloca i64, align 8, !dbg !124
  %call = call i64 @List.new(), !dbg !124
  store i64 %call, ptr %result, align 8, !dbg !124, !tbaa !11
    #dbg_declare(ptr %result, !122, !DIExpression(), !125)
  %i = alloca i64, align 8, !dbg !126
  store i64 0, ptr %i, align 8, !dbg !126, !tbaa !11
    #dbg_declare(ptr %i, !123, !DIExpression(), !127)
  br label %while.cond, !dbg !128

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !128, !tbaa !11
  %graph2 = load i64, ptr %graph, align 8, !dbg !128, !tbaa !11
  %s.ptr = inttoptr i64 %graph2 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !128
  %available_packages = load i64, ptr %field, align 8, !dbg !128
  %call3 = call i64 @List.len(i64 %available_packages), !dbg !128
  %lt = icmp slt i64 %i1, %call3, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond, label %while.body, label %while.end, !dbg !128

while.body:                                       ; preds = %while.cond
  %graph4 = load i64, ptr %graph, align 8, !dbg !128, !tbaa !11
  %s.ptr5 = inttoptr i64 %graph4 to ptr, !dbg !128
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !128
  %available_packages7 = load i64, ptr %field6, align 8, !dbg !128
  %i8 = load i64, ptr %i, align 8, !dbg !128, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %available_packages7, i64 %i8), !dbg !128
  %pkg9 = load i64, ptr %pkg, align 8, !dbg !128, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %pkg9), !dbg !128
  %cond10 = trunc i64 %streq to i1, !dbg !128
  br i1 %cond10, label %then, label %else, !dbg !128

while.end:                                        ; preds = %while.cond
  %result19 = load i64, ptr %result, align 8, !dbg !129, !tbaa !11
  ret i64 %result19, !dbg !129

then:                                             ; preds = %while.body
  %result11 = load i64, ptr %result, align 8, !dbg !128, !tbaa !11
  %graph12 = load i64, ptr %graph, align 8, !dbg !128, !tbaa !11
  %s.ptr13 = inttoptr i64 %graph12 to ptr, !dbg !128
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !128
  %available_versions = load i64, ptr %field14, align 8, !dbg !128
  %i15 = load i64, ptr %i, align 8, !dbg !128, !tbaa !11
  %tget16 = call i64 @__typed_list_get_8(i64 %available_versions, i64 %i15), !dbg !128
  %call17 = call i64 @List.push(i64 %result11, i64 %tget16), !dbg !128
  br label %merge, !dbg !128

else:                                             ; preds = %while.body
  br label %merge, !dbg !128

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call17, %then ], [ 0, %else ], !dbg !128
  %i18 = load i64, ptr %i, align 8, !dbg !130, !tbaa !11
  %add = add i64 %i18, 1, !dbg !130
  store i64 %add, ptr %i, align 8, !dbg !130, !tbaa !11
  br label %while.cond, !dbg !130
}

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @collect_reqs(i64 %0, i64 %1) !dbg !131 {
entry:
  %graph = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %graph, align 8, !dbg !129
  %pkg = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %pkg, align 8, !dbg !129
  %result = alloca i64, align 8, !dbg !135
  %call = call i64 @List.new(), !dbg !135
  store i64 %call, ptr %result, align 8, !dbg !135, !tbaa !11
    #dbg_declare(ptr %result, !133, !DIExpression(), !136)
  %i = alloca i64, align 8, !dbg !137
  store i64 0, ptr %i, align 8, !dbg !137, !tbaa !11
    #dbg_declare(ptr %i, !134, !DIExpression(), !138)
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !139, !tbaa !11
  %graph2 = load i64, ptr %graph, align 8, !dbg !139, !tbaa !11
  %s.ptr = inttoptr i64 %graph2 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !139
  %requirements = load i64, ptr %field, align 8, !dbg !139
  %call3 = call i64 @List.len(i64 %requirements), !dbg !139
  %lt = icmp slt i64 %i1, %call3, !dbg !139
  %lt.i64 = zext i1 %lt to i64, !dbg !139
  %cond = trunc i64 %lt.i64 to i1, !dbg !139
  br i1 %cond, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  %graph4 = load i64, ptr %graph, align 8, !dbg !139, !tbaa !11
  %s.ptr5 = inttoptr i64 %graph4 to ptr, !dbg !139
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !139
  %requirements7 = load i64, ptr %field6, align 8, !dbg !139
  %i8 = load i64, ptr %i, align 8, !dbg !139, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %requirements7, i64 %i8), !dbg !139
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !139
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !139
  %package_name = load i64, ptr %field10, align 8, !dbg !139
  %pkg11 = load i64, ptr %pkg, align 8, !dbg !139, !tbaa !11
  %streq = call i64 @str_eq(i64 %package_name, i64 %pkg11), !dbg !139
  %cond12 = trunc i64 %streq to i1, !dbg !139
  br i1 %cond12, label %then, label %else, !dbg !139

while.end:                                        ; preds = %while.cond
  %result22 = load i64, ptr %result, align 8, !dbg !140, !tbaa !11
  ret i64 %result22, !dbg !140

then:                                             ; preds = %while.body
  %result13 = load i64, ptr %result, align 8, !dbg !139, !tbaa !11
  %graph14 = load i64, ptr %graph, align 8, !dbg !139, !tbaa !11
  %s.ptr15 = inttoptr i64 %graph14 to ptr, !dbg !139
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !139
  %requirements17 = load i64, ptr %field16, align 8, !dbg !139
  %i18 = load i64, ptr %i, align 8, !dbg !139, !tbaa !11
  %tget19 = call i64 @__typed_list_get_8(i64 %requirements17, i64 %i18), !dbg !139
  %call20 = call i64 @List.push(i64 %result13, i64 %tget19), !dbg !139
  br label %merge, !dbg !139

else:                                             ; preds = %while.body
  br label %merge, !dbg !139

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call20, %then ], [ 0, %else ], !dbg !139
  %i21 = load i64, ptr %i, align 8, !dbg !141, !tbaa !11
  %add = add i64 %i21, 1, !dbg !141
  store i64 %add, ptr %i, align 8, !dbg !141, !tbaa !11
  br label %while.cond, !dbg !141
}

define internal i64 @unique_packages(i64 %0) !dbg !142 {
entry:
  %graph = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %graph, align 8, !dbg !140
  %result = alloca i64, align 8, !dbg !149
  %call = call i64 @List.new(), !dbg !149
  store i64 %call, ptr %result, align 8, !dbg !149, !tbaa !11
    #dbg_declare(ptr %result, !144, !DIExpression(), !150)
  %i = alloca i64, align 8, !dbg !151
  store i64 0, ptr %i, align 8, !dbg !151, !tbaa !11
    #dbg_declare(ptr %i, !145, !DIExpression(), !152)
  br label %while.cond, !dbg !153

while.cond:                                       ; preds = %merge28, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !153, !tbaa !11
  %graph2 = load i64, ptr %graph, align 8, !dbg !153, !tbaa !11
  %s.ptr = inttoptr i64 %graph2 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !153
  %requirements = load i64, ptr %field, align 8, !dbg !153
  %call3 = call i64 @List.len(i64 %requirements), !dbg !153
  %lt = icmp slt i64 %i1, %call3, !dbg !153
  %lt.i64 = zext i1 %lt to i64, !dbg !153
  %cond = trunc i64 %lt.i64 to i1, !dbg !153
  br i1 %cond, label %while.body, label %while.end, !dbg !153

while.body:                                       ; preds = %while.cond
  %graph4 = load i64, ptr %graph, align 8, !dbg !154, !tbaa !11
  %s.ptr5 = inttoptr i64 %graph4 to ptr, !dbg !154
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !154
  %requirements7 = load i64, ptr %field6, align 8, !dbg !154
  %i8 = load i64, ptr %i, align 8, !dbg !154, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %requirements7, i64 %i8), !dbg !154
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !154
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !154
  %package_name = load i64, ptr %field10, align 8, !dbg !154
  %name = alloca i64, align 8, !dbg !154
  store i64 %package_name, ptr %name, align 8, !dbg !154
    #dbg_declare(ptr %name, !146, !DIExpression(), !155)
  %found = alloca i64, align 8, !dbg !156
  store i64 0, ptr %found, align 8, !dbg !156, !tbaa !11
    #dbg_declare(ptr %found, !147, !DIExpression(), !157)
  %j = alloca i64, align 8, !dbg !158
  store i64 0, ptr %j, align 8, !dbg !158, !tbaa !11
    #dbg_declare(ptr %j, !148, !DIExpression(), !159)
  br label %while.cond11, !dbg !160

while.end:                                        ; preds = %while.cond
  %result34 = load i64, ptr %result, align 8, !dbg !161, !tbaa !11
  ret i64 %result34, !dbg !161

while.cond11:                                     ; preds = %merge, %while.body
  %j14 = load i64, ptr %j, align 8, !dbg !160, !tbaa !11
  %result15 = load i64, ptr %result, align 8, !dbg !160, !tbaa !11
  %call16 = call i64 @List.len(i64 %result15), !dbg !160
  %lt17 = icmp slt i64 %j14, %call16, !dbg !160
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !160
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !160
  br i1 %cond19, label %while.body12, label %while.end13, !dbg !160

while.body12:                                     ; preds = %while.cond11
  %result20 = load i64, ptr %result, align 8, !dbg !160, !tbaa !11
  %j21 = load i64, ptr %j, align 8, !dbg !160, !tbaa !11
  %idx = call i64 @List.__index(i64 %result20, i64 %j21), !dbg !160
  %streq = call i64 @str_eq(i64 %idx, i64 %package_name), !dbg !160
  %cond22 = trunc i64 %streq to i1, !dbg !160
  br i1 %cond22, label %then, label %else, !dbg !160

while.end13:                                      ; preds = %while.cond11
  %found24 = load i64, ptr %found, align 8, !dbg !162, !tbaa !11
  %not.cmp = icmp eq i64 %found24, 0, !dbg !162
  %not = zext i1 %not.cmp to i64, !dbg !162
  %cond25 = trunc i64 %not to i1, !dbg !162
  br i1 %cond25, label %then26, label %else27, !dbg !162

then:                                             ; preds = %while.body12
  store i64 1, ptr %found, align 8, !dbg !163, !tbaa !11
  br label %merge, !dbg !163

else:                                             ; preds = %while.body12
  br label %merge, !dbg !163

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !163
  %j23 = load i64, ptr %j, align 8, !dbg !162, !tbaa !11
  %add = add i64 %j23, 1, !dbg !162
  store i64 %add, ptr %j, align 8, !dbg !162, !tbaa !11
  br label %while.cond11, !dbg !162

then26:                                           ; preds = %while.end13
  %result29 = load i64, ptr %result, align 8, !dbg !162, !tbaa !11
  %call30 = call i64 @List.push(i64 %result29, i64 %package_name), !dbg !162
  br label %merge28, !dbg !162

else27:                                           ; preds = %while.end13
  br label %merge28, !dbg !162

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %call30, %then26 ], [ 0, %else27 ], !dbg !162
  %i32 = load i64, ptr %i, align 8, !dbg !164, !tbaa !11
  %add33 = add i64 %i32, 1, !dbg !164
  store i64 %add33, ptr %i, align 8, !dbg !164, !tbaa !11
  br label %while.cond, !dbg !164
}

define i64 @find_minimum_satisfying(i64 %0, i64 %1) !dbg !165 {
entry:
  %reqs = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %reqs, align 8, !dbg !161
  %available = alloca i64, align 8, !dbg !161
  store i64 %1, ptr %available, align 8, !dbg !161
  %best = alloca i64, align 8, !dbg !173
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %best, align 8, !dbg !173, !tbaa !11
    #dbg_declare(ptr %best, !167, !DIExpression(), !174)
  %i = alloca i64, align 8, !dbg !175
  store i64 0, ptr %i, align 8, !dbg !175, !tbaa !11
    #dbg_declare(ptr %i, !168, !DIExpression(), !176)
  br label %while.cond, !dbg !177

while.cond:                                       ; preds = %merge69, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !177, !tbaa !11
  %available2 = load i64, ptr %available, align 8, !dbg !177, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %available2), !dbg !177
  %lt = icmp slt i64 %i1, %tlen, !dbg !177
  %lt.i64 = zext i1 %lt to i64, !dbg !177
  %cond = trunc i64 %lt.i64 to i1, !dbg !177
  br i1 %cond, label %while.body, label %while.end, !dbg !177

while.body:                                       ; preds = %while.cond
  %available3 = load i64, ptr %available, align 8, !dbg !178, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !178, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %available3, i64 %i4), !dbg !178
  %ver = alloca i64, align 8, !dbg !178
  store i64 %tget, ptr %ver, align 8, !dbg !178
    #dbg_declare(ptr %ver, !169, !DIExpression(), !179)
  %ok = alloca i64, align 8, !dbg !180
  store i64 1, ptr %ok, align 8, !dbg !180, !tbaa !11
    #dbg_declare(ptr %ok, !170, !DIExpression(), !181)
  %j = alloca i64, align 8, !dbg !182
  store i64 0, ptr %j, align 8, !dbg !182, !tbaa !11
    #dbg_declare(ptr %j, !171, !DIExpression(), !183)
  br label %while.cond5, !dbg !184

while.end:                                        ; preds = %while.cond
  %best89 = load i64, ptr %best, align 8, !dbg !185, !tbaa !11
  ret i64 %best89, !dbg !185

while.cond5:                                      ; preds = %merge51, %while.body
  %j8 = load i64, ptr %j, align 8, !dbg !184, !tbaa !11
  %reqs9 = load i64, ptr %reqs, align 8, !dbg !184, !tbaa !11
  %tlen10 = call i64 @__typed_list_len(i64 %reqs9), !dbg !184
  %lt11 = icmp slt i64 %j8, %tlen10, !dbg !184
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !184
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !184
  br i1 %cond13, label %while.body6, label %while.end7, !dbg !184

while.body6:                                      ; preds = %while.cond5
  %reqs14 = load i64, ptr %reqs, align 8, !dbg !186, !tbaa !11
  %j15 = load i64, ptr %j, align 8, !dbg !186, !tbaa !11
  %tget16 = call i64 @__typed_list_get_8(i64 %reqs14, i64 %j15), !dbg !186
  %req = alloca i64, align 8, !dbg !186
  store i64 %tget16, ptr %req, align 8, !dbg !186
    #dbg_declare(ptr %req, !172, !DIExpression(), !187)
  %s.ptr = inttoptr i64 %tget16 to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !186
  %kind = load i64, ptr %field, align 8, !dbg !186
  %eq = icmp eq i64 %kind, 3, !dbg !186
  %eq.i64 = zext i1 %eq to i64, !dbg !186
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !186
  br i1 %cond17, label %then, label %else, !dbg !186

while.end7:                                       ; preds = %while.cond5
  %ok65 = load i64, ptr %ok, align 8, !dbg !188, !tbaa !11
  %cond66 = trunc i64 %ok65 to i1, !dbg !188
  br i1 %cond66, label %then67, label %else68, !dbg !188

then:                                             ; preds = %while.body6
  %s.ptr18 = inttoptr i64 %tget16 to ptr, !dbg !186
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !186
  %version_req = load i64, ptr %field19, align 8, !dbg !186
  %streq = call i64 @str_eq(i64 %tget, i64 %version_req), !dbg !186
  %cond20 = trunc i64 %streq to i1, !dbg !186
  br i1 %cond20, label %then21, label %else22, !dbg !186

else:                                             ; preds = %while.body6
  br label %merge, !dbg !189

merge:                                            ; preds = %else, %merge23
  %ifval24 = phi i64 [ %ifval, %merge23 ], [ 0, %else ], !dbg !189
  %s.ptr25 = inttoptr i64 %tget16 to ptr, !dbg !189
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !189
  %kind27 = load i64, ptr %field26, align 8, !dbg !189
  %eq28 = icmp eq i64 %kind27, 0, !dbg !189
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !189
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !189
  br i1 %cond30, label %then31, label %else32, !dbg !189

then21:                                           ; preds = %then
  store i64 0, ptr %ok, align 8, !dbg !189, !tbaa !11
  br label %merge23, !dbg !189

else22:                                           ; preds = %then
  br label %merge23, !dbg !189

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ 0, %then21 ], [ 0, %else22 ], !dbg !189
  br label %merge, !dbg !189

then31:                                           ; preds = %merge
  %s.ptr34 = inttoptr i64 %tget16 to ptr, !dbg !189
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !189
  %version_req36 = load i64, ptr %field35, align 8, !dbg !189
  %call = call i64 @satisfies_req(i64 %tget, i64 %version_req36), !dbg !189
  %not.cmp = icmp eq i64 %call, 0, !dbg !189
  %not = zext i1 %not.cmp to i64, !dbg !189
  %cond37 = trunc i64 %not to i1, !dbg !189
  br i1 %cond37, label %then38, label %else39, !dbg !189

else32:                                           ; preds = %merge
  br label %merge33, !dbg !190

merge33:                                          ; preds = %else32, %merge40
  %ifval42 = phi i64 [ %ifval41, %merge40 ], [ 0, %else32 ], !dbg !190
  %s.ptr43 = inttoptr i64 %tget16 to ptr, !dbg !190
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !190
  %kind45 = load i64, ptr %field44, align 8, !dbg !190
  %eq46 = icmp eq i64 %kind45, 2, !dbg !190
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !190
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !190
  br i1 %cond48, label %then49, label %else50, !dbg !190

then38:                                           ; preds = %then31
  store i64 0, ptr %ok, align 8, !dbg !190, !tbaa !11
  br label %merge40, !dbg !190

else39:                                           ; preds = %then31
  br label %merge40, !dbg !190

merge40:                                          ; preds = %else39, %then38
  %ifval41 = phi i64 [ 0, %then38 ], [ 0, %else39 ], !dbg !190
  br label %merge33, !dbg !190

then49:                                           ; preds = %merge33
  %s.ptr52 = inttoptr i64 %tget16 to ptr, !dbg !190
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !190
  %version_req54 = load i64, ptr %field53, align 8, !dbg !190
  %call55 = call i64 @satisfies_req(i64 %tget, i64 %version_req54), !dbg !190
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !190
  %not57 = zext i1 %not.cmp56 to i64, !dbg !190
  %cond58 = trunc i64 %not57 to i1, !dbg !190
  br i1 %cond58, label %then59, label %else60, !dbg !190

else50:                                           ; preds = %merge33
  br label %merge51, !dbg !191

merge51:                                          ; preds = %else50, %merge61
  %ifval63 = phi i64 [ %ifval62, %merge61 ], [ 0, %else50 ], !dbg !191
  %j64 = load i64, ptr %j, align 8, !dbg !188, !tbaa !11
  %add = add i64 %j64, 1, !dbg !188
  store i64 %add, ptr %j, align 8, !dbg !188, !tbaa !11
  br label %while.cond5, !dbg !188

then59:                                           ; preds = %then49
  store i64 0, ptr %ok, align 8, !dbg !191, !tbaa !11
  br label %merge61, !dbg !191

else60:                                           ; preds = %then49
  br label %merge61, !dbg !191

merge61:                                          ; preds = %else60, %then59
  %ifval62 = phi i64 [ 0, %then59 ], [ 0, %else60 ], !dbg !191
  br label %merge51, !dbg !191

then67:                                           ; preds = %while.end7
  %best70 = load i64, ptr %best, align 8, !dbg !188, !tbaa !11
  %streq71 = call i64 @str_eq(i64 %best70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !188
  %cond72 = trunc i64 %streq71 to i1, !dbg !188
  br i1 %cond72, label %then73, label %else74, !dbg !188

else68:                                           ; preds = %while.end7
  br label %merge69, !dbg !192

merge69:                                          ; preds = %else68, %merge75
  %ifval86 = phi i64 [ %ifval85, %merge75 ], [ 0, %else68 ], !dbg !192
  %i87 = load i64, ptr %i, align 8, !dbg !193, !tbaa !11
  %add88 = add i64 %i87, 1, !dbg !193
  store i64 %add88, ptr %i, align 8, !dbg !193, !tbaa !11
  br label %while.cond, !dbg !193

then73:                                           ; preds = %then67
  store i64 %tget, ptr %best, align 8, !dbg !194, !tbaa !11
  br label %merge75, !dbg !194

else74:                                           ; preds = %then67
  %best76 = load i64, ptr %best, align 8, !dbg !194, !tbaa !11
  %call77 = call i64 @compare_ver_str(i64 %tget, i64 %best76), !dbg !194
  %lt78 = icmp slt i64 %call77, 0, !dbg !194
  %lt.i6479 = zext i1 %lt78 to i64, !dbg !194
  %cond80 = trunc i64 %lt.i6479 to i1, !dbg !194
  br i1 %cond80, label %then81, label %else82, !dbg !194

merge75:                                          ; preds = %merge83, %then73
  %ifval85 = phi i64 [ %tget, %then73 ], [ %ifval84, %merge83 ], !dbg !192
  br label %merge69, !dbg !192

then81:                                           ; preds = %else74
  store i64 %tget, ptr %best, align 8, !dbg !192, !tbaa !11
  br label %merge83, !dbg !192

else82:                                           ; preds = %else74
  br label %merge83, !dbg !192

merge83:                                          ; preds = %else82, %then81
  %ifval84 = phi i64 [ %tget, %then81 ], [ 0, %else82 ], !dbg !192
  br label %merge75, !dbg !192
}

declare i64 @__typed_list_len(i64)

define i64 @apply_strictly(i64 %0, i64 %1) !dbg !195 {
entry:
  %version = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %version, align 8, !dbg !185
  %constraints = alloca i64, align 8, !dbg !185
  store i64 %1, ptr %constraints, align 8, !dbg !185
  %i = alloca i64, align 8, !dbg !198
  store i64 0, ptr %i, align 8, !dbg !198, !tbaa !11
    #dbg_declare(ptr %i, !197, !DIExpression(), !199)
  br label %while.cond, !dbg !200

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !200, !tbaa !11
  %constraints2 = load i64, ptr %constraints, align 8, !dbg !200, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %constraints2), !dbg !200
  %lt = icmp slt i64 %i1, %tlen, !dbg !200
  %lt.i64 = zext i1 %lt to i64, !dbg !200
  %cond = trunc i64 %lt.i64 to i1, !dbg !200
  br i1 %cond, label %while.body, label %while.end, !dbg !200

while.body:                                       ; preds = %while.cond
  %constraints3 = load i64, ptr %constraints, align 8, !dbg !200, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !200, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %constraints3, i64 %i4), !dbg !200
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !200
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !200
  %kind = load i64, ptr %field, align 8, !dbg !200
  %eq = icmp eq i64 %kind, 2, !dbg !200
  %eq.i64 = zext i1 %eq to i64, !dbg !200
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !200
  br i1 %cond5, label %then, label %else, !dbg !200

while.end:                                        ; preds = %while.cond
  %version17 = load i64, ptr %version, align 8, !dbg !201, !tbaa !11
  ret i64 %version17, !dbg !201

then:                                             ; preds = %while.body
  %version6 = load i64, ptr %version, align 8, !dbg !200, !tbaa !11
  %constraints7 = load i64, ptr %constraints, align 8, !dbg !200, !tbaa !11
  %i8 = load i64, ptr %i, align 8, !dbg !200, !tbaa !11
  %tget9 = call i64 @__typed_list_get_8(i64 %constraints7, i64 %i8), !dbg !200
  %s.ptr10 = inttoptr i64 %tget9 to ptr, !dbg !200
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !200
  %version_req = load i64, ptr %field11, align 8, !dbg !200
  %call = call i64 @satisfies_req(i64 %version6, i64 %version_req), !dbg !200
  %not.cmp = icmp eq i64 %call, 0, !dbg !200
  %not = zext i1 %not.cmp to i64, !dbg !200
  %cond12 = trunc i64 %not to i1, !dbg !200
  br i1 %cond12, label %then13, label %else14, !dbg !200

else:                                             ; preds = %while.body
  br label %merge, !dbg !202

merge:                                            ; preds = %else, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else ], !dbg !202
  %i16 = load i64, ptr %i, align 8, !dbg !203, !tbaa !11
  %add = add i64 %i16, 1, !dbg !203
  store i64 %add, ptr %i, align 8, !dbg !203, !tbaa !11
  br label %while.cond, !dbg !203

then13:                                           ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !202

else14:                                           ; preds = %then
  br label %merge15, !dbg !202

merge15:                                          ; preds = %else14
  br label %merge, !dbg !202
}

define i64 @apply_rejects(i64 %0, i64 %1) !dbg !204 {
entry:
  %version = alloca i64, align 8, !dbg !201
  store i64 %0, ptr %version, align 8, !dbg !201
  %rejects = alloca i64, align 8, !dbg !201
  store i64 %1, ptr %rejects, align 8, !dbg !201
  %i = alloca i64, align 8, !dbg !207
  store i64 0, ptr %i, align 8, !dbg !207, !tbaa !11
    #dbg_declare(ptr %i, !206, !DIExpression(), !208)
  br label %while.cond, !dbg !209

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !209, !tbaa !11
  %rejects2 = load i64, ptr %rejects, align 8, !dbg !209, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %rejects2), !dbg !209
  %lt = icmp slt i64 %i1, %tlen, !dbg !209
  %lt.i64 = zext i1 %lt to i64, !dbg !209
  %cond = trunc i64 %lt.i64 to i1, !dbg !209
  br i1 %cond, label %while.body, label %while.end, !dbg !209

while.body:                                       ; preds = %while.cond
  %version3 = load i64, ptr %version, align 8, !dbg !209, !tbaa !11
  %rejects4 = load i64, ptr %rejects, align 8, !dbg !209, !tbaa !11
  %i5 = load i64, ptr %i, align 8, !dbg !209, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %rejects4, i64 %i5), !dbg !209
  %streq = call i64 @str_eq(i64 %version3, i64 %tget), !dbg !209
  %cond6 = trunc i64 %streq to i1, !dbg !209
  br i1 %cond6, label %then, label %else, !dbg !209

while.end:                                        ; preds = %while.cond
  %version8 = load i64, ptr %version, align 8, !dbg !210, !tbaa !11
  ret i64 %version8, !dbg !210

then:                                             ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !211

else:                                             ; preds = %while.body
  br label %merge, !dbg !211

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !212, !tbaa !11
  %add = add i64 %i7, 1, !dbg !212
  store i64 %add, ptr %i, align 8, !dbg !212, !tbaa !11
  br label %while.cond, !dbg !212
}

define internal i64 @apply_prefer(i64 %0, i64 %1) !dbg !213 {
entry:
  %reqs = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %reqs, align 8, !dbg !210
  %selected = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %selected, align 8, !dbg !210
  %i = alloca i64, align 8, !dbg !216
  store i64 0, ptr %i, align 8, !dbg !216, !tbaa !11
    #dbg_declare(ptr %i, !215, !DIExpression(), !217)
  br label %while.cond, !dbg !218

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !218, !tbaa !11
  %reqs2 = load i64, ptr %reqs, align 8, !dbg !218, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %reqs2), !dbg !218
  %lt = icmp slt i64 %i1, %tlen, !dbg !218
  %lt.i64 = zext i1 %lt to i64, !dbg !218
  %cond = trunc i64 %lt.i64 to i1, !dbg !218
  br i1 %cond, label %while.body, label %while.end, !dbg !218

while.body:                                       ; preds = %while.cond
  %reqs3 = load i64, ptr %reqs, align 8, !dbg !218, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !218, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %reqs3, i64 %i4), !dbg !218
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !218
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !218
  %kind = load i64, ptr %field, align 8, !dbg !218
  %eq = icmp eq i64 %kind, 1, !dbg !218
  %eq.i64 = zext i1 %eq to i64, !dbg !218
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !218
  br i1 %cond5, label %then, label %else, !dbg !218

while.end:                                        ; preds = %while.cond
  %selected23 = load i64, ptr %selected, align 8, !dbg !219, !tbaa !11
  ret i64 %selected23, !dbg !219

then:                                             ; preds = %while.body
  %reqs6 = load i64, ptr %reqs, align 8, !dbg !218, !tbaa !11
  %i7 = load i64, ptr %i, align 8, !dbg !218, !tbaa !11
  %tget8 = call i64 @__typed_list_get_8(i64 %reqs6, i64 %i7), !dbg !218
  %s.ptr9 = inttoptr i64 %tget8 to ptr, !dbg !218
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !218
  %version_req = load i64, ptr %field10, align 8, !dbg !218
  %selected11 = load i64, ptr %selected, align 8, !dbg !218, !tbaa !11
  %call = call i64 @compare_ver_str(i64 %version_req, i64 %selected11), !dbg !218
  %ge = icmp sge i64 %call, 0, !dbg !218
  %ge.i64 = zext i1 %ge to i64, !dbg !218
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !218
  br i1 %cond12, label %then13, label %else14, !dbg !218

else:                                             ; preds = %while.body
  br label %merge, !dbg !220

merge:                                            ; preds = %else, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else ], !dbg !220
  %i22 = load i64, ptr %i, align 8, !dbg !221, !tbaa !11
  %add = add i64 %i22, 1, !dbg !221
  store i64 %add, ptr %i, align 8, !dbg !221, !tbaa !11
  br label %while.cond, !dbg !221

then13:                                           ; preds = %then
  %reqs16 = load i64, ptr %reqs, align 8, !dbg !220, !tbaa !11
  %i17 = load i64, ptr %i, align 8, !dbg !220, !tbaa !11
  %tget18 = call i64 @__typed_list_get_8(i64 %reqs16, i64 %i17), !dbg !220
  %s.ptr19 = inttoptr i64 %tget18 to ptr, !dbg !220
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !220
  %version_req21 = load i64, ptr %field20, align 8, !dbg !220
  ret i64 %version_req21, !dbg !220

else14:                                           ; preds = %then
  br label %merge15, !dbg !220

merge15:                                          ; preds = %else14
  br label %merge, !dbg !220
}

define i64 @detect_conflicts(i64 %0) !dbg !222 {
entry:
  %reqs = alloca i64, align 8, !dbg !219
  store i64 %0, ptr %reqs, align 8, !dbg !219
  %conflicts = alloca i64, align 8, !dbg !231
  %call = call i64 @List.new(), !dbg !231
  store i64 %call, ptr %conflicts, align 8, !dbg !231, !tbaa !11
    #dbg_declare(ptr %conflicts, !224, !DIExpression(), !232)
  %i = alloca i64, align 8, !dbg !233
  store i64 0, ptr %i, align 8, !dbg !233, !tbaa !11
    #dbg_declare(ptr %i, !225, !DIExpression(), !234)
  br label %while.cond, !dbg !235

while.cond:                                       ; preds = %while.end6, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !235, !tbaa !11
  %reqs2 = load i64, ptr %reqs, align 8, !dbg !235, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %reqs2), !dbg !235
  %lt = icmp slt i64 %i1, %tlen, !dbg !235
  %lt.i64 = zext i1 %lt to i64, !dbg !235
  %cond = trunc i64 %lt.i64 to i1, !dbg !235
  br i1 %cond, label %while.body, label %while.end, !dbg !235

while.body:                                       ; preds = %while.cond
  %j = alloca i64, align 8, !dbg !236
  %i3 = load i64, ptr %i, align 8, !dbg !236, !tbaa !11
  %add = add i64 %i3, 1, !dbg !236
  store i64 %add, ptr %j, align 8, !dbg !236, !tbaa !11
    #dbg_declare(ptr %j, !226, !DIExpression(), !237)
  br label %while.cond4, !dbg !238

while.end:                                        ; preds = %while.cond
  %conflicts105 = load i64, ptr %conflicts, align 8, !dbg !239, !tbaa !11
  ret i64 %conflicts105, !dbg !239

while.cond4:                                      ; preds = %merge, %while.body
  %j7 = load i64, ptr %j, align 8, !dbg !238, !tbaa !11
  %reqs8 = load i64, ptr %reqs, align 8, !dbg !238, !tbaa !11
  %tlen9 = call i64 @__typed_list_len(i64 %reqs8), !dbg !238
  %lt10 = icmp slt i64 %j7, %tlen9, !dbg !238
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !238
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !238
  br i1 %cond12, label %while.body5, label %while.end6, !dbg !238

while.body5:                                      ; preds = %while.cond4
  %reqs13 = load i64, ptr %reqs, align 8, !dbg !238, !tbaa !11
  %i14 = load i64, ptr %i, align 8, !dbg !238, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %reqs13, i64 %i14), !dbg !238
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !238
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !238
  %kind = load i64, ptr %field, align 8, !dbg !238
  %eq = icmp eq i64 %kind, 0, !dbg !238
  %eq.i64 = zext i1 %eq to i64, !dbg !238
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !238
  br i1 %cond15, label %then, label %else, !dbg !238

while.end6:                                       ; preds = %while.cond4
  %i103 = load i64, ptr %i, align 8, !dbg !240, !tbaa !11
  %add104 = add i64 %i103, 1, !dbg !240
  store i64 %add104, ptr %i, align 8, !dbg !240, !tbaa !11
  br label %while.cond, !dbg !240

then:                                             ; preds = %while.body5
  %reqs16 = load i64, ptr %reqs, align 8, !dbg !238, !tbaa !11
  %j17 = load i64, ptr %j, align 8, !dbg !238, !tbaa !11
  %tget18 = call i64 @__typed_list_get_8(i64 %reqs16, i64 %j17), !dbg !238
  %s.ptr19 = inttoptr i64 %tget18 to ptr, !dbg !238
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !238
  %kind21 = load i64, ptr %field20, align 8, !dbg !238
  %eq22 = icmp eq i64 %kind21, 0, !dbg !238
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !238
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !238
  br i1 %cond24, label %then25, label %else26, !dbg !238

else:                                             ; preds = %while.body5
  br label %merge, !dbg !241

merge:                                            ; preds = %else, %merge27
  %ifval100 = phi i64 [ %ifval99, %merge27 ], [ 0, %else ], !dbg !241
  %j101 = load i64, ptr %j, align 8, !dbg !242, !tbaa !11
  %add102 = add i64 %j101, 1, !dbg !242
  store i64 %add102, ptr %j, align 8, !dbg !242, !tbaa !11
  br label %while.cond4, !dbg !242

then25:                                           ; preds = %then
  %reqs28 = load i64, ptr %reqs, align 8, !dbg !243, !tbaa !11
  %i29 = load i64, ptr %i, align 8, !dbg !243, !tbaa !11
  %tget30 = call i64 @__typed_list_get_8(i64 %reqs28, i64 %i29), !dbg !243
  %s.ptr31 = inttoptr i64 %tget30 to ptr, !dbg !243
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !243
  %version_req = load i64, ptr %field32, align 8, !dbg !243
  %ri = alloca i64, align 8, !dbg !243
  store i64 %version_req, ptr %ri, align 8, !dbg !243
    #dbg_declare(ptr %ri, !227, !DIExpression(), !244)
  %reqs33 = load i64, ptr %reqs, align 8, !dbg !245, !tbaa !11
  %j34 = load i64, ptr %j, align 8, !dbg !245, !tbaa !11
  %tget35 = call i64 @__typed_list_get_8(i64 %reqs33, i64 %j34), !dbg !245
  %s.ptr36 = inttoptr i64 %tget35 to ptr, !dbg !245
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !245
  %version_req38 = load i64, ptr %field37, align 8, !dbg !245
  %rj = alloca i64, align 8, !dbg !245
  store i64 %version_req38, ptr %rj, align 8, !dbg !245
    #dbg_declare(ptr %rj, !228, !DIExpression(), !246)
  %call39 = call i64 @len(i64 %version_req), !dbg !245
  %gt = icmp sgt i64 %call39, 1, !dbg !245
  %gt.i64 = zext i1 %gt to i64, !dbg !245
  %cond40 = trunc i64 %gt.i64 to i1, !dbg !245
  br i1 %cond40, label %then41, label %else42, !dbg !245

else26:                                           ; preds = %then
  br label %merge27, !dbg !241

merge27:                                          ; preds = %else26, %merge43
  %ifval99 = phi i64 [ %ifval98, %merge43 ], [ 0, %else26 ], !dbg !241
  br label %merge, !dbg !241

then41:                                           ; preds = %then25
  %call44 = call i64 @len(i64 %version_req38), !dbg !245
  %gt45 = icmp sgt i64 %call44, 1, !dbg !245
  %gt.i6446 = zext i1 %gt45 to i64, !dbg !245
  %cond47 = trunc i64 %gt.i6446 to i1, !dbg !245
  br i1 %cond47, label %then48, label %else49, !dbg !245

else42:                                           ; preds = %then25
  br label %merge43, !dbg !241

merge43:                                          ; preds = %else42, %merge50
  %ifval98 = phi i64 [ %ifval97, %merge50 ], [ 0, %else42 ], !dbg !241
  br label %merge27, !dbg !241

then48:                                           ; preds = %then41
  %chr = call i64 @byte_at(i64 %version_req, i64 0), !dbg !247
  %eq51 = icmp eq i64 %chr, 94, !dbg !247
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !247
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !247
  br i1 %cond53, label %then54, label %else55, !dbg !247

else49:                                           ; preds = %then41
  br label %merge50, !dbg !241

merge50:                                          ; preds = %else49, %merge77
  %ifval97 = phi i64 [ %ifval96, %merge77 ], [ 0, %else49 ], !dbg !241
  br label %merge43, !dbg !241

then54:                                           ; preds = %then48
  %call57 = call i64 @len(i64 %version_req), !dbg !247
  %call58 = call i64 @slice(i64 %version_req, i64 1, i64 %call57), !dbg !247
  %call59 = call i64 @parse_ver(i64 %call58), !dbg !247
  br label %merge56, !dbg !247

else55:                                           ; preds = %then48
  %call60 = call i64 @parse_ver(i64 %version_req), !dbg !247
  br label %merge56, !dbg !247

merge56:                                          ; preds = %else55, %then54
  %ifval = phi i64 [ %call59, %then54 ], [ %call60, %else55 ], !dbg !247
  %pi = alloca i64, align 8, !dbg !247
  store i64 %ifval, ptr %pi, align 8, !dbg !247
    #dbg_declare(ptr %pi, !229, !DIExpression(), !248)
  %chr61 = call i64 @byte_at(i64 %version_req38, i64 0), !dbg !241
  %eq62 = icmp eq i64 %chr61, 94, !dbg !241
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !241
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !241
  br i1 %cond64, label %then65, label %else66, !dbg !241

then65:                                           ; preds = %merge56
  %call68 = call i64 @len(i64 %version_req38), !dbg !241
  %call69 = call i64 @slice(i64 %version_req38, i64 1, i64 %call68), !dbg !241
  %call70 = call i64 @parse_ver(i64 %call69), !dbg !241
  br label %merge67, !dbg !241

else66:                                           ; preds = %merge56
  %call71 = call i64 @parse_ver(i64 %version_req38), !dbg !241
  br label %merge67, !dbg !241

merge67:                                          ; preds = %else66, %then65
  %ifval72 = phi i64 [ %call70, %then65 ], [ %call71, %else66 ], !dbg !241
  %pj = alloca i64, align 8, !dbg !241
  store i64 %ifval72, ptr %pj, align 8, !dbg !241
    #dbg_declare(ptr %pj, !230, !DIExpression(), !249)
  %call73 = call i64 @List.len(i64 %ifval), !dbg !241
  %ge = icmp sge i64 %call73, 1, !dbg !241
  %ge.i64 = zext i1 %ge to i64, !dbg !241
  %cond74 = trunc i64 %ge.i64 to i1, !dbg !241
  br i1 %cond74, label %then75, label %else76, !dbg !241

then75:                                           ; preds = %merge67
  %call78 = call i64 @List.len(i64 %ifval72), !dbg !241
  %ge79 = icmp sge i64 %call78, 1, !dbg !241
  %ge.i6480 = zext i1 %ge79 to i64, !dbg !241
  %cond81 = trunc i64 %ge.i6480 to i1, !dbg !241
  br i1 %cond81, label %then82, label %else83, !dbg !241

else76:                                           ; preds = %merge67
  br label %merge77, !dbg !241

merge77:                                          ; preds = %else76, %merge84
  %ifval96 = phi i64 [ %ifval95, %merge84 ], [ 0, %else76 ], !dbg !241
  br label %merge50, !dbg !241

then82:                                           ; preds = %then75
  %idx = call i64 @List.__index(i64 %ifval, i64 0), !dbg !241
  %idx85 = call i64 @List.__index(i64 %ifval72, i64 0), !dbg !241
  %ne = icmp ne i64 %idx, %idx85, !dbg !241
  %ne.i64 = zext i1 %ne to i64, !dbg !241
  %cond86 = trunc i64 %ne.i64 to i1, !dbg !241
  br i1 %cond86, label %then87, label %else88, !dbg !241

else83:                                           ; preds = %then75
  br label %merge84, !dbg !241

merge84:                                          ; preds = %else83, %merge89
  %ifval95 = phi i64 [ %ifval94, %merge89 ], [ 0, %else83 ], !dbg !241
  br label %merge77, !dbg !241

then87:                                           ; preds = %then82
  %conflicts90 = load i64, ptr %conflicts, align 8, !dbg !241, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %version_req), !dbg !241
  %concat91 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !241
  %concat92 = call i64 @__vela_string_concat(i64 %concat91, i64 %version_req38), !dbg !241
  %call93 = call i64 @List.push(i64 %conflicts90, i64 %concat92), !dbg !241
  br label %merge89, !dbg !241

else88:                                           ; preds = %then82
  br label %merge89, !dbg !241

merge89:                                          ; preds = %else88, %then87
  %ifval94 = phi i64 [ %call93, %then87 ], [ 0, %else88 ], !dbg !241
  br label %merge84, !dbg !241
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @resolve_all(i64 %0) !dbg !250 {
entry:
  %graph = alloca i64, align 8, !dbg !239
  store i64 %0, ptr %graph, align 8, !dbg !239
  %result = alloca i64, align 8, !dbg !261
  %call = call i64 @create_resolution_result(), !dbg !261
  store i64 %call, ptr %result, align 8, !dbg !261, !tbaa !11
    #dbg_declare(ptr %result, !252, !DIExpression(), !262)
  %graph1 = load i64, ptr %graph, align 8, !dbg !263, !tbaa !11
  %call2 = call i64 @unique_packages(i64 %graph1), !dbg !263
  %pkgs = alloca i64, align 8, !dbg !263
  store i64 %call2, ptr %pkgs, align 8, !dbg !263
    #dbg_declare(ptr %pkgs, !253, !DIExpression(), !264)
  %i = alloca i64, align 8, !dbg !265
  store i64 0, ptr %i, align 8, !dbg !265, !tbaa !11
    #dbg_declare(ptr %i, !254, !DIExpression(), !266)
  br label %while.cond, !dbg !267

while.cond:                                       ; preds = %merge88, %then86, %while.end37, %then, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !267, !tbaa !11
  %call4 = call i64 @List.len(i64 %call2), !dbg !267
  %lt = icmp slt i64 %i3, %call4, !dbg !267
  %lt.i64 = zext i1 %lt to i64, !dbg !267
  %cond = trunc i64 %lt.i64 to i1, !dbg !267
  br i1 %cond, label %while.body, label %while.end, !dbg !267

while.body:                                       ; preds = %while.cond
  %i5 = load i64, ptr %i, align 8, !dbg !268, !tbaa !11
  %idx = call i64 @List.__index(i64 %call2, i64 %i5), !dbg !268
  %pkg = alloca i64, align 8, !dbg !268
  store i64 %idx, ptr %pkg, align 8, !dbg !268
    #dbg_declare(ptr %pkg, !255, !DIExpression(), !269)
  %i6 = load i64, ptr %i, align 8, !dbg !270, !tbaa !11
  %add = add i64 %i6, 1, !dbg !270
  store i64 %add, ptr %i, align 8, !dbg !270, !tbaa !11
  %reqs = alloca i64, align 8, !dbg !271
  %graph7 = load i64, ptr %graph, align 8, !dbg !271, !tbaa !11
  %call8 = call i64 @collect_reqs(i64 %graph7, i64 %idx), !dbg !271
  store i64 %call8, ptr %reqs, align 8, !dbg !271, !tbaa !11
    #dbg_declare(ptr %reqs, !256, !DIExpression(), !272)
  %avail = alloca i64, align 8, !dbg !273
  %graph9 = load i64, ptr %graph, align 8, !dbg !273, !tbaa !11
  %call10 = call i64 @collect_available(i64 %graph9, i64 %idx), !dbg !273
  store i64 %call10, ptr %avail, align 8, !dbg !273, !tbaa !11
    #dbg_declare(ptr %avail, !257, !DIExpression(), !274)
  %avail11 = load i64, ptr %avail, align 8, !dbg !273, !tbaa !11
  %call12 = call i64 @List.len(i64 %avail11), !dbg !273
  %eq = icmp eq i64 %call12, 0, !dbg !273
  %eq.i64 = zext i1 %eq to i64, !dbg !273
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !273
  br i1 %cond13, label %then, label %else, !dbg !273

while.end:                                        ; preds = %while.cond
  %result121 = load i64, ptr %result, align 8, !dbg !275, !tbaa !11
  ret i64 %result121, !dbg !275

then:                                             ; preds = %while.body
  %result14 = load i64, ptr %result, align 8, !dbg !273, !tbaa !11
  %s.ptr = inttoptr i64 %result14 to ptr, !dbg !273
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !273
  %errors = load i64, ptr %field, align 8, !dbg !273
  %istr = call i64 @__vela_i64_to_string(i64 %idx), !dbg !273
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr), !dbg !273
  %call15 = call i64 @List.push(i64 %errors, i64 %concat), !dbg !273
  %result16 = load i64, ptr %result, align 8, !dbg !276, !tbaa !11
  %s.ptr17 = inttoptr i64 %result16 to ptr, !dbg !276
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !276
  store i64 0, ptr %field18, align 8, !dbg !276
  br label %while.cond, !dbg !277

else:                                             ; preds = %while.body
  br label %merge, !dbg !277

merge:                                            ; preds = %else, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else ], !dbg !277
  %reqs19 = load i64, ptr %reqs, align 8, !dbg !278, !tbaa !11
  %ref = load ptr, ptr %reqs, align 8, !dbg !278, !tbaa !279
  %call20 = call i64 @detect_conflicts(ptr %ref), !dbg !278
  %conflicts = alloca i64, align 8, !dbg !278
  store i64 %call20, ptr %conflicts, align 8, !dbg !278
    #dbg_declare(ptr %conflicts, !258, !DIExpression(), !281)
  %call21 = call i64 @List.len(i64 %call20), !dbg !278
  %gt = icmp sgt i64 %call21, 0, !dbg !278
  %gt.i64 = zext i1 %gt to i64, !dbg !278
  %cond22 = trunc i64 %gt.i64 to i1, !dbg !278
  br i1 %cond22, label %then23, label %else24, !dbg !278

post.cont:                                        ; No predecessors!
  br label %merge, !dbg !277

then23:                                           ; preds = %merge
  %graph26 = load i64, ptr %graph, align 8, !dbg !278, !tbaa !11
  %s.ptr27 = inttoptr i64 %graph26 to ptr, !dbg !278
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !278
  %conflict_policy = load i64, ptr %field28, align 8, !dbg !278
  %eq29 = icmp eq i64 %conflict_policy, 0, !dbg !278
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !278
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !278
  br i1 %cond31, label %then32, label %else33, !dbg !278

else24:                                           ; preds = %merge
  br label %merge25, !dbg !282

merge25:                                          ; preds = %else24, %merge70
  %ifval78 = phi i64 [ %ifval77, %merge70 ], [ 0, %else24 ], !dbg !282
  %selected = alloca i64, align 8, !dbg !283
  %reqs79 = load i64, ptr %reqs, align 8, !dbg !283, !tbaa !11
  %ref80 = load ptr, ptr %reqs, align 8, !dbg !283, !tbaa !279
  %avail81 = load i64, ptr %avail, align 8, !dbg !283, !tbaa !11
  %ref82 = load ptr, ptr %avail, align 8, !dbg !283, !tbaa !279
  %call83 = call i64 @find_minimum_satisfying(ptr %ref80, ptr %ref82), !dbg !283
  store i64 %call83, ptr %selected, align 8, !dbg !283, !tbaa !11
    #dbg_declare(ptr %selected, !260, !DIExpression(), !284)
  %selected84 = load i64, ptr %selected, align 8, !dbg !283, !tbaa !11
  %streq = call i64 @str_eq(i64 %selected84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !283
  %cond85 = trunc i64 %streq to i1, !dbg !283
  br i1 %cond85, label %then86, label %else87, !dbg !283

then32:                                           ; preds = %then23
  %ci = alloca i64, align 8, !dbg !285
  store i64 0, ptr %ci, align 8, !dbg !285, !tbaa !11
    #dbg_declare(ptr %ci, !259, !DIExpression(), !286)
  br label %while.cond35, !dbg !287

else33:                                           ; preds = %then23
  br label %merge34, !dbg !282

merge34:                                          ; preds = %else33, %post.cont59
  %ifval60 = phi i64 [ 0, %post.cont59 ], [ 0, %else33 ], !dbg !282
  %graph61 = load i64, ptr %graph, align 8, !dbg !282, !tbaa !11
  %s.ptr62 = inttoptr i64 %graph61 to ptr, !dbg !282
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 4, !dbg !282
  %conflict_policy64 = load i64, ptr %field63, align 8, !dbg !282
  %eq65 = icmp eq i64 %conflict_policy64, 2, !dbg !282
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !282
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !282
  br i1 %cond67, label %then68, label %else69, !dbg !282

while.cond35:                                     ; preds = %while.body36, %then32
  %ci38 = load i64, ptr %ci, align 8, !dbg !287, !tbaa !11
  %call39 = call i64 @List.len(i64 %call20), !dbg !287
  %lt40 = icmp slt i64 %ci38, %call39, !dbg !287
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !287
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !287
  br i1 %cond42, label %while.body36, label %while.end37, !dbg !287

while.body36:                                     ; preds = %while.cond35
  %result43 = load i64, ptr %result, align 8, !dbg !287, !tbaa !11
  %s.ptr44 = inttoptr i64 %result43 to ptr, !dbg !287
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 3, !dbg !287
  %errors46 = load i64, ptr %field45, align 8, !dbg !287
  %istr47 = call i64 @__vela_i64_to_string(i64 %idx), !dbg !287
  %concat48 = call i64 @__vela_string_concat(i64 %istr47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !287
  %ci49 = load i64, ptr %ci, align 8, !dbg !287, !tbaa !11
  %idx50 = call i64 @List.__index(i64 %call20, i64 %ci49), !dbg !287
  %istr51 = call i64 @__vela_i64_to_string(i64 %idx50), !dbg !287
  %concat52 = call i64 @__vela_string_concat(i64 %concat48, i64 %istr51), !dbg !287
  %call53 = call i64 @List.push(i64 %errors46, i64 %concat52), !dbg !287
  %ci54 = load i64, ptr %ci, align 8, !dbg !288, !tbaa !11
  %add55 = add i64 %ci54, 1, !dbg !288
  store i64 %add55, ptr %ci, align 8, !dbg !288, !tbaa !11
  br label %while.cond35, !dbg !288

while.end37:                                      ; preds = %while.cond35
  %result56 = load i64, ptr %result, align 8, !dbg !289, !tbaa !11
  %s.ptr57 = inttoptr i64 %result56 to ptr, !dbg !289
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !289
  store i64 0, ptr %field58, align 8, !dbg !289
  br label %while.cond, !dbg !282

post.cont59:                                      ; No predecessors!
  br label %merge34, !dbg !282

then68:                                           ; preds = %merge34
  %result71 = load i64, ptr %result, align 8, !dbg !282, !tbaa !11
  %s.ptr72 = inttoptr i64 %result71 to ptr, !dbg !282
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 2, !dbg !282
  %warnings = load i64, ptr %field73, align 8, !dbg !282
  %istr74 = call i64 @__vela_i64_to_string(i64 %idx), !dbg !282
  %concat75 = call i64 @__vela_string_concat(i64 %istr74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !282
  %call76 = call i64 @List.push(i64 %warnings, i64 %concat75), !dbg !282
  br label %merge70, !dbg !282

else69:                                           ; preds = %merge34
  br label %merge70, !dbg !282

merge70:                                          ; preds = %else69, %then68
  %ifval77 = phi i64 [ %call76, %then68 ], [ 0, %else69 ], !dbg !282
  br label %merge25, !dbg !282

then86:                                           ; preds = %merge25
  %result89 = load i64, ptr %result, align 8, !dbg !283, !tbaa !11
  %s.ptr90 = inttoptr i64 %result89 to ptr, !dbg !283
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 3, !dbg !283
  %errors92 = load i64, ptr %field91, align 8, !dbg !283
  %istr93 = call i64 @__vela_i64_to_string(i64 %idx), !dbg !283
  %concat94 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %istr93), !dbg !283
  %call95 = call i64 @List.push(i64 %errors92, i64 %concat94), !dbg !283
  %result96 = load i64, ptr %result, align 8, !dbg !290, !tbaa !11
  %s.ptr97 = inttoptr i64 %result96 to ptr, !dbg !290
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 0, !dbg !290
  store i64 0, ptr %field98, align 8, !dbg !290
  br label %while.cond, !dbg !291

else87:                                           ; preds = %merge25
  br label %merge88, !dbg !291

merge88:                                          ; preds = %else87, %post.cont99
  %ifval100 = phi i64 [ 0, %post.cont99 ], [ 0, %else87 ], !dbg !291
  %reqs101 = load i64, ptr %reqs, align 8, !dbg !292, !tbaa !11
  %ref102 = load ptr, ptr %reqs, align 8, !dbg !292, !tbaa !279
  %selected103 = load i64, ptr %selected, align 8, !dbg !292, !tbaa !11
  %call104 = call i64 @apply_prefer(ptr %ref102, i64 %selected103), !dbg !292
  store i64 %call104, ptr %selected, align 8, !dbg !292, !tbaa !11
  %result105 = load i64, ptr %result, align 8, !dbg !292, !tbaa !11
  %s.ptr106 = inttoptr i64 %result105 to ptr, !dbg !292
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 1, !dbg !292
  %resolved = load i64, ptr %field107, align 8, !dbg !292
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !292
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !292
  store i64 %idx, ptr %field108, align 8, !dbg !292
  %selected109 = load i64, ptr %selected, align 8, !dbg !292, !tbaa !11
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !292
  store i64 %selected109, ptr %field110, align 8, !dbg !292
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !292
  store i64 0, ptr %field111, align 8, !dbg !292
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !292
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field112, align 8, !dbg !292
  %graph113 = load i64, ptr %graph, align 8, !dbg !292, !tbaa !11
  %s.ptr114 = inttoptr i64 %graph113 to ptr, !dbg !292
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 4, !dbg !292
  %conflict_policy116 = load i64, ptr %field115, align 8, !dbg !292
  %eq117 = icmp eq i64 %conflict_policy116, 2, !dbg !292
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !292
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !292
  store i64 %eq.i64118, ptr %field119, align 8, !dbg !292
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !292
  %call120 = call i64 @List.push(i64 %resolved, i64 %struct.i64), !dbg !292
  br label %while.cond, !dbg !292

post.cont99:                                      ; No predecessors!
  br label %merge88, !dbg !291
}

declare i64 @__vela_i64_to_string(i64)

define i64 @validate_resolution(i64 %0, i64 %1) !dbg !293 {
entry:
  %graph = alloca i64, align 8, !dbg !275
  store i64 %0, ptr %graph, align 8, !dbg !275
  %result = alloca i64, align 8, !dbg !275
  store i64 %1, ptr %result, align 8, !dbg !275
  %i = alloca i64, align 8, !dbg !299
  store i64 0, ptr %i, align 8, !dbg !299, !tbaa !11
    #dbg_declare(ptr %i, !295, !DIExpression(), !300)
  br label %while.cond, !dbg !301

while.cond:                                       ; preds = %while.end14, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !301, !tbaa !11
  %result2 = load i64, ptr %result, align 8, !dbg !301, !tbaa !11
  %s.ptr = inttoptr i64 %result2 to ptr, !dbg !301
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !301
  %resolved = load i64, ptr %field, align 8, !dbg !301
  %call = call i64 @List.len(i64 %resolved), !dbg !301
  %lt = icmp slt i64 %i1, %call, !dbg !301
  %lt.i64 = zext i1 %lt to i64, !dbg !301
  %cond = trunc i64 %lt.i64 to i1, !dbg !301
  br i1 %cond, label %while.body, label %while.end, !dbg !301

while.body:                                       ; preds = %while.cond
  %result3 = load i64, ptr %result, align 8, !dbg !302, !tbaa !11
  %s.ptr4 = inttoptr i64 %result3 to ptr, !dbg !302
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !302
  %resolved6 = load i64, ptr %field5, align 8, !dbg !302
  %i7 = load i64, ptr %i, align 8, !dbg !302, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %resolved6, i64 %i7), !dbg !302
  %dep = alloca i64, align 8, !dbg !302
  store i64 %tget, ptr %dep, align 8, !dbg !302
    #dbg_declare(ptr %dep, !296, !DIExpression(), !303)
  %graph8 = load i64, ptr %graph, align 8, !dbg !304, !tbaa !11
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !304
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !304
  %package_name = load i64, ptr %field10, align 8, !dbg !304
  %call11 = call i64 @collect_reqs(i64 %graph8, i64 %package_name), !dbg !304
  %reqs = alloca i64, align 8, !dbg !304
  store i64 %call11, ptr %reqs, align 8, !dbg !304
    #dbg_declare(ptr %reqs, !297, !DIExpression(), !305)
  %j = alloca i64, align 8, !dbg !306
  store i64 0, ptr %j, align 8, !dbg !306, !tbaa !11
    #dbg_declare(ptr %j, !298, !DIExpression(), !307)
  br label %while.cond12, !dbg !308

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !309

while.cond12:                                     ; preds = %merge52, %while.body
  %j15 = load i64, ptr %j, align 8, !dbg !308, !tbaa !11
  %call16 = call i64 @List.len(i64 %call11), !dbg !308
  %lt17 = icmp slt i64 %j15, %call16, !dbg !308
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !308
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !308
  br i1 %cond19, label %while.body13, label %while.end14, !dbg !308

while.body13:                                     ; preds = %while.cond12
  %j20 = load i64, ptr %j, align 8, !dbg !308, !tbaa !11
  %idx = call i64 @List.__index(i64 %call11, i64 %j20), !dbg !308
  %fget = call i64 @DepRequirement.__field_get_kind(i64 %idx), !dbg !308
  %eq = icmp eq i64 %fget, 0, !dbg !308
  %eq.i64 = zext i1 %eq to i64, !dbg !308
  %cond21 = trunc i64 %eq.i64 to i1, !dbg !308
  br i1 %cond21, label %then, label %else, !dbg !308

while.end14:                                      ; preds = %while.cond12
  %i74 = load i64, ptr %i, align 8, !dbg !310, !tbaa !11
  %add75 = add i64 %i74, 1, !dbg !310
  store i64 %add75, ptr %i, align 8, !dbg !310, !tbaa !11
  br label %while.cond, !dbg !310

then:                                             ; preds = %while.body13
  %s.ptr22 = inttoptr i64 %tget to ptr, !dbg !308
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !308
  %version = load i64, ptr %field23, align 8, !dbg !308
  %j24 = load i64, ptr %j, align 8, !dbg !308, !tbaa !11
  %idx25 = call i64 @List.__index(i64 %call11, i64 %j24), !dbg !308
  %fget26 = call i64 @DepRequirement.__field_get_version_req(i64 %idx25), !dbg !308
  %call27 = call i64 @satisfies_req(i64 %version, i64 %fget26), !dbg !308
  %not.cmp = icmp eq i64 %call27, 0, !dbg !308
  %not = zext i1 %not.cmp to i64, !dbg !308
  %cond28 = trunc i64 %not to i1, !dbg !308
  br i1 %cond28, label %then29, label %else30, !dbg !308

else:                                             ; preds = %while.body13
  br label %merge, !dbg !311

merge:                                            ; preds = %else, %merge31
  %ifval = phi i64 [ 0, %merge31 ], [ 0, %else ], !dbg !311
  %j44 = load i64, ptr %j, align 8, !dbg !311, !tbaa !11
  %idx45 = call i64 @List.__index(i64 %call11, i64 %j44), !dbg !311
  %fget46 = call i64 @DepRequirement.__field_get_kind(i64 %idx45), !dbg !311
  %eq47 = icmp eq i64 %fget46, 3, !dbg !311
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !311
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !311
  br i1 %cond49, label %then50, label %else51, !dbg !311

then29:                                           ; preds = %then
  %s.ptr32 = inttoptr i64 %tget to ptr, !dbg !311
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !311
  %package_name34 = load i64, ptr %field33, align 8, !dbg !311
  %concat = call i64 @__vela_string_concat(i64 %package_name34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !311
  %s.ptr35 = inttoptr i64 %tget to ptr, !dbg !311
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !311
  %version37 = load i64, ptr %field36, align 8, !dbg !311
  %concat38 = call i64 @__vela_string_concat(i64 %concat, i64 %version37), !dbg !311
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !311
  %j40 = load i64, ptr %j, align 8, !dbg !311, !tbaa !11
  %idx41 = call i64 @List.__index(i64 %call11, i64 %j40), !dbg !311
  %fget42 = call i64 @DepRequirement.__field_get_version_req(i64 %idx41), !dbg !311
  %istr = call i64 @__vela_i64_to_string(i64 %fget42), !dbg !311
  %concat43 = call i64 @__vela_string_concat(i64 %concat39, i64 %istr), !dbg !311
  ret i64 %concat43, !dbg !311

else30:                                           ; preds = %then
  br label %merge31, !dbg !311

merge31:                                          ; preds = %else30
  br label %merge, !dbg !311

then50:                                           ; preds = %merge
  %s.ptr53 = inttoptr i64 %tget to ptr, !dbg !311
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !311
  %version55 = load i64, ptr %field54, align 8, !dbg !311
  %j56 = load i64, ptr %j, align 8, !dbg !311, !tbaa !11
  %idx57 = call i64 @List.__index(i64 %call11, i64 %j56), !dbg !311
  %fget58 = call i64 @DepRequirement.__field_get_version_req(i64 %idx57), !dbg !311
  %streq = call i64 @str_eq(i64 %version55, i64 %fget58), !dbg !311
  %cond59 = trunc i64 %streq to i1, !dbg !311
  br i1 %cond59, label %then60, label %else61, !dbg !311

else51:                                           ; preds = %merge
  br label %merge52, !dbg !312

merge52:                                          ; preds = %else51, %merge62
  %ifval72 = phi i64 [ 0, %merge62 ], [ 0, %else51 ], !dbg !312
  %j73 = load i64, ptr %j, align 8, !dbg !313, !tbaa !11
  %add = add i64 %j73, 1, !dbg !313
  store i64 %add, ptr %j, align 8, !dbg !313, !tbaa !11
  br label %while.cond12, !dbg !313

then60:                                           ; preds = %then50
  %s.ptr63 = inttoptr i64 %tget to ptr, !dbg !312
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !312
  %package_name65 = load i64, ptr %field64, align 8, !dbg !312
  %concat66 = call i64 @__vela_string_concat(i64 %package_name65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !312
  %s.ptr67 = inttoptr i64 %tget to ptr, !dbg !312
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !312
  %version69 = load i64, ptr %field68, align 8, !dbg !312
  %concat70 = call i64 @__vela_string_concat(i64 %concat66, i64 %version69), !dbg !312
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !312
  ret i64 %concat71, !dbg !312

else61:                                           ; preds = %then50
  br label %merge62, !dbg !312

merge62:                                          ; preds = %else61
  br label %merge52, !dbg !312
}

define i64 @format_resolution_report(i64 %0) !dbg !314 {
entry:
  %result = alloca i64, align 8, !dbg !309
  store i64 %0, ptr %result, align 8, !dbg !309
  %out = alloca i64, align 8, !dbg !320
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !320, !tbaa !11
    #dbg_declare(ptr %out, !316, !DIExpression(), !321)
  %result1 = load i64, ptr %result, align 8, !dbg !320, !tbaa !11
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !320
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !320
  %success = load i64, ptr %field, align 8, !dbg !320
  %cond = trunc i64 %success to i1, !dbg !320
  br i1 %cond, label %then, label %else, !dbg !320

then:                                             ; preds = %entry
  %out2 = load i64, ptr %out, align 8, !dbg !322, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !322
  store i64 %concat, ptr %out, align 8, !dbg !322, !tbaa !11
  br label %merge, !dbg !322

else:                                             ; preds = %entry
  %out3 = load i64, ptr %out, align 8, !dbg !323, !tbaa !11
  %concat4 = call i64 @__vela_string_concat(i64 %out3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !323
  store i64 %concat4, ptr %out, align 8, !dbg !323, !tbaa !11
  br label %merge, !dbg !323

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ %concat4, %else ], !dbg !323
  %i = alloca i64, align 8, !dbg !324
  store i64 0, ptr %i, align 8, !dbg !324, !tbaa !11
    #dbg_declare(ptr %i, !317, !DIExpression(), !325)
  br label %while.cond, !dbg !326

while.cond:                                       ; preds = %while.body, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !326, !tbaa !11
  %result6 = load i64, ptr %result, align 8, !dbg !326, !tbaa !11
  %s.ptr7 = inttoptr i64 %result6 to ptr, !dbg !326
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !326
  %resolved = load i64, ptr %field8, align 8, !dbg !326
  %call = call i64 @List.len(i64 %resolved), !dbg !326
  %lt = icmp slt i64 %i5, %call, !dbg !326
  %lt.i64 = zext i1 %lt to i64, !dbg !326
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !326
  br i1 %cond9, label %while.body, label %while.end, !dbg !326

while.body:                                       ; preds = %while.cond
  %result10 = load i64, ptr %result, align 8, !dbg !327, !tbaa !11
  %s.ptr11 = inttoptr i64 %result10 to ptr, !dbg !327
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !327
  %resolved13 = load i64, ptr %field12, align 8, !dbg !327
  %i14 = load i64, ptr %i, align 8, !dbg !327, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %resolved13, i64 %i14), !dbg !327
  %d = alloca i64, align 8, !dbg !327
  store i64 %tget, ptr %d, align 8, !dbg !327
    #dbg_declare(ptr %d, !318, !DIExpression(), !328)
  %out15 = load i64, ptr %out, align 8, !dbg !329, !tbaa !11
  %concat16 = call i64 @__vela_string_concat(i64 %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !329
  %s.ptr17 = inttoptr i64 %tget to ptr, !dbg !329
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !329
  %package_name = load i64, ptr %field18, align 8, !dbg !329
  %concat19 = call i64 @__vela_string_concat(i64 %concat16, i64 %package_name), !dbg !329
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !329
  %s.ptr21 = inttoptr i64 %tget to ptr, !dbg !329
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !329
  %version = load i64, ptr %field22, align 8, !dbg !329
  %concat23 = call i64 @__vela_string_concat(i64 %concat20, i64 %version), !dbg !329
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !329
  store i64 %concat24, ptr %out, align 8, !dbg !329, !tbaa !11
  %i25 = load i64, ptr %i, align 8, !dbg !330, !tbaa !11
  %add = add i64 %i25, 1, !dbg !330
  store i64 %add, ptr %i, align 8, !dbg !330, !tbaa !11
  br label %while.cond, !dbg !330

while.end:                                        ; preds = %while.cond
  %result26 = load i64, ptr %result, align 8, !dbg !330, !tbaa !11
  %s.ptr27 = inttoptr i64 %result26 to ptr, !dbg !330
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !330
  %errors = load i64, ptr %field28, align 8, !dbg !330
  %call29 = call i64 @List.len(i64 %errors), !dbg !330
  %gt = icmp sgt i64 %call29, 0, !dbg !330
  %gt.i64 = zext i1 %gt to i64, !dbg !330
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !330
  br i1 %cond30, label %then31, label %else32, !dbg !330

then31:                                           ; preds = %while.end
  %out34 = load i64, ptr %out, align 8, !dbg !331, !tbaa !11
  %concat35 = call i64 @__vela_string_concat(i64 %out34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !331
  store i64 %concat35, ptr %out, align 8, !dbg !331, !tbaa !11
  %j = alloca i64, align 8, !dbg !332
  store i64 0, ptr %j, align 8, !dbg !332, !tbaa !11
    #dbg_declare(ptr %j, !319, !DIExpression(), !333)
  br label %while.cond36, !dbg !334

else32:                                           ; preds = %while.end
  br label %merge33, !dbg !335

merge33:                                          ; preds = %else32, %while.end38
  %ifval60 = phi i64 [ 0, %while.end38 ], [ 0, %else32 ], !dbg !335
  %out61 = load i64, ptr %out, align 8, !dbg !336, !tbaa !11
  ret i64 %out61, !dbg !336

while.cond36:                                     ; preds = %while.body37, %then31
  %j39 = load i64, ptr %j, align 8, !dbg !334, !tbaa !11
  %result40 = load i64, ptr %result, align 8, !dbg !334, !tbaa !11
  %s.ptr41 = inttoptr i64 %result40 to ptr, !dbg !334
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !334
  %errors43 = load i64, ptr %field42, align 8, !dbg !334
  %call44 = call i64 @List.len(i64 %errors43), !dbg !334
  %lt45 = icmp slt i64 %j39, %call44, !dbg !334
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !334
  %cond47 = trunc i64 %lt.i6446 to i1, !dbg !334
  br i1 %cond47, label %while.body37, label %while.end38, !dbg !334

while.body37:                                     ; preds = %while.cond36
  %out48 = load i64, ptr %out, align 8, !dbg !337, !tbaa !11
  %concat49 = call i64 @__vela_string_concat(i64 %out48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !337
  %result50 = load i64, ptr %result, align 8, !dbg !337, !tbaa !11
  %s.ptr51 = inttoptr i64 %result50 to ptr, !dbg !337
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !337
  %errors53 = load i64, ptr %field52, align 8, !dbg !337
  %j54 = load i64, ptr %j, align 8, !dbg !337, !tbaa !11
  %tget55 = call i64 @__typed_list_get_8(i64 %errors53, i64 %j54), !dbg !337
  %istr = call i64 @__vela_i64_to_string(i64 %tget55), !dbg !337
  %concat56 = call i64 @__vela_string_concat(i64 %concat49, i64 %istr), !dbg !337
  %concat57 = call i64 @__vela_string_concat(i64 %concat56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !337
  store i64 %concat57, ptr %out, align 8, !dbg !337, !tbaa !11
  %j58 = load i64, ptr %j, align 8, !dbg !335, !tbaa !11
  %add59 = add i64 %j58, 1, !dbg !335
  store i64 %add59, ptr %j, align 8, !dbg !335, !tbaa !11
  br label %while.cond36, !dbg !335

while.end38:                                      ; preds = %while.cond36
  br label %merge33, !dbg !335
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
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 5, column: 28, scope: !2)
!16 = !DILocation(line: 6, column: 40, scope: !2)
!17 = !DILocation(line: 7, column: 5, scope: !2)
!18 = !DILocation(line: 7, scope: !2)
!19 = !DILocation(line: 8, column: 5, scope: !2)
!20 = !DILocation(line: 8, scope: !2)
!21 = !DILocation(line: 9, column: 5, scope: !2)
!22 = !DILocation(line: 10, column: 9, scope: !2)
!23 = !DILocation(line: 10, scope: !2)
!24 = !DILocation(line: 11, column: 9, scope: !2)
!25 = !DILocation(line: 11, scope: !2)
!26 = !DILocation(line: 12, column: 9, scope: !2)
!27 = !DILocation(line: 19, column: 5, scope: !2)
!28 = !DILocation(line: 14, column: 15, scope: !2)
!29 = !DILocation(line: 13, column: 50, scope: !2)
!30 = !DILocation(line: 16, column: 17, scope: !2)
!31 = !DILocation(line: 17, column: 11, scope: !2)
!32 = distinct !DISubprogram(name: "create_dep_graph", linkageName: "create_dep_graph", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 61, column: 5, scope: !32)
!34 = distinct !DISubprogram(name: "create_resolution_result", linkageName: "create_resolution_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 72, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "add_requirement", linkageName: "add_requirement", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = distinct !DISubprogram(name: "add_available", linkageName: "add_available", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = distinct !DISubprogram(name: "parse_ver", linkageName: "parse_ver", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41, !42}
!40 = !DILocalVariable(name: "parts", scope: !38, file: !1, line: 87, type: !7)
!41 = !DILocalVariable(name: "cur", scope: !38, file: !1, line: 88, type: !7)
!42 = !DILocalVariable(name: "ch", scope: !38, file: !1, line: 90, type: !7)
!43 = !DILocation(line: 87, column: 5, scope: !38)
!44 = !DILocation(line: 87, scope: !38)
!45 = !DILocation(line: 88, column: 5, scope: !38)
!46 = !DILocation(line: 88, scope: !38)
!47 = !DILocation(line: 89, column: 5, scope: !38)
!48 = !DILocation(line: 90, column: 9, scope: !38)
!49 = !DILocation(line: 90, scope: !38)
!50 = !DILocation(line: 93, column: 41, scope: !38)
!51 = !DILocation(line: 96, column: 5, scope: !38)
!52 = !DILocation(line: 92, column: 27, scope: !38)
!53 = distinct !DISubprogram(name: "compare_ver_str", linkageName: "compare_ver_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57, !58, !59}
!55 = !DILocalVariable(name: "pa", scope: !53, file: !1, line: 99, type: !7)
!56 = !DILocalVariable(name: "pb", scope: !53, file: !1, line: 100, type: !7)
!57 = !DILocalVariable(name: "i", scope: !53, file: !1, line: 101, type: !7)
!58 = !DILocalVariable(name: "va", scope: !53, file: !1, line: 103, type: !7)
!59 = !DILocalVariable(name: "vb", scope: !53, file: !1, line: 104, type: !7)
!60 = !DILocation(line: 99, column: 5, scope: !53)
!61 = !DILocation(line: 99, scope: !53)
!62 = !DILocation(line: 100, column: 5, scope: !53)
!63 = !DILocation(line: 100, scope: !53)
!64 = !DILocation(line: 101, column: 5, scope: !53)
!65 = !DILocation(line: 101, scope: !53)
!66 = !DILocation(line: 102, column: 5, scope: !53)
!67 = !DILocation(line: 103, column: 9, scope: !53)
!68 = !DILocation(line: 109, column: 5, scope: !53)
!69 = !DILocation(line: 103, scope: !53)
!70 = !DILocation(line: 104, column: 9, scope: !53)
!71 = !DILocation(line: 104, scope: !53)
!72 = !DILocation(line: 105, column: 22, scope: !53)
!73 = !DILocation(line: 106, column: 22, scope: !53)
!74 = !DILocation(line: 107, column: 11, scope: !53)
!75 = distinct !DISubprogram(name: "satisfies_caret", linkageName: "satisfies_caret", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "vp", scope: !75, file: !1, line: 113, type: !7)
!78 = !DILocalVariable(name: "tp", scope: !75, file: !1, line: 114, type: !7)
!79 = !DILocation(line: 113, column: 5, scope: !75)
!80 = !DILocation(line: 113, scope: !75)
!81 = !DILocation(line: 114, column: 5, scope: !75)
!82 = !DILocation(line: 114, scope: !75)
!83 = !DILocation(line: 115, column: 23, scope: !75)
!84 = !DILocation(line: 116, column: 23, scope: !75)
!85 = !DILocation(line: 117, column: 43, scope: !75)
!86 = !DILocation(line: 118, column: 20, scope: !75)
!87 = !DILocation(line: 119, column: 20, scope: !75)
!88 = !DILocation(line: 120, column: 20, scope: !75)
!89 = !DILocation(line: 121, column: 20, scope: !75)
!90 = !DILocation(line: 122, column: 5, scope: !75)
!91 = distinct !DISubprogram(name: "satisfies_tilde", linkageName: "satisfies_tilde", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "vp", scope: !91, file: !1, line: 126, type: !7)
!94 = !DILocalVariable(name: "tp", scope: !91, file: !1, line: 127, type: !7)
!95 = !DILocation(line: 126, column: 5, scope: !91)
!96 = !DILocation(line: 126, scope: !91)
!97 = !DILocation(line: 127, column: 5, scope: !91)
!98 = !DILocation(line: 127, scope: !91)
!99 = !DILocation(line: 128, column: 23, scope: !91)
!100 = !DILocation(line: 129, column: 23, scope: !91)
!101 = !DILocation(line: 130, column: 43, scope: !91)
!102 = !DILocation(line: 131, column: 25, scope: !91)
!103 = !DILocation(line: 132, column: 5, scope: !91)
!104 = distinct !DISubprogram(name: "satisfies_req", linkageName: "satisfies_req", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106}
!106 = !DILocalVariable(name: "first", scope: !104, file: !1, line: 136, type: !7)
!107 = !DILocation(line: 135, column: 25, scope: !104)
!108 = !DILocation(line: 136, column: 5, scope: !104)
!109 = !DILocation(line: 136, scope: !104)
!110 = !DILocation(line: 139, column: 9, scope: !104)
!111 = !DILocation(line: 138, column: 28, scope: !104)
!112 = !DILocation(line: 143, column: 9, scope: !104)
!113 = !DILocation(line: 142, column: 28, scope: !104)
!114 = !DILocation(line: 149, column: 9, scope: !104)
!115 = !DILocation(line: 147, column: 31, scope: !104)
!116 = !DILocation(line: 155, column: 9, scope: !104)
!117 = !DILocation(line: 153, column: 31, scope: !104)
!118 = !DILocation(line: 157, column: 22, scope: !104)
!119 = !DILocation(line: 158, column: 5, scope: !104)
!120 = distinct !DISubprogram(name: "collect_available", linkageName: "collect_available", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123}
!122 = !DILocalVariable(name: "result", scope: !120, file: !1, line: 161, type: !7)
!123 = !DILocalVariable(name: "i", scope: !120, file: !1, line: 162, type: !7)
!124 = !DILocation(line: 161, column: 5, scope: !120)
!125 = !DILocation(line: 161, scope: !120)
!126 = !DILocation(line: 162, column: 5, scope: !120)
!127 = !DILocation(line: 162, scope: !120)
!128 = !DILocation(line: 163, column: 5, scope: !120)
!129 = !DILocation(line: 167, column: 5, scope: !120)
!130 = !DILocation(line: 165, column: 11, scope: !120)
!131 = distinct !DISubprogram(name: "collect_reqs", linkageName: "collect_reqs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134}
!133 = !DILocalVariable(name: "result", scope: !131, file: !1, line: 170, type: !7)
!134 = !DILocalVariable(name: "i", scope: !131, file: !1, line: 171, type: !7)
!135 = !DILocation(line: 170, column: 5, scope: !131)
!136 = !DILocation(line: 170, scope: !131)
!137 = !DILocation(line: 171, column: 5, scope: !131)
!138 = !DILocation(line: 171, scope: !131)
!139 = !DILocation(line: 172, column: 5, scope: !131)
!140 = !DILocation(line: 176, column: 5, scope: !131)
!141 = !DILocation(line: 174, column: 11, scope: !131)
!142 = distinct !DISubprogram(name: "unique_packages", linkageName: "unique_packages", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145, !146, !147, !148}
!144 = !DILocalVariable(name: "result", scope: !142, file: !1, line: 179, type: !7)
!145 = !DILocalVariable(name: "i", scope: !142, file: !1, line: 180, type: !7)
!146 = !DILocalVariable(name: "name", scope: !142, file: !1, line: 182, type: !7)
!147 = !DILocalVariable(name: "found", scope: !142, file: !1, line: 183, type: !7)
!148 = !DILocalVariable(name: "j", scope: !142, file: !1, line: 184, type: !7)
!149 = !DILocation(line: 179, column: 5, scope: !142)
!150 = !DILocation(line: 179, scope: !142)
!151 = !DILocation(line: 180, column: 5, scope: !142)
!152 = !DILocation(line: 180, scope: !142)
!153 = !DILocation(line: 181, column: 5, scope: !142)
!154 = !DILocation(line: 182, column: 9, scope: !142)
!155 = !DILocation(line: 182, scope: !142)
!156 = !DILocation(line: 183, column: 9, scope: !142)
!157 = !DILocation(line: 183, scope: !142)
!158 = !DILocation(line: 184, column: 9, scope: !142)
!159 = !DILocation(line: 184, scope: !142)
!160 = !DILocation(line: 185, column: 9, scope: !142)
!161 = !DILocation(line: 192, column: 5, scope: !142)
!162 = !DILocation(line: 187, column: 15, scope: !142)
!163 = !DILocation(line: 186, column: 42, scope: !142)
!164 = !DILocation(line: 190, column: 11, scope: !142)
!165 = distinct !DISubprogram(name: "find_minimum_satisfying", linkageName: "find_minimum_satisfying", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !166)
!166 = !{!167, !168, !169, !170, !171, !172}
!167 = !DILocalVariable(name: "best", scope: !165, file: !1, line: 195, type: !7)
!168 = !DILocalVariable(name: "i", scope: !165, file: !1, line: 196, type: !7)
!169 = !DILocalVariable(name: "ver", scope: !165, file: !1, line: 198, type: !7)
!170 = !DILocalVariable(name: "ok", scope: !165, file: !1, line: 199, type: !7)
!171 = !DILocalVariable(name: "j", scope: !165, file: !1, line: 200, type: !7)
!172 = !DILocalVariable(name: "req", scope: !165, file: !1, line: 202, type: !7)
!173 = !DILocation(line: 195, column: 5, scope: !165)
!174 = !DILocation(line: 195, scope: !165)
!175 = !DILocation(line: 196, column: 5, scope: !165)
!176 = !DILocation(line: 196, scope: !165)
!177 = !DILocation(line: 197, column: 5, scope: !165)
!178 = !DILocation(line: 198, column: 9, scope: !165)
!179 = !DILocation(line: 198, scope: !165)
!180 = !DILocation(line: 199, column: 9, scope: !165)
!181 = !DILocation(line: 199, scope: !165)
!182 = !DILocation(line: 200, column: 9, scope: !165)
!183 = !DILocation(line: 200, scope: !165)
!184 = !DILocation(line: 201, column: 9, scope: !165)
!185 = !DILocation(line: 214, column: 5, scope: !165)
!186 = !DILocation(line: 202, column: 13, scope: !165)
!187 = !DILocation(line: 202, scope: !165)
!188 = !DILocation(line: 206, column: 15, scope: !165)
!189 = !DILocation(line: 203, column: 76, scope: !165)
!190 = !DILocation(line: 204, column: 94, scope: !165)
!191 = !DILocation(line: 205, column: 95, scope: !165)
!192 = !DILocation(line: 210, column: 61, scope: !165)
!193 = !DILocation(line: 212, column: 11, scope: !165)
!194 = !DILocation(line: 209, column: 34, scope: !165)
!195 = distinct !DISubprogram(name: "apply_strictly", linkageName: "apply_strictly", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197}
!197 = !DILocalVariable(name: "i", scope: !195, file: !1, line: 217, type: !7)
!198 = !DILocation(line: 217, column: 5, scope: !195)
!199 = !DILocation(line: 217, scope: !195)
!200 = !DILocation(line: 218, column: 5, scope: !195)
!201 = !DILocation(line: 224, column: 5, scope: !195)
!202 = !DILocation(line: 220, column: 73, scope: !195)
!203 = !DILocation(line: 222, column: 11, scope: !195)
!204 = distinct !DISubprogram(name: "apply_rejects", linkageName: "apply_rejects", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206}
!206 = !DILocalVariable(name: "i", scope: !204, file: !1, line: 227, type: !7)
!207 = !DILocation(line: 227, column: 5, scope: !204)
!208 = !DILocation(line: 227, scope: !204)
!209 = !DILocation(line: 228, column: 5, scope: !204)
!210 = !DILocation(line: 232, column: 5, scope: !204)
!211 = !DILocation(line: 229, column: 36, scope: !204)
!212 = !DILocation(line: 230, column: 11, scope: !204)
!213 = distinct !DISubprogram(name: "apply_prefer", linkageName: "apply_prefer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215}
!215 = !DILocalVariable(name: "i", scope: !213, file: !1, line: 235, type: !7)
!216 = !DILocation(line: 235, column: 5, scope: !213)
!217 = !DILocation(line: 235, scope: !213)
!218 = !DILocation(line: 236, column: 5, scope: !213)
!219 = !DILocation(line: 242, column: 5, scope: !213)
!220 = !DILocation(line: 238, column: 70, scope: !213)
!221 = !DILocation(line: 240, column: 11, scope: !213)
!222 = distinct !DISubprogram(name: "detect_conflicts", linkageName: "detect_conflicts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224, !225, !226, !227, !228, !229, !230}
!224 = !DILocalVariable(name: "conflicts", scope: !222, file: !1, line: 245, type: !7)
!225 = !DILocalVariable(name: "i", scope: !222, file: !1, line: 246, type: !7)
!226 = !DILocalVariable(name: "j", scope: !222, file: !1, line: 248, type: !7)
!227 = !DILocalVariable(name: "ri", scope: !222, file: !1, line: 252, type: !7)
!228 = !DILocalVariable(name: "rj", scope: !222, file: !1, line: 253, type: !7)
!229 = !DILocalVariable(name: "pi", scope: !222, file: !1, line: 255, type: !7)
!230 = !DILocalVariable(name: "pj", scope: !222, file: !1, line: 256, type: !7)
!231 = !DILocation(line: 245, column: 5, scope: !222)
!232 = !DILocation(line: 245, scope: !222)
!233 = !DILocation(line: 246, column: 5, scope: !222)
!234 = !DILocation(line: 246, scope: !222)
!235 = !DILocation(line: 247, column: 5, scope: !222)
!236 = !DILocation(line: 248, column: 9, scope: !222)
!237 = !DILocation(line: 248, scope: !222)
!238 = !DILocation(line: 249, column: 9, scope: !222)
!239 = !DILocation(line: 267, column: 5, scope: !222)
!240 = !DILocation(line: 265, column: 11, scope: !222)
!241 = !DILocation(line: 256, column: 25, scope: !222)
!242 = !DILocation(line: 263, column: 15, scope: !222)
!243 = !DILocation(line: 252, column: 21, scope: !222)
!244 = !DILocation(line: 252, scope: !222)
!245 = !DILocation(line: 253, column: 21, scope: !222)
!246 = !DILocation(line: 253, scope: !222)
!247 = !DILocation(line: 255, column: 25, scope: !222)
!248 = !DILocation(line: 255, scope: !222)
!249 = !DILocation(line: 256, scope: !222)
!250 = distinct !DISubprogram(name: "resolve_all", linkageName: "resolve_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255, !256, !257, !258, !259, !260}
!252 = !DILocalVariable(name: "result", scope: !250, file: !1, line: 270, type: !7)
!253 = !DILocalVariable(name: "pkgs", scope: !250, file: !1, line: 271, type: !7)
!254 = !DILocalVariable(name: "i", scope: !250, file: !1, line: 272, type: !7)
!255 = !DILocalVariable(name: "pkg", scope: !250, file: !1, line: 274, type: !7)
!256 = !DILocalVariable(name: "reqs", scope: !250, file: !1, line: 276, type: !7)
!257 = !DILocalVariable(name: "avail", scope: !250, file: !1, line: 277, type: !7)
!258 = !DILocalVariable(name: "conflicts", scope: !250, file: !1, line: 283, type: !7)
!259 = !DILocalVariable(name: "ci", scope: !250, file: !1, line: 286, type: !7)
!260 = !DILocalVariable(name: "selected", scope: !250, file: !1, line: 298, type: !7)
!261 = !DILocation(line: 270, column: 5, scope: !250)
!262 = !DILocation(line: 270, scope: !250)
!263 = !DILocation(line: 271, column: 5, scope: !250)
!264 = !DILocation(line: 271, scope: !250)
!265 = !DILocation(line: 272, column: 5, scope: !250)
!266 = !DILocation(line: 272, scope: !250)
!267 = !DILocation(line: 273, column: 5, scope: !250)
!268 = !DILocation(line: 274, column: 9, scope: !250)
!269 = !DILocation(line: 274, scope: !250)
!270 = !DILocation(line: 275, column: 11, scope: !250)
!271 = !DILocation(line: 276, column: 9, scope: !250)
!272 = !DILocation(line: 276, scope: !250)
!273 = !DILocation(line: 277, column: 9, scope: !250)
!274 = !DILocation(line: 277, scope: !250)
!275 = !DILocation(line: 307, column: 5, scope: !250)
!276 = !DILocation(line: 280, column: 28, scope: !250)
!277 = !DILocation(line: 281, column: 13, scope: !250)
!278 = !DILocation(line: 283, column: 9, scope: !250)
!279 = !{!280, !280, i64 0}
!280 = !{!"vela_ptr", !13, i64 0}
!281 = !DILocation(line: 283, scope: !250)
!282 = !DILocation(line: 292, column: 17, scope: !250)
!283 = !DILocation(line: 298, column: 9, scope: !250)
!284 = !DILocation(line: 298, scope: !250)
!285 = !DILocation(line: 286, column: 17, scope: !250)
!286 = !DILocation(line: 286, scope: !250)
!287 = !DILocation(line: 287, column: 17, scope: !250)
!288 = !DILocation(line: 289, column: 24, scope: !250)
!289 = !DILocation(line: 291, column: 32, scope: !250)
!290 = !DILocation(line: 301, column: 28, scope: !250)
!291 = !DILocation(line: 302, column: 13, scope: !250)
!292 = !DILocation(line: 304, column: 18, scope: !250)
!293 = distinct !DISubprogram(name: "validate_resolution", linkageName: "validate_resolution", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !294)
!294 = !{!295, !296, !297, !298}
!295 = !DILocalVariable(name: "i", scope: !293, file: !1, line: 310, type: !7)
!296 = !DILocalVariable(name: "dep", scope: !293, file: !1, line: 312, type: !7)
!297 = !DILocalVariable(name: "reqs", scope: !293, file: !1, line: 313, type: !7)
!298 = !DILocalVariable(name: "j", scope: !293, file: !1, line: 314, type: !7)
!299 = !DILocation(line: 310, column: 5, scope: !293)
!300 = !DILocation(line: 310, scope: !293)
!301 = !DILocation(line: 311, column: 5, scope: !293)
!302 = !DILocation(line: 312, column: 9, scope: !293)
!303 = !DILocation(line: 312, scope: !293)
!304 = !DILocation(line: 313, column: 9, scope: !293)
!305 = !DILocation(line: 313, scope: !293)
!306 = !DILocation(line: 314, column: 9, scope: !293)
!307 = !DILocation(line: 314, scope: !293)
!308 = !DILocation(line: 315, column: 9, scope: !293)
!309 = !DILocation(line: 328, column: 5, scope: !293)
!310 = !DILocation(line: 326, column: 11, scope: !293)
!311 = !DILocation(line: 318, column: 21, scope: !293)
!312 = !DILocation(line: 322, column: 57, scope: !293)
!313 = !DILocation(line: 324, column: 15, scope: !293)
!314 = distinct !DISubprogram(name: "format_resolution_report", linkageName: "format_resolution_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !315)
!315 = !{!316, !317, !318, !319}
!316 = !DILocalVariable(name: "out", scope: !314, file: !1, line: 331, type: !7)
!317 = !DILocalVariable(name: "i", scope: !314, file: !1, line: 333, type: !7)
!318 = !DILocalVariable(name: "d", scope: !314, file: !1, line: 335, type: !7)
!319 = !DILocalVariable(name: "j", scope: !314, file: !1, line: 341, type: !7)
!320 = !DILocation(line: 331, column: 5, scope: !314)
!321 = !DILocation(line: 331, scope: !314)
!322 = !DILocation(line: 332, column: 29, scope: !314)
!323 = !DILocation(line: 332, column: 69, scope: !314)
!324 = !DILocation(line: 333, column: 5, scope: !314)
!325 = !DILocation(line: 333, scope: !314)
!326 = !DILocation(line: 334, column: 5, scope: !314)
!327 = !DILocation(line: 335, column: 9, scope: !314)
!328 = !DILocation(line: 335, scope: !314)
!329 = !DILocation(line: 336, column: 13, scope: !314)
!330 = !DILocation(line: 337, column: 11, scope: !314)
!331 = !DILocation(line: 340, column: 13, scope: !314)
!332 = !DILocation(line: 341, column: 9, scope: !314)
!333 = !DILocation(line: 341, scope: !314)
!334 = !DILocation(line: 342, column: 9, scope: !314)
!335 = !DILocation(line: 344, column: 15, scope: !314)
!336 = !DILocation(line: 347, column: 5, scope: !314)
!337 = !DILocation(line: 343, column: 17, scope: !314)
