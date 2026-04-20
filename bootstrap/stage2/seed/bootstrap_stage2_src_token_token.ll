; ModuleID = 'bootstrap/stage2/src/token/token.vl'
source_filename = "bootstrap/stage2/src/token/token.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<illegal>\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"EOF\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"newline\00" }>
@.vstr.7 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"identifier\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"integer\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"float\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.11 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"raw string\00" }>
@.vstr.12 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"multiline string\00" }>
@.vstr.13 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"raw multiline string\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"const\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"var\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bitfield\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"register\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"periph\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"pub\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"return\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"if\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"else\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"match\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"for\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"while\00" }>
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"in\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"break\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"continue\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"defer\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"use\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"and\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"or\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"not\00" }>
@.vstr.37 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.38 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.39 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"undefined\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mut\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"impl\00" }>
@.vstr.42 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"errdefer\00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"foreign\00" }>
@.vstr.44 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"link\00" }>
@.vstr.45 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"self\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"test\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.48 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"type\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unsafe\00" }>
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"where\00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.52 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.53 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"blocking\00" }>
@.vstr.54 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.55 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"await\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c";\00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"->\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"=>\00" }>
@.vstr.68 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"...\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.71 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.75 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.76 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.77 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.79 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.80 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.81 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.83 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.84 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.85 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<<\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">>\00" }>
@.vstr.87 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"??\00" }>
@.vstr.88 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.89 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"..=\00" }>
@.vstr.90 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.91 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+%\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-%\00" }>
@.vstr.93 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*%\00" }>
@.vstr.94 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+|\00" }>
@.vstr.95 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-|\00" }>
@.vstr.96 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*|\00" }>
@.vstr.97 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.98 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @Pos.__field_get_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %file = load i64, ptr %f.ptr, align 8
  ret i64 %file
}

define i64 @Pos.__field_set_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Pos.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @Pos.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Pos.__field_get_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %col = load i64, ptr %f.ptr, align 8
  ret i64 %col
}

define i64 @Pos.__field_set_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Pos.__field_get_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %offset = load i64, ptr %f.ptr, align 8
  ret i64 %offset
}

