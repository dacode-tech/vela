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
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"as\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c";\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"->\00" }>
@.vstr.68 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"=>\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"...\00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.71 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"==\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"!=\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.74 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.75 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<=\00" }>
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">=\00" }>
@.vstr.77 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.79 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"*\00" }>
@.vstr.80 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.81 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.83 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.84 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"^\00" }>
@.vstr.85 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"<<\00" }>
@.vstr.87 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c">>\00" }>
@.vstr.88 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"??\00" }>
@.vstr.89 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"..\00" }>
@.vstr.90 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"..=\00" }>
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+%\00" }>
@.vstr.93 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-%\00" }>
@.vstr.94 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*%\00" }>
@.vstr.95 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+|\00" }>
@.vstr.96 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-|\00" }>
@.vstr.97 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*|\00" }>
@.vstr.98 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>
@.vstr.99 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"<unknown>\00" }>

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

define i64 @Pos.__field_get_file(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %file = load i64, ptr %f.ptr, align 8
  ret i64 %file
}

define i64 @Pos.__field_set_file(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Pos.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @Pos.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Pos.__field_get_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %col = load i64, ptr %f.ptr, align 8
  ret i64 %col
}

define i64 @Pos.__field_set_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Pos.__field_get_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %offset = load i64, ptr %f.ptr, align 8
  ret i64 %offset
}

