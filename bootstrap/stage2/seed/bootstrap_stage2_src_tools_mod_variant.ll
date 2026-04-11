; ModuleID = 'bootstrap/stage2/src/tools/mod/variant.vl'
source_filename = "bootstrap/stage2/src/tools/mod/variant.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"windows\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm32\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"glibc\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"musl\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"linux-\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"linux\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"macos-\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"macos\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"windows-\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"windows\00" }>
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"none-\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm32\00" }>
@.vstr.43 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"wasm32\00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"glibc\00" }>
@.vstr.46 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"glibc\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"musl\00" }>
@.vstr.49 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"musl\00" }>
@.vstr.50 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.51 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.52 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.55 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.56 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"no provider chosen\00" }>
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"provider not in conflict list\00" }>
@.vstr.63 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"package name is required\00" }>
@.vstr.64 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"version is required\00" }>
@.vstr.65 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"target is required\00" }>
@.vstr.66 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid variant index\00" }>
@.vstr.67 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid match quality\00" }>
@.vstr.68 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid match quality\00" }>
@.vstr.69 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"no variant selected but quality set\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"no conflicts\0A\00" }>
@.vstr.72 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.73 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"conflict: capability '\00" }>
@.vstr.74 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' provided by: \00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

declare void @println(ptr)

define internal i1 @starts_at(ptr %0, ptr %1, i64 %2) !dbg !2 {
entry:
  %s = alloca ptr, align 8
  store ptr %0, ptr %s, align 8
  %prefix = alloca ptr, align 8
  store ptr %1, ptr %prefix, align 8
  %pos = alloca i64, align 8
  store i64 %2, ptr %pos, align 8
  %pos1 = load i64, ptr %pos, align 8
  %prefix2 = load ptr, ptr %prefix, align 8
  %v.i64 = ptrtoint ptr %prefix2 to i64
  %call = call i64 @len(i64 %v.i64)
  %add = add i64 %pos1, %call
  %s3 = load ptr, ptr %s, align 8
  %v.i644 = ptrtoint ptr %s3 to i64
  %call5 = call i64 @len(i64 %v.i644)
  %gt = icmp sgt i64 %add, %call5
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 false, !dbg !8

else:                                             ; preds = %entry
  br label %merge, !dbg !8

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !9
  store i64 0, ptr %i, align 8, !dbg !9
    #dbg_declare(ptr %i, !6, !DIExpression(), !10)
  br label %while.cond, !dbg !11

while.cond:                                       ; preds = %merge23, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !11
  %prefix7 = load ptr, ptr %prefix, align 8, !dbg !11
  %v.i648 = ptrtoint ptr %prefix7 to i64, !dbg !11
  %call9 = call i64 @len(i64 %v.i648), !dbg !11
  %lt = icmp slt i64 %i6, %call9, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond10, label %while.body, label %while.end, !dbg !11

while.body:                                       ; preds = %while.cond
  %s11 = load ptr, ptr %s, align 8, !dbg !11
  %v.i6412 = ptrtoint ptr %s11 to i64, !dbg !11
  %pos13 = load i64, ptr %pos, align 8, !dbg !11
  %i14 = load i64, ptr %i, align 8, !dbg !11
  %add15 = add i64 %pos13, %i14, !dbg !11
  %chr = call i64 @byte_at(i64 %v.i6412, i64 %add15), !dbg !11
  %prefix16 = load ptr, ptr %prefix, align 8, !dbg !11
  %v.i6417 = ptrtoint ptr %prefix16 to i64, !dbg !11
  %i18 = load i64, ptr %i, align 8, !dbg !11
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %i18), !dbg !11
  %ne = icmp ne i64 %chr, %chr19, !dbg !11
  %ne.i64 = zext i1 %ne to i64, !dbg !11
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !11
  br i1 %cond20, label %then21, label %else22, !dbg !11

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !12

then21:                                           ; preds = %while.body
  ret i1 false, !dbg !13

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !13

merge23:                                          ; preds = %else22
  %i24 = load i64, ptr %i, align 8, !dbg !14
  %add25 = add i64 %i24, 1, !dbg !14
  store i64 %add25, ptr %i, align 8, !dbg !14
  br label %while.cond, !dbg !14
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @PackageVariants.__field_get_package_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %package_name, !dbg !12
}

define i64 @PackageVariants.__field_set_package_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @PackageVariants.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  %version = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %version, !dbg !12
}

define i64 @PackageVariants.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @PackageVariants.__field_get_v_os(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  %v_os = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %v_os, !dbg !12
}

define i64 @PackageVariants.__field_set_v_os(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @PackageVariants.__field_get_v_arch(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !12
  %v_arch = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %v_arch, !dbg !12
}

define i64 @PackageVariants.__field_set_v_arch(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @PackageVariants.__field_get_v_libc(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !12
  %v_libc = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %v_libc, !dbg !12
}

define i64 @PackageVariants.__field_set_v_libc(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @PackageVariants.__field_get_v_hash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !12
  %v_hash = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %v_hash, !dbg !12
}

define i64 @PackageVariants.__field_set_v_hash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @PackageVariants.__field_get_v_url(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !12
  %v_url = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %v_url, !dbg !12
}

define i64 @PackageVariants.__field_set_v_url(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @PackageVariants.__field_get_v_is_source(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !12
  %v_is_source = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %v_is_source, !dbg !12
}

define i64 @PackageVariants.__field_set_v_is_source(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantSelection.__field_get_package_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %package_name, !dbg !12
}

define i64 @VariantSelection.__field_set_package_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantSelection.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  %version = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %version, !dbg !12
}

define i64 @VariantSelection.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantSelection.__field_get_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  %target = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %target, !dbg !12
}

define i64 @VariantSelection.__field_set_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantSelection.__field_get_selected_variant(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !12
  %selected_variant = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %selected_variant, !dbg !12
}

define i64 @VariantSelection.__field_set_selected_variant(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantSelection.__field_get_match_quality(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !12
  %match_quality = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %match_quality, !dbg !12
}

define i64 @VariantSelection.__field_set_match_quality(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantSelection.__field_get_artifact_hash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !12
  %artifact_hash = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %artifact_hash, !dbg !12
}

define i64 @VariantSelection.__field_set_artifact_hash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @CapabilitySet.__field_get_cap_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  %cap_names = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %cap_names, !dbg !12
}

define i64 @CapabilitySet.__field_set_cap_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @CapabilitySet.__field_get_cap_providers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  %cap_providers = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %cap_providers, !dbg !12
}

define i64 @CapabilitySet.__field_set_cap_providers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @CapabilitySet.__field_get_cap_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  %cap_versions = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %cap_versions, !dbg !12
}

define i64 @CapabilitySet.__field_set_cap_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @ConflictSet.__field_get_conflict_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  %conflict_names = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %conflict_names, !dbg !12
}

define i64 @ConflictSet.__field_set_conflict_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @ConflictSet.__field_get_conflict_providers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  %conflict_providers = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %conflict_providers, !dbg !12
}

define i64 @ConflictSet.__field_set_conflict_providers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @ConflictSet.__field_get_conflict_paths(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  %conflict_paths = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %conflict_paths, !dbg !12
}

define i64 @ConflictSet.__field_set_conflict_paths(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_sel_packages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  %sel_packages = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %sel_packages, !dbg !12
}

define i64 @VariantResult.__field_set_sel_packages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_sel_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  %sel_versions = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %sel_versions, !dbg !12
}

define i64 @VariantResult.__field_set_sel_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_sel_targets(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  %sel_targets = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %sel_targets, !dbg !12
}

define i64 @VariantResult.__field_set_sel_targets(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_sel_indices(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !12
  %sel_indices = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %sel_indices, !dbg !12
}

define i64 @VariantResult.__field_set_sel_indices(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_sel_qualities(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !12
  %sel_qualities = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %sel_qualities, !dbg !12
}

define i64 @VariantResult.__field_set_sel_qualities(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_sel_hashes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !12
  %sel_hashes = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %sel_hashes, !dbg !12
}

define i64 @VariantResult.__field_set_sel_hashes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_conflicts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !12
  %conflicts = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %conflicts, !dbg !12
}

define i64 @VariantResult.__field_set_conflicts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !12
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %warnings, !dbg !12
}

define i64 @VariantResult.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !12
  %errors = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %errors, !dbg !12
}

define i64 @VariantResult.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define i64 @VariantResult.__field_get_success(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !12
  %success = load i64, ptr %f.ptr, align 8, !dbg !12
  ret i64 %success, !dbg !12
}

define i64 @VariantResult.__field_set_success(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !12
  store i64 %1, ptr %f.ptr, align 8, !dbg !12
  ret i64 0, !dbg !12
}

define ptr @new_package_variants(ptr %0, ptr %1) !dbg !15 {
entry:
  %name = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %name, align 8, !dbg !12
  %version = alloca ptr, align 8, !dbg !12
  store ptr %1, ptr %version, align 8, !dbg !12
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %name1 = load ptr, ptr %name, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 %v.i64, ptr %field, align 8, !dbg !16
  %version2 = load ptr, ptr %version, align 8, !dbg !16
  %v.i643 = ptrtoint ptr %version2 to i64, !dbg !16
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %v.i643, ptr %field4, align 8, !dbg !16
  %call = call i64 @List.new(), !dbg !16
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 %call, ptr %field5, align 8, !dbg !16
  %call6 = call i64 @List.new(), !dbg !16
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !16
  store i64 %call6, ptr %field7, align 8, !dbg !16
  %call8 = call i64 @List.new(), !dbg !16
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !16
  store i64 %call8, ptr %field9, align 8, !dbg !16
  %call10 = call i64 @List.new(), !dbg !16
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !16
  store i64 %call10, ptr %field11, align 8, !dbg !16
  %call12 = call i64 @List.new(), !dbg !16
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !16
  store i64 %call12, ptr %field13, align 8, !dbg !16
  %call14 = call i64 @List.new(), !dbg !16
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !16
  store i64 %call14, ptr %field15, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @create_variant_result() !dbg !17 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %call = call i64 @List.new(), !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !18
  store i64 %call, ptr %field, align 8, !dbg !18
  %call1 = call i64 @List.new(), !dbg !18
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !18
  store i64 %call1, ptr %field2, align 8, !dbg !18
  %call3 = call i64 @List.new(), !dbg !18
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !18
  store i64 %call3, ptr %field4, align 8, !dbg !18
  %call5 = call i64 @List.new(), !dbg !18
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !18
  store i64 %call5, ptr %field6, align 8, !dbg !18
  %call7 = call i64 @List.new(), !dbg !18
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !18
  store i64 %call7, ptr %field8, align 8, !dbg !18
  %call9 = call i64 @List.new(), !dbg !18
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !18
  store i64 %call9, ptr %field10, align 8, !dbg !18
  %call11 = call i64 @List.new(), !dbg !18
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !18
  store i64 %call11, ptr %field12, align 8, !dbg !18
  %call13 = call i64 @List.new(), !dbg !18
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !18
  store i64 %call13, ptr %field14, align 8, !dbg !18
  %call15 = call i64 @List.new(), !dbg !18
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !18
  store i64 %call15, ptr %field16, align 8, !dbg !18
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !18
  store i64 1, ptr %field17, align 8, !dbg !18
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !18
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18
}

define ptr @new_capability_set() !dbg !19 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %call = call i64 @List.new(), !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 %call, ptr %field, align 8, !dbg !20
  %call1 = call i64 @List.new(), !dbg !20
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 %call1, ptr %field2, align 8, !dbg !20
  %call3 = call i64 @List.new(), !dbg !20
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !20
  store i64 %call3, ptr %field4, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !20
  ret ptr %ret.ptr, !dbg !20
}

define ptr @new_conflict_set() !dbg !21 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %call = call i64 @List.new(), !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %call, ptr %field, align 8, !dbg !22
  %call1 = call i64 @List.new(), !dbg !22
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 %call1, ptr %field2, align 8, !dbg !22
  %call3 = call i64 @List.new(), !dbg !22
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 %call3, ptr %field4, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22
}

define ptr @new_variant_selection(ptr %0, ptr %1, ptr %2) !dbg !23 {
entry:
  %name = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %name, align 8, !dbg !22
  %version = alloca ptr, align 8, !dbg !22
  store ptr %1, ptr %version, align 8, !dbg !22
  %target = alloca ptr, align 8, !dbg !22
  store ptr %2, ptr %target, align 8, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %name1 = load ptr, ptr %name, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %v.i64, ptr %field, align 8, !dbg !24
  %version2 = load ptr, ptr %version, align 8, !dbg !24
  %v.i643 = ptrtoint ptr %version2 to i64, !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %v.i643, ptr %field4, align 8, !dbg !24
  %target5 = load ptr, ptr %target, align 8, !dbg !24
  %v.i646 = ptrtoint ptr %target5 to i64, !dbg !24
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 %v.i646, ptr %field7, align 8, !dbg !24
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !24
  store i64 -1, ptr %field8, align 8, !dbg !24
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !24
  store i64 -1, ptr %field9, align 8, !dbg !24
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24
}

