; ModuleID = 'bootstrap/stage2/src/tools/bind/c_bind.vl'
source_filename = "bootstrap/stage2/src/tools/bind/c_bind.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.18 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.26 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"*const u8\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"*mut u8\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"*opaque\00" }>
@.vstr.29 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"*const opaque\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"*opaque\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"int\00" }>
@.vstr.33 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unsigned int\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"long\00" }>
@.vstr.35 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unsigned long\00" }>
@.vstr.36 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"long long\00" }>
@.vstr.37 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unsigned long long\00" }>
@.vstr.38 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"float\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"double\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"char\00" }>
@.vstr.41 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unsigned char\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"short\00" }>
@.vstr.43 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"unsigned short\00" }>
@.vstr.44 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.45 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"size_t\00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"int8_t\00" }>
@.vstr.47 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int16_t\00" }>
@.vstr.48 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int32_t\00" }>
@.vstr.49 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int64_t\00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"uint8_t\00" }>
@.vstr.51 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint16_t\00" }>
@.vstr.52 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint32_t\00" }>
@.vstr.53 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint64_t\00" }>
@.vstr.54 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"const char*\00" }>
@.vstr.55 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"char*\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"void*\00" }>
@.vstr.57 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"const void*\00" }>
@.vstr.58 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"void*\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"int\00" }>
@.vstr.61 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"unsigned int\00" }>
@.vstr.62 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"long long\00" }>
@.vstr.63 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unsigned long long\00" }>
@.vstr.64 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"long\00" }>
@.vstr.65 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unsigned long\00" }>
@.vstr.66 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"float\00" }>
@.vstr.67 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"double\00" }>
@.vstr.68 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"char\00" }>
@.vstr.69 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"unsigned char\00" }>
@.vstr.70 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"short\00" }>
@.vstr.71 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"unsigned short\00" }>
@.vstr.72 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.73 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"_Bool\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"size_t\00" }>
@.vstr.75 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"int8_t\00" }>
@.vstr.76 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int16_t\00" }>
@.vstr.77 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int32_t\00" }>
@.vstr.78 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"int64_t\00" }>
@.vstr.79 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"uint8_t\00" }>
@.vstr.80 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint16_t\00" }>
@.vstr.81 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint32_t\00" }>
@.vstr.82 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"uint64_t\00" }>
@.vstr.83 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"const char*\00" }>
@.vstr.84 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"const char *\00" }>
@.vstr.85 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"char*\00" }>
@.vstr.86 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"char *\00" }>
@.vstr.87 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"void*\00" }>
@.vstr.88 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"void *\00" }>
@.vstr.89 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"const void*\00" }>
@.vstr.90 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"const void *\00" }>
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.92 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.93 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"foreign \22C\22 link(\22\00" }>
@.vstr.94 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\22) \00" }>
@.vstr.95 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.96 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"    fn \00" }>
@.vstr.97 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.98 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.99 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.100 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c", ...\00" }>
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.102 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c") void\00" }>
@.vstr.103 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c") \00" }>
@.vstr.104 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.105 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.106 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.107 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.108 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"// Safe wrapper for C function: \00" }>
@.vstr.109 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.110 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"@trust(ffi)\0A\00" }>
@.vstr.111 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.112 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"_safe(\00" }>
@.vstr.113 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.114 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.115 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.116 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c") void\00" }>
@.vstr.117 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c") \00" }>
@.vstr.118 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.119 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.120 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"    unsafe(\22FFI call to \00" }>
@.vstr.121 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\22) \00" }>
@.vstr.122 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.123 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"        \00" }>
@.vstr.124 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.125 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"const result = \00" }>
@.vstr.126 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.127 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.128 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c")\0A\00" }>
@.vstr.129 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.130 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.131 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.132 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"    return result\0A\00" }>
@.vstr.133 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.134 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.135 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.136 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"// Opaque C struct: \00" }>
@.vstr.137 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0Apub struct \00" }>
@.vstr.138 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.139 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" handle: *opaque \00" }>
@.vstr.140 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.141 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"// Mapped from C struct: \00" }>
@.vstr.142 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0Apub struct \00" }>
@.vstr.143 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.144 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.145 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.146 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.147 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.148 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.149 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.150 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.151 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.152 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"Skipping variadic function with no fixed params: \00" }>
@.vstr.153 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"Skipping safe wrapper for variadic function: \00" }>
@.vstr.154 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.155 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"BindGenerator(lib=\00" }>
@.vstr.156 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", funcs=\00" }>
@.vstr.157 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", structs=\00" }>
@.vstr.158 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", errors=\00" }>
@.vstr.159 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", warnings=\00" }>
@.vstr.160 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

declare i64 @println(i64)

define i64 @BindType.Void() {
entry:
  ret i64 0
}

define i64 @BindType.Int() {
entry:
  ret i64 1
}

define i64 @BindType.UInt() {
entry:
  ret i64 2
}

define i64 @BindType.Long() {
entry:
  ret i64 3
}

define i64 @BindType.ULong() {
entry:
  ret i64 4
}

define i64 @BindType.LongLong() {
entry:
  ret i64 5
}

define i64 @BindType.ULongLong() {
entry:
  ret i64 6
}

define i64 @BindType.Float() {
entry:
  ret i64 7
}

define i64 @BindType.Double() {
entry:
  ret i64 8
}

define i64 @BindType.Char() {
entry:
  ret i64 9
}

define i64 @BindType.UChar() {
entry:
  ret i64 10
}

define i64 @BindType.Short() {
entry:
  ret i64 11
}

define i64 @BindType.UShort() {
entry:
  ret i64 12
}

define i64 @BindType.Bool() {
entry:
  ret i64 13
}

define i64 @BindType.SizeT() {
entry:
  ret i64 14
}

define i64 @BindType.Int8() {
entry:
  ret i64 15
}

define i64 @BindType.Int16() {
entry:
  ret i64 16
}

define i64 @BindType.Int32() {
entry:
  ret i64 17
}

define i64 @BindType.Int64() {
entry:
  ret i64 18
}

define i64 @BindType.UInt8() {
entry:
  ret i64 19
}

define i64 @BindType.UInt16() {
entry:
  ret i64 20
}

define i64 @BindType.UInt32() {
entry:
  ret i64 21
}

define i64 @BindType.UInt64() {
entry:
  ret i64 22
}

define i64 @BindType.ConstCharPtr() {
entry:
  ret i64 23
}

define i64 @BindType.CharPtr() {
entry:
  ret i64 24
}

define i64 @BindType.VoidPtr() {
entry:
  ret i64 25
}

define i64 @BindType.ConstVoidPtr() {
entry:
  ret i64 26
}

define i64 @BindType.OpaquePtr() {
entry:
  ret i64 27
}

define i64 @CParam.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CParam.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CParam.__field_get_c_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %c_type = load i64, ptr %f.ptr, align 8
  ret i64 %c_type
}

define i64 @CParam.__field_set_c_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CParam.__field_get_is_pointer(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_pointer = load i64, ptr %f.ptr, align 8
  ret i64 %is_pointer
}

define i64 @CParam.__field_set_is_pointer(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CParam.__field_get_is_const(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_const = load i64, ptr %f.ptr, align 8
  ret i64 %is_const
}

define i64 @CParam.__field_set_is_const(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CFuncDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_return_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %return_type = load i64, ptr %f.ptr, align 8
  ret i64 %return_type
}

define i64 @CFuncDecl.__field_set_return_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @CFuncDecl.__field_set_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_is_variadic(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_variadic = load i64, ptr %f.ptr, align 8
  ret i64 %is_variadic
}

define i64 @CFuncDecl.__field_set_is_variadic(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_lib_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %lib_name = load i64, ptr %f.ptr, align 8
  ret i64 %lib_name
}

define i64 @CFuncDecl.__field_set_lib_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructField.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CStructField.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructField.__field_get_c_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %c_type = load i64, ptr %f.ptr, align 8
  ret i64 %c_type
}

define i64 @CStructField.__field_set_c_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CStructDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructDecl.__field_get_fields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @CStructDecl.__field_set_fields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructDecl.__field_get_is_opaque(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_opaque = load i64, ptr %f.ptr, align 8
  ret i64 %is_opaque
}

define i64 @CStructDecl.__field_set_is_opaque(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingConfig.__field_get_lib_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %lib_name = load i64, ptr %f.ptr, align 8
  ret i64 %lib_name
}

define i64 @BindingConfig.__field_set_lib_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingConfig.__field_get_output_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %output_path = load i64, ptr %f.ptr, align 8
  ret i64 %output_path
}

define i64 @BindingConfig.__field_set_output_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingConfig.__field_get_generate_safe_wrappers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %generate_safe_wrappers = load i64, ptr %f.ptr, align 8
  ret i64 %generate_safe_wrappers
}

define i64 @BindingConfig.__field_set_generate_safe_wrappers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingConfig.__field_get_trust_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %trust_level = load i64, ptr %f.ptr, align 8
  ret i64 %trust_level
}

define i64 @BindingConfig.__field_set_trust_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingOutput.__field_get_foreign_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %foreign_block = load i64, ptr %f.ptr, align 8
  ret i64 %foreign_block
}

define i64 @BindingOutput.__field_set_foreign_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingOutput.__field_get_safe_wrappers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %safe_wrappers = load i64, ptr %f.ptr, align 8
  ret i64 %safe_wrappers
}

define i64 @BindingOutput.__field_set_safe_wrappers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingOutput.__field_get_type_aliases(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %type_aliases = load i64, ptr %f.ptr, align 8
  ret i64 %type_aliases
}

define i64 @BindingOutput.__field_set_type_aliases(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingOutput.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @BindingOutput.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %config = load i64, ptr %f.ptr, align 8
  ret i64 %config
}

define i64 @BindGenerator.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_func_decls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %func_decls = load i64, ptr %f.ptr, align 8
  ret i64 %func_decls
}

define i64 @BindGenerator.__field_set_func_decls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_struct_decls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %struct_decls = load i64, ptr %f.ptr, align 8
  ret i64 %struct_decls
}

define i64 @BindGenerator.__field_set_struct_decls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_output(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %output = load i64, ptr %f.ptr, align 8
  ret i64 %output
}

