; ModuleID = 'bootstrap/stage2/src/stdlib/fs.vl'
source_filename = "bootstrap/stage2/src/stdlib/fs.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"w\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"w\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"w\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"file\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"dir\00" }>
@.vstr.33 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"symlink\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"pipe\00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"socket\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"device\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"0 B\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" B\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" KB\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" MB\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.45 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" GB\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.47 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"not_found\00" }>
@.vstr.48 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"permission\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"exists\00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"not_dir\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"is_dir\00" }>
@.vstr.52 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"not_empty\00" }>
@.vstr.53 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"io_error\00" }>
@.vstr.54 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"too_many_links\00" }>
@.vstr.55 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"name_too_long\00" }>
@.vstr.56 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"no_space\00" }>
@.vstr.57 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.62 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".txt\00" }>
@.vstr.63 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"text/plain\00" }>
@.vstr.64 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".html\00" }>
@.vstr.65 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"text/html\00" }>
@.vstr.66 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".htm\00" }>
@.vstr.67 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"text/html\00" }>
@.vstr.68 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".css\00" }>
@.vstr.69 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"text/css\00" }>
@.vstr.70 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".csv\00" }>
@.vstr.71 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"text/csv\00" }>
@.vstr.72 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".md\00" }>
@.vstr.73 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"text/markdown\00" }>
@.vstr.74 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.75 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"text/x-vela\00" }>
@.vstr.76 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".js\00" }>
@.vstr.77 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"application/javascript\00" }>
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".json\00" }>
@.vstr.79 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"application/json\00" }>
@.vstr.80 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".xml\00" }>
@.vstr.81 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"application/xml\00" }>
@.vstr.82 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".pdf\00" }>
@.vstr.83 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"application/pdf\00" }>
@.vstr.84 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".zip\00" }>
@.vstr.85 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"application/zip\00" }>
@.vstr.86 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".gz\00" }>
@.vstr.87 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"application/gzip\00" }>
@.vstr.88 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".tar\00" }>
@.vstr.89 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"application/x-tar\00" }>
@.vstr.90 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".wasm\00" }>
@.vstr.91 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"application/wasm\00" }>
@.vstr.92 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".png\00" }>
@.vstr.93 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"image/png\00" }>
@.vstr.94 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".jpg\00" }>
@.vstr.95 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"image/jpeg\00" }>
@.vstr.96 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".jpeg\00" }>
@.vstr.97 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"image/jpeg\00" }>
@.vstr.98 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".gif\00" }>
@.vstr.99 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"image/gif\00" }>
@.vstr.100 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".svg\00" }>
@.vstr.101 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"image/svg+xml\00" }>
@.vstr.102 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".ico\00" }>
@.vstr.103 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"image/x-icon\00" }>
@.vstr.104 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".webp\00" }>
@.vstr.105 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"image/webp\00" }>
@.vstr.106 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".mp3\00" }>
@.vstr.107 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"audio/mpeg\00" }>
@.vstr.108 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".wav\00" }>
@.vstr.109 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"audio/wav\00" }>
@.vstr.110 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".mp4\00" }>
@.vstr.111 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"video/mp4\00" }>
@.vstr.112 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".woff\00" }>
@.vstr.113 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"font/woff\00" }>
@.vstr.114 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c".woff2\00" }>
@.vstr.115 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"font/woff2\00" }>
@.vstr.116 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".ttf\00" }>
@.vstr.117 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"font/ttf\00" }>
@.vstr.118 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"application/octet-stream\00" }>

declare void @println(ptr)

define i64 @PathInfo.__field_get_dirname(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %dirname = load i64, ptr %f.ptr, align 8
  ret i64 %dirname
}

define i64 @PathInfo.__field_set_dirname(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathInfo.__field_get_basename(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %basename = load i64, ptr %f.ptr, align 8
  ret i64 %basename
}

define i64 @PathInfo.__field_set_basename(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathInfo.__field_get_extension(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %extension = load i64, ptr %f.ptr, align 8
  ret i64 %extension
}

define i64 @PathInfo.__field_set_extension(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathInfo.__field_get_stem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %stem = load i64, ptr %f.ptr, align 8
  ret i64 %stem
}

define i64 @PathInfo.__field_set_stem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathInfo.__field_get_is_absolute(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_absolute = load i64, ptr %f.ptr, align 8
  ret i64 %is_absolute
}

define i64 @PathInfo.__field_set_is_absolute(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FileInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileInfo.__field_get_file_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %file_type = load i64, ptr %f.ptr, align 8
  ret i64 %file_type
}

define i64 @FileInfo.__field_set_file_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileInfo.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @FileInfo.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileInfo.__field_get_permissions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %permissions = load i64, ptr %f.ptr, align 8
  ret i64 %permissions
}

define i64 @FileInfo.__field_set_permissions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsError.__field_get_code(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %code = load i64, ptr %f.ptr, align 8
  ret i64 %code
}

define i64 @FsError.__field_set_code(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsError.__field_get_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @FsError.__field_set_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i1 @fs_has_bit(i64 %0, i64 %1) !dbg !2 {
entry:
  %mode = alloca i64, align 8
  store i64 %0, ptr %mode, align 8
  %bit_val = alloca i64, align 8
  store i64 %1, ptr %bit_val, align 8
  %bit_val1 = load i64, ptr %bit_val, align 8
  %le = icmp sle i64 %bit_val1, 0
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 false, !dbg !8

else:                                             ; preds = %entry
  br label %merge, !dbg !8

merge:                                            ; preds = %else
  %mode2 = load i64, ptr %mode, align 8, !dbg !9
  %bit_val3 = load i64, ptr %bit_val, align 8, !dbg !9
  %mul = mul i64 %bit_val3, 2, !dbg !9
  %rem = srem i64 %mode2, %mul, !dbg !9
  %remainder = alloca i64, align 8, !dbg !9
  store i64 %rem, ptr %remainder, align 8, !dbg !9
    #dbg_declare(ptr %remainder, !6, !DIExpression(), !10)
  %bit_val4 = load i64, ptr %bit_val, align 8, !dbg !9
  %ge = icmp sge i64 %rem, %bit_val4, !dbg !9
  %ge.i64 = zext i1 %ge to i64, !dbg !9
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !9
  br i1 %cond5, label %then6, label %else7, !dbg !9

then6:                                            ; preds = %merge
  ret i1 true, !dbg !11

else7:                                            ; preds = %merge
  br label %merge8, !dbg !11

merge8:                                           ; preds = %else7
  ret i1 false, !dbg !12
}

define internal i64 @fs_last_byte_pos(ptr %0, i64 %1) !dbg !13 {
entry:
  %s = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %s, align 8, !dbg !12
  %target = alloca i64, align 8, !dbg !12
  store i64 %1, ptr %target, align 8, !dbg !12
  %result = alloca i64, align 8, !dbg !16
  store i64 -1, ptr %result, align 8, !dbg !16
    #dbg_declare(ptr %result, !15, !DIExpression(), !17)
  %s1 = load ptr, ptr %s, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !18
  %call = call i64 @len(i64 %v.i64), !dbg !18
  %i = alloca i64, align 8, !dbg !18
  store i64 0, ptr %i, align 8, !dbg !18
  br label %for.cond, !dbg !18

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !18
  %cmp = icmp slt i64 %i2, %call, !dbg !18
  br i1 %cmp, label %for.body, label %for.end, !dbg !18

for.body:                                         ; preds = %for.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !18
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !18
  %i5 = load i64, ptr %i, align 8, !dbg !18
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !18
  %target6 = load i64, ptr %target, align 8, !dbg !18
  %eq = icmp eq i64 %chr, %target6, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !19
  %i.next = add i64 %i.cur, 1, !dbg !19
  store i64 %i.next, ptr %i, align 8, !dbg !19
  br label %for.cond, !dbg !19

for.end:                                          ; preds = %for.cond
  %result8 = load i64, ptr %result, align 8, !dbg !20
  ret i64 %result8, !dbg !20

then:                                             ; preds = %for.body
  %i7 = load i64, ptr %i, align 8, !dbg !19
  store i64 %i7, ptr %result, align 8, !dbg !19
  br label %merge, !dbg !19

else:                                             ; preds = %for.body
  br label %merge, !dbg !19

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %i7, %then ], [ 0, %else ], !dbg !19
  br label %for.inc, !dbg !19
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i64 @fs_strip_trailing_slashes(ptr %0) !dbg !21 {
entry:
  %path = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %path, align 8, !dbg !20
  %end_pos = alloca i64, align 8, !dbg !24
  %path1 = load ptr, ptr %path, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !24
  %call = call i64 @len(i64 %v.i64), !dbg !24
  store i64 %call, ptr %end_pos, align 8, !dbg !24
    #dbg_declare(ptr %end_pos, !23, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %while.body, %entry
  %end_pos2 = load i64, ptr %end_pos, align 8, !dbg !26
  %gt = icmp sgt i64 %end_pos2, 1, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %and.l = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !26

while.body:                                       ; preds = %and.merge
  %end_pos6 = load i64, ptr %end_pos, align 8, !dbg !27
  %sub7 = sub i64 %end_pos6, 1, !dbg !27
  store i64 %sub7, ptr %end_pos, align 8, !dbg !27
  br label %while.cond, !dbg !27

while.end:                                        ; preds = %and.merge
  %end_pos8 = load i64, ptr %end_pos, align 8, !dbg !28
  ret i64 %end_pos8, !dbg !28

and.rhs:                                          ; preds = %while.cond
  %path3 = load ptr, ptr %path, align 8, !dbg !26
  %v.i644 = ptrtoint ptr %path3 to i64, !dbg !26
  %end_pos5 = load i64, ptr %end_pos, align 8, !dbg !26
  %sub = sub i64 %end_pos5, 1, !dbg !26
  %chr = call i64 @byte_at(i64 %v.i644, i64 %sub), !dbg !26
  %eq = icmp eq i64 %chr, 47, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %and.r = trunc i64 %eq.i64 to i1, !dbg !26
  br label %and.merge, !dbg !26

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i64, %and.rhs ], !dbg !26
  %cond = trunc i64 %and to i1, !dbg !26
  br i1 %cond, label %while.body, label %while.end, !dbg !26
}

define internal i1 @fs_slice_eq(ptr %0, i64 %1, i64 %2, ptr %3) !dbg !29 {
entry:
  %s = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %s, align 8, !dbg !28
  %start = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %start, align 8, !dbg !28
  %end_val = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %end_val, align 8, !dbg !28
  %t = alloca ptr, align 8, !dbg !28
  store ptr %3, ptr %t, align 8, !dbg !28
  %end_val1 = load i64, ptr %end_val, align 8, !dbg !32
  %start2 = load i64, ptr %start, align 8, !dbg !32
  %sub = sub i64 %end_val1, %start2, !dbg !32
  %slen = alloca i64, align 8, !dbg !32
  store i64 %sub, ptr %slen, align 8, !dbg !32
    #dbg_declare(ptr %slen, !31, !DIExpression(), !33)
  %t3 = load ptr, ptr %t, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %t3 to i64, !dbg !32
  %call = call i64 @len(i64 %v.i64), !dbg !32
  %ne = icmp ne i64 %sub, %call, !dbg !32
  %ne.i64 = zext i1 %ne to i64, !dbg !32
  %cond = trunc i64 %ne.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  ret i1 false, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !35
  store i64 0, ptr %i, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !35
  %cmp = icmp slt i64 %i4, %sub, !dbg !35
  br i1 %cmp, label %for.body, label %for.end, !dbg !35

for.body:                                         ; preds = %for.cond
  %s5 = load ptr, ptr %s, align 8, !dbg !35
  %v.i646 = ptrtoint ptr %s5 to i64, !dbg !35
  %start7 = load i64, ptr %start, align 8, !dbg !35
  %i8 = load i64, ptr %i, align 8, !dbg !35
  %add = add i64 %start7, %i8, !dbg !35
  %chr = call i64 @byte_at(i64 %v.i646, i64 %add), !dbg !35
  %t9 = load ptr, ptr %t, align 8, !dbg !35
  %v.i6410 = ptrtoint ptr %t9 to i64, !dbg !35
  %i11 = load i64, ptr %i, align 8, !dbg !35
  %chr12 = call i64 @byte_at(i64 %v.i6410, i64 %i11), !dbg !35
  %ne13 = icmp ne i64 %chr, %chr12, !dbg !35
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !35
  %cond15 = trunc i64 %ne.i6414 to i1, !dbg !35
  br i1 %cond15, label %then16, label %else17, !dbg !35

for.inc:                                          ; preds = %merge18
  %i.cur = load i64, ptr %i, align 8, !dbg !36
  %i.next = add i64 %i.cur, 1, !dbg !36
  store i64 %i.next, ptr %i, align 8, !dbg !36
  br label %for.cond, !dbg !36

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !37

then16:                                           ; preds = %for.body
  ret i1 false, !dbg !36

else17:                                           ; preds = %for.body
  br label %merge18, !dbg !36

merge18:                                          ; preds = %else17
  br label %for.inc, !dbg !36
}

define ptr @fs_path_join(ptr %0, ptr %1) !dbg !38 {
entry:
  %a = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %a, align 8, !dbg !37
  %b = alloca ptr, align 8, !dbg !37
  store ptr %1, ptr %b, align 8, !dbg !37
  %a1 = load ptr, ptr %a, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !37
  %call = call i64 @len(i64 %v.i64), !dbg !37
  %eq = icmp eq i64 %call, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  %b2 = load ptr, ptr %b, align 8, !dbg !39
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !39
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !39
  ret ptr %ret.ptr, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %b4 = load ptr, ptr %b, align 8, !dbg !39
  %v.i645 = ptrtoint ptr %b4 to i64, !dbg !39
  %call6 = call i64 @len(i64 %v.i645), !dbg !39
  %eq7 = icmp eq i64 %call6, 0, !dbg !39
  %eq.i648 = zext i1 %eq7 to i64, !dbg !39
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !39
  br i1 %cond9, label %then10, label %else11, !dbg !39

then10:                                           ; preds = %merge
  %a13 = load ptr, ptr %a, align 8, !dbg !40
  %v.i6414 = ptrtoint ptr %a13 to i64, !dbg !40
  %ret.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !40
  ret ptr %ret.ptr15, !dbg !40

else11:                                           ; preds = %merge
  br label %merge12, !dbg !40

merge12:                                          ; preds = %else11
  %a16 = load ptr, ptr %a, align 8, !dbg !40
  %v.i6417 = ptrtoint ptr %a16 to i64, !dbg !40
  %a18 = load ptr, ptr %a, align 8, !dbg !40
  %v.i6419 = ptrtoint ptr %a18 to i64, !dbg !40
  %call20 = call i64 @len(i64 %v.i6419), !dbg !40
  %sub = sub i64 %call20, 1, !dbg !40
  %chr = call i64 @byte_at(i64 %v.i6417, i64 %sub), !dbg !40
  %eq21 = icmp eq i64 %chr, 47, !dbg !40
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !40
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !40
  br i1 %cond23, label %then24, label %else25, !dbg !40

then24:                                           ; preds = %merge12
  %a27 = load ptr, ptr %a, align 8, !dbg !41
  %b28 = load ptr, ptr %b, align 8, !dbg !41
  %concat = call ptr @__vela_string_concat(ptr %a27, ptr %b28), !dbg !41
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !41
  %ret.ptr29 = inttoptr i64 %concat.i64 to ptr, !dbg !41
  ret ptr %ret.ptr29, !dbg !41

else25:                                           ; preds = %merge12
  br label %merge26, !dbg !41

merge26:                                          ; preds = %else25
  %a30 = load ptr, ptr %a, align 8, !dbg !42
  %concat31 = call ptr @__vela_string_concat(ptr %a30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !42
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !42
  %b33 = load ptr, ptr %b, align 8, !dbg !42
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6432, ptr %b33), !dbg !42
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !42
  %ret.ptr36 = inttoptr i64 %concat.i6435 to ptr, !dbg !42
  ret ptr %ret.ptr36, !dbg !42
}

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @fs_path_is_absolute(ptr %0) !dbg !43 {
entry:
  %path = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %path, align 8, !dbg !42
  %path1 = load ptr, ptr %path, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !42
  %call = call i64 @len(i64 %v.i64), !dbg !42
  %eq = icmp eq i64 %call, 0, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i1 false, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %path2 = load ptr, ptr %path, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !44
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !44
  %eq4 = icmp eq i64 %chr, 47, !dbg !44
  %eq.i645 = zext i1 %eq4 to i64, !dbg !44
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !44
  br i1 %cond6, label %then7, label %else8, !dbg !44

then7:                                            ; preds = %merge
  ret i1 true, !dbg !45

else8:                                            ; preds = %merge
  br label %merge9, !dbg !45

merge9:                                           ; preds = %else8
  ret i1 false, !dbg !46
}

define ptr @fs_path_dirname(ptr %0) !dbg !47 {
entry:
  %path = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %path, align 8, !dbg !46
  %path1 = load ptr, ptr %path, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !46
  %call = call i64 @len(i64 %v.i64), !dbg !46
  %eq = icmp eq i64 %call, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %path2 = load ptr, ptr %path, align 8, !dbg !52
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !52
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !52
  %call4 = call i64 @fs_strip_trailing_slashes(ptr %a.ptr), !dbg !52
  %end_pos = alloca i64, align 8, !dbg !52
  store i64 %call4, ptr %end_pos, align 8, !dbg !52
    #dbg_declare(ptr %end_pos, !49, !DIExpression(), !53)
  %last_slash = alloca i64, align 8, !dbg !54
  store i64 -1, ptr %last_slash, align 8, !dbg !54
    #dbg_declare(ptr %last_slash, !50, !DIExpression(), !55)
  %i = alloca i64, align 8, !dbg !56
  store i64 0, ptr %i, align 8, !dbg !56
  br label %for.cond, !dbg !56

for.cond:                                         ; preds = %for.inc, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !56
  %cmp = icmp slt i64 %i5, %call4, !dbg !56
  br i1 %cmp, label %for.body, label %for.end, !dbg !56

for.body:                                         ; preds = %for.cond
  %path6 = load ptr, ptr %path, align 8, !dbg !56
  %v.i647 = ptrtoint ptr %path6 to i64, !dbg !56
  %i8 = load i64, ptr %i, align 8, !dbg !56
  %chr = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !56
  %eq9 = icmp eq i64 %chr, 47, !dbg !56
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !56
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !56
  br i1 %cond11, label %then12, label %else13, !dbg !56

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %i, align 8, !dbg !57
  %i.next = add i64 %i.cur, 1, !dbg !57
  store i64 %i.next, ptr %i, align 8, !dbg !57
  br label %for.cond, !dbg !57

for.end:                                          ; preds = %for.cond
  %last_slash16 = load i64, ptr %last_slash, align 8, !dbg !57
  %lt = icmp slt i64 %last_slash16, 0, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond17, label %then18, label %else19, !dbg !57

then12:                                           ; preds = %for.body
  %i15 = load i64, ptr %i, align 8, !dbg !57
  store i64 %i15, ptr %last_slash, align 8, !dbg !57
  br label %merge14, !dbg !57

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !57

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %i15, %then12 ], [ 0, %else13 ], !dbg !57
  br label %for.inc, !dbg !57

then18:                                           ; preds = %for.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !58

else19:                                           ; preds = %for.end
  br label %merge20, !dbg !58

merge20:                                          ; preds = %else19
  %last_slash21 = load i64, ptr %last_slash, align 8, !dbg !58
  %eq22 = icmp eq i64 %last_slash21, 0, !dbg !58
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !58
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !58
  br i1 %cond24, label %then25, label %else26, !dbg !58

then25:                                           ; preds = %merge20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !59

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !59

merge27:                                          ; preds = %else26
  %path28 = load ptr, ptr %path, align 8, !dbg !60
  %v.i6429 = ptrtoint ptr %path28 to i64, !dbg !60
  %last_slash30 = load i64, ptr %last_slash, align 8, !dbg !60
  %call31 = call ptr @slice(i64 %v.i6429, i64 0, i64 %last_slash30), !dbg !60
  %r.nat = ptrtoint ptr %call31 to i64, !dbg !60
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60
}

