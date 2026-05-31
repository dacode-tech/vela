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

declare i64 @println(i64)

define internal i64 @starts_at(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 8
  %prefix = alloca i64, align 8
  store i64 %1, ptr %prefix, align 8
  %pos = alloca i64, align 8
  store i64 %2, ptr %pos, align 8
  %pos1 = load i64, ptr %pos, align 8, !tbaa !8
  %prefix2 = load i64, ptr %prefix, align 8, !tbaa !8
  %call = call i64 @len(i64 %prefix2)
  %add = add i64 %pos1, %call
  %s3 = load i64, ptr %s, align 8, !tbaa !8
  %call4 = call i64 @len(i64 %s3)
  %gt = icmp sgt i64 %add, %call4
  %gt.i64 = zext i1 %gt to i64
  %cond = trunc i64 %gt.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13, !tbaa !8
    #dbg_declare(ptr %i, !6, !DIExpression(), !14)
  br label %while.cond, !dbg !15

while.cond:                                       ; preds = %merge19, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !15, !tbaa !8
  %prefix6 = load i64, ptr %prefix, align 8, !dbg !15, !tbaa !8
  %call7 = call i64 @len(i64 %prefix6), !dbg !15
  %lt = icmp slt i64 %i5, %call7, !dbg !15
  %lt.i64 = zext i1 %lt to i64, !dbg !15
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !15
  br i1 %cond8, label %while.body, label %while.end, !dbg !15

while.body:                                       ; preds = %while.cond
  %s9 = load i64, ptr %s, align 8, !dbg !15, !tbaa !8
  %pos10 = load i64, ptr %pos, align 8, !dbg !15, !tbaa !8
  %i11 = load i64, ptr %i, align 8, !dbg !15, !tbaa !8
  %add12 = add i64 %pos10, %i11, !dbg !15
  %chr = call i64 @byte_at(i64 %s9, i64 %add12), !dbg !15
  %prefix13 = load i64, ptr %prefix, align 8, !dbg !15, !tbaa !8
  %i14 = load i64, ptr %i, align 8, !dbg !15, !tbaa !8
  %chr15 = call i64 @byte_at(i64 %prefix13, i64 %i14), !dbg !15
  %ne = icmp ne i64 %chr, %chr15, !dbg !15
  %ne.i64 = zext i1 %ne to i64, !dbg !15
  %cond16 = trunc i64 %ne.i64 to i1, !dbg !15
  br i1 %cond16, label %then17, label %else18, !dbg !15

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !16

then17:                                           ; preds = %while.body
  ret i64 0, !dbg !17

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !17

merge19:                                          ; preds = %else18
  %i20 = load i64, ptr %i, align 8, !dbg !18, !tbaa !8
  %add21 = add i64 %i20, 1, !dbg !18
  store i64 %add21, ptr %i, align 8, !dbg !18, !tbaa !8
  br label %while.cond, !dbg !18
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @PackageVariants.__field_get_package_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %package_name, !dbg !16
}

define i64 @PackageVariants.__field_set_package_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @PackageVariants.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  %version = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %version, !dbg !16
}

define i64 @PackageVariants.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @PackageVariants.__field_get_v_os(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  %v_os = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %v_os, !dbg !16
}

define i64 @PackageVariants.__field_set_v_os(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @PackageVariants.__field_get_v_arch(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !16
  %v_arch = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %v_arch, !dbg !16
}

define i64 @PackageVariants.__field_set_v_arch(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @PackageVariants.__field_get_v_libc(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !16
  %v_libc = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %v_libc, !dbg !16
}

define i64 @PackageVariants.__field_set_v_libc(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @PackageVariants.__field_get_v_hash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !16
  %v_hash = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %v_hash, !dbg !16
}

define i64 @PackageVariants.__field_set_v_hash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @PackageVariants.__field_get_v_url(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !16
  %v_url = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %v_url, !dbg !16
}

define i64 @PackageVariants.__field_set_v_url(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @PackageVariants.__field_get_v_is_source(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !16
  %v_is_source = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %v_is_source, !dbg !16
}

define i64 @PackageVariants.__field_set_v_is_source(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantSelection.__field_get_package_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %package_name, !dbg !16
}

define i64 @VariantSelection.__field_set_package_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantSelection.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  %version = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %version, !dbg !16
}

define i64 @VariantSelection.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantSelection.__field_get_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  %target = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %target, !dbg !16
}

define i64 @VariantSelection.__field_set_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantSelection.__field_get_selected_variant(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !16
  %selected_variant = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %selected_variant, !dbg !16
}

define i64 @VariantSelection.__field_set_selected_variant(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantSelection.__field_get_match_quality(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !16
  %match_quality = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %match_quality, !dbg !16
}

define i64 @VariantSelection.__field_set_match_quality(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantSelection.__field_get_artifact_hash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !16
  %artifact_hash = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %artifact_hash, !dbg !16
}

define i64 @VariantSelection.__field_set_artifact_hash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @CapabilitySet.__field_get_cap_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %cap_names = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %cap_names, !dbg !16
}

define i64 @CapabilitySet.__field_set_cap_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @CapabilitySet.__field_get_cap_providers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  %cap_providers = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %cap_providers, !dbg !16
}

define i64 @CapabilitySet.__field_set_cap_providers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @CapabilitySet.__field_get_cap_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  %cap_versions = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %cap_versions, !dbg !16
}

define i64 @CapabilitySet.__field_set_cap_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @ConflictSet.__field_get_conflict_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %conflict_names = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %conflict_names, !dbg !16
}

define i64 @ConflictSet.__field_set_conflict_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @ConflictSet.__field_get_conflict_providers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  %conflict_providers = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %conflict_providers, !dbg !16
}

define i64 @ConflictSet.__field_set_conflict_providers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @ConflictSet.__field_get_conflict_paths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  %conflict_paths = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %conflict_paths, !dbg !16
}

define i64 @ConflictSet.__field_set_conflict_paths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_sel_packages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %sel_packages = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %sel_packages, !dbg !16
}

define i64 @VariantResult.__field_set_sel_packages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_sel_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  %sel_versions = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %sel_versions, !dbg !16
}

define i64 @VariantResult.__field_set_sel_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_sel_targets(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  %sel_targets = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %sel_targets, !dbg !16
}

define i64 @VariantResult.__field_set_sel_targets(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_sel_indices(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !16
  %sel_indices = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %sel_indices, !dbg !16
}

define i64 @VariantResult.__field_set_sel_indices(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_sel_qualities(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !16
  %sel_qualities = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %sel_qualities, !dbg !16
}

define i64 @VariantResult.__field_set_sel_qualities(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_sel_hashes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !16
  %sel_hashes = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %sel_hashes, !dbg !16
}

define i64 @VariantResult.__field_set_sel_hashes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_conflicts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !16
  %conflicts = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %conflicts, !dbg !16
}

define i64 @VariantResult.__field_set_conflicts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !16
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %warnings, !dbg !16
}

define i64 @VariantResult.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !16
  %errors = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %errors, !dbg !16
}

define i64 @VariantResult.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @VariantResult.__field_get_success(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !16
  %success = load i64, ptr %f.ptr, align 8, !dbg !16
  ret i64 %success, !dbg !16
}

define i64 @VariantResult.__field_set_success(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !16
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !16
  store i64 %1, ptr %f.ptr, align 8, !dbg !16
  ret i64 0, !dbg !16
}

define i64 @new_package_variants(i64 %0, i64 %1) !dbg !19 {
entry:
  %name = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %name, align 8, !dbg !16
  %version = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %version, align 8, !dbg !16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %name1 = load i64, ptr %name, align 8, !dbg !20, !tbaa !8
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 %name1, ptr %field, align 8, !dbg !20
  %version2 = load i64, ptr %version, align 8, !dbg !20, !tbaa !8
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 %version2, ptr %field3, align 8, !dbg !20
  %call = call i64 @List.new(), !dbg !20
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !20
  store i64 %call, ptr %field4, align 8, !dbg !20
  %call5 = call i64 @List.new(), !dbg !20
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !20
  store i64 %call5, ptr %field6, align 8, !dbg !20
  %call7 = call i64 @List.new(), !dbg !20
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !20
  store i64 %call7, ptr %field8, align 8, !dbg !20
  %call9 = call i64 @List.new(), !dbg !20
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !20
  store i64 %call9, ptr %field10, align 8, !dbg !20
  %call11 = call i64 @List.new(), !dbg !20
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !20
  store i64 %call11, ptr %field12, align 8, !dbg !20
  %call13 = call i64 @List.new(), !dbg !20
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !20
  store i64 %call13, ptr %field14, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  ret i64 %struct.i64, !dbg !20
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @create_variant_result() !dbg !21 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %call = call i64 @List.new(), !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %call, ptr %field, align 8, !dbg !22
  %call1 = call i64 @List.new(), !dbg !22
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 %call1, ptr %field2, align 8, !dbg !22
  %call3 = call i64 @List.new(), !dbg !22
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 %call3, ptr %field4, align 8, !dbg !22
  %call5 = call i64 @List.new(), !dbg !22
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !22
  store i64 %call5, ptr %field6, align 8, !dbg !22
  %call7 = call i64 @List.new(), !dbg !22
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !22
  store i64 %call7, ptr %field8, align 8, !dbg !22
  %call9 = call i64 @List.new(), !dbg !22
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !22
  store i64 %call9, ptr %field10, align 8, !dbg !22
  %call11 = call i64 @List.new(), !dbg !22
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !22
  store i64 %call11, ptr %field12, align 8, !dbg !22
  %call13 = call i64 @List.new(), !dbg !22
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !22
  store i64 %call13, ptr %field14, align 8, !dbg !22
  %call15 = call i64 @List.new(), !dbg !22
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !22
  store i64 %call15, ptr %field16, align 8, !dbg !22
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !22
  store i64 1, ptr %field17, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  ret i64 %struct.i64, !dbg !22
}

define i64 @new_capability_set() !dbg !23 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %call = call i64 @List.new(), !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %call, ptr %field, align 8, !dbg !24
  %call1 = call i64 @List.new(), !dbg !24
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %call1, ptr %field2, align 8, !dbg !24
  %call3 = call i64 @List.new(), !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 %call3, ptr %field4, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  ret i64 %struct.i64, !dbg !24
}

define i64 @new_conflict_set() !dbg !25 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %call = call i64 @List.new(), !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %call, ptr %field, align 8, !dbg !26
  %call1 = call i64 @List.new(), !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %call1, ptr %field2, align 8, !dbg !26
  %call3 = call i64 @List.new(), !dbg !26
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 %call3, ptr %field4, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  ret i64 %struct.i64, !dbg !26
}

define i64 @new_variant_selection(i64 %0, i64 %1, i64 %2) !dbg !27 {
entry:
  %name = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %name, align 8, !dbg !26
  %version = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %version, align 8, !dbg !26
  %target = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %target, align 8, !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %name1 = load i64, ptr %name, align 8, !dbg !28, !tbaa !8
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 %name1, ptr %field, align 8, !dbg !28
  %version2 = load i64, ptr %version, align 8, !dbg !28, !tbaa !8
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 %version2, ptr %field3, align 8, !dbg !28
  %target4 = load i64, ptr %target, align 8, !dbg !28, !tbaa !8
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 %target4, ptr %field5, align 8, !dbg !28
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 -1, ptr %field6, align 8, !dbg !28
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !28
  store i64 -1, ptr %field7, align 8, !dbg !28
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !28
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  ret i64 %struct.i64, !dbg !28
}