define i64 @Pos.__field_set_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Pos.new(ptr %0, i32 %1, i32 %2, i32 %3) !dbg !2 {
entry:
  %file = alloca ptr, align 8
  store ptr %0, ptr %file, align 8
  %line = alloca i64, align 8
  %p.nat = zext i32 %1 to i64
  store i64 %p.nat, ptr %line, align 8
  %col = alloca i64, align 8
  %p.nat1 = zext i32 %2 to i64
  store i64 %p.nat1, ptr %col, align 8
  %offset = alloca i64, align 8
  %p.nat2 = zext i32 %3 to i64
  store i64 %p.nat2, ptr %offset, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %file3 = load ptr, ptr %file, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %file3 to i64, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %v.i64, ptr %field, align 8, !dbg !5
  %line4 = load i64, ptr %line, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %line4, ptr %field5, align 8, !dbg !5
  %col6 = load i64, ptr %col, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %col6, ptr %field7, align 8, !dbg !5
  %offset8 = load i64, ptr %offset, align 8, !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %offset8, ptr %field9, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @Pos.format(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load ptr, ptr %self, align 8, !dbg !7
  %field = call i64 @Pos.__field_get_file(ptr %self1), !dbg !7
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !7
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !7
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !7
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !7
  %self2 = load ptr, ptr %self, align 8, !dbg !7
  %field3 = call i64 @Pos.__field_get_line(ptr %self2), !dbg !7
  %istr4 = call ptr @__vela_i64_to_string(i64 %field3), !dbg !7
  %istr.i645 = ptrtoint ptr %istr4 to i64, !dbg !7
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i645), !dbg !7
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !7
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !7
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !7
  %self10 = load ptr, ptr %self, align 8, !dbg !7
  %field11 = call i64 @Pos.__field_get_col(ptr %self10), !dbg !7
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !7
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !7
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !7
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !7
  %ret.ptr = inttoptr i64 %concat.i6415 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @Pos.unknown() !dbg !8 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !9
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 0, ptr %field1, align 8, !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 0, ptr %field2, align 8, !dbg !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 0, ptr %field3, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define ptr @pos_file(ptr %0) !dbg !10 {
entry:
  %p = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %p, align 8, !dbg !9
  %p1 = load ptr, ptr %p, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !11
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %file = load i64, ptr %field, align 8, !dbg !11
  %ret.ptr = inttoptr i64 %file to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

define i64 @pos_line(ptr %0) !dbg !12 {
entry:
  %p = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %p, align 8, !dbg !11
  %p1 = load ptr, ptr %p, align 8, !dbg !13
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !13
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  %line = load i64, ptr %field, align 8, !dbg !13
  ret i64 %line, !dbg !13
}

define i64 @pos_col(ptr %0) !dbg !14 {
entry:
  %p = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %p, align 8, !dbg !13
  %p1 = load ptr, ptr %p, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %col = load i64, ptr %field, align 8, !dbg !15
  ret i64 %col, !dbg !15
}

define i64 @TokenKind.Illegal() {
entry:
  ret i64 0, !dbg !15
}

define i64 @TokenKind.EOF() {
entry:
  ret i64 1, !dbg !15
}

define i64 @TokenKind.Newline() {
entry:
  ret i64 2, !dbg !15
}

define i64 @TokenKind.Ident() {
entry:
  ret i64 3, !dbg !15
}

define i64 @TokenKind.IntLit() {
entry:
  ret i64 4, !dbg !15
}

define i64 @TokenKind.FloatLit() {
entry:
  ret i64 5, !dbg !15
}

define i64 @TokenKind.StringLit() {
entry:
  ret i64 6, !dbg !15
}

define i64 @TokenKind.RawStringLit() {
entry:
  ret i64 7, !dbg !15
}

define i64 @TokenKind.MultiLineStringLit() {
entry:
  ret i64 8, !dbg !15
}

define i64 @TokenKind.MultiLineRawStringLit() {
entry:
  ret i64 9, !dbg !15
}

define i64 @TokenKind.KwFn() {
entry:
  ret i64 10, !dbg !15
}

define i64 @TokenKind.KwConst() {
entry:
  ret i64 11, !dbg !15
}

define i64 @TokenKind.KwVar() {
entry:
  ret i64 12, !dbg !15
}

define i64 @TokenKind.KwStruct() {
entry:
  ret i64 13, !dbg !15
}

define i64 @TokenKind.KwEnum() {
entry:
  ret i64 14, !dbg !15
}

define i64 @TokenKind.KwBitfield() {
entry:
  ret i64 15, !dbg !15
}

define i64 @TokenKind.KwRegister() {
entry:
  ret i64 16, !dbg !15
}

define i64 @TokenKind.KwPeriph() {
entry:
  ret i64 17, !dbg !15
}

define i64 @TokenKind.KwPub() {
entry:
  ret i64 18, !dbg !15
}

define i64 @TokenKind.KwReturn() {
entry:
  ret i64 19, !dbg !15
}

define i64 @TokenKind.KwIf() {
entry:
  ret i64 20, !dbg !15
}

define i64 @TokenKind.KwElse() {
entry:
  ret i64 21, !dbg !15
}

define i64 @TokenKind.KwMatch() {
entry:
  ret i64 22, !dbg !15
}

define i64 @TokenKind.KwFor() {
entry:
  ret i64 23, !dbg !15
}

define i64 @TokenKind.KwWhile() {
entry:
  ret i64 24, !dbg !15
}

define i64 @TokenKind.KwIn() {
entry:
  ret i64 25, !dbg !15
}

define i64 @TokenKind.KwBreak() {
entry:
  ret i64 26, !dbg !15
}

define i64 @TokenKind.KwContinue() {
entry:
  ret i64 27, !dbg !15
}

define i64 @TokenKind.KwDefer() {
entry:
  ret i64 28, !dbg !15
}

define i64 @TokenKind.KwUse() {
entry:
  ret i64 29, !dbg !15
}

define i64 @TokenKind.KwAnd() {
entry:
  ret i64 30, !dbg !15
}

define i64 @TokenKind.KwOr() {
entry:
  ret i64 31, !dbg !15
}

define i64 @TokenKind.KwNot() {
entry:
  ret i64 32, !dbg !15
}

define i64 @TokenKind.KwTrue() {
entry:
  ret i64 33, !dbg !15
}

define i64 @TokenKind.KwFalse() {
entry:
  ret i64 34, !dbg !15
}

define i64 @TokenKind.KwUndefined() {
entry:
  ret i64 35, !dbg !15
}

define i64 @TokenKind.KwMut() {
entry:
  ret i64 36, !dbg !15
}

define i64 @TokenKind.KwImpl() {
entry:
  ret i64 37, !dbg !15
}

define i64 @TokenKind.KwErrdefer() {
entry:
  ret i64 38, !dbg !15
}

define i64 @TokenKind.KwForeign() {
entry:
  ret i64 39, !dbg !15
}

define i64 @TokenKind.KwLink() {
entry:
  ret i64 40, !dbg !15
}

define i64 @TokenKind.KwSelf() {
entry:
  ret i64 41, !dbg !15
}

define i64 @TokenKind.KwTest() {
entry:
  ret i64 42, !dbg !15
}

define i64 @TokenKind.KwTrait() {
entry:
  ret i64 43, !dbg !15
}

define i64 @TokenKind.KwType() {
entry:
  ret i64 44, !dbg !15
}

define i64 @TokenKind.KwUnsafe() {
entry:
  ret i64 45, !dbg !15
}

define i64 @TokenKind.KwWhere() {
entry:
  ret i64 46, !dbg !15
}

define i64 @TokenKind.KwIo() {
entry:
  ret i64 47, !dbg !15
}

define i64 @TokenKind.KwAsync() {
entry:
  ret i64 48, !dbg !15
}

define i64 @TokenKind.KwBlocking() {
entry:
  ret i64 49, !dbg !15
}

define i64 @TokenKind.KwAlloc() {
entry:
  ret i64 50, !dbg !15
}

define i64 @TokenKind.KwAwait() {
entry:
  ret i64 51, !dbg !15
}

define i64 @TokenKind.LParen() {
entry:
  ret i64 52, !dbg !15
}

define i64 @TokenKind.RParen() {
entry:
  ret i64 53, !dbg !15
}

define i64 @TokenKind.LBrace() {
entry:
  ret i64 54, !dbg !15
}

define i64 @TokenKind.RBrace() {
entry:
  ret i64 55, !dbg !15
}

define i64 @TokenKind.LBracket() {
entry:
  ret i64 56, !dbg !15
}

define i64 @TokenKind.RBracket() {
entry:
  ret i64 57, !dbg !15
}

define i64 @TokenKind.Comma() {
entry:
  ret i64 58, !dbg !15
}

define i64 @TokenKind.Dot() {
entry:
  ret i64 59, !dbg !15
}

define i64 @TokenKind.Colon() {
entry:
  ret i64 60, !dbg !15
}

define i64 @TokenKind.Semicolon() {
entry:
  ret i64 61, !dbg !15
}

define i64 @TokenKind.Arrow() {
entry:
  ret i64 62, !dbg !15
}

define i64 @TokenKind.FatArrow() {
entry:
  ret i64 63, !dbg !15
}

define i64 @TokenKind.DotDotDot() {
entry:
  ret i64 64, !dbg !15
}

define i64 @TokenKind.Assign() {
entry:
  ret i64 65, !dbg !15
}

define i64 @TokenKind.Eq() {
entry:
  ret i64 66, !dbg !15
}

define i64 @TokenKind.NotEq() {
entry:
  ret i64 67, !dbg !15
}

define i64 @TokenKind.Lt() {
entry:
  ret i64 68, !dbg !15
}

define i64 @TokenKind.Gt() {
entry:
  ret i64 69, !dbg !15
}

define i64 @TokenKind.LtEq() {
entry:
  ret i64 70, !dbg !15
}

define i64 @TokenKind.GtEq() {
entry:
  ret i64 71, !dbg !15
}

define i64 @TokenKind.Plus() {
entry:
  ret i64 72, !dbg !15
}

define i64 @TokenKind.Minus() {
entry:
  ret i64 73, !dbg !15
}

define i64 @TokenKind.Star() {
entry:
  ret i64 74, !dbg !15
}

define i64 @TokenKind.Slash() {
entry:
  ret i64 75, !dbg !15
}

define i64 @TokenKind.Percent() {
entry:
  ret i64 76, !dbg !15
}

define i64 @TokenKind.Amp() {
entry:
  ret i64 77, !dbg !15
}

define i64 @TokenKind.Pipe() {
entry:
  ret i64 78, !dbg !15
}

define i64 @TokenKind.Caret() {
entry:
  ret i64 79, !dbg !15
}

define i64 @TokenKind.Tilde() {
entry:
  ret i64 80, !dbg !15
}

define i64 @TokenKind.Shl() {
entry:
  ret i64 81, !dbg !15
}

define i64 @TokenKind.Shr() {
entry:
  ret i64 82, !dbg !15
}

define i64 @TokenKind.PlusEq() {
entry:
  ret i64 83, !dbg !15
}

define i64 @TokenKind.MinusEq() {
entry:
  ret i64 84, !dbg !15
}

define i64 @TokenKind.StarEq() {
entry:
  ret i64 85, !dbg !15
}

define i64 @TokenKind.SlashEq() {
entry:
  ret i64 86, !dbg !15
}

define i64 @TokenKind.PercentEq() {
entry:
  ret i64 87, !dbg !15
}

define i64 @TokenKind.AmpEq() {
entry:
  ret i64 88, !dbg !15
}

define i64 @TokenKind.PipeEq() {
entry:
  ret i64 89, !dbg !15
}

define i64 @TokenKind.CaretEq() {
entry:
  ret i64 90, !dbg !15
}

define i64 @TokenKind.ShlEq() {
entry:
  ret i64 91, !dbg !15
}

define i64 @TokenKind.ShrEq() {
entry:
  ret i64 92, !dbg !15
}

define i64 @TokenKind.Question2() {
entry:
  ret i64 93, !dbg !15
}

define i64 @TokenKind.DotDot() {
entry:
  ret i64 94, !dbg !15
}

define i64 @TokenKind.DotDotEq() {
entry:
  ret i64 95, !dbg !15
}

define i64 @TokenKind.At() {
entry:
  ret i64 96, !dbg !15
}

define i64 @TokenKind.PlusPercent() {
entry:
  ret i64 97, !dbg !15
}

define i64 @TokenKind.MinusPercent() {
entry:
  ret i64 98, !dbg !15
}

define i64 @TokenKind.StarPercent() {
entry:
  ret i64 99, !dbg !15
}

define i64 @TokenKind.PlusPipe() {
entry:
  ret i64 100, !dbg !15
}

define i64 @TokenKind.MinusPipe() {
entry:
  ret i64 101, !dbg !15
}

define i64 @TokenKind.StarPipe() {
entry:
  ret i64 102, !dbg !15
}

define i64 @Token.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  %kind = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %kind, !dbg !15
}

define i64 @Token.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @Token.__field_get_lexeme(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  %lexeme = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %lexeme, !dbg !15
}

define i64 @Token.__field_set_lexeme(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @Token.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  %pos = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %pos, !dbg !15
}

define i64 @Token.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define ptr @Token.new(i64 %0, ptr %1, ptr %2) !dbg !16 {
entry:
  %kind = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %kind, align 8, !dbg !15
  %lexeme = alloca ptr, align 8, !dbg !15
  store ptr %1, ptr %lexeme, align 8, !dbg !15
  %pos = alloca ptr, align 8, !dbg !15
  store ptr %2, ptr %pos, align 8, !dbg !15
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %kind1 = load i64, ptr %kind, align 8, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 %kind1, ptr %field, align 8, !dbg !17
  %lexeme2 = load ptr, ptr %lexeme, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %lexeme2 to i64, !dbg !17
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 %v.i64, ptr %field3, align 8, !dbg !17
  %pos4 = load ptr, ptr %pos, align 8, !dbg !17
  %v.i645 = ptrtoint ptr %pos4 to i64, !dbg !17
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 %v.i645, ptr %field6, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

define ptr @Token.eof(ptr %0) !dbg !18 {
entry:
  %pos = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %pos, align 8, !dbg !17
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 1, ptr %field, align 8, !dbg !19
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !19
  %pos2 = load ptr, ptr %pos, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %pos2 to i64, !dbg !19
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 %v.i64, ptr %field3, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19
}

define i64 @keyword_lookup(ptr %0) !dbg !20 {
entry:
  %name = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %name, align 8, !dbg !19
  %name1 = load ptr, ptr %name, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !68
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %call = call i64 @strlen(ptr %a.ptr), !dbg !68
  %len = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %len, align 8, !dbg !68
    #dbg_declare(ptr %len, !22, !DIExpression(), !69)
  %eq = icmp eq i64 %call, 2, !dbg !68
  %eq.i64 = zext i1 %eq to i64, !dbg !68
  %cond = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  %name2 = load ptr, ptr %name, align 8, !dbg !70
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !70
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !70
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !70
  %c0 = alloca i64, align 8, !dbg !70
  store i64 %call5, ptr %c0, align 8, !dbg !70
    #dbg_declare(ptr %c0, !24, !DIExpression(), !71)
  %name6 = load ptr, ptr %name, align 8, !dbg !72
  %v.i647 = ptrtoint ptr %name6 to i64, !dbg !72
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !72
  %call9 = call i64 @byte_at(ptr %a.ptr8, i64 1), !dbg !72
  %c1 = alloca i64, align 8, !dbg !72
  store i64 %call9, ptr %c1, align 8, !dbg !72
    #dbg_declare(ptr %c1, !25, !DIExpression(), !73)
  %eq10 = icmp eq i64 %call5, 102, !dbg !72
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !72
  %and.l = trunc i64 %eq.i6411 to i1, !dbg !72
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else, %merge56
  %ifval = phi i64 [ 0, %merge56 ], [ 0, %else ], !dbg !74
  %eq57 = icmp eq i64 %call, 3, !dbg !74
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !74
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !74
  br i1 %cond59, label %then60, label %else61, !dbg !74

and.rhs:                                          ; preds = %then
  %eq12 = icmp eq i64 %call9, 110, !dbg !72
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !72
  %and.r = trunc i64 %eq.i6413 to i1, !dbg !72
  br label %and.merge, !dbg !72

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %eq.i6413, %and.rhs ], !dbg !72
  %cond14 = trunc i64 %and to i1, !dbg !72
  br i1 %cond14, label %then15, label %else16, !dbg !72

then15:                                           ; preds = %and.merge
  ret i64 10, !dbg !75

else16:                                           ; preds = %and.merge
  br label %merge17, !dbg !75

merge17:                                          ; preds = %else16
  %eq18 = icmp eq i64 %call5, 105, !dbg !75
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !75
  %and.l20 = trunc i64 %eq.i6419 to i1, !dbg !75
  br i1 %and.l20, label %and.rhs21, label %and.merge22, !dbg !75

and.rhs21:                                        ; preds = %merge17
  %eq23 = icmp eq i64 %call9, 102, !dbg !75
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !75
  %and.r25 = trunc i64 %eq.i6424 to i1, !dbg !75
  br label %and.merge22, !dbg !75

and.merge22:                                      ; preds = %and.rhs21, %merge17
  %and26 = phi i64 [ 0, %merge17 ], [ %eq.i6424, %and.rhs21 ], !dbg !75
  %cond27 = trunc i64 %and26 to i1, !dbg !75
  br i1 %cond27, label %then28, label %else29, !dbg !75

then28:                                           ; preds = %and.merge22
  ret i64 20, !dbg !76

else29:                                           ; preds = %and.merge22
  br label %merge30, !dbg !76

merge30:                                          ; preds = %else29
  %eq31 = icmp eq i64 %call5, 105, !dbg !76
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !76
  %and.l33 = trunc i64 %eq.i6432 to i1, !dbg !76
  br i1 %and.l33, label %and.rhs34, label %and.merge35, !dbg !76

and.rhs34:                                        ; preds = %merge30
  %eq36 = icmp eq i64 %call9, 110, !dbg !76
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !76
  %and.r38 = trunc i64 %eq.i6437 to i1, !dbg !76
  br label %and.merge35, !dbg !76

and.merge35:                                      ; preds = %and.rhs34, %merge30
  %and39 = phi i64 [ 0, %merge30 ], [ %eq.i6437, %and.rhs34 ], !dbg !76
  %cond40 = trunc i64 %and39 to i1, !dbg !76
  br i1 %cond40, label %then41, label %else42, !dbg !76

then41:                                           ; preds = %and.merge35
  ret i64 25, !dbg !77

else42:                                           ; preds = %and.merge35
  br label %merge43, !dbg !77

merge43:                                          ; preds = %else42
  %eq44 = icmp eq i64 %call5, 111, !dbg !77
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !77
  %and.l46 = trunc i64 %eq.i6445 to i1, !dbg !77
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !77

and.rhs47:                                        ; preds = %merge43
  %eq49 = icmp eq i64 %call9, 114, !dbg !77
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !77
  %and.r51 = trunc i64 %eq.i6450 to i1, !dbg !77
  br label %and.merge48, !dbg !77

and.merge48:                                      ; preds = %and.rhs47, %merge43
  %and52 = phi i64 [ 0, %merge43 ], [ %eq.i6450, %and.rhs47 ], !dbg !77
  %cond53 = trunc i64 %and52 to i1, !dbg !77
  br i1 %cond53, label %then54, label %else55, !dbg !77

then54:                                           ; preds = %and.merge48
  ret i64 31, !dbg !74

else55:                                           ; preds = %and.merge48
  br label %merge56, !dbg !74

merge56:                                          ; preds = %else55
  br label %merge, !dbg !74

then60:                                           ; preds = %merge
  %name63 = load ptr, ptr %name, align 8, !dbg !78
  %v.i6464 = ptrtoint ptr %name63 to i64, !dbg !78
  %a.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !78
  %call66 = call i64 @byte_at(ptr %a.ptr65, i64 0), !dbg !78
  %c067 = alloca i64, align 8, !dbg !78
  store i64 %call66, ptr %c067, align 8, !dbg !78
    #dbg_declare(ptr %c067, !26, !DIExpression(), !79)
  %name68 = load ptr, ptr %name, align 8, !dbg !80
  %v.i6469 = ptrtoint ptr %name68 to i64, !dbg !80
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !80
  %call71 = call i64 @byte_at(ptr %a.ptr70, i64 1), !dbg !80
  %c172 = alloca i64, align 8, !dbg !80
  store i64 %call71, ptr %c172, align 8, !dbg !80
    #dbg_declare(ptr %c172, !27, !DIExpression(), !81)
  %name73 = load ptr, ptr %name, align 8, !dbg !82
  %v.i6474 = ptrtoint ptr %name73 to i64, !dbg !82
  %a.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !82
  %call76 = call i64 @byte_at(ptr %a.ptr75, i64 2), !dbg !82
  %c2 = alloca i64, align 8, !dbg !82
  store i64 %call76, ptr %c2, align 8, !dbg !82
    #dbg_declare(ptr %c2, !28, !DIExpression(), !83)
  %eq77 = icmp eq i64 %call66, 118, !dbg !82
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !82
  %and.l79 = trunc i64 %eq.i6478 to i1, !dbg !82
  br i1 %and.l79, label %and.rhs80, label %and.merge81, !dbg !82

else61:                                           ; preds = %merge
  br label %merge62, !dbg !84

merge62:                                          ; preds = %else61, %merge216
  %ifval217 = phi i64 [ 0, %merge216 ], [ 0, %else61 ], !dbg !84
  %eq218 = icmp eq i64 %call, 4, !dbg !84
  %eq.i64219 = zext i1 %eq218 to i64, !dbg !84
  %cond220 = trunc i64 %eq.i64219 to i1, !dbg !84
  br i1 %cond220, label %then221, label %else222, !dbg !84

and.rhs80:                                        ; preds = %then60
  %eq82 = icmp eq i64 %call71, 97, !dbg !82
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !82
  %and.r84 = trunc i64 %eq.i6483 to i1, !dbg !82
  br label %and.merge81, !dbg !82

and.merge81:                                      ; preds = %and.rhs80, %then60
  %and85 = phi i64 [ 0, %then60 ], [ %eq.i6483, %and.rhs80 ], !dbg !82
  %and.l86 = trunc i64 %and85 to i1, !dbg !82
  br i1 %and.l86, label %and.rhs87, label %and.merge88, !dbg !82

and.rhs87:                                        ; preds = %and.merge81
  %eq89 = icmp eq i64 %call76, 114, !dbg !82
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !82
  %and.r91 = trunc i64 %eq.i6490 to i1, !dbg !82
  br label %and.merge88, !dbg !82

and.merge88:                                      ; preds = %and.rhs87, %and.merge81
  %and92 = phi i64 [ 0, %and.merge81 ], [ %eq.i6490, %and.rhs87 ], !dbg !82
  %cond93 = trunc i64 %and92 to i1, !dbg !82
  br i1 %cond93, label %then94, label %else95, !dbg !82

then94:                                           ; preds = %and.merge88
  ret i64 12, !dbg !85

else95:                                           ; preds = %and.merge88
  br label %merge96, !dbg !85

merge96:                                          ; preds = %else95
  %eq97 = icmp eq i64 %call66, 112, !dbg !85
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !85
  %and.l99 = trunc i64 %eq.i6498 to i1, !dbg !85
  br i1 %and.l99, label %and.rhs100, label %and.merge101, !dbg !85

and.rhs100:                                       ; preds = %merge96
  %eq102 = icmp eq i64 %call71, 117, !dbg !85
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !85
  %and.r104 = trunc i64 %eq.i64103 to i1, !dbg !85
  br label %and.merge101, !dbg !85

and.merge101:                                     ; preds = %and.rhs100, %merge96
  %and105 = phi i64 [ 0, %merge96 ], [ %eq.i64103, %and.rhs100 ], !dbg !85
  %and.l106 = trunc i64 %and105 to i1, !dbg !85
  br i1 %and.l106, label %and.rhs107, label %and.merge108, !dbg !85

and.rhs107:                                       ; preds = %and.merge101
  %eq109 = icmp eq i64 %call76, 98, !dbg !85
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !85
  %and.r111 = trunc i64 %eq.i64110 to i1, !dbg !85
  br label %and.merge108, !dbg !85

and.merge108:                                     ; preds = %and.rhs107, %and.merge101
  %and112 = phi i64 [ 0, %and.merge101 ], [ %eq.i64110, %and.rhs107 ], !dbg !85
  %cond113 = trunc i64 %and112 to i1, !dbg !85
  br i1 %cond113, label %then114, label %else115, !dbg !85

then114:                                          ; preds = %and.merge108
  ret i64 18, !dbg !86

else115:                                          ; preds = %and.merge108
  br label %merge116, !dbg !86

merge116:                                         ; preds = %else115
  %eq117 = icmp eq i64 %call66, 117, !dbg !86
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !86
  %and.l119 = trunc i64 %eq.i64118 to i1, !dbg !86
  br i1 %and.l119, label %and.rhs120, label %and.merge121, !dbg !86

and.rhs120:                                       ; preds = %merge116
  %eq122 = icmp eq i64 %call71, 115, !dbg !86
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !86
  %and.r124 = trunc i64 %eq.i64123 to i1, !dbg !86
  br label %and.merge121, !dbg !86

and.merge121:                                     ; preds = %and.rhs120, %merge116
  %and125 = phi i64 [ 0, %merge116 ], [ %eq.i64123, %and.rhs120 ], !dbg !86
  %and.l126 = trunc i64 %and125 to i1, !dbg !86
  br i1 %and.l126, label %and.rhs127, label %and.merge128, !dbg !86

and.rhs127:                                       ; preds = %and.merge121
  %eq129 = icmp eq i64 %call76, 101, !dbg !86
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !86
  %and.r131 = trunc i64 %eq.i64130 to i1, !dbg !86
  br label %and.merge128, !dbg !86

and.merge128:                                     ; preds = %and.rhs127, %and.merge121
  %and132 = phi i64 [ 0, %and.merge121 ], [ %eq.i64130, %and.rhs127 ], !dbg !86
  %cond133 = trunc i64 %and132 to i1, !dbg !86
  br i1 %cond133, label %then134, label %else135, !dbg !86

then134:                                          ; preds = %and.merge128
  ret i64 29, !dbg !87

else135:                                          ; preds = %and.merge128
  br label %merge136, !dbg !87

merge136:                                         ; preds = %else135
  %eq137 = icmp eq i64 %call66, 97, !dbg !87
  %eq.i64138 = zext i1 %eq137 to i64, !dbg !87
  %and.l139 = trunc i64 %eq.i64138 to i1, !dbg !87
  br i1 %and.l139, label %and.rhs140, label %and.merge141, !dbg !87

and.rhs140:                                       ; preds = %merge136
  %eq142 = icmp eq i64 %call71, 110, !dbg !87
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !87
  %and.r144 = trunc i64 %eq.i64143 to i1, !dbg !87
  br label %and.merge141, !dbg !87

and.merge141:                                     ; preds = %and.rhs140, %merge136
  %and145 = phi i64 [ 0, %merge136 ], [ %eq.i64143, %and.rhs140 ], !dbg !87
  %and.l146 = trunc i64 %and145 to i1, !dbg !87
  br i1 %and.l146, label %and.rhs147, label %and.merge148, !dbg !87

and.rhs147:                                       ; preds = %and.merge141
  %eq149 = icmp eq i64 %call76, 100, !dbg !87
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !87
  %and.r151 = trunc i64 %eq.i64150 to i1, !dbg !87
  br label %and.merge148, !dbg !87

and.merge148:                                     ; preds = %and.rhs147, %and.merge141
  %and152 = phi i64 [ 0, %and.merge141 ], [ %eq.i64150, %and.rhs147 ], !dbg !87
  %cond153 = trunc i64 %and152 to i1, !dbg !87
  br i1 %cond153, label %then154, label %else155, !dbg !87

then154:                                          ; preds = %and.merge148
  ret i64 30, !dbg !88

else155:                                          ; preds = %and.merge148
  br label %merge156, !dbg !88

merge156:                                         ; preds = %else155
  %eq157 = icmp eq i64 %call66, 110, !dbg !88
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !88
  %and.l159 = trunc i64 %eq.i64158 to i1, !dbg !88
  br i1 %and.l159, label %and.rhs160, label %and.merge161, !dbg !88

and.rhs160:                                       ; preds = %merge156
  %eq162 = icmp eq i64 %call71, 111, !dbg !88
  %eq.i64163 = zext i1 %eq162 to i64, !dbg !88
  %and.r164 = trunc i64 %eq.i64163 to i1, !dbg !88
  br label %and.merge161, !dbg !88

and.merge161:                                     ; preds = %and.rhs160, %merge156
  %and165 = phi i64 [ 0, %merge156 ], [ %eq.i64163, %and.rhs160 ], !dbg !88
  %and.l166 = trunc i64 %and165 to i1, !dbg !88
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !88

and.rhs167:                                       ; preds = %and.merge161
  %eq169 = icmp eq i64 %call76, 116, !dbg !88
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !88
  %and.r171 = trunc i64 %eq.i64170 to i1, !dbg !88
  br label %and.merge168, !dbg !88

and.merge168:                                     ; preds = %and.rhs167, %and.merge161
  %and172 = phi i64 [ 0, %and.merge161 ], [ %eq.i64170, %and.rhs167 ], !dbg !88
  %cond173 = trunc i64 %and172 to i1, !dbg !88
  br i1 %cond173, label %then174, label %else175, !dbg !88

then174:                                          ; preds = %and.merge168
  ret i64 32, !dbg !89

else175:                                          ; preds = %and.merge168
  br label %merge176, !dbg !89

merge176:                                         ; preds = %else175
  %eq177 = icmp eq i64 %call66, 109, !dbg !89
  %eq.i64178 = zext i1 %eq177 to i64, !dbg !89
  %and.l179 = trunc i64 %eq.i64178 to i1, !dbg !89
  br i1 %and.l179, label %and.rhs180, label %and.merge181, !dbg !89

and.rhs180:                                       ; preds = %merge176
  %eq182 = icmp eq i64 %call71, 117, !dbg !89
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !89
  %and.r184 = trunc i64 %eq.i64183 to i1, !dbg !89
  br label %and.merge181, !dbg !89

and.merge181:                                     ; preds = %and.rhs180, %merge176
  %and185 = phi i64 [ 0, %merge176 ], [ %eq.i64183, %and.rhs180 ], !dbg !89
  %and.l186 = trunc i64 %and185 to i1, !dbg !89
  br i1 %and.l186, label %and.rhs187, label %and.merge188, !dbg !89

and.rhs187:                                       ; preds = %and.merge181
  %eq189 = icmp eq i64 %call76, 116, !dbg !89
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !89
  %and.r191 = trunc i64 %eq.i64190 to i1, !dbg !89
  br label %and.merge188, !dbg !89

and.merge188:                                     ; preds = %and.rhs187, %and.merge181
  %and192 = phi i64 [ 0, %and.merge181 ], [ %eq.i64190, %and.rhs187 ], !dbg !89
  %cond193 = trunc i64 %and192 to i1, !dbg !89
  br i1 %cond193, label %then194, label %else195, !dbg !89

then194:                                          ; preds = %and.merge188
  ret i64 36, !dbg !90

else195:                                          ; preds = %and.merge188
  br label %merge196, !dbg !90

merge196:                                         ; preds = %else195
  %eq197 = icmp eq i64 %call66, 102, !dbg !90
  %eq.i64198 = zext i1 %eq197 to i64, !dbg !90
  %and.l199 = trunc i64 %eq.i64198 to i1, !dbg !90
  br i1 %and.l199, label %and.rhs200, label %and.merge201, !dbg !90

and.rhs200:                                       ; preds = %merge196
  %eq202 = icmp eq i64 %call71, 111, !dbg !90
  %eq.i64203 = zext i1 %eq202 to i64, !dbg !90
  %and.r204 = trunc i64 %eq.i64203 to i1, !dbg !90
  br label %and.merge201, !dbg !90

and.merge201:                                     ; preds = %and.rhs200, %merge196
  %and205 = phi i64 [ 0, %merge196 ], [ %eq.i64203, %and.rhs200 ], !dbg !90
  %and.l206 = trunc i64 %and205 to i1, !dbg !90
  br i1 %and.l206, label %and.rhs207, label %and.merge208, !dbg !90

and.rhs207:                                       ; preds = %and.merge201
  %eq209 = icmp eq i64 %call76, 114, !dbg !90
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !90
  %and.r211 = trunc i64 %eq.i64210 to i1, !dbg !90
  br label %and.merge208, !dbg !90

and.merge208:                                     ; preds = %and.rhs207, %and.merge201
  %and212 = phi i64 [ 0, %and.merge201 ], [ %eq.i64210, %and.rhs207 ], !dbg !90
  %cond213 = trunc i64 %and212 to i1, !dbg !90
  br i1 %cond213, label %then214, label %else215, !dbg !90

then214:                                          ; preds = %and.merge208
  ret i64 23, !dbg !84

else215:                                          ; preds = %and.merge208
  br label %merge216, !dbg !84

merge216:                                         ; preds = %else215
  br label %merge62, !dbg !84

then221:                                          ; preds = %merge62
  %name224 = load ptr, ptr %name, align 8, !dbg !91
  %v.i64225 = ptrtoint ptr %name224 to i64, !dbg !91
  %a.ptr226 = inttoptr i64 %v.i64225 to ptr, !dbg !91
  %call227 = call i64 @byte_at(ptr %a.ptr226, i64 0), !dbg !91
  %c0228 = alloca i64, align 8, !dbg !91
  store i64 %call227, ptr %c0228, align 8, !dbg !91
    #dbg_declare(ptr %c0228, !29, !DIExpression(), !92)
  %name229 = load ptr, ptr %name, align 8, !dbg !93
  %v.i64230 = ptrtoint ptr %name229 to i64, !dbg !93
  %a.ptr231 = inttoptr i64 %v.i64230 to ptr, !dbg !93
  %call232 = call i64 @byte_at(ptr %a.ptr231, i64 1), !dbg !93
  %c1233 = alloca i64, align 8, !dbg !93
  store i64 %call232, ptr %c1233, align 8, !dbg !93
    #dbg_declare(ptr %c1233, !30, !DIExpression(), !94)
  %name234 = load ptr, ptr %name, align 8, !dbg !95
  %v.i64235 = ptrtoint ptr %name234 to i64, !dbg !95
  %a.ptr236 = inttoptr i64 %v.i64235 to ptr, !dbg !95
  %call237 = call i64 @byte_at(ptr %a.ptr236, i64 2), !dbg !95
  %c2238 = alloca i64, align 8, !dbg !95
  store i64 %call237, ptr %c2238, align 8, !dbg !95
    #dbg_declare(ptr %c2238, !31, !DIExpression(), !96)
  %name239 = load ptr, ptr %name, align 8, !dbg !97
  %v.i64240 = ptrtoint ptr %name239 to i64, !dbg !97
  %a.ptr241 = inttoptr i64 %v.i64240 to ptr, !dbg !97
  %call242 = call i64 @byte_at(ptr %a.ptr241, i64 3), !dbg !97
  %c3 = alloca i64, align 8, !dbg !97
  store i64 %call242, ptr %c3, align 8, !dbg !97
    #dbg_declare(ptr %c3, !32, !DIExpression(), !98)
  %eq243 = icmp eq i64 %call227, 101, !dbg !97
  %eq.i64244 = zext i1 %eq243 to i64, !dbg !97
  %and.l245 = trunc i64 %eq.i64244 to i1, !dbg !97
  br i1 %and.l245, label %and.rhs246, label %and.merge247, !dbg !97

else222:                                          ; preds = %merge62
  br label %merge223, !dbg !99

merge223:                                         ; preds = %else222, %merge458
  %ifval459 = phi i64 [ 0, %merge458 ], [ 0, %else222 ], !dbg !99
  %eq460 = icmp eq i64 %call, 5, !dbg !99
  %eq.i64461 = zext i1 %eq460 to i64, !dbg !99
  %cond462 = trunc i64 %eq.i64461 to i1, !dbg !99
  br i1 %cond462, label %then463, label %else464, !dbg !99

and.rhs246:                                       ; preds = %then221
  %eq248 = icmp eq i64 %call232, 108, !dbg !97
  %eq.i64249 = zext i1 %eq248 to i64, !dbg !97
  %and.r250 = trunc i64 %eq.i64249 to i1, !dbg !97
  br label %and.merge247, !dbg !97

and.merge247:                                     ; preds = %and.rhs246, %then221
  %and251 = phi i64 [ 0, %then221 ], [ %eq.i64249, %and.rhs246 ], !dbg !97
  %and.l252 = trunc i64 %and251 to i1, !dbg !97
  br i1 %and.l252, label %and.rhs253, label %and.merge254, !dbg !97

and.rhs253:                                       ; preds = %and.merge247
  %eq255 = icmp eq i64 %call237, 115, !dbg !97
  %eq.i64256 = zext i1 %eq255 to i64, !dbg !97
  %and.r257 = trunc i64 %eq.i64256 to i1, !dbg !97
  br label %and.merge254, !dbg !97

and.merge254:                                     ; preds = %and.rhs253, %and.merge247
  %and258 = phi i64 [ 0, %and.merge247 ], [ %eq.i64256, %and.rhs253 ], !dbg !97
  %and.l259 = trunc i64 %and258 to i1, !dbg !97
  br i1 %and.l259, label %and.rhs260, label %and.merge261, !dbg !97

and.rhs260:                                       ; preds = %and.merge254
  %eq262 = icmp eq i64 %call242, 101, !dbg !97
  %eq.i64263 = zext i1 %eq262 to i64, !dbg !97
  %and.r264 = trunc i64 %eq.i64263 to i1, !dbg !97
  br label %and.merge261, !dbg !97

and.merge261:                                     ; preds = %and.rhs260, %and.merge254
  %and265 = phi i64 [ 0, %and.merge254 ], [ %eq.i64263, %and.rhs260 ], !dbg !97
  %cond266 = trunc i64 %and265 to i1, !dbg !97
  br i1 %cond266, label %then267, label %else268, !dbg !97

then267:                                          ; preds = %and.merge261
  ret i64 21, !dbg !100

else268:                                          ; preds = %and.merge261
  br label %merge269, !dbg !100

merge269:                                         ; preds = %else268
  %eq270 = icmp eq i64 %call227, 101, !dbg !100
  %eq.i64271 = zext i1 %eq270 to i64, !dbg !100
  %and.l272 = trunc i64 %eq.i64271 to i1, !dbg !100
  br i1 %and.l272, label %and.rhs273, label %and.merge274, !dbg !100

and.rhs273:                                       ; preds = %merge269
  %eq275 = icmp eq i64 %call232, 110, !dbg !100
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !100
  %and.r277 = trunc i64 %eq.i64276 to i1, !dbg !100
  br label %and.merge274, !dbg !100

and.merge274:                                     ; preds = %and.rhs273, %merge269
  %and278 = phi i64 [ 0, %merge269 ], [ %eq.i64276, %and.rhs273 ], !dbg !100
  %and.l279 = trunc i64 %and278 to i1, !dbg !100
  br i1 %and.l279, label %and.rhs280, label %and.merge281, !dbg !100

and.rhs280:                                       ; preds = %and.merge274
  %eq282 = icmp eq i64 %call237, 117, !dbg !100
  %eq.i64283 = zext i1 %eq282 to i64, !dbg !100
  %and.r284 = trunc i64 %eq.i64283 to i1, !dbg !100
  br label %and.merge281, !dbg !100

and.merge281:                                     ; preds = %and.rhs280, %and.merge274
  %and285 = phi i64 [ 0, %and.merge274 ], [ %eq.i64283, %and.rhs280 ], !dbg !100
  %and.l286 = trunc i64 %and285 to i1, !dbg !100
  br i1 %and.l286, label %and.rhs287, label %and.merge288, !dbg !100

and.rhs287:                                       ; preds = %and.merge281
  %eq289 = icmp eq i64 %call242, 109, !dbg !100
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !100
  %and.r291 = trunc i64 %eq.i64290 to i1, !dbg !100
  br label %and.merge288, !dbg !100

and.merge288:                                     ; preds = %and.rhs287, %and.merge281
  %and292 = phi i64 [ 0, %and.merge281 ], [ %eq.i64290, %and.rhs287 ], !dbg !100
  %cond293 = trunc i64 %and292 to i1, !dbg !100
  br i1 %cond293, label %then294, label %else295, !dbg !100

then294:                                          ; preds = %and.merge288
  ret i64 14, !dbg !101

else295:                                          ; preds = %and.merge288
  br label %merge296, !dbg !101

merge296:                                         ; preds = %else295
  %eq297 = icmp eq i64 %call227, 116, !dbg !101
  %eq.i64298 = zext i1 %eq297 to i64, !dbg !101
  %and.l299 = trunc i64 %eq.i64298 to i1, !dbg !101
  br i1 %and.l299, label %and.rhs300, label %and.merge301, !dbg !101

and.rhs300:                                       ; preds = %merge296
  %eq302 = icmp eq i64 %call232, 114, !dbg !101
  %eq.i64303 = zext i1 %eq302 to i64, !dbg !101
  %and.r304 = trunc i64 %eq.i64303 to i1, !dbg !101
  br label %and.merge301, !dbg !101

and.merge301:                                     ; preds = %and.rhs300, %merge296
  %and305 = phi i64 [ 0, %merge296 ], [ %eq.i64303, %and.rhs300 ], !dbg !101
  %and.l306 = trunc i64 %and305 to i1, !dbg !101
  br i1 %and.l306, label %and.rhs307, label %and.merge308, !dbg !101

and.rhs307:                                       ; preds = %and.merge301
  %eq309 = icmp eq i64 %call237, 117, !dbg !101
  %eq.i64310 = zext i1 %eq309 to i64, !dbg !101
  %and.r311 = trunc i64 %eq.i64310 to i1, !dbg !101
  br label %and.merge308, !dbg !101

and.merge308:                                     ; preds = %and.rhs307, %and.merge301
  %and312 = phi i64 [ 0, %and.merge301 ], [ %eq.i64310, %and.rhs307 ], !dbg !101
  %and.l313 = trunc i64 %and312 to i1, !dbg !101
  br i1 %and.l313, label %and.rhs314, label %and.merge315, !dbg !101

and.rhs314:                                       ; preds = %and.merge308
  %eq316 = icmp eq i64 %call242, 101, !dbg !101
  %eq.i64317 = zext i1 %eq316 to i64, !dbg !101
  %and.r318 = trunc i64 %eq.i64317 to i1, !dbg !101
  br label %and.merge315, !dbg !101

and.merge315:                                     ; preds = %and.rhs314, %and.merge308
  %and319 = phi i64 [ 0, %and.merge308 ], [ %eq.i64317, %and.rhs314 ], !dbg !101
  %cond320 = trunc i64 %and319 to i1, !dbg !101
  br i1 %cond320, label %then321, label %else322, !dbg !101

then321:                                          ; preds = %and.merge315
  ret i64 33, !dbg !102

else322:                                          ; preds = %and.merge315
  br label %merge323, !dbg !102

merge323:                                         ; preds = %else322
  %eq324 = icmp eq i64 %call227, 115, !dbg !102
  %eq.i64325 = zext i1 %eq324 to i64, !dbg !102
  %and.l326 = trunc i64 %eq.i64325 to i1, !dbg !102
  br i1 %and.l326, label %and.rhs327, label %and.merge328, !dbg !102

and.rhs327:                                       ; preds = %merge323
  %eq329 = icmp eq i64 %call232, 101, !dbg !102
  %eq.i64330 = zext i1 %eq329 to i64, !dbg !102
  %and.r331 = trunc i64 %eq.i64330 to i1, !dbg !102
  br label %and.merge328, !dbg !102

and.merge328:                                     ; preds = %and.rhs327, %merge323
  %and332 = phi i64 [ 0, %merge323 ], [ %eq.i64330, %and.rhs327 ], !dbg !102
  %and.l333 = trunc i64 %and332 to i1, !dbg !102
  br i1 %and.l333, label %and.rhs334, label %and.merge335, !dbg !102

and.rhs334:                                       ; preds = %and.merge328
  %eq336 = icmp eq i64 %call237, 108, !dbg !102
  %eq.i64337 = zext i1 %eq336 to i64, !dbg !102
  %and.r338 = trunc i64 %eq.i64337 to i1, !dbg !102
  br label %and.merge335, !dbg !102

and.merge335:                                     ; preds = %and.rhs334, %and.merge328
  %and339 = phi i64 [ 0, %and.merge328 ], [ %eq.i64337, %and.rhs334 ], !dbg !102
  %and.l340 = trunc i64 %and339 to i1, !dbg !102
  br i1 %and.l340, label %and.rhs341, label %and.merge342, !dbg !102

and.rhs341:                                       ; preds = %and.merge335
  %eq343 = icmp eq i64 %call242, 102, !dbg !102
  %eq.i64344 = zext i1 %eq343 to i64, !dbg !102
  %and.r345 = trunc i64 %eq.i64344 to i1, !dbg !102
  br label %and.merge342, !dbg !102

and.merge342:                                     ; preds = %and.rhs341, %and.merge335
  %and346 = phi i64 [ 0, %and.merge335 ], [ %eq.i64344, %and.rhs341 ], !dbg !102
  %cond347 = trunc i64 %and346 to i1, !dbg !102
  br i1 %cond347, label %then348, label %else349, !dbg !102

then348:                                          ; preds = %and.merge342
  ret i64 41, !dbg !103

else349:                                          ; preds = %and.merge342
  br label %merge350, !dbg !103

merge350:                                         ; preds = %else349
  %eq351 = icmp eq i64 %call227, 116, !dbg !103
  %eq.i64352 = zext i1 %eq351 to i64, !dbg !103
  %and.l353 = trunc i64 %eq.i64352 to i1, !dbg !103
  br i1 %and.l353, label %and.rhs354, label %and.merge355, !dbg !103

and.rhs354:                                       ; preds = %merge350
  %eq356 = icmp eq i64 %call232, 101, !dbg !103
  %eq.i64357 = zext i1 %eq356 to i64, !dbg !103
  %and.r358 = trunc i64 %eq.i64357 to i1, !dbg !103
  br label %and.merge355, !dbg !103

and.merge355:                                     ; preds = %and.rhs354, %merge350
  %and359 = phi i64 [ 0, %merge350 ], [ %eq.i64357, %and.rhs354 ], !dbg !103
  %and.l360 = trunc i64 %and359 to i1, !dbg !103
  br i1 %and.l360, label %and.rhs361, label %and.merge362, !dbg !103

and.rhs361:                                       ; preds = %and.merge355
  %eq363 = icmp eq i64 %call237, 115, !dbg !103
  %eq.i64364 = zext i1 %eq363 to i64, !dbg !103
  %and.r365 = trunc i64 %eq.i64364 to i1, !dbg !103
  br label %and.merge362, !dbg !103

and.merge362:                                     ; preds = %and.rhs361, %and.merge355
  %and366 = phi i64 [ 0, %and.merge355 ], [ %eq.i64364, %and.rhs361 ], !dbg !103
  %and.l367 = trunc i64 %and366 to i1, !dbg !103
  br i1 %and.l367, label %and.rhs368, label %and.merge369, !dbg !103

and.rhs368:                                       ; preds = %and.merge362
  %eq370 = icmp eq i64 %call242, 116, !dbg !103
  %eq.i64371 = zext i1 %eq370 to i64, !dbg !103
  %and.r372 = trunc i64 %eq.i64371 to i1, !dbg !103
  br label %and.merge369, !dbg !103

and.merge369:                                     ; preds = %and.rhs368, %and.merge362
  %and373 = phi i64 [ 0, %and.merge362 ], [ %eq.i64371, %and.rhs368 ], !dbg !103
  %cond374 = trunc i64 %and373 to i1, !dbg !103
  br i1 %cond374, label %then375, label %else376, !dbg !103

then375:                                          ; preds = %and.merge369
  ret i64 42, !dbg !104

else376:                                          ; preds = %and.merge369
  br label %merge377, !dbg !104

merge377:                                         ; preds = %else376
  %eq378 = icmp eq i64 %call227, 116, !dbg !104
  %eq.i64379 = zext i1 %eq378 to i64, !dbg !104
  %and.l380 = trunc i64 %eq.i64379 to i1, !dbg !104
  br i1 %and.l380, label %and.rhs381, label %and.merge382, !dbg !104

and.rhs381:                                       ; preds = %merge377
  %eq383 = icmp eq i64 %call232, 121, !dbg !104
  %eq.i64384 = zext i1 %eq383 to i64, !dbg !104
  %and.r385 = trunc i64 %eq.i64384 to i1, !dbg !104
  br label %and.merge382, !dbg !104

and.merge382:                                     ; preds = %and.rhs381, %merge377
  %and386 = phi i64 [ 0, %merge377 ], [ %eq.i64384, %and.rhs381 ], !dbg !104
  %and.l387 = trunc i64 %and386 to i1, !dbg !104
  br i1 %and.l387, label %and.rhs388, label %and.merge389, !dbg !104

and.rhs388:                                       ; preds = %and.merge382
  %eq390 = icmp eq i64 %call237, 112, !dbg !104
  %eq.i64391 = zext i1 %eq390 to i64, !dbg !104
  %and.r392 = trunc i64 %eq.i64391 to i1, !dbg !104
  br label %and.merge389, !dbg !104

and.merge389:                                     ; preds = %and.rhs388, %and.merge382
  %and393 = phi i64 [ 0, %and.merge382 ], [ %eq.i64391, %and.rhs388 ], !dbg !104
  %and.l394 = trunc i64 %and393 to i1, !dbg !104
  br i1 %and.l394, label %and.rhs395, label %and.merge396, !dbg !104

and.rhs395:                                       ; preds = %and.merge389
  %eq397 = icmp eq i64 %call242, 101, !dbg !104
  %eq.i64398 = zext i1 %eq397 to i64, !dbg !104
  %and.r399 = trunc i64 %eq.i64398 to i1, !dbg !104
  br label %and.merge396, !dbg !104

and.merge396:                                     ; preds = %and.rhs395, %and.merge389
  %and400 = phi i64 [ 0, %and.merge389 ], [ %eq.i64398, %and.rhs395 ], !dbg !104
  %cond401 = trunc i64 %and400 to i1, !dbg !104
  br i1 %cond401, label %then402, label %else403, !dbg !104

then402:                                          ; preds = %and.merge396
  ret i64 44, !dbg !105

else403:                                          ; preds = %and.merge396
  br label %merge404, !dbg !105

merge404:                                         ; preds = %else403
  %eq405 = icmp eq i64 %call227, 105, !dbg !105
  %eq.i64406 = zext i1 %eq405 to i64, !dbg !105
  %and.l407 = trunc i64 %eq.i64406 to i1, !dbg !105
  br i1 %and.l407, label %and.rhs408, label %and.merge409, !dbg !105

and.rhs408:                                       ; preds = %merge404
  %eq410 = icmp eq i64 %call232, 109, !dbg !105
  %eq.i64411 = zext i1 %eq410 to i64, !dbg !105
  %and.r412 = trunc i64 %eq.i64411 to i1, !dbg !105
  br label %and.merge409, !dbg !105

and.merge409:                                     ; preds = %and.rhs408, %merge404
  %and413 = phi i64 [ 0, %merge404 ], [ %eq.i64411, %and.rhs408 ], !dbg !105
  %and.l414 = trunc i64 %and413 to i1, !dbg !105
  br i1 %and.l414, label %and.rhs415, label %and.merge416, !dbg !105

and.rhs415:                                       ; preds = %and.merge409
  %eq417 = icmp eq i64 %call237, 112, !dbg !105
  %eq.i64418 = zext i1 %eq417 to i64, !dbg !105
  %and.r419 = trunc i64 %eq.i64418 to i1, !dbg !105
  br label %and.merge416, !dbg !105

and.merge416:                                     ; preds = %and.rhs415, %and.merge409
  %and420 = phi i64 [ 0, %and.merge409 ], [ %eq.i64418, %and.rhs415 ], !dbg !105
  %and.l421 = trunc i64 %and420 to i1, !dbg !105
  br i1 %and.l421, label %and.rhs422, label %and.merge423, !dbg !105

and.rhs422:                                       ; preds = %and.merge416
  %eq424 = icmp eq i64 %call242, 108, !dbg !105
  %eq.i64425 = zext i1 %eq424 to i64, !dbg !105
  %and.r426 = trunc i64 %eq.i64425 to i1, !dbg !105
  br label %and.merge423, !dbg !105

and.merge423:                                     ; preds = %and.rhs422, %and.merge416
  %and427 = phi i64 [ 0, %and.merge416 ], [ %eq.i64425, %and.rhs422 ], !dbg !105
  %cond428 = trunc i64 %and427 to i1, !dbg !105
  br i1 %cond428, label %then429, label %else430, !dbg !105

then429:                                          ; preds = %and.merge423
  ret i64 37, !dbg !106

else430:                                          ; preds = %and.merge423
  br label %merge431, !dbg !106

merge431:                                         ; preds = %else430
  %eq432 = icmp eq i64 %call227, 118, !dbg !106
  %eq.i64433 = zext i1 %eq432 to i64, !dbg !106
  %and.l434 = trunc i64 %eq.i64433 to i1, !dbg !106
  br i1 %and.l434, label %and.rhs435, label %and.merge436, !dbg !106

and.rhs435:                                       ; preds = %merge431
  %eq437 = icmp eq i64 %call232, 111, !dbg !106
  %eq.i64438 = zext i1 %eq437 to i64, !dbg !106
  %and.r439 = trunc i64 %eq.i64438 to i1, !dbg !106
  br label %and.merge436, !dbg !106

and.merge436:                                     ; preds = %and.rhs435, %merge431
  %and440 = phi i64 [ 0, %merge431 ], [ %eq.i64438, %and.rhs435 ], !dbg !106
  %and.l441 = trunc i64 %and440 to i1, !dbg !106
  br i1 %and.l441, label %and.rhs442, label %and.merge443, !dbg !106

and.rhs442:                                       ; preds = %and.merge436
  %eq444 = icmp eq i64 %call237, 105, !dbg !106
  %eq.i64445 = zext i1 %eq444 to i64, !dbg !106
  %and.r446 = trunc i64 %eq.i64445 to i1, !dbg !106
  br label %and.merge443, !dbg !106

and.merge443:                                     ; preds = %and.rhs442, %and.merge436
  %and447 = phi i64 [ 0, %and.merge436 ], [ %eq.i64445, %and.rhs442 ], !dbg !106
  %and.l448 = trunc i64 %and447 to i1, !dbg !106
  br i1 %and.l448, label %and.rhs449, label %and.merge450, !dbg !106

and.rhs449:                                       ; preds = %and.merge443
  %eq451 = icmp eq i64 %call242, 100, !dbg !106
  %eq.i64452 = zext i1 %eq451 to i64, !dbg !106
  %and.r453 = trunc i64 %eq.i64452 to i1, !dbg !106
  br label %and.merge450, !dbg !106

and.merge450:                                     ; preds = %and.rhs449, %and.merge443
  %and454 = phi i64 [ 0, %and.merge443 ], [ %eq.i64452, %and.rhs449 ], !dbg !106
  %cond455 = trunc i64 %and454 to i1, !dbg !106
  br i1 %cond455, label %then456, label %else457, !dbg !106

then456:                                          ; preds = %and.merge450
  ret i64 3, !dbg !99

else457:                                          ; preds = %and.merge450
  br label %merge458, !dbg !99

merge458:                                         ; preds = %else457
  br label %merge223, !dbg !99

then463:                                          ; preds = %merge223
  %name466 = load ptr, ptr %name, align 8, !dbg !107
  %v.i64467 = ptrtoint ptr %name466 to i64, !dbg !107
  %a.ptr468 = inttoptr i64 %v.i64467 to ptr, !dbg !107
  %call469 = call i64 @byte_at(ptr %a.ptr468, i64 0), !dbg !107
  %c0470 = alloca i64, align 8, !dbg !107
  store i64 %call469, ptr %c0470, align 8, !dbg !107
    #dbg_declare(ptr %c0470, !33, !DIExpression(), !108)
  %name471 = load ptr, ptr %name, align 8, !dbg !109
  %v.i64472 = ptrtoint ptr %name471 to i64, !dbg !109
  %a.ptr473 = inttoptr i64 %v.i64472 to ptr, !dbg !109
  %call474 = call i64 @byte_at(ptr %a.ptr473, i64 1), !dbg !109
  %c1475 = alloca i64, align 8, !dbg !109
  store i64 %call474, ptr %c1475, align 8, !dbg !109
    #dbg_declare(ptr %c1475, !34, !DIExpression(), !110)
  %name476 = load ptr, ptr %name, align 8, !dbg !111
  %v.i64477 = ptrtoint ptr %name476 to i64, !dbg !111
  %a.ptr478 = inttoptr i64 %v.i64477 to ptr, !dbg !111
  %call479 = call i64 @byte_at(ptr %a.ptr478, i64 2), !dbg !111
  %c2480 = alloca i64, align 8, !dbg !111
  store i64 %call479, ptr %c2480, align 8, !dbg !111
    #dbg_declare(ptr %c2480, !35, !DIExpression(), !112)
  %name481 = load ptr, ptr %name, align 8, !dbg !113
  %v.i64482 = ptrtoint ptr %name481 to i64, !dbg !113
  %a.ptr483 = inttoptr i64 %v.i64482 to ptr, !dbg !113
  %call484 = call i64 @byte_at(ptr %a.ptr483, i64 3), !dbg !113
  %c3485 = alloca i64, align 8, !dbg !113
  store i64 %call484, ptr %c3485, align 8, !dbg !113
    #dbg_declare(ptr %c3485, !36, !DIExpression(), !114)
  %name486 = load ptr, ptr %name, align 8, !dbg !115
  %v.i64487 = ptrtoint ptr %name486 to i64, !dbg !115
  %a.ptr488 = inttoptr i64 %v.i64487 to ptr, !dbg !115
  %call489 = call i64 @byte_at(ptr %a.ptr488, i64 4), !dbg !115
  %c4 = alloca i64, align 8, !dbg !115
  store i64 %call489, ptr %c4, align 8, !dbg !115
    #dbg_declare(ptr %c4, !37, !DIExpression(), !116)
  %eq490 = icmp eq i64 %call469, 99, !dbg !115
  %eq.i64491 = zext i1 %eq490 to i64, !dbg !115
  %and.l492 = trunc i64 %eq.i64491 to i1, !dbg !115
  br i1 %and.l492, label %and.rhs493, label %and.merge494, !dbg !115

else464:                                          ; preds = %merge223
  br label %merge465, !dbg !117

merge465:                                         ; preds = %else464, %merge795
  %ifval796 = phi i64 [ 0, %merge795 ], [ 0, %else464 ], !dbg !117
  %eq797 = icmp eq i64 %call, 6, !dbg !117
  %eq.i64798 = zext i1 %eq797 to i64, !dbg !117
  %cond799 = trunc i64 %eq.i64798 to i1, !dbg !117
  br i1 %cond799, label %then800, label %else801, !dbg !117

and.rhs493:                                       ; preds = %then463
  %eq495 = icmp eq i64 %call474, 111, !dbg !115
  %eq.i64496 = zext i1 %eq495 to i64, !dbg !115
  %and.r497 = trunc i64 %eq.i64496 to i1, !dbg !115
  br label %and.merge494, !dbg !115

and.merge494:                                     ; preds = %and.rhs493, %then463
  %and498 = phi i64 [ 0, %then463 ], [ %eq.i64496, %and.rhs493 ], !dbg !115
  %and.l499 = trunc i64 %and498 to i1, !dbg !115
  br i1 %and.l499, label %and.rhs500, label %and.merge501, !dbg !115

and.rhs500:                                       ; preds = %and.merge494
  %eq502 = icmp eq i64 %call479, 110, !dbg !115
  %eq.i64503 = zext i1 %eq502 to i64, !dbg !115
  %and.r504 = trunc i64 %eq.i64503 to i1, !dbg !115
  br label %and.merge501, !dbg !115

and.merge501:                                     ; preds = %and.rhs500, %and.merge494
  %and505 = phi i64 [ 0, %and.merge494 ], [ %eq.i64503, %and.rhs500 ], !dbg !115
  %and.l506 = trunc i64 %and505 to i1, !dbg !115
  br i1 %and.l506, label %and.rhs507, label %and.merge508, !dbg !115

and.rhs507:                                       ; preds = %and.merge501
  %eq509 = icmp eq i64 %call484, 115, !dbg !115
  %eq.i64510 = zext i1 %eq509 to i64, !dbg !115
  %and.r511 = trunc i64 %eq.i64510 to i1, !dbg !115
  br label %and.merge508, !dbg !115

and.merge508:                                     ; preds = %and.rhs507, %and.merge501
  %and512 = phi i64 [ 0, %and.merge501 ], [ %eq.i64510, %and.rhs507 ], !dbg !115
  %and.l513 = trunc i64 %and512 to i1, !dbg !115
  br i1 %and.l513, label %and.rhs514, label %and.merge515, !dbg !115

and.rhs514:                                       ; preds = %and.merge508
  %eq516 = icmp eq i64 %call489, 116, !dbg !115
  %eq.i64517 = zext i1 %eq516 to i64, !dbg !115
  %and.r518 = trunc i64 %eq.i64517 to i1, !dbg !115
  br label %and.merge515, !dbg !115

and.merge515:                                     ; preds = %and.rhs514, %and.merge508
  %and519 = phi i64 [ 0, %and.merge508 ], [ %eq.i64517, %and.rhs514 ], !dbg !115
  %cond520 = trunc i64 %and519 to i1, !dbg !115
  br i1 %cond520, label %then521, label %else522, !dbg !115

then521:                                          ; preds = %and.merge515
  ret i64 11, !dbg !118

else522:                                          ; preds = %and.merge515
  br label %merge523, !dbg !118

merge523:                                         ; preds = %else522
  %eq524 = icmp eq i64 %call469, 119, !dbg !118
  %eq.i64525 = zext i1 %eq524 to i64, !dbg !118
  %and.l526 = trunc i64 %eq.i64525 to i1, !dbg !118
  br i1 %and.l526, label %and.rhs527, label %and.merge528, !dbg !118

and.rhs527:                                       ; preds = %merge523
  %eq529 = icmp eq i64 %call474, 104, !dbg !118
  %eq.i64530 = zext i1 %eq529 to i64, !dbg !118
  %and.r531 = trunc i64 %eq.i64530 to i1, !dbg !118
  br label %and.merge528, !dbg !118

and.merge528:                                     ; preds = %and.rhs527, %merge523
  %and532 = phi i64 [ 0, %merge523 ], [ %eq.i64530, %and.rhs527 ], !dbg !118
  %and.l533 = trunc i64 %and532 to i1, !dbg !118
  br i1 %and.l533, label %and.rhs534, label %and.merge535, !dbg !118

and.rhs534:                                       ; preds = %and.merge528
  %eq536 = icmp eq i64 %call479, 105, !dbg !118
  %eq.i64537 = zext i1 %eq536 to i64, !dbg !118
  %and.r538 = trunc i64 %eq.i64537 to i1, !dbg !118
  br label %and.merge535, !dbg !118

and.merge535:                                     ; preds = %and.rhs534, %and.merge528
  %and539 = phi i64 [ 0, %and.merge528 ], [ %eq.i64537, %and.rhs534 ], !dbg !118
  %and.l540 = trunc i64 %and539 to i1, !dbg !118
  br i1 %and.l540, label %and.rhs541, label %and.merge542, !dbg !118

and.rhs541:                                       ; preds = %and.merge535
  %eq543 = icmp eq i64 %call484, 108, !dbg !118
  %eq.i64544 = zext i1 %eq543 to i64, !dbg !118
  %and.r545 = trunc i64 %eq.i64544 to i1, !dbg !118
  br label %and.merge542, !dbg !118

and.merge542:                                     ; preds = %and.rhs541, %and.merge535
  %and546 = phi i64 [ 0, %and.merge535 ], [ %eq.i64544, %and.rhs541 ], !dbg !118
  %and.l547 = trunc i64 %and546 to i1, !dbg !118
  br i1 %and.l547, label %and.rhs548, label %and.merge549, !dbg !118

and.rhs548:                                       ; preds = %and.merge542
  %eq550 = icmp eq i64 %call489, 101, !dbg !118
  %eq.i64551 = zext i1 %eq550 to i64, !dbg !118
  %and.r552 = trunc i64 %eq.i64551 to i1, !dbg !118
  br label %and.merge549, !dbg !118

and.merge549:                                     ; preds = %and.rhs548, %and.merge542
  %and553 = phi i64 [ 0, %and.merge542 ], [ %eq.i64551, %and.rhs548 ], !dbg !118
  %cond554 = trunc i64 %and553 to i1, !dbg !118
  br i1 %cond554, label %then555, label %else556, !dbg !118

then555:                                          ; preds = %and.merge549
  ret i64 24, !dbg !119

else556:                                          ; preds = %and.merge549
  br label %merge557, !dbg !119

merge557:                                         ; preds = %else556
  %eq558 = icmp eq i64 %call469, 98, !dbg !119
  %eq.i64559 = zext i1 %eq558 to i64, !dbg !119
  %and.l560 = trunc i64 %eq.i64559 to i1, !dbg !119
  br i1 %and.l560, label %and.rhs561, label %and.merge562, !dbg !119

and.rhs561:                                       ; preds = %merge557
  %eq563 = icmp eq i64 %call474, 114, !dbg !119
  %eq.i64564 = zext i1 %eq563 to i64, !dbg !119
  %and.r565 = trunc i64 %eq.i64564 to i1, !dbg !119
  br label %and.merge562, !dbg !119

and.merge562:                                     ; preds = %and.rhs561, %merge557
  %and566 = phi i64 [ 0, %merge557 ], [ %eq.i64564, %and.rhs561 ], !dbg !119
  %and.l567 = trunc i64 %and566 to i1, !dbg !119
  br i1 %and.l567, label %and.rhs568, label %and.merge569, !dbg !119

and.rhs568:                                       ; preds = %and.merge562
  %eq570 = icmp eq i64 %call479, 101, !dbg !119
  %eq.i64571 = zext i1 %eq570 to i64, !dbg !119
  %and.r572 = trunc i64 %eq.i64571 to i1, !dbg !119
  br label %and.merge569, !dbg !119

and.merge569:                                     ; preds = %and.rhs568, %and.merge562
  %and573 = phi i64 [ 0, %and.merge562 ], [ %eq.i64571, %and.rhs568 ], !dbg !119
  %and.l574 = trunc i64 %and573 to i1, !dbg !119
  br i1 %and.l574, label %and.rhs575, label %and.merge576, !dbg !119

and.rhs575:                                       ; preds = %and.merge569
  %eq577 = icmp eq i64 %call484, 97, !dbg !119
  %eq.i64578 = zext i1 %eq577 to i64, !dbg !119
  %and.r579 = trunc i64 %eq.i64578 to i1, !dbg !119
  br label %and.merge576, !dbg !119

and.merge576:                                     ; preds = %and.rhs575, %and.merge569
  %and580 = phi i64 [ 0, %and.merge569 ], [ %eq.i64578, %and.rhs575 ], !dbg !119
  %and.l581 = trunc i64 %and580 to i1, !dbg !119
  br i1 %and.l581, label %and.rhs582, label %and.merge583, !dbg !119

and.rhs582:                                       ; preds = %and.merge576
  %eq584 = icmp eq i64 %call489, 107, !dbg !119
  %eq.i64585 = zext i1 %eq584 to i64, !dbg !119
  %and.r586 = trunc i64 %eq.i64585 to i1, !dbg !119
  br label %and.merge583, !dbg !119

and.merge583:                                     ; preds = %and.rhs582, %and.merge576
  %and587 = phi i64 [ 0, %and.merge576 ], [ %eq.i64585, %and.rhs582 ], !dbg !119
  %cond588 = trunc i64 %and587 to i1, !dbg !119
  br i1 %cond588, label %then589, label %else590, !dbg !119

then589:                                          ; preds = %and.merge583
  ret i64 26, !dbg !120

else590:                                          ; preds = %and.merge583
  br label %merge591, !dbg !120

merge591:                                         ; preds = %else590
  %eq592 = icmp eq i64 %call469, 102, !dbg !120
  %eq.i64593 = zext i1 %eq592 to i64, !dbg !120
  %and.l594 = trunc i64 %eq.i64593 to i1, !dbg !120
  br i1 %and.l594, label %and.rhs595, label %and.merge596, !dbg !120

and.rhs595:                                       ; preds = %merge591
  %eq597 = icmp eq i64 %call474, 97, !dbg !120
  %eq.i64598 = zext i1 %eq597 to i64, !dbg !120
  %and.r599 = trunc i64 %eq.i64598 to i1, !dbg !120
  br label %and.merge596, !dbg !120

and.merge596:                                     ; preds = %and.rhs595, %merge591
  %and600 = phi i64 [ 0, %merge591 ], [ %eq.i64598, %and.rhs595 ], !dbg !120
  %and.l601 = trunc i64 %and600 to i1, !dbg !120
  br i1 %and.l601, label %and.rhs602, label %and.merge603, !dbg !120

and.rhs602:                                       ; preds = %and.merge596
  %eq604 = icmp eq i64 %call479, 108, !dbg !120
  %eq.i64605 = zext i1 %eq604 to i64, !dbg !120
  %and.r606 = trunc i64 %eq.i64605 to i1, !dbg !120
  br label %and.merge603, !dbg !120

and.merge603:                                     ; preds = %and.rhs602, %and.merge596
  %and607 = phi i64 [ 0, %and.merge596 ], [ %eq.i64605, %and.rhs602 ], !dbg !120
  %and.l608 = trunc i64 %and607 to i1, !dbg !120
  br i1 %and.l608, label %and.rhs609, label %and.merge610, !dbg !120

and.rhs609:                                       ; preds = %and.merge603
  %eq611 = icmp eq i64 %call484, 115, !dbg !120
  %eq.i64612 = zext i1 %eq611 to i64, !dbg !120
  %and.r613 = trunc i64 %eq.i64612 to i1, !dbg !120
  br label %and.merge610, !dbg !120

and.merge610:                                     ; preds = %and.rhs609, %and.merge603
  %and614 = phi i64 [ 0, %and.merge603 ], [ %eq.i64612, %and.rhs609 ], !dbg !120
  %and.l615 = trunc i64 %and614 to i1, !dbg !120
  br i1 %and.l615, label %and.rhs616, label %and.merge617, !dbg !120

and.rhs616:                                       ; preds = %and.merge610
  %eq618 = icmp eq i64 %call489, 101, !dbg !120
  %eq.i64619 = zext i1 %eq618 to i64, !dbg !120
  %and.r620 = trunc i64 %eq.i64619 to i1, !dbg !120
  br label %and.merge617, !dbg !120

and.merge617:                                     ; preds = %and.rhs616, %and.merge610
  %and621 = phi i64 [ 0, %and.merge610 ], [ %eq.i64619, %and.rhs616 ], !dbg !120
  %cond622 = trunc i64 %and621 to i1, !dbg !120
  br i1 %cond622, label %then623, label %else624, !dbg !120

then623:                                          ; preds = %and.merge617
  ret i64 34, !dbg !121

else624:                                          ; preds = %and.merge617
  br label %merge625, !dbg !121

merge625:                                         ; preds = %else624
  %eq626 = icmp eq i64 %call469, 109, !dbg !121
  %eq.i64627 = zext i1 %eq626 to i64, !dbg !121
  %and.l628 = trunc i64 %eq.i64627 to i1, !dbg !121
  br i1 %and.l628, label %and.rhs629, label %and.merge630, !dbg !121

and.rhs629:                                       ; preds = %merge625
  %eq631 = icmp eq i64 %call474, 97, !dbg !121
  %eq.i64632 = zext i1 %eq631 to i64, !dbg !121
  %and.r633 = trunc i64 %eq.i64632 to i1, !dbg !121
  br label %and.merge630, !dbg !121

and.merge630:                                     ; preds = %and.rhs629, %merge625
  %and634 = phi i64 [ 0, %merge625 ], [ %eq.i64632, %and.rhs629 ], !dbg !121
  %and.l635 = trunc i64 %and634 to i1, !dbg !121
  br i1 %and.l635, label %and.rhs636, label %and.merge637, !dbg !121

and.rhs636:                                       ; preds = %and.merge630
  %eq638 = icmp eq i64 %call479, 116, !dbg !121
  %eq.i64639 = zext i1 %eq638 to i64, !dbg !121
  %and.r640 = trunc i64 %eq.i64639 to i1, !dbg !121
  br label %and.merge637, !dbg !121

and.merge637:                                     ; preds = %and.rhs636, %and.merge630
  %and641 = phi i64 [ 0, %and.merge630 ], [ %eq.i64639, %and.rhs636 ], !dbg !121
  %and.l642 = trunc i64 %and641 to i1, !dbg !121
  br i1 %and.l642, label %and.rhs643, label %and.merge644, !dbg !121

and.rhs643:                                       ; preds = %and.merge637
  %eq645 = icmp eq i64 %call484, 99, !dbg !121
  %eq.i64646 = zext i1 %eq645 to i64, !dbg !121
  %and.r647 = trunc i64 %eq.i64646 to i1, !dbg !121
  br label %and.merge644, !dbg !121

and.merge644:                                     ; preds = %and.rhs643, %and.merge637
  %and648 = phi i64 [ 0, %and.merge637 ], [ %eq.i64646, %and.rhs643 ], !dbg !121
  %and.l649 = trunc i64 %and648 to i1, !dbg !121
  br i1 %and.l649, label %and.rhs650, label %and.merge651, !dbg !121

and.rhs650:                                       ; preds = %and.merge644
  %eq652 = icmp eq i64 %call489, 104, !dbg !121
  %eq.i64653 = zext i1 %eq652 to i64, !dbg !121
  %and.r654 = trunc i64 %eq.i64653 to i1, !dbg !121
  br label %and.merge651, !dbg !121

and.merge651:                                     ; preds = %and.rhs650, %and.merge644
  %and655 = phi i64 [ 0, %and.merge644 ], [ %eq.i64653, %and.rhs650 ], !dbg !121
  %cond656 = trunc i64 %and655 to i1, !dbg !121
  br i1 %cond656, label %then657, label %else658, !dbg !121

then657:                                          ; preds = %and.merge651
  ret i64 22, !dbg !122

else658:                                          ; preds = %and.merge651
  br label %merge659, !dbg !122

merge659:                                         ; preds = %else658
  %eq660 = icmp eq i64 %call469, 116, !dbg !122
  %eq.i64661 = zext i1 %eq660 to i64, !dbg !122
  %and.l662 = trunc i64 %eq.i64661 to i1, !dbg !122
  br i1 %and.l662, label %and.rhs663, label %and.merge664, !dbg !122

and.rhs663:                                       ; preds = %merge659
  %eq665 = icmp eq i64 %call474, 114, !dbg !122
  %eq.i64666 = zext i1 %eq665 to i64, !dbg !122
  %and.r667 = trunc i64 %eq.i64666 to i1, !dbg !122
  br label %and.merge664, !dbg !122

and.merge664:                                     ; preds = %and.rhs663, %merge659
  %and668 = phi i64 [ 0, %merge659 ], [ %eq.i64666, %and.rhs663 ], !dbg !122
  %and.l669 = trunc i64 %and668 to i1, !dbg !122
  br i1 %and.l669, label %and.rhs670, label %and.merge671, !dbg !122

and.rhs670:                                       ; preds = %and.merge664
  %eq672 = icmp eq i64 %call479, 97, !dbg !122
  %eq.i64673 = zext i1 %eq672 to i64, !dbg !122
  %and.r674 = trunc i64 %eq.i64673 to i1, !dbg !122
  br label %and.merge671, !dbg !122

and.merge671:                                     ; preds = %and.rhs670, %and.merge664
  %and675 = phi i64 [ 0, %and.merge664 ], [ %eq.i64673, %and.rhs670 ], !dbg !122
  %and.l676 = trunc i64 %and675 to i1, !dbg !122
  br i1 %and.l676, label %and.rhs677, label %and.merge678, !dbg !122

and.rhs677:                                       ; preds = %and.merge671
  %eq679 = icmp eq i64 %call484, 105, !dbg !122
  %eq.i64680 = zext i1 %eq679 to i64, !dbg !122
  %and.r681 = trunc i64 %eq.i64680 to i1, !dbg !122
  br label %and.merge678, !dbg !122

and.merge678:                                     ; preds = %and.rhs677, %and.merge671
  %and682 = phi i64 [ 0, %and.merge671 ], [ %eq.i64680, %and.rhs677 ], !dbg !122
  %and.l683 = trunc i64 %and682 to i1, !dbg !122
  br i1 %and.l683, label %and.rhs684, label %and.merge685, !dbg !122

and.rhs684:                                       ; preds = %and.merge678
  %eq686 = icmp eq i64 %call489, 116, !dbg !122
  %eq.i64687 = zext i1 %eq686 to i64, !dbg !122
  %and.r688 = trunc i64 %eq.i64687 to i1, !dbg !122
  br label %and.merge685, !dbg !122

and.merge685:                                     ; preds = %and.rhs684, %and.merge678
  %and689 = phi i64 [ 0, %and.merge678 ], [ %eq.i64687, %and.rhs684 ], !dbg !122
  %cond690 = trunc i64 %and689 to i1, !dbg !122
  br i1 %cond690, label %then691, label %else692, !dbg !122

then691:                                          ; preds = %and.merge685
  ret i64 43, !dbg !123

else692:                                          ; preds = %and.merge685
  br label %merge693, !dbg !123

merge693:                                         ; preds = %else692
  %eq694 = icmp eq i64 %call469, 119, !dbg !123
  %eq.i64695 = zext i1 %eq694 to i64, !dbg !123
  %and.l696 = trunc i64 %eq.i64695 to i1, !dbg !123
  br i1 %and.l696, label %and.rhs697, label %and.merge698, !dbg !123

and.rhs697:                                       ; preds = %merge693
  %eq699 = icmp eq i64 %call474, 104, !dbg !123
  %eq.i64700 = zext i1 %eq699 to i64, !dbg !123
  %and.r701 = trunc i64 %eq.i64700 to i1, !dbg !123
  br label %and.merge698, !dbg !123

and.merge698:                                     ; preds = %and.rhs697, %merge693
  %and702 = phi i64 [ 0, %merge693 ], [ %eq.i64700, %and.rhs697 ], !dbg !123
  %and.l703 = trunc i64 %and702 to i1, !dbg !123
  br i1 %and.l703, label %and.rhs704, label %and.merge705, !dbg !123

and.rhs704:                                       ; preds = %and.merge698
  %eq706 = icmp eq i64 %call479, 101, !dbg !123
  %eq.i64707 = zext i1 %eq706 to i64, !dbg !123
  %and.r708 = trunc i64 %eq.i64707 to i1, !dbg !123
  br label %and.merge705, !dbg !123

and.merge705:                                     ; preds = %and.rhs704, %and.merge698
  %and709 = phi i64 [ 0, %and.merge698 ], [ %eq.i64707, %and.rhs704 ], !dbg !123
  %and.l710 = trunc i64 %and709 to i1, !dbg !123
  br i1 %and.l710, label %and.rhs711, label %and.merge712, !dbg !123

and.rhs711:                                       ; preds = %and.merge705
  %eq713 = icmp eq i64 %call484, 114, !dbg !123
  %eq.i64714 = zext i1 %eq713 to i64, !dbg !123
  %and.r715 = trunc i64 %eq.i64714 to i1, !dbg !123
  br label %and.merge712, !dbg !123

and.merge712:                                     ; preds = %and.rhs711, %and.merge705
  %and716 = phi i64 [ 0, %and.merge705 ], [ %eq.i64714, %and.rhs711 ], !dbg !123
  %and.l717 = trunc i64 %and716 to i1, !dbg !123
  br i1 %and.l717, label %and.rhs718, label %and.merge719, !dbg !123

and.rhs718:                                       ; preds = %and.merge712
  %eq720 = icmp eq i64 %call489, 101, !dbg !123
  %eq.i64721 = zext i1 %eq720 to i64, !dbg !123
  %and.r722 = trunc i64 %eq.i64721 to i1, !dbg !123
  br label %and.merge719, !dbg !123

and.merge719:                                     ; preds = %and.rhs718, %and.merge712
  %and723 = phi i64 [ 0, %and.merge712 ], [ %eq.i64721, %and.rhs718 ], !dbg !123
  %cond724 = trunc i64 %and723 to i1, !dbg !123
  br i1 %cond724, label %then725, label %else726, !dbg !123

then725:                                          ; preds = %and.merge719
  ret i64 46, !dbg !124

else726:                                          ; preds = %and.merge719
  br label %merge727, !dbg !124

merge727:                                         ; preds = %else726
  %eq728 = icmp eq i64 %call469, 100, !dbg !124
  %eq.i64729 = zext i1 %eq728 to i64, !dbg !124
  %and.l730 = trunc i64 %eq.i64729 to i1, !dbg !124
  br i1 %and.l730, label %and.rhs731, label %and.merge732, !dbg !124

and.rhs731:                                       ; preds = %merge727
  %eq733 = icmp eq i64 %call474, 101, !dbg !124
  %eq.i64734 = zext i1 %eq733 to i64, !dbg !124
  %and.r735 = trunc i64 %eq.i64734 to i1, !dbg !124
  br label %and.merge732, !dbg !124

and.merge732:                                     ; preds = %and.rhs731, %merge727
  %and736 = phi i64 [ 0, %merge727 ], [ %eq.i64734, %and.rhs731 ], !dbg !124
  %and.l737 = trunc i64 %and736 to i1, !dbg !124
  br i1 %and.l737, label %and.rhs738, label %and.merge739, !dbg !124

and.rhs738:                                       ; preds = %and.merge732
  %eq740 = icmp eq i64 %call479, 102, !dbg !124
  %eq.i64741 = zext i1 %eq740 to i64, !dbg !124
  %and.r742 = trunc i64 %eq.i64741 to i1, !dbg !124
  br label %and.merge739, !dbg !124

and.merge739:                                     ; preds = %and.rhs738, %and.merge732
  %and743 = phi i64 [ 0, %and.merge732 ], [ %eq.i64741, %and.rhs738 ], !dbg !124
  %and.l744 = trunc i64 %and743 to i1, !dbg !124
  br i1 %and.l744, label %and.rhs745, label %and.merge746, !dbg !124

and.rhs745:                                       ; preds = %and.merge739
  %eq747 = icmp eq i64 %call484, 101, !dbg !124
  %eq.i64748 = zext i1 %eq747 to i64, !dbg !124
  %and.r749 = trunc i64 %eq.i64748 to i1, !dbg !124
  br label %and.merge746, !dbg !124

and.merge746:                                     ; preds = %and.rhs745, %and.merge739
  %and750 = phi i64 [ 0, %and.merge739 ], [ %eq.i64748, %and.rhs745 ], !dbg !124
  %and.l751 = trunc i64 %and750 to i1, !dbg !124
  br i1 %and.l751, label %and.rhs752, label %and.merge753, !dbg !124

and.rhs752:                                       ; preds = %and.merge746
  %eq754 = icmp eq i64 %call489, 114, !dbg !124
  %eq.i64755 = zext i1 %eq754 to i64, !dbg !124
  %and.r756 = trunc i64 %eq.i64755 to i1, !dbg !124
  br label %and.merge753, !dbg !124

and.merge753:                                     ; preds = %and.rhs752, %and.merge746
  %and757 = phi i64 [ 0, %and.merge746 ], [ %eq.i64755, %and.rhs752 ], !dbg !124
  %cond758 = trunc i64 %and757 to i1, !dbg !124
  br i1 %cond758, label %then759, label %else760, !dbg !124

then759:                                          ; preds = %and.merge753
  ret i64 28, !dbg !125

else760:                                          ; preds = %and.merge753
  br label %merge761, !dbg !125

merge761:                                         ; preds = %else760
  %eq762 = icmp eq i64 %call469, 97, !dbg !125
  %eq.i64763 = zext i1 %eq762 to i64, !dbg !125
  %and.l764 = trunc i64 %eq.i64763 to i1, !dbg !125
  br i1 %and.l764, label %and.rhs765, label %and.merge766, !dbg !125

and.rhs765:                                       ; preds = %merge761
  %eq767 = icmp eq i64 %call474, 119, !dbg !125
  %eq.i64768 = zext i1 %eq767 to i64, !dbg !125
  %and.r769 = trunc i64 %eq.i64768 to i1, !dbg !125
  br label %and.merge766, !dbg !125

and.merge766:                                     ; preds = %and.rhs765, %merge761
  %and770 = phi i64 [ 0, %merge761 ], [ %eq.i64768, %and.rhs765 ], !dbg !125
  %and.l771 = trunc i64 %and770 to i1, !dbg !125
  br i1 %and.l771, label %and.rhs772, label %and.merge773, !dbg !125

and.rhs772:                                       ; preds = %and.merge766
  %eq774 = icmp eq i64 %call479, 97, !dbg !125
  %eq.i64775 = zext i1 %eq774 to i64, !dbg !125
  %and.r776 = trunc i64 %eq.i64775 to i1, !dbg !125
  br label %and.merge773, !dbg !125

and.merge773:                                     ; preds = %and.rhs772, %and.merge766
  %and777 = phi i64 [ 0, %and.merge766 ], [ %eq.i64775, %and.rhs772 ], !dbg !125
  %and.l778 = trunc i64 %and777 to i1, !dbg !125
  br i1 %and.l778, label %and.rhs779, label %and.merge780, !dbg !125

and.rhs779:                                       ; preds = %and.merge773
  %eq781 = icmp eq i64 %call484, 105, !dbg !125
  %eq.i64782 = zext i1 %eq781 to i64, !dbg !125
  %and.r783 = trunc i64 %eq.i64782 to i1, !dbg !125
  br label %and.merge780, !dbg !125

and.merge780:                                     ; preds = %and.rhs779, %and.merge773
  %and784 = phi i64 [ 0, %and.merge773 ], [ %eq.i64782, %and.rhs779 ], !dbg !125
  %and.l785 = trunc i64 %and784 to i1, !dbg !125
  br i1 %and.l785, label %and.rhs786, label %and.merge787, !dbg !125

and.rhs786:                                       ; preds = %and.merge780
  %eq788 = icmp eq i64 %call489, 116, !dbg !125
  %eq.i64789 = zext i1 %eq788 to i64, !dbg !125
  %and.r790 = trunc i64 %eq.i64789 to i1, !dbg !125
  br label %and.merge787, !dbg !125

and.merge787:                                     ; preds = %and.rhs786, %and.merge780
  %and791 = phi i64 [ 0, %and.merge780 ], [ %eq.i64789, %and.rhs786 ], !dbg !125
  %cond792 = trunc i64 %and791 to i1, !dbg !125
  br i1 %cond792, label %then793, label %else794, !dbg !125

then793:                                          ; preds = %and.merge787
  ret i64 51, !dbg !117

else794:                                          ; preds = %and.merge787
  br label %merge795, !dbg !117

merge795:                                         ; preds = %else794
  br label %merge465, !dbg !117

then800:                                          ; preds = %merge465
  %name803 = load ptr, ptr %name, align 8, !dbg !126
  %v.i64804 = ptrtoint ptr %name803 to i64, !dbg !126
  %a.ptr805 = inttoptr i64 %v.i64804 to ptr, !dbg !126
  %call806 = call i64 @byte_at(ptr %a.ptr805, i64 0), !dbg !126
  %c0807 = alloca i64, align 8, !dbg !126
  store i64 %call806, ptr %c0807, align 8, !dbg !126
    #dbg_declare(ptr %c0807, !38, !DIExpression(), !127)
  %name808 = load ptr, ptr %name, align 8, !dbg !128
  %v.i64809 = ptrtoint ptr %name808 to i64, !dbg !128
  %a.ptr810 = inttoptr i64 %v.i64809 to ptr, !dbg !128
  %call811 = call i64 @byte_at(ptr %a.ptr810, i64 1), !dbg !128
  %c1812 = alloca i64, align 8, !dbg !128
  store i64 %call811, ptr %c1812, align 8, !dbg !128
    #dbg_declare(ptr %c1812, !39, !DIExpression(), !129)
  %name813 = load ptr, ptr %name, align 8, !dbg !130
  %v.i64814 = ptrtoint ptr %name813 to i64, !dbg !130
  %a.ptr815 = inttoptr i64 %v.i64814 to ptr, !dbg !130
  %call816 = call i64 @byte_at(ptr %a.ptr815, i64 2), !dbg !130
  %c2817 = alloca i64, align 8, !dbg !130
  store i64 %call816, ptr %c2817, align 8, !dbg !130
    #dbg_declare(ptr %c2817, !40, !DIExpression(), !131)
  %name818 = load ptr, ptr %name, align 8, !dbg !132
  %v.i64819 = ptrtoint ptr %name818 to i64, !dbg !132
  %a.ptr820 = inttoptr i64 %v.i64819 to ptr, !dbg !132
  %call821 = call i64 @byte_at(ptr %a.ptr820, i64 3), !dbg !132
  %c3822 = alloca i64, align 8, !dbg !132
  store i64 %call821, ptr %c3822, align 8, !dbg !132
    #dbg_declare(ptr %c3822, !41, !DIExpression(), !133)
  %name823 = load ptr, ptr %name, align 8, !dbg !134
  %v.i64824 = ptrtoint ptr %name823 to i64, !dbg !134
  %a.ptr825 = inttoptr i64 %v.i64824 to ptr, !dbg !134
  %call826 = call i64 @byte_at(ptr %a.ptr825, i64 4), !dbg !134
  %c4827 = alloca i64, align 8, !dbg !134
  store i64 %call826, ptr %c4827, align 8, !dbg !134
    #dbg_declare(ptr %c4827, !42, !DIExpression(), !135)
  %name828 = load ptr, ptr %name, align 8, !dbg !136
  %v.i64829 = ptrtoint ptr %name828 to i64, !dbg !136
  %a.ptr830 = inttoptr i64 %v.i64829 to ptr, !dbg !136
  %call831 = call i64 @byte_at(ptr %a.ptr830, i64 5), !dbg !136
  %c5 = alloca i64, align 8, !dbg !136
  store i64 %call831, ptr %c5, align 8, !dbg !136
    #dbg_declare(ptr %c5, !43, !DIExpression(), !137)
  %eq832 = icmp eq i64 %call806, 114, !dbg !136
  %eq.i64833 = zext i1 %eq832 to i64, !dbg !136
  %and.l834 = trunc i64 %eq.i64833 to i1, !dbg !136
  br i1 %and.l834, label %and.rhs835, label %and.merge836, !dbg !136

else801:                                          ; preds = %merge465
  br label %merge802, !dbg !138

merge802:                                         ; preds = %else801, %merge995
  %ifval996 = phi i64 [ 0, %merge995 ], [ 0, %else801 ], !dbg !138
  %eq997 = icmp eq i64 %call, 7, !dbg !138
  %eq.i64998 = zext i1 %eq997 to i64, !dbg !138
  %cond999 = trunc i64 %eq.i64998 to i1, !dbg !138
  br i1 %cond999, label %then1000, label %else1001, !dbg !138

and.rhs835:                                       ; preds = %then800
  %eq837 = icmp eq i64 %call811, 101, !dbg !136
  %eq.i64838 = zext i1 %eq837 to i64, !dbg !136
  %and.r839 = trunc i64 %eq.i64838 to i1, !dbg !136
  br label %and.merge836, !dbg !136

and.merge836:                                     ; preds = %and.rhs835, %then800
  %and840 = phi i64 [ 0, %then800 ], [ %eq.i64838, %and.rhs835 ], !dbg !136
  %and.l841 = trunc i64 %and840 to i1, !dbg !136
  br i1 %and.l841, label %and.rhs842, label %and.merge843, !dbg !136

and.rhs842:                                       ; preds = %and.merge836
  %eq844 = icmp eq i64 %call816, 116, !dbg !136
  %eq.i64845 = zext i1 %eq844 to i64, !dbg !136
  %and.r846 = trunc i64 %eq.i64845 to i1, !dbg !136
  br label %and.merge843, !dbg !136

and.merge843:                                     ; preds = %and.rhs842, %and.merge836
  %and847 = phi i64 [ 0, %and.merge836 ], [ %eq.i64845, %and.rhs842 ], !dbg !136
  %and.l848 = trunc i64 %and847 to i1, !dbg !136
  br i1 %and.l848, label %and.rhs849, label %and.merge850, !dbg !136

and.rhs849:                                       ; preds = %and.merge843
  %eq851 = icmp eq i64 %call821, 117, !dbg !136
  %eq.i64852 = zext i1 %eq851 to i64, !dbg !136
  %and.r853 = trunc i64 %eq.i64852 to i1, !dbg !136
  br label %and.merge850, !dbg !136

and.merge850:                                     ; preds = %and.rhs849, %and.merge843
  %and854 = phi i64 [ 0, %and.merge843 ], [ %eq.i64852, %and.rhs849 ], !dbg !136
  %and.l855 = trunc i64 %and854 to i1, !dbg !136
  br i1 %and.l855, label %and.rhs856, label %and.merge857, !dbg !136

and.rhs856:                                       ; preds = %and.merge850
  %eq858 = icmp eq i64 %call826, 114, !dbg !136
  %eq.i64859 = zext i1 %eq858 to i64, !dbg !136
  %and.r860 = trunc i64 %eq.i64859 to i1, !dbg !136
  br label %and.merge857, !dbg !136

and.merge857:                                     ; preds = %and.rhs856, %and.merge850
  %and861 = phi i64 [ 0, %and.merge850 ], [ %eq.i64859, %and.rhs856 ], !dbg !136
  %and.l862 = trunc i64 %and861 to i1, !dbg !136
  br i1 %and.l862, label %and.rhs863, label %and.merge864, !dbg !136

and.rhs863:                                       ; preds = %and.merge857
  %eq865 = icmp eq i64 %call831, 110, !dbg !136
  %eq.i64866 = zext i1 %eq865 to i64, !dbg !136
  %and.r867 = trunc i64 %eq.i64866 to i1, !dbg !136
  br label %and.merge864, !dbg !136

and.merge864:                                     ; preds = %and.rhs863, %and.merge857
  %and868 = phi i64 [ 0, %and.merge857 ], [ %eq.i64866, %and.rhs863 ], !dbg !136
  %cond869 = trunc i64 %and868 to i1, !dbg !136
  br i1 %cond869, label %then870, label %else871, !dbg !136

then870:                                          ; preds = %and.merge864
  ret i64 19, !dbg !139

else871:                                          ; preds = %and.merge864
  br label %merge872, !dbg !139

merge872:                                         ; preds = %else871
  %eq873 = icmp eq i64 %call806, 115, !dbg !139
  %eq.i64874 = zext i1 %eq873 to i64, !dbg !139
  %and.l875 = trunc i64 %eq.i64874 to i1, !dbg !139
  br i1 %and.l875, label %and.rhs876, label %and.merge877, !dbg !139

and.rhs876:                                       ; preds = %merge872
  %eq878 = icmp eq i64 %call811, 116, !dbg !139
  %eq.i64879 = zext i1 %eq878 to i64, !dbg !139
  %and.r880 = trunc i64 %eq.i64879 to i1, !dbg !139
  br label %and.merge877, !dbg !139

and.merge877:                                     ; preds = %and.rhs876, %merge872
  %and881 = phi i64 [ 0, %merge872 ], [ %eq.i64879, %and.rhs876 ], !dbg !139
  %and.l882 = trunc i64 %and881 to i1, !dbg !139
  br i1 %and.l882, label %and.rhs883, label %and.merge884, !dbg !139

and.rhs883:                                       ; preds = %and.merge877
  %eq885 = icmp eq i64 %call816, 114, !dbg !139
  %eq.i64886 = zext i1 %eq885 to i64, !dbg !139
  %and.r887 = trunc i64 %eq.i64886 to i1, !dbg !139
  br label %and.merge884, !dbg !139

and.merge884:                                     ; preds = %and.rhs883, %and.merge877
  %and888 = phi i64 [ 0, %and.merge877 ], [ %eq.i64886, %and.rhs883 ], !dbg !139
  %and.l889 = trunc i64 %and888 to i1, !dbg !139
  br i1 %and.l889, label %and.rhs890, label %and.merge891, !dbg !139

and.rhs890:                                       ; preds = %and.merge884
  %eq892 = icmp eq i64 %call821, 117, !dbg !139
  %eq.i64893 = zext i1 %eq892 to i64, !dbg !139
  %and.r894 = trunc i64 %eq.i64893 to i1, !dbg !139
  br label %and.merge891, !dbg !139

and.merge891:                                     ; preds = %and.rhs890, %and.merge884
  %and895 = phi i64 [ 0, %and.merge884 ], [ %eq.i64893, %and.rhs890 ], !dbg !139
  %and.l896 = trunc i64 %and895 to i1, !dbg !139
  br i1 %and.l896, label %and.rhs897, label %and.merge898, !dbg !139

and.rhs897:                                       ; preds = %and.merge891
  %eq899 = icmp eq i64 %call826, 99, !dbg !139
  %eq.i64900 = zext i1 %eq899 to i64, !dbg !139
  %and.r901 = trunc i64 %eq.i64900 to i1, !dbg !139
  br label %and.merge898, !dbg !139

and.merge898:                                     ; preds = %and.rhs897, %and.merge891
  %and902 = phi i64 [ 0, %and.merge891 ], [ %eq.i64900, %and.rhs897 ], !dbg !139
  %and.l903 = trunc i64 %and902 to i1, !dbg !139
  br i1 %and.l903, label %and.rhs904, label %and.merge905, !dbg !139

and.rhs904:                                       ; preds = %and.merge898
  %eq906 = icmp eq i64 %call831, 116, !dbg !139
  %eq.i64907 = zext i1 %eq906 to i64, !dbg !139
  %and.r908 = trunc i64 %eq.i64907 to i1, !dbg !139
  br label %and.merge905, !dbg !139

and.merge905:                                     ; preds = %and.rhs904, %and.merge898
  %and909 = phi i64 [ 0, %and.merge898 ], [ %eq.i64907, %and.rhs904 ], !dbg !139
  %cond910 = trunc i64 %and909 to i1, !dbg !139
  br i1 %cond910, label %then911, label %else912, !dbg !139

then911:                                          ; preds = %and.merge905
  ret i64 13, !dbg !140

else912:                                          ; preds = %and.merge905
  br label %merge913, !dbg !140

merge913:                                         ; preds = %else912
  %eq914 = icmp eq i64 %call806, 112, !dbg !140
  %eq.i64915 = zext i1 %eq914 to i64, !dbg !140
  %and.l916 = trunc i64 %eq.i64915 to i1, !dbg !140
  br i1 %and.l916, label %and.rhs917, label %and.merge918, !dbg !140

and.rhs917:                                       ; preds = %merge913
  %eq919 = icmp eq i64 %call811, 101, !dbg !140
  %eq.i64920 = zext i1 %eq919 to i64, !dbg !140
  %and.r921 = trunc i64 %eq.i64920 to i1, !dbg !140
  br label %and.merge918, !dbg !140

and.merge918:                                     ; preds = %and.rhs917, %merge913
  %and922 = phi i64 [ 0, %merge913 ], [ %eq.i64920, %and.rhs917 ], !dbg !140
  %and.l923 = trunc i64 %and922 to i1, !dbg !140
  br i1 %and.l923, label %and.rhs924, label %and.merge925, !dbg !140

and.rhs924:                                       ; preds = %and.merge918
  %eq926 = icmp eq i64 %call816, 114, !dbg !140
  %eq.i64927 = zext i1 %eq926 to i64, !dbg !140
  %and.r928 = trunc i64 %eq.i64927 to i1, !dbg !140
  br label %and.merge925, !dbg !140

and.merge925:                                     ; preds = %and.rhs924, %and.merge918
  %and929 = phi i64 [ 0, %and.merge918 ], [ %eq.i64927, %and.rhs924 ], !dbg !140
  %and.l930 = trunc i64 %and929 to i1, !dbg !140
  br i1 %and.l930, label %and.rhs931, label %and.merge932, !dbg !140

and.rhs931:                                       ; preds = %and.merge925
  %eq933 = icmp eq i64 %call821, 105, !dbg !140
  %eq.i64934 = zext i1 %eq933 to i64, !dbg !140
  %and.r935 = trunc i64 %eq.i64934 to i1, !dbg !140
  br label %and.merge932, !dbg !140

and.merge932:                                     ; preds = %and.rhs931, %and.merge925
  %and936 = phi i64 [ 0, %and.merge925 ], [ %eq.i64934, %and.rhs931 ], !dbg !140
  %and.l937 = trunc i64 %and936 to i1, !dbg !140
  br i1 %and.l937, label %and.rhs938, label %and.merge939, !dbg !140

and.rhs938:                                       ; preds = %and.merge932
  %eq940 = icmp eq i64 %call826, 112, !dbg !140
  %eq.i64941 = zext i1 %eq940 to i64, !dbg !140
  %and.r942 = trunc i64 %eq.i64941 to i1, !dbg !140
  br label %and.merge939, !dbg !140

and.merge939:                                     ; preds = %and.rhs938, %and.merge932
  %and943 = phi i64 [ 0, %and.merge932 ], [ %eq.i64941, %and.rhs938 ], !dbg !140
  %and.l944 = trunc i64 %and943 to i1, !dbg !140
  br i1 %and.l944, label %and.rhs945, label %and.merge946, !dbg !140

and.rhs945:                                       ; preds = %and.merge939
  %eq947 = icmp eq i64 %call831, 104, !dbg !140
  %eq.i64948 = zext i1 %eq947 to i64, !dbg !140
  %and.r949 = trunc i64 %eq.i64948 to i1, !dbg !140
  br label %and.merge946, !dbg !140

and.merge946:                                     ; preds = %and.rhs945, %and.merge939
  %and950 = phi i64 [ 0, %and.merge939 ], [ %eq.i64948, %and.rhs945 ], !dbg !140
  %cond951 = trunc i64 %and950 to i1, !dbg !140
  br i1 %cond951, label %then952, label %else953, !dbg !140

then952:                                          ; preds = %and.merge946
  ret i64 17, !dbg !141

else953:                                          ; preds = %and.merge946
  br label %merge954, !dbg !141

merge954:                                         ; preds = %else953
  %eq955 = icmp eq i64 %call806, 117, !dbg !141
  %eq.i64956 = zext i1 %eq955 to i64, !dbg !141
  %and.l957 = trunc i64 %eq.i64956 to i1, !dbg !141
  br i1 %and.l957, label %and.rhs958, label %and.merge959, !dbg !141

and.rhs958:                                       ; preds = %merge954
  %eq960 = icmp eq i64 %call811, 110, !dbg !141
  %eq.i64961 = zext i1 %eq960 to i64, !dbg !141
  %and.r962 = trunc i64 %eq.i64961 to i1, !dbg !141
  br label %and.merge959, !dbg !141

and.merge959:                                     ; preds = %and.rhs958, %merge954
  %and963 = phi i64 [ 0, %merge954 ], [ %eq.i64961, %and.rhs958 ], !dbg !141
  %and.l964 = trunc i64 %and963 to i1, !dbg !141
  br i1 %and.l964, label %and.rhs965, label %and.merge966, !dbg !141

and.rhs965:                                       ; preds = %and.merge959
  %eq967 = icmp eq i64 %call816, 115, !dbg !141
  %eq.i64968 = zext i1 %eq967 to i64, !dbg !141
  %and.r969 = trunc i64 %eq.i64968 to i1, !dbg !141
  br label %and.merge966, !dbg !141

and.merge966:                                     ; preds = %and.rhs965, %and.merge959
  %and970 = phi i64 [ 0, %and.merge959 ], [ %eq.i64968, %and.rhs965 ], !dbg !141
  %and.l971 = trunc i64 %and970 to i1, !dbg !141
  br i1 %and.l971, label %and.rhs972, label %and.merge973, !dbg !141

and.rhs972:                                       ; preds = %and.merge966
  %eq974 = icmp eq i64 %call821, 97, !dbg !141
  %eq.i64975 = zext i1 %eq974 to i64, !dbg !141
  %and.r976 = trunc i64 %eq.i64975 to i1, !dbg !141
  br label %and.merge973, !dbg !141

and.merge973:                                     ; preds = %and.rhs972, %and.merge966
  %and977 = phi i64 [ 0, %and.merge966 ], [ %eq.i64975, %and.rhs972 ], !dbg !141
  %and.l978 = trunc i64 %and977 to i1, !dbg !141
  br i1 %and.l978, label %and.rhs979, label %and.merge980, !dbg !141

and.rhs979:                                       ; preds = %and.merge973
  %eq981 = icmp eq i64 %call826, 102, !dbg !141
  %eq.i64982 = zext i1 %eq981 to i64, !dbg !141
  %and.r983 = trunc i64 %eq.i64982 to i1, !dbg !141
  br label %and.merge980, !dbg !141

and.merge980:                                     ; preds = %and.rhs979, %and.merge973
  %and984 = phi i64 [ 0, %and.merge973 ], [ %eq.i64982, %and.rhs979 ], !dbg !141
  %and.l985 = trunc i64 %and984 to i1, !dbg !141
  br i1 %and.l985, label %and.rhs986, label %and.merge987, !dbg !141

and.rhs986:                                       ; preds = %and.merge980
  %eq988 = icmp eq i64 %call831, 101, !dbg !141
  %eq.i64989 = zext i1 %eq988 to i64, !dbg !141
  %and.r990 = trunc i64 %eq.i64989 to i1, !dbg !141
  br label %and.merge987, !dbg !141

and.merge987:                                     ; preds = %and.rhs986, %and.merge980
  %and991 = phi i64 [ 0, %and.merge980 ], [ %eq.i64989, %and.rhs986 ], !dbg !141
  %cond992 = trunc i64 %and991 to i1, !dbg !141
  br i1 %cond992, label %then993, label %else994, !dbg !141

then993:                                          ; preds = %and.merge987
  ret i64 45, !dbg !138

else994:                                          ; preds = %and.merge987
  br label %merge995, !dbg !138

merge995:                                         ; preds = %else994
  br label %merge802, !dbg !138

then1000:                                         ; preds = %merge802
  %name1003 = load ptr, ptr %name, align 8, !dbg !142
  %v.i641004 = ptrtoint ptr %name1003 to i64, !dbg !142
  %a.ptr1005 = inttoptr i64 %v.i641004 to ptr, !dbg !142
  %call1006 = call i64 @byte_at(ptr %a.ptr1005, i64 0), !dbg !142
  %c01007 = alloca i64, align 8, !dbg !142
  store i64 %call1006, ptr %c01007, align 8, !dbg !142
    #dbg_declare(ptr %c01007, !44, !DIExpression(), !143)
  %name1008 = load ptr, ptr %name, align 8, !dbg !144
  %v.i641009 = ptrtoint ptr %name1008 to i64, !dbg !144
  %a.ptr1010 = inttoptr i64 %v.i641009 to ptr, !dbg !144
  %call1011 = call i64 @byte_at(ptr %a.ptr1010, i64 1), !dbg !144
  %c11012 = alloca i64, align 8, !dbg !144
  store i64 %call1011, ptr %c11012, align 8, !dbg !144
    #dbg_declare(ptr %c11012, !45, !DIExpression(), !145)
  %name1013 = load ptr, ptr %name, align 8, !dbg !146
  %v.i641014 = ptrtoint ptr %name1013 to i64, !dbg !146
  %a.ptr1015 = inttoptr i64 %v.i641014 to ptr, !dbg !146
  %call1016 = call i64 @byte_at(ptr %a.ptr1015, i64 2), !dbg !146
  %c21017 = alloca i64, align 8, !dbg !146
  store i64 %call1016, ptr %c21017, align 8, !dbg !146
    #dbg_declare(ptr %c21017, !46, !DIExpression(), !147)
  %name1018 = load ptr, ptr %name, align 8, !dbg !148
  %v.i641019 = ptrtoint ptr %name1018 to i64, !dbg !148
  %a.ptr1020 = inttoptr i64 %v.i641019 to ptr, !dbg !148
  %call1021 = call i64 @byte_at(ptr %a.ptr1020, i64 3), !dbg !148
  %c31022 = alloca i64, align 8, !dbg !148
  store i64 %call1021, ptr %c31022, align 8, !dbg !148
    #dbg_declare(ptr %c31022, !47, !DIExpression(), !149)
  %name1023 = load ptr, ptr %name, align 8, !dbg !150
  %v.i641024 = ptrtoint ptr %name1023 to i64, !dbg !150
  %a.ptr1025 = inttoptr i64 %v.i641024 to ptr, !dbg !150
  %call1026 = call i64 @byte_at(ptr %a.ptr1025, i64 4), !dbg !150
  %c41027 = alloca i64, align 8, !dbg !150
  store i64 %call1026, ptr %c41027, align 8, !dbg !150
    #dbg_declare(ptr %c41027, !48, !DIExpression(), !151)
  %name1028 = load ptr, ptr %name, align 8, !dbg !152
  %v.i641029 = ptrtoint ptr %name1028 to i64, !dbg !152
  %a.ptr1030 = inttoptr i64 %v.i641029 to ptr, !dbg !152
  %call1031 = call i64 @byte_at(ptr %a.ptr1030, i64 5), !dbg !152
  %c51032 = alloca i64, align 8, !dbg !152
  store i64 %call1031, ptr %c51032, align 8, !dbg !152
    #dbg_declare(ptr %c51032, !49, !DIExpression(), !153)
  %name1033 = load ptr, ptr %name, align 8, !dbg !154
  %v.i641034 = ptrtoint ptr %name1033 to i64, !dbg !154
  %a.ptr1035 = inttoptr i64 %v.i641034 to ptr, !dbg !154
  %call1036 = call i64 @byte_at(ptr %a.ptr1035, i64 6), !dbg !154
  %c6 = alloca i64, align 8, !dbg !154
  store i64 %call1036, ptr %c6, align 8, !dbg !154
    #dbg_declare(ptr %c6, !50, !DIExpression(), !155)
  %eq1037 = icmp eq i64 %call1006, 102, !dbg !154
  %eq.i641038 = zext i1 %eq1037 to i64, !dbg !154
  %and.l1039 = trunc i64 %eq.i641038 to i1, !dbg !154
  br i1 %and.l1039, label %and.rhs1040, label %and.merge1041, !dbg !154

else1001:                                         ; preds = %merge802
  br label %merge1002, !dbg !156

merge1002:                                        ; preds = %else1001, %merge1084
  %ifval1085 = phi i64 [ 0, %merge1084 ], [ 0, %else1001 ], !dbg !156
  %eq1086 = icmp eq i64 %call, 8, !dbg !156
  %eq.i641087 = zext i1 %eq1086 to i64, !dbg !156
  %cond1088 = trunc i64 %eq.i641087 to i1, !dbg !156
  br i1 %cond1088, label %then1089, label %else1090, !dbg !156

and.rhs1040:                                      ; preds = %then1000
  %eq1042 = icmp eq i64 %call1011, 111, !dbg !154
  %eq.i641043 = zext i1 %eq1042 to i64, !dbg !154
  %and.r1044 = trunc i64 %eq.i641043 to i1, !dbg !154
  br label %and.merge1041, !dbg !154

and.merge1041:                                    ; preds = %and.rhs1040, %then1000
  %and1045 = phi i64 [ 0, %then1000 ], [ %eq.i641043, %and.rhs1040 ], !dbg !154
  %and.l1046 = trunc i64 %and1045 to i1, !dbg !154
  br i1 %and.l1046, label %and.rhs1047, label %and.merge1048, !dbg !154

and.rhs1047:                                      ; preds = %and.merge1041
  %eq1049 = icmp eq i64 %call1016, 114, !dbg !154
  %eq.i641050 = zext i1 %eq1049 to i64, !dbg !154
  %and.r1051 = trunc i64 %eq.i641050 to i1, !dbg !154
  br label %and.merge1048, !dbg !154

and.merge1048:                                    ; preds = %and.rhs1047, %and.merge1041
  %and1052 = phi i64 [ 0, %and.merge1041 ], [ %eq.i641050, %and.rhs1047 ], !dbg !154
  %and.l1053 = trunc i64 %and1052 to i1, !dbg !154
  br i1 %and.l1053, label %and.rhs1054, label %and.merge1055, !dbg !154

and.rhs1054:                                      ; preds = %and.merge1048
  %eq1056 = icmp eq i64 %call1021, 101, !dbg !154
  %eq.i641057 = zext i1 %eq1056 to i64, !dbg !154
  %and.r1058 = trunc i64 %eq.i641057 to i1, !dbg !154
  br label %and.merge1055, !dbg !154

and.merge1055:                                    ; preds = %and.rhs1054, %and.merge1048
  %and1059 = phi i64 [ 0, %and.merge1048 ], [ %eq.i641057, %and.rhs1054 ], !dbg !154
  %and.l1060 = trunc i64 %and1059 to i1, !dbg !154
  br i1 %and.l1060, label %and.rhs1061, label %and.merge1062, !dbg !154

and.rhs1061:                                      ; preds = %and.merge1055
  %eq1063 = icmp eq i64 %call1026, 105, !dbg !154
  %eq.i641064 = zext i1 %eq1063 to i64, !dbg !154
  %and.r1065 = trunc i64 %eq.i641064 to i1, !dbg !154
  br label %and.merge1062, !dbg !154

and.merge1062:                                    ; preds = %and.rhs1061, %and.merge1055
  %and1066 = phi i64 [ 0, %and.merge1055 ], [ %eq.i641064, %and.rhs1061 ], !dbg !154
  %and.l1067 = trunc i64 %and1066 to i1, !dbg !154
  br i1 %and.l1067, label %and.rhs1068, label %and.merge1069, !dbg !154

and.rhs1068:                                      ; preds = %and.merge1062
  %eq1070 = icmp eq i64 %call1031, 103, !dbg !154
  %eq.i641071 = zext i1 %eq1070 to i64, !dbg !154
  %and.r1072 = trunc i64 %eq.i641071 to i1, !dbg !154
  br label %and.merge1069, !dbg !154

and.merge1069:                                    ; preds = %and.rhs1068, %and.merge1062
  %and1073 = phi i64 [ 0, %and.merge1062 ], [ %eq.i641071, %and.rhs1068 ], !dbg !154
  %and.l1074 = trunc i64 %and1073 to i1, !dbg !154
  br i1 %and.l1074, label %and.rhs1075, label %and.merge1076, !dbg !154

and.rhs1075:                                      ; preds = %and.merge1069
  %eq1077 = icmp eq i64 %call1036, 110, !dbg !154
  %eq.i641078 = zext i1 %eq1077 to i64, !dbg !154
  %and.r1079 = trunc i64 %eq.i641078 to i1, !dbg !154
  br label %and.merge1076, !dbg !154

and.merge1076:                                    ; preds = %and.rhs1075, %and.merge1069
  %and1080 = phi i64 [ 0, %and.merge1069 ], [ %eq.i641078, %and.rhs1075 ], !dbg !154
  %cond1081 = trunc i64 %and1080 to i1, !dbg !154
  br i1 %cond1081, label %then1082, label %else1083, !dbg !154

then1082:                                         ; preds = %and.merge1076
  ret i64 39, !dbg !156

else1083:                                         ; preds = %and.merge1076
  br label %merge1084, !dbg !156

merge1084:                                        ; preds = %else1083
  br label %merge1002, !dbg !156

then1089:                                         ; preds = %merge1002
  %name1092 = load ptr, ptr %name, align 8, !dbg !157
  %v.i641093 = ptrtoint ptr %name1092 to i64, !dbg !157
  %a.ptr1094 = inttoptr i64 %v.i641093 to ptr, !dbg !157
  %call1095 = call i64 @byte_at(ptr %a.ptr1094, i64 0), !dbg !157
  %c01096 = alloca i64, align 8, !dbg !157
  store i64 %call1095, ptr %c01096, align 8, !dbg !157
    #dbg_declare(ptr %c01096, !51, !DIExpression(), !158)
  %name1097 = load ptr, ptr %name, align 8, !dbg !159
  %v.i641098 = ptrtoint ptr %name1097 to i64, !dbg !159
  %a.ptr1099 = inttoptr i64 %v.i641098 to ptr, !dbg !159
  %call1100 = call i64 @byte_at(ptr %a.ptr1099, i64 1), !dbg !159
  %c11101 = alloca i64, align 8, !dbg !159
  store i64 %call1100, ptr %c11101, align 8, !dbg !159
    #dbg_declare(ptr %c11101, !52, !DIExpression(), !160)
  %name1102 = load ptr, ptr %name, align 8, !dbg !161
  %v.i641103 = ptrtoint ptr %name1102 to i64, !dbg !161
  %a.ptr1104 = inttoptr i64 %v.i641103 to ptr, !dbg !161
  %call1105 = call i64 @byte_at(ptr %a.ptr1104, i64 2), !dbg !161
  %c21106 = alloca i64, align 8, !dbg !161
  store i64 %call1105, ptr %c21106, align 8, !dbg !161
    #dbg_declare(ptr %c21106, !53, !DIExpression(), !162)
  %name1107 = load ptr, ptr %name, align 8, !dbg !163
  %v.i641108 = ptrtoint ptr %name1107 to i64, !dbg !163
  %a.ptr1109 = inttoptr i64 %v.i641108 to ptr, !dbg !163
  %call1110 = call i64 @byte_at(ptr %a.ptr1109, i64 3), !dbg !163
  %c31111 = alloca i64, align 8, !dbg !163
  store i64 %call1110, ptr %c31111, align 8, !dbg !163
    #dbg_declare(ptr %c31111, !54, !DIExpression(), !164)
  %name1112 = load ptr, ptr %name, align 8, !dbg !165
  %v.i641113 = ptrtoint ptr %name1112 to i64, !dbg !165
  %a.ptr1114 = inttoptr i64 %v.i641113 to ptr, !dbg !165
  %call1115 = call i64 @byte_at(ptr %a.ptr1114, i64 4), !dbg !165
  %c41116 = alloca i64, align 8, !dbg !165
  store i64 %call1115, ptr %c41116, align 8, !dbg !165
    #dbg_declare(ptr %c41116, !55, !DIExpression(), !166)
  %name1117 = load ptr, ptr %name, align 8, !dbg !167
  %v.i641118 = ptrtoint ptr %name1117 to i64, !dbg !167
  %a.ptr1119 = inttoptr i64 %v.i641118 to ptr, !dbg !167
  %call1120 = call i64 @byte_at(ptr %a.ptr1119, i64 5), !dbg !167
  %c51121 = alloca i64, align 8, !dbg !167
  store i64 %call1120, ptr %c51121, align 8, !dbg !167
    #dbg_declare(ptr %c51121, !56, !DIExpression(), !168)
  %name1122 = load ptr, ptr %name, align 8, !dbg !169
  %v.i641123 = ptrtoint ptr %name1122 to i64, !dbg !169
  %a.ptr1124 = inttoptr i64 %v.i641123 to ptr, !dbg !169
  %call1125 = call i64 @byte_at(ptr %a.ptr1124, i64 6), !dbg !169
  %c61126 = alloca i64, align 8, !dbg !169
  store i64 %call1125, ptr %c61126, align 8, !dbg !169
    #dbg_declare(ptr %c61126, !57, !DIExpression(), !170)
  %name1127 = load ptr, ptr %name, align 8, !dbg !171
  %v.i641128 = ptrtoint ptr %name1127 to i64, !dbg !171
  %a.ptr1129 = inttoptr i64 %v.i641128 to ptr, !dbg !171
  %call1130 = call i64 @byte_at(ptr %a.ptr1129, i64 7), !dbg !171
  %c7 = alloca i64, align 8, !dbg !171
  store i64 %call1130, ptr %c7, align 8, !dbg !171
    #dbg_declare(ptr %c7, !58, !DIExpression(), !172)
  %eq1131 = icmp eq i64 %call1095, 99, !dbg !171
  %eq.i641132 = zext i1 %eq1131 to i64, !dbg !171
  %and.l1133 = trunc i64 %eq.i641132 to i1, !dbg !171
  br i1 %and.l1133, label %and.rhs1134, label %and.merge1135, !dbg !171

else1090:                                         ; preds = %merge1002
  br label %merge1091, !dbg !173

merge1091:                                        ; preds = %else1090, %merge1350
  %ifval1351 = phi i64 [ 0, %merge1350 ], [ 0, %else1090 ], !dbg !173
  %eq1352 = icmp eq i64 %call, 9, !dbg !173
  %eq.i641353 = zext i1 %eq1352 to i64, !dbg !173
  %cond1354 = trunc i64 %eq.i641353 to i1, !dbg !173
  br i1 %cond1354, label %then1355, label %else1356, !dbg !173

and.rhs1134:                                      ; preds = %then1089
  %eq1136 = icmp eq i64 %call1100, 111, !dbg !171
  %eq.i641137 = zext i1 %eq1136 to i64, !dbg !171
  %and.r1138 = trunc i64 %eq.i641137 to i1, !dbg !171
  br label %and.merge1135, !dbg !171

and.merge1135:                                    ; preds = %and.rhs1134, %then1089
  %and1139 = phi i64 [ 0, %then1089 ], [ %eq.i641137, %and.rhs1134 ], !dbg !171
  %and.l1140 = trunc i64 %and1139 to i1, !dbg !171
  br i1 %and.l1140, label %and.rhs1141, label %and.merge1142, !dbg !171

and.rhs1141:                                      ; preds = %and.merge1135
  %eq1143 = icmp eq i64 %call1105, 110, !dbg !171
  %eq.i641144 = zext i1 %eq1143 to i64, !dbg !171
  %and.r1145 = trunc i64 %eq.i641144 to i1, !dbg !171
  br label %and.merge1142, !dbg !171

and.merge1142:                                    ; preds = %and.rhs1141, %and.merge1135
  %and1146 = phi i64 [ 0, %and.merge1135 ], [ %eq.i641144, %and.rhs1141 ], !dbg !171
  %and.l1147 = trunc i64 %and1146 to i1, !dbg !171
  br i1 %and.l1147, label %and.rhs1148, label %and.merge1149, !dbg !171

and.rhs1148:                                      ; preds = %and.merge1142
  %eq1150 = icmp eq i64 %call1110, 116, !dbg !171
  %eq.i641151 = zext i1 %eq1150 to i64, !dbg !171
  %and.r1152 = trunc i64 %eq.i641151 to i1, !dbg !171
  br label %and.merge1149, !dbg !171

and.merge1149:                                    ; preds = %and.rhs1148, %and.merge1142
  %and1153 = phi i64 [ 0, %and.merge1142 ], [ %eq.i641151, %and.rhs1148 ], !dbg !171
  %and.l1154 = trunc i64 %and1153 to i1, !dbg !171
  br i1 %and.l1154, label %and.rhs1155, label %and.merge1156, !dbg !171

and.rhs1155:                                      ; preds = %and.merge1149
  %eq1157 = icmp eq i64 %call1115, 105, !dbg !171
  %eq.i641158 = zext i1 %eq1157 to i64, !dbg !171
  %and.r1159 = trunc i64 %eq.i641158 to i1, !dbg !171
  br label %and.merge1156, !dbg !171

and.merge1156:                                    ; preds = %and.rhs1155, %and.merge1149
  %and1160 = phi i64 [ 0, %and.merge1149 ], [ %eq.i641158, %and.rhs1155 ], !dbg !171
  %and.l1161 = trunc i64 %and1160 to i1, !dbg !171
  br i1 %and.l1161, label %and.rhs1162, label %and.merge1163, !dbg !171

and.rhs1162:                                      ; preds = %and.merge1156
  %eq1164 = icmp eq i64 %call1120, 110, !dbg !171
  %eq.i641165 = zext i1 %eq1164 to i64, !dbg !171
  %and.r1166 = trunc i64 %eq.i641165 to i1, !dbg !171
  br label %and.merge1163, !dbg !171

and.merge1163:                                    ; preds = %and.rhs1162, %and.merge1156
  %and1167 = phi i64 [ 0, %and.merge1156 ], [ %eq.i641165, %and.rhs1162 ], !dbg !171
  %and.l1168 = trunc i64 %and1167 to i1, !dbg !171
  br i1 %and.l1168, label %and.rhs1169, label %and.merge1170, !dbg !171

and.rhs1169:                                      ; preds = %and.merge1163
  %eq1171 = icmp eq i64 %call1125, 117, !dbg !171
  %eq.i641172 = zext i1 %eq1171 to i64, !dbg !171
  %and.r1173 = trunc i64 %eq.i641172 to i1, !dbg !171
  br label %and.merge1170, !dbg !171

and.merge1170:                                    ; preds = %and.rhs1169, %and.merge1163
  %and1174 = phi i64 [ 0, %and.merge1163 ], [ %eq.i641172, %and.rhs1169 ], !dbg !171
  %and.l1175 = trunc i64 %and1174 to i1, !dbg !171
  br i1 %and.l1175, label %and.rhs1176, label %and.merge1177, !dbg !171

and.rhs1176:                                      ; preds = %and.merge1170
  %eq1178 = icmp eq i64 %call1130, 101, !dbg !171
  %eq.i641179 = zext i1 %eq1178 to i64, !dbg !171
  %and.r1180 = trunc i64 %eq.i641179 to i1, !dbg !171
  br label %and.merge1177, !dbg !171

and.merge1177:                                    ; preds = %and.rhs1176, %and.merge1170
  %and1181 = phi i64 [ 0, %and.merge1170 ], [ %eq.i641179, %and.rhs1176 ], !dbg !171
  %cond1182 = trunc i64 %and1181 to i1, !dbg !171
  br i1 %cond1182, label %then1183, label %else1184, !dbg !171

then1183:                                         ; preds = %and.merge1177
  ret i64 27, !dbg !174

else1184:                                         ; preds = %and.merge1177
  br label %merge1185, !dbg !174

merge1185:                                        ; preds = %else1184
  %eq1186 = icmp eq i64 %call1095, 101, !dbg !174
  %eq.i641187 = zext i1 %eq1186 to i64, !dbg !174
  %and.l1188 = trunc i64 %eq.i641187 to i1, !dbg !174
  br i1 %and.l1188, label %and.rhs1189, label %and.merge1190, !dbg !174

and.rhs1189:                                      ; preds = %merge1185
  %eq1191 = icmp eq i64 %call1100, 114, !dbg !174
  %eq.i641192 = zext i1 %eq1191 to i64, !dbg !174
  %and.r1193 = trunc i64 %eq.i641192 to i1, !dbg !174
  br label %and.merge1190, !dbg !174

and.merge1190:                                    ; preds = %and.rhs1189, %merge1185
  %and1194 = phi i64 [ 0, %merge1185 ], [ %eq.i641192, %and.rhs1189 ], !dbg !174
  %and.l1195 = trunc i64 %and1194 to i1, !dbg !174
  br i1 %and.l1195, label %and.rhs1196, label %and.merge1197, !dbg !174

and.rhs1196:                                      ; preds = %and.merge1190
  %eq1198 = icmp eq i64 %call1105, 114, !dbg !174
  %eq.i641199 = zext i1 %eq1198 to i64, !dbg !174
  %and.r1200 = trunc i64 %eq.i641199 to i1, !dbg !174
  br label %and.merge1197, !dbg !174

and.merge1197:                                    ; preds = %and.rhs1196, %and.merge1190
  %and1201 = phi i64 [ 0, %and.merge1190 ], [ %eq.i641199, %and.rhs1196 ], !dbg !174
  %and.l1202 = trunc i64 %and1201 to i1, !dbg !174
  br i1 %and.l1202, label %and.rhs1203, label %and.merge1204, !dbg !174

and.rhs1203:                                      ; preds = %and.merge1197
  %eq1205 = icmp eq i64 %call1110, 100, !dbg !174
  %eq.i641206 = zext i1 %eq1205 to i64, !dbg !174
  %and.r1207 = trunc i64 %eq.i641206 to i1, !dbg !174
  br label %and.merge1204, !dbg !174

and.merge1204:                                    ; preds = %and.rhs1203, %and.merge1197
  %and1208 = phi i64 [ 0, %and.merge1197 ], [ %eq.i641206, %and.rhs1203 ], !dbg !174
  %and.l1209 = trunc i64 %and1208 to i1, !dbg !174
  br i1 %and.l1209, label %and.rhs1210, label %and.merge1211, !dbg !174

and.rhs1210:                                      ; preds = %and.merge1204
  %eq1212 = icmp eq i64 %call1115, 101, !dbg !174
  %eq.i641213 = zext i1 %eq1212 to i64, !dbg !174
  %and.r1214 = trunc i64 %eq.i641213 to i1, !dbg !174
  br label %and.merge1211, !dbg !174

and.merge1211:                                    ; preds = %and.rhs1210, %and.merge1204
  %and1215 = phi i64 [ 0, %and.merge1204 ], [ %eq.i641213, %and.rhs1210 ], !dbg !174
  %and.l1216 = trunc i64 %and1215 to i1, !dbg !174
  br i1 %and.l1216, label %and.rhs1217, label %and.merge1218, !dbg !174

and.rhs1217:                                      ; preds = %and.merge1211
  %eq1219 = icmp eq i64 %call1120, 102, !dbg !174
  %eq.i641220 = zext i1 %eq1219 to i64, !dbg !174
  %and.r1221 = trunc i64 %eq.i641220 to i1, !dbg !174
  br label %and.merge1218, !dbg !174

and.merge1218:                                    ; preds = %and.rhs1217, %and.merge1211
  %and1222 = phi i64 [ 0, %and.merge1211 ], [ %eq.i641220, %and.rhs1217 ], !dbg !174
  %and.l1223 = trunc i64 %and1222 to i1, !dbg !174
  br i1 %and.l1223, label %and.rhs1224, label %and.merge1225, !dbg !174

and.rhs1224:                                      ; preds = %and.merge1218
  %eq1226 = icmp eq i64 %call1125, 101, !dbg !174
  %eq.i641227 = zext i1 %eq1226 to i64, !dbg !174
  %and.r1228 = trunc i64 %eq.i641227 to i1, !dbg !174
  br label %and.merge1225, !dbg !174

and.merge1225:                                    ; preds = %and.rhs1224, %and.merge1218
  %and1229 = phi i64 [ 0, %and.merge1218 ], [ %eq.i641227, %and.rhs1224 ], !dbg !174
  %and.l1230 = trunc i64 %and1229 to i1, !dbg !174
  br i1 %and.l1230, label %and.rhs1231, label %and.merge1232, !dbg !174

and.rhs1231:                                      ; preds = %and.merge1225
  %eq1233 = icmp eq i64 %call1130, 114, !dbg !174
  %eq.i641234 = zext i1 %eq1233 to i64, !dbg !174
  %and.r1235 = trunc i64 %eq.i641234 to i1, !dbg !174
  br label %and.merge1232, !dbg !174

and.merge1232:                                    ; preds = %and.rhs1231, %and.merge1225
  %and1236 = phi i64 [ 0, %and.merge1225 ], [ %eq.i641234, %and.rhs1231 ], !dbg !174
  %cond1237 = trunc i64 %and1236 to i1, !dbg !174
  br i1 %cond1237, label %then1238, label %else1239, !dbg !174

then1238:                                         ; preds = %and.merge1232
  ret i64 38, !dbg !175

else1239:                                         ; preds = %and.merge1232
  br label %merge1240, !dbg !175

merge1240:                                        ; preds = %else1239
  %eq1241 = icmp eq i64 %call1095, 98, !dbg !175
  %eq.i641242 = zext i1 %eq1241 to i64, !dbg !175
  %and.l1243 = trunc i64 %eq.i641242 to i1, !dbg !175
  br i1 %and.l1243, label %and.rhs1244, label %and.merge1245, !dbg !175

and.rhs1244:                                      ; preds = %merge1240
  %eq1246 = icmp eq i64 %call1100, 105, !dbg !175
  %eq.i641247 = zext i1 %eq1246 to i64, !dbg !175
  %and.r1248 = trunc i64 %eq.i641247 to i1, !dbg !175
  br label %and.merge1245, !dbg !175

and.merge1245:                                    ; preds = %and.rhs1244, %merge1240
  %and1249 = phi i64 [ 0, %merge1240 ], [ %eq.i641247, %and.rhs1244 ], !dbg !175
  %and.l1250 = trunc i64 %and1249 to i1, !dbg !175
  br i1 %and.l1250, label %and.rhs1251, label %and.merge1252, !dbg !175

and.rhs1251:                                      ; preds = %and.merge1245
  %eq1253 = icmp eq i64 %call1105, 116, !dbg !175
  %eq.i641254 = zext i1 %eq1253 to i64, !dbg !175
  %and.r1255 = trunc i64 %eq.i641254 to i1, !dbg !175
  br label %and.merge1252, !dbg !175

and.merge1252:                                    ; preds = %and.rhs1251, %and.merge1245
  %and1256 = phi i64 [ 0, %and.merge1245 ], [ %eq.i641254, %and.rhs1251 ], !dbg !175
  %and.l1257 = trunc i64 %and1256 to i1, !dbg !175
  br i1 %and.l1257, label %and.rhs1258, label %and.merge1259, !dbg !175

and.rhs1258:                                      ; preds = %and.merge1252
  %eq1260 = icmp eq i64 %call1110, 102, !dbg !175
  %eq.i641261 = zext i1 %eq1260 to i64, !dbg !175
  %and.r1262 = trunc i64 %eq.i641261 to i1, !dbg !175
  br label %and.merge1259, !dbg !175

and.merge1259:                                    ; preds = %and.rhs1258, %and.merge1252
  %and1263 = phi i64 [ 0, %and.merge1252 ], [ %eq.i641261, %and.rhs1258 ], !dbg !175
  %and.l1264 = trunc i64 %and1263 to i1, !dbg !175
  br i1 %and.l1264, label %and.rhs1265, label %and.merge1266, !dbg !175

and.rhs1265:                                      ; preds = %and.merge1259
  %eq1267 = icmp eq i64 %call1115, 105, !dbg !175
  %eq.i641268 = zext i1 %eq1267 to i64, !dbg !175
  %and.r1269 = trunc i64 %eq.i641268 to i1, !dbg !175
  br label %and.merge1266, !dbg !175

and.merge1266:                                    ; preds = %and.rhs1265, %and.merge1259
  %and1270 = phi i64 [ 0, %and.merge1259 ], [ %eq.i641268, %and.rhs1265 ], !dbg !175
  %and.l1271 = trunc i64 %and1270 to i1, !dbg !175
  br i1 %and.l1271, label %and.rhs1272, label %and.merge1273, !dbg !175

and.rhs1272:                                      ; preds = %and.merge1266
  %eq1274 = icmp eq i64 %call1120, 101, !dbg !175
  %eq.i641275 = zext i1 %eq1274 to i64, !dbg !175
  %and.r1276 = trunc i64 %eq.i641275 to i1, !dbg !175
  br label %and.merge1273, !dbg !175

and.merge1273:                                    ; preds = %and.rhs1272, %and.merge1266
  %and1277 = phi i64 [ 0, %and.merge1266 ], [ %eq.i641275, %and.rhs1272 ], !dbg !175
  %and.l1278 = trunc i64 %and1277 to i1, !dbg !175
  br i1 %and.l1278, label %and.rhs1279, label %and.merge1280, !dbg !175

and.rhs1279:                                      ; preds = %and.merge1273
  %eq1281 = icmp eq i64 %call1125, 108, !dbg !175
  %eq.i641282 = zext i1 %eq1281 to i64, !dbg !175
  %and.r1283 = trunc i64 %eq.i641282 to i1, !dbg !175
  br label %and.merge1280, !dbg !175

and.merge1280:                                    ; preds = %and.rhs1279, %and.merge1273
  %and1284 = phi i64 [ 0, %and.merge1273 ], [ %eq.i641282, %and.rhs1279 ], !dbg !175
  %and.l1285 = trunc i64 %and1284 to i1, !dbg !175
  br i1 %and.l1285, label %and.rhs1286, label %and.merge1287, !dbg !175

and.rhs1286:                                      ; preds = %and.merge1280
  %eq1288 = icmp eq i64 %call1130, 100, !dbg !175
  %eq.i641289 = zext i1 %eq1288 to i64, !dbg !175
  %and.r1290 = trunc i64 %eq.i641289 to i1, !dbg !175
  br label %and.merge1287, !dbg !175

and.merge1287:                                    ; preds = %and.rhs1286, %and.merge1280
  %and1291 = phi i64 [ 0, %and.merge1280 ], [ %eq.i641289, %and.rhs1286 ], !dbg !175
  %cond1292 = trunc i64 %and1291 to i1, !dbg !175
  br i1 %cond1292, label %then1293, label %else1294, !dbg !175

then1293:                                         ; preds = %and.merge1287
  ret i64 15, !dbg !176

else1294:                                         ; preds = %and.merge1287
  br label %merge1295, !dbg !176

merge1295:                                        ; preds = %else1294
  %eq1296 = icmp eq i64 %call1095, 114, !dbg !176
  %eq.i641297 = zext i1 %eq1296 to i64, !dbg !176
  %and.l1298 = trunc i64 %eq.i641297 to i1, !dbg !176
  br i1 %and.l1298, label %and.rhs1299, label %and.merge1300, !dbg !176

and.rhs1299:                                      ; preds = %merge1295
  %eq1301 = icmp eq i64 %call1100, 101, !dbg !176
  %eq.i641302 = zext i1 %eq1301 to i64, !dbg !176
  %and.r1303 = trunc i64 %eq.i641302 to i1, !dbg !176
  br label %and.merge1300, !dbg !176

and.merge1300:                                    ; preds = %and.rhs1299, %merge1295
  %and1304 = phi i64 [ 0, %merge1295 ], [ %eq.i641302, %and.rhs1299 ], !dbg !176
  %and.l1305 = trunc i64 %and1304 to i1, !dbg !176
  br i1 %and.l1305, label %and.rhs1306, label %and.merge1307, !dbg !176

and.rhs1306:                                      ; preds = %and.merge1300
  %eq1308 = icmp eq i64 %call1105, 103, !dbg !176
  %eq.i641309 = zext i1 %eq1308 to i64, !dbg !176
  %and.r1310 = trunc i64 %eq.i641309 to i1, !dbg !176
  br label %and.merge1307, !dbg !176

and.merge1307:                                    ; preds = %and.rhs1306, %and.merge1300
  %and1311 = phi i64 [ 0, %and.merge1300 ], [ %eq.i641309, %and.rhs1306 ], !dbg !176
  %and.l1312 = trunc i64 %and1311 to i1, !dbg !176
  br i1 %and.l1312, label %and.rhs1313, label %and.merge1314, !dbg !176

and.rhs1313:                                      ; preds = %and.merge1307
  %eq1315 = icmp eq i64 %call1110, 105, !dbg !176
  %eq.i641316 = zext i1 %eq1315 to i64, !dbg !176
  %and.r1317 = trunc i64 %eq.i641316 to i1, !dbg !176
  br label %and.merge1314, !dbg !176

and.merge1314:                                    ; preds = %and.rhs1313, %and.merge1307
  %and1318 = phi i64 [ 0, %and.merge1307 ], [ %eq.i641316, %and.rhs1313 ], !dbg !176
  %and.l1319 = trunc i64 %and1318 to i1, !dbg !176
  br i1 %and.l1319, label %and.rhs1320, label %and.merge1321, !dbg !176

and.rhs1320:                                      ; preds = %and.merge1314
  %eq1322 = icmp eq i64 %call1115, 115, !dbg !176
  %eq.i641323 = zext i1 %eq1322 to i64, !dbg !176
  %and.r1324 = trunc i64 %eq.i641323 to i1, !dbg !176
  br label %and.merge1321, !dbg !176

and.merge1321:                                    ; preds = %and.rhs1320, %and.merge1314
  %and1325 = phi i64 [ 0, %and.merge1314 ], [ %eq.i641323, %and.rhs1320 ], !dbg !176
  %and.l1326 = trunc i64 %and1325 to i1, !dbg !176
  br i1 %and.l1326, label %and.rhs1327, label %and.merge1328, !dbg !176

and.rhs1327:                                      ; preds = %and.merge1321
  %eq1329 = icmp eq i64 %call1120, 116, !dbg !176
  %eq.i641330 = zext i1 %eq1329 to i64, !dbg !176
  %and.r1331 = trunc i64 %eq.i641330 to i1, !dbg !176
  br label %and.merge1328, !dbg !176

and.merge1328:                                    ; preds = %and.rhs1327, %and.merge1321
  %and1332 = phi i64 [ 0, %and.merge1321 ], [ %eq.i641330, %and.rhs1327 ], !dbg !176
  %and.l1333 = trunc i64 %and1332 to i1, !dbg !176
  br i1 %and.l1333, label %and.rhs1334, label %and.merge1335, !dbg !176

and.rhs1334:                                      ; preds = %and.merge1328
  %eq1336 = icmp eq i64 %call1125, 101, !dbg !176
  %eq.i641337 = zext i1 %eq1336 to i64, !dbg !176
  %and.r1338 = trunc i64 %eq.i641337 to i1, !dbg !176
  br label %and.merge1335, !dbg !176

and.merge1335:                                    ; preds = %and.rhs1334, %and.merge1328
  %and1339 = phi i64 [ 0, %and.merge1328 ], [ %eq.i641337, %and.rhs1334 ], !dbg !176
  %and.l1340 = trunc i64 %and1339 to i1, !dbg !176
  br i1 %and.l1340, label %and.rhs1341, label %and.merge1342, !dbg !176

and.rhs1341:                                      ; preds = %and.merge1335
  %eq1343 = icmp eq i64 %call1130, 114, !dbg !176
  %eq.i641344 = zext i1 %eq1343 to i64, !dbg !176
  %and.r1345 = trunc i64 %eq.i641344 to i1, !dbg !176
  br label %and.merge1342, !dbg !176

and.merge1342:                                    ; preds = %and.rhs1341, %and.merge1335
  %and1346 = phi i64 [ 0, %and.merge1335 ], [ %eq.i641344, %and.rhs1341 ], !dbg !176
  %cond1347 = trunc i64 %and1346 to i1, !dbg !176
  br i1 %cond1347, label %then1348, label %else1349, !dbg !176

then1348:                                         ; preds = %and.merge1342
  ret i64 16, !dbg !173

else1349:                                         ; preds = %and.merge1342
  br label %merge1350, !dbg !173

merge1350:                                        ; preds = %else1349
  br label %merge1091, !dbg !173

then1355:                                         ; preds = %merge1091
  %name1358 = load ptr, ptr %name, align 8, !dbg !177
  %v.i641359 = ptrtoint ptr %name1358 to i64, !dbg !177
  %a.ptr1360 = inttoptr i64 %v.i641359 to ptr, !dbg !177
  %call1361 = call i64 @byte_at(ptr %a.ptr1360, i64 0), !dbg !177
  %c01362 = alloca i64, align 8, !dbg !177
  store i64 %call1361, ptr %c01362, align 8, !dbg !177
    #dbg_declare(ptr %c01362, !59, !DIExpression(), !178)
  %eq1363 = icmp eq i64 %call1361, 117, !dbg !177
  %eq.i641364 = zext i1 %eq1363 to i64, !dbg !177
  %cond1365 = trunc i64 %eq.i641364 to i1, !dbg !177
  br i1 %cond1365, label %then1366, label %else1367, !dbg !177

else1356:                                         ; preds = %merge1091
  br label %merge1357, !dbg !179

merge1357:                                        ; preds = %else1356, %merge1368
  %ifval1464 = phi i64 [ %ifval1463, %merge1368 ], [ 0, %else1356 ], !dbg !179
  ret i64 3, !dbg !180

then1366:                                         ; preds = %then1355
  %name1369 = load ptr, ptr %name, align 8, !dbg !181
  %v.i641370 = ptrtoint ptr %name1369 to i64, !dbg !181
  %a.ptr1371 = inttoptr i64 %v.i641370 to ptr, !dbg !181
  %call1372 = call i64 @byte_at(ptr %a.ptr1371, i64 1), !dbg !181
  %c11373 = alloca i64, align 8, !dbg !181
  store i64 %call1372, ptr %c11373, align 8, !dbg !181
    #dbg_declare(ptr %c11373, !60, !DIExpression(), !182)
  %name1374 = load ptr, ptr %name, align 8, !dbg !183
  %v.i641375 = ptrtoint ptr %name1374 to i64, !dbg !183
  %a.ptr1376 = inttoptr i64 %v.i641375 to ptr, !dbg !183
  %call1377 = call i64 @byte_at(ptr %a.ptr1376, i64 2), !dbg !183
  %c21378 = alloca i64, align 8, !dbg !183
  store i64 %call1377, ptr %c21378, align 8, !dbg !183
    #dbg_declare(ptr %c21378, !61, !DIExpression(), !184)
  %name1379 = load ptr, ptr %name, align 8, !dbg !185
  %v.i641380 = ptrtoint ptr %name1379 to i64, !dbg !185
  %a.ptr1381 = inttoptr i64 %v.i641380 to ptr, !dbg !185
  %call1382 = call i64 @byte_at(ptr %a.ptr1381, i64 3), !dbg !185
  %c31383 = alloca i64, align 8, !dbg !185
  store i64 %call1382, ptr %c31383, align 8, !dbg !185
    #dbg_declare(ptr %c31383, !62, !DIExpression(), !186)
  %name1384 = load ptr, ptr %name, align 8, !dbg !187
  %v.i641385 = ptrtoint ptr %name1384 to i64, !dbg !187
  %a.ptr1386 = inttoptr i64 %v.i641385 to ptr, !dbg !187
  %call1387 = call i64 @byte_at(ptr %a.ptr1386, i64 4), !dbg !187
  %c41388 = alloca i64, align 8, !dbg !187
  store i64 %call1387, ptr %c41388, align 8, !dbg !187
    #dbg_declare(ptr %c41388, !63, !DIExpression(), !188)
  %name1389 = load ptr, ptr %name, align 8, !dbg !189
  %v.i641390 = ptrtoint ptr %name1389 to i64, !dbg !189
  %a.ptr1391 = inttoptr i64 %v.i641390 to ptr, !dbg !189
  %call1392 = call i64 @byte_at(ptr %a.ptr1391, i64 5), !dbg !189
  %c51393 = alloca i64, align 8, !dbg !189
  store i64 %call1392, ptr %c51393, align 8, !dbg !189
    #dbg_declare(ptr %c51393, !64, !DIExpression(), !190)
  %name1394 = load ptr, ptr %name, align 8, !dbg !191
  %v.i641395 = ptrtoint ptr %name1394 to i64, !dbg !191
  %a.ptr1396 = inttoptr i64 %v.i641395 to ptr, !dbg !191
  %call1397 = call i64 @byte_at(ptr %a.ptr1396, i64 6), !dbg !191
  %c61398 = alloca i64, align 8, !dbg !191
  store i64 %call1397, ptr %c61398, align 8, !dbg !191
    #dbg_declare(ptr %c61398, !65, !DIExpression(), !192)
  %name1399 = load ptr, ptr %name, align 8, !dbg !193
  %v.i641400 = ptrtoint ptr %name1399 to i64, !dbg !193
  %a.ptr1401 = inttoptr i64 %v.i641400 to ptr, !dbg !193
  %call1402 = call i64 @byte_at(ptr %a.ptr1401, i64 7), !dbg !193
  %c71403 = alloca i64, align 8, !dbg !193
  store i64 %call1402, ptr %c71403, align 8, !dbg !193
    #dbg_declare(ptr %c71403, !66, !DIExpression(), !194)
  %name1404 = load ptr, ptr %name, align 8, !dbg !195
  %v.i641405 = ptrtoint ptr %name1404 to i64, !dbg !195
  %a.ptr1406 = inttoptr i64 %v.i641405 to ptr, !dbg !195
  %call1407 = call i64 @byte_at(ptr %a.ptr1406, i64 8), !dbg !195
  %c8 = alloca i64, align 8, !dbg !195
  store i64 %call1407, ptr %c8, align 8, !dbg !195
    #dbg_declare(ptr %c8, !67, !DIExpression(), !196)
  %eq1408 = icmp eq i64 %call1372, 110, !dbg !195
  %eq.i641409 = zext i1 %eq1408 to i64, !dbg !195
  %and.l1410 = trunc i64 %eq.i641409 to i1, !dbg !195
  br i1 %and.l1410, label %and.rhs1411, label %and.merge1412, !dbg !195

else1367:                                         ; preds = %then1355
  br label %merge1368, !dbg !179

merge1368:                                        ; preds = %else1367, %merge1462
  %ifval1463 = phi i64 [ 0, %merge1462 ], [ 0, %else1367 ], !dbg !179
  br label %merge1357, !dbg !179

and.rhs1411:                                      ; preds = %then1366
  %eq1413 = icmp eq i64 %call1377, 100, !dbg !195
  %eq.i641414 = zext i1 %eq1413 to i64, !dbg !195
  %and.r1415 = trunc i64 %eq.i641414 to i1, !dbg !195
  br label %and.merge1412, !dbg !195

and.merge1412:                                    ; preds = %and.rhs1411, %then1366
  %and1416 = phi i64 [ 0, %then1366 ], [ %eq.i641414, %and.rhs1411 ], !dbg !195
  %and.l1417 = trunc i64 %and1416 to i1, !dbg !195
  br i1 %and.l1417, label %and.rhs1418, label %and.merge1419, !dbg !195

and.rhs1418:                                      ; preds = %and.merge1412
  %eq1420 = icmp eq i64 %call1382, 101, !dbg !195
  %eq.i641421 = zext i1 %eq1420 to i64, !dbg !195
  %and.r1422 = trunc i64 %eq.i641421 to i1, !dbg !195
  br label %and.merge1419, !dbg !195

and.merge1419:                                    ; preds = %and.rhs1418, %and.merge1412
  %and1423 = phi i64 [ 0, %and.merge1412 ], [ %eq.i641421, %and.rhs1418 ], !dbg !195
  %and.l1424 = trunc i64 %and1423 to i1, !dbg !195
  br i1 %and.l1424, label %and.rhs1425, label %and.merge1426, !dbg !195

and.rhs1425:                                      ; preds = %and.merge1419
  %eq1427 = icmp eq i64 %call1387, 102, !dbg !195
  %eq.i641428 = zext i1 %eq1427 to i64, !dbg !195
  %and.r1429 = trunc i64 %eq.i641428 to i1, !dbg !195
  br label %and.merge1426, !dbg !195

and.merge1426:                                    ; preds = %and.rhs1425, %and.merge1419
  %and1430 = phi i64 [ 0, %and.merge1419 ], [ %eq.i641428, %and.rhs1425 ], !dbg !195
  %and.l1431 = trunc i64 %and1430 to i1, !dbg !195
  br i1 %and.l1431, label %and.rhs1432, label %and.merge1433, !dbg !195

and.rhs1432:                                      ; preds = %and.merge1426
  %eq1434 = icmp eq i64 %call1392, 105, !dbg !195
  %eq.i641435 = zext i1 %eq1434 to i64, !dbg !195
  %and.r1436 = trunc i64 %eq.i641435 to i1, !dbg !195
  br label %and.merge1433, !dbg !195

and.merge1433:                                    ; preds = %and.rhs1432, %and.merge1426
  %and1437 = phi i64 [ 0, %and.merge1426 ], [ %eq.i641435, %and.rhs1432 ], !dbg !195
  %and.l1438 = trunc i64 %and1437 to i1, !dbg !195
  br i1 %and.l1438, label %and.rhs1439, label %and.merge1440, !dbg !195

and.rhs1439:                                      ; preds = %and.merge1433
  %eq1441 = icmp eq i64 %call1397, 110, !dbg !195
  %eq.i641442 = zext i1 %eq1441 to i64, !dbg !195
  %and.r1443 = trunc i64 %eq.i641442 to i1, !dbg !195
  br label %and.merge1440, !dbg !195

and.merge1440:                                    ; preds = %and.rhs1439, %and.merge1433
  %and1444 = phi i64 [ 0, %and.merge1433 ], [ %eq.i641442, %and.rhs1439 ], !dbg !195
  %and.l1445 = trunc i64 %and1444 to i1, !dbg !195
  br i1 %and.l1445, label %and.rhs1446, label %and.merge1447, !dbg !195

and.rhs1446:                                      ; preds = %and.merge1440
  %eq1448 = icmp eq i64 %call1402, 101, !dbg !195
  %eq.i641449 = zext i1 %eq1448 to i64, !dbg !195
  %and.r1450 = trunc i64 %eq.i641449 to i1, !dbg !195
  br label %and.merge1447, !dbg !195

and.merge1447:                                    ; preds = %and.rhs1446, %and.merge1440
  %and1451 = phi i64 [ 0, %and.merge1440 ], [ %eq.i641449, %and.rhs1446 ], !dbg !195
  %and.l1452 = trunc i64 %and1451 to i1, !dbg !195
  br i1 %and.l1452, label %and.rhs1453, label %and.merge1454, !dbg !195

and.rhs1453:                                      ; preds = %and.merge1447
  %eq1455 = icmp eq i64 %call1407, 100, !dbg !195
  %eq.i641456 = zext i1 %eq1455 to i64, !dbg !195
  %and.r1457 = trunc i64 %eq.i641456 to i1, !dbg !195
  br label %and.merge1454, !dbg !195

and.merge1454:                                    ; preds = %and.rhs1453, %and.merge1447
  %and1458 = phi i64 [ 0, %and.merge1447 ], [ %eq.i641456, %and.rhs1453 ], !dbg !195
  %cond1459 = trunc i64 %and1458 to i1, !dbg !195
  br i1 %cond1459, label %then1460, label %else1461, !dbg !195

then1460:                                         ; preds = %and.merge1454
  ret i64 35, !dbg !179

else1461:                                         ; preds = %and.merge1454
  br label %merge1462, !dbg !179

merge1462:                                        ; preds = %else1461
  br label %merge1368, !dbg !179
}

define ptr @token_name(i64 %0) !dbg !197 {
entry:
  %kind = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %kind, align 8, !dbg !180
  %kind1 = load i64, ptr %kind, align 8, !dbg !180
  %match.res = alloca i64, align 8, !dbg !180
  store i64 0, ptr %match.res, align 8, !dbg !180
  %tag = and i64 %kind1, 255, !dbg !180
  %match.cmp = icmp eq i64 %tag, 0, !dbg !180
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !180

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !198
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), !dbg !199

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !200

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !200
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !200

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !201

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !201
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !201

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !202

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !202
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !202

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !203

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !203
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !203

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !204

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !204
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !204

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !205

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !205
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !205

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !206

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !206
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !206

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !207

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !207
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !207

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !208

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !208
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !208

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !209

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !209
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !209

match.arm29:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !210

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !210
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !210

match.arm32:                                      ; preds = %match.next31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !211

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !211
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !211

match.arm35:                                      ; preds = %match.next34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !212

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !212
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !212

match.arm38:                                      ; preds = %match.next37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !213

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !213
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !213

match.arm41:                                      ; preds = %match.next40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !214

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !214
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !214

match.arm44:                                      ; preds = %match.next43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !215

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !215
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !215

match.arm47:                                      ; preds = %match.next46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !216

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !216
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !216

match.arm50:                                      ; preds = %match.next49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !217

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !217
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !217

match.arm53:                                      ; preds = %match.next52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !218

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !218
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !218

match.arm56:                                      ; preds = %match.next55
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !219

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !219
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !219

match.arm59:                                      ; preds = %match.next58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !220

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !220
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !220

match.arm62:                                      ; preds = %match.next61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !221

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !221
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !221

match.arm65:                                      ; preds = %match.next64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !222

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !222
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !222

match.arm68:                                      ; preds = %match.next67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !223

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !223
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !223

match.arm71:                                      ; preds = %match.next70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !224

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !224
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !224

match.arm74:                                      ; preds = %match.next73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !225

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !225
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !225

match.arm77:                                      ; preds = %match.next76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !226

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !226
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !226

match.arm80:                                      ; preds = %match.next79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !227

match.next82:                                     ; preds = %match.next79
  %match.cmp84 = icmp eq i64 %tag, 28, !dbg !227
  br i1 %match.cmp84, label %match.arm83, label %match.next85, !dbg !227

match.arm83:                                      ; preds = %match.next82
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !228

match.next85:                                     ; preds = %match.next82
  %match.cmp87 = icmp eq i64 %tag, 29, !dbg !228
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !228

match.arm86:                                      ; preds = %match.next85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !229

match.next88:                                     ; preds = %match.next85
  %match.cmp90 = icmp eq i64 %tag, 30, !dbg !229
  br i1 %match.cmp90, label %match.arm89, label %match.next91, !dbg !229

match.arm89:                                      ; preds = %match.next88
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !230

match.next91:                                     ; preds = %match.next88
  %match.cmp93 = icmp eq i64 %tag, 31, !dbg !230
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !230

match.arm92:                                      ; preds = %match.next91
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !231

match.next94:                                     ; preds = %match.next91
  %match.cmp96 = icmp eq i64 %tag, 32, !dbg !231
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !231

match.arm95:                                      ; preds = %match.next94
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !232

match.next97:                                     ; preds = %match.next94
  %match.cmp99 = icmp eq i64 %tag, 33, !dbg !232
  br i1 %match.cmp99, label %match.arm98, label %match.next100, !dbg !232

match.arm98:                                      ; preds = %match.next97
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !233

match.next100:                                    ; preds = %match.next97
  %match.cmp102 = icmp eq i64 %tag, 34, !dbg !233
  br i1 %match.cmp102, label %match.arm101, label %match.next103, !dbg !233

match.arm101:                                     ; preds = %match.next100
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !234

match.next103:                                    ; preds = %match.next100
  %match.cmp105 = icmp eq i64 %tag, 35, !dbg !234
  br i1 %match.cmp105, label %match.arm104, label %match.next106, !dbg !234

match.arm104:                                     ; preds = %match.next103
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !235

match.next106:                                    ; preds = %match.next103
  %match.cmp108 = icmp eq i64 %tag, 36, !dbg !235
  br i1 %match.cmp108, label %match.arm107, label %match.next109, !dbg !235

match.arm107:                                     ; preds = %match.next106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !236

match.next109:                                    ; preds = %match.next106
  %match.cmp111 = icmp eq i64 %tag, 37, !dbg !236
  br i1 %match.cmp111, label %match.arm110, label %match.next112, !dbg !236

match.arm110:                                     ; preds = %match.next109
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !237

match.next112:                                    ; preds = %match.next109
  %match.cmp114 = icmp eq i64 %tag, 38, !dbg !237
  br i1 %match.cmp114, label %match.arm113, label %match.next115, !dbg !237

match.arm113:                                     ; preds = %match.next112
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !238

match.next115:                                    ; preds = %match.next112
  %match.cmp117 = icmp eq i64 %tag, 39, !dbg !238
  br i1 %match.cmp117, label %match.arm116, label %match.next118, !dbg !238

match.arm116:                                     ; preds = %match.next115
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !239

match.next118:                                    ; preds = %match.next115
  %match.cmp120 = icmp eq i64 %tag, 40, !dbg !239
  br i1 %match.cmp120, label %match.arm119, label %match.next121, !dbg !239

match.arm119:                                     ; preds = %match.next118
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !240

match.next121:                                    ; preds = %match.next118
  %match.cmp123 = icmp eq i64 %tag, 41, !dbg !240
  br i1 %match.cmp123, label %match.arm122, label %match.next124, !dbg !240

match.arm122:                                     ; preds = %match.next121
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !241

match.next124:                                    ; preds = %match.next121
  %match.cmp126 = icmp eq i64 %tag, 42, !dbg !241
  br i1 %match.cmp126, label %match.arm125, label %match.next127, !dbg !241

match.arm125:                                     ; preds = %match.next124
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !242

match.next127:                                    ; preds = %match.next124
  %match.cmp129 = icmp eq i64 %tag, 43, !dbg !242
  br i1 %match.cmp129, label %match.arm128, label %match.next130, !dbg !242

match.arm128:                                     ; preds = %match.next127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !243

match.next130:                                    ; preds = %match.next127
  %match.cmp132 = icmp eq i64 %tag, 44, !dbg !243
  br i1 %match.cmp132, label %match.arm131, label %match.next133, !dbg !243

match.arm131:                                     ; preds = %match.next130
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !244

match.next133:                                    ; preds = %match.next130
  %match.cmp135 = icmp eq i64 %tag, 45, !dbg !244
  br i1 %match.cmp135, label %match.arm134, label %match.next136, !dbg !244

match.arm134:                                     ; preds = %match.next133
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !245

match.next136:                                    ; preds = %match.next133
  %match.cmp138 = icmp eq i64 %tag, 46, !dbg !245
  br i1 %match.cmp138, label %match.arm137, label %match.next139, !dbg !245

match.arm137:                                     ; preds = %match.next136
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !246

match.next139:                                    ; preds = %match.next136
  %match.cmp141 = icmp eq i64 %tag, 47, !dbg !246
  br i1 %match.cmp141, label %match.arm140, label %match.next142, !dbg !246

match.arm140:                                     ; preds = %match.next139
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !247

match.next142:                                    ; preds = %match.next139
  %match.cmp144 = icmp eq i64 %tag, 48, !dbg !247
  br i1 %match.cmp144, label %match.arm143, label %match.next145, !dbg !247

match.arm143:                                     ; preds = %match.next142
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !248

match.next145:                                    ; preds = %match.next142
  %match.cmp147 = icmp eq i64 %tag, 49, !dbg !248
  br i1 %match.cmp147, label %match.arm146, label %match.next148, !dbg !248

match.arm146:                                     ; preds = %match.next145
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !249

match.next148:                                    ; preds = %match.next145
  %match.cmp150 = icmp eq i64 %tag, 50, !dbg !249
  br i1 %match.cmp150, label %match.arm149, label %match.next151, !dbg !249

match.arm149:                                     ; preds = %match.next148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !250

match.next151:                                    ; preds = %match.next148
  %match.cmp153 = icmp eq i64 %tag, 51, !dbg !250
  br i1 %match.cmp153, label %match.arm152, label %match.next154, !dbg !250

match.arm152:                                     ; preds = %match.next151
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !251

match.next154:                                    ; preds = %match.next151
  %match.cmp156 = icmp eq i64 %tag, 52, !dbg !251
  br i1 %match.cmp156, label %match.arm155, label %match.next157, !dbg !251

match.arm155:                                     ; preds = %match.next154
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !252

match.next157:                                    ; preds = %match.next154
  %match.cmp159 = icmp eq i64 %tag, 53, !dbg !252
  br i1 %match.cmp159, label %match.arm158, label %match.next160, !dbg !252

match.arm158:                                     ; preds = %match.next157
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !253

match.next160:                                    ; preds = %match.next157
  %match.cmp162 = icmp eq i64 %tag, 54, !dbg !253
  br i1 %match.cmp162, label %match.arm161, label %match.next163, !dbg !253

match.arm161:                                     ; preds = %match.next160
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !254

match.next163:                                    ; preds = %match.next160
  %match.cmp165 = icmp eq i64 %tag, 55, !dbg !254
  br i1 %match.cmp165, label %match.arm164, label %match.next166, !dbg !254

match.arm164:                                     ; preds = %match.next163
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), !dbg !255

