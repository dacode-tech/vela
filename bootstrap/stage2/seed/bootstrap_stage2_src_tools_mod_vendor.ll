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
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"package name is required\00" }>
@.vstr.12 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"version is required\00" }>
@.vstr.13 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"invalid checksum format\00" }>
@.vstr.14 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"duplicate entry: \00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"missing checksum for \00" }>
@.vstr.18 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"checksum mismatch for \00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"invalid checksum for \00" }>
@.vstr.21 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"checksum mismatch for \00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"https://registry.vela.dev\00" }>
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"public\00" }>
@.vstr.25 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"package not vendored: \00" }>
@.vstr.26 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"package not vendored: \00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"overrides not allowed by policy\00" }>
@.vstr.29 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"override reason is required\00" }>
@.vstr.30 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"override package name is required\00" }>
@.vstr.31 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"override local path is required\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"override target not found: \00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"mirror name is required\00" }>
@.vstr.37 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"mirror url is required\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"://\00" }>
@.vstr.39 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"mirror url must contain protocol\00" }>
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"versions length mismatch\00" }>
@.vstr.42 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"checksums length mismatch\00" }>
@.vstr.43 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"source_urls length mismatch\00" }>
@.vstr.44 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"local_paths length mismatch\00" }>
@.vstr.45 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vendored flags length mismatch\00" }>
@.vstr.46 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"empty package name at index\00" }>
@.vstr.47 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"empty version at index\00" }>
@.vstr.48 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"duplicate package name\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Vendor Report\0A\00" }>
@.vstr.51 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Directory: \00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.53 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Entries: \00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Size: \00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.57 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Warnings: \00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Errors: \00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.61 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Status: OK\0A\00" }>
@.vstr.62 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"Status: FAILED\0A\00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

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
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17, !tbaa !11
    #dbg_declare(ptr %i, !6, !DIExpression(), !18)
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !19, !tbaa !11
  %call11 = call i64 @len(i64 %haystack10), !dbg !19
  %needle12 = load i64, ptr %needle, align 8, !dbg !19, !tbaa !11
  %call13 = call i64 @len(i64 %needle12), !dbg !19
  %sub = sub i64 %call11, %call13, !dbg !19
  %add = add i64 %sub, 1, !dbg !19
  %limit = alloca i64, align 8, !dbg !19
  store i64 %add, ptr %limit, align 8, !dbg !19
    #dbg_declare(ptr %limit, !8, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge46, %merge9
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
  %ok42 = load i64, ptr %ok, align 8, !dbg !28, !tbaa !11
  %cond43 = trunc i64 %ok42 to i1, !dbg !28
  br i1 %cond43, label %then44, label %else45, !dbg !28

then35:                                           ; preds = %while.body19
  store i64 0, ptr %ok, align 8, !dbg !29, !tbaa !11
  %needle38 = load i64, ptr %needle, align 8, !dbg !30, !tbaa !11
  %call39 = call i64 @len(i64 %needle38), !dbg !30
  store i64 %call39, ptr %j, align 8, !dbg !30, !tbaa !11
  br label %merge37, !dbg !30

else36:                                           ; preds = %while.body19
  br label %merge37, !dbg !30

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !30
  %j40 = load i64, ptr %j, align 8, !dbg !28, !tbaa !11
  %add41 = add i64 %j40, 1, !dbg !28
  store i64 %add41, ptr %j, align 8, !dbg !28, !tbaa !11
  br label %while.cond18, !dbg !28

then44:                                           ; preds = %while.end20
  ret i64 1, !dbg !31

else45:                                           ; preds = %while.end20
  br label %merge46, !dbg !31

merge46:                                          ; preds = %else45
  %i47 = load i64, ptr %i, align 8, !dbg !32, !tbaa !11
  %add48 = add i64 %i47, 1, !dbg !32
  store i64 %add48, ptr %i, align 8, !dbg !32, !tbaa !11
  br label %while.cond, !dbg !32
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @is_hex_char(i64 %0) !dbg !33 {
entry:
  %b = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %b, align 8, !dbg !27
  %b1 = load i64, ptr %b, align 8, !dbg !27, !tbaa !11
  %ge = icmp sge i64 %b1, 48, !dbg !27
  %ge.i64 = zext i1 %ge to i64, !dbg !27
  %cond = trunc i64 %ge.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !27, !tbaa !11
  %le = icmp sle i64 %b2, 57, !dbg !27
  %le.i64 = zext i1 %le to i64, !dbg !27
  %cond3 = trunc i64 %le.i64 to i1, !dbg !27
  br i1 %cond3, label %then4, label %else5, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !34
  %b7 = load i64, ptr %b, align 8, !dbg !34, !tbaa !11
  %ge8 = icmp sge i64 %b7, 97, !dbg !34
  %ge.i649 = zext i1 %ge8 to i64, !dbg !34
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !34
  br i1 %cond10, label %then11, label %else12, !dbg !34

then4:                                            ; preds = %then
  ret i64 1, !dbg !34

else5:                                            ; preds = %then
  br label %merge6, !dbg !34

merge6:                                           ; preds = %else5
  br label %merge, !dbg !34

then11:                                           ; preds = %merge
  %b14 = load i64, ptr %b, align 8, !dbg !34, !tbaa !11
  %le15 = icmp sle i64 %b14, 102, !dbg !34
  %le.i6416 = zext i1 %le15 to i64, !dbg !34
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !34
  br i1 %cond17, label %then18, label %else19, !dbg !34

else12:                                           ; preds = %merge
  br label %merge13, !dbg !35

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !35
  %b22 = load i64, ptr %b, align 8, !dbg !35, !tbaa !11
  %ge23 = icmp sge i64 %b22, 65, !dbg !35
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !35
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !35
  br i1 %cond25, label %then26, label %else27, !dbg !35

then18:                                           ; preds = %then11
  ret i64 1, !dbg !35

else19:                                           ; preds = %then11
  br label %merge20, !dbg !35

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !35

then26:                                           ; preds = %merge13
  %b29 = load i64, ptr %b, align 8, !dbg !35, !tbaa !11
  %le30 = icmp sle i64 %b29, 70, !dbg !35
  %le.i6431 = zext i1 %le30 to i64, !dbg !35
  %cond32 = trunc i64 %le.i6431 to i1, !dbg !35
  br i1 %cond32, label %then33, label %else34, !dbg !35

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !36

merge28:                                          ; preds = %else27, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else27 ], !dbg !36
  ret i64 0, !dbg !37

then33:                                           ; preds = %then26
  ret i64 1, !dbg !36

else34:                                           ; preds = %then26
  br label %merge35, !dbg !36

merge35:                                          ; preds = %else34
  br label %merge28, !dbg !36
}

define i64 @VendorEntry.__field_get_package_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %package_name, !dbg !37
}

define i64 @VendorEntry.__field_set_package_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorEntry.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %version = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %version, !dbg !37
}

define i64 @VendorEntry.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorEntry.__field_get_checksum(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %checksum = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %checksum, !dbg !37
}

define i64 @VendorEntry.__field_set_checksum(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorEntry.__field_get_source_url(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %source_url = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %source_url, !dbg !37
}

define i64 @VendorEntry.__field_set_source_url(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorEntry.__field_get_local_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !37
  %local_path = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %local_path, !dbg !37
}

define i64 @VendorEntry.__field_set_local_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorEntry.__field_get_vendored(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !37
  %vendored = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %vendored, !dbg !37
}

define i64 @VendorEntry.__field_set_vendored(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_pkg_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %pkg_names = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %pkg_names, !dbg !37
}

define i64 @VendorManifest.__field_set_pkg_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_pkg_versions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %pkg_versions = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %pkg_versions, !dbg !37
}

define i64 @VendorManifest.__field_set_pkg_versions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_pkg_checksums(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %pkg_checksums = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %pkg_checksums, !dbg !37
}

define i64 @VendorManifest.__field_set_pkg_checksums(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_pkg_source_urls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %pkg_source_urls = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %pkg_source_urls, !dbg !37
}

define i64 @VendorManifest.__field_set_pkg_source_urls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_pkg_local_paths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !37
  %pkg_local_paths = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %pkg_local_paths, !dbg !37
}

define i64 @VendorManifest.__field_set_pkg_local_paths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_pkg_vendored(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !37
  %pkg_vendored = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %pkg_vendored, !dbg !37
}

define i64 @VendorManifest.__field_set_pkg_vendored(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_vendor_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !37
  %vendor_dir = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %vendor_dir, !dbg !37
}

define i64 @VendorManifest.__field_set_vendor_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_total_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !37
  %total_size = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %total_size, !dbg !37
}

define i64 @VendorManifest.__field_set_total_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorManifest.__field_get_entry_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !37
  %entry_count = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %entry_count, !dbg !37
}

define i64 @VendorManifest.__field_set_entry_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @MirrorConfig.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %name = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %name, !dbg !37
}

define i64 @MirrorConfig.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @MirrorConfig.__field_get_url(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %url = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %url, !dbg !37
}

define i64 @MirrorConfig.__field_set_url(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @MirrorConfig.__field_get_is_default(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %is_default = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %is_default, !dbg !37
}

define i64 @MirrorConfig.__field_set_is_default(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @MirrorConfig.__field_get_verify_transparency(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %verify_transparency = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %verify_transparency, !dbg !37
}

define i64 @MirrorConfig.__field_set_verify_transparency(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @RegistryPolicy.__field_get_allow_registries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %allow_registries = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %allow_registries, !dbg !37
}

define i64 @RegistryPolicy.__field_set_allow_registries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @RegistryPolicy.__field_get_require_vendored(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %require_vendored = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %require_vendored, !dbg !37
}

define i64 @RegistryPolicy.__field_set_require_vendored(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @RegistryPolicy.__field_get_allow_overrides(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %allow_overrides = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %allow_overrides, !dbg !37
}

define i64 @RegistryPolicy.__field_set_allow_overrides(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @RegistryPolicy.__field_get_block_public(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %block_public = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %block_public, !dbg !37
}

define i64 @RegistryPolicy.__field_set_block_public(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorOverride.__field_get_package_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %package_name = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %package_name, !dbg !37
}

define i64 @VendorOverride.__field_set_package_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorOverride.__field_get_local_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %local_path = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %local_path, !dbg !37
}

define i64 @VendorOverride.__field_set_local_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorOverride.__field_get_checksum(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %checksum = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %checksum, !dbg !37
}

define i64 @VendorOverride.__field_set_checksum(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorOverride.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %reason = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %reason, !dbg !37
}

define i64 @VendorOverride.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorResult.__field_get_vendor_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %vendor_dir = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %vendor_dir, !dbg !37
}

define i64 @VendorResult.__field_set_vendor_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorResult.__field_get_entry_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  %entry_count = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %entry_count, !dbg !37
}

define i64 @VendorResult.__field_set_entry_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorResult.__field_get_total_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %total_size = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %total_size, !dbg !37
}

define i64 @VendorResult.__field_set_total_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorResult.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  %warnings = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %warnings, !dbg !37
}

define i64 @VendorResult.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorResult.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !37
  %errors = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %errors, !dbg !37
}

