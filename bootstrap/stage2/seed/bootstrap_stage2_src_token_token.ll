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
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"test\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.45 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"self\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"type\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"where\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.49 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.50 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"blocking\00" }>
@.vstr.51 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c";\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"->\00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"=>\00" }>
@.vstr.64 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"...\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.71 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.74 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.76 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.77 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.79 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.80 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.81 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<<\00" }>
@.vstr.82 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">>\00" }>
@.vstr.83 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"??\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.85 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"..=\00" }>
@.vstr.86 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.87 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+%\00" }>
@.vstr.88 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-%\00" }>
@.vstr.89 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*%\00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+|\00" }>
@.vstr.91 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-|\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*|\00" }>
@.vstr.93 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.94 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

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

define i64 @TokenKind.KwTest() {
entry:
  ret i64 39, !dbg !15
}

define i64 @TokenKind.KwTrait() {
entry:
  ret i64 40, !dbg !15
}

define i64 @TokenKind.KwSelf() {
entry:
  ret i64 41, !dbg !15
}

define i64 @TokenKind.KwType() {
entry:
  ret i64 42, !dbg !15
}

define i64 @TokenKind.KwWhere() {
entry:
  ret i64 43, !dbg !15
}

define i64 @TokenKind.KwIo() {
entry:
  ret i64 44, !dbg !15
}

define i64 @TokenKind.KwAsync() {
entry:
  ret i64 45, !dbg !15
}

define i64 @TokenKind.KwBlocking() {
entry:
  ret i64 46, !dbg !15
}

define i64 @TokenKind.KwAlloc() {
entry:
  ret i64 47, !dbg !15
}

define i64 @TokenKind.LParen() {
entry:
  ret i64 48, !dbg !15
}

define i64 @TokenKind.RParen() {
entry:
  ret i64 49, !dbg !15
}

define i64 @TokenKind.LBrace() {
entry:
  ret i64 50, !dbg !15
}

define i64 @TokenKind.RBrace() {
entry:
  ret i64 51, !dbg !15
}

define i64 @TokenKind.LBracket() {
entry:
  ret i64 52, !dbg !15
}

define i64 @TokenKind.RBracket() {
entry:
  ret i64 53, !dbg !15
}

define i64 @TokenKind.Comma() {
entry:
  ret i64 54, !dbg !15
}

define i64 @TokenKind.Dot() {
entry:
  ret i64 55, !dbg !15
}

define i64 @TokenKind.Colon() {
entry:
  ret i64 56, !dbg !15
}

define i64 @TokenKind.Semicolon() {
entry:
  ret i64 57, !dbg !15
}

define i64 @TokenKind.Arrow() {
entry:
  ret i64 58, !dbg !15
}

define i64 @TokenKind.FatArrow() {
entry:
  ret i64 59, !dbg !15
}

define i64 @TokenKind.DotDotDot() {
entry:
  ret i64 60, !dbg !15
}

define i64 @TokenKind.Assign() {
entry:
  ret i64 61, !dbg !15
}

define i64 @TokenKind.Eq() {
entry:
  ret i64 62, !dbg !15
}

define i64 @TokenKind.NotEq() {
entry:
  ret i64 63, !dbg !15
}

define i64 @TokenKind.Lt() {
entry:
  ret i64 64, !dbg !15
}

define i64 @TokenKind.Gt() {
entry:
  ret i64 65, !dbg !15
}

define i64 @TokenKind.LtEq() {
entry:
  ret i64 66, !dbg !15
}

define i64 @TokenKind.GtEq() {
entry:
  ret i64 67, !dbg !15
}

define i64 @TokenKind.Plus() {
entry:
  ret i64 68, !dbg !15
}

define i64 @TokenKind.Minus() {
entry:
  ret i64 69, !dbg !15
}

define i64 @TokenKind.Star() {
entry:
  ret i64 70, !dbg !15
}

define i64 @TokenKind.Slash() {
entry:
  ret i64 71, !dbg !15
}

define i64 @TokenKind.Percent() {
entry:
  ret i64 72, !dbg !15
}

define i64 @TokenKind.Amp() {
entry:
  ret i64 73, !dbg !15
}

define i64 @TokenKind.Pipe() {
entry:
  ret i64 74, !dbg !15
}

define i64 @TokenKind.Caret() {
entry:
  ret i64 75, !dbg !15
}

define i64 @TokenKind.Tilde() {
entry:
  ret i64 76, !dbg !15
}

define i64 @TokenKind.Shl() {
entry:
  ret i64 77, !dbg !15
}

define i64 @TokenKind.Shr() {
entry:
  ret i64 78, !dbg !15
}

define i64 @TokenKind.PlusEq() {
entry:
  ret i64 79, !dbg !15
}

define i64 @TokenKind.MinusEq() {
entry:
  ret i64 80, !dbg !15
}

define i64 @TokenKind.StarEq() {
entry:
  ret i64 81, !dbg !15
}

define i64 @TokenKind.SlashEq() {
entry:
  ret i64 82, !dbg !15
}

define i64 @TokenKind.PercentEq() {
entry:
  ret i64 83, !dbg !15
}

define i64 @TokenKind.AmpEq() {
entry:
  ret i64 84, !dbg !15
}

define i64 @TokenKind.PipeEq() {
entry:
  ret i64 85, !dbg !15
}

define i64 @TokenKind.CaretEq() {
entry:
  ret i64 86, !dbg !15
}

define i64 @TokenKind.ShlEq() {
entry:
  ret i64 87, !dbg !15
}

define i64 @TokenKind.ShrEq() {
entry:
  ret i64 88, !dbg !15
}

define i64 @TokenKind.Question2() {
entry:
  ret i64 89, !dbg !15
}

define i64 @TokenKind.DotDot() {
entry:
  ret i64 90, !dbg !15
}

define i64 @TokenKind.DotDotEq() {
entry:
  ret i64 91, !dbg !15
}

define i64 @TokenKind.At() {
entry:
  ret i64 92, !dbg !15
}

define i64 @TokenKind.PlusPercent() {
entry:
  ret i64 93, !dbg !15
}

define i64 @TokenKind.MinusPercent() {
entry:
  ret i64 94, !dbg !15
}

define i64 @TokenKind.StarPercent() {
entry:
  ret i64 95, !dbg !15
}

define i64 @TokenKind.PlusPipe() {
entry:
  ret i64 96, !dbg !15
}

define i64 @TokenKind.MinusPipe() {
entry:
  ret i64 97, !dbg !15
}

define i64 @TokenKind.StarPipe() {
entry:
  ret i64 98, !dbg !15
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
  %name1 = load ptr, ptr %name, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !61
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %call = call i64 @strlen(ptr %a.ptr), !dbg !61
  %len = alloca i64, align 8, !dbg !61
  store i64 %call, ptr %len, align 8, !dbg !61
    #dbg_declare(ptr %len, !22, !DIExpression(), !62)
  %eq = icmp eq i64 %call, 2, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  %name2 = load ptr, ptr %name, align 8, !dbg !63
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !63
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !63
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !63
  %c0 = alloca i64, align 8, !dbg !63
  store i64 %call5, ptr %c0, align 8, !dbg !63
    #dbg_declare(ptr %c0, !24, !DIExpression(), !64)
  %name6 = load ptr, ptr %name, align 8, !dbg !65
  %v.i647 = ptrtoint ptr %name6 to i64, !dbg !65
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !65
  %call9 = call i64 @byte_at(ptr %a.ptr8, i64 1), !dbg !65
  %c1 = alloca i64, align 8, !dbg !65
  store i64 %call9, ptr %c1, align 8, !dbg !65
    #dbg_declare(ptr %c1, !25, !DIExpression(), !66)
  %eq10 = icmp eq i64 %call5, 102, !dbg !65
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !65
  %and.l = trunc i64 %eq.i6411 to i1, !dbg !65
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else, %merge56
  %ifval = phi i64 [ 0, %merge56 ], [ 0, %else ], !dbg !67
  %eq57 = icmp eq i64 %call, 3, !dbg !67
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !67
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !67
  br i1 %cond59, label %then60, label %else61, !dbg !67

and.rhs:                                          ; preds = %then
  %eq12 = icmp eq i64 %call9, 110, !dbg !65
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !65
  %and.r = trunc i64 %eq.i6413 to i1, !dbg !65
  br label %and.merge, !dbg !65

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %eq.i6413, %and.rhs ], !dbg !65
  %cond14 = trunc i64 %and to i1, !dbg !65
  br i1 %cond14, label %then15, label %else16, !dbg !65

then15:                                           ; preds = %and.merge
  ret i64 10, !dbg !68

else16:                                           ; preds = %and.merge
  br label %merge17, !dbg !68

merge17:                                          ; preds = %else16
  %eq18 = icmp eq i64 %call5, 105, !dbg !68
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !68
  %and.l20 = trunc i64 %eq.i6419 to i1, !dbg !68
  br i1 %and.l20, label %and.rhs21, label %and.merge22, !dbg !68

and.rhs21:                                        ; preds = %merge17
  %eq23 = icmp eq i64 %call9, 102, !dbg !68
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !68
  %and.r25 = trunc i64 %eq.i6424 to i1, !dbg !68
  br label %and.merge22, !dbg !68

and.merge22:                                      ; preds = %and.rhs21, %merge17
  %and26 = phi i64 [ 0, %merge17 ], [ %eq.i6424, %and.rhs21 ], !dbg !68
  %cond27 = trunc i64 %and26 to i1, !dbg !68
  br i1 %cond27, label %then28, label %else29, !dbg !68

then28:                                           ; preds = %and.merge22
  ret i64 20, !dbg !69

else29:                                           ; preds = %and.merge22
  br label %merge30, !dbg !69

merge30:                                          ; preds = %else29
  %eq31 = icmp eq i64 %call5, 105, !dbg !69
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !69
  %and.l33 = trunc i64 %eq.i6432 to i1, !dbg !69
  br i1 %and.l33, label %and.rhs34, label %and.merge35, !dbg !69

and.rhs34:                                        ; preds = %merge30
  %eq36 = icmp eq i64 %call9, 110, !dbg !69
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !69
  %and.r38 = trunc i64 %eq.i6437 to i1, !dbg !69
  br label %and.merge35, !dbg !69

and.merge35:                                      ; preds = %and.rhs34, %merge30
  %and39 = phi i64 [ 0, %merge30 ], [ %eq.i6437, %and.rhs34 ], !dbg !69
  %cond40 = trunc i64 %and39 to i1, !dbg !69
  br i1 %cond40, label %then41, label %else42, !dbg !69

then41:                                           ; preds = %and.merge35
  ret i64 25, !dbg !70

else42:                                           ; preds = %and.merge35
  br label %merge43, !dbg !70

merge43:                                          ; preds = %else42
  %eq44 = icmp eq i64 %call5, 111, !dbg !70
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !70
  %and.l46 = trunc i64 %eq.i6445 to i1, !dbg !70
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !70

and.rhs47:                                        ; preds = %merge43
  %eq49 = icmp eq i64 %call9, 114, !dbg !70
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !70
  %and.r51 = trunc i64 %eq.i6450 to i1, !dbg !70
  br label %and.merge48, !dbg !70

and.merge48:                                      ; preds = %and.rhs47, %merge43
  %and52 = phi i64 [ 0, %merge43 ], [ %eq.i6450, %and.rhs47 ], !dbg !70
  %cond53 = trunc i64 %and52 to i1, !dbg !70
  br i1 %cond53, label %then54, label %else55, !dbg !70

then54:                                           ; preds = %and.merge48
  ret i64 31, !dbg !67

else55:                                           ; preds = %and.merge48
  br label %merge56, !dbg !67

merge56:                                          ; preds = %else55
  br label %merge, !dbg !67

then60:                                           ; preds = %merge
  %name63 = load ptr, ptr %name, align 8, !dbg !71
  %v.i6464 = ptrtoint ptr %name63 to i64, !dbg !71
  %a.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !71
  %call66 = call i64 @byte_at(ptr %a.ptr65, i64 0), !dbg !71
  %c067 = alloca i64, align 8, !dbg !71
  store i64 %call66, ptr %c067, align 8, !dbg !71
    #dbg_declare(ptr %c067, !26, !DIExpression(), !72)
  %name68 = load ptr, ptr %name, align 8, !dbg !73
  %v.i6469 = ptrtoint ptr %name68 to i64, !dbg !73
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !73
  %call71 = call i64 @byte_at(ptr %a.ptr70, i64 1), !dbg !73
  %c172 = alloca i64, align 8, !dbg !73
  store i64 %call71, ptr %c172, align 8, !dbg !73
    #dbg_declare(ptr %c172, !27, !DIExpression(), !74)
  %name73 = load ptr, ptr %name, align 8, !dbg !75
  %v.i6474 = ptrtoint ptr %name73 to i64, !dbg !75
  %a.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !75
  %call76 = call i64 @byte_at(ptr %a.ptr75, i64 2), !dbg !75
  %c2 = alloca i64, align 8, !dbg !75
  store i64 %call76, ptr %c2, align 8, !dbg !75
    #dbg_declare(ptr %c2, !28, !DIExpression(), !76)
  %eq77 = icmp eq i64 %call66, 118, !dbg !75
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !75
  %and.l79 = trunc i64 %eq.i6478 to i1, !dbg !75
  br i1 %and.l79, label %and.rhs80, label %and.merge81, !dbg !75

else61:                                           ; preds = %merge
  br label %merge62, !dbg !77

merge62:                                          ; preds = %else61, %merge216
  %ifval217 = phi i64 [ 0, %merge216 ], [ 0, %else61 ], !dbg !77
  %eq218 = icmp eq i64 %call, 4, !dbg !77
  %eq.i64219 = zext i1 %eq218 to i64, !dbg !77
  %cond220 = trunc i64 %eq.i64219 to i1, !dbg !77
  br i1 %cond220, label %then221, label %else222, !dbg !77

and.rhs80:                                        ; preds = %then60
  %eq82 = icmp eq i64 %call71, 97, !dbg !75
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !75
  %and.r84 = trunc i64 %eq.i6483 to i1, !dbg !75
  br label %and.merge81, !dbg !75

and.merge81:                                      ; preds = %and.rhs80, %then60
  %and85 = phi i64 [ 0, %then60 ], [ %eq.i6483, %and.rhs80 ], !dbg !75
  %and.l86 = trunc i64 %and85 to i1, !dbg !75
  br i1 %and.l86, label %and.rhs87, label %and.merge88, !dbg !75

and.rhs87:                                        ; preds = %and.merge81
  %eq89 = icmp eq i64 %call76, 114, !dbg !75
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !75
  %and.r91 = trunc i64 %eq.i6490 to i1, !dbg !75
  br label %and.merge88, !dbg !75

and.merge88:                                      ; preds = %and.rhs87, %and.merge81
  %and92 = phi i64 [ 0, %and.merge81 ], [ %eq.i6490, %and.rhs87 ], !dbg !75
  %cond93 = trunc i64 %and92 to i1, !dbg !75
  br i1 %cond93, label %then94, label %else95, !dbg !75

then94:                                           ; preds = %and.merge88
  ret i64 12, !dbg !78

else95:                                           ; preds = %and.merge88
  br label %merge96, !dbg !78

merge96:                                          ; preds = %else95
  %eq97 = icmp eq i64 %call66, 112, !dbg !78
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !78
  %and.l99 = trunc i64 %eq.i6498 to i1, !dbg !78
  br i1 %and.l99, label %and.rhs100, label %and.merge101, !dbg !78

and.rhs100:                                       ; preds = %merge96
  %eq102 = icmp eq i64 %call71, 117, !dbg !78
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !78
  %and.r104 = trunc i64 %eq.i64103 to i1, !dbg !78
  br label %and.merge101, !dbg !78

and.merge101:                                     ; preds = %and.rhs100, %merge96
  %and105 = phi i64 [ 0, %merge96 ], [ %eq.i64103, %and.rhs100 ], !dbg !78
  %and.l106 = trunc i64 %and105 to i1, !dbg !78
  br i1 %and.l106, label %and.rhs107, label %and.merge108, !dbg !78

and.rhs107:                                       ; preds = %and.merge101
  %eq109 = icmp eq i64 %call76, 98, !dbg !78
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !78
  %and.r111 = trunc i64 %eq.i64110 to i1, !dbg !78
  br label %and.merge108, !dbg !78

and.merge108:                                     ; preds = %and.rhs107, %and.merge101
  %and112 = phi i64 [ 0, %and.merge101 ], [ %eq.i64110, %and.rhs107 ], !dbg !78
  %cond113 = trunc i64 %and112 to i1, !dbg !78
  br i1 %cond113, label %then114, label %else115, !dbg !78

then114:                                          ; preds = %and.merge108
  ret i64 18, !dbg !79

else115:                                          ; preds = %and.merge108
  br label %merge116, !dbg !79

merge116:                                         ; preds = %else115
  %eq117 = icmp eq i64 %call66, 117, !dbg !79
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !79
  %and.l119 = trunc i64 %eq.i64118 to i1, !dbg !79
  br i1 %and.l119, label %and.rhs120, label %and.merge121, !dbg !79

and.rhs120:                                       ; preds = %merge116
  %eq122 = icmp eq i64 %call71, 115, !dbg !79
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !79
  %and.r124 = trunc i64 %eq.i64123 to i1, !dbg !79
  br label %and.merge121, !dbg !79

and.merge121:                                     ; preds = %and.rhs120, %merge116
  %and125 = phi i64 [ 0, %merge116 ], [ %eq.i64123, %and.rhs120 ], !dbg !79
  %and.l126 = trunc i64 %and125 to i1, !dbg !79
  br i1 %and.l126, label %and.rhs127, label %and.merge128, !dbg !79

and.rhs127:                                       ; preds = %and.merge121
  %eq129 = icmp eq i64 %call76, 101, !dbg !79
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !79
  %and.r131 = trunc i64 %eq.i64130 to i1, !dbg !79
  br label %and.merge128, !dbg !79

and.merge128:                                     ; preds = %and.rhs127, %and.merge121
  %and132 = phi i64 [ 0, %and.merge121 ], [ %eq.i64130, %and.rhs127 ], !dbg !79
  %cond133 = trunc i64 %and132 to i1, !dbg !79
  br i1 %cond133, label %then134, label %else135, !dbg !79

then134:                                          ; preds = %and.merge128
  ret i64 29, !dbg !80

else135:                                          ; preds = %and.merge128
  br label %merge136, !dbg !80

merge136:                                         ; preds = %else135
  %eq137 = icmp eq i64 %call66, 97, !dbg !80
  %eq.i64138 = zext i1 %eq137 to i64, !dbg !80
  %and.l139 = trunc i64 %eq.i64138 to i1, !dbg !80
  br i1 %and.l139, label %and.rhs140, label %and.merge141, !dbg !80

and.rhs140:                                       ; preds = %merge136
  %eq142 = icmp eq i64 %call71, 110, !dbg !80
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !80
  %and.r144 = trunc i64 %eq.i64143 to i1, !dbg !80
  br label %and.merge141, !dbg !80

and.merge141:                                     ; preds = %and.rhs140, %merge136
  %and145 = phi i64 [ 0, %merge136 ], [ %eq.i64143, %and.rhs140 ], !dbg !80
  %and.l146 = trunc i64 %and145 to i1, !dbg !80
  br i1 %and.l146, label %and.rhs147, label %and.merge148, !dbg !80

and.rhs147:                                       ; preds = %and.merge141
  %eq149 = icmp eq i64 %call76, 100, !dbg !80
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !80
  %and.r151 = trunc i64 %eq.i64150 to i1, !dbg !80
  br label %and.merge148, !dbg !80

and.merge148:                                     ; preds = %and.rhs147, %and.merge141
  %and152 = phi i64 [ 0, %and.merge141 ], [ %eq.i64150, %and.rhs147 ], !dbg !80
  %cond153 = trunc i64 %and152 to i1, !dbg !80
  br i1 %cond153, label %then154, label %else155, !dbg !80

then154:                                          ; preds = %and.merge148
  ret i64 30, !dbg !81

else155:                                          ; preds = %and.merge148
  br label %merge156, !dbg !81

merge156:                                         ; preds = %else155
  %eq157 = icmp eq i64 %call66, 110, !dbg !81
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !81
  %and.l159 = trunc i64 %eq.i64158 to i1, !dbg !81
  br i1 %and.l159, label %and.rhs160, label %and.merge161, !dbg !81

and.rhs160:                                       ; preds = %merge156
  %eq162 = icmp eq i64 %call71, 111, !dbg !81
  %eq.i64163 = zext i1 %eq162 to i64, !dbg !81
  %and.r164 = trunc i64 %eq.i64163 to i1, !dbg !81
  br label %and.merge161, !dbg !81

and.merge161:                                     ; preds = %and.rhs160, %merge156
  %and165 = phi i64 [ 0, %merge156 ], [ %eq.i64163, %and.rhs160 ], !dbg !81
  %and.l166 = trunc i64 %and165 to i1, !dbg !81
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !81

and.rhs167:                                       ; preds = %and.merge161
  %eq169 = icmp eq i64 %call76, 116, !dbg !81
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !81
  %and.r171 = trunc i64 %eq.i64170 to i1, !dbg !81
  br label %and.merge168, !dbg !81

and.merge168:                                     ; preds = %and.rhs167, %and.merge161
  %and172 = phi i64 [ 0, %and.merge161 ], [ %eq.i64170, %and.rhs167 ], !dbg !81
  %cond173 = trunc i64 %and172 to i1, !dbg !81
  br i1 %cond173, label %then174, label %else175, !dbg !81

then174:                                          ; preds = %and.merge168
  ret i64 32, !dbg !82

else175:                                          ; preds = %and.merge168
  br label %merge176, !dbg !82

merge176:                                         ; preds = %else175
  %eq177 = icmp eq i64 %call66, 109, !dbg !82
  %eq.i64178 = zext i1 %eq177 to i64, !dbg !82
  %and.l179 = trunc i64 %eq.i64178 to i1, !dbg !82
  br i1 %and.l179, label %and.rhs180, label %and.merge181, !dbg !82

