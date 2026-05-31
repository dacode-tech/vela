; ModuleID = 'bootstrap/stage2/src/ffi/types.vl'
source_filename = "bootstrap/stage2/src/ffi/types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

define i64 @CType.Void() {
entry:
  ret i64 0
}

define i64 @CType.Bool() {
entry:
  ret i64 1
}

define i64 @CType.Char() {
entry:
  ret i64 2
}

define i64 @CType.SChar() {
entry:
  ret i64 3
}

define i64 @CType.UChar() {
entry:
  ret i64 4
}

define i64 @CType.Short() {
entry:
  ret i64 5
}

define i64 @CType.UShort() {
entry:
  ret i64 6
}

define i64 @CType.Int() {
entry:
  ret i64 7
}

define i64 @CType.UInt() {
entry:
  ret i64 8
}

define i64 @CType.Long() {
entry:
  ret i64 9
}

define i64 @CType.ULong() {
entry:
  ret i64 10
}

define i64 @CType.LongLong() {
entry:
  ret i64 11
}

define i64 @CType.ULongLong() {
entry:
  ret i64 12
}

define i64 @CType.Float() {
entry:
  ret i64 13
}

define i64 @CType.Double() {
entry:
  ret i64 14
}

define i64 @CType.SizeT() {
entry:
  ret i64 15
}

define i64 @CType.PtrDiffT() {
entry:
  ret i64 16
}

define i64 @CType.I8() {
entry:
  ret i64 17
}

define i64 @CType.I16() {
entry:
  ret i64 18
}

define i64 @CType.I32() {
entry:
  ret i64 19
}

define i64 @CType.I64() {
entry:
  ret i64 20
}

define i64 @CType.U8() {
entry:
  ret i64 21
}

define i64 @CType.U16() {
entry:
  ret i64 22
}

define i64 @CType.U32() {
entry:
  ret i64 23
}

define i64 @CType.U64() {
entry:
  ret i64 24
}

define i64 @CType.F32() {
entry:
  ret i64 25
}

define i64 @CType.F64() {
entry:
  ret i64 26
}

define i64 @CType.Ptr() {
entry:
  ret i64 27
}

define i64 @CType.FuncPtr() {
entry:
  ret i64 28
}

define i64 @CType.Array() {
entry:
  ret i64 29
}

define i64 @CType.Struct() {
entry:
  ret i64 30
}

define i64 @CType.Opaque() {
entry:
  ret i64 31
}

define i64 @PtrCType.__field_get_pointee(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pointee = load i64, ptr %f.ptr, align 8
  ret i64 %pointee
}