define i64 @VendorResult.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @VendorResult.__field_get_success(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !37
  %success = load i64, ptr %f.ptr, align 8, !dbg !37
  ret i64 %success, !dbg !37
}

define i64 @VendorResult.__field_set_success(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !37
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !37
  store i64 %1, ptr %f.ptr, align 8, !dbg !37
  ret i64 0, !dbg !37
}

define i64 @create_vendor_result() !dbg !38 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !39
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 0, ptr %field1, align 8, !dbg !39
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 0, ptr %field2, align 8, !dbg !39
  %call = call i64 @List.new(), !dbg !39
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !39
  store i64 %call, ptr %field3, align 8, !dbg !39
  %call4 = call i64 @List.new(), !dbg !39
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !39
  store i64 %call4, ptr %field5, align 8, !dbg !39
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !39
  store i64 1, ptr %field6, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  ret i64 %struct.i64, !dbg !39
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @create_vendor_manifest() !dbg !40 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %call = call i64 @List.new(), !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %call, ptr %field, align 8, !dbg !41
  %call1 = call i64 @List.new(), !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %call1, ptr %field2, align 8, !dbg !41
  %call3 = call i64 @List.new(), !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %call3, ptr %field4, align 8, !dbg !41
  %call5 = call i64 @List.new(), !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %call5, ptr %field6, align 8, !dbg !41
  %call7 = call i64 @List.new(), !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 %call7, ptr %field8, align 8, !dbg !41
  %call9 = call i64 @List.new(), !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 %call9, ptr %field10, align 8, !dbg !41
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !41
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !41
  store i64 0, ptr %field12, align 8, !dbg !41
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !41
  store i64 0, ptr %field13, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  ret i64 %struct.i64, !dbg !41
}

define i64 @create_registry_policy() !dbg !42 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %call = call i64 @List.new(), !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %call, ptr %field, align 8, !dbg !43
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 0, ptr %field1, align 8, !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 0, ptr %field2, align 8, !dbg !43
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 0, ptr %field3, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  ret i64 %struct.i64, !dbg !43
}

define i64 @new_vendor_entry(i64 %0, i64 %1) !dbg !44 {
entry:
  %name = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %name, align 8, !dbg !43
  %version = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %version, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %name1 = load i64, ptr %name, align 8, !dbg !45, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %name1, ptr %field, align 8, !dbg !45
  %version2 = load i64, ptr %version, align 8, !dbg !45, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %version2, ptr %field3, align 8, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !45
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 0, ptr %field7, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45
}

define i64 @new_vendor_override(i64 %0, i64 %1, i64 %2) !dbg !46 {
entry:
  %name = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %name, align 8, !dbg !45
  %path = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %path, align 8, !dbg !45
  %reason = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %reason, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %name1 = load i64, ptr %name, align 8, !dbg !47, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %name1, ptr %field, align 8, !dbg !47
  %path2 = load i64, ptr %path, align 8, !dbg !47, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %path2, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !47
  %reason5 = load i64, ptr %reason, align 8, !dbg !47, !tbaa !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 %reason5, ptr %field6, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  ret i64 %struct.i64, !dbg !47
}

define i64 @new_mirror_config(i64 %0, i64 %1) !dbg !48 {
entry:
  %name = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %name, align 8, !dbg !47
  %url = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %url, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %name1 = load i64, ptr %name, align 8, !dbg !49, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %name1, ptr %field, align 8, !dbg !49
  %url2 = load i64, ptr %url, align 8, !dbg !49, !tbaa !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %url2, ptr %field3, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 0, ptr %field4, align 8, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 1, ptr %field5, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

define i64 @is_valid_checksum(i64 %0) !dbg !50 {
entry:
  %checksum = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %checksum, align 8, !dbg !49
  %checksum1 = load i64, ptr %checksum, align 8, !dbg !49, !tbaa !11
  %call = call i64 @len(i64 %checksum1), !dbg !49
  %ne = icmp ne i64 %call, 64, !dbg !49
  %ne.i64 = zext i1 %ne to i64, !dbg !49
  %cond = trunc i64 %ne.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret i64 0, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !54
  store i64 0, ptr %i, align 8, !dbg !54, !tbaa !11
    #dbg_declare(ptr %i, !52, !DIExpression(), !55)
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %merge10, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !56, !tbaa !11
  %lt = icmp slt i64 %i2, 64, !dbg !56
  %lt.i64 = zext i1 %lt to i64, !dbg !56
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !56
  br i1 %cond3, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  %checksum4 = load i64, ptr %checksum, align 8, !dbg !56, !tbaa !11
  %i5 = load i64, ptr %i, align 8, !dbg !56, !tbaa !11
  %chr = call i64 @byte_at(i64 %checksum4, i64 %i5), !dbg !56
  %call6 = call i64 @is_hex_char(i64 %chr), !dbg !56
  %not.cmp = icmp eq i64 %call6, 0, !dbg !56
  %not = zext i1 %not.cmp to i64, !dbg !56
  %cond7 = trunc i64 %not to i1, !dbg !56
  br i1 %cond7, label %then8, label %else9, !dbg !56

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !57

then8:                                            ; preds = %while.body
  ret i64 0, !dbg !58

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !58

merge10:                                          ; preds = %else9
  %i11 = load i64, ptr %i, align 8, !dbg !59, !tbaa !11
  %add = add i64 %i11, 1, !dbg !59
  store i64 %add, ptr %i, align 8, !dbg !59, !tbaa !11
  br label %while.cond, !dbg !59
}

define i64 @vendor_path_for_package(i64 %0, i64 %1, i64 %2) !dbg !60 {
entry:
  %vendor_dir = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %vendor_dir, align 8, !dbg !57
  %pkg_name = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %pkg_name, align 8, !dbg !57
  %version = alloca i64, align 8, !dbg !57
  store i64 %2, ptr %version, align 8, !dbg !57
  %vendor_dir1 = load i64, ptr %vendor_dir, align 8, !dbg !61, !tbaa !11
  %pkg_name2 = load i64, ptr %pkg_name, align 8, !dbg !61, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %vendor_dir1, i64 %pkg_name2), !dbg !61
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !61
  %version4 = load i64, ptr %version, align 8, !dbg !61, !tbaa !11
  %concat5 = call i64 @__vela_string_concat(i64 %concat3, i64 %version4), !dbg !61
  ret i64 %concat5, !dbg !61
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @has_vendor_entry(i64 %0, i64 %1) !dbg !62 {
entry:
  %m = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %m, align 8, !dbg !61
  %name = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %name, align 8, !dbg !61
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65, !tbaa !11
    #dbg_declare(ptr %i, !64, !DIExpression(), !66)
  br label %while.cond, !dbg !67

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !67, !tbaa !11
  %m2 = load i64, ptr %m, align 8, !dbg !67, !tbaa !11
  %s.ptr = inttoptr i64 %m2 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %pkg_names = load i64, ptr %field, align 8, !dbg !67
  %call = call i64 @List.len(i64 %pkg_names), !dbg !67
  %lt = icmp slt i64 %i1, %call, !dbg !67
  %lt.i64 = zext i1 %lt to i64, !dbg !67
  %cond = trunc i64 %lt.i64 to i1, !dbg !67
  br i1 %cond, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %m3 = load i64, ptr %m, align 8, !dbg !67, !tbaa !11
  %s.ptr4 = inttoptr i64 %m3 to ptr, !dbg !67
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !67
  %pkg_names6 = load i64, ptr %field5, align 8, !dbg !67
  %i7 = load i64, ptr %i, align 8, !dbg !67, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_names6, i64 %i7), !dbg !67
  %name8 = load i64, ptr %name, align 8, !dbg !67, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !67
  %cond9 = trunc i64 %streq to i1, !dbg !67
  br i1 %cond9, label %then, label %else, !dbg !67

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !68

then:                                             ; preds = %while.body
  ret i64 1, !dbg !69

else:                                             ; preds = %while.body
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !70, !tbaa !11
  %add = add i64 %i10, 1, !dbg !70
  store i64 %add, ptr %i, align 8, !dbg !70, !tbaa !11
  br label %while.cond, !dbg !70
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @find_vendor_index(i64 %0, i64 %1) !dbg !71 {
entry:
  %m = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %m, align 8, !dbg !68
  %name = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %name, align 8, !dbg !68
  %i = alloca i64, align 8, !dbg !74
  store i64 0, ptr %i, align 8, !dbg !74, !tbaa !11
    #dbg_declare(ptr %i, !73, !DIExpression(), !75)
  br label %while.cond, !dbg !76

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !76, !tbaa !11
  %m2 = load i64, ptr %m, align 8, !dbg !76, !tbaa !11
  %s.ptr = inttoptr i64 %m2 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !76
  %pkg_names = load i64, ptr %field, align 8, !dbg !76
  %call = call i64 @List.len(i64 %pkg_names), !dbg !76
  %lt = icmp slt i64 %i1, %call, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond, label %while.body, label %while.end, !dbg !76

while.body:                                       ; preds = %while.cond
  %m3 = load i64, ptr %m, align 8, !dbg !76, !tbaa !11
  %s.ptr4 = inttoptr i64 %m3 to ptr, !dbg !76
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !76
  %pkg_names6 = load i64, ptr %field5, align 8, !dbg !76
  %i7 = load i64, ptr %i, align 8, !dbg !76, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_names6, i64 %i7), !dbg !76
  %name8 = load i64, ptr %name, align 8, !dbg !76, !tbaa !11
  %streq = call i64 @str_eq(i64 %tget, i64 %name8), !dbg !76
  %cond9 = trunc i64 %streq to i1, !dbg !76
  br i1 %cond9, label %then, label %else, !dbg !76

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !77

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !78, !tbaa !11
  ret i64 %i10, !dbg !78

else:                                             ; preds = %while.body
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !79, !tbaa !11
  %add = add i64 %i11, 1, !dbg !79
  store i64 %add, ptr %i, align 8, !dbg !79, !tbaa !11
  br label %while.cond, !dbg !79
}

define i64 @vendor_manifest_entry_count(i64 %0) !dbg !80 {
entry:
  %m = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %m, align 8, !dbg !77
  %m1 = load i64, ptr %m, align 8, !dbg !81, !tbaa !11
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !81
  %entry_count = load i64, ptr %field, align 8, !dbg !81
  ret i64 %entry_count, !dbg !81
}