and.rhs180:                                       ; preds = %merge176
  %eq182 = icmp eq i64 %call71, 117, !dbg !82
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !82
  %and.r184 = trunc i64 %eq.i64183 to i1, !dbg !82
  br label %and.merge181, !dbg !82

and.merge181:                                     ; preds = %and.rhs180, %merge176
  %and185 = phi i64 [ 0, %merge176 ], [ %eq.i64183, %and.rhs180 ], !dbg !82
  %and.l186 = trunc i64 %and185 to i1, !dbg !82
  br i1 %and.l186, label %and.rhs187, label %and.merge188, !dbg !82

and.rhs187:                                       ; preds = %and.merge181
  %eq189 = icmp eq i64 %call76, 116, !dbg !82
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !82
  %and.r191 = trunc i64 %eq.i64190 to i1, !dbg !82
  br label %and.merge188, !dbg !82

and.merge188:                                     ; preds = %and.rhs187, %and.merge181
  %and192 = phi i64 [ 0, %and.merge181 ], [ %eq.i64190, %and.rhs187 ], !dbg !82
  %cond193 = trunc i64 %and192 to i1, !dbg !82
  br i1 %cond193, label %then194, label %else195, !dbg !82

then194:                                          ; preds = %and.merge188
  ret i64 36, !dbg !83

else195:                                          ; preds = %and.merge188
  br label %merge196, !dbg !83

merge196:                                         ; preds = %else195
  %eq197 = icmp eq i64 %call66, 102, !dbg !83
  %eq.i64198 = zext i1 %eq197 to i64, !dbg !83
  %and.l199 = trunc i64 %eq.i64198 to i1, !dbg !83
  br i1 %and.l199, label %and.rhs200, label %and.merge201, !dbg !83

and.rhs200:                                       ; preds = %merge196
  %eq202 = icmp eq i64 %call71, 111, !dbg !83
  %eq.i64203 = zext i1 %eq202 to i64, !dbg !83
  %and.r204 = trunc i64 %eq.i64203 to i1, !dbg !83
  br label %and.merge201, !dbg !83

and.merge201:                                     ; preds = %and.rhs200, %merge196
  %and205 = phi i64 [ 0, %merge196 ], [ %eq.i64203, %and.rhs200 ], !dbg !83
  %and.l206 = trunc i64 %and205 to i1, !dbg !83
  br i1 %and.l206, label %and.rhs207, label %and.merge208, !dbg !83

and.rhs207:                                       ; preds = %and.merge201
  %eq209 = icmp eq i64 %call76, 114, !dbg !83
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !83
  %and.r211 = trunc i64 %eq.i64210 to i1, !dbg !83
  br label %and.merge208, !dbg !83

and.merge208:                                     ; preds = %and.rhs207, %and.merge201
  %and212 = phi i64 [ 0, %and.merge201 ], [ %eq.i64210, %and.rhs207 ], !dbg !83
  %cond213 = trunc i64 %and212 to i1, !dbg !83
  br i1 %cond213, label %then214, label %else215, !dbg !83

then214:                                          ; preds = %and.merge208
  ret i64 23, !dbg !77

else215:                                          ; preds = %and.merge208
  br label %merge216, !dbg !77

merge216:                                         ; preds = %else215
  br label %merge62, !dbg !77

then221:                                          ; preds = %merge62
  %name224 = load ptr, ptr %name, align 8, !dbg !84
  %v.i64225 = ptrtoint ptr %name224 to i64, !dbg !84
  %a.ptr226 = inttoptr i64 %v.i64225 to ptr, !dbg !84
  %call227 = call i64 @byte_at(ptr %a.ptr226, i64 0), !dbg !84
  %c0228 = alloca i64, align 8, !dbg !84
  store i64 %call227, ptr %c0228, align 8, !dbg !84
    #dbg_declare(ptr %c0228, !29, !DIExpression(), !85)
  %name229 = load ptr, ptr %name, align 8, !dbg !86
  %v.i64230 = ptrtoint ptr %name229 to i64, !dbg !86
  %a.ptr231 = inttoptr i64 %v.i64230 to ptr, !dbg !86
  %call232 = call i64 @byte_at(ptr %a.ptr231, i64 1), !dbg !86
  %c1233 = alloca i64, align 8, !dbg !86
  store i64 %call232, ptr %c1233, align 8, !dbg !86
    #dbg_declare(ptr %c1233, !30, !DIExpression(), !87)
  %name234 = load ptr, ptr %name, align 8, !dbg !88
  %v.i64235 = ptrtoint ptr %name234 to i64, !dbg !88
  %a.ptr236 = inttoptr i64 %v.i64235 to ptr, !dbg !88
  %call237 = call i64 @byte_at(ptr %a.ptr236, i64 2), !dbg !88
  %c2238 = alloca i64, align 8, !dbg !88
  store i64 %call237, ptr %c2238, align 8, !dbg !88
    #dbg_declare(ptr %c2238, !31, !DIExpression(), !89)
  %name239 = load ptr, ptr %name, align 8, !dbg !90
  %v.i64240 = ptrtoint ptr %name239 to i64, !dbg !90
  %a.ptr241 = inttoptr i64 %v.i64240 to ptr, !dbg !90
  %call242 = call i64 @byte_at(ptr %a.ptr241, i64 3), !dbg !90
  %c3 = alloca i64, align 8, !dbg !90
  store i64 %call242, ptr %c3, align 8, !dbg !90
    #dbg_declare(ptr %c3, !32, !DIExpression(), !91)
  %eq243 = icmp eq i64 %call227, 101, !dbg !90
  %eq.i64244 = zext i1 %eq243 to i64, !dbg !90
  %and.l245 = trunc i64 %eq.i64244 to i1, !dbg !90
  br i1 %and.l245, label %and.rhs246, label %and.merge247, !dbg !90

else222:                                          ; preds = %merge62
  br label %merge223, !dbg !92

merge223:                                         ; preds = %else222, %merge458
  %ifval459 = phi i64 [ 0, %merge458 ], [ 0, %else222 ], !dbg !92
  %eq460 = icmp eq i64 %call, 5, !dbg !92
  %eq.i64461 = zext i1 %eq460 to i64, !dbg !92
  %cond462 = trunc i64 %eq.i64461 to i1, !dbg !92
  br i1 %cond462, label %then463, label %else464, !dbg !92

and.rhs246:                                       ; preds = %then221
  %eq248 = icmp eq i64 %call232, 108, !dbg !90
  %eq.i64249 = zext i1 %eq248 to i64, !dbg !90
  %and.r250 = trunc i64 %eq.i64249 to i1, !dbg !90
  br label %and.merge247, !dbg !90

and.merge247:                                     ; preds = %and.rhs246, %then221
  %and251 = phi i64 [ 0, %then221 ], [ %eq.i64249, %and.rhs246 ], !dbg !90
  %and.l252 = trunc i64 %and251 to i1, !dbg !90
  br i1 %and.l252, label %and.rhs253, label %and.merge254, !dbg !90

and.rhs253:                                       ; preds = %and.merge247
  %eq255 = icmp eq i64 %call237, 115, !dbg !90
  %eq.i64256 = zext i1 %eq255 to i64, !dbg !90
  %and.r257 = trunc i64 %eq.i64256 to i1, !dbg !90
  br label %and.merge254, !dbg !90

and.merge254:                                     ; preds = %and.rhs253, %and.merge247
  %and258 = phi i64 [ 0, %and.merge247 ], [ %eq.i64256, %and.rhs253 ], !dbg !90
  %and.l259 = trunc i64 %and258 to i1, !dbg !90
  br i1 %and.l259, label %and.rhs260, label %and.merge261, !dbg !90

and.rhs260:                                       ; preds = %and.merge254
  %eq262 = icmp eq i64 %call242, 101, !dbg !90
  %eq.i64263 = zext i1 %eq262 to i64, !dbg !90
  %and.r264 = trunc i64 %eq.i64263 to i1, !dbg !90
  br label %and.merge261, !dbg !90

and.merge261:                                     ; preds = %and.rhs260, %and.merge254
  %and265 = phi i64 [ 0, %and.merge254 ], [ %eq.i64263, %and.rhs260 ], !dbg !90
  %cond266 = trunc i64 %and265 to i1, !dbg !90
  br i1 %cond266, label %then267, label %else268, !dbg !90

then267:                                          ; preds = %and.merge261
  ret i64 21, !dbg !93

else268:                                          ; preds = %and.merge261
  br label %merge269, !dbg !93

merge269:                                         ; preds = %else268
  %eq270 = icmp eq i64 %call227, 101, !dbg !93
  %eq.i64271 = zext i1 %eq270 to i64, !dbg !93
  %and.l272 = trunc i64 %eq.i64271 to i1, !dbg !93
  br i1 %and.l272, label %and.rhs273, label %and.merge274, !dbg !93

and.rhs273:                                       ; preds = %merge269
  %eq275 = icmp eq i64 %call232, 110, !dbg !93
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !93
  %and.r277 = trunc i64 %eq.i64276 to i1, !dbg !93
  br label %and.merge274, !dbg !93

and.merge274:                                     ; preds = %and.rhs273, %merge269
  %and278 = phi i64 [ 0, %merge269 ], [ %eq.i64276, %and.rhs273 ], !dbg !93
  %and.l279 = trunc i64 %and278 to i1, !dbg !93
  br i1 %and.l279, label %and.rhs280, label %and.merge281, !dbg !93

and.rhs280:                                       ; preds = %and.merge274
  %eq282 = icmp eq i64 %call237, 117, !dbg !93
  %eq.i64283 = zext i1 %eq282 to i64, !dbg !93
  %and.r284 = trunc i64 %eq.i64283 to i1, !dbg !93
  br label %and.merge281, !dbg !93

and.merge281:                                     ; preds = %and.rhs280, %and.merge274
  %and285 = phi i64 [ 0, %and.merge274 ], [ %eq.i64283, %and.rhs280 ], !dbg !93
  %and.l286 = trunc i64 %and285 to i1, !dbg !93
  br i1 %and.l286, label %and.rhs287, label %and.merge288, !dbg !93

and.rhs287:                                       ; preds = %and.merge281
  %eq289 = icmp eq i64 %call242, 109, !dbg !93
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !93
  %and.r291 = trunc i64 %eq.i64290 to i1, !dbg !93
  br label %and.merge288, !dbg !93

and.merge288:                                     ; preds = %and.rhs287, %and.merge281
  %and292 = phi i64 [ 0, %and.merge281 ], [ %eq.i64290, %and.rhs287 ], !dbg !93
  %cond293 = trunc i64 %and292 to i1, !dbg !93
  br i1 %cond293, label %then294, label %else295, !dbg !93

then294:                                          ; preds = %and.merge288
  ret i64 14, !dbg !94

else295:                                          ; preds = %and.merge288
  br label %merge296, !dbg !94

merge296:                                         ; preds = %else295
  %eq297 = icmp eq i64 %call227, 116, !dbg !94
  %eq.i64298 = zext i1 %eq297 to i64, !dbg !94
  %and.l299 = trunc i64 %eq.i64298 to i1, !dbg !94
  br i1 %and.l299, label %and.rhs300, label %and.merge301, !dbg !94

and.rhs300:                                       ; preds = %merge296
  %eq302 = icmp eq i64 %call232, 114, !dbg !94
  %eq.i64303 = zext i1 %eq302 to i64, !dbg !94
  %and.r304 = trunc i64 %eq.i64303 to i1, !dbg !94
  br label %and.merge301, !dbg !94

and.merge301:                                     ; preds = %and.rhs300, %merge296
  %and305 = phi i64 [ 0, %merge296 ], [ %eq.i64303, %and.rhs300 ], !dbg !94
  %and.l306 = trunc i64 %and305 to i1, !dbg !94
  br i1 %and.l306, label %and.rhs307, label %and.merge308, !dbg !94

and.rhs307:                                       ; preds = %and.merge301
  %eq309 = icmp eq i64 %call237, 117, !dbg !94
  %eq.i64310 = zext i1 %eq309 to i64, !dbg !94
  %and.r311 = trunc i64 %eq.i64310 to i1, !dbg !94
  br label %and.merge308, !dbg !94

and.merge308:                                     ; preds = %and.rhs307, %and.merge301
  %and312 = phi i64 [ 0, %and.merge301 ], [ %eq.i64310, %and.rhs307 ], !dbg !94
  %and.l313 = trunc i64 %and312 to i1, !dbg !94
  br i1 %and.l313, label %and.rhs314, label %and.merge315, !dbg !94

and.rhs314:                                       ; preds = %and.merge308
  %eq316 = icmp eq i64 %call242, 101, !dbg !94
  %eq.i64317 = zext i1 %eq316 to i64, !dbg !94
  %and.r318 = trunc i64 %eq.i64317 to i1, !dbg !94
  br label %and.merge315, !dbg !94

and.merge315:                                     ; preds = %and.rhs314, %and.merge308
  %and319 = phi i64 [ 0, %and.merge308 ], [ %eq.i64317, %and.rhs314 ], !dbg !94
  %cond320 = trunc i64 %and319 to i1, !dbg !94
  br i1 %cond320, label %then321, label %else322, !dbg !94

then321:                                          ; preds = %and.merge315
  ret i64 33, !dbg !95

else322:                                          ; preds = %and.merge315
  br label %merge323, !dbg !95

merge323:                                         ; preds = %else322
  %eq324 = icmp eq i64 %call227, 115, !dbg !95
  %eq.i64325 = zext i1 %eq324 to i64, !dbg !95
  %and.l326 = trunc i64 %eq.i64325 to i1, !dbg !95
  br i1 %and.l326, label %and.rhs327, label %and.merge328, !dbg !95

and.rhs327:                                       ; preds = %merge323
  %eq329 = icmp eq i64 %call232, 101, !dbg !95
  %eq.i64330 = zext i1 %eq329 to i64, !dbg !95
  %and.r331 = trunc i64 %eq.i64330 to i1, !dbg !95
  br label %and.merge328, !dbg !95

and.merge328:                                     ; preds = %and.rhs327, %merge323
  %and332 = phi i64 [ 0, %merge323 ], [ %eq.i64330, %and.rhs327 ], !dbg !95
  %and.l333 = trunc i64 %and332 to i1, !dbg !95
  br i1 %and.l333, label %and.rhs334, label %and.merge335, !dbg !95

and.rhs334:                                       ; preds = %and.merge328
  %eq336 = icmp eq i64 %call237, 108, !dbg !95
  %eq.i64337 = zext i1 %eq336 to i64, !dbg !95
  %and.r338 = trunc i64 %eq.i64337 to i1, !dbg !95
  br label %and.merge335, !dbg !95

and.merge335:                                     ; preds = %and.rhs334, %and.merge328
  %and339 = phi i64 [ 0, %and.merge328 ], [ %eq.i64337, %and.rhs334 ], !dbg !95
  %and.l340 = trunc i64 %and339 to i1, !dbg !95
  br i1 %and.l340, label %and.rhs341, label %and.merge342, !dbg !95

and.rhs341:                                       ; preds = %and.merge335
  %eq343 = icmp eq i64 %call242, 102, !dbg !95
  %eq.i64344 = zext i1 %eq343 to i64, !dbg !95
  %and.r345 = trunc i64 %eq.i64344 to i1, !dbg !95
  br label %and.merge342, !dbg !95

and.merge342:                                     ; preds = %and.rhs341, %and.merge335
  %and346 = phi i64 [ 0, %and.merge335 ], [ %eq.i64344, %and.rhs341 ], !dbg !95
  %cond347 = trunc i64 %and346 to i1, !dbg !95
  br i1 %cond347, label %then348, label %else349, !dbg !95

then348:                                          ; preds = %and.merge342
  ret i64 41, !dbg !96

else349:                                          ; preds = %and.merge342
  br label %merge350, !dbg !96

merge350:                                         ; preds = %else349
  %eq351 = icmp eq i64 %call227, 116, !dbg !96
  %eq.i64352 = zext i1 %eq351 to i64, !dbg !96
  %and.l353 = trunc i64 %eq.i64352 to i1, !dbg !96
  br i1 %and.l353, label %and.rhs354, label %and.merge355, !dbg !96

and.rhs354:                                       ; preds = %merge350
  %eq356 = icmp eq i64 %call232, 101, !dbg !96
  %eq.i64357 = zext i1 %eq356 to i64, !dbg !96
  %and.r358 = trunc i64 %eq.i64357 to i1, !dbg !96
  br label %and.merge355, !dbg !96

and.merge355:                                     ; preds = %and.rhs354, %merge350
  %and359 = phi i64 [ 0, %merge350 ], [ %eq.i64357, %and.rhs354 ], !dbg !96
  %and.l360 = trunc i64 %and359 to i1, !dbg !96
  br i1 %and.l360, label %and.rhs361, label %and.merge362, !dbg !96

and.rhs361:                                       ; preds = %and.merge355
  %eq363 = icmp eq i64 %call237, 115, !dbg !96
  %eq.i64364 = zext i1 %eq363 to i64, !dbg !96
  %and.r365 = trunc i64 %eq.i64364 to i1, !dbg !96
  br label %and.merge362, !dbg !96

and.merge362:                                     ; preds = %and.rhs361, %and.merge355
  %and366 = phi i64 [ 0, %and.merge355 ], [ %eq.i64364, %and.rhs361 ], !dbg !96
  %and.l367 = trunc i64 %and366 to i1, !dbg !96
  br i1 %and.l367, label %and.rhs368, label %and.merge369, !dbg !96

and.rhs368:                                       ; preds = %and.merge362
  %eq370 = icmp eq i64 %call242, 116, !dbg !96
  %eq.i64371 = zext i1 %eq370 to i64, !dbg !96
  %and.r372 = trunc i64 %eq.i64371 to i1, !dbg !96
  br label %and.merge369, !dbg !96

and.merge369:                                     ; preds = %and.rhs368, %and.merge362
  %and373 = phi i64 [ 0, %and.merge362 ], [ %eq.i64371, %and.rhs368 ], !dbg !96
  %cond374 = trunc i64 %and373 to i1, !dbg !96
  br i1 %cond374, label %then375, label %else376, !dbg !96

then375:                                          ; preds = %and.merge369
  ret i64 39, !dbg !97

else376:                                          ; preds = %and.merge369
  br label %merge377, !dbg !97

merge377:                                         ; preds = %else376
  %eq378 = icmp eq i64 %call227, 116, !dbg !97
  %eq.i64379 = zext i1 %eq378 to i64, !dbg !97
  %and.l380 = trunc i64 %eq.i64379 to i1, !dbg !97
  br i1 %and.l380, label %and.rhs381, label %and.merge382, !dbg !97

and.rhs381:                                       ; preds = %merge377
  %eq383 = icmp eq i64 %call232, 121, !dbg !97
  %eq.i64384 = zext i1 %eq383 to i64, !dbg !97
  %and.r385 = trunc i64 %eq.i64384 to i1, !dbg !97
  br label %and.merge382, !dbg !97

and.merge382:                                     ; preds = %and.rhs381, %merge377
  %and386 = phi i64 [ 0, %merge377 ], [ %eq.i64384, %and.rhs381 ], !dbg !97
  %and.l387 = trunc i64 %and386 to i1, !dbg !97
  br i1 %and.l387, label %and.rhs388, label %and.merge389, !dbg !97

and.rhs388:                                       ; preds = %and.merge382
  %eq390 = icmp eq i64 %call237, 112, !dbg !97
  %eq.i64391 = zext i1 %eq390 to i64, !dbg !97
  %and.r392 = trunc i64 %eq.i64391 to i1, !dbg !97
  br label %and.merge389, !dbg !97

and.merge389:                                     ; preds = %and.rhs388, %and.merge382
  %and393 = phi i64 [ 0, %and.merge382 ], [ %eq.i64391, %and.rhs388 ], !dbg !97
  %and.l394 = trunc i64 %and393 to i1, !dbg !97
  br i1 %and.l394, label %and.rhs395, label %and.merge396, !dbg !97

and.rhs395:                                       ; preds = %and.merge389
  %eq397 = icmp eq i64 %call242, 101, !dbg !97
  %eq.i64398 = zext i1 %eq397 to i64, !dbg !97
  %and.r399 = trunc i64 %eq.i64398 to i1, !dbg !97
  br label %and.merge396, !dbg !97

and.merge396:                                     ; preds = %and.rhs395, %and.merge389
  %and400 = phi i64 [ 0, %and.merge389 ], [ %eq.i64398, %and.rhs395 ], !dbg !97
  %cond401 = trunc i64 %and400 to i1, !dbg !97
  br i1 %cond401, label %then402, label %else403, !dbg !97

then402:                                          ; preds = %and.merge396
  ret i64 42, !dbg !98

else403:                                          ; preds = %and.merge396
  br label %merge404, !dbg !98

merge404:                                         ; preds = %else403
  %eq405 = icmp eq i64 %call227, 105, !dbg !98
  %eq.i64406 = zext i1 %eq405 to i64, !dbg !98
  %and.l407 = trunc i64 %eq.i64406 to i1, !dbg !98
  br i1 %and.l407, label %and.rhs408, label %and.merge409, !dbg !98

and.rhs408:                                       ; preds = %merge404
  %eq410 = icmp eq i64 %call232, 109, !dbg !98
  %eq.i64411 = zext i1 %eq410 to i64, !dbg !98
  %and.r412 = trunc i64 %eq.i64411 to i1, !dbg !98
  br label %and.merge409, !dbg !98

and.merge409:                                     ; preds = %and.rhs408, %merge404
  %and413 = phi i64 [ 0, %merge404 ], [ %eq.i64411, %and.rhs408 ], !dbg !98
  %and.l414 = trunc i64 %and413 to i1, !dbg !98
  br i1 %and.l414, label %and.rhs415, label %and.merge416, !dbg !98

and.rhs415:                                       ; preds = %and.merge409
  %eq417 = icmp eq i64 %call237, 112, !dbg !98
  %eq.i64418 = zext i1 %eq417 to i64, !dbg !98
  %and.r419 = trunc i64 %eq.i64418 to i1, !dbg !98
  br label %and.merge416, !dbg !98

