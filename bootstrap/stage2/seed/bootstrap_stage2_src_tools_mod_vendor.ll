; ModuleID = 'bootstrap/stage2/src/tools/mod/vendor.vl'
source_filename = "bootstrap/stage2/src/tools/mod/vendor.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vendor/\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vendor/\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.7 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"package name is required\00" }>
@.vstr.8 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"version is required\00" }>
@.vstr.9 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"invalid checksum format\00" }>
@.vstr.10 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"duplicate entry: \00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"missing checksum for \00" }>
@.vstr.14 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"checksum mismatch for \00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid checksum for \00" }>
@.vstr.17 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"m.pkg_names[i]}\00" }>
@.vstr.18 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"checksum mismatch for \00" }>
@.vstr.19 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"m.pkg_names[i]}\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"https://registry.vela.dev\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"public\00" }>
@.vstr.23 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"package not vendored: \00" }>
@.vstr.24 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"package not vendored: \00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"overrides not allowed by policy\00" }>
@.vstr.27 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"override reason is required\00" }>
@.vstr.28 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"override package name is required\00" }>
@.vstr.29 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"override local path is required\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"override target not found: \00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"mirror name is required\00" }>
@.vstr.35 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"mirror url is required\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"://\00" }>
@.vstr.37 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"mirror url must contain protocol\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"versions length mismatch\00" }>
@.vstr.40 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"checksums length mismatch\00" }>
@.vstr.41 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"source_urls length mismatch\00" }>
@.vstr.42 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"local_paths length mismatch\00" }>
@.vstr.43 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vendored flags length mismatch\00" }>
@.vstr.44 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"empty package name at index\00" }>
@.vstr.45 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"empty version at index\00" }>
@.vstr.46 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"duplicate package name\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Vendor Report\0A\00" }>
@.vstr.49 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Directory: \00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.51 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Entries: \00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Size: \00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.55 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Warnings: \00" }>
@.vstr.56 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"result.warnings.len()}\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.58 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Errors: \00" }>
@.vstr.59 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"result.errors.len()}\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.61 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Status: OK\0A\00" }>
@.vstr.62 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Status: FAILED\0A\00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.64 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"m.pkg_names[i]}\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.66 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"m.pkg_versions[i]}\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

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
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13
    #dbg_declare(ptr %i, !6, !DIExpression(), !14)
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !15
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !15
  %call14 = call i64 @len(i64 %v.i6413), !dbg !15
  %needle15 = load ptr, ptr %needle, align 8, !dbg !15
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !15
  %call17 = call i64 @len(i64 %v.i6416), !dbg !15
  %sub = sub i64 %call14, %call17, !dbg !15
  %add = add i64 %sub, 1, !dbg !15
  %limit = alloca i64, align 8, !dbg !15
  store i64 %add, ptr %limit, align 8, !dbg !15
    #dbg_declare(ptr %limit, !8, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge54, %merge11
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
  %ok50 = load i64, ptr %ok, align 8, !dbg !24
  %cond51 = trunc i64 %ok50 to i1, !dbg !24
  br i1 %cond51, label %then52, label %else53, !dbg !24

then42:                                           ; preds = %while.body23
  store i64 0, ptr %ok, align 8, !dbg !25
  %needle45 = load ptr, ptr %needle, align 8, !dbg !26
  %v.i6446 = ptrtoint ptr %needle45 to i64, !dbg !26
  %call47 = call i64 @len(i64 %v.i6446), !dbg !26
  store i64 %call47, ptr %j, align 8, !dbg !26
  br label %merge44, !dbg !26

else43:                                           ; preds = %while.body23
  br label %merge44, !dbg !26

merge44:                                          ; preds = %else43, %then42
  %ifval = phi i64 [ %call47, %then42 ], [ 0, %else43 ], !dbg !26
  %j48 = load i64, ptr %j, align 8, !dbg !24
  %add49 = add i64 %j48, 1, !dbg !24
  store i64 %add49, ptr %j, align 8, !dbg !24
  br label %while.cond22, !dbg !24

then52:                                           ; preds = %while.end24
  ret i1 true, !dbg !27

else53:                                           ; preds = %while.end24
  br label %merge54, !dbg !27

merge54:                                          ; preds = %else53
  %i55 = load i64, ptr %i, align 8, !dbg !28
  %add56 = add i64 %i55, 1, !dbg !28
  store i64 %add56, ptr %i, align 8, !dbg !28
  br label %while.cond, !dbg !28
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i1 @is_hex_char(i64 %0) !dbg !29 {
entry:
  %b = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %b, align 8, !dbg !23
  %b1 = load i64, ptr %b, align 8, !dbg !23
  %ge = icmp sge i64 %b1, 48, !dbg !23
  %ge.i64 = zext i1 %ge to i64, !dbg !23
  %cond = trunc i64 %ge.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !23
  %le = icmp sle i64 %b2, 57, !dbg !23
  %le.i64 = zext i1 %le to i64, !dbg !23
  %cond3 = trunc i64 %le.i64 to i1, !dbg !23
  br i1 %cond3, label %then4, label %else5, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !30
  %b7 = load i64, ptr %b, align 8, !dbg !30
  %ge8 = icmp sge i64 %b7, 97, !dbg !30
  %ge.i649 = zext i1 %ge8 to i64, !dbg !30
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !30
  br i1 %cond10, label %then11, label %else12, !dbg !30

then4:                                            ; preds = %then
  ret i1 true, !dbg !30

else5:                                            ; preds = %then
  br label %merge6, !dbg !30

merge6:                                           ; preds = %else5
  br label %merge, !dbg !30

then11:                                           ; preds = %merge
  %b14 = load i64, ptr %b, align 8, !dbg !30
  %le15 = icmp sle i64 %b14, 102, !dbg !30
  %le.i6416 = zext i1 %le15 to i64, !dbg !30
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !30
  br i1 %cond17, label %then18, label %else19, !dbg !30

else12:                                           ; preds = %merge
  br label %merge13, !dbg !31

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !31
  %b22 = load i64, ptr %b, align 8, !dbg !31
  %ge23 = icmp sge i64 %b22, 65, !dbg !31
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !31
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !31
  br i1 %cond25, label %then26, label %else27, !dbg !31

then18:                                           ; preds = %then11
  ret i1 true, !dbg !31

else19:                                           ; preds = %then11
  br label %merge20, !dbg !31

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !31

then26:                                           ; preds = %merge13
  %b29 = load i64, ptr %b, align 8, !dbg !31
  %le30 = icmp sle i64 %b29, 70, !dbg !31
  %le.i6431 = zext i1 %le30 to i64, !dbg !31
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !31
  br i1 %cond32, label %then33, label %else34, !dbg !31

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !32

merge28:                                          ; preds = %else27, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else27 ], !dbg !32
  ret i1 false, !dbg !33

then33:                                           ; preds = %then26
  ret i1 true, !dbg !32

else34:                                           ; preds = %then26
  br label %merge35, !dbg !32

merge35:                                          ; preds = %else34
  br label %merge28, !dbg !32
}

define i64 @VendorEntry.__field_get_package_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %package_name, !dbg !33
}

define i64 @VendorEntry.__field_set_package_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorEntry.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  %version = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %version, !dbg !33
}

define i64 @VendorEntry.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorEntry.__field_get_checksum(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  %checksum = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %checksum, !dbg !33
}

define i64 @VendorEntry.__field_set_checksum(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorEntry.__field_get_source_url(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  %source_url = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %source_url, !dbg !33
}

define i64 @VendorEntry.__field_set_source_url(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorEntry.__field_get_local_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !33
  %local_path = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %local_path, !dbg !33
}

define i64 @VendorEntry.__field_set_local_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorEntry.__field_get_vendored(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !33
  %vendored = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %vendored, !dbg !33
}

define i64 @VendorEntry.__field_set_vendored(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_pkg_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  %pkg_names = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %pkg_names, !dbg !33
}

define i64 @VendorManifest.__field_set_pkg_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_pkg_versions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  %pkg_versions = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %pkg_versions, !dbg !33
}

define i64 @VendorManifest.__field_set_pkg_versions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_pkg_checksums(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  %pkg_checksums = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %pkg_checksums, !dbg !33
}

define i64 @VendorManifest.__field_set_pkg_checksums(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_pkg_source_urls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  %pkg_source_urls = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %pkg_source_urls, !dbg !33
}

define i64 @VendorManifest.__field_set_pkg_source_urls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_pkg_local_paths(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !33
  %pkg_local_paths = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %pkg_local_paths, !dbg !33
}

define i64 @VendorManifest.__field_set_pkg_local_paths(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_pkg_vendored(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !33
  %pkg_vendored = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %pkg_vendored, !dbg !33
}

define i64 @VendorManifest.__field_set_pkg_vendored(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_vendor_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !33
  %vendor_dir = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %vendor_dir, !dbg !33
}

define i64 @VendorManifest.__field_set_vendor_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_total_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !33
  %total_size = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %total_size, !dbg !33
}

define i64 @VendorManifest.__field_set_total_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorManifest.__field_get_entry_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !33
  %entry_count = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %entry_count, !dbg !33
}

define i64 @VendorManifest.__field_set_entry_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @MirrorConfig.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  %name = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %name, !dbg !33
}

define i64 @MirrorConfig.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @MirrorConfig.__field_get_url(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  %url = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %url, !dbg !33
}