define i64 @vendor_manifest_entry_name(i64 %0, i64 %1) !dbg !82 {
entry:
  %m = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %m, align 8, !dbg !81
  %i = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %i, align 8, !dbg !81
  %i1 = load i64, ptr %i, align 8, !dbg !81, !tbaa !11
  %lt = icmp slt i64 %i1, 0, !dbg !81
  %lt.i64 = zext i1 %lt to i64, !dbg !81
  %or.l = trunc i64 %lt.i64 to i1, !dbg !81
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !81

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !81, !tbaa !11
  %m3 = load i64, ptr %m, align 8, !dbg !81, !tbaa !11
  %s.ptr = inttoptr i64 %m3 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !81
  %pkg_names = load i64, ptr %field, align 8, !dbg !81
  %call = call i64 @List.len(i64 %pkg_names), !dbg !81
  %ge = icmp sge i64 %i2, %call, !dbg !81
  %ge.i64 = zext i1 %ge to i64, !dbg !81
  br label %or.merge, !dbg !81

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !81
  %cond = trunc i64 %or to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !83

else:                                             ; preds = %or.merge
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %m4 = load i64, ptr %m, align 8, !dbg !84, !tbaa !11
  %s.ptr5 = inttoptr i64 %m4 to ptr, !dbg !84
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !84
  %pkg_names7 = load i64, ptr %field6, align 8, !dbg !84
  %i8 = load i64, ptr %i, align 8, !dbg !84, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_names7, i64 %i8), !dbg !84
  ret i64 %tget, !dbg !84
}

define i64 @vendor_manifest_entry_version(i64 %0, i64 %1) !dbg !85 {
entry:
  %m = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %m, align 8, !dbg !84
  %i = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %i, align 8, !dbg !84
  %i1 = load i64, ptr %i, align 8, !dbg !84, !tbaa !11
  %lt = icmp slt i64 %i1, 0, !dbg !84
  %lt.i64 = zext i1 %lt to i64, !dbg !84
  %or.l = trunc i64 %lt.i64 to i1, !dbg !84
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !84

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !84, !tbaa !11
  %m3 = load i64, ptr %m, align 8, !dbg !84, !tbaa !11
  %s.ptr = inttoptr i64 %m3 to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !84
  %pkg_versions = load i64, ptr %field, align 8, !dbg !84
  %call = call i64 @List.len(i64 %pkg_versions), !dbg !84
  %ge = icmp sge i64 %i2, %call, !dbg !84
  %ge.i64 = zext i1 %ge to i64, !dbg !84
  br label %or.merge, !dbg !84

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !84
  %cond = trunc i64 %or to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !86

else:                                             ; preds = %or.merge
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %m4 = load i64, ptr %m, align 8, !dbg !87, !tbaa !11
  %s.ptr5 = inttoptr i64 %m4 to ptr, !dbg !87
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !87
  %pkg_versions7 = load i64, ptr %field6, align 8, !dbg !87
  %i8 = load i64, ptr %i, align 8, !dbg !87, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_versions7, i64 %i8), !dbg !87
  ret i64 %tget, !dbg !87
}

define i64 @vendor_manifest_entry_source_dir(i64 %0, i64 %1) !dbg !88 {
entry:
  %m = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %m, align 8, !dbg !87
  %i = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %i, align 8, !dbg !87
  %i1 = load i64, ptr %i, align 8, !dbg !87, !tbaa !11
  %lt = icmp slt i64 %i1, 0, !dbg !87
  %lt.i64 = zext i1 %lt to i64, !dbg !87
  %or.l = trunc i64 %lt.i64 to i1, !dbg !87
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !87

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !87, !tbaa !11
  %m3 = load i64, ptr %m, align 8, !dbg !87, !tbaa !11
  %s.ptr = inttoptr i64 %m3 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !87
  %pkg_source_urls = load i64, ptr %field, align 8, !dbg !87
  %call = call i64 @List.len(i64 %pkg_source_urls), !dbg !87
  %ge = icmp sge i64 %i2, %call, !dbg !87
  %ge.i64 = zext i1 %ge to i64, !dbg !87
  br label %or.merge, !dbg !87

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !87
  %cond = trunc i64 %or to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !89

else:                                             ; preds = %or.merge
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %m4 = load i64, ptr %m, align 8, !dbg !90, !tbaa !11
  %s.ptr5 = inttoptr i64 %m4 to ptr, !dbg !90
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !90
  %pkg_source_urls7 = load i64, ptr %field6, align 8, !dbg !90
  %i8 = load i64, ptr %i, align 8, !dbg !90, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_source_urls7, i64 %i8), !dbg !90
  ret i64 %tget, !dbg !90
}

define i64 @vendor_manifest_entry_vendor_dir(i64 %0, i64 %1) !dbg !91 {
entry:
  %m = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %m, align 8, !dbg !90
  %i = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %i, align 8, !dbg !90
  %i1 = load i64, ptr %i, align 8, !dbg !90, !tbaa !11
  %lt = icmp slt i64 %i1, 0, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %or.l = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !90

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !90, !tbaa !11
  %m3 = load i64, ptr %m, align 8, !dbg !90, !tbaa !11
  %s.ptr = inttoptr i64 %m3 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !90
  %pkg_local_paths = load i64, ptr %field, align 8, !dbg !90
  %call = call i64 @List.len(i64 %pkg_local_paths), !dbg !90
  %ge = icmp sge i64 %i2, %call, !dbg !90
  %ge.i64 = zext i1 %ge to i64, !dbg !90
  br label %or.merge, !dbg !90

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !90
  %cond = trunc i64 %or to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !92

else:                                             ; preds = %or.merge
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %m4 = load i64, ptr %m, align 8, !dbg !93, !tbaa !11
  %s.ptr5 = inttoptr i64 %m4 to ptr, !dbg !93
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !93
  %pkg_local_paths7 = load i64, ptr %field6, align 8, !dbg !93
  %i8 = load i64, ptr %i, align 8, !dbg !93, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_local_paths7, i64 %i8), !dbg !93
  ret i64 %tget, !dbg !93
}

define i64 @vendor_manifest_entry_vendored(i64 %0, i64 %1) !dbg !94 {
entry:
  %m = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %m, align 8, !dbg !93
  %i = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %i, align 8, !dbg !93
  %i1 = load i64, ptr %i, align 8, !dbg !93, !tbaa !11
  %lt = icmp slt i64 %i1, 0, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %or.l = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !93

or.rhs:                                           ; preds = %entry
  %i2 = load i64, ptr %i, align 8, !dbg !93, !tbaa !11
  %m3 = load i64, ptr %m, align 8, !dbg !93, !tbaa !11
  %s.ptr = inttoptr i64 %m3 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !93
  %pkg_vendored = load i64, ptr %field, align 8, !dbg !93
  %call = call i64 @List.len(i64 %pkg_vendored), !dbg !93
  %ge = icmp sge i64 %i2, %call, !dbg !93
  %ge.i64 = zext i1 %ge to i64, !dbg !93
  br label %or.merge, !dbg !93

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ge.i64, %or.rhs ], !dbg !93
  %cond = trunc i64 %or to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !95

else:                                             ; preds = %or.merge
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %m4 = load i64, ptr %m, align 8, !dbg !96, !tbaa !11
  %s.ptr5 = inttoptr i64 %m4 to ptr, !dbg !96
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !96
  %pkg_vendored7 = load i64, ptr %field6, align 8, !dbg !96
  %i8 = load i64, ptr %i, align 8, !dbg !96, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_vendored7, i64 %i8), !dbg !96
  ret i64 %tget, !dbg !96
}

define i64 @add_vendor_entry(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !97 {
entry:
  %m = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %m, align 8, !dbg !96
  %name = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %name, align 8, !dbg !96
  %ver = alloca i64, align 8, !dbg !96
  store i64 %2, ptr %ver, align 8, !dbg !96
  %cksum = alloca i64, align 8, !dbg !96
  store i64 %3, ptr %cksum, align 8, !dbg !96
  %url = alloca i64, align 8, !dbg !96
  store i64 %4, ptr %url, align 8, !dbg !96
  %vendored = alloca i64, align 8, !dbg !96
  store i64 %5, ptr %vendored, align 8, !dbg !96
  %name1 = load i64, ptr %name, align 8, !dbg !96, !tbaa !11
  %call = call i64 @len(i64 %name1), !dbg !96
  %eq = icmp eq i64 %call, 0, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %ver2 = load i64, ptr %ver, align 8, !dbg !98, !tbaa !11
  %call3 = call i64 @len(i64 %ver2), !dbg !98
  %eq4 = icmp eq i64 %call3, 0, !dbg !98
  %eq.i645 = zext i1 %eq4 to i64, !dbg !98
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !98
  br i1 %cond6, label %then7, label %else8, !dbg !98

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !99

else8:                                            ; preds = %merge
  br label %merge9, !dbg !99

merge9:                                           ; preds = %else8
  %cksum10 = load i64, ptr %cksum, align 8, !dbg !99, !tbaa !11
  %call11 = call i64 @len(i64 %cksum10), !dbg !99
  %gt = icmp sgt i64 %call11, 0, !dbg !99
  %gt.i64 = zext i1 %gt to i64, !dbg !99
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !99
  br i1 %cond12, label %then13, label %else14, !dbg !99

then13:                                           ; preds = %merge9
  %cksum16 = load i64, ptr %cksum, align 8, !dbg !99, !tbaa !11
  %call17 = call i64 @is_valid_checksum(i64 %cksum16), !dbg !99
  %not.cmp = icmp eq i64 %call17, 0, !dbg !99
  %not = zext i1 %not.cmp to i64, !dbg !99
  %cond18 = trunc i64 %not to i1, !dbg !99
  br i1 %cond18, label %then19, label %else20, !dbg !99

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !100

merge15:                                          ; preds = %else14, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else14 ], !dbg !100
  %m22 = load i64, ptr %m, align 8, !dbg !100, !tbaa !11
  %name23 = load i64, ptr %name, align 8, !dbg !100, !tbaa !11
  %call24 = call i64 @has_vendor_entry(i64 %m22, i64 %name23), !dbg !100
  %cond25 = trunc i64 %call24 to i1, !dbg !100
  br i1 %cond25, label %then26, label %else27, !dbg !100

then19:                                           ; preds = %then13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !100

else20:                                           ; preds = %then13
  br label %merge21, !dbg !100

merge21:                                          ; preds = %else20
  br label %merge15, !dbg !100

then26:                                           ; preds = %merge15
  %name29 = load i64, ptr %name, align 8, !dbg !101, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %name29), !dbg !101
  ret i64 %concat, !dbg !101

else27:                                           ; preds = %merge15
  br label %merge28, !dbg !101

merge28:                                          ; preds = %else27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !102
}

define i64 @verify_entry_checksum(i64 %0, i64 %1, i64 %2) !dbg !103 {
entry:
  %actual = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %actual, align 8, !dbg !102
  %expected = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %expected, align 8, !dbg !102
  %pkg_name = alloca i64, align 8, !dbg !102
  store i64 %2, ptr %pkg_name, align 8, !dbg !102
  %expected1 = load i64, ptr %expected, align 8, !dbg !102, !tbaa !11
  %call = call i64 @len(i64 %expected1), !dbg !102
  %eq = icmp eq i64 %call, 0, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !104

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %actual2 = load i64, ptr %actual, align 8, !dbg !104, !tbaa !11
  %call3 = call i64 @len(i64 %actual2), !dbg !104
  %eq4 = icmp eq i64 %call3, 0, !dbg !104
  %eq.i645 = zext i1 %eq4 to i64, !dbg !104
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !104
  br i1 %cond6, label %then7, label %else8, !dbg !104

then7:                                            ; preds = %merge
  %pkg_name10 = load i64, ptr %pkg_name, align 8, !dbg !105, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %pkg_name10), !dbg !105
  ret i64 %concat, !dbg !105