match.next166:                                    ; preds = %match.next163
  %match.cmp168 = icmp eq i64 %tag, 56, !dbg !255
  br i1 %match.cmp168, label %match.arm167, label %match.next169, !dbg !255

match.arm167:                                     ; preds = %match.next166
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !256

match.next169:                                    ; preds = %match.next166
  %match.cmp171 = icmp eq i64 %tag, 57, !dbg !256
  br i1 %match.cmp171, label %match.arm170, label %match.next172, !dbg !256

match.arm170:                                     ; preds = %match.next169
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !257

match.next172:                                    ; preds = %match.next169
  %match.cmp174 = icmp eq i64 %tag, 58, !dbg !257
  br i1 %match.cmp174, label %match.arm173, label %match.next175, !dbg !257

match.arm173:                                     ; preds = %match.next172
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !258

match.next175:                                    ; preds = %match.next172
  %match.cmp177 = icmp eq i64 %tag, 59, !dbg !258
  br i1 %match.cmp177, label %match.arm176, label %match.next178, !dbg !258

match.arm176:                                     ; preds = %match.next175
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !259

match.next178:                                    ; preds = %match.next175
  %match.cmp180 = icmp eq i64 %tag, 60, !dbg !259
  br i1 %match.cmp180, label %match.arm179, label %match.next181, !dbg !259