define i64 @Pos.__field_set_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Pos.new(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !2 {
entry:
  %file = alloca i64, align 8
  store i64 %0, ptr %file, align 8
  %line = alloca i64, align 8
  store i64 %1, ptr %line, align 8
  %col = alloca i64, align 8
  store i64 %2, ptr %col, align 8
  %offset = alloca i64, align 8
  store i64 %3, ptr %offset, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %file1 = load i64, ptr %file, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %file1, ptr %field, align 8, !dbg !5
  %line2 = load i64, ptr %line, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %line2, ptr %field3, align 8, !dbg !5
  %col4 = load i64, ptr %col, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %col4, ptr %field5, align 8, !dbg !5
  %offset6 = load i64, ptr %offset, align 8, !dbg !5, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %offset6, ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @Pos.format(i64 %0) !dbg !10 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !11
  %file = load i64, ptr %field, align 8, !dbg !11
  %concat = call i64 @__vela_string_concat(i64 %file, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !11
  %self2 = load i64, ptr %self, align 8, !dbg !11, !tbaa !6
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !11
  %line = load i64, ptr %field4, align 8, !dbg !11
  %istr = call i64 @__vela_i64_to_string(i64 %line), !dbg !11
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !11
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !11
  %self7 = load i64, ptr %self, align 8, !dbg !11, !tbaa !6
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !11
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !11
  %col = load i64, ptr %field9, align 8, !dbg !11
  %istr10 = call i64 @__vela_i64_to_string(i64 %col), !dbg !11
  %concat11 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr10), !dbg !11
  ret i64 %concat11, !dbg !11
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @Pos.unknown() !dbg !12 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !13
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 0, ptr %field1, align 8, !dbg !13
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 0, ptr %field2, align 8, !dbg !13
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 0, ptr %field3, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

define i64 @pos_file(i64 %0) !dbg !14 {
entry:
  %p = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %p, align 8, !dbg !13
  %p1 = load i64, ptr %p, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %file = load i64, ptr %field, align 8, !dbg !15
  ret i64 %file, !dbg !15
}

define i64 @pos_line(i64 %0) !dbg !16 {
entry:
  %p = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %p, align 8, !dbg !15
  %p1 = load i64, ptr %p, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !17
  %line = load i64, ptr %field, align 8, !dbg !17
  ret i64 %line, !dbg !17
}

define i64 @pos_col(i64 %0) !dbg !18 {
entry:
  %p = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %p, align 8, !dbg !17
  %p1 = load i64, ptr %p, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  %col = load i64, ptr %field, align 8, !dbg !19
  ret i64 %col, !dbg !19
}

define i64 @TokenKind.Illegal() {
entry:
  ret i64 0, !dbg !19
}

define i64 @TokenKind.EOF() {
entry:
  ret i64 1, !dbg !19
}

define i64 @TokenKind.Newline() {
entry:
  ret i64 2, !dbg !19
}

define i64 @TokenKind.Ident() {
entry:
  ret i64 3, !dbg !19
}

define i64 @TokenKind.IntLit() {
entry:
  ret i64 4, !dbg !19
}

define i64 @TokenKind.FloatLit() {
entry:
  ret i64 5, !dbg !19
}

define i64 @TokenKind.StringLit() {
entry:
  ret i64 6, !dbg !19
}

define i64 @TokenKind.RawStringLit() {
entry:
  ret i64 7, !dbg !19
}

define i64 @TokenKind.MultiLineStringLit() {
entry:
  ret i64 8, !dbg !19
}

define i64 @TokenKind.MultiLineRawStringLit() {
entry:
  ret i64 9, !dbg !19
}

define i64 @TokenKind.KwFn() {
entry:
  ret i64 10, !dbg !19
}

define i64 @TokenKind.KwConst() {
entry:
  ret i64 11, !dbg !19
}

define i64 @TokenKind.KwVar() {
entry:
  ret i64 12, !dbg !19
}

define i64 @TokenKind.KwStruct() {
entry:
  ret i64 13, !dbg !19
}

define i64 @TokenKind.KwEnum() {
entry:
  ret i64 14, !dbg !19
}

define i64 @TokenKind.KwBitfield() {
entry:
  ret i64 15, !dbg !19
}

define i64 @TokenKind.KwRegister() {
entry:
  ret i64 16, !dbg !19
}

define i64 @TokenKind.KwPeriph() {
entry:
  ret i64 17, !dbg !19
}

define i64 @TokenKind.KwPub() {
entry:
  ret i64 18, !dbg !19
}

define i64 @TokenKind.KwReturn() {
entry:
  ret i64 19, !dbg !19
}

define i64 @TokenKind.KwIf() {
entry:
  ret i64 20, !dbg !19
}

define i64 @TokenKind.KwElse() {
entry:
  ret i64 21, !dbg !19
}

define i64 @TokenKind.KwMatch() {
entry:
  ret i64 22, !dbg !19
}

define i64 @TokenKind.KwFor() {
entry:
  ret i64 23, !dbg !19
}

define i64 @TokenKind.KwWhile() {
entry:
  ret i64 24, !dbg !19
}

define i64 @TokenKind.KwIn() {
entry:
  ret i64 25, !dbg !19
}

define i64 @TokenKind.KwBreak() {
entry:
  ret i64 26, !dbg !19
}

define i64 @TokenKind.KwContinue() {
entry:
  ret i64 27, !dbg !19
}

define i64 @TokenKind.KwDefer() {
entry:
  ret i64 28, !dbg !19
}

define i64 @TokenKind.KwUse() {
entry:
  ret i64 29, !dbg !19
}

define i64 @TokenKind.KwAnd() {
entry:
  ret i64 30, !dbg !19
}

define i64 @TokenKind.KwOr() {
entry:
  ret i64 31, !dbg !19
}

define i64 @TokenKind.KwNot() {
entry:
  ret i64 32, !dbg !19
}

define i64 @TokenKind.KwTrue() {
entry:
  ret i64 33, !dbg !19
}

define i64 @TokenKind.KwFalse() {
entry:
  ret i64 34, !dbg !19
}

define i64 @TokenKind.KwUndefined() {
entry:
  ret i64 35, !dbg !19
}

define i64 @TokenKind.KwMut() {
entry:
  ret i64 36, !dbg !19
}

define i64 @TokenKind.KwImpl() {
entry:
  ret i64 37, !dbg !19
}

define i64 @TokenKind.KwErrdefer() {
entry:
  ret i64 38, !dbg !19
}

define i64 @TokenKind.KwForeign() {
entry:
  ret i64 39, !dbg !19
}

define i64 @TokenKind.KwLink() {
entry:
  ret i64 40, !dbg !19
}

define i64 @TokenKind.KwSelf() {
entry:
  ret i64 41, !dbg !19
}

define i64 @TokenKind.KwTest() {
entry:
  ret i64 42, !dbg !19
}

define i64 @TokenKind.KwTrait() {
entry:
  ret i64 43, !dbg !19
}

define i64 @TokenKind.KwType() {
entry:
  ret i64 44, !dbg !19
}

define i64 @TokenKind.KwUnsafe() {
entry:
  ret i64 45, !dbg !19
}

define i64 @TokenKind.KwWhere() {
entry:
  ret i64 46, !dbg !19
}

define i64 @TokenKind.KwIo() {
entry:
  ret i64 47, !dbg !19
}

define i64 @TokenKind.KwAsync() {
entry:
  ret i64 48, !dbg !19
}

define i64 @TokenKind.KwBlocking() {
entry:
  ret i64 49, !dbg !19
}

define i64 @TokenKind.KwAlloc() {
entry:
  ret i64 50, !dbg !19
}

define i64 @TokenKind.KwAs() {
entry:
  ret i64 51, !dbg !19
}

define i64 @TokenKind.KwAwait() {
entry:
  ret i64 52, !dbg !19
}

define i64 @TokenKind.LParen() {
entry:
  ret i64 53, !dbg !19
}

define i64 @TokenKind.RParen() {
entry:
  ret i64 54, !dbg !19
}

define i64 @TokenKind.LBrace() {
entry:
  ret i64 55, !dbg !19
}

define i64 @TokenKind.RBrace() {
entry:
  ret i64 56, !dbg !19
}

define i64 @TokenKind.LBracket() {
entry:
  ret i64 57, !dbg !19
}

define i64 @TokenKind.RBracket() {
entry:
  ret i64 58, !dbg !19
}

define i64 @TokenKind.Comma() {
entry:
  ret i64 59, !dbg !19
}

define i64 @TokenKind.Dot() {
entry:
  ret i64 60, !dbg !19
}

define i64 @TokenKind.Colon() {
entry:
  ret i64 61, !dbg !19
}

define i64 @TokenKind.Semicolon() {
entry:
  ret i64 62, !dbg !19
}

define i64 @TokenKind.Arrow() {
entry:
  ret i64 63, !dbg !19
}

define i64 @TokenKind.FatArrow() {
entry:
  ret i64 64, !dbg !19
}

define i64 @TokenKind.DotDotDot() {
entry:
  ret i64 65, !dbg !19
}

define i64 @TokenKind.Assign() {
entry:
  ret i64 66, !dbg !19
}

define i64 @TokenKind.Eq() {
entry:
  ret i64 67, !dbg !19
}

define i64 @TokenKind.NotEq() {
entry:
  ret i64 68, !dbg !19
}

define i64 @TokenKind.Lt() {
entry:
  ret i64 69, !dbg !19
}

define i64 @TokenKind.Gt() {
entry:
  ret i64 70, !dbg !19
}

define i64 @TokenKind.LtEq() {
entry:
  ret i64 71, !dbg !19
}

define i64 @TokenKind.GtEq() {
entry:
  ret i64 72, !dbg !19
}

define i64 @TokenKind.Plus() {
entry:
  ret i64 73, !dbg !19
}

define i64 @TokenKind.Minus() {
entry:
  ret i64 74, !dbg !19
}

define i64 @TokenKind.Star() {
entry:
  ret i64 75, !dbg !19
}

define i64 @TokenKind.Slash() {
entry:
  ret i64 76, !dbg !19
}

define i64 @TokenKind.Percent() {
entry:
  ret i64 77, !dbg !19
}

define i64 @TokenKind.Amp() {
entry:
  ret i64 78, !dbg !19
}

define i64 @TokenKind.Pipe() {
entry:
  ret i64 79, !dbg !19
}

define i64 @TokenKind.Caret() {
entry:
  ret i64 80, !dbg !19
}

define i64 @TokenKind.Tilde() {
entry:
  ret i64 81, !dbg !19
}

define i64 @TokenKind.Shl() {
entry:
  ret i64 82, !dbg !19
}

define i64 @TokenKind.Shr() {
entry:
  ret i64 83, !dbg !19
}

define i64 @TokenKind.PlusEq() {
entry:
  ret i64 84, !dbg !19
}

define i64 @TokenKind.MinusEq() {
entry:
  ret i64 85, !dbg !19
}

define i64 @TokenKind.StarEq() {
entry:
  ret i64 86, !dbg !19
}

define i64 @TokenKind.SlashEq() {
entry:
  ret i64 87, !dbg !19
}

define i64 @TokenKind.PercentEq() {
entry:
  ret i64 88, !dbg !19
}

define i64 @TokenKind.AmpEq() {
entry:
  ret i64 89, !dbg !19
}

define i64 @TokenKind.PipeEq() {
entry:
  ret i64 90, !dbg !19
}

define i64 @TokenKind.CaretEq() {
entry:
  ret i64 91, !dbg !19
}

define i64 @TokenKind.ShlEq() {
entry:
  ret i64 92, !dbg !19
}

define i64 @TokenKind.ShrEq() {
entry:
  ret i64 93, !dbg !19
}

define i64 @TokenKind.Question2() {
entry:
  ret i64 94, !dbg !19
}

define i64 @TokenKind.DotDot() {
entry:
  ret i64 95, !dbg !19
}

define i64 @TokenKind.DotDotEq() {
entry:
  ret i64 96, !dbg !19
}

define i64 @TokenKind.At() {
entry:
  ret i64 97, !dbg !19
}

define i64 @TokenKind.PlusPercent() {
entry:
  ret i64 98, !dbg !19
}

define i64 @TokenKind.MinusPercent() {
entry:
  ret i64 99, !dbg !19
}

define i64 @TokenKind.StarPercent() {
entry:
  ret i64 100, !dbg !19
}

define i64 @TokenKind.PlusPipe() {
entry:
  ret i64 101, !dbg !19
}

define i64 @TokenKind.MinusPipe() {
entry:
  ret i64 102, !dbg !19
}

define i64 @TokenKind.StarPipe() {
entry:
  ret i64 103, !dbg !19
}

define i64 @Token.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %kind = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %kind, !dbg !19
}

define i64 @Token.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @Token.__field_get_lexeme(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %lexeme = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %lexeme, !dbg !19
}

define i64 @Token.__field_set_lexeme(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @Token.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  %pos = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %pos, !dbg !19
}

define i64 @Token.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @Token.new(i64 %0, i64 %1, i64 %2) !dbg !20 {
entry:
  %kind = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %kind, align 8, !dbg !19
  %lexeme = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %lexeme, align 8, !dbg !19
  %pos = alloca i64, align 8, !dbg !19
  store i64 %2, ptr %pos, align 8, !dbg !19
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %kind1 = load i64, ptr %kind, align 8, !dbg !21, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 %kind1, ptr %field, align 8, !dbg !21
  %lexeme2 = load i64, ptr %lexeme, align 8, !dbg !21, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 %lexeme2, ptr %field3, align 8, !dbg !21
  %pos4 = load i64, ptr %pos, align 8, !dbg !21, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 %pos4, ptr %field5, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  ret i64 %struct.i64, !dbg !21
}

define i64 @Token.eof(i64 %0) !dbg !22 {
entry:
  %pos = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %pos, align 8, !dbg !21
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 1, ptr %field, align 8, !dbg !23
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !23
  %pos2 = load i64, ptr %pos, align 8, !dbg !23, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %pos2, ptr %field3, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  ret i64 %struct.i64, !dbg !23
}

define i64 @keyword_lookup(i64 %0) !dbg !24 {
entry:
  %name = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %name, align 8, !dbg !23
  %name1 = load i64, ptr %name, align 8, !dbg !72, !tbaa !6
  %call = call i64 @strlen(i64 %name1), !dbg !72
  %len = alloca i64, align 8, !dbg !72
  store i64 %call, ptr %len, align 8, !dbg !72
    #dbg_declare(ptr %len, !26, !DIExpression(), !73)
  %eq = icmp eq i64 %call, 2, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %cond = trunc i64 %eq.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  %name2 = load i64, ptr %name, align 8, !dbg !74, !tbaa !6
  %call3 = call i64 @byte_at(i64 %name2, i64 0), !dbg !74
  %c0 = alloca i64, align 8, !dbg !74
  store i64 %call3, ptr %c0, align 8, !dbg !74
    #dbg_declare(ptr %c0, !28, !DIExpression(), !75)
  %name4 = load i64, ptr %name, align 8, !dbg !76, !tbaa !6
  %call5 = call i64 @byte_at(i64 %name4, i64 1), !dbg !76
  %c1 = alloca i64, align 8, !dbg !76
  store i64 %call5, ptr %c1, align 8, !dbg !76
    #dbg_declare(ptr %c1, !29, !DIExpression(), !77)
  %eq6 = icmp eq i64 %call3, 97, !dbg !76
  %eq.i647 = zext i1 %eq6 to i64, !dbg !76
  %and.l = trunc i64 %eq.i647 to i1, !dbg !76
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else, %merge65
  %ifval = phi i64 [ 0, %merge65 ], [ 0, %else ], !dbg !78
  %eq66 = icmp eq i64 %call, 3, !dbg !78
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !78
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !78
  br i1 %cond68, label %then69, label %else70, !dbg !78

and.rhs:                                          ; preds = %then
  %eq8 = icmp eq i64 %call5, 115, !dbg !76
  %eq.i649 = zext i1 %eq8 to i64, !dbg !76
  %and.r = trunc i64 %eq.i649 to i1, !dbg !76
  br label %and.merge, !dbg !76

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %eq.i649, %and.rhs ], !dbg !76
  %cond10 = trunc i64 %and to i1, !dbg !76
  br i1 %cond10, label %then11, label %else12, !dbg !76

then11:                                           ; preds = %and.merge
  ret i64 51, !dbg !79

else12:                                           ; preds = %and.merge
  br label %merge13, !dbg !79

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call3, 102, !dbg !79
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !79
  %and.l16 = trunc i64 %eq.i6415 to i1, !dbg !79
  br i1 %and.l16, label %and.rhs17, label %and.merge18, !dbg !79

and.rhs17:                                        ; preds = %merge13
  %eq19 = icmp eq i64 %call5, 110, !dbg !79
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !79
  %and.r21 = trunc i64 %eq.i6420 to i1, !dbg !79
  br label %and.merge18, !dbg !79

and.merge18:                                      ; preds = %and.rhs17, %merge13
  %and22 = phi i64 [ 0, %merge13 ], [ %eq.i6420, %and.rhs17 ], !dbg !79
  %cond23 = trunc i64 %and22 to i1, !dbg !79
  br i1 %cond23, label %then24, label %else25, !dbg !79

then24:                                           ; preds = %and.merge18
  ret i64 10, !dbg !80

else25:                                           ; preds = %and.merge18
  br label %merge26, !dbg !80

merge26:                                          ; preds = %else25
  %eq27 = icmp eq i64 %call3, 105, !dbg !80
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !80
  %and.l29 = trunc i64 %eq.i6428 to i1, !dbg !80
  br i1 %and.l29, label %and.rhs30, label %and.merge31, !dbg !80

and.rhs30:                                        ; preds = %merge26
  %eq32 = icmp eq i64 %call5, 102, !dbg !80
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !80
  %and.r34 = trunc i64 %eq.i6433 to i1, !dbg !80
  br label %and.merge31, !dbg !80

and.merge31:                                      ; preds = %and.rhs30, %merge26
  %and35 = phi i64 [ 0, %merge26 ], [ %eq.i6433, %and.rhs30 ], !dbg !80
  %cond36 = trunc i64 %and35 to i1, !dbg !80
  br i1 %cond36, label %then37, label %else38, !dbg !80

then37:                                           ; preds = %and.merge31
  ret i64 20, !dbg !81

else38:                                           ; preds = %and.merge31
  br label %merge39, !dbg !81

merge39:                                          ; preds = %else38
  %eq40 = icmp eq i64 %call3, 105, !dbg !81
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !81
  %and.l42 = trunc i64 %eq.i6441 to i1, !dbg !81
  br i1 %and.l42, label %and.rhs43, label %and.merge44, !dbg !81

and.rhs43:                                        ; preds = %merge39
  %eq45 = icmp eq i64 %call5, 110, !dbg !81
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !81
  %and.r47 = trunc i64 %eq.i6446 to i1, !dbg !81
  br label %and.merge44, !dbg !81

and.merge44:                                      ; preds = %and.rhs43, %merge39
  %and48 = phi i64 [ 0, %merge39 ], [ %eq.i6446, %and.rhs43 ], !dbg !81
  %cond49 = trunc i64 %and48 to i1, !dbg !81
  br i1 %cond49, label %then50, label %else51, !dbg !81

then50:                                           ; preds = %and.merge44
  ret i64 25, !dbg !82

else51:                                           ; preds = %and.merge44
  br label %merge52, !dbg !82

merge52:                                          ; preds = %else51
  %eq53 = icmp eq i64 %call3, 111, !dbg !82
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !82
  %and.l55 = trunc i64 %eq.i6454 to i1, !dbg !82
  br i1 %and.l55, label %and.rhs56, label %and.merge57, !dbg !82

and.rhs56:                                        ; preds = %merge52
  %eq58 = icmp eq i64 %call5, 114, !dbg !82
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !82
  %and.r60 = trunc i64 %eq.i6459 to i1, !dbg !82
  br label %and.merge57, !dbg !82

and.merge57:                                      ; preds = %and.rhs56, %merge52
  %and61 = phi i64 [ 0, %merge52 ], [ %eq.i6459, %and.rhs56 ], !dbg !82
  %cond62 = trunc i64 %and61 to i1, !dbg !82
  br i1 %cond62, label %then63, label %else64, !dbg !82

then63:                                           ; preds = %and.merge57
  ret i64 31, !dbg !78

else64:                                           ; preds = %and.merge57
  br label %merge65, !dbg !78

merge65:                                          ; preds = %else64
  br label %merge, !dbg !78

then69:                                           ; preds = %merge
  %name72 = load i64, ptr %name, align 8, !dbg !83, !tbaa !6
  %call73 = call i64 @byte_at(i64 %name72, i64 0), !dbg !83
  %c074 = alloca i64, align 8, !dbg !83
  store i64 %call73, ptr %c074, align 8, !dbg !83
    #dbg_declare(ptr %c074, !30, !DIExpression(), !84)
  %name75 = load i64, ptr %name, align 8, !dbg !85, !tbaa !6
  %call76 = call i64 @byte_at(i64 %name75, i64 1), !dbg !85
  %c177 = alloca i64, align 8, !dbg !85
  store i64 %call76, ptr %c177, align 8, !dbg !85
    #dbg_declare(ptr %c177, !31, !DIExpression(), !86)
  %name78 = load i64, ptr %name, align 8, !dbg !87, !tbaa !6
  %call79 = call i64 @byte_at(i64 %name78, i64 2), !dbg !87
  %c2 = alloca i64, align 8, !dbg !87
  store i64 %call79, ptr %c2, align 8, !dbg !87
    #dbg_declare(ptr %c2, !32, !DIExpression(), !88)
  %eq80 = icmp eq i64 %call73, 118, !dbg !87
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !87
  %and.l82 = trunc i64 %eq.i6481 to i1, !dbg !87
  br i1 %and.l82, label %and.rhs83, label %and.merge84, !dbg !87

else70:                                           ; preds = %merge
  br label %merge71, !dbg !89

merge71:                                          ; preds = %else70, %merge219
  %ifval220 = phi i64 [ 0, %merge219 ], [ 0, %else70 ], !dbg !89
  %eq221 = icmp eq i64 %call, 4, !dbg !89
  %eq.i64222 = zext i1 %eq221 to i64, !dbg !89
  %cond223 = trunc i64 %eq.i64222 to i1, !dbg !89
  br i1 %cond223, label %then224, label %else225, !dbg !89

and.rhs83:                                        ; preds = %then69
  %eq85 = icmp eq i64 %call76, 97, !dbg !87
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !87
  %and.r87 = trunc i64 %eq.i6486 to i1, !dbg !87
  br label %and.merge84, !dbg !87

and.merge84:                                      ; preds = %and.rhs83, %then69
  %and88 = phi i64 [ 0, %then69 ], [ %eq.i6486, %and.rhs83 ], !dbg !87
  %and.l89 = trunc i64 %and88 to i1, !dbg !87
  br i1 %and.l89, label %and.rhs90, label %and.merge91, !dbg !87

and.rhs90:                                        ; preds = %and.merge84
  %eq92 = icmp eq i64 %call79, 114, !dbg !87
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !87
  %and.r94 = trunc i64 %eq.i6493 to i1, !dbg !87
  br label %and.merge91, !dbg !87

and.merge91:                                      ; preds = %and.rhs90, %and.merge84
  %and95 = phi i64 [ 0, %and.merge84 ], [ %eq.i6493, %and.rhs90 ], !dbg !87
  %cond96 = trunc i64 %and95 to i1, !dbg !87
  br i1 %cond96, label %then97, label %else98, !dbg !87

then97:                                           ; preds = %and.merge91
  ret i64 12, !dbg !90

else98:                                           ; preds = %and.merge91
  br label %merge99, !dbg !90

merge99:                                          ; preds = %else98
  %eq100 = icmp eq i64 %call73, 112, !dbg !90
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !90
  %and.l102 = trunc i64 %eq.i64101 to i1, !dbg !90
  br i1 %and.l102, label %and.rhs103, label %and.merge104, !dbg !90

and.rhs103:                                       ; preds = %merge99
  %eq105 = icmp eq i64 %call76, 117, !dbg !90
  %eq.i64106 = zext i1 %eq105 to i64, !dbg !90
  %and.r107 = trunc i64 %eq.i64106 to i1, !dbg !90
  br label %and.merge104, !dbg !90

and.merge104:                                     ; preds = %and.rhs103, %merge99
  %and108 = phi i64 [ 0, %merge99 ], [ %eq.i64106, %and.rhs103 ], !dbg !90
  %and.l109 = trunc i64 %and108 to i1, !dbg !90
  br i1 %and.l109, label %and.rhs110, label %and.merge111, !dbg !90

and.rhs110:                                       ; preds = %and.merge104
  %eq112 = icmp eq i64 %call79, 98, !dbg !90
  %eq.i64113 = zext i1 %eq112 to i64, !dbg !90
  %and.r114 = trunc i64 %eq.i64113 to i1, !dbg !90
  br label %and.merge111, !dbg !90

and.merge111:                                     ; preds = %and.rhs110, %and.merge104
  %and115 = phi i64 [ 0, %and.merge104 ], [ %eq.i64113, %and.rhs110 ], !dbg !90
  %cond116 = trunc i64 %and115 to i1, !dbg !90
  br i1 %cond116, label %then117, label %else118, !dbg !90

then117:                                          ; preds = %and.merge111
  ret i64 18, !dbg !91

else118:                                          ; preds = %and.merge111
  br label %merge119, !dbg !91

merge119:                                         ; preds = %else118
  %eq120 = icmp eq i64 %call73, 117, !dbg !91
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !91
  %and.l122 = trunc i64 %eq.i64121 to i1, !dbg !91
  br i1 %and.l122, label %and.rhs123, label %and.merge124, !dbg !91

and.rhs123:                                       ; preds = %merge119
  %eq125 = icmp eq i64 %call76, 115, !dbg !91
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !91
  %and.r127 = trunc i64 %eq.i64126 to i1, !dbg !91
  br label %and.merge124, !dbg !91

and.merge124:                                     ; preds = %and.rhs123, %merge119
  %and128 = phi i64 [ 0, %merge119 ], [ %eq.i64126, %and.rhs123 ], !dbg !91
  %and.l129 = trunc i64 %and128 to i1, !dbg !91
  br i1 %and.l129, label %and.rhs130, label %and.merge131, !dbg !91

and.rhs130:                                       ; preds = %and.merge124
  %eq132 = icmp eq i64 %call79, 101, !dbg !91
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !91
  %and.r134 = trunc i64 %eq.i64133 to i1, !dbg !91
  br label %and.merge131, !dbg !91

and.merge131:                                     ; preds = %and.rhs130, %and.merge124
  %and135 = phi i64 [ 0, %and.merge124 ], [ %eq.i64133, %and.rhs130 ], !dbg !91
  %cond136 = trunc i64 %and135 to i1, !dbg !91
  br i1 %cond136, label %then137, label %else138, !dbg !91

then137:                                          ; preds = %and.merge131
  ret i64 29, !dbg !92

else138:                                          ; preds = %and.merge131
  br label %merge139, !dbg !92

merge139:                                         ; preds = %else138
  %eq140 = icmp eq i64 %call73, 97, !dbg !92
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !92
  %and.l142 = trunc i64 %eq.i64141 to i1, !dbg !92
  br i1 %and.l142, label %and.rhs143, label %and.merge144, !dbg !92

and.rhs143:                                       ; preds = %merge139
  %eq145 = icmp eq i64 %call76, 110, !dbg !92
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !92
  %and.r147 = trunc i64 %eq.i64146 to i1, !dbg !92
  br label %and.merge144, !dbg !92

and.merge144:                                     ; preds = %and.rhs143, %merge139
  %and148 = phi i64 [ 0, %merge139 ], [ %eq.i64146, %and.rhs143 ], !dbg !92
  %and.l149 = trunc i64 %and148 to i1, !dbg !92
  br i1 %and.l149, label %and.rhs150, label %and.merge151, !dbg !92

and.rhs150:                                       ; preds = %and.merge144
  %eq152 = icmp eq i64 %call79, 100, !dbg !92
  %eq.i64153 = zext i1 %eq152 to i64, !dbg !92
  %and.r154 = trunc i64 %eq.i64153 to i1, !dbg !92
  br label %and.merge151, !dbg !92

and.merge151:                                     ; preds = %and.rhs150, %and.merge144
  %and155 = phi i64 [ 0, %and.merge144 ], [ %eq.i64153, %and.rhs150 ], !dbg !92
  %cond156 = trunc i64 %and155 to i1, !dbg !92
  br i1 %cond156, label %then157, label %else158, !dbg !92

then157:                                          ; preds = %and.merge151
  ret i64 30, !dbg !93

else158:                                          ; preds = %and.merge151
  br label %merge159, !dbg !93

merge159:                                         ; preds = %else158
  %eq160 = icmp eq i64 %call73, 110, !dbg !93
  %eq.i64161 = zext i1 %eq160 to i64, !dbg !93
  %and.l162 = trunc i64 %eq.i64161 to i1, !dbg !93
  br i1 %and.l162, label %and.rhs163, label %and.merge164, !dbg !93

and.rhs163:                                       ; preds = %merge159
  %eq165 = icmp eq i64 %call76, 111, !dbg !93
  %eq.i64166 = zext i1 %eq165 to i64, !dbg !93
  %and.r167 = trunc i64 %eq.i64166 to i1, !dbg !93
  br label %and.merge164, !dbg !93

and.merge164:                                     ; preds = %and.rhs163, %merge159
  %and168 = phi i64 [ 0, %merge159 ], [ %eq.i64166, %and.rhs163 ], !dbg !93
  %and.l169 = trunc i64 %and168 to i1, !dbg !93
  br i1 %and.l169, label %and.rhs170, label %and.merge171, !dbg !93

and.rhs170:                                       ; preds = %and.merge164
  %eq172 = icmp eq i64 %call79, 116, !dbg !93
  %eq.i64173 = zext i1 %eq172 to i64, !dbg !93
  %and.r174 = trunc i64 %eq.i64173 to i1, !dbg !93
  br label %and.merge171, !dbg !93

and.merge171:                                     ; preds = %and.rhs170, %and.merge164
  %and175 = phi i64 [ 0, %and.merge164 ], [ %eq.i64173, %and.rhs170 ], !dbg !93
  %cond176 = trunc i64 %and175 to i1, !dbg !93
  br i1 %cond176, label %then177, label %else178, !dbg !93

then177:                                          ; preds = %and.merge171
  ret i64 32, !dbg !94

else178:                                          ; preds = %and.merge171
  br label %merge179, !dbg !94

merge179:                                         ; preds = %else178
  %eq180 = icmp eq i64 %call73, 109, !dbg !94
  %eq.i64181 = zext i1 %eq180 to i64, !dbg !94
  %and.l182 = trunc i64 %eq.i64181 to i1, !dbg !94
  br i1 %and.l182, label %and.rhs183, label %and.merge184, !dbg !94

and.rhs183:                                       ; preds = %merge179
  %eq185 = icmp eq i64 %call76, 117, !dbg !94
  %eq.i64186 = zext i1 %eq185 to i64, !dbg !94
  %and.r187 = trunc i64 %eq.i64186 to i1, !dbg !94
  br label %and.merge184, !dbg !94

and.merge184:                                     ; preds = %and.rhs183, %merge179
  %and188 = phi i64 [ 0, %merge179 ], [ %eq.i64186, %and.rhs183 ], !dbg !94
  %and.l189 = trunc i64 %and188 to i1, !dbg !94
  br i1 %and.l189, label %and.rhs190, label %and.merge191, !dbg !94

and.rhs190:                                       ; preds = %and.merge184
  %eq192 = icmp eq i64 %call79, 116, !dbg !94
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !94
  %and.r194 = trunc i64 %eq.i64193 to i1, !dbg !94
  br label %and.merge191, !dbg !94

and.merge191:                                     ; preds = %and.rhs190, %and.merge184
  %and195 = phi i64 [ 0, %and.merge184 ], [ %eq.i64193, %and.rhs190 ], !dbg !94
  %cond196 = trunc i64 %and195 to i1, !dbg !94
  br i1 %cond196, label %then197, label %else198, !dbg !94

then197:                                          ; preds = %and.merge191
  ret i64 36, !dbg !95

else198:                                          ; preds = %and.merge191
  br label %merge199, !dbg !95

merge199:                                         ; preds = %else198
  %eq200 = icmp eq i64 %call73, 102, !dbg !95
  %eq.i64201 = zext i1 %eq200 to i64, !dbg !95
  %and.l202 = trunc i64 %eq.i64201 to i1, !dbg !95
  br i1 %and.l202, label %and.rhs203, label %and.merge204, !dbg !95

and.rhs203:                                       ; preds = %merge199
  %eq205 = icmp eq i64 %call76, 111, !dbg !95
  %eq.i64206 = zext i1 %eq205 to i64, !dbg !95
  %and.r207 = trunc i64 %eq.i64206 to i1, !dbg !95
  br label %and.merge204, !dbg !95

and.merge204:                                     ; preds = %and.rhs203, %merge199
  %and208 = phi i64 [ 0, %merge199 ], [ %eq.i64206, %and.rhs203 ], !dbg !95
  %and.l209 = trunc i64 %and208 to i1, !dbg !95
  br i1 %and.l209, label %and.rhs210, label %and.merge211, !dbg !95

and.rhs210:                                       ; preds = %and.merge204
  %eq212 = icmp eq i64 %call79, 114, !dbg !95
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !95
  %and.r214 = trunc i64 %eq.i64213 to i1, !dbg !95
  br label %and.merge211, !dbg !95

and.merge211:                                     ; preds = %and.rhs210, %and.merge204
  %and215 = phi i64 [ 0, %and.merge204 ], [ %eq.i64213, %and.rhs210 ], !dbg !95
  %cond216 = trunc i64 %and215 to i1, !dbg !95
  br i1 %cond216, label %then217, label %else218, !dbg !95

then217:                                          ; preds = %and.merge211
  ret i64 23, !dbg !89

else218:                                          ; preds = %and.merge211
  br label %merge219, !dbg !89

merge219:                                         ; preds = %else218
  br label %merge71, !dbg !89

then224:                                          ; preds = %merge71
  %name227 = load i64, ptr %name, align 8, !dbg !96, !tbaa !6
  %call228 = call i64 @byte_at(i64 %name227, i64 0), !dbg !96
  %c0229 = alloca i64, align 8, !dbg !96
  store i64 %call228, ptr %c0229, align 8, !dbg !96
    #dbg_declare(ptr %c0229, !33, !DIExpression(), !97)
  %name230 = load i64, ptr %name, align 8, !dbg !98, !tbaa !6
  %call231 = call i64 @byte_at(i64 %name230, i64 1), !dbg !98
  %c1232 = alloca i64, align 8, !dbg !98
  store i64 %call231, ptr %c1232, align 8, !dbg !98
    #dbg_declare(ptr %c1232, !34, !DIExpression(), !99)
  %name233 = load i64, ptr %name, align 8, !dbg !100, !tbaa !6
  %call234 = call i64 @byte_at(i64 %name233, i64 2), !dbg !100
  %c2235 = alloca i64, align 8, !dbg !100
  store i64 %call234, ptr %c2235, align 8, !dbg !100
    #dbg_declare(ptr %c2235, !35, !DIExpression(), !101)
  %name236 = load i64, ptr %name, align 8, !dbg !102, !tbaa !6
  %call237 = call i64 @byte_at(i64 %name236, i64 3), !dbg !102
  %c3 = alloca i64, align 8, !dbg !102
  store i64 %call237, ptr %c3, align 8, !dbg !102
    #dbg_declare(ptr %c3, !36, !DIExpression(), !103)
  %eq238 = icmp eq i64 %call228, 101, !dbg !102
  %eq.i64239 = zext i1 %eq238 to i64, !dbg !102
  %and.l240 = trunc i64 %eq.i64239 to i1, !dbg !102
  br i1 %and.l240, label %and.rhs241, label %and.merge242, !dbg !102

else225:                                          ; preds = %merge71
  br label %merge226, !dbg !104

merge226:                                         ; preds = %else225, %merge453
  %ifval454 = phi i64 [ 0, %merge453 ], [ 0, %else225 ], !dbg !104
  %eq455 = icmp eq i64 %call, 5, !dbg !104
  %eq.i64456 = zext i1 %eq455 to i64, !dbg !104
  %cond457 = trunc i64 %eq.i64456 to i1, !dbg !104
  br i1 %cond457, label %then458, label %else459, !dbg !104

and.rhs241:                                       ; preds = %then224
  %eq243 = icmp eq i64 %call231, 108, !dbg !102
  %eq.i64244 = zext i1 %eq243 to i64, !dbg !102
  %and.r245 = trunc i64 %eq.i64244 to i1, !dbg !102
  br label %and.merge242, !dbg !102

and.merge242:                                     ; preds = %and.rhs241, %then224
  %and246 = phi i64 [ 0, %then224 ], [ %eq.i64244, %and.rhs241 ], !dbg !102
  %and.l247 = trunc i64 %and246 to i1, !dbg !102
  br i1 %and.l247, label %and.rhs248, label %and.merge249, !dbg !102

and.rhs248:                                       ; preds = %and.merge242
  %eq250 = icmp eq i64 %call234, 115, !dbg !102
  %eq.i64251 = zext i1 %eq250 to i64, !dbg !102
  %and.r252 = trunc i64 %eq.i64251 to i1, !dbg !102
  br label %and.merge249, !dbg !102

and.merge249:                                     ; preds = %and.rhs248, %and.merge242
  %and253 = phi i64 [ 0, %and.merge242 ], [ %eq.i64251, %and.rhs248 ], !dbg !102
  %and.l254 = trunc i64 %and253 to i1, !dbg !102
  br i1 %and.l254, label %and.rhs255, label %and.merge256, !dbg !102

and.rhs255:                                       ; preds = %and.merge249
  %eq257 = icmp eq i64 %call237, 101, !dbg !102
  %eq.i64258 = zext i1 %eq257 to i64, !dbg !102
  %and.r259 = trunc i64 %eq.i64258 to i1, !dbg !102
  br label %and.merge256, !dbg !102

and.merge256:                                     ; preds = %and.rhs255, %and.merge249
  %and260 = phi i64 [ 0, %and.merge249 ], [ %eq.i64258, %and.rhs255 ], !dbg !102
  %cond261 = trunc i64 %and260 to i1, !dbg !102
  br i1 %cond261, label %then262, label %else263, !dbg !102

then262:                                          ; preds = %and.merge256
  ret i64 21, !dbg !105

else263:                                          ; preds = %and.merge256
  br label %merge264, !dbg !105

merge264:                                         ; preds = %else263
  %eq265 = icmp eq i64 %call228, 101, !dbg !105
  %eq.i64266 = zext i1 %eq265 to i64, !dbg !105
  %and.l267 = trunc i64 %eq.i64266 to i1, !dbg !105
  br i1 %and.l267, label %and.rhs268, label %and.merge269, !dbg !105

and.rhs268:                                       ; preds = %merge264
  %eq270 = icmp eq i64 %call231, 110, !dbg !105
  %eq.i64271 = zext i1 %eq270 to i64, !dbg !105
  %and.r272 = trunc i64 %eq.i64271 to i1, !dbg !105
  br label %and.merge269, !dbg !105

and.merge269:                                     ; preds = %and.rhs268, %merge264
  %and273 = phi i64 [ 0, %merge264 ], [ %eq.i64271, %and.rhs268 ], !dbg !105
  %and.l274 = trunc i64 %and273 to i1, !dbg !105
  br i1 %and.l274, label %and.rhs275, label %and.merge276, !dbg !105

and.rhs275:                                       ; preds = %and.merge269
  %eq277 = icmp eq i64 %call234, 117, !dbg !105
  %eq.i64278 = zext i1 %eq277 to i64, !dbg !105
  %and.r279 = trunc i64 %eq.i64278 to i1, !dbg !105
  br label %and.merge276, !dbg !105

and.merge276:                                     ; preds = %and.rhs275, %and.merge269
  %and280 = phi i64 [ 0, %and.merge269 ], [ %eq.i64278, %and.rhs275 ], !dbg !105
  %and.l281 = trunc i64 %and280 to i1, !dbg !105
  br i1 %and.l281, label %and.rhs282, label %and.merge283, !dbg !105

and.rhs282:                                       ; preds = %and.merge276
  %eq284 = icmp eq i64 %call237, 109, !dbg !105
  %eq.i64285 = zext i1 %eq284 to i64, !dbg !105
  %and.r286 = trunc i64 %eq.i64285 to i1, !dbg !105
  br label %and.merge283, !dbg !105

and.merge283:                                     ; preds = %and.rhs282, %and.merge276
  %and287 = phi i64 [ 0, %and.merge276 ], [ %eq.i64285, %and.rhs282 ], !dbg !105
  %cond288 = trunc i64 %and287 to i1, !dbg !105
  br i1 %cond288, label %then289, label %else290, !dbg !105

then289:                                          ; preds = %and.merge283
  ret i64 14, !dbg !106

else290:                                          ; preds = %and.merge283
  br label %merge291, !dbg !106

merge291:                                         ; preds = %else290
  %eq292 = icmp eq i64 %call228, 116, !dbg !106
  %eq.i64293 = zext i1 %eq292 to i64, !dbg !106
  %and.l294 = trunc i64 %eq.i64293 to i1, !dbg !106
  br i1 %and.l294, label %and.rhs295, label %and.merge296, !dbg !106

and.rhs295:                                       ; preds = %merge291
  %eq297 = icmp eq i64 %call231, 114, !dbg !106
  %eq.i64298 = zext i1 %eq297 to i64, !dbg !106
  %and.r299 = trunc i64 %eq.i64298 to i1, !dbg !106
  br label %and.merge296, !dbg !106

and.merge296:                                     ; preds = %and.rhs295, %merge291
  %and300 = phi i64 [ 0, %merge291 ], [ %eq.i64298, %and.rhs295 ], !dbg !106
  %and.l301 = trunc i64 %and300 to i1, !dbg !106
  br i1 %and.l301, label %and.rhs302, label %and.merge303, !dbg !106

and.rhs302:                                       ; preds = %and.merge296
  %eq304 = icmp eq i64 %call234, 117, !dbg !106
  %eq.i64305 = zext i1 %eq304 to i64, !dbg !106
  %and.r306 = trunc i64 %eq.i64305 to i1, !dbg !106
  br label %and.merge303, !dbg !106

and.merge303:                                     ; preds = %and.rhs302, %and.merge296
  %and307 = phi i64 [ 0, %and.merge296 ], [ %eq.i64305, %and.rhs302 ], !dbg !106
  %and.l308 = trunc i64 %and307 to i1, !dbg !106
  br i1 %and.l308, label %and.rhs309, label %and.merge310, !dbg !106

and.rhs309:                                       ; preds = %and.merge303
  %eq311 = icmp eq i64 %call237, 101, !dbg !106
  %eq.i64312 = zext i1 %eq311 to i64, !dbg !106
  %and.r313 = trunc i64 %eq.i64312 to i1, !dbg !106
  br label %and.merge310, !dbg !106

and.merge310:                                     ; preds = %and.rhs309, %and.merge303
  %and314 = phi i64 [ 0, %and.merge303 ], [ %eq.i64312, %and.rhs309 ], !dbg !106
  %cond315 = trunc i64 %and314 to i1, !dbg !106
  br i1 %cond315, label %then316, label %else317, !dbg !106

then316:                                          ; preds = %and.merge310
  ret i64 33, !dbg !107

else317:                                          ; preds = %and.merge310
  br label %merge318, !dbg !107

merge318:                                         ; preds = %else317
  %eq319 = icmp eq i64 %call228, 115, !dbg !107
  %eq.i64320 = zext i1 %eq319 to i64, !dbg !107
  %and.l321 = trunc i64 %eq.i64320 to i1, !dbg !107
  br i1 %and.l321, label %and.rhs322, label %and.merge323, !dbg !107

and.rhs322:                                       ; preds = %merge318
  %eq324 = icmp eq i64 %call231, 101, !dbg !107
  %eq.i64325 = zext i1 %eq324 to i64, !dbg !107
  %and.r326 = trunc i64 %eq.i64325 to i1, !dbg !107
  br label %and.merge323, !dbg !107

and.merge323:                                     ; preds = %and.rhs322, %merge318
  %and327 = phi i64 [ 0, %merge318 ], [ %eq.i64325, %and.rhs322 ], !dbg !107
  %and.l328 = trunc i64 %and327 to i1, !dbg !107
  br i1 %and.l328, label %and.rhs329, label %and.merge330, !dbg !107

and.rhs329:                                       ; preds = %and.merge323
  %eq331 = icmp eq i64 %call234, 108, !dbg !107
  %eq.i64332 = zext i1 %eq331 to i64, !dbg !107
  %and.r333 = trunc i64 %eq.i64332 to i1, !dbg !107
  br label %and.merge330, !dbg !107

and.merge330:                                     ; preds = %and.rhs329, %and.merge323
  %and334 = phi i64 [ 0, %and.merge323 ], [ %eq.i64332, %and.rhs329 ], !dbg !107
  %and.l335 = trunc i64 %and334 to i1, !dbg !107
  br i1 %and.l335, label %and.rhs336, label %and.merge337, !dbg !107

and.rhs336:                                       ; preds = %and.merge330
  %eq338 = icmp eq i64 %call237, 102, !dbg !107
  %eq.i64339 = zext i1 %eq338 to i64, !dbg !107
  %and.r340 = trunc i64 %eq.i64339 to i1, !dbg !107
  br label %and.merge337, !dbg !107

and.merge337:                                     ; preds = %and.rhs336, %and.merge330
  %and341 = phi i64 [ 0, %and.merge330 ], [ %eq.i64339, %and.rhs336 ], !dbg !107
  %cond342 = trunc i64 %and341 to i1, !dbg !107
  br i1 %cond342, label %then343, label %else344, !dbg !107

then343:                                          ; preds = %and.merge337
  ret i64 41, !dbg !108

else344:                                          ; preds = %and.merge337
  br label %merge345, !dbg !108

merge345:                                         ; preds = %else344
  %eq346 = icmp eq i64 %call228, 116, !dbg !108
  %eq.i64347 = zext i1 %eq346 to i64, !dbg !108
  %and.l348 = trunc i64 %eq.i64347 to i1, !dbg !108
  br i1 %and.l348, label %and.rhs349, label %and.merge350, !dbg !108

and.rhs349:                                       ; preds = %merge345
  %eq351 = icmp eq i64 %call231, 101, !dbg !108
  %eq.i64352 = zext i1 %eq351 to i64, !dbg !108
  %and.r353 = trunc i64 %eq.i64352 to i1, !dbg !108
  br label %and.merge350, !dbg !108

and.merge350:                                     ; preds = %and.rhs349, %merge345
  %and354 = phi i64 [ 0, %merge345 ], [ %eq.i64352, %and.rhs349 ], !dbg !108
  %and.l355 = trunc i64 %and354 to i1, !dbg !108
  br i1 %and.l355, label %and.rhs356, label %and.merge357, !dbg !108

and.rhs356:                                       ; preds = %and.merge350
  %eq358 = icmp eq i64 %call234, 115, !dbg !108
  %eq.i64359 = zext i1 %eq358 to i64, !dbg !108
  %and.r360 = trunc i64 %eq.i64359 to i1, !dbg !108
  br label %and.merge357, !dbg !108

and.merge357:                                     ; preds = %and.rhs356, %and.merge350
  %and361 = phi i64 [ 0, %and.merge350 ], [ %eq.i64359, %and.rhs356 ], !dbg !108
  %and.l362 = trunc i64 %and361 to i1, !dbg !108
  br i1 %and.l362, label %and.rhs363, label %and.merge364, !dbg !108

and.rhs363:                                       ; preds = %and.merge357
  %eq365 = icmp eq i64 %call237, 116, !dbg !108
  %eq.i64366 = zext i1 %eq365 to i64, !dbg !108
  %and.r367 = trunc i64 %eq.i64366 to i1, !dbg !108
  br label %and.merge364, !dbg !108

and.merge364:                                     ; preds = %and.rhs363, %and.merge357
  %and368 = phi i64 [ 0, %and.merge357 ], [ %eq.i64366, %and.rhs363 ], !dbg !108
  %cond369 = trunc i64 %and368 to i1, !dbg !108
  br i1 %cond369, label %then370, label %else371, !dbg !108

then370:                                          ; preds = %and.merge364
  ret i64 42, !dbg !109

else371:                                          ; preds = %and.merge364
  br label %merge372, !dbg !109

merge372:                                         ; preds = %else371
  %eq373 = icmp eq i64 %call228, 116, !dbg !109
  %eq.i64374 = zext i1 %eq373 to i64, !dbg !109
  %and.l375 = trunc i64 %eq.i64374 to i1, !dbg !109
  br i1 %and.l375, label %and.rhs376, label %and.merge377, !dbg !109

and.rhs376:                                       ; preds = %merge372
  %eq378 = icmp eq i64 %call231, 121, !dbg !109
  %eq.i64379 = zext i1 %eq378 to i64, !dbg !109
  %and.r380 = trunc i64 %eq.i64379 to i1, !dbg !109
  br label %and.merge377, !dbg !109

and.merge377:                                     ; preds = %and.rhs376, %merge372
  %and381 = phi i64 [ 0, %merge372 ], [ %eq.i64379, %and.rhs376 ], !dbg !109
  %and.l382 = trunc i64 %and381 to i1, !dbg !109
  br i1 %and.l382, label %and.rhs383, label %and.merge384, !dbg !109

and.rhs383:                                       ; preds = %and.merge377
  %eq385 = icmp eq i64 %call234, 112, !dbg !109
  %eq.i64386 = zext i1 %eq385 to i64, !dbg !109
  %and.r387 = trunc i64 %eq.i64386 to i1, !dbg !109
  br label %and.merge384, !dbg !109

and.merge384:                                     ; preds = %and.rhs383, %and.merge377
  %and388 = phi i64 [ 0, %and.merge377 ], [ %eq.i64386, %and.rhs383 ], !dbg !109
  %and.l389 = trunc i64 %and388 to i1, !dbg !109
  br i1 %and.l389, label %and.rhs390, label %and.merge391, !dbg !109

and.rhs390:                                       ; preds = %and.merge384
  %eq392 = icmp eq i64 %call237, 101, !dbg !109
  %eq.i64393 = zext i1 %eq392 to i64, !dbg !109
  %and.r394 = trunc i64 %eq.i64393 to i1, !dbg !109
  br label %and.merge391, !dbg !109

and.merge391:                                     ; preds = %and.rhs390, %and.merge384
  %and395 = phi i64 [ 0, %and.merge384 ], [ %eq.i64393, %and.rhs390 ], !dbg !109
  %cond396 = trunc i64 %and395 to i1, !dbg !109
  br i1 %cond396, label %then397, label %else398, !dbg !109

then397:                                          ; preds = %and.merge391
  ret i64 44, !dbg !110

else398:                                          ; preds = %and.merge391
  br label %merge399, !dbg !110

merge399:                                         ; preds = %else398
  %eq400 = icmp eq i64 %call228, 105, !dbg !110
  %eq.i64401 = zext i1 %eq400 to i64, !dbg !110
  %and.l402 = trunc i64 %eq.i64401 to i1, !dbg !110
  br i1 %and.l402, label %and.rhs403, label %and.merge404, !dbg !110

and.rhs403:                                       ; preds = %merge399
  %eq405 = icmp eq i64 %call231, 109, !dbg !110
  %eq.i64406 = zext i1 %eq405 to i64, !dbg !110
  %and.r407 = trunc i64 %eq.i64406 to i1, !dbg !110
  br label %and.merge404, !dbg !110

and.merge404:                                     ; preds = %and.rhs403, %merge399
  %and408 = phi i64 [ 0, %merge399 ], [ %eq.i64406, %and.rhs403 ], !dbg !110
  %and.l409 = trunc i64 %and408 to i1, !dbg !110
  br i1 %and.l409, label %and.rhs410, label %and.merge411, !dbg !110

and.rhs410:                                       ; preds = %and.merge404
  %eq412 = icmp eq i64 %call234, 112, !dbg !110
  %eq.i64413 = zext i1 %eq412 to i64, !dbg !110
  %and.r414 = trunc i64 %eq.i64413 to i1, !dbg !110
  br label %and.merge411, !dbg !110

and.merge411:                                     ; preds = %and.rhs410, %and.merge404
  %and415 = phi i64 [ 0, %and.merge404 ], [ %eq.i64413, %and.rhs410 ], !dbg !110
  %and.l416 = trunc i64 %and415 to i1, !dbg !110
  br i1 %and.l416, label %and.rhs417, label %and.merge418, !dbg !110

and.rhs417:                                       ; preds = %and.merge411
  %eq419 = icmp eq i64 %call237, 108, !dbg !110
  %eq.i64420 = zext i1 %eq419 to i64, !dbg !110
  %and.r421 = trunc i64 %eq.i64420 to i1, !dbg !110
  br label %and.merge418, !dbg !110

and.merge418:                                     ; preds = %and.rhs417, %and.merge411
  %and422 = phi i64 [ 0, %and.merge411 ], [ %eq.i64420, %and.rhs417 ], !dbg !110
  %cond423 = trunc i64 %and422 to i1, !dbg !110
  br i1 %cond423, label %then424, label %else425, !dbg !110

then424:                                          ; preds = %and.merge418
  ret i64 37, !dbg !111

else425:                                          ; preds = %and.merge418
  br label %merge426, !dbg !111

merge426:                                         ; preds = %else425
  %eq427 = icmp eq i64 %call228, 118, !dbg !111
  %eq.i64428 = zext i1 %eq427 to i64, !dbg !111
  %and.l429 = trunc i64 %eq.i64428 to i1, !dbg !111
  br i1 %and.l429, label %and.rhs430, label %and.merge431, !dbg !111

and.rhs430:                                       ; preds = %merge426
  %eq432 = icmp eq i64 %call231, 111, !dbg !111
  %eq.i64433 = zext i1 %eq432 to i64, !dbg !111
  %and.r434 = trunc i64 %eq.i64433 to i1, !dbg !111
  br label %and.merge431, !dbg !111

and.merge431:                                     ; preds = %and.rhs430, %merge426
  %and435 = phi i64 [ 0, %merge426 ], [ %eq.i64433, %and.rhs430 ], !dbg !111
  %and.l436 = trunc i64 %and435 to i1, !dbg !111
  br i1 %and.l436, label %and.rhs437, label %and.merge438, !dbg !111

and.rhs437:                                       ; preds = %and.merge431
  %eq439 = icmp eq i64 %call234, 105, !dbg !111
  %eq.i64440 = zext i1 %eq439 to i64, !dbg !111
  %and.r441 = trunc i64 %eq.i64440 to i1, !dbg !111
  br label %and.merge438, !dbg !111

and.merge438:                                     ; preds = %and.rhs437, %and.merge431
  %and442 = phi i64 [ 0, %and.merge431 ], [ %eq.i64440, %and.rhs437 ], !dbg !111
  %and.l443 = trunc i64 %and442 to i1, !dbg !111
  br i1 %and.l443, label %and.rhs444, label %and.merge445, !dbg !111

and.rhs444:                                       ; preds = %and.merge438
  %eq446 = icmp eq i64 %call237, 100, !dbg !111
  %eq.i64447 = zext i1 %eq446 to i64, !dbg !111
  %and.r448 = trunc i64 %eq.i64447 to i1, !dbg !111
  br label %and.merge445, !dbg !111

and.merge445:                                     ; preds = %and.rhs444, %and.merge438
  %and449 = phi i64 [ 0, %and.merge438 ], [ %eq.i64447, %and.rhs444 ], !dbg !111
  %cond450 = trunc i64 %and449 to i1, !dbg !111
  br i1 %cond450, label %then451, label %else452, !dbg !111

then451:                                          ; preds = %and.merge445
  ret i64 3, !dbg !104

else452:                                          ; preds = %and.merge445
  br label %merge453, !dbg !104

merge453:                                         ; preds = %else452
  br label %merge226, !dbg !104

then458:                                          ; preds = %merge226
  %name461 = load i64, ptr %name, align 8, !dbg !112, !tbaa !6
  %call462 = call i64 @byte_at(i64 %name461, i64 0), !dbg !112
  %c0463 = alloca i64, align 8, !dbg !112
  store i64 %call462, ptr %c0463, align 8, !dbg !112
    #dbg_declare(ptr %c0463, !37, !DIExpression(), !113)
  %name464 = load i64, ptr %name, align 8, !dbg !114, !tbaa !6
  %call465 = call i64 @byte_at(i64 %name464, i64 1), !dbg !114
  %c1466 = alloca i64, align 8, !dbg !114
  store i64 %call465, ptr %c1466, align 8, !dbg !114
    #dbg_declare(ptr %c1466, !38, !DIExpression(), !115)
  %name467 = load i64, ptr %name, align 8, !dbg !116, !tbaa !6
  %call468 = call i64 @byte_at(i64 %name467, i64 2), !dbg !116
  %c2469 = alloca i64, align 8, !dbg !116
  store i64 %call468, ptr %c2469, align 8, !dbg !116
    #dbg_declare(ptr %c2469, !39, !DIExpression(), !117)
  %name470 = load i64, ptr %name, align 8, !dbg !118, !tbaa !6
  %call471 = call i64 @byte_at(i64 %name470, i64 3), !dbg !118
  %c3472 = alloca i64, align 8, !dbg !118
  store i64 %call471, ptr %c3472, align 8, !dbg !118
    #dbg_declare(ptr %c3472, !40, !DIExpression(), !119)
  %name473 = load i64, ptr %name, align 8, !dbg !120, !tbaa !6
  %call474 = call i64 @byte_at(i64 %name473, i64 4), !dbg !120
  %c4 = alloca i64, align 8, !dbg !120
  store i64 %call474, ptr %c4, align 8, !dbg !120
    #dbg_declare(ptr %c4, !41, !DIExpression(), !121)
  %eq475 = icmp eq i64 %call462, 99, !dbg !120
  %eq.i64476 = zext i1 %eq475 to i64, !dbg !120
  %and.l477 = trunc i64 %eq.i64476 to i1, !dbg !120
  br i1 %and.l477, label %and.rhs478, label %and.merge479, !dbg !120

else459:                                          ; preds = %merge226
  br label %merge460, !dbg !122

merge460:                                         ; preds = %else459, %merge780
  %ifval781 = phi i64 [ 0, %merge780 ], [ 0, %else459 ], !dbg !122
  %eq782 = icmp eq i64 %call, 6, !dbg !122
  %eq.i64783 = zext i1 %eq782 to i64, !dbg !122
  %cond784 = trunc i64 %eq.i64783 to i1, !dbg !122
  br i1 %cond784, label %then785, label %else786, !dbg !122

and.rhs478:                                       ; preds = %then458
  %eq480 = icmp eq i64 %call465, 111, !dbg !120
  %eq.i64481 = zext i1 %eq480 to i64, !dbg !120
  %and.r482 = trunc i64 %eq.i64481 to i1, !dbg !120
  br label %and.merge479, !dbg !120

and.merge479:                                     ; preds = %and.rhs478, %then458
  %and483 = phi i64 [ 0, %then458 ], [ %eq.i64481, %and.rhs478 ], !dbg !120
  %and.l484 = trunc i64 %and483 to i1, !dbg !120
  br i1 %and.l484, label %and.rhs485, label %and.merge486, !dbg !120

and.rhs485:                                       ; preds = %and.merge479
  %eq487 = icmp eq i64 %call468, 110, !dbg !120
  %eq.i64488 = zext i1 %eq487 to i64, !dbg !120
  %and.r489 = trunc i64 %eq.i64488 to i1, !dbg !120
  br label %and.merge486, !dbg !120

and.merge486:                                     ; preds = %and.rhs485, %and.merge479
  %and490 = phi i64 [ 0, %and.merge479 ], [ %eq.i64488, %and.rhs485 ], !dbg !120
  %and.l491 = trunc i64 %and490 to i1, !dbg !120
  br i1 %and.l491, label %and.rhs492, label %and.merge493, !dbg !120

and.rhs492:                                       ; preds = %and.merge486
  %eq494 = icmp eq i64 %call471, 115, !dbg !120
  %eq.i64495 = zext i1 %eq494 to i64, !dbg !120
  %and.r496 = trunc i64 %eq.i64495 to i1, !dbg !120
  br label %and.merge493, !dbg !120

and.merge493:                                     ; preds = %and.rhs492, %and.merge486
  %and497 = phi i64 [ 0, %and.merge486 ], [ %eq.i64495, %and.rhs492 ], !dbg !120
  %and.l498 = trunc i64 %and497 to i1, !dbg !120
  br i1 %and.l498, label %and.rhs499, label %and.merge500, !dbg !120

and.rhs499:                                       ; preds = %and.merge493
  %eq501 = icmp eq i64 %call474, 116, !dbg !120
  %eq.i64502 = zext i1 %eq501 to i64, !dbg !120
  %and.r503 = trunc i64 %eq.i64502 to i1, !dbg !120
  br label %and.merge500, !dbg !120

and.merge500:                                     ; preds = %and.rhs499, %and.merge493
  %and504 = phi i64 [ 0, %and.merge493 ], [ %eq.i64502, %and.rhs499 ], !dbg !120
  %cond505 = trunc i64 %and504 to i1, !dbg !120
  br i1 %cond505, label %then506, label %else507, !dbg !120

then506:                                          ; preds = %and.merge500
  ret i64 11, !dbg !123

else507:                                          ; preds = %and.merge500
  br label %merge508, !dbg !123

merge508:                                         ; preds = %else507
  %eq509 = icmp eq i64 %call462, 119, !dbg !123
  %eq.i64510 = zext i1 %eq509 to i64, !dbg !123
  %and.l511 = trunc i64 %eq.i64510 to i1, !dbg !123
  br i1 %and.l511, label %and.rhs512, label %and.merge513, !dbg !123

and.rhs512:                                       ; preds = %merge508
  %eq514 = icmp eq i64 %call465, 104, !dbg !123
  %eq.i64515 = zext i1 %eq514 to i64, !dbg !123
  %and.r516 = trunc i64 %eq.i64515 to i1, !dbg !123
  br label %and.merge513, !dbg !123

and.merge513:                                     ; preds = %and.rhs512, %merge508
  %and517 = phi i64 [ 0, %merge508 ], [ %eq.i64515, %and.rhs512 ], !dbg !123
  %and.l518 = trunc i64 %and517 to i1, !dbg !123
  br i1 %and.l518, label %and.rhs519, label %and.merge520, !dbg !123

and.rhs519:                                       ; preds = %and.merge513
  %eq521 = icmp eq i64 %call468, 105, !dbg !123
  %eq.i64522 = zext i1 %eq521 to i64, !dbg !123
  %and.r523 = trunc i64 %eq.i64522 to i1, !dbg !123
  br label %and.merge520, !dbg !123

and.merge520:                                     ; preds = %and.rhs519, %and.merge513
  %and524 = phi i64 [ 0, %and.merge513 ], [ %eq.i64522, %and.rhs519 ], !dbg !123
  %and.l525 = trunc i64 %and524 to i1, !dbg !123
  br i1 %and.l525, label %and.rhs526, label %and.merge527, !dbg !123

and.rhs526:                                       ; preds = %and.merge520
  %eq528 = icmp eq i64 %call471, 108, !dbg !123
  %eq.i64529 = zext i1 %eq528 to i64, !dbg !123
  %and.r530 = trunc i64 %eq.i64529 to i1, !dbg !123
  br label %and.merge527, !dbg !123

and.merge527:                                     ; preds = %and.rhs526, %and.merge520
  %and531 = phi i64 [ 0, %and.merge520 ], [ %eq.i64529, %and.rhs526 ], !dbg !123
  %and.l532 = trunc i64 %and531 to i1, !dbg !123
  br i1 %and.l532, label %and.rhs533, label %and.merge534, !dbg !123

and.rhs533:                                       ; preds = %and.merge527
  %eq535 = icmp eq i64 %call474, 101, !dbg !123
  %eq.i64536 = zext i1 %eq535 to i64, !dbg !123
  %and.r537 = trunc i64 %eq.i64536 to i1, !dbg !123
  br label %and.merge534, !dbg !123

and.merge534:                                     ; preds = %and.rhs533, %and.merge527
  %and538 = phi i64 [ 0, %and.merge527 ], [ %eq.i64536, %and.rhs533 ], !dbg !123
  %cond539 = trunc i64 %and538 to i1, !dbg !123
  br i1 %cond539, label %then540, label %else541, !dbg !123

then540:                                          ; preds = %and.merge534
  ret i64 24, !dbg !124

else541:                                          ; preds = %and.merge534
  br label %merge542, !dbg !124

merge542:                                         ; preds = %else541
  %eq543 = icmp eq i64 %call462, 98, !dbg !124
  %eq.i64544 = zext i1 %eq543 to i64, !dbg !124
  %and.l545 = trunc i64 %eq.i64544 to i1, !dbg !124
  br i1 %and.l545, label %and.rhs546, label %and.merge547, !dbg !124

and.rhs546:                                       ; preds = %merge542
  %eq548 = icmp eq i64 %call465, 114, !dbg !124
  %eq.i64549 = zext i1 %eq548 to i64, !dbg !124
  %and.r550 = trunc i64 %eq.i64549 to i1, !dbg !124
  br label %and.merge547, !dbg !124

and.merge547:                                     ; preds = %and.rhs546, %merge542
  %and551 = phi i64 [ 0, %merge542 ], [ %eq.i64549, %and.rhs546 ], !dbg !124
  %and.l552 = trunc i64 %and551 to i1, !dbg !124
  br i1 %and.l552, label %and.rhs553, label %and.merge554, !dbg !124

and.rhs553:                                       ; preds = %and.merge547
  %eq555 = icmp eq i64 %call468, 101, !dbg !124
  %eq.i64556 = zext i1 %eq555 to i64, !dbg !124
  %and.r557 = trunc i64 %eq.i64556 to i1, !dbg !124
  br label %and.merge554, !dbg !124

and.merge554:                                     ; preds = %and.rhs553, %and.merge547
  %and558 = phi i64 [ 0, %and.merge547 ], [ %eq.i64556, %and.rhs553 ], !dbg !124
  %and.l559 = trunc i64 %and558 to i1, !dbg !124
  br i1 %and.l559, label %and.rhs560, label %and.merge561, !dbg !124

and.rhs560:                                       ; preds = %and.merge554
  %eq562 = icmp eq i64 %call471, 97, !dbg !124
  %eq.i64563 = zext i1 %eq562 to i64, !dbg !124
  %and.r564 = trunc i64 %eq.i64563 to i1, !dbg !124
  br label %and.merge561, !dbg !124

and.merge561:                                     ; preds = %and.rhs560, %and.merge554
  %and565 = phi i64 [ 0, %and.merge554 ], [ %eq.i64563, %and.rhs560 ], !dbg !124
  %and.l566 = trunc i64 %and565 to i1, !dbg !124
  br i1 %and.l566, label %and.rhs567, label %and.merge568, !dbg !124

and.rhs567:                                       ; preds = %and.merge561
  %eq569 = icmp eq i64 %call474, 107, !dbg !124
  %eq.i64570 = zext i1 %eq569 to i64, !dbg !124
  %and.r571 = trunc i64 %eq.i64570 to i1, !dbg !124
  br label %and.merge568, !dbg !124

and.merge568:                                     ; preds = %and.rhs567, %and.merge561
  %and572 = phi i64 [ 0, %and.merge561 ], [ %eq.i64570, %and.rhs567 ], !dbg !124
  %cond573 = trunc i64 %and572 to i1, !dbg !124
  br i1 %cond573, label %then574, label %else575, !dbg !124

then574:                                          ; preds = %and.merge568
  ret i64 26, !dbg !125

else575:                                          ; preds = %and.merge568
  br label %merge576, !dbg !125

merge576:                                         ; preds = %else575
  %eq577 = icmp eq i64 %call462, 102, !dbg !125
  %eq.i64578 = zext i1 %eq577 to i64, !dbg !125
  %and.l579 = trunc i64 %eq.i64578 to i1, !dbg !125
  br i1 %and.l579, label %and.rhs580, label %and.merge581, !dbg !125

and.rhs580:                                       ; preds = %merge576
  %eq582 = icmp eq i64 %call465, 97, !dbg !125
  %eq.i64583 = zext i1 %eq582 to i64, !dbg !125
  %and.r584 = trunc i64 %eq.i64583 to i1, !dbg !125
  br label %and.merge581, !dbg !125

and.merge581:                                     ; preds = %and.rhs580, %merge576
  %and585 = phi i64 [ 0, %merge576 ], [ %eq.i64583, %and.rhs580 ], !dbg !125
  %and.l586 = trunc i64 %and585 to i1, !dbg !125
  br i1 %and.l586, label %and.rhs587, label %and.merge588, !dbg !125

and.rhs587:                                       ; preds = %and.merge581
  %eq589 = icmp eq i64 %call468, 108, !dbg !125
  %eq.i64590 = zext i1 %eq589 to i64, !dbg !125
  %and.r591 = trunc i64 %eq.i64590 to i1, !dbg !125
  br label %and.merge588, !dbg !125

and.merge588:                                     ; preds = %and.rhs587, %and.merge581
  %and592 = phi i64 [ 0, %and.merge581 ], [ %eq.i64590, %and.rhs587 ], !dbg !125
  %and.l593 = trunc i64 %and592 to i1, !dbg !125
  br i1 %and.l593, label %and.rhs594, label %and.merge595, !dbg !125

and.rhs594:                                       ; preds = %and.merge588
  %eq596 = icmp eq i64 %call471, 115, !dbg !125
  %eq.i64597 = zext i1 %eq596 to i64, !dbg !125
  %and.r598 = trunc i64 %eq.i64597 to i1, !dbg !125
  br label %and.merge595, !dbg !125

and.merge595:                                     ; preds = %and.rhs594, %and.merge588
  %and599 = phi i64 [ 0, %and.merge588 ], [ %eq.i64597, %and.rhs594 ], !dbg !125
  %and.l600 = trunc i64 %and599 to i1, !dbg !125
  br i1 %and.l600, label %and.rhs601, label %and.merge602, !dbg !125

and.rhs601:                                       ; preds = %and.merge595
  %eq603 = icmp eq i64 %call474, 101, !dbg !125
  %eq.i64604 = zext i1 %eq603 to i64, !dbg !125
  %and.r605 = trunc i64 %eq.i64604 to i1, !dbg !125
  br label %and.merge602, !dbg !125

and.merge602:                                     ; preds = %and.rhs601, %and.merge595
  %and606 = phi i64 [ 0, %and.merge595 ], [ %eq.i64604, %and.rhs601 ], !dbg !125
  %cond607 = trunc i64 %and606 to i1, !dbg !125
  br i1 %cond607, label %then608, label %else609, !dbg !125

then608:                                          ; preds = %and.merge602
  ret i64 34, !dbg !126

else609:                                          ; preds = %and.merge602
  br label %merge610, !dbg !126

merge610:                                         ; preds = %else609
  %eq611 = icmp eq i64 %call462, 109, !dbg !126
  %eq.i64612 = zext i1 %eq611 to i64, !dbg !126
  %and.l613 = trunc i64 %eq.i64612 to i1, !dbg !126
  br i1 %and.l613, label %and.rhs614, label %and.merge615, !dbg !126

and.rhs614:                                       ; preds = %merge610
  %eq616 = icmp eq i64 %call465, 97, !dbg !126
  %eq.i64617 = zext i1 %eq616 to i64, !dbg !126
  %and.r618 = trunc i64 %eq.i64617 to i1, !dbg !126
  br label %and.merge615, !dbg !126

and.merge615:                                     ; preds = %and.rhs614, %merge610
  %and619 = phi i64 [ 0, %merge610 ], [ %eq.i64617, %and.rhs614 ], !dbg !126
  %and.l620 = trunc i64 %and619 to i1, !dbg !126
  br i1 %and.l620, label %and.rhs621, label %and.merge622, !dbg !126

and.rhs621:                                       ; preds = %and.merge615
  %eq623 = icmp eq i64 %call468, 116, !dbg !126
  %eq.i64624 = zext i1 %eq623 to i64, !dbg !126
  %and.r625 = trunc i64 %eq.i64624 to i1, !dbg !126
  br label %and.merge622, !dbg !126

and.merge622:                                     ; preds = %and.rhs621, %and.merge615
  %and626 = phi i64 [ 0, %and.merge615 ], [ %eq.i64624, %and.rhs621 ], !dbg !126
  %and.l627 = trunc i64 %and626 to i1, !dbg !126
  br i1 %and.l627, label %and.rhs628, label %and.merge629, !dbg !126

and.rhs628:                                       ; preds = %and.merge622
  %eq630 = icmp eq i64 %call471, 99, !dbg !126
  %eq.i64631 = zext i1 %eq630 to i64, !dbg !126
  %and.r632 = trunc i64 %eq.i64631 to i1, !dbg !126
  br label %and.merge629, !dbg !126

and.merge629:                                     ; preds = %and.rhs628, %and.merge622
  %and633 = phi i64 [ 0, %and.merge622 ], [ %eq.i64631, %and.rhs628 ], !dbg !126
  %and.l634 = trunc i64 %and633 to i1, !dbg !126
  br i1 %and.l634, label %and.rhs635, label %and.merge636, !dbg !126

and.rhs635:                                       ; preds = %and.merge629
  %eq637 = icmp eq i64 %call474, 104, !dbg !126
  %eq.i64638 = zext i1 %eq637 to i64, !dbg !126
  %and.r639 = trunc i64 %eq.i64638 to i1, !dbg !126
  br label %and.merge636, !dbg !126

and.merge636:                                     ; preds = %and.rhs635, %and.merge629
  %and640 = phi i64 [ 0, %and.merge629 ], [ %eq.i64638, %and.rhs635 ], !dbg !126
  %cond641 = trunc i64 %and640 to i1, !dbg !126
  br i1 %cond641, label %then642, label %else643, !dbg !126

then642:                                          ; preds = %and.merge636
  ret i64 22, !dbg !127

else643:                                          ; preds = %and.merge636
  br label %merge644, !dbg !127

merge644:                                         ; preds = %else643
  %eq645 = icmp eq i64 %call462, 116, !dbg !127
  %eq.i64646 = zext i1 %eq645 to i64, !dbg !127
  %and.l647 = trunc i64 %eq.i64646 to i1, !dbg !127
  br i1 %and.l647, label %and.rhs648, label %and.merge649, !dbg !127

and.rhs648:                                       ; preds = %merge644
  %eq650 = icmp eq i64 %call465, 114, !dbg !127
  %eq.i64651 = zext i1 %eq650 to i64, !dbg !127
  %and.r652 = trunc i64 %eq.i64651 to i1, !dbg !127
  br label %and.merge649, !dbg !127

and.merge649:                                     ; preds = %and.rhs648, %merge644
  %and653 = phi i64 [ 0, %merge644 ], [ %eq.i64651, %and.rhs648 ], !dbg !127
  %and.l654 = trunc i64 %and653 to i1, !dbg !127
  br i1 %and.l654, label %and.rhs655, label %and.merge656, !dbg !127

and.rhs655:                                       ; preds = %and.merge649
  %eq657 = icmp eq i64 %call468, 97, !dbg !127
  %eq.i64658 = zext i1 %eq657 to i64, !dbg !127
  %and.r659 = trunc i64 %eq.i64658 to i1, !dbg !127
  br label %and.merge656, !dbg !127

and.merge656:                                     ; preds = %and.rhs655, %and.merge649
  %and660 = phi i64 [ 0, %and.merge649 ], [ %eq.i64658, %and.rhs655 ], !dbg !127
  %and.l661 = trunc i64 %and660 to i1, !dbg !127
  br i1 %and.l661, label %and.rhs662, label %and.merge663, !dbg !127

and.rhs662:                                       ; preds = %and.merge656
  %eq664 = icmp eq i64 %call471, 105, !dbg !127
  %eq.i64665 = zext i1 %eq664 to i64, !dbg !127
  %and.r666 = trunc i64 %eq.i64665 to i1, !dbg !127
  br label %and.merge663, !dbg !127

and.merge663:                                     ; preds = %and.rhs662, %and.merge656
  %and667 = phi i64 [ 0, %and.merge656 ], [ %eq.i64665, %and.rhs662 ], !dbg !127
  %and.l668 = trunc i64 %and667 to i1, !dbg !127
  br i1 %and.l668, label %and.rhs669, label %and.merge670, !dbg !127

and.rhs669:                                       ; preds = %and.merge663
  %eq671 = icmp eq i64 %call474, 116, !dbg !127
  %eq.i64672 = zext i1 %eq671 to i64, !dbg !127
  %and.r673 = trunc i64 %eq.i64672 to i1, !dbg !127
  br label %and.merge670, !dbg !127

and.merge670:                                     ; preds = %and.rhs669, %and.merge663
  %and674 = phi i64 [ 0, %and.merge663 ], [ %eq.i64672, %and.rhs669 ], !dbg !127
  %cond675 = trunc i64 %and674 to i1, !dbg !127
  br i1 %cond675, label %then676, label %else677, !dbg !127

then676:                                          ; preds = %and.merge670
  ret i64 43, !dbg !128

else677:                                          ; preds = %and.merge670
  br label %merge678, !dbg !128

merge678:                                         ; preds = %else677
  %eq679 = icmp eq i64 %call462, 119, !dbg !128
  %eq.i64680 = zext i1 %eq679 to i64, !dbg !128
  %and.l681 = trunc i64 %eq.i64680 to i1, !dbg !128
  br i1 %and.l681, label %and.rhs682, label %and.merge683, !dbg !128

and.rhs682:                                       ; preds = %merge678
  %eq684 = icmp eq i64 %call465, 104, !dbg !128
  %eq.i64685 = zext i1 %eq684 to i64, !dbg !128
  %and.r686 = trunc i64 %eq.i64685 to i1, !dbg !128
  br label %and.merge683, !dbg !128

and.merge683:                                     ; preds = %and.rhs682, %merge678
  %and687 = phi i64 [ 0, %merge678 ], [ %eq.i64685, %and.rhs682 ], !dbg !128
  %and.l688 = trunc i64 %and687 to i1, !dbg !128
  br i1 %and.l688, label %and.rhs689, label %and.merge690, !dbg !128

and.rhs689:                                       ; preds = %and.merge683
  %eq691 = icmp eq i64 %call468, 101, !dbg !128
  %eq.i64692 = zext i1 %eq691 to i64, !dbg !128
  %and.r693 = trunc i64 %eq.i64692 to i1, !dbg !128
  br label %and.merge690, !dbg !128

and.merge690:                                     ; preds = %and.rhs689, %and.merge683
  %and694 = phi i64 [ 0, %and.merge683 ], [ %eq.i64692, %and.rhs689 ], !dbg !128
  %and.l695 = trunc i64 %and694 to i1, !dbg !128
  br i1 %and.l695, label %and.rhs696, label %and.merge697, !dbg !128

and.rhs696:                                       ; preds = %and.merge690
  %eq698 = icmp eq i64 %call471, 114, !dbg !128
  %eq.i64699 = zext i1 %eq698 to i64, !dbg !128
  %and.r700 = trunc i64 %eq.i64699 to i1, !dbg !128
  br label %and.merge697, !dbg !128

and.merge697:                                     ; preds = %and.rhs696, %and.merge690
  %and701 = phi i64 [ 0, %and.merge690 ], [ %eq.i64699, %and.rhs696 ], !dbg !128
  %and.l702 = trunc i64 %and701 to i1, !dbg !128
  br i1 %and.l702, label %and.rhs703, label %and.merge704, !dbg !128

and.rhs703:                                       ; preds = %and.merge697
  %eq705 = icmp eq i64 %call474, 101, !dbg !128
  %eq.i64706 = zext i1 %eq705 to i64, !dbg !128
  %and.r707 = trunc i64 %eq.i64706 to i1, !dbg !128
  br label %and.merge704, !dbg !128

and.merge704:                                     ; preds = %and.rhs703, %and.merge697
  %and708 = phi i64 [ 0, %and.merge697 ], [ %eq.i64706, %and.rhs703 ], !dbg !128
  %cond709 = trunc i64 %and708 to i1, !dbg !128
  br i1 %cond709, label %then710, label %else711, !dbg !128

then710:                                          ; preds = %and.merge704
  ret i64 46, !dbg !129

else711:                                          ; preds = %and.merge704
  br label %merge712, !dbg !129

merge712:                                         ; preds = %else711
  %eq713 = icmp eq i64 %call462, 100, !dbg !129
  %eq.i64714 = zext i1 %eq713 to i64, !dbg !129
  %and.l715 = trunc i64 %eq.i64714 to i1, !dbg !129
  br i1 %and.l715, label %and.rhs716, label %and.merge717, !dbg !129

and.rhs716:                                       ; preds = %merge712
  %eq718 = icmp eq i64 %call465, 101, !dbg !129
  %eq.i64719 = zext i1 %eq718 to i64, !dbg !129
  %and.r720 = trunc i64 %eq.i64719 to i1, !dbg !129
  br label %and.merge717, !dbg !129

and.merge717:                                     ; preds = %and.rhs716, %merge712
  %and721 = phi i64 [ 0, %merge712 ], [ %eq.i64719, %and.rhs716 ], !dbg !129
  %and.l722 = trunc i64 %and721 to i1, !dbg !129
  br i1 %and.l722, label %and.rhs723, label %and.merge724, !dbg !129

and.rhs723:                                       ; preds = %and.merge717
  %eq725 = icmp eq i64 %call468, 102, !dbg !129
  %eq.i64726 = zext i1 %eq725 to i64, !dbg !129
  %and.r727 = trunc i64 %eq.i64726 to i1, !dbg !129
  br label %and.merge724, !dbg !129

and.merge724:                                     ; preds = %and.rhs723, %and.merge717
  %and728 = phi i64 [ 0, %and.merge717 ], [ %eq.i64726, %and.rhs723 ], !dbg !129
  %and.l729 = trunc i64 %and728 to i1, !dbg !129
  br i1 %and.l729, label %and.rhs730, label %and.merge731, !dbg !129

and.rhs730:                                       ; preds = %and.merge724
  %eq732 = icmp eq i64 %call471, 101, !dbg !129
  %eq.i64733 = zext i1 %eq732 to i64, !dbg !129
  %and.r734 = trunc i64 %eq.i64733 to i1, !dbg !129
  br label %and.merge731, !dbg !129

and.merge731:                                     ; preds = %and.rhs730, %and.merge724
  %and735 = phi i64 [ 0, %and.merge724 ], [ %eq.i64733, %and.rhs730 ], !dbg !129
  %and.l736 = trunc i64 %and735 to i1, !dbg !129
  br i1 %and.l736, label %and.rhs737, label %and.merge738, !dbg !129

and.rhs737:                                       ; preds = %and.merge731
  %eq739 = icmp eq i64 %call474, 114, !dbg !129
  %eq.i64740 = zext i1 %eq739 to i64, !dbg !129
  %and.r741 = trunc i64 %eq.i64740 to i1, !dbg !129
  br label %and.merge738, !dbg !129

and.merge738:                                     ; preds = %and.rhs737, %and.merge731
  %and742 = phi i64 [ 0, %and.merge731 ], [ %eq.i64740, %and.rhs737 ], !dbg !129
  %cond743 = trunc i64 %and742 to i1, !dbg !129
  br i1 %cond743, label %then744, label %else745, !dbg !129

then744:                                          ; preds = %and.merge738
  ret i64 28, !dbg !130

else745:                                          ; preds = %and.merge738
  br label %merge746, !dbg !130

merge746:                                         ; preds = %else745
  %eq747 = icmp eq i64 %call462, 97, !dbg !130
  %eq.i64748 = zext i1 %eq747 to i64, !dbg !130
  %and.l749 = trunc i64 %eq.i64748 to i1, !dbg !130
  br i1 %and.l749, label %and.rhs750, label %and.merge751, !dbg !130

and.rhs750:                                       ; preds = %merge746
  %eq752 = icmp eq i64 %call465, 119, !dbg !130
  %eq.i64753 = zext i1 %eq752 to i64, !dbg !130
  %and.r754 = trunc i64 %eq.i64753 to i1, !dbg !130
  br label %and.merge751, !dbg !130

and.merge751:                                     ; preds = %and.rhs750, %merge746
  %and755 = phi i64 [ 0, %merge746 ], [ %eq.i64753, %and.rhs750 ], !dbg !130
  %and.l756 = trunc i64 %and755 to i1, !dbg !130
  br i1 %and.l756, label %and.rhs757, label %and.merge758, !dbg !130

and.rhs757:                                       ; preds = %and.merge751
  %eq759 = icmp eq i64 %call468, 97, !dbg !130
  %eq.i64760 = zext i1 %eq759 to i64, !dbg !130
  %and.r761 = trunc i64 %eq.i64760 to i1, !dbg !130
  br label %and.merge758, !dbg !130

and.merge758:                                     ; preds = %and.rhs757, %and.merge751
  %and762 = phi i64 [ 0, %and.merge751 ], [ %eq.i64760, %and.rhs757 ], !dbg !130
  %and.l763 = trunc i64 %and762 to i1, !dbg !130
  br i1 %and.l763, label %and.rhs764, label %and.merge765, !dbg !130

and.rhs764:                                       ; preds = %and.merge758
  %eq766 = icmp eq i64 %call471, 105, !dbg !130
  %eq.i64767 = zext i1 %eq766 to i64, !dbg !130
  %and.r768 = trunc i64 %eq.i64767 to i1, !dbg !130
  br label %and.merge765, !dbg !130

and.merge765:                                     ; preds = %and.rhs764, %and.merge758
  %and769 = phi i64 [ 0, %and.merge758 ], [ %eq.i64767, %and.rhs764 ], !dbg !130
  %and.l770 = trunc i64 %and769 to i1, !dbg !130
  br i1 %and.l770, label %and.rhs771, label %and.merge772, !dbg !130

and.rhs771:                                       ; preds = %and.merge765
  %eq773 = icmp eq i64 %call474, 116, !dbg !130
  %eq.i64774 = zext i1 %eq773 to i64, !dbg !130
  %and.r775 = trunc i64 %eq.i64774 to i1, !dbg !130
  br label %and.merge772, !dbg !130

and.merge772:                                     ; preds = %and.rhs771, %and.merge765
  %and776 = phi i64 [ 0, %and.merge765 ], [ %eq.i64774, %and.rhs771 ], !dbg !130
  %cond777 = trunc i64 %and776 to i1, !dbg !130
  br i1 %cond777, label %then778, label %else779, !dbg !130

then778:                                          ; preds = %and.merge772
  ret i64 52, !dbg !122

else779:                                          ; preds = %and.merge772
  br label %merge780, !dbg !122

merge780:                                         ; preds = %else779
  br label %merge460, !dbg !122

then785:                                          ; preds = %merge460
  %name788 = load i64, ptr %name, align 8, !dbg !131, !tbaa !6
  %call789 = call i64 @byte_at(i64 %name788, i64 0), !dbg !131
  %c0790 = alloca i64, align 8, !dbg !131
  store i64 %call789, ptr %c0790, align 8, !dbg !131
    #dbg_declare(ptr %c0790, !42, !DIExpression(), !132)
  %name791 = load i64, ptr %name, align 8, !dbg !133, !tbaa !6
  %call792 = call i64 @byte_at(i64 %name791, i64 1), !dbg !133
  %c1793 = alloca i64, align 8, !dbg !133
  store i64 %call792, ptr %c1793, align 8, !dbg !133
    #dbg_declare(ptr %c1793, !43, !DIExpression(), !134)
  %name794 = load i64, ptr %name, align 8, !dbg !135, !tbaa !6
  %call795 = call i64 @byte_at(i64 %name794, i64 2), !dbg !135
  %c2796 = alloca i64, align 8, !dbg !135
  store i64 %call795, ptr %c2796, align 8, !dbg !135
    #dbg_declare(ptr %c2796, !44, !DIExpression(), !136)
  %name797 = load i64, ptr %name, align 8, !dbg !137, !tbaa !6
  %call798 = call i64 @byte_at(i64 %name797, i64 3), !dbg !137
  %c3799 = alloca i64, align 8, !dbg !137
  store i64 %call798, ptr %c3799, align 8, !dbg !137
    #dbg_declare(ptr %c3799, !45, !DIExpression(), !138)
  %name800 = load i64, ptr %name, align 8, !dbg !139, !tbaa !6
  %call801 = call i64 @byte_at(i64 %name800, i64 4), !dbg !139
  %c4802 = alloca i64, align 8, !dbg !139
  store i64 %call801, ptr %c4802, align 8, !dbg !139
    #dbg_declare(ptr %c4802, !46, !DIExpression(), !140)
  %name803 = load i64, ptr %name, align 8, !dbg !141, !tbaa !6
  %call804 = call i64 @byte_at(i64 %name803, i64 5), !dbg !141
  %c5 = alloca i64, align 8, !dbg !141
  store i64 %call804, ptr %c5, align 8, !dbg !141
    #dbg_declare(ptr %c5, !47, !DIExpression(), !142)
  %eq805 = icmp eq i64 %call789, 114, !dbg !141
  %eq.i64806 = zext i1 %eq805 to i64, !dbg !141
  %and.l807 = trunc i64 %eq.i64806 to i1, !dbg !141
  br i1 %and.l807, label %and.rhs808, label %and.merge809, !dbg !141

else786:                                          ; preds = %merge460
  br label %merge787, !dbg !143

merge787:                                         ; preds = %else786, %merge968
  %ifval969 = phi i64 [ 0, %merge968 ], [ 0, %else786 ], !dbg !143
  %eq970 = icmp eq i64 %call, 7, !dbg !143
  %eq.i64971 = zext i1 %eq970 to i64, !dbg !143
  %cond972 = trunc i64 %eq.i64971 to i1, !dbg !143
  br i1 %cond972, label %then973, label %else974, !dbg !143

and.rhs808:                                       ; preds = %then785
  %eq810 = icmp eq i64 %call792, 101, !dbg !141
  %eq.i64811 = zext i1 %eq810 to i64, !dbg !141
  %and.r812 = trunc i64 %eq.i64811 to i1, !dbg !141
  br label %and.merge809, !dbg !141

and.merge809:                                     ; preds = %and.rhs808, %then785
  %and813 = phi i64 [ 0, %then785 ], [ %eq.i64811, %and.rhs808 ], !dbg !141
  %and.l814 = trunc i64 %and813 to i1, !dbg !141
  br i1 %and.l814, label %and.rhs815, label %and.merge816, !dbg !141

and.rhs815:                                       ; preds = %and.merge809
  %eq817 = icmp eq i64 %call795, 116, !dbg !141
  %eq.i64818 = zext i1 %eq817 to i64, !dbg !141
  %and.r819 = trunc i64 %eq.i64818 to i1, !dbg !141
  br label %and.merge816, !dbg !141

and.merge816:                                     ; preds = %and.rhs815, %and.merge809
  %and820 = phi i64 [ 0, %and.merge809 ], [ %eq.i64818, %and.rhs815 ], !dbg !141
  %and.l821 = trunc i64 %and820 to i1, !dbg !141
  br i1 %and.l821, label %and.rhs822, label %and.merge823, !dbg !141

and.rhs822:                                       ; preds = %and.merge816
  %eq824 = icmp eq i64 %call798, 117, !dbg !141
  %eq.i64825 = zext i1 %eq824 to i64, !dbg !141
  %and.r826 = trunc i64 %eq.i64825 to i1, !dbg !141
  br label %and.merge823, !dbg !141

and.merge823:                                     ; preds = %and.rhs822, %and.merge816
  %and827 = phi i64 [ 0, %and.merge816 ], [ %eq.i64825, %and.rhs822 ], !dbg !141
  %and.l828 = trunc i64 %and827 to i1, !dbg !141
  br i1 %and.l828, label %and.rhs829, label %and.merge830, !dbg !141

and.rhs829:                                       ; preds = %and.merge823
  %eq831 = icmp eq i64 %call801, 114, !dbg !141
  %eq.i64832 = zext i1 %eq831 to i64, !dbg !141
  %and.r833 = trunc i64 %eq.i64832 to i1, !dbg !141
  br label %and.merge830, !dbg !141

and.merge830:                                     ; preds = %and.rhs829, %and.merge823
  %and834 = phi i64 [ 0, %and.merge823 ], [ %eq.i64832, %and.rhs829 ], !dbg !141
  %and.l835 = trunc i64 %and834 to i1, !dbg !141
  br i1 %and.l835, label %and.rhs836, label %and.merge837, !dbg !141

and.rhs836:                                       ; preds = %and.merge830
  %eq838 = icmp eq i64 %call804, 110, !dbg !141
  %eq.i64839 = zext i1 %eq838 to i64, !dbg !141
  %and.r840 = trunc i64 %eq.i64839 to i1, !dbg !141
  br label %and.merge837, !dbg !141

and.merge837:                                     ; preds = %and.rhs836, %and.merge830
  %and841 = phi i64 [ 0, %and.merge830 ], [ %eq.i64839, %and.rhs836 ], !dbg !141
  %cond842 = trunc i64 %and841 to i1, !dbg !141
  br i1 %cond842, label %then843, label %else844, !dbg !141

then843:                                          ; preds = %and.merge837
  ret i64 19, !dbg !144

else844:                                          ; preds = %and.merge837
  br label %merge845, !dbg !144

merge845:                                         ; preds = %else844
  %eq846 = icmp eq i64 %call789, 115, !dbg !144
  %eq.i64847 = zext i1 %eq846 to i64, !dbg !144
  %and.l848 = trunc i64 %eq.i64847 to i1, !dbg !144
  br i1 %and.l848, label %and.rhs849, label %and.merge850, !dbg !144

and.rhs849:                                       ; preds = %merge845
  %eq851 = icmp eq i64 %call792, 116, !dbg !144
  %eq.i64852 = zext i1 %eq851 to i64, !dbg !144
  %and.r853 = trunc i64 %eq.i64852 to i1, !dbg !144
  br label %and.merge850, !dbg !144

and.merge850:                                     ; preds = %and.rhs849, %merge845
  %and854 = phi i64 [ 0, %merge845 ], [ %eq.i64852, %and.rhs849 ], !dbg !144
  %and.l855 = trunc i64 %and854 to i1, !dbg !144
  br i1 %and.l855, label %and.rhs856, label %and.merge857, !dbg !144

and.rhs856:                                       ; preds = %and.merge850
  %eq858 = icmp eq i64 %call795, 114, !dbg !144
  %eq.i64859 = zext i1 %eq858 to i64, !dbg !144
  %and.r860 = trunc i64 %eq.i64859 to i1, !dbg !144
  br label %and.merge857, !dbg !144

and.merge857:                                     ; preds = %and.rhs856, %and.merge850
  %and861 = phi i64 [ 0, %and.merge850 ], [ %eq.i64859, %and.rhs856 ], !dbg !144
  %and.l862 = trunc i64 %and861 to i1, !dbg !144
  br i1 %and.l862, label %and.rhs863, label %and.merge864, !dbg !144

and.rhs863:                                       ; preds = %and.merge857
  %eq865 = icmp eq i64 %call798, 117, !dbg !144
  %eq.i64866 = zext i1 %eq865 to i64, !dbg !144
  %and.r867 = trunc i64 %eq.i64866 to i1, !dbg !144
  br label %and.merge864, !dbg !144

and.merge864:                                     ; preds = %and.rhs863, %and.merge857
  %and868 = phi i64 [ 0, %and.merge857 ], [ %eq.i64866, %and.rhs863 ], !dbg !144
  %and.l869 = trunc i64 %and868 to i1, !dbg !144
  br i1 %and.l869, label %and.rhs870, label %and.merge871, !dbg !144

and.rhs870:                                       ; preds = %and.merge864
  %eq872 = icmp eq i64 %call801, 99, !dbg !144
  %eq.i64873 = zext i1 %eq872 to i64, !dbg !144
  %and.r874 = trunc i64 %eq.i64873 to i1, !dbg !144
  br label %and.merge871, !dbg !144

and.merge871:                                     ; preds = %and.rhs870, %and.merge864
  %and875 = phi i64 [ 0, %and.merge864 ], [ %eq.i64873, %and.rhs870 ], !dbg !144
  %and.l876 = trunc i64 %and875 to i1, !dbg !144
  br i1 %and.l876, label %and.rhs877, label %and.merge878, !dbg !144

and.rhs877:                                       ; preds = %and.merge871
  %eq879 = icmp eq i64 %call804, 116, !dbg !144
  %eq.i64880 = zext i1 %eq879 to i64, !dbg !144
  %and.r881 = trunc i64 %eq.i64880 to i1, !dbg !144
  br label %and.merge878, !dbg !144

and.merge878:                                     ; preds = %and.rhs877, %and.merge871
  %and882 = phi i64 [ 0, %and.merge871 ], [ %eq.i64880, %and.rhs877 ], !dbg !144
  %cond883 = trunc i64 %and882 to i1, !dbg !144
  br i1 %cond883, label %then884, label %else885, !dbg !144

then884:                                          ; preds = %and.merge878
  ret i64 13, !dbg !145

else885:                                          ; preds = %and.merge878
  br label %merge886, !dbg !145

merge886:                                         ; preds = %else885
  %eq887 = icmp eq i64 %call789, 112, !dbg !145
  %eq.i64888 = zext i1 %eq887 to i64, !dbg !145
  %and.l889 = trunc i64 %eq.i64888 to i1, !dbg !145
  br i1 %and.l889, label %and.rhs890, label %and.merge891, !dbg !145

and.rhs890:                                       ; preds = %merge886
  %eq892 = icmp eq i64 %call792, 101, !dbg !145
  %eq.i64893 = zext i1 %eq892 to i64, !dbg !145
  %and.r894 = trunc i64 %eq.i64893 to i1, !dbg !145
  br label %and.merge891, !dbg !145

and.merge891:                                     ; preds = %and.rhs890, %merge886
  %and895 = phi i64 [ 0, %merge886 ], [ %eq.i64893, %and.rhs890 ], !dbg !145
  %and.l896 = trunc i64 %and895 to i1, !dbg !145
  br i1 %and.l896, label %and.rhs897, label %and.merge898, !dbg !145

and.rhs897:                                       ; preds = %and.merge891
  %eq899 = icmp eq i64 %call795, 114, !dbg !145
  %eq.i64900 = zext i1 %eq899 to i64, !dbg !145
  %and.r901 = trunc i64 %eq.i64900 to i1, !dbg !145
  br label %and.merge898, !dbg !145

and.merge898:                                     ; preds = %and.rhs897, %and.merge891
  %and902 = phi i64 [ 0, %and.merge891 ], [ %eq.i64900, %and.rhs897 ], !dbg !145
  %and.l903 = trunc i64 %and902 to i1, !dbg !145
  br i1 %and.l903, label %and.rhs904, label %and.merge905, !dbg !145

and.rhs904:                                       ; preds = %and.merge898
  %eq906 = icmp eq i64 %call798, 105, !dbg !145
  %eq.i64907 = zext i1 %eq906 to i64, !dbg !145
  %and.r908 = trunc i64 %eq.i64907 to i1, !dbg !145
  br label %and.merge905, !dbg !145

and.merge905:                                     ; preds = %and.rhs904, %and.merge898
  %and909 = phi i64 [ 0, %and.merge898 ], [ %eq.i64907, %and.rhs904 ], !dbg !145
  %and.l910 = trunc i64 %and909 to i1, !dbg !145
  br i1 %and.l910, label %and.rhs911, label %and.merge912, !dbg !145

and.rhs911:                                       ; preds = %and.merge905
  %eq913 = icmp eq i64 %call801, 112, !dbg !145
  %eq.i64914 = zext i1 %eq913 to i64, !dbg !145
  %and.r915 = trunc i64 %eq.i64914 to i1, !dbg !145
  br label %and.merge912, !dbg !145

and.merge912:                                     ; preds = %and.rhs911, %and.merge905
  %and916 = phi i64 [ 0, %and.merge905 ], [ %eq.i64914, %and.rhs911 ], !dbg !145
  %and.l917 = trunc i64 %and916 to i1, !dbg !145
  br i1 %and.l917, label %and.rhs918, label %and.merge919, !dbg !145

and.rhs918:                                       ; preds = %and.merge912
  %eq920 = icmp eq i64 %call804, 104, !dbg !145
  %eq.i64921 = zext i1 %eq920 to i64, !dbg !145
  %and.r922 = trunc i64 %eq.i64921 to i1, !dbg !145
  br label %and.merge919, !dbg !145

and.merge919:                                     ; preds = %and.rhs918, %and.merge912
  %and923 = phi i64 [ 0, %and.merge912 ], [ %eq.i64921, %and.rhs918 ], !dbg !145
  %cond924 = trunc i64 %and923 to i1, !dbg !145
  br i1 %cond924, label %then925, label %else926, !dbg !145

then925:                                          ; preds = %and.merge919
  ret i64 17, !dbg !146

else926:                                          ; preds = %and.merge919
  br label %merge927, !dbg !146

merge927:                                         ; preds = %else926
  %eq928 = icmp eq i64 %call789, 117, !dbg !146
  %eq.i64929 = zext i1 %eq928 to i64, !dbg !146
  %and.l930 = trunc i64 %eq.i64929 to i1, !dbg !146
  br i1 %and.l930, label %and.rhs931, label %and.merge932, !dbg !146

and.rhs931:                                       ; preds = %merge927
  %eq933 = icmp eq i64 %call792, 110, !dbg !146
  %eq.i64934 = zext i1 %eq933 to i64, !dbg !146
  %and.r935 = trunc i64 %eq.i64934 to i1, !dbg !146
  br label %and.merge932, !dbg !146

and.merge932:                                     ; preds = %and.rhs931, %merge927
  %and936 = phi i64 [ 0, %merge927 ], [ %eq.i64934, %and.rhs931 ], !dbg !146
  %and.l937 = trunc i64 %and936 to i1, !dbg !146
  br i1 %and.l937, label %and.rhs938, label %and.merge939, !dbg !146

and.rhs938:                                       ; preds = %and.merge932
  %eq940 = icmp eq i64 %call795, 115, !dbg !146
  %eq.i64941 = zext i1 %eq940 to i64, !dbg !146
  %and.r942 = trunc i64 %eq.i64941 to i1, !dbg !146
  br label %and.merge939, !dbg !146

and.merge939:                                     ; preds = %and.rhs938, %and.merge932
  %and943 = phi i64 [ 0, %and.merge932 ], [ %eq.i64941, %and.rhs938 ], !dbg !146
  %and.l944 = trunc i64 %and943 to i1, !dbg !146
  br i1 %and.l944, label %and.rhs945, label %and.merge946, !dbg !146

and.rhs945:                                       ; preds = %and.merge939
  %eq947 = icmp eq i64 %call798, 97, !dbg !146
  %eq.i64948 = zext i1 %eq947 to i64, !dbg !146
  %and.r949 = trunc i64 %eq.i64948 to i1, !dbg !146
  br label %and.merge946, !dbg !146

and.merge946:                                     ; preds = %and.rhs945, %and.merge939
  %and950 = phi i64 [ 0, %and.merge939 ], [ %eq.i64948, %and.rhs945 ], !dbg !146
  %and.l951 = trunc i64 %and950 to i1, !dbg !146
  br i1 %and.l951, label %and.rhs952, label %and.merge953, !dbg !146

and.rhs952:                                       ; preds = %and.merge946
  %eq954 = icmp eq i64 %call801, 102, !dbg !146
  %eq.i64955 = zext i1 %eq954 to i64, !dbg !146
  %and.r956 = trunc i64 %eq.i64955 to i1, !dbg !146
  br label %and.merge953, !dbg !146

and.merge953:                                     ; preds = %and.rhs952, %and.merge946
  %and957 = phi i64 [ 0, %and.merge946 ], [ %eq.i64955, %and.rhs952 ], !dbg !146
  %and.l958 = trunc i64 %and957 to i1, !dbg !146
  br i1 %and.l958, label %and.rhs959, label %and.merge960, !dbg !146

and.rhs959:                                       ; preds = %and.merge953
  %eq961 = icmp eq i64 %call804, 101, !dbg !146
  %eq.i64962 = zext i1 %eq961 to i64, !dbg !146
  %and.r963 = trunc i64 %eq.i64962 to i1, !dbg !146
  br label %and.merge960, !dbg !146

and.merge960:                                     ; preds = %and.rhs959, %and.merge953
  %and964 = phi i64 [ 0, %and.merge953 ], [ %eq.i64962, %and.rhs959 ], !dbg !146
  %cond965 = trunc i64 %and964 to i1, !dbg !146
  br i1 %cond965, label %then966, label %else967, !dbg !146

then966:                                          ; preds = %and.merge960
  ret i64 45, !dbg !143

else967:                                          ; preds = %and.merge960
  br label %merge968, !dbg !143

merge968:                                         ; preds = %else967
  br label %merge787, !dbg !143

then973:                                          ; preds = %merge787
  %name976 = load i64, ptr %name, align 8, !dbg !147, !tbaa !6
  %call977 = call i64 @byte_at(i64 %name976, i64 0), !dbg !147
  %c0978 = alloca i64, align 8, !dbg !147
  store i64 %call977, ptr %c0978, align 8, !dbg !147
    #dbg_declare(ptr %c0978, !48, !DIExpression(), !148)
  %name979 = load i64, ptr %name, align 8, !dbg !149, !tbaa !6
  %call980 = call i64 @byte_at(i64 %name979, i64 1), !dbg !149
  %c1981 = alloca i64, align 8, !dbg !149
  store i64 %call980, ptr %c1981, align 8, !dbg !149
    #dbg_declare(ptr %c1981, !49, !DIExpression(), !150)
  %name982 = load i64, ptr %name, align 8, !dbg !151, !tbaa !6
  %call983 = call i64 @byte_at(i64 %name982, i64 2), !dbg !151
  %c2984 = alloca i64, align 8, !dbg !151
  store i64 %call983, ptr %c2984, align 8, !dbg !151
    #dbg_declare(ptr %c2984, !50, !DIExpression(), !152)
  %name985 = load i64, ptr %name, align 8, !dbg !153, !tbaa !6
  %call986 = call i64 @byte_at(i64 %name985, i64 3), !dbg !153
  %c3987 = alloca i64, align 8, !dbg !153
  store i64 %call986, ptr %c3987, align 8, !dbg !153
    #dbg_declare(ptr %c3987, !51, !DIExpression(), !154)
  %name988 = load i64, ptr %name, align 8, !dbg !155, !tbaa !6
  %call989 = call i64 @byte_at(i64 %name988, i64 4), !dbg !155
  %c4990 = alloca i64, align 8, !dbg !155
  store i64 %call989, ptr %c4990, align 8, !dbg !155
    #dbg_declare(ptr %c4990, !52, !DIExpression(), !156)
  %name991 = load i64, ptr %name, align 8, !dbg !157, !tbaa !6
  %call992 = call i64 @byte_at(i64 %name991, i64 5), !dbg !157
  %c5993 = alloca i64, align 8, !dbg !157
  store i64 %call992, ptr %c5993, align 8, !dbg !157
    #dbg_declare(ptr %c5993, !53, !DIExpression(), !158)
  %name994 = load i64, ptr %name, align 8, !dbg !159, !tbaa !6
  %call995 = call i64 @byte_at(i64 %name994, i64 6), !dbg !159
  %c6 = alloca i64, align 8, !dbg !159
  store i64 %call995, ptr %c6, align 8, !dbg !159
    #dbg_declare(ptr %c6, !54, !DIExpression(), !160)
  %eq996 = icmp eq i64 %call977, 102, !dbg !159
  %eq.i64997 = zext i1 %eq996 to i64, !dbg !159
  %and.l998 = trunc i64 %eq.i64997 to i1, !dbg !159
  br i1 %and.l998, label %and.rhs999, label %and.merge1000, !dbg !159

else974:                                          ; preds = %merge787
  br label %merge975, !dbg !161

merge975:                                         ; preds = %else974, %merge1043
  %ifval1044 = phi i64 [ 0, %merge1043 ], [ 0, %else974 ], !dbg !161
  %eq1045 = icmp eq i64 %call, 8, !dbg !161
  %eq.i641046 = zext i1 %eq1045 to i64, !dbg !161
  %cond1047 = trunc i64 %eq.i641046 to i1, !dbg !161
  br i1 %cond1047, label %then1048, label %else1049, !dbg !161

and.rhs999:                                       ; preds = %then973
  %eq1001 = icmp eq i64 %call980, 111, !dbg !159
  %eq.i641002 = zext i1 %eq1001 to i64, !dbg !159
  %and.r1003 = trunc i64 %eq.i641002 to i1, !dbg !159
  br label %and.merge1000, !dbg !159

and.merge1000:                                    ; preds = %and.rhs999, %then973
  %and1004 = phi i64 [ 0, %then973 ], [ %eq.i641002, %and.rhs999 ], !dbg !159
  %and.l1005 = trunc i64 %and1004 to i1, !dbg !159
  br i1 %and.l1005, label %and.rhs1006, label %and.merge1007, !dbg !159

and.rhs1006:                                      ; preds = %and.merge1000
  %eq1008 = icmp eq i64 %call983, 114, !dbg !159
  %eq.i641009 = zext i1 %eq1008 to i64, !dbg !159
  %and.r1010 = trunc i64 %eq.i641009 to i1, !dbg !159
  br label %and.merge1007, !dbg !159

and.merge1007:                                    ; preds = %and.rhs1006, %and.merge1000
  %and1011 = phi i64 [ 0, %and.merge1000 ], [ %eq.i641009, %and.rhs1006 ], !dbg !159
  %and.l1012 = trunc i64 %and1011 to i1, !dbg !159
  br i1 %and.l1012, label %and.rhs1013, label %and.merge1014, !dbg !159

and.rhs1013:                                      ; preds = %and.merge1007
  %eq1015 = icmp eq i64 %call986, 101, !dbg !159
  %eq.i641016 = zext i1 %eq1015 to i64, !dbg !159
  %and.r1017 = trunc i64 %eq.i641016 to i1, !dbg !159
  br label %and.merge1014, !dbg !159

and.merge1014:                                    ; preds = %and.rhs1013, %and.merge1007
  %and1018 = phi i64 [ 0, %and.merge1007 ], [ %eq.i641016, %and.rhs1013 ], !dbg !159
  %and.l1019 = trunc i64 %and1018 to i1, !dbg !159
  br i1 %and.l1019, label %and.rhs1020, label %and.merge1021, !dbg !159

and.rhs1020:                                      ; preds = %and.merge1014
  %eq1022 = icmp eq i64 %call989, 105, !dbg !159
  %eq.i641023 = zext i1 %eq1022 to i64, !dbg !159
  %and.r1024 = trunc i64 %eq.i641023 to i1, !dbg !159
  br label %and.merge1021, !dbg !159

and.merge1021:                                    ; preds = %and.rhs1020, %and.merge1014
  %and1025 = phi i64 [ 0, %and.merge1014 ], [ %eq.i641023, %and.rhs1020 ], !dbg !159
  %and.l1026 = trunc i64 %and1025 to i1, !dbg !159
  br i1 %and.l1026, label %and.rhs1027, label %and.merge1028, !dbg !159

and.rhs1027:                                      ; preds = %and.merge1021
  %eq1029 = icmp eq i64 %call992, 103, !dbg !159
  %eq.i641030 = zext i1 %eq1029 to i64, !dbg !159
  %and.r1031 = trunc i64 %eq.i641030 to i1, !dbg !159
  br label %and.merge1028, !dbg !159

and.merge1028:                                    ; preds = %and.rhs1027, %and.merge1021
  %and1032 = phi i64 [ 0, %and.merge1021 ], [ %eq.i641030, %and.rhs1027 ], !dbg !159
  %and.l1033 = trunc i64 %and1032 to i1, !dbg !159
  br i1 %and.l1033, label %and.rhs1034, label %and.merge1035, !dbg !159

and.rhs1034:                                      ; preds = %and.merge1028
  %eq1036 = icmp eq i64 %call995, 110, !dbg !159
  %eq.i641037 = zext i1 %eq1036 to i64, !dbg !159
  %and.r1038 = trunc i64 %eq.i641037 to i1, !dbg !159
  br label %and.merge1035, !dbg !159

and.merge1035:                                    ; preds = %and.rhs1034, %and.merge1028
  %and1039 = phi i64 [ 0, %and.merge1028 ], [ %eq.i641037, %and.rhs1034 ], !dbg !159
  %cond1040 = trunc i64 %and1039 to i1, !dbg !159
  br i1 %cond1040, label %then1041, label %else1042, !dbg !159

then1041:                                         ; preds = %and.merge1035
  ret i64 39, !dbg !161

else1042:                                         ; preds = %and.merge1035
  br label %merge1043, !dbg !161

merge1043:                                        ; preds = %else1042
  br label %merge975, !dbg !161

then1048:                                         ; preds = %merge975
  %name1051 = load i64, ptr %name, align 8, !dbg !162, !tbaa !6
  %call1052 = call i64 @byte_at(i64 %name1051, i64 0), !dbg !162
  %c01053 = alloca i64, align 8, !dbg !162
  store i64 %call1052, ptr %c01053, align 8, !dbg !162
    #dbg_declare(ptr %c01053, !55, !DIExpression(), !163)
  %name1054 = load i64, ptr %name, align 8, !dbg !164, !tbaa !6
  %call1055 = call i64 @byte_at(i64 %name1054, i64 1), !dbg !164
  %c11056 = alloca i64, align 8, !dbg !164
  store i64 %call1055, ptr %c11056, align 8, !dbg !164
    #dbg_declare(ptr %c11056, !56, !DIExpression(), !165)
  %name1057 = load i64, ptr %name, align 8, !dbg !166, !tbaa !6
  %call1058 = call i64 @byte_at(i64 %name1057, i64 2), !dbg !166
  %c21059 = alloca i64, align 8, !dbg !166
  store i64 %call1058, ptr %c21059, align 8, !dbg !166
    #dbg_declare(ptr %c21059, !57, !DIExpression(), !167)
  %name1060 = load i64, ptr %name, align 8, !dbg !168, !tbaa !6
  %call1061 = call i64 @byte_at(i64 %name1060, i64 3), !dbg !168
  %c31062 = alloca i64, align 8, !dbg !168
  store i64 %call1061, ptr %c31062, align 8, !dbg !168
    #dbg_declare(ptr %c31062, !58, !DIExpression(), !169)
  %name1063 = load i64, ptr %name, align 8, !dbg !170, !tbaa !6
  %call1064 = call i64 @byte_at(i64 %name1063, i64 4), !dbg !170
  %c41065 = alloca i64, align 8, !dbg !170
  store i64 %call1064, ptr %c41065, align 8, !dbg !170
    #dbg_declare(ptr %c41065, !59, !DIExpression(), !171)
  %name1066 = load i64, ptr %name, align 8, !dbg !172, !tbaa !6
  %call1067 = call i64 @byte_at(i64 %name1066, i64 5), !dbg !172
  %c51068 = alloca i64, align 8, !dbg !172
  store i64 %call1067, ptr %c51068, align 8, !dbg !172
    #dbg_declare(ptr %c51068, !60, !DIExpression(), !173)
  %name1069 = load i64, ptr %name, align 8, !dbg !174, !tbaa !6
  %call1070 = call i64 @byte_at(i64 %name1069, i64 6), !dbg !174
  %c61071 = alloca i64, align 8, !dbg !174
  store i64 %call1070, ptr %c61071, align 8, !dbg !174
    #dbg_declare(ptr %c61071, !61, !DIExpression(), !175)
  %name1072 = load i64, ptr %name, align 8, !dbg !176, !tbaa !6
  %call1073 = call i64 @byte_at(i64 %name1072, i64 7), !dbg !176
  %c7 = alloca i64, align 8, !dbg !176
  store i64 %call1073, ptr %c7, align 8, !dbg !176
    #dbg_declare(ptr %c7, !62, !DIExpression(), !177)
  %eq1074 = icmp eq i64 %call1052, 99, !dbg !176
  %eq.i641075 = zext i1 %eq1074 to i64, !dbg !176
  %and.l1076 = trunc i64 %eq.i641075 to i1, !dbg !176
  br i1 %and.l1076, label %and.rhs1077, label %and.merge1078, !dbg !176

else1049:                                         ; preds = %merge975
  br label %merge1050, !dbg !178

merge1050:                                        ; preds = %else1049, %merge1293
  %ifval1294 = phi i64 [ 0, %merge1293 ], [ 0, %else1049 ], !dbg !178
  %eq1295 = icmp eq i64 %call, 9, !dbg !178
  %eq.i641296 = zext i1 %eq1295 to i64, !dbg !178
  %cond1297 = trunc i64 %eq.i641296 to i1, !dbg !178
  br i1 %cond1297, label %then1298, label %else1299, !dbg !178

and.rhs1077:                                      ; preds = %then1048
  %eq1079 = icmp eq i64 %call1055, 111, !dbg !176
  %eq.i641080 = zext i1 %eq1079 to i64, !dbg !176
  %and.r1081 = trunc i64 %eq.i641080 to i1, !dbg !176
  br label %and.merge1078, !dbg !176

and.merge1078:                                    ; preds = %and.rhs1077, %then1048
  %and1082 = phi i64 [ 0, %then1048 ], [ %eq.i641080, %and.rhs1077 ], !dbg !176
  %and.l1083 = trunc i64 %and1082 to i1, !dbg !176
  br i1 %and.l1083, label %and.rhs1084, label %and.merge1085, !dbg !176

and.rhs1084:                                      ; preds = %and.merge1078
  %eq1086 = icmp eq i64 %call1058, 110, !dbg !176
  %eq.i641087 = zext i1 %eq1086 to i64, !dbg !176
  %and.r1088 = trunc i64 %eq.i641087 to i1, !dbg !176
  br label %and.merge1085, !dbg !176

and.merge1085:                                    ; preds = %and.rhs1084, %and.merge1078
  %and1089 = phi i64 [ 0, %and.merge1078 ], [ %eq.i641087, %and.rhs1084 ], !dbg !176
  %and.l1090 = trunc i64 %and1089 to i1, !dbg !176
  br i1 %and.l1090, label %and.rhs1091, label %and.merge1092, !dbg !176

and.rhs1091:                                      ; preds = %and.merge1085
  %eq1093 = icmp eq i64 %call1061, 116, !dbg !176
  %eq.i641094 = zext i1 %eq1093 to i64, !dbg !176
  %and.r1095 = trunc i64 %eq.i641094 to i1, !dbg !176
  br label %and.merge1092, !dbg !176

and.merge1092:                                    ; preds = %and.rhs1091, %and.merge1085
  %and1096 = phi i64 [ 0, %and.merge1085 ], [ %eq.i641094, %and.rhs1091 ], !dbg !176
  %and.l1097 = trunc i64 %and1096 to i1, !dbg !176
  br i1 %and.l1097, label %and.rhs1098, label %and.merge1099, !dbg !176

and.rhs1098:                                      ; preds = %and.merge1092
  %eq1100 = icmp eq i64 %call1064, 105, !dbg !176
  %eq.i641101 = zext i1 %eq1100 to i64, !dbg !176
  %and.r1102 = trunc i64 %eq.i641101 to i1, !dbg !176
  br label %and.merge1099, !dbg !176

and.merge1099:                                    ; preds = %and.rhs1098, %and.merge1092
  %and1103 = phi i64 [ 0, %and.merge1092 ], [ %eq.i641101, %and.rhs1098 ], !dbg !176
  %and.l1104 = trunc i64 %and1103 to i1, !dbg !176
  br i1 %and.l1104, label %and.rhs1105, label %and.merge1106, !dbg !176

and.rhs1105:                                      ; preds = %and.merge1099
  %eq1107 = icmp eq i64 %call1067, 110, !dbg !176
  %eq.i641108 = zext i1 %eq1107 to i64, !dbg !176
  %and.r1109 = trunc i64 %eq.i641108 to i1, !dbg !176
  br label %and.merge1106, !dbg !176

and.merge1106:                                    ; preds = %and.rhs1105, %and.merge1099
  %and1110 = phi i64 [ 0, %and.merge1099 ], [ %eq.i641108, %and.rhs1105 ], !dbg !176
  %and.l1111 = trunc i64 %and1110 to i1, !dbg !176
  br i1 %and.l1111, label %and.rhs1112, label %and.merge1113, !dbg !176

and.rhs1112:                                      ; preds = %and.merge1106
  %eq1114 = icmp eq i64 %call1070, 117, !dbg !176
  %eq.i641115 = zext i1 %eq1114 to i64, !dbg !176
  %and.r1116 = trunc i64 %eq.i641115 to i1, !dbg !176
  br label %and.merge1113, !dbg !176

and.merge1113:                                    ; preds = %and.rhs1112, %and.merge1106
  %and1117 = phi i64 [ 0, %and.merge1106 ], [ %eq.i641115, %and.rhs1112 ], !dbg !176
  %and.l1118 = trunc i64 %and1117 to i1, !dbg !176
  br i1 %and.l1118, label %and.rhs1119, label %and.merge1120, !dbg !176

and.rhs1119:                                      ; preds = %and.merge1113
  %eq1121 = icmp eq i64 %call1073, 101, !dbg !176
  %eq.i641122 = zext i1 %eq1121 to i64, !dbg !176
  %and.r1123 = trunc i64 %eq.i641122 to i1, !dbg !176
  br label %and.merge1120, !dbg !176

and.merge1120:                                    ; preds = %and.rhs1119, %and.merge1113
  %and1124 = phi i64 [ 0, %and.merge1113 ], [ %eq.i641122, %and.rhs1119 ], !dbg !176
  %cond1125 = trunc i64 %and1124 to i1, !dbg !176
  br i1 %cond1125, label %then1126, label %else1127, !dbg !176

then1126:                                         ; preds = %and.merge1120
  ret i64 27, !dbg !179

else1127:                                         ; preds = %and.merge1120
  br label %merge1128, !dbg !179

merge1128:                                        ; preds = %else1127
  %eq1129 = icmp eq i64 %call1052, 101, !dbg !179
  %eq.i641130 = zext i1 %eq1129 to i64, !dbg !179
  %and.l1131 = trunc i64 %eq.i641130 to i1, !dbg !179
  br i1 %and.l1131, label %and.rhs1132, label %and.merge1133, !dbg !179

and.rhs1132:                                      ; preds = %merge1128
  %eq1134 = icmp eq i64 %call1055, 114, !dbg !179
  %eq.i641135 = zext i1 %eq1134 to i64, !dbg !179
  %and.r1136 = trunc i64 %eq.i641135 to i1, !dbg !179
  br label %and.merge1133, !dbg !179

and.merge1133:                                    ; preds = %and.rhs1132, %merge1128
  %and1137 = phi i64 [ 0, %merge1128 ], [ %eq.i641135, %and.rhs1132 ], !dbg !179
  %and.l1138 = trunc i64 %and1137 to i1, !dbg !179
  br i1 %and.l1138, label %and.rhs1139, label %and.merge1140, !dbg !179

and.rhs1139:                                      ; preds = %and.merge1133
  %eq1141 = icmp eq i64 %call1058, 114, !dbg !179
  %eq.i641142 = zext i1 %eq1141 to i64, !dbg !179
  %and.r1143 = trunc i64 %eq.i641142 to i1, !dbg !179
  br label %and.merge1140, !dbg !179

and.merge1140:                                    ; preds = %and.rhs1139, %and.merge1133
  %and1144 = phi i64 [ 0, %and.merge1133 ], [ %eq.i641142, %and.rhs1139 ], !dbg !179
  %and.l1145 = trunc i64 %and1144 to i1, !dbg !179
  br i1 %and.l1145, label %and.rhs1146, label %and.merge1147, !dbg !179

and.rhs1146:                                      ; preds = %and.merge1140
  %eq1148 = icmp eq i64 %call1061, 100, !dbg !179
  %eq.i641149 = zext i1 %eq1148 to i64, !dbg !179
  %and.r1150 = trunc i64 %eq.i641149 to i1, !dbg !179
  br label %and.merge1147, !dbg !179

and.merge1147:                                    ; preds = %and.rhs1146, %and.merge1140
  %and1151 = phi i64 [ 0, %and.merge1140 ], [ %eq.i641149, %and.rhs1146 ], !dbg !179
  %and.l1152 = trunc i64 %and1151 to i1, !dbg !179
  br i1 %and.l1152, label %and.rhs1153, label %and.merge1154, !dbg !179

and.rhs1153:                                      ; preds = %and.merge1147
  %eq1155 = icmp eq i64 %call1064, 101, !dbg !179
  %eq.i641156 = zext i1 %eq1155 to i64, !dbg !179
  %and.r1157 = trunc i64 %eq.i641156 to i1, !dbg !179
  br label %and.merge1154, !dbg !179

and.merge1154:                                    ; preds = %and.rhs1153, %and.merge1147
  %and1158 = phi i64 [ 0, %and.merge1147 ], [ %eq.i641156, %and.rhs1153 ], !dbg !179
  %and.l1159 = trunc i64 %and1158 to i1, !dbg !179
  br i1 %and.l1159, label %and.rhs1160, label %and.merge1161, !dbg !179

and.rhs1160:                                      ; preds = %and.merge1154
  %eq1162 = icmp eq i64 %call1067, 102, !dbg !179
  %eq.i641163 = zext i1 %eq1162 to i64, !dbg !179
  %and.r1164 = trunc i64 %eq.i641163 to i1, !dbg !179
  br label %and.merge1161, !dbg !179

and.merge1161:                                    ; preds = %and.rhs1160, %and.merge1154
  %and1165 = phi i64 [ 0, %and.merge1154 ], [ %eq.i641163, %and.rhs1160 ], !dbg !179
  %and.l1166 = trunc i64 %and1165 to i1, !dbg !179
  br i1 %and.l1166, label %and.rhs1167, label %and.merge1168, !dbg !179

and.rhs1167:                                      ; preds = %and.merge1161
  %eq1169 = icmp eq i64 %call1070, 101, !dbg !179
  %eq.i641170 = zext i1 %eq1169 to i64, !dbg !179
  %and.r1171 = trunc i64 %eq.i641170 to i1, !dbg !179
  br label %and.merge1168, !dbg !179

and.merge1168:                                    ; preds = %and.rhs1167, %and.merge1161
  %and1172 = phi i64 [ 0, %and.merge1161 ], [ %eq.i641170, %and.rhs1167 ], !dbg !179
  %and.l1173 = trunc i64 %and1172 to i1, !dbg !179
  br i1 %and.l1173, label %and.rhs1174, label %and.merge1175, !dbg !179

and.rhs1174:                                      ; preds = %and.merge1168
  %eq1176 = icmp eq i64 %call1073, 114, !dbg !179
  %eq.i641177 = zext i1 %eq1176 to i64, !dbg !179
  %and.r1178 = trunc i64 %eq.i641177 to i1, !dbg !179
  br label %and.merge1175, !dbg !179

and.merge1175:                                    ; preds = %and.rhs1174, %and.merge1168
  %and1179 = phi i64 [ 0, %and.merge1168 ], [ %eq.i641177, %and.rhs1174 ], !dbg !179
  %cond1180 = trunc i64 %and1179 to i1, !dbg !179
  br i1 %cond1180, label %then1181, label %else1182, !dbg !179

then1181:                                         ; preds = %and.merge1175
  ret i64 38, !dbg !180

else1182:                                         ; preds = %and.merge1175
  br label %merge1183, !dbg !180

merge1183:                                        ; preds = %else1182
  %eq1184 = icmp eq i64 %call1052, 98, !dbg !180
  %eq.i641185 = zext i1 %eq1184 to i64, !dbg !180
  %and.l1186 = trunc i64 %eq.i641185 to i1, !dbg !180
  br i1 %and.l1186, label %and.rhs1187, label %and.merge1188, !dbg !180

and.rhs1187:                                      ; preds = %merge1183
  %eq1189 = icmp eq i64 %call1055, 105, !dbg !180
  %eq.i641190 = zext i1 %eq1189 to i64, !dbg !180
  %and.r1191 = trunc i64 %eq.i641190 to i1, !dbg !180
  br label %and.merge1188, !dbg !180

and.merge1188:                                    ; preds = %and.rhs1187, %merge1183
  %and1192 = phi i64 [ 0, %merge1183 ], [ %eq.i641190, %and.rhs1187 ], !dbg !180
  %and.l1193 = trunc i64 %and1192 to i1, !dbg !180
  br i1 %and.l1193, label %and.rhs1194, label %and.merge1195, !dbg !180

and.rhs1194:                                      ; preds = %and.merge1188
  %eq1196 = icmp eq i64 %call1058, 116, !dbg !180
  %eq.i641197 = zext i1 %eq1196 to i64, !dbg !180
  %and.r1198 = trunc i64 %eq.i641197 to i1, !dbg !180
  br label %and.merge1195, !dbg !180

and.merge1195:                                    ; preds = %and.rhs1194, %and.merge1188
  %and1199 = phi i64 [ 0, %and.merge1188 ], [ %eq.i641197, %and.rhs1194 ], !dbg !180
  %and.l1200 = trunc i64 %and1199 to i1, !dbg !180
  br i1 %and.l1200, label %and.rhs1201, label %and.merge1202, !dbg !180

and.rhs1201:                                      ; preds = %and.merge1195
  %eq1203 = icmp eq i64 %call1061, 102, !dbg !180
  %eq.i641204 = zext i1 %eq1203 to i64, !dbg !180
  %and.r1205 = trunc i64 %eq.i641204 to i1, !dbg !180
  br label %and.merge1202, !dbg !180

and.merge1202:                                    ; preds = %and.rhs1201, %and.merge1195
  %and1206 = phi i64 [ 0, %and.merge1195 ], [ %eq.i641204, %and.rhs1201 ], !dbg !180
  %and.l1207 = trunc i64 %and1206 to i1, !dbg !180
  br i1 %and.l1207, label %and.rhs1208, label %and.merge1209, !dbg !180

and.rhs1208:                                      ; preds = %and.merge1202
  %eq1210 = icmp eq i64 %call1064, 105, !dbg !180
  %eq.i641211 = zext i1 %eq1210 to i64, !dbg !180
  %and.r1212 = trunc i64 %eq.i641211 to i1, !dbg !180
  br label %and.merge1209, !dbg !180

and.merge1209:                                    ; preds = %and.rhs1208, %and.merge1202
  %and1213 = phi i64 [ 0, %and.merge1202 ], [ %eq.i641211, %and.rhs1208 ], !dbg !180
  %and.l1214 = trunc i64 %and1213 to i1, !dbg !180
  br i1 %and.l1214, label %and.rhs1215, label %and.merge1216, !dbg !180

and.rhs1215:                                      ; preds = %and.merge1209
  %eq1217 = icmp eq i64 %call1067, 101, !dbg !180
  %eq.i641218 = zext i1 %eq1217 to i64, !dbg !180
  %and.r1219 = trunc i64 %eq.i641218 to i1, !dbg !180
  br label %and.merge1216, !dbg !180

and.merge1216:                                    ; preds = %and.rhs1215, %and.merge1209
  %and1220 = phi i64 [ 0, %and.merge1209 ], [ %eq.i641218, %and.rhs1215 ], !dbg !180
  %and.l1221 = trunc i64 %and1220 to i1, !dbg !180
  br i1 %and.l1221, label %and.rhs1222, label %and.merge1223, !dbg !180

and.rhs1222:                                      ; preds = %and.merge1216
  %eq1224 = icmp eq i64 %call1070, 108, !dbg !180
  %eq.i641225 = zext i1 %eq1224 to i64, !dbg !180
  %and.r1226 = trunc i64 %eq.i641225 to i1, !dbg !180
  br label %and.merge1223, !dbg !180

and.merge1223:                                    ; preds = %and.rhs1222, %and.merge1216
  %and1227 = phi i64 [ 0, %and.merge1216 ], [ %eq.i641225, %and.rhs1222 ], !dbg !180
  %and.l1228 = trunc i64 %and1227 to i1, !dbg !180
  br i1 %and.l1228, label %and.rhs1229, label %and.merge1230, !dbg !180

and.rhs1229:                                      ; preds = %and.merge1223
  %eq1231 = icmp eq i64 %call1073, 100, !dbg !180
  %eq.i641232 = zext i1 %eq1231 to i64, !dbg !180
  %and.r1233 = trunc i64 %eq.i641232 to i1, !dbg !180
  br label %and.merge1230, !dbg !180

and.merge1230:                                    ; preds = %and.rhs1229, %and.merge1223
  %and1234 = phi i64 [ 0, %and.merge1223 ], [ %eq.i641232, %and.rhs1229 ], !dbg !180
  %cond1235 = trunc i64 %and1234 to i1, !dbg !180
  br i1 %cond1235, label %then1236, label %else1237, !dbg !180

then1236:                                         ; preds = %and.merge1230
  ret i64 15, !dbg !181

else1237:                                         ; preds = %and.merge1230
  br label %merge1238, !dbg !181

merge1238:                                        ; preds = %else1237
  %eq1239 = icmp eq i64 %call1052, 114, !dbg !181
  %eq.i641240 = zext i1 %eq1239 to i64, !dbg !181
  %and.l1241 = trunc i64 %eq.i641240 to i1, !dbg !181
  br i1 %and.l1241, label %and.rhs1242, label %and.merge1243, !dbg !181

and.rhs1242:                                      ; preds = %merge1238
  %eq1244 = icmp eq i64 %call1055, 101, !dbg !181
  %eq.i641245 = zext i1 %eq1244 to i64, !dbg !181
  %and.r1246 = trunc i64 %eq.i641245 to i1, !dbg !181
  br label %and.merge1243, !dbg !181

and.merge1243:                                    ; preds = %and.rhs1242, %merge1238
  %and1247 = phi i64 [ 0, %merge1238 ], [ %eq.i641245, %and.rhs1242 ], !dbg !181
  %and.l1248 = trunc i64 %and1247 to i1, !dbg !181
  br i1 %and.l1248, label %and.rhs1249, label %and.merge1250, !dbg !181

and.rhs1249:                                      ; preds = %and.merge1243
  %eq1251 = icmp eq i64 %call1058, 103, !dbg !181
  %eq.i641252 = zext i1 %eq1251 to i64, !dbg !181
  %and.r1253 = trunc i64 %eq.i641252 to i1, !dbg !181
  br label %and.merge1250, !dbg !181

and.merge1250:                                    ; preds = %and.rhs1249, %and.merge1243
  %and1254 = phi i64 [ 0, %and.merge1243 ], [ %eq.i641252, %and.rhs1249 ], !dbg !181
  %and.l1255 = trunc i64 %and1254 to i1, !dbg !181
  br i1 %and.l1255, label %and.rhs1256, label %and.merge1257, !dbg !181

and.rhs1256:                                      ; preds = %and.merge1250
  %eq1258 = icmp eq i64 %call1061, 105, !dbg !181
  %eq.i641259 = zext i1 %eq1258 to i64, !dbg !181
  %and.r1260 = trunc i64 %eq.i641259 to i1, !dbg !181
  br label %and.merge1257, !dbg !181

and.merge1257:                                    ; preds = %and.rhs1256, %and.merge1250
  %and1261 = phi i64 [ 0, %and.merge1250 ], [ %eq.i641259, %and.rhs1256 ], !dbg !181
  %and.l1262 = trunc i64 %and1261 to i1, !dbg !181
  br i1 %and.l1262, label %and.rhs1263, label %and.merge1264, !dbg !181

and.rhs1263:                                      ; preds = %and.merge1257
  %eq1265 = icmp eq i64 %call1064, 115, !dbg !181
  %eq.i641266 = zext i1 %eq1265 to i64, !dbg !181
  %and.r1267 = trunc i64 %eq.i641266 to i1, !dbg !181
  br label %and.merge1264, !dbg !181

and.merge1264:                                    ; preds = %and.rhs1263, %and.merge1257
  %and1268 = phi i64 [ 0, %and.merge1257 ], [ %eq.i641266, %and.rhs1263 ], !dbg !181
  %and.l1269 = trunc i64 %and1268 to i1, !dbg !181
  br i1 %and.l1269, label %and.rhs1270, label %and.merge1271, !dbg !181

and.rhs1270:                                      ; preds = %and.merge1264
  %eq1272 = icmp eq i64 %call1067, 116, !dbg !181
  %eq.i641273 = zext i1 %eq1272 to i64, !dbg !181
  %and.r1274 = trunc i64 %eq.i641273 to i1, !dbg !181
  br label %and.merge1271, !dbg !181

and.merge1271:                                    ; preds = %and.rhs1270, %and.merge1264
  %and1275 = phi i64 [ 0, %and.merge1264 ], [ %eq.i641273, %and.rhs1270 ], !dbg !181
  %and.l1276 = trunc i64 %and1275 to i1, !dbg !181
  br i1 %and.l1276, label %and.rhs1277, label %and.merge1278, !dbg !181

and.rhs1277:                                      ; preds = %and.merge1271
  %eq1279 = icmp eq i64 %call1070, 101, !dbg !181
  %eq.i641280 = zext i1 %eq1279 to i64, !dbg !181
  %and.r1281 = trunc i64 %eq.i641280 to i1, !dbg !181
  br label %and.merge1278, !dbg !181

and.merge1278:                                    ; preds = %and.rhs1277, %and.merge1271
  %and1282 = phi i64 [ 0, %and.merge1271 ], [ %eq.i641280, %and.rhs1277 ], !dbg !181
  %and.l1283 = trunc i64 %and1282 to i1, !dbg !181
  br i1 %and.l1283, label %and.rhs1284, label %and.merge1285, !dbg !181

and.rhs1284:                                      ; preds = %and.merge1278
  %eq1286 = icmp eq i64 %call1073, 114, !dbg !181
  %eq.i641287 = zext i1 %eq1286 to i64, !dbg !181
  %and.r1288 = trunc i64 %eq.i641287 to i1, !dbg !181
  br label %and.merge1285, !dbg !181

and.merge1285:                                    ; preds = %and.rhs1284, %and.merge1278
  %and1289 = phi i64 [ 0, %and.merge1278 ], [ %eq.i641287, %and.rhs1284 ], !dbg !181
  %cond1290 = trunc i64 %and1289 to i1, !dbg !181
  br i1 %cond1290, label %then1291, label %else1292, !dbg !181

then1291:                                         ; preds = %and.merge1285
  ret i64 16, !dbg !178

else1292:                                         ; preds = %and.merge1285
  br label %merge1293, !dbg !178

merge1293:                                        ; preds = %else1292
  br label %merge1050, !dbg !178

then1298:                                         ; preds = %merge1050
  %name1301 = load i64, ptr %name, align 8, !dbg !182, !tbaa !6
  %call1302 = call i64 @byte_at(i64 %name1301, i64 0), !dbg !182
  %c01303 = alloca i64, align 8, !dbg !182
  store i64 %call1302, ptr %c01303, align 8, !dbg !182
    #dbg_declare(ptr %c01303, !63, !DIExpression(), !183)
  %eq1304 = icmp eq i64 %call1302, 117, !dbg !182
  %eq.i641305 = zext i1 %eq1304 to i64, !dbg !182
  %cond1306 = trunc i64 %eq.i641305 to i1, !dbg !182
  br i1 %cond1306, label %then1307, label %else1308, !dbg !182

else1299:                                         ; preds = %merge1050
  br label %merge1300, !dbg !184

merge1300:                                        ; preds = %else1299, %merge1309
  %ifval1389 = phi i64 [ %ifval1388, %merge1309 ], [ 0, %else1299 ], !dbg !184
  ret i64 3, !dbg !185

then1307:                                         ; preds = %then1298
  %name1310 = load i64, ptr %name, align 8, !dbg !186, !tbaa !6
  %call1311 = call i64 @byte_at(i64 %name1310, i64 1), !dbg !186
  %c11312 = alloca i64, align 8, !dbg !186
  store i64 %call1311, ptr %c11312, align 8, !dbg !186
    #dbg_declare(ptr %c11312, !64, !DIExpression(), !187)
  %name1313 = load i64, ptr %name, align 8, !dbg !188, !tbaa !6
  %call1314 = call i64 @byte_at(i64 %name1313, i64 2), !dbg !188
  %c21315 = alloca i64, align 8, !dbg !188
  store i64 %call1314, ptr %c21315, align 8, !dbg !188
    #dbg_declare(ptr %c21315, !65, !DIExpression(), !189)
  %name1316 = load i64, ptr %name, align 8, !dbg !190, !tbaa !6
  %call1317 = call i64 @byte_at(i64 %name1316, i64 3), !dbg !190
  %c31318 = alloca i64, align 8, !dbg !190
  store i64 %call1317, ptr %c31318, align 8, !dbg !190
    #dbg_declare(ptr %c31318, !66, !DIExpression(), !191)
  %name1319 = load i64, ptr %name, align 8, !dbg !192, !tbaa !6
  %call1320 = call i64 @byte_at(i64 %name1319, i64 4), !dbg !192
  %c41321 = alloca i64, align 8, !dbg !192
  store i64 %call1320, ptr %c41321, align 8, !dbg !192
    #dbg_declare(ptr %c41321, !67, !DIExpression(), !193)
  %name1322 = load i64, ptr %name, align 8, !dbg !194, !tbaa !6
  %call1323 = call i64 @byte_at(i64 %name1322, i64 5), !dbg !194
  %c51324 = alloca i64, align 8, !dbg !194
  store i64 %call1323, ptr %c51324, align 8, !dbg !194
    #dbg_declare(ptr %c51324, !68, !DIExpression(), !195)
  %name1325 = load i64, ptr %name, align 8, !dbg !196, !tbaa !6
  %call1326 = call i64 @byte_at(i64 %name1325, i64 6), !dbg !196
  %c61327 = alloca i64, align 8, !dbg !196
  store i64 %call1326, ptr %c61327, align 8, !dbg !196
    #dbg_declare(ptr %c61327, !69, !DIExpression(), !197)
  %name1328 = load i64, ptr %name, align 8, !dbg !198, !tbaa !6
  %call1329 = call i64 @byte_at(i64 %name1328, i64 7), !dbg !198
  %c71330 = alloca i64, align 8, !dbg !198
  store i64 %call1329, ptr %c71330, align 8, !dbg !198
    #dbg_declare(ptr %c71330, !70, !DIExpression(), !199)
  %name1331 = load i64, ptr %name, align 8, !dbg !200, !tbaa !6
  %call1332 = call i64 @byte_at(i64 %name1331, i64 8), !dbg !200
  %c8 = alloca i64, align 8, !dbg !200
  store i64 %call1332, ptr %c8, align 8, !dbg !200
    #dbg_declare(ptr %c8, !71, !DIExpression(), !201)
  %eq1333 = icmp eq i64 %call1311, 110, !dbg !200
  %eq.i641334 = zext i1 %eq1333 to i64, !dbg !200
  %and.l1335 = trunc i64 %eq.i641334 to i1, !dbg !200
  br i1 %and.l1335, label %and.rhs1336, label %and.merge1337, !dbg !200

else1308:                                         ; preds = %then1298
  br label %merge1309, !dbg !184

merge1309:                                        ; preds = %else1308, %merge1387
  %ifval1388 = phi i64 [ 0, %merge1387 ], [ 0, %else1308 ], !dbg !184
  br label %merge1300, !dbg !184

and.rhs1336:                                      ; preds = %then1307
  %eq1338 = icmp eq i64 %call1314, 100, !dbg !200
  %eq.i641339 = zext i1 %eq1338 to i64, !dbg !200
  %and.r1340 = trunc i64 %eq.i641339 to i1, !dbg !200
  br label %and.merge1337, !dbg !200

and.merge1337:                                    ; preds = %and.rhs1336, %then1307
  %and1341 = phi i64 [ 0, %then1307 ], [ %eq.i641339, %and.rhs1336 ], !dbg !200
  %and.l1342 = trunc i64 %and1341 to i1, !dbg !200
  br i1 %and.l1342, label %and.rhs1343, label %and.merge1344, !dbg !200

and.rhs1343:                                      ; preds = %and.merge1337
  %eq1345 = icmp eq i64 %call1317, 101, !dbg !200
  %eq.i641346 = zext i1 %eq1345 to i64, !dbg !200
  %and.r1347 = trunc i64 %eq.i641346 to i1, !dbg !200
  br label %and.merge1344, !dbg !200

and.merge1344:                                    ; preds = %and.rhs1343, %and.merge1337
  %and1348 = phi i64 [ 0, %and.merge1337 ], [ %eq.i641346, %and.rhs1343 ], !dbg !200
  %and.l1349 = trunc i64 %and1348 to i1, !dbg !200
  br i1 %and.l1349, label %and.rhs1350, label %and.merge1351, !dbg !200

and.rhs1350:                                      ; preds = %and.merge1344
  %eq1352 = icmp eq i64 %call1320, 102, !dbg !200
  %eq.i641353 = zext i1 %eq1352 to i64, !dbg !200
  %and.r1354 = trunc i64 %eq.i641353 to i1, !dbg !200
  br label %and.merge1351, !dbg !200

and.merge1351:                                    ; preds = %and.rhs1350, %and.merge1344
  %and1355 = phi i64 [ 0, %and.merge1344 ], [ %eq.i641353, %and.rhs1350 ], !dbg !200
  %and.l1356 = trunc i64 %and1355 to i1, !dbg !200
  br i1 %and.l1356, label %and.rhs1357, label %and.merge1358, !dbg !200

and.rhs1357:                                      ; preds = %and.merge1351
  %eq1359 = icmp eq i64 %call1323, 105, !dbg !200
  %eq.i641360 = zext i1 %eq1359 to i64, !dbg !200
  %and.r1361 = trunc i64 %eq.i641360 to i1, !dbg !200
  br label %and.merge1358, !dbg !200

and.merge1358:                                    ; preds = %and.rhs1357, %and.merge1351
  %and1362 = phi i64 [ 0, %and.merge1351 ], [ %eq.i641360, %and.rhs1357 ], !dbg !200
  %and.l1363 = trunc i64 %and1362 to i1, !dbg !200
  br i1 %and.l1363, label %and.rhs1364, label %and.merge1365, !dbg !200

and.rhs1364:                                      ; preds = %and.merge1358
  %eq1366 = icmp eq i64 %call1326, 110, !dbg !200
  %eq.i641367 = zext i1 %eq1366 to i64, !dbg !200
  %and.r1368 = trunc i64 %eq.i641367 to i1, !dbg !200
  br label %and.merge1365, !dbg !200

and.merge1365:                                    ; preds = %and.rhs1364, %and.merge1358
  %and1369 = phi i64 [ 0, %and.merge1358 ], [ %eq.i641367, %and.rhs1364 ], !dbg !200
  %and.l1370 = trunc i64 %and1369 to i1, !dbg !200
  br i1 %and.l1370, label %and.rhs1371, label %and.merge1372, !dbg !200

and.rhs1371:                                      ; preds = %and.merge1365
  %eq1373 = icmp eq i64 %call1329, 101, !dbg !200
  %eq.i641374 = zext i1 %eq1373 to i64, !dbg !200
  %and.r1375 = trunc i64 %eq.i641374 to i1, !dbg !200
  br label %and.merge1372, !dbg !200

and.merge1372:                                    ; preds = %and.rhs1371, %and.merge1365
  %and1376 = phi i64 [ 0, %and.merge1365 ], [ %eq.i641374, %and.rhs1371 ], !dbg !200
  %and.l1377 = trunc i64 %and1376 to i1, !dbg !200
  br i1 %and.l1377, label %and.rhs1378, label %and.merge1379, !dbg !200

and.rhs1378:                                      ; preds = %and.merge1372
  %eq1380 = icmp eq i64 %call1332, 100, !dbg !200
  %eq.i641381 = zext i1 %eq1380 to i64, !dbg !200
  %and.r1382 = trunc i64 %eq.i641381 to i1, !dbg !200
  br label %and.merge1379, !dbg !200

and.merge1379:                                    ; preds = %and.rhs1378, %and.merge1372
  %and1383 = phi i64 [ 0, %and.merge1372 ], [ %eq.i641381, %and.rhs1378 ], !dbg !200
  %cond1384 = trunc i64 %and1383 to i1, !dbg !200
  br i1 %cond1384, label %then1385, label %else1386, !dbg !200

then1385:                                         ; preds = %and.merge1379
  ret i64 35, !dbg !184

else1386:                                         ; preds = %and.merge1379
  br label %merge1387, !dbg !184

merge1387:                                        ; preds = %else1386
  br label %merge1309, !dbg !184
}

