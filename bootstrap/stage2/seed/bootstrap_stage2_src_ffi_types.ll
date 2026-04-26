; ModuleID = 'bootstrap/stage2/src/ffi/types.vl'
source_filename = "bootstrap/stage2/src/ffi/types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%enum.CType = type { i8, i64 }

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i1\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"float\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"double\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.26 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.27 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.29 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"float\00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"double\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ptr\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ptr\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" x \00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ptr\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.45 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.50 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.54 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.58 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.64 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.65 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.67 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.68 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.69 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.70 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.71 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_Bool\00" }>
@.vstr.72 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"char\00" }>
@.vstr.73 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"signed char\00" }>
@.vstr.74 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unsigned char\00" }>
@.vstr.75 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"short\00" }>
@.vstr.76 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"unsigned short\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"int\00" }>
@.vstr.78 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unsigned int\00" }>
@.vstr.79 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"long\00" }>
@.vstr.80 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unsigned long\00" }>
@.vstr.81 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"long long\00" }>
@.vstr.82 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unsigned long long\00" }>
@.vstr.83 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"float\00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"double\00" }>
@.vstr.85 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"size_t\00" }>
@.vstr.86 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"ptrdiff_t\00" }>
@.vstr.87 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"int8_t\00" }>
@.vstr.88 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int16_t\00" }>
@.vstr.89 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int32_t\00" }>
@.vstr.90 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int64_t\00" }>
@.vstr.91 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"uint8_t\00" }>
@.vstr.92 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint16_t\00" }>
@.vstr.93 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint32_t\00" }>
@.vstr.94 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint64_t\00" }>
@.vstr.95 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"float\00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"double\00" }>
@.vstr.97 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"const \00" }>
@.vstr.98 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.99 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.100 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" (*)(..)\00" }>
@.vstr.101 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.102 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.103 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.104 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" (opaque)\00" }>

define ptr @CType.Void() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

declare noalias ptr @malloc(i32)