define i64 @MirrorConfig.__field_set_url(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @MirrorConfig.__field_get_is_default(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  %is_default = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %is_default, !dbg !33
}

define i64 @MirrorConfig.__field_set_is_default(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @MirrorConfig.__field_get_verify_transparency(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  %verify_transparency = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %verify_transparency, !dbg !33
}

define i64 @MirrorConfig.__field_set_verify_transparency(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @RegistryPolicy.__field_get_allow_registries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  %allow_registries = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %allow_registries, !dbg !33
}

define i64 @RegistryPolicy.__field_set_allow_registries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @RegistryPolicy.__field_get_require_vendored(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  %require_vendored = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %require_vendored, !dbg !33
}

define i64 @RegistryPolicy.__field_set_require_vendored(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @RegistryPolicy.__field_get_allow_overrides(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  %allow_overrides = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %allow_overrides, !dbg !33
}

define i64 @RegistryPolicy.__field_set_allow_overrides(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @RegistryPolicy.__field_get_block_public(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  %block_public = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %block_public, !dbg !33
}

define i64 @RegistryPolicy.__field_set_block_public(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorOverride.__field_get_package_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %package_name, !dbg !33
}

define i64 @VendorOverride.__field_set_package_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorOverride.__field_get_local_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  %local_path = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %local_path, !dbg !33
}

define i64 @VendorOverride.__field_set_local_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorOverride.__field_get_checksum(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  %checksum = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %checksum, !dbg !33
}

define i64 @VendorOverride.__field_set_checksum(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorOverride.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  %reason = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %reason, !dbg !33
}

define i64 @VendorOverride.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorResult.__field_get_vendor_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  %vendor_dir = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %vendor_dir, !dbg !33
}

define i64 @VendorResult.__field_set_vendor_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorResult.__field_get_entry_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  %entry_count = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %entry_count, !dbg !33
}

define i64 @VendorResult.__field_set_entry_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorResult.__field_get_total_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  %total_size = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %total_size, !dbg !33
}

define i64 @VendorResult.__field_set_total_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorResult.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %warnings, !dbg !33
}

define i64 @VendorResult.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorResult.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !33
  %errors = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %errors, !dbg !33
}

define i64 @VendorResult.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define i64 @VendorResult.__field_get_success(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !33
  %success = load i64, ptr %f.ptr, align 8, !dbg !33
  ret i64 %success, !dbg !33
}

define i64 @VendorResult.__field_set_success(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !33
  store i64 %1, ptr %f.ptr, align 8, !dbg !33
  ret i64 0, !dbg !33
}

define ptr @create_vendor_result() !dbg !34 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !35
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !35
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !35
  store i64 0, ptr %field1, align 8, !dbg !35
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !35
  store i64 0, ptr %field2, align 8, !dbg !35
  %call = call i64 @List.new(), !dbg !35
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !35
  store i64 %call, ptr %field3, align 8, !dbg !35
  %call4 = call i64 @List.new(), !dbg !35
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !35
  store i64 %call4, ptr %field5, align 8, !dbg !35
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !35
  store i64 1, ptr %field6, align 8, !dbg !35
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !35
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @create_vendor_manifest() !dbg !36 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %call = call i64 @List.new(), !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %call, ptr %field, align 8, !dbg !37
  %call1 = call i64 @List.new(), !dbg !37
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 %call1, ptr %field2, align 8, !dbg !37
  %call3 = call i64 @List.new(), !dbg !37
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %call3, ptr %field4, align 8, !dbg !37
  %call5 = call i64 @List.new(), !dbg !37
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !37
  store i64 %call5, ptr %field6, align 8, !dbg !37
  %call7 = call i64 @List.new(), !dbg !37
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !37
  store i64 %call7, ptr %field8, align 8, !dbg !37
  %call9 = call i64 @List.new(), !dbg !37
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !37
  store i64 %call9, ptr %field10, align 8, !dbg !37
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !37
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !37
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !37
  store i64 0, ptr %field12, align 8, !dbg !37
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !37
  store i64 0, ptr %field13, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37
}

define ptr @create_registry_policy() !dbg !38 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %call = call i64 @List.new(), !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 %call, ptr %field, align 8, !dbg !39
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 0, ptr %field1, align 8, !dbg !39
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 0, ptr %field2, align 8, !dbg !39
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !39
  store i64 0, ptr %field3, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !39
  ret ptr %ret.ptr, !dbg !39
}