define i64 @token_name(i64 %0) !dbg !202 {
entry:
  %kind = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %kind, align 8, !dbg !185
  %kind1 = load i64, ptr %kind, align 8, !dbg !185, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res, align 8, !dbg !185
  %tag = and i64 %kind1, 255, !dbg !185
  %match.cmp = icmp eq i64 %tag, 0, !dbg !185
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !185

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), !dbg !204

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !205

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !205
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !205

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !206

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !206
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !206

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !207

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !207
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !207

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !208

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !208
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !208

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !209

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !209
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !209

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !210

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !210
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !210

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !211

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !211
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !211

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !212

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 8, !dbg !212
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !212

match.arm23:                                      ; preds = %match.next22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !213

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 9, !dbg !213
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !213

match.arm26:                                      ; preds = %match.next25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !214

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 10, !dbg !214
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !214

match.arm29:                                      ; preds = %match.next28
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !215

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 11, !dbg !215
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !215

match.arm32:                                      ; preds = %match.next31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !216

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 12, !dbg !216
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !216

match.arm35:                                      ; preds = %match.next34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !217

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 13, !dbg !217
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !217

match.arm38:                                      ; preds = %match.next37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !218

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 14, !dbg !218
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !218

match.arm41:                                      ; preds = %match.next40
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !219

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 15, !dbg !219
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !219