and.merge416:                                     ; preds = %and.rhs415, %and.merge409
  %and420 = phi i64 [ 0, %and.merge409 ], [ %eq.i64418, %and.rhs415 ], !dbg !98
  %and.l421 = trunc i64 %and420 to i1, !dbg !98
  br i1 %and.l421, label %and.rhs422, label %and.merge423, !dbg !98

and.rhs422:                                       ; preds = %and.merge416
  %eq424 = icmp eq i64 %call242, 108, !dbg !98
  %eq.i64425 = zext i1 %eq424 to i64, !dbg !98
  %and.r426 = trunc i64 %eq.i64425 to i1, !dbg !98
  br label %and.merge423, !dbg !98

and.merge423:                                     ; preds = %and.rhs422, %and.merge416
  %and427 = phi i64 [ 0, %and.merge416 ], [ %eq.i64425, %and.rhs422 ], !dbg !98
  %cond428 = trunc i64 %and427 to i1, !dbg !98
  br i1 %cond428, label %then429, label %else430, !dbg !98

then429:                                          ; preds = %and.merge423
  ret i64 37, !dbg !99

else430:                                          ; preds = %and.merge423
  br label %merge431, !dbg !99

merge431:                                         ; preds = %else430
  %eq432 = icmp eq i64 %call227, 118, !dbg !99
  %eq.i64433 = zext i1 %eq432 to i64, !dbg !99
  %and.l434 = trunc i64 %eq.i64433 to i1, !dbg !99
  br i1 %and.l434, label %and.rhs435, label %and.merge436, !dbg !99

and.rhs435:                                       ; preds = %merge431
  %eq437 = icmp eq i64 %call232, 111, !dbg !99
  %eq.i64438 = zext i1 %eq437 to i64, !dbg !99
  %and.r439 = trunc i64 %eq.i64438 to i1, !dbg !99
  br label %and.merge436, !dbg !99

and.merge436:                                     ; preds = %and.rhs435, %merge431
  %and440 = phi i64 [ 0, %merge431 ], [ %eq.i64438, %and.rhs435 ], !dbg !99
  %and.l441 = trunc i64 %and440 to i1, !dbg !99
  br i1 %and.l441, label %and.rhs442, label %and.merge443, !dbg !99

and.rhs442:                                       ; preds = %and.merge436
  %eq444 = icmp eq i64 %call237, 105, !dbg !99
  %eq.i64445 = zext i1 %eq444 to i64, !dbg !99
  %and.r446 = trunc i64 %eq.i64445 to i1, !dbg !99
  br label %and.merge443, !dbg !99

and.merge443:                                     ; preds = %and.rhs442, %and.merge436
  %and447 = phi i64 [ 0, %and.merge436 ], [ %eq.i64445, %and.rhs442 ], !dbg !99
  %and.l448 = trunc i64 %and447 to i1, !dbg !99
  br i1 %and.l448, label %and.rhs449, label %and.merge450, !dbg !99

and.rhs449:                                       ; preds = %and.merge443
  %eq451 = icmp eq i64 %call242, 100, !dbg !99
  %eq.i64452 = zext i1 %eq451 to i64, !dbg !99
  %and.r453 = trunc i64 %eq.i64452 to i1, !dbg !99
  br label %and.merge450, !dbg !99

and.merge450:                                     ; preds = %and.rhs449, %and.merge443
  %and454 = phi i64 [ 0, %and.merge443 ], [ %eq.i64452, %and.rhs449 ], !dbg !99
  %cond455 = trunc i64 %and454 to i1, !dbg !99
  br i1 %cond455, label %then456, label %else457, !dbg !99

then456:                                          ; preds = %and.merge450
  ret i64 3, !dbg !92

else457:                                          ; preds = %and.merge450
  br label %merge458, !dbg !92

merge458:                                         ; preds = %else457
  br label %merge223, !dbg !92

then463:                                          ; preds = %merge223
  %name466 = load ptr, ptr %name, align 8, !dbg !100
  %v.i64467 = ptrtoint ptr %name466 to i64, !dbg !100
  %a.ptr468 = inttoptr i64 %v.i64467 to ptr, !dbg !100
  %call469 = call i64 @byte_at(ptr %a.ptr468, i64 0), !dbg !100
  %c0470 = alloca i64, align 8, !dbg !100
  store i64 %call469, ptr %c0470, align 8, !dbg !100
    #dbg_declare(ptr %c0470, !33, !DIExpression(), !101)
  %name471 = load ptr, ptr %name, align 8, !dbg !102
  %v.i64472 = ptrtoint ptr %name471 to i64, !dbg !102
  %a.ptr473 = inttoptr i64 %v.i64472 to ptr, !dbg !102
  %call474 = call i64 @byte_at(ptr %a.ptr473, i64 1), !dbg !102
  %c1475 = alloca i64, align 8, !dbg !102
  store i64 %call474, ptr %c1475, align 8, !dbg !102
    #dbg_declare(ptr %c1475, !34, !DIExpression(), !103)
  %name476 = load ptr, ptr %name, align 8, !dbg !104
  %v.i64477 = ptrtoint ptr %name476 to i64, !dbg !104
  %a.ptr478 = inttoptr i64 %v.i64477 to ptr, !dbg !104
  %call479 = call i64 @byte_at(ptr %a.ptr478, i64 2), !dbg !104
  %c2480 = alloca i64, align 8, !dbg !104
  store i64 %call479, ptr %c2480, align 8, !dbg !104
    #dbg_declare(ptr %c2480, !35, !DIExpression(), !105)
  %name481 = load ptr, ptr %name, align 8, !dbg !106
  %v.i64482 = ptrtoint ptr %name481 to i64, !dbg !106
  %a.ptr483 = inttoptr i64 %v.i64482 to ptr, !dbg !106
  %call484 = call i64 @byte_at(ptr %a.ptr483, i64 3), !dbg !106
  %c3485 = alloca i64, align 8, !dbg !106
  store i64 %call484, ptr %c3485, align 8, !dbg !106
    #dbg_declare(ptr %c3485, !36, !DIExpression(), !107)
  %name486 = load ptr, ptr %name, align 8, !dbg !108
  %v.i64487 = ptrtoint ptr %name486 to i64, !dbg !108
  %a.ptr488 = inttoptr i64 %v.i64487 to ptr, !dbg !108
  %call489 = call i64 @byte_at(ptr %a.ptr488, i64 4), !dbg !108
  %c4 = alloca i64, align 8, !dbg !108
  store i64 %call489, ptr %c4, align 8, !dbg !108
    #dbg_declare(ptr %c4, !37, !DIExpression(), !109)
  %eq490 = icmp eq i64 %call469, 99, !dbg !108
  %eq.i64491 = zext i1 %eq490 to i64, !dbg !108
  %and.l492 = trunc i64 %eq.i64491 to i1, !dbg !108
  br i1 %and.l492, label %and.rhs493, label %and.merge494, !dbg !108

else464:                                          ; preds = %merge223
  br label %merge465, !dbg !110

merge465:                                         ; preds = %else464, %merge761
  %ifval762 = phi i64 [ 0, %merge761 ], [ 0, %else464 ], !dbg !110
  %eq763 = icmp eq i64 %call, 6, !dbg !110
  %eq.i64764 = zext i1 %eq763 to i64, !dbg !110
  %cond765 = trunc i64 %eq.i64764 to i1, !dbg !110
  br i1 %cond765, label %then766, label %else767, !dbg !110

and.rhs493:                                       ; preds = %then463
  %eq495 = icmp eq i64 %call474, 111, !dbg !108
  %eq.i64496 = zext i1 %eq495 to i64, !dbg !108
  %and.r497 = trunc i64 %eq.i64496 to i1, !dbg !108
  br label %and.merge494, !dbg !108

and.merge494:                                     ; preds = %and.rhs493, %then463
  %and498 = phi i64 [ 0, %then463 ], [ %eq.i64496, %and.rhs493 ], !dbg !108
  %and.l499 = trunc i64 %and498 to i1, !dbg !108
  br i1 %and.l499, label %and.rhs500, label %and.merge501, !dbg !108

and.rhs500:                                       ; preds = %and.merge494
  %eq502 = icmp eq i64 %call479, 110, !dbg !108
  %eq.i64503 = zext i1 %eq502 to i64, !dbg !108
  %and.r504 = trunc i64 %eq.i64503 to i1, !dbg !108
  br label %and.merge501, !dbg !108

and.merge501:                                     ; preds = %and.rhs500, %and.merge494
  %and505 = phi i64 [ 0, %and.merge494 ], [ %eq.i64503, %and.rhs500 ], !dbg !108
  %and.l506 = trunc i64 %and505 to i1, !dbg !108
  br i1 %and.l506, label %and.rhs507, label %and.merge508, !dbg !108

and.rhs507:                                       ; preds = %and.merge501
  %eq509 = icmp eq i64 %call484, 115, !dbg !108
  %eq.i64510 = zext i1 %eq509 to i64, !dbg !108
  %and.r511 = trunc i64 %eq.i64510 to i1, !dbg !108
  br label %and.merge508, !dbg !108

and.merge508:                                     ; preds = %and.rhs507, %and.merge501
  %and512 = phi i64 [ 0, %and.merge501 ], [ %eq.i64510, %and.rhs507 ], !dbg !108
  %and.l513 = trunc i64 %and512 to i1, !dbg !108
  br i1 %and.l513, label %and.rhs514, label %and.merge515, !dbg !108

and.rhs514:                                       ; preds = %and.merge508
  %eq516 = icmp eq i64 %call489, 116, !dbg !108
  %eq.i64517 = zext i1 %eq516 to i64, !dbg !108
  %and.r518 = trunc i64 %eq.i64517 to i1, !dbg !108
  br label %and.merge515, !dbg !108

and.merge515:                                     ; preds = %and.rhs514, %and.merge508
  %and519 = phi i64 [ 0, %and.merge508 ], [ %eq.i64517, %and.rhs514 ], !dbg !108
  %cond520 = trunc i64 %and519 to i1, !dbg !108
  br i1 %cond520, label %then521, label %else522, !dbg !108

then521:                                          ; preds = %and.merge515
  ret i64 11, !dbg !111

else522:                                          ; preds = %and.merge515
  br label %merge523, !dbg !111

merge523:                                         ; preds = %else522
  %eq524 = icmp eq i64 %call469, 119, !dbg !111
  %eq.i64525 = zext i1 %eq524 to i64, !dbg !111
  %and.l526 = trunc i64 %eq.i64525 to i1, !dbg !111
  br i1 %and.l526, label %and.rhs527, label %and.merge528, !dbg !111

and.rhs527:                                       ; preds = %merge523
  %eq529 = icmp eq i64 %call474, 104, !dbg !111
  %eq.i64530 = zext i1 %eq529 to i64, !dbg !111
  %and.r531 = trunc i64 %eq.i64530 to i1, !dbg !111
  br label %and.merge528, !dbg !111

and.merge528:                                     ; preds = %and.rhs527, %merge523
  %and532 = phi i64 [ 0, %merge523 ], [ %eq.i64530, %and.rhs527 ], !dbg !111
  %and.l533 = trunc i64 %and532 to i1, !dbg !111
  br i1 %and.l533, label %and.rhs534, label %and.merge535, !dbg !111

and.rhs534:                                       ; preds = %and.merge528
  %eq536 = icmp eq i64 %call479, 105, !dbg !111
  %eq.i64537 = zext i1 %eq536 to i64, !dbg !111
  %and.r538 = trunc i64 %eq.i64537 to i1, !dbg !111
  br label %and.merge535, !dbg !111

and.merge535:                                     ; preds = %and.rhs534, %and.merge528
  %and539 = phi i64 [ 0, %and.merge528 ], [ %eq.i64537, %and.rhs534 ], !dbg !111
  %and.l540 = trunc i64 %and539 to i1, !dbg !111
  br i1 %and.l540, label %and.rhs541, label %and.merge542, !dbg !111

and.rhs541:                                       ; preds = %and.merge535
  %eq543 = icmp eq i64 %call484, 108, !dbg !111
  %eq.i64544 = zext i1 %eq543 to i64, !dbg !111
  %and.r545 = trunc i64 %eq.i64544 to i1, !dbg !111
  br label %and.merge542, !dbg !111

and.merge542:                                     ; preds = %and.rhs541, %and.merge535
  %and546 = phi i64 [ 0, %and.merge535 ], [ %eq.i64544, %and.rhs541 ], !dbg !111
  %and.l547 = trunc i64 %and546 to i1, !dbg !111
  br i1 %and.l547, label %and.rhs548, label %and.merge549, !dbg !111

and.rhs548:                                       ; preds = %and.merge542
  %eq550 = icmp eq i64 %call489, 101, !dbg !111
  %eq.i64551 = zext i1 %eq550 to i64, !dbg !111
  %and.r552 = trunc i64 %eq.i64551 to i1, !dbg !111
  br label %and.merge549, !dbg !111

and.merge549:                                     ; preds = %and.rhs548, %and.merge542
  %and553 = phi i64 [ 0, %and.merge542 ], [ %eq.i64551, %and.rhs548 ], !dbg !111
  %cond554 = trunc i64 %and553 to i1, !dbg !111
  br i1 %cond554, label %then555, label %else556, !dbg !111

then555:                                          ; preds = %and.merge549
  ret i64 24, !dbg !112

else556:                                          ; preds = %and.merge549
  br label %merge557, !dbg !112

merge557:                                         ; preds = %else556
  %eq558 = icmp eq i64 %call469, 98, !dbg !112
  %eq.i64559 = zext i1 %eq558 to i64, !dbg !112
  %and.l560 = trunc i64 %eq.i64559 to i1, !dbg !112
  br i1 %and.l560, label %and.rhs561, label %and.merge562, !dbg !112

and.rhs561:                                       ; preds = %merge557
  %eq563 = icmp eq i64 %call474, 114, !dbg !112
  %eq.i64564 = zext i1 %eq563 to i64, !dbg !112
  %and.r565 = trunc i64 %eq.i64564 to i1, !dbg !112
  br label %and.merge562, !dbg !112

and.merge562:                                     ; preds = %and.rhs561, %merge557
  %and566 = phi i64 [ 0, %merge557 ], [ %eq.i64564, %and.rhs561 ], !dbg !112
  %and.l567 = trunc i64 %and566 to i1, !dbg !112
  br i1 %and.l567, label %and.rhs568, label %and.merge569, !dbg !112

and.rhs568:                                       ; preds = %and.merge562
  %eq570 = icmp eq i64 %call479, 101, !dbg !112
  %eq.i64571 = zext i1 %eq570 to i64, !dbg !112
  %and.r572 = trunc i64 %eq.i64571 to i1, !dbg !112
  br label %and.merge569, !dbg !112

and.merge569:                                     ; preds = %and.rhs568, %and.merge562
  %and573 = phi i64 [ 0, %and.merge562 ], [ %eq.i64571, %and.rhs568 ], !dbg !112
  %and.l574 = trunc i64 %and573 to i1, !dbg !112
  br i1 %and.l574, label %and.rhs575, label %and.merge576, !dbg !112

and.rhs575:                                       ; preds = %and.merge569
  %eq577 = icmp eq i64 %call484, 97, !dbg !112
  %eq.i64578 = zext i1 %eq577 to i64, !dbg !112
  %and.r579 = trunc i64 %eq.i64578 to i1, !dbg !112
  br label %and.merge576, !dbg !112

and.merge576:                                     ; preds = %and.rhs575, %and.merge569
  %and580 = phi i64 [ 0, %and.merge569 ], [ %eq.i64578, %and.rhs575 ], !dbg !112
  %and.l581 = trunc i64 %and580 to i1, !dbg !112
  br i1 %and.l581, label %and.rhs582, label %and.merge583, !dbg !112

and.rhs582:                                       ; preds = %and.merge576
  %eq584 = icmp eq i64 %call489, 107, !dbg !112
  %eq.i64585 = zext i1 %eq584 to i64, !dbg !112
  %and.r586 = trunc i64 %eq.i64585 to i1, !dbg !112
  br label %and.merge583, !dbg !112

and.merge583:                                     ; preds = %and.rhs582, %and.merge576
  %and587 = phi i64 [ 0, %and.merge576 ], [ %eq.i64585, %and.rhs582 ], !dbg !112
  %cond588 = trunc i64 %and587 to i1, !dbg !112
  br i1 %cond588, label %then589, label %else590, !dbg !112

then589:                                          ; preds = %and.merge583
  ret i64 26, !dbg !113

else590:                                          ; preds = %and.merge583
  br label %merge591, !dbg !113

merge591:                                         ; preds = %else590
  %eq592 = icmp eq i64 %call469, 102, !dbg !113
  %eq.i64593 = zext i1 %eq592 to i64, !dbg !113
  %and.l594 = trunc i64 %eq.i64593 to i1, !dbg !113
  br i1 %and.l594, label %and.rhs595, label %and.merge596, !dbg !113

and.rhs595:                                       ; preds = %merge591
  %eq597 = icmp eq i64 %call474, 97, !dbg !113
  %eq.i64598 = zext i1 %eq597 to i64, !dbg !113
  %and.r599 = trunc i64 %eq.i64598 to i1, !dbg !113
  br label %and.merge596, !dbg !113

and.merge596:                                     ; preds = %and.rhs595, %merge591
  %and600 = phi i64 [ 0, %merge591 ], [ %eq.i64598, %and.rhs595 ], !dbg !113
  %and.l601 = trunc i64 %and600 to i1, !dbg !113
  br i1 %and.l601, label %and.rhs602, label %and.merge603, !dbg !113

and.rhs602:                                       ; preds = %and.merge596
  %eq604 = icmp eq i64 %call479, 108, !dbg !113
  %eq.i64605 = zext i1 %eq604 to i64, !dbg !113
  %and.r606 = trunc i64 %eq.i64605 to i1, !dbg !113
  br label %and.merge603, !dbg !113

and.merge603:                                     ; preds = %and.rhs602, %and.merge596
  %and607 = phi i64 [ 0, %and.merge596 ], [ %eq.i64605, %and.rhs602 ], !dbg !113
  %and.l608 = trunc i64 %and607 to i1, !dbg !113
  br i1 %and.l608, label %and.rhs609, label %and.merge610, !dbg !113

and.rhs609:                                       ; preds = %and.merge603
  %eq611 = icmp eq i64 %call484, 115, !dbg !113
  %eq.i64612 = zext i1 %eq611 to i64, !dbg !113
  %and.r613 = trunc i64 %eq.i64612 to i1, !dbg !113
  br label %and.merge610, !dbg !113

and.merge610:                                     ; preds = %and.rhs609, %and.merge603
  %and614 = phi i64 [ 0, %and.merge603 ], [ %eq.i64612, %and.rhs609 ], !dbg !113
  %and.l615 = trunc i64 %and614 to i1, !dbg !113
  br i1 %and.l615, label %and.rhs616, label %and.merge617, !dbg !113

and.rhs616:                                       ; preds = %and.merge610
  %eq618 = icmp eq i64 %call489, 101, !dbg !113
  %eq.i64619 = zext i1 %eq618 to i64, !dbg !113
  %and.r620 = trunc i64 %eq.i64619 to i1, !dbg !113
  br label %and.merge617, !dbg !113

and.merge617:                                     ; preds = %and.rhs616, %and.merge610
  %and621 = phi i64 [ 0, %and.merge610 ], [ %eq.i64619, %and.rhs616 ], !dbg !113
  %cond622 = trunc i64 %and621 to i1, !dbg !113
  br i1 %cond622, label %then623, label %else624, !dbg !113

then623:                                          ; preds = %and.merge617
  ret i64 34, !dbg !114

else624:                                          ; preds = %and.merge617
  br label %merge625, !dbg !114

merge625:                                         ; preds = %else624
  %eq626 = icmp eq i64 %call469, 109, !dbg !114
  %eq.i64627 = zext i1 %eq626 to i64, !dbg !114
  %and.l628 = trunc i64 %eq.i64627 to i1, !dbg !114
  br i1 %and.l628, label %and.rhs629, label %and.merge630, !dbg !114

and.rhs629:                                       ; preds = %merge625
  %eq631 = icmp eq i64 %call474, 97, !dbg !114
  %eq.i64632 = zext i1 %eq631 to i64, !dbg !114
  %and.r633 = trunc i64 %eq.i64632 to i1, !dbg !114
  br label %and.merge630, !dbg !114

and.merge630:                                     ; preds = %and.rhs629, %merge625
  %and634 = phi i64 [ 0, %merge625 ], [ %eq.i64632, %and.rhs629 ], !dbg !114
  %and.l635 = trunc i64 %and634 to i1, !dbg !114
  br i1 %and.l635, label %and.rhs636, label %and.merge637, !dbg !114

and.rhs636:                                       ; preds = %and.merge630
  %eq638 = icmp eq i64 %call479, 116, !dbg !114
  %eq.i64639 = zext i1 %eq638 to i64, !dbg !114
  %and.r640 = trunc i64 %eq.i64639 to i1, !dbg !114
  br label %and.merge637, !dbg !114

and.merge637:                                     ; preds = %and.rhs636, %and.merge630
  %and641 = phi i64 [ 0, %and.merge630 ], [ %eq.i64639, %and.rhs636 ], !dbg !114
  %and.l642 = trunc i64 %and641 to i1, !dbg !114
  br i1 %and.l642, label %and.rhs643, label %and.merge644, !dbg !114

and.rhs643:                                       ; preds = %and.merge637
  %eq645 = icmp eq i64 %call484, 99, !dbg !114
  %eq.i64646 = zext i1 %eq645 to i64, !dbg !114
  %and.r647 = trunc i64 %eq.i64646 to i1, !dbg !114
  br label %and.merge644, !dbg !114

and.merge644:                                     ; preds = %and.rhs643, %and.merge637
  %and648 = phi i64 [ 0, %and.merge637 ], [ %eq.i64646, %and.rhs643 ], !dbg !114
  %and.l649 = trunc i64 %and648 to i1, !dbg !114
  br i1 %and.l649, label %and.rhs650, label %and.merge651, !dbg !114

