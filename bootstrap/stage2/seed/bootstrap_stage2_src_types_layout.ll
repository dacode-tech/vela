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

define i64 @FieldLayout.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FieldLayout.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_type_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @FieldLayout.__field_set_type_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_bit_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %bit_width = load i64, ptr %f.ptr, align 8
  ret i64 %bit_width
}

define i64 @FieldLayout.__field_set_bit_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_byte_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %byte_offset = load i64, ptr %f.ptr, align 8
  ret i64 %byte_offset
}

define i64 @FieldLayout.__field_set_byte_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_byte_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %byte_size = load i64, ptr %f.ptr, align 8
  ret i64 %byte_size
}

define i64 @FieldLayout.__field_set_byte_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_alignment(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %alignment = load i64, ptr %f.ptr, align 8
  ret i64 %alignment
}

define i64 @FieldLayout.__field_set_alignment(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_padding_before(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %padding_before = load i64, ptr %f.ptr, align 8
  ret i64 %padding_before
}

define i64 @FieldLayout.__field_set_padding_before(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_has_endian_override(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %has_endian_override = load i64, ptr %f.ptr, align 8
  ret i64 %has_endian_override
}

define i64 @FieldLayout.__field_set_has_endian_override(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.__field_get_endian_override(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %endian_override = load i64, ptr %f.ptr, align 8
  ret i64 %endian_override
}

define i64 @FieldLayout.__field_set_endian_override(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldLayout.new(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8) !dbg !2 {
entry:
  %name = alloca i64, align 8
  store i64 %0, ptr %name, align 8
  %type_name = alloca i64, align 8
  store i64 %1, ptr %type_name, align 8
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
  store i64 %7, ptr %has_endian_override, align 8
  %endian_override = alloca i64, align 8
  store i64 %8, ptr %endian_override, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load i64, ptr %name, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %name1, ptr %field, align 8, !dbg !5
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %type_name2, ptr %field3, align 8, !dbg !5
  %bit_width4 = load i64, ptr %bit_width, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %bit_width4, ptr %field5, align 8, !dbg !5
  %byte_offset6 = load i64, ptr %byte_offset, align 8, !dbg !5, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %byte_offset6, ptr %field7, align 8, !dbg !5
  %byte_size8 = load i64, ptr %byte_size, align 8, !dbg !5, !tbaa !6
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %byte_size8, ptr %field9, align 8, !dbg !5
  %alignment10 = load i64, ptr %alignment, align 8, !dbg !5, !tbaa !6
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 %alignment10, ptr %field11, align 8, !dbg !5
  %padding_before12 = load i64, ptr %padding_before, align 8, !dbg !5, !tbaa !6
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 %padding_before12, ptr %field13, align 8, !dbg !5
  %has_endian_override14 = load i64, ptr %has_endian_override, align 8, !dbg !5, !tbaa !6
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 %has_endian_override14, ptr %field15, align 8, !dbg !5
  %endian_override16 = load i64, ptr %endian_override, align 8, !dbg !5, !tbaa !6
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 %endian_override16, ptr %field17, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @StructLayout.__field_get_fields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %fields = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %fields, !dbg !5
}

define i64 @StructLayout.__field_set_fields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_total_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  %total_size = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %total_size, !dbg !5
}

define i64 @StructLayout.__field_set_total_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_alignment(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  %alignment = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %alignment, !dbg !5
}

define i64 @StructLayout.__field_set_alignment(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_packing(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !5
  %packing = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %packing, !dbg !5
}

define i64 @StructLayout.__field_set_packing(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_endian(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !5
  %endian = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %endian, !dbg !5
}

define i64 @StructLayout.__field_set_endian(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_custom_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !5
  %custom_align = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %custom_align, !dbg !5
}

define i64 @StructLayout.__field_set_custom_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_has_size_assertion(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !5
  %has_size_assertion = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %has_size_assertion, !dbg !5
}

define i64 @StructLayout.__field_set_has_size_assertion(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_size_assertion(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !5
  %size_assertion = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %size_assertion, !dbg !5
}

define i64 @StructLayout.__field_set_size_assertion(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.__field_get_repr_c(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !5
  %repr_c = load i64, ptr %f.ptr, align 8, !dbg !5
  ret i64 %repr_c, !dbg !5
}

define i64 @StructLayout.__field_set_repr_c(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !5
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !5
  store i64 %1, ptr %f.ptr, align 8, !dbg !5
  ret i64 0, !dbg !5
}

define i64 @StructLayout.new(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %packing = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %packing, align 8, !dbg !5
  %endian = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %endian, align 8, !dbg !5
  %repr_c = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %repr_c, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %call = call i64 @List.new(), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %call, ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 0, ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 1, ptr %field2, align 8, !dbg !11
  %packing3 = load i64, ptr %packing, align 8, !dbg !11, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %packing3, ptr %field4, align 8, !dbg !11
  %endian5 = load i64, ptr %endian, align 8, !dbg !11, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 %endian5, ptr %field6, align 8, !dbg !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 0, ptr %field7, align 8, !dbg !11
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !11
  store i64 0, ptr %field8, align 8, !dbg !11
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !11
  store i64 0, ptr %field9, align 8, !dbg !11
  %repr_c10 = load i64, ptr %repr_c, align 8, !dbg !11, !tbaa !6
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !11
  store i64 %repr_c10, ptr %field11, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

declare i64 @List.new()

define i64 @StructLayout.with_size_assert(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !12 {
entry:
  %packing = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %packing, align 8, !dbg !11
  %endian = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %endian, align 8, !dbg !11
  %repr_c = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %repr_c, align 8, !dbg !11
  %assertion = alloca i64, align 8, !dbg !11
  store i64 %3, ptr %assertion, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %call = call i64 @List.new(), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 %call, ptr %field, align 8, !dbg !13
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 0, ptr %field1, align 8, !dbg !13
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 1, ptr %field2, align 8, !dbg !13
  %packing3 = load i64, ptr %packing, align 8, !dbg !13, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 %packing3, ptr %field4, align 8, !dbg !13
  %endian5 = load i64, ptr %endian, align 8, !dbg !13, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 %endian5, ptr %field6, align 8, !dbg !13
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !13
  store i64 0, ptr %field7, align 8, !dbg !13
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !13
  store i64 1, ptr %field8, align 8, !dbg !13
  %assertion9 = load i64, ptr %assertion, align 8, !dbg !13, !tbaa !6
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !13
  store i64 %assertion9, ptr %field10, align 8, !dbg !13
  %repr_c11 = load i64, ptr %repr_c, align 8, !dbg !13, !tbaa !6
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !13
  store i64 %repr_c11, ptr %field12, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

define i64 @SwapEntry.__field_get_field_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %field_name = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %field_name, !dbg !13
}

define i64 @SwapEntry.__field_set_field_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @SwapEntry.__field_get_byte_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  %byte_offset = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %byte_offset, !dbg !13
}

define i64 @SwapEntry.__field_set_byte_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @SwapEntry.__field_get_byte_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  %byte_size = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %byte_size, !dbg !13
}

define i64 @SwapEntry.__field_set_byte_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @SwapInfo.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  %entries = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %entries, !dbg !13
}

define i64 @SwapInfo.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @SwapInfo.__field_get_host_endian(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  %host_endian = load i64, ptr %f.ptr, align 8, !dbg !13
  ret i64 %host_endian, !dbg !13
}

define i64 @SwapInfo.__field_set_host_endian(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !13
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  store i64 %1, ptr %f.ptr, align 8, !dbg !13
  ret i64 0, !dbg !13
}

define i64 @SwapInfo.new(i64 %0) !dbg !14 {
entry:
  %host_endian = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %host_endian, align 8, !dbg !13
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %call = call i64 @List.new(), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 %call, ptr %field, align 8, !dbg !15
  %host_endian1 = load i64, ptr %host_endian, align 8, !dbg !15, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 %host_endian1, ptr %field2, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_get_has_packed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %has_packed = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %has_packed, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_set_has_packed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_get_has_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %has_align = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %has_align, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_set_has_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_get_align_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %align_value = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %align_value, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_set_align_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_get_has_big_endian(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  %has_big_endian = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %has_big_endian, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_set_has_big_endian(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_get_has_little_endian(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !15
  %has_little_endian = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %has_little_endian, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_set_has_little_endian(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_get_has_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !15
  %has_size = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %has_size, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_set_has_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_get_size_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !15
  %size_value = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %size_value, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_set_size_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_get_computed_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !15
  %computed_size = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %computed_size, !dbg !15
}

define i64 @LayoutAnnotationInput.__field_set_computed_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @is_power_of_two(i64 %0) !dbg !16 {
entry:
  %n = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %n, align 8, !dbg !15
  %n1 = load i64, ptr %n, align 8, !dbg !15, !tbaa !6
  %le = icmp sle i64 %n1, 0, !dbg !15
  %le.i64 = zext i1 %le to i64, !dbg !15
  %cond = trunc i64 %le.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 0, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !18, !tbaa !6
  %n3 = load i64, ptr %n, align 8, !dbg !18, !tbaa !6
  %sub = sub i64 %n3, 1, !dbg !18
  %and = and i64 %n2, %sub, !dbg !18
  %eq = icmp eq i64 %and, 0, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  ret i64 %eq.i64, !dbg !18
}

define i64 @natural_align(i64 %0) !dbg !19 {
entry:
  %type_size = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %type_size, align 8, !dbg !18
  %type_size1 = load i64, ptr %type_size, align 8, !dbg !18, !tbaa !6
  %le = icmp sle i64 %type_size1, 0, !dbg !18
  %le.i64 = zext i1 %le to i64, !dbg !18
  %cond = trunc i64 %le.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 1, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %type_size2 = load i64, ptr %type_size, align 8, !dbg !20, !tbaa !6
  %eq = icmp eq i64 %type_size2, 1, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond3, label %then4, label %else5, !dbg !20

then4:                                            ; preds = %merge
  ret i64 1, !dbg !21

else5:                                            ; preds = %merge
  br label %merge6, !dbg !21

merge6:                                           ; preds = %else5
  %type_size7 = load i64, ptr %type_size, align 8, !dbg !21, !tbaa !6
  %eq8 = icmp eq i64 %type_size7, 2, !dbg !21
  %eq.i649 = zext i1 %eq8 to i64, !dbg !21
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !21
  br i1 %cond10, label %then11, label %else12, !dbg !21

then11:                                           ; preds = %merge6
  ret i64 2, !dbg !22

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !22

merge13:                                          ; preds = %else12
  %type_size14 = load i64, ptr %type_size, align 8, !dbg !22, !tbaa !6
  %le15 = icmp sle i64 %type_size14, 4, !dbg !22
  %le.i6416 = zext i1 %le15 to i64, !dbg !22
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !22
  br i1 %cond17, label %then18, label %else19, !dbg !22

then18:                                           ; preds = %merge13
  ret i64 4, !dbg !23

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !23

merge20:                                          ; preds = %else19
  ret i64 8, !dbg !24
}

define i64 @align_up(i64 %0, i64 %1) !dbg !25 {
entry:
  %offset = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %offset, align 8, !dbg !24
  %align = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %align, align 8, !dbg !24
  %align1 = load i64, ptr %align, align 8, !dbg !24, !tbaa !6
  %le = icmp sle i64 %align1, 1, !dbg !24
  %le.i64 = zext i1 %le to i64, !dbg !24
  %cond = trunc i64 %le.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  %offset2 = load i64, ptr %offset, align 8, !dbg !29, !tbaa !6
  ret i64 %offset2, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %offset3 = load i64, ptr %offset, align 8, !dbg !30, !tbaa !6
  %align4 = load i64, ptr %align, align 8, !dbg !30, !tbaa !6
  %rem = srem i64 %offset3, %align4, !dbg !30
  %remainder = alloca i64, align 8, !dbg !30
  store i64 %rem, ptr %remainder, align 8, !dbg !30
    #dbg_declare(ptr %remainder, !27, !DIExpression(), !31)
  %eq = icmp eq i64 %rem, 0, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond5, label %then6, label %else7, !dbg !30

then6:                                            ; preds = %merge
  %offset9 = load i64, ptr %offset, align 8, !dbg !32, !tbaa !6
  ret i64 %offset9, !dbg !32

else7:                                            ; preds = %merge
  br label %merge8, !dbg !32

merge8:                                           ; preds = %else7
  %offset10 = load i64, ptr %offset, align 8, !dbg !33, !tbaa !6
  %align11 = load i64, ptr %align, align 8, !dbg !33, !tbaa !6
  %sub = sub i64 %align11, %rem, !dbg !33
  %add = add i64 %offset10, %sub, !dbg !33
  ret i64 %add, !dbg !33
}

define i64 @compute_padding(i64 %0, i64 %1) !dbg !34 {
entry:
  %offset = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %offset, align 8, !dbg !33
  %align = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %align, align 8, !dbg !33
  %align1 = load i64, ptr %align, align 8, !dbg !33, !tbaa !6
  %le = icmp sle i64 %align1, 1, !dbg !33
  %le.i64 = zext i1 %le to i64, !dbg !33
  %cond = trunc i64 %le.i64 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  ret i64 0, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %offset2 = load i64, ptr %offset, align 8, !dbg !38, !tbaa !6
  %align3 = load i64, ptr %align, align 8, !dbg !38, !tbaa !6
  %rem = srem i64 %offset2, %align3, !dbg !38
  %remainder = alloca i64, align 8, !dbg !38
  store i64 %rem, ptr %remainder, align 8, !dbg !38
    #dbg_declare(ptr %remainder, !36, !DIExpression(), !39)
  %eq = icmp eq i64 %rem, 0, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond4, label %then5, label %else6, !dbg !38

then5:                                            ; preds = %merge
  ret i64 0, !dbg !40

else6:                                            ; preds = %merge
  br label %merge7, !dbg !40

merge7:                                           ; preds = %else6
  %align8 = load i64, ptr %align, align 8, !dbg !41, !tbaa !6
  %sub = sub i64 %align8, %rem, !dbg !41
  ret i64 %sub, !dbg !41
}

define i64 @endian_is_little(i64 %0) !dbg !42 {
entry:
  %e = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %e, align 8, !dbg !41
  %e1 = load i64, ptr %e, align 8, !dbg !41, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  %tag = and i64 %e1, 255, !dbg !41
  %match.cmp = icmp eq i64 %tag, 0, !dbg !41
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !41

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !43
  ret i64 %match.val, !dbg !43

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !44

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !44

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !43
}

define i64 @endian_is_big(i64 %0) !dbg !45 {
entry:
  %e = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %e, align 8, !dbg !43
  %e1 = load i64, ptr %e, align 8, !dbg !43, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res, align 8, !dbg !43
  %tag = and i64 %e1, 255, !dbg !43
  %match.cmp = icmp eq i64 %tag, 1, !dbg !43
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !43

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !46
  ret i64 %match.val, !dbg !46

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !47

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !47

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !46
}

define i64 @endian_is_native(i64 %0) !dbg !48 {
entry:
  %e = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %e, align 8, !dbg !46
  %e1 = load i64, ptr %e, align 8, !dbg !46, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res, align 8, !dbg !46
  %tag = and i64 %e1, 255, !dbg !46
  %match.cmp = icmp eq i64 %tag, 2, !dbg !46
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !46

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !49
  ret i64 %match.val, !dbg !49

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !50

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !50

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !49
}

define i64 @endian_eq(i64 %0, i64 %1) !dbg !51 {
entry:
  %a = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %a, align 8, !dbg !49
  %b = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %b, align 8, !dbg !49
  %a1 = load i64, ptr %a, align 8, !dbg !49, !tbaa !6
  %call = call i64 @endian_is_little(i64 %a1), !dbg !49
  %cond = trunc i64 %call to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !52, !tbaa !6
  %call3 = call i64 @endian_is_little(i64 %b2), !dbg !52
  ret i64 %call3, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !52, !tbaa !6
  %call5 = call i64 @endian_is_big(i64 %a4), !dbg !52
  %cond6 = trunc i64 %call5 to i1, !dbg !52
  br i1 %cond6, label %then7, label %else8, !dbg !52

then7:                                            ; preds = %merge
  %b10 = load i64, ptr %b, align 8, !dbg !53, !tbaa !6
  %call11 = call i64 @endian_is_big(i64 %b10), !dbg !53
  ret i64 %call11, !dbg !53

else8:                                            ; preds = %merge
  br label %merge9, !dbg !53

merge9:                                           ; preds = %else8
  %b12 = load i64, ptr %b, align 8, !dbg !54, !tbaa !6
  %call13 = call i64 @endian_is_native(i64 %b12), !dbg !54
  ret i64 %call13, !dbg !54
}

define i64 @endian_name(i64 %0) !dbg !55 {
entry:
  %e = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %e, align 8, !dbg !54
  %e1 = load i64, ptr %e, align 8, !dbg !54, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !54
  store i64 0, ptr %match.res, align 8, !dbg !54
  %tag = and i64 %e1, 255, !dbg !54
  %match.cmp = icmp eq i64 %tag, 0, !dbg !54
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !54

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !56
  ret i64 %match.val, !dbg !56

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !57

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !57
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !57

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !58

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !58
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !58

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !56
}

define i64 @needs_swap(i64 %0, i64 %1) !dbg !59 {
entry:
  %host_endian = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %host_endian, align 8, !dbg !56
  %field_endian = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %field_endian, align 8, !dbg !56
  %field_endian1 = load i64, ptr %field_endian, align 8, !dbg !56, !tbaa !6
  %call = call i64 @endian_is_native(i64 %field_endian1), !dbg !56
  %cond = trunc i64 %call to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i64 0, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %host_endian2 = load i64, ptr %host_endian, align 8, !dbg !60, !tbaa !6
  %call3 = call i64 @endian_is_native(i64 %host_endian2), !dbg !60
  %cond4 = trunc i64 %call3 to i1, !dbg !60
  br i1 %cond4, label %then5, label %else6, !dbg !60

then5:                                            ; preds = %merge
  ret i64 0, !dbg !61

else6:                                            ; preds = %merge
  br label %merge7, !dbg !61

merge7:                                           ; preds = %else6
  %host_endian8 = load i64, ptr %host_endian, align 8, !dbg !62, !tbaa !6
  %field_endian9 = load i64, ptr %field_endian, align 8, !dbg !62, !tbaa !6
  %call10 = call i64 @endian_eq(i64 %host_endian8, i64 %field_endian9), !dbg !62
  %not.cmp = icmp eq i64 %call10, 0, !dbg !62
  %not = zext i1 %not.cmp to i64, !dbg !62
  ret i64 %not, !dbg !62
}

define i64 @compute_layout(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8) !dbg !63 {
entry:
  %names = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %names, align 8, !dbg !62
  %type_names = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %type_names, align 8, !dbg !62
  %sizes = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %sizes, align 8, !dbg !62
  %aligns = alloca i64, align 8, !dbg !62
  store i64 %3, ptr %aligns, align 8, !dbg !62
  %bit_widths = alloca i64, align 8, !dbg !62
  store i64 %4, ptr %bit_widths, align 8, !dbg !62
  %packing = alloca i64, align 8, !dbg !62
  store i64 %5, ptr %packing, align 8, !dbg !62
  %endian = alloca i64, align 8, !dbg !62
  store i64 %6, ptr %endian, align 8, !dbg !62
  %custom_align = alloca i64, align 8, !dbg !62
  store i64 %7, ptr %custom_align, align 8, !dbg !62
  %repr_c = alloca i64, align 8, !dbg !62
  store i64 %8, ptr %repr_c, align 8, !dbg !62
  %layout = alloca i64, align 8, !dbg !74
  %packing1 = load i64, ptr %packing, align 8, !dbg !74, !tbaa !6
  %endian2 = load i64, ptr %endian, align 8, !dbg !74, !tbaa !6
  %repr_c3 = load i64, ptr %repr_c, align 8, !dbg !74, !tbaa !6
  %call = call i64 @StructLayout.new(i64 %packing1, i64 %endian2, i64 %repr_c3), !dbg !74
  store i64 %call, ptr %layout, align 8, !dbg !74, !tbaa !6
    #dbg_declare(ptr %layout, !65, !DIExpression(), !75)
  %custom_align4 = load i64, ptr %custom_align, align 8, !dbg !76, !tbaa !6
  %layout5 = load i64, ptr %layout, align 8, !dbg !76, !tbaa !6
  %s.ptr = inttoptr i64 %layout5 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !76
  store i64 %custom_align4, ptr %field, align 8, !dbg !76
  %offset = alloca i64, align 8, !dbg !77
  store i64 0, ptr %offset, align 8, !dbg !77, !tbaa !6
    #dbg_declare(ptr %offset, !66, !DIExpression(), !78)
  %max_align = alloca i64, align 8, !dbg !79
  store i64 1, ptr %max_align, align 8, !dbg !79, !tbaa !6
    #dbg_declare(ptr %max_align, !67, !DIExpression(), !80)
  %names6 = load i64, ptr %names, align 8, !dbg !81, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %names6), !dbg !81
  %i = alloca i64, align 8, !dbg !81
  store i64 0, ptr %i, align 8, !dbg !81
  br label %for.cond, !dbg !81

for.cond:                                         ; preds = %for.inc, %entry
  %i7 = load i64, ptr %i, align 8, !dbg !81
  %cmp = icmp slt i64 %i7, %tlen, !dbg !81
  br i1 %cmp, label %for.body, label %for.end, !dbg !81

for.body:                                         ; preds = %for.cond
  %sizes8 = load i64, ptr %sizes, align 8, !dbg !82, !tbaa !6
  %i9 = load i64, ptr %i, align 8, !dbg !82, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %sizes8, i64 %i9), !dbg !82
  %fsz = alloca i64, align 8, !dbg !82
  store i64 %tget, ptr %fsz, align 8, !dbg !82
    #dbg_declare(ptr %fsz, !68, !DIExpression(), !83)
  %fa = alloca i64, align 8, !dbg !84
  store i64 0, ptr %fa, align 8, !dbg !84, !tbaa !6
    #dbg_declare(ptr %fa, !69, !DIExpression(), !85)
  %pad = alloca i64, align 8, !dbg !86
  store i64 0, ptr %pad, align 8, !dbg !86, !tbaa !6
    #dbg_declare(ptr %pad, !70, !DIExpression(), !87)
  %packing10 = load i64, ptr %packing, align 8, !dbg !86, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !86
  store i64 0, ptr %match.res, align 8, !dbg !86
  %tag = and i64 %packing10, 255, !dbg !86
  %match.cmp = icmp eq i64 %tag, 1, !dbg !86
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !86

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !88
  %i.next = add i64 %i.cur, 1, !dbg !88
  store i64 %i.next, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.end:                                          ; preds = %for.cond
  %custom_align42 = load i64, ptr %custom_align, align 8, !dbg !88, !tbaa !6
  %max_align43 = load i64, ptr %max_align, align 8, !dbg !88, !tbaa !6
  %gt44 = icmp sgt i64 %custom_align42, %max_align43, !dbg !88
  %gt.i6445 = zext i1 %gt44 to i64, !dbg !88
  %cond46 = trunc i64 %gt.i6445 to i1, !dbg !88
  br i1 %cond46, label %then47, label %else48, !dbg !88

match.end:                                        ; preds = %match.arm11, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !89
  %offset19 = load i64, ptr %offset, align 8, !dbg !90, !tbaa !6
  %pad20 = load i64, ptr %pad, align 8, !dbg !90, !tbaa !6
  %add = add i64 %offset19, %pad20, !dbg !90
  %aoff = alloca i64, align 8, !dbg !90
  store i64 %add, ptr %aoff, align 8, !dbg !90
    #dbg_declare(ptr %aoff, !71, !DIExpression(), !91)
  %names21 = load i64, ptr %names, align 8, !dbg !92, !tbaa !6
  %i22 = load i64, ptr %i, align 8, !dbg !92, !tbaa !6
  %tget23 = call i64 @__typed_list_get_8(i64 %names21, i64 %i22), !dbg !92
  %type_names24 = load i64, ptr %type_names, align 8, !dbg !92, !tbaa !6
  %i25 = load i64, ptr %i, align 8, !dbg !92, !tbaa !6
  %tget26 = call i64 @__typed_list_get_8(i64 %type_names24, i64 %i25), !dbg !92
  %bit_widths27 = load i64, ptr %bit_widths, align 8, !dbg !92, !tbaa !6
  %i28 = load i64, ptr %i, align 8, !dbg !92, !tbaa !6
  %tget29 = call i64 @__typed_list_get_8(i64 %bit_widths27, i64 %i28), !dbg !92
  %fa30 = load i64, ptr %fa, align 8, !dbg !92, !tbaa !6
  %pad31 = load i64, ptr %pad, align 8, !dbg !92, !tbaa !6
  %call32 = call i64 @FieldLayout.new(i64 %tget23, i64 %tget26, i64 %tget29, i64 %add, i64 %tget, i64 %fa30, i64 %pad31, i64 0, i64 2), !dbg !92
  %field33 = alloca i64, align 8, !dbg !92
  store i64 %call32, ptr %field33, align 8, !dbg !92
    #dbg_declare(ptr %field33, !72, !DIExpression(), !93)
  %layout34 = load i64, ptr %layout, align 8, !dbg !92, !tbaa !6
  %s.ptr35 = inttoptr i64 %layout34 to ptr, !dbg !92
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !92
  %fields = load i64, ptr %field36, align 8, !dbg !92
  %call37 = call i64 @List.push(i64 %fields, i64 %call32), !dbg !92
  %add38 = add i64 %add, %tget, !dbg !94
  store i64 %add38, ptr %offset, align 8, !dbg !94, !tbaa !6
  %fa39 = load i64, ptr %fa, align 8, !dbg !94, !tbaa !6
  %max_align40 = load i64, ptr %max_align, align 8, !dbg !94, !tbaa !6
  %gt = icmp sgt i64 %fa39, %max_align40, !dbg !94
  %gt.i64 = zext i1 %gt to i64, !dbg !94
  %cond = trunc i64 %gt.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

match.arm:                                        ; preds = %for.body
  store i64 1, ptr %fa, align 8, !dbg !95, !tbaa !6
  store i64 0, ptr %pad, align 8, !dbg !96, !tbaa !6
  store i64 0, ptr %match.res, align 8, !dbg !96
  br label %match.end, !dbg !96

match.next:                                       ; preds = %for.body
  %match.cmp12 = icmp eq i64 %tag, 0, !dbg !96
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !96

match.arm11:                                      ; preds = %match.next
  %aligns13 = load i64, ptr %aligns, align 8, !dbg !97, !tbaa !6
  %i14 = load i64, ptr %i, align 8, !dbg !97, !tbaa !6
  %tget15 = call i64 @__typed_list_get_8(i64 %aligns13, i64 %i14), !dbg !97
  store i64 %tget15, ptr %fa, align 8, !dbg !97, !tbaa !6
  %offset16 = load i64, ptr %offset, align 8, !dbg !89, !tbaa !6
  %fa17 = load i64, ptr %fa, align 8, !dbg !89, !tbaa !6
  %call18 = call i64 @compute_padding(i64 %offset16, i64 %fa17), !dbg !89
  store i64 %call18, ptr %pad, align 8, !dbg !89, !tbaa !6
  store i64 %call18, ptr %match.res, align 8, !dbg !89
  br label %match.end, !dbg !89

then:                                             ; preds = %match.end
  %fa41 = load i64, ptr %fa, align 8, !dbg !88, !tbaa !6
  store i64 %fa41, ptr %max_align, align 8, !dbg !88, !tbaa !6
  br label %merge, !dbg !88

else:                                             ; preds = %match.end
  br label %merge, !dbg !88

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %fa41, %then ], [ 0, %else ], !dbg !88
  br label %for.inc, !dbg !88

then47:                                           ; preds = %for.end
  %custom_align50 = load i64, ptr %custom_align, align 8, !dbg !98, !tbaa !6
  store i64 %custom_align50, ptr %max_align, align 8, !dbg !98, !tbaa !6
  br label %merge49, !dbg !98

else48:                                           ; preds = %for.end
  br label %merge49, !dbg !98

merge49:                                          ; preds = %else48, %then47
  %ifval51 = phi i64 [ %custom_align50, %then47 ], [ 0, %else48 ], !dbg !98
  %offset52 = load i64, ptr %offset, align 8, !dbg !99, !tbaa !6
  %max_align53 = load i64, ptr %max_align, align 8, !dbg !99, !tbaa !6
  %call54 = call i64 @compute_padding(i64 %offset52, i64 %max_align53), !dbg !99
  %tail_pad = alloca i64, align 8, !dbg !99
  store i64 %call54, ptr %tail_pad, align 8, !dbg !99
    #dbg_declare(ptr %tail_pad, !73, !DIExpression(), !100)
  %offset55 = load i64, ptr %offset, align 8, !dbg !101, !tbaa !6
  %add56 = add i64 %offset55, %call54, !dbg !101
  %layout57 = load i64, ptr %layout, align 8, !dbg !101, !tbaa !6
  %s.ptr58 = inttoptr i64 %layout57 to ptr, !dbg !101
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !101
  store i64 %add56, ptr %field59, align 8, !dbg !101
  %max_align60 = load i64, ptr %max_align, align 8, !dbg !102, !tbaa !6
  %layout61 = load i64, ptr %layout, align 8, !dbg !102, !tbaa !6
  %s.ptr62 = inttoptr i64 %layout61 to ptr, !dbg !102
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !102
  store i64 %max_align60, ptr %field63, align 8, !dbg !102
  %layout64 = load i64, ptr %layout, align 8, !dbg !103, !tbaa !6
  ret i64 %layout64, !dbg !103
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @field_offset(i64 %0, i64 %1) !dbg !104 {
entry:
  %layout = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %layout, align 8, !dbg !103
  %name = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %name, align 8, !dbg !103
  %layout1 = load i64, ptr %layout, align 8, !dbg !105, !tbaa !6
  %s.ptr = inttoptr i64 %layout1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %fields = load i64, ptr %field, align 8, !dbg !105
  %call = call i64 @List.len(i64 %fields), !dbg !105
  %i = alloca i64, align 8, !dbg !105
  store i64 0, ptr %i, align 8, !dbg !105
  br label %for.cond, !dbg !105

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !105
  %cmp = icmp slt i64 %i2, %call, !dbg !105
  br i1 %cmp, label %for.body, label %for.end, !dbg !105

for.body:                                         ; preds = %for.cond
  %layout3 = load i64, ptr %layout, align 8, !dbg !105, !tbaa !6
  %s.ptr4 = inttoptr i64 %layout3 to ptr, !dbg !105
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !105
  %fields6 = load i64, ptr %field5, align 8, !dbg !105
  %i7 = load i64, ptr %i, align 8, !dbg !105, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !105
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !105
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !105
  %name10 = load i64, ptr %field9, align 8, !dbg !105
  %name11 = load i64, ptr %name, align 8, !dbg !105, !tbaa !6
  %streq = call i64 @str_eq(i64 %name10, i64 %name11), !dbg !105
  %cond = trunc i64 %streq to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !106
  %i.next = add i64 %i.cur, 1, !dbg !106
  store i64 %i.next, ptr %i, align 8, !dbg !106
  br label %for.cond, !dbg !106

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !107

then:                                             ; preds = %for.body
  %layout12 = load i64, ptr %layout, align 8, !dbg !106, !tbaa !6
  %s.ptr13 = inttoptr i64 %layout12 to ptr, !dbg !106
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !106
  %fields15 = load i64, ptr %field14, align 8, !dbg !106
  %i16 = load i64, ptr %i, align 8, !dbg !106, !tbaa !6
  %tget17 = call i64 @__typed_list_get_8(i64 %fields15, i64 %i16), !dbg !106
  %s.ptr18 = inttoptr i64 %tget17 to ptr, !dbg !106
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 3, !dbg !106
  %byte_offset = load i64, ptr %field19, align 8, !dbg !106
  ret i64 %byte_offset, !dbg !106

else:                                             ; preds = %for.body
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  br label %for.inc, !dbg !106
}

declare i64 @List.len(i64)

declare i64 @str_eq(i64, i64)

define i64 @has_padding(i64 %0) !dbg !108 {
entry:
  %layout = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %layout, align 8, !dbg !107
  %layout1 = load i64, ptr %layout, align 8, !dbg !112, !tbaa !6
  %s.ptr = inttoptr i64 %layout1 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !112
  %fields = load i64, ptr %field, align 8, !dbg !112
  %call = call i64 @List.len(i64 %fields), !dbg !112
  %i = alloca i64, align 8, !dbg !112
  store i64 0, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !112
  %cmp = icmp slt i64 %i2, %call, !dbg !112
  br i1 %cmp, label %for.body, label %for.end, !dbg !112

for.body:                                         ; preds = %for.cond
  %layout3 = load i64, ptr %layout, align 8, !dbg !112, !tbaa !6
  %s.ptr4 = inttoptr i64 %layout3 to ptr, !dbg !112
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !112
  %fields6 = load i64, ptr %field5, align 8, !dbg !112
  %i7 = load i64, ptr %i, align 8, !dbg !112, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !112
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !112
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 6, !dbg !112
  %padding_before = load i64, ptr %field9, align 8, !dbg !112
  %gt = icmp sgt i64 %padding_before, 0, !dbg !112
  %gt.i64 = zext i1 %gt to i64, !dbg !112
  %cond = trunc i64 %gt.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !113
  %i.next = add i64 %i.cur, 1, !dbg !113
  store i64 %i.next, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.end:                                          ; preds = %for.cond
  %layout10 = load i64, ptr %layout, align 8, !dbg !113, !tbaa !6
  %s.ptr11 = inttoptr i64 %layout10 to ptr, !dbg !113
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !113
  %fields13 = load i64, ptr %field12, align 8, !dbg !113
  %call14 = call i64 @List.len(i64 %fields13), !dbg !113
  %gt15 = icmp sgt i64 %call14, 0, !dbg !113
  %gt.i6416 = zext i1 %gt15 to i64, !dbg !113
  %cond17 = trunc i64 %gt.i6416 to i1, !dbg !113
  br i1 %cond17, label %then18, label %else19, !dbg !113

then:                                             ; preds = %for.body
  ret i64 1, !dbg !113

else:                                             ; preds = %for.body
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  br label %for.inc, !dbg !113

then18:                                           ; preds = %for.end
  %layout21 = load i64, ptr %layout, align 8, !dbg !114, !tbaa !6
  %s.ptr22 = inttoptr i64 %layout21 to ptr, !dbg !114
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !114
  %fields24 = load i64, ptr %field23, align 8, !dbg !114
  %call25 = call i64 @List.len(i64 %fields24), !dbg !114
  %sub = sub i64 %call25, 1, !dbg !114
  %li = alloca i64, align 8, !dbg !114
  store i64 %sub, ptr %li, align 8, !dbg !114
    #dbg_declare(ptr %li, !110, !DIExpression(), !115)
  %layout26 = load i64, ptr %layout, align 8, !dbg !116, !tbaa !6
  %s.ptr27 = inttoptr i64 %layout26 to ptr, !dbg !116
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !116
  %fields29 = load i64, ptr %field28, align 8, !dbg !116
  %tget30 = call i64 @__typed_list_get_8(i64 %fields29, i64 %sub), !dbg !116
  %last = alloca i64, align 8, !dbg !116
  store i64 %tget30, ptr %last, align 8, !dbg !116
    #dbg_declare(ptr %last, !111, !DIExpression(), !117)
  %s.ptr31 = inttoptr i64 %tget30 to ptr, !dbg !116
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !116
  %byte_offset = load i64, ptr %field32, align 8, !dbg !116
  %s.ptr33 = inttoptr i64 %tget30 to ptr, !dbg !116
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !116
  %byte_size = load i64, ptr %field34, align 8, !dbg !116
  %add = add i64 %byte_offset, %byte_size, !dbg !116
  %layout35 = load i64, ptr %layout, align 8, !dbg !116, !tbaa !6
  %s.ptr36 = inttoptr i64 %layout35 to ptr, !dbg !116
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !116
  %total_size = load i64, ptr %field37, align 8, !dbg !116
  %lt = icmp slt i64 %add, %total_size, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond38 = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond38, label %then39, label %else40, !dbg !116

else19:                                           ; preds = %for.end
  br label %merge20, !dbg !118

merge20:                                          ; preds = %else19, %merge41
  %ifval = phi i64 [ 0, %merge41 ], [ 0, %else19 ], !dbg !118
  ret i64 0, !dbg !119

then39:                                           ; preds = %then18
  ret i64 1, !dbg !118

else40:                                           ; preds = %then18
  br label %merge41, !dbg !118

merge41:                                          ; preds = %else40
  br label %merge20, !dbg !118
}

define i64 @validate_size_assertion(i64 %0) !dbg !120 {
entry:
  %layout = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %layout, align 8, !dbg !119
  %layout1 = load i64, ptr %layout, align 8, !dbg !119, !tbaa !6
  %s.ptr = inttoptr i64 %layout1 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !119
  %has_size_assertion = load i64, ptr %field, align 8, !dbg !119
  %not.cmp = icmp eq i64 %has_size_assertion, 0, !dbg !119
  %not = zext i1 %not.cmp to i64, !dbg !119
  %cond = trunc i64 %not to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  ret i64 1, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  %layout2 = load i64, ptr %layout, align 8, !dbg !122, !tbaa !6
  %s.ptr3 = inttoptr i64 %layout2 to ptr, !dbg !122
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !122
  %total_size = load i64, ptr %field4, align 8, !dbg !122
  %layout5 = load i64, ptr %layout, align 8, !dbg !122, !tbaa !6
  %s.ptr6 = inttoptr i64 %layout5 to ptr, !dbg !122
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 7, !dbg !122
  %size_assertion = load i64, ptr %field7, align 8, !dbg !122
  %eq = icmp eq i64 %total_size, %size_assertion, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  ret i64 %eq.i64, !dbg !122
}

define i64 @collect_swap_entries(i64 %0, i64 %1) !dbg !123 {
entry:
  %layout = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %layout, align 8, !dbg !122
  %host_endian = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %host_endian, align 8, !dbg !122
  %info = alloca i64, align 8, !dbg !129
  %host_endian1 = load i64, ptr %host_endian, align 8, !dbg !129, !tbaa !6
  %call = call i64 @SwapInfo.new(i64 %host_endian1), !dbg !129
  store i64 %call, ptr %info, align 8, !dbg !129, !tbaa !6
    #dbg_declare(ptr %info, !125, !DIExpression(), !130)
  %layout2 = load i64, ptr %layout, align 8, !dbg !131, !tbaa !6
  %s.ptr = inttoptr i64 %layout2 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !131
  %endian = load i64, ptr %field, align 8, !dbg !131
  %se = alloca i64, align 8, !dbg !131
  store i64 %endian, ptr %se, align 8, !dbg !131
    #dbg_declare(ptr %se, !126, !DIExpression(), !132)
  %layout3 = load i64, ptr %layout, align 8, !dbg !133, !tbaa !6
  %s.ptr4 = inttoptr i64 %layout3 to ptr, !dbg !133
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !133
  %fields = load i64, ptr %field5, align 8, !dbg !133
  %call6 = call i64 @List.len(i64 %fields), !dbg !133
  %i = alloca i64, align 8, !dbg !133
  store i64 0, ptr %i, align 8, !dbg !133
  br label %for.cond, !dbg !133

for.cond:                                         ; preds = %for.inc, %entry
  %i7 = load i64, ptr %i, align 8, !dbg !133
  %cmp = icmp slt i64 %i7, %call6, !dbg !133
  br i1 %cmp, label %for.body, label %for.end, !dbg !133

for.body:                                         ; preds = %for.cond
  %layout8 = load i64, ptr %layout, align 8, !dbg !134, !tbaa !6
  %s.ptr9 = inttoptr i64 %layout8 to ptr, !dbg !134
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !134
  %fields11 = load i64, ptr %field10, align 8, !dbg !134
  %i12 = load i64, ptr %i, align 8, !dbg !134, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %fields11, i64 %i12), !dbg !134
  %f = alloca i64, align 8, !dbg !134
  store i64 %tget, ptr %f, align 8, !dbg !134
    #dbg_declare(ptr %f, !127, !DIExpression(), !135)
  %fe = alloca i64, align 8, !dbg !136
  store i64 %endian, ptr %fe, align 8, !dbg !136, !tbaa !6
    #dbg_declare(ptr %fe, !128, !DIExpression(), !137)
  %s.ptr13 = inttoptr i64 %tget to ptr, !dbg !136
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 7, !dbg !136
  %has_endian_override = load i64, ptr %field14, align 8, !dbg !136
  %cond = trunc i64 %has_endian_override to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

for.inc:                                          ; preds = %merge23
  %i.cur = load i64, ptr %i, align 8, !dbg !138
  %i.next = add i64 %i.cur, 1, !dbg !138
  store i64 %i.next, ptr %i, align 8, !dbg !138
  br label %for.cond, !dbg !138

for.end:                                          ; preds = %for.cond
  %info46 = load i64, ptr %info, align 8, !dbg !139, !tbaa !6
  ret i64 %info46, !dbg !139

then:                                             ; preds = %for.body
  %s.ptr15 = inttoptr i64 %tget to ptr, !dbg !138
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 8, !dbg !138
  %endian_override = load i64, ptr %field16, align 8, !dbg !138
  store i64 %endian_override, ptr %fe, align 8, !dbg !138, !tbaa !6
  br label %merge, !dbg !138

else:                                             ; preds = %for.body
  br label %merge, !dbg !138

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %endian_override, %then ], [ 0, %else ], !dbg !138
  %host_endian17 = load i64, ptr %host_endian, align 8, !dbg !138, !tbaa !6
  %fe18 = load i64, ptr %fe, align 8, !dbg !138, !tbaa !6
  %call19 = call i64 @needs_swap(i64 %host_endian17, i64 %fe18), !dbg !138
  %cond20 = trunc i64 %call19 to i1, !dbg !138
  br i1 %cond20, label %then21, label %else22, !dbg !138

then21:                                           ; preds = %merge
  %s.ptr24 = inttoptr i64 %tget to ptr, !dbg !138
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !138
  %byte_size = load i64, ptr %field25, align 8, !dbg !138
  %gt = icmp sgt i64 %byte_size, 1, !dbg !138
  %gt.i64 = zext i1 %gt to i64, !dbg !138
  %cond26 = trunc i64 %gt.i64 to i1, !dbg !138
  br i1 %cond26, label %then27, label %else28, !dbg !138

else22:                                           ; preds = %merge
  br label %merge23, !dbg !138

merge23:                                          ; preds = %else22, %merge29
  %ifval45 = phi i64 [ %ifval44, %merge29 ], [ 0, %else22 ], !dbg !138
  br label %for.inc, !dbg !138

then27:                                           ; preds = %then21
  %info30 = load i64, ptr %info, align 8, !dbg !138, !tbaa !6
  %s.ptr31 = inttoptr i64 %info30 to ptr, !dbg !138
  %field32 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !138
  %entries = load i64, ptr %field32, align 8, !dbg !138
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !138
  %s.ptr33 = inttoptr i64 %tget to ptr, !dbg !138
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !138
  %name = load i64, ptr %field34, align 8, !dbg !138
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !138
  store i64 %name, ptr %field35, align 8, !dbg !138
  %s.ptr36 = inttoptr i64 %tget to ptr, !dbg !138
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 3, !dbg !138
  %byte_offset = load i64, ptr %field37, align 8, !dbg !138
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !138
  store i64 %byte_offset, ptr %field38, align 8, !dbg !138
  %s.ptr39 = inttoptr i64 %tget to ptr, !dbg !138
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !138
  %byte_size41 = load i64, ptr %field40, align 8, !dbg !138
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !138
  store i64 %byte_size41, ptr %field42, align 8, !dbg !138
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !138
  %call43 = call i64 @List.push(i64 %entries, i64 %struct.i64), !dbg !138
  br label %merge29, !dbg !138

else28:                                           ; preds = %then21
  br label %merge29, !dbg !138

merge29:                                          ; preds = %else28, %then27
  %ifval44 = phi i64 [ %call43, %then27 ], [ 0, %else28 ], !dbg !138
  br label %merge23, !dbg !138
}

define i64 @validate_layout_annotations(i64 %0) !dbg !140 {
entry:
  %input = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %input, align 8, !dbg !139
  %errors = alloca i64, align 8, !dbg !143
  %call = call i64 @List.new(), !dbg !143
  store i64 %call, ptr %errors, align 8, !dbg !143, !tbaa !6
    #dbg_declare(ptr %errors, !142, !DIExpression(), !144)
  %input1 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr = inttoptr i64 %input1 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !143
  %has_big_endian = load i64, ptr %field, align 8, !dbg !143
  %cond = trunc i64 %has_big_endian to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  %input2 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr3 = inttoptr i64 %input2 to ptr, !dbg !143
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !143
  %has_little_endian = load i64, ptr %field4, align 8, !dbg !143
  %cond5 = trunc i64 %has_little_endian to i1, !dbg !143
  br i1 %cond5, label %then6, label %else7, !dbg !143

else:                                             ; preds = %entry
  br label %merge, !dbg !143

merge:                                            ; preds = %else, %merge8
  %ifval11 = phi i64 [ %ifval, %merge8 ], [ 0, %else ], !dbg !143
  %input12 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr13 = inttoptr i64 %input12 to ptr, !dbg !143
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !143
  %has_align = load i64, ptr %field14, align 8, !dbg !143
  %cond15 = trunc i64 %has_align to i1, !dbg !143
  br i1 %cond15, label %then16, label %else17, !dbg !143

then6:                                            ; preds = %then
  %errors9 = load i64, ptr %errors, align 8, !dbg !143, !tbaa !6
  %call10 = call i64 @List.push(i64 %errors9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !143
  br label %merge8, !dbg !143

else7:                                            ; preds = %then
  br label %merge8, !dbg !143

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ %call10, %then6 ], [ 0, %else7 ], !dbg !143
  br label %merge, !dbg !143

then16:                                           ; preds = %merge
  %input19 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr20 = inttoptr i64 %input19 to ptr, !dbg !143
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !143
  %align_value = load i64, ptr %field21, align 8, !dbg !143
  %le = icmp sle i64 %align_value, 0, !dbg !143
  %le.i64 = zext i1 %le to i64, !dbg !143
  %cond22 = trunc i64 %le.i64 to i1, !dbg !143
  br i1 %cond22, label %then23, label %else24, !dbg !143

else17:                                           ; preds = %merge
  br label %merge18, !dbg !143

merge18:                                          ; preds = %else17, %merge36
  %ifval50 = phi i64 [ %ifval49, %merge36 ], [ 0, %else17 ], !dbg !143
  %input51 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr52 = inttoptr i64 %input51 to ptr, !dbg !143
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 5, !dbg !143
  %has_size = load i64, ptr %field53, align 8, !dbg !143
  %cond54 = trunc i64 %has_size to i1, !dbg !143
  br i1 %cond54, label %then55, label %else56, !dbg !143

then23:                                           ; preds = %then16
  %errors26 = load i64, ptr %errors, align 8, !dbg !143, !tbaa !6
  %call27 = call i64 @List.push(i64 %errors26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !143
  br label %merge25, !dbg !143

else24:                                           ; preds = %then16
  br label %merge25, !dbg !143

merge25:                                          ; preds = %else24, %then23
  %ifval28 = phi i64 [ %call27, %then23 ], [ 0, %else24 ], !dbg !143
  %input29 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr30 = inttoptr i64 %input29 to ptr, !dbg !143
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !143
  %align_value32 = load i64, ptr %field31, align 8, !dbg !143
  %gt = icmp sgt i64 %align_value32, 0, !dbg !143
  %gt.i64 = zext i1 %gt to i64, !dbg !143
  %cond33 = trunc i64 %gt.i64 to i1, !dbg !143
  br i1 %cond33, label %then34, label %else35, !dbg !143

then34:                                           ; preds = %merge25
  %input37 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr38 = inttoptr i64 %input37 to ptr, !dbg !143
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !143
  %align_value40 = load i64, ptr %field39, align 8, !dbg !143
  %call41 = call i64 @is_power_of_two(i64 %align_value40), !dbg !143
  %not.cmp = icmp eq i64 %call41, 0, !dbg !143
  %not = zext i1 %not.cmp to i64, !dbg !143
  %cond42 = trunc i64 %not to i1, !dbg !143
  br i1 %cond42, label %then43, label %else44, !dbg !143

else35:                                           ; preds = %merge25
  br label %merge36, !dbg !143

merge36:                                          ; preds = %else35, %merge45
  %ifval49 = phi i64 [ %ifval48, %merge45 ], [ 0, %else35 ], !dbg !143
  br label %merge18, !dbg !143

then43:                                           ; preds = %then34
  %errors46 = load i64, ptr %errors, align 8, !dbg !143, !tbaa !6
  %call47 = call i64 @List.push(i64 %errors46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !143
  br label %merge45, !dbg !143

else44:                                           ; preds = %then34
  br label %merge45, !dbg !143

merge45:                                          ; preds = %else44, %then43
  %ifval48 = phi i64 [ %call47, %then43 ], [ 0, %else44 ], !dbg !143
  br label %merge36, !dbg !143

then55:                                           ; preds = %merge18
  %input58 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr59 = inttoptr i64 %input58 to ptr, !dbg !143
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 6, !dbg !143
  %size_value = load i64, ptr %field60, align 8, !dbg !143
  %le61 = icmp sle i64 %size_value, 0, !dbg !143
  %le.i6462 = zext i1 %le61 to i64, !dbg !143
  %cond63 = trunc i64 %le.i6462 to i1, !dbg !143
  br i1 %cond63, label %then64, label %else65, !dbg !143

else56:                                           ; preds = %merge18
  br label %merge57, !dbg !143

merge57:                                          ; preds = %else56, %merge78
  %ifval95 = phi i64 [ %ifval94, %merge78 ], [ 0, %else56 ], !dbg !143
  %errors96 = load i64, ptr %errors, align 8, !dbg !145, !tbaa !6
  ret i64 %errors96, !dbg !145

then64:                                           ; preds = %then55
  %errors67 = load i64, ptr %errors, align 8, !dbg !143, !tbaa !6
  %call68 = call i64 @List.push(i64 %errors67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !143
  br label %merge66, !dbg !143

else65:                                           ; preds = %then55
  br label %merge66, !dbg !143

merge66:                                          ; preds = %else65, %then64
  %ifval69 = phi i64 [ %call68, %then64 ], [ 0, %else65 ], !dbg !143
  %input70 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr71 = inttoptr i64 %input70 to ptr, !dbg !143
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 7, !dbg !143
  %computed_size = load i64, ptr %field72, align 8, !dbg !143
  %gt73 = icmp sgt i64 %computed_size, 0, !dbg !143
  %gt.i6474 = zext i1 %gt73 to i64, !dbg !143
  %cond75 = trunc i64 %gt.i6474 to i1, !dbg !143
  br i1 %cond75, label %then76, label %else77, !dbg !143

then76:                                           ; preds = %merge66
  %input79 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr80 = inttoptr i64 %input79 to ptr, !dbg !143
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 6, !dbg !143
  %size_value82 = load i64, ptr %field81, align 8, !dbg !143
  %input83 = load i64, ptr %input, align 8, !dbg !143, !tbaa !6
  %s.ptr84 = inttoptr i64 %input83 to ptr, !dbg !143
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 7, !dbg !143
  %computed_size86 = load i64, ptr %field85, align 8, !dbg !143
  %ne = icmp ne i64 %size_value82, %computed_size86, !dbg !143
  %ne.i64 = zext i1 %ne to i64, !dbg !143
  %cond87 = trunc i64 %ne.i64 to i1, !dbg !143
  br i1 %cond87, label %then88, label %else89, !dbg !143

else77:                                           ; preds = %merge66
  br label %merge78, !dbg !143

merge78:                                          ; preds = %else77, %merge90
  %ifval94 = phi i64 [ %ifval93, %merge90 ], [ 0, %else77 ], !dbg !143
  br label %merge57, !dbg !143

then88:                                           ; preds = %then76
  %errors91 = load i64, ptr %errors, align 8, !dbg !143, !tbaa !6
  %call92 = call i64 @List.push(i64 %errors91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !143
  br label %merge90, !dbg !143

else89:                                           ; preds = %then76
  br label %merge90, !dbg !143

merge90:                                          ; preds = %else89, %then88
  %ifval93 = phi i64 [ %call92, %then88 ], [ 0, %else89 ], !dbg !143
  br label %merge78, !dbg !143
}

define i64 @packing_name(i64 %0) !dbg !146 {
entry:
  %p = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %p, align 8, !dbg !145
  %p1 = load i64, ptr %p, align 8, !dbg !145, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !145
  store i64 0, ptr %match.res, align 8, !dbg !145
  %tag = and i64 %p1, 255, !dbg !145
  %match.cmp = icmp eq i64 %tag, 0, !dbg !145
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !145

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !147
  ret i64 %match.val, !dbg !147

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !148

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !148
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !148

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !147
}

define i64 @is_packed(i64 %0) !dbg !149 {
entry:
  %p = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %p, align 8, !dbg !147
  %p1 = load i64, ptr %p, align 8, !dbg !147, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !147
  store i64 0, ptr %match.res, align 8, !dbg !147
  %tag = and i64 %p1, 255, !dbg !147
  %match.cmp = icmp eq i64 %tag, 1, !dbg !147
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !147

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !150
  ret i64 %match.val, !dbg !150

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !151

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !151

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !150
}

define internal i64 @assert_true(i64 %0, i64 %1) !dbg !152 {
entry:
  %cond = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %cond, align 8, !dbg !150
  %label = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %label, align 8, !dbg !150
  %cond1 = load i64, ptr %cond, align 8, !dbg !150, !tbaa !6
  %not.cmp = icmp eq i64 %cond1, 0, !dbg !150
  %not = zext i1 %not.cmp to i64, !dbg !150
  %cond2 = trunc i64 %not to i1, !dbg !150
  br i1 %cond2, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  %label3 = load i64, ptr %label, align 8, !dbg !150, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %label3), !dbg !150
  %call = call i64 @eprintln(i64 %concat), !dbg !150
  br label %merge, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !150
  ret i64 %ifval, !dbg !150
}

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @assert_eq_i64(i64 %0, i64 %1, i64 %2) !dbg !153 {
entry:
  %a = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %a, align 8, !dbg !150
  %b = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %b, align 8, !dbg !150
  %label = alloca i64, align 8, !dbg !150
  store i64 %2, ptr %label, align 8, !dbg !150
  %a1 = load i64, ptr %a, align 8, !dbg !150, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !150, !tbaa !6
  %ne = icmp ne i64 %a1, %b2, !dbg !150
  %ne.i64 = zext i1 %ne to i64, !dbg !150
  %cond = trunc i64 %ne.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  %label3 = load i64, ptr %label, align 8, !dbg !150, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %label3), !dbg !150
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !150
  %b5 = load i64, ptr %b, align 8, !dbg !150, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %b5), !dbg !150
  %concat6 = call i64 @__vela_string_concat(i64 %concat4, i64 %istr), !dbg !150
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !150
  %a8 = load i64, ptr %a, align 8, !dbg !150, !tbaa !6
  %istr9 = call i64 @__vela_i64_to_string(i64 %a8), !dbg !150
  %concat10 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr9), !dbg !150
  %call = call i64 @eprintln(i64 %concat10), !dbg !150
  br label %merge, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !150
  ret i64 %ifval, !dbg !150
}

declare i64 @__vela_i64_to_string(i64)

define internal i64 @add_field(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9) !dbg !154 {
entry:
  %ns = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %ns, align 8, !dbg !150
  %ts = alloca i64, align 8, !dbg !150
  store i64 %1, ptr %ts, align 8, !dbg !150
  %ss = alloca i64, align 8, !dbg !150
  store i64 %2, ptr %ss, align 8, !dbg !150
  %als = alloca i64, align 8, !dbg !150
  store i64 %3, ptr %als, align 8, !dbg !150
  %bw = alloca i64, align 8, !dbg !150
  store i64 %4, ptr %bw, align 8, !dbg !150
  %name = alloca i64, align 8, !dbg !150
  store i64 %5, ptr %name, align 8, !dbg !150
  %tn = alloca i64, align 8, !dbg !150
  store i64 %6, ptr %tn, align 8, !dbg !150
  %sz = alloca i64, align 8, !dbg !150
  store i64 %7, ptr %sz, align 8, !dbg !150
  %al = alloca i64, align 8, !dbg !150
  store i64 %8, ptr %al, align 8, !dbg !150
  %bits = alloca i64, align 8, !dbg !150
  store i64 %9, ptr %bits, align 8, !dbg !150
  %ns1 = load i64, ptr %ns, align 8, !dbg !150, !tbaa !6
  %name2 = load i64, ptr %name, align 8, !dbg !150, !tbaa !6
  %10 = call i64 @__typed_list_push_8(i64 %ns1, i64 %name2), !dbg !150
  %ts3 = load i64, ptr %ts, align 8, !dbg !150, !tbaa !6
  %tn4 = load i64, ptr %tn, align 8, !dbg !150, !tbaa !6
  %11 = call i64 @__typed_list_push_8(i64 %ts3, i64 %tn4), !dbg !150
  %ss5 = load i64, ptr %ss, align 8, !dbg !150, !tbaa !6
  %sz6 = load i64, ptr %sz, align 8, !dbg !150, !tbaa !6
  %12 = call i64 @__typed_list_push_8(i64 %ss5, i64 %sz6), !dbg !150
  %als7 = load i64, ptr %als, align 8, !dbg !150, !tbaa !6
  %al8 = load i64, ptr %al, align 8, !dbg !150, !tbaa !6
  %13 = call i64 @__typed_list_push_8(i64 %als7, i64 %al8), !dbg !150
  %bw9 = load i64, ptr %bw, align 8, !dbg !150, !tbaa !6
  %bits10 = load i64, ptr %bits, align 8, !dbg !150, !tbaa !6
  %14 = call i64 @__typed_list_push_8(i64 %bw9, i64 %bits10), !dbg !150
  ret i64 %14, !dbg !150
}

declare i64 @__typed_list_push_8(i64, i64)

define internal i64 @test_is_power_of_two() !dbg !155 {
entry:
  %call = call i64 @is_power_of_two(i64 1), !dbg !150
  %call1 = call i64 @assert_true(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !150
  %call2 = call i64 @is_power_of_two(i64 2), !dbg !150
  %call3 = call i64 @assert_true(i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !150
  %call4 = call i64 @is_power_of_two(i64 4), !dbg !150
  %call5 = call i64 @assert_true(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !150
  %call6 = call i64 @is_power_of_two(i64 8), !dbg !150
  %call7 = call i64 @assert_true(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !150
  %call8 = call i64 @is_power_of_two(i64 16), !dbg !150
  %call9 = call i64 @assert_true(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !150
  %call10 = call i64 @is_power_of_two(i64 256), !dbg !150
  %call11 = call i64 @assert_true(i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !150
  %call12 = call i64 @is_power_of_two(i64 1024), !dbg !150
  %call13 = call i64 @assert_true(i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !150
  %call14 = call i64 @is_power_of_two(i64 4096), !dbg !150
  %call15 = call i64 @assert_true(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !150
  %call16 = call i64 @is_power_of_two(i64 1048576), !dbg !150
  %call17 = call i64 @assert_true(i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !150
  %call18 = call i64 @is_power_of_two(i64 3), !dbg !150
  %not.cmp = icmp eq i64 %call18, 0, !dbg !150
  %not = zext i1 %not.cmp to i64, !dbg !150
  %call19 = call i64 @assert_true(i64 %not, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !150
  %call20 = call i64 @is_power_of_two(i64 5), !dbg !150
  %not.cmp21 = icmp eq i64 %call20, 0, !dbg !150
  %not22 = zext i1 %not.cmp21 to i64, !dbg !150
  %call23 = call i64 @assert_true(i64 %not22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !150
  %call24 = call i64 @is_power_of_two(i64 6), !dbg !150
  %not.cmp25 = icmp eq i64 %call24, 0, !dbg !150
  %not26 = zext i1 %not.cmp25 to i64, !dbg !150
  %call27 = call i64 @assert_true(i64 %not26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !150
  %call28 = call i64 @is_power_of_two(i64 0), !dbg !150
  %not.cmp29 = icmp eq i64 %call28, 0, !dbg !150
  %not30 = zext i1 %not.cmp29 to i64, !dbg !150
  %call31 = call i64 @assert_true(i64 %not30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !150
  %call32 = call i64 @is_power_of_two(i64 -1), !dbg !150
  %not.cmp33 = icmp eq i64 %call32, 0, !dbg !150
  %not34 = zext i1 %not.cmp33 to i64, !dbg !150
  %call35 = call i64 @assert_true(i64 %not34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !150
  ret i64 %call35, !dbg !150
}

define internal i64 @test_natural_align() !dbg !156 {
entry:
  %call = call i64 @natural_align(i64 1), !dbg !150
  %call1 = call i64 @assert_eq_i64(i64 %call, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !150
  %call2 = call i64 @natural_align(i64 2), !dbg !150
  %call3 = call i64 @assert_eq_i64(i64 %call2, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !150
  %call4 = call i64 @natural_align(i64 4), !dbg !150
  %call5 = call i64 @assert_eq_i64(i64 %call4, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !150
  %call6 = call i64 @natural_align(i64 8), !dbg !150
  %call7 = call i64 @assert_eq_i64(i64 %call6, i64 8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !150
  %call8 = call i64 @natural_align(i64 3), !dbg !150
  %call9 = call i64 @assert_eq_i64(i64 %call8, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !150
  %call10 = call i64 @natural_align(i64 0), !dbg !150
  %call11 = call i64 @assert_eq_i64(i64 %call10, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !150
  ret i64 %call11, !dbg !150
}

define internal i64 @test_align_up() !dbg !157 {
entry:
  %call = call i64 @align_up(i64 0, i64 4), !dbg !150
  %call1 = call i64 @assert_eq_i64(i64 %call, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !150
  %call2 = call i64 @align_up(i64 1, i64 4), !dbg !150
  %call3 = call i64 @assert_eq_i64(i64 %call2, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !150
  %call4 = call i64 @align_up(i64 3, i64 4), !dbg !150
  %call5 = call i64 @assert_eq_i64(i64 %call4, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !150
  %call6 = call i64 @align_up(i64 4, i64 4), !dbg !150
  %call7 = call i64 @assert_eq_i64(i64 %call6, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !150
  %call8 = call i64 @align_up(i64 5, i64 4), !dbg !150
  %call9 = call i64 @assert_eq_i64(i64 %call8, i64 8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !150
  %call10 = call i64 @align_up(i64 7, i64 8), !dbg !150
  %call11 = call i64 @assert_eq_i64(i64 %call10, i64 8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !150
  %call12 = call i64 @align_up(i64 9, i64 8), !dbg !150
  %call13 = call i64 @assert_eq_i64(i64 %call12, i64 16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !150
  %call14 = call i64 @align_up(i64 5, i64 1), !dbg !150
  %call15 = call i64 @assert_eq_i64(i64 %call14, i64 5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !150
  ret i64 %call15, !dbg !150
}

define internal i64 @test_compute_padding() !dbg !158 {
entry:
  %call = call i64 @compute_padding(i64 0, i64 4), !dbg !150
  %call1 = call i64 @assert_eq_i64(i64 %call, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !150
  %call2 = call i64 @compute_padding(i64 1, i64 4), !dbg !150
  %call3 = call i64 @assert_eq_i64(i64 %call2, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !150
  %call4 = call i64 @compute_padding(i64 2, i64 4), !dbg !150
  %call5 = call i64 @assert_eq_i64(i64 %call4, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !150
  %call6 = call i64 @compute_padding(i64 3, i64 4), !dbg !150
  %call7 = call i64 @assert_eq_i64(i64 %call6, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !150
  %call8 = call i64 @compute_padding(i64 4, i64 4), !dbg !150
  %call9 = call i64 @assert_eq_i64(i64 %call8, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !150
  %call10 = call i64 @compute_padding(i64 5, i64 8), !dbg !150
  %call11 = call i64 @assert_eq_i64(i64 %call10, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !150
  %call12 = call i64 @compute_padding(i64 3, i64 1), !dbg !150
  %call13 = call i64 @assert_eq_i64(i64 %call12, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !150
  ret i64 %call13, !dbg !150
}

define internal i64 @test_packed_layout() !dbg !159 {
entry:
  %ns = alloca i64, align 8, !dbg !167
  %call = call i64 @List.new(), !dbg !167
  store i64 %call, ptr %ns, align 8, !dbg !167, !tbaa !6
    #dbg_declare(ptr %ns, !161, !DIExpression(), !168)
  %ts = alloca i64, align 8, !dbg !169
  %call1 = call i64 @List.new(), !dbg !169
  store i64 %call1, ptr %ts, align 8, !dbg !169, !tbaa !6
    #dbg_declare(ptr %ts, !162, !DIExpression(), !170)
  %ss = alloca i64, align 8, !dbg !171
  %call2 = call i64 @List.new(), !dbg !171
  store i64 %call2, ptr %ss, align 8, !dbg !171, !tbaa !6
    #dbg_declare(ptr %ss, !163, !DIExpression(), !172)
  %als = alloca i64, align 8, !dbg !173
  %call3 = call i64 @List.new(), !dbg !173
  store i64 %call3, ptr %als, align 8, !dbg !173, !tbaa !6
    #dbg_declare(ptr %als, !164, !DIExpression(), !174)
  %bw = alloca i64, align 8, !dbg !175
  %call4 = call i64 @List.new(), !dbg !175
  store i64 %call4, ptr %bw, align 8, !dbg !175, !tbaa !6
    #dbg_declare(ptr %bw, !165, !DIExpression(), !176)
  %ns5 = load i64, ptr %ns, align 8, !dbg !175, !tbaa !6
  %ref = load ptr, ptr %ns, align 8, !dbg !175, !tbaa !177
  %ts6 = load i64, ptr %ts, align 8, !dbg !175, !tbaa !6
  %ref7 = load ptr, ptr %ts, align 8, !dbg !175, !tbaa !177
  %ss8 = load i64, ptr %ss, align 8, !dbg !175, !tbaa !6
  %ref9 = load ptr, ptr %ss, align 8, !dbg !175, !tbaa !177
  %als10 = load i64, ptr %als, align 8, !dbg !175, !tbaa !6
  %ref11 = load ptr, ptr %als, align 8, !dbg !175, !tbaa !177
  %bw12 = load i64, ptr %bw, align 8, !dbg !175, !tbaa !6
  %ref13 = load ptr, ptr %bw, align 8, !dbg !175, !tbaa !177
  %call14 = call i64 @add_field(ptr %ref, ptr %ref7, ptr %ref9, ptr %ref11, ptr %ref13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 1, i64 1, i64 8), !dbg !175
  %ns15 = load i64, ptr %ns, align 8, !dbg !175, !tbaa !6
  %ref16 = load ptr, ptr %ns, align 8, !dbg !175, !tbaa !177
  %ts17 = load i64, ptr %ts, align 8, !dbg !175, !tbaa !6
  %ref18 = load ptr, ptr %ts, align 8, !dbg !175, !tbaa !177
  %ss19 = load i64, ptr %ss, align 8, !dbg !175, !tbaa !6
  %ref20 = load ptr, ptr %ss, align 8, !dbg !175, !tbaa !177
  %als21 = load i64, ptr %als, align 8, !dbg !175, !tbaa !6
  %ref22 = load ptr, ptr %als, align 8, !dbg !175, !tbaa !177
  %bw23 = load i64, ptr %bw, align 8, !dbg !175, !tbaa !6
  %ref24 = load ptr, ptr %bw, align 8, !dbg !175, !tbaa !177
  %call25 = call i64 @add_field(ptr %ref16, ptr %ref18, ptr %ref20, ptr %ref22, ptr %ref24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 4, i64 4, i64 32), !dbg !175
  %ns26 = load i64, ptr %ns, align 8, !dbg !175, !tbaa !6
  %ref27 = load ptr, ptr %ns, align 8, !dbg !175, !tbaa !177
  %ts28 = load i64, ptr %ts, align 8, !dbg !175, !tbaa !6
  %ref29 = load ptr, ptr %ts, align 8, !dbg !175, !tbaa !177
  %ss30 = load i64, ptr %ss, align 8, !dbg !175, !tbaa !6
  %ref31 = load ptr, ptr %ss, align 8, !dbg !175, !tbaa !177
  %als32 = load i64, ptr %als, align 8, !dbg !175, !tbaa !6
  %ref33 = load ptr, ptr %als, align 8, !dbg !175, !tbaa !177
  %bw34 = load i64, ptr %bw, align 8, !dbg !175, !tbaa !6
  %ref35 = load ptr, ptr %bw, align 8, !dbg !175, !tbaa !177
  %call36 = call i64 @add_field(ptr %ref27, ptr %ref29, ptr %ref31, ptr %ref33, ptr %ref35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 2, i64 2, i64 16), !dbg !175
  %ns37 = load i64, ptr %ns, align 8, !dbg !179, !tbaa !6
  %ref38 = load ptr, ptr %ns, align 8, !dbg !179, !tbaa !177
  %ts39 = load i64, ptr %ts, align 8, !dbg !179, !tbaa !6
  %ref40 = load ptr, ptr %ts, align 8, !dbg !179, !tbaa !177
  %ss41 = load i64, ptr %ss, align 8, !dbg !179, !tbaa !6
  %ref42 = load ptr, ptr %ss, align 8, !dbg !179, !tbaa !177
  %als43 = load i64, ptr %als, align 8, !dbg !179, !tbaa !6
  %ref44 = load ptr, ptr %als, align 8, !dbg !179, !tbaa !177
  %bw45 = load i64, ptr %bw, align 8, !dbg !179, !tbaa !6
  %ref46 = load ptr, ptr %bw, align 8, !dbg !179, !tbaa !177
  %call47 = call i64 @compute_layout(ptr %ref38, ptr %ref40, ptr %ref42, ptr %ref44, ptr %ref46, i64 1, i64 2, i64 0, i64 0), !dbg !179
  %lay = alloca i64, align 8, !dbg !179
  store i64 %call47, ptr %lay, align 8, !dbg !179
    #dbg_declare(ptr %lay, !166, !DIExpression(), !180)
  %s.ptr = inttoptr i64 %call47 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !179
  %total_size = load i64, ptr %field, align 8, !dbg !179
  %call48 = call i64 @assert_eq_i64(i64 %total_size, i64 7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !179
  %s.ptr49 = inttoptr i64 %call47 to ptr, !dbg !179
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !179
  %alignment = load i64, ptr %field50, align 8, !dbg !179
  %call51 = call i64 @assert_eq_i64(i64 %alignment, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !179
  %s.ptr52 = inttoptr i64 %call47 to ptr, !dbg !179
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !179
  %fields = load i64, ptr %field53, align 8, !dbg !179
  %tget = call i64 @__typed_list_get_8(i64 %fields, i64 0), !dbg !179
  %s.ptr54 = inttoptr i64 %tget to ptr, !dbg !179
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 3, !dbg !179
  %byte_offset = load i64, ptr %field55, align 8, !dbg !179
  %call56 = call i64 @assert_eq_i64(i64 %byte_offset, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !179
  %s.ptr57 = inttoptr i64 %call47 to ptr, !dbg !179
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !179
  %fields59 = load i64, ptr %field58, align 8, !dbg !179
  %tget60 = call i64 @__typed_list_get_8(i64 %fields59, i64 1), !dbg !179
  %s.ptr61 = inttoptr i64 %tget60 to ptr, !dbg !179
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 3, !dbg !179
  %byte_offset63 = load i64, ptr %field62, align 8, !dbg !179
  %call64 = call i64 @assert_eq_i64(i64 %byte_offset63, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !179
  %s.ptr65 = inttoptr i64 %call47 to ptr, !dbg !179
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !179
  %fields67 = load i64, ptr %field66, align 8, !dbg !179
  %tget68 = call i64 @__typed_list_get_8(i64 %fields67, i64 2), !dbg !179
  %s.ptr69 = inttoptr i64 %tget68 to ptr, !dbg !179
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 3, !dbg !179
  %byte_offset71 = load i64, ptr %field70, align 8, !dbg !179
  %call72 = call i64 @assert_eq_i64(i64 %byte_offset71, i64 5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !179
  %s.ptr73 = inttoptr i64 %call47 to ptr, !dbg !179
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !179
  %fields75 = load i64, ptr %field74, align 8, !dbg !179
  %tget76 = call i64 @__typed_list_get_8(i64 %fields75, i64 0), !dbg !179
  %s.ptr77 = inttoptr i64 %tget76 to ptr, !dbg !179
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 6, !dbg !179
  %padding_before = load i64, ptr %field78, align 8, !dbg !179
  %call79 = call i64 @assert_eq_i64(i64 %padding_before, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !179
  %s.ptr80 = inttoptr i64 %call47 to ptr, !dbg !179
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 0, !dbg !179
  %fields82 = load i64, ptr %field81, align 8, !dbg !179
  %tget83 = call i64 @__typed_list_get_8(i64 %fields82, i64 1), !dbg !179
  %s.ptr84 = inttoptr i64 %tget83 to ptr, !dbg !179
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 6, !dbg !179
  %padding_before86 = load i64, ptr %field85, align 8, !dbg !179
  %call87 = call i64 @assert_eq_i64(i64 %padding_before86, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !179
  %s.ptr88 = inttoptr i64 %call47 to ptr, !dbg !179
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 0, !dbg !179
  %fields90 = load i64, ptr %field89, align 8, !dbg !179
  %tget91 = call i64 @__typed_list_get_8(i64 %fields90, i64 2), !dbg !179
  %s.ptr92 = inttoptr i64 %tget91 to ptr, !dbg !179
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 6, !dbg !179
  %padding_before94 = load i64, ptr %field93, align 8, !dbg !179
  %call95 = call i64 @assert_eq_i64(i64 %padding_before94, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !179
  %call96 = call i64 @has_padding(i64 %call47), !dbg !179
  %not.cmp = icmp eq i64 %call96, 0, !dbg !179
  %not = zext i1 %not.cmp to i64, !dbg !179
  %call97 = call i64 @assert_true(i64 %not, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !179
  ret i64 %call97, !dbg !179
}

define internal i64 @test_natural_alignment_layout() !dbg !181 {
entry:
  %ns = alloca i64, align 8, !dbg !189
  %call = call i64 @List.new(), !dbg !189
  store i64 %call, ptr %ns, align 8, !dbg !189, !tbaa !6
    #dbg_declare(ptr %ns, !183, !DIExpression(), !190)
  %ts = alloca i64, align 8, !dbg !191
  %call1 = call i64 @List.new(), !dbg !191
  store i64 %call1, ptr %ts, align 8, !dbg !191, !tbaa !6
    #dbg_declare(ptr %ts, !184, !DIExpression(), !192)
  %ss = alloca i64, align 8, !dbg !193
  %call2 = call i64 @List.new(), !dbg !193
  store i64 %call2, ptr %ss, align 8, !dbg !193, !tbaa !6
    #dbg_declare(ptr %ss, !185, !DIExpression(), !194)
  %als = alloca i64, align 8, !dbg !195
  %call3 = call i64 @List.new(), !dbg !195
  store i64 %call3, ptr %als, align 8, !dbg !195, !tbaa !6
    #dbg_declare(ptr %als, !186, !DIExpression(), !196)
  %bw = alloca i64, align 8, !dbg !197
  %call4 = call i64 @List.new(), !dbg !197
  store i64 %call4, ptr %bw, align 8, !dbg !197, !tbaa !6
    #dbg_declare(ptr %bw, !187, !DIExpression(), !198)
  %ns5 = load i64, ptr %ns, align 8, !dbg !197, !tbaa !6
  %ref = load ptr, ptr %ns, align 8, !dbg !197, !tbaa !177
  %ts6 = load i64, ptr %ts, align 8, !dbg !197, !tbaa !6
  %ref7 = load ptr, ptr %ts, align 8, !dbg !197, !tbaa !177
  %ss8 = load i64, ptr %ss, align 8, !dbg !197, !tbaa !6
  %ref9 = load ptr, ptr %ss, align 8, !dbg !197, !tbaa !177
  %als10 = load i64, ptr %als, align 8, !dbg !197, !tbaa !6
  %ref11 = load ptr, ptr %als, align 8, !dbg !197, !tbaa !177
  %bw12 = load i64, ptr %bw, align 8, !dbg !197, !tbaa !6
  %ref13 = load ptr, ptr %bw, align 8, !dbg !197, !tbaa !177
  %call14 = call i64 @add_field(ptr %ref, ptr %ref7, ptr %ref9, ptr %ref11, ptr %ref13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 1, i64 1, i64 8), !dbg !197
  %ns15 = load i64, ptr %ns, align 8, !dbg !197, !tbaa !6
  %ref16 = load ptr, ptr %ns, align 8, !dbg !197, !tbaa !177
  %ts17 = load i64, ptr %ts, align 8, !dbg !197, !tbaa !6
  %ref18 = load ptr, ptr %ts, align 8, !dbg !197, !tbaa !177
  %ss19 = load i64, ptr %ss, align 8, !dbg !197, !tbaa !6
  %ref20 = load ptr, ptr %ss, align 8, !dbg !197, !tbaa !177
  %als21 = load i64, ptr %als, align 8, !dbg !197, !tbaa !6
  %ref22 = load ptr, ptr %als, align 8, !dbg !197, !tbaa !177
  %bw23 = load i64, ptr %bw, align 8, !dbg !197, !tbaa !6
  %ref24 = load ptr, ptr %bw, align 8, !dbg !197, !tbaa !177
  %call25 = call i64 @add_field(ptr %ref16, ptr %ref18, ptr %ref20, ptr %ref22, ptr %ref24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 4, i64 4, i64 32), !dbg !197
  %ns26 = load i64, ptr %ns, align 8, !dbg !197, !tbaa !6
  %ref27 = load ptr, ptr %ns, align 8, !dbg !197, !tbaa !177
  %ts28 = load i64, ptr %ts, align 8, !dbg !197, !tbaa !6
  %ref29 = load ptr, ptr %ts, align 8, !dbg !197, !tbaa !177
  %ss30 = load i64, ptr %ss, align 8, !dbg !197, !tbaa !6
  %ref31 = load ptr, ptr %ss, align 8, !dbg !197, !tbaa !177
  %als32 = load i64, ptr %als, align 8, !dbg !197, !tbaa !6
  %ref33 = load ptr, ptr %als, align 8, !dbg !197, !tbaa !177
  %bw34 = load i64, ptr %bw, align 8, !dbg !197, !tbaa !6
  %ref35 = load ptr, ptr %bw, align 8, !dbg !197, !tbaa !177
  %call36 = call i64 @add_field(ptr %ref27, ptr %ref29, ptr %ref31, ptr %ref33, ptr %ref35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 2, i64 2, i64 16), !dbg !197
  %ns37 = load i64, ptr %ns, align 8, !dbg !199, !tbaa !6
  %ref38 = load ptr, ptr %ns, align 8, !dbg !199, !tbaa !177
  %ts39 = load i64, ptr %ts, align 8, !dbg !199, !tbaa !6
  %ref40 = load ptr, ptr %ts, align 8, !dbg !199, !tbaa !177
  %ss41 = load i64, ptr %ss, align 8, !dbg !199, !tbaa !6
  %ref42 = load ptr, ptr %ss, align 8, !dbg !199, !tbaa !177
  %als43 = load i64, ptr %als, align 8, !dbg !199, !tbaa !6
  %ref44 = load ptr, ptr %als, align 8, !dbg !199, !tbaa !177
  %bw45 = load i64, ptr %bw, align 8, !dbg !199, !tbaa !6
  %ref46 = load ptr, ptr %bw, align 8, !dbg !199, !tbaa !177
  %call47 = call i64 @compute_layout(ptr %ref38, ptr %ref40, ptr %ref42, ptr %ref44, ptr %ref46, i64 0, i64 2, i64 0, i64 0), !dbg !199
  %lay = alloca i64, align 8, !dbg !199
  store i64 %call47, ptr %lay, align 8, !dbg !199
    #dbg_declare(ptr %lay, !188, !DIExpression(), !200)
  %s.ptr = inttoptr i64 %call47 to ptr, !dbg !199
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !199
  %total_size = load i64, ptr %field, align 8, !dbg !199
  %call48 = call i64 @assert_eq_i64(i64 %total_size, i64 12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !199
  %s.ptr49 = inttoptr i64 %call47 to ptr, !dbg !199
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 2, !dbg !199
  %alignment = load i64, ptr %field50, align 8, !dbg !199
  %call51 = call i64 @assert_eq_i64(i64 %alignment, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !199
  %s.ptr52 = inttoptr i64 %call47 to ptr, !dbg !199
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !199
  %fields = load i64, ptr %field53, align 8, !dbg !199
  %tget = call i64 @__typed_list_get_8(i64 %fields, i64 0), !dbg !199
  %s.ptr54 = inttoptr i64 %tget to ptr, !dbg !199
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 3, !dbg !199
  %byte_offset = load i64, ptr %field55, align 8, !dbg !199
  %call56 = call i64 @assert_eq_i64(i64 %byte_offset, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !199
  %s.ptr57 = inttoptr i64 %call47 to ptr, !dbg !199
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !199
  %fields59 = load i64, ptr %field58, align 8, !dbg !199
  %tget60 = call i64 @__typed_list_get_8(i64 %fields59, i64 0), !dbg !199
  %s.ptr61 = inttoptr i64 %tget60 to ptr, !dbg !199
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 6, !dbg !199
  %padding_before = load i64, ptr %field62, align 8, !dbg !199
  %call63 = call i64 @assert_eq_i64(i64 %padding_before, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !199
  %s.ptr64 = inttoptr i64 %call47 to ptr, !dbg !199
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 0, !dbg !199
  %fields66 = load i64, ptr %field65, align 8, !dbg !199
  %tget67 = call i64 @__typed_list_get_8(i64 %fields66, i64 1), !dbg !199
  %s.ptr68 = inttoptr i64 %tget67 to ptr, !dbg !199
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !199
  %byte_offset70 = load i64, ptr %field69, align 8, !dbg !199
  %call71 = call i64 @assert_eq_i64(i64 %byte_offset70, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !199
  %s.ptr72 = inttoptr i64 %call47 to ptr, !dbg !199
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !199
  %fields74 = load i64, ptr %field73, align 8, !dbg !199
  %tget75 = call i64 @__typed_list_get_8(i64 %fields74, i64 1), !dbg !199
  %s.ptr76 = inttoptr i64 %tget75 to ptr, !dbg !199
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 6, !dbg !199
  %padding_before78 = load i64, ptr %field77, align 8, !dbg !199
  %call79 = call i64 @assert_eq_i64(i64 %padding_before78, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !199
  %s.ptr80 = inttoptr i64 %call47 to ptr, !dbg !199
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 0, !dbg !199
  %fields82 = load i64, ptr %field81, align 8, !dbg !199
  %tget83 = call i64 @__typed_list_get_8(i64 %fields82, i64 2), !dbg !199
  %s.ptr84 = inttoptr i64 %tget83 to ptr, !dbg !199
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 3, !dbg !199
  %byte_offset86 = load i64, ptr %field85, align 8, !dbg !199
  %call87 = call i64 @assert_eq_i64(i64 %byte_offset86, i64 8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !199
  %call88 = call i64 @has_padding(i64 %call47), !dbg !199
  %call89 = call i64 @assert_true(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !199
  ret i64 %call89, !dbg !199
}

define internal i64 @test_custom_alignment() !dbg !201 {
entry:
  %ns = alloca i64, align 8, !dbg !215
  %call = call i64 @List.new(), !dbg !215
  store i64 %call, ptr %ns, align 8, !dbg !215, !tbaa !6
    #dbg_declare(ptr %ns, !203, !DIExpression(), !216)
  %ts = alloca i64, align 8, !dbg !217
  %call1 = call i64 @List.new(), !dbg !217
  store i64 %call1, ptr %ts, align 8, !dbg !217, !tbaa !6
    #dbg_declare(ptr %ts, !204, !DIExpression(), !218)
  %ss = alloca i64, align 8, !dbg !219
  %call2 = call i64 @List.new(), !dbg !219
  store i64 %call2, ptr %ss, align 8, !dbg !219, !tbaa !6
    #dbg_declare(ptr %ss, !205, !DIExpression(), !220)
  %als = alloca i64, align 8, !dbg !221
  %call3 = call i64 @List.new(), !dbg !221
  store i64 %call3, ptr %als, align 8, !dbg !221, !tbaa !6
    #dbg_declare(ptr %als, !206, !DIExpression(), !222)
  %bw = alloca i64, align 8, !dbg !223
  %call4 = call i64 @List.new(), !dbg !223
  store i64 %call4, ptr %bw, align 8, !dbg !223, !tbaa !6
    #dbg_declare(ptr %bw, !207, !DIExpression(), !224)
  %ns5 = load i64, ptr %ns, align 8, !dbg !223, !tbaa !6
  %ref = load ptr, ptr %ns, align 8, !dbg !223, !tbaa !177
  %ts6 = load i64, ptr %ts, align 8, !dbg !223, !tbaa !6
  %ref7 = load ptr, ptr %ts, align 8, !dbg !223, !tbaa !177
  %ss8 = load i64, ptr %ss, align 8, !dbg !223, !tbaa !6
  %ref9 = load ptr, ptr %ss, align 8, !dbg !223, !tbaa !177
  %als10 = load i64, ptr %als, align 8, !dbg !223, !tbaa !6
  %ref11 = load ptr, ptr %als, align 8, !dbg !223, !tbaa !177
  %bw12 = load i64, ptr %bw, align 8, !dbg !223, !tbaa !6
  %ref13 = load ptr, ptr %bw, align 8, !dbg !223, !tbaa !177
  %call14 = call i64 @add_field(ptr %ref, ptr %ref7, ptr %ref9, ptr %ref11, ptr %ref13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 1, i64 1, i64 8), !dbg !223
  %ns15 = load i64, ptr %ns, align 8, !dbg !223, !tbaa !6
  %ref16 = load ptr, ptr %ns, align 8, !dbg !223, !tbaa !177
  %ts17 = load i64, ptr %ts, align 8, !dbg !223, !tbaa !6
  %ref18 = load ptr, ptr %ts, align 8, !dbg !223, !tbaa !177
  %ss19 = load i64, ptr %ss, align 8, !dbg !223, !tbaa !6
  %ref20 = load ptr, ptr %ss, align 8, !dbg !223, !tbaa !177
  %als21 = load i64, ptr %als, align 8, !dbg !223, !tbaa !6
  %ref22 = load ptr, ptr %als, align 8, !dbg !223, !tbaa !177
  %bw23 = load i64, ptr %bw, align 8, !dbg !223, !tbaa !6
  %ref24 = load ptr, ptr %bw, align 8, !dbg !223, !tbaa !177
  %call25 = call i64 @add_field(ptr %ref16, ptr %ref18, ptr %ref20, ptr %ref22, ptr %ref24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 2, i64 2, i64 16), !dbg !223
  %ns26 = load i64, ptr %ns, align 8, !dbg !225, !tbaa !6
  %ref27 = load ptr, ptr %ns, align 8, !dbg !225, !tbaa !177
  %ts28 = load i64, ptr %ts, align 8, !dbg !225, !tbaa !6
  %ref29 = load ptr, ptr %ts, align 8, !dbg !225, !tbaa !177
  %ss30 = load i64, ptr %ss, align 8, !dbg !225, !tbaa !6
  %ref31 = load ptr, ptr %ss, align 8, !dbg !225, !tbaa !177
  %als32 = load i64, ptr %als, align 8, !dbg !225, !tbaa !6
  %ref33 = load ptr, ptr %als, align 8, !dbg !225, !tbaa !177
  %bw34 = load i64, ptr %bw, align 8, !dbg !225, !tbaa !6
  %ref35 = load ptr, ptr %bw, align 8, !dbg !225, !tbaa !177
  %call36 = call i64 @compute_layout(ptr %ref27, ptr %ref29, ptr %ref31, ptr %ref33, ptr %ref35, i64 0, i64 2, i64 8, i64 0), !dbg !225
  %lay = alloca i64, align 8, !dbg !225
  store i64 %call36, ptr %lay, align 8, !dbg !225
    #dbg_declare(ptr %lay, !208, !DIExpression(), !226)
  %s.ptr = inttoptr i64 %call36 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !225
  %fields = load i64, ptr %field, align 8, !dbg !225
  %tget = call i64 @__typed_list_get_8(i64 %fields, i64 0), !dbg !225
  %s.ptr37 = inttoptr i64 %tget to ptr, !dbg !225
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !225
  %byte_offset = load i64, ptr %field38, align 8, !dbg !225
  %call39 = call i64 @assert_eq_i64(i64 %byte_offset, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !225
  %s.ptr40 = inttoptr i64 %call36 to ptr, !dbg !225
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !225
  %fields42 = load i64, ptr %field41, align 8, !dbg !225
  %tget43 = call i64 @__typed_list_get_8(i64 %fields42, i64 1), !dbg !225
  %s.ptr44 = inttoptr i64 %tget43 to ptr, !dbg !225
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 3, !dbg !225
  %byte_offset46 = load i64, ptr %field45, align 8, !dbg !225
  %call47 = call i64 @assert_eq_i64(i64 %byte_offset46, i64 2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !225
  %s.ptr48 = inttoptr i64 %call36 to ptr, !dbg !225
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !225
  %alignment = load i64, ptr %field49, align 8, !dbg !225
  %call50 = call i64 @assert_eq_i64(i64 %alignment, i64 8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !225
  %s.ptr51 = inttoptr i64 %call36 to ptr, !dbg !225
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 1, !dbg !225
  %total_size = load i64, ptr %field52, align 8, !dbg !225
  %call53 = call i64 @assert_eq_i64(i64 %total_size, i64 8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !225
  %ns2 = alloca i64, align 8, !dbg !227
  %call54 = call i64 @List.new(), !dbg !227
  store i64 %call54, ptr %ns2, align 8, !dbg !227, !tbaa !6
    #dbg_declare(ptr %ns2, !209, !DIExpression(), !228)
  %ts2 = alloca i64, align 8, !dbg !229
  %call55 = call i64 @List.new(), !dbg !229
  store i64 %call55, ptr %ts2, align 8, !dbg !229, !tbaa !6
    #dbg_declare(ptr %ts2, !210, !DIExpression(), !230)
  %ss2 = alloca i64, align 8, !dbg !231
  %call56 = call i64 @List.new(), !dbg !231
  store i64 %call56, ptr %ss2, align 8, !dbg !231, !tbaa !6
    #dbg_declare(ptr %ss2, !211, !DIExpression(), !232)
  %als2 = alloca i64, align 8, !dbg !233
  %call57 = call i64 @List.new(), !dbg !233
  store i64 %call57, ptr %als2, align 8, !dbg !233, !tbaa !6
    #dbg_declare(ptr %als2, !212, !DIExpression(), !234)
  %bw2 = alloca i64, align 8, !dbg !235
  %call58 = call i64 @List.new(), !dbg !235
  store i64 %call58, ptr %bw2, align 8, !dbg !235, !tbaa !6
    #dbg_declare(ptr %bw2, !213, !DIExpression(), !236)
  %ns259 = load i64, ptr %ns2, align 8, !dbg !235, !tbaa !6
  %ref60 = load ptr, ptr %ns2, align 8, !dbg !235, !tbaa !177
  %ts261 = load i64, ptr %ts2, align 8, !dbg !235, !tbaa !6
  %ref62 = load ptr, ptr %ts2, align 8, !dbg !235, !tbaa !177
  %ss263 = load i64, ptr %ss2, align 8, !dbg !235, !tbaa !6
  %ref64 = load ptr, ptr %ss2, align 8, !dbg !235, !tbaa !177
  %als265 = load i64, ptr %als2, align 8, !dbg !235, !tbaa !6
  %ref66 = load ptr, ptr %als2, align 8, !dbg !235, !tbaa !177
  %bw267 = load i64, ptr %bw2, align 8, !dbg !235, !tbaa !6
  %ref68 = load ptr, ptr %bw2, align 8, !dbg !235, !tbaa !177
  %call69 = call i64 @add_field(ptr %ref60, ptr %ref62, ptr %ref64, ptr %ref66, ptr %ref68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), i64 1, i64 1, i64 8), !dbg !235
  %ns270 = load i64, ptr %ns2, align 8, !dbg !235, !tbaa !6
  %ref71 = load ptr, ptr %ns2, align 8, !dbg !235, !tbaa !177
  %ts272 = load i64, ptr %ts2, align 8, !dbg !235, !tbaa !6
  %ref73 = load ptr, ptr %ts2, align 8, !dbg !235, !tbaa !177
  %ss274 = load i64, ptr %ss2, align 8, !dbg !235, !tbaa !6
  %ref75 = load ptr, ptr %ss2, align 8, !dbg !235, !tbaa !177
  %als276 = load i64, ptr %als2, align 8, !dbg !235, !tbaa !6
  %ref77 = load ptr, ptr %als2, align 8, !dbg !235, !tbaa !177
  %bw278 = load i64, ptr %bw2, align 8, !dbg !235, !tbaa !6
  %ref79 = load ptr, ptr %bw2, align 8, !dbg !235, !tbaa !177
  %call80 = call i64 @add_field(ptr %ref71, ptr %ref73, ptr %ref75, ptr %ref77, ptr %ref79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), i64 2, i64 2, i64 16), !dbg !235
  %ns281 = load i64, ptr %ns2, align 8, !dbg !235, !tbaa !6
  %ref82 = load ptr, ptr %ns2, align 8, !dbg !235, !tbaa !177
  %ts283 = load i64, ptr %ts2, align 8, !dbg !235, !tbaa !6
  %ref84 = load ptr, ptr %ts2, align 8, !dbg !235, !tbaa !177
  %ss285 = load i64, ptr %ss2, align 8, !dbg !235, !tbaa !6
  %ref86 = load ptr, ptr %ss2, align 8, !dbg !235, !tbaa !177
  %als287 = load i64, ptr %als2, align 8, !dbg !235, !tbaa !6
  %ref88 = load ptr, ptr %als2, align 8, !dbg !235, !tbaa !177
  %bw289 = load i64, ptr %bw2, align 8, !dbg !235, !tbaa !6
  %ref90 = load ptr, ptr %bw2, align 8, !dbg !235, !tbaa !177
  %call91 = call i64 @add_field(ptr %ref82, ptr %ref84, ptr %ref86, ptr %ref88, ptr %ref90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), i64 1, i64 1, i64 8), !dbg !235
  %ns292 = load i64, ptr %ns2, align 8, !dbg !237, !tbaa !6
  %ref93 = load ptr, ptr %ns2, align 8, !dbg !237, !tbaa !177
  %ts294 = load i64, ptr %ts2, align 8, !dbg !237, !tbaa !6
  %ref95 = load ptr, ptr %ts2, align 8, !dbg !237, !tbaa !177
  %ss296 = load i64, ptr %ss2, align 8, !dbg !237, !tbaa !6
  %ref97 = load ptr, ptr %ss2, align 8, !dbg !237, !tbaa !177
  %als298 = load i64, ptr %als2, align 8, !dbg !237, !tbaa !6
  %ref99 = load ptr, ptr %als2, align 8, !dbg !237, !tbaa !177
  %bw2100 = load i64, ptr %bw2, align 8, !dbg !237, !tbaa !6
  %ref101 = load ptr, ptr %bw2, align 8, !dbg !237, !tbaa !177
  %call102 = call i64 @compute_layout(ptr %ref93, ptr %ref95, ptr %ref97, ptr %ref99, ptr %ref101, i64 1, i64 2, i64 4, i64 0), !dbg !237
  %lay2 = alloca i64, align 8, !dbg !237
  store i64 %call102, ptr %lay2, align 8, !dbg !237
    #dbg_declare(ptr %lay2, !214, !DIExpression(), !238)
  %s.ptr103 = inttoptr i64 %call102 to ptr, !dbg !237
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 0, !dbg !237
  %fields105 = load i64, ptr %field104, align 8, !dbg !237
  %tget106 = call i64 @__typed_list_get_8(i64 %fields105, i64 0), !dbg !237
  %s.ptr107 = inttoptr i64 %tget106 to ptr, !dbg !237
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 3, !dbg !237
  %byte_offset109 = load i64, ptr %field108, align 8, !dbg !237
  %call110 = call i64 @assert_eq_i64(i64 %byte_offset109, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !237
  %s.ptr111 = inttoptr i64 %call102 to ptr, !dbg !237
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 0, !dbg !237
  %fields113 = load i64, ptr %field112, align 8, !dbg !237
  %tget114 = call i64 @__typed_list_get_8(i64 %fields113, i64 1), !dbg !237
  %s.ptr115 = inttoptr i64 %tget114 to ptr, !dbg !237
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 3, !dbg !237
  %byte_offset117 = load i64, ptr %field116, align 8, !dbg !237
  %call118 = call i64 @assert_eq_i64(i64 %byte_offset117, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !237
  %s.ptr119 = inttoptr i64 %call102 to ptr, !dbg !237
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 0, !dbg !237
  %fields121 = load i64, ptr %field120, align 8, !dbg !237
  %tget122 = call i64 @__typed_list_get_8(i64 %fields121, i64 2), !dbg !237
  %s.ptr123 = inttoptr i64 %tget122 to ptr, !dbg !237
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 3, !dbg !237
  %byte_offset125 = load i64, ptr %field124, align 8, !dbg !237
  %call126 = call i64 @assert_eq_i64(i64 %byte_offset125, i64 3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !237
  %s.ptr127 = inttoptr i64 %call102 to ptr, !dbg !237
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 1, !dbg !237
  %total_size129 = load i64, ptr %field128, align 8, !dbg !237
  %call130 = call i64 @assert_eq_i64(i64 %total_size129, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !237
  %s.ptr131 = inttoptr i64 %call102 to ptr, !dbg !237
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 2, !dbg !237
  %alignment133 = load i64, ptr %field132, align 8, !dbg !237
  %call134 = call i64 @assert_eq_i64(i64 %alignment133, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !237
  ret i64 %call134, !dbg !237
}

define internal i64 @test_size_assertion() !dbg !239 {
entry:
  %l1 = alloca i64, align 8, !dbg !244
  %call = call i64 @StructLayout.with_size_assert(i64 1, i64 2, i64 0, i64 7), !dbg !244
  store i64 %call, ptr %l1, align 8, !dbg !244, !tbaa !6
    #dbg_declare(ptr %l1, !241, !DIExpression(), !245)
  %l11 = load i64, ptr %l1, align 8, !dbg !246, !tbaa !6
  %s.ptr = inttoptr i64 %l11 to ptr, !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !246
  store i64 7, ptr %field, align 8, !dbg !246
  %l12 = load i64, ptr %l1, align 8, !dbg !246, !tbaa !6
  %ref = load ptr, ptr %l1, align 8, !dbg !246, !tbaa !177
  %call3 = call i64 @validate_size_assertion(ptr %ref), !dbg !246
  %call4 = call i64 @assert_true(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !246
  %l2 = alloca i64, align 8, !dbg !247
  %call5 = call i64 @StructLayout.with_size_assert(i64 1, i64 2, i64 0, i64 8), !dbg !247
  store i64 %call5, ptr %l2, align 8, !dbg !247, !tbaa !6
    #dbg_declare(ptr %l2, !242, !DIExpression(), !248)
  %l26 = load i64, ptr %l2, align 8, !dbg !249, !tbaa !6
  %s.ptr7 = inttoptr i64 %l26 to ptr, !dbg !249
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !249
  store i64 7, ptr %field8, align 8, !dbg !249
  %l29 = load i64, ptr %l2, align 8, !dbg !249, !tbaa !6
  %ref10 = load ptr, ptr %l2, align 8, !dbg !249, !tbaa !177
  %call11 = call i64 @validate_size_assertion(ptr %ref10), !dbg !249
  %not.cmp = icmp eq i64 %call11, 0, !dbg !249
  %not = zext i1 %not.cmp to i64, !dbg !249
  %call12 = call i64 @assert_true(i64 %not, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !249
  %l3 = alloca i64, align 8, !dbg !250
  %call13 = call i64 @StructLayout.new(i64 0, i64 2, i64 0), !dbg !250
  store i64 %call13, ptr %l3, align 8, !dbg !250, !tbaa !6
    #dbg_declare(ptr %l3, !243, !DIExpression(), !251)
  %l314 = load i64, ptr %l3, align 8, !dbg !252, !tbaa !6
  %s.ptr15 = inttoptr i64 %l314 to ptr, !dbg !252
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !252
  store i64 42, ptr %field16, align 8, !dbg !252
  %l317 = load i64, ptr %l3, align 8, !dbg !252, !tbaa !6
  %ref18 = load ptr, ptr %l3, align 8, !dbg !252, !tbaa !177
  %call19 = call i64 @validate_size_assertion(ptr %ref18), !dbg !252
  %call20 = call i64 @assert_true(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !252
  ret i64 %call20, !dbg !252
}

define internal i64 @test_endian_swap() !dbg !253 {
entry:
  %call = call i64 @needs_swap(i64 0, i64 0), !dbg !252
  %not.cmp = icmp eq i64 %call, 0, !dbg !252
  %not = zext i1 %not.cmp to i64, !dbg !252
  %call1 = call i64 @assert_true(i64 %not, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !252
  %call2 = call i64 @needs_swap(i64 1, i64 1), !dbg !252
  %not.cmp3 = icmp eq i64 %call2, 0, !dbg !252
  %not4 = zext i1 %not.cmp3 to i64, !dbg !252
  %call5 = call i64 @assert_true(i64 %not4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !252
  %call6 = call i64 @needs_swap(i64 0, i64 1), !dbg !252
  %call7 = call i64 @assert_true(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !252
  %call8 = call i64 @needs_swap(i64 1, i64 0), !dbg !252
  %call9 = call i64 @assert_true(i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !252
  %call10 = call i64 @needs_swap(i64 2, i64 1), !dbg !252
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !252
  %not12 = zext i1 %not.cmp11 to i64, !dbg !252
  %call13 = call i64 @assert_true(i64 %not12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !252
  %call14 = call i64 @needs_swap(i64 0, i64 2), !dbg !252
  %not.cmp15 = icmp eq i64 %call14, 0, !dbg !252
  %not16 = zext i1 %not.cmp15 to i64, !dbg !252
  %call17 = call i64 @assert_true(i64 %not16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !252
  %call18 = call i64 @needs_swap(i64 2, i64 2), !dbg !252
  %not.cmp19 = icmp eq i64 %call18, 0, !dbg !252
  %not20 = zext i1 %not.cmp19 to i64, !dbg !252
  %call21 = call i64 @assert_true(i64 %not20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !252
  ret i64 %call21, !dbg !252
}

define internal i64 @test_validation() !dbg !254 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !261
  store i64 0, ptr %field, align 8, !dbg !261
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !261
  store i64 0, ptr %field1, align 8, !dbg !261
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !261
  store i64 0, ptr %field2, align 8, !dbg !261
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !261
  store i64 1, ptr %field3, align 8, !dbg !261
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !261
  store i64 1, ptr %field4, align 8, !dbg !261
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !261
  store i64 0, ptr %field5, align 8, !dbg !261
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !261
  store i64 0, ptr %field6, align 8, !dbg !261
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !261
  store i64 0, ptr %field7, align 8, !dbg !261
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !261
  %in1 = alloca i64, align 8, !dbg !261
  store i64 %struct.i64, ptr %in1, align 8, !dbg !261
    #dbg_declare(ptr %in1, !256, !DIExpression(), !262)
  %call = call i64 @validate_layout_annotations(i64 %struct.i64), !dbg !261
  %call8 = call i64 @List.len(i64 %call), !dbg !261
  %gt = icmp sgt i64 %call8, 0, !dbg !261
  %gt.i64 = zext i1 %gt to i64, !dbg !261
  %call9 = call i64 @assert_true(i64 %gt.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !261
  %struct10 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !263
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 0, !dbg !263
  store i64 0, ptr %field11, align 8, !dbg !263
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 1, !dbg !263
  store i64 1, ptr %field12, align 8, !dbg !263
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 2, !dbg !263
  store i64 3, ptr %field13, align 8, !dbg !263
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 3, !dbg !263
  store i64 0, ptr %field14, align 8, !dbg !263
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 4, !dbg !263
  store i64 0, ptr %field15, align 8, !dbg !263
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 5, !dbg !263
  store i64 0, ptr %field16, align 8, !dbg !263
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 6, !dbg !263
  store i64 0, ptr %field17, align 8, !dbg !263
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 7, !dbg !263
  store i64 0, ptr %field18, align 8, !dbg !263
  %struct.i6419 = ptrtoint ptr %struct10 to i64, !dbg !263
  %in2 = alloca i64, align 8, !dbg !263
  store i64 %struct.i6419, ptr %in2, align 8, !dbg !263
    #dbg_declare(ptr %in2, !257, !DIExpression(), !264)
  %call20 = call i64 @validate_layout_annotations(i64 %struct.i6419), !dbg !263
  %call21 = call i64 @List.len(i64 %call20), !dbg !263
  %gt22 = icmp sgt i64 %call21, 0, !dbg !263
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !263
  %call24 = call i64 @assert_true(i64 %gt.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !263
  %struct25 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !265
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 0, !dbg !265
  store i64 0, ptr %field26, align 8, !dbg !265
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 1, !dbg !265
  store i64 0, ptr %field27, align 8, !dbg !265
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 2, !dbg !265
  store i64 0, ptr %field28, align 8, !dbg !265
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 3, !dbg !265
  store i64 0, ptr %field29, align 8, !dbg !265
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 4, !dbg !265
  store i64 0, ptr %field30, align 8, !dbg !265
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 5, !dbg !265
  store i64 1, ptr %field31, align 8, !dbg !265
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 6, !dbg !265
  store i64 16, ptr %field32, align 8, !dbg !265
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct25, i32 0, i32 7, !dbg !265
  store i64 12, ptr %field33, align 8, !dbg !265
  %struct.i6434 = ptrtoint ptr %struct25 to i64, !dbg !265
  %in3 = alloca i64, align 8, !dbg !265
  store i64 %struct.i6434, ptr %in3, align 8, !dbg !265
    #dbg_declare(ptr %in3, !258, !DIExpression(), !266)
  %call35 = call i64 @validate_layout_annotations(i64 %struct.i6434), !dbg !265
  %call36 = call i64 @List.len(i64 %call35), !dbg !265
  %gt37 = icmp sgt i64 %call36, 0, !dbg !265
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !265
  %call39 = call i64 @assert_true(i64 %gt.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !265
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !267
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !267
  store i64 1, ptr %field41, align 8, !dbg !267
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !267
  store i64 1, ptr %field42, align 8, !dbg !267
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !267
  store i64 8, ptr %field43, align 8, !dbg !267
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 3, !dbg !267
  store i64 0, ptr %field44, align 8, !dbg !267
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 4, !dbg !267
  store i64 0, ptr %field45, align 8, !dbg !267
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 5, !dbg !267
  store i64 0, ptr %field46, align 8, !dbg !267
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 6, !dbg !267
  store i64 0, ptr %field47, align 8, !dbg !267
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 7, !dbg !267
  store i64 0, ptr %field48, align 8, !dbg !267
  %struct.i6449 = ptrtoint ptr %struct40 to i64, !dbg !267
  %in4 = alloca i64, align 8, !dbg !267
  store i64 %struct.i6449, ptr %in4, align 8, !dbg !267
    #dbg_declare(ptr %in4, !259, !DIExpression(), !268)
  %call50 = call i64 @validate_layout_annotations(i64 %struct.i6449), !dbg !267
  %call51 = call i64 @List.len(i64 %call50), !dbg !267
  %eq = icmp eq i64 %call51, 0, !dbg !267
  %eq.i64 = zext i1 %eq to i64, !dbg !267
  %call52 = call i64 @assert_true(i64 %eq.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !267
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !269
  store i64 0, ptr %field54, align 8, !dbg !269
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !269
  store i64 0, ptr %field55, align 8, !dbg !269
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 2, !dbg !269
  store i64 0, ptr %field56, align 8, !dbg !269
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 3, !dbg !269
  store i64 0, ptr %field57, align 8, !dbg !269
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 4, !dbg !269
  store i64 0, ptr %field58, align 8, !dbg !269
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 5, !dbg !269
  store i64 0, ptr %field59, align 8, !dbg !269
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 6, !dbg !269
  store i64 0, ptr %field60, align 8, !dbg !269
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct53, i32 0, i32 7, !dbg !269
  store i64 0, ptr %field61, align 8, !dbg !269
  %struct.i6462 = ptrtoint ptr %struct53 to i64, !dbg !269
  %in5 = alloca i64, align 8, !dbg !269
  store i64 %struct.i6462, ptr %in5, align 8, !dbg !269
    #dbg_declare(ptr %in5, !260, !DIExpression(), !270)
  %call63 = call i64 @validate_layout_annotations(i64 %struct.i6462), !dbg !269
  %call64 = call i64 @List.len(i64 %call63), !dbg !269
  %eq65 = icmp eq i64 %call64, 0, !dbg !269
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !269
  %call67 = call i64 @assert_true(i64 %eq.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !269
  ret i64 %call67, !dbg !269
}

define internal i64 @test_field_offset_lookup() !dbg !271 {
entry:
  %ns = alloca i64, align 8, !dbg !279
  %call = call i64 @List.new(), !dbg !279
  store i64 %call, ptr %ns, align 8, !dbg !279, !tbaa !6
    #dbg_declare(ptr %ns, !273, !DIExpression(), !280)
  %ts = alloca i64, align 8, !dbg !281
  %call1 = call i64 @List.new(), !dbg !281
  store i64 %call1, ptr %ts, align 8, !dbg !281, !tbaa !6
    #dbg_declare(ptr %ts, !274, !DIExpression(), !282)
  %ss = alloca i64, align 8, !dbg !283
  %call2 = call i64 @List.new(), !dbg !283
  store i64 %call2, ptr %ss, align 8, !dbg !283, !tbaa !6
    #dbg_declare(ptr %ss, !275, !DIExpression(), !284)
  %als = alloca i64, align 8, !dbg !285
  %call3 = call i64 @List.new(), !dbg !285
  store i64 %call3, ptr %als, align 8, !dbg !285, !tbaa !6
    #dbg_declare(ptr %als, !276, !DIExpression(), !286)
  %bw = alloca i64, align 8, !dbg !287
  %call4 = call i64 @List.new(), !dbg !287
  store i64 %call4, ptr %bw, align 8, !dbg !287, !tbaa !6
    #dbg_declare(ptr %bw, !277, !DIExpression(), !288)
  %ns5 = load i64, ptr %ns, align 8, !dbg !287, !tbaa !6
  %ref = load ptr, ptr %ns, align 8, !dbg !287, !tbaa !177
  %ts6 = load i64, ptr %ts, align 8, !dbg !287, !tbaa !6
  %ref7 = load ptr, ptr %ts, align 8, !dbg !287, !tbaa !177
  %ss8 = load i64, ptr %ss, align 8, !dbg !287, !tbaa !6
  %ref9 = load ptr, ptr %ss, align 8, !dbg !287, !tbaa !177
  %als10 = load i64, ptr %als, align 8, !dbg !287, !tbaa !6
  %ref11 = load ptr, ptr %als, align 8, !dbg !287, !tbaa !177
  %bw12 = load i64, ptr %bw, align 8, !dbg !287, !tbaa !6
  %ref13 = load ptr, ptr %bw, align 8, !dbg !287, !tbaa !177
  %call14 = call i64 @add_field(ptr %ref, ptr %ref7, ptr %ref9, ptr %ref11, ptr %ref13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), i64 4, i64 4, i64 32), !dbg !287
  %ns15 = load i64, ptr %ns, align 8, !dbg !287, !tbaa !6
  %ref16 = load ptr, ptr %ns, align 8, !dbg !287, !tbaa !177
  %ts17 = load i64, ptr %ts, align 8, !dbg !287, !tbaa !6
  %ref18 = load ptr, ptr %ts, align 8, !dbg !287, !tbaa !177
  %ss19 = load i64, ptr %ss, align 8, !dbg !287, !tbaa !6
  %ref20 = load ptr, ptr %ss, align 8, !dbg !287, !tbaa !177
  %als21 = load i64, ptr %als, align 8, !dbg !287, !tbaa !6
  %ref22 = load ptr, ptr %als, align 8, !dbg !287, !tbaa !177
  %bw23 = load i64, ptr %bw, align 8, !dbg !287, !tbaa !6
  %ref24 = load ptr, ptr %bw, align 8, !dbg !287, !tbaa !177
  %call25 = call i64 @add_field(ptr %ref16, ptr %ref18, ptr %ref20, ptr %ref22, ptr %ref24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), i64 8, i64 8, i64 64), !dbg !287
  %ns26 = load i64, ptr %ns, align 8, !dbg !289, !tbaa !6
  %ref27 = load ptr, ptr %ns, align 8, !dbg !289, !tbaa !177
  %ts28 = load i64, ptr %ts, align 8, !dbg !289, !tbaa !6
  %ref29 = load ptr, ptr %ts, align 8, !dbg !289, !tbaa !177
  %ss30 = load i64, ptr %ss, align 8, !dbg !289, !tbaa !6
  %ref31 = load ptr, ptr %ss, align 8, !dbg !289, !tbaa !177
  %als32 = load i64, ptr %als, align 8, !dbg !289, !tbaa !6
  %ref33 = load ptr, ptr %als, align 8, !dbg !289, !tbaa !177
  %bw34 = load i64, ptr %bw, align 8, !dbg !289, !tbaa !6
  %ref35 = load ptr, ptr %bw, align 8, !dbg !289, !tbaa !177
  %call36 = call i64 @compute_layout(ptr %ref27, ptr %ref29, ptr %ref31, ptr %ref33, ptr %ref35, i64 0, i64 2, i64 0, i64 0), !dbg !289
  %lay = alloca i64, align 8, !dbg !289
  store i64 %call36, ptr %lay, align 8, !dbg !289
    #dbg_declare(ptr %lay, !278, !DIExpression(), !290)
  %call37 = call i64 @field_offset(i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !289
  %call38 = call i64 @assert_eq_i64(i64 %call37, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !289
  %call39 = call i64 @field_offset(i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !289
  %call40 = call i64 @assert_eq_i64(i64 %call39, i64 8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !289
  %call41 = call i64 @field_offset(i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !289
  %call42 = call i64 @assert_eq_i64(i64 %call41, i64 -1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !289
  ret i64 %call42, !dbg !289
}

define internal i64 @test_swap_collection() !dbg !291 {
entry:
  %ns = alloca i64, align 8, !dbg !300
  %call = call i64 @List.new(), !dbg !300
  store i64 %call, ptr %ns, align 8, !dbg !300, !tbaa !6
    #dbg_declare(ptr %ns, !293, !DIExpression(), !301)
  %ts = alloca i64, align 8, !dbg !302
  %call1 = call i64 @List.new(), !dbg !302
  store i64 %call1, ptr %ts, align 8, !dbg !302, !tbaa !6
    #dbg_declare(ptr %ts, !294, !DIExpression(), !303)
  %ss = alloca i64, align 8, !dbg !304
  %call2 = call i64 @List.new(), !dbg !304
  store i64 %call2, ptr %ss, align 8, !dbg !304, !tbaa !6
    #dbg_declare(ptr %ss, !295, !DIExpression(), !305)
  %als = alloca i64, align 8, !dbg !306
  %call3 = call i64 @List.new(), !dbg !306
  store i64 %call3, ptr %als, align 8, !dbg !306, !tbaa !6
    #dbg_declare(ptr %als, !296, !DIExpression(), !307)
  %bw = alloca i64, align 8, !dbg !308
  %call4 = call i64 @List.new(), !dbg !308
  store i64 %call4, ptr %bw, align 8, !dbg !308, !tbaa !6
    #dbg_declare(ptr %bw, !297, !DIExpression(), !309)
  %ns5 = load i64, ptr %ns, align 8, !dbg !308, !tbaa !6
  %ref = load ptr, ptr %ns, align 8, !dbg !308, !tbaa !177
  %ts6 = load i64, ptr %ts, align 8, !dbg !308, !tbaa !6
  %ref7 = load ptr, ptr %ts, align 8, !dbg !308, !tbaa !177
  %ss8 = load i64, ptr %ss, align 8, !dbg !308, !tbaa !6
  %ref9 = load ptr, ptr %ss, align 8, !dbg !308, !tbaa !177
  %als10 = load i64, ptr %als, align 8, !dbg !308, !tbaa !6
  %ref11 = load ptr, ptr %als, align 8, !dbg !308, !tbaa !177
  %bw12 = load i64, ptr %bw, align 8, !dbg !308, !tbaa !6
  %ref13 = load ptr, ptr %bw, align 8, !dbg !308, !tbaa !177
  %call14 = call i64 @add_field(ptr %ref, ptr %ref7, ptr %ref9, ptr %ref11, ptr %ref13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), i64 1, i64 1, i64 8), !dbg !308
  %ns15 = load i64, ptr %ns, align 8, !dbg !308, !tbaa !6
  %ref16 = load ptr, ptr %ns, align 8, !dbg !308, !tbaa !177
  %ts17 = load i64, ptr %ts, align 8, !dbg !308, !tbaa !6
  %ref18 = load ptr, ptr %ts, align 8, !dbg !308, !tbaa !177
  %ss19 = load i64, ptr %ss, align 8, !dbg !308, !tbaa !6
  %ref20 = load ptr, ptr %ss, align 8, !dbg !308, !tbaa !177
  %als21 = load i64, ptr %als, align 8, !dbg !308, !tbaa !6
  %ref22 = load ptr, ptr %als, align 8, !dbg !308, !tbaa !177
  %bw23 = load i64, ptr %bw, align 8, !dbg !308, !tbaa !6
  %ref24 = load ptr, ptr %bw, align 8, !dbg !308, !tbaa !177
  %call25 = call i64 @add_field(ptr %ref16, ptr %ref18, ptr %ref20, ptr %ref22, ptr %ref24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64), i64 4, i64 4, i64 32), !dbg !308
  %ns26 = load i64, ptr %ns, align 8, !dbg !310, !tbaa !6
  %ref27 = load ptr, ptr %ns, align 8, !dbg !310, !tbaa !177
  %ts28 = load i64, ptr %ts, align 8, !dbg !310, !tbaa !6
  %ref29 = load ptr, ptr %ts, align 8, !dbg !310, !tbaa !177
  %ss30 = load i64, ptr %ss, align 8, !dbg !310, !tbaa !6
  %ref31 = load ptr, ptr %ss, align 8, !dbg !310, !tbaa !177
  %als32 = load i64, ptr %als, align 8, !dbg !310, !tbaa !6
  %ref33 = load ptr, ptr %als, align 8, !dbg !310, !tbaa !177
  %bw34 = load i64, ptr %bw, align 8, !dbg !310, !tbaa !6
  %ref35 = load ptr, ptr %bw, align 8, !dbg !310, !tbaa !177
  %call36 = call i64 @compute_layout(ptr %ref27, ptr %ref29, ptr %ref31, ptr %ref33, ptr %ref35, i64 1, i64 1, i64 0, i64 0), !dbg !310
  %lay = alloca i64, align 8, !dbg !310
  store i64 %call36, ptr %lay, align 8, !dbg !310
    #dbg_declare(ptr %lay, !298, !DIExpression(), !311)
  %call37 = call i64 @collect_swap_entries(i64 %call36, i64 0), !dbg !312
  %info = alloca i64, align 8, !dbg !312
  store i64 %call37, ptr %info, align 8, !dbg !312
    #dbg_declare(ptr %info, !299, !DIExpression(), !313)
  %s.ptr = inttoptr i64 %call37 to ptr, !dbg !312
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !312
  %entries = load i64, ptr %field, align 8, !dbg !312
  %call38 = call i64 @List.len(i64 %entries), !dbg !312
  %call39 = call i64 @assert_eq_i64(i64 %call38, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !312
  %s.ptr40 = inttoptr i64 %call37 to ptr, !dbg !312
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !312
  %entries42 = load i64, ptr %field41, align 8, !dbg !312
  %tget = call i64 @__typed_list_get_8(i64 %entries42, i64 0), !dbg !312
  %s.ptr43 = inttoptr i64 %tget to ptr, !dbg !312
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !312
  %field_name = load i64, ptr %field44, align 8, !dbg !312
  %streq = call i64 @str_eq(i64 %field_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !312
  %call45 = call i64 @assert_true(i64 %streq, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !312
  %s.ptr46 = inttoptr i64 %call37 to ptr, !dbg !312
  %field47 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !312
  %entries48 = load i64, ptr %field47, align 8, !dbg !312
  %tget49 = call i64 @__typed_list_get_8(i64 %entries48, i64 0), !dbg !312
  %s.ptr50 = inttoptr i64 %tget49 to ptr, !dbg !312
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !312
  %byte_size = load i64, ptr %field51, align 8, !dbg !312
  %call52 = call i64 @assert_eq_i64(i64 %byte_size, i64 4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !312
  ret i64 %call52, !dbg !312
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/layout.vl", directory: ".")
!2 = distinct !DISubprogram(name: "FieldLayout.new", linkageName: "FieldLayout.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 28, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "StructLayout.new", linkageName: "StructLayout.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 50, column: 9, scope: !10)
!12 = distinct !DISubprogram(name: "StructLayout.with_size_assert", linkageName: "StructLayout.with_size_assert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 58, column: 9, scope: !12)
!14 = distinct !DISubprogram(name: "SwapInfo.new", linkageName: "SwapInfo.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 78, column: 9, scope: !14)
!16 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "is_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 95, column: 17, scope: !16)
!18 = !DILocation(line: 96, column: 5, scope: !16)
!19 = distinct !DISubprogram(name: "natural_align", linkageName: "natural_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 100, column: 25, scope: !19)
!21 = !DILocation(line: 101, column: 25, scope: !19)
!22 = !DILocation(line: 102, column: 25, scope: !19)
!23 = !DILocation(line: 103, column: 25, scope: !19)
!24 = !DILocation(line: 104, column: 5, scope: !19)
!25 = distinct !DISubprogram(name: "align_up", linkageName: "align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27}
!27 = !DILocalVariable(name: "remainder", scope: !25, file: !1, line: 109, type: !28)
!28 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!29 = !DILocation(line: 108, column: 21, scope: !25)
!30 = !DILocation(line: 109, column: 5, scope: !25)
!31 = !DILocation(line: 109, scope: !25)
!32 = !DILocation(line: 110, column: 25, scope: !25)
!33 = !DILocation(line: 111, column: 5, scope: !25)
!34 = distinct !DISubprogram(name: "compute_padding", linkageName: "compute_padding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36}
!36 = !DILocalVariable(name: "remainder", scope: !34, file: !1, line: 116, type: !28)
!37 = !DILocation(line: 115, column: 21, scope: !34)
!38 = !DILocation(line: 116, column: 5, scope: !34)
!39 = !DILocation(line: 116, scope: !34)
!40 = !DILocation(line: 117, column: 25, scope: !34)
!41 = !DILocation(line: 118, column: 5, scope: !34)
!42 = distinct !DISubprogram(name: "endian_is_little", linkageName: "endian_is_little", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 125, column: 16, scope: !42)
!44 = !DILocation(line: 124, column: 40, scope: !42)
!45 = distinct !DISubprogram(name: "endian_is_big", linkageName: "endian_is_big", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 132, column: 16, scope: !45)
!47 = !DILocation(line: 131, column: 37, scope: !45)
!48 = distinct !DISubprogram(name: "endian_is_native", linkageName: "endian_is_native", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 139, column: 16, scope: !48)
!50 = !DILocation(line: 138, column: 40, scope: !48)
!51 = distinct !DISubprogram(name: "endian_eq", linkageName: "endian_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 144, column: 30, scope: !51)
!53 = !DILocation(line: 145, column: 27, scope: !51)
!54 = !DILocation(line: 146, column: 5, scope: !51)
!55 = distinct !DISubprogram(name: "endian_name", linkageName: "endian_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 153, column: 40, scope: !55)
!57 = !DILocation(line: 151, column: 40, scope: !55)
!58 = !DILocation(line: 152, column: 37, scope: !55)
!59 = distinct !DISubprogram(name: "needs_swap", linkageName: "needs_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 158, column: 41, scope: !59)
!61 = !DILocation(line: 159, column: 40, scope: !59)
!62 = !DILocation(line: 160, column: 5, scope: !59)
!63 = distinct !DISubprogram(name: "compute_layout", linkageName: "compute_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67, !68, !69, !70, !71, !72, !73}
!65 = !DILocalVariable(name: "layout", scope: !63, file: !1, line: 165, type: !28)
!66 = !DILocalVariable(name: "offset", scope: !63, file: !1, line: 167, type: !28)
!67 = !DILocalVariable(name: "max_align", scope: !63, file: !1, line: 168, type: !28)
!68 = !DILocalVariable(name: "fsz", scope: !63, file: !1, line: 170, type: !28)
!69 = !DILocalVariable(name: "fa", scope: !63, file: !1, line: 171, type: !28)
!70 = !DILocalVariable(name: "pad", scope: !63, file: !1, line: 172, type: !28)
!71 = !DILocalVariable(name: "aoff", scope: !63, file: !1, line: 183, type: !28)
!72 = !DILocalVariable(name: "field", scope: !63, file: !1, line: 184, type: !28)
!73 = !DILocalVariable(name: "tail_pad", scope: !63, file: !1, line: 190, type: !28)
!74 = !DILocation(line: 165, column: 5, scope: !63)
!75 = !DILocation(line: 165, scope: !63)
!76 = !DILocation(line: 166, column: 25, scope: !63)
!77 = !DILocation(line: 167, column: 5, scope: !63)
!78 = !DILocation(line: 167, scope: !63)
!79 = !DILocation(line: 168, column: 5, scope: !63)
!80 = !DILocation(line: 168, scope: !63)
!81 = !DILocation(line: 169, column: 5, scope: !63)
!82 = !DILocation(line: 170, column: 9, scope: !63)
!83 = !DILocation(line: 170, scope: !63)
!84 = !DILocation(line: 171, column: 9, scope: !63)
!85 = !DILocation(line: 171, scope: !63)
!86 = !DILocation(line: 172, column: 9, scope: !63)
!87 = !DILocation(line: 172, scope: !63)
!88 = !DILocation(line: 187, column: 39, scope: !63)
!89 = !DILocation(line: 180, column: 21, scope: !63)
!90 = !DILocation(line: 183, column: 9, scope: !63)
!91 = !DILocation(line: 183, scope: !63)
!92 = !DILocation(line: 184, column: 9, scope: !63)
!93 = !DILocation(line: 184, scope: !63)
!94 = !DILocation(line: 186, column: 16, scope: !63)
!95 = !DILocation(line: 175, column: 20, scope: !63)
!96 = !DILocation(line: 176, column: 21, scope: !63)
!97 = !DILocation(line: 179, column: 20, scope: !63)
!98 = !DILocation(line: 189, column: 45, scope: !63)
!99 = !DILocation(line: 190, column: 5, scope: !63)
!100 = !DILocation(line: 190, scope: !63)
!101 = !DILocation(line: 191, column: 23, scope: !63)
!102 = !DILocation(line: 192, column: 22, scope: !63)
!103 = !DILocation(line: 193, column: 5, scope: !63)
!104 = distinct !DISubprogram(name: "field_offset", linkageName: "field_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 198, column: 5, scope: !104)
!106 = !DILocation(line: 200, column: 13, scope: !104)
!107 = !DILocation(line: 203, column: 5, scope: !104)
!108 = distinct !DISubprogram(name: "has_padding", linkageName: "has_padding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111}
!110 = !DILocalVariable(name: "li", scope: !108, file: !1, line: 211, type: !28)
!111 = !DILocalVariable(name: "last", scope: !108, file: !1, line: 212, type: !28)
!112 = !DILocation(line: 207, column: 5, scope: !108)
!113 = !DILocation(line: 208, column: 50, scope: !108)
!114 = !DILocation(line: 211, column: 9, scope: !108)
!115 = !DILocation(line: 211, scope: !108)
!116 = !DILocation(line: 212, column: 9, scope: !108)
!117 = !DILocation(line: 212, scope: !108)
!118 = !DILocation(line: 213, column: 68, scope: !108)
!119 = !DILocation(line: 215, column: 5, scope: !108)
!120 = distinct !DISubprogram(name: "validate_size_assertion", linkageName: "validate_size_assertion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 219, column: 40, scope: !120)
!122 = !DILocation(line: 220, column: 5, scope: !120)
!123 = distinct !DISubprogram(name: "collect_swap_entries", linkageName: "collect_swap_entries", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127, !128}
!125 = !DILocalVariable(name: "info", scope: !123, file: !1, line: 225, type: !28)
!126 = !DILocalVariable(name: "se", scope: !123, file: !1, line: 226, type: !28)
!127 = !DILocalVariable(name: "f", scope: !123, file: !1, line: 228, type: !28)
!128 = !DILocalVariable(name: "fe", scope: !123, file: !1, line: 229, type: !28)
!129 = !DILocation(line: 225, column: 5, scope: !123)
!130 = !DILocation(line: 225, scope: !123)
!131 = !DILocation(line: 226, column: 5, scope: !123)
!132 = !DILocation(line: 226, scope: !123)
!133 = !DILocation(line: 227, column: 5, scope: !123)
!134 = !DILocation(line: 228, column: 9, scope: !123)
!135 = !DILocation(line: 228, scope: !123)
!136 = !DILocation(line: 229, column: 9, scope: !123)
!137 = !DILocation(line: 229, scope: !123)
!138 = !DILocation(line: 230, column: 39, scope: !123)
!139 = !DILocation(line: 239, column: 5, scope: !123)
!140 = distinct !DISubprogram(name: "validate_layout_annotations", linkageName: "validate_layout_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142}
!142 = !DILocalVariable(name: "errors", scope: !140, file: !1, line: 244, type: !28)
!143 = !DILocation(line: 244, column: 5, scope: !140)
!144 = !DILocation(line: 244, scope: !140)
!145 = !DILocation(line: 270, column: 5, scope: !140)
!146 = distinct !DISubprogram(name: "packing_name", linkageName: "packing_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 276, column: 37, scope: !146)
!148 = !DILocation(line: 275, column: 38, scope: !146)
!149 = distinct !DISubprogram(name: "is_packed", linkageName: "is_packed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!150 = !DILocation(line: 283, column: 16, scope: !149)
!151 = !DILocation(line: 282, column: 37, scope: !149)
!152 = distinct !DISubprogram(name: "assert_true", linkageName: "assert_true", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = distinct !DISubprogram(name: "assert_eq_i64", linkageName: "assert_eq_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!154 = distinct !DISubprogram(name: "add_field", linkageName: "add_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = distinct !DISubprogram(name: "test_is_power_of_two", linkageName: "test_is_power_of_two", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = distinct !DISubprogram(name: "test_natural_align", linkageName: "test_natural_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = distinct !DISubprogram(name: "test_align_up", linkageName: "test_align_up", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = distinct !DISubprogram(name: "test_compute_padding", linkageName: "test_compute_padding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = distinct !DISubprogram(name: "test_packed_layout", linkageName: "test_packed_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163, !164, !165, !166}
!161 = !DILocalVariable(name: "ns", scope: !159, file: !1, line: 355, type: !28)
!162 = !DILocalVariable(name: "ts", scope: !159, file: !1, line: 356, type: !28)
!163 = !DILocalVariable(name: "ss", scope: !159, file: !1, line: 357, type: !28)
!164 = !DILocalVariable(name: "als", scope: !159, file: !1, line: 358, type: !28)
!165 = !DILocalVariable(name: "bw", scope: !159, file: !1, line: 359, type: !28)
!166 = !DILocalVariable(name: "lay", scope: !159, file: !1, line: 363, type: !28)
!167 = !DILocation(line: 355, column: 5, scope: !159)
!168 = !DILocation(line: 355, scope: !159)
!169 = !DILocation(line: 356, column: 5, scope: !159)
!170 = !DILocation(line: 356, scope: !159)
!171 = !DILocation(line: 357, column: 5, scope: !159)
!172 = !DILocation(line: 357, scope: !159)
!173 = !DILocation(line: 358, column: 5, scope: !159)
!174 = !DILocation(line: 358, scope: !159)
!175 = !DILocation(line: 359, column: 5, scope: !159)
!176 = !DILocation(line: 359, scope: !159)
!177 = !{!178, !178, i64 0}
!178 = !{!"vela_ptr", !8, i64 0}
!179 = !DILocation(line: 363, column: 5, scope: !159)
!180 = !DILocation(line: 363, scope: !159)
!181 = distinct !DISubprogram(name: "test_natural_alignment_layout", linkageName: "test_natural_alignment_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184, !185, !186, !187, !188}
!183 = !DILocalVariable(name: "ns", scope: !181, file: !1, line: 376, type: !28)
!184 = !DILocalVariable(name: "ts", scope: !181, file: !1, line: 377, type: !28)
!185 = !DILocalVariable(name: "ss", scope: !181, file: !1, line: 378, type: !28)
!186 = !DILocalVariable(name: "als", scope: !181, file: !1, line: 379, type: !28)
!187 = !DILocalVariable(name: "bw", scope: !181, file: !1, line: 380, type: !28)
!188 = !DILocalVariable(name: "lay", scope: !181, file: !1, line: 384, type: !28)
!189 = !DILocation(line: 376, column: 5, scope: !181)
!190 = !DILocation(line: 376, scope: !181)
!191 = !DILocation(line: 377, column: 5, scope: !181)
!192 = !DILocation(line: 377, scope: !181)
!193 = !DILocation(line: 378, column: 5, scope: !181)
!194 = !DILocation(line: 378, scope: !181)
!195 = !DILocation(line: 379, column: 5, scope: !181)
!196 = !DILocation(line: 379, scope: !181)
!197 = !DILocation(line: 380, column: 5, scope: !181)
!198 = !DILocation(line: 380, scope: !181)
!199 = !DILocation(line: 384, column: 5, scope: !181)
!200 = !DILocation(line: 384, scope: !181)
!201 = distinct !DISubprogram(name: "test_custom_alignment", linkageName: "test_custom_alignment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !202)
!202 = !{!203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214}
!203 = !DILocalVariable(name: "ns", scope: !201, file: !1, line: 396, type: !28)
!204 = !DILocalVariable(name: "ts", scope: !201, file: !1, line: 397, type: !28)
!205 = !DILocalVariable(name: "ss", scope: !201, file: !1, line: 398, type: !28)
!206 = !DILocalVariable(name: "als", scope: !201, file: !1, line: 399, type: !28)
!207 = !DILocalVariable(name: "bw", scope: !201, file: !1, line: 400, type: !28)
!208 = !DILocalVariable(name: "lay", scope: !201, file: !1, line: 403, type: !28)
!209 = !DILocalVariable(name: "ns2", scope: !201, file: !1, line: 408, type: !28)
!210 = !DILocalVariable(name: "ts2", scope: !201, file: !1, line: 409, type: !28)
!211 = !DILocalVariable(name: "ss2", scope: !201, file: !1, line: 410, type: !28)
!212 = !DILocalVariable(name: "als2", scope: !201, file: !1, line: 411, type: !28)
!213 = !DILocalVariable(name: "bw2", scope: !201, file: !1, line: 412, type: !28)
!214 = !DILocalVariable(name: "lay2", scope: !201, file: !1, line: 416, type: !28)
!215 = !DILocation(line: 396, column: 5, scope: !201)
!216 = !DILocation(line: 396, scope: !201)
!217 = !DILocation(line: 397, column: 5, scope: !201)
!218 = !DILocation(line: 397, scope: !201)
!219 = !DILocation(line: 398, column: 5, scope: !201)
!220 = !DILocation(line: 398, scope: !201)
!221 = !DILocation(line: 399, column: 5, scope: !201)
!222 = !DILocation(line: 399, scope: !201)
!223 = !DILocation(line: 400, column: 5, scope: !201)
!224 = !DILocation(line: 400, scope: !201)
!225 = !DILocation(line: 403, column: 5, scope: !201)
!226 = !DILocation(line: 403, scope: !201)
!227 = !DILocation(line: 408, column: 5, scope: !201)
!228 = !DILocation(line: 408, scope: !201)
!229 = !DILocation(line: 409, column: 5, scope: !201)
!230 = !DILocation(line: 409, scope: !201)
!231 = !DILocation(line: 410, column: 5, scope: !201)
!232 = !DILocation(line: 410, scope: !201)
!233 = !DILocation(line: 411, column: 5, scope: !201)
!234 = !DILocation(line: 411, scope: !201)
!235 = !DILocation(line: 412, column: 5, scope: !201)
!236 = !DILocation(line: 412, scope: !201)
!237 = !DILocation(line: 416, column: 5, scope: !201)
!238 = !DILocation(line: 416, scope: !201)
!239 = distinct !DISubprogram(name: "test_size_assertion", linkageName: "test_size_assertion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !240)
!240 = !{!241, !242, !243}
!241 = !DILocalVariable(name: "l1", scope: !239, file: !1, line: 425, type: !28)
!242 = !DILocalVariable(name: "l2", scope: !239, file: !1, line: 428, type: !28)
!243 = !DILocalVariable(name: "l3", scope: !239, file: !1, line: 431, type: !28)
!244 = !DILocation(line: 425, column: 5, scope: !239)
!245 = !DILocation(line: 425, scope: !239)
!246 = !DILocation(line: 426, column: 19, scope: !239)
!247 = !DILocation(line: 428, column: 5, scope: !239)
!248 = !DILocation(line: 428, scope: !239)
!249 = !DILocation(line: 429, column: 19, scope: !239)
!250 = !DILocation(line: 431, column: 5, scope: !239)
!251 = !DILocation(line: 431, scope: !239)
!252 = !DILocation(line: 432, column: 19, scope: !239)
!253 = distinct !DISubprogram(name: "test_endian_swap", linkageName: "test_endian_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!254 = distinct !DISubprogram(name: "test_validation", linkageName: "test_validation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !255)
!255 = !{!256, !257, !258, !259, !260}
!256 = !DILocalVariable(name: "in1", scope: !254, file: !1, line: 447, type: !28)
!257 = !DILocalVariable(name: "in2", scope: !254, file: !1, line: 453, type: !28)
!258 = !DILocalVariable(name: "in3", scope: !254, file: !1, line: 459, type: !28)
!259 = !DILocalVariable(name: "in4", scope: !254, file: !1, line: 465, type: !28)
!260 = !DILocalVariable(name: "in5", scope: !254, file: !1, line: 471, type: !28)
!261 = !DILocation(line: 447, column: 5, scope: !254)
!262 = !DILocation(line: 447, scope: !254)
!263 = !DILocation(line: 453, column: 5, scope: !254)
!264 = !DILocation(line: 453, scope: !254)
!265 = !DILocation(line: 459, column: 5, scope: !254)
!266 = !DILocation(line: 459, scope: !254)
!267 = !DILocation(line: 465, column: 5, scope: !254)
!268 = !DILocation(line: 465, scope: !254)
!269 = !DILocation(line: 471, column: 5, scope: !254)
!270 = !DILocation(line: 471, scope: !254)
!271 = distinct !DISubprogram(name: "test_field_offset_lookup", linkageName: "test_field_offset_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !272)
!272 = !{!273, !274, !275, !276, !277, !278}
!273 = !DILocalVariable(name: "ns", scope: !271, file: !1, line: 480, type: !28)
!274 = !DILocalVariable(name: "ts", scope: !271, file: !1, line: 481, type: !28)
!275 = !DILocalVariable(name: "ss", scope: !271, file: !1, line: 482, type: !28)
!276 = !DILocalVariable(name: "als", scope: !271, file: !1, line: 483, type: !28)
!277 = !DILocalVariable(name: "bw", scope: !271, file: !1, line: 484, type: !28)
!278 = !DILocalVariable(name: "lay", scope: !271, file: !1, line: 487, type: !28)
!279 = !DILocation(line: 480, column: 5, scope: !271)
!280 = !DILocation(line: 480, scope: !271)
!281 = !DILocation(line: 481, column: 5, scope: !271)
!282 = !DILocation(line: 481, scope: !271)
!283 = !DILocation(line: 482, column: 5, scope: !271)
!284 = !DILocation(line: 482, scope: !271)
!285 = !DILocation(line: 483, column: 5, scope: !271)
!286 = !DILocation(line: 483, scope: !271)
!287 = !DILocation(line: 484, column: 5, scope: !271)
!288 = !DILocation(line: 484, scope: !271)
!289 = !DILocation(line: 487, column: 5, scope: !271)
!290 = !DILocation(line: 487, scope: !271)
!291 = distinct !DISubprogram(name: "test_swap_collection", linkageName: "test_swap_collection", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !292)
!292 = !{!293, !294, !295, !296, !297, !298, !299}
!293 = !DILocalVariable(name: "ns", scope: !291, file: !1, line: 494, type: !28)
!294 = !DILocalVariable(name: "ts", scope: !291, file: !1, line: 495, type: !28)
!295 = !DILocalVariable(name: "ss", scope: !291, file: !1, line: 496, type: !28)
!296 = !DILocalVariable(name: "als", scope: !291, file: !1, line: 497, type: !28)
!297 = !DILocalVariable(name: "bw", scope: !291, file: !1, line: 498, type: !28)
!298 = !DILocalVariable(name: "lay", scope: !291, file: !1, line: 501, type: !28)
!299 = !DILocalVariable(name: "info", scope: !291, file: !1, line: 502, type: !28)
!300 = !DILocation(line: 494, column: 5, scope: !291)
!301 = !DILocation(line: 494, scope: !291)
!302 = !DILocation(line: 495, column: 5, scope: !291)
!303 = !DILocation(line: 495, scope: !291)
!304 = !DILocation(line: 496, column: 5, scope: !291)
!305 = !DILocation(line: 496, scope: !291)
!306 = !DILocation(line: 497, column: 5, scope: !291)
!307 = !DILocation(line: 497, scope: !291)
!308 = !DILocation(line: 498, column: 5, scope: !291)
!309 = !DILocation(line: 498, scope: !291)
!310 = !DILocation(line: 501, column: 5, scope: !291)
!311 = !DILocation(line: 501, scope: !291)
!312 = !DILocation(line: 502, column: 5, scope: !291)
!313 = !DILocation(line: 502, scope: !291)