match.arm44:                                      ; preds = %match.next43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !220

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 16, !dbg !220
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !220

match.arm47:                                      ; preds = %match.next46
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !221

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 17, !dbg !221
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !221

match.arm50:                                      ; preds = %match.next49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !222

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 18, !dbg !222
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !222

match.arm53:                                      ; preds = %match.next52
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !223

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 19, !dbg !223
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !223

match.arm56:                                      ; preds = %match.next55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !224

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 20, !dbg !224
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !224

match.arm59:                                      ; preds = %match.next58
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !225

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 21, !dbg !225
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !225

match.arm62:                                      ; preds = %match.next61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !226

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 22, !dbg !226
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !226

match.arm65:                                      ; preds = %match.next64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !227

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 23, !dbg !227
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !227

match.arm68:                                      ; preds = %match.next67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !228

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 24, !dbg !228
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !228

match.arm71:                                      ; preds = %match.next70
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !229

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !229
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !229

match.arm74:                                      ; preds = %match.next73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !230

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 26, !dbg !230
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !230

match.arm77:                                      ; preds = %match.next76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !231

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 27, !dbg !231
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !231

match.arm80:                                      ; preds = %match.next79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !232

match.next82:                                     ; preds = %match.next79
  %match.cmp84 = icmp eq i64 %tag, 28, !dbg !232
  br i1 %match.cmp84, label %match.arm83, label %match.next85, !dbg !232