else8:                                            ; preds = %merge
  br label %merge9, !dbg !105

merge9:                                           ; preds = %else8
  %actual11 = load i64, ptr %actual, align 8, !dbg !105, !tbaa !11
  %expected12 = load i64, ptr %expected, align 8, !dbg !105, !tbaa !11
  %streq = call i64 @str_eq(i64 %actual11, i64 %expected12), !dbg !105
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !105
  %strne = zext i1 %strne.cmp to i64, !dbg !105
  %cond13 = trunc i64 %strne to i1, !dbg !105
  br i1 %cond13, label %then14, label %else15, !dbg !105

then14:                                           ; preds = %merge9
  %pkg_name17 = load i64, ptr %pkg_name, align 8, !dbg !106, !tbaa !11
  %concat18 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %pkg_name17), !dbg !106
  ret i64 %concat18, !dbg !106

else15:                                           ; preds = %merge9
  br label %merge16, !dbg !106

merge16:                                          ; preds = %else15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !107
}

define i64 @verify_vendor_integrity(i64 %0, i64 %1) !dbg !108 {
entry:
  %m = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %m, align 8, !dbg !107
  %expected = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %expected, align 8, !dbg !107
  %i = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i, align 8, !dbg !111, !tbaa !11
    #dbg_declare(ptr %i, !110, !DIExpression(), !112)
  br label %while.cond, !dbg !113

while.cond:                                       ; preds = %merge33, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !113, !tbaa !11
  %m2 = load i64, ptr %m, align 8, !dbg !113, !tbaa !11
  %s.ptr = inttoptr i64 %m2 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !113
  %pkg_checksums = load i64, ptr %field, align 8, !dbg !113
  %call = call i64 @List.len(i64 %pkg_checksums), !dbg !113
  %lt = icmp slt i64 %i1, %call, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond, label %while.body, label %while.end, !dbg !113

while.body:                                       ; preds = %while.cond
  %m3 = load i64, ptr %m, align 8, !dbg !113, !tbaa !11
  %s.ptr4 = inttoptr i64 %m3 to ptr, !dbg !113
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !113
  %pkg_checksums6 = load i64, ptr %field5, align 8, !dbg !113
  %i7 = load i64, ptr %i, align 8, !dbg !113, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_checksums6, i64 %i7), !dbg !113
  %call8 = call i64 @len(i64 %tget), !dbg !113
  %gt = icmp sgt i64 %call8, 0, !dbg !113
  %gt.i64 = zext i1 %gt to i64, !dbg !113
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !113
  br i1 %cond9, label %then, label %else, !dbg !113

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !114

then:                                             ; preds = %while.body
  %m10 = load i64, ptr %m, align 8, !dbg !113, !tbaa !11
  %s.ptr11 = inttoptr i64 %m10 to ptr, !dbg !113
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !113
  %pkg_checksums13 = load i64, ptr %field12, align 8, !dbg !113
  %i14 = load i64, ptr %i, align 8, !dbg !113, !tbaa !11
  %tget15 = call i64 @__typed_list_get_8(i64 %pkg_checksums13, i64 %i14), !dbg !113
  %call16 = call i64 @is_valid_checksum(i64 %tget15), !dbg !113
  %not.cmp = icmp eq i64 %call16, 0, !dbg !113
  %not = zext i1 %not.cmp to i64, !dbg !113
  %cond17 = trunc i64 %not to i1, !dbg !113
  br i1 %cond17, label %then18, label %else19, !dbg !113

else:                                             ; preds = %while.body
  br label %merge, !dbg !115

merge:                                            ; preds = %else, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else ], !dbg !115
  %i26 = load i64, ptr %i, align 8, !dbg !115, !tbaa !11
  %expected27 = load i64, ptr %expected, align 8, !dbg !115, !tbaa !11
  %tlen = call i64 @__typed_list_len(i64 %expected27), !dbg !115
  %lt28 = icmp slt i64 %i26, %tlen, !dbg !115
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !115
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !115
  br i1 %cond30, label %then31, label %else32, !dbg !115

then18:                                           ; preds = %then
  %m21 = load i64, ptr %m, align 8, !dbg !115, !tbaa !11
  %s.ptr22 = inttoptr i64 %m21 to ptr, !dbg !115
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !115
  %pkg_names = load i64, ptr %field23, align 8, !dbg !115
  %i24 = load i64, ptr %i, align 8, !dbg !115, !tbaa !11
  %tget25 = call i64 @__typed_list_get_8(i64 %pkg_names, i64 %i24), !dbg !115
  %istr = call i64 @__vela_i64_to_string(i64 %tget25), !dbg !115
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr), !dbg !115
  ret i64 %concat, !dbg !115

else19:                                           ; preds = %then
  br label %merge20, !dbg !115

merge20:                                          ; preds = %else19
  br label %merge, !dbg !115

then31:                                           ; preds = %merge
  %expected34 = load i64, ptr %expected, align 8, !dbg !115, !tbaa !11
  %i35 = load i64, ptr %i, align 8, !dbg !115, !tbaa !11
  %tget36 = call i64 @__typed_list_get_8(i64 %expected34, i64 %i35), !dbg !115
  %call37 = call i64 @len(i64 %tget36), !dbg !115
  %gt38 = icmp sgt i64 %call37, 0, !dbg !115
  %gt.i6439 = zext i1 %gt38 to i64, !dbg !115
  %cond40 = trunc i64 %gt.i6439 to i1, !dbg !115
  br i1 %cond40, label %then41, label %else42, !dbg !115

else32:                                           ; preds = %merge
  br label %merge33, !dbg !116

merge33:                                          ; preds = %else32, %merge43
  %ifval66 = phi i64 [ %ifval65, %merge43 ], [ 0, %else32 ], !dbg !116
  %i67 = load i64, ptr %i, align 8, !dbg !117, !tbaa !11
  %add = add i64 %i67, 1, !dbg !117
  store i64 %add, ptr %i, align 8, !dbg !117, !tbaa !11
  br label %while.cond, !dbg !117

then41:                                           ; preds = %then31
  %m44 = load i64, ptr %m, align 8, !dbg !115, !tbaa !11
  %s.ptr45 = inttoptr i64 %m44 to ptr, !dbg !115
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !115
  %pkg_checksums47 = load i64, ptr %field46, align 8, !dbg !115
  %i48 = load i64, ptr %i, align 8, !dbg !115, !tbaa !11
  %tget49 = call i64 @__typed_list_get_8(i64 %pkg_checksums47, i64 %i48), !dbg !115
  %expected50 = load i64, ptr %expected, align 8, !dbg !115, !tbaa !11
  %i51 = load i64, ptr %i, align 8, !dbg !115, !tbaa !11
  %tget52 = call i64 @__typed_list_get_8(i64 %expected50, i64 %i51), !dbg !115
  %ne = icmp ne i64 %tget49, %tget52, !dbg !115
  %ne.i64 = zext i1 %ne to i64, !dbg !115
  %cond53 = trunc i64 %ne.i64 to i1, !dbg !115
  br i1 %cond53, label %then54, label %else55, !dbg !115

else42:                                           ; preds = %then31
  br label %merge43, !dbg !116

merge43:                                          ; preds = %else42, %merge56
  %ifval65 = phi i64 [ 0, %merge56 ], [ 0, %else42 ], !dbg !116
  br label %merge33, !dbg !116

then54:                                           ; preds = %then41
  %m57 = load i64, ptr %m, align 8, !dbg !116, !tbaa !11
  %s.ptr58 = inttoptr i64 %m57 to ptr, !dbg !116
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 0, !dbg !116
  %pkg_names60 = load i64, ptr %field59, align 8, !dbg !116
  %i61 = load i64, ptr %i, align 8, !dbg !116, !tbaa !11
  %tget62 = call i64 @__typed_list_get_8(i64 %pkg_names60, i64 %i61), !dbg !116
  %istr63 = call i64 @__vela_i64_to_string(i64 %tget62), !dbg !116
  %concat64 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %istr63), !dbg !116
  ret i64 %concat64, !dbg !116

else55:                                           ; preds = %then41
  br label %merge56, !dbg !116

merge56:                                          ; preds = %else55
  br label %merge43, !dbg !116
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__typed_list_len(i64)

define i64 @check_registry_allowed(i64 %0, i64 %1) !dbg !118 {
entry:
  %url = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %url, align 8, !dbg !114
  %policy = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %policy, align 8, !dbg !114
  %url1 = load i64, ptr %url, align 8, !dbg !114, !tbaa !11
  %call = call i64 @len(i64 %url1), !dbg !114
  %eq = icmp eq i64 %call, 0, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  ret i64 0, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  %url2 = load i64, ptr %url, align 8, !dbg !121, !tbaa !11
  %call3 = call i64 @starts_with(i64 %url2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !121
  %cond4 = trunc i64 %call3 to i1, !dbg !121
  br i1 %cond4, label %then5, label %else6, !dbg !121

then5:                                            ; preds = %merge
  ret i64 1, !dbg !122

else6:                                            ; preds = %merge
  br label %merge7, !dbg !122

merge7:                                           ; preds = %else6
  %policy8 = load i64, ptr %policy, align 8, !dbg !122, !tbaa !11
  %s.ptr = inttoptr i64 %policy8 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !122
  %block_public = load i64, ptr %field, align 8, !dbg !122
  %cond9 = trunc i64 %block_public to i1, !dbg !122
  br i1 %cond9, label %then10, label %else11, !dbg !122

then10:                                           ; preds = %merge7
  %url13 = load i64, ptr %url, align 8, !dbg !122, !tbaa !11
  %call14 = call i64 @str_has(i64 %url13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !122
  %cond15 = trunc i64 %call14 to i1, !dbg !122
  br i1 %cond15, label %then16, label %else17, !dbg !122

else11:                                           ; preds = %merge7
  br label %merge12, !dbg !123

merge12:                                          ; preds = %else11, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else11 ], !dbg !123
  %policy19 = load i64, ptr %policy, align 8, !dbg !123, !tbaa !11
  %s.ptr20 = inttoptr i64 %policy19 to ptr, !dbg !123
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !123
  %allow_registries = load i64, ptr %field21, align 8, !dbg !123
  %call22 = call i64 @List.len(i64 %allow_registries), !dbg !123
  %eq23 = icmp eq i64 %call22, 0, !dbg !123
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !123
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !123
  br i1 %cond25, label %then26, label %else27, !dbg !123

then16:                                           ; preds = %then10
  ret i64 0, !dbg !123

else17:                                           ; preds = %then10
  br label %merge18, !dbg !123

merge18:                                          ; preds = %else17
  br label %merge12, !dbg !123

then26:                                           ; preds = %merge12
  ret i64 1, !dbg !124

else27:                                           ; preds = %merge12
  br label %merge28, !dbg !124

merge28:                                          ; preds = %else27
  %i = alloca i64, align 8, !dbg !125
  store i64 0, ptr %i, align 8, !dbg !125, !tbaa !11
    #dbg_declare(ptr %i, !120, !DIExpression(), !126)
  br label %while.cond, !dbg !127

while.cond:                                       ; preds = %merge46, %merge28
  %i29 = load i64, ptr %i, align 8, !dbg !127, !tbaa !11
  %policy30 = load i64, ptr %policy, align 8, !dbg !127, !tbaa !11
  %s.ptr31 = inttoptr i64 %policy30 to ptr, !dbg !127
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !127
  %allow_registries33 = load i64, ptr %field32, align 8, !dbg !127
  %call34 = call i64 @List.len(i64 %allow_registries33), !dbg !127
  %lt = icmp slt i64 %i29, %call34, !dbg !127
  %lt.i64 = zext i1 %lt to i64, !dbg !127
  %cond35 = trunc i64 %lt.i64 to i1, !dbg !127
  br i1 %cond35, label %while.body, label %while.end, !dbg !127

while.body:                                       ; preds = %while.cond
  %url36 = load i64, ptr %url, align 8, !dbg !127, !tbaa !11
  %policy37 = load i64, ptr %policy, align 8, !dbg !127, !tbaa !11
  %s.ptr38 = inttoptr i64 %policy37 to ptr, !dbg !127
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !127
  %allow_registries40 = load i64, ptr %field39, align 8, !dbg !127
  %i41 = load i64, ptr %i, align 8, !dbg !127, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %allow_registries40, i64 %i41), !dbg !127
  %call42 = call i64 @starts_with(i64 %url36, i64 %tget), !dbg !127
  %cond43 = trunc i64 %call42 to i1, !dbg !127
  br i1 %cond43, label %then44, label %else45, !dbg !127

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !128

then44:                                           ; preds = %while.body
  ret i64 1, !dbg !129

else45:                                           ; preds = %while.body
  br label %merge46, !dbg !129

merge46:                                          ; preds = %else45
  %i47 = load i64, ptr %i, align 8, !dbg !130, !tbaa !11
  %add = add i64 %i47, 1, !dbg !130
  store i64 %add, ptr %i, align 8, !dbg !130, !tbaa !11
  br label %while.cond, !dbg !130
}