match.arm179:                                     ; preds = %match.next178
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !260

match.next181:                                    ; preds = %match.next178
  %match.cmp183 = icmp eq i64 %tag, 61, !dbg !260
  br i1 %match.cmp183, label %match.arm182, label %match.next184, !dbg !260

match.arm182:                                     ; preds = %match.next181
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), !dbg !261

match.next184:                                    ; preds = %match.next181
  %match.cmp186 = icmp eq i64 %tag, 62, !dbg !261
  br i1 %match.cmp186, label %match.arm185, label %match.next187, !dbg !261

match.arm185:                                     ; preds = %match.next184
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !262

match.next187:                                    ; preds = %match.next184
  %match.cmp189 = icmp eq i64 %tag, 63, !dbg !262
  br i1 %match.cmp189, label %match.arm188, label %match.next190, !dbg !262

match.arm188:                                     ; preds = %match.next187
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !263

match.next190:                                    ; preds = %match.next187
  %match.cmp192 = icmp eq i64 %tag, 64, !dbg !263
  br i1 %match.cmp192, label %match.arm191, label %match.next193, !dbg !263

match.arm191:                                     ; preds = %match.next190
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !264

match.next193:                                    ; preds = %match.next190
  %match.cmp195 = icmp eq i64 %tag, 65, !dbg !264
  br i1 %match.cmp195, label %match.arm194, label %match.next196, !dbg !264