define i1 @is_valid_os(ptr %0) !dbg !25 {
entry:
  %os = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %os, align 8, !dbg !24
  %os1 = load ptr, ptr %os, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %os1 to i64, !dbg !24
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !24
  %cond = trunc i64 %streq to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i1 true, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %os2 = load ptr, ptr %os, align 8, !dbg !26
  %v.i643 = ptrtoint ptr %os2 to i64, !dbg !26
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !26
  %cond5 = trunc i64 %streq4 to i1, !dbg !26
  br i1 %cond5, label %then6, label %else7, !dbg !26

then6:                                            ; preds = %merge
  ret i1 true, !dbg !27

else7:                                            ; preds = %merge
  br label %merge8, !dbg !27

merge8:                                           ; preds = %else7
  %os9 = load ptr, ptr %os, align 8, !dbg !27
  %v.i6410 = ptrtoint ptr %os9 to i64, !dbg !27
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !27
  %cond12 = trunc i64 %streq11 to i1, !dbg !27
  br i1 %cond12, label %then13, label %else14, !dbg !27

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !28

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !28

merge15:                                          ; preds = %else14
  %os16 = load ptr, ptr %os, align 8, !dbg !28
  %v.i6417 = ptrtoint ptr %os16 to i64, !dbg !28
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !28
  %cond19 = trunc i64 %streq18 to i1, !dbg !28
  br i1 %cond19, label %then20, label %else21, !dbg !28

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !29

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !29

merge22:                                          ; preds = %else21
  ret i1 false, !dbg !30
}

declare i64 @str_eq(ptr, ptr)

define i1 @is_valid_arch(ptr %0) !dbg !31 {
entry:
  %arch = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %arch, align 8, !dbg !30
  %arch1 = load ptr, ptr %arch, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !30
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !30
  %cond = trunc i64 %streq to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  ret i1 true, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !32
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !32
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !32
  %cond5 = trunc i64 %streq4 to i1, !dbg !32
  br i1 %cond5, label %then6, label %else7, !dbg !32

then6:                                            ; preds = %merge
  ret i1 true, !dbg !33

else7:                                            ; preds = %merge
  br label %merge8, !dbg !33

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !33
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !33
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !33
  %cond12 = trunc i64 %streq11 to i1, !dbg !33
  br i1 %cond12, label %then13, label %else14, !dbg !33

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !34

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !34

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !34
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !34
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !34
  %cond19 = trunc i64 %streq18 to i1, !dbg !34
  br i1 %cond19, label %then20, label %else21, !dbg !34

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !35

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !35

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !35
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !35
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !35
  %cond26 = trunc i64 %streq25 to i1, !dbg !35
  br i1 %cond26, label %then27, label %else28, !dbg !35

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !36

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !36

merge29:                                          ; preds = %else28
  ret i1 false, !dbg !37
}

define i1 @is_libc_compatible(ptr %0, ptr %1) !dbg !38 {
entry:
  %required = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %required, align 8, !dbg !37
  %available = alloca ptr, align 8, !dbg !37
  store ptr %1, ptr %available, align 8, !dbg !37
  %required1 = load ptr, ptr %required, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %required1 to i64, !dbg !37
  %available2 = load ptr, ptr %available, align 8, !dbg !37
  %v.i643 = ptrtoint ptr %available2 to i64, !dbg !37
  %streq = call i64 @str_eq(i64 %v.i64, i64 %v.i643), !dbg !37
  %cond = trunc i64 %streq to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret i1 true, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %required4 = load ptr, ptr %required, align 8, !dbg !39
  %v.i645 = ptrtoint ptr %required4 to i64, !dbg !39
  %call = call i64 @len(i64 %v.i645), !dbg !39
  %eq = icmp eq i64 %call, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !39
  br i1 %cond6, label %then7, label %else8, !dbg !39

then7:                                            ; preds = %merge
  ret i1 true, !dbg !40

else8:                                            ; preds = %merge
  br label %merge9, !dbg !40

merge9:                                           ; preds = %else8
  %available10 = load ptr, ptr %available, align 8, !dbg !40
  %v.i6411 = ptrtoint ptr %available10 to i64, !dbg !40
  %call12 = call i64 @len(i64 %v.i6411), !dbg !40
  %eq13 = icmp eq i64 %call12, 0, !dbg !40
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !40
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !40
  br i1 %cond15, label %then16, label %else17, !dbg !40

then16:                                           ; preds = %merge9
  ret i1 true, !dbg !41

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !41

merge18:                                          ; preds = %else17
  %required19 = load ptr, ptr %required, align 8, !dbg !41
  %v.i6420 = ptrtoint ptr %required19 to i64, !dbg !41
  %streq21 = call i64 @str_eq(i64 %v.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !41
  %cond22 = trunc i64 %streq21 to i1, !dbg !41
  br i1 %cond22, label %then23, label %else24, !dbg !41

then23:                                           ; preds = %merge18
  %available26 = load ptr, ptr %available, align 8, !dbg !41
  %v.i6427 = ptrtoint ptr %available26 to i64, !dbg !41
  %streq28 = call i64 @str_eq(i64 %v.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !41
  %cond29 = trunc i64 %streq28 to i1, !dbg !41
  br i1 %cond29, label %then30, label %else31, !dbg !41

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !42

merge25:                                          ; preds = %else24, %merge32
  %ifval = phi i64 [ 0, %merge32 ], [ 0, %else24 ], !dbg !42
  %required33 = load ptr, ptr %required, align 8, !dbg !42
  %v.i6434 = ptrtoint ptr %required33 to i64, !dbg !42
  %streq35 = call i64 @str_eq(i64 %v.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !42
  %cond36 = trunc i64 %streq35 to i1, !dbg !42
  br i1 %cond36, label %then37, label %else38, !dbg !42

then30:                                           ; preds = %then23
  ret i1 true, !dbg !42

else31:                                           ; preds = %then23
  br label %merge32, !dbg !42

merge32:                                          ; preds = %else31
  br label %merge25, !dbg !42

then37:                                           ; preds = %merge25
  ret i1 true, !dbg !43

else38:                                           ; preds = %merge25
  br label %merge39, !dbg !43

merge39:                                          ; preds = %else38
  %available40 = load ptr, ptr %available, align 8, !dbg !43
  %v.i6441 = ptrtoint ptr %available40 to i64, !dbg !43
  %streq42 = call i64 @str_eq(i64 %v.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !43
  %cond43 = trunc i64 %streq42 to i1, !dbg !43
  br i1 %cond43, label %then44, label %else45, !dbg !43

then44:                                           ; preds = %merge39
  ret i1 true, !dbg !44

else45:                                           ; preds = %merge39
  br label %merge46, !dbg !44

merge46:                                          ; preds = %else45
  ret i1 false, !dbg !45
}

define ptr @format_variant_target(ptr %0, ptr %1, ptr %2) !dbg !46 {
entry:
  %os = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %os, align 8, !dbg !45
  %arch = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %arch, align 8, !dbg !45
  %libc = alloca ptr, align 8, !dbg !45
  store ptr %2, ptr %libc, align 8, !dbg !45
  %libc1 = load ptr, ptr %libc, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %libc1 to i64, !dbg !45
  %call = call i64 @len(i64 %v.i64), !dbg !45
  %eq = icmp eq i64 %call, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  %os2 = load ptr, ptr %os, align 8, !dbg !47
  %concat = call ptr @__vela_string_concat(ptr %os2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !47
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !47
  %arch3 = load ptr, ptr %arch, align 8, !dbg !47
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %arch3), !dbg !47
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !47
  %ret.ptr = inttoptr i64 %concat.i645 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %os6 = load ptr, ptr %os, align 8, !dbg !48
  %concat7 = call ptr @__vela_string_concat(ptr %os6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !48
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !48
  %arch9 = load ptr, ptr %arch, align 8, !dbg !48
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i648, ptr %arch9), !dbg !48
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !48
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !48
  %libc14 = load ptr, ptr %libc, align 8, !dbg !48
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6413, ptr %libc14), !dbg !48
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !48
  %ret.ptr17 = inttoptr i64 %concat.i6416 to ptr, !dbg !48
  ret ptr %ret.ptr17, !dbg !48
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @parse_variant_target(ptr %0) !dbg !49 {
entry:
  %target = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %target, align 8, !dbg !48
  %parts = alloca i64, align 8, !dbg !57
  %call = call i64 @List.new(), !dbg !57
  store i64 %call, ptr %parts, align 8, !dbg !57
    #dbg_declare(ptr %parts, !51, !DIExpression(), !58)
  %os = alloca ptr, align 8, !dbg !59
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !59
    #dbg_declare(ptr %os, !52, !DIExpression(), !60)
  %target1 = load ptr, ptr %target, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %target1 to i64, !dbg !59
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %call2 = call i1 @starts_at(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !59
  %p.i64 = zext i1 %call2 to i64, !dbg !59
  %cond = trunc i64 %p.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !61
  br label %merge, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !61
  %os3 = load ptr, ptr %os, align 8, !dbg !61
  %v.i644 = ptrtoint ptr %os3 to i64, !dbg !61
  %streq = call i64 @str_eq(i64 %v.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !61
  %cond5 = trunc i64 %streq to i1, !dbg !61
  br i1 %cond5, label %then6, label %else7, !dbg !61

then6:                                            ; preds = %merge
  %target9 = load ptr, ptr %target, align 8, !dbg !61
  %v.i6410 = ptrtoint ptr %target9 to i64, !dbg !61
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !61
  %call12 = call i1 @starts_at(ptr %a.ptr11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !61
  %p.i6413 = zext i1 %call12 to i64, !dbg !61
  %cond14 = trunc i64 %p.i6413 to i1, !dbg !61
  br i1 %cond14, label %then15, label %else16, !dbg !61

else7:                                            ; preds = %merge
  br label %merge8, !dbg !62

merge8:                                           ; preds = %else7, %merge17
  %ifval19 = phi i64 [ %ifval18, %merge17 ], [ 0, %else7 ], !dbg !62
  %os20 = load ptr, ptr %os, align 8, !dbg !62
  %v.i6421 = ptrtoint ptr %os20 to i64, !dbg !62
  %streq22 = call i64 @str_eq(i64 %v.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !62
  %cond23 = trunc i64 %streq22 to i1, !dbg !62
  br i1 %cond23, label %then24, label %else25, !dbg !62

then15:                                           ; preds = %then6
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !62
  br label %merge17, !dbg !62

else16:                                           ; preds = %then6
  br label %merge17, !dbg !62

merge17:                                          ; preds = %else16, %then15
  %ifval18 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), %then15 ], [ 0, %else16 ], !dbg !62
  br label %merge8, !dbg !62

then24:                                           ; preds = %merge8
  %target27 = load ptr, ptr %target, align 8, !dbg !62
  %v.i6428 = ptrtoint ptr %target27 to i64, !dbg !62
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !62
  %call30 = call i1 @starts_at(ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !62
  %p.i6431 = zext i1 %call30 to i64, !dbg !62
  %cond32 = trunc i64 %p.i6431 to i1, !dbg !62
  br i1 %cond32, label %then33, label %else34, !dbg !62

else25:                                           ; preds = %merge8
  br label %merge26, !dbg !63

merge26:                                          ; preds = %else25, %merge35
  %ifval37 = phi i64 [ %ifval36, %merge35 ], [ 0, %else25 ], !dbg !63
  %os38 = load ptr, ptr %os, align 8, !dbg !63
  %v.i6439 = ptrtoint ptr %os38 to i64, !dbg !63
  %streq40 = call i64 @str_eq(i64 %v.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !63
  %cond41 = trunc i64 %streq40 to i1, !dbg !63
  br i1 %cond41, label %then42, label %else43, !dbg !63

then33:                                           ; preds = %then24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !63
  br label %merge35, !dbg !63

else34:                                           ; preds = %then24
  br label %merge35, !dbg !63

merge35:                                          ; preds = %else34, %then33
  %ifval36 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), %then33 ], [ 0, %else34 ], !dbg !63
  br label %merge26, !dbg !63

then42:                                           ; preds = %merge26
  %target45 = load ptr, ptr %target, align 8, !dbg !63
  %v.i6446 = ptrtoint ptr %target45 to i64, !dbg !63
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !63
  %call48 = call i1 @starts_at(ptr %a.ptr47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !63
  %p.i6449 = zext i1 %call48 to i64, !dbg !63
  %cond50 = trunc i64 %p.i6449 to i1, !dbg !63
  br i1 %cond50, label %then51, label %else52, !dbg !63

else43:                                           ; preds = %merge26
  br label %merge44, !dbg !64

merge44:                                          ; preds = %else43, %merge53
  %ifval55 = phi i64 [ %ifval54, %merge53 ], [ 0, %else43 ], !dbg !64
  %arch_start = alloca i64, align 8, !dbg !65
  store i64 0, ptr %arch_start, align 8, !dbg !65
    #dbg_declare(ptr %arch_start, !53, !DIExpression(), !66)
  %os56 = load ptr, ptr %os, align 8, !dbg !65
  %v.i6457 = ptrtoint ptr %os56 to i64, !dbg !65
  %call58 = call i64 @len(i64 %v.i6457), !dbg !65
  %gt = icmp sgt i64 %call58, 0, !dbg !65
  %gt.i64 = zext i1 %gt to i64, !dbg !65
  %cond59 = trunc i64 %gt.i64 to i1, !dbg !65
  br i1 %cond59, label %then60, label %else61, !dbg !65

then51:                                           ; preds = %then42
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !64
  br label %merge53, !dbg !64

else52:                                           ; preds = %then42
  br label %merge53, !dbg !64

merge53:                                          ; preds = %else52, %then51
  %ifval54 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), %then51 ], [ 0, %else52 ], !dbg !64
  br label %merge44, !dbg !64

then60:                                           ; preds = %merge44
  %os63 = load ptr, ptr %os, align 8, !dbg !67
  %v.i6464 = ptrtoint ptr %os63 to i64, !dbg !67
  %call65 = call i64 @len(i64 %v.i6464), !dbg !67
  %add = add i64 %call65, 1, !dbg !67
  store i64 %add, ptr %arch_start, align 8, !dbg !67
  br label %merge62, !dbg !67

else61:                                           ; preds = %merge44
  br label %merge62, !dbg !67

merge62:                                          ; preds = %else61, %then60
  %ifval66 = phi i64 [ %add, %then60 ], [ 0, %else61 ], !dbg !67
  %parts67 = load i64, ptr %parts, align 8, !dbg !67
  %os68 = load ptr, ptr %os, align 8, !dbg !67
  %v.i6469 = ptrtoint ptr %os68 to i64, !dbg !67
  %call70 = call i64 @List.push(i64 %parts67, i64 %v.i6469), !dbg !67
  %arch = alloca ptr, align 8, !dbg !68
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !68
    #dbg_declare(ptr %arch, !54, !DIExpression(), !69)
  %target71 = load ptr, ptr %target, align 8, !dbg !68
  %v.i6472 = ptrtoint ptr %target71 to i64, !dbg !68
  %arch_start73 = load i64, ptr %arch_start, align 8, !dbg !68
  %a.ptr74 = inttoptr i64 %v.i6472 to ptr, !dbg !68
  %call75 = call i1 @starts_at(ptr %a.ptr74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), i64 %arch_start73), !dbg !68
  %p.i6476 = zext i1 %call75 to i64, !dbg !68
  %cond77 = trunc i64 %p.i6476 to i1, !dbg !68
  br i1 %cond77, label %then78, label %else79, !dbg !68

then78:                                           ; preds = %merge62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !70
  br label %merge80, !dbg !70

else79:                                           ; preds = %merge62
  br label %merge80, !dbg !70

merge80:                                          ; preds = %else79, %then78
  %ifval81 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), %then78 ], [ 0, %else79 ], !dbg !70
  %arch82 = load ptr, ptr %arch, align 8, !dbg !70
  %v.i6483 = ptrtoint ptr %arch82 to i64, !dbg !70
  %streq84 = call i64 @str_eq(i64 %v.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !70
  %cond85 = trunc i64 %streq84 to i1, !dbg !70
  br i1 %cond85, label %then86, label %else87, !dbg !70

then86:                                           ; preds = %merge80
  %target89 = load ptr, ptr %target, align 8, !dbg !70
  %v.i6490 = ptrtoint ptr %target89 to i64, !dbg !70
  %arch_start91 = load i64, ptr %arch_start, align 8, !dbg !70
  %a.ptr92 = inttoptr i64 %v.i6490 to ptr, !dbg !70
  %call93 = call i1 @starts_at(ptr %a.ptr92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), i64 %arch_start91), !dbg !70
  %p.i6494 = zext i1 %call93 to i64, !dbg !70
  %cond95 = trunc i64 %p.i6494 to i1, !dbg !70
  br i1 %cond95, label %then96, label %else97, !dbg !70

else87:                                           ; preds = %merge80
  br label %merge88, !dbg !71

merge88:                                          ; preds = %else87, %merge98
  %ifval100 = phi i64 [ %ifval99, %merge98 ], [ 0, %else87 ], !dbg !71
  %arch101 = load ptr, ptr %arch, align 8, !dbg !71
  %v.i64102 = ptrtoint ptr %arch101 to i64, !dbg !71
  %streq103 = call i64 @str_eq(i64 %v.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !71
  %cond104 = trunc i64 %streq103 to i1, !dbg !71
  br i1 %cond104, label %then105, label %else106, !dbg !71

then96:                                           ; preds = %then86
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !71
  br label %merge98, !dbg !71

else97:                                           ; preds = %then86
  br label %merge98, !dbg !71

merge98:                                          ; preds = %else97, %then96
  %ifval99 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), %then96 ], [ 0, %else97 ], !dbg !71
  br label %merge88, !dbg !71

then105:                                          ; preds = %merge88
  %target108 = load ptr, ptr %target, align 8, !dbg !71
  %v.i64109 = ptrtoint ptr %target108 to i64, !dbg !71
  %arch_start110 = load i64, ptr %arch_start, align 8, !dbg !71
  %a.ptr111 = inttoptr i64 %v.i64109 to ptr, !dbg !71
  %call112 = call i1 @starts_at(ptr %a.ptr111, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), i64 %arch_start110), !dbg !71
  %p.i64113 = zext i1 %call112 to i64, !dbg !71
  %cond114 = trunc i64 %p.i64113 to i1, !dbg !71
  br i1 %cond114, label %then115, label %else116, !dbg !71

else106:                                          ; preds = %merge88
  br label %merge107, !dbg !72

merge107:                                         ; preds = %else106, %merge117
  %ifval119 = phi i64 [ %ifval118, %merge117 ], [ 0, %else106 ], !dbg !72
  %arch120 = load ptr, ptr %arch, align 8, !dbg !72
  %v.i64121 = ptrtoint ptr %arch120 to i64, !dbg !72
  %streq122 = call i64 @str_eq(i64 %v.i64121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !72
  %cond123 = trunc i64 %streq122 to i1, !dbg !72
  br i1 %cond123, label %then124, label %else125, !dbg !72

then115:                                          ; preds = %then105
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !72
  br label %merge117, !dbg !72

else116:                                          ; preds = %then105
  br label %merge117, !dbg !72

merge117:                                         ; preds = %else116, %then115
  %ifval118 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), %then115 ], [ 0, %else116 ], !dbg !72
  br label %merge107, !dbg !72

