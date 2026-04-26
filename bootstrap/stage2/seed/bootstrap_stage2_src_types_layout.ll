; ModuleID = 'bootstrap/stage2/src/types/layout.vl'
source_filename = "bootstrap/stage2/src/types/layout.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"big\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"native\00" }>
@.vstr.3 = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c"conflicting endianness: both #big and #little specified\00" }>
@.vstr.4 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"alignment value must be positive\00" }>
@.vstr.5 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"alignment value is not a power of two\00" }>
@.vstr.6 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"size assertion must be positive\00" }>
@.vstr.7 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"size assertion does not match computed size\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"packed\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"FAIL: \00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"FAIL: \00" }>
@.vstr.12 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c": expected \00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c", got \00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"pot: 1\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"pot: 2\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"pot: 4\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"pot: 8\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pot: 16\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pot: 256\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"pot: 1024\00" }>
@.vstr.21 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"pot: 4096\00" }>
@.vstr.22 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"pot: 1048576\00" }>
@.vstr.23 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"pot: 3 false\00" }>
@.vstr.24 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"pot: 5 false\00" }>
@.vstr.25 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"pot: 6 false\00" }>
@.vstr.26 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"pot: 0 false\00" }>
@.vstr.27 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"pot: -1 false\00" }>
@.vstr.28 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"nalign: 1->1\00" }>
@.vstr.29 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"nalign: 2->2\00" }>
@.vstr.30 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"nalign: 4->4\00" }>
@.vstr.31 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"nalign: 8->8\00" }>
@.vstr.32 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"nalign: 3->4\00" }>
@.vstr.33 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"nalign: 0->1\00" }>
@.vstr.34 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"alignup: 0@4\00" }>
@.vstr.35 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"alignup: 1@4\00" }>
@.vstr.36 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"alignup: 3@4\00" }>
@.vstr.37 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"alignup: 4@4\00" }>
@.vstr.38 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"alignup: 5@4\00" }>
@.vstr.39 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"alignup: 7@8\00" }>
@.vstr.40 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"alignup: 9@8\00" }>
@.vstr.41 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"alignup: align=1\00" }>
@.vstr.42 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pad: 0@4\00" }>
@.vstr.43 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pad: 1@4\00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pad: 2@4\00" }>
@.vstr.45 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pad: 3@4\00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pad: 4@4\00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pad: 5@8\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"pad: align=1\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"c\00" }>
@.vstr.54 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.55 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"packed: total=7\00" }>
@.vstr.56 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"packed: align=1\00" }>
@.vstr.57 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"packed: a@0\00" }>
@.vstr.58 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"packed: b@1\00" }>
@.vstr.59 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"packed: c@5\00" }>
@.vstr.60 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"packed: a pad=0\00" }>
@.vstr.61 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"packed: b pad=0\00" }>
@.vstr.62 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"packed: c pad=0\00" }>
@.vstr.63 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"packed: no padding\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"y\00" }>
@.vstr.67 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"z\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.70 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"natural: total=12\00" }>
@.vstr.71 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"natural: align=4\00" }>
@.vstr.72 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"natural: x@0\00" }>
@.vstr.73 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"natural: x pad=0\00" }>
@.vstr.74 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"natural: y@4\00" }>
@.vstr.75 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"natural: y pad=3\00" }>
@.vstr.76 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"natural: z@8\00" }>
@.vstr.77 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"natural: has padding\00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.79 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.80 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.82 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ca8: a@0\00" }>
@.vstr.83 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ca8: b@2\00" }>
@.vstr.84 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"ca8: align=8\00" }>
@.vstr.85 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"ca8: total=8\00" }>
@.vstr.86 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.87 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.88 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.89 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.90 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"c\00" }>
@.vstr.91 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.92 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pa4: a@0\00" }>
@.vstr.93 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pa4: b@1\00" }>
@.vstr.94 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pa4: c@3\00" }>
@.vstr.95 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"pa4: total=4\00" }>
@.vstr.96 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"pa4: align=4\00" }>
@.vstr.97 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"sizeasrt: match\00" }>
@.vstr.98 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"sizeasrt: mismatch\00" }>
@.vstr.99 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"sizeasrt: none ok\00" }>
@.vstr.100 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"swap: LL\00" }>
@.vstr.101 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"swap: BB\00" }>
@.vstr.102 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"swap: LB\00" }>
@.vstr.103 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"swap: BL\00" }>
@.vstr.104 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"swap: NB\00" }>
@.vstr.105 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"swap: LN\00" }>
@.vstr.106 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"swap: NN\00" }>
@.vstr.107 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"valid: big+little\00" }>
@.vstr.108 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"valid: non-pot\00" }>
@.vstr.109 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"valid: size-mismatch\00" }>
@.vstr.110 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"valid: packed+align8\00" }>
@.vstr.111 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"valid: clean\00" }>
@.vstr.112 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"first\00" }>
@.vstr.113 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.114 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"second\00" }>
@.vstr.115 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.116 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"first\00" }>
@.vstr.117 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"foff: first@0\00" }>
@.vstr.118 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"second\00" }>
@.vstr.119 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"foff: second@8\00" }>
@.vstr.120 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"missing\00" }>
@.vstr.121 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"foff: missing=-1\00" }>
@.vstr.122 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.123 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.124 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.125 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.126 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"swapcol: 1 entry\00" }>
@.vstr.127 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.128 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"swapcol: field b\00" }>
@.vstr.129 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"swapcol: b=4bytes\00" }>

define i64 @LayoutEndian.EndianLittle() {
entry:
  ret i64 0
}

define i64 @LayoutEndian.EndianBig() {
entry:
  ret i64 1
}

define i64 @LayoutEndian.EndianNative() {
entry:
  ret i64 2
}

define i64 @PackingMode.PackDefault() {
entry:
  ret i64 0
}

define i64 @PackingMode.PackPacked() {
entry:
  ret i64 1
}

define i64 @FieldLayout.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FieldLayout.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @FieldLayout.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_bit_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %bit_width = load i64, ptr %f.ptr, align 8
  ret i64 %bit_width
}

define i64 @FieldLayout.__field_set_bit_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_byte_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %byte_offset = load i64, ptr %f.ptr, align 8
  ret i64 %byte_offset
}

define i64 @FieldLayout.__field_set_byte_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_byte_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %byte_size = load i64, ptr %f.ptr, align 8
  ret i64 %byte_size
}

define i64 @FieldLayout.__field_set_byte_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_alignment(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %alignment = load i64, ptr %f.ptr, align 8
  ret i64 %alignment
}