declare ptr @slice(ptr, i64, i64)

define ptr @fs_path_basename(ptr %0) !dbg !61 {
entry:
  %path = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %path, align 8, !dbg !60
  %path1 = load ptr, ptr %path, align 8, !dbg !60
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !60
  %call = call i64 @len(i64 %v.i64), !dbg !60
  %eq = icmp eq i64 %call, 0, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %path2 = load ptr, ptr %path, align 8, !dbg !66
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !66
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !66
  %call4 = call i64 @fs_strip_trailing_slashes(ptr %a.ptr), !dbg !66
  %end_pos = alloca i64, align 8, !dbg !66
  store i64 %call4, ptr %end_pos, align 8, !dbg !66
    #dbg_declare(ptr %end_pos, !63, !DIExpression(), !67)
  %eq5 = icmp eq i64 %call4, 1, !dbg !66
  %eq.i646 = zext i1 %eq5 to i64, !dbg !66
  %and.l = trunc i64 %eq.i646 to i1, !dbg !66
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !66

and.rhs:                                          ; preds = %merge
  %path7 = load ptr, ptr %path, align 8, !dbg !66
  %v.i648 = ptrtoint ptr %path7 to i64, !dbg !66
  %chr = call i64 @byte_at(i64 %v.i648, i64 0), !dbg !66
  %eq9 = icmp eq i64 %chr, 47, !dbg !66
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !66
  %and.r = trunc i64 %eq.i6410 to i1, !dbg !66
  br label %and.merge, !dbg !66

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i6410, %and.rhs ], !dbg !66
  %cond11 = trunc i64 %and to i1, !dbg !66
  br i1 %cond11, label %then12, label %else13, !dbg !66

then12:                                           ; preds = %and.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !68

else13:                                           ; preds = %and.merge
  br label %merge14, !dbg !68

merge14:                                          ; preds = %else13
  %last_slash = alloca i64, align 8, !dbg !69
  store i64 -1, ptr %last_slash, align 8, !dbg !69
    #dbg_declare(ptr %last_slash, !64, !DIExpression(), !70)
  %i = alloca i64, align 8, !dbg !71
  store i64 0, ptr %i, align 8, !dbg !71
  br label %for.cond, !dbg !71

for.cond:                                         ; preds = %for.inc, %merge14
  %i15 = load i64, ptr %i, align 8, !dbg !71
  %cmp = icmp slt i64 %i15, %call4, !dbg !71
  br i1 %cmp, label %for.body, label %for.end, !dbg !71

for.body:                                         ; preds = %for.cond
  %path16 = load ptr, ptr %path, align 8, !dbg !71
  %v.i6417 = ptrtoint ptr %path16 to i64, !dbg !71
  %i18 = load i64, ptr %i, align 8, !dbg !71
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %i18), !dbg !71
  %eq20 = icmp eq i64 %chr19, 47, !dbg !71
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !71
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !71
  br i1 %cond22, label %then23, label %else24, !dbg !71

for.inc:                                          ; preds = %merge25
  %i.cur = load i64, ptr %i, align 8, !dbg !72
  %i.next = add i64 %i.cur, 1, !dbg !72
  store i64 %i.next, ptr %i, align 8, !dbg !72
  br label %for.cond, !dbg !72

for.end:                                          ; preds = %for.cond
  %last_slash27 = load i64, ptr %last_slash, align 8, !dbg !72
  %lt = icmp slt i64 %last_slash27, 0, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond28 = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond28, label %then29, label %else30, !dbg !72

then23:                                           ; preds = %for.body
  %i26 = load i64, ptr %i, align 8, !dbg !72
  store i64 %i26, ptr %last_slash, align 8, !dbg !72
  br label %merge25, !dbg !72

else24:                                           ; preds = %for.body
  br label %merge25, !dbg !72

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %i26, %then23 ], [ 0, %else24 ], !dbg !72
  br label %for.inc, !dbg !72

then29:                                           ; preds = %for.end
  %path32 = load ptr, ptr %path, align 8, !dbg !73
  %v.i6433 = ptrtoint ptr %path32 to i64, !dbg !73
  %call34 = call ptr @slice(i64 %v.i6433, i64 0, i64 %call4), !dbg !73
  %r.nat = ptrtoint ptr %call34 to i64, !dbg !73
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73

else30:                                           ; preds = %for.end
  br label %merge31, !dbg !73

merge31:                                          ; preds = %else30
  %path35 = load ptr, ptr %path, align 8, !dbg !74
  %v.i6436 = ptrtoint ptr %path35 to i64, !dbg !74
  %last_slash37 = load i64, ptr %last_slash, align 8, !dbg !74
  %add = add i64 %last_slash37, 1, !dbg !74
  %call38 = call ptr @slice(i64 %v.i6436, i64 %add, i64 %call4), !dbg !74
  %r.nat39 = ptrtoint ptr %call38 to i64, !dbg !74
  %ret.ptr40 = inttoptr i64 %r.nat39 to ptr, !dbg !74
  ret ptr %ret.ptr40, !dbg !74
}

