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
@.vstr.150 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"generate_type_alias(&decl)}\00" }>
@.vstr.151 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.152 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.153 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"Skipping variadic function with no fixed params: \00" }>
@.vstr.154 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"Skipping safe wrapper for variadic function: \00" }>
@.vstr.155 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"generate_safe_wrapper(&decl, gen.config.lib_name)}\00" }>
@.vstr.156 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.157 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"BindGenerator(lib=\00" }>
@.vstr.158 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", funcs=\00" }>
@.vstr.159 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", structs=\00" }>
@.vstr.160 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", errors=\00" }>
@.vstr.161 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", warnings=\00" }>
@.vstr.162 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

declare void @println(ptr)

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

define i64 @CParam.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CParam.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CParam.__field_get_c_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %c_type = load i64, ptr %f.ptr, align 8
  ret i64 %c_type
}

define i64 @CParam.__field_set_c_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CParam.__field_get_is_pointer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_pointer = load i64, ptr %f.ptr, align 8
  ret i64 %is_pointer
}

define i64 @CParam.__field_set_is_pointer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CParam.__field_get_is_const(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_const = load i64, ptr %f.ptr, align 8
  ret i64 %is_const
}

define i64 @CParam.__field_set_is_const(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CFuncDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_return_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %return_type = load i64, ptr %f.ptr, align 8
  ret i64 %return_type
}

define i64 @CFuncDecl.__field_set_return_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @CFuncDecl.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_is_variadic(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_variadic = load i64, ptr %f.ptr, align 8
  ret i64 %is_variadic
}

define i64 @CFuncDecl.__field_set_is_variadic(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CFuncDecl.__field_get_lib_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %lib_name = load i64, ptr %f.ptr, align 8
  ret i64 %lib_name
}

define i64 @CFuncDecl.__field_set_lib_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructField.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CStructField.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructField.__field_get_c_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %c_type = load i64, ptr %f.ptr, align 8
  ret i64 %c_type
}

define i64 @CStructField.__field_set_c_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @CStructDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructDecl.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @CStructDecl.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CStructDecl.__field_get_is_opaque(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_opaque = load i64, ptr %f.ptr, align 8
  ret i64 %is_opaque
}

define i64 @CStructDecl.__field_set_is_opaque(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingConfig.__field_get_lib_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %lib_name = load i64, ptr %f.ptr, align 8
  ret i64 %lib_name
}

define i64 @BindingConfig.__field_set_lib_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingConfig.__field_get_output_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %output_path = load i64, ptr %f.ptr, align 8
  ret i64 %output_path
}

define i64 @BindingConfig.__field_set_output_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingConfig.__field_get_generate_safe_wrappers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %generate_safe_wrappers = load i64, ptr %f.ptr, align 8
  ret i64 %generate_safe_wrappers
}

define i64 @BindingConfig.__field_set_generate_safe_wrappers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingConfig.__field_get_trust_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %trust_level = load i64, ptr %f.ptr, align 8
  ret i64 %trust_level
}

define i64 @BindingConfig.__field_set_trust_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingOutput.__field_get_foreign_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %foreign_block = load i64, ptr %f.ptr, align 8
  ret i64 %foreign_block
}

define i64 @BindingOutput.__field_set_foreign_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingOutput.__field_get_safe_wrappers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %safe_wrappers = load i64, ptr %f.ptr, align 8
  ret i64 %safe_wrappers
}

define i64 @BindingOutput.__field_set_safe_wrappers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingOutput.__field_get_type_aliases(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_aliases = load i64, ptr %f.ptr, align 8
  ret i64 %type_aliases
}

define i64 @BindingOutput.__field_set_type_aliases(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindingOutput.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @BindingOutput.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %config = load i64, ptr %f.ptr, align 8
  ret i64 %config
}

define i64 @BindGenerator.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_func_decls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %func_decls = load i64, ptr %f.ptr, align 8
  ret i64 %func_decls
}

define i64 @BindGenerator.__field_set_func_decls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_struct_decls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %struct_decls = load i64, ptr %f.ptr, align 8
  ret i64 %struct_decls
}

define i64 @BindGenerator.__field_set_struct_decls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_output(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %output = load i64, ptr %f.ptr, align 8
  ret i64 %output
}