define ptr @new_vendor_entry(ptr %0, ptr %1) !dbg !40 {
entry:
  %name = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %name, align 8, !dbg !39
  %version = alloca ptr, align 8, !dbg !39
  store ptr %1, ptr %version, align 8, !dbg !39
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %name1 = load ptr, ptr %name, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %v.i64, ptr %field, align 8, !dbg !41
  %version2 = load ptr, ptr %version, align 8, !dbg !41
  %v.i643 = ptrtoint ptr %version2 to i64, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %v.i643, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 0, ptr %field8, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

define ptr @new_vendor_override(ptr %0, ptr %1, ptr %2) !dbg !42 {
entry:
  %name = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %name, align 8, !dbg !41
  %path = alloca ptr, align 8, !dbg !41
  store ptr %1, ptr %path, align 8, !dbg !41
  %reason = alloca ptr, align 8, !dbg !41
  store ptr %2, ptr %reason, align 8, !dbg !41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %name1 = load ptr, ptr %name, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %v.i64, ptr %field, align 8, !dbg !43
  %path2 = load ptr, ptr %path, align 8, !dbg !43
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %v.i643, ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !43
  %reason6 = load ptr, ptr %reason, align 8, !dbg !43
  %v.i647 = ptrtoint ptr %reason6 to i64, !dbg !43
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 %v.i647, ptr %field8, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

define ptr @new_mirror_config(ptr %0, ptr %1) !dbg !44 {
entry:
  %name = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %name, align 8, !dbg !43
  %url = alloca ptr, align 8, !dbg !43
  store ptr %1, ptr %url, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %name1 = load ptr, ptr %name, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %v.i64, ptr %field, align 8, !dbg !45
  %url2 = load ptr, ptr %url, align 8, !dbg !45
  %v.i643 = ptrtoint ptr %url2 to i64, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %v.i643, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 0, ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 1, ptr %field6, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45
}

define i1 @is_valid_checksum(ptr %0) !dbg !46 {
entry:
  %checksum = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %checksum, align 8, !dbg !45
  %checksum1 = load ptr, ptr %checksum, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %checksum1 to i64, !dbg !45
  %call = call i64 @len(i64 %v.i64), !dbg !45
  %ne = icmp ne i64 %call, 64, !dbg !45
  %ne.i64 = zext i1 %ne to i64, !dbg !45
  %cond = trunc i64 %ne.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i1 false, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !50
  store i64 0, ptr %i, align 8, !dbg !50
    #dbg_declare(ptr %i, !48, !DIExpression(), !51)
  br label %while.cond, !dbg !52

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !52
  %lt = icmp slt i64 %i2, 64, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %cond3, label %while.body, label %while.end, !dbg !52

while.body:                                       ; preds = %while.cond
  %checksum4 = load ptr, ptr %checksum, align 8, !dbg !52
  %v.i645 = ptrtoint ptr %checksum4 to i64, !dbg !52
  %i6 = load i64, ptr %i, align 8, !dbg !52
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !52
  %call7 = call i1 @is_hex_char(i64 %chr), !dbg !52
  %p.i64 = zext i1 %call7 to i64, !dbg !52
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !52
  %not = zext i1 %not.cmp to i64, !dbg !52
  %cond8 = trunc i64 %not to i1, !dbg !52
  br i1 %cond8, label %then9, label %else10, !dbg !52

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !53

then9:                                            ; preds = %while.body
  ret i1 false, !dbg !54

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !54

merge11:                                          ; preds = %else10
  %i12 = load i64, ptr %i, align 8, !dbg !55
  %add = add i64 %i12, 1, !dbg !55
  store i64 %add, ptr %i, align 8, !dbg !55
  br label %while.cond, !dbg !55
}

define ptr @vendor_path_for_package(ptr %0, ptr %1, ptr %2) !dbg !56 {
entry:
  %vendor_dir = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %vendor_dir, align 8, !dbg !53
  %pkg_name = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %pkg_name, align 8, !dbg !53
  %version = alloca ptr, align 8, !dbg !53
  store ptr %2, ptr %version, align 8, !dbg !53
  %vendor_dir1 = load ptr, ptr %vendor_dir, align 8, !dbg !57
  %pkg_name2 = load ptr, ptr %pkg_name, align 8, !dbg !57
  %concat = call ptr @__vela_string_concat(ptr %vendor_dir1, ptr %pkg_name2), !dbg !57
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !57
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !57
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !57
  %version5 = load ptr, ptr %version, align 8, !dbg !57
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i644, ptr %version5), !dbg !57
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !57
  %ret.ptr = inttoptr i64 %concat.i647 to ptr, !dbg !57
  ret ptr %ret.ptr, !dbg !57
}

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @has_vendor_entry(ptr %0, ptr %1) !dbg !58 {
entry:
  %m = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %m, align 8, !dbg !57
  %name = alloca ptr, align 8, !dbg !57
  store ptr %1, ptr %name, align 8, !dbg !57
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
    #dbg_declare(ptr %i, !60, !DIExpression(), !62)
  br label %while.cond, !dbg !63

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !63
  %m2 = load ptr, ptr %m, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %m2 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %pkg_names = load i64, ptr %field, align 8, !dbg !63
  %call = call i64 @List.len(i64 %pkg_names), !dbg !63
  %lt = icmp slt i64 %i1, %call, !dbg !63
  %lt.i64 = zext i1 %lt to i64, !dbg !63
  %cond = trunc i64 %lt.i64 to i1, !dbg !63
  br i1 %cond, label %while.body, label %while.end, !dbg !63

while.body:                                       ; preds = %while.cond
  %m3 = load ptr, ptr %m, align 8, !dbg !63
  %v.i644 = ptrtoint ptr %m3 to i64, !dbg !63
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !63
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !63
  %pkg_names7 = load i64, ptr %field6, align 8, !dbg !63
  %i8 = load i64, ptr %i, align 8, !dbg !63
  %idx = call i64 @List.__index(i64 %pkg_names7, i64 %i8), !dbg !63
  %name9 = load ptr, ptr %name, align 8, !dbg !63
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !63
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !63
  %cond11 = trunc i64 %streq to i1, !dbg !63
  br i1 %cond11, label %then, label %else, !dbg !63

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !64

then:                                             ; preds = %while.body
  ret i1 true, !dbg !65

else:                                             ; preds = %while.body
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !66
  %add = add i64 %i12, 1, !dbg !66
  store i64 %add, ptr %i, align 8, !dbg !66
  br label %while.cond, !dbg !66
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define i64 @find_vendor_index(ptr %0, ptr %1) !dbg !67 {
entry:
  %m = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %m, align 8, !dbg !64
  %name = alloca ptr, align 8, !dbg !64
  store ptr %1, ptr %name, align 8, !dbg !64
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70
    #dbg_declare(ptr %i, !69, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !72
  %m2 = load ptr, ptr %m, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %m2 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %pkg_names = load i64, ptr %field, align 8, !dbg !72
  %call = call i64 @List.len(i64 %pkg_names), !dbg !72
  %lt = icmp slt i64 %i1, %call, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %m3 = load ptr, ptr %m, align 8, !dbg !72
  %v.i644 = ptrtoint ptr %m3 to i64, !dbg !72
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !72
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !72
  %pkg_names7 = load i64, ptr %field6, align 8, !dbg !72
  %i8 = load i64, ptr %i, align 8, !dbg !72
  %idx = call i64 @List.__index(i64 %pkg_names7, i64 %i8), !dbg !72
  %name9 = load ptr, ptr %name, align 8, !dbg !72
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !72
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !72
  %cond11 = trunc i64 %streq to i1, !dbg !72
  br i1 %cond11, label %then, label %else, !dbg !72

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !73

then:                                             ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !74
  ret i64 %i12, !dbg !74

else:                                             ; preds = %while.body
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !75
  %add = add i64 %i13, 1, !dbg !75
  store i64 %add, ptr %i, align 8, !dbg !75
  br label %while.cond, !dbg !75
}

define ptr @add_vendor_entry(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4, i64 %5) !dbg !76 {
entry:
  %m = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %m, align 8, !dbg !73
  %name = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %name, align 8, !dbg !73
  %ver = alloca ptr, align 8, !dbg !73
  store ptr %2, ptr %ver, align 8, !dbg !73
  %cksum = alloca ptr, align 8, !dbg !73
  store ptr %3, ptr %cksum, align 8, !dbg !73
  %url = alloca ptr, align 8, !dbg !73
  store ptr %4, ptr %url, align 8, !dbg !73
  %vendored = alloca i64, align 8, !dbg !73
  store i64 %5, ptr %vendored, align 8, !dbg !73
  %name1 = load ptr, ptr %name, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !73
  %call = call i64 @len(i64 %v.i64), !dbg !73
  %eq = icmp eq i64 %call, 0, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %ver2 = load ptr, ptr %ver, align 8, !dbg !77
  %v.i643 = ptrtoint ptr %ver2 to i64, !dbg !77
  %call4 = call i64 @len(i64 %v.i643), !dbg !77
  %eq5 = icmp eq i64 %call4, 0, !dbg !77
  %eq.i646 = zext i1 %eq5 to i64, !dbg !77
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !77
  br i1 %cond7, label %then8, label %else9, !dbg !77

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !78

else9:                                            ; preds = %merge
  br label %merge10, !dbg !78

merge10:                                          ; preds = %else9
  %cksum11 = load ptr, ptr %cksum, align 8, !dbg !78
  %v.i6412 = ptrtoint ptr %cksum11 to i64, !dbg !78
  %call13 = call i64 @len(i64 %v.i6412), !dbg !78
  %gt = icmp sgt i64 %call13, 0, !dbg !78
  %gt.i64 = zext i1 %gt to i64, !dbg !78
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !78
  br i1 %cond14, label %then15, label %else16, !dbg !78

then15:                                           ; preds = %merge10
  %cksum18 = load ptr, ptr %cksum, align 8, !dbg !78
  %v.i6419 = ptrtoint ptr %cksum18 to i64, !dbg !78
  %a.ptr = inttoptr i64 %v.i6419 to ptr, !dbg !78
  %call20 = call i1 @is_valid_checksum(ptr %a.ptr), !dbg !78
  %p.i64 = zext i1 %call20 to i64, !dbg !78
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !78
  %not = zext i1 %not.cmp to i64, !dbg !78
  %cond21 = trunc i64 %not to i1, !dbg !78
  br i1 %cond21, label %then22, label %else23, !dbg !78

else16:                                           ; preds = %merge10
  br label %merge17, !dbg !79

merge17:                                          ; preds = %else16, %merge24
  %ifval = phi i64 [ 0, %merge24 ], [ 0, %else16 ], !dbg !79
  %m25 = load ptr, ptr %m, align 8, !dbg !79
  %v.i6426 = ptrtoint ptr %m25 to i64, !dbg !79
  %name27 = load ptr, ptr %name, align 8, !dbg !79
  %v.i6428 = ptrtoint ptr %name27 to i64, !dbg !79
  %a.ptr29 = inttoptr i64 %v.i6426 to ptr, !dbg !79
  %a.ptr30 = inttoptr i64 %v.i6428 to ptr, !dbg !79
  %call31 = call i1 @has_vendor_entry(ptr %a.ptr29, ptr %a.ptr30), !dbg !79
  %p.i6432 = zext i1 %call31 to i64, !dbg !79
  %cond33 = trunc i64 %p.i6432 to i1, !dbg !79
  br i1 %cond33, label %then34, label %else35, !dbg !79

then22:                                           ; preds = %then15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !79

else23:                                           ; preds = %then15
  br label %merge24, !dbg !79

merge24:                                          ; preds = %else23
  br label %merge17, !dbg !79

then34:                                           ; preds = %merge17
  %name37 = load ptr, ptr %name, align 8, !dbg !80
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %name37), !dbg !80
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !80
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80

else35:                                           ; preds = %merge17
  br label %merge36, !dbg !80

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !81
}

define ptr @verify_entry_checksum(ptr %0, ptr %1, ptr %2) !dbg !82 {
entry:
  %actual = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %actual, align 8, !dbg !81
  %expected = alloca ptr, align 8, !dbg !81
  store ptr %1, ptr %expected, align 8, !dbg !81
  %pkg_name = alloca ptr, align 8, !dbg !81
  store ptr %2, ptr %pkg_name, align 8, !dbg !81
  %expected1 = load ptr, ptr %expected, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %expected1 to i64, !dbg !81
  %call = call i64 @len(i64 %v.i64), !dbg !81
  %eq = icmp eq i64 %call, 0, !dbg !81
  %eq.i64 = zext i1 %eq to i64, !dbg !81
  %cond = trunc i64 %eq.i64 to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %actual2 = load ptr, ptr %actual, align 8, !dbg !83
  %v.i643 = ptrtoint ptr %actual2 to i64, !dbg !83
  %call4 = call i64 @len(i64 %v.i643), !dbg !83
  %eq5 = icmp eq i64 %call4, 0, !dbg !83
  %eq.i646 = zext i1 %eq5 to i64, !dbg !83
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !83
  br i1 %cond7, label %then8, label %else9, !dbg !83

then8:                                            ; preds = %merge
  %pkg_name11 = load ptr, ptr %pkg_name, align 8, !dbg !84
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %pkg_name11), !dbg !84
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !84
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !84
  ret ptr %ret.ptr, !dbg !84

else9:                                            ; preds = %merge
  br label %merge10, !dbg !84

merge10:                                          ; preds = %else9
  %actual12 = load ptr, ptr %actual, align 8, !dbg !84
  %v.i6413 = ptrtoint ptr %actual12 to i64, !dbg !84
  %expected14 = load ptr, ptr %expected, align 8, !dbg !84
  %v.i6415 = ptrtoint ptr %expected14 to i64, !dbg !84
  %streq = call i64 @str_eq(i64 %v.i6413, i64 %v.i6415), !dbg !84
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !84
  %strne = zext i1 %strne.cmp to i64, !dbg !84
  %cond16 = trunc i64 %strne to i1, !dbg !84
  br i1 %cond16, label %then17, label %else18, !dbg !84

then17:                                           ; preds = %merge10
  %pkg_name20 = load ptr, ptr %pkg_name, align 8, !dbg !85
  %concat21 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %pkg_name20), !dbg !85
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !85
  %ret.ptr23 = inttoptr i64 %concat.i6422 to ptr, !dbg !85
  ret ptr %ret.ptr23, !dbg !85

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !85

merge19:                                          ; preds = %else18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !86
}

