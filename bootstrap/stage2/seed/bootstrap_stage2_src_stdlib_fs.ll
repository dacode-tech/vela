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

declare i64 @println(i64)

define i64 @PathInfo.__field_get_dirname(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %dirname = load i64, ptr %f.ptr, align 8
  ret i64 %dirname
}

define i64 @PathInfo.__field_set_dirname(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathInfo.__field_get_basename(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %basename = load i64, ptr %f.ptr, align 8
  ret i64 %basename
}

define i64 @PathInfo.__field_set_basename(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathInfo.__field_get_extension(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %extension = load i64, ptr %f.ptr, align 8
  ret i64 %extension
}

define i64 @PathInfo.__field_set_extension(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathInfo.__field_get_stem(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %stem = load i64, ptr %f.ptr, align 8
  ret i64 %stem
}

define i64 @PathInfo.__field_set_stem(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PathInfo.__field_get_is_absolute(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_absolute = load i64, ptr %f.ptr, align 8
  ret i64 %is_absolute
}

define i64 @PathInfo.__field_set_is_absolute(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FileInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileInfo.__field_get_file_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %file_type = load i64, ptr %f.ptr, align 8
  ret i64 %file_type
}

define i64 @FileInfo.__field_set_file_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileInfo.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @FileInfo.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FileInfo.__field_get_permissions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %permissions = load i64, ptr %f.ptr, align 8
  ret i64 %permissions
}

define i64 @FileInfo.__field_set_permissions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsError.__field_get_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %code = load i64, ptr %f.ptr, align 8
  ret i64 %code
}

define i64 @FsError.__field_set_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FsError.__field_get_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @FsError.__field_set_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @fs_has_bit(i64 %0, i64 %1) !dbg !2 {
entry:
  %mode = alloca i64, align 8
  store i64 %0, ptr %mode, align 8
  %bit_val = alloca i64, align 8
  store i64 %1, ptr %bit_val, align 8
  %bit_val1 = load i64, ptr %bit_val, align 8, !tbaa !8
  %le = icmp sle i64 %bit_val1, 0
  %le.i64 = zext i1 %le to i64
  %cond = trunc i64 %le.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %mode2 = load i64, ptr %mode, align 8, !dbg !13, !tbaa !8
  %bit_val3 = load i64, ptr %bit_val, align 8, !dbg !13, !tbaa !8
  %mul = mul i64 %bit_val3, 2, !dbg !13
  %rem = srem i64 %mode2, %mul, !dbg !13
  %remainder = alloca i64, align 8, !dbg !13
  store i64 %rem, ptr %remainder, align 8, !dbg !13
    #dbg_declare(ptr %remainder, !6, !DIExpression(), !14)
  %bit_val4 = load i64, ptr %bit_val, align 8, !dbg !13, !tbaa !8
  %ge = icmp sge i64 %rem, %bit_val4, !dbg !13
  %ge.i64 = zext i1 %ge to i64, !dbg !13
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !13
  br i1 %cond5, label %then6, label %else7, !dbg !13

then6:                                            ; preds = %merge
  ret i64 1, !dbg !15

else7:                                            ; preds = %merge
  br label %merge8, !dbg !15

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !16
}

define internal i64 @fs_last_byte_pos(i64 %0, i64 %1) !dbg !17 {
entry:
  %s = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %s, align 8, !dbg !16
  %target = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %target, align 8, !dbg !16
  %result = alloca i64, align 8, !dbg !20
  store i64 -1, ptr %result, align 8, !dbg !20, !tbaa !8
    #dbg_declare(ptr %result, !19, !DIExpression(), !21)
  %s1 = load i64, ptr %s, align 8, !dbg !22, !tbaa !8
  %call = call i64 @len(i64 %s1), !dbg !22
  %i = alloca i64, align 8, !dbg !22
  store i64 0, ptr %i, align 8, !dbg !22
  br label %for.cond, !dbg !22

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !22
  %cmp = icmp slt i64 %i2, %call, !dbg !22
  br i1 %cmp, label %for.body, label %for.end, !dbg !22

for.body:                                         ; preds = %for.cond
  %s3 = load i64, ptr %s, align 8, !dbg !22, !tbaa !8
  %i4 = load i64, ptr %i, align 8, !dbg !22, !tbaa !8
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !22
  %target5 = load i64, ptr %target, align 8, !dbg !22, !tbaa !8
  %eq = icmp eq i64 %chr, %target5, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !23
  %i.next = add i64 %i.cur, 1, !dbg !23
  store i64 %i.next, ptr %i, align 8, !dbg !23
  br label %for.cond, !dbg !23

for.end:                                          ; preds = %for.cond
  %result7 = load i64, ptr %result, align 8, !dbg !24, !tbaa !8
  ret i64 %result7, !dbg !24

then:                                             ; preds = %for.body
  %i6 = load i64, ptr %i, align 8, !dbg !23, !tbaa !8
  store i64 %i6, ptr %result, align 8, !dbg !23, !tbaa !8
  br label %merge, !dbg !23

else:                                             ; preds = %for.body
  br label %merge, !dbg !23

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %i6, %then ], [ 0, %else ], !dbg !23
  br label %for.inc, !dbg !23
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @fs_strip_trailing_slashes(i64 %0) !dbg !25 {
entry:
  %path = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %path, align 8, !dbg !24
  %end_pos = alloca i64, align 8, !dbg !28
  %path1 = load i64, ptr %path, align 8, !dbg !28, !tbaa !8
  %call = call i64 @len(i64 %path1), !dbg !28
  store i64 %call, ptr %end_pos, align 8, !dbg !28, !tbaa !8
    #dbg_declare(ptr %end_pos, !27, !DIExpression(), !29)
  br label %while.cond, !dbg !30

while.cond:                                       ; preds = %while.body, %entry
  %end_pos2 = load i64, ptr %end_pos, align 8, !dbg !30, !tbaa !8
  %gt = icmp sgt i64 %end_pos2, 1, !dbg !30
  %gt.i64 = zext i1 %gt to i64, !dbg !30
  %and.l = trunc i64 %gt.i64 to i1, !dbg !30
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !30

while.body:                                       ; preds = %and.merge
  %end_pos5 = load i64, ptr %end_pos, align 8, !dbg !31, !tbaa !8
  %sub6 = sub i64 %end_pos5, 1, !dbg !31
  store i64 %sub6, ptr %end_pos, align 8, !dbg !31, !tbaa !8
  br label %while.cond, !dbg !31

while.end:                                        ; preds = %and.merge
  %end_pos7 = load i64, ptr %end_pos, align 8, !dbg !32, !tbaa !8
  ret i64 %end_pos7, !dbg !32

and.rhs:                                          ; preds = %while.cond
  %path3 = load i64, ptr %path, align 8, !dbg !30, !tbaa !8
  %end_pos4 = load i64, ptr %end_pos, align 8, !dbg !30, !tbaa !8
  %sub = sub i64 %end_pos4, 1, !dbg !30
  %chr = call i64 @byte_at(i64 %path3, i64 %sub), !dbg !30
  %eq = icmp eq i64 %chr, 47, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %and.r = trunc i64 %eq.i64 to i1, !dbg !30
  br label %and.merge, !dbg !30

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i64, %and.rhs ], !dbg !30
  %cond = trunc i64 %and to i1, !dbg !30
  br i1 %cond, label %while.body, label %while.end, !dbg !30
}

define internal i64 @fs_slice_eq(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !33 {
entry:
  %s = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %s, align 8, !dbg !32
  %start = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %start, align 8, !dbg !32
  %end_val = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %end_val, align 8, !dbg !32
  %t = alloca i64, align 8, !dbg !32
  store i64 %3, ptr %t, align 8, !dbg !32
  %end_val1 = load i64, ptr %end_val, align 8, !dbg !36, !tbaa !8
  %start2 = load i64, ptr %start, align 8, !dbg !36, !tbaa !8
  %sub = sub i64 %end_val1, %start2, !dbg !36
  %slen = alloca i64, align 8, !dbg !36
  store i64 %sub, ptr %slen, align 8, !dbg !36
    #dbg_declare(ptr %slen, !35, !DIExpression(), !37)
  %t3 = load i64, ptr %t, align 8, !dbg !36, !tbaa !8
  %call = call i64 @len(i64 %t3), !dbg !36
  %ne = icmp ne i64 %sub, %call, !dbg !36
  %ne.i64 = zext i1 %ne to i64, !dbg !36
  %cond = trunc i64 %ne.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i64 0, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !39
  store i64 0, ptr %i, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !39
  %cmp = icmp slt i64 %i4, %sub, !dbg !39
  br i1 %cmp, label %for.body, label %for.end, !dbg !39

for.body:                                         ; preds = %for.cond
  %s5 = load i64, ptr %s, align 8, !dbg !39, !tbaa !8
  %start6 = load i64, ptr %start, align 8, !dbg !39, !tbaa !8
  %i7 = load i64, ptr %i, align 8, !dbg !39, !tbaa !8
  %add = add i64 %start6, %i7, !dbg !39
  %chr = call i64 @byte_at(i64 %s5, i64 %add), !dbg !39
  %t8 = load i64, ptr %t, align 8, !dbg !39, !tbaa !8
  %i9 = load i64, ptr %i, align 8, !dbg !39, !tbaa !8
  %chr10 = call i64 @byte_at(i64 %t8, i64 %i9), !dbg !39
  %ne11 = icmp ne i64 %chr, %chr10, !dbg !39
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !39
  %cond13 = trunc i64 %ne.i6412 to i1, !dbg !39
  br i1 %cond13, label %then14, label %else15, !dbg !39

for.inc:                                          ; preds = %merge16
  %i.cur = load i64, ptr %i, align 8, !dbg !40
  %i.next = add i64 %i.cur, 1, !dbg !40
  store i64 %i.next, ptr %i, align 8, !dbg !40
  br label %for.cond, !dbg !40

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !41

then14:                                           ; preds = %for.body
  ret i64 0, !dbg !40

else15:                                           ; preds = %for.body
  br label %merge16, !dbg !40

merge16:                                          ; preds = %else15
  br label %for.inc, !dbg !40
}

define i64 @fs_path_join(i64 %0, i64 %1) !dbg !42 {
entry:
  %a = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %a, align 8, !dbg !41
  %b = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %b, align 8, !dbg !41
  %a1 = load i64, ptr %a, align 8, !dbg !41, !tbaa !8
  %call = call i64 @len(i64 %a1), !dbg !41
  %eq = icmp eq i64 %call, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !43, !tbaa !8
  ret i64 %b2, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %b3 = load i64, ptr %b, align 8, !dbg !43, !tbaa !8
  %call4 = call i64 @len(i64 %b3), !dbg !43
  %eq5 = icmp eq i64 %call4, 0, !dbg !43
  %eq.i646 = zext i1 %eq5 to i64, !dbg !43
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !43
  br i1 %cond7, label %then8, label %else9, !dbg !43

then8:                                            ; preds = %merge
  %a11 = load i64, ptr %a, align 8, !dbg !44, !tbaa !8
  ret i64 %a11, !dbg !44

else9:                                            ; preds = %merge
  br label %merge10, !dbg !44

merge10:                                          ; preds = %else9
  %a12 = load i64, ptr %a, align 8, !dbg !44, !tbaa !8
  %a13 = load i64, ptr %a, align 8, !dbg !44, !tbaa !8
  %call14 = call i64 @len(i64 %a13), !dbg !44
  %sub = sub i64 %call14, 1, !dbg !44
  %chr = call i64 @byte_at(i64 %a12, i64 %sub), !dbg !44
  %eq15 = icmp eq i64 %chr, 47, !dbg !44
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !44
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !44
  br i1 %cond17, label %then18, label %else19, !dbg !44

then18:                                           ; preds = %merge10
  %a21 = load i64, ptr %a, align 8, !dbg !45, !tbaa !8
  %b22 = load i64, ptr %b, align 8, !dbg !45, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 %a21, i64 %b22), !dbg !45
  ret i64 %concat, !dbg !45

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !45

merge20:                                          ; preds = %else19
  %a23 = load i64, ptr %a, align 8, !dbg !46, !tbaa !8
  %concat24 = call i64 @__vela_string_concat(i64 %a23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !46
  %b25 = load i64, ptr %b, align 8, !dbg !46, !tbaa !8
  %concat26 = call i64 @__vela_string_concat(i64 %concat24, i64 %b25), !dbg !46
  ret i64 %concat26, !dbg !46
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @fs_path_is_absolute(i64 %0) !dbg !47 {
entry:
  %path = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %path, align 8, !dbg !46
  %path1 = load i64, ptr %path, align 8, !dbg !46, !tbaa !8
  %call = call i64 @len(i64 %path1), !dbg !46
  %eq = icmp eq i64 %call, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret i64 0, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !48, !tbaa !8
  %chr = call i64 @byte_at(i64 %path2, i64 0), !dbg !48
  %eq3 = icmp eq i64 %chr, 47, !dbg !48
  %eq.i644 = zext i1 %eq3 to i64, !dbg !48
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !48
  br i1 %cond5, label %then6, label %else7, !dbg !48

then6:                                            ; preds = %merge
  ret i64 1, !dbg !49

else7:                                            ; preds = %merge
  br label %merge8, !dbg !49

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !50
}

define i64 @fs_path_dirname(i64 %0) !dbg !51 {
entry:
  %path = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %path, align 8, !dbg !50
  %path1 = load i64, ptr %path, align 8, !dbg !50, !tbaa !8
  %call = call i64 @len(i64 %path1), !dbg !50
  %eq = icmp eq i64 %call, 0, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !56, !tbaa !8
  %call3 = call i64 @fs_strip_trailing_slashes(i64 %path2), !dbg !56
  %end_pos = alloca i64, align 8, !dbg !56
  store i64 %call3, ptr %end_pos, align 8, !dbg !56
    #dbg_declare(ptr %end_pos, !53, !DIExpression(), !57)
  %last_slash = alloca i64, align 8, !dbg !58
  store i64 -1, ptr %last_slash, align 8, !dbg !58, !tbaa !8
    #dbg_declare(ptr %last_slash, !54, !DIExpression(), !59)
  %i = alloca i64, align 8, !dbg !60
  store i64 0, ptr %i, align 8, !dbg !60
  br label %for.cond, !dbg !60

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !60
  %cmp = icmp slt i64 %i4, %call3, !dbg !60
  br i1 %cmp, label %for.body, label %for.end, !dbg !60

for.body:                                         ; preds = %for.cond
  %path5 = load i64, ptr %path, align 8, !dbg !60, !tbaa !8
  %i6 = load i64, ptr %i, align 8, !dbg !60, !tbaa !8
  %chr = call i64 @byte_at(i64 %path5, i64 %i6), !dbg !60
  %eq7 = icmp eq i64 %chr, 47, !dbg !60
  %eq.i648 = zext i1 %eq7 to i64, !dbg !60
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !60
  br i1 %cond9, label %then10, label %else11, !dbg !60

for.inc:                                          ; preds = %merge12
  %i.cur = load i64, ptr %i, align 8, !dbg !61
  %i.next = add i64 %i.cur, 1, !dbg !61
  store i64 %i.next, ptr %i, align 8, !dbg !61
  br label %for.cond, !dbg !61

for.end:                                          ; preds = %for.cond
  %last_slash14 = load i64, ptr %last_slash, align 8, !dbg !61, !tbaa !8
  %lt = icmp slt i64 %last_slash14, 0, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond15, label %then16, label %else17, !dbg !61

then10:                                           ; preds = %for.body
  %i13 = load i64, ptr %i, align 8, !dbg !61, !tbaa !8
  store i64 %i13, ptr %last_slash, align 8, !dbg !61, !tbaa !8
  br label %merge12, !dbg !61

else11:                                           ; preds = %for.body
  br label %merge12, !dbg !61

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %i13, %then10 ], [ 0, %else11 ], !dbg !61
  br label %for.inc, !dbg !61

then16:                                           ; preds = %for.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !62

else17:                                           ; preds = %for.end
  br label %merge18, !dbg !62

merge18:                                          ; preds = %else17
  %last_slash19 = load i64, ptr %last_slash, align 8, !dbg !62, !tbaa !8
  %eq20 = icmp eq i64 %last_slash19, 0, !dbg !62
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !62
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !62
  br i1 %cond22, label %then23, label %else24, !dbg !62

then23:                                           ; preds = %merge18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !63

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !63

merge25:                                          ; preds = %else24
  %path26 = load i64, ptr %path, align 8, !dbg !64, !tbaa !8
  %last_slash27 = load i64, ptr %last_slash, align 8, !dbg !64, !tbaa !8
  %call28 = call i64 @slice(i64 %path26, i64 0, i64 %last_slash27), !dbg !64
  ret i64 %call28, !dbg !64
}

declare i64 @slice(i64, i64, i64)

define i64 @fs_path_basename(i64 %0) !dbg !65 {
entry:
  %path = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %path, align 8, !dbg !64
  %path1 = load i64, ptr %path, align 8, !dbg !64, !tbaa !8
  %call = call i64 @len(i64 %path1), !dbg !64
  %eq = icmp eq i64 %call, 0, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !70, !tbaa !8
  %call3 = call i64 @fs_strip_trailing_slashes(i64 %path2), !dbg !70
  %end_pos = alloca i64, align 8, !dbg !70
  store i64 %call3, ptr %end_pos, align 8, !dbg !70
    #dbg_declare(ptr %end_pos, !67, !DIExpression(), !71)
  %eq4 = icmp eq i64 %call3, 1, !dbg !70
  %eq.i645 = zext i1 %eq4 to i64, !dbg !70
  %and.l = trunc i64 %eq.i645 to i1, !dbg !70
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !70

and.rhs:                                          ; preds = %merge
  %path6 = load i64, ptr %path, align 8, !dbg !70, !tbaa !8
  %chr = call i64 @byte_at(i64 %path6, i64 0), !dbg !70
  %eq7 = icmp eq i64 %chr, 47, !dbg !70
  %eq.i648 = zext i1 %eq7 to i64, !dbg !70
  %and.r = trunc i64 %eq.i648 to i1, !dbg !70
  br label %and.merge, !dbg !70

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i648, %and.rhs ], !dbg !70
  %cond9 = trunc i64 %and to i1, !dbg !70
  br i1 %cond9, label %then10, label %else11, !dbg !70

then10:                                           ; preds = %and.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !72

else11:                                           ; preds = %and.merge
  br label %merge12, !dbg !72

merge12:                                          ; preds = %else11
  %last_slash = alloca i64, align 8, !dbg !73
  store i64 -1, ptr %last_slash, align 8, !dbg !73, !tbaa !8
    #dbg_declare(ptr %last_slash, !68, !DIExpression(), !74)
  %i = alloca i64, align 8, !dbg !75
  store i64 0, ptr %i, align 8, !dbg !75
  br label %for.cond, !dbg !75

for.cond:                                         ; preds = %for.inc, %merge12
  %i13 = load i64, ptr %i, align 8, !dbg !75
  %cmp = icmp slt i64 %i13, %call3, !dbg !75
  br i1 %cmp, label %for.body, label %for.end, !dbg !75

for.body:                                         ; preds = %for.cond
  %path14 = load i64, ptr %path, align 8, !dbg !75, !tbaa !8
  %i15 = load i64, ptr %i, align 8, !dbg !75, !tbaa !8
  %chr16 = call i64 @byte_at(i64 %path14, i64 %i15), !dbg !75
  %eq17 = icmp eq i64 %chr16, 47, !dbg !75
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !75
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !75
  br i1 %cond19, label %then20, label %else21, !dbg !75

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %i, align 8, !dbg !76
  %i.next = add i64 %i.cur, 1, !dbg !76
  store i64 %i.next, ptr %i, align 8, !dbg !76
  br label %for.cond, !dbg !76

for.end:                                          ; preds = %for.cond
  %last_slash24 = load i64, ptr %last_slash, align 8, !dbg !76, !tbaa !8
  %lt = icmp slt i64 %last_slash24, 0, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond25, label %then26, label %else27, !dbg !76

then20:                                           ; preds = %for.body
  %i23 = load i64, ptr %i, align 8, !dbg !76, !tbaa !8
  store i64 %i23, ptr %last_slash, align 8, !dbg !76, !tbaa !8
  br label %merge22, !dbg !76

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !76

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %i23, %then20 ], [ 0, %else21 ], !dbg !76
  br label %for.inc, !dbg !76

then26:                                           ; preds = %for.end
  %path29 = load i64, ptr %path, align 8, !dbg !77, !tbaa !8
  %call30 = call i64 @slice(i64 %path29, i64 0, i64 %call3), !dbg !77
  ret i64 %call30, !dbg !77

else27:                                           ; preds = %for.end
  br label %merge28, !dbg !77

merge28:                                          ; preds = %else27
  %path31 = load i64, ptr %path, align 8, !dbg !78, !tbaa !8
  %last_slash32 = load i64, ptr %last_slash, align 8, !dbg !78, !tbaa !8
  %add = add i64 %last_slash32, 1, !dbg !78
  %call33 = call i64 @slice(i64 %path31, i64 %add, i64 %call3), !dbg !78
  ret i64 %call33, !dbg !78
}