define i64 @PtrCType.__field_set_pointee(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PtrCType.__field_get_is_const(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %is_const = load i64, ptr %f.ptr, align 8
  ret i64 %is_const
}

define i64 @PtrCType.__field_set_is_const(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncPtrCType.__field_get_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @FuncPtrCType.__field_set_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncPtrCType.__field_get_ret(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %ret = load i64, ptr %f.ptr, align 8
  ret i64 %ret
}

define i64 @FuncPtrCType.__field_set_ret(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncPtrCType.__field_get_is_variadic(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_variadic = load i64, ptr %f.ptr, align 8
  ret i64 %is_variadic
}

define i64 @FuncPtrCType.__field_set_is_variadic(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayCType.__field_get_elem(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @ArrayCType.__field_set_elem(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayCType.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @ArrayCType.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructCType.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructCType.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructCType.__field_get_fields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructCType.__field_set_fields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFieldInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CFieldInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFieldInfo.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @CFieldInfo.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFieldInfo.__field_get_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %offset = load i64, ptr %f.ptr, align 8
  ret i64 %offset
}

define i64 @CFieldInfo.__field_set_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @OpaqueCType.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @OpaqueCType.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @TargetTypeInfo.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_long_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %long_size = load i64, ptr %f.ptr, align 8
  ret i64 %long_size
}

define i64 @TargetTypeInfo.__field_set_long_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_long_long_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %long_long_size = load i64, ptr %f.ptr, align 8
  ret i64 %long_long_size
}

define i64 @TargetTypeInfo.__field_set_long_long_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_size_t_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %size_t_size = load i64, ptr %f.ptr, align 8
  ret i64 %size_t_size
}

define i64 @TargetTypeInfo.__field_set_size_t_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_alignment_max(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %alignment_max = load i64, ptr %f.ptr, align 8
  ret i64 %alignment_max
}

define i64 @TargetTypeInfo.__field_set_alignment_max(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TargetTypeInfo.__field_get_char_is_signed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %char_is_signed = load i64, ptr %f.ptr, align 8
  ret i64 %char_is_signed
}

define i64 @TargetTypeInfo.__field_set_char_is_signed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @target_info_lp64() !dbg !2 {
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
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @target_info_llp64() !dbg !6 {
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
  ret i64 %struct.i64, !dbg !7
}

define i64 @target_info_ilp32() !dbg !8 {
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
  ret i64 %struct.i64, !dbg !9
}

define i64 @target_info_avr() !dbg !10 {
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
  ret i64 %struct.i64, !dbg !11
}

define i64 @target_info_wasm32() !dbg !12 {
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
  ret i64 %struct.i64, !dbg !13
}

define i64 @c_type_size(i64 %0, i64 %1) !dbg !14 {
entry:
  %t = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %t, align 8, !dbg !13
  %target = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %target, align 8, !dbg !13
  %t1 = load i64, ptr %t, align 8, !dbg !13, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %t1, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next124
  %match.val = load i64, ptr %match.res, align 8, !dbg !22
  ret i64 %match.val, !dbg !22

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !23

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !23
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !23

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !24

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !24
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !24

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !25

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !25
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !25

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !26

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !26
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !26

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !27

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !27
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !27

match.arm14:                                      ; preds = %match.next13
  ret i64 2, !dbg !28

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !28
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !28

match.arm17:                                      ; preds = %match.next16
  ret i64 2, !dbg !29

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !29
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !29

match.arm20:                                      ; preds = %match.next19
  ret i64 4, !dbg !30

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !30
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !30

match.arm23:                                      ; preds = %match.next22
  ret i64 4, !dbg !31

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !31
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !31

match.arm26:                                      ; preds = %match.next25
  %target29 = load i64, ptr %target, align 8, !dbg !32, !tbaa !18
  %s.ptr = inttoptr i64 %target29 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !32
  %long_size = load i64, ptr %field, align 8, !dbg !32
  ret i64 %long_size, !dbg !32

match.next28:                                     ; preds = %match.next25
  %match.cmp31 = icmp eq i64 %tag, 10, !dbg !32
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !32

match.arm30:                                      ; preds = %match.next28
  %target33 = load i64, ptr %target, align 8, !dbg !33, !tbaa !18
  %s.ptr34 = inttoptr i64 %target33 to ptr, !dbg !33
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !33
  %long_size36 = load i64, ptr %field35, align 8, !dbg !33
  ret i64 %long_size36, !dbg !33

match.next32:                                     ; preds = %match.next28
  %match.cmp38 = icmp eq i64 %tag, 11, !dbg !33
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !33

match.arm37:                                      ; preds = %match.next32
  %target40 = load i64, ptr %target, align 8, !dbg !34, !tbaa !18
  %s.ptr41 = inttoptr i64 %target40 to ptr, !dbg !34
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !34
  %long_long_size = load i64, ptr %field42, align 8, !dbg !34
  ret i64 %long_long_size, !dbg !34

match.next39:                                     ; preds = %match.next32
  %match.cmp44 = icmp eq i64 %tag, 12, !dbg !34
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !34

match.arm43:                                      ; preds = %match.next39
  %target46 = load i64, ptr %target, align 8, !dbg !35, !tbaa !18
  %s.ptr47 = inttoptr i64 %target46 to ptr, !dbg !35
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !35
  %long_long_size49 = load i64, ptr %field48, align 8, !dbg !35
  ret i64 %long_long_size49, !dbg !35

match.next45:                                     ; preds = %match.next39
  %match.cmp51 = icmp eq i64 %tag, 13, !dbg !35
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !35

match.arm50:                                      ; preds = %match.next45
  ret i64 4, !dbg !36

match.next52:                                     ; preds = %match.next45
  %match.cmp54 = icmp eq i64 %tag, 14, !dbg !36
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !36

match.arm53:                                      ; preds = %match.next52
  ret i64 8, !dbg !37

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 15, !dbg !37
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !37

match.arm56:                                      ; preds = %match.next55
  %target59 = load i64, ptr %target, align 8, !dbg !38, !tbaa !18
  %s.ptr60 = inttoptr i64 %target59 to ptr, !dbg !38
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 3, !dbg !38
  %size_t_size = load i64, ptr %field61, align 8, !dbg !38
  ret i64 %size_t_size, !dbg !38

match.next58:                                     ; preds = %match.next55
  %match.cmp63 = icmp eq i64 %tag, 16, !dbg !38
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !38

match.arm62:                                      ; preds = %match.next58
  %target65 = load i64, ptr %target, align 8, !dbg !39, !tbaa !18
  %s.ptr66 = inttoptr i64 %target65 to ptr, !dbg !39
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !39
  %size_t_size68 = load i64, ptr %field67, align 8, !dbg !39
  ret i64 %size_t_size68, !dbg !39

match.next64:                                     ; preds = %match.next58
  %match.cmp70 = icmp eq i64 %tag, 17, !dbg !39
  br i1 %match.cmp70, label %match.arm69, label %match.next71, !dbg !39

match.arm69:                                      ; preds = %match.next64
  ret i64 1, !dbg !40

match.next71:                                     ; preds = %match.next64
  %match.cmp73 = icmp eq i64 %tag, 18, !dbg !40
  br i1 %match.cmp73, label %match.arm72, label %match.next74, !dbg !40

match.arm72:                                      ; preds = %match.next71
  ret i64 2, !dbg !41

match.next74:                                     ; preds = %match.next71
  %match.cmp76 = icmp eq i64 %tag, 19, !dbg !41
  br i1 %match.cmp76, label %match.arm75, label %match.next77, !dbg !41

match.arm75:                                      ; preds = %match.next74
  ret i64 4, !dbg !42

match.next77:                                     ; preds = %match.next74
  %match.cmp79 = icmp eq i64 %tag, 20, !dbg !42
  br i1 %match.cmp79, label %match.arm78, label %match.next80, !dbg !42

match.arm78:                                      ; preds = %match.next77
  ret i64 8, !dbg !43

match.next80:                                     ; preds = %match.next77
  %match.cmp82 = icmp eq i64 %tag, 21, !dbg !43
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !43

match.arm81:                                      ; preds = %match.next80
  ret i64 1, !dbg !44

match.next83:                                     ; preds = %match.next80
  %match.cmp85 = icmp eq i64 %tag, 22, !dbg !44
  br i1 %match.cmp85, label %match.arm84, label %match.next86, !dbg !44

match.arm84:                                      ; preds = %match.next83
  ret i64 2, !dbg !45

match.next86:                                     ; preds = %match.next83
  %match.cmp88 = icmp eq i64 %tag, 23, !dbg !45
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !45

match.arm87:                                      ; preds = %match.next86
  ret i64 4, !dbg !46

match.next89:                                     ; preds = %match.next86
  %match.cmp91 = icmp eq i64 %tag, 24, !dbg !46
  br i1 %match.cmp91, label %match.arm90, label %match.next92, !dbg !46

match.arm90:                                      ; preds = %match.next89
  ret i64 8, !dbg !47

match.next92:                                     ; preds = %match.next89
  %match.cmp94 = icmp eq i64 %tag, 25, !dbg !47
  br i1 %match.cmp94, label %match.arm93, label %match.next95, !dbg !47

match.arm93:                                      ; preds = %match.next92
  ret i64 4, !dbg !48

match.next95:                                     ; preds = %match.next92
  %match.cmp97 = icmp eq i64 %tag, 26, !dbg !48
  br i1 %match.cmp97, label %match.arm96, label %match.next98, !dbg !48

match.arm96:                                      ; preds = %match.next95
  ret i64 8, !dbg !49

match.next98:                                     ; preds = %match.next95
  %match.cmp100 = icmp eq i64 %tag, 27, !dbg !49
  br i1 %match.cmp100, label %match.arm99, label %match.next101, !dbg !49

match.arm99:                                      ; preds = %match.next98
  %payload = ashr i64 %t1, 8, !dbg !49
  %target102 = load i64, ptr %target, align 8, !dbg !50, !tbaa !18
  %s.ptr103 = inttoptr i64 %target102 to ptr, !dbg !50
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 0, !dbg !50
  %pointer_size = load i64, ptr %field104, align 8, !dbg !50
  ret i64 %pointer_size, !dbg !50

match.next101:                                    ; preds = %match.next98
  %match.cmp106 = icmp eq i64 %tag, 28, !dbg !50
  br i1 %match.cmp106, label %match.arm105, label %match.next107, !dbg !50

match.arm105:                                     ; preds = %match.next101
  %payload108 = ashr i64 %t1, 8, !dbg !50
  %target109 = load i64, ptr %target, align 8, !dbg !51, !tbaa !18
  %s.ptr110 = inttoptr i64 %target109 to ptr, !dbg !51
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !51
  %pointer_size112 = load i64, ptr %field111, align 8, !dbg !51
  ret i64 %pointer_size112, !dbg !51

match.next107:                                    ; preds = %match.next101
  %match.cmp114 = icmp eq i64 %tag, 29, !dbg !51
  br i1 %match.cmp114, label %match.arm113, label %match.next115, !dbg !51

match.arm113:                                     ; preds = %match.next107
  %payload116 = ashr i64 %t1, 8, !dbg !51
  %s.ptr117 = inttoptr i64 %payload116 to ptr, !dbg !52
  %field118 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr117, i32 0, i32 0, !dbg !52
  %elem = load i64, ptr %field118, align 8, !dbg !52
  %target119 = load i64, ptr %target, align 8, !dbg !52, !tbaa !18
  %call = call i64 @c_type_size(i64 %elem, i64 %target119), !dbg !52
  %elem_size = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %elem_size, align 8, !dbg !52
    #dbg_declare(ptr %elem_size, !16, !DIExpression(), !53)
  %s.ptr120 = inttoptr i64 %payload116 to ptr, !dbg !54
  %field121 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr120, i32 0, i32 1, !dbg !54
  %size = load i64, ptr %field121, align 8, !dbg !54
  %mul = mul i64 %call, %size, !dbg !54
  ret i64 %mul, !dbg !54

match.next115:                                    ; preds = %match.next107
  %match.cmp123 = icmp eq i64 %tag, 30, !dbg !54
  br i1 %match.cmp123, label %match.arm122, label %match.next124, !dbg !54

match.arm122:                                     ; preds = %match.next115
  %payload125 = ashr i64 %t1, 8, !dbg !54
  %target126 = load i64, ptr %target, align 8, !dbg !55, !tbaa !18
  %call127 = call i64 @c_struct_size(i64 %payload125, i64 %target126), !dbg !55
  ret i64 %call127, !dbg !55

match.next124:                                    ; preds = %match.next115
  %match.cmp129 = icmp eq i64 %tag, 31, !dbg !55
  br i1 %match.cmp129, label %match.arm128, label %match.end, !dbg !55

match.arm128:                                     ; preds = %match.next124
  %payload130 = ashr i64 %t1, 8, !dbg !55
  ret i64 0, !dbg !22
}

define internal i64 @c_struct_size(i64 %0, i64 %1) !dbg !56 {
entry:
  %info = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %info, align 8, !dbg !65
  %target = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %target, align 8, !dbg !65
  %offset = alloca i64, align 8, !dbg !71
  store i64 0, ptr %offset, align 8, !dbg !71, !tbaa !18
    #dbg_declare(ptr %offset, !58, !DIExpression(), !72)
  %info1 = load i64, ptr %info, align 8, !dbg !73, !tbaa !18
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %fields = load i64, ptr %field, align 8, !dbg !73
  %call = call i64 @List.len(i64 %fields), !dbg !73
  %i = alloca i64, align 8, !dbg !73
  store i64 0, ptr %i, align 8, !dbg !73
  br label %for.cond, !dbg !73

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !73
  %cmp = icmp slt i64 %i2, %call, !dbg !73
  br i1 %cmp, label %for.body, label %for.end, !dbg !73

for.body:                                         ; preds = %for.cond
  %info3 = load i64, ptr %info, align 8, !dbg !74, !tbaa !18
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !74
  %fields6 = load i64, ptr %field5, align 8, !dbg !74
  %i7 = load i64, ptr %i, align 8, !dbg !74, !tbaa !18
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !74
  %field8 = alloca i64, align 8, !dbg !74
  store i64 %tget, ptr %field8, align 8, !dbg !74
    #dbg_declare(ptr %field8, !59, !DIExpression(), !75)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !76
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !76
  %typ = load i64, ptr %field10, align 8, !dbg !76
  %target11 = load i64, ptr %target, align 8, !dbg !76, !tbaa !18
  %call12 = call i64 @c_type_align(i64 %typ, i64 %target11), !dbg !76
  %fa = alloca i64, align 8, !dbg !76
  store i64 %call12, ptr %fa, align 8, !dbg !76
    #dbg_declare(ptr %fa, !60, !DIExpression(), !77)
  %offset13 = load i64, ptr %offset, align 8, !dbg !78, !tbaa !18
  %rem = srem i64 %offset13, %call12, !dbg !78
  %rem14 = alloca i64, align 8, !dbg !78
  store i64 %rem, ptr %rem14, align 8, !dbg !78
    #dbg_declare(ptr %rem14, !61, !DIExpression(), !79)
  %gt = icmp sgt i64 %rem, 0, !dbg !78
  %gt.i64 = zext i1 %gt to i64, !dbg !78
  %cond = trunc i64 %gt.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !80
  %i.next = add i64 %i.cur, 1, !dbg !80
  store i64 %i.next, ptr %i, align 8, !dbg !80
  br label %for.cond, !dbg !80

for.end:                                          ; preds = %for.cond
  %info23 = load i64, ptr %info, align 8, !dbg !81, !tbaa !18
  %target24 = load i64, ptr %target, align 8, !dbg !81, !tbaa !18
  %call25 = call i64 @c_struct_align(i64 %info23, i64 %target24), !dbg !81
  %sa = alloca i64, align 8, !dbg !81
  store i64 %call25, ptr %sa, align 8, !dbg !81
    #dbg_declare(ptr %sa, !63, !DIExpression(), !82)
  %offset26 = load i64, ptr %offset, align 8, !dbg !83, !tbaa !18
  %rem27 = srem i64 %offset26, %call25, !dbg !83
  %rem2 = alloca i64, align 8, !dbg !83
  store i64 %rem27, ptr %rem2, align 8, !dbg !83
    #dbg_declare(ptr %rem2, !64, !DIExpression(), !84)
  %gt28 = icmp sgt i64 %rem27, 0, !dbg !83
  %gt.i6429 = zext i1 %gt28 to i64, !dbg !83
  %cond30 = trunc i64 %gt.i6429 to i1, !dbg !83
  br i1 %cond30, label %then31, label %else32, !dbg !83

then:                                             ; preds = %for.body
  %offset15 = load i64, ptr %offset, align 8, !dbg !85, !tbaa !18
  %sub = sub i64 %call12, %rem, !dbg !85
  %add = add i64 %offset15, %sub, !dbg !85
  store i64 %add, ptr %offset, align 8, !dbg !85, !tbaa !18
  br label %merge, !dbg !85

else:                                             ; preds = %for.body
  br label %merge, !dbg !85

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !85
  %s.ptr16 = inttoptr i64 %tget to ptr, !dbg !86
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !86
  %typ18 = load i64, ptr %field17, align 8, !dbg !86
  %target19 = load i64, ptr %target, align 8, !dbg !86, !tbaa !18
  %call20 = call i64 @c_type_size(i64 %typ18, i64 %target19), !dbg !86
  %fs = alloca i64, align 8, !dbg !86
  store i64 %call20, ptr %fs, align 8, !dbg !86
    #dbg_declare(ptr %fs, !62, !DIExpression(), !87)
  %offset21 = load i64, ptr %offset, align 8, !dbg !80, !tbaa !18
  %add22 = add i64 %offset21, %call20, !dbg !80
  store i64 %add22, ptr %offset, align 8, !dbg !80, !tbaa !18
  br label %for.inc, !dbg !80

then31:                                           ; preds = %for.end
  %offset34 = load i64, ptr %offset, align 8, !dbg !88, !tbaa !18
  %sub35 = sub i64 %call25, %rem27, !dbg !88
  %add36 = add i64 %offset34, %sub35, !dbg !88
  store i64 %add36, ptr %offset, align 8, !dbg !88, !tbaa !18
  br label %merge33, !dbg !88

else32:                                           ; preds = %for.end
  br label %merge33, !dbg !88

merge33:                                          ; preds = %else32, %then31
  %ifval37 = phi i64 [ %add36, %then31 ], [ 0, %else32 ], !dbg !88
  %offset38 = load i64, ptr %offset, align 8, !dbg !89, !tbaa !18
  ret i64 %offset38, !dbg !89
}

define i64 @c_type_align(i64 %0, i64 %1) !dbg !90 {
entry:
  %t = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %t, align 8, !dbg !22
  %target = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %target, align 8, !dbg !22
  %t1 = load i64, ptr %t, align 8, !dbg !22, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !22
  store i64 0, ptr %match.res, align 8, !dbg !22
  %tag = and i64 %t1, 255, !dbg !22
  %match.cmp = icmp eq i64 %tag, 0, !dbg !22
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !22

match.end:                                        ; preds = %match.next122
  %match.val = load i64, ptr %match.res, align 8, !dbg !91
  ret i64 %match.val, !dbg !91

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !92

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !92
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !92

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !93

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !93
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !93

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !94

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !94
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !94

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !95

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !95
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !95

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !96

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !96
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !96

match.arm14:                                      ; preds = %match.next13
  ret i64 2, !dbg !97

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !97
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !97

match.arm17:                                      ; preds = %match.next16
  ret i64 2, !dbg !98

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !98
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !98

match.arm20:                                      ; preds = %match.next19
  ret i64 4, !dbg !99

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !99
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !99

match.arm23:                                      ; preds = %match.next22
  ret i64 4, !dbg !100

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !100
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !100

match.arm26:                                      ; preds = %match.next25
  %target29 = load i64, ptr %target, align 8, !dbg !101, !tbaa !18
  %s.ptr = inttoptr i64 %target29 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !101
  %long_size = load i64, ptr %field, align 8, !dbg !101
  ret i64 %long_size, !dbg !101

match.next28:                                     ; preds = %match.next25
  %match.cmp31 = icmp eq i64 %tag, 10, !dbg !101
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !101

match.arm30:                                      ; preds = %match.next28
  %target33 = load i64, ptr %target, align 8, !dbg !102, !tbaa !18
  %s.ptr34 = inttoptr i64 %target33 to ptr, !dbg !102
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !102
  %long_size36 = load i64, ptr %field35, align 8, !dbg !102
  ret i64 %long_size36, !dbg !102

match.next32:                                     ; preds = %match.next28
  %match.cmp38 = icmp eq i64 %tag, 11, !dbg !102
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !102

match.arm37:                                      ; preds = %match.next32
  %target40 = load i64, ptr %target, align 8, !dbg !103, !tbaa !18
  %s.ptr41 = inttoptr i64 %target40 to ptr, !dbg !103
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !103
  %long_long_size = load i64, ptr %field42, align 8, !dbg !103
  ret i64 %long_long_size, !dbg !103

match.next39:                                     ; preds = %match.next32
  %match.cmp44 = icmp eq i64 %tag, 12, !dbg !103
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !103

match.arm43:                                      ; preds = %match.next39
  %target46 = load i64, ptr %target, align 8, !dbg !104, !tbaa !18
  %s.ptr47 = inttoptr i64 %target46 to ptr, !dbg !104
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !104
  %long_long_size49 = load i64, ptr %field48, align 8, !dbg !104
  ret i64 %long_long_size49, !dbg !104

match.next45:                                     ; preds = %match.next39
  %match.cmp51 = icmp eq i64 %tag, 13, !dbg !104
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !104

match.arm50:                                      ; preds = %match.next45
  ret i64 4, !dbg !105

match.next52:                                     ; preds = %match.next45
  %match.cmp54 = icmp eq i64 %tag, 14, !dbg !105
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !105

match.arm53:                                      ; preds = %match.next52
  ret i64 8, !dbg !106

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 15, !dbg !106
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !106

match.arm56:                                      ; preds = %match.next55
  %target59 = load i64, ptr %target, align 8, !dbg !107, !tbaa !18
  %s.ptr60 = inttoptr i64 %target59 to ptr, !dbg !107
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 3, !dbg !107
  %size_t_size = load i64, ptr %field61, align 8, !dbg !107
  ret i64 %size_t_size, !dbg !107

match.next58:                                     ; preds = %match.next55
  %match.cmp63 = icmp eq i64 %tag, 16, !dbg !107
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !107

match.arm62:                                      ; preds = %match.next58
  %target65 = load i64, ptr %target, align 8, !dbg !108, !tbaa !18
  %s.ptr66 = inttoptr i64 %target65 to ptr, !dbg !108
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !108
  %size_t_size68 = load i64, ptr %field67, align 8, !dbg !108
  ret i64 %size_t_size68, !dbg !108

match.next64:                                     ; preds = %match.next58
  %match.cmp70 = icmp eq i64 %tag, 17, !dbg !108
  br i1 %match.cmp70, label %match.arm69, label %match.next71, !dbg !108

match.arm69:                                      ; preds = %match.next64
  ret i64 1, !dbg !109

match.next71:                                     ; preds = %match.next64
  %match.cmp73 = icmp eq i64 %tag, 18, !dbg !109
  br i1 %match.cmp73, label %match.arm72, label %match.next74, !dbg !109

match.arm72:                                      ; preds = %match.next71
  ret i64 2, !dbg !110

match.next74:                                     ; preds = %match.next71
  %match.cmp76 = icmp eq i64 %tag, 19, !dbg !110
  br i1 %match.cmp76, label %match.arm75, label %match.next77, !dbg !110

match.arm75:                                      ; preds = %match.next74
  ret i64 4, !dbg !111

match.next77:                                     ; preds = %match.next74
  %match.cmp79 = icmp eq i64 %tag, 20, !dbg !111
  br i1 %match.cmp79, label %match.arm78, label %match.next80, !dbg !111

match.arm78:                                      ; preds = %match.next77
  ret i64 8, !dbg !112

match.next80:                                     ; preds = %match.next77
  %match.cmp82 = icmp eq i64 %tag, 21, !dbg !112
  br i1 %match.cmp82, label %match.arm81, label %match.next83, !dbg !112

match.arm81:                                      ; preds = %match.next80
  ret i64 1, !dbg !113

match.next83:                                     ; preds = %match.next80
  %match.cmp85 = icmp eq i64 %tag, 22, !dbg !113
  br i1 %match.cmp85, label %match.arm84, label %match.next86, !dbg !113

match.arm84:                                      ; preds = %match.next83
  ret i64 2, !dbg !114

match.next86:                                     ; preds = %match.next83
  %match.cmp88 = icmp eq i64 %tag, 23, !dbg !114
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !114

match.arm87:                                      ; preds = %match.next86
  ret i64 4, !dbg !115

match.next89:                                     ; preds = %match.next86
  %match.cmp91 = icmp eq i64 %tag, 24, !dbg !115
  br i1 %match.cmp91, label %match.arm90, label %match.next92, !dbg !115

match.arm90:                                      ; preds = %match.next89
  ret i64 8, !dbg !116

match.next92:                                     ; preds = %match.next89
  %match.cmp94 = icmp eq i64 %tag, 25, !dbg !116
  br i1 %match.cmp94, label %match.arm93, label %match.next95, !dbg !116

match.arm93:                                      ; preds = %match.next92
  ret i64 4, !dbg !117

match.next95:                                     ; preds = %match.next92
  %match.cmp97 = icmp eq i64 %tag, 26, !dbg !117
  br i1 %match.cmp97, label %match.arm96, label %match.next98, !dbg !117

match.arm96:                                      ; preds = %match.next95
  ret i64 8, !dbg !118

match.next98:                                     ; preds = %match.next95
  %match.cmp100 = icmp eq i64 %tag, 27, !dbg !118
  br i1 %match.cmp100, label %match.arm99, label %match.next101, !dbg !118

match.arm99:                                      ; preds = %match.next98
  %payload = ashr i64 %t1, 8, !dbg !118
  %target102 = load i64, ptr %target, align 8, !dbg !119, !tbaa !18
  %s.ptr103 = inttoptr i64 %target102 to ptr, !dbg !119
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 0, !dbg !119
  %pointer_size = load i64, ptr %field104, align 8, !dbg !119
  ret i64 %pointer_size, !dbg !119

match.next101:                                    ; preds = %match.next98
  %match.cmp106 = icmp eq i64 %tag, 28, !dbg !119
  br i1 %match.cmp106, label %match.arm105, label %match.next107, !dbg !119

match.arm105:                                     ; preds = %match.next101
  %payload108 = ashr i64 %t1, 8, !dbg !119
  %target109 = load i64, ptr %target, align 8, !dbg !120, !tbaa !18
  %s.ptr110 = inttoptr i64 %target109 to ptr, !dbg !120
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 0, !dbg !120
  %pointer_size112 = load i64, ptr %field111, align 8, !dbg !120
  ret i64 %pointer_size112, !dbg !120

match.next107:                                    ; preds = %match.next101
  %match.cmp114 = icmp eq i64 %tag, 29, !dbg !120
  br i1 %match.cmp114, label %match.arm113, label %match.next115, !dbg !120

match.arm113:                                     ; preds = %match.next107
  %payload116 = ashr i64 %t1, 8, !dbg !120
  %s.ptr117 = inttoptr i64 %payload116 to ptr, !dbg !121
  %field118 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr117, i32 0, i32 0, !dbg !121
  %elem = load i64, ptr %field118, align 8, !dbg !121
  %target119 = load i64, ptr %target, align 8, !dbg !121, !tbaa !18
  %call = call i64 @c_type_align(i64 %elem, i64 %target119), !dbg !121
  ret i64 %call, !dbg !121

match.next115:                                    ; preds = %match.next107
  %match.cmp121 = icmp eq i64 %tag, 30, !dbg !121
  br i1 %match.cmp121, label %match.arm120, label %match.next122, !dbg !121

match.arm120:                                     ; preds = %match.next115
  %payload123 = ashr i64 %t1, 8, !dbg !121
  %target124 = load i64, ptr %target, align 8, !dbg !122, !tbaa !18
  %call125 = call i64 @c_struct_align(i64 %payload123, i64 %target124), !dbg !122
  ret i64 %call125, !dbg !122

match.next122:                                    ; preds = %match.next115
  %match.cmp127 = icmp eq i64 %tag, 31, !dbg !122
  br i1 %match.cmp127, label %match.arm126, label %match.end, !dbg !122

match.arm126:                                     ; preds = %match.next122
  %payload128 = ashr i64 %t1, 8, !dbg !122
  ret i64 1, !dbg !91
}

define internal i64 @c_struct_align(i64 %0, i64 %1) !dbg !66 {
entry:
  %info = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %info, align 8, !dbg !91
  %target = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %target, align 8, !dbg !91
  %max_align = alloca i64, align 8, !dbg !123
  store i64 1, ptr %max_align, align 8, !dbg !123, !tbaa !18
    #dbg_declare(ptr %max_align, !68, !DIExpression(), !124)
  %info1 = load i64, ptr %info, align 8, !dbg !125, !tbaa !18
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !125
  %fields = load i64, ptr %field, align 8, !dbg !125
  %call = call i64 @List.len(i64 %fields), !dbg !125
  %i = alloca i64, align 8, !dbg !125
  store i64 0, ptr %i, align 8, !dbg !125
  br label %for.cond, !dbg !125

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !125
  %cmp = icmp slt i64 %i2, %call, !dbg !125
  br i1 %cmp, label %for.body, label %for.end, !dbg !125

for.body:                                         ; preds = %for.cond
  %info3 = load i64, ptr %info, align 8, !dbg !126, !tbaa !18
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !126
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !126
  %fields6 = load i64, ptr %field5, align 8, !dbg !126
  %i7 = load i64, ptr %i, align 8, !dbg !126, !tbaa !18
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !126
  %field8 = alloca i64, align 8, !dbg !126
  store i64 %tget, ptr %field8, align 8, !dbg !126
    #dbg_declare(ptr %field8, !69, !DIExpression(), !127)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !128
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !128
  %typ = load i64, ptr %field10, align 8, !dbg !128
  %target11 = load i64, ptr %target, align 8, !dbg !128, !tbaa !18
  %call12 = call i64 @c_type_align(i64 %typ, i64 %target11), !dbg !128
  %fa = alloca i64, align 8, !dbg !128
  store i64 %call12, ptr %fa, align 8, !dbg !128
    #dbg_declare(ptr %fa, !70, !DIExpression(), !129)
  %max_align13 = load i64, ptr %max_align, align 8, !dbg !128, !tbaa !18
  %gt = icmp sgt i64 %call12, %max_align13, !dbg !128
  %gt.i64 = zext i1 %gt to i64, !dbg !128
  %cond = trunc i64 %gt.i64 to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !130
  %i.next = add i64 %i.cur, 1, !dbg !130
  store i64 %i.next, ptr %i, align 8, !dbg !130
  br label %for.cond, !dbg !130

for.end:                                          ; preds = %for.cond
  %max_align14 = load i64, ptr %max_align, align 8, !dbg !130, !tbaa !18
  %target15 = load i64, ptr %target, align 8, !dbg !130, !tbaa !18
  %s.ptr16 = inttoptr i64 %target15 to ptr, !dbg !130
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !130
  %alignment_max = load i64, ptr %field17, align 8, !dbg !130
  %gt18 = icmp sgt i64 %max_align14, %alignment_max, !dbg !130
  %gt.i6419 = zext i1 %gt18 to i64, !dbg !130
  %cond20 = trunc i64 %gt.i6419 to i1, !dbg !130
  br i1 %cond20, label %then21, label %else22, !dbg !130

then:                                             ; preds = %for.body
  store i64 %call12, ptr %max_align, align 8, !dbg !130, !tbaa !18
  br label %merge, !dbg !130

else:                                             ; preds = %for.body
  br label %merge, !dbg !130

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !130
  br label %for.inc, !dbg !130

then21:                                           ; preds = %for.end
  %target24 = load i64, ptr %target, align 8, !dbg !131, !tbaa !18
  %s.ptr25 = inttoptr i64 %target24 to ptr, !dbg !131
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !131
  %alignment_max27 = load i64, ptr %field26, align 8, !dbg !131
  store i64 %alignment_max27, ptr %max_align, align 8, !dbg !131, !tbaa !18
  br label %merge23, !dbg !131

else22:                                           ; preds = %for.end
  br label %merge23, !dbg !131

merge23:                                          ; preds = %else22, %then21
  %ifval28 = phi i64 [ %alignment_max27, %then21 ], [ 0, %else22 ], !dbg !131
  %max_align29 = load i64, ptr %max_align, align 8, !dbg !65, !tbaa !18
  ret i64 %max_align29, !dbg !65
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @c_type_to_llvm(i64 %0, i64 %1) !dbg !132 {
entry:
  %t = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %t, align 8, !dbg !89
  %target = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %target, align 8, !dbg !89
  %t1 = load i64, ptr %t, align 8, !dbg !89, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !89
  store i64 0, ptr %match.res, align 8, !dbg !89
  %tag = and i64 %t1, 255, !dbg !89
  %match.cmp = icmp eq i64 %tag, 0, !dbg !89
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !89

match.end:                                        ; preds = %match.next151
  %match.val = load i64, ptr %match.res, align 8, !dbg !135
  ret i64 %match.val, !dbg !135

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !136

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !136
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !136

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !137

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !137
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !137

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !138

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !138
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !138

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !139

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !139
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !139

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !140

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !140
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !140

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !141

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !141
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !141

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !142

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !142
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !142

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !143

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !143
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !143

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !144

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !144
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !144

match.arm26:                                      ; preds = %match.next25
  %target29 = load i64, ptr %target, align 8, !dbg !144, !tbaa !18
  %s.ptr = inttoptr i64 %target29 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !144
  %long_size = load i64, ptr %field, align 8, !dbg !144
  %eq = icmp eq i64 %long_size, 8, !dbg !144
  %eq.i64 = zext i1 %eq to i64, !dbg !144
  %cond = trunc i64 %eq.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

match.next28:                                     ; preds = %match.next25
  %match.cmp31 = icmp eq i64 %tag, 10, !dbg !145
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !145

then:                                             ; preds = %match.arm26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !146

else:                                             ; preds = %match.arm26
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !145

match.arm30:                                      ; preds = %match.next28
  %target33 = load i64, ptr %target, align 8, !dbg !145, !tbaa !18
  %s.ptr34 = inttoptr i64 %target33 to ptr, !dbg !145
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !145
  %long_size36 = load i64, ptr %field35, align 8, !dbg !145
  %eq37 = icmp eq i64 %long_size36, 8, !dbg !145
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !145
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !145
  br i1 %cond39, label %then40, label %else41, !dbg !145

match.next32:                                     ; preds = %match.next28
  %match.cmp44 = icmp eq i64 %tag, 11, !dbg !147
  br i1 %match.cmp44, label %match.arm43, label %match.next45, !dbg !147

then40:                                           ; preds = %match.arm30
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !148

else41:                                           ; preds = %match.arm30
  br label %merge42, !dbg !148

merge42:                                          ; preds = %else41
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !147

match.arm43:                                      ; preds = %match.next32
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !149

match.next45:                                     ; preds = %match.next32
  %match.cmp47 = icmp eq i64 %tag, 12, !dbg !149
  br i1 %match.cmp47, label %match.arm46, label %match.next48, !dbg !149

match.arm46:                                      ; preds = %match.next45
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !150

match.next48:                                     ; preds = %match.next45
  %match.cmp50 = icmp eq i64 %tag, 13, !dbg !150
  br i1 %match.cmp50, label %match.arm49, label %match.next51, !dbg !150

match.arm49:                                      ; preds = %match.next48
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !151

match.next51:                                     ; preds = %match.next48
  %match.cmp53 = icmp eq i64 %tag, 14, !dbg !151
  br i1 %match.cmp53, label %match.arm52, label %match.next54, !dbg !151

match.arm52:                                      ; preds = %match.next51
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !152

match.next54:                                     ; preds = %match.next51
  %match.cmp56 = icmp eq i64 %tag, 15, !dbg !152
  br i1 %match.cmp56, label %match.arm55, label %match.next57, !dbg !152

match.arm55:                                      ; preds = %match.next54
  %target58 = load i64, ptr %target, align 8, !dbg !152, !tbaa !18
  %s.ptr59 = inttoptr i64 %target58 to ptr, !dbg !152
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 3, !dbg !152
  %size_t_size = load i64, ptr %field60, align 8, !dbg !152
  %eq61 = icmp eq i64 %size_t_size, 8, !dbg !152
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !152
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !152
  br i1 %cond63, label %then64, label %else65, !dbg !152

match.next57:                                     ; preds = %match.next54
  %match.cmp78 = icmp eq i64 %tag, 16, !dbg !153
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !153

then64:                                           ; preds = %match.arm55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !154

else65:                                           ; preds = %match.arm55
  br label %merge66, !dbg !154

merge66:                                          ; preds = %else65
  %target67 = load i64, ptr %target, align 8, !dbg !154, !tbaa !18
  %s.ptr68 = inttoptr i64 %target67 to ptr, !dbg !154
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !154
  %size_t_size70 = load i64, ptr %field69, align 8, !dbg !154
  %eq71 = icmp eq i64 %size_t_size70, 4, !dbg !154
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !154
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !154
  br i1 %cond73, label %then74, label %else75, !dbg !154

then74:                                           ; preds = %merge66
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !155

else75:                                           ; preds = %merge66
  br label %merge76, !dbg !155

merge76:                                          ; preds = %else75
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !153

match.arm77:                                      ; preds = %match.next57
  %target80 = load i64, ptr %target, align 8, !dbg !153, !tbaa !18
  %s.ptr81 = inttoptr i64 %target80 to ptr, !dbg !153
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 3, !dbg !153
  %size_t_size83 = load i64, ptr %field82, align 8, !dbg !153
  %eq84 = icmp eq i64 %size_t_size83, 8, !dbg !153
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !153
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !153
  br i1 %cond86, label %then87, label %else88, !dbg !153

match.next79:                                     ; preds = %match.next57
  %match.cmp101 = icmp eq i64 %tag, 17, !dbg !156
  br i1 %match.cmp101, label %match.arm100, label %match.next102, !dbg !156

then87:                                           ; preds = %match.arm77
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !157

else88:                                           ; preds = %match.arm77
  br label %merge89, !dbg !157

merge89:                                          ; preds = %else88
  %target90 = load i64, ptr %target, align 8, !dbg !157, !tbaa !18
  %s.ptr91 = inttoptr i64 %target90 to ptr, !dbg !157
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 3, !dbg !157
  %size_t_size93 = load i64, ptr %field92, align 8, !dbg !157
  %eq94 = icmp eq i64 %size_t_size93, 4, !dbg !157
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !157
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !157
  br i1 %cond96, label %then97, label %else98, !dbg !157

then97:                                           ; preds = %merge89
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !158

else98:                                           ; preds = %merge89
  br label %merge99, !dbg !158

merge99:                                          ; preds = %else98
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !156

match.arm100:                                     ; preds = %match.next79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !159

match.next102:                                    ; preds = %match.next79
  %match.cmp104 = icmp eq i64 %tag, 18, !dbg !159
  br i1 %match.cmp104, label %match.arm103, label %match.next105, !dbg !159

match.arm103:                                     ; preds = %match.next102
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !160

match.next105:                                    ; preds = %match.next102
  %match.cmp107 = icmp eq i64 %tag, 19, !dbg !160
  br i1 %match.cmp107, label %match.arm106, label %match.next108, !dbg !160

match.arm106:                                     ; preds = %match.next105
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !161

match.next108:                                    ; preds = %match.next105
  %match.cmp110 = icmp eq i64 %tag, 20, !dbg !161
  br i1 %match.cmp110, label %match.arm109, label %match.next111, !dbg !161

match.arm109:                                     ; preds = %match.next108
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !162

match.next111:                                    ; preds = %match.next108
  %match.cmp113 = icmp eq i64 %tag, 21, !dbg !162
  br i1 %match.cmp113, label %match.arm112, label %match.next114, !dbg !162

match.arm112:                                     ; preds = %match.next111
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !163

match.next114:                                    ; preds = %match.next111
  %match.cmp116 = icmp eq i64 %tag, 22, !dbg !163
  br i1 %match.cmp116, label %match.arm115, label %match.next117, !dbg !163

match.arm115:                                     ; preds = %match.next114
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !164

match.next117:                                    ; preds = %match.next114
  %match.cmp119 = icmp eq i64 %tag, 23, !dbg !164
  br i1 %match.cmp119, label %match.arm118, label %match.next120, !dbg !164

match.arm118:                                     ; preds = %match.next117
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !165

match.next120:                                    ; preds = %match.next117
  %match.cmp122 = icmp eq i64 %tag, 24, !dbg !165
  br i1 %match.cmp122, label %match.arm121, label %match.next123, !dbg !165

match.arm121:                                     ; preds = %match.next120
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !166

match.next123:                                    ; preds = %match.next120
  %match.cmp125 = icmp eq i64 %tag, 25, !dbg !166
  br i1 %match.cmp125, label %match.arm124, label %match.next126, !dbg !166

match.arm124:                                     ; preds = %match.next123
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !167

match.next126:                                    ; preds = %match.next123
  %match.cmp128 = icmp eq i64 %tag, 26, !dbg !167
  br i1 %match.cmp128, label %match.arm127, label %match.next129, !dbg !167

match.arm127:                                     ; preds = %match.next126
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !168

match.next129:                                    ; preds = %match.next126
  %match.cmp131 = icmp eq i64 %tag, 27, !dbg !168
  br i1 %match.cmp131, label %match.arm130, label %match.next132, !dbg !168

match.arm130:                                     ; preds = %match.next129
  %payload = ashr i64 %t1, 8, !dbg !168
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !169

match.next132:                                    ; preds = %match.next129
  %match.cmp134 = icmp eq i64 %tag, 28, !dbg !169
  br i1 %match.cmp134, label %match.arm133, label %match.next135, !dbg !169

match.arm133:                                     ; preds = %match.next132
  %payload136 = ashr i64 %t1, 8, !dbg !169
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !170

match.next135:                                    ; preds = %match.next132
  %match.cmp138 = icmp eq i64 %tag, 29, !dbg !170
  br i1 %match.cmp138, label %match.arm137, label %match.next139, !dbg !170

match.arm137:                                     ; preds = %match.next135
  %payload140 = ashr i64 %t1, 8, !dbg !170
  %s.ptr141 = inttoptr i64 %payload140 to ptr, !dbg !171
  %field142 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr141, i32 0, i32 0, !dbg !171
  %elem = load i64, ptr %field142, align 8, !dbg !171
  %target143 = load i64, ptr %target, align 8, !dbg !171, !tbaa !18
  %call = call i64 @c_type_to_llvm(i64 %elem, i64 %target143), !dbg !171
  %elem_ll = alloca i64, align 8, !dbg !171
  store i64 %call, ptr %elem_ll, align 8, !dbg !171
    #dbg_declare(ptr %elem_ll, !134, !DIExpression(), !172)
  %s.ptr144 = inttoptr i64 %payload140 to ptr, !dbg !173
  %field145 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr144, i32 0, i32 1, !dbg !173
  %size = load i64, ptr %field145, align 8, !dbg !173
  %istr = call i64 @__vela_i64_to_string(i64 %size), !dbg !173
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %istr), !dbg !173
  %concat146 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !173
  %concat147 = call i64 @__vela_string_concat(i64 %concat146, i64 %call), !dbg !173
  %concat148 = call i64 @__vela_string_concat(i64 %concat147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !173
  ret i64 %concat148, !dbg !173

match.next139:                                    ; preds = %match.next135
  %match.cmp150 = icmp eq i64 %tag, 30, !dbg !173
  br i1 %match.cmp150, label %match.arm149, label %match.next151, !dbg !173

match.arm149:                                     ; preds = %match.next139
  %payload152 = ashr i64 %t1, 8, !dbg !173
  %target153 = load i64, ptr %target, align 8, !dbg !174, !tbaa !18
  %call154 = call i64 @c_struct_to_llvm(i64 %payload152, i64 %target153), !dbg !174
  ret i64 %call154, !dbg !174

match.next151:                                    ; preds = %match.next139
  %match.cmp156 = icmp eq i64 %tag, 31, !dbg !174
  br i1 %match.cmp156, label %match.arm155, label %match.end, !dbg !174

match.arm155:                                     ; preds = %match.next151
  %payload157 = ashr i64 %t1, 8, !dbg !174
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !135
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @c_struct_to_llvm(i64 %0, i64 %1) !dbg !175 {
entry:
  %info = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %info, align 8, !dbg !135
  %target = alloca i64, align 8, !dbg !135
  store i64 %1, ptr %target, align 8, !dbg !135
  %lb = alloca i64, align 8, !dbg !182
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !182
    #dbg_declare(ptr %lb, !177, !DIExpression(), !183)
  %rb = alloca i64, align 8, !dbg !184
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !184
    #dbg_declare(ptr %rb, !178, !DIExpression(), !185)
  %parts = alloca i64, align 8, !dbg !186
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %parts, align 8, !dbg !186, !tbaa !18
    #dbg_declare(ptr %parts, !179, !DIExpression(), !187)
  %info1 = load i64, ptr %info, align 8, !dbg !188, !tbaa !18
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !188
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !188
  %fields = load i64, ptr %field, align 8, !dbg !188
  %call = call i64 @List.len(i64 %fields), !dbg !188
  %i = alloca i64, align 8, !dbg !188
  store i64 0, ptr %i, align 8, !dbg !188
  br label %for.cond, !dbg !188

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !188
  %cmp = icmp slt i64 %i2, %call, !dbg !188
  br i1 %cmp, label %for.body, label %for.end, !dbg !188

for.body:                                         ; preds = %for.cond
  %info3 = load i64, ptr %info, align 8, !dbg !189, !tbaa !18
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !189
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !189
  %fields6 = load i64, ptr %field5, align 8, !dbg !189
  %i7 = load i64, ptr %i, align 8, !dbg !189, !tbaa !18
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !189
  %field8 = alloca i64, align 8, !dbg !189
  store i64 %tget, ptr %field8, align 8, !dbg !189
    #dbg_declare(ptr %field8, !180, !DIExpression(), !190)
  %i9 = load i64, ptr %i, align 8, !dbg !189, !tbaa !18
  %gt = icmp sgt i64 %i9, 0, !dbg !189
  %gt.i64 = zext i1 %gt to i64, !dbg !189
  %cond = trunc i64 %gt.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !191
  %i.next = add i64 %i.cur, 1, !dbg !191
  store i64 %i.next, ptr %i, align 8, !dbg !191
  br label %for.cond, !dbg !191

for.end:                                          ; preds = %for.cond
  %concat17 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !192
  %parts18 = load i64, ptr %parts, align 8, !dbg !192, !tbaa !18
  %concat19 = call i64 @__vela_string_concat(i64 %concat17, i64 %parts18), !dbg !192
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !192
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !192
  ret i64 %concat21, !dbg !192

then:                                             ; preds = %for.body
  %parts10 = load i64, ptr %parts, align 8, !dbg !193, !tbaa !18
  %concat = call i64 @__vela_string_concat(i64 %parts10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !193
  store i64 %concat, ptr %parts, align 8, !dbg !193, !tbaa !18
  br label %merge, !dbg !193

else:                                             ; preds = %for.body
  br label %merge, !dbg !193

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !193
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !194
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !194
  %typ = load i64, ptr %field12, align 8, !dbg !194
  %target13 = load i64, ptr %target, align 8, !dbg !194, !tbaa !18
  %call14 = call i64 @c_type_to_llvm(i64 %typ, i64 %target13), !dbg !194
  %ft = alloca i64, align 8, !dbg !194
  store i64 %call14, ptr %ft, align 8, !dbg !194
    #dbg_declare(ptr %ft, !181, !DIExpression(), !195)
  %parts15 = load i64, ptr %parts, align 8, !dbg !191, !tbaa !18
  %concat16 = call i64 @__vela_string_concat(i64 %parts15, i64 %call14), !dbg !191
  store i64 %concat16, ptr %parts, align 8, !dbg !191, !tbaa !18
  br label %for.inc, !dbg !191
}

define i64 @vela_type_name_to_c_tag(i64 %0) !dbg !196 {
entry:
  %name = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %name, align 8, !dbg !192
  %name1 = load i64, ptr %name, align 8, !dbg !192, !tbaa !18
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !192
  %cond = trunc i64 %streq to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret i64 0, !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !197, !tbaa !18
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !197
  %cond4 = trunc i64 %streq3 to i1, !dbg !197
  br i1 %cond4, label %then5, label %else6, !dbg !197

then5:                                            ; preds = %merge
  ret i64 1, !dbg !198

else6:                                            ; preds = %merge
  br label %merge7, !dbg !198

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !198, !tbaa !18
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !198
  %cond10 = trunc i64 %streq9 to i1, !dbg !198
  br i1 %cond10, label %then11, label %else12, !dbg !198

then11:                                           ; preds = %merge7
  ret i64 17, !dbg !199

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !199

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !199, !tbaa !18
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !199
  %cond16 = trunc i64 %streq15 to i1, !dbg !199
  br i1 %cond16, label %then17, label %else18, !dbg !199

then17:                                           ; preds = %merge13
  ret i64 21, !dbg !200

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !200

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !200, !tbaa !18
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !200
  %cond22 = trunc i64 %streq21 to i1, !dbg !200
  br i1 %cond22, label %then23, label %else24, !dbg !200

then23:                                           ; preds = %merge19
  ret i64 18, !dbg !201

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !201

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !201, !tbaa !18
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !201
  %cond28 = trunc i64 %streq27 to i1, !dbg !201
  br i1 %cond28, label %then29, label %else30, !dbg !201

then29:                                           ; preds = %merge25
  ret i64 22, !dbg !202

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !202

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !202, !tbaa !18
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !202
  %cond34 = trunc i64 %streq33 to i1, !dbg !202
  br i1 %cond34, label %then35, label %else36, !dbg !202

then35:                                           ; preds = %merge31
  ret i64 19, !dbg !203

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !203

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !203, !tbaa !18
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !203
  %cond40 = trunc i64 %streq39 to i1, !dbg !203
  br i1 %cond40, label %then41, label %else42, !dbg !203

then41:                                           ; preds = %merge37
  ret i64 23, !dbg !204

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !204

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !204, !tbaa !18
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !204
  %cond46 = trunc i64 %streq45 to i1, !dbg !204
  br i1 %cond46, label %then47, label %else48, !dbg !204

then47:                                           ; preds = %merge43
  ret i64 20, !dbg !205

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !205

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !205, !tbaa !18
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !205
  %cond52 = trunc i64 %streq51 to i1, !dbg !205
  br i1 %cond52, label %then53, label %else54, !dbg !205

then53:                                           ; preds = %merge49
  ret i64 24, !dbg !206

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !206

merge55:                                          ; preds = %else54
  %name56 = load i64, ptr %name, align 8, !dbg !206, !tbaa !18
  %streq57 = call i64 @str_eq(i64 %name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !206
  %cond58 = trunc i64 %streq57 to i1, !dbg !206
  br i1 %cond58, label %then59, label %else60, !dbg !206

then59:                                           ; preds = %merge55
  ret i64 25, !dbg !207

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !207

merge61:                                          ; preds = %else60
  %name62 = load i64, ptr %name, align 8, !dbg !207, !tbaa !18
  %streq63 = call i64 @str_eq(i64 %name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !207
  %cond64 = trunc i64 %streq63 to i1, !dbg !207
  br i1 %cond64, label %then65, label %else66, !dbg !207

then65:                                           ; preds = %merge61
  ret i64 26, !dbg !208

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !208

merge67:                                          ; preds = %else66
  ret i64 -1, !dbg !209
}

declare i64 @str_eq(i64, i64)

define i64 @vela_type_name_to_c(i64 %0) !dbg !210 {
entry:
  %name = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %name, align 8, !dbg !209
  %name1 = load i64, ptr %name, align 8, !dbg !209, !tbaa !18
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !209
  %cond = trunc i64 %streq to i1, !dbg !209
  br i1 %cond, label %then, label %else, !dbg !209

then:                                             ; preds = %entry
  ret i64 0, !dbg !211

else:                                             ; preds = %entry
  br label %merge, !dbg !211

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !211, !tbaa !18
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !211
  %cond4 = trunc i64 %streq3 to i1, !dbg !211
  br i1 %cond4, label %then5, label %else6, !dbg !211

then5:                                            ; preds = %merge
  ret i64 1, !dbg !212

else6:                                            ; preds = %merge
  br label %merge7, !dbg !212

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !212, !tbaa !18
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !212
  %cond10 = trunc i64 %streq9 to i1, !dbg !212
  br i1 %cond10, label %then11, label %else12, !dbg !212

then11:                                           ; preds = %merge7
  ret i64 17, !dbg !213

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !213

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !213, !tbaa !18
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !213
  %cond16 = trunc i64 %streq15 to i1, !dbg !213
  br i1 %cond16, label %then17, label %else18, !dbg !213

then17:                                           ; preds = %merge13
  ret i64 21, !dbg !214

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !214

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !214, !tbaa !18
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !214
  %cond22 = trunc i64 %streq21 to i1, !dbg !214
  br i1 %cond22, label %then23, label %else24, !dbg !214

then23:                                           ; preds = %merge19
  ret i64 18, !dbg !215

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !215

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !215, !tbaa !18
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !215
  %cond28 = trunc i64 %streq27 to i1, !dbg !215
  br i1 %cond28, label %then29, label %else30, !dbg !215

then29:                                           ; preds = %merge25
  ret i64 22, !dbg !216

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !216

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !216, !tbaa !18
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !216
  %cond34 = trunc i64 %streq33 to i1, !dbg !216
  br i1 %cond34, label %then35, label %else36, !dbg !216

then35:                                           ; preds = %merge31
  ret i64 19, !dbg !217

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !217

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !217, !tbaa !18
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !217
  %cond40 = trunc i64 %streq39 to i1, !dbg !217
  br i1 %cond40, label %then41, label %else42, !dbg !217

then41:                                           ; preds = %merge37
  ret i64 23, !dbg !218

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !218

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !218, !tbaa !18
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !218
  %cond46 = trunc i64 %streq45 to i1, !dbg !218
  br i1 %cond46, label %then47, label %else48, !dbg !218

then47:                                           ; preds = %merge43
  ret i64 20, !dbg !219

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !219

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !219, !tbaa !18
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !219
  %cond52 = trunc i64 %streq51 to i1, !dbg !219
  br i1 %cond52, label %then53, label %else54, !dbg !219

then53:                                           ; preds = %merge49
  ret i64 24, !dbg !220

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !220

merge55:                                          ; preds = %else54
  %name56 = load i64, ptr %name, align 8, !dbg !220, !tbaa !18
  %streq57 = call i64 @str_eq(i64 %name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !220
  %cond58 = trunc i64 %streq57 to i1, !dbg !220
  br i1 %cond58, label %then59, label %else60, !dbg !220

then59:                                           ; preds = %merge55
  ret i64 25, !dbg !221

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !221

merge61:                                          ; preds = %else60
  %name62 = load i64, ptr %name, align 8, !dbg !221, !tbaa !18
  %streq63 = call i64 @str_eq(i64 %name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !221
  %cond64 = trunc i64 %streq63 to i1, !dbg !221
  br i1 %cond64, label %then65, label %else66, !dbg !221

then65:                                           ; preds = %merge61
  ret i64 26, !dbg !222

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !222

merge67:                                          ; preds = %else66
  %name68 = load i64, ptr %name, align 8, !dbg !222, !tbaa !18
  %streq69 = call i64 @str_eq(i64 %name68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !222
  %cond70 = trunc i64 %streq69 to i1, !dbg !222
  br i1 %cond70, label %then71, label %else72, !dbg !222

then71:                                           ; preds = %merge67
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !223
  store i64 2, ptr %field, align 8, !dbg !223
  %field74 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !223
  store i64 1, ptr %field74, align 8, !dbg !223
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !223
  %shl = shl i64 %struct.i64, 8, !dbg !223
  %enum = or i64 %shl, 27, !dbg !223
  ret i64 %enum, !dbg !223

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !223

merge73:                                          ; preds = %else72
  %struct75 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !224
  %name76 = load i64, ptr %name, align 8, !dbg !224, !tbaa !18
  %field77 = getelementptr inbounds nuw { i64 }, ptr %struct75, i32 0, i32 0, !dbg !224
  store i64 %name76, ptr %field77, align 8, !dbg !224
  %struct.i6478 = ptrtoint ptr %struct75 to i64, !dbg !224
  %shl79 = shl i64 %struct.i6478, 8, !dbg !224
  %enum80 = or i64 %shl79, 31, !dbg !224
  ret i64 %enum80, !dbg !224
}

define i64 @c_type_is_integer(i64 %0) !dbg !225 {
entry:
  %t = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %t, align 8, !dbg !224
  %t1 = load i64, ptr %t, align 8, !dbg !224, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !224
  store i64 0, ptr %match.res, align 8, !dbg !224
  %tag = and i64 %t1, 255, !dbg !224
  %match.cmp = icmp eq i64 %tag, 1, !dbg !224
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !224

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !226
  ret i64 %match.val, !dbg !226

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !227

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !227
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !227

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !228

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 3, !dbg !228
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !228

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !229

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 4, !dbg !229
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !229

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !230

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 5, !dbg !230
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !230

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !231

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 6, !dbg !231
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !231

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !232

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 7, !dbg !232
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !232

match.arm17:                                      ; preds = %match.next16
  ret i64 1, !dbg !233

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 8, !dbg !233
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !233

match.arm20:                                      ; preds = %match.next19
  ret i64 1, !dbg !234

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 9, !dbg !234
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !234

match.arm23:                                      ; preds = %match.next22
  ret i64 1, !dbg !235

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 10, !dbg !235
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !235

match.arm26:                                      ; preds = %match.next25
  ret i64 1, !dbg !236

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 11, !dbg !236
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !236

match.arm29:                                      ; preds = %match.next28
  ret i64 1, !dbg !237

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 12, !dbg !237
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !237

match.arm32:                                      ; preds = %match.next31
  ret i64 1, !dbg !238

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 15, !dbg !238
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !238

match.arm35:                                      ; preds = %match.next34
  ret i64 1, !dbg !239

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 16, !dbg !239
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !239

match.arm38:                                      ; preds = %match.next37
  ret i64 1, !dbg !240

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 17, !dbg !240
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !240

match.arm41:                                      ; preds = %match.next40
  ret i64 1, !dbg !241

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 18, !dbg !241
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !241

match.arm44:                                      ; preds = %match.next43
  ret i64 1, !dbg !242

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 19, !dbg !242
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !242

match.arm47:                                      ; preds = %match.next46
  ret i64 1, !dbg !243

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 20, !dbg !243
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !243

match.arm50:                                      ; preds = %match.next49
  ret i64 1, !dbg !244

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 21, !dbg !244
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !244

match.arm53:                                      ; preds = %match.next52
  ret i64 1, !dbg !245

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 22, !dbg !245
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !245

match.arm56:                                      ; preds = %match.next55
  ret i64 1, !dbg !246

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 23, !dbg !246
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !246

match.arm59:                                      ; preds = %match.next58
  ret i64 1, !dbg !247

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 24, !dbg !247
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !247

match.arm62:                                      ; preds = %match.next61
  ret i64 1, !dbg !248

match.next64:                                     ; preds = %match.next61
  br label %match.arm65, !dbg !248

match.arm65:                                      ; preds = %match.next64
  ret i64 0, !dbg !226
}

define i64 @c_type_is_float(i64 %0) !dbg !249 {
entry:
  %t = alloca i64, align 8, !dbg !226
  store i64 %0, ptr %t, align 8, !dbg !226
  %t1 = load i64, ptr %t, align 8, !dbg !226, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !226
  store i64 0, ptr %match.res, align 8, !dbg !226
  %tag = and i64 %t1, 255, !dbg !226
  %match.cmp = icmp eq i64 %tag, 13, !dbg !226
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !226

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !250
  ret i64 %match.val, !dbg !250

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !251

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 14, !dbg !251
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !251

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !252

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 25, !dbg !252
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !252

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !253

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 26, !dbg !253
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !253

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !254

match.next10:                                     ; preds = %match.next7
  br label %match.arm11, !dbg !254

match.arm11:                                      ; preds = %match.next10
  ret i64 0, !dbg !250
}

define i64 @c_type_is_pointer(i64 %0) !dbg !255 {
entry:
  %t = alloca i64, align 8, !dbg !250
  store i64 %0, ptr %t, align 8, !dbg !250
  %t1 = load i64, ptr %t, align 8, !dbg !250, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !250
  store i64 0, ptr %match.res, align 8, !dbg !250
  %tag = and i64 %t1, 255, !dbg !250
  %match.cmp = icmp eq i64 %tag, 27, !dbg !250
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !250

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !256
  ret i64 %match.val, !dbg !256

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !250
  ret i64 1, !dbg !257

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 28, !dbg !257
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !257

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %t1, 8, !dbg !257
  ret i64 1, !dbg !258

match.next4:                                      ; preds = %match.next
  br label %match.arm6, !dbg !258

match.arm6:                                       ; preds = %match.next4
  ret i64 0, !dbg !256
}

define i64 @c_type_is_signed(i64 %0, i64 %1) !dbg !259 {
entry:
  %t = alloca i64, align 8, !dbg !256
  store i64 %0, ptr %t, align 8, !dbg !256
  %target = alloca i64, align 8, !dbg !256
  store i64 %1, ptr %target, align 8, !dbg !256
  %t1 = load i64, ptr %t, align 8, !dbg !256, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !256
  store i64 0, ptr %match.res, align 8, !dbg !256
  %tag = and i64 %t1, 255, !dbg !256
  %match.cmp = icmp eq i64 %tag, 2, !dbg !256
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !256

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !260
  ret i64 %match.val, !dbg !260

match.arm:                                        ; preds = %entry
  %target2 = load i64, ptr %target, align 8, !dbg !261, !tbaa !18
  %s.ptr = inttoptr i64 %target2 to ptr, !dbg !261
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !261
  %char_is_signed = load i64, ptr %field, align 8, !dbg !261
  ret i64 %char_is_signed, !dbg !261

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 3, !dbg !261
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !261

match.arm3:                                       ; preds = %match.next
  ret i64 1, !dbg !262

match.next5:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 5, !dbg !262
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !262

match.arm6:                                       ; preds = %match.next5
  ret i64 1, !dbg !263

match.next8:                                      ; preds = %match.next5
  %match.cmp10 = icmp eq i64 %tag, 7, !dbg !263
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !263

match.arm9:                                       ; preds = %match.next8
  ret i64 1, !dbg !264

match.next11:                                     ; preds = %match.next8
  %match.cmp13 = icmp eq i64 %tag, 9, !dbg !264
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !264

match.arm12:                                      ; preds = %match.next11
  ret i64 1, !dbg !265

match.next14:                                     ; preds = %match.next11
  %match.cmp16 = icmp eq i64 %tag, 11, !dbg !265
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !265

match.arm15:                                      ; preds = %match.next14
  ret i64 1, !dbg !266

match.next17:                                     ; preds = %match.next14
  %match.cmp19 = icmp eq i64 %tag, 16, !dbg !266
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !266

match.arm18:                                      ; preds = %match.next17
  ret i64 1, !dbg !267

match.next20:                                     ; preds = %match.next17
  %match.cmp22 = icmp eq i64 %tag, 17, !dbg !267
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !267

match.arm21:                                      ; preds = %match.next20
  ret i64 1, !dbg !268

match.next23:                                     ; preds = %match.next20
  %match.cmp25 = icmp eq i64 %tag, 18, !dbg !268
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !268

match.arm24:                                      ; preds = %match.next23
  ret i64 1, !dbg !269

match.next26:                                     ; preds = %match.next23
  %match.cmp28 = icmp eq i64 %tag, 19, !dbg !269
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !269

match.arm27:                                      ; preds = %match.next26
  ret i64 1, !dbg !270

match.next29:                                     ; preds = %match.next26
  %match.cmp31 = icmp eq i64 %tag, 20, !dbg !270
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !270

match.arm30:                                      ; preds = %match.next29
  ret i64 1, !dbg !271

match.next32:                                     ; preds = %match.next29
  %match.cmp34 = icmp eq i64 %tag, 25, !dbg !271
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !271

match.arm33:                                      ; preds = %match.next32
  ret i64 1, !dbg !272

match.next35:                                     ; preds = %match.next32
  %match.cmp37 = icmp eq i64 %tag, 26, !dbg !272
  br i1 %match.cmp37, label %match.arm36, label %match.next38, !dbg !272

match.arm36:                                      ; preds = %match.next35
  ret i64 1, !dbg !273

match.next38:                                     ; preds = %match.next35
  %match.cmp40 = icmp eq i64 %tag, 13, !dbg !273
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !273

match.arm39:                                      ; preds = %match.next38
  ret i64 1, !dbg !274

match.next41:                                     ; preds = %match.next38
  %match.cmp43 = icmp eq i64 %tag, 14, !dbg !274
  br i1 %match.cmp43, label %match.arm42, label %match.next44, !dbg !274

match.arm42:                                      ; preds = %match.next41
  ret i64 1, !dbg !275

match.next44:                                     ; preds = %match.next41
  br label %match.arm45, !dbg !275

match.arm45:                                      ; preds = %match.next44
  ret i64 0, !dbg !260
}

define i64 @c_type_display(i64 %0) !dbg !276 {
entry:
  %t = alloca i64, align 8, !dbg !260
  store i64 %0, ptr %t, align 8, !dbg !260
  %t1 = load i64, ptr %t, align 8, !dbg !260, !tbaa !18
  %match.res = alloca i64, align 8, !dbg !260
  store i64 0, ptr %match.res, align 8, !dbg !260
  %tag = and i64 %t1, 255, !dbg !260
  %match.cmp = icmp eq i64 %tag, 0, !dbg !260
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !260

match.end:                                        ; preds = %match.next111
  %match.val = load i64, ptr %match.res, align 8, !dbg !281
  ret i64 %match.val, !dbg !281

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), !dbg !282

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !282
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !282

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !283

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !283
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !283

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !284

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !284
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !284

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), !dbg !285

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !285
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !285

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !286

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !286
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !286

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), !dbg !287

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !287
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !287

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !288

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !288
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !288

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !289

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !289
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !289

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !290

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !290
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !290

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !291

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !291
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !291

match.arm29:                                      ; preds = %match.next28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), !dbg !292

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !292
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !292

match.arm32:                                      ; preds = %match.next31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !293

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !293
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !293

match.arm35:                                      ; preds = %match.next34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !294

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !294
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !294

match.arm38:                                      ; preds = %match.next37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !295

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !295
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !295

match.arm41:                                      ; preds = %match.next40
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !296

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !296
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !296

match.arm44:                                      ; preds = %match.next43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !297

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !297
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !297

match.arm47:                                      ; preds = %match.next46
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !298

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !298
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !298

match.arm50:                                      ; preds = %match.next49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !299

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !299
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !299

match.arm53:                                      ; preds = %match.next52
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !300

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !300
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !300

match.arm56:                                      ; preds = %match.next55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !301

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !301
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !301

match.arm59:                                      ; preds = %match.next58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !302

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !302
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !302

match.arm62:                                      ; preds = %match.next61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), !dbg !303

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !303
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !303

match.arm65:                                      ; preds = %match.next64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), !dbg !304

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !304
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !304

match.arm68:                                      ; preds = %match.next67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !305

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !305
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !305

match.arm71:                                      ; preds = %match.next70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !306

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !306
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !306

match.arm74:                                      ; preds = %match.next73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !307

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !307
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !307

match.arm77:                                      ; preds = %match.next76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !308

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !308
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !308

match.arm80:                                      ; preds = %match.next79
  %payload = ashr i64 %t1, 8, !dbg !308
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !309
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !309
  %pointee = load i64, ptr %field, align 8, !dbg !309
  %call = call i64 @c_type_display(i64 %pointee), !dbg !309
  %inner = alloca i64, align 8, !dbg !309
  store i64 %call, ptr %inner, align 8, !dbg !309
    #dbg_declare(ptr %inner, !278, !DIExpression(), !310)
  %s.ptr83 = inttoptr i64 %payload to ptr, !dbg !309
  %field84 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !309
  %is_const = load i64, ptr %field84, align 8, !dbg !309
  %cond = trunc i64 %is_const to i1, !dbg !309
  br i1 %cond, label %then, label %else, !dbg !309

match.next82:                                     ; preds = %match.next79
  %match.cmp88 = icmp eq i64 %tag, 28, !dbg !311
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !311

then:                                             ; preds = %match.arm80
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), i64 %call), !dbg !312
  %concat85 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !312
  ret i64 %concat85, !dbg !312

else:                                             ; preds = %match.arm80
  br label %merge, !dbg !312

merge:                                            ; preds = %else
  %concat86 = call i64 @__vela_string_concat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !311
  ret i64 %concat86, !dbg !311

match.arm87:                                      ; preds = %match.next82
  %payload90 = ashr i64 %t1, 8, !dbg !311
  %s.ptr91 = inttoptr i64 %payload90 to ptr, !dbg !313
  %field92 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 1, !dbg !313
  %ret = load i64, ptr %field92, align 8, !dbg !313
  %call93 = call i64 @c_type_display(i64 %ret), !dbg !313
  %ret94 = alloca i64, align 8, !dbg !313
  store i64 %call93, ptr %ret94, align 8, !dbg !313
    #dbg_declare(ptr %ret94, !279, !DIExpression(), !314)
  %concat95 = call i64 @__vela_string_concat(i64 %call93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !315
  ret i64 %concat95, !dbg !315

match.next89:                                     ; preds = %match.next82
  %match.cmp97 = icmp eq i64 %tag, 29, !dbg !315
  br i1 %match.cmp97, label %match.arm96, label %match.next98, !dbg !315

match.arm96:                                      ; preds = %match.next89
  %payload99 = ashr i64 %t1, 8, !dbg !315
  %s.ptr100 = inttoptr i64 %payload99 to ptr, !dbg !316
  %field101 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr100, i32 0, i32 0, !dbg !316
  %elem = load i64, ptr %field101, align 8, !dbg !316
  %call102 = call i64 @c_type_display(i64 %elem), !dbg !316
  %elem103 = alloca i64, align 8, !dbg !316
  store i64 %call102, ptr %elem103, align 8, !dbg !316
    #dbg_declare(ptr %elem103, !280, !DIExpression(), !317)
  %concat104 = call i64 @__vela_string_concat(i64 %call102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !318
  %s.ptr105 = inttoptr i64 %payload99 to ptr, !dbg !318
  %field106 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr105, i32 0, i32 1, !dbg !318
  %size = load i64, ptr %field106, align 8, !dbg !318
  %istr = call i64 @__vela_i64_to_string(i64 %size), !dbg !318
  %concat107 = call i64 @__vela_string_concat(i64 %concat104, i64 %istr), !dbg !318
  %concat108 = call i64 @__vela_string_concat(i64 %concat107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !318
  ret i64 %concat108, !dbg !318

match.next98:                                     ; preds = %match.next89
  %match.cmp110 = icmp eq i64 %tag, 30, !dbg !318
  br i1 %match.cmp110, label %match.arm109, label %match.next111, !dbg !318

match.arm109:                                     ; preds = %match.next98
  %payload112 = ashr i64 %t1, 8, !dbg !318
  %s.ptr113 = inttoptr i64 %payload112 to ptr, !dbg !319
  %field114 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr113, i32 0, i32 0, !dbg !319
  %name = load i64, ptr %field114, align 8, !dbg !319
  %concat115 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), i64 %name), !dbg !319
  ret i64 %concat115, !dbg !319

match.next111:                                    ; preds = %match.next98
  %match.cmp117 = icmp eq i64 %tag, 31, !dbg !319
  br i1 %match.cmp117, label %match.arm116, label %match.end, !dbg !319

match.arm116:                                     ; preds = %match.next111
  %payload118 = ashr i64 %t1, 8, !dbg !319
  %s.ptr119 = inttoptr i64 %payload118 to ptr, !dbg !281
  %field120 = getelementptr inbounds nuw { i64 }, ptr %s.ptr119, i32 0, i32 0, !dbg !281
  %name121 = load i64, ptr %field120, align 8, !dbg !281
  %concat122 = call i64 @__vela_string_concat(i64 %name121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !281
  ret i64 %concat122, !dbg !281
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
!18 = !{!19, !19, i64 0}
!19 = !{!"vela_i64", !20, i64 0}
!20 = !{!"omnipotent_char", !21, i64 0}
!21 = !{!"Vela TBAA"}
!22 = !DILocation(line: 189, column: 30, scope: !14)
!23 = !DILocation(line: 153, column: 25, scope: !14)
!24 = !DILocation(line: 154, column: 25, scope: !14)
!25 = !DILocation(line: 155, column: 25, scope: !14)
!26 = !DILocation(line: 156, column: 26, scope: !14)
!27 = !DILocation(line: 157, column: 26, scope: !14)
!28 = !DILocation(line: 158, column: 26, scope: !14)
!29 = !DILocation(line: 159, column: 27, scope: !14)
!30 = !DILocation(line: 160, column: 24, scope: !14)
!31 = !DILocation(line: 161, column: 25, scope: !14)
!32 = !DILocation(line: 162, column: 25, scope: !14)
!33 = !DILocation(line: 163, column: 26, scope: !14)
!34 = !DILocation(line: 164, column: 29, scope: !14)
!35 = !DILocation(line: 165, column: 30, scope: !14)
!36 = !DILocation(line: 166, column: 26, scope: !14)
!37 = !DILocation(line: 167, column: 27, scope: !14)
!38 = !DILocation(line: 168, column: 26, scope: !14)
!39 = !DILocation(line: 169, column: 29, scope: !14)
!40 = !DILocation(line: 170, column: 23, scope: !14)
!41 = !DILocation(line: 171, column: 24, scope: !14)
!42 = !DILocation(line: 172, column: 24, scope: !14)
!43 = !DILocation(line: 173, column: 24, scope: !14)
!44 = !DILocation(line: 174, column: 23, scope: !14)
!45 = !DILocation(line: 175, column: 24, scope: !14)
!46 = !DILocation(line: 176, column: 24, scope: !14)
!47 = !DILocation(line: 177, column: 24, scope: !14)
!48 = !DILocation(line: 178, column: 24, scope: !14)
!49 = !DILocation(line: 179, column: 24, scope: !14)
!50 = !DILocation(line: 180, column: 27, scope: !14)
!51 = !DILocation(line: 181, column: 31, scope: !14)
!52 = !DILocation(line: 183, column: 13, scope: !14)
!53 = !DILocation(line: 183, scope: !14)
!54 = !DILocation(line: 184, column: 13, scope: !14)
!55 = !DILocation(line: 187, column: 13, scope: !14)
!56 = distinct !DISubprogram(name: "c_struct_size", linkageName: "c_struct_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59, !60, !61, !62, !63, !64}
!58 = !DILocalVariable(name: "offset", scope: !56, file: !1, line: 250, type: !17)
!59 = !DILocalVariable(name: "field", scope: !56, file: !1, line: 252, type: !17)
!60 = !DILocalVariable(name: "fa", scope: !56, file: !1, line: 253, type: !17)
!61 = !DILocalVariable(name: "rem", scope: !56, file: !1, line: 254, type: !17)
!62 = !DILocalVariable(name: "fs", scope: !56, file: !1, line: 258, type: !17)
!63 = !DILocalVariable(name: "sa", scope: !56, file: !1, line: 261, type: !17)
!64 = !DILocalVariable(name: "rem2", scope: !56, file: !1, line: 262, type: !17)
!65 = !DILocation(line: 246, column: 5, scope: !66)
!66 = distinct !DISubprogram(name: "c_struct_align", linkageName: "c_struct_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70}
!68 = !DILocalVariable(name: "max_align", scope: !66, file: !1, line: 235, type: !17)
!69 = !DILocalVariable(name: "field", scope: !66, file: !1, line: 237, type: !17)
!70 = !DILocalVariable(name: "fa", scope: !66, file: !1, line: 238, type: !17)
!71 = !DILocation(line: 250, column: 5, scope: !56)
!72 = !DILocation(line: 250, scope: !56)
!73 = !DILocation(line: 251, column: 5, scope: !56)
!74 = !DILocation(line: 252, column: 9, scope: !56)
!75 = !DILocation(line: 252, scope: !56)
!76 = !DILocation(line: 253, column: 9, scope: !56)
!77 = !DILocation(line: 253, scope: !56)
!78 = !DILocation(line: 254, column: 9, scope: !56)
!79 = !DILocation(line: 254, scope: !56)
!80 = !DILocation(line: 259, column: 16, scope: !56)
!81 = !DILocation(line: 261, column: 5, scope: !56)
!82 = !DILocation(line: 261, scope: !56)
!83 = !DILocation(line: 262, column: 5, scope: !56)
!84 = !DILocation(line: 262, scope: !56)
!85 = !DILocation(line: 256, column: 20, scope: !56)
!86 = !DILocation(line: 258, column: 9, scope: !56)
!87 = !DILocation(line: 258, scope: !56)
!88 = !DILocation(line: 264, column: 16, scope: !56)
!89 = !DILocation(line: 266, column: 5, scope: !56)
!90 = distinct !DISubprogram(name: "c_type_align", linkageName: "c_type_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 230, column: 30, scope: !90)
!92 = !DILocation(line: 195, column: 25, scope: !90)
!93 = !DILocation(line: 196, column: 25, scope: !90)
!94 = !DILocation(line: 197, column: 25, scope: !90)
!95 = !DILocation(line: 198, column: 26, scope: !90)
!96 = !DILocation(line: 199, column: 26, scope: !90)
!97 = !DILocation(line: 200, column: 26, scope: !90)
!98 = !DILocation(line: 201, column: 27, scope: !90)
!99 = !DILocation(line: 202, column: 24, scope: !90)
!100 = !DILocation(line: 203, column: 25, scope: !90)
!101 = !DILocation(line: 204, column: 25, scope: !90)
!102 = !DILocation(line: 205, column: 26, scope: !90)
!103 = !DILocation(line: 206, column: 29, scope: !90)
!104 = !DILocation(line: 207, column: 30, scope: !90)
!105 = !DILocation(line: 208, column: 26, scope: !90)
!106 = !DILocation(line: 209, column: 27, scope: !90)
!107 = !DILocation(line: 210, column: 26, scope: !90)
!108 = !DILocation(line: 211, column: 29, scope: !90)
!109 = !DILocation(line: 212, column: 23, scope: !90)
!110 = !DILocation(line: 213, column: 24, scope: !90)
!111 = !DILocation(line: 214, column: 24, scope: !90)
!112 = !DILocation(line: 215, column: 24, scope: !90)
!113 = !DILocation(line: 216, column: 23, scope: !90)
!114 = !DILocation(line: 217, column: 24, scope: !90)
!115 = !DILocation(line: 218, column: 24, scope: !90)
!116 = !DILocation(line: 219, column: 24, scope: !90)
!117 = !DILocation(line: 220, column: 24, scope: !90)
!118 = !DILocation(line: 221, column: 24, scope: !90)
!119 = !DILocation(line: 222, column: 27, scope: !90)
!120 = !DILocation(line: 223, column: 31, scope: !90)
!121 = !DILocation(line: 225, column: 13, scope: !90)
!122 = !DILocation(line: 228, column: 13, scope: !90)
!123 = !DILocation(line: 235, column: 5, scope: !66)
!124 = !DILocation(line: 235, scope: !66)
!125 = !DILocation(line: 236, column: 5, scope: !66)
!126 = !DILocation(line: 237, column: 9, scope: !66)
!127 = !DILocation(line: 237, scope: !66)
!128 = !DILocation(line: 238, column: 9, scope: !66)
!129 = !DILocation(line: 238, scope: !66)
!130 = !DILocation(line: 240, column: 23, scope: !66)
!131 = !DILocation(line: 244, column: 19, scope: !66)
!132 = distinct !DISubprogram(name: "c_type_to_llvm", linkageName: "c_type_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !133)
!133 = !{!134}
!134 = !DILocalVariable(name: "elem_ll", scope: !132, file: !1, line: 319, type: !17)
!135 = !DILocation(line: 325, column: 30, scope: !132)
!136 = !DILocation(line: 275, column: 25, scope: !132)
!137 = !DILocation(line: 276, column: 25, scope: !132)
!138 = !DILocation(line: 277, column: 25, scope: !132)
!139 = !DILocation(line: 278, column: 26, scope: !132)
!140 = !DILocation(line: 279, column: 26, scope: !132)
!141 = !DILocation(line: 280, column: 26, scope: !132)
!142 = !DILocation(line: 281, column: 27, scope: !132)
!143 = !DILocation(line: 282, column: 24, scope: !132)
!144 = !DILocation(line: 283, column: 25, scope: !132)
!145 = !DILocation(line: 286, column: 13, scope: !132)
!146 = !DILocation(line: 285, column: 40, scope: !132)
!147 = !DILocation(line: 290, column: 13, scope: !132)
!148 = !DILocation(line: 289, column: 40, scope: !132)
!149 = !DILocation(line: 292, column: 29, scope: !132)
!150 = !DILocation(line: 293, column: 30, scope: !132)
!151 = !DILocation(line: 294, column: 26, scope: !132)
!152 = !DILocation(line: 295, column: 27, scope: !132)
!153 = !DILocation(line: 299, column: 13, scope: !132)
!154 = !DILocation(line: 297, column: 42, scope: !132)
!155 = !DILocation(line: 298, column: 42, scope: !132)
!156 = !DILocation(line: 304, column: 13, scope: !132)
!157 = !DILocation(line: 302, column: 42, scope: !132)
!158 = !DILocation(line: 303, column: 42, scope: !132)
!159 = !DILocation(line: 306, column: 23, scope: !132)
!160 = !DILocation(line: 307, column: 24, scope: !132)
!161 = !DILocation(line: 308, column: 24, scope: !132)
!162 = !DILocation(line: 309, column: 24, scope: !132)
!163 = !DILocation(line: 310, column: 23, scope: !132)
!164 = !DILocation(line: 311, column: 24, scope: !132)
!165 = !DILocation(line: 312, column: 24, scope: !132)
!166 = !DILocation(line: 313, column: 24, scope: !132)
!167 = !DILocation(line: 314, column: 24, scope: !132)
!168 = !DILocation(line: 315, column: 24, scope: !132)
!169 = !DILocation(line: 316, column: 27, scope: !132)
!170 = !DILocation(line: 317, column: 31, scope: !132)
!171 = !DILocation(line: 319, column: 13, scope: !132)
!172 = !DILocation(line: 319, scope: !132)
!173 = !DILocation(line: 320, column: 13, scope: !132)
!174 = !DILocation(line: 323, column: 13, scope: !132)
!175 = distinct !DISubprogram(name: "c_struct_to_llvm", linkageName: "c_struct_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178, !179, !180, !181}
!177 = !DILocalVariable(name: "lb", scope: !175, file: !1, line: 330, type: !17)
!178 = !DILocalVariable(name: "rb", scope: !175, file: !1, line: 331, type: !17)
!179 = !DILocalVariable(name: "parts", scope: !175, file: !1, line: 332, type: !17)
!180 = !DILocalVariable(name: "field", scope: !175, file: !1, line: 334, type: !17)
!181 = !DILocalVariable(name: "ft", scope: !175, file: !1, line: 338, type: !17)
!182 = !DILocation(line: 330, column: 5, scope: !175)
!183 = !DILocation(line: 330, scope: !175)
!184 = !DILocation(line: 331, column: 5, scope: !175)
!185 = !DILocation(line: 331, scope: !175)
!186 = !DILocation(line: 332, column: 5, scope: !175)
!187 = !DILocation(line: 332, scope: !175)
!188 = !DILocation(line: 333, column: 5, scope: !175)
!189 = !DILocation(line: 334, column: 9, scope: !175)
!190 = !DILocation(line: 334, scope: !175)
!191 = !DILocation(line: 339, column: 15, scope: !175)
!192 = !DILocation(line: 341, column: 5, scope: !175)
!193 = !DILocation(line: 336, column: 19, scope: !175)
!194 = !DILocation(line: 338, column: 9, scope: !175)
!195 = !DILocation(line: 338, scope: !175)
!196 = distinct !DISubprogram(name: "vela_type_name_to_c_tag", linkageName: "vela_type_name_to_c_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 369, column: 25, scope: !196)
!198 = !DILocation(line: 370, column: 25, scope: !196)
!199 = !DILocation(line: 371, column: 23, scope: !196)
!200 = !DILocation(line: 372, column: 23, scope: !196)
!201 = !DILocation(line: 373, column: 24, scope: !196)
!202 = !DILocation(line: 374, column: 24, scope: !196)
!203 = !DILocation(line: 375, column: 24, scope: !196)
!204 = !DILocation(line: 376, column: 24, scope: !196)
!205 = !DILocation(line: 377, column: 24, scope: !196)
!206 = !DILocation(line: 378, column: 24, scope: !196)
!207 = !DILocation(line: 379, column: 24, scope: !196)
!208 = !DILocation(line: 380, column: 24, scope: !196)
!209 = !DILocation(line: 381, column: 5, scope: !196)
!210 = distinct !DISubprogram(name: "vela_type_name_to_c", linkageName: "vela_type_name_to_c", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!211 = !DILocation(line: 385, column: 25, scope: !210)
!212 = !DILocation(line: 386, column: 25, scope: !210)
!213 = !DILocation(line: 387, column: 23, scope: !210)
!214 = !DILocation(line: 388, column: 23, scope: !210)
!215 = !DILocation(line: 389, column: 24, scope: !210)
!216 = !DILocation(line: 390, column: 24, scope: !210)
!217 = !DILocation(line: 391, column: 24, scope: !210)
!218 = !DILocation(line: 392, column: 24, scope: !210)
!219 = !DILocation(line: 393, column: 24, scope: !210)
!220 = !DILocation(line: 394, column: 24, scope: !210)
!221 = !DILocation(line: 395, column: 24, scope: !210)
!222 = !DILocation(line: 396, column: 24, scope: !210)
!223 = !DILocation(line: 398, column: 9, scope: !210)
!224 = !DILocation(line: 400, column: 5, scope: !210)
!225 = distinct !DISubprogram(name: "c_type_is_integer", linkageName: "c_type_is_integer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!226 = !DILocation(line: 427, column: 16, scope: !225)
!227 = !DILocation(line: 405, column: 25, scope: !225)
!228 = !DILocation(line: 406, column: 25, scope: !225)
!229 = !DILocation(line: 407, column: 26, scope: !225)
!230 = !DILocation(line: 408, column: 26, scope: !225)
!231 = !DILocation(line: 409, column: 26, scope: !225)
!232 = !DILocation(line: 410, column: 27, scope: !225)
!233 = !DILocation(line: 411, column: 24, scope: !225)
!234 = !DILocation(line: 412, column: 25, scope: !225)
!235 = !DILocation(line: 413, column: 25, scope: !225)
!236 = !DILocation(line: 414, column: 26, scope: !225)
!237 = !DILocation(line: 415, column: 29, scope: !225)
!238 = !DILocation(line: 416, column: 30, scope: !225)
!239 = !DILocation(line: 417, column: 26, scope: !225)
!240 = !DILocation(line: 418, column: 29, scope: !225)
!241 = !DILocation(line: 419, column: 23, scope: !225)
!242 = !DILocation(line: 420, column: 24, scope: !225)
!243 = !DILocation(line: 421, column: 24, scope: !225)
!244 = !DILocation(line: 422, column: 24, scope: !225)
!245 = !DILocation(line: 423, column: 23, scope: !225)
!246 = !DILocation(line: 424, column: 24, scope: !225)
!247 = !DILocation(line: 425, column: 24, scope: !225)
!248 = !DILocation(line: 426, column: 24, scope: !225)
!249 = distinct !DISubprogram(name: "c_type_is_float", linkageName: "c_type_is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!250 = !DILocation(line: 437, column: 16, scope: !249)
!251 = !DILocation(line: 433, column: 26, scope: !249)
!252 = !DILocation(line: 434, column: 27, scope: !249)
!253 = !DILocation(line: 435, column: 24, scope: !249)
!254 = !DILocation(line: 436, column: 24, scope: !249)
!255 = distinct !DISubprogram(name: "c_type_is_pointer", linkageName: "c_type_is_pointer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!256 = !DILocation(line: 445, column: 16, scope: !255)
!257 = !DILocation(line: 443, column: 27, scope: !255)
!258 = !DILocation(line: 444, column: 31, scope: !255)
!259 = distinct !DISubprogram(name: "c_type_is_signed", linkageName: "c_type_is_signed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!260 = !DILocation(line: 466, column: 16, scope: !259)
!261 = !DILocation(line: 451, column: 25, scope: !259)
!262 = !DILocation(line: 452, column: 26, scope: !259)
!263 = !DILocation(line: 453, column: 26, scope: !259)
!264 = !DILocation(line: 454, column: 24, scope: !259)
!265 = !DILocation(line: 455, column: 25, scope: !259)
!266 = !DILocation(line: 456, column: 29, scope: !259)
!267 = !DILocation(line: 457, column: 29, scope: !259)
!268 = !DILocation(line: 458, column: 23, scope: !259)
!269 = !DILocation(line: 459, column: 24, scope: !259)
!270 = !DILocation(line: 460, column: 24, scope: !259)
!271 = !DILocation(line: 461, column: 24, scope: !259)
!272 = !DILocation(line: 462, column: 24, scope: !259)
!273 = !DILocation(line: 463, column: 24, scope: !259)
!274 = !DILocation(line: 464, column: 26, scope: !259)
!275 = !DILocation(line: 465, column: 27, scope: !259)
!276 = distinct !DISubprogram(name: "c_type_display", linkageName: "c_type_display", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278, !279, !280}
!278 = !DILocalVariable(name: "inner", scope: !276, file: !1, line: 506, type: !17)
!279 = !DILocalVariable(name: "ret", scope: !276, file: !1, line: 513, type: !17)
!280 = !DILocalVariable(name: "elem", scope: !276, file: !1, line: 517, type: !17)
!281 = !DILocation(line: 524, column: 13, scope: !276)
!282 = !DILocation(line: 478, column: 25, scope: !276)
!283 = !DILocation(line: 479, column: 25, scope: !276)
!284 = !DILocation(line: 480, column: 25, scope: !276)
!285 = !DILocation(line: 481, column: 26, scope: !276)
!286 = !DILocation(line: 482, column: 26, scope: !276)
!287 = !DILocation(line: 483, column: 26, scope: !276)
!288 = !DILocation(line: 484, column: 27, scope: !276)
!289 = !DILocation(line: 485, column: 24, scope: !276)
!290 = !DILocation(line: 486, column: 25, scope: !276)
!291 = !DILocation(line: 487, column: 25, scope: !276)
!292 = !DILocation(line: 488, column: 26, scope: !276)
!293 = !DILocation(line: 489, column: 29, scope: !276)
!294 = !DILocation(line: 490, column: 30, scope: !276)
!295 = !DILocation(line: 491, column: 26, scope: !276)
!296 = !DILocation(line: 492, column: 27, scope: !276)
!297 = !DILocation(line: 493, column: 26, scope: !276)
!298 = !DILocation(line: 494, column: 29, scope: !276)
!299 = !DILocation(line: 495, column: 23, scope: !276)
!300 = !DILocation(line: 496, column: 24, scope: !276)
!301 = !DILocation(line: 497, column: 24, scope: !276)
!302 = !DILocation(line: 498, column: 24, scope: !276)
!303 = !DILocation(line: 499, column: 23, scope: !276)
!304 = !DILocation(line: 500, column: 24, scope: !276)
!305 = !DILocation(line: 501, column: 24, scope: !276)
!306 = !DILocation(line: 502, column: 24, scope: !276)
!307 = !DILocation(line: 503, column: 24, scope: !276)
!308 = !DILocation(line: 504, column: 24, scope: !276)
!309 = !DILocation(line: 506, column: 13, scope: !276)
!310 = !DILocation(line: 506, scope: !276)
!311 = !DILocation(line: 510, column: 13, scope: !276)
!312 = !DILocation(line: 508, column: 17, scope: !276)
!313 = !DILocation(line: 513, column: 13, scope: !276)
!314 = !DILocation(line: 513, scope: !276)
!315 = !DILocation(line: 514, column: 13, scope: !276)
!316 = !DILocation(line: 517, column: 13, scope: !276)
!317 = !DILocation(line: 517, scope: !276)
!318 = !DILocation(line: 518, column: 13, scope: !276)
!319 = !DILocation(line: 521, column: 13, scope: !276)