define ptr @verify_vendor_integrity(ptr %0, ptr %1) !dbg !87 {
entry:
  %m = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %m, align 8, !dbg !86
  %expected = alloca ptr, align 8, !dbg !86
  store ptr %1, ptr %expected, align 8, !dbg !86
  %i = alloca i64, align 8, !dbg !90
  store i64 0, ptr %i, align 8, !dbg !90
    #dbg_declare(ptr %i, !89, !DIExpression(), !91)
  br label %while.cond, !dbg !92

while.cond:                                       ; preds = %merge31, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !92
  %m2 = load ptr, ptr %m, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %m2 to i64, !dbg !92
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !92
  %pkg_checksums = load i64, ptr %field, align 8, !dbg !92
  %call = call i64 @List.len(i64 %pkg_checksums), !dbg !92
  %lt = icmp slt i64 %i1, %call, !dbg !92
  %lt.i64 = zext i1 %lt to i64, !dbg !92
  %cond = trunc i64 %lt.i64 to i1, !dbg !92
  br i1 %cond, label %while.body, label %while.end, !dbg !92

while.body:                                       ; preds = %while.cond
  %m3 = load ptr, ptr %m, align 8, !dbg !92
  %v.i644 = ptrtoint ptr %m3 to i64, !dbg !92
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !92
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !92
  %pkg_checksums7 = load i64, ptr %field6, align 8, !dbg !92
  %i8 = load i64, ptr %i, align 8, !dbg !92
  %idx = call i64 @List.__index(i64 %pkg_checksums7, i64 %i8), !dbg !92
  %call9 = call i64 @List.len(i64 %idx), !dbg !92
  %gt = icmp sgt i64 %call9, 0, !dbg !92
  %gt.i64 = zext i1 %gt to i64, !dbg !92
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !92
  br i1 %cond10, label %then, label %else, !dbg !92

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !93

then:                                             ; preds = %while.body
  %m11 = load ptr, ptr %m, align 8, !dbg !92
  %v.i6412 = ptrtoint ptr %m11 to i64, !dbg !92
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !92
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !92
  %pkg_checksums15 = load i64, ptr %field14, align 8, !dbg !92
  %i16 = load i64, ptr %i, align 8, !dbg !92
  %idx17 = call i64 @List.__index(i64 %pkg_checksums15, i64 %i16), !dbg !92
  %a.ptr = inttoptr i64 %idx17 to ptr, !dbg !92
  %call18 = call i1 @is_valid_checksum(ptr %a.ptr), !dbg !92
  %p.i64 = zext i1 %call18 to i64, !dbg !92
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !92
  %not = zext i1 %not.cmp to i64, !dbg !92
  %cond19 = trunc i64 %not to i1, !dbg !92
  br i1 %cond19, label %then20, label %else21, !dbg !92

else:                                             ; preds = %while.body
  br label %merge, !dbg !94

merge:                                            ; preds = %else, %merge22
  %ifval = phi i64 [ 0, %merge22 ], [ 0, %else ], !dbg !94
  %i23 = load i64, ptr %i, align 8, !dbg !94
  %expected24 = load i64, ptr %expected, align 8, !dbg !94
  %call25 = call i64 @List.len(i64 %expected24), !dbg !94
  %lt26 = icmp slt i64 %i23, %call25, !dbg !94
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !94
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !94
  br i1 %cond28, label %then29, label %else30, !dbg !94

then20:                                           ; preds = %then
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !94
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !94
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !94
  ret ptr %ret.ptr, !dbg !94

else21:                                           ; preds = %then
  br label %merge22, !dbg !94

merge22:                                          ; preds = %else21
  br label %merge, !dbg !94

then29:                                           ; preds = %merge
  %expected32 = load i64, ptr %expected, align 8, !dbg !94
  %i33 = load i64, ptr %i, align 8, !dbg !94
  %idx34 = call i64 @List.__index(i64 %expected32, i64 %i33), !dbg !94
  %call35 = call i64 @List.len(i64 %idx34), !dbg !94
  %gt36 = icmp sgt i64 %call35, 0, !dbg !94
  %gt.i6437 = zext i1 %gt36 to i64, !dbg !94
  %cond38 = trunc i64 %gt.i6437 to i1, !dbg !94
  br i1 %cond38, label %then39, label %else40, !dbg !94

else30:                                           ; preds = %merge
  br label %merge31, !dbg !95

merge31:                                          ; preds = %else30, %merge41
  %ifval60 = phi i64 [ %ifval59, %merge41 ], [ 0, %else30 ], !dbg !95
  %i61 = load i64, ptr %i, align 8, !dbg !96
  %add = add i64 %i61, 1, !dbg !96
  store i64 %add, ptr %i, align 8, !dbg !96
  br label %while.cond, !dbg !96

then39:                                           ; preds = %then29
  %m42 = load ptr, ptr %m, align 8, !dbg !94
  %v.i6443 = ptrtoint ptr %m42 to i64, !dbg !94
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !94
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !94
  %pkg_checksums46 = load i64, ptr %field45, align 8, !dbg !94
  %i47 = load i64, ptr %i, align 8, !dbg !94
  %idx48 = call i64 @List.__index(i64 %pkg_checksums46, i64 %i47), !dbg !94
  %expected49 = load i64, ptr %expected, align 8, !dbg !94
  %i50 = load i64, ptr %i, align 8, !dbg !94
  %idx51 = call i64 @List.__index(i64 %expected49, i64 %i50), !dbg !94
  %ne = icmp ne i64 %idx48, %idx51, !dbg !94
  %ne.i64 = zext i1 %ne to i64, !dbg !94
  %cond52 = trunc i64 %ne.i64 to i1, !dbg !94
  br i1 %cond52, label %then53, label %else54, !dbg !94

else40:                                           ; preds = %then29
  br label %merge41, !dbg !95

merge41:                                          ; preds = %else40, %merge55
  %ifval59 = phi i64 [ 0, %merge55 ], [ 0, %else40 ], !dbg !95
  br label %merge31, !dbg !95

then53:                                           ; preds = %then39
  %concat56 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !95
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !95
  %ret.ptr58 = inttoptr i64 %concat.i6457 to ptr, !dbg !95
  ret ptr %ret.ptr58, !dbg !95

else54:                                           ; preds = %then39
  br label %merge55, !dbg !95

merge55:                                          ; preds = %else54
  br label %merge41, !dbg !95
}

define i1 @check_registry_allowed(ptr %0, ptr %1) !dbg !97 {
entry:
  %url = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %url, align 8, !dbg !93
  %policy = alloca ptr, align 8, !dbg !93
  store ptr %1, ptr %policy, align 8, !dbg !93
  %url1 = load ptr, ptr %url, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %url1 to i64, !dbg !93
  %call = call i64 @len(i64 %v.i64), !dbg !93
  %eq = icmp eq i64 %call, 0, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i1 false, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else
  %url2 = load ptr, ptr %url, align 8, !dbg !100
  %v.i643 = ptrtoint ptr %url2 to i64, !dbg !100
  %call4 = call i64 @starts_with(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !100
  %cond5 = trunc i64 %call4 to i1, !dbg !100
  br i1 %cond5, label %then6, label %else7, !dbg !100

then6:                                            ; preds = %merge
  ret i1 true, !dbg !101

else7:                                            ; preds = %merge
  br label %merge8, !dbg !101

merge8:                                           ; preds = %else7
  %policy9 = load ptr, ptr %policy, align 8, !dbg !101
  %v.i6410 = ptrtoint ptr %policy9 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i6410 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !101
  %block_public = load i64, ptr %field, align 8, !dbg !101
  %cond11 = trunc i64 %block_public to i1, !dbg !101
  br i1 %cond11, label %then12, label %else13, !dbg !101

then12:                                           ; preds = %merge8
  %url15 = load ptr, ptr %url, align 8, !dbg !101
  %v.i6416 = ptrtoint ptr %url15 to i64, !dbg !101
  %a.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !101
  %call17 = call i1 @str_has(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !101
  %p.i64 = zext i1 %call17 to i64, !dbg !101
  %cond18 = trunc i64 %p.i64 to i1, !dbg !101
  br i1 %cond18, label %then19, label %else20, !dbg !101

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !102

merge14:                                          ; preds = %else13, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !102
  %policy22 = load ptr, ptr %policy, align 8, !dbg !102
  %v.i6423 = ptrtoint ptr %policy22 to i64, !dbg !102
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !102
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !102
  %allow_registries = load i64, ptr %field25, align 8, !dbg !102
  %call26 = call i64 @List.len(i64 %allow_registries), !dbg !102
  %eq27 = icmp eq i64 %call26, 0, !dbg !102
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !102
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !102
  br i1 %cond29, label %then30, label %else31, !dbg !102

then19:                                           ; preds = %then12
  ret i1 false, !dbg !102

else20:                                           ; preds = %then12
  br label %merge21, !dbg !102

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !102

then30:                                           ; preds = %merge14
  ret i1 true, !dbg !103

else31:                                           ; preds = %merge14
  br label %merge32, !dbg !103

merge32:                                          ; preds = %else31
  %i = alloca i64, align 8, !dbg !104
  store i64 0, ptr %i, align 8, !dbg !104
    #dbg_declare(ptr %i, !99, !DIExpression(), !105)
  br label %while.cond, !dbg !106

while.cond:                                       ; preds = %merge53, %merge32
  %i33 = load i64, ptr %i, align 8, !dbg !106
  %policy34 = load ptr, ptr %policy, align 8, !dbg !106
  %v.i6435 = ptrtoint ptr %policy34 to i64, !dbg !106
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !106
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !106
  %allow_registries38 = load i64, ptr %field37, align 8, !dbg !106
  %call39 = call i64 @List.len(i64 %allow_registries38), !dbg !106
  %lt = icmp slt i64 %i33, %call39, !dbg !106
  %lt.i64 = zext i1 %lt to i64, !dbg !106
  %cond40 = trunc i64 %lt.i64 to i1, !dbg !106
  br i1 %cond40, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %url41 = load ptr, ptr %url, align 8, !dbg !106
  %v.i6442 = ptrtoint ptr %url41 to i64, !dbg !106
  %policy43 = load ptr, ptr %policy, align 8, !dbg !106
  %v.i6444 = ptrtoint ptr %policy43 to i64, !dbg !106
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !106
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !106
  %allow_registries47 = load i64, ptr %field46, align 8, !dbg !106
  %i48 = load i64, ptr %i, align 8, !dbg !106
  %idx = call i64 @List.__index(i64 %allow_registries47, i64 %i48), !dbg !106
  %call49 = call i64 @starts_with(i64 %v.i6442, i64 %idx), !dbg !106
  %cond50 = trunc i64 %call49 to i1, !dbg !106
  br i1 %cond50, label %then51, label %else52, !dbg !106

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !107

then51:                                           ; preds = %while.body
  ret i1 true, !dbg !108

else52:                                           ; preds = %while.body
  br label %merge53, !dbg !108

merge53:                                          ; preds = %else52
  %i54 = load i64, ptr %i, align 8, !dbg !109
  %add = add i64 %i54, 1, !dbg !109
  store i64 %add, ptr %i, align 8, !dbg !109
  br label %while.cond, !dbg !109
}

declare i64 @starts_with(i64, i64)

define ptr @check_vendor_policy(ptr %0, ptr %1, ptr %2) !dbg !110 {
entry:
  %policy = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %policy, align 8, !dbg !107
  %m = alloca ptr, align 8, !dbg !107
  store ptr %1, ptr %m, align 8, !dbg !107
  %pkg_name = alloca ptr, align 8, !dbg !107
  store ptr %2, ptr %pkg_name, align 8, !dbg !107
  %policy1 = load ptr, ptr %policy, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %policy1 to i64, !dbg !107
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !107
  %require_vendored = load i64, ptr %field, align 8, !dbg !107
  %cond = trunc i64 %require_vendored to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  %m2 = load ptr, ptr %m, align 8, !dbg !113
  %v.i643 = ptrtoint ptr %m2 to i64, !dbg !113
  %pkg_name4 = load ptr, ptr %pkg_name, align 8, !dbg !113
  %v.i645 = ptrtoint ptr %pkg_name4 to i64, !dbg !113
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !113
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !113
  %call = call i64 @find_vendor_index(ptr %a.ptr, ptr %a.ptr6), !dbg !113
  %idx = alloca i64, align 8, !dbg !113
  store i64 %call, ptr %idx, align 8, !dbg !113
    #dbg_declare(ptr %idx, !112, !DIExpression(), !114)
  %lt = icmp slt i64 %call, 0, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond7, label %then8, label %else9, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else ], !dbg !115
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !116

then8:                                            ; preds = %then
  %pkg_name11 = load ptr, ptr %pkg_name, align 8, !dbg !117
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %pkg_name11), !dbg !117
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !117
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !117
  ret ptr %ret.ptr, !dbg !117

else9:                                            ; preds = %then
  br label %merge10, !dbg !117

merge10:                                          ; preds = %else9
  %m12 = load ptr, ptr %m, align 8, !dbg !117
  %v.i6413 = ptrtoint ptr %m12 to i64, !dbg !117
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !117
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 5, !dbg !117
  %pkg_vendored = load i64, ptr %field15, align 8, !dbg !117
  %idx16 = call i64 @List.__index(i64 %pkg_vendored, i64 %call), !dbg !117
  %ne = icmp ne i64 %idx16, 1, !dbg !117
  %ne.i64 = zext i1 %ne to i64, !dbg !117
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !117
  br i1 %cond17, label %then18, label %else19, !dbg !117

then18:                                           ; preds = %merge10
  %pkg_name21 = load ptr, ptr %pkg_name, align 8, !dbg !115
  %concat22 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %pkg_name21), !dbg !115
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !115
  %ret.ptr24 = inttoptr i64 %concat.i6423 to ptr, !dbg !115
  ret ptr %ret.ptr24, !dbg !115

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !115