define i64 @fs_path_extension(i64 %0) !dbg !79 {
entry:
  %path = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %path, align 8, !dbg !78
  %path1 = load i64, ptr %path, align 8, !dbg !83, !tbaa !8
  %call = call i64 @fs_path_basename(i64 %path1), !dbg !83
  %base = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %base, align 8, !dbg !83
    #dbg_declare(ptr %base, !81, !DIExpression(), !84)
  %call2 = call i64 @len(i64 %call), !dbg !83
  %eq = icmp eq i64 %call2, 0, !dbg !83
  %eq.i64 = zext i1 %eq to i64, !dbg !83
  %cond = trunc i64 %eq.i64 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %last_dot = alloca i64, align 8, !dbg !86
  store i64 -1, ptr %last_dot, align 8, !dbg !86, !tbaa !8
    #dbg_declare(ptr %last_dot, !82, !DIExpression(), !87)
  %call3 = call i64 @len(i64 %call), !dbg !88
  %i = alloca i64, align 8, !dbg !88
  store i64 0, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !88
  %cmp = icmp slt i64 %i4, %call3, !dbg !88
  br i1 %cmp, label %for.body, label %for.end, !dbg !88

for.body:                                         ; preds = %for.cond
  %i5 = load i64, ptr %i, align 8, !dbg !88, !tbaa !8
  %chr = call i64 @byte_at(i64 %call, i64 %i5), !dbg !88
  %eq6 = icmp eq i64 %chr, 46, !dbg !88
  %eq.i647 = zext i1 %eq6 to i64, !dbg !88
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !88
  br i1 %cond8, label %then9, label %else10, !dbg !88

for.inc:                                          ; preds = %merge11
  %i.cur = load i64, ptr %i, align 8, !dbg !89
  %i.next = add i64 %i.cur, 1, !dbg !89
  store i64 %i.next, ptr %i, align 8, !dbg !89
  br label %for.cond, !dbg !89

for.end:                                          ; preds = %for.cond
  %last_dot13 = load i64, ptr %last_dot, align 8, !dbg !89, !tbaa !8
  %le = icmp sle i64 %last_dot13, 0, !dbg !89
  %le.i64 = zext i1 %le to i64, !dbg !89
  %cond14 = trunc i64 %le.i64 to i1, !dbg !89
  br i1 %cond14, label %then15, label %else16, !dbg !89

then9:                                            ; preds = %for.body
  %i12 = load i64, ptr %i, align 8, !dbg !89, !tbaa !8
  store i64 %i12, ptr %last_dot, align 8, !dbg !89, !tbaa !8
  br label %merge11, !dbg !89

else10:                                           ; preds = %for.body
  br label %merge11, !dbg !89

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %i12, %then9 ], [ 0, %else10 ], !dbg !89
  br label %for.inc, !dbg !89

then15:                                           ; preds = %for.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !90

else16:                                           ; preds = %for.end
  br label %merge17, !dbg !90

merge17:                                          ; preds = %else16
  %last_dot18 = load i64, ptr %last_dot, align 8, !dbg !91, !tbaa !8
  %call19 = call i64 @len(i64 %call), !dbg !91
  %call20 = call i64 @slice(i64 %call, i64 %last_dot18, i64 %call19), !dbg !91
  ret i64 %call20, !dbg !91
}