declare i64 @starts_with(i64, i64)

define i64 @check_vendor_policy(i64 %0, i64 %1, i64 %2) !dbg !131 {
entry:
  %policy = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %policy, align 8, !dbg !128
  %m = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %m, align 8, !dbg !128
  %pkg_name = alloca i64, align 8, !dbg !128
  store i64 %2, ptr %pkg_name, align 8, !dbg !128
  %policy1 = load i64, ptr %policy, align 8, !dbg !128, !tbaa !11
  %s.ptr = inttoptr i64 %policy1 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !128
  %require_vendored = load i64, ptr %field, align 8, !dbg !128
  %cond = trunc i64 %require_vendored to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  %m2 = load i64, ptr %m, align 8, !dbg !134, !tbaa !11
  %pkg_name3 = load i64, ptr %pkg_name, align 8, !dbg !134, !tbaa !11
  %call = call i64 @find_vendor_index(i64 %m2, i64 %pkg_name3), !dbg !134
  %idx = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %idx, align 8, !dbg !134
    #dbg_declare(ptr %idx, !133, !DIExpression(), !135)
  %lt = icmp slt i64 %call, 0, !dbg !134
  %lt.i64 = zext i1 %lt to i64, !dbg !134
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !134
  br i1 %cond4, label %then5, label %else6, !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !136

merge:                                            ; preds = %else, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else ], !dbg !136
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !137

then5:                                            ; preds = %then
  %pkg_name8 = load i64, ptr %pkg_name, align 8, !dbg !138, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %pkg_name8), !dbg !138
  ret i64 %concat, !dbg !138

else6:                                            ; preds = %then
  br label %merge7, !dbg !138

merge7:                                           ; preds = %else6
  %m9 = load i64, ptr %m, align 8, !dbg !138, !tbaa !11
  %s.ptr10 = inttoptr i64 %m9 to ptr, !dbg !138
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 5, !dbg !138
  %pkg_vendored = load i64, ptr %field11, align 8, !dbg !138
  %tget = call i64 @__typed_list_get_8(i64 %pkg_vendored, i64 %call), !dbg !138
  %ne = icmp ne i64 %tget, 1, !dbg !138
  %ne.i64 = zext i1 %ne to i64, !dbg !138
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !138
  br i1 %cond12, label %then13, label %else14, !dbg !138

then13:                                           ; preds = %merge7
  %pkg_name16 = load i64, ptr %pkg_name, align 8, !dbg !136, !tbaa !11
  %concat17 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %pkg_name16), !dbg !136
  ret i64 %concat17, !dbg !136

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !136

merge15:                                          ; preds = %else14
  br label %merge, !dbg !136
}

define i64 @validate_override(i64 %0, i64 %1) !dbg !139 {
entry:
  %ovr = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %ovr, align 8, !dbg !137
  %policy = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %policy, align 8, !dbg !137
  %policy1 = load i64, ptr %policy, align 8, !dbg !137, !tbaa !11
  %s.ptr = inttoptr i64 %policy1 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !137
  %allow_overrides = load i64, ptr %field, align 8, !dbg !137
  %not.cmp = icmp eq i64 %allow_overrides, 0, !dbg !137
  %not = zext i1 %not.cmp to i64, !dbg !137
  %cond = trunc i64 %not to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %ovr2 = load i64, ptr %ovr, align 8, !dbg !140, !tbaa !11
  %s.ptr3 = inttoptr i64 %ovr2 to ptr, !dbg !140
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !140
  %reason = load i64, ptr %field4, align 8, !dbg !140
  %call = call i64 @len(i64 %reason), !dbg !140
  %eq = icmp eq i64 %call, 0, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond5, label %then6, label %else7, !dbg !140

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !141

else7:                                            ; preds = %merge
  br label %merge8, !dbg !141

merge8:                                           ; preds = %else7
  %ovr9 = load i64, ptr %ovr, align 8, !dbg !141, !tbaa !11
  %s.ptr10 = inttoptr i64 %ovr9 to ptr, !dbg !141
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !141
  %package_name = load i64, ptr %field11, align 8, !dbg !141
  %call12 = call i64 @len(i64 %package_name), !dbg !141
  %eq13 = icmp eq i64 %call12, 0, !dbg !141
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !141
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !141
  br i1 %cond15, label %then16, label %else17, !dbg !141

then16:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !142

else17:                                           ; preds = %merge8
  br label %merge18, !dbg !142

merge18:                                          ; preds = %else17
  %ovr19 = load i64, ptr %ovr, align 8, !dbg !142, !tbaa !11
  %s.ptr20 = inttoptr i64 %ovr19 to ptr, !dbg !142
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !142
  %local_path = load i64, ptr %field21, align 8, !dbg !142
  %call22 = call i64 @len(i64 %local_path), !dbg !142
  %eq23 = icmp eq i64 %call22, 0, !dbg !142
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !142
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !142
  br i1 %cond25, label %then26, label %else27, !dbg !142

then26:                                           ; preds = %merge18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !143

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !143

merge28:                                          ; preds = %else27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !144
}

define i64 @apply_override(i64 %0, i64 %1, i64 %2) !dbg !145 {
entry:
  %m = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %m, align 8, !dbg !144
  %ovr = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %ovr, align 8, !dbg !144
  %policy = alloca i64, align 8, !dbg !144
  store i64 %2, ptr %policy, align 8, !dbg !144
  %ovr1 = load i64, ptr %ovr, align 8, !dbg !149, !tbaa !11
  %policy2 = load i64, ptr %policy, align 8, !dbg !149, !tbaa !11
  %call = call i64 @validate_override(i64 %ovr1, i64 %policy2), !dbg !149
  %err = alloca i64, align 8, !dbg !149
  store i64 %call, ptr %err, align 8, !dbg !149
    #dbg_declare(ptr %err, !147, !DIExpression(), !150)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !149
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !149
  %strne = zext i1 %strne.cmp to i64, !dbg !149
  %cond = trunc i64 %strne to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  ret i64 %call, !dbg !151

else:                                             ; preds = %entry
  br label %merge, !dbg !151

merge:                                            ; preds = %else
  %m3 = load i64, ptr %m, align 8, !dbg !152, !tbaa !11
  %ovr4 = load i64, ptr %ovr, align 8, !dbg !152, !tbaa !11
  %s.ptr = inttoptr i64 %ovr4 to ptr, !dbg !152
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !152
  %package_name = load i64, ptr %field, align 8, !dbg !152
  %call5 = call i64 @find_vendor_index(i64 %m3, i64 %package_name), !dbg !152
  %idx = alloca i64, align 8, !dbg !152
  store i64 %call5, ptr %idx, align 8, !dbg !152
    #dbg_declare(ptr %idx, !148, !DIExpression(), !153)
  %lt = icmp slt i64 %call5, 0, !dbg !152
  %lt.i64 = zext i1 %lt to i64, !dbg !152
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !152
  br i1 %cond6, label %then7, label %else8, !dbg !152

then7:                                            ; preds = %merge
  %ovr10 = load i64, ptr %ovr, align 8, !dbg !154, !tbaa !11
  %s.ptr11 = inttoptr i64 %ovr10 to ptr, !dbg !154
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !154
  %package_name13 = load i64, ptr %field12, align 8, !dbg !154
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %package_name13), !dbg !154
  ret i64 %concat, !dbg !154

else8:                                            ; preds = %merge
  br label %merge9, !dbg !154

merge9:                                           ; preds = %else8
  %ovr14 = load i64, ptr %ovr, align 8, !dbg !155, !tbaa !11
  %s.ptr15 = inttoptr i64 %ovr14 to ptr, !dbg !155
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !155
  %local_path = load i64, ptr %field16, align 8, !dbg !155
  %m17 = load i64, ptr %m, align 8, !dbg !155, !tbaa !11
  %s.ptr18 = inttoptr i64 %m17 to ptr, !dbg !155
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !155
  %pkg_local_paths = load i64, ptr %field19, align 8, !dbg !155
  %tget = call i64 @__typed_list_get_8(i64 %pkg_local_paths, i64 %call5), !dbg !155
  %ovr20 = load i64, ptr %ovr, align 8, !dbg !156, !tbaa !11
  %s.ptr21 = inttoptr i64 %ovr20 to ptr, !dbg !156
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !156
  %checksum = load i64, ptr %field22, align 8, !dbg !156
  %m23 = load i64, ptr %m, align 8, !dbg !156, !tbaa !11
  %s.ptr24 = inttoptr i64 %m23 to ptr, !dbg !156
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !156
  %pkg_checksums = load i64, ptr %field25, align 8, !dbg !156
  %tget26 = call i64 @__typed_list_get_8(i64 %pkg_checksums, i64 %call5), !dbg !156
  %m27 = load i64, ptr %m, align 8, !dbg !157, !tbaa !11
  %s.ptr28 = inttoptr i64 %m27 to ptr, !dbg !157
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 5, !dbg !157
  %pkg_vendored = load i64, ptr %field29, align 8, !dbg !157
  %tget30 = call i64 @__typed_list_get_8(i64 %pkg_vendored, i64 %call5), !dbg !157
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !158
}

