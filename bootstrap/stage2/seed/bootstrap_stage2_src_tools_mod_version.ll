; ModuleID = 'bootstrap/stage2/src/tools/mod/version.vl'
source_filename = "bootstrap/stage2/src/tools/mod/version.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"exact\00" }>
@.vstr.4 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"greater_or_equal\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"less_than\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"greater\00" }>
@.vstr.7 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"less_or_equal\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"caret\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"tilde\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.23 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"major version must be non-negative\00" }>
@.vstr.24 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"minor version must be non-negative\00" }>
@.vstr.25 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"patch version must be non-negative\00" }>
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

define i64 @SemVer.__field_get_major(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %major = load i64, ptr %f.ptr, align 8
  ret i64 %major
}

define i64 @SemVer.__field_set_major(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SemVer.__field_get_minor(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %minor = load i64, ptr %f.ptr, align 8
  ret i64 %minor
}

define i64 @SemVer.__field_set_minor(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SemVer.__field_get_patch(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %patch = load i64, ptr %f.ptr, align 8
  ret i64 %patch
}

define i64 @SemVer.__field_set_patch(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SemVer.__field_get_prerelease(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %prerelease = load i64, ptr %f.ptr, align 8
  ret i64 %prerelease
}

define i64 @SemVer.__field_set_prerelease(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SemVer.__field_get_build_meta(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %build_meta = load i64, ptr %f.ptr, align 8
  ret i64 %build_meta
}

define i64 @SemVer.__field_set_build_meta(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionOp.VerExact() {
entry:
  ret i64 0
}

define i64 @VersionOp.VerGreaterEq() {
entry:
  ret i64 1
}

define i64 @VersionOp.VerLessThan() {
entry:
  ret i64 2
}

define i64 @VersionOp.VerGreater() {
entry:
  ret i64 3
}

define i64 @VersionOp.VerLessEq() {
entry:
  ret i64 4
}

define i64 @VersionOp.VerCaret() {
entry:
  ret i64 5
}

define i64 @VersionOp.VerTilde() {
entry:
  ret i64 6
}

define i64 @VersionConstraint.__field_get_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @VersionConstraint.__field_set_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionConstraint.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @VersionConstraint.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraints(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %constraints = load i64, ptr %f.ptr, align 8
  ret i64 %constraints
}

define i64 @VersionRange.__field_set_constraints(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraint_ops(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %constraint_ops = load i64, ptr %f.ptr, align 8
  ret i64 %constraint_ops
}

define i64 @VersionRange.__field_set_constraint_ops(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraint_majors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %constraint_majors = load i64, ptr %f.ptr, align 8
  ret i64 %constraint_majors
}

define i64 @VersionRange.__field_set_constraint_majors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraint_minors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %constraint_minors = load i64, ptr %f.ptr, align 8
  ret i64 %constraint_minors
}

define i64 @VersionRange.__field_set_constraint_minors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraint_patches(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %constraint_patches = load i64, ptr %f.ptr, align 8
  ret i64 %constraint_patches
}

define i64 @VersionRange.__field_set_constraint_patches(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_semver(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %major = alloca i64, align 8
  store i64 %0, ptr %major, align 8
  %minor = alloca i64, align 8
  store i64 %1, ptr %minor, align 8
  %patch = alloca i64, align 8
  store i64 %2, ptr %patch, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %major1 = load i64, ptr %major, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %major1, ptr %field, align 8, !dbg !5
  %minor2 = load i64, ptr %minor, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %minor2, ptr %field3, align 8, !dbg !5
  %patch4 = load i64, ptr %patch, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %patch4, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @new_semver_pre(i64 %0, i64 %1, i64 %2, ptr %3) !dbg !6 {
entry:
  %major = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %major, align 8, !dbg !5
  %minor = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %minor, align 8, !dbg !5
  %patch = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %patch, align 8, !dbg !5
  %pre = alloca ptr, align 8, !dbg !5
  store ptr %3, ptr %pre, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %major1 = load i64, ptr %major, align 8, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %major1, ptr %field, align 8, !dbg !7
  %minor2 = load i64, ptr %minor, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 %minor2, ptr %field3, align 8, !dbg !7
  %patch4 = load i64, ptr %patch, align 8, !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 %patch4, ptr %field5, align 8, !dbg !7
  %pre6 = load ptr, ptr %pre, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %pre6 to i64, !dbg !7
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 %v.i64, ptr %field7, align 8, !dbg !7
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @new_version_range() !dbg !8 {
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

declare i64 @List.new()

define ptr @version_op_name(i64 %0) !dbg !10 {
entry:
  %op = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %op, align 8, !dbg !9
  %op1 = load i64, ptr %op, align 8, !dbg !9
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %op1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !12

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !13
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !13

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !14
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !14

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !15
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !15

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !16
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !16

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !17
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !17

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !18
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !18

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !11
}

define ptr @version_op_symbol(i64 %0) !dbg !19 {
entry:
  %op = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %op, align 8, !dbg !12
  %op1 = load i64, ptr %op, align 8, !dbg !12
  %match.res = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res, align 8, !dbg !12
  %tag = and i64 %op1, 255, !dbg !12
  %match.cmp = icmp eq i64 %tag, 0, !dbg !12
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !12

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !21

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !25

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !25
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !25

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !26

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !26
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !26

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !27

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !27
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !27

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !20
}

define ptr @format_version(ptr %0) !dbg !28 {
entry:
  %v = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %v, align 8, !dbg !21
  %result = alloca ptr, align 8, !dbg !32
  %v1 = load ptr, ptr %v, align 8, !dbg !32
  %field = call i64 @SemVer.__field_get_major(ptr %v1), !dbg !32
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !32
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !32
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !32
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !32
  %v2 = load ptr, ptr %v, align 8, !dbg !32
  %field3 = call i64 @SemVer.__field_get_minor(ptr %v2), !dbg !32
  %istr4 = call ptr @__vela_i64_to_string(i64 %field3), !dbg !32
  %istr.i645 = ptrtoint ptr %istr4 to i64, !dbg !32
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i645), !dbg !32
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !32
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !32
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !32
  %v10 = load ptr, ptr %v, align 8, !dbg !32
  %field11 = call i64 @SemVer.__field_get_patch(ptr %v10), !dbg !32
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !32
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !32
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !32
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !32
  store i64 %concat.i6415, ptr %result, align 8, !dbg !32
    #dbg_declare(ptr %result, !30, !DIExpression(), !33)
  %v16 = load ptr, ptr %v, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %v16 to i64, !dbg !32
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !32
  %prerelease = load i64, ptr %field17, align 8, !dbg !32
  %call = call i64 @len(i64 %prerelease), !dbg !32
  %gt = icmp sgt i64 %call, 0, !dbg !32
  %gt.i64 = zext i1 %gt to i64, !dbg !32
  %cond = trunc i64 %gt.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  %result18 = load ptr, ptr %result, align 8, !dbg !34
  %concat19 = call ptr @__vela_string_concat(ptr %result18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !34
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !34
  %v21 = load ptr, ptr %v, align 8, !dbg !34
  %field22 = call i64 @SemVer.__field_get_prerelease(ptr %v21), !dbg !34
  %istr23 = call ptr @__vela_i64_to_string(i64 %field22), !dbg !34
  %istr.i6424 = ptrtoint ptr %istr23 to i64, !dbg !34
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %istr.i6424), !dbg !34
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !34
  store i64 %concat.i6426, ptr %result, align 8, !dbg !34
  br label %merge, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6426, %then ], [ 0, %else ], !dbg !34
  %v27 = load ptr, ptr %v, align 8, !dbg !34
  %v.i6428 = ptrtoint ptr %v27 to i64, !dbg !34
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !34
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !34
  %build_meta = load i64, ptr %field30, align 8, !dbg !34
  %call31 = call i64 @len(i64 %build_meta), !dbg !34
  %gt32 = icmp sgt i64 %call31, 0, !dbg !34
  %gt.i6433 = zext i1 %gt32 to i64, !dbg !34
  %cond34 = trunc i64 %gt.i6433 to i1, !dbg !34
  br i1 %cond34, label %then35, label %else36, !dbg !34

then35:                                           ; preds = %merge
  %result38 = load ptr, ptr %result, align 8, !dbg !35
  %concat39 = call ptr @__vela_string_concat(ptr %result38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !35
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !35
  %v41 = load ptr, ptr %v, align 8, !dbg !35
  %field42 = call i64 @SemVer.__field_get_build_meta(ptr %v41), !dbg !35
  %istr43 = call ptr @__vela_i64_to_string(i64 %field42), !dbg !35
  %istr.i6444 = ptrtoint ptr %istr43 to i64, !dbg !35
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 %istr.i6444), !dbg !35
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !35
  store i64 %concat.i6446, ptr %result, align 8, !dbg !35
  br label %merge37, !dbg !35

else36:                                           ; preds = %merge
  br label %merge37, !dbg !35

merge37:                                          ; preds = %else36, %then35
  %ifval47 = phi i64 [ %concat.i6446, %then35 ], [ 0, %else36 ], !dbg !35
  %result48 = load ptr, ptr %result, align 8, !dbg !36
  %v.i6449 = ptrtoint ptr %result48 to i64, !dbg !36
  %ret.ptr = inttoptr i64 %v.i6449 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @len(ptr)

define i64 @compare_versions(ptr %0, ptr %1) !dbg !37 {
entry:
  %a = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %a, align 8, !dbg !36
  %b = alloca ptr, align 8, !dbg !36
  store ptr %1, ptr %b, align 8, !dbg !36
  %a1 = load ptr, ptr %a, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !36
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !36
  %major = load i64, ptr %field, align 8, !dbg !36
  %b2 = load ptr, ptr %b, align 8, !dbg !36
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !36
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !36
  %major6 = load i64, ptr %field5, align 8, !dbg !36
  %lt = icmp slt i64 %major, %major6, !dbg !36
  %lt.i64 = zext i1 %lt to i64, !dbg !36
  %cond = trunc i64 %lt.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i64 -1, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %a7 = load ptr, ptr %a, align 8, !dbg !38
  %v.i648 = ptrtoint ptr %a7 to i64, !dbg !38
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !38
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !38
  %major11 = load i64, ptr %field10, align 8, !dbg !38
  %b12 = load ptr, ptr %b, align 8, !dbg !38
  %v.i6413 = ptrtoint ptr %b12 to i64, !dbg !38
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !38
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !38
  %major16 = load i64, ptr %field15, align 8, !dbg !38
  %gt = icmp sgt i64 %major11, %major16, !dbg !38
  %gt.i64 = zext i1 %gt to i64, !dbg !38
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !38
  br i1 %cond17, label %then18, label %else19, !dbg !38

then18:                                           ; preds = %merge
  ret i64 1, !dbg !39

else19:                                           ; preds = %merge
  br label %merge20, !dbg !39

merge20:                                          ; preds = %else19
  %a21 = load ptr, ptr %a, align 8, !dbg !39
  %v.i6422 = ptrtoint ptr %a21 to i64, !dbg !39
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !39
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !39
  %minor = load i64, ptr %field24, align 8, !dbg !39
  %b25 = load ptr, ptr %b, align 8, !dbg !39
  %v.i6426 = ptrtoint ptr %b25 to i64, !dbg !39
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !39
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !39
  %minor29 = load i64, ptr %field28, align 8, !dbg !39
  %lt30 = icmp slt i64 %minor, %minor29, !dbg !39
  %lt.i6431 = zext i1 %lt30 to i64, !dbg !39
  %cond32 = trunc i64 %lt.i6431 to i1, !dbg !39
  br i1 %cond32, label %then33, label %else34, !dbg !39

then33:                                           ; preds = %merge20
  ret i64 -1, !dbg !40

else34:                                           ; preds = %merge20
  br label %merge35, !dbg !40

merge35:                                          ; preds = %else34
  %a36 = load ptr, ptr %a, align 8, !dbg !40
  %v.i6437 = ptrtoint ptr %a36 to i64, !dbg !40
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !40
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !40
  %minor40 = load i64, ptr %field39, align 8, !dbg !40
  %b41 = load ptr, ptr %b, align 8, !dbg !40
  %v.i6442 = ptrtoint ptr %b41 to i64, !dbg !40
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !40
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !40
  %minor45 = load i64, ptr %field44, align 8, !dbg !40
  %gt46 = icmp sgt i64 %minor40, %minor45, !dbg !40
  %gt.i6447 = zext i1 %gt46 to i64, !dbg !40
  %cond48 = trunc i64 %gt.i6447 to i1, !dbg !40
  br i1 %cond48, label %then49, label %else50, !dbg !40

then49:                                           ; preds = %merge35
  ret i64 1, !dbg !41

else50:                                           ; preds = %merge35
  br label %merge51, !dbg !41

merge51:                                          ; preds = %else50
  %a52 = load ptr, ptr %a, align 8, !dbg !41
  %v.i6453 = ptrtoint ptr %a52 to i64, !dbg !41
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !41
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !41
  %patch = load i64, ptr %field55, align 8, !dbg !41
  %b56 = load ptr, ptr %b, align 8, !dbg !41
  %v.i6457 = ptrtoint ptr %b56 to i64, !dbg !41
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !41
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !41
  %patch60 = load i64, ptr %field59, align 8, !dbg !41
  %lt61 = icmp slt i64 %patch, %patch60, !dbg !41
  %lt.i6462 = zext i1 %lt61 to i64, !dbg !41
  %cond63 = trunc i64 %lt.i6462 to i1, !dbg !41
  br i1 %cond63, label %then64, label %else65, !dbg !41

then64:                                           ; preds = %merge51
  ret i64 -1, !dbg !42

else65:                                           ; preds = %merge51
  br label %merge66, !dbg !42

merge66:                                          ; preds = %else65
  %a67 = load ptr, ptr %a, align 8, !dbg !42
  %v.i6468 = ptrtoint ptr %a67 to i64, !dbg !42
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !42
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 2, !dbg !42
  %patch71 = load i64, ptr %field70, align 8, !dbg !42
  %b72 = load ptr, ptr %b, align 8, !dbg !42
  %v.i6473 = ptrtoint ptr %b72 to i64, !dbg !42
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !42
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !42
  %patch76 = load i64, ptr %field75, align 8, !dbg !42
  %gt77 = icmp sgt i64 %patch71, %patch76, !dbg !42
  %gt.i6478 = zext i1 %gt77 to i64, !dbg !42
  %cond79 = trunc i64 %gt.i6478 to i1, !dbg !42
  br i1 %cond79, label %then80, label %else81, !dbg !42

then80:                                           ; preds = %merge66
  ret i64 1, !dbg !43

else81:                                           ; preds = %merge66
  br label %merge82, !dbg !43

merge82:                                          ; preds = %else81
  %a83 = load ptr, ptr %a, align 8, !dbg !43
  %v.i6484 = ptrtoint ptr %a83 to i64, !dbg !43
  %s.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !43
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 3, !dbg !43
  %prerelease = load i64, ptr %field86, align 8, !dbg !43
  %call = call i64 @len(i64 %prerelease), !dbg !43
  %eq = icmp eq i64 %call, 0, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond87 = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond87, label %then88, label %else89, !dbg !43

then88:                                           ; preds = %merge82
  %b91 = load ptr, ptr %b, align 8, !dbg !43
  %v.i6492 = ptrtoint ptr %b91 to i64, !dbg !43
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !43
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 3, !dbg !43
  %prerelease95 = load i64, ptr %field94, align 8, !dbg !43
  %call96 = call i64 @len(i64 %prerelease95), !dbg !43
  %eq97 = icmp eq i64 %call96, 0, !dbg !43
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !43
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !43
  br i1 %cond99, label %then100, label %else101, !dbg !43

else89:                                           ; preds = %merge82
  br label %merge90, !dbg !44

merge90:                                          ; preds = %else89
  %b103 = load ptr, ptr %b, align 8, !dbg !44
  %v.i64104 = ptrtoint ptr %b103 to i64, !dbg !44
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !44
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 3, !dbg !44
  %prerelease107 = load i64, ptr %field106, align 8, !dbg !44
  %call108 = call i64 @len(i64 %prerelease107), !dbg !44
  %eq109 = icmp eq i64 %call108, 0, !dbg !44
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !44
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !44
  br i1 %cond111, label %then112, label %else113, !dbg !44

then100:                                          ; preds = %then88
  ret i64 0, !dbg !45

else101:                                          ; preds = %then88
  br label %merge102, !dbg !45

merge102:                                         ; preds = %else101
  ret i64 1, !dbg !44

then112:                                          ; preds = %merge90
  ret i64 -1, !dbg !46

else113:                                          ; preds = %merge90
  br label %merge114, !dbg !46

merge114:                                         ; preds = %else113
  %a115 = load ptr, ptr %a, align 8, !dbg !47
  %v.i64116 = ptrtoint ptr %a115 to i64, !dbg !47
  %s.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !47
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 3, !dbg !47
  %prerelease119 = load i64, ptr %field118, align 8, !dbg !47
  %b120 = load ptr, ptr %b, align 8, !dbg !47
  %v.i64121 = ptrtoint ptr %b120 to i64, !dbg !47
  %s.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !47
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 3, !dbg !47
  %prerelease124 = load i64, ptr %field123, align 8, !dbg !47
  %a.ptr = inttoptr i64 %prerelease119 to ptr, !dbg !47
  %a.ptr125 = inttoptr i64 %prerelease124 to ptr, !dbg !47
  %call126 = call i64 @compare_prerelease(ptr %a.ptr, ptr %a.ptr125), !dbg !47
  ret i64 %call126, !dbg !47
}

define internal i64 @compare_prerelease(ptr %0, ptr %1) !dbg !48 {
entry:
  %a = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %a, align 8, !dbg !47
  %b = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %b, align 8, !dbg !47
  %ai = alloca i64, align 8, !dbg !62
  store i64 0, ptr %ai, align 8, !dbg !62
    #dbg_declare(ptr %ai, !50, !DIExpression(), !63)
  %bi = alloca i64, align 8, !dbg !64
  store i64 0, ptr %bi, align 8, !dbg !64
    #dbg_declare(ptr %bi, !51, !DIExpression(), !65)
  br label %while.cond, !dbg !66

while.cond:                                       ; preds = %merge124, %entry
  %ai1 = load i64, ptr %ai, align 8, !dbg !66
  %a2 = load ptr, ptr %a, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %a2 to i64, !dbg !66
  %call = call i64 @len(i64 %v.i64), !dbg !66
  %le = icmp sle i64 %ai1, %call, !dbg !66
  %le.i64 = zext i1 %le to i64, !dbg !66
  %cond = trunc i64 %le.i64 to i1, !dbg !66
  br i1 %cond, label %while.body, label %while.end, !dbg !66

while.body:                                       ; preds = %while.cond
  %bi3 = load i64, ptr %bi, align 8, !dbg !66
  %b4 = load ptr, ptr %b, align 8, !dbg !66
  %v.i645 = ptrtoint ptr %b4 to i64, !dbg !66
  %call6 = call i64 @len(i64 %v.i645), !dbg !66
  %gt = icmp sgt i64 %bi3, %call6, !dbg !66
  %gt.i64 = zext i1 %gt to i64, !dbg !66
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !66
  br i1 %cond7, label %then, label %else, !dbg !66

while.end:                                        ; preds = %while.cond
  %bi235 = load i64, ptr %bi, align 8, !dbg !67
  %b236 = load ptr, ptr %b, align 8, !dbg !67
  %v.i64237 = ptrtoint ptr %b236 to i64, !dbg !67
  %call238 = call i64 @len(i64 %v.i64237), !dbg !67
  %le239 = icmp sle i64 %bi235, %call238, !dbg !67
  %le.i64240 = zext i1 %le239 to i64, !dbg !67
  %cond241 = trunc i64 %le.i64240 to i1, !dbg !67
  br i1 %cond241, label %then242, label %else243, !dbg !67

then:                                             ; preds = %while.body
  ret i64 1, !dbg !68

else:                                             ; preds = %while.body
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %ae = alloca i64, align 8, !dbg !69
  %ai8 = load i64, ptr %ai, align 8, !dbg !69
  store i64 %ai8, ptr %ae, align 8, !dbg !69
    #dbg_declare(ptr %ae, !52, !DIExpression(), !70)
  %a_dig = alloca i64, align 8, !dbg !71
  store i64 1, ptr %a_dig, align 8, !dbg !71
    #dbg_declare(ptr %a_dig, !53, !DIExpression(), !72)
  %av = alloca i64, align 8, !dbg !73
  store i64 0, ptr %av, align 8, !dbg !73
    #dbg_declare(ptr %av, !54, !DIExpression(), !74)
  br label %while.cond9, !dbg !75

while.cond9:                                      ; preds = %merge50, %merge
  %ae12 = load i64, ptr %ae, align 8, !dbg !75
  %a13 = load ptr, ptr %a, align 8, !dbg !75
  %v.i6414 = ptrtoint ptr %a13 to i64, !dbg !75
  %call15 = call i64 @len(i64 %v.i6414), !dbg !75
  %lt = icmp slt i64 %ae12, %call15, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond16, label %while.body10, label %while.end11, !dbg !75

while.body10:                                     ; preds = %while.cond9
  %a17 = load ptr, ptr %a, align 8, !dbg !75
  %v.i6418 = ptrtoint ptr %a17 to i64, !dbg !75
  %ae19 = load i64, ptr %ae, align 8, !dbg !75
  %chr = call i64 @byte_at(i64 %v.i6418, i64 %ae19), !dbg !75
  %eq = icmp eq i64 %chr, 46, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond20, label %then21, label %else22, !dbg !75

while.end11:                                      ; preds = %then21, %while.cond9
  %be = alloca i64, align 8, !dbg !76
  %bi59 = load i64, ptr %bi, align 8, !dbg !76
  store i64 %bi59, ptr %be, align 8, !dbg !76
    #dbg_declare(ptr %be, !55, !DIExpression(), !77)
  %b_dig = alloca i64, align 8, !dbg !78
  store i64 1, ptr %b_dig, align 8, !dbg !78
    #dbg_declare(ptr %b_dig, !56, !DIExpression(), !79)
  %bv = alloca i64, align 8, !dbg !80
  store i64 0, ptr %bv, align 8, !dbg !80
    #dbg_declare(ptr %bv, !57, !DIExpression(), !81)
  br label %while.cond60, !dbg !82

then21:                                           ; preds = %while.body10
  br label %while.end11, !dbg !83

else22:                                           ; preds = %while.body10
  br label %merge23, !dbg !83

merge23:                                          ; preds = %else22, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else22 ], !dbg !83
  %a24 = load ptr, ptr %a, align 8, !dbg !83
  %v.i6425 = ptrtoint ptr %a24 to i64, !dbg !83
  %ae26 = load i64, ptr %ae, align 8, !dbg !83
  %chr27 = call i64 @byte_at(i64 %v.i6425, i64 %ae26), !dbg !83
  %lt28 = icmp slt i64 %chr27, 48, !dbg !83
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !83
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !83
  br i1 %cond30, label %then31, label %else32, !dbg !83

post.break:                                       ; No predecessors!
  br label %merge23, !dbg !83

then31:                                           ; preds = %merge23
  store i64 0, ptr %a_dig, align 8, !dbg !84
  br label %merge33, !dbg !84

else32:                                           ; preds = %merge23
  br label %merge33, !dbg !84

merge33:                                          ; preds = %else32, %then31
  %ifval34 = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !84
  %a35 = load ptr, ptr %a, align 8, !dbg !84
  %v.i6436 = ptrtoint ptr %a35 to i64, !dbg !84
  %ae37 = load i64, ptr %ae, align 8, !dbg !84
  %chr38 = call i64 @byte_at(i64 %v.i6436, i64 %ae37), !dbg !84
  %gt39 = icmp sgt i64 %chr38, 57, !dbg !84
  %gt.i6440 = zext i1 %gt39 to i64, !dbg !84
  %cond41 = trunc i64 %gt.i6440 to i1, !dbg !84
  br i1 %cond41, label %then42, label %else43, !dbg !84

then42:                                           ; preds = %merge33
  store i64 0, ptr %a_dig, align 8, !dbg !85
  br label %merge44, !dbg !85

else43:                                           ; preds = %merge33
  br label %merge44, !dbg !85

merge44:                                          ; preds = %else43, %then42
  %ifval45 = phi i64 [ 0, %then42 ], [ 0, %else43 ], !dbg !85
  %a_dig46 = load i64, ptr %a_dig, align 8, !dbg !85
  %cond47 = trunc i64 %a_dig46 to i1, !dbg !85
  br i1 %cond47, label %then48, label %else49, !dbg !85

then48:                                           ; preds = %merge44
  %av51 = load i64, ptr %av, align 8, !dbg !86
  %mul = mul i64 %av51, 10, !dbg !86
  %a52 = load ptr, ptr %a, align 8, !dbg !86
  %v.i6453 = ptrtoint ptr %a52 to i64, !dbg !86
  %ae54 = load i64, ptr %ae, align 8, !dbg !86
  %chr55 = call i64 @byte_at(i64 %v.i6453, i64 %ae54), !dbg !86
  %sub = sub i64 %chr55, 48, !dbg !86
  %add = add i64 %mul, %sub, !dbg !86
  store i64 %add, ptr %av, align 8, !dbg !86
  br label %merge50, !dbg !86

else49:                                           ; preds = %merge44
  br label %merge50, !dbg !86

merge50:                                          ; preds = %else49, %then48
  %ifval56 = phi i64 [ %add, %then48 ], [ 0, %else49 ], !dbg !86
  %ae57 = load i64, ptr %ae, align 8, !dbg !87
  %add58 = add i64 %ae57, 1, !dbg !87
  store i64 %add58, ptr %ae, align 8, !dbg !87
  br label %while.cond9, !dbg !87

while.cond60:                                     ; preds = %merge108, %while.end11
  %be63 = load i64, ptr %be, align 8, !dbg !82
  %b64 = load ptr, ptr %b, align 8, !dbg !82
  %v.i6465 = ptrtoint ptr %b64 to i64, !dbg !82
  %call66 = call i64 @len(i64 %v.i6465), !dbg !82
  %lt67 = icmp slt i64 %be63, %call66, !dbg !82
  %lt.i6468 = zext i1 %lt67 to i64, !dbg !82
  %cond69 = trunc i64 %lt.i6468 to i1, !dbg !82
  br i1 %cond69, label %while.body61, label %while.end62, !dbg !82

while.body61:                                     ; preds = %while.cond60
  %b70 = load ptr, ptr %b, align 8, !dbg !82
  %v.i6471 = ptrtoint ptr %b70 to i64, !dbg !82
  %be72 = load i64, ptr %be, align 8, !dbg !82
  %chr73 = call i64 @byte_at(i64 %v.i6471, i64 %be72), !dbg !82
  %eq74 = icmp eq i64 %chr73, 46, !dbg !82
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !82
  %cond76 = trunc i64 %eq.i6475 to i1, !dbg !82
  br i1 %cond76, label %then77, label %else78, !dbg !82

while.end62:                                      ; preds = %then77, %while.cond60
  %a_dig120 = load i64, ptr %a_dig, align 8, !dbg !88
  %cond121 = trunc i64 %a_dig120 to i1, !dbg !88
  br i1 %cond121, label %then122, label %else123, !dbg !88

then77:                                           ; preds = %while.body61
  br label %while.end62, !dbg !89

else78:                                           ; preds = %while.body61
  br label %merge79, !dbg !89

merge79:                                          ; preds = %else78, %post.break80
  %ifval81 = phi i64 [ 0, %post.break80 ], [ 0, %else78 ], !dbg !89
  %b82 = load ptr, ptr %b, align 8, !dbg !89
  %v.i6483 = ptrtoint ptr %b82 to i64, !dbg !89
  %be84 = load i64, ptr %be, align 8, !dbg !89
  %chr85 = call i64 @byte_at(i64 %v.i6483, i64 %be84), !dbg !89
  %lt86 = icmp slt i64 %chr85, 48, !dbg !89
  %lt.i6487 = zext i1 %lt86 to i64, !dbg !89
  %cond88 = trunc i64 %lt.i6487 to i1, !dbg !89
  br i1 %cond88, label %then89, label %else90, !dbg !89

post.break80:                                     ; No predecessors!
  br label %merge79, !dbg !89

then89:                                           ; preds = %merge79
  store i64 0, ptr %b_dig, align 8, !dbg !90
  br label %merge91, !dbg !90

else90:                                           ; preds = %merge79
  br label %merge91, !dbg !90

merge91:                                          ; preds = %else90, %then89
  %ifval92 = phi i64 [ 0, %then89 ], [ 0, %else90 ], !dbg !90
  %b93 = load ptr, ptr %b, align 8, !dbg !90
  %v.i6494 = ptrtoint ptr %b93 to i64, !dbg !90
  %be95 = load i64, ptr %be, align 8, !dbg !90
  %chr96 = call i64 @byte_at(i64 %v.i6494, i64 %be95), !dbg !90
  %gt97 = icmp sgt i64 %chr96, 57, !dbg !90
  %gt.i6498 = zext i1 %gt97 to i64, !dbg !90
  %cond99 = trunc i64 %gt.i6498 to i1, !dbg !90
  br i1 %cond99, label %then100, label %else101, !dbg !90

then100:                                          ; preds = %merge91
  store i64 0, ptr %b_dig, align 8, !dbg !91
  br label %merge102, !dbg !91

else101:                                          ; preds = %merge91
  br label %merge102, !dbg !91

merge102:                                         ; preds = %else101, %then100
  %ifval103 = phi i64 [ 0, %then100 ], [ 0, %else101 ], !dbg !91
  %b_dig104 = load i64, ptr %b_dig, align 8, !dbg !91
  %cond105 = trunc i64 %b_dig104 to i1, !dbg !91
  br i1 %cond105, label %then106, label %else107, !dbg !91

then106:                                          ; preds = %merge102
  %bv109 = load i64, ptr %bv, align 8, !dbg !92
  %mul110 = mul i64 %bv109, 10, !dbg !92
  %b111 = load ptr, ptr %b, align 8, !dbg !92
  %v.i64112 = ptrtoint ptr %b111 to i64, !dbg !92
  %be113 = load i64, ptr %be, align 8, !dbg !92
  %chr114 = call i64 @byte_at(i64 %v.i64112, i64 %be113), !dbg !92
  %sub115 = sub i64 %chr114, 48, !dbg !92
  %add116 = add i64 %mul110, %sub115, !dbg !92
  store i64 %add116, ptr %bv, align 8, !dbg !92
  br label %merge108, !dbg !92

else107:                                          ; preds = %merge102
  br label %merge108, !dbg !92

merge108:                                         ; preds = %else107, %then106
  %ifval117 = phi i64 [ %add116, %then106 ], [ 0, %else107 ], !dbg !92
  %be118 = load i64, ptr %be, align 8, !dbg !88
  %add119 = add i64 %be118, 1, !dbg !88
  store i64 %add119, ptr %be, align 8, !dbg !88
  br label %while.cond60, !dbg !88

then122:                                          ; preds = %while.end62
  %b_dig125 = load i64, ptr %b_dig, align 8, !dbg !88
  %not.cmp = icmp eq i64 %b_dig125, 0, !dbg !88
  %not = zext i1 %not.cmp to i64, !dbg !88
  %cond126 = trunc i64 %not to i1, !dbg !88
  br i1 %cond126, label %then127, label %else128, !dbg !88

else123:                                          ; preds = %while.end62
  %b_dig146 = load i64, ptr %b_dig, align 8, !dbg !93
  %cond147 = trunc i64 %b_dig146 to i1, !dbg !93
  br i1 %cond147, label %then148, label %else149, !dbg !93

merge124:                                         ; preds = %merge229, %merge145
  %ifval230 = phi i64 [ 0, %merge145 ], [ 0, %merge229 ], !dbg !94
  %ae231 = load i64, ptr %ae, align 8, !dbg !95
  %add232 = add i64 %ae231, 1, !dbg !95
  store i64 %add232, ptr %ai, align 8, !dbg !95
  %be233 = load i64, ptr %be, align 8, !dbg !67
  %add234 = add i64 %be233, 1, !dbg !67
  store i64 %add234, ptr %bi, align 8, !dbg !67
  br label %while.cond, !dbg !67

then127:                                          ; preds = %then122
  ret i64 -1, !dbg !96

else128:                                          ; preds = %then122
  br label %merge129, !dbg !96

merge129:                                         ; preds = %else128
  %av130 = load i64, ptr %av, align 8, !dbg !96
  %bv131 = load i64, ptr %bv, align 8, !dbg !96
  %lt132 = icmp slt i64 %av130, %bv131, !dbg !96
  %lt.i64133 = zext i1 %lt132 to i64, !dbg !96
  %cond134 = trunc i64 %lt.i64133 to i1, !dbg !96
  br i1 %cond134, label %then135, label %else136, !dbg !96

then135:                                          ; preds = %merge129
  ret i64 -1, !dbg !97

else136:                                          ; preds = %merge129
  br label %merge137, !dbg !97

merge137:                                         ; preds = %else136
  %av138 = load i64, ptr %av, align 8, !dbg !97
  %bv139 = load i64, ptr %bv, align 8, !dbg !97
  %gt140 = icmp sgt i64 %av138, %bv139, !dbg !97
  %gt.i64141 = zext i1 %gt140 to i64, !dbg !97
  %cond142 = trunc i64 %gt.i64141 to i1, !dbg !97
  br i1 %cond142, label %then143, label %else144, !dbg !97

then143:                                          ; preds = %merge137
  ret i64 1, !dbg !93

else144:                                          ; preds = %merge137
  br label %merge145, !dbg !93

merge145:                                         ; preds = %else144
  br label %merge124, !dbg !93

then148:                                          ; preds = %else123
  ret i64 1, !dbg !98

else149:                                          ; preds = %else123
  br label %merge150, !dbg !98

merge150:                                         ; preds = %else149
  %ci = alloca i64, align 8, !dbg !99
  store i64 0, ptr %ci, align 8, !dbg !99
    #dbg_declare(ptr %ci, !58, !DIExpression(), !100)
  %al = alloca i64, align 8, !dbg !101
  %ae151 = load i64, ptr %ae, align 8, !dbg !101
  %ai152 = load i64, ptr %ai, align 8, !dbg !101
  %sub153 = sub i64 %ae151, %ai152, !dbg !101
  store i64 %sub153, ptr %al, align 8, !dbg !101
    #dbg_declare(ptr %al, !59, !DIExpression(), !102)
  %bl = alloca i64, align 8, !dbg !103
  %be154 = load i64, ptr %be, align 8, !dbg !103
  %bi155 = load i64, ptr %bi, align 8, !dbg !103
  %sub156 = sub i64 %be154, %bi155, !dbg !103
  store i64 %sub156, ptr %bl, align 8, !dbg !103
    #dbg_declare(ptr %bl, !60, !DIExpression(), !104)
  %ml = alloca i64, align 8, !dbg !105
  %al157 = load i64, ptr %al, align 8, !dbg !105
  store i64 %al157, ptr %ml, align 8, !dbg !105
    #dbg_declare(ptr %ml, !61, !DIExpression(), !106)
  %bl158 = load i64, ptr %bl, align 8, !dbg !105
  %ml159 = load i64, ptr %ml, align 8, !dbg !105
  %lt160 = icmp slt i64 %bl158, %ml159, !dbg !105
  %lt.i64161 = zext i1 %lt160 to i64, !dbg !105
  %cond162 = trunc i64 %lt.i64161 to i1, !dbg !105
  br i1 %cond162, label %then163, label %else164, !dbg !105

then163:                                          ; preds = %merge150
  %bl166 = load i64, ptr %bl, align 8, !dbg !107
  store i64 %bl166, ptr %ml, align 8, !dbg !107
  br label %merge165, !dbg !107

else164:                                          ; preds = %merge150
  br label %merge165, !dbg !107

merge165:                                         ; preds = %else164, %then163
  %ifval167 = phi i64 [ %bl166, %then163 ], [ 0, %else164 ], !dbg !107
  br label %while.cond168, !dbg !108

while.cond168:                                    ; preds = %merge211, %merge165
  %ci171 = load i64, ptr %ci, align 8, !dbg !108
  %ml172 = load i64, ptr %ml, align 8, !dbg !108
  %lt173 = icmp slt i64 %ci171, %ml172, !dbg !108
  %lt.i64174 = zext i1 %lt173 to i64, !dbg !108
  %cond175 = trunc i64 %lt.i64174 to i1, !dbg !108
  br i1 %cond175, label %while.body169, label %while.end170, !dbg !108

while.body169:                                    ; preds = %while.cond168
  %a176 = load ptr, ptr %a, align 8, !dbg !108
  %v.i64177 = ptrtoint ptr %a176 to i64, !dbg !108
  %ai178 = load i64, ptr %ai, align 8, !dbg !108
  %ci179 = load i64, ptr %ci, align 8, !dbg !108
  %add180 = add i64 %ai178, %ci179, !dbg !108
  %chr181 = call i64 @byte_at(i64 %v.i64177, i64 %add180), !dbg !108
  %b182 = load ptr, ptr %b, align 8, !dbg !108
  %v.i64183 = ptrtoint ptr %b182 to i64, !dbg !108
  %bi184 = load i64, ptr %bi, align 8, !dbg !108
  %ci185 = load i64, ptr %ci, align 8, !dbg !108
  %add186 = add i64 %bi184, %ci185, !dbg !108
  %chr187 = call i64 @byte_at(i64 %v.i64183, i64 %add186), !dbg !108
  %lt188 = icmp slt i64 %chr181, %chr187, !dbg !108
  %lt.i64189 = zext i1 %lt188 to i64, !dbg !108
  %cond190 = trunc i64 %lt.i64189 to i1, !dbg !108
  br i1 %cond190, label %then191, label %else192, !dbg !108

while.end170:                                     ; preds = %while.cond168
  %al214 = load i64, ptr %al, align 8, !dbg !109
  %bl215 = load i64, ptr %bl, align 8, !dbg !109
  %lt216 = icmp slt i64 %al214, %bl215, !dbg !109
  %lt.i64217 = zext i1 %lt216 to i64, !dbg !109
  %cond218 = trunc i64 %lt.i64217 to i1, !dbg !109
  br i1 %cond218, label %then219, label %else220, !dbg !109

then191:                                          ; preds = %while.body169
  ret i64 -1, !dbg !110

else192:                                          ; preds = %while.body169
  br label %merge193, !dbg !110

merge193:                                         ; preds = %else192
  %a194 = load ptr, ptr %a, align 8, !dbg !110
  %v.i64195 = ptrtoint ptr %a194 to i64, !dbg !110
  %ai196 = load i64, ptr %ai, align 8, !dbg !110
  %ci197 = load i64, ptr %ci, align 8, !dbg !110
  %add198 = add i64 %ai196, %ci197, !dbg !110
  %chr199 = call i64 @byte_at(i64 %v.i64195, i64 %add198), !dbg !110
  %b200 = load ptr, ptr %b, align 8, !dbg !110
  %v.i64201 = ptrtoint ptr %b200 to i64, !dbg !110
  %bi202 = load i64, ptr %bi, align 8, !dbg !110
  %ci203 = load i64, ptr %ci, align 8, !dbg !110
  %add204 = add i64 %bi202, %ci203, !dbg !110
  %chr205 = call i64 @byte_at(i64 %v.i64201, i64 %add204), !dbg !110
  %gt206 = icmp sgt i64 %chr199, %chr205, !dbg !110
  %gt.i64207 = zext i1 %gt206 to i64, !dbg !110
  %cond208 = trunc i64 %gt.i64207 to i1, !dbg !110
  br i1 %cond208, label %then209, label %else210, !dbg !110

then209:                                          ; preds = %merge193
  ret i64 1, !dbg !111

else210:                                          ; preds = %merge193
  br label %merge211, !dbg !111

merge211:                                         ; preds = %else210
  %ci212 = load i64, ptr %ci, align 8, !dbg !109
  %add213 = add i64 %ci212, 1, !dbg !109
  store i64 %add213, ptr %ci, align 8, !dbg !109
  br label %while.cond168, !dbg !109

then219:                                          ; preds = %while.end170
  ret i64 -1, !dbg !112

else220:                                          ; preds = %while.end170
  br label %merge221, !dbg !112

merge221:                                         ; preds = %else220
  %al222 = load i64, ptr %al, align 8, !dbg !112
  %bl223 = load i64, ptr %bl, align 8, !dbg !112
  %gt224 = icmp sgt i64 %al222, %bl223, !dbg !112
  %gt.i64225 = zext i1 %gt224 to i64, !dbg !112
  %cond226 = trunc i64 %gt.i64225 to i1, !dbg !112
  br i1 %cond226, label %then227, label %else228, !dbg !112

then227:                                          ; preds = %merge221
  ret i64 1, !dbg !94

else228:                                          ; preds = %merge221
  br label %merge229, !dbg !94

merge229:                                         ; preds = %else228
  br label %merge124, !dbg !94

then242:                                          ; preds = %while.end
  ret i64 -1, !dbg !113

else243:                                          ; preds = %while.end
  br label %merge244, !dbg !113

merge244:                                         ; preds = %else243
  ret i64 0, !dbg !114
}

declare i64 @byte_at(ptr, i64)

define i1 @version_eq(ptr %0, ptr %1) !dbg !115 {
entry:
  %a = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %a, align 8, !dbg !114
  %b = alloca ptr, align 8, !dbg !114
  store ptr %1, ptr %b, align 8, !dbg !114
  %a1 = load ptr, ptr %a, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !116
  %b2 = load ptr, ptr %b, align 8, !dbg !116
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !116
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !116
  %call = call i64 @compare_versions(ptr %a.ptr, ptr %a.ptr4), !dbg !116
  %eq = icmp eq i64 %call, 0, !dbg !116
  %eq.i64 = zext i1 %eq to i64, !dbg !116
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !116
  ret i1 %r.i1, !dbg !116
}

define i1 @version_lt(ptr %0, ptr %1) !dbg !117 {
entry:
  %a = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %a, align 8, !dbg !116
  %b = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %b, align 8, !dbg !116
  %a1 = load ptr, ptr %a, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !118
  %b2 = load ptr, ptr %b, align 8, !dbg !118
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !118
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !118
  %call = call i64 @compare_versions(ptr %a.ptr, ptr %a.ptr4), !dbg !118
  %eq = icmp eq i64 %call, -1, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !118
  ret i1 %r.i1, !dbg !118
}

define i1 @version_gt(ptr %0, ptr %1) !dbg !119 {
entry:
  %a = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %a, align 8, !dbg !118
  %b = alloca ptr, align 8, !dbg !118
  store ptr %1, ptr %b, align 8, !dbg !118
  %a1 = load ptr, ptr %a, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !120
  %b2 = load ptr, ptr %b, align 8, !dbg !120
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !120
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !120
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !120
  %call = call i64 @compare_versions(ptr %a.ptr, ptr %a.ptr4), !dbg !120
  %eq = icmp eq i64 %call, 1, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !120
  ret i1 %r.i1, !dbg !120
}

define i1 @version_lte(ptr %0, ptr %1) !dbg !121 {
entry:
  %a = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %a, align 8, !dbg !120
  %b = alloca ptr, align 8, !dbg !120
  store ptr %1, ptr %b, align 8, !dbg !120
  %a1 = load ptr, ptr %a, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !122
  %b2 = load ptr, ptr %b, align 8, !dbg !122
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !122
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !122
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !122
  %call = call i64 @compare_versions(ptr %a.ptr, ptr %a.ptr4), !dbg !122
  %lt = icmp slt i64 %call, 1, !dbg !122
  %lt.i64 = zext i1 %lt to i64, !dbg !122
  %r.i1 = trunc i64 %lt.i64 to i1, !dbg !122
  ret i1 %r.i1, !dbg !122
}

define i1 @version_gte(ptr %0, ptr %1) !dbg !123 {
entry:
  %a = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %a, align 8, !dbg !122
  %b = alloca ptr, align 8, !dbg !122
  store ptr %1, ptr %b, align 8, !dbg !122
  %a1 = load ptr, ptr %a, align 8, !dbg !124
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !124
  %b2 = load ptr, ptr %b, align 8, !dbg !124
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !124
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !124
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !124
  %call = call i64 @compare_versions(ptr %a.ptr, ptr %a.ptr4), !dbg !124
  %gt = icmp sgt i64 %call, -1, !dbg !124
  %gt.i64 = zext i1 %gt to i64, !dbg !124
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !124
  ret i1 %r.i1, !dbg !124
}

define i1 @satisfies_constraint(ptr %0, i64 %1, ptr %2) !dbg !125 {
entry:
  %v = alloca ptr, align 8, !dbg !124
  store ptr %0, ptr %v, align 8, !dbg !124
  %op = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %op, align 8, !dbg !124
  %target = alloca ptr, align 8, !dbg !124
  store ptr %2, ptr %target, align 8, !dbg !124
  %op1 = load i64, ptr %op, align 8, !dbg !124
  %match.res = alloca i64, align 8, !dbg !124
  store i64 0, ptr %match.res, align 8, !dbg !124
  %tag = and i64 %op1, 255, !dbg !124
  %match.cmp = icmp eq i64 %tag, 0, !dbg !124
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !124

match.end:                                        ; preds = %match.next56
  %match.val = load i64, ptr %match.res, align 8, !dbg !126
  ret i1 false, !dbg !127

match.arm:                                        ; preds = %entry
  %v2 = load ptr, ptr %v, align 8, !dbg !128
  %v.i64 = ptrtoint ptr %v2 to i64, !dbg !128
  %target3 = load ptr, ptr %target, align 8, !dbg !128
  %v.i644 = ptrtoint ptr %target3 to i64, !dbg !128
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !128
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !128
  %call = call i1 @version_eq(ptr %a.ptr, ptr %a.ptr5), !dbg !128
  %p.nat = zext i1 %call to i64, !dbg !128
  %r.i1 = trunc i64 %p.nat to i1, !dbg !128
  ret i1 %r.i1, !dbg !128

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !128
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !128

match.arm6:                                       ; preds = %match.next
  %v9 = load ptr, ptr %v, align 8, !dbg !129
  %v.i6410 = ptrtoint ptr %v9 to i64, !dbg !129
  %target11 = load ptr, ptr %target, align 8, !dbg !129
  %v.i6412 = ptrtoint ptr %target11 to i64, !dbg !129
  %a.ptr13 = inttoptr i64 %v.i6410 to ptr, !dbg !129
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !129
  %call15 = call i1 @version_gte(ptr %a.ptr13, ptr %a.ptr14), !dbg !129
  %p.nat16 = zext i1 %call15 to i64, !dbg !129
  %r.i117 = trunc i64 %p.nat16 to i1, !dbg !129
  ret i1 %r.i117, !dbg !129

match.next8:                                      ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !129
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !129

match.arm18:                                      ; preds = %match.next8
  %v21 = load ptr, ptr %v, align 8, !dbg !130
  %v.i6422 = ptrtoint ptr %v21 to i64, !dbg !130
  %target23 = load ptr, ptr %target, align 8, !dbg !130
  %v.i6424 = ptrtoint ptr %target23 to i64, !dbg !130
  %a.ptr25 = inttoptr i64 %v.i6422 to ptr, !dbg !130
  %a.ptr26 = inttoptr i64 %v.i6424 to ptr, !dbg !130
  %call27 = call i1 @version_lt(ptr %a.ptr25, ptr %a.ptr26), !dbg !130
  %p.nat28 = zext i1 %call27 to i64, !dbg !130
  %r.i129 = trunc i64 %p.nat28 to i1, !dbg !130
  ret i1 %r.i129, !dbg !130

match.next20:                                     ; preds = %match.next8
  %match.cmp31 = icmp eq i64 %tag, 3, !dbg !130
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !130

match.arm30:                                      ; preds = %match.next20
  %v33 = load ptr, ptr %v, align 8, !dbg !131
  %v.i6434 = ptrtoint ptr %v33 to i64, !dbg !131
  %target35 = load ptr, ptr %target, align 8, !dbg !131
  %v.i6436 = ptrtoint ptr %target35 to i64, !dbg !131
  %a.ptr37 = inttoptr i64 %v.i6434 to ptr, !dbg !131
  %a.ptr38 = inttoptr i64 %v.i6436 to ptr, !dbg !131
  %call39 = call i1 @version_gt(ptr %a.ptr37, ptr %a.ptr38), !dbg !131
  %p.nat40 = zext i1 %call39 to i64, !dbg !131
  %r.i141 = trunc i64 %p.nat40 to i1, !dbg !131
  ret i1 %r.i141, !dbg !131

match.next32:                                     ; preds = %match.next20
  %match.cmp43 = icmp eq i64 %tag, 4, !dbg !131
  br i1 %match.cmp43, label %match.arm42, label %match.next44, !dbg !131

match.arm42:                                      ; preds = %match.next32
  %v45 = load ptr, ptr %v, align 8, !dbg !132
  %v.i6446 = ptrtoint ptr %v45 to i64, !dbg !132
  %target47 = load ptr, ptr %target, align 8, !dbg !132
  %v.i6448 = ptrtoint ptr %target47 to i64, !dbg !132
  %a.ptr49 = inttoptr i64 %v.i6446 to ptr, !dbg !132
  %a.ptr50 = inttoptr i64 %v.i6448 to ptr, !dbg !132
  %call51 = call i1 @version_lte(ptr %a.ptr49, ptr %a.ptr50), !dbg !132
  %p.nat52 = zext i1 %call51 to i64, !dbg !132
  %r.i153 = trunc i64 %p.nat52 to i1, !dbg !132
  ret i1 %r.i153, !dbg !132

match.next44:                                     ; preds = %match.next32
  %match.cmp55 = icmp eq i64 %tag, 5, !dbg !132
  br i1 %match.cmp55, label %match.arm54, label %match.next56, !dbg !132

match.arm54:                                      ; preds = %match.next44
  %v57 = load ptr, ptr %v, align 8, !dbg !132
  %v.i6458 = ptrtoint ptr %v57 to i64, !dbg !132
  %target59 = load ptr, ptr %target, align 8, !dbg !132
  %v.i6460 = ptrtoint ptr %target59 to i64, !dbg !132
  %a.ptr61 = inttoptr i64 %v.i6458 to ptr, !dbg !132
  %a.ptr62 = inttoptr i64 %v.i6460 to ptr, !dbg !132
  %call63 = call i1 @version_gte(ptr %a.ptr61, ptr %a.ptr62), !dbg !132
  %p.nat64 = zext i1 %call63 to i64, !dbg !132
  %not.cmp = icmp eq i64 %p.nat64, 0, !dbg !132
  %not = zext i1 %not.cmp to i64, !dbg !132
  %cond = trunc i64 %not to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

match.next56:                                     ; preds = %match.next44
  %match.cmp140 = icmp eq i64 %tag, 6, !dbg !133
  br i1 %match.cmp140, label %match.arm139, label %match.end, !dbg !133

then:                                             ; preds = %match.arm54
  ret i1 false, !dbg !134

else:                                             ; preds = %match.arm54
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %target65 = load ptr, ptr %target, align 8, !dbg !134
  %v.i6466 = ptrtoint ptr %target65 to i64, !dbg !134
  %s.ptr = inttoptr i64 %v.i6466 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !134
  %major = load i64, ptr %field, align 8, !dbg !134
  %gt = icmp sgt i64 %major, 0, !dbg !134
  %gt.i64 = zext i1 %gt to i64, !dbg !134
  %cond67 = trunc i64 %gt.i64 to i1, !dbg !134
  br i1 %cond67, label %then68, label %else69, !dbg !134

then68:                                           ; preds = %merge
  %v71 = load ptr, ptr %v, align 8, !dbg !135
  %v.i6472 = ptrtoint ptr %v71 to i64, !dbg !135
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !135
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !135
  %major75 = load i64, ptr %field74, align 8, !dbg !135
  %target76 = load ptr, ptr %target, align 8, !dbg !135
  %v.i6477 = ptrtoint ptr %target76 to i64, !dbg !135
  %s.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !135
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 0, !dbg !135
  %major80 = load i64, ptr %field79, align 8, !dbg !135
  %eq = icmp eq i64 %major75, %major80, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %r.i181 = trunc i64 %eq.i64 to i1, !dbg !135
  ret i1 %r.i181, !dbg !135

else69:                                           ; preds = %merge
  br label %merge70, !dbg !135

merge70:                                          ; preds = %else69
  %v82 = load ptr, ptr %v, align 8, !dbg !135
  %v.i6483 = ptrtoint ptr %v82 to i64, !dbg !135
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !135
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 0, !dbg !135
  %major86 = load i64, ptr %field85, align 8, !dbg !135
  %gt87 = icmp sgt i64 %major86, 0, !dbg !135
  %gt.i6488 = zext i1 %gt87 to i64, !dbg !135
  %cond89 = trunc i64 %gt.i6488 to i1, !dbg !135
  br i1 %cond89, label %then90, label %else91, !dbg !135

then90:                                           ; preds = %merge70
  ret i1 false, !dbg !136

else91:                                           ; preds = %merge70
  br label %merge92, !dbg !136

merge92:                                          ; preds = %else91
  %target93 = load ptr, ptr %target, align 8, !dbg !136
  %v.i6494 = ptrtoint ptr %target93 to i64, !dbg !136
  %s.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !136
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 1, !dbg !136
  %minor = load i64, ptr %field96, align 8, !dbg !136
  %gt97 = icmp sgt i64 %minor, 0, !dbg !136
  %gt.i6498 = zext i1 %gt97 to i64, !dbg !136
  %cond99 = trunc i64 %gt.i6498 to i1, !dbg !136
  br i1 %cond99, label %then100, label %else101, !dbg !136

then100:                                          ; preds = %merge92
  %v103 = load ptr, ptr %v, align 8, !dbg !137
  %v.i64104 = ptrtoint ptr %v103 to i64, !dbg !137
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !137
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 1, !dbg !137
  %minor107 = load i64, ptr %field106, align 8, !dbg !137
  %target108 = load ptr, ptr %target, align 8, !dbg !137
  %v.i64109 = ptrtoint ptr %target108 to i64, !dbg !137
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !137
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 1, !dbg !137
  %minor112 = load i64, ptr %field111, align 8, !dbg !137
  %eq113 = icmp eq i64 %minor107, %minor112, !dbg !137
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !137
  %r.i1115 = trunc i64 %eq.i64114 to i1, !dbg !137
  ret i1 %r.i1115, !dbg !137

else101:                                          ; preds = %merge92
  br label %merge102, !dbg !137

merge102:                                         ; preds = %else101
  %v116 = load ptr, ptr %v, align 8, !dbg !137
  %v.i64117 = ptrtoint ptr %v116 to i64, !dbg !137
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !137
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 1, !dbg !137
  %minor120 = load i64, ptr %field119, align 8, !dbg !137
  %gt121 = icmp sgt i64 %minor120, 0, !dbg !137
  %gt.i64122 = zext i1 %gt121 to i64, !dbg !137
  %cond123 = trunc i64 %gt.i64122 to i1, !dbg !137
  br i1 %cond123, label %then124, label %else125, !dbg !137

then124:                                          ; preds = %merge102
  ret i1 false, !dbg !138

else125:                                          ; preds = %merge102
  br label %merge126, !dbg !138

merge126:                                         ; preds = %else125
  %v127 = load ptr, ptr %v, align 8, !dbg !133
  %v.i64128 = ptrtoint ptr %v127 to i64, !dbg !133
  %s.ptr129 = inttoptr i64 %v.i64128 to ptr, !dbg !133
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 2, !dbg !133
  %patch = load i64, ptr %field130, align 8, !dbg !133
  %target131 = load ptr, ptr %target, align 8, !dbg !133
  %v.i64132 = ptrtoint ptr %target131 to i64, !dbg !133
  %s.ptr133 = inttoptr i64 %v.i64132 to ptr, !dbg !133
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 2, !dbg !133
  %patch135 = load i64, ptr %field134, align 8, !dbg !133
  %eq136 = icmp eq i64 %patch, %patch135, !dbg !133
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !133
  %r.i1138 = trunc i64 %eq.i64137 to i1, !dbg !133
  ret i1 %r.i1138, !dbg !133

match.arm139:                                     ; preds = %match.next56
  %v141 = load ptr, ptr %v, align 8, !dbg !133
  %v.i64142 = ptrtoint ptr %v141 to i64, !dbg !133
  %s.ptr143 = inttoptr i64 %v.i64142 to ptr, !dbg !133
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 0, !dbg !133
  %major145 = load i64, ptr %field144, align 8, !dbg !133
  %target146 = load ptr, ptr %target, align 8, !dbg !133
  %v.i64147 = ptrtoint ptr %target146 to i64, !dbg !133
  %s.ptr148 = inttoptr i64 %v.i64147 to ptr, !dbg !133
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 0, !dbg !133
  %major150 = load i64, ptr %field149, align 8, !dbg !133
  %eq151 = icmp eq i64 %major145, %major150, !dbg !133
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !133
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !133
  br i1 %cond153, label %then154, label %else155, !dbg !133

then154:                                          ; preds = %match.arm139
  %v157 = load ptr, ptr %v, align 8, !dbg !133
  %v.i64158 = ptrtoint ptr %v157 to i64, !dbg !133
  %s.ptr159 = inttoptr i64 %v.i64158 to ptr, !dbg !133
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 1, !dbg !133
  %minor161 = load i64, ptr %field160, align 8, !dbg !133
  %target162 = load ptr, ptr %target, align 8, !dbg !133
  %v.i64163 = ptrtoint ptr %target162 to i64, !dbg !133
  %s.ptr164 = inttoptr i64 %v.i64163 to ptr, !dbg !133
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 1, !dbg !133
  %minor166 = load i64, ptr %field165, align 8, !dbg !133
  %eq167 = icmp eq i64 %minor161, %minor166, !dbg !133
  %eq.i64168 = zext i1 %eq167 to i64, !dbg !133
  %cond169 = trunc i64 %eq.i64168 to i1, !dbg !133
  br i1 %cond169, label %then170, label %else171, !dbg !133

else155:                                          ; preds = %match.arm139
  br label %merge156, !dbg !139

merge156:                                         ; preds = %else155, %merge172
  %ifval = phi i64 [ 0, %merge172 ], [ 0, %else155 ], !dbg !139
  ret i1 false, !dbg !126

then170:                                          ; preds = %then154
  %v173 = load ptr, ptr %v, align 8, !dbg !139
  %v.i64174 = ptrtoint ptr %v173 to i64, !dbg !139
  %target175 = load ptr, ptr %target, align 8, !dbg !139
  %v.i64176 = ptrtoint ptr %target175 to i64, !dbg !139
  %a.ptr177 = inttoptr i64 %v.i64174 to ptr, !dbg !139
  %a.ptr178 = inttoptr i64 %v.i64176 to ptr, !dbg !139
  %call179 = call i1 @version_gte(ptr %a.ptr177, ptr %a.ptr178), !dbg !139
  %p.nat180 = zext i1 %call179 to i64, !dbg !139
  %r.i1181 = trunc i64 %p.nat180 to i1, !dbg !139
  ret i1 %r.i1181, !dbg !139

else171:                                          ; preds = %then154
  br label %merge172, !dbg !139

merge172:                                         ; preds = %else171
  br label %merge156, !dbg !139
}

define i1 @is_compatible(ptr %0, ptr %1) !dbg !140 {
entry:
  %a = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %a, align 8, !dbg !127
  %b = alloca ptr, align 8, !dbg !127
  store ptr %1, ptr %b, align 8, !dbg !127
  %a1 = load ptr, ptr %a, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !141
  %major = load i64, ptr %field, align 8, !dbg !141
  %b2 = load ptr, ptr %b, align 8, !dbg !141
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !141
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !141
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !141
  %major6 = load i64, ptr %field5, align 8, !dbg !141
  %eq = icmp eq i64 %major, %major6, !dbg !141
  %eq.i64 = zext i1 %eq to i64, !dbg !141
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !141
  ret i1 %r.i1, !dbg !141
}

define i1 @is_prerelease(ptr %0) !dbg !142 {
entry:
  %v = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %v, align 8, !dbg !141
  %v1 = load ptr, ptr %v, align 8, !dbg !143
  %v.i64 = ptrtoint ptr %v1 to i64, !dbg !143
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !143
  %prerelease = load i64, ptr %field, align 8, !dbg !143
  %call = call i64 @len(i64 %prerelease), !dbg !143
  %gt = icmp sgt i64 %call, 0, !dbg !143
  %gt.i64 = zext i1 %gt to i64, !dbg !143
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !143
  ret i1 %r.i1, !dbg !143
}

define ptr @validate_semver(ptr %0) !dbg !144 {
entry:
  %v = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %v, align 8, !dbg !143
  %v1 = load ptr, ptr %v, align 8, !dbg !143
  %v.i64 = ptrtoint ptr %v1 to i64, !dbg !143
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  %major = load i64, ptr %field, align 8, !dbg !143
  %lt = icmp slt i64 %major, 0, !dbg !143
  %lt.i64 = zext i1 %lt to i64, !dbg !143
  %cond = trunc i64 %lt.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !145

else:                                             ; preds = %entry
  br label %merge, !dbg !145

merge:                                            ; preds = %else
  %v2 = load ptr, ptr %v, align 8, !dbg !145
  %v.i643 = ptrtoint ptr %v2 to i64, !dbg !145
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !145
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !145
  %minor = load i64, ptr %field5, align 8, !dbg !145
  %lt6 = icmp slt i64 %minor, 0, !dbg !145
  %lt.i647 = zext i1 %lt6 to i64, !dbg !145
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !145
  br i1 %cond8, label %then9, label %else10, !dbg !145

then9:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !146

else10:                                           ; preds = %merge
  br label %merge11, !dbg !146

merge11:                                          ; preds = %else10
  %v12 = load ptr, ptr %v, align 8, !dbg !146
  %v.i6413 = ptrtoint ptr %v12 to i64, !dbg !146
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !146
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !146
  %patch = load i64, ptr %field15, align 8, !dbg !146
  %lt16 = icmp slt i64 %patch, 0, !dbg !146
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !146
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !146
  br i1 %cond18, label %then19, label %else20, !dbg !146

then19:                                           ; preds = %merge11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !147

else20:                                           ; preds = %merge11
  br label %merge21, !dbg !147

merge21:                                          ; preds = %else20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !148
}

define ptr @next_major(ptr %0) !dbg !149 {
entry:
  %v = alloca ptr, align 8, !dbg !148
  store ptr %0, ptr %v, align 8, !dbg !148
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !150
  %v1 = load ptr, ptr %v, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %v1 to i64, !dbg !150
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !150
  %major = load i64, ptr %field, align 8, !dbg !150
  %add = add i64 %major, 1, !dbg !150
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !150
  store i64 %add, ptr %field2, align 8, !dbg !150
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !150
  store i64 0, ptr %field3, align 8, !dbg !150
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !150
  store i64 0, ptr %field4, align 8, !dbg !150
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !150
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !150
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !150
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !150
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !150
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !150
  ret ptr %ret.ptr, !dbg !150
}

define ptr @next_minor(ptr %0) !dbg !151 {
entry:
  %v = alloca ptr, align 8, !dbg !150
  store ptr %0, ptr %v, align 8, !dbg !150
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %v1 = load ptr, ptr %v, align 8, !dbg !152
  %v.i64 = ptrtoint ptr %v1 to i64, !dbg !152
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !152
  %major = load i64, ptr %field, align 8, !dbg !152
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !152
  store i64 %major, ptr %field2, align 8, !dbg !152
  %v3 = load ptr, ptr %v, align 8, !dbg !152
  %v.i644 = ptrtoint ptr %v3 to i64, !dbg !152
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !152
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !152
  %minor = load i64, ptr %field6, align 8, !dbg !152
  %add = add i64 %minor, 1, !dbg !152
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !152
  store i64 %add, ptr %field7, align 8, !dbg !152
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !152
  store i64 0, ptr %field8, align 8, !dbg !152
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !152
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !152
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !152
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !152
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !152
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !152
  ret ptr %ret.ptr, !dbg !152
}

define ptr @next_patch(ptr %0) !dbg !153 {
entry:
  %v = alloca ptr, align 8, !dbg !152
  store ptr %0, ptr %v, align 8, !dbg !152
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %v1 = load ptr, ptr %v, align 8, !dbg !154
  %v.i64 = ptrtoint ptr %v1 to i64, !dbg !154
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !154
  %major = load i64, ptr %field, align 8, !dbg !154
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !154
  store i64 %major, ptr %field2, align 8, !dbg !154
  %v3 = load ptr, ptr %v, align 8, !dbg !154
  %v.i644 = ptrtoint ptr %v3 to i64, !dbg !154
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !154
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !154
  %minor = load i64, ptr %field6, align 8, !dbg !154
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !154
  store i64 %minor, ptr %field7, align 8, !dbg !154
  %v8 = load ptr, ptr %v, align 8, !dbg !154
  %v.i649 = ptrtoint ptr %v8 to i64, !dbg !154
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !154
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !154
  %patch = load i64, ptr %field11, align 8, !dbg !154
  %add = add i64 %patch, 1, !dbg !154
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !154
  store i64 %add, ptr %field12, align 8, !dbg !154
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !154
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !154
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !154
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !154
  ret ptr %ret.ptr, !dbg !154
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/version.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_semver", linkageName: "new_semver", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 44, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "new_semver_pre", linkageName: "new_semver_pre", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 54, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "new_version_range", linkageName: "new_version_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 64, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "version_op_name", linkageName: "version_op_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 83, column: 33, scope: !10)
!12 = !DILocation(line: 85, column: 5, scope: !10)
!13 = !DILocation(line: 77, column: 33, scope: !10)
!14 = !DILocation(line: 78, column: 37, scope: !10)
!15 = !DILocation(line: 79, column: 36, scope: !10)
!16 = !DILocation(line: 80, column: 35, scope: !10)
!17 = !DILocation(line: 81, column: 34, scope: !10)
!18 = !DILocation(line: 82, column: 33, scope: !10)
!19 = distinct !DISubprogram(name: "version_op_symbol", linkageName: "version_op_symbol", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 96, column: 33, scope: !19)
!21 = !DILocation(line: 98, column: 5, scope: !19)
!22 = !DILocation(line: 90, column: 33, scope: !19)
!23 = !DILocation(line: 91, column: 37, scope: !19)
!24 = !DILocation(line: 92, column: 36, scope: !19)
!25 = !DILocation(line: 93, column: 35, scope: !19)
!26 = !DILocation(line: 94, column: 34, scope: !19)
!27 = !DILocation(line: 95, column: 33, scope: !19)
!28 = distinct !DISubprogram(name: "format_version", linkageName: "format_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30}
!30 = !DILocalVariable(name: "result", scope: !28, file: !1, line: 102, type: !31)
!31 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!32 = !DILocation(line: 102, column: 5, scope: !28)
!33 = !DILocation(line: 102, scope: !28)
!34 = !DILocation(line: 104, column: 16, scope: !28)
!35 = !DILocation(line: 107, column: 16, scope: !28)
!36 = !DILocation(line: 109, column: 5, scope: !28)
!37 = distinct !DISubprogram(name: "compare_versions", linkageName: "compare_versions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 117, column: 28, scope: !37)
!39 = !DILocation(line: 118, column: 28, scope: !37)
!40 = !DILocation(line: 119, column: 28, scope: !37)
!41 = !DILocation(line: 120, column: 28, scope: !37)
!42 = !DILocation(line: 121, column: 28, scope: !37)
!43 = !DILocation(line: 122, column: 28, scope: !37)
!44 = !DILocation(line: 125, column: 9, scope: !37)
!45 = !DILocation(line: 124, column: 38, scope: !37)
!46 = !DILocation(line: 128, column: 9, scope: !37)
!47 = !DILocation(line: 130, column: 5, scope: !37)
!48 = distinct !DISubprogram(name: "compare_prerelease", linkageName: "compare_prerelease", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61}
!50 = !DILocalVariable(name: "ai", scope: !48, file: !1, line: 135, type: !31)
!51 = !DILocalVariable(name: "bi", scope: !48, file: !1, line: 136, type: !31)
!52 = !DILocalVariable(name: "ae", scope: !48, file: !1, line: 139, type: !31)
!53 = !DILocalVariable(name: "a_dig", scope: !48, file: !1, line: 140, type: !31)
!54 = !DILocalVariable(name: "av", scope: !48, file: !1, line: 141, type: !31)
!55 = !DILocalVariable(name: "be", scope: !48, file: !1, line: 149, type: !31)
!56 = !DILocalVariable(name: "b_dig", scope: !48, file: !1, line: 150, type: !31)
!57 = !DILocalVariable(name: "bv", scope: !48, file: !1, line: 151, type: !31)
!58 = !DILocalVariable(name: "ci", scope: !48, file: !1, line: 165, type: !31)
!59 = !DILocalVariable(name: "al", scope: !48, file: !1, line: 166, type: !31)
!60 = !DILocalVariable(name: "bl", scope: !48, file: !1, line: 167, type: !31)
!61 = !DILocalVariable(name: "ml", scope: !48, file: !1, line: 168, type: !31)
!62 = !DILocation(line: 135, column: 5, scope: !48)
!63 = !DILocation(line: 135, scope: !48)
!64 = !DILocation(line: 136, column: 5, scope: !48)
!65 = !DILocation(line: 136, scope: !48)
!66 = !DILocation(line: 137, column: 5, scope: !48)
!67 = !DILocation(line: 179, column: 12, scope: !48)
!68 = !DILocation(line: 138, column: 27, scope: !48)
!69 = !DILocation(line: 139, column: 9, scope: !48)
!70 = !DILocation(line: 139, scope: !48)
!71 = !DILocation(line: 140, column: 9, scope: !48)
!72 = !DILocation(line: 140, scope: !48)
!73 = !DILocation(line: 141, column: 9, scope: !48)
!74 = !DILocation(line: 141, scope: !48)
!75 = !DILocation(line: 142, column: 9, scope: !48)
!76 = !DILocation(line: 149, column: 9, scope: !48)
!77 = !DILocation(line: 149, scope: !48)
!78 = !DILocation(line: 150, column: 9, scope: !48)
!79 = !DILocation(line: 150, scope: !48)
!80 = !DILocation(line: 151, column: 9, scope: !48)
!81 = !DILocation(line: 151, scope: !48)
!82 = !DILocation(line: 152, column: 9, scope: !48)
!83 = !DILocation(line: 143, column: 30, scope: !48)
!84 = !DILocation(line: 144, column: 35, scope: !48)
!85 = !DILocation(line: 145, column: 35, scope: !48)
!86 = !DILocation(line: 146, column: 27, scope: !48)
!87 = !DILocation(line: 147, column: 16, scope: !48)
!88 = !DILocation(line: 157, column: 16, scope: !48)
!89 = !DILocation(line: 153, column: 30, scope: !48)
!90 = !DILocation(line: 154, column: 35, scope: !48)
!91 = !DILocation(line: 155, column: 35, scope: !48)
!92 = !DILocation(line: 156, column: 27, scope: !48)
!93 = !DILocation(line: 162, column: 26, scope: !48)
!94 = !DILocation(line: 176, column: 26, scope: !48)
!95 = !DILocation(line: 178, column: 12, scope: !48)
!96 = !DILocation(line: 160, column: 28, scope: !48)
!97 = !DILocation(line: 161, column: 26, scope: !48)
!98 = !DILocation(line: 164, column: 24, scope: !48)
!99 = !DILocation(line: 165, column: 13, scope: !48)
!100 = !DILocation(line: 165, scope: !48)
!101 = !DILocation(line: 166, column: 13, scope: !48)
!102 = !DILocation(line: 166, scope: !48)
!103 = !DILocation(line: 167, column: 13, scope: !48)
!104 = !DILocation(line: 167, scope: !48)
!105 = !DILocation(line: 168, column: 13, scope: !48)
!106 = !DILocation(line: 168, scope: !48)
!107 = !DILocation(line: 169, column: 29, scope: !48)
!108 = !DILocation(line: 170, column: 13, scope: !48)
!109 = !DILocation(line: 173, column: 20, scope: !48)
!110 = !DILocation(line: 171, column: 46, scope: !48)
!111 = !DILocation(line: 172, column: 46, scope: !48)
!112 = !DILocation(line: 175, column: 26, scope: !48)
!113 = !DILocation(line: 181, column: 24, scope: !48)
!114 = !DILocation(line: 182, column: 5, scope: !48)
!115 = distinct !DISubprogram(name: "version_eq", linkageName: "version_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = !DILocation(line: 186, column: 5, scope: !115)
!117 = distinct !DISubprogram(name: "version_lt", linkageName: "version_lt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 190, column: 5, scope: !117)
!119 = distinct !DISubprogram(name: "version_gt", linkageName: "version_gt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = !DILocation(line: 194, column: 5, scope: !119)
!121 = distinct !DISubprogram(name: "version_lte", linkageName: "version_lte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = !DILocation(line: 198, column: 5, scope: !121)
!123 = distinct !DISubprogram(name: "version_gte", linkageName: "version_gte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!124 = !DILocation(line: 202, column: 5, scope: !123)
!125 = distinct !DISubprogram(name: "satisfies_constraint", linkageName: "satisfies_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 227, column: 13, scope: !125)
!127 = !DILocation(line: 230, column: 5, scope: !125)
!128 = !DILocation(line: 209, column: 33, scope: !125)
!129 = !DILocation(line: 210, column: 37, scope: !125)
!130 = !DILocation(line: 211, column: 36, scope: !125)
!131 = !DILocation(line: 212, column: 35, scope: !125)
!132 = !DILocation(line: 213, column: 34, scope: !125)
!133 = !DILocation(line: 221, column: 13, scope: !125)
!134 = !DILocation(line: 216, column: 45, scope: !125)
!135 = !DILocation(line: 217, column: 35, scope: !125)
!136 = !DILocation(line: 218, column: 30, scope: !125)
!137 = !DILocation(line: 219, column: 35, scope: !125)
!138 = !DILocation(line: 220, column: 30, scope: !125)
!139 = !DILocation(line: 225, column: 46, scope: !125)
!140 = distinct !DISubprogram(name: "is_compatible", linkageName: "is_compatible", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 236, column: 5, scope: !140)
!142 = distinct !DISubprogram(name: "is_prerelease", linkageName: "is_prerelease", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 240, column: 5, scope: !142)
!144 = distinct !DISubprogram(name: "validate_semver", linkageName: "validate_semver", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 245, column: 22, scope: !144)
!146 = !DILocation(line: 246, column: 22, scope: !144)
!147 = !DILocation(line: 247, column: 22, scope: !144)
!148 = !DILocation(line: 248, column: 5, scope: !144)
!149 = distinct !DISubprogram(name: "next_major", linkageName: "next_major", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 252, column: 5, scope: !149)
!151 = distinct !DISubprogram(name: "next_minor", linkageName: "next_minor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 262, column: 5, scope: !151)
!153 = distinct !DISubprogram(name: "next_patch", linkageName: "next_patch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 272, column: 5, scope: !153)