define i64 @fs_path_stem(i64 %0) !dbg !92 {
entry:
  %path = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %path, align 8, !dbg !91
  %path1 = load i64, ptr %path, align 8, !dbg !96, !tbaa !8
  %call = call i64 @fs_path_basename(i64 %path1), !dbg !96
  %base = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %base, align 8, !dbg !96
    #dbg_declare(ptr %base, !94, !DIExpression(), !97)
  %call2 = call i64 @len(i64 %call), !dbg !96
  %eq = icmp eq i64 %call2, 0, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %last_dot = alloca i64, align 8, !dbg !99
  store i64 -1, ptr %last_dot, align 8, !dbg !99, !tbaa !8
    #dbg_declare(ptr %last_dot, !95, !DIExpression(), !100)
  %call3 = call i64 @len(i64 %call), !dbg !101
  %i = alloca i64, align 8, !dbg !101
  store i64 0, ptr %i, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !101
  %cmp = icmp slt i64 %i4, %call3, !dbg !101
  br i1 %cmp, label %for.body, label %for.end, !dbg !101

for.body:                                         ; preds = %for.cond
  %i5 = load i64, ptr %i, align 8, !dbg !101, !tbaa !8
  %chr = call i64 @byte_at(i64 %call, i64 %i5), !dbg !101
  %eq6 = icmp eq i64 %chr, 46, !dbg !101
  %eq.i647 = zext i1 %eq6 to i64, !dbg !101
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !101
  br i1 %cond8, label %then9, label %else10, !dbg !101

for.inc:                                          ; preds = %merge11
  %i.cur = load i64, ptr %i, align 8, !dbg !102
  %i.next = add i64 %i.cur, 1, !dbg !102
  store i64 %i.next, ptr %i, align 8, !dbg !102
  br label %for.cond, !dbg !102

for.end:                                          ; preds = %for.cond
  %last_dot13 = load i64, ptr %last_dot, align 8, !dbg !102, !tbaa !8
  %le = icmp sle i64 %last_dot13, 0, !dbg !102
  %le.i64 = zext i1 %le to i64, !dbg !102
  %cond14 = trunc i64 %le.i64 to i1, !dbg !102
  br i1 %cond14, label %then15, label %else16, !dbg !102

then9:                                            ; preds = %for.body
  %i12 = load i64, ptr %i, align 8, !dbg !102, !tbaa !8
  store i64 %i12, ptr %last_dot, align 8, !dbg !102, !tbaa !8
  br label %merge11, !dbg !102

else10:                                           ; preds = %for.body
  br label %merge11, !dbg !102

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %i12, %then9 ], [ 0, %else10 ], !dbg !102
  br label %for.inc, !dbg !102

then15:                                           ; preds = %for.end
  ret i64 %call, !dbg !103

else16:                                           ; preds = %for.end
  br label %merge17, !dbg !103

merge17:                                          ; preds = %else16
  %last_dot18 = load i64, ptr %last_dot, align 8, !dbg !104, !tbaa !8
  %call19 = call i64 @slice(i64 %call, i64 0, i64 %last_dot18), !dbg !104
  ret i64 %call19, !dbg !104
}

define i64 @fs_path_normalize(i64 %0) !dbg !105 {
entry:
  %path = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %path, align 8, !dbg !104
  %path1 = load i64, ptr %path, align 8, !dbg !104, !tbaa !8
  %call = call i64 @len(i64 %path1), !dbg !104
  %eq = icmp eq i64 %call, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !112
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !112, !tbaa !8
    #dbg_declare(ptr %result, !107, !DIExpression(), !113)
  %prev_slash = alloca i64, align 8, !dbg !114
  store i64 0, ptr %prev_slash, align 8, !dbg !114, !tbaa !8
    #dbg_declare(ptr %prev_slash, !108, !DIExpression(), !115)
  %path2 = load i64, ptr %path, align 8, !dbg !116, !tbaa !8
  %call3 = call i64 @len(i64 %path2), !dbg !116
  %i = alloca i64, align 8, !dbg !116
  store i64 0, ptr %i, align 8, !dbg !116
  br label %for.cond, !dbg !116

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !116
  %cmp = icmp slt i64 %i4, %call3, !dbg !116
  br i1 %cmp, label %for.body, label %for.end, !dbg !116

for.body:                                         ; preds = %for.cond
  %path5 = load i64, ptr %path, align 8, !dbg !117, !tbaa !8
  %i6 = load i64, ptr %i, align 8, !dbg !117, !tbaa !8
  %chr = call i64 @byte_at(i64 %path5, i64 %i6), !dbg !117
  %b = alloca i64, align 8, !dbg !117
  store i64 %chr, ptr %b, align 8, !dbg !117
    #dbg_declare(ptr %b, !109, !DIExpression(), !118)
  %eq7 = icmp eq i64 %chr, 47, !dbg !117
  %eq.i648 = zext i1 %eq7 to i64, !dbg !117
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !117
  br i1 %cond9, label %then10, label %else11, !dbg !117

for.inc:                                          ; preds = %merge12
  %i.cur = load i64, ptr %i, align 8, !dbg !119
  %i.next = add i64 %i.cur, 1, !dbg !119
  store i64 %i.next, ptr %i, align 8, !dbg !119
  br label %for.cond, !dbg !119

for.end:                                          ; preds = %for.cond
  %result26 = load i64, ptr %result, align 8, !dbg !119, !tbaa !8
  %call27 = call i64 @len(i64 %result26), !dbg !119
  %gt = icmp sgt i64 %call27, 1, !dbg !119
  %gt.i64 = zext i1 %gt to i64, !dbg !119
  %and.l = trunc i64 %gt.i64 to i1, !dbg !119
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !119

then10:                                           ; preds = %for.body
  %prev_slash13 = load i64, ptr %prev_slash, align 8, !dbg !117, !tbaa !8
  %not.cmp = icmp eq i64 %prev_slash13, 0, !dbg !117
  %not = zext i1 %not.cmp to i64, !dbg !117
  %cond14 = trunc i64 %not to i1, !dbg !117
  br i1 %cond14, label %then15, label %else16, !dbg !117

else11:                                           ; preds = %for.body
  %path19 = load i64, ptr %path, align 8, !dbg !120, !tbaa !8
  %i20 = load i64, ptr %i, align 8, !dbg !120, !tbaa !8
  %i21 = load i64, ptr %i, align 8, !dbg !120, !tbaa !8
  %add = add i64 %i21, 1, !dbg !120
  %call22 = call i64 @slice(i64 %path19, i64 %i20, i64 %add), !dbg !120
  %ch = alloca i64, align 8, !dbg !120
  store i64 %call22, ptr %ch, align 8, !dbg !120
    #dbg_declare(ptr %ch, !110, !DIExpression(), !121)
  %result23 = load i64, ptr %result, align 8, !dbg !122, !tbaa !8
  %concat24 = call i64 @__vela_string_concat(i64 %result23, i64 %call22), !dbg !122
  store i64 %concat24, ptr %result, align 8, !dbg !122, !tbaa !8
  store i64 0, ptr %prev_slash, align 8, !dbg !119, !tbaa !8
  br label %merge12, !dbg !119

merge12:                                          ; preds = %else11, %merge17
  %ifval25 = phi i64 [ 1, %merge17 ], [ 0, %else11 ], !dbg !119
  br label %for.inc, !dbg !119

then15:                                           ; preds = %then10
  %result18 = load i64, ptr %result, align 8, !dbg !123, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 %result18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !123
  store i64 %concat, ptr %result, align 8, !dbg !123, !tbaa !8
  br label %merge17, !dbg !123

else16:                                           ; preds = %then10
  br label %merge17, !dbg !123

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %concat, %then15 ], [ 0, %else16 ], !dbg !123
  store i64 1, ptr %prev_slash, align 8, !dbg !124, !tbaa !8
  br label %merge12, !dbg !124

and.rhs:                                          ; preds = %for.end
  %result28 = load i64, ptr %result, align 8, !dbg !119, !tbaa !8
  %result29 = load i64, ptr %result, align 8, !dbg !119, !tbaa !8
  %call30 = call i64 @len(i64 %result29), !dbg !119
  %sub = sub i64 %call30, 1, !dbg !119
  %chr31 = call i64 @byte_at(i64 %result28, i64 %sub), !dbg !119
  %eq32 = icmp eq i64 %chr31, 47, !dbg !119
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !119
  %and.r = trunc i64 %eq.i6433 to i1, !dbg !119
  br label %and.merge, !dbg !119

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %eq.i6433, %and.rhs ], !dbg !119
  %cond34 = trunc i64 %and to i1, !dbg !119
  br i1 %cond34, label %then35, label %else36, !dbg !119

then35:                                           ; preds = %and.merge
  %result38 = load i64, ptr %result, align 8, !dbg !125, !tbaa !8
  %result39 = load i64, ptr %result, align 8, !dbg !125, !tbaa !8
  %call40 = call i64 @len(i64 %result39), !dbg !125
  %sub41 = sub i64 %call40, 1, !dbg !125
  %call42 = call i64 @slice(i64 %result38, i64 0, i64 %sub41), !dbg !125
  store i64 %call42, ptr %result, align 8, !dbg !125, !tbaa !8
  br label %merge37, !dbg !125

else36:                                           ; preds = %and.merge
  br label %merge37, !dbg !125

merge37:                                          ; preds = %else36, %then35
  %ifval43 = phi i64 [ %call42, %then35 ], [ 0, %else36 ], !dbg !125
  %result44 = load i64, ptr %result, align 8, !dbg !126, !tbaa !8
  ret i64 %result44, !dbg !126
}

define i64 @fs_is_hidden(i64 %0) !dbg !127 {
entry:
  %name = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %name, align 8, !dbg !126
  %name1 = load i64, ptr %name, align 8, !dbg !126, !tbaa !8
  %call = call i64 @len(i64 %name1), !dbg !126
  %eq = icmp eq i64 %call, 0, !dbg !126
  %eq.i64 = zext i1 %eq to i64, !dbg !126
  %cond = trunc i64 %eq.i64 to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %entry
  ret i64 0, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !128, !tbaa !8
  %chr = call i64 @byte_at(i64 %name2, i64 0), !dbg !128
  %eq3 = icmp eq i64 %chr, 46, !dbg !128
  %eq.i644 = zext i1 %eq3 to i64, !dbg !128
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !128
  br i1 %cond5, label %then6, label %else7, !dbg !128

then6:                                            ; preds = %merge
  ret i64 1, !dbg !129

else7:                                            ; preds = %merge
  br label %merge8, !dbg !129

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !130
}

define i64 @fs_path_has_component(i64 %0, i64 %1) !dbg !131 {
entry:
  %path = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %path, align 8, !dbg !130
  %comp = alloca i64, align 8, !dbg !130
  store i64 %1, ptr %comp, align 8, !dbg !130
  %path1 = load i64, ptr %path, align 8, !dbg !130, !tbaa !8
  %call = call i64 @len(i64 %path1), !dbg !130
  %eq = icmp eq i64 %call, 0, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %or.l = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !130

or.rhs:                                           ; preds = %entry
  %comp2 = load i64, ptr %comp, align 8, !dbg !130, !tbaa !8
  %call3 = call i64 @len(i64 %comp2), !dbg !130
  %eq4 = icmp eq i64 %call3, 0, !dbg !130
  %eq.i645 = zext i1 %eq4 to i64, !dbg !130
  br label %or.merge, !dbg !130

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i645, %or.rhs ], !dbg !130
  %cond = trunc i64 %or to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !136

else:                                             ; preds = %or.merge
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !137
  store i64 0, ptr %start, align 8, !dbg !137, !tbaa !8
    #dbg_declare(ptr %start, !133, !DIExpression(), !138)
  %i = alloca i64, align 8, !dbg !139
  store i64 0, ptr %i, align 8, !dbg !139, !tbaa !8
    #dbg_declare(ptr %i, !134, !DIExpression(), !140)
  br label %while.cond, !dbg !141

while.cond:                                       ; preds = %merge32, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !141, !tbaa !8
  %path7 = load i64, ptr %path, align 8, !dbg !141, !tbaa !8
  %call8 = call i64 @len(i64 %path7), !dbg !141
  %le = icmp sle i64 %i6, %call8, !dbg !141
  %le.i64 = zext i1 %le to i64, !dbg !141
  %cond9 = trunc i64 %le.i64 to i1, !dbg !141
  br i1 %cond9, label %while.body, label %while.end, !dbg !141

while.body:                                       ; preds = %while.cond
  %is_sep = alloca i64, align 8, !dbg !142
  store i64 0, ptr %is_sep, align 8, !dbg !142, !tbaa !8
    #dbg_declare(ptr %is_sep, !135, !DIExpression(), !143)
  %i10 = load i64, ptr %i, align 8, !dbg !142, !tbaa !8
  %path11 = load i64, ptr %path, align 8, !dbg !142, !tbaa !8
  %call12 = call i64 @len(i64 %path11), !dbg !142
  %eq13 = icmp eq i64 %i10, %call12, !dbg !142
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !142
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !142
  br i1 %cond15, label %then16, label %else17, !dbg !142

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !144