define i64 @validate_mirror_config(i64 %0) !dbg !159 {
entry:
  %mirror = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %mirror, align 8, !dbg !158
  %mirror1 = load i64, ptr %mirror, align 8, !dbg !158, !tbaa !11
  %s.ptr = inttoptr i64 %mirror1 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !158
  %name = load i64, ptr %field, align 8, !dbg !158
  %call = call i64 @len(i64 %name), !dbg !158
  %eq = icmp eq i64 %call, 0, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !160

else:                                             ; preds = %entry
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %mirror2 = load i64, ptr %mirror, align 8, !dbg !160, !tbaa !11
  %s.ptr3 = inttoptr i64 %mirror2 to ptr, !dbg !160
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !160
  %url = load i64, ptr %field4, align 8, !dbg !160
  %call5 = call i64 @len(i64 %url), !dbg !160
  %eq6 = icmp eq i64 %call5, 0, !dbg !160
  %eq.i647 = zext i1 %eq6 to i64, !dbg !160
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !160
  br i1 %cond8, label %then9, label %else10, !dbg !160

then9:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !161

else10:                                           ; preds = %merge
  br label %merge11, !dbg !161

merge11:                                          ; preds = %else10
  %mirror12 = load i64, ptr %mirror, align 8, !dbg !161, !tbaa !11
  %s.ptr13 = inttoptr i64 %mirror12 to ptr, !dbg !161
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !161
  %url15 = load i64, ptr %field14, align 8, !dbg !161
  %call16 = call i64 @str_has(i64 %url15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !161
  %not.cmp = icmp eq i64 %call16, 0, !dbg !161
  %not = zext i1 %not.cmp to i64, !dbg !161
  %cond17 = trunc i64 %not to i1, !dbg !161
  br i1 %cond17, label %then18, label %else19, !dbg !161

then18:                                           ; preds = %merge11
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !162

else19:                                           ; preds = %merge11
  br label %merge20, !dbg !162

merge20:                                          ; preds = %else19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !163
}

define i64 @validate_vendor_manifest(i64 %0) !dbg !164 {
entry:
  %m = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %m, align 8, !dbg !163
  %m1 = load i64, ptr %m, align 8, !dbg !169, !tbaa !11
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !169
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !169
  %pkg_names = load i64, ptr %field, align 8, !dbg !169
  %call = call i64 @List.len(i64 %pkg_names), !dbg !169
  %n = alloca i64, align 8, !dbg !169
  store i64 %call, ptr %n, align 8, !dbg !169
    #dbg_declare(ptr %n, !166, !DIExpression(), !170)
  %m2 = load i64, ptr %m, align 8, !dbg !169, !tbaa !11
  %s.ptr3 = inttoptr i64 %m2 to ptr, !dbg !169
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !169
  %pkg_versions = load i64, ptr %field4, align 8, !dbg !169
  %call5 = call i64 @List.len(i64 %pkg_versions), !dbg !169
  %ne = icmp ne i64 %call5, %call, !dbg !169
  %ne.i64 = zext i1 %ne to i64, !dbg !169
  %cond = trunc i64 %ne.i64 to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !171

else:                                             ; preds = %entry
  br label %merge, !dbg !171

merge:                                            ; preds = %else
  %m6 = load i64, ptr %m, align 8, !dbg !171, !tbaa !11
  %s.ptr7 = inttoptr i64 %m6 to ptr, !dbg !171
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !171
  %pkg_checksums = load i64, ptr %field8, align 8, !dbg !171
  %call9 = call i64 @List.len(i64 %pkg_checksums), !dbg !171
  %ne10 = icmp ne i64 %call9, %call, !dbg !171
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !171
  %cond12 = trunc i64 %ne.i6411 to i1, !dbg !171
  br i1 %cond12, label %then13, label %else14, !dbg !171

then13:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !172

else14:                                           ; preds = %merge
  br label %merge15, !dbg !172

merge15:                                          ; preds = %else14
  %m16 = load i64, ptr %m, align 8, !dbg !172, !tbaa !11
  %s.ptr17 = inttoptr i64 %m16 to ptr, !dbg !172
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !172
  %pkg_source_urls = load i64, ptr %field18, align 8, !dbg !172
  %call19 = call i64 @List.len(i64 %pkg_source_urls), !dbg !172
  %ne20 = icmp ne i64 %call19, %call, !dbg !172
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !172
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !172
  br i1 %cond22, label %then23, label %else24, !dbg !172

then23:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !173

else24:                                           ; preds = %merge15
  br label %merge25, !dbg !173

merge25:                                          ; preds = %else24
  %m26 = load i64, ptr %m, align 8, !dbg !173, !tbaa !11
  %s.ptr27 = inttoptr i64 %m26 to ptr, !dbg !173
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !173
  %pkg_local_paths = load i64, ptr %field28, align 8, !dbg !173
  %call29 = call i64 @List.len(i64 %pkg_local_paths), !dbg !173
  %ne30 = icmp ne i64 %call29, %call, !dbg !173
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !173
  %cond32 = trunc i64 %ne.i6431 to i1, !dbg !173
  br i1 %cond32, label %then33, label %else34, !dbg !173

then33:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !174

else34:                                           ; preds = %merge25
  br label %merge35, !dbg !174

merge35:                                          ; preds = %else34
  %m36 = load i64, ptr %m, align 8, !dbg !174, !tbaa !11
  %s.ptr37 = inttoptr i64 %m36 to ptr, !dbg !174
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 5, !dbg !174
  %pkg_vendored = load i64, ptr %field38, align 8, !dbg !174
  %call39 = call i64 @List.len(i64 %pkg_vendored), !dbg !174
  %ne40 = icmp ne i64 %call39, %call, !dbg !174
  %ne.i6441 = zext i1 %ne40 to i64, !dbg !174
  %cond42 = trunc i64 %ne.i6441 to i1, !dbg !174
  br i1 %cond42, label %then43, label %else44, !dbg !174

then43:                                           ; preds = %merge35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !175

else44:                                           ; preds = %merge35
  br label %merge45, !dbg !175

merge45:                                          ; preds = %else44
  %i = alloca i64, align 8, !dbg !176
  store i64 0, ptr %i, align 8, !dbg !176, !tbaa !11
    #dbg_declare(ptr %i, !167, !DIExpression(), !177)
  br label %while.cond, !dbg !178

while.cond:                                       ; preds = %while.end73, %merge45
  %i46 = load i64, ptr %i, align 8, !dbg !178, !tbaa !11
  %lt = icmp slt i64 %i46, %call, !dbg !178
  %lt.i64 = zext i1 %lt to i64, !dbg !178
  %cond47 = trunc i64 %lt.i64 to i1, !dbg !178
  br i1 %cond47, label %while.body, label %while.end, !dbg !178

while.body:                                       ; preds = %while.cond
  %m48 = load i64, ptr %m, align 8, !dbg !178, !tbaa !11
  %s.ptr49 = inttoptr i64 %m48 to ptr, !dbg !178
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !178
  %pkg_names51 = load i64, ptr %field50, align 8, !dbg !178
  %i52 = load i64, ptr %i, align 8, !dbg !178, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_names51, i64 %i52), !dbg !178
  %call53 = call i64 @len(i64 %tget), !dbg !178
  %eq = icmp eq i64 %call53, 0, !dbg !178
  %eq.i64 = zext i1 %eq to i64, !dbg !178
  %cond54 = trunc i64 %eq.i64 to i1, !dbg !178
  br i1 %cond54, label %then55, label %else56, !dbg !178

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !179

then55:                                           ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !180

else56:                                           ; preds = %while.body
  br label %merge57, !dbg !180

merge57:                                          ; preds = %else56
  %m58 = load i64, ptr %m, align 8, !dbg !180, !tbaa !11
  %s.ptr59 = inttoptr i64 %m58 to ptr, !dbg !180
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !180
  %pkg_versions61 = load i64, ptr %field60, align 8, !dbg !180
  %i62 = load i64, ptr %i, align 8, !dbg !180, !tbaa !11
  %tget63 = call i64 @__typed_list_get_8(i64 %pkg_versions61, i64 %i62), !dbg !180
  %call64 = call i64 @len(i64 %tget63), !dbg !180
  %eq65 = icmp eq i64 %call64, 0, !dbg !180
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !180
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !180
  br i1 %cond67, label %then68, label %else69, !dbg !180

then68:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !181

else69:                                           ; preds = %merge57
  br label %merge70, !dbg !181

merge70:                                          ; preds = %else69
  %j = alloca i64, align 8, !dbg !182
  store i64 0, ptr %j, align 8, !dbg !182, !tbaa !11
    #dbg_declare(ptr %j, !168, !DIExpression(), !183)
  br label %while.cond71, !dbg !184

while.cond71:                                     ; preds = %merge96, %merge70
  %j74 = load i64, ptr %j, align 8, !dbg !184, !tbaa !11
  %i75 = load i64, ptr %i, align 8, !dbg !184, !tbaa !11
  %lt76 = icmp slt i64 %j74, %i75, !dbg !184
  %lt.i6477 = zext i1 %lt76 to i64, !dbg !184
  %cond78 = trunc i64 %lt.i6477 to i1, !dbg !184
  br i1 %cond78, label %while.body72, label %while.end73, !dbg !184

while.body72:                                     ; preds = %while.cond71
  %m79 = load i64, ptr %m, align 8, !dbg !184, !tbaa !11
  %s.ptr80 = inttoptr i64 %m79 to ptr, !dbg !184
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 0, !dbg !184
  %pkg_names82 = load i64, ptr %field81, align 8, !dbg !184
  %j83 = load i64, ptr %j, align 8, !dbg !184, !tbaa !11
  %tget84 = call i64 @__typed_list_get_8(i64 %pkg_names82, i64 %j83), !dbg !184
  %m85 = load i64, ptr %m, align 8, !dbg !184, !tbaa !11
  %s.ptr86 = inttoptr i64 %m85 to ptr, !dbg !184
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !184
  %pkg_names88 = load i64, ptr %field87, align 8, !dbg !184
  %i89 = load i64, ptr %i, align 8, !dbg !184, !tbaa !11
  %tget90 = call i64 @__typed_list_get_8(i64 %pkg_names88, i64 %i89), !dbg !184
  %eq91 = icmp eq i64 %tget84, %tget90, !dbg !184
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !184
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !184
  br i1 %cond93, label %then94, label %else95, !dbg !184

while.end73:                                      ; preds = %while.cond71
  %i98 = load i64, ptr %i, align 8, !dbg !185, !tbaa !11
  %add99 = add i64 %i98, 1, !dbg !185
  store i64 %add99, ptr %i, align 8, !dbg !185, !tbaa !11
  br label %while.cond, !dbg !185

then94:                                           ; preds = %while.body72
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !186

else95:                                           ; preds = %while.body72
  br label %merge96, !dbg !186

merge96:                                          ; preds = %else95
  %j97 = load i64, ptr %j, align 8, !dbg !187, !tbaa !11
  %add = add i64 %j97, 1, !dbg !187
  store i64 %add, ptr %j, align 8, !dbg !187, !tbaa !11
  br label %while.cond71, !dbg !187
}