match.arm83:                                      ; preds = %match.next82
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !233

match.next85:                                     ; preds = %match.next82
  %match.cmp87 = icmp eq i64 %tag, 29, !dbg !233
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !233

match.arm86:                                      ; preds = %match.next85
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !234

match.next88:                                     ; preds = %match.next85
  %match.cmp90 = icmp eq i64 %tag, 30, !dbg !234
  br i1 %match.cmp90, label %match.arm89, label %match.next91, !dbg !234

match.arm89:                                      ; preds = %match.next88
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !235

match.next91:                                     ; preds = %match.next88
  %match.cmp93 = icmp eq i64 %tag, 31, !dbg !235
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !235

match.arm92:                                      ; preds = %match.next91
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !236

match.next94:                                     ; preds = %match.next91
  %match.cmp96 = icmp eq i64 %tag, 32, !dbg !236
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !236

match.arm95:                                      ; preds = %match.next94
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !237

match.next97:                                     ; preds = %match.next94
  %match.cmp99 = icmp eq i64 %tag, 33, !dbg !237
  br i1 %match.cmp99, label %match.arm98, label %match.next100, !dbg !237

match.arm98:                                      ; preds = %match.next97
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !238

match.next100:                                    ; preds = %match.next97
  %match.cmp102 = icmp eq i64 %tag, 34, !dbg !238
  br i1 %match.cmp102, label %match.arm101, label %match.next103, !dbg !238