then16:                                           ; preds = %while.body
  store i64 1, ptr %is_sep, align 8, !dbg !145, !tbaa !8
  br label %merge18, !dbg !145

else17:                                           ; preds = %while.body
  %path19 = load i64, ptr %path, align 8, !dbg !145, !tbaa !8
  %i20 = load i64, ptr %i, align 8, !dbg !145, !tbaa !8
  %chr = call i64 @byte_at(i64 %path19, i64 %i20), !dbg !145
  %eq21 = icmp eq i64 %chr, 47, !dbg !145
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !145
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !145
  br i1 %cond23, label %then24, label %else25, !dbg !145

merge18:                                          ; preds = %merge26, %then16
  %ifval27 = phi i64 [ 1, %then16 ], [ %ifval, %merge26 ], !dbg !146
  %is_sep28 = load i64, ptr %is_sep, align 8, !dbg !146, !tbaa !8
  %cond29 = trunc i64 %is_sep28 to i1, !dbg !146
  br i1 %cond29, label %then30, label %else31, !dbg !146

then24:                                           ; preds = %else17
  store i64 1, ptr %is_sep, align 8, !dbg !146, !tbaa !8
  br label %merge26, !dbg !146

else25:                                           ; preds = %else17
  br label %merge26, !dbg !146

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ 1, %then24 ], [ 0, %else25 ], !dbg !146
  br label %merge18, !dbg !146

then30:                                           ; preds = %merge18
  %i33 = load i64, ptr %i, align 8, !dbg !146, !tbaa !8
  %start34 = load i64, ptr %start, align 8, !dbg !146, !tbaa !8
  %gt = icmp sgt i64 %i33, %start34, !dbg !146
  %gt.i64 = zext i1 %gt to i64, !dbg !146
  %cond35 = trunc i64 %gt.i64 to i1, !dbg !146
  br i1 %cond35, label %then36, label %else37, !dbg !146

else31:                                           ; preds = %merge18
  br label %merge32, !dbg !147

merge32:                                          ; preds = %else31, %merge38
  %ifval50 = phi i64 [ %add, %merge38 ], [ 0, %else31 ], !dbg !147
  %i51 = load i64, ptr %i, align 8, !dbg !148, !tbaa !8
  %add52 = add i64 %i51, 1, !dbg !148
  store i64 %add52, ptr %i, align 8, !dbg !148, !tbaa !8
  br label %while.cond, !dbg !148

then36:                                           ; preds = %then30
  %path39 = load i64, ptr %path, align 8, !dbg !146, !tbaa !8
  %start40 = load i64, ptr %start, align 8, !dbg !146, !tbaa !8
  %i41 = load i64, ptr %i, align 8, !dbg !146, !tbaa !8
  %comp42 = load i64, ptr %comp, align 8, !dbg !146, !tbaa !8
  %call43 = call i64 @fs_slice_eq(i64 %path39, i64 %start40, i64 %i41, i64 %comp42), !dbg !146
  %cond44 = trunc i64 %call43 to i1, !dbg !146
  br i1 %cond44, label %then45, label %else46, !dbg !146

else37:                                           ; preds = %then30
  br label %merge38, !dbg !149

merge38:                                          ; preds = %else37, %merge47
  %ifval48 = phi i64 [ 0, %merge47 ], [ 0, %else37 ], !dbg !149
  %i49 = load i64, ptr %i, align 8, !dbg !147, !tbaa !8
  %add = add i64 %i49, 1, !dbg !147
  store i64 %add, ptr %start, align 8, !dbg !147, !tbaa !8
  br label %merge32, !dbg !147

then45:                                           ; preds = %then36
  ret i64 1, !dbg !149

else46:                                           ; preds = %then36
  br label %merge47, !dbg !149

merge47:                                          ; preds = %else46
  br label %merge38, !dbg !149
}

define i64 @fs_path_info(i64 %0) !dbg !150 {
entry:
  %path = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %path, align 8, !dbg !144
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !151
  %path1 = load i64, ptr %path, align 8, !dbg !151, !tbaa !8
  %call = call i64 @fs_path_dirname(i64 %path1), !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !151
  store i64 %call, ptr %field, align 8, !dbg !151
  %path2 = load i64, ptr %path, align 8, !dbg !151, !tbaa !8
  %call3 = call i64 @fs_path_basename(i64 %path2), !dbg !151
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !151
  store i64 %call3, ptr %field4, align 8, !dbg !151
  %path5 = load i64, ptr %path, align 8, !dbg !151, !tbaa !8
  %call6 = call i64 @fs_path_extension(i64 %path5), !dbg !151
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !151
  store i64 %call6, ptr %field7, align 8, !dbg !151
  %path8 = load i64, ptr %path, align 8, !dbg !151, !tbaa !8
  %call9 = call i64 @fs_path_stem(i64 %path8), !dbg !151
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !151
  store i64 %call9, ptr %field10, align 8, !dbg !151
  %path11 = load i64, ptr %path, align 8, !dbg !151, !tbaa !8
  %call12 = call i64 @fs_path_is_absolute(i64 %path11), !dbg !151
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !151
  store i64 %call12, ptr %field13, align 8, !dbg !151
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !151
  ret i64 %struct.i64, !dbg !151
}

declare noalias ptr @malloc(i32)

define i64 @fs_permission_check(i64 %0, i64 %1) !dbg !152 {
entry:
  %mode = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %mode, align 8, !dbg !151
  %mask = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %mask, align 8, !dbg !151
  %check_val = alloca i64, align 8, !dbg !155
  store i64 256, ptr %check_val, align 8, !dbg !155, !tbaa !8
    #dbg_declare(ptr %check_val, !154, !DIExpression(), !156)
  br label %while.cond, !dbg !157

while.cond:                                       ; preds = %merge, %entry
  %check_val1 = load i64, ptr %check_val, align 8, !dbg !157, !tbaa !8
  %ge = icmp sge i64 %check_val1, 1, !dbg !157
  %ge.i64 = zext i1 %ge to i64, !dbg !157
  %cond = trunc i64 %ge.i64 to i1, !dbg !157
  br i1 %cond, label %while.body, label %while.end, !dbg !157

while.body:                                       ; preds = %while.cond
  %mask2 = load i64, ptr %mask, align 8, !dbg !157, !tbaa !8
  %check_val3 = load i64, ptr %check_val, align 8, !dbg !157, !tbaa !8
  %call = call i64 @fs_has_bit(i64 %mask2, i64 %check_val3), !dbg !157
  %cond4 = trunc i64 %call to i1, !dbg !157
  br i1 %cond4, label %then, label %else, !dbg !157

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !158

then:                                             ; preds = %while.body
  %mode5 = load i64, ptr %mode, align 8, !dbg !157, !tbaa !8
  %check_val6 = load i64, ptr %check_val, align 8, !dbg !157, !tbaa !8
  %call7 = call i64 @fs_has_bit(i64 %mode5, i64 %check_val6), !dbg !157
  %not.cmp = icmp eq i64 %call7, 0, !dbg !157
  %not = zext i1 %not.cmp to i64, !dbg !157
  %cond8 = trunc i64 %not to i1, !dbg !157
  br i1 %cond8, label %then9, label %else10, !dbg !157

else:                                             ; preds = %while.body
  br label %merge, !dbg !159

merge:                                            ; preds = %else, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else ], !dbg !159
  %check_val12 = load i64, ptr %check_val, align 8, !dbg !160, !tbaa !8
  %div = sdiv i64 %check_val12, 2, !dbg !160
  store i64 %div, ptr %check_val, align 8, !dbg !160, !tbaa !8
  br label %while.cond, !dbg !160

then9:                                            ; preds = %then
  ret i64 0, !dbg !159

else10:                                           ; preds = %then
  br label %merge11, !dbg !159

merge11:                                          ; preds = %else10
  br label %merge, !dbg !159
}