and.rhs650:                                       ; preds = %and.merge644
  %eq652 = icmp eq i64 %call489, 104, !dbg !114
  %eq.i64653 = zext i1 %eq652 to i64, !dbg !114
  %and.r654 = trunc i64 %eq.i64653 to i1, !dbg !114
  br label %and.merge651, !dbg !114

and.merge651:                                     ; preds = %and.rhs650, %and.merge644
  %and655 = phi i64 [ 0, %and.merge644 ], [ %eq.i64653, %and.rhs650 ], !dbg !114
  %cond656 = trunc i64 %and655 to i1, !dbg !114
  br i1 %cond656, label %then657, label %else658, !dbg !114

then657:                                          ; preds = %and.merge651
  ret i64 22, !dbg !115

else658:                                          ; preds = %and.merge651
  br label %merge659, !dbg !115

merge659:                                         ; preds = %else658
  %eq660 = icmp eq i64 %call469, 116, !dbg !115
  %eq.i64661 = zext i1 %eq660 to i64, !dbg !115
  %and.l662 = trunc i64 %eq.i64661 to i1, !dbg !115
  br i1 %and.l662, label %and.rhs663, label %and.merge664, !dbg !115

and.rhs663:                                       ; preds = %merge659
  %eq665 = icmp eq i64 %call474, 114, !dbg !115
  %eq.i64666 = zext i1 %eq665 to i64, !dbg !115
  %and.r667 = trunc i64 %eq.i64666 to i1, !dbg !115
  br label %and.merge664, !dbg !115

and.merge664:                                     ; preds = %and.rhs663, %merge659
  %and668 = phi i64 [ 0, %merge659 ], [ %eq.i64666, %and.rhs663 ], !dbg !115
  %and.l669 = trunc i64 %and668 to i1, !dbg !115
  br i1 %and.l669, label %and.rhs670, label %and.merge671, !dbg !115

and.rhs670:                                       ; preds = %and.merge664
  %eq672 = icmp eq i64 %call479, 97, !dbg !115
  %eq.i64673 = zext i1 %eq672 to i64, !dbg !115
  %and.r674 = trunc i64 %eq.i64673 to i1, !dbg !115
  br label %and.merge671, !dbg !115

and.merge671:                                     ; preds = %and.rhs670, %and.merge664
  %and675 = phi i64 [ 0, %and.merge664 ], [ %eq.i64673, %and.rhs670 ], !dbg !115
  %and.l676 = trunc i64 %and675 to i1, !dbg !115
  br i1 %and.l676, label %and.rhs677, label %and.merge678, !dbg !115

and.rhs677:                                       ; preds = %and.merge671
  %eq679 = icmp eq i64 %call484, 105, !dbg !115
  %eq.i64680 = zext i1 %eq679 to i64, !dbg !115
  %and.r681 = trunc i64 %eq.i64680 to i1, !dbg !115
  br label %and.merge678, !dbg !115

and.merge678:                                     ; preds = %and.rhs677, %and.merge671
  %and682 = phi i64 [ 0, %and.merge671 ], [ %eq.i64680, %and.rhs677 ], !dbg !115
  %and.l683 = trunc i64 %and682 to i1, !dbg !115
  br i1 %and.l683, label %and.rhs684, label %and.merge685, !dbg !115

and.rhs684:                                       ; preds = %and.merge678
  %eq686 = icmp eq i64 %call489, 116, !dbg !115
  %eq.i64687 = zext i1 %eq686 to i64, !dbg !115
  %and.r688 = trunc i64 %eq.i64687 to i1, !dbg !115
  br label %and.merge685, !dbg !115

and.merge685:                                     ; preds = %and.rhs684, %and.merge678
  %and689 = phi i64 [ 0, %and.merge678 ], [ %eq.i64687, %and.rhs684 ], !dbg !115
  %cond690 = trunc i64 %and689 to i1, !dbg !115
  br i1 %cond690, label %then691, label %else692, !dbg !115

then691:                                          ; preds = %and.merge685
  ret i64 40, !dbg !116

else692:                                          ; preds = %and.merge685
  br label %merge693, !dbg !116

merge693:                                         ; preds = %else692
  %eq694 = icmp eq i64 %call469, 119, !dbg !116
  %eq.i64695 = zext i1 %eq694 to i64, !dbg !116
  %and.l696 = trunc i64 %eq.i64695 to i1, !dbg !116
  br i1 %and.l696, label %and.rhs697, label %and.merge698, !dbg !116

and.rhs697:                                       ; preds = %merge693
  %eq699 = icmp eq i64 %call474, 104, !dbg !116
  %eq.i64700 = zext i1 %eq699 to i64, !dbg !116
  %and.r701 = trunc i64 %eq.i64700 to i1, !dbg !116
  br label %and.merge698, !dbg !116

and.merge698:                                     ; preds = %and.rhs697, %merge693
  %and702 = phi i64 [ 0, %merge693 ], [ %eq.i64700, %and.rhs697 ], !dbg !116
  %and.l703 = trunc i64 %and702 to i1, !dbg !116
  br i1 %and.l703, label %and.rhs704, label %and.merge705, !dbg !116

and.rhs704:                                       ; preds = %and.merge698
  %eq706 = icmp eq i64 %call479, 101, !dbg !116
  %eq.i64707 = zext i1 %eq706 to i64, !dbg !116
  %and.r708 = trunc i64 %eq.i64707 to i1, !dbg !116
  br label %and.merge705, !dbg !116

and.merge705:                                     ; preds = %and.rhs704, %and.merge698
  %and709 = phi i64 [ 0, %and.merge698 ], [ %eq.i64707, %and.rhs704 ], !dbg !116
  %and.l710 = trunc i64 %and709 to i1, !dbg !116
  br i1 %and.l710, label %and.rhs711, label %and.merge712, !dbg !116

and.rhs711:                                       ; preds = %and.merge705
  %eq713 = icmp eq i64 %call484, 114, !dbg !116
  %eq.i64714 = zext i1 %eq713 to i64, !dbg !116
  %and.r715 = trunc i64 %eq.i64714 to i1, !dbg !116
  br label %and.merge712, !dbg !116

and.merge712:                                     ; preds = %and.rhs711, %and.merge705
  %and716 = phi i64 [ 0, %and.merge705 ], [ %eq.i64714, %and.rhs711 ], !dbg !116
  %and.l717 = trunc i64 %and716 to i1, !dbg !116
  br i1 %and.l717, label %and.rhs718, label %and.merge719, !dbg !116

and.rhs718:                                       ; preds = %and.merge712
  %eq720 = icmp eq i64 %call489, 101, !dbg !116
  %eq.i64721 = zext i1 %eq720 to i64, !dbg !116
  %and.r722 = trunc i64 %eq.i64721 to i1, !dbg !116
  br label %and.merge719, !dbg !116

and.merge719:                                     ; preds = %and.rhs718, %and.merge712
  %and723 = phi i64 [ 0, %and.merge712 ], [ %eq.i64721, %and.rhs718 ], !dbg !116
  %cond724 = trunc i64 %and723 to i1, !dbg !116
  br i1 %cond724, label %then725, label %else726, !dbg !116

then725:                                          ; preds = %and.merge719
  ret i64 43, !dbg !117

else726:                                          ; preds = %and.merge719
  br label %merge727, !dbg !117

merge727:                                         ; preds = %else726
  %eq728 = icmp eq i64 %call469, 100, !dbg !117
  %eq.i64729 = zext i1 %eq728 to i64, !dbg !117
  %and.l730 = trunc i64 %eq.i64729 to i1, !dbg !117
  br i1 %and.l730, label %and.rhs731, label %and.merge732, !dbg !117

and.rhs731:                                       ; preds = %merge727
  %eq733 = icmp eq i64 %call474, 101, !dbg !117
  %eq.i64734 = zext i1 %eq733 to i64, !dbg !117
  %and.r735 = trunc i64 %eq.i64734 to i1, !dbg !117
  br label %and.merge732, !dbg !117

and.merge732:                                     ; preds = %and.rhs731, %merge727
  %and736 = phi i64 [ 0, %merge727 ], [ %eq.i64734, %and.rhs731 ], !dbg !117
  %and.l737 = trunc i64 %and736 to i1, !dbg !117
  br i1 %and.l737, label %and.rhs738, label %and.merge739, !dbg !117

and.rhs738:                                       ; preds = %and.merge732
  %eq740 = icmp eq i64 %call479, 102, !dbg !117
  %eq.i64741 = zext i1 %eq740 to i64, !dbg !117
  %and.r742 = trunc i64 %eq.i64741 to i1, !dbg !117
  br label %and.merge739, !dbg !117

and.merge739:                                     ; preds = %and.rhs738, %and.merge732
  %and743 = phi i64 [ 0, %and.merge732 ], [ %eq.i64741, %and.rhs738 ], !dbg !117
  %and.l744 = trunc i64 %and743 to i1, !dbg !117
  br i1 %and.l744, label %and.rhs745, label %and.merge746, !dbg !117

and.rhs745:                                       ; preds = %and.merge739
  %eq747 = icmp eq i64 %call484, 101, !dbg !117
  %eq.i64748 = zext i1 %eq747 to i64, !dbg !117
  %and.r749 = trunc i64 %eq.i64748 to i1, !dbg !117
  br label %and.merge746, !dbg !117

and.merge746:                                     ; preds = %and.rhs745, %and.merge739
  %and750 = phi i64 [ 0, %and.merge739 ], [ %eq.i64748, %and.rhs745 ], !dbg !117
  %and.l751 = trunc i64 %and750 to i1, !dbg !117
  br i1 %and.l751, label %and.rhs752, label %and.merge753, !dbg !117

and.rhs752:                                       ; preds = %and.merge746
  %eq754 = icmp eq i64 %call489, 114, !dbg !117
  %eq.i64755 = zext i1 %eq754 to i64, !dbg !117
  %and.r756 = trunc i64 %eq.i64755 to i1, !dbg !117
  br label %and.merge753, !dbg !117

and.merge753:                                     ; preds = %and.rhs752, %and.merge746
  %and757 = phi i64 [ 0, %and.merge746 ], [ %eq.i64755, %and.rhs752 ], !dbg !117
  %cond758 = trunc i64 %and757 to i1, !dbg !117
  br i1 %cond758, label %then759, label %else760, !dbg !117

then759:                                          ; preds = %and.merge753
  ret i64 28, !dbg !110

else760:                                          ; preds = %and.merge753
  br label %merge761, !dbg !110

merge761:                                         ; preds = %else760
  br label %merge465, !dbg !110

then766:                                          ; preds = %merge465
  %name769 = load ptr, ptr %name, align 8, !dbg !118
  %v.i64770 = ptrtoint ptr %name769 to i64, !dbg !118
  %a.ptr771 = inttoptr i64 %v.i64770 to ptr, !dbg !118
  %call772 = call i64 @byte_at(ptr %a.ptr771, i64 0), !dbg !118
  %c0773 = alloca i64, align 8, !dbg !118
  store i64 %call772, ptr %c0773, align 8, !dbg !118
    #dbg_declare(ptr %c0773, !38, !DIExpression(), !119)
  %name774 = load ptr, ptr %name, align 8, !dbg !120
  %v.i64775 = ptrtoint ptr %name774 to i64, !dbg !120
  %a.ptr776 = inttoptr i64 %v.i64775 to ptr, !dbg !120
  %call777 = call i64 @byte_at(ptr %a.ptr776, i64 1), !dbg !120
  %c1778 = alloca i64, align 8, !dbg !120
  store i64 %call777, ptr %c1778, align 8, !dbg !120
    #dbg_declare(ptr %c1778, !39, !DIExpression(), !121)
  %name779 = load ptr, ptr %name, align 8, !dbg !122
  %v.i64780 = ptrtoint ptr %name779 to i64, !dbg !122
  %a.ptr781 = inttoptr i64 %v.i64780 to ptr, !dbg !122
  %call782 = call i64 @byte_at(ptr %a.ptr781, i64 2), !dbg !122
  %c2783 = alloca i64, align 8, !dbg !122
  store i64 %call782, ptr %c2783, align 8, !dbg !122
    #dbg_declare(ptr %c2783, !40, !DIExpression(), !123)
  %name784 = load ptr, ptr %name, align 8, !dbg !124
  %v.i64785 = ptrtoint ptr %name784 to i64, !dbg !124
  %a.ptr786 = inttoptr i64 %v.i64785 to ptr, !dbg !124
  %call787 = call i64 @byte_at(ptr %a.ptr786, i64 3), !dbg !124
  %c3788 = alloca i64, align 8, !dbg !124
  store i64 %call787, ptr %c3788, align 8, !dbg !124
    #dbg_declare(ptr %c3788, !41, !DIExpression(), !125)
  %name789 = load ptr, ptr %name, align 8, !dbg !126
  %v.i64790 = ptrtoint ptr %name789 to i64, !dbg !126
  %a.ptr791 = inttoptr i64 %v.i64790 to ptr, !dbg !126
  %call792 = call i64 @byte_at(ptr %a.ptr791, i64 4), !dbg !126
  %c4793 = alloca i64, align 8, !dbg !126
  store i64 %call792, ptr %c4793, align 8, !dbg !126
    #dbg_declare(ptr %c4793, !42, !DIExpression(), !127)
  %name794 = load ptr, ptr %name, align 8, !dbg !128
  %v.i64795 = ptrtoint ptr %name794 to i64, !dbg !128
  %a.ptr796 = inttoptr i64 %v.i64795 to ptr, !dbg !128
  %call797 = call i64 @byte_at(ptr %a.ptr796, i64 5), !dbg !128
  %c5 = alloca i64, align 8, !dbg !128
  store i64 %call797, ptr %c5, align 8, !dbg !128
    #dbg_declare(ptr %c5, !43, !DIExpression(), !129)
  %eq798 = icmp eq i64 %call772, 114, !dbg !128
  %eq.i64799 = zext i1 %eq798 to i64, !dbg !128
  %and.l800 = trunc i64 %eq.i64799 to i1, !dbg !128
  br i1 %and.l800, label %and.rhs801, label %and.merge802, !dbg !128

else767:                                          ; preds = %merge465
  br label %merge768, !dbg !130

merge768:                                         ; preds = %else767, %merge920
  %ifval921 = phi i64 [ 0, %merge920 ], [ 0, %else767 ], !dbg !130
  %eq922 = icmp eq i64 %call, 8, !dbg !130
  %eq.i64923 = zext i1 %eq922 to i64, !dbg !130
  %cond924 = trunc i64 %eq.i64923 to i1, !dbg !130
  br i1 %cond924, label %then925, label %else926, !dbg !130

and.rhs801:                                       ; preds = %then766
  %eq803 = icmp eq i64 %call777, 101, !dbg !128
  %eq.i64804 = zext i1 %eq803 to i64, !dbg !128
  %and.r805 = trunc i64 %eq.i64804 to i1, !dbg !128
  br label %and.merge802, !dbg !128

and.merge802:                                     ; preds = %and.rhs801, %then766
  %and806 = phi i64 [ 0, %then766 ], [ %eq.i64804, %and.rhs801 ], !dbg !128
  %and.l807 = trunc i64 %and806 to i1, !dbg !128
  br i1 %and.l807, label %and.rhs808, label %and.merge809, !dbg !128

and.rhs808:                                       ; preds = %and.merge802
  %eq810 = icmp eq i64 %call782, 116, !dbg !128
  %eq.i64811 = zext i1 %eq810 to i64, !dbg !128
  %and.r812 = trunc i64 %eq.i64811 to i1, !dbg !128
  br label %and.merge809, !dbg !128

and.merge809:                                     ; preds = %and.rhs808, %and.merge802
  %and813 = phi i64 [ 0, %and.merge802 ], [ %eq.i64811, %and.rhs808 ], !dbg !128
  %and.l814 = trunc i64 %and813 to i1, !dbg !128
  br i1 %and.l814, label %and.rhs815, label %and.merge816, !dbg !128

and.rhs815:                                       ; preds = %and.merge809
  %eq817 = icmp eq i64 %call787, 117, !dbg !128
  %eq.i64818 = zext i1 %eq817 to i64, !dbg !128
  %and.r819 = trunc i64 %eq.i64818 to i1, !dbg !128
  br label %and.merge816, !dbg !128

and.merge816:                                     ; preds = %and.rhs815, %and.merge809
  %and820 = phi i64 [ 0, %and.merge809 ], [ %eq.i64818, %and.rhs815 ], !dbg !128
  %and.l821 = trunc i64 %and820 to i1, !dbg !128
  br i1 %and.l821, label %and.rhs822, label %and.merge823, !dbg !128

and.rhs822:                                       ; preds = %and.merge816
  %eq824 = icmp eq i64 %call792, 114, !dbg !128
  %eq.i64825 = zext i1 %eq824 to i64, !dbg !128
  %and.r826 = trunc i64 %eq.i64825 to i1, !dbg !128
  br label %and.merge823, !dbg !128

and.merge823:                                     ; preds = %and.rhs822, %and.merge816
  %and827 = phi i64 [ 0, %and.merge816 ], [ %eq.i64825, %and.rhs822 ], !dbg !128
  %and.l828 = trunc i64 %and827 to i1, !dbg !128
  br i1 %and.l828, label %and.rhs829, label %and.merge830, !dbg !128

and.rhs829:                                       ; preds = %and.merge823
  %eq831 = icmp eq i64 %call797, 110, !dbg !128
  %eq.i64832 = zext i1 %eq831 to i64, !dbg !128
  %and.r833 = trunc i64 %eq.i64832 to i1, !dbg !128
  br label %and.merge830, !dbg !128

and.merge830:                                     ; preds = %and.rhs829, %and.merge823
  %and834 = phi i64 [ 0, %and.merge823 ], [ %eq.i64832, %and.rhs829 ], !dbg !128
  %cond835 = trunc i64 %and834 to i1, !dbg !128
  br i1 %cond835, label %then836, label %else837, !dbg !128

then836:                                          ; preds = %and.merge830
  ret i64 19, !dbg !131

else837:                                          ; preds = %and.merge830
  br label %merge838, !dbg !131

merge838:                                         ; preds = %else837
  %eq839 = icmp eq i64 %call772, 115, !dbg !131
  %eq.i64840 = zext i1 %eq839 to i64, !dbg !131
  %and.l841 = trunc i64 %eq.i64840 to i1, !dbg !131
  br i1 %and.l841, label %and.rhs842, label %and.merge843, !dbg !131

and.rhs842:                                       ; preds = %merge838
  %eq844 = icmp eq i64 %call777, 116, !dbg !131
  %eq.i64845 = zext i1 %eq844 to i64, !dbg !131
  %and.r846 = trunc i64 %eq.i64845 to i1, !dbg !131
  br label %and.merge843, !dbg !131

and.merge843:                                     ; preds = %and.rhs842, %merge838
  %and847 = phi i64 [ 0, %merge838 ], [ %eq.i64845, %and.rhs842 ], !dbg !131
  %and.l848 = trunc i64 %and847 to i1, !dbg !131
  br i1 %and.l848, label %and.rhs849, label %and.merge850, !dbg !131

and.rhs849:                                       ; preds = %and.merge843
  %eq851 = icmp eq i64 %call782, 114, !dbg !131
  %eq.i64852 = zext i1 %eq851 to i64, !dbg !131
  %and.r853 = trunc i64 %eq.i64852 to i1, !dbg !131
  br label %and.merge850, !dbg !131

and.merge850:                                     ; preds = %and.rhs849, %and.merge843
  %and854 = phi i64 [ 0, %and.merge843 ], [ %eq.i64852, %and.rhs849 ], !dbg !131
  %and.l855 = trunc i64 %and854 to i1, !dbg !131
  br i1 %and.l855, label %and.rhs856, label %and.merge857, !dbg !131

and.rhs856:                                       ; preds = %and.merge850
  %eq858 = icmp eq i64 %call787, 117, !dbg !131
  %eq.i64859 = zext i1 %eq858 to i64, !dbg !131
  %and.r860 = trunc i64 %eq.i64859 to i1, !dbg !131
  br label %and.merge857, !dbg !131

and.merge857:                                     ; preds = %and.rhs856, %and.merge850
  %and861 = phi i64 [ 0, %and.merge850 ], [ %eq.i64859, %and.rhs856 ], !dbg !131
  %and.l862 = trunc i64 %and861 to i1, !dbg !131
  br i1 %and.l862, label %and.rhs863, label %and.merge864, !dbg !131

and.rhs863:                                       ; preds = %and.merge857
  %eq865 = icmp eq i64 %call792, 99, !dbg !131
  %eq.i64866 = zext i1 %eq865 to i64, !dbg !131
  %and.r867 = trunc i64 %eq.i64866 to i1, !dbg !131
  br label %and.merge864, !dbg !131

and.merge864:                                     ; preds = %and.rhs863, %and.merge857
  %and868 = phi i64 [ 0, %and.merge857 ], [ %eq.i64866, %and.rhs863 ], !dbg !131
  %and.l869 = trunc i64 %and868 to i1, !dbg !131
  br i1 %and.l869, label %and.rhs870, label %and.merge871, !dbg !131

and.rhs870:                                       ; preds = %and.merge864
  %eq872 = icmp eq i64 %call797, 116, !dbg !131
  %eq.i64873 = zext i1 %eq872 to i64, !dbg !131
  %and.r874 = trunc i64 %eq.i64873 to i1, !dbg !131
  br label %and.merge871, !dbg !131

and.merge871:                                     ; preds = %and.rhs870, %and.merge864
  %and875 = phi i64 [ 0, %and.merge864 ], [ %eq.i64873, %and.rhs870 ], !dbg !131
  %cond876 = trunc i64 %and875 to i1, !dbg !131
  br i1 %cond876, label %then877, label %else878, !dbg !131

then877:                                          ; preds = %and.merge871
  ret i64 13, !dbg !132

else878:                                          ; preds = %and.merge871
  br label %merge879, !dbg !132

merge879:                                         ; preds = %else878
  %eq880 = icmp eq i64 %call772, 112, !dbg !132
  %eq.i64881 = zext i1 %eq880 to i64, !dbg !132
  %and.l882 = trunc i64 %eq.i64881 to i1, !dbg !132
  br i1 %and.l882, label %and.rhs883, label %and.merge884, !dbg !132