match.arm194:                                     ; preds = %match.next193
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !265

match.next196:                                    ; preds = %match.next193
  %match.cmp198 = icmp eq i64 %tag, 66, !dbg !265
  br i1 %match.cmp198, label %match.arm197, label %match.next199, !dbg !265

match.arm197:                                     ; preds = %match.next196
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !266

match.next199:                                    ; preds = %match.next196
  %match.cmp201 = icmp eq i64 %tag, 67, !dbg !266
  br i1 %match.cmp201, label %match.arm200, label %match.next202, !dbg !266

match.arm200:                                     ; preds = %match.next199
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !267

match.next202:                                    ; preds = %match.next199
  %match.cmp204 = icmp eq i64 %tag, 68, !dbg !267
  br i1 %match.cmp204, label %match.arm203, label %match.next205, !dbg !267

match.arm203:                                     ; preds = %match.next202
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !268

match.next205:                                    ; preds = %match.next202
  %match.cmp207 = icmp eq i64 %tag, 69, !dbg !268
  br i1 %match.cmp207, label %match.arm206, label %match.next208, !dbg !268

match.arm206:                                     ; preds = %match.next205
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), !dbg !269

match.next208:                                    ; preds = %match.next205
  %match.cmp210 = icmp eq i64 %tag, 70, !dbg !269
  br i1 %match.cmp210, label %match.arm209, label %match.next211, !dbg !269