define i64 @is_valid_os(i64 %0) !dbg !29 {
entry:
  %os = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %os, align 8, !dbg !28
  %os1 = load i64, ptr %os, align 8, !dbg !28, !tbaa !8
  %streq = call i64 @str_eq(i64 %os1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !28
  %cond = trunc i64 %streq to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  ret i64 1, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %os2 = load i64, ptr %os, align 8, !dbg !30, !tbaa !8
  %streq3 = call i64 @str_eq(i64 %os2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !30
  %cond4 = trunc i64 %streq3 to i1, !dbg !30
  br i1 %cond4, label %then5, label %else6, !dbg !30

then5:                                            ; preds = %merge
  ret i64 1, !dbg !31

else6:                                            ; preds = %merge
  br label %merge7, !dbg !31

merge7:                                           ; preds = %else6
  %os8 = load i64, ptr %os, align 8, !dbg !31, !tbaa !8
  %streq9 = call i64 @str_eq(i64 %os8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !31
  %cond10 = trunc i64 %streq9 to i1, !dbg !31
  br i1 %cond10, label %then11, label %else12, !dbg !31

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !32

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !32

merge13:                                          ; preds = %else12
  %os14 = load i64, ptr %os, align 8, !dbg !32, !tbaa !8
  %streq15 = call i64 @str_eq(i64 %os14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !32
  %cond16 = trunc i64 %streq15 to i1, !dbg !32
  br i1 %cond16, label %then17, label %else18, !dbg !32

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !33

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !33

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !34
}

declare i64 @str_eq(i64, i64)

define i64 @is_valid_arch(i64 %0) !dbg !35 {
entry:
  %arch = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %arch, align 8, !dbg !34
  %arch1 = load i64, ptr %arch, align 8, !dbg !34, !tbaa !8
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !34
  %cond = trunc i64 %streq to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i64 1, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !36, !tbaa !8
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !36
  %cond4 = trunc i64 %streq3 to i1, !dbg !36
  br i1 %cond4, label %then5, label %else6, !dbg !36

then5:                                            ; preds = %merge
  ret i64 1, !dbg !37

else6:                                            ; preds = %merge
  br label %merge7, !dbg !37

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !37, !tbaa !8
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !37
  %cond10 = trunc i64 %streq9 to i1, !dbg !37
  br i1 %cond10, label %then11, label %else12, !dbg !37

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !38

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !38

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !38, !tbaa !8
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !38
  %cond16 = trunc i64 %streq15 to i1, !dbg !38
  br i1 %cond16, label %then17, label %else18, !dbg !38

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !39

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !39

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !39, !tbaa !8
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !39
  %cond22 = trunc i64 %streq21 to i1, !dbg !39
  br i1 %cond22, label %then23, label %else24, !dbg !39

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !40

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !40

merge25:                                          ; preds = %else24
  ret i64 0, !dbg !41
}

define i64 @is_libc_compatible(i64 %0, i64 %1) !dbg !42 {
entry:
  %required = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %required, align 8, !dbg !41
  %available = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %available, align 8, !dbg !41
  %required1 = load i64, ptr %required, align 8, !dbg !41, !tbaa !8
  %available2 = load i64, ptr %available, align 8, !dbg !41, !tbaa !8
  %streq = call i64 @str_eq(i64 %required1, i64 %available2), !dbg !41
  %cond = trunc i64 %streq to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 1, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %required3 = load i64, ptr %required, align 8, !dbg !43, !tbaa !8
  %call = call i64 @len(i64 %required3), !dbg !43
  %eq = icmp eq i64 %call, 0, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !43
  br i1 %cond4, label %then5, label %else6, !dbg !43

then5:                                            ; preds = %merge
  ret i64 1, !dbg !44

else6:                                            ; preds = %merge
  br label %merge7, !dbg !44

merge7:                                           ; preds = %else6
  %available8 = load i64, ptr %available, align 8, !dbg !44, !tbaa !8
  %call9 = call i64 @len(i64 %available8), !dbg !44
  %eq10 = icmp eq i64 %call9, 0, !dbg !44
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !44
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !44
  br i1 %cond12, label %then13, label %else14, !dbg !44

then13:                                           ; preds = %merge7
  ret i64 1, !dbg !45

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !45

merge15:                                          ; preds = %else14
  %required16 = load i64, ptr %required, align 8, !dbg !45, !tbaa !8
  %streq17 = call i64 @str_eq(i64 %required16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !45
  %cond18 = trunc i64 %streq17 to i1, !dbg !45
  br i1 %cond18, label %then19, label %else20, !dbg !45

then19:                                           ; preds = %merge15
  %available22 = load i64, ptr %available, align 8, !dbg !45, !tbaa !8
  %streq23 = call i64 @str_eq(i64 %available22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !45
  %cond24 = trunc i64 %streq23 to i1, !dbg !45
  br i1 %cond24, label %then25, label %else26, !dbg !45

else20:                                           ; preds = %merge15
  br label %merge21, !dbg !46

merge21:                                          ; preds = %else20, %merge27
  %ifval = phi i64 [ 0, %merge27 ], [ 0, %else20 ], !dbg !46
  %required28 = load i64, ptr %required, align 8, !dbg !46, !tbaa !8
  %streq29 = call i64 @str_eq(i64 %required28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !46
  %cond30 = trunc i64 %streq29 to i1, !dbg !46
  br i1 %cond30, label %then31, label %else32, !dbg !46

then25:                                           ; preds = %then19
  ret i64 1, !dbg !46

else26:                                           ; preds = %then19
  br label %merge27, !dbg !46

merge27:                                          ; preds = %else26
  br label %merge21, !dbg !46

then31:                                           ; preds = %merge21
  ret i64 1, !dbg !47

else32:                                           ; preds = %merge21
  br label %merge33, !dbg !47

merge33:                                          ; preds = %else32
  %available34 = load i64, ptr %available, align 8, !dbg !47, !tbaa !8
  %streq35 = call i64 @str_eq(i64 %available34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !47
  %cond36 = trunc i64 %streq35 to i1, !dbg !47
  br i1 %cond36, label %then37, label %else38, !dbg !47

then37:                                           ; preds = %merge33
  ret i64 1, !dbg !48

else38:                                           ; preds = %merge33
  br label %merge39, !dbg !48

merge39:                                          ; preds = %else38
  ret i64 0, !dbg !49
}

define i64 @format_variant_target(i64 %0, i64 %1, i64 %2) !dbg !50 {
entry:
  %os = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %os, align 8, !dbg !49
  %arch = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %arch, align 8, !dbg !49
  %libc = alloca i64, align 8, !dbg !49
  store i64 %2, ptr %libc, align 8, !dbg !49
  %libc1 = load i64, ptr %libc, align 8, !dbg !49, !tbaa !8
  %call = call i64 @len(i64 %libc1), !dbg !49
  %eq = icmp eq i64 %call, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %os2 = load i64, ptr %os, align 8, !dbg !51, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 %os2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !51
  %arch3 = load i64, ptr %arch, align 8, !dbg !51, !tbaa !8
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 %arch3), !dbg !51
  ret i64 %concat4, !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %os5 = load i64, ptr %os, align 8, !dbg !52, !tbaa !8
  %concat6 = call i64 @__vela_string_concat(i64 %os5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !52
  %arch7 = load i64, ptr %arch, align 8, !dbg !52, !tbaa !8
  %concat8 = call i64 @__vela_string_concat(i64 %concat6, i64 %arch7), !dbg !52
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !52
  %libc10 = load i64, ptr %libc, align 8, !dbg !52, !tbaa !8
  %concat11 = call i64 @__vela_string_concat(i64 %concat9, i64 %libc10), !dbg !52
  ret i64 %concat11, !dbg !52
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @parse_variant_target(i64 %0) !dbg !53 {
entry:
  %target = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %target, align 8, !dbg !52
  %parts = alloca i64, align 8, !dbg !61
  %call = call i64 @List.new(), !dbg !61
  store i64 %call, ptr %parts, align 8, !dbg !61, !tbaa !8
    #dbg_declare(ptr %parts, !55, !DIExpression(), !62)
  %os = alloca i64, align 8, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !63, !tbaa !8
    #dbg_declare(ptr %os, !56, !DIExpression(), !64)
  %target1 = load i64, ptr %target, align 8, !dbg !63, !tbaa !8
  %call2 = call i64 @starts_at(i64 %target1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 0), !dbg !63
  %cond = trunc i64 %call2 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !65, !tbaa !8
  br label %merge, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !65
  %os3 = load i64, ptr %os, align 8, !dbg !65, !tbaa !8
  %streq = call i64 @str_eq(i64 %os3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !65
  %cond4 = trunc i64 %streq to i1, !dbg !65
  br i1 %cond4, label %then5, label %else6, !dbg !65

then5:                                            ; preds = %merge
  %target8 = load i64, ptr %target, align 8, !dbg !65, !tbaa !8
  %call9 = call i64 @starts_at(i64 %target8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 0), !dbg !65
  %cond10 = trunc i64 %call9 to i1, !dbg !65
  br i1 %cond10, label %then11, label %else12, !dbg !65

else6:                                            ; preds = %merge
  br label %merge7, !dbg !66

merge7:                                           ; preds = %else6, %merge13
  %ifval15 = phi i64 [ %ifval14, %merge13 ], [ 0, %else6 ], !dbg !66
  %os16 = load i64, ptr %os, align 8, !dbg !66, !tbaa !8
  %streq17 = call i64 @str_eq(i64 %os16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !66
  %cond18 = trunc i64 %streq17 to i1, !dbg !66
  br i1 %cond18, label %then19, label %else20, !dbg !66

then11:                                           ; preds = %then5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !66, !tbaa !8
  br label %merge13, !dbg !66

else12:                                           ; preds = %then5
  br label %merge13, !dbg !66

merge13:                                          ; preds = %else12, %then11
  %ifval14 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), %then11 ], [ 0, %else12 ], !dbg !66
  br label %merge7, !dbg !66

then19:                                           ; preds = %merge7
  %target22 = load i64, ptr %target, align 8, !dbg !66, !tbaa !8
  %call23 = call i64 @starts_at(i64 %target22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 0), !dbg !66
  %cond24 = trunc i64 %call23 to i1, !dbg !66
  br i1 %cond24, label %then25, label %else26, !dbg !66

else20:                                           ; preds = %merge7
  br label %merge21, !dbg !67

merge21:                                          ; preds = %else20, %merge27
  %ifval29 = phi i64 [ %ifval28, %merge27 ], [ 0, %else20 ], !dbg !67
  %os30 = load i64, ptr %os, align 8, !dbg !67, !tbaa !8
  %streq31 = call i64 @str_eq(i64 %os30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !67
  %cond32 = trunc i64 %streq31 to i1, !dbg !67
  br i1 %cond32, label %then33, label %else34, !dbg !67

then25:                                           ; preds = %then19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !67, !tbaa !8
  br label %merge27, !dbg !67

else26:                                           ; preds = %then19
  br label %merge27, !dbg !67

merge27:                                          ; preds = %else26, %then25
  %ifval28 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), %then25 ], [ 0, %else26 ], !dbg !67
  br label %merge21, !dbg !67

then33:                                           ; preds = %merge21
  %target36 = load i64, ptr %target, align 8, !dbg !67, !tbaa !8
  %call37 = call i64 @starts_at(i64 %target36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 0), !dbg !67
  %cond38 = trunc i64 %call37 to i1, !dbg !67
  br i1 %cond38, label %then39, label %else40, !dbg !67

else34:                                           ; preds = %merge21
  br label %merge35, !dbg !68

merge35:                                          ; preds = %else34, %merge41
  %ifval43 = phi i64 [ %ifval42, %merge41 ], [ 0, %else34 ], !dbg !68
  %arch_start = alloca i64, align 8, !dbg !69
  store i64 0, ptr %arch_start, align 8, !dbg !69, !tbaa !8
    #dbg_declare(ptr %arch_start, !57, !DIExpression(), !70)
  %os44 = load i64, ptr %os, align 8, !dbg !69, !tbaa !8
  %call45 = call i64 @len(i64 %os44), !dbg !69
  %gt = icmp sgt i64 %call45, 0, !dbg !69
  %gt.i64 = zext i1 %gt to i64, !dbg !69
  %cond46 = trunc i64 %gt.i64 to i1, !dbg !69
  br i1 %cond46, label %then47, label %else48, !dbg !69

then39:                                           ; preds = %then33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %os, align 8, !dbg !68, !tbaa !8
  br label %merge41, !dbg !68

else40:                                           ; preds = %then33
  br label %merge41, !dbg !68

merge41:                                          ; preds = %else40, %then39
  %ifval42 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), %then39 ], [ 0, %else40 ], !dbg !68
  br label %merge35, !dbg !68

then47:                                           ; preds = %merge35
  %os50 = load i64, ptr %os, align 8, !dbg !71, !tbaa !8
  %call51 = call i64 @len(i64 %os50), !dbg !71
  %add = add i64 %call51, 1, !dbg !71
  store i64 %add, ptr %arch_start, align 8, !dbg !71, !tbaa !8
  br label %merge49, !dbg !71

else48:                                           ; preds = %merge35
  br label %merge49, !dbg !71

merge49:                                          ; preds = %else48, %then47
  %ifval52 = phi i64 [ %add, %then47 ], [ 0, %else48 ], !dbg !71
  %parts53 = load i64, ptr %parts, align 8, !dbg !71, !tbaa !8
  %os54 = load i64, ptr %os, align 8, !dbg !71, !tbaa !8
  %call55 = call i64 @List.push(i64 %parts53, i64 %os54), !dbg !71
  %arch = alloca i64, align 8, !dbg !72
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !72, !tbaa !8
    #dbg_declare(ptr %arch, !58, !DIExpression(), !73)
  %target56 = load i64, ptr %target, align 8, !dbg !72, !tbaa !8
  %arch_start57 = load i64, ptr %arch_start, align 8, !dbg !72, !tbaa !8
  %call58 = call i64 @starts_at(i64 %target56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %arch_start57), !dbg !72
  %cond59 = trunc i64 %call58 to i1, !dbg !72
  br i1 %cond59, label %then60, label %else61, !dbg !72

then60:                                           ; preds = %merge49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !74, !tbaa !8
  br label %merge62, !dbg !74

else61:                                           ; preds = %merge49
  br label %merge62, !dbg !74

merge62:                                          ; preds = %else61, %then60
  %ifval63 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), %then60 ], [ 0, %else61 ], !dbg !74
  %arch64 = load i64, ptr %arch, align 8, !dbg !74, !tbaa !8
  %streq65 = call i64 @str_eq(i64 %arch64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !74
  %cond66 = trunc i64 %streq65 to i1, !dbg !74
  br i1 %cond66, label %then67, label %else68, !dbg !74

then67:                                           ; preds = %merge62
  %target70 = load i64, ptr %target, align 8, !dbg !74, !tbaa !8
  %arch_start71 = load i64, ptr %arch_start, align 8, !dbg !74, !tbaa !8
  %call72 = call i64 @starts_at(i64 %target70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %arch_start71), !dbg !74
  %cond73 = trunc i64 %call72 to i1, !dbg !74
  br i1 %cond73, label %then74, label %else75, !dbg !74

else68:                                           ; preds = %merge62
  br label %merge69, !dbg !75

merge69:                                          ; preds = %else68, %merge76
  %ifval78 = phi i64 [ %ifval77, %merge76 ], [ 0, %else68 ], !dbg !75
  %arch79 = load i64, ptr %arch, align 8, !dbg !75, !tbaa !8
  %streq80 = call i64 @str_eq(i64 %arch79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !75
  %cond81 = trunc i64 %streq80 to i1, !dbg !75
  br i1 %cond81, label %then82, label %else83, !dbg !75

then74:                                           ; preds = %then67
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !75, !tbaa !8
  br label %merge76, !dbg !75

else75:                                           ; preds = %then67
  br label %merge76, !dbg !75

merge76:                                          ; preds = %else75, %then74
  %ifval77 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), %then74 ], [ 0, %else75 ], !dbg !75
  br label %merge69, !dbg !75

then82:                                           ; preds = %merge69
  %target85 = load i64, ptr %target, align 8, !dbg !75, !tbaa !8
  %arch_start86 = load i64, ptr %arch_start, align 8, !dbg !75, !tbaa !8
  %call87 = call i64 @starts_at(i64 %target85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %arch_start86), !dbg !75
  %cond88 = trunc i64 %call87 to i1, !dbg !75
  br i1 %cond88, label %then89, label %else90, !dbg !75

else83:                                           ; preds = %merge69
  br label %merge84, !dbg !76

merge84:                                          ; preds = %else83, %merge91
  %ifval93 = phi i64 [ %ifval92, %merge91 ], [ 0, %else83 ], !dbg !76
  %arch94 = load i64, ptr %arch, align 8, !dbg !76, !tbaa !8
  %streq95 = call i64 @str_eq(i64 %arch94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !76
  %cond96 = trunc i64 %streq95 to i1, !dbg !76
  br i1 %cond96, label %then97, label %else98, !dbg !76

then89:                                           ; preds = %then82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !76, !tbaa !8
  br label %merge91, !dbg !76

else90:                                           ; preds = %then82
  br label %merge91, !dbg !76

merge91:                                          ; preds = %else90, %then89
  %ifval92 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), %then89 ], [ 0, %else90 ], !dbg !76
  br label %merge84, !dbg !76

then97:                                           ; preds = %merge84
  %target100 = load i64, ptr %target, align 8, !dbg !76, !tbaa !8
  %arch_start101 = load i64, ptr %arch_start, align 8, !dbg !76, !tbaa !8
  %call102 = call i64 @starts_at(i64 %target100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %arch_start101), !dbg !76
  %cond103 = trunc i64 %call102 to i1, !dbg !76
  br i1 %cond103, label %then104, label %else105, !dbg !76

else98:                                           ; preds = %merge84
  br label %merge99, !dbg !77

merge99:                                          ; preds = %else98, %merge106
  %ifval108 = phi i64 [ %ifval107, %merge106 ], [ 0, %else98 ], !dbg !77
  %arch109 = load i64, ptr %arch, align 8, !dbg !77, !tbaa !8
  %streq110 = call i64 @str_eq(i64 %arch109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !77
  %cond111 = trunc i64 %streq110 to i1, !dbg !77
  br i1 %cond111, label %then112, label %else113, !dbg !77

then104:                                          ; preds = %then97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !77, !tbaa !8
  br label %merge106, !dbg !77

else105:                                          ; preds = %then97
  br label %merge106, !dbg !77

merge106:                                         ; preds = %else105, %then104
  %ifval107 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), %then104 ], [ 0, %else105 ], !dbg !77
  br label %merge99, !dbg !77

then112:                                          ; preds = %merge99
  %target115 = load i64, ptr %target, align 8, !dbg !77, !tbaa !8
  %arch_start116 = load i64, ptr %arch_start, align 8, !dbg !77, !tbaa !8
  %call117 = call i64 @starts_at(i64 %target115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %arch_start116), !dbg !77
  %cond118 = trunc i64 %call117 to i1, !dbg !77
  br i1 %cond118, label %then119, label %else120, !dbg !77

else113:                                          ; preds = %merge99
  br label %merge114, !dbg !78

merge114:                                         ; preds = %else113, %merge121
  %ifval123 = phi i64 [ %ifval122, %merge121 ], [ 0, %else113 ], !dbg !78
  %parts124 = load i64, ptr %parts, align 8, !dbg !78, !tbaa !8
  %arch125 = load i64, ptr %arch, align 8, !dbg !78, !tbaa !8
  %call126 = call i64 @List.push(i64 %parts124, i64 %arch125), !dbg !78
  %libc = alloca i64, align 8, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %libc, align 8, !dbg !79, !tbaa !8
    #dbg_declare(ptr %libc, !59, !DIExpression(), !80)
  %arch127 = load i64, ptr %arch, align 8, !dbg !79, !tbaa !8
  %call128 = call i64 @len(i64 %arch127), !dbg !79
  %gt129 = icmp sgt i64 %call128, 0, !dbg !79
  %gt.i64130 = zext i1 %gt129 to i64, !dbg !79
  %cond131 = trunc i64 %gt.i64130 to i1, !dbg !79
  br i1 %cond131, label %then132, label %else133, !dbg !79

then119:                                          ; preds = %then112
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %arch, align 8, !dbg !78, !tbaa !8
  br label %merge121, !dbg !78

else120:                                          ; preds = %then112
  br label %merge121, !dbg !78

merge121:                                         ; preds = %else120, %then119
  %ifval122 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), %then119 ], [ 0, %else120 ], !dbg !78
  br label %merge114, !dbg !78

then132:                                          ; preds = %merge114
  %arch_start135 = load i64, ptr %arch_start, align 8, !dbg !81, !tbaa !8
  %arch136 = load i64, ptr %arch, align 8, !dbg !81, !tbaa !8
  %call137 = call i64 @len(i64 %arch136), !dbg !81
  %add138 = add i64 %arch_start135, %call137, !dbg !81
  %add139 = add i64 %add138, 1, !dbg !81
  %libc_start = alloca i64, align 8, !dbg !81
  store i64 %add139, ptr %libc_start, align 8, !dbg !81
    #dbg_declare(ptr %libc_start, !60, !DIExpression(), !82)
  %target140 = load i64, ptr %target, align 8, !dbg !81, !tbaa !8
  %call141 = call i64 @len(i64 %target140), !dbg !81
  %lt = icmp slt i64 %add139, %call141, !dbg !81
  %lt.i64 = zext i1 %lt to i64, !dbg !81
  %cond142 = trunc i64 %lt.i64 to i1, !dbg !81
  br i1 %cond142, label %then143, label %else144, !dbg !81

else133:                                          ; preds = %merge114
  br label %merge134, !dbg !83

merge134:                                         ; preds = %else133, %merge145
  %ifval182 = phi i64 [ %ifval181, %merge145 ], [ 0, %else133 ], !dbg !83
  %parts183 = load i64, ptr %parts, align 8, !dbg !83, !tbaa !8
  %libc184 = load i64, ptr %libc, align 8, !dbg !83, !tbaa !8
  %call185 = call i64 @List.push(i64 %parts183, i64 %libc184), !dbg !83
  %parts186 = load i64, ptr %parts, align 8, !dbg !84, !tbaa !8
  ret i64 %parts186, !dbg !84

then143:                                          ; preds = %then132
  %target146 = load i64, ptr %target, align 8, !dbg !81, !tbaa !8
  %call147 = call i64 @starts_at(i64 %target146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %add139), !dbg !81
  %cond148 = trunc i64 %call147 to i1, !dbg !81
  br i1 %cond148, label %then149, label %else150, !dbg !81

else144:                                          ; preds = %then132
  br label %merge145, !dbg !83

merge145:                                         ; preds = %else144, %merge172
  %ifval181 = phi i64 [ %ifval180, %merge172 ], [ 0, %else144 ], !dbg !83
  br label %merge134, !dbg !83

then149:                                          ; preds = %then143
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %libc, align 8, !dbg !85, !tbaa !8
  br label %merge151, !dbg !85

else150:                                          ; preds = %then143
  br label %merge151, !dbg !85

merge151:                                         ; preds = %else150, %then149
  %ifval152 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), %then149 ], [ 0, %else150 ], !dbg !85
  %libc153 = load i64, ptr %libc, align 8, !dbg !85, !tbaa !8
  %streq154 = call i64 @str_eq(i64 %libc153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !85
  %cond155 = trunc i64 %streq154 to i1, !dbg !85
  br i1 %cond155, label %then156, label %else157, !dbg !85

then156:                                          ; preds = %merge151
  %target159 = load i64, ptr %target, align 8, !dbg !85, !tbaa !8
  %call160 = call i64 @starts_at(i64 %target159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %add139), !dbg !85
  %cond161 = trunc i64 %call160 to i1, !dbg !85
  br i1 %cond161, label %then162, label %else163, !dbg !85

else157:                                          ; preds = %merge151
  br label %merge158, !dbg !86

merge158:                                         ; preds = %else157, %merge164
  %ifval166 = phi i64 [ %ifval165, %merge164 ], [ 0, %else157 ], !dbg !86
  %libc167 = load i64, ptr %libc, align 8, !dbg !86, !tbaa !8
  %streq168 = call i64 @str_eq(i64 %libc167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !86
  %cond169 = trunc i64 %streq168 to i1, !dbg !86
  br i1 %cond169, label %then170, label %else171, !dbg !86

then162:                                          ; preds = %then156
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %libc, align 8, !dbg !86, !tbaa !8
  br label %merge164, !dbg !86

else163:                                          ; preds = %then156
  br label %merge164, !dbg !86

merge164:                                         ; preds = %else163, %then162
  %ifval165 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), %then162 ], [ 0, %else163 ], !dbg !86
  br label %merge158, !dbg !86