define ptr @fs_path_extension(ptr %0) !dbg !75 {
entry:
  %path = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %path, align 8, !dbg !74
  %path1 = load ptr, ptr %path, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !79
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %call = call ptr @fs_path_basename(ptr %a.ptr), !dbg !79
  %r.nat = ptrtoint ptr %call to i64, !dbg !79
  %base = alloca i64, align 8, !dbg !79
  store i64 %r.nat, ptr %base, align 8, !dbg !79
    #dbg_declare(ptr %base, !77, !DIExpression(), !80)
  %call2 = call i64 @len(i64 %r.nat), !dbg !79
  %eq = icmp eq i64 %call2, 0, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %last_dot = alloca i64, align 8, !dbg !82
  store i64 -1, ptr %last_dot, align 8, !dbg !82
    #dbg_declare(ptr %last_dot, !78, !DIExpression(), !83)
  %call3 = call i64 @len(i64 %r.nat), !dbg !84
  %i = alloca i64, align 8, !dbg !84
  store i64 0, ptr %i, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !84
  %cmp = icmp slt i64 %i4, %call3, !dbg !84
  br i1 %cmp, label %for.body, label %for.end, !dbg !84

for.body:                                         ; preds = %for.cond
  %i5 = load i64, ptr %i, align 8, !dbg !84
  %chr = call i64 @byte_at(i64 %r.nat, i64 %i5), !dbg !84
  %eq6 = icmp eq i64 %chr, 46, !dbg !84
  %eq.i647 = zext i1 %eq6 to i64, !dbg !84
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !84
  br i1 %cond8, label %then9, label %else10, !dbg !84

for.inc:                                          ; preds = %merge11
  %i.cur = load i64, ptr %i, align 8, !dbg !85
  %i.next = add i64 %i.cur, 1, !dbg !85
  store i64 %i.next, ptr %i, align 8, !dbg !85
  br label %for.cond, !dbg !85

for.end:                                          ; preds = %for.cond
  %last_dot13 = load i64, ptr %last_dot, align 8, !dbg !85
  %le = icmp sle i64 %last_dot13, 0, !dbg !85
  %le.i64 = zext i1 %le to i64, !dbg !85
  %cond14 = trunc i64 %le.i64 to i1, !dbg !85
  br i1 %cond14, label %then15, label %else16, !dbg !85

then9:                                            ; preds = %for.body
  %i12 = load i64, ptr %i, align 8, !dbg !85
  store i64 %i12, ptr %last_dot, align 8, !dbg !85
  br label %merge11, !dbg !85

else10:                                           ; preds = %for.body
  br label %merge11, !dbg !85

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %i12, %then9 ], [ 0, %else10 ], !dbg !85
  br label %for.inc, !dbg !85

then15:                                           ; preds = %for.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !86

else16:                                           ; preds = %for.end
  br label %merge17, !dbg !86

merge17:                                          ; preds = %else16
  %last_dot18 = load i64, ptr %last_dot, align 8, !dbg !87
  %call19 = call i64 @len(i64 %r.nat), !dbg !87
  %call20 = call ptr @slice(i64 %r.nat, i64 %last_dot18, i64 %call19), !dbg !87
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !87
  %ret.ptr = inttoptr i64 %r.nat21 to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87
}

define ptr @fs_path_stem(ptr %0) !dbg !88 {
entry:
  %path = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %path, align 8, !dbg !87
  %path1 = load ptr, ptr %path, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !92
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %call = call ptr @fs_path_basename(ptr %a.ptr), !dbg !92
  %r.nat = ptrtoint ptr %call to i64, !dbg !92
  %base = alloca i64, align 8, !dbg !92
  store i64 %r.nat, ptr %base, align 8, !dbg !92
    #dbg_declare(ptr %base, !90, !DIExpression(), !93)
  %call2 = call i64 @len(i64 %r.nat), !dbg !92
  %eq = icmp eq i64 %call2, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %last_dot = alloca i64, align 8, !dbg !95
  store i64 -1, ptr %last_dot, align 8, !dbg !95
    #dbg_declare(ptr %last_dot, !91, !DIExpression(), !96)
  %call3 = call i64 @len(i64 %r.nat), !dbg !97
  %i = alloca i64, align 8, !dbg !97
  store i64 0, ptr %i, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !97
  %cmp = icmp slt i64 %i4, %call3, !dbg !97
  br i1 %cmp, label %for.body, label %for.end, !dbg !97

for.body:                                         ; preds = %for.cond
  %i5 = load i64, ptr %i, align 8, !dbg !97
  %chr = call i64 @byte_at(i64 %r.nat, i64 %i5), !dbg !97
  %eq6 = icmp eq i64 %chr, 46, !dbg !97
  %eq.i647 = zext i1 %eq6 to i64, !dbg !97
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !97
  br i1 %cond8, label %then9, label %else10, !dbg !97

for.inc:                                          ; preds = %merge11
  %i.cur = load i64, ptr %i, align 8, !dbg !98
  %i.next = add i64 %i.cur, 1, !dbg !98
  store i64 %i.next, ptr %i, align 8, !dbg !98
  br label %for.cond, !dbg !98

for.end:                                          ; preds = %for.cond
  %last_dot13 = load i64, ptr %last_dot, align 8, !dbg !98
  %le = icmp sle i64 %last_dot13, 0, !dbg !98
  %le.i64 = zext i1 %le to i64, !dbg !98
  %cond14 = trunc i64 %le.i64 to i1, !dbg !98
  br i1 %cond14, label %then15, label %else16, !dbg !98

then9:                                            ; preds = %for.body
  %i12 = load i64, ptr %i, align 8, !dbg !98
  store i64 %i12, ptr %last_dot, align 8, !dbg !98
  br label %merge11, !dbg !98

else10:                                           ; preds = %for.body
  br label %merge11, !dbg !98

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %i12, %then9 ], [ 0, %else10 ], !dbg !98
  br label %for.inc, !dbg !98

then15:                                           ; preds = %for.end
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !99
  ret ptr %ret.ptr, !dbg !99

else16:                                           ; preds = %for.end
  br label %merge17, !dbg !99

merge17:                                          ; preds = %else16
  %last_dot18 = load i64, ptr %last_dot, align 8, !dbg !100
  %call19 = call ptr @slice(i64 %r.nat, i64 0, i64 %last_dot18), !dbg !100
  %r.nat20 = ptrtoint ptr %call19 to i64, !dbg !100
  %ret.ptr21 = inttoptr i64 %r.nat20 to ptr, !dbg !100
  ret ptr %ret.ptr21, !dbg !100
}

define ptr @fs_path_normalize(ptr %0) !dbg !101 {
entry:
  %path = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %path, align 8, !dbg !100
  %path1 = load ptr, ptr %path, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !100
  %call = call i64 @len(i64 %v.i64), !dbg !100
  %eq = icmp eq i64 %call, 0, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !108
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !108
    #dbg_declare(ptr %result, !103, !DIExpression(), !109)
  %prev_slash = alloca i64, align 8, !dbg !110
  store i64 0, ptr %prev_slash, align 8, !dbg !110
    #dbg_declare(ptr %prev_slash, !104, !DIExpression(), !111)
  %path2 = load ptr, ptr %path, align 8, !dbg !112
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !112
  %call4 = call i64 @len(i64 %v.i643), !dbg !112
  %i = alloca i64, align 8, !dbg !112
  store i64 0, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.cond:                                         ; preds = %for.inc, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !112
  %cmp = icmp slt i64 %i5, %call4, !dbg !112
  br i1 %cmp, label %for.body, label %for.end, !dbg !112

for.body:                                         ; preds = %for.cond
  %path6 = load ptr, ptr %path, align 8, !dbg !113
  %v.i647 = ptrtoint ptr %path6 to i64, !dbg !113
  %i8 = load i64, ptr %i, align 8, !dbg !113
  %chr = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !113
  %b = alloca i64, align 8, !dbg !113
  store i64 %chr, ptr %b, align 8, !dbg !113
    #dbg_declare(ptr %b, !105, !DIExpression(), !114)
  %eq9 = icmp eq i64 %chr, 47, !dbg !113
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !113
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !113
  br i1 %cond11, label %then12, label %else13, !dbg !113

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %i, align 8, !dbg !115
  %i.next = add i64 %i.cur, 1, !dbg !115
  store i64 %i.next, ptr %i, align 8, !dbg !115
  br label %for.cond, !dbg !115

for.end:                                          ; preds = %for.cond
  %result30 = load ptr, ptr %result, align 8, !dbg !115
  %v.i6431 = ptrtoint ptr %result30 to i64, !dbg !115
  %call32 = call i64 @len(i64 %v.i6431), !dbg !115
  %gt = icmp sgt i64 %call32, 1, !dbg !115
  %gt.i64 = zext i1 %gt to i64, !dbg !115
  %and.l = trunc i64 %gt.i64 to i1, !dbg !115
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !115

then12:                                           ; preds = %for.body
  %prev_slash15 = load i64, ptr %prev_slash, align 8, !dbg !113
  %not.cmp = icmp eq i64 %prev_slash15, 0, !dbg !113
  %not = zext i1 %not.cmp to i64, !dbg !113
  %cond16 = trunc i64 %not to i1, !dbg !113
  br i1 %cond16, label %then17, label %else18, !dbg !113

else13:                                           ; preds = %for.body
  %path21 = load ptr, ptr %path, align 8, !dbg !116
  %v.i6422 = ptrtoint ptr %path21 to i64, !dbg !116
  %i23 = load i64, ptr %i, align 8, !dbg !116
  %i24 = load i64, ptr %i, align 8, !dbg !116
  %add = add i64 %i24, 1, !dbg !116
  %call25 = call ptr @slice(i64 %v.i6422, i64 %i23, i64 %add), !dbg !116
  %r.nat = ptrtoint ptr %call25 to i64, !dbg !116
  %ch = alloca i64, align 8, !dbg !116
  store i64 %r.nat, ptr %ch, align 8, !dbg !116
    #dbg_declare(ptr %ch, !106, !DIExpression(), !117)
  %result26 = load ptr, ptr %result, align 8, !dbg !118
  %concat27 = call ptr @__vela_string_concat(ptr %result26, i64 %r.nat), !dbg !118
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !118
  store i64 %concat.i6428, ptr %result, align 8, !dbg !118
  store i64 0, ptr %prev_slash, align 8, !dbg !115
  br label %merge14, !dbg !115

merge14:                                          ; preds = %else13, %merge19
  %ifval29 = phi i64 [ 1, %merge19 ], [ 0, %else13 ], !dbg !115
  br label %for.inc, !dbg !115

then17:                                           ; preds = %then12
  %result20 = load ptr, ptr %result, align 8, !dbg !119
  %concat = call ptr @__vela_string_concat(ptr %result20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !119
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !119
  store i64 %concat.i64, ptr %result, align 8, !dbg !119
  br label %merge19, !dbg !119

else18:                                           ; preds = %then12
  br label %merge19, !dbg !119

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %concat.i64, %then17 ], [ 0, %else18 ], !dbg !119
  store i64 1, ptr %prev_slash, align 8, !dbg !120
  br label %merge14, !dbg !120

and.rhs:                                          ; preds = %for.end
  %result33 = load ptr, ptr %result, align 8, !dbg !115
  %v.i6434 = ptrtoint ptr %result33 to i64, !dbg !115
  %result35 = load ptr, ptr %result, align 8, !dbg !115
  %v.i6436 = ptrtoint ptr %result35 to i64, !dbg !115
  %call37 = call i64 @len(i64 %v.i6436), !dbg !115
  %sub = sub i64 %call37, 1, !dbg !115
  %chr38 = call i64 @byte_at(i64 %v.i6434, i64 %sub), !dbg !115
  %eq39 = icmp eq i64 %chr38, 47, !dbg !115
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !115
  %and.r = trunc i64 %eq.i6440 to i1, !dbg !115
  br label %and.merge, !dbg !115

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %eq.i6440, %and.rhs ], !dbg !115
  %cond41 = trunc i64 %and to i1, !dbg !115
  br i1 %cond41, label %then42, label %else43, !dbg !115

then42:                                           ; preds = %and.merge
  %result45 = load ptr, ptr %result, align 8, !dbg !121
  %v.i6446 = ptrtoint ptr %result45 to i64, !dbg !121
  %result47 = load ptr, ptr %result, align 8, !dbg !121
  %v.i6448 = ptrtoint ptr %result47 to i64, !dbg !121
  %call49 = call i64 @len(i64 %v.i6448), !dbg !121
  %sub50 = sub i64 %call49, 1, !dbg !121
  %call51 = call ptr @slice(i64 %v.i6446, i64 0, i64 %sub50), !dbg !121
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !121
  store i64 %r.nat52, ptr %result, align 8, !dbg !121
  br label %merge44, !dbg !121

else43:                                           ; preds = %and.merge
  br label %merge44, !dbg !121

merge44:                                          ; preds = %else43, %then42
  %ifval53 = phi i64 [ %r.nat52, %then42 ], [ 0, %else43 ], !dbg !121
  %result54 = load ptr, ptr %result, align 8, !dbg !122
  %v.i6455 = ptrtoint ptr %result54 to i64, !dbg !122
  %ret.ptr = inttoptr i64 %v.i6455 to ptr, !dbg !122
  ret ptr %ret.ptr, !dbg !122
}

define i1 @fs_is_hidden(ptr %0) !dbg !123 {
entry:
  %name = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %name, align 8, !dbg !122
  %name1 = load ptr, ptr %name, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !122
  %call = call i64 @len(i64 %v.i64), !dbg !122
  %eq = icmp eq i64 %call, 0, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  %cond = trunc i64 %eq.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  ret i1 false, !dbg !124

else:                                             ; preds = %entry
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !124
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !124
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !124
  %eq4 = icmp eq i64 %chr, 46, !dbg !124
  %eq.i645 = zext i1 %eq4 to i64, !dbg !124
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !124
  br i1 %cond6, label %then7, label %else8, !dbg !124

then7:                                            ; preds = %merge
  ret i1 true, !dbg !125

else8:                                            ; preds = %merge
  br label %merge9, !dbg !125

merge9:                                           ; preds = %else8
  ret i1 false, !dbg !126
}