match.arm209:                                     ; preds = %match.next208
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !270

match.next211:                                    ; preds = %match.next208
  %match.cmp213 = icmp eq i64 %tag, 71, !dbg !270
  br i1 %match.cmp213, label %match.arm212, label %match.next214, !dbg !270

match.arm212:                                     ; preds = %match.next211
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), !dbg !271

match.next214:                                    ; preds = %match.next211
  %match.cmp216 = icmp eq i64 %tag, 72, !dbg !271
  br i1 %match.cmp216, label %match.arm215, label %match.next217, !dbg !271

match.arm215:                                     ; preds = %match.next214
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), !dbg !272

match.next217:                                    ; preds = %match.next214
  %match.cmp219 = icmp eq i64 %tag, 73, !dbg !272
  br i1 %match.cmp219, label %match.arm218, label %match.next220, !dbg !272

match.arm218:                                     ; preds = %match.next217
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), !dbg !273

match.next220:                                    ; preds = %match.next217
  %match.cmp222 = icmp eq i64 %tag, 74, !dbg !273
  br i1 %match.cmp222, label %match.arm221, label %match.next223, !dbg !273

match.arm221:                                     ; preds = %match.next220
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), !dbg !274

match.next223:                                    ; preds = %match.next220
  %match.cmp225 = icmp eq i64 %tag, 75, !dbg !274
  br i1 %match.cmp225, label %match.arm224, label %match.next226, !dbg !274