match.arm101:                                     ; preds = %match.next100
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !239

match.next103:                                    ; preds = %match.next100
  %match.cmp105 = icmp eq i64 %tag, 35, !dbg !239
  br i1 %match.cmp105, label %match.arm104, label %match.next106, !dbg !239

match.arm104:                                     ; preds = %match.next103
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !240

match.next106:                                    ; preds = %match.next103
  %match.cmp108 = icmp eq i64 %tag, 36, !dbg !240
  br i1 %match.cmp108, label %match.arm107, label %match.next109, !dbg !240

match.arm107:                                     ; preds = %match.next106
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !241

match.next109:                                    ; preds = %match.next106
  %match.cmp111 = icmp eq i64 %tag, 37, !dbg !241
  br i1 %match.cmp111, label %match.arm110, label %match.next112, !dbg !241

match.arm110:                                     ; preds = %match.next109
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !242

match.next112:                                    ; preds = %match.next109
  %match.cmp114 = icmp eq i64 %tag, 38, !dbg !242
  br i1 %match.cmp114, label %match.arm113, label %match.next115, !dbg !242

match.arm113:                                     ; preds = %match.next112
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !243

match.next115:                                    ; preds = %match.next112
  %match.cmp117 = icmp eq i64 %tag, 39, !dbg !243
  br i1 %match.cmp117, label %match.arm116, label %match.next118, !dbg !243