then124:                                          ; preds = %merge107
  %target127 = load ptr, ptr %target, align 8, !dbg !72
  %v.i64128 = ptrtoint ptr %target127 to i64, !dbg !72
  %arch_start129 = load i64, ptr %arch_start, align 8, !dbg !72
  %a.ptr130 = inttoptr i64 %v.i64128 to ptr, !dbg !72
  %call131 = call i1 @starts_at(ptr %a.ptr130, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), i64 %arch_start129), !dbg !72
  %p.i64132 = zext i1 %call131 to i64, !dbg !72
  %cond133 = trunc i64 %p.i64132 to i1, !dbg !72
  br i1 %cond133, label %then134, label %else135, !dbg !72

else125:                                          ; preds = %merge107
  br label %merge126, !dbg !73

merge126:                                         ; preds = %else125, %merge136
  %ifval138 = phi i64 [ %ifval137, %merge136 ], [ 0, %else125 ], !dbg !73
  %arch139 = load ptr, ptr %arch, align 8, !dbg !73
  %v.i64140 = ptrtoint ptr %arch139 to i64, !dbg !73
  %streq141 = call i64 @str_eq(i64 %v.i64140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !73
  %cond142 = trunc i64 %streq141 to i1, !dbg !73
  br i1 %cond142, label %then143, label %else144, !dbg !73

then134:                                          ; preds = %then124
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !73
  br label %merge136, !dbg !73

else135:                                          ; preds = %then124
  br label %merge136, !dbg !73

merge136:                                         ; preds = %else135, %then134
  %ifval137 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), %then134 ], [ 0, %else135 ], !dbg !73
  br label %merge126, !dbg !73

then143:                                          ; preds = %merge126
  %target146 = load ptr, ptr %target, align 8, !dbg !73
  %v.i64147 = ptrtoint ptr %target146 to i64, !dbg !73
  %arch_start148 = load i64, ptr %arch_start, align 8, !dbg !73
  %a.ptr149 = inttoptr i64 %v.i64147 to ptr, !dbg !73
  %call150 = call i1 @starts_at(ptr %a.ptr149, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), i64 %arch_start148), !dbg !73
  %p.i64151 = zext i1 %call150 to i64, !dbg !73
  %cond152 = trunc i64 %p.i64151 to i1, !dbg !73
  br i1 %cond152, label %then153, label %else154, !dbg !73

else144:                                          ; preds = %merge126
  br label %merge145, !dbg !74

merge145:                                         ; preds = %else144, %merge155
  %ifval157 = phi i64 [ %ifval156, %merge155 ], [ 0, %else144 ], !dbg !74
  %parts158 = load i64, ptr %parts, align 8, !dbg !74
  %arch159 = load ptr, ptr %arch, align 8, !dbg !74
  %v.i64160 = ptrtoint ptr %arch159 to i64, !dbg !74
  %call161 = call i64 @List.push(i64 %parts158, i64 %v.i64160), !dbg !74
  %libc = alloca ptr, align 8, !dbg !75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %libc, align 8, !dbg !75
    #dbg_declare(ptr %libc, !55, !DIExpression(), !76)
  %arch162 = load ptr, ptr %arch, align 8, !dbg !75
  %v.i64163 = ptrtoint ptr %arch162 to i64, !dbg !75
  %call164 = call i64 @len(i64 %v.i64163), !dbg !75
  %gt165 = icmp sgt i64 %call164, 0, !dbg !75
  %gt.i64166 = zext i1 %gt165 to i64, !dbg !75
  %cond167 = trunc i64 %gt.i64166 to i1, !dbg !75
  br i1 %cond167, label %then168, label %else169, !dbg !75

then153:                                          ; preds = %then143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !74
  br label %merge155, !dbg !74

else154:                                          ; preds = %then143
  br label %merge155, !dbg !74

merge155:                                         ; preds = %else154, %then153
  %ifval156 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), %then153 ], [ 0, %else154 ], !dbg !74
  br label %merge145, !dbg !74

then168:                                          ; preds = %merge145
  %arch_start171 = load i64, ptr %arch_start, align 8, !dbg !77
  %arch172 = load ptr, ptr %arch, align 8, !dbg !77
  %v.i64173 = ptrtoint ptr %arch172 to i64, !dbg !77
  %call174 = call i64 @len(i64 %v.i64173), !dbg !77
  %add175 = add i64 %arch_start171, %call174, !dbg !77
  %add176 = add i64 %add175, 1, !dbg !77
  %libc_start = alloca i64, align 8, !dbg !77
  store i64 %add176, ptr %libc_start, align 8, !dbg !77
    #dbg_declare(ptr %libc_start, !56, !DIExpression(), !78)
  %target177 = load ptr, ptr %target, align 8, !dbg !77
  %v.i64178 = ptrtoint ptr %target177 to i64, !dbg !77
  %call179 = call i64 @len(i64 %v.i64178), !dbg !77
  %lt = icmp slt i64 %add176, %call179, !dbg !77
  %lt.i64 = zext i1 %lt to i64, !dbg !77
  %cond180 = trunc i64 %lt.i64 to i1, !dbg !77
  br i1 %cond180, label %then181, label %else182, !dbg !77

else169:                                          ; preds = %merge145
  br label %merge170, !dbg !79

merge170:                                         ; preds = %else169, %merge183
  %ifval231 = phi i64 [ %ifval230, %merge183 ], [ 0, %else169 ], !dbg !79
  %parts232 = load i64, ptr %parts, align 8, !dbg !79
  %libc233 = load ptr, ptr %libc, align 8, !dbg !79
  %v.i64234 = ptrtoint ptr %libc233 to i64, !dbg !79
  %call235 = call i64 @List.push(i64 %parts232, i64 %v.i64234), !dbg !79
  %parts236 = load i64, ptr %parts, align 8, !dbg !80
  %ret.ptr = inttoptr i64 %parts236 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80

then181:                                          ; preds = %then168
  %target184 = load ptr, ptr %target, align 8, !dbg !77
  %v.i64185 = ptrtoint ptr %target184 to i64, !dbg !77
  %a.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !77
  %call187 = call i1 @starts_at(ptr %a.ptr186, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), i64 %add176), !dbg !77
  %p.i64188 = zext i1 %call187 to i64, !dbg !77
  %cond189 = trunc i64 %p.i64188 to i1, !dbg !77
  br i1 %cond189, label %then190, label %else191, !dbg !77

else182:                                          ; preds = %then168
  br label %merge183, !dbg !79

merge183:                                         ; preds = %else182, %merge218
  %ifval230 = phi i64 [ %ifval229, %merge218 ], [ 0, %else182 ], !dbg !79
  br label %merge170, !dbg !79

then190:                                          ; preds = %then181
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %libc, align 8, !dbg !81
  br label %merge192, !dbg !81

else191:                                          ; preds = %then181
  br label %merge192, !dbg !81

merge192:                                         ; preds = %else191, %then190
  %ifval193 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), %then190 ], [ 0, %else191 ], !dbg !81
  %libc194 = load ptr, ptr %libc, align 8, !dbg !81
  %v.i64195 = ptrtoint ptr %libc194 to i64, !dbg !81
  %streq196 = call i64 @str_eq(i64 %v.i64195, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !81
  %cond197 = trunc i64 %streq196 to i1, !dbg !81
  br i1 %cond197, label %then198, label %else199, !dbg !81

then198:                                          ; preds = %merge192
  %target201 = load ptr, ptr %target, align 8, !dbg !81
  %v.i64202 = ptrtoint ptr %target201 to i64, !dbg !81
  %a.ptr203 = inttoptr i64 %v.i64202 to ptr, !dbg !81
  %call204 = call i1 @starts_at(ptr %a.ptr203, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), i64 %add176), !dbg !81
  %p.i64205 = zext i1 %call204 to i64, !dbg !81
  %cond206 = trunc i64 %p.i64205 to i1, !dbg !81
  br i1 %cond206, label %then207, label %else208, !dbg !81

else199:                                          ; preds = %merge192
  br label %merge200, !dbg !82