then170:                                          ; preds = %merge158
  %target173 = load i64, ptr %target, align 8, !dbg !86, !tbaa !8
  %call174 = call i64 @starts_at(i64 %target173, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %add139), !dbg !86
  %cond175 = trunc i64 %call174 to i1, !dbg !86
  br i1 %cond175, label %then176, label %else177, !dbg !86

else171:                                          ; preds = %merge158
  br label %merge172, !dbg !83

merge172:                                         ; preds = %else171, %merge178
  %ifval180 = phi i64 [ %ifval179, %merge178 ], [ 0, %else171 ], !dbg !83
  br label %merge145, !dbg !83

then176:                                          ; preds = %then170
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %libc, align 8, !dbg !83, !tbaa !8
  br label %merge178, !dbg !83

else177:                                          ; preds = %then170
  br label %merge178, !dbg !83

merge178:                                         ; preds = %else177, %then176
  %ifval179 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), %then176 ], [ 0, %else177 ], !dbg !83
  br label %merge172, !dbg !83
}

declare i64 @List.push(i64, i64)

define i64 @get_source_fallback(i64 %0) !dbg !87 {
entry:
  %pkg = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %pkg, align 8, !dbg !84
  %i = alloca i64, align 8, !dbg !90
  store i64 0, ptr %i, align 8, !dbg !90, !tbaa !8
    #dbg_declare(ptr %i, !89, !DIExpression(), !91)
  br label %while.cond, !dbg !92

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !92, !tbaa !8
  %pkg2 = load i64, ptr %pkg, align 8, !dbg !92, !tbaa !8
  %s.ptr = inttoptr i64 %pkg2 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !92
  %v_is_source = load i64, ptr %field, align 8, !dbg !92
  %call = call i64 @List.len(i64 %v_is_source), !dbg !92
  %lt = icmp slt i64 %i1, %call, !dbg !92
  %lt.i64 = zext i1 %lt to i64, !dbg !92
  %cond = trunc i64 %lt.i64 to i1, !dbg !92
  br i1 %cond, label %while.body, label %while.end, !dbg !92

while.body:                                       ; preds = %while.cond
  %pkg3 = load i64, ptr %pkg, align 8, !dbg !92, !tbaa !8
  %s.ptr4 = inttoptr i64 %pkg3 to ptr, !dbg !92
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 7, !dbg !92
  %v_is_source6 = load i64, ptr %field5, align 8, !dbg !92
  %i7 = load i64, ptr %i, align 8, !dbg !92, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %v_is_source6, i64 %i7), !dbg !92
  %eq = icmp eq i64 %tget, 1, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond8, label %then, label %else, !dbg !92

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !93

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !94, !tbaa !8
  ret i64 %i9, !dbg !94