define i64 @format_vendor_report(i64 %0, i64 %1) !dbg !188 {
entry:
  %m = alloca i64, align 8, !dbg !179
  store i64 %0, ptr %m, align 8, !dbg !179
  %result = alloca i64, align 8, !dbg !179
  store i64 %1, ptr %result, align 8, !dbg !179
  %out = alloca i64, align 8, !dbg !192
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !192, !tbaa !11
    #dbg_declare(ptr %out, !190, !DIExpression(), !193)
  %out1 = load i64, ptr %out, align 8, !dbg !194, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %out1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !194
  %m2 = load i64, ptr %m, align 8, !dbg !194, !tbaa !11
  %s.ptr = inttoptr i64 %m2 to ptr, !dbg !194
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !194
  %vendor_dir = load i64, ptr %field, align 8, !dbg !194
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %vendor_dir), !dbg !194
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  store i64 %concat4, ptr %out, align 8, !dbg !194, !tbaa !11
  %out5 = load i64, ptr %out, align 8, !dbg !195, !tbaa !11
  %concat6 = call i64 @__vela_string_concat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !195
  %m7 = load i64, ptr %m, align 8, !dbg !195, !tbaa !11
  %s.ptr8 = inttoptr i64 %m7 to ptr, !dbg !195
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 8, !dbg !195
  %entry_count = load i64, ptr %field9, align 8, !dbg !195
  %istr = call i64 @__vela_i64_to_string(i64 %entry_count), !dbg !195
  %concat10 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr), !dbg !195
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !195
  store i64 %concat11, ptr %out, align 8, !dbg !195, !tbaa !11
  %out12 = load i64, ptr %out, align 8, !dbg !196, !tbaa !11
  %concat13 = call i64 @__vela_string_concat(i64 %out12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !196
  %m14 = load i64, ptr %m, align 8, !dbg !196, !tbaa !11
  %s.ptr15 = inttoptr i64 %m14 to ptr, !dbg !196
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 7, !dbg !196
  %total_size = load i64, ptr %field16, align 8, !dbg !196
  %istr17 = call i64 @__vela_i64_to_string(i64 %total_size), !dbg !196
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr17), !dbg !196
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !196
  store i64 %concat19, ptr %out, align 8, !dbg !196, !tbaa !11
  %result20 = load i64, ptr %result, align 8, !dbg !196, !tbaa !11
  %s.ptr21 = inttoptr i64 %result20 to ptr, !dbg !196
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !196
  %warnings = load i64, ptr %field22, align 8, !dbg !196
  %call = call i64 @List.len(i64 %warnings), !dbg !196
  %gt = icmp sgt i64 %call, 0, !dbg !196
  %gt.i64 = zext i1 %gt to i64, !dbg !196
  %cond = trunc i64 %gt.i64 to i1, !dbg !196
  br i1 %cond, label %then, label %else, !dbg !196

then:                                             ; preds = %entry
  %out23 = load i64, ptr %out, align 8, !dbg !197, !tbaa !11
  %concat24 = call i64 @__vela_string_concat(i64 %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !197
  %result25 = load i64, ptr %result, align 8, !dbg !197, !tbaa !11
  %s.ptr26 = inttoptr i64 %result25 to ptr, !dbg !197
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !197
  %warnings28 = load i64, ptr %field27, align 8, !dbg !197
  %call29 = call i64 @List.len(i64 %warnings28), !dbg !197
  %istr30 = call i64 @__vela_i64_to_string(i64 %call29), !dbg !197
  %concat31 = call i64 @__vela_string_concat(i64 %concat24, i64 %istr30), !dbg !197
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !197
  store i64 %concat32, ptr %out, align 8, !dbg !197, !tbaa !11
  br label %merge, !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat32, %then ], [ 0, %else ], !dbg !197
  %result33 = load i64, ptr %result, align 8, !dbg !197, !tbaa !11
  %s.ptr34 = inttoptr i64 %result33 to ptr, !dbg !197
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !197
  %errors = load i64, ptr %field35, align 8, !dbg !197
  %call36 = call i64 @List.len(i64 %errors), !dbg !197
  %gt37 = icmp sgt i64 %call36, 0, !dbg !197
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !197
  %cond39 = trunc i64 %gt.i6438 to i1, !dbg !197
  br i1 %cond39, label %then40, label %else41, !dbg !197