define i64 @BindGenerator.__field_set_output(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BindGenerator.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @BindGenerator.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @binding_config_new(ptr %0, ptr %1) !dbg !2 {
entry:
  %lib_name = alloca ptr, align 8
  store ptr %0, ptr %lib_name, align 8
  %output_path = alloca ptr, align 8
  store ptr %1, ptr %output_path, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %lib_name1 = load ptr, ptr %lib_name, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %lib_name1 to i64, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %v.i64, ptr %field, align 8, !dbg !5
  %output_path2 = load ptr, ptr %output_path, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %output_path2 to i64, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %v.i643, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 1, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 3, ptr %field6, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @bind_generator_new(ptr %0) !dbg !6 {
entry:
  %config = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %config, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %config1 = load ptr, ptr %config, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %v.i64, ptr %field, align 8, !dbg !7
  %call = call i64 @List.new(), !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 %call, ptr %field2, align 8, !dbg !7
  %call3 = call i64 @List.new(), !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 %call3, ptr %field4, align 8, !dbg !7
  %struct5 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 0, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !7
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 1, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !7
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 2, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !7
  %call9 = call i64 @List.new(), !dbg !7
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct5, i32 0, i32 3, !dbg !7
  store i64 %call9, ptr %field10, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct5 to i64, !dbg !7
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 %struct.i64, ptr %field11, align 8, !dbg !7
  %call12 = call i64 @List.new(), !dbg !7
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 %call12, ptr %field13, align 8, !dbg !7
  %struct.i6414 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i6414 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

declare i64 @List.new()

define ptr @c_type_to_vela(i64 %0) !dbg !8 {
entry:
  %ct = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %ct, align 8, !dbg !7
  %ct1 = load i64, ptr %ct, align 8, !dbg !7
  %match.res = alloca i64, align 8, !dbg !7
  store i64 0, ptr %match.res, align 8, !dbg !7
  %tag = and i64 %ct1, 255, !dbg !7
  %match.cmp = icmp eq i64 %tag, 0, !dbg !7
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !7

match.end:                                        ; preds = %match.next79
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !14
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !14

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !15
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !15

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !16
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !16

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !17
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !17

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !18
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !18

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !19
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !19

match.arm29:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !20
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !20

match.arm32:                                      ; preds = %match.next31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !21
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !21

match.arm35:                                      ; preds = %match.next34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !22
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !22

match.arm38:                                      ; preds = %match.next37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !23
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !23

match.arm41:                                      ; preds = %match.next40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !24

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !24
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !24

match.arm44:                                      ; preds = %match.next43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !25

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !25
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !25

match.arm47:                                      ; preds = %match.next46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !26

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !26
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !26

match.arm50:                                      ; preds = %match.next49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !27

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !27
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !27

match.arm53:                                      ; preds = %match.next52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !28

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !28
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !28

match.arm56:                                      ; preds = %match.next55
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !29

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !29
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !29

match.arm59:                                      ; preds = %match.next58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !30

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !30
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !30

match.arm62:                                      ; preds = %match.next61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !31

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !31
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !31

match.arm65:                                      ; preds = %match.next64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !32

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !32
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !32

match.arm68:                                      ; preds = %match.next67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !33

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !33
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !33

match.arm71:                                      ; preds = %match.next70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !34

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !34
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !34

match.arm74:                                      ; preds = %match.next73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !35

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !35
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !35

match.arm77:                                      ; preds = %match.next76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !36

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !36
  br i1 %match.cmp81, label %match.arm80, label %match.end, !dbg !36

match.arm80:                                      ; preds = %match.next79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !9
}

define ptr @c_type_name(i64 %0) !dbg !37 {
entry:
  %ct = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %ct, align 8, !dbg !9
  %ct1 = load i64, ptr %ct, align 8, !dbg !9
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %ct1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next79
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !39
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !39

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !40

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !40
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !40

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !41

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !41
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !41

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !42

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !42
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !42

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !43

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !43
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !43

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !44

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !44
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !44

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !45

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !45
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !45

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !46

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !46
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !46

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !47

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !47
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !47

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !48

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !48
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !48

match.arm29:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !49

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !49
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !49

match.arm32:                                      ; preds = %match.next31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !50

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !50
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !50

match.arm35:                                      ; preds = %match.next34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !51

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !51
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !51

match.arm38:                                      ; preds = %match.next37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !52

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !52
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !52

match.arm41:                                      ; preds = %match.next40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !53

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !53
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !53

match.arm44:                                      ; preds = %match.next43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !54

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !54
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !54

match.arm47:                                      ; preds = %match.next46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !55

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !55
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !55

match.arm50:                                      ; preds = %match.next49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !56

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !56
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !56

match.arm53:                                      ; preds = %match.next52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !57

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !57
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !57

match.arm56:                                      ; preds = %match.next55
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !58

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !58
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !58

match.arm59:                                      ; preds = %match.next58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !59

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !59
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !59

match.arm62:                                      ; preds = %match.next61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !60

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !60
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !60

match.arm65:                                      ; preds = %match.next64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !61

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !61
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !61

match.arm68:                                      ; preds = %match.next67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !62

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !62
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !62

match.arm71:                                      ; preds = %match.next70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !63

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !63
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !63

match.arm74:                                      ; preds = %match.next73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !64

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !64
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !64

match.arm77:                                      ; preds = %match.next76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !65

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !65
  br i1 %match.cmp81, label %match.arm80, label %match.end, !dbg !65

match.arm80:                                      ; preds = %match.next79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !38
}

define i64 @parse_c_type(ptr %0) !dbg !66 {
entry:
  %type_str = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %type_str, align 8, !dbg !38
  %type_str1 = load ptr, ptr %type_str, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %type_str1 to i64, !dbg !38
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !38
  %cond = trunc i64 %streq to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 0, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %type_str2 = load ptr, ptr %type_str, align 8, !dbg !67
  %v.i643 = ptrtoint ptr %type_str2 to i64, !dbg !67
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !67
  %cond5 = trunc i64 %streq4 to i1, !dbg !67
  br i1 %cond5, label %then6, label %else7, !dbg !67

then6:                                            ; preds = %merge
  ret i64 1, !dbg !68

else7:                                            ; preds = %merge
  br label %merge8, !dbg !68

merge8:                                           ; preds = %else7
  %type_str9 = load ptr, ptr %type_str, align 8, !dbg !68
  %v.i6410 = ptrtoint ptr %type_str9 to i64, !dbg !68
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !68
  %cond12 = trunc i64 %streq11 to i1, !dbg !68
  br i1 %cond12, label %then13, label %else14, !dbg !68

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !69

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !69

merge15:                                          ; preds = %else14
  %type_str16 = load ptr, ptr %type_str, align 8, !dbg !69
  %v.i6417 = ptrtoint ptr %type_str16 to i64, !dbg !69
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !69
  %cond19 = trunc i64 %streq18 to i1, !dbg !69
  br i1 %cond19, label %then20, label %else21, !dbg !69

then20:                                           ; preds = %merge15
  ret i64 5, !dbg !70

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !70

merge22:                                          ; preds = %else21
  %type_str23 = load ptr, ptr %type_str, align 8, !dbg !70
  %v.i6424 = ptrtoint ptr %type_str23 to i64, !dbg !70
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !70
  %cond26 = trunc i64 %streq25 to i1, !dbg !70
  br i1 %cond26, label %then27, label %else28, !dbg !70

then27:                                           ; preds = %merge22
  ret i64 6, !dbg !71

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !71

merge29:                                          ; preds = %else28
  %type_str30 = load ptr, ptr %type_str, align 8, !dbg !71
  %v.i6431 = ptrtoint ptr %type_str30 to i64, !dbg !71
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !71
  %cond33 = trunc i64 %streq32 to i1, !dbg !71
  br i1 %cond33, label %then34, label %else35, !dbg !71

then34:                                           ; preds = %merge29
  ret i64 3, !dbg !72

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !72

merge36:                                          ; preds = %else35
  %type_str37 = load ptr, ptr %type_str, align 8, !dbg !72
  %v.i6438 = ptrtoint ptr %type_str37 to i64, !dbg !72
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !72
  %cond40 = trunc i64 %streq39 to i1, !dbg !72
  br i1 %cond40, label %then41, label %else42, !dbg !72

then41:                                           ; preds = %merge36
  ret i64 4, !dbg !73

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !73

merge43:                                          ; preds = %else42
  %type_str44 = load ptr, ptr %type_str, align 8, !dbg !73
  %v.i6445 = ptrtoint ptr %type_str44 to i64, !dbg !73
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !73
  %cond47 = trunc i64 %streq46 to i1, !dbg !73
  br i1 %cond47, label %then48, label %else49, !dbg !73

then48:                                           ; preds = %merge43
  ret i64 7, !dbg !74

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !74

merge50:                                          ; preds = %else49
  %type_str51 = load ptr, ptr %type_str, align 8, !dbg !74
  %v.i6452 = ptrtoint ptr %type_str51 to i64, !dbg !74
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !74
  %cond54 = trunc i64 %streq53 to i1, !dbg !74
  br i1 %cond54, label %then55, label %else56, !dbg !74

then55:                                           ; preds = %merge50
  ret i64 8, !dbg !75

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !75

merge57:                                          ; preds = %else56
  %type_str58 = load ptr, ptr %type_str, align 8, !dbg !75
  %v.i6459 = ptrtoint ptr %type_str58 to i64, !dbg !75
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !75
  %cond61 = trunc i64 %streq60 to i1, !dbg !75
  br i1 %cond61, label %then62, label %else63, !dbg !75

then62:                                           ; preds = %merge57
  ret i64 9, !dbg !76

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !76

merge64:                                          ; preds = %else63
  %type_str65 = load ptr, ptr %type_str, align 8, !dbg !76
  %v.i6466 = ptrtoint ptr %type_str65 to i64, !dbg !76
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !76
  %cond68 = trunc i64 %streq67 to i1, !dbg !76
  br i1 %cond68, label %then69, label %else70, !dbg !76

then69:                                           ; preds = %merge64
  ret i64 10, !dbg !77

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !77

merge71:                                          ; preds = %else70
  %type_str72 = load ptr, ptr %type_str, align 8, !dbg !77
  %v.i6473 = ptrtoint ptr %type_str72 to i64, !dbg !77
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !77
  %cond75 = trunc i64 %streq74 to i1, !dbg !77
  br i1 %cond75, label %then76, label %else77, !dbg !77

then76:                                           ; preds = %merge71
  ret i64 11, !dbg !78

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !78

merge78:                                          ; preds = %else77
  %type_str79 = load ptr, ptr %type_str, align 8, !dbg !78
  %v.i6480 = ptrtoint ptr %type_str79 to i64, !dbg !78
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !78
  %cond82 = trunc i64 %streq81 to i1, !dbg !78
  br i1 %cond82, label %then83, label %else84, !dbg !78

then83:                                           ; preds = %merge78
  ret i64 12, !dbg !79

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !79

merge85:                                          ; preds = %else84
  %type_str86 = load ptr, ptr %type_str, align 8, !dbg !79
  %v.i6487 = ptrtoint ptr %type_str86 to i64, !dbg !79
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !79
  %cond89 = trunc i64 %streq88 to i1, !dbg !79
  br i1 %cond89, label %then90, label %else91, !dbg !79

then90:                                           ; preds = %merge85
  ret i64 13, !dbg !80

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !80

merge92:                                          ; preds = %else91
  %type_str93 = load ptr, ptr %type_str, align 8, !dbg !80
  %v.i6494 = ptrtoint ptr %type_str93 to i64, !dbg !80
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !80
  %cond96 = trunc i64 %streq95 to i1, !dbg !80
  br i1 %cond96, label %then97, label %else98, !dbg !80

then97:                                           ; preds = %merge92
  ret i64 13, !dbg !81

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !81

merge99:                                          ; preds = %else98
  %type_str100 = load ptr, ptr %type_str, align 8, !dbg !81
  %v.i64101 = ptrtoint ptr %type_str100 to i64, !dbg !81
  %streq102 = call i64 @str_eq(i64 %v.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !81
  %cond103 = trunc i64 %streq102 to i1, !dbg !81
  br i1 %cond103, label %then104, label %else105, !dbg !81

then104:                                          ; preds = %merge99
  ret i64 14, !dbg !82

else105:                                          ; preds = %merge99
  br label %merge106, !dbg !82

merge106:                                         ; preds = %else105
  %type_str107 = load ptr, ptr %type_str, align 8, !dbg !82
  %v.i64108 = ptrtoint ptr %type_str107 to i64, !dbg !82
  %streq109 = call i64 @str_eq(i64 %v.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !82
  %cond110 = trunc i64 %streq109 to i1, !dbg !82
  br i1 %cond110, label %then111, label %else112, !dbg !82

then111:                                          ; preds = %merge106
  ret i64 15, !dbg !83

else112:                                          ; preds = %merge106
  br label %merge113, !dbg !83

merge113:                                         ; preds = %else112
  %type_str114 = load ptr, ptr %type_str, align 8, !dbg !83
  %v.i64115 = ptrtoint ptr %type_str114 to i64, !dbg !83
  %streq116 = call i64 @str_eq(i64 %v.i64115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !83
  %cond117 = trunc i64 %streq116 to i1, !dbg !83
  br i1 %cond117, label %then118, label %else119, !dbg !83

then118:                                          ; preds = %merge113
  ret i64 16, !dbg !84

else119:                                          ; preds = %merge113
  br label %merge120, !dbg !84

merge120:                                         ; preds = %else119
  %type_str121 = load ptr, ptr %type_str, align 8, !dbg !84
  %v.i64122 = ptrtoint ptr %type_str121 to i64, !dbg !84
  %streq123 = call i64 @str_eq(i64 %v.i64122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !84
  %cond124 = trunc i64 %streq123 to i1, !dbg !84
  br i1 %cond124, label %then125, label %else126, !dbg !84

then125:                                          ; preds = %merge120
  ret i64 17, !dbg !85

else126:                                          ; preds = %merge120
  br label %merge127, !dbg !85

merge127:                                         ; preds = %else126
  %type_str128 = load ptr, ptr %type_str, align 8, !dbg !85
  %v.i64129 = ptrtoint ptr %type_str128 to i64, !dbg !85
  %streq130 = call i64 @str_eq(i64 %v.i64129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !85
  %cond131 = trunc i64 %streq130 to i1, !dbg !85
  br i1 %cond131, label %then132, label %else133, !dbg !85

then132:                                          ; preds = %merge127
  ret i64 18, !dbg !86

else133:                                          ; preds = %merge127
  br label %merge134, !dbg !86

merge134:                                         ; preds = %else133
  %type_str135 = load ptr, ptr %type_str, align 8, !dbg !86
  %v.i64136 = ptrtoint ptr %type_str135 to i64, !dbg !86
  %streq137 = call i64 @str_eq(i64 %v.i64136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !86
  %cond138 = trunc i64 %streq137 to i1, !dbg !86
  br i1 %cond138, label %then139, label %else140, !dbg !86

then139:                                          ; preds = %merge134
  ret i64 19, !dbg !87

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !87

merge141:                                         ; preds = %else140
  %type_str142 = load ptr, ptr %type_str, align 8, !dbg !87
  %v.i64143 = ptrtoint ptr %type_str142 to i64, !dbg !87
  %streq144 = call i64 @str_eq(i64 %v.i64143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !87
  %cond145 = trunc i64 %streq144 to i1, !dbg !87
  br i1 %cond145, label %then146, label %else147, !dbg !87

then146:                                          ; preds = %merge141
  ret i64 20, !dbg !88

else147:                                          ; preds = %merge141
  br label %merge148, !dbg !88

merge148:                                         ; preds = %else147
  %type_str149 = load ptr, ptr %type_str, align 8, !dbg !88
  %v.i64150 = ptrtoint ptr %type_str149 to i64, !dbg !88
  %streq151 = call i64 @str_eq(i64 %v.i64150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !88
  %cond152 = trunc i64 %streq151 to i1, !dbg !88
  br i1 %cond152, label %then153, label %else154, !dbg !88

then153:                                          ; preds = %merge148
  ret i64 21, !dbg !89

else154:                                          ; preds = %merge148
  br label %merge155, !dbg !89

merge155:                                         ; preds = %else154
  %type_str156 = load ptr, ptr %type_str, align 8, !dbg !89
  %v.i64157 = ptrtoint ptr %type_str156 to i64, !dbg !89
  %streq158 = call i64 @str_eq(i64 %v.i64157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !89
  %cond159 = trunc i64 %streq158 to i1, !dbg !89
  br i1 %cond159, label %then160, label %else161, !dbg !89

then160:                                          ; preds = %merge155
  ret i64 22, !dbg !90

else161:                                          ; preds = %merge155
  br label %merge162, !dbg !90

merge162:                                         ; preds = %else161
  %type_str163 = load ptr, ptr %type_str, align 8, !dbg !90
  %v.i64164 = ptrtoint ptr %type_str163 to i64, !dbg !90
  %streq165 = call i64 @str_eq(i64 %v.i64164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !90
  %cond166 = trunc i64 %streq165 to i1, !dbg !90
  br i1 %cond166, label %then167, label %else168, !dbg !90

then167:                                          ; preds = %merge162
  ret i64 23, !dbg !91

else168:                                          ; preds = %merge162
  br label %merge169, !dbg !91

merge169:                                         ; preds = %else168
  %type_str170 = load ptr, ptr %type_str, align 8, !dbg !91
  %v.i64171 = ptrtoint ptr %type_str170 to i64, !dbg !91
  %streq172 = call i64 @str_eq(i64 %v.i64171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !91
  %cond173 = trunc i64 %streq172 to i1, !dbg !91
  br i1 %cond173, label %then174, label %else175, !dbg !91

then174:                                          ; preds = %merge169
  ret i64 23, !dbg !92

else175:                                          ; preds = %merge169
  br label %merge176, !dbg !92

merge176:                                         ; preds = %else175
  %type_str177 = load ptr, ptr %type_str, align 8, !dbg !92
  %v.i64178 = ptrtoint ptr %type_str177 to i64, !dbg !92
  %streq179 = call i64 @str_eq(i64 %v.i64178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !92
  %cond180 = trunc i64 %streq179 to i1, !dbg !92
  br i1 %cond180, label %then181, label %else182, !dbg !92

then181:                                          ; preds = %merge176
  ret i64 24, !dbg !93

else182:                                          ; preds = %merge176
  br label %merge183, !dbg !93

merge183:                                         ; preds = %else182
  %type_str184 = load ptr, ptr %type_str, align 8, !dbg !93
  %v.i64185 = ptrtoint ptr %type_str184 to i64, !dbg !93
  %streq186 = call i64 @str_eq(i64 %v.i64185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !93
  %cond187 = trunc i64 %streq186 to i1, !dbg !93
  br i1 %cond187, label %then188, label %else189, !dbg !93

then188:                                          ; preds = %merge183
  ret i64 24, !dbg !94

else189:                                          ; preds = %merge183
  br label %merge190, !dbg !94

merge190:                                         ; preds = %else189
  %type_str191 = load ptr, ptr %type_str, align 8, !dbg !94
  %v.i64192 = ptrtoint ptr %type_str191 to i64, !dbg !94
  %streq193 = call i64 @str_eq(i64 %v.i64192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !94
  %cond194 = trunc i64 %streq193 to i1, !dbg !94
  br i1 %cond194, label %then195, label %else196, !dbg !94

then195:                                          ; preds = %merge190
  ret i64 25, !dbg !95

else196:                                          ; preds = %merge190
  br label %merge197, !dbg !95

merge197:                                         ; preds = %else196
  %type_str198 = load ptr, ptr %type_str, align 8, !dbg !95
  %v.i64199 = ptrtoint ptr %type_str198 to i64, !dbg !95
  %streq200 = call i64 @str_eq(i64 %v.i64199, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !95
  %cond201 = trunc i64 %streq200 to i1, !dbg !95
  br i1 %cond201, label %then202, label %else203, !dbg !95

then202:                                          ; preds = %merge197
  ret i64 25, !dbg !96

else203:                                          ; preds = %merge197
  br label %merge204, !dbg !96

merge204:                                         ; preds = %else203
  %type_str205 = load ptr, ptr %type_str, align 8, !dbg !96
  %v.i64206 = ptrtoint ptr %type_str205 to i64, !dbg !96
  %streq207 = call i64 @str_eq(i64 %v.i64206, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !96
  %cond208 = trunc i64 %streq207 to i1, !dbg !96
  br i1 %cond208, label %then209, label %else210, !dbg !96

then209:                                          ; preds = %merge204
  ret i64 26, !dbg !97

else210:                                          ; preds = %merge204
  br label %merge211, !dbg !97

merge211:                                         ; preds = %else210
  %type_str212 = load ptr, ptr %type_str, align 8, !dbg !97
  %v.i64213 = ptrtoint ptr %type_str212 to i64, !dbg !97
  %streq214 = call i64 @str_eq(i64 %v.i64213, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !97
  %cond215 = trunc i64 %streq214 to i1, !dbg !97
  br i1 %cond215, label %then216, label %else217, !dbg !97

then216:                                          ; preds = %merge211
  ret i64 26, !dbg !98

else217:                                          ; preds = %merge211
  br label %merge218, !dbg !98

merge218:                                         ; preds = %else217
  ret i64 27, !dbg !99
}

declare i64 @str_eq(ptr, ptr)

define void @bind_generator_add_func(ptr %0, ptr %1) !dbg !100 {
entry:
  %gen = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %gen, align 8, !dbg !99
  %decl = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %decl, align 8, !dbg !99
  %gen1 = load ptr, ptr %gen, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !99
  %func_decls = load i64, ptr %field, align 8, !dbg !99
  %decl2 = load ptr, ptr %decl, align 8, !dbg !99
  %v.i643 = ptrtoint ptr %decl2 to i64, !dbg !99
  %call = call i64 @List.push(i64 %func_decls, i64 %v.i643), !dbg !99
  ret void, !dbg !99
}

declare i64 @List.push(i64, i64)

define void @bind_generator_add_struct(ptr %0, ptr %1) !dbg !101 {
entry:
  %gen = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %gen, align 8, !dbg !99
  %decl = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %decl, align 8, !dbg !99
  %gen1 = load ptr, ptr %gen, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !99
  %struct_decls = load i64, ptr %field, align 8, !dbg !99
  %decl2 = load ptr, ptr %decl, align 8, !dbg !99
  %v.i643 = ptrtoint ptr %decl2 to i64, !dbg !99
  %call = call i64 @List.push(i64 %struct_decls, i64 %v.i643), !dbg !99
  ret void, !dbg !99
}

define ptr @generate_foreign_block(ptr %0) !dbg !102 {
entry:
  %gen = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %gen, align 8, !dbg !99
  %lb = alloca i64, align 8, !dbg !114
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !114
    #dbg_declare(ptr %lb, !104, !DIExpression(), !115)
  %rb = alloca i64, align 8, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !116
    #dbg_declare(ptr %rb, !106, !DIExpression(), !117)
  %gen1 = load ptr, ptr %gen, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !118
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !118
  %config = load i64, ptr %field, align 8, !dbg !118
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !118
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !118
  %lib_name = load i64, ptr %field3, align 8, !dbg !118
  %lib = alloca i64, align 8, !dbg !118
  store i64 %lib_name, ptr %lib, align 8, !dbg !118
    #dbg_declare(ptr %lib, !107, !DIExpression(), !119)
  %out = alloca ptr, align 8, !dbg !120
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), i64 %lib_name), !dbg !120
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !120
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !120
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !120
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !120
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !120
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !120
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !120
  store i64 %concat.i649, ptr %out, align 8, !dbg !120
    #dbg_declare(ptr %out, !108, !DIExpression(), !121)
  %gen10 = load ptr, ptr %gen, align 8, !dbg !122
  %v.i6411 = ptrtoint ptr %gen10 to i64, !dbg !122
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !122
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !122
  %func_decls = load i64, ptr %field13, align 8, !dbg !122
  %call = call i64 @List.len(i64 %func_decls), !dbg !122
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122
  br label %for.cond, !dbg !122

for.cond:                                         ; preds = %for.inc, %entry
  %i14 = load i64, ptr %i, align 8, !dbg !122
  %cmp = icmp slt i64 %i14, %call, !dbg !122
  br i1 %cmp, label %for.body, label %for.end, !dbg !122

for.body:                                         ; preds = %for.cond
  %gen15 = load ptr, ptr %gen, align 8, !dbg !123
  %v.i6416 = ptrtoint ptr %gen15 to i64, !dbg !123
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !123
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !123
  %func_decls19 = load i64, ptr %field18, align 8, !dbg !123
  %i20 = load i64, ptr %i, align 8, !dbg !123
  %idx = call i64 @List.__index(i64 %func_decls19, i64 %i20), !dbg !123
  %decl = alloca i64, align 8, !dbg !123
  store i64 %idx, ptr %decl, align 8, !dbg !123
    #dbg_declare(ptr %decl, !109, !DIExpression(), !124)
  %s.ptr21 = inttoptr i64 %idx to ptr, !dbg !123
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !123
  %is_variadic = load i64, ptr %field22, align 8, !dbg !123
  %cond = trunc i64 %is_variadic to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

for.inc:                                          ; preds = %merge101
  %i.cur117 = load i64, ptr %i, align 8, !dbg !125
  %i.next118 = add i64 %i.cur117, 1, !dbg !125
  store i64 %i.next118, ptr %i, align 8, !dbg !125
  br label %for.cond, !dbg !125

for.end:                                          ; preds = %for.cond
  %out119 = load ptr, ptr %out, align 8, !dbg !126
  %concat120 = call ptr @__vela_string_concat(ptr %out119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !126
  %concat.i64121 = ptrtoint ptr %concat120 to i64, !dbg !126
  %concat122 = call ptr @__vela_string_concat(i64 %concat.i64121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !126
  %concat.i64123 = ptrtoint ptr %concat122 to i64, !dbg !126
  store i64 %concat.i64123, ptr %out, align 8, !dbg !126
  %out124 = load ptr, ptr %out, align 8, !dbg !127
  %v.i64125 = ptrtoint ptr %out124 to i64, !dbg !127
  %ret.ptr = inttoptr i64 %v.i64125 to ptr, !dbg !127
  ret ptr %ret.ptr, !dbg !127

then:                                             ; preds = %for.body
  %s.ptr23 = inttoptr i64 %idx to ptr, !dbg !123
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !123
  %params = load i64, ptr %field24, align 8, !dbg !123
  %call25 = call i64 @List.len(i64 %params), !dbg !123
  %eq = icmp eq i64 %call25, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond26 = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond26, label %then27, label %else28, !dbg !123

else:                                             ; preds = %for.body
  br label %merge, !dbg !128

merge:                                            ; preds = %else, %merge29
  %ifval30 = phi i64 [ %ifval, %merge29 ], [ 0, %else ], !dbg !128
  %sig = alloca ptr, align 8, !dbg !129
  %field31 = call i64 @CFuncDecl.__field_get_name(i64 %idx), !dbg !129
  %concat32 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 %field31), !dbg !129
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !129
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !129
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !129
  store i64 %concat.i6435, ptr %sig, align 8, !dbg !129
    #dbg_declare(ptr %sig, !110, !DIExpression(), !130)
  %s.ptr36 = inttoptr i64 %idx to ptr, !dbg !131
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !131
  %params38 = load i64, ptr %field37, align 8, !dbg !131
  %call39 = call i64 @List.len(i64 %params38), !dbg !131
  %j = alloca i64, align 8, !dbg !131
  store i64 0, ptr %j, align 8, !dbg !131
  br label %for.cond40, !dbg !131

then27:                                           ; preds = %then
  br label %merge29, !dbg !128

else28:                                           ; preds = %then
  br label %merge29, !dbg !128

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ 0, %then27 ], [ 0, %else28 ], !dbg !128
  br label %merge, !dbg !128

for.cond40:                                       ; preds = %for.inc42, %merge
  %i44 = load i64, ptr %j, align 8, !dbg !131
  %cmp45 = icmp slt i64 %i44, %call39, !dbg !131
  br i1 %cmp45, label %for.body41, label %for.end43, !dbg !131

for.body41:                                       ; preds = %for.cond40
  %s.ptr46 = inttoptr i64 %idx to ptr, !dbg !132
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !132
  %params48 = load i64, ptr %field47, align 8, !dbg !132
  %j49 = load i64, ptr %j, align 8, !dbg !132
  %idx50 = call i64 @List.__index(i64 %params48, i64 %j49), !dbg !132
  %p = alloca i64, align 8, !dbg !132
  store i64 %idx50, ptr %p, align 8, !dbg !132
    #dbg_declare(ptr %p, !111, !DIExpression(), !133)
  %j51 = load i64, ptr %j, align 8, !dbg !132
  %gt = icmp sgt i64 %j51, 0, !dbg !132
  %gt.i64 = zext i1 %gt to i64, !dbg !132
  %cond52 = trunc i64 %gt.i64 to i1, !dbg !132
  br i1 %cond52, label %then53, label %else54, !dbg !132

for.inc42:                                        ; preds = %merge55
  %i.cur = load i64, ptr %j, align 8, !dbg !134
  %i.next = add i64 %i.cur, 1, !dbg !134
  store i64 %i.next, ptr %j, align 8, !dbg !134
  br label %for.cond40, !dbg !134

for.end43:                                        ; preds = %for.cond40
  %s.ptr71 = inttoptr i64 %idx to ptr, !dbg !134
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !134
  %is_variadic73 = load i64, ptr %field72, align 8, !dbg !134
  %cond74 = trunc i64 %is_variadic73 to i1, !dbg !134
  br i1 %cond74, label %then75, label %else76, !dbg !134

then53:                                           ; preds = %for.body41
  %sig56 = load ptr, ptr %sig, align 8, !dbg !135
  %concat57 = call ptr @__vela_string_concat(ptr %sig56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !135
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !135
  store i64 %concat.i6458, ptr %sig, align 8, !dbg !135
  br label %merge55, !dbg !135

else54:                                           ; preds = %for.body41
  br label %merge55, !dbg !135

merge55:                                          ; preds = %else54, %then53
  %ifval59 = phi i64 [ %concat.i6458, %then53 ], [ 0, %else54 ], !dbg !135
  %s.ptr60 = inttoptr i64 %idx50 to ptr, !dbg !136
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !136
  %c_type = load i64, ptr %field61, align 8, !dbg !136
  %a.ptr = inttoptr i64 %c_type to ptr, !dbg !136
  %call62 = call ptr @c_type_to_vela(ptr %a.ptr), !dbg !136
  %r.nat = ptrtoint ptr %call62 to i64, !dbg !136
  %vt = alloca i64, align 8, !dbg !136
  store i64 %r.nat, ptr %vt, align 8, !dbg !136
    #dbg_declare(ptr %vt, !112, !DIExpression(), !137)
  %sig63 = load ptr, ptr %sig, align 8, !dbg !134
  %field64 = call i64 @CParam.__field_get_name(i64 %idx50), !dbg !134
  %concat65 = call ptr @__vela_string_concat(ptr %sig63, i64 %field64), !dbg !134
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !134
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !134
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !134
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 %r.nat), !dbg !134
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !134
  store i64 %concat.i6470, ptr %sig, align 8, !dbg !134
  br label %for.inc42, !dbg !134

then75:                                           ; preds = %for.end43
  %s.ptr78 = inttoptr i64 %idx to ptr, !dbg !134
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !134
  %params80 = load i64, ptr %field79, align 8, !dbg !134
  %call81 = call i64 @List.len(i64 %params80), !dbg !134
  %gt82 = icmp sgt i64 %call81, 0, !dbg !134
  %gt.i6483 = zext i1 %gt82 to i64, !dbg !134
  %cond84 = trunc i64 %gt.i6483 to i1, !dbg !134
  br i1 %cond84, label %then85, label %else86, !dbg !134

else76:                                           ; preds = %for.end43
  br label %merge77, !dbg !138

merge77:                                          ; preds = %else76, %merge87
  %ifval92 = phi i64 [ %ifval91, %merge87 ], [ 0, %else76 ], !dbg !138
  %s.ptr93 = inttoptr i64 %idx to ptr, !dbg !139
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 1, !dbg !139
  %return_type = load i64, ptr %field94, align 8, !dbg !139
  %a.ptr95 = inttoptr i64 %return_type to ptr, !dbg !139
  %call96 = call ptr @c_type_to_vela(ptr %a.ptr95), !dbg !139
  %r.nat97 = ptrtoint ptr %call96 to i64, !dbg !139
  %ret = alloca i64, align 8, !dbg !139
  store i64 %r.nat97, ptr %ret, align 8, !dbg !139
    #dbg_declare(ptr %ret, !113, !DIExpression(), !140)
  %streq = call i64 @str_eq(i64 %r.nat97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !139
  %cond98 = trunc i64 %streq to i1, !dbg !139
  br i1 %cond98, label %then99, label %else100, !dbg !139

then85:                                           ; preds = %then75
  %sig88 = load ptr, ptr %sig, align 8, !dbg !138
  %concat89 = call ptr @__vela_string_concat(ptr %sig88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !138
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !138
  store i64 %concat.i6490, ptr %sig, align 8, !dbg !138
  br label %merge87, !dbg !138

else86:                                           ; preds = %then75
  br label %merge87, !dbg !138

merge87:                                          ; preds = %else86, %then85
  %ifval91 = phi i64 [ %concat.i6490, %then85 ], [ 0, %else86 ], !dbg !138
  br label %merge77, !dbg !138

then99:                                           ; preds = %merge77
  %sig102 = load ptr, ptr %sig, align 8, !dbg !141
  %concat103 = call ptr @__vela_string_concat(ptr %sig102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !141
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !141
  store i64 %concat.i64104, ptr %sig, align 8, !dbg !141
  br label %merge101, !dbg !141

else100:                                          ; preds = %merge77
  %sig105 = load ptr, ptr %sig, align 8, !dbg !142
  %concat106 = call ptr @__vela_string_concat(ptr %sig105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !142
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !142
  %concat108 = call ptr @__vela_string_concat(i64 %concat.i64107, i64 %r.nat97), !dbg !142
  %concat.i64109 = ptrtoint ptr %concat108 to i64, !dbg !142
  store i64 %concat.i64109, ptr %sig, align 8, !dbg !142
  br label %merge101, !dbg !142

merge101:                                         ; preds = %else100, %then99
  %ifval110 = phi i64 [ %concat.i64104, %then99 ], [ %concat.i64109, %else100 ], !dbg !142
  %out111 = load ptr, ptr %out, align 8, !dbg !125
  %sig112 = load ptr, ptr %sig, align 8, !dbg !125
  %concat113 = call ptr @__vela_string_concat(ptr %out111, ptr %sig112), !dbg !125
  %concat.i64114 = ptrtoint ptr %concat113 to i64, !dbg !125
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !125
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !125
  store i64 %concat.i64116, ptr %out, align 8, !dbg !125
  br label %for.inc, !dbg !125
}

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define ptr @generate_safe_wrapper(ptr %0, ptr %1) !dbg !143 {
entry:
  %decl = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %decl, align 8, !dbg !127
  %lib_name = alloca ptr, align 8, !dbg !127
  store ptr %1, ptr %lib_name, align 8, !dbg !127
  %lb = alloca i64, align 8, !dbg !155
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !155
    #dbg_declare(ptr %lb, !145, !DIExpression(), !156)
  %rb = alloca i64, align 8, !dbg !157
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !157
    #dbg_declare(ptr %rb, !146, !DIExpression(), !158)
  %wrapper = alloca ptr, align 8, !dbg !159
  %decl1 = load ptr, ptr %decl, align 8, !dbg !159
  %field = call i64 @CFuncDecl.__field_get_name(ptr %decl1), !dbg !159
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), i64 %field), !dbg !159
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !159
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !159
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !159
  store i64 %concat.i643, ptr %wrapper, align 8, !dbg !159
    #dbg_declare(ptr %wrapper, !147, !DIExpression(), !160)
  %trust_line = alloca i64, align 8, !dbg !161
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), ptr %trust_line, align 8, !dbg !161
    #dbg_declare(ptr %trust_line, !148, !DIExpression(), !162)
  %wrapper4 = load ptr, ptr %wrapper, align 8, !dbg !163
  %concat5 = call ptr @__vela_string_concat(ptr %wrapper4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !163
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !163
  store i64 %concat.i646, ptr %wrapper, align 8, !dbg !163
  %sig = alloca ptr, align 8, !dbg !164
  %decl7 = load ptr, ptr %decl, align 8, !dbg !164
  %field8 = call i64 @CFuncDecl.__field_get_name(ptr %decl7), !dbg !164
  %concat9 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), i64 %field8), !dbg !164
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !164
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !164
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !164
  store i64 %concat.i6412, ptr %sig, align 8, !dbg !164
    #dbg_declare(ptr %sig, !149, !DIExpression(), !165)
  %decl13 = load ptr, ptr %decl, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %decl13 to i64, !dbg !166
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !166
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !166
  %params = load i64, ptr %field14, align 8, !dbg !166
  %call = call i64 @List.len(i64 %params), !dbg !166
  %j = alloca i64, align 8, !dbg !166
  store i64 0, ptr %j, align 8, !dbg !166
  br label %for.cond, !dbg !166

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %j, align 8, !dbg !166
  %cmp = icmp slt i64 %i, %call, !dbg !166
  br i1 %cmp, label %for.body, label %for.end, !dbg !166

for.body:                                         ; preds = %for.cond
  %decl15 = load ptr, ptr %decl, align 8, !dbg !167
  %v.i6416 = ptrtoint ptr %decl15 to i64, !dbg !167
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !167
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !167
  %params19 = load i64, ptr %field18, align 8, !dbg !167
  %j20 = load i64, ptr %j, align 8, !dbg !167
  %idx = call i64 @List.__index(i64 %params19, i64 %j20), !dbg !167
  %p = alloca i64, align 8, !dbg !167
  store i64 %idx, ptr %p, align 8, !dbg !167
    #dbg_declare(ptr %p, !150, !DIExpression(), !168)
  %j21 = load i64, ptr %j, align 8, !dbg !167
  %gt = icmp sgt i64 %j21, 0, !dbg !167
  %gt.i64 = zext i1 %gt to i64, !dbg !167
  %cond = trunc i64 %gt.i64 to i1, !dbg !167
  br i1 %cond, label %then, label %else, !dbg !167

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !169
  %i.next = add i64 %i.cur, 1, !dbg !169
  store i64 %i.next, ptr %j, align 8, !dbg !169
  br label %for.cond, !dbg !169

for.end:                                          ; preds = %for.cond
  %decl36 = load ptr, ptr %decl, align 8, !dbg !170
  %v.i6437 = ptrtoint ptr %decl36 to i64, !dbg !170
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !170
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !170
  %return_type = load i64, ptr %field39, align 8, !dbg !170
  %a.ptr40 = inttoptr i64 %return_type to ptr, !dbg !170
  %call41 = call ptr @c_type_to_vela(ptr %a.ptr40), !dbg !170
  %r.nat42 = ptrtoint ptr %call41 to i64, !dbg !170
  %ret = alloca i64, align 8, !dbg !170
  store i64 %r.nat42, ptr %ret, align 8, !dbg !170
    #dbg_declare(ptr %ret, !152, !DIExpression(), !171)
  %streq = call i64 @str_eq(i64 %r.nat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !170
  %cond43 = trunc i64 %streq to i1, !dbg !170
  br i1 %cond43, label %then44, label %else45, !dbg !170

then:                                             ; preds = %for.body
  %sig22 = load ptr, ptr %sig, align 8, !dbg !172
  %concat23 = call ptr @__vela_string_concat(ptr %sig22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !172
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !172
  store i64 %concat.i6424, ptr %sig, align 8, !dbg !172
  br label %merge, !dbg !172

else:                                             ; preds = %for.body
  br label %merge, !dbg !172

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6424, %then ], [ 0, %else ], !dbg !172
  %s.ptr25 = inttoptr i64 %idx to ptr, !dbg !173
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !173
  %c_type = load i64, ptr %field26, align 8, !dbg !173
  %a.ptr = inttoptr i64 %c_type to ptr, !dbg !173
  %call27 = call ptr @c_type_to_vela(ptr %a.ptr), !dbg !173
  %r.nat = ptrtoint ptr %call27 to i64, !dbg !173
  %vt = alloca i64, align 8, !dbg !173
  store i64 %r.nat, ptr %vt, align 8, !dbg !173
    #dbg_declare(ptr %vt, !151, !DIExpression(), !174)
  %sig28 = load ptr, ptr %sig, align 8, !dbg !169
  %field29 = call i64 @CParam.__field_get_name(i64 %idx), !dbg !169
  %concat30 = call ptr @__vela_string_concat(ptr %sig28, i64 %field29), !dbg !169
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !169
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !169
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !169
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %r.nat), !dbg !169
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !169
  store i64 %concat.i6435, ptr %sig, align 8, !dbg !169
  br label %for.inc, !dbg !169

then44:                                           ; preds = %for.end
  %sig47 = load ptr, ptr %sig, align 8, !dbg !175
  %concat48 = call ptr @__vela_string_concat(ptr %sig47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !175
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !175
  store i64 %concat.i6449, ptr %sig, align 8, !dbg !175
  br label %merge46, !dbg !175

else45:                                           ; preds = %for.end
  %sig50 = load ptr, ptr %sig, align 8, !dbg !176
  %concat51 = call ptr @__vela_string_concat(ptr %sig50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !176
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 %r.nat42), !dbg !176
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !176
  store i64 %concat.i6454, ptr %sig, align 8, !dbg !176
  br label %merge46, !dbg !176

merge46:                                          ; preds = %else45, %then44
  %ifval55 = phi i64 [ %concat.i6449, %then44 ], [ %concat.i6454, %else45 ], !dbg !176
  %wrapper56 = load ptr, ptr %wrapper, align 8, !dbg !177
  %sig57 = load ptr, ptr %sig, align 8, !dbg !177
  %concat58 = call ptr @__vela_string_concat(ptr %wrapper56, ptr %sig57), !dbg !177
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !177
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !177
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !177
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !177
  store i64 %concat.i6465, ptr %wrapper, align 8, !dbg !177
  %wrapper66 = load ptr, ptr %wrapper, align 8, !dbg !178
  %concat67 = call ptr @__vela_string_concat(ptr %wrapper66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !178
  %decl69 = load ptr, ptr %decl, align 8, !dbg !178
  %field70 = call i64 @CFuncDecl.__field_get_name(ptr %decl69), !dbg !178
  %concat71 = call ptr @__vela_string_concat(i64 %concat.i6468, i64 %field70), !dbg !178
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !178
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6472, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !178
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !178
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !178
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !178
  store i64 %concat.i6478, ptr %wrapper, align 8, !dbg !178
  %call79 = alloca ptr, align 8, !dbg !179
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), ptr %call79, align 8, !dbg !179
    #dbg_declare(ptr %call79, !153, !DIExpression(), !180)
  %streq80 = call i64 @str_eq(i64 %r.nat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !179
  %strne.cmp = icmp eq i64 %streq80, 0, !dbg !179
  %strne = zext i1 %strne.cmp to i64, !dbg !179
  %cond81 = trunc i64 %strne to i1, !dbg !179
  br i1 %cond81, label %then82, label %else83, !dbg !179

then82:                                           ; preds = %merge46
  %call85 = load ptr, ptr %call79, align 8, !dbg !181
  %concat86 = call ptr @__vela_string_concat(ptr %call85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6487 = ptrtoint ptr %concat86 to i64, !dbg !181
  store i64 %concat.i6487, ptr %call79, align 8, !dbg !181
  br label %merge84, !dbg !181

else83:                                           ; preds = %merge46
  br label %merge84, !dbg !181

merge84:                                          ; preds = %else83, %then82
  %ifval88 = phi i64 [ %concat.i6487, %then82 ], [ 0, %else83 ], !dbg !181
  %call89 = load ptr, ptr %call79, align 8, !dbg !182
  %decl90 = load ptr, ptr %decl, align 8, !dbg !182
  %field91 = call i64 @CFuncDecl.__field_get_name(ptr %decl90), !dbg !182
  %concat92 = call ptr @__vela_string_concat(ptr %call89, i64 %field91), !dbg !182
  %concat.i6493 = ptrtoint ptr %concat92 to i64, !dbg !182
  %concat94 = call ptr @__vela_string_concat(i64 %concat.i6493, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !182
  %concat.i6495 = ptrtoint ptr %concat94 to i64, !dbg !182
  store i64 %concat.i6495, ptr %call79, align 8, !dbg !182
  %decl96 = load ptr, ptr %decl, align 8, !dbg !183
  %v.i6497 = ptrtoint ptr %decl96 to i64, !dbg !183
  %s.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !183
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 2, !dbg !183
  %params100 = load i64, ptr %field99, align 8, !dbg !183
  %call101 = call i64 @List.len(i64 %params100), !dbg !183
  %j102 = alloca i64, align 8, !dbg !183
  store i64 0, ptr %j102, align 8, !dbg !183
  br label %for.cond103, !dbg !183

for.cond103:                                      ; preds = %for.inc105, %merge84
  %i107 = load i64, ptr %j102, align 8, !dbg !183
  %cmp108 = icmp slt i64 %i107, %call101, !dbg !183
  br i1 %cmp108, label %for.body104, label %for.end106, !dbg !183

for.body104:                                      ; preds = %for.cond103
  %decl109 = load ptr, ptr %decl, align 8, !dbg !184
  %v.i64110 = ptrtoint ptr %decl109 to i64, !dbg !184
  %s.ptr111 = inttoptr i64 %v.i64110 to ptr, !dbg !184
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 2, !dbg !184
  %params113 = load i64, ptr %field112, align 8, !dbg !184
  %j114 = load i64, ptr %j102, align 8, !dbg !184
  %idx115 = call i64 @List.__index(i64 %params113, i64 %j114), !dbg !184
  %p116 = alloca i64, align 8, !dbg !184
  store i64 %idx115, ptr %p116, align 8, !dbg !184
    #dbg_declare(ptr %p116, !154, !DIExpression(), !185)
  %j117 = load i64, ptr %j102, align 8, !dbg !184
  %gt118 = icmp sgt i64 %j117, 0, !dbg !184
  %gt.i64119 = zext i1 %gt118 to i64, !dbg !184
  %cond120 = trunc i64 %gt.i64119 to i1, !dbg !184
  br i1 %cond120, label %then121, label %else122, !dbg !184

for.inc105:                                       ; preds = %merge123
  %i.cur132 = load i64, ptr %j102, align 8, !dbg !186
  %i.next133 = add i64 %i.cur132, 1, !dbg !186
  store i64 %i.next133, ptr %j102, align 8, !dbg !186
  br label %for.cond103, !dbg !186

for.end106:                                       ; preds = %for.cond103
  %call134 = load ptr, ptr %call79, align 8, !dbg !187
  %concat135 = call ptr @__vela_string_concat(ptr %call134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !187
  %concat.i64136 = ptrtoint ptr %concat135 to i64, !dbg !187
  store i64 %concat.i64136, ptr %call79, align 8, !dbg !187
  %wrapper137 = load ptr, ptr %wrapper, align 8, !dbg !188
  %call138 = load ptr, ptr %call79, align 8, !dbg !188
  %concat139 = call ptr @__vela_string_concat(ptr %wrapper137, ptr %call138), !dbg !188
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !188
  store i64 %concat.i64140, ptr %wrapper, align 8, !dbg !188
  %wrapper141 = load ptr, ptr %wrapper, align 8, !dbg !189
  %concat142 = call ptr @__vela_string_concat(ptr %wrapper141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !189
  %concat.i64143 = ptrtoint ptr %concat142 to i64, !dbg !189
  %concat144 = call ptr @__vela_string_concat(i64 %concat.i64143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !189
  %concat.i64145 = ptrtoint ptr %concat144 to i64, !dbg !189
  %concat146 = call ptr @__vela_string_concat(i64 %concat.i64145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !189
  %concat.i64147 = ptrtoint ptr %concat146 to i64, !dbg !189
  store i64 %concat.i64147, ptr %wrapper, align 8, !dbg !189
  %streq148 = call i64 @str_eq(i64 %r.nat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !189
  %strne.cmp149 = icmp eq i64 %streq148, 0, !dbg !189
  %strne150 = zext i1 %strne.cmp149 to i64, !dbg !189
  %cond151 = trunc i64 %strne150 to i1, !dbg !189
  br i1 %cond151, label %then152, label %else153, !dbg !189

then121:                                          ; preds = %for.body104
  %call124 = load ptr, ptr %call79, align 8, !dbg !190
  %concat125 = call ptr @__vela_string_concat(ptr %call124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64126 = ptrtoint ptr %concat125 to i64, !dbg !190
  store i64 %concat.i64126, ptr %call79, align 8, !dbg !190
  br label %merge123, !dbg !190

else122:                                          ; preds = %for.body104
  br label %merge123, !dbg !190

merge123:                                         ; preds = %else122, %then121
  %ifval127 = phi i64 [ %concat.i64126, %then121 ], [ 0, %else122 ], !dbg !190
  %call128 = load ptr, ptr %call79, align 8, !dbg !186
  %field129 = call i64 @CParam.__field_get_name(i64 %idx115), !dbg !186
  %concat130 = call ptr @__vela_string_concat(ptr %call128, i64 %field129), !dbg !186
  %concat.i64131 = ptrtoint ptr %concat130 to i64, !dbg !186
  store i64 %concat.i64131, ptr %call79, align 8, !dbg !186
  br label %for.inc105, !dbg !186

then152:                                          ; preds = %for.end106
  %wrapper155 = load ptr, ptr %wrapper, align 8, !dbg !191
  %concat156 = call ptr @__vela_string_concat(ptr %wrapper155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !191
  %concat.i64157 = ptrtoint ptr %concat156 to i64, !dbg !191
  store i64 %concat.i64157, ptr %wrapper, align 8, !dbg !191
  br label %merge154, !dbg !191

else153:                                          ; preds = %for.end106
  br label %merge154, !dbg !191

merge154:                                         ; preds = %else153, %then152
  %ifval158 = phi i64 [ %concat.i64157, %then152 ], [ 0, %else153 ], !dbg !191
  %wrapper159 = load ptr, ptr %wrapper, align 8, !dbg !192
  %concat160 = call ptr @__vela_string_concat(ptr %wrapper159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64161 = ptrtoint ptr %concat160 to i64, !dbg !192
  %concat162 = call ptr @__vela_string_concat(i64 %concat.i64161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64163 = ptrtoint ptr %concat162 to i64, !dbg !192
  store i64 %concat.i64163, ptr %wrapper, align 8, !dbg !192
  %wrapper164 = load ptr, ptr %wrapper, align 8, !dbg !193
  %v.i64165 = ptrtoint ptr %wrapper164 to i64, !dbg !193
  %ret.ptr = inttoptr i64 %v.i64165 to ptr, !dbg !193
  ret ptr %ret.ptr, !dbg !193
}

define ptr @generate_type_alias(ptr %0) !dbg !194 {
entry:
  %decl = alloca ptr, align 8, !dbg !193
  store ptr %0, ptr %decl, align 8, !dbg !193
  %lb = alloca i64, align 8, !dbg !201
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !201
    #dbg_declare(ptr %lb, !196, !DIExpression(), !202)
  %rb = alloca i64, align 8, !dbg !203
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !203
    #dbg_declare(ptr %rb, !197, !DIExpression(), !204)
  %decl1 = load ptr, ptr %decl, align 8, !dbg !203
  %v.i64 = ptrtoint ptr %decl1 to i64, !dbg !203
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !203
  %is_opaque = load i64, ptr %field, align 8, !dbg !203
  %cond = trunc i64 %is_opaque to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %entry
  %decl2 = load ptr, ptr %decl, align 8, !dbg !205
  %field3 = call i64 @CStructDecl.__field_get_name(ptr %decl2), !dbg !205
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64), i64 %field3), !dbg !205
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !205
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !205
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !205
  %decl6 = load ptr, ptr %decl, align 8, !dbg !205
  %field7 = call i64 @CStructDecl.__field_get_name(ptr %decl6), !dbg !205
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %field7), !dbg !205
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !205
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !205
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !205
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !205
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !205
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !205
  %ret.ptr = inttoptr i64 %concat.i6419 to ptr, !dbg !205
  ret ptr %ret.ptr, !dbg !205

else:                                             ; preds = %entry
  br label %merge, !dbg !205

merge:                                            ; preds = %else
  %out = alloca ptr, align 8, !dbg !206
  %decl20 = load ptr, ptr %decl, align 8, !dbg !206
  %field21 = call i64 @CStructDecl.__field_get_name(ptr %decl20), !dbg !206
  %concat22 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64), i64 %field21), !dbg !206
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !206
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !206
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !206
  %decl26 = load ptr, ptr %decl, align 8, !dbg !206
  %field27 = call i64 @CStructDecl.__field_get_name(ptr %decl26), !dbg !206
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %field27), !dbg !206
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !206
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !206
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !206
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !206
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !206
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !206
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !206
  store i64 %concat.i6435, ptr %out, align 8, !dbg !206
    #dbg_declare(ptr %out, !198, !DIExpression(), !207)
  %decl36 = load ptr, ptr %decl, align 8, !dbg !208
  %v.i6437 = ptrtoint ptr %decl36 to i64, !dbg !208
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !208
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !208
  %fields = load i64, ptr %field39, align 8, !dbg !208
  %call = call i64 @List.len(i64 %fields), !dbg !208
  %i = alloca i64, align 8, !dbg !208
  store i64 0, ptr %i, align 8, !dbg !208
  br label %for.cond, !dbg !208

for.cond:                                         ; preds = %for.inc, %merge
  %i40 = load i64, ptr %i, align 8, !dbg !208
  %cmp = icmp slt i64 %i40, %call, !dbg !208
  br i1 %cmp, label %for.body, label %for.end, !dbg !208

for.body:                                         ; preds = %for.cond
  %decl41 = load ptr, ptr %decl, align 8, !dbg !209
  %v.i6442 = ptrtoint ptr %decl41 to i64, !dbg !209
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !209
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !209
  %fields45 = load i64, ptr %field44, align 8, !dbg !209
  %i46 = load i64, ptr %i, align 8, !dbg !209
  %idx = call i64 @List.__index(i64 %fields45, i64 %i46), !dbg !209
  %f = alloca i64, align 8, !dbg !209
  store i64 %idx, ptr %f, align 8, !dbg !209
    #dbg_declare(ptr %f, !199, !DIExpression(), !210)
  %s.ptr47 = inttoptr i64 %idx to ptr, !dbg !211
  %field48 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !211
  %c_type = load i64, ptr %field48, align 8, !dbg !211
  %a.ptr = inttoptr i64 %c_type to ptr, !dbg !211
  %call49 = call ptr @c_type_to_vela(ptr %a.ptr), !dbg !211
  %r.nat = ptrtoint ptr %call49 to i64, !dbg !211
  %vt = alloca i64, align 8, !dbg !211
  store i64 %r.nat, ptr %vt, align 8, !dbg !211
    #dbg_declare(ptr %vt, !200, !DIExpression(), !212)
  %out50 = load ptr, ptr %out, align 8, !dbg !213
  %concat51 = call ptr @__vela_string_concat(ptr %out50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !213
  %field53 = call i64 @CStructField.__field_get_name(i64 %idx), !dbg !213
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 %field53), !dbg !213
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !213
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !213
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 %r.nat), !dbg !213
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !213
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !213
  store i64 %concat.i6461, ptr %out, align 8, !dbg !213
  br label %for.inc, !dbg !213

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !213
  %i.next = add i64 %i.cur, 1, !dbg !213
  store i64 %i.next, ptr %i, align 8, !dbg !213
  br label %for.cond, !dbg !213

for.end:                                          ; preds = %for.cond
  %out62 = load ptr, ptr %out, align 8, !dbg !214
  %concat63 = call ptr @__vela_string_concat(ptr %out62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !214
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !214
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !214
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !214
  store i64 %concat.i6466, ptr %out, align 8, !dbg !214
  %out67 = load ptr, ptr %out, align 8, !dbg !215
  %v.i6468 = ptrtoint ptr %out67 to i64, !dbg !215
  %ret.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !215
  ret ptr %ret.ptr69, !dbg !215
}

define void @bind_generator_generate(ptr %0) !dbg !216 {
entry:
  %gen = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %gen, align 8, !dbg !215
  %aliases = alloca ptr, align 8, !dbg !222
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64), ptr %aliases, align 8, !dbg !222
    #dbg_declare(ptr %aliases, !218, !DIExpression(), !223)
  %gen1 = load ptr, ptr %gen, align 8, !dbg !224
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !224
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !224
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !224
  %struct_decls = load i64, ptr %field, align 8, !dbg !224
  %call = call i64 @List.len(i64 %struct_decls), !dbg !224
  %i = alloca i64, align 8, !dbg !224
  store i64 0, ptr %i, align 8, !dbg !224
  br label %for.cond, !dbg !224

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !224
  %cmp = icmp slt i64 %i2, %call, !dbg !224
  br i1 %cmp, label %for.body, label %for.end, !dbg !224

for.body:                                         ; preds = %for.cond
  %gen3 = load ptr, ptr %gen, align 8, !dbg !225
  %v.i644 = ptrtoint ptr %gen3 to i64, !dbg !225
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !225
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !225
  %struct_decls7 = load i64, ptr %field6, align 8, !dbg !225
  %i8 = load i64, ptr %i, align 8, !dbg !225
  %idx = call i64 @List.__index(i64 %struct_decls7, i64 %i8), !dbg !225
  %decl = alloca i64, align 8, !dbg !225
  store i64 %idx, ptr %decl, align 8, !dbg !225
    #dbg_declare(ptr %decl, !219, !DIExpression(), !226)
  %aliases9 = load ptr, ptr %aliases, align 8, !dbg !227
  %concat = call ptr @__vela_string_concat(ptr %aliases9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !227
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !227
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !227
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !227
  store i64 %concat.i6411, ptr %aliases, align 8, !dbg !227
  br label %for.inc, !dbg !227

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !227
  %i.next = add i64 %i.cur, 1, !dbg !227
  store i64 %i.next, ptr %i, align 8, !dbg !227
  br label %for.cond, !dbg !227

for.end:                                          ; preds = %for.cond
  %aliases12 = load ptr, ptr %aliases, align 8, !dbg !228
  %v.i6413 = ptrtoint ptr %aliases12 to i64, !dbg !228
  %gen14 = load ptr, ptr %gen, align 8, !dbg !228
  %v.i6415 = ptrtoint ptr %gen14 to i64, !dbg !228
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !228
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !228
  %output = load i64, ptr %field17, align 8, !dbg !228
  %s.ptr18 = inttoptr i64 %output to ptr, !dbg !228
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !228
  store i64 %v.i6413, ptr %field19, align 8, !dbg !228
  %gen20 = load ptr, ptr %gen, align 8, !dbg !228
  %v.i6421 = ptrtoint ptr %gen20 to i64, !dbg !228
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !228
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !228
  %func_decls = load i64, ptr %field23, align 8, !dbg !228
  %call24 = call i64 @List.len(i64 %func_decls), !dbg !228
  %gt = icmp sgt i64 %call24, 0, !dbg !228
  %gt.i64 = zext i1 %gt to i64, !dbg !228
  %cond = trunc i64 %gt.i64 to i1, !dbg !228
  br i1 %cond, label %then, label %else, !dbg !228

then:                                             ; preds = %for.end
  %gen25 = load ptr, ptr %gen, align 8, !dbg !229
  %v.i6426 = ptrtoint ptr %gen25 to i64, !dbg !229
  %a.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !229
  %call27 = call ptr @generate_foreign_block(ptr %a.ptr), !dbg !229
  %r.nat = ptrtoint ptr %call27 to i64, !dbg !229
  %gen28 = load ptr, ptr %gen, align 8, !dbg !229
  %v.i6429 = ptrtoint ptr %gen28 to i64, !dbg !229
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !229
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !229
  %output32 = load i64, ptr %field31, align 8, !dbg !229
  %s.ptr33 = inttoptr i64 %output32 to ptr, !dbg !229
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !229
  store i64 %r.nat, ptr %field34, align 8, !dbg !229
  br label %merge, !dbg !229

else:                                             ; preds = %for.end
  br label %merge, !dbg !229

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ 0, %else ], !dbg !229
  %gen35 = load ptr, ptr %gen, align 8, !dbg !229
  %v.i6436 = ptrtoint ptr %gen35 to i64, !dbg !229
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !229
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !229
  %config = load i64, ptr %field38, align 8, !dbg !229
  %s.ptr39 = inttoptr i64 %config to ptr, !dbg !229
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !229
  %generate_safe_wrappers = load i64, ptr %field40, align 8, !dbg !229
  %cond41 = trunc i64 %generate_safe_wrappers to i1, !dbg !229
  br i1 %cond41, label %then42, label %else43, !dbg !229

then42:                                           ; preds = %merge
  %wrappers = alloca ptr, align 8, !dbg !230
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64), ptr %wrappers, align 8, !dbg !230
    #dbg_declare(ptr %wrappers, !220, !DIExpression(), !231)
  %gen45 = load ptr, ptr %gen, align 8, !dbg !232
  %v.i6446 = ptrtoint ptr %gen45 to i64, !dbg !232
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !232
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !232
  %func_decls49 = load i64, ptr %field48, align 8, !dbg !232
  %call50 = call i64 @List.len(i64 %func_decls49), !dbg !232
  %i51 = alloca i64, align 8, !dbg !232
  store i64 0, ptr %i51, align 8, !dbg !232
  br label %for.cond52, !dbg !232

else43:                                           ; preds = %merge
  br label %merge44, !dbg !233

merge44:                                          ; preds = %else43, %for.end55
  %ifval120 = phi i64 [ %v.i64112, %for.end55 ], [ 0, %else43 ], !dbg !233
  ret void, !dbg !233

for.cond52:                                       ; preds = %for.inc54, %then42
  %i56 = load i64, ptr %i51, align 8, !dbg !232
  %cmp57 = icmp slt i64 %i56, %call50, !dbg !232
  br i1 %cmp57, label %for.body53, label %for.end55, !dbg !232

for.body53:                                       ; preds = %for.cond52
  %gen58 = load ptr, ptr %gen, align 8, !dbg !234
  %v.i6459 = ptrtoint ptr %gen58 to i64, !dbg !234
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !234
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !234
  %func_decls62 = load i64, ptr %field61, align 8, !dbg !234
  %i63 = load i64, ptr %i51, align 8, !dbg !234
  %idx64 = call i64 @List.__index(i64 %func_decls62, i64 %i63), !dbg !234
  %decl65 = alloca i64, align 8, !dbg !234
  store i64 %idx64, ptr %decl65, align 8, !dbg !234
    #dbg_declare(ptr %decl65, !221, !DIExpression(), !235)
  %s.ptr66 = inttoptr i64 %idx64 to ptr, !dbg !234
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !234
  %is_variadic = load i64, ptr %field67, align 8, !dbg !234
  %cond68 = trunc i64 %is_variadic to i1, !dbg !234
  br i1 %cond68, label %then69, label %else70, !dbg !234

for.inc54:                                        ; preds = %merge71
  %i.cur109 = load i64, ptr %i51, align 8, !dbg !236
  %i.next110 = add i64 %i.cur109, 1, !dbg !236
  store i64 %i.next110, ptr %i51, align 8, !dbg !236
  br label %for.cond52, !dbg !236

for.end55:                                        ; preds = %for.cond52
  %wrappers111 = load ptr, ptr %wrappers, align 8, !dbg !233
  %v.i64112 = ptrtoint ptr %wrappers111 to i64, !dbg !233
  %gen113 = load ptr, ptr %gen, align 8, !dbg !233
  %v.i64114 = ptrtoint ptr %gen113 to i64, !dbg !233
  %s.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !233
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 3, !dbg !233
  %output117 = load i64, ptr %field116, align 8, !dbg !233
  %s.ptr118 = inttoptr i64 %output117 to ptr, !dbg !233
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 1, !dbg !233
  store i64 %v.i64112, ptr %field119, align 8, !dbg !233
  br label %merge44, !dbg !233

then69:                                           ; preds = %for.body53
  %s.ptr72 = inttoptr i64 %idx64 to ptr, !dbg !234
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 2, !dbg !234
  %params = load i64, ptr %field73, align 8, !dbg !234
  %call74 = call i64 @List.len(i64 %params), !dbg !234
  %eq = icmp eq i64 %call74, 0, !dbg !234
  %eq.i64 = zext i1 %eq to i64, !dbg !234
  %cond75 = trunc i64 %eq.i64 to i1, !dbg !234
  br i1 %cond75, label %then76, label %else77, !dbg !234

else70:                                           ; preds = %for.body53
  %wrappers103 = load ptr, ptr %wrappers, align 8, !dbg !236
  %concat104 = call ptr @__vela_string_concat(ptr %wrappers103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64)), !dbg !236
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !236
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64)), !dbg !236
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !236
  store i64 %concat.i64107, ptr %wrappers, align 8, !dbg !236
  br label %merge71, !dbg !236

merge71:                                          ; preds = %else70, %merge78
  %ifval108 = phi i64 [ %ifval102, %merge78 ], [ %concat.i64107, %else70 ], !dbg !236
  br label %for.inc54, !dbg !236

then76:                                           ; preds = %then69
  %gen79 = load ptr, ptr %gen, align 8, !dbg !234
  %v.i6480 = ptrtoint ptr %gen79 to i64, !dbg !234
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !234
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 3, !dbg !234
  %output83 = load i64, ptr %field82, align 8, !dbg !234
  %s.ptr84 = inttoptr i64 %output83 to ptr, !dbg !234
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 3, !dbg !234
  %warnings = load i64, ptr %field85, align 8, !dbg !234
  %field86 = call i64 @CFuncDecl.__field_get_name(i64 %idx64), !dbg !234
  %concat87 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64), i64 %field86), !dbg !234
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !234
  %call89 = call i64 @List.push(i64 %warnings, i64 %concat.i6488), !dbg !234
  br label %merge78, !dbg !234

else77:                                           ; preds = %then69
  %gen90 = load ptr, ptr %gen, align 8, !dbg !234
  %v.i6491 = ptrtoint ptr %gen90 to i64, !dbg !234
  %s.ptr92 = inttoptr i64 %v.i6491 to ptr, !dbg !234
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 3, !dbg !234
  %output94 = load i64, ptr %field93, align 8, !dbg !234
  %s.ptr95 = inttoptr i64 %output94 to ptr, !dbg !234
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 3, !dbg !234
  %warnings97 = load i64, ptr %field96, align 8, !dbg !234
  %field98 = call i64 @CFuncDecl.__field_get_name(i64 %idx64), !dbg !234
  %concat99 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64), i64 %field98), !dbg !234
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !234
  %call101 = call i64 @List.push(i64 %warnings97, i64 %concat.i64100), !dbg !234
  br label %merge78, !dbg !234

merge78:                                          ; preds = %else77, %then76
  %ifval102 = phi i64 [ %call89, %then76 ], [ %call101, %else77 ], !dbg !234
  br label %merge71, !dbg !234
}

define i1 @bind_generator_has_errors(ptr %0) !dbg !237 {
entry:
  %gen = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %gen, align 8, !dbg !233
  %gen1 = load ptr, ptr %gen, align 8, !dbg !238
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !238
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !238
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !238
  %errors = load i64, ptr %field, align 8, !dbg !238
  %call = call i64 @List.len(i64 %errors), !dbg !238
  %gt = icmp sgt i64 %call, 0, !dbg !238
  %gt.i64 = zext i1 %gt to i64, !dbg !238
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !238
  ret i1 %r.i1, !dbg !238
}

define i64 @bind_generator_error_count(ptr %0) !dbg !239 {
entry:
  %gen = alloca ptr, align 8, !dbg !238
  store ptr %0, ptr %gen, align 8, !dbg !238
  %gen1 = load ptr, ptr %gen, align 8, !dbg !240
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !240
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !240
  %errors = load i64, ptr %field, align 8, !dbg !240
  %call = call i64 @List.len(i64 %errors), !dbg !240
  ret i64 %call, !dbg !240
}

define i64 @bind_generator_warning_count(ptr %0) !dbg !241 {
entry:
  %gen = alloca ptr, align 8, !dbg !240
  store ptr %0, ptr %gen, align 8, !dbg !240
  %gen1 = load ptr, ptr %gen, align 8, !dbg !242
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !242
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !242
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !242
  %output = load i64, ptr %field, align 8, !dbg !242
  %s.ptr2 = inttoptr i64 %output to ptr, !dbg !242
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !242
  %warnings = load i64, ptr %field3, align 8, !dbg !242
  %call = call i64 @List.len(i64 %warnings), !dbg !242
  ret i64 %call, !dbg !242
}

define ptr @bind_generator_get_output(ptr %0) !dbg !243 {
entry:
  %gen = alloca ptr, align 8, !dbg !242
  store ptr %0, ptr %gen, align 8, !dbg !242
  %gen1 = load ptr, ptr %gen, align 8, !dbg !244
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !244
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !244
  %output = load i64, ptr %field, align 8, !dbg !244
  %ret.ptr = inttoptr i64 %output to ptr, !dbg !244
  ret ptr %ret.ptr, !dbg !244
}

define ptr @bind_generator_summary(ptr %0) !dbg !245 {
entry:
  %gen = alloca ptr, align 8, !dbg !244
  store ptr %0, ptr %gen, align 8, !dbg !244
  %gen1 = load ptr, ptr %gen, align 8, !dbg !252
  %v.i64 = ptrtoint ptr %gen1 to i64, !dbg !252
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !252
  %func_decls = load i64, ptr %field, align 8, !dbg !252
  %call = call i64 @List.len(i64 %func_decls), !dbg !252
  %fc = alloca i64, align 8, !dbg !252
  store i64 %call, ptr %fc, align 8, !dbg !252
    #dbg_declare(ptr %fc, !247, !DIExpression(), !253)
  %gen2 = load ptr, ptr %gen, align 8, !dbg !254
  %v.i643 = ptrtoint ptr %gen2 to i64, !dbg !254
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !254
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !254
  %struct_decls = load i64, ptr %field5, align 8, !dbg !254
  %call6 = call i64 @List.len(i64 %struct_decls), !dbg !254
  %sc = alloca i64, align 8, !dbg !254
  store i64 %call6, ptr %sc, align 8, !dbg !254
    #dbg_declare(ptr %sc, !248, !DIExpression(), !255)
  %gen7 = load ptr, ptr %gen, align 8, !dbg !256
  %v.i648 = ptrtoint ptr %gen7 to i64, !dbg !256
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !256
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !256
  %errors = load i64, ptr %field10, align 8, !dbg !256
  %call11 = call i64 @List.len(i64 %errors), !dbg !256
  %ec = alloca i64, align 8, !dbg !256
  store i64 %call11, ptr %ec, align 8, !dbg !256
    #dbg_declare(ptr %ec, !249, !DIExpression(), !257)
  %gen12 = load ptr, ptr %gen, align 8, !dbg !258
  %v.i6413 = ptrtoint ptr %gen12 to i64, !dbg !258
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !258
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !258
  %output = load i64, ptr %field15, align 8, !dbg !258
  %s.ptr16 = inttoptr i64 %output to ptr, !dbg !258
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !258
  %warnings = load i64, ptr %field17, align 8, !dbg !258
  %call18 = call i64 @List.len(i64 %warnings), !dbg !258
  %wc = alloca i64, align 8, !dbg !258
  store i64 %call18, ptr %wc, align 8, !dbg !258
    #dbg_declare(ptr %wc, !250, !DIExpression(), !259)
  %gen19 = load ptr, ptr %gen, align 8, !dbg !260
  %v.i6420 = ptrtoint ptr %gen19 to i64, !dbg !260
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !260
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !260
  %config = load i64, ptr %field22, align 8, !dbg !260
  %s.ptr23 = inttoptr i64 %config to ptr, !dbg !260
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !260
  %lib_name = load i64, ptr %field24, align 8, !dbg !260
  %lib = alloca i64, align 8, !dbg !260
  store i64 %lib_name, ptr %lib, align 8, !dbg !260
    #dbg_declare(ptr %lib, !251, !DIExpression(), !261)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64), i64 %lib_name), !dbg !262
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !262
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64)), !dbg !262
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !262
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !262
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !262
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 %istr.i64), !dbg !262
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !262
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64)), !dbg !262
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !262
  %istr31 = call ptr @__vela_i64_to_string(i64 %call6), !dbg !262
  %istr.i6432 = ptrtoint ptr %istr31 to i64, !dbg !262
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %istr.i6432), !dbg !262
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !262
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64)), !dbg !262
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !262
  %istr37 = call ptr @__vela_i64_to_string(i64 %call11), !dbg !262
  %istr.i6438 = ptrtoint ptr %istr37 to i64, !dbg !262
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 %istr.i6438), !dbg !262
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !262
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64)), !dbg !262
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !262
  %istr43 = call ptr @__vela_i64_to_string(i64 %call18), !dbg !262
  %istr.i6444 = ptrtoint ptr %istr43 to i64, !dbg !262
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %istr.i6444), !dbg !262
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !262
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64)), !dbg !262
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !262
  %ret.ptr = inttoptr i64 %concat.i6448 to ptr, !dbg !262
  ret ptr %ret.ptr, !dbg !262
}

declare ptr @__vela_i64_to_string(i64)

define internal i1 @c_type_is_pointer_type(i64 %0) !dbg !263 {
entry:
  %ct = alloca i64, align 8, !dbg !262
  store i64 %0, ptr %ct, align 8, !dbg !262
  %ct1 = load i64, ptr %ct, align 8, !dbg !262
  %match.res = alloca i64, align 8, !dbg !262
  store i64 0, ptr %match.res, align 8, !dbg !262
  %tag = and i64 %ct1, 255, !dbg !262
  %match.cmp = icmp eq i64 %tag, 23, !dbg !262
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !262

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !264
  %r.i1 = trunc i64 %match.val to i1, !dbg !264
  ret i1 %r.i1, !dbg !264

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !265

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 24, !dbg !265
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !265

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !266

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 25, !dbg !266
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !266

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !267

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 26, !dbg !267
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !267

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !268

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 27, !dbg !268
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !268

match.arm11:                                      ; preds = %match.next10
  ret i1 true, !dbg !269

match.next13:                                     ; preds = %match.next10
  br label %match.arm14, !dbg !269

match.arm14:                                      ; preds = %match.next13
  ret i1 false, !dbg !264
}

define internal i1 @c_type_is_const_type(i64 %0) !dbg !270 {
entry:
  %ct = alloca i64, align 8, !dbg !264
  store i64 %0, ptr %ct, align 8, !dbg !264
  %ct1 = load i64, ptr %ct, align 8, !dbg !264
  %match.res = alloca i64, align 8, !dbg !264
  store i64 0, ptr %match.res, align 8, !dbg !264
  %tag = and i64 %ct1, 255, !dbg !264
  %match.cmp = icmp eq i64 %tag, 23, !dbg !264
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !264

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !271
  %r.i1 = trunc i64 %match.val to i1, !dbg !271
  ret i1 %r.i1, !dbg !271

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !272

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 26, !dbg !272
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !272

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !273

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !273

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !271
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/bind/c_bind.vl", directory: ".")
!2 = distinct !DISubprogram(name: "binding_config_new", linkageName: "binding_config_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 84, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "bind_generator_new", linkageName: "bind_generator_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 93, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "c_type_to_vela", linkageName: "c_type_to_vela", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 138, column: 33, scope: !8)
!10 = !DILocation(line: 111, column: 28, scope: !8)
!11 = !DILocation(line: 112, column: 27, scope: !8)
!12 = !DILocation(line: 113, column: 28, scope: !8)
!13 = !DILocation(line: 114, column: 28, scope: !8)
!14 = !DILocation(line: 115, column: 29, scope: !8)
!15 = !DILocation(line: 116, column: 32, scope: !8)
!16 = !DILocation(line: 117, column: 33, scope: !8)
!17 = !DILocation(line: 118, column: 29, scope: !8)
!18 = !DILocation(line: 119, column: 30, scope: !8)
!19 = !DILocation(line: 120, column: 28, scope: !8)
!20 = !DILocation(line: 121, column: 29, scope: !8)
!21 = !DILocation(line: 122, column: 29, scope: !8)
!22 = !DILocation(line: 123, column: 30, scope: !8)
!23 = !DILocation(line: 124, column: 28, scope: !8)
!24 = !DILocation(line: 125, column: 29, scope: !8)
!25 = !DILocation(line: 126, column: 28, scope: !8)
!26 = !DILocation(line: 127, column: 29, scope: !8)
!27 = !DILocation(line: 128, column: 29, scope: !8)
!28 = !DILocation(line: 129, column: 29, scope: !8)
!29 = !DILocation(line: 130, column: 29, scope: !8)
!30 = !DILocation(line: 131, column: 30, scope: !8)
!31 = !DILocation(line: 132, column: 30, scope: !8)
!32 = !DILocation(line: 133, column: 30, scope: !8)
!33 = !DILocation(line: 134, column: 36, scope: !8)
!34 = !DILocation(line: 135, column: 31, scope: !8)
!35 = !DILocation(line: 136, column: 31, scope: !8)
!36 = !DILocation(line: 137, column: 36, scope: !8)
!37 = distinct !DISubprogram(name: "c_type_name", linkageName: "c_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 171, column: 33, scope: !37)
!39 = !DILocation(line: 144, column: 28, scope: !37)
!40 = !DILocation(line: 145, column: 27, scope: !37)
!41 = !DILocation(line: 146, column: 28, scope: !37)
!42 = !DILocation(line: 147, column: 28, scope: !37)
!43 = !DILocation(line: 148, column: 29, scope: !37)
!44 = !DILocation(line: 149, column: 32, scope: !37)
!45 = !DILocation(line: 150, column: 33, scope: !37)
!46 = !DILocation(line: 151, column: 29, scope: !37)
!47 = !DILocation(line: 152, column: 30, scope: !37)
!48 = !DILocation(line: 153, column: 28, scope: !37)
!49 = !DILocation(line: 154, column: 29, scope: !37)
!50 = !DILocation(line: 155, column: 29, scope: !37)
!51 = !DILocation(line: 156, column: 30, scope: !37)
!52 = !DILocation(line: 157, column: 28, scope: !37)
!53 = !DILocation(line: 158, column: 29, scope: !37)
!54 = !DILocation(line: 159, column: 28, scope: !37)
!55 = !DILocation(line: 160, column: 29, scope: !37)
!56 = !DILocation(line: 161, column: 29, scope: !37)
!57 = !DILocation(line: 162, column: 29, scope: !37)
!58 = !DILocation(line: 163, column: 29, scope: !37)
!59 = !DILocation(line: 164, column: 30, scope: !37)
!60 = !DILocation(line: 165, column: 30, scope: !37)
!61 = !DILocation(line: 166, column: 30, scope: !37)
!62 = !DILocation(line: 167, column: 36, scope: !37)
!63 = !DILocation(line: 168, column: 31, scope: !37)
!64 = !DILocation(line: 169, column: 31, scope: !37)
!65 = !DILocation(line: 170, column: 36, scope: !37)
!66 = distinct !DISubprogram(name: "parse_c_type", linkageName: "parse_c_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 177, column: 29, scope: !66)
!68 = !DILocation(line: 178, column: 28, scope: !66)
!69 = !DILocation(line: 179, column: 37, scope: !66)
!70 = !DILocation(line: 180, column: 34, scope: !66)
!71 = !DILocation(line: 181, column: 43, scope: !66)
!72 = !DILocation(line: 182, column: 29, scope: !66)
!73 = !DILocation(line: 183, column: 38, scope: !66)
!74 = !DILocation(line: 184, column: 30, scope: !66)
!75 = !DILocation(line: 185, column: 31, scope: !66)
!76 = !DILocation(line: 186, column: 29, scope: !66)
!77 = !DILocation(line: 187, column: 38, scope: !66)
!78 = !DILocation(line: 188, column: 30, scope: !66)
!79 = !DILocation(line: 189, column: 39, scope: !66)
!80 = !DILocation(line: 190, column: 29, scope: !66)
!81 = !DILocation(line: 191, column: 30, scope: !66)
!82 = !DILocation(line: 192, column: 31, scope: !66)
!83 = !DILocation(line: 193, column: 31, scope: !66)
!84 = !DILocation(line: 194, column: 32, scope: !66)
!85 = !DILocation(line: 195, column: 32, scope: !66)
!86 = !DILocation(line: 196, column: 32, scope: !66)
!87 = !DILocation(line: 197, column: 32, scope: !66)
!88 = !DILocation(line: 198, column: 33, scope: !66)
!89 = !DILocation(line: 199, column: 33, scope: !66)
!90 = !DILocation(line: 200, column: 33, scope: !66)
!91 = !DILocation(line: 201, column: 36, scope: !66)
!92 = !DILocation(line: 202, column: 37, scope: !66)
!93 = !DILocation(line: 203, column: 30, scope: !66)
!94 = !DILocation(line: 204, column: 31, scope: !66)
!95 = !DILocation(line: 205, column: 30, scope: !66)
!96 = !DILocation(line: 206, column: 31, scope: !66)
!97 = !DILocation(line: 207, column: 36, scope: !66)
!98 = !DILocation(line: 208, column: 37, scope: !66)
!99 = !DILocation(line: 211, column: 5, scope: !66)
!100 = distinct !DISubprogram(name: "bind_generator_add_func", linkageName: "bind_generator_add_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = distinct !DISubprogram(name: "bind_generator_add_struct", linkageName: "bind_generator_add_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = distinct !DISubprogram(name: "generate_foreign_block", linkageName: "generate_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !106, !107, !108, !109, !110, !111, !112, !113}
!104 = !DILocalVariable(name: "lb", scope: !102, file: !1, line: 225, type: !105)
!105 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!106 = !DILocalVariable(name: "rb", scope: !102, file: !1, line: 226, type: !105)
!107 = !DILocalVariable(name: "lib", scope: !102, file: !1, line: 227, type: !105)
!108 = !DILocalVariable(name: "out", scope: !102, file: !1, line: 228, type: !105)
!109 = !DILocalVariable(name: "decl", scope: !102, file: !1, line: 230, type: !105)
!110 = !DILocalVariable(name: "sig", scope: !102, file: !1, line: 234, type: !105)
!111 = !DILocalVariable(name: "p", scope: !102, file: !1, line: 236, type: !105)
!112 = !DILocalVariable(name: "vt", scope: !102, file: !1, line: 238, type: !105)
!113 = !DILocalVariable(name: "ret", scope: !102, file: !1, line: 244, type: !105)
!114 = !DILocation(line: 225, column: 5, scope: !102)
!115 = !DILocation(line: 225, scope: !102)
!116 = !DILocation(line: 226, column: 5, scope: !102)
!117 = !DILocation(line: 226, scope: !102)
!118 = !DILocation(line: 227, column: 5, scope: !102)
!119 = !DILocation(line: 227, scope: !102)
!120 = !DILocation(line: 228, column: 5, scope: !102)
!121 = !DILocation(line: 228, scope: !102)
!122 = !DILocation(line: 229, column: 5, scope: !102)
!123 = !DILocation(line: 230, column: 9, scope: !102)
!124 = !DILocation(line: 230, scope: !102)
!125 = !DILocation(line: 247, column: 13, scope: !102)
!126 = !DILocation(line: 249, column: 9, scope: !102)
!127 = !DILocation(line: 250, column: 5, scope: !102)
!128 = !DILocation(line: 232, column: 41, scope: !102)
!129 = !DILocation(line: 234, column: 9, scope: !102)
!130 = !DILocation(line: 234, scope: !102)
!131 = !DILocation(line: 235, column: 9, scope: !102)
!132 = !DILocation(line: 236, column: 13, scope: !102)
!133 = !DILocation(line: 236, scope: !102)
!134 = !DILocation(line: 239, column: 17, scope: !102)
!135 = !DILocation(line: 237, column: 28, scope: !102)
!136 = !DILocation(line: 238, column: 13, scope: !102)
!137 = !DILocation(line: 238, scope: !102)
!138 = !DILocation(line: 242, column: 44, scope: !102)
!139 = !DILocation(line: 244, column: 9, scope: !102)
!140 = !DILocation(line: 244, scope: !102)
!141 = !DILocation(line: 245, column: 32, scope: !102)
!142 = !DILocation(line: 246, column: 20, scope: !102)
!143 = distinct !DISubprogram(name: "generate_safe_wrapper", linkageName: "generate_safe_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147, !148, !149, !150, !151, !152, !153, !154}
!145 = !DILocalVariable(name: "lb", scope: !143, file: !1, line: 254, type: !105)
!146 = !DILocalVariable(name: "rb", scope: !143, file: !1, line: 255, type: !105)
!147 = !DILocalVariable(name: "wrapper", scope: !143, file: !1, line: 256, type: !105)
!148 = !DILocalVariable(name: "trust_line", scope: !143, file: !1, line: 257, type: !105)
!149 = !DILocalVariable(name: "sig", scope: !143, file: !1, line: 259, type: !105)
!150 = !DILocalVariable(name: "p", scope: !143, file: !1, line: 261, type: !105)
!151 = !DILocalVariable(name: "vt", scope: !143, file: !1, line: 263, type: !105)
!152 = !DILocalVariable(name: "ret", scope: !143, file: !1, line: 266, type: !105)
!153 = !DILocalVariable(name: "call", scope: !143, file: !1, line: 271, type: !105)
!154 = !DILocalVariable(name: "p", scope: !143, file: !1, line: 275, type: !105)
!155 = !DILocation(line: 254, column: 5, scope: !143)
!156 = !DILocation(line: 254, scope: !143)
!157 = !DILocation(line: 255, column: 5, scope: !143)
!158 = !DILocation(line: 255, scope: !143)
!159 = !DILocation(line: 256, column: 5, scope: !143)
!160 = !DILocation(line: 256, scope: !143)
!161 = !DILocation(line: 257, column: 5, scope: !143)
!162 = !DILocation(line: 257, scope: !143)
!163 = !DILocation(line: 258, column: 13, scope: !143)
!164 = !DILocation(line: 259, column: 5, scope: !143)
!165 = !DILocation(line: 259, scope: !143)
!166 = !DILocation(line: 260, column: 5, scope: !143)
!167 = !DILocation(line: 261, column: 9, scope: !143)
!168 = !DILocation(line: 261, scope: !143)
!169 = !DILocation(line: 264, column: 13, scope: !143)
!170 = !DILocation(line: 266, column: 5, scope: !143)
!171 = !DILocation(line: 266, scope: !143)
!172 = !DILocation(line: 262, column: 24, scope: !143)
!173 = !DILocation(line: 263, column: 9, scope: !143)
!174 = !DILocation(line: 263, scope: !143)
!175 = !DILocation(line: 267, column: 28, scope: !143)
!176 = !DILocation(line: 268, column: 16, scope: !143)
!177 = !DILocation(line: 269, column: 13, scope: !143)
!178 = !DILocation(line: 270, column: 13, scope: !143)
!179 = !DILocation(line: 271, column: 5, scope: !143)
!180 = !DILocation(line: 271, scope: !143)
!181 = !DILocation(line: 272, column: 29, scope: !143)
!182 = !DILocation(line: 273, column: 10, scope: !143)
!183 = !DILocation(line: 274, column: 5, scope: !143)
!184 = !DILocation(line: 275, column: 9, scope: !143)
!185 = !DILocation(line: 275, scope: !143)
!186 = !DILocation(line: 277, column: 14, scope: !143)
!187 = !DILocation(line: 279, column: 10, scope: !143)
!188 = !DILocation(line: 280, column: 13, scope: !143)
!189 = !DILocation(line: 281, column: 13, scope: !143)
!190 = !DILocation(line: 276, column: 25, scope: !143)
!191 = !DILocation(line: 282, column: 32, scope: !143)
!192 = !DILocation(line: 283, column: 13, scope: !143)
!193 = !DILocation(line: 284, column: 5, scope: !143)
!194 = distinct !DISubprogram(name: "generate_type_alias", linkageName: "generate_type_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !195)
!195 = !{!196, !197, !198, !199, !200}
!196 = !DILocalVariable(name: "lb", scope: !194, file: !1, line: 288, type: !105)
!197 = !DILocalVariable(name: "rb", scope: !194, file: !1, line: 289, type: !105)
!198 = !DILocalVariable(name: "out", scope: !194, file: !1, line: 293, type: !105)
!199 = !DILocalVariable(name: "f", scope: !194, file: !1, line: 295, type: !105)
!200 = !DILocalVariable(name: "vt", scope: !194, file: !1, line: 296, type: !105)
!201 = !DILocation(line: 288, column: 5, scope: !194)
!202 = !DILocation(line: 288, scope: !194)
!203 = !DILocation(line: 289, column: 5, scope: !194)
!204 = !DILocation(line: 289, scope: !194)
!205 = !DILocation(line: 291, column: 9, scope: !194)
!206 = !DILocation(line: 293, column: 5, scope: !194)
!207 = !DILocation(line: 293, scope: !194)
!208 = !DILocation(line: 294, column: 5, scope: !194)
!209 = !DILocation(line: 295, column: 9, scope: !194)
!210 = !DILocation(line: 295, scope: !194)
!211 = !DILocation(line: 296, column: 9, scope: !194)
!212 = !DILocation(line: 296, scope: !194)
!213 = !DILocation(line: 297, column: 13, scope: !194)
!214 = !DILocation(line: 299, column: 9, scope: !194)
!215 = !DILocation(line: 300, column: 5, scope: !194)
!216 = distinct !DISubprogram(name: "bind_generator_generate", linkageName: "bind_generator_generate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219, !220, !221}
!218 = !DILocalVariable(name: "aliases", scope: !216, file: !1, line: 305, type: !105)
!219 = !DILocalVariable(name: "decl", scope: !216, file: !1, line: 307, type: !105)
!220 = !DILocalVariable(name: "wrappers", scope: !216, file: !1, line: 315, type: !105)
!221 = !DILocalVariable(name: "decl", scope: !216, file: !1, line: 317, type: !105)
!222 = !DILocation(line: 305, column: 5, scope: !216)
!223 = !DILocation(line: 305, scope: !216)
!224 = !DILocation(line: 306, column: 5, scope: !216)
!225 = !DILocation(line: 307, column: 9, scope: !216)
!226 = !DILocation(line: 307, scope: !216)
!227 = !DILocation(line: 308, column: 17, scope: !216)
!228 = !DILocation(line: 310, column: 29, scope: !216)
!229 = !DILocation(line: 312, column: 34, scope: !216)
!230 = !DILocation(line: 315, column: 9, scope: !216)
!231 = !DILocation(line: 315, scope: !216)
!232 = !DILocation(line: 316, column: 9, scope: !216)
!233 = !DILocation(line: 328, column: 34, scope: !216)
!234 = !DILocation(line: 317, column: 13, scope: !216)
!235 = !DILocation(line: 317, scope: !216)
!236 = !DILocation(line: 325, column: 26, scope: !216)
!237 = distinct !DISubprogram(name: "bind_generator_has_errors", linkageName: "bind_generator_has_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!238 = !DILocation(line: 334, column: 5, scope: !237)
!239 = distinct !DISubprogram(name: "bind_generator_error_count", linkageName: "bind_generator_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 337, column: 5, scope: !239)
!241 = distinct !DISubprogram(name: "bind_generator_warning_count", linkageName: "bind_generator_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!242 = !DILocation(line: 340, column: 5, scope: !241)
!243 = distinct !DISubprogram(name: "bind_generator_get_output", linkageName: "bind_generator_get_output", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!244 = !DILocation(line: 343, column: 5, scope: !243)
!245 = distinct !DISubprogram(name: "bind_generator_summary", linkageName: "bind_generator_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !246)
!246 = !{!247, !248, !249, !250, !251}
!247 = !DILocalVariable(name: "fc", scope: !245, file: !1, line: 346, type: !105)
!248 = !DILocalVariable(name: "sc", scope: !245, file: !1, line: 347, type: !105)
!249 = !DILocalVariable(name: "ec", scope: !245, file: !1, line: 348, type: !105)
!250 = !DILocalVariable(name: "wc", scope: !245, file: !1, line: 349, type: !105)
!251 = !DILocalVariable(name: "lib", scope: !245, file: !1, line: 350, type: !105)
!252 = !DILocation(line: 346, column: 5, scope: !245)
!253 = !DILocation(line: 346, scope: !245)
!254 = !DILocation(line: 347, column: 5, scope: !245)
!255 = !DILocation(line: 347, scope: !245)
!256 = !DILocation(line: 348, column: 5, scope: !245)
!257 = !DILocation(line: 348, scope: !245)
!258 = !DILocation(line: 349, column: 5, scope: !245)
!259 = !DILocation(line: 349, scope: !245)
!260 = !DILocation(line: 350, column: 5, scope: !245)
!261 = !DILocation(line: 350, scope: !245)
!262 = !DILocation(line: 351, column: 5, scope: !245)
!263 = distinct !DISubprogram(name: "c_type_is_pointer_type", linkageName: "c_type_is_pointer_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!264 = !DILocation(line: 362, column: 16, scope: !263)
!265 = !DILocation(line: 357, column: 36, scope: !263)
!266 = !DILocation(line: 358, column: 31, scope: !263)
!267 = !DILocation(line: 359, column: 31, scope: !263)
!268 = !DILocation(line: 360, column: 36, scope: !263)
!269 = !DILocation(line: 361, column: 33, scope: !263)
!270 = distinct !DISubprogram(name: "c_type_is_const_type", linkageName: "c_type_is_const_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!271 = !DILocation(line: 369, column: 16, scope: !270)
!272 = !DILocation(line: 367, column: 36, scope: !270)
!273 = !DILocation(line: 368, column: 36, scope: !270)