else:                                             ; preds = %while.body
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !95, !tbaa !8
  %add = add i64 %i10, 1, !dbg !95
  store i64 %add, ptr %i, align 8, !dbg !95, !tbaa !8
  br label %while.cond, !dbg !95
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @select_variant(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !96 {
entry:
  %pkg = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %pkg, align 8, !dbg !93
  %target_os = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %target_os, align 8, !dbg !93
  %target_arch = alloca i64, align 8, !dbg !93
  store i64 %2, ptr %target_arch, align 8, !dbg !93
  %target_libc = alloca i64, align 8, !dbg !93
  store i64 %3, ptr %target_libc, align 8, !dbg !93
  %target_os1 = load i64, ptr %target_os, align 8, !dbg !102, !tbaa !8
  %target_arch2 = load i64, ptr %target_arch, align 8, !dbg !102, !tbaa !8
  %target_libc3 = load i64, ptr %target_libc, align 8, !dbg !102, !tbaa !8
  %call = call i64 @format_variant_target(i64 %target_os1, i64 %target_arch2, i64 %target_libc3), !dbg !102
  %tgt = alloca i64, align 8, !dbg !102
  store i64 %call, ptr %tgt, align 8, !dbg !102
    #dbg_declare(ptr %tgt, !98, !DIExpression(), !103)
  %sel = alloca i64, align 8, !dbg !104
  %pkg4 = load i64, ptr %pkg, align 8, !dbg !104, !tbaa !8
  %s.ptr = inttoptr i64 %pkg4 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !104
  %package_name = load i64, ptr %field, align 8, !dbg !104
  %pkg5 = load i64, ptr %pkg, align 8, !dbg !104, !tbaa !8
  %s.ptr6 = inttoptr i64 %pkg5 to ptr, !dbg !104
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !104
  %version = load i64, ptr %field7, align 8, !dbg !104
  %call8 = call i64 @new_variant_selection(i64 %package_name, i64 %version, i64 %call), !dbg !104
  store i64 %call8, ptr %sel, align 8, !dbg !104, !tbaa !8
    #dbg_declare(ptr %sel, !99, !DIExpression(), !105)
  %pkg9 = load i64, ptr %pkg, align 8, !dbg !104, !tbaa !8
  %s.ptr10 = inttoptr i64 %pkg9 to ptr, !dbg !104
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !104
  %v_os = load i64, ptr %field11, align 8, !dbg !104
  %call12 = call i64 @List.len(i64 %v_os), !dbg !104
  %eq = icmp eq i64 %call12, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  %sel13 = load i64, ptr %sel, align 8, !dbg !106, !tbaa !8
  ret i64 %sel13, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !107
  store i64 0, ptr %i, align 8, !dbg !107, !tbaa !8
    #dbg_declare(ptr %i, !100, !DIExpression(), !108)
  br label %while.cond, !dbg !109

while.cond:                                       ; preds = %merge30, %merge
  %i14 = load i64, ptr %i, align 8, !dbg !109, !tbaa !8
  %pkg15 = load i64, ptr %pkg, align 8, !dbg !109, !tbaa !8
  %s.ptr16 = inttoptr i64 %pkg15 to ptr, !dbg !109
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !109
  %v_os18 = load i64, ptr %field17, align 8, !dbg !109
  %call19 = call i64 @List.len(i64 %v_os18), !dbg !109
  %lt = icmp slt i64 %i14, %call19, !dbg !109
  %lt.i64 = zext i1 %lt to i64, !dbg !109
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !109
  br i1 %cond20, label %while.body, label %while.end, !dbg !109

while.body:                                       ; preds = %while.cond
  %pkg21 = load i64, ptr %pkg, align 8, !dbg !109, !tbaa !8
  %s.ptr22 = inttoptr i64 %pkg21 to ptr, !dbg !109
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 7, !dbg !109
  %v_is_source = load i64, ptr %field23, align 8, !dbg !109
  %i24 = load i64, ptr %i, align 8, !dbg !109, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %v_is_source, i64 %i24), !dbg !109
  %eq25 = icmp eq i64 %tget, 0, !dbg !109
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !109
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !109
  br i1 %cond27, label %then28, label %else29, !dbg !109

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !110, !tbaa !8
  br label %while.cond83, !dbg !111

then28:                                           ; preds = %while.body
  %pkg31 = load i64, ptr %pkg, align 8, !dbg !109, !tbaa !8
  %s.ptr32 = inttoptr i64 %pkg31 to ptr, !dbg !109
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !109
  %v_os34 = load i64, ptr %field33, align 8, !dbg !109
  %i35 = load i64, ptr %i, align 8, !dbg !109, !tbaa !8
  %tget36 = call i64 @__typed_list_get_8(i64 %v_os34, i64 %i35), !dbg !109
  %target_os37 = load i64, ptr %target_os, align 8, !dbg !109, !tbaa !8
  %streq = call i64 @str_eq(i64 %tget36, i64 %target_os37), !dbg !109
  %cond38 = trunc i64 %streq to i1, !dbg !109
  br i1 %cond38, label %then39, label %else40, !dbg !109

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !112

merge30:                                          ; preds = %else29, %merge41
  %ifval81 = phi i64 [ %ifval80, %merge41 ], [ 0, %else29 ], !dbg !112
  %i82 = load i64, ptr %i, align 8, !dbg !113, !tbaa !8
  %add = add i64 %i82, 1, !dbg !113
  store i64 %add, ptr %i, align 8, !dbg !113, !tbaa !8
  br label %while.cond, !dbg !113

then39:                                           ; preds = %then28
  %pkg42 = load i64, ptr %pkg, align 8, !dbg !109, !tbaa !8
  %s.ptr43 = inttoptr i64 %pkg42 to ptr, !dbg !109
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !109
  %v_arch = load i64, ptr %field44, align 8, !dbg !109
  %i45 = load i64, ptr %i, align 8, !dbg !109, !tbaa !8
  %tget46 = call i64 @__typed_list_get_8(i64 %v_arch, i64 %i45), !dbg !109
  %target_arch47 = load i64, ptr %target_arch, align 8, !dbg !109, !tbaa !8
  %streq48 = call i64 @str_eq(i64 %tget46, i64 %target_arch47), !dbg !109
  %cond49 = trunc i64 %streq48 to i1, !dbg !109
  br i1 %cond49, label %then50, label %else51, !dbg !109

else40:                                           ; preds = %then28
  br label %merge41, !dbg !112

merge41:                                          ; preds = %else40, %merge52
  %ifval80 = phi i64 [ %ifval, %merge52 ], [ 0, %else40 ], !dbg !112
  br label %merge30, !dbg !112

then50:                                           ; preds = %then39
  %pkg53 = load i64, ptr %pkg, align 8, !dbg !109, !tbaa !8
  %s.ptr54 = inttoptr i64 %pkg53 to ptr, !dbg !109
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 4, !dbg !109
  %v_libc = load i64, ptr %field55, align 8, !dbg !109
  %i56 = load i64, ptr %i, align 8, !dbg !109, !tbaa !8
  %tget57 = call i64 @__typed_list_get_8(i64 %v_libc, i64 %i56), !dbg !109
  %target_libc58 = load i64, ptr %target_libc, align 8, !dbg !109, !tbaa !8
  %streq59 = call i64 @str_eq(i64 %tget57, i64 %target_libc58), !dbg !109
  %cond60 = trunc i64 %streq59 to i1, !dbg !109
  br i1 %cond60, label %then61, label %else62, !dbg !109

else51:                                           ; preds = %then39
  br label %merge52, !dbg !112

merge52:                                          ; preds = %else51, %merge63
  %ifval = phi i64 [ 0, %merge63 ], [ 0, %else51 ], !dbg !112
  br label %merge41, !dbg !112

then61:                                           ; preds = %then50
  %i64 = load i64, ptr %i, align 8, !dbg !114, !tbaa !8
  %sel65 = load i64, ptr %sel, align 8, !dbg !114, !tbaa !8
  %s.ptr66 = inttoptr i64 %sel65 to ptr, !dbg !114
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !114
  store i64 %i64, ptr %field67, align 8, !dbg !114
  %sel68 = load i64, ptr %sel, align 8, !dbg !115, !tbaa !8
  %s.ptr69 = inttoptr i64 %sel68 to ptr, !dbg !115
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 4, !dbg !115
  store i64 0, ptr %field70, align 8, !dbg !115
  %pkg71 = load i64, ptr %pkg, align 8, !dbg !116, !tbaa !8
  %s.ptr72 = inttoptr i64 %pkg71 to ptr, !dbg !116
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 5, !dbg !116
  %v_hash = load i64, ptr %field73, align 8, !dbg !116
  %i74 = load i64, ptr %i, align 8, !dbg !116, !tbaa !8
  %tget75 = call i64 @__typed_list_get_8(i64 %v_hash, i64 %i74), !dbg !116
  %sel76 = load i64, ptr %sel, align 8, !dbg !116, !tbaa !8
  %s.ptr77 = inttoptr i64 %sel76 to ptr, !dbg !116
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 5, !dbg !116
  store i64 %tget75, ptr %field78, align 8, !dbg !116
  %sel79 = load i64, ptr %sel, align 8, !dbg !112, !tbaa !8
  ret i64 %sel79, !dbg !112

else62:                                           ; preds = %then50
  br label %merge63, !dbg !112

merge63:                                          ; preds = %else62
  br label %merge52, !dbg !112

while.cond83:                                     ; preds = %merge106, %while.end
  %i86 = load i64, ptr %i, align 8, !dbg !111, !tbaa !8
  %pkg87 = load i64, ptr %pkg, align 8, !dbg !111, !tbaa !8
  %s.ptr88 = inttoptr i64 %pkg87 to ptr, !dbg !111
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !111
  %v_os90 = load i64, ptr %field89, align 8, !dbg !111
  %call91 = call i64 @List.len(i64 %v_os90), !dbg !111
  %lt92 = icmp slt i64 %i86, %call91, !dbg !111
  %lt.i6493 = zext i1 %lt92 to i64, !dbg !111
  %cond94 = trunc i64 %lt.i6493 to i1, !dbg !111
  br i1 %cond94, label %while.body84, label %while.end85, !dbg !111

while.body84:                                     ; preds = %while.cond83
  %pkg95 = load i64, ptr %pkg, align 8, !dbg !111, !tbaa !8
  %s.ptr96 = inttoptr i64 %pkg95 to ptr, !dbg !111
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 7, !dbg !111
  %v_is_source98 = load i64, ptr %field97, align 8, !dbg !111
  %i99 = load i64, ptr %i, align 8, !dbg !111, !tbaa !8
  %tget100 = call i64 @__typed_list_get_8(i64 %v_is_source98, i64 %i99), !dbg !111
  %eq101 = icmp eq i64 %tget100, 0, !dbg !111
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !111
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !111
  br i1 %cond103, label %then104, label %else105, !dbg !111

while.end85:                                      ; preds = %while.cond83
  %pkg165 = load i64, ptr %pkg, align 8, !dbg !117, !tbaa !8
  %call166 = call i64 @get_source_fallback(i64 %pkg165), !dbg !117
  %src = alloca i64, align 8, !dbg !117
  store i64 %call166, ptr %src, align 8, !dbg !117
    #dbg_declare(ptr %src, !101, !DIExpression(), !118)
  %ge = icmp sge i64 %call166, 0, !dbg !117
  %ge.i64 = zext i1 %ge to i64, !dbg !117
  %cond167 = trunc i64 %ge.i64 to i1, !dbg !117
  br i1 %cond167, label %then168, label %else169, !dbg !117

then104:                                          ; preds = %while.body84
  %pkg107 = load i64, ptr %pkg, align 8, !dbg !111, !tbaa !8
  %s.ptr108 = inttoptr i64 %pkg107 to ptr, !dbg !111
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !111
  %v_os110 = load i64, ptr %field109, align 8, !dbg !111
  %i111 = load i64, ptr %i, align 8, !dbg !111, !tbaa !8
  %tget112 = call i64 @__typed_list_get_8(i64 %v_os110, i64 %i111), !dbg !111
  %target_os113 = load i64, ptr %target_os, align 8, !dbg !111, !tbaa !8
  %streq114 = call i64 @str_eq(i64 %tget112, i64 %target_os113), !dbg !111
  %cond115 = trunc i64 %streq114 to i1, !dbg !111
  br i1 %cond115, label %then116, label %else117, !dbg !111

else105:                                          ; preds = %while.body84
  br label %merge106, !dbg !119

merge106:                                         ; preds = %else105, %merge118
  %ifval162 = phi i64 [ %ifval161, %merge118 ], [ 0, %else105 ], !dbg !119
  %i163 = load i64, ptr %i, align 8, !dbg !120, !tbaa !8
  %add164 = add i64 %i163, 1, !dbg !120
  store i64 %add164, ptr %i, align 8, !dbg !120, !tbaa !8
  br label %while.cond83, !dbg !120

then116:                                          ; preds = %then104
  %pkg119 = load i64, ptr %pkg, align 8, !dbg !111, !tbaa !8
  %s.ptr120 = inttoptr i64 %pkg119 to ptr, !dbg !111
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 3, !dbg !111
  %v_arch122 = load i64, ptr %field121, align 8, !dbg !111
  %i123 = load i64, ptr %i, align 8, !dbg !111, !tbaa !8
  %tget124 = call i64 @__typed_list_get_8(i64 %v_arch122, i64 %i123), !dbg !111
  %target_arch125 = load i64, ptr %target_arch, align 8, !dbg !111, !tbaa !8
  %streq126 = call i64 @str_eq(i64 %tget124, i64 %target_arch125), !dbg !111
  %cond127 = trunc i64 %streq126 to i1, !dbg !111
  br i1 %cond127, label %then128, label %else129, !dbg !111

else117:                                          ; preds = %then104
  br label %merge118, !dbg !119

merge118:                                         ; preds = %else117, %merge130
  %ifval161 = phi i64 [ %ifval160, %merge130 ], [ 0, %else117 ], !dbg !119
  br label %merge106, !dbg !119

then128:                                          ; preds = %then116
  %target_libc131 = load i64, ptr %target_libc, align 8, !dbg !111, !tbaa !8
  %pkg132 = load i64, ptr %pkg, align 8, !dbg !111, !tbaa !8
  %s.ptr133 = inttoptr i64 %pkg132 to ptr, !dbg !111
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 4, !dbg !111
  %v_libc135 = load i64, ptr %field134, align 8, !dbg !111
  %i136 = load i64, ptr %i, align 8, !dbg !111, !tbaa !8
  %tget137 = call i64 @__typed_list_get_8(i64 %v_libc135, i64 %i136), !dbg !111
  %call138 = call i64 @is_libc_compatible(i64 %target_libc131, i64 %tget137), !dbg !111
  %cond139 = trunc i64 %call138 to i1, !dbg !111
  br i1 %cond139, label %then140, label %else141, !dbg !111

else129:                                          ; preds = %then116
  br label %merge130, !dbg !119

merge130:                                         ; preds = %else129, %merge142
  %ifval160 = phi i64 [ 0, %merge142 ], [ 0, %else129 ], !dbg !119
  br label %merge118, !dbg !119

then140:                                          ; preds = %then128
  %i143 = load i64, ptr %i, align 8, !dbg !121, !tbaa !8
  %sel144 = load i64, ptr %sel, align 8, !dbg !121, !tbaa !8
  %s.ptr145 = inttoptr i64 %sel144 to ptr, !dbg !121
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 3, !dbg !121
  store i64 %i143, ptr %field146, align 8, !dbg !121
  %sel147 = load i64, ptr %sel, align 8, !dbg !122, !tbaa !8
  %s.ptr148 = inttoptr i64 %sel147 to ptr, !dbg !122
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 4, !dbg !122
  store i64 1, ptr %field149, align 8, !dbg !122
  %pkg150 = load i64, ptr %pkg, align 8, !dbg !123, !tbaa !8
  %s.ptr151 = inttoptr i64 %pkg150 to ptr, !dbg !123
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 5, !dbg !123
  %v_hash153 = load i64, ptr %field152, align 8, !dbg !123
  %i154 = load i64, ptr %i, align 8, !dbg !123, !tbaa !8
  %tget155 = call i64 @__typed_list_get_8(i64 %v_hash153, i64 %i154), !dbg !123
  %sel156 = load i64, ptr %sel, align 8, !dbg !123, !tbaa !8
  %s.ptr157 = inttoptr i64 %sel156 to ptr, !dbg !123
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 5, !dbg !123
  store i64 %tget155, ptr %field158, align 8, !dbg !123
  %sel159 = load i64, ptr %sel, align 8, !dbg !119, !tbaa !8
  ret i64 %sel159, !dbg !119

else141:                                          ; preds = %then128
  br label %merge142, !dbg !119

merge142:                                         ; preds = %else141
  br label %merge130, !dbg !119

then168:                                          ; preds = %while.end85
  %sel171 = load i64, ptr %sel, align 8, !dbg !124, !tbaa !8
  %s.ptr172 = inttoptr i64 %sel171 to ptr, !dbg !124
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 3, !dbg !124
  store i64 %call166, ptr %field173, align 8, !dbg !124
  %sel174 = load i64, ptr %sel, align 8, !dbg !125, !tbaa !8
  %s.ptr175 = inttoptr i64 %sel174 to ptr, !dbg !125
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 4, !dbg !125
  store i64 2, ptr %field176, align 8, !dbg !125
  %pkg177 = load i64, ptr %pkg, align 8, !dbg !126, !tbaa !8
  %s.ptr178 = inttoptr i64 %pkg177 to ptr, !dbg !126
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 5, !dbg !126
  %v_hash180 = load i64, ptr %field179, align 8, !dbg !126
  %tget181 = call i64 @__typed_list_get_8(i64 %v_hash180, i64 %call166), !dbg !126
  %sel182 = load i64, ptr %sel, align 8, !dbg !126, !tbaa !8
  %s.ptr183 = inttoptr i64 %sel182 to ptr, !dbg !126
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 5, !dbg !126
  store i64 %tget181, ptr %field184, align 8, !dbg !126
  br label %merge170, !dbg !126

else169:                                          ; preds = %while.end85
  br label %merge170, !dbg !126

merge170:                                         ; preds = %else169, %then168
  %ifval185 = phi i64 [ %tget181, %then168 ], [ 0, %else169 ], !dbg !126
  %sel186 = load i64, ptr %sel, align 8, !dbg !127, !tbaa !8
  ret i64 %sel186, !dbg !127
}