define i64 @BindGenerator.__field_set_output(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @BindGenerator.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @binding_config_new(i64 %0, i64 %1) !dbg !2 {
entry:
  %lib_name = alloca i64, align 8
  store i64 %0, ptr %lib_name, align 8
  %output_path = alloca i64, align 8
  store i64 %1, ptr %output_path, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %lib_name1 = load i64, ptr %lib_name, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %lib_name1, ptr %field, align 8, !dbg !5
  %output_path2 = load i64, ptr %output_path, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %output_path2, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 1, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 3, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @bind_generator_new(i64 %0) !dbg !10 {
entry:
  %config = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %config, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %config1 = load i64, ptr %config, align 8, !dbg !11, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %config1, ptr %field, align 8, !dbg !11
  %call = call i64 @List.new(), !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %call, ptr %field2, align 8, !dbg !11
  %call3 = call i64 @List.new(), !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %call3, ptr %field4, align 8, !dbg !11
  %struct5 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 0, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 1, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !11
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 2, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !11
  %call9 = call i64 @List.new(), !dbg !11
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 3, !dbg !11
  store i64 %call9, ptr %field10, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct5 to i64, !dbg !11
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %struct.i64, ptr %field11, align 8, !dbg !11
  %call12 = call i64 @List.new(), !dbg !11
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 %call12, ptr %field13, align 8, !dbg !11
  %struct.i6414 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i6414, !dbg !11
}

declare i64 @List.new()

define i64 @c_type_to_vela(i64 %0) !dbg !12 {
entry:
  %ct = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %ct, align 8, !dbg !11
  %ct1 = load i64, ptr %ct, align 8, !dbg !11, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %ct1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next79
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val, !dbg !13

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !14

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !14
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !15

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !15
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !15

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !16

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !16
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !16

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !17

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !17
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !17

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !18

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !18
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !18

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !19

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !19
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !19

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !20

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !20
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !20

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !21

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !21
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !21

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !22

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !22
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !22

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !23

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !23
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !23

match.arm29:                                      ; preds = %match.next28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !24

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !24
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !24

match.arm32:                                      ; preds = %match.next31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !25

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !25
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !25

match.arm35:                                      ; preds = %match.next34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !26

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !26
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !26

match.arm38:                                      ; preds = %match.next37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !27

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !27
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !27

match.arm41:                                      ; preds = %match.next40
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !28

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !28
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !28

match.arm44:                                      ; preds = %match.next43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !29

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !29
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !29

match.arm47:                                      ; preds = %match.next46
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !30

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !30
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !30

match.arm50:                                      ; preds = %match.next49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !31

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !31
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !31

match.arm53:                                      ; preds = %match.next52
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !32

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !32
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !32

match.arm56:                                      ; preds = %match.next55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !33

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !33
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !33

match.arm59:                                      ; preds = %match.next58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !34

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !34
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !34

match.arm62:                                      ; preds = %match.next61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !35

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !35
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !35

match.arm65:                                      ; preds = %match.next64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !36

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !36
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !36

match.arm68:                                      ; preds = %match.next67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !37

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !37
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !37

match.arm71:                                      ; preds = %match.next70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !38

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !38
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !38

match.arm74:                                      ; preds = %match.next73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !39

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !39
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !39

match.arm77:                                      ; preds = %match.next76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !40

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !40
  br i1 %match.cmp81, label %match.arm80, label %match.end, !dbg !40

match.arm80:                                      ; preds = %match.next79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !13
}

define i64 @c_type_name(i64 %0) !dbg !41 {
entry:
  %ct = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %ct, align 8, !dbg !13
  %ct1 = load i64, ptr %ct, align 8, !dbg !13, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %ct1, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next79
  %match.val = load i64, ptr %match.res, align 8, !dbg !42
  ret i64 %match.val, !dbg !42

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !43

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !43
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !43

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !44

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !44
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !44

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !45

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !45
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !45

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !46

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !46
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !46

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !47

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !47
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !47

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !48

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !48
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !48

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !49

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !49
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !49

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !50

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !50
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !50

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !51

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !51
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !51

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !52

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !52
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !52

match.arm29:                                      ; preds = %match.next28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !53

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !53
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !53

match.arm32:                                      ; preds = %match.next31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !54

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !54
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !54

match.arm35:                                      ; preds = %match.next34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !55

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !55
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !55

match.arm38:                                      ; preds = %match.next37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !56

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !56
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !56

match.arm41:                                      ; preds = %match.next40
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !57

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !57
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !57

match.arm44:                                      ; preds = %match.next43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !58

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !58
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !58

match.arm47:                                      ; preds = %match.next46
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !59

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !59
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !59

match.arm50:                                      ; preds = %match.next49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !60

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !60
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !60

match.arm53:                                      ; preds = %match.next52
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !61

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !61
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !61

match.arm56:                                      ; preds = %match.next55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !62

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !62
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !62

match.arm59:                                      ; preds = %match.next58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !63

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !63
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !63

match.arm62:                                      ; preds = %match.next61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !64

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !64
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !64

match.arm65:                                      ; preds = %match.next64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !65

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !65
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !65

match.arm68:                                      ; preds = %match.next67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !66

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !66
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !66

match.arm71:                                      ; preds = %match.next70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !67

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !67
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !67

match.arm74:                                      ; preds = %match.next73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !68

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !68
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !68

match.arm77:                                      ; preds = %match.next76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !69

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !69
  br i1 %match.cmp81, label %match.arm80, label %match.end, !dbg !69

match.arm80:                                      ; preds = %match.next79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !42
}

define i64 @parse_c_type(i64 %0) !dbg !70 {
entry:
  %type_str = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %type_str, align 8, !dbg !42
  %type_str1 = load i64, ptr %type_str, align 8, !dbg !42, !tbaa !6
  %streq = call i64 @str_eq(i64 %type_str1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !42
  %cond = trunc i64 %streq to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 0, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %type_str2 = load i64, ptr %type_str, align 8, !dbg !71, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %type_str2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !71
  %cond4 = trunc i64 %streq3 to i1, !dbg !71
  br i1 %cond4, label %then5, label %else6, !dbg !71

then5:                                            ; preds = %merge
  ret i64 1, !dbg !72

else6:                                            ; preds = %merge
  br label %merge7, !dbg !72

merge7:                                           ; preds = %else6
  %type_str8 = load i64, ptr %type_str, align 8, !dbg !72, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %type_str8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !72
  %cond10 = trunc i64 %streq9 to i1, !dbg !72
  br i1 %cond10, label %then11, label %else12, !dbg !72

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !73

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !73

merge13:                                          ; preds = %else12
  %type_str14 = load i64, ptr %type_str, align 8, !dbg !73, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %type_str14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !73
  %cond16 = trunc i64 %streq15 to i1, !dbg !73
  br i1 %cond16, label %then17, label %else18, !dbg !73

then17:                                           ; preds = %merge13
  ret i64 5, !dbg !74

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !74

merge19:                                          ; preds = %else18
  %type_str20 = load i64, ptr %type_str, align 8, !dbg !74, !tbaa !6
  %streq21 = call i64 @str_eq(i64 %type_str20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !74
  %cond22 = trunc i64 %streq21 to i1, !dbg !74
  br i1 %cond22, label %then23, label %else24, !dbg !74

then23:                                           ; preds = %merge19
  ret i64 6, !dbg !75

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !75

merge25:                                          ; preds = %else24
  %type_str26 = load i64, ptr %type_str, align 8, !dbg !75, !tbaa !6
  %streq27 = call i64 @str_eq(i64 %type_str26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !75
  %cond28 = trunc i64 %streq27 to i1, !dbg !75
  br i1 %cond28, label %then29, label %else30, !dbg !75

then29:                                           ; preds = %merge25
  ret i64 3, !dbg !76

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !76

merge31:                                          ; preds = %else30
  %type_str32 = load i64, ptr %type_str, align 8, !dbg !76, !tbaa !6
  %streq33 = call i64 @str_eq(i64 %type_str32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !76
  %cond34 = trunc i64 %streq33 to i1, !dbg !76
  br i1 %cond34, label %then35, label %else36, !dbg !76

then35:                                           ; preds = %merge31
  ret i64 4, !dbg !77

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !77

merge37:                                          ; preds = %else36
  %type_str38 = load i64, ptr %type_str, align 8, !dbg !77, !tbaa !6
  %streq39 = call i64 @str_eq(i64 %type_str38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !77
  %cond40 = trunc i64 %streq39 to i1, !dbg !77
  br i1 %cond40, label %then41, label %else42, !dbg !77

then41:                                           ; preds = %merge37
  ret i64 7, !dbg !78

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !78

merge43:                                          ; preds = %else42
  %type_str44 = load i64, ptr %type_str, align 8, !dbg !78, !tbaa !6
  %streq45 = call i64 @str_eq(i64 %type_str44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !78
  %cond46 = trunc i64 %streq45 to i1, !dbg !78
  br i1 %cond46, label %then47, label %else48, !dbg !78

then47:                                           ; preds = %merge43
  ret i64 8, !dbg !79

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !79

merge49:                                          ; preds = %else48
  %type_str50 = load i64, ptr %type_str, align 8, !dbg !79, !tbaa !6
  %streq51 = call i64 @str_eq(i64 %type_str50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !79
  %cond52 = trunc i64 %streq51 to i1, !dbg !79
  br i1 %cond52, label %then53, label %else54, !dbg !79

then53:                                           ; preds = %merge49
  ret i64 9, !dbg !80

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !80

merge55:                                          ; preds = %else54
  %type_str56 = load i64, ptr %type_str, align 8, !dbg !80, !tbaa !6
  %streq57 = call i64 @str_eq(i64 %type_str56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !80
  %cond58 = trunc i64 %streq57 to i1, !dbg !80
  br i1 %cond58, label %then59, label %else60, !dbg !80

then59:                                           ; preds = %merge55
  ret i64 10, !dbg !81

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !81

merge61:                                          ; preds = %else60
  %type_str62 = load i64, ptr %type_str, align 8, !dbg !81, !tbaa !6
  %streq63 = call i64 @str_eq(i64 %type_str62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !81
  %cond64 = trunc i64 %streq63 to i1, !dbg !81
  br i1 %cond64, label %then65, label %else66, !dbg !81

then65:                                           ; preds = %merge61
  ret i64 11, !dbg !82

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !82

merge67:                                          ; preds = %else66
  %type_str68 = load i64, ptr %type_str, align 8, !dbg !82, !tbaa !6
  %streq69 = call i64 @str_eq(i64 %type_str68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !82
  %cond70 = trunc i64 %streq69 to i1, !dbg !82
  br i1 %cond70, label %then71, label %else72, !dbg !82

then71:                                           ; preds = %merge67
  ret i64 12, !dbg !83

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !83

merge73:                                          ; preds = %else72
  %type_str74 = load i64, ptr %type_str, align 8, !dbg !83, !tbaa !6
  %streq75 = call i64 @str_eq(i64 %type_str74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !83
  %cond76 = trunc i64 %streq75 to i1, !dbg !83
  br i1 %cond76, label %then77, label %else78, !dbg !83

then77:                                           ; preds = %merge73
  ret i64 13, !dbg !84

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !84

merge79:                                          ; preds = %else78
  %type_str80 = load i64, ptr %type_str, align 8, !dbg !84, !tbaa !6
  %streq81 = call i64 @str_eq(i64 %type_str80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !84
  %cond82 = trunc i64 %streq81 to i1, !dbg !84
  br i1 %cond82, label %then83, label %else84, !dbg !84

then83:                                           ; preds = %merge79
  ret i64 13, !dbg !85

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !85

merge85:                                          ; preds = %else84
  %type_str86 = load i64, ptr %type_str, align 8, !dbg !85, !tbaa !6
  %streq87 = call i64 @str_eq(i64 %type_str86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !85
  %cond88 = trunc i64 %streq87 to i1, !dbg !85
  br i1 %cond88, label %then89, label %else90, !dbg !85

then89:                                           ; preds = %merge85
  ret i64 14, !dbg !86

else90:                                           ; preds = %merge85
  br label %merge91, !dbg !86

merge91:                                          ; preds = %else90
  %type_str92 = load i64, ptr %type_str, align 8, !dbg !86, !tbaa !6
  %streq93 = call i64 @str_eq(i64 %type_str92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !86
  %cond94 = trunc i64 %streq93 to i1, !dbg !86
  br i1 %cond94, label %then95, label %else96, !dbg !86

then95:                                           ; preds = %merge91
  ret i64 15, !dbg !87

else96:                                           ; preds = %merge91
  br label %merge97, !dbg !87

merge97:                                          ; preds = %else96
  %type_str98 = load i64, ptr %type_str, align 8, !dbg !87, !tbaa !6
  %streq99 = call i64 @str_eq(i64 %type_str98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !87
  %cond100 = trunc i64 %streq99 to i1, !dbg !87
  br i1 %cond100, label %then101, label %else102, !dbg !87

then101:                                          ; preds = %merge97
  ret i64 16, !dbg !88

else102:                                          ; preds = %merge97
  br label %merge103, !dbg !88

merge103:                                         ; preds = %else102
  %type_str104 = load i64, ptr %type_str, align 8, !dbg !88, !tbaa !6
  %streq105 = call i64 @str_eq(i64 %type_str104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !88
  %cond106 = trunc i64 %streq105 to i1, !dbg !88
  br i1 %cond106, label %then107, label %else108, !dbg !88

then107:                                          ; preds = %merge103
  ret i64 17, !dbg !89

else108:                                          ; preds = %merge103
  br label %merge109, !dbg !89

merge109:                                         ; preds = %else108
  %type_str110 = load i64, ptr %type_str, align 8, !dbg !89, !tbaa !6
  %streq111 = call i64 @str_eq(i64 %type_str110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !89
  %cond112 = trunc i64 %streq111 to i1, !dbg !89
  br i1 %cond112, label %then113, label %else114, !dbg !89

then113:                                          ; preds = %merge109
  ret i64 18, !dbg !90

else114:                                          ; preds = %merge109
  br label %merge115, !dbg !90

merge115:                                         ; preds = %else114
  %type_str116 = load i64, ptr %type_str, align 8, !dbg !90, !tbaa !6
  %streq117 = call i64 @str_eq(i64 %type_str116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !90
  %cond118 = trunc i64 %streq117 to i1, !dbg !90
  br i1 %cond118, label %then119, label %else120, !dbg !90

then119:                                          ; preds = %merge115
  ret i64 19, !dbg !91

else120:                                          ; preds = %merge115
  br label %merge121, !dbg !91

merge121:                                         ; preds = %else120
  %type_str122 = load i64, ptr %type_str, align 8, !dbg !91, !tbaa !6
  %streq123 = call i64 @str_eq(i64 %type_str122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !91
  %cond124 = trunc i64 %streq123 to i1, !dbg !91
  br i1 %cond124, label %then125, label %else126, !dbg !91

then125:                                          ; preds = %merge121
  ret i64 20, !dbg !92

else126:                                          ; preds = %merge121
  br label %merge127, !dbg !92

merge127:                                         ; preds = %else126
  %type_str128 = load i64, ptr %type_str, align 8, !dbg !92, !tbaa !6
  %streq129 = call i64 @str_eq(i64 %type_str128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !92
  %cond130 = trunc i64 %streq129 to i1, !dbg !92
  br i1 %cond130, label %then131, label %else132, !dbg !92

then131:                                          ; preds = %merge127
  ret i64 21, !dbg !93

else132:                                          ; preds = %merge127
  br label %merge133, !dbg !93

merge133:                                         ; preds = %else132
  %type_str134 = load i64, ptr %type_str, align 8, !dbg !93, !tbaa !6
  %streq135 = call i64 @str_eq(i64 %type_str134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !93
  %cond136 = trunc i64 %streq135 to i1, !dbg !93
  br i1 %cond136, label %then137, label %else138, !dbg !93

then137:                                          ; preds = %merge133
  ret i64 22, !dbg !94

else138:                                          ; preds = %merge133
  br label %merge139, !dbg !94

merge139:                                         ; preds = %else138
  %type_str140 = load i64, ptr %type_str, align 8, !dbg !94, !tbaa !6
  %streq141 = call i64 @str_eq(i64 %type_str140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !94
  %cond142 = trunc i64 %streq141 to i1, !dbg !94
  br i1 %cond142, label %then143, label %else144, !dbg !94

then143:                                          ; preds = %merge139
  ret i64 23, !dbg !95

else144:                                          ; preds = %merge139
  br label %merge145, !dbg !95

merge145:                                         ; preds = %else144
  %type_str146 = load i64, ptr %type_str, align 8, !dbg !95, !tbaa !6
  %streq147 = call i64 @str_eq(i64 %type_str146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !95
  %cond148 = trunc i64 %streq147 to i1, !dbg !95
  br i1 %cond148, label %then149, label %else150, !dbg !95

then149:                                          ; preds = %merge145
  ret i64 23, !dbg !96

else150:                                          ; preds = %merge145
  br label %merge151, !dbg !96

merge151:                                         ; preds = %else150
  %type_str152 = load i64, ptr %type_str, align 8, !dbg !96, !tbaa !6
  %streq153 = call i64 @str_eq(i64 %type_str152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !96
  %cond154 = trunc i64 %streq153 to i1, !dbg !96
  br i1 %cond154, label %then155, label %else156, !dbg !96

then155:                                          ; preds = %merge151
  ret i64 24, !dbg !97

else156:                                          ; preds = %merge151
  br label %merge157, !dbg !97

merge157:                                         ; preds = %else156
  %type_str158 = load i64, ptr %type_str, align 8, !dbg !97, !tbaa !6
  %streq159 = call i64 @str_eq(i64 %type_str158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !97
  %cond160 = trunc i64 %streq159 to i1, !dbg !97
  br i1 %cond160, label %then161, label %else162, !dbg !97

then161:                                          ; preds = %merge157
  ret i64 24, !dbg !98

else162:                                          ; preds = %merge157
  br label %merge163, !dbg !98

merge163:                                         ; preds = %else162
  %type_str164 = load i64, ptr %type_str, align 8, !dbg !98, !tbaa !6
  %streq165 = call i64 @str_eq(i64 %type_str164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !98
  %cond166 = trunc i64 %streq165 to i1, !dbg !98
  br i1 %cond166, label %then167, label %else168, !dbg !98

then167:                                          ; preds = %merge163
  ret i64 25, !dbg !99

else168:                                          ; preds = %merge163
  br label %merge169, !dbg !99

merge169:                                         ; preds = %else168
  %type_str170 = load i64, ptr %type_str, align 8, !dbg !99, !tbaa !6
  %streq171 = call i64 @str_eq(i64 %type_str170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !99
  %cond172 = trunc i64 %streq171 to i1, !dbg !99
  br i1 %cond172, label %then173, label %else174, !dbg !99

then173:                                          ; preds = %merge169
  ret i64 25, !dbg !100

else174:                                          ; preds = %merge169
  br label %merge175, !dbg !100

merge175:                                         ; preds = %else174
  %type_str176 = load i64, ptr %type_str, align 8, !dbg !100, !tbaa !6
  %streq177 = call i64 @str_eq(i64 %type_str176, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !100
  %cond178 = trunc i64 %streq177 to i1, !dbg !100
  br i1 %cond178, label %then179, label %else180, !dbg !100

then179:                                          ; preds = %merge175
  ret i64 26, !dbg !101

else180:                                          ; preds = %merge175
  br label %merge181, !dbg !101

merge181:                                         ; preds = %else180
  %type_str182 = load i64, ptr %type_str, align 8, !dbg !101, !tbaa !6
  %streq183 = call i64 @str_eq(i64 %type_str182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !101
  %cond184 = trunc i64 %streq183 to i1, !dbg !101
  br i1 %cond184, label %then185, label %else186, !dbg !101

then185:                                          ; preds = %merge181
  ret i64 26, !dbg !102

else186:                                          ; preds = %merge181
  br label %merge187, !dbg !102

merge187:                                         ; preds = %else186
  ret i64 27, !dbg !103
}

declare i64 @str_eq(i64, i64)

define i64 @bind_generator_add_func(i64 %0, i64 %1) !dbg !104 {
entry:
  %gen = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %gen, align 8, !dbg !103
  %decl = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %decl, align 8, !dbg !103
  %gen1 = load i64, ptr %gen, align 8, !dbg !103, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !103
  %func_decls = load i64, ptr %field, align 8, !dbg !103
  %decl2 = load i64, ptr %decl, align 8, !dbg !103, !tbaa !6
  %call = call i64 @List.push(i64 %func_decls, i64 %decl2), !dbg !103
  ret i64 %call, !dbg !103
}

declare i64 @List.push(i64, i64)

define i64 @bind_generator_add_struct(i64 %0, i64 %1) !dbg !105 {
entry:
  %gen = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %gen, align 8, !dbg !103
  %decl = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %decl, align 8, !dbg !103
  %gen1 = load i64, ptr %gen, align 8, !dbg !103, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !103
  %struct_decls = load i64, ptr %field, align 8, !dbg !103
  %decl2 = load i64, ptr %decl, align 8, !dbg !103, !tbaa !6
  %call = call i64 @List.push(i64 %struct_decls, i64 %decl2), !dbg !103
  ret i64 %call, !dbg !103
}

define i64 @generate_foreign_block(i64 %0) !dbg !106 {
entry:
  %gen = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %gen, align 8, !dbg !103
  %lb = alloca i64, align 8, !dbg !118
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !118
    #dbg_declare(ptr %lb, !108, !DIExpression(), !119)
  %rb = alloca i64, align 8, !dbg !120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !120
    #dbg_declare(ptr %rb, !110, !DIExpression(), !121)
  %gen1 = load i64, ptr %gen, align 8, !dbg !122, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !122
  %config = load i64, ptr %field, align 8, !dbg !122
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !122
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !122
  %lib_name = load i64, ptr %field3, align 8, !dbg !122
  %lib = alloca i64, align 8, !dbg !122
  store i64 %lib_name, ptr %lib, align 8, !dbg !122
    #dbg_declare(ptr %lib, !111, !DIExpression(), !123)
  %out = alloca i64, align 8, !dbg !124
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), i64 %lib_name), !dbg !124
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !124
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !124
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !124
  store i64 %concat6, ptr %out, align 8, !dbg !124, !tbaa !6
    #dbg_declare(ptr %out, !112, !DIExpression(), !125)
  %gen7 = load i64, ptr %gen, align 8, !dbg !126, !tbaa !6
  %s.ptr8 = inttoptr i64 %gen7 to ptr, !dbg !126
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !126
  %func_decls = load i64, ptr %field9, align 8, !dbg !126
  %call = call i64 @List.len(i64 %func_decls), !dbg !126
  %i = alloca i64, align 8, !dbg !126
  store i64 0, ptr %i, align 8, !dbg !126
  br label %for.cond, !dbg !126

for.cond:                                         ; preds = %for.inc, %entry
  %i10 = load i64, ptr %i, align 8, !dbg !126
  %cmp = icmp slt i64 %i10, %call, !dbg !126
  br i1 %cmp, label %for.body, label %for.end, !dbg !126

for.body:                                         ; preds = %for.cond
  %gen11 = load i64, ptr %gen, align 8, !dbg !127, !tbaa !6
  %s.ptr12 = inttoptr i64 %gen11 to ptr, !dbg !127
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !127
  %func_decls14 = load i64, ptr %field13, align 8, !dbg !127
  %i15 = load i64, ptr %i, align 8, !dbg !127, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %func_decls14, i64 %i15), !dbg !127
  %decl = alloca i64, align 8, !dbg !127
  store i64 %tget, ptr %decl, align 8, !dbg !127
    #dbg_declare(ptr %decl, !113, !DIExpression(), !128)
  %s.ptr16 = inttoptr i64 %tget to ptr, !dbg !127
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !127
  %is_variadic = load i64, ptr %field17, align 8, !dbg !127
  %cond = trunc i64 %is_variadic to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

for.inc:                                          ; preds = %merge92
  %i.cur107 = load i64, ptr %i, align 8, !dbg !129
  %i.next108 = add i64 %i.cur107, 1, !dbg !129
  store i64 %i.next108, ptr %i, align 8, !dbg !129
  br label %for.cond, !dbg !129

for.end:                                          ; preds = %for.cond
  %out109 = load i64, ptr %out, align 8, !dbg !130, !tbaa !6
  %istr110 = call i64 @__vela_i64_to_string(i64 %out109), !dbg !130
  %concat111 = call i64 @__vela_string_concat(i64 %istr110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !130
  %concat112 = call i64 @__vela_string_concat(i64 %concat111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !130
  store i64 %concat112, ptr %out, align 8, !dbg !130, !tbaa !6
  %out113 = load i64, ptr %out, align 8, !dbg !131, !tbaa !6
  ret i64 %out113, !dbg !131

then:                                             ; preds = %for.body
  %s.ptr18 = inttoptr i64 %tget to ptr, !dbg !127
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !127
  %params = load i64, ptr %field19, align 8, !dbg !127
  %call20 = call i64 @List.len(i64 %params), !dbg !127
  %eq = icmp eq i64 %call20, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond21 = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond21, label %then22, label %else23, !dbg !127

else:                                             ; preds = %for.body
  br label %merge, !dbg !132

merge:                                            ; preds = %else, %merge24
  %ifval25 = phi i64 [ %ifval, %merge24 ], [ 0, %else ], !dbg !132
  %sig = alloca i64, align 8, !dbg !133
  %s.ptr26 = inttoptr i64 %tget to ptr, !dbg !133
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !133
  %name = load i64, ptr %field27, align 8, !dbg !133
  %concat28 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 %name), !dbg !133
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !133
  store i64 %concat29, ptr %sig, align 8, !dbg !133, !tbaa !6
    #dbg_declare(ptr %sig, !114, !DIExpression(), !134)
  %s.ptr30 = inttoptr i64 %tget to ptr, !dbg !135
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !135
  %params32 = load i64, ptr %field31, align 8, !dbg !135
  %call33 = call i64 @List.len(i64 %params32), !dbg !135
  %j = alloca i64, align 8, !dbg !135
  store i64 0, ptr %j, align 8, !dbg !135
  br label %for.cond34, !dbg !135

then22:                                           ; preds = %then
  br label %merge24, !dbg !132

else23:                                           ; preds = %then
  br label %merge24, !dbg !132

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ 0, %then22 ], [ 0, %else23 ], !dbg !132
  br label %merge, !dbg !132

for.cond34:                                       ; preds = %for.inc36, %merge
  %i38 = load i64, ptr %j, align 8, !dbg !135
  %cmp39 = icmp slt i64 %i38, %call33, !dbg !135
  br i1 %cmp39, label %for.body35, label %for.end37, !dbg !135

for.body35:                                       ; preds = %for.cond34
  %s.ptr40 = inttoptr i64 %tget to ptr, !dbg !136
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !136
  %params42 = load i64, ptr %field41, align 8, !dbg !136
  %j43 = load i64, ptr %j, align 8, !dbg !136, !tbaa !6
  %tget44 = call i64 @__typed_list_get_8(i64 %params42, i64 %j43), !dbg !136
  %p = alloca i64, align 8, !dbg !136
  store i64 %tget44, ptr %p, align 8, !dbg !136
    #dbg_declare(ptr %p, !115, !DIExpression(), !137)
  %j45 = load i64, ptr %j, align 8, !dbg !136, !tbaa !6
  %gt = icmp sgt i64 %j45, 0, !dbg !136
  %gt.i64 = zext i1 %gt to i64, !dbg !136
  %cond46 = trunc i64 %gt.i64 to i1, !dbg !136
  br i1 %cond46, label %then47, label %else48, !dbg !136

for.inc36:                                        ; preds = %merge49
  %i.cur = load i64, ptr %j, align 8, !dbg !138
  %i.next = add i64 %i.cur, 1, !dbg !138
  store i64 %i.next, ptr %j, align 8, !dbg !138
  br label %for.cond34, !dbg !138

for.end37:                                        ; preds = %for.cond34
  %s.ptr64 = inttoptr i64 %tget to ptr, !dbg !138
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 3, !dbg !138
  %is_variadic66 = load i64, ptr %field65, align 8, !dbg !138
  %cond67 = trunc i64 %is_variadic66 to i1, !dbg !138
  br i1 %cond67, label %then68, label %else69, !dbg !138

then47:                                           ; preds = %for.body35
  %sig50 = load i64, ptr %sig, align 8, !dbg !139, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %sig50), !dbg !139
  %concat51 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !139
  store i64 %concat51, ptr %sig, align 8, !dbg !139, !tbaa !6
  br label %merge49, !dbg !139

else48:                                           ; preds = %for.body35
  br label %merge49, !dbg !139

merge49:                                          ; preds = %else48, %then47
  %ifval52 = phi i64 [ %concat51, %then47 ], [ 0, %else48 ], !dbg !139
  %s.ptr53 = inttoptr i64 %tget44 to ptr, !dbg !140
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !140
  %c_type = load i64, ptr %field54, align 8, !dbg !140
  %call55 = call i64 @c_type_to_vela(i64 %c_type), !dbg !140
  %vt = alloca i64, align 8, !dbg !140
  store i64 %call55, ptr %vt, align 8, !dbg !140
    #dbg_declare(ptr %vt, !116, !DIExpression(), !141)
  %sig56 = load i64, ptr %sig, align 8, !dbg !138, !tbaa !6
  %istr57 = call i64 @__vela_i64_to_string(i64 %sig56), !dbg !138
  %s.ptr58 = inttoptr i64 %tget44 to ptr, !dbg !138
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 0, !dbg !138
  %name60 = load i64, ptr %field59, align 8, !dbg !138
  %concat61 = call i64 @__vela_string_concat(i64 %istr57, i64 %name60), !dbg !138
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !138
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 %call55), !dbg !138
  store i64 %concat63, ptr %sig, align 8, !dbg !138, !tbaa !6
  br label %for.inc36, !dbg !138

then68:                                           ; preds = %for.end37
  %s.ptr71 = inttoptr i64 %tget to ptr, !dbg !138
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !138
  %params73 = load i64, ptr %field72, align 8, !dbg !138
  %call74 = call i64 @List.len(i64 %params73), !dbg !138
  %gt75 = icmp sgt i64 %call74, 0, !dbg !138
  %gt.i6476 = zext i1 %gt75 to i64, !dbg !138
  %cond77 = trunc i64 %gt.i6476 to i1, !dbg !138
  br i1 %cond77, label %then78, label %else79, !dbg !138

else69:                                           ; preds = %for.end37
  br label %merge70, !dbg !142

merge70:                                          ; preds = %else69, %merge80
  %ifval85 = phi i64 [ %ifval84, %merge80 ], [ 0, %else69 ], !dbg !142
  %s.ptr86 = inttoptr i64 %tget to ptr, !dbg !143
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 1, !dbg !143
  %return_type = load i64, ptr %field87, align 8, !dbg !143
  %call88 = call i64 @c_type_to_vela(i64 %return_type), !dbg !143
  %ret = alloca i64, align 8, !dbg !143
  store i64 %call88, ptr %ret, align 8, !dbg !143
    #dbg_declare(ptr %ret, !117, !DIExpression(), !144)
  %streq = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !143
  %cond89 = trunc i64 %streq to i1, !dbg !143
  br i1 %cond89, label %then90, label %else91, !dbg !143

then78:                                           ; preds = %then68
  %sig81 = load i64, ptr %sig, align 8, !dbg !142, !tbaa !6
  %istr82 = call i64 @__vela_i64_to_string(i64 %sig81), !dbg !142
  %concat83 = call i64 @__vela_string_concat(i64 %istr82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !142
  store i64 %concat83, ptr %sig, align 8, !dbg !142, !tbaa !6
  br label %merge80, !dbg !142

else79:                                           ; preds = %then68
  br label %merge80, !dbg !142

merge80:                                          ; preds = %else79, %then78
  %ifval84 = phi i64 [ %concat83, %then78 ], [ 0, %else79 ], !dbg !142
  br label %merge70, !dbg !142

then90:                                           ; preds = %merge70
  %sig93 = load i64, ptr %sig, align 8, !dbg !145, !tbaa !6
  %istr94 = call i64 @__vela_i64_to_string(i64 %sig93), !dbg !145
  %concat95 = call i64 @__vela_string_concat(i64 %istr94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !145
  store i64 %concat95, ptr %sig, align 8, !dbg !145, !tbaa !6
  br label %merge92, !dbg !145

else91:                                           ; preds = %merge70
  %sig96 = load i64, ptr %sig, align 8, !dbg !146, !tbaa !6
  %istr97 = call i64 @__vela_i64_to_string(i64 %sig96), !dbg !146
  %concat98 = call i64 @__vela_string_concat(i64 %istr97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !146
  %concat99 = call i64 @__vela_string_concat(i64 %concat98, i64 %call88), !dbg !146
  store i64 %concat99, ptr %sig, align 8, !dbg !146, !tbaa !6
  br label %merge92, !dbg !146

merge92:                                          ; preds = %else91, %then90
  %ifval100 = phi i64 [ %concat95, %then90 ], [ %concat99, %else91 ], !dbg !146
  %out101 = load i64, ptr %out, align 8, !dbg !129, !tbaa !6
  %istr102 = call i64 @__vela_i64_to_string(i64 %out101), !dbg !129
  %sig103 = load i64, ptr %sig, align 8, !dbg !129, !tbaa !6
  %istr104 = call i64 @__vela_i64_to_string(i64 %sig103), !dbg !129
  %concat105 = call i64 @__vela_string_concat(i64 %istr102, i64 %istr104), !dbg !129
  %concat106 = call i64 @__vela_string_concat(i64 %concat105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !129
  store i64 %concat106, ptr %out, align 8, !dbg !129, !tbaa !6
  br label %for.inc, !dbg !129
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @generate_safe_wrapper(i64 %0, i64 %1) !dbg !147 {
entry:
  %decl = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %decl, align 8, !dbg !131
  %lib_name = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %lib_name, align 8, !dbg !131
  %lb = alloca i64, align 8, !dbg !159
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !159
    #dbg_declare(ptr %lb, !149, !DIExpression(), !160)
  %rb = alloca i64, align 8, !dbg !161
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !161
    #dbg_declare(ptr %rb, !150, !DIExpression(), !162)
  %wrapper = alloca i64, align 8, !dbg !163
  %decl1 = load i64, ptr %decl, align 8, !dbg !163, !tbaa !6
  %s.ptr = inttoptr i64 %decl1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !163
  %name = load i64, ptr %field, align 8, !dbg !163
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), i64 %name), !dbg !163
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !163
  store i64 %concat2, ptr %wrapper, align 8, !dbg !163, !tbaa !6
    #dbg_declare(ptr %wrapper, !151, !DIExpression(), !164)
  %trust_line = alloca i64, align 8, !dbg !165
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), ptr %trust_line, align 8, !dbg !165
    #dbg_declare(ptr %trust_line, !152, !DIExpression(), !166)
  %wrapper3 = load i64, ptr %wrapper, align 8, !dbg !167, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %wrapper3), !dbg !167
  %concat4 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !167
  store i64 %concat4, ptr %wrapper, align 8, !dbg !167, !tbaa !6
  %sig = alloca i64, align 8, !dbg !168
  %decl5 = load i64, ptr %decl, align 8, !dbg !168, !tbaa !6
  %s.ptr6 = inttoptr i64 %decl5 to ptr, !dbg !168
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !168
  %name8 = load i64, ptr %field7, align 8, !dbg !168
  %concat9 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), i64 %name8), !dbg !168
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !168
  store i64 %concat10, ptr %sig, align 8, !dbg !168, !tbaa !6
    #dbg_declare(ptr %sig, !153, !DIExpression(), !169)
  %decl11 = load i64, ptr %decl, align 8, !dbg !170, !tbaa !6
  %s.ptr12 = inttoptr i64 %decl11 to ptr, !dbg !170
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !170
  %params = load i64, ptr %field13, align 8, !dbg !170
  %call = call i64 @List.len(i64 %params), !dbg !170
  %j = alloca i64, align 8, !dbg !170
  store i64 0, ptr %j, align 8, !dbg !170
  br label %for.cond, !dbg !170

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %j, align 8, !dbg !170
  %cmp = icmp slt i64 %i, %call, !dbg !170
  br i1 %cmp, label %for.body, label %for.end, !dbg !170

for.body:                                         ; preds = %for.cond
  %decl14 = load i64, ptr %decl, align 8, !dbg !171, !tbaa !6
  %s.ptr15 = inttoptr i64 %decl14 to ptr, !dbg !171
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !171
  %params17 = load i64, ptr %field16, align 8, !dbg !171
  %j18 = load i64, ptr %j, align 8, !dbg !171, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %params17, i64 %j18), !dbg !171
  %p = alloca i64, align 8, !dbg !171
  store i64 %tget, ptr %p, align 8, !dbg !171
    #dbg_declare(ptr %p, !154, !DIExpression(), !172)
  %j19 = load i64, ptr %j, align 8, !dbg !171, !tbaa !6
  %gt = icmp sgt i64 %j19, 0, !dbg !171
  %gt.i64 = zext i1 %gt to i64, !dbg !171
  %cond = trunc i64 %gt.i64 to i1, !dbg !171
  br i1 %cond, label %then, label %else, !dbg !171

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !173
  %i.next = add i64 %i.cur, 1, !dbg !173
  store i64 %i.next, ptr %j, align 8, !dbg !173
  br label %for.cond, !dbg !173

for.end:                                          ; preds = %for.cond
  %decl34 = load i64, ptr %decl, align 8, !dbg !174, !tbaa !6
  %s.ptr35 = inttoptr i64 %decl34 to ptr, !dbg !174
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !174
  %return_type = load i64, ptr %field36, align 8, !dbg !174
  %call37 = call i64 @c_type_to_vela(i64 %return_type), !dbg !174
  %ret = alloca i64, align 8, !dbg !174
  store i64 %call37, ptr %ret, align 8, !dbg !174
    #dbg_declare(ptr %ret, !156, !DIExpression(), !175)
  %streq = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !174
  %cond38 = trunc i64 %streq to i1, !dbg !174
  br i1 %cond38, label %then39, label %else40, !dbg !174

then:                                             ; preds = %for.body
  %sig20 = load i64, ptr %sig, align 8, !dbg !176, !tbaa !6
  %istr21 = call i64 @__vela_i64_to_string(i64 %sig20), !dbg !176
  %concat22 = call i64 @__vela_string_concat(i64 %istr21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !176
  store i64 %concat22, ptr %sig, align 8, !dbg !176, !tbaa !6
  br label %merge, !dbg !176

else:                                             ; preds = %for.body
  br label %merge, !dbg !176

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat22, %then ], [ 0, %else ], !dbg !176
  %s.ptr23 = inttoptr i64 %tget to ptr, !dbg !177
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !177
  %c_type = load i64, ptr %field24, align 8, !dbg !177
  %call25 = call i64 @c_type_to_vela(i64 %c_type), !dbg !177
  %vt = alloca i64, align 8, !dbg !177
  store i64 %call25, ptr %vt, align 8, !dbg !177
    #dbg_declare(ptr %vt, !155, !DIExpression(), !178)
  %sig26 = load i64, ptr %sig, align 8, !dbg !173, !tbaa !6
  %istr27 = call i64 @__vela_i64_to_string(i64 %sig26), !dbg !173
  %s.ptr28 = inttoptr i64 %tget to ptr, !dbg !173
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !173
  %name30 = load i64, ptr %field29, align 8, !dbg !173
  %concat31 = call i64 @__vela_string_concat(i64 %istr27, i64 %name30), !dbg !173
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !173
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 %call25), !dbg !173
  store i64 %concat33, ptr %sig, align 8, !dbg !173, !tbaa !6
  br label %for.inc, !dbg !173

then39:                                           ; preds = %for.end
  %sig42 = load i64, ptr %sig, align 8, !dbg !179, !tbaa !6
  %istr43 = call i64 @__vela_i64_to_string(i64 %sig42), !dbg !179
  %concat44 = call i64 @__vela_string_concat(i64 %istr43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !179
  store i64 %concat44, ptr %sig, align 8, !dbg !179, !tbaa !6
  br label %merge41, !dbg !179

else40:                                           ; preds = %for.end
  %sig45 = load i64, ptr %sig, align 8, !dbg !180, !tbaa !6
  %istr46 = call i64 @__vela_i64_to_string(i64 %sig45), !dbg !180
  %concat47 = call i64 @__vela_string_concat(i64 %istr46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !180
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 %call37), !dbg !180
  store i64 %concat48, ptr %sig, align 8, !dbg !180, !tbaa !6
  br label %merge41, !dbg !180

merge41:                                          ; preds = %else40, %then39
  %ifval49 = phi i64 [ %concat44, %then39 ], [ %concat48, %else40 ], !dbg !180
  %wrapper50 = load i64, ptr %wrapper, align 8, !dbg !181, !tbaa !6
  %istr51 = call i64 @__vela_i64_to_string(i64 %wrapper50), !dbg !181
  %sig52 = load i64, ptr %sig, align 8, !dbg !181, !tbaa !6
  %istr53 = call i64 @__vela_i64_to_string(i64 %sig52), !dbg !181
  %concat54 = call i64 @__vela_string_concat(i64 %istr51, i64 %istr53), !dbg !181
  %concat55 = call i64 @__vela_string_concat(i64 %concat54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !181
  %concat56 = call i64 @__vela_string_concat(i64 %concat55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !181
  %concat57 = call i64 @__vela_string_concat(i64 %concat56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !181
  store i64 %concat57, ptr %wrapper, align 8, !dbg !181, !tbaa !6
  %wrapper58 = load i64, ptr %wrapper, align 8, !dbg !182, !tbaa !6
  %istr59 = call i64 @__vela_i64_to_string(i64 %wrapper58), !dbg !182
  %concat60 = call i64 @__vela_string_concat(i64 %istr59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !182
  %decl61 = load i64, ptr %decl, align 8, !dbg !182, !tbaa !6
  %s.ptr62 = inttoptr i64 %decl61 to ptr, !dbg !182
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !182
  %name64 = load i64, ptr %field63, align 8, !dbg !182
  %concat65 = call i64 @__vela_string_concat(i64 %concat60, i64 %name64), !dbg !182
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !182
  %concat67 = call i64 @__vela_string_concat(i64 %concat66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !182
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !182
  store i64 %concat68, ptr %wrapper, align 8, !dbg !182, !tbaa !6
  %call69 = alloca i64, align 8, !dbg !183
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), ptr %call69, align 8, !dbg !183, !tbaa !6
    #dbg_declare(ptr %call69, !157, !DIExpression(), !184)
  %streq70 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !183
  %strne.cmp = icmp eq i64 %streq70, 0, !dbg !183
  %strne = zext i1 %strne.cmp to i64, !dbg !183
  %cond71 = trunc i64 %strne to i1, !dbg !183
  br i1 %cond71, label %then72, label %else73, !dbg !183

then72:                                           ; preds = %merge41
  %call75 = load i64, ptr %call69, align 8, !dbg !185, !tbaa !6
  %concat76 = call i64 @__vela_string_concat(i64 %call75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !185
  store i64 %concat76, ptr %call69, align 8, !dbg !185, !tbaa !6
  br label %merge74, !dbg !185

else73:                                           ; preds = %merge41
  br label %merge74, !dbg !185

merge74:                                          ; preds = %else73, %then72
  %ifval77 = phi i64 [ %concat76, %then72 ], [ 0, %else73 ], !dbg !185
  %call78 = load i64, ptr %call69, align 8, !dbg !186, !tbaa !6
  %decl79 = load i64, ptr %decl, align 8, !dbg !186, !tbaa !6
  %s.ptr80 = inttoptr i64 %decl79 to ptr, !dbg !186
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 0, !dbg !186
  %name82 = load i64, ptr %field81, align 8, !dbg !186
  %concat83 = call i64 @__vela_string_concat(i64 %call78, i64 %name82), !dbg !186
  %concat84 = call i64 @__vela_string_concat(i64 %concat83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !186
  store i64 %concat84, ptr %call69, align 8, !dbg !186, !tbaa !6
  %decl85 = load i64, ptr %decl, align 8, !dbg !187, !tbaa !6
  %s.ptr86 = inttoptr i64 %decl85 to ptr, !dbg !187
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 2, !dbg !187
  %params88 = load i64, ptr %field87, align 8, !dbg !187
  %call89 = call i64 @List.len(i64 %params88), !dbg !187
  %j90 = alloca i64, align 8, !dbg !187
  store i64 0, ptr %j90, align 8, !dbg !187
  br label %for.cond91, !dbg !187

for.cond91:                                       ; preds = %for.inc93, %merge74
  %i95 = load i64, ptr %j90, align 8, !dbg !187
  %cmp96 = icmp slt i64 %i95, %call89, !dbg !187
  br i1 %cmp96, label %for.body92, label %for.end94, !dbg !187

for.body92:                                       ; preds = %for.cond91
  %decl97 = load i64, ptr %decl, align 8, !dbg !188, !tbaa !6
  %s.ptr98 = inttoptr i64 %decl97 to ptr, !dbg !188
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 2, !dbg !188
  %params100 = load i64, ptr %field99, align 8, !dbg !188
  %j101 = load i64, ptr %j90, align 8, !dbg !188, !tbaa !6
  %tget102 = call i64 @__typed_list_get_8(i64 %params100, i64 %j101), !dbg !188
  %p103 = alloca i64, align 8, !dbg !188
  store i64 %tget102, ptr %p103, align 8, !dbg !188
    #dbg_declare(ptr %p103, !158, !DIExpression(), !189)
  %j104 = load i64, ptr %j90, align 8, !dbg !188, !tbaa !6
  %gt105 = icmp sgt i64 %j104, 0, !dbg !188
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !188
  %cond107 = trunc i64 %gt.i64106 to i1, !dbg !188
  br i1 %cond107, label %then108, label %else109, !dbg !188

for.inc93:                                        ; preds = %merge110
  %i.cur119 = load i64, ptr %j90, align 8, !dbg !190
  %i.next120 = add i64 %i.cur119, 1, !dbg !190
  store i64 %i.next120, ptr %j90, align 8, !dbg !190
  br label %for.cond91, !dbg !190

for.end94:                                        ; preds = %for.cond91
  %call121 = load i64, ptr %call69, align 8, !dbg !191, !tbaa !6
  %concat122 = call i64 @__vela_string_concat(i64 %call121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !191
  store i64 %concat122, ptr %call69, align 8, !dbg !191, !tbaa !6
  %wrapper123 = load i64, ptr %wrapper, align 8, !dbg !192, !tbaa !6
  %istr124 = call i64 @__vela_i64_to_string(i64 %wrapper123), !dbg !192
  %call125 = load i64, ptr %call69, align 8, !dbg !192, !tbaa !6
  %concat126 = call i64 @__vela_string_concat(i64 %istr124, i64 %call125), !dbg !192
  store i64 %concat126, ptr %wrapper, align 8, !dbg !192, !tbaa !6
  %wrapper127 = load i64, ptr %wrapper, align 8, !dbg !193, !tbaa !6
  %istr128 = call i64 @__vela_i64_to_string(i64 %wrapper127), !dbg !193
  %concat129 = call i64 @__vela_string_concat(i64 %istr128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !193
  %concat130 = call i64 @__vela_string_concat(i64 %concat129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !193
  %concat131 = call i64 @__vela_string_concat(i64 %concat130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !193
  store i64 %concat131, ptr %wrapper, align 8, !dbg !193, !tbaa !6
  %streq132 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !193
  %strne.cmp133 = icmp eq i64 %streq132, 0, !dbg !193
  %strne134 = zext i1 %strne.cmp133 to i64, !dbg !193
  %cond135 = trunc i64 %strne134 to i1, !dbg !193
  br i1 %cond135, label %then136, label %else137, !dbg !193

then108:                                          ; preds = %for.body92
  %call111 = load i64, ptr %call69, align 8, !dbg !194, !tbaa !6
  %concat112 = call i64 @__vela_string_concat(i64 %call111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !194
  store i64 %concat112, ptr %call69, align 8, !dbg !194, !tbaa !6
  br label %merge110, !dbg !194

else109:                                          ; preds = %for.body92
  br label %merge110, !dbg !194

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ %concat112, %then108 ], [ 0, %else109 ], !dbg !194
  %call114 = load i64, ptr %call69, align 8, !dbg !190, !tbaa !6
  %s.ptr115 = inttoptr i64 %tget102 to ptr, !dbg !190
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 0, !dbg !190
  %name117 = load i64, ptr %field116, align 8, !dbg !190
  %concat118 = call i64 @__vela_string_concat(i64 %call114, i64 %name117), !dbg !190
  store i64 %concat118, ptr %call69, align 8, !dbg !190, !tbaa !6
  br label %for.inc93, !dbg !190

then136:                                          ; preds = %for.end94
  %wrapper139 = load i64, ptr %wrapper, align 8, !dbg !195, !tbaa !6
  %istr140 = call i64 @__vela_i64_to_string(i64 %wrapper139), !dbg !195
  %concat141 = call i64 @__vela_string_concat(i64 %istr140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !195
  store i64 %concat141, ptr %wrapper, align 8, !dbg !195, !tbaa !6
  br label %merge138, !dbg !195

else137:                                          ; preds = %for.end94
  br label %merge138, !dbg !195

merge138:                                         ; preds = %else137, %then136
  %ifval142 = phi i64 [ %concat141, %then136 ], [ 0, %else137 ], !dbg !195
  %wrapper143 = load i64, ptr %wrapper, align 8, !dbg !196, !tbaa !6
  %istr144 = call i64 @__vela_i64_to_string(i64 %wrapper143), !dbg !196
  %concat145 = call i64 @__vela_string_concat(i64 %istr144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !196
  %concat146 = call i64 @__vela_string_concat(i64 %concat145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !196
  store i64 %concat146, ptr %wrapper, align 8, !dbg !196, !tbaa !6
  %wrapper147 = load i64, ptr %wrapper, align 8, !dbg !197, !tbaa !6
  ret i64 %wrapper147, !dbg !197
}

define i64 @generate_type_alias(i64 %0) !dbg !198 {
entry:
  %decl = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %decl, align 8, !dbg !197
  %lb = alloca i64, align 8, !dbg !205
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !205
    #dbg_declare(ptr %lb, !200, !DIExpression(), !206)
  %rb = alloca i64, align 8, !dbg !207
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !207
    #dbg_declare(ptr %rb, !201, !DIExpression(), !208)
  %decl1 = load i64, ptr %decl, align 8, !dbg !207, !tbaa !6
  %s.ptr = inttoptr i64 %decl1 to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !207
  %is_opaque = load i64, ptr %field, align 8, !dbg !207
  %cond = trunc i64 %is_opaque to i1, !dbg !207
  br i1 %cond, label %then, label %else, !dbg !207

then:                                             ; preds = %entry
  %decl2 = load i64, ptr %decl, align 8, !dbg !209, !tbaa !6
  %s.ptr3 = inttoptr i64 %decl2 to ptr, !dbg !209
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !209
  %name = load i64, ptr %field4, align 8, !dbg !209
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64), i64 %name), !dbg !209
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !209
  %decl6 = load i64, ptr %decl, align 8, !dbg !209, !tbaa !6
  %s.ptr7 = inttoptr i64 %decl6 to ptr, !dbg !209
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !209
  %name9 = load i64, ptr %field8, align 8, !dbg !209
  %concat10 = call i64 @__vela_string_concat(i64 %concat5, i64 %name9), !dbg !209
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !209
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !209
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !209
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !209
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !209
  ret i64 %concat15, !dbg !209

else:                                             ; preds = %entry
  br label %merge, !dbg !209

merge:                                            ; preds = %else
  %out = alloca i64, align 8, !dbg !210
  %decl16 = load i64, ptr %decl, align 8, !dbg !210, !tbaa !6
  %s.ptr17 = inttoptr i64 %decl16 to ptr, !dbg !210
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !210
  %name19 = load i64, ptr %field18, align 8, !dbg !210
  %concat20 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64), i64 %name19), !dbg !210
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !210
  %decl22 = load i64, ptr %decl, align 8, !dbg !210, !tbaa !6
  %s.ptr23 = inttoptr i64 %decl22 to ptr, !dbg !210
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !210
  %name25 = load i64, ptr %field24, align 8, !dbg !210
  %concat26 = call i64 @__vela_string_concat(i64 %concat21, i64 %name25), !dbg !210
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !210
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !210
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !210
  store i64 %concat29, ptr %out, align 8, !dbg !210, !tbaa !6
    #dbg_declare(ptr %out, !202, !DIExpression(), !211)
  %decl30 = load i64, ptr %decl, align 8, !dbg !212, !tbaa !6
  %s.ptr31 = inttoptr i64 %decl30 to ptr, !dbg !212
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !212
  %fields = load i64, ptr %field32, align 8, !dbg !212
  %call = call i64 @List.len(i64 %fields), !dbg !212
  %i = alloca i64, align 8, !dbg !212
  store i64 0, ptr %i, align 8, !dbg !212
  br label %for.cond, !dbg !212

for.cond:                                         ; preds = %for.inc, %merge
  %i33 = load i64, ptr %i, align 8, !dbg !212
  %cmp = icmp slt i64 %i33, %call, !dbg !212
  br i1 %cmp, label %for.body, label %for.end, !dbg !212

for.body:                                         ; preds = %for.cond
  %decl34 = load i64, ptr %decl, align 8, !dbg !213, !tbaa !6
  %s.ptr35 = inttoptr i64 %decl34 to ptr, !dbg !213
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !213
  %fields37 = load i64, ptr %field36, align 8, !dbg !213
  %i38 = load i64, ptr %i, align 8, !dbg !213, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %fields37, i64 %i38), !dbg !213
  %f = alloca i64, align 8, !dbg !213
  store i64 %tget, ptr %f, align 8, !dbg !213
    #dbg_declare(ptr %f, !203, !DIExpression(), !214)
  %s.ptr39 = inttoptr i64 %tget to ptr, !dbg !215
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !215
  %c_type = load i64, ptr %field40, align 8, !dbg !215
  %call41 = call i64 @c_type_to_vela(i64 %c_type), !dbg !215
  %vt = alloca i64, align 8, !dbg !215
  store i64 %call41, ptr %vt, align 8, !dbg !215
    #dbg_declare(ptr %vt, !204, !DIExpression(), !216)
  %out42 = load i64, ptr %out, align 8, !dbg !217, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %out42), !dbg !217
  %concat43 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !217
  %s.ptr44 = inttoptr i64 %tget to ptr, !dbg !217
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !217
  %name46 = load i64, ptr %field45, align 8, !dbg !217
  %concat47 = call i64 @__vela_string_concat(i64 %concat43, i64 %name46), !dbg !217
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !217
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 %call41), !dbg !217
  %concat50 = call i64 @__vela_string_concat(i64 %concat49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !217
  store i64 %concat50, ptr %out, align 8, !dbg !217, !tbaa !6
  br label %for.inc, !dbg !217

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !217
  %i.next = add i64 %i.cur, 1, !dbg !217
  store i64 %i.next, ptr %i, align 8, !dbg !217
  br label %for.cond, !dbg !217

for.end:                                          ; preds = %for.cond
  %out51 = load i64, ptr %out, align 8, !dbg !218, !tbaa !6
  %istr52 = call i64 @__vela_i64_to_string(i64 %out51), !dbg !218
  %concat53 = call i64 @__vela_string_concat(i64 %istr52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !218
  %concat54 = call i64 @__vela_string_concat(i64 %concat53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !218
  store i64 %concat54, ptr %out, align 8, !dbg !218, !tbaa !6
  %out55 = load i64, ptr %out, align 8, !dbg !219, !tbaa !6
  ret i64 %out55, !dbg !219
}

define i64 @bind_generator_generate(i64 %0) !dbg !220 {
entry:
  %gen = alloca i64, align 8, !dbg !219
  store i64 %0, ptr %gen, align 8, !dbg !219
  %aliases = alloca i64, align 8, !dbg !226
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64), ptr %aliases, align 8, !dbg !226, !tbaa !6
    #dbg_declare(ptr %aliases, !222, !DIExpression(), !227)
  %gen1 = load i64, ptr %gen, align 8, !dbg !228, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !228
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !228
  %struct_decls = load i64, ptr %field, align 8, !dbg !228
  %call = call i64 @List.len(i64 %struct_decls), !dbg !228
  %i = alloca i64, align 8, !dbg !228
  store i64 0, ptr %i, align 8, !dbg !228
  br label %for.cond, !dbg !228

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !228
  %cmp = icmp slt i64 %i2, %call, !dbg !228
  br i1 %cmp, label %for.body, label %for.end, !dbg !228

for.body:                                         ; preds = %for.cond
  %gen3 = load i64, ptr %gen, align 8, !dbg !229, !tbaa !6
  %s.ptr4 = inttoptr i64 %gen3 to ptr, !dbg !229
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !229
  %struct_decls6 = load i64, ptr %field5, align 8, !dbg !229
  %i7 = load i64, ptr %i, align 8, !dbg !229, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %struct_decls6, i64 %i7), !dbg !229
  %decl = alloca i64, align 8, !dbg !229
  store i64 %tget, ptr %decl, align 8, !dbg !229
    #dbg_declare(ptr %decl, !223, !DIExpression(), !230)
  %aliases8 = load i64, ptr %aliases, align 8, !dbg !231, !tbaa !6
  %call9 = call i64 @generate_type_alias(i64 %tget), !dbg !231
  %concat = call i64 @__vela_string_concat(i64 %aliases8, i64 %call9), !dbg !231
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !231
  store i64 %concat10, ptr %aliases, align 8, !dbg !231, !tbaa !6
  br label %for.inc, !dbg !231

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !231
  %i.next = add i64 %i.cur, 1, !dbg !231
  store i64 %i.next, ptr %i, align 8, !dbg !231
  br label %for.cond, !dbg !231

for.end:                                          ; preds = %for.cond
  %aliases11 = load i64, ptr %aliases, align 8, !dbg !232, !tbaa !6
  %gen12 = load i64, ptr %gen, align 8, !dbg !232, !tbaa !6
  %s.ptr13 = inttoptr i64 %gen12 to ptr, !dbg !232
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !232
  %output = load i64, ptr %field14, align 8, !dbg !232
  %s.ptr15 = inttoptr i64 %output to ptr, !dbg !232
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !232
  store i64 %aliases11, ptr %field16, align 8, !dbg !232
  %gen17 = load i64, ptr %gen, align 8, !dbg !232, !tbaa !6
  %s.ptr18 = inttoptr i64 %gen17 to ptr, !dbg !232
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !232
  %func_decls = load i64, ptr %field19, align 8, !dbg !232
  %call20 = call i64 @List.len(i64 %func_decls), !dbg !232
  %gt = icmp sgt i64 %call20, 0, !dbg !232
  %gt.i64 = zext i1 %gt to i64, !dbg !232
  %cond = trunc i64 %gt.i64 to i1, !dbg !232
  br i1 %cond, label %then, label %else, !dbg !232

then:                                             ; preds = %for.end
  %gen21 = load i64, ptr %gen, align 8, !dbg !233, !tbaa !6
  %call22 = call i64 @generate_foreign_block(i64 %gen21), !dbg !233
  %gen23 = load i64, ptr %gen, align 8, !dbg !233, !tbaa !6
  %s.ptr24 = inttoptr i64 %gen23 to ptr, !dbg !233
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !233
  %output26 = load i64, ptr %field25, align 8, !dbg !233
  %s.ptr27 = inttoptr i64 %output26 to ptr, !dbg !233
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !233
  store i64 %call22, ptr %field28, align 8, !dbg !233
  br label %merge, !dbg !233

else:                                             ; preds = %for.end
  br label %merge, !dbg !233

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call22, %then ], [ 0, %else ], !dbg !233
  %gen29 = load i64, ptr %gen, align 8, !dbg !233, !tbaa !6
  %s.ptr30 = inttoptr i64 %gen29 to ptr, !dbg !233
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !233
  %config = load i64, ptr %field31, align 8, !dbg !233
  %s.ptr32 = inttoptr i64 %config to ptr, !dbg !233
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !233
  %generate_safe_wrappers = load i64, ptr %field33, align 8, !dbg !233
  %cond34 = trunc i64 %generate_safe_wrappers to i1, !dbg !233
  br i1 %cond34, label %then35, label %else36, !dbg !233

then35:                                           ; preds = %merge
  %wrappers = alloca i64, align 8, !dbg !234
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64), ptr %wrappers, align 8, !dbg !234, !tbaa !6
    #dbg_declare(ptr %wrappers, !224, !DIExpression(), !235)
  %gen38 = load i64, ptr %gen, align 8, !dbg !236, !tbaa !6
  %s.ptr39 = inttoptr i64 %gen38 to ptr, !dbg !236
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !236
  %func_decls41 = load i64, ptr %field40, align 8, !dbg !236
  %call42 = call i64 @List.len(i64 %func_decls41), !dbg !236
  %i43 = alloca i64, align 8, !dbg !236
  store i64 0, ptr %i43, align 8, !dbg !236
  br label %for.cond44, !dbg !236

else36:                                           ; preds = %merge
  br label %merge37, !dbg !237

merge37:                                          ; preds = %else36, %for.end47
  %ifval113 = phi i64 [ %wrappers106, %for.end47 ], [ 0, %else36 ], !dbg !237
  ret i64 %ifval113, !dbg !237

for.cond44:                                       ; preds = %for.inc46, %then35
  %i48 = load i64, ptr %i43, align 8, !dbg !236
  %cmp49 = icmp slt i64 %i48, %call42, !dbg !236
  br i1 %cmp49, label %for.body45, label %for.end47, !dbg !236

for.body45:                                       ; preds = %for.cond44
  %gen50 = load i64, ptr %gen, align 8, !dbg !238, !tbaa !6
  %s.ptr51 = inttoptr i64 %gen50 to ptr, !dbg !238
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 1, !dbg !238
  %func_decls53 = load i64, ptr %field52, align 8, !dbg !238
  %i54 = load i64, ptr %i43, align 8, !dbg !238, !tbaa !6
  %tget55 = call i64 @__typed_list_get_8(i64 %func_decls53, i64 %i54), !dbg !238
  %decl56 = alloca i64, align 8, !dbg !238
  store i64 %tget55, ptr %decl56, align 8, !dbg !238
    #dbg_declare(ptr %decl56, !225, !DIExpression(), !239)
  %s.ptr57 = inttoptr i64 %tget55 to ptr, !dbg !238
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 3, !dbg !238
  %is_variadic = load i64, ptr %field58, align 8, !dbg !238
  %cond59 = trunc i64 %is_variadic to i1, !dbg !238
  br i1 %cond59, label %then60, label %else61, !dbg !238

for.inc46:                                        ; preds = %merge62
  %i.cur104 = load i64, ptr %i43, align 8, !dbg !240
  %i.next105 = add i64 %i.cur104, 1, !dbg !240
  store i64 %i.next105, ptr %i43, align 8, !dbg !240
  br label %for.cond44, !dbg !240

for.end47:                                        ; preds = %for.cond44
  %wrappers106 = load i64, ptr %wrappers, align 8, !dbg !237, !tbaa !6
  %gen107 = load i64, ptr %gen, align 8, !dbg !237, !tbaa !6
  %s.ptr108 = inttoptr i64 %gen107 to ptr, !dbg !237
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 3, !dbg !237
  %output110 = load i64, ptr %field109, align 8, !dbg !237
  %s.ptr111 = inttoptr i64 %output110 to ptr, !dbg !237
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 1, !dbg !237
  store i64 %wrappers106, ptr %field112, align 8, !dbg !237
  br label %merge37, !dbg !237

then60:                                           ; preds = %for.body45
  %s.ptr63 = inttoptr i64 %tget55 to ptr, !dbg !238
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 2, !dbg !238
  %params = load i64, ptr %field64, align 8, !dbg !238
  %call65 = call i64 @List.len(i64 %params), !dbg !238
  %eq = icmp eq i64 %call65, 0, !dbg !238
  %eq.i64 = zext i1 %eq to i64, !dbg !238
  %cond66 = trunc i64 %eq.i64 to i1, !dbg !238
  br i1 %cond66, label %then67, label %else68, !dbg !238

else61:                                           ; preds = %for.body45
  %wrappers93 = load i64, ptr %wrappers, align 8, !dbg !240, !tbaa !6
  %gen94 = load i64, ptr %gen, align 8, !dbg !240, !tbaa !6
  %s.ptr95 = inttoptr i64 %gen94 to ptr, !dbg !240
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 0, !dbg !240
  %config97 = load i64, ptr %field96, align 8, !dbg !240
  %s.ptr98 = inttoptr i64 %config97 to ptr, !dbg !240
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 0, !dbg !240
  %lib_name = load i64, ptr %field99, align 8, !dbg !240
  %call100 = call i64 @generate_safe_wrapper(i64 %tget55, i64 %lib_name), !dbg !240
  %concat101 = call i64 @__vela_string_concat(i64 %wrappers93, i64 %call100), !dbg !240
  %concat102 = call i64 @__vela_string_concat(i64 %concat101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64)), !dbg !240
  store i64 %concat102, ptr %wrappers, align 8, !dbg !240, !tbaa !6
  br label %merge62, !dbg !240

merge62:                                          ; preds = %else61, %merge69
  %ifval103 = phi i64 [ %ifval92, %merge69 ], [ %concat102, %else61 ], !dbg !240
  br label %for.inc46, !dbg !240

then67:                                           ; preds = %then60
  %gen70 = load i64, ptr %gen, align 8, !dbg !238, !tbaa !6
  %s.ptr71 = inttoptr i64 %gen70 to ptr, !dbg !238
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !238
  %output73 = load i64, ptr %field72, align 8, !dbg !238
  %s.ptr74 = inttoptr i64 %output73 to ptr, !dbg !238
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 3, !dbg !238
  %warnings = load i64, ptr %field75, align 8, !dbg !238
  %s.ptr76 = inttoptr i64 %tget55 to ptr, !dbg !238
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 0, !dbg !238
  %name = load i64, ptr %field77, align 8, !dbg !238
  %concat78 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64), i64 %name), !dbg !238
  %call79 = call i64 @List.push(i64 %warnings, i64 %concat78), !dbg !238
  br label %merge69, !dbg !238

else68:                                           ; preds = %then60
  %gen80 = load i64, ptr %gen, align 8, !dbg !238, !tbaa !6
  %s.ptr81 = inttoptr i64 %gen80 to ptr, !dbg !238
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 3, !dbg !238
  %output83 = load i64, ptr %field82, align 8, !dbg !238
  %s.ptr84 = inttoptr i64 %output83 to ptr, !dbg !238
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 3, !dbg !238
  %warnings86 = load i64, ptr %field85, align 8, !dbg !238
  %s.ptr87 = inttoptr i64 %tget55 to ptr, !dbg !238
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 0, !dbg !238
  %name89 = load i64, ptr %field88, align 8, !dbg !238
  %concat90 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64), i64 %name89), !dbg !238
  %call91 = call i64 @List.push(i64 %warnings86, i64 %concat90), !dbg !238
  br label %merge69, !dbg !238

merge69:                                          ; preds = %else68, %then67
  %ifval92 = phi i64 [ %call79, %then67 ], [ %call91, %else68 ], !dbg !238
  br label %merge62, !dbg !238
}

define i64 @bind_generator_has_errors(i64 %0) !dbg !241 {
entry:
  %gen = alloca i64, align 8, !dbg !237
  store i64 %0, ptr %gen, align 8, !dbg !237
  %gen1 = load i64, ptr %gen, align 8, !dbg !242, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !242
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !242
  %errors = load i64, ptr %field, align 8, !dbg !242
  %call = call i64 @List.len(i64 %errors), !dbg !242
  %gt = icmp sgt i64 %call, 0, !dbg !242
  %gt.i64 = zext i1 %gt to i64, !dbg !242
  ret i64 %gt.i64, !dbg !242
}

define i64 @bind_generator_error_count(i64 %0) !dbg !243 {
entry:
  %gen = alloca i64, align 8, !dbg !242
  store i64 %0, ptr %gen, align 8, !dbg !242
  %gen1 = load i64, ptr %gen, align 8, !dbg !244, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !244
  %errors = load i64, ptr %field, align 8, !dbg !244
  %call = call i64 @List.len(i64 %errors), !dbg !244
  ret i64 %call, !dbg !244
}

define i64 @bind_generator_warning_count(i64 %0) !dbg !245 {
entry:
  %gen = alloca i64, align 8, !dbg !244
  store i64 %0, ptr %gen, align 8, !dbg !244
  %gen1 = load i64, ptr %gen, align 8, !dbg !246, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !246
  %output = load i64, ptr %field, align 8, !dbg !246
  %s.ptr2 = inttoptr i64 %output to ptr, !dbg !246
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !246
  %warnings = load i64, ptr %field3, align 8, !dbg !246
  %call = call i64 @List.len(i64 %warnings), !dbg !246
  ret i64 %call, !dbg !246
}

define i64 @bind_generator_get_output(i64 %0) !dbg !247 {
entry:
  %gen = alloca i64, align 8, !dbg !246
  store i64 %0, ptr %gen, align 8, !dbg !246
  %gen1 = load i64, ptr %gen, align 8, !dbg !248, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !248
  %output = load i64, ptr %field, align 8, !dbg !248
  ret i64 %output, !dbg !248
}

define i64 @bind_generator_summary(i64 %0) !dbg !249 {
entry:
  %gen = alloca i64, align 8, !dbg !248
  store i64 %0, ptr %gen, align 8, !dbg !248
  %gen1 = load i64, ptr %gen, align 8, !dbg !256, !tbaa !6
  %s.ptr = inttoptr i64 %gen1 to ptr, !dbg !256
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !256
  %func_decls = load i64, ptr %field, align 8, !dbg !256
  %call = call i64 @List.len(i64 %func_decls), !dbg !256
  %fc = alloca i64, align 8, !dbg !256
  store i64 %call, ptr %fc, align 8, !dbg !256
    #dbg_declare(ptr %fc, !251, !DIExpression(), !257)
  %gen2 = load i64, ptr %gen, align 8, !dbg !258, !tbaa !6
  %s.ptr3 = inttoptr i64 %gen2 to ptr, !dbg !258
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !258
  %struct_decls = load i64, ptr %field4, align 8, !dbg !258
  %call5 = call i64 @List.len(i64 %struct_decls), !dbg !258
  %sc = alloca i64, align 8, !dbg !258
  store i64 %call5, ptr %sc, align 8, !dbg !258
    #dbg_declare(ptr %sc, !252, !DIExpression(), !259)
  %gen6 = load i64, ptr %gen, align 8, !dbg !260, !tbaa !6
  %s.ptr7 = inttoptr i64 %gen6 to ptr, !dbg !260
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !260
  %errors = load i64, ptr %field8, align 8, !dbg !260
  %call9 = call i64 @List.len(i64 %errors), !dbg !260
  %ec = alloca i64, align 8, !dbg !260
  store i64 %call9, ptr %ec, align 8, !dbg !260
    #dbg_declare(ptr %ec, !253, !DIExpression(), !261)
  %gen10 = load i64, ptr %gen, align 8, !dbg !262, !tbaa !6
  %s.ptr11 = inttoptr i64 %gen10 to ptr, !dbg !262
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !262
  %output = load i64, ptr %field12, align 8, !dbg !262
  %s.ptr13 = inttoptr i64 %output to ptr, !dbg !262
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !262
  %warnings = load i64, ptr %field14, align 8, !dbg !262
  %call15 = call i64 @List.len(i64 %warnings), !dbg !262
  %wc = alloca i64, align 8, !dbg !262
  store i64 %call15, ptr %wc, align 8, !dbg !262
    #dbg_declare(ptr %wc, !254, !DIExpression(), !263)
  %gen16 = load i64, ptr %gen, align 8, !dbg !264, !tbaa !6
  %s.ptr17 = inttoptr i64 %gen16 to ptr, !dbg !264
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !264
  %config = load i64, ptr %field18, align 8, !dbg !264
  %s.ptr19 = inttoptr i64 %config to ptr, !dbg !264
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !264
  %lib_name = load i64, ptr %field20, align 8, !dbg !264
  %lib = alloca i64, align 8, !dbg !264
  store i64 %lib_name, ptr %lib, align 8, !dbg !264
    #dbg_declare(ptr %lib, !255, !DIExpression(), !265)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64), i64 %lib_name), !dbg !266
  %concat21 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64)), !dbg !266
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !266
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 %istr), !dbg !266
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64)), !dbg !266
  %istr24 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !266
  %concat25 = call i64 @__vela_string_concat(i64 %concat23, i64 %istr24), !dbg !266
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64)), !dbg !266
  %istr27 = call i64 @__vela_i64_to_string(i64 %call9), !dbg !266
  %concat28 = call i64 @__vela_string_concat(i64 %concat26, i64 %istr27), !dbg !266
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64)), !dbg !266
  %istr30 = call i64 @__vela_i64_to_string(i64 %call15), !dbg !266
  %concat31 = call i64 @__vela_string_concat(i64 %concat29, i64 %istr30), !dbg !266
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64)), !dbg !266
  ret i64 %concat32, !dbg !266
}

define internal i64 @c_type_is_pointer_type(i64 %0) !dbg !267 {
entry:
  %ct = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %ct, align 8, !dbg !266
  %ct1 = load i64, ptr %ct, align 8, !dbg !266, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !266
  store i64 0, ptr %match.res, align 8, !dbg !266
  %tag = and i64 %ct1, 255, !dbg !266
  %match.cmp = icmp eq i64 %tag, 23, !dbg !266
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !266

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !268
  ret i64 %match.val, !dbg !268

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !269

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 24, !dbg !269
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !269

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !270

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 25, !dbg !270
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !270

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !271

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 26, !dbg !271
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !271

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !272

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 27, !dbg !272
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !272

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !273

match.next13:                                     ; preds = %match.next10
  br label %match.arm14, !dbg !273

match.arm14:                                      ; preds = %match.next13
  ret i64 0, !dbg !268
}

define internal i64 @c_type_is_const_type(i64 %0) !dbg !274 {
entry:
  %ct = alloca i64, align 8, !dbg !268
  store i64 %0, ptr %ct, align 8, !dbg !268
  %ct1 = load i64, ptr %ct, align 8, !dbg !268, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !268
  store i64 0, ptr %match.res, align 8, !dbg !268
  %tag = and i64 %ct1, 255, !dbg !268
  %match.cmp = icmp eq i64 %tag, 23, !dbg !268
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !268

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !275
  ret i64 %match.val, !dbg !275

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !276

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 26, !dbg !276
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !276

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !277

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !277

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !275
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/bind/c_bind.vl", directory: ".")
!2 = distinct !DISubprogram(name: "binding_config_new", linkageName: "binding_config_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 84, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "bind_generator_new", linkageName: "bind_generator_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 93, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "c_type_to_vela", linkageName: "c_type_to_vela", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 138, column: 33, scope: !12)
!14 = !DILocation(line: 111, column: 28, scope: !12)
!15 = !DILocation(line: 112, column: 27, scope: !12)
!16 = !DILocation(line: 113, column: 28, scope: !12)
!17 = !DILocation(line: 114, column: 28, scope: !12)
!18 = !DILocation(line: 115, column: 29, scope: !12)
!19 = !DILocation(line: 116, column: 32, scope: !12)
!20 = !DILocation(line: 117, column: 33, scope: !12)
!21 = !DILocation(line: 118, column: 29, scope: !12)
!22 = !DILocation(line: 119, column: 30, scope: !12)
!23 = !DILocation(line: 120, column: 28, scope: !12)
!24 = !DILocation(line: 121, column: 29, scope: !12)
!25 = !DILocation(line: 122, column: 29, scope: !12)
!26 = !DILocation(line: 123, column: 30, scope: !12)
!27 = !DILocation(line: 124, column: 28, scope: !12)
!28 = !DILocation(line: 125, column: 29, scope: !12)
!29 = !DILocation(line: 126, column: 28, scope: !12)
!30 = !DILocation(line: 127, column: 29, scope: !12)
!31 = !DILocation(line: 128, column: 29, scope: !12)
!32 = !DILocation(line: 129, column: 29, scope: !12)
!33 = !DILocation(line: 130, column: 29, scope: !12)
!34 = !DILocation(line: 131, column: 30, scope: !12)
!35 = !DILocation(line: 132, column: 30, scope: !12)
!36 = !DILocation(line: 133, column: 30, scope: !12)
!37 = !DILocation(line: 134, column: 36, scope: !12)
!38 = !DILocation(line: 135, column: 31, scope: !12)
!39 = !DILocation(line: 136, column: 31, scope: !12)
!40 = !DILocation(line: 137, column: 36, scope: !12)
!41 = distinct !DISubprogram(name: "c_type_name", linkageName: "c_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 171, column: 33, scope: !41)
!43 = !DILocation(line: 144, column: 28, scope: !41)
!44 = !DILocation(line: 145, column: 27, scope: !41)
!45 = !DILocation(line: 146, column: 28, scope: !41)
!46 = !DILocation(line: 147, column: 28, scope: !41)
!47 = !DILocation(line: 148, column: 29, scope: !41)
!48 = !DILocation(line: 149, column: 32, scope: !41)
!49 = !DILocation(line: 150, column: 33, scope: !41)
!50 = !DILocation(line: 151, column: 29, scope: !41)
!51 = !DILocation(line: 152, column: 30, scope: !41)
!52 = !DILocation(line: 153, column: 28, scope: !41)
!53 = !DILocation(line: 154, column: 29, scope: !41)
!54 = !DILocation(line: 155, column: 29, scope: !41)
!55 = !DILocation(line: 156, column: 30, scope: !41)
!56 = !DILocation(line: 157, column: 28, scope: !41)
!57 = !DILocation(line: 158, column: 29, scope: !41)
!58 = !DILocation(line: 159, column: 28, scope: !41)
!59 = !DILocation(line: 160, column: 29, scope: !41)
!60 = !DILocation(line: 161, column: 29, scope: !41)
!61 = !DILocation(line: 162, column: 29, scope: !41)
!62 = !DILocation(line: 163, column: 29, scope: !41)
!63 = !DILocation(line: 164, column: 30, scope: !41)
!64 = !DILocation(line: 165, column: 30, scope: !41)
!65 = !DILocation(line: 166, column: 30, scope: !41)
!66 = !DILocation(line: 167, column: 36, scope: !41)
!67 = !DILocation(line: 168, column: 31, scope: !41)
!68 = !DILocation(line: 169, column: 31, scope: !41)
!69 = !DILocation(line: 170, column: 36, scope: !41)
!70 = distinct !DISubprogram(name: "parse_c_type", linkageName: "parse_c_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 177, column: 29, scope: !70)
!72 = !DILocation(line: 178, column: 28, scope: !70)
!73 = !DILocation(line: 179, column: 37, scope: !70)
!74 = !DILocation(line: 180, column: 34, scope: !70)
!75 = !DILocation(line: 181, column: 43, scope: !70)
!76 = !DILocation(line: 182, column: 29, scope: !70)
!77 = !DILocation(line: 183, column: 38, scope: !70)
!78 = !DILocation(line: 184, column: 30, scope: !70)
!79 = !DILocation(line: 185, column: 31, scope: !70)
!80 = !DILocation(line: 186, column: 29, scope: !70)
!81 = !DILocation(line: 187, column: 38, scope: !70)
!82 = !DILocation(line: 188, column: 30, scope: !70)
!83 = !DILocation(line: 189, column: 39, scope: !70)
!84 = !DILocation(line: 190, column: 29, scope: !70)
!85 = !DILocation(line: 191, column: 30, scope: !70)
!86 = !DILocation(line: 192, column: 31, scope: !70)
!87 = !DILocation(line: 193, column: 31, scope: !70)
!88 = !DILocation(line: 194, column: 32, scope: !70)
!89 = !DILocation(line: 195, column: 32, scope: !70)
!90 = !DILocation(line: 196, column: 32, scope: !70)
!91 = !DILocation(line: 197, column: 32, scope: !70)
!92 = !DILocation(line: 198, column: 33, scope: !70)
!93 = !DILocation(line: 199, column: 33, scope: !70)
!94 = !DILocation(line: 200, column: 33, scope: !70)
!95 = !DILocation(line: 201, column: 36, scope: !70)
!96 = !DILocation(line: 202, column: 37, scope: !70)
!97 = !DILocation(line: 203, column: 30, scope: !70)
!98 = !DILocation(line: 204, column: 31, scope: !70)
!99 = !DILocation(line: 205, column: 30, scope: !70)
!100 = !DILocation(line: 206, column: 31, scope: !70)
!101 = !DILocation(line: 207, column: 36, scope: !70)
!102 = !DILocation(line: 208, column: 37, scope: !70)
!103 = !DILocation(line: 211, column: 5, scope: !70)
!104 = distinct !DISubprogram(name: "bind_generator_add_func", linkageName: "bind_generator_add_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = distinct !DISubprogram(name: "bind_generator_add_struct", linkageName: "bind_generator_add_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!106 = distinct !DISubprogram(name: "generate_foreign_block", linkageName: "generate_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !110, !111, !112, !113, !114, !115, !116, !117}
!108 = !DILocalVariable(name: "lb", scope: !106, file: !1, line: 225, type: !109)
!109 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!110 = !DILocalVariable(name: "rb", scope: !106, file: !1, line: 226, type: !109)
!111 = !DILocalVariable(name: "lib", scope: !106, file: !1, line: 227, type: !109)
!112 = !DILocalVariable(name: "out", scope: !106, file: !1, line: 228, type: !109)
!113 = !DILocalVariable(name: "decl", scope: !106, file: !1, line: 230, type: !109)
!114 = !DILocalVariable(name: "sig", scope: !106, file: !1, line: 234, type: !109)
!115 = !DILocalVariable(name: "p", scope: !106, file: !1, line: 236, type: !109)
!116 = !DILocalVariable(name: "vt", scope: !106, file: !1, line: 238, type: !109)
!117 = !DILocalVariable(name: "ret", scope: !106, file: !1, line: 244, type: !109)
!118 = !DILocation(line: 225, column: 5, scope: !106)
!119 = !DILocation(line: 225, scope: !106)
!120 = !DILocation(line: 226, column: 5, scope: !106)
!121 = !DILocation(line: 226, scope: !106)
!122 = !DILocation(line: 227, column: 5, scope: !106)
!123 = !DILocation(line: 227, scope: !106)
!124 = !DILocation(line: 228, column: 5, scope: !106)
!125 = !DILocation(line: 228, scope: !106)
!126 = !DILocation(line: 229, column: 5, scope: !106)
!127 = !DILocation(line: 230, column: 9, scope: !106)
!128 = !DILocation(line: 230, scope: !106)
!129 = !DILocation(line: 247, column: 13, scope: !106)
!130 = !DILocation(line: 249, column: 9, scope: !106)
!131 = !DILocation(line: 250, column: 5, scope: !106)
!132 = !DILocation(line: 232, column: 41, scope: !106)
!133 = !DILocation(line: 234, column: 9, scope: !106)
!134 = !DILocation(line: 234, scope: !106)
!135 = !DILocation(line: 235, column: 9, scope: !106)
!136 = !DILocation(line: 236, column: 13, scope: !106)
!137 = !DILocation(line: 236, scope: !106)
!138 = !DILocation(line: 239, column: 17, scope: !106)
!139 = !DILocation(line: 237, column: 28, scope: !106)
!140 = !DILocation(line: 238, column: 13, scope: !106)
!141 = !DILocation(line: 238, scope: !106)
!142 = !DILocation(line: 242, column: 44, scope: !106)
!143 = !DILocation(line: 244, column: 9, scope: !106)
!144 = !DILocation(line: 244, scope: !106)
!145 = !DILocation(line: 245, column: 32, scope: !106)
!146 = !DILocation(line: 246, column: 20, scope: !106)
!147 = distinct !DISubprogram(name: "generate_safe_wrapper", linkageName: "generate_safe_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152, !153, !154, !155, !156, !157, !158}
!149 = !DILocalVariable(name: "lb", scope: !147, file: !1, line: 254, type: !109)
!150 = !DILocalVariable(name: "rb", scope: !147, file: !1, line: 255, type: !109)
!151 = !DILocalVariable(name: "wrapper", scope: !147, file: !1, line: 256, type: !109)
!152 = !DILocalVariable(name: "trust_line", scope: !147, file: !1, line: 257, type: !109)
!153 = !DILocalVariable(name: "sig", scope: !147, file: !1, line: 259, type: !109)
!154 = !DILocalVariable(name: "p", scope: !147, file: !1, line: 261, type: !109)
!155 = !DILocalVariable(name: "vt", scope: !147, file: !1, line: 263, type: !109)
!156 = !DILocalVariable(name: "ret", scope: !147, file: !1, line: 266, type: !109)
!157 = !DILocalVariable(name: "call", scope: !147, file: !1, line: 271, type: !109)
!158 = !DILocalVariable(name: "p", scope: !147, file: !1, line: 275, type: !109)
!159 = !DILocation(line: 254, column: 5, scope: !147)
!160 = !DILocation(line: 254, scope: !147)
!161 = !DILocation(line: 255, column: 5, scope: !147)
!162 = !DILocation(line: 255, scope: !147)
!163 = !DILocation(line: 256, column: 5, scope: !147)
!164 = !DILocation(line: 256, scope: !147)
!165 = !DILocation(line: 257, column: 5, scope: !147)
!166 = !DILocation(line: 257, scope: !147)
!167 = !DILocation(line: 258, column: 13, scope: !147)
!168 = !DILocation(line: 259, column: 5, scope: !147)
!169 = !DILocation(line: 259, scope: !147)
!170 = !DILocation(line: 260, column: 5, scope: !147)
!171 = !DILocation(line: 261, column: 9, scope: !147)
!172 = !DILocation(line: 261, scope: !147)
!173 = !DILocation(line: 264, column: 13, scope: !147)
!174 = !DILocation(line: 266, column: 5, scope: !147)
!175 = !DILocation(line: 266, scope: !147)
!176 = !DILocation(line: 262, column: 24, scope: !147)
!177 = !DILocation(line: 263, column: 9, scope: !147)
!178 = !DILocation(line: 263, scope: !147)
!179 = !DILocation(line: 267, column: 28, scope: !147)
!180 = !DILocation(line: 268, column: 16, scope: !147)
!181 = !DILocation(line: 269, column: 13, scope: !147)
!182 = !DILocation(line: 270, column: 13, scope: !147)
!183 = !DILocation(line: 271, column: 5, scope: !147)
!184 = !DILocation(line: 271, scope: !147)
!185 = !DILocation(line: 272, column: 29, scope: !147)
!186 = !DILocation(line: 273, column: 10, scope: !147)
!187 = !DILocation(line: 274, column: 5, scope: !147)
!188 = !DILocation(line: 275, column: 9, scope: !147)
!189 = !DILocation(line: 275, scope: !147)
!190 = !DILocation(line: 277, column: 14, scope: !147)
!191 = !DILocation(line: 279, column: 10, scope: !147)
!192 = !DILocation(line: 280, column: 13, scope: !147)
!193 = !DILocation(line: 281, column: 13, scope: !147)
!194 = !DILocation(line: 276, column: 25, scope: !147)
!195 = !DILocation(line: 282, column: 32, scope: !147)
!196 = !DILocation(line: 283, column: 13, scope: !147)
!197 = !DILocation(line: 284, column: 5, scope: !147)
!198 = distinct !DISubprogram(name: "generate_type_alias", linkageName: "generate_type_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203, !204}
!200 = !DILocalVariable(name: "lb", scope: !198, file: !1, line: 288, type: !109)
!201 = !DILocalVariable(name: "rb", scope: !198, file: !1, line: 289, type: !109)
!202 = !DILocalVariable(name: "out", scope: !198, file: !1, line: 293, type: !109)
!203 = !DILocalVariable(name: "f", scope: !198, file: !1, line: 295, type: !109)
!204 = !DILocalVariable(name: "vt", scope: !198, file: !1, line: 296, type: !109)
!205 = !DILocation(line: 288, column: 5, scope: !198)
!206 = !DILocation(line: 288, scope: !198)
!207 = !DILocation(line: 289, column: 5, scope: !198)
!208 = !DILocation(line: 289, scope: !198)
!209 = !DILocation(line: 291, column: 9, scope: !198)
!210 = !DILocation(line: 293, column: 5, scope: !198)
!211 = !DILocation(line: 293, scope: !198)
!212 = !DILocation(line: 294, column: 5, scope: !198)
!213 = !DILocation(line: 295, column: 9, scope: !198)
!214 = !DILocation(line: 295, scope: !198)
!215 = !DILocation(line: 296, column: 9, scope: !198)
!216 = !DILocation(line: 296, scope: !198)
!217 = !DILocation(line: 297, column: 13, scope: !198)
!218 = !DILocation(line: 299, column: 9, scope: !198)
!219 = !DILocation(line: 300, column: 5, scope: !198)
!220 = distinct !DISubprogram(name: "bind_generator_generate", linkageName: "bind_generator_generate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !221)
!221 = !{!222, !223, !224, !225}
!222 = !DILocalVariable(name: "aliases", scope: !220, file: !1, line: 305, type: !109)
!223 = !DILocalVariable(name: "decl", scope: !220, file: !1, line: 307, type: !109)
!224 = !DILocalVariable(name: "wrappers", scope: !220, file: !1, line: 315, type: !109)
!225 = !DILocalVariable(name: "decl", scope: !220, file: !1, line: 317, type: !109)
!226 = !DILocation(line: 305, column: 5, scope: !220)
!227 = !DILocation(line: 305, scope: !220)
!228 = !DILocation(line: 306, column: 5, scope: !220)
!229 = !DILocation(line: 307, column: 9, scope: !220)
!230 = !DILocation(line: 307, scope: !220)
!231 = !DILocation(line: 308, column: 17, scope: !220)
!232 = !DILocation(line: 310, column: 29, scope: !220)
!233 = !DILocation(line: 312, column: 34, scope: !220)
!234 = !DILocation(line: 315, column: 9, scope: !220)
!235 = !DILocation(line: 315, scope: !220)
!236 = !DILocation(line: 316, column: 9, scope: !220)
!237 = !DILocation(line: 328, column: 34, scope: !220)
!238 = !DILocation(line: 317, column: 13, scope: !220)
!239 = !DILocation(line: 317, scope: !220)
!240 = !DILocation(line: 325, column: 26, scope: !220)
!241 = distinct !DISubprogram(name: "bind_generator_has_errors", linkageName: "bind_generator_has_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!242 = !DILocation(line: 334, column: 5, scope: !241)
!243 = distinct !DISubprogram(name: "bind_generator_error_count", linkageName: "bind_generator_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!244 = !DILocation(line: 337, column: 5, scope: !243)
!245 = distinct !DISubprogram(name: "bind_generator_warning_count", linkageName: "bind_generator_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!246 = !DILocation(line: 340, column: 5, scope: !245)
!247 = distinct !DISubprogram(name: "bind_generator_get_output", linkageName: "bind_generator_get_output", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!248 = !DILocation(line: 343, column: 5, scope: !247)
!249 = distinct !DISubprogram(name: "bind_generator_summary", linkageName: "bind_generator_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !250)
!250 = !{!251, !252, !253, !254, !255}
!251 = !DILocalVariable(name: "fc", scope: !249, file: !1, line: 346, type: !109)
!252 = !DILocalVariable(name: "sc", scope: !249, file: !1, line: 347, type: !109)
!253 = !DILocalVariable(name: "ec", scope: !249, file: !1, line: 348, type: !109)
!254 = !DILocalVariable(name: "wc", scope: !249, file: !1, line: 349, type: !109)
!255 = !DILocalVariable(name: "lib", scope: !249, file: !1, line: 350, type: !109)
!256 = !DILocation(line: 346, column: 5, scope: !249)
!257 = !DILocation(line: 346, scope: !249)
!258 = !DILocation(line: 347, column: 5, scope: !249)
!259 = !DILocation(line: 347, scope: !249)
!260 = !DILocation(line: 348, column: 5, scope: !249)
!261 = !DILocation(line: 348, scope: !249)
!262 = !DILocation(line: 349, column: 5, scope: !249)
!263 = !DILocation(line: 349, scope: !249)
!264 = !DILocation(line: 350, column: 5, scope: !249)
!265 = !DILocation(line: 350, scope: !249)
!266 = !DILocation(line: 351, column: 5, scope: !249)
!267 = distinct !DISubprogram(name: "c_type_is_pointer_type", linkageName: "c_type_is_pointer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!268 = !DILocation(line: 362, column: 16, scope: !267)
!269 = !DILocation(line: 357, column: 36, scope: !267)
!270 = !DILocation(line: 358, column: 31, scope: !267)
!271 = !DILocation(line: 359, column: 31, scope: !267)
!272 = !DILocation(line: 360, column: 36, scope: !267)
!273 = !DILocation(line: 361, column: 33, scope: !267)
!274 = distinct !DISubprogram(name: "c_type_is_const_type", linkageName: "c_type_is_const_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!275 = !DILocation(line: 369, column: 16, scope: !274)
!276 = !DILocation(line: 367, column: 36, scope: !274)
!277 = !DILocation(line: 368, column: 36, scope: !274)