define i64 @fs_permission_string(i64 %0) !dbg !161 {
entry:
  %mode = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %mode, align 8, !dbg !158
  %result = alloca i64, align 8, !dbg !164
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !164, !tbaa !8
    #dbg_declare(ptr %result, !163, !DIExpression(), !165)
  %mode1 = load i64, ptr %mode, align 8, !dbg !164, !tbaa !8
  %call = call i64 @fs_has_bit(i64 %mode1, i64 256), !dbg !164
  %cond = trunc i64 %call to i1, !dbg !164
  br i1 %cond, label %then, label %else, !dbg !164

then:                                             ; preds = %entry
  %result2 = load i64, ptr %result, align 8, !dbg !166, !tbaa !8
  %concat = call i64 @__vela_string_concat(i64 %result2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !166
  store i64 %concat, ptr %result, align 8, !dbg !166, !tbaa !8
  br label %merge, !dbg !166

else:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !167, !tbaa !8
  %concat4 = call i64 @__vela_string_concat(i64 %result3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !167
  store i64 %concat4, ptr %result, align 8, !dbg !167, !tbaa !8
  br label %merge, !dbg !167

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ %concat4, %else ], !dbg !167
  %mode5 = load i64, ptr %mode, align 8, !dbg !167, !tbaa !8
  %call6 = call i64 @fs_has_bit(i64 %mode5, i64 128), !dbg !167
  %cond7 = trunc i64 %call6 to i1, !dbg !167
  br i1 %cond7, label %then8, label %else9, !dbg !167

then8:                                            ; preds = %merge
  %result11 = load i64, ptr %result, align 8, !dbg !168, !tbaa !8
  %concat12 = call i64 @__vela_string_concat(i64 %result11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !168
  store i64 %concat12, ptr %result, align 8, !dbg !168, !tbaa !8
  br label %merge10, !dbg !168

else9:                                            ; preds = %merge
  %result13 = load i64, ptr %result, align 8, !dbg !169, !tbaa !8
  %concat14 = call i64 @__vela_string_concat(i64 %result13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !169
  store i64 %concat14, ptr %result, align 8, !dbg !169, !tbaa !8
  br label %merge10, !dbg !169

merge10:                                          ; preds = %else9, %then8
  %ifval15 = phi i64 [ %concat12, %then8 ], [ %concat14, %else9 ], !dbg !169
  %mode16 = load i64, ptr %mode, align 8, !dbg !169, !tbaa !8
  %call17 = call i64 @fs_has_bit(i64 %mode16, i64 64), !dbg !169
  %cond18 = trunc i64 %call17 to i1, !dbg !169
  br i1 %cond18, label %then19, label %else20, !dbg !169

then19:                                           ; preds = %merge10
  %result22 = load i64, ptr %result, align 8, !dbg !170, !tbaa !8
  %concat23 = call i64 @__vela_string_concat(i64 %result22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !170
  store i64 %concat23, ptr %result, align 8, !dbg !170, !tbaa !8
  br label %merge21, !dbg !170

else20:                                           ; preds = %merge10
  %result24 = load i64, ptr %result, align 8, !dbg !171, !tbaa !8
  %concat25 = call i64 @__vela_string_concat(i64 %result24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !171
  store i64 %concat25, ptr %result, align 8, !dbg !171, !tbaa !8
  br label %merge21, !dbg !171

merge21:                                          ; preds = %else20, %then19
  %ifval26 = phi i64 [ %concat23, %then19 ], [ %concat25, %else20 ], !dbg !171
  %mode27 = load i64, ptr %mode, align 8, !dbg !171, !tbaa !8
  %call28 = call i64 @fs_has_bit(i64 %mode27, i64 32), !dbg !171
  %cond29 = trunc i64 %call28 to i1, !dbg !171
  br i1 %cond29, label %then30, label %else31, !dbg !171

then30:                                           ; preds = %merge21
  %result33 = load i64, ptr %result, align 8, !dbg !172, !tbaa !8
  %concat34 = call i64 @__vela_string_concat(i64 %result33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !172
  store i64 %concat34, ptr %result, align 8, !dbg !172, !tbaa !8
  br label %merge32, !dbg !172

else31:                                           ; preds = %merge21
  %result35 = load i64, ptr %result, align 8, !dbg !173, !tbaa !8
  %concat36 = call i64 @__vela_string_concat(i64 %result35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !173
  store i64 %concat36, ptr %result, align 8, !dbg !173, !tbaa !8
  br label %merge32, !dbg !173

merge32:                                          ; preds = %else31, %then30
  %ifval37 = phi i64 [ %concat34, %then30 ], [ %concat36, %else31 ], !dbg !173
  %mode38 = load i64, ptr %mode, align 8, !dbg !173, !tbaa !8
  %call39 = call i64 @fs_has_bit(i64 %mode38, i64 16), !dbg !173
  %cond40 = trunc i64 %call39 to i1, !dbg !173
  br i1 %cond40, label %then41, label %else42, !dbg !173

then41:                                           ; preds = %merge32
  %result44 = load i64, ptr %result, align 8, !dbg !174, !tbaa !8
  %concat45 = call i64 @__vela_string_concat(i64 %result44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !174
  store i64 %concat45, ptr %result, align 8, !dbg !174, !tbaa !8
  br label %merge43, !dbg !174

else42:                                           ; preds = %merge32
  %result46 = load i64, ptr %result, align 8, !dbg !175, !tbaa !8
  %concat47 = call i64 @__vela_string_concat(i64 %result46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !175
  store i64 %concat47, ptr %result, align 8, !dbg !175, !tbaa !8
  br label %merge43, !dbg !175

merge43:                                          ; preds = %else42, %then41
  %ifval48 = phi i64 [ %concat45, %then41 ], [ %concat47, %else42 ], !dbg !175
  %mode49 = load i64, ptr %mode, align 8, !dbg !175, !tbaa !8
  %call50 = call i64 @fs_has_bit(i64 %mode49, i64 8), !dbg !175
  %cond51 = trunc i64 %call50 to i1, !dbg !175
  br i1 %cond51, label %then52, label %else53, !dbg !175

then52:                                           ; preds = %merge43
  %result55 = load i64, ptr %result, align 8, !dbg !176, !tbaa !8
  %concat56 = call i64 @__vela_string_concat(i64 %result55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !176
  store i64 %concat56, ptr %result, align 8, !dbg !176, !tbaa !8
  br label %merge54, !dbg !176

else53:                                           ; preds = %merge43
  %result57 = load i64, ptr %result, align 8, !dbg !177, !tbaa !8
  %concat58 = call i64 @__vela_string_concat(i64 %result57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !177
  store i64 %concat58, ptr %result, align 8, !dbg !177, !tbaa !8
  br label %merge54, !dbg !177

merge54:                                          ; preds = %else53, %then52
  %ifval59 = phi i64 [ %concat56, %then52 ], [ %concat58, %else53 ], !dbg !177
  %mode60 = load i64, ptr %mode, align 8, !dbg !177, !tbaa !8
  %call61 = call i64 @fs_has_bit(i64 %mode60, i64 4), !dbg !177
  %cond62 = trunc i64 %call61 to i1, !dbg !177
  br i1 %cond62, label %then63, label %else64, !dbg !177

then63:                                           ; preds = %merge54
  %result66 = load i64, ptr %result, align 8, !dbg !178, !tbaa !8
  %concat67 = call i64 @__vela_string_concat(i64 %result66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !178
  store i64 %concat67, ptr %result, align 8, !dbg !178, !tbaa !8
  br label %merge65, !dbg !178

else64:                                           ; preds = %merge54
  %result68 = load i64, ptr %result, align 8, !dbg !179, !tbaa !8
  %concat69 = call i64 @__vela_string_concat(i64 %result68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !179
  store i64 %concat69, ptr %result, align 8, !dbg !179, !tbaa !8
  br label %merge65, !dbg !179

merge65:                                          ; preds = %else64, %then63
  %ifval70 = phi i64 [ %concat67, %then63 ], [ %concat69, %else64 ], !dbg !179
  %mode71 = load i64, ptr %mode, align 8, !dbg !179, !tbaa !8
  %call72 = call i64 @fs_has_bit(i64 %mode71, i64 2), !dbg !179
  %cond73 = trunc i64 %call72 to i1, !dbg !179
  br i1 %cond73, label %then74, label %else75, !dbg !179

then74:                                           ; preds = %merge65
  %result77 = load i64, ptr %result, align 8, !dbg !180, !tbaa !8
  %concat78 = call i64 @__vela_string_concat(i64 %result77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !180
  store i64 %concat78, ptr %result, align 8, !dbg !180, !tbaa !8
  br label %merge76, !dbg !180

else75:                                           ; preds = %merge65
  %result79 = load i64, ptr %result, align 8, !dbg !181, !tbaa !8
  %concat80 = call i64 @__vela_string_concat(i64 %result79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !181
  store i64 %concat80, ptr %result, align 8, !dbg !181, !tbaa !8
  br label %merge76, !dbg !181

merge76:                                          ; preds = %else75, %then74
  %ifval81 = phi i64 [ %concat78, %then74 ], [ %concat80, %else75 ], !dbg !181
  %mode82 = load i64, ptr %mode, align 8, !dbg !181, !tbaa !8
  %call83 = call i64 @fs_has_bit(i64 %mode82, i64 1), !dbg !181
  %cond84 = trunc i64 %call83 to i1, !dbg !181
  br i1 %cond84, label %then85, label %else86, !dbg !181

then85:                                           ; preds = %merge76
  %result88 = load i64, ptr %result, align 8, !dbg !182, !tbaa !8
  %concat89 = call i64 @__vela_string_concat(i64 %result88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !182
  store i64 %concat89, ptr %result, align 8, !dbg !182, !tbaa !8
  br label %merge87, !dbg !182

else86:                                           ; preds = %merge76
  %result90 = load i64, ptr %result, align 8, !dbg !183, !tbaa !8
  %concat91 = call i64 @__vela_string_concat(i64 %result90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !183
  store i64 %concat91, ptr %result, align 8, !dbg !183, !tbaa !8
  br label %merge87, !dbg !183

merge87:                                          ; preds = %else86, %then85
  %ifval92 = phi i64 [ %concat89, %then85 ], [ %concat91, %else86 ], !dbg !183
  %result93 = load i64, ptr %result, align 8, !dbg !184, !tbaa !8
  ret i64 %result93, !dbg !184
}

define i64 @fs_file_type_name(i64 %0) !dbg !185 {
entry:
  %ft = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %ft, align 8, !dbg !184
  %ft1 = load i64, ptr %ft, align 8, !dbg !184, !tbaa !8
  %eq = icmp eq i64 %ft1, 0, !dbg !184
  %eq.i64 = zext i1 %eq to i64, !dbg !184
  %cond = trunc i64 %eq.i64 to i1, !dbg !184
  br i1 %cond, label %then, label %else, !dbg !184

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !186

else:                                             ; preds = %entry
  br label %merge, !dbg !186

merge:                                            ; preds = %else
  %ft2 = load i64, ptr %ft, align 8, !dbg !186, !tbaa !8
  %eq3 = icmp eq i64 %ft2, 1, !dbg !186
  %eq.i644 = zext i1 %eq3 to i64, !dbg !186
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !186
  br i1 %cond5, label %then6, label %else7, !dbg !186

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !187

else7:                                            ; preds = %merge
  br label %merge8, !dbg !187

merge8:                                           ; preds = %else7
  %ft9 = load i64, ptr %ft, align 8, !dbg !187, !tbaa !8
  %eq10 = icmp eq i64 %ft9, 2, !dbg !187
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !187
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !187
  br i1 %cond12, label %then13, label %else14, !dbg !187

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !188

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !188

merge15:                                          ; preds = %else14
  %ft16 = load i64, ptr %ft, align 8, !dbg !188, !tbaa !8
  %eq17 = icmp eq i64 %ft16, 3, !dbg !188
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !188
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !188
  br i1 %cond19, label %then20, label %else21, !dbg !188

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !189

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !189

merge22:                                          ; preds = %else21
  %ft23 = load i64, ptr %ft, align 8, !dbg !189, !tbaa !8
  %eq24 = icmp eq i64 %ft23, 4, !dbg !189
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !189
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !189
  br i1 %cond26, label %then27, label %else28, !dbg !189

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !190

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !190

merge29:                                          ; preds = %else28
  %ft30 = load i64, ptr %ft, align 8, !dbg !190, !tbaa !8
  %eq31 = icmp eq i64 %ft30, 5, !dbg !190
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !190
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !190
  br i1 %cond33, label %then34, label %else35, !dbg !190

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !191

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !191

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !192
}

define i64 @fs_size_format(i64 %0) !dbg !193 {
entry:
  %bytes = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %bytes, align 8, !dbg !192
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !192, !tbaa !8
  %lt = icmp slt i64 %bytes1, 0, !dbg !192
  %lt.i64 = zext i1 %lt to i64, !dbg !192
  %cond = trunc i64 %lt.i64 to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !201

else:                                             ; preds = %entry
  br label %merge, !dbg !201

merge:                                            ; preds = %else
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !201, !tbaa !8
  %lt3 = icmp slt i64 %bytes2, 1024, !dbg !201
  %lt.i644 = zext i1 %lt3 to i64, !dbg !201
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !201
  br i1 %cond5, label %then6, label %else7, !dbg !201

then6:                                            ; preds = %merge
  %bytes9 = load i64, ptr %bytes, align 8, !dbg !202, !tbaa !8
  %istr = call i64 @__vela_i64_to_string(i64 %bytes9), !dbg !202
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !202
  ret i64 %concat, !dbg !202

else7:                                            ; preds = %merge
  br label %merge8, !dbg !202

merge8:                                           ; preds = %else7
  %bytes10 = load i64, ptr %bytes, align 8, !dbg !202, !tbaa !8
  %lt11 = icmp slt i64 %bytes10, 1048576, !dbg !202
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !202
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !202
  br i1 %cond13, label %then14, label %else15, !dbg !202

then14:                                           ; preds = %merge8
  %bytes17 = load i64, ptr %bytes, align 8, !dbg !203, !tbaa !8
  %div = sdiv i64 %bytes17, 1024, !dbg !203
  %whole = alloca i64, align 8, !dbg !203
  store i64 %div, ptr %whole, align 8, !dbg !203
    #dbg_declare(ptr %whole, !195, !DIExpression(), !204)
  %bytes18 = load i64, ptr %bytes, align 8, !dbg !205, !tbaa !8
  %rem = srem i64 %bytes18, 1024, !dbg !205
  %mul = mul i64 %rem, 10, !dbg !205
  %div19 = sdiv i64 %mul, 1024, !dbg !205
  %frac = alloca i64, align 8, !dbg !205
  store i64 %div19, ptr %frac, align 8, !dbg !205
    #dbg_declare(ptr %frac, !196, !DIExpression(), !206)
  %istr20 = call i64 @__vela_i64_to_string(i64 %div), !dbg !207
  %concat21 = call i64 @__vela_string_concat(i64 %istr20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !207
  %istr22 = call i64 @__vela_i64_to_string(i64 %div19), !dbg !207
  %concat23 = call i64 @__vela_string_concat(i64 %concat21, i64 %istr22), !dbg !207
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !207
  ret i64 %concat24, !dbg !207

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !207

merge16:                                          ; preds = %else15
  %bytes25 = load i64, ptr %bytes, align 8, !dbg !207, !tbaa !8
  %lt26 = icmp slt i64 %bytes25, 1073741824, !dbg !207
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !207
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !207
  br i1 %cond28, label %then29, label %else30, !dbg !207

then29:                                           ; preds = %merge16
  %bytes32 = load i64, ptr %bytes, align 8, !dbg !208, !tbaa !8
  %div33 = sdiv i64 %bytes32, 1048576, !dbg !208
  %whole34 = alloca i64, align 8, !dbg !208
  store i64 %div33, ptr %whole34, align 8, !dbg !208
    #dbg_declare(ptr %whole34, !197, !DIExpression(), !209)
  %bytes35 = load i64, ptr %bytes, align 8, !dbg !210, !tbaa !8
  %rem36 = srem i64 %bytes35, 1048576, !dbg !210
  %mul37 = mul i64 %rem36, 10, !dbg !210
  %div38 = sdiv i64 %mul37, 1048576, !dbg !210
  %frac39 = alloca i64, align 8, !dbg !210
  store i64 %div38, ptr %frac39, align 8, !dbg !210
    #dbg_declare(ptr %frac39, !198, !DIExpression(), !211)
  %istr40 = call i64 @__vela_i64_to_string(i64 %div33), !dbg !212
  %concat41 = call i64 @__vela_string_concat(i64 %istr40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !212
  %istr42 = call i64 @__vela_i64_to_string(i64 %div38), !dbg !212
  %concat43 = call i64 @__vela_string_concat(i64 %concat41, i64 %istr42), !dbg !212
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !212
  ret i64 %concat44, !dbg !212

else30:                                           ; preds = %merge16
  br label %merge31, !dbg !212

merge31:                                          ; preds = %else30
  %bytes45 = load i64, ptr %bytes, align 8, !dbg !213, !tbaa !8
  %div46 = sdiv i64 %bytes45, 1073741824, !dbg !213
  %whole47 = alloca i64, align 8, !dbg !213
  store i64 %div46, ptr %whole47, align 8, !dbg !213
    #dbg_declare(ptr %whole47, !199, !DIExpression(), !214)
  %bytes48 = load i64, ptr %bytes, align 8, !dbg !215, !tbaa !8
  %rem49 = srem i64 %bytes48, 1073741824, !dbg !215
  %mul50 = mul i64 %rem49, 10, !dbg !215
  %div51 = sdiv i64 %mul50, 1073741824, !dbg !215
  %frac52 = alloca i64, align 8, !dbg !215
  store i64 %div51, ptr %frac52, align 8, !dbg !215
    #dbg_declare(ptr %frac52, !200, !DIExpression(), !216)
  %istr53 = call i64 @__vela_i64_to_string(i64 %div46), !dbg !217
  %concat54 = call i64 @__vela_string_concat(i64 %istr53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !217
  %istr55 = call i64 @__vela_i64_to_string(i64 %div51), !dbg !217
  %concat56 = call i64 @__vela_string_concat(i64 %concat54, i64 %istr55), !dbg !217
  %concat57 = call i64 @__vela_string_concat(i64 %concat56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !217
  ret i64 %concat57, !dbg !217
}

declare i64 @__vela_i64_to_string(i64)

define i64 @fs_error_name(i64 %0) !dbg !218 {
entry:
  %code = alloca i64, align 8, !dbg !217
  store i64 %0, ptr %code, align 8, !dbg !217
  %code1 = load i64, ptr %code, align 8, !dbg !217, !tbaa !8
  %eq = icmp eq i64 %code1, 0, !dbg !217
  %eq.i64 = zext i1 %eq to i64, !dbg !217
  %cond = trunc i64 %eq.i64 to i1, !dbg !217
  br i1 %cond, label %then, label %else, !dbg !217

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !219

else:                                             ; preds = %entry
  br label %merge, !dbg !219

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !219, !tbaa !8
  %eq3 = icmp eq i64 %code2, 1, !dbg !219
  %eq.i644 = zext i1 %eq3 to i64, !dbg !219
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !219
  br i1 %cond5, label %then6, label %else7, !dbg !219

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !220

else7:                                            ; preds = %merge
  br label %merge8, !dbg !220

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !220, !tbaa !8
  %eq10 = icmp eq i64 %code9, 2, !dbg !220
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !220
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !220
  br i1 %cond12, label %then13, label %else14, !dbg !220

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !221

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !221

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !221, !tbaa !8
  %eq17 = icmp eq i64 %code16, 3, !dbg !221
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !221
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !221
  br i1 %cond19, label %then20, label %else21, !dbg !221

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !222

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !222

merge22:                                          ; preds = %else21
  %code23 = load i64, ptr %code, align 8, !dbg !222, !tbaa !8
  %eq24 = icmp eq i64 %code23, 4, !dbg !222
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !222
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !222
  br i1 %cond26, label %then27, label %else28, !dbg !222

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !223

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !223

merge29:                                          ; preds = %else28
  %code30 = load i64, ptr %code, align 8, !dbg !223, !tbaa !8
  %eq31 = icmp eq i64 %code30, 5, !dbg !223
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !223
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !223
  br i1 %cond33, label %then34, label %else35, !dbg !223

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !224

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !224

merge36:                                          ; preds = %else35
  %code37 = load i64, ptr %code, align 8, !dbg !224, !tbaa !8
  %eq38 = icmp eq i64 %code37, 6, !dbg !224
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !224
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !224
  br i1 %cond40, label %then41, label %else42, !dbg !224

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !225

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !225

merge43:                                          ; preds = %else42
  %code44 = load i64, ptr %code, align 8, !dbg !225, !tbaa !8
  %eq45 = icmp eq i64 %code44, 7, !dbg !225
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !225
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !225
  br i1 %cond47, label %then48, label %else49, !dbg !225

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !226

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !226

merge50:                                          ; preds = %else49
  %code51 = load i64, ptr %code, align 8, !dbg !226, !tbaa !8
  %eq52 = icmp eq i64 %code51, 8, !dbg !226
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !226
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !226
  br i1 %cond54, label %then55, label %else56, !dbg !226

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !227

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !227

merge57:                                          ; preds = %else56
  %code58 = load i64, ptr %code, align 8, !dbg !227, !tbaa !8
  %eq59 = icmp eq i64 %code58, 9, !dbg !227
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !227
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !227
  br i1 %cond61, label %then62, label %else63, !dbg !227

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !228

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !228

merge64:                                          ; preds = %else63
  %code65 = load i64, ptr %code, align 8, !dbg !228, !tbaa !8
  %eq66 = icmp eq i64 %code65, 10, !dbg !228
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !228
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !228
  br i1 %cond68, label %then69, label %else70, !dbg !228

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !229

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !229

merge71:                                          ; preds = %else70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !230
}

define i64 @fs_file_info_describe(i64 %0) !dbg !231 {
entry:
  %info = alloca i64, align 8, !dbg !230
  store i64 %0, ptr %info, align 8, !dbg !230
  %info1 = load i64, ptr %info, align 8, !dbg !236, !tbaa !8
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !236
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !236
  %file_type = load i64, ptr %field, align 8, !dbg !236
  %call = call i64 @fs_file_type_name(i64 %file_type), !dbg !236
  %type_str = alloca i64, align 8, !dbg !236
  store i64 %call, ptr %type_str, align 8, !dbg !236
    #dbg_declare(ptr %type_str, !233, !DIExpression(), !237)
  %info2 = load i64, ptr %info, align 8, !dbg !238, !tbaa !8
  %s.ptr3 = inttoptr i64 %info2 to ptr, !dbg !238
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !238
  %size = load i64, ptr %field4, align 8, !dbg !238
  %call5 = call i64 @fs_size_format(i64 %size), !dbg !238
  %size_str = alloca i64, align 8, !dbg !238
  store i64 %call5, ptr %size_str, align 8, !dbg !238
    #dbg_declare(ptr %size_str, !234, !DIExpression(), !239)
  %info6 = load i64, ptr %info, align 8, !dbg !240, !tbaa !8
  %s.ptr7 = inttoptr i64 %info6 to ptr, !dbg !240
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !240
  %permissions = load i64, ptr %field8, align 8, !dbg !240
  %call9 = call i64 @fs_permission_string(i64 %permissions), !dbg !240
  %perm_str = alloca i64, align 8, !dbg !240
  store i64 %call9, ptr %perm_str, align 8, !dbg !240
    #dbg_declare(ptr %perm_str, !235, !DIExpression(), !241)
  %info10 = load i64, ptr %info, align 8, !dbg !242, !tbaa !8
  %s.ptr11 = inttoptr i64 %info10 to ptr, !dbg !242
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !242
  %name = load i64, ptr %field12, align 8, !dbg !242
  %concat = call i64 @__vela_string_concat(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !242
  %concat13 = call i64 @__vela_string_concat(i64 %concat, i64 %call), !dbg !242
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !242
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 %call5), !dbg !242
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !242
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 %call9), !dbg !242
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !242
  ret i64 %concat18, !dbg !242
}

define i64 @fs_mime_from_ext(i64 %0) !dbg !243 {
entry:
  %ext = alloca i64, align 8, !dbg !242
  store i64 %0, ptr %ext, align 8, !dbg !242
  %ext1 = load i64, ptr %ext, align 8, !dbg !242, !tbaa !8
  %streq = call i64 @str_eq(i64 %ext1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !242
  %cond = trunc i64 %streq to i1, !dbg !242
  br i1 %cond, label %then, label %else, !dbg !242

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), !dbg !244

else:                                             ; preds = %entry
  br label %merge, !dbg !244

merge:                                            ; preds = %else
  %ext2 = load i64, ptr %ext, align 8, !dbg !244, !tbaa !8
  %streq3 = call i64 @str_eq(i64 %ext2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !244
  %cond4 = trunc i64 %streq3 to i1, !dbg !244
  br i1 %cond4, label %then5, label %else6, !dbg !244

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !245

else6:                                            ; preds = %merge
  br label %merge7, !dbg !245

merge7:                                           ; preds = %else6
  %ext8 = load i64, ptr %ext, align 8, !dbg !245, !tbaa !8
  %streq9 = call i64 @str_eq(i64 %ext8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !245
  %cond10 = trunc i64 %streq9 to i1, !dbg !245
  br i1 %cond10, label %then11, label %else12, !dbg !245

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !246

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !246

merge13:                                          ; preds = %else12
  %ext14 = load i64, ptr %ext, align 8, !dbg !246, !tbaa !8
  %streq15 = call i64 @str_eq(i64 %ext14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !246
  %cond16 = trunc i64 %streq15 to i1, !dbg !246
  br i1 %cond16, label %then17, label %else18, !dbg !246

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !247

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !247

merge19:                                          ; preds = %else18
  %ext20 = load i64, ptr %ext, align 8, !dbg !247, !tbaa !8
  %streq21 = call i64 @str_eq(i64 %ext20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !247
  %cond22 = trunc i64 %streq21 to i1, !dbg !247
  br i1 %cond22, label %then23, label %else24, !dbg !247

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !248

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !248

merge25:                                          ; preds = %else24
  %ext26 = load i64, ptr %ext, align 8, !dbg !248, !tbaa !8
  %streq27 = call i64 @str_eq(i64 %ext26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !248
  %cond28 = trunc i64 %streq27 to i1, !dbg !248
  br i1 %cond28, label %then29, label %else30, !dbg !248

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), !dbg !249

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !249

merge31:                                          ; preds = %else30
  %ext32 = load i64, ptr %ext, align 8, !dbg !249, !tbaa !8
  %streq33 = call i64 @str_eq(i64 %ext32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !249
  %cond34 = trunc i64 %streq33 to i1, !dbg !249
  br i1 %cond34, label %then35, label %else36, !dbg !249

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), !dbg !250

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !250

merge37:                                          ; preds = %else36
  %ext38 = load i64, ptr %ext, align 8, !dbg !250, !tbaa !8
  %streq39 = call i64 @str_eq(i64 %ext38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !250
  %cond40 = trunc i64 %streq39 to i1, !dbg !250
  br i1 %cond40, label %then41, label %else42, !dbg !250

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !251

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !251

merge43:                                          ; preds = %else42
  %ext44 = load i64, ptr %ext, align 8, !dbg !251, !tbaa !8
  %streq45 = call i64 @str_eq(i64 %ext44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !251
  %cond46 = trunc i64 %streq45 to i1, !dbg !251
  br i1 %cond46, label %then47, label %else48, !dbg !251

then47:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !252

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !252

merge49:                                          ; preds = %else48
  %ext50 = load i64, ptr %ext, align 8, !dbg !252, !tbaa !8
  %streq51 = call i64 @str_eq(i64 %ext50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !252
  %cond52 = trunc i64 %streq51 to i1, !dbg !252
  br i1 %cond52, label %then53, label %else54, !dbg !252

then53:                                           ; preds = %merge49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !253

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !253

merge55:                                          ; preds = %else54
  %ext56 = load i64, ptr %ext, align 8, !dbg !253, !tbaa !8
  %streq57 = call i64 @str_eq(i64 %ext56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !253
  %cond58 = trunc i64 %streq57 to i1, !dbg !253
  br i1 %cond58, label %then59, label %else60, !dbg !253

then59:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !254

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !254

merge61:                                          ; preds = %else60
  %ext62 = load i64, ptr %ext, align 8, !dbg !254, !tbaa !8
  %streq63 = call i64 @str_eq(i64 %ext62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !254
  %cond64 = trunc i64 %streq63 to i1, !dbg !254
  br i1 %cond64, label %then65, label %else66, !dbg !254

then65:                                           ; preds = %merge61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !255

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !255

merge67:                                          ; preds = %else66
  %ext68 = load i64, ptr %ext, align 8, !dbg !255, !tbaa !8
  %streq69 = call i64 @str_eq(i64 %ext68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !255
  %cond70 = trunc i64 %streq69 to i1, !dbg !255
  br i1 %cond70, label %then71, label %else72, !dbg !255

then71:                                           ; preds = %merge67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !256

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !256

merge73:                                          ; preds = %else72
  %ext74 = load i64, ptr %ext, align 8, !dbg !256, !tbaa !8
  %streq75 = call i64 @str_eq(i64 %ext74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !256
  %cond76 = trunc i64 %streq75 to i1, !dbg !256
  br i1 %cond76, label %then77, label %else78, !dbg !256

then77:                                           ; preds = %merge73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !257

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !257

merge79:                                          ; preds = %else78
  %ext80 = load i64, ptr %ext, align 8, !dbg !257, !tbaa !8
  %streq81 = call i64 @str_eq(i64 %ext80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !257
  %cond82 = trunc i64 %streq81 to i1, !dbg !257
  br i1 %cond82, label %then83, label %else84, !dbg !257

then83:                                           ; preds = %merge79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), !dbg !258

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !258

merge85:                                          ; preds = %else84
  %ext86 = load i64, ptr %ext, align 8, !dbg !258, !tbaa !8
  %streq87 = call i64 @str_eq(i64 %ext86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !258
  %cond88 = trunc i64 %streq87 to i1, !dbg !258
  br i1 %cond88, label %then89, label %else90, !dbg !258

then89:                                           ; preds = %merge85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !259

else90:                                           ; preds = %merge85
  br label %merge91, !dbg !259

merge91:                                          ; preds = %else90
  %ext92 = load i64, ptr %ext, align 8, !dbg !259, !tbaa !8
  %streq93 = call i64 @str_eq(i64 %ext92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !259
  %cond94 = trunc i64 %streq93 to i1, !dbg !259
  br i1 %cond94, label %then95, label %else96, !dbg !259

then95:                                           ; preds = %merge91
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !260

else96:                                           ; preds = %merge91
  br label %merge97, !dbg !260

merge97:                                          ; preds = %else96
  %ext98 = load i64, ptr %ext, align 8, !dbg !260, !tbaa !8
  %streq99 = call i64 @str_eq(i64 %ext98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !260
  %cond100 = trunc i64 %streq99 to i1, !dbg !260
  br i1 %cond100, label %then101, label %else102, !dbg !260

then101:                                          ; preds = %merge97
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !261

else102:                                          ; preds = %merge97
  br label %merge103, !dbg !261

merge103:                                         ; preds = %else102
  %ext104 = load i64, ptr %ext, align 8, !dbg !261, !tbaa !8
  %streq105 = call i64 @str_eq(i64 %ext104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !261
  %cond106 = trunc i64 %streq105 to i1, !dbg !261
  br i1 %cond106, label %then107, label %else108, !dbg !261

then107:                                          ; preds = %merge103
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), !dbg !262

else108:                                          ; preds = %merge103
  br label %merge109, !dbg !262

merge109:                                         ; preds = %else108
  %ext110 = load i64, ptr %ext, align 8, !dbg !262, !tbaa !8
  %streq111 = call i64 @str_eq(i64 %ext110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !262
  %cond112 = trunc i64 %streq111 to i1, !dbg !262
  br i1 %cond112, label %then113, label %else114, !dbg !262

then113:                                          ; preds = %merge109
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), !dbg !263

else114:                                          ; preds = %merge109
  br label %merge115, !dbg !263

merge115:                                         ; preds = %else114
  %ext116 = load i64, ptr %ext, align 8, !dbg !263, !tbaa !8
  %streq117 = call i64 @str_eq(i64 %ext116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !263
  %cond118 = trunc i64 %streq117 to i1, !dbg !263
  br i1 %cond118, label %then119, label %else120, !dbg !263

then119:                                          ; preds = %merge115
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), !dbg !264

else120:                                          ; preds = %merge115
  br label %merge121, !dbg !264

merge121:                                         ; preds = %else120
  %ext122 = load i64, ptr %ext, align 8, !dbg !264, !tbaa !8
  %streq123 = call i64 @str_eq(i64 %ext122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !264
  %cond124 = trunc i64 %streq123 to i1, !dbg !264
  br i1 %cond124, label %then125, label %else126, !dbg !264

then125:                                          ; preds = %merge121
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64), !dbg !265

else126:                                          ; preds = %merge121
  br label %merge127, !dbg !265

merge127:                                         ; preds = %else126
  %ext128 = load i64, ptr %ext, align 8, !dbg !265, !tbaa !8
  %streq129 = call i64 @str_eq(i64 %ext128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !265
  %cond130 = trunc i64 %streq129 to i1, !dbg !265
  br i1 %cond130, label %then131, label %else132, !dbg !265

then131:                                          ; preds = %merge127
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), !dbg !266

else132:                                          ; preds = %merge127
  br label %merge133, !dbg !266

merge133:                                         ; preds = %else132
  %ext134 = load i64, ptr %ext, align 8, !dbg !266, !tbaa !8
  %streq135 = call i64 @str_eq(i64 %ext134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !266
  %cond136 = trunc i64 %streq135 to i1, !dbg !266
  br i1 %cond136, label %then137, label %else138, !dbg !266

then137:                                          ; preds = %merge133
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), !dbg !267

else138:                                          ; preds = %merge133
  br label %merge139, !dbg !267

merge139:                                         ; preds = %else138
  %ext140 = load i64, ptr %ext, align 8, !dbg !267, !tbaa !8
  %streq141 = call i64 @str_eq(i64 %ext140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !267
  %cond142 = trunc i64 %streq141 to i1, !dbg !267
  br i1 %cond142, label %then143, label %else144, !dbg !267

then143:                                          ; preds = %merge139
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), !dbg !268

else144:                                          ; preds = %merge139
  br label %merge145, !dbg !268

merge145:                                         ; preds = %else144
  %ext146 = load i64, ptr %ext, align 8, !dbg !268, !tbaa !8
  %streq147 = call i64 @str_eq(i64 %ext146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !268
  %cond148 = trunc i64 %streq147 to i1, !dbg !268
  br i1 %cond148, label %then149, label %else150, !dbg !268

then149:                                          ; preds = %merge145
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), !dbg !269

else150:                                          ; preds = %merge145
  br label %merge151, !dbg !269

merge151:                                         ; preds = %else150
  %ext152 = load i64, ptr %ext, align 8, !dbg !269, !tbaa !8
  %streq153 = call i64 @str_eq(i64 %ext152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !269
  %cond154 = trunc i64 %streq153 to i1, !dbg !269
  br i1 %cond154, label %then155, label %else156, !dbg !269

then155:                                          ; preds = %merge151
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), !dbg !270

else156:                                          ; preds = %merge151
  br label %merge157, !dbg !270

merge157:                                         ; preds = %else156
  %ext158 = load i64, ptr %ext, align 8, !dbg !270, !tbaa !8
  %streq159 = call i64 @str_eq(i64 %ext158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !270
  %cond160 = trunc i64 %streq159 to i1, !dbg !270
  br i1 %cond160, label %then161, label %else162, !dbg !270

then161:                                          ; preds = %merge157
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), !dbg !271

else162:                                          ; preds = %merge157
  br label %merge163, !dbg !271

merge163:                                         ; preds = %else162
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), !dbg !272
}

declare i64 @str_eq(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/fs.vl", directory: ".")
!2 = distinct !DISubprogram(name: "fs_has_bit", linkageName: "fs_has_bit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "remainder", scope: !2, file: !1, line: 37, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 36, column: 23, scope: !2)
!13 = !DILocation(line: 37, column: 5, scope: !2)
!14 = !DILocation(line: 37, scope: !2)
!15 = !DILocation(line: 39, column: 9, scope: !2)
!16 = !DILocation(line: 41, column: 5, scope: !2)
!17 = distinct !DISubprogram(name: "fs_last_byte_pos", linkageName: "fs_last_byte_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19}
!19 = !DILocalVariable(name: "result", scope: !17, file: !1, line: 46, type: !7)
!20 = !DILocation(line: 46, column: 5, scope: !17)
!21 = !DILocation(line: 46, scope: !17)
!22 = !DILocation(line: 47, column: 5, scope: !17)
!23 = !DILocation(line: 49, column: 20, scope: !17)
!24 = !DILocation(line: 52, column: 5, scope: !17)
!25 = distinct !DISubprogram(name: "fs_strip_trailing_slashes", linkageName: "fs_strip_trailing_slashes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27}
!27 = !DILocalVariable(name: "end_pos", scope: !25, file: !1, line: 57, type: !7)
!28 = !DILocation(line: 57, column: 5, scope: !25)
!29 = !DILocation(line: 57, scope: !25)
!30 = !DILocation(line: 58, column: 5, scope: !25)
!31 = !DILocation(line: 59, column: 17, scope: !25)
!32 = !DILocation(line: 61, column: 5, scope: !25)
!33 = distinct !DISubprogram(name: "fs_slice_eq", linkageName: "fs_slice_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "slen", scope: !33, file: !1, line: 66, type: !7)
!36 = !DILocation(line: 66, column: 5, scope: !33)
!37 = !DILocation(line: 66, scope: !33)
!38 = !DILocation(line: 67, column: 26, scope: !33)
!39 = !DILocation(line: 68, column: 5, scope: !33)
!40 = !DILocation(line: 70, column: 13, scope: !33)
!41 = !DILocation(line: 73, column: 5, scope: !33)
!42 = distinct !DISubprogram(name: "fs_path_join", linkageName: "fs_path_join", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 81, column: 23, scope: !42)
!44 = !DILocation(line: 82, column: 23, scope: !42)
!45 = !DILocation(line: 85, column: 9, scope: !42)
!46 = !DILocation(line: 87, column: 5, scope: !42)
!47 = distinct !DISubprogram(name: "fs_path_is_absolute", linkageName: "fs_path_is_absolute", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 91, column: 26, scope: !47)
!49 = !DILocation(line: 93, column: 24, scope: !47)
!50 = !DILocation(line: 94, column: 5, scope: !47)
!51 = distinct !DISubprogram(name: "fs_path_dirname", linkageName: "fs_path_dirname", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54}
!53 = !DILocalVariable(name: "end_pos", scope: !51, file: !1, line: 99, type: !7)
!54 = !DILocalVariable(name: "last_slash", scope: !51, file: !1, line: 101, type: !7)
!55 = !DILocation(line: 98, column: 26, scope: !51)
!56 = !DILocation(line: 99, column: 5, scope: !51)
!57 = !DILocation(line: 99, scope: !51)
!58 = !DILocation(line: 101, column: 5, scope: !51)
!59 = !DILocation(line: 101, scope: !51)
!60 = !DILocation(line: 102, column: 5, scope: !51)
!61 = !DILocation(line: 104, column: 24, scope: !51)
!62 = !DILocation(line: 107, column: 25, scope: !51)
!63 = !DILocation(line: 108, column: 26, scope: !51)
!64 = !DILocation(line: 109, column: 5, scope: !51)
!65 = distinct !DISubprogram(name: "fs_path_basename", linkageName: "fs_path_basename", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68}
!67 = !DILocalVariable(name: "end_pos", scope: !65, file: !1, line: 114, type: !7)
!68 = !DILocalVariable(name: "last_slash", scope: !65, file: !1, line: 120, type: !7)
!69 = !DILocation(line: 113, column: 26, scope: !65)
!70 = !DILocation(line: 114, column: 5, scope: !65)
!71 = !DILocation(line: 114, scope: !65)
!72 = !DILocation(line: 117, column: 9, scope: !65)
!73 = !DILocation(line: 120, column: 5, scope: !65)
!74 = !DILocation(line: 120, scope: !65)
!75 = !DILocation(line: 121, column: 5, scope: !65)
!76 = !DILocation(line: 123, column: 24, scope: !65)
!77 = !DILocation(line: 126, column: 25, scope: !65)
!78 = !DILocation(line: 127, column: 5, scope: !65)
!79 = distinct !DISubprogram(name: "fs_path_extension", linkageName: "fs_path_extension", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82}
!81 = !DILocalVariable(name: "base", scope: !79, file: !1, line: 131, type: !7)
!82 = !DILocalVariable(name: "last_dot", scope: !79, file: !1, line: 134, type: !7)
!83 = !DILocation(line: 131, column: 5, scope: !79)
!84 = !DILocation(line: 131, scope: !79)
!85 = !DILocation(line: 132, column: 26, scope: !79)
!86 = !DILocation(line: 134, column: 5, scope: !79)
!87 = !DILocation(line: 134, scope: !79)
!88 = !DILocation(line: 135, column: 5, scope: !79)
!89 = !DILocation(line: 137, column: 22, scope: !79)
!90 = !DILocation(line: 141, column: 24, scope: !79)
!91 = !DILocation(line: 142, column: 5, scope: !79)
!92 = distinct !DISubprogram(name: "fs_path_stem", linkageName: "fs_path_stem", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95}
!94 = !DILocalVariable(name: "base", scope: !92, file: !1, line: 146, type: !7)
!95 = !DILocalVariable(name: "last_dot", scope: !92, file: !1, line: 148, type: !7)
!96 = !DILocation(line: 146, column: 5, scope: !92)
!97 = !DILocation(line: 146, scope: !92)
!98 = !DILocation(line: 147, column: 26, scope: !92)
!99 = !DILocation(line: 148, column: 5, scope: !92)
!100 = !DILocation(line: 148, scope: !92)
!101 = !DILocation(line: 149, column: 5, scope: !92)
!102 = !DILocation(line: 151, column: 22, scope: !92)
!103 = !DILocation(line: 155, column: 24, scope: !92)
!104 = !DILocation(line: 156, column: 5, scope: !92)
!105 = distinct !DISubprogram(name: "fs_path_normalize", linkageName: "fs_path_normalize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109, !110}
!107 = !DILocalVariable(name: "result", scope: !105, file: !1, line: 161, type: !7)
!108 = !DILocalVariable(name: "prev_slash", scope: !105, file: !1, line: 162, type: !7)
!109 = !DILocalVariable(name: "b", scope: !105, file: !1, line: 164, type: !7)
!110 = !DILocalVariable(name: "ch", scope: !105, file: !1, line: 171, type: !7)
!111 = !DILocation(line: 160, column: 26, scope: !105)
!112 = !DILocation(line: 161, column: 5, scope: !105)
!113 = !DILocation(line: 161, scope: !105)
!114 = !DILocation(line: 162, column: 5, scope: !105)
!115 = !DILocation(line: 162, scope: !105)
!116 = !DILocation(line: 163, column: 5, scope: !105)
!117 = !DILocation(line: 164, column: 9, scope: !105)
!118 = !DILocation(line: 164, scope: !105)
!119 = !DILocation(line: 173, column: 24, scope: !105)
!120 = !DILocation(line: 171, column: 13, scope: !105)
!121 = !DILocation(line: 171, scope: !105)
!122 = !DILocation(line: 172, column: 20, scope: !105)
!123 = !DILocation(line: 167, column: 24, scope: !105)
!124 = !DILocation(line: 169, column: 24, scope: !105)
!125 = !DILocation(line: 178, column: 16, scope: !105)
!126 = !DILocation(line: 180, column: 5, scope: !105)
!127 = distinct !DISubprogram(name: "fs_is_hidden", linkageName: "fs_is_hidden", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = !DILocation(line: 184, column: 26, scope: !127)
!129 = !DILocation(line: 186, column: 24, scope: !127)
!130 = !DILocation(line: 187, column: 5, scope: !127)
!131 = distinct !DISubprogram(name: "fs_path_has_component", linkageName: "fs_path_has_component", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134, !135}
!133 = !DILocalVariable(name: "start", scope: !131, file: !1, line: 192, type: !7)
!134 = !DILocalVariable(name: "i", scope: !131, file: !1, line: 193, type: !7)
!135 = !DILocalVariable(name: "is_sep", scope: !131, file: !1, line: 195, type: !7)
!136 = !DILocation(line: 191, column: 45, scope: !131)
!137 = !DILocation(line: 192, column: 5, scope: !131)
!138 = !DILocation(line: 192, scope: !131)
!139 = !DILocation(line: 193, column: 5, scope: !131)
!140 = !DILocation(line: 193, scope: !131)
!141 = !DILocation(line: 194, column: 5, scope: !131)
!142 = !DILocation(line: 195, column: 9, scope: !131)
!143 = !DILocation(line: 195, scope: !131)
!144 = !DILocation(line: 213, column: 5, scope: !131)
!145 = !DILocation(line: 197, column: 20, scope: !131)
!146 = !DILocation(line: 200, column: 24, scope: !131)
!147 = !DILocation(line: 209, column: 19, scope: !131)
!148 = !DILocation(line: 211, column: 11, scope: !131)
!149 = !DILocation(line: 206, column: 21, scope: !131)
!150 = distinct !DISubprogram(name: "fs_path_info", linkageName: "fs_path_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!151 = !DILocation(line: 221, column: 5, scope: !150)
!152 = distinct !DISubprogram(name: "fs_permission_check", linkageName: "fs_permission_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !153)
!153 = !{!154}
!154 = !DILocalVariable(name: "check_val", scope: !152, file: !1, line: 236, type: !7)
!155 = !DILocation(line: 236, column: 5, scope: !152)
!156 = !DILocation(line: 236, scope: !152)
!157 = !DILocation(line: 237, column: 5, scope: !152)
!158 = !DILocation(line: 245, column: 5, scope: !152)
!159 = !DILocation(line: 240, column: 17, scope: !152)
!160 = !DILocation(line: 243, column: 19, scope: !152)
!161 = distinct !DISubprogram(name: "fs_permission_string", linkageName: "fs_permission_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163}
!163 = !DILocalVariable(name: "result", scope: !161, file: !1, line: 249, type: !7)
!164 = !DILocation(line: 249, column: 5, scope: !161)
!165 = !DILocation(line: 249, scope: !161)
!166 = !DILocation(line: 251, column: 39, scope: !161)
!167 = !DILocation(line: 251, column: 69, scope: !161)
!168 = !DILocation(line: 252, column: 39, scope: !161)
!169 = !DILocation(line: 252, column: 69, scope: !161)
!170 = !DILocation(line: 253, column: 38, scope: !161)
!171 = !DILocation(line: 253, column: 68, scope: !161)
!172 = !DILocation(line: 255, column: 38, scope: !161)
!173 = !DILocation(line: 255, column: 68, scope: !161)
!174 = !DILocation(line: 256, column: 38, scope: !161)
!175 = !DILocation(line: 256, column: 68, scope: !161)
!176 = !DILocation(line: 257, column: 37, scope: !161)
!177 = !DILocation(line: 257, column: 67, scope: !161)
!178 = !DILocation(line: 259, column: 37, scope: !161)
!179 = !DILocation(line: 259, column: 67, scope: !161)
!180 = !DILocation(line: 260, column: 37, scope: !161)
!181 = !DILocation(line: 260, column: 67, scope: !161)
!182 = !DILocation(line: 261, column: 37, scope: !161)
!183 = !DILocation(line: 261, column: 67, scope: !161)
!184 = !DILocation(line: 262, column: 5, scope: !161)
!185 = distinct !DISubprogram(name: "fs_file_type_name", linkageName: "fs_file_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 270, column: 18, scope: !185)
!187 = !DILocation(line: 271, column: 18, scope: !185)
!188 = !DILocation(line: 272, column: 18, scope: !185)
!189 = !DILocation(line: 273, column: 18, scope: !185)
!190 = !DILocation(line: 274, column: 18, scope: !185)
!191 = !DILocation(line: 275, column: 18, scope: !185)
!192 = !DILocation(line: 276, column: 5, scope: !185)
!193 = distinct !DISubprogram(name: "fs_size_format", linkageName: "fs_size_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197, !198, !199, !200}
!195 = !DILocalVariable(name: "whole", scope: !193, file: !1, line: 284, type: !7)
!196 = !DILocalVariable(name: "frac", scope: !193, file: !1, line: 285, type: !7)
!197 = !DILocalVariable(name: "whole", scope: !193, file: !1, line: 290, type: !7)
!198 = !DILocalVariable(name: "frac", scope: !193, file: !1, line: 291, type: !7)
!199 = !DILocalVariable(name: "whole", scope: !193, file: !1, line: 295, type: !7)
!200 = !DILocalVariable(name: "frac", scope: !193, file: !1, line: 296, type: !7)
!201 = !DILocation(line: 280, column: 20, scope: !193)
!202 = !DILocation(line: 281, column: 23, scope: !193)
!203 = !DILocation(line: 284, column: 9, scope: !193)
!204 = !DILocation(line: 284, scope: !193)
!205 = !DILocation(line: 285, column: 9, scope: !193)
!206 = !DILocation(line: 285, scope: !193)
!207 = !DILocation(line: 286, column: 9, scope: !193)
!208 = !DILocation(line: 290, column: 9, scope: !193)
!209 = !DILocation(line: 290, scope: !193)
!210 = !DILocation(line: 291, column: 9, scope: !193)
!211 = !DILocation(line: 291, scope: !193)
!212 = !DILocation(line: 292, column: 9, scope: !193)
!213 = !DILocation(line: 295, column: 5, scope: !193)
!214 = !DILocation(line: 295, scope: !193)
!215 = !DILocation(line: 296, column: 5, scope: !193)
!216 = !DILocation(line: 296, scope: !193)
!217 = !DILocation(line: 297, column: 5, scope: !193)
!218 = distinct !DISubprogram(name: "fs_error_name", linkageName: "fs_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!219 = !DILocation(line: 301, column: 20, scope: !218)
!220 = !DILocation(line: 302, column: 20, scope: !218)
!221 = !DILocation(line: 303, column: 20, scope: !218)
!222 = !DILocation(line: 304, column: 20, scope: !218)
!223 = !DILocation(line: 305, column: 20, scope: !218)
!224 = !DILocation(line: 306, column: 20, scope: !218)
!225 = !DILocation(line: 307, column: 20, scope: !218)
!226 = !DILocation(line: 308, column: 20, scope: !218)
!227 = !DILocation(line: 309, column: 20, scope: !218)
!228 = !DILocation(line: 310, column: 20, scope: !218)
!229 = !DILocation(line: 311, column: 21, scope: !218)
!230 = !DILocation(line: 312, column: 5, scope: !218)
!231 = distinct !DISubprogram(name: "fs_file_info_describe", linkageName: "fs_file_info_describe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !232)
!232 = !{!233, !234, !235}
!233 = !DILocalVariable(name: "type_str", scope: !231, file: !1, line: 316, type: !7)
!234 = !DILocalVariable(name: "size_str", scope: !231, file: !1, line: 317, type: !7)
!235 = !DILocalVariable(name: "perm_str", scope: !231, file: !1, line: 318, type: !7)
!236 = !DILocation(line: 316, column: 5, scope: !231)
!237 = !DILocation(line: 316, scope: !231)
!238 = !DILocation(line: 317, column: 5, scope: !231)
!239 = !DILocation(line: 317, scope: !231)
!240 = !DILocation(line: 318, column: 5, scope: !231)
!241 = !DILocation(line: 318, scope: !231)
!242 = !DILocation(line: 319, column: 5, scope: !231)
!243 = distinct !DISubprogram(name: "fs_mime_from_ext", linkageName: "fs_mime_from_ext", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!244 = !DILocation(line: 328, column: 24, scope: !243)
!245 = !DILocation(line: 329, column: 25, scope: !243)
!246 = !DILocation(line: 330, column: 24, scope: !243)
!247 = !DILocation(line: 331, column: 24, scope: !243)
!248 = !DILocation(line: 332, column: 24, scope: !243)
!249 = !DILocation(line: 333, column: 23, scope: !243)
!250 = !DILocation(line: 334, column: 23, scope: !243)
!251 = !DILocation(line: 336, column: 23, scope: !243)
!252 = !DILocation(line: 337, column: 25, scope: !243)
!253 = !DILocation(line: 338, column: 24, scope: !243)
!254 = !DILocation(line: 339, column: 24, scope: !243)
!255 = !DILocation(line: 340, column: 24, scope: !243)
!256 = !DILocation(line: 341, column: 23, scope: !243)
!257 = !DILocation(line: 342, column: 24, scope: !243)
!258 = !DILocation(line: 343, column: 25, scope: !243)
!259 = !DILocation(line: 345, column: 24, scope: !243)
!260 = !DILocation(line: 346, column: 24, scope: !243)
!261 = !DILocation(line: 347, column: 25, scope: !243)
!262 = !DILocation(line: 348, column: 24, scope: !243)
!263 = !DILocation(line: 349, column: 24, scope: !243)
!264 = !DILocation(line: 350, column: 24, scope: !243)
!265 = !DILocation(line: 351, column: 25, scope: !243)
!266 = !DILocation(line: 353, column: 24, scope: !243)
!267 = !DILocation(line: 354, column: 24, scope: !243)
!268 = !DILocation(line: 355, column: 24, scope: !243)
!269 = !DILocation(line: 357, column: 25, scope: !243)
!270 = !DILocation(line: 358, column: 26, scope: !243)
!271 = !DILocation(line: 359, column: 24, scope: !243)
!272 = !DILocation(line: 360, column: 5, scope: !243)