define i64 @detect_capability_conflicts(i64 %0) !dbg !128 {
entry:
  %caps = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %caps, align 8, !dbg !127
  %cs = alloca i64, align 8, !dbg !139
  %call = call i64 @new_conflict_set(), !dbg !139
  store i64 %call, ptr %cs, align 8, !dbg !139, !tbaa !8
    #dbg_declare(ptr %cs, !130, !DIExpression(), !140)
  %i = alloca i64, align 8, !dbg !141
  store i64 0, ptr %i, align 8, !dbg !141, !tbaa !8
    #dbg_declare(ptr %i, !131, !DIExpression(), !142)
  br label %while.cond, !dbg !143

while.cond:                                       ; preds = %merge32, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !143, !tbaa !8
  %caps2 = load i64, ptr %caps, align 8, !dbg !143, !tbaa !8
  %s.ptr = inttoptr i64 %caps2 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  %cap_names = load i64, ptr %field, align 8, !dbg !143
  %call3 = call i64 @List.len(i64 %cap_names), !dbg !143
  %lt = icmp slt i64 %i1, %call3, !dbg !143
  %lt.i64 = zext i1 %lt to i64, !dbg !143
  %cond = trunc i64 %lt.i64 to i1, !dbg !143
  br i1 %cond, label %while.body, label %while.end, !dbg !143

while.body:                                       ; preds = %while.cond
  %caps4 = load i64, ptr %caps, align 8, !dbg !144, !tbaa !8
  %s.ptr5 = inttoptr i64 %caps4 to ptr, !dbg !144
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !144
  %cap_names7 = load i64, ptr %field6, align 8, !dbg !144
  %i8 = load i64, ptr %i, align 8, !dbg !144, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %cap_names7, i64 %i8), !dbg !144
  %cap_name = alloca i64, align 8, !dbg !144
  store i64 %tget, ptr %cap_name, align 8, !dbg !144
    #dbg_declare(ptr %cap_name, !132, !DIExpression(), !145)
  %already = alloca i64, align 8, !dbg !146
  store i64 0, ptr %already, align 8, !dbg !146, !tbaa !8
    #dbg_declare(ptr %already, !133, !DIExpression(), !147)
  %k = alloca i64, align 8, !dbg !148
  store i64 0, ptr %k, align 8, !dbg !148, !tbaa !8
    #dbg_declare(ptr %k, !134, !DIExpression(), !149)
  br label %while.cond9, !dbg !150

while.end:                                        ; preds = %while.cond
  %cs99 = load i64, ptr %cs, align 8, !dbg !151, !tbaa !8
  ret i64 %cs99, !dbg !151

while.cond9:                                      ; preds = %merge, %while.body
  %k12 = load i64, ptr %k, align 8, !dbg !150, !tbaa !8
  %cs13 = load i64, ptr %cs, align 8, !dbg !150, !tbaa !8
  %s.ptr14 = inttoptr i64 %cs13 to ptr, !dbg !150
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !150
  %conflict_names = load i64, ptr %field15, align 8, !dbg !150
  %call16 = call i64 @List.len(i64 %conflict_names), !dbg !150
  %lt17 = icmp slt i64 %k12, %call16, !dbg !150
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !150
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !150
  br i1 %cond19, label %while.body10, label %while.end11, !dbg !150

while.body10:                                     ; preds = %while.cond9
  %cs20 = load i64, ptr %cs, align 8, !dbg !150, !tbaa !8
  %s.ptr21 = inttoptr i64 %cs20 to ptr, !dbg !150
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !150
  %conflict_names23 = load i64, ptr %field22, align 8, !dbg !150
  %k24 = load i64, ptr %k, align 8, !dbg !150, !tbaa !8
  %tget25 = call i64 @__typed_list_get_8(i64 %conflict_names23, i64 %k24), !dbg !150
  %streq = call i64 @str_eq(i64 %tget25, i64 %tget), !dbg !150
  %cond26 = trunc i64 %streq to i1, !dbg !150
  br i1 %cond26, label %then, label %else, !dbg !150