merge20:                                          ; preds = %else19
  br label %merge, !dbg !115
}

define ptr @validate_override(ptr %0, ptr %1) !dbg !118 {
entry:
  %ovr = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %ovr, align 8, !dbg !116
  %policy = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %policy, align 8, !dbg !116
  %policy1 = load ptr, ptr %policy, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %policy1 to i64, !dbg !116
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !116
  %allow_overrides = load i64, ptr %field, align 8, !dbg !116
  %not.cmp = icmp eq i64 %allow_overrides, 0, !dbg !116
  %not = zext i1 %not.cmp to i64, !dbg !116
  %cond = trunc i64 %not to i1, !dbg !116
  br i1 %cond, label %then, label %else, !dbg !116

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %ovr2 = load ptr, ptr %ovr, align 8, !dbg !119
  %v.i643 = ptrtoint ptr %ovr2 to i64, !dbg !119
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !119
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !119
  %reason = load i64, ptr %field5, align 8, !dbg !119
  %call = call i64 @len(i64 %reason), !dbg !119
  %eq = icmp eq i64 %call, 0, !dbg !119
  %eq.i64 = zext i1 %eq to i64, !dbg !119
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !119
  br i1 %cond6, label %then7, label %else8, !dbg !119

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !120

else8:                                            ; preds = %merge
  br label %merge9, !dbg !120

merge9:                                           ; preds = %else8
  %ovr10 = load ptr, ptr %ovr, align 8, !dbg !120
  %v.i6411 = ptrtoint ptr %ovr10 to i64, !dbg !120
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !120
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !120
  %package_name = load i64, ptr %field13, align 8, !dbg !120
  %call14 = call i64 @len(i64 %package_name), !dbg !120
  %eq15 = icmp eq i64 %call14, 0, !dbg !120
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !120
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !120
  br i1 %cond17, label %then18, label %else19, !dbg !120

then18:                                           ; preds = %merge9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !121

else19:                                           ; preds = %merge9
  br label %merge20, !dbg !121

merge20:                                          ; preds = %else19
  %ovr21 = load ptr, ptr %ovr, align 8, !dbg !121
  %v.i6422 = ptrtoint ptr %ovr21 to i64, !dbg !121
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !121
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !121
  %local_path = load i64, ptr %field24, align 8, !dbg !121
  %call25 = call i64 @len(i64 %local_path), !dbg !121
  %eq26 = icmp eq i64 %call25, 0, !dbg !121
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !121
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !121
  br i1 %cond28, label %then29, label %else30, !dbg !121

then29:                                           ; preds = %merge20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !122

else30:                                           ; preds = %merge20
  br label %merge31, !dbg !122

merge31:                                          ; preds = %else30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !123
}

define ptr @apply_override(ptr %0, ptr %1, ptr %2) !dbg !124 {
entry:
  %m = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %m, align 8, !dbg !123
  %ovr = alloca ptr, align 8, !dbg !123
  store ptr %1, ptr %ovr, align 8, !dbg !123
  %policy = alloca ptr, align 8, !dbg !123
  store ptr %2, ptr %policy, align 8, !dbg !123
  %ovr1 = load ptr, ptr %ovr, align 8, !dbg !128
  %v.i64 = ptrtoint ptr %ovr1 to i64, !dbg !128
  %policy2 = load ptr, ptr %policy, align 8, !dbg !128
  %v.i643 = ptrtoint ptr %policy2 to i64, !dbg !128
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !128
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !128
  %call = call ptr @validate_override(ptr %a.ptr, ptr %a.ptr4), !dbg !128
  %r.i64 = ptrtoint ptr %call to i64, !dbg !128
  %err = alloca i64, align 8, !dbg !128
  store i64 %r.i64, ptr %err, align 8, !dbg !128
    #dbg_declare(ptr %err, !126, !DIExpression(), !129)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !128
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !128
  %strne = zext i1 %strne.cmp to i64, !dbg !128
  %cond = trunc i64 %strne to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !130
  ret ptr %ret.ptr, !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %m5 = load ptr, ptr %m, align 8, !dbg !131
  %v.i646 = ptrtoint ptr %m5 to i64, !dbg !131
  %ovr7 = load ptr, ptr %ovr, align 8, !dbg !131
  %v.i648 = ptrtoint ptr %ovr7 to i64, !dbg !131
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !131
  %package_name = load i64, ptr %field, align 8, !dbg !131
  %a.ptr9 = inttoptr i64 %v.i646 to ptr, !dbg !131
  %a.ptr10 = inttoptr i64 %package_name to ptr, !dbg !131
  %call11 = call i64 @find_vendor_index(ptr %a.ptr9, ptr %a.ptr10), !dbg !131
  %idx = alloca i64, align 8, !dbg !131
  store i64 %call11, ptr %idx, align 8, !dbg !131
    #dbg_declare(ptr %idx, !127, !DIExpression(), !132)
  %lt = icmp slt i64 %call11, 0, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond12, label %then13, label %else14, !dbg !131

then13:                                           ; preds = %merge
  %ovr16 = load ptr, ptr %ovr, align 8, !dbg !133
  %field17 = call i64 @VendorOverride.__field_get_package_name(ptr %ovr16), !dbg !133
  %istr = call ptr @__vela_i64_to_string(i64 %field17), !dbg !133
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !133
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !133
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !133
  %ret.ptr18 = inttoptr i64 %concat.i64 to ptr, !dbg !133
  ret ptr %ret.ptr18, !dbg !133

else14:                                           ; preds = %merge
  br label %merge15, !dbg !133

merge15:                                          ; preds = %else14
  %ovr19 = load ptr, ptr %ovr, align 8, !dbg !134
  %v.i6420 = ptrtoint ptr %ovr19 to i64, !dbg !134
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !134
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !134
  %local_path = load i64, ptr %field22, align 8, !dbg !134
  %m23 = load ptr, ptr %m, align 8, !dbg !134
  %v.i6424 = ptrtoint ptr %m23 to i64, !dbg !134
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !134
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !134
  %pkg_local_paths = load i64, ptr %field26, align 8, !dbg !134
  %idx27 = call i64 @List.__index(i64 %pkg_local_paths, i64 %call11), !dbg !134
  %ovr28 = load ptr, ptr %ovr, align 8, !dbg !135
  %v.i6429 = ptrtoint ptr %ovr28 to i64, !dbg !135
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !135
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !135
  %checksum = load i64, ptr %field31, align 8, !dbg !135
  %m32 = load ptr, ptr %m, align 8, !dbg !135
  %v.i6433 = ptrtoint ptr %m32 to i64, !dbg !135
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !135
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !135
  %pkg_checksums = load i64, ptr %field35, align 8, !dbg !135
  %idx36 = call i64 @List.__index(i64 %pkg_checksums, i64 %call11), !dbg !135
  %m37 = load ptr, ptr %m, align 8, !dbg !136
  %v.i6438 = ptrtoint ptr %m37 to i64, !dbg !136
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !136
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 5, !dbg !136
  %pkg_vendored = load i64, ptr %field40, align 8, !dbg !136
  %idx41 = call i64 @List.__index(i64 %pkg_vendored, i64 %call11), !dbg !136
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !137
}