define i1 @fs_path_has_component(ptr %0, ptr %1) !dbg !127 {
entry:
  %path = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %path, align 8, !dbg !126
  %comp = alloca ptr, align 8, !dbg !126
  store ptr %1, ptr %comp, align 8, !dbg !126
  %path1 = load ptr, ptr %path, align 8, !dbg !126
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !126
  %call = call i64 @len(i64 %v.i64), !dbg !126
  %eq = icmp eq i64 %call, 0, !dbg !126
  %eq.i64 = zext i1 %eq to i64, !dbg !126
  %or.l = trunc i64 %eq.i64 to i1, !dbg !126
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !126

or.rhs:                                           ; preds = %entry
  %comp2 = load ptr, ptr %comp, align 8, !dbg !126
  %v.i643 = ptrtoint ptr %comp2 to i64, !dbg !126
  %call4 = call i64 @len(i64 %v.i643), !dbg !126
  %eq5 = icmp eq i64 %call4, 0, !dbg !126
  %eq.i646 = zext i1 %eq5 to i64, !dbg !126
  br label %or.merge, !dbg !126

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i646, %or.rhs ], !dbg !126
  %cond = trunc i64 %or to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %or.merge
  ret i1 false, !dbg !132

else:                                             ; preds = %or.merge
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !133
  store i64 0, ptr %start, align 8, !dbg !133
    #dbg_declare(ptr %start, !129, !DIExpression(), !134)
  %i = alloca i64, align 8, !dbg !135
  store i64 0, ptr %i, align 8, !dbg !135
    #dbg_declare(ptr %i, !130, !DIExpression(), !136)
  br label %while.cond, !dbg !137

while.cond:                                       ; preds = %merge36, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !137
  %path8 = load ptr, ptr %path, align 8, !dbg !137
  %v.i649 = ptrtoint ptr %path8 to i64, !dbg !137
  %call10 = call i64 @len(i64 %v.i649), !dbg !137
  %le = icmp sle i64 %i7, %call10, !dbg !137
  %le.i64 = zext i1 %le to i64, !dbg !137
  %cond11 = trunc i64 %le.i64 to i1, !dbg !137
  br i1 %cond11, label %while.body, label %while.end, !dbg !137

while.body:                                       ; preds = %while.cond
  %is_sep = alloca i64, align 8, !dbg !138
  store i64 0, ptr %is_sep, align 8, !dbg !138
    #dbg_declare(ptr %is_sep, !131, !DIExpression(), !139)
  %i12 = load i64, ptr %i, align 8, !dbg !138
  %path13 = load ptr, ptr %path, align 8, !dbg !138
  %v.i6414 = ptrtoint ptr %path13 to i64, !dbg !138
  %call15 = call i64 @len(i64 %v.i6414), !dbg !138
  %eq16 = icmp eq i64 %i12, %call15, !dbg !138
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !138
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !138
  br i1 %cond18, label %then19, label %else20, !dbg !138

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !140

then19:                                           ; preds = %while.body
  store i64 1, ptr %is_sep, align 8, !dbg !141
  br label %merge21, !dbg !141

else20:                                           ; preds = %while.body
  %path22 = load ptr, ptr %path, align 8, !dbg !141
  %v.i6423 = ptrtoint ptr %path22 to i64, !dbg !141
  %i24 = load i64, ptr %i, align 8, !dbg !141
  %chr = call i64 @byte_at(i64 %v.i6423, i64 %i24), !dbg !141
  %eq25 = icmp eq i64 %chr, 47, !dbg !141
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !141
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !141
  br i1 %cond27, label %then28, label %else29, !dbg !141

merge21:                                          ; preds = %merge30, %then19
  %ifval31 = phi i64 [ 1, %then19 ], [ %ifval, %merge30 ], !dbg !142
  %is_sep32 = load i64, ptr %is_sep, align 8, !dbg !142
  %cond33 = trunc i64 %is_sep32 to i1, !dbg !142
  br i1 %cond33, label %then34, label %else35, !dbg !142

then28:                                           ; preds = %else20
  store i64 1, ptr %is_sep, align 8, !dbg !142
  br label %merge30, !dbg !142

else29:                                           ; preds = %else20
  br label %merge30, !dbg !142

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ 1, %then28 ], [ 0, %else29 ], !dbg !142
  br label %merge21, !dbg !142

then34:                                           ; preds = %merge21
  %i37 = load i64, ptr %i, align 8, !dbg !142
  %start38 = load i64, ptr %start, align 8, !dbg !142
  %gt = icmp sgt i64 %i37, %start38, !dbg !142
  %gt.i64 = zext i1 %gt to i64, !dbg !142
  %cond39 = trunc i64 %gt.i64 to i1, !dbg !142
  br i1 %cond39, label %then40, label %else41, !dbg !142

else35:                                           ; preds = %merge21
  br label %merge36, !dbg !143

merge36:                                          ; preds = %else35, %merge42
  %ifval57 = phi i64 [ %add, %merge42 ], [ 0, %else35 ], !dbg !143
  %i58 = load i64, ptr %i, align 8, !dbg !144
  %add59 = add i64 %i58, 1, !dbg !144
  store i64 %add59, ptr %i, align 8, !dbg !144
  br label %while.cond, !dbg !144

then40:                                           ; preds = %then34
  %path43 = load ptr, ptr %path, align 8, !dbg !142
  %v.i6444 = ptrtoint ptr %path43 to i64, !dbg !142
  %start45 = load i64, ptr %start, align 8, !dbg !142
  %i46 = load i64, ptr %i, align 8, !dbg !142
  %comp47 = load ptr, ptr %comp, align 8, !dbg !142
  %v.i6448 = ptrtoint ptr %comp47 to i64, !dbg !142
  %a.ptr = inttoptr i64 %v.i6444 to ptr, !dbg !142
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !142
  %call50 = call i1 @fs_slice_eq(ptr %a.ptr, i64 %start45, i64 %i46, ptr %a.ptr49), !dbg !142
  %p.nat = zext i1 %call50 to i64, !dbg !142
  %cond51 = trunc i64 %p.nat to i1, !dbg !142
  br i1 %cond51, label %then52, label %else53, !dbg !142

else41:                                           ; preds = %then34
  br label %merge42, !dbg !145

merge42:                                          ; preds = %else41, %merge54
  %ifval55 = phi i64 [ 0, %merge54 ], [ 0, %else41 ], !dbg !145
  %i56 = load i64, ptr %i, align 8, !dbg !143
  %add = add i64 %i56, 1, !dbg !143
  store i64 %add, ptr %start, align 8, !dbg !143
  br label %merge36, !dbg !143

then52:                                           ; preds = %then40
  ret i1 true, !dbg !145

else53:                                           ; preds = %then40
  br label %merge54, !dbg !145

merge54:                                          ; preds = %else53
  br label %merge42, !dbg !145
}

define ptr @fs_path_info(ptr %0) !dbg !146 {
entry:
  %path = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %path, align 8, !dbg !140
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !147
  %path1 = load ptr, ptr %path, align 8, !dbg !147
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !147
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !147
  %call = call ptr @fs_path_dirname(ptr %a.ptr), !dbg !147
  %r.nat = ptrtoint ptr %call to i64, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !147
  store i64 %r.nat, ptr %field, align 8, !dbg !147
  %path2 = load ptr, ptr %path, align 8, !dbg !147
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !147
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !147
  %call5 = call ptr @fs_path_basename(ptr %a.ptr4), !dbg !147
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !147
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !147
  store i64 %r.nat6, ptr %field7, align 8, !dbg !147
  %path8 = load ptr, ptr %path, align 8, !dbg !147
  %v.i649 = ptrtoint ptr %path8 to i64, !dbg !147
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !147
  %call11 = call ptr @fs_path_extension(ptr %a.ptr10), !dbg !147
  %r.nat12 = ptrtoint ptr %call11 to i64, !dbg !147
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !147
  store i64 %r.nat12, ptr %field13, align 8, !dbg !147
  %path14 = load ptr, ptr %path, align 8, !dbg !147
  %v.i6415 = ptrtoint ptr %path14 to i64, !dbg !147
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !147
  %call17 = call ptr @fs_path_stem(ptr %a.ptr16), !dbg !147
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !147
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !147
  store i64 %r.nat18, ptr %field19, align 8, !dbg !147
  %path20 = load ptr, ptr %path, align 8, !dbg !147
  %v.i6421 = ptrtoint ptr %path20 to i64, !dbg !147
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !147
  %call23 = call i1 @fs_path_is_absolute(ptr %a.ptr22), !dbg !147
  %p.nat = zext i1 %call23 to i64, !dbg !147
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !147
  store i64 %p.nat, ptr %field24, align 8, !dbg !147
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !147
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !147
  ret ptr %ret.ptr, !dbg !147
}

declare noalias ptr @malloc(i32)

define i1 @fs_permission_check(i64 %0, i64 %1) !dbg !148 {
entry:
  %mode = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %mode, align 8, !dbg !147
  %mask = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %mask, align 8, !dbg !147
  %check_val = alloca i64, align 8, !dbg !151
  store i64 256, ptr %check_val, align 8, !dbg !151
    #dbg_declare(ptr %check_val, !150, !DIExpression(), !152)
  br label %while.cond, !dbg !153

while.cond:                                       ; preds = %merge, %entry
  %check_val1 = load i64, ptr %check_val, align 8, !dbg !153
  %ge = icmp sge i64 %check_val1, 1, !dbg !153
  %ge.i64 = zext i1 %ge to i64, !dbg !153
  %cond = trunc i64 %ge.i64 to i1, !dbg !153
  br i1 %cond, label %while.body, label %while.end, !dbg !153

while.body:                                       ; preds = %while.cond
  %mask2 = load i64, ptr %mask, align 8, !dbg !153
  %check_val3 = load i64, ptr %check_val, align 8, !dbg !153
  %call = call i1 @fs_has_bit(i64 %mask2, i64 %check_val3), !dbg !153
  %p.nat = zext i1 %call to i64, !dbg !153
  %cond4 = trunc i64 %p.nat to i1, !dbg !153
  br i1 %cond4, label %then, label %else, !dbg !153

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !154

then:                                             ; preds = %while.body
  %mode5 = load i64, ptr %mode, align 8, !dbg !153
  %check_val6 = load i64, ptr %check_val, align 8, !dbg !153
  %call7 = call i1 @fs_has_bit(i64 %mode5, i64 %check_val6), !dbg !153
  %p.nat8 = zext i1 %call7 to i64, !dbg !153
  %not.cmp = icmp eq i64 %p.nat8, 0, !dbg !153
  %not = zext i1 %not.cmp to i64, !dbg !153
  %cond9 = trunc i64 %not to i1, !dbg !153
  br i1 %cond9, label %then10, label %else11, !dbg !153

else:                                             ; preds = %while.body
  br label %merge, !dbg !155

merge:                                            ; preds = %else, %merge12
  %ifval = phi i64 [ 0, %merge12 ], [ 0, %else ], !dbg !155
  %check_val13 = load i64, ptr %check_val, align 8, !dbg !156
  %div = sdiv i64 %check_val13, 2, !dbg !156
  store i64 %div, ptr %check_val, align 8, !dbg !156
  br label %while.cond, !dbg !156

then10:                                           ; preds = %then
  ret i1 false, !dbg !155

else11:                                           ; preds = %then
  br label %merge12, !dbg !155

merge12:                                          ; preds = %else11
  br label %merge, !dbg !155
}