while.end11:                                      ; preds = %while.cond9
  %already28 = load i64, ptr %already, align 8, !dbg !152, !tbaa !8
  %not.cmp = icmp eq i64 %already28, 0, !dbg !152
  %not = zext i1 %not.cmp to i64, !dbg !152
  %cond29 = trunc i64 %not to i1, !dbg !152
  br i1 %cond29, label %then30, label %else31, !dbg !152

then:                                             ; preds = %while.body10
  store i64 1, ptr %already, align 8, !dbg !153, !tbaa !8
  br label %merge, !dbg !153

else:                                             ; preds = %while.body10
  br label %merge, !dbg !153

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !153
  %k27 = load i64, ptr %k, align 8, !dbg !152, !tbaa !8
  %add = add i64 %k27, 1, !dbg !152
  store i64 %add, ptr %k, align 8, !dbg !152, !tbaa !8
  br label %while.cond9, !dbg !152

then30:                                           ; preds = %while.end11
  %providers = alloca i64, align 8, !dbg !154
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %providers, align 8, !dbg !154, !tbaa !8
    #dbg_declare(ptr %providers, !135, !DIExpression(), !155)
  %count = alloca i64, align 8, !dbg !156
  store i64 0, ptr %count, align 8, !dbg !156, !tbaa !8
    #dbg_declare(ptr %count, !136, !DIExpression(), !157)
  %j = alloca i64, align 8, !dbg !158
  store i64 0, ptr %j, align 8, !dbg !158, !tbaa !8
    #dbg_declare(ptr %j, !137, !DIExpression(), !159)
  br label %while.cond33, !dbg !160

else31:                                           ; preds = %while.end11
  br label %merge32, !dbg !161

merge32:                                          ; preds = %else31, %merge80
  %ifval96 = phi i64 [ %ifval95, %merge80 ], [ 0, %else31 ], !dbg !161
  %i97 = load i64, ptr %i, align 8, !dbg !162, !tbaa !8
  %add98 = add i64 %i97, 1, !dbg !162
  store i64 %add98, ptr %i, align 8, !dbg !162, !tbaa !8
  br label %while.cond, !dbg !162

while.cond33:                                     ; preds = %merge55, %then30
  %j36 = load i64, ptr %j, align 8, !dbg !160, !tbaa !8
  %caps37 = load i64, ptr %caps, align 8, !dbg !160, !tbaa !8
  %s.ptr38 = inttoptr i64 %caps37 to ptr, !dbg !160
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !160
  %cap_names40 = load i64, ptr %field39, align 8, !dbg !160
  %call41 = call i64 @List.len(i64 %cap_names40), !dbg !160
  %lt42 = icmp slt i64 %j36, %call41, !dbg !160
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !160
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !160
  br i1 %cond44, label %while.body34, label %while.end35, !dbg !160

while.body34:                                     ; preds = %while.cond33
  %caps45 = load i64, ptr %caps, align 8, !dbg !160, !tbaa !8
  %s.ptr46 = inttoptr i64 %caps45 to ptr, !dbg !160
  %field47 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !160
  %cap_names48 = load i64, ptr %field47, align 8, !dbg !160
  %j49 = load i64, ptr %j, align 8, !dbg !160, !tbaa !8
  %tget50 = call i64 @__typed_list_get_8(i64 %cap_names48, i64 %j49), !dbg !160
  %streq51 = call i64 @str_eq(i64 %tget50, i64 %tget), !dbg !160
  %cond52 = trunc i64 %streq51 to i1, !dbg !160
  br i1 %cond52, label %then53, label %else54, !dbg !160

while.end35:                                      ; preds = %while.cond33
  %count74 = load i64, ptr %count, align 8, !dbg !161, !tbaa !8
  %gt75 = icmp sgt i64 %count74, 1, !dbg !161
  %gt.i6476 = zext i1 %gt75 to i64, !dbg !161
  %cond77 = trunc i64 %gt.i6476 to i1, !dbg !161
  br i1 %cond77, label %then78, label %else79, !dbg !161

then53:                                           ; preds = %while.body34
  %caps56 = load i64, ptr %caps, align 8, !dbg !163, !tbaa !8
  %s.ptr57 = inttoptr i64 %caps56 to ptr, !dbg !163
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !163
  %cap_providers = load i64, ptr %field58, align 8, !dbg !163
  %j59 = load i64, ptr %j, align 8, !dbg !163, !tbaa !8
  %tget60 = call i64 @__typed_list_get_8(i64 %cap_providers, i64 %j59), !dbg !163
  %pname = alloca i64, align 8, !dbg !163
  store i64 %tget60, ptr %pname, align 8, !dbg !163
    #dbg_declare(ptr %pname, !138, !DIExpression(), !164)
  %count61 = load i64, ptr %count, align 8, !dbg !163, !tbaa !8
  %gt = icmp sgt i64 %count61, 0, !dbg !163
  %gt.i64 = zext i1 %gt to i64, !dbg !163
  %cond62 = trunc i64 %gt.i64 to i1, !dbg !163
  br i1 %cond62, label %then63, label %else64, !dbg !163

else54:                                           ; preds = %while.body34
  br label %merge55, !dbg !165

merge55:                                          ; preds = %else54, %merge65
  %ifval71 = phi i64 [ %add70, %merge65 ], [ 0, %else54 ], !dbg !165
  %j72 = load i64, ptr %j, align 8, !dbg !161, !tbaa !8
  %add73 = add i64 %j72, 1, !dbg !161
  store i64 %add73, ptr %j, align 8, !dbg !161, !tbaa !8
  br label %while.cond33, !dbg !161

then63:                                           ; preds = %then53
  %providers66 = load i64, ptr %providers, align 8, !dbg !166, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 %providers66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !166
  %concat67 = call i64 @__vela_string_concat(i64 %concat, i64 %tget60), !dbg !166
  store i64 %concat67, ptr %providers, align 8, !dbg !166, !tbaa !8
  br label %merge65, !dbg !166

else64:                                           ; preds = %then53
  store i64 %tget60, ptr %providers, align 8, !dbg !167, !tbaa !8
  br label %merge65, !dbg !167

merge65:                                          ; preds = %else64, %then63
  %ifval68 = phi i64 [ %concat67, %then63 ], [ %tget60, %else64 ], !dbg !167
  %count69 = load i64, ptr %count, align 8, !dbg !165, !tbaa !8
  %add70 = add i64 %count69, 1, !dbg !165
  store i64 %add70, ptr %count, align 8, !dbg !165, !tbaa !8
  br label %merge55, !dbg !165

then78:                                           ; preds = %while.end35
  %cs81 = load i64, ptr %cs, align 8, !dbg !161, !tbaa !8
  %s.ptr82 = inttoptr i64 %cs81 to ptr, !dbg !161
  %field83 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 0, !dbg !161
  %conflict_names84 = load i64, ptr %field83, align 8, !dbg !161
  %call85 = call i64 @List.push(i64 %conflict_names84, i64 %tget), !dbg !161
  %cs86 = load i64, ptr %cs, align 8, !dbg !161, !tbaa !8
  %s.ptr87 = inttoptr i64 %cs86 to ptr, !dbg !161
  %field88 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 1, !dbg !161
  %conflict_providers = load i64, ptr %field88, align 8, !dbg !161
  %providers89 = load i64, ptr %providers, align 8, !dbg !161, !tbaa !8
  %call90 = call i64 @List.push(i64 %conflict_providers, i64 %providers89), !dbg !161
  %cs91 = load i64, ptr %cs, align 8, !dbg !161, !tbaa !8
  %s.ptr92 = inttoptr i64 %cs91 to ptr, !dbg !161
  %field93 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 2, !dbg !161
  %conflict_paths = load i64, ptr %field93, align 8, !dbg !161
  %call94 = call i64 @List.push(i64 %conflict_paths, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !161
  br label %merge80, !dbg !161

else79:                                           ; preds = %while.end35
  br label %merge80, !dbg !161

merge80:                                          ; preds = %else79, %then78
  %ifval95 = phi i64 [ %call94, %then78 ], [ 0, %else79 ], !dbg !161
  br label %merge32, !dbg !161
}

define i64 @resolve_capability(i64 %0, i64 %1, i64 %2) !dbg !168 {
entry:
  %conflict_cap = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %conflict_cap, align 8, !dbg !151
  %providers_csv = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %providers_csv, align 8, !dbg !151
  %choice = alloca i64, align 8, !dbg !151
  store i64 %2, ptr %choice, align 8, !dbg !151
  %choice1 = load i64, ptr %choice, align 8, !dbg !151, !tbaa !8
  %call = call i64 @len(i64 %choice1), !dbg !151
  %eq = icmp eq i64 %call, 0, !dbg !151
  %eq.i64 = zext i1 %eq to i64, !dbg !151
  %cond = trunc i64 %eq.i64 to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %providers_csv2 = load i64, ptr %providers_csv, align 8, !dbg !172, !tbaa !8
  %choice3 = load i64, ptr %choice, align 8, !dbg !172, !tbaa !8
  %call4 = call i64 @starts_at(i64 %providers_csv2, i64 %choice3, i64 0), !dbg !172
  %cond5 = trunc i64 %call4 to i1, !dbg !172
  br i1 %cond5, label %then6, label %else7, !dbg !172

then6:                                            ; preds = %merge
  %choice9 = load i64, ptr %choice, align 8, !dbg !172, !tbaa !8
  %call10 = call i64 @len(i64 %choice9), !dbg !172
  %providers_csv11 = load i64, ptr %providers_csv, align 8, !dbg !172, !tbaa !8
  %call12 = call i64 @len(i64 %providers_csv11), !dbg !172
  %eq13 = icmp eq i64 %call10, %call12, !dbg !172
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !172
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !172
  br i1 %cond15, label %then16, label %else17, !dbg !172

else7:                                            ; preds = %merge
  br label %merge8, !dbg !173

merge8:                                           ; preds = %else7, %merge27
  %ifval = phi i64 [ 0, %merge27 ], [ 0, %else7 ], !dbg !173
  %choice28 = load i64, ptr %choice, align 8, !dbg !174, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 %choice28), !dbg !174
  %search = alloca i64, align 8, !dbg !174
  store i64 %concat, ptr %search, align 8, !dbg !174
    #dbg_declare(ptr %search, !170, !DIExpression(), !175)
  %pos = alloca i64, align 8, !dbg !176
  store i64 0, ptr %pos, align 8, !dbg !176, !tbaa !8
    #dbg_declare(ptr %pos, !171, !DIExpression(), !177)
  br label %while.cond, !dbg !178

then16:                                           ; preds = %then6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !179

else17:                                           ; preds = %then6
  br label %merge18, !dbg !179

merge18:                                          ; preds = %else17
  %providers_csv19 = load i64, ptr %providers_csv, align 8, !dbg !179, !tbaa !8
  %choice20 = load i64, ptr %choice, align 8, !dbg !179, !tbaa !8
  %call21 = call i64 @len(i64 %choice20), !dbg !179
  %chr = call i64 @byte_at(i64 %providers_csv19, i64 %call21), !dbg !179
  %eq22 = icmp eq i64 %chr, 44, !dbg !179
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !179
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !179
  br i1 %cond24, label %then25, label %else26, !dbg !179

then25:                                           ; preds = %merge18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !173

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !173

merge27:                                          ; preds = %else26
  br label %merge8, !dbg !173

while.cond:                                       ; preds = %merge39, %merge8
  %pos29 = load i64, ptr %pos, align 8, !dbg !178, !tbaa !8
  %providers_csv30 = load i64, ptr %providers_csv, align 8, !dbg !178, !tbaa !8
  %call31 = call i64 @len(i64 %providers_csv30), !dbg !178
  %lt = icmp slt i64 %pos29, %call31, !dbg !178
  %lt.i64 = zext i1 %lt to i64, !dbg !178
  %cond32 = trunc i64 %lt.i64 to i1, !dbg !178
  br i1 %cond32, label %while.body, label %while.end, !dbg !178

while.body:                                       ; preds = %while.cond
  %providers_csv33 = load i64, ptr %providers_csv, align 8, !dbg !178, !tbaa !8
  %pos34 = load i64, ptr %pos, align 8, !dbg !178, !tbaa !8
  %call35 = call i64 @starts_at(i64 %providers_csv33, i64 %concat, i64 %pos34), !dbg !178
  %cond36 = trunc i64 %call35 to i1, !dbg !178
  br i1 %cond36, label %then37, label %else38, !dbg !178

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !180