define i64 @FieldLayout.__field_set_alignment(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_padding_before(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %padding_before = load i64, ptr %f.ptr, align 8
  ret i64 %padding_before
}

define i64 @FieldLayout.__field_set_padding_before(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_has_endian_override(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %has_endian_override = load i64, ptr %f.ptr, align 8
  ret i64 %has_endian_override
}

define i64 @FieldLayout.__field_set_has_endian_override(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_endian_override(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %endian_override = load i64, ptr %f.ptr, align 8
  ret i64 %endian_override
}

define i64 @FieldLayout.__field_set_endian_override(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @FieldLayout.new(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i1 %7, i64 %8) !dbg !2 {
entry:
  %name = alloca ptr, align 8
  store ptr %0, ptr %name, align 8
  %type_name = alloca ptr, align 8
  store ptr %1, ptr %type_name, align 8
  %bit_width = alloca i64, align 8
  store i64 %2, ptr %bit_width, align 8
  %byte_offset = alloca i64, align 8
  store i64 %3, ptr %byte_offset, align 8
  %byte_size = alloca i64, align 8
  store i64 %4, ptr %byte_size, align 8
  %alignment = alloca i64, align 8
  store i64 %5, ptr %alignment, align 8
  %padding_before = alloca i64, align 8
  store i64 %6, ptr %padding_before, align 8
  %has_endian_override = alloca i64, align 8
  %p.nat = zext i1 %7 to i64
  store i64 %p.nat, ptr %has_endian_override, align 8
  %endian_override = alloca i64, align 8
  store i64 %8, ptr %endian_override, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load ptr, ptr %name, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %v.i64, ptr %field, align 8, !dbg !5
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %v.i643, ptr %field4, align 8, !dbg !5
  %bit_width5 = load i64, ptr %bit_width, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %bit_width5, ptr %field6, align 8, !dbg !5
  %byte_offset7 = load i64, ptr %byte_offset, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %byte_offset7, ptr %field8, align 8, !dbg !5
  %byte_size9 = load i64, ptr %byte_size, align 8, !dbg !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %byte_size9, ptr %field10, align 8, !dbg !5
  %alignment11 = load i64, ptr %alignment, align 8, !dbg !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 %alignment11, ptr %field12, align 8, !dbg !5
  %padding_before13 = load i64, ptr %padding_before, align 8, !dbg !5
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 %padding_before13, ptr %field14, align 8, !dbg !5
  %has_endian_override15 = load i64, ptr %has_endian_override, align 8, !dbg !5
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 %has_endian_override15, ptr %field16, align 8, !dbg !5
  %endian_override17 = load i64, ptr %endian_override, align 8, !dbg !5
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 %endian_override17, ptr %field18, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @StructLayout.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !5
  %fields = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %fields, !dbg !5
}

define i64 @StructLayout.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_total_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !5
  %total_size = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %total_size, !dbg !5
}

define i64 @StructLayout.__field_set_total_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_alignment(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !5
  %alignment = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %alignment, !dbg !5
}

define i64 @StructLayout.__field_set_alignment(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_packing(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !5
  %packing = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %packing, !dbg !5
}

define i64 @StructLayout.__field_set_packing(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_endian(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !5
  %endian = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %endian, !dbg !5
}

define i64 @StructLayout.__field_set_endian(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_custom_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !5
  %custom_align = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %custom_align, !dbg !5
}

define i64 @StructLayout.__field_set_custom_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_has_size_assertion(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !5
  %has_size_assertion = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %has_size_assertion, !dbg !5
}

define i64 @StructLayout.__field_set_has_size_assertion(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_size_assertion(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !5
  %size_assertion = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %size_assertion, !dbg !5
}

define i64 @StructLayout.__field_set_size_assertion(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_repr_c(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !5
  %repr_c = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %repr_c, !dbg !5
}

define i64 @StructLayout.__field_set_repr_c(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define ptr @StructLayout.new(i64 %0, i64 %1, i1 %2) !dbg !6 {
entry:
  %packing = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %packing, align 8, !dbg !5
  %endian = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %endian, align 8, !dbg !5
  %repr_c = alloca i64, align 8, !dbg !5
  %p.nat = zext i1 %2 to i64, !dbg !5
  store i64 %p.nat, ptr %repr_c, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %call = call i64 @List.new(), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %call, ptr %field, align 8, !dbg !7
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 0, ptr %field1, align 8, !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 1, ptr %field2, align 8, !dbg !7
  %packing3 = load i64, ptr %packing, align 8, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 %packing3, ptr %field4, align 8, !dbg !7
  %endian5 = load i64, ptr %endian, align 8, !dbg !7
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 %endian5, ptr %field6, align 8, !dbg !7
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !7
  store i64 0, ptr %field7, align 8, !dbg !7
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !7
  store i64 0, ptr %field8, align 8, !dbg !7
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !7
  store i64 0, ptr %field9, align 8, !dbg !7
  %repr_c10 = load i64, ptr %repr_c, align 8, !dbg !7
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !7
  store i64 %repr_c10, ptr %field11, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

declare i64 @List.new()

define ptr @StructLayout.with_size_assert(i64 %0, i64 %1, i1 %2, i64 %3) !dbg !8 {
entry:
  %packing = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %packing, align 8, !dbg !7
  %endian = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %endian, align 8, !dbg !7
  %repr_c = alloca i64, align 8, !dbg !7
  %p.nat = zext i1 %2 to i64, !dbg !7
  store i64 %p.nat, ptr %repr_c, align 8, !dbg !7
  %assertion = alloca i64, align 8, !dbg !7
  store i64 %3, ptr %assertion, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %call = call i64 @List.new(), !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 %call, ptr %field, align 8, !dbg !9
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 0, ptr %field1, align 8, !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 1, ptr %field2, align 8, !dbg !9
  %packing3 = load i64, ptr %packing, align 8, !dbg !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 %packing3, ptr %field4, align 8, !dbg !9
  %endian5 = load i64, ptr %endian, align 8, !dbg !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !9
  store i64 %endian5, ptr %field6, align 8, !dbg !9
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !9
  store i64 0, ptr %field7, align 8, !dbg !9
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !9
  store i64 1, ptr %field8, align 8, !dbg !9
  %assertion9 = load i64, ptr %assertion, align 8, !dbg !9
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !9
  store i64 %assertion9, ptr %field10, align 8, !dbg !9
  %repr_c11 = load i64, ptr %repr_c, align 8, !dbg !9
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !9
  store i64 %repr_c11, ptr %field12, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define i64 @SwapEntry.__field_get_field_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !9
  %field_name = load i64, ptr %f.ptr, align 8, !dbg !9
  ret i64 %field_name, !dbg !9
}

define i64 @SwapEntry.__field_set_field_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !9
  store i64 %1, ptr %f.ptr, align 8, !dbg !9
  ret i64 0, !dbg !9
}

define i64 @SwapEntry.__field_get_byte_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !9
  %byte_offset = load i64, ptr %f.ptr, align 8, !dbg !9
  ret i64 %byte_offset, !dbg !9
}

define i64 @SwapEntry.__field_set_byte_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !9
  store i64 %1, ptr %f.ptr, align 8, !dbg !9
  ret i64 0, !dbg !9
}

define i64 @SwapEntry.__field_get_byte_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !9
  %byte_size = load i64, ptr %f.ptr, align 8, !dbg !9
  ret i64 %byte_size, !dbg !9
}

define i64 @SwapEntry.__field_set_byte_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !9
  store i64 %1, ptr %f.ptr, align 8, !dbg !9
  ret i64 0, !dbg !9
}

define i64 @SwapInfo.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !9
  %entries = load i64, ptr %f.ptr, align 8, !dbg !9
  ret i64 %entries, !dbg !9
}

define i64 @SwapInfo.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !9
  store i64 %1, ptr %f.ptr, align 8, !dbg !9
  ret i64 0, !dbg !9
}

define i64 @SwapInfo.__field_get_host_endian(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !9
  %host_endian = load i64, ptr %f.ptr, align 8, !dbg !9
  ret i64 %host_endian, !dbg !9
}

define i64 @SwapInfo.__field_set_host_endian(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !9
  store i64 %1, ptr %f.ptr, align 8, !dbg !9
  ret i64 0, !dbg !9
}

define ptr @SwapInfo.new(i64 %0) !dbg !10 {
entry:
  %host_endian = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %host_endian, align 8, !dbg !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %call = call i64 @List.new(), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %call, ptr %field, align 8, !dbg !11
  %host_endian1 = load i64, ptr %host_endian, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %host_endian1, ptr %field2, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_get_has_packed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !11
  %has_packed = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %has_packed, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_set_has_packed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_get_has_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !11
  %has_align = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %has_align, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_set_has_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_get_align_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !11
  %align_value = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %align_value, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_set_align_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_get_has_big_endian(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !11
  %has_big_endian = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %has_big_endian, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_set_has_big_endian(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_get_has_little_endian(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !11
  %has_little_endian = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %has_little_endian, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_set_has_little_endian(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_get_has_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !11
  %has_size = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %has_size, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_set_has_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_get_size_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !11
  %size_value = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %size_value, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_set_size_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_get_computed_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !11
  %computed_size = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %computed_size, !dbg !11
}

define i64 @LayoutAnnotationInput.__field_set_computed_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i1 @is_power_of_two(i64 %0) !dbg !12 {
entry:
  %n = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %n, align 8, !dbg !11
  %n1 = load i64, ptr %n, align 8, !dbg !11
  %le = icmp sle i64 %n1, 0, !dbg !11
  %le.i64 = zext i1 %le to i64, !dbg !11
  %cond = trunc i64 %le.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret i1 false, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !14
  %n3 = load i64, ptr %n, align 8, !dbg !14
  %sub = sub i64 %n3, 1, !dbg !14
  %and = and i64 %n2, %sub, !dbg !14
  %eq = icmp eq i64 %and, 0, !dbg !14
  %eq.i64 = zext i1 %eq to i64, !dbg !14
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !14
  ret i1 %r.i1, !dbg !14
}

define i64 @natural_align(i64 %0) !dbg !15 {
entry:
  %type_size = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %type_size, align 8, !dbg !14
  %type_size1 = load i64, ptr %type_size, align 8, !dbg !14
  %le = icmp sle i64 %type_size1, 0, !dbg !14
  %le.i64 = zext i1 %le to i64, !dbg !14
  %cond = trunc i64 %le.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i64 1, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %type_size2 = load i64, ptr %type_size, align 8, !dbg !16
  %eq = icmp eq i64 %type_size2, 1, !dbg !16
  %eq.i64 = zext i1 %eq to i64, !dbg !16
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !16
  br i1 %cond3, label %then4, label %else5, !dbg !16

then4:                                            ; preds = %merge
  ret i64 1, !dbg !17

else5:                                            ; preds = %merge
  br label %merge6, !dbg !17

merge6:                                           ; preds = %else5
  %type_size7 = load i64, ptr %type_size, align 8, !dbg !17
  %eq8 = icmp eq i64 %type_size7, 2, !dbg !17
  %eq.i649 = zext i1 %eq8 to i64, !dbg !17
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !17
  br i1 %cond10, label %then11, label %else12, !dbg !17

then11:                                           ; preds = %merge6
  ret i64 2, !dbg !18

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !18

merge13:                                          ; preds = %else12
  %type_size14 = load i64, ptr %type_size, align 8, !dbg !18
  %le15 = icmp sle i64 %type_size14, 4, !dbg !18
  %le.i6416 = zext i1 %le15 to i64, !dbg !18
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !18
  br i1 %cond17, label %then18, label %else19, !dbg !18

then18:                                           ; preds = %merge13
  ret i64 4, !dbg !19

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !19

merge20:                                          ; preds = %else19
  ret i64 8, !dbg !20
}

define i64 @align_up(i64 %0, i64 %1) !dbg !21 {
entry:
  %offset = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %offset, align 8, !dbg !20
  %align = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %align, align 8, !dbg !20
  %align1 = load i64, ptr %align, align 8, !dbg !20
  %le = icmp sle i64 %align1, 1, !dbg !20
  %le.i64 = zext i1 %le to i64, !dbg !20
  %cond = trunc i64 %le.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  %offset2 = load i64, ptr %offset, align 8, !dbg !25
  ret i64 %offset2, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %offset3 = load i64, ptr %offset, align 8, !dbg !26
  %align4 = load i64, ptr %align, align 8, !dbg !26
  %rem = srem i64 %offset3, %align4, !dbg !26
  %remainder = alloca i64, align 8, !dbg !26
  store i64 %rem, ptr %remainder, align 8, !dbg !26
    #dbg_declare(ptr %remainder, !23, !DIExpression(), !27)
  %eq = icmp eq i64 %rem, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond5, label %then6, label %else7, !dbg !26

then6:                                            ; preds = %merge
  %offset9 = load i64, ptr %offset, align 8, !dbg !28
  ret i64 %offset9, !dbg !28

else7:                                            ; preds = %merge
  br label %merge8, !dbg !28

merge8:                                           ; preds = %else7
  %offset10 = load i64, ptr %offset, align 8, !dbg !29
  %align11 = load i64, ptr %align, align 8, !dbg !29
  %sub = sub i64 %align11, %rem, !dbg !29
  %add = add i64 %offset10, %sub, !dbg !29
  ret i64 %add, !dbg !29
}

define i64 @compute_padding(i64 %0, i64 %1) !dbg !30 {
entry:
  %offset = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %offset, align 8, !dbg !29
  %align = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %align, align 8, !dbg !29
  %align1 = load i64, ptr %align, align 8, !dbg !29
  %le = icmp sle i64 %align1, 1, !dbg !29
  %le.i64 = zext i1 %le to i64, !dbg !29
  %cond = trunc i64 %le.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  ret i64 0, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %offset2 = load i64, ptr %offset, align 8, !dbg !34
  %align3 = load i64, ptr %align, align 8, !dbg !34
  %rem = srem i64 %offset2, %align3, !dbg !34
  %remainder = alloca i64, align 8, !dbg !34
  store i64 %rem, ptr %remainder, align 8, !dbg !34
    #dbg_declare(ptr %remainder, !32, !DIExpression(), !35)
  %eq = icmp eq i64 %rem, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond4, label %then5, label %else6, !dbg !34

then5:                                            ; preds = %merge
  ret i64 0, !dbg !36

else6:                                            ; preds = %merge
  br label %merge7, !dbg !36

merge7:                                           ; preds = %else6
  %align8 = load i64, ptr %align, align 8, !dbg !37
  %sub = sub i64 %align8, %rem, !dbg !37
  ret i64 %sub, !dbg !37
}

define i1 @endian_is_little(i64 %0) !dbg !38 {
entry:
  %e = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %e, align 8, !dbg !37
  %e1 = load i64, ptr %e, align 8, !dbg !37
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %e1, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 0, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !39
  %r.i1 = trunc i64 %match.val to i1, !dbg !39
  ret i1 %r.i1, !dbg !39

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !40

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !40

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !39
}

define i1 @endian_is_big(i64 %0) !dbg !41 {
entry:
  %e = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %e, align 8, !dbg !39
  %e1 = load i64, ptr %e, align 8, !dbg !39
  %match.res = alloca i64, align 8, !dbg !39
  store i64 0, ptr %match.res, align 8, !dbg !39
  %tag = and i64 %e1, 255, !dbg !39
  %match.cmp = icmp eq i64 %tag, 1, !dbg !39
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !39

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !42
  %r.i1 = trunc i64 %match.val to i1, !dbg !42
  ret i1 %r.i1, !dbg !42

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !43

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !43

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !42
}

define i1 @endian_is_native(i64 %0) !dbg !44 {
entry:
  %e = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %e, align 8, !dbg !42
  %e1 = load i64, ptr %e, align 8, !dbg !42
  %match.res = alloca i64, align 8, !dbg !42
  store i64 0, ptr %match.res, align 8, !dbg !42
  %tag = and i64 %e1, 255, !dbg !42
  %match.cmp = icmp eq i64 %tag, 2, !dbg !42
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !42

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  %r.i1 = trunc i64 %match.val to i1, !dbg !45
  ret i1 %r.i1, !dbg !45

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !46

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !46

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !45
}

define i1 @endian_eq(i64 %0, i64 %1) !dbg !47 {
entry:
  %a = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %a, align 8, !dbg !45
  %b = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %b, align 8, !dbg !45
  %a1 = load i64, ptr %a, align 8, !dbg !45
  %a.ptr = inttoptr i64 %a1 to ptr, !dbg !45
  %call = call i1 @endian_is_little(ptr %a.ptr), !dbg !45
  %p.nat = zext i1 %call to i64, !dbg !45
  %cond = trunc i64 %p.nat to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !48
  %a.ptr3 = inttoptr i64 %b2 to ptr, !dbg !48
  %call4 = call i1 @endian_is_little(ptr %a.ptr3), !dbg !48
  %p.nat5 = zext i1 %call4 to i64, !dbg !48
  %r.i1 = trunc i64 %p.nat5 to i1, !dbg !48
  ret i1 %r.i1, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %a6 = load i64, ptr %a, align 8, !dbg !48
  %a.ptr7 = inttoptr i64 %a6 to ptr, !dbg !48
  %call8 = call i1 @endian_is_big(ptr %a.ptr7), !dbg !48
  %p.nat9 = zext i1 %call8 to i64, !dbg !48
  %cond10 = trunc i64 %p.nat9 to i1, !dbg !48
  br i1 %cond10, label %then11, label %else12, !dbg !48

then11:                                           ; preds = %merge
  %b14 = load i64, ptr %b, align 8, !dbg !49
  %a.ptr15 = inttoptr i64 %b14 to ptr, !dbg !49
  %call16 = call i1 @endian_is_big(ptr %a.ptr15), !dbg !49
  %p.nat17 = zext i1 %call16 to i64, !dbg !49
  %r.i118 = trunc i64 %p.nat17 to i1, !dbg !49
  ret i1 %r.i118, !dbg !49

else12:                                           ; preds = %merge
  br label %merge13, !dbg !49

merge13:                                          ; preds = %else12
  %b19 = load i64, ptr %b, align 8, !dbg !50
  %a.ptr20 = inttoptr i64 %b19 to ptr, !dbg !50
  %call21 = call i1 @endian_is_native(ptr %a.ptr20), !dbg !50
  %p.nat22 = zext i1 %call21 to i64, !dbg !50
  %r.i123 = trunc i64 %p.nat22 to i1, !dbg !50
  ret i1 %r.i123, !dbg !50
}

define ptr @endian_name(i64 %0) !dbg !51 {
entry:
  %e = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %e, align 8, !dbg !50
  %e1 = load i64, ptr %e, align 8, !dbg !50
  %match.res = alloca i64, align 8, !dbg !50
  store i64 0, ptr %match.res, align 8, !dbg !50
  %tag = and i64 %e1, 255, !dbg !50
  %match.cmp = icmp eq i64 %tag, 0, !dbg !50
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !50

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !52
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !52
  ret ptr %ret.ptr, !dbg !52

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !53

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !53
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !53

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !54

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !54
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !54

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !52
}

define i1 @needs_swap(i64 %0, i64 %1) !dbg !55 {
entry:
  %host_endian = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %host_endian, align 8, !dbg !52
  %field_endian = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %field_endian, align 8, !dbg !52
  %field_endian1 = load i64, ptr %field_endian, align 8, !dbg !52
  %a.ptr = inttoptr i64 %field_endian1 to ptr, !dbg !52
  %call = call i1 @endian_is_native(ptr %a.ptr), !dbg !52
  %p.nat = zext i1 %call to i64, !dbg !52
  %cond = trunc i64 %p.nat to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i1 false, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %host_endian2 = load i64, ptr %host_endian, align 8, !dbg !56
  %a.ptr3 = inttoptr i64 %host_endian2 to ptr, !dbg !56
  %call4 = call i1 @endian_is_native(ptr %a.ptr3), !dbg !56
  %p.nat5 = zext i1 %call4 to i64, !dbg !56
  %cond6 = trunc i64 %p.nat5 to i1, !dbg !56
  br i1 %cond6, label %then7, label %else8, !dbg !56

then7:                                            ; preds = %merge
  ret i1 false, !dbg !57

else8:                                            ; preds = %merge
  br label %merge9, !dbg !57

merge9:                                           ; preds = %else8
  %host_endian10 = load i64, ptr %host_endian, align 8, !dbg !58
  %field_endian11 = load i64, ptr %field_endian, align 8, !dbg !58
  %a.ptr12 = inttoptr i64 %host_endian10 to ptr, !dbg !58
  %a.ptr13 = inttoptr i64 %field_endian11 to ptr, !dbg !58
  %call14 = call i1 @endian_eq(ptr %a.ptr12, ptr %a.ptr13), !dbg !58
  %p.nat15 = zext i1 %call14 to i64, !dbg !58
  %not.cmp = icmp eq i64 %p.nat15, 0, !dbg !58
  %not = zext i1 %not.cmp to i64, !dbg !58
  %r.i1 = trunc i64 %not to i1, !dbg !58
  ret i1 %r.i1, !dbg !58
}

define ptr @compute_layout(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4, i64 %5, i64 %6, i64 %7, i1 %8) !dbg !59 {
entry:
  %names = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %names, align 8, !dbg !58
  %type_names = alloca ptr, align 8, !dbg !58
  store ptr %1, ptr %type_names, align 8, !dbg !58
  %sizes = alloca ptr, align 8, !dbg !58
  store ptr %2, ptr %sizes, align 8, !dbg !58
  %aligns = alloca ptr, align 8, !dbg !58
  store ptr %3, ptr %aligns, align 8, !dbg !58
  %bit_widths = alloca ptr, align 8, !dbg !58
  store ptr %4, ptr %bit_widths, align 8, !dbg !58
  %packing = alloca i64, align 8, !dbg !58
  store i64 %5, ptr %packing, align 8, !dbg !58
  %endian = alloca i64, align 8, !dbg !58
  store i64 %6, ptr %endian, align 8, !dbg !58
  %custom_align = alloca i64, align 8, !dbg !58
  store i64 %7, ptr %custom_align, align 8, !dbg !58
  %repr_c = alloca i64, align 8, !dbg !58
  %p.nat = zext i1 %8 to i64, !dbg !58
  store i64 %p.nat, ptr %repr_c, align 8, !dbg !58
  %layout = alloca ptr, align 8, !dbg !70
  %packing1 = load i64, ptr %packing, align 8, !dbg !70
  %endian2 = load i64, ptr %endian, align 8, !dbg !70
  %repr_c3 = load i64, ptr %repr_c, align 8, !dbg !70
  %a.ptr = inttoptr i64 %packing1 to ptr, !dbg !70
  %a.ptr4 = inttoptr i64 %endian2 to ptr, !dbg !70
  %a.i1 = trunc i64 %repr_c3 to i1, !dbg !70
  %call = call ptr @StructLayout.new(ptr %a.ptr, ptr %a.ptr4, i1 %a.i1), !dbg !70
  %r.nat = ptrtoint ptr %call to i64, !dbg !70
  store i64 %r.nat, ptr %layout, align 8, !dbg !70
    #dbg_declare(ptr %layout, !61, !DIExpression(), !71)
  %custom_align5 = load i64, ptr %custom_align, align 8, !dbg !72
  %layout6 = load ptr, ptr %layout, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %layout6 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !72
  store i64 %custom_align5, ptr %field, align 8, !dbg !72
  %offset = alloca i64, align 8, !dbg !73
  store i64 0, ptr %offset, align 8, !dbg !73
    #dbg_declare(ptr %offset, !62, !DIExpression(), !74)
  %max_align = alloca i64, align 8, !dbg !75
  store i64 1, ptr %max_align, align 8, !dbg !75
    #dbg_declare(ptr %max_align, !63, !DIExpression(), !76)
  %names7 = load i64, ptr %names, align 8, !dbg !77
  %call8 = call i64 @List.len(i64 %names7), !dbg !77
  %i = alloca i64, align 8, !dbg !77
  store i64 0, ptr %i, align 8, !dbg !77
  br label %for.cond, !dbg !77

for.cond:                                         ; preds = %for.inc, %entry
  %i9 = load i64, ptr %i, align 8, !dbg !77
  %cmp = icmp slt i64 %i9, %call8, !dbg !77
  br i1 %cmp, label %for.body, label %for.end, !dbg !77

for.body:                                         ; preds = %for.cond
  %sizes10 = load i64, ptr %sizes, align 8, !dbg !78
  %i11 = load i64, ptr %i, align 8, !dbg !78
  %idx = call i64 @List.__index(i64 %sizes10, i64 %i11), !dbg !78
  %fsz = alloca i64, align 8, !dbg !78
  store i64 %idx, ptr %fsz, align 8, !dbg !78
    #dbg_declare(ptr %fsz, !64, !DIExpression(), !79)
  %fa = alloca i64, align 8, !dbg !80
  store i64 0, ptr %fa, align 8, !dbg !80
    #dbg_declare(ptr %fa, !65, !DIExpression(), !81)
  %pad = alloca i64, align 8, !dbg !82
  store i64 0, ptr %pad, align 8, !dbg !82
    #dbg_declare(ptr %pad, !66, !DIExpression(), !83)
  %packing12 = load i64, ptr %packing, align 8, !dbg !82
  %match.res = alloca i64, align 8, !dbg !82
  store i64 0, ptr %match.res, align 8, !dbg !82
  %tag = and i64 %packing12, 255, !dbg !82
  %match.cmp = icmp eq i64 %tag, 1, !dbg !82
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !82

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !84
  %i.next = add i64 %i.cur, 1, !dbg !84
  store i64 %i.next, ptr %i, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.end:                                          ; preds = %for.cond
  %custom_align48 = load i64, ptr %custom_align, align 8, !dbg !84
  %max_align49 = load i64, ptr %max_align, align 8, !dbg !84
  %gt50 = icmp sgt i64 %custom_align48, %max_align49, !dbg !84
  %gt.i6451 = zext i1 %gt50 to i64, !dbg !84
  %cond52 = trunc i64 %gt.i6451 to i1, !dbg !84
  br i1 %cond52, label %then53, label %else54, !dbg !84

match.end:                                        ; preds = %match.arm13, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !85
  %offset21 = load i64, ptr %offset, align 8, !dbg !86
  %pad22 = load i64, ptr %pad, align 8, !dbg !86
  %add = add i64 %offset21, %pad22, !dbg !86
  %aoff = alloca i64, align 8, !dbg !86
  store i64 %add, ptr %aoff, align 8, !dbg !86
    #dbg_declare(ptr %aoff, !67, !DIExpression(), !87)
  %names23 = load i64, ptr %names, align 8, !dbg !88
  %i24 = load i64, ptr %i, align 8, !dbg !88
  %idx25 = call i64 @List.__index(i64 %names23, i64 %i24), !dbg !88
  %type_names26 = load i64, ptr %type_names, align 8, !dbg !88
  %i27 = load i64, ptr %i, align 8, !dbg !88
  %idx28 = call i64 @List.__index(i64 %type_names26, i64 %i27), !dbg !88
  %bit_widths29 = load i64, ptr %bit_widths, align 8, !dbg !88
  %i30 = load i64, ptr %i, align 8, !dbg !88
  %idx31 = call i64 @List.__index(i64 %bit_widths29, i64 %i30), !dbg !88
  %fa32 = load i64, ptr %fa, align 8, !dbg !88
  %pad33 = load i64, ptr %pad, align 8, !dbg !88
  %a.ptr34 = inttoptr i64 %idx25 to ptr, !dbg !88
  %a.ptr35 = inttoptr i64 %idx28 to ptr, !dbg !88
  %call36 = call ptr @FieldLayout.new(ptr %a.ptr34, ptr %a.ptr35, i64 %idx31, i64 %add, i64 %idx, i64 %fa32, i64 %pad33, i1 false, ptr inttoptr (i64 2 to ptr)), !dbg !88
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !88
  %field38 = alloca i64, align 8, !dbg !88
  store i64 %r.nat37, ptr %field38, align 8, !dbg !88
    #dbg_declare(ptr %field38, !68, !DIExpression(), !89)
  %layout39 = load ptr, ptr %layout, align 8, !dbg !88
  %v.i6440 = ptrtoint ptr %layout39 to i64, !dbg !88
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !88
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !88
  %fields = load i64, ptr %field42, align 8, !dbg !88
  %call43 = call i64 @List.push(i64 %fields, i64 %r.nat37), !dbg !88
  %add44 = add i64 %add, %idx, !dbg !90
  store i64 %add44, ptr %offset, align 8, !dbg !90
  %fa45 = load i64, ptr %fa, align 8, !dbg !90
  %max_align46 = load i64, ptr %max_align, align 8, !dbg !90
  %gt = icmp sgt i64 %fa45, %max_align46, !dbg !90
  %gt.i64 = zext i1 %gt to i64, !dbg !90
  %cond = trunc i64 %gt.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

match.arm:                                        ; preds = %for.body
  store i64 1, ptr %fa, align 8, !dbg !91
  store i64 0, ptr %pad, align 8, !dbg !92
  store i64 0, ptr %match.res, align 8, !dbg !92
  br label %match.end, !dbg !92

match.next:                                       ; preds = %for.body
  %match.cmp14 = icmp eq i64 %tag, 0, !dbg !92
  br i1 %match.cmp14, label %match.arm13, label %match.end, !dbg !92

match.arm13:                                      ; preds = %match.next
  %aligns15 = load i64, ptr %aligns, align 8, !dbg !93
  %i16 = load i64, ptr %i, align 8, !dbg !93
  %idx17 = call i64 @List.__index(i64 %aligns15, i64 %i16), !dbg !93
  store i64 %idx17, ptr %fa, align 8, !dbg !93
  %offset18 = load i64, ptr %offset, align 8, !dbg !85
  %fa19 = load i64, ptr %fa, align 8, !dbg !85
  %call20 = call i64 @compute_padding(i64 %offset18, i64 %fa19), !dbg !85
  store i64 %call20, ptr %pad, align 8, !dbg !85
  store i64 %call20, ptr %match.res, align 8, !dbg !85
  br label %match.end, !dbg !85

then:                                             ; preds = %match.end
  %fa47 = load i64, ptr %fa, align 8, !dbg !84
  store i64 %fa47, ptr %max_align, align 8, !dbg !84
  br label %merge, !dbg !84

else:                                             ; preds = %match.end
  br label %merge, !dbg !84

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %fa47, %then ], [ 0, %else ], !dbg !84
  br label %for.inc, !dbg !84

then53:                                           ; preds = %for.end
  %custom_align56 = load i64, ptr %custom_align, align 8, !dbg !94
  store i64 %custom_align56, ptr %max_align, align 8, !dbg !94
  br label %merge55, !dbg !94

else54:                                           ; preds = %for.end
  br label %merge55, !dbg !94

merge55:                                          ; preds = %else54, %then53
  %ifval57 = phi i64 [ %custom_align56, %then53 ], [ 0, %else54 ], !dbg !94
  %offset58 = load i64, ptr %offset, align 8, !dbg !95
  %max_align59 = load i64, ptr %max_align, align 8, !dbg !95
  %call60 = call i64 @compute_padding(i64 %offset58, i64 %max_align59), !dbg !95
  %tail_pad = alloca i64, align 8, !dbg !95
  store i64 %call60, ptr %tail_pad, align 8, !dbg !95
    #dbg_declare(ptr %tail_pad, !69, !DIExpression(), !96)
  %offset61 = load i64, ptr %offset, align 8, !dbg !97
  %add62 = add i64 %offset61, %call60, !dbg !97
  %layout63 = load ptr, ptr %layout, align 8, !dbg !97
  %v.i6464 = ptrtoint ptr %layout63 to i64, !dbg !97
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !97
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !97
  store i64 %add62, ptr %field66, align 8, !dbg !97
  %max_align67 = load i64, ptr %max_align, align 8, !dbg !98
  %layout68 = load ptr, ptr %layout, align 8, !dbg !98
  %v.i6469 = ptrtoint ptr %layout68 to i64, !dbg !98
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !98
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !98
  store i64 %max_align67, ptr %field71, align 8, !dbg !98
  %layout72 = load ptr, ptr %layout, align 8, !dbg !99
  %v.i6473 = ptrtoint ptr %layout72 to i64, !dbg !99
  %ret.ptr = inttoptr i64 %v.i6473 to ptr, !dbg !99
  ret ptr %ret.ptr, !dbg !99
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @field_offset(ptr %0, ptr %1) !dbg !100 {
entry:
  %layout = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %layout, align 8, !dbg !99
  %name = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %name, align 8, !dbg !99
  %layout1 = load ptr, ptr %layout, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %layout1 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !101
  %fields = load i64, ptr %field, align 8, !dbg !101
  %call = call i64 @List.len(i64 %fields), !dbg !101
  %i = alloca i64, align 8, !dbg !101
  store i64 0, ptr %i, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !101
  %cmp = icmp slt i64 %i2, %call, !dbg !101
  br i1 %cmp, label %for.body, label %for.end, !dbg !101

for.body:                                         ; preds = %for.cond
  %layout3 = load ptr, ptr %layout, align 8, !dbg !101
  %v.i644 = ptrtoint ptr %layout3 to i64, !dbg !101
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !101
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !101
  %fields7 = load i64, ptr %field6, align 8, !dbg !101
  %i8 = load i64, ptr %i, align 8, !dbg !101
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !101
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !101
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !101
  %name11 = load i64, ptr %field10, align 8, !dbg !101
  %name12 = load ptr, ptr %name, align 8, !dbg !101
  %v.i6413 = ptrtoint ptr %name12 to i64, !dbg !101
  %streq = call i64 @str_eq(i64 %name11, i64 %v.i6413), !dbg !101
  %cond = trunc i64 %streq to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !102
  %i.next = add i64 %i.cur, 1, !dbg !102
  store i64 %i.next, ptr %i, align 8, !dbg !102
  br label %for.cond, !dbg !102

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !103

then:                                             ; preds = %for.body
  %layout14 = load ptr, ptr %layout, align 8, !dbg !102
  %v.i6415 = ptrtoint ptr %layout14 to i64, !dbg !102
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !102
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !102
  %fields18 = load i64, ptr %field17, align 8, !dbg !102
  %i19 = load i64, ptr %i, align 8, !dbg !102
  %idx20 = call i64 @List.__index(i64 %fields18, i64 %i19), !dbg !102
  %s.ptr21 = inttoptr i64 %idx20 to ptr, !dbg !102
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !102
  %byte_offset = load i64, ptr %field22, align 8, !dbg !102
  ret i64 %byte_offset, !dbg !102

else:                                             ; preds = %for.body
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  br label %for.inc, !dbg !102
}

declare i64 @str_eq(ptr, ptr)

define i1 @has_padding(ptr %0) !dbg !104 {
entry:
  %layout = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %layout, align 8, !dbg !103
  %layout1 = load ptr, ptr %layout, align 8, !dbg !108
  %v.i64 = ptrtoint ptr %layout1 to i64, !dbg !108
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !108
  %fields = load i64, ptr %field, align 8, !dbg !108
  %call = call i64 @List.len(i64 %fields), !dbg !108
  %i = alloca i64, align 8, !dbg !108
  store i64 0, ptr %i, align 8, !dbg !108
  br label %for.cond, !dbg !108

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !108
  %cmp = icmp slt i64 %i2, %call, !dbg !108
  br i1 %cmp, label %for.body, label %for.end, !dbg !108

for.body:                                         ; preds = %for.cond
  %layout3 = load ptr, ptr %layout, align 8, !dbg !108
  %v.i644 = ptrtoint ptr %layout3 to i64, !dbg !108
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !108
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !108
  %fields7 = load i64, ptr %field6, align 8, !dbg !108
  %i8 = load i64, ptr %i, align 8, !dbg !108
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !108
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !108
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 6, !dbg !108
  %padding_before = load i64, ptr %field10, align 8, !dbg !108
  %gt = icmp sgt i64 %padding_before, 0, !dbg !108
  %gt.i64 = zext i1 %gt to i64, !dbg !108
  %cond = trunc i64 %gt.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !109
  %i.next = add i64 %i.cur, 1, !dbg !109
  store i64 %i.next, ptr %i, align 8, !dbg !109
  br label %for.cond, !dbg !109

for.end:                                          ; preds = %for.cond
  %layout11 = load ptr, ptr %layout, align 8, !dbg !109
  %v.i6412 = ptrtoint ptr %layout11 to i64, !dbg !109
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !109
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !109
  %fields15 = load i64, ptr %field14, align 8, !dbg !109
  %call16 = call i64 @List.len(i64 %fields15), !dbg !109
  %gt17 = icmp sgt i64 %call16, 0, !dbg !109
  %gt.i6418 = zext i1 %gt17 to i64, !dbg !109
  %cond19 = trunc i64 %gt.i6418 to i1, !dbg !109
  br i1 %cond19, label %then20, label %else21, !dbg !109

then:                                             ; preds = %for.body
  ret i1 true, !dbg !109

else:                                             ; preds = %for.body
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  br label %for.inc, !dbg !109

then20:                                           ; preds = %for.end
  %layout23 = load ptr, ptr %layout, align 8, !dbg !110
  %v.i6424 = ptrtoint ptr %layout23 to i64, !dbg !110
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !110
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !110
  %fields27 = load i64, ptr %field26, align 8, !dbg !110
  %call28 = call i64 @List.len(i64 %fields27), !dbg !110
  %sub = sub i64 %call28, 1, !dbg !110
  %li = alloca i64, align 8, !dbg !110
  store i64 %sub, ptr %li, align 8, !dbg !110
    #dbg_declare(ptr %li, !106, !DIExpression(), !111)
  %layout29 = load ptr, ptr %layout, align 8, !dbg !112
  %v.i6430 = ptrtoint ptr %layout29 to i64, !dbg !112
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !112
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !112
  %fields33 = load i64, ptr %field32, align 8, !dbg !112
  %idx34 = call i64 @List.__index(i64 %fields33, i64 %sub), !dbg !112
  %last = alloca i64, align 8, !dbg !112
  store i64 %idx34, ptr %last, align 8, !dbg !112
    #dbg_declare(ptr %last, !107, !DIExpression(), !113)
  %s.ptr35 = inttoptr i64 %idx34 to ptr, !dbg !112
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !112
  %byte_offset = load i64, ptr %field36, align 8, !dbg !112
  %s.ptr37 = inttoptr i64 %idx34 to ptr, !dbg !112
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !112
  %byte_size = load i64, ptr %field38, align 8, !dbg !112
  %add = add i64 %byte_offset, %byte_size, !dbg !112
  %layout39 = load ptr, ptr %layout, align 8, !dbg !112
  %v.i6440 = ptrtoint ptr %layout39 to i64, !dbg !112
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !112
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !112
  %total_size = load i64, ptr %field42, align 8, !dbg !112
  %lt = icmp slt i64 %add, %total_size, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond43 = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond43, label %then44, label %else45, !dbg !112

else21:                                           ; preds = %for.end
  br label %merge22, !dbg !114

merge22:                                          ; preds = %else21, %merge46
  %ifval = phi i64 [ 0, %merge46 ], [ 0, %else21 ], !dbg !114
  ret i1 false, !dbg !115

then44:                                           ; preds = %then20
  ret i1 true, !dbg !114

else45:                                           ; preds = %then20
  br label %merge46, !dbg !114

merge46:                                          ; preds = %else45
  br label %merge22, !dbg !114
}

define i1 @validate_size_assertion(ptr %0) !dbg !116 {
entry:
  %layout = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %layout, align 8, !dbg !115
  %layout1 = load ptr, ptr %layout, align 8, !dbg !115
  %v.i64 = ptrtoint ptr %layout1 to i64, !dbg !115
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !115
  %has_size_assertion = load i64, ptr %field, align 8, !dbg !115
  %not.cmp = icmp eq i64 %has_size_assertion, 0, !dbg !115
  %not = zext i1 %not.cmp to i64, !dbg !115
  %cond = trunc i64 %not to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %entry
  ret i1 true, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %layout2 = load ptr, ptr %layout, align 8, !dbg !118
  %v.i643 = ptrtoint ptr %layout2 to i64, !dbg !118
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !118
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !118
  %total_size = load i64, ptr %field5, align 8, !dbg !118
  %layout6 = load ptr, ptr %layout, align 8, !dbg !118
  %v.i647 = ptrtoint ptr %layout6 to i64, !dbg !118
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !118
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !118
  %size_assertion = load i64, ptr %field9, align 8, !dbg !118
  %eq = icmp eq i64 %total_size, %size_assertion, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !118
  ret i1 %r.i1, !dbg !118
}

define ptr @collect_swap_entries(ptr %0, i64 %1) !dbg !119 {
entry:
  %layout = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %layout, align 8, !dbg !118
  %host_endian = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %host_endian, align 8, !dbg !118
  %info = alloca ptr, align 8, !dbg !125
  %host_endian1 = load i64, ptr %host_endian, align 8, !dbg !125
  %a.ptr = inttoptr i64 %host_endian1 to ptr, !dbg !125
  %call = call ptr @SwapInfo.new(ptr %a.ptr), !dbg !125
  %r.nat = ptrtoint ptr %call to i64, !dbg !125
  store i64 %r.nat, ptr %info, align 8, !dbg !125
    #dbg_declare(ptr %info, !121, !DIExpression(), !126)
  %layout2 = load ptr, ptr %layout, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %layout2 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !127
  %endian = load i64, ptr %field, align 8, !dbg !127
  %se = alloca i64, align 8, !dbg !127
  store i64 %endian, ptr %se, align 8, !dbg !127
    #dbg_declare(ptr %se, !122, !DIExpression(), !128)
  %layout3 = load ptr, ptr %layout, align 8, !dbg !129
  %v.i644 = ptrtoint ptr %layout3 to i64, !dbg !129
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !129
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !129
  %fields = load i64, ptr %field6, align 8, !dbg !129
  %call7 = call i64 @List.len(i64 %fields), !dbg !129
  %i = alloca i64, align 8, !dbg !129
  store i64 0, ptr %i, align 8, !dbg !129
  br label %for.cond, !dbg !129

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !129
  %cmp = icmp slt i64 %i8, %call7, !dbg !129
  br i1 %cmp, label %for.body, label %for.end, !dbg !129

for.body:                                         ; preds = %for.cond
  %layout9 = load ptr, ptr %layout, align 8, !dbg !130
  %v.i6410 = ptrtoint ptr %layout9 to i64, !dbg !130
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !130
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !130
  %fields13 = load i64, ptr %field12, align 8, !dbg !130
  %i14 = load i64, ptr %i, align 8, !dbg !130
  %idx = call i64 @List.__index(i64 %fields13, i64 %i14), !dbg !130
  %f = alloca i64, align 8, !dbg !130
  store i64 %idx, ptr %f, align 8, !dbg !130
    #dbg_declare(ptr %f, !123, !DIExpression(), !131)
  %fe = alloca i64, align 8, !dbg !132
  store i64 %endian, ptr %fe, align 8, !dbg !132
    #dbg_declare(ptr %fe, !124, !DIExpression(), !133)
  %s.ptr15 = inttoptr i64 %idx to ptr, !dbg !132
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 7, !dbg !132
  %has_endian_override = load i64, ptr %field16, align 8, !dbg !132
  %cond = trunc i64 %has_endian_override to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

for.inc:                                          ; preds = %merge27
  %i.cur = load i64, ptr %i, align 8, !dbg !134
  %i.next = add i64 %i.cur, 1, !dbg !134
  store i64 %i.next, ptr %i, align 8, !dbg !134
  br label %for.cond, !dbg !134

for.end:                                          ; preds = %for.cond
  %info51 = load ptr, ptr %info, align 8, !dbg !135
  %v.i6452 = ptrtoint ptr %info51 to i64, !dbg !135
  %ret.ptr = inttoptr i64 %v.i6452 to ptr, !dbg !135
  ret ptr %ret.ptr, !dbg !135

then:                                             ; preds = %for.body
  %s.ptr17 = inttoptr i64 %idx to ptr, !dbg !134
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 8, !dbg !134
  %endian_override = load i64, ptr %field18, align 8, !dbg !134
  store i64 %endian_override, ptr %fe, align 8, !dbg !134
  br label %merge, !dbg !134

else:                                             ; preds = %for.body
  br label %merge, !dbg !134

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %endian_override, %then ], [ 0, %else ], !dbg !134
  %host_endian19 = load i64, ptr %host_endian, align 8, !dbg !134
  %fe20 = load i64, ptr %fe, align 8, !dbg !134
  %a.ptr21 = inttoptr i64 %host_endian19 to ptr, !dbg !134
  %a.ptr22 = inttoptr i64 %fe20 to ptr, !dbg !134
  %call23 = call i1 @needs_swap(ptr %a.ptr21, ptr %a.ptr22), !dbg !134
  %p.nat = zext i1 %call23 to i64, !dbg !134
  %cond24 = trunc i64 %p.nat to i1, !dbg !134
  br i1 %cond24, label %then25, label %else26, !dbg !134

then25:                                           ; preds = %merge
  %s.ptr28 = inttoptr i64 %idx to ptr, !dbg !134
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 4, !dbg !134
  %byte_size = load i64, ptr %field29, align 8, !dbg !134
  %gt = icmp sgt i64 %byte_size, 1, !dbg !134
  %gt.i64 = zext i1 %gt to i64, !dbg !134
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !134
  br i1 %cond30, label %then31, label %else32, !dbg !134

else26:                                           ; preds = %merge
  br label %merge27, !dbg !134

merge27:                                          ; preds = %else26, %merge33
  %ifval50 = phi i64 [ %ifval49, %merge33 ], [ 0, %else26 ], !dbg !134
  br label %for.inc, !dbg !134

then31:                                           ; preds = %then25
  %info34 = load ptr, ptr %info, align 8, !dbg !134
  %v.i6435 = ptrtoint ptr %info34 to i64, !dbg !134
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !134
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !134
  %entries = load i64, ptr %field37, align 8, !dbg !134
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !134
  %s.ptr38 = inttoptr i64 %idx to ptr, !dbg !134
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !134
  %name = load i64, ptr %field39, align 8, !dbg !134
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !134
  store i64 %name, ptr %field40, align 8, !dbg !134
  %s.ptr41 = inttoptr i64 %idx to ptr, !dbg !134
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !134
  %byte_offset = load i64, ptr %field42, align 8, !dbg !134
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !134
  store i64 %byte_offset, ptr %field43, align 8, !dbg !134
  %s.ptr44 = inttoptr i64 %idx to ptr, !dbg !134
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 4, !dbg !134
  %byte_size46 = load i64, ptr %field45, align 8, !dbg !134
  %field47 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !134
  store i64 %byte_size46, ptr %field47, align 8, !dbg !134
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !134
  %call48 = call i64 @List.push(i64 %entries, i64 %struct.i64), !dbg !134
  br label %merge33, !dbg !134

else32:                                           ; preds = %then25
  br label %merge33, !dbg !134

merge33:                                          ; preds = %else32, %then31
  %ifval49 = phi i64 [ %call48, %then31 ], [ 0, %else32 ], !dbg !134
  br label %merge27, !dbg !134
}

define ptr @validate_layout_annotations(ptr %0) !dbg !136 {
entry:
  %input = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %input, align 8, !dbg !135
  %errors = alloca i64, align 8, !dbg !139
  %call = call i64 @List.new(), !dbg !139
  store i64 %call, ptr %errors, align 8, !dbg !139
    #dbg_declare(ptr %errors, !138, !DIExpression(), !140)
  %input1 = load ptr, ptr %input, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !139
  %has_big_endian = load i64, ptr %field, align 8, !dbg !139
  %cond = trunc i64 %has_big_endian to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  %input2 = load ptr, ptr %input, align 8, !dbg !139
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !139
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !139
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !139
  %has_little_endian = load i64, ptr %field5, align 8, !dbg !139
  %cond6 = trunc i64 %has_little_endian to i1, !dbg !139
  br i1 %cond6, label %then7, label %else8, !dbg !139

else:                                             ; preds = %entry
  br label %merge, !dbg !139

merge:                                            ; preds = %else, %merge9
  %ifval12 = phi i64 [ %ifval, %merge9 ], [ 0, %else ], !dbg !139
  %input13 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6414 = ptrtoint ptr %input13 to i64, !dbg !139
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !139
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !139
  %has_align = load i64, ptr %field16, align 8, !dbg !139
  %cond17 = trunc i64 %has_align to i1, !dbg !139
  br i1 %cond17, label %then18, label %else19, !dbg !139

then7:                                            ; preds = %then
  %errors10 = load i64, ptr %errors, align 8, !dbg !139
  %call11 = call i64 @List.push(i64 %errors10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !139
  br label %merge9, !dbg !139

else8:                                            ; preds = %then
  br label %merge9, !dbg !139

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %call11, %then7 ], [ 0, %else8 ], !dbg !139
  br label %merge, !dbg !139

then18:                                           ; preds = %merge
  %input21 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6422 = ptrtoint ptr %input21 to i64, !dbg !139
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !139
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !139
  %align_value = load i64, ptr %field24, align 8, !dbg !139
  %le = icmp sle i64 %align_value, 0, !dbg !139
  %le.i64 = zext i1 %le to i64, !dbg !139
  %cond25 = trunc i64 %le.i64 to i1, !dbg !139
  br i1 %cond25, label %then26, label %else27, !dbg !139

else19:                                           ; preds = %merge
  br label %merge20, !dbg !139

merge20:                                          ; preds = %else19, %merge40
  %ifval55 = phi i64 [ %ifval54, %merge40 ], [ 0, %else19 ], !dbg !139
  %input56 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6457 = ptrtoint ptr %input56 to i64, !dbg !139
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !139
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 5, !dbg !139
  %has_size = load i64, ptr %field59, align 8, !dbg !139
  %cond60 = trunc i64 %has_size to i1, !dbg !139
  br i1 %cond60, label %then61, label %else62, !dbg !139

then26:                                           ; preds = %then18
  %errors29 = load i64, ptr %errors, align 8, !dbg !139
  %call30 = call i64 @List.push(i64 %errors29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !139
  br label %merge28, !dbg !139

else27:                                           ; preds = %then18
  br label %merge28, !dbg !139

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %call30, %then26 ], [ 0, %else27 ], !dbg !139
  %input32 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6433 = ptrtoint ptr %input32 to i64, !dbg !139
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !139
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !139
  %align_value36 = load i64, ptr %field35, align 8, !dbg !139
  %gt = icmp sgt i64 %align_value36, 0, !dbg !139
  %gt.i64 = zext i1 %gt to i64, !dbg !139
  %cond37 = trunc i64 %gt.i64 to i1, !dbg !139
  br i1 %cond37, label %then38, label %else39, !dbg !139

then38:                                           ; preds = %merge28
  %input41 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6442 = ptrtoint ptr %input41 to i64, !dbg !139
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !139
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !139
  %align_value45 = load i64, ptr %field44, align 8, !dbg !139
  %call46 = call i1 @is_power_of_two(i64 %align_value45), !dbg !139
  %p.nat = zext i1 %call46 to i64, !dbg !139
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !139
  %not = zext i1 %not.cmp to i64, !dbg !139
  %cond47 = trunc i64 %not to i1, !dbg !139
  br i1 %cond47, label %then48, label %else49, !dbg !139

else39:                                           ; preds = %merge28
  br label %merge40, !dbg !139

merge40:                                          ; preds = %else39, %merge50
  %ifval54 = phi i64 [ %ifval53, %merge50 ], [ 0, %else39 ], !dbg !139
  br label %merge20, !dbg !139

then48:                                           ; preds = %then38
  %errors51 = load i64, ptr %errors, align 8, !dbg !139
  %call52 = call i64 @List.push(i64 %errors51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !139
  br label %merge50, !dbg !139

else49:                                           ; preds = %then38
  br label %merge50, !dbg !139

merge50:                                          ; preds = %else49, %then48
  %ifval53 = phi i64 [ %call52, %then48 ], [ 0, %else49 ], !dbg !139
  br label %merge40, !dbg !139

then61:                                           ; preds = %merge20
  %input64 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6465 = ptrtoint ptr %input64 to i64, !dbg !139
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !139
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 6, !dbg !139
  %size_value = load i64, ptr %field67, align 8, !dbg !139
  %le68 = icmp sle i64 %size_value, 0, !dbg !139
  %le.i6469 = zext i1 %le68 to i64, !dbg !139
  %cond70 = trunc i64 %le.i6469 to i1, !dbg !139
  br i1 %cond70, label %then71, label %else72, !dbg !139

else62:                                           ; preds = %merge20
  br label %merge63, !dbg !139

merge63:                                          ; preds = %else62, %merge86
  %ifval105 = phi i64 [ %ifval104, %merge86 ], [ 0, %else62 ], !dbg !139
  %errors106 = load i64, ptr %errors, align 8, !dbg !141
  %ret.ptr = inttoptr i64 %errors106 to ptr, !dbg !141
  ret ptr %ret.ptr, !dbg !141

then71:                                           ; preds = %then61
  %errors74 = load i64, ptr %errors, align 8, !dbg !139
  %call75 = call i64 @List.push(i64 %errors74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !139
  br label %merge73, !dbg !139

else72:                                           ; preds = %then61
  br label %merge73, !dbg !139

merge73:                                          ; preds = %else72, %then71
  %ifval76 = phi i64 [ %call75, %then71 ], [ 0, %else72 ], !dbg !139
  %input77 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6478 = ptrtoint ptr %input77 to i64, !dbg !139
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !139
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 7, !dbg !139
  %computed_size = load i64, ptr %field80, align 8, !dbg !139
  %gt81 = icmp sgt i64 %computed_size, 0, !dbg !139
  %gt.i6482 = zext i1 %gt81 to i64, !dbg !139
  %cond83 = trunc i64 %gt.i6482 to i1, !dbg !139
  br i1 %cond83, label %then84, label %else85, !dbg !139

then84:                                           ; preds = %merge73
  %input87 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6488 = ptrtoint ptr %input87 to i64, !dbg !139
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !139
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 6, !dbg !139
  %size_value91 = load i64, ptr %field90, align 8, !dbg !139
  %input92 = load ptr, ptr %input, align 8, !dbg !139
  %v.i6493 = ptrtoint ptr %input92 to i64, !dbg !139
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !139
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 7, !dbg !139
  %computed_size96 = load i64, ptr %field95, align 8, !dbg !139
  %ne = icmp ne i64 %size_value91, %computed_size96, !dbg !139
  %ne.i64 = zext i1 %ne to i64, !dbg !139
  %cond97 = trunc i64 %ne.i64 to i1, !dbg !139
  br i1 %cond97, label %then98, label %else99, !dbg !139

else85:                                           ; preds = %merge73
  br label %merge86, !dbg !139

merge86:                                          ; preds = %else85, %merge100
  %ifval104 = phi i64 [ %ifval103, %merge100 ], [ 0, %else85 ], !dbg !139
  br label %merge63, !dbg !139

then98:                                           ; preds = %then84
  %errors101 = load i64, ptr %errors, align 8, !dbg !139
  %call102 = call i64 @List.push(i64 %errors101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !139
  br label %merge100, !dbg !139

else99:                                           ; preds = %then84
  br label %merge100, !dbg !139

merge100:                                         ; preds = %else99, %then98
  %ifval103 = phi i64 [ %call102, %then98 ], [ 0, %else99 ], !dbg !139
  br label %merge86, !dbg !139
}

define ptr @packing_name(i64 %0) !dbg !142 {
entry:
  %p = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %p, align 8, !dbg !141
  %p1 = load i64, ptr %p, align 8, !dbg !141
  %match.res = alloca i64, align 8, !dbg !141
  store i64 0, ptr %match.res, align 8, !dbg !141
  %tag = and i64 %p1, 255, !dbg !141
  %match.cmp = icmp eq i64 %tag, 0, !dbg !141
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !141

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !143
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !143
  ret ptr %ret.ptr, !dbg !143

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !144

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !144
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !144

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !143
}

define i1 @is_packed(i64 %0) !dbg !145 {
entry:
  %p = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %p, align 8, !dbg !143
  %p1 = load i64, ptr %p, align 8, !dbg !143
  %match.res = alloca i64, align 8, !dbg !143
  store i64 0, ptr %match.res, align 8, !dbg !143
  %tag = and i64 %p1, 255, !dbg !143
  %match.cmp = icmp eq i64 %tag, 1, !dbg !143
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !143

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !146
  %r.i1 = trunc i64 %match.val to i1, !dbg !146
  ret i1 %r.i1, !dbg !146

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !147

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !147

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !146
}

define internal void @assert_true(i1 %0, ptr %1) !dbg !148 {
entry:
  %cond = alloca i64, align 8, !dbg !146
  %p.nat = zext i1 %0 to i64, !dbg !146
  store i64 %p.nat, ptr %cond, align 8, !dbg !146
  %label = alloca ptr, align 8, !dbg !146
  store ptr %1, ptr %label, align 8, !dbg !146
  %cond1 = load i64, ptr %cond, align 8, !dbg !146
  %not.cmp = icmp eq i64 %cond1, 0, !dbg !146
  %not = zext i1 %not.cmp to i64, !dbg !146
  %cond2 = trunc i64 %not to i1, !dbg !146
  br i1 %cond2, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %label3 = load ptr, ptr %label, align 8, !dbg !146
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %label3), !dbg !146
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !146
  %call = call i64 @eprintln(i64 %concat.i64), !dbg !146
  br label %merge, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !146
  ret void, !dbg !146
}

declare i64 @eprintln(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define internal void @assert_eq_i64(i64 %0, i64 %1, ptr %2) !dbg !149 {
entry:
  %a = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %a, align 8, !dbg !146
  %b = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %b, align 8, !dbg !146
  %label = alloca ptr, align 8, !dbg !146
  store ptr %2, ptr %label, align 8, !dbg !146
  %a1 = load i64, ptr %a, align 8, !dbg !146
  %b2 = load i64, ptr %b, align 8, !dbg !146
  %ne = icmp ne i64 %a1, %b2, !dbg !146
  %ne.i64 = zext i1 %ne to i64, !dbg !146
  %cond = trunc i64 %ne.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  %label3 = load ptr, ptr %label, align 8, !dbg !146
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %label3), !dbg !146
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !146
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !146
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !146
  %b6 = load i64, ptr %b, align 8, !dbg !146
  %istr = call ptr @__vela_i64_to_string(i64 %b6), !dbg !146
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !146
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %istr.i64), !dbg !146
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !146
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !146
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !146
  %a11 = load i64, ptr %a, align 8, !dbg !146
  %istr12 = call ptr @__vela_i64_to_string(i64 %a11), !dbg !146
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !146
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 %istr.i6413), !dbg !146
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !146
  %call = call i64 @eprintln(i64 %concat.i6415), !dbg !146
  br label %merge, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !146
  ret void, !dbg !146
}

declare ptr @__vela_i64_to_string(i64)

define internal void @add_field(ptr %0, ptr %1, ptr %2, ptr %3, ptr %4, ptr %5, ptr %6, i64 %7, i64 %8, i64 %9) !dbg !150 {
entry:
  %ns = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %ns, align 8, !dbg !146
  %ts = alloca ptr, align 8, !dbg !146
  store ptr %1, ptr %ts, align 8, !dbg !146
  %ss = alloca ptr, align 8, !dbg !146
  store ptr %2, ptr %ss, align 8, !dbg !146
  %als = alloca ptr, align 8, !dbg !146
  store ptr %3, ptr %als, align 8, !dbg !146
  %bw = alloca ptr, align 8, !dbg !146
  store ptr %4, ptr %bw, align 8, !dbg !146
  %name = alloca ptr, align 8, !dbg !146
  store ptr %5, ptr %name, align 8, !dbg !146
  %tn = alloca ptr, align 8, !dbg !146
  store ptr %6, ptr %tn, align 8, !dbg !146
  %sz = alloca i64, align 8, !dbg !146
  store i64 %7, ptr %sz, align 8, !dbg !146
  %al = alloca i64, align 8, !dbg !146
  store i64 %8, ptr %al, align 8, !dbg !146
  %bits = alloca i64, align 8, !dbg !146
  store i64 %9, ptr %bits, align 8, !dbg !146
  %ns1 = load i64, ptr %ns, align 8, !dbg !146
  %name2 = load ptr, ptr %name, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !146
  %call = call i64 @List.push(i64 %ns1, i64 %v.i64), !dbg !146
  %ts3 = load i64, ptr %ts, align 8, !dbg !146
  %tn4 = load ptr, ptr %tn, align 8, !dbg !146
  %v.i645 = ptrtoint ptr %tn4 to i64, !dbg !146
  %call6 = call i64 @List.push(i64 %ts3, i64 %v.i645), !dbg !146
  %ss7 = load i64, ptr %ss, align 8, !dbg !146
  %sz8 = load i64, ptr %sz, align 8, !dbg !146
  %call9 = call i64 @List.push(i64 %ss7, i64 %sz8), !dbg !146
  %als10 = load i64, ptr %als, align 8, !dbg !146
  %al11 = load i64, ptr %al, align 8, !dbg !146
  %call12 = call i64 @List.push(i64 %als10, i64 %al11), !dbg !146
  %bw13 = load i64, ptr %bw, align 8, !dbg !146
  %bits14 = load i64, ptr %bits, align 8, !dbg !146
  %call15 = call i64 @List.push(i64 %bw13, i64 %bits14), !dbg !146
  ret void, !dbg !146
}

define internal void @test_is_power_of_two() !dbg !151 {
entry:
  %call = call i1 @is_power_of_two(i64 1), !dbg !146
  %p.nat = zext i1 %call to i64, !dbg !146
  %a.i1 = trunc i64 %p.nat to i1, !dbg !146
  call void @assert_true(i1 %a.i1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call1 = call i1 @is_power_of_two(i64 2), !dbg !146
  %p.nat2 = zext i1 %call1 to i64, !dbg !146
  %a.i13 = trunc i64 %p.nat2 to i1, !dbg !146
  call void @assert_true(i1 %a.i13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call4 = call i1 @is_power_of_two(i64 4), !dbg !146
  %p.nat5 = zext i1 %call4 to i64, !dbg !146
  %a.i16 = trunc i64 %p.nat5 to i1, !dbg !146
  call void @assert_true(i1 %a.i16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call7 = call i1 @is_power_of_two(i64 8), !dbg !146
  %p.nat8 = zext i1 %call7 to i64, !dbg !146
  %a.i19 = trunc i64 %p.nat8 to i1, !dbg !146
  call void @assert_true(i1 %a.i19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call10 = call i1 @is_power_of_two(i64 16), !dbg !146
  %p.nat11 = zext i1 %call10 to i64, !dbg !146
  %a.i112 = trunc i64 %p.nat11 to i1, !dbg !146
  call void @assert_true(i1 %a.i112, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call13 = call i1 @is_power_of_two(i64 256), !dbg !146
  %p.nat14 = zext i1 %call13 to i64, !dbg !146
  %a.i115 = trunc i64 %p.nat14 to i1, !dbg !146
  call void @assert_true(i1 %a.i115, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call16 = call i1 @is_power_of_two(i64 1024), !dbg !146
  %p.nat17 = zext i1 %call16 to i64, !dbg !146
  %a.i118 = trunc i64 %p.nat17 to i1, !dbg !146
  call void @assert_true(i1 %a.i118, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call19 = call i1 @is_power_of_two(i64 4096), !dbg !146
  %p.nat20 = zext i1 %call19 to i64, !dbg !146
  %a.i121 = trunc i64 %p.nat20 to i1, !dbg !146
  call void @assert_true(i1 %a.i121, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call22 = call i1 @is_power_of_two(i64 1048576), !dbg !146
  %p.nat23 = zext i1 %call22 to i64, !dbg !146
  %a.i124 = trunc i64 %p.nat23 to i1, !dbg !146
  call void @assert_true(i1 %a.i124, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call25 = call i1 @is_power_of_two(i64 3), !dbg !146
  %p.nat26 = zext i1 %call25 to i64, !dbg !146
  %not.cmp = icmp eq i64 %p.nat26, 0, !dbg !146
  %not = zext i1 %not.cmp to i64, !dbg !146
  %a.i127 = trunc i64 %not to i1, !dbg !146
  call void @assert_true(i1 %a.i127, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call28 = call i1 @is_power_of_two(i64 5), !dbg !146
  %p.nat29 = zext i1 %call28 to i64, !dbg !146
  %not.cmp30 = icmp eq i64 %p.nat29, 0, !dbg !146
  %not31 = zext i1 %not.cmp30 to i64, !dbg !146
  %a.i132 = trunc i64 %not31 to i1, !dbg !146
  call void @assert_true(i1 %a.i132, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call33 = call i1 @is_power_of_two(i64 6), !dbg !146
  %p.nat34 = zext i1 %call33 to i64, !dbg !146
  %not.cmp35 = icmp eq i64 %p.nat34, 0, !dbg !146
  %not36 = zext i1 %not.cmp35 to i64, !dbg !146
  %a.i137 = trunc i64 %not36 to i1, !dbg !146
  call void @assert_true(i1 %a.i137, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call38 = call i1 @is_power_of_two(i64 0), !dbg !146
  %p.nat39 = zext i1 %call38 to i64, !dbg !146
  %not.cmp40 = icmp eq i64 %p.nat39, 0, !dbg !146
  %not41 = zext i1 %not.cmp40 to i64, !dbg !146
  %a.i142 = trunc i64 %not41 to i1, !dbg !146
  call void @assert_true(i1 %a.i142, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call43 = call i1 @is_power_of_two(i64 -1), !dbg !146
  %p.nat44 = zext i1 %call43 to i64, !dbg !146
  %not.cmp45 = icmp eq i64 %p.nat44, 0, !dbg !146
  %not46 = zext i1 %not.cmp45 to i64, !dbg !146
  %a.i147 = trunc i64 %not46 to i1, !dbg !146
  call void @assert_true(i1 %a.i147, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !146
  ret void, !dbg !146
}

define internal void @test_natural_align() !dbg !152 {
entry:
  %call = call i64 @natural_align(i64 1), !dbg !146
  call void @assert_eq_i64(i64 %call, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call1 = call i64 @natural_align(i64 2), !dbg !146
  call void @assert_eq_i64(i64 %call1, i64 2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call2 = call i64 @natural_align(i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call2, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call3 = call i64 @natural_align(i64 8), !dbg !146
  call void @assert_eq_i64(i64 %call3, i64 8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call4 = call i64 @natural_align(i64 3), !dbg !146
  call void @assert_eq_i64(i64 %call4, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call5 = call i64 @natural_align(i64 0), !dbg !146
  call void @assert_eq_i64(i64 %call5, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !146
  ret void, !dbg !146
}

define internal void @test_align_up() !dbg !153 {
entry:
  %call = call i64 @align_up(i64 0, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call1 = call i64 @align_up(i64 1, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call1, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call2 = call i64 @align_up(i64 3, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call2, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call3 = call i64 @align_up(i64 4, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call3, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call4 = call i64 @align_up(i64 5, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call4, i64 8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call5 = call i64 @align_up(i64 7, i64 8), !dbg !146
  call void @assert_eq_i64(i64 %call5, i64 8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call6 = call i64 @align_up(i64 9, i64 8), !dbg !146
  call void @assert_eq_i64(i64 %call6, i64 16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call7 = call i64 @align_up(i64 5, i64 1), !dbg !146
  call void @assert_eq_i64(i64 %call7, i64 5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !146
  ret void, !dbg !146
}

define internal void @test_compute_padding() !dbg !154 {
entry:
  %call = call i64 @compute_padding(i64 0, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call1 = call i64 @compute_padding(i64 1, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call1, i64 3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call2 = call i64 @compute_padding(i64 2, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call2, i64 2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call3 = call i64 @compute_padding(i64 3, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call3, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call4 = call i64 @compute_padding(i64 4, i64 4), !dbg !146
  call void @assert_eq_i64(i64 %call4, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call5 = call i64 @compute_padding(i64 5, i64 8), !dbg !146
  call void @assert_eq_i64(i64 %call5, i64 3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !146
  %call6 = call i64 @compute_padding(i64 3, i64 1), !dbg !146
  call void @assert_eq_i64(i64 %call6, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !146
  ret void, !dbg !146
}

define internal void @test_packed_layout() !dbg !155 {
entry:
  %ns = alloca i64, align 8, !dbg !163
  %call = call i64 @List.new(), !dbg !163
  store i64 %call, ptr %ns, align 8, !dbg !163
    #dbg_declare(ptr %ns, !157, !DIExpression(), !164)
  %ts = alloca i64, align 8, !dbg !165
  %call1 = call i64 @List.new(), !dbg !165
  store i64 %call1, ptr %ts, align 8, !dbg !165
    #dbg_declare(ptr %ts, !158, !DIExpression(), !166)
  %ss = alloca i64, align 8, !dbg !167
  %call2 = call i64 @List.new(), !dbg !167
  store i64 %call2, ptr %ss, align 8, !dbg !167
    #dbg_declare(ptr %ss, !159, !DIExpression(), !168)
  %als = alloca i64, align 8, !dbg !169
  %call3 = call i64 @List.new(), !dbg !169
  store i64 %call3, ptr %als, align 8, !dbg !169
    #dbg_declare(ptr %als, !160, !DIExpression(), !170)
  %bw = alloca i64, align 8, !dbg !171
  %call4 = call i64 @List.new(), !dbg !171
  store i64 %call4, ptr %bw, align 8, !dbg !171
    #dbg_declare(ptr %bw, !161, !DIExpression(), !172)
  %ns5 = load i64, ptr %ns, align 8, !dbg !171
  %ts6 = load i64, ptr %ts, align 8, !dbg !171
  %ss7 = load i64, ptr %ss, align 8, !dbg !171
  %als8 = load i64, ptr %als, align 8, !dbg !171
  %bw9 = load i64, ptr %bw, align 8, !dbg !171
  %a.ptr = inttoptr i64 %ns5 to ptr, !dbg !171
  %a.ptr10 = inttoptr i64 %ts6 to ptr, !dbg !171
  %a.ptr11 = inttoptr i64 %ss7 to ptr, !dbg !171
  %a.ptr12 = inttoptr i64 %als8 to ptr, !dbg !171
  %a.ptr13 = inttoptr i64 %bw9 to ptr, !dbg !171
  call void @add_field(ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12, ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), i64 1, i64 1, i64 8), !dbg !171
  %ns14 = load i64, ptr %ns, align 8, !dbg !171
  %ts15 = load i64, ptr %ts, align 8, !dbg !171
  %ss16 = load i64, ptr %ss, align 8, !dbg !171
  %als17 = load i64, ptr %als, align 8, !dbg !171
  %bw18 = load i64, ptr %bw, align 8, !dbg !171
  %a.ptr19 = inttoptr i64 %ns14 to ptr, !dbg !171
  %a.ptr20 = inttoptr i64 %ts15 to ptr, !dbg !171
  %a.ptr21 = inttoptr i64 %ss16 to ptr, !dbg !171
  %a.ptr22 = inttoptr i64 %als17 to ptr, !dbg !171
  %a.ptr23 = inttoptr i64 %bw18 to ptr, !dbg !171
  call void @add_field(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), i64 4, i64 4, i64 32), !dbg !171
  %ns24 = load i64, ptr %ns, align 8, !dbg !171
  %ts25 = load i64, ptr %ts, align 8, !dbg !171
  %ss26 = load i64, ptr %ss, align 8, !dbg !171
  %als27 = load i64, ptr %als, align 8, !dbg !171
  %bw28 = load i64, ptr %bw, align 8, !dbg !171
  %a.ptr29 = inttoptr i64 %ns24 to ptr, !dbg !171
  %a.ptr30 = inttoptr i64 %ts25 to ptr, !dbg !171
  %a.ptr31 = inttoptr i64 %ss26 to ptr, !dbg !171
  %a.ptr32 = inttoptr i64 %als27 to ptr, !dbg !171
  %a.ptr33 = inttoptr i64 %bw28 to ptr, !dbg !171
  call void @add_field(ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), i64 2, i64 2, i64 16), !dbg !171
  %ns34 = load i64, ptr %ns, align 8, !dbg !173
  %ts35 = load i64, ptr %ts, align 8, !dbg !173
  %ss36 = load i64, ptr %ss, align 8, !dbg !173
  %als37 = load i64, ptr %als, align 8, !dbg !173
  %bw38 = load i64, ptr %bw, align 8, !dbg !173
  %a.ptr39 = inttoptr i64 %ns34 to ptr, !dbg !173
  %a.ptr40 = inttoptr i64 %ts35 to ptr, !dbg !173
  %a.ptr41 = inttoptr i64 %ss36 to ptr, !dbg !173
  %a.ptr42 = inttoptr i64 %als37 to ptr, !dbg !173
  %a.ptr43 = inttoptr i64 %bw38 to ptr, !dbg !173
  %call44 = call ptr @compute_layout(ptr %a.ptr39, ptr %a.ptr40, ptr %a.ptr41, ptr %a.ptr42, ptr %a.ptr43, ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 2 to ptr), i64 0, i1 false), !dbg !173
  %r.nat = ptrtoint ptr %call44 to i64, !dbg !173
  %lay = alloca i64, align 8, !dbg !173
  store i64 %r.nat, ptr %lay, align 8, !dbg !173
    #dbg_declare(ptr %lay, !162, !DIExpression(), !174)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !173
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !173
  %total_size = load i64, ptr %field, align 8, !dbg !173
  call void @assert_eq_i64(i64 %total_size, i64 7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %s.ptr45 = inttoptr i64 %r.nat to ptr, !dbg !173
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !173
  %alignment = load i64, ptr %field46, align 8, !dbg !173
  call void @assert_eq_i64(i64 %alignment, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %s.ptr47 = inttoptr i64 %r.nat to ptr, !dbg !173
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !173
  %fields = load i64, ptr %field48, align 8, !dbg !173
  %idx = call i64 @List.__index(i64 %fields, i64 0), !dbg !173
  %s.ptr49 = inttoptr i64 %idx to ptr, !dbg !173
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 3, !dbg !173
  %byte_offset = load i64, ptr %field50, align 8, !dbg !173
  call void @assert_eq_i64(i64 %byte_offset, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %s.ptr51 = inttoptr i64 %r.nat to ptr, !dbg !173
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !173
  %fields53 = load i64, ptr %field52, align 8, !dbg !173
  %idx54 = call i64 @List.__index(i64 %fields53, i64 1), !dbg !173
  %s.ptr55 = inttoptr i64 %idx54 to ptr, !dbg !173
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !173
  %byte_offset57 = load i64, ptr %field56, align 8, !dbg !173
  call void @assert_eq_i64(i64 %byte_offset57, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %s.ptr58 = inttoptr i64 %r.nat to ptr, !dbg !173
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 0, !dbg !173
  %fields60 = load i64, ptr %field59, align 8, !dbg !173
  %idx61 = call i64 @List.__index(i64 %fields60, i64 2), !dbg !173
  %s.ptr62 = inttoptr i64 %idx61 to ptr, !dbg !173
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !173
  %byte_offset64 = load i64, ptr %field63, align 8, !dbg !173
  call void @assert_eq_i64(i64 %byte_offset64, i64 5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %s.ptr65 = inttoptr i64 %r.nat to ptr, !dbg !173
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !173
  %fields67 = load i64, ptr %field66, align 8, !dbg !173
  %idx68 = call i64 @List.__index(i64 %fields67, i64 0), !dbg !173
  %s.ptr69 = inttoptr i64 %idx68 to ptr, !dbg !173
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 6, !dbg !173
  %padding_before = load i64, ptr %field70, align 8, !dbg !173
  call void @assert_eq_i64(i64 %padding_before, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %s.ptr71 = inttoptr i64 %r.nat to ptr, !dbg !173
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 0, !dbg !173
  %fields73 = load i64, ptr %field72, align 8, !dbg !173
  %idx74 = call i64 @List.__index(i64 %fields73, i64 1), !dbg !173
  %s.ptr75 = inttoptr i64 %idx74 to ptr, !dbg !173
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 6, !dbg !173
  %padding_before77 = load i64, ptr %field76, align 8, !dbg !173
  call void @assert_eq_i64(i64 %padding_before77, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %s.ptr78 = inttoptr i64 %r.nat to ptr, !dbg !173
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 0, !dbg !173
  %fields80 = load i64, ptr %field79, align 8, !dbg !173
  %idx81 = call i64 @List.__index(i64 %fields80, i64 2), !dbg !173
  %s.ptr82 = inttoptr i64 %idx81 to ptr, !dbg !173
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 6, !dbg !173
  %padding_before84 = load i64, ptr %field83, align 8, !dbg !173
  call void @assert_eq_i64(i64 %padding_before84, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %a.ptr85 = inttoptr i64 %r.nat to ptr, !dbg !173
  %call86 = call i1 @has_padding(ptr %a.ptr85), !dbg !173
  %p.nat = zext i1 %call86 to i64, !dbg !173
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !173
  %not = zext i1 %not.cmp to i64, !dbg !173
  %a.i1 = trunc i64 %not to i1, !dbg !173
  call void @assert_true(i1 %a.i1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !173
  ret void, !dbg !173
}

define internal void @test_natural_alignment_layout() !dbg !175 {
entry:
  %ns = alloca i64, align 8, !dbg !183
  %call = call i64 @List.new(), !dbg !183
  store i64 %call, ptr %ns, align 8, !dbg !183
    #dbg_declare(ptr %ns, !177, !DIExpression(), !184)
  %ts = alloca i64, align 8, !dbg !185
  %call1 = call i64 @List.new(), !dbg !185
  store i64 %call1, ptr %ts, align 8, !dbg !185
    #dbg_declare(ptr %ts, !178, !DIExpression(), !186)
  %ss = alloca i64, align 8, !dbg !187
  %call2 = call i64 @List.new(), !dbg !187
  store i64 %call2, ptr %ss, align 8, !dbg !187
    #dbg_declare(ptr %ss, !179, !DIExpression(), !188)
  %als = alloca i64, align 8, !dbg !189
  %call3 = call i64 @List.new(), !dbg !189
  store i64 %call3, ptr %als, align 8, !dbg !189
    #dbg_declare(ptr %als, !180, !DIExpression(), !190)
  %bw = alloca i64, align 8, !dbg !191
  %call4 = call i64 @List.new(), !dbg !191
  store i64 %call4, ptr %bw, align 8, !dbg !191
    #dbg_declare(ptr %bw, !181, !DIExpression(), !192)
  %ns5 = load i64, ptr %ns, align 8, !dbg !191
  %ts6 = load i64, ptr %ts, align 8, !dbg !191
  %ss7 = load i64, ptr %ss, align 8, !dbg !191
  %als8 = load i64, ptr %als, align 8, !dbg !191
  %bw9 = load i64, ptr %bw, align 8, !dbg !191
  %a.ptr = inttoptr i64 %ns5 to ptr, !dbg !191
  %a.ptr10 = inttoptr i64 %ts6 to ptr, !dbg !191
  %a.ptr11 = inttoptr i64 %ss7 to ptr, !dbg !191
  %a.ptr12 = inttoptr i64 %als8 to ptr, !dbg !191
  %a.ptr13 = inttoptr i64 %bw9 to ptr, !dbg !191
  call void @add_field(ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12, ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), i64 1, i64 1, i64 8), !dbg !191
  %ns14 = load i64, ptr %ns, align 8, !dbg !191
  %ts15 = load i64, ptr %ts, align 8, !dbg !191
  %ss16 = load i64, ptr %ss, align 8, !dbg !191
  %als17 = load i64, ptr %als, align 8, !dbg !191
  %bw18 = load i64, ptr %bw, align 8, !dbg !191
  %a.ptr19 = inttoptr i64 %ns14 to ptr, !dbg !191
  %a.ptr20 = inttoptr i64 %ts15 to ptr, !dbg !191
  %a.ptr21 = inttoptr i64 %ss16 to ptr, !dbg !191
  %a.ptr22 = inttoptr i64 %als17 to ptr, !dbg !191
  %a.ptr23 = inttoptr i64 %bw18 to ptr, !dbg !191
  call void @add_field(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), i64 4, i64 4, i64 32), !dbg !191
  %ns24 = load i64, ptr %ns, align 8, !dbg !191
  %ts25 = load i64, ptr %ts, align 8, !dbg !191
  %ss26 = load i64, ptr %ss, align 8, !dbg !191
  %als27 = load i64, ptr %als, align 8, !dbg !191
  %bw28 = load i64, ptr %bw, align 8, !dbg !191
  %a.ptr29 = inttoptr i64 %ns24 to ptr, !dbg !191
  %a.ptr30 = inttoptr i64 %ts25 to ptr, !dbg !191
  %a.ptr31 = inttoptr i64 %ss26 to ptr, !dbg !191
  %a.ptr32 = inttoptr i64 %als27 to ptr, !dbg !191
  %a.ptr33 = inttoptr i64 %bw28 to ptr, !dbg !191
  call void @add_field(ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), i64 2, i64 2, i64 16), !dbg !191
  %ns34 = load i64, ptr %ns, align 8, !dbg !193
  %ts35 = load i64, ptr %ts, align 8, !dbg !193
  %ss36 = load i64, ptr %ss, align 8, !dbg !193
  %als37 = load i64, ptr %als, align 8, !dbg !193
  %bw38 = load i64, ptr %bw, align 8, !dbg !193
  %a.ptr39 = inttoptr i64 %ns34 to ptr, !dbg !193
  %a.ptr40 = inttoptr i64 %ts35 to ptr, !dbg !193
  %a.ptr41 = inttoptr i64 %ss36 to ptr, !dbg !193
  %a.ptr42 = inttoptr i64 %als37 to ptr, !dbg !193
  %a.ptr43 = inttoptr i64 %bw38 to ptr, !dbg !193
  %call44 = call ptr @compute_layout(ptr %a.ptr39, ptr %a.ptr40, ptr %a.ptr41, ptr %a.ptr42, ptr %a.ptr43, ptr null, ptr inttoptr (i64 2 to ptr), i64 0, i1 false), !dbg !193
  %r.nat = ptrtoint ptr %call44 to i64, !dbg !193
  %lay = alloca i64, align 8, !dbg !193
  store i64 %r.nat, ptr %lay, align 8, !dbg !193
    #dbg_declare(ptr %lay, !182, !DIExpression(), !194)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !193
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !193
  %total_size = load i64, ptr %field, align 8, !dbg !193
  call void @assert_eq_i64(i64 %total_size, i64 12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %s.ptr45 = inttoptr i64 %r.nat to ptr, !dbg !193
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !193
  %alignment = load i64, ptr %field46, align 8, !dbg !193
  call void @assert_eq_i64(i64 %alignment, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %s.ptr47 = inttoptr i64 %r.nat to ptr, !dbg !193
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !193
  %fields = load i64, ptr %field48, align 8, !dbg !193
  %idx = call i64 @List.__index(i64 %fields, i64 0), !dbg !193
  %s.ptr49 = inttoptr i64 %idx to ptr, !dbg !193
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 3, !dbg !193
  %byte_offset = load i64, ptr %field50, align 8, !dbg !193
  call void @assert_eq_i64(i64 %byte_offset, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %s.ptr51 = inttoptr i64 %r.nat to ptr, !dbg !193
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !193
  %fields53 = load i64, ptr %field52, align 8, !dbg !193
  %idx54 = call i64 @List.__index(i64 %fields53, i64 0), !dbg !193
  %s.ptr55 = inttoptr i64 %idx54 to ptr, !dbg !193
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 6, !dbg !193
  %padding_before = load i64, ptr %field56, align 8, !dbg !193
  call void @assert_eq_i64(i64 %padding_before, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %s.ptr57 = inttoptr i64 %r.nat to ptr, !dbg !193
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !193
  %fields59 = load i64, ptr %field58, align 8, !dbg !193
  %idx60 = call i64 @List.__index(i64 %fields59, i64 1), !dbg !193
  %s.ptr61 = inttoptr i64 %idx60 to ptr, !dbg !193
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 3, !dbg !193
  %byte_offset63 = load i64, ptr %field62, align 8, !dbg !193
  call void @assert_eq_i64(i64 %byte_offset63, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %s.ptr64 = inttoptr i64 %r.nat to ptr, !dbg !193
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 0, !dbg !193
  %fields66 = load i64, ptr %field65, align 8, !dbg !193
  %idx67 = call i64 @List.__index(i64 %fields66, i64 1), !dbg !193
  %s.ptr68 = inttoptr i64 %idx67 to ptr, !dbg !193
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 6, !dbg !193
  %padding_before70 = load i64, ptr %field69, align 8, !dbg !193
  call void @assert_eq_i64(i64 %padding_before70, i64 3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %s.ptr71 = inttoptr i64 %r.nat to ptr, !dbg !193
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 0, !dbg !193
  %fields73 = load i64, ptr %field72, align 8, !dbg !193
  %idx74 = call i64 @List.__index(i64 %fields73, i64 2), !dbg !193
  %s.ptr75 = inttoptr i64 %idx74 to ptr, !dbg !193
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 3, !dbg !193
  %byte_offset77 = load i64, ptr %field76, align 8, !dbg !193
  call void @assert_eq_i64(i64 %byte_offset77, i64 8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %a.ptr78 = inttoptr i64 %r.nat to ptr, !dbg !193
  %call79 = call i1 @has_padding(ptr %a.ptr78), !dbg !193
  %p.nat = zext i1 %call79 to i64, !dbg !193
  %a.i1 = trunc i64 %p.nat to i1, !dbg !193
  call void @assert_true(i1 %a.i1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !193
  ret void, !dbg !193
}

define internal void @test_custom_alignment() !dbg !195 {
entry:
  %ns = alloca i64, align 8, !dbg !209
  %call = call i64 @List.new(), !dbg !209
  store i64 %call, ptr %ns, align 8, !dbg !209
    #dbg_declare(ptr %ns, !197, !DIExpression(), !210)
  %ts = alloca i64, align 8, !dbg !211
  %call1 = call i64 @List.new(), !dbg !211
  store i64 %call1, ptr %ts, align 8, !dbg !211
    #dbg_declare(ptr %ts, !198, !DIExpression(), !212)
  %ss = alloca i64, align 8, !dbg !213
  %call2 = call i64 @List.new(), !dbg !213
  store i64 %call2, ptr %ss, align 8, !dbg !213
    #dbg_declare(ptr %ss, !199, !DIExpression(), !214)
  %als = alloca i64, align 8, !dbg !215
  %call3 = call i64 @List.new(), !dbg !215
  store i64 %call3, ptr %als, align 8, !dbg !215
    #dbg_declare(ptr %als, !200, !DIExpression(), !216)
  %bw = alloca i64, align 8, !dbg !217
  %call4 = call i64 @List.new(), !dbg !217
  store i64 %call4, ptr %bw, align 8, !dbg !217
    #dbg_declare(ptr %bw, !201, !DIExpression(), !218)
  %ns5 = load i64, ptr %ns, align 8, !dbg !217
  %ts6 = load i64, ptr %ts, align 8, !dbg !217
  %ss7 = load i64, ptr %ss, align 8, !dbg !217
  %als8 = load i64, ptr %als, align 8, !dbg !217
  %bw9 = load i64, ptr %bw, align 8, !dbg !217
  %a.ptr = inttoptr i64 %ns5 to ptr, !dbg !217
  %a.ptr10 = inttoptr i64 %ts6 to ptr, !dbg !217
  %a.ptr11 = inttoptr i64 %ss7 to ptr, !dbg !217
  %a.ptr12 = inttoptr i64 %als8 to ptr, !dbg !217
  %a.ptr13 = inttoptr i64 %bw9 to ptr, !dbg !217
  call void @add_field(ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12, ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), i64 1, i64 1, i64 8), !dbg !217
  %ns14 = load i64, ptr %ns, align 8, !dbg !217
  %ts15 = load i64, ptr %ts, align 8, !dbg !217
  %ss16 = load i64, ptr %ss, align 8, !dbg !217
  %als17 = load i64, ptr %als, align 8, !dbg !217
  %bw18 = load i64, ptr %bw, align 8, !dbg !217
  %a.ptr19 = inttoptr i64 %ns14 to ptr, !dbg !217
  %a.ptr20 = inttoptr i64 %ts15 to ptr, !dbg !217
  %a.ptr21 = inttoptr i64 %ss16 to ptr, !dbg !217
  %a.ptr22 = inttoptr i64 %als17 to ptr, !dbg !217
  %a.ptr23 = inttoptr i64 %bw18 to ptr, !dbg !217
  call void @add_field(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), i64 2, i64 2, i64 16), !dbg !217
  %ns24 = load i64, ptr %ns, align 8, !dbg !219
  %ts25 = load i64, ptr %ts, align 8, !dbg !219
  %ss26 = load i64, ptr %ss, align 8, !dbg !219
  %als27 = load i64, ptr %als, align 8, !dbg !219
  %bw28 = load i64, ptr %bw, align 8, !dbg !219
  %a.ptr29 = inttoptr i64 %ns24 to ptr, !dbg !219
  %a.ptr30 = inttoptr i64 %ts25 to ptr, !dbg !219
  %a.ptr31 = inttoptr i64 %ss26 to ptr, !dbg !219
  %a.ptr32 = inttoptr i64 %als27 to ptr, !dbg !219
  %a.ptr33 = inttoptr i64 %bw28 to ptr, !dbg !219
  %call34 = call ptr @compute_layout(ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33, ptr null, ptr inttoptr (i64 2 to ptr), i64 8, i1 false), !dbg !219
  %r.nat = ptrtoint ptr %call34 to i64, !dbg !219
  %lay = alloca i64, align 8, !dbg !219
  store i64 %r.nat, ptr %lay, align 8, !dbg !219
    #dbg_declare(ptr %lay, !202, !DIExpression(), !220)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !219
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !219
  %fields = load i64, ptr %field, align 8, !dbg !219
  %idx = call i64 @List.__index(i64 %fields, i64 0), !dbg !219
  %s.ptr35 = inttoptr i64 %idx to ptr, !dbg !219
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !219
  %byte_offset = load i64, ptr %field36, align 8, !dbg !219
  call void @assert_eq_i64(i64 %byte_offset, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !219
  %s.ptr37 = inttoptr i64 %r.nat to ptr, !dbg !219
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !219
  %fields39 = load i64, ptr %field38, align 8, !dbg !219
  %idx40 = call i64 @List.__index(i64 %fields39, i64 1), !dbg !219
  %s.ptr41 = inttoptr i64 %idx40 to ptr, !dbg !219
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !219
  %byte_offset43 = load i64, ptr %field42, align 8, !dbg !219
  call void @assert_eq_i64(i64 %byte_offset43, i64 2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !219
  %s.ptr44 = inttoptr i64 %r.nat to ptr, !dbg !219
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !219
  %alignment = load i64, ptr %field45, align 8, !dbg !219
  call void @assert_eq_i64(i64 %alignment, i64 8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !219
  %s.ptr46 = inttoptr i64 %r.nat to ptr, !dbg !219
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 1, !dbg !219
  %total_size = load i64, ptr %field47, align 8, !dbg !219
  call void @assert_eq_i64(i64 %total_size, i64 8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !219
  %ns2 = alloca i64, align 8, !dbg !221
  %call48 = call i64 @List.new(), !dbg !221
  store i64 %call48, ptr %ns2, align 8, !dbg !221
    #dbg_declare(ptr %ns2, !203, !DIExpression(), !222)
  %ts2 = alloca i64, align 8, !dbg !223
  %call49 = call i64 @List.new(), !dbg !223
  store i64 %call49, ptr %ts2, align 8, !dbg !223
    #dbg_declare(ptr %ts2, !204, !DIExpression(), !224)
  %ss2 = alloca i64, align 8, !dbg !225
  %call50 = call i64 @List.new(), !dbg !225
  store i64 %call50, ptr %ss2, align 8, !dbg !225
    #dbg_declare(ptr %ss2, !205, !DIExpression(), !226)
  %als2 = alloca i64, align 8, !dbg !227
  %call51 = call i64 @List.new(), !dbg !227
  store i64 %call51, ptr %als2, align 8, !dbg !227
    #dbg_declare(ptr %als2, !206, !DIExpression(), !228)
  %bw2 = alloca i64, align 8, !dbg !229
  %call52 = call i64 @List.new(), !dbg !229
  store i64 %call52, ptr %bw2, align 8, !dbg !229
    #dbg_declare(ptr %bw2, !207, !DIExpression(), !230)
  %ns253 = load i64, ptr %ns2, align 8, !dbg !229
  %ts254 = load i64, ptr %ts2, align 8, !dbg !229
  %ss255 = load i64, ptr %ss2, align 8, !dbg !229
  %als256 = load i64, ptr %als2, align 8, !dbg !229
  %bw257 = load i64, ptr %bw2, align 8, !dbg !229
  %a.ptr58 = inttoptr i64 %ns253 to ptr, !dbg !229
  %a.ptr59 = inttoptr i64 %ts254 to ptr, !dbg !229
  %a.ptr60 = inttoptr i64 %ss255 to ptr, !dbg !229
  %a.ptr61 = inttoptr i64 %als256 to ptr, !dbg !229
  %a.ptr62 = inttoptr i64 %bw257 to ptr, !dbg !229
  call void @add_field(ptr %a.ptr58, ptr %a.ptr59, ptr %a.ptr60, ptr %a.ptr61, ptr %a.ptr62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), i64 1, i64 1, i64 8), !dbg !229
  %ns263 = load i64, ptr %ns2, align 8, !dbg !229
  %ts264 = load i64, ptr %ts2, align 8, !dbg !229
  %ss265 = load i64, ptr %ss2, align 8, !dbg !229
  %als266 = load i64, ptr %als2, align 8, !dbg !229
  %bw267 = load i64, ptr %bw2, align 8, !dbg !229
  %a.ptr68 = inttoptr i64 %ns263 to ptr, !dbg !229
  %a.ptr69 = inttoptr i64 %ts264 to ptr, !dbg !229
  %a.ptr70 = inttoptr i64 %ss265 to ptr, !dbg !229
  %a.ptr71 = inttoptr i64 %als266 to ptr, !dbg !229
  %a.ptr72 = inttoptr i64 %bw267 to ptr, !dbg !229
  call void @add_field(ptr %a.ptr68, ptr %a.ptr69, ptr %a.ptr70, ptr %a.ptr71, ptr %a.ptr72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), i64 2, i64 2, i64 16), !dbg !229
  %ns273 = load i64, ptr %ns2, align 8, !dbg !229
  %ts274 = load i64, ptr %ts2, align 8, !dbg !229
  %ss275 = load i64, ptr %ss2, align 8, !dbg !229
  %als276 = load i64, ptr %als2, align 8, !dbg !229
  %bw277 = load i64, ptr %bw2, align 8, !dbg !229
  %a.ptr78 = inttoptr i64 %ns273 to ptr, !dbg !229
  %a.ptr79 = inttoptr i64 %ts274 to ptr, !dbg !229
  %a.ptr80 = inttoptr i64 %ss275 to ptr, !dbg !229
  %a.ptr81 = inttoptr i64 %als276 to ptr, !dbg !229
  %a.ptr82 = inttoptr i64 %bw277 to ptr, !dbg !229
  call void @add_field(ptr %a.ptr78, ptr %a.ptr79, ptr %a.ptr80, ptr %a.ptr81, ptr %a.ptr82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), i64 1, i64 1, i64 8), !dbg !229
  %ns283 = load i64, ptr %ns2, align 8, !dbg !231
  %ts284 = load i64, ptr %ts2, align 8, !dbg !231
  %ss285 = load i64, ptr %ss2, align 8, !dbg !231
  %als286 = load i64, ptr %als2, align 8, !dbg !231
  %bw287 = load i64, ptr %bw2, align 8, !dbg !231
  %a.ptr88 = inttoptr i64 %ns283 to ptr, !dbg !231
  %a.ptr89 = inttoptr i64 %ts284 to ptr, !dbg !231
  %a.ptr90 = inttoptr i64 %ss285 to ptr, !dbg !231
  %a.ptr91 = inttoptr i64 %als286 to ptr, !dbg !231
  %a.ptr92 = inttoptr i64 %bw287 to ptr, !dbg !231
  %call93 = call ptr @compute_layout(ptr %a.ptr88, ptr %a.ptr89, ptr %a.ptr90, ptr %a.ptr91, ptr %a.ptr92, ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 2 to ptr), i64 4, i1 false), !dbg !231
  %r.nat94 = ptrtoint ptr %call93 to i64, !dbg !231
  %lay2 = alloca i64, align 8, !dbg !231
  store i64 %r.nat94, ptr %lay2, align 8, !dbg !231
    #dbg_declare(ptr %lay2, !208, !DIExpression(), !232)
  %s.ptr95 = inttoptr i64 %r.nat94 to ptr, !dbg !231
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 0, !dbg !231
  %fields97 = load i64, ptr %field96, align 8, !dbg !231
  %idx98 = call i64 @List.__index(i64 %fields97, i64 0), !dbg !231
  %s.ptr99 = inttoptr i64 %idx98 to ptr, !dbg !231
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 3, !dbg !231
  %byte_offset101 = load i64, ptr %field100, align 8, !dbg !231
  call void @assert_eq_i64(i64 %byte_offset101, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !231
  %s.ptr102 = inttoptr i64 %r.nat94 to ptr, !dbg !231
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !231
  %fields104 = load i64, ptr %field103, align 8, !dbg !231
  %idx105 = call i64 @List.__index(i64 %fields104, i64 1), !dbg !231
  %s.ptr106 = inttoptr i64 %idx105 to ptr, !dbg !231
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 3, !dbg !231
  %byte_offset108 = load i64, ptr %field107, align 8, !dbg !231
  call void @assert_eq_i64(i64 %byte_offset108, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !231
  %s.ptr109 = inttoptr i64 %r.nat94 to ptr, !dbg !231
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 0, !dbg !231
  %fields111 = load i64, ptr %field110, align 8, !dbg !231
  %idx112 = call i64 @List.__index(i64 %fields111, i64 2), !dbg !231
  %s.ptr113 = inttoptr i64 %idx112 to ptr, !dbg !231
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 3, !dbg !231
  %byte_offset115 = load i64, ptr %field114, align 8, !dbg !231
  call void @assert_eq_i64(i64 %byte_offset115, i64 3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !231
  %s.ptr116 = inttoptr i64 %r.nat94 to ptr, !dbg !231
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 1, !dbg !231
  %total_size118 = load i64, ptr %field117, align 8, !dbg !231
  call void @assert_eq_i64(i64 %total_size118, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !231
  %s.ptr119 = inttoptr i64 %r.nat94 to ptr, !dbg !231
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 2, !dbg !231
  %alignment121 = load i64, ptr %field120, align 8, !dbg !231
  call void @assert_eq_i64(i64 %alignment121, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !231
  ret void, !dbg !231
}

define internal void @test_size_assertion() !dbg !233 {
entry:
  %l1 = alloca ptr, align 8, !dbg !238
  %call = call ptr @StructLayout.with_size_assert(ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 2 to ptr), i1 false, i64 7), !dbg !238
  %r.nat = ptrtoint ptr %call to i64, !dbg !238
  store i64 %r.nat, ptr %l1, align 8, !dbg !238
    #dbg_declare(ptr %l1, !235, !DIExpression(), !239)
  %l11 = load ptr, ptr %l1, align 8, !dbg !240
  %v.i64 = ptrtoint ptr %l11 to i64, !dbg !240
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !240
  store i64 7, ptr %field, align 8, !dbg !240
  %l12 = load ptr, ptr %l1, align 8, !dbg !240
  %v.i643 = ptrtoint ptr %l12 to i64, !dbg !240
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !240
  %call4 = call i1 @validate_size_assertion(ptr %a.ptr), !dbg !240
  %p.nat = zext i1 %call4 to i64, !dbg !240
  %a.i1 = trunc i64 %p.nat to i1, !dbg !240
  call void @assert_true(i1 %a.i1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !240
  %l2 = alloca ptr, align 8, !dbg !241
  %call5 = call ptr @StructLayout.with_size_assert(ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 2 to ptr), i1 false, i64 8), !dbg !241
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !241
  store i64 %r.nat6, ptr %l2, align 8, !dbg !241
    #dbg_declare(ptr %l2, !236, !DIExpression(), !242)
  %l27 = load ptr, ptr %l2, align 8, !dbg !243
  %v.i648 = ptrtoint ptr %l27 to i64, !dbg !243
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !243
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !243
  store i64 7, ptr %field10, align 8, !dbg !243
  %l211 = load ptr, ptr %l2, align 8, !dbg !243
  %v.i6412 = ptrtoint ptr %l211 to i64, !dbg !243
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !243
  %call14 = call i1 @validate_size_assertion(ptr %a.ptr13), !dbg !243
  %p.nat15 = zext i1 %call14 to i64, !dbg !243
  %not.cmp = icmp eq i64 %p.nat15, 0, !dbg !243
  %not = zext i1 %not.cmp to i64, !dbg !243
  %a.i116 = trunc i64 %not to i1, !dbg !243
  call void @assert_true(i1 %a.i116, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !243
  %l3 = alloca ptr, align 8, !dbg !244
  %call17 = call ptr @StructLayout.new(ptr null, ptr inttoptr (i64 2 to ptr), i1 false), !dbg !244
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !244
  store i64 %r.nat18, ptr %l3, align 8, !dbg !244
    #dbg_declare(ptr %l3, !237, !DIExpression(), !245)
  %l319 = load ptr, ptr %l3, align 8, !dbg !246
  %v.i6420 = ptrtoint ptr %l319 to i64, !dbg !246
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !246
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !246
  store i64 42, ptr %field22, align 8, !dbg !246
  %l323 = load ptr, ptr %l3, align 8, !dbg !246
  %v.i6424 = ptrtoint ptr %l323 to i64, !dbg !246
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !246
  %call26 = call i1 @validate_size_assertion(ptr %a.ptr25), !dbg !246
  %p.nat27 = zext i1 %call26 to i64, !dbg !246
  %a.i128 = trunc i64 %p.nat27 to i1, !dbg !246
  call void @assert_true(i1 %a.i128, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !246
  ret void, !dbg !246
}

define internal void @test_endian_swap() !dbg !247 {
entry:
  %call = call i1 @needs_swap(ptr null, ptr null), !dbg !246
  %p.nat = zext i1 %call to i64, !dbg !246
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !246
  %not = zext i1 %not.cmp to i64, !dbg !246
  %a.i1 = trunc i64 %not to i1, !dbg !246
  call void @assert_true(i1 %a.i1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %call1 = call i1 @needs_swap(ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 1 to ptr)), !dbg !246
  %p.nat2 = zext i1 %call1 to i64, !dbg !246
  %not.cmp3 = icmp eq i64 %p.nat2, 0, !dbg !246
  %not4 = zext i1 %not.cmp3 to i64, !dbg !246
  %a.i15 = trunc i64 %not4 to i1, !dbg !246
  call void @assert_true(i1 %a.i15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %call6 = call i1 @needs_swap(ptr null, ptr inttoptr (i64 1 to ptr)), !dbg !246
  %p.nat7 = zext i1 %call6 to i64, !dbg !246
  %a.i18 = trunc i64 %p.nat7 to i1, !dbg !246
  call void @assert_true(i1 %a.i18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %call9 = call i1 @needs_swap(ptr inttoptr (i64 1 to ptr), ptr null), !dbg !246
  %p.nat10 = zext i1 %call9 to i64, !dbg !246
  %a.i111 = trunc i64 %p.nat10 to i1, !dbg !246
  call void @assert_true(i1 %a.i111, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %call12 = call i1 @needs_swap(ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 1 to ptr)), !dbg !246
  %p.nat13 = zext i1 %call12 to i64, !dbg !246
  %not.cmp14 = icmp eq i64 %p.nat13, 0, !dbg !246
  %not15 = zext i1 %not.cmp14 to i64, !dbg !246
  %a.i116 = trunc i64 %not15 to i1, !dbg !246
  call void @assert_true(i1 %a.i116, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %call17 = call i1 @needs_swap(ptr null, ptr inttoptr (i64 2 to ptr)), !dbg !246
  %p.nat18 = zext i1 %call17 to i64, !dbg !246
  %not.cmp19 = icmp eq i64 %p.nat18, 0, !dbg !246
  %not20 = zext i1 %not.cmp19 to i64, !dbg !246
  %a.i121 = trunc i64 %not20 to i1, !dbg !246
  call void @assert_true(i1 %a.i121, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr)), !dbg !246
  %call22 = call i1 @needs_swap(ptr inttoptr (i64 2 to ptr), ptr inttoptr (i64 2 to ptr)), !dbg !246
  %p.nat23 = zext i1 %call22 to i64, !dbg !246
  %not.cmp24 = icmp eq i64 %p.nat23, 0, !dbg !246
  %not25 = zext i1 %not.cmp24 to i64, !dbg !246
  %a.i126 = trunc i64 %not25 to i1, !dbg !246
  call void @assert_true(i1 %a.i126, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr)), !dbg !246
  ret void, !dbg !246
}

define internal void @test_validation() !dbg !248 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !255
  store i64 0, ptr %field, align 8, !dbg !255
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !255
  store i64 0, ptr %field1, align 8, !dbg !255
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !255
  store i64 0, ptr %field2, align 8, !dbg !255
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !255
  store i64 1, ptr %field3, align 8, !dbg !255
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !255
  store i64 1, ptr %field4, align 8, !dbg !255
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !255
  store i64 0, ptr %field5, align 8, !dbg !255
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !255
  store i64 0, ptr %field6, align 8, !dbg !255
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !255
  store i64 0, ptr %field7, align 8, !dbg !255
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !255
  %in1 = alloca i64, align 8, !dbg !255
  store i64 %struct.i64, ptr %in1, align 8, !dbg !255
    #dbg_declare(ptr %in1, !250, !DIExpression(), !256)
  %a.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !255
  %call = call ptr @validate_layout_annotations(ptr %a.ptr), !dbg !255
  %r.nat = ptrtoint ptr %call to i64, !dbg !255
  %call8 = call i64 @List.len(i64 %r.nat), !dbg !255
  %gt = icmp sgt i64 %call8, 0, !dbg !255
  %gt.i64 = zext i1 %gt to i64, !dbg !255
  %a.i1 = trunc i64 %gt.i64 to i1, !dbg !255
  call void @assert_true(i1 %a.i1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr)), !dbg !255
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !257
  store i64 0, ptr %field10, align 8, !dbg !257
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !257
  store i64 1, ptr %field11, align 8, !dbg !257
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 2, !dbg !257
  store i64 3, ptr %field12, align 8, !dbg !257
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 3, !dbg !257
  store i64 0, ptr %field13, align 8, !dbg !257
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 4, !dbg !257
  store i64 0, ptr %field14, align 8, !dbg !257
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 5, !dbg !257
  store i64 0, ptr %field15, align 8, !dbg !257
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 6, !dbg !257
  store i64 0, ptr %field16, align 8, !dbg !257
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct9, i32 0, i32 7, !dbg !257
  store i64 0, ptr %field17, align 8, !dbg !257
  %struct.i6418 = ptrtoint ptr %struct9 to i64, !dbg !257
  %in2 = alloca i64, align 8, !dbg !257
  store i64 %struct.i6418, ptr %in2, align 8, !dbg !257
    #dbg_declare(ptr %in2, !251, !DIExpression(), !258)
  %a.ptr19 = inttoptr i64 %struct.i6418 to ptr, !dbg !257
  %call20 = call ptr @validate_layout_annotations(ptr %a.ptr19), !dbg !257
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !257
  %call22 = call i64 @List.len(i64 %r.nat21), !dbg !257
  %gt23 = icmp sgt i64 %call22, 0, !dbg !257
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !257
  %a.i125 = trunc i64 %gt.i6424 to i1, !dbg !257
  call void @assert_true(i1 %a.i125, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr)), !dbg !257
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !259
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !259
  store i64 0, ptr %field27, align 8, !dbg !259
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !259
  store i64 0, ptr %field28, align 8, !dbg !259
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !259
  store i64 0, ptr %field29, align 8, !dbg !259
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !259
  store i64 0, ptr %field30, align 8, !dbg !259
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 4, !dbg !259
  store i64 0, ptr %field31, align 8, !dbg !259
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 5, !dbg !259
  store i64 1, ptr %field32, align 8, !dbg !259
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 6, !dbg !259
  store i64 16, ptr %field33, align 8, !dbg !259
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 7, !dbg !259
  store i64 12, ptr %field34, align 8, !dbg !259
  %struct.i6435 = ptrtoint ptr %struct26 to i64, !dbg !259
  %in3 = alloca i64, align 8, !dbg !259
  store i64 %struct.i6435, ptr %in3, align 8, !dbg !259
    #dbg_declare(ptr %in3, !252, !DIExpression(), !260)
  %a.ptr36 = inttoptr i64 %struct.i6435 to ptr, !dbg !259
  %call37 = call ptr @validate_layout_annotations(ptr %a.ptr36), !dbg !259
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !259
  %call39 = call i64 @List.len(i64 %r.nat38), !dbg !259
  %gt40 = icmp sgt i64 %call39, 0, !dbg !259
  %gt.i6441 = zext i1 %gt40 to i64, !dbg !259
  %a.i142 = trunc i64 %gt.i6441 to i1, !dbg !259
  call void @assert_true(i1 %a.i142, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr)), !dbg !259
  %struct43 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 0, !dbg !261
  store i64 1, ptr %field44, align 8, !dbg !261
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 1, !dbg !261
  store i64 1, ptr %field45, align 8, !dbg !261
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 2, !dbg !261
  store i64 8, ptr %field46, align 8, !dbg !261
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 3, !dbg !261
  store i64 0, ptr %field47, align 8, !dbg !261
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 4, !dbg !261
  store i64 0, ptr %field48, align 8, !dbg !261
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 5, !dbg !261
  store i64 0, ptr %field49, align 8, !dbg !261
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 6, !dbg !261
  store i64 0, ptr %field50, align 8, !dbg !261
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct43, i32 0, i32 7, !dbg !261
  store i64 0, ptr %field51, align 8, !dbg !261
  %struct.i6452 = ptrtoint ptr %struct43 to i64, !dbg !261
  %in4 = alloca i64, align 8, !dbg !261
  store i64 %struct.i6452, ptr %in4, align 8, !dbg !261
    #dbg_declare(ptr %in4, !253, !DIExpression(), !262)
  %a.ptr53 = inttoptr i64 %struct.i6452 to ptr, !dbg !261
  %call54 = call ptr @validate_layout_annotations(ptr %a.ptr53), !dbg !261
  %r.nat55 = ptrtoint ptr %call54 to i64, !dbg !261
  %call56 = call i64 @List.len(i64 %r.nat55), !dbg !261
  %eq = icmp eq i64 %call56, 0, !dbg !261
  %eq.i64 = zext i1 %eq to i64, !dbg !261
  %a.i157 = trunc i64 %eq.i64 to i1, !dbg !261
  call void @assert_true(i1 %a.i157, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr)), !dbg !261
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !263
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !263
  store i64 0, ptr %field59, align 8, !dbg !263
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !263
  store i64 0, ptr %field60, align 8, !dbg !263
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 2, !dbg !263
  store i64 0, ptr %field61, align 8, !dbg !263
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 3, !dbg !263
  store i64 0, ptr %field62, align 8, !dbg !263
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 4, !dbg !263
  store i64 0, ptr %field63, align 8, !dbg !263
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 5, !dbg !263
  store i64 0, ptr %field64, align 8, !dbg !263
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 6, !dbg !263
  store i64 0, ptr %field65, align 8, !dbg !263
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 7, !dbg !263
  store i64 0, ptr %field66, align 8, !dbg !263
  %struct.i6467 = ptrtoint ptr %struct58 to i64, !dbg !263
  %in5 = alloca i64, align 8, !dbg !263
  store i64 %struct.i6467, ptr %in5, align 8, !dbg !263
    #dbg_declare(ptr %in5, !254, !DIExpression(), !264)
  %a.ptr68 = inttoptr i64 %struct.i6467 to ptr, !dbg !263
  %call69 = call ptr @validate_layout_annotations(ptr %a.ptr68), !dbg !263
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !263
  %call71 = call i64 @List.len(i64 %r.nat70), !dbg !263
  %eq72 = icmp eq i64 %call71, 0, !dbg !263
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !263
  %a.i174 = trunc i64 %eq.i6473 to i1, !dbg !263
  call void @assert_true(i1 %a.i174, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr)), !dbg !263
  ret void, !dbg !263
}

define internal void @test_field_offset_lookup() !dbg !265 {
entry:
  %ns = alloca i64, align 8, !dbg !273
  %call = call i64 @List.new(), !dbg !273
  store i64 %call, ptr %ns, align 8, !dbg !273
    #dbg_declare(ptr %ns, !267, !DIExpression(), !274)
  %ts = alloca i64, align 8, !dbg !275
  %call1 = call i64 @List.new(), !dbg !275
  store i64 %call1, ptr %ts, align 8, !dbg !275
    #dbg_declare(ptr %ts, !268, !DIExpression(), !276)
  %ss = alloca i64, align 8, !dbg !277
  %call2 = call i64 @List.new(), !dbg !277
  store i64 %call2, ptr %ss, align 8, !dbg !277
    #dbg_declare(ptr %ss, !269, !DIExpression(), !278)
  %als = alloca i64, align 8, !dbg !279
  %call3 = call i64 @List.new(), !dbg !279
  store i64 %call3, ptr %als, align 8, !dbg !279
    #dbg_declare(ptr %als, !270, !DIExpression(), !280)
  %bw = alloca i64, align 8, !dbg !281
  %call4 = call i64 @List.new(), !dbg !281
  store i64 %call4, ptr %bw, align 8, !dbg !281
    #dbg_declare(ptr %bw, !271, !DIExpression(), !282)
  %ns5 = load i64, ptr %ns, align 8, !dbg !281
  %ts6 = load i64, ptr %ts, align 8, !dbg !281
  %ss7 = load i64, ptr %ss, align 8, !dbg !281
  %als8 = load i64, ptr %als, align 8, !dbg !281
  %bw9 = load i64, ptr %bw, align 8, !dbg !281
  %a.ptr = inttoptr i64 %ns5 to ptr, !dbg !281
  %a.ptr10 = inttoptr i64 %ts6 to ptr, !dbg !281
  %a.ptr11 = inttoptr i64 %ss7 to ptr, !dbg !281
  %a.ptr12 = inttoptr i64 %als8 to ptr, !dbg !281
  %a.ptr13 = inttoptr i64 %bw9 to ptr, !dbg !281
  call void @add_field(ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12, ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr), i64 4, i64 4, i64 32), !dbg !281
  %ns14 = load i64, ptr %ns, align 8, !dbg !281
  %ts15 = load i64, ptr %ts, align 8, !dbg !281
  %ss16 = load i64, ptr %ss, align 8, !dbg !281
  %als17 = load i64, ptr %als, align 8, !dbg !281
  %bw18 = load i64, ptr %bw, align 8, !dbg !281
  %a.ptr19 = inttoptr i64 %ns14 to ptr, !dbg !281
  %a.ptr20 = inttoptr i64 %ts15 to ptr, !dbg !281
  %a.ptr21 = inttoptr i64 %ss16 to ptr, !dbg !281
  %a.ptr22 = inttoptr i64 %als17 to ptr, !dbg !281
  %a.ptr23 = inttoptr i64 %bw18 to ptr, !dbg !281
  call void @add_field(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr), i64 8, i64 8, i64 64), !dbg !281
  %ns24 = load i64, ptr %ns, align 8, !dbg !283
  %ts25 = load i64, ptr %ts, align 8, !dbg !283
  %ss26 = load i64, ptr %ss, align 8, !dbg !283
  %als27 = load i64, ptr %als, align 8, !dbg !283
  %bw28 = load i64, ptr %bw, align 8, !dbg !283
  %a.ptr29 = inttoptr i64 %ns24 to ptr, !dbg !283
  %a.ptr30 = inttoptr i64 %ts25 to ptr, !dbg !283
  %a.ptr31 = inttoptr i64 %ss26 to ptr, !dbg !283
  %a.ptr32 = inttoptr i64 %als27 to ptr, !dbg !283
  %a.ptr33 = inttoptr i64 %bw28 to ptr, !dbg !283
  %call34 = call ptr @compute_layout(ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33, ptr null, ptr inttoptr (i64 2 to ptr), i64 0, i1 false), !dbg !283
  %r.nat = ptrtoint ptr %call34 to i64, !dbg !283
  %lay = alloca i64, align 8, !dbg !283
  store i64 %r.nat, ptr %lay, align 8, !dbg !283
    #dbg_declare(ptr %lay, !272, !DIExpression(), !284)
  %a.ptr35 = inttoptr i64 %r.nat to ptr, !dbg !283
  %call36 = call i64 @field_offset(ptr %a.ptr35, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr)), !dbg !283
  call void @assert_eq_i64(i64 %call36, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr)), !dbg !283
  %a.ptr37 = inttoptr i64 %r.nat to ptr, !dbg !283
  %call38 = call i64 @field_offset(ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr)), !dbg !283
  call void @assert_eq_i64(i64 %call38, i64 8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr)), !dbg !283
  %a.ptr39 = inttoptr i64 %r.nat to ptr, !dbg !283
  %call40 = call i64 @field_offset(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr)), !dbg !283
  call void @assert_eq_i64(i64 %call40, i64 -1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64) to ptr)), !dbg !283
  ret void, !dbg !283
}

define internal void @test_swap_collection() !dbg !285 {
entry:
  %ns = alloca i64, align 8, !dbg !294
  %call = call i64 @List.new(), !dbg !294
  store i64 %call, ptr %ns, align 8, !dbg !294
    #dbg_declare(ptr %ns, !287, !DIExpression(), !295)
  %ts = alloca i64, align 8, !dbg !296
  %call1 = call i64 @List.new(), !dbg !296
  store i64 %call1, ptr %ts, align 8, !dbg !296
    #dbg_declare(ptr %ts, !288, !DIExpression(), !297)
  %ss = alloca i64, align 8, !dbg !298
  %call2 = call i64 @List.new(), !dbg !298
  store i64 %call2, ptr %ss, align 8, !dbg !298
    #dbg_declare(ptr %ss, !289, !DIExpression(), !299)
  %als = alloca i64, align 8, !dbg !300
  %call3 = call i64 @List.new(), !dbg !300
  store i64 %call3, ptr %als, align 8, !dbg !300
    #dbg_declare(ptr %als, !290, !DIExpression(), !301)
  %bw = alloca i64, align 8, !dbg !302
  %call4 = call i64 @List.new(), !dbg !302
  store i64 %call4, ptr %bw, align 8, !dbg !302
    #dbg_declare(ptr %bw, !291, !DIExpression(), !303)
  %ns5 = load i64, ptr %ns, align 8, !dbg !302
  %ts6 = load i64, ptr %ts, align 8, !dbg !302
  %ss7 = load i64, ptr %ss, align 8, !dbg !302
  %als8 = load i64, ptr %als, align 8, !dbg !302
  %bw9 = load i64, ptr %bw, align 8, !dbg !302
  %a.ptr = inttoptr i64 %ns5 to ptr, !dbg !302
  %a.ptr10 = inttoptr i64 %ts6 to ptr, !dbg !302
  %a.ptr11 = inttoptr i64 %ss7 to ptr, !dbg !302
  %a.ptr12 = inttoptr i64 %als8 to ptr, !dbg !302
  %a.ptr13 = inttoptr i64 %bw9 to ptr, !dbg !302
  call void @add_field(ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12, ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr), i64 1, i64 1, i64 8), !dbg !302
  %ns14 = load i64, ptr %ns, align 8, !dbg !302
  %ts15 = load i64, ptr %ts, align 8, !dbg !302
  %ss16 = load i64, ptr %ss, align 8, !dbg !302
  %als17 = load i64, ptr %als, align 8, !dbg !302
  %bw18 = load i64, ptr %bw, align 8, !dbg !302
  %a.ptr19 = inttoptr i64 %ns14 to ptr, !dbg !302
  %a.ptr20 = inttoptr i64 %ts15 to ptr, !dbg !302
  %a.ptr21 = inttoptr i64 %ss16 to ptr, !dbg !302
  %a.ptr22 = inttoptr i64 %als17 to ptr, !dbg !302
  %a.ptr23 = inttoptr i64 %bw18 to ptr, !dbg !302
  call void @add_field(ptr %a.ptr19, ptr %a.ptr20, ptr %a.ptr21, ptr %a.ptr22, ptr %a.ptr23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64) to ptr), i64 4, i64 4, i64 32), !dbg !302
  %ns24 = load i64, ptr %ns, align 8, !dbg !304
  %ts25 = load i64, ptr %ts, align 8, !dbg !304
  %ss26 = load i64, ptr %ss, align 8, !dbg !304
  %als27 = load i64, ptr %als, align 8, !dbg !304
  %bw28 = load i64, ptr %bw, align 8, !dbg !304
  %a.ptr29 = inttoptr i64 %ns24 to ptr, !dbg !304
  %a.ptr30 = inttoptr i64 %ts25 to ptr, !dbg !304
  %a.ptr31 = inttoptr i64 %ss26 to ptr, !dbg !304
  %a.ptr32 = inttoptr i64 %als27 to ptr, !dbg !304
  %a.ptr33 = inttoptr i64 %bw28 to ptr, !dbg !304
  %call34 = call ptr @compute_layout(ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31, ptr %a.ptr32, ptr %a.ptr33, ptr inttoptr (i64 1 to ptr), ptr inttoptr (i64 1 to ptr), i64 0, i1 false), !dbg !304
  %r.nat = ptrtoint ptr %call34 to i64, !dbg !304
  %lay = alloca i64, align 8, !dbg !304
  store i64 %r.nat, ptr %lay, align 8, !dbg !304
    #dbg_declare(ptr %lay, !292, !DIExpression(), !305)
  %a.ptr35 = inttoptr i64 %r.nat to ptr, !dbg !306
  %call36 = call ptr @collect_swap_entries(ptr %a.ptr35, ptr null), !dbg !306
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !306
  %info = alloca i64, align 8, !dbg !306
  store i64 %r.nat37, ptr %info, align 8, !dbg !306
    #dbg_declare(ptr %info, !293, !DIExpression(), !307)
  %s.ptr = inttoptr i64 %r.nat37 to ptr, !dbg !306
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !306
  %entries = load i64, ptr %field, align 8, !dbg !306
  %call38 = call i64 @List.len(i64 %entries), !dbg !306
  call void @assert_eq_i64(i64 %call38, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr)), !dbg !306
  %s.ptr39 = inttoptr i64 %r.nat37 to ptr, !dbg !306
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !306
  %entries41 = load i64, ptr %field40, align 8, !dbg !306
  %idx = call i64 @List.__index(i64 %entries41, i64 0), !dbg !306
  %s.ptr42 = inttoptr i64 %idx to ptr, !dbg !306
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !306
  %field_name = load i64, ptr %field43, align 8, !dbg !306
  %streq = call i64 @str_eq(i64 %field_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !306
  %a.i1 = trunc i64 %streq to i1, !dbg !306
  call void @assert_true(i1 %a.i1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64) to ptr)), !dbg !306
  %s.ptr44 = inttoptr i64 %r.nat37 to ptr, !dbg !306
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !306
  %entries46 = load i64, ptr %field45, align 8, !dbg !306
  %idx47 = call i64 @List.__index(i64 %entries46, i64 0), !dbg !306
  %s.ptr48 = inttoptr i64 %idx47 to ptr, !dbg !306
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !306
  %byte_size = load i64, ptr %field49, align 8, !dbg !306
  call void @assert_eq_i64(i64 %byte_size, i64 4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64) to ptr)), !dbg !306
  ret void, !dbg !306
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/layout.vl", directory: ".")
!2 = distinct !DISubprogram(name: "FieldLayout.new", linkageName: "FieldLayout.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 28, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "StructLayout.new", linkageName: "StructLayout.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 50, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "StructLayout.with_size_assert", linkageName: "StructLayout.with_size_assert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 58, column: 9, scope: !8)
!10 = distinct !DISubprogram(name: "SwapInfo.new", linkageName: "SwapInfo.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 78, column: 9, scope: !10)
!12 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "is_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 95, column: 17, scope: !12)
!14 = !DILocation(line: 96, column: 5, scope: !12)
!15 = distinct !DISubprogram(name: "natural_align", linkageName: "natural_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 100, column: 25, scope: !15)
!17 = !DILocation(line: 101, column: 25, scope: !15)
!18 = !DILocation(line: 102, column: 25, scope: !15)
!19 = !DILocation(line: 103, column: 25, scope: !15)
!20 = !DILocation(line: 104, column: 5, scope: !15)
!21 = distinct !DISubprogram(name: "align_up", linkageName: "align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23}
!23 = !DILocalVariable(name: "remainder", scope: !21, file: !1, line: 109, type: !24)
!24 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!25 = !DILocation(line: 108, column: 21, scope: !21)
!26 = !DILocation(line: 109, column: 5, scope: !21)
!27 = !DILocation(line: 109, scope: !21)
!28 = !DILocation(line: 110, column: 25, scope: !21)
!29 = !DILocation(line: 111, column: 5, scope: !21)
!30 = distinct !DISubprogram(name: "compute_padding", linkageName: "compute_padding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "remainder", scope: !30, file: !1, line: 116, type: !24)
!33 = !DILocation(line: 115, column: 21, scope: !30)
!34 = !DILocation(line: 116, column: 5, scope: !30)
!35 = !DILocation(line: 116, scope: !30)
!36 = !DILocation(line: 117, column: 25, scope: !30)
!37 = !DILocation(line: 118, column: 5, scope: !30)
!38 = distinct !DISubprogram(name: "endian_is_little", linkageName: "endian_is_little", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 125, column: 16, scope: !38)
!40 = !DILocation(line: 124, column: 40, scope: !38)
!41 = distinct !DISubprogram(name: "endian_is_big", linkageName: "endian_is_big", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 132, column: 16, scope: !41)
!43 = !DILocation(line: 131, column: 37, scope: !41)
!44 = distinct !DISubprogram(name: "endian_is_native", linkageName: "endian_is_native", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 139, column: 16, scope: !44)
!46 = !DILocation(line: 138, column: 40, scope: !44)
!47 = distinct !DISubprogram(name: "endian_eq", linkageName: "endian_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 144, column: 30, scope: !47)
!49 = !DILocation(line: 145, column: 27, scope: !47)
!50 = !DILocation(line: 146, column: 5, scope: !47)
!51 = distinct !DISubprogram(name: "endian_name", linkageName: "endian_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 153, column: 40, scope: !51)
!53 = !DILocation(line: 151, column: 40, scope: !51)
!54 = !DILocation(line: 152, column: 37, scope: !51)
!55 = distinct !DISubprogram(name: "needs_swap", linkageName: "needs_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 158, column: 41, scope: !55)
!57 = !DILocation(line: 159, column: 40, scope: !55)
!58 = !DILocation(line: 160, column: 5, scope: !55)
!59 = distinct !DISubprogram(name: "compute_layout", linkageName: "compute_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63, !64, !65, !66, !67, !68, !69}
!61 = !DILocalVariable(name: "layout", scope: !59, file: !1, line: 165, type: !24)
!62 = !DILocalVariable(name: "offset", scope: !59, file: !1, line: 167, type: !24)
!63 = !DILocalVariable(name: "max_align", scope: !59, file: !1, line: 168, type: !24)
!64 = !DILocalVariable(name: "fsz", scope: !59, file: !1, line: 170, type: !24)
!65 = !DILocalVariable(name: "fa", scope: !59, file: !1, line: 171, type: !24)
!66 = !DILocalVariable(name: "pad", scope: !59, file: !1, line: 172, type: !24)
!67 = !DILocalVariable(name: "aoff", scope: !59, file: !1, line: 183, type: !24)
!68 = !DILocalVariable(name: "field", scope: !59, file: !1, line: 184, type: !24)
!69 = !DILocalVariable(name: "tail_pad", scope: !59, file: !1, line: 190, type: !24)
!70 = !DILocation(line: 165, column: 5, scope: !59)
!71 = !DILocation(line: 165, scope: !59)
!72 = !DILocation(line: 166, column: 25, scope: !59)
!73 = !DILocation(line: 167, column: 5, scope: !59)
!74 = !DILocation(line: 167, scope: !59)
!75 = !DILocation(line: 168, column: 5, scope: !59)
!76 = !DILocation(line: 168, scope: !59)
!77 = !DILocation(line: 169, column: 5, scope: !59)
!78 = !DILocation(line: 170, column: 9, scope: !59)
!79 = !DILocation(line: 170, scope: !59)
!80 = !DILocation(line: 171, column: 9, scope: !59)
!81 = !DILocation(line: 171, scope: !59)
!82 = !DILocation(line: 172, column: 9, scope: !59)
!83 = !DILocation(line: 172, scope: !59)
!84 = !DILocation(line: 187, column: 39, scope: !59)
!85 = !DILocation(line: 180, column: 21, scope: !59)
!86 = !DILocation(line: 183, column: 9, scope: !59)
!87 = !DILocation(line: 183, scope: !59)
!88 = !DILocation(line: 184, column: 9, scope: !59)
!89 = !DILocation(line: 184, scope: !59)
!90 = !DILocation(line: 186, column: 16, scope: !59)
!91 = !DILocation(line: 175, column: 20, scope: !59)
!92 = !DILocation(line: 176, column: 21, scope: !59)
!93 = !DILocation(line: 179, column: 20, scope: !59)
!94 = !DILocation(line: 189, column: 45, scope: !59)
!95 = !DILocation(line: 190, column: 5, scope: !59)
!96 = !DILocation(line: 190, scope: !59)
!97 = !DILocation(line: 191, column: 23, scope: !59)
!98 = !DILocation(line: 192, column: 22, scope: !59)
!99 = !DILocation(line: 193, column: 5, scope: !59)
!100 = distinct !DISubprogram(name: "field_offset", linkageName: "field_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 198, column: 5, scope: !100)
!102 = !DILocation(line: 200, column: 13, scope: !100)
!103 = !DILocation(line: 203, column: 5, scope: !100)
!104 = distinct !DISubprogram(name: "has_padding", linkageName: "has_padding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107}
!106 = !DILocalVariable(name: "li", scope: !104, file: !1, line: 211, type: !24)
!107 = !DILocalVariable(name: "last", scope: !104, file: !1, line: 212, type: !24)
!108 = !DILocation(line: 207, column: 5, scope: !104)
!109 = !DILocation(line: 208, column: 50, scope: !104)
!110 = !DILocation(line: 211, column: 9, scope: !104)
!111 = !DILocation(line: 211, scope: !104)
!112 = !DILocation(line: 212, column: 9, scope: !104)
!113 = !DILocation(line: 212, scope: !104)
!114 = !DILocation(line: 213, column: 68, scope: !104)
!115 = !DILocation(line: 215, column: 5, scope: !104)
!116 = distinct !DISubprogram(name: "validate_size_assertion", linkageName: "validate_size_assertion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 219, column: 40, scope: !116)
!118 = !DILocation(line: 220, column: 5, scope: !116)
!119 = distinct !DISubprogram(name: "collect_swap_entries", linkageName: "collect_swap_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !122, !123, !124}
!121 = !DILocalVariable(name: "info", scope: !119, file: !1, line: 225, type: !24)
!122 = !DILocalVariable(name: "se", scope: !119, file: !1, line: 226, type: !24)
!123 = !DILocalVariable(name: "f", scope: !119, file: !1, line: 228, type: !24)
!124 = !DILocalVariable(name: "fe", scope: !119, file: !1, line: 229, type: !24)
!125 = !DILocation(line: 225, column: 5, scope: !119)
!126 = !DILocation(line: 225, scope: !119)
!127 = !DILocation(line: 226, column: 5, scope: !119)
!128 = !DILocation(line: 226, scope: !119)
!129 = !DILocation(line: 227, column: 5, scope: !119)
!130 = !DILocation(line: 228, column: 9, scope: !119)
!131 = !DILocation(line: 228, scope: !119)
!132 = !DILocation(line: 229, column: 9, scope: !119)
!133 = !DILocation(line: 229, scope: !119)
!134 = !DILocation(line: 230, column: 39, scope: !119)
!135 = !DILocation(line: 239, column: 5, scope: !119)
!136 = distinct !DISubprogram(name: "validate_layout_annotations", linkageName: "validate_layout_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !137)
!137 = !{!138}
!138 = !DILocalVariable(name: "errors", scope: !136, file: !1, line: 244, type: !24)
!139 = !DILocation(line: 244, column: 5, scope: !136)
!140 = !DILocation(line: 244, scope: !136)
!141 = !DILocation(line: 270, column: 5, scope: !136)
!142 = distinct !DISubprogram(name: "packing_name", linkageName: "packing_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 276, column: 37, scope: !142)
!144 = !DILocation(line: 275, column: 38, scope: !142)
!145 = distinct !DISubprogram(name: "is_packed", linkageName: "is_packed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!146 = !DILocation(line: 283, column: 16, scope: !145)
!147 = !DILocation(line: 282, column: 37, scope: !145)
!148 = distinct !DISubprogram(name: "assert_true", linkageName: "assert_true", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = distinct !DISubprogram(name: "assert_eq_i64", linkageName: "assert_eq_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = distinct !DISubprogram(name: "add_field", linkageName: "add_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!151 = distinct !DISubprogram(name: "test_is_power_of_two", linkageName: "test_is_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = distinct !DISubprogram(name: "test_natural_align", linkageName: "test_natural_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = distinct !DISubprogram(name: "test_align_up", linkageName: "test_align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = distinct !DISubprogram(name: "test_compute_padding", linkageName: "test_compute_padding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = distinct !DISubprogram(name: "test_packed_layout", linkageName: "test_packed_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158, !159, !160, !161, !162}
!157 = !DILocalVariable(name: "ns", scope: !155, file: !1, line: 355, type: !24)
!158 = !DILocalVariable(name: "ts", scope: !155, file: !1, line: 356, type: !24)
!159 = !DILocalVariable(name: "ss", scope: !155, file: !1, line: 357, type: !24)
!160 = !DILocalVariable(name: "als", scope: !155, file: !1, line: 358, type: !24)
!161 = !DILocalVariable(name: "bw", scope: !155, file: !1, line: 359, type: !24)
!162 = !DILocalVariable(name: "lay", scope: !155, file: !1, line: 363, type: !24)
!163 = !DILocation(line: 355, column: 5, scope: !155)
!164 = !DILocation(line: 355, scope: !155)
!165 = !DILocation(line: 356, column: 5, scope: !155)
!166 = !DILocation(line: 356, scope: !155)
!167 = !DILocation(line: 357, column: 5, scope: !155)
!168 = !DILocation(line: 357, scope: !155)
!169 = !DILocation(line: 358, column: 5, scope: !155)
!170 = !DILocation(line: 358, scope: !155)
!171 = !DILocation(line: 359, column: 5, scope: !155)
!172 = !DILocation(line: 359, scope: !155)
!173 = !DILocation(line: 363, column: 5, scope: !155)
!174 = !DILocation(line: 363, scope: !155)
!175 = distinct !DISubprogram(name: "test_natural_alignment_layout", linkageName: "test_natural_alignment_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178, !179, !180, !181, !182}
!177 = !DILocalVariable(name: "ns", scope: !175, file: !1, line: 376, type: !24)
!178 = !DILocalVariable(name: "ts", scope: !175, file: !1, line: 377, type: !24)
!179 = !DILocalVariable(name: "ss", scope: !175, file: !1, line: 378, type: !24)
!180 = !DILocalVariable(name: "als", scope: !175, file: !1, line: 379, type: !24)
!181 = !DILocalVariable(name: "bw", scope: !175, file: !1, line: 380, type: !24)
!182 = !DILocalVariable(name: "lay", scope: !175, file: !1, line: 384, type: !24)
!183 = !DILocation(line: 376, column: 5, scope: !175)
!184 = !DILocation(line: 376, scope: !175)
!185 = !DILocation(line: 377, column: 5, scope: !175)
!186 = !DILocation(line: 377, scope: !175)
!187 = !DILocation(line: 378, column: 5, scope: !175)
!188 = !DILocation(line: 378, scope: !175)
!189 = !DILocation(line: 379, column: 5, scope: !175)
!190 = !DILocation(line: 379, scope: !175)
!191 = !DILocation(line: 380, column: 5, scope: !175)
!192 = !DILocation(line: 380, scope: !175)
!193 = !DILocation(line: 384, column: 5, scope: !175)
!194 = !DILocation(line: 384, scope: !175)
!195 = distinct !DISubprogram(name: "test_custom_alignment", linkageName: "test_custom_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208}
!197 = !DILocalVariable(name: "ns", scope: !195, file: !1, line: 396, type: !24)
!198 = !DILocalVariable(name: "ts", scope: !195, file: !1, line: 397, type: !24)
!199 = !DILocalVariable(name: "ss", scope: !195, file: !1, line: 398, type: !24)
!200 = !DILocalVariable(name: "als", scope: !195, file: !1, line: 399, type: !24)
!201 = !DILocalVariable(name: "bw", scope: !195, file: !1, line: 400, type: !24)
!202 = !DILocalVariable(name: "lay", scope: !195, file: !1, line: 403, type: !24)
!203 = !DILocalVariable(name: "ns2", scope: !195, file: !1, line: 408, type: !24)
!204 = !DILocalVariable(name: "ts2", scope: !195, file: !1, line: 409, type: !24)
!205 = !DILocalVariable(name: "ss2", scope: !195, file: !1, line: 410, type: !24)
!206 = !DILocalVariable(name: "als2", scope: !195, file: !1, line: 411, type: !24)
!207 = !DILocalVariable(name: "bw2", scope: !195, file: !1, line: 412, type: !24)
!208 = !DILocalVariable(name: "lay2", scope: !195, file: !1, line: 416, type: !24)
!209 = !DILocation(line: 396, column: 5, scope: !195)
!210 = !DILocation(line: 396, scope: !195)
!211 = !DILocation(line: 397, column: 5, scope: !195)
!212 = !DILocation(line: 397, scope: !195)
!213 = !DILocation(line: 398, column: 5, scope: !195)
!214 = !DILocation(line: 398, scope: !195)
!215 = !DILocation(line: 399, column: 5, scope: !195)
!216 = !DILocation(line: 399, scope: !195)
!217 = !DILocation(line: 400, column: 5, scope: !195)
!218 = !DILocation(line: 400, scope: !195)
!219 = !DILocation(line: 403, column: 5, scope: !195)
!220 = !DILocation(line: 403, scope: !195)
!221 = !DILocation(line: 408, column: 5, scope: !195)
!222 = !DILocation(line: 408, scope: !195)
!223 = !DILocation(line: 409, column: 5, scope: !195)
!224 = !DILocation(line: 409, scope: !195)
!225 = !DILocation(line: 410, column: 5, scope: !195)
!226 = !DILocation(line: 410, scope: !195)
!227 = !DILocation(line: 411, column: 5, scope: !195)
!228 = !DILocation(line: 411, scope: !195)
!229 = !DILocation(line: 412, column: 5, scope: !195)
!230 = !DILocation(line: 412, scope: !195)
!231 = !DILocation(line: 416, column: 5, scope: !195)
!232 = !DILocation(line: 416, scope: !195)
!233 = distinct !DISubprogram(name: "test_size_assertion", linkageName: "test_size_assertion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !234)
!234 = !{!235, !236, !237}
!235 = !DILocalVariable(name: "l1", scope: !233, file: !1, line: 425, type: !24)
!236 = !DILocalVariable(name: "l2", scope: !233, file: !1, line: 428, type: !24)
!237 = !DILocalVariable(name: "l3", scope: !233, file: !1, line: 431, type: !24)
!238 = !DILocation(line: 425, column: 5, scope: !233)
!239 = !DILocation(line: 425, scope: !233)
!240 = !DILocation(line: 426, column: 19, scope: !233)
!241 = !DILocation(line: 428, column: 5, scope: !233)
!242 = !DILocation(line: 428, scope: !233)
!243 = !DILocation(line: 429, column: 19, scope: !233)
!244 = !DILocation(line: 431, column: 5, scope: !233)
!245 = !DILocation(line: 431, scope: !233)
!246 = !DILocation(line: 432, column: 19, scope: !233)
!247 = distinct !DISubprogram(name: "test_endian_swap", linkageName: "test_endian_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!248 = distinct !DISubprogram(name: "test_validation", linkageName: "test_validation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !249)
!249 = !{!250, !251, !252, !253, !254}
!250 = !DILocalVariable(name: "in1", scope: !248, file: !1, line: 447, type: !24)
!251 = !DILocalVariable(name: "in2", scope: !248, file: !1, line: 453, type: !24)
!252 = !DILocalVariable(name: "in3", scope: !248, file: !1, line: 459, type: !24)
!253 = !DILocalVariable(name: "in4", scope: !248, file: !1, line: 465, type: !24)
!254 = !DILocalVariable(name: "in5", scope: !248, file: !1, line: 471, type: !24)
!255 = !DILocation(line: 447, column: 5, scope: !248)
!256 = !DILocation(line: 447, scope: !248)
!257 = !DILocation(line: 453, column: 5, scope: !248)
!258 = !DILocation(line: 453, scope: !248)
!259 = !DILocation(line: 459, column: 5, scope: !248)
!260 = !DILocation(line: 459, scope: !248)
!261 = !DILocation(line: 465, column: 5, scope: !248)
!262 = !DILocation(line: 465, scope: !248)
!263 = !DILocation(line: 471, column: 5, scope: !248)
!264 = !DILocation(line: 471, scope: !248)
!265 = distinct !DISubprogram(name: "test_field_offset_lookup", linkageName: "test_field_offset_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !266)
!266 = !{!267, !268, !269, !270, !271, !272}
!267 = !DILocalVariable(name: "ns", scope: !265, file: !1, line: 480, type: !24)
!268 = !DILocalVariable(name: "ts", scope: !265, file: !1, line: 481, type: !24)
!269 = !DILocalVariable(name: "ss", scope: !265, file: !1, line: 482, type: !24)
!270 = !DILocalVariable(name: "als", scope: !265, file: !1, line: 483, type: !24)
!271 = !DILocalVariable(name: "bw", scope: !265, file: !1, line: 484, type: !24)
!272 = !DILocalVariable(name: "lay", scope: !265, file: !1, line: 487, type: !24)
!273 = !DILocation(line: 480, column: 5, scope: !265)
!274 = !DILocation(line: 480, scope: !265)
!275 = !DILocation(line: 481, column: 5, scope: !265)
!276 = !DILocation(line: 481, scope: !265)
!277 = !DILocation(line: 482, column: 5, scope: !265)
!278 = !DILocation(line: 482, scope: !265)
!279 = !DILocation(line: 483, column: 5, scope: !265)
!280 = !DILocation(line: 483, scope: !265)
!281 = !DILocation(line: 484, column: 5, scope: !265)
!282 = !DILocation(line: 484, scope: !265)
!283 = !DILocation(line: 487, column: 5, scope: !265)
!284 = !DILocation(line: 487, scope: !265)
!285 = distinct !DISubprogram(name: "test_swap_collection", linkageName: "test_swap_collection", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !286)
!286 = !{!287, !288, !289, !290, !291, !292, !293}
!287 = !DILocalVariable(name: "ns", scope: !285, file: !1, line: 494, type: !24)
!288 = !DILocalVariable(name: "ts", scope: !285, file: !1, line: 495, type: !24)
!289 = !DILocalVariable(name: "ss", scope: !285, file: !1, line: 496, type: !24)
!290 = !DILocalVariable(name: "als", scope: !285, file: !1, line: 497, type: !24)
!291 = !DILocalVariable(name: "bw", scope: !285, file: !1, line: 498, type: !24)
!292 = !DILocalVariable(name: "lay", scope: !285, file: !1, line: 501, type: !24)
!293 = !DILocalVariable(name: "info", scope: !285, file: !1, line: 502, type: !24)
!294 = !DILocation(line: 494, column: 5, scope: !285)
!295 = !DILocation(line: 494, scope: !285)
!296 = !DILocation(line: 495, column: 5, scope: !285)
!297 = !DILocation(line: 495, scope: !285)
!298 = !DILocation(line: 496, column: 5, scope: !285)
!299 = !DILocation(line: 496, scope: !285)
!300 = !DILocation(line: 497, column: 5, scope: !285)
!301 = !DILocation(line: 497, scope: !285)
!302 = !DILocation(line: 498, column: 5, scope: !285)
!303 = !DILocation(line: 498, scope: !285)
!304 = !DILocation(line: 501, column: 5, scope: !285)
!305 = !DILocation(line: 501, scope: !285)
!306 = !DILocation(line: 502, column: 5, scope: !285)
!307 = !DILocation(line: 502, scope: !285)