match.arm224:                                     ; preds = %match.next223
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !275

match.next226:                                    ; preds = %match.next223
  %match.cmp228 = icmp eq i64 %tag, 76, !dbg !275
  br i1 %match.cmp228, label %match.arm227, label %match.next229, !dbg !275

match.arm227:                                     ; preds = %match.next226
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), !dbg !276

match.next229:                                    ; preds = %match.next226
  %match.cmp231 = icmp eq i64 %tag, 77, !dbg !276
  br i1 %match.cmp231, label %match.arm230, label %match.next232, !dbg !276

match.arm230:                                     ; preds = %match.next229
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !277

match.next232:                                    ; preds = %match.next229
  %match.cmp234 = icmp eq i64 %tag, 78, !dbg !277
  br i1 %match.cmp234, label %match.arm233, label %match.next235, !dbg !277

match.arm233:                                     ; preds = %match.next232
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !278

match.next235:                                    ; preds = %match.next232
  %match.cmp237 = icmp eq i64 %tag, 79, !dbg !278
  br i1 %match.cmp237, label %match.arm236, label %match.next238, !dbg !278

match.arm236:                                     ; preds = %match.next235
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !279

match.next238:                                    ; preds = %match.next235
  %match.cmp240 = icmp eq i64 %tag, 80, !dbg !279
  br i1 %match.cmp240, label %match.arm239, label %match.next241, !dbg !279

match.arm239:                                     ; preds = %match.next238
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !280

match.next241:                                    ; preds = %match.next238
  %match.cmp243 = icmp eq i64 %tag, 81, !dbg !280
  br i1 %match.cmp243, label %match.arm242, label %match.next244, !dbg !280

match.arm242:                                     ; preds = %match.next241
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !281

match.next244:                                    ; preds = %match.next241
  %match.cmp246 = icmp eq i64 %tag, 82, !dbg !281
  br i1 %match.cmp246, label %match.arm245, label %match.next247, !dbg !281

match.arm245:                                     ; preds = %match.next244
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !282

match.next247:                                    ; preds = %match.next244
  %match.cmp249 = icmp eq i64 %tag, 93, !dbg !282
  br i1 %match.cmp249, label %match.arm248, label %match.next250, !dbg !282

match.arm248:                                     ; preds = %match.next247
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !283

match.next250:                                    ; preds = %match.next247
  %match.cmp252 = icmp eq i64 %tag, 94, !dbg !283
  br i1 %match.cmp252, label %match.arm251, label %match.next253, !dbg !283

match.arm251:                                     ; preds = %match.next250
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), !dbg !284

match.next253:                                    ; preds = %match.next250
  %match.cmp255 = icmp eq i64 %tag, 95, !dbg !284
  br i1 %match.cmp255, label %match.arm254, label %match.next256, !dbg !284

match.arm254:                                     ; preds = %match.next253
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !285

match.next256:                                    ; preds = %match.next253
  %match.cmp258 = icmp eq i64 %tag, 96, !dbg !285
  br i1 %match.cmp258, label %match.arm257, label %match.next259, !dbg !285

match.arm257:                                     ; preds = %match.next256
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !286

match.next259:                                    ; preds = %match.next256
  %match.cmp261 = icmp eq i64 %tag, 97, !dbg !286
  br i1 %match.cmp261, label %match.arm260, label %match.next262, !dbg !286

match.arm260:                                     ; preds = %match.next259
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), !dbg !287

match.next262:                                    ; preds = %match.next259
  %match.cmp264 = icmp eq i64 %tag, 98, !dbg !287
  br i1 %match.cmp264, label %match.arm263, label %match.next265, !dbg !287

match.arm263:                                     ; preds = %match.next262
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), !dbg !288

match.next265:                                    ; preds = %match.next262
  %match.cmp267 = icmp eq i64 %tag, 99, !dbg !288
  br i1 %match.cmp267, label %match.arm266, label %match.next268, !dbg !288

match.arm266:                                     ; preds = %match.next265
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !289

match.next268:                                    ; preds = %match.next265
  %match.cmp270 = icmp eq i64 %tag, 100, !dbg !289
  br i1 %match.cmp270, label %match.arm269, label %match.next271, !dbg !289

match.arm269:                                     ; preds = %match.next268
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), !dbg !290

match.next271:                                    ; preds = %match.next268
  %match.cmp273 = icmp eq i64 %tag, 101, !dbg !290
  br i1 %match.cmp273, label %match.arm272, label %match.next274, !dbg !290

match.arm272:                                     ; preds = %match.next271
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !291

match.next274:                                    ; preds = %match.next271
  %match.cmp276 = icmp eq i64 %tag, 102, !dbg !291
  br i1 %match.cmp276, label %match.arm275, label %match.next277, !dbg !291

match.arm275:                                     ; preds = %match.next274
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), !dbg !292

match.next277:                                    ; preds = %match.next274
  br label %match.arm278, !dbg !292

match.arm278:                                     ; preds = %match.next277
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), !dbg !198
}

define i1 @ends_stmt(i64 %0) !dbg !293 {
entry:
  %kind = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %kind, align 8, !dbg !199
  %kind1 = load i64, ptr %kind, align 8, !dbg !199
  %match.res = alloca i64, align 8, !dbg !199
  store i64 0, ptr %match.res, align 8, !dbg !199
  %tag = and i64 %kind1, 255, !dbg !199
  %match.cmp = icmp eq i64 %tag, 3, !dbg !199
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !199

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !294
  ret i1 false, !dbg !295

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !296

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !296
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !296

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !297

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 5, !dbg !297
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !297

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !298

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 6, !dbg !298
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !298

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !299

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 7, !dbg !299
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !299

match.arm11:                                      ; preds = %match.next10
  ret i1 true, !dbg !300

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 8, !dbg !300
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !300

match.arm14:                                      ; preds = %match.next13
  ret i1 true, !dbg !301

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 9, !dbg !301
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !301

match.arm17:                                      ; preds = %match.next16
  ret i1 true, !dbg !302

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 33, !dbg !302
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !302

match.arm20:                                      ; preds = %match.next19
  ret i1 true, !dbg !303

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 34, !dbg !303
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !303

match.arm23:                                      ; preds = %match.next22
  ret i1 true, !dbg !304

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 35, !dbg !304
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !304

match.arm26:                                      ; preds = %match.next25
  ret i1 true, !dbg !305

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 19, !dbg !305
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !305

match.arm29:                                      ; preds = %match.next28
  ret i1 true, !dbg !306

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 26, !dbg !306
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !306

match.arm32:                                      ; preds = %match.next31
  ret i1 true, !dbg !307

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 27, !dbg !307
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !307

match.arm35:                                      ; preds = %match.next34
  ret i1 true, !dbg !308

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 41, !dbg !308
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !308

match.arm38:                                      ; preds = %match.next37
  ret i1 true, !dbg !309

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 53, !dbg !309
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !309

match.arm41:                                      ; preds = %match.next40
  ret i1 true, !dbg !310

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 55, !dbg !310
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !310

match.arm44:                                      ; preds = %match.next43
  ret i1 true, !dbg !311

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 57, !dbg !311
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !311

match.arm47:                                      ; preds = %match.next46
  ret i1 true, !dbg !312

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 69, !dbg !312
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !312

match.arm50:                                      ; preds = %match.next49
  ret i1 true, !dbg !313

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 82, !dbg !313
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !313

match.arm53:                                      ; preds = %match.next52
  ret i1 true, !dbg !314

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 93, !dbg !314
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !314

match.arm56:                                      ; preds = %match.next55
  ret i1 true, !dbg !315

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 51, !dbg !315
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !315

match.arm59:                                      ; preds = %match.next58
  ret i1 true, !dbg !316

match.next61:                                     ; preds = %match.next58
  br label %match.arm62, !dbg !316

match.arm62:                                      ; preds = %match.next61
  ret i1 false, !dbg !294
}