match.arm116:                                     ; preds = %match.next115
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !244

match.next118:                                    ; preds = %match.next115
  %match.cmp120 = icmp eq i64 %tag, 40, !dbg !244
  br i1 %match.cmp120, label %match.arm119, label %match.next121, !dbg !244

match.arm119:                                     ; preds = %match.next118
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !245

match.next121:                                    ; preds = %match.next118
  %match.cmp123 = icmp eq i64 %tag, 41, !dbg !245
  br i1 %match.cmp123, label %match.arm122, label %match.next124, !dbg !245

match.arm122:                                     ; preds = %match.next121
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !246

match.next124:                                    ; preds = %match.next121
  %match.cmp126 = icmp eq i64 %tag, 42, !dbg !246
  br i1 %match.cmp126, label %match.arm125, label %match.next127, !dbg !246

match.arm125:                                     ; preds = %match.next124
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !247

match.next127:                                    ; preds = %match.next124
  %match.cmp129 = icmp eq i64 %tag, 43, !dbg !247
  br i1 %match.cmp129, label %match.arm128, label %match.next130, !dbg !247

match.arm128:                                     ; preds = %match.next127
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !248

match.next130:                                    ; preds = %match.next127
  %match.cmp132 = icmp eq i64 %tag, 44, !dbg !248
  br i1 %match.cmp132, label %match.arm131, label %match.next133, !dbg !248

match.arm131:                                     ; preds = %match.next130
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !249

match.next133:                                    ; preds = %match.next130
  %match.cmp135 = icmp eq i64 %tag, 45, !dbg !249
  br i1 %match.cmp135, label %match.arm134, label %match.next136, !dbg !249

match.arm134:                                     ; preds = %match.next133
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !250

match.next136:                                    ; preds = %match.next133
  %match.cmp138 = icmp eq i64 %tag, 46, !dbg !250
  br i1 %match.cmp138, label %match.arm137, label %match.next139, !dbg !250

match.arm137:                                     ; preds = %match.next136
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !251

match.next139:                                    ; preds = %match.next136
  %match.cmp141 = icmp eq i64 %tag, 47, !dbg !251
  br i1 %match.cmp141, label %match.arm140, label %match.next142, !dbg !251

match.arm140:                                     ; preds = %match.next139
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !252

match.next142:                                    ; preds = %match.next139
  %match.cmp144 = icmp eq i64 %tag, 48, !dbg !252
  br i1 %match.cmp144, label %match.arm143, label %match.next145, !dbg !252

match.arm143:                                     ; preds = %match.next142
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !253

match.next145:                                    ; preds = %match.next142
  %match.cmp147 = icmp eq i64 %tag, 49, !dbg !253
  br i1 %match.cmp147, label %match.arm146, label %match.next148, !dbg !253

match.arm146:                                     ; preds = %match.next145
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !254

match.next148:                                    ; preds = %match.next145
  %match.cmp150 = icmp eq i64 %tag, 50, !dbg !254
  br i1 %match.cmp150, label %match.arm149, label %match.next151, !dbg !254

match.arm149:                                     ; preds = %match.next148
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !255

match.next151:                                    ; preds = %match.next148
  %match.cmp153 = icmp eq i64 %tag, 52, !dbg !255
  br i1 %match.cmp153, label %match.arm152, label %match.next154, !dbg !255

match.arm152:                                     ; preds = %match.next151
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !256

match.next154:                                    ; preds = %match.next151
  %match.cmp156 = icmp eq i64 %tag, 51, !dbg !256
  br i1 %match.cmp156, label %match.arm155, label %match.next157, !dbg !256

match.arm155:                                     ; preds = %match.next154
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !257

match.next157:                                    ; preds = %match.next154
  %match.cmp159 = icmp eq i64 %tag, 53, !dbg !257
  br i1 %match.cmp159, label %match.arm158, label %match.next160, !dbg !257

match.arm158:                                     ; preds = %match.next157
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !258

match.next160:                                    ; preds = %match.next157
  %match.cmp162 = icmp eq i64 %tag, 54, !dbg !258
  br i1 %match.cmp162, label %match.arm161, label %match.next163, !dbg !258

match.arm161:                                     ; preds = %match.next160
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !259

match.next163:                                    ; preds = %match.next160
  %match.cmp165 = icmp eq i64 %tag, 55, !dbg !259
  br i1 %match.cmp165, label %match.arm164, label %match.next166, !dbg !259

match.arm164:                                     ; preds = %match.next163
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), !dbg !260

match.next166:                                    ; preds = %match.next163
  %match.cmp168 = icmp eq i64 %tag, 56, !dbg !260
  br i1 %match.cmp168, label %match.arm167, label %match.next169, !dbg !260

match.arm167:                                     ; preds = %match.next166
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !261

match.next169:                                    ; preds = %match.next166
  %match.cmp171 = icmp eq i64 %tag, 57, !dbg !261
  br i1 %match.cmp171, label %match.arm170, label %match.next172, !dbg !261

match.arm170:                                     ; preds = %match.next169
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !262

match.next172:                                    ; preds = %match.next169
  %match.cmp174 = icmp eq i64 %tag, 58, !dbg !262
  br i1 %match.cmp174, label %match.arm173, label %match.next175, !dbg !262

match.arm173:                                     ; preds = %match.next172
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !263

match.next175:                                    ; preds = %match.next172
  %match.cmp177 = icmp eq i64 %tag, 59, !dbg !263
  br i1 %match.cmp177, label %match.arm176, label %match.next178, !dbg !263

match.arm176:                                     ; preds = %match.next175
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), !dbg !264

match.next178:                                    ; preds = %match.next175
  %match.cmp180 = icmp eq i64 %tag, 60, !dbg !264
  br i1 %match.cmp180, label %match.arm179, label %match.next181, !dbg !264

match.arm179:                                     ; preds = %match.next178
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !265

match.next181:                                    ; preds = %match.next178
  %match.cmp183 = icmp eq i64 %tag, 61, !dbg !265
  br i1 %match.cmp183, label %match.arm182, label %match.next184, !dbg !265

match.arm182:                                     ; preds = %match.next181
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !266

match.next184:                                    ; preds = %match.next181
  %match.cmp186 = icmp eq i64 %tag, 62, !dbg !266
  br i1 %match.cmp186, label %match.arm185, label %match.next187, !dbg !266

match.arm185:                                     ; preds = %match.next184
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !267

match.next187:                                    ; preds = %match.next184
  %match.cmp189 = icmp eq i64 %tag, 63, !dbg !267
  br i1 %match.cmp189, label %match.arm188, label %match.next190, !dbg !267

match.arm188:                                     ; preds = %match.next187
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !268

match.next190:                                    ; preds = %match.next187
  %match.cmp192 = icmp eq i64 %tag, 64, !dbg !268
  br i1 %match.cmp192, label %match.arm191, label %match.next193, !dbg !268

match.arm191:                                     ; preds = %match.next190
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !269

match.next193:                                    ; preds = %match.next190
  %match.cmp195 = icmp eq i64 %tag, 65, !dbg !269
  br i1 %match.cmp195, label %match.arm194, label %match.next196, !dbg !269

match.arm194:                                     ; preds = %match.next193
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !270

match.next196:                                    ; preds = %match.next193
  %match.cmp198 = icmp eq i64 %tag, 66, !dbg !270
  br i1 %match.cmp198, label %match.arm197, label %match.next199, !dbg !270

match.arm197:                                     ; preds = %match.next196
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), !dbg !271

match.next199:                                    ; preds = %match.next196
  %match.cmp201 = icmp eq i64 %tag, 67, !dbg !271
  br i1 %match.cmp201, label %match.arm200, label %match.next202, !dbg !271

match.arm200:                                     ; preds = %match.next199
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !272

match.next202:                                    ; preds = %match.next199
  %match.cmp204 = icmp eq i64 %tag, 68, !dbg !272
  br i1 %match.cmp204, label %match.arm203, label %match.next205, !dbg !272

match.arm203:                                     ; preds = %match.next202
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !273

match.next205:                                    ; preds = %match.next202
  %match.cmp207 = icmp eq i64 %tag, 69, !dbg !273
  br i1 %match.cmp207, label %match.arm206, label %match.next208, !dbg !273

match.arm206:                                     ; preds = %match.next205
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), !dbg !274

match.next208:                                    ; preds = %match.next205
  %match.cmp210 = icmp eq i64 %tag, 70, !dbg !274
  br i1 %match.cmp210, label %match.arm209, label %match.next211, !dbg !274

match.arm209:                                     ; preds = %match.next208
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !275

match.next211:                                    ; preds = %match.next208
  %match.cmp213 = icmp eq i64 %tag, 71, !dbg !275
  br i1 %match.cmp213, label %match.arm212, label %match.next214, !dbg !275

match.arm212:                                     ; preds = %match.next211
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), !dbg !276

match.next214:                                    ; preds = %match.next211
  %match.cmp216 = icmp eq i64 %tag, 72, !dbg !276
  br i1 %match.cmp216, label %match.arm215, label %match.next217, !dbg !276

match.arm215:                                     ; preds = %match.next214
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !277

match.next217:                                    ; preds = %match.next214
  %match.cmp219 = icmp eq i64 %tag, 73, !dbg !277
  br i1 %match.cmp219, label %match.arm218, label %match.next220, !dbg !277

match.arm218:                                     ; preds = %match.next217
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !278

match.next220:                                    ; preds = %match.next217
  %match.cmp222 = icmp eq i64 %tag, 74, !dbg !278
  br i1 %match.cmp222, label %match.arm221, label %match.next223, !dbg !278

match.arm221:                                     ; preds = %match.next220
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !279

match.next223:                                    ; preds = %match.next220
  %match.cmp225 = icmp eq i64 %tag, 75, !dbg !279
  br i1 %match.cmp225, label %match.arm224, label %match.next226, !dbg !279

match.arm224:                                     ; preds = %match.next223
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !280

match.next226:                                    ; preds = %match.next223
  %match.cmp228 = icmp eq i64 %tag, 76, !dbg !280
  br i1 %match.cmp228, label %match.arm227, label %match.next229, !dbg !280

match.arm227:                                     ; preds = %match.next226
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), !dbg !281

match.next229:                                    ; preds = %match.next226
  %match.cmp231 = icmp eq i64 %tag, 77, !dbg !281
  br i1 %match.cmp231, label %match.arm230, label %match.next232, !dbg !281

match.arm230:                                     ; preds = %match.next229
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !282

match.next232:                                    ; preds = %match.next229
  %match.cmp234 = icmp eq i64 %tag, 78, !dbg !282
  br i1 %match.cmp234, label %match.arm233, label %match.next235, !dbg !282

match.arm233:                                     ; preds = %match.next232
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !283

match.next235:                                    ; preds = %match.next232
  %match.cmp237 = icmp eq i64 %tag, 79, !dbg !283
  br i1 %match.cmp237, label %match.arm236, label %match.next238, !dbg !283

match.arm236:                                     ; preds = %match.next235
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !284

match.next238:                                    ; preds = %match.next235
  %match.cmp240 = icmp eq i64 %tag, 80, !dbg !284
  br i1 %match.cmp240, label %match.arm239, label %match.next241, !dbg !284

match.arm239:                                     ; preds = %match.next238
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !285

match.next241:                                    ; preds = %match.next238
  %match.cmp243 = icmp eq i64 %tag, 81, !dbg !285
  br i1 %match.cmp243, label %match.arm242, label %match.next244, !dbg !285

match.arm242:                                     ; preds = %match.next241
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !286

match.next244:                                    ; preds = %match.next241
  %match.cmp246 = icmp eq i64 %tag, 82, !dbg !286
  br i1 %match.cmp246, label %match.arm245, label %match.next247, !dbg !286

match.arm245:                                     ; preds = %match.next244
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !287

match.next247:                                    ; preds = %match.next244
  %match.cmp249 = icmp eq i64 %tag, 83, !dbg !287
  br i1 %match.cmp249, label %match.arm248, label %match.next250, !dbg !287

match.arm248:                                     ; preds = %match.next247
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !288

match.next250:                                    ; preds = %match.next247
  %match.cmp252 = icmp eq i64 %tag, 94, !dbg !288
  br i1 %match.cmp252, label %match.arm251, label %match.next253, !dbg !288

match.arm251:                                     ; preds = %match.next250
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !289

match.next253:                                    ; preds = %match.next250
  %match.cmp255 = icmp eq i64 %tag, 95, !dbg !289
  br i1 %match.cmp255, label %match.arm254, label %match.next256, !dbg !289

match.arm254:                                     ; preds = %match.next253
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !290

match.next256:                                    ; preds = %match.next253
  %match.cmp258 = icmp eq i64 %tag, 96, !dbg !290
  br i1 %match.cmp258, label %match.arm257, label %match.next259, !dbg !290

match.arm257:                                     ; preds = %match.next256
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !291

match.next259:                                    ; preds = %match.next256
  %match.cmp261 = icmp eq i64 %tag, 97, !dbg !291
  br i1 %match.cmp261, label %match.arm260, label %match.next262, !dbg !291

match.arm260:                                     ; preds = %match.next259
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), !dbg !292

match.next262:                                    ; preds = %match.next259
  %match.cmp264 = icmp eq i64 %tag, 98, !dbg !292
  br i1 %match.cmp264, label %match.arm263, label %match.next265, !dbg !292

match.arm263:                                     ; preds = %match.next262
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), !dbg !293

match.next265:                                    ; preds = %match.next262
  %match.cmp267 = icmp eq i64 %tag, 99, !dbg !293
  br i1 %match.cmp267, label %match.arm266, label %match.next268, !dbg !293

match.arm266:                                     ; preds = %match.next265
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !294

match.next268:                                    ; preds = %match.next265
  %match.cmp270 = icmp eq i64 %tag, 100, !dbg !294
  br i1 %match.cmp270, label %match.arm269, label %match.next271, !dbg !294

match.arm269:                                     ; preds = %match.next268
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !295

match.next271:                                    ; preds = %match.next268
  %match.cmp273 = icmp eq i64 %tag, 101, !dbg !295
  br i1 %match.cmp273, label %match.arm272, label %match.next274, !dbg !295

match.arm272:                                     ; preds = %match.next271
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !296

match.next274:                                    ; preds = %match.next271
  %match.cmp276 = icmp eq i64 %tag, 102, !dbg !296
  br i1 %match.cmp276, label %match.arm275, label %match.next277, !dbg !296

match.arm275:                                     ; preds = %match.next274
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !297

match.next277:                                    ; preds = %match.next274
  %match.cmp279 = icmp eq i64 %tag, 103, !dbg !297
  br i1 %match.cmp279, label %match.arm278, label %match.next280, !dbg !297

match.arm278:                                     ; preds = %match.next277
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !298

match.next280:                                    ; preds = %match.next277
  br label %match.arm281, !dbg !298

match.arm281:                                     ; preds = %match.next280
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !203
}

define i64 @ends_stmt(i64 %0) !dbg !299 {
entry:
  %kind = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %kind, align 8, !dbg !204
  %kind1 = load i64, ptr %kind, align 8, !dbg !204, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !204
  store i64 0, ptr %match.res, align 8, !dbg !204
  %tag = and i64 %kind1, 255, !dbg !204
  %match.cmp = icmp eq i64 %tag, 3, !dbg !204
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !204

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !300
  ret i64 0, !dbg !301

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !302

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !302
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !302

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !303

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 5, !dbg !303
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !303

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !304

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 6, !dbg !304
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !304

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !305

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 7, !dbg !305
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !305

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !306

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 8, !dbg !306
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !306

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !307

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 9, !dbg !307
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !307

match.arm17:                                      ; preds = %match.next16
  ret i64 1, !dbg !308

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 33, !dbg !308
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !308

match.arm20:                                      ; preds = %match.next19
  ret i64 1, !dbg !309

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 34, !dbg !309
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !309

match.arm23:                                      ; preds = %match.next22
  ret i64 1, !dbg !310

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 35, !dbg !310
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !310

match.arm26:                                      ; preds = %match.next25
  ret i64 1, !dbg !311

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 19, !dbg !311
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !311

match.arm29:                                      ; preds = %match.next28
  ret i64 1, !dbg !312

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 26, !dbg !312
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !312

match.arm32:                                      ; preds = %match.next31
  ret i64 1, !dbg !313

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 27, !dbg !313
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !313

match.arm35:                                      ; preds = %match.next34
  ret i64 1, !dbg !314

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 41, !dbg !314
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !314

match.arm38:                                      ; preds = %match.next37
  ret i64 1, !dbg !315

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 54, !dbg !315
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !315

match.arm41:                                      ; preds = %match.next40
  ret i64 1, !dbg !316

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 56, !dbg !316
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !316

match.arm44:                                      ; preds = %match.next43
  ret i64 1, !dbg !317

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 58, !dbg !317
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !317

match.arm47:                                      ; preds = %match.next46
  ret i64 1, !dbg !318

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 70, !dbg !318
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !318

match.arm50:                                      ; preds = %match.next49
  ret i64 1, !dbg !319

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 83, !dbg !319
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !319

match.arm53:                                      ; preds = %match.next52
  ret i64 1, !dbg !320

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 94, !dbg !320
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !320

match.arm56:                                      ; preds = %match.next55
  ret i64 1, !dbg !321

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 52, !dbg !321
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !321

match.arm59:                                      ; preds = %match.next58
  ret i64 1, !dbg !322

match.next61:                                     ; preds = %match.next58
  br label %match.arm62, !dbg !322

match.arm62:                                      ; preds = %match.next61
  ret i64 0, !dbg !300
}