merge200:                                         ; preds = %else199, %merge209
  %ifval211 = phi i64 [ %ifval210, %merge209 ], [ 0, %else199 ], !dbg !82
  %libc212 = load ptr, ptr %libc, align 8, !dbg !82
  %v.i64213 = ptrtoint ptr %libc212 to i64, !dbg !82
  %streq214 = call i64 @str_eq(i64 %v.i64213, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !82
  %cond215 = trunc i64 %streq214 to i1, !dbg !82
  br i1 %cond215, label %then216, label %else217, !dbg !82

then207:                                          ; preds = %then198
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %libc, align 8, !dbg !82
  br label %merge209, !dbg !82

else208:                                          ; preds = %then198
  br label %merge209, !dbg !82

merge209:                                         ; preds = %else208, %then207
  %ifval210 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), %then207 ], [ 0, %else208 ], !dbg !82
  br label %merge200, !dbg !82

then216:                                          ; preds = %merge200
  %target219 = load ptr, ptr %target, align 8, !dbg !82
  %v.i64220 = ptrtoint ptr %target219 to i64, !dbg !82
  %a.ptr221 = inttoptr i64 %v.i64220 to ptr, !dbg !82
  %call222 = call i1 @starts_at(ptr %a.ptr221, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), i64 %add176), !dbg !82
  %p.i64223 = zext i1 %call222 to i64, !dbg !82
  %cond224 = trunc i64 %p.i64223 to i1, !dbg !82
  br i1 %cond224, label %then225, label %else226, !dbg !82

else217:                                          ; preds = %merge200
  br label %merge218, !dbg !79

merge218:                                         ; preds = %else217, %merge227
  %ifval229 = phi i64 [ %ifval228, %merge227 ], [ 0, %else217 ], !dbg !79
  br label %merge183, !dbg !79

then225:                                          ; preds = %then216
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %libc, align 8, !dbg !79
  br label %merge227, !dbg !79

else226:                                          ; preds = %then216
  br label %merge227, !dbg !79

merge227:                                         ; preds = %else226, %then225
  %ifval228 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), %then225 ], [ 0, %else226 ], !dbg !79
  br label %merge218, !dbg !79
}

declare i64 @List.push(i64, i64)