and.rhs883:                                       ; preds = %merge879
  %eq885 = icmp eq i64 %call777, 101, !dbg !132
  %eq.i64886 = zext i1 %eq885 to i64, !dbg !132
  %and.r887 = trunc i64 %eq.i64886 to i1, !dbg !132
  br label %and.merge884, !dbg !132

and.merge884:                                     ; preds = %and.rhs883, %merge879
  %and888 = phi i64 [ 0, %merge879 ], [ %eq.i64886, %and.rhs883 ], !dbg !132
  %and.l889 = trunc i64 %and888 to i1, !dbg !132
  br i1 %and.l889, label %and.rhs890, label %and.merge891, !dbg !132

and.rhs890:                                       ; preds = %and.merge884
  %eq892 = icmp eq i64 %call782, 114, !dbg !132
  %eq.i64893 = zext i1 %eq892 to i64, !dbg !132
  %and.r894 = trunc i64 %eq.i64893 to i1, !dbg !132
  br label %and.merge891, !dbg !132

and.merge891:                                     ; preds = %and.rhs890, %and.merge884
  %and895 = phi i64 [ 0, %and.merge884 ], [ %eq.i64893, %and.rhs890 ], !dbg !132
  %and.l896 = trunc i64 %and895 to i1, !dbg !132
  br i1 %and.l896, label %and.rhs897, label %and.merge898, !dbg !132

and.rhs897:                                       ; preds = %and.merge891
  %eq899 = icmp eq i64 %call787, 105, !dbg !132
  %eq.i64900 = zext i1 %eq899 to i64, !dbg !132
  %and.r901 = trunc i64 %eq.i64900 to i1, !dbg !132
  br label %and.merge898, !dbg !132

and.merge898:                                     ; preds = %and.rhs897, %and.merge891
  %and902 = phi i64 [ 0, %and.merge891 ], [ %eq.i64900, %and.rhs897 ], !dbg !132
  %and.l903 = trunc i64 %and902 to i1, !dbg !132
  br i1 %and.l903, label %and.rhs904, label %and.merge905, !dbg !132

and.rhs904:                                       ; preds = %and.merge898
  %eq906 = icmp eq i64 %call792, 112, !dbg !132
  %eq.i64907 = zext i1 %eq906 to i64, !dbg !132
  %and.r908 = trunc i64 %eq.i64907 to i1, !dbg !132
  br label %and.merge905, !dbg !132

and.merge905:                                     ; preds = %and.rhs904, %and.merge898
  %and909 = phi i64 [ 0, %and.merge898 ], [ %eq.i64907, %and.rhs904 ], !dbg !132
  %and.l910 = trunc i64 %and909 to i1, !dbg !132
  br i1 %and.l910, label %and.rhs911, label %and.merge912, !dbg !132

and.rhs911:                                       ; preds = %and.merge905
  %eq913 = icmp eq i64 %call797, 104, !dbg !132
  %eq.i64914 = zext i1 %eq913 to i64, !dbg !132
  %and.r915 = trunc i64 %eq.i64914 to i1, !dbg !132
  br label %and.merge912, !dbg !132

and.merge912:                                     ; preds = %and.rhs911, %and.merge905
  %and916 = phi i64 [ 0, %and.merge905 ], [ %eq.i64914, %and.rhs911 ], !dbg !132
  %cond917 = trunc i64 %and916 to i1, !dbg !132
  br i1 %cond917, label %then918, label %else919, !dbg !132

then918:                                          ; preds = %and.merge912
  ret i64 17, !dbg !130

else919:                                          ; preds = %and.merge912
  br label %merge920, !dbg !130

merge920:                                         ; preds = %else919
  br label %merge768, !dbg !130

then925:                                          ; preds = %merge768
  %name928 = load ptr, ptr %name, align 8, !dbg !133
  %v.i64929 = ptrtoint ptr %name928 to i64, !dbg !133
  %a.ptr930 = inttoptr i64 %v.i64929 to ptr, !dbg !133
  %call931 = call i64 @byte_at(ptr %a.ptr930, i64 0), !dbg !133
  %c0932 = alloca i64, align 8, !dbg !133
  store i64 %call931, ptr %c0932, align 8, !dbg !133
    #dbg_declare(ptr %c0932, !44, !DIExpression(), !134)
  %name933 = load ptr, ptr %name, align 8, !dbg !135
  %v.i64934 = ptrtoint ptr %name933 to i64, !dbg !135
  %a.ptr935 = inttoptr i64 %v.i64934 to ptr, !dbg !135
  %call936 = call i64 @byte_at(ptr %a.ptr935, i64 1), !dbg !135
  %c1937 = alloca i64, align 8, !dbg !135
  store i64 %call936, ptr %c1937, align 8, !dbg !135
    #dbg_declare(ptr %c1937, !45, !DIExpression(), !136)
  %name938 = load ptr, ptr %name, align 8, !dbg !137
  %v.i64939 = ptrtoint ptr %name938 to i64, !dbg !137
  %a.ptr940 = inttoptr i64 %v.i64939 to ptr, !dbg !137
  %call941 = call i64 @byte_at(ptr %a.ptr940, i64 2), !dbg !137
  %c2942 = alloca i64, align 8, !dbg !137
  store i64 %call941, ptr %c2942, align 8, !dbg !137
    #dbg_declare(ptr %c2942, !46, !DIExpression(), !138)
  %name943 = load ptr, ptr %name, align 8, !dbg !139
  %v.i64944 = ptrtoint ptr %name943 to i64, !dbg !139
  %a.ptr945 = inttoptr i64 %v.i64944 to ptr, !dbg !139
  %call946 = call i64 @byte_at(ptr %a.ptr945, i64 3), !dbg !139
  %c3947 = alloca i64, align 8, !dbg !139
  store i64 %call946, ptr %c3947, align 8, !dbg !139
    #dbg_declare(ptr %c3947, !47, !DIExpression(), !140)
  %name948 = load ptr, ptr %name, align 8, !dbg !141
  %v.i64949 = ptrtoint ptr %name948 to i64, !dbg !141
  %a.ptr950 = inttoptr i64 %v.i64949 to ptr, !dbg !141
  %call951 = call i64 @byte_at(ptr %a.ptr950, i64 4), !dbg !141
  %c4952 = alloca i64, align 8, !dbg !141
  store i64 %call951, ptr %c4952, align 8, !dbg !141
    #dbg_declare(ptr %c4952, !48, !DIExpression(), !142)
  %name953 = load ptr, ptr %name, align 8, !dbg !143
  %v.i64954 = ptrtoint ptr %name953 to i64, !dbg !143
  %a.ptr955 = inttoptr i64 %v.i64954 to ptr, !dbg !143
  %call956 = call i64 @byte_at(ptr %a.ptr955, i64 5), !dbg !143
  %c5957 = alloca i64, align 8, !dbg !143
  store i64 %call956, ptr %c5957, align 8, !dbg !143
    #dbg_declare(ptr %c5957, !49, !DIExpression(), !144)
  %name958 = load ptr, ptr %name, align 8, !dbg !145
  %v.i64959 = ptrtoint ptr %name958 to i64, !dbg !145
  %a.ptr960 = inttoptr i64 %v.i64959 to ptr, !dbg !145
  %call961 = call i64 @byte_at(ptr %a.ptr960, i64 6), !dbg !145
  %c6 = alloca i64, align 8, !dbg !145
  store i64 %call961, ptr %c6, align 8, !dbg !145
    #dbg_declare(ptr %c6, !50, !DIExpression(), !146)
  %name962 = load ptr, ptr %name, align 8, !dbg !147
  %v.i64963 = ptrtoint ptr %name962 to i64, !dbg !147
  %a.ptr964 = inttoptr i64 %v.i64963 to ptr, !dbg !147
  %call965 = call i64 @byte_at(ptr %a.ptr964, i64 7), !dbg !147
  %c7 = alloca i64, align 8, !dbg !147
  store i64 %call965, ptr %c7, align 8, !dbg !147
    #dbg_declare(ptr %c7, !51, !DIExpression(), !148)
  %eq966 = icmp eq i64 %call931, 99, !dbg !147
  %eq.i64967 = zext i1 %eq966 to i64, !dbg !147
  %and.l968 = trunc i64 %eq.i64967 to i1, !dbg !147
  br i1 %and.l968, label %and.rhs969, label %and.merge970, !dbg !147

else926:                                          ; preds = %merge768
  br label %merge927, !dbg !149

merge927:                                         ; preds = %else926, %merge1185
  %ifval1186 = phi i64 [ 0, %merge1185 ], [ 0, %else926 ], !dbg !149
  %eq1187 = icmp eq i64 %call, 9, !dbg !149
  %eq.i641188 = zext i1 %eq1187 to i64, !dbg !149
  %cond1189 = trunc i64 %eq.i641188 to i1, !dbg !149
  br i1 %cond1189, label %then1190, label %else1191, !dbg !149

and.rhs969:                                       ; preds = %then925
  %eq971 = icmp eq i64 %call936, 111, !dbg !147
  %eq.i64972 = zext i1 %eq971 to i64, !dbg !147
  %and.r973 = trunc i64 %eq.i64972 to i1, !dbg !147
  br label %and.merge970, !dbg !147

and.merge970:                                     ; preds = %and.rhs969, %then925
  %and974 = phi i64 [ 0, %then925 ], [ %eq.i64972, %and.rhs969 ], !dbg !147
  %and.l975 = trunc i64 %and974 to i1, !dbg !147
  br i1 %and.l975, label %and.rhs976, label %and.merge977, !dbg !147

and.rhs976:                                       ; preds = %and.merge970
  %eq978 = icmp eq i64 %call941, 110, !dbg !147
  %eq.i64979 = zext i1 %eq978 to i64, !dbg !147
  %and.r980 = trunc i64 %eq.i64979 to i1, !dbg !147
  br label %and.merge977, !dbg !147

and.merge977:                                     ; preds = %and.rhs976, %and.merge970
  %and981 = phi i64 [ 0, %and.merge970 ], [ %eq.i64979, %and.rhs976 ], !dbg !147
  %and.l982 = trunc i64 %and981 to i1, !dbg !147
  br i1 %and.l982, label %and.rhs983, label %and.merge984, !dbg !147

and.rhs983:                                       ; preds = %and.merge977
  %eq985 = icmp eq i64 %call946, 116, !dbg !147
  %eq.i64986 = zext i1 %eq985 to i64, !dbg !147
  %and.r987 = trunc i64 %eq.i64986 to i1, !dbg !147
  br label %and.merge984, !dbg !147

and.merge984:                                     ; preds = %and.rhs983, %and.merge977
  %and988 = phi i64 [ 0, %and.merge977 ], [ %eq.i64986, %and.rhs983 ], !dbg !147
  %and.l989 = trunc i64 %and988 to i1, !dbg !147
  br i1 %and.l989, label %and.rhs990, label %and.merge991, !dbg !147

and.rhs990:                                       ; preds = %and.merge984
  %eq992 = icmp eq i64 %call951, 105, !dbg !147
  %eq.i64993 = zext i1 %eq992 to i64, !dbg !147
  %and.r994 = trunc i64 %eq.i64993 to i1, !dbg !147
  br label %and.merge991, !dbg !147

and.merge991:                                     ; preds = %and.rhs990, %and.merge984
  %and995 = phi i64 [ 0, %and.merge984 ], [ %eq.i64993, %and.rhs990 ], !dbg !147
  %and.l996 = trunc i64 %and995 to i1, !dbg !147
  br i1 %and.l996, label %and.rhs997, label %and.merge998, !dbg !147

and.rhs997:                                       ; preds = %and.merge991
  %eq999 = icmp eq i64 %call956, 110, !dbg !147
  %eq.i641000 = zext i1 %eq999 to i64, !dbg !147
  %and.r1001 = trunc i64 %eq.i641000 to i1, !dbg !147
  br label %and.merge998, !dbg !147

and.merge998:                                     ; preds = %and.rhs997, %and.merge991
  %and1002 = phi i64 [ 0, %and.merge991 ], [ %eq.i641000, %and.rhs997 ], !dbg !147
  %and.l1003 = trunc i64 %and1002 to i1, !dbg !147
  br i1 %and.l1003, label %and.rhs1004, label %and.merge1005, !dbg !147

and.rhs1004:                                      ; preds = %and.merge998
  %eq1006 = icmp eq i64 %call961, 117, !dbg !147
  %eq.i641007 = zext i1 %eq1006 to i64, !dbg !147
  %and.r1008 = trunc i64 %eq.i641007 to i1, !dbg !147
  br label %and.merge1005, !dbg !147

and.merge1005:                                    ; preds = %and.rhs1004, %and.merge998
  %and1009 = phi i64 [ 0, %and.merge998 ], [ %eq.i641007, %and.rhs1004 ], !dbg !147
  %and.l1010 = trunc i64 %and1009 to i1, !dbg !147
  br i1 %and.l1010, label %and.rhs1011, label %and.merge1012, !dbg !147

and.rhs1011:                                      ; preds = %and.merge1005
  %eq1013 = icmp eq i64 %call965, 101, !dbg !147
  %eq.i641014 = zext i1 %eq1013 to i64, !dbg !147
  %and.r1015 = trunc i64 %eq.i641014 to i1, !dbg !147
  br label %and.merge1012, !dbg !147

and.merge1012:                                    ; preds = %and.rhs1011, %and.merge1005
  %and1016 = phi i64 [ 0, %and.merge1005 ], [ %eq.i641014, %and.rhs1011 ], !dbg !147
  %cond1017 = trunc i64 %and1016 to i1, !dbg !147
  br i1 %cond1017, label %then1018, label %else1019, !dbg !147

then1018:                                         ; preds = %and.merge1012
  ret i64 27, !dbg !150

else1019:                                         ; preds = %and.merge1012
  br label %merge1020, !dbg !150

merge1020:                                        ; preds = %else1019
  %eq1021 = icmp eq i64 %call931, 101, !dbg !150
  %eq.i641022 = zext i1 %eq1021 to i64, !dbg !150
  %and.l1023 = trunc i64 %eq.i641022 to i1, !dbg !150
  br i1 %and.l1023, label %and.rhs1024, label %and.merge1025, !dbg !150

and.rhs1024:                                      ; preds = %merge1020
  %eq1026 = icmp eq i64 %call936, 114, !dbg !150
  %eq.i641027 = zext i1 %eq1026 to i64, !dbg !150
  %and.r1028 = trunc i64 %eq.i641027 to i1, !dbg !150
  br label %and.merge1025, !dbg !150

and.merge1025:                                    ; preds = %and.rhs1024, %merge1020
  %and1029 = phi i64 [ 0, %merge1020 ], [ %eq.i641027, %and.rhs1024 ], !dbg !150
  %and.l1030 = trunc i64 %and1029 to i1, !dbg !150
  br i1 %and.l1030, label %and.rhs1031, label %and.merge1032, !dbg !150

and.rhs1031:                                      ; preds = %and.merge1025
  %eq1033 = icmp eq i64 %call941, 114, !dbg !150
  %eq.i641034 = zext i1 %eq1033 to i64, !dbg !150
  %and.r1035 = trunc i64 %eq.i641034 to i1, !dbg !150
  br label %and.merge1032, !dbg !150

and.merge1032:                                    ; preds = %and.rhs1031, %and.merge1025
  %and1036 = phi i64 [ 0, %and.merge1025 ], [ %eq.i641034, %and.rhs1031 ], !dbg !150
  %and.l1037 = trunc i64 %and1036 to i1, !dbg !150
  br i1 %and.l1037, label %and.rhs1038, label %and.merge1039, !dbg !150

and.rhs1038:                                      ; preds = %and.merge1032
  %eq1040 = icmp eq i64 %call946, 100, !dbg !150
  %eq.i641041 = zext i1 %eq1040 to i64, !dbg !150
  %and.r1042 = trunc i64 %eq.i641041 to i1, !dbg !150
  br label %and.merge1039, !dbg !150

and.merge1039:                                    ; preds = %and.rhs1038, %and.merge1032
  %and1043 = phi i64 [ 0, %and.merge1032 ], [ %eq.i641041, %and.rhs1038 ], !dbg !150
  %and.l1044 = trunc i64 %and1043 to i1, !dbg !150
  br i1 %and.l1044, label %and.rhs1045, label %and.merge1046, !dbg !150

and.rhs1045:                                      ; preds = %and.merge1039
  %eq1047 = icmp eq i64 %call951, 101, !dbg !150
  %eq.i641048 = zext i1 %eq1047 to i64, !dbg !150
  %and.r1049 = trunc i64 %eq.i641048 to i1, !dbg !150
  br label %and.merge1046, !dbg !150

and.merge1046:                                    ; preds = %and.rhs1045, %and.merge1039
  %and1050 = phi i64 [ 0, %and.merge1039 ], [ %eq.i641048, %and.rhs1045 ], !dbg !150
  %and.l1051 = trunc i64 %and1050 to i1, !dbg !150
  br i1 %and.l1051, label %and.rhs1052, label %and.merge1053, !dbg !150

and.rhs1052:                                      ; preds = %and.merge1046
  %eq1054 = icmp eq i64 %call956, 102, !dbg !150
  %eq.i641055 = zext i1 %eq1054 to i64, !dbg !150
  %and.r1056 = trunc i64 %eq.i641055 to i1, !dbg !150
  br label %and.merge1053, !dbg !150

and.merge1053:                                    ; preds = %and.rhs1052, %and.merge1046
  %and1057 = phi i64 [ 0, %and.merge1046 ], [ %eq.i641055, %and.rhs1052 ], !dbg !150
  %and.l1058 = trunc i64 %and1057 to i1, !dbg !150
  br i1 %and.l1058, label %and.rhs1059, label %and.merge1060, !dbg !150

and.rhs1059:                                      ; preds = %and.merge1053
  %eq1061 = icmp eq i64 %call961, 101, !dbg !150
  %eq.i641062 = zext i1 %eq1061 to i64, !dbg !150
  %and.r1063 = trunc i64 %eq.i641062 to i1, !dbg !150
  br label %and.merge1060, !dbg !150

and.merge1060:                                    ; preds = %and.rhs1059, %and.merge1053
  %and1064 = phi i64 [ 0, %and.merge1053 ], [ %eq.i641062, %and.rhs1059 ], !dbg !150
  %and.l1065 = trunc i64 %and1064 to i1, !dbg !150
  br i1 %and.l1065, label %and.rhs1066, label %and.merge1067, !dbg !150

and.rhs1066:                                      ; preds = %and.merge1060
  %eq1068 = icmp eq i64 %call965, 114, !dbg !150
  %eq.i641069 = zext i1 %eq1068 to i64, !dbg !150
  %and.r1070 = trunc i64 %eq.i641069 to i1, !dbg !150
  br label %and.merge1067, !dbg !150

and.merge1067:                                    ; preds = %and.rhs1066, %and.merge1060
  %and1071 = phi i64 [ 0, %and.merge1060 ], [ %eq.i641069, %and.rhs1066 ], !dbg !150
  %cond1072 = trunc i64 %and1071 to i1, !dbg !150
  br i1 %cond1072, label %then1073, label %else1074, !dbg !150

then1073:                                         ; preds = %and.merge1067
  ret i64 38, !dbg !151

else1074:                                         ; preds = %and.merge1067
  br label %merge1075, !dbg !151

merge1075:                                        ; preds = %else1074
  %eq1076 = icmp eq i64 %call931, 98, !dbg !151
  %eq.i641077 = zext i1 %eq1076 to i64, !dbg !151
  %and.l1078 = trunc i64 %eq.i641077 to i1, !dbg !151
  br i1 %and.l1078, label %and.rhs1079, label %and.merge1080, !dbg !151

and.rhs1079:                                      ; preds = %merge1075
  %eq1081 = icmp eq i64 %call936, 105, !dbg !151
  %eq.i641082 = zext i1 %eq1081 to i64, !dbg !151
  %and.r1083 = trunc i64 %eq.i641082 to i1, !dbg !151
  br label %and.merge1080, !dbg !151

and.merge1080:                                    ; preds = %and.rhs1079, %merge1075
  %and1084 = phi i64 [ 0, %merge1075 ], [ %eq.i641082, %and.rhs1079 ], !dbg !151
  %and.l1085 = trunc i64 %and1084 to i1, !dbg !151
  br i1 %and.l1085, label %and.rhs1086, label %and.merge1087, !dbg !151

and.rhs1086:                                      ; preds = %and.merge1080
  %eq1088 = icmp eq i64 %call941, 116, !dbg !151
  %eq.i641089 = zext i1 %eq1088 to i64, !dbg !151
  %and.r1090 = trunc i64 %eq.i641089 to i1, !dbg !151
  br label %and.merge1087, !dbg !151

and.merge1087:                                    ; preds = %and.rhs1086, %and.merge1080
  %and1091 = phi i64 [ 0, %and.merge1080 ], [ %eq.i641089, %and.rhs1086 ], !dbg !151
  %and.l1092 = trunc i64 %and1091 to i1, !dbg !151
  br i1 %and.l1092, label %and.rhs1093, label %and.merge1094, !dbg !151

and.rhs1093:                                      ; preds = %and.merge1087
  %eq1095 = icmp eq i64 %call946, 102, !dbg !151
  %eq.i641096 = zext i1 %eq1095 to i64, !dbg !151
  %and.r1097 = trunc i64 %eq.i641096 to i1, !dbg !151
  br label %and.merge1094, !dbg !151

and.merge1094:                                    ; preds = %and.rhs1093, %and.merge1087
  %and1098 = phi i64 [ 0, %and.merge1087 ], [ %eq.i641096, %and.rhs1093 ], !dbg !151
  %and.l1099 = trunc i64 %and1098 to i1, !dbg !151
  br i1 %and.l1099, label %and.rhs1100, label %and.merge1101, !dbg !151

and.rhs1100:                                      ; preds = %and.merge1094
  %eq1102 = icmp eq i64 %call951, 105, !dbg !151
  %eq.i641103 = zext i1 %eq1102 to i64, !dbg !151
  %and.r1104 = trunc i64 %eq.i641103 to i1, !dbg !151
  br label %and.merge1101, !dbg !151