then37:                                           ; preds = %while.body
  %pos40 = load i64, ptr %pos, align 8, !dbg !178, !tbaa !8
  %call41 = call i64 @List.len(i64 %concat), !dbg !178
  %add = add i64 %pos40, %call41, !dbg !178
  %providers_csv42 = load i64, ptr %providers_csv, align 8, !dbg !178, !tbaa !8
  %call43 = call i64 @len(i64 %providers_csv42), !dbg !178
  %eq44 = icmp eq i64 %add, %call43, !dbg !178
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !178
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !178
  br i1 %cond46, label %then47, label %else48, !dbg !178

else38:                                           ; preds = %while.body
  br label %merge39, !dbg !181

merge39:                                          ; preds = %else38, %merge60
  %ifval61 = phi i64 [ 0, %merge60 ], [ 0, %else38 ], !dbg !181
  %pos62 = load i64, ptr %pos, align 8, !dbg !182, !tbaa !8
  %add63 = add i64 %pos62, 1, !dbg !182
  store i64 %add63, ptr %pos, align 8, !dbg !182, !tbaa !8
  br label %while.cond, !dbg !182

then47:                                           ; preds = %then37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !183

else48:                                           ; preds = %then37
  br label %merge49, !dbg !183

merge49:                                          ; preds = %else48
  %providers_csv50 = load i64, ptr %providers_csv, align 8, !dbg !183, !tbaa !8
  %pos51 = load i64, ptr %pos, align 8, !dbg !183, !tbaa !8
  %call52 = call i64 @List.len(i64 %concat), !dbg !183
  %add53 = add i64 %pos51, %call52, !dbg !183
  %chr54 = call i64 @byte_at(i64 %providers_csv50, i64 %add53), !dbg !183
  %eq55 = icmp eq i64 %chr54, 44, !dbg !183
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !183
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !183
  br i1 %cond57, label %then58, label %else59, !dbg !183

then58:                                           ; preds = %merge49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !181

else59:                                           ; preds = %merge49
  br label %merge60, !dbg !181

merge60:                                          ; preds = %else59
  br label %merge39, !dbg !181
}

define i64 @validate_variant_selection(i64 %0) !dbg !184 {
entry:
  %sel = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %sel, align 8, !dbg !180
  %sel1 = load i64, ptr %sel, align 8, !dbg !180, !tbaa !8
  %s.ptr = inttoptr i64 %sel1 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !180
  %package_name = load i64, ptr %field, align 8, !dbg !180
  %call = call i64 @len(i64 %package_name), !dbg !180
  %eq = icmp eq i64 %call, 0, !dbg !180
  %eq.i64 = zext i1 %eq to i64, !dbg !180
  %cond = trunc i64 %eq.i64 to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), !dbg !185

else:                                             ; preds = %entry
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %sel2 = load i64, ptr %sel, align 8, !dbg !185, !tbaa !8
  %s.ptr3 = inttoptr i64 %sel2 to ptr, !dbg !185
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !185
  %version = load i64, ptr %field4, align 8, !dbg !185
  %call5 = call i64 @len(i64 %version), !dbg !185
  %eq6 = icmp eq i64 %call5, 0, !dbg !185
  %eq.i647 = zext i1 %eq6 to i64, !dbg !185
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !185
  br i1 %cond8, label %then9, label %else10, !dbg !185

then9:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !186

else10:                                           ; preds = %merge
  br label %merge11, !dbg !186

merge11:                                          ; preds = %else10
  %sel12 = load i64, ptr %sel, align 8, !dbg !186, !tbaa !8
  %s.ptr13 = inttoptr i64 %sel12 to ptr, !dbg !186
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !186
  %target = load i64, ptr %field14, align 8, !dbg !186
  %call15 = call i64 @len(i64 %target), !dbg !186
  %eq16 = icmp eq i64 %call15, 0, !dbg !186
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !186
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !186
  br i1 %cond18, label %then19, label %else20, !dbg !186

then19:                                           ; preds = %merge11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !187

else20:                                           ; preds = %merge11
  br label %merge21, !dbg !187

merge21:                                          ; preds = %else20
  %sel22 = load i64, ptr %sel, align 8, !dbg !187, !tbaa !8
  %s.ptr23 = inttoptr i64 %sel22 to ptr, !dbg !187
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !187
  %selected_variant = load i64, ptr %field24, align 8, !dbg !187
  %lt = icmp slt i64 %selected_variant, -1, !dbg !187
  %lt.i64 = zext i1 %lt to i64, !dbg !187
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !187
  br i1 %cond25, label %then26, label %else27, !dbg !187

then26:                                           ; preds = %merge21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !188

else27:                                           ; preds = %merge21
  br label %merge28, !dbg !188

merge28:                                          ; preds = %else27
  %sel29 = load i64, ptr %sel, align 8, !dbg !188, !tbaa !8
  %s.ptr30 = inttoptr i64 %sel29 to ptr, !dbg !188
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !188
  %match_quality = load i64, ptr %field31, align 8, !dbg !188
  %lt32 = icmp slt i64 %match_quality, -1, !dbg !188
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !188
  %cond34 = trunc i64 %lt.i6433 to i1, !dbg !188
  br i1 %cond34, label %then35, label %else36, !dbg !188

then35:                                           ; preds = %merge28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !189

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !189

merge37:                                          ; preds = %else36
  %sel38 = load i64, ptr %sel, align 8, !dbg !189, !tbaa !8
  %s.ptr39 = inttoptr i64 %sel38 to ptr, !dbg !189
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !189
  %match_quality41 = load i64, ptr %field40, align 8, !dbg !189
  %gt = icmp sgt i64 %match_quality41, 2, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond42 = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond42, label %then43, label %else44, !dbg !189

then43:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !190

else44:                                           ; preds = %merge37
  br label %merge45, !dbg !190

merge45:                                          ; preds = %else44
  %sel46 = load i64, ptr %sel, align 8, !dbg !190, !tbaa !8
  %s.ptr47 = inttoptr i64 %sel46 to ptr, !dbg !190
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !190
  %selected_variant49 = load i64, ptr %field48, align 8, !dbg !190
  %eq50 = icmp eq i64 %selected_variant49, -1, !dbg !190
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !190
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !190
  br i1 %cond52, label %then53, label %else54, !dbg !190

then53:                                           ; preds = %merge45
  %sel56 = load i64, ptr %sel, align 8, !dbg !190, !tbaa !8
  %s.ptr57 = inttoptr i64 %sel56 to ptr, !dbg !190
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 4, !dbg !190
  %match_quality59 = load i64, ptr %field58, align 8, !dbg !190
  %ge = icmp sge i64 %match_quality59, 0, !dbg !190
  %ge.i64 = zext i1 %ge to i64, !dbg !190
  %cond60 = trunc i64 %ge.i64 to i1, !dbg !190
  br i1 %cond60, label %then61, label %else62, !dbg !190

else54:                                           ; preds = %merge45
  br label %merge55, !dbg !191

merge55:                                          ; preds = %else54, %merge63
  %ifval = phi i64 [ 0, %merge63 ], [ 0, %else54 ], !dbg !191
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), !dbg !192

then61:                                           ; preds = %then53
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !191

else62:                                           ; preds = %then53
  br label %merge63, !dbg !191

merge63:                                          ; preds = %else62
  br label %merge55, !dbg !191
}

define i64 @format_conflict_report(i64 %0) !dbg !193 {
entry:
  %cs = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %cs, align 8, !dbg !192
  %cs1 = load i64, ptr %cs, align 8, !dbg !192, !tbaa !8
  %s.ptr = inttoptr i64 %cs1 to ptr, !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !192
  %conflict_names = load i64, ptr %field, align 8, !dbg !192
  %call = call i64 @List.len(i64 %conflict_names), !dbg !192
  %eq = icmp eq i64 %call, 0, !dbg !192
  %eq.i64 = zext i1 %eq to i64, !dbg !192
  %cond = trunc i64 %eq.i64 to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !199

else:                                             ; preds = %entry
  br label %merge, !dbg !199

merge:                                            ; preds = %else
  %out = alloca i64, align 8, !dbg !200
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !200, !tbaa !8
    #dbg_declare(ptr %out, !195, !DIExpression(), !201)
  %i = alloca i64, align 8, !dbg !202
  store i64 0, ptr %i, align 8, !dbg !202, !tbaa !8
    #dbg_declare(ptr %i, !196, !DIExpression(), !203)
  br label %while.cond, !dbg !204

while.cond:                                       ; preds = %while.body, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !204, !tbaa !8
  %cs3 = load i64, ptr %cs, align 8, !dbg !204, !tbaa !8
  %s.ptr4 = inttoptr i64 %cs3 to ptr, !dbg !204
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !204
  %conflict_names6 = load i64, ptr %field5, align 8, !dbg !204
  %call7 = call i64 @List.len(i64 %conflict_names6), !dbg !204
  %lt = icmp slt i64 %i2, %call7, !dbg !204
  %lt.i64 = zext i1 %lt to i64, !dbg !204
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !204
  br i1 %cond8, label %while.body, label %while.end, !dbg !204

while.body:                                       ; preds = %while.cond
  %cs9 = load i64, ptr %cs, align 8, !dbg !205, !tbaa !8
  %s.ptr10 = inttoptr i64 %cs9 to ptr, !dbg !205
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !205
  %conflict_names12 = load i64, ptr %field11, align 8, !dbg !205
  %i13 = load i64, ptr %i, align 8, !dbg !205, !tbaa !8
  %tget = call i64 @__typed_list_get_8(i64 %conflict_names12, i64 %i13), !dbg !205
  %name = alloca i64, align 8, !dbg !205
  store i64 %tget, ptr %name, align 8, !dbg !205
    #dbg_declare(ptr %name, !197, !DIExpression(), !206)
  %cs14 = load i64, ptr %cs, align 8, !dbg !207, !tbaa !8
  %s.ptr15 = inttoptr i64 %cs14 to ptr, !dbg !207
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !207
  %conflict_providers = load i64, ptr %field16, align 8, !dbg !207
  %i17 = load i64, ptr %i, align 8, !dbg !207, !tbaa !8
  %tget18 = call i64 @__typed_list_get_8(i64 %conflict_providers, i64 %i17), !dbg !207
  %prov = alloca i64, align 8, !dbg !207
  store i64 %tget18, ptr %prov, align 8, !dbg !207
    #dbg_declare(ptr %prov, !198, !DIExpression(), !208)
  %out19 = load i64, ptr %out, align 8, !dbg !209, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 %out19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !209
  %concat20 = call i64 @__vela_string_concat(i64 %concat, i64 %tget), !dbg !209
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !209
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 %tget18), !dbg !209
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !209
  store i64 %concat23, ptr %out, align 8, !dbg !209, !tbaa !8
  %i24 = load i64, ptr %i, align 8, !dbg !210, !tbaa !8
  %add = add i64 %i24, 1, !dbg !210
  store i64 %add, ptr %i, align 8, !dbg !210, !tbaa !8
  br label %while.cond, !dbg !210