define i64 @get_source_fallback(ptr %0) !dbg !83 {
entry:
  %pkg = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %pkg, align 8, !dbg !80
  %i = alloca i64, align 8, !dbg !86
  store i64 0, ptr %i, align 8, !dbg !86
    #dbg_declare(ptr %i, !85, !DIExpression(), !87)
  br label %while.cond, !dbg !88

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !88
  %pkg2 = load ptr, ptr %pkg, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %pkg2 to i64, !dbg !88
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !88
  %v_is_source = load i64, ptr %field, align 8, !dbg !88
  %call = call i64 @List.len(i64 %v_is_source), !dbg !88
  %lt = icmp slt i64 %i1, %call, !dbg !88
  %lt.i64 = zext i1 %lt to i64, !dbg !88
  %cond = trunc i64 %lt.i64 to i1, !dbg !88
  br i1 %cond, label %while.body, label %while.end, !dbg !88

while.body:                                       ; preds = %while.cond
  %pkg3 = load ptr, ptr %pkg, align 8, !dbg !88
  %v.i644 = ptrtoint ptr %pkg3 to i64, !dbg !88
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !88
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 7, !dbg !88
  %v_is_source7 = load i64, ptr %field6, align 8, !dbg !88
  %i8 = load i64, ptr %i, align 8, !dbg !88
  %idx = call i64 @List.__index(i64 %v_is_source7, i64 %i8), !dbg !88
  %eq = icmp eq i64 %idx, 1, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond9, label %then, label %else, !dbg !88

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !89

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !90
  ret i64 %i10, !dbg !90

else:                                             ; preds = %while.body
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !91
  %add = add i64 %i11, 1, !dbg !91
  store i64 %add, ptr %i, align 8, !dbg !91
  br label %while.cond, !dbg !91
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define ptr @select_variant(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !92 {
entry:
  %pkg = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %pkg, align 8, !dbg !89
  %target_os = alloca ptr, align 8, !dbg !89
  store ptr %1, ptr %target_os, align 8, !dbg !89
  %target_arch = alloca ptr, align 8, !dbg !89
  store ptr %2, ptr %target_arch, align 8, !dbg !89
  %target_libc = alloca ptr, align 8, !dbg !89
  store ptr %3, ptr %target_libc, align 8, !dbg !89
  %target_os1 = load ptr, ptr %target_os, align 8, !dbg !98
  %v.i64 = ptrtoint ptr %target_os1 to i64, !dbg !98
  %target_arch2 = load ptr, ptr %target_arch, align 8, !dbg !98
  %v.i643 = ptrtoint ptr %target_arch2 to i64, !dbg !98
  %target_libc4 = load ptr, ptr %target_libc, align 8, !dbg !98
  %v.i645 = ptrtoint ptr %target_libc4 to i64, !dbg !98
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !98
  %a.ptr6 = inttoptr i64 %v.i643 to ptr, !dbg !98
  %a.ptr7 = inttoptr i64 %v.i645 to ptr, !dbg !98
  %call = call ptr @format_variant_target(ptr %a.ptr, ptr %a.ptr6, ptr %a.ptr7), !dbg !98
  %r.i64 = ptrtoint ptr %call to i64, !dbg !98
  %tgt = alloca i64, align 8, !dbg !98
  store i64 %r.i64, ptr %tgt, align 8, !dbg !98
    #dbg_declare(ptr %tgt, !94, !DIExpression(), !99)
  %sel = alloca ptr, align 8, !dbg !100
  %pkg8 = load ptr, ptr %pkg, align 8, !dbg !100
  %v.i649 = ptrtoint ptr %pkg8 to i64, !dbg !100
  %s.ptr = inttoptr i64 %v.i649 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !100
  %package_name = load i64, ptr %field, align 8, !dbg !100
  %pkg10 = load ptr, ptr %pkg, align 8, !dbg !100
  %v.i6411 = ptrtoint ptr %pkg10 to i64, !dbg !100
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !100
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !100
  %version = load i64, ptr %field13, align 8, !dbg !100
  %a.ptr14 = inttoptr i64 %package_name to ptr, !dbg !100
  %a.ptr15 = inttoptr i64 %version to ptr, !dbg !100
  %a.ptr16 = inttoptr i64 %r.i64 to ptr, !dbg !100
  %call17 = call ptr @new_variant_selection(ptr %a.ptr14, ptr %a.ptr15, ptr %a.ptr16), !dbg !100
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !100
  store i64 %r.i6418, ptr %sel, align 8, !dbg !100
    #dbg_declare(ptr %sel, !95, !DIExpression(), !101)
  %pkg19 = load ptr, ptr %pkg, align 8, !dbg !100
  %v.i6420 = ptrtoint ptr %pkg19 to i64, !dbg !100
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !100
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !100
  %v_os = load i64, ptr %field22, align 8, !dbg !100
  %call23 = call i64 @List.len(i64 %v_os), !dbg !100
  %eq = icmp eq i64 %call23, 0, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  %sel24 = load ptr, ptr %sel, align 8, !dbg !102
  %v.i6425 = ptrtoint ptr %sel24 to i64, !dbg !102
  %ret.ptr = inttoptr i64 %v.i6425 to ptr, !dbg !102
  ret ptr %ret.ptr, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103
    #dbg_declare(ptr %i, !96, !DIExpression(), !104)
  br label %while.cond, !dbg !105

while.cond:                                       ; preds = %merge44, %merge
  %i26 = load i64, ptr %i, align 8, !dbg !105
  %pkg27 = load ptr, ptr %pkg, align 8, !dbg !105
  %v.i6428 = ptrtoint ptr %pkg27 to i64, !dbg !105
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !105
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !105
  %v_os31 = load i64, ptr %field30, align 8, !dbg !105
  %call32 = call i64 @List.len(i64 %v_os31), !dbg !105
  %lt = icmp slt i64 %i26, %call32, !dbg !105
  %lt.i64 = zext i1 %lt to i64, !dbg !105
  %cond33 = trunc i64 %lt.i64 to i1, !dbg !105
  br i1 %cond33, label %while.body, label %while.end, !dbg !105

while.body:                                       ; preds = %while.cond
  %pkg34 = load ptr, ptr %pkg, align 8, !dbg !105
  %v.i6435 = ptrtoint ptr %pkg34 to i64, !dbg !105
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !105
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 7, !dbg !105
  %v_is_source = load i64, ptr %field37, align 8, !dbg !105
  %i38 = load i64, ptr %i, align 8, !dbg !105
  %idx = call i64 @List.__index(i64 %v_is_source, i64 %i38), !dbg !105
  %eq39 = icmp eq i64 %idx, 0, !dbg !105
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !105
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !105
  br i1 %cond41, label %then42, label %else43, !dbg !105

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !106
  br label %while.cond109, !dbg !107

then42:                                           ; preds = %while.body
  %pkg45 = load ptr, ptr %pkg, align 8, !dbg !105
  %v.i6446 = ptrtoint ptr %pkg45 to i64, !dbg !105
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !105
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !105
  %v_os49 = load i64, ptr %field48, align 8, !dbg !105
  %i50 = load i64, ptr %i, align 8, !dbg !105
  %idx51 = call i64 @List.__index(i64 %v_os49, i64 %i50), !dbg !105
  %target_os52 = load ptr, ptr %target_os, align 8, !dbg !105
  %v.i6453 = ptrtoint ptr %target_os52 to i64, !dbg !105
  %streq = call i64 @str_eq(i64 %idx51, i64 %v.i6453), !dbg !105
  %cond54 = trunc i64 %streq to i1, !dbg !105
  br i1 %cond54, label %then55, label %else56, !dbg !105

else43:                                           ; preds = %while.body
  br label %merge44, !dbg !108

merge44:                                          ; preds = %else43, %merge57
  %ifval107 = phi i64 [ %ifval106, %merge57 ], [ 0, %else43 ], !dbg !108
  %i108 = load i64, ptr %i, align 8, !dbg !109
  %add = add i64 %i108, 1, !dbg !109
  store i64 %add, ptr %i, align 8, !dbg !109
  br label %while.cond, !dbg !109

then55:                                           ; preds = %then42
  %pkg58 = load ptr, ptr %pkg, align 8, !dbg !105
  %v.i6459 = ptrtoint ptr %pkg58 to i64, !dbg !105
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !105
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 3, !dbg !105
  %v_arch = load i64, ptr %field61, align 8, !dbg !105
  %i62 = load i64, ptr %i, align 8, !dbg !105
  %idx63 = call i64 @List.__index(i64 %v_arch, i64 %i62), !dbg !105
  %target_arch64 = load ptr, ptr %target_arch, align 8, !dbg !105
  %v.i6465 = ptrtoint ptr %target_arch64 to i64, !dbg !105
  %streq66 = call i64 @str_eq(i64 %idx63, i64 %v.i6465), !dbg !105
  %cond67 = trunc i64 %streq66 to i1, !dbg !105
  br i1 %cond67, label %then68, label %else69, !dbg !105

else56:                                           ; preds = %then42
  br label %merge57, !dbg !108

merge57:                                          ; preds = %else56, %merge70
  %ifval106 = phi i64 [ %ifval, %merge70 ], [ 0, %else56 ], !dbg !108
  br label %merge44, !dbg !108

then68:                                           ; preds = %then55
  %pkg71 = load ptr, ptr %pkg, align 8, !dbg !105
  %v.i6472 = ptrtoint ptr %pkg71 to i64, !dbg !105
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !105
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 4, !dbg !105
  %v_libc = load i64, ptr %field74, align 8, !dbg !105
  %i75 = load i64, ptr %i, align 8, !dbg !105
  %idx76 = call i64 @List.__index(i64 %v_libc, i64 %i75), !dbg !105
  %target_libc77 = load ptr, ptr %target_libc, align 8, !dbg !105
  %v.i6478 = ptrtoint ptr %target_libc77 to i64, !dbg !105
  %streq79 = call i64 @str_eq(i64 %idx76, i64 %v.i6478), !dbg !105
  %cond80 = trunc i64 %streq79 to i1, !dbg !105
  br i1 %cond80, label %then81, label %else82, !dbg !105

else69:                                           ; preds = %then55
  br label %merge70, !dbg !108

merge70:                                          ; preds = %else69, %merge83
  %ifval = phi i64 [ 0, %merge83 ], [ 0, %else69 ], !dbg !108
  br label %merge57, !dbg !108

then81:                                           ; preds = %then68
  %i84 = load i64, ptr %i, align 8, !dbg !110
  %sel85 = load ptr, ptr %sel, align 8, !dbg !110
  %v.i6486 = ptrtoint ptr %sel85 to i64, !dbg !110
  %s.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !110
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 3, !dbg !110
  store i64 %i84, ptr %field88, align 8, !dbg !110
  %sel89 = load ptr, ptr %sel, align 8, !dbg !111
  %v.i6490 = ptrtoint ptr %sel89 to i64, !dbg !111
  %s.ptr91 = inttoptr i64 %v.i6490 to ptr, !dbg !111
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 4, !dbg !111
  store i64 0, ptr %field92, align 8, !dbg !111
  %pkg93 = load ptr, ptr %pkg, align 8, !dbg !112
  %v.i6494 = ptrtoint ptr %pkg93 to i64, !dbg !112
  %s.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !112
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 5, !dbg !112
  %v_hash = load i64, ptr %field96, align 8, !dbg !112
  %i97 = load i64, ptr %i, align 8, !dbg !112
  %idx98 = call i64 @List.__index(i64 %v_hash, i64 %i97), !dbg !112
  %sel99 = load ptr, ptr %sel, align 8, !dbg !112
  %v.i64100 = ptrtoint ptr %sel99 to i64, !dbg !112
  %s.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !112
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 5, !dbg !112
  store i64 %idx98, ptr %field102, align 8, !dbg !112
  %sel103 = load ptr, ptr %sel, align 8, !dbg !108
  %v.i64104 = ptrtoint ptr %sel103 to i64, !dbg !108
  %ret.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !108
  ret ptr %ret.ptr105, !dbg !108

else82:                                           ; preds = %then68
  br label %merge83, !dbg !108

merge83:                                          ; preds = %else82
  br label %merge70, !dbg !108

while.cond109:                                    ; preds = %merge134, %while.end
  %i112 = load i64, ptr %i, align 8, !dbg !107
  %pkg113 = load ptr, ptr %pkg, align 8, !dbg !107
  %v.i64114 = ptrtoint ptr %pkg113 to i64, !dbg !107
  %s.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !107
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 2, !dbg !107
  %v_os117 = load i64, ptr %field116, align 8, !dbg !107
  %call118 = call i64 @List.len(i64 %v_os117), !dbg !107
  %lt119 = icmp slt i64 %i112, %call118, !dbg !107
  %lt.i64120 = zext i1 %lt119 to i64, !dbg !107
  %cond121 = trunc i64 %lt.i64120 to i1, !dbg !107
  br i1 %cond121, label %while.body110, label %while.end111, !dbg !107

while.body110:                                    ; preds = %while.cond109
  %pkg122 = load ptr, ptr %pkg, align 8, !dbg !107
  %v.i64123 = ptrtoint ptr %pkg122 to i64, !dbg !107
  %s.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !107
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 7, !dbg !107
  %v_is_source126 = load i64, ptr %field125, align 8, !dbg !107
  %i127 = load i64, ptr %i, align 8, !dbg !107
  %idx128 = call i64 @List.__index(i64 %v_is_source126, i64 %i127), !dbg !107
  %eq129 = icmp eq i64 %idx128, 0, !dbg !107
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !107
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !107
  br i1 %cond131, label %then132, label %else133, !dbg !107

while.end111:                                     ; preds = %while.cond109
  %pkg207 = load ptr, ptr %pkg, align 8, !dbg !113
  %v.i64208 = ptrtoint ptr %pkg207 to i64, !dbg !113
  %a.ptr209 = inttoptr i64 %v.i64208 to ptr, !dbg !113
  %call210 = call i64 @get_source_fallback(ptr %a.ptr209), !dbg !113
  %src = alloca i64, align 8, !dbg !113
  store i64 %call210, ptr %src, align 8, !dbg !113
    #dbg_declare(ptr %src, !97, !DIExpression(), !114)
  %ge = icmp sge i64 %call210, 0, !dbg !113
  %ge.i64 = zext i1 %ge to i64, !dbg !113
  %cond211 = trunc i64 %ge.i64 to i1, !dbg !113
  br i1 %cond211, label %then212, label %else213, !dbg !113

then132:                                          ; preds = %while.body110
  %pkg135 = load ptr, ptr %pkg, align 8, !dbg !107
  %v.i64136 = ptrtoint ptr %pkg135 to i64, !dbg !107
  %s.ptr137 = inttoptr i64 %v.i64136 to ptr, !dbg !107
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 2, !dbg !107
  %v_os139 = load i64, ptr %field138, align 8, !dbg !107
  %i140 = load i64, ptr %i, align 8, !dbg !107
  %idx141 = call i64 @List.__index(i64 %v_os139, i64 %i140), !dbg !107
  %target_os142 = load ptr, ptr %target_os, align 8, !dbg !107
  %v.i64143 = ptrtoint ptr %target_os142 to i64, !dbg !107
  %streq144 = call i64 @str_eq(i64 %idx141, i64 %v.i64143), !dbg !107
  %cond145 = trunc i64 %streq144 to i1, !dbg !107
  br i1 %cond145, label %then146, label %else147, !dbg !107

else133:                                          ; preds = %while.body110
  br label %merge134, !dbg !115

merge134:                                         ; preds = %else133, %merge148
  %ifval204 = phi i64 [ %ifval203, %merge148 ], [ 0, %else133 ], !dbg !115
  %i205 = load i64, ptr %i, align 8, !dbg !116
  %add206 = add i64 %i205, 1, !dbg !116
  store i64 %add206, ptr %i, align 8, !dbg !116
  br label %while.cond109, !dbg !116

then146:                                          ; preds = %then132
  %pkg149 = load ptr, ptr %pkg, align 8, !dbg !107
  %v.i64150 = ptrtoint ptr %pkg149 to i64, !dbg !107
  %s.ptr151 = inttoptr i64 %v.i64150 to ptr, !dbg !107
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 3, !dbg !107
  %v_arch153 = load i64, ptr %field152, align 8, !dbg !107
  %i154 = load i64, ptr %i, align 8, !dbg !107
  %idx155 = call i64 @List.__index(i64 %v_arch153, i64 %i154), !dbg !107
  %target_arch156 = load ptr, ptr %target_arch, align 8, !dbg !107
  %v.i64157 = ptrtoint ptr %target_arch156 to i64, !dbg !107
  %streq158 = call i64 @str_eq(i64 %idx155, i64 %v.i64157), !dbg !107
  %cond159 = trunc i64 %streq158 to i1, !dbg !107
  br i1 %cond159, label %then160, label %else161, !dbg !107

else147:                                          ; preds = %then132
  br label %merge148, !dbg !115

merge148:                                         ; preds = %else147, %merge162
  %ifval203 = phi i64 [ %ifval202, %merge162 ], [ 0, %else147 ], !dbg !115
  br label %merge134, !dbg !115

then160:                                          ; preds = %then146
  %target_libc163 = load ptr, ptr %target_libc, align 8, !dbg !107
  %v.i64164 = ptrtoint ptr %target_libc163 to i64, !dbg !107
  %pkg165 = load ptr, ptr %pkg, align 8, !dbg !107
  %v.i64166 = ptrtoint ptr %pkg165 to i64, !dbg !107
  %s.ptr167 = inttoptr i64 %v.i64166 to ptr, !dbg !107
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 4, !dbg !107
  %v_libc169 = load i64, ptr %field168, align 8, !dbg !107
  %i170 = load i64, ptr %i, align 8, !dbg !107
  %idx171 = call i64 @List.__index(i64 %v_libc169, i64 %i170), !dbg !107
  %a.ptr172 = inttoptr i64 %v.i64164 to ptr, !dbg !107
  %a.ptr173 = inttoptr i64 %idx171 to ptr, !dbg !107
  %call174 = call i1 @is_libc_compatible(ptr %a.ptr172, ptr %a.ptr173), !dbg !107
  %p.i64 = zext i1 %call174 to i64, !dbg !107
  %cond175 = trunc i64 %p.i64 to i1, !dbg !107
  br i1 %cond175, label %then176, label %else177, !dbg !107

else161:                                          ; preds = %then146
  br label %merge162, !dbg !115

merge162:                                         ; preds = %else161, %merge178
  %ifval202 = phi i64 [ 0, %merge178 ], [ 0, %else161 ], !dbg !115
  br label %merge148, !dbg !115

then176:                                          ; preds = %then160
  %i179 = load i64, ptr %i, align 8, !dbg !117
  %sel180 = load ptr, ptr %sel, align 8, !dbg !117
  %v.i64181 = ptrtoint ptr %sel180 to i64, !dbg !117
  %s.ptr182 = inttoptr i64 %v.i64181 to ptr, !dbg !117
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 3, !dbg !117
  store i64 %i179, ptr %field183, align 8, !dbg !117
  %sel184 = load ptr, ptr %sel, align 8, !dbg !118
  %v.i64185 = ptrtoint ptr %sel184 to i64, !dbg !118
  %s.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !118
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 4, !dbg !118
  store i64 1, ptr %field187, align 8, !dbg !118
  %pkg188 = load ptr, ptr %pkg, align 8, !dbg !119
  %v.i64189 = ptrtoint ptr %pkg188 to i64, !dbg !119
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !119
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 5, !dbg !119
  %v_hash192 = load i64, ptr %field191, align 8, !dbg !119
  %i193 = load i64, ptr %i, align 8, !dbg !119
  %idx194 = call i64 @List.__index(i64 %v_hash192, i64 %i193), !dbg !119
  %sel195 = load ptr, ptr %sel, align 8, !dbg !119
  %v.i64196 = ptrtoint ptr %sel195 to i64, !dbg !119
  %s.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !119
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr197, i32 0, i32 5, !dbg !119
  store i64 %idx194, ptr %field198, align 8, !dbg !119
  %sel199 = load ptr, ptr %sel, align 8, !dbg !115
  %v.i64200 = ptrtoint ptr %sel199 to i64, !dbg !115
  %ret.ptr201 = inttoptr i64 %v.i64200 to ptr, !dbg !115
  ret ptr %ret.ptr201, !dbg !115

else177:                                          ; preds = %then160
  br label %merge178, !dbg !115

merge178:                                         ; preds = %else177
  br label %merge162, !dbg !115

then212:                                          ; preds = %while.end111
  %sel215 = load ptr, ptr %sel, align 8, !dbg !120
  %v.i64216 = ptrtoint ptr %sel215 to i64, !dbg !120
  %s.ptr217 = inttoptr i64 %v.i64216 to ptr, !dbg !120
  %field218 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr217, i32 0, i32 3, !dbg !120
  store i64 %call210, ptr %field218, align 8, !dbg !120
  %sel219 = load ptr, ptr %sel, align 8, !dbg !121
  %v.i64220 = ptrtoint ptr %sel219 to i64, !dbg !121
  %s.ptr221 = inttoptr i64 %v.i64220 to ptr, !dbg !121
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr221, i32 0, i32 4, !dbg !121
  store i64 2, ptr %field222, align 8, !dbg !121
  %pkg223 = load ptr, ptr %pkg, align 8, !dbg !122
  %v.i64224 = ptrtoint ptr %pkg223 to i64, !dbg !122
  %s.ptr225 = inttoptr i64 %v.i64224 to ptr, !dbg !122
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr225, i32 0, i32 5, !dbg !122
  %v_hash227 = load i64, ptr %field226, align 8, !dbg !122
  %idx228 = call i64 @List.__index(i64 %v_hash227, i64 %call210), !dbg !122
  %sel229 = load ptr, ptr %sel, align 8, !dbg !122
  %v.i64230 = ptrtoint ptr %sel229 to i64, !dbg !122
  %s.ptr231 = inttoptr i64 %v.i64230 to ptr, !dbg !122
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr231, i32 0, i32 5, !dbg !122
  store i64 %idx228, ptr %field232, align 8, !dbg !122
  br label %merge214, !dbg !122

else213:                                          ; preds = %while.end111
  br label %merge214, !dbg !122

merge214:                                         ; preds = %else213, %then212
  %ifval233 = phi i64 [ %idx228, %then212 ], [ 0, %else213 ], !dbg !122
  %sel234 = load ptr, ptr %sel, align 8, !dbg !123
  %v.i64235 = ptrtoint ptr %sel234 to i64, !dbg !123
  %ret.ptr236 = inttoptr i64 %v.i64235 to ptr, !dbg !123
  ret ptr %ret.ptr236, !dbg !123
}

define ptr @detect_capability_conflicts(ptr %0) !dbg !124 {
entry:
  %caps = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %caps, align 8, !dbg !123
  %cs = alloca ptr, align 8, !dbg !135
  %call = call ptr @new_conflict_set(), !dbg !135
  %r.i64 = ptrtoint ptr %call to i64, !dbg !135
  store i64 %r.i64, ptr %cs, align 8, !dbg !135
    #dbg_declare(ptr %cs, !126, !DIExpression(), !136)
  %i = alloca i64, align 8, !dbg !137
  store i64 0, ptr %i, align 8, !dbg !137
    #dbg_declare(ptr %i, !127, !DIExpression(), !138)
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %merge35, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !139
  %caps2 = load ptr, ptr %caps, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %caps2 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !139
  %cap_names = load i64, ptr %field, align 8, !dbg !139
  %call3 = call i64 @List.len(i64 %cap_names), !dbg !139
  %lt = icmp slt i64 %i1, %call3, !dbg !139
  %lt.i64 = zext i1 %lt to i64, !dbg !139
  %cond = trunc i64 %lt.i64 to i1, !dbg !139
  br i1 %cond, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  %caps4 = load ptr, ptr %caps, align 8, !dbg !140
  %v.i645 = ptrtoint ptr %caps4 to i64, !dbg !140
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !140
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !140
  %cap_names8 = load i64, ptr %field7, align 8, !dbg !140
  %i9 = load i64, ptr %i, align 8, !dbg !140
  %idx = call i64 @List.__index(i64 %cap_names8, i64 %i9), !dbg !140
  %cap_name = alloca i64, align 8, !dbg !140
  store i64 %idx, ptr %cap_name, align 8, !dbg !140
    #dbg_declare(ptr %cap_name, !128, !DIExpression(), !141)
  %already = alloca i64, align 8, !dbg !142
  store i64 0, ptr %already, align 8, !dbg !142
    #dbg_declare(ptr %already, !129, !DIExpression(), !143)
  %k = alloca i64, align 8, !dbg !144
  store i64 0, ptr %k, align 8, !dbg !144
    #dbg_declare(ptr %k, !130, !DIExpression(), !145)
  br label %while.cond10, !dbg !146

while.end:                                        ; preds = %while.cond
  %cs111 = load ptr, ptr %cs, align 8, !dbg !147
  %v.i64112 = ptrtoint ptr %cs111 to i64, !dbg !147
  %ret.ptr = inttoptr i64 %v.i64112 to ptr, !dbg !147
  ret ptr %ret.ptr, !dbg !147

while.cond10:                                     ; preds = %merge, %while.body
  %k13 = load i64, ptr %k, align 8, !dbg !146
  %cs14 = load ptr, ptr %cs, align 8, !dbg !146
  %v.i6415 = ptrtoint ptr %cs14 to i64, !dbg !146
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !146
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !146
  %conflict_names = load i64, ptr %field17, align 8, !dbg !146
  %call18 = call i64 @List.len(i64 %conflict_names), !dbg !146
  %lt19 = icmp slt i64 %k13, %call18, !dbg !146
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !146
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !146
  br i1 %cond21, label %while.body11, label %while.end12, !dbg !146

while.body11:                                     ; preds = %while.cond10
  %cs22 = load ptr, ptr %cs, align 8, !dbg !146
  %v.i6423 = ptrtoint ptr %cs22 to i64, !dbg !146
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !146
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !146
  %conflict_names26 = load i64, ptr %field25, align 8, !dbg !146
  %k27 = load i64, ptr %k, align 8, !dbg !146
  %idx28 = call i64 @List.__index(i64 %conflict_names26, i64 %k27), !dbg !146
  %eq = icmp eq i64 %idx28, %idx, !dbg !146
  %eq.i64 = zext i1 %eq to i64, !dbg !146
  %cond29 = trunc i64 %eq.i64 to i1, !dbg !146
  br i1 %cond29, label %then, label %else, !dbg !146

while.end12:                                      ; preds = %while.cond10
  %already31 = load i64, ptr %already, align 8, !dbg !148
  %not.cmp = icmp eq i64 %already31, 0, !dbg !148
  %not = zext i1 %not.cmp to i64, !dbg !148
  %cond32 = trunc i64 %not to i1, !dbg !148
  br i1 %cond32, label %then33, label %else34, !dbg !148

then:                                             ; preds = %while.body11
  store i64 1, ptr %already, align 8, !dbg !149
  br label %merge, !dbg !149

else:                                             ; preds = %while.body11
  br label %merge, !dbg !149

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !149
  %k30 = load i64, ptr %k, align 8, !dbg !148
  %add = add i64 %k30, 1, !dbg !148
  store i64 %add, ptr %k, align 8, !dbg !148
  br label %while.cond10, !dbg !148

then33:                                           ; preds = %while.end12
  %providers = alloca ptr, align 8, !dbg !150
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %providers, align 8, !dbg !150
    #dbg_declare(ptr %providers, !131, !DIExpression(), !151)
  %count = alloca i64, align 8, !dbg !152
  store i64 0, ptr %count, align 8, !dbg !152
    #dbg_declare(ptr %count, !132, !DIExpression(), !153)
  %j = alloca i64, align 8, !dbg !154
  store i64 0, ptr %j, align 8, !dbg !154
    #dbg_declare(ptr %j, !133, !DIExpression(), !155)
  br label %while.cond36, !dbg !156

else34:                                           ; preds = %while.end12
  br label %merge35, !dbg !157

merge35:                                          ; preds = %else34, %merge88
  %ifval108 = phi i64 [ %ifval107, %merge88 ], [ 0, %else34 ], !dbg !157
  %i109 = load i64, ptr %i, align 8, !dbg !158
  %add110 = add i64 %i109, 1, !dbg !158
  store i64 %add110, ptr %i, align 8, !dbg !158
  br label %while.cond, !dbg !158

while.cond36:                                     ; preds = %merge61, %then33
  %j39 = load i64, ptr %j, align 8, !dbg !156
  %caps40 = load ptr, ptr %caps, align 8, !dbg !156
  %v.i6441 = ptrtoint ptr %caps40 to i64, !dbg !156
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !156
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !156
  %cap_names44 = load i64, ptr %field43, align 8, !dbg !156
  %call45 = call i64 @List.len(i64 %cap_names44), !dbg !156
  %lt46 = icmp slt i64 %j39, %call45, !dbg !156
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !156
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !156
  br i1 %cond48, label %while.body37, label %while.end38, !dbg !156

while.body37:                                     ; preds = %while.cond36
  %caps49 = load ptr, ptr %caps, align 8, !dbg !156
  %v.i6450 = ptrtoint ptr %caps49 to i64, !dbg !156
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !156
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !156
  %cap_names53 = load i64, ptr %field52, align 8, !dbg !156
  %j54 = load i64, ptr %j, align 8, !dbg !156
  %idx55 = call i64 @List.__index(i64 %cap_names53, i64 %j54), !dbg !156
  %eq56 = icmp eq i64 %idx55, %idx, !dbg !156
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !156
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !156
  br i1 %cond58, label %then59, label %else60, !dbg !156

while.end38:                                      ; preds = %while.cond36
  %count82 = load i64, ptr %count, align 8, !dbg !157
  %gt83 = icmp sgt i64 %count82, 1, !dbg !157
  %gt.i6484 = zext i1 %gt83 to i64, !dbg !157
  %cond85 = trunc i64 %gt.i6484 to i1, !dbg !157
  br i1 %cond85, label %then86, label %else87, !dbg !157

then59:                                           ; preds = %while.body37
  %caps62 = load ptr, ptr %caps, align 8, !dbg !159
  %v.i6463 = ptrtoint ptr %caps62 to i64, !dbg !159
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !159
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !159
  %cap_providers = load i64, ptr %field65, align 8, !dbg !159
  %j66 = load i64, ptr %j, align 8, !dbg !159
  %idx67 = call i64 @List.__index(i64 %cap_providers, i64 %j66), !dbg !159
  %pname = alloca i64, align 8, !dbg !159
  store i64 %idx67, ptr %pname, align 8, !dbg !159
    #dbg_declare(ptr %pname, !134, !DIExpression(), !160)
  %count68 = load i64, ptr %count, align 8, !dbg !159
  %gt = icmp sgt i64 %count68, 0, !dbg !159
  %gt.i64 = zext i1 %gt to i64, !dbg !159
  %cond69 = trunc i64 %gt.i64 to i1, !dbg !159
  br i1 %cond69, label %then70, label %else71, !dbg !159

else60:                                           ; preds = %while.body37
  br label %merge61, !dbg !161

merge61:                                          ; preds = %else60, %merge72
  %ifval79 = phi i64 [ %add78, %merge72 ], [ 0, %else60 ], !dbg !161
  %j80 = load i64, ptr %j, align 8, !dbg !157
  %add81 = add i64 %j80, 1, !dbg !157
  store i64 %add81, ptr %j, align 8, !dbg !157
  br label %while.cond36, !dbg !157

then70:                                           ; preds = %then59
  %providers73 = load ptr, ptr %providers, align 8, !dbg !162
  %concat = call ptr @__vela_string_concat(ptr %providers73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !162
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !162
  %istr = call ptr @__vela_i64_to_string(i64 %idx67), !dbg !162
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !162
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !162
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !162
  store i64 %concat.i6475, ptr %providers, align 8, !dbg !162
  br label %merge72, !dbg !162

else71:                                           ; preds = %then59
  store i64 %idx67, ptr %providers, align 8, !dbg !163
  br label %merge72, !dbg !163

merge72:                                          ; preds = %else71, %then70
  %ifval76 = phi i64 [ %concat.i6475, %then70 ], [ %idx67, %else71 ], !dbg !163
  %count77 = load i64, ptr %count, align 8, !dbg !161
  %add78 = add i64 %count77, 1, !dbg !161
  store i64 %add78, ptr %count, align 8, !dbg !161
  br label %merge61, !dbg !161

then86:                                           ; preds = %while.end38
  %cs89 = load ptr, ptr %cs, align 8, !dbg !157
  %v.i6490 = ptrtoint ptr %cs89 to i64, !dbg !157
  %s.ptr91 = inttoptr i64 %v.i6490 to ptr, !dbg !157
  %field92 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 0, !dbg !157
  %conflict_names93 = load i64, ptr %field92, align 8, !dbg !157
  %call94 = call i64 @List.push(i64 %conflict_names93, i64 %idx), !dbg !157
  %cs95 = load ptr, ptr %cs, align 8, !dbg !157
  %v.i6496 = ptrtoint ptr %cs95 to i64, !dbg !157
  %s.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !157
  %field98 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 1, !dbg !157
  %conflict_providers = load i64, ptr %field98, align 8, !dbg !157
  %providers99 = load ptr, ptr %providers, align 8, !dbg !157
  %v.i64100 = ptrtoint ptr %providers99 to i64, !dbg !157
  %call101 = call i64 @List.push(i64 %conflict_providers, i64 %v.i64100), !dbg !157
  %cs102 = load ptr, ptr %cs, align 8, !dbg !157
  %v.i64103 = ptrtoint ptr %cs102 to i64, !dbg !157
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !157
  %field105 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 2, !dbg !157
  %conflict_paths = load i64, ptr %field105, align 8, !dbg !157
  %call106 = call i64 @List.push(i64 %conflict_paths, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !157
  br label %merge88, !dbg !157

else87:                                           ; preds = %while.end38
  br label %merge88, !dbg !157

merge88:                                          ; preds = %else87, %then86
  %ifval107 = phi i64 [ %call106, %then86 ], [ 0, %else87 ], !dbg !157
  br label %merge35, !dbg !157
}

declare ptr @__vela_i64_to_string(i64)

define ptr @resolve_capability(ptr %0, ptr %1, ptr %2) !dbg !164 {
entry:
  %conflict_cap = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %conflict_cap, align 8, !dbg !147
  %providers_csv = alloca ptr, align 8, !dbg !147
  store ptr %1, ptr %providers_csv, align 8, !dbg !147
  %choice = alloca ptr, align 8, !dbg !147
  store ptr %2, ptr %choice, align 8, !dbg !147
  %choice1 = load ptr, ptr %choice, align 8, !dbg !147
  %v.i64 = ptrtoint ptr %choice1 to i64, !dbg !147
  %call = call i64 @len(i64 %v.i64), !dbg !147
  %eq = icmp eq i64 %call, 0, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %providers_csv2 = load ptr, ptr %providers_csv, align 8, !dbg !168
  %v.i643 = ptrtoint ptr %providers_csv2 to i64, !dbg !168
  %choice4 = load ptr, ptr %choice, align 8, !dbg !168
  %v.i645 = ptrtoint ptr %choice4 to i64, !dbg !168
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !168
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !168
  %call7 = call i1 @starts_at(ptr %a.ptr, ptr %a.ptr6, i64 0), !dbg !168
  %p.i64 = zext i1 %call7 to i64, !dbg !168
  %cond8 = trunc i64 %p.i64 to i1, !dbg !168
  br i1 %cond8, label %then9, label %else10, !dbg !168

then9:                                            ; preds = %merge
  %choice12 = load ptr, ptr %choice, align 8, !dbg !168
  %v.i6413 = ptrtoint ptr %choice12 to i64, !dbg !168
  %call14 = call i64 @len(i64 %v.i6413), !dbg !168
  %providers_csv15 = load ptr, ptr %providers_csv, align 8, !dbg !168
  %v.i6416 = ptrtoint ptr %providers_csv15 to i64, !dbg !168
  %call17 = call i64 @len(i64 %v.i6416), !dbg !168
  %eq18 = icmp eq i64 %call14, %call17, !dbg !168
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !168
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !168
  br i1 %cond20, label %then21, label %else22, !dbg !168

else10:                                           ; preds = %merge
  br label %merge11, !dbg !169

merge11:                                          ; preds = %else10, %merge34
  %ifval = phi i64 [ 0, %merge34 ], [ 0, %else10 ], !dbg !169
  %choice35 = load ptr, ptr %choice, align 8, !dbg !170
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), ptr %choice35), !dbg !170
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !170
  %search = alloca i64, align 8, !dbg !170
  store i64 %concat.i64, ptr %search, align 8, !dbg !170
    #dbg_declare(ptr %search, !166, !DIExpression(), !171)
  %pos = alloca i64, align 8, !dbg !172
  store i64 0, ptr %pos, align 8, !dbg !172
    #dbg_declare(ptr %pos, !167, !DIExpression(), !173)
  br label %while.cond, !dbg !174

then21:                                           ; preds = %then9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !175

else22:                                           ; preds = %then9
  br label %merge23, !dbg !175

merge23:                                          ; preds = %else22
  %providers_csv24 = load ptr, ptr %providers_csv, align 8, !dbg !175
  %v.i6425 = ptrtoint ptr %providers_csv24 to i64, !dbg !175
  %choice26 = load ptr, ptr %choice, align 8, !dbg !175
  %v.i6427 = ptrtoint ptr %choice26 to i64, !dbg !175
  %call28 = call i64 @len(i64 %v.i6427), !dbg !175
  %chr = call i64 @byte_at(i64 %v.i6425, i64 %call28), !dbg !175
  %eq29 = icmp eq i64 %chr, 44, !dbg !175
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !175
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !175
  br i1 %cond31, label %then32, label %else33, !dbg !175

then32:                                           ; preds = %merge23
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !169

else33:                                           ; preds = %merge23
  br label %merge34, !dbg !169

merge34:                                          ; preds = %else33
  br label %merge11, !dbg !169

while.cond:                                       ; preds = %merge51, %merge11
  %pos36 = load i64, ptr %pos, align 8, !dbg !174
  %providers_csv37 = load ptr, ptr %providers_csv, align 8, !dbg !174
  %v.i6438 = ptrtoint ptr %providers_csv37 to i64, !dbg !174
  %call39 = call i64 @len(i64 %v.i6438), !dbg !174
  %lt = icmp slt i64 %pos36, %call39, !dbg !174
  %lt.i64 = zext i1 %lt to i64, !dbg !174
  %cond40 = trunc i64 %lt.i64 to i1, !dbg !174
  br i1 %cond40, label %while.body, label %while.end, !dbg !174

while.body:                                       ; preds = %while.cond
  %providers_csv41 = load ptr, ptr %providers_csv, align 8, !dbg !174
  %v.i6442 = ptrtoint ptr %providers_csv41 to i64, !dbg !174
  %pos43 = load i64, ptr %pos, align 8, !dbg !174
  %a.ptr44 = inttoptr i64 %v.i6442 to ptr, !dbg !174
  %a.ptr45 = inttoptr i64 %concat.i64 to ptr, !dbg !174
  %call46 = call i1 @starts_at(ptr %a.ptr44, ptr %a.ptr45, i64 %pos43), !dbg !174
  %p.i6447 = zext i1 %call46 to i64, !dbg !174
  %cond48 = trunc i64 %p.i6447 to i1, !dbg !174
  br i1 %cond48, label %then49, label %else50, !dbg !174

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !176

then49:                                           ; preds = %while.body
  %pos52 = load i64, ptr %pos, align 8, !dbg !174
  %call53 = call i64 @len(i64 %concat.i64), !dbg !174
  %add = add i64 %pos52, %call53, !dbg !174
  %providers_csv54 = load ptr, ptr %providers_csv, align 8, !dbg !174
  %v.i6455 = ptrtoint ptr %providers_csv54 to i64, !dbg !174
  %call56 = call i64 @len(i64 %v.i6455), !dbg !174
  %eq57 = icmp eq i64 %add, %call56, !dbg !174
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !174
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !174
  br i1 %cond59, label %then60, label %else61, !dbg !174

else50:                                           ; preds = %while.body
  br label %merge51, !dbg !177

merge51:                                          ; preds = %else50, %merge74
  %ifval75 = phi i64 [ 0, %merge74 ], [ 0, %else50 ], !dbg !177
  %pos76 = load i64, ptr %pos, align 8, !dbg !178
  %add77 = add i64 %pos76, 1, !dbg !178
  store i64 %add77, ptr %pos, align 8, !dbg !178
  br label %while.cond, !dbg !178

then60:                                           ; preds = %then49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !179

else61:                                           ; preds = %then49
  br label %merge62, !dbg !179

merge62:                                          ; preds = %else61
  %providers_csv63 = load ptr, ptr %providers_csv, align 8, !dbg !179
  %v.i6464 = ptrtoint ptr %providers_csv63 to i64, !dbg !179
  %pos65 = load i64, ptr %pos, align 8, !dbg !179
  %call66 = call i64 @len(i64 %concat.i64), !dbg !179
  %add67 = add i64 %pos65, %call66, !dbg !179
  %chr68 = call i64 @byte_at(i64 %v.i6464, i64 %add67), !dbg !179
  %eq69 = icmp eq i64 %chr68, 44, !dbg !179
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !179
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !179
  br i1 %cond71, label %then72, label %else73, !dbg !179

then72:                                           ; preds = %merge62
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !177

else73:                                           ; preds = %merge62
  br label %merge74, !dbg !177

merge74:                                          ; preds = %else73
  br label %merge51, !dbg !177
}

define ptr @validate_variant_selection(ptr %0) !dbg !180 {
entry:
  %sel = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %sel, align 8, !dbg !176
  %sel1 = load ptr, ptr %sel, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %sel1 to i64, !dbg !176
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !176
  %package_name = load i64, ptr %field, align 8, !dbg !176
  %call = call i64 @len(i64 %package_name), !dbg !176
  %eq = icmp eq i64 %call, 0, !dbg !176
  %eq.i64 = zext i1 %eq to i64, !dbg !176
  %cond = trunc i64 %eq.i64 to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !181

else:                                             ; preds = %entry
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %sel2 = load ptr, ptr %sel, align 8, !dbg !181
  %v.i643 = ptrtoint ptr %sel2 to i64, !dbg !181
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !181
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !181
  %version = load i64, ptr %field5, align 8, !dbg !181
  %call6 = call i64 @len(i64 %version), !dbg !181
  %eq7 = icmp eq i64 %call6, 0, !dbg !181
  %eq.i648 = zext i1 %eq7 to i64, !dbg !181
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !181
  br i1 %cond9, label %then10, label %else11, !dbg !181

then10:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !182

else11:                                           ; preds = %merge
  br label %merge12, !dbg !182

merge12:                                          ; preds = %else11
  %sel13 = load ptr, ptr %sel, align 8, !dbg !182
  %v.i6414 = ptrtoint ptr %sel13 to i64, !dbg !182
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !182
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !182
  %target = load i64, ptr %field16, align 8, !dbg !182
  %call17 = call i64 @len(i64 %target), !dbg !182
  %eq18 = icmp eq i64 %call17, 0, !dbg !182
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !182
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !182
  br i1 %cond20, label %then21, label %else22, !dbg !182

then21:                                           ; preds = %merge12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), !dbg !183

else22:                                           ; preds = %merge12
  br label %merge23, !dbg !183

merge23:                                          ; preds = %else22
  %sel24 = load ptr, ptr %sel, align 8, !dbg !183
  %v.i6425 = ptrtoint ptr %sel24 to i64, !dbg !183
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !183
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !183
  %selected_variant = load i64, ptr %field27, align 8, !dbg !183
  %lt = icmp slt i64 %selected_variant, -1, !dbg !183
  %lt.i64 = zext i1 %lt to i64, !dbg !183
  %cond28 = trunc i64 %lt.i64 to i1, !dbg !183
  br i1 %cond28, label %then29, label %else30, !dbg !183

then29:                                           ; preds = %merge23
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !184

else30:                                           ; preds = %merge23
  br label %merge31, !dbg !184

merge31:                                          ; preds = %else30
  %sel32 = load ptr, ptr %sel, align 8, !dbg !184
  %v.i6433 = ptrtoint ptr %sel32 to i64, !dbg !184
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !184
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !184
  %match_quality = load i64, ptr %field35, align 8, !dbg !184
  %lt36 = icmp slt i64 %match_quality, -1, !dbg !184
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !184
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !184
  br i1 %cond38, label %then39, label %else40, !dbg !184

then39:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !185

else40:                                           ; preds = %merge31
  br label %merge41, !dbg !185

merge41:                                          ; preds = %else40
  %sel42 = load ptr, ptr %sel, align 8, !dbg !185
  %v.i6443 = ptrtoint ptr %sel42 to i64, !dbg !185
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !185
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 4, !dbg !185
  %match_quality46 = load i64, ptr %field45, align 8, !dbg !185
  %gt = icmp sgt i64 %match_quality46, 2, !dbg !185
  %gt.i64 = zext i1 %gt to i64, !dbg !185
  %cond47 = trunc i64 %gt.i64 to i1, !dbg !185
  br i1 %cond47, label %then48, label %else49, !dbg !185

then48:                                           ; preds = %merge41
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !186

else49:                                           ; preds = %merge41
  br label %merge50, !dbg !186

merge50:                                          ; preds = %else49
  %sel51 = load ptr, ptr %sel, align 8, !dbg !186
  %v.i6452 = ptrtoint ptr %sel51 to i64, !dbg !186
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !186
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 3, !dbg !186
  %selected_variant55 = load i64, ptr %field54, align 8, !dbg !186
  %eq56 = icmp eq i64 %selected_variant55, -1, !dbg !186
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !186
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !186
  br i1 %cond58, label %then59, label %else60, !dbg !186

then59:                                           ; preds = %merge50
  %sel62 = load ptr, ptr %sel, align 8, !dbg !186
  %v.i6463 = ptrtoint ptr %sel62 to i64, !dbg !186
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !186
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 4, !dbg !186
  %match_quality66 = load i64, ptr %field65, align 8, !dbg !186
  %ge = icmp sge i64 %match_quality66, 0, !dbg !186
  %ge.i64 = zext i1 %ge to i64, !dbg !186
  %cond67 = trunc i64 %ge.i64 to i1, !dbg !186
  br i1 %cond67, label %then68, label %else69, !dbg !186

else60:                                           ; preds = %merge50
  br label %merge61, !dbg !187

merge61:                                          ; preds = %else60, %merge70
  %ifval = phi i64 [ 0, %merge70 ], [ 0, %else60 ], !dbg !187
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !188

then68:                                           ; preds = %then59
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !187

else69:                                           ; preds = %then59
  br label %merge70, !dbg !187

merge70:                                          ; preds = %else69
  br label %merge61, !dbg !187
}

define ptr @format_conflict_report(ptr %0) !dbg !189 {
entry:
  %cs = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %cs, align 8, !dbg !188
  %cs1 = load ptr, ptr %cs, align 8, !dbg !188
  %v.i64 = ptrtoint ptr %cs1 to i64, !dbg !188
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !188
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !188
  %conflict_names = load i64, ptr %field, align 8, !dbg !188
  %call = call i64 @List.len(i64 %conflict_names), !dbg !188
  %eq = icmp eq i64 %call, 0, !dbg !188
  %eq.i64 = zext i1 %eq to i64, !dbg !188
  %cond = trunc i64 %eq.i64 to i1, !dbg !188
  br i1 %cond, label %then, label %else, !dbg !188

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !195

else:                                             ; preds = %entry
  br label %merge, !dbg !195

merge:                                            ; preds = %else
  %out = alloca ptr, align 8, !dbg !196
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !196
    #dbg_declare(ptr %out, !191, !DIExpression(), !197)
  %i = alloca i64, align 8, !dbg !198
  store i64 0, ptr %i, align 8, !dbg !198
    #dbg_declare(ptr %i, !192, !DIExpression(), !199)
  br label %while.cond, !dbg !200

while.cond:                                       ; preds = %while.body, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !200
  %cs3 = load ptr, ptr %cs, align 8, !dbg !200
  %v.i644 = ptrtoint ptr %cs3 to i64, !dbg !200
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !200
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !200
  %conflict_names7 = load i64, ptr %field6, align 8, !dbg !200
  %call8 = call i64 @List.len(i64 %conflict_names7), !dbg !200
  %lt = icmp slt i64 %i2, %call8, !dbg !200
  %lt.i64 = zext i1 %lt to i64, !dbg !200
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !200
  br i1 %cond9, label %while.body, label %while.end, !dbg !200

while.body:                                       ; preds = %while.cond
  %cs10 = load ptr, ptr %cs, align 8, !dbg !201
  %v.i6411 = ptrtoint ptr %cs10 to i64, !dbg !201
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !201
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !201
  %conflict_names14 = load i64, ptr %field13, align 8, !dbg !201
  %i15 = load i64, ptr %i, align 8, !dbg !201
  %idx = call i64 @List.__index(i64 %conflict_names14, i64 %i15), !dbg !201
  %name = alloca i64, align 8, !dbg !201
  store i64 %idx, ptr %name, align 8, !dbg !201
    #dbg_declare(ptr %name, !193, !DIExpression(), !202)
  %cs16 = load ptr, ptr %cs, align 8, !dbg !203
  %v.i6417 = ptrtoint ptr %cs16 to i64, !dbg !203
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !203
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !203
  %conflict_providers = load i64, ptr %field19, align 8, !dbg !203
  %i20 = load i64, ptr %i, align 8, !dbg !203
  %idx21 = call i64 @List.__index(i64 %conflict_providers, i64 %i20), !dbg !203
  %prov = alloca i64, align 8, !dbg !203
  store i64 %idx21, ptr %prov, align 8, !dbg !203
    #dbg_declare(ptr %prov, !194, !DIExpression(), !204)
  %out22 = load ptr, ptr %out, align 8, !dbg !205
  %concat = call ptr @__vela_string_concat(ptr %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !205
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !205
  %istr = call ptr @__vela_i64_to_string(i64 %idx), !dbg !205
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !205
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !205
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !205
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !205
  %istr27 = call ptr @__vela_i64_to_string(i64 %idx21), !dbg !205
  %istr.i6428 = ptrtoint ptr %istr27 to i64, !dbg !205
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 %istr.i6428), !dbg !205
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !205
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !205
  store i64 %concat.i6432, ptr %out, align 8, !dbg !205
  %i33 = load i64, ptr %i, align 8, !dbg !206
  %add = add i64 %i33, 1, !dbg !206
  store i64 %add, ptr %i, align 8, !dbg !206
  br label %while.cond, !dbg !206

while.end:                                        ; preds = %while.cond
  %out34 = load ptr, ptr %out, align 8, !dbg !207
  %v.i6435 = ptrtoint ptr %out34 to i64, !dbg !207
  %ret.ptr = inttoptr i64 %v.i6435 to ptr, !dbg !207
  ret ptr %ret.ptr, !dbg !207
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/variant.vl", directory: ".")
!2 = distinct !DISubprogram(name: "starts_at", linkageName: "starts_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 8, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 7, column: 39, scope: !2)
!9 = !DILocation(line: 8, column: 5, scope: !2)
!10 = !DILocation(line: 8, scope: !2)
!11 = !DILocation(line: 9, column: 5, scope: !2)
!12 = !DILocation(line: 13, column: 5, scope: !2)
!13 = !DILocation(line: 10, column: 38, scope: !2)
!14 = !DILocation(line: 11, column: 11, scope: !2)
!15 = distinct !DISubprogram(name: "new_package_variants", linkageName: "new_package_variants", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 62, column: 5, scope: !15)
!17 = distinct !DISubprogram(name: "create_variant_result", linkageName: "create_variant_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 75, column: 5, scope: !17)
!19 = distinct !DISubprogram(name: "new_capability_set", linkageName: "new_capability_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 90, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "new_conflict_set", linkageName: "new_conflict_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 98, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "new_variant_selection", linkageName: "new_variant_selection", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 106, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "is_valid_os", linkageName: "is_valid_os", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 117, column: 24, scope: !25)
!27 = !DILocation(line: 118, column: 24, scope: !25)
!28 = !DILocation(line: 119, column: 26, scope: !25)
!29 = !DILocation(line: 120, column: 23, scope: !25)
!30 = !DILocation(line: 121, column: 5, scope: !25)
!31 = distinct !DISubprogram(name: "is_valid_arch", linkageName: "is_valid_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 125, column: 27, scope: !31)
!33 = !DILocation(line: 126, column: 28, scope: !31)
!34 = !DILocation(line: 127, column: 28, scope: !31)
!35 = !DILocation(line: 128, column: 24, scope: !31)
!36 = !DILocation(line: 129, column: 27, scope: !31)
!37 = !DILocation(line: 130, column: 5, scope: !31)
!38 = distinct !DISubprogram(name: "is_libc_compatible", linkageName: "is_libc_compatible", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 134, column: 32, scope: !38)
!40 = !DILocation(line: 135, column: 30, scope: !38)
!41 = !DILocation(line: 136, column: 31, scope: !38)
!42 = !DILocation(line: 138, column: 34, scope: !38)
!43 = !DILocation(line: 140, column: 29, scope: !38)
!44 = !DILocation(line: 141, column: 30, scope: !38)
!45 = !DILocation(line: 142, column: 5, scope: !38)
!46 = distinct !DISubprogram(name: "format_variant_target", linkageName: "format_variant_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 146, column: 26, scope: !46)
!48 = !DILocation(line: 147, column: 5, scope: !46)
!49 = distinct !DISubprogram(name: "parse_variant_target", linkageName: "parse_variant_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52, !53, !54, !55, !56}
!51 = !DILocalVariable(name: "parts", scope: !49, file: !1, line: 151, type: !7)
!52 = !DILocalVariable(name: "os", scope: !49, file: !1, line: 152, type: !7)
!53 = !DILocalVariable(name: "arch_start", scope: !49, file: !1, line: 157, type: !7)
!54 = !DILocalVariable(name: "arch", scope: !49, file: !1, line: 160, type: !7)
!55 = !DILocalVariable(name: "libc", scope: !49, file: !1, line: 167, type: !7)
!56 = !DILocalVariable(name: "libc_start", scope: !49, file: !1, line: 169, type: !7)
!57 = !DILocation(line: 151, column: 5, scope: !49)
!58 = !DILocation(line: 151, scope: !49)
!59 = !DILocation(line: 152, column: 5, scope: !49)
!60 = !DILocation(line: 152, scope: !49)
!61 = !DILocation(line: 153, column: 44, scope: !49)
!62 = !DILocation(line: 154, column: 58, scope: !49)
!63 = !DILocation(line: 155, column: 60, scope: !49)
!64 = !DILocation(line: 156, column: 57, scope: !49)
!65 = !DILocation(line: 157, column: 5, scope: !49)
!66 = !DILocation(line: 157, scope: !49)
!67 = !DILocation(line: 158, column: 34, scope: !49)
!68 = !DILocation(line: 160, column: 5, scope: !49)
!69 = !DILocation(line: 160, scope: !49)
!70 = !DILocation(line: 161, column: 55, scope: !49)
!71 = !DILocation(line: 162, column: 72, scope: !49)
!72 = !DILocation(line: 163, column: 72, scope: !49)
!73 = !DILocation(line: 164, column: 68, scope: !49)
!74 = !DILocation(line: 165, column: 71, scope: !49)
!75 = !DILocation(line: 167, column: 5, scope: !49)
!76 = !DILocation(line: 167, scope: !49)
!77 = !DILocation(line: 169, column: 9, scope: !49)
!78 = !DILocation(line: 169, scope: !49)
!79 = !DILocation(line: 173, column: 77, scope: !49)
!80 = !DILocation(line: 177, column: 5, scope: !49)
!81 = !DILocation(line: 171, column: 62, scope: !49)
!82 = !DILocation(line: 172, column: 77, scope: !49)
!83 = distinct !DISubprogram(name: "get_source_fallback", linkageName: "get_source_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85}
!85 = !DILocalVariable(name: "i", scope: !83, file: !1, line: 181, type: !7)
!86 = !DILocation(line: 181, column: 5, scope: !83)
!87 = !DILocation(line: 181, scope: !83)
!88 = !DILocation(line: 182, column: 5, scope: !83)
!89 = !DILocation(line: 186, column: 5, scope: !83)
!90 = !DILocation(line: 183, column: 38, scope: !83)
!91 = !DILocation(line: 184, column: 11, scope: !83)
!92 = distinct !DISubprogram(name: "select_variant", linkageName: "select_variant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96, !97}
!94 = !DILocalVariable(name: "tgt", scope: !92, file: !1, line: 190, type: !7)
!95 = !DILocalVariable(name: "sel", scope: !92, file: !1, line: 191, type: !7)
!96 = !DILocalVariable(name: "i", scope: !92, file: !1, line: 194, type: !7)
!97 = !DILocalVariable(name: "src", scope: !92, file: !1, line: 228, type: !7)
!98 = !DILocation(line: 190, column: 5, scope: !92)
!99 = !DILocation(line: 190, scope: !92)
!100 = !DILocation(line: 191, column: 5, scope: !92)
!101 = !DILocation(line: 191, scope: !92)
!102 = !DILocation(line: 192, column: 30, scope: !92)
!103 = !DILocation(line: 194, column: 5, scope: !92)
!104 = !DILocation(line: 194, scope: !92)
!105 = !DILocation(line: 195, column: 5, scope: !92)
!106 = !DILocation(line: 211, column: 7, scope: !92)
!107 = !DILocation(line: 212, column: 5, scope: !92)
!108 = !DILocation(line: 203, column: 25, scope: !92)
!109 = !DILocation(line: 208, column: 11, scope: !92)
!110 = !DILocation(line: 200, column: 46, scope: !92)
!111 = !DILocation(line: 201, column: 43, scope: !92)
!112 = !DILocation(line: 202, column: 43, scope: !92)
!113 = !DILocation(line: 228, column: 5, scope: !92)
!114 = !DILocation(line: 228, scope: !92)
!115 = !DILocation(line: 220, column: 25, scope: !92)
!116 = !DILocation(line: 225, column: 11, scope: !92)
!117 = !DILocation(line: 217, column: 46, scope: !92)
!118 = !DILocation(line: 218, column: 43, scope: !92)
!119 = !DILocation(line: 219, column: 43, scope: !92)
!120 = !DILocation(line: 230, column: 30, scope: !92)
!121 = !DILocation(line: 231, column: 27, scope: !92)
!122 = !DILocation(line: 232, column: 27, scope: !92)
!123 = !DILocation(line: 234, column: 5, scope: !92)
!124 = distinct !DISubprogram(name: "detect_capability_conflicts", linkageName: "detect_capability_conflicts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127, !128, !129, !130, !131, !132, !133, !134}
!126 = !DILocalVariable(name: "cs", scope: !124, file: !1, line: 238, type: !7)
!127 = !DILocalVariable(name: "i", scope: !124, file: !1, line: 239, type: !7)
!128 = !DILocalVariable(name: "cap_name", scope: !124, file: !1, line: 241, type: !7)
!129 = !DILocalVariable(name: "already", scope: !124, file: !1, line: 242, type: !7)
!130 = !DILocalVariable(name: "k", scope: !124, file: !1, line: 243, type: !7)
!131 = !DILocalVariable(name: "providers", scope: !124, file: !1, line: 249, type: !7)
!132 = !DILocalVariable(name: "count", scope: !124, file: !1, line: 250, type: !7)
!133 = !DILocalVariable(name: "j", scope: !124, file: !1, line: 251, type: !7)
!134 = !DILocalVariable(name: "pname", scope: !124, file: !1, line: 254, type: !7)
!135 = !DILocation(line: 238, column: 5, scope: !124)
!136 = !DILocation(line: 238, scope: !124)
!137 = !DILocation(line: 239, column: 5, scope: !124)
!138 = !DILocation(line: 239, scope: !124)
!139 = !DILocation(line: 240, column: 5, scope: !124)
!140 = !DILocation(line: 241, column: 9, scope: !124)
!141 = !DILocation(line: 241, scope: !124)
!142 = !DILocation(line: 242, column: 9, scope: !124)
!143 = !DILocation(line: 242, scope: !124)
!144 = !DILocation(line: 243, column: 9, scope: !124)
!145 = !DILocation(line: 243, scope: !124)
!146 = !DILocation(line: 244, column: 9, scope: !124)
!147 = !DILocation(line: 272, column: 5, scope: !124)
!148 = !DILocation(line: 246, column: 15, scope: !124)
!149 = !DILocation(line: 245, column: 59, scope: !124)
!150 = !DILocation(line: 249, column: 13, scope: !124)
!151 = !DILocation(line: 249, scope: !124)
!152 = !DILocation(line: 250, column: 13, scope: !124)
!153 = !DILocation(line: 250, scope: !124)
!154 = !DILocation(line: 251, column: 13, scope: !124)
!155 = !DILocation(line: 251, scope: !124)
!156 = !DILocation(line: 252, column: 13, scope: !124)
!157 = !DILocation(line: 262, column: 19, scope: !124)
!158 = !DILocation(line: 270, column: 11, scope: !124)
!159 = !DILocation(line: 254, column: 21, scope: !124)
!160 = !DILocation(line: 254, scope: !124)
!161 = !DILocation(line: 260, column: 27, scope: !124)
!162 = !DILocation(line: 256, column: 35, scope: !124)
!163 = !DILocation(line: 258, column: 35, scope: !124)
!164 = distinct !DISubprogram(name: "resolve_capability", linkageName: "resolve_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167}
!166 = !DILocalVariable(name: "search", scope: !164, file: !1, line: 281, type: !7)
!167 = !DILocalVariable(name: "pos", scope: !164, file: !1, line: 282, type: !7)
!168 = !DILocation(line: 276, column: 28, scope: !164)
!169 = !DILocation(line: 279, column: 48, scope: !164)
!170 = !DILocation(line: 281, column: 5, scope: !164)
!171 = !DILocation(line: 281, scope: !164)
!172 = !DILocation(line: 282, column: 5, scope: !164)
!173 = !DILocation(line: 282, scope: !164)
!174 = !DILocation(line: 283, column: 5, scope: !164)
!175 = !DILocation(line: 278, column: 50, scope: !164)
!176 = !DILocation(line: 290, column: 5, scope: !164)
!177 = !DILocation(line: 286, column: 58, scope: !164)
!178 = !DILocation(line: 288, column: 13, scope: !164)
!179 = !DILocation(line: 285, column: 60, scope: !164)
!180 = distinct !DISubprogram(name: "validate_variant_selection", linkageName: "validate_variant_selection", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!181 = !DILocation(line: 294, column: 38, scope: !180)
!182 = !DILocation(line: 295, column: 33, scope: !180)
!183 = !DILocation(line: 296, column: 32, scope: !180)
!184 = !DILocation(line: 297, column: 36, scope: !180)
!185 = !DILocation(line: 298, column: 33, scope: !180)
!186 = !DILocation(line: 299, column: 32, scope: !180)
!187 = !DILocation(line: 301, column: 37, scope: !180)
!188 = !DILocation(line: 303, column: 5, scope: !180)
!189 = distinct !DISubprogram(name: "format_conflict_report", linkageName: "format_conflict_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194}
!191 = !DILocalVariable(name: "out", scope: !189, file: !1, line: 308, type: !7)
!192 = !DILocalVariable(name: "i", scope: !189, file: !1, line: 309, type: !7)
!193 = !DILocalVariable(name: "name", scope: !189, file: !1, line: 311, type: !7)
!194 = !DILocalVariable(name: "prov", scope: !189, file: !1, line: 312, type: !7)
!195 = !DILocation(line: 307, column: 39, scope: !189)
!196 = !DILocation(line: 308, column: 5, scope: !189)
!197 = !DILocation(line: 308, scope: !189)
!198 = !DILocation(line: 309, column: 5, scope: !189)
!199 = !DILocation(line: 309, scope: !189)
!200 = !DILocation(line: 310, column: 5, scope: !189)
!201 = !DILocation(line: 311, column: 9, scope: !189)
!202 = !DILocation(line: 311, scope: !189)
!203 = !DILocation(line: 312, column: 9, scope: !189)
!204 = !DILocation(line: 312, scope: !189)
!205 = !DILocation(line: 313, column: 13, scope: !189)
!206 = !DILocation(line: 314, column: 11, scope: !189)
!207 = !DILocation(line: 316, column: 5, scope: !189)