define i1 @is_keyword(i64 %0) !dbg !317 {
entry:
  %kind = alloca i64, align 8, !dbg !295
  store i64 %0, ptr %kind, align 8, !dbg !295
  %kind1 = load i64, ptr %kind, align 8, !dbg !295
  %match.res = alloca i64, align 8, !dbg !295
  store i64 0, ptr %match.res, align 8, !dbg !295
  %tag = and i64 %kind1, 255, !dbg !295
  %match.cmp = icmp eq i64 %tag, 10, !dbg !295
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !295

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !318
  ret i1 false, !dbg !319

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !320

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 11, !dbg !320
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !320

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !321

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 12, !dbg !321
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !321

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !322

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 13, !dbg !322
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !322

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !323

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 14, !dbg !323
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !323

match.arm11:                                      ; preds = %match.next10
  ret i1 true, !dbg !324

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 15, !dbg !324
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !324

match.arm14:                                      ; preds = %match.next13
  ret i1 true, !dbg !325

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 16, !dbg !325
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !325

match.arm17:                                      ; preds = %match.next16
  ret i1 true, !dbg !326

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 17, !dbg !326
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !326

match.arm20:                                      ; preds = %match.next19
  ret i1 true, !dbg !327

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 18, !dbg !327
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !327

match.arm23:                                      ; preds = %match.next22
  ret i1 true, !dbg !328

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 19, !dbg !328
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !328

match.arm26:                                      ; preds = %match.next25
  ret i1 true, !dbg !329

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 20, !dbg !329
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !329

match.arm29:                                      ; preds = %match.next28
  ret i1 true, !dbg !330

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 21, !dbg !330
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !330

match.arm32:                                      ; preds = %match.next31
  ret i1 true, !dbg !331

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 22, !dbg !331
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !331

match.arm35:                                      ; preds = %match.next34
  ret i1 true, !dbg !332

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 23, !dbg !332
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !332

match.arm38:                                      ; preds = %match.next37
  ret i1 true, !dbg !333

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 24, !dbg !333
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !333

match.arm41:                                      ; preds = %match.next40
  ret i1 true, !dbg !334

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 25, !dbg !334
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !334

match.arm44:                                      ; preds = %match.next43
  ret i1 true, !dbg !335

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 26, !dbg !335
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !335

match.arm47:                                      ; preds = %match.next46
  ret i1 true, !dbg !336

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 27, !dbg !336
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !336

match.arm50:                                      ; preds = %match.next49
  ret i1 true, !dbg !337

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 28, !dbg !337
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !337

match.arm53:                                      ; preds = %match.next52
  ret i1 true, !dbg !338

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 29, !dbg !338
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !338

match.arm56:                                      ; preds = %match.next55
  ret i1 true, !dbg !339

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 30, !dbg !339
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !339

match.arm59:                                      ; preds = %match.next58
  ret i1 true, !dbg !340

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 31, !dbg !340
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !340

match.arm62:                                      ; preds = %match.next61
  ret i1 true, !dbg !341

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 32, !dbg !341
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !341

match.arm65:                                      ; preds = %match.next64
  ret i1 true, !dbg !342

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 33, !dbg !342
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !342

match.arm68:                                      ; preds = %match.next67
  ret i1 true, !dbg !343

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 34, !dbg !343
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !343

match.arm71:                                      ; preds = %match.next70
  ret i1 true, !dbg !344

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 35, !dbg !344
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !344

match.arm74:                                      ; preds = %match.next73
  ret i1 true, !dbg !345

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 36, !dbg !345
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !345

match.arm77:                                      ; preds = %match.next76
  ret i1 true, !dbg !346

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 37, !dbg !346
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !346

match.arm80:                                      ; preds = %match.next79
  ret i1 true, !dbg !347

match.next82:                                     ; preds = %match.next79
  %match.cmp84 = icmp eq i64 %tag, 38, !dbg !347
  br i1 %match.cmp84, label %match.arm83, label %match.next85, !dbg !347

match.arm83:                                      ; preds = %match.next82
  ret i1 true, !dbg !348

match.next85:                                     ; preds = %match.next82
  %match.cmp87 = icmp eq i64 %tag, 39, !dbg !348
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !348

match.arm86:                                      ; preds = %match.next85
  ret i1 true, !dbg !349

match.next88:                                     ; preds = %match.next85
  %match.cmp90 = icmp eq i64 %tag, 40, !dbg !349
  br i1 %match.cmp90, label %match.arm89, label %match.next91, !dbg !349

match.arm89:                                      ; preds = %match.next88
  ret i1 true, !dbg !350

match.next91:                                     ; preds = %match.next88
  %match.cmp93 = icmp eq i64 %tag, 41, !dbg !350
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !350

match.arm92:                                      ; preds = %match.next91
  ret i1 true, !dbg !351

match.next94:                                     ; preds = %match.next91
  %match.cmp96 = icmp eq i64 %tag, 42, !dbg !351
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !351

match.arm95:                                      ; preds = %match.next94
  ret i1 true, !dbg !352

match.next97:                                     ; preds = %match.next94
  %match.cmp99 = icmp eq i64 %tag, 43, !dbg !352
  br i1 %match.cmp99, label %match.arm98, label %match.next100, !dbg !352

match.arm98:                                      ; preds = %match.next97
  ret i1 true, !dbg !353

match.next100:                                    ; preds = %match.next97
  %match.cmp102 = icmp eq i64 %tag, 44, !dbg !353
  br i1 %match.cmp102, label %match.arm101, label %match.next103, !dbg !353

match.arm101:                                     ; preds = %match.next100
  ret i1 true, !dbg !354

match.next103:                                    ; preds = %match.next100
  %match.cmp105 = icmp eq i64 %tag, 45, !dbg !354
  br i1 %match.cmp105, label %match.arm104, label %match.next106, !dbg !354

match.arm104:                                     ; preds = %match.next103
  ret i1 true, !dbg !355

match.next106:                                    ; preds = %match.next103
  %match.cmp108 = icmp eq i64 %tag, 46, !dbg !355
  br i1 %match.cmp108, label %match.arm107, label %match.next109, !dbg !355

match.arm107:                                     ; preds = %match.next106
  ret i1 true, !dbg !356

match.next109:                                    ; preds = %match.next106
  br label %match.arm110, !dbg !356

match.arm110:                                     ; preds = %match.next109
  ret i1 false, !dbg !318
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/token/token.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Pos.new", linkageName: "Pos.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 16, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Pos.format", linkageName: "Pos.format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 20, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "Pos.unknown", linkageName: "Pos.unknown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 24, column: 9, scope: !8)
!10 = distinct !DISubprogram(name: "pos_file", linkageName: "pos_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 30, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "pos_line", linkageName: "pos_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 34, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "pos_col", linkageName: "pos_col", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 38, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "Token.new", linkageName: "Token.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 172, column: 9, scope: !16)
!18 = distinct !DISubprogram(name: "Token.eof", linkageName: "Token.eof", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 176, column: 9, scope: !18)
!20 = distinct !DISubprogram(name: "keyword_lookup", linkageName: "keyword_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67}
!22 = !DILocalVariable(name: "len", scope: !20, file: !1, line: 184, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 186, type: !23)
!25 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 187, type: !23)
!26 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 194, type: !23)
!27 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 195, type: !23)
!28 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 196, type: !23)
!29 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 206, type: !23)
!30 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 207, type: !23)
!31 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 208, type: !23)
!32 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 209, type: !23)
!33 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 220, type: !23)
!34 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 221, type: !23)
!35 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 222, type: !23)
!36 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 223, type: !23)
!37 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 224, type: !23)
!38 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 236, type: !23)
!39 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 237, type: !23)
!40 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 238, type: !23)
!41 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 239, type: !23)
!42 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 240, type: !23)
!43 = !DILocalVariable(name: "c5", scope: !20, file: !1, line: 241, type: !23)
!44 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 248, type: !23)
!45 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 249, type: !23)
!46 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 250, type: !23)
!47 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 251, type: !23)
!48 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 252, type: !23)
!49 = !DILocalVariable(name: "c5", scope: !20, file: !1, line: 253, type: !23)
!50 = !DILocalVariable(name: "c6", scope: !20, file: !1, line: 254, type: !23)
!51 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 258, type: !23)
!52 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 259, type: !23)
!53 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 260, type: !23)
!54 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 261, type: !23)
!55 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 262, type: !23)
!56 = !DILocalVariable(name: "c5", scope: !20, file: !1, line: 263, type: !23)
!57 = !DILocalVariable(name: "c6", scope: !20, file: !1, line: 264, type: !23)
!58 = !DILocalVariable(name: "c7", scope: !20, file: !1, line: 265, type: !23)
!59 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 272, type: !23)
!60 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 274, type: !23)
!61 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 275, type: !23)
!62 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 276, type: !23)
!63 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 277, type: !23)
!64 = !DILocalVariable(name: "c5", scope: !20, file: !1, line: 278, type: !23)
!65 = !DILocalVariable(name: "c6", scope: !20, file: !1, line: 279, type: !23)
!66 = !DILocalVariable(name: "c7", scope: !20, file: !1, line: 280, type: !23)
!67 = !DILocalVariable(name: "c8", scope: !20, file: !1, line: 281, type: !23)
!68 = !DILocation(line: 184, column: 5, scope: !20)
!69 = !DILocation(line: 184, scope: !20)
!70 = !DILocation(line: 186, column: 9, scope: !20)
!71 = !DILocation(line: 186, scope: !20)
!72 = !DILocation(line: 187, column: 9, scope: !20)
!73 = !DILocation(line: 187, scope: !20)
!74 = !DILocation(line: 191, column: 38, scope: !20)
!75 = !DILocation(line: 188, column: 38, scope: !20)
!76 = !DILocation(line: 189, column: 38, scope: !20)
!77 = !DILocation(line: 190, column: 38, scope: !20)
!78 = !DILocation(line: 194, column: 9, scope: !20)
!79 = !DILocation(line: 194, scope: !20)
!80 = !DILocation(line: 195, column: 9, scope: !20)
!81 = !DILocation(line: 195, scope: !20)
!82 = !DILocation(line: 196, column: 9, scope: !20)
!83 = !DILocation(line: 196, scope: !20)
!84 = !DILocation(line: 203, column: 52, scope: !20)
!85 = !DILocation(line: 197, column: 52, scope: !20)
!86 = !DILocation(line: 198, column: 52, scope: !20)
!87 = !DILocation(line: 199, column: 52, scope: !20)
!88 = !DILocation(line: 200, column: 52, scope: !20)
!89 = !DILocation(line: 201, column: 52, scope: !20)
!90 = !DILocation(line: 202, column: 52, scope: !20)
!91 = !DILocation(line: 206, column: 9, scope: !20)
!92 = !DILocation(line: 206, scope: !20)
!93 = !DILocation(line: 207, column: 9, scope: !20)
!94 = !DILocation(line: 207, scope: !20)
!95 = !DILocation(line: 208, column: 9, scope: !20)
!96 = !DILocation(line: 208, scope: !20)
!97 = !DILocation(line: 209, column: 9, scope: !20)
!98 = !DILocation(line: 209, scope: !20)
!99 = !DILocation(line: 217, column: 66, scope: !20)
!100 = !DILocation(line: 210, column: 66, scope: !20)
!101 = !DILocation(line: 211, column: 66, scope: !20)
!102 = !DILocation(line: 212, column: 66, scope: !20)
!103 = !DILocation(line: 213, column: 66, scope: !20)
!104 = !DILocation(line: 214, column: 66, scope: !20)
!105 = !DILocation(line: 215, column: 66, scope: !20)
!106 = !DILocation(line: 216, column: 66, scope: !20)
!107 = !DILocation(line: 220, column: 9, scope: !20)
!108 = !DILocation(line: 220, scope: !20)
!109 = !DILocation(line: 221, column: 9, scope: !20)
!110 = !DILocation(line: 221, scope: !20)
!111 = !DILocation(line: 222, column: 9, scope: !20)
!112 = !DILocation(line: 222, scope: !20)
!113 = !DILocation(line: 223, column: 9, scope: !20)
!114 = !DILocation(line: 223, scope: !20)
!115 = !DILocation(line: 224, column: 9, scope: !20)
!116 = !DILocation(line: 224, scope: !20)
!117 = !DILocation(line: 233, column: 80, scope: !20)
!118 = !DILocation(line: 225, column: 80, scope: !20)
!119 = !DILocation(line: 226, column: 80, scope: !20)
!120 = !DILocation(line: 227, column: 80, scope: !20)
!121 = !DILocation(line: 228, column: 80, scope: !20)
!122 = !DILocation(line: 229, column: 80, scope: !20)
!123 = !DILocation(line: 230, column: 80, scope: !20)
!124 = !DILocation(line: 231, column: 80, scope: !20)
!125 = !DILocation(line: 232, column: 80, scope: !20)
!126 = !DILocation(line: 236, column: 9, scope: !20)
!127 = !DILocation(line: 236, scope: !20)
!128 = !DILocation(line: 237, column: 9, scope: !20)
!129 = !DILocation(line: 237, scope: !20)
!130 = !DILocation(line: 238, column: 9, scope: !20)
!131 = !DILocation(line: 238, scope: !20)
!132 = !DILocation(line: 239, column: 9, scope: !20)
!133 = !DILocation(line: 239, scope: !20)
!134 = !DILocation(line: 240, column: 9, scope: !20)
!135 = !DILocation(line: 240, scope: !20)
!136 = !DILocation(line: 241, column: 9, scope: !20)
!137 = !DILocation(line: 241, scope: !20)
!138 = !DILocation(line: 245, column: 94, scope: !20)
!139 = !DILocation(line: 242, column: 94, scope: !20)
!140 = !DILocation(line: 243, column: 94, scope: !20)
!141 = !DILocation(line: 244, column: 94, scope: !20)
!142 = !DILocation(line: 248, column: 9, scope: !20)
!143 = !DILocation(line: 248, scope: !20)
!144 = !DILocation(line: 249, column: 9, scope: !20)
!145 = !DILocation(line: 249, scope: !20)
!146 = !DILocation(line: 250, column: 9, scope: !20)
!147 = !DILocation(line: 250, scope: !20)
!148 = !DILocation(line: 251, column: 9, scope: !20)
!149 = !DILocation(line: 251, scope: !20)
!150 = !DILocation(line: 252, column: 9, scope: !20)
!151 = !DILocation(line: 252, scope: !20)
!152 = !DILocation(line: 253, column: 9, scope: !20)
!153 = !DILocation(line: 253, scope: !20)
!154 = !DILocation(line: 254, column: 9, scope: !20)
!155 = !DILocation(line: 254, scope: !20)
!156 = !DILocation(line: 255, column: 108, scope: !20)
!157 = !DILocation(line: 258, column: 9, scope: !20)
!158 = !DILocation(line: 258, scope: !20)
!159 = !DILocation(line: 259, column: 9, scope: !20)
!160 = !DILocation(line: 259, scope: !20)
!161 = !DILocation(line: 260, column: 9, scope: !20)
!162 = !DILocation(line: 260, scope: !20)
!163 = !DILocation(line: 261, column: 9, scope: !20)
!164 = !DILocation(line: 261, scope: !20)
!165 = !DILocation(line: 262, column: 9, scope: !20)
!166 = !DILocation(line: 262, scope: !20)
!167 = !DILocation(line: 263, column: 9, scope: !20)
!168 = !DILocation(line: 263, scope: !20)
!169 = !DILocation(line: 264, column: 9, scope: !20)
!170 = !DILocation(line: 264, scope: !20)
!171 = !DILocation(line: 265, column: 9, scope: !20)
!172 = !DILocation(line: 265, scope: !20)
!173 = !DILocation(line: 269, column: 122, scope: !20)
!174 = !DILocation(line: 266, column: 122, scope: !20)
!175 = !DILocation(line: 267, column: 122, scope: !20)
!176 = !DILocation(line: 268, column: 122, scope: !20)
!177 = !DILocation(line: 272, column: 9, scope: !20)
!178 = !DILocation(line: 272, scope: !20)
!179 = !DILocation(line: 282, column: 126, scope: !20)
!180 = !DILocation(line: 285, column: 5, scope: !20)
!181 = !DILocation(line: 274, column: 13, scope: !20)
!182 = !DILocation(line: 274, scope: !20)
!183 = !DILocation(line: 275, column: 13, scope: !20)
!184 = !DILocation(line: 275, scope: !20)
!185 = !DILocation(line: 276, column: 13, scope: !20)
!186 = !DILocation(line: 276, scope: !20)
!187 = !DILocation(line: 277, column: 13, scope: !20)
!188 = !DILocation(line: 277, scope: !20)
!189 = !DILocation(line: 278, column: 13, scope: !20)
!190 = !DILocation(line: 278, scope: !20)
!191 = !DILocation(line: 279, column: 13, scope: !20)
!192 = !DILocation(line: 279, scope: !20)
!193 = !DILocation(line: 280, column: 13, scope: !20)
!194 = !DILocation(line: 280, scope: !20)
!195 = !DILocation(line: 281, column: 13, scope: !20)
!196 = !DILocation(line: 281, scope: !20)
!197 = distinct !DISubprogram(name: "token_name", linkageName: "token_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!198 = !DILocation(line: 384, column: 16, scope: !197)
!199 = !DILocation(line: 386, column: 5, scope: !197)
!200 = !DILocation(line: 291, column: 32, scope: !197)
!201 = !DILocation(line: 292, column: 28, scope: !197)
!202 = !DILocation(line: 293, column: 32, scope: !197)
!203 = !DILocation(line: 294, column: 30, scope: !197)
!204 = !DILocation(line: 295, column: 31, scope: !197)
!205 = !DILocation(line: 296, column: 33, scope: !197)
!206 = !DILocation(line: 297, column: 34, scope: !197)
!207 = !DILocation(line: 298, column: 37, scope: !197)
!208 = !DILocation(line: 299, column: 43, scope: !197)
!209 = !DILocation(line: 300, column: 46, scope: !197)
!210 = !DILocation(line: 301, column: 29, scope: !197)
!211 = !DILocation(line: 302, column: 32, scope: !197)
!212 = !DILocation(line: 303, column: 30, scope: !197)
!213 = !DILocation(line: 304, column: 33, scope: !197)
!214 = !DILocation(line: 305, column: 31, scope: !197)
!215 = !DILocation(line: 306, column: 35, scope: !197)
!216 = !DILocation(line: 307, column: 35, scope: !197)
!217 = !DILocation(line: 308, column: 33, scope: !197)
!218 = !DILocation(line: 309, column: 30, scope: !197)
!219 = !DILocation(line: 310, column: 33, scope: !197)
!220 = !DILocation(line: 311, column: 29, scope: !197)
!221 = !DILocation(line: 312, column: 31, scope: !197)
!222 = !DILocation(line: 313, column: 32, scope: !197)
!223 = !DILocation(line: 314, column: 30, scope: !197)
!224 = !DILocation(line: 315, column: 32, scope: !197)
!225 = !DILocation(line: 316, column: 29, scope: !197)
!226 = !DILocation(line: 317, column: 32, scope: !197)
!227 = !DILocation(line: 318, column: 35, scope: !197)
!228 = !DILocation(line: 319, column: 32, scope: !197)
!229 = !DILocation(line: 320, column: 30, scope: !197)
!230 = !DILocation(line: 321, column: 30, scope: !197)
!231 = !DILocation(line: 322, column: 29, scope: !197)
!232 = !DILocation(line: 323, column: 30, scope: !197)
!233 = !DILocation(line: 324, column: 31, scope: !197)
!234 = !DILocation(line: 325, column: 32, scope: !197)
!235 = !DILocation(line: 326, column: 36, scope: !197)
!236 = !DILocation(line: 327, column: 30, scope: !197)
!237 = !DILocation(line: 328, column: 31, scope: !197)
!238 = !DILocation(line: 329, column: 35, scope: !197)
!239 = !DILocation(line: 330, column: 34, scope: !197)
!240 = !DILocation(line: 331, column: 31, scope: !197)
!241 = !DILocation(line: 332, column: 31, scope: !197)
!242 = !DILocation(line: 333, column: 31, scope: !197)
!243 = !DILocation(line: 334, column: 32, scope: !197)
!244 = !DILocation(line: 335, column: 31, scope: !197)
!245 = !DILocation(line: 336, column: 33, scope: !197)
!246 = !DILocation(line: 337, column: 32, scope: !197)
!247 = !DILocation(line: 338, column: 29, scope: !197)
!248 = !DILocation(line: 339, column: 32, scope: !197)
!249 = !DILocation(line: 340, column: 35, scope: !197)
!250 = !DILocation(line: 341, column: 32, scope: !197)
!251 = !DILocation(line: 342, column: 32, scope: !197)
!252 = !DILocation(line: 343, column: 31, scope: !197)
!253 = !DILocation(line: 344, column: 31, scope: !197)
!254 = !DILocation(line: 345, column: 31, scope: !197)
!255 = !DILocation(line: 346, column: 31, scope: !197)
!256 = !DILocation(line: 347, column: 33, scope: !197)
!257 = !DILocation(line: 348, column: 33, scope: !197)
!258 = !DILocation(line: 349, column: 30, scope: !197)
!259 = !DILocation(line: 350, column: 28, scope: !197)
!260 = !DILocation(line: 351, column: 30, scope: !197)
!261 = !DILocation(line: 352, column: 34, scope: !197)
!262 = !DILocation(line: 353, column: 30, scope: !197)
!263 = !DILocation(line: 354, column: 33, scope: !197)
!264 = !DILocation(line: 355, column: 34, scope: !197)
!265 = !DILocation(line: 356, column: 31, scope: !197)
!266 = !DILocation(line: 357, column: 27, scope: !197)
!267 = !DILocation(line: 358, column: 30, scope: !197)
!268 = !DILocation(line: 359, column: 27, scope: !197)
!269 = !DILocation(line: 360, column: 27, scope: !197)
!270 = !DILocation(line: 361, column: 29, scope: !197)
!271 = !DILocation(line: 362, column: 29, scope: !197)
!272 = !DILocation(line: 363, column: 29, scope: !197)
!273 = !DILocation(line: 364, column: 30, scope: !197)
!274 = !DILocation(line: 365, column: 29, scope: !197)
!275 = !DILocation(line: 366, column: 30, scope: !197)
!276 = !DILocation(line: 367, column: 32, scope: !197)
!277 = !DILocation(line: 368, column: 28, scope: !197)
!278 = !DILocation(line: 369, column: 29, scope: !197)
!279 = !DILocation(line: 370, column: 30, scope: !197)
!280 = !DILocation(line: 371, column: 30, scope: !197)
!281 = !DILocation(line: 372, column: 28, scope: !197)
!282 = !DILocation(line: 373, column: 28, scope: !197)
!283 = !DILocation(line: 374, column: 34, scope: !197)
!284 = !DILocation(line: 375, column: 31, scope: !197)
!285 = !DILocation(line: 376, column: 33, scope: !197)
!286 = !DILocation(line: 377, column: 27, scope: !197)
!287 = !DILocation(line: 378, column: 36, scope: !197)
!288 = !DILocation(line: 379, column: 37, scope: !197)
!289 = !DILocation(line: 380, column: 36, scope: !197)
!290 = !DILocation(line: 381, column: 33, scope: !197)
!291 = !DILocation(line: 382, column: 34, scope: !197)
!292 = !DILocation(line: 383, column: 33, scope: !197)
!293 = distinct !DISubprogram(name: "ends_stmt", linkageName: "ends_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!294 = !DILocation(line: 413, column: 16, scope: !293)
!295 = !DILocation(line: 415, column: 5, scope: !293)
!296 = !DILocation(line: 392, column: 30, scope: !293)
!297 = !DILocation(line: 393, column: 31, scope: !293)
!298 = !DILocation(line: 394, column: 33, scope: !293)
!299 = !DILocation(line: 395, column: 34, scope: !293)
!300 = !DILocation(line: 396, column: 37, scope: !293)
!301 = !DILocation(line: 397, column: 43, scope: !293)
!302 = !DILocation(line: 398, column: 46, scope: !293)
!303 = !DILocation(line: 399, column: 31, scope: !293)
!304 = !DILocation(line: 400, column: 32, scope: !293)
!305 = !DILocation(line: 401, column: 36, scope: !293)
!306 = !DILocation(line: 402, column: 33, scope: !293)
!307 = !DILocation(line: 403, column: 32, scope: !293)
!308 = !DILocation(line: 404, column: 35, scope: !293)
!309 = !DILocation(line: 405, column: 31, scope: !293)
!310 = !DILocation(line: 406, column: 31, scope: !293)
!311 = !DILocation(line: 407, column: 31, scope: !293)
!312 = !DILocation(line: 408, column: 33, scope: !293)
!313 = !DILocation(line: 409, column: 27, scope: !293)
!314 = !DILocation(line: 410, column: 28, scope: !293)
!315 = !DILocation(line: 411, column: 34, scope: !293)
!316 = !DILocation(line: 412, column: 32, scope: !293)
!317 = distinct !DISubprogram(name: "is_keyword", linkageName: "is_keyword", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!318 = !DILocation(line: 458, column: 16, scope: !317)
!319 = !DILocation(line: 460, column: 5, scope: !317)
!320 = !DILocation(line: 421, column: 29, scope: !317)
!321 = !DILocation(line: 422, column: 32, scope: !317)
!322 = !DILocation(line: 423, column: 30, scope: !317)
!323 = !DILocation(line: 424, column: 33, scope: !317)
!324 = !DILocation(line: 425, column: 31, scope: !317)
!325 = !DILocation(line: 426, column: 35, scope: !317)
!326 = !DILocation(line: 427, column: 35, scope: !317)
!327 = !DILocation(line: 428, column: 33, scope: !317)
!328 = !DILocation(line: 429, column: 30, scope: !317)
!329 = !DILocation(line: 430, column: 33, scope: !317)
!330 = !DILocation(line: 431, column: 29, scope: !317)
!331 = !DILocation(line: 432, column: 31, scope: !317)
!332 = !DILocation(line: 433, column: 32, scope: !317)
!333 = !DILocation(line: 434, column: 30, scope: !317)
!334 = !DILocation(line: 435, column: 32, scope: !317)
!335 = !DILocation(line: 436, column: 29, scope: !317)
!336 = !DILocation(line: 437, column: 32, scope: !317)
!337 = !DILocation(line: 438, column: 35, scope: !317)
!338 = !DILocation(line: 439, column: 32, scope: !317)
!339 = !DILocation(line: 440, column: 30, scope: !317)
!340 = !DILocation(line: 441, column: 30, scope: !317)
!341 = !DILocation(line: 442, column: 29, scope: !317)
!342 = !DILocation(line: 443, column: 30, scope: !317)
!343 = !DILocation(line: 444, column: 31, scope: !317)
!344 = !DILocation(line: 445, column: 32, scope: !317)
!345 = !DILocation(line: 446, column: 36, scope: !317)
!346 = !DILocation(line: 447, column: 30, scope: !317)
!347 = !DILocation(line: 448, column: 31, scope: !317)
!348 = !DILocation(line: 449, column: 35, scope: !317)
!349 = !DILocation(line: 450, column: 34, scope: !317)
!350 = !DILocation(line: 451, column: 31, scope: !317)
!351 = !DILocation(line: 452, column: 31, scope: !317)
!352 = !DILocation(line: 453, column: 31, scope: !317)
!353 = !DILocation(line: 454, column: 32, scope: !317)
!354 = !DILocation(line: 455, column: 31, scope: !317)
!355 = !DILocation(line: 456, column: 33, scope: !317)
!356 = !DILocation(line: 457, column: 32, scope: !317)