while.end:                                        ; preds = %while.cond
  %out25 = load i64, ptr %out, align 8, !dbg !211, !tbaa !8
  ret i64 %out25, !dbg !211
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
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 7, column: 39, scope: !2)
!13 = !DILocation(line: 8, column: 5, scope: !2)
!14 = !DILocation(line: 8, scope: !2)
!15 = !DILocation(line: 9, column: 5, scope: !2)
!16 = !DILocation(line: 13, column: 5, scope: !2)
!17 = !DILocation(line: 10, column: 38, scope: !2)
!18 = !DILocation(line: 11, column: 11, scope: !2)
!19 = distinct !DISubprogram(name: "new_package_variants", linkageName: "new_package_variants", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 62, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "create_variant_result", linkageName: "create_variant_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 75, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "new_capability_set", linkageName: "new_capability_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 90, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "new_conflict_set", linkageName: "new_conflict_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 98, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "new_variant_selection", linkageName: "new_variant_selection", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 106, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "is_valid_os", linkageName: "is_valid_os", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 117, column: 24, scope: !29)
!31 = !DILocation(line: 118, column: 24, scope: !29)
!32 = !DILocation(line: 119, column: 26, scope: !29)
!33 = !DILocation(line: 120, column: 23, scope: !29)
!34 = !DILocation(line: 121, column: 5, scope: !29)
!35 = distinct !DISubprogram(name: "is_valid_arch", linkageName: "is_valid_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 125, column: 27, scope: !35)
!37 = !DILocation(line: 126, column: 28, scope: !35)
!38 = !DILocation(line: 127, column: 28, scope: !35)
!39 = !DILocation(line: 128, column: 24, scope: !35)
!40 = !DILocation(line: 129, column: 27, scope: !35)
!41 = !DILocation(line: 130, column: 5, scope: !35)
!42 = distinct !DISubprogram(name: "is_libc_compatible", linkageName: "is_libc_compatible", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 134, column: 32, scope: !42)
!44 = !DILocation(line: 135, column: 30, scope: !42)
!45 = !DILocation(line: 136, column: 31, scope: !42)
!46 = !DILocation(line: 138, column: 34, scope: !42)
!47 = !DILocation(line: 140, column: 29, scope: !42)
!48 = !DILocation(line: 141, column: 30, scope: !42)
!49 = !DILocation(line: 142, column: 5, scope: !42)
!50 = distinct !DISubprogram(name: "format_variant_target", linkageName: "format_variant_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 146, column: 26, scope: !50)
!52 = !DILocation(line: 147, column: 5, scope: !50)
!53 = distinct !DISubprogram(name: "parse_variant_target", linkageName: "parse_variant_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57, !58, !59, !60}
!55 = !DILocalVariable(name: "parts", scope: !53, file: !1, line: 151, type: !7)
!56 = !DILocalVariable(name: "os", scope: !53, file: !1, line: 152, type: !7)
!57 = !DILocalVariable(name: "arch_start", scope: !53, file: !1, line: 157, type: !7)
!58 = !DILocalVariable(name: "arch", scope: !53, file: !1, line: 160, type: !7)
!59 = !DILocalVariable(name: "libc", scope: !53, file: !1, line: 167, type: !7)
!60 = !DILocalVariable(name: "libc_start", scope: !53, file: !1, line: 169, type: !7)
!61 = !DILocation(line: 151, column: 5, scope: !53)
!62 = !DILocation(line: 151, scope: !53)
!63 = !DILocation(line: 152, column: 5, scope: !53)
!64 = !DILocation(line: 152, scope: !53)
!65 = !DILocation(line: 153, column: 44, scope: !53)
!66 = !DILocation(line: 154, column: 58, scope: !53)
!67 = !DILocation(line: 155, column: 60, scope: !53)
!68 = !DILocation(line: 156, column: 57, scope: !53)
!69 = !DILocation(line: 157, column: 5, scope: !53)
!70 = !DILocation(line: 157, scope: !53)
!71 = !DILocation(line: 158, column: 34, scope: !53)
!72 = !DILocation(line: 160, column: 5, scope: !53)
!73 = !DILocation(line: 160, scope: !53)
!74 = !DILocation(line: 161, column: 55, scope: !53)
!75 = !DILocation(line: 162, column: 72, scope: !53)
!76 = !DILocation(line: 163, column: 72, scope: !53)
!77 = !DILocation(line: 164, column: 68, scope: !53)
!78 = !DILocation(line: 165, column: 71, scope: !53)
!79 = !DILocation(line: 167, column: 5, scope: !53)
!80 = !DILocation(line: 167, scope: !53)
!81 = !DILocation(line: 169, column: 9, scope: !53)
!82 = !DILocation(line: 169, scope: !53)
!83 = !DILocation(line: 173, column: 77, scope: !53)
!84 = !DILocation(line: 177, column: 5, scope: !53)
!85 = !DILocation(line: 171, column: 62, scope: !53)
!86 = !DILocation(line: 172, column: 77, scope: !53)
!87 = distinct !DISubprogram(name: "get_source_fallback", linkageName: "get_source_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89}
!89 = !DILocalVariable(name: "i", scope: !87, file: !1, line: 181, type: !7)
!90 = !DILocation(line: 181, column: 5, scope: !87)
!91 = !DILocation(line: 181, scope: !87)
!92 = !DILocation(line: 182, column: 5, scope: !87)
!93 = !DILocation(line: 186, column: 5, scope: !87)
!94 = !DILocation(line: 183, column: 38, scope: !87)
!95 = !DILocation(line: 184, column: 11, scope: !87)
!96 = distinct !DISubprogram(name: "select_variant", linkageName: "select_variant", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99, !100, !101}
!98 = !DILocalVariable(name: "tgt", scope: !96, file: !1, line: 190, type: !7)
!99 = !DILocalVariable(name: "sel", scope: !96, file: !1, line: 191, type: !7)
!100 = !DILocalVariable(name: "i", scope: !96, file: !1, line: 194, type: !7)
!101 = !DILocalVariable(name: "src", scope: !96, file: !1, line: 228, type: !7)
!102 = !DILocation(line: 190, column: 5, scope: !96)
!103 = !DILocation(line: 190, scope: !96)
!104 = !DILocation(line: 191, column: 5, scope: !96)
!105 = !DILocation(line: 191, scope: !96)
!106 = !DILocation(line: 192, column: 30, scope: !96)
!107 = !DILocation(line: 194, column: 5, scope: !96)
!108 = !DILocation(line: 194, scope: !96)
!109 = !DILocation(line: 195, column: 5, scope: !96)
!110 = !DILocation(line: 211, column: 7, scope: !96)
!111 = !DILocation(line: 212, column: 5, scope: !96)
!112 = !DILocation(line: 203, column: 25, scope: !96)
!113 = !DILocation(line: 208, column: 11, scope: !96)
!114 = !DILocation(line: 200, column: 46, scope: !96)
!115 = !DILocation(line: 201, column: 43, scope: !96)
!116 = !DILocation(line: 202, column: 43, scope: !96)
!117 = !DILocation(line: 228, column: 5, scope: !96)
!118 = !DILocation(line: 228, scope: !96)
!119 = !DILocation(line: 220, column: 25, scope: !96)
!120 = !DILocation(line: 225, column: 11, scope: !96)
!121 = !DILocation(line: 217, column: 46, scope: !96)
!122 = !DILocation(line: 218, column: 43, scope: !96)
!123 = !DILocation(line: 219, column: 43, scope: !96)
!124 = !DILocation(line: 230, column: 30, scope: !96)
!125 = !DILocation(line: 231, column: 27, scope: !96)
!126 = !DILocation(line: 232, column: 27, scope: !96)
!127 = !DILocation(line: 234, column: 5, scope: !96)
!128 = distinct !DISubprogram(name: "detect_capability_conflicts", linkageName: "detect_capability_conflicts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132, !133, !134, !135, !136, !137, !138}
!130 = !DILocalVariable(name: "cs", scope: !128, file: !1, line: 238, type: !7)
!131 = !DILocalVariable(name: "i", scope: !128, file: !1, line: 239, type: !7)
!132 = !DILocalVariable(name: "cap_name", scope: !128, file: !1, line: 241, type: !7)
!133 = !DILocalVariable(name: "already", scope: !128, file: !1, line: 242, type: !7)
!134 = !DILocalVariable(name: "k", scope: !128, file: !1, line: 243, type: !7)
!135 = !DILocalVariable(name: "providers", scope: !128, file: !1, line: 249, type: !7)
!136 = !DILocalVariable(name: "count", scope: !128, file: !1, line: 250, type: !7)
!137 = !DILocalVariable(name: "j", scope: !128, file: !1, line: 251, type: !7)
!138 = !DILocalVariable(name: "pname", scope: !128, file: !1, line: 254, type: !7)
!139 = !DILocation(line: 238, column: 5, scope: !128)
!140 = !DILocation(line: 238, scope: !128)
!141 = !DILocation(line: 239, column: 5, scope: !128)
!142 = !DILocation(line: 239, scope: !128)
!143 = !DILocation(line: 240, column: 5, scope: !128)
!144 = !DILocation(line: 241, column: 9, scope: !128)
!145 = !DILocation(line: 241, scope: !128)
!146 = !DILocation(line: 242, column: 9, scope: !128)
!147 = !DILocation(line: 242, scope: !128)
!148 = !DILocation(line: 243, column: 9, scope: !128)
!149 = !DILocation(line: 243, scope: !128)
!150 = !DILocation(line: 244, column: 9, scope: !128)
!151 = !DILocation(line: 272, column: 5, scope: !128)
!152 = !DILocation(line: 246, column: 15, scope: !128)
!153 = !DILocation(line: 245, column: 59, scope: !128)
!154 = !DILocation(line: 249, column: 13, scope: !128)
!155 = !DILocation(line: 249, scope: !128)
!156 = !DILocation(line: 250, column: 13, scope: !128)
!157 = !DILocation(line: 250, scope: !128)
!158 = !DILocation(line: 251, column: 13, scope: !128)
!159 = !DILocation(line: 251, scope: !128)
!160 = !DILocation(line: 252, column: 13, scope: !128)
!161 = !DILocation(line: 262, column: 19, scope: !128)
!162 = !DILocation(line: 270, column: 11, scope: !128)
!163 = !DILocation(line: 254, column: 21, scope: !128)
!164 = !DILocation(line: 254, scope: !128)
!165 = !DILocation(line: 260, column: 27, scope: !128)
!166 = !DILocation(line: 256, column: 35, scope: !128)
!167 = !DILocation(line: 258, column: 35, scope: !128)
!168 = distinct !DISubprogram(name: "resolve_capability", linkageName: "resolve_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170, !171}
!170 = !DILocalVariable(name: "search", scope: !168, file: !1, line: 281, type: !7)
!171 = !DILocalVariable(name: "pos", scope: !168, file: !1, line: 282, type: !7)
!172 = !DILocation(line: 276, column: 28, scope: !168)
!173 = !DILocation(line: 279, column: 48, scope: !168)
!174 = !DILocation(line: 281, column: 5, scope: !168)
!175 = !DILocation(line: 281, scope: !168)
!176 = !DILocation(line: 282, column: 5, scope: !168)
!177 = !DILocation(line: 282, scope: !168)
!178 = !DILocation(line: 283, column: 5, scope: !168)
!179 = !DILocation(line: 278, column: 50, scope: !168)
!180 = !DILocation(line: 290, column: 5, scope: !168)
!181 = !DILocation(line: 286, column: 58, scope: !168)
!182 = !DILocation(line: 288, column: 13, scope: !168)
!183 = !DILocation(line: 285, column: 60, scope: !168)
!184 = distinct !DISubprogram(name: "validate_variant_selection", linkageName: "validate_variant_selection", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!185 = !DILocation(line: 294, column: 38, scope: !184)
!186 = !DILocation(line: 295, column: 33, scope: !184)
!187 = !DILocation(line: 296, column: 32, scope: !184)
!188 = !DILocation(line: 297, column: 36, scope: !184)
!189 = !DILocation(line: 298, column: 33, scope: !184)
!190 = !DILocation(line: 299, column: 32, scope: !184)
!191 = !DILocation(line: 301, column: 37, scope: !184)
!192 = !DILocation(line: 303, column: 5, scope: !184)
!193 = distinct !DISubprogram(name: "format_conflict_report", linkageName: "format_conflict_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197, !198}
!195 = !DILocalVariable(name: "out", scope: !193, file: !1, line: 308, type: !7)
!196 = !DILocalVariable(name: "i", scope: !193, file: !1, line: 309, type: !7)
!197 = !DILocalVariable(name: "name", scope: !193, file: !1, line: 311, type: !7)
!198 = !DILocalVariable(name: "prov", scope: !193, file: !1, line: 312, type: !7)
!199 = !DILocation(line: 307, column: 39, scope: !193)
!200 = !DILocation(line: 308, column: 5, scope: !193)
!201 = !DILocation(line: 308, scope: !193)
!202 = !DILocation(line: 309, column: 5, scope: !193)
!203 = !DILocation(line: 309, scope: !193)
!204 = !DILocation(line: 310, column: 5, scope: !193)
!205 = !DILocation(line: 311, column: 9, scope: !193)
!206 = !DILocation(line: 311, scope: !193)
!207 = !DILocation(line: 312, column: 9, scope: !193)
!208 = !DILocation(line: 312, scope: !193)
!209 = !DILocation(line: 313, column: 13, scope: !193)
!210 = !DILocation(line: 314, column: 11, scope: !193)
!211 = !DILocation(line: 316, column: 5, scope: !193)