define i64 @is_keyword(i64 %0) !dbg !323 {
entry:
  %kind = alloca i64, align 8, !dbg !301
  store i64 %0, ptr %kind, align 8, !dbg !301
  %kind1 = load i64, ptr %kind, align 8, !dbg !301, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !301
  store i64 0, ptr %match.res, align 8, !dbg !301
  %tag = and i64 %kind1, 255, !dbg !301
  %match.cmp = icmp eq i64 %tag, 10, !dbg !301
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !301

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !324
  ret i64 0, !dbg !325

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !326

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 11, !dbg !326
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !326

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !327

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 12, !dbg !327
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !327

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !328

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 13, !dbg !328
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !328

match.arm8:                                       ; preds = %match.next7
  ret i64 1, !dbg !329

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 14, !dbg !329
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !329

match.arm11:                                      ; preds = %match.next10
  ret i64 1, !dbg !330

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 15, !dbg !330
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !330

match.arm14:                                      ; preds = %match.next13
  ret i64 1, !dbg !331

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 16, !dbg !331
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !331

match.arm17:                                      ; preds = %match.next16
  ret i64 1, !dbg !332

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 17, !dbg !332
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !332

match.arm20:                                      ; preds = %match.next19
  ret i64 1, !dbg !333

match.next22:                                     ; preds = %match.next19
  %match.cmp24 = icmp eq i64 %tag, 18, !dbg !333
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !333

match.arm23:                                      ; preds = %match.next22
  ret i64 1, !dbg !334

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag, 19, !dbg !334
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !334

match.arm26:                                      ; preds = %match.next25
  ret i64 1, !dbg !335

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag, 20, !dbg !335
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !335

match.arm29:                                      ; preds = %match.next28
  ret i64 1, !dbg !336

match.next31:                                     ; preds = %match.next28
  %match.cmp33 = icmp eq i64 %tag, 21, !dbg !336
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !336

match.arm32:                                      ; preds = %match.next31
  ret i64 1, !dbg !337

match.next34:                                     ; preds = %match.next31
  %match.cmp36 = icmp eq i64 %tag, 22, !dbg !337
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !337

match.arm35:                                      ; preds = %match.next34
  ret i64 1, !dbg !338

match.next37:                                     ; preds = %match.next34
  %match.cmp39 = icmp eq i64 %tag, 23, !dbg !338
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !338

match.arm38:                                      ; preds = %match.next37
  ret i64 1, !dbg !339

match.next40:                                     ; preds = %match.next37
  %match.cmp42 = icmp eq i64 %tag, 24, !dbg !339
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !339

match.arm41:                                      ; preds = %match.next40
  ret i64 1, !dbg !340

match.next43:                                     ; preds = %match.next40
  %match.cmp45 = icmp eq i64 %tag, 25, !dbg !340
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !340

match.arm44:                                      ; preds = %match.next43
  ret i64 1, !dbg !341

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag, 26, !dbg !341
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !341

match.arm47:                                      ; preds = %match.next46
  ret i64 1, !dbg !342

match.next49:                                     ; preds = %match.next46
  %match.cmp51 = icmp eq i64 %tag, 27, !dbg !342
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !342

match.arm50:                                      ; preds = %match.next49
  ret i64 1, !dbg !343

match.next52:                                     ; preds = %match.next49
  %match.cmp54 = icmp eq i64 %tag, 28, !dbg !343
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !343

match.arm53:                                      ; preds = %match.next52
  ret i64 1, !dbg !344

match.next55:                                     ; preds = %match.next52
  %match.cmp57 = icmp eq i64 %tag, 29, !dbg !344
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !344

match.arm56:                                      ; preds = %match.next55
  ret i64 1, !dbg !345

match.next58:                                     ; preds = %match.next55
  %match.cmp60 = icmp eq i64 %tag, 30, !dbg !345
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !345

match.arm59:                                      ; preds = %match.next58
  ret i64 1, !dbg !346

match.next61:                                     ; preds = %match.next58
  %match.cmp63 = icmp eq i64 %tag, 31, !dbg !346
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !346

match.arm62:                                      ; preds = %match.next61
  ret i64 1, !dbg !347

match.next64:                                     ; preds = %match.next61
  %match.cmp66 = icmp eq i64 %tag, 32, !dbg !347
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !347

match.arm65:                                      ; preds = %match.next64
  ret i64 1, !dbg !348

match.next67:                                     ; preds = %match.next64
  %match.cmp69 = icmp eq i64 %tag, 33, !dbg !348
  br i1 %match.cmp69, label %match.arm68, label %match.next70, !dbg !348

match.arm68:                                      ; preds = %match.next67
  ret i64 1, !dbg !349

match.next70:                                     ; preds = %match.next67
  %match.cmp72 = icmp eq i64 %tag, 34, !dbg !349
  br i1 %match.cmp72, label %match.arm71, label %match.next73, !dbg !349

match.arm71:                                      ; preds = %match.next70
  ret i64 1, !dbg !350

match.next73:                                     ; preds = %match.next70
  %match.cmp75 = icmp eq i64 %tag, 35, !dbg !350
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !350

match.arm74:                                      ; preds = %match.next73
  ret i64 1, !dbg !351

match.next76:                                     ; preds = %match.next73
  %match.cmp78 = icmp eq i64 %tag, 36, !dbg !351
  br i1 %match.cmp78, label %match.arm77, label %match.next79, !dbg !351

match.arm77:                                      ; preds = %match.next76
  ret i64 1, !dbg !352

match.next79:                                     ; preds = %match.next76
  %match.cmp81 = icmp eq i64 %tag, 37, !dbg !352
  br i1 %match.cmp81, label %match.arm80, label %match.next82, !dbg !352

match.arm80:                                      ; preds = %match.next79
  ret i64 1, !dbg !353

match.next82:                                     ; preds = %match.next79
  %match.cmp84 = icmp eq i64 %tag, 38, !dbg !353
  br i1 %match.cmp84, label %match.arm83, label %match.next85, !dbg !353

match.arm83:                                      ; preds = %match.next82
  ret i64 1, !dbg !354

match.next85:                                     ; preds = %match.next82
  %match.cmp87 = icmp eq i64 %tag, 39, !dbg !354
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !354

match.arm86:                                      ; preds = %match.next85
  ret i64 1, !dbg !355

match.next88:                                     ; preds = %match.next85
  %match.cmp90 = icmp eq i64 %tag, 40, !dbg !355
  br i1 %match.cmp90, label %match.arm89, label %match.next91, !dbg !355

match.arm89:                                      ; preds = %match.next88
  ret i64 1, !dbg !356

match.next91:                                     ; preds = %match.next88
  %match.cmp93 = icmp eq i64 %tag, 41, !dbg !356
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !356

match.arm92:                                      ; preds = %match.next91
  ret i64 1, !dbg !357

match.next94:                                     ; preds = %match.next91
  %match.cmp96 = icmp eq i64 %tag, 42, !dbg !357
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !357

match.arm95:                                      ; preds = %match.next94
  ret i64 1, !dbg !358

match.next97:                                     ; preds = %match.next94
  %match.cmp99 = icmp eq i64 %tag, 43, !dbg !358
  br i1 %match.cmp99, label %match.arm98, label %match.next100, !dbg !358

match.arm98:                                      ; preds = %match.next97
  ret i64 1, !dbg !359

match.next100:                                    ; preds = %match.next97
  %match.cmp102 = icmp eq i64 %tag, 44, !dbg !359
  br i1 %match.cmp102, label %match.arm101, label %match.next103, !dbg !359

match.arm101:                                     ; preds = %match.next100
  ret i64 1, !dbg !360

match.next103:                                    ; preds = %match.next100
  %match.cmp105 = icmp eq i64 %tag, 45, !dbg !360
  br i1 %match.cmp105, label %match.arm104, label %match.next106, !dbg !360

match.arm104:                                     ; preds = %match.next103
  ret i64 1, !dbg !361

match.next106:                                    ; preds = %match.next103
  %match.cmp108 = icmp eq i64 %tag, 46, !dbg !361
  br i1 %match.cmp108, label %match.arm107, label %match.next109, !dbg !361

match.arm107:                                     ; preds = %match.next106
  ret i64 1, !dbg !362

match.next109:                                    ; preds = %match.next106
  %match.cmp111 = icmp eq i64 %tag, 51, !dbg !362
  br i1 %match.cmp111, label %match.arm110, label %match.next112, !dbg !362

match.arm110:                                     ; preds = %match.next109
  ret i64 1, !dbg !363

match.next112:                                    ; preds = %match.next109
  br label %match.arm113, !dbg !363

match.arm113:                                     ; preds = %match.next112
  ret i64 0, !dbg !324
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/token/token.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Pos.new", linkageName: "Pos.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 16, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "Pos.format", linkageName: "Pos.format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 20, column: 9, scope: !10)
!12 = distinct !DISubprogram(name: "Pos.unknown", linkageName: "Pos.unknown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 24, column: 9, scope: !12)
!14 = distinct !DISubprogram(name: "pos_file", linkageName: "pos_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 30, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "pos_line", linkageName: "pos_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 34, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "pos_col", linkageName: "pos_col", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 38, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "Token.new", linkageName: "Token.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 175, column: 9, scope: !20)
!22 = distinct !DISubprogram(name: "Token.eof", linkageName: "Token.eof", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 179, column: 9, scope: !22)
!24 = distinct !DISubprogram(name: "keyword_lookup", linkageName: "keyword_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71}
!26 = !DILocalVariable(name: "len", scope: !24, file: !1, line: 187, type: !27)
!27 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!28 = !DILocalVariable(name: "c0", scope: !24, file: !1, line: 189, type: !27)
!29 = !DILocalVariable(name: "c1", scope: !24, file: !1, line: 190, type: !27)
!30 = !DILocalVariable(name: "c0", scope: !24, file: !1, line: 198, type: !27)
!31 = !DILocalVariable(name: "c1", scope: !24, file: !1, line: 199, type: !27)
!32 = !DILocalVariable(name: "c2", scope: !24, file: !1, line: 200, type: !27)
!33 = !DILocalVariable(name: "c0", scope: !24, file: !1, line: 210, type: !27)
!34 = !DILocalVariable(name: "c1", scope: !24, file: !1, line: 211, type: !27)
!35 = !DILocalVariable(name: "c2", scope: !24, file: !1, line: 212, type: !27)
!36 = !DILocalVariable(name: "c3", scope: !24, file: !1, line: 213, type: !27)
!37 = !DILocalVariable(name: "c0", scope: !24, file: !1, line: 224, type: !27)
!38 = !DILocalVariable(name: "c1", scope: !24, file: !1, line: 225, type: !27)
!39 = !DILocalVariable(name: "c2", scope: !24, file: !1, line: 226, type: !27)
!40 = !DILocalVariable(name: "c3", scope: !24, file: !1, line: 227, type: !27)
!41 = !DILocalVariable(name: "c4", scope: !24, file: !1, line: 228, type: !27)
!42 = !DILocalVariable(name: "c0", scope: !24, file: !1, line: 240, type: !27)
!43 = !DILocalVariable(name: "c1", scope: !24, file: !1, line: 241, type: !27)
!44 = !DILocalVariable(name: "c2", scope: !24, file: !1, line: 242, type: !27)
!45 = !DILocalVariable(name: "c3", scope: !24, file: !1, line: 243, type: !27)
!46 = !DILocalVariable(name: "c4", scope: !24, file: !1, line: 244, type: !27)
!47 = !DILocalVariable(name: "c5", scope: !24, file: !1, line: 245, type: !27)
!48 = !DILocalVariable(name: "c0", scope: !24, file: !1, line: 252, type: !27)
!49 = !DILocalVariable(name: "c1", scope: !24, file: !1, line: 253, type: !27)
!50 = !DILocalVariable(name: "c2", scope: !24, file: !1, line: 254, type: !27)
!51 = !DILocalVariable(name: "c3", scope: !24, file: !1, line: 255, type: !27)
!52 = !DILocalVariable(name: "c4", scope: !24, file: !1, line: 256, type: !27)
!53 = !DILocalVariable(name: "c5", scope: !24, file: !1, line: 257, type: !27)
!54 = !DILocalVariable(name: "c6", scope: !24, file: !1, line: 258, type: !27)
!55 = !DILocalVariable(name: "c0", scope: !24, file: !1, line: 262, type: !27)
!56 = !DILocalVariable(name: "c1", scope: !24, file: !1, line: 263, type: !27)
!57 = !DILocalVariable(name: "c2", scope: !24, file: !1, line: 264, type: !27)
!58 = !DILocalVariable(name: "c3", scope: !24, file: !1, line: 265, type: !27)
!59 = !DILocalVariable(name: "c4", scope: !24, file: !1, line: 266, type: !27)
!60 = !DILocalVariable(name: "c5", scope: !24, file: !1, line: 267, type: !27)
!61 = !DILocalVariable(name: "c6", scope: !24, file: !1, line: 268, type: !27)
!62 = !DILocalVariable(name: "c7", scope: !24, file: !1, line: 269, type: !27)
!63 = !DILocalVariable(name: "c0", scope: !24, file: !1, line: 276, type: !27)
!64 = !DILocalVariable(name: "c1", scope: !24, file: !1, line: 278, type: !27)
!65 = !DILocalVariable(name: "c2", scope: !24, file: !1, line: 279, type: !27)
!66 = !DILocalVariable(name: "c3", scope: !24, file: !1, line: 280, type: !27)
!67 = !DILocalVariable(name: "c4", scope: !24, file: !1, line: 281, type: !27)
!68 = !DILocalVariable(name: "c5", scope: !24, file: !1, line: 282, type: !27)
!69 = !DILocalVariable(name: "c6", scope: !24, file: !1, line: 283, type: !27)
!70 = !DILocalVariable(name: "c7", scope: !24, file: !1, line: 284, type: !27)
!71 = !DILocalVariable(name: "c8", scope: !24, file: !1, line: 285, type: !27)
!72 = !DILocation(line: 187, column: 5, scope: !24)
!73 = !DILocation(line: 187, scope: !24)
!74 = !DILocation(line: 189, column: 9, scope: !24)
!75 = !DILocation(line: 189, scope: !24)
!76 = !DILocation(line: 190, column: 9, scope: !24)
!77 = !DILocation(line: 190, scope: !24)
!78 = !DILocation(line: 195, column: 38, scope: !24)
!79 = !DILocation(line: 191, column: 38, scope: !24)
!80 = !DILocation(line: 192, column: 38, scope: !24)
!81 = !DILocation(line: 193, column: 38, scope: !24)
!82 = !DILocation(line: 194, column: 38, scope: !24)
!83 = !DILocation(line: 198, column: 9, scope: !24)
!84 = !DILocation(line: 198, scope: !24)
!85 = !DILocation(line: 199, column: 9, scope: !24)
!86 = !DILocation(line: 199, scope: !24)
!87 = !DILocation(line: 200, column: 9, scope: !24)
!88 = !DILocation(line: 200, scope: !24)
!89 = !DILocation(line: 207, column: 52, scope: !24)
!90 = !DILocation(line: 201, column: 52, scope: !24)
!91 = !DILocation(line: 202, column: 52, scope: !24)
!92 = !DILocation(line: 203, column: 52, scope: !24)
!93 = !DILocation(line: 204, column: 52, scope: !24)
!94 = !DILocation(line: 205, column: 52, scope: !24)
!95 = !DILocation(line: 206, column: 52, scope: !24)
!96 = !DILocation(line: 210, column: 9, scope: !24)
!97 = !DILocation(line: 210, scope: !24)
!98 = !DILocation(line: 211, column: 9, scope: !24)
!99 = !DILocation(line: 211, scope: !24)
!100 = !DILocation(line: 212, column: 9, scope: !24)
!101 = !DILocation(line: 212, scope: !24)
!102 = !DILocation(line: 213, column: 9, scope: !24)
!103 = !DILocation(line: 213, scope: !24)
!104 = !DILocation(line: 221, column: 66, scope: !24)
!105 = !DILocation(line: 214, column: 66, scope: !24)
!106 = !DILocation(line: 215, column: 66, scope: !24)
!107 = !DILocation(line: 216, column: 66, scope: !24)
!108 = !DILocation(line: 217, column: 66, scope: !24)
!109 = !DILocation(line: 218, column: 66, scope: !24)
!110 = !DILocation(line: 219, column: 66, scope: !24)
!111 = !DILocation(line: 220, column: 66, scope: !24)
!112 = !DILocation(line: 224, column: 9, scope: !24)
!113 = !DILocation(line: 224, scope: !24)
!114 = !DILocation(line: 225, column: 9, scope: !24)
!115 = !DILocation(line: 225, scope: !24)
!116 = !DILocation(line: 226, column: 9, scope: !24)
!117 = !DILocation(line: 226, scope: !24)
!118 = !DILocation(line: 227, column: 9, scope: !24)
!119 = !DILocation(line: 227, scope: !24)
!120 = !DILocation(line: 228, column: 9, scope: !24)
!121 = !DILocation(line: 228, scope: !24)
!122 = !DILocation(line: 237, column: 80, scope: !24)
!123 = !DILocation(line: 229, column: 80, scope: !24)
!124 = !DILocation(line: 230, column: 80, scope: !24)
!125 = !DILocation(line: 231, column: 80, scope: !24)
!126 = !DILocation(line: 232, column: 80, scope: !24)
!127 = !DILocation(line: 233, column: 80, scope: !24)
!128 = !DILocation(line: 234, column: 80, scope: !24)
!129 = !DILocation(line: 235, column: 80, scope: !24)
!130 = !DILocation(line: 236, column: 80, scope: !24)
!131 = !DILocation(line: 240, column: 9, scope: !24)
!132 = !DILocation(line: 240, scope: !24)
!133 = !DILocation(line: 241, column: 9, scope: !24)
!134 = !DILocation(line: 241, scope: !24)
!135 = !DILocation(line: 242, column: 9, scope: !24)
!136 = !DILocation(line: 242, scope: !24)
!137 = !DILocation(line: 243, column: 9, scope: !24)
!138 = !DILocation(line: 243, scope: !24)
!139 = !DILocation(line: 244, column: 9, scope: !24)
!140 = !DILocation(line: 244, scope: !24)
!141 = !DILocation(line: 245, column: 9, scope: !24)
!142 = !DILocation(line: 245, scope: !24)
!143 = !DILocation(line: 249, column: 94, scope: !24)
!144 = !DILocation(line: 246, column: 94, scope: !24)
!145 = !DILocation(line: 247, column: 94, scope: !24)
!146 = !DILocation(line: 248, column: 94, scope: !24)
!147 = !DILocation(line: 252, column: 9, scope: !24)
!148 = !DILocation(line: 252, scope: !24)
!149 = !DILocation(line: 253, column: 9, scope: !24)
!150 = !DILocation(line: 253, scope: !24)
!151 = !DILocation(line: 254, column: 9, scope: !24)
!152 = !DILocation(line: 254, scope: !24)
!153 = !DILocation(line: 255, column: 9, scope: !24)
!154 = !DILocation(line: 255, scope: !24)
!155 = !DILocation(line: 256, column: 9, scope: !24)
!156 = !DILocation(line: 256, scope: !24)
!157 = !DILocation(line: 257, column: 9, scope: !24)
!158 = !DILocation(line: 257, scope: !24)
!159 = !DILocation(line: 258, column: 9, scope: !24)
!160 = !DILocation(line: 258, scope: !24)
!161 = !DILocation(line: 259, column: 108, scope: !24)
!162 = !DILocation(line: 262, column: 9, scope: !24)
!163 = !DILocation(line: 262, scope: !24)
!164 = !DILocation(line: 263, column: 9, scope: !24)
!165 = !DILocation(line: 263, scope: !24)
!166 = !DILocation(line: 264, column: 9, scope: !24)
!167 = !DILocation(line: 264, scope: !24)
!168 = !DILocation(line: 265, column: 9, scope: !24)
!169 = !DILocation(line: 265, scope: !24)
!170 = !DILocation(line: 266, column: 9, scope: !24)
!171 = !DILocation(line: 266, scope: !24)
!172 = !DILocation(line: 267, column: 9, scope: !24)
!173 = !DILocation(line: 267, scope: !24)
!174 = !DILocation(line: 268, column: 9, scope: !24)
!175 = !DILocation(line: 268, scope: !24)
!176 = !DILocation(line: 269, column: 9, scope: !24)
!177 = !DILocation(line: 269, scope: !24)
!178 = !DILocation(line: 273, column: 122, scope: !24)
!179 = !DILocation(line: 270, column: 122, scope: !24)
!180 = !DILocation(line: 271, column: 122, scope: !24)
!181 = !DILocation(line: 272, column: 122, scope: !24)
!182 = !DILocation(line: 276, column: 9, scope: !24)
!183 = !DILocation(line: 276, scope: !24)
!184 = !DILocation(line: 286, column: 126, scope: !24)
!185 = !DILocation(line: 289, column: 5, scope: !24)
!186 = !DILocation(line: 278, column: 13, scope: !24)
!187 = !DILocation(line: 278, scope: !24)
!188 = !DILocation(line: 279, column: 13, scope: !24)
!189 = !DILocation(line: 279, scope: !24)
!190 = !DILocation(line: 280, column: 13, scope: !24)
!191 = !DILocation(line: 280, scope: !24)
!192 = !DILocation(line: 281, column: 13, scope: !24)
!193 = !DILocation(line: 281, scope: !24)
!194 = !DILocation(line: 282, column: 13, scope: !24)
!195 = !DILocation(line: 282, scope: !24)
!196 = !DILocation(line: 283, column: 13, scope: !24)
!197 = !DILocation(line: 283, scope: !24)
!198 = !DILocation(line: 284, column: 13, scope: !24)
!199 = !DILocation(line: 284, scope: !24)
!200 = !DILocation(line: 285, column: 13, scope: !24)
!201 = !DILocation(line: 285, scope: !24)
!202 = distinct !DISubprogram(name: "token_name", linkageName: "token_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!203 = !DILocation(line: 389, column: 16, scope: !202)
!204 = !DILocation(line: 391, column: 5, scope: !202)
!205 = !DILocation(line: 295, column: 32, scope: !202)
!206 = !DILocation(line: 296, column: 28, scope: !202)
!207 = !DILocation(line: 297, column: 32, scope: !202)
!208 = !DILocation(line: 298, column: 30, scope: !202)
!209 = !DILocation(line: 299, column: 31, scope: !202)
!210 = !DILocation(line: 300, column: 33, scope: !202)
!211 = !DILocation(line: 301, column: 34, scope: !202)
!212 = !DILocation(line: 302, column: 37, scope: !202)
!213 = !DILocation(line: 303, column: 43, scope: !202)
!214 = !DILocation(line: 304, column: 46, scope: !202)
!215 = !DILocation(line: 305, column: 29, scope: !202)
!216 = !DILocation(line: 306, column: 32, scope: !202)
!217 = !DILocation(line: 307, column: 30, scope: !202)
!218 = !DILocation(line: 308, column: 33, scope: !202)
!219 = !DILocation(line: 309, column: 31, scope: !202)
!220 = !DILocation(line: 310, column: 35, scope: !202)
!221 = !DILocation(line: 311, column: 35, scope: !202)
!222 = !DILocation(line: 312, column: 33, scope: !202)
!223 = !DILocation(line: 313, column: 30, scope: !202)
!224 = !DILocation(line: 314, column: 33, scope: !202)
!225 = !DILocation(line: 315, column: 29, scope: !202)
!226 = !DILocation(line: 316, column: 31, scope: !202)
!227 = !DILocation(line: 317, column: 32, scope: !202)
!228 = !DILocation(line: 318, column: 30, scope: !202)
!229 = !DILocation(line: 319, column: 32, scope: !202)
!230 = !DILocation(line: 320, column: 29, scope: !202)
!231 = !DILocation(line: 321, column: 32, scope: !202)
!232 = !DILocation(line: 322, column: 35, scope: !202)
!233 = !DILocation(line: 323, column: 32, scope: !202)
!234 = !DILocation(line: 324, column: 30, scope: !202)
!235 = !DILocation(line: 325, column: 30, scope: !202)
!236 = !DILocation(line: 326, column: 29, scope: !202)
!237 = !DILocation(line: 327, column: 30, scope: !202)
!238 = !DILocation(line: 328, column: 31, scope: !202)
!239 = !DILocation(line: 329, column: 32, scope: !202)
!240 = !DILocation(line: 330, column: 36, scope: !202)
!241 = !DILocation(line: 331, column: 30, scope: !202)
!242 = !DILocation(line: 332, column: 31, scope: !202)
!243 = !DILocation(line: 333, column: 35, scope: !202)
!244 = !DILocation(line: 334, column: 34, scope: !202)
!245 = !DILocation(line: 335, column: 31, scope: !202)
!246 = !DILocation(line: 336, column: 31, scope: !202)
!247 = !DILocation(line: 337, column: 31, scope: !202)
!248 = !DILocation(line: 338, column: 32, scope: !202)
!249 = !DILocation(line: 339, column: 31, scope: !202)
!250 = !DILocation(line: 340, column: 33, scope: !202)
!251 = !DILocation(line: 341, column: 32, scope: !202)
!252 = !DILocation(line: 342, column: 29, scope: !202)
!253 = !DILocation(line: 343, column: 32, scope: !202)
!254 = !DILocation(line: 344, column: 35, scope: !202)
!255 = !DILocation(line: 345, column: 32, scope: !202)
!256 = !DILocation(line: 346, column: 32, scope: !202)
!257 = !DILocation(line: 347, column: 29, scope: !202)
!258 = !DILocation(line: 348, column: 31, scope: !202)
!259 = !DILocation(line: 349, column: 31, scope: !202)
!260 = !DILocation(line: 350, column: 31, scope: !202)
!261 = !DILocation(line: 351, column: 31, scope: !202)
!262 = !DILocation(line: 352, column: 33, scope: !202)
!263 = !DILocation(line: 353, column: 33, scope: !202)
!264 = !DILocation(line: 354, column: 30, scope: !202)
!265 = !DILocation(line: 355, column: 28, scope: !202)
!266 = !DILocation(line: 356, column: 30, scope: !202)
!267 = !DILocation(line: 357, column: 34, scope: !202)
!268 = !DILocation(line: 358, column: 30, scope: !202)
!269 = !DILocation(line: 359, column: 33, scope: !202)
!270 = !DILocation(line: 360, column: 34, scope: !202)
!271 = !DILocation(line: 361, column: 31, scope: !202)
!272 = !DILocation(line: 362, column: 27, scope: !202)
!273 = !DILocation(line: 363, column: 30, scope: !202)
!274 = !DILocation(line: 364, column: 27, scope: !202)
!275 = !DILocation(line: 365, column: 27, scope: !202)
!276 = !DILocation(line: 366, column: 29, scope: !202)
!277 = !DILocation(line: 367, column: 29, scope: !202)
!278 = !DILocation(line: 368, column: 29, scope: !202)
!279 = !DILocation(line: 369, column: 30, scope: !202)
!280 = !DILocation(line: 370, column: 29, scope: !202)
!281 = !DILocation(line: 371, column: 30, scope: !202)
!282 = !DILocation(line: 372, column: 32, scope: !202)
!283 = !DILocation(line: 373, column: 28, scope: !202)
!284 = !DILocation(line: 374, column: 29, scope: !202)
!285 = !DILocation(line: 375, column: 30, scope: !202)
!286 = !DILocation(line: 376, column: 30, scope: !202)
!287 = !DILocation(line: 377, column: 28, scope: !202)
!288 = !DILocation(line: 378, column: 28, scope: !202)
!289 = !DILocation(line: 379, column: 34, scope: !202)
!290 = !DILocation(line: 380, column: 31, scope: !202)
!291 = !DILocation(line: 381, column: 33, scope: !202)
!292 = !DILocation(line: 382, column: 27, scope: !202)
!293 = !DILocation(line: 383, column: 36, scope: !202)
!294 = !DILocation(line: 384, column: 37, scope: !202)
!295 = !DILocation(line: 385, column: 36, scope: !202)
!296 = !DILocation(line: 386, column: 33, scope: !202)
!297 = !DILocation(line: 387, column: 34, scope: !202)
!298 = !DILocation(line: 388, column: 33, scope: !202)
!299 = distinct !DISubprogram(name: "ends_stmt", linkageName: "ends_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!300 = !DILocation(line: 418, column: 16, scope: !299)
!301 = !DILocation(line: 420, column: 5, scope: !299)
!302 = !DILocation(line: 397, column: 30, scope: !299)
!303 = !DILocation(line: 398, column: 31, scope: !299)
!304 = !DILocation(line: 399, column: 33, scope: !299)
!305 = !DILocation(line: 400, column: 34, scope: !299)
!306 = !DILocation(line: 401, column: 37, scope: !299)
!307 = !DILocation(line: 402, column: 43, scope: !299)
!308 = !DILocation(line: 403, column: 46, scope: !299)
!309 = !DILocation(line: 404, column: 31, scope: !299)
!310 = !DILocation(line: 405, column: 32, scope: !299)
!311 = !DILocation(line: 406, column: 36, scope: !299)
!312 = !DILocation(line: 407, column: 33, scope: !299)
!313 = !DILocation(line: 408, column: 32, scope: !299)
!314 = !DILocation(line: 409, column: 35, scope: !299)
!315 = !DILocation(line: 410, column: 31, scope: !299)
!316 = !DILocation(line: 411, column: 31, scope: !299)
!317 = !DILocation(line: 412, column: 31, scope: !299)
!318 = !DILocation(line: 413, column: 33, scope: !299)
!319 = !DILocation(line: 414, column: 27, scope: !299)
!320 = !DILocation(line: 415, column: 28, scope: !299)
!321 = !DILocation(line: 416, column: 34, scope: !299)
!322 = !DILocation(line: 417, column: 32, scope: !299)
!323 = distinct !DISubprogram(name: "is_keyword", linkageName: "is_keyword", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!324 = !DILocation(line: 464, column: 16, scope: !323)
!325 = !DILocation(line: 466, column: 5, scope: !323)
!326 = !DILocation(line: 426, column: 29, scope: !323)
!327 = !DILocation(line: 427, column: 32, scope: !323)
!328 = !DILocation(line: 428, column: 30, scope: !323)
!329 = !DILocation(line: 429, column: 33, scope: !323)
!330 = !DILocation(line: 430, column: 31, scope: !323)
!331 = !DILocation(line: 431, column: 35, scope: !323)
!332 = !DILocation(line: 432, column: 35, scope: !323)
!333 = !DILocation(line: 433, column: 33, scope: !323)
!334 = !DILocation(line: 434, column: 30, scope: !323)
!335 = !DILocation(line: 435, column: 33, scope: !323)
!336 = !DILocation(line: 436, column: 29, scope: !323)
!337 = !DILocation(line: 437, column: 31, scope: !323)
!338 = !DILocation(line: 438, column: 32, scope: !323)
!339 = !DILocation(line: 439, column: 30, scope: !323)
!340 = !DILocation(line: 440, column: 32, scope: !323)
!341 = !DILocation(line: 441, column: 29, scope: !323)
!342 = !DILocation(line: 442, column: 32, scope: !323)
!343 = !DILocation(line: 443, column: 35, scope: !323)
!344 = !DILocation(line: 444, column: 32, scope: !323)
!345 = !DILocation(line: 445, column: 30, scope: !323)
!346 = !DILocation(line: 446, column: 30, scope: !323)
!347 = !DILocation(line: 447, column: 29, scope: !323)
!348 = !DILocation(line: 448, column: 30, scope: !323)
!349 = !DILocation(line: 449, column: 31, scope: !323)
!350 = !DILocation(line: 450, column: 32, scope: !323)
!351 = !DILocation(line: 451, column: 36, scope: !323)
!352 = !DILocation(line: 452, column: 30, scope: !323)
!353 = !DILocation(line: 453, column: 31, scope: !323)
!354 = !DILocation(line: 454, column: 35, scope: !323)
!355 = !DILocation(line: 455, column: 34, scope: !323)
!356 = !DILocation(line: 456, column: 31, scope: !323)
!357 = !DILocation(line: 457, column: 31, scope: !323)
!358 = !DILocation(line: 458, column: 31, scope: !323)
!359 = !DILocation(line: 459, column: 32, scope: !323)
!360 = !DILocation(line: 460, column: 31, scope: !323)
!361 = !DILocation(line: 461, column: 33, scope: !323)
!362 = !DILocation(line: 462, column: 32, scope: !323)
!363 = !DILocation(line: 463, column: 29, scope: !323)