then40:                                           ; preds = %merge
  %out43 = load i64, ptr %out, align 8, !dbg !198, !tbaa !11
  %concat44 = call i64 @__vela_string_concat(i64 %out43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !198
  %result45 = load i64, ptr %result, align 8, !dbg !198, !tbaa !11
  %s.ptr46 = inttoptr i64 %result45 to ptr, !dbg !198
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 4, !dbg !198
  %errors48 = load i64, ptr %field47, align 8, !dbg !198
  %call49 = call i64 @List.len(i64 %errors48), !dbg !198
  %istr50 = call i64 @__vela_i64_to_string(i64 %call49), !dbg !198
  %concat51 = call i64 @__vela_string_concat(i64 %concat44, i64 %istr50), !dbg !198
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !198
  store i64 %concat52, ptr %out, align 8, !dbg !198, !tbaa !11
  br label %merge42, !dbg !198

else41:                                           ; preds = %merge
  br label %merge42, !dbg !198

merge42:                                          ; preds = %else41, %then40
  %ifval53 = phi i64 [ %concat52, %then40 ], [ 0, %else41 ], !dbg !198
  %result54 = load i64, ptr %result, align 8, !dbg !198, !tbaa !11
  %s.ptr55 = inttoptr i64 %result54 to ptr, !dbg !198
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 5, !dbg !198
  %success = load i64, ptr %field56, align 8, !dbg !198
  %cond57 = trunc i64 %success to i1, !dbg !198
  br i1 %cond57, label %then58, label %else59, !dbg !198

then58:                                           ; preds = %merge42
  %out61 = load i64, ptr %out, align 8, !dbg !199, !tbaa !11
  %concat62 = call i64 @__vela_string_concat(i64 %out61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !199
  store i64 %concat62, ptr %out, align 8, !dbg !199, !tbaa !11
  br label %merge60, !dbg !199

else59:                                           ; preds = %merge42
  %out63 = load i64, ptr %out, align 8, !dbg !200, !tbaa !11
  %concat64 = call i64 @__vela_string_concat(i64 %out63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !200
  store i64 %concat64, ptr %out, align 8, !dbg !200, !tbaa !11
  br label %merge60, !dbg !200

merge60:                                          ; preds = %else59, %then58
  %ifval65 = phi i64 [ %concat62, %then58 ], [ %concat64, %else59 ], !dbg !200
  %i = alloca i64, align 8, !dbg !201
  store i64 0, ptr %i, align 8, !dbg !201, !tbaa !11
    #dbg_declare(ptr %i, !191, !DIExpression(), !202)
  br label %while.cond, !dbg !203

while.cond:                                       ; preds = %while.body, %merge60
  %i66 = load i64, ptr %i, align 8, !dbg !203, !tbaa !11
  %m67 = load i64, ptr %m, align 8, !dbg !203, !tbaa !11
  %s.ptr68 = inttoptr i64 %m67 to ptr, !dbg !203
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 0, !dbg !203
  %pkg_names = load i64, ptr %field69, align 8, !dbg !203
  %call70 = call i64 @List.len(i64 %pkg_names), !dbg !203
  %lt = icmp slt i64 %i66, %call70, !dbg !203
  %lt.i64 = zext i1 %lt to i64, !dbg !203
  %cond71 = trunc i64 %lt.i64 to i1, !dbg !203
  br i1 %cond71, label %while.body, label %while.end, !dbg !203

while.body:                                       ; preds = %while.cond
  %out72 = load i64, ptr %out, align 8, !dbg !204, !tbaa !11
  %concat73 = call i64 @__vela_string_concat(i64 %out72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !204
  %m74 = load i64, ptr %m, align 8, !dbg !204, !tbaa !11
  %s.ptr75 = inttoptr i64 %m74 to ptr, !dbg !204
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 0, !dbg !204
  %pkg_names77 = load i64, ptr %field76, align 8, !dbg !204
  %i78 = load i64, ptr %i, align 8, !dbg !204, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %pkg_names77, i64 %i78), !dbg !204
  %istr79 = call i64 @__vela_i64_to_string(i64 %tget), !dbg !204
  %concat80 = call i64 @__vela_string_concat(i64 %concat73, i64 %istr79), !dbg !204
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !204
  %m82 = load i64, ptr %m, align 8, !dbg !204, !tbaa !11
  %s.ptr83 = inttoptr i64 %m82 to ptr, !dbg !204
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !204
  %pkg_versions = load i64, ptr %field84, align 8, !dbg !204
  %i85 = load i64, ptr %i, align 8, !dbg !204, !tbaa !11
  %tget86 = call i64 @__typed_list_get_8(i64 %pkg_versions, i64 %i85), !dbg !204
  %istr87 = call i64 @__vela_i64_to_string(i64 %tget86), !dbg !204
  %concat88 = call i64 @__vela_string_concat(i64 %concat81, i64 %istr87), !dbg !204
  %concat89 = call i64 @__vela_string_concat(i64 %concat88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !204
  store i64 %concat89, ptr %out, align 8, !dbg !204, !tbaa !11
  %i90 = load i64, ptr %i, align 8, !dbg !205, !tbaa !11
  %add = add i64 %i90, 1, !dbg !205
  store i64 %add, ptr %i, align 8, !dbg !205, !tbaa !11
  br label %while.cond, !dbg !205

while.end:                                        ; preds = %while.cond
  %out91 = load i64, ptr %out, align 8, !dbg !206, !tbaa !11
  ret i64 %out91, !dbg !206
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
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 7, column: 28, scope: !2)
!16 = !DILocation(line: 8, column: 40, scope: !2)
!17 = !DILocation(line: 9, column: 5, scope: !2)
!18 = !DILocation(line: 9, scope: !2)
!19 = !DILocation(line: 10, column: 5, scope: !2)
!20 = !DILocation(line: 10, scope: !2)
!21 = !DILocation(line: 11, column: 5, scope: !2)
!22 = !DILocation(line: 12, column: 9, scope: !2)
!23 = !DILocation(line: 12, scope: !2)
!24 = !DILocation(line: 13, column: 9, scope: !2)
!25 = !DILocation(line: 13, scope: !2)
!26 = !DILocation(line: 14, column: 9, scope: !2)
!27 = !DILocation(line: 24, column: 5, scope: !2)
!28 = !DILocation(line: 19, column: 15, scope: !2)
!29 = !DILocation(line: 16, column: 20, scope: !2)
!30 = !DILocation(line: 17, column: 19, scope: !2)
!31 = !DILocation(line: 21, column: 17, scope: !2)
!32 = !DILocation(line: 22, column: 11, scope: !2)
!33 = distinct !DISubprogram(name: "is_hex_char", linkageName: "is_hex_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 27, column: 31, scope: !33)
!35 = !DILocation(line: 28, column: 32, scope: !33)
!36 = !DILocation(line: 29, column: 31, scope: !33)
!37 = !DILocation(line: 30, column: 5, scope: !33)
!38 = distinct !DISubprogram(name: "create_vendor_result", linkageName: "create_vendor_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 85, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "create_vendor_manifest", linkageName: "create_vendor_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 95, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "create_registry_policy", linkageName: "create_registry_policy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 108, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "new_vendor_entry", linkageName: "new_vendor_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 116, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "new_vendor_override", linkageName: "new_vendor_override", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 126, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "new_mirror_config", linkageName: "new_mirror_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 134, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "is_valid_checksum", linkageName: "is_valid_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 144, type: !7)
!53 = !DILocation(line: 143, column: 31, scope: !50)
!54 = !DILocation(line: 144, column: 5, scope: !50)
!55 = !DILocation(line: 144, scope: !50)
!56 = !DILocation(line: 145, column: 5, scope: !50)
!57 = !DILocation(line: 149, column: 5, scope: !50)
!58 = !DILocation(line: 146, column: 43, scope: !50)
!59 = !DILocation(line: 147, column: 11, scope: !50)
!60 = distinct !DISubprogram(name: "vendor_path_for_package", linkageName: "vendor_path_for_package", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 152, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "has_vendor_entry", linkageName: "has_vendor_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64}
!64 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 156, type: !7)
!65 = !DILocation(line: 156, column: 5, scope: !62)
!66 = !DILocation(line: 156, scope: !62)
!67 = !DILocation(line: 157, column: 5, scope: !62)
!68 = !DILocation(line: 161, column: 5, scope: !62)
!69 = !DILocation(line: 158, column: 37, scope: !62)
!70 = !DILocation(line: 159, column: 11, scope: !62)
!71 = distinct !DISubprogram(name: "find_vendor_index", linkageName: "find_vendor_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "i", scope: !71, file: !1, line: 164, type: !7)
!74 = !DILocation(line: 164, column: 5, scope: !71)
!75 = !DILocation(line: 164, scope: !71)
!76 = !DILocation(line: 165, column: 5, scope: !71)
!77 = !DILocation(line: 169, column: 5, scope: !71)
!78 = !DILocation(line: 166, column: 37, scope: !71)
!79 = !DILocation(line: 167, column: 11, scope: !71)
!80 = distinct !DISubprogram(name: "vendor_manifest_entry_count", linkageName: "vendor_manifest_entry_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 172, column: 62, scope: !80)
!82 = distinct !DISubprogram(name: "vendor_manifest_entry_name", linkageName: "vendor_manifest_entry_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 174, column: 42, scope: !82)
!84 = !DILocation(line: 175, column: 5, scope: !82)
!85 = distinct !DISubprogram(name: "vendor_manifest_entry_version", linkageName: "vendor_manifest_entry_version", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 178, column: 45, scope: !85)
!87 = !DILocation(line: 179, column: 5, scope: !85)
!88 = distinct !DISubprogram(name: "vendor_manifest_entry_source_dir", linkageName: "vendor_manifest_entry_source_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 182, column: 48, scope: !88)
!90 = !DILocation(line: 183, column: 5, scope: !88)
!91 = distinct !DISubprogram(name: "vendor_manifest_entry_vendor_dir", linkageName: "vendor_manifest_entry_vendor_dir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 186, column: 48, scope: !91)
!93 = !DILocation(line: 187, column: 5, scope: !91)
!94 = distinct !DISubprogram(name: "vendor_manifest_entry_vendored", linkageName: "vendor_manifest_entry_vendored", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 190, column: 45, scope: !94)
!96 = !DILocation(line: 191, column: 5, scope: !94)
!97 = distinct !DISubprogram(name: "add_vendor_entry", linkageName: "add_vendor_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 197, column: 26, scope: !97)
!99 = !DILocation(line: 198, column: 25, scope: !97)
!100 = !DILocation(line: 200, column: 43, scope: !97)
!101 = !DILocation(line: 202, column: 36, scope: !97)
!102 = !DILocation(line: 203, column: 5, scope: !97)
!103 = distinct !DISubprogram(name: "verify_entry_checksum", linkageName: "verify_entry_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 207, column: 30, scope: !103)
!105 = !DILocation(line: 208, column: 28, scope: !103)
!106 = !DILocation(line: 210, column: 9, scope: !103)
!107 = !DILocation(line: 212, column: 5, scope: !103)
!108 = distinct !DISubprogram(name: "verify_vendor_integrity", linkageName: "verify_vendor_integrity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110}
!110 = !DILocalVariable(name: "i", scope: !108, file: !1, line: 217, type: !7)
!111 = !DILocation(line: 217, column: 5, scope: !108)
!112 = !DILocation(line: 217, scope: !108)
!113 = !DILocation(line: 218, column: 5, scope: !108)
!114 = !DILocation(line: 227, column: 5, scope: !108)
!115 = !DILocation(line: 220, column: 60, scope: !108)
!116 = !DILocation(line: 223, column: 52, scope: !108)
!117 = !DILocation(line: 225, column: 11, scope: !108)
!118 = distinct !DISubprogram(name: "check_registry_allowed", linkageName: "check_registry_allowed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120}
!120 = !DILocalVariable(name: "i", scope: !118, file: !1, line: 237, type: !7)
!121 = !DILocation(line: 231, column: 25, scope: !118)
!122 = !DILocation(line: 232, column: 56, scope: !118)
!123 = !DILocation(line: 234, column: 37, scope: !118)
!124 = !DILocation(line: 236, column: 45, scope: !118)
!125 = !DILocation(line: 237, column: 5, scope: !118)
!126 = !DILocation(line: 237, scope: !118)
!127 = !DILocation(line: 238, column: 5, scope: !118)
!128 = !DILocation(line: 242, column: 5, scope: !118)
!129 = !DILocation(line: 239, column: 59, scope: !118)
!130 = !DILocation(line: 240, column: 11, scope: !118)
!131 = distinct !DISubprogram(name: "check_vendor_policy", linkageName: "check_vendor_policy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133}
!133 = !DILocalVariable(name: "idx", scope: !131, file: !1, line: 246, type: !7)
!134 = !DILocation(line: 246, column: 9, scope: !131)
!135 = !DILocation(line: 246, scope: !131)
!136 = !DILocation(line: 249, column: 13, scope: !131)
!137 = !DILocation(line: 252, column: 5, scope: !131)
!138 = !DILocation(line: 247, column: 22, scope: !131)
!139 = distinct !DISubprogram(name: "validate_override", linkageName: "validate_override", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = !DILocation(line: 259, column: 9, scope: !139)
!141 = !DILocation(line: 261, column: 32, scope: !139)
!142 = !DILocation(line: 262, column: 38, scope: !139)
!143 = !DILocation(line: 263, column: 36, scope: !139)
!144 = !DILocation(line: 264, column: 5, scope: !139)
!145 = distinct !DISubprogram(name: "apply_override", linkageName: "apply_override", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148}
!147 = !DILocalVariable(name: "err", scope: !145, file: !1, line: 268, type: !7)
!148 = !DILocalVariable(name: "idx", scope: !145, file: !1, line: 270, type: !7)
!149 = !DILocation(line: 268, column: 5, scope: !145)
!150 = !DILocation(line: 268, scope: !145)
!151 = !DILocation(line: 269, column: 20, scope: !145)
!152 = !DILocation(line: 270, column: 5, scope: !145)
!153 = !DILocation(line: 270, scope: !145)
!154 = !DILocation(line: 271, column: 18, scope: !145)
!155 = !DILocation(line: 272, column: 28, scope: !145)
!156 = !DILocation(line: 273, column: 26, scope: !145)
!157 = !DILocation(line: 274, column: 25, scope: !145)
!158 = !DILocation(line: 275, column: 5, scope: !145)
!159 = distinct !DISubprogram(name: "validate_mirror_config", linkageName: "validate_mirror_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = !DILocation(line: 281, column: 33, scope: !159)
!161 = !DILocation(line: 282, column: 32, scope: !159)
!162 = !DILocation(line: 284, column: 9, scope: !159)
!163 = !DILocation(line: 286, column: 5, scope: !159)
!164 = distinct !DISubprogram(name: "validate_vendor_manifest", linkageName: "validate_vendor_manifest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168}
!166 = !DILocalVariable(name: "n", scope: !164, file: !1, line: 292, type: !7)
!167 = !DILocalVariable(name: "i", scope: !164, file: !1, line: 298, type: !7)
!168 = !DILocalVariable(name: "j", scope: !164, file: !1, line: 302, type: !7)
!169 = !DILocation(line: 292, column: 5, scope: !164)
!170 = !DILocation(line: 292, scope: !164)
!171 = !DILocation(line: 293, column: 36, scope: !164)
!172 = !DILocation(line: 294, column: 37, scope: !164)
!173 = !DILocation(line: 295, column: 39, scope: !164)
!174 = !DILocation(line: 296, column: 39, scope: !164)
!175 = !DILocation(line: 297, column: 36, scope: !164)
!176 = !DILocation(line: 298, column: 5, scope: !164)
!177 = !DILocation(line: 298, scope: !164)
!178 = !DILocation(line: 299, column: 5, scope: !164)
!179 = !DILocation(line: 311, column: 5, scope: !164)
!180 = !DILocation(line: 300, column: 40, scope: !164)
!181 = !DILocation(line: 301, column: 43, scope: !164)
!182 = !DILocation(line: 302, column: 9, scope: !164)
!183 = !DILocation(line: 302, scope: !164)
!184 = !DILocation(line: 303, column: 9, scope: !164)
!185 = !DILocation(line: 309, column: 11, scope: !164)
!186 = !DILocation(line: 305, column: 17, scope: !164)
!187 = !DILocation(line: 307, column: 15, scope: !164)
!188 = distinct !DISubprogram(name: "format_vendor_report", linkageName: "format_vendor_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191}
!190 = !DILocalVariable(name: "out", scope: !188, file: !1, line: 317, type: !7)
!191 = !DILocalVariable(name: "i", scope: !188, file: !1, line: 329, type: !7)
!192 = !DILocation(line: 317, column: 5, scope: !188)
!193 = !DILocation(line: 317, scope: !188)
!194 = !DILocation(line: 318, column: 9, scope: !188)
!195 = !DILocation(line: 319, column: 9, scope: !188)
!196 = !DILocation(line: 320, column: 9, scope: !188)
!197 = !DILocation(line: 322, column: 13, scope: !188)
!198 = !DILocation(line: 325, column: 13, scope: !188)
!199 = !DILocation(line: 327, column: 29, scope: !188)
!200 = !DILocation(line: 328, column: 16, scope: !188)
!201 = !DILocation(line: 329, column: 5, scope: !188)
!202 = !DILocation(line: 329, scope: !188)
!203 = !DILocation(line: 330, column: 5, scope: !188)
!204 = !DILocation(line: 331, column: 13, scope: !188)
!205 = !DILocation(line: 332, column: 11, scope: !188)
!206 = !DILocation(line: 334, column: 5, scope: !188)