define ptr @CType.Bool() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.Char() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.SChar() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.UChar() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.Short() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.UShort() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 6, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.Int() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 7, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.UInt() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 8, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.Long() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 9, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.ULong() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 10, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.LongLong() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 11, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.ULongLong() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 12, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.Float() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 13, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.Double() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 14, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.SizeT() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 15, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.PtrDiffT() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 16, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.I8() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 17, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.I16() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 18, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.I32() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 19, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.I64() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 20, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.U8() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 21, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.U16() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 22, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.U32() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 23, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.U64() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 24, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.F32() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 25, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.F64() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 26, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @CType.Ptr(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 27, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @CType.FuncPtr(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 28, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @CType.Array(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 29, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @CType.Struct(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 30, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @CType.Opaque(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.CType, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 0
  store i8 31, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @PtrCType.__field_get_pointee(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pointee = load i64, ptr %f.ptr, align 8
  ret i64 %pointee
}

define i64 @PtrCType.__field_set_pointee(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PtrCType.__field_get_is_const(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %is_const = load i64, ptr %f.ptr, align 8
  ret i64 %is_const
}

define i64 @PtrCType.__field_set_is_const(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncPtrCType.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @FuncPtrCType.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncPtrCType.__field_get_ret(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %ret = load i64, ptr %f.ptr, align 8
  ret i64 %ret
}

define i64 @FuncPtrCType.__field_set_ret(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncPtrCType.__field_get_is_variadic(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_variadic = load i64, ptr %f.ptr, align 8
  ret i64 %is_variadic
}

define i64 @FuncPtrCType.__field_set_is_variadic(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayCType.__field_get_elem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @ArrayCType.__field_set_elem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayCType.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @ArrayCType.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructCType.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructCType.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructCType.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructCType.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFieldInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CFieldInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFieldInfo.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @CFieldInfo.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFieldInfo.__field_get_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %offset = load i64, ptr %f.ptr, align 8
  ret i64 %offset
}

define i64 @CFieldInfo.__field_set_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @OpaqueCType.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @OpaqueCType.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @TargetTypeInfo.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_long_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %long_size = load i64, ptr %f.ptr, align 8
  ret i64 %long_size
}

define i64 @TargetTypeInfo.__field_set_long_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_long_long_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %long_long_size = load i64, ptr %f.ptr, align 8
  ret i64 %long_long_size
}

define i64 @TargetTypeInfo.__field_set_long_long_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_size_t_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %size_t_size = load i64, ptr %f.ptr, align 8
  ret i64 %size_t_size
}

define i64 @TargetTypeInfo.__field_set_size_t_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_alignment_max(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %alignment_max = load i64, ptr %f.ptr, align 8
  ret i64 %alignment_max
}

define i64 @TargetTypeInfo.__field_set_alignment_max(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_char_is_signed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %char_is_signed = load i64, ptr %f.ptr, align 8
  ret i64 %char_is_signed
}

define i64 @TargetTypeInfo.__field_set_char_is_signed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @target_info_lp64() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 8, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 8, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 8, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 8, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 16, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 1, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define ptr @target_info_llp64() !dbg !6 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 8, ptr %field, align 8, !dbg !7
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 4, ptr %field1, align 8, !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 8, ptr %field2, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 8, ptr %field3, align 8, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 16, ptr %field4, align 8, !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !7
  store i64 1, ptr %field5, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @target_info_ilp32() !dbg !8 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 4, ptr %field, align 8, !dbg !9
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 4, ptr %field1, align 8, !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 8, ptr %field2, align 8, !dbg !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 4, ptr %field3, align 8, !dbg !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !9
  store i64 8, ptr %field4, align 8, !dbg !9
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !9
  store i64 1, ptr %field5, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define ptr @target_info_avr() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 2, ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 4, ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 8, ptr %field2, align 8, !dbg !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 2, ptr %field3, align 8, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 1, ptr %field4, align 8, !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 0, ptr %field5, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

define ptr @target_info_wasm32() !dbg !12 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 4, ptr %field, align 8, !dbg !13
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 4, ptr %field1, align 8, !dbg !13
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 8, ptr %field2, align 8, !dbg !13
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 4, ptr %field3, align 8, !dbg !13
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 8, ptr %field4, align 8, !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !13
  store i64 1, ptr %field5, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13
}

define i64 @c_type_size(ptr %0, ptr %1) !dbg !14 {
entry:
  %t = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %t, align 8, !dbg !13
  %target = alloca ptr, align 8, !dbg !13
  store ptr %1, ptr %target, align 8, !dbg !13
  %t1 = load ptr, ptr %t, align 8, !dbg !13
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !13
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %is.null = icmp eq i64 %v.i64, 0, !dbg !13
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !13

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !13
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr, i32 0, i32 0, !dbg !13
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !13
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !13
  br label %tag.done, !dbg !13

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !13
  br label %tag.done, !dbg !13

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next138
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 %match.val, !dbg !18

match.arm:                                        ; preds = %tag.done
  ret i64 0, !dbg !19

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !19
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !19

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !20

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !20
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !20

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !21

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !21
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !21

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !22

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !22
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !22

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !23

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !23
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !23

match.arm14:                                      ; preds = %match.next13
  ret i64 2, !dbg !24

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !24
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !24

match.arm17:                                      ; preds = %match.next16
  ret i64 2, !dbg !25

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !25
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !25

match.arm20:                                      ; preds = %match.next19
  ret i64 4, !dbg !26

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !26
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !26

match.arm23:                                      ; preds = %match.next22
  ret i64 4, !dbg !27

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !27
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !27

match.arm26:                                      ; preds = %match.next25
  %target29 = load ptr, ptr %target, align 8, !dbg !28
  %v.i6430 = ptrtoint ptr %target29 to i64, !dbg !28
  %s.ptr = inttoptr i64 %v.i6430 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !28
  %long_size = load i64, ptr %field, align 8, !dbg !28
  ret i64 %long_size, !dbg !28

match.next28:                                     ; preds = %match.next25
  %match.cmp32 = icmp eq i64 %tag, 10, !dbg !28
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !28

match.arm31:                                      ; preds = %match.next28
  %target34 = load ptr, ptr %target, align 8, !dbg !29
  %v.i6435 = ptrtoint ptr %target34 to i64, !dbg !29
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !29
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !29
  %long_size38 = load i64, ptr %field37, align 8, !dbg !29
  ret i64 %long_size38, !dbg !29

match.next33:                                     ; preds = %match.next28
  %match.cmp40 = icmp eq i64 %tag, 11, !dbg !29
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !29

match.arm39:                                      ; preds = %match.next33
  %target42 = load ptr, ptr %target, align 8, !dbg !30
  %v.i6443 = ptrtoint ptr %target42 to i64, !dbg !30
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !30
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !30
  %long_long_size = load i64, ptr %field45, align 8, !dbg !30
  ret i64 %long_long_size, !dbg !30

match.next41:                                     ; preds = %match.next33
  %match.cmp47 = icmp eq i64 %tag, 12, !dbg !30
  br i1 %match.cmp47, label %match.arm46, label %match.next48, !dbg !30

match.arm46:                                      ; preds = %match.next41
  %target49 = load ptr, ptr %target, align 8, !dbg !31
  %v.i6450 = ptrtoint ptr %target49 to i64, !dbg !31
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !31
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !31
  %long_long_size53 = load i64, ptr %field52, align 8, !dbg !31
  ret i64 %long_long_size53, !dbg !31

match.next48:                                     ; preds = %match.next41
  %match.cmp55 = icmp eq i64 %tag, 13, !dbg !31
  br i1 %match.cmp55, label %match.arm54, label %match.next56, !dbg !31

match.arm54:                                      ; preds = %match.next48
  ret i64 4, !dbg !32

match.next56:                                     ; preds = %match.next48
  %match.cmp58 = icmp eq i64 %tag, 14, !dbg !32
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !32

match.arm57:                                      ; preds = %match.next56
  ret i64 8, !dbg !33

match.next59:                                     ; preds = %match.next56
  %match.cmp61 = icmp eq i64 %tag, 15, !dbg !33
  br i1 %match.cmp61, label %match.arm60, label %match.next62, !dbg !33

match.arm60:                                      ; preds = %match.next59
  %target63 = load ptr, ptr %target, align 8, !dbg !34
  %v.i6464 = ptrtoint ptr %target63 to i64, !dbg !34
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !34
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 3, !dbg !34
  %size_t_size = load i64, ptr %field66, align 8, !dbg !34
  ret i64 %size_t_size, !dbg !34

match.next62:                                     ; preds = %match.next59
  %match.cmp68 = icmp eq i64 %tag, 16, !dbg !34
  br i1 %match.cmp68, label %match.arm67, label %match.next69, !dbg !34

match.arm67:                                      ; preds = %match.next62
  %target70 = load ptr, ptr %target, align 8, !dbg !35
  %v.i6471 = ptrtoint ptr %target70 to i64, !dbg !35
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !35
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 3, !dbg !35
  %size_t_size74 = load i64, ptr %field73, align 8, !dbg !35
  ret i64 %size_t_size74, !dbg !35

match.next69:                                     ; preds = %match.next62
  %match.cmp76 = icmp eq i64 %tag, 17, !dbg !35
  br i1 %match.cmp76, label %match.arm75, label %match.next77, !dbg !35

match.arm75:                                      ; preds = %match.next69
  ret i64 1, !dbg !36

match.next77:                                     ; preds = %match.next69
  %match.cmp79 = icmp eq i64 %tag, 18, !dbg !36
  br i1 %match.cmp79, label %match.arm78, label %match.next80, !dbg !36

match.arm78:                                      ; preds = %match.next77
  ret i64 2, !dbg !37

match.next80:                                     ; preds = %match.next77
  %match.cmp82 = icmp eq i64 %tag, 19, !dbg !37
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !37

match.arm81:                                      ; preds = %match.next80
  ret i64 4, !dbg !38

match.next83:                                     ; preds = %match.next80
  %match.cmp85 = icmp eq i64 %tag, 20, !dbg !38
  br i1 %match.cmp85, label %match.arm84, label %match.next86, !dbg !38

match.arm84:                                      ; preds = %match.next83
  ret i64 8, !dbg !39

match.next86:                                     ; preds = %match.next83
  %match.cmp88 = icmp eq i64 %tag, 21, !dbg !39
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !39

match.arm87:                                      ; preds = %match.next86
  ret i64 1, !dbg !40

match.next89:                                     ; preds = %match.next86
  %match.cmp91 = icmp eq i64 %tag, 22, !dbg !40
  br i1 %match.cmp91, label %match.arm90, label %match.next92, !dbg !40

match.arm90:                                      ; preds = %match.next89
  ret i64 2, !dbg !41

match.next92:                                     ; preds = %match.next89
  %match.cmp94 = icmp eq i64 %tag, 23, !dbg !41
  br i1 %match.cmp94, label %match.arm93, label %match.next95, !dbg !41

match.arm93:                                      ; preds = %match.next92
  ret i64 4, !dbg !42

match.next95:                                     ; preds = %match.next92
  %match.cmp97 = icmp eq i64 %tag, 24, !dbg !42
  br i1 %match.cmp97, label %match.arm96, label %match.next98, !dbg !42

match.arm96:                                      ; preds = %match.next95
  ret i64 8, !dbg !43

match.next98:                                     ; preds = %match.next95
  %match.cmp100 = icmp eq i64 %tag, 25, !dbg !43
  br i1 %match.cmp100, label %match.arm99, label %match.next101, !dbg !43

match.arm99:                                      ; preds = %match.next98
  ret i64 4, !dbg !44

match.next101:                                    ; preds = %match.next98
  %match.cmp103 = icmp eq i64 %tag, 26, !dbg !44
  br i1 %match.cmp103, label %match.arm102, label %match.next104, !dbg !44

match.arm102:                                     ; preds = %match.next101
  ret i64 8, !dbg !45

match.next104:                                    ; preds = %match.next101
  %match.cmp106 = icmp eq i64 %tag, 27, !dbg !45
  br i1 %match.cmp106, label %match.arm105, label %match.next107, !dbg !45

match.arm105:                                     ; preds = %match.next104
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !45
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2, i32 0, i32 1, !dbg !45
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !45
  %target108 = load ptr, ptr %target, align 8, !dbg !46
  %v.i64109 = ptrtoint ptr %target108 to i64, !dbg !46
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !46
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !46
  %pointer_size = load i64, ptr %field111, align 8, !dbg !46
  ret i64 %pointer_size, !dbg !46

match.next107:                                    ; preds = %match.next104
  %match.cmp113 = icmp eq i64 %tag, 28, !dbg !46
  br i1 %match.cmp113, label %match.arm112, label %match.next114, !dbg !46

match.arm112:                                     ; preds = %match.next107
  %subj.ptr2115 = inttoptr i64 %v.i64 to ptr, !dbg !46
  %pay.ptr116 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2115, i32 0, i32 1, !dbg !46
  %payload117 = load i64, ptr %pay.ptr116, align 8, !dbg !46
  %target118 = load ptr, ptr %target, align 8, !dbg !47
  %v.i64119 = ptrtoint ptr %target118 to i64, !dbg !47
  %s.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !47
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 0, !dbg !47
  %pointer_size122 = load i64, ptr %field121, align 8, !dbg !47
  ret i64 %pointer_size122, !dbg !47

match.next114:                                    ; preds = %match.next107
  %match.cmp124 = icmp eq i64 %tag, 29, !dbg !47
  br i1 %match.cmp124, label %match.arm123, label %match.next125, !dbg !47

match.arm123:                                     ; preds = %match.next114
  %subj.ptr2126 = inttoptr i64 %v.i64 to ptr, !dbg !47
  %pay.ptr127 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2126, i32 0, i32 1, !dbg !47
  %payload128 = load i64, ptr %pay.ptr127, align 8, !dbg !47
  %s.ptr129 = inttoptr i64 %payload128 to ptr, !dbg !48
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr129, i32 0, i32 0, !dbg !48
  %elem = load i64, ptr %field130, align 8, !dbg !48
  %target131 = load ptr, ptr %target, align 8, !dbg !48
  %v.i64132 = ptrtoint ptr %target131 to i64, !dbg !48
  %a.ptr = inttoptr i64 %elem to ptr, !dbg !48
  %a.ptr133 = inttoptr i64 %v.i64132 to ptr, !dbg !48
  %call = call i64 @c_type_size(ptr %a.ptr, ptr %a.ptr133), !dbg !48
  %elem_size = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %elem_size, align 8, !dbg !48
    #dbg_declare(ptr %elem_size, !16, !DIExpression(), !49)
  %s.ptr134 = inttoptr i64 %payload128 to ptr, !dbg !50
  %field135 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr134, i32 0, i32 1, !dbg !50
  %size = load i64, ptr %field135, align 8, !dbg !50
  %mul = mul i64 %call, %size, !dbg !50
  ret i64 %mul, !dbg !50

match.next125:                                    ; preds = %match.next114
  %match.cmp137 = icmp eq i64 %tag, 30, !dbg !50
  br i1 %match.cmp137, label %match.arm136, label %match.next138, !dbg !50

match.arm136:                                     ; preds = %match.next125
  %subj.ptr2139 = inttoptr i64 %v.i64 to ptr, !dbg !50
  %pay.ptr140 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2139, i32 0, i32 1, !dbg !50
  %payload141 = load i64, ptr %pay.ptr140, align 8, !dbg !50
  %target142 = load ptr, ptr %target, align 8, !dbg !51
  %v.i64143 = ptrtoint ptr %target142 to i64, !dbg !51
  %a.ptr144 = inttoptr i64 %payload141 to ptr, !dbg !51
  %a.ptr145 = inttoptr i64 %v.i64143 to ptr, !dbg !51
  %call146 = call i64 @c_struct_size(ptr %a.ptr144, ptr %a.ptr145), !dbg !51
  ret i64 %call146, !dbg !51

match.next138:                                    ; preds = %match.next125
  %match.cmp148 = icmp eq i64 %tag, 31, !dbg !51
  br i1 %match.cmp148, label %match.arm147, label %match.end, !dbg !51

match.arm147:                                     ; preds = %match.next138
  %subj.ptr2149 = inttoptr i64 %v.i64 to ptr, !dbg !51
  %pay.ptr150 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2149, i32 0, i32 1, !dbg !51
  %payload151 = load i64, ptr %pay.ptr150, align 8, !dbg !51
  ret i64 0, !dbg !18
}

define internal i64 @c_struct_size(ptr %0, ptr %1) !dbg !52 {
entry:
  %info = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %info, align 8, !dbg !61
  %target = alloca ptr, align 8, !dbg !61
  store ptr %1, ptr %target, align 8, !dbg !61
  %offset = alloca i64, align 8, !dbg !67
  store i64 0, ptr %offset, align 8, !dbg !67
    #dbg_declare(ptr %offset, !54, !DIExpression(), !68)
  %info1 = load ptr, ptr %info, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !69
  %fields = load i64, ptr %field, align 8, !dbg !69
  %call = call i64 @List.len(i64 %fields), !dbg !69
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69
  br label %for.cond, !dbg !69

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !69
  %cmp = icmp slt i64 %i2, %call, !dbg !69
  br i1 %cmp, label %for.body, label %for.end, !dbg !69

for.body:                                         ; preds = %for.cond
  %info3 = load ptr, ptr %info, align 8, !dbg !70
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !70
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !70
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !70
  %fields7 = load i64, ptr %field6, align 8, !dbg !70
  %i8 = load i64, ptr %i, align 8, !dbg !70
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !70
  %field9 = alloca i64, align 8, !dbg !70
  store i64 %idx, ptr %field9, align 8, !dbg !70
    #dbg_declare(ptr %field9, !55, !DIExpression(), !71)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !72
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !72
  %typ = load i64, ptr %field11, align 8, !dbg !72
  %target12 = load ptr, ptr %target, align 8, !dbg !72
  %v.i6413 = ptrtoint ptr %target12 to i64, !dbg !72
  %a.ptr = inttoptr i64 %typ to ptr, !dbg !72
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !72
  %call15 = call i64 @c_type_align(ptr %a.ptr, ptr %a.ptr14), !dbg !72
  %fa = alloca i64, align 8, !dbg !72
  store i64 %call15, ptr %fa, align 8, !dbg !72
    #dbg_declare(ptr %fa, !56, !DIExpression(), !73)
  %offset16 = load i64, ptr %offset, align 8, !dbg !74
  %rem = srem i64 %offset16, %call15, !dbg !74
  %rem17 = alloca i64, align 8, !dbg !74
  store i64 %rem, ptr %rem17, align 8, !dbg !74
    #dbg_declare(ptr %rem17, !57, !DIExpression(), !75)
  %gt = icmp sgt i64 %rem, 0, !dbg !74
  %gt.i64 = zext i1 %gt to i64, !dbg !74
  %cond = trunc i64 %gt.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !76
  %i.next = add i64 %i.cur, 1, !dbg !76
  store i64 %i.next, ptr %i, align 8, !dbg !76
  br label %for.cond, !dbg !76

for.end:                                          ; preds = %for.cond
  %info29 = load ptr, ptr %info, align 8, !dbg !77
  %v.i6430 = ptrtoint ptr %info29 to i64, !dbg !77
  %target31 = load ptr, ptr %target, align 8, !dbg !77
  %v.i6432 = ptrtoint ptr %target31 to i64, !dbg !77
  %a.ptr33 = inttoptr i64 %v.i6430 to ptr, !dbg !77
  %a.ptr34 = inttoptr i64 %v.i6432 to ptr, !dbg !77
  %call35 = call i64 @c_struct_align(ptr %a.ptr33, ptr %a.ptr34), !dbg !77
  %sa = alloca i64, align 8, !dbg !77
  store i64 %call35, ptr %sa, align 8, !dbg !77
    #dbg_declare(ptr %sa, !59, !DIExpression(), !78)
  %offset36 = load i64, ptr %offset, align 8, !dbg !79
  %rem37 = srem i64 %offset36, %call35, !dbg !79
  %rem2 = alloca i64, align 8, !dbg !79
  store i64 %rem37, ptr %rem2, align 8, !dbg !79
    #dbg_declare(ptr %rem2, !60, !DIExpression(), !80)
  %gt38 = icmp sgt i64 %rem37, 0, !dbg !79
  %gt.i6439 = zext i1 %gt38 to i64, !dbg !79
  %cond40 = trunc i64 %gt.i6439 to i1, !dbg !79
  br i1 %cond40, label %then41, label %else42, !dbg !79

then:                                             ; preds = %for.body
  %offset18 = load i64, ptr %offset, align 8, !dbg !81
  %sub = sub i64 %call15, %rem, !dbg !81
  %add = add i64 %offset18, %sub, !dbg !81
  store i64 %add, ptr %offset, align 8, !dbg !81
  br label %merge, !dbg !81

else:                                             ; preds = %for.body
  br label %merge, !dbg !81

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !81
  %s.ptr19 = inttoptr i64 %idx to ptr, !dbg !82
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !82
  %typ21 = load i64, ptr %field20, align 8, !dbg !82
  %target22 = load ptr, ptr %target, align 8, !dbg !82
  %v.i6423 = ptrtoint ptr %target22 to i64, !dbg !82
  %a.ptr24 = inttoptr i64 %typ21 to ptr, !dbg !82
  %a.ptr25 = inttoptr i64 %v.i6423 to ptr, !dbg !82
  %call26 = call i64 @c_type_size(ptr %a.ptr24, ptr %a.ptr25), !dbg !82
  %fs = alloca i64, align 8, !dbg !82
  store i64 %call26, ptr %fs, align 8, !dbg !82
    #dbg_declare(ptr %fs, !58, !DIExpression(), !83)
  %offset27 = load i64, ptr %offset, align 8, !dbg !76
  %add28 = add i64 %offset27, %call26, !dbg !76
  store i64 %add28, ptr %offset, align 8, !dbg !76
  br label %for.inc, !dbg !76

then41:                                           ; preds = %for.end
  %offset44 = load i64, ptr %offset, align 8, !dbg !84
  %sub45 = sub i64 %call35, %rem37, !dbg !84
  %add46 = add i64 %offset44, %sub45, !dbg !84
  store i64 %add46, ptr %offset, align 8, !dbg !84
  br label %merge43, !dbg !84

else42:                                           ; preds = %for.end
  br label %merge43, !dbg !84

merge43:                                          ; preds = %else42, %then41
  %ifval47 = phi i64 [ %add46, %then41 ], [ 0, %else42 ], !dbg !84
  %offset48 = load i64, ptr %offset, align 8, !dbg !85
  ret i64 %offset48, !dbg !85
}

define i64 @c_type_align(ptr %0, ptr %1) !dbg !86 {
entry:
  %t = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %t, align 8, !dbg !18
  %target = alloca ptr, align 8, !dbg !18
  store ptr %1, ptr %target, align 8, !dbg !18
  %t1 = load ptr, ptr %t, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !18
  %match.res = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res, align 8, !dbg !18
  %is.null = icmp eq i64 %v.i64, 0, !dbg !18
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !18

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !18
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr, i32 0, i32 0, !dbg !18
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !18
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !18
  br label %tag.done, !dbg !18

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !18
  br label %tag.done, !dbg !18

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !18
  %match.cmp = icmp eq i64 %tag, 0, !dbg !18
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !18

match.end:                                        ; preds = %match.next136
  %match.val = load i64, ptr %match.res, align 8, !dbg !87
  ret i64 %match.val, !dbg !87

match.arm:                                        ; preds = %tag.done
  ret i64 1, !dbg !88

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !88
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !88

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !89

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !89
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !89

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !90

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !90
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !90

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !91

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !91
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !91

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !92

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !92
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !92

match.arm14:                                      ; preds = %match.next13
  ret i64 2, !dbg !93

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !93
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !93

match.arm17:                                      ; preds = %match.next16
  ret i64 2, !dbg !94

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !94
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !94

match.arm20:                                      ; preds = %match.next19
  ret i64 4, !dbg !95

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !95
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !95

match.arm23:                                      ; preds = %match.next22
  ret i64 4, !dbg !96

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !96
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !96

match.arm26:                                      ; preds = %match.next25
  %target29 = load ptr, ptr %target, align 8, !dbg !97
  %v.i6430 = ptrtoint ptr %target29 to i64, !dbg !97
  %s.ptr = inttoptr i64 %v.i6430 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !97
  %long_size = load i64, ptr %field, align 8, !dbg !97
  ret i64 %long_size, !dbg !97

match.next28:                                     ; preds = %match.next25
  %match.cmp32 = icmp eq i64 %tag, 10, !dbg !97
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !97

match.arm31:                                      ; preds = %match.next28
  %target34 = load ptr, ptr %target, align 8, !dbg !98
  %v.i6435 = ptrtoint ptr %target34 to i64, !dbg !98
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !98
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !98
  %long_size38 = load i64, ptr %field37, align 8, !dbg !98
  ret i64 %long_size38, !dbg !98

match.next33:                                     ; preds = %match.next28
  %match.cmp40 = icmp eq i64 %tag, 11, !dbg !98
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !98

match.arm39:                                      ; preds = %match.next33
  %target42 = load ptr, ptr %target, align 8, !dbg !99
  %v.i6443 = ptrtoint ptr %target42 to i64, !dbg !99
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !99
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !99
  %long_long_size = load i64, ptr %field45, align 8, !dbg !99
  ret i64 %long_long_size, !dbg !99

match.next41:                                     ; preds = %match.next33
  %match.cmp47 = icmp eq i64 %tag, 12, !dbg !99
  br i1 %match.cmp47, label %match.arm46, label %match.next48, !dbg !99

match.arm46:                                      ; preds = %match.next41
  %target49 = load ptr, ptr %target, align 8, !dbg !100
  %v.i6450 = ptrtoint ptr %target49 to i64, !dbg !100
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !100
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !100
  %long_long_size53 = load i64, ptr %field52, align 8, !dbg !100
  ret i64 %long_long_size53, !dbg !100

match.next48:                                     ; preds = %match.next41
  %match.cmp55 = icmp eq i64 %tag, 13, !dbg !100
  br i1 %match.cmp55, label %match.arm54, label %match.next56, !dbg !100

match.arm54:                                      ; preds = %match.next48
  ret i64 4, !dbg !101

match.next56:                                     ; preds = %match.next48
  %match.cmp58 = icmp eq i64 %tag, 14, !dbg !101
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !101

match.arm57:                                      ; preds = %match.next56
  ret i64 8, !dbg !102

match.next59:                                     ; preds = %match.next56
  %match.cmp61 = icmp eq i64 %tag, 15, !dbg !102
  br i1 %match.cmp61, label %match.arm60, label %match.next62, !dbg !102

match.arm60:                                      ; preds = %match.next59
  %target63 = load ptr, ptr %target, align 8, !dbg !103
  %v.i6464 = ptrtoint ptr %target63 to i64, !dbg !103
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !103
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 3, !dbg !103
  %size_t_size = load i64, ptr %field66, align 8, !dbg !103
  ret i64 %size_t_size, !dbg !103

match.next62:                                     ; preds = %match.next59
  %match.cmp68 = icmp eq i64 %tag, 16, !dbg !103
  br i1 %match.cmp68, label %match.arm67, label %match.next69, !dbg !103

match.arm67:                                      ; preds = %match.next62
  %target70 = load ptr, ptr %target, align 8, !dbg !104
  %v.i6471 = ptrtoint ptr %target70 to i64, !dbg !104
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !104
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 3, !dbg !104
  %size_t_size74 = load i64, ptr %field73, align 8, !dbg !104
  ret i64 %size_t_size74, !dbg !104

match.next69:                                     ; preds = %match.next62
  %match.cmp76 = icmp eq i64 %tag, 17, !dbg !104
  br i1 %match.cmp76, label %match.arm75, label %match.next77, !dbg !104

match.arm75:                                      ; preds = %match.next69
  ret i64 1, !dbg !105

match.next77:                                     ; preds = %match.next69
  %match.cmp79 = icmp eq i64 %tag, 18, !dbg !105
  br i1 %match.cmp79, label %match.arm78, label %match.next80, !dbg !105

match.arm78:                                      ; preds = %match.next77
  ret i64 2, !dbg !106

match.next80:                                     ; preds = %match.next77
  %match.cmp82 = icmp eq i64 %tag, 19, !dbg !106
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !106

match.arm81:                                      ; preds = %match.next80
  ret i64 4, !dbg !107

match.next83:                                     ; preds = %match.next80
  %match.cmp85 = icmp eq i64 %tag, 20, !dbg !107
  br i1 %match.cmp85, label %match.arm84, label %match.next86, !dbg !107

match.arm84:                                      ; preds = %match.next83
  ret i64 8, !dbg !108

match.next86:                                     ; preds = %match.next83
  %match.cmp88 = icmp eq i64 %tag, 21, !dbg !108
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !108

match.arm87:                                      ; preds = %match.next86
  ret i64 1, !dbg !109

match.next89:                                     ; preds = %match.next86
  %match.cmp91 = icmp eq i64 %tag, 22, !dbg !109
  br i1 %match.cmp91, label %match.arm90, label %match.next92, !dbg !109

match.arm90:                                      ; preds = %match.next89
  ret i64 2, !dbg !110

match.next92:                                     ; preds = %match.next89
  %match.cmp94 = icmp eq i64 %tag, 23, !dbg !110
  br i1 %match.cmp94, label %match.arm93, label %match.next95, !dbg !110

match.arm93:                                      ; preds = %match.next92
  ret i64 4, !dbg !111

match.next95:                                     ; preds = %match.next92
  %match.cmp97 = icmp eq i64 %tag, 24, !dbg !111
  br i1 %match.cmp97, label %match.arm96, label %match.next98, !dbg !111

match.arm96:                                      ; preds = %match.next95
  ret i64 8, !dbg !112

match.next98:                                     ; preds = %match.next95
  %match.cmp100 = icmp eq i64 %tag, 25, !dbg !112
  br i1 %match.cmp100, label %match.arm99, label %match.next101, !dbg !112

match.arm99:                                      ; preds = %match.next98
  ret i64 4, !dbg !113

match.next101:                                    ; preds = %match.next98
  %match.cmp103 = icmp eq i64 %tag, 26, !dbg !113
  br i1 %match.cmp103, label %match.arm102, label %match.next104, !dbg !113

match.arm102:                                     ; preds = %match.next101
  ret i64 8, !dbg !114

match.next104:                                    ; preds = %match.next101
  %match.cmp106 = icmp eq i64 %tag, 27, !dbg !114
  br i1 %match.cmp106, label %match.arm105, label %match.next107, !dbg !114

match.arm105:                                     ; preds = %match.next104
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !114
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2, i32 0, i32 1, !dbg !114
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !114
  %target108 = load ptr, ptr %target, align 8, !dbg !115
  %v.i64109 = ptrtoint ptr %target108 to i64, !dbg !115
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !115
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !115
  %pointer_size = load i64, ptr %field111, align 8, !dbg !115
  ret i64 %pointer_size, !dbg !115

match.next107:                                    ; preds = %match.next104
  %match.cmp113 = icmp eq i64 %tag, 28, !dbg !115
  br i1 %match.cmp113, label %match.arm112, label %match.next114, !dbg !115

match.arm112:                                     ; preds = %match.next107
  %subj.ptr2115 = inttoptr i64 %v.i64 to ptr, !dbg !115
  %pay.ptr116 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2115, i32 0, i32 1, !dbg !115
  %payload117 = load i64, ptr %pay.ptr116, align 8, !dbg !115
  %target118 = load ptr, ptr %target, align 8, !dbg !116
  %v.i64119 = ptrtoint ptr %target118 to i64, !dbg !116
  %s.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !116
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 0, !dbg !116
  %pointer_size122 = load i64, ptr %field121, align 8, !dbg !116
  ret i64 %pointer_size122, !dbg !116

match.next114:                                    ; preds = %match.next107
  %match.cmp124 = icmp eq i64 %tag, 29, !dbg !116
  br i1 %match.cmp124, label %match.arm123, label %match.next125, !dbg !116

match.arm123:                                     ; preds = %match.next114
  %subj.ptr2126 = inttoptr i64 %v.i64 to ptr, !dbg !116
  %pay.ptr127 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2126, i32 0, i32 1, !dbg !116
  %payload128 = load i64, ptr %pay.ptr127, align 8, !dbg !116
  %s.ptr129 = inttoptr i64 %payload128 to ptr, !dbg !117
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr129, i32 0, i32 0, !dbg !117
  %elem = load i64, ptr %field130, align 8, !dbg !117
  %target131 = load ptr, ptr %target, align 8, !dbg !117
  %v.i64132 = ptrtoint ptr %target131 to i64, !dbg !117
  %a.ptr = inttoptr i64 %elem to ptr, !dbg !117
  %a.ptr133 = inttoptr i64 %v.i64132 to ptr, !dbg !117
  %call = call i64 @c_type_align(ptr %a.ptr, ptr %a.ptr133), !dbg !117
  ret i64 %call, !dbg !117

match.next125:                                    ; preds = %match.next114
  %match.cmp135 = icmp eq i64 %tag, 30, !dbg !117
  br i1 %match.cmp135, label %match.arm134, label %match.next136, !dbg !117

match.arm134:                                     ; preds = %match.next125
  %subj.ptr2137 = inttoptr i64 %v.i64 to ptr, !dbg !117
  %pay.ptr138 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2137, i32 0, i32 1, !dbg !117
  %payload139 = load i64, ptr %pay.ptr138, align 8, !dbg !117
  %target140 = load ptr, ptr %target, align 8, !dbg !118
  %v.i64141 = ptrtoint ptr %target140 to i64, !dbg !118
  %a.ptr142 = inttoptr i64 %payload139 to ptr, !dbg !118
  %a.ptr143 = inttoptr i64 %v.i64141 to ptr, !dbg !118
  %call144 = call i64 @c_struct_align(ptr %a.ptr142, ptr %a.ptr143), !dbg !118
  ret i64 %call144, !dbg !118

match.next136:                                    ; preds = %match.next125
  %match.cmp146 = icmp eq i64 %tag, 31, !dbg !118
  br i1 %match.cmp146, label %match.arm145, label %match.end, !dbg !118

match.arm145:                                     ; preds = %match.next136
  %subj.ptr2147 = inttoptr i64 %v.i64 to ptr, !dbg !118
  %pay.ptr148 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2147, i32 0, i32 1, !dbg !118
  %payload149 = load i64, ptr %pay.ptr148, align 8, !dbg !118
  ret i64 1, !dbg !87
}

define internal i64 @c_struct_align(ptr %0, ptr %1) !dbg !62 {
entry:
  %info = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %info, align 8, !dbg !87
  %target = alloca ptr, align 8, !dbg !87
  store ptr %1, ptr %target, align 8, !dbg !87
  %max_align = alloca i64, align 8, !dbg !119
  store i64 1, ptr %max_align, align 8, !dbg !119
    #dbg_declare(ptr %max_align, !64, !DIExpression(), !120)
  %info1 = load ptr, ptr %info, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !121
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !121
  %fields = load i64, ptr %field, align 8, !dbg !121
  %call = call i64 @List.len(i64 %fields), !dbg !121
  %i = alloca i64, align 8, !dbg !121
  store i64 0, ptr %i, align 8, !dbg !121
  br label %for.cond, !dbg !121

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !121
  %cmp = icmp slt i64 %i2, %call, !dbg !121
  br i1 %cmp, label %for.body, label %for.end, !dbg !121

for.body:                                         ; preds = %for.cond
  %info3 = load ptr, ptr %info, align 8, !dbg !122
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !122
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !122
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !122
  %fields7 = load i64, ptr %field6, align 8, !dbg !122
  %i8 = load i64, ptr %i, align 8, !dbg !122
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !122
  %field9 = alloca i64, align 8, !dbg !122
  store i64 %idx, ptr %field9, align 8, !dbg !122
    #dbg_declare(ptr %field9, !65, !DIExpression(), !123)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !124
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !124
  %typ = load i64, ptr %field11, align 8, !dbg !124
  %target12 = load ptr, ptr %target, align 8, !dbg !124
  %v.i6413 = ptrtoint ptr %target12 to i64, !dbg !124
  %a.ptr = inttoptr i64 %typ to ptr, !dbg !124
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !124
  %call15 = call i64 @c_type_align(ptr %a.ptr, ptr %a.ptr14), !dbg !124
  %fa = alloca i64, align 8, !dbg !124
  store i64 %call15, ptr %fa, align 8, !dbg !124
    #dbg_declare(ptr %fa, !66, !DIExpression(), !125)
  %max_align16 = load i64, ptr %max_align, align 8, !dbg !124
  %gt = icmp sgt i64 %call15, %max_align16, !dbg !124
  %gt.i64 = zext i1 %gt to i64, !dbg !124
  %cond = trunc i64 %gt.i64 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !126
  %i.next = add i64 %i.cur, 1, !dbg !126
  store i64 %i.next, ptr %i, align 8, !dbg !126
  br label %for.cond, !dbg !126

for.end:                                          ; preds = %for.cond
  %max_align17 = load i64, ptr %max_align, align 8, !dbg !126
  %target18 = load ptr, ptr %target, align 8, !dbg !126
  %v.i6419 = ptrtoint ptr %target18 to i64, !dbg !126
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !126
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !126
  %alignment_max = load i64, ptr %field21, align 8, !dbg !126
  %gt22 = icmp sgt i64 %max_align17, %alignment_max, !dbg !126
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !126
  %cond24 = trunc i64 %gt.i6423 to i1, !dbg !126
  br i1 %cond24, label %then25, label %else26, !dbg !126

then:                                             ; preds = %for.body
  store i64 %call15, ptr %max_align, align 8, !dbg !126
  br label %merge, !dbg !126

else:                                             ; preds = %for.body
  br label %merge, !dbg !126

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !126
  br label %for.inc, !dbg !126

then25:                                           ; preds = %for.end
  %target28 = load ptr, ptr %target, align 8, !dbg !127
  %v.i6429 = ptrtoint ptr %target28 to i64, !dbg !127
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !127
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !127
  %alignment_max32 = load i64, ptr %field31, align 8, !dbg !127
  store i64 %alignment_max32, ptr %max_align, align 8, !dbg !127
  br label %merge27, !dbg !127

else26:                                           ; preds = %for.end
  br label %merge27, !dbg !127

merge27:                                          ; preds = %else26, %then25
  %ifval33 = phi i64 [ %alignment_max32, %then25 ], [ 0, %else26 ], !dbg !127
  %max_align34 = load i64, ptr %max_align, align 8, !dbg !61
  ret i64 %max_align34, !dbg !61
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define ptr @c_type_to_llvm(ptr %0, ptr %1) !dbg !128 {
entry:
  %t = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %t, align 8, !dbg !85
  %target = alloca ptr, align 8, !dbg !85
  store ptr %1, ptr %target, align 8, !dbg !85
  %t1 = load ptr, ptr %t, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !85
  %match.res = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res, align 8, !dbg !85
  %is.null = icmp eq i64 %v.i64, 0, !dbg !85
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !85

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr, i32 0, i32 0, !dbg !85
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !85
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !85
  br label %tag.done, !dbg !85

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !85
  br label %tag.done, !dbg !85

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !85
  %match.cmp = icmp eq i64 %tag, 0, !dbg !85
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !85

match.end:                                        ; preds = %match.next165
  %match.val = load i64, ptr %match.res, align 8, !dbg !131
  %ret.ptr181 = inttoptr i64 %match.val to ptr, !dbg !131
  ret ptr %ret.ptr181, !dbg !131

match.arm:                                        ; preds = %tag.done
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !132

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !132
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !132

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !133

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !133
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !133

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !134

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !134
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !134

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !135

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !135
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !135

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !136

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !136
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !136

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !137

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !137
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !137

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !138

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !138
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !138

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !139

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !139
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !139

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !140

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !140
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !140

match.arm26:                                      ; preds = %match.next25
  %target29 = load ptr, ptr %target, align 8, !dbg !140
  %v.i6430 = ptrtoint ptr %target29 to i64, !dbg !140
  %s.ptr = inttoptr i64 %v.i6430 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !140
  %long_size = load i64, ptr %field, align 8, !dbg !140
  %eq = icmp eq i64 %long_size, 8, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

match.next28:                                     ; preds = %match.next25
  %match.cmp32 = icmp eq i64 %tag, 10, !dbg !141
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !141

then:                                             ; preds = %match.arm26
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !142

else:                                             ; preds = %match.arm26
  br label %merge, !dbg !142

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !141

match.arm31:                                      ; preds = %match.next28
  %target34 = load ptr, ptr %target, align 8, !dbg !141
  %v.i6435 = ptrtoint ptr %target34 to i64, !dbg !141
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !141
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !141
  %long_size38 = load i64, ptr %field37, align 8, !dbg !141
  %eq39 = icmp eq i64 %long_size38, 8, !dbg !141
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !141
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !141
  br i1 %cond41, label %then42, label %else43, !dbg !141

match.next33:                                     ; preds = %match.next28
  %match.cmp46 = icmp eq i64 %tag, 11, !dbg !143
  br i1 %match.cmp46, label %match.arm45, label %match.next47, !dbg !143

then42:                                           ; preds = %match.arm31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !144

else43:                                           ; preds = %match.arm31
  br label %merge44, !dbg !144

merge44:                                          ; preds = %else43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !143

match.arm45:                                      ; preds = %match.next33
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !145

match.next47:                                     ; preds = %match.next33
  %match.cmp49 = icmp eq i64 %tag, 12, !dbg !145
  br i1 %match.cmp49, label %match.arm48, label %match.next50, !dbg !145

match.arm48:                                      ; preds = %match.next47
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !146

match.next50:                                     ; preds = %match.next47
  %match.cmp52 = icmp eq i64 %tag, 13, !dbg !146
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !146

match.arm51:                                      ; preds = %match.next50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !147

match.next53:                                     ; preds = %match.next50
  %match.cmp55 = icmp eq i64 %tag, 14, !dbg !147
  br i1 %match.cmp55, label %match.arm54, label %match.next56, !dbg !147

match.arm54:                                      ; preds = %match.next53
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !148

match.next56:                                     ; preds = %match.next53
  %match.cmp58 = icmp eq i64 %tag, 15, !dbg !148
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !148

match.arm57:                                      ; preds = %match.next56
  %target60 = load ptr, ptr %target, align 8, !dbg !148
  %v.i6461 = ptrtoint ptr %target60 to i64, !dbg !148
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !148
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !148
  %size_t_size = load i64, ptr %field63, align 8, !dbg !148
  %eq64 = icmp eq i64 %size_t_size, 8, !dbg !148
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !148
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !148
  br i1 %cond66, label %then67, label %else68, !dbg !148

match.next59:                                     ; preds = %match.next56
  %match.cmp82 = icmp eq i64 %tag, 16, !dbg !149
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !149

then67:                                           ; preds = %match.arm57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !150

else68:                                           ; preds = %match.arm57
  br label %merge69, !dbg !150

merge69:                                          ; preds = %else68
  %target70 = load ptr, ptr %target, align 8, !dbg !150
  %v.i6471 = ptrtoint ptr %target70 to i64, !dbg !150
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !150
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 3, !dbg !150
  %size_t_size74 = load i64, ptr %field73, align 8, !dbg !150
  %eq75 = icmp eq i64 %size_t_size74, 4, !dbg !150
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !150
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !150
  br i1 %cond77, label %then78, label %else79, !dbg !150

then78:                                           ; preds = %merge69
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !151

else79:                                           ; preds = %merge69
  br label %merge80, !dbg !151

merge80:                                          ; preds = %else79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !149

match.arm81:                                      ; preds = %match.next59
  %target84 = load ptr, ptr %target, align 8, !dbg !149
  %v.i6485 = ptrtoint ptr %target84 to i64, !dbg !149
  %s.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !149
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 3, !dbg !149
  %size_t_size88 = load i64, ptr %field87, align 8, !dbg !149
  %eq89 = icmp eq i64 %size_t_size88, 8, !dbg !149
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !149
  %cond91 = trunc i64 %eq.i6490 to i1, !dbg !149
  br i1 %cond91, label %then92, label %else93, !dbg !149

match.next83:                                     ; preds = %match.next59
  %match.cmp107 = icmp eq i64 %tag, 17, !dbg !152
  br i1 %match.cmp107, label %match.arm106, label %match.next108, !dbg !152

then92:                                           ; preds = %match.arm81
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !153

else93:                                           ; preds = %match.arm81
  br label %merge94, !dbg !153

merge94:                                          ; preds = %else93
  %target95 = load ptr, ptr %target, align 8, !dbg !153
  %v.i6496 = ptrtoint ptr %target95 to i64, !dbg !153
  %s.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !153
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 3, !dbg !153
  %size_t_size99 = load i64, ptr %field98, align 8, !dbg !153
  %eq100 = icmp eq i64 %size_t_size99, 4, !dbg !153
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !153
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !153
  br i1 %cond102, label %then103, label %else104, !dbg !153

then103:                                          ; preds = %merge94
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !154

else104:                                          ; preds = %merge94
  br label %merge105, !dbg !154

merge105:                                         ; preds = %else104
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !152

match.arm106:                                     ; preds = %match.next83
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !155

match.next108:                                    ; preds = %match.next83
  %match.cmp110 = icmp eq i64 %tag, 18, !dbg !155
  br i1 %match.cmp110, label %match.arm109, label %match.next111, !dbg !155

match.arm109:                                     ; preds = %match.next108
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !156

match.next111:                                    ; preds = %match.next108
  %match.cmp113 = icmp eq i64 %tag, 19, !dbg !156
  br i1 %match.cmp113, label %match.arm112, label %match.next114, !dbg !156

match.arm112:                                     ; preds = %match.next111
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !157

match.next114:                                    ; preds = %match.next111
  %match.cmp116 = icmp eq i64 %tag, 20, !dbg !157
  br i1 %match.cmp116, label %match.arm115, label %match.next117, !dbg !157

match.arm115:                                     ; preds = %match.next114
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !158

match.next117:                                    ; preds = %match.next114
  %match.cmp119 = icmp eq i64 %tag, 21, !dbg !158
  br i1 %match.cmp119, label %match.arm118, label %match.next120, !dbg !158

match.arm118:                                     ; preds = %match.next117
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !159

match.next120:                                    ; preds = %match.next117
  %match.cmp122 = icmp eq i64 %tag, 22, !dbg !159
  br i1 %match.cmp122, label %match.arm121, label %match.next123, !dbg !159

match.arm121:                                     ; preds = %match.next120
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !160

match.next123:                                    ; preds = %match.next120
  %match.cmp125 = icmp eq i64 %tag, 23, !dbg !160
  br i1 %match.cmp125, label %match.arm124, label %match.next126, !dbg !160

match.arm124:                                     ; preds = %match.next123
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !161

match.next126:                                    ; preds = %match.next123
  %match.cmp128 = icmp eq i64 %tag, 24, !dbg !161
  br i1 %match.cmp128, label %match.arm127, label %match.next129, !dbg !161

match.arm127:                                     ; preds = %match.next126
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !162

match.next129:                                    ; preds = %match.next126
  %match.cmp131 = icmp eq i64 %tag, 25, !dbg !162
  br i1 %match.cmp131, label %match.arm130, label %match.next132, !dbg !162

match.arm130:                                     ; preds = %match.next129
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !163

match.next132:                                    ; preds = %match.next129
  %match.cmp134 = icmp eq i64 %tag, 26, !dbg !163
  br i1 %match.cmp134, label %match.arm133, label %match.next135, !dbg !163

match.arm133:                                     ; preds = %match.next132
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !164

match.next135:                                    ; preds = %match.next132
  %match.cmp137 = icmp eq i64 %tag, 27, !dbg !164
  br i1 %match.cmp137, label %match.arm136, label %match.next138, !dbg !164

match.arm136:                                     ; preds = %match.next135
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !164
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2, i32 0, i32 1, !dbg !164
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !164
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !165

match.next138:                                    ; preds = %match.next135
  %match.cmp140 = icmp eq i64 %tag, 28, !dbg !165
  br i1 %match.cmp140, label %match.arm139, label %match.next141, !dbg !165

match.arm139:                                     ; preds = %match.next138
  %subj.ptr2142 = inttoptr i64 %v.i64 to ptr, !dbg !165
  %pay.ptr143 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2142, i32 0, i32 1, !dbg !165
  %payload144 = load i64, ptr %pay.ptr143, align 8, !dbg !165
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !166

match.next141:                                    ; preds = %match.next138
  %match.cmp146 = icmp eq i64 %tag, 29, !dbg !166
  br i1 %match.cmp146, label %match.arm145, label %match.next147, !dbg !166

match.arm145:                                     ; preds = %match.next141
  %subj.ptr2148 = inttoptr i64 %v.i64 to ptr, !dbg !166
  %pay.ptr149 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2148, i32 0, i32 1, !dbg !166
  %payload150 = load i64, ptr %pay.ptr149, align 8, !dbg !166
  %s.ptr151 = inttoptr i64 %payload150 to ptr, !dbg !167
  %field152 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr151, i32 0, i32 0, !dbg !167
  %elem = load i64, ptr %field152, align 8, !dbg !167
  %target153 = load ptr, ptr %target, align 8, !dbg !167
  %v.i64154 = ptrtoint ptr %target153 to i64, !dbg !167
  %a.ptr = inttoptr i64 %elem to ptr, !dbg !167
  %a.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !167
  %call = call ptr @c_type_to_llvm(ptr %a.ptr, ptr %a.ptr155), !dbg !167
  %r.nat = ptrtoint ptr %call to i64, !dbg !167
  %elem_ll = alloca i64, align 8, !dbg !167
  store i64 %r.nat, ptr %elem_ll, align 8, !dbg !167
    #dbg_declare(ptr %elem_ll, !130, !DIExpression(), !168)
  %field156 = call i64 @ArrayCType.__field_get_size(i64 %payload150), !dbg !169
  %istr = call ptr @__vela_i64_to_string(i64 %field156), !dbg !169
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !169
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !169
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !169
  %concat157 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !169
  %concat.i64158 = ptrtoint ptr %concat157 to i64, !dbg !169
  %concat159 = call ptr @__vela_string_concat(i64 %concat.i64158, i64 %r.nat), !dbg !169
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !169
  %concat161 = call ptr @__vela_string_concat(i64 %concat.i64160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !169
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !169
  %ret.ptr = inttoptr i64 %concat.i64162 to ptr, !dbg !169
  ret ptr %ret.ptr, !dbg !169

match.next147:                                    ; preds = %match.next141
  %match.cmp164 = icmp eq i64 %tag, 30, !dbg !169
  br i1 %match.cmp164, label %match.arm163, label %match.next165, !dbg !169

match.arm163:                                     ; preds = %match.next147
  %subj.ptr2166 = inttoptr i64 %v.i64 to ptr, !dbg !169
  %pay.ptr167 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2166, i32 0, i32 1, !dbg !169
  %payload168 = load i64, ptr %pay.ptr167, align 8, !dbg !169
  %target169 = load ptr, ptr %target, align 8, !dbg !170
  %v.i64170 = ptrtoint ptr %target169 to i64, !dbg !170
  %a.ptr171 = inttoptr i64 %payload168 to ptr, !dbg !170
  %a.ptr172 = inttoptr i64 %v.i64170 to ptr, !dbg !170
  %call173 = call ptr @c_struct_to_llvm(ptr %a.ptr171, ptr %a.ptr172), !dbg !170
  %r.nat174 = ptrtoint ptr %call173 to i64, !dbg !170
  %ret.ptr175 = inttoptr i64 %r.nat174 to ptr, !dbg !170
  ret ptr %ret.ptr175, !dbg !170

match.next165:                                    ; preds = %match.next147
  %match.cmp177 = icmp eq i64 %tag, 31, !dbg !170
  br i1 %match.cmp177, label %match.arm176, label %match.end, !dbg !170

match.arm176:                                     ; preds = %match.next165
  %subj.ptr2178 = inttoptr i64 %v.i64 to ptr, !dbg !170
  %pay.ptr179 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2178, i32 0, i32 1, !dbg !170
  %payload180 = load i64, ptr %pay.ptr179, align 8, !dbg !170
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !131
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @c_struct_to_llvm(ptr %0, ptr %1) !dbg !171 {
entry:
  %info = alloca ptr, align 8, !dbg !131
  store ptr %0, ptr %info, align 8, !dbg !131
  %target = alloca ptr, align 8, !dbg !131
  store ptr %1, ptr %target, align 8, !dbg !131
  %lb = alloca i64, align 8, !dbg !178
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !178
    #dbg_declare(ptr %lb, !173, !DIExpression(), !179)
  %rb = alloca i64, align 8, !dbg !180
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !180
    #dbg_declare(ptr %rb, !174, !DIExpression(), !181)
  %parts = alloca ptr, align 8, !dbg !182
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %parts, align 8, !dbg !182
    #dbg_declare(ptr %parts, !175, !DIExpression(), !183)
  %info1 = load ptr, ptr %info, align 8, !dbg !184
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !184
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !184
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !184
  %fields = load i64, ptr %field, align 8, !dbg !184
  %call = call i64 @List.len(i64 %fields), !dbg !184
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184
  br label %for.cond, !dbg !184

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !184
  %cmp = icmp slt i64 %i2, %call, !dbg !184
  br i1 %cmp, label %for.body, label %for.end, !dbg !184

for.body:                                         ; preds = %for.cond
  %info3 = load ptr, ptr %info, align 8, !dbg !185
  %v.i644 = ptrtoint ptr %info3 to i64, !dbg !185
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !185
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !185
  %fields7 = load i64, ptr %field6, align 8, !dbg !185
  %i8 = load i64, ptr %i, align 8, !dbg !185
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !185
  %field9 = alloca i64, align 8, !dbg !185
  store i64 %idx, ptr %field9, align 8, !dbg !185
    #dbg_declare(ptr %field9, !176, !DIExpression(), !186)
  %i10 = load i64, ptr %i, align 8, !dbg !185
  %gt = icmp sgt i64 %i10, 0, !dbg !185
  %gt.i64 = zext i1 %gt to i64, !dbg !185
  %cond = trunc i64 %gt.i64 to i1, !dbg !185
  br i1 %cond, label %then, label %else, !dbg !185

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !187
  %i.next = add i64 %i.cur, 1, !dbg !187
  store i64 %i.next, ptr %i, align 8, !dbg !187
  br label %for.cond, !dbg !187

for.end:                                          ; preds = %for.cond
  %concat21 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !188
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !188
  %parts23 = load ptr, ptr %parts, align 8, !dbg !188
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6422, ptr %parts23), !dbg !188
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !188
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !188
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !188
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !188
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !188
  %ret.ptr = inttoptr i64 %concat.i6429 to ptr, !dbg !188
  ret ptr %ret.ptr, !dbg !188

then:                                             ; preds = %for.body
  %parts11 = load ptr, ptr %parts, align 8, !dbg !189
  %concat = call ptr @__vela_string_concat(ptr %parts11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !189
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !189
  store i64 %concat.i64, ptr %parts, align 8, !dbg !189
  br label %merge, !dbg !189

else:                                             ; preds = %for.body
  br label %merge, !dbg !189

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !189
  %s.ptr12 = inttoptr i64 %idx to ptr, !dbg !190
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !190
  %typ = load i64, ptr %field13, align 8, !dbg !190
  %target14 = load ptr, ptr %target, align 8, !dbg !190
  %v.i6415 = ptrtoint ptr %target14 to i64, !dbg !190
  %a.ptr = inttoptr i64 %typ to ptr, !dbg !190
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !190
  %call17 = call ptr @c_type_to_llvm(ptr %a.ptr, ptr %a.ptr16), !dbg !190
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !190
  %ft = alloca i64, align 8, !dbg !190
  store i64 %r.nat, ptr %ft, align 8, !dbg !190
    #dbg_declare(ptr %ft, !177, !DIExpression(), !191)
  %parts18 = load ptr, ptr %parts, align 8, !dbg !187
  %concat19 = call ptr @__vela_string_concat(ptr %parts18, i64 %r.nat), !dbg !187
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !187
  store i64 %concat.i6420, ptr %parts, align 8, !dbg !187
  br label %for.inc, !dbg !187
}

define i64 @vela_type_name_to_c_tag(ptr %0) !dbg !192 {
entry:
  %name = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %name, align 8, !dbg !188
  %name1 = load ptr, ptr %name, align 8, !dbg !188
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !188
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !188
  %cond = trunc i64 %streq to i1, !dbg !188
  br i1 %cond, label %then, label %else, !dbg !188

then:                                             ; preds = %entry
  ret i64 0, !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !193
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !193
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !193
  %cond5 = trunc i64 %streq4 to i1, !dbg !193
  br i1 %cond5, label %then6, label %else7, !dbg !193

then6:                                            ; preds = %merge
  ret i64 1, !dbg !194

else7:                                            ; preds = %merge
  br label %merge8, !dbg !194

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !194
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !194
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !194
  %cond12 = trunc i64 %streq11 to i1, !dbg !194
  br i1 %cond12, label %then13, label %else14, !dbg !194

then13:                                           ; preds = %merge8
  ret i64 17, !dbg !195

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !195

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !195
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !195
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !195
  %cond19 = trunc i64 %streq18 to i1, !dbg !195
  br i1 %cond19, label %then20, label %else21, !dbg !195

then20:                                           ; preds = %merge15
  ret i64 21, !dbg !196

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !196

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !196
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !196
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !196
  %cond26 = trunc i64 %streq25 to i1, !dbg !196
  br i1 %cond26, label %then27, label %else28, !dbg !196

then27:                                           ; preds = %merge22
  ret i64 18, !dbg !197

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !197

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !197
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !197
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !197
  %cond33 = trunc i64 %streq32 to i1, !dbg !197
  br i1 %cond33, label %then34, label %else35, !dbg !197

then34:                                           ; preds = %merge29
  ret i64 22, !dbg !198

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !198

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !198
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !198
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !198
  %cond40 = trunc i64 %streq39 to i1, !dbg !198
  br i1 %cond40, label %then41, label %else42, !dbg !198

then41:                                           ; preds = %merge36
  ret i64 19, !dbg !199

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !199

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !199
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !199
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !199
  %cond47 = trunc i64 %streq46 to i1, !dbg !199
  br i1 %cond47, label %then48, label %else49, !dbg !199

then48:                                           ; preds = %merge43
  ret i64 23, !dbg !200

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !200

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !200
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !200
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !200
  %cond54 = trunc i64 %streq53 to i1, !dbg !200
  br i1 %cond54, label %then55, label %else56, !dbg !200

then55:                                           ; preds = %merge50
  ret i64 20, !dbg !201

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !201

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !201
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !201
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !201
  %cond61 = trunc i64 %streq60 to i1, !dbg !201
  br i1 %cond61, label %then62, label %else63, !dbg !201

then62:                                           ; preds = %merge57
  ret i64 24, !dbg !202

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !202

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !202
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !202
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !202
  %cond68 = trunc i64 %streq67 to i1, !dbg !202
  br i1 %cond68, label %then69, label %else70, !dbg !202

then69:                                           ; preds = %merge64
  ret i64 25, !dbg !203

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !203

merge71:                                          ; preds = %else70
  %name72 = load ptr, ptr %name, align 8, !dbg !203
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !203
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !203
  %cond75 = trunc i64 %streq74 to i1, !dbg !203
  br i1 %cond75, label %then76, label %else77, !dbg !203

then76:                                           ; preds = %merge71
  ret i64 26, !dbg !204

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !204

merge78:                                          ; preds = %else77
  ret i64 -1, !dbg !205
}

declare i64 @str_eq(ptr, ptr)

define ptr @vela_type_name_to_c(ptr %0) !dbg !206 {
entry:
  %name = alloca ptr, align 8, !dbg !205
  store ptr %0, ptr %name, align 8, !dbg !205
  %name1 = load ptr, ptr %name, align 8, !dbg !205
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !205
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !205
  %cond = trunc i64 %streq to i1, !dbg !205
  br i1 %cond, label %then, label %else, !dbg !205

then:                                             ; preds = %entry
  %enum.ptr = call ptr @CType.Void(), !dbg !207
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !207
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !207
  ret ptr %ret.ptr, !dbg !207

else:                                             ; preds = %entry
  br label %merge, !dbg !207

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !207
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !207
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !207
  %cond5 = trunc i64 %streq4 to i1, !dbg !207
  br i1 %cond5, label %then6, label %else7, !dbg !207

then6:                                            ; preds = %merge
  %enum.ptr9 = call ptr @CType.Bool(), !dbg !208
  %enum.i6410 = ptrtoint ptr %enum.ptr9 to i64, !dbg !208
  %ret.ptr11 = inttoptr i64 %enum.i6410 to ptr, !dbg !208
  ret ptr %ret.ptr11, !dbg !208

else7:                                            ; preds = %merge
  br label %merge8, !dbg !208

merge8:                                           ; preds = %else7
  %name12 = load ptr, ptr %name, align 8, !dbg !208
  %v.i6413 = ptrtoint ptr %name12 to i64, !dbg !208
  %streq14 = call i64 @str_eq(i64 %v.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !208
  %cond15 = trunc i64 %streq14 to i1, !dbg !208
  br i1 %cond15, label %then16, label %else17, !dbg !208

then16:                                           ; preds = %merge8
  %enum.ptr19 = call ptr @CType.I8(), !dbg !209
  %enum.i6420 = ptrtoint ptr %enum.ptr19 to i64, !dbg !209
  %ret.ptr21 = inttoptr i64 %enum.i6420 to ptr, !dbg !209
  ret ptr %ret.ptr21, !dbg !209

else17:                                           ; preds = %merge8
  br label %merge18, !dbg !209

merge18:                                          ; preds = %else17
  %name22 = load ptr, ptr %name, align 8, !dbg !209
  %v.i6423 = ptrtoint ptr %name22 to i64, !dbg !209
  %streq24 = call i64 @str_eq(i64 %v.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !209
  %cond25 = trunc i64 %streq24 to i1, !dbg !209
  br i1 %cond25, label %then26, label %else27, !dbg !209

then26:                                           ; preds = %merge18
  %enum.ptr29 = call ptr @CType.U8(), !dbg !210
  %enum.i6430 = ptrtoint ptr %enum.ptr29 to i64, !dbg !210
  %ret.ptr31 = inttoptr i64 %enum.i6430 to ptr, !dbg !210
  ret ptr %ret.ptr31, !dbg !210

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !210

merge28:                                          ; preds = %else27
  %name32 = load ptr, ptr %name, align 8, !dbg !210
  %v.i6433 = ptrtoint ptr %name32 to i64, !dbg !210
  %streq34 = call i64 @str_eq(i64 %v.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !210
  %cond35 = trunc i64 %streq34 to i1, !dbg !210
  br i1 %cond35, label %then36, label %else37, !dbg !210

then36:                                           ; preds = %merge28
  %enum.ptr39 = call ptr @CType.I16(), !dbg !211
  %enum.i6440 = ptrtoint ptr %enum.ptr39 to i64, !dbg !211
  %ret.ptr41 = inttoptr i64 %enum.i6440 to ptr, !dbg !211
  ret ptr %ret.ptr41, !dbg !211

else37:                                           ; preds = %merge28
  br label %merge38, !dbg !211

merge38:                                          ; preds = %else37
  %name42 = load ptr, ptr %name, align 8, !dbg !211
  %v.i6443 = ptrtoint ptr %name42 to i64, !dbg !211
  %streq44 = call i64 @str_eq(i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !211
  %cond45 = trunc i64 %streq44 to i1, !dbg !211
  br i1 %cond45, label %then46, label %else47, !dbg !211

then46:                                           ; preds = %merge38
  %enum.ptr49 = call ptr @CType.U16(), !dbg !212
  %enum.i6450 = ptrtoint ptr %enum.ptr49 to i64, !dbg !212
  %ret.ptr51 = inttoptr i64 %enum.i6450 to ptr, !dbg !212
  ret ptr %ret.ptr51, !dbg !212

else47:                                           ; preds = %merge38
  br label %merge48, !dbg !212

merge48:                                          ; preds = %else47
  %name52 = load ptr, ptr %name, align 8, !dbg !212
  %v.i6453 = ptrtoint ptr %name52 to i64, !dbg !212
  %streq54 = call i64 @str_eq(i64 %v.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !212
  %cond55 = trunc i64 %streq54 to i1, !dbg !212
  br i1 %cond55, label %then56, label %else57, !dbg !212

then56:                                           ; preds = %merge48
  %enum.ptr59 = call ptr @CType.I32(), !dbg !213
  %enum.i6460 = ptrtoint ptr %enum.ptr59 to i64, !dbg !213
  %ret.ptr61 = inttoptr i64 %enum.i6460 to ptr, !dbg !213
  ret ptr %ret.ptr61, !dbg !213

else57:                                           ; preds = %merge48
  br label %merge58, !dbg !213

merge58:                                          ; preds = %else57
  %name62 = load ptr, ptr %name, align 8, !dbg !213
  %v.i6463 = ptrtoint ptr %name62 to i64, !dbg !213
  %streq64 = call i64 @str_eq(i64 %v.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !213
  %cond65 = trunc i64 %streq64 to i1, !dbg !213
  br i1 %cond65, label %then66, label %else67, !dbg !213

then66:                                           ; preds = %merge58
  %enum.ptr69 = call ptr @CType.U32(), !dbg !214
  %enum.i6470 = ptrtoint ptr %enum.ptr69 to i64, !dbg !214
  %ret.ptr71 = inttoptr i64 %enum.i6470 to ptr, !dbg !214
  ret ptr %ret.ptr71, !dbg !214

else67:                                           ; preds = %merge58
  br label %merge68, !dbg !214

merge68:                                          ; preds = %else67
  %name72 = load ptr, ptr %name, align 8, !dbg !214
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !214
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !214
  %cond75 = trunc i64 %streq74 to i1, !dbg !214
  br i1 %cond75, label %then76, label %else77, !dbg !214

then76:                                           ; preds = %merge68
  %enum.ptr79 = call ptr @CType.I64(), !dbg !215
  %enum.i6480 = ptrtoint ptr %enum.ptr79 to i64, !dbg !215
  %ret.ptr81 = inttoptr i64 %enum.i6480 to ptr, !dbg !215
  ret ptr %ret.ptr81, !dbg !215

else77:                                           ; preds = %merge68
  br label %merge78, !dbg !215

merge78:                                          ; preds = %else77
  %name82 = load ptr, ptr %name, align 8, !dbg !215
  %v.i6483 = ptrtoint ptr %name82 to i64, !dbg !215
  %streq84 = call i64 @str_eq(i64 %v.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !215
  %cond85 = trunc i64 %streq84 to i1, !dbg !215
  br i1 %cond85, label %then86, label %else87, !dbg !215

then86:                                           ; preds = %merge78
  %enum.ptr89 = call ptr @CType.U64(), !dbg !216
  %enum.i6490 = ptrtoint ptr %enum.ptr89 to i64, !dbg !216
  %ret.ptr91 = inttoptr i64 %enum.i6490 to ptr, !dbg !216
  ret ptr %ret.ptr91, !dbg !216

else87:                                           ; preds = %merge78
  br label %merge88, !dbg !216

merge88:                                          ; preds = %else87
  %name92 = load ptr, ptr %name, align 8, !dbg !216
  %v.i6493 = ptrtoint ptr %name92 to i64, !dbg !216
  %streq94 = call i64 @str_eq(i64 %v.i6493, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !216
  %cond95 = trunc i64 %streq94 to i1, !dbg !216
  br i1 %cond95, label %then96, label %else97, !dbg !216

then96:                                           ; preds = %merge88
  %enum.ptr99 = call ptr @CType.F32(), !dbg !217
  %enum.i64100 = ptrtoint ptr %enum.ptr99 to i64, !dbg !217
  %ret.ptr101 = inttoptr i64 %enum.i64100 to ptr, !dbg !217
  ret ptr %ret.ptr101, !dbg !217

else97:                                           ; preds = %merge88
  br label %merge98, !dbg !217

merge98:                                          ; preds = %else97
  %name102 = load ptr, ptr %name, align 8, !dbg !217
  %v.i64103 = ptrtoint ptr %name102 to i64, !dbg !217
  %streq104 = call i64 @str_eq(i64 %v.i64103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !217
  %cond105 = trunc i64 %streq104 to i1, !dbg !217
  br i1 %cond105, label %then106, label %else107, !dbg !217

then106:                                          ; preds = %merge98
  %enum.ptr109 = call ptr @CType.F64(), !dbg !218
  %enum.i64110 = ptrtoint ptr %enum.ptr109 to i64, !dbg !218
  %ret.ptr111 = inttoptr i64 %enum.i64110 to ptr, !dbg !218
  ret ptr %ret.ptr111, !dbg !218

else107:                                          ; preds = %merge98
  br label %merge108, !dbg !218

merge108:                                         ; preds = %else107
  %name112 = load ptr, ptr %name, align 8, !dbg !218
  %v.i64113 = ptrtoint ptr %name112 to i64, !dbg !218
  %streq114 = call i64 @str_eq(i64 %v.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !218
  %cond115 = trunc i64 %streq114 to i1, !dbg !218
  br i1 %cond115, label %then116, label %else117, !dbg !218

then116:                                          ; preds = %merge108
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !219
  %enum.ptr119 = call ptr @CType.Char(), !dbg !219
  %enum.i64120 = ptrtoint ptr %enum.ptr119 to i64, !dbg !219
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !219
  store i64 %enum.i64120, ptr %field, align 8, !dbg !219
  %field121 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !219
  store i64 1, ptr %field121, align 8, !dbg !219
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !219
  %enum.ptr122 = call ptr @CType.Ptr(i64 %struct.i64), !dbg !219
  %enum.i64123 = ptrtoint ptr %enum.ptr122 to i64, !dbg !219
  %ret.ptr124 = inttoptr i64 %enum.i64123 to ptr, !dbg !219
  ret ptr %ret.ptr124, !dbg !219

else117:                                          ; preds = %merge108
  br label %merge118, !dbg !219

merge118:                                         ; preds = %else117
  %struct125 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !220
  %name126 = load ptr, ptr %name, align 8, !dbg !220
  %v.i64127 = ptrtoint ptr %name126 to i64, !dbg !220
  %field128 = getelementptr inbounds nuw { i64 }, ptr %struct125, i32 0, i32 0, !dbg !220
  store i64 %v.i64127, ptr %field128, align 8, !dbg !220
  %struct.i64129 = ptrtoint ptr %struct125 to i64, !dbg !220
  %enum.ptr130 = call ptr @CType.Opaque(i64 %struct.i64129), !dbg !220
  %enum.i64131 = ptrtoint ptr %enum.ptr130 to i64, !dbg !220
  %ret.ptr132 = inttoptr i64 %enum.i64131 to ptr, !dbg !220
  ret ptr %ret.ptr132, !dbg !220
}

define i1 @c_type_is_integer(ptr %0) !dbg !221 {
entry:
  %t = alloca ptr, align 8, !dbg !220
  store ptr %0, ptr %t, align 8, !dbg !220
  %t1 = load ptr, ptr %t, align 8, !dbg !220
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !220
  %match.res = alloca i64, align 8, !dbg !220
  store i64 0, ptr %match.res, align 8, !dbg !220
  %is.null = icmp eq i64 %v.i64, 0, !dbg !220
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !220

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !220
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr, i32 0, i32 0, !dbg !220
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !220
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !220
  br label %tag.done, !dbg !220

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !220
  br label %tag.done, !dbg !220

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !220
  %match.cmp = icmp eq i64 %tag, 1, !dbg !220
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !220

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !222
  %r.i1 = trunc i64 %match.val to i1, !dbg !222
  ret i1 %r.i1, !dbg !222

match.arm:                                        ; preds = %tag.done
  ret i1 true, !dbg !223

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !223
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !223

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !224

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !224
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !224

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !225

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 4, !dbg !225
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !225

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !226

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 5, !dbg !226
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !226

match.arm11:                                      ; preds = %match.next10
  ret i1 true, !dbg !227

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 6, !dbg !227
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !227

match.arm14:                                      ; preds = %match.next13
  ret i1 true, !dbg !228

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 7, !dbg !228
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !228

match.arm17:                                      ; preds = %match.next16
  ret i1 true, !dbg !229

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 8, !dbg !229
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !229

match.arm20:                                      ; preds = %match.next19
  ret i1 true, !dbg !230

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 9, !dbg !230
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !230

match.arm23:                                      ; preds = %match.next22
  ret i1 true, !dbg !231

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 10, !dbg !231
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !231

match.arm26:                                      ; preds = %match.next25
  ret i1 true, !dbg !232

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 11, !dbg !232
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !232

match.arm29:                                      ; preds = %match.next28
  ret i1 true, !dbg !233

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 12, !dbg !233
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !233

match.arm32:                                      ; preds = %match.next31
  ret i1 true, !dbg !234

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 15, !dbg !234
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !234

match.arm35:                                      ; preds = %match.next34
  ret i1 true, !dbg !235

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 16, !dbg !235
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !235

match.arm38:                                      ; preds = %match.next37
  ret i1 true, !dbg !236

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 17, !dbg !236
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !236

match.arm41:                                      ; preds = %match.next40
  ret i1 true, !dbg !237

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 18, !dbg !237
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !237

match.arm44:                                      ; preds = %match.next43
  ret i1 true, !dbg !238

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 19, !dbg !238
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !238

match.arm47:                                      ; preds = %match.next46
  ret i1 true, !dbg !239

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 20, !dbg !239
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !239

match.arm50:                                      ; preds = %match.next49
  ret i1 true, !dbg !240

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 21, !dbg !240
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !240

match.arm53:                                      ; preds = %match.next52
  ret i1 true, !dbg !241

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 22, !dbg !241
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !241

match.arm56:                                      ; preds = %match.next55
  ret i1 true, !dbg !242

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 23, !dbg !242
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !242

match.arm59:                                      ; preds = %match.next58
  ret i1 true, !dbg !243

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 24, !dbg !243
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !243

match.arm62:                                      ; preds = %match.next61
  ret i1 true, !dbg !244

match.next64:                                     ; preds = %match.next61
  br label %match.arm65, !dbg !244

match.arm65:                                      ; preds = %match.next64
  ret i1 false, !dbg !222
}

define i1 @c_type_is_float(ptr %0) !dbg !245 {
entry:
  %t = alloca ptr, align 8, !dbg !222
  store ptr %0, ptr %t, align 8, !dbg !222
  %t1 = load ptr, ptr %t, align 8, !dbg !222
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !222
  %match.res = alloca i64, align 8, !dbg !222
  store i64 0, ptr %match.res, align 8, !dbg !222
  %is.null = icmp eq i64 %v.i64, 0, !dbg !222
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !222

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !222
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr, i32 0, i32 0, !dbg !222
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !222
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !222
  br label %tag.done, !dbg !222

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !222
  br label %tag.done, !dbg !222

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !222
  %match.cmp = icmp eq i64 %tag, 13, !dbg !222
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !222

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !246
  %r.i1 = trunc i64 %match.val to i1, !dbg !246
  ret i1 %r.i1, !dbg !246

match.arm:                                        ; preds = %tag.done
  ret i1 true, !dbg !247

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 14, !dbg !247
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !247

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !248

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 25, !dbg !248
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !248

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !249

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 26, !dbg !249
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !249

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !250

match.next10:                                     ; preds = %match.next7
  br label %match.arm11, !dbg !250

match.arm11:                                      ; preds = %match.next10
  ret i1 false, !dbg !246
}

define i1 @c_type_is_pointer(ptr %0) !dbg !251 {
entry:
  %t = alloca ptr, align 8, !dbg !246
  store ptr %0, ptr %t, align 8, !dbg !246
  %t1 = load ptr, ptr %t, align 8, !dbg !246
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !246
  %match.res = alloca i64, align 8, !dbg !246
  store i64 0, ptr %match.res, align 8, !dbg !246
  %is.null = icmp eq i64 %v.i64, 0, !dbg !246
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !246

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !246
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr, i32 0, i32 0, !dbg !246
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !246
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !246
  br label %tag.done, !dbg !246

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !246
  br label %tag.done, !dbg !246

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !246
  %match.cmp = icmp eq i64 %tag, 27, !dbg !246
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !246

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !252
  %r.i1 = trunc i64 %match.val to i1, !dbg !252
  ret i1 %r.i1, !dbg !252

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !246
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2, i32 0, i32 1, !dbg !246
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !246
  ret i1 true, !dbg !253

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 28, !dbg !253
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !253

match.arm2:                                       ; preds = %match.next
  %subj.ptr25 = inttoptr i64 %v.i64 to ptr, !dbg !253
  %pay.ptr6 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr25, i32 0, i32 1, !dbg !253
  %payload7 = load i64, ptr %pay.ptr6, align 8, !dbg !253
  ret i1 true, !dbg !254

match.next4:                                      ; preds = %match.next
  br label %match.arm8, !dbg !254

match.arm8:                                       ; preds = %match.next4
  ret i1 false, !dbg !252
}

define i1 @c_type_is_signed(ptr %0, ptr %1) !dbg !255 {
entry:
  %t = alloca ptr, align 8, !dbg !252
  store ptr %0, ptr %t, align 8, !dbg !252
  %target = alloca ptr, align 8, !dbg !252
  store ptr %1, ptr %target, align 8, !dbg !252
  %t1 = load ptr, ptr %t, align 8, !dbg !252
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !252
  %match.res = alloca i64, align 8, !dbg !252
  store i64 0, ptr %match.res, align 8, !dbg !252
  %is.null = icmp eq i64 %v.i64, 0, !dbg !252
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !252

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !252
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr, i32 0, i32 0, !dbg !252
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !252
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !252
  br label %tag.done, !dbg !252

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !252
  br label %tag.done, !dbg !252

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !252
  %match.cmp = icmp eq i64 %tag, 2, !dbg !252
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !252

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !256
  %r.i147 = trunc i64 %match.val to i1, !dbg !256
  ret i1 %r.i147, !dbg !256

match.arm:                                        ; preds = %tag.done
  %target2 = load ptr, ptr %target, align 8, !dbg !257
  %v.i643 = ptrtoint ptr %target2 to i64, !dbg !257
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !257
  %char_is_signed = load i64, ptr %field, align 8, !dbg !257
  %r.i1 = trunc i64 %char_is_signed to i1, !dbg !257
  ret i1 %r.i1, !dbg !257

match.next:                                       ; preds = %tag.done
  %match.cmp5 = icmp eq i64 %tag, 3, !dbg !257
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !257

match.arm4:                                       ; preds = %match.next
  ret i1 true, !dbg !258

match.next6:                                      ; preds = %match.next
  %match.cmp8 = icmp eq i64 %tag, 5, !dbg !258
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !258

match.arm7:                                       ; preds = %match.next6
  ret i1 true, !dbg !259

match.next9:                                      ; preds = %match.next6
  %match.cmp11 = icmp eq i64 %tag, 7, !dbg !259
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !259

match.arm10:                                      ; preds = %match.next9
  ret i1 true, !dbg !260

match.next12:                                     ; preds = %match.next9
  %match.cmp14 = icmp eq i64 %tag, 9, !dbg !260
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !260

match.arm13:                                      ; preds = %match.next12
  ret i1 true, !dbg !261

match.next15:                                     ; preds = %match.next12
  %match.cmp17 = icmp eq i64 %tag, 11, !dbg !261
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !261

match.arm16:                                      ; preds = %match.next15
  ret i1 true, !dbg !262

match.next18:                                     ; preds = %match.next15
  %match.cmp20 = icmp eq i64 %tag, 16, !dbg !262
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !262

match.arm19:                                      ; preds = %match.next18
  ret i1 true, !dbg !263

match.next21:                                     ; preds = %match.next18
  %match.cmp23 = icmp eq i64 %tag, 17, !dbg !263
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !263

match.arm22:                                      ; preds = %match.next21
  ret i1 true, !dbg !264

match.next24:                                     ; preds = %match.next21
  %match.cmp26 = icmp eq i64 %tag, 18, !dbg !264
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !264

match.arm25:                                      ; preds = %match.next24
  ret i1 true, !dbg !265

match.next27:                                     ; preds = %match.next24
  %match.cmp29 = icmp eq i64 %tag, 19, !dbg !265
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !265

match.arm28:                                      ; preds = %match.next27
  ret i1 true, !dbg !266

match.next30:                                     ; preds = %match.next27
  %match.cmp32 = icmp eq i64 %tag, 20, !dbg !266
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !266

match.arm31:                                      ; preds = %match.next30
  ret i1 true, !dbg !267

match.next33:                                     ; preds = %match.next30
  %match.cmp35 = icmp eq i64 %tag, 25, !dbg !267
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !267

match.arm34:                                      ; preds = %match.next33
  ret i1 true, !dbg !268

match.next36:                                     ; preds = %match.next33
  %match.cmp38 = icmp eq i64 %tag, 26, !dbg !268
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !268

match.arm37:                                      ; preds = %match.next36
  ret i1 true, !dbg !269

match.next39:                                     ; preds = %match.next36
  %match.cmp41 = icmp eq i64 %tag, 13, !dbg !269
  br i1 %match.cmp41, label %match.arm40, label %match.next42, !dbg !269

match.arm40:                                      ; preds = %match.next39
  ret i1 true, !dbg !270

match.next42:                                     ; preds = %match.next39
  %match.cmp44 = icmp eq i64 %tag, 14, !dbg !270
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !270

match.arm43:                                      ; preds = %match.next42
  ret i1 true, !dbg !271

match.next45:                                     ; preds = %match.next42
  br label %match.arm46, !dbg !271

match.arm46:                                      ; preds = %match.next45
  ret i1 false, !dbg !256
}

define ptr @c_type_display(ptr %0) !dbg !272 {
entry:
  %t = alloca ptr, align 8, !dbg !256
  store ptr %0, ptr %t, align 8, !dbg !256
  %t1 = load ptr, ptr %t, align 8, !dbg !256
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !256
  %match.res = alloca i64, align 8, !dbg !256
  store i64 0, ptr %match.res, align 8, !dbg !256
  %is.null = icmp eq i64 %v.i64, 0, !dbg !256
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !256

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !256
  %tag.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr, i32 0, i32 0, !dbg !256
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !256
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !256
  br label %tag.done, !dbg !256

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !256
  br label %tag.done, !dbg !256

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !256
  %match.cmp = icmp eq i64 %tag, 0, !dbg !256
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !256

match.end:                                        ; preds = %match.next127
  %match.val = load i64, ptr %match.res, align 8, !dbg !277
  %ret.ptr144 = inttoptr i64 %match.val to ptr, !dbg !277
  ret ptr %ret.ptr144, !dbg !277

match.arm:                                        ; preds = %tag.done
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !278

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !278
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !278

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !279

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !279
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !279

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !280

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !280
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !280

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), !dbg !281

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !281
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !281

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !282

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !282
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !282

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), !dbg !283

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !283
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !283

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), !dbg !284

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !284
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !284

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), !dbg !285

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !285
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !285

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), !dbg !286

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !286
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !286

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !287

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !287
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !287

match.arm29:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), !dbg !288

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !288
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !288

match.arm32:                                      ; preds = %match.next31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !289

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !289
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !289

match.arm35:                                      ; preds = %match.next34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !290

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !290
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !290

match.arm38:                                      ; preds = %match.next37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !291

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !291
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !291

match.arm41:                                      ; preds = %match.next40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !292

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !292
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !292

match.arm44:                                      ; preds = %match.next43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !293

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !293
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !293

match.arm47:                                      ; preds = %match.next46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !294

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !294
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !294

match.arm50:                                      ; preds = %match.next49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !295

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !295
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !295

match.arm53:                                      ; preds = %match.next52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), !dbg !296

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !296
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !296

match.arm56:                                      ; preds = %match.next55
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !297

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !297
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !297

match.arm59:                                      ; preds = %match.next58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !298

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !298
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !298

match.arm62:                                      ; preds = %match.next61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), !dbg !299

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !299
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !299

match.arm65:                                      ; preds = %match.next64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), !dbg !300

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !300
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !300

match.arm68:                                      ; preds = %match.next67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !301

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !301
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !301

match.arm71:                                      ; preds = %match.next70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), !dbg !302

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !302
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !302

match.arm74:                                      ; preds = %match.next73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !303

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !303
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !303

match.arm77:                                      ; preds = %match.next76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), !dbg !304

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !304
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !304

match.arm80:                                      ; preds = %match.next79
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !304
  %pay.ptr = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2, i32 0, i32 1, !dbg !304
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !304
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !305
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !305
  %pointee = load i64, ptr %field, align 8, !dbg !305
  %a.ptr = inttoptr i64 %pointee to ptr, !dbg !305
  %call = call ptr @c_type_display(ptr %a.ptr), !dbg !305
  %r.nat = ptrtoint ptr %call to i64, !dbg !305
  %inner = alloca i64, align 8, !dbg !305
  store i64 %r.nat, ptr %inner, align 8, !dbg !305
    #dbg_declare(ptr %inner, !274, !DIExpression(), !306)
  %s.ptr83 = inttoptr i64 %payload to ptr, !dbg !305
  %field84 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !305
  %is_const = load i64, ptr %field84, align 8, !dbg !305
  %cond = trunc i64 %is_const to i1, !dbg !305
  br i1 %cond, label %then, label %else, !dbg !305

match.next82:                                     ; preds = %match.next79
  %match.cmp91 = icmp eq i64 %tag, 28, !dbg !307
  br i1 %match.cmp91, label %match.arm90, label %match.next92, !dbg !307

then:                                             ; preds = %match.arm80
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), i64 %r.nat), !dbg !308
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !308
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !308
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !308
  %ret.ptr = inttoptr i64 %concat.i6486 to ptr, !dbg !308
  ret ptr %ret.ptr, !dbg !308

else:                                             ; preds = %match.arm80
  br label %merge, !dbg !308

merge:                                            ; preds = %else
  %concat87 = call ptr @__vela_string_concat(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !307
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !307
  %ret.ptr89 = inttoptr i64 %concat.i6488 to ptr, !dbg !307
  ret ptr %ret.ptr89, !dbg !307

match.arm90:                                      ; preds = %match.next82
  %subj.ptr293 = inttoptr i64 %v.i64 to ptr, !dbg !307
  %pay.ptr94 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr293, i32 0, i32 1, !dbg !307
  %payload95 = load i64, ptr %pay.ptr94, align 8, !dbg !307
  %s.ptr96 = inttoptr i64 %payload95 to ptr, !dbg !309
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 1, !dbg !309
  %ret = load i64, ptr %field97, align 8, !dbg !309
  %a.ptr98 = inttoptr i64 %ret to ptr, !dbg !309
  %call99 = call ptr @c_type_display(ptr %a.ptr98), !dbg !309
  %r.nat100 = ptrtoint ptr %call99 to i64, !dbg !309
  %ret101 = alloca i64, align 8, !dbg !309
  store i64 %r.nat100, ptr %ret101, align 8, !dbg !309
    #dbg_declare(ptr %ret101, !275, !DIExpression(), !310)
  %concat102 = call ptr @__vela_string_concat(i64 %r.nat100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !311
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !311
  %ret.ptr104 = inttoptr i64 %concat.i64103 to ptr, !dbg !311
  ret ptr %ret.ptr104, !dbg !311

match.next92:                                     ; preds = %match.next82
  %match.cmp106 = icmp eq i64 %tag, 29, !dbg !311
  br i1 %match.cmp106, label %match.arm105, label %match.next107, !dbg !311

match.arm105:                                     ; preds = %match.next92
  %subj.ptr2108 = inttoptr i64 %v.i64 to ptr, !dbg !311
  %pay.ptr109 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2108, i32 0, i32 1, !dbg !311
  %payload110 = load i64, ptr %pay.ptr109, align 8, !dbg !311
  %s.ptr111 = inttoptr i64 %payload110 to ptr, !dbg !312
  %field112 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr111, i32 0, i32 0, !dbg !312
  %elem = load i64, ptr %field112, align 8, !dbg !312
  %a.ptr113 = inttoptr i64 %elem to ptr, !dbg !312
  %call114 = call ptr @c_type_display(ptr %a.ptr113), !dbg !312
  %r.nat115 = ptrtoint ptr %call114 to i64, !dbg !312
  %elem116 = alloca i64, align 8, !dbg !312
  store i64 %r.nat115, ptr %elem116, align 8, !dbg !312
    #dbg_declare(ptr %elem116, !276, !DIExpression(), !313)
  %concat117 = call ptr @__vela_string_concat(i64 %r.nat115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !314
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !314
  %field119 = call i64 @ArrayCType.__field_get_size(i64 %payload110), !dbg !314
  %istr = call ptr @__vela_i64_to_string(i64 %field119), !dbg !314
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !314
  %concat120 = call ptr @__vela_string_concat(i64 %concat.i64118, i64 %istr.i64), !dbg !314
  %concat.i64121 = ptrtoint ptr %concat120 to i64, !dbg !314
  %concat122 = call ptr @__vela_string_concat(i64 %concat.i64121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !314
  %concat.i64123 = ptrtoint ptr %concat122 to i64, !dbg !314
  %ret.ptr124 = inttoptr i64 %concat.i64123 to ptr, !dbg !314
  ret ptr %ret.ptr124, !dbg !314

match.next107:                                    ; preds = %match.next92
  %match.cmp126 = icmp eq i64 %tag, 30, !dbg !314
  br i1 %match.cmp126, label %match.arm125, label %match.next127, !dbg !314

match.arm125:                                     ; preds = %match.next107
  %subj.ptr2128 = inttoptr i64 %v.i64 to ptr, !dbg !314
  %pay.ptr129 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2128, i32 0, i32 1, !dbg !314
  %payload130 = load i64, ptr %pay.ptr129, align 8, !dbg !314
  %field131 = call i64 @StructCType.__field_get_name(i64 %payload130), !dbg !315
  %concat132 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), i64 %field131), !dbg !315
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !315
  %ret.ptr134 = inttoptr i64 %concat.i64133 to ptr, !dbg !315
  ret ptr %ret.ptr134, !dbg !315

match.next127:                                    ; preds = %match.next107
  %match.cmp136 = icmp eq i64 %tag, 31, !dbg !315
  br i1 %match.cmp136, label %match.arm135, label %match.end, !dbg !315

match.arm135:                                     ; preds = %match.next127
  %subj.ptr2137 = inttoptr i64 %v.i64 to ptr, !dbg !315
  %pay.ptr138 = getelementptr inbounds nuw %enum.CType, ptr %subj.ptr2137, i32 0, i32 1, !dbg !315
  %payload139 = load i64, ptr %pay.ptr138, align 8, !dbg !315
  %field140 = call i64 @OpaqueCType.__field_get_name(i64 %payload139), !dbg !277
  %concat141 = call ptr @__vela_string_concat(i64 %field140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !277
  %concat.i64142 = ptrtoint ptr %concat141 to i64, !dbg !277
  %ret.ptr143 = inttoptr i64 %concat.i64142 to ptr, !dbg !277
  ret ptr %ret.ptr143, !dbg !277
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "target_info_lp64", linkageName: "target_info_lp64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 93, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "target_info_llp64", linkageName: "target_info_llp64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 104, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "target_info_ilp32", linkageName: "target_info_ilp32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 115, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "target_info_avr", linkageName: "target_info_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 126, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "target_info_wasm32", linkageName: "target_info_wasm32", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 137, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "c_type_size", linkageName: "c_type_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16}
!16 = !DILocalVariable(name: "elem_size", scope: !14, file: !1, line: 183, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocation(line: 189, column: 30, scope: !14)
!19 = !DILocation(line: 153, column: 25, scope: !14)
!20 = !DILocation(line: 154, column: 25, scope: !14)
!21 = !DILocation(line: 155, column: 25, scope: !14)
!22 = !DILocation(line: 156, column: 26, scope: !14)
!23 = !DILocation(line: 157, column: 26, scope: !14)
!24 = !DILocation(line: 158, column: 26, scope: !14)
!25 = !DILocation(line: 159, column: 27, scope: !14)
!26 = !DILocation(line: 160, column: 24, scope: !14)
!27 = !DILocation(line: 161, column: 25, scope: !14)
!28 = !DILocation(line: 162, column: 25, scope: !14)
!29 = !DILocation(line: 163, column: 26, scope: !14)
!30 = !DILocation(line: 164, column: 29, scope: !14)
!31 = !DILocation(line: 165, column: 30, scope: !14)
!32 = !DILocation(line: 166, column: 26, scope: !14)
!33 = !DILocation(line: 167, column: 27, scope: !14)
!34 = !DILocation(line: 168, column: 26, scope: !14)
!35 = !DILocation(line: 169, column: 29, scope: !14)
!36 = !DILocation(line: 170, column: 23, scope: !14)
!37 = !DILocation(line: 171, column: 24, scope: !14)
!38 = !DILocation(line: 172, column: 24, scope: !14)
!39 = !DILocation(line: 173, column: 24, scope: !14)
!40 = !DILocation(line: 174, column: 23, scope: !14)
!41 = !DILocation(line: 175, column: 24, scope: !14)
!42 = !DILocation(line: 176, column: 24, scope: !14)
!43 = !DILocation(line: 177, column: 24, scope: !14)
!44 = !DILocation(line: 178, column: 24, scope: !14)
!45 = !DILocation(line: 179, column: 24, scope: !14)
!46 = !DILocation(line: 180, column: 27, scope: !14)
!47 = !DILocation(line: 181, column: 31, scope: !14)
!48 = !DILocation(line: 183, column: 13, scope: !14)
!49 = !DILocation(line: 183, scope: !14)
!50 = !DILocation(line: 184, column: 13, scope: !14)
!51 = !DILocation(line: 187, column: 13, scope: !14)
!52 = distinct !DISubprogram(name: "c_struct_size", linkageName: "c_struct_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55, !56, !57, !58, !59, !60}
!54 = !DILocalVariable(name: "offset", scope: !52, file: !1, line: 250, type: !17)
!55 = !DILocalVariable(name: "field", scope: !52, file: !1, line: 252, type: !17)
!56 = !DILocalVariable(name: "fa", scope: !52, file: !1, line: 253, type: !17)
!57 = !DILocalVariable(name: "rem", scope: !52, file: !1, line: 254, type: !17)
!58 = !DILocalVariable(name: "fs", scope: !52, file: !1, line: 258, type: !17)
!59 = !DILocalVariable(name: "sa", scope: !52, file: !1, line: 261, type: !17)
!60 = !DILocalVariable(name: "rem2", scope: !52, file: !1, line: 262, type: !17)
!61 = !DILocation(line: 246, column: 5, scope: !62)
!62 = distinct !DISubprogram(name: "c_struct_align", linkageName: "c_struct_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66}
!64 = !DILocalVariable(name: "max_align", scope: !62, file: !1, line: 235, type: !17)
!65 = !DILocalVariable(name: "field", scope: !62, file: !1, line: 237, type: !17)
!66 = !DILocalVariable(name: "fa", scope: !62, file: !1, line: 238, type: !17)
!67 = !DILocation(line: 250, column: 5, scope: !52)
!68 = !DILocation(line: 250, scope: !52)
!69 = !DILocation(line: 251, column: 5, scope: !52)
!70 = !DILocation(line: 252, column: 9, scope: !52)
!71 = !DILocation(line: 252, scope: !52)
!72 = !DILocation(line: 253, column: 9, scope: !52)
!73 = !DILocation(line: 253, scope: !52)
!74 = !DILocation(line: 254, column: 9, scope: !52)
!75 = !DILocation(line: 254, scope: !52)
!76 = !DILocation(line: 259, column: 16, scope: !52)
!77 = !DILocation(line: 261, column: 5, scope: !52)
!78 = !DILocation(line: 261, scope: !52)
!79 = !DILocation(line: 262, column: 5, scope: !52)
!80 = !DILocation(line: 262, scope: !52)
!81 = !DILocation(line: 256, column: 20, scope: !52)
!82 = !DILocation(line: 258, column: 9, scope: !52)
!83 = !DILocation(line: 258, scope: !52)
!84 = !DILocation(line: 264, column: 16, scope: !52)
!85 = !DILocation(line: 266, column: 5, scope: !52)
!86 = distinct !DISubprogram(name: "c_type_align", linkageName: "c_type_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 230, column: 30, scope: !86)
!88 = !DILocation(line: 195, column: 25, scope: !86)
!89 = !DILocation(line: 196, column: 25, scope: !86)
!90 = !DILocation(line: 197, column: 25, scope: !86)
!91 = !DILocation(line: 198, column: 26, scope: !86)
!92 = !DILocation(line: 199, column: 26, scope: !86)
!93 = !DILocation(line: 200, column: 26, scope: !86)
!94 = !DILocation(line: 201, column: 27, scope: !86)
!95 = !DILocation(line: 202, column: 24, scope: !86)
!96 = !DILocation(line: 203, column: 25, scope: !86)
!97 = !DILocation(line: 204, column: 25, scope: !86)
!98 = !DILocation(line: 205, column: 26, scope: !86)
!99 = !DILocation(line: 206, column: 29, scope: !86)
!100 = !DILocation(line: 207, column: 30, scope: !86)
!101 = !DILocation(line: 208, column: 26, scope: !86)
!102 = !DILocation(line: 209, column: 27, scope: !86)
!103 = !DILocation(line: 210, column: 26, scope: !86)
!104 = !DILocation(line: 211, column: 29, scope: !86)
!105 = !DILocation(line: 212, column: 23, scope: !86)
!106 = !DILocation(line: 213, column: 24, scope: !86)
!107 = !DILocation(line: 214, column: 24, scope: !86)
!108 = !DILocation(line: 215, column: 24, scope: !86)
!109 = !DILocation(line: 216, column: 23, scope: !86)
!110 = !DILocation(line: 217, column: 24, scope: !86)
!111 = !DILocation(line: 218, column: 24, scope: !86)
!112 = !DILocation(line: 219, column: 24, scope: !86)
!113 = !DILocation(line: 220, column: 24, scope: !86)
!114 = !DILocation(line: 221, column: 24, scope: !86)
!115 = !DILocation(line: 222, column: 27, scope: !86)
!116 = !DILocation(line: 223, column: 31, scope: !86)
!117 = !DILocation(line: 225, column: 13, scope: !86)
!118 = !DILocation(line: 228, column: 13, scope: !86)
!119 = !DILocation(line: 235, column: 5, scope: !62)
!120 = !DILocation(line: 235, scope: !62)
!121 = !DILocation(line: 236, column: 5, scope: !62)
!122 = !DILocation(line: 237, column: 9, scope: !62)
!123 = !DILocation(line: 237, scope: !62)
!124 = !DILocation(line: 238, column: 9, scope: !62)
!125 = !DILocation(line: 238, scope: !62)
!126 = !DILocation(line: 240, column: 23, scope: !62)
!127 = !DILocation(line: 244, column: 19, scope: !62)
!128 = distinct !DISubprogram(name: "c_type_to_llvm", linkageName: "c_type_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130}
!130 = !DILocalVariable(name: "elem_ll", scope: !128, file: !1, line: 319, type: !17)
!131 = !DILocation(line: 325, column: 30, scope: !128)
!132 = !DILocation(line: 275, column: 25, scope: !128)
!133 = !DILocation(line: 276, column: 25, scope: !128)
!134 = !DILocation(line: 277, column: 25, scope: !128)
!135 = !DILocation(line: 278, column: 26, scope: !128)
!136 = !DILocation(line: 279, column: 26, scope: !128)
!137 = !DILocation(line: 280, column: 26, scope: !128)
!138 = !DILocation(line: 281, column: 27, scope: !128)
!139 = !DILocation(line: 282, column: 24, scope: !128)
!140 = !DILocation(line: 283, column: 25, scope: !128)
!141 = !DILocation(line: 286, column: 13, scope: !128)
!142 = !DILocation(line: 285, column: 40, scope: !128)
!143 = !DILocation(line: 290, column: 13, scope: !128)
!144 = !DILocation(line: 289, column: 40, scope: !128)
!145 = !DILocation(line: 292, column: 29, scope: !128)
!146 = !DILocation(line: 293, column: 30, scope: !128)
!147 = !DILocation(line: 294, column: 26, scope: !128)
!148 = !DILocation(line: 295, column: 27, scope: !128)
!149 = !DILocation(line: 299, column: 13, scope: !128)
!150 = !DILocation(line: 297, column: 42, scope: !128)
!151 = !DILocation(line: 298, column: 42, scope: !128)
!152 = !DILocation(line: 304, column: 13, scope: !128)
!153 = !DILocation(line: 302, column: 42, scope: !128)
!154 = !DILocation(line: 303, column: 42, scope: !128)
!155 = !DILocation(line: 306, column: 23, scope: !128)
!156 = !DILocation(line: 307, column: 24, scope: !128)
!157 = !DILocation(line: 308, column: 24, scope: !128)
!158 = !DILocation(line: 309, column: 24, scope: !128)
!159 = !DILocation(line: 310, column: 23, scope: !128)
!160 = !DILocation(line: 311, column: 24, scope: !128)
!161 = !DILocation(line: 312, column: 24, scope: !128)
!162 = !DILocation(line: 313, column: 24, scope: !128)
!163 = !DILocation(line: 314, column: 24, scope: !128)
!164 = !DILocation(line: 315, column: 24, scope: !128)
!165 = !DILocation(line: 316, column: 27, scope: !128)
!166 = !DILocation(line: 317, column: 31, scope: !128)
!167 = !DILocation(line: 319, column: 13, scope: !128)
!168 = !DILocation(line: 319, scope: !128)
!169 = !DILocation(line: 320, column: 13, scope: !128)
!170 = !DILocation(line: 323, column: 13, scope: !128)
!171 = distinct !DISubprogram(name: "c_struct_to_llvm", linkageName: "c_struct_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175, !176, !177}
!173 = !DILocalVariable(name: "lb", scope: !171, file: !1, line: 330, type: !17)
!174 = !DILocalVariable(name: "rb", scope: !171, file: !1, line: 331, type: !17)
!175 = !DILocalVariable(name: "parts", scope: !171, file: !1, line: 332, type: !17)
!176 = !DILocalVariable(name: "field", scope: !171, file: !1, line: 334, type: !17)
!177 = !DILocalVariable(name: "ft", scope: !171, file: !1, line: 338, type: !17)
!178 = !DILocation(line: 330, column: 5, scope: !171)
!179 = !DILocation(line: 330, scope: !171)
!180 = !DILocation(line: 331, column: 5, scope: !171)
!181 = !DILocation(line: 331, scope: !171)
!182 = !DILocation(line: 332, column: 5, scope: !171)
!183 = !DILocation(line: 332, scope: !171)
!184 = !DILocation(line: 333, column: 5, scope: !171)
!185 = !DILocation(line: 334, column: 9, scope: !171)
!186 = !DILocation(line: 334, scope: !171)
!187 = !DILocation(line: 339, column: 15, scope: !171)
!188 = !DILocation(line: 341, column: 5, scope: !171)
!189 = !DILocation(line: 336, column: 19, scope: !171)
!190 = !DILocation(line: 338, column: 9, scope: !171)
!191 = !DILocation(line: 338, scope: !171)
!192 = distinct !DISubprogram(name: "vela_type_name_to_c_tag", linkageName: "vela_type_name_to_c_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!193 = !DILocation(line: 369, column: 25, scope: !192)
!194 = !DILocation(line: 370, column: 25, scope: !192)
!195 = !DILocation(line: 371, column: 23, scope: !192)
!196 = !DILocation(line: 372, column: 23, scope: !192)
!197 = !DILocation(line: 373, column: 24, scope: !192)
!198 = !DILocation(line: 374, column: 24, scope: !192)
!199 = !DILocation(line: 375, column: 24, scope: !192)
!200 = !DILocation(line: 376, column: 24, scope: !192)
!201 = !DILocation(line: 377, column: 24, scope: !192)
!202 = !DILocation(line: 378, column: 24, scope: !192)
!203 = !DILocation(line: 379, column: 24, scope: !192)
!204 = !DILocation(line: 380, column: 24, scope: !192)
!205 = !DILocation(line: 381, column: 5, scope: !192)
!206 = distinct !DISubprogram(name: "vela_type_name_to_c", linkageName: "vela_type_name_to_c", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!207 = !DILocation(line: 385, column: 25, scope: !206)
!208 = !DILocation(line: 386, column: 25, scope: !206)
!209 = !DILocation(line: 387, column: 23, scope: !206)
!210 = !DILocation(line: 388, column: 23, scope: !206)
!211 = !DILocation(line: 389, column: 24, scope: !206)
!212 = !DILocation(line: 390, column: 24, scope: !206)
!213 = !DILocation(line: 391, column: 24, scope: !206)
!214 = !DILocation(line: 392, column: 24, scope: !206)
!215 = !DILocation(line: 393, column: 24, scope: !206)
!216 = !DILocation(line: 394, column: 24, scope: !206)
!217 = !DILocation(line: 395, column: 24, scope: !206)
!218 = !DILocation(line: 396, column: 24, scope: !206)
!219 = !DILocation(line: 398, column: 9, scope: !206)
!220 = !DILocation(line: 400, column: 5, scope: !206)
!221 = distinct !DISubprogram(name: "c_type_is_integer", linkageName: "c_type_is_integer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 427, column: 16, scope: !221)
!223 = !DILocation(line: 405, column: 25, scope: !221)
!224 = !DILocation(line: 406, column: 25, scope: !221)
!225 = !DILocation(line: 407, column: 26, scope: !221)
!226 = !DILocation(line: 408, column: 26, scope: !221)
!227 = !DILocation(line: 409, column: 26, scope: !221)
!228 = !DILocation(line: 410, column: 27, scope: !221)
!229 = !DILocation(line: 411, column: 24, scope: !221)
!230 = !DILocation(line: 412, column: 25, scope: !221)
!231 = !DILocation(line: 413, column: 25, scope: !221)
!232 = !DILocation(line: 414, column: 26, scope: !221)
!233 = !DILocation(line: 415, column: 29, scope: !221)
!234 = !DILocation(line: 416, column: 30, scope: !221)
!235 = !DILocation(line: 417, column: 26, scope: !221)
!236 = !DILocation(line: 418, column: 29, scope: !221)
!237 = !DILocation(line: 419, column: 23, scope: !221)
!238 = !DILocation(line: 420, column: 24, scope: !221)
!239 = !DILocation(line: 421, column: 24, scope: !221)
!240 = !DILocation(line: 422, column: 24, scope: !221)
!241 = !DILocation(line: 423, column: 23, scope: !221)
!242 = !DILocation(line: 424, column: 24, scope: !221)
!243 = !DILocation(line: 425, column: 24, scope: !221)
!244 = !DILocation(line: 426, column: 24, scope: !221)
!245 = distinct !DISubprogram(name: "c_type_is_float", linkageName: "c_type_is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!246 = !DILocation(line: 437, column: 16, scope: !245)
!247 = !DILocation(line: 433, column: 26, scope: !245)
!248 = !DILocation(line: 434, column: 27, scope: !245)
!249 = !DILocation(line: 435, column: 24, scope: !245)
!250 = !DILocation(line: 436, column: 24, scope: !245)
!251 = distinct !DISubprogram(name: "c_type_is_pointer", linkageName: "c_type_is_pointer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!252 = !DILocation(line: 445, column: 16, scope: !251)
!253 = !DILocation(line: 443, column: 27, scope: !251)
!254 = !DILocation(line: 444, column: 31, scope: !251)
!255 = distinct !DISubprogram(name: "c_type_is_signed", linkageName: "c_type_is_signed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!256 = !DILocation(line: 466, column: 16, scope: !255)
!257 = !DILocation(line: 451, column: 25, scope: !255)
!258 = !DILocation(line: 452, column: 26, scope: !255)
!259 = !DILocation(line: 453, column: 26, scope: !255)
!260 = !DILocation(line: 454, column: 24, scope: !255)
!261 = !DILocation(line: 455, column: 25, scope: !255)
!262 = !DILocation(line: 456, column: 29, scope: !255)
!263 = !DILocation(line: 457, column: 29, scope: !255)
!264 = !DILocation(line: 458, column: 23, scope: !255)
!265 = !DILocation(line: 459, column: 24, scope: !255)
!266 = !DILocation(line: 460, column: 24, scope: !255)
!267 = !DILocation(line: 461, column: 24, scope: !255)
!268 = !DILocation(line: 462, column: 24, scope: !255)
!269 = !DILocation(line: 463, column: 24, scope: !255)
!270 = !DILocation(line: 464, column: 26, scope: !255)
!271 = !DILocation(line: 465, column: 27, scope: !255)
!272 = distinct !DISubprogram(name: "c_type_display", linkageName: "c_type_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !273)
!273 = !{!274, !275, !276}
!274 = !DILocalVariable(name: "inner", scope: !272, file: !1, line: 506, type: !17)
!275 = !DILocalVariable(name: "ret", scope: !272, file: !1, line: 513, type: !17)
!276 = !DILocalVariable(name: "elem", scope: !272, file: !1, line: 517, type: !17)
!277 = !DILocation(line: 524, column: 13, scope: !272)
!278 = !DILocation(line: 478, column: 25, scope: !272)
!279 = !DILocation(line: 479, column: 25, scope: !272)
!280 = !DILocation(line: 480, column: 25, scope: !272)
!281 = !DILocation(line: 481, column: 26, scope: !272)
!282 = !DILocation(line: 482, column: 26, scope: !272)
!283 = !DILocation(line: 483, column: 26, scope: !272)
!284 = !DILocation(line: 484, column: 27, scope: !272)
!285 = !DILocation(line: 485, column: 24, scope: !272)
!286 = !DILocation(line: 486, column: 25, scope: !272)
!287 = !DILocation(line: 487, column: 25, scope: !272)
!288 = !DILocation(line: 488, column: 26, scope: !272)
!289 = !DILocation(line: 489, column: 29, scope: !272)
!290 = !DILocation(line: 490, column: 30, scope: !272)
!291 = !DILocation(line: 491, column: 26, scope: !272)
!292 = !DILocation(line: 492, column: 27, scope: !272)
!293 = !DILocation(line: 493, column: 26, scope: !272)
!294 = !DILocation(line: 494, column: 29, scope: !272)
!295 = !DILocation(line: 495, column: 23, scope: !272)
!296 = !DILocation(line: 496, column: 24, scope: !272)
!297 = !DILocation(line: 497, column: 24, scope: !272)
!298 = !DILocation(line: 498, column: 24, scope: !272)
!299 = !DILocation(line: 499, column: 23, scope: !272)
!300 = !DILocation(line: 500, column: 24, scope: !272)
!301 = !DILocation(line: 501, column: 24, scope: !272)
!302 = !DILocation(line: 502, column: 24, scope: !272)
!303 = !DILocation(line: 503, column: 24, scope: !272)
!304 = !DILocation(line: 504, column: 24, scope: !272)
!305 = !DILocation(line: 506, column: 13, scope: !272)
!306 = !DILocation(line: 506, scope: !272)
!307 = !DILocation(line: 510, column: 13, scope: !272)
!308 = !DILocation(line: 508, column: 17, scope: !272)
!309 = !DILocation(line: 513, column: 13, scope: !272)
!310 = !DILocation(line: 513, scope: !272)
!311 = !DILocation(line: 514, column: 13, scope: !272)
!312 = !DILocation(line: 517, column: 13, scope: !272)
!313 = !DILocation(line: 517, scope: !272)
!314 = !DILocation(line: 518, column: 13, scope: !272)
!315 = !DILocation(line: 521, column: 13, scope: !272)