and.merge1101:                                    ; preds = %and.rhs1100, %and.merge1094
  %and1105 = phi i64 [ 0, %and.merge1094 ], [ %eq.i641103, %and.rhs1100 ], !dbg !151
  %and.l1106 = trunc i64 %and1105 to i1, !dbg !151
  br i1 %and.l1106, label %and.rhs1107, label %and.merge1108, !dbg !151

and.rhs1107:                                      ; preds = %and.merge1101
  %eq1109 = icmp eq i64 %call956, 101, !dbg !151
  %eq.i641110 = zext i1 %eq1109 to i64, !dbg !151
  %and.r1111 = trunc i64 %eq.i641110 to i1, !dbg !151
  br label %and.merge1108, !dbg !151

and.merge1108:                                    ; preds = %and.rhs1107, %and.merge1101
  %and1112 = phi i64 [ 0, %and.merge1101 ], [ %eq.i641110, %and.rhs1107 ], !dbg !151
  %and.l1113 = trunc i64 %and1112 to i1, !dbg !151
  br i1 %and.l1113, label %and.rhs1114, label %and.merge1115, !dbg !151

and.rhs1114:                                      ; preds = %and.merge1108
  %eq1116 = icmp eq i64 %call961, 108, !dbg !151
  %eq.i641117 = zext i1 %eq1116 to i64, !dbg !151
  %and.r1118 = trunc i64 %eq.i641117 to i1, !dbg !151
  br label %and.merge1115, !dbg !151

and.merge1115:                                    ; preds = %and.rhs1114, %and.merge1108
  %and1119 = phi i64 [ 0, %and.merge1108 ], [ %eq.i641117, %and.rhs1114 ], !dbg !151
  %and.l1120 = trunc i64 %and1119 to i1, !dbg !151
  br i1 %and.l1120, label %and.rhs1121, label %and.merge1122, !dbg !151

and.rhs1121:                                      ; preds = %and.merge1115
  %eq1123 = icmp eq i64 %call965, 100, !dbg !151
  %eq.i641124 = zext i1 %eq1123 to i64, !dbg !151
  %and.r1125 = trunc i64 %eq.i641124 to i1, !dbg !151
  br label %and.merge1122, !dbg !151

and.merge1122:                                    ; preds = %and.rhs1121, %and.merge1115
  %and1126 = phi i64 [ 0, %and.merge1115 ], [ %eq.i641124, %and.rhs1121 ], !dbg !151
  %cond1127 = trunc i64 %and1126 to i1, !dbg !151
  br i1 %cond1127, label %then1128, label %else1129, !dbg !151

then1128:                                         ; preds = %and.merge1122
  ret i64 15, !dbg !152

else1129:                                         ; preds = %and.merge1122
  br label %merge1130, !dbg !152

merge1130:                                        ; preds = %else1129
  %eq1131 = icmp eq i64 %call931, 114, !dbg !152
  %eq.i641132 = zext i1 %eq1131 to i64, !dbg !152
  %and.l1133 = trunc i64 %eq.i641132 to i1, !dbg !152
  br i1 %and.l1133, label %and.rhs1134, label %and.merge1135, !dbg !152

and.rhs1134:                                      ; preds = %merge1130
  %eq1136 = icmp eq i64 %call936, 101, !dbg !152
  %eq.i641137 = zext i1 %eq1136 to i64, !dbg !152
  %and.r1138 = trunc i64 %eq.i641137 to i1, !dbg !152
  br label %and.merge1135, !dbg !152

and.merge1135:                                    ; preds = %and.rhs1134, %merge1130
  %and1139 = phi i64 [ 0, %merge1130 ], [ %eq.i641137, %and.rhs1134 ], !dbg !152
  %and.l1140 = trunc i64 %and1139 to i1, !dbg !152
  br i1 %and.l1140, label %and.rhs1141, label %and.merge1142, !dbg !152

and.rhs1141:                                      ; preds = %and.merge1135
  %eq1143 = icmp eq i64 %call941, 103, !dbg !152
  %eq.i641144 = zext i1 %eq1143 to i64, !dbg !152
  %and.r1145 = trunc i64 %eq.i641144 to i1, !dbg !152
  br label %and.merge1142, !dbg !152

and.merge1142:                                    ; preds = %and.rhs1141, %and.merge1135
  %and1146 = phi i64 [ 0, %and.merge1135 ], [ %eq.i641144, %and.rhs1141 ], !dbg !152
  %and.l1147 = trunc i64 %and1146 to i1, !dbg !152
  br i1 %and.l1147, label %and.rhs1148, label %and.merge1149, !dbg !152

and.rhs1148:                                      ; preds = %and.merge1142
  %eq1150 = icmp eq i64 %call946, 105, !dbg !152
  %eq.i641151 = zext i1 %eq1150 to i64, !dbg !152
  %and.r1152 = trunc i64 %eq.i641151 to i1, !dbg !152
  br label %and.merge1149, !dbg !152

and.merge1149:                                    ; preds = %and.rhs1148, %and.merge1142
  %and1153 = phi i64 [ 0, %and.merge1142 ], [ %eq.i641151, %and.rhs1148 ], !dbg !152
  %and.l1154 = trunc i64 %and1153 to i1, !dbg !152
  br i1 %and.l1154, label %and.rhs1155, label %and.merge1156, !dbg !152

and.rhs1155:                                      ; preds = %and.merge1149
  %eq1157 = icmp eq i64 %call951, 115, !dbg !152
  %eq.i641158 = zext i1 %eq1157 to i64, !dbg !152
  %and.r1159 = trunc i64 %eq.i641158 to i1, !dbg !152
  br label %and.merge1156, !dbg !152

and.merge1156:                                    ; preds = %and.rhs1155, %and.merge1149
  %and1160 = phi i64 [ 0, %and.merge1149 ], [ %eq.i641158, %and.rhs1155 ], !dbg !152
  %and.l1161 = trunc i64 %and1160 to i1, !dbg !152
  br i1 %and.l1161, label %and.rhs1162, label %and.merge1163, !dbg !152

and.rhs1162:                                      ; preds = %and.merge1156
  %eq1164 = icmp eq i64 %call956, 116, !dbg !152
  %eq.i641165 = zext i1 %eq1164 to i64, !dbg !152
  %and.r1166 = trunc i64 %eq.i641165 to i1, !dbg !152
  br label %and.merge1163, !dbg !152

and.merge1163:                                    ; preds = %and.rhs1162, %and.merge1156
  %and1167 = phi i64 [ 0, %and.merge1156 ], [ %eq.i641165, %and.rhs1162 ], !dbg !152
  %and.l1168 = trunc i64 %and1167 to i1, !dbg !152
  br i1 %and.l1168, label %and.rhs1169, label %and.merge1170, !dbg !152

and.rhs1169:                                      ; preds = %and.merge1163
  %eq1171 = icmp eq i64 %call961, 101, !dbg !152
  %eq.i641172 = zext i1 %eq1171 to i64, !dbg !152
  %and.r1173 = trunc i64 %eq.i641172 to i1, !dbg !152
  br label %and.merge1170, !dbg !152

and.merge1170:                                    ; preds = %and.rhs1169, %and.merge1163
  %and1174 = phi i64 [ 0, %and.merge1163 ], [ %eq.i641172, %and.rhs1169 ], !dbg !152
  %and.l1175 = trunc i64 %and1174 to i1, !dbg !152
  br i1 %and.l1175, label %and.rhs1176, label %and.merge1177, !dbg !152

and.rhs1176:                                      ; preds = %and.merge1170
  %eq1178 = icmp eq i64 %call965, 114, !dbg !152
  %eq.i641179 = zext i1 %eq1178 to i64, !dbg !152
  %and.r1180 = trunc i64 %eq.i641179 to i1, !dbg !152
  br label %and.merge1177, !dbg !152

and.merge1177:                                    ; preds = %and.rhs1176, %and.merge1170
  %and1181 = phi i64 [ 0, %and.merge1170 ], [ %eq.i641179, %and.rhs1176 ], !dbg !152
  %cond1182 = trunc i64 %and1181 to i1, !dbg !152
  br i1 %cond1182, label %then1183, label %else1184, !dbg !152

then1183:                                         ; preds = %and.merge1177
  ret i64 16, !dbg !149

else1184:                                         ; preds = %and.merge1177
  br label %merge1185, !dbg !149

merge1185:                                        ; preds = %else1184
  br label %merge927, !dbg !149

then1190:                                         ; preds = %merge927
  %name1193 = load ptr, ptr %name, align 8, !dbg !153
  %v.i641194 = ptrtoint ptr %name1193 to i64, !dbg !153
  %a.ptr1195 = inttoptr i64 %v.i641194 to ptr, !dbg !153
  %call1196 = call i64 @byte_at(ptr %a.ptr1195, i64 0), !dbg !153
  %c01197 = alloca i64, align 8, !dbg !153
  store i64 %call1196, ptr %c01197, align 8, !dbg !153
    #dbg_declare(ptr %c01197, !52, !DIExpression(), !154)
  %eq1198 = icmp eq i64 %call1196, 117, !dbg !153
  %eq.i641199 = zext i1 %eq1198 to i64, !dbg !153
  %cond1200 = trunc i64 %eq.i641199 to i1, !dbg !153
  br i1 %cond1200, label %then1201, label %else1202, !dbg !153

else1191:                                         ; preds = %merge927
  br label %merge1192, !dbg !155

merge1192:                                        ; preds = %else1191, %merge1203
  %ifval1299 = phi i64 [ %ifval1298, %merge1203 ], [ 0, %else1191 ], !dbg !155
  ret i64 3, !dbg !156

then1201:                                         ; preds = %then1190
  %name1204 = load ptr, ptr %name, align 8, !dbg !157
  %v.i641205 = ptrtoint ptr %name1204 to i64, !dbg !157
  %a.ptr1206 = inttoptr i64 %v.i641205 to ptr, !dbg !157
  %call1207 = call i64 @byte_at(ptr %a.ptr1206, i64 1), !dbg !157
  %c11208 = alloca i64, align 8, !dbg !157
  store i64 %call1207, ptr %c11208, align 8, !dbg !157
    #dbg_declare(ptr %c11208, !53, !DIExpression(), !158)
  %name1209 = load ptr, ptr %name, align 8, !dbg !159
  %v.i641210 = ptrtoint ptr %name1209 to i64, !dbg !159
  %a.ptr1211 = inttoptr i64 %v.i641210 to ptr, !dbg !159
  %call1212 = call i64 @byte_at(ptr %a.ptr1211, i64 2), !dbg !159
  %c21213 = alloca i64, align 8, !dbg !159
  store i64 %call1212, ptr %c21213, align 8, !dbg !159
    #dbg_declare(ptr %c21213, !54, !DIExpression(), !160)
  %name1214 = load ptr, ptr %name, align 8, !dbg !161
  %v.i641215 = ptrtoint ptr %name1214 to i64, !dbg !161
  %a.ptr1216 = inttoptr i64 %v.i641215 to ptr, !dbg !161
  %call1217 = call i64 @byte_at(ptr %a.ptr1216, i64 3), !dbg !161
  %c31218 = alloca i64, align 8, !dbg !161
  store i64 %call1217, ptr %c31218, align 8, !dbg !161
    #dbg_declare(ptr %c31218, !55, !DIExpression(), !162)
  %name1219 = load ptr, ptr %name, align 8, !dbg !163
  %v.i641220 = ptrtoint ptr %name1219 to i64, !dbg !163
  %a.ptr1221 = inttoptr i64 %v.i641220 to ptr, !dbg !163
  %call1222 = call i64 @byte_at(ptr %a.ptr1221, i64 4), !dbg !163
  %c41223 = alloca i64, align 8, !dbg !163
  store i64 %call1222, ptr %c41223, align 8, !dbg !163
    #dbg_declare(ptr %c41223, !56, !DIExpression(), !164)
  %name1224 = load ptr, ptr %name, align 8, !dbg !165
  %v.i641225 = ptrtoint ptr %name1224 to i64, !dbg !165
  %a.ptr1226 = inttoptr i64 %v.i641225 to ptr, !dbg !165
  %call1227 = call i64 @byte_at(ptr %a.ptr1226, i64 5), !dbg !165
  %c51228 = alloca i64, align 8, !dbg !165
  store i64 %call1227, ptr %c51228, align 8, !dbg !165
    #dbg_declare(ptr %c51228, !57, !DIExpression(), !166)
  %name1229 = load ptr, ptr %name, align 8, !dbg !167
  %v.i641230 = ptrtoint ptr %name1229 to i64, !dbg !167
  %a.ptr1231 = inttoptr i64 %v.i641230 to ptr, !dbg !167
  %call1232 = call i64 @byte_at(ptr %a.ptr1231, i64 6), !dbg !167
  %c61233 = alloca i64, align 8, !dbg !167
  store i64 %call1232, ptr %c61233, align 8, !dbg !167
    #dbg_declare(ptr %c61233, !58, !DIExpression(), !168)
  %name1234 = load ptr, ptr %name, align 8, !dbg !169
  %v.i641235 = ptrtoint ptr %name1234 to i64, !dbg !169
  %a.ptr1236 = inttoptr i64 %v.i641235 to ptr, !dbg !169
  %call1237 = call i64 @byte_at(ptr %a.ptr1236, i64 7), !dbg !169
  %c71238 = alloca i64, align 8, !dbg !169
  store i64 %call1237, ptr %c71238, align 8, !dbg !169
    #dbg_declare(ptr %c71238, !59, !DIExpression(), !170)
  %name1239 = load ptr, ptr %name, align 8, !dbg !171
  %v.i641240 = ptrtoint ptr %name1239 to i64, !dbg !171
  %a.ptr1241 = inttoptr i64 %v.i641240 to ptr, !dbg !171
  %call1242 = call i64 @byte_at(ptr %a.ptr1241, i64 8), !dbg !171
  %c8 = alloca i64, align 8, !dbg !171
  store i64 %call1242, ptr %c8, align 8, !dbg !171
    #dbg_declare(ptr %c8, !60, !DIExpression(), !172)
  %eq1243 = icmp eq i64 %call1207, 110, !dbg !171
  %eq.i641244 = zext i1 %eq1243 to i64, !dbg !171
  %and.l1245 = trunc i64 %eq.i641244 to i1, !dbg !171
  br i1 %and.l1245, label %and.rhs1246, label %and.merge1247, !dbg !171

else1202:                                         ; preds = %then1190
  br label %merge1203, !dbg !155

merge1203:                                        ; preds = %else1202, %merge1297
  %ifval1298 = phi i64 [ 0, %merge1297 ], [ 0, %else1202 ], !dbg !155
  br label %merge1192, !dbg !155

and.rhs1246:                                      ; preds = %then1201
  %eq1248 = icmp eq i64 %call1212, 100, !dbg !171
  %eq.i641249 = zext i1 %eq1248 to i64, !dbg !171
  %and.r1250 = trunc i64 %eq.i641249 to i1, !dbg !171
  br label %and.merge1247, !dbg !171

and.merge1247:                                    ; preds = %and.rhs1246, %then1201
  %and1251 = phi i64 [ 0, %then1201 ], [ %eq.i641249, %and.rhs1246 ], !dbg !171
  %and.l1252 = trunc i64 %and1251 to i1, !dbg !171
  br i1 %and.l1252, label %and.rhs1253, label %and.merge1254, !dbg !171

and.rhs1253:                                      ; preds = %and.merge1247
  %eq1255 = icmp eq i64 %call1217, 101, !dbg !171
  %eq.i641256 = zext i1 %eq1255 to i64, !dbg !171
  %and.r1257 = trunc i64 %eq.i641256 to i1, !dbg !171
  br label %and.merge1254, !dbg !171

and.merge1254:                                    ; preds = %and.rhs1253, %and.merge1247
  %and1258 = phi i64 [ 0, %and.merge1247 ], [ %eq.i641256, %and.rhs1253 ], !dbg !171
  %and.l1259 = trunc i64 %and1258 to i1, !dbg !171
  br i1 %and.l1259, label %and.rhs1260, label %and.merge1261, !dbg !171

and.rhs1260:                                      ; preds = %and.merge1254
  %eq1262 = icmp eq i64 %call1222, 102, !dbg !171
  %eq.i641263 = zext i1 %eq1262 to i64, !dbg !171
  %and.r1264 = trunc i64 %eq.i641263 to i1, !dbg !171
  br label %and.merge1261, !dbg !171

and.merge1261:                                    ; preds = %and.rhs1260, %and.merge1254
  %and1265 = phi i64 [ 0, %and.merge1254 ], [ %eq.i641263, %and.rhs1260 ], !dbg !171
  %and.l1266 = trunc i64 %and1265 to i1, !dbg !171
  br i1 %and.l1266, label %and.rhs1267, label %and.merge1268, !dbg !171

and.rhs1267:                                      ; preds = %and.merge1261
  %eq1269 = icmp eq i64 %call1227, 105, !dbg !171
  %eq.i641270 = zext i1 %eq1269 to i64, !dbg !171
  %and.r1271 = trunc i64 %eq.i641270 to i1, !dbg !171
  br label %and.merge1268, !dbg !171

and.merge1268:                                    ; preds = %and.rhs1267, %and.merge1261
  %and1272 = phi i64 [ 0, %and.merge1261 ], [ %eq.i641270, %and.rhs1267 ], !dbg !171
  %and.l1273 = trunc i64 %and1272 to i1, !dbg !171
  br i1 %and.l1273, label %and.rhs1274, label %and.merge1275, !dbg !171

and.rhs1274:                                      ; preds = %and.merge1268
  %eq1276 = icmp eq i64 %call1232, 110, !dbg !171
  %eq.i641277 = zext i1 %eq1276 to i64, !dbg !171
  %and.r1278 = trunc i64 %eq.i641277 to i1, !dbg !171
  br label %and.merge1275, !dbg !171

and.merge1275:                                    ; preds = %and.rhs1274, %and.merge1268
  %and1279 = phi i64 [ 0, %and.merge1268 ], [ %eq.i641277, %and.rhs1274 ], !dbg !171
  %and.l1280 = trunc i64 %and1279 to i1, !dbg !171
  br i1 %and.l1280, label %and.rhs1281, label %and.merge1282, !dbg !171

and.rhs1281:                                      ; preds = %and.merge1275
  %eq1283 = icmp eq i64 %call1237, 101, !dbg !171
  %eq.i641284 = zext i1 %eq1283 to i64, !dbg !171
  %and.r1285 = trunc i64 %eq.i641284 to i1, !dbg !171
  br label %and.merge1282, !dbg !171

and.merge1282:                                    ; preds = %and.rhs1281, %and.merge1275
  %and1286 = phi i64 [ 0, %and.merge1275 ], [ %eq.i641284, %and.rhs1281 ], !dbg !171
  %and.l1287 = trunc i64 %and1286 to i1, !dbg !171
  br i1 %and.l1287, label %and.rhs1288, label %and.merge1289, !dbg !171

and.rhs1288:                                      ; preds = %and.merge1282
  %eq1290 = icmp eq i64 %call1242, 100, !dbg !171
  %eq.i641291 = zext i1 %eq1290 to i64, !dbg !171
  %and.r1292 = trunc i64 %eq.i641291 to i1, !dbg !171
  br label %and.merge1289, !dbg !171

and.merge1289:                                    ; preds = %and.rhs1288, %and.merge1282
  %and1293 = phi i64 [ 0, %and.merge1282 ], [ %eq.i641291, %and.rhs1288 ], !dbg !171
  %cond1294 = trunc i64 %and1293 to i1, !dbg !171
  br i1 %cond1294, label %then1295, label %else1296, !dbg !171

then1295:                                         ; preds = %and.merge1289
  ret i64 35, !dbg !155

else1296:                                         ; preds = %and.merge1289
  br label %merge1297, !dbg !155

merge1297:                                        ; preds = %else1296
  br label %merge1203, !dbg !155
}

define ptr @token_name(i64 %0) !dbg !173 {
entry:
  %kind = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %kind, align 8, !dbg !156
  %kind1 = load i64, ptr %kind, align 8, !dbg !156
  %match.res = alloca i64, align 8, !dbg !156
  store i64 0, ptr %match.res, align 8, !dbg !156
  %tag = and i64 %kind1, 255, !dbg !156
  %match.cmp = icmp eq i64 %tag, 0, !dbg !156
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !156

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !174
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), !dbg !175

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !176

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !176
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !176

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !177

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !177
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !177

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !178

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !178
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !178

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !179

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !179
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !179

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !180

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !180
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !180

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !181

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !181
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !181

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !182

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !182
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !182

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !183

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !183
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !183

match.arm23:                                      ; preds = %match.next22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !184

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !184
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !184

match.arm26:                                      ; preds = %match.next25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !185

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !185
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !185

match.arm29:                                      ; preds = %match.next28
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !186

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !186
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !186

match.arm32:                                      ; preds = %match.next31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !187

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !187
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !187

match.arm35:                                      ; preds = %match.next34
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !188

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !188
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !188

match.arm38:                                      ; preds = %match.next37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !189

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !189
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !189

match.arm41:                                      ; preds = %match.next40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !190

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !190
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !190

match.arm44:                                      ; preds = %match.next43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !191

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !191
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !191

match.arm47:                                      ; preds = %match.next46
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !192

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !192
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !192

match.arm50:                                      ; preds = %match.next49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !193

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !193
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !193

match.arm53:                                      ; preds = %match.next52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !194

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !194
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !194

match.arm56:                                      ; preds = %match.next55
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !195

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !195
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !195

match.arm59:                                      ; preds = %match.next58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !196

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !196
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !196

match.arm62:                                      ; preds = %match.next61
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !197

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !197
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !197

match.arm65:                                      ; preds = %match.next64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !198

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !198
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !198

match.arm68:                                      ; preds = %match.next67
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !199

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !199
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !199

match.arm71:                                      ; preds = %match.next70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !200

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !200
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !200

match.arm74:                                      ; preds = %match.next73
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !201

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !201
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !201

match.arm77:                                      ; preds = %match.next76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !202

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !202
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !202

match.arm80:                                      ; preds = %match.next79
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !203

