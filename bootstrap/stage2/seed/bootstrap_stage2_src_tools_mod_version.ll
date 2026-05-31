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

declare i64 @println(i64)

define i64 @SemVer.__field_get_major(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %major = load i64, ptr %f.ptr, align 8
  ret i64 %major
}

define i64 @SemVer.__field_set_major(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SemVer.__field_get_minor(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %minor = load i64, ptr %f.ptr, align 8
  ret i64 %minor
}

define i64 @SemVer.__field_set_minor(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SemVer.__field_get_patch(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %patch = load i64, ptr %f.ptr, align 8
  ret i64 %patch
}

define i64 @SemVer.__field_set_patch(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SemVer.__field_get_prerelease(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %prerelease = load i64, ptr %f.ptr, align 8
  ret i64 %prerelease
}

define i64 @SemVer.__field_set_prerelease(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SemVer.__field_get_build_meta(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %build_meta = load i64, ptr %f.ptr, align 8
  ret i64 %build_meta
}

define i64 @SemVer.__field_set_build_meta(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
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

define i64 @VersionConstraint.__field_get_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @VersionConstraint.__field_set_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionConstraint.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @VersionConstraint.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraints(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %constraints = load i64, ptr %f.ptr, align 8
  ret i64 %constraints
}

define i64 @VersionRange.__field_set_constraints(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraint_ops(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %constraint_ops = load i64, ptr %f.ptr, align 8
  ret i64 %constraint_ops
}

define i64 @VersionRange.__field_set_constraint_ops(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraint_majors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %constraint_majors = load i64, ptr %f.ptr, align 8
  ret i64 %constraint_majors
}

define i64 @VersionRange.__field_set_constraint_majors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraint_minors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %constraint_minors = load i64, ptr %f.ptr, align 8
  ret i64 %constraint_minors
}

define i64 @VersionRange.__field_set_constraint_minors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VersionRange.__field_get_constraint_patches(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %constraint_patches = load i64, ptr %f.ptr, align 8
  ret i64 %constraint_patches
}

define i64 @VersionRange.__field_set_constraint_patches(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_semver(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %major = alloca i64, align 8
  store i64 %0, ptr %major, align 8
  %minor = alloca i64, align 8
  store i64 %1, ptr %minor, align 8
  %patch = alloca i64, align 8
  store i64 %2, ptr %patch, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %major1 = load i64, ptr %major, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %major1, ptr %field, align 8, !dbg !5
  %minor2 = load i64, ptr %minor, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %minor2, ptr %field3, align 8, !dbg !5
  %patch4 = load i64, ptr %patch, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %patch4, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @new_semver_pre(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !10 {
entry:
  %major = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %major, align 8, !dbg !5
  %minor = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %minor, align 8, !dbg !5
  %patch = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %patch, align 8, !dbg !5
  %pre = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %pre, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %major1 = load i64, ptr %major, align 8, !dbg !11, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %major1, ptr %field, align 8, !dbg !11
  %minor2 = load i64, ptr %minor, align 8, !dbg !11, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %minor2, ptr %field3, align 8, !dbg !11
  %patch4 = load i64, ptr %patch, align 8, !dbg !11, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %patch4, ptr %field5, align 8, !dbg !11
  %pre6 = load i64, ptr %pre, align 8, !dbg !11, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %pre6, ptr %field7, align 8, !dbg !11
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @new_version_range() !dbg !12 {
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

declare i64 @List.new()

define i64 @version_op_name(i64 %0) !dbg !14 {
entry:
  %op = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %op, align 8, !dbg !13
  %op1 = load i64, ptr %op, align 8, !dbg !13, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %op1, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !16

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !19

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !19
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !19

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !20

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !20
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !20

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !21

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !21
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !21

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !22

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !22
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !22

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !15
}

define i64 @version_op_symbol(i64 %0) !dbg !23 {
entry:
  %op = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %op, align 8, !dbg !16
  %op1 = load i64, ptr %op, align 8, !dbg !16, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %op1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 0, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !25

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !27

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !27

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !28

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !28
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !28

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !29

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !29
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !29

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !30

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !30
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !30

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !31

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !31
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !31

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !24
}

define i64 @format_version(i64 %0) !dbg !32 {
entry:
  %v = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %v, align 8, !dbg !25
  %result = alloca i64, align 8, !dbg !36
  %v1 = load i64, ptr %v, align 8, !dbg !36, !tbaa !6
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !36
  %major = load i64, ptr %field, align 8, !dbg !36
  %istr = call i64 @__vela_i64_to_string(i64 %major), !dbg !36
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !36
  %v2 = load i64, ptr %v, align 8, !dbg !36, !tbaa !6
  %s.ptr3 = inttoptr i64 %v2 to ptr, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !36
  %minor = load i64, ptr %field4, align 8, !dbg !36
  %istr5 = call i64 @__vela_i64_to_string(i64 %minor), !dbg !36
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 %istr5), !dbg !36
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !36
  %v8 = load i64, ptr %v, align 8, !dbg !36, !tbaa !6
  %s.ptr9 = inttoptr i64 %v8 to ptr, !dbg !36
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !36
  %patch = load i64, ptr %field10, align 8, !dbg !36
  %istr11 = call i64 @__vela_i64_to_string(i64 %patch), !dbg !36
  %concat12 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr11), !dbg !36
  store i64 %concat12, ptr %result, align 8, !dbg !36, !tbaa !6
    #dbg_declare(ptr %result, !34, !DIExpression(), !37)
  %v13 = load i64, ptr %v, align 8, !dbg !36, !tbaa !6
  %s.ptr14 = inttoptr i64 %v13 to ptr, !dbg !36
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !36
  %prerelease = load i64, ptr %field15, align 8, !dbg !36
  %call = call i64 @len(i64 %prerelease), !dbg !36
  %gt = icmp sgt i64 %call, 0, !dbg !36
  %gt.i64 = zext i1 %gt to i64, !dbg !36
  %cond = trunc i64 %gt.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  %result16 = load i64, ptr %result, align 8, !dbg !38, !tbaa !6
  %istr17 = call i64 @__vela_i64_to_string(i64 %result16), !dbg !38
  %concat18 = call i64 @__vela_string_concat(i64 %istr17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !38
  %v19 = load i64, ptr %v, align 8, !dbg !38, !tbaa !6
  %s.ptr20 = inttoptr i64 %v19 to ptr, !dbg !38
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !38
  %prerelease22 = load i64, ptr %field21, align 8, !dbg !38
  %concat23 = call i64 @__vela_string_concat(i64 %concat18, i64 %prerelease22), !dbg !38
  store i64 %concat23, ptr %result, align 8, !dbg !38, !tbaa !6
  br label %merge, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat23, %then ], [ 0, %else ], !dbg !38
  %v24 = load i64, ptr %v, align 8, !dbg !38, !tbaa !6
  %s.ptr25 = inttoptr i64 %v24 to ptr, !dbg !38
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !38
  %build_meta = load i64, ptr %field26, align 8, !dbg !38
  %call27 = call i64 @len(i64 %build_meta), !dbg !38
  %gt28 = icmp sgt i64 %call27, 0, !dbg !38
  %gt.i6429 = zext i1 %gt28 to i64, !dbg !38
  %cond30 = trunc i64 %gt.i6429 to i1, !dbg !38
  br i1 %cond30, label %then31, label %else32, !dbg !38

then31:                                           ; preds = %merge
  %result34 = load i64, ptr %result, align 8, !dbg !39, !tbaa !6
  %istr35 = call i64 @__vela_i64_to_string(i64 %result34), !dbg !39
  %concat36 = call i64 @__vela_string_concat(i64 %istr35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !39
  %v37 = load i64, ptr %v, align 8, !dbg !39, !tbaa !6
  %s.ptr38 = inttoptr i64 %v37 to ptr, !dbg !39
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 4, !dbg !39
  %build_meta40 = load i64, ptr %field39, align 8, !dbg !39
  %concat41 = call i64 @__vela_string_concat(i64 %concat36, i64 %build_meta40), !dbg !39
  store i64 %concat41, ptr %result, align 8, !dbg !39, !tbaa !6
  br label %merge33, !dbg !39

else32:                                           ; preds = %merge
  br label %merge33, !dbg !39

merge33:                                          ; preds = %else32, %then31
  %ifval42 = phi i64 [ %concat41, %then31 ], [ 0, %else32 ], !dbg !39
  %result43 = load i64, ptr %result, align 8, !dbg !40, !tbaa !6
  ret i64 %result43, !dbg !40
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @len(i64)

define i64 @compare_versions(i64 %0, i64 %1) !dbg !41 {
entry:
  %a = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %a, align 8, !dbg !40
  %b = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %b, align 8, !dbg !40
  %a1 = load i64, ptr %a, align 8, !dbg !40, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %major = load i64, ptr %field, align 8, !dbg !40
  %b2 = load i64, ptr %b, align 8, !dbg !40, !tbaa !6
  %s.ptr3 = inttoptr i64 %b2 to ptr, !dbg !40
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !40
  %major5 = load i64, ptr %field4, align 8, !dbg !40
  %lt = icmp slt i64 %major, %major5, !dbg !40
  %lt.i64 = zext i1 %lt to i64, !dbg !40
  %cond = trunc i64 %lt.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret i64 -1, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %a6 = load i64, ptr %a, align 8, !dbg !42, !tbaa !6
  %s.ptr7 = inttoptr i64 %a6 to ptr, !dbg !42
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !42
  %major9 = load i64, ptr %field8, align 8, !dbg !42
  %b10 = load i64, ptr %b, align 8, !dbg !42, !tbaa !6
  %s.ptr11 = inttoptr i64 %b10 to ptr, !dbg !42
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !42
  %major13 = load i64, ptr %field12, align 8, !dbg !42
  %gt = icmp sgt i64 %major9, %major13, !dbg !42
  %gt.i64 = zext i1 %gt to i64, !dbg !42
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !42
  br i1 %cond14, label %then15, label %else16, !dbg !42

then15:                                           ; preds = %merge
  ret i64 1, !dbg !43

else16:                                           ; preds = %merge
  br label %merge17, !dbg !43

merge17:                                          ; preds = %else16
  %a18 = load i64, ptr %a, align 8, !dbg !43, !tbaa !6
  %s.ptr19 = inttoptr i64 %a18 to ptr, !dbg !43
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !43
  %minor = load i64, ptr %field20, align 8, !dbg !43
  %b21 = load i64, ptr %b, align 8, !dbg !43, !tbaa !6
  %s.ptr22 = inttoptr i64 %b21 to ptr, !dbg !43
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !43
  %minor24 = load i64, ptr %field23, align 8, !dbg !43
  %lt25 = icmp slt i64 %minor, %minor24, !dbg !43
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !43
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !43
  br i1 %cond27, label %then28, label %else29, !dbg !43

then28:                                           ; preds = %merge17
  ret i64 -1, !dbg !44

else29:                                           ; preds = %merge17
  br label %merge30, !dbg !44

merge30:                                          ; preds = %else29
  %a31 = load i64, ptr %a, align 8, !dbg !44, !tbaa !6
  %s.ptr32 = inttoptr i64 %a31 to ptr, !dbg !44
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !44
  %minor34 = load i64, ptr %field33, align 8, !dbg !44
  %b35 = load i64, ptr %b, align 8, !dbg !44, !tbaa !6
  %s.ptr36 = inttoptr i64 %b35 to ptr, !dbg !44
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !44
  %minor38 = load i64, ptr %field37, align 8, !dbg !44
  %gt39 = icmp sgt i64 %minor34, %minor38, !dbg !44
  %gt.i6440 = zext i1 %gt39 to i64, !dbg !44
  %cond41 = trunc i64 %gt.i6440 to i1, !dbg !44
  br i1 %cond41, label %then42, label %else43, !dbg !44

then42:                                           ; preds = %merge30
  ret i64 1, !dbg !45

else43:                                           ; preds = %merge30
  br label %merge44, !dbg !45

merge44:                                          ; preds = %else43
  %a45 = load i64, ptr %a, align 8, !dbg !45, !tbaa !6
  %s.ptr46 = inttoptr i64 %a45 to ptr, !dbg !45
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !45
  %patch = load i64, ptr %field47, align 8, !dbg !45
  %b48 = load i64, ptr %b, align 8, !dbg !45, !tbaa !6
  %s.ptr49 = inttoptr i64 %b48 to ptr, !dbg !45
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !45
  %patch51 = load i64, ptr %field50, align 8, !dbg !45
  %lt52 = icmp slt i64 %patch, %patch51, !dbg !45
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !45
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !45
  br i1 %cond54, label %then55, label %else56, !dbg !45

then55:                                           ; preds = %merge44
  ret i64 -1, !dbg !46

else56:                                           ; preds = %merge44
  br label %merge57, !dbg !46

merge57:                                          ; preds = %else56
  %a58 = load i64, ptr %a, align 8, !dbg !46, !tbaa !6
  %s.ptr59 = inttoptr i64 %a58 to ptr, !dbg !46
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !46
  %patch61 = load i64, ptr %field60, align 8, !dbg !46
  %b62 = load i64, ptr %b, align 8, !dbg !46, !tbaa !6
  %s.ptr63 = inttoptr i64 %b62 to ptr, !dbg !46
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 2, !dbg !46
  %patch65 = load i64, ptr %field64, align 8, !dbg !46
  %gt66 = icmp sgt i64 %patch61, %patch65, !dbg !46
  %gt.i6467 = zext i1 %gt66 to i64, !dbg !46
  %cond68 = trunc i64 %gt.i6467 to i1, !dbg !46
  br i1 %cond68, label %then69, label %else70, !dbg !46

then69:                                           ; preds = %merge57
  ret i64 1, !dbg !47

else70:                                           ; preds = %merge57
  br label %merge71, !dbg !47

merge71:                                          ; preds = %else70
  %a72 = load i64, ptr %a, align 8, !dbg !47, !tbaa !6
  %s.ptr73 = inttoptr i64 %a72 to ptr, !dbg !47
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 3, !dbg !47
  %prerelease = load i64, ptr %field74, align 8, !dbg !47
  %call = call i64 @len(i64 %prerelease), !dbg !47
  %eq = icmp eq i64 %call, 0, !dbg !47
  %eq.i64 = zext i1 %eq to i64, !dbg !47
  %cond75 = trunc i64 %eq.i64 to i1, !dbg !47
  br i1 %cond75, label %then76, label %else77, !dbg !47

then76:                                           ; preds = %merge71
  %b79 = load i64, ptr %b, align 8, !dbg !47, !tbaa !6
  %s.ptr80 = inttoptr i64 %b79 to ptr, !dbg !47
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 3, !dbg !47
  %prerelease82 = load i64, ptr %field81, align 8, !dbg !47
  %call83 = call i64 @len(i64 %prerelease82), !dbg !47
  %eq84 = icmp eq i64 %call83, 0, !dbg !47
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !47
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !47
  br i1 %cond86, label %then87, label %else88, !dbg !47

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !48

merge78:                                          ; preds = %else77
  %b90 = load i64, ptr %b, align 8, !dbg !48, !tbaa !6
  %s.ptr91 = inttoptr i64 %b90 to ptr, !dbg !48
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 3, !dbg !48
  %prerelease93 = load i64, ptr %field92, align 8, !dbg !48
  %call94 = call i64 @len(i64 %prerelease93), !dbg !48
  %eq95 = icmp eq i64 %call94, 0, !dbg !48
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !48
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !48
  br i1 %cond97, label %then98, label %else99, !dbg !48

then87:                                           ; preds = %then76
  ret i64 0, !dbg !49

else88:                                           ; preds = %then76
  br label %merge89, !dbg !49

merge89:                                          ; preds = %else88
  ret i64 1, !dbg !48

then98:                                           ; preds = %merge78
  ret i64 -1, !dbg !50

else99:                                           ; preds = %merge78
  br label %merge100, !dbg !50

merge100:                                         ; preds = %else99
  %a101 = load i64, ptr %a, align 8, !dbg !51, !tbaa !6
  %s.ptr102 = inttoptr i64 %a101 to ptr, !dbg !51
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 3, !dbg !51
  %prerelease104 = load i64, ptr %field103, align 8, !dbg !51
  %b105 = load i64, ptr %b, align 8, !dbg !51, !tbaa !6
  %s.ptr106 = inttoptr i64 %b105 to ptr, !dbg !51
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 3, !dbg !51
  %prerelease108 = load i64, ptr %field107, align 8, !dbg !51
  %call109 = call i64 @compare_prerelease(i64 %prerelease104, i64 %prerelease108), !dbg !51
  ret i64 %call109, !dbg !51
}

define internal i64 @compare_prerelease(i64 %0, i64 %1) !dbg !52 {
entry:
  %a = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %a, align 8, !dbg !51
  %b = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %b, align 8, !dbg !51
  %ai = alloca i64, align 8, !dbg !66
  store i64 0, ptr %ai, align 8, !dbg !66, !tbaa !6
    #dbg_declare(ptr %ai, !54, !DIExpression(), !67)
  %bi = alloca i64, align 8, !dbg !68
  store i64 0, ptr %bi, align 8, !dbg !68, !tbaa !6
    #dbg_declare(ptr %bi, !55, !DIExpression(), !69)
  br label %while.cond, !dbg !70

while.cond:                                       ; preds = %merge113, %entry
  %ai1 = load i64, ptr %ai, align 8, !dbg !70, !tbaa !6
  %a2 = load i64, ptr %a, align 8, !dbg !70, !tbaa !6
  %call = call i64 @len(i64 %a2), !dbg !70
  %le = icmp sle i64 %ai1, %call, !dbg !70
  %le.i64 = zext i1 %le to i64, !dbg !70
  %cond = trunc i64 %le.i64 to i1, !dbg !70
  br i1 %cond, label %while.body, label %while.end, !dbg !70

while.body:                                       ; preds = %while.cond
  %bi3 = load i64, ptr %bi, align 8, !dbg !70, !tbaa !6
  %b4 = load i64, ptr %b, align 8, !dbg !70, !tbaa !6
  %call5 = call i64 @len(i64 %b4), !dbg !70
  %gt = icmp sgt i64 %bi3, %call5, !dbg !70
  %gt.i64 = zext i1 %gt to i64, !dbg !70
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !70
  br i1 %cond6, label %then, label %else, !dbg !70

while.end:                                        ; preds = %while.cond
  %bi220 = load i64, ptr %bi, align 8, !dbg !71, !tbaa !6
  %b221 = load i64, ptr %b, align 8, !dbg !71, !tbaa !6
  %call222 = call i64 @len(i64 %b221), !dbg !71
  %le223 = icmp sle i64 %bi220, %call222, !dbg !71
  %le.i64224 = zext i1 %le223 to i64, !dbg !71
  %cond225 = trunc i64 %le.i64224 to i1, !dbg !71
  br i1 %cond225, label %then226, label %else227, !dbg !71

then:                                             ; preds = %while.body
  ret i64 1, !dbg !72

else:                                             ; preds = %while.body
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  %ae = alloca i64, align 8, !dbg !73
  %ai7 = load i64, ptr %ai, align 8, !dbg !73, !tbaa !6
  store i64 %ai7, ptr %ae, align 8, !dbg !73, !tbaa !6
    #dbg_declare(ptr %ae, !56, !DIExpression(), !74)
  %a_dig = alloca i64, align 8, !dbg !75
  store i64 1, ptr %a_dig, align 8, !dbg !75, !tbaa !6
    #dbg_declare(ptr %a_dig, !57, !DIExpression(), !76)
  %av = alloca i64, align 8, !dbg !77
  store i64 0, ptr %av, align 8, !dbg !77, !tbaa !6
    #dbg_declare(ptr %av, !58, !DIExpression(), !78)
  br label %while.cond8, !dbg !79

while.cond8:                                      ; preds = %merge45, %merge
  %ae11 = load i64, ptr %ae, align 8, !dbg !79, !tbaa !6
  %a12 = load i64, ptr %a, align 8, !dbg !79, !tbaa !6
  %call13 = call i64 @len(i64 %a12), !dbg !79
  %lt = icmp slt i64 %ae11, %call13, !dbg !79
  %lt.i64 = zext i1 %lt to i64, !dbg !79
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !79
  br i1 %cond14, label %while.body9, label %while.end10, !dbg !79

while.body9:                                      ; preds = %while.cond8
  %a15 = load i64, ptr %a, align 8, !dbg !79, !tbaa !6
  %ae16 = load i64, ptr %ae, align 8, !dbg !79, !tbaa !6
  %chr = call i64 @byte_at(i64 %a15, i64 %ae16), !dbg !79
  %eq = icmp eq i64 %chr, 46, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond17, label %then18, label %else19, !dbg !79

while.end10:                                      ; preds = %then18, %while.cond8
  %be = alloca i64, align 8, !dbg !80
  %bi53 = load i64, ptr %bi, align 8, !dbg !80, !tbaa !6
  store i64 %bi53, ptr %be, align 8, !dbg !80, !tbaa !6
    #dbg_declare(ptr %be, !59, !DIExpression(), !81)
  %b_dig = alloca i64, align 8, !dbg !82
  store i64 1, ptr %b_dig, align 8, !dbg !82, !tbaa !6
    #dbg_declare(ptr %b_dig, !60, !DIExpression(), !83)
  %bv = alloca i64, align 8, !dbg !84
  store i64 0, ptr %bv, align 8, !dbg !84, !tbaa !6
    #dbg_declare(ptr %bv, !61, !DIExpression(), !85)
  br label %while.cond54, !dbg !86

then18:                                           ; preds = %while.body9
  br label %while.end10, !dbg !87

else19:                                           ; preds = %while.body9
  br label %merge20, !dbg !87

merge20:                                          ; preds = %else19, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else19 ], !dbg !87
  %a21 = load i64, ptr %a, align 8, !dbg !87, !tbaa !6
  %ae22 = load i64, ptr %ae, align 8, !dbg !87, !tbaa !6
  %chr23 = call i64 @byte_at(i64 %a21, i64 %ae22), !dbg !87
  %lt24 = icmp slt i64 %chr23, 48, !dbg !87
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !87
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !87
  br i1 %cond26, label %then27, label %else28, !dbg !87

post.break:                                       ; No predecessors!
  br label %merge20, !dbg !87

then27:                                           ; preds = %merge20
  store i64 0, ptr %a_dig, align 8, !dbg !88, !tbaa !6
  br label %merge29, !dbg !88

else28:                                           ; preds = %merge20
  br label %merge29, !dbg !88

merge29:                                          ; preds = %else28, %then27
  %ifval30 = phi i64 [ 0, %then27 ], [ 0, %else28 ], !dbg !88
  %a31 = load i64, ptr %a, align 8, !dbg !88, !tbaa !6
  %ae32 = load i64, ptr %ae, align 8, !dbg !88, !tbaa !6
  %chr33 = call i64 @byte_at(i64 %a31, i64 %ae32), !dbg !88
  %gt34 = icmp sgt i64 %chr33, 57, !dbg !88
  %gt.i6435 = zext i1 %gt34 to i64, !dbg !88
  %cond36 = trunc i64 %gt.i6435 to i1, !dbg !88
  br i1 %cond36, label %then37, label %else38, !dbg !88

then37:                                           ; preds = %merge29
  store i64 0, ptr %a_dig, align 8, !dbg !89, !tbaa !6
  br label %merge39, !dbg !89

else38:                                           ; preds = %merge29
  br label %merge39, !dbg !89

merge39:                                          ; preds = %else38, %then37
  %ifval40 = phi i64 [ 0, %then37 ], [ 0, %else38 ], !dbg !89
  %a_dig41 = load i64, ptr %a_dig, align 8, !dbg !89, !tbaa !6
  %cond42 = trunc i64 %a_dig41 to i1, !dbg !89
  br i1 %cond42, label %then43, label %else44, !dbg !89

then43:                                           ; preds = %merge39
  %av46 = load i64, ptr %av, align 8, !dbg !90, !tbaa !6
  %mul = mul i64 %av46, 10, !dbg !90
  %a47 = load i64, ptr %a, align 8, !dbg !90, !tbaa !6
  %ae48 = load i64, ptr %ae, align 8, !dbg !90, !tbaa !6
  %chr49 = call i64 @byte_at(i64 %a47, i64 %ae48), !dbg !90
  %sub = sub i64 %chr49, 48, !dbg !90
  %add = add i64 %mul, %sub, !dbg !90
  store i64 %add, ptr %av, align 8, !dbg !90, !tbaa !6
  br label %merge45, !dbg !90

else44:                                           ; preds = %merge39
  br label %merge45, !dbg !90

merge45:                                          ; preds = %else44, %then43
  %ifval50 = phi i64 [ %add, %then43 ], [ 0, %else44 ], !dbg !90
  %ae51 = load i64, ptr %ae, align 8, !dbg !91, !tbaa !6
  %add52 = add i64 %ae51, 1, !dbg !91
  store i64 %add52, ptr %ae, align 8, !dbg !91, !tbaa !6
  br label %while.cond8, !dbg !91

while.cond54:                                     ; preds = %merge98, %while.end10
  %be57 = load i64, ptr %be, align 8, !dbg !86, !tbaa !6
  %b58 = load i64, ptr %b, align 8, !dbg !86, !tbaa !6
  %call59 = call i64 @len(i64 %b58), !dbg !86
  %lt60 = icmp slt i64 %be57, %call59, !dbg !86
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !86
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !86
  br i1 %cond62, label %while.body55, label %while.end56, !dbg !86

while.body55:                                     ; preds = %while.cond54
  %b63 = load i64, ptr %b, align 8, !dbg !86, !tbaa !6
  %be64 = load i64, ptr %be, align 8, !dbg !86, !tbaa !6
  %chr65 = call i64 @byte_at(i64 %b63, i64 %be64), !dbg !86
  %eq66 = icmp eq i64 %chr65, 46, !dbg !86
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !86
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !86
  br i1 %cond68, label %then69, label %else70, !dbg !86

while.end56:                                      ; preds = %then69, %while.cond54
  %a_dig109 = load i64, ptr %a_dig, align 8, !dbg !92, !tbaa !6
  %cond110 = trunc i64 %a_dig109 to i1, !dbg !92
  br i1 %cond110, label %then111, label %else112, !dbg !92

then69:                                           ; preds = %while.body55
  br label %while.end56, !dbg !93

else70:                                           ; preds = %while.body55
  br label %merge71, !dbg !93

merge71:                                          ; preds = %else70, %post.break72
  %ifval73 = phi i64 [ 0, %post.break72 ], [ 0, %else70 ], !dbg !93
  %b74 = load i64, ptr %b, align 8, !dbg !93, !tbaa !6
  %be75 = load i64, ptr %be, align 8, !dbg !93, !tbaa !6
  %chr76 = call i64 @byte_at(i64 %b74, i64 %be75), !dbg !93
  %lt77 = icmp slt i64 %chr76, 48, !dbg !93
  %lt.i6478 = zext i1 %lt77 to i64, !dbg !93
  %cond79 = trunc i64 %lt.i6478 to i1, !dbg !93
  br i1 %cond79, label %then80, label %else81, !dbg !93

post.break72:                                     ; No predecessors!
  br label %merge71, !dbg !93

then80:                                           ; preds = %merge71
  store i64 0, ptr %b_dig, align 8, !dbg !94, !tbaa !6
  br label %merge82, !dbg !94

else81:                                           ; preds = %merge71
  br label %merge82, !dbg !94

merge82:                                          ; preds = %else81, %then80
  %ifval83 = phi i64 [ 0, %then80 ], [ 0, %else81 ], !dbg !94
  %b84 = load i64, ptr %b, align 8, !dbg !94, !tbaa !6
  %be85 = load i64, ptr %be, align 8, !dbg !94, !tbaa !6
  %chr86 = call i64 @byte_at(i64 %b84, i64 %be85), !dbg !94
  %gt87 = icmp sgt i64 %chr86, 57, !dbg !94
  %gt.i6488 = zext i1 %gt87 to i64, !dbg !94
  %cond89 = trunc i64 %gt.i6488 to i1, !dbg !94
  br i1 %cond89, label %then90, label %else91, !dbg !94

then90:                                           ; preds = %merge82
  store i64 0, ptr %b_dig, align 8, !dbg !95, !tbaa !6
  br label %merge92, !dbg !95

else91:                                           ; preds = %merge82
  br label %merge92, !dbg !95

merge92:                                          ; preds = %else91, %then90
  %ifval93 = phi i64 [ 0, %then90 ], [ 0, %else91 ], !dbg !95
  %b_dig94 = load i64, ptr %b_dig, align 8, !dbg !95, !tbaa !6
  %cond95 = trunc i64 %b_dig94 to i1, !dbg !95
  br i1 %cond95, label %then96, label %else97, !dbg !95

then96:                                           ; preds = %merge92
  %bv99 = load i64, ptr %bv, align 8, !dbg !96, !tbaa !6
  %mul100 = mul i64 %bv99, 10, !dbg !96
  %b101 = load i64, ptr %b, align 8, !dbg !96, !tbaa !6
  %be102 = load i64, ptr %be, align 8, !dbg !96, !tbaa !6
  %chr103 = call i64 @byte_at(i64 %b101, i64 %be102), !dbg !96
  %sub104 = sub i64 %chr103, 48, !dbg !96
  %add105 = add i64 %mul100, %sub104, !dbg !96
  store i64 %add105, ptr %bv, align 8, !dbg !96, !tbaa !6
  br label %merge98, !dbg !96

else97:                                           ; preds = %merge92
  br label %merge98, !dbg !96

merge98:                                          ; preds = %else97, %then96
  %ifval106 = phi i64 [ %add105, %then96 ], [ 0, %else97 ], !dbg !96
  %be107 = load i64, ptr %be, align 8, !dbg !92, !tbaa !6
  %add108 = add i64 %be107, 1, !dbg !92
  store i64 %add108, ptr %be, align 8, !dbg !92, !tbaa !6
  br label %while.cond54, !dbg !92

then111:                                          ; preds = %while.end56
  %b_dig114 = load i64, ptr %b_dig, align 8, !dbg !92, !tbaa !6
  %not.cmp = icmp eq i64 %b_dig114, 0, !dbg !92
  %not = zext i1 %not.cmp to i64, !dbg !92
  %cond115 = trunc i64 %not to i1, !dbg !92
  br i1 %cond115, label %then116, label %else117, !dbg !92

else112:                                          ; preds = %while.end56
  %b_dig135 = load i64, ptr %b_dig, align 8, !dbg !97, !tbaa !6
  %cond136 = trunc i64 %b_dig135 to i1, !dbg !97
  br i1 %cond136, label %then137, label %else138, !dbg !97

merge113:                                         ; preds = %merge214, %merge134
  %ifval215 = phi i64 [ 0, %merge134 ], [ 0, %merge214 ], !dbg !98
  %ae216 = load i64, ptr %ae, align 8, !dbg !99, !tbaa !6
  %add217 = add i64 %ae216, 1, !dbg !99
  store i64 %add217, ptr %ai, align 8, !dbg !99, !tbaa !6
  %be218 = load i64, ptr %be, align 8, !dbg !71, !tbaa !6
  %add219 = add i64 %be218, 1, !dbg !71
  store i64 %add219, ptr %bi, align 8, !dbg !71, !tbaa !6
  br label %while.cond, !dbg !71

then116:                                          ; preds = %then111
  ret i64 -1, !dbg !100

else117:                                          ; preds = %then111
  br label %merge118, !dbg !100

merge118:                                         ; preds = %else117
  %av119 = load i64, ptr %av, align 8, !dbg !100, !tbaa !6
  %bv120 = load i64, ptr %bv, align 8, !dbg !100, !tbaa !6
  %lt121 = icmp slt i64 %av119, %bv120, !dbg !100
  %lt.i64122 = zext i1 %lt121 to i64, !dbg !100
  %cond123 = trunc i64 %lt.i64122 to i1, !dbg !100
  br i1 %cond123, label %then124, label %else125, !dbg !100

then124:                                          ; preds = %merge118
  ret i64 -1, !dbg !101

else125:                                          ; preds = %merge118
  br label %merge126, !dbg !101

merge126:                                         ; preds = %else125
  %av127 = load i64, ptr %av, align 8, !dbg !101, !tbaa !6
  %bv128 = load i64, ptr %bv, align 8, !dbg !101, !tbaa !6
  %gt129 = icmp sgt i64 %av127, %bv128, !dbg !101
  %gt.i64130 = zext i1 %gt129 to i64, !dbg !101
  %cond131 = trunc i64 %gt.i64130 to i1, !dbg !101
  br i1 %cond131, label %then132, label %else133, !dbg !101

then132:                                          ; preds = %merge126
  ret i64 1, !dbg !97

else133:                                          ; preds = %merge126
  br label %merge134, !dbg !97

merge134:                                         ; preds = %else133
  br label %merge113, !dbg !97

then137:                                          ; preds = %else112
  ret i64 1, !dbg !102

else138:                                          ; preds = %else112
  br label %merge139, !dbg !102

merge139:                                         ; preds = %else138
  %ci = alloca i64, align 8, !dbg !103
  store i64 0, ptr %ci, align 8, !dbg !103, !tbaa !6
    #dbg_declare(ptr %ci, !62, !DIExpression(), !104)
  %al = alloca i64, align 8, !dbg !105
  %ae140 = load i64, ptr %ae, align 8, !dbg !105, !tbaa !6
  %ai141 = load i64, ptr %ai, align 8, !dbg !105, !tbaa !6
  %sub142 = sub i64 %ae140, %ai141, !dbg !105
  store i64 %sub142, ptr %al, align 8, !dbg !105, !tbaa !6
    #dbg_declare(ptr %al, !63, !DIExpression(), !106)
  %bl = alloca i64, align 8, !dbg !107
  %be143 = load i64, ptr %be, align 8, !dbg !107, !tbaa !6
  %bi144 = load i64, ptr %bi, align 8, !dbg !107, !tbaa !6
  %sub145 = sub i64 %be143, %bi144, !dbg !107
  store i64 %sub145, ptr %bl, align 8, !dbg !107, !tbaa !6
    #dbg_declare(ptr %bl, !64, !DIExpression(), !108)
  %ml = alloca i64, align 8, !dbg !109
  %al146 = load i64, ptr %al, align 8, !dbg !109, !tbaa !6
  store i64 %al146, ptr %ml, align 8, !dbg !109, !tbaa !6
    #dbg_declare(ptr %ml, !65, !DIExpression(), !110)
  %bl147 = load i64, ptr %bl, align 8, !dbg !109, !tbaa !6
  %ml148 = load i64, ptr %ml, align 8, !dbg !109, !tbaa !6
  %lt149 = icmp slt i64 %bl147, %ml148, !dbg !109
  %lt.i64150 = zext i1 %lt149 to i64, !dbg !109
  %cond151 = trunc i64 %lt.i64150 to i1, !dbg !109
  br i1 %cond151, label %then152, label %else153, !dbg !109

then152:                                          ; preds = %merge139
  %bl155 = load i64, ptr %bl, align 8, !dbg !111, !tbaa !6
  store i64 %bl155, ptr %ml, align 8, !dbg !111, !tbaa !6
  br label %merge154, !dbg !111

else153:                                          ; preds = %merge139
  br label %merge154, !dbg !111

merge154:                                         ; preds = %else153, %then152
  %ifval156 = phi i64 [ %bl155, %then152 ], [ 0, %else153 ], !dbg !111
  br label %while.cond157, !dbg !112

while.cond157:                                    ; preds = %merge196, %merge154
  %ci160 = load i64, ptr %ci, align 8, !dbg !112, !tbaa !6
  %ml161 = load i64, ptr %ml, align 8, !dbg !112, !tbaa !6
  %lt162 = icmp slt i64 %ci160, %ml161, !dbg !112
  %lt.i64163 = zext i1 %lt162 to i64, !dbg !112
  %cond164 = trunc i64 %lt.i64163 to i1, !dbg !112
  br i1 %cond164, label %while.body158, label %while.end159, !dbg !112

while.body158:                                    ; preds = %while.cond157
  %a165 = load i64, ptr %a, align 8, !dbg !112, !tbaa !6
  %ai166 = load i64, ptr %ai, align 8, !dbg !112, !tbaa !6
  %ci167 = load i64, ptr %ci, align 8, !dbg !112, !tbaa !6
  %add168 = add i64 %ai166, %ci167, !dbg !112
  %chr169 = call i64 @byte_at(i64 %a165, i64 %add168), !dbg !112
  %b170 = load i64, ptr %b, align 8, !dbg !112, !tbaa !6
  %bi171 = load i64, ptr %bi, align 8, !dbg !112, !tbaa !6
  %ci172 = load i64, ptr %ci, align 8, !dbg !112, !tbaa !6
  %add173 = add i64 %bi171, %ci172, !dbg !112
  %chr174 = call i64 @byte_at(i64 %b170, i64 %add173), !dbg !112
  %lt175 = icmp slt i64 %chr169, %chr174, !dbg !112
  %lt.i64176 = zext i1 %lt175 to i64, !dbg !112
  %cond177 = trunc i64 %lt.i64176 to i1, !dbg !112
  br i1 %cond177, label %then178, label %else179, !dbg !112

while.end159:                                     ; preds = %while.cond157
  %al199 = load i64, ptr %al, align 8, !dbg !113, !tbaa !6
  %bl200 = load i64, ptr %bl, align 8, !dbg !113, !tbaa !6
  %lt201 = icmp slt i64 %al199, %bl200, !dbg !113
  %lt.i64202 = zext i1 %lt201 to i64, !dbg !113
  %cond203 = trunc i64 %lt.i64202 to i1, !dbg !113
  br i1 %cond203, label %then204, label %else205, !dbg !113

then178:                                          ; preds = %while.body158
  ret i64 -1, !dbg !114

else179:                                          ; preds = %while.body158
  br label %merge180, !dbg !114

merge180:                                         ; preds = %else179
  %a181 = load i64, ptr %a, align 8, !dbg !114, !tbaa !6
  %ai182 = load i64, ptr %ai, align 8, !dbg !114, !tbaa !6
  %ci183 = load i64, ptr %ci, align 8, !dbg !114, !tbaa !6
  %add184 = add i64 %ai182, %ci183, !dbg !114
  %chr185 = call i64 @byte_at(i64 %a181, i64 %add184), !dbg !114
  %b186 = load i64, ptr %b, align 8, !dbg !114, !tbaa !6
  %bi187 = load i64, ptr %bi, align 8, !dbg !114, !tbaa !6
  %ci188 = load i64, ptr %ci, align 8, !dbg !114, !tbaa !6
  %add189 = add i64 %bi187, %ci188, !dbg !114
  %chr190 = call i64 @byte_at(i64 %b186, i64 %add189), !dbg !114
  %gt191 = icmp sgt i64 %chr185, %chr190, !dbg !114
  %gt.i64192 = zext i1 %gt191 to i64, !dbg !114
  %cond193 = trunc i64 %gt.i64192 to i1, !dbg !114
  br i1 %cond193, label %then194, label %else195, !dbg !114

then194:                                          ; preds = %merge180
  ret i64 1, !dbg !115

else195:                                          ; preds = %merge180
  br label %merge196, !dbg !115

merge196:                                         ; preds = %else195
  %ci197 = load i64, ptr %ci, align 8, !dbg !113, !tbaa !6
  %add198 = add i64 %ci197, 1, !dbg !113
  store i64 %add198, ptr %ci, align 8, !dbg !113, !tbaa !6
  br label %while.cond157, !dbg !113

then204:                                          ; preds = %while.end159
  ret i64 -1, !dbg !116

else205:                                          ; preds = %while.end159
  br label %merge206, !dbg !116

merge206:                                         ; preds = %else205
  %al207 = load i64, ptr %al, align 8, !dbg !116, !tbaa !6
  %bl208 = load i64, ptr %bl, align 8, !dbg !116, !tbaa !6
  %gt209 = icmp sgt i64 %al207, %bl208, !dbg !116
  %gt.i64210 = zext i1 %gt209 to i64, !dbg !116
  %cond211 = trunc i64 %gt.i64210 to i1, !dbg !116
  br i1 %cond211, label %then212, label %else213, !dbg !116

then212:                                          ; preds = %merge206
  ret i64 1, !dbg !98

else213:                                          ; preds = %merge206
  br label %merge214, !dbg !98

merge214:                                         ; preds = %else213
  br label %merge113, !dbg !98

then226:                                          ; preds = %while.end
  ret i64 -1, !dbg !117

else227:                                          ; preds = %while.end
  br label %merge228, !dbg !117

merge228:                                         ; preds = %else227
  ret i64 0, !dbg !118
}

declare i64 @byte_at(i64, i64)

define i64 @version_eq(i64 %0, i64 %1) !dbg !119 {
entry:
  %a = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %a, align 8, !dbg !118
  %b = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %b, align 8, !dbg !118
  %a1 = load i64, ptr %a, align 8, !dbg !120, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !120, !tbaa !6
  %call = call i64 @compare_versions(i64 %a1, i64 %b2), !dbg !120
  %eq = icmp eq i64 %call, 0, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  ret i64 %eq.i64, !dbg !120
}

define i64 @version_lt(i64 %0, i64 %1) !dbg !121 {
entry:
  %a = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %a, align 8, !dbg !120
  %b = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %b, align 8, !dbg !120
  %a1 = load i64, ptr %a, align 8, !dbg !122, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !122, !tbaa !6
  %call = call i64 @compare_versions(i64 %a1, i64 %b2), !dbg !122
  %eq = icmp eq i64 %call, -1, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  ret i64 %eq.i64, !dbg !122
}

define i64 @version_gt(i64 %0, i64 %1) !dbg !123 {
entry:
  %a = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %a, align 8, !dbg !122
  %b = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %b, align 8, !dbg !122
  %a1 = load i64, ptr %a, align 8, !dbg !124, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !124, !tbaa !6
  %call = call i64 @compare_versions(i64 %a1, i64 %b2), !dbg !124
  %eq = icmp eq i64 %call, 1, !dbg !124
  %eq.i64 = zext i1 %eq to i64, !dbg !124
  ret i64 %eq.i64, !dbg !124
}

define i64 @version_lte(i64 %0, i64 %1) !dbg !125 {
entry:
  %a = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %a, align 8, !dbg !124
  %b = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %b, align 8, !dbg !124
  %a1 = load i64, ptr %a, align 8, !dbg !126, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !126, !tbaa !6
  %call = call i64 @compare_versions(i64 %a1, i64 %b2), !dbg !126
  %lt = icmp slt i64 %call, 1, !dbg !126
  %lt.i64 = zext i1 %lt to i64, !dbg !126
  ret i64 %lt.i64, !dbg !126
}

define i64 @version_gte(i64 %0, i64 %1) !dbg !127 {
entry:
  %a = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %a, align 8, !dbg !126
  %b = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %b, align 8, !dbg !126
  %a1 = load i64, ptr %a, align 8, !dbg !128, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !128, !tbaa !6
  %call = call i64 @compare_versions(i64 %a1, i64 %b2), !dbg !128
  %gt = icmp sgt i64 %call, -1, !dbg !128
  %gt.i64 = zext i1 %gt to i64, !dbg !128
  ret i64 %gt.i64, !dbg !128
}

define i64 @satisfies_constraint(i64 %0, i64 %1, i64 %2) !dbg !129 {
entry:
  %v = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %v, align 8, !dbg !128
  %op = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %op, align 8, !dbg !128
  %target = alloca i64, align 8, !dbg !128
  store i64 %2, ptr %target, align 8, !dbg !128
  %op1 = load i64, ptr %op, align 8, !dbg !128, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !128
  store i64 0, ptr %match.res, align 8, !dbg !128
  %tag = and i64 %op1, 255, !dbg !128
  %match.cmp = icmp eq i64 %tag, 0, !dbg !128
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !128

match.end:                                        ; preds = %match.next30
  %match.val = load i64, ptr %match.res, align 8, !dbg !130
  ret i64 0, !dbg !131

match.arm:                                        ; preds = %entry
  %v2 = load i64, ptr %v, align 8, !dbg !132, !tbaa !6
  %target3 = load i64, ptr %target, align 8, !dbg !132, !tbaa !6
  %call = call i64 @version_eq(i64 %v2, i64 %target3), !dbg !132
  ret i64 %call, !dbg !132

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 1, !dbg !132
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !132

match.arm4:                                       ; preds = %match.next
  %v7 = load i64, ptr %v, align 8, !dbg !133, !tbaa !6
  %target8 = load i64, ptr %target, align 8, !dbg !133, !tbaa !6
  %call9 = call i64 @version_gte(i64 %v7, i64 %target8), !dbg !133
  ret i64 %call9, !dbg !133

match.next6:                                      ; preds = %match.next
  %match.cmp11 = icmp eq i64 %tag, 2, !dbg !133
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !133

match.arm10:                                      ; preds = %match.next6
  %v13 = load i64, ptr %v, align 8, !dbg !134, !tbaa !6
  %target14 = load i64, ptr %target, align 8, !dbg !134, !tbaa !6
  %call15 = call i64 @version_lt(i64 %v13, i64 %target14), !dbg !134
  ret i64 %call15, !dbg !134

match.next12:                                     ; preds = %match.next6
  %match.cmp17 = icmp eq i64 %tag, 3, !dbg !134
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !134

match.arm16:                                      ; preds = %match.next12
  %v19 = load i64, ptr %v, align 8, !dbg !135, !tbaa !6
  %target20 = load i64, ptr %target, align 8, !dbg !135, !tbaa !6
  %call21 = call i64 @version_gt(i64 %v19, i64 %target20), !dbg !135
  ret i64 %call21, !dbg !135

match.next18:                                     ; preds = %match.next12
  %match.cmp23 = icmp eq i64 %tag, 4, !dbg !135
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !135

match.arm22:                                      ; preds = %match.next18
  %v25 = load i64, ptr %v, align 8, !dbg !136, !tbaa !6
  %target26 = load i64, ptr %target, align 8, !dbg !136, !tbaa !6
  %call27 = call i64 @version_lte(i64 %v25, i64 %target26), !dbg !136
  ret i64 %call27, !dbg !136

match.next24:                                     ; preds = %match.next18
  %match.cmp29 = icmp eq i64 %tag, 5, !dbg !136
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !136

match.arm28:                                      ; preds = %match.next24
  %v31 = load i64, ptr %v, align 8, !dbg !136, !tbaa !6
  %target32 = load i64, ptr %target, align 8, !dbg !136, !tbaa !6
  %call33 = call i64 @version_gte(i64 %v31, i64 %target32), !dbg !136
  %not.cmp = icmp eq i64 %call33, 0, !dbg !136
  %not = zext i1 %not.cmp to i64, !dbg !136
  %cond = trunc i64 %not to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

match.next30:                                     ; preds = %match.next24
  %match.cmp96 = icmp eq i64 %tag, 6, !dbg !137
  br i1 %match.cmp96, label %match.arm95, label %match.end, !dbg !137

then:                                             ; preds = %match.arm28
  ret i64 0, !dbg !138

else:                                             ; preds = %match.arm28
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %target34 = load i64, ptr %target, align 8, !dbg !138, !tbaa !6
  %s.ptr = inttoptr i64 %target34 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !138
  %major = load i64, ptr %field, align 8, !dbg !138
  %gt = icmp sgt i64 %major, 0, !dbg !138
  %gt.i64 = zext i1 %gt to i64, !dbg !138
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !138
  br i1 %cond35, label %then36, label %else37, !dbg !138

then36:                                           ; preds = %merge
  %v39 = load i64, ptr %v, align 8, !dbg !139, !tbaa !6
  %s.ptr40 = inttoptr i64 %v39 to ptr, !dbg !139
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !139
  %major42 = load i64, ptr %field41, align 8, !dbg !139
  %target43 = load i64, ptr %target, align 8, !dbg !139, !tbaa !6
  %s.ptr44 = inttoptr i64 %target43 to ptr, !dbg !139
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !139
  %major46 = load i64, ptr %field45, align 8, !dbg !139
  %eq = icmp eq i64 %major42, %major46, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  ret i64 %eq.i64, !dbg !139

else37:                                           ; preds = %merge
  br label %merge38, !dbg !139

merge38:                                          ; preds = %else37
  %v47 = load i64, ptr %v, align 8, !dbg !139, !tbaa !6
  %s.ptr48 = inttoptr i64 %v47 to ptr, !dbg !139
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !139
  %major50 = load i64, ptr %field49, align 8, !dbg !139
  %gt51 = icmp sgt i64 %major50, 0, !dbg !139
  %gt.i6452 = zext i1 %gt51 to i64, !dbg !139
  %cond53 = trunc i64 %gt.i6452 to i1, !dbg !139
  br i1 %cond53, label %then54, label %else55, !dbg !139

then54:                                           ; preds = %merge38
  ret i64 0, !dbg !140

else55:                                           ; preds = %merge38
  br label %merge56, !dbg !140

merge56:                                          ; preds = %else55
  %target57 = load i64, ptr %target, align 8, !dbg !140, !tbaa !6
  %s.ptr58 = inttoptr i64 %target57 to ptr, !dbg !140
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !140
  %minor = load i64, ptr %field59, align 8, !dbg !140
  %gt60 = icmp sgt i64 %minor, 0, !dbg !140
  %gt.i6461 = zext i1 %gt60 to i64, !dbg !140
  %cond62 = trunc i64 %gt.i6461 to i1, !dbg !140
  br i1 %cond62, label %then63, label %else64, !dbg !140

then63:                                           ; preds = %merge56
  %v66 = load i64, ptr %v, align 8, !dbg !141, !tbaa !6
  %s.ptr67 = inttoptr i64 %v66 to ptr, !dbg !141
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !141
  %minor69 = load i64, ptr %field68, align 8, !dbg !141
  %target70 = load i64, ptr %target, align 8, !dbg !141, !tbaa !6
  %s.ptr71 = inttoptr i64 %target70 to ptr, !dbg !141
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 1, !dbg !141
  %minor73 = load i64, ptr %field72, align 8, !dbg !141
  %eq74 = icmp eq i64 %minor69, %minor73, !dbg !141
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !141
  ret i64 %eq.i6475, !dbg !141

else64:                                           ; preds = %merge56
  br label %merge65, !dbg !141

merge65:                                          ; preds = %else64
  %v76 = load i64, ptr %v, align 8, !dbg !141, !tbaa !6
  %s.ptr77 = inttoptr i64 %v76 to ptr, !dbg !141
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 1, !dbg !141
  %minor79 = load i64, ptr %field78, align 8, !dbg !141
  %gt80 = icmp sgt i64 %minor79, 0, !dbg !141
  %gt.i6481 = zext i1 %gt80 to i64, !dbg !141
  %cond82 = trunc i64 %gt.i6481 to i1, !dbg !141
  br i1 %cond82, label %then83, label %else84, !dbg !141

then83:                                           ; preds = %merge65
  ret i64 0, !dbg !142

else84:                                           ; preds = %merge65
  br label %merge85, !dbg !142

merge85:                                          ; preds = %else84
  %v86 = load i64, ptr %v, align 8, !dbg !137, !tbaa !6
  %s.ptr87 = inttoptr i64 %v86 to ptr, !dbg !137
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 2, !dbg !137
  %patch = load i64, ptr %field88, align 8, !dbg !137
  %target89 = load i64, ptr %target, align 8, !dbg !137, !tbaa !6
  %s.ptr90 = inttoptr i64 %target89 to ptr, !dbg !137
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 2, !dbg !137
  %patch92 = load i64, ptr %field91, align 8, !dbg !137
  %eq93 = icmp eq i64 %patch, %patch92, !dbg !137
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !137
  ret i64 %eq.i6494, !dbg !137

match.arm95:                                      ; preds = %match.next30
  %v97 = load i64, ptr %v, align 8, !dbg !137, !tbaa !6
  %s.ptr98 = inttoptr i64 %v97 to ptr, !dbg !137
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 0, !dbg !137
  %major100 = load i64, ptr %field99, align 8, !dbg !137
  %target101 = load i64, ptr %target, align 8, !dbg !137, !tbaa !6
  %s.ptr102 = inttoptr i64 %target101 to ptr, !dbg !137
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !137
  %major104 = load i64, ptr %field103, align 8, !dbg !137
  %eq105 = icmp eq i64 %major100, %major104, !dbg !137
  %eq.i64106 = zext i1 %eq105 to i64, !dbg !137
  %cond107 = trunc i64 %eq.i64106 to i1, !dbg !137
  br i1 %cond107, label %then108, label %else109, !dbg !137

then108:                                          ; preds = %match.arm95
  %v111 = load i64, ptr %v, align 8, !dbg !137, !tbaa !6
  %s.ptr112 = inttoptr i64 %v111 to ptr, !dbg !137
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 1, !dbg !137
  %minor114 = load i64, ptr %field113, align 8, !dbg !137
  %target115 = load i64, ptr %target, align 8, !dbg !137, !tbaa !6
  %s.ptr116 = inttoptr i64 %target115 to ptr, !dbg !137
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 1, !dbg !137
  %minor118 = load i64, ptr %field117, align 8, !dbg !137
  %eq119 = icmp eq i64 %minor114, %minor118, !dbg !137
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !137
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !137
  br i1 %cond121, label %then122, label %else123, !dbg !137

else109:                                          ; preds = %match.arm95
  br label %merge110, !dbg !143

merge110:                                         ; preds = %else109, %merge124
  %ifval = phi i64 [ 0, %merge124 ], [ 0, %else109 ], !dbg !143
  ret i64 0, !dbg !130

then122:                                          ; preds = %then108
  %v125 = load i64, ptr %v, align 8, !dbg !143, !tbaa !6
  %target126 = load i64, ptr %target, align 8, !dbg !143, !tbaa !6
  %call127 = call i64 @version_gte(i64 %v125, i64 %target126), !dbg !143
  ret i64 %call127, !dbg !143

else123:                                          ; preds = %then108
  br label %merge124, !dbg !143

merge124:                                         ; preds = %else123
  br label %merge110, !dbg !143
}

define i64 @is_compatible(i64 %0, i64 %1) !dbg !144 {
entry:
  %a = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %a, align 8, !dbg !131
  %b = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %b, align 8, !dbg !131
  %a1 = load i64, ptr %a, align 8, !dbg !145, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !145
  %major = load i64, ptr %field, align 8, !dbg !145
  %b2 = load i64, ptr %b, align 8, !dbg !145, !tbaa !6
  %s.ptr3 = inttoptr i64 %b2 to ptr, !dbg !145
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !145
  %major5 = load i64, ptr %field4, align 8, !dbg !145
  %eq = icmp eq i64 %major, %major5, !dbg !145
  %eq.i64 = zext i1 %eq to i64, !dbg !145
  ret i64 %eq.i64, !dbg !145
}

define i64 @is_prerelease(i64 %0) !dbg !146 {
entry:
  %v = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %v, align 8, !dbg !145
  %v1 = load i64, ptr %v, align 8, !dbg !147, !tbaa !6
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !147
  %prerelease = load i64, ptr %field, align 8, !dbg !147
  %call = call i64 @len(i64 %prerelease), !dbg !147
  %gt = icmp sgt i64 %call, 0, !dbg !147
  %gt.i64 = zext i1 %gt to i64, !dbg !147
  ret i64 %gt.i64, !dbg !147
}

define i64 @validate_semver(i64 %0) !dbg !148 {
entry:
  %v = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %v, align 8, !dbg !147
  %v1 = load i64, ptr %v, align 8, !dbg !147, !tbaa !6
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !147
  %major = load i64, ptr %field, align 8, !dbg !147
  %lt = icmp slt i64 %major, 0, !dbg !147
  %lt.i64 = zext i1 %lt to i64, !dbg !147
  %cond = trunc i64 %lt.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else
  %v2 = load i64, ptr %v, align 8, !dbg !149, !tbaa !6
  %s.ptr3 = inttoptr i64 %v2 to ptr, !dbg !149
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !149
  %minor = load i64, ptr %field4, align 8, !dbg !149
  %lt5 = icmp slt i64 %minor, 0, !dbg !149
  %lt.i646 = zext i1 %lt5 to i64, !dbg !149
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !149
  br i1 %cond7, label %then8, label %else9, !dbg !149

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !150

else9:                                            ; preds = %merge
  br label %merge10, !dbg !150

merge10:                                          ; preds = %else9
  %v11 = load i64, ptr %v, align 8, !dbg !150, !tbaa !6
  %s.ptr12 = inttoptr i64 %v11 to ptr, !dbg !150
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !150
  %patch = load i64, ptr %field13, align 8, !dbg !150
  %lt14 = icmp slt i64 %patch, 0, !dbg !150
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !150
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !150
  br i1 %cond16, label %then17, label %else18, !dbg !150

then17:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !151

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !151

merge19:                                          ; preds = %else18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !152
}

define i64 @next_major(i64 %0) !dbg !153 {
entry:
  %v = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %v, align 8, !dbg !152
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !154
  %v1 = load i64, ptr %v, align 8, !dbg !154, !tbaa !6
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !154
  %major = load i64, ptr %field, align 8, !dbg !154
  %add = add i64 %major, 1, !dbg !154
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !154
  store i64 %add, ptr %field2, align 8, !dbg !154
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !154
  store i64 0, ptr %field3, align 8, !dbg !154
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !154
  store i64 0, ptr %field4, align 8, !dbg !154
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !154
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !154
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !154
  ret i64 %struct.i64, !dbg !154
}

define i64 @next_minor(i64 %0) !dbg !155 {
entry:
  %v = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %v, align 8, !dbg !154
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !156
  %v1 = load i64, ptr %v, align 8, !dbg !156, !tbaa !6
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !156
  %major = load i64, ptr %field, align 8, !dbg !156
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !156
  store i64 %major, ptr %field2, align 8, !dbg !156
  %v3 = load i64, ptr %v, align 8, !dbg !156, !tbaa !6
  %s.ptr4 = inttoptr i64 %v3 to ptr, !dbg !156
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !156
  %minor = load i64, ptr %field5, align 8, !dbg !156
  %add = add i64 %minor, 1, !dbg !156
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !156
  store i64 %add, ptr %field6, align 8, !dbg !156
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !156
  store i64 0, ptr %field7, align 8, !dbg !156
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !156
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !156
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !156
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !156
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !156
  ret i64 %struct.i64, !dbg !156
}

define i64 @next_patch(i64 %0) !dbg !157 {
entry:
  %v = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %v, align 8, !dbg !156
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !158
  %v1 = load i64, ptr %v, align 8, !dbg !158, !tbaa !6
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !158
  %major = load i64, ptr %field, align 8, !dbg !158
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !158
  store i64 %major, ptr %field2, align 8, !dbg !158
  %v3 = load i64, ptr %v, align 8, !dbg !158, !tbaa !6
  %s.ptr4 = inttoptr i64 %v3 to ptr, !dbg !158
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !158
  %minor = load i64, ptr %field5, align 8, !dbg !158
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !158
  store i64 %minor, ptr %field6, align 8, !dbg !158
  %v7 = load i64, ptr %v, align 8, !dbg !158, !tbaa !6
  %s.ptr8 = inttoptr i64 %v7 to ptr, !dbg !158
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !158
  %patch = load i64, ptr %field9, align 8, !dbg !158
  %add = add i64 %patch, 1, !dbg !158
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !158
  store i64 %add, ptr %field10, align 8, !dbg !158
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !158
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !158
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !158
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !158
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !158
  ret i64 %struct.i64, !dbg !158
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/version.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_semver", linkageName: "new_semver", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 44, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "new_semver_pre", linkageName: "new_semver_pre", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 54, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "new_version_range", linkageName: "new_version_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 64, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "version_op_name", linkageName: "version_op_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 83, column: 33, scope: !14)
!16 = !DILocation(line: 85, column: 5, scope: !14)
!17 = !DILocation(line: 77, column: 33, scope: !14)
!18 = !DILocation(line: 78, column: 37, scope: !14)
!19 = !DILocation(line: 79, column: 36, scope: !14)
!20 = !DILocation(line: 80, column: 35, scope: !14)
!21 = !DILocation(line: 81, column: 34, scope: !14)
!22 = !DILocation(line: 82, column: 33, scope: !14)
!23 = distinct !DISubprogram(name: "version_op_symbol", linkageName: "version_op_symbol", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 96, column: 33, scope: !23)
!25 = !DILocation(line: 98, column: 5, scope: !23)
!26 = !DILocation(line: 90, column: 33, scope: !23)
!27 = !DILocation(line: 91, column: 37, scope: !23)
!28 = !DILocation(line: 92, column: 36, scope: !23)
!29 = !DILocation(line: 93, column: 35, scope: !23)
!30 = !DILocation(line: 94, column: 34, scope: !23)
!31 = !DILocation(line: 95, column: 33, scope: !23)
!32 = distinct !DISubprogram(name: "format_version", linkageName: "format_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34}
!34 = !DILocalVariable(name: "result", scope: !32, file: !1, line: 102, type: !35)
!35 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!36 = !DILocation(line: 102, column: 5, scope: !32)
!37 = !DILocation(line: 102, scope: !32)
!38 = !DILocation(line: 104, column: 16, scope: !32)
!39 = !DILocation(line: 107, column: 16, scope: !32)
!40 = !DILocation(line: 109, column: 5, scope: !32)
!41 = distinct !DISubprogram(name: "compare_versions", linkageName: "compare_versions", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 117, column: 28, scope: !41)
!43 = !DILocation(line: 118, column: 28, scope: !41)
!44 = !DILocation(line: 119, column: 28, scope: !41)
!45 = !DILocation(line: 120, column: 28, scope: !41)
!46 = !DILocation(line: 121, column: 28, scope: !41)
!47 = !DILocation(line: 122, column: 28, scope: !41)
!48 = !DILocation(line: 125, column: 9, scope: !41)
!49 = !DILocation(line: 124, column: 38, scope: !41)
!50 = !DILocation(line: 128, column: 9, scope: !41)
!51 = !DILocation(line: 130, column: 5, scope: !41)
!52 = distinct !DISubprogram(name: "compare_prerelease", linkageName: "compare_prerelease", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65}
!54 = !DILocalVariable(name: "ai", scope: !52, file: !1, line: 135, type: !35)
!55 = !DILocalVariable(name: "bi", scope: !52, file: !1, line: 136, type: !35)
!56 = !DILocalVariable(name: "ae", scope: !52, file: !1, line: 139, type: !35)
!57 = !DILocalVariable(name: "a_dig", scope: !52, file: !1, line: 140, type: !35)
!58 = !DILocalVariable(name: "av", scope: !52, file: !1, line: 141, type: !35)
!59 = !DILocalVariable(name: "be", scope: !52, file: !1, line: 149, type: !35)
!60 = !DILocalVariable(name: "b_dig", scope: !52, file: !1, line: 150, type: !35)
!61 = !DILocalVariable(name: "bv", scope: !52, file: !1, line: 151, type: !35)
!62 = !DILocalVariable(name: "ci", scope: !52, file: !1, line: 165, type: !35)
!63 = !DILocalVariable(name: "al", scope: !52, file: !1, line: 166, type: !35)
!64 = !DILocalVariable(name: "bl", scope: !52, file: !1, line: 167, type: !35)
!65 = !DILocalVariable(name: "ml", scope: !52, file: !1, line: 168, type: !35)
!66 = !DILocation(line: 135, column: 5, scope: !52)
!67 = !DILocation(line: 135, scope: !52)
!68 = !DILocation(line: 136, column: 5, scope: !52)
!69 = !DILocation(line: 136, scope: !52)
!70 = !DILocation(line: 137, column: 5, scope: !52)
!71 = !DILocation(line: 179, column: 12, scope: !52)
!72 = !DILocation(line: 138, column: 27, scope: !52)
!73 = !DILocation(line: 139, column: 9, scope: !52)
!74 = !DILocation(line: 139, scope: !52)
!75 = !DILocation(line: 140, column: 9, scope: !52)
!76 = !DILocation(line: 140, scope: !52)
!77 = !DILocation(line: 141, column: 9, scope: !52)
!78 = !DILocation(line: 141, scope: !52)
!79 = !DILocation(line: 142, column: 9, scope: !52)
!80 = !DILocation(line: 149, column: 9, scope: !52)
!81 = !DILocation(line: 149, scope: !52)
!82 = !DILocation(line: 150, column: 9, scope: !52)
!83 = !DILocation(line: 150, scope: !52)
!84 = !DILocation(line: 151, column: 9, scope: !52)
!85 = !DILocation(line: 151, scope: !52)
!86 = !DILocation(line: 152, column: 9, scope: !52)
!87 = !DILocation(line: 143, column: 30, scope: !52)
!88 = !DILocation(line: 144, column: 35, scope: !52)
!89 = !DILocation(line: 145, column: 35, scope: !52)
!90 = !DILocation(line: 146, column: 27, scope: !52)
!91 = !DILocation(line: 147, column: 16, scope: !52)
!92 = !DILocation(line: 157, column: 16, scope: !52)
!93 = !DILocation(line: 153, column: 30, scope: !52)
!94 = !DILocation(line: 154, column: 35, scope: !52)
!95 = !DILocation(line: 155, column: 35, scope: !52)
!96 = !DILocation(line: 156, column: 27, scope: !52)
!97 = !DILocation(line: 162, column: 26, scope: !52)
!98 = !DILocation(line: 176, column: 26, scope: !52)
!99 = !DILocation(line: 178, column: 12, scope: !52)
!100 = !DILocation(line: 160, column: 28, scope: !52)
!101 = !DILocation(line: 161, column: 26, scope: !52)
!102 = !DILocation(line: 164, column: 24, scope: !52)
!103 = !DILocation(line: 165, column: 13, scope: !52)
!104 = !DILocation(line: 165, scope: !52)
!105 = !DILocation(line: 166, column: 13, scope: !52)
!106 = !DILocation(line: 166, scope: !52)
!107 = !DILocation(line: 167, column: 13, scope: !52)
!108 = !DILocation(line: 167, scope: !52)
!109 = !DILocation(line: 168, column: 13, scope: !52)
!110 = !DILocation(line: 168, scope: !52)
!111 = !DILocation(line: 169, column: 29, scope: !52)
!112 = !DILocation(line: 170, column: 13, scope: !52)
!113 = !DILocation(line: 173, column: 20, scope: !52)
!114 = !DILocation(line: 171, column: 46, scope: !52)
!115 = !DILocation(line: 172, column: 46, scope: !52)
!116 = !DILocation(line: 175, column: 26, scope: !52)
!117 = !DILocation(line: 181, column: 24, scope: !52)
!118 = !DILocation(line: 182, column: 5, scope: !52)
!119 = distinct !DISubprogram(name: "version_eq", linkageName: "version_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = !DILocation(line: 186, column: 5, scope: !119)
!121 = distinct !DISubprogram(name: "version_lt", linkageName: "version_lt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = !DILocation(line: 190, column: 5, scope: !121)
!123 = distinct !DISubprogram(name: "version_gt", linkageName: "version_gt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!124 = !DILocation(line: 194, column: 5, scope: !123)
!125 = distinct !DISubprogram(name: "version_lte", linkageName: "version_lte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 198, column: 5, scope: !125)
!127 = distinct !DISubprogram(name: "version_gte", linkageName: "version_gte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = !DILocation(line: 202, column: 5, scope: !127)
!129 = distinct !DISubprogram(name: "satisfies_constraint", linkageName: "satisfies_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 227, column: 13, scope: !129)
!131 = !DILocation(line: 230, column: 5, scope: !129)
!132 = !DILocation(line: 209, column: 33, scope: !129)
!133 = !DILocation(line: 210, column: 37, scope: !129)
!134 = !DILocation(line: 211, column: 36, scope: !129)
!135 = !DILocation(line: 212, column: 35, scope: !129)
!136 = !DILocation(line: 213, column: 34, scope: !129)
!137 = !DILocation(line: 221, column: 13, scope: !129)
!138 = !DILocation(line: 216, column: 45, scope: !129)
!139 = !DILocation(line: 217, column: 35, scope: !129)
!140 = !DILocation(line: 218, column: 30, scope: !129)
!141 = !DILocation(line: 219, column: 35, scope: !129)
!142 = !DILocation(line: 220, column: 30, scope: !129)
!143 = !DILocation(line: 225, column: 46, scope: !129)
!144 = distinct !DISubprogram(name: "is_compatible", linkageName: "is_compatible", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 236, column: 5, scope: !144)
!146 = distinct !DISubprogram(name: "is_prerelease", linkageName: "is_prerelease", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 240, column: 5, scope: !146)
!148 = distinct !DISubprogram(name: "validate_semver", linkageName: "validate_semver", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 245, column: 22, scope: !148)
!150 = !DILocation(line: 246, column: 22, scope: !148)
!151 = !DILocation(line: 247, column: 22, scope: !148)
!152 = !DILocation(line: 248, column: 5, scope: !148)
!153 = distinct !DISubprogram(name: "next_major", linkageName: "next_major", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = !DILocation(line: 252, column: 5, scope: !153)
!155 = distinct !DISubprogram(name: "next_minor", linkageName: "next_minor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 262, column: 5, scope: !155)
!157 = distinct !DISubprogram(name: "next_patch", linkageName: "next_patch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = !DILocation(line: 272, column: 5, scope: !157)