declare ptr @__vela_i64_to_string(i64)

define ptr @validate_mirror_config(ptr %0) !dbg !138 {
entry:
  %mirror = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %mirror, align 8, !dbg !137
  %mirror1 = load ptr, ptr %mirror, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %mirror1 to i64, !dbg !137
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !137
  %name = load i64, ptr %field, align 8, !dbg !137
  %call = call i64 @len(i64 %name), !dbg !137
  %eq = icmp eq i64 %call, 0, !dbg !137
  %eq.i64 = zext i1 %eq to i64, !dbg !137
  %cond = trunc i64 %eq.i64 to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !139

else:                                             ; preds = %entry
  br label %merge, !dbg !139

merge:                                            ; preds = %else
  %mirror2 = load ptr, ptr %mirror, align 8, !dbg !139
  %v.i643 = ptrtoint ptr %mirror2 to i64, !dbg !139
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !139
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !139
  %url = load i64, ptr %field5, align 8, !dbg !139
  %call6 = call i64 @len(i64 %url), !dbg !139
  %eq7 = icmp eq i64 %call6, 0, !dbg !139
  %eq.i648 = zext i1 %eq7 to i64, !dbg !139
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !139
  br i1 %cond9, label %then10, label %else11, !dbg !139

then10:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !140

else11:                                           ; preds = %merge
  br label %merge12, !dbg !140

merge12:                                          ; preds = %else11
  %mirror13 = load ptr, ptr %mirror, align 8, !dbg !140
  %v.i6414 = ptrtoint ptr %mirror13 to i64, !dbg !140
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !140
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !140
  %url17 = load i64, ptr %field16, align 8, !dbg !140
  %a.ptr = inttoptr i64 %url17 to ptr, !dbg !140
  %call18 = call i1 @str_has(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !140
  %p.i64 = zext i1 %call18 to i64, !dbg !140
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !140
  %not = zext i1 %not.cmp to i64, !dbg !140
  %cond19 = trunc i64 %not to i1, !dbg !140
  br i1 %cond19, label %then20, label %else21, !dbg !140

then20:                                           ; preds = %merge12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !141

else21:                                           ; preds = %merge12
  br label %merge22, !dbg !141

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !142
}

define ptr @validate_vendor_manifest(ptr %0) !dbg !143 {
entry:
  %m = alloca ptr, align 8, !dbg !142
  store ptr %0, ptr %m, align 8, !dbg !142
  %m1 = load ptr, ptr %m, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !148
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !148
  %pkg_names = load i64, ptr %field, align 8, !dbg !148
  %call = call i64 @List.len(i64 %pkg_names), !dbg !148
  %n = alloca i64, align 8, !dbg !148
  store i64 %call, ptr %n, align 8, !dbg !148
    #dbg_declare(ptr %n, !145, !DIExpression(), !149)
  %m2 = load ptr, ptr %m, align 8, !dbg !148
  %v.i643 = ptrtoint ptr %m2 to i64, !dbg !148
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !148
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !148
  %pkg_versions = load i64, ptr %field5, align 8, !dbg !148
  %call6 = call i64 @List.len(i64 %pkg_versions), !dbg !148
  %ne = icmp ne i64 %call6, %call, !dbg !148
  %ne.i64 = zext i1 %ne to i64, !dbg !148
  %cond = trunc i64 %ne.i64 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %m7 = load ptr, ptr %m, align 8, !dbg !150
  %v.i648 = ptrtoint ptr %m7 to i64, !dbg !150
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !150
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !150
  %pkg_checksums = load i64, ptr %field10, align 8, !dbg !150
  %call11 = call i64 @List.len(i64 %pkg_checksums), !dbg !150
  %ne12 = icmp ne i64 %call11, %call, !dbg !150
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !150
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !150
  br i1 %cond14, label %then15, label %else16, !dbg !150

then15:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !151

else16:                                           ; preds = %merge
  br label %merge17, !dbg !151

merge17:                                          ; preds = %else16
  %m18 = load ptr, ptr %m, align 8, !dbg !151
  %v.i6419 = ptrtoint ptr %m18 to i64, !dbg !151
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !151
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !151
  %pkg_source_urls = load i64, ptr %field21, align 8, !dbg !151
  %call22 = call i64 @List.len(i64 %pkg_source_urls), !dbg !151
  %ne23 = icmp ne i64 %call22, %call, !dbg !151
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !151
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !151
  br i1 %cond25, label %then26, label %else27, !dbg !151

then26:                                           ; preds = %merge17
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !152

else27:                                           ; preds = %merge17
  br label %merge28, !dbg !152

merge28:                                          ; preds = %else27
  %m29 = load ptr, ptr %m, align 8, !dbg !152
  %v.i6430 = ptrtoint ptr %m29 to i64, !dbg !152
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !152
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !152
  %pkg_local_paths = load i64, ptr %field32, align 8, !dbg !152
  %call33 = call i64 @List.len(i64 %pkg_local_paths), !dbg !152
  %ne34 = icmp ne i64 %call33, %call, !dbg !152
  %ne.i6435 = zext i1 %ne34 to i64, !dbg !152
  %cond36 = trunc i64 %ne.i6435 to i1, !dbg !152
  br i1 %cond36, label %then37, label %else38, !dbg !152

then37:                                           ; preds = %merge28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !153

else38:                                           ; preds = %merge28
  br label %merge39, !dbg !153

merge39:                                          ; preds = %else38
  %m40 = load ptr, ptr %m, align 8, !dbg !153
  %v.i6441 = ptrtoint ptr %m40 to i64, !dbg !153
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !153
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 5, !dbg !153
  %pkg_vendored = load i64, ptr %field43, align 8, !dbg !153
  %call44 = call i64 @List.len(i64 %pkg_vendored), !dbg !153
  %ne45 = icmp ne i64 %call44, %call, !dbg !153
  %ne.i6446 = zext i1 %ne45 to i64, !dbg !153
  %cond47 = trunc i64 %ne.i6446 to i1, !dbg !153
  br i1 %cond47, label %then48, label %else49, !dbg !153

then48:                                           ; preds = %merge39
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !154

else49:                                           ; preds = %merge39
  br label %merge50, !dbg !154

merge50:                                          ; preds = %else49
  %i = alloca i64, align 8, !dbg !155
  store i64 0, ptr %i, align 8, !dbg !155
    #dbg_declare(ptr %i, !146, !DIExpression(), !156)
  br label %while.cond, !dbg !157

while.cond:                                       ; preds = %while.end80, %merge50
  %i51 = load i64, ptr %i, align 8, !dbg !157
  %lt = icmp slt i64 %i51, %call, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond52 = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond52, label %while.body, label %while.end, !dbg !157

while.body:                                       ; preds = %while.cond
  %m53 = load ptr, ptr %m, align 8, !dbg !157
  %v.i6454 = ptrtoint ptr %m53 to i64, !dbg !157
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !157
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !157
  %pkg_names57 = load i64, ptr %field56, align 8, !dbg !157
  %i58 = load i64, ptr %i, align 8, !dbg !157
  %idx = call i64 @List.__index(i64 %pkg_names57, i64 %i58), !dbg !157
  %call59 = call i64 @List.len(i64 %idx), !dbg !157
  %eq = icmp eq i64 %call59, 0, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond60 = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond60, label %then61, label %else62, !dbg !157

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !158

then61:                                           ; preds = %while.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !159

else62:                                           ; preds = %while.body
  br label %merge63, !dbg !159

merge63:                                          ; preds = %else62
  %m64 = load ptr, ptr %m, align 8, !dbg !159
  %v.i6465 = ptrtoint ptr %m64 to i64, !dbg !159
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !159
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !159
  %pkg_versions68 = load i64, ptr %field67, align 8, !dbg !159
  %i69 = load i64, ptr %i, align 8, !dbg !159
  %idx70 = call i64 @List.__index(i64 %pkg_versions68, i64 %i69), !dbg !159
  %call71 = call i64 @List.len(i64 %idx70), !dbg !159
  %eq72 = icmp eq i64 %call71, 0, !dbg !159
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !159
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !159
  br i1 %cond74, label %then75, label %else76, !dbg !159

then75:                                           ; preds = %merge63
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !160

else76:                                           ; preds = %merge63
  br label %merge77, !dbg !160

merge77:                                          ; preds = %else76
  %j = alloca i64, align 8, !dbg !161
  store i64 0, ptr %j, align 8, !dbg !161
    #dbg_declare(ptr %j, !147, !DIExpression(), !162)
  br label %while.cond78, !dbg !163

while.cond78:                                     ; preds = %merge105, %merge77
  %j81 = load i64, ptr %j, align 8, !dbg !163
  %i82 = load i64, ptr %i, align 8, !dbg !163
  %lt83 = icmp slt i64 %j81, %i82, !dbg !163
  %lt.i6484 = zext i1 %lt83 to i64, !dbg !163
  %cond85 = trunc i64 %lt.i6484 to i1, !dbg !163
  br i1 %cond85, label %while.body79, label %while.end80, !dbg !163

while.body79:                                     ; preds = %while.cond78
  %m86 = load ptr, ptr %m, align 8, !dbg !163
  %v.i6487 = ptrtoint ptr %m86 to i64, !dbg !163
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !163
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 0, !dbg !163
  %pkg_names90 = load i64, ptr %field89, align 8, !dbg !163
  %j91 = load i64, ptr %j, align 8, !dbg !163
  %idx92 = call i64 @List.__index(i64 %pkg_names90, i64 %j91), !dbg !163
  %m93 = load ptr, ptr %m, align 8, !dbg !163
  %v.i6494 = ptrtoint ptr %m93 to i64, !dbg !163
  %s.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !163
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 0, !dbg !163
  %pkg_names97 = load i64, ptr %field96, align 8, !dbg !163
  %i98 = load i64, ptr %i, align 8, !dbg !163
  %idx99 = call i64 @List.__index(i64 %pkg_names97, i64 %i98), !dbg !163
  %eq100 = icmp eq i64 %idx92, %idx99, !dbg !163
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !163
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !163
  br i1 %cond102, label %then103, label %else104, !dbg !163

while.end80:                                      ; preds = %while.cond78
  %i107 = load i64, ptr %i, align 8, !dbg !164
  %add108 = add i64 %i107, 1, !dbg !164
  store i64 %add108, ptr %i, align 8, !dbg !164
  br label %while.cond, !dbg !164

then103:                                          ; preds = %while.body79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !165

else104:                                          ; preds = %while.body79
  br label %merge105, !dbg !165

merge105:                                         ; preds = %else104
  %j106 = load i64, ptr %j, align 8, !dbg !166
  %add = add i64 %j106, 1, !dbg !166
  store i64 %add, ptr %j, align 8, !dbg !166
  br label %while.cond78, !dbg !166
}

define ptr @format_vendor_report(ptr %0, ptr %1) !dbg !167 {
entry:
  %m = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %m, align 8, !dbg !158
  %result = alloca ptr, align 8, !dbg !158
  store ptr %1, ptr %result, align 8, !dbg !158
  %out = alloca ptr, align 8, !dbg !171
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !171
    #dbg_declare(ptr %out, !169, !DIExpression(), !172)
  %out1 = load ptr, ptr %out, align 8, !dbg !173
  %concat = call ptr @__vela_string_concat(ptr %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !173
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !173
  %m2 = load ptr, ptr %m, align 8, !dbg !173
  %field = call i64 @VendorManifest.__field_get_vendor_dir(ptr %m2), !dbg !173
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !173
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !173
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !173
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !173
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !173
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !173
  store i64 %concat.i646, ptr %out, align 8, !dbg !173
  %out7 = load ptr, ptr %out, align 8, !dbg !174
  %concat8 = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !174
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !174
  %m10 = load ptr, ptr %m, align 8, !dbg !174
  %field11 = call i64 @VendorManifest.__field_get_entry_count(ptr %m10), !dbg !174
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !174
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !174
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !174
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !174
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !174
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !174
  store i64 %concat.i6417, ptr %out, align 8, !dbg !174
  %out18 = load ptr, ptr %out, align 8, !dbg !175
  %concat19 = call ptr @__vela_string_concat(ptr %out18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !175
  %m21 = load ptr, ptr %m, align 8, !dbg !175
  %field22 = call i64 @VendorManifest.__field_get_total_size(ptr %m21), !dbg !175
  %istr23 = call ptr @__vela_i64_to_string(i64 %field22), !dbg !175
  %istr.i6424 = ptrtoint ptr %istr23 to i64, !dbg !175
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %istr.i6424), !dbg !175
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !175
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !175
  store i64 %concat.i6428, ptr %out, align 8, !dbg !175
  %result29 = load ptr, ptr %result, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %result29 to i64, !dbg !175
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !175
  %warnings = load i64, ptr %field30, align 8, !dbg !175
  %call = call i64 @List.len(i64 %warnings), !dbg !175
  %gt = icmp sgt i64 %call, 0, !dbg !175
  %gt.i64 = zext i1 %gt to i64, !dbg !175
  %cond = trunc i64 %gt.i64 to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  %out31 = load ptr, ptr %out, align 8, !dbg !176
  %concat32 = call ptr @__vela_string_concat(ptr %out31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !176
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !176
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !176
  store i64 %concat.i6437, ptr %out, align 8, !dbg !176
  br label %merge, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !176

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6437, %then ], [ 0, %else ], !dbg !176
  %result38 = load ptr, ptr %result, align 8, !dbg !176
  %v.i6439 = ptrtoint ptr %result38 to i64, !dbg !176
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !176
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !176
  %errors = load i64, ptr %field41, align 8, !dbg !176
  %call42 = call i64 @List.len(i64 %errors), !dbg !176
  %gt43 = icmp sgt i64 %call42, 0, !dbg !176
  %gt.i6444 = zext i1 %gt43 to i64, !dbg !176
  %cond45 = trunc i64 %gt.i6444 to i1, !dbg !176
  br i1 %cond45, label %then46, label %else47, !dbg !176

then46:                                           ; preds = %merge
  %out49 = load ptr, ptr %out, align 8, !dbg !177
  %concat50 = call ptr @__vela_string_concat(ptr %out49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !177
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !177
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !177
  store i64 %concat.i6455, ptr %out, align 8, !dbg !177
  br label %merge48, !dbg !177

else47:                                           ; preds = %merge
  br label %merge48, !dbg !177

merge48:                                          ; preds = %else47, %then46
  %ifval56 = phi i64 [ %concat.i6455, %then46 ], [ 0, %else47 ], !dbg !177
  %result57 = load ptr, ptr %result, align 8, !dbg !177
  %v.i6458 = ptrtoint ptr %result57 to i64, !dbg !177
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !177
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !177
  %success = load i64, ptr %field60, align 8, !dbg !177
  %cond61 = trunc i64 %success to i1, !dbg !177
  br i1 %cond61, label %then62, label %else63, !dbg !177

then62:                                           ; preds = %merge48
  %out65 = load ptr, ptr %out, align 8, !dbg !178
  %concat66 = call ptr @__vela_string_concat(ptr %out65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !178
  store i64 %concat.i6467, ptr %out, align 8, !dbg !178
  br label %merge64, !dbg !178

else63:                                           ; preds = %merge48
  %out68 = load ptr, ptr %out, align 8, !dbg !179
  %concat69 = call ptr @__vela_string_concat(ptr %out68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !179
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !179
  store i64 %concat.i6470, ptr %out, align 8, !dbg !179
  br label %merge64, !dbg !179

merge64:                                          ; preds = %else63, %then62
  %ifval71 = phi i64 [ %concat.i6467, %then62 ], [ %concat.i6470, %else63 ], !dbg !179
  %i = alloca i64, align 8, !dbg !180
  store i64 0, ptr %i, align 8, !dbg !180
    #dbg_declare(ptr %i, !170, !DIExpression(), !181)
  br label %while.cond, !dbg !182

while.cond:                                       ; preds = %while.body, %merge64
  %i72 = load i64, ptr %i, align 8, !dbg !182
  %m73 = load ptr, ptr %m, align 8, !dbg !182
  %v.i6474 = ptrtoint ptr %m73 to i64, !dbg !182
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !182
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 0, !dbg !182
  %pkg_names = load i64, ptr %field76, align 8, !dbg !182
  %call77 = call i64 @List.len(i64 %pkg_names), !dbg !182
  %lt = icmp slt i64 %i72, %call77, !dbg !182
  %lt.i64 = zext i1 %lt to i64, !dbg !182
  %cond78 = trunc i64 %lt.i64 to i1, !dbg !182
  br i1 %cond78, label %while.body, label %while.end, !dbg !182

while.body:                                       ; preds = %while.cond
  %out79 = load ptr, ptr %out, align 8, !dbg !183
  %concat80 = call ptr @__vela_string_concat(ptr %out79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !183
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !183
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !183
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !183
  %concat84 = call ptr @__vela_string_concat(i64 %concat.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !183
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !183
  %concat86 = call ptr @__vela_string_concat(i64 %concat.i6485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !183
  %concat.i6487 = ptrtoint ptr %concat86 to i64, !dbg !183
  %concat88 = call ptr @__vela_string_concat(i64 %concat.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !183
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !183
  store i64 %concat.i6489, ptr %out, align 8, !dbg !183
  %i90 = load i64, ptr %i, align 8, !dbg !184
  %add = add i64 %i90, 1, !dbg !184
  store i64 %add, ptr %i, align 8, !dbg !184
  br label %while.cond, !dbg !184

while.end:                                        ; preds = %while.cond
  %out91 = load ptr, ptr %out, align 8, !dbg !185
  %v.i6492 = ptrtoint ptr %out91 to i64, !dbg !185
  %ret.ptr = inttoptr i64 %v.i6492 to ptr, !dbg !185
  ret ptr %ret.ptr, !dbg !185
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/vendor.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_has", linkageName: "str_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10}
!6 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 9, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "limit", scope: !2, file: !1, line: 10, type: !7)
!9 = !DILocalVariable(name: "ok", scope: !2, file: !1, line: 12, type: !7)
!10 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 13, type: !7)
!11 = !DILocation(line: 7, column: 28, scope: !2)
!12 = !DILocation(line: 8, column: 40, scope: !2)
!13 = !DILocation(line: 9, column: 5, scope: !2)
!14 = !DILocation(line: 9, scope: !2)
!15 = !DILocation(line: 10, column: 5, scope: !2)
!16 = !DILocation(line: 10, scope: !2)
!17 = !DILocation(line: 11, column: 5, scope: !2)
!18 = !DILocation(line: 12, column: 9, scope: !2)
!19 = !DILocation(line: 12, scope: !2)
!20 = !DILocation(line: 13, column: 9, scope: !2)
!21 = !DILocation(line: 13, scope: !2)
!22 = !DILocation(line: 14, column: 9, scope: !2)
!23 = !DILocation(line: 24, column: 5, scope: !2)
!24 = !DILocation(line: 19, column: 15, scope: !2)
!25 = !DILocation(line: 16, column: 20, scope: !2)
!26 = !DILocation(line: 17, column: 19, scope: !2)
!27 = !DILocation(line: 21, column: 17, scope: !2)
!28 = !DILocation(line: 22, column: 11, scope: !2)
!29 = distinct !DISubprogram(name: "is_hex_char", linkageName: "is_hex_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 27, column: 31, scope: !29)
!31 = !DILocation(line: 28, column: 32, scope: !29)
!32 = !DILocation(line: 29, column: 31, scope: !29)
!33 = !DILocation(line: 30, column: 5, scope: !29)
!34 = distinct !DISubprogram(name: "create_vendor_result", linkageName: "create_vendor_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 85, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "create_vendor_manifest", linkageName: "create_vendor_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 95, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "create_registry_policy", linkageName: "create_registry_policy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 108, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "new_vendor_entry", linkageName: "new_vendor_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 116, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "new_vendor_override", linkageName: "new_vendor_override", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 126, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "new_mirror_config", linkageName: "new_mirror_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 134, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "is_valid_checksum", linkageName: "is_valid_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "i", scope: !46, file: !1, line: 144, type: !7)
!49 = !DILocation(line: 143, column: 31, scope: !46)
!50 = !DILocation(line: 144, column: 5, scope: !46)
!51 = !DILocation(line: 144, scope: !46)
!52 = !DILocation(line: 145, column: 5, scope: !46)
!53 = !DILocation(line: 149, column: 5, scope: !46)
!54 = !DILocation(line: 146, column: 43, scope: !46)
!55 = !DILocation(line: 147, column: 11, scope: !46)
!56 = distinct !DISubprogram(name: "vendor_path_for_package", linkageName: "vendor_path_for_package", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 152, column: 5, scope: !56)
!58 = distinct !DISubprogram(name: "has_vendor_entry", linkageName: "has_vendor_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60}
!60 = !DILocalVariable(name: "i", scope: !58, file: !1, line: 156, type: !7)
!61 = !DILocation(line: 156, column: 5, scope: !58)
!62 = !DILocation(line: 156, scope: !58)
!63 = !DILocation(line: 157, column: 5, scope: !58)
!64 = !DILocation(line: 161, column: 5, scope: !58)
!65 = !DILocation(line: 158, column: 37, scope: !58)
!66 = !DILocation(line: 159, column: 11, scope: !58)
!67 = distinct !DISubprogram(name: "find_vendor_index", linkageName: "find_vendor_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69}
!69 = !DILocalVariable(name: "i", scope: !67, file: !1, line: 164, type: !7)
!70 = !DILocation(line: 164, column: 5, scope: !67)
!71 = !DILocation(line: 164, scope: !67)
!72 = !DILocation(line: 165, column: 5, scope: !67)
!73 = !DILocation(line: 169, column: 5, scope: !67)
!74 = !DILocation(line: 166, column: 37, scope: !67)
!75 = !DILocation(line: 167, column: 11, scope: !67)
!76 = distinct !DISubprogram(name: "add_vendor_entry", linkageName: "add_vendor_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 175, column: 26, scope: !76)
!78 = !DILocation(line: 176, column: 25, scope: !76)
!79 = !DILocation(line: 178, column: 43, scope: !76)
!80 = !DILocation(line: 180, column: 36, scope: !76)
!81 = !DILocation(line: 181, column: 5, scope: !76)
!82 = distinct !DISubprogram(name: "verify_entry_checksum", linkageName: "verify_entry_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 185, column: 30, scope: !82)
!84 = !DILocation(line: 186, column: 28, scope: !82)
!85 = !DILocation(line: 188, column: 9, scope: !82)
!86 = !DILocation(line: 190, column: 5, scope: !82)
!87 = distinct !DISubprogram(name: "verify_vendor_integrity", linkageName: "verify_vendor_integrity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89}
!89 = !DILocalVariable(name: "i", scope: !87, file: !1, line: 195, type: !7)
!90 = !DILocation(line: 195, column: 5, scope: !87)
!91 = !DILocation(line: 195, scope: !87)
!92 = !DILocation(line: 196, column: 5, scope: !87)
!93 = !DILocation(line: 205, column: 5, scope: !87)
!94 = !DILocation(line: 198, column: 60, scope: !87)
!95 = !DILocation(line: 201, column: 52, scope: !87)
!96 = !DILocation(line: 203, column: 11, scope: !87)
!97 = distinct !DISubprogram(name: "check_registry_allowed", linkageName: "check_registry_allowed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "i", scope: !97, file: !1, line: 215, type: !7)
!100 = !DILocation(line: 209, column: 25, scope: !97)
!101 = !DILocation(line: 210, column: 56, scope: !97)
!102 = !DILocation(line: 212, column: 37, scope: !97)
!103 = !DILocation(line: 214, column: 45, scope: !97)
!104 = !DILocation(line: 215, column: 5, scope: !97)
!105 = !DILocation(line: 215, scope: !97)
!106 = !DILocation(line: 216, column: 5, scope: !97)
!107 = !DILocation(line: 220, column: 5, scope: !97)
!108 = !DILocation(line: 217, column: 59, scope: !97)
!109 = !DILocation(line: 218, column: 11, scope: !97)
!110 = distinct !DISubprogram(name: "check_vendor_policy", linkageName: "check_vendor_policy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112}
!112 = !DILocalVariable(name: "idx", scope: !110, file: !1, line: 224, type: !7)
!113 = !DILocation(line: 224, column: 9, scope: !110)
!114 = !DILocation(line: 224, scope: !110)
!115 = !DILocation(line: 227, column: 13, scope: !110)
!116 = !DILocation(line: 230, column: 5, scope: !110)
!117 = !DILocation(line: 225, column: 22, scope: !110)
!118 = distinct !DISubprogram(name: "validate_override", linkageName: "validate_override", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 237, column: 9, scope: !118)
!120 = !DILocation(line: 239, column: 32, scope: !118)
!121 = !DILocation(line: 240, column: 38, scope: !118)
!122 = !DILocation(line: 241, column: 36, scope: !118)
!123 = !DILocation(line: 242, column: 5, scope: !118)
!124 = distinct !DISubprogram(name: "apply_override", linkageName: "apply_override", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127}
!126 = !DILocalVariable(name: "err", scope: !124, file: !1, line: 246, type: !7)
!127 = !DILocalVariable(name: "idx", scope: !124, file: !1, line: 248, type: !7)
!128 = !DILocation(line: 246, column: 5, scope: !124)
!129 = !DILocation(line: 246, scope: !124)
!130 = !DILocation(line: 247, column: 20, scope: !124)
!131 = !DILocation(line: 248, column: 5, scope: !124)
!132 = !DILocation(line: 248, scope: !124)
!133 = !DILocation(line: 249, column: 18, scope: !124)
!134 = !DILocation(line: 250, column: 28, scope: !124)
!135 = !DILocation(line: 251, column: 26, scope: !124)
!136 = !DILocation(line: 252, column: 25, scope: !124)
!137 = !DILocation(line: 253, column: 5, scope: !124)
!138 = distinct !DISubprogram(name: "validate_mirror_config", linkageName: "validate_mirror_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 259, column: 33, scope: !138)
!140 = !DILocation(line: 260, column: 32, scope: !138)
!141 = !DILocation(line: 262, column: 9, scope: !138)
!142 = !DILocation(line: 264, column: 5, scope: !138)
!143 = distinct !DISubprogram(name: "validate_vendor_manifest", linkageName: "validate_vendor_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147}
!145 = !DILocalVariable(name: "n", scope: !143, file: !1, line: 270, type: !7)
!146 = !DILocalVariable(name: "i", scope: !143, file: !1, line: 276, type: !7)
!147 = !DILocalVariable(name: "j", scope: !143, file: !1, line: 280, type: !7)
!148 = !DILocation(line: 270, column: 5, scope: !143)
!149 = !DILocation(line: 270, scope: !143)
!150 = !DILocation(line: 271, column: 36, scope: !143)
!151 = !DILocation(line: 272, column: 37, scope: !143)
!152 = !DILocation(line: 273, column: 39, scope: !143)
!153 = !DILocation(line: 274, column: 39, scope: !143)
!154 = !DILocation(line: 275, column: 36, scope: !143)
!155 = !DILocation(line: 276, column: 5, scope: !143)
!156 = !DILocation(line: 276, scope: !143)
!157 = !DILocation(line: 277, column: 5, scope: !143)
!158 = !DILocation(line: 289, column: 5, scope: !143)
!159 = !DILocation(line: 278, column: 40, scope: !143)
!160 = !DILocation(line: 279, column: 43, scope: !143)
!161 = !DILocation(line: 280, column: 9, scope: !143)
!162 = !DILocation(line: 280, scope: !143)
!163 = !DILocation(line: 281, column: 9, scope: !143)
!164 = !DILocation(line: 287, column: 11, scope: !143)
!165 = !DILocation(line: 283, column: 17, scope: !143)
!166 = !DILocation(line: 285, column: 15, scope: !143)
!167 = distinct !DISubprogram(name: "format_vendor_report", linkageName: "format_vendor_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169, !170}
!169 = !DILocalVariable(name: "out", scope: !167, file: !1, line: 295, type: !7)
!170 = !DILocalVariable(name: "i", scope: !167, file: !1, line: 307, type: !7)
!171 = !DILocation(line: 295, column: 5, scope: !167)
!172 = !DILocation(line: 295, scope: !167)
!173 = !DILocation(line: 296, column: 9, scope: !167)
!174 = !DILocation(line: 297, column: 9, scope: !167)
!175 = !DILocation(line: 298, column: 9, scope: !167)
!176 = !DILocation(line: 300, column: 13, scope: !167)
!177 = !DILocation(line: 303, column: 13, scope: !167)
!178 = !DILocation(line: 305, column: 29, scope: !167)
!179 = !DILocation(line: 306, column: 16, scope: !167)
!180 = !DILocation(line: 307, column: 5, scope: !167)
!181 = !DILocation(line: 307, scope: !167)
!182 = !DILocation(line: 308, column: 5, scope: !167)
!183 = !DILocation(line: 309, column: 13, scope: !167)
!184 = !DILocation(line: 310, column: 11, scope: !167)
!185 = !DILocation(line: 312, column: 5, scope: !167)