match.next82:                                     ; preds = %match.next79
  %match.cmp84 = icmp eq i64 %tag, 28, !dbg !203
  br i1 %match.cmp84, label %match.arm83, label %match.next85, !dbg !203

match.arm83:                                      ; preds = %match.next82
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !204

match.next85:                                     ; preds = %match.next82
  %match.cmp87 = icmp eq i64 %tag, 29, !dbg !204
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !204

match.arm86:                                      ; preds = %match.next85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !205

match.next88:                                     ; preds = %match.next85
  %match.cmp90 = icmp eq i64 %tag, 30, !dbg !205
  br i1 %match.cmp90, label %match.arm89, label %match.next91, !dbg !205

match.arm89:                                      ; preds = %match.next88
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !206

match.next91:                                     ; preds = %match.next88
  %match.cmp93 = icmp eq i64 %tag, 31, !dbg !206
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !206

match.arm92:                                      ; preds = %match.next91
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !207

match.next94:                                     ; preds = %match.next91
  %match.cmp96 = icmp eq i64 %tag, 32, !dbg !207
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !207

match.arm95:                                      ; preds = %match.next94
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !208

match.next97:                                     ; preds = %match.next94
  %match.cmp99 = icmp eq i64 %tag, 33, !dbg !208
  br i1 %match.cmp99, label %match.arm98, label %match.next100, !dbg !208

match.arm98:                                      ; preds = %match.next97
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !209

match.next100:                                    ; preds = %match.next97
  %match.cmp102 = icmp eq i64 %tag, 34, !dbg !209
  br i1 %match.cmp102, label %match.arm101, label %match.next103, !dbg !209

match.arm101:                                     ; preds = %match.next100
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !210

match.next103:                                    ; preds = %match.next100
  %match.cmp105 = icmp eq i64 %tag, 35, !dbg !210
  br i1 %match.cmp105, label %match.arm104, label %match.next106, !dbg !210

match.arm104:                                     ; preds = %match.next103
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !211

match.next106:                                    ; preds = %match.next103
  %match.cmp108 = icmp eq i64 %tag, 36, !dbg !211
  br i1 %match.cmp108, label %match.arm107, label %match.next109, !dbg !211

match.arm107:                                     ; preds = %match.next106
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !212

match.next109:                                    ; preds = %match.next106
  %match.cmp111 = icmp eq i64 %tag, 37, !dbg !212
  br i1 %match.cmp111, label %match.arm110, label %match.next112, !dbg !212

match.arm110:                                     ; preds = %match.next109
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !213

match.next112:                                    ; preds = %match.next109
  %match.cmp114 = icmp eq i64 %tag, 38, !dbg !213
  br i1 %match.cmp114, label %match.arm113, label %match.next115, !dbg !213

match.arm113:                                     ; preds = %match.next112
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !214

match.next115:                                    ; preds = %match.next112
  %match.cmp117 = icmp eq i64 %tag, 39, !dbg !214
  br i1 %match.cmp117, label %match.arm116, label %match.next118, !dbg !214

match.arm116:                                     ; preds = %match.next115
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !215

match.next118:                                    ; preds = %match.next115
  %match.cmp120 = icmp eq i64 %tag, 40, !dbg !215
  br i1 %match.cmp120, label %match.arm119, label %match.next121, !dbg !215

match.arm119:                                     ; preds = %match.next118
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !216

match.next121:                                    ; preds = %match.next118
  %match.cmp123 = icmp eq i64 %tag, 41, !dbg !216
  br i1 %match.cmp123, label %match.arm122, label %match.next124, !dbg !216

match.arm122:                                     ; preds = %match.next121
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !217

match.next124:                                    ; preds = %match.next121
  %match.cmp126 = icmp eq i64 %tag, 42, !dbg !217
  br i1 %match.cmp126, label %match.arm125, label %match.next127, !dbg !217

match.arm125:                                     ; preds = %match.next124
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !218

match.next127:                                    ; preds = %match.next124
  %match.cmp129 = icmp eq i64 %tag, 43, !dbg !218
  br i1 %match.cmp129, label %match.arm128, label %match.next130, !dbg !218

match.arm128:                                     ; preds = %match.next127
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !219

match.next130:                                    ; preds = %match.next127
  %match.cmp132 = icmp eq i64 %tag, 44, !dbg !219
  br i1 %match.cmp132, label %match.arm131, label %match.next133, !dbg !219

match.arm131:                                     ; preds = %match.next130
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !220

match.next133:                                    ; preds = %match.next130
  %match.cmp135 = icmp eq i64 %tag, 45, !dbg !220
  br i1 %match.cmp135, label %match.arm134, label %match.next136, !dbg !220

match.arm134:                                     ; preds = %match.next133
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !221

match.next136:                                    ; preds = %match.next133
  %match.cmp138 = icmp eq i64 %tag, 46, !dbg !221
  br i1 %match.cmp138, label %match.arm137, label %match.next139, !dbg !221

match.arm137:                                     ; preds = %match.next136
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !222

match.next139:                                    ; preds = %match.next136
  %match.cmp141 = icmp eq i64 %tag, 47, !dbg !222
  br i1 %match.cmp141, label %match.arm140, label %match.next142, !dbg !222

match.arm140:                                     ; preds = %match.next139
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !223

match.next142:                                    ; preds = %match.next139
  %match.cmp144 = icmp eq i64 %tag, 48, !dbg !223
  br i1 %match.cmp144, label %match.arm143, label %match.next145, !dbg !223

match.arm143:                                     ; preds = %match.next142
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !224

match.next145:                                    ; preds = %match.next142
  %match.cmp147 = icmp eq i64 %tag, 49, !dbg !224
  br i1 %match.cmp147, label %match.arm146, label %match.next148, !dbg !224

match.arm146:                                     ; preds = %match.next145
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !225

match.next148:                                    ; preds = %match.next145
  %match.cmp150 = icmp eq i64 %tag, 50, !dbg !225
  br i1 %match.cmp150, label %match.arm149, label %match.next151, !dbg !225

match.arm149:                                     ; preds = %match.next148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), !dbg !226

match.next151:                                    ; preds = %match.next148
  %match.cmp153 = icmp eq i64 %tag, 51, !dbg !226
  br i1 %match.cmp153, label %match.arm152, label %match.next154, !dbg !226

match.arm152:                                     ; preds = %match.next151
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), !dbg !227

match.next154:                                    ; preds = %match.next151
  %match.cmp156 = icmp eq i64 %tag, 52, !dbg !227
  br i1 %match.cmp156, label %match.arm155, label %match.next157, !dbg !227

match.arm155:                                     ; preds = %match.next154
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), !dbg !228

match.next157:                                    ; preds = %match.next154
  %match.cmp159 = icmp eq i64 %tag, 53, !dbg !228
  br i1 %match.cmp159, label %match.arm158, label %match.next160, !dbg !228

match.arm158:                                     ; preds = %match.next157
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), !dbg !229

match.next160:                                    ; preds = %match.next157
  %match.cmp162 = icmp eq i64 %tag, 54, !dbg !229
  br i1 %match.cmp162, label %match.arm161, label %match.next163, !dbg !229

match.arm161:                                     ; preds = %match.next160
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), !dbg !230

match.next163:                                    ; preds = %match.next160
  %match.cmp165 = icmp eq i64 %tag, 55, !dbg !230
  br i1 %match.cmp165, label %match.arm164, label %match.next166, !dbg !230

match.arm164:                                     ; preds = %match.next163
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), !dbg !231

match.next166:                                    ; preds = %match.next163
  %match.cmp168 = icmp eq i64 %tag, 56, !dbg !231
  br i1 %match.cmp168, label %match.arm167, label %match.next169, !dbg !231

match.arm167:                                     ; preds = %match.next166
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), !dbg !232

match.next169:                                    ; preds = %match.next166
  %match.cmp171 = icmp eq i64 %tag, 57, !dbg !232
  br i1 %match.cmp171, label %match.arm170, label %match.next172, !dbg !232

match.arm170:                                     ; preds = %match.next169
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !233

match.next172:                                    ; preds = %match.next169
  %match.cmp174 = icmp eq i64 %tag, 58, !dbg !233
  br i1 %match.cmp174, label %match.arm173, label %match.next175, !dbg !233

match.arm173:                                     ; preds = %match.next172
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !234

match.next175:                                    ; preds = %match.next172
  %match.cmp177 = icmp eq i64 %tag, 59, !dbg !234
  br i1 %match.cmp177, label %match.arm176, label %match.next178, !dbg !234

match.arm176:                                     ; preds = %match.next175
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), !dbg !235

match.next178:                                    ; preds = %match.next175
  %match.cmp180 = icmp eq i64 %tag, 60, !dbg !235
  br i1 %match.cmp180, label %match.arm179, label %match.next181, !dbg !235

match.arm179:                                     ; preds = %match.next178
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), !dbg !236

match.next181:                                    ; preds = %match.next178
  %match.cmp183 = icmp eq i64 %tag, 61, !dbg !236
  br i1 %match.cmp183, label %match.arm182, label %match.next184, !dbg !236

match.arm182:                                     ; preds = %match.next181
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), !dbg !237

match.next184:                                    ; preds = %match.next181
  %match.cmp186 = icmp eq i64 %tag, 62, !dbg !237
  br i1 %match.cmp186, label %match.arm185, label %match.next187, !dbg !237

match.arm185:                                     ; preds = %match.next184
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), !dbg !238

match.next187:                                    ; preds = %match.next184
  %match.cmp189 = icmp eq i64 %tag, 63, !dbg !238
  br i1 %match.cmp189, label %match.arm188, label %match.next190, !dbg !238

match.arm188:                                     ; preds = %match.next187
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), !dbg !239

match.next190:                                    ; preds = %match.next187
  %match.cmp192 = icmp eq i64 %tag, 64, !dbg !239
  br i1 %match.cmp192, label %match.arm191, label %match.next193, !dbg !239

match.arm191:                                     ; preds = %match.next190
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), !dbg !240

match.next193:                                    ; preds = %match.next190
  %match.cmp195 = icmp eq i64 %tag, 65, !dbg !240
  br i1 %match.cmp195, label %match.arm194, label %match.next196, !dbg !240

match.arm194:                                     ; preds = %match.next193
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), !dbg !241

match.next196:                                    ; preds = %match.next193
  %match.cmp198 = icmp eq i64 %tag, 66, !dbg !241
  br i1 %match.cmp198, label %match.arm197, label %match.next199, !dbg !241

match.arm197:                                     ; preds = %match.next196
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), !dbg !242

match.next199:                                    ; preds = %match.next196
  %match.cmp201 = icmp eq i64 %tag, 67, !dbg !242
  br i1 %match.cmp201, label %match.arm200, label %match.next202, !dbg !242

match.arm200:                                     ; preds = %match.next199
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !243

match.next202:                                    ; preds = %match.next199
  %match.cmp204 = icmp eq i64 %tag, 68, !dbg !243
  br i1 %match.cmp204, label %match.arm203, label %match.next205, !dbg !243

match.arm203:                                     ; preds = %match.next202
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !244

match.next205:                                    ; preds = %match.next202
  %match.cmp207 = icmp eq i64 %tag, 69, !dbg !244
  br i1 %match.cmp207, label %match.arm206, label %match.next208, !dbg !244

match.arm206:                                     ; preds = %match.next205
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), !dbg !245

match.next208:                                    ; preds = %match.next205
  %match.cmp210 = icmp eq i64 %tag, 70, !dbg !245
  br i1 %match.cmp210, label %match.arm209, label %match.next211, !dbg !245

match.arm209:                                     ; preds = %match.next208
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !246

match.next211:                                    ; preds = %match.next208
  %match.cmp213 = icmp eq i64 %tag, 71, !dbg !246
  br i1 %match.cmp213, label %match.arm212, label %match.next214, !dbg !246

match.arm212:                                     ; preds = %match.next211
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), !dbg !247

match.next214:                                    ; preds = %match.next211
  %match.cmp216 = icmp eq i64 %tag, 72, !dbg !247
  br i1 %match.cmp216, label %match.arm215, label %match.next217, !dbg !247

match.arm215:                                     ; preds = %match.next214
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), !dbg !248

match.next217:                                    ; preds = %match.next214
  %match.cmp219 = icmp eq i64 %tag, 73, !dbg !248
  br i1 %match.cmp219, label %match.arm218, label %match.next220, !dbg !248

match.arm218:                                     ; preds = %match.next217
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), !dbg !249

match.next220:                                    ; preds = %match.next217
  %match.cmp222 = icmp eq i64 %tag, 74, !dbg !249
  br i1 %match.cmp222, label %match.arm221, label %match.next223, !dbg !249

match.arm221:                                     ; preds = %match.next220
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), !dbg !250

match.next223:                                    ; preds = %match.next220
  %match.cmp225 = icmp eq i64 %tag, 75, !dbg !250
  br i1 %match.cmp225, label %match.arm224, label %match.next226, !dbg !250

match.arm224:                                     ; preds = %match.next223
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !251

match.next226:                                    ; preds = %match.next223
  %match.cmp228 = icmp eq i64 %tag, 76, !dbg !251
  br i1 %match.cmp228, label %match.arm227, label %match.next229, !dbg !251

match.arm227:                                     ; preds = %match.next226
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), !dbg !252

match.next229:                                    ; preds = %match.next226
  %match.cmp231 = icmp eq i64 %tag, 77, !dbg !252
  br i1 %match.cmp231, label %match.arm230, label %match.next232, !dbg !252

match.arm230:                                     ; preds = %match.next229
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !253

match.next232:                                    ; preds = %match.next229
  %match.cmp234 = icmp eq i64 %tag, 78, !dbg !253
  br i1 %match.cmp234, label %match.arm233, label %match.next235, !dbg !253

match.arm233:                                     ; preds = %match.next232
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !254

match.next235:                                    ; preds = %match.next232
  %match.cmp237 = icmp eq i64 %tag, 89, !dbg !254
  br i1 %match.cmp237, label %match.arm236, label %match.next238, !dbg !254

match.arm236:                                     ; preds = %match.next235
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !255

match.next238:                                    ; preds = %match.next235
  %match.cmp240 = icmp eq i64 %tag, 90, !dbg !255
  br i1 %match.cmp240, label %match.arm239, label %match.next241, !dbg !255

match.arm239:                                     ; preds = %match.next238
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !256

match.next241:                                    ; preds = %match.next238
  %match.cmp243 = icmp eq i64 %tag, 91, !dbg !256
  br i1 %match.cmp243, label %match.arm242, label %match.next244, !dbg !256

match.arm242:                                     ; preds = %match.next241
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !257

match.next244:                                    ; preds = %match.next241
  %match.cmp246 = icmp eq i64 %tag, 92, !dbg !257
  br i1 %match.cmp246, label %match.arm245, label %match.next247, !dbg !257

match.arm245:                                     ; preds = %match.next244
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !258

match.next247:                                    ; preds = %match.next244
  %match.cmp249 = icmp eq i64 %tag, 93, !dbg !258
  br i1 %match.cmp249, label %match.arm248, label %match.next250, !dbg !258

match.arm248:                                     ; preds = %match.next247
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !259

match.next250:                                    ; preds = %match.next247
  %match.cmp252 = icmp eq i64 %tag, 94, !dbg !259
  br i1 %match.cmp252, label %match.arm251, label %match.next253, !dbg !259

match.arm251:                                     ; preds = %match.next250
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), !dbg !260

match.next253:                                    ; preds = %match.next250
  %match.cmp255 = icmp eq i64 %tag, 95, !dbg !260
  br i1 %match.cmp255, label %match.arm254, label %match.next256, !dbg !260

match.arm254:                                     ; preds = %match.next253
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !261

match.next256:                                    ; preds = %match.next253
  %match.cmp258 = icmp eq i64 %tag, 96, !dbg !261
  br i1 %match.cmp258, label %match.arm257, label %match.next259, !dbg !261

match.arm257:                                     ; preds = %match.next256
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !262

match.next259:                                    ; preds = %match.next256
  %match.cmp261 = icmp eq i64 %tag, 97, !dbg !262
  br i1 %match.cmp261, label %match.arm260, label %match.next262, !dbg !262

match.arm260:                                     ; preds = %match.next259
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), !dbg !263

match.next262:                                    ; preds = %match.next259
  %match.cmp264 = icmp eq i64 %tag, 98, !dbg !263
  br i1 %match.cmp264, label %match.arm263, label %match.next265, !dbg !263

match.arm263:                                     ; preds = %match.next262
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), !dbg !264

match.next265:                                    ; preds = %match.next262
  br label %match.arm266, !dbg !264

match.arm266:                                     ; preds = %match.next265
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !174
}

define i1 @ends_stmt(i64 %0) !dbg !265 {
entry:
  %kind = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %kind, align 8, !dbg !175
  %kind1 = load i64, ptr %kind, align 8, !dbg !175
  %match.res = alloca i64, align 8, !dbg !175
  store i64 0, ptr %match.res, align 8, !dbg !175
  %tag = and i64 %kind1, 255, !dbg !175
  %match.cmp = icmp eq i64 %tag, 3, !dbg !175
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !175

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !266
  ret i1 false, !dbg !267

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !268

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !268
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !268

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !269

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 5, !dbg !269
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !269

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !270

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 6, !dbg !270
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !270

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !271

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 7, !dbg !271
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !271

match.arm11:                                      ; preds = %match.next10
  ret i1 true, !dbg !272

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 8, !dbg !272
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !272

match.arm14:                                      ; preds = %match.next13
  ret i1 true, !dbg !273

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 9, !dbg !273
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !273

match.arm17:                                      ; preds = %match.next16
  ret i1 true, !dbg !274

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 33, !dbg !274
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !274

match.arm20:                                      ; preds = %match.next19
  ret i1 true, !dbg !275

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 34, !dbg !275
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !275

match.arm23:                                      ; preds = %match.next22
  ret i1 true, !dbg !276

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 35, !dbg !276
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !276

match.arm26:                                      ; preds = %match.next25
  ret i1 true, !dbg !277

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 19, !dbg !277
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !277

match.arm29:                                      ; preds = %match.next28
  ret i1 true, !dbg !278

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 26, !dbg !278
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !278

match.arm32:                                      ; preds = %match.next31
  ret i1 true, !dbg !279

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 27, !dbg !279
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !279

match.arm35:                                      ; preds = %match.next34
  ret i1 true, !dbg !280

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 41, !dbg !280
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !280

match.arm38:                                      ; preds = %match.next37
  ret i1 true, !dbg !281

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 49, !dbg !281
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !281

match.arm41:                                      ; preds = %match.next40
  ret i1 true, !dbg !282

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 51, !dbg !282
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !282

match.arm44:                                      ; preds = %match.next43
  ret i1 true, !dbg !283

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 53, !dbg !283
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !283

match.arm47:                                      ; preds = %match.next46
  ret i1 true, !dbg !284

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 65, !dbg !284
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !284

match.arm50:                                      ; preds = %match.next49
  ret i1 true, !dbg !285

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 78, !dbg !285
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !285

match.arm53:                                      ; preds = %match.next52
  ret i1 true, !dbg !286

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 89, !dbg !286
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !286

match.arm56:                                      ; preds = %match.next55
  ret i1 true, !dbg !287

match.next58:                                     ; preds = %match.next55
  br label %match.arm59, !dbg !287

match.arm59:                                      ; preds = %match.next58
  ret i1 false, !dbg !266
}