define ptr @fs_permission_string(i64 %0) !dbg !157 {
entry:
  %mode = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %mode, align 8, !dbg !154
  %result = alloca ptr, align 8, !dbg !160
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !160
    #dbg_declare(ptr %result, !159, !DIExpression(), !161)
  %mode1 = load i64, ptr %mode, align 8, !dbg !160
  %call = call i1 @fs_has_bit(i64 %mode1, i64 256), !dbg !160
  %p.nat = zext i1 %call to i64, !dbg !160
  %cond = trunc i64 %p.nat to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  %result2 = load ptr, ptr %result, align 8, !dbg !162
  %concat = call ptr @__vela_string_concat(ptr %result2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !162
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !162
  store i64 %concat.i64, ptr %result, align 8, !dbg !162
  br label %merge, !dbg !162

else:                                             ; preds = %entry
  %result3 = load ptr, ptr %result, align 8, !dbg !163
  %concat4 = call ptr @__vela_string_concat(ptr %result3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !163
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !163
  store i64 %concat.i645, ptr %result, align 8, !dbg !163
  br label %merge, !dbg !163

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ %concat.i645, %else ], !dbg !163
  %mode6 = load i64, ptr %mode, align 8, !dbg !163
  %call7 = call i1 @fs_has_bit(i64 %mode6, i64 128), !dbg !163
  %p.nat8 = zext i1 %call7 to i64, !dbg !163
  %cond9 = trunc i64 %p.nat8 to i1, !dbg !163
  br i1 %cond9, label %then10, label %else11, !dbg !163

then10:                                           ; preds = %merge
  %result13 = load ptr, ptr %result, align 8, !dbg !164
  %concat14 = call ptr @__vela_string_concat(ptr %result13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !164
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !164
  store i64 %concat.i6415, ptr %result, align 8, !dbg !164
  br label %merge12, !dbg !164

else11:                                           ; preds = %merge
  %result16 = load ptr, ptr %result, align 8, !dbg !165
  %concat17 = call ptr @__vela_string_concat(ptr %result16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !165
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !165
  store i64 %concat.i6418, ptr %result, align 8, !dbg !165
  br label %merge12, !dbg !165

merge12:                                          ; preds = %else11, %then10
  %ifval19 = phi i64 [ %concat.i6415, %then10 ], [ %concat.i6418, %else11 ], !dbg !165
  %mode20 = load i64, ptr %mode, align 8, !dbg !165
  %call21 = call i1 @fs_has_bit(i64 %mode20, i64 64), !dbg !165
  %p.nat22 = zext i1 %call21 to i64, !dbg !165
  %cond23 = trunc i64 %p.nat22 to i1, !dbg !165
  br i1 %cond23, label %then24, label %else25, !dbg !165

then24:                                           ; preds = %merge12
  %result27 = load ptr, ptr %result, align 8, !dbg !166
  %concat28 = call ptr @__vela_string_concat(ptr %result27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !166
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !166
  store i64 %concat.i6429, ptr %result, align 8, !dbg !166
  br label %merge26, !dbg !166

else25:                                           ; preds = %merge12
  %result30 = load ptr, ptr %result, align 8, !dbg !167
  %concat31 = call ptr @__vela_string_concat(ptr %result30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !167
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !167
  store i64 %concat.i6432, ptr %result, align 8, !dbg !167
  br label %merge26, !dbg !167

merge26:                                          ; preds = %else25, %then24
  %ifval33 = phi i64 [ %concat.i6429, %then24 ], [ %concat.i6432, %else25 ], !dbg !167
  %mode34 = load i64, ptr %mode, align 8, !dbg !167
  %call35 = call i1 @fs_has_bit(i64 %mode34, i64 32), !dbg !167
  %p.nat36 = zext i1 %call35 to i64, !dbg !167
  %cond37 = trunc i64 %p.nat36 to i1, !dbg !167
  br i1 %cond37, label %then38, label %else39, !dbg !167

then38:                                           ; preds = %merge26
  %result41 = load ptr, ptr %result, align 8, !dbg !168
  %concat42 = call ptr @__vela_string_concat(ptr %result41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !168
  store i64 %concat.i6443, ptr %result, align 8, !dbg !168
  br label %merge40, !dbg !168

else39:                                           ; preds = %merge26
  %result44 = load ptr, ptr %result, align 8, !dbg !169
  %concat45 = call ptr @__vela_string_concat(ptr %result44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !169
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !169
  store i64 %concat.i6446, ptr %result, align 8, !dbg !169
  br label %merge40, !dbg !169

merge40:                                          ; preds = %else39, %then38
  %ifval47 = phi i64 [ %concat.i6443, %then38 ], [ %concat.i6446, %else39 ], !dbg !169
  %mode48 = load i64, ptr %mode, align 8, !dbg !169
  %call49 = call i1 @fs_has_bit(i64 %mode48, i64 16), !dbg !169
  %p.nat50 = zext i1 %call49 to i64, !dbg !169
  %cond51 = trunc i64 %p.nat50 to i1, !dbg !169
  br i1 %cond51, label %then52, label %else53, !dbg !169

then52:                                           ; preds = %merge40
  %result55 = load ptr, ptr %result, align 8, !dbg !170
  %concat56 = call ptr @__vela_string_concat(ptr %result55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !170
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !170
  store i64 %concat.i6457, ptr %result, align 8, !dbg !170
  br label %merge54, !dbg !170

else53:                                           ; preds = %merge40
  %result58 = load ptr, ptr %result, align 8, !dbg !171
  %concat59 = call ptr @__vela_string_concat(ptr %result58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !171
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !171
  store i64 %concat.i6460, ptr %result, align 8, !dbg !171
  br label %merge54, !dbg !171

merge54:                                          ; preds = %else53, %then52
  %ifval61 = phi i64 [ %concat.i6457, %then52 ], [ %concat.i6460, %else53 ], !dbg !171
  %mode62 = load i64, ptr %mode, align 8, !dbg !171
  %call63 = call i1 @fs_has_bit(i64 %mode62, i64 8), !dbg !171
  %p.nat64 = zext i1 %call63 to i64, !dbg !171
  %cond65 = trunc i64 %p.nat64 to i1, !dbg !171
  br i1 %cond65, label %then66, label %else67, !dbg !171

then66:                                           ; preds = %merge54
  %result69 = load ptr, ptr %result, align 8, !dbg !172
  %concat70 = call ptr @__vela_string_concat(ptr %result69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !172
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !172
  store i64 %concat.i6471, ptr %result, align 8, !dbg !172
  br label %merge68, !dbg !172

else67:                                           ; preds = %merge54
  %result72 = load ptr, ptr %result, align 8, !dbg !173
  %concat73 = call ptr @__vela_string_concat(ptr %result72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !173
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !173
  store i64 %concat.i6474, ptr %result, align 8, !dbg !173
  br label %merge68, !dbg !173

merge68:                                          ; preds = %else67, %then66
  %ifval75 = phi i64 [ %concat.i6471, %then66 ], [ %concat.i6474, %else67 ], !dbg !173
  %mode76 = load i64, ptr %mode, align 8, !dbg !173
  %call77 = call i1 @fs_has_bit(i64 %mode76, i64 4), !dbg !173
  %p.nat78 = zext i1 %call77 to i64, !dbg !173
  %cond79 = trunc i64 %p.nat78 to i1, !dbg !173
  br i1 %cond79, label %then80, label %else81, !dbg !173

then80:                                           ; preds = %merge68
  %result83 = load ptr, ptr %result, align 8, !dbg !174
  %concat84 = call ptr @__vela_string_concat(ptr %result83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !174
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !174
  store i64 %concat.i6485, ptr %result, align 8, !dbg !174
  br label %merge82, !dbg !174

else81:                                           ; preds = %merge68
  %result86 = load ptr, ptr %result, align 8, !dbg !175
  %concat87 = call ptr @__vela_string_concat(ptr %result86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !175
  store i64 %concat.i6488, ptr %result, align 8, !dbg !175
  br label %merge82, !dbg !175

merge82:                                          ; preds = %else81, %then80
  %ifval89 = phi i64 [ %concat.i6485, %then80 ], [ %concat.i6488, %else81 ], !dbg !175
  %mode90 = load i64, ptr %mode, align 8, !dbg !175
  %call91 = call i1 @fs_has_bit(i64 %mode90, i64 2), !dbg !175
  %p.nat92 = zext i1 %call91 to i64, !dbg !175
  %cond93 = trunc i64 %p.nat92 to i1, !dbg !175
  br i1 %cond93, label %then94, label %else95, !dbg !175

then94:                                           ; preds = %merge82
  %result97 = load ptr, ptr %result, align 8, !dbg !176
  %concat98 = call ptr @__vela_string_concat(ptr %result97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !176
  store i64 %concat.i6499, ptr %result, align 8, !dbg !176
  br label %merge96, !dbg !176

else95:                                           ; preds = %merge82
  %result100 = load ptr, ptr %result, align 8, !dbg !177
  %concat101 = call ptr @__vela_string_concat(ptr %result100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !177
  store i64 %concat.i64102, ptr %result, align 8, !dbg !177
  br label %merge96, !dbg !177

merge96:                                          ; preds = %else95, %then94
  %ifval103 = phi i64 [ %concat.i6499, %then94 ], [ %concat.i64102, %else95 ], !dbg !177
  %mode104 = load i64, ptr %mode, align 8, !dbg !177
  %call105 = call i1 @fs_has_bit(i64 %mode104, i64 1), !dbg !177
  %p.nat106 = zext i1 %call105 to i64, !dbg !177
  %cond107 = trunc i64 %p.nat106 to i1, !dbg !177
  br i1 %cond107, label %then108, label %else109, !dbg !177

then108:                                          ; preds = %merge96
  %result111 = load ptr, ptr %result, align 8, !dbg !178
  %concat112 = call ptr @__vela_string_concat(ptr %result111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !178
  %concat.i64113 = ptrtoint ptr %concat112 to i64, !dbg !178
  store i64 %concat.i64113, ptr %result, align 8, !dbg !178
  br label %merge110, !dbg !178

else109:                                          ; preds = %merge96
  %result114 = load ptr, ptr %result, align 8, !dbg !179
  %concat115 = call ptr @__vela_string_concat(ptr %result114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !179
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !179
  store i64 %concat.i64116, ptr %result, align 8, !dbg !179
  br label %merge110, !dbg !179

merge110:                                         ; preds = %else109, %then108
  %ifval117 = phi i64 [ %concat.i64113, %then108 ], [ %concat.i64116, %else109 ], !dbg !179
  %result118 = load ptr, ptr %result, align 8, !dbg !180
  %v.i64 = ptrtoint ptr %result118 to i64, !dbg !180
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !180
  ret ptr %ret.ptr, !dbg !180
}

define ptr @fs_file_type_name(i64 %0) !dbg !181 {
entry:
  %ft = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %ft, align 8, !dbg !180
  %ft1 = load i64, ptr %ft, align 8, !dbg !180
  %eq = icmp eq i64 %ft1, 0, !dbg !180
  %eq.i64 = zext i1 %eq to i64, !dbg !180
  %cond = trunc i64 %eq.i64 to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !182

else:                                             ; preds = %entry
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  %ft2 = load i64, ptr %ft, align 8, !dbg !182
  %eq3 = icmp eq i64 %ft2, 1, !dbg !182
  %eq.i644 = zext i1 %eq3 to i64, !dbg !182
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !182
  br i1 %cond5, label %then6, label %else7, !dbg !182

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !183

else7:                                            ; preds = %merge
  br label %merge8, !dbg !183

merge8:                                           ; preds = %else7
  %ft9 = load i64, ptr %ft, align 8, !dbg !183
  %eq10 = icmp eq i64 %ft9, 2, !dbg !183
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !183
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !183
  br i1 %cond12, label %then13, label %else14, !dbg !183

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !184

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !184

merge15:                                          ; preds = %else14
  %ft16 = load i64, ptr %ft, align 8, !dbg !184
  %eq17 = icmp eq i64 %ft16, 3, !dbg !184
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !184
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !184
  br i1 %cond19, label %then20, label %else21, !dbg !184

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !185

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !185

merge22:                                          ; preds = %else21
  %ft23 = load i64, ptr %ft, align 8, !dbg !185
  %eq24 = icmp eq i64 %ft23, 4, !dbg !185
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !185
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !185
  br i1 %cond26, label %then27, label %else28, !dbg !185

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !186

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !186

merge29:                                          ; preds = %else28
  %ft30 = load i64, ptr %ft, align 8, !dbg !186
  %eq31 = icmp eq i64 %ft30, 5, !dbg !186
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !186
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !186
  br i1 %cond33, label %then34, label %else35, !dbg !186

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !187

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !187

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !188
}

define ptr @fs_size_format(i64 %0) !dbg !189 {
entry:
  %bytes = alloca i64, align 8, !dbg !188
  store i64 %0, ptr %bytes, align 8, !dbg !188
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !188
  %lt = icmp slt i64 %bytes1, 0, !dbg !188
  %lt.i64 = zext i1 %lt to i64, !dbg !188
  %cond = trunc i64 %lt.i64 to i1, !dbg !188
  br i1 %cond, label %then, label %else, !dbg !188

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !197
  %lt3 = icmp slt i64 %bytes2, 1024, !dbg !197
  %lt.i644 = zext i1 %lt3 to i64, !dbg !197
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !197
  br i1 %cond5, label %then6, label %else7, !dbg !197

then6:                                            ; preds = %merge
  %bytes9 = load i64, ptr %bytes, align 8, !dbg !198
  %istr = call ptr @__vela_i64_to_string(i64 %bytes9), !dbg !198
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !198
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !198
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !198
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !198
  ret ptr %ret.ptr, !dbg !198

else7:                                            ; preds = %merge
  br label %merge8, !dbg !198

merge8:                                           ; preds = %else7
  %bytes10 = load i64, ptr %bytes, align 8, !dbg !198
  %lt11 = icmp slt i64 %bytes10, 1048576, !dbg !198
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !198
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !198
  br i1 %cond13, label %then14, label %else15, !dbg !198

then14:                                           ; preds = %merge8
  %bytes17 = load i64, ptr %bytes, align 8, !dbg !199
  %div = sdiv i64 %bytes17, 1024, !dbg !199
  %whole = alloca i64, align 8, !dbg !199
  store i64 %div, ptr %whole, align 8, !dbg !199
    #dbg_declare(ptr %whole, !191, !DIExpression(), !200)
  %bytes18 = load i64, ptr %bytes, align 8, !dbg !201
  %rem = srem i64 %bytes18, 1024, !dbg !201
  %mul = mul i64 %rem, 10, !dbg !201
  %div19 = sdiv i64 %mul, 1024, !dbg !201
  %frac = alloca i64, align 8, !dbg !201
  store i64 %div19, ptr %frac, align 8, !dbg !201
    #dbg_declare(ptr %frac, !192, !DIExpression(), !202)
  %istr20 = call ptr @__vela_i64_to_string(i64 %div), !dbg !203
  %istr.i6421 = ptrtoint ptr %istr20 to i64, !dbg !203
  %concat22 = call ptr @__vela_string_concat(i64 %istr.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !203
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !203
  %istr24 = call ptr @__vela_i64_to_string(i64 %div19), !dbg !203
  %istr.i6425 = ptrtoint ptr %istr24 to i64, !dbg !203
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 %istr.i6425), !dbg !203
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !203
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !203
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !203
  %ret.ptr30 = inttoptr i64 %concat.i6429 to ptr, !dbg !203
  ret ptr %ret.ptr30, !dbg !203

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !203

merge16:                                          ; preds = %else15
  %bytes31 = load i64, ptr %bytes, align 8, !dbg !203
  %lt32 = icmp slt i64 %bytes31, 1073741824, !dbg !203
  %lt.i6433 = zext i1 %lt32 to i64, !dbg !203
  %cond34 = trunc i64 %lt.i6433 to i1, !dbg !203
  br i1 %cond34, label %then35, label %else36, !dbg !203

then35:                                           ; preds = %merge16
  %bytes38 = load i64, ptr %bytes, align 8, !dbg !204
  %div39 = sdiv i64 %bytes38, 1048576, !dbg !204
  %whole40 = alloca i64, align 8, !dbg !204
  store i64 %div39, ptr %whole40, align 8, !dbg !204
    #dbg_declare(ptr %whole40, !193, !DIExpression(), !205)
  %bytes41 = load i64, ptr %bytes, align 8, !dbg !206
  %rem42 = srem i64 %bytes41, 1048576, !dbg !206
  %mul43 = mul i64 %rem42, 10, !dbg !206
  %div44 = sdiv i64 %mul43, 1048576, !dbg !206
  %frac45 = alloca i64, align 8, !dbg !206
  store i64 %div44, ptr %frac45, align 8, !dbg !206
    #dbg_declare(ptr %frac45, !194, !DIExpression(), !207)
  %istr46 = call ptr @__vela_i64_to_string(i64 %div39), !dbg !208
  %istr.i6447 = ptrtoint ptr %istr46 to i64, !dbg !208
  %concat48 = call ptr @__vela_string_concat(i64 %istr.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !208
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !208
  %istr50 = call ptr @__vela_i64_to_string(i64 %div44), !dbg !208
  %istr.i6451 = ptrtoint ptr %istr50 to i64, !dbg !208
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 %istr.i6451), !dbg !208
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !208
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !208
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !208
  %ret.ptr56 = inttoptr i64 %concat.i6455 to ptr, !dbg !208
  ret ptr %ret.ptr56, !dbg !208

else36:                                           ; preds = %merge16
  br label %merge37, !dbg !208

merge37:                                          ; preds = %else36
  %bytes57 = load i64, ptr %bytes, align 8, !dbg !209
  %div58 = sdiv i64 %bytes57, 1073741824, !dbg !209
  %whole59 = alloca i64, align 8, !dbg !209
  store i64 %div58, ptr %whole59, align 8, !dbg !209
    #dbg_declare(ptr %whole59, !195, !DIExpression(), !210)
  %bytes60 = load i64, ptr %bytes, align 8, !dbg !211
  %rem61 = srem i64 %bytes60, 1073741824, !dbg !211
  %mul62 = mul i64 %rem61, 10, !dbg !211
  %div63 = sdiv i64 %mul62, 1073741824, !dbg !211
  %frac64 = alloca i64, align 8, !dbg !211
  store i64 %div63, ptr %frac64, align 8, !dbg !211
    #dbg_declare(ptr %frac64, !196, !DIExpression(), !212)
  %istr65 = call ptr @__vela_i64_to_string(i64 %div58), !dbg !213
  %istr.i6466 = ptrtoint ptr %istr65 to i64, !dbg !213
  %concat67 = call ptr @__vela_string_concat(i64 %istr.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !213
  %istr69 = call ptr @__vela_i64_to_string(i64 %div63), !dbg !213
  %istr.i6470 = ptrtoint ptr %istr69 to i64, !dbg !213
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 %istr.i6470), !dbg !213
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !213
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !213
  %ret.ptr75 = inttoptr i64 %concat.i6474 to ptr, !dbg !213
  ret ptr %ret.ptr75, !dbg !213
}

declare ptr @__vela_i64_to_string(i64)

define ptr @fs_error_name(i64 %0) !dbg !214 {
entry:
  %code = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %code, align 8, !dbg !213
  %code1 = load i64, ptr %code, align 8, !dbg !213
  %eq = icmp eq i64 %code1, 0, !dbg !213
  %eq.i64 = zext i1 %eq to i64, !dbg !213
  %cond = trunc i64 %eq.i64 to i1, !dbg !213
  br i1 %cond, label %then, label %else, !dbg !213

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !215

else:                                             ; preds = %entry
  br label %merge, !dbg !215

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !215
  %eq3 = icmp eq i64 %code2, 1, !dbg !215
  %eq.i644 = zext i1 %eq3 to i64, !dbg !215
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !215
  br i1 %cond5, label %then6, label %else7, !dbg !215

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !216

else7:                                            ; preds = %merge
  br label %merge8, !dbg !216

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !216
  %eq10 = icmp eq i64 %code9, 2, !dbg !216
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !216
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !216
  br i1 %cond12, label %then13, label %else14, !dbg !216

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !217

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !217

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !217
  %eq17 = icmp eq i64 %code16, 3, !dbg !217
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !217
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !217
  br i1 %cond19, label %then20, label %else21, !dbg !217

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !218

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !218

merge22:                                          ; preds = %else21
  %code23 = load i64, ptr %code, align 8, !dbg !218
  %eq24 = icmp eq i64 %code23, 4, !dbg !218
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !218
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !218
  br i1 %cond26, label %then27, label %else28, !dbg !218

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !219

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !219

merge29:                                          ; preds = %else28
  %code30 = load i64, ptr %code, align 8, !dbg !219
  %eq31 = icmp eq i64 %code30, 5, !dbg !219
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !219
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !219
  br i1 %cond33, label %then34, label %else35, !dbg !219

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !220

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !220

merge36:                                          ; preds = %else35
  %code37 = load i64, ptr %code, align 8, !dbg !220
  %eq38 = icmp eq i64 %code37, 6, !dbg !220
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !220
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !220
  br i1 %cond40, label %then41, label %else42, !dbg !220

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !221

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !221

merge43:                                          ; preds = %else42
  %code44 = load i64, ptr %code, align 8, !dbg !221
  %eq45 = icmp eq i64 %code44, 7, !dbg !221
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !221
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !221
  br i1 %cond47, label %then48, label %else49, !dbg !221

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !222

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !222

merge50:                                          ; preds = %else49
  %code51 = load i64, ptr %code, align 8, !dbg !222
  %eq52 = icmp eq i64 %code51, 8, !dbg !222
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !222
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !222
  br i1 %cond54, label %then55, label %else56, !dbg !222

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !223

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !223

merge57:                                          ; preds = %else56
  %code58 = load i64, ptr %code, align 8, !dbg !223
  %eq59 = icmp eq i64 %code58, 9, !dbg !223
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !223
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !223
  br i1 %cond61, label %then62, label %else63, !dbg !223

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !224

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !224

merge64:                                          ; preds = %else63
  %code65 = load i64, ptr %code, align 8, !dbg !224
  %eq66 = icmp eq i64 %code65, 10, !dbg !224
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !224
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !224
  br i1 %cond68, label %then69, label %else70, !dbg !224

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !225

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !225

merge71:                                          ; preds = %else70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !226
}

define ptr @fs_file_info_describe(ptr %0) !dbg !227 {
entry:
  %info = alloca ptr, align 8, !dbg !226
  store ptr %0, ptr %info, align 8, !dbg !226
  %info1 = load ptr, ptr %info, align 8, !dbg !232
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !232
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !232
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !232
  %file_type = load i64, ptr %field, align 8, !dbg !232
  %call = call ptr @fs_file_type_name(i64 %file_type), !dbg !232
  %r.nat = ptrtoint ptr %call to i64, !dbg !232
  %type_str = alloca i64, align 8, !dbg !232
  store i64 %r.nat, ptr %type_str, align 8, !dbg !232
    #dbg_declare(ptr %type_str, !229, !DIExpression(), !233)
  %info2 = load ptr, ptr %info, align 8, !dbg !234
  %v.i643 = ptrtoint ptr %info2 to i64, !dbg !234
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !234
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !234
  %size = load i64, ptr %field5, align 8, !dbg !234
  %call6 = call ptr @fs_size_format(i64 %size), !dbg !234
  %r.nat7 = ptrtoint ptr %call6 to i64, !dbg !234
  %size_str = alloca i64, align 8, !dbg !234
  store i64 %r.nat7, ptr %size_str, align 8, !dbg !234
    #dbg_declare(ptr %size_str, !230, !DIExpression(), !235)
  %info8 = load ptr, ptr %info, align 8, !dbg !236
  %v.i649 = ptrtoint ptr %info8 to i64, !dbg !236
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !236
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !236
  %permissions = load i64, ptr %field11, align 8, !dbg !236
  %call12 = call ptr @fs_permission_string(i64 %permissions), !dbg !236
  %r.nat13 = ptrtoint ptr %call12 to i64, !dbg !236
  %perm_str = alloca i64, align 8, !dbg !236
  store i64 %r.nat13, ptr %perm_str, align 8, !dbg !236
    #dbg_declare(ptr %perm_str, !231, !DIExpression(), !237)
  %info14 = load ptr, ptr %info, align 8, !dbg !238
  %field15 = call i64 @FileInfo.__field_get_name(ptr %info14), !dbg !238
  %concat = call ptr @__vela_string_concat(i64 %field15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !238
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !238
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.nat), !dbg !238
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !238
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !238
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !238
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %r.nat7), !dbg !238
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !238
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !238
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !238
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 %r.nat13), !dbg !238
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !238
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !238
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !238
  %ret.ptr = inttoptr i64 %concat.i6427 to ptr, !dbg !238
  ret ptr %ret.ptr, !dbg !238
}

define ptr @fs_mime_from_ext(ptr %0) !dbg !239 {
entry:
  %ext = alloca ptr, align 8, !dbg !238
  store ptr %0, ptr %ext, align 8, !dbg !238
  %ext1 = load ptr, ptr %ext, align 8, !dbg !238
  %v.i64 = ptrtoint ptr %ext1 to i64, !dbg !238
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !238
  %cond = trunc i64 %streq to i1, !dbg !238
  br i1 %cond, label %then, label %else, !dbg !238

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !240

else:                                             ; preds = %entry
  br label %merge, !dbg !240

merge:                                            ; preds = %else
  %ext2 = load ptr, ptr %ext, align 8, !dbg !240
  %v.i643 = ptrtoint ptr %ext2 to i64, !dbg !240
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !240
  %cond5 = trunc i64 %streq4 to i1, !dbg !240
  br i1 %cond5, label %then6, label %else7, !dbg !240

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), !dbg !241

else7:                                            ; preds = %merge
  br label %merge8, !dbg !241

merge8:                                           ; preds = %else7
  %ext9 = load ptr, ptr %ext, align 8, !dbg !241
  %v.i6410 = ptrtoint ptr %ext9 to i64, !dbg !241
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !241
  %cond12 = trunc i64 %streq11 to i1, !dbg !241
  br i1 %cond12, label %then13, label %else14, !dbg !241

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !242

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !242

merge15:                                          ; preds = %else14
  %ext16 = load ptr, ptr %ext, align 8, !dbg !242
  %v.i6417 = ptrtoint ptr %ext16 to i64, !dbg !242
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !242
  %cond19 = trunc i64 %streq18 to i1, !dbg !242
  br i1 %cond19, label %then20, label %else21, !dbg !242

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !243

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !243

merge22:                                          ; preds = %else21
  %ext23 = load ptr, ptr %ext, align 8, !dbg !243
  %v.i6424 = ptrtoint ptr %ext23 to i64, !dbg !243
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !243
  %cond26 = trunc i64 %streq25 to i1, !dbg !243
  br i1 %cond26, label %then27, label %else28, !dbg !243

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !244

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !244

merge29:                                          ; preds = %else28
  %ext30 = load ptr, ptr %ext, align 8, !dbg !244
  %v.i6431 = ptrtoint ptr %ext30 to i64, !dbg !244
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !244
  %cond33 = trunc i64 %streq32 to i1, !dbg !244
  br i1 %cond33, label %then34, label %else35, !dbg !244

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), !dbg !245

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !245

merge36:                                          ; preds = %else35
  %ext37 = load ptr, ptr %ext, align 8, !dbg !245
  %v.i6438 = ptrtoint ptr %ext37 to i64, !dbg !245
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !245
  %cond40 = trunc i64 %streq39 to i1, !dbg !245
  br i1 %cond40, label %then41, label %else42, !dbg !245

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), !dbg !246

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !246

merge43:                                          ; preds = %else42
  %ext44 = load ptr, ptr %ext, align 8, !dbg !246
  %v.i6445 = ptrtoint ptr %ext44 to i64, !dbg !246
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !246
  %cond47 = trunc i64 %streq46 to i1, !dbg !246
  br i1 %cond47, label %then48, label %else49, !dbg !246

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), !dbg !247

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !247

merge50:                                          ; preds = %else49
  %ext51 = load ptr, ptr %ext, align 8, !dbg !247
  %v.i6452 = ptrtoint ptr %ext51 to i64, !dbg !247
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !247
  %cond54 = trunc i64 %streq53 to i1, !dbg !247
  br i1 %cond54, label %then55, label %else56, !dbg !247

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !248

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !248

merge57:                                          ; preds = %else56
  %ext58 = load ptr, ptr %ext, align 8, !dbg !248
  %v.i6459 = ptrtoint ptr %ext58 to i64, !dbg !248
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !248
  %cond61 = trunc i64 %streq60 to i1, !dbg !248
  br i1 %cond61, label %then62, label %else63, !dbg !248

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !249

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !249

merge64:                                          ; preds = %else63
  %ext65 = load ptr, ptr %ext, align 8, !dbg !249
  %v.i6466 = ptrtoint ptr %ext65 to i64, !dbg !249
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !249
  %cond68 = trunc i64 %streq67 to i1, !dbg !249
  br i1 %cond68, label %then69, label %else70, !dbg !249

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !250

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !250

merge71:                                          ; preds = %else70
  %ext72 = load ptr, ptr %ext, align 8, !dbg !250
  %v.i6473 = ptrtoint ptr %ext72 to i64, !dbg !250
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !250
  %cond75 = trunc i64 %streq74 to i1, !dbg !250
  br i1 %cond75, label %then76, label %else77, !dbg !250

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !251

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !251

merge78:                                          ; preds = %else77
  %ext79 = load ptr, ptr %ext, align 8, !dbg !251
  %v.i6480 = ptrtoint ptr %ext79 to i64, !dbg !251
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !251
  %cond82 = trunc i64 %streq81 to i1, !dbg !251
  br i1 %cond82, label %then83, label %else84, !dbg !251

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !252

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !252

merge85:                                          ; preds = %else84
  %ext86 = load ptr, ptr %ext, align 8, !dbg !252
  %v.i6487 = ptrtoint ptr %ext86 to i64, !dbg !252
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !252
  %cond89 = trunc i64 %streq88 to i1, !dbg !252
  br i1 %cond89, label %then90, label %else91, !dbg !252

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !253

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !253

merge92:                                          ; preds = %else91
  %ext93 = load ptr, ptr %ext, align 8, !dbg !253
  %v.i6494 = ptrtoint ptr %ext93 to i64, !dbg !253
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !253
  %cond96 = trunc i64 %streq95 to i1, !dbg !253
  br i1 %cond96, label %then97, label %else98, !dbg !253

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), !dbg !254

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !254

merge99:                                          ; preds = %else98
  %ext100 = load ptr, ptr %ext, align 8, !dbg !254
  %v.i64101 = ptrtoint ptr %ext100 to i64, !dbg !254
  %streq102 = call i64 @str_eq(i64 %v.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !254
  %cond103 = trunc i64 %streq102 to i1, !dbg !254
  br i1 %cond103, label %then104, label %else105, !dbg !254

then104:                                          ; preds = %merge99
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !255

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !255

merge106:                                         ; preds = %else105
  %ext107 = load ptr, ptr %ext, align 8, !dbg !255
  %v.i64108 = ptrtoint ptr %ext107 to i64, !dbg !255
  %streq109 = call i64 @str_eq(i64 %v.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !255
  %cond110 = trunc i64 %streq109 to i1, !dbg !255
  br i1 %cond110, label %then111, label %else112, !dbg !255

then111:                                          ; preds = %merge106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !256

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !256

merge113:                                         ; preds = %else112
  %ext114 = load ptr, ptr %ext, align 8, !dbg !256
  %v.i64115 = ptrtoint ptr %ext114 to i64, !dbg !256
  %streq116 = call i64 @str_eq(i64 %v.i64115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !256
  %cond117 = trunc i64 %streq116 to i1, !dbg !256
  br i1 %cond117, label %then118, label %else119, !dbg !256

then118:                                          ; preds = %merge113
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), !dbg !257

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !257

merge120:                                         ; preds = %else119
  %ext121 = load ptr, ptr %ext, align 8, !dbg !257
  %v.i64122 = ptrtoint ptr %ext121 to i64, !dbg !257
  %streq123 = call i64 @str_eq(i64 %v.i64122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !257
  %cond124 = trunc i64 %streq123 to i1, !dbg !257
  br i1 %cond124, label %then125, label %else126, !dbg !257

then125:                                          ; preds = %merge120
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), !dbg !258

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !258

merge127:                                         ; preds = %else126
  %ext128 = load ptr, ptr %ext, align 8, !dbg !258
  %v.i64129 = ptrtoint ptr %ext128 to i64, !dbg !258
  %streq130 = call i64 @str_eq(i64 %v.i64129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !258
  %cond131 = trunc i64 %streq130 to i1, !dbg !258
  br i1 %cond131, label %then132, label %else133, !dbg !258

then132:                                          ; preds = %merge127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), !dbg !259

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !259

merge134:                                         ; preds = %else133
  %ext135 = load ptr, ptr %ext, align 8, !dbg !259
  %v.i64136 = ptrtoint ptr %ext135 to i64, !dbg !259
  %streq137 = call i64 @str_eq(i64 %v.i64136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !259
  %cond138 = trunc i64 %streq137 to i1, !dbg !259
  br i1 %cond138, label %then139, label %else140, !dbg !259

then139:                                          ; preds = %merge134
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), !dbg !260

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !260

merge141:                                         ; preds = %else140
  %ext142 = load ptr, ptr %ext, align 8, !dbg !260
  %v.i64143 = ptrtoint ptr %ext142 to i64, !dbg !260
  %streq144 = call i64 @str_eq(i64 %v.i64143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !260
  %cond145 = trunc i64 %streq144 to i1, !dbg !260
  br i1 %cond145, label %then146, label %else147, !dbg !260

then146:                                          ; preds = %merge141
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr), !dbg !261

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !261

merge148:                                         ; preds = %else147
  %ext149 = load ptr, ptr %ext, align 8, !dbg !261
  %v.i64150 = ptrtoint ptr %ext149 to i64, !dbg !261
  %streq151 = call i64 @str_eq(i64 %v.i64150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !261
  %cond152 = trunc i64 %streq151 to i1, !dbg !261
  br i1 %cond152, label %then153, label %else154, !dbg !261

then153:                                          ; preds = %merge148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr), !dbg !262

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !262

merge155:                                         ; preds = %else154
  %ext156 = load ptr, ptr %ext, align 8, !dbg !262
  %v.i64157 = ptrtoint ptr %ext156 to i64, !dbg !262
  %streq158 = call i64 @str_eq(i64 %v.i64157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !262
  %cond159 = trunc i64 %streq158 to i1, !dbg !262
  br i1 %cond159, label %then160, label %else161, !dbg !262

then160:                                          ; preds = %merge155
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr), !dbg !263

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !263

merge162:                                         ; preds = %else161
  %ext163 = load ptr, ptr %ext, align 8, !dbg !263
  %v.i64164 = ptrtoint ptr %ext163 to i64, !dbg !263
  %streq165 = call i64 @str_eq(i64 %v.i64164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !263
  %cond166 = trunc i64 %streq165 to i1, !dbg !263
  br i1 %cond166, label %then167, label %else168, !dbg !263

then167:                                          ; preds = %merge162
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr), !dbg !264

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !264

merge169:                                         ; preds = %else168
  %ext170 = load ptr, ptr %ext, align 8, !dbg !264
  %v.i64171 = ptrtoint ptr %ext170 to i64, !dbg !264
  %streq172 = call i64 @str_eq(i64 %v.i64171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !264
  %cond173 = trunc i64 %streq172 to i1, !dbg !264
  br i1 %cond173, label %then174, label %else175, !dbg !264

then174:                                          ; preds = %merge169
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr), !dbg !265

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !265

merge176:                                         ; preds = %else175
  %ext177 = load ptr, ptr %ext, align 8, !dbg !265
  %v.i64178 = ptrtoint ptr %ext177 to i64, !dbg !265
  %streq179 = call i64 @str_eq(i64 %v.i64178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !265
  %cond180 = trunc i64 %streq179 to i1, !dbg !265
  br i1 %cond180, label %then181, label %else182, !dbg !265

then181:                                          ; preds = %merge176
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr), !dbg !266

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !266

merge183:                                         ; preds = %else182
  %ext184 = load ptr, ptr %ext, align 8, !dbg !266
  %v.i64185 = ptrtoint ptr %ext184 to i64, !dbg !266
  %streq186 = call i64 @str_eq(i64 %v.i64185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !266
  %cond187 = trunc i64 %streq186 to i1, !dbg !266
  br i1 %cond187, label %then188, label %else189, !dbg !266

then188:                                          ; preds = %merge183
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr), !dbg !267

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !267

merge190:                                         ; preds = %else189
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr), !dbg !268
}

declare i64 @str_eq(ptr, ptr)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/fs.vl", directory: ".")
!2 = distinct !DISubprogram(name: "fs_has_bit", linkageName: "fs_has_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "remainder", scope: !2, file: !1, line: 37, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 36, column: 23, scope: !2)
!9 = !DILocation(line: 37, column: 5, scope: !2)
!10 = !DILocation(line: 37, scope: !2)
!11 = !DILocation(line: 39, column: 9, scope: !2)
!12 = !DILocation(line: 41, column: 5, scope: !2)
!13 = distinct !DISubprogram(name: "fs_last_byte_pos", linkageName: "fs_last_byte_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!14 = !{!15}
!15 = !DILocalVariable(name: "result", scope: !13, file: !1, line: 46, type: !7)
!16 = !DILocation(line: 46, column: 5, scope: !13)
!17 = !DILocation(line: 46, scope: !13)
!18 = !DILocation(line: 47, column: 5, scope: !13)
!19 = !DILocation(line: 49, column: 20, scope: !13)
!20 = !DILocation(line: 52, column: 5, scope: !13)
!21 = distinct !DISubprogram(name: "fs_strip_trailing_slashes", linkageName: "fs_strip_trailing_slashes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23}
!23 = !DILocalVariable(name: "end_pos", scope: !21, file: !1, line: 57, type: !7)
!24 = !DILocation(line: 57, column: 5, scope: !21)
!25 = !DILocation(line: 57, scope: !21)
!26 = !DILocation(line: 58, column: 5, scope: !21)
!27 = !DILocation(line: 59, column: 17, scope: !21)
!28 = !DILocation(line: 61, column: 5, scope: !21)
!29 = distinct !DISubprogram(name: "fs_slice_eq", linkageName: "fs_slice_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "slen", scope: !29, file: !1, line: 66, type: !7)
!32 = !DILocation(line: 66, column: 5, scope: !29)
!33 = !DILocation(line: 66, scope: !29)
!34 = !DILocation(line: 67, column: 26, scope: !29)
!35 = !DILocation(line: 68, column: 5, scope: !29)
!36 = !DILocation(line: 70, column: 13, scope: !29)
!37 = !DILocation(line: 73, column: 5, scope: !29)
!38 = distinct !DISubprogram(name: "fs_path_join", linkageName: "fs_path_join", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 81, column: 23, scope: !38)
!40 = !DILocation(line: 82, column: 23, scope: !38)
!41 = !DILocation(line: 85, column: 9, scope: !38)
!42 = !DILocation(line: 87, column: 5, scope: !38)
!43 = distinct !DISubprogram(name: "fs_path_is_absolute", linkageName: "fs_path_is_absolute", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 91, column: 26, scope: !43)
!45 = !DILocation(line: 93, column: 24, scope: !43)
!46 = !DILocation(line: 94, column: 5, scope: !43)
!47 = distinct !DISubprogram(name: "fs_path_dirname", linkageName: "fs_path_dirname", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50}
!49 = !DILocalVariable(name: "end_pos", scope: !47, file: !1, line: 99, type: !7)
!50 = !DILocalVariable(name: "last_slash", scope: !47, file: !1, line: 101, type: !7)
!51 = !DILocation(line: 98, column: 26, scope: !47)
!52 = !DILocation(line: 99, column: 5, scope: !47)
!53 = !DILocation(line: 99, scope: !47)
!54 = !DILocation(line: 101, column: 5, scope: !47)
!55 = !DILocation(line: 101, scope: !47)
!56 = !DILocation(line: 102, column: 5, scope: !47)
!57 = !DILocation(line: 104, column: 24, scope: !47)
!58 = !DILocation(line: 107, column: 25, scope: !47)
!59 = !DILocation(line: 108, column: 26, scope: !47)
!60 = !DILocation(line: 109, column: 5, scope: !47)
!61 = distinct !DISubprogram(name: "fs_path_basename", linkageName: "fs_path_basename", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64}
!63 = !DILocalVariable(name: "end_pos", scope: !61, file: !1, line: 114, type: !7)
!64 = !DILocalVariable(name: "last_slash", scope: !61, file: !1, line: 120, type: !7)
!65 = !DILocation(line: 113, column: 26, scope: !61)
!66 = !DILocation(line: 114, column: 5, scope: !61)
!67 = !DILocation(line: 114, scope: !61)
!68 = !DILocation(line: 117, column: 9, scope: !61)
!69 = !DILocation(line: 120, column: 5, scope: !61)
!70 = !DILocation(line: 120, scope: !61)
!71 = !DILocation(line: 121, column: 5, scope: !61)
!72 = !DILocation(line: 123, column: 24, scope: !61)
!73 = !DILocation(line: 126, column: 25, scope: !61)
!74 = !DILocation(line: 127, column: 5, scope: !61)
!75 = distinct !DISubprogram(name: "fs_path_extension", linkageName: "fs_path_extension", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "base", scope: !75, file: !1, line: 131, type: !7)
!78 = !DILocalVariable(name: "last_dot", scope: !75, file: !1, line: 134, type: !7)
!79 = !DILocation(line: 131, column: 5, scope: !75)
!80 = !DILocation(line: 131, scope: !75)
!81 = !DILocation(line: 132, column: 26, scope: !75)
!82 = !DILocation(line: 134, column: 5, scope: !75)
!83 = !DILocation(line: 134, scope: !75)
!84 = !DILocation(line: 135, column: 5, scope: !75)
!85 = !DILocation(line: 137, column: 22, scope: !75)
!86 = !DILocation(line: 141, column: 24, scope: !75)
!87 = !DILocation(line: 142, column: 5, scope: !75)
!88 = distinct !DISubprogram(name: "fs_path_stem", linkageName: "fs_path_stem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91}
!90 = !DILocalVariable(name: "base", scope: !88, file: !1, line: 146, type: !7)
!91 = !DILocalVariable(name: "last_dot", scope: !88, file: !1, line: 148, type: !7)
!92 = !DILocation(line: 146, column: 5, scope: !88)
!93 = !DILocation(line: 146, scope: !88)
!94 = !DILocation(line: 147, column: 26, scope: !88)
!95 = !DILocation(line: 148, column: 5, scope: !88)
!96 = !DILocation(line: 148, scope: !88)
!97 = !DILocation(line: 149, column: 5, scope: !88)
!98 = !DILocation(line: 151, column: 22, scope: !88)
!99 = !DILocation(line: 155, column: 24, scope: !88)
!100 = !DILocation(line: 156, column: 5, scope: !88)
!101 = distinct !DISubprogram(name: "fs_path_normalize", linkageName: "fs_path_normalize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106}
!103 = !DILocalVariable(name: "result", scope: !101, file: !1, line: 161, type: !7)
!104 = !DILocalVariable(name: "prev_slash", scope: !101, file: !1, line: 162, type: !7)
!105 = !DILocalVariable(name: "b", scope: !101, file: !1, line: 164, type: !7)
!106 = !DILocalVariable(name: "ch", scope: !101, file: !1, line: 171, type: !7)
!107 = !DILocation(line: 160, column: 26, scope: !101)
!108 = !DILocation(line: 161, column: 5, scope: !101)
!109 = !DILocation(line: 161, scope: !101)
!110 = !DILocation(line: 162, column: 5, scope: !101)
!111 = !DILocation(line: 162, scope: !101)
!112 = !DILocation(line: 163, column: 5, scope: !101)
!113 = !DILocation(line: 164, column: 9, scope: !101)
!114 = !DILocation(line: 164, scope: !101)
!115 = !DILocation(line: 173, column: 24, scope: !101)
!116 = !DILocation(line: 171, column: 13, scope: !101)
!117 = !DILocation(line: 171, scope: !101)
!118 = !DILocation(line: 172, column: 20, scope: !101)
!119 = !DILocation(line: 167, column: 24, scope: !101)
!120 = !DILocation(line: 169, column: 24, scope: !101)
!121 = !DILocation(line: 178, column: 16, scope: !101)
!122 = !DILocation(line: 180, column: 5, scope: !101)
!123 = distinct !DISubprogram(name: "fs_is_hidden", linkageName: "fs_is_hidden", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!124 = !DILocation(line: 184, column: 26, scope: !123)
!125 = !DILocation(line: 186, column: 24, scope: !123)
!126 = !DILocation(line: 187, column: 5, scope: !123)
!127 = distinct !DISubprogram(name: "fs_path_has_component", linkageName: "fs_path_has_component", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130, !131}
!129 = !DILocalVariable(name: "start", scope: !127, file: !1, line: 192, type: !7)
!130 = !DILocalVariable(name: "i", scope: !127, file: !1, line: 193, type: !7)
!131 = !DILocalVariable(name: "is_sep", scope: !127, file: !1, line: 195, type: !7)
!132 = !DILocation(line: 191, column: 45, scope: !127)
!133 = !DILocation(line: 192, column: 5, scope: !127)
!134 = !DILocation(line: 192, scope: !127)
!135 = !DILocation(line: 193, column: 5, scope: !127)
!136 = !DILocation(line: 193, scope: !127)
!137 = !DILocation(line: 194, column: 5, scope: !127)
!138 = !DILocation(line: 195, column: 9, scope: !127)
!139 = !DILocation(line: 195, scope: !127)
!140 = !DILocation(line: 213, column: 5, scope: !127)
!141 = !DILocation(line: 197, column: 20, scope: !127)
!142 = !DILocation(line: 200, column: 24, scope: !127)
!143 = !DILocation(line: 209, column: 19, scope: !127)
!144 = !DILocation(line: 211, column: 11, scope: !127)
!145 = !DILocation(line: 206, column: 21, scope: !127)
!146 = distinct !DISubprogram(name: "fs_path_info", linkageName: "fs_path_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 221, column: 5, scope: !146)
!148 = distinct !DISubprogram(name: "fs_permission_check", linkageName: "fs_permission_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150}
!150 = !DILocalVariable(name: "check_val", scope: !148, file: !1, line: 236, type: !7)
!151 = !DILocation(line: 236, column: 5, scope: !148)
!152 = !DILocation(line: 236, scope: !148)
!153 = !DILocation(line: 237, column: 5, scope: !148)
!154 = !DILocation(line: 245, column: 5, scope: !148)
!155 = !DILocation(line: 240, column: 17, scope: !148)
!156 = !DILocation(line: 243, column: 19, scope: !148)
!157 = distinct !DISubprogram(name: "fs_permission_string", linkageName: "fs_permission_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159}
!159 = !DILocalVariable(name: "result", scope: !157, file: !1, line: 249, type: !7)
!160 = !DILocation(line: 249, column: 5, scope: !157)
!161 = !DILocation(line: 249, scope: !157)
!162 = !DILocation(line: 251, column: 39, scope: !157)
!163 = !DILocation(line: 251, column: 69, scope: !157)
!164 = !DILocation(line: 252, column: 39, scope: !157)
!165 = !DILocation(line: 252, column: 69, scope: !157)
!166 = !DILocation(line: 253, column: 38, scope: !157)
!167 = !DILocation(line: 253, column: 68, scope: !157)
!168 = !DILocation(line: 255, column: 38, scope: !157)
!169 = !DILocation(line: 255, column: 68, scope: !157)
!170 = !DILocation(line: 256, column: 38, scope: !157)
!171 = !DILocation(line: 256, column: 68, scope: !157)
!172 = !DILocation(line: 257, column: 37, scope: !157)
!173 = !DILocation(line: 257, column: 67, scope: !157)
!174 = !DILocation(line: 259, column: 37, scope: !157)
!175 = !DILocation(line: 259, column: 67, scope: !157)
!176 = !DILocation(line: 260, column: 37, scope: !157)
!177 = !DILocation(line: 260, column: 67, scope: !157)
!178 = !DILocation(line: 261, column: 37, scope: !157)
!179 = !DILocation(line: 261, column: 67, scope: !157)
!180 = !DILocation(line: 262, column: 5, scope: !157)
!181 = distinct !DISubprogram(name: "fs_file_type_name", linkageName: "fs_file_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!182 = !DILocation(line: 270, column: 18, scope: !181)
!183 = !DILocation(line: 271, column: 18, scope: !181)
!184 = !DILocation(line: 272, column: 18, scope: !181)
!185 = !DILocation(line: 273, column: 18, scope: !181)
!186 = !DILocation(line: 274, column: 18, scope: !181)
!187 = !DILocation(line: 275, column: 18, scope: !181)
!188 = !DILocation(line: 276, column: 5, scope: !181)
!189 = distinct !DISubprogram(name: "fs_size_format", linkageName: "fs_size_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194, !195, !196}
!191 = !DILocalVariable(name: "whole", scope: !189, file: !1, line: 284, type: !7)
!192 = !DILocalVariable(name: "frac", scope: !189, file: !1, line: 285, type: !7)
!193 = !DILocalVariable(name: "whole", scope: !189, file: !1, line: 290, type: !7)
!194 = !DILocalVariable(name: "frac", scope: !189, file: !1, line: 291, type: !7)
!195 = !DILocalVariable(name: "whole", scope: !189, file: !1, line: 295, type: !7)
!196 = !DILocalVariable(name: "frac", scope: !189, file: !1, line: 296, type: !7)
!197 = !DILocation(line: 280, column: 20, scope: !189)
!198 = !DILocation(line: 281, column: 23, scope: !189)
!199 = !DILocation(line: 284, column: 9, scope: !189)
!200 = !DILocation(line: 284, scope: !189)
!201 = !DILocation(line: 285, column: 9, scope: !189)
!202 = !DILocation(line: 285, scope: !189)
!203 = !DILocation(line: 286, column: 9, scope: !189)
!204 = !DILocation(line: 290, column: 9, scope: !189)
!205 = !DILocation(line: 290, scope: !189)
!206 = !DILocation(line: 291, column: 9, scope: !189)
!207 = !DILocation(line: 291, scope: !189)
!208 = !DILocation(line: 292, column: 9, scope: !189)
!209 = !DILocation(line: 295, column: 5, scope: !189)
!210 = !DILocation(line: 295, scope: !189)
!211 = !DILocation(line: 296, column: 5, scope: !189)
!212 = !DILocation(line: 296, scope: !189)
!213 = !DILocation(line: 297, column: 5, scope: !189)
!214 = distinct !DISubprogram(name: "fs_error_name", linkageName: "fs_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!215 = !DILocation(line: 301, column: 20, scope: !214)
!216 = !DILocation(line: 302, column: 20, scope: !214)
!217 = !DILocation(line: 303, column: 20, scope: !214)
!218 = !DILocation(line: 304, column: 20, scope: !214)
!219 = !DILocation(line: 305, column: 20, scope: !214)
!220 = !DILocation(line: 306, column: 20, scope: !214)
!221 = !DILocation(line: 307, column: 20, scope: !214)
!222 = !DILocation(line: 308, column: 20, scope: !214)
!223 = !DILocation(line: 309, column: 20, scope: !214)
!224 = !DILocation(line: 310, column: 20, scope: !214)
!225 = !DILocation(line: 311, column: 21, scope: !214)
!226 = !DILocation(line: 312, column: 5, scope: !214)
!227 = distinct !DISubprogram(name: "fs_file_info_describe", linkageName: "fs_file_info_describe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !228)
!228 = !{!229, !230, !231}
!229 = !DILocalVariable(name: "type_str", scope: !227, file: !1, line: 316, type: !7)
!230 = !DILocalVariable(name: "size_str", scope: !227, file: !1, line: 317, type: !7)
!231 = !DILocalVariable(name: "perm_str", scope: !227, file: !1, line: 318, type: !7)
!232 = !DILocation(line: 316, column: 5, scope: !227)
!233 = !DILocation(line: 316, scope: !227)
!234 = !DILocation(line: 317, column: 5, scope: !227)
!235 = !DILocation(line: 317, scope: !227)
!236 = !DILocation(line: 318, column: 5, scope: !227)
!237 = !DILocation(line: 318, scope: !227)
!238 = !DILocation(line: 319, column: 5, scope: !227)
!239 = distinct !DISubprogram(name: "fs_mime_from_ext", linkageName: "fs_mime_from_ext", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 328, column: 24, scope: !239)
!241 = !DILocation(line: 329, column: 25, scope: !239)
!242 = !DILocation(line: 330, column: 24, scope: !239)
!243 = !DILocation(line: 331, column: 24, scope: !239)
!244 = !DILocation(line: 332, column: 24, scope: !239)
!245 = !DILocation(line: 333, column: 23, scope: !239)
!246 = !DILocation(line: 334, column: 23, scope: !239)
!247 = !DILocation(line: 336, column: 23, scope: !239)
!248 = !DILocation(line: 337, column: 25, scope: !239)
!249 = !DILocation(line: 338, column: 24, scope: !239)
!250 = !DILocation(line: 339, column: 24, scope: !239)
!251 = !DILocation(line: 340, column: 24, scope: !239)
!252 = !DILocation(line: 341, column: 23, scope: !239)
!253 = !DILocation(line: 342, column: 24, scope: !239)
!254 = !DILocation(line: 343, column: 25, scope: !239)
!255 = !DILocation(line: 345, column: 24, scope: !239)
!256 = !DILocation(line: 346, column: 24, scope: !239)
!257 = !DILocation(line: 347, column: 25, scope: !239)
!258 = !DILocation(line: 348, column: 24, scope: !239)
!259 = !DILocation(line: 349, column: 24, scope: !239)
!260 = !DILocation(line: 350, column: 24, scope: !239)
!261 = !DILocation(line: 351, column: 25, scope: !239)
!262 = !DILocation(line: 353, column: 24, scope: !239)
!263 = !DILocation(line: 354, column: 24, scope: !239)
!264 = !DILocation(line: 355, column: 24, scope: !239)
!265 = !DILocation(line: 357, column: 25, scope: !239)
!266 = !DILocation(line: 358, column: 26, scope: !239)
!267 = !DILocation(line: 359, column: 24, scope: !239)
!268 = !DILocation(line: 360, column: 5, scope: !239)