define i1 @is_keyword(i64 %0) !dbg !288 {
entry:
  %kind = alloca i64, align 8, !dbg !267
  store i64 %0, ptr %kind, align 8, !dbg !267
  %kind1 = load i64, ptr %kind, align 8, !dbg !267
  %match.res = alloca i64, align 8, !dbg !267
  store i64 0, ptr %match.res, align 8, !dbg !267
  %tag = and i64 %kind1, 255, !dbg !267
  %match.cmp = icmp eq i64 %tag, 10, !dbg !267
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !267

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !289
  ret i1 false, !dbg !290

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !291

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 11, !dbg !291
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !291

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !292

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 12, !dbg !292
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !292

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !293

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 13, !dbg !293
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !293

match.arm8:                                       ; preds = %match.next7
  ret i1 true, !dbg !294

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 14, !dbg !294
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !294

match.arm11:                                      ; preds = %match.next10
  ret i1 true, !dbg !295

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 15, !dbg !295
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !295

match.arm14:                                      ; preds = %match.next13
  ret i1 true, !dbg !296

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 16, !dbg !296
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !296

match.arm17:                                      ; preds = %match.next16
  ret i1 true, !dbg !297

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 17, !dbg !297
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !297

match.arm20:                                      ; preds = %match.next19
  ret i1 true, !dbg !298

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 18, !dbg !298
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !298

match.arm23:                                      ; preds = %match.next22
  ret i1 true, !dbg !299

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 19, !dbg !299
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !299

match.arm26:                                      ; preds = %match.next25
  ret i1 true, !dbg !300

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 20, !dbg !300
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !300

match.arm29:                                      ; preds = %match.next28
  ret i1 true, !dbg !301

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 21, !dbg !301
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !301

match.arm32:                                      ; preds = %match.next31
  ret i1 true, !dbg !302

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 22, !dbg !302
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !302

match.arm35:                                      ; preds = %match.next34
  ret i1 true, !dbg !303

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 23, !dbg !303
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !303

match.arm38:                                      ; preds = %match.next37
  ret i1 true, !dbg !304

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 24, !dbg !304
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !304

match.arm41:                                      ; preds = %match.next40
  ret i1 true, !dbg !305

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 25, !dbg !305
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !305

match.arm44:                                      ; preds = %match.next43
  ret i1 true, !dbg !306

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 26, !dbg !306
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !306

match.arm47:                                      ; preds = %match.next46
  ret i1 true, !dbg !307

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 27, !dbg !307
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !307

match.arm50:                                      ; preds = %match.next49
  ret i1 true, !dbg !308

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 28, !dbg !308
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !308

match.arm53:                                      ; preds = %match.next52
  ret i1 true, !dbg !309

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 29, !dbg !309
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !309

match.arm56:                                      ; preds = %match.next55
  ret i1 true, !dbg !310

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 30, !dbg !310
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !310

match.arm59:                                      ; preds = %match.next58
  ret i1 true, !dbg !311

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 31, !dbg !311
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !311

match.arm62:                                      ; preds = %match.next61
  ret i1 true, !dbg !312

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 32, !dbg !312
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !312

match.arm65:                                      ; preds = %match.next64
  ret i1 true, !dbg !313

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 33, !dbg !313
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !313

match.arm68:                                      ; preds = %match.next67
  ret i1 true, !dbg !314

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 34, !dbg !314
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !314

match.arm71:                                      ; preds = %match.next70
  ret i1 true, !dbg !315

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 35, !dbg !315
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !315

match.arm74:                                      ; preds = %match.next73
  ret i1 true, !dbg !316

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 36, !dbg !316
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !316

match.arm77:                                      ; preds = %match.next76
  ret i1 true, !dbg !317

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 37, !dbg !317
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !317

match.arm80:                                      ; preds = %match.next79
  ret i1 true, !dbg !318

match.next82:                                     ; preds = %match.next79
  %match.cmp84 = icmp eq i64 %tag, 38, !dbg !318
  br i1 %match.cmp84, label %match.arm83, label %match.next85, !dbg !318

match.arm83:                                      ; preds = %match.next82
  ret i1 true, !dbg !319

match.next85:                                     ; preds = %match.next82
  %match.cmp87 = icmp eq i64 %tag, 39, !dbg !319
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !319

match.arm86:                                      ; preds = %match.next85
  ret i1 true, !dbg !320

match.next88:                                     ; preds = %match.next85
  %match.cmp90 = icmp eq i64 %tag, 40, !dbg !320
  br i1 %match.cmp90, label %match.arm89, label %match.next91, !dbg !320

match.arm89:                                      ; preds = %match.next88
  ret i1 true, !dbg !321

match.next91:                                     ; preds = %match.next88
  %match.cmp93 = icmp eq i64 %tag, 41, !dbg !321
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !321

match.arm92:                                      ; preds = %match.next91
  ret i1 true, !dbg !322

match.next94:                                     ; preds = %match.next91
  %match.cmp96 = icmp eq i64 %tag, 42, !dbg !322
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !322

match.arm95:                                      ; preds = %match.next94
  ret i1 true, !dbg !323

match.next97:                                     ; preds = %match.next94
  %match.cmp99 = icmp eq i64 %tag, 43, !dbg !323
  br i1 %match.cmp99, label %match.arm98, label %match.next100, !dbg !323

match.arm98:                                      ; preds = %match.next97
  ret i1 true, !dbg !324

match.next100:                                    ; preds = %match.next97
  br label %match.arm101, !dbg !324

match.arm101:                                     ; preds = %match.next100
  ret i1 false, !dbg !289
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
!17 = !DILocation(line: 166, column: 9, scope: !16)
!18 = distinct !DISubprogram(name: "Token.eof", linkageName: "Token.eof", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 170, column: 9, scope: !18)
!20 = distinct !DISubprogram(name: "keyword_lookup", linkageName: "keyword_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60}
!22 = !DILocalVariable(name: "len", scope: !20, file: !1, line: 178, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 180, type: !23)
!25 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 181, type: !23)
!26 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 188, type: !23)
!27 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 189, type: !23)
!28 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 190, type: !23)
!29 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 200, type: !23)
!30 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 201, type: !23)
!31 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 202, type: !23)
!32 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 203, type: !23)
!33 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 214, type: !23)
!34 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 215, type: !23)
!35 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 216, type: !23)
!36 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 217, type: !23)
!37 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 218, type: !23)
!38 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 229, type: !23)
!39 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 230, type: !23)
!40 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 231, type: !23)
!41 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 232, type: !23)
!42 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 233, type: !23)
!43 = !DILocalVariable(name: "c5", scope: !20, file: !1, line: 234, type: !23)
!44 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 240, type: !23)
!45 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 241, type: !23)
!46 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 242, type: !23)
!47 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 243, type: !23)
!48 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 244, type: !23)
!49 = !DILocalVariable(name: "c5", scope: !20, file: !1, line: 245, type: !23)
!50 = !DILocalVariable(name: "c6", scope: !20, file: !1, line: 246, type: !23)
!51 = !DILocalVariable(name: "c7", scope: !20, file: !1, line: 247, type: !23)
!52 = !DILocalVariable(name: "c0", scope: !20, file: !1, line: 254, type: !23)
!53 = !DILocalVariable(name: "c1", scope: !20, file: !1, line: 256, type: !23)
!54 = !DILocalVariable(name: "c2", scope: !20, file: !1, line: 257, type: !23)
!55 = !DILocalVariable(name: "c3", scope: !20, file: !1, line: 258, type: !23)
!56 = !DILocalVariable(name: "c4", scope: !20, file: !1, line: 259, type: !23)
!57 = !DILocalVariable(name: "c5", scope: !20, file: !1, line: 260, type: !23)
!58 = !DILocalVariable(name: "c6", scope: !20, file: !1, line: 261, type: !23)
!59 = !DILocalVariable(name: "c7", scope: !20, file: !1, line: 262, type: !23)
!60 = !DILocalVariable(name: "c8", scope: !20, file: !1, line: 263, type: !23)
!61 = !DILocation(line: 178, column: 5, scope: !20)
!62 = !DILocation(line: 178, scope: !20)
!63 = !DILocation(line: 180, column: 9, scope: !20)
!64 = !DILocation(line: 180, scope: !20)
!65 = !DILocation(line: 181, column: 9, scope: !20)
!66 = !DILocation(line: 181, scope: !20)
!67 = !DILocation(line: 185, column: 38, scope: !20)
!68 = !DILocation(line: 182, column: 38, scope: !20)
!69 = !DILocation(line: 183, column: 38, scope: !20)
!70 = !DILocation(line: 184, column: 38, scope: !20)
!71 = !DILocation(line: 188, column: 9, scope: !20)
!72 = !DILocation(line: 188, scope: !20)
!73 = !DILocation(line: 189, column: 9, scope: !20)
!74 = !DILocation(line: 189, scope: !20)
!75 = !DILocation(line: 190, column: 9, scope: !20)
!76 = !DILocation(line: 190, scope: !20)
!77 = !DILocation(line: 197, column: 52, scope: !20)
!78 = !DILocation(line: 191, column: 52, scope: !20)
!79 = !DILocation(line: 192, column: 52, scope: !20)
!80 = !DILocation(line: 193, column: 52, scope: !20)
!81 = !DILocation(line: 194, column: 52, scope: !20)
!82 = !DILocation(line: 195, column: 52, scope: !20)
!83 = !DILocation(line: 196, column: 52, scope: !20)
!84 = !DILocation(line: 200, column: 9, scope: !20)
!85 = !DILocation(line: 200, scope: !20)
!86 = !DILocation(line: 201, column: 9, scope: !20)
!87 = !DILocation(line: 201, scope: !20)
!88 = !DILocation(line: 202, column: 9, scope: !20)
!89 = !DILocation(line: 202, scope: !20)
!90 = !DILocation(line: 203, column: 9, scope: !20)
!91 = !DILocation(line: 203, scope: !20)
!92 = !DILocation(line: 211, column: 66, scope: !20)
!93 = !DILocation(line: 204, column: 66, scope: !20)
!94 = !DILocation(line: 205, column: 66, scope: !20)
!95 = !DILocation(line: 206, column: 66, scope: !20)
!96 = !DILocation(line: 207, column: 66, scope: !20)
!97 = !DILocation(line: 208, column: 66, scope: !20)
!98 = !DILocation(line: 209, column: 66, scope: !20)
!99 = !DILocation(line: 210, column: 66, scope: !20)
!100 = !DILocation(line: 214, column: 9, scope: !20)
!101 = !DILocation(line: 214, scope: !20)
!102 = !DILocation(line: 215, column: 9, scope: !20)
!103 = !DILocation(line: 215, scope: !20)
!104 = !DILocation(line: 216, column: 9, scope: !20)
!105 = !DILocation(line: 216, scope: !20)
!106 = !DILocation(line: 217, column: 9, scope: !20)
!107 = !DILocation(line: 217, scope: !20)
!108 = !DILocation(line: 218, column: 9, scope: !20)
!109 = !DILocation(line: 218, scope: !20)
!110 = !DILocation(line: 226, column: 80, scope: !20)
!111 = !DILocation(line: 219, column: 80, scope: !20)
!112 = !DILocation(line: 220, column: 80, scope: !20)
!113 = !DILocation(line: 221, column: 80, scope: !20)
!114 = !DILocation(line: 222, column: 80, scope: !20)
!115 = !DILocation(line: 223, column: 80, scope: !20)
!116 = !DILocation(line: 224, column: 80, scope: !20)
!117 = !DILocation(line: 225, column: 80, scope: !20)
!118 = !DILocation(line: 229, column: 9, scope: !20)
!119 = !DILocation(line: 229, scope: !20)
!120 = !DILocation(line: 230, column: 9, scope: !20)
!121 = !DILocation(line: 230, scope: !20)
!122 = !DILocation(line: 231, column: 9, scope: !20)
!123 = !DILocation(line: 231, scope: !20)
!124 = !DILocation(line: 232, column: 9, scope: !20)
!125 = !DILocation(line: 232, scope: !20)
!126 = !DILocation(line: 233, column: 9, scope: !20)
!127 = !DILocation(line: 233, scope: !20)
!128 = !DILocation(line: 234, column: 9, scope: !20)
!129 = !DILocation(line: 234, scope: !20)
!130 = !DILocation(line: 237, column: 94, scope: !20)
!131 = !DILocation(line: 235, column: 94, scope: !20)
!132 = !DILocation(line: 236, column: 94, scope: !20)
!133 = !DILocation(line: 240, column: 9, scope: !20)
!134 = !DILocation(line: 240, scope: !20)
!135 = !DILocation(line: 241, column: 9, scope: !20)
!136 = !DILocation(line: 241, scope: !20)
!137 = !DILocation(line: 242, column: 9, scope: !20)
!138 = !DILocation(line: 242, scope: !20)
!139 = !DILocation(line: 243, column: 9, scope: !20)
!140 = !DILocation(line: 243, scope: !20)
!141 = !DILocation(line: 244, column: 9, scope: !20)
!142 = !DILocation(line: 244, scope: !20)
!143 = !DILocation(line: 245, column: 9, scope: !20)
!144 = !DILocation(line: 245, scope: !20)
!145 = !DILocation(line: 246, column: 9, scope: !20)
!146 = !DILocation(line: 246, scope: !20)
!147 = !DILocation(line: 247, column: 9, scope: !20)
!148 = !DILocation(line: 247, scope: !20)
!149 = !DILocation(line: 251, column: 122, scope: !20)
!150 = !DILocation(line: 248, column: 122, scope: !20)
!151 = !DILocation(line: 249, column: 122, scope: !20)
!152 = !DILocation(line: 250, column: 122, scope: !20)
!153 = !DILocation(line: 254, column: 9, scope: !20)
!154 = !DILocation(line: 254, scope: !20)
!155 = !DILocation(line: 264, column: 126, scope: !20)
!156 = !DILocation(line: 267, column: 5, scope: !20)
!157 = !DILocation(line: 256, column: 13, scope: !20)
!158 = !DILocation(line: 256, scope: !20)
!159 = !DILocation(line: 257, column: 13, scope: !20)
!160 = !DILocation(line: 257, scope: !20)
!161 = !DILocation(line: 258, column: 13, scope: !20)
!162 = !DILocation(line: 258, scope: !20)
!163 = !DILocation(line: 259, column: 13, scope: !20)
!164 = !DILocation(line: 259, scope: !20)
!165 = !DILocation(line: 260, column: 13, scope: !20)
!166 = !DILocation(line: 260, scope: !20)
!167 = !DILocation(line: 261, column: 13, scope: !20)
!168 = !DILocation(line: 261, scope: !20)
!169 = !DILocation(line: 262, column: 13, scope: !20)
!170 = !DILocation(line: 262, scope: !20)
!171 = !DILocation(line: 263, column: 13, scope: !20)
!172 = !DILocation(line: 263, scope: !20)
!173 = distinct !DISubprogram(name: "token_name", linkageName: "token_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!174 = !DILocation(line: 362, column: 16, scope: !173)
!175 = !DILocation(line: 364, column: 5, scope: !173)
!176 = !DILocation(line: 273, column: 32, scope: !173)
!177 = !DILocation(line: 274, column: 28, scope: !173)
!178 = !DILocation(line: 275, column: 32, scope: !173)
!179 = !DILocation(line: 276, column: 30, scope: !173)
!180 = !DILocation(line: 277, column: 31, scope: !173)
!181 = !DILocation(line: 278, column: 33, scope: !173)
!182 = !DILocation(line: 279, column: 34, scope: !173)
!183 = !DILocation(line: 280, column: 37, scope: !173)
!184 = !DILocation(line: 281, column: 43, scope: !173)
!185 = !DILocation(line: 282, column: 46, scope: !173)
!186 = !DILocation(line: 283, column: 29, scope: !173)
!187 = !DILocation(line: 284, column: 32, scope: !173)
!188 = !DILocation(line: 285, column: 30, scope: !173)
!189 = !DILocation(line: 286, column: 33, scope: !173)
!190 = !DILocation(line: 287, column: 31, scope: !173)
!191 = !DILocation(line: 288, column: 35, scope: !173)
!192 = !DILocation(line: 289, column: 35, scope: !173)
!193 = !DILocation(line: 290, column: 33, scope: !173)
!194 = !DILocation(line: 291, column: 30, scope: !173)
!195 = !DILocation(line: 292, column: 33, scope: !173)
!196 = !DILocation(line: 293, column: 29, scope: !173)
!197 = !DILocation(line: 294, column: 31, scope: !173)
!198 = !DILocation(line: 295, column: 32, scope: !173)
!199 = !DILocation(line: 296, column: 30, scope: !173)
!200 = !DILocation(line: 297, column: 32, scope: !173)
!201 = !DILocation(line: 298, column: 29, scope: !173)
!202 = !DILocation(line: 299, column: 32, scope: !173)
!203 = !DILocation(line: 300, column: 35, scope: !173)
!204 = !DILocation(line: 301, column: 32, scope: !173)
!205 = !DILocation(line: 302, column: 30, scope: !173)
!206 = !DILocation(line: 303, column: 30, scope: !173)
!207 = !DILocation(line: 304, column: 29, scope: !173)
!208 = !DILocation(line: 305, column: 30, scope: !173)
!209 = !DILocation(line: 306, column: 31, scope: !173)
!210 = !DILocation(line: 307, column: 32, scope: !173)
!211 = !DILocation(line: 308, column: 36, scope: !173)
!212 = !DILocation(line: 309, column: 30, scope: !173)
!213 = !DILocation(line: 310, column: 31, scope: !173)
!214 = !DILocation(line: 311, column: 35, scope: !173)
!215 = !DILocation(line: 312, column: 31, scope: !173)
!216 = !DILocation(line: 313, column: 32, scope: !173)
!217 = !DILocation(line: 314, column: 31, scope: !173)
!218 = !DILocation(line: 315, column: 31, scope: !173)
!219 = !DILocation(line: 316, column: 32, scope: !173)
!220 = !DILocation(line: 317, column: 29, scope: !173)
!221 = !DILocation(line: 318, column: 32, scope: !173)
!222 = !DILocation(line: 319, column: 35, scope: !173)
!223 = !DILocation(line: 320, column: 32, scope: !173)
!224 = !DILocation(line: 321, column: 31, scope: !173)
!225 = !DILocation(line: 322, column: 31, scope: !173)
!226 = !DILocation(line: 323, column: 31, scope: !173)
!227 = !DILocation(line: 324, column: 31, scope: !173)
!228 = !DILocation(line: 325, column: 33, scope: !173)
!229 = !DILocation(line: 326, column: 33, scope: !173)
!230 = !DILocation(line: 327, column: 30, scope: !173)
!231 = !DILocation(line: 328, column: 28, scope: !173)
!232 = !DILocation(line: 329, column: 30, scope: !173)
!233 = !DILocation(line: 330, column: 34, scope: !173)
!234 = !DILocation(line: 331, column: 30, scope: !173)
!235 = !DILocation(line: 332, column: 33, scope: !173)
!236 = !DILocation(line: 333, column: 34, scope: !173)
!237 = !DILocation(line: 334, column: 31, scope: !173)
!238 = !DILocation(line: 335, column: 27, scope: !173)
!239 = !DILocation(line: 336, column: 30, scope: !173)
!240 = !DILocation(line: 337, column: 27, scope: !173)
!241 = !DILocation(line: 338, column: 27, scope: !173)
!242 = !DILocation(line: 339, column: 29, scope: !173)
!243 = !DILocation(line: 340, column: 29, scope: !173)
!244 = !DILocation(line: 341, column: 29, scope: !173)
!245 = !DILocation(line: 342, column: 30, scope: !173)
!246 = !DILocation(line: 343, column: 29, scope: !173)
!247 = !DILocation(line: 344, column: 30, scope: !173)
!248 = !DILocation(line: 345, column: 32, scope: !173)
!249 = !DILocation(line: 346, column: 28, scope: !173)
!250 = !DILocation(line: 347, column: 29, scope: !173)
!251 = !DILocation(line: 348, column: 30, scope: !173)
!252 = !DILocation(line: 349, column: 30, scope: !173)
!253 = !DILocation(line: 350, column: 28, scope: !173)
!254 = !DILocation(line: 351, column: 28, scope: !173)
!255 = !DILocation(line: 352, column: 34, scope: !173)
!256 = !DILocation(line: 353, column: 31, scope: !173)
!257 = !DILocation(line: 354, column: 33, scope: !173)
!258 = !DILocation(line: 355, column: 27, scope: !173)
!259 = !DILocation(line: 356, column: 36, scope: !173)
!260 = !DILocation(line: 357, column: 37, scope: !173)
!261 = !DILocation(line: 358, column: 36, scope: !173)
!262 = !DILocation(line: 359, column: 33, scope: !173)
!263 = !DILocation(line: 360, column: 34, scope: !173)
!264 = !DILocation(line: 361, column: 33, scope: !173)
!265 = distinct !DISubprogram(name: "ends_stmt", linkageName: "ends_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!266 = !DILocation(line: 390, column: 16, scope: !265)
!267 = !DILocation(line: 392, column: 5, scope: !265)
!268 = !DILocation(line: 370, column: 30, scope: !265)
!269 = !DILocation(line: 371, column: 31, scope: !265)
!270 = !DILocation(line: 372, column: 33, scope: !265)
!271 = !DILocation(line: 373, column: 34, scope: !265)
!272 = !DILocation(line: 374, column: 37, scope: !265)
!273 = !DILocation(line: 375, column: 43, scope: !265)
!274 = !DILocation(line: 376, column: 46, scope: !265)
!275 = !DILocation(line: 377, column: 31, scope: !265)
!276 = !DILocation(line: 378, column: 32, scope: !265)
!277 = !DILocation(line: 379, column: 36, scope: !265)
!278 = !DILocation(line: 380, column: 33, scope: !265)
!279 = !DILocation(line: 381, column: 32, scope: !265)
!280 = !DILocation(line: 382, column: 35, scope: !265)
!281 = !DILocation(line: 383, column: 31, scope: !265)
!282 = !DILocation(line: 384, column: 31, scope: !265)
!283 = !DILocation(line: 385, column: 31, scope: !265)
!284 = !DILocation(line: 386, column: 33, scope: !265)
!285 = !DILocation(line: 387, column: 27, scope: !265)
!286 = !DILocation(line: 388, column: 28, scope: !265)
!287 = !DILocation(line: 389, column: 34, scope: !265)
!288 = distinct !DISubprogram(name: "is_keyword", linkageName: "is_keyword", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!289 = !DILocation(line: 432, column: 16, scope: !288)
!290 = !DILocation(line: 434, column: 5, scope: !288)
!291 = !DILocation(line: 398, column: 29, scope: !288)
!292 = !DILocation(line: 399, column: 32, scope: !288)
!293 = !DILocation(line: 400, column: 30, scope: !288)
!294 = !DILocation(line: 401, column: 33, scope: !288)
!295 = !DILocation(line: 402, column: 31, scope: !288)
!296 = !DILocation(line: 403, column: 35, scope: !288)
!297 = !DILocation(line: 404, column: 35, scope: !288)
!298 = !DILocation(line: 405, column: 33, scope: !288)
!299 = !DILocation(line: 406, column: 30, scope: !288)
!300 = !DILocation(line: 407, column: 33, scope: !288)
!301 = !DILocation(line: 408, column: 29, scope: !288)
!302 = !DILocation(line: 409, column: 31, scope: !288)
!303 = !DILocation(line: 410, column: 32, scope: !288)
!304 = !DILocation(line: 411, column: 30, scope: !288)
!305 = !DILocation(line: 412, column: 32, scope: !288)
!306 = !DILocation(line: 413, column: 29, scope: !288)
!307 = !DILocation(line: 414, column: 32, scope: !288)
!308 = !DILocation(line: 415, column: 35, scope: !288)
!309 = !DILocation(line: 416, column: 32, scope: !288)
!310 = !DILocation(line: 417, column: 30, scope: !288)
!311 = !DILocation(line: 418, column: 30, scope: !288)
!312 = !DILocation(line: 419, column: 29, scope: !288)
!313 = !DILocation(line: 420, column: 30, scope: !288)
!314 = !DILocation(line: 421, column: 31, scope: !288)
!315 = !DILocation(line: 422, column: 32, scope: !288)
!316 = !DILocation(line: 423, column: 36, scope: !288)
!317 = !DILocation(line: 424, column: 30, scope: !288)
!318 = !DILocation(line: 425, column: 31, scope: !288)
!319 = !DILocation(line: 426, column: 35, scope: !288)
!320 = !DILocation(line: 427, column: 31, scope: !288)
!321 = !DILocation(line: 428, column: 32, scope: !288)
!322 = !DILocation(line: 429, column: 31, scope: !288)
!323 = !DILocation(line: 430, column: 31, scope: !288)
!324 = !DILocation(line: 431, column: 32, scope: !288)
